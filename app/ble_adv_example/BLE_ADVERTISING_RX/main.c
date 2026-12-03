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

                            
#define TX_MODE                0             // 发送模式
#define RX_MODE                1             // 接收模式
#define RF_MODE_SELECT         RX_MODE       // 选择RF工作在接收模式


// BLE广播数据缓冲区定义
uint8_t adv_tx_data_buf[MAX_RF_LENGTH] = {
    // BLE广播头部 (ADV Header)
    0x42, 0x25,                              // 0x42: ADV类型标识; 0x25: 保留字段、TX/RX地址标识、长度=6(设备地址)+载荷长度
    
    // 发送设备地址 (Advertising Device Address)
    0x11, 0x22, 0x33, 0x44, 0x55, 0x66,      // 设备MAC地址，小端格式（最低有效字节在前）
    
    // 广播数据载荷 (Advertising Data Payload)
    0x02, 0x01, 0x06,                        // 0x02: 长度; 0x01: 标志类型; 0x06: LE通用可发现模式和BR/EDR不支持

    // 自定义数据
    0x1B, 0x03, 0x00, 0x01, 0x02, 0x03       // 0x1B: 长度; 0x03: 自定义数据类型; 后续字节为自定义数据内容
};


uint8_t adv_tx_data_len =39;                 
uint8_t adv_rx_data_buf[MAX_RF_LENGTH];      
volatile uint8_t adv_rx_data_len = 0;        
volatile uint8_t rf_rx_flag =0;              
volatile uint32_t rf_count =0;               
volatile uint32_t loop_count = 0;            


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
	if (rx_data[5] == 0xff)
	{
		log_printf("rf rx data recv: ");
		for(int i=0;i<rx_len;i++)
		{
			log_printf("%x ",rx_data[i]);
		}
		log_printf("\n RSSI:%d \n",rf_get_rssi());
	}
#endif

	memcpy(adv_rx_data_buf,rx_data,rx_len);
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

	// 初始化2.4G射频模块
	rf_2g4_init();                            

	// 设置发射功率为0dBm,最大12db，但建议最多设置为10db
	rf_2g4_set_tx_power(0);                   
	
	// 配置接收数据到指定缓冲区，设置最大长度和通道
	rf_2g4_rx_data(rf_2g4_rx_data_buf,MAX_RF_LENGTH,rf_channel);  
	while(1)
	{
		WDT_FEED();                            
		hal_clock_time_run();                  
		if (hal_clock_time_exceed(t_loop, 1000 * 1000))  
		{
			t_loop = hal_clock_get_system_tick();  
			log_printf("rx loop\n");
		}
		
		// 开始在指定通道接收数据
		rf_2g4_rx_start(rf_channel);           

	}
}

/**
 * @brief RF发送测试函数
 * @param 无
 * @return 无
 * @note 此函数配置并初始化RF参数，然后进入发送循环
 */
void rf_tx_test(void)
{
    uint64_t t_adv = 0;
	uint64_t t_loop = 0;
	
	uint32_t tx_count = 0;
	
	// 初始化2.4G射频模块
	rf_2g4_init();                            

	// 设置发射功率为0dBm,最大12db，但建议最多设置为10db
	rf_2g4_set_tx_power(0);                   

	while(1)
	{
		WDT_FEED();                            
		hal_clock_time_run();                  
		if (hal_clock_time_exceed(t_loop, 3000 * 1000))  
		{
			t_loop = hal_clock_get_system_tick();  

			adv_tx_data_buf[17] = tx_count++;     
			log_printf(" tx count %x \n",tx_count);
		}
		
		if (hal_clock_time_exceed(t_adv, 10 * 1000))  
		{
			t_adv = hal_clock_get_system_tick();  
			
//			rf_2g4_tx_data(adv_tx_data_buf,adv_tx_data_len,RF_CH37);//RF_CH37  // 仅在37通道发送数据
			rf_2g4_tx_data_switch_chl((adv_tx_data_buf),adv_tx_data_len);//RF_CH37\RF_CH38\RF_CH39  // 在37/38/39三个通道依次发送数据
		}
		
	}
}


/**
 * @brief RF接收发送切换测试函数
 * @param 无
 * @return 无
 * @note 此函数测试RF在接收和发送模式之间的切换
 */
