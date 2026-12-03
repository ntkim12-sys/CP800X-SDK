/*************************************************************************************************
 * @file       ble_poc.c
 * @brief      BLE 앱 1 단계 : 실현 시험
 *
 *  채널 전환 : 라이브러리는 수신 중에는 채널을 바꾸지 않는다. 진행 중인 수신이 끝난 뒤
 *  (패킷 수신 또는 20 ms 시간 초과) 다음 rx_start 에서 새 채널이 적용된다.
 *  채널 번호 38 = 2402 MHz 이고, 라이브러리가 이 번호에는 BLE 37 번 채널의 화이트닝을 쓴다.
 ************************************************************************************************/
#include "ble_poc.h"

#if (BLE_POC)

#include "settings.h"
#include "group.h"
#include "dev_ls.h"
#include "api_rf_2g4.h"
#include "auth_test.h"

#define BLE_RF_CH37         (2402 - 2364)
#define BLE_RF_CH38         (2426 - 2364)
#define BLE_RF_CH39         (2480 - 2364)

#define PERIOD_MIN_US       ((uint32_t)BLE_POC_PERIOD_MS * 1000U)
#define BUSY_PERIOD_US      ((uint32_t)BLE_POC_BUSY_PERIOD_MS * 1000U)
#define WINDOW_US           ((uint32_t)BLE_POC_WINDOW_MS * 1000U)
#define SLOT_US             3000000U
#define SLOTS_PER_RESULT    100U

#define ADV_HDR             0x42        /* ADV_NONCONN_IND, 임의 주소 */
#define AD_FIRST            8           /* [0] 헤더, [1] 길이, [2..7] 주소, [8..38] 광고 데이터 */
#define PHONE_MAGIC         0x10
#define LAMP_MAGIC          0x90

/* RF 인터럽트가 쓰고 메인 루프가 읽음 */
static volatile uint32_t rx_hits;
static volatile uint8_t  rx_tag;
static volatile int8_t   rx_rssi;
/* 수신 함수 확인용 : 광고 채널에서 받은 31 B 광고 전체 / 그중 SDK 송신 예제(주소 11 22 33 44 55 66) */
static volatile uint32_t rx_any, rx_sdk;

__RAM_CODE_SECTION void ble_poc_rx(const uint8_t *d)
{
    uint32_t i = AD_FIRST;

    /* 광고 형식 : 0 = 연결 가능, 2 = 비연결, 6 = 검색 응답 가능한 비연결.
     * 실기에서 Android 태블릿(nRF Connect NON-CONNECTABLE)은 6 으로 보냄 */
    uint32_t type = d[0] & 0x0FU;
    if ((type != 0x00U && type != 0x02U && type != 0x06U) || d[1] != 0x25U) return;
    rx_any++;
    if (d[2] == 0x11U && d[3] == 0x22U && d[4] == 0x33U && d[5] == 0x44U && d[6] == 0x55U && d[7] == 0x66U)
        rx_sdk++;
    while (i + 1U < MAX_RF_LENGTH) {
        uint32_t l = d[i];
        if (l == 0U || i + 1U + l > MAX_RF_LENGTH) return;
        /* [길이] FF [FF FF = 시험용 Company ID] 10 01 tt ... */
        if (d[i + 1U] == 0xFFU && l >= 6U && d[i + 2U] == 0xFFU && d[i + 3U] == 0xFFU &&
            d[i + 4U] == PHONE_MAGIC && d[i + 5U] == 0x01U) {
            rx_tag = d[i + 6U];
            rx_rssi = (int8_t)rf_get_rssi();
            rx_hits++;
            return;
        }
        i += l + 1U;
    }
}

/* ── 그룹이 바쁜 동안 ─────────────────────────────────────────────────── */
static uint8_t  grp_busy, slot_busy;            /* slot_busy : 이번 3 s 구간에 바쁜 때가 있었음 */
static uint32_t grp_busy_t;

void ble_poc_group_busy(void)
{
#if (BLE_POC_BUSY_HOLD_MS > 0)
    grp_busy = slot_busy = 1;
    grp_busy_t = NOW();
#endif
}

