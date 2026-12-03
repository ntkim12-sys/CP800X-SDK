/*************************************************************************************************
 * @file       feature.c
 * @brief      10N20 V1.3 확장 기능 — patch/cave/cave.c (V1.2 바이너리 패치) 를 소스로 이식
 *
 *  원본 바이너리 패치는 함수 진입점에 훅을 걸었지만, 여기서는 소스에 직접 호출을 넣었다.
 *  (cave 함수 → 이 파일 함수)
 *    cave_pwm            → feat_pwm / fade_task
 *    cave_loop           → feat_task
 *    cave_detect         → feat_filt_window / feat_filt_partial
 *    cave_init_tail      → feat_init + feat_at10_init_tail
 *    cave_motion_tx/on   → feat_wave_fill / feat_chase_delay
 *    cave_ir_pre/post    → logic.c ir_event_handle (그룹 확장, ±5 %, 0x1F 길게, 페이드 켬/끔, 순차 점등)
 ************************************************************************************************/
#include "feature.h"
#include "main.h"
#include "logic.h"
#include "dev_light.h"
#include "dev_wdt.h"
#include "app_2g4.h"
#include "ir_receiver.h"
#include "driver_gpio.h"

extern uint8_t is_already;          /* logic.c: 부팅 5 s 표시가 끝났다 */

#define NOW()               hal_clock_get_system_tick()
#define ELAPSED(t0, dt_us)  ((uint32_t)(NOW() - (t0)) >= (uint32_t)(dt_us))

#define PWM_FULL            ((uint32_t)PWM_CYCLE_CNT)

typedef struct {
    /* 페이드 */
    uint32_t cur, tgt, fade_t;
    uint8_t  fading, cause_remote, running;     /* running: feat_task 가 한 번이라도 돌았다 (그 전에는 페이드 엔진이 안 돎) */
    /* 표시 시퀀서 */
    uint8_t  seq_kind, seq_step;
    uint32_t seq_t;
    /* 리모컨 누름 */
    volatile uint8_t  press_new;
    volatile uint32_t press_code;
    uint8_t  pressing, press_pa, lfb_done;
    uint8_t  long_seen;             /* 이번 누름의 길게 명령이 처리됨 (0.8 s, 누르는 중) */
    uint32_t ir_t;                  /* 마지막 리모컨 명령 시각 (|1, 0 = 없음) */
    /* 그룹 ID 확장 */
    uint32_t grp_win_t;             /* 그룹 키 시각 (|1), 0 = 창 닫힘 */
    /* 순차 점등 */
    uint8_t  learning, next_pos, prev_det, on_pending;
    uint32_t learn_end, last_det, on_due;
    /* LED */
    uint8_t  led_on;
    /* 감지 */
    uint8_t  at10_active, raw_prev, fallback, v_state, v_bypass, retry_pending;
    uint32_t raw_t, last_hi, last_post, v_t0, ignore_until, retry_t;
    uint32_t n_at10_edges, n_fb_hits, n_filt_hits, n_v_reject;
    uint32_t filt_hit_t, win_thr, sens_applied, at10_fail;
} fx_t;

static fx_t F;

/* ════════════════════════════════════ 상태 LED ════════════════════════════════════ */
#if LED_ENABLE
static void led_write(uint8_t on)
{
    uint8_t hi = LED_ACTIVE_LOW ? !on : on;
    gpio_write(1UL << LED_GPIO, hi ? GPIO_HIGH : GPIO_LOW);
    F.led_on = on;
}
#endif

static void led_init(void)
{
#if LED_ENABLE
    gpio_set_output(1UL << LED_GPIO, LED_ACTIVE_LOW ? GPIO_HIGH : GPIO_LOW);   /* 꺼짐으로 시작 */
    F.led_on = 0;
#endif
}

