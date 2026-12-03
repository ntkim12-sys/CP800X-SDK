/*************************************************************************************************
 * @file       ble_app.c
 * @brief      안드로이드 앱 연동 : 명령 수신·인증·적용·전달, 상태 광고, 현장 키 등록
 *
 *  채널 전환 : 라이브러리는 수신 중에는 채널을 바꾸지 않는다. 진행 중인 수신이 끝난 뒤
 *  (패킷 수신 또는 20 ms 시간 초과) 다음 rx_start 에서 새 채널이 적용된다.
 *  채널 번호 38 = 2402 MHz 이고, 라이브러리가 이 번호에는 BLE 37 번 채널의 화이트닝을 쓴다.
 *
 *  인터럽트(ble_rx)는 24 B 를 옮겨 놓기만 하고, 해석과 인증은 메인 루프에서 한다.
 ************************************************************************************************/
#include "ble_app.h"

/* ══════════════════════════════ 스택 사용량 (진단) ═══════════════════════════
 * 부팅 때 빈 RAM(__HeapLimit ~ sp)에 표식을 채우고, 지워진 가장 낮은 곳을 찾음 */
#if (BLE_APP) && (DIAG_LOG) && defined(__riscv)
extern uint32_t __HeapLimit[], __StackLimit[], __StackTop[];
#define PAINT       0xC3A55A3CU

void ble_stack_paint(void)
{
    uintptr_t sp;
    __asm volatile("mv %0, sp" : "=r"(sp));
    for (volatile uint32_t *p = __HeapLimit; (uintptr_t)p < sp - 64U; p++) *p = PAINT;
}

static void stack_report(void)
{
    static uint32_t t, last;
    const volatile uint32_t *p = __HeapLimit;
    uint32_t used;
    if (!ELAPSED(t, 10000000U)) return;
    t = NOW();
    while (p < (const volatile uint32_t *)__StackTop && *p == PAINT) p++;
    used = (uint32_t)((uintptr_t)__StackTop - (uintptr_t)p);
    if (used == last) return;                       /* 늘었을 때만 출력 */
    last = used;
    log_printf("[%d] STACK max:%d of:%d\n", NOW() / 1000U, used,
               (uint32_t)((uintptr_t)__StackTop - (uintptr_t)__StackLimit));
}
#else
void ble_stack_paint(void) { }
#define stack_report()  ((void)0)
#endif

#if (BLE_APP)

#include "ble_auth.h"
#include "settings.h"
#include "group.h"
#include "lamp.h"
#include "dev_ls.h"
#include "driver_flash.h"
#include "api_rf_2g4.h"

/* 지역 버퍼가 있는 함수는 합치지 않음 : 합쳐지면 main 의 스택 칸이 항상 커짐 (88 -> 264 B 였음) */
#define NOINLINE            __attribute__((noinline))

#define BLE_RF_CH37         (2402 - 2364)
#define BLE_RF_CH38         (2426 - 2364)
#define BLE_RF_CH39         (2480 - 2364)

#define PERIOD_MIN_US       ((uint32_t)BLE_PERIOD_MS * 1000U)
#define BUSY_PERIOD_US      ((uint32_t)BLE_BUSY_PERIOD_MS * 1000U)
#define WINDOW_US           ((uint32_t)BLE_WINDOW_MS * 1000U)

#define ADV_HDR             0x42        /* ADV_NONCONN_IND, 임의 주소 */
#define AD_FIRST            8           /* [0] 헤더, [1] 길이, [2..7] 주소, [8..38] 광고 데이터 */

#define MSG_LEN             24U
#define STATUS_LEN          27U
#define TYPE_CMD            0x10U
#define TYPE_REG            0x11U
#define TYPE_STATUS         0x90U
#define PROTO_VER           0x02U

#define OP_QUERY            0x00U
#define OP_SENS             0x02U
#define OP_HOLD             0x03U
#define OP_STANDBY          0x04U
#define OP_ON_PCT           0x05U
#define OP_LUX              0x06U
#define OP_FADE             0x07U
#define OP_GROUP            0x08U

#define GROUP_MAX           16U

/* ══════════════════════════════ 수신 (인터럽트) ══════════════════════════════ */
static uint8_t          mail[MSG_LEN];
static volatile uint8_t mail_full;      /* 1 = 메인 루프가 아직 가져가지 않음 */
#if (DIAG_LOG)
/* 광고 채널에서 받은 31 B 광고 전체 / 그중 앱 형식 (10 02, 11 02) */
static volatile uint32_t rx_any, rx_app;
#endif

