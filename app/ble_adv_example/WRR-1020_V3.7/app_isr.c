/*************************************************************************************************
 * @file       app_isr.c
 * @author     BLE Group
 * @brief 
 * @version    1.0.0
 * @date       2024-07-25
 * 
 * @copyright Copyright (c) 2024, CHIP PUMP Microelectronics.
                 All rights reserved.
 * 
 ************************************************************************************************/
#include "include.h"
#include "ir_receiver.h"
#include "dev_radar.h"
#include "driver_gpio.h"
#include "driver_timer.h"
#include "dev_wdt.h"
#include "dev_radar.h"
#include "app_2g4.h"

#define GPADC_Handler   Interrupt7_Handler



extern void RF_2G4_RADIO_Handler(void);


__RAM_CODE_SECTION ATTRIBUTE_ISR void  RADIO_DMA_Handler(void)
{
    RF_2G4_RADIO_Handler();
}

ATTRIBUTE_ISR void UART1_Handler(void)
{

}

ATTRIBUTE_ISR void GPADC_Handler(void)
{

}

ATTRIBUTE_ISR void WDT_Handler(void)
{
    // 清除看门狗中断状态，防止中断重复触发
    //wdt_clr_int_status();
	//dev_wdt_feed();
}

//ATTRIBUTE_ISR void GPIO_Handler(void){}
// 红外对时序比较敏感，选择在RAM中运行速度更快
__RAM_CODE_SECTION ATTRIBUTE_ISR void GPIO_Handler(void)
{
	uint32_t status = gpio_get_int_status();
	
    // 清除红外接收引脚的中断标志
    if(status & IR_RECEIVER_PIN) {
        gpio_int_clear(IR_RECEIVER_PIN);
    }
	
    // 检查是否为红外接收引脚触发的中断
    if(status & IR_RECEIVER_PIN) {
		//红外中断处理
		ir_Intr_Handler();
	}
}

ATTRIBUTE_ISR void TIMER0_Handler(void)
{
//	log_printf("timer 0 int \n");
	timerx_int_clear(TIMER0);
}

extern void calc_hp_offset_at_curr_temp(void);
uint8_t ls_adc_flag = 0;
ATTRIBUTE_ISR void TIMER1_Handler(void)
{
//	hal_clock_time_run();  
//	uint32_t t_tick_time1 = hal_clock_get_system_tick();

	set_radar_flag_true();
	if (ls_adc_flag++ >= 125)
	{
		calc_hp_offset_at_curr_temp();  //定时温度补偿，必须
		dev_ls_detect();
		ls_adc_flag = 0;
	}
//	if (rf_2g4_txrx_is_idle())
//	{
//		rf_2g4_recv_data();
//	}
//	dev_radar_process();
	
//	hal_clock_time_run();  
//	uint32_t t_tick_time2 = hal_clock_get_system_tick();
//	
//	log_printf("t_tick_time2 - t_tick_time1:%d\n", t_tick_time2 - t_tick_time1);
	//log_printf("timer1\n");
	timerx_int_clear(TIMER1);
}

ATTRIBUTE_ISR void TIMER2_Handler(void)
{
	
	timer_disable(TIMER2);
	timerx_int_clear(TIMER2);
}

ATTRIBUTE_ISR void TIMER3_Handler(void)
{

}

ATTRIBUTE_ISR void TIMER4_Handler(void)
{

}

ATTRIBUTE_ISR void TIMER5_Handler(void)
{

}

ATTRIBUTE_ISR void TIMER6_Handler(void)
{

}

ATTRIBUTE_ISR void TIMER7_Handler(void)
{

}