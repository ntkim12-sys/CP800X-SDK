/*************************************************************************************************
 * @file       app_main.c
 * @author     BLE Group
 * @brief 
 * @version    1.0.1
 * @date       2025-03-07
 * 
 * @copyright Copyright (c) 2024, CHIP PUMP Microelectronics.
                 All rights reserved.
 * 
 ************************************************************************************************/
#include "include.h"
#include "driver_gpio.h"
#include "driver_lvd.h"
#include "log_dbg.h"

#define LVD_Handler  Interrupt23_Handler

__RAM_CODE_SECTION ATTRIBUTE_ISR void LVD_Handler(void)
{
	uint8_t lvd_int_status = lvd_get_interrupt_status();
	log_printf("lvd int:%x \n ",lvd_int_status);
    lvd_int_clear();
}

int app_main(void)
{
    WDT_DIS();
	log_printf(" lvd test \n");
	
    LVD_InitTypeDef lvd_cfg;
	lvd_cfg.LVD_Threshold = LVD_THRESHOLD_M_2P30V;
	lvd_cfg.LVD_IT = LVD_INT_FALLING;
	lvd_init(&lvd_cfg);
	
	while(1)
	{
		
	}
    return 0;
}