__RAM_CODE_SECTION void ble_rx(const uint8_t *d)
{
    uint32_t i = AD_FIRST;

    /* 광고 형식 : 0 = 연결 가능, 2 = 비연결, 6 = 검색 응답 가능한 비연결.
     * 실기에서 Android 태블릿(nRF Connect NON-CONNECTABLE)은 6 으로 보냄 */
    uint32_t type = d[0] & 0x0FU;
    if ((type != 0x00U && type != 0x02U && type != 0x06U) || d[1] != 0x25U) return;
#if (DIAG_LOG)
    rx_any++;
#endif
    while (i + 1U < MAX_RF_LENGTH) {
        uint32_t l = d[i];
        if (l == 0U || i + 1U + l > MAX_RF_LENGTH) return;
        /* [길이] FF [Company ID 하위, 상위 바이트 (BLE_COMPANY_ID)] [10 또는 11] 02 ... */
        if (d[i + 1U] == 0xFFU && l >= 3U + MSG_LEN &&
            d[i + 2U] == (uint8_t)(BLE_COMPANY_ID & 0xFFU) && d[i + 3U] == (uint8_t)(BLE_COMPANY_ID >> 8) &&
            (d[i + 4U] == TYPE_CMD || d[i + 4U] == TYPE_REG) && d[i + 5U] == PROTO_VER) {
#if (DIAG_LOG)
            rx_app++;
#endif
            if (!mail_full) {
                for (uint32_t k = 0; k < MSG_LEN; k++) mail[k] = d[i + 4U + k];
                mail_full = 1;
            }
            return;
        }
        i += l + 1U;
    }
}

/* ══════════════════════════════ 그룹이 바쁜 동안 ═════════════════════════════ */
static uint8_t  grp_busy;
static uint32_t grp_busy_t;

void ble_group_busy(void)
{
#if (BLE_BUSY_HOLD_MS > 0)
    grp_busy = 1;
    grp_busy_t = NOW();
#endif
}

uint16_t ble_rx_channel(uint16_t group_channel)
{
    static uint32_t t0, jitter;
    static uint8_t  started;

#if (BLE_BUSY_HOLD_MS > 0)
    if (grp_busy && ELAPSED(grp_busy_t, (uint32_t)BLE_BUSY_HOLD_MS * 1000U)) grp_busy = 0;
#endif
    if (!started || ELAPSED(t0, (grp_busy ? BUSY_PERIOD_US : PERIOD_MIN_US) + jitter)) {
        /* 폰의 광고 주기와 계속 어긋나지 않게 주기를 매번 바꿈 */
        started = 1;
        t0 = NOW();
        jitter = (t0 % 64U) * 1000U;
    }
    return ELAPSED(t0, WINDOW_US) ? group_channel : BLE_RF_CH37;
}

/* ══════════════════════════════ 저장 (현장 키) ═══════════════════════════════
 * 설정(0x1003C000, V1.2 와 같은 배치)과 다른 섹터.
 * 0x1003E000 은 양산 CRC, 0x1003F000 은 양산 주소가 쓰는 곳이라 쓰지 않음.
 * 0x1003D000 은 SDK OTA 예제의 설정 자리 : OTA 를 넣게 되면 옮겨야 함 */
#define STORE_ADDR          (FLASH_BASE_ADDR + FLASH_TOTAL_SIZE - FLASH_TAIL_RS + 0x1000U)
#define STORE_MAGIC         0x31454C42U             /* "BLE1" */

typedef struct {
    uint32_t magic;
    uint8_t  key[AUTH_KEY_LEN];
    uint32_t site;
    uint32_t auth_seq;                              /* 마지막 인증 순번 (재전송 판정) */
    uint32_t check;
} store_t;

static store_t  store;
static uint8_t  have_key, dirty;
static uint32_t dirty_t;

static uint32_t store_sum(const store_t *s)
{
    const uint8_t *p = (const uint8_t *)s;
    uint32_t sum = 0x5A5A5A5AU;
    for (uint32_t i = 0; i < sizeof(*s) - sizeof(s->check); i++) sum = sum * 31U + p[i];
    return sum;
}

