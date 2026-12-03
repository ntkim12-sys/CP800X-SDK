/*************************************************************************************************
 * @file       app_main.c
 * @author     BLE GROUP ()
 * @brief      BLE连接与广播示例：演示BLE协议栈初始化和2.4G发送/接收功能
 * @version    1.0.0
 * @date       2025-03-24
 * 
 * @copyright Copyright (c) 2024, CHIP PUMP Microelectronics.
                All rights reserved.
 * 
 *************************************************************************************************/
#include "include.h"
#include "ble_app.h"
#include "api_blestack.h"
#if(BLE_MODE_SEL == BLE_2G4_STACK_VER)
#include "api_ble2g4stack.h"
#endif
#include "api_ble_sleep_wakeup.h"
#include "ble_ota_service.h"
#include "ble_service.h"
#include "driver_sys.h"
#include "hal_clock.h"

uint32_t  counter = 0;

#define APP_2G4_RX_TIMEOUT         		(5)       	// 2.4G接收超时时间，单位：毫秒

extern uint32_t  deft_conn;

#if(BLE_MODE_SEL == BLE_2G4_STACK_VER)
uint8_t rx_ble_adv_data_buf[MAX_BLE2G4_BUFF_LENGTH];
// 仅用于演示的发送数据
uint8_t tx_ble_adv_data_buf[] = {

    // BLE广播头部 (ADV Header)
    0x42, 0x10,                                     
	
    // 设备MAC地址，小端格式
	0x20, 0x15, 0xFB, 0x92, 0xA3, 0x34,             

    // 广播数据载荷 (Advertising Data Payload)
    0x02, 0x01, 0x06, 0x06, 0xAA, 0x78, 0x9F, 0x04, 0x43, 0x08,
};
uint8_t tx_rx_flag = 0;                             // 发送/接收状态标志: 0=空闲, 1=发送完成, 2=等待接收, 3=接收完成

/**
 * @brief 2.4G BLE发送完成回调处理函数
 * @note __RAM_CODE_SECTION表示函数运行在RAM代码区，提高执行效率
 */
__RAM_CODE_SECTION void ble_2g4_tx_end_handler(void)
{
	tx_rx_flag = 1;                                 // 置位发送完成标志
	// log_printf("tx end \n");
}

/**
 * @brief 2.4G BLE接收完成回调处理函数
 * @param is_sync_it 是否同步中断标志
 * @param sync_ok    同步是否成功标志
 * @param crc_ok     CRC校验是否通过标志
 * @note __RAM_CODE_SECTION表示函数运行在RAM代码区，提高执行效率
 *       同步成功且CRC校验通过时，打印接收到的数据,
 * 			需要注意，中断里面尽量少执行代码，请在中断接收数据，在主循环解析并执行。
 */
__RAM_CODE_SECTION void ble_2g4_rx_end_handler(uint8_t is_sync_it, uint8_t sync_ok, uint8_t crc_ok)
{
	tx_rx_flag = 3;                                 // 置位接收完成标志
	if (sync_ok && crc_ok)                          // 同步成功且CRC校验通过
	{
		// 打印接收数据，长度根据缓冲区第二个字节(长度字段)确定
		for (int i = 0; i < (rx_ble_adv_data_buf[1] + 2); i++)
		{
			log_printf("%02X ", rx_ble_adv_data_buf[i]);
		}
	}
}

/**
 * @brief 2.4G应用层发送/接收轮询函数
 * @note 每100ms触发一次发送，发送完成后切换为接收模式
 *       状态机: 0=空闲 -> 1=发送完成 -> 2=接收中 -> 3=接收完成
 */
void app_2g4_tx_rx(void)
{
	static uint32_t t_2g4_tick = 0;
	
	if (hal_clock_time_exceed(t_2g4_tick, 100 * 1000))  // 每100ms执行一次
	{
		t_2g4_tick = hal_clock_get_system_tick();
		tx_rx_flag = 0;
		// 在通道37发送BLE广播数据
		ble_2g4_tx_data(tx_ble_adv_data_buf, sizeof(tx_ble_adv_data_buf), BLE2G4_CH37, ble_2g4_tx_end_handler);
	}
	if (tx_rx_flag == 1)                            // 发送完成后，准备接收
	{
		tx_rx_flag = 2;                             // 标记为等待接收状态
		// 在通道37接收数据，超时时间为APP_2G4_RX_TIMEOUT毫秒
		ble_2g4_rx_data(rx_ble_adv_data_buf, BLE2G4_CH37, APP_2G4_RX_TIMEOUT, ble_2g4_rx_end_handler);
	}
}
#endif

/**
 * @brief 应用主函数
 * @note 程序入口点：初始化BLE协议栈 -> 设置发射功率 -> 进入主循环轮询BLE事件和2.4G收发
 */
int app_main(void)
{
	app_ble_init();                                 // 初始化BLE协议栈
	
//	ble_2g4_set_ble_gap_tm(10);
//	ble_2g4_set_start_delay(1000);
	
	ble_set_power(0);                               // 设置BLE发射功率为0dBm
	
	while (1)
	{
		WDT_FEED();                                 
		
		ble_host_work_polling();                    // BLE主机协议栈轮询处理

		hal_clock_time_run();
		
    #if(BLE_FOTA_EN)
		if(!ota_svc_state_get())                     // 非OTA服务状态时，才执行2.4G收发
    #endif
		{	
#if(BLE_MODE_SEL == BLE_2G4_STACK_VER)
			app_2g4_tx_rx();
#endif
		}
	}
}