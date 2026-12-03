/*************************************************************************************************
 * @file       detect.c
 * @brief      감지 판정 (patched cave.c 와 같은 규칙)
 *
 *  VERIFY (기본) : AT10 출력 High → ±VERIFY_WIN_MS 안에 FILT_VO 감지가 있으면 인정,
 *                  인정되면 AT10 High 동안 AT10_REPOST_MS 마다 감지.
 *  대체 동작     : FILT 가 한 번도 안 움직이고 3 번 거부 → AT10 단독
 *                  AT10 출력이 한 번도 안 움직이고 FILT 3 번 감지 → FILT 단독 (AT10_AUTO_FALLBACK, 기본 끔)
 *  ★ AT10 → FILT 단독 전환은 부팅 과도 신호나 잡음만으로도 조건이 성립해 AT10 확인이 꺼진다.
 *    그래서 기본값은 끔이다. (user_config.h 설명 참고)
 ************************************************************************************************/
#include "detect.h"
#include "settings.h"
#include "lamp.h"
#include "group.h"
#include "chase.h"
#include "ble_app.h"
#include "dev_at10.h"
#include "dev_wdt.h"
#include "dev_ls.h"

#define USE_AT10        (DETECT_SOURCE != SRC_FILT)
#define VERIFY_FILT_X16 ((VERIFY_FILT_PCT * 16 + 50) / 100)
#define FILT_KEEP_US    1000000U

typedef enum { V_IDLE, V_CHECKING, V_OK, V_REJECTED } verify_t;

static uint8_t  fallback;               /* 1 = AT10 출력이 없어 FILT 단독 */
static uint8_t  filt_hit;               /* 최근 FILT_VO 감지 있음 */
static uint32_t filt_hit_t;
static uint8_t  filt_ever;              /* 부팅 뒤 FILT_VO 감지가 한 번이라도 있었음 */
static uint32_t win_thr;                /* FILT_VO 창 하나 확인 임계, 0 = 아직 없음 */
static uint8_t  fb_hits;
static uint8_t  settling;               /* 부팅 직후 FILT 판정 무시 중 */
static uint32_t settle_t;

#if USE_AT10
static uint8_t  at10_active, raw_prev, edge_seen;
static uint32_t raw_t;
static uint8_t  hi_valid;
static uint32_t last_hi, last_post;
static uint8_t  v_state, v_rejects, v_bypass;
static uint32_t v_t0;
static uint8_t  ignore;                 /* AT10 소프트 리셋 직후 */
static uint32_t ignore_t;
static uint32_t sens_applied;
static uint8_t  retry_pending;
static uint32_t retry_t;
#endif

static uint8_t source_is(uint8_t s)
{
    uint8_t cur = DETECT_SOURCE;
    if (fallback && (cur == SRC_AT10 || cur == SRC_VERIFY)) cur = SRC_FILT;
    return cur == s;
}

#if (DIAG_LOG)
static uint32_t diag_energy, diag_thr;      /* 마지막 판정 창의 에너지와 임계 */
static uint32_t diag_floor, diag_max;       /* 노이즈 플로어, 직전 상태 출력 뒤 최대 에너지 */
static uint32_t diag_t, diag_edges;         /* 상태 출력 시각, AT10 출력이 변한 횟수 (누적) */
static uint8_t  diag_at10_prev;
#endif

/* 감지 확정 : 허용 상태면 그룹에 알리고 점등 */
static void motion(void)
{
    lamp_led_motion();
    ble_note_detect();
#if (DIAG_LOG)
    /* 이 기기 자체의 감지. e = 필터 에너지, thr = 임계, tx = 마지막 송신 뒤 ms, send 0 = 지금은 점등 불가 상태 */
    log_printf("[%d] DET e:%d thr:%d sens:%d tx:%d send:%d\n", NOW() / 1000U, diag_energy, diag_thr,
               cfg.sens, group_diag_ms_since_tx(), lamp_motion_allowed());
#endif
    if (!lamp_motion_allowed()) return;
    group_send_motion(chase_motion_payload());
    lamp_on_by_motion();
}

static void filt_mark(void)
{
    filt_hit = 1;
    filt_hit_t = NOW();
    filt_ever = 1;
}

void detect_filt_partial(uint32_t window_acc)
{
#if VERIFY_FAST
    /* 창이 끝나기 전이라도 누적 에너지가 창 하나 임계를 넘으면 바로 확인 (최대 128 ms 빠름) */
    if (!settling && win_thr && window_acc > win_thr) filt_mark();
#else
    (void)window_acc;
#endif
}

void detect_filt_window(uint32_t window_energy, uint32_t energy4, uint32_t noise_floor)
{
    if (settling) return;
#if VERIFY_FAST
    /* 확인 임계 : 감도 여유분만 VERIFY_FILT_PCT % (노이즈 플로어는 그대로 → 잡음만으로는 안 넘음) */
    win_thr = (noise_floor + (VERIFY_FILT_X16 >= 16 ? cfg.sens : (cfg.sens >> 4) * VERIFY_FILT_X16)) / 4U;
    if (window_energy > win_thr) filt_mark();
#else
    (void)window_energy;
#endif
#if (DIAG_LOG)
    diag_energy = energy4;
    diag_thr = noise_floor + cfg.sens;
    diag_floor = noise_floor;
    if (energy4 > diag_max) diag_max = energy4;
#endif
    if (!(noise_floor + cfg.sens < energy4)) return;       /* V1.2 판정 */
    filt_mark();

#if USE_AT10 && AT10_AUTO_FALLBACK
    if ((DETECT_SOURCE == SRC_AT10 || DETECT_SOURCE == SRC_VERIFY) && !fallback && !edge_seen && ++fb_hits >= 3U) {
        fallback = 1;
        log_printf("AT10 OUT silent -> FILT only\n");
    }
#else
    (void)fb_hits;
#endif

    if (source_is(SRC_FILT) || source_is(SRC_OR)) {
        motion();
    }
#if USE_AT10
    else if (source_is(SRC_AND)) {
        if (at10_active || (hi_valid && !ELAPSED(last_hi, MS2US(AND_WIN_MS))))
            motion();
    }
#endif
}