static void store_save(void)
{
    store.magic = STORE_MAGIC;
    store.check = store_sum(&store);
    dirty = 0;
    flash_sector_erase(STORE_ADDR);
    flash_write(STORE_ADDR, (uint8_t *)&store, sizeof(store));
}

static uint32_t applied_seq;                        /* 마지막 적용 순번 (그룹 중계 포함, 상태 표시용) */

void ble_init(void)
{
    flash_read(STORE_ADDR, (uint8_t *)&store, sizeof(store));
    have_key = (uint8_t)(store.magic == STORE_MAGIC && store.check == store_sum(&store));
    if (!have_key) memset(&store, 0, sizeof(store));
    applied_seq = store.auth_seq;
#if (DIAG_LOG)
    log_printf("BLE key:%d site:%x seq:%x\n", have_key, store.site, store.auth_seq);
#endif
}

/* ══════════════════════════════ 상태 광고 ════════════════════════════════════ */
static uint8_t  tx_on, tx_now;                      /* 상태를 보내는 중 / 바로 한 번 */
static uint32_t tx_req_t, tx_t;
static uint8_t  reg_open;
static uint32_t reg_t;
static uint16_t detect_count;
static uint8_t  detect_valid;
static uint32_t detect_t;

void ble_note_detect(void)
{
    /* 감지가 이어지는 동안 128 ms 마다 불림 : 1 s 넘게 끊긴 뒤의 감지를 새 감지로 셈 */
    if (!detect_valid || ELAPSED(detect_t, 1000000U)) detect_count++;
    detect_valid = 1;
    detect_t = NOW();
}

static uint8_t sens_level(uint32_t sens)
{
    static const uint32_t t[] = { SENS_L1, SENS_L2, SENS_L3, SENS_L4, SENS_L5, SENS_L6 };
    for (uint32_t i = 0; i < 6U; i++)
        if (t[i] == sens) return (uint8_t)(i + 1U);
    return 0;
}

static const uint16_t k_lux[] = { LUX_KEY_17, LUX_KEY_16, LUX_KEY_12, LUX_KEY_13 };

static uint8_t lux_index(uint16_t mv)
{
    for (uint32_t i = 0; i < 4U; i++)
        if (k_lux[i] == mv) return (uint8_t)i;
    return 0xFF;
}

static void put16(uint8_t *p, uint32_t v) { p[0] = (uint8_t)(v >> 8); p[1] = (uint8_t)v; }

static void put32(uint8_t *p, uint32_t v)
{
    put16(p, v >> 16);
    put16(p + 2, v);
}

static uint32_t get32(const uint8_t *p)
{
    return ((uint32_t)p[0] << 24) | ((uint32_t)p[1] << 16) | ((uint32_t)p[2] << 8) | p[3];
}

static NOINLINE void status_send(void)
{
    static uint8_t p[MAX_RF_LENGTH];                /* 송신이 끝날 때까지 남아 있어야 함 */
    uint8_t *b = &p[AD_FIRST + 4];                  /* 상태 27 B */
    uint8_t  mac[32];
    uint32_t lux = dev_ls_mv();
    lamp_state_t s = lamp_state();

    p[0] = ADV_HDR;
    p[1] = MAX_RF_LENGTH - 2U;
    memcpy(&p[2], group_lamp_addr(), 6);
    p[7] |= 0xC0U;                                  /* 임의 고정 주소 형식 */
    p[AD_FIRST] = 30;                               /* Manufacturer data 하나로 31 B 를 채움 */
    p[AD_FIRST + 1] = 0xFF;
    p[AD_FIRST + 2] = (uint8_t)(BLE_COMPANY_ID & 0xFFU);    /* Company ID 는 하위 바이트 먼저 */
    p[AD_FIRST + 3] = (uint8_t)(BLE_COMPANY_ID >> 8);

    b[0] = TYPE_STATUS;
    b[1] = PROTO_VER;
    b[2] = cfg.group;
    b[3] = lamp_em_active() ? MODE_MANUAL : cfg.mode;     /* V1.7.1 EM 50 % 강제 점등 = 앱에 "강제 ON" */
    b[4] = sens_level(cfg.sens);
    put16(&b[5], cfg.hold_ms / 1000U);
    b[7] = cfg.standby_pct;
    b[8] = cfg.on_pct;
    b[9] = lux_index(cfg.lux_mv);
    put16(&b[10], lux);
    b[12] = (uint8_t)((lamp_motion_recent(1000) ? 0x01U : 0U) |
                      ((cfg.flags & FL_FADE) ? 0x02U : 0U) |
                      ((cfg.flags & FL_CHASE) ? 0x04U : 0U) |
                      ((s == LAMP_ON || s == LAMP_MANUAL || lamp_em_active()) ? 0x08U : 0U) |
                      (reg_open ? 0x10U : 0U) |
                      (have_key ? 0x20U : 0U));
    put16(&b[13], detect_count);
    put16(&b[15], BLE_FW_VERSION);
    put32(&b[17], applied_seq);
    if (have_key) {
        ble_hmac(store.key, AUTH_DOMAIN_STATUS, &p[2], 6, b, 21, mac);
        memcpy(&b[21], mac, 6);
    } else {
        memset(&b[21], 0, 6);
    }

    rf_private_2g4_tx_data(p, MAX_RF_LENGTH, BLE_RF_CH37);
    rf_private_2g4_tx_data(p, MAX_RF_LENGTH, BLE_RF_CH38);
    rf_private_2g4_tx_data(p, MAX_RF_LENGTH, BLE_RF_CH39);
}