static void led_task(void)
{
#if LED_ENABLE
    uint8_t on = !ELAPSED(F.last_det, MS2US(LED_DET_HOLD_MS)) || (F.ir_t && !ELAPSED(F.ir_t, MS2US(LED_IR_MS)));
    if (on != F.led_on) led_write(on);
#endif
}

void feat_ir_seen(void) { F.ir_t = NOW() | 1U; }
void feat_motion_seen(void) { F.last_det = NOW(); }

/* ════════════════════════════════════ 페이드 ════════════════════════════════════ */
uint8_t feat_fade_on(void)
{
    return FADE_FEATURE && param_get_fx_fade();
}

void feat_fade_set(uint8_t on)
{
    param_set_fx(on, param_get_fx_chase(), param_get_fx_pos(), 1);
}

void feat_set_remote(uint8_t on) { F.cause_remote = on; }

static void duty_now(uint32_t d)
{
    F.fading = 0;
    F.cur = F.tgt = d;
    light_hw_set(d);
}

/* dev_light.c 의 모든 밝기 변경이 여기를 거친다 */
void feat_pwm(uint32_t duty)
{
    if (F.seq_kind) return;                         /* 표시 중에는 출력하지 않음 (시퀀서가 램프를 점유) */
    uint8_t fade = 0;
    if (F.running && feat_fade_on() && duty != F.cur) {
        uint8_t up = duty > F.cur;
        if (F.cause_remote) fade = FADE_REMOTE;
        else                fade = up ? FADE_SENSOR_IN : FADE_SENSOR_OUT;
    }
    if (!fade) { duty_now(duty); return; }
    F.tgt = duty;
    if (!F.fading) { F.fading = 1; F.fade_t = NOW() - 10000U; }
}

static uint32_t fade_step(uint32_t c, uint32_t t)  /* 10 ms 분량 한 걸음 */
{
    if (c < t) return (t - c > FADE_UP_STEP)   ? c + FADE_UP_STEP   : t;
    return            (c - t > FADE_DOWN_STEP) ? c - FADE_DOWN_STEP : t;
}

static void fade_task(void)
{
    if (!F.fading || !ELAPSED(F.fade_t, 10000U)) return;
    F.fade_t = NOW();
    uint32_t t = F.tgt, c = fade_step(F.cur, t);
    F.cur = c;
    light_hw_set(c);
    if (c == t) F.fading = 0;
}

/* ═══════════════ 표시 시퀀서 — WRR-1020 lamp.c 와 같은 시퀀스·시간 ═══════════════
 *  SEQ_BOOT: 점등 밝기(~1 s) → 30 %(~0.7 s) → 점등 밝기(~1 s) → 소등 2 s, 각 단계 페이드
 *  SEQ_ACK : 꺼짐-켜짐-꺼짐-켜짐 200 ms 씩 (페이드 없음) → 꺼짐 200 ms
 *  끝나면 현재 모드(수동/센서/끔)대로 복귀 (페이드). 표시 중에는 램프 상태를 LIGHT_STATUS_SEQ 로 둔다. */
#define D_ON    0xFFFFU                             /* "점등 밝기" 표시 */
static const uint16_t k_seq_boot[][3] = { { D_ON, 1000, 1 }, { 900, 700, 1 }, { D_ON, 1000, 1 }, { 0, 2000, 1 } };
static const uint16_t k_seq_ack[][3]  = { { 0, 200, 0 }, { 3000, 200, 0 }, { 0, 200, 0 }, { 3000, 200, 0 }, { 0, 200, 0 } };

static const uint16_t *seq_step_of(uint32_t kind, uint32_t i) { return kind == SEQ_BOOT ? k_seq_boot[i] : k_seq_ack[i]; }
static uint32_t seq_len(uint32_t kind) { return kind == SEQ_BOOT ? 4U : 5U; }

static void seq_out(uint32_t d, uint32_t fade)
{
    if (d == D_ON) d = PCT2DUTY(param_get_on_duty());
    if (fade && feat_fade_on()) {
        F.tgt = d;
        if (!F.fading) { F.fading = 1; F.fade_t = NOW() - 10000U; }
    } else {
        duty_now(d);
    }
}

