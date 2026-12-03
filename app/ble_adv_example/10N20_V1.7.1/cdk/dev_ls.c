/*************************************************************************************************
 * @file       dev_ls.c
 * @brief      조도 센서 : 급변(30 % 초과)은 3 번까지 무시, 4 점 이동 평균 (V1.2 와 같음)
 *
 *  평소 : 250 ms (TIMER1 2 ms × 125) 마다 1 번. 4 점 평균이라 1 초 = 4 번뿐이고, 소등 직후처럼 값이
 *         크게 바뀌면 3 번(750 ms)은 버려지므로 1 초 안에는 판정이 안정되지 않음.
 *  V1.7.1 재확인 : 소등 뒤 LS_FRESH_SETTLE_MS 기다린 다음 20 ms 마다 LS_FRESH_SAMPLES 번 재서
 *         (급변 무시 없이) 평균 → 버퍼 4 칸을 모두 그 값으로 채우고 판정. 약 0.6 s 에 끝남.
 *  멈춤(점등 중) : ADC 를 읽지 않고 마지막 평균 유지. 판정은 기준이 바뀌면 그 평균으로 다시 함.
 ************************************************************************************************/
#include "dev_ls.h"
#include "driver_gpadc.h"

#define LS_ADC_CHANNEL  GPADC_CHANNEL_GPIO15
#define LS_EVERY        125                                 /* 평소 : 2 ms × 125 = 250 ms */
#define LS_FRESH_EVERY  10                                  /* 재확인 : 2 ms × 10 = 20 ms */
#define LS_FRESH_SKIP   (LS_FRESH_SETTLE_MS / (2 * LS_FRESH_EVERY))

extern uint8_t is_gpadc_ilde(void);
extern void set_gpadc_idle(void);

static volatile ls_status_t status = LIGHT_SENSOR_DARK;
static volatile uint32_t avg;
static uint32_t buf[4];
static uint8_t  idx, rejects, tick_div;

static volatile uint8_t frozen;
static volatile uint8_t fresh;              /* 1 = 재확인 측정 중 */
static volatile uint8_t fresh_done;
static uint8_t  fresh_n;                    /* 지금까지 잰 횟수 (안정 대기 포함) */
static uint32_t fresh_sum;

void dev_ls_init(void)
{
    gpadc_channel_Init(LS_ADC_CHANNEL);
}

static uint32_t push(uint32_t v)
{
    buf[idx] = v;
    idx = (uint8_t)((idx + 1U) & 3U);
    return (buf[0] + buf[1] + buf[2] + buf[3]) >> 2;
}

static uint8_t ls_read(uint32_t *mv)
{
    if (!is_gpadc_ilde()) return 0;
    *mv = gpadc_get_sample(LS_ADC_CHANNEL);
    set_gpadc_idle();
    return 1;
}

static void fresh_tick(void)
{
    uint32_t raw;
    if (++tick_div < LS_FRESH_EVERY) return;
    tick_div = 0;
    if (!ls_read(&raw)) return;
    if (++fresh_n <= LS_FRESH_SKIP) return;                 /* 빛이 꺼지고 센서가 따라올 때까지 버림 */
    fresh_sum += raw;
    if (fresh_n < LS_FRESH_SKIP + LS_FRESH_SAMPLES) return;
    raw = fresh_sum / LS_FRESH_SAMPLES;
    buf[0] = buf[1] = buf[2] = buf[3] = raw;
    rejects = 0;
    avg = raw;
    fresh = 0;
    fresh_done = 1;
}

void dev_ls_tick_isr(uint16_t threshold_mv)
{
    if (fresh) {
        fresh_tick();
    } else if (!frozen && ++tick_div >= LS_EVERY) {
        uint32_t raw;
        tick_div = 0;
        if (ls_read(&raw)) {
            uint32_t diff = raw > avg ? raw - avg : avg - raw;
            if (avg != 0 && diff > avg * 30U / 100U && ++rejects <= 3) {
                avg = push(avg);
            } else {
                rejects = 0;
                avg = push(raw);
            }
        }
    }
    status = (avg < threshold_mv) ? LIGHT_SENSOR_BRIGHT : LIGHT_SENSOR_DARK;
}

ls_status_t dev_ls_status(void) { return status; }
uint32_t dev_ls_mv(void) { return avg; }

void dev_ls_freeze(uint8_t on) { frozen = on ? 1U : 0U; }

void dev_ls_fresh_start(void)
{
    fresh = 0;
    fresh_done = 0;
    fresh_n = 0;
    fresh_sum = 0;
    tick_div = 0;
    fresh = 1;
}

void dev_ls_fresh_cancel(void)
{
    fresh = 0;
    fresh_done = 0;
}

uint8_t dev_ls_fresh_done(void) { return fresh_done; }
