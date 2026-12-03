/*************************************************************************************************
 * @file       dev_at10.h
 * @brief      AT10LP1T1RDB 레지스터 설정 (I2C)
 ************************************************************************************************/
#ifndef __DEV_AT10_H__
#define __DEV_AT10_H__

#include "app.h"

void     at10_chip_init(uint16_t seed, uint32_t sens);  /* 부팅 설정 (끝에 소프트 리셋) */
uint32_t at10_set_threshold(uint32_t sens);             /* FILT 감도 값에 맞는 AT10 임계. 반환 0 = 성공 */
void     at10_soft_reset(void);
uint32_t at10_threshold_reg(uint32_t sens);             /* 그 감도의 임계 레지스터 값 */

#endif