void rf_rx_tx_switch_test(void)
{
    uint64_t t_adv = 0;
	uint64_t t_loop = 0;
	
	uint32_t tx_count = 0;

	uint16_t rf_channel = RF_CH37;

	// 初始化2.4G射频模块
	rf_2g4_init();                            

	// 设置发射功率为0dBm,最大12db，但建议最多设置为10db
	rf_2g4_set_tx_power(0);                   
	
	while(1)
	{
		WDT_FEED();                           

		hal_clock_time_run();                  
		if (hal_clock_time_exceed(t_loop, 1000 * 1000)) 
		{
			t_loop = hal_clock_get_system_tick();  

			adv_tx_data_buf[17] = tx_count++;     
			log_printf(" tx count %x \n",tx_count);
		}
		
		if (hal_clock_time_exceed(t_adv, 10 * 1000))  
		{
			t_adv = hal_clock_get_system_tick();  
			log_printf("rf Rx_to Tx \n");
			
			log_printf("wait status:%x \n",rf_2g4_para->status_WTR);  
			
		#if 0
			rf_2g4_tx_data(adv_tx_data_buf,adv_tx_data_len,RF_CH37);	//手动切换信道

			rf_2g4_tx_data(adv_tx_data_buf,adv_tx_data_len,RF_CH38);

			rf_2g4_tx_data(adv_tx_data_buf,adv_tx_data_len,RF_CH39);

		#else
			rf_2g4_tx_data_switch_chl((adv_tx_data_buf),adv_tx_data_len);//RF_CH37\RF_CH38\RF_CH39  // 在37/38/39三个通道依次发送数据
		#endif
			log_printf("rf Tx_to Rx \n");

		}
		rf_2g4_rx_data(rf_2g4_rx_data_buf,MAX_RF_LENGTH,rf_channel);  // 配置接收数据
	}
}

/**
 * @brief RF休眠唤醒测试函数
 * @param 无
 * @return 无
 * @note 此函数测试RF模块在休眠和唤醒状态之间的切换
 */
void rf_sleep_wakeup_test(void)
{
	log_printf("rf_sleep_wakeup_test \n");
    uint64_t t_adv = 0;
	uint64_t t_loop = 0;

	uint32_t test_count = 0;
	uint8_t rf_tx_rx_switch = RX_MODE;
	uint16_t rf_channel = RF_CH37;
	
	// 配置休眠持续时间为1000毫秒
	config_sleep_duation(1000);     

    // 初始化2.4G射频模块     
	rf_2g4_init();                           
	
	// 设置发射功率为0dBm,最大12db，但建议最多设置为10db
	rf_2g4_set_tx_power(0);  

    // 配置接收数据，最大长度39字节           
	rf_2g4_rx_data(rf_2g4_rx_data_buf,39,rf_channel);  
	
	log_printf("start \n");

	while (1) 
	{
		WDT_FEED();                           
		
		hal_clock_time_run();                 
		if (hal_clock_time_exceed(t_loop, 1000 * 1000))  
		{
			t_loop = hal_clock_get_system_tick();  

				if(TX_MODE == rf_tx_rx_switch)      // 发送模式
				{
					rf_tx_rx_switch = RX_MODE;
							
					rf_2g4_rx_data(rf_2g4_rx_data_buf,39,rf_channel);  // 配置接收数据，最大长度39字节
					log_printf("RF to Rx \n ");	
				}
				else                              	// 接收模式
				{
					log_printf("RF to Tx \n ");
					adv_tx_data_buf[17]++;        	// 更新发送数据中的计数值，便于对比观察数据变化而已
					rf_tx_rx_switch = TX_MODE;
				}
				test_count++;
		}
		
		
		if (TX_MODE == rf_tx_rx_switch)       		// 发送模式
		{
			if (hal_clock_time_exceed(t_adv, 10 * 1000))  
			{
				t_adv = hal_clock_get_system_tick();  
				
				rf_2g4_tx_data(adv_tx_data_buf,adv_tx_data_len,rf_channel);
				log_printf(" tx count %x \n",adv_tx_data_buf[17]);
            }
		} 
		else if (RX_MODE == rf_tx_rx_switch)  // 如果当前是接收模式
		{
//          rf_2g4_rx_data(rf_2g4_rx_data_buf,MAX_RF_LENGTH,rf_channel);
			rf_2g4_rx_start(rf_channel);      // 开始在指定通道接收数据
		}
		
		if(test_count>4)                      // 如果测试计数大于4，进入休眠模式
		{
			log_printf("sleep! \n");
			enter_sleep_mode();               // 进入休眠模式
			log_printf("wakeup! \n");
			test_count = 0;
		}
		
    }
}

/**
 * @brief 休眠唤醒处理函数
 * @param wkup_type 唤醒类型
 * @return 1表示完全唤醒
 * @note __RAM_CODE_SECTION表示函数运行在RAM代码区，提高执行效率
 * 		该函数主要用于定时休眠唤醒，快速起来发包后马上睡眠下去，这样比较省功耗
 */
__RAM_CODE_SECTION uint8_t sleep_wakeup_handler(uint32_t wkup_type)
{
    if (wkup_type)  return 1;  //wakeup fully     

	return 1;                  
}



/**
 * @brief RF测试示例函数
 * @param 无
 * @return 无
 * @note 此函数用于选择执行不同的RF测试功能
 */
void rf_test_example(void)
{
	/* RF rx test */                          // 仅RF接收测试
	rf_rx_test();
	
	/* RF Tx test */                          // 仅RF发送测试
//	rf_tx_test();

	/* RF rx tx switch test */                // RF接收发送切换测试
//	rf_rx_tx_switch_test();
	
	/* rf sleep wakeup */                     // RF休眠唤醒测试
//	rf_sleep_wakeup_test();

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

	rf_test_example();                        
	
	return 0;                                 
}