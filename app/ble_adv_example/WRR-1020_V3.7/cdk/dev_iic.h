#ifndef __DEV_IIC_H__
#define __DEV_IIC_H__

#include "include.h"
#include "driver_iic.h"
#include "driver_gpio.h"
#include "driver_clkcal.h"
#include "driver_gpadc.h"

/******************** IIC相关宏定义 ********************/
#define IIC_DEVICE_ADDR            0x28     // I2C从设备地址（7位地址格式）

// ==============================
// 【你自己改引脚】
// ==============================
#define SOFT_I2C_SDA_PIN    GPIO_PIN19
#define SOFT_I2C_SCL_PIN    GPIO_PIN20

void dev_sim_i2c_init(void);
void dev_iic_deinit(void);
bool dev_sim_i2c_write_reg(uint8_t reg_addr, uint8_t data);
bool dev_sim_i2c_read_reg(uint8_t reg_addr, uint8_t *data);

//void soft_iic_init(void);
//void soft_iic_start(void);
//void soft_iic_stop(void);
//void soft_iic_write_reg(uint8_t reg, uint8_t val);

#endif
