#ifndef __PARAM_H__
#define __PARAM_H__

#include "include.h"
#include "driver_flash.h"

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
#define PARAM_POWER_100						100
#define PARAM_POWER_50						50
/***********雷达阈值**************/
#define PARAM_DETECTION_RANGE_LEVEL1		80000
#define PARAM_DETECTION_RANGE_LEVEL2		60000
#define PARAM_DETECTION_RANGE_LEVEL3		40000
#define PARAM_DETECTION_RANGE_LEVEL4		30000
#define PARAM_DETECTION_RANGE_LEVEL5		38000
#define PARAM_DETECTION_RANGE_SENSOR		100000
/*********************************/
#define PARAM_DIMMING_LEVEL_0				0
#define PARAM_DIMMING_LEVLE_10				10
#define PARAM_DIMMING_LEVEL_20				20
#define PARAM_DIMMING_LEVEL_30				30
#define PARAM_ON_TIMER_2S					 2 * 1000
#define PARAM_ON_TIMER_10S					10 * 1000
#define PARAM_ON_TIMER_15S					15 * 1000
#define PARAM_ON_TIMER_20S					20 * 1000
#define PARAM_ON_TIMER_30S					30 * 1000
#define PARAM_ON_TIMER_60S					60 * 1000
#define PARAM_ON_TIMER_3MIN					180 * 1000
#define PARAM_ON_TIMER_5MIN					300 * 1000
#define PARAM_ON_TIMER_10MIN				600 * 1000
/***********光敏阈值**************/
#define PARAM_LUX_LEVEL_1					2400
#define PARAM_LUX_LEVEL_2					2220
#define PARAM_LUX_NIGHT						187
#define PARAM_LUX_DAY						0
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

// ===== 新增 Get 函数声明 =====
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

#endif
