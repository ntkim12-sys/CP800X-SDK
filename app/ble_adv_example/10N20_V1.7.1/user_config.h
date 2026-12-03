/*************************************************************************************************
 * @file       user_config.h
 * @brief      10N20 V1.7.1 사용자 설정 (값의 원본: patch/user_config.ini)
 *
 *  리모컨 : NEC 주소 0x45, 32 키 (WRR-1020 배열)
 *  값을 바꾼 뒤 다시 빌드하면 적용됩니다. 이미 플래시에 저장된 설정이 있는 보드는
 *  리모컨 0x1F 를 눌러야 "공장 기본값" 이 새로 적용됩니다.
 ************************************************************************************************/
#ifndef __USER_CONFIG_H__
#define __USER_CONFIG_H__

/* ── 전원 주파수 ─────────────────────────────────────────────────────────────
 * 60 = 60 Hz 지역용 필터 계수 (10N20_V1.2_patched 와 같음),  50 = V1.2 원본 계수 */
#define MAINS_HZ                60

/* ── 감지 판정 방식 ──────────────────────────────────────────────────────────
 * SRC_FILT   : FILT_VO(P6 / ADC) 에너지 판정만 (V1.2 원본 방식)
 * SRC_AT10   : AT10 내장 감지 출력(P18)만
 * SRC_AND    : FILT 판정 + AT10 출력이 AND_WIN_MS 안에 같이 있어야 감지
 * SRC_OR     : 둘 중 하나라도 감지
 * SRC_VERIFY : AT10 출력 High → FILT_VO 확인이 있어야 감지, 확인되면 High 동안 유지  ★ 기본 */
#define SRC_FILT                0
#define SRC_AT10                1
#define SRC_AND                 2
#define SRC_OR                  3
#define SRC_VERIFY              4
#define DETECT_SOURCE           SRC_VERIFY

#define AT10_OUT_GPIO           18      /* AT10 16번(gpio) 핀 → CP8101 P18 */
#define AT10_ACTIVE_HIGH        1
/* 0 (기본) : 항상 DETECT_SOURCE 대로 동작.
 * 1 : AT10 출력이 한 번도 안 움직였는데 FILT 가 3번 감지 → FILT 단독 (patched 의 규칙).
 *     ★ 실기에서 부팅 과도 신호나 잡음만으로 이 조건이 성립해 AT10 확인이 꺼지고 오감지가 계속될 수 있었음.
 *     AT10 출력을 쓸 수 없는 보드에서만 켬 (0 인 상태에서 그런 보드는 감지를 하지 않음). */
#define AT10_AUTO_FALLBACK      0
#define AT10_DEB_MS             15
#define AT10_REPOST_MS          128     /* AT10 High 동안 감지를 다시 보내는 간격 */
#define AND_WIN_MS              300
#define VERIFY_WIN_MS           300
#define VERIFY_AUTO_BYPASS      1       /* FILT 가 한 번도 감지 안 하고 3번 거부 → AT10 단독 */
#define VERIFY_FAST             1       /* FILT 확인을 128 ms 창 하나로 (0 = 4창 합 512 ms 기준) */
#define VERIFY_FILT_PCT         60      /* 확인 임계 = (노이즈 플로어 + 감도 × 이 %) / 4  (1/16 단위로 반올림) */

/* 부팅 직후 FILT 판정을 무시하는 시간 [ms]. 0 = 무시하지 않음.
 * AT10_AUTO_FALLBACK 을 1 로 쓸 때만 감지 방식에 영향이 있음 (부팅 과도 신호가 3번 감지로 세어짐). */
#define DETECT_BOOT_SETTLE_MS   0

/* ── AT10 레지스터 ─────────────────────────────────────────────────────────── */
#define AT10_SELFCHK_MS         100
#define AT10_OUT_HOLD_MS        300
#define AT10_PROT_MS            1000
#define AT10_GAIN               3       /* 0x60[7:4], 0 = 최대 이득 (3 dB/단) */
#define AT10_IGNORE_AFTER_RESET_MS 600  /* 소프트 리셋 뒤 AT10 출력 무시 */

