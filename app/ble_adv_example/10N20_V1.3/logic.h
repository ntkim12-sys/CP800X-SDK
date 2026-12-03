#ifndef __LOGIC_H__
#define __LOGIC_H__

#include "include.h"
#include "main.h"
#include "dev_ls.h"
#include "dev_light.h"
#include "hal_clock.h"
#include "ir_receiver.h"
#include "app_2g4.h"
#include "dev_ir_code.h"
#include "user_config.h"
#include "feature.h"

#define FLICKER_PERIODS_MS			500

void ir_handle(uint32_t data);
void radar_handle(uint32_t data);
void ble_handle(uint32_t data);
void light_sensor_handle(uint32_t data);
void light_process(void);
void app_process_events(void);
void ir_process(void);
void radar_light_on(void);
uint8_t radar_event_condition(void);
void eliminate_dithering_run(void);
uint8_t ir_event_handle(uint32_t ircode, uint8_t is_ir, uint8_t press_sta);	// 1 반환 = 이 키를 2.4G 로 중계했음
void record_start_time(void);
void light_into_dim(void);

#endif
