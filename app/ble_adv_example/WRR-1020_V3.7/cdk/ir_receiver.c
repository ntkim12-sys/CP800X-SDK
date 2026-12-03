/*************************************************************************************************
 * @file       ir_receiver.c
 * @author     chip-pump
 * @brief      红外遥控器解码
 * @version    1.0.0
 * @date       2025-07-30
 * 
 * @copyright Copyright (c) 2025
 * 
 ************************************************************************************************/
#include "include.h"
#include "ir_receiver.h"
#include "log_dbg.h"
#include "driver_gpio.h"

pressStatus myPressStatus;

/*************************************************************************************************
 * @全局变量：
 * ir_data        - 存储解析的红外数据
 * ir_bits        - 已接收的数据位数
 * ir_state       - 当前解码状态
 * ir_last_time   - 上次电平变化的时间
 * ir_last_cmd    - 最后一次成功解码的命令，用于重复码
 * ir_valid_cmd   - 标记是否有有效的上一次命令
 ************************************************************************************************/
volatile uint32_t ir_data = 0;       // 存储接收到的红外数据
volatile uint8_t ir_bits = 0;        // 已接收的位数
volatile uint8_t ir_state = 0;       // 状态机: 0=空闲, 1=接收中
volatile uint32_t ir_last_time = 0;  // 上次边沿触发时间
volatile uint8_t ir_last_cmd = 0;    // 最后一次成功解码的命令
volatile uint8_t ir_valid_cmd = 0;   // 标记是否有有效的上一次命令

// 回调函数指针，用于接收到完整有效数据时的处理
//typedef void (*ir_callback_t)(uint8_t cmd,uint8_t repeat_flag);
volatile ir_callback_t ir_data_callback = NULL;
void (*ir_lead_callback)(void) = NULL;

volatile uint8_t ir_rx_end_flag = 0x00;
volatile uint8_t ir_rx_cmd = 0x00;
volatile uint8_t ir_repeat_flag = 0x00;

static volatile uint8_t ir_app_pending_cmd = 0x00;
static volatile uint8_t ir_app_pending_repeat_flag = 0x00;
static volatile uint32_t ir_app_event_seq = 0x00000000u;
static volatile uint32_t ir_app_consumed_seq = 0x00000000u;

static void ir_refresh_app_event_flag(void)
{
	uint32_t event_seq;

	do {
		event_seq = ir_app_event_seq;
		if(event_seq & 0x01u) {
			continue;
		}

		ir_rx_end_flag = (event_seq != ir_app_consumed_seq) ? 0x01 : 0x00;
	} while(event_seq != ir_app_event_seq);
}

static void ir_publish_app_event(uint8_t cmd, uint8_t repeat_flag)
{
	uint32_t event_seq = ir_app_event_seq;

	ir_app_event_seq = event_seq + 1u;
	ir_app_pending_cmd = cmd;
	ir_app_pending_repeat_flag = repeat_flag;
	ir_app_event_seq = event_seq + 2u;
	ir_refresh_app_event_flag();
}

static uint8_t ir_take_pending_app_event(uint8_t *cmd, uint8_t *repeat_flag)
{
	uint32_t event_seq;
	uint8_t pending_cmd;
	uint8_t pending_repeat_flag;

	while(1) {
		event_seq = ir_app_event_seq;
		if(event_seq & 0x01u) {
			continue;
		}

		if(event_seq == ir_app_consumed_seq) {
			ir_refresh_app_event_flag();
			return 0x00;
		}

		pending_cmd = ir_app_pending_cmd;
		pending_repeat_flag = ir_app_pending_repeat_flag;
		if(event_seq != ir_app_event_seq) {
			continue;
		}

		*cmd = pending_cmd;
		*repeat_flag = pending_repeat_flag;
		ir_app_consumed_seq = event_seq;
		ir_refresh_app_event_flag();
		return 0x01;
	}
}

/**
 * 函数说明：
 *    红外遥控器命令处理回调函数
 * 参数说明：
 *    @param addr：接收到的红外地址码（用户码）
 *    @param cmd：接收到的红外命令码（数据码）
 */
void ir_command_handler(uint8_t cmd,uint8_t repeat_flag)
{
	ir_rx_cmd = cmd;
	ir_repeat_flag = repeat_flag;

	if(!repeat_flag)
	{
		ir_publish_app_event(cmd, repeat_flag);
	}
	else
	{
		ir_refresh_app_event_flag();
	}
}


