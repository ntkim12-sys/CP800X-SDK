#ifndef __app_2g4_H__
#define __app_2g4_H__

#include "main.h"

// 历史数据条目
typedef struct {
    uint32_t timestamp;    // 接收时间戳
    uint8_t data_id;      // 数据唯一编号
    uint8_t ev;           // 帧内事件类型（去重键的第一维）
    uint8_t  valid;        // 有效标记
} history_item_t;

/******************** 蓝牙相关宏定义 ********************/
#define RF_2G4_FREQ	   		   (2420)     			// 2402Mhz代表37信道、2426Mhz代表38信道、2480Mhz代表39信道
#define RF_2G4_CHANNEL	   	   (RF_2G4_FREQ-2364)   // 私有2.4G频率范围2364Mhz~2520Mhz,这部分计算用户可以不用管

#define MAC_ADDR_BASE 0x1003f000
#define CREATE_ID_SEPARATED_MS			3000		// 创建新的id信息的时间间隔
#define SEND_TIMES						15

void app_rf_2g4_init(void);
void rf_2g4_process(void);
void rf_2g4_send_data(void);
void rf_2g4_recv_data(void);
uint8_t is_data_id_exist(uint8_t ev, uint8_t id);
void add_data_id(uint8_t ev, uint8_t id);
void clean_expired_data_id(void);
uint8_t create_unique_id(void);
void rf_2g4_creatAndSend_data(void);
uint8_t rf_2g4_reward_data(uint8_t group, uint8_t ev, uint8_t id, uint32_t payload);
uint8_t rf_2g4_reward_data_ir(uint8_t group, uint8_t id, uint32_t ircode, uint8_t press_status);
void rf_2g4_send_data_ir(void);
void rf_2g4_send_bugger(void);
void rf_2g4_send_ir(uint32_t ir_code, uint8_t press_status);
static inline uint8_t queue_is_full(void);
static inline void queue_pop_oldest(void);
static inline void queue_push(history_item_t item);
void rf_2g4_sync_init(uint32_t data);
void rf_2g4_sync(void);
uint8_t rf_2g4_get_group(void);

extern uint8_t adv_rx_data_buf[];

#endif