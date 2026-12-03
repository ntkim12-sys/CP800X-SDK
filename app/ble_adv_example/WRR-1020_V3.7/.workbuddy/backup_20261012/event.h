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
} event_msg_t;

void event_init(void);
void event_send(uint8_t type, uint32_t data);
uint8_t event_get(event_msg_t *msg);
uint8_t event_available(void);

#endif