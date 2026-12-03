#include "dev_ls.h"

uint32_t light_sample_filter(void);

static ls_status_t current_status = LIGHT_SENSOR_DARK; 

/*************************************************************************************************
 * @函数: dev_ls_init
 * @功能: 光敏初始化
 * @参数: 无
 * @返回: 无
 ************************************************************************************************/
void dev_ls_init(void)
{
	gpadc_channel_Init(LS_CHANNEL);
}

/*************************************************************************************************
 * @函数: dev_get_ls_detect
 * @功能: 光敏阈值判断
 * @参数: 无
 * @返回: 无
 ************************************************************************************************/
void dev_ls_detect(void)
{
//	uint8_t is_gpadc_ilde(void);
//	void set_gpadc_idle(void);
//	uint8_t gpadc_busy_flag = is_gpadc_ilde();
//	if (gpadc_busy_flag)
//	{
		//gpadc_channel_Init(LS_CHANNEL);
		//uint16_t ls_val = gpadc_get_sample(LS_CHANNEL);
		uint16_t ls_val = light_sample_filter();
		//log_printf("ls_val:%d\n", ls_val);
		ls_status_t new_status;
		if (ls_val >= param_get_light_threshold())
		{
			//log_printf("ls_val:%d\n", ls_val);
			new_status = LIGHT_SENSOR_DARK;
		} else {
			new_status = LIGHT_SENSOR_BRIGHT;
		}

		if (new_status != current_status)
		{
			current_status = new_status;
			event_send(EVENT_LIGHT_SENSOR, current_status);
		}
//		set_gpadc_idle();
//	}
}

/*************************************************************************************************
 * @函数: dev_get_ls_status
 * @功能: 获取光敏当前状态
 * @参数: 无
 * @返回: 光敏当前状态
 ************************************************************************************************/
ls_status_t dev_get_ls_status(void)
{
#ifdef LS_FUNC	
	return  current_status;
#else
	return	LIGHT_SENSOR_DARK;
#endif
}

static uint32_t light_last_valid = 0;
static uint8_t  light_err_cnt = 0;
// 4点滑动均值缓存
#define LIGHT_AVG_WIN 4
static uint32_t light_avg_buf[LIGHT_AVG_WIN] = {0};
static uint8_t light_avg_idx = 0;

// 突变判定比例 30%
#define LIGHT_JUMP_PERCENT 30
// 连续异常最大次数，防止卡死旧值
#define LIGHT_ERR_MAX_CNT 4

// 4点滑动均值滤波
static uint32_t light_avg_filter(uint32_t raw_val)
{
    uint32_t sum = 0;
    light_avg_buf[light_avg_idx++] = raw_val;
    light_avg_idx %= LIGHT_AVG_WIN;
    
    for(uint8_t i = 0; i < LIGHT_AVG_WIN; i++)
    {
        sum += light_avg_buf[i];
    }
    return sum / LIGHT_AVG_WIN;
}

uint8_t is_gpadc_ilde(void);
void set_gpadc_idle(void);
uint32_t light_sample_filter(void)
{
	uint8_t gpadc_busy_flag = is_gpadc_ilde();
	
	if (gpadc_busy_flag)
	{
		uint32_t curr_raw = gpadc_get_sample(LS_CHANNEL);
		set_gpadc_idle();
		
		uint32_t last = light_last_valid;
		uint32_t curr;

		if(last == 0)
		{
			light_last_valid = curr_raw;
			light_err_cnt = 0;
			// 写入均值窗口
			light_avg_filter(curr_raw);
			return curr_raw;
		}

		uint32_t dynamic_thr = (last * LIGHT_JUMP_PERCENT) / 100;
		int32_t diff = (int32_t)curr_raw - (int32_t)last;
		if(diff < 0) diff = -diff;

		if((uint32_t)diff > dynamic_thr)
		{
			light_err_cnt++;
			if(light_err_cnt >= LIGHT_ERR_MAX_CNT)
			{
				curr = curr_raw;
				light_err_cnt = 0;
			}
			else
			{
				curr = last;
			}
		}
		else
		{
			light_err_cnt = 0;
			curr = curr_raw;
		}
		// 过滤后的有效值再做4点平滑
		uint32_t out = light_avg_filter(curr);
		light_last_valid = out;
		return out;
	}
	return light_last_valid;
}
