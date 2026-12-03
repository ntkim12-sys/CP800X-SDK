/*************************************************************************************************
 * @file       dev_light.h
 * @brief      램프 PWM (TIMER4, GPIO4, 4 kHz)
 ************************************************************************************************/
#ifndef __DEV_LIGHT_H__
#define __DEV_LIGHT_H__

#include "app.h"

#define LIGHT_FULL      3000U       /* PWM 한 주기 카운트 = 100 % */

void dev_light_init(void);
void dev_light_set(uint32_t duty);  /* 0 ~ LIGHT_FULL */

#endif
