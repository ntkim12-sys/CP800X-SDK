#ifndef __PARAM_H__
#define __PARAM_H__

#include "include.h"
#include "driver_flash.h"
#include "user_config.h"

typedef struct {
	uint8_t mode;
	uint8_t radar_enable;
	uint8_t duty;
	uint8_t dim_duty;
	uint32_t radar_sensitivity;
	uint32_t delay;
	uint32_t dim_delay;
	uint16_t light_threshold;
	uint8_t group;
	uint8_t on_duty;
	/* V1.3 확장 (0xFF = 플래시에 아직 없음 → 기본값) */
	uint8_t fx_fade;		// 페이드 켬(1)/끔(0)
	uint8_t fx_chase;		// 순차 점등 켬(1)/끔(0)
	uint8_t fx_pos;			// 순차 점등 순번 (0 = 미학습, 최대 31)
} params;

#define FLASH_ADDR_BASE  	(FLASH_BASE_ADDR + FLASH_TOTAL_SIZE - FLASH_TAIL_RS)
#define PARAMS_SIZE			sizeof(params)
#define PARAM_MAGIC_WORD	0xA5A5A5A5

typedef enum
{
	PARAM_LAMP_MODE,
	PARAM_SENSOR_MODE,
	PARAM_OFF_MODE
}param_mode;

#define PARAM_GROUP_1						1
#define PARAM_GROUP_2						2
#define PARAM_GROUP_3						3
#define PARAM_GROUP_4						4
#define PARAM_POWER_100						ON_PCT_KEY_02
#define PARAM_POWER_50						ON_PCT_KEY_06
/*********************레이더 임계**************/
#define PARAM_DETECTION_RANGE_LEVEL1		SENS_KEY_08
#define PARAM_DETECTION_RANGE_LEVEL2		SENS_KEY_09
#define PARAM_DETECTION_RANGE_LEVEL3		SENS_KEY_0C
#define PARAM_DETECTION_RANGE_LEVEL4		SENS_KEY_0D
#define PARAM_DETECTION_RANGE_LEVEL5		SENS_KEY_0D_LONG
#define PARAM_DETECTION_RANGE_SENSOR		SENS_FACTORY
/*********************************/
#define PARAM_DIMMING_LEVEL_0				STANDBY_PCT_KEY_0A
#define PARAM_DIMMING_LEVLE_10				STANDBY_PCT_KEY_0B
#define PARAM_DIMMING_LEVEL_20				STANDBY_PCT_KEY_0E
#define PARAM_DIMMING_LEVEL_30				STANDBY_PCT_KEY_0F
#define PARAM_ON_TIMER_2S					(HOLD_KEY_10_LONG * 1000)
#define PARAM_ON_TIMER_10S					(HOLD_KEY_10 * 1000)
#define PARAM_ON_TIMER_15S					(HOLD_FIRST_BOOT * 1000)
#define PARAM_ON_TIMER_1F					(HOLD_KEY_1F * 1000)
#define PARAM_ON_TIMER_20S					(HOLD_KEY_11 * 1000)
#define PARAM_ON_TIMER_30S					(HOLD_KEY_14 * 1000)
#define PARAM_ON_TIMER_60S					(HOLD_KEY_15 * 1000)
#define PARAM_ON_TIMER_3MIN					(HOLD_KEY_11_LONG * 1000)
#define PARAM_ON_TIMER_5MIN					(HOLD_KEY_14_LONG * 1000)
#define PARAM_ON_TIMER_10MIN				(HOLD_KEY_15_LONG * 1000)
/*********************광센서 임계**************/
#define PARAM_LUX_LEVEL_1					LUX_KEY_12
#define PARAM_LUX_LEVEL_2					LUX_KEY_16
#define PARAM_LUX_NIGHT						LUX_KEY_13
#define PARAM_LUX_DAY						LUX_KEY_17
/*********************************/

extern params app_param;

void param_init(void);
void param_default(void);
void param_load(void);
void param_save(void);

void param_set_mode(uint8_t val, uint8_t auto_save);
void param_set_radar_enable(uint8_t val, uint8_t auto_save);
void param_set_light_threshold(uint16_t val, uint8_t auto_save);
void param_set_radar_sensitivity(uint32_t val, uint8_t auto_save);
void param_set_delay(uint32_t val, uint8_t auto_save);
void param_set_dim_delay(uint32_t val, uint8_t auto_save);
void param_set_duty(uint8_t val, uint8_t auto_save);
void param_set_dim_duty(uint8_t val, uint8_t auto_save);
void param_set_group(uint8_t val, uint8_t auto_save);
void param_set_on_duty(uint8_t val, uint8_t auto_save);
void param_set_fx(uint8_t fade, uint8_t chase, uint8_t pos, uint8_t auto_save);

// ===== 추가한 Get 함수 선언 =====
uint8_t param_get_mode(void);
uint8_t param_get_radar_enable(void);
uint16_t param_get_light_threshold(void);
uint32_t param_get_radar_sensitivity(void);
uint32_t param_get_delay(void);
uint32_t param_get_dim_delay(void);
uint8_t param_get_duty(void);
uint8_t param_get_dim_duty(void);
uint8_t param_get_group(void);
uint8_t param_get_on_duty(void);
uint8_t param_get_fx_fade(void);
uint8_t param_get_fx_chase(void);
uint8_t param_get_fx_pos(void);

#endif