void feat_seq_start(uint32_t kind, uint32_t first)
{
#if DISPLAY_WRR
    F.seq_kind = (uint8_t)kind; F.seq_step = (uint8_t)first; F.seq_t = NOW();
    dev_light_set_status_seq();
    if (kind == SEQ_BOOT && first == 0) duty_now(300);          /* WRR: 10 % 에서 시작 */
    const uint16_t *s = seq_step_of(kind, first);
    seq_out(s[0], s[2]);
#else
    (void)kind; (void)first;
#endif
}

uint8_t feat_seq_active(void) { return F.seq_kind != 0; }
void feat_seq_abort(void)
{
    if (!F.seq_kind) return;
    F.seq_kind = 0;                                 /* 표시 중에 다른 키가 오면 표시를 끊고 현재 모드로 복귀 */
    F.cause_remote = 1;
    feat_apply_mode();
    F.cause_remote = 0;
}

static void seq_end(void)
{
    F.seq_kind = 0;
    is_already = 1;                                 /* 원본: 부팅 5 s 점등이 끝났다는 표시 */
    F.cause_remote = 1;
    feat_apply_mode();
    F.cause_remote = 0;
}

static void seq_task(void)
{
    if (!F.seq_kind) return;
    const uint16_t *s = seq_step_of(F.seq_kind, F.seq_step);
    if (!ELAPSED(F.seq_t, MS2US(s[1]))) return;
    F.seq_step++;
    if (F.seq_step >= seq_len(F.seq_kind)) { seq_end(); return; }
    s = seq_step_of(F.seq_kind, F.seq_step);
    seq_out(s[0], s[2]);
    F.seq_t = NOW();
}

/* 부팅 첫 단계 (10 % → 점등 밝기, 1 s). 이때는 메인 루프 전이라 fade_task 가 안 돌아서 여기서 직접 진행.
 * 원본의 부팅 지연 DELAY_MS(1000) 자리를 대신한다 */
void feat_boot_fade_in(void)
{
#if DISPLAY_WRR
    uint32_t t = PCT2DUTY(param_get_on_duty());
    duty_now(300);                                  /* 10 % 에서 시작 */
    for (uint32_t i = 0; i < 100U; i++) {
        duty_now(feat_fade_on() ? fade_step(F.cur, t) : t);
        DELAY_MS(10);
    }
#else
    DELAY_MS(1000);
#endif
}

void feat_boot_display(void)
{
#if DISPLAY_WRR
    feat_seq_start(SEQ_BOOT, 1);                    /* 첫 단계(10 % → 점등)는 feat_boot_fade_in 이 이미 함 */
#endif
}

/* ═══════════════════════════ 리모컨 누름 표시 (WRR-1020 순서) ═══════════════════════════
 *   누르는 순간            : 확인 표시 = 입력 성공 (짧게 누름에 표시하는 키만)
 *   누른 지 LONG_ACK_MS    : 확인 표시 한 번 더 = 길게 누름 성공
 *  길게 판정은 누르는 중 0.8 s, 짧게는 손 뗀 뒤 120 ms (ir_receiver.c) */
uint32_t feat_grp_ext_add(uint32_t key)
{
    uint32_t grp = key >> 3, odd = (key >> 1) & 1U;
    if (grp == 0 && !odd) return 4U;
    if (grp == 1) return odd ? 12U : 8U;
    return 0;
}

uint32_t feat_key_idx(uint32_t key) { return (key & 1U) | ((key >> 1) & 2U); }   /* x0→0 x1→1 x4→2 x5→3 */

uint8_t feat_grp_win_open(void)
{
    return F.grp_win_t && (uint32_t)(NOW() - F.grp_win_t) < MS2US(GROUP_WINDOW_MS);
}

