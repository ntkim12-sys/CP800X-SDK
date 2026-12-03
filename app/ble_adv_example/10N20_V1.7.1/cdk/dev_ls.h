/*************************************************************************************************
 * @file       dev_ls.h
 * @brief      조도 센서 (ADC GPIO15)
 *
 *  V1.7.1 : 점등 중에는 판정을 멈춤 (램프 자체 빛 때문에 오판정). 조도 재확인 때는 소등 직후
 *           빠르게 새로 재서 판정 (dev_ls_fresh_*).
 ************************************************************************************************/
#ifndef __DEV_LS_H__
#define __DEV_LS_H__

#include "app.h"

typedef enum {
    LIGHT_SENSOR_DARK,          /* 야간 → 감지 동작 */
    LIGHT_SENSOR_BRIGHT         /* 주간 → 감지 무시 */
} ls_status_t;

void        dev_ls_init(void);
void        dev_ls_tick_isr(uint16_t threshold_mv);     /* TIMER1 인터럽트 (2 ms) 마다 */
ls_status_t dev_ls_status(void);
uint32_t    dev_ls_mv(void);                            /* 평균 측정값 mV */

void        dev_ls_freeze(uint8_t on);                  /* 1 = 판정 멈춤 (마지막 평균 유지) */
void        dev_ls_fresh_start(void);                   /* 재확인 측정 시작 (안정 대기 → 빠르게 여러 번) */
void        dev_ls_fresh_cancel(void);
uint8_t     dev_ls_fresh_done(void);                    /* 1 = 재확인 측정 끝, dev_ls_status() 가 새 판정 */

#endif