/* ╔══════════════════════════════════════════════════════════════════════════╗
 * ║ 감도 6 단계 (레이더 감지 거리)
 * ╠══════════════════════════════════════════════════════════════════════════╣
 * ║  리모컨: 0x08=L1  0x09=L2  0x1F=L3(Default)  0x0C=L4  0x0D=L5  0x0D 길게=L6
 * ║  USER_SENS_TABLE : AT10 감지 임계 (×100 단위, 임계 레지스터 = 값 ÷ 100, 반올림. 6550 → 66)
 * ║                    값이 작을수록 멀리 감지 (민감), 클수록 둔감. 사용 범위 100 ~ 102300
 * ║  ★ 목표 거리는 10GHz 보드에서 실측 보정한 값. 10N20 (CP8101) 에서는 아직 확인하지 않음.
 * ╚══════════════════════════════════════════════════════════════════════════╝ */
/*                         L1      L2      L3      L4      L5      L6           */
/*  목표 거리 (실측 보정)        1.0m    1.5m    2.0m    2.5m    3.0m    3.5~4.0m      */
#define USER_SENS_TABLE  { 4000U,  3500U,  3000U,  2500U,  2000U,  1600U }

/* 단계별 FILT_VO 확인 임계 (에너지, 클수록 둔감). AT10 이 감지해도 이 확인을 넘어야 동작.
 * 이 값이 저장되고 그룹에 동기화되는 "감도 값" 이므로 6 개는 서로 달라야 함. */
#define SENS_L1                 80000
#define SENS_L2                 60000
#define SENS_L3                 35000
#define SENS_L4                 30000
#define SENS_L5                 25000
#define SENS_L6                 20000

#define SENS_KEY_08             SENS_L1
#define SENS_KEY_09             SENS_L2
#define SENS_KEY_0C             SENS_L4
#define SENS_KEY_0D             SENS_L5
#define SENS_KEY_0D_LONG        SENS_L6
#define SENS_1F_LONG            SENS_L6     /* 0x1F 길게 = 감도 최대 */
#define SENS_LEGACY             45000       /* 이전 펌웨어(V1.2/patched)의 기본 감도 값 — 동기화 호환용 (AT10 은 L3) */

/* ── 공장 기본값 : 리모컨 0x1F 와 첫 부팅 (저장값이 없을 때) ────────────────────
 * 감도 L3, 대기 20 %, 점등 유지 15 s */
#define SENS_FACTORY            SENS_L3
#define FACTORY_STANDBY_PCT     20
#define FACTORY_HOLD_S          15

/* ── 조도 기준 (광센서 mV, 측정 < 기준 = 주간 → 감지 무시, 0 = 조도 무시) ───────
 * 기준이 높을수록 더 어두워야 동작 */
#define LUX_KEY_16              2550    /* 리모컨 0x16 (2.55 V) 약간 어두워지면 동작 */
#define LUX_KEY_12              2980    /* 리모컨 0x12 (2.98 V) 중간 */
#define LUX_KEY_13              3120    /* 리모컨 0x13 (3.12 V) 가장 어두울 때만 동작 */
#define LUX_KEY_17              0       /* 리모컨 0x17 조도 무시 */
#define LUX_FIRST_BOOT          LUX_KEY_17

/* ── 조도 재확인 (V1.7.1) ─────────────────────────────────────────────────────
 * 램프가 켜져 있으면(감지 점등, 대기 0 % 초과) 램프 빛 때문에 조도 판정을 멈춤. 조도 기준이 있으면
 * (0x16/0x12/0x13) 빛이 LUX_RECHECK_S 동안 이어질 때 페이드 없이 LUX_RECHECK_OFF_MS 소등하고 조도를
 * 새로 잼 : 어두움 → 바로 하던 상태(점등/대기)로, 밝음 → 바로 0 % (주간 소등) 후 실시간 조도 판정,
 * 야간이 되면 대기 밝기로. 조도 기준이 새로 정해지면(부팅 포함) 켜져 있을 때 바로 한 번 재확인.
 * 0x17(주간 = 조도 무시)·수동 점등은 재확인 안 함.
 * 시험 때는 LUX_RECHECK_S 를 60 정도로 줄여서 확인 */
