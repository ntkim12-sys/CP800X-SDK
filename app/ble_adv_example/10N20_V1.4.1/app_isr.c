/*************************************************************************************************
 * @file       app_isr.c
 * @brief      인터럽트 처리
 ************************************************************************************************/
#include "app.h"
#include "driver_timer.h"
#include "ir_receiver.h"
#include "dev_radar.h"
#include "dev_ls.h"
#include "settings.h"

#define GPADC_Handler   Interrupt7_Handler
#define LS_EVERY        125

extern void RF_2G4_RADIO_Handler(void);

__RAM_CODE_SECTION ATTRIBUTE_ISR void RADIO_DMA_Handler(void)
{
    RF_2G4_RADIO_Handler();
}

/* 적외선은 타이밍에 민감하므로 RAM 에서 실행 */
__RAM_CODE_SECTION ATTRIBUTE_ISR void GPIO_Handler(void)
{
    uint32_t status = gpio_get_int_status();

    if (status & IR_RECEIVER_PIN) {
        gpio_int_clear(IR_RECEIVER_PIN);
        ir_isr();
    }
}

/* 레이더 샘플 + 조도 */
ATTRIBUTE_ISR void TIMER1_Handler(void)
{
    static uint8_t ls_div;

    dev_radar_sample_isr();
    if (++ls_div >= LS_EVERY) {
        ls_div = 0;
        dev_ls_sample_isr(cfg.lux_mv);
    }
    timerx_int_clear(TIMER1);
}

ATTRIBUTE_ISR void TIMER0_Handler(void)
{
    timerx_int_clear(TIMER0);
}

ATTRIBUTE_ISR void TIMER2_Handler(void)
{
    timer_disable(TIMER2);
    timerx_int_clear(TIMER2);
}

ATTRIBUTE_ISR void UART1_Handler(void) {}
ATTRIBUTE_ISR void GPADC_Handler(void) {}
ATTRIBUTE_ISR void WDT_Handler(void) {}
ATTRIBUTE_ISR void TIMER3_Handler(void) {}
ATTRIBUTE_ISR void TIMER4_Handler(void) {}
ATTRIBUTE_ISR void TIMER5_Handler(void) {}
ATTRIBUTE_ISR void TIMER6_Handler(void) {}
ATTRIBUTE_ISR void TIMER7_Handler(void) {}