void ir_receiver_driver_init(void)
{
	// 配置GPIO输入模式（下拉，与红外接收器输出匹配）
    gpio_set_input(IR_RECEIVER_PIN, GPIO_MODE_IN_PULL_UP);
    
    // 配置为下降沿中断（红外接收器通常在接收到信号时输出低电平）
    gpio_interrupt_config(IR_RECEIVER_PIN, GPIO_IT_FALLING);
}

/*************************************************************************************************
 * @函数: ir_receiver_init
 * @功能: 初始化红外接收器
 * @参数: callback - 接收到有效数据后的回调函数
 * @返回: 无
 ************************************************************************************************/
void ir_receiver_init(ir_callback_t callback, void (*lead_callback)(void))
{
    log_printf("IR Receiver Init\n");
	
	ir_receiver_driver_init();
    
    // 保存回调函数
    ir_data_callback = callback;
	ir_lead_callback = lead_callback;
    
    // 重置状态
    ir_state = 0;
    ir_bits = 0;
    ir_data = 0;
    ir_last_time = 0;
    ir_last_cmd = 0;
    ir_valid_cmd = 0; // 重置有效命令标志
	ir_rx_end_flag = 0;
	ir_rx_cmd = 0;
	ir_repeat_flag = 0;
	ir_app_pending_cmd = 0;
	ir_app_pending_repeat_flag = 0;
	ir_app_event_seq = 0;
	ir_app_consumed_seq = 0;
}

/*************************************************************************************************
 * @函数: ir_get_elapsed_time
 * @功能: 获取自上次记录时间以来经过的微秒数
 * @参数: 无
 * @返回: 经过的微秒数
 ************************************************************************************************/
static uint32_t ir_get_elapsed_time(void)
{
    uint32_t current_time =  REG_RD(0x42000104);
    uint32_t elapsed;
    
    if(current_time >= ir_last_time) {
        elapsed = current_time - ir_last_time;
    } else {
        // 处理计数器溢出情况
        elapsed = (0xFFFFFFFF - ir_last_time) + current_time + 1;
    }
    
    ir_last_time = current_time;
    return elapsed;
}

/*************************************************************************************************
 * @函数: ir_decode_nec
 * @功能: 解码NEC格式的红外信号
 * @参数: pulse_time - 脉冲持续时间(us)
 * @返回: 无
 ************************************************************************************************/
static void ir_decode_nec(uint64_t pulse_time)
{
    // 状态0: 等待引导码
    if(ir_state == 0) {
        // 检查是否为重复码
        if(pulse_time >= NEC_REPEAT_MIN && pulse_time <= NEC_REPEAT_MAX) {
            // 检测到重复码，直接使用上次的命令
            if(ir_valid_cmd && ir_data_callback) {
                ir_data_callback(ir_last_cmd,0x01);
                //log_printf("红外重复码，键值=0x%02X\n", ir_last_cmd);
            }
            return;
        }
        else if(pulse_time >= NEC_LEAD_MIN && pulse_time <= NEC_LEAD_MAX) {
            // 检测到引导码，开始接收数据
            ir_state = 1;
            ir_bits = 0;
            ir_data = 0;
        }
		ir_lead_callback();
        return;
    }
	
    // 状态1: 接收数据位
    if(ir_state == 1) {
        if(pulse_time >= NEC_LOGIC1_MIN && pulse_time <= NEC_LOGIC1_MAX) {
            // 逻辑"1"
            ir_data = (ir_data << 1) | 1;
            ir_bits++;
        } else if(pulse_time >= NEC_LOGIC0_MIN && pulse_time <= NEC_LOGIC0_MAX) {
            // 逻辑"0"
            ir_data = (ir_data << 1);
            ir_bits++;
        } else {
            // 无效脉冲，重置状态
            ir_state = 0;
            return;
        }
		
        // 检查是否接收完所有32位数据
        if(ir_bits >= 32) {
            
            uint32_t flipped_data = 0;
            for(int i = 0; i < 32; i++) {
                if(ir_data & (1 << i))
                    flipped_data |= (1 << (31 - i));
            }
            ir_data = flipped_data;
            
			// 解析用户码和数据码
            uint16_t addr = (ir_data<<8 & 0xFF00)|(ir_data>>8 & 0xFF);
            uint8_t cmd = (ir_data >> 16) & 0xFF;
            uint8_t cmd_inv = (ir_data >> 24) & 0xFF;
            
			//log_printf("cmd=0x%02X,cmd_inv=0x%02X,addr=0x%02X\n", cmd, cmd_inv, addr);
            // 验证数据有效性 (命令和反码应互为补码)
            if((cmd ^ cmd_inv) == 0xFF) {
                // 检查用户码是否匹配
                //if(addr == IR_USER_CODE) {
                    // 保存最后一个有效命令（用于重复码）
                    ir_last_cmd = cmd;
                    ir_valid_cmd = 1; // 标记有有效命令
                    
                    // 如果有回调函数，则调用
                    if(ir_data_callback) {
                        ir_data_callback(ir_data,0x00);
                    }
                //}
            }
            
            // 重置状态，准备接收下一个码
            ir_state = 0;
        }
    }
}

