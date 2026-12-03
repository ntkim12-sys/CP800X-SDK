/*************************************************************************************************
 * @file       app_main.c
 * @author     BLE Group
 * @brief      I2C主设备测试程序
 * @version    1.0.1
 * @date       2025-02-26
 * 
 * @copyright Copyright (c) 2024, CHIP PUMP Microelectronics.
                 All rights reserved.
 * 
 ************************************************************************************************/
#include "include.h"
#include "driver_iic.h"
#include "driver_gpio.h"
#include "driver_gpadc.h"

#define IIC_DEVICE_ADDR            0x28     // I2C从设备地址（7位地址格式）

/**
 * @file    sim_i2c.c
 * @brief   软件模拟I2C（支持无外部上拉，使用内部上拉电阻）
 */

#include "driver_gpio.h"
#include "mcu_reg_def.h"   // 需要访问 GPIO_INOUT 寄存器以配置 OE

static ENUM_GPIO_PIN s_scl_pin;
static ENUM_GPIO_PIN s_sda_pin;
static uint32_t      s_scl_mask;
static uint32_t      s_sda_mask;

/* 微秒延时（需根据实际主频校准） */
static void delay_us1(uint32_t us)
{
    DELAY_US(us);
}

/* -------- SCL 底层控制（无外部上拉）-------- */
static inline void scl_output_low(void)
{
    gpio_set_output(s_scl_mask,GPIO_LOW);
}

static inline void scl_release_high(void)
{
    // 释放总线，切换为输入上拉，利用内部上拉电阻拉高
    gpio_set_input(s_scl_mask, GPIO_MODE_IN_PULL_UP);
    // 注意：gpio_set_input 内部会清除 GPIO_OE 位
}

/* -------- SDA 底层控制（无外部上拉）-------- */
static inline void sda_output_low(void)
{
	gpio_set_output(s_sda_mask,GPIO_LOW);
}

static inline void sda_release_high(void)
{
    gpio_set_input(s_sda_mask, GPIO_MODE_IN_PULL_UP);
}

static inline uint8_t sda_read(void)
{
    return gpio_read_bits(s_sda_mask);
}

/* 初始化 */
void sim_i2c_init(ENUM_GPIO_PIN scl_pin, ENUM_GPIO_PIN sda_pin)
{
    s_scl_pin = scl_pin;
    s_sda_pin = sda_pin;
    s_scl_mask = (1UL << scl_pin);
    s_sda_mask = (1UL << sda_pin);

    // 初始都释放，内部上拉生效
    scl_release_high();
    sda_release_high();
    delay_us(5);
}

/* 起始条件 */
void sim_i2c_start(void)
{
    sda_release_high();
    delay_us(1);
    scl_release_high();
    delay_us(2);
    sda_output_low();          // SDA 拉低（SCL 高时）
    delay_us(2);
    scl_output_low();          // SCL 拉低
    delay_us(1);
}

/* 停止条件 */
void sim_i2c_stop(void)
{
    sda_output_low();
    delay_us(1);
    scl_release_high();        // SCL 高
    delay_us(2);
    sda_release_high();        // SDA 高（SCL 高时）
    delay_us(2);
}

/* 发送字节 */
bool sim_i2c_write_byte(uint8_t byte)
{
    uint8_t bit;
    for (bit = 0; bit < 8; bit++) {
        if (byte & 0x80)
            sda_release_high();   // 由内部上拉拉高
        else
            sda_output_low();
        byte <<= 1;
        delay_us(1);
        scl_release_high();       // SCL 高，从机采样
        delay_us(2);
        scl_output_low();
        delay_us(1);
    }

    // 释放 SDA，准备读 ACK
    sda_release_high();
    delay_us(1);
    scl_release_high();           // 拉高 SCL 读取 ACK
    delay_us(2);
    uint8_t ack = sda_read();
    scl_output_low();
    delay_us(1);

    return (ack == GPIO_LOW);     // ACK 为低
}