void feat_grp_win_set(uint8_t open) { F.grp_win_t = open ? ((NOW() - 1U) | 1U) : 0U; }

/* WRR-1020 remote.c: 짧게 누름 = 확인 표시인 키. 02 03 06 07 · 18~1B · 강제 ON/OFF(1C 1D) 는 표시 없음 */
uint8_t feat_key_press_ack(uint32_t key)
{
    if (key - 0x18U <= 5U) return 0;
    if ((key & 0x1AU) == 0x02U) return 0;
    if (GROUP_EXT && feat_grp_ext_add(key) && feat_grp_win_open()) return 0;   /* 그룹 확장 창 안: 결과는 손 뗀 뒤 */
    return 1;
}

void feat_ir_press_isr(uint32_t ircode)         /* ir_receiver.c ir_callback (인터럽트 안) */
{
    F.press_code = ircode;
    F.press_new = 1;
}

uint8_t feat_press_ack_shown(void) { return F.press_pa; }
uint8_t feat_long_ack_done(void) { return F.lfb_done; }
void feat_long_ack_mark(void) { F.lfb_done = 1; }
void feat_long_seen(void) { F.long_seen = 1; }

static void press_task(void)
{
#if DISPLAY_WRR
    if (F.press_new) {
        F.press_new = 0;
        uint32_t code = F.press_code, key = (~(code >> 24)) & 0xFFU;
        F.pressing = 1; F.lfb_done = 0; F.press_pa = 0; F.long_seen = 0;
        if ((code & 0xFFU) == 0x45U && key <= 0x1FU) {
            F.press_pa = feat_key_press_ack(key);
            feat_ir_seen();                         /* 상태 LED 200 ms */
            if (F.press_pa) feat_seq_start(SEQ_ACK, 0);   /* 입력 성공 표시 */
        }
    }
    if (F.pressing) {
        uint8_t held = ir_key_held();
        /* 길게 성공 표시: 누르는 중이면 누른 지 1.75 s, 그 전에 손 뗐어도 길게였으면(0.8 s 이상) 뗀 뒤 */
        if (!F.lfb_done && !F.seq_kind && (LONG_ACK || F.press_pa) &&
            (held ? (uint32_t)(IR_TIMER_US() - myPressStatus.ir_cmd_tick) >= MS2US(LONG_ACK_MS) : F.long_seen)) {
            F.lfb_done = 1;
            feat_seq_start(SEQ_ACK, 0);
        }
        /* 뗀 뒤에도 명령이 처리되고(ir_key_scan → 이벤트), 길게면 성공 표시까지 한 다음에 끝냄 */
        if (!held && myPressStatus.is_send && !event_available() && (!F.long_seen || F.lfb_done)) F.pressing = 0;
    }
#else
    F.press_new = 0;
#endif
}

/* ═══════════════════════════════ AT10 (I2C 읽기/쓰기-검증) ═══════════════════════════════ */
static int at10_wv(uint8_t reg, uint8_t val)    /* 쓰기 → 읽기 → 비교, 최대 5회 */
{
    for (int n = 0; n < 5; n++) {
        uint8_t r = 0;
        dev_wdt_feed();
        dev_sim_i2c_write_reg(reg, val);
        if (dev_sim_i2c_read_reg(reg, &r) && r == val) return 1;
    }
    return 0;
}

uint32_t feat_at10_thr_of(uint32_t sens)        /* FILT 감도 값 → 같은 키의 AT10 내장 임계 */
{
    static const uint32_t k[][2] = {
        { SENS_KEY_08, AT10_THR_KEY_08 }, { SENS_KEY_09, AT10_THR_KEY_09 }, { SENS_KEY_0C, AT10_THR_KEY_0C },
        { SENS_KEY_0D, AT10_THR_KEY_0D }, { SENS_KEY_0D_LONG, AT10_THR_KEY_0D_LONG },
        { SENS_FACTORY, AT10_THR_FACTORY }, { SENS_1F_LONG, AT10_THR_1F_LONG },
    };
    for (uint32_t i = 0; i < sizeof(k) / sizeof(k[0]); i++)
        if (k[i][0] == sens) return k[i][1];
    return AT10_THR_FACTORY;                    /* 모르는 값 */
}

