/*************************************************************************************************
 * @file       dev_radar.c
 * @brief      FILT_VO(AT10 IF 출력) 샘플링, 대역 필터, 에너지 / 노이즈 플로어
 *
 *  V1.2 원본(decomp/radar_driver_notes.md)과 같은 계산. 60 Hz 계수는 patched 와 같음.
 *  샘플링 : TIMER1 (24 MHz XTAL / 2, 카운트 24000), ADC ch GPIO6, 1~1300 mV 만 사용, ×8
 ************************************************************************************************/
#include "dev_radar.h"
#include "dev_at10.h"
#include "settings.h"
#include "detect.h"
#include "driver_timer.h"
#include "driver_gpadc.h"
#include "driver_clkcal.h"

#define RADAR_ADC_CHANNEL   GPADC_CHANNEL_GPIO6
#define RADAR_TIMER_PERIOD  2000            /* timer_init 인자 → TIMER1 카운트 24000 (V1.2 와 같음) */
#define RADAR_ADC_MAX_MV    1300
#define PAUSE_US            200000U
#define FIFO_NUM            16
#define WINDOW_NUM          128
#define NF_INIT             32000000U       /* "아직 없음" 표시 */
#define NF_FIRST_LIMIT      150000U
#define NF_FIRST_CLAMP      10000U
#define NSTAGE              3
#define OUT_MAX             32767

/* 라이브러리 : ADC 를 쓰기 전/후 */
extern uint8_t is_gpadc_ilde(void);
extern void set_gpadc_idle(void);

/* ── 필터 계수 {b0, b1, b2, a1, a2} × 3 단, Q14 ─────────────────────────── */
#if (MAINS_HZ == 60)
static const int32_t k_bq1[NSTAGE * 5] = {          /* 노치 */
    14505, -20770, 14505, 23149, -16227,
    14514, -21543, 14514, 24388, -16236,
    20037, -29228, 20037, 23169, -15376 };
static const int32_t k_bq2[NSTAGE * 5] = {          /* 노치 + 저역 통과 */
    16192, -23700, 16192, 24158, -15790,
     8810, -10525,  8810, 21309, -12017,
     3717,   3717,     0,  8331,      0 };
#else
static const int32_t k_bq1[NSTAGE * 5] = {
    14510, -23208, 14510, 25936, -16227,
    14510, -23751, 14510, 26825, -16236,
    20052, -32456, 20052, 25702, -15376 };
static const int32_t k_bq2[NSTAGE * 5] = {
    16179, -26245, 16179, 26531, -15790,
     8902, -12713,  8902, 23312, -12017,
     3717,   3717,     0,  8331,      0 };
#endif

typedef struct { int32_t x1, x2, y1, y2; } bq_state_t;
static bq_state_t bq1_state[NSTAGE], bq2_state[NSTAGE];

static volatile uint16_t fifo[FIFO_NUM];
static volatile uint8_t  fifo_wr, fifo_rd;

static uint8_t           running;
static uint32_t          pause_t;
static volatile uint8_t  pause_req;

/* 에너지 / 노이즈 플로어 */
static uint32_t baseline, sum_y, win_acc, win_n;
static uint32_t win_e1, win_e2, win_e3;
static uint32_t noise_floor = NF_INIT;
static uint32_t stab_cnt, stab_ref, stab_tol, stab_sum;
static uint32_t floor_hold = 4;

static int32_t biquad(const int32_t *c, bq_state_t *s, int32_t x)
{
    for (uint32_t i = 0; i < NSTAGE; i++, c += 5, s++) {
        int64_t acc = (int64_t)(int32_t)(c[0] * x)
                    + (int32_t)(c[1] * s->x1) + (int32_t)(c[2] * s->x2)
                    + (int32_t)(c[3] * s->y1) + (int32_t)(c[4] * s->y2);
        acc >>= 14;
        if (acc > OUT_MAX) acc = OUT_MAX;
        s->x2 = s->x1;
        s->x1 = x;
        s->y2 = s->y1;
        s->y1 = (int32_t)acc;
        x = (int32_t)acc;
    }
    return x;
}

static uint8_t adc_read(uint16_t *mv)
{
    if (!is_gpadc_ilde()) return 0;
    *mv = gpadc_get_sample(RADAR_ADC_CHANNEL);
    set_gpadc_idle();
    return 1;
}

