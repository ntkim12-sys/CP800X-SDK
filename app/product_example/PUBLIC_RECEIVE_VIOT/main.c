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
#include "include.h"
#include "hal_clock.h"
#include "api_rf_2g4.h"
#include "log_dbg.h"
#include "ble_viot.h"

uint8_t adv_rx_data_buf[MAX_RF_LENGTH];      
volatile uint32_t loop_count = 0;            
str_ble_viot_para opcode_para;

/**
 * @brief 2.4G射频接收处理函数
 * @param rx_data 接收到的数据指针
 * @param rx_len 接收到的数据长度
 * @return 无
 * @note __RAM_CODE_SECTION表示函数运行在RAM代码区，提高执行效率
 */
__RAM_CODE_SECTION void rf_2g4_rx_handler(uint8_t *rx_data ,uint8_t rx_len)
{
#if 0
	log_printf("rf rx data recv: ");
	for(int i=0;i<rx_len;i++)
	{
		log_printf("%x ",rx_data[i]);
	}
	log_printf("\n RSSI:%d \n",rf_get_rssi());
#endif
	memcpy(adv_rx_data_buf,rx_data,rx_len);
	
	// 判断是不是VIOT协议广播包
	if(0x00 == is_ble_viot_pdu(adv_rx_data_buf+8, rx_len-8))
	{
		if(0x00 == ble_viot_decoder(adv_rx_data_buf+8, rx_len-8, &opcode_para))
		{
			log_printf("=====VIOT协议=====\r\n");
			log_printf("cmd:%x\r\n",opcode_para.cmd);
			log_printf("addr:%08x\r\n",opcode_para.addr);
			log_printf("group_index:%x\r\n",opcode_para.group_index);
			log_printf("para[0]:%x\r\n",opcode_para.para[0]);
			log_printf("para[1]:%x\r\n",opcode_para.para[1]);
			log_printf("para[2]:%x\r\n",opcode_para.para[2]);
			//注意，实际项目中，最好不要在中断处理过多代码逻辑，否则会导致系统阻塞
			//应该要采用中断接收数据，主循环处理解析数据
		}
	}
}


/**
 * @brief RF接收测试函数
 * @param 无
 * @return 无
 * @note 此函数配置并初始化RF参数，然后进入接收循环
 */
void  rf_rx_test(void)
{
	uint64_t t_loop = 0;
	uint16_t rf_channel = RF_CH37;

	rf_2g4_init();                            // 初始化2.4G射频模块

	rf_2g4_rx_data(rf_2g4_rx_data_buf,MAX_RF_LENGTH,rf_channel);  // 配置接收数据到指定缓冲区，设置最大长度和通道
	while(1)
	{ 
		hal_clock_time_run();                  // 运行时钟系统
		if (hal_clock_time_exceed(t_loop, 1000 * 1000))  // 每1秒执行一次
		{
			t_loop = hal_clock_get_system_tick();  // 更新时间戳
			
			WDT_FEED();
			
			log_printf("rx loop\n");
		}
		rf_2g4_rx_start(rf_channel);           // 开始在指定通道接收数据

	}
}


/**
 * @brief 主函数
 * @param 无
 * @return 程序执行状态，0表示正常
 * @note 程序入口点，初始化日志并调用RF测试函数
 */
int main(void)
{

#if(LOG_ENABLE)
	log_dbg_init();                           // 初始化日志调试功能
	
	log_printf("SDK_VERSION:%x \n",SDK_VERSION);  // 打印SDK版本
	log_printf("SDK_DATE:%x \n",SDK_DATE);    // 打印SDK日期
#endif

	rf_rx_test();
	
	return 0;                                
}