#if USE_AT10
static uint32_t at10_apply_thr(uint32_t sens)
{
    uint32_t f = 0, thr = AT10_THR_REG(feat_at10_thr_of(sens));
    if (!at10_wv(0x6E, 0xA0U | 0x40U)) f |= 0x01;      /* 원본 0xA0 + bit6 (임계 레지스터 제어) */
    if (!at10_wv(0x0F, thr & 0xFFU))   f |= 0x02;
    if (!at10_wv(0x10, thr >> 8))      f |= 0x04;
    return f;
}

static void at10_soft_reset(void)
{
    dev_sim_i2c_write_reg(0x00, 0x00);
    dev_sim_i2c_write_reg(0x00, 0x01);
    F.ignore_until = NOW();
}
#endif

/* AT10L4LDB_InItial 의 마지막 소프트 리셋 직전 (V1.2 패치 cave_init_tail) */
void feat_at10_init_tail(void)
{
#if USE_AT10
    hal_clock_time_run();
    uint32_t f = 0;
    static const uint8_t k_init[][3] = {
        { 0x3C, AT10_SELFCHK_MS & 0xFFU, 0x10 }, { 0x3D, (AT10_SELFCHK_MS >> 8) & 0xFFU, 0x10 },
        { 0x46, AT10_OUT_HOLD_MS & 0xFFU, 0x20 }, { 0x47, (AT10_OUT_HOLD_MS >> 8) & 0xFFU, 0x20 },
        { 0x48, (AT10_OUT_HOLD_MS >> 16) & 0xFFU, 0x20 }, { 0x49, (AT10_OUT_HOLD_MS >> 24) & 0xFFU, 0x20 },
        { 0x45, 0x01, 0x20 },                                       /* 유지시간 레지스터 제어 */
        { 0x52, AT10_PROT_MS & 0xFFU, 0x40 }, { 0x53, (AT10_PROT_MS >> 8) & 0xFFU, 0x40 },
    };
    for (uint32_t i = 0; i < sizeof(k_init) / 3U; i++)
        if (!at10_wv(k_init[i][0], k_init[i][1])) f |= k_init[i][2];
#if (AT10_GAIN != 3)
    if (!at10_wv(0x60, (AT10_GAIN << 4) | 0x03U)) f |= 0x80;
#endif
    f |= at10_apply_thr(app_param.radar_sensitivity);
    F.sens_applied = app_param.radar_sensitivity;
    F.at10_fail = f;
    F.ignore_until = NOW();
    if (f) log_printf("AT10 init fail:%x\n", f);
#endif
}

/* ════════════════════════════════════ 감지 판정 ════════════════════════════════════ */
static uint8_t src_is(uint8_t s)
{
    uint8_t cur = DETECT_SOURCE;
    if (F.fallback && (cur == SRC_AT10 || cur == SRC_VERIFY)) cur = SRC_FILT;
    return cur == s;
}

/* FILT 감지 기록: 시각(|1, 현재보다 미래가 되지 않게 −1) + 감지 수 */
static void filt_mark(void)
{
    F.filt_hit_t = (NOW() - 1U) | 1U;
    F.n_filt_hits++;
}

void feat_filt_partial(uint32_t part, uint32_t floor_, uint32_t th)
{
    (void)floor_; (void)th;
#if (VERIFY_FAST && USE_AT10)
    /* 진행 중 창의 누적 에너지가 창 하나 임계를 넘는 즉시 확인 (최대 128 ms 단축) */
    if (F.win_thr && part > F.win_thr) {
        uint32_t h = F.filt_hit_t;                  /* 같은 창 안에서는 한 번만 셈 */
        filt_mark();
        if (h && (uint32_t)(NOW() - h) <= 128000U) F.n_filt_hits--;
    }
#else
    (void)part;
#endif
}

