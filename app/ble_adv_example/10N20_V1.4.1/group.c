/*************************************************************************************************
 * @file       group.c
 * @brief      2.4G 그룹 통신
 *
 *  ★ 라이브러리(librf2g4.a)는 프레임 하나를 받으면 수신이 꺼진다.
 *    group_task() 가 메인 루프에서 매번 rf_private2g4_rx_start() 를 불러야 그룹 명령을 받는다.
 *
 *  중계 규칙 (V1.2 원본과 같음) : 처음 본 (종류, ID) 프레임은 그룹과 상관없이 다시 보내고
 *  (리모컨 21 번, 감지/동기화 16 번, 10~49 ms 간격), 그룹이 같으면 적용한다.
 ************************************************************************************************/
#include "group.h"
#include "settings.h"
#include "remote.h"
#include "chase.h"
#include "lamp.h"
#include "dev_ls.h"
#include "api_rf_2g4.h"

#define RF_CHANNEL          (2420 - 2364)
#define RF_TX_DBM           10
#define MAC_ADDR            ((const uint8_t *)0x1003f000)

#define HISTORY_NUM         48
#define HISTORY_TTL_US      3000000U

#define IR_RESEND_N         21
#define MOTION_RESEND_N     16
#define SYNC_PERIOD_US      10000000U
#define SYNC_FAST_US        20000U
#define SYNC_COUNT          60          /* 6 묶음 × 10 번 */

static rf_2g4_param_t rf_cfg = {
    .channel      = RF_CHANNEL,
    .phy_mode     = RF_RATE_1M,
    .preamble_len = 1,
    .access_code  = { 0xD6, 0xBE, 0x89, 0x8E },
    .access_len   = 4,
    .white_en     = 1,
    .white_init   = 0x53,
    .crc_en       = 1,
    .crc_len      = 3,
    .crc_init     = 0x555555,
    .crc_poly     = 0x100065b,
    .rx_timeout   = 20 * 1000,
    .fifo_len     = MAX_RF_LENGTH,
};

/* 송신 버퍼 : 서로 덮어쓰지 않게 종류별로 따로 */
static uint8_t tx_ir[MAX_RF_LENGTH];
static uint8_t tx_motion[MAX_RF_LENGTH];
static uint8_t tx_sync[MAX_RF_LENGTH];

typedef struct {
    uint8_t  active, count, total;
    uint8_t  gap_ms;
    uint32_t t0;
} resend_t;
static resend_t rs_ir = { .total = IR_RESEND_N }, rs_motion = { .total = MOTION_RESEND_N };

static struct {
    uint8_t  active, count;
    uint32_t t0, fast_t0;
} sync_tx;

/* ── 수신 큐 (RF 인터럽트 → 메인 루프) ─────────────────────────────────── */
#define RXQ_NUM     12
typedef struct {
    uint8_t  group, id, type, press;
    uint32_t data;
} rx_msg_t;
static rx_msg_t         rxq[RXQ_NUM];
static volatile uint8_t rxq_wr, rxq_rd;

#if (RF_WATCHDOG)
static volatile uint32_t rf_rx_frames;          /* 받은 프레임 수 (반복 포함) */
static uint32_t rf_alive_t;                     /* 마지막으로 받았거나 보낸 시각 */
static uint8_t  tx_kick[MAX_RF_LENGTH];         /* 복구용 프레임 : 그룹 없음 → 받는 램프는 무시 */
#endif

__RAM_CODE_SECTION void rf_2g4_rx_handler(uint8_t *d, uint8_t len)
{
    uint8_t nx = (uint8_t)((rxq_wr + 1U) % RXQ_NUM);
    (void)len;
#if (RF_WATCHDOG)
    rf_rx_frames++;
#endif
    if (nx == rxq_rd) return;                       /* 꽉 참 */
    rxq[rxq_wr].group = d[15];
    rxq[rxq_wr].id    = d[16];
    rxq[rxq_wr].type  = d[17];
    rxq[rxq_wr].data  = ((uint32_t)d[18] << 24) | ((uint32_t)d[19] << 16) |
                        ((uint32_t)d[20] << 8)  |  (uint32_t)d[21];
    rxq[rxq_wr].press = d[22];
    rxq_wr = nx;
}

