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

/* ═════════════════════════════════════ 출력 ═════════════════════════════════════ */
static void duty_now(uint32_t d)
{
    fading = 0;
    cur_duty = tgt_duty = d;
    dev_light_set(d);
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
    dev_light_set(cur_duty);
    if (cur_duty == tgt_duty) fading = 0;
}

/* V1.2 와 같은 PWM 값: 점등/수동 = %×30−1, 대기 = %×30 */
static uint32_t lit_duty(uint8_t pct) { return pct ? (uint32_t)pct * (LIGHT_FULL / 100U) - 1U : 0U; }
static uint32_t standby_duty(void)    { return (uint32_t)cfg.standby_pct * (LIGHT_FULL / 100U); }

static void set_state(lamp_state_t s)
{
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

static void go_off(void)
{
    duty_to(0);
    set_state(LAMP_OFF);
    blank_start();
}

static void go_standby_after_motion(void)
{
    dev_radar_floor_speed(32);
    duty_to(standby_duty());
    set_state(LAMP_STANDBY);
    blank_start();
}

/* ═════════════════════════════════ 상태 머신 API ═════════════════════════════════ */
lamp_state_t lamp_state(void) { return state; }

uint8_t lamp_motion_allowed(void)
{
    return boot_done && cfg.mode == MODE_SENSOR && !blank && state != LAMP_SEQ &&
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
    } else {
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
        seq_kind = SEQ_NONE;
        boot_done = 1;
        lamp_apply_mode();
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

void lamp_task(void)
{
    if (blank && ELAPSED(blank_t0, BLANK_US)) blank = 0;

    switch (state) {
    case LAMP_SEQ:
        if (seq_kind != SEQ_NONE) seq_task();
        break;
    case LAMP_ON:
        if (ELAPSED(state_t0, MS2US(cfg.hold_ms)))
            go_standby_after_motion();
        break;
    case LAMP_STANDBY:
        if (cfg.standby_ms != STANDBY_FOREVER && ELAPSED(state_t0, MS2US(cfg.standby_ms))) {
            dev_radar_floor_speed(32);
            go_off();
        }
        break;
    default:
        break;
    }
    fade_task();
    led_task();
}