void detect_init(void)
{
    settling = (DETECT_BOOT_SETTLE_MS > 0);
    settle_t = NOW();
#if USE_AT10
    gpio_set_input(1UL << AT10_OUT_GPIO, GPIO_MODE_IN_PULL_UP);
    sens_applied = cfg.sens;            /* dev_radar_init 이 이미 씀 */
    ignore = 1;
    ignore_t = NOW();
#endif
#if (DIAG_LOG)
    diag_t = NOW();
    log_printf("detect source:%d auto_fallback:%d\n", DETECT_SOURCE, AT10_AUTO_FALLBACK);
#endif
}

#if USE_AT10
/* 감도가 바뀌면 (리모컨, 그룹 명령, 동기화) AT10 임계를 다시 쓰고 소프트 리셋 */
static void sens_task(void)
{
    uint32_t fail;
    if (cfg.sens == sens_applied) return;
    if (retry_pending && !ELAPSED(retry_t, 5000000U)) return;
    dev_wdt_feed();
    fail = at10_set_threshold(cfg.sens);
    at10_soft_reset();
    hal_clock_time_run();
    ignore = 1;
    ignore_t = NOW();
    if (fail) {
        retry_pending = 1;
        retry_t = NOW();
        log_printf("AT10 thr fail:%x\n", fail);
    } else {
        retry_pending = 0;
        sens_applied = cfg.sens;
    }
}

static void verify_task(uint8_t *ok)
{
    if (!at10_active) {
        v_state = V_IDLE;
        return;
    }
    if (v_state == V_IDLE) {
        v_state = V_CHECKING;
        v_t0 = NOW();
    }
    if (v_state == V_CHECKING || v_state == V_REJECTED) {
        /* AT10 High 인 동안 계속 확인 : FILT_VO 감지가 오는 즉시 인정 */
        if (filt_hit && !ELAPSED(filt_hit_t, MS2US(VERIFY_WIN_MS))) {
            v_state = V_OK;
        } else if (v_state == V_CHECKING && ELAPSED(v_t0, MS2US(VERIFY_WIN_MS))) {
            v_state = V_REJECTED;
            if (v_rejects < 255) v_rejects++;
            if (VERIFY_AUTO_BYPASS && !filt_ever && v_rejects >= 3 && !v_bypass) {
                v_bypass = 1;
                log_printf("FILT silent -> AT10 only\n");
            }
        }
    }
    *ok = (v_state == V_OK) || v_bypass;
}
#endif

void detect_task(void)
{
    if (settling && ELAPSED(settle_t, MS2US(DETECT_BOOT_SETTLE_MS))) settling = 0;
    if (filt_hit && ELAPSED(filt_hit_t, FILT_KEEP_US)) filt_hit = 0;

#if USE_AT10
    uint8_t raw, v_ok = 0;

    sens_task();

    raw = gpio_read_bits(1UL << AT10_OUT_GPIO) ? 1 : 0;
    if (!AT10_ACTIVE_HIGH) raw ^= 1;
    if (ignore) {
        if (ELAPSED(ignore_t, MS2US(AT10_IGNORE_AFTER_RESET_MS))) ignore = 0;
        else raw = 0;                                   /* 리셋 직후 자체검사 High 무시 */
    }

    if (raw != raw_prev) {
        raw_prev = raw;
        raw_t = NOW();
        edge_seen = 1;
#if (DIAG_LOG)
        diag_edges++;
#endif
    } else if (raw != at10_active && ELAPSED(raw_t, MS2US(AT10_DEB_MS))) {
        at10_active = raw;
    }
    if (at10_active) {
        hi_valid = 1;
        last_hi = NOW();
        lamp_led_motion();
    } else if (hi_valid && ELAPSED(last_hi, FILT_KEEP_US)) {
        hi_valid = 0;
    }

#if (DIAG_LOG)
    if (at10_active != diag_at10_prev) {
        diag_at10_prev = at10_active;
        log_printf("[%d] AT10 OUT=%d\n", NOW() / 1000U, at10_active);
    }
    if (ELAPSED(diag_t, 2000000U)) {        /* 2 s 마다 : max = 그 사이 최대 에너지, edges = AT10 변화 누적 */
        diag_t = NOW();
        log_printf("[%d] ST max:%d floor:%d sens:%d edges:%d fb:%d", NOW() / 1000U, diag_max,
                   diag_floor, cfg.sens, diag_edges, fallback);
        /* at10 = 임계 레지스터, lux = 광센서 mV, th = 조도 기준 mV (lux < th 이면 주간) */
        log_printf(" at10:%d lux:%d th:%d\n", at10_threshold_reg(cfg.sens), dev_ls_mv(), cfg.lux_mv);
        diag_max = 0;
    }
#endif

    if (source_is(SRC_VERIFY)) verify_task(&v_ok);

    if ((((source_is(SRC_AT10) || source_is(SRC_OR)) && at10_active) || v_ok) &&
        ELAPSED(last_post, MS2US(AT10_REPOST_MS))) {
        last_post = NOW();
        motion();
    }
#endif
}
