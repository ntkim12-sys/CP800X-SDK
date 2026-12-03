/*************************************************************************************************
 * @file       remote.c
 * @brief      리모컨 키 처리와 확인 표시
 *
 *  누름 순서 (WRR-1020 과 같음)
 *    누르는 순간          : 확인 표시 (꺼짐-켜짐-꺼짐-켜짐) = 입력 성공
 *    누르는 중 0.8 s       : 길게 명령 실행
 *    누른 지 1.75 s        : 확인 표시 한 번 더 = 길게 성공 → 손 떼도 됨
 *    0.8 s 전에 뗌        : 짧게 명령 실행
 *  02 03 06 07 (밝기), 1C 1D (강제 ON/OFF), 18~1B, 그룹 확장 창 안의 키는 누르는 순간 표시가 없음.
 *
 *  키 (괄호 안은 길게)
 *    00 01 04 05 그룹 1 2 3 4 (길게 = + 5 s 선택 창, 5 ~ 16)
 *    08 09 0C 0D 감도 (0D 길게 = 최대 단계)
 *    02 / 06     점등 100 / 50 % (페이드 켬 / 끔)
 *    03 / 07     밝기 +5 / -5 % (순차 점등 켬+학습 / 끔)
 *    0A 0B 0E 0F 대기 0 10 20 30 %     10 11 14 15 점등 유지시간 (짧게 / 길게)
 *    12 13 16 17 조도 기준              1C / 1D 강제 ON / OFF
 *    0B / 0F 길게 순차 점등 간격 400 / 500 ms (V1.7.1, 그룹 전체. 1F = 300 ms 로)
 *    1E 그룹 해제 (5 s 키 잠금), 길게 = 앱 키 등록 창 60 s (BLE_APP)
 *    1F 센서 모드 + 공장 기본 (길게 = + 감도 최대)
 ************************************************************************************************/
#include "remote.h"
#include "settings.h"
#include "lamp.h"
#include "group.h"
#include "chase.h"
#include "ble_app.h"
#include "ir_receiver.h"

#define PRESS_SHORT     1U
#define PRESS_LONG      2U
#define ECHO_US         1000000U

/* 지금 누르고 있는(처리 중인) 키 */
static struct {
    uint8_t  active;            /* 누름을 추적 중 */
    uint8_t  sent;              /* 명령을 실행함 */
    uint8_t  held;
    uint8_t  press_ack;         /* 누르는 순간 확인 표시한 키 */
    uint8_t  long_sent;
    uint8_t  long_ack_done;
    uint8_t  key;
    uint32_t code;
    uint32_t t0;                /* 첫 프레임 시각 (IR 타이머) */
} pr;

/* 방금 내 리모컨으로 실행한 키 : 같은 리모컨을 들은 다른 기기의 중계를 두 번 적용하지 않기 위함 */
static uint8_t  echo_valid, echo_key, echo_press;
static uint32_t echo_t;

static uint8_t  locked;
static uint32_t lock_t;

static uint8_t  grp_win;        /* 그룹 확장 창 */
static uint32_t grp_win_t;

/* ═══════════════════════════════════ 도우미 ═══════════════════════════════════ */
/* 그룹 확장 위치 키 : 00 01 04 05 → +4, 08 09 0C 0D → +8, 0A 0B 0E 0F → +12, 그 외 0 */
static uint8_t grp_ext_add(uint8_t key)
{
    uint8_t row = key >> 3, odd = (key >> 1) & 1U;
    if (row == 0 && !odd) return 4;
    if (row == 1) return odd ? 12 : 8;
    return 0;
}

static uint8_t key_index(uint8_t key) { return (uint8_t)((key & 1U) | ((key >> 1) & 2U)); } /* x0 x1 x4 x5 → 0..3 */

static uint8_t is_brightness_key(uint8_t key) { return (key & 0x1AU) == 0x02U; }            /* 02 03 06 07 */

/* 선택 창이 열려 있고, 이 키가 방금 지정한 그룹과 같은 위치인가 */
static uint8_t grp_ext_match(uint8_t key)
{
    return grp_win && grp_ext_add(key) && cfg.group == key_index(key) + 1U;
}

/* 누르는 순간 표시가 없는 키 : 18~1B (기능 없음), 1C 1D (강제 ON/OFF) */
static uint8_t is_silent_key(uint8_t key) { return key >= 0x18U && key <= 0x1DU; }

