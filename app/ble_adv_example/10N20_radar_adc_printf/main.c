/*************************************************************************************************
 * @file       main.c
 * @author     BLE Group
 * @brief 
 * @version    1.0.8
 * @date       2025-06-25
 * 
 * @copyright Copyright (c) 2024, CHIP PUMP Microelectronics.
                All rights reserved.
 * 
 ************************************************************************************************/
#include "main.h"

/**
 * @brief 外设初始化函数
 * @param 无S
 * @return 无
 * @note 调用设备层外设初始化函数
 */
void app_init(void)
{
	app_rf_2g4_init();
	dev_sim_i2c_init();
	dev_ls_init();
	ir_init(dev_radar_timer_stop);
	dev_light_init();
	param_init();
	record_start_time();
	DELAY_MS(1000);
	dev_radar_init();
	event_init();
	dev_wdt_init();
	dev_wdt_feed();
	//gpio_set_output(1<<GPIO_PIN4,GPIO_HIGH);
}

//void empty(void)
//{
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//}

/**
 * @brief 主函数
 * @param 无
 * @return 程序执行状态，0表示正常
 * @note 程序入口点，初始化日志并调用RF测试函数
 */
int main(void)
{
	//set_sys_clk(SYS_CLK_PLL48M);
	
#if(LOG_ENABLE)
	log_dbg_init();                           		// 初始化日志调试功能
	
	log_printf("SDK_VERSION:%x \n",SDK_VERSION);  	// 打印SDK版本
	log_printf("SDK_DATE:%x \n",SDK_DATE);    	 	// 打印SDK日期
#endif

	flash_unlock(); 
	app_init();
	
	uint8_t data1 = 0;
	dev_sim_i2c_read_reg(0x60, &data1);
	log_printf("data1:%d\n", data1);
	
//	log_printf("param:%d %d %d\n", app_param.delay, app_param.dim_delay, app_param.duty);
//	app_param.dim_delay = 100;
//	param_save();

	while (1)
	{
		hal_clock_time_run();  
		
		eliminate_dithering_run();
		// 事件处理
		app_process_events();
		// 灯控
		light_process();
		// 雷达
		dev_radar_process();
		// 蓝牙
		//rf_2g4_process();
		// 红外
		ir_process();
		
		dev_wdt_feed();
	}
	//rf_private_2g4_rx_test();                 	// 调用接收测试函数
	//rf_private_2g4_tx_test();                 	// 调用发送测试函数
	return 0;
}