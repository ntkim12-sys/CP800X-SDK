#include "event.h"

#define EVENT_QUEUE_MAX 20
event_msg_t event_queue[EVENT_QUEUE_MAX];
uint8_t write_idx;
uint8_t read_idx;

/**
 * @brief 이벤트 큐 초기화
 * @param 없음
 * @return 없음
 * @note 읽기/쓰기 인덱스를 0 으로 초기화
 */
void event_init(void)
{
	write_idx = 0;
	read_idx = 0;
	log_printf("event_init\n");
}

/**
 * @brief 이벤트 송신
 * @param 없음
 * @return 없음
 * @note 이벤트를 큐에 씀
 */
void event_send(uint8_t type, uint32_t data)
{
	event_queue[write_idx].type = type;
	event_queue[write_idx].data = data;
	event_queue[write_idx].group = 0;
	event_queue[write_idx].ev = 0;
	event_queue[write_idx].id = 0;
	event_queue[write_idx].press = 0;
	write_idx = (write_idx + 1) % EVENT_QUEUE_MAX;
}

/**
 * @brief 2.4G 수신 이벤트 송신 (RF 인터럽트에서 호출)
 * @note 프레임 필드를 이벤트에 함께 담음. 공용 수신 버퍼는 다음 프레임이 덮어쓰므로 메인 루프에서 다시 읽지 않음
 */
void event_send_ble(uint8_t group, uint8_t ev, uint8_t id, uint32_t payload, uint8_t press)
{
	event_queue[write_idx].type = EVENT_BLE;
	event_queue[write_idx].data = payload;
	event_queue[write_idx].group = group;
	event_queue[write_idx].ev = ev;
	event_queue[write_idx].id = id;
	event_queue[write_idx].press = press;
	write_idx = (write_idx + 1) % EVENT_QUEUE_MAX;
}

/**
 * @brief 이벤트 얻기
 * @param 없음
 * @return 실행 상태, 0 = 얻은 이벤트 없음, 1 = 이벤트 얻기 성공
 * @note 이벤트 큐에서 하나를 꺼냄
 */
uint8_t event_get(event_msg_t *msg)
{
	if (event_available())
	{
		*msg = event_queue[read_idx];
		read_idx = (read_idx + 1) % EVENT_QUEUE_MAX;
		return 1;
	}
	return 0;
}

/**
 * @brief 이벤트가 있는지 판단
 * @param 없음
 * @return 실행 상태, 1 = 처리할 이벤트 있음
 * @note 없음
 */
uint8_t event_available(void)
{
	return (write_idx != read_idx);
}
