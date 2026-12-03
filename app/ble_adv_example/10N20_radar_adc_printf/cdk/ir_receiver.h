/*************************************************************************************************
 * @file       ir_receiver.h
 * @author     用户
 * @brief      红外接收器NEC格式解码功能头文件
 * @version    1.0.0
 * @date       2025-07-30
 * 
 * @copyright Copyright (c) 2025
 * 
 ************************************************************************************************/
#ifndef __IR_RECEIVER_H__
#define __IR_RECEIVER_H__
#include "include.h"
#include "event.h"
#include "hal_clock.h"
/*************************************************************************************************
 * @NEC协议时序参数：
 * NEC协议使用38kHz载波，标准时序如下：
 * - 引导码: 9ms高 + 4.5ms低
 * - 数据0: 0.56ms高 + 0.56ms低
 * - 数据1: 0.56ms高 + 1.69ms低
 * - 结束位: 0.56ms高
 * - 重复码: 9ms高 + 2.25ms低 + 0.56ms高
 ************************************************************************************************/
#define NEC_LEAD_MIN           8000    // 引导码最小时长 (us)
#define NEC_LEAD_MAX           16625   // 引导码最大时长 (us)
#define NEC_LOGIC1_MIN         1800    // 逻辑1最小时长 (us)
#define NEC_LOGIC1_MAX         2550    // 逻辑1最大时长 (us)
#define NEC_LOGIC0_MIN         900     // 逻辑0最小时长 (us)
#define NEC_LOGIC0_MAX         1500    // 逻辑0最大时长 (us)
#define NEC_REPEAT_MIN         8000    // 重复码最小时长 (us)
#define NEC_REPEAT_MAX         12000   // 重复码最大时长 (us)

/*************************************************************************************************
 * @宏定义说明：
 * IR_RECEIVER_PIN - 红外接收引脚定义
 * IR_USER_CODE   - 红外遥控器用户码(地址码)
 * IR_DATA_CODE_* - 红外遥控器各功能按键的数据码
 ************************************************************************************************/
#define IR_RECEIVER_PIN        (1<<GPIO_PIN1)  // 红外接收器连接的GPIO引脚

// NEC协议的用户码（可根据实际遥控器修改）
#define IR_USER_CODE           0x007E  // 示例用户码

typedef struct
{
	uint32_t ir_cmd_tick;
	uint32_t ir_last_tick;
	uint32_t ir_code;
	uint8_t press_statu;
	uint8_t is_send;
} pressStatus;

typedef enum
{
    IR_KEY_NULL = 0,    // 无按键
    IR_KEY_SHORT,       // 短按
    IR_KEY_LONG         // 长按
} IR_KEY_TYPE;

extern volatile uint8_t ir_state; 

void ir_command_handler(uint8_t cmd,uint8_t repeat_flag);

// 回调函数类型定义
typedef void (*ir_callback_t)(uint32_t cmd,uint8_t repeat_flag);

void ir_receiver_driver_init(void);

/*************************************************************************************************
 * @函数: ir_receiver_init
 * @功能: 初始化红外接收器
 * @参数: callback - 接收到有效数据后的回调函数
 * @返回: 无
 ************************************************************************************************/
void ir_receiver_init(ir_callback_t callback, void (*lead_callback)(void));

void ir_app_run(void);

void ir_init(void(*callback)(void));

void ir_Intr_Handler(void);

uint8_t get_ir_key_statu(void);

void ir_key_scan(void);

#endif /* __IR_RECEIVER_H__ */ 