/* 128 샘플 창마다. win_energy = 창 하나, sum4 = 4 창 합(512 ms), floor_ = 노이즈 플로어, th = 감도.
 * 원본: if (sum4 > floor_ + th) event_send(EVENT_RADAR, 0) */
void feat_filt_window(uint32_t win_energy, uint32_t sum4, uint32_t floor_, uint32_t th)
{
#if (VERIFY_FAST && USE_AT10)
#if (VERIFY_FILT_X16 >= 16)
    uint32_t wt = (floor_ + th) / 4U;
#else
    /* 감도 여유분(th)만 VERIFY_FILT_PCT % 로 (노이즈 플로어는 그대로 → 잡음만으로는 안 넘음), 1/16 단위 */
    uint32_t wt = (floor_ + (th >> 4) * VERIFY_FILT_X16) / 4U;
#endif
    F.win_thr = wt;
    if (win_energy > wt) filt_mark();
#else
    (void)win_energy;
#endif
    if (!(sum4 > floor_ + th)) return;
    filt_mark();
#if USE_AT10
    if ((DETECT_SOURCE == SRC_AT10 || DETECT_SOURCE == SRC_VERIFY) && AT10_AUTO_FALLBACK &&
        !F.fallback && F.n_at10_edges == 0U && ++F.n_fb_hits >= 3U) {
        F.fallback = 1;                             /* AT10 출력이 한 번도 안 움직였는데 FILT 는 3번 감지 → FILT 로 */
    }
#endif
    if (src_is(SRC_FILT) || src_is(SRC_OR)) {
        feat_motion_seen();
        event_send(EVENT_RADAR, 0);
    } else if (src_is(SRC_AND)) {
        if (F.at10_active || (uint32_t)(NOW() - F.last_hi) <= MS2US(AND_WIN_MS)) {
            feat_motion_seen();
            event_send(EVENT_RADAR, 0);
        }
    }
}

#if USE_AT10
static void at10_task(void)
{
    uint32_t now = NOW();

    /* 감도 변경 → AT10 임계 + 소프트 리셋 (WRR-1020 sensitivity.c) */
    uint32_t tok = app_param.radar_sensitivity;
    if (tok != F.sens_applied && (!F.retry_pending || (uint32_t)(now - F.retry_t) > 5000000U)) {
        uint32_t f = at10_apply_thr(tok);
        at10_soft_reset();
        if (f) { F.retry_t = NOW(); F.retry_pending = 1; F.at10_fail |= f; }
        else   { F.sens_applied = tok; F.retry_pending = 0; F.at10_fail &= ~0x07U; }
        now = NOW();
    }

#if (AT10_OUT_GPIO >= 0)
    uint8_t raw = gpio_read_bits(1UL << AT10_OUT_GPIO) ? 1U : 0U;
    if (!AT10_ACTIVE_HIGH) raw ^= 1U;
    /* 리셋 직후 자체검사 High 무시. 부호 없는 경과 비교 (35.8 분 뒤 다시 열리는 문제 방지) */
    if ((uint32_t)(now - F.ignore_until) < MS2US(AT10_IGNORE_AFTER_RESET_MS)) raw = 0;

    if (raw != F.raw_prev) {
        F.raw_prev = raw; F.raw_t = now; F.n_at10_edges++;
    } else if (raw != F.at10_active && (uint32_t)(now - F.raw_t) >= MS2US(AT10_DEB_MS)) {
        F.at10_active = raw;
    }
    if (F.at10_active) { F.last_hi = now; feat_motion_seen(); }
#endif

    /* VERIFY: AT10 출력 High → ±VERIFY_WIN_MS 안에 FILT_VO 감지가 있어야 인정, 인정되면 High 동안 유지.
     * FILT 가 한 번도 감지 안 하고 3번 거부되면 AT10 단독 (S60_AUTO_BYPASS) */
    uint8_t v_ok = 0;
    if (src_is(SRC_VERIFY)) {
        if (!F.at10_active) {
            F.v_state = 0;
        } else {
            if (F.v_state == 0) { F.v_state = 1; F.v_t0 = now; }
            if (F.v_state == 1 || F.v_state == 3) {
                if (F.filt_hit_t && (uint32_t)(now - F.filt_hit_t) <= MS2US(VERIFY_WIN_MS)) {
                    F.v_state = 2;
                } else if (F.v_state == 1 && (uint32_t)(now - F.v_t0) > MS2US(VERIFY_WIN_MS)) {
                    F.v_state = 3;                  /* 창 안에 확인 없음 — 계수만 (자동 전환 판단용) */
                    F.n_v_reject++;
                    if (VERIFY_AUTO_BYPASS && F.n_filt_hits == 0U && F.n_v_reject >= 3U) F.v_bypass = 1;
                }
            }
            v_ok = F.v_state == 2 || F.v_bypass;
        }
    }
    if ((((src_is(SRC_AT10) || src_is(SRC_OR)) && F.at10_active) || v_ok) &&
        (uint32_t)(now - F.last_post) >= MS2US(AT10_REPOST_MS)) {
        F.last_post = now;
        event_send(EVENT_RADAR, 0);
    }
}
#endif

