#include "dev_iic.h"

static ENUM_GPIO_PIN s_scl_pin;
static ENUM_GPIO_PIN s_sda_pin;
static uint32_t      s_scl_mask;
static uint32_t      s_sda_mask;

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
void dev_sim_i2c_init(void)
{
    s_scl_pin = SOFT_I2C_SCL_PIN;
    s_sda_pin = SOFT_I2C_SDA_PIN;
    s_scl_mask = (1UL << s_scl_pin);
    s_sda_mask = (1UL << s_sda_pin);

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
bool dev_sim_i2c_write_reg(uint8_t reg_addr, uint8_t data)
{
    uint8_t addr_w = (IIC_DEVICE_ADDR << 1) | 0x00;  // 写方向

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
	if (!sim_i2c_write_byte(data)) {
		sim_i2c_stop();
		log_printf("write_data_fail\n");
		return false;
	}
    sim_i2c_stop();
    return true;
}

/* 读寄存器 */
bool dev_sim_i2c_read_reg(uint8_t reg_addr, uint8_t *data)
{
    uint8_t addr_w = (IIC_DEVICE_ADDR << 1) | 0x00;
    uint8_t addr_r = (IIC_DEVICE_ADDR << 1) | 0x01;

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
	*data = sim_i2c_read_byte(0);  // 最后一个发 NACK

    sim_i2c_stop();
    return true;
}
