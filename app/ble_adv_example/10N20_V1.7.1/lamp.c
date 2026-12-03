/*************************************************************************************************
 * @file       lamp.c
 * @brief      램프 상태 머신, 페이드, 부팅/확인 표시, 상태 LED
 *
 *  상태 전이는 V1.2 원본 main 루프와 같고, 페이드와 표시 순서는 patched(WRR-1020 방식)와 같다.
 ************************************************************************************************/
#include "lamp.h"
#include "settings.h"
#include "dev_light.h"
#include "dev_ls.h"
#include "dev_radar.h"
#include "dev_wdt.h"
#include "driver_gpadc.h"         /* DELAY_MS */

#define BLANK_US        2000000U        /* 대기 진입/소등 직후 감지 금지 (램프 밝기 변화에 레이더가 반응하는 것 방지) */
#define FADE_TICK_US    10000U
#define FADE_UP_STEP    ((LIGHT_FULL * 10U) / FADE_UP_MS)       /* 10 ms 당 */
#define FADE_DOWN_STEP  ((LIGHT_FULL * 10U) / FADE_DOWN_MS)

static lamp_state_t state;
static uint32_t     state_t0;
static uint8_t      boot_done;
static uint8_t      blank;              /* 감지 금지 중 */
static uint32_t     blank_t0;

/* V1.7.1 조도 재확인 : 램프 빛이 끊기지 않고 이어진 시간 (초). 감지 점등과 대기(0 % 초과)를 오가도
 * 이어서 세고, 꺼짐·주간 소등·대기 0 %·수동·표시·재확인이면 0 부터 */
static uint32_t     lit_s, lit_tick;
static uint8_t      recheck_due;        /* 조도 기준이 새로 정해짐 (부팅 포함) → 켜져 있으면 바로 재확인 */
static uint16_t     lux_seen;
static lamp_state_t rc_prev;            /* 재확인 전 상태 (LAMP_ON / LAMP_STANDBY) */
static void recheck_start(lamp_state_t back);

/* 페이드 */
static uint32_t cur_duty, tgt_duty, fade_t;
static uint8_t  fading;

/* 표시 시퀀서 */
static lamp_seq_t seq_kind;
static uint8_t    seq_step;
static uint32_t   seq_t;

/* 상태 LED */
static uint8_t  led_on, det_flag, ir_flag;
static uint32_t det_t, ir_t;

/* EM 입력 (V1.7.1) : Low 가 이어지는 동안 출력은 EM_PCT 로 고정. 상태 머신은 뒤에서 그대로 돌지만
 * 실제 PWM 은 out_set 에서 막는다 (확인 깜빡임·페이드·재확인 소등도 보이지 않음) */
static uint8_t  em_on, em_cnt;
static uint32_t em_t;

/* ═════════════════════════════════════ 출력 ═════════════════════════════════════ */
/* 정확히 EM_PCT % (3000 카운트 중 1500 = 50.0 %, 4 kHz) */
#define EM_DUTY  ((uint32_t)EM_PCT * (LIGHT_FULL / 100U))

static void out_set(uint32_t d)
{
    dev_light_set(em_on ? EM_DUTY : d);
}

static void duty_now(uint32_t d)
{
    fading = 0;
    cur_duty = tgt_duty = d;
    out_set(d);
}

/* 페이드가 켜져 있으면 서서히, 꺼져 있으면 바로 */
static void duty_to(uint32_t d)
{
    if (!(cfg.flags & FL_FADE) || d == cur_duty) {
        duty_now(d);
        return;
    }
    tgt_duty = d;
    if (!fading) {
        fading = 1;
        fade_t = NOW() - FADE_TICK_US;
    }
}

static void fade_task(void)
{
    if (!fading || !ELAPSED(fade_t, FADE_TICK_US)) return;
    fade_t = NOW();
    if (cur_duty < tgt_duty)
        cur_duty = (tgt_duty - cur_duty > FADE_UP_STEP) ? cur_duty + FADE_UP_STEP : tgt_duty;
    else
        cur_duty = (cur_duty - tgt_duty > FADE_DOWN_STEP) ? cur_duty - FADE_DOWN_STEP : tgt_duty;
    out_set(cur_duty);
    if (cur_duty == tgt_duty) fading = 0;
}

