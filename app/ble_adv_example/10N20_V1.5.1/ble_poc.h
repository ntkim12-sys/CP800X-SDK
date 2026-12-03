/*************************************************************************************************
 * @file       ble_poc.h
 * @brief      BLE 앱 1 단계 : 실현 시험 (폰 광고 수신, 램프 상태 광고)
 *
 *  램프는 대부분 그룹 채널(2420 MHz)을 듣고, 짧은 구간만 BLE 광고 채널 37 (2402 MHz) 을 듣는다.
 *  이 단계에서는 폰의 명령을 적용하지 않고 수신율만 UART 로 센다.
 *
 *  폰 시험 광고 (nRF Connect, 연결 불가)
 *    - 광고 데이터 전체가 정확히 31 바이트여야 받을 수 있음 (램프는 39 B 고정 길이로 수신)
 *    - Manufacturer data, Company ID FFFF, 데이터 : 10 01 tt 00 00 ...  (tt = 아무 값, 로그에 표시)
 *        데이터 27 B (Flags 가 없을 때)  또는  24 B (폰이 Flags 3 B 를 붙일 때)
 ************************************************************************************************/
#ifndef __BLE_POC_H__
#define __BLE_POC_H__

#include "app.h"

void     ble_poc_rx(const uint8_t *d);                  /* RF 인터럽트 : 램프 프레임이 아닌 것 */
uint16_t ble_poc_rx_channel(uint16_t group_channel);    /* 지금 들을 채널 */
void     ble_poc_task(void);                            /* 상태 광고, 수신율 집계 */
void     ble_poc_group_busy(void);                      /* 새 그룹 명령을 보냄 / 받음 */

#endif
