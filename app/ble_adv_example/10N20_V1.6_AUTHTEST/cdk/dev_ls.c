/*************************************************************************************************
 * @file       dev_ls.c
 * @brief      조도 센서 : 급변(30 % 초과)은 3 번까지 무시, 4 점 이동 평균 (V1.2 와 같음)
 ************************************************************************************************/
#include "dev_ls.h"
#include "driver_gpadc.h"

#define LS_ADC_CHANNEL  GPADC_CHANNEL_GPIO15

extern uint8_t is_gpadc_ilde(void);
extern void set_gpadc_idle(void);

static volatile ls_status_t status = LIGHT_SENSOR_DARK;
static uint32_t avg, buf[4];
static uint8_t  idx, rejects;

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

void dev_ls_sample_isr(uint16_t threshold_mv)
{
    if (is_gpadc_ilde()) {
        uint32_t raw = gpadc_get_sample(LS_ADC_CHANNEL);
        set_gpadc_idle();
        uint32_t diff = raw > avg ? raw - avg : avg - raw;
        if (avg != 0 && diff > avg * 30U / 100U && ++rejects <= 3) {
            avg = push(avg);
        } else {
            rejects = 0;
            avg = push(raw);
        }
    }
    status = (avg < threshold_mv) ? LIGHT_SENSOR_BRIGHT : LIGHT_SENSOR_DARK;
}

ls_status_t dev_ls_status(void) { return status; }
uint32_t dev_ls_mv(void) { return avg; }