static uint8_t key_has_press_ack(uint8_t key)
{
    if (is_silent_key(key)) return 0;
    if (is_brightness_key(key)) return 0;
    if (grp_ext_match(key)) return 0;                   /* 결과(확장 / 길게)는 뗀 뒤에 알 수 있음 */
    return 1;
}

static lamp_state_t state_before_key(void)
{
    lamp_state_t s = lamp_state();
    return s == LAMP_SEQ ? LAMP_STANDBY : s;
}

static void lock_start(void)
{
    locked = 1;
    lock_t = NOW();
}

static void brightness_step(uint8_t up)
{
    uint8_t *p = (cfg.mode == MODE_MANUAL) ? &cfg.manual_pct : &cfg.on_pct;
    uint32_t v = *p;
    if (up) v = (v + BRIGHT_STEP_PCT > 100U) ? 100U : v + BRIGHT_STEP_PCT;
    else    v = (v < BRIGHT_MIN_PCT + BRIGHT_STEP_PCT) ? BRIGHT_MIN_PCT : v - BRIGHT_STEP_PCT;
    *p = (uint8_t)v;
    settings_save();
    lamp_refresh_brightness();
}

static void set_hold(uint8_t press, uint32_t short_s, uint32_t long_s)
{
    if (press == PRESS_SHORT)     cfg.hold_ms = short_s * 1000U;
    else if (press == PRESS_LONG) cfg.hold_ms = long_s * 1000U;
}

/* 설정 값을 바꾸는 키. 반환 : 1 = 그룹에 전달하는 키, 0 = 이 기기에만 */
static uint8_t key_apply(uint8_t key, uint8_t press)
{
    uint8_t relay = 1;

    switch (key) {
    case 0x00: cfg.group = 1; relay = 0; break;
    case 0x01: cfg.group = 2; relay = 0; break;
    case 0x04: cfg.group = 3; relay = 0; break;
    case 0x05: cfg.group = 4; relay = 0; break;

    case 0x02:
        cfg.on_pct = ON_PCT_KEY_02;
        if (press == PRESS_LONG) cfg.flags |= FL_FADE;
        break;
    case 0x06:
        cfg.on_pct = ON_PCT_KEY_06;
        if (press == PRESS_LONG) cfg.flags &= (uint8_t)~FL_FADE;
        break;

    case 0x08: cfg.sens = SENS_KEY_08; break;
    case 0x09: cfg.sens = SENS_KEY_09; break;
    case 0x0C: cfg.sens = SENS_KEY_0C; break;
    case 0x0D: cfg.sens = (press == PRESS_LONG) ? SENS_KEY_0D_LONG : SENS_KEY_0D; break;

    case 0x0A: cfg.standby_pct = STANDBY_PCT_KEY_0A; break;
    case 0x0B:                              /* 짧게 대기 10 %, 길게 순차 점등 간격 400 ms (V1.7.1) */
        if (press == PRESS_LONG) cfg_chase_ms = CHASE_STEP_KEY_0B_LONG;
        else                     cfg.standby_pct = STANDBY_PCT_KEY_0B;
        break;
    case 0x0E: cfg.standby_pct = STANDBY_PCT_KEY_0E; break;
    case 0x0F:                              /* 짧게 대기 30 %, 길게 순차 점등 간격 500 ms (V1.7.1) */
        if (press == PRESS_LONG) cfg_chase_ms = CHASE_STEP_KEY_0F_LONG;
        else                     cfg.standby_pct = STANDBY_PCT_KEY_0F;
        break;

    case 0x10: set_hold(press, HOLD_KEY_10, HOLD_KEY_10_LONG); break;
    case 0x11: set_hold(press, HOLD_KEY_11, HOLD_KEY_11_LONG); break;
    case 0x14: set_hold(press, HOLD_KEY_14, HOLD_KEY_14_LONG); break;
    case 0x15: set_hold(press, HOLD_KEY_15, HOLD_KEY_15_LONG); break;

    case 0x12: cfg.lux_mv = LUX_KEY_12; break;
    case 0x13: cfg.lux_mv = LUX_KEY_13; break;
    case 0x16: cfg.lux_mv = LUX_KEY_16; break;
    case 0x17: cfg.lux_mv = LUX_KEY_17; break;

    case 0x1C:                              /* 강제 ON */
        cfg.mode = MODE_MANUAL;
        cfg.manual_pct = 100;
        relay = 0;
        break;
    case 0x1D:                              /* 강제 OFF */
        cfg.mode = MODE_OFF;
        cfg.manual_pct = 0;
        relay = 0;
        break;
    case 0x1E:
#if (BLE_APP)
        if (press == PRESS_LONG) {          /* 앱 키 등록 창. 그룹은 그대로, 키 잠금 없음 */
            ble_register_open();
            return 0;
        }
#endif
        cfg.group = GROUP_NONE;             /* 그룹 해제 */
        lock_start();
        relay = 0;
        break;
    case 0x1F:                              /* 센서 모드 + 공장 기본 : 감도 중간 단계, 대기 20 %, 점등 15 s */
        cfg.mode = MODE_SENSOR;
        cfg.sens = (press == PRESS_LONG) ? SENS_1F_LONG : SENS_FACTORY;
        cfg.standby_pct = FACTORY_STANDBY_PCT;
        cfg.hold_ms = FACTORY_HOLD_S * 1000U;
        cfg_chase_ms = CHASE_STEP_MS;       /* V1.7.1 : 순차 점등 간격도 300 ms 로 */
        break;

    default:                                /* 18~1B : 기능 없음 */
        return 0;
    }
    settings_save();
    return relay;
}