#define LUX_RECHECK_S           (30 * 60)
#define LUX_RECHECK_OFF_MS      1000
#define LS_FRESH_SETTLE_MS      200     /* 소등 뒤 이 시간은 버림 (빛 잔광·센서 응답) */
#define LS_FRESH_SAMPLES        16      /* 그다음 20 ms 마다 이만큼 재서 평균 (320 ms) → 약 0.52 s 에 판정 */

/* ── 점등 유지시간 (초) : 짧게 / 길게 ─────────────────────────────────────────── */
#define HOLD_KEY_10             10
#define HOLD_KEY_10_LONG        2
#define HOLD_KEY_11             20
#define HOLD_KEY_11_LONG        180
#define HOLD_KEY_14             30
#define HOLD_KEY_14_LONG        300
#define HOLD_KEY_15             60
#define HOLD_KEY_15_LONG        600

/* ── 대기(디밍) ────────────────────────────────────────────────────────────── */
#define STANDBY_PCT_KEY_0A      0
#define STANDBY_PCT_KEY_0B      10
#define STANDBY_PCT_KEY_0E      20
#define STANDBY_PCT_KEY_0F      30
#define STANDBY_TIME_S          (-1)    /* 대기 유지시간, -1 = 무한 */

/* ── 점등 밝기 ─────────────────────────────────────────────────────────────── */
#define ON_PCT_KEY_02           100
#define ON_PCT_KEY_06           50
#define ON_FIRST_BOOT_PCT       ON_PCT_KEY_02
#define BRIGHT_STEP_PCT         5       /* 0x03 / 0x07 짧게 = ±5 % (그룹 전체) */
#define BRIGHT_MIN_PCT          10

/* ── 페이드 (0x02 길게 = 켬, 0x06 길게 = 끔) ────────────────────────────────── */
#define FADE_DEFAULT_ON         1
#define FADE_UP_MS              500     /* 0 → 100 % */
#define FADE_DOWN_MS            700     /* 100 → 0 % */

/* ── 리모컨 ───────────────────────────────────────────────────────────────── */
#define IR_ADDR_CODE            0xBA45U /* 우리 리모컨 주소 2바이트. 타사 리모컨은 무시 */
#define IR_LONG_MS              800     /* 누르는 중 이 시간을 넘으면 길게 */
#define LONG_ACK_MS             1750    /* 길게 성공 표시 (누른 순간부터) */
#define IR_LOCK_MS              5000    /* 0x1E(그룹 해제) 뒤 키 잠금 */

/* ── 그룹 ID 확장 : 그룹 키를 길게 누르고 손을 뗀 뒤 이 시간 안에 같은 위치 키 → 5 ~ 16 */
#define GROUP_WINDOW_MS         5000

/* ── 순차 점등 (0x03 길게 = 켬 + 순번 학습, 0x07 길게 = 끔) ──────────────────── */
#define CHASE_STEP_MS           300     /* 이웃 기기 사이 점등 간격 (처음 값) */
/* V1.7.1 : 간격 선택 (그룹 전체, 저장됨). 0x0B 길게 = 400, 0x0F 길게 = 500, 0x1F(공장 기본) = 300.
 * 0x0B / 0x0F 짧게는 그대로 대기 10 / 30 % */
#define CHASE_STEP_KEY_0B_LONG  400
#define CHASE_STEP_KEY_0F_LONG  500
#define CHASE_LEARN_MS          120000

/* ── EM 입력 (P21) : 50 % 강제 점등 (V1.7.1, WRR-1020 과 같음) ─────────────────────
 * 내부 풀업, Low 액티브. EM_DEBOUNCE_MS 동안 Low 가 이어지면 센서·조도·리모컨과 관계없이 출력 EM_PCT %
 * (리모컨 램프 모드·OFF 보다 우선). High 로 EM_DEBOUNCE_MS 이어지면 자동 동작으로 복귀(대기부터 다시 판정).
 * EM 동안 바꾼 리모컨·앱 설정은 저장되고 복귀 뒤 적용. 0 = 사용 안 함 (V1.7.0 과 같음) */
