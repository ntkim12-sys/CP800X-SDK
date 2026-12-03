/*************************************************************************************************
 * @file app_main.c
 * @author BLE GROUP
 * @brief BLE连接示例 - 应用程序主逻辑
 * @version 1.0.1
 * @date 2025-12-30
 *************************************************************************************************/
#include "include.h"
#include "ble_app.h"

#include "api_blestack.h"
#include "api_ble_sleep_wakeup.h"
#include "ble_ota_service.h"
#include "ble_service.h"

#include "hal_clock.h"
#include "driver_sys.h"
#include "driver_gpio.h"

extern uint32_t  deft_conn;


#if(BLE_SLEEP_EN)

/**
 * @brief 定时唤醒配置 (可选功能)
 */
#if(BLE_APP_TIMED_WAKEUP)
#define  WAKEUP_BY_TIME_ENABLE       0x2              // 定时唤醒使能
#define  WAKEUP_BY_TIME_PERIOD_US    (2000*1000)      // 唤醒周期: 2000ms (单位: 微秒),注意！！必须是广播间隔或连接间隔的倍数
#define  WAKEUP_HANDLE_TIMEOUT_COUNT (10)             // 唤醒超时时间: 10ms
#else
#define  WAKEUP_BY_TIME_ENABLE   0x0
#define  WAKEUP_BY_TIME_PERIOD_US   (0)
#endif

/* 应用运行模式定义 */
#define APP_NORMAL                	(0x0)    		// 正常运行模式
#define APP_SLEEP                 	(0x1)    		// 浅睡眠模式
#define APP_DEPP_SLEEP            	(0x2)    		// 深睡眠模式
#define APP_SLEEP_MODE            	APP_SLEEP     	// 默认使用浅睡眠模式

/* IO唤醒配置 */
#define APP_WAKEUP_BY_IO_LOW_EN  	(0x4)    		// 低电平唤醒使能
#define APP_WAKEUP_BY_IO_HIGH_EN  	(0x8)    		// 高电平唤醒使能
#define APP_WAKEUP_MODE      	 	 WAKEUP_BY_TIME_ENABLE | APP_WAKEUP_BY_IO_LOW_EN | APP_WAKEUP_BY_IO_HIGH_EN

/* IO唤醒引脚掩码: GPIO6和GPIO7支持低电平唤醒 */
#define APP_WAKEUP_IO_LOW_MASK    	(1<<GPIO_PIN6)|(1<<GPIO_PIN7)
#define APP_WAKEUP_IO_HIGH_MASK   	(0x0)
#endif


#if(BLE_APP_TIMED_WAKEUP)
uint32_t t_wakeup_handle_tick = 0;                    
volatile uint32_t wakeup_handle_time_count = 0;       

/**
 * @brief 定时唤醒处理函数
 * @return 1: 定时器未超时, 0: 定时器超时
 */
uint8_t app_timed_wakeup_handle(void)
{
	/* 检查是否超过1ms */
	if (hal_clock_time_exceed(t_wakeup_handle_tick, 1000)) 
	{
		t_wakeup_handle_tick = hal_clock_get_system_tick();

		/* 超时计数递增 */
		if(wakeup_handle_time_count++ > WAKEUP_HANDLE_TIMEOUT_COUNT)
		{
			wakeup_handle_time_count = 0;
			t_wakeup_handle_tick = 0;
			return 0;   
		}
	}

	return 1;   
}
#endif

/**
 * @brief 应用程序主入口
 * @details 执行BLE初始化、进入主循环处理BLE任务和睡眠管理
 */
int app_main(void)
{
	uint32_t loop_counter = 0;       // 主循环计数
    uint32_t t_loop = 0;             // 上次打印tick

	/* 初始化BLE协议栈和应用 */
	app_ble_init();

#if(BLE_SLEEP_EN)
	/* 初始化BLE睡眠管理模块 */
	ble_sleep_init();

	/* 配置睡眠唤醒参数 */
	ble_sleep_wakeup_config(
		APP_SLEEP_MODE,               // 睡眠模式
		APP_WAKEUP_MODE,              // 唤醒模式
		WAKEUP_BY_TIME_PERIOD_US,     // 定时唤醒周期
		APP_WAKEUP_IO_LOW_MASK,       // 低电平唤醒引脚
		APP_WAKEUP_IO_HIGH_MASK       // 高电平唤醒引脚
	);
	
	/* 使能睡眠功能 */
	app_sleep_enable();
#endif

	while(1)
	{
		
		WDT_FEED();
		
		/* BLE主机工作轮询 - 处理BLE事件和数据 */
		ble_host_work_polling();
		
#if(BLE_SLEEP_EN)
		/* BLE睡眠检查 - 满足条件时进入睡眠 */
		ble_sleep_check();
#endif

		hal_clock_time_run();

#if(BLE_FOTA_EN)
		/* OTA升级时不执行应用逻辑 */
		if(!ota_svc_state_get())
#endif
		{
			/* 每秒打印一次日志 */
			if (hal_clock_time_exceed(t_loop, 1000 * 1000)) 
			{
				t_loop = hal_clock_get_system_tick();
				loop_counter++;
				log_printf(" loop = %d \n", loop_counter);
			}
			
			/* 检查GPIO唤醒源 */
			if(get_GpioWakeupSource())
			{
#if(BLE_SLEEP_EN)
				/* 暂时禁止睡眠 */
				app_sleep_disable();
#endif
				/* 获取唤醒源GPIO */
				uint32_t wakeup_io = get_GpioWakeupSource();

				/* GPIO6触发 - 进入BLE浅睡眠模式 */
				if(wakeup_io & (1<<6))
				{
					ble_sleep_config(SLEEP_BLE_MODE);
				}
				/* GPIO7触发 - 进入深度睡眠模式 */
				else if(wakeup_io & (1<<7))
				{
					ble_sleep_config(SLEEP_DEEP_MODE);
				}
				
				log_printf("wekeup：%x\r\n",wakeup_io);
				/* 清除唤醒记录 */
				sleep_wakeup_record_clear();
				
#if(BLE_SLEEP_EN)
				/* 重新使能睡眠 */
				app_sleep_enable();
#endif
			}

#if(BLE_APP_TIMED_WAKEUP)
			/* 检查定时唤醒状态 */
			if(timed_wakeup_stauts())
			{
				log_printf("timed wakup \n");
#if(BLE_SLEEP_EN)
				app_sleep_disable();
#endif
				t_wakeup_handle_tick = hal_clock_get_system_tick();
			}
			
			/* 处理定时唤醒超时 */
			if(!app_timed_wakeup_handle())
			{
#if(BLE_SLEEP_EN)
				app_sleep_enable();
#endif
			}
#endif

		}
		
	}
	
}
