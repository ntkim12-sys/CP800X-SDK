/*************************************************************************************************
 * @file       auth_test.c
 * @brief      측정 전용 : 인증 계산 시간과 스택 최대 사용량. 제품 펌웨어에는 넣지 않음
 *
 *  스택 : 부팅 직후 빈 RAM (__HeapLimit ~ 현재 sp) 을 표식으로 채우고, 지워진 가장 낮은 곳을 찾음.
 *  시간 : 상태 인증(입력 28 B, 블록 4 번) 을 REPEAT 번 계산해 평균.
 ************************************************************************************************/
#include "app.h"
#include "ble_auth.h"
#include "auth_test.h"

extern uint32_t __HeapLimit[], __StackLimit[], __StackTop[];

#define PAINT       0xC3A55A3CU
#define PAINT_GAP   64U             /* 지금 쓰는 sp 아래로 남겨 두는 크기 */
#define REPEAT      20U
#define PERIOD_US   10000000U

void auth_test_paint(void)
{
    uintptr_t sp;
    __asm volatile("mv %0, sp" : "=r"(sp));
    for (volatile uint32_t *p = __HeapLimit; (uintptr_t)p < sp - PAINT_GAP; p++)
        *p = PAINT;
}

static uint32_t stack_used(void)
{
    const volatile uint32_t *p = __HeapLimit;
    while (p < (const volatile uint32_t *)__StackTop && *p == PAINT) p++;
    return (uint32_t)((uintptr_t)__StackTop - (uintptr_t)p);
}

/* ble_app/protocol_vectors.py 의 첫 번째(명령)와 상태 시험 데이터 */
static const uint8_t t_key[AUTH_KEY_LEN] = { 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15 };
static const uint8_t t_cmd[24] = {
    0x10, 0x02, 0x12, 0x34, 0x01, 0x1B, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x16, 0xEE, 0x54, 0x4B, 0xCB, 0x23, 0xEB, 0x9A,
};
static const uint8_t t_adva[6] = { 0x11, 0x22, 0x33, 0x44, 0x55, 0xC6 };
static const uint8_t t_status[27] = {
    0x90, 0x02, 0x01, 0x01, 0x03, 0x00, 0x0F, 0x14, 0x64, 0x00, 0x0E, 0x29, 0x02, 0x00, 0x07, 0x01,
    0x60, 0x1B, 0x00, 0x00, 0x04, 0x72, 0x34, 0x9B, 0xD3, 0xEC, 0xAE,
};

void auth_test_task(void)
{
    static uint32_t t = 0, runs = 0;
    uint8_t  mac[32];
    uint32_t t0, dt, ok;

    if (!ELAPSED(t, (runs ? PERIOD_US : 5000000U))) return;
    t = NOW();
    runs++;

    ble_hmac(t_key, AUTH_DOMAIN_CMD, t_cmd, 16, 0, 0, mac);
    ok = (uint32_t)ble_auth_equal(mac, &t_cmd[16], 8);

    hal_clock_time_run();
    t0 = NOW();
    for (uint32_t i = 0; i < REPEAT; i++)
        ble_hmac(t_key, AUTH_DOMAIN_STATUS, t_adva, 6, t_status, 21, mac);
    hal_clock_time_run();
    dt = NOW() - t0;
    ok &= (uint32_t)ble_auth_equal(mac, &t_status[21], 6);

    log_printf("[%d] AUTH n:%d ok:%d us:%d ", NOW() / 1000U, runs, ok, dt / REPEAT);
    log_printf("stack max:%d of:%d free_total:%d\n", stack_used(),
               (uint32_t)((uintptr_t)__StackTop - (uintptr_t)__StackLimit),
               (uint32_t)((uintptr_t)__StackTop - (uintptr_t)__HeapLimit));
}
