/*************************************************************************************************
 * @file       app_remoter_simple.c
 * @brief      遥控器应用层实现
 * @version    2.0.0
 * @date       2025.11.06
 ************************************************************************************************/
#include "include.h"
#include "driver_gpio.h"
#include "hal_clock.h"
#include "rmt_key_config.h"
#include "key_process.h"
#include "log_dbg.h"
#include "app_remoter.h"
#include "string.h"
#include "driver_keyscan.h"

#if(LOG_ENABLE)
#define KEY_BIT_MASK (0x04FE)                                               // 开打印,GPIO8和GPIO9的相关的按键将失效
#else
#define KEY_BIT_MASK (0x05FF)                                               // 按键位掩码,用于配置需要扫描的按键位
#endif

/* ==================== 全局变量 ==================== */
volatile str_key_info key_info = {0};
volatile uint16_t no_keypress_50ms_cnt = 0;
volatile uint8_t led_blink_flag = 0;
volatile uint8_t led_blink_times = 0;
volatile uint8_t key_activity_flag = 0;  // 按键活动标志
uint64_t t_led_blink = 0;
uint32_t key_press_cnt=0; 

keyscan_result_typedef result_str;                                          // 按键扫描结果结构体,用于存储按键扫描的结果
uint8_t  last_key_val = 0x00;                                               // 上一次按下的按键值(0xFF表示无按键)

keyscan_init_typedef keyscan_init_struct;

/* ==================== GPIO初始化 ==================== */
void app_remoter_gpio_init(void)
{
    log_printf("keyscan_and_sleep with long press support\n");
	//keyscan init
	                               // 按键扫描初始化结构体
	keyscan_init_struct.key_mask = (KEY_BIT_MASK & KEYSCAN_ALL_MASK);       // 设置按键掩码,指定需要扫描的按键
	keyscan_init_struct.key_mode = 0;                                       // 设置按键模式
	keyscan_init_struct.key_wakeup = 0;                                     // 设置按键唤醒功能
	keyscan_init_struct.key_debounce = 0xA;                                 // 设置按键消抖时间
	keyscan_init_struct.key_area = KEYSCAN_AREA_ALL;                        // 设置按键扫描区域为全部区域
	keyscan_init_struct.keyscan_delay = 0x0A;                               // 设置按键扫描延时
	keyscan_init_struct.key_comb = 0x0;                                     // 设置组合键配置
	keyscan_init(&keyscan_init_struct);                                     // 初始化按键扫描模块
    
    // 配置指示灯：输出模式，初始关闭
    gpio_set_output((1 << SINGLE_LED_GPIO), GPIO_LOW);
    
    log_printf("Remoter GPIO initialized\n");
}


void app_remoter_gpio_wakeup()
{
    keyscan_wakeup_en(&keyscan_init_struct, 1);
}


uint32_t pan_key_scan()
{
    if(result_str.key_valid)                                        	// 检查是否有有效的按键事件
	{
		result_str.key_valid = 0;                               		// 清除按键有效标志
		
		if(result_str.key_num > 0)                                      // 有按键按下
		{
			uint32_t current_key = result_str.key_val[0];
			last_key_val = current_key;
			log_printf("result_str.key_num:%x\r\n",result_str.key_num);
			log_printf("current_key:%d\r\n",current_key);
		}
		else                                                            // 按键释放
		{
			log_printf("haugnjun\r\n");
			last_key_val = 0x00;
		}
	}

    //log_printf("--===\r\n");

    return last_key_val;
}

/* ==================== 按键扫描（在TIMER5中断中调用）==================== */
void app_remoter_key_scan(void)
{
    uint32_t scaned_key = 0x0;
    
    scaned_key = pan_key_scan();
    
    key_info.curr_key = scaned_key;
    
    // 设置按键活动标志
    if(scaned_key != 0) {
        key_activity_flag = 1;  // 检测到按键按下
    }
    
    // 按键状态处理
    if(key_info.curr_key && (key_info.curr_key == key_info.last_key))
    {
        key_info.pressed_time += 5;  // 每5ms累加
		key_press_cnt += 5;
        key_info.handle_flag = 0x01;
        
        no_keypress_50ms_cnt = 0;
        
        // 按键按下时点亮指示灯
		if(led_blink_flag == 0) {
		   gpio_write((1 << SINGLE_LED_GPIO), GPIO_HIGH);
		}
    }
    else
    {
        // 按键释放处理
        if(scaned_key == 0 && key_info.last_key != 0 && key_info.pressed_time >= 40)
        {
            // 使用全局默认长按阈值判断是短按释放还是长按释放
            if(key_info.pressed_time < DEFAULT_LONG_THRESHOLD) {
                key_info.handle_flag = 0x02;  // 短按释放
            } else {
                key_info.handle_flag = 0x03;  // 长按释放
            }
            
            no_keypress_50ms_cnt = 0;
            key_info.curr_key = key_info.last_key;
            key_info.pressed_time = 0x0;
        }
        else
        {
            // 没有检测到有效的按键释放，清零pressed_time
            key_info.pressed_time = 0x0;
        }
		
		key_press_cnt = 0;
        
        // 按键释放后熄灭指示灯
        if(led_blink_flag == 0) {
            gpio_write((1 << SINGLE_LED_GPIO), GPIO_LOW);
        }
    }
    
    key_info.last_key = scaned_key;
}

/* ==================== 指示灯闪烁处理 ==================== */
void app_remoter_led_blink(void)
{
    if(led_blink_flag) {
        if(hal_clock_time_exceed(t_led_blink, 150*1000)) {  // 150ms
            t_led_blink = hal_clock_get_system_tick();
            
            static uint8_t led_sta = 0;
            if(!led_sta) {
                led_sta = 1;
                gpio_write((1 << SINGLE_LED_GPIO), GPIO_HIGH);
            } else {
                led_sta = 0;
                led_blink_times--;
                gpio_write((1 << SINGLE_LED_GPIO), GPIO_LOW);
            }
            
            if(led_blink_times == 0) {
                led_blink_flag = 0;
            }
        }
    }
}

/**
 * @brief  按键扫描中断服务函数
 *         功能说明: 处理按键扫描中断,读取按键扫描结果并清除中断标志
 * @param  无
 * @retval 无
 */
ATTRIBUTE_ISR void KEYSCAN_Handler(void)
{
	keyscan_handler(&result_str);                                           // 调用按键扫描处理函数,将结果存储到result_str中
	keyscan_int_clear();                                                    // 清除按键扫描中断标志
}