/* V1.2 와 같은 PWM 값: 점등/수동 = %×30−1, 대기 = %×30 */
static uint32_t lit_duty(uint8_t pct) { return pct ? (uint32_t)pct * (LIGHT_FULL / 100U) - 1U : 0U; }
static uint32_t standby_duty(void)    { return (uint32_t)cfg.standby_pct * (LIGHT_FULL / 100U); }

static void set_state(lamp_state_t s)
{
    if (state == LAMP_RECHECK && s != LAMP_RECHECK) dev_ls_fresh_cancel();   /* 리모컨·앱이 재확인을 끊은 경우 */
    state = s;
    state_t0 = NOW();
}

static void blank_start(void)
{
    blank = 1;
    blank_t0 = NOW();
}

static void go_manual(void)
{
    duty_to(lit_duty(cfg.manual_pct));
    set_state(LAMP_MANUAL);
}

static void go_on(void)
{
    duty_to(lit_duty(cfg.on_pct));
    set_state(LAMP_ON);
}

/* 주간 소등 : 0 %, 이때부터 실시간 조도. now = 1 이면 페이드 없이 */
static void go_day(uint8_t now)
{
    dev_radar_floor_speed(32);
    if (now) duty_now(0);
    else     duty_to(0);
    set_state(LAMP_DAY);
    blank_start();
}

static void go_off(void)
{
    duty_to(0);
    set_state(LAMP_OFF);
    blank_start();
}

static void go_standby_after_motion(void)
{
    if (cfg.lux_mv != 0 && dev_ls_status() == LIGHT_SENSOR_BRIGHT) {   /* 주간이면 대기 대신 주간 소등 */
        go_day(0);
        return;
    }
    dev_radar_floor_speed(32);
    duty_to(standby_duty());
    set_state(LAMP_STANDBY);
    blank_start();
}

/* ═════════════════════════════════ 상태 머신 API ═════════════════════════════════ */
lamp_state_t lamp_state(void) { return state; }

uint8_t lamp_motion_allowed(void)
{
    return boot_done && !em_on && cfg.mode == MODE_SENSOR && !blank && state != LAMP_SEQ && state != LAMP_RECHECK &&
           (dev_ls_status() != LIGHT_SENSOR_BRIGHT || state == LAMP_MANUAL);
}

void lamp_on_by_motion(void)
{
    dev_radar_floor_speed(8);
    go_on();
}

void lamp_apply_mode(void)
{
    if (cfg.mode == MODE_MANUAL)   go_manual();
    else if (cfg.mode == MODE_OFF) go_off();
    else                           go_standby_after_motion();
}

void lamp_restore(lamp_state_t prev)
{
    if (cfg.mode == MODE_MANUAL) {
        go_manual();
    } else if (cfg.mode == MODE_OFF) {
        go_off();
    } else if (prev == LAMP_ON) {
        go_on();                                    /* 감지 점등 유지 (유지시간 다시 시작) */
    } else if (prev == LAMP_STANDBY) {
        duty_to(standby_duty());
        set_state(LAMP_STANDBY);
    } else if (prev == LAMP_OFF) {
        duty_to(0);
        set_state(LAMP_OFF);
    } else if (prev == LAMP_DAY) {
        go_day(0);
    } else {
        if (prev == LAMP_RECHECK) recheck_due = 1;  /* 끊긴 재확인은 다시 */
        go_standby_after_motion();                  /* 수동 → 센서 모드 */
    }
}

void lamp_refresh_brightness(void)
{
    if (state == LAMP_MANUAL)  duty_to(lit_duty(cfg.manual_pct));
    else if (state == LAMP_ON) duty_to(lit_duty(cfg.on_pct));
}

/* ═════════════════════════════════ 표시 시퀀서 ═════════════════════════════════ */
#define D_ON    0xFFFFU                 /* 점등 밝기 */
typedef struct { uint16_t duty, ms; uint8_t fade; } seq_step_t;

static const seq_step_t k_boot[] = { { D_ON, 1000, 1 }, { LIGHT_FULL * 30 / 100, 700, 1 },
                                     { D_ON, 1000, 1 }, { 0, 2000, 1 } };
static const seq_step_t k_ack[]  = { { 0, 200, 0 }, { LIGHT_FULL, 200, 0 }, { 0, 200, 0 },
                                     { LIGHT_FULL, 200, 0 }, { 0, 200, 0 } };

