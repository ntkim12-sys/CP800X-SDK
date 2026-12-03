#ifndef __EVENT_H__
#define __EVENT_H__

#include "include.h"

typedef enum {
    EVENT_NONE,
    EVENT_IR,
    EVENT_RADAR,
    EVENT_BLE,
    EVENT_LIGHT_SENSOR,
    EVENT_BLE_SYNC,     // 2.4G 설정 동기화 프레임 (프레임 종류 값 5, V1.2 와 같음)
} event_type_t;

typedef struct {
	uint8_t type;	//이벤트 종류
	uint32_t data;	//이벤트 데이터
	uint8_t group;	// 2.4G 프레임: 그룹 번호
	uint8_t ev;	// 2.4G 프레임: 프레임 종류
	uint8_t id;	// 2.4G 프레임: 데이터 ID
	uint8_t press;	// 2.4G 프레임: 누름 상태 / 부가 값
} event_msg_t;

void event_init(void);
void event_send(uint8_t type, uint32_t data);
void event_send_ble(uint8_t group, uint8_t ev, uint8_t id, uint32_t payload, uint8_t press);
uint8_t event_get(event_msg_t *msg);
uint8_t event_available(void);

#endif