/* 상태를 BLE_STATUS_HOLD_S 동안 보냄. now = 다음 주기를 기다리지 않고 바로 한 번 */
static void status_request(uint8_t now)
{
    if (!tx_on) {
        tx_on = 1;
        now = 1;
#if (DIAG_LOG)
        log_printf("[%d] BLE status tx on\n", NOW() / 1000U);
#endif
    }
    tx_req_t = NOW();
    if (now) tx_now = 1;
}

static void status_task(void)
{
    if (reg_open && ELAPSED(reg_t, (uint32_t)BLE_REG_WINDOW_S * 1000000U)) {
        reg_open = 0;
#if (DIAG_LOG)
        log_printf("[%d] BLE REG window closed\n", NOW() / 1000U);
#endif
    }
    if (tx_on && !reg_open && ELAPSED(tx_req_t, (uint32_t)BLE_STATUS_HOLD_S * 1000000U)) {
        tx_on = tx_now = 0;
#if (DIAG_LOG)
        log_printf("[%d] BLE status tx off\n", NOW() / 1000U);
#endif
    }
    if (!tx_on) return;
    if (!tx_now && !ELAPSED(tx_t, (uint32_t)BLE_STATUS_MS * 1000U)) return;
    /* "바로" 요청이 이어져도 BLE_STATUS_MIN_MS 보다 자주 보내지 않음 */
    if (tx_now && !ELAPSED(tx_t, (uint32_t)BLE_STATUS_MIN_MS * 1000U)) return;
    tx_now = 0;
    tx_t = NOW();
    status_send();
}

/* ══════════════════════════════ 설정 적용 ════════════════════════════════════ */
static uint8_t value_ok(uint8_t op, uint32_t v)
{
    static const uint16_t hold[] = { 2, 10, 15, 20, 30, 60, 180, 300, 600 };

    switch (op) {
    case OP_QUERY:   return v == 0U;
    case OP_SENS:    return v >= 1U && v <= 6U;
    case OP_HOLD:
        for (uint32_t i = 0; i < sizeof(hold) / sizeof(hold[0]); i++)
            if (v == hold[i]) return 1;
        return 0;
    case OP_STANDBY: return v == 0U || v == 10U || v == 20U || v == 30U;
    case OP_ON_PCT:  return v >= BRIGHT_MIN_PCT && v <= 100U && v % 5U == 0U;
    case OP_LUX:     return v <= 3U;
    case OP_FADE:    return v <= 1U;
    /* V1.7.1 : 0xFF = 그룹 해제 (리모컨 1E 짧게와 같음, 키 잠금은 없음) */
    case OP_GROUP:   return ((v & 0xFFU) >= 1U && (v & 0xFFU) <= GROUP_MAX) || (v & 0xFFU) == GROUP_NONE;
    default:         return 0;                      /* 01 (강제 ON/OFF) 은 앱에 없음 */
    }
}

