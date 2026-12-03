/*************************************************************************************************
 * @file       main.c
 * @author     BLE Group
 * @brief 
 * @version    1.0.8
 * @date       2025.11.04
 * 
 * @copyright Copyright (c) 2024, CHIP PUMP Microelectronics.
                 All rights reserved.
 * 
 ************************************************************************************************/
#include "include.h"
#include "hal_clock.h"
#include "api_rf_2g4.h"
#include "log_dbg.h"
#include "driver_timer.h"
#include "string.h"
#include "app_remoter.h"
#include "key_process.h"
#include "rmt_key_config.h"
#include "app_viot_handler.h"
#include "api_sleep_wakeup.h"
#include "driver_gpio.h"
#include "driver_keyscan.h"

/* 全局变量 */
uint64_t watch_dog_T = 0;
uint64_t key_scan_timer = 0;
uint64_t sleep_check_timer = 0;

uint8_t adv_rx_data_buf[MAX_RF_LENGTH];

extern volatile str_key_info key_info;
extern volatile uint16_t no_keypress_50ms_cnt;
extern const str_key_fun keys_func_table[];
extern const uint8_t KEYS_FUNCTION_NUM;
extern int ty_beacon_download();
extern void app_remoter_key_scan(void);  // 按键扫描函数
extern volatile uint8_t key_activity_flag;  // 按键活动标志


/**
 * @brief 睡眠唤醒回调函数
 * @param wkup_type 唤醒类型：0 = timeout超时唤醒, 1 = GPIO按键唤醒
 * @return 0 = 继续睡眠, 1 = 完全唤醒
 * @note 该函数在RAM中执行，用于处理唤醒后的逻辑判断
 *       不要在此函数中调用 enter_sleep_mode()
 */
 //改函数在休眠场景下必须存在，请勿删除！
__RAM_CODE_SECTION uint8_t sleep_wakeup_handler(uint32_t wkup_type)
{
	if(wkup_type == 1) {
		// GPIO按键唤醒 - 完全唤醒系统
		return 1;
	}
	
	
	return 1;
}

/**
 * 函数的作用说明：
 *    遥控器主入口函数，负责系统初始化和主循环
 *    主要功能：按键扫描、按键处理、指示灯控制、涂鸦广播发送
 */
int main(void)
{
	REG_WRT(0x40080124, 0x13);
#if(BOOT_OTP)
	gpio_set_func(10,0x20);
#endif
	
#if(LOG_ENABLE)
	log_dbg_init();
	log_printf("初始化完成");
#endif

	// ========== 初始化2.4G射频模块 ==========
	rf_2g4_init();
	rf_2g4_set_tx_power(8);  // 设置发射功率 8dBm
	
	// 设置频偏0x3D,正偏12K
	uint32_t reg_val = *(volatile uint32_t*)(0x40080110);
	reg_val &=~(0x3F<<18);
	reg_val |= 0x3D<<18;
	*(volatile uint32_t*)(0x40080110) = reg_val;
	
	// ========== 初始化遥控器GPIO和按键 ==========
	app_remoter_gpio_init();
	key_process_init();
	// VIOT协议初始化已在key_process_init()中调用ble_packet_init()完成
	log_printf("Remoter initialized (VIOT mode)\n");
	
	
	// ========== 初始化BLE广播发送参数 ==========
	ble_adv_timer_init();  
	
	/* ==================== 主循环 ==================== */
	while(1)
	{
		
		hal_clock_time_run();

		// ========== 看门狗喂狗（100ms） ==========
		if(hal_clock_time_exceed(watch_dog_T, 100*1000)) {
			watch_dog_T = hal_clock_get_system_tick();
			WDT_FEED();
		}
		
		/* ========== 按键扫描（5ms周期）========== */
		if(hal_clock_time_exceed(key_scan_timer, 5*1000)) {
			key_scan_timer = hal_clock_get_system_tick();
			app_remoter_key_scan();  // 主循环中扫描按键
		}
		
		/* ========== BLE数据包发送处理 ========== */
		ble_adv_process();  
		
		/* ========== 按键处理 ========== */
		// 按键扫描在主循环中完成，此处响应按键事件
		if(key_info.handle_flag) {

			key_process(key_info.curr_key, 
			           key_info.pressed_time, 
			           key_info.handle_flag);
			key_info.handle_flag = 0x0;
		}
		
		#if 1
		/* ========== 休眠检查（50ms周期）========== */
		if(hal_clock_time_exceed(sleep_check_timer, 50*1000)) {
			sleep_check_timer = hal_clock_get_system_tick();

			// 检查按键活动标志
			if(key_activity_flag == 0) {
				// 无按键活动，计数增加
				no_keypress_50ms_cnt++;
				if(no_keypress_50ms_cnt >= 100) {  // 5秒无操作
					log_printf("Ready to sleep (no action for 5s)\n");
					no_keypress_50ms_cnt = 0;
					
					app_remoter_gpio_wakeup();

					log_printf("Enter sleep mode\n");
					
					// ========== 4. 进入睡眠 ==========
					enter_sleep_mode();
					
					// ========== 5. 唤醒后初始化 ==========
					log_printf("\n=== Wakeup from sleep ===\n");
					log_printf("Wakeup IO: 0x%x\n", AON_CTRL->WAKEUP_RECORD);
					
					// 唤醒后必须重新初始化外设和状态
					app_remoter_gpio_init();
					
					// 5.2 重新初始化BLE广播发送
					ble_adv_timer_init();
					
					// 5.3 重置时钟计数器
					watch_dog_T = hal_clock_get_system_tick();
					key_scan_timer = hal_clock_get_system_tick();
					sleep_check_timer = hal_clock_get_system_tick();
					
					key_activity_flag = 0;
					log_printf("=== System resumed ===\n\n");
				}
			} else {
				// 有按键活动，重置计数和标志
				no_keypress_50ms_cnt = 0;
				key_activity_flag = 0;
			}
		}
		#endif
		
		/* ========== 指示灯闪烁处理 ========== */
		//app_remoter_led_blink();
	}
	
	return 0;
}

