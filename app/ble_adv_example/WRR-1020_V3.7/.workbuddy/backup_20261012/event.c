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
