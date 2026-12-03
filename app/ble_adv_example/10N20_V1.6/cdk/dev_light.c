/*************************************************************************************************
 * @file       dev_light.c
 * @brief      램프 PWM
 ************************************************************************************************/
#include "dev_light.h"
#include "driver_timer.h"

static pwm_config_param_t light_pwm = {
    .pwm_Cycle_CNT = LIGHT_FULL,
    .pwm_Init_Duty_CNT = 0,
    .pwm_Pin = PWM4_PIN4,
    .pwm_Mode = PWM_POS,
    .pwm_CH = PWM4
};

void dev_light_init(void)
{
    pwm_init(&light_pwm);
    log_printf("dev_light_init\n");
}

void dev_light_set(uint32_t duty)
{
    if (duty > LIGHT_FULL) duty = LIGHT_FULL;
    pwm_duty_set(light_pwm.pwm_CH, (uint16_t)duty);
}