/* ── 중복 제거 : (종류, ID) 를 3 초 동안 기억 ──────────────────────────── */
static struct { uint32_t t; uint8_t id, bit; } hist[HISTORY_NUM];
static uint8_t hist_head, hist_cnt;
static uint8_t id_map[256];

#define TYPE_BIT(t)     ((uint8_t)(1u << ((t) & 0x07)))

static void hist_pop(void)
{
    if (!hist_cnt) return;
    id_map[hist[hist_head].id] &= (uint8_t)~hist[hist_head].bit;
    hist_head = (uint8_t)((hist_head + 1U) % HISTORY_NUM);
    hist_cnt--;
}

static void hist_add(uint8_t type, uint8_t id)
{
    uint8_t i;
    if (hist_cnt >= HISTORY_NUM) hist_pop();
    i = (uint8_t)((hist_head + hist_cnt) % HISTORY_NUM);
    hist[i].t = NOW();
    hist[i].id = id;
    hist[i].bit = TYPE_BIT(type);
    hist_cnt++;
    id_map[id] |= TYPE_BIT(type);
}

static uint8_t hist_has(uint8_t type, uint8_t id) { return (id_map[id] & TYPE_BIT(type)) != 0; }

static uint8_t new_id(uint8_t type)
{
    uint8_t id = 0;
    for (uint32_t i = 1; i < 255; i++)
        if (id_map[i] == 0) { id = (uint8_t)i; break; }
    hist_add(type, id);
    return id;
}

static void hist_expire(void)
{
    while (hist_cnt && ELAPSED(hist[hist_head].t, HISTORY_TTL_US)) hist_pop();
}

/* ── 송신 ──────────────────────────────────────────────────────────────── */
static void frame_fill(uint8_t *p, uint8_t group, uint8_t id, uint8_t type, uint32_t data, uint8_t press)
{
    p[15] = group;
    p[16] = id;
    p[17] = type;
    p[18] = (uint8_t)(data >> 24);
    p[19] = (uint8_t)(data >> 16);
    p[20] = (uint8_t)(data >> 8);
    p[21] = (uint8_t)data;
    p[22] = press;
}

#if (DIAG_LOG)
static uint32_t diag_tx_t;
static uint32_t diag_tx_n;

uint32_t group_diag_ms_since_tx(void) { return diag_tx_n ? (uint32_t)(NOW() - diag_tx_t) / 1000U : 999999U; }
#endif

static void frame_send(uint8_t *p)
{
#if (DIAG_LOG)
    diag_tx_t = NOW();
    diag_tx_n++;
#endif
#if (RF_WATCHDOG)
    rf_alive_t = NOW();
#endif
    rf_private_2g4_tx_data(p, MAX_RF_LENGTH, rf_cfg.channel);
}

static uint8_t resend_gap(uint32_t spread) { return (uint8_t)(NOW() % spread + 10U); }

static void resend_start(resend_t *r, uint32_t spread)
{
    r->active = 1;
    r->count = 0;
    r->t0 = NOW();
    r->gap_ms = resend_gap(spread);
}

static void resend_task(resend_t *r, uint8_t *buf, uint32_t spread)
{
    if (!r->active || !ELAPSED(r->t0, MS2US(r->gap_ms))) return;
    if (r->count < r->total) {
        r->count++;
        frame_send(buf);
        r->t0 = NOW();
        r->gap_ms = resend_gap(spread);
    } else {
        r->active = 0;
    }
}

uint8_t group_my_id(void)
{
    const uint8_t *m = MAC_ADDR;
    uint8_t id = (uint8_t)(m[0] ^ m[1] ^ m[2] ^ m[3]);
    return id ? id : 1U;
}

void group_send_motion(uint32_t payload)
{
    frame_fill(tx_motion, cfg.group, new_id(PKT_MOTION), PKT_MOTION, payload, 0);
    frame_send(tx_motion);
    resend_start(&rs_motion, 40);
}