#define EM_ENABLE               1
#define EM_GPIO                 21      /* CP8101 QFN20 18 번 핀 = P21 */
#define EM_PCT                  50
#define EM_DEBOUNCE_MS          100     /* 10 ms × 10 회 */

/* ── 상태 LED (P7) : 감지 중 + 리모컨 수신 ───────────────────────────────────── */
#define LED_ENABLE              1
#define LED_GPIO                7
#define LED_ACTIVE_LOW          1
#define LED_DET_HOLD_MS         300
#define LED_IR_MS               200

/* ── 진단 로그 (UART0, P9 = TX, 115200) ──────────────────────────────────────
 * 1 : 부팅 때 리셋 원인과 저장된 설정, 그룹 명령을 보내고 받을 때를 출력. 램프 동작은 같음. */
#define DIAG_LOG                1

/* ── 2.4G 수신 멈춤 복구 (V1.4.1) ─────────────────────────────────────────── */
#define RF_WATCHDOG             1       /* 0 = V1.4 와 같음 (원인 구분 로그만 추가) */
#define RF_WD_IDLE_MS           100     /* 하드웨어가 이만큼 계속 쉬면 복구. 수신 시간 초과(20 ms)보다 커야 함 */
#define RF_WD_MIN_MS            500     /* idle 복구 사이의 최소 간격 */
#define RF_WD_QUIET_MS          10000   /* 받은 것도 보낸 것도 없이 이만큼 지나면 복구 */

/* ── 안드로이드 앱 연동 (ble_app.h, 규격 ble_app/PROTOCOL_v1_draft.md) ─────
 * 1 : 주기마다 짧게 BLE 광고 채널 37 을 듣고, 인증한 앱 명령을 적용. 상태는 광고로 알림.
 * 0 : 무선 동작은 V1.4 와 같음 (비교 시험용) */
#define BLE_APP                 1
#define BLE_FW_VERSION          0x0171  /* 상태에 실리는 버전 : V1.7.1 (앱에 "V1.7.1" 으로 보임) */
/* Manufacturer Data 의 Company ID. 0xFFFF = 시험용. 판매 전에 Bluetooth SIG 가 발급한 ID 로 바꿈.
 * ★ 앱 Protocol.COMPANY_ID 와 같아야 함 (다르면 앱 명령도 상태도 서로 안 들림) */
#define BLE_COMPANY_ID          0xFFFFU
#define BLE_PERIOD_MS           200     /* 주기 : 이 값 + 0 ~ 63 ms */
#define BLE_WINDOW_MS           40      /* 주기마다 광고 채널을 듣는 시간 */
/* 새 감지 / 리모컨 / 앱 명령을 보내거나 받은 뒤 HOLD 동안은 BLE 를 덜 들음 (그룹 누락 감소 목적).
 * 이 동안은 폰 명령을 늦게 받음. HOLD 0 = 사용 안 함 */
#define BLE_BUSY_PERIOD_MS      1000    /* 이때의 주기 : 이 값 + 0 ~ 63 ms */
#define BLE_BUSY_HOLD_MS        3000
/* 상태 광고는 인증한 명령을 받은 뒤와 키 등록 창이 열린 동안만 보냄.
 * 계속 보내면 실기에서 FILT 잡음이 커졌음 */
#define BLE_STATUS_MS           1000    /* 상태 광고 간격 */
#define BLE_STATUS_MIN_MS       200     /* 새 명령에 바로 답할 때의 최소 간격 */
#define BLE_STATUS_HOLD_S       10      /* 마지막 인증 명령 뒤 상태를 보내는 시간 */
#define BLE_REG_WINDOW_S        60      /* 리모컨 1E 길게 : 키 등록 창 */
#define BLE_SAVE_DELAY_MS       5000    /* 마지막 명령 뒤 순번을 저장하기까지 */

#endif
