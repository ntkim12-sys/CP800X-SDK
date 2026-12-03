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
    // 워치독 인터럽트 상태를 지워 인터럽트가 다시 발생하지 않게 함
    //wdt_clr_int_status();
	//dev_wdt_feed();
}

//ATTRIBUTE_ISR void GPIO_Handler(void){}
// 적외선은 타이밍에 민감하므로 더 빠른 RAM 에서 실행
__RAM_CODE_SECTION ATTRIBUTE_ISR void GPIO_Handler(void)
{
	uint32_t status = gpio_get_int_status();
	
    // 적외선 수신 핀의 인터럽트 플래그 지움
    if(status & IR_RECEIVER_PIN) {
        gpio_int_clear(IR_RECEIVER_PIN);
    }
	
    // 적외선 수신 핀이 일으킨 인터럽트인지 확인
    if(status & IR_RECEIVER_PIN) {
		//적외선 인터럽트 처리
		ir_Intr_Handler();
	}
}

ATTRIBUTE_ISR void TIMER0_Handler(void)
{
//	log_printf("timer 0 int \n");
	timerx_int_clear(TIMER0);
}

uint8_t ls_adc_flag = 0;
ATTRIBUTE_ISR void TIMER1_Handler(void)
{
//	hal_clock_time_run();  
//	uint32_t t_tick_time1 = hal_clock_get_system_tick();

	set_radar_flag_true();
	if (ls_adc_flag++ >= 125)
	{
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