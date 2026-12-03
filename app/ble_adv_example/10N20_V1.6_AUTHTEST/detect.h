/*************************************************************************************************
 * @file       detect.h
 * @brief      감지 판정 : FILT_VO 에너지 판정 + AT10 감지 출력
 ************************************************************************************************/
#ifndef __DETECT_H__
#define __DETECT_H__

#include "app.h"

void detect_init(void);                 /* dev_radar_init() 뒤에 호출 */
void detect_task(void);                 /* AT10 출력 폴링, 감도 변경 반영 */

/* dev_radar 가 부르는 함수 */
void detect_filt_window(uint32_t window_energy, uint32_t energy4, uint32_t noise_floor);   /* 128 샘플마다 */
void detect_filt_partial(uint32_t window_acc);                                              /* 샘플마다 */

#endif
