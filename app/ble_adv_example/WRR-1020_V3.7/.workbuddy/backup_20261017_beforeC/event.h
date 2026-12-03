#ifndef __EVENT_H__
#define __EVENT_H__

#include "include.h"

typedef enum {
    EVENT_NONE,
    EVENT_IR,
    EVENT_RADAR,
    EVENT_BLE,
    EVENT_LIGHT_SENSOR,
	EVENT_BLE_SYNC
} event_type_t;

typedef struct {
	uint8_t type;	//事件类型
	uint32_t data;	//事件数据
	uint8_t group;	//2.4G帧：组号
	uint8_t ev;		//2.4G帧：帧内事件类型
	uint8_t id;		//2.4G帧：数据ID
	uint8_t press;	//2.4G帧：按键状态
} event_msg_t;

void event_init(void);
void event_send(uint8_t type, uint32_t data);
void event_send_ble(uint8_t group, uint8_t ev, uint8_t id, uint32_t payload, uint8_t press);
uint8_t event_get(event_msg_t *msg);
uint8_t event_available(void);

#endif