/*************************************************************************************************
 * @函数作用：GPIO中断服务函数
 * @功能说明：处理红外接收器的中断信号
 * @传入参数：无
 ************************************************************************************************/
void ir_Intr_Handler(void)
{
	// 测量自上次中断以来的时间
	uint32_t elapsed = ir_get_elapsed_time();
	
	//log_printf("elapsed:%d\n", elapsed);
	// 解码NEC格式信号
	ir_decode_nec(elapsed);
}


void ir_app_run(void)
{
	uint8_t rx_cmd;
	uint8_t repeat_flag;

	if(ir_take_pending_app_event(&rx_cmd, &repeat_flag))
	{
		//log_printf("红外键值=0x%02X,重复：%x\n", rx_cmd,repeat_flag);
	}
}

/*************************************************************************************************
 * @函数: ir_callback
 * @功能: 上报事件至事件队列
 * @参数: 无
 * @返回: 无
 ************************************************************************************************/
static void ir_callback(uint32_t cmd,uint8_t repeat_flag)
{
	hal_clock_time_run();
	if (repeat_flag)
	{
		myPressStatus.ir_last_tick = hal_clock_get_system_tick();
		//log_printf("repeat\n");
	} else {
		if ((myPressStatus.is_send == 0) && myPressStatus.ir_code != 0)
		{
			if (myPressStatus.ir_last_tick - myPressStatus.ir_cmd_tick > 800 * 1000)
			{
				myPressStatus.press_statu = IR_KEY_LONG;
			} else {
				myPressStatus.press_statu = IR_KEY_SHORT;
			}
			event_send(EVENT_IR, myPressStatus.ir_code);
			myPressStatus.is_send = 1;
		}
		myPressStatus.ir_cmd_tick = hal_clock_get_system_tick();
		myPressStatus.ir_last_tick = hal_clock_get_system_tick();
		myPressStatus.ir_code = cmd;
		myPressStatus.is_send = 0;
	}
	//event_send(EVENT_IR, cmd);
}

void ir_init(void(*callback)(void))
{
	ir_receiver_init(ir_callback, callback);
}

/*************************************************************************************************
 * @函数: ir_key_scan
 * @功能: 轮询判断单个按键是否松开，松开则发送事件
 * @参数: 无
 * @返回: 无
 ************************************************************************************************/
void ir_key_scan(void)
{
	if (!myPressStatus.is_send)
	{
		hal_clock_time_run();
		uint32_t now_ir_tick = hal_clock_get_system_tick();
		if ((now_ir_tick - myPressStatus.ir_last_tick >= 200 * 1000) || (myPressStatus.ir_last_tick - myPressStatus.ir_cmd_tick > 800 * 1000)) 
		{
			if (myPressStatus.ir_last_tick - myPressStatus.ir_cmd_tick > 800 * 1000)
			{
				myPressStatus.press_statu = IR_KEY_LONG;
			} else {
				myPressStatus.press_statu = IR_KEY_SHORT;
			}
			//log_printf("ir_key_scan\n");
			event_send(EVENT_IR, myPressStatus.ir_code);
			myPressStatus.is_send = 1;
		}
	}
}

uint8_t get_ir_key_statu(void)
{
	return myPressStatus.press_statu;
}
