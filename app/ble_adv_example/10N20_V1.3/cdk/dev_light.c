#include "dev_light.h"

light_status_t light_status;

typedef struct {
    uint8_t  active;
    uint8_t  remain;           /* 남은 토글 횟수 */
    uint8_t  phase_on;         /* 현재 반주기가 켜짐인지 꺼짐인지 */
	light_status_t last_staus;    /* 깜빡임이 끝난 뒤 복귀할 상태 */
    uint32_t period_us;   		/* hal_clock 과 동일: ms * 1000 */
} light_blink_ctx_t;

static light_blink_ctx_t blink;


pwm_config_param_t my_light_pwm = {
	.pwm_Cycle_CNT = PWM_CYCLE_CNT,
	.pwm_Init_Duty_CNT = 0,
	.pwm_Pin = PWM4_PIN4,
	.pwm_Mode = PWM_POS,
	.pwm_CH = PWM4
};

/* V1.3: 모든 밝기 변경은 feat_pwm (페이드) 을 거쳐 light_hw_set 으로 출력된다 */
static void light_out(uint32_t duty)
{
	feat_pwm(duty);
}

void light_hw_set(uint32_t duty)
{
	pwm_duty_set(my_light_pwm.pwm_CH, (uint16_t)duty);
}

/*************************************************************************************************
 * @함수: dev_light_init
 * @기능: 램프 초기화
 * @파라미터: 없음
 * @반환: 없음
 ************************************************************************************************/
void dev_light_init(void)
{
	pwm_init(&my_light_pwm);
	log_printf("dev_light_init\n");
}

/*************************************************************************************************
 * @함수: dev_set_light_on_full
 * @기능: 램프 최대 점등
 * @파라미터: 없음
 * @반환: 없음
 ************************************************************************************************/
void dev_set_light_on_full(void)
{
	light_out(PCT2DUTY(param_get_on_duty()));
	light_status = LIGHT_STATUS_ON_FULL;
}

/*************************************************************************************************
 * @함수: dev_set_light_on_trg
 * @기능: 램프 1단계 밝기 점등
 * @파라미터: 없음
 * @반환: 없음
 ************************************************************************************************/
void dev_set_light_on_trg(void)
{
	light_out(PCT2DUTY(app_param.duty));
	light_status = LIGHT_STATUS_ON_TRG;
}

/*************************************************************************************************
 * @함수: dev_set_light_on_dim
 * @기능: 램프 2단계 밝기 점등
 * @파라미터: 없음
 * @반환: 없음
 ************************************************************************************************/
void dev_set_light_on_dim(void)
{
	light_out((PWM_CYCLE_CNT * app_param.dim_duty) / 100);
	light_status = LIGHT_STATUS_ON_DIM;
}

/*************************************************************************************************
 * @함수: dev_set_light_off
 * @기능: 램프 소등
 * @파라미터: 없음
 * @반환: 없음
 ************************************************************************************************/
void dev_set_light_off(void)
{
	light_out(0);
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
	if ((dev_get_light_status() == LIGHT_STATUS_ON_FULL) || (dev_get_light_status() == LIGHT_STATUS_ON_TRG))	// 점등 중에 깜빡일 때는 깜빡임 횟수가 짝수여야 함
	{
		blink.remain = flick_times + flick_times % 2; 
	} else {
		blink.remain = flick_times;   /* "깜빡임" 1회 = 켜짐 + 꺼짐 */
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

	// 한 번 깜빡이고 100ms 뒤 다시 깜빡임
	dev_light_ficker_dim();
}

// 1단계와 2단계 밝기 사이를 오가는 깜빡임 함수
void dev_light_ficker_dim(void)
{
	blink.remain--;
	if (!blink.remain)		// 깜빡임 횟수가 끝나면 목표 상태로 설정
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
		// 이전 상태가 1단계 또는 최대 점등이면
		if ((blink.phase_on == LIGHT_STATUS_ON_FULL) || (blink.phase_on == LIGHT_STATUS_ON_TRG))
		{
			light_out((PWM_CYCLE_CNT * param_get_dim_duty()) / 100);
		} else {
			light_out((PWM_CYCLE_CNT * param_get_duty()) / 100);
		}
	}
}

/*************************************************************************************************
 * V1.3 추가
 ************************************************************************************************/
/* 표시 시퀀서(부팅/확인)가 램프를 점유하는 동안의 상태. light_process 는 이 상태를 건드리지 않는다 */
void dev_light_set_status_seq(void)
{
	light_status = LIGHT_STATUS_SEQ;
}

/* 현재 상태 그대로 밝기만 다시 적용 (밝기 키 ±5 %, 0x02/0x06 등) */
void dev_light_reapply(void)
{
	switch (light_status) {
		case LIGHT_STATUS_ON_FULL: dev_set_light_on_full(); break;
		case LIGHT_STATUS_ON_TRG:  dev_set_light_on_trg();  break;
		case LIGHT_STATUS_ON_DIM:  dev_set_light_on_dim();  break;
		case LIGHT_STATUS_OFF:     dev_set_light_off();     break;
		default: break;
	}
}
