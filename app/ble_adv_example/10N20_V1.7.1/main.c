/*************************************************************************************************
 * @file       main.c
 * @brief      10N20 V1.7.1  조도 재확인 (점등 중 조도 판정 멈춤, 30 분 연속 점등마다 1 초 소등하고 다시 판정)
 *             V1.7.0 첫 정식판 (= V1.6 + Company ID 설정 한 곳. V1.6 = V1.4 + 안드로이드 앱 연동. V1.4 = 10N20_V1.2_patched 동작을 소스로 다시 작성)
 ************************************************************************************************/
#include "app.h"
#include "settings.h"
#include "lamp.h"
#include "remote.h"
#include "group.h"
#include "chase.h"
#include "detect.h"
#include "dev_radar.h"
#include "dev_ls.h"
#include "dev_iic.h"
#include "dev_wdt.h"
#include "ir_receiver.h"
#include "driver_flash.h"
#include "ble_app.h"

static void app_init(void)
{
    group_init();
    dev_sim_i2c_init();
    dev_ls_init();
    ir_init(dev_radar_pause);
    settings_init();
    ble_init();
    lamp_init();
    hal_clock_time_run();
    lamp_boot_fade_in(1000);        /* 10 % → 점등 밝기. AT10 전원 안정 대기(1 s)를 겸함 */
    dev_radar_init();
    hal_clock_time_run();
    detect_init();
    dev_wdt_init();
    dev_wdt_feed();
    lamp_seq_start(SEQ_BOOT, 1);    /* → 30 % → 점등 → 소등 → 대기 */
}

int main(void)
{
    ble_stack_paint();
#if (LOG_ENABLE)
    log_dbg_init();
    log_printf("10N20 V1.7.1 BLE_APP:%d BUSY:%d/%d RF_WD:%d (%s %s)\n", BLE_APP,
               BLE_BUSY_PERIOD_MS, BLE_BUSY_HOLD_MS, RF_WATCHDOG, __DATE__, __TIME__);
    log_printf("SDK_VERSION:%x SDK_DATE:%x\n", SDK_VERSION, SDK_DATE);
#endif
#if (DIAG_LOG)
    log_printf("RESET record:%x\n", get_reset_flag());  /* 지난 리셋의 원인 비트 */
    clear_reset_flag(0x3ff);                            /* 지워 두어야 다음 리셋 원인만 남음 */
#endif
    flash_unlock();
    app_init();
#if (DIAG_LOG)
    log_printf("group:%d sens:%d standby:%d on:%d hold_ms:%d\n",
               cfg.group, cfg.sens, cfg.standby_pct, cfg.on_pct, cfg.hold_ms);
#endif

    uint8_t id = 0;
    dev_sim_i2c_read_reg(0x60, &id);
    log_printf("data1:%d\n", id);   /* 정상이면 51 */

    while (1) {
        hal_clock_time_run();
        remote_task();              /* 리모컨 */
        ir_log_task();
        group_task();               /* 2.4G : 수신, 중계, 재전송, 동기화, 수신 다시 켜기 */
        chase_task();               /* 순차 점등 */
        lamp_task();                /* 램프 상태, 표시, 페이드, LED */
        dev_radar_process();        /* FILT_VO 필터 / 에너지 */
        detect_task();              /* AT10 출력, 감지 판정 */
        dev_wdt_feed();
    }
}
