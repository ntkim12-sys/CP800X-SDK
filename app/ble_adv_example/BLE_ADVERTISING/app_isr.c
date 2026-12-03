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
#include "driver_gpio.h"
#include "driver_timer.h"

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

}

ATTRIBUTE_ISR void GPIO_Handler(void)
{

}

ATTRIBUTE_ISR void TIMER0_Handler(void)
{
//	log_printf("timer 0 int \n");
	timerx_int_clear(TIMER0);
}

ATTRIBUTE_ISR void TIMER1_Handler(void)
{
//	log_printf("timer 1 int \n");
	static uint8_t timer_gpio_test_falg =0;

	timer_gpio_test_falg ^=1;
	gpio_write(1<<6, timer_gpio_test_falg);
	timerx_int_clear(TIMER1);
}

ATTRIBUTE_ISR void TIMER2_Handler(void)
{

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