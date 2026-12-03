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
uint8_t ir_event_handle(uint32_t ircode, uint8_t is_ir, uint8_t press_sta);	// 返回1表示该键已通过2.4G转发
void record_start_time(void);
void light_into_dim(void);
void ble_sync_handle(uint32_t message);
void ble_sync_send(void);

#endif
