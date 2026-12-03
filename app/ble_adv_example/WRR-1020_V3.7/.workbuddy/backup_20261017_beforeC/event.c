#include "event.h"

#define EVENT_QUEUE_MAX 20
event_msg_t event_queue[EVENT_QUEUE_MAX];
uint8_t write_idx;
uint8_t read_idx;

/**
 * @brief 事件队列初始化
 * @param 无
 * @return 无
 * @note 初始化读写标识为0
 */
void event_init(void)
{
	write_idx = 0;
	read_idx = 0;
	log_printf("event_init\n");
}

/**
 * @brief 事件发送
 * @param 无
 * @return 无
 * @note 将事件写入队列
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
 * @brief 2.4G接收事件发送（携带整帧快照）
 * @param group 组号
 * @param ev 帧内事件类型
 * @param id 数据ID
 * @param payload 载荷（红外码/同步数据）
 * @param press 按键状态
 * @return 无
 * @note 在射频接收中断里调用；把整帧关键字段随事件传给主循环，
 *       主循环不必再回读共享接收缓冲，避免被随后收到的雷达帧覆盖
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
 * @brief 事件获取
 * @param 无
 * @return 程序执行状态，0表示无事件获取，1成功获取事件
 * @note 从事件队列中取出队列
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
 * @brief 判断是否有事件
 * @param 无
 * @return 程序执行状态，1为有事件待处理
 * @note 无
 */
uint8_t event_available(void)
{
	return (write_idx != read_idx);
}
