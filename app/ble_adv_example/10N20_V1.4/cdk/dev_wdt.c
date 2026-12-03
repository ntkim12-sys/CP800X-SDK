#include "dev_wdt.h"

void dev_wdt_feed(void)
{
    // 워치독 갱신: 카운터를 리셋, 타임아웃 2000 ms
    wdt_feed(WDT_TIME_MS);
}

void dev_wdt_init(void)
{
	WDT_DIS();
    // 워치독 파라미터 설정:
    wdt_cfg_t cfg = 
	{	.enable_status = TRUE, 	//enable_status: TRUE 는 워치독 사용
		.mode = WDT_RESET_MODE,	//mode: WDT_INT_MODE 인터럽트 모드로 설정
		.period_ms = WDT_TIME_MS		//period_ms: 타임아웃 2000 ms
	};
    // 전달한 설정 파라미터로 워치독 초기화
    wdt_init(&cfg);
	log_printf("dev_wdt_init\n");
    
    // NVIC 에서 워치독 인터럽트 우선순위를 중간으로 설정
    //NVIC_SetPriority(WDT_IRQn, IRQ_MED_PRIORITY);
    // 워치독 인터럽트를 켜서 타임아웃 시 인터럽트 요청에 응답할 수 있게 함
    //NVIC_EnableIRQ(WDT_IRQn);
}