/* 그룹 명령 02 ~ 07. 모드(센서 / 강제 ON, OFF)는 바꾸지 않고, 확인 표시 없이 적용 */
static void setting_apply(uint8_t op, uint32_t v)
{
    static const uint32_t sens[] = { SENS_L1, SENS_L2, SENS_L3, SENS_L4, SENS_L5, SENS_L6 };

    switch (op) {
    case OP_SENS:    cfg.sens = sens[v - 1U]; break;
    case OP_HOLD:    cfg.hold_ms = v * 1000U; break;
    case OP_STANDBY: cfg.standby_pct = (uint8_t)v; break;
    case OP_ON_PCT:  cfg.on_pct = (uint8_t)v; break;
    case OP_LUX:     cfg.lux_mv = k_lux[v]; break;
    case OP_FADE:    cfg.flags = (uint8_t)(v ? (cfg.flags | FL_FADE) : (cfg.flags & ~FL_FADE)); break;
    default:         return;
    }
    settings_save();
    if (!lamp_seq_running()) {                      /* 부팅/확인 표시 중이면 끝날 때 새 값이 적용됨 */
        lamp_state_t s = lamp_state();
        if (op == OP_STANDBY && s == LAMP_STANDBY) lamp_restore(s);
        if (op == OP_ON_PCT) lamp_refresh_brightness();
    }
}

/* 앱 명령의 그룹 프레임 데이터 : [CMD_APP][명령][값 상위][값 하위] */
void ble_apply_from_group(uint32_t code, uint32_t seq)
{
    uint8_t  op = (uint8_t)(code >> 16);
    uint32_t v = code & 0xFFFFU;

    if (op < OP_SENS || op > OP_FADE || !value_ok(op, v)) return;
    if (seq == applied_seq) return;                 /* 폰에게서 직접 받아 이미 적용함 */
    group_sync_stop();                              /* 더 새로운 명령 → 내 이전 설정은 그만 보냄 */
    setting_apply(op, v);
    applied_seq = seq;
#if (DIAG_LOG)
    log_printf("[%d] BLE GRP op:%x val:%d seq:%x\n", NOW() / 1000U, op, v, seq);
#endif
}

/* ══════════════════════════════ 명령 처리 ════════════════════════════════════ */
static uint8_t  seen_ok[MSG_LEN], seen_bad[MSG_LEN];
static uint8_t  have_ok, have_bad;
static uint8_t  ok_wants_status;

static void reject(const uint8_t *m, const char *why)
{
    memcpy(seen_bad, m, MSG_LEN);
    have_bad = 1;
#if (DIAG_LOG)
    log_printf("[%d] BLE reject:%s\n", NOW() / 1000U, why);
#else
    (void)why;
#endif
}

static NOINLINE void command(const uint8_t *m)
{
    uint8_t  group = m[4], op = m[9], mac[32];
    uint32_t seq = get32(&m[5]), value = get32(&m[10]);

    if (!have_key)                                                  { reject(m, "no key"); return; }
    if ((((uint32_t)m[2] << 8) | m[3]) != store.site)               { reject(m, "site"); return; }
    ble_hmac(store.key, AUTH_DOMAIN_CMD, m, 16, 0, 0, mac);
    if (!ble_auth_equal(mac, &m[16], 8))                            { reject(m, "auth"); return; }
    if (m[14] || m[15] || !value_ok(op, value) ||
        (op == OP_GROUP ? group != 0U : group > GROUP_MAX) ||
        (op != OP_QUERY && op != OP_GROUP && group == 0U))          { reject(m, "value"); return; }

    memcpy(seen_ok, m, MSG_LEN);
    have_ok = 1;

    if (op == OP_QUERY) {                           /* 그룹 0 = 모두. 순번은 저장하지 않음 */
        ok_wants_status = (uint8_t)(group == 0U || group == cfg.group);
        if (ok_wants_status) status_request(1);
        return;
    }
    ok_wants_status = 1;                            /* 지난 순번이어도 상태는 알림 : 앱이 순번을 맞춤 */
    if (seq <= store.auth_seq) {
#if (DIAG_LOG)
        log_printf("[%d] BLE old seq:%x last:%x\n", NOW() / 1000U, seq, store.auth_seq);
#endif
        status_request(1);
        return;
    }
    store.auth_seq = seq;
    dirty = 1;
    dirty_t = NOW();

#if (DIAG_LOG)
    log_printf("[%d] BLE CMD op:%x val:%x group:%d seq:%x (my group:%d)\n", NOW() / 1000U, op, value,
               group, seq, cfg.group);
#endif
    if (op == OP_GROUP) {
        const uint8_t *a = group_lamp_addr();
        if ((value >> 8) == (((uint32_t)a[2] << 16) | ((uint32_t)a[1] << 8) | a[0])) {
            group_sync_stop();                      /* 이전 설정을 새 그룹에 보내지 않음 */
            cfg.group = (uint8_t)value;
            settings_save();
            applied_seq = seq;
        }
    } else {
        /* 대상 그룹이 아니어도 전달은 함 (기존 그룹 중계와 같음). 적용은 대상 그룹만 */
        if (cfg.group == group && seq != applied_seq) {
            group_sync_stop();
            setting_apply(op, value);
            applied_seq = seq;
            if (op != OP_FADE) group_sync_start();  /* 이전 펌웨어 램프도 같은 값이 되도록 */
        }
        group_send_app(group, ((uint32_t)CMD_APP << 24) | ((uint32_t)op << 16) | value, seq);
    }
    status_request(1);
}