static const seq_step_t *seq_table(uint8_t *len)
{
    if (seq_kind == SEQ_BOOT) { *len = sizeof(k_boot) / sizeof(k_boot[0]); return k_boot; }
    *len = sizeof(k_ack) / sizeof(k_ack[0]);
    return k_ack;
}

static void seq_apply(const seq_step_t *s)
{
    uint32_t d = (s->duty == D_ON) ? lit_duty(cfg.on_pct) : s->duty;
    if (s->fade) duty_to(d);
    else         duty_now(d);
    seq_t = NOW();
}

void lamp_seq_start(lamp_seq_t kind, uint8_t first_step)
{
    uint8_t len;
    const seq_step_t *tab;
    seq_kind = kind;
    seq_step = first_step;
    set_state(LAMP_SEQ);
    if (kind == SEQ_BOOT && first_step == 0) duty_now(LIGHT_FULL * 10 / 100);
    tab = seq_table(&len);
    seq_apply(&tab[first_step]);
}

void lamp_seq_abort(void)
{
    if (seq_kind == SEQ_NONE) return;
    seq_kind = SEQ_NONE;
    boot_done = 1;
}

uint8_t lamp_seq_running(void) { return seq_kind != SEQ_NONE; }

static void seq_task(void)
{
    uint8_t len;
    const seq_step_t *tab = seq_table(&len);
    if (!ELAPSED(seq_t, MS2US(tab[seq_step].ms))) return;
    if (++seq_step >= len) {
        uint8_t was_boot = (seq_kind == SEQ_BOOT);
        seq_kind = SEQ_NONE;
        boot_done = 1;
        /* V1.7.1 : 표시 중 조도는 램프 빛이 섞여 판정을 멈춰 두었으므로, 부팅 표시(마지막이 소등)가 끝나면
         * 꺼진 채로 조도를 새로 재서 야간 → 대기, 주간 → 0 % */
        if (was_boot && cfg.mode == MODE_SENSOR && cfg.lux_mv != 0) recheck_start(LAMP_STANDBY);
        else                                                         lamp_apply_mode();
        return;
    }
    seq_apply(&tab[seq_step]);
}

/* ═════════════════════════════════ 상태 LED ═════════════════════════════════ */
void lamp_led_motion(void) { det_flag = 1; det_t = NOW(); }
void lamp_led_remote(void) { ir_flag = 1;  ir_t = NOW(); }

uint8_t lamp_motion_recent(uint32_t within_ms) { return det_flag && !ELAPSED(det_t, MS2US(within_ms)); }

static void led_task(void)
{
    if (det_flag && ELAPSED(det_t, 1000000U)) det_flag = 0;
    if (ir_flag && ELAPSED(ir_t, MS2US(LED_IR_MS))) ir_flag = 0;
#if LED_ENABLE
    uint8_t on = lamp_motion_recent(LED_DET_HOLD_MS) || ir_flag;
    if (on != led_on) {
        led_on = on;
        gpio_write(1UL << LED_GPIO, (LED_ACTIVE_LOW ? !on : on) ? GPIO_HIGH : GPIO_LOW);
    }
#else
    (void)led_on;
#endif
}

/* ═════════════════════════════════ 초기화 / 주기 처리 ═════════════════════════════════ */
void lamp_init(void)
{
    dev_light_init();
#if LED_ENABLE
    gpio_set_output(1UL << LED_GPIO, LED_ACTIVE_LOW ? GPIO_HIGH : GPIO_LOW);   /* 꺼짐으로 시작 */
#endif
    state = LAMP_SEQ;
    boot_done = 0;
#if EM_ENABLE
    /* EM = CP8101 18 번 핀 (P21). 내부 풀업, 개방 = High = 사용 안 함 */
    gpio_set_input(1UL << EM_GPIO, GPIO_MODE_IN_PULL_UP);
    em_t = NOW();
    {   /* 전원 투입 때 이미 Low 면 부팅 표시 없이 바로 50 % (10 ms 동안 계속 Low 일 때) */
        uint8_t n = 0;
        DELAY_MS(2);                                    /* 풀업 안정 */
        for (uint8_t i = 0; i < 10U; i++) {
            if (!gpio_read_bits(1UL << EM_GPIO)) n++;
            DELAY_MS(1);
        }
        if (n == 10U) {
            em_on = 1;
            dev_light_set(EM_DUTY);
        }
    }
#endif
}