void group_send_command(uint32_t code, uint8_t press)
{
    if (cfg.group == GROUP_NONE) {
#if (DIAG_LOG)
        log_printf("[%d] RF: no group, key not sent\n", NOW() / 1000U);
#endif
        return;
    }
    frame_fill(tx_ir, cfg.group, new_id(PKT_IR), PKT_IR, code, press);
#if (DIAG_LOG)
    log_printf("[%d] RF TX key:%x group:%d id:%d\n", NOW() / 1000U, code, cfg.group, tx_ir[16]);
#endif
    frame_send(tx_ir);
    resend_start(&rs_ir, 20);
}

void group_send_custom(uint8_t sub, uint8_t arg, uint8_t resend)
{
    uint32_t code = ((uint32_t)CMD_CUSTOM << 24) | ((uint32_t)sub << 16) | ((uint32_t)arg << 8) | 0x45U;
    if (cfg.group == GROUP_NONE) return;
    frame_fill(tx_ir, cfg.group, new_id(PKT_IR), PKT_IR, code, group_my_id());
    frame_send(tx_ir);
    if (resend) resend_start(&rs_ir, 20);
}

/* ── 설정 동기화 ───────────────────────────────────────────────────────────
 * 데이터 : [31:28] 유지시간  [27:24] 점등 밝기  [23:20] 대기 밝기  [19:16] 감도  [15:12] 조도
 * 코드 0 = 해당 없음 (받는 쪽은 자기 값을 유지). 표는 V1.2 와 같고,
 * V1.4 에서 쓰는 값 두 개를 새 코드로 추가함 (이전 펌웨어는 모르는 코드라 무시). */
typedef struct { uint8_t code; uint32_t value; } code_t;

static const code_t k_hold_code[] = {
    { 1, HOLD_KEY_10_LONG * 1000U }, { 2, HOLD_KEY_10 * 1000U },      { 3, HOLD_KEY_11 * 1000U },
    { 4, HOLD_KEY_14 * 1000U },      { 5, HOLD_KEY_15 * 1000U },      { 6, HOLD_KEY_11_LONG * 1000U },
    { 7, HOLD_KEY_14_LONG * 1000U }, { 8, HOLD_KEY_15_LONG * 1000U }, { 9, FACTORY_HOLD_S * 1000U },
};
static const code_t k_on_code[]   = { { 1, ON_PCT_KEY_06 }, { 2, ON_PCT_KEY_02 } };
static const code_t k_stby_code[] = { { 1, STANDBY_PCT_KEY_0A }, { 2, STANDBY_PCT_KEY_0B },
                                      { 3, STANDBY_PCT_KEY_0E }, { 4, STANDBY_PCT_KEY_0F } };
static const code_t k_sens_code[] = {
    { 1, SENS_L1 }, { 2, SENS_L2 }, { 3, SENS_L3 }, { 4, SENS_L5 },
    { 5, SENS_L6 }, { 6, SENS_LEGACY }, { 8, SENS_L4 },
};
static const code_t k_lux_code[]  = { { 1, LUX_KEY_12 }, { 2, LUX_KEY_16 }, { 3, LUX_KEY_13 }, { 4, LUX_KEY_17 } };

#define COUNT(a)    (sizeof(a) / sizeof((a)[0]))

static uint32_t code_of(const code_t *t, uint32_t n, uint32_t value)
{
    for (uint32_t i = 0; i < n; i++)
        if (t[i].value == value) return t[i].code;
    return 0;
}

static uint32_t value_of(const code_t *t, uint32_t n, uint32_t code, uint32_t keep)
{
    for (uint32_t i = 0; i < n; i++)
        if (t[i].code == code) return t[i].value;
    return keep;
}

static uint32_t sync_pack(void)
{
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
           (code_of(k_sens_code, COUNT(k_sens_code), cfg.sens)        << 16) |
           (code_of(k_lux_code,  COUNT(k_lux_code),  cfg.lux_mv)      << 12);
}