static NOINLINE void registration(const uint8_t *m)
{
    static const char label[9] = { '1', '0', 'N', '2', '0', '-', 'R', 'E', 'G' };
    uint8_t msg[9 + 20], hash[32];

    if (!reg_open) {                                /* 창이 열리기 전의 광고는 기억하지 않음 */
#if (DIAG_LOG)
        static uint32_t shown;
        if (shown != get32(&m[20])) {
            shown = get32(&m[20]);
            log_printf("[%d] BLE reg data ignored: window closed\n", NOW() / 1000U);
        }
#endif
        return;
    }
    memcpy(msg, label, 9);
    memcpy(&msg[9], m, 20);
    ble_sha256_short(msg, sizeof(msg), hash);
    if (!ble_auth_equal(hash, &m[20], 4))           { reject(m, "reg check"); return; }

    memcpy(store.key, &m[4], AUTH_KEY_LEN);
    store.site = ((uint32_t)m[2] << 8) | m[3];
    store.auth_seq = 0;
    applied_seq = 0;
    have_key = 1;
    have_ok = have_bad = 0;                         /* 이전 키로 판정한 기억은 버림 */
    reg_open = 0;
    store_save();
#if (DIAG_LOG)
    log_printf("[%d] BLE REG ok site:%x\n", NOW() / 1000U, store.site);
#endif
    status_request(1);
}

#if (DIAG_LOG)
/* 10 s 마다. app 이 늘지 않으면 폰의 앱 형식 광고를 받지 못하고 있음 */
static void rx_report(void)
{
    static uint32_t t;
    if (!ELAPSED(t, 10000000U)) return;
    t = NOW();
    log_printf("[%d] BLE adv37 any:%d app:%d\n", NOW() / 1000U, rx_any, rx_app);
}
#else
#define rx_report()     ((void)0)
#endif

static void mail_task(void)
{
    uint8_t m[MSG_LEN];

    if (!mail_full) return;
    memcpy(m, mail, MSG_LEN);
    mail_full = 0;

    /* 폰은 같은 광고를 약 100 ms 마다 보냄 : 이미 판정한 것은 다시 계산하지 않음 */
    if (have_ok && memcmp(m, seen_ok, MSG_LEN) == 0) {
        if (ok_wants_status) status_request(0);
        return;
    }
    if (have_bad && memcmp(m, seen_bad, MSG_LEN) == 0) return;

    if (m[0] == TYPE_CMD) command(m);
    else                  registration(m);
}

void ble_register_open(void)
{
    reg_open = 1;
    reg_t = NOW();
    have_bad = 0;
#if (DIAG_LOG)
    log_printf("[%d] BLE REG window open %d s\n", NOW() / 1000U, BLE_REG_WINDOW_S);
#endif
    status_request(1);
}

void ble_task(void)
{
    mail_task();
    status_task();
    stack_report();
    rx_report();
    if (dirty && ELAPSED(dirty_t, (uint32_t)BLE_SAVE_DELAY_MS * 1000U)) store_save();
}

#else   /* BLE_APP == 0 : 무선 동작은 V1.4 와 같음 */

void     ble_init(void)                                     { }
void     ble_rx(const uint8_t *d)                           { (void)d; }
uint16_t ble_rx_channel(uint16_t group_channel)             { return group_channel; }
void     ble_task(void)                                     { }
void     ble_group_busy(void)                               { }
void     ble_note_detect(void)                              { }
void     ble_register_open(void)                            { }
void     ble_apply_from_group(uint32_t code, uint32_t seq)  { (void)code; (void)seq; }

#endif
