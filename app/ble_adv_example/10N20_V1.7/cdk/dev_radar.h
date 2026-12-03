/*************************************************************************************************
 * @file       dev_radar.h
 * @brief      FILT_VO(AT10 IF 출력) 샘플링, 대역 필터, 에너지 / 노이즈 플로어
 ************************************************************************************************/
#ifndef __DEV_RADAR_H__
#define __DEV_RADAR_H__

#include "app.h"

void dev_radar_init(void);              /* AT10 초기화 + 샘플러 시작 */
void dev_radar_process(void);           /* 메인 루프 : 샘플 하나 처리 */
void dev_radar_sample_isr(void);        /* TIMER1 인터럽트 */
void dev_radar_pause(void);             /* 적외선 수신 중 샘플링을 200 ms 멈춤 */
void dev_radar_floor_speed(uint32_t n); /* 노이즈 플로어 상향에 필요한 안정 창 수 (점등 8, 대기 32) */

#endif