/* ── 수신 채널 시간표 ─────────────────────────────────────────────────── */
uint16_t ble_poc_rx_channel(uint16_t group_channel)
{
    static uint32_t t0, jitter;
    static uint8_t  started;

#if (BLE_POC_BUSY_HOLD_MS > 0)
    if (grp_busy && ELAPSED(grp_busy_t, (uint32_t)BLE_POC_BUSY_HOLD_MS * 1000U)) grp_busy = 0;
#endif
    if (!started || ELAPSED(t0, (grp_busy ? BUSY_PERIOD_US : PERIOD_MIN_US) + jitter)) {
        /* 폰의 광고 주기와 계속 어긋나지 않게 주기를 매번 바꿈 */
        started = 1;
        t0 = NOW();
        jitter = (t0 % 64U) * 1000U;
    }
    return ELAPSED(t0, WINDOW_US) ? group_channel : BLE_RF_CH37;
}

/* ── 상태 광고 ─────────────────────────────────────────────────────────── */
static uint8_t hex_char(uint8_t v) { return (uint8_t)(v < 10U ? '0' + v : 'A' + v - 10U); }

static void status_send(void)
{
    static uint8_t p[MAX_RF_LENGTH];            /* 송신이 끝날 때까지 남아 있어야 함 */
    const uint8_t *mac = group_lamp_addr();
    uint32_t hits = rx_hits, lux = dev_ls_mv(), n = 0;

    p[n++] = ADV_HDR;
    p[n++] = 0;                                 /* 길이는 아래에서 */
    memcpy(&p[n], mac, 6);
    p[n + 5U] |= 0xC0U;                         /* 임의 고정 주소 형식 */
    n += 6U;

    p[n++] = 11;  p[n++] = 0x09;                /* 이름 "10N20-xxxx" */
    memcpy(&p[n], "10N20-", 6);  n += 6U;
    p[n++] = hex_char(mac[1] >> 4);  p[n++] = hex_char(mac[1] & 0x0FU);
    p[n++] = hex_char(mac[0] >> 4);  p[n++] = hex_char(mac[0] & 0x0FU);

    p[n++] = 18;  p[n++] = 0xFF;                /* Manufacturer data */
    p[n++] = 0xFF; p[n++] = 0xFF;
    p[n++] = LAMP_MAGIC;
    p[n++] = cfg.group;
    p[n++] = (uint8_t)(lux >> 8);  p[n++] = (uint8_t)lux;
    p[n++] = rx_tag;
    p[n++] = (uint8_t)(hits >> 8); p[n++] = (uint8_t)hits;
    while (n < MAX_RF_LENGTH) p[n++] = 0;       /* 전체 39 B : SDK 예제, 그룹 프레임과 같은 길이 */

    p[1] = (uint8_t)(n - 2U);
    rf_private_2g4_tx_data(p, (uint16_t)n, BLE_RF_CH37);
    rf_private_2g4_tx_data(p, (uint16_t)n, BLE_RF_CH38);
    rf_private_2g4_tx_data(p, (uint16_t)n, BLE_RF_CH39);
#if (DIAG_LOG)
    {
        static uint32_t sent;
        /* 송신 간격과 관계없이 약 10 s 마다 한 번 출력 */
        if (sent++ % (10000U / (BLE_POC_STATUS_MS ? BLE_POC_STATUS_MS : 10000U)) == 0U)
            log_printf("[%d] BLE adv tx n:%d addr:%x %x %x %x %x %x\n", NOW() / 1000U, sent,
                       p[7], p[6], p[5], p[4], p[3], p[2]);
    }
#endif
}

