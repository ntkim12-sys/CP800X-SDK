/*************************************************************************************************
 * @file       dev_at10.c
 * @brief      AT10LP1T1RDB 레지스터 설정
 *
 *  기본 순서와 값 : V1.2 원본.  뒤에 덧붙인 감지 출력/임계 설정 : patched.
 *  덧붙인 설정은 쓰기 → 읽기 비교를 최대 5 번 한다.
 ************************************************************************************************/
#include "dev_at10.h"
#include "dev_iic.h"
#include "dev_wdt.h"
#include "driver_gpadc.h"         /* DELAY_MS */

#define VCO_START   71
#define VCO_END     151

static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }

static uint8_t wr_verify(uint8_t reg, uint8_t val)
{
    for (uint32_t n = 0; n < 5; n++) {
        uint8_t rd = 0;
        wr(reg, val);
        if (dev_sim_i2c_read_reg(reg, &rd) && rd == val) return 1;
    }
    return 0;
}

void at10_soft_reset(void)
{
    wr(0x00, 0x00);
    wr(0x00, 0x01);
}

#if (DETECT_SOURCE != SRC_FILT)
/* 저장된 감도 값(단계의 FILT 값) → 그 단계의 AT10 임계 레지스터. 표에 없는 값은 L3 */
uint32_t at10_threshold_reg(uint32_t sens)
{
    static const uint32_t filt[6] = { SENS_L1, SENS_L2, SENS_L3, SENS_L4, SENS_L5, SENS_L6 };
    static const uint32_t x100[6] = USER_SENS_TABLE;
    uint32_t lv = 2, reg;
    for (uint32_t i = 0; i < 6U; i++)
        if (filt[i] == sens) { lv = i; break; }
    reg = (x100[lv] + 50U) / 100U;
    if (reg < 1U) reg = 1U;
    return reg > 1023U ? 1023U : reg;
}
#else
uint32_t at10_threshold_reg(uint32_t sens) { (void)sens; return 0; }
#endif

uint32_t at10_set_threshold(uint32_t sens)
{
    uint32_t fail = 0;
#if (DETECT_SOURCE != SRC_FILT)
    uint32_t thr = at10_threshold_reg(sens);
    if (!wr_verify(0x6E, 0xA0 | 0x40))      fail |= 0x01;   /* 원본 0xA0 + bit6 (임계 레지스터 사용) */
    if (!wr_verify(0x0F, (uint8_t)thr))     fail |= 0x02;
    if (!wr_verify(0x10, (uint8_t)(thr >> 8))) fail |= 0x04;
#else
    (void)sens;
#endif
    return fail;
}

static void output_config(uint32_t sens)
{
#if (DETECT_SOURCE != SRC_FILT)
    static const uint8_t k[][2] = {
        { 0x3C, AT10_SELFCHK_MS & 0xFF }, { 0x3D, (AT10_SELFCHK_MS >> 8) & 0xFF },         /* 자체검사 시간 */
        { 0x46, AT10_OUT_HOLD_MS & 0xFF }, { 0x47, (AT10_OUT_HOLD_MS >> 8) & 0xFF },       /* 출력 유지시간 */
        { 0x48, (AT10_OUT_HOLD_MS >> 16) & 0xFF }, { 0x49, (AT10_OUT_HOLD_MS >> 24) & 0xFF },
        { 0x45, 0x01 },                                                                    /* 유지시간 레지스터 사용 */
        { 0x52, AT10_PROT_MS & 0xFF }, { 0x53, (AT10_PROT_MS >> 8) & 0xFF },               /* 보호시간 */
    };
    uint32_t fail = 0;
    for (uint32_t i = 0; i < sizeof(k) / sizeof(k[0]); i++) {
        dev_wdt_feed();
        if (!wr_verify(k[i][0], k[i][1])) fail++;
    }
#if (AT10_GAIN != 3)
    if (!wr_verify(0x60, (AT10_GAIN << 4) | 0x03)) fail++;
#endif
    if (at10_set_threshold(sens)) fail++;
    if (fail) log_printf("AT10 init fail:%d\n", fail);
#else
    (void)sens;
#endif
}

void at10_chip_init(uint16_t seed, uint32_t sens)
{
    uint32_t f;

    at10_soft_reset();
    wr(0x37, 0x3F);             /* TX 출력 */
    wr(0x55, 0x14);             /* RF */
    wr(0x61, 0x65);             /* TIA 출력 */
    wr(0x68, 0x55);             /* 아날로그 */
    wr(0x60, 0x33);             /* 1 단 이득 */
    wr(0x69, 0xBD);             /* 2 단 이득 */
    wr(0x6C, 0xD3);             /* 모드 */
    wr(0x6D, 0xFF);             /* 동작 시간 */
    wr(0x6E, 0xA0);             /* burst */
    wr(0x67, 0x2A);             /* VCO 레지스터 제어 */
    wr(0x63, 0x08);
    wr(0x64, 0x47);
    wr(0x62, 0x98);
    DELAY_MS(10);

    wr(0x08, 0x03);
    wr(0x09, 0x1D);
    at10_soft_reset();
    DELAY_MS(100);

    /* 기기마다 다른 중심 주파수 */
    f = seed;
    if (f < VCO_START) f = (f * 3) & 0xFF;
    f = f % (VCO_END - VCO_START + 1) + VCO_START;
    wr(0x67, 0x28);
    wr(0x63, (uint8_t)(((f >> 3) & 0x07) | ((f << 3) & 0x38) | 0x40));
    wr(0x64, (uint8_t)((f >> 6) | 0x9C));
    wr(0x08, 0x00);
    wr(0x09, 0x04);

    output_config(sens);
    at10_soft_reset();
}
