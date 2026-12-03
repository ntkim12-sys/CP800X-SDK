/*************************************************************************************************
 * @file       user_config.h
 * @brief      10N20 V1.3 사용자 설정 (patch/user_config.ini 의 C 헤더 버전)
 *
 *  10N20 V1.2 바이너리 패치(patch/cave/cave.c)의 기능을 소스로 옮긴 것입니다.
 *  값을 고치고 CDK 에서 다시 빌드하면 됩니다. (범위 검사는 맨 아래 _Static_assert)
 *
 *  ★ 그룹 안의 기기는 모두 같은 user_config 로 빌드한 펌웨어여야 같은 키가 같은 값이 됩니다.
 *  ★ 시간은 ms, 감도(SENS)는 FILT 에너지 임계(클수록 둔감), AT10_THR 는 1000 단위(레지스터 = 값/1000).
 ************************************************************************************************/
#ifndef __USER_CONFIG_H__
#define __USER_CONFIG_H__

/* ── [mains] 전원 주파수: 60 = 120 Hz 노치 (패치 값), 50 = 원본 100 Hz 노치 ───────────────── */
#define MAINS_HZ                    60

/* ── [detect] 감지 판정 방식 ──────────────────────────────────────────────────────────────
 *  SRC_FILT   : 원본. AT10 FILT_VO(IF)를 ADC 로 샘플 → 필터 → 에너지 판정
 *  SRC_AT10   : AT10 내장 감지 출력(GPIO) 단독
 *  SRC_AND    : FILT 판정 + AT10 출력이 AND_WIN_MS 안에 같이 있어야 감지
 *  SRC_OR     : 둘 중 하나라도 감지
 *  SRC_VERIFY : AT10 출력 High → ±VERIFY_WIN_MS 안에 FILT 감지가 있어야 인정 (WRR-1020 S60_REQUIRE_FILT)   */
/* ── [remote] 허용 리모컨. NEC 앞 2바이트가 이 값이고 키가 0x00~0x1F 인 신호만 받음 (그 외는 무시) ── */
#define IR_ADDR_CODE                0xBA45U /* 표준 NEC 주소 0x45 + 반전 0xBA (WRR 리모컨 IR_USER_B) */

#define SRC_FILT                    0
#define SRC_AT10                    1
#define SRC_AND                     2
#define SRC_OR                      3
#define SRC_VERIFY                  4
#define DETECT_SOURCE               SRC_VERIFY

#define AT10_OUT_GPIO               18      /* AT10 16번 → CP8101 GPIO18 (-1 = 미연결) */
#define AT10_AUTO_FALLBACK          1       /* AT10 출력이 안 움직이는데 FILT 가 3번 감지하면 FILT 로 자동 전환 */
#define AT10_ACTIVE_HIGH            1
#define AT10_DEB_MS                 15
#define AT10_REPOST_MS              128
#define AND_WIN_MS                  300
#define VERIFY_WIN_MS               300
#define VERIFY_AUTO_BYPASS          1
#define VERIFY_FAST                 1       /* FILT 확인을 128 ms 창 하나로 */
#define VERIFY_FILT_PCT             60      /* 30 ~ 100, 1/16 단위로 반올림 */

/* ── [at10] AT10 / AND / OR / VERIFY 일 때 AT10 레지스터에 추가로 쓰는 값 ──────────────────── */
#define AT10_SELFCHK_MS             100     /* 0x3C/0x3D  (AT10 기본 3000) */
#define AT10_OUT_HOLD_MS            300     /* 0x45~0x49  */
#define AT10_PROT_MS                1000    /* 0x52/0x53  */
#define AT10_GAIN                   3       /* 0x60[7:4], 원본 3 */
#define AT10_IGNORE_AFTER_RESET_MS  600

/* ── [sensitivity] 리모컨 감도 키 (SENS = FILT 임계, AT10_THR = AT10 내장 임계) ───────────── */
#define SENS_KEY_08                 80000   /* 키 0x08 (가장 둔감)  = DETECTION_LEVEL1 */
#define AT10_THR_KEY_08             40000
#define SENS_KEY_09                 60000   /* 키 0x09              = DETECTION_LEVEL2 */
#define AT10_THR_KEY_09             34000
#define SENS_KEY_0C                 35000   /* 키 0x0C              = DETECTION_LEVEL3 */
#define AT10_THR_KEY_0C             28000
#define SENS_KEY_0D                 25000   /* 키 0x0D 짧게         = DETECTION_LEVEL4 짧게 */
#define AT10_THR_KEY_0D             22000
#define SENS_KEY_0D_LONG            20000   /* 키 0x0D 길게 (가장 민감) */
#define AT10_THR_KEY_0D_LONG        16000
#define SENS_FACTORY                SENS_KEY_0C     /* 키 0x1F + 첫 부팅 기본값 = 감도 단계(80000~20000)의 중간 */
#define AT10_THR_FACTORY            AT10_THR_KEY_0C
#define SENS_1F_LONG                15000   /* 키 0x1F 길게 = 공장 초기화 + 감도 최대 */
#define AT10_THR_1F_LONG            16000

/* ── [lux] 조도 기준 (mV). 0 = 조도 무시. 측정 < 기준 → 주간(무시), ≥ 기준 → 야간(동작) ──────── */
#define LUX_KEY_12                  2980    /* LUX_LEVEL_1 */
#define LUX_KEY_13                  3120     /* NIGHT */
#define LUX_KEY_16                  2550    /* LUX_LEVEL_2 */
#define LUX_KEY_17                  0       /* DAY */
#define LUX_FIRST_BOOT              LUX_KEY_17

