#ifndef __app_2g4_H__
#define __app_2g4_H__

#include "main.h"
#include "feature.h"

// 이력 데이터 항목
typedef struct {
    uint8_t data_id;      // 데이터 고유 번호
    uint8_t ev;           // 프레임 종류 (중복 판정은 종류 + ID)
    uint32_t timestamp;    // 수신 타임스탬프
    uint8_t  valid;        // 유효 표시
} history_item_t;

/******************** ******************* 블루투스 관련 매크로 정의 ********************/
#define RF_2G4_FREQ	   		   (2420)     			// 2402Mhz = 37 채널, 2426Mhz = 38 채널, 2480Mhz = 39 채널
#define RF_2G4_CHANNEL	   	   (RF_2G4_FREQ-2364)   // 사설 2.4G 주파수 범위 2364Mhz~2520Mhz, 이 계산은 사용자가 신경 쓸 필요 없음

#define MAC_ADDR_BASE 0x1003f000
#define CREATE_ID_SEPARATED_MS			3000		// 새 id 정보를 만드는 시간 간격
#define SEND_TIMES						15

void app_rf_2g4_init(void);
void rf_2g4_process(void);
void rf_2g4_send_data(void);
void rf_2g4_send_data_ir(void);
void rf_2g4_sync_init(uint32_t data);
void rf_2g4_sync(void);
void rf_2g4_recv_data(void);
uint8_t is_data_id_exist(uint8_t ev, uint8_t id);
void add_data_id(uint8_t ev, uint8_t id);
void clean_expired_data_id(void);
uint8_t create_unique_id(void);
void rf_2g4_creatAndSend_data(void);
uint8_t rf_2g4_reward_data(uint8_t group, uint8_t ev, uint8_t id, uint32_t payload);
uint8_t rf_2g4_reward_data_ir(uint8_t group, uint8_t id, uint32_t ircode, uint8_t press_status);
void rf_2g4_send_bugger(void);
void rf_2g4_send_ir(uint32_t ir_code, uint8_t press_status);

extern uint8_t adv_rx_data_buf[];

#endif