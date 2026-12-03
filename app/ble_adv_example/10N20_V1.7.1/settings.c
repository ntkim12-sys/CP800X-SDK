/*************************************************************************************************
 * @file       settings.c
 * @brief      설정 저장 / 불러오기
 ************************************************************************************************/
#include "settings.h"
#include "driver_flash.h"

#define SETTINGS_ADDR   (FLASH_BASE_ADDR + FLASH_TOTAL_SIZE - FLASH_TAIL_RS)    /* 0x1003C000 */
#define SETTINGS_MAGIC  0xA5A5A5A5U

#define EXT_ADDR        (SETTINGS_ADDR + 4U + sizeof(settings_t))                /* +24 */

settings_t cfg;
uint16_t   cfg_chase_ms = CHASE_STEP_MS;
static settings_t saved;        /* 플래시에 들어 있는 내용 */
static uint16_t   saved_chase;
static uint8_t    saved_valid;

static uint8_t chase_ms_ok(uint32_t ms)
{
    return ms == CHASE_STEP_MS || ms == CHASE_STEP_KEY_0B_LONG || ms == CHASE_STEP_KEY_0F_LONG;
}

static void settings_default(void)
{
    cfg.mode        = MODE_SENSOR;
    cfg.flags       = FL_MARK | (FADE_DEFAULT_ON ? FL_FADE : 0U);
    cfg.on_pct      = ON_FIRST_BOOT_PCT;
    cfg.standby_pct = FACTORY_STANDBY_PCT;
    cfg.sens        = SENS_FACTORY;
    cfg.hold_ms     = FACTORY_HOLD_S * 1000U;
    cfg.standby_ms  = (STANDBY_TIME_S < 0) ? STANDBY_FOREVER : (uint32_t)STANDBY_TIME_S * 1000U;
    cfg.lux_mv      = LUX_FIRST_BOOT;
    cfg.group       = GROUP_NONE;
    cfg.manual_pct  = 100;
}

/* 이전 펌웨어가 저장한 값을 V1.4 형식으로 */
static void settings_fix(void)
{
    if (!(cfg.flags & FL_MARK))         /* V1.2 원본 */
        cfg.flags = FL_MARK | (FADE_DEFAULT_ON ? FL_FADE : 0U);
    if (cfg.on_pct & 0x80U)             /* patched 의 ±5 % 저장 형식 (bit7 = 절대 %) */
        cfg.on_pct &= 0x7FU;
    if (cfg.on_pct > 100U || cfg.on_pct == 0U) cfg.on_pct = ON_FIRST_BOOT_PCT;
    if (cfg.standby_pct > 100U) cfg.standby_pct = FACTORY_STANDBY_PCT;
    if (cfg.manual_pct > 100U)  cfg.manual_pct = 100U;
    if (cfg.mode > MODE_OFF)    cfg.mode = MODE_SENSOR;
    if (cfg.sens == 0U || cfg.sens > 1000000U) cfg.sens = SENS_FACTORY;
    if (cfg.hold_ms < 1000U || cfg.hold_ms > 3600000U) cfg.hold_ms = FACTORY_HOLD_S * 1000U;
}

void settings_init(void)
{
    uint32_t magic = 0;
    flash_read(SETTINGS_ADDR, (uint8_t *)&magic, sizeof(magic));
    if (magic == SETTINGS_MAGIC) {
        uint32_t ext = 0xFFFFFFFFU;
        flash_read(SETTINGS_ADDR + sizeof(magic), (uint8_t *)&cfg, sizeof(cfg));
        flash_read(EXT_ADDR, (uint8_t *)&ext, sizeof(ext));
        cfg_chase_ms = chase_ms_ok(ext & 0xFFFFU) ? (uint16_t)ext : CHASE_STEP_MS;
        saved = cfg;
        saved_chase = (uint16_t)ext;    /* 0xFFFF(이전 펌웨어)면 다음 저장 때 같이 씀 */
        saved_valid = 1;
        settings_fix();
    } else {
        settings_default();
        saved_valid = 0;
        settings_save();
    }
}

void settings_save(void)
{
    uint32_t magic = SETTINGS_MAGIC;
    uint32_t ext;
    if (!chase_ms_ok(cfg_chase_ms)) cfg_chase_ms = CHASE_STEP_MS;
    /* 같은 내용이면 쓰지 않음 (섹터를 지우는 동안에는 인터럽트가 밀림) */
    if (saved_valid && memcmp(&saved, &cfg, sizeof(cfg)) == 0 && saved_chase == cfg_chase_ms) return;
    saved = cfg;
    saved_chase = cfg_chase_ms;
    saved_valid = 1;
    ext = 0xFFFF0000U | cfg_chase_ms;
    flash_sector_erase(SETTINGS_ADDR);
    flash_write(SETTINGS_ADDR, (uint8_t *)&magic, sizeof(magic));
    flash_write(SETTINGS_ADDR + sizeof(magic), (uint8_t *)&saved, sizeof(saved));
    flash_write(EXT_ADDR, (uint8_t *)&ext, sizeof(ext));
}
