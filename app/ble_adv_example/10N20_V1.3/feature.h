/*************************************************************************************************
 * @file       feature.h
 * @brief      10N20 V1.3 확장 기능 (V1.2 바이너리 패치 patch/cave/cave.c 를 소스로 옮긴 것)
 *
 *   - 페이드            : feat_pwm (모든 밝기 변경이 거쳐 감), feat_task 가 10 ms 마다 진행
 *   - 표시 시퀀서       : 부팅(SEQ_BOOT) / 확인(SEQ_ACK) — WRR-1020 과 같은 순서·시간
 *   - 감지 판정         : FILT / AT10 / AND / OR / VERIFY, AT10 출력 GPIO 폴링, 자동 전환
 *   - 순차 점등         : 순번 학습 + 파동 지연 점등 (패치 전용 명령은 IR 중계 패킷에 실음)
 *   - 상태 LED          : 감지 중 + 리모컨 명령 뒤 200 ms
 *   - 밝기 ±5 %, 그룹 ID 확장, 0x1F 길게(공장 초기화 + 감도 최대), 0x02/0x06 길게(페이드 켬/끔)
 *
 *  설정값은 user_config.h
 ************************************************************************************************/
#ifndef __FEATURE_H__
#define __FEATURE_H__

#include <stdint.h>
#include "user_config.h"

/* 표시 시퀀서 종류 */
#define SEQ_NONE        0U
#define SEQ_BOOT        1U      /* 점등 → 30 % → 점등 → 소등 (부팅, 그룹 확장 완료, 순차 점등 켬/끔) */
#define SEQ_ACK         2U      /* 꺼짐-켜짐-꺼짐-켜짐-꺼짐 200 ms 씩 (설정 키 확인) */

/* 패치 전용 무선 명령 (원본 IR 중계 패킷에 실음, 명령 바이트 0x5C 는 원본이 모르는 값) */
#define CMD_CUSTOM      0x5CU
#define SUB_LEARN       1U
#define SUB_OFF         2U
#define SUB_CLAIM       3U
#define SUB_BR_UP       4U
#define SUB_BR_DN       5U
#define WAVE_MARK       0xC5U   /* 감지 패킷 데이터 4 B: [WAVE_MARK, 순번, 확인, 확인] */

/* ── 초기화 / 주기 처리 ── */
void feat_init(void);                       /* param_init 뒤, dev_radar_init 앞 */
void feat_boot_fade_in(void);               /* record_start_time 뒤: 10 % → 점등 1 s (블로킹) */
void feat_boot_display(void);               /* app_init 맨 끝 (WRR 부팅 표시) */
void feat_task(void);                       /* 메인 루프마다 */

/* ── 램프 출력 (페이드) ── */
void feat_pwm(uint32_t duty);               /* dev_light.c 의 모든 밝기 변경 */
void feat_set_remote(uint8_t on);           /* 1 = 리모컨이 일으킨 변경 (FADE_REMOTE) */

/* ── 표시 시퀀서 ── */
void feat_seq_start(uint32_t kind, uint32_t first);
void feat_seq_abort(void);
uint8_t feat_seq_active(void);

/* ── 리모컨 누름 (IR ISR 에서 호출, 처리는 feat_task) ── */
void feat_ir_press_isr(uint32_t ircode);
uint8_t feat_press_ack_shown(void);         /* 이번 누름에서 확인 표시를 이미 했는가 */
uint8_t feat_long_ack_done(void);
void feat_long_ack_mark(void);
void feat_long_seen(void);                  /* 자기 리모컨의 길게 명령을 처리함 */
void feat_ir_seen(void);                    /* 리모컨 명령 처리 (LED 200 ms) */
uint8_t feat_key_press_ack(uint32_t key);   /* 짧게 누름에 확인 표시를 하는 키인가 */

/* ── 그룹 ID 확장 ── */
uint32_t feat_grp_ext_add(uint32_t key);    /* 00 01 04 05 → 4, 08 09 0C 0D → 8, 0A 0B 0E 0F → 12, 그 외 0 */
uint32_t feat_key_idx(uint32_t key);        /* 위치 0~3 */
uint8_t feat_grp_win_open(void);
void feat_grp_win_set(uint8_t open);

/* ── 감지 판정 (dev_radar.c 가 128 샘플 창마다 호출) ── */
void feat_filt_window(uint32_t win_energy, uint32_t sum4, uint32_t floor_, uint32_t th);
void feat_filt_partial(uint32_t part_energy, uint32_t floor_, uint32_t th);
void feat_at10_init_tail(void);             /* AT10L4LDB_InItial 마지막 소프트 리셋 직전 */
uint32_t feat_at10_thr_of(uint32_t sens);

/* ── 순차 점등 ── */
uint8_t feat_chase_active(void);
void feat_wave_fill(uint8_t *p18);          /* 감지 패킷 [18..22] 채우기 */
uint8_t feat_chase_delay(uint32_t data);    /* 1 = 지연 점등 예약함 (바로 켜지 말 것) */
void feat_learn_begin(void);
void feat_chase_disable_local(void);
void feat_custom_rx(uint32_t sub, uint32_t arg, uint32_t id);
void feat_bcast_custom(uint32_t sub, uint32_t arg);
void feat_motion_seen(void);

/* ── 페이드 켬/끔 ── */
uint8_t feat_fade_on(void);
void feat_fade_set(uint8_t on);

/* ── logic.c 가 제공 ── */
void feat_apply_mode(void);                 /* 현재 모드(수동/센서/끔)대로 램프 상태 복귀 */
void feat_bright_step(uint8_t up);          /* 밝기 ±BRIGHT_STEP_PCT % (이 기기만) */
void logic_start_resend(void);              /* 방금 쓴 adv_tx_data_buf 를 재송신 루프에 등록 */

#endif /* __FEATURE_H__ */
