/*************************************************************************************************
 * @file       app_viot_handler.h
 * @brief      VIOT协议按键回调函数
 * @version    1.0.0
 * @date       2025.11.06
 * @note      
 ************************************************************************************************/
#ifndef _APP_VIOT_HANDLER_H_
#define _APP_VIOT_HANDLER_H_

#include <stdint.h>
#include <stdbool.h>
#include "ble_viot.h"


#ifndef ADV_CHANNEL_BIT_37
#define ADV_CHANNEL_BIT_37  (0x01)
#endif

/* MAC地址定义 */
extern uint8_t* MAC_ADDR;

/* 函数参数结构 */
typedef struct
{
    uint8_t para_a;
    uint8_t para_b;
    uint8_t para_c;
    uint8_t para_d;
} str_fun_para;


/* 状态存储结构*/
typedef struct
{
    uint8_t sys_reset_cause;
    uint8_t current_group_index;
    uint16_t tx_count;
    uint16_t rand_seed;
    uint16_t rfu;
} str_retention_memory;

/* BLE数据包发送配置）*/
#define SEND_BEACON_MAX_TIMES   (50)    // 每次按键发送100次
#define SEND_BEACON_INTERVAL    (10)    // 每次发送间隔3ms
#define SEND_BEACON_CHANNEL     ADV_CHANNEL_BIT_37

/* 发包队列配置 */
//#define ADV_QUEUE_SIZE          (1)    

/* MAC地址字节序反转函数 */
void reverse_mac_address(const uint8_t* src, uint8_t* dst);


/* 全局变量声明 */
extern volatile uint8_t send_packet_request;

/* BLE广播发送函数声明 */
void ble_adv_send(uint8_t type, const uint8_t* data, uint8_t data_len, uint16_t tx_num, uint16_t interval_ms, uint8_t tx_chmap);
void ble_adv_process(void);             // 主循环发包处理函数
void ble_adv_stop(uint8_t adv_type);    // 停止广播发送
void ble_adv_timer_init(void);          // 初始化广播发送

/* 基础函数 */
void ble_packet_init(void);
uint8_t ble_packet_send(void);
void null_handler(str_fun_para* para);

/* 按键处理回调函数 */
void key_short_handler(str_fun_para* para);
void key_long_handler(str_fun_para* para);
void key_release_handler(str_fun_para* para);

#endif