uint8_t lamp_em_active(void) { return em_on; }

/* EM 입력 : 10 ms 마다 읽어 EM_DEBOUNCE_MS 동안 같은 값이면 바꿈 */
static void em_task(void)
{
#if EM_ENABLE
    uint8_t low;
    if (!ELAPSED(em_t, 10000U)) return;
    em_t = NOW();
    low = gpio_read_bits(1UL << EM_GPIO) ? 0U : 1U;
    if (low == em_on) {
        em_cnt = 0;
        return;
    }
    if (++em_cnt < EM_DEBOUNCE_MS / 10U) return;
    em_cnt = 0;
    em_on = low;
    if (em_on) {
#if (DIAG_LOG)
        log_printf("[%d] EM on : %d %%\n", NOW() / 1000U, EM_PCT);
#endif
        fading = 0;
        dev_light_set(EM_DUTY);
    } else {
#if (DIAG_LOG)
        log_printf("[%d] EM off : auto\n", NOW() / 1000U);
#endif
        cur_duty = tgt_duty = EM_DUTY;          /* 50 % 에서 새 상태로 페이드 */
        recheck_due = 1;                        /* EM 빛 때문에 조도를 새로 잼 */
        lamp_seq_abort();
        lamp_apply_mode();                      /* 대기(또는 수동·OFF)부터 다시 판정 */
    }
#endif
}

void lamp_boot_fade_in(uint32_t ms)
{
    uint32_t from = LIGHT_FULL * 10 / 100, to = lit_duty(cfg.on_pct);
    uint32_t steps = ms / 10U;
    for (uint32_t i = 0; i <= steps; i++) {
        uint32_t d = (to >= from) ? from + (to - from) * i / steps : from - (from - to) * i / steps;
        duty_now(d);
        DELAY_MS(10);
    }
}

/* ═════════════════════════════════ 조도 재확인 (V1.7.1) ═════════════════════════════════
 *  조도 기준이 있을 때(0x16/0x12/0x13. 0x17 주간 = 0 이면 조도와 관계없이 동작, 재확인 안 함)
 *
 *  켜져 있음 (감지 점등, 대기 0 % 초과) : 램프 빛이 센서에 들어가므로 조도 판정을 멈춤(dev_ls_freeze).
 *    빛이 LUX_RECHECK_S 동안 이어지면 페이드 없이 바로 소등 → LUX_RECHECK_OFF_MS 동안 조도를 새로 재서
 *      어두움(야간) → 바로 하던 상태로 (감지 점등 = 점등 밝기, 유지시간 다시 / 대기 = 대기 밝기)
 *      밝음(주간)   → 바로 0 % (LAMP_DAY). 감지로 안 켜짐
 *  주간 소등·꺼짐·대기 0 % : 실시간 조도 판정. 주간 소등 중 야간이 되면 대기 밝기로 → 다시 30 분 뒤 재확인.
 *  조도 기준이 새로 정해지면(부팅, 리모컨 0x16/0x12/0x13, 앱) 켜져 있는 경우 바로 한 번 재확인.
 *  수동(강제 ON)에는 적용하지 않음. */
static uint8_t lit_now(void)
{
    return !em_on && (state == LAMP_ON || (state == LAMP_STANDBY && cfg.standby_pct != 0));
}

/* back = 측정 뒤 야간이면 돌아갈 상태 (LAMP_ON / LAMP_STANDBY) */
static void recheck_start(lamp_state_t back)
{
#if (DIAG_LOG)
    log_printf("[%d] LUX recheck: %s lit %ds, last lux:%d th:%d\n", NOW() / 1000U,
               state == LAMP_ON ? "ON" : (state == LAMP_SEQ ? "BOOT" : "STBY"), lit_s, dev_ls_mv(), cfg.lux_mv);
#endif
    rc_prev = back;
    recheck_due = 0;
    duty_now(0);
    set_state(LAMP_RECHECK);
    blank_start();                                  /* 빛이 바뀌는 것에 레이더가 반응하지 않게 */
    dev_ls_fresh_start();
}