/* ════════════════════════════════════ 순차 점등 ════════════════════════════════════ */
static uint32_t my_id(void)
{
    uint32_t m = *(volatile uint32_t *)MAC_ADDR_BASE;
    uint32_t id = (m ^ (m >> 8) ^ (m >> 16) ^ (m >> 24)) & 0xFFU;
    return id ? id : 1U;
}

uint8_t feat_chase_active(void)
{
    return CHASE_FEATURE && param_get_fx_chase() && param_get_fx_pos() != 0;
}

/* 패치 전용 명령을 그룹에 보냄 (IR 중계 패킷 형식: [0x5C, 부명령, 인자, 0x45], 확인 바이트 자리에 기기 ID) */
void feat_bcast_custom(uint32_t sub, uint32_t arg)
{
    if (param_get_group() == 0xFF) return;
    uint32_t code = ((uint32_t)CMD_CUSTOM << 24) | ((sub & 0xFFU) << 16) | ((arg & 0xFFU) << 8) | 0x45U;
    rf_2g4_send_ir(code, (uint8_t)my_id());
    logic_start_resend();
}

static void claim(uint32_t pos)
{
    if (pos > 31U) return;                          /* 31 대까지 */
    param_set_fx(param_get_fx_fade(), 1, (uint8_t)pos, 1);
    if (F.next_pos <= pos) F.next_pos = (uint8_t)(pos + 1U);
    feat_bcast_custom(SUB_CLAIM, pos);
    feat_seq_start(SEQ_ACK, 0);                     /* 번호 받은 노드 확인 표시 */
}

void feat_learn_begin(void)
{
    param_set_fx(param_get_fx_fade(), 1, 0, 1);     /* 전부 다시 학습 */
    F.learning = 1; F.next_pos = 1;
    F.learn_end = NOW() + MS2US(CHASE_LEARN_MS);
    F.prev_det = 1;                                 /* 지금 감지 중이면 한 번 끊긴 뒤부터 */
    F.on_pending = 0;
    feat_seq_start(SEQ_BOOT, 0);
}

void feat_chase_disable_local(void)
{
    param_set_fx(param_get_fx_fade(), 0, param_get_fx_pos(), 1);
    F.learning = 0; F.on_pending = 0;
    feat_seq_start(SEQ_BOOT, 0);
}

