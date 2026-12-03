/*************************************************************************************************
 * @file       lamp.h
 * @brief      램프 상태 머신, 페이드, 부팅/확인 표시, 상태 LED
 ************************************************************************************************/
#ifndef __LAMP_H__
#define __LAMP_H__

#include "app.h"

typedef enum {
    LAMP_OFF,           /* 꺼짐 */
    LAMP_MANUAL,        /* 수동 점등 */
    LAMP_ON,            /* 감지 점등 */
    LAMP_STANDBY,       /* 대기(디밍) */
    LAMP_SEQ,           /* 부팅/확인 표시 중 (감지 무시) */
    LAMP_RECHECK,       /* V1.7.1 조도 재확인 : 30 분 연속 점등 뒤 1 초 소등하고 조도 측정 (감지 무시) */
    LAMP_DAY            /* V1.7.1 주간 소등 : 재확인에서 밝음 → 0 %, 실시간 조도로 야간이 되면 대기로 */
} lamp_state_t;

typedef enum {
    SEQ_NONE,
    SEQ_BOOT,           /* 10 % → 점등 → 30 % → 점등 → 소등 2 s  (부팅, 그룹 확장, 순차 점등 켬/끔) */
    SEQ_ACK             /* 꺼짐-켜짐-꺼짐-켜짐 200 ms → 꺼짐 200 ms  (리모컨 입력 확인) */
} lamp_seq_t;

void         lamp_init(void);
void         lamp_boot_fade_in(uint32_t ms);    /* 부팅: 10 % → 점등 밝기 (ms 동안, 끝날 때까지 돌아오지 않음) */
void         lamp_task(void);

lamp_state_t lamp_state(void);
uint8_t      lamp_motion_allowed(void);         /* 지금 감지로 켜도 되는가 */
uint8_t      lamp_em_active(void);              /* V1.7.1 EM 입력(P21 Low)으로 50 % 강제 점등 중 */
void         lamp_on_by_motion(void);
void         lamp_apply_mode(void);             /* 현재 모드의 "자동 동작" 상태로 */
void         lamp_restore(lamp_state_t prev);   /* 표시 없이 현재 모드/밝기를 반영 (prev = 키를 누르기 전 상태) */
void         lamp_refresh_brightness(void);     /* 점등/수동 중이면 새 밝기로 */

void         lamp_seq_start(lamp_seq_t kind, uint8_t first_step);
void         lamp_seq_abort(void);
uint8_t      lamp_seq_running(void);

void         lamp_led_motion(void);             /* 감지가 있었음 */
void         lamp_led_remote(void);             /* 리모컨 수신 */
uint8_t      lamp_motion_recent(uint32_t within_ms);   /* 최근 감지 여부 (within_ms ≤ 1000) */

#endif
