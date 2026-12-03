/*************************************************************************************************
 * @file       app_viot_handler.c
 * @brief      VIOT协议按键回调函数实现
 * @version    1.0.0
 * @date       2025.11.06
 * @note       
 ************************************************************************************************/
#include "app_viot_handler.h"
#include "ble_viot.h"
#include "driver_gpio.h"
#include "driver_timer.h" 
#include "api_rf_2g4.h"  
#include "hal_clock.h"
#include "log_dbg.h"
#include "string.h"
#include "rmt_key_config.h"  
#include "mcu_reg_def.h"
#include "string.h"


str_retention_memory ret_mem_data = {0};
uint32_t GROUP_ADDR = 0x0;
str_ble_viot_para ble_viot_para = {0};  // 加密格式VIOT参数

/* MAC地址定义*/
#if(BOOT_OTP)
#define MAC_ADDR_BASE 0x1F803E80  // MAC地址存储地址
#else
#define MAC_ADDR_BASE 0x1003f000
#endif
uint8_t* MAC_ADDR = (uint8_t*)(MAC_ADDR_BASE);

/* 发包全局变量 */
volatile uint8_t send_packet_request = 0;  
uint8_t packet_buffer[39];  			// 数据包缓冲区
uint8_t packet_len = 0;     			// 数据包长度
uint16_t packet_tx_count = 0;  			// 剩余发送次数
uint64_t last_send_time = 0;   			// 上次发送时间
uint16_t send_interval_us = 0; 			// 发送间隔(微秒)


inline void SET_GROUP_INDEX(uint8_t new_group_index)
{
    ret_mem_data.current_group_index = new_group_index;
}

inline uint8_t GET_GROUP_INDEX(void)
{
    return ret_mem_data.current_group_index;
}


void null_handler(str_fun_para* para)
{
    // 空函数
    (void)para;
}



/***************************************************************************
 * 函数名称：direct_key_value
 * 说明：直接发送按键键值
 * 输入：0x00-0xff
 ***************************************************************************/
void direct_key_value(str_fun_para* para)
{
    ble_viot_para.cmd = 0xFF;
    ble_viot_para.para[0] = para->para_a;
}

void key_short_handler(str_fun_para* para)
{
    ble_viot_para.cmd = 0xFF;
	ble_viot_para.para[0] = para->para_a;
	ble_viot_para.para[1] = 0x00;
    
}

void key_long_handler(str_fun_para* para)
{
    ble_viot_para.cmd = 0xFF;
	ble_viot_para.para[0] = para->para_a;
    ble_viot_para.para[1] = 0x01;
}

void key_release_handler(str_fun_para* para)
{
	ble_viot_para.cmd = 0xFF;
	ble_viot_para.para[0] = para->para_a;
    ble_viot_para.para[1] = 0x02;
}





/* ==================== 主循环发包实现 ==================== */
void ble_adv_send(uint8_t type, const uint8_t* data, uint8_t data_len, uint16_t tx_num, uint16_t interval_ms, uint8_t tx_chmap)
{
    // 参数检查
    if(!tx_num) {
        return;
    }
    
    // 构建BLE数据包
    packet_len = 8 + data_len;  // 2字节头部 + 6字节MAC + 数据长度
    
    // [0-1]: BLE Header
    packet_buffer[0] = 0x42;  // PDU Type: ADV_NONCONN_IND
    packet_buffer[1] = 6 + data_len;  // Length
    
    // [2-7]: MAC地址（从0x1F803E80读取）
    memcpy(&packet_buffer[2], MAC_ADDR, 6);
    
    // [8-38]: VIOT Payload
    memcpy(&packet_buffer[8], data, data_len);
    
    // 打印MAC地址
    log_printf("MAC地址: ");
    for(uint8_t i = 0; i < 6; i++) {
        log_printf("%x", MAC_ADDR[i]);
        if(i < 5) log_printf(":");
    }
    log_printf("\n");
    
    // 设置发送参数
    packet_tx_count = tx_num;
    send_interval_us = interval_ms * 1000;  // 转换为微秒
    last_send_time = 0;
    
    // 启动发送请求
    send_packet_request = 1;
}

