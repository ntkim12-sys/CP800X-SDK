/*************************************************************************************************
 * @file app_main.c
 * @author BLE GROUP ()
 * @brief 
 * @version 1.0.0
 * @date 2025-03-24
 * 
 * 
*************************************************************************************************/
#include "include.h"
#include "ble_app.h"

#include "api_blestack.h"
#include "api_ble_sleep_wakeup.h"
#include "ble_ota_service.h"
#include "ble_service.h"

#include "hal_clock.h"
#include "driver_sys.h"

uint32_t  counter = 0;
uint32_t  loop_counter = 0;
extern uint32_t  deft_conn;

void ota_reboot_chk(void);

int app_main(void)
{
	ota_reboot_chk();
	
    while(1)
	{
		
	}
	
}