/*************************************************************************************************
 * @file       app.h
 * @brief      공통 헤더와 시간 도우미
 ************************************************************************************************/
#ifndef __APP_H__
#define __APP_H__

#include <string.h>
#include "include.h"
#include "driver_gpio.h"
#include "driver_sys.h"
#include "hal_clock.h"
#include "log_dbg.h"
#include "user_config.h"

#define MS2US(x)        ((uint32_t)(x) * 1000U)

/* hal_clock 시각 [us]. 메인 루프 맨 앞의 hal_clock_time_run() 이 갱신한다.
 * 약 71 분마다 한 바퀴 돌기 때문에 경과 시간은 항상 부호 없는 뺄셈으로 재고,
 * 오래 남는 "창" 은 별도의 플래그로 닫는다 (시각 비교만 쓰면 한 바퀴 뒤 다시 열림). */
#define NOW()               hal_clock_get_system_tick()
#define ELAPSED(t0, dt_us)  ((uint32_t)(NOW() - (t0)) >= (uint32_t)(dt_us))

#endif
