/*************************************************************************************************
 * @file       dev_ls.h
 * @brief      조도 센서 (ADC GPIO15)
 ************************************************************************************************/
#ifndef __DEV_LS_H__
#define __DEV_LS_H__

#include "app.h"

typedef enum {
    LIGHT_SENSOR_DARK,          /* 야간 → 감지 동작 */
    LIGHT_SENSOR_BRIGHT         /* 주간 → 감지 무시 */
} ls_status_t;

void        dev_ls_init(void);
void        dev_ls_sample_isr(uint16_t threshold_mv);   /* TIMER1 인터럽트, 125 번에 한 번 */
ls_status_t dev_ls_status(void);
uint32_t    dev_ls_mv(void);                                 /* 평균 측정값 mV */

#endif