/* ═══════════════════════════════ 내 리모컨 명령 실행 ═══════════════════════════════ */
static void command_local(uint32_t code, uint8_t key, uint8_t press)
{
    lamp_state_t prev = state_before_key();
    uint8_t ext;

    lamp_led_remote();
    echo_valid = 1;
    echo_key = key;
    echo_press = press;
    echo_t = NOW();

    /* 그룹 ID 확장 : 그룹 키를 "길게" 누른 뒤 5 s 안에 같은 위치 키를 짧게 → +4 / +8 / +12 */
    ext = grp_ext_match(key) && press == PRESS_SHORT;
    grp_win = 0;                                        /* 다른 키가 오면 창은 닫힘 */
    if (ext) {
        cfg.group = (uint8_t)(cfg.group + grp_ext_add(key));
        settings_save();
        group_sync_stop();
        lamp_seq_start(SEQ_BOOT, 0);                    /* 확장 완료 표시 */
        return;
    }
    if (grp_ext_add(key) == 4U && press == PRESS_LONG) {    /* 00 01 04 05 길게 : 그룹 1~4 + 창 열기 */
        grp_win = 1;
        grp_win_t = NOW();
    }

    if (key == 0x03U || key == 0x07U) {
        if (press == PRESS_LONG) {                      /* 순차 점등 켬+학습 / 끔 (그룹 전체) */
            if (cfg.group == GROUP_NONE) return;        /* 확인 표시만 */
            pr.long_ack_done = 1;                       /* 부팅 표시가 길게 성공 표시를 대신함 */
            if (key == 0x03U) { chase_learn_begin(); group_send_custom(SUB_LEARN, 0, 1); }
            else              { chase_disable();     group_send_custom(SUB_OFF, 0, 1); }
            group_sync_start();
            return;
        }
        brightness_step(key == 0x03U);                  /* 짧게 : 밝기 ±5 % (그룹 전체) */
        group_send_custom((key == 0x03U) ? SUB_BR_UP : SUB_BR_DN, 0, 1);
        group_sync_start();
    } else {
        if (key_apply(key, press)) {
            group_send_command(code, press);
            group_sync_start();
        } else if (key <= 0x05U || (key == 0x1EU && !(BLE_APP && press == PRESS_LONG))) {
            group_sync_stop();                          /* 그룹이 바뀜 → 이전 설정을 새 그룹에 보내지 않음 */
        }
    }

    /* 표시 : 누르는 순간 시작한 확인 표시가 진행 중이면 그대로 둠 (끝나면 현재 모드로 복귀) */
    if (pr.press_ack && lamp_seq_running()) return;
    lamp_seq_abort();
    lamp_restore(prev);
}

/* ═══════════════════════════════ 그룹에서 온 명령 ═══════════════════════════════ */
/* 같은 리모컨을 나도 직접 받았는가 */
static uint8_t is_own_echo(uint8_t key, uint8_t press)
{
    if (pr.active && !pr.sent && pr.key == key) return 1;
    return echo_valid && echo_key == key && echo_press == press;
}