/* ── [hold] 점등 유지시간 (초) 짧게 / 길게 ────────────────────────────────────────────────── */
#define HOLD_KEY_10                 10
#define HOLD_KEY_10_LONG            2
#define HOLD_KEY_11                 20
#define HOLD_KEY_11_LONG            180
#define HOLD_KEY_14                 30
#define HOLD_KEY_14_LONG            300
#define HOLD_KEY_15                 60
#define HOLD_KEY_15_LONG            600
#define HOLD_KEY_1F                 15      /* 키 0x1F (센서 모드 기본) 의 유지시간 */
#define HOLD_FIRST_BOOT             HOLD_KEY_1F

/* ── [standby] 대기(디밍) 밝기 % ──────────────────────────────────────────────────────────── */
#define STANDBY_PCT_KEY_0A          0
#define STANDBY_PCT_KEY_0B          10
#define STANDBY_PCT_KEY_0E          20
#define STANDBY_PCT_KEY_0F          30
#define STANDBY_PCT_KEY_1F          20      /* 키 0x1F (센서 모드 기본) 의 대기 밝기 */
#define STANDBY_FIRST_BOOT_PCT      STANDBY_PCT_KEY_1F
#define STANDBY_TIME_S              (-1)    /* -1 = 무한 */

/* ── [bright] 점등 밝기 % / ±5 % ──────────────────────────────────────────────────────────── */
#define ON_PCT_KEY_02               100
#define ON_PCT_KEY_06               50
#define ON_FIRST_BOOT_PCT           ON_PCT_KEY_02
#define BRIGHT_STEP_WRR             1       /* 1 = 0x03/0x07 짧게 = 밝기 ±STEP % (그룹 전체), 0 = 원본(±10 %) */
#define BRIGHT_STEP_PCT             5
#define BRIGHT_MIN_PCT              10

/* ── [fade] 페이드 ───────────────────────────────────────────────────────────────────────── */
#define FADE_FEATURE                1
#define FADE_DEFAULT_ON             1       /* 0x02 길게 = 켬, 0x06 길게 = 끔 (플래시 저장). 처음 기본값 */
#define FADE_REMOTE                 1
#define FADE_SENSOR_IN              1
#define FADE_SENSOR_OUT             1
#define FADE_UP_MS                  500     /* 0 → 100 % */
#define FADE_DOWN_MS                700     /* 100 → 0 % */
#define DISPLAY_WRR                 1       /* 1 = WRR-1020 부팅/확인 표시, 0 = 원본 10N20 깜빡임 */
#define LONG_ACK_MS                 1750
#define LONG_ACK                    1

/* ── [group] 그룹 ID 확장 5~16 ────────────────────────────────────────────────────────────── */
#define GROUP_EXT                   1
#define GROUP_WINDOW_MS             5000

/* ── [chase] 순차 점등 + 순번 학습 ────────────────────────────────────────────────────────── */
#define CHASE_FEATURE               1
#define CHASE_STEP                  3       /* 100 ms 단위 (1 ~ 20) */
#define CHASE_LEARN_MS              120000

/* ── [led] 상태 LED ───────────────────────────────────────────────────────────────────────── */
#define LED_ENABLE                  1
#define LED_GPIO                    7       /* CP8101 11번 핀 = GPIO7 */
#define LED_ACTIVE_LOW              1
#define LED_DET_HOLD_MS             300
#define LED_IR_MS                   200

/* ══════════════════════ 아래는 위 값에서 계산되는 파생 값 (수정 금지) ══════════════════════ */
#define USE_AT10                    (DETECT_SOURCE != SRC_FILT)
#define CFG_STEP_MS                 (CHASE_STEP * 100)
#define VERIFY_FILT_X16             (((VERIFY_FILT_PCT) * 16 + 50) / 100)
#define AT10_THR_REG(v)             ((((v) + 500) / 1000) > 1023 ? 1023 : (((v) + 500) / 1000))
#define MS2US(x)                    ((uint32_t)(x) * 1000U)
#define PCT2DUTY(p)                 ((p) ? (PWM_CYCLE_CNT * (p) / 100 - 1) : 0)
#define FADE_UP_STEP                ((3000U * 10U) / FADE_UP_MS)        /* 10 ms 마다 */
#define FADE_DOWN_STEP              ((3000U * 10U) / FADE_DOWN_MS)

_Static_assert(MAINS_HZ == 50 || MAINS_HZ == 60, "MAINS_HZ 는 50 또는 60");
_Static_assert(DETECT_SOURCE >= SRC_FILT && DETECT_SOURCE <= SRC_VERIFY, "DETECT_SOURCE 범위");
_Static_assert(VERIFY_FILT_PCT >= 30 && VERIFY_FILT_PCT <= 100, "VERIFY_FILT_PCT 는 30~100");
_Static_assert(CHASE_STEP >= 1 && CHASE_STEP <= 20, "CHASE_STEP 은 1~20");
_Static_assert(CHASE_LEARN_MS >= 10000 && CHASE_LEARN_MS <= 600000, "CHASE_LEARN_MS 범위");
_Static_assert(AT10_OUT_GPIO >= -1 && AT10_OUT_GPIO <= 23, "AT10_OUT_GPIO 범위");
_Static_assert(AT10_GAIN >= 0 && AT10_GAIN <= 13, "AT10_GAIN 범위");
_Static_assert(BRIGHT_STEP_PCT >= 1 && BRIGHT_STEP_PCT <= 50, "BRIGHT_STEP_PCT 범위");
_Static_assert(FADE_UP_MS >= 30 && FADE_DOWN_MS >= 30, "FADE_*_MS 는 30 이상");

#endif /* __USER_CONFIG_H__ */
