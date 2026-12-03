/*************************************************************************************************
 * @file       ir_receiver.h
 * @brief      적외선 수신 (NEC, GPIO1)
 *
 *  인터럽트는 "새 누름" 만 큐에 넣고, 누르는 중인지는 마지막 수신 엣지 시각으로 판단한다.
 *  리피트 프레임 해석에 의존하지 않으므로, 플래시를 지우는 동안 인터럽트가 밀려도 판정이 유지된다.
 ************************************************************************************************/
#ifndef __IR_RECEIVER_H__
#define __IR_RECEIVER_H__

#include "app.h"

#define IR_RECEIVER_PIN     (1 << GPIO_PIN1)
#define IR_RELEASE_US       120000U     /* 이 시간 동안 엣지가 없으면 손 뗌 (리피트 108 ms 간격) */

/* 하강 엣지 간격 [us] */
#define NEC_LEAD_MIN        8000
#define NEC_LEAD_MAX        16625
#define NEC_REPEAT_MIN      8000
#define NEC_REPEAT_MAX      12000
#define NEC_LOGIC1_MIN      1800
#define NEC_LOGIC1_MAX      2550
#define NEC_LOGIC0_MIN      900
#define NEC_LOGIC0_MAX      1500

typedef struct {
    uint32_t code;      /* [31:24] ~키  [23:16] 키  [15:0] 주소 */
    uint32_t t0;        /* 첫 프레임 시각 (ir_now 기준) */
} ir_press_t;

void     ir_init(void (*gap_callback)(void));   /* gap_callback : 신호 시작/긴 간격마다 (인터럽트) */
void     ir_isr(void);
uint8_t  ir_take_press(ir_press_t *p);          /* 새 누름을 하나 꺼냄 */
uint8_t  ir_key_held(void);                     /* 마지막 누름의 키를 아직 누르고 있는가 */
uint32_t ir_now(void);                          /* 1 us 타이머 */
uint32_t ir_last_edge(void);
void     ir_log_task(void);                     /* 버린 타사 코드 출력 */

#endif
