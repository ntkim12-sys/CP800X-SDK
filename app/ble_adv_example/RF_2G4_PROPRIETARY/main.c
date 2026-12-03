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

#define RF_2G4_FREQ	   		   (2420)     			// 2402Mhz代表37信道、2426Mhz代表38信道、2480Mhz代表39信道
#define RF_2G4_CHANNEL	   	   (RF_2G4_FREQ-2364)   // 私有2.4G频率范围2364Mhz~2520Mhz,这部分计算用户可以不用管

// BLE广播数据缓冲区定义
uint8_t adv_tx_data_buf[MAX_RF_LENGTH] = {
    // BLE广播头部 (ADV Header)
	0x00,0x00,0x42, 0x25,                              // 0x42: ADV类型标识; 0x25: 保留字段、TX/RX地址标识、长度=6(设备地址)+载荷长度
    
    // 发送设备地址 (Advertising Device Address)
    0x11, 0x22, 0x33, 0x44, 0x55, 0x66,      // 设备MAC地址，小端格式（最低有效字节在前）
    
    // 广播数据载荷 (Advertising Data Payload)
    0x02, 0x01, 0x06,                        // 0x02: 长度; 0x01: 标志类型; 0x06: LE通用可发现模式和BR/EDR不支持

    // 自定义数据
    0x1B, 0x03, 0x00, 0x01       // 0x1B: 长度; 0x03: 自定义数据类型; 后续字节为自定义数据内容
};


uint8_t adv_tx_data_len =39;                
uint8_t adv_rx_data_buf[MAX_RF_LENGTH];     

/**
 * @brief 2.4G射频接收处理函数
 * @param rx_data 接收到的数据指针
 * @param rx_len 接收到的数据长度
 * @return 无
 * @note __RAM_CODE_SECTION表示函数运行在RAM代码区，提高执行效率
 */
__RAM_CODE_SECTION void rf_2g4_rx_handler(uint8_t *rx_data ,uint8_t rx_len)
{
#if 1
	log_printf("rf rx data recv: ");
	for(int i=0;i<39;i++)
	{
		log_printf("%x ",rx_data[i]);
	}
	log_printf("\n RSSI:%d \n",rf_get_rssi());
#endif
	memcpy(adv_rx_data_buf,rx_data,39);
}

/**
 * @brief 2.4G私有协议接收测试函数
 * @param 无
 * @return 无
 * @note 此函数配置并初始化RF参数，然后进入接收循环
 */
void rf_private_2g4_rx_test(void)
{
	uint64_t t_loop = 0;	
	rf_2g4_param_t tmp_rf_cfg = {
        
		.channel = RF_2G4_CHANNEL,           // 设置RF通道
        .phy_mode = RF_RATE_1M,              // 设置PHY模式为1M
        .preamble_len = 1,                   // 设置前导码长度
        .access_code = { 0xD6, 0xBE, 0x89, 0x8E },  // 设置同步字
//		.access_code = { 0x33, 0x33, 0x33, 0x33 }, //用于测试时，可以修改同步字
        .access_len = 4,                     // 设置同步字长度

        .white_en = 1,                       // 关闭白化处理
        .white_init = 37,                    // 白化初始值

        .crc_en = 1,                         // 启用CRC校验
        .crc_len = 3,                        // CRC长度为3字节
        .crc_init = 0x555555,                // CRC初始值
        .crc_poly = 0x100065b,               // CRC多项式

        // 以下配置用户基本不用改动
		.rx_timeout = 20*1000,               // 接收超时时间设置为20ms
        .fifo_len   = MAX_RF_LENGTH,         // FIFO长度设置为最大RF长度
		
		// 私有2.4g协议一般采用固定长度，该处屏蔽
		//.auto_len_size = 8,                  // 自动长度字段大小
		//.auto_len_pre_size = 8,              // 自动长度前缀大小
        //.auto_max_allow_rx_bits = MAX_RF_LENGTH * 8  // 允许接收的最大比特数

    };
	uint16_t rf_channel = tmp_rf_cfg.channel;  // 保存RF通道
	rf_private_2g4_init(&tmp_rf_cfg);          // 初始化私有2.4G协议

	rf_2g4_set_tx_power(0);                    // 设置发射功率为0db
	
	rf_private_2g4_rx_data(rf_2g4_rx_data_buf,39,rf_channel);  // 配置接收数据

	while(1)
	{
		WDT_FEED();                            
		hal_clock_time_run();                  
		if (hal_clock_time_exceed(t_loop, 500 * 1000))  
		{
			t_loop = hal_clock_get_system_tick();  
			log_printf("rx loop\n");            
		}
		rf_private2g4_rx_start(rf_channel);    // 开始接收数据

	}
	
}

/**
 * @brief 2.4G私有协议发送测试函数
 * @param 无
 * @return 无
 * @note 此函数配置并初始化RF参数，然后进入发送循环
 */
void rf_private_2g4_tx_test(void)
{
	uint64_t t_loop = 0;
	rf_2g4_param_t tmp_rf_cfg = {
       
		.channel = RF_2G4_CHANNEL,           // 设置RF通道
        .phy_mode = RF_RATE_1M,              // 设置PHY模式为1M
        .preamble_len = 1,                   // 设置前导码长度
		.access_code = { 0xD6, 0xBE, 0x89, 0x8E },  // 设置同步字
//		.access_code = { 0x11, 0x22, 0x33, 0x44 }, //用于测试时，可以修改同步字
        .access_len = 4,                     // 设置同步字长度

        .white_en =1,                       // 关闭白化处理
        .white_init = 0x53,                    // 白化初始值

        .crc_en = 1,                         // 关闭CRC校验
        .crc_len = 3,                        // CRC长度为3字节
        .crc_init = 0x555555,                // CRC初始值
        .crc_poly = 0x100065b,               // CRC多项式

        // 以下配置用户基本不用改动
		.rx_timeout = 20*1000,               // 接收超时时间设置为20ms
        .fifo_len   = MAX_RF_LENGTH,         // FIFO长度设置为最大RF长度
		
		// 私有2.4g协议一般采用固定长度，该处屏蔽
        //.auto_len_size = 8,                  // 自动长度字段大小
		//.auto_len_pre_size = 8,              // 自动长度前缀大小
        //.auto_max_allow_rx_bits = MAX_RF_LENGTH * 8  // 允许接收的最大比特数

    };
	uint16_t rf_channel = tmp_rf_cfg.channel;  // 保存RF通道
	rf_private_2g4_init(&tmp_rf_cfg);          // 初始化私有2.4G协议

	rf_2g4_set_tx_power(10);                   // 设置发射功率为10db
	
	rf_private_2g4_tx_data(adv_tx_data_buf,39,rf_channel);  // 发送数据
	while(1)
	{
		WDT_FEED();                            
		hal_clock_time_run();                 
		if (hal_clock_time_exceed(t_loop, 50 * 1000))  
		{
			t_loop = hal_clock_get_system_tick();  
			log_printf("tx loop\n");               
			rf_private_2g4_tx_data(adv_tx_data_buf,39,rf_channel);  // 发送数据
		}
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
	log_dbg_init();                           		
	
	log_printf("SDK_VERSION:%x \n",SDK_VERSION);  	
	log_printf("SDK_DATE:%x \n",SDK_DATE);    	 	
#endif

	rf_private_2g4_rx_test();                 		// 接收测试
	//rf_private_2g4_tx_test();                 	// 发送测试
	return 0;
}