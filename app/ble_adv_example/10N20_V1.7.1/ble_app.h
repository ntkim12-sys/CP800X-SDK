/*************************************************************************************************
 * @file       ble_app.h
 * @brief      안드로이드 앱 연동 (ble_app/PROTOCOL_v1_draft.md, 규격 v1)
 *
 *  램프는 대부분 그룹 채널(2420 MHz)을 듣고, 짧은 구간만 BLE 광고 채널 37 (2402 MHz) 을 듣는다.
 *  폰의 명령은 인증한 뒤 적용하고 2420 그룹으로 전달한다. 상태는 BLE 광고로 알린다.
 ************************************************************************************************/
#ifndef __BLE_APP_H__
#define __BLE_APP_H__

#include "app.h"

void     ble_stack_paint(void);                         /* main() 의 맨 처음에 (진단 로그의 스택 사용량) */
void     ble_init(void);                                /* 저장한 현장 키를 읽음. settings_init() 뒤에 */
void     ble_rx(const uint8_t *d);                      /* RF 인터럽트 : 램프 프레임이 아닌 것 */
uint16_t ble_rx_channel(uint16_t group_channel);        /* 지금 들을 채널 */
void     ble_task(void);                                /* 명령 처리, 상태 광고, 키 저장 */
void     ble_group_busy(void);                          /* 새 그룹 명령을 보냄 / 받음 */
void     ble_note_detect(void);                         /* 이 램프가 직접 감지함 */
void     ble_register_open(void);                       /* 리모컨 1E 길게 : 키 등록 창 */
void     ble_apply_from_group(uint32_t code, uint32_t seq);     /* 그룹 중계로 받은 앱 명령 */

#endif