void feat_custom_rx(uint32_t sub, uint32_t arg, uint32_t id)
{
    switch (sub) {
    case SUB_LEARN: if (CHASE_FEATURE) feat_learn_begin(); break;
    case SUB_OFF:   if (CHASE_FEATURE) feat_chase_disable_local(); break;
    case SUB_CLAIM:
        if (!F.learning || arg == 0U) break;
        if (F.next_pos <= arg) F.next_pos = (uint8_t)(arg + 1U);
        if (param_get_fx_pos() == arg && my_id() > id) claim(F.next_pos);   /* 번호 충돌 → ID 큰 쪽이 양보 */
        break;
    case SUB_BR_UP: feat_bright_step(1); break;
    case SUB_BR_DN: feat_bright_step(0); break;
    default: break;
    }
}

/* 감지 패킷 [18..22] — 순차 점등이 켜져 있으면 [WAVE_MARK, 순번, 확인, 확인, 0] */
void feat_wave_fill(uint8_t *p)
{
    if (feat_chase_active()) {
        uint32_t pos = param_get_fx_pos();
        p[0] = WAVE_MARK; p[1] = (uint8_t)pos;
        p[2] = p[3] = (uint8_t)(pos ^ 0x3CU);
    } else {
        p[0] = p[1] = p[2] = p[3] = 0;
    }
    p[4] = 0;
}

/* 그룹 노드의 감지 패킷을 받았을 때. data = 수신 데이터 4 B. 1 = 지연 점등 예약 (바로 켜지 말 것) */
uint8_t feat_chase_delay(uint32_t data)
{
    uint32_t mark = data >> 24, org = (data >> 16) & 0xFFU, chk = (org ^ 0x3CU) & 0xFFU;
    if (mark == WAVE_MARK && (data & 0xFFFFU) == ((chk << 8) | chk)) {
        if (feat_chase_active() && org != 0U) {
            uint32_t me = param_get_fx_pos(), k = org > me ? org - me : me - org;
            uint32_t delay = k * CFG_STEP_MS;
            if (delay > 0) {
                uint32_t due = NOW() + MS2US(delay);
                if (!F.on_pending || (int32_t)(due - F.on_due) < 0) { F.on_due = due; F.on_pending = 1; }
                return 1;
            }
        }
    }
    return 0;                                       /* 순차 꺼짐 / 번호 없음 / 원본 노드 → 바로 점등 */
}

static void chase_task(void)
{
    if (F.on_pending && (int32_t)(NOW() - F.on_due) >= 0) {
        F.on_pending = 0;
        if (radar_event_condition()) radar_light_on();
    }
    if (F.learning) {
        if ((int32_t)(NOW() - F.learn_end) >= 0) { F.learning = 0; return; }
        uint8_t det = !ELAPSED(F.last_det, 1000000U);       /* 1 s 안에 감지 있었음 */
        if (det && !F.prev_det && param_get_fx_pos() == 0 && !F.seq_kind) claim(F.next_pos);
        F.prev_det = det;
    }
}

/* ════════════════════════════════════ 초기화 / 주기 ════════════════════════════════════ */
void feat_init(void)
{
    hal_clock_time_run();
    uint32_t keep_cur = F.cur;
    memset(&F, 0, sizeof(F));
    F.cur = F.tgt = keep_cur;
    F.next_pos = 1;
    F.last_det = NOW() - 0x40000000U;               /* 부팅 직후 LED 꺼짐 */
    F.sens_applied = 0xFFFFFFFFU;
    led_init();
#if (USE_AT10 && AT10_OUT_GPIO >= 0)
    gpio_set_input(1UL << AT10_OUT_GPIO, GPIO_MODE_IN_PULL_UP);       /* AT10 감지 출력 (입력, 풀업) */
#endif
}

void feat_task(void)
{
    F.running = 1;
    press_task();
    seq_task();
    fade_task();
    led_task();
#if CHASE_FEATURE
    chase_task();
#endif
#if USE_AT10
    at10_task();
#endif
}