void remote_from_group(uint32_t code, uint8_t press)
{
    uint8_t cmd = (uint8_t)(code >> 24);
    uint8_t key = (uint8_t)(code >> 16);
    lamp_state_t prev;

    if ((code & 0xFFU) != 0x45U || locked) return;

    if (cmd == CMD_CUSTOM) {
        uint8_t sub = (uint8_t)(code >> 16), arg = (uint8_t)(code >> 8);
        if (sub == SUB_CLAIM) {                         /* press = 보낸 기기 ID */
            chase_claim_from_group(arg, press);
            return;
        }
        if (sub == SUB_BR_UP || sub == SUB_BR_DN) {
            if (is_own_echo(sub == SUB_BR_UP ? 0x03 : 0x07, PRESS_SHORT)) return;
            group_sync_stop();
            prev = state_before_key();
            lamp_seq_abort();
            brightness_step(sub == SUB_BR_UP);
            lamp_restore(prev);
        } else if (sub == SUB_LEARN || sub == SUB_OFF) {
            if (is_own_echo(sub == SUB_LEARN ? 0x03 : 0x07, PRESS_LONG)) return;
            group_sync_stop();
            if (sub == SUB_LEARN) chase_learn_begin();
            else                  chase_disable();
        }
        return;
    }

    if (cmd != (uint8_t)~key || key > 0x1FU) return;
    if (is_own_echo(key, press)) return;

    group_sync_stop();                                  /* 더 새로운 명령 → 내 이전 설정은 그만 보냄 */
    prev = state_before_key();
    lamp_seq_abort();
    key_apply(key, press);
    lamp_led_remote();

    if (press != PRESS_LONG && (is_brightness_key(key) || is_silent_key(key)))
        lamp_restore(prev);                             /* 밝기 키 : 표시 없이 */
    else
        lamp_seq_start(SEQ_ACK, 0);
}

/* ═════════════════════════════════ 누름 판정 ═════════════════════════════════ */
static void dispatch(uint8_t press)
{
    pr.sent = 1;
    if (press == PRESS_LONG) pr.long_sent = 1;
    command_local(pr.code, pr.key, press);
#if (DIAG_LOG)
    /* 이 기기가 리모컨에서 직접 받은 키. press 1 = 짧게, 2 = 길게. win 1 = 그룹 5~16 선택 창 열림 */
    log_printf("[%d] KEY %x press:%d group:%d win:%d\n", NOW() / 1000U, pr.key, press, cfg.group, grp_win);
#endif
}

void remote_task(void)
{
    ir_press_t ev;

    if (locked && ELAPSED(lock_t, MS2US(IR_LOCK_MS))) locked = 0;
    if (grp_win && ELAPSED(grp_win_t, MS2US(GROUP_WINDOW_MS))) grp_win = 0;
    if (echo_valid && ELAPSED(echo_t, ECHO_US)) echo_valid = 0;

    while (ir_take_press(&ev)) {                        /* 새 누름 */
        if (pr.active && !pr.sent) dispatch(PRESS_SHORT);       /* 이전 키는 0.8 s 전에 뗀 것 */
        pr.active = 0;
        if (locked) continue;                           /* 0x1E 뒤 5 s 는 누름 전체를 무시 */
        pr.active = 1;
        pr.sent = pr.long_sent = pr.long_ack_done = 0;
        pr.held = 1;
        pr.code = ev.code;
        pr.key = (uint8_t)(ev.code >> 16);
        pr.t0 = ev.t0;
        pr.press_ack = key_has_press_ack(pr.key);
        lamp_led_remote();
        if (pr.press_ack) lamp_seq_start(SEQ_ACK, 0);   /* 입력 성공 표시 */
    }

    if (!pr.active) return;

    if (pr.held) {
        /* 시각 순서 : held(마지막 엣지)를 먼저 읽고 지금 시각을 읽음 */
        uint8_t  held = ir_key_held();
        uint32_t dur = (held ? ir_now() : ir_last_edge()) - pr.t0;
        if (!held) pr.held = 0;
        /* 선택 창 5 s 는 길게 누른 키에서 손을 뗀 때부터 셈 */
        if (grp_win && pr.long_sent && grp_ext_add(pr.key) == 4U) grp_win_t = NOW();
        if (!pr.sent) {
            if (dur > MS2US(IR_LONG_MS))  dispatch(PRESS_LONG);     /* 누르는 중 0.8 s */
            else if (!held)               dispatch(PRESS_SHORT);
        }
    }

    /* 길게 성공 표시 : 누른 지 1.75 s (그 전에 뗐어도 길게였으면 앞 표시가 끝난 뒤) */
    if (!pr.long_ack_done && !lamp_seq_running() &&
        (pr.held ? (uint32_t)(ir_now() - pr.t0) >= MS2US(LONG_ACK_MS) : pr.long_sent)) {
        pr.long_ack_done = 1;
        lamp_seq_start(SEQ_ACK, 0);
    }

    if (!pr.held && pr.sent && (pr.long_ack_done || !pr.long_sent))
        pr.active = 0;
}
