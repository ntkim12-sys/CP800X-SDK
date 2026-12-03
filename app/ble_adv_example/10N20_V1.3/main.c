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
#include "main.h"

/**
 * @brief 주변장치 초기화 함수
 * @param 없음
 * @return 없음
 * @note 디바이스 계층의 주변장치 초기화 함수를 호출
 */
void app_init(void)
{
	app_rf_2g4_init();
	dev_sim_i2c_init();
	dev_ls_init();
	ir_init(dev_radar_timer_stop);
	dev_light_init();
	param_init();
	feat_init();					// V1.3: 확장 기능 초기화 (페이드/LED/AT10 입력)
	record_start_time();
	feat_boot_fade_in();			// V1.3: 10 % → 점등 밝기 (1 s, 원본의 DELAY_MS(1000) 자리)
	dev_radar_init();
	event_init();
	dev_wdt_init();
	dev_wdt_feed();
	feat_boot_display();			// V1.3: WRR-1020 부팅 표시
	//gpio_set_output(1<<GPIO_PIN4,GPIO_HIGH);
}

//void empty(void)
//{
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//	log_printf("empty\n");
//}

/**
 * @brief 메인 함수
 * @param 없음
 * @return 실행 상태, 0 = 정상
 * @note 프로그램 진입점, 로그를 초기화하고 RF 테스트 함수를 호출
 */
int main(void)
{
	//set_sys_clk(SYS_CLK_PLL48M);
	
#if(LOG_ENABLE)
	log_dbg_init();                           		// 로그 디버그 기능 초기화
	
	log_printf("SDK_VERSION:%x \n",SDK_VERSION);  	// SDK 버전 출력
	log_printf("SDK_DATE:%x \n",SDK_DATE);    	 	// SDK 날짜 출력
#endif

	flash_unlock(); 
	app_init();
	
	uint8_t data1 = 0;
	dev_sim_i2c_read_reg(0x60, &data1);
	log_printf("data1:%d\n", data1);
	
//	log_printf("param:%d %d %d\n", app_param.delay, app_param.dim_delay, app_param.duty);
//	app_param.dim_delay = 100;
//	param_save();

	while (1)
	{
		hal_clock_time_run();  
		
		eliminate_dithering_run();
		// 이벤트 처리
		app_process_events();
		// 램프 제어
		light_process();
		// V1.3: 페이드 / 표시 / 감지 판정 / 순차 점등 / LED
		feat_task();
		// 레이더
		dev_radar_process();
		// 블루투스
		rf_2g4_process();		// 수신 다시 켜기 + 오래된 ID 삭제. 빠지면 그룹 명령을 못 받음
		// 적외선
		ir_process();
		
		dev_wdt_feed();
	}
	//rf_private_2g4_rx_test();                 	// 수신 테스트 함수 호출
	//rf_private_2g4_tx_test();                 	// 송신 테스트 함수 호출
	return 0;
}