static void sync_apply(uint32_t d)
{
    cfg.hold_ms     = value_of(k_hold_code, COUNT(k_hold_code), d >> 28, cfg.hold_ms);
    cfg.on_pct      = (uint8_t)value_of(k_on_code, COUNT(k_on_code), (d >> 24) & 0xFU, cfg.on_pct);
    cfg.standby_pct = (uint8_t)value_of(k_stby_code, COUNT(k_stby_code), (d >> 20) & 0xFU, cfg.standby_pct);
    cfg.sens        = value_of(k_sens_code, COUNT(k_sens_code), (d >> 16) & 0xFU, cfg.sens);
    cfg.lux_mv      = (uint16_t)value_of(k_lux_code, COUNT(k_lux_code), (d >> 12) & 0xFU, cfg.lux_mv);
    settings_save();                                /* 바뀐 것이 있을 때 한 번만 */
}

void group_sync_start(void)
{
    sync_tx.active = 1;
    sync_tx.count = 0;
    sync_tx.t0 = sync_tx.fast_t0 = NOW();
}

void group_sync_stop(void)
{
    sync_tx.active = 0;
}

static void sync_task(void)
{
    if (!sync_tx.active) return;
    if (cfg.group == GROUP_NONE) { sync_tx.active = 0; return; }
    if (ELAPSED(sync_tx.t0, SYNC_PERIOD_US)) {      /* 새 묶음 : 지금 설정을 새 ID 로 */
        frame_fill(tx_sync, cfg.group, new_id(PKT_SYNC), PKT_SYNC, sync_pack(), 0);
        frame_send(tx_sync);
        sync_tx.t0 = NOW();
        if (++sync_tx.count >= SYNC_COUNT) {
            sync_tx.count = 0;
            sync_tx.active = 0;
        }
    }
    if (sync_tx.count % 10U && ELAPSED(sync_tx.fast_t0, SYNC_FAST_US)) {    /* 묶음 안 반복 */
        sync_tx.count++;
        sync_tx.fast_t0 = NOW();
        frame_send(tx_sync);
    }
}

/* ── 수신 멈춤 복구 ───────────────────────────────────────────────────────
 * librf2g4.a 는 "수신 중" 표시가 서 있으면 rf_private2g4_rx_start() 가 아무것도 하지 않는다.
 * 이 표시는 수신 종료 인터럽트와 송신에서만 지워진다(역어셈블로 확인). 종료 인터럽트를 한 번
 * 놓치면 이 램프가 직접 송신할 때까지 그룹 명령을 받지 못한다.
 * 복구는 짧은 송신 한 번 : 송신이 표시를 지우고, 다음 rx_start 가 수신을 다시 켠다.
 *   idle  : rx_start 뒤에도 무선 하드웨어가 RF_WD_IDLE_MS 동안 계속 쉬는 상태
 *   quiet : RF_WD_QUIET_MS 동안 받은 것도 보낸 것도 없음 (idle 판정이 안 맞을 때를 위한 대비) */
#if (RF_WATCHDOG)
static uint32_t wd_idle_n, wd_quiet_n;

static void rf_kick(void)
{
    rf_private_2g4_tx_data(tx_kick, MAX_RF_LENGTH, rf_cfg.channel);
    rf_alive_t = NOW();
}

static void rf_watchdog(void)
{
    static uint32_t sample_t, idle_t, kick_t, frames;

    if (frames != rf_rx_frames) {
        frames = rf_rx_frames;
        rf_alive_t = NOW();
    }
    /* 하드웨어가 동작 중이거나, 확인 간격이 벌어졌으면(플래시 저장 등) 쉬는 시간을 다시 잼 */
    if (!rf_2g4_txrx_is_idle() || ELAPSED(sample_t, 20000U))
        idle_t = NOW();
    sample_t = NOW();

    if (ELAPSED(idle_t, MS2US(RF_WD_IDLE_MS)) && ELAPSED(kick_t, MS2US(RF_WD_MIN_MS))) {
        kick_t = idle_t = NOW();
        wd_idle_n++;
#if (DIAG_LOG)
        if (wd_idle_n <= 20U || wd_idle_n % 50U == 0U)
            log_printf("[%d] RF KICK idle n:%d rx:%d\n", NOW() / 1000U, wd_idle_n, frames);
#endif
        rf_kick();
    } else if (ELAPSED(rf_alive_t, MS2US(RF_WD_QUIET_MS))) {
        wd_quiet_n++;
        rf_kick();
    }
#if (DIAG_LOG)
    {
        static uint32_t sum_t;
        if (ELAPSED(sum_t, 60000000U)) {
            sum_t = NOW();
            log_printf("[%d] RFWD idle:%d quiet:%d rx:%d\n", NOW() / 1000U, wd_idle_n, wd_quiet_n, frames);
        }
    }
#endif
}
#endif

