/*************************************************************************************************
 * @file       chase.h
 * @brief      순차 점등 + 1 회 걷기 순번 학습 (WRR-1020 chase)
 ************************************************************************************************/
#ifndef __CHASE_H__
#define __CHASE_H__

#include "app.h"

void     chase_learn_begin(void);               /* 순차 점등 켬 + 순번 학습 시작 */
void     chase_disable(void);                   /* 순차 점등 끔 */
void     chase_claim_from_group(uint8_t pos, uint8_t id);
uint32_t chase_motion_payload(void);            /* 내 감지 프레임에 실을 데이터 */
void     chase_motion_from_group(uint32_t data);
void     chase_task(void);

#endif
