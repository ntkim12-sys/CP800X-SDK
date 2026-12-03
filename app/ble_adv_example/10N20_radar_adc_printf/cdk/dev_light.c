#include "dev_light.h"

light_status_t light_status;

typedef struct {
    uint8_t  active;
    uint8_t  remain;           /* 剩余翻转次数 */
    uint8_t  phase_on;         /* 当前半周期是亮还是灭 */
	light_status_t last_staus;    /* 闪完恢复的状态 */
    uint32_t period_us;   		/* 与 hal_clock 一致：ms * 1000 */
} light_blink_ctx_t;

static light_blink_ctx_t blink;

pwm_config_param_t my_light_pwm = {
	.pwm_Cycle_CNT = PWM_CYCLE_CNT,
	.pwm_Init_Duty_CNT = 0,
	.pwm_Pin = PWM4_PIN4,
	.pwm_Mode = PWM_POS,
	.pwm_CH = PWM4
};

/*************************************************************************************************
 * @函数: dev_light_init
 * @功能: 灯初始化
 * @参数: 无
 * @返回: 无
 ************************************************************************************************/
void dev_light_init(void)
{
	pwm_init(&my_light_pwm);
	log_printf("dev_light_init\n");
}

/*************************************************************************************************
 * @函数: dev_set_light_on_full
 * @功能: 灯全亮
 * @参数: 无
 * @返回: 无
 ************************************************************************************************/
void dev_set_light_on_full(void)
{
	pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT) * param_get_on_duty() / 100 - 1);
	light_status = LIGHT_STATUS_ON_FULL;
}

/*************************************************************************************************
 * @函数: dev_set_light_on_trg
 * @功能: 灯亮起一阶亮度
 * @参数: 无
 * @返回: 无
 ************************************************************************************************/
void dev_set_light_on_trg(void)
{
	pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * app_param.duty) / 100 - 1);
	light_status = LIGHT_STATUS_ON_TRG;
}

/*************************************************************************************************
 * @函数: dev_set_light_on_dim
 * @功能: 灯亮起二阶亮度
 * @参数: 无
 * @返回: 无
 ************************************************************************************************/
void dev_set_light_on_dim(void)
{
	pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * app_param.dim_duty) / 100);
	light_status = LIGHT_STATUS_ON_DIM;
}

/*************************************************************************************************
 * @函数: dev_set_light_off
 * @功能: 灯灭
 * @参数: 无
 * @返回: 无
 ************************************************************************************************/
void dev_set_light_off(void)
{
	pwm_duty_set(my_light_pwm.pwm_CH, 0);
	light_status = LIGHT_STATUS_OFF;
}

light_status_t dev_get_light_status(void)
{
	return light_status;
}

void dev_light_ficker_start(uint32_t period_ms, uint8_t flick_times, light_status_t last_staus)
{
//	g_pre_status = dev_get_light_status();
//	g_times = flick_times - 1;
//	light_status = LIGHT_STATUS_FILCK;
//	timer_init(TIMER2, time_ms * 1000);
//	uint32_t duty = pwm_duty_get(my_light_pwm.pwm_CH);
//	if ((duty >= my_light_pwm.pwm_Cycle_CNT / 2 - 1) || (duty <= 1))
//	{
//		pwm_duty_set(my_light_pwm.pwm_CH, my_light_pwm.pwm_Cycle_CNT * param_get_dim_duty() / 100);
//	} else {
//		pwm_duty_set(my_light_pwm.pwm_CH, my_light_pwm.pwm_Cycle_CNT * param_get_duty() / 100);
//	}

    blink.last_staus = last_staus;
	if ((dev_get_light_status() == LIGHT_STATUS_ON_FULL) || (dev_get_light_status() == LIGHT_STATUS_ON_TRG))	// 如果是亮灯时进行闪烁，闪烁的次数必须为双数
	{
		blink.remain = flick_times + flick_times % 2; 
	} else {
		blink.remain = flick_times;   /* 一次“闪”= 亮+灭 */
	}
	if ((blink.last_staus == LIGHT_STATUS_ON_FULL) || (blink.last_staus == LIGHT_STATUS_ON_TRG))
	{
		blink.phase_on = 1;
	} else {
		blink.phase_on = 0;
	}
    blink.period_us = period_ms * 1000;
    //blink.last_tick = hal_clock_get_system_tick();
    blink.active = 1;
    light_status = LIGHT_STATUS_FILCK;

	// 闪烁一次，100ms后再闪
	dev_light_ficker_dim();
}

// 在一阶和二阶亮度之间的闪烁函数
void dev_light_ficker_dim(void)
{
	blink.remain--;
	if (!blink.remain)		// 如果闪烁次数完毕，置为目标状态
	{
		switch (blink.last_staus) {
			case LIGHT_STATUS_ON_FULL:
				dev_set_light_on_full();
				break;
			case LIGHT_STATUS_ON_TRG:
				dev_set_light_on_trg();
				break;
			case LIGHT_STATUS_ON_DIM:
				dev_set_light_on_dim();
				break;
			case LIGHT_STATUS_OFF:
				dev_set_light_off();
				break;
			default:
				break;
		}
		blink.active = 0;
	} else {
		// 如果上一个状态在一阶或者在全亮
		if ((blink.phase_on == LIGHT_STATUS_ON_FULL) || (blink.phase_on == LIGHT_STATUS_ON_TRG))
		{
			pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * param_get_dim_duty()) / 100);
		} else {
			pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * param_get_duty()) / 100);
		}
	}
}