/* ── 수신율 : 3 s 구간마다 한 번이라도 받았는지 ───────────────────────── */
static void stat_task(void)
{
#if (DIAG_LOG)
    static uint8_t  running, last_tag;
    static uint32_t slot_t, slot_hits0, round_hits0;
    static uint32_t slots, ok;
    static uint32_t busy_slots, busy_ok;            /* 그중 그룹이 바빴던 구간 */
    uint32_t got, was_busy;
    uint32_t hits = rx_hits;
    static uint32_t any_t;

    if (ELAPSED(any_t, 10000000U)) {
        any_t = NOW();
        log_printf("[%d] BLE adv37 any:%d sdk:%d phone:%d\n", NOW() / 1000U, rx_any, rx_sdk, hits);
    }

    if (!running) {                             /* 첫 수신부터 시작 */
        if (hits == 0U) return;
        running = 1;
        slot_t = NOW();
        slot_hits0 = round_hits0 = hits;
        last_tag = rx_tag;
        log_printf("[%d] BLE first rx tag:%x rssi:%d\n", NOW() / 1000U, last_tag, rx_rssi);
        return;
    }
    if (rx_tag != last_tag) {
        last_tag = rx_tag;
        log_printf("[%d] BLE tag:%x rssi:%d\n", NOW() / 1000U, last_tag, rx_rssi);
    }
    if (!ELAPSED(slot_t, SLOT_US)) return;

    slot_t += SLOT_US;
    slots++;
    got = (hits != slot_hits0);
    was_busy = slot_busy;
    slot_busy = grp_busy;
    if (got) ok++;
    else log_printf("[%d] BLE slot %d MISS busy:%d\n", NOW() / 1000U, slots, was_busy);
    if (was_busy) {
        busy_slots++;
        busy_ok += got;
    }
    slot_hits0 = hits;

    if (slots % 10U == 0U)
        log_printf("[%d] BLE slot %d ok:%d pkt:%d rssi:%d\n",
                   NOW() / 1000U, slots, ok, hits - round_hits0, rx_rssi);
    if (slots >= SLOTS_PER_RESULT) {
        log_printf("[%d] BLE RESULT %d/%d\n", NOW() / 1000U, ok, slots);
        log_printf("[%d] BLE RESULT busy %d/%d quiet %d/%d\n", NOW() / 1000U,
                   busy_ok, busy_slots, ok - busy_ok, slots - busy_slots);
        slots = ok = busy_slots = busy_ok = 0;
        round_hits0 = hits;
    }
#endif
}

void ble_poc_task(void)
{
#if (BLE_POC_STATUS_MS > 0)
    /* 상태 광고는 폰 패킷을 받은 뒤 BLE_POC_STATUS_HOLD_S 동안만 보냄.
     * 계속 보내면 실기에서 FILT 잡음이 커졌음 */
    static uint32_t status_t, req_t, req_hits;
    static uint8_t  req;
    uint32_t hits = rx_hits;

    if (hits != req_hits) {
        req_hits = hits;
        req_t = NOW();
        if (!req) {
            req = 1;
            status_t = NOW() - (uint32_t)BLE_POC_STATUS_MS * 1000U;     /* 바로 한 번 */
#if (DIAG_LOG)
            log_printf("[%d] BLE status tx on\n", NOW() / 1000U);
#endif
        }
    }
#if (BLE_POC_STATUS_HOLD_S == 0)
    req = 1;                                    /* 진단용 : 항상 보냄 */
    (void)req_t;
#else
    if (req && ELAPSED(req_t, (uint32_t)BLE_POC_STATUS_HOLD_S * 1000000U)) {
        req = 0;
#if (DIAG_LOG)
        log_printf("[%d] BLE status tx off\n", NOW() / 1000U);
#endif
    }
#endif
    if (req && ELAPSED(status_t, (uint32_t)BLE_POC_STATUS_MS * 1000U)) {
        status_t = NOW();
        status_send();
    }
#else
    (void)status_send;
#endif
    stat_task();
    auth_test_task();           /* 측정 전용 : 인증이 실제로 불릴 깊이에서 */
}

#else   /* BLE_POC == 0 : V1.4 와 같이 그룹 채널만 */

void     ble_poc_rx(const uint8_t *d)                  { (void)d; }
uint16_t ble_poc_rx_channel(uint16_t group_channel)    { return group_channel; }
void     ble_poc_task(void)                            { }
void     ble_poc_group_busy(void)                      { }

#endif