/* ==================== 主循环发包处理函数 ==================== */
void ble_adv_process(void)
{
    if(send_packet_request == 0 || packet_tx_count == 0) {
        return;  // 没有发送请求或已发送完毕
    }
    
    // 获取当前时间
    uint64_t current_time = hal_clock_get_system_tick();
    
    // 检查是否到达发送时刻
    if(last_send_time == 0 || hal_clock_time_exceed(last_send_time, send_interval_us)) {
        // 发送RF数据包
        rf_2g4_tx_data(packet_buffer, packet_len, RF_CH37);
        
        // 更新发送时间和计数
        last_send_time = current_time;
        packet_tx_count--;
        
        // 检查是否发送完毕
        if(packet_tx_count == 0) {
            send_packet_request = 0;
            log_printf("[ADV] 数据包发送完成\n");
        }
    }
}

void ble_adv_stop(uint8_t adv_type)
{
    // 停止广播发送
    packet_tx_count = 0;
    send_packet_request = 0;
    log_printf("[ADV] 广播已停止\n");
}

void ble_adv_timer_init(void)
{
    // 初始化发包参数
    send_packet_request = 0;
    packet_tx_count = 0;
    last_send_time = 0;
    memset(packet_buffer, 0, sizeof(packet_buffer));
    
    log_printf("[ADV] 广播发送初始化完成（主循环模式）\n");
}

/* ==================== 初始化函数==================== */
void ble_packet_init(void)
{
    // 从Flash读取GROUP_ADDR（滚动码地址）
    GROUP_ADDR = *(uint32_t*)(MAC_ADDR_BASE);
    
    // 初始化 VIOT 参数结构
    memset(&ble_viot_para, 0x0, sizeof(str_ble_viot_para));
    
    log_printf("[BLE] Packet initialized, GROUP_ADDR=0x%08X\n", GROUP_ADDR);
}


/* ==================== BLE数据包发送函数==================== */
uint8_t ble_packet_send(void)
{
    uint8_t ret = 0xFF;
    uint8_t encoded_data[31];  // VIOT编码后的31字节payload
    uint8_t encoded_data_len;
    uint8_t index = 0x0;       // 广播索引
    uint8_t* group_index = &ret_mem_data.current_group_index;
    uint16_t rand_seed = ret_mem_data.rand_seed;
    uint16_t tx_count = ret_mem_data.tx_count++;
    
    // 验证group_index，如果越界则重置为0
    //*group_index = (*group_index > GROUP_INDEX_MAX) ? 0x00 : *group_index;
    
	srand(SYS_CTRL->AON_RTC);
	rand_seed = rand();
	
	
    // 填充VIOT参数
    ble_viot_para.relay = 0x54;           		// 固定值
    ble_viot_para.type = 0x00;            		// 类型
    ble_viot_para.version = 0x00;         		// 版本
    ble_viot_para.count = tx_count;       		// 递增计数
    ble_viot_para.addr = GROUP_ADDR;      		// 设备地址
    ble_viot_para.group_index = *group_index;  	// 组索引
    
    log_printf("CMD: %x, Para: [%x,%x,%x]\n", 
               ble_viot_para.cmd,
               ble_viot_para.para[0],
               ble_viot_para.para[1],
               ble_viot_para.para[2]);
	
	
    // 使用加密编码
    ret = ble_viot_encoder(&ble_viot_para, rand_seed, encoded_data, &encoded_data_len);
    
    // 打印编码后的数据
    log_printf("编码数据长度: %d字节\n", encoded_data_len);
    log_printf("编码数据: ");
    for(uint8_t i = 0; i < encoded_data_len; i++) {
        log_printf("%02X ", encoded_data[i]);
        if((i + 1) % 16 == 0) log_printf("\n           ");  // 每16字节换行
    }
    log_printf("\n");
    
    // 发送编码后的数据包
    ble_adv_send(index, encoded_data, encoded_data_len, SEND_BEACON_MAX_TIMES, SEND_BEACON_INTERVAL, SEND_BEACON_CHANNEL);
    
    // 清空参数
    memset(&ble_viot_para, 0x0, sizeof(str_ble_viot_para));
    
    return ret;
}
