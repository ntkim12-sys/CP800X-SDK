#ifndef	__DEV_LIGHT_H__ 
#define	__DEV_LIGHT_H__
#include "include.h"
#include "param.h"
#include "driver_clkcal.h"
#include "driver_timer.h"
#include "user_config.h"
#include "feature.h"

typedef enum {
	LIGHT_STATUS_OFF,   	// 소등
    LIGHT_STATUS_ON_FULL,   // 점등
	LIGHT_STATUS_ON_TRG,
	LIGHT_STATUS_ON_DIM,
	LIGHT_STATUS_FILCK,
	LIGHT_STATUS_SEQ		// V1.3: 부팅/확인 표시 시퀀서가 점유 중
} light_status_t;

/* PWM 테스트 파라미터 매크로 정의 ----------------------------------------------------------*/
#define PWM_FREQ           (4000)      			// 1KHz 주파수, PWM 주기 (단위: Hz), 분주하지 않으면 최저 주파수는 183Hz, 즉 65535/12M = 183Hz
#define PWM_CYCLE_CNT      (12000000/PWM_FREQ) 		// 주기 카운터 값 (PWM 기본 12MHz 클럭), 주파수=12MHz/PWM_FREQ
#define DUTY_STEPS         (100)        			// 듀티 분할 단계 수
#define DEAD_TIME_US       (5)         			 	// 데드타임 5us (단위: us), 최대값은 1009 PWM CLK cycle, 즉 1009/12M = 84us
#define DEAD_TIME_CNT      (12 * DEAD_TIME_US) 	 	// 데드타임 카운터 값

void dev_light_init(void);
void dev_set_light_on_full(void);
void dev_set_light_on_trg(void);
void dev_set_light_on_dim(void);
void dev_set_light_off(void);
light_status_t dev_get_light_status(void);
void dev_light_ficker_dim(void);
void light_hw_set(uint32_t duty);		// 하드웨어 PWM 직접 출력 (feature.c 페이드 엔진이 사용)
void dev_light_set_status_seq(void);
void dev_light_reapply(void);
void dev_light_ficker_start(uint32_t period_ms, uint8_t flick_times, light_status_t last_staus);

#endif