static void recheck_end(void)
{
    uint8_t measured = dev_ls_fresh_done();
    uint8_t bright = measured && dev_ls_status() == LIGHT_SENSOR_BRIGHT;
#if (DIAG_LOG)
    log_printf("[%d] LUX recheck: lux:%d th:%d -> %s%s\n", NOW() / 1000U, dev_ls_mv(), cfg.lux_mv,
               bright ? "BRIGHT day 0%" : (rc_prev == LAMP_ON ? "DARK on" : "DARK standby"),
               measured ? "" : " (no sample)");
#endif
    if (bright) {
        go_day(1);
        return;
    }
    if (rc_prev == LAMP_ON) {
        dev_radar_floor_speed(8);
        duty_now(lit_duty(cfg.on_pct));
        set_state(LAMP_ON);
    } else {
        dev_radar_floor_speed(32);
        duty_now(standby_duty());
        set_state(LAMP_STANDBY);
    }
    blank_start();
}

void lamp_task(void)
{
    uint8_t lit;

    em_task();
    if (em_on) {                                /* EM : 출력 고정, 상태 머신 멈춤 (풀리면 다시 판정) */
        dev_ls_freeze(1);
        led_task();
        return;
    }
    if (blank && ELAPSED(blank_t0, BLANK_US)) blank = 0;
    if (cfg.lux_mv != lux_seen) {
        lux_seen = cfg.lux_mv;
        if (lux_seen != 0) recheck_due = 1;
    }

    /* 빛이 이어진 시간 */
    lit = lit_now();
    if (!lit) {
        lit_s = 0;
        lit_tick = NOW();
    } else {
        while (ELAPSED(lit_tick, 1000000U)) {
            lit_tick += 1000000U;
            lit_s++;
        }
    }
    /* 켜져 있음·수동·페이드 중과 그 뒤 2 s 는 램프 빛이 섞이므로 조도 판정 멈춤 (재확인 측정은 따로) */
    /* 0x17(조도 무시)이면 판정을 쓰지 않으므로 멈추지 않고 계속 잼 (앱·로그에 보이는 조도 값). 기준을
     * 0x16/0x12/0x13 으로 바꾸면 recheck_due 로 바로 새로 잼 */
    dev_ls_freeze(cfg.lux_mv != 0 &&
                  (lit || state == LAMP_MANUAL || state == LAMP_RECHECK || state == LAMP_SEQ || blank || fading));

    switch (state) {
    case LAMP_SEQ:
        if (seq_kind != SEQ_NONE) seq_task();
        break;
    case LAMP_ON:
        if (ELAPSED(state_t0, MS2US(cfg.hold_ms)))
            go_standby_after_motion();
        break;
    case LAMP_RECHECK:
        if (ELAPSED(state_t0, MS2US(LUX_RECHECK_OFF_MS)) &&
            (dev_ls_fresh_done() || ELAPSED(state_t0, MS2US(LUX_RECHECK_OFF_MS * 2U))))
            recheck_end();
        break;
    case LAMP_STANDBY:
        if (cfg.standby_ms != STANDBY_FOREVER && ELAPSED(state_t0, MS2US(cfg.standby_ms))) {
            dev_radar_floor_speed(32);
            go_off();
        }
        break;
    case LAMP_DAY:
        if (cfg.lux_mv == 0 || cfg.mode != MODE_SENSOR) {
            lamp_apply_mode();                      /* 0x17 로 바뀜 등 */
        } else if (!blank && dev_ls_status() == LIGHT_SENSOR_DARK) {
#if (DIAG_LOG)
            log_printf("[%d] LUX night: lux:%d th:%d -> standby\n", NOW() / 1000U, dev_ls_mv(), cfg.lux_mv);
#endif
            dev_radar_floor_speed(32);
            duty_to(standby_duty());
            set_state(LAMP_STANDBY);
            blank_start();
        }
        break;
    default:
        break;
    }

    /* 재확인 : 켜져 있고 조도 기준이 있을 때 30 분마다, 또는 기준이 새로 정해졌을 때 */
    if (lit_now() && cfg.lux_mv != 0 && (lit_s >= LUX_RECHECK_S || recheck_due)) {
        recheck_start(state);
    } else if (state == LAMP_OFF || state == LAMP_DAY || (state == LAMP_STANDBY && cfg.standby_pct == 0)) {
        recheck_due = 0;                            /* 꺼져 있으면 실시간 판정이 대신함 */
    }
    fade_task();
    led_task();
}