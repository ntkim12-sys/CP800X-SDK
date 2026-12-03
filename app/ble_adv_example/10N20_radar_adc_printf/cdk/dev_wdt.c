#include "dev_wdt.h"

void dev_wdt_feed(void)
{
    // 喂狗操作，重置看门狗计数器，超时时间设置为2000毫秒
    wdt_feed(WDT_TIME_MS);
}

void dev_wdt_init(void)
{
	WDT_DIS();
    // 配置看门狗参数：
    wdt_cfg_t cfg = 
	{	.enable_status = TRUE, 	//enable_status: TRUE 表示使能看门狗
		.mode = WDT_RESET_MODE,	//mode: WDT_INT_MODE 设置为中断模式
		.period_ms = WDT_TIME_MS		//period_ms: 2000 毫秒超时
	};
    // 初始化看门狗，根据传入的配置参数
    wdt_init(&cfg);
	log_printf("dev_wdt_init\n");
    
    // 在NVIC中设置看门狗中断的优先级，设置为中等优先级
    //NVIC_SetPriority(WDT_IRQn, IRQ_MED_PRIORITY);
    // 使能看门狗中断，使系统能够响应看门狗超时时的中断请求
    //NVIC_EnableIRQ(WDT_IRQn);
}
