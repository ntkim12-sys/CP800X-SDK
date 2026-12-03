#include "dev_iic.h"

static ENUM_GPIO_PIN s_scl_pin;
static ENUM_GPIO_PIN s_sda_pin;
static uint32_t      s_scl_mask;
static uint32_t      s_sda_mask;

/* -------- SCL 저수준 제어 (외부 풀업 없음) -------- */
static inline void scl_output_low(void)
{
    gpio_set_output(s_scl_mask,GPIO_LOW);
}

static inline void scl_release_high(void)
{
    // 버스를 놓고 입력 풀업으로 바꿔 내부 풀업 저항으로 High 로 올림
    gpio_set_input(s_scl_mask, GPIO_MODE_IN_PULL_UP);
    // 주의: gpio_set_input 은 내부에서 GPIO_OE 비트를 지움
}

/* -------- SDA 저수준 제어 (외부 풀업 없음) -------- */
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

/* 초기화 */
void dev_sim_i2c_init(void)
{
    s_scl_pin = SOFT_I2C_SCL_PIN;
    s_sda_pin = SOFT_I2C_SDA_PIN;
    s_scl_mask = (1UL << s_scl_pin);
    s_sda_mask = (1UL << s_sda_pin);

    // 처음에는 모두 놓아 내부 풀업이 동작
    scl_release_high();
    sda_release_high();
    delay_us(5);
}

/* 시작 조건 */
void sim_i2c_start(void)
{
    sda_release_high();
    delay_us(1);
    scl_release_high();
    delay_us(2);
    sda_output_low();          // SDA Low (SCL High 인 동안)
    delay_us(2);
    scl_output_low();          // SCL Low
    delay_us(1);
}

/* 정지 조건 */
void sim_i2c_stop(void)
{
    sda_output_low();
    delay_us(1);
    scl_release_high();        // SCL High
    delay_us(2);
    sda_release_high();        // SDA High (SCL High 인 동안)
    delay_us(2);
}

/* 바이트 송신 */
bool sim_i2c_write_byte(uint8_t byte)
{
    uint8_t bit;
    for (bit = 0; bit < 8; bit++) {
        if (byte & 0x80)
            sda_release_high();   // 내부 풀업으로 High
        else
            sda_output_low();
        byte <<= 1;
        delay_us(1);
        scl_release_high();       // SCL High, 슬레이브가 샘플링
        delay_us(2);
        scl_output_low();
        delay_us(1);
    }

    // SDA 를 놓고 ACK 읽기 준비
    sda_release_high();
    delay_us(1);
    scl_release_high();           // SCL 을 High 로 올려 ACK 읽기
    delay_us(2);
    uint8_t ack = sda_read();
    scl_output_low();
    delay_us(1);

    return (ack == GPIO_LOW);     // ACK 는 Low
}

/* 바이트 수신 */
uint8_t sim_i2c_read_byte(bool send_ack)
{
    uint8_t byte = 0;
    uint8_t bit;

    sda_release_high();           // SDA 를 놓고 수신 준비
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

    // 응답 비트 송신
    if (send_ack)
        sda_output_low();         // ACK: SDA Low
    else
        sda_release_high();       // NACK: SDA 놓음 (풀업으로 High)
    delay_us(1);
    scl_release_high();
    delay_us(2);
    scl_output_low();
    delay_us(1);
    sda_release_high();           // SDA 놓음

    return byte;
}

/* 레지스터 쓰기 */
bool dev_sim_i2c_write_reg(uint8_t reg_addr, uint8_t data)
{
    uint8_t addr_w = (IIC_DEVICE_ADDR << 1) | 0x00;  // 쓰기 방향

    sim_i2c_start();
    if (!sim_i2c_write_byte(addr_w)) {
        sim_i2c_stop();
		log_printf("write_addr_w_fail\n");
        return false;
    }
    // 레지스터 주소 송신
    if (!sim_i2c_write_byte(reg_addr)) {
        sim_i2c_stop();
		log_printf("write_reg_addr_fail\n");
        return false;
    }
    // 데이터 송신
	if (!sim_i2c_write_byte(data)) {
		sim_i2c_stop();
		log_printf("write_data_fail\n");
		return false;
	}
    sim_i2c_stop();
    return true;
}

/* 레지스터 읽기 */
bool dev_sim_i2c_read_reg(uint8_t reg_addr, uint8_t *data)
{
    uint8_t addr_w = (IIC_DEVICE_ADDR << 1) | 0x00;
    uint8_t addr_r = (IIC_DEVICE_ADDR << 1) | 0x01;

    // Step1: 레지스터 주소 쓰기 (쓰기 방향)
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

    // Step2: 리스타트 (또는 정지 후 시작), 읽기 방향으로 전환
    // 여기서는 "정지 → 다시 시작" 방식 (간단하고 안정적)
    //sim_i2c_stop();
    sim_i2c_start();

    if (!sim_i2c_write_byte(addr_r)) {
        sim_i2c_stop();
		log_printf("r_write_addr_r_fail\n");
        return false;
    }

    // Step3: 데이터 읽기
	*data = sim_i2c_read_byte(0);  // 마지막 바이트는 NACK 송신

    sim_i2c_stop();
    return true;
}