/* ── 수신 처리 ─────────────────────────────────────────────────────────── */
static void rx_handle(const rx_msg_t *m)
{
    if (m->group == GROUP_NONE || hist_has(m->type, m->id)) return;
    hist_add(m->type, m->id);
#if (DIAG_LOG)
    /* type 1 = 리모컨, 2 = 감지, 5 = 설정 동기화. 같은 프레임의 반복은 출력하지 않음 */
    log_printf("[%d] RF RX type:%d group:%d id:%d (my group:%d) data:%x",
               NOW() / 1000U, m->type, m->group, m->id, cfg.group, m->data);
    /* allow 0 = 지금은 그룹 점등을 받지 않는 상태. lux < th 이면 조도 때문 (th 0 = 조도 무시) */
    log_printf(" allow:%d lux:%d th:%d\n", lamp_motion_allowed(), dev_ls_mv(), cfg.lux_mv);
#endif

    if (m->type == PKT_IR) {
        frame_fill(tx_ir, m->group, m->id, m->type, m->data, m->press);
        frame_send(tx_ir);
        resend_start(&rs_ir, 20);
        if (cfg.group == m->group)
            remote_from_group(m->data, m->press);
        return;
    }

    frame_fill(tx_motion, m->group, m->id, m->type, m->data, 0);
    frame_send(tx_motion);
    if (m->type == 0) return;
    resend_start(&rs_motion, 40);
    if (cfg.group != m->group) return;

    if (m->type == PKT_MOTION)
        chase_motion_from_group(m->data);
    else if (m->type == PKT_SYNC && !sync_tx.active)    /* 내가 동기화 중이면 이전 값에 덮이지 않게 무시 */
        sync_apply(m->data);
}

void group_init(void)
{
    static const uint8_t head[] = { 0x00, 0x00, 0x42, 0x25 };
    static const uint8_t tail[] = { 0x02, 0x01, 0x06, 0x1B, 0x03, 0x00, 0x01 };
#if (RF_WATCHDOG)
    uint8_t *bufs[] = { tx_ir, tx_motion, tx_sync, tx_kick };
#else
    uint8_t *bufs[] = { tx_ir, tx_motion, tx_sync };
#endif

    for (uint32_t i = 0; i < COUNT(bufs); i++) {
        memcpy(bufs[i], head, sizeof(head));
        memcpy(bufs[i] + 4, MAC_ADDR, 6);
        memcpy(bufs[i] + 10, tail, sizeof(tail));
    }
#if (RF_WATCHDOG)
    frame_fill(tx_kick, GROUP_NONE, 0, 0, 0, 0);
#endif
    rf_private_2g4_init(&rf_cfg);
    rf_2g4_set_tx_power(RF_TX_DBM);
    rf_private_2g4_rx_data(rf_2g4_rx_data_buf, MAX_RF_LENGTH, rf_cfg.channel);
}

void group_task(void)
{
    while (rxq_rd != rxq_wr) {
        rx_msg_t m = rxq[rxq_rd];
        rxq_rd = (uint8_t)((rxq_rd + 1U) % RXQ_NUM);
        rx_handle(&m);
    }
    resend_task(&rs_ir, tx_ir, 20);
    if (!rs_ir.active)                              /* 감지 재전송은 리모컨 재전송이 끝난 뒤 */
        resend_task(&rs_motion, tx_motion, 40);
    sync_task();

    rf_private2g4_rx_start(rf_cfg.channel);         /* ★ 수신 다시 켜기 */
#if (RF_WATCHDOG)
    rf_watchdog();
#endif
    hist_expire();
}