/* 接收字节 */
uint8_t sim_i2c_read_byte(bool send_ack)
{
    uint8_t byte = 0;
    uint8_t bit;

    sda_release_high();           // 释放 SDA，准备接收
    delay_us(1);

    for (bit = 0; bit < 8; bit++) {
        scl_release_high();
        delay_us(2);
        if (sda_read() == GPIO_HIGH)
            byte = (byte << 1) | 0x01;
        else
            byte <<= 1;
        scl_output_low();
        delay_us(1);
    }

    // 发送应答位
    if (send_ack)
        sda_output_low();         // ACK：拉低 SDA
    else
        sda_release_high();       // NACK：释放 SDA（由上拉拉高）
    delay_us(1);
    scl_release_high();
    delay_us(2);
    scl_output_low();
    delay_us(1);
    sda_release_high();           // 释放 SDA

    return byte;
}

/* 写寄存器 */
bool sim_i2c_write_reg(uint8_t dev_addr, uint8_t reg_addr,
                        const uint8_t *data, uint16_t len)
{
    uint8_t addr_w = (dev_addr) | 0x00;  // 写方向

    sim_i2c_start();
    if (!sim_i2c_write_byte(addr_w)) {
        sim_i2c_stop();
		log_printf("write_addr_w_fail\n");
        return false;
    }
    // 发送寄存器地址
    if (!sim_i2c_write_byte(reg_addr)) {
        sim_i2c_stop();
		log_printf("write_reg_addr_fail\n");
        return false;
    }
    // 发送数据
    for (uint16_t i = 0; i < len; i++) {
        if (!sim_i2c_write_byte(data[i])) {
            sim_i2c_stop();
			log_printf("write_data_fail\n");
            return false;
        }
    }
    sim_i2c_stop();
    return true;
}

/* 读寄存器 */
bool sim_i2c_read_reg(uint8_t dev_addr, uint8_t reg_addr,
                       uint8_t *data, uint16_t len)
{
    uint8_t addr_w = (dev_addr) | 0x00;
    uint8_t addr_r = (dev_addr) | 0x01;

    // Step1: 写寄存器地址（写方向）
    sim_i2c_start();
    if (!sim_i2c_write_byte(addr_w)) {
        sim_i2c_stop();
		log_printf("r_write_addr_w_fail\n");
        return false;
    }
    if (!sim_i2c_write_byte(reg_addr)) {
        sim_i2c_stop();
		log_printf("r_write_reg_addr_fail\n");
        return false;
    }

    // Step2: 重启（或先停止再起始），改为读方向
    // 这里采用“停止 → 重新起始”的方式（简单可靠）
    //sim_i2c_stop();
    sim_i2c_start();

    if (!sim_i2c_write_byte(addr_r)) {
        sim_i2c_stop();
		log_printf("r_write_addr_r_fail\n");
        return false;
    }

    // Step3: 读取数据
    for (uint16_t i = 0; i < len; i++) {
        bool last = (i == len - 1);
        data[i] = sim_i2c_read_byte(!last);  // 最后一个发 NACK
    }

    sim_i2c_stop();
    return true;
}
/**
  * @brief  I2C通信测试函数
  * @note   实现I2C主设备的读写测试功能，包含数据递增写入和回读验证
  * @param  无
  * @retval 无
  */
void iic_test(void)
{
//		*(volatile uint32_t*)(0x4008000c) &= 0xffffeffe;
		
	// 1. 初始化软件模拟I2C
	sim_i2c_init(GPIO_PIN20, GPIO_PIN19);
	
	//--------------------------------------------------------		
	DELAY_MS(10);

	//--------------------------------------------------------		
	#ifdef FUNC_RANDOM_VCO						        // 使能随机中心频率
	AT10L4LDB_RANDOM_VCO_SET();          //该函数会执行10L4LDB soft Reset
	#endif                                    //   
	//--------------------------------------------------------		

	uint8_t data = 0;
	data = 0x00;
	sim_i2c_write_reg(0x50, 0x00, &data, 1);
	data = 0x01;
	sim_i2c_write_reg(0x50, 0x00, &data, 1);
	data = 0x43;
	sim_i2c_write_reg(0x50, 0x60, &data, 1);
    
    while(1)  							    
    {		   
        delay_ms(1000);    		    
		// 3. 读取寄存器校验
		uint8_t val;
		sim_i2c_read_reg(0x50, 0x60, &val, 1);
		log_printf("val:%d\n", val);
    }
}

/**
  * @brief  应用程序主函数
  * @note   系统启动后首先执行的函数，初始化测试程序
  * @param  无
  * @retval 程序执行状态（0表示正常）
  */
int app_main(void)
{
     WDT_DIS();
    // 启动I2C测试程序
	iic_test();  
	
    return 0;
}