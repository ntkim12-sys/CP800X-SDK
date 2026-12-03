#include "dev_ls.h"

uint32_t light_sample_filter(void);

static ls_status_t current_status = LIGHT_SENSOR_DARK; 

/*************************************************************************************************
 * @함수: dev_ls_init
 * @기능: 광센서 초기화
 * @파라미터: 없음
 * @반환: 없음
 ************************************************************************************************/
void dev_ls_init(void)
{
	gpadc_channel_Init(LS_CHANNEL);
}

/*************************************************************************************************
 * @함수: dev_get_ls_detect
 * @기능: 광센서 임계 판정
 * @파라미터: 없음
 * @반환: 없음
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
 * @함수: dev_get_ls_status
 * @기능: 광센서 현재 상태 얻기
 * @파라미터: 없음
 * @반환: 광센서 현재 상태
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
// 4점 이동 평균 버퍼
#define LIGHT_AVG_WIN 4
static uint32_t light_avg_buf[LIGHT_AVG_WIN] = {0};
static uint8_t light_avg_idx = 0;

// 급변 판정 비율 30%
#define LIGHT_JUMP_PERCENT 30
// 연속 이상값 최대 횟수, 옛 값에 고정되는 것 방지
#define LIGHT_ERR_MAX_CNT 4

// 4점 이동 평균 필터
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
			// 평균 윈도에 기록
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
		// 걸러진 유효값을 다시 4점 평활
		uint32_t out = light_avg_filter(curr);
		light_last_valid = out;
		return out;
	}
	return light_last_valid;
}
