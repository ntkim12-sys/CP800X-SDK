/*************************************************************************************************
 * @file       settings.h
 * @brief      플래시에 저장하는 설정
 *
 *  위치와 배치는 V1.2 원본 / patched 와 같다 (0x1003C000 : magic 0xA5A5A5A5 + 20 B).
 *  그래서 patched 를 쓰던 보드에 V1.4 를 올려도 설정(그룹, 감도, 시간 ...)이 유지된다.
 ************************************************************************************************/
#ifndef __SETTINGS_H__
#define __SETTINGS_H__

#include "app.h"

#define MODE_MANUAL     0       /* 강제 ON (0x1C, 밝기 수동) */
#define MODE_SENSOR     1       /* 센서 자동 */
#define MODE_OFF        2       /* 강제 OFF (0x1D) */

#define FL_MARK         0x80U   /* 1 = 확장 플래그 형식 (V1.2 원본은 이 바이트가 0x01) */
#define FL_FADE         0x40U
#define FL_CHASE        0x20U
#define FL_POS          0x1FU   /* 순차 점등 순번 (0 = 미학습) */

#define GROUP_NONE      0xFFU
#define STANDBY_FOREVER 0xFFFFFFFFU

typedef struct {
    uint8_t  mode;
    uint8_t  flags;
    uint8_t  on_pct;            /* 감지 점등 밝기 % */
    uint8_t  standby_pct;       /* 대기 밝기 % */
    uint32_t sens;              /* FILT 에너지 임계 (AT10 임계는 이 값으로 찾음) */
    uint32_t hold_ms;           /* 점등 유지시간 */
    uint32_t standby_ms;        /* 대기 유지시간, STANDBY_FOREVER = 무한 */
    uint16_t lux_mv;            /* 조도 기준, 0 = 무시 */
    uint8_t  group;             /* GROUP_NONE = 그룹 없음 */
    uint8_t  manual_pct;        /* 수동 점등 밝기 % */
} settings_t;

_Static_assert(sizeof(settings_t) == 20, "플래시 배치가 V1.2 와 달라짐");

extern settings_t cfg;

/* V1.7.1 : 순차 점등 간격 (ms). 20 B 배치를 바꾸지 않으려고 설정 뒤(+24)에 따로 저장.
 * 이전 펌웨어가 저장한 곳은 지운 상태(0xFF) → CHASE_STEP_MS */
extern uint16_t cfg_chase_ms;

void settings_init(void);
void settings_save(void);       /* 바뀐 내용이 있을 때만 플래시에 씀 */

#endif