void dev_radar_sample_isr(void)
{
    uint16_t mv = 0;
    uint8_t nx;
    if (!adc_read(&mv) || mv == 0 || mv > RADAR_ADC_MAX_MV) return;
    nx = (uint8_t)((fifo_wr + 1U) % FIFO_NUM);
    if (nx == fifo_rd) return;                  /* 꽉 차면 버림 */
    fifo[fifo_wr] = (uint16_t)(mv << 3);
    fifo_wr = nx;
}

void dev_radar_init(void)
{
    uint16_t seed;
    uint32_t sum = 0;

    gpadc_channel_Init(RADAR_ADC_CHANNEL);
    seed = gpadc_get_sample(RADAR_ADC_CHANNEL);     /* 설정 전 IF 전압 = AT10 주파수 난수 */
    DELAY_MS(10);
    at10_chip_init(seed, cfg.sens);

    floor_hold = 4;
    for (uint32_t n = 0; n < WINDOW_NUM; ) {
        uint16_t mv;
        if (adc_read(&mv)) { sum += mv; n++; }
    }
    baseline = sum >> 7;
    sum_y = sum;                                    /* V1.2 와 같게 첫 창 합에 남겨 둠 */

    timer_init(TIMER1, RADAR_TIMER_PERIOD);
    running = 1;
    log_printf("dev_radar_init\n");
}

/* 적외선 인터럽트에서 호출 */
__RAM_CODE_SECTION void dev_radar_pause(void)
{
    timer_disable(TIMER1);
    pause_req = 1;
}

void dev_radar_floor_speed(uint32_t n) { floor_hold = n; }

static void stab_reset(void)
{
    stab_cnt = 0;
    stab_sum = 0;
}

/* 환경 잡음 추적 : 에너지가 안정된 구간이면 노이즈 플로어를 천천히 따라감 */
static void floor_update(uint32_t energy)
{
    if (stab_cnt == 0) {
        stab_tol = 1;
        stab_ref = energy;
    }
    if (!(stab_ref < energy + stab_tol && energy < stab_tol + stab_ref)) {
        stab_reset();
        return;
    }
    stab_cnt++;
    stab_sum += energy;
    stab_ref = stab_sum / stab_cnt;
    stab_tol = stab_ref >> 3;
    if (stab_tol > 4000) stab_tol = 4000;
    if (stab_tol < 1000) stab_tol = 1000;

    if (stab_ref < noise_floor) {                   /* 더 조용해짐 → 내림 */
        uint32_t need = (noise_floor - stab_ref > 80000U) ? 5U : 6U;
        if (stab_cnt >= need) {
            if (floor_hold > 16) {
                if (need == 5)                          noise_floor = stab_ref;
                else if (stab_ref + 4000 < noise_floor) noise_floor = (noise_floor + stab_ref) >> 1;
            }
            stab_reset();
        }
    } else if (stab_cnt >= floor_hold) {            /* 더 시끄러움 → 올림 */
        if (stab_ref - noise_floor < 1500000U) noise_floor = (noise_floor + stab_ref) >> 1;
        stab_reset();
    }
}

static void window_end(void)
{
    uint32_t cur = win_acc, e3 = win_e2, energy;

    baseline = ((sum_y >> 7) + baseline) >> 1;
    energy = win_e3 + win_e2 + win_e1 + cur;        /* 4 창 합 */
    if (noise_floor == NF_INIT) {
        noise_floor = energy + 3000;
        if (noise_floor > NF_FIRST_LIMIT) noise_floor = NF_FIRST_CLAMP;
    }
    win_e3 = e3;
    win_e2 = win_e1;
    win_e1 = cur;
    win_n = 0;
    sum_y = 0;
    win_acc = 0;

    floor_update(energy);
    detect_filt_window(cur, energy, noise_floor);
}

void dev_radar_process(void)
{
    if (pause_req) {
        pause_req = 0;
        running = 0;
        pause_t = NOW();
    }
    if (!running && ELAPSED(pause_t, PAUSE_US)) {
        running = 1;
        timer_enable(TIMER1);
    }

    if (fifo_rd == fifo_wr) return;
    {
        int32_t  x = fifo[fifo_rd];
        uint32_t y;
        fifo_rd = (uint8_t)((fifo_rd + 1U) % FIFO_NUM);

        y = (uint32_t)biquad(k_bq2, bq2_state, biquad(k_bq1, bq1_state, x));
        sum_y += y;
        win_acc += (baseline < y) ? y - baseline : baseline - y;

        if (++win_n >= WINDOW_NUM) window_end();
        else                       detect_filt_partial(win_acc);
    }
}
