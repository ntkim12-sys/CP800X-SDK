#ifndef	__DEV_LIGHT_H__ 
#define	__DEV_LIGHT_H__
#include "include.h"
#include "param.h"
#include "driver_clkcal.h"
#include "driver_timer.h"

typedef enum {
	LIGHT_STATUS_OFF,   	// 灭灯
    LIGHT_STATUS_ON_FULL,   // 亮灯
	LIGHT_STATUS_ON_TRG,
	LIGHT_STATUS_ON_DIM,
	LIGHT_STATUS_FILCK
} light_status_t;

/* PWM测试参数宏定义 ----------------------------------------------------------*/
#define PWM_FREQ           (4000)      			// 1KHz频率,PWM周期（单位：Hz），在不分频的情况下，最低频率为183Hz,即65535/12M = 183Hz
#define PWM_CYCLE_CNT      (12000000/PWM_FREQ) 		// 周期计数器值（PWM 默认12MHz时钟），频率=12MHz/PWM_FREQ
#define DUTY_STEPS         (100)        			// 占空比分级数
#define DEAD_TIME_US       (5)         			 	// 死区时间5us（单位：us）,最大值为1009 PWM CLK cycle,即1009/12M = 84us
#define DEAD_TIME_CNT      (12 * DEAD_TIME_US) 	 	// 死区计数器值

void dev_light_init(void);
void dev_set_light_on_full(void);
void dev_set_light_on_trg(void);
void dev_set_light_on_dim(void);
void dev_set_light_off(void);
light_status_t dev_get_light_status(void);
void dev_light_ficker_dim(void);
void dev_light_ficker_start(uint32_t period_ms, uint8_t flick_times, light_status_t last_staus);

#endif
