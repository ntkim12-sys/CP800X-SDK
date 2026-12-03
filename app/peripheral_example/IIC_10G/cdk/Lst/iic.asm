
.//Obj/iic.elf:     file format elf32-littleriscv


Disassembly of section .text:

10000000 <reset_handler>:
10000000:	00000093          	li	ra,0
10000004:	8106                	mv	sp,ra
10000006:	8186                	mv	gp,ra
10000008:	8206                	mv	tp,ra
1000000a:	8286                	mv	t0,ra
1000000c:	8306                	mv	t1,ra
1000000e:	8386                	mv	t2,ra
10000010:	8406                	mv	s0,ra
10000012:	8486                	mv	s1,ra
10000014:	8506                	mv	a0,ra
10000016:	8586                	mv	a1,ra
10000018:	8606                	mv	a2,ra
1000001a:	8686                	mv	a3,ra
1000001c:	8706                	mv	a4,ra
1000001e:	8786                	mv	a5,ra
10000020:	00000517          	auipc	a0,0x0
10000024:	06050513          	addi	a0,a0,96 # 10000080 <trap_handler>
10000028:	00356513          	ori	a0,a0,3
1000002c:	30551073          	csrw	mtvec,a0
10000030:	10000517          	auipc	a0,0x10000
10000034:	fd050513          	addi	a0,a0,-48 # 20000000 <__VECTOR_TABLE>
10000038:	30751073          	csrw	mtvt,a0
1000003c:	10004117          	auipc	sp,0x10004
10000040:	fc410113          	addi	sp,sp,-60 # 20004000 <__StackTop>
10000044:	34011073          	csrw	mscratch,sp
10000048:	23b000ef          	jal	10000a82 <sys_entry>

1000004c <__exit>:
1000004c:	a001                	j	1000004c <__exit>
1000004e:	00000013          	nop
10000052:	00000013          	nop
10000056:	00000013          	nop
1000005a:	00000013          	nop
1000005e:	00000013          	nop
10000062:	00000013          	nop
10000066:	00000013          	nop
1000006a:	00000013          	nop
1000006e:	00000013          	nop
10000072:	00000013          	nop
10000076:	00000013          	nop
1000007a:	00000013          	nop
1000007e:	0001                	nop

10000080 <trap_handler>:
10000080:	30047573          	csrrci	a0,mstatus,8

10000084 <__deadloop>:
10000084:	a001                	j	10000084 <__deadloop>
10000086:	30200073          	mret
	...

100000b4 <main>:
#include "include.h"
 
int app_main(void);

int main(void)
{
100000b4:	1171                	addi	sp,sp,-4
100000b6:	c006                	sw	ra,0(sp)
#if(LOG_ENABLE)
	log_dbg_init();
100000b8:	25a9                	jal	10000702 <log_dbg_init>
	
	log_printf("SDK_VERSION:%x \n",SDK_VERSION);
100000ba:	65c1                	lui	a1,0x10
100000bc:	10001537          	lui	a0,0x10001
100000c0:	10158593          	addi	a1,a1,257 # 10101 <__RAM_SIZE+0xc101>
100000c4:	fa050513          	addi	a0,a0,-96 # 10000fa0 <otp_apply_cfg+0x86>
100000c8:	2db1                	jal	10000724 <log_printf>
	log_printf("SDK_DATE:%x \n",SDK_DATE);
100000ca:	202605b7          	lui	a1,0x20260
100000ce:	10001537          	lui	a0,0x10001
100000d2:	61758593          	addi	a1,a1,1559 # 20260617 <__StackTop+0x25c617>
100000d6:	fb450513          	addi	a0,a0,-76 # 10000fb4 <otp_apply_cfg+0x9a>
100000da:	25a9                	jal	10000724 <log_printf>
#endif
	
	//app
	app_main();
100000dc:	26a5                	jal	10000444 <app_main>

    return 0;
100000de:	4082                	lw	ra,0(sp)
100000e0:	4501                	li	a0,0
100000e2:	0111                	addi	sp,sp,4
100000e4:	8082                	ret

100000e6 <scl_release_high>:
}

static inline void scl_release_high(void)
{
    // 释放总线，切换为输入上拉，利用内部上拉电阻拉高
    gpio_set_input(s_scl_mask, GPIO_MODE_IN_PULL_UP);
100000e6:	200007b7          	lui	a5,0x20000
100000ea:	1607a503          	lw	a0,352(a5) # 20000160 <s_scl_mask>
100000ee:	02000593          	li	a1,32
100000f2:	6ce0006f          	j	100007c0 <gpio_set_input>

100000f6 <sda_release_high>:
	gpio_set_output(s_sda_mask,GPIO_LOW);
}

static inline void sda_release_high(void)
{
    gpio_set_input(s_sda_mask, GPIO_MODE_IN_PULL_UP);
100000f6:	200007b7          	lui	a5,0x20000
100000fa:	15c7a503          	lw	a0,348(a5) # 2000015c <s_sda_mask>
100000fe:	02000593          	li	a1,32
10000102:	6be0006f          	j	100007c0 <gpio_set_input>

10000106 <sda_output_low>:
	gpio_set_output(s_sda_mask,GPIO_LOW);
10000106:	200007b7          	lui	a5,0x20000
1000010a:	15c7a503          	lw	a0,348(a5) # 2000015c <s_sda_mask>
1000010e:	4581                	li	a1,0
10000110:	6620006f          	j	10000772 <gpio_set_output>

10000114 <scl_output_low>:
    gpio_set_output(s_scl_mask,GPIO_LOW);
10000114:	200007b7          	lui	a5,0x20000
10000118:	1607a503          	lw	a0,352(a5) # 20000160 <s_scl_mask>
1000011c:	4581                	li	a1,0
1000011e:	6540006f          	j	10000772 <gpio_set_output>

10000122 <sim_i2c_init>:
/* 初始化 */
void sim_i2c_init(ENUM_GPIO_PIN scl_pin, ENUM_GPIO_PIN sda_pin)
{
    s_scl_pin = scl_pin;
    s_sda_pin = sda_pin;
    s_scl_mask = (1UL << scl_pin);
10000122:	4785                	li	a5,1
10000124:	00a79533          	sll	a0,a5,a0
10000128:	20000737          	lui	a4,0x20000
{
1000012c:	1171                	addi	sp,sp,-4
    s_sda_mask = (1UL << sda_pin);
1000012e:	00b797b3          	sll	a5,a5,a1
    s_scl_mask = (1UL << scl_pin);
10000132:	16a72023          	sw	a0,352(a4) # 20000160 <s_scl_mask>
    s_sda_mask = (1UL << sda_pin);
10000136:	20000737          	lui	a4,0x20000
{
1000013a:	c006                	sw	ra,0(sp)
    s_sda_mask = (1UL << sda_pin);
1000013c:	14f72e23          	sw	a5,348(a4) # 2000015c <s_sda_mask>

    // 初始都释放，内部上拉生效
    scl_release_high();
10000140:	375d                	jal	100000e6 <scl_release_high>
    sda_release_high();
10000142:	3f55                	jal	100000f6 <sda_release_high>
    delay_us(5);
}
10000144:	4082                	lw	ra,0(sp)
    delay_us(5);
10000146:	4515                	li	a0,5
}
10000148:	0111                	addi	sp,sp,4
    delay_us(5);
1000014a:	10000317          	auipc	t1,0x10000
1000014e:	fde30067          	jr	-34(t1) # 20000128 <delay_us>

10000152 <sim_i2c_start>:

/* 起始条件 */
void sim_i2c_start(void)
{
10000152:	1171                	addi	sp,sp,-4
10000154:	c006                	sw	ra,0(sp)
    sda_release_high();
10000156:	3745                	jal	100000f6 <sda_release_high>
    delay_us(1);
10000158:	4505                	li	a0,1
1000015a:	10000097          	auipc	ra,0x10000
1000015e:	fce080e7          	jalr	-50(ra) # 20000128 <delay_us>
    scl_release_high();
10000162:	3751                	jal	100000e6 <scl_release_high>
    delay_us(2);
10000164:	4509                	li	a0,2
10000166:	10000097          	auipc	ra,0x10000
1000016a:	fc2080e7          	jalr	-62(ra) # 20000128 <delay_us>
    sda_output_low();          // SDA 拉低（SCL 高时）
1000016e:	3f61                	jal	10000106 <sda_output_low>
    delay_us(2);
10000170:	4509                	li	a0,2
10000172:	10000097          	auipc	ra,0x10000
10000176:	fb6080e7          	jalr	-74(ra) # 20000128 <delay_us>
    scl_output_low();          // SCL 拉低
1000017a:	3f69                	jal	10000114 <scl_output_low>
    delay_us(1);
}
1000017c:	4082                	lw	ra,0(sp)
    delay_us(1);
1000017e:	4505                	li	a0,1
}
10000180:	0111                	addi	sp,sp,4
    delay_us(1);
10000182:	10000317          	auipc	t1,0x10000
10000186:	fa630067          	jr	-90(t1) # 20000128 <delay_us>

1000018a <sim_i2c_stop>:

/* 停止条件 */
void sim_i2c_stop(void)
{
1000018a:	1171                	addi	sp,sp,-4
1000018c:	c006                	sw	ra,0(sp)
    sda_output_low();
1000018e:	3fa5                	jal	10000106 <sda_output_low>
    delay_us(1);
10000190:	4505                	li	a0,1
10000192:	10000097          	auipc	ra,0x10000
10000196:	f96080e7          	jalr	-106(ra) # 20000128 <delay_us>
    scl_release_high();        // SCL 高
1000019a:	37b1                	jal	100000e6 <scl_release_high>
    delay_us(2);
1000019c:	4509                	li	a0,2
1000019e:	10000097          	auipc	ra,0x10000
100001a2:	f8a080e7          	jalr	-118(ra) # 20000128 <delay_us>
    sda_release_high();        // SDA 高（SCL 高时）
100001a6:	3f81                	jal	100000f6 <sda_release_high>
    delay_us(2);
}
100001a8:	4082                	lw	ra,0(sp)
    delay_us(2);
100001aa:	4509                	li	a0,2
}
100001ac:	0111                	addi	sp,sp,4
    delay_us(2);
100001ae:	10000317          	auipc	t1,0x10000
100001b2:	f7a30067          	jr	-134(t1) # 20000128 <delay_us>

100001b6 <sim_i2c_write_byte>:

/* 发送字节 */
bool sim_i2c_write_byte(uint8_t byte)
{
100001b6:	1151                	addi	sp,sp,-12
100001b8:	c222                	sw	s0,4(sp)
100001ba:	c026                	sw	s1,0(sp)
100001bc:	c406                	sw	ra,8(sp)
100001be:	842a                	mv	s0,a0
    uint8_t bit;
    for (bit = 0; bit < 8; bit++) {
100001c0:	4481                	li	s1,0
        if (byte & 0x80)
100001c2:	01841793          	slli	a5,s0,0x18
100001c6:	87e1                	srai	a5,a5,0x18
100001c8:	0607dc63          	bgez	a5,10000240 <sim_i2c_write_byte+0x8a>
            sda_release_high();   // 由内部上拉拉高
100001cc:	372d                	jal	100000f6 <sda_release_high>
        else
            sda_output_low();
        byte <<= 1;
        delay_us(1);
100001ce:	4505                	li	a0,1
100001d0:	10000097          	auipc	ra,0x10000
100001d4:	f58080e7          	jalr	-168(ra) # 20000128 <delay_us>
        scl_release_high();       // SCL 高，从机采样
100001d8:	3739                	jal	100000e6 <scl_release_high>
        delay_us(2);
100001da:	4509                	li	a0,2
100001dc:	10000097          	auipc	ra,0x10000
100001e0:	f4c080e7          	jalr	-180(ra) # 20000128 <delay_us>
        scl_output_low();
100001e4:	3f05                	jal	10000114 <scl_output_low>
        delay_us(1);
100001e6:	4505                	li	a0,1
100001e8:	10000097          	auipc	ra,0x10000
100001ec:	f40080e7          	jalr	-192(ra) # 20000128 <delay_us>
    for (bit = 0; bit < 8; bit++) {
100001f0:	0485                	addi	s1,s1,1
        byte <<= 1;
100001f2:	0406                	slli	s0,s0,0x1
    for (bit = 0; bit < 8; bit++) {
100001f4:	0ff4f493          	zext.b	s1,s1
100001f8:	47a1                	li	a5,8
        byte <<= 1;
100001fa:	0ff47413          	zext.b	s0,s0
    for (bit = 0; bit < 8; bit++) {
100001fe:	fcf492e3          	bne	s1,a5,100001c2 <sim_i2c_write_byte+0xc>
    }

    // 释放 SDA，准备读 ACK
    sda_release_high();
10000202:	3dd5                	jal	100000f6 <sda_release_high>
    delay_us(1);
10000204:	4505                	li	a0,1
10000206:	10000097          	auipc	ra,0x10000
1000020a:	f22080e7          	jalr	-222(ra) # 20000128 <delay_us>
    scl_release_high();           // 拉高 SCL 读取 ACK
1000020e:	3de1                	jal	100000e6 <scl_release_high>
    delay_us(2);
10000210:	4509                	li	a0,2
10000212:	10000097          	auipc	ra,0x10000
10000216:	f16080e7          	jalr	-234(ra) # 20000128 <delay_us>
    return gpio_read_bits(s_sda_mask);
1000021a:	200007b7          	lui	a5,0x20000
1000021e:	15c7a503          	lw	a0,348(a5) # 2000015c <s_sda_mask>
10000222:	23c5                	jal	10000802 <gpio_read_bits>
10000224:	842a                	mv	s0,a0
    uint8_t ack = sda_read();
    scl_output_low();
10000226:	35fd                	jal	10000114 <scl_output_low>
    delay_us(1);
10000228:	4505                	li	a0,1
1000022a:	10000097          	auipc	ra,0x10000
1000022e:	efe080e7          	jalr	-258(ra) # 20000128 <delay_us>

    return (ack == GPIO_LOW);     // ACK 为低
}
10000232:	40a2                	lw	ra,8(sp)
10000234:	00143513          	seqz	a0,s0
10000238:	4412                	lw	s0,4(sp)
1000023a:	4482                	lw	s1,0(sp)
1000023c:	0131                	addi	sp,sp,12
1000023e:	8082                	ret
            sda_output_low();
10000240:	35d9                	jal	10000106 <sda_output_low>
10000242:	b771                	j	100001ce <sim_i2c_write_byte+0x18>

10000244 <sim_i2c_read_byte>:

/* 接收字节 */
uint8_t sim_i2c_read_byte(bool send_ack)
{
10000244:	1141                	addi	sp,sp,-16
10000246:	c606                	sw	ra,12(sp)
10000248:	c422                	sw	s0,8(sp)
1000024a:	c226                	sw	s1,4(sp)
1000024c:	c02a                	sw	a0,0(sp)
    uint8_t byte = 0;
    uint8_t bit;

    sda_release_high();           // 释放 SDA，准备接收
1000024e:	3565                	jal	100000f6 <sda_release_high>
    delay_us(1);
10000250:	4505                	li	a0,1
10000252:	10000097          	auipc	ra,0x10000
10000256:	ed6080e7          	jalr	-298(ra) # 20000128 <delay_us>

    for (bit = 0; bit < 8; bit++) {
1000025a:	4481                	li	s1,0
    uint8_t byte = 0;
1000025c:	4401                	li	s0,0
        scl_release_high();
1000025e:	3561                	jal	100000e6 <scl_release_high>
        delay_us(2);
10000260:	4509                	li	a0,2
10000262:	10000097          	auipc	ra,0x10000
10000266:	ec6080e7          	jalr	-314(ra) # 20000128 <delay_us>
    return gpio_read_bits(s_sda_mask);
1000026a:	20000737          	lui	a4,0x20000
1000026e:	15c72503          	lw	a0,348(a4) # 2000015c <s_sda_mask>
10000272:	2b41                	jal	10000802 <gpio_read_bits>
10000274:	00141713          	slli	a4,s0,0x1
        if (sda_read() == GPIO_HIGH)
10000278:	4685                	li	a3,1
            byte = (byte << 1) | 0x01;
        else
            byte <<= 1;
1000027a:	0ff77413          	zext.b	s0,a4
        if (sda_read() == GPIO_HIGH)
1000027e:	00d51563          	bne	a0,a3,10000288 <sim_i2c_read_byte+0x44>
            byte = (byte << 1) | 0x01;
10000282:	8f55                	or	a4,a4,a3
10000284:	0ff77413          	zext.b	s0,a4
        scl_output_low();
10000288:	3571                	jal	10000114 <scl_output_low>
        delay_us(1);
1000028a:	4505                	li	a0,1
1000028c:	10000097          	auipc	ra,0x10000
10000290:	e9c080e7          	jalr	-356(ra) # 20000128 <delay_us>
    for (bit = 0; bit < 8; bit++) {
10000294:	00148793          	addi	a5,s1,1
10000298:	0ff7f493          	zext.b	s1,a5
1000029c:	4721                	li	a4,8
1000029e:	fce490e3          	bne	s1,a4,1000025e <sim_i2c_read_byte+0x1a>
    }

    // 发送应答位
    if (send_ack)
100002a2:	4782                	lw	a5,0(sp)
100002a4:	cb95                	beqz	a5,100002d8 <sim_i2c_read_byte+0x94>
        sda_output_low();         // ACK：拉低 SDA
100002a6:	3585                	jal	10000106 <sda_output_low>
    else
        sda_release_high();       // NACK：释放 SDA（由上拉拉高）
    delay_us(1);
100002a8:	4505                	li	a0,1
100002aa:	10000097          	auipc	ra,0x10000
100002ae:	e7e080e7          	jalr	-386(ra) # 20000128 <delay_us>
    scl_release_high();
100002b2:	3d15                	jal	100000e6 <scl_release_high>
    delay_us(2);
100002b4:	4509                	li	a0,2
100002b6:	10000097          	auipc	ra,0x10000
100002ba:	e72080e7          	jalr	-398(ra) # 20000128 <delay_us>
    scl_output_low();
100002be:	3d99                	jal	10000114 <scl_output_low>
    delay_us(1);
100002c0:	4505                	li	a0,1
100002c2:	10000097          	auipc	ra,0x10000
100002c6:	e66080e7          	jalr	-410(ra) # 20000128 <delay_us>
    sda_release_high();           // 释放 SDA
100002ca:	3535                	jal	100000f6 <sda_release_high>

    return byte;
}
100002cc:	40b2                	lw	ra,12(sp)
100002ce:	8522                	mv	a0,s0
100002d0:	4422                	lw	s0,8(sp)
100002d2:	4492                	lw	s1,4(sp)
100002d4:	0141                	addi	sp,sp,16
100002d6:	8082                	ret
        sda_release_high();       // NACK：释放 SDA（由上拉拉高）
100002d8:	3d39                	jal	100000f6 <sda_release_high>
100002da:	b7f9                	j	100002a8 <sim_i2c_read_byte+0x64>

100002dc <sim_i2c_write_reg>:

/* 写寄存器 */
bool sim_i2c_write_reg(uint8_t dev_addr, uint8_t reg_addr,
                        const uint8_t *data, uint16_t len)
{
100002dc:	1131                	addi	sp,sp,-20
100002de:	c622                	sw	s0,12(sp)
100002e0:	c426                	sw	s1,8(sp)
100002e2:	c806                	sw	ra,16(sp)
100002e4:	c22a                	sw	a0,4(sp)
100002e6:	84ae                	mv	s1,a1
100002e8:	8432                	mv	s0,a2
100002ea:	c036                	sw	a3,0(sp)
    uint8_t addr_w = (dev_addr) | 0x00;  // 写方向

    sim_i2c_start();
100002ec:	359d                	jal	10000152 <sim_i2c_start>
    if (!sim_i2c_write_byte(addr_w)) {
100002ee:	4512                	lw	a0,4(sp)
100002f0:	35d9                	jal	100001b6 <sim_i2c_write_byte>
100002f2:	ed11                	bnez	a0,1000030e <sim_i2c_write_reg+0x32>
        sim_i2c_stop();
100002f4:	3d59                	jal	1000018a <sim_i2c_stop>
		log_printf("write_addr_w_fail\n");
100002f6:	10001537          	lui	a0,0x10001
100002fa:	fc450513          	addi	a0,a0,-60 # 10000fc4 <otp_apply_cfg+0xaa>
        return false;
    }
    // 发送寄存器地址
    if (!sim_i2c_write_byte(reg_addr)) {
        sim_i2c_stop();
		log_printf("write_reg_addr_fail\n");
100002fe:	211d                	jal	10000724 <log_printf>
        return false;
10000300:	4481                	li	s1,0
            return false;
        }
    }
    sim_i2c_stop();
    return true;
}
10000302:	40c2                	lw	ra,16(sp)
10000304:	4432                	lw	s0,12(sp)
10000306:	8526                	mv	a0,s1
10000308:	44a2                	lw	s1,8(sp)
1000030a:	0151                	addi	sp,sp,20
1000030c:	8082                	ret
    if (!sim_i2c_write_byte(reg_addr)) {
1000030e:	8526                	mv	a0,s1
10000310:	355d                	jal	100001b6 <sim_i2c_write_byte>
10000312:	84aa                	mv	s1,a0
10000314:	c519                	beqz	a0,10000322 <sim_i2c_write_reg+0x46>
10000316:	4782                	lw	a5,0(sp)
10000318:	97a2                	add	a5,a5,s0
    for (uint16_t i = 0; i < len; i++) {
1000031a:	00f41a63          	bne	s0,a5,1000032e <sim_i2c_write_reg+0x52>
    sim_i2c_stop();
1000031e:	35b5                	jal	1000018a <sim_i2c_stop>
    return true;
10000320:	b7cd                	j	10000302 <sim_i2c_write_reg+0x26>
        sim_i2c_stop();
10000322:	35a5                	jal	1000018a <sim_i2c_stop>
		log_printf("write_reg_addr_fail\n");
10000324:	10001537          	lui	a0,0x10001
10000328:	fd850513          	addi	a0,a0,-40 # 10000fd8 <otp_apply_cfg+0xbe>
1000032c:	bfc9                	j	100002fe <sim_i2c_write_reg+0x22>
        if (!sim_i2c_write_byte(data[i])) {
1000032e:	00044503          	lbu	a0,0(s0)
10000332:	c03e                	sw	a5,0(sp)
10000334:	0405                	addi	s0,s0,1
10000336:	3541                	jal	100001b6 <sim_i2c_write_byte>
10000338:	4782                	lw	a5,0(sp)
1000033a:	f165                	bnez	a0,1000031a <sim_i2c_write_reg+0x3e>
            sim_i2c_stop();
1000033c:	35b9                	jal	1000018a <sim_i2c_stop>
			log_printf("write_data_fail\n");
1000033e:	10001537          	lui	a0,0x10001
10000342:	ff050513          	addi	a0,a0,-16 # 10000ff0 <otp_apply_cfg+0xd6>
10000346:	bf65                	j	100002fe <sim_i2c_write_reg+0x22>

10000348 <sim_i2c_read_reg>:

/* 读寄存器 */
bool sim_i2c_read_reg(uint8_t dev_addr, uint8_t reg_addr,
                       uint8_t *data, uint16_t len)
{
10000348:	1131                	addi	sp,sp,-20
1000034a:	c622                	sw	s0,12(sp)
1000034c:	c426                	sw	s1,8(sp)
1000034e:	c806                	sw	ra,16(sp)
10000350:	842a                	mv	s0,a0
10000352:	84ae                	mv	s1,a1
10000354:	c232                	sw	a2,4(sp)
10000356:	c036                	sw	a3,0(sp)
    uint8_t addr_w = (dev_addr) | 0x00;
    uint8_t addr_r = (dev_addr) | 0x01;

    // Step1: 写寄存器地址（写方向）
    sim_i2c_start();
10000358:	3bed                	jal	10000152 <sim_i2c_start>
    if (!sim_i2c_write_byte(addr_w)) {
1000035a:	8522                	mv	a0,s0
1000035c:	3da9                	jal	100001b6 <sim_i2c_write_byte>
1000035e:	ed11                	bnez	a0,1000037a <sim_i2c_read_reg+0x32>
        sim_i2c_stop();
10000360:	352d                	jal	1000018a <sim_i2c_stop>
		log_printf("r_write_addr_w_fail\n");
10000362:	10001537          	lui	a0,0x10001
10000366:	00450513          	addi	a0,a0,4 # 10001004 <otp_apply_cfg+0xea>
        return false;
    }
    if (!sim_i2c_write_byte(reg_addr)) {
        sim_i2c_stop();
		log_printf("r_write_reg_addr_fail\n");
1000036a:	2e6d                	jal	10000724 <log_printf>
        return false;
1000036c:	4401                	li	s0,0
        data[i] = sim_i2c_read_byte(!last);  // 最后一个发 NACK
    }

    sim_i2c_stop();
    return true;
}
1000036e:	40c2                	lw	ra,16(sp)
10000370:	8522                	mv	a0,s0
10000372:	4432                	lw	s0,12(sp)
10000374:	44a2                	lw	s1,8(sp)
10000376:	0151                	addi	sp,sp,20
10000378:	8082                	ret
    if (!sim_i2c_write_byte(reg_addr)) {
1000037a:	8526                	mv	a0,s1
1000037c:	3d2d                	jal	100001b6 <sim_i2c_write_byte>
1000037e:	e519                	bnez	a0,1000038c <sim_i2c_read_reg+0x44>
        sim_i2c_stop();
10000380:	3529                	jal	1000018a <sim_i2c_stop>
		log_printf("r_write_reg_addr_fail\n");
10000382:	10001537          	lui	a0,0x10001
10000386:	01c50513          	addi	a0,a0,28 # 1000101c <otp_apply_cfg+0x102>
1000038a:	b7c5                	j	1000036a <sim_i2c_read_reg+0x22>
    sim_i2c_start();
1000038c:	33d9                	jal	10000152 <sim_i2c_start>
    if (!sim_i2c_write_byte(addr_r)) {
1000038e:	00146513          	ori	a0,s0,1
10000392:	3515                	jal	100001b6 <sim_i2c_write_byte>
10000394:	842a                	mv	s0,a0
10000396:	4481                	li	s1,0
10000398:	e11d                	bnez	a0,100003be <sim_i2c_read_reg+0x76>
        sim_i2c_stop();
1000039a:	3bc5                	jal	1000018a <sim_i2c_stop>
		log_printf("r_write_addr_r_fail\n");
1000039c:	10001537          	lui	a0,0x10001
100003a0:	03450513          	addi	a0,a0,52 # 10001034 <otp_apply_cfg+0x11a>
100003a4:	b7d9                	j	1000036a <sim_i2c_read_reg+0x22>
        bool last = (i == len - 1);
100003a6:	4782                	lw	a5,0(sp)
100003a8:	fff78513          	addi	a0,a5,-1
        data[i] = sim_i2c_read_byte(!last);  // 最后一个发 NACK
100003ac:	8d05                	sub	a0,a0,s1
100003ae:	00a03533          	snez	a0,a0
100003b2:	3d49                	jal	10000244 <sim_i2c_read_byte>
100003b4:	4792                	lw	a5,4(sp)
100003b6:	97a6                	add	a5,a5,s1
100003b8:	00a78023          	sb	a0,0(a5)
    for (uint16_t i = 0; i < len; i++) {
100003bc:	0485                	addi	s1,s1,1
100003be:	4702                	lw	a4,0(sp)
100003c0:	01049793          	slli	a5,s1,0x10
100003c4:	83c1                	srli	a5,a5,0x10
100003c6:	fee7e0e3          	bltu	a5,a4,100003a6 <sim_i2c_read_reg+0x5e>
    sim_i2c_stop();
100003ca:	33c1                	jal	1000018a <sim_i2c_stop>
    return true;
100003cc:	b74d                	j	1000036e <sim_i2c_read_reg+0x26>

100003ce <iic_test>:
  * @note   实现I2C主设备的读写测试功能，包含数据递增写入和回读验证
  * @param  无
  * @retval 无
  */
void iic_test(void)
{
100003ce:	1161                	addi	sp,sp,-8
//		*(volatile uint32_t*)(0x4008000c) &= 0xffffeffe;
		
	// 1. 初始化软件模拟I2C
	sim_i2c_init(GPIO_PIN20, GPIO_PIN19);
100003d0:	45cd                	li	a1,19
100003d2:	4551                	li	a0,20
{
100003d4:	c206                	sw	ra,4(sp)
	sim_i2c_init(GPIO_PIN20, GPIO_PIN19);
100003d6:	33b1                	jal	10000122 <sim_i2c_init>
	
	//--------------------------------------------------------		
	DELAY_MS(10);
100003d8:	4529                	li	a0,10
100003da:	2695                	jal	1000073e <clkcal_delayms>
	#endif                                    //   
	//--------------------------------------------------------		

	uint8_t data = 0;
	data = 0x00;
	sim_i2c_write_reg(0x50, 0x00, &data, 1);
100003dc:	4685                	li	a3,1
100003de:	00210613          	addi	a2,sp,2
100003e2:	4581                	li	a1,0
100003e4:	05000513          	li	a0,80
	uint8_t data = 0;
100003e8:	00010123          	sb	zero,2(sp)
	sim_i2c_write_reg(0x50, 0x00, &data, 1);
100003ec:	3dc5                	jal	100002dc <sim_i2c_write_reg>
	data = 0x01;
100003ee:	4685                	li	a3,1
	sim_i2c_write_reg(0x50, 0x00, &data, 1);
100003f0:	00210613          	addi	a2,sp,2
100003f4:	4581                	li	a1,0
100003f6:	05000513          	li	a0,80
	data = 0x01;
100003fa:	00d10123          	sb	a3,2(sp)
	sim_i2c_write_reg(0x50, 0x00, &data, 1);
100003fe:	3df9                	jal	100002dc <sim_i2c_write_reg>
	data = 0x43;
10000400:	04300793          	li	a5,67
	sim_i2c_write_reg(0x50, 0x60, &data, 1);
10000404:	4685                	li	a3,1
10000406:	00210613          	addi	a2,sp,2
1000040a:	06000593          	li	a1,96
1000040e:	05000513          	li	a0,80
	data = 0x43;
10000412:	00f10123          	sb	a5,2(sp)
	sim_i2c_write_reg(0x50, 0x60, &data, 1);
10000416:	35d9                	jal	100002dc <sim_i2c_write_reg>
    
    while(1)  							    
    {		   
        delay_ms(1000);    		    
10000418:	3e800513          	li	a0,1000
1000041c:	10000097          	auipc	ra,0x10000
10000420:	d2c080e7          	jalr	-724(ra) # 20000148 <delay_ms>
		// 3. 读取寄存器校验
		uint8_t val;
		sim_i2c_read_reg(0x50, 0x60, &val, 1);
10000424:	4685                	li	a3,1
10000426:	00310613          	addi	a2,sp,3
1000042a:	06000593          	li	a1,96
1000042e:	05000513          	li	a0,80
10000432:	3f19                	jal	10000348 <sim_i2c_read_reg>
		log_printf("val:%d\n", val);
10000434:	00314583          	lbu	a1,3(sp)
10000438:	10001537          	lui	a0,0x10001
1000043c:	04c50513          	addi	a0,a0,76 # 1000104c <otp_apply_cfg+0x132>
10000440:	24d5                	jal	10000724 <log_printf>
    while(1)  							    
10000442:	bfd9                	j	10000418 <iic_test+0x4a>

10000444 <app_main>:
  * @note   系统启动后首先执行的函数，初始化测试程序
  * @param  无
  * @retval 程序执行状态（0表示正常）
  */
int app_main(void)
{
10000444:	1171                	addi	sp,sp,-4
10000446:	c006                	sw	ra,0(sp)
     WDT_DIS();
10000448:	400007b7          	lui	a5,0x40000
1000044c:	1007a223          	sw	zero,260(a5) # 40000104 <__StackTop+0x1fffc104>
    // 启动I2C测试程序
	iic_test();  
10000450:	3fbd                	jal	100003ce <iic_test>

10000452 <UART1_Handler>:
}

ATTRIBUTE_ISR void UART1_Handler(void)
{

}
10000452:	30200073          	mret

10000456 <GPIO_Handler>:
//ATTRIBUTE_ISR void WDT_Handler(void)
//{
//
//}

ATTRIBUTE_ISR void GPIO_Handler(void)
10000456:	30200073          	mret

1000045a <TIMER0_Handler>:
{

}

ATTRIBUTE_ISR void TIMER0_Handler(void)
1000045a:	30200073          	mret

1000045e <TIMER1_Handler>:
{

}

ATTRIBUTE_ISR void TIMER1_Handler(void)
1000045e:	30200073          	mret

10000462 <TIMER2_Handler>:
{

}

ATTRIBUTE_ISR void TIMER2_Handler(void)
10000462:	30200073          	mret

10000466 <TIMER3_Handler>:
{

}

ATTRIBUTE_ISR void TIMER3_Handler(void)
10000466:	30200073          	mret

1000046a <TIMER4_Handler>:
{

}

ATTRIBUTE_ISR void TIMER4_Handler(void)
1000046a:	30200073          	mret

1000046e <TIMER6_Handler>:
// ATTRIBUTE_ISR void TIMER5_Handler(void)
// {

// }

ATTRIBUTE_ISR void TIMER6_Handler(void)
1000046e:	30200073          	mret

10000472 <TIMER7_Handler>:
{

}

ATTRIBUTE_ISR void TIMER7_Handler(void)
10000472:	30200073          	mret

10000476 <print_string_to_buf>:

#if(LOG_ENABLE)

static void print_string_to_buf(uint8_t* uartSndBuf, uint8_t* uartSndBufUseLen, uint8_t* buf, int len)
{
	for(uint8_t i = 0; i < len; i ++)
10000476:	4781                	li	a5,0
	{
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
10000478:	0c700313          	li	t1,199
	for(uint8_t i = 0; i < len; i ++)
1000047c:	00d7c363          	blt	a5,a3,10000482 <print_string_to_buf+0xc>
		}
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];

		*uartSndBufUseLen = *uartSndBufUseLen+1;
	}
}
10000480:	8082                	ret
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
10000482:	0005c703          	lbu	a4,0(a1)
10000486:	fee36de3          	bltu	t1,a4,10000480 <print_string_to_buf+0xa>
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
1000048a:	00f602b3          	add	t0,a2,a5
1000048e:	0002c283          	lbu	t0,0(t0)
10000492:	972a                	add	a4,a4,a0
	for(uint8_t i = 0; i < len; i ++)
10000494:	0785                	addi	a5,a5,1
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
10000496:	00570023          	sb	t0,0(a4)
		*uartSndBufUseLen = *uartSndBufUseLen+1;
1000049a:	0005c703          	lbu	a4,0(a1)
	for(uint8_t i = 0; i < len; i ++)
1000049e:	0ff7f793          	zext.b	a5,a5
		*uartSndBufUseLen = *uartSndBufUseLen+1;
100004a2:	0705                	addi	a4,a4,1
100004a4:	00e58023          	sb	a4,0(a1)
	for(uint8_t i = 0; i < len; i ++)
100004a8:	bfd1                	j	1000047c <print_string_to_buf+0x6>

100004aa <dbg_print_string_raw>:

void dbg_print_string_raw(const char *format, va_list vaArgP)
{
100004aa:	f0810113          	addi	sp,sp,-248
100004ae:	d7a6                	sw	s1,236(sp)
100004b0:	db86                	sw	ra,244(sp)
100004b2:	d9a2                	sw	s0,240(sp)
100004b4:	c02a                	sw	a0,0(sp)
100004b6:	84ae                	mv	s1,a1
    char *pcStr, pcBuf[16], cFill;
    char HexFormat = 0;
    static const char* const g_pcHex1 = "0123456789abcdef";
    static const char* const g_pcHex2 = "0123456789ABCDEF";
    uint8_t uart_tx_buff[DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE];
    uint8_t uart_tx_local_ptr = 0;
100004b8:	000107a3          	sb	zero,15(sp)
    char HexFormat = 0;
100004bc:	c402                	sw	zero,8(sp)

    while(*format)
100004be:	4782                	lw	a5,0(sp)
100004c0:	0007c703          	lbu	a4,0(a5)
100004c4:	e721                	bnez	a4,1000050c <dbg_print_string_raw+0x62>
                }
            }//switch
        }//if
    }//while
    // Send packet
    uart_send(LOG_UART, uart_tx_buff, uart_tx_local_ptr);
100004c6:	00f14603          	lbu	a2,15(sp)
100004ca:	104c                	addi	a1,sp,36
100004cc:	41001537          	lui	a0,0x41001
100004d0:	295d                	jal	10000986 <uart_send>
}
100004d2:	50de                	lw	ra,244(sp)
100004d4:	544e                	lw	s0,240(sp)
100004d6:	54be                	lw	s1,236(sp)
100004d8:	0f810113          	addi	sp,sp,248
100004dc:	8082                	ret
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
100004de:	0685                	addi	a3,a3,1
100004e0:	4782                	lw	a5,0(sp)
100004e2:	00d78433          	add	s0,a5,a3
100004e6:	00044703          	lbu	a4,0(s0)
100004ea:	1cc70663          	beq	a4,a2,100006b6 <dbg_print_string_raw+0x20c>
100004ee:	fb65                	bnez	a4,100004de <dbg_print_string_raw+0x34>
        if(ulIdx>0)
100004f0:	ce81                	beqz	a3,10000508 <dbg_print_string_raw+0x5e>
            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format, ulIdx);
100004f2:	4602                	lw	a2,0(sp)
100004f4:	00f10593          	addi	a1,sp,15
100004f8:	1048                	addi	a0,sp,36
100004fa:	c23a                	sw	a4,4(sp)
100004fc:	3fad                	jal	10000476 <print_string_to_buf>
        if(*format == '%')
100004fe:	4712                	lw	a4,4(sp)
10000500:	02500693          	li	a3,37
10000504:	1ad70b63          	beq	a4,a3,100006ba <dbg_print_string_raw+0x210>
        format += ulIdx;
10000508:	c022                	sw	s0,0(sp)
1000050a:	bf55                	j	100004be <dbg_print_string_raw+0x14>
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
1000050c:	4681                	li	a3,0
1000050e:	02500613          	li	a2,37
10000512:	b7f9                	j	100004e0 <dbg_print_string_raw+0x36>
           switch(*format++)
10000514:	f9d70713          	addi	a4,a4,-99
10000518:	0ff77713          	zext.b	a4,a4
1000051c:	465d                	li	a2,23
1000051e:	1ce66c63          	bltu	a2,a4,100006f6 <dbg_print_string_raw+0x24c>
10000522:	10001637          	lui	a2,0x10001
10000526:	070a                	slli	a4,a4,0x2
10000528:	08860613          	addi	a2,a2,136 # 10001088 <otp_apply_cfg+0x16e>
1000052c:	9732                	add	a4,a4,a2
1000052e:	4318                	lw	a4,0(a4)
10000530:	8702                	jr	a4
10000532:	05800693          	li	a3,88
10000536:	1cd71063          	bne	a4,a3,100006f6 <dbg_print_string_raw+0x24c>
                    ulValue = va_arg(vaArgP, unsigned long);
1000053a:	00448793          	addi	a5,s1,4
1000053e:	c23e                	sw	a5,4(sp)
10000540:	409c                	lw	a5,0(s1)
                     HexFormat='x';
10000542:	c43a                	sw	a4,8(sp)
                    ulNeg = 0;
10000544:	4581                	li	a1,0
                    ulBase = 16;
10000546:	4741                	li	a4,16
                    ulValue = va_arg(vaArgP, unsigned long);
10000548:	c83e                	sw	a5,16(sp)
                    for(ulIdx = 1;
1000054a:	4505                	li	a0,1
                        (((ulIdx * ulBase) <= ulValue) &&
1000054c:	02e536b3          	mulhu	a3,a0,a4
10000550:	02e50633          	mul	a2,a0,a4
10000554:	00d036b3          	snez	a3,a3
10000558:	00c7e463          	bltu	a5,a2,10000560 <dbg_print_string_raw+0xb6>
1000055c:	12068063          	beqz	a3,1000067c <dbg_print_string_raw+0x1d2>
                    if(ulNeg)
10000560:	4681                	li	a3,0
10000562:	cd81                	beqz	a1,1000057a <dbg_print_string_raw+0xd0>
                    if(ulNeg && (cFill == '0'))
10000564:	03000613          	li	a2,48
                        ulCount--;
10000568:	147d                	addi	s0,s0,-1
                    if(ulNeg && (cFill == '0'))
1000056a:	00c39863          	bne	t2,a2,1000057a <dbg_print_string_raw+0xd0>
                        pcBuf[ulPos++] = '-';
1000056e:	02d00693          	li	a3,45
10000572:	00d10a23          	sb	a3,20(sp)
10000576:	86ae                	mv	a3,a1
                        ulNeg = 0;
10000578:	4581                	li	a1,0
                    if((ulCount > 1) && (ulCount < 16))
1000057a:	ffe40313          	addi	t1,s0,-2
1000057e:	42b5                	li	t0,13
10000580:	0850                	addi	a2,sp,20
10000582:	0062ef63          	bltu	t0,t1,100005a0 <dbg_print_string_raw+0xf6>
                        for(ulCount--; ulCount; ulCount--)
10000586:	fff40313          	addi	t1,s0,-1
1000058a:	00d602b3          	add	t0,a2,a3
                            pcBuf[ulPos++] = cFill;
1000058e:	00728023          	sb	t2,0(t0)
                        for(ulCount--; ulCount; ulCount--)
10000592:	137d                	addi	t1,t1,-1
10000594:	0285                	addi	t0,t0,1
10000596:	fe031ce3          	bnez	t1,1000058e <dbg_print_string_raw+0xe4>
1000059a:	9436                	add	s0,s0,a3
1000059c:	fff40693          	addi	a3,s0,-1
                    if(ulNeg)
100005a0:	c991                	beqz	a1,100005b4 <dbg_print_string_raw+0x10a>
                        pcBuf[ulPos++] = '-';
100005a2:	0e068593          	addi	a1,a3,224
100005a6:	0060                	addi	s0,sp,12
100005a8:	95a2                	add	a1,a1,s0
100005aa:	02d00313          	li	t1,45
100005ae:	f2658423          	sb	t1,-216(a1)
100005b2:	0685                	addi	a3,a3,1
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
100005b4:	100015b7          	lui	a1,0x10001
100005b8:	06c58393          	addi	t2,a1,108 # 1000106c <otp_apply_cfg+0x152>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
100005bc:	100015b7          	lui	a1,0x10001
100005c0:	07800413          	li	s0,120
100005c4:	05858593          	addi	a1,a1,88 # 10001058 <otp_apply_cfg+0x13e>
                    for(; ulIdx; ulIdx /= ulBase)
100005c8:	ed4d                	bnez	a0,10000682 <dbg_print_string_raw+0x1d8>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcBuf, ulPos);
100005ca:	00f10593          	addi	a1,sp,15
100005ce:	1048                	addi	a0,sp,36
100005d0:	355d                	jal	10000476 <print_string_to_buf>
                    break;
100005d2:	4492                	lw	s1,4(sp)
100005d4:	b5ed                	j	100004be <dbg_print_string_raw+0x14>
                    if((format[-1] == '0') && (ulCount == 0))
100005d6:	03000613          	li	a2,48
100005da:	00c71463          	bne	a4,a2,100005e2 <dbg_print_string_raw+0x138>
100005de:	e011                	bnez	s0,100005e2 <dbg_print_string_raw+0x138>
                        cFill = '0';
100005e0:	83ba                	mv	t2,a4
                    ulCount *= 10;
100005e2:	4629                	li	a2,10
100005e4:	02c40633          	mul	a2,s0,a2
100005e8:	fd060613          	addi	a2,a2,-48
                    ulCount += format[-1] - '0';
100005ec:	00c70433          	add	s0,a4,a2
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
100005f0:	4602                	lw	a2,0(sp)
100005f2:	a8e9                	j	100006cc <dbg_print_string_raw+0x222>
                    ulValue = va_arg(vaArgP, unsigned long);
100005f4:	409c                	lw	a5,0(s1)
100005f6:	00448413          	addi	s0,s1,4
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)&ulValue, 1);
100005fa:	4685                	li	a3,1
100005fc:	0810                	addi	a2,sp,16
100005fe:	00f10593          	addi	a1,sp,15
10000602:	1048                	addi	a0,sp,36
                    ulValue = va_arg(vaArgP, unsigned long);
10000604:	c83e                	sw	a5,16(sp)
10000606:	84a2                	mv	s1,s0
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)&ulValue, 1);
10000608:	35bd                	jal	10000476 <print_string_to_buf>
                    break;
1000060a:	bd55                	j	100004be <dbg_print_string_raw+0x14>
                    ulValue = va_arg(vaArgP, unsigned long);
1000060c:	00448793          	addi	a5,s1,4
10000610:	c23e                	sw	a5,4(sp)
10000612:	409c                	lw	a5,0(s1)
                    if((long)ulValue < 0)
10000614:	0407db63          	bgez	a5,1000066a <dbg_print_string_raw+0x1c0>
                        ulValue = -(long)ulValue;
10000618:	40f007b3          	neg	a5,a5
                        ulNeg = 1;
1000061c:	4585                	li	a1,1
                    ulBase = 10;
1000061e:	4729                	li	a4,10
10000620:	b725                	j	10000548 <dbg_print_string_raw+0x9e>
                    pcStr = va_arg(vaArgP, char *);
10000622:	4090                	lw	a2,0(s1)
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
10000624:	4681                	li	a3,0
10000626:	00d60733          	add	a4,a2,a3
1000062a:	00074703          	lbu	a4,0(a4)
1000062e:	eb19                	bnez	a4,10000644 <dbg_print_string_raw+0x19a>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcStr, ulIdx);
10000630:	00f10593          	addi	a1,sp,15
10000634:	1048                	addi	a0,sp,36
10000636:	c236                	sw	a3,4(sp)
10000638:	3d3d                	jal	10000476 <print_string_to_buf>
                    if(ulCount > ulIdx)
1000063a:	4692                	lw	a3,4(sp)
1000063c:	0086e663          	bltu	a3,s0,10000648 <dbg_print_string_raw+0x19e>
                    pcStr = va_arg(vaArgP, char *);
10000640:	0491                	addi	s1,s1,4
10000642:	bdb5                	j	100004be <dbg_print_string_raw+0x14>
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
10000644:	0685                	addi	a3,a3,1
10000646:	b7c5                	j	10000626 <dbg_print_string_raw+0x17c>
                        ulCount -= ulIdx;
10000648:	8c15                	sub	s0,s0,a3
                            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)" ", 1);
1000064a:	10001637          	lui	a2,0x10001
1000064e:	4685                	li	a3,1
10000650:	05460613          	addi	a2,a2,84 # 10001054 <otp_apply_cfg+0x13a>
10000654:	00f10593          	addi	a1,sp,15
10000658:	1048                	addi	a0,sp,36
1000065a:	147d                	addi	s0,s0,-1
1000065c:	3d29                	jal	10000476 <print_string_to_buf>
                        while(ulCount--)
1000065e:	f475                	bnez	s0,1000064a <dbg_print_string_raw+0x1a0>
10000660:	b7c5                	j	10000640 <dbg_print_string_raw+0x196>
                    ulValue = va_arg(vaArgP, unsigned long);
10000662:	00448793          	addi	a5,s1,4
10000666:	c23e                	sw	a5,4(sp)
10000668:	409c                	lw	a5,0(s1)
                        ulNeg = 0;
1000066a:	4581                	li	a1,0
1000066c:	bf4d                	j	1000061e <dbg_print_string_raw+0x174>
                    ulValue = va_arg(vaArgP, unsigned long);
1000066e:	00448793          	addi	a5,s1,4
10000672:	c23e                	sw	a5,4(sp)
                     HexFormat='x';
10000674:	07800713          	li	a4,120
                    ulValue = va_arg(vaArgP, unsigned long);
10000678:	409c                	lw	a5,0(s1)
                     HexFormat='x';
1000067a:	b5e1                	j	10000542 <dbg_print_string_raw+0x98>
                        ulIdx *= ulBase, ulCount--)
1000067c:	147d                	addi	s0,s0,-1
1000067e:	8532                	mv	a0,a2
10000680:	b5f1                	j	1000054c <dbg_print_string_raw+0xa2>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
10000682:	02a7d333          	divu	t1,a5,a0
10000686:	44a2                	lw	s1,8(sp)
10000688:	02e37333          	remu	t1,t1,a4
1000068c:	00849d63          	bne	s1,s0,100006a6 <dbg_print_string_raw+0x1fc>
10000690:	932e                	add	t1,t1,a1
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
10000692:	00034303          	lbu	t1,0(t1)
10000696:	00d602b3          	add	t0,a2,a3
1000069a:	0685                	addi	a3,a3,1
1000069c:	00628023          	sb	t1,0(t0)
                    for(; ulIdx; ulIdx /= ulBase)
100006a0:	02e55533          	divu	a0,a0,a4
100006a4:	b715                	j	100005c8 <dbg_print_string_raw+0x11e>
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
100006a6:	931e                	add	t1,t1,t2
100006a8:	b7ed                	j	10000692 <dbg_print_string_raw+0x1e8>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format - 1, 1);
100006aa:	4685                	li	a3,1
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)"ERROR", 5);
100006ac:	00f10593          	addi	a1,sp,15
100006b0:	1048                	addi	a0,sp,36
100006b2:	33d1                	jal	10000476 <print_string_to_buf>
                    break;
100006b4:	b529                	j	100004be <dbg_print_string_raw+0x14>
        if(ulIdx>0)
100006b6:	e2069ee3          	bnez	a3,100004f2 <dbg_print_string_raw+0x48>
            format++;
100006ba:	00140613          	addi	a2,s0,1
            cFill = ' ';
100006be:	02000393          	li	t2,32
            ulCount = 0;
100006c2:	4401                	li	s0,0
           switch(*format++)
100006c4:	07a00693          	li	a3,122
100006c8:	06200593          	li	a1,98
100006cc:	00064703          	lbu	a4,0(a2)
100006d0:	00160793          	addi	a5,a2,1
100006d4:	c03e                	sw	a5,0(sp)
100006d6:	02e6e063          	bltu	a3,a4,100006f6 <dbg_print_string_raw+0x24c>
100006da:	e2e5ede3          	bltu	a1,a4,10000514 <dbg_print_string_raw+0x6a>
100006de:	03900513          	li	a0,57
100006e2:	e4e568e3          	bltu	a0,a4,10000532 <dbg_print_string_raw+0x88>
100006e6:	02f00513          	li	a0,47
100006ea:	eee566e3          	bltu	a0,a4,100005d6 <dbg_print_string_raw+0x12c>
100006ee:	02500693          	li	a3,37
100006f2:	fad70ce3          	beq	a4,a3,100006aa <dbg_print_string_raw+0x200>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)"ERROR", 5);
100006f6:	10001637          	lui	a2,0x10001
100006fa:	4695                	li	a3,5
100006fc:	08060613          	addi	a2,a2,128 # 10001080 <otp_apply_cfg+0x166>
10000700:	b775                	j	100006ac <dbg_print_string_raw+0x202>

10000702 <log_dbg_init>:

void log_dbg_init(void)
{
10000702:	1171                	addi	sp,sp,-4
	gpio_set_func(LOG_UART_RX_PIN, LOG_UART_RX_FUNC|0x20);
10000704:	02800593          	li	a1,40
10000708:	4521                	li	a0,8
{
1000070a:	c006                	sw	ra,0(sp)
	gpio_set_func(LOG_UART_RX_PIN, LOG_UART_RX_FUNC|0x20);
1000070c:	2881                	jal	1000075c <gpio_set_func>
    gpio_set_func(LOG_UART_TX_PIN, LOG_UART_TX_FUNC);
1000070e:	45a5                	li	a1,9
10000710:	852e                	mv	a0,a1
10000712:	20a9                	jal	1000075c <gpio_set_func>
	
    uart_init(LOG_UART, LOG_UART_BAUDRATE);
}
10000714:	4082                	lw	ra,0(sp)
    uart_init(LOG_UART, LOG_UART_BAUDRATE);
10000716:	65f1                	lui	a1,0x1c
10000718:	20058593          	addi	a1,a1,512 # 1c200 <__RAM_SIZE+0x18200>
1000071c:	41001537          	lui	a0,0x41001
}
10000720:	0111                	addi	sp,sp,4
    uart_init(LOG_UART, LOG_UART_BAUDRATE);
10000722:	a2a5                	j	1000088a <uart_init>

10000724 <log_printf>:

    return 0;
}

void log_printf(const char *format, ...)
{
10000724:	1111                	addi	sp,sp,-28
10000726:	c42e                	sw	a1,8(sp)
	va_list ap;

	va_start(ap, format);
10000728:	002c                	addi	a1,sp,8
{
1000072a:	c206                	sw	ra,4(sp)
1000072c:	c632                	sw	a2,12(sp)
1000072e:	c836                	sw	a3,16(sp)
10000730:	ca3a                	sw	a4,20(sp)
10000732:	cc3e                	sw	a5,24(sp)
	va_start(ap, format);
10000734:	c02e                	sw	a1,0(sp)

    dbg_print_string_raw(format, ap);
10000736:	3b95                	jal	100004aa <dbg_print_string_raw>

    va_end(ap);
}
10000738:	4092                	lw	ra,4(sp)
1000073a:	0171                	addi	sp,sp,28
1000073c:	8082                	ret

1000073e <clkcal_delayms>:
{
    unsigned int ts, td, tl;
    tl = d*32;  // Convert ms to RTC ticks (32us units)
    if(tl < 2) tl = 2;
    
    ts = SYS_CTRL->AON_RTC;
1000073e:	400007b7          	lui	a5,0x40000
10000742:	0b07a683          	lw	a3,176(a5) # 400000b0 <__StackTop+0x1fffc0b0>
    tl = d*32;  // Convert ms to RTC ticks (32us units)
10000746:	0516                	slli	a0,a0,0x5
    if(tl < 2) tl = 2;
10000748:	4709                	li	a4,2
1000074a:	00e57363          	bgeu	a0,a4,10000750 <clkcal_delayms+0x12>
1000074e:	853a                	mv	a0,a4
    td = ts + tl;
10000750:	9536                	add	a0,a0,a3
    
    while(1) 
    {
        tl = SYS_CTRL->AON_RTC;
10000752:	0b07a703          	lw	a4,176(a5)
        if(tl >= td) break;
10000756:	fea76ee3          	bltu	a4,a0,10000752 <clkcal_delayms+0x14>
    }
}
1000075a:	8082                	ret

1000075c <gpio_set_func>:
 * @note This function directly writes to the GPIO configuration register.
 *       Bit[7:5]: Mode selection, Bit[4:0]: Function selection
 */
void gpio_set_func(ENUM_GPIO_PIN pin, uint8_t func_code)
{
    if(!VALID_PIN(pin)) return;
1000075c:	47dd                	li	a5,23
1000075e:	00a7e963          	bltu	a5,a0,10000770 <gpio_set_func+0x14>

    /* Direct register access with boundary check */
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10000762:	400107b7          	lui	a5,0x40010
10000766:	20078793          	addi	a5,a5,512 # 40010200 <__StackTop+0x2000c200>
1000076a:	953e                	add	a0,a0,a5
1000076c:	00b50023          	sb	a1,0(a0) # 41001000 <__StackTop+0x20ffd000>
}
10000770:	8082                	ret

10000772 <gpio_set_output>:
 * @brief Configure GPIO pins as output and set initial state
 * @param gpio_bits Bitmask of GPIO pins to configure
 * @param state Initial output state (GPIO_HIGH/GPIO_LOW)
 */
void gpio_set_output(uint32_t gpio_bits,uint8_t state)
{
10000772:	1141                	addi	sp,sp,-16
10000774:	c422                	sw	s0,8(sp)
10000776:	c226                	sw	s1,4(sp)
10000778:	c606                	sw	ra,12(sp)
1000077a:	842a                	mv	s0,a0
1000077c:	872e                	mv	a4,a1
    /* Set GPIO mode to floating input (base configuration) */
	uint32_t cfg_val =  GPIO_MODE_IN_FLOATING;
    for (int pin = 0; pin < GPIO_MAX; pin++)
1000077e:	4481                	li	s1,0
    {
		if(gpio_bits & PIN_TO_MASK(pin))
10000780:	009457b3          	srl	a5,s0,s1
10000784:	8b85                	andi	a5,a5,1
10000786:	c791                	beqz	a5,10000792 <gpio_set_output+0x20>

        gpio_set_func(pin, cfg_val);
10000788:	4581                	li	a1,0
1000078a:	8526                	mv	a0,s1
1000078c:	c03a                	sw	a4,0(sp)
1000078e:	37f9                	jal	1000075c <gpio_set_func>
10000790:	4702                	lw	a4,0(sp)
    for (int pin = 0; pin < GPIO_MAX; pin++)
10000792:	0485                	addi	s1,s1,1
10000794:	47e1                	li	a5,24
10000796:	fef495e3          	bne	s1,a5,10000780 <gpio_set_output+0xe>
    }

    /* Update output registers */
    GPIO_INOUT->GPIO_OE |= gpio_bits;
1000079a:	400107b7          	lui	a5,0x40010
1000079e:	5b94                	lw	a3,48(a5)
100007a0:	8ec1                	or	a3,a3,s0
100007a2:	db94                	sw	a3,48(a5)
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | gpio_bits) : (GPIO_INOUT->GPIO_O & ~gpio_bits);
100007a4:	cb09                	beqz	a4,100007b6 <gpio_set_output+0x44>
100007a6:	43b8                	lw	a4,64(a5)
100007a8:	8c59                	or	s0,s0,a4
}
100007aa:	40b2                	lw	ra,12(sp)
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | gpio_bits) : (GPIO_INOUT->GPIO_O & ~gpio_bits);
100007ac:	c3a0                	sw	s0,64(a5)
}
100007ae:	4422                	lw	s0,8(sp)
100007b0:	4492                	lw	s1,4(sp)
100007b2:	0141                	addi	sp,sp,16
100007b4:	8082                	ret
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | gpio_bits) : (GPIO_INOUT->GPIO_O & ~gpio_bits);
100007b6:	43b8                	lw	a4,64(a5)
100007b8:	fff44413          	not	s0,s0
100007bc:	8c79                	and	s0,s0,a4
100007be:	b7f5                	j	100007aa <gpio_set_output+0x38>

100007c0 <gpio_set_input>:
 * @param mode Input mode configuration (pull-up/pull-down/etc)
 * 
 * @see ENUM_GPIO_MODE for available input modes
 */
void gpio_set_input(uint32_t gpio_bits,ENUM_GPIO_MODE mode)
{
100007c0:	1141                	addi	sp,sp,-16
100007c2:	c422                	sw	s0,8(sp)
100007c4:	c226                	sw	s1,4(sp)
100007c6:	c606                	sw	ra,12(sp)
100007c8:	842a                	mv	s0,a0
	uint32_t cfg_val = (mode&0xE0)| 0x0;
100007ca:	0e05f593          	andi	a1,a1,224
    for (int i = 0; i < GPIO_MAX; i++)
100007ce:	4481                	li	s1,0
    {
		if(gpio_bits&(0x1<<i))
100007d0:	4785                	li	a5,1
100007d2:	009797b3          	sll	a5,a5,s1
100007d6:	8fe1                	and	a5,a5,s0
100007d8:	c789                	beqz	a5,100007e2 <gpio_set_input+0x22>

        gpio_set_func(i, cfg_val);
100007da:	8526                	mv	a0,s1
100007dc:	c02e                	sw	a1,0(sp)
100007de:	3fbd                	jal	1000075c <gpio_set_func>
100007e0:	4582                	lw	a1,0(sp)
    for (int i = 0; i < GPIO_MAX; i++)
100007e2:	0485                	addi	s1,s1,1
100007e4:	47e1                	li	a5,24
100007e6:	fef495e3          	bne	s1,a5,100007d0 <gpio_set_input+0x10>
    }

	GPIO_INOUT->GPIO_OE &=~gpio_bits;
100007ea:	400107b7          	lui	a5,0x40010
100007ee:	5b98                	lw	a4,48(a5)
100007f0:	fff44413          	not	s0,s0
}
100007f4:	40b2                	lw	ra,12(sp)
	GPIO_INOUT->GPIO_OE &=~gpio_bits;
100007f6:	8c79                	and	s0,s0,a4
100007f8:	db80                	sw	s0,48(a5)
}
100007fa:	4422                	lw	s0,8(sp)
100007fc:	4492                	lw	s1,4(sp)
100007fe:	0141                	addi	sp,sp,16
10000800:	8082                	ret

10000802 <gpio_read_bits>:
 *         - 0：
 */
uint8_t gpio_read_bits(uint32_t gpio_bits)
{
	uint8_t ret = 0;
	uint32_t read_gpio_val = GPIO_INOUT->GPIO_I;
10000802:	400107b7          	lui	a5,0x40010
10000806:	539c                	lw	a5,32(a5)
	if(gpio_bits&read_gpio_val)
10000808:	8d7d                	and	a0,a0,a5
		ret = 1;
	else
		ret = 0;
	return ret;
}
1000080a:	00a03533          	snez	a0,a0
1000080e:	8082                	ret

10000810 <get_uart_clk>:
 * 
 * @note Checks SYS_CLKSEL register configuration
 */
uint32_t get_uart_clk(void)
{
    if( SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL == 2)
10000810:	400007b7          	lui	a5,0x40000
10000814:	53dc                	lw	a5,36(a5)
10000816:	4709                	li	a4,2
10000818:	83a9                	srli	a5,a5,0xa
1000081a:	8b8d                	andi	a5,a5,3
1000081c:	00e79763          	bne	a5,a4,1000082a <get_uart_clk+0x1a>
    {
        return 48000000;
10000820:	02dc7537          	lui	a0,0x2dc7
10000824:	c0050513          	addi	a0,a0,-1024 # 2dc6c00 <__ROM_SIZE+0x2d86c00>
10000828:	8082                	ret
    }
    else
    {
        return 24000000;
1000082a:	016e3537          	lui	a0,0x16e3
1000082e:	60050513          	addi	a0,a0,1536 # 16e3600 <__ROM_SIZE+0x16a3600>
    }
}
10000832:	8082                	ret

10000834 <uart_set_baudrate>:
 * 2. Set Divisor Latch Access Bit (DLAB)
 * 3. Program DLL/DLH/DLF registers
 * 4. Clear DLAB
 */
void uart_set_baudrate(UART_Sel_e uartx, UART_BAUDRATE_E baudrate)
{
10000834:	1141                	addi	sp,sp,-16
10000836:	c606                	sw	ra,12(sp)
10000838:	c422                	sw	s0,8(sp)
1000083a:	c226                	sw	s1,4(sp)
1000083c:	c02a                	sw	a0,0(sp)
1000083e:	84ae                	mv	s1,a1
	UART_Type *UARTx = (UART_Type*)uartx;

    int divisor = ((get_uart_clk() / baudrate) >> 4);
10000840:	3fc1                	jal	10000810 <get_uart_clk>
10000842:	02955433          	divu	s0,a0,s1
	
	int fract = (get_uart_clk() / baudrate)&0xF;
10000846:	37e9                	jal	10000810 <get_uart_clk>
	
    //Set Divisor Latch Access Bit (DLAB)
    UARTx->LCR_b.DLAB = 1;
10000848:	4782                	lw	a5,0(sp)
    UARTx->DLH = (divisor >> 8) & 0xff;
    UARTx->DLF = fract;
    
    //Clear DLAB
    UARTx->LCR_b.DLAB = 0;
}
1000084a:	40b2                	lw	ra,12(sp)
    UARTx->LCR_b.DLAB = 1;
1000084c:	00c7c703          	lbu	a4,12(a5) # 4000000c <__StackTop+0x1fffc00c>
10000850:	f8076713          	ori	a4,a4,-128
10000854:	00e78623          	sb	a4,12(a5)
	int fract = (get_uart_clk() / baudrate)&0xF;
10000858:	02955533          	divu	a0,a0,s1
    int divisor = ((get_uart_clk() / baudrate) >> 4);
1000085c:	8011                	srli	s0,s0,0x4
    UARTx->DLL = divisor & 0xff;
1000085e:	0ff47713          	zext.b	a4,s0
    UARTx->DLH = (divisor >> 8) & 0xff;
10000862:	8421                	srai	s0,s0,0x8
    UARTx->DLL = divisor & 0xff;
10000864:	00e78023          	sb	a4,0(a5)
    UARTx->DLH = (divisor >> 8) & 0xff;
10000868:	0ff47413          	zext.b	s0,s0
1000086c:	00878223          	sb	s0,4(a5)
}
10000870:	4422                	lw	s0,8(sp)
10000872:	4492                	lw	s1,4(sp)
    UARTx->DLF = fract;
10000874:	893d                	andi	a0,a0,15
10000876:	0ca78023          	sb	a0,192(a5)
    UARTx->LCR_b.DLAB = 0;
1000087a:	00c7c703          	lbu	a4,12(a5)
1000087e:	07f77713          	andi	a4,a4,127
10000882:	00e78623          	sb	a4,12(a5)
}
10000886:	0141                	addi	sp,sp,16
10000888:	8082                	ret

1000088a <uart_init>:
 * - 8 data bits, 1 stop bit, no parity
 * - FIFO enabled with selected trigger level
 * - Receiver interrupt enabled
 */
void uart_init(UART_Sel_e uartx, UART_BAUDRATE_E baudrate)
{
1000088a:	1151                	addi	sp,sp,-12
1000088c:	c222                	sw	s0,4(sp)
	UART_Type *UARTx = (UART_Type*)uartx;
    
    //Clock select: 24MHz
    SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = 1;
1000088e:	40000737          	lui	a4,0x40000
{
10000892:	c406                	sw	ra,8(sp)
    SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = 1;
10000894:	535c                	lw	a5,36(a4)
10000896:	76fd                	lui	a3,0xfffff
10000898:	3ff68693          	addi	a3,a3,1023 # fffff3ff <__StackTop+0xdfffb3ff>
1000089c:	8ff5                	and	a5,a5,a3
1000089e:	4007e793          	ori	a5,a5,1024
100008a2:	d35c                	sw	a5,36(a4)

    //make uart device in idle state before starting to config
	uint8_t uart_id =(uartx == UART0)?0:1;    //modify, 20250502
100008a4:	befff7b7          	lui	a5,0xbefff
100008a8:	97aa                	add	a5,a5,a0
100008aa:	00f037b3          	snez	a5,a5
	RESET_UART(uart_id);
100008ae:	07a9                	addi	a5,a5,10 # befff00a <__StackTop+0x9effb00a>
100008b0:	4685                	li	a3,1
100008b2:	00f697b3          	sll	a5,a3,a5
100008b6:	c71c                	sw	a5,8(a4)
{
100008b8:	842a                	mv	s0,a0
	RESET_UART(uart_id);
100008ba:	c002                	sw	zero,0(sp)
100008bc:	4725                	li	a4,9
100008be:	4782                	lw	a5,0(sp)
100008c0:	0af75f63          	bge	a4,a5,1000097e <uart_init+0xf4>
100008c4:	400007b7          	lui	a5,0x40000
100008c8:	0007a423          	sw	zero,8(a5) # 40000008 <__StackTop+0x1fffc008>
    
    //Baudrate config
    uart_set_baudrate(uartx, baudrate);
100008cc:	8522                	mv	a0,s0
100008ce:	379d                	jal	10000834 <uart_set_baudrate>

    //SetParity: NONE
    UARTx->LCR &= (~LCR_PARITY_ENABLE);
100008d0:	00c44783          	lbu	a5,12(s0)
  \param [in]      IRQn  Interrupt number.
  \param [in]  priority  Priority to set.
 */
__STATIC_INLINE void csi_vic_set_prio(int32_t IRQn, uint32_t priority)
{
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
100008d4:	e08006b7          	lui	a3,0xe0800
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
100008d8:	4621                	li	a2,8
100008da:	0f77f793          	andi	a5,a5,247
100008de:	00f40623          	sb	a5,12(s0)

    //SetWordSize: LCR_WORD_SIZE_8
    UARTx->LCR |= LCR_WORD_SIZE_8;
100008e2:	00c44783          	lbu	a5,12(s0)
    UARTx->FCR_b.RT = 1;
    
    uint32_t irq_n  = (uartx == UART0)?UART0_IRQn:UART1_IRQn;
    NVIC_SetPriority(irq_n, IRQ_HIGH_PRIORITY);
    NVIC_EnableIRQ(irq_n);
}
100008e6:	40a2                	lw	ra,8(sp)
    UARTx->LCR |= LCR_WORD_SIZE_8;
100008e8:	0037e793          	ori	a5,a5,3
100008ec:	00f40623          	sb	a5,12(s0)
    UARTx->LCR &= LCR_STOP_BIT1;
100008f0:	00c44783          	lbu	a5,12(s0)
100008f4:	0fb7f793          	andi	a5,a5,251
100008f8:	00f40623          	sb	a5,12(s0)
    UARTx->IER_b.ERBFI = 0;
100008fc:	00444783          	lbu	a5,4(s0)
10000900:	9bf9                	andi	a5,a5,-2
10000902:	00f40223          	sb	a5,4(s0)
    UARTx->IER_b.ETBEI = 0;
10000906:	00444783          	lbu	a5,4(s0)
1000090a:	9bf5                	andi	a5,a5,-3
1000090c:	00f40223          	sb	a5,4(s0)
    UARTx->FCR_b.FIFOE = 0x1;
10000910:	00844783          	lbu	a5,8(s0)
10000914:	0017e793          	ori	a5,a5,1
10000918:	00f40423          	sb	a5,8(s0)
    UARTx->FCR_b.RT = 1;
1000091c:	00844783          	lbu	a5,8(s0)
10000920:	03f7f793          	andi	a5,a5,63
10000924:	0407e793          	ori	a5,a5,64
10000928:	00f40423          	sb	a5,8(s0)
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
1000092c:	42d8                	lw	a4,4(a3)
    uint32_t irq_n  = (uartx == UART0)?UART0_IRQn:UART1_IRQn;
1000092e:	410017b7          	lui	a5,0x41001
10000932:	40f407b3          	sub	a5,s0,a5
10000936:	00f037b3          	snez	a5,a5
1000093a:	07e1                	addi	a5,a5,24 # 41001018 <__StackTop+0x20ffd018>
1000093c:	8355                	srli	a4,a4,0x15
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
1000093e:	8b3d                	andi	a4,a4,15
10000940:	078a                	slli	a5,a5,0x2
10000942:	8e19                	sub	a2,a2,a4

    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10000944:	97b6                	add	a5,a5,a3
10000946:	6705                	lui	a4,0x1
10000948:	97ba                	add	a5,a5,a4
1000094a:	0037c703          	lbu	a4,3(a5)
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
1000094e:	0ff00693          	li	a3,255
10000952:	00c696b3          	sll	a3,a3,a2
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10000956:	fff6c693          	not	a3,a3
1000095a:	8f75                	and	a4,a4,a3
1000095c:	468d                	li	a3,3
1000095e:	00c696b3          	sll	a3,a3,a2
10000962:	8f55                	or	a4,a4,a3
10000964:	0ff77713          	zext.b	a4,a4
10000968:	00e781a3          	sb	a4,3(a5)
    CLIC->CLICINT[IRQn].IE |= CLIC_INTIE_IE_Msk;
1000096c:	0017c703          	lbu	a4,1(a5)
}
10000970:	4412                	lw	s0,4(sp)
10000972:	00176713          	ori	a4,a4,1
10000976:	00e780a3          	sb	a4,1(a5)
1000097a:	0131                	addi	sp,sp,12
1000097c:	8082                	ret
	RESET_UART(uart_id);
1000097e:	4782                	lw	a5,0(sp)
10000980:	0785                	addi	a5,a5,1
10000982:	c03e                	sw	a5,0(sp)
10000984:	bf2d                	j	100008be <uart_init+0x34>

10000986 <uart_send>:
{
	UART_Type *UARTx = (UART_Type*)uartx;
    uint8_t  *ptmp = pdata;
    uint32_t pos = 0;

    while (pos < len)
10000986:	962e                	add	a2,a2,a1
10000988:	00c59363          	bne	a1,a2,1000098e <uart_send+0x8>
    {
        while (!(UARTx->LSR& LSR_TRANS_EMPTY));

        UARTx->THR = ptmp[pos++];
    }
}
1000098c:	8082                	ret
        while (!(UARTx->LSR& LSR_TRANS_EMPTY));
1000098e:	01455783          	lhu	a5,20(a0)
10000992:	0207f793          	andi	a5,a5,32
10000996:	dfe5                	beqz	a5,1000098e <uart_send+0x8>
        UARTx->THR = ptmp[pos++];
10000998:	0005c783          	lbu	a5,0(a1)
1000099c:	0585                	addi	a1,a1,1
1000099e:	00f51023          	sh	a5,0(a0)
100009a2:	b7dd                	j	10000988 <uart_send+0x2>

100009a4 <Default_Handler>:
100009a4:	400007b7          	lui	a5,0x40000
100009a8:	0f800713          	li	a4,248
100009ac:	10e7a023          	sw	a4,256(a5) # 40000100 <__StackTop+0x1fffc100>
100009b0:	a001                	j	100009b0 <Default_Handler+0xc>

100009b2 <clic_init>:
100009b2:	e0800737          	lui	a4,0xe0800
100009b6:	435c                	lw	a5,4(a4)
100009b8:	83d1                	srli	a5,a5,0x14
100009ba:	8bf9                	andi	a5,a5,30
100009bc:	00f70023          	sb	a5,0(a4) # e0800000 <__StackTop+0xc07fc000>
100009c0:	4701                	li	a4,0
100009c2:	e0800537          	lui	a0,0xe0800
100009c6:	6585                	lui	a1,0x1
100009c8:	4685                	li	a3,1
100009ca:	03000613          	li	a2,48
100009ce:	00271793          	slli	a5,a4,0x2
100009d2:	97aa                	add	a5,a5,a0
100009d4:	97ae                	add	a5,a5,a1
100009d6:	00d78023          	sb	a3,0(a5)
100009da:	000780a3          	sb	zero,1(a5)
100009de:	00d78123          	sb	a3,2(a5)
100009e2:	0705                	addi	a4,a4,1
100009e4:	fec715e3          	bne	a4,a2,100009ce <clic_init+0x1c>
100009e8:	8082                	ret

100009ea <t1100_rom_init>:
100009ea:	8082                	ret

100009ec <ram_init>:
100009ec:	1171                	addi	sp,sp,-4
100009ee:	c006                	sw	ra,0(sp)
100009f0:	10001737          	lui	a4,0x10001
100009f4:	0e870713          	addi	a4,a4,232 # 100010e8 <__exidx_end>
100009f8:	100017b7          	lui	a5,0x10001
100009fc:	0f478793          	addi	a5,a5,244 # 100010f4 <__copy_table_end__>
10000a00:	86ba                	mv	a3,a4
10000a02:	853e                	mv	a0,a5
10000a04:	04f76563          	bltu	a4,a5,10000a4e <ram_init+0x62>
10000a08:	10001737          	lui	a4,0x10001
10000a0c:	0f470713          	addi	a4,a4,244 # 100010f4 <__copy_table_end__>
10000a10:	100017b7          	lui	a5,0x10001
10000a14:	0fc78793          	addi	a5,a5,252 # 100010fc <__etext>
10000a18:	06f77063          	bgeu	a4,a5,10000a78 <ram_init+0x8c>
10000a1c:	86ba                	mv	a3,a4
10000a1e:	100015b7          	lui	a1,0x10001
10000a22:	0fb58593          	addi	a1,a1,251 # 100010fb <__copy_table_end__+0x7>
10000a26:	8d99                	sub	a1,a1,a4
10000a28:	99e1                	andi	a1,a1,-8
10000a2a:	05a1                	addi	a1,a1,8
10000a2c:	95ba                	add	a1,a1,a4
10000a2e:	a089                	j	10000a70 <ram_init+0x84>
10000a30:	00279613          	slli	a2,a5,0x2
10000a34:	4298                	lw	a4,0(a3)
10000a36:	9732                	add	a4,a4,a2
10000a38:	430c                	lw	a1,0(a4)
10000a3a:	42d8                	lw	a4,4(a3)
10000a3c:	9732                	add	a4,a4,a2
10000a3e:	c30c                	sw	a1,0(a4)
10000a40:	0785                	addi	a5,a5,1
10000a42:	4698                	lw	a4,8(a3)
10000a44:	fee7e6e3          	bltu	a5,a4,10000a30 <ram_init+0x44>
10000a48:	06b1                	addi	a3,a3,12 # e080000c <__StackTop+0xc07fc00c>
10000a4a:	faa6ffe3          	bgeu	a3,a0,10000a08 <ram_init+0x1c>
10000a4e:	4698                	lw	a4,8(a3)
10000a50:	4781                	li	a5,0
10000a52:	ff79                	bnez	a4,10000a30 <ram_init+0x44>
10000a54:	bfd5                	j	10000a48 <ram_init+0x5c>
10000a56:	4298                	lw	a4,0(a3)
10000a58:	00279613          	slli	a2,a5,0x2
10000a5c:	9732                	add	a4,a4,a2
10000a5e:	00072023          	sw	zero,0(a4)
10000a62:	0785                	addi	a5,a5,1
10000a64:	42d8                	lw	a4,4(a3)
10000a66:	fee7e8e3          	bltu	a5,a4,10000a56 <ram_init+0x6a>
10000a6a:	06a1                	addi	a3,a3,8
10000a6c:	00b68663          	beq	a3,a1,10000a78 <ram_init+0x8c>
10000a70:	42d8                	lw	a4,4(a3)
10000a72:	4781                	li	a5,0
10000a74:	f36d                	bnez	a4,10000a56 <ram_init+0x6a>
10000a76:	bfd5                	j	10000a6a <ram_init+0x7e>
10000a78:	3f8d                	jal	100009ea <t1100_rom_init>
10000a7a:	4082                	lw	ra,0(sp)
10000a7c:	0111                	addi	sp,sp,4
10000a7e:	8082                	ret

10000a80 <PMU_OnChip_Init>:
10000a80:	8082                	ret

10000a82 <sys_entry>:
10000a82:	400007b7          	lui	a5,0x40000
10000a86:	4398                	lw	a4,0(a5)
10000a88:	6785                	lui	a5,0x1
10000a8a:	10178793          	addi	a5,a5,257 # 1101 <__STACK_SIZE+0xe01>
10000a8e:	00f70363          	beq	a4,a5,10000a94 <sys_entry+0x12>
10000a92:	8082                	ret
10000a94:	1141                	addi	sp,sp,-16
10000a96:	c606                	sw	ra,12(sp)
10000a98:	c422                	sw	s0,8(sp)
10000a9a:	c226                	sw	s1,4(sp)
10000a9c:	3f81                	jal	100009ec <ram_init>
10000a9e:	3f11                	jal	100009b2 <clic_init>
10000aa0:	40080437          	lui	s0,0x40080
10000aa4:	4785                	li	a5,1
10000aa6:	c83c                	sw	a5,80(s0)
10000aa8:	42000737          	lui	a4,0x42000
10000aac:	6785                	lui	a5,0x1
10000aae:	70178793          	addi	a5,a5,1793 # 1701 <__STACK_SIZE+0x1401>
10000ab2:	10f72023          	sw	a5,256(a4) # 42000100 <__StackTop+0x21ffc100>
10000ab6:	2051                	jal	10000b3a <otp_load_cfg>
10000ab8:	218d                	jal	10000f1a <otp_apply_cfg>
10000aba:	37d9                	jal	10000a80 <PMU_OnChip_Init>
10000abc:	400004b7          	lui	s1,0x40000
10000ac0:	50dc                	lw	a5,36(s1)
10000ac2:	001007b7          	lui	a5,0x100
10000ac6:	40078793          	addi	a5,a5,1024 # 100400 <__ROM_SIZE+0xc0400>
10000aca:	d0dc                	sw	a5,36(s1)
10000acc:	42002737          	lui	a4,0x42002
10000ad0:	431c                	lw	a5,0(a4)
10000ad2:	9bf5                	andi	a5,a5,-3
10000ad4:	c31c                	sw	a5,0(a4)
10000ad6:	11042783          	lw	a5,272(s0) # 40080110 <__StackTop+0x2007c110>
10000ada:	6721                	lui	a4,0x8
10000adc:	80070713          	addi	a4,a4,-2048 # 7800 <__RAM_SIZE+0x3800>
10000ae0:	8fd9                	or	a5,a5,a4
10000ae2:	10f42823          	sw	a5,272(s0)
10000ae6:	00fcd537          	lui	a0,0xfcd
10000aea:	bff50513          	addi	a0,a0,-1025 # fccbff <__ROM_SIZE+0xf8cbff>
10000aee:	0ffff097          	auipc	ra,0xffff
10000af2:	5d6080e7          	jalr	1494(ra) # 200000c4 <poweron_unused_gpio_mask_parse_and_set>
10000af6:	12044783          	lbu	a5,288(s0)
10000afa:	0047e793          	ori	a5,a5,4
10000afe:	12f40023          	sb	a5,288(s0)
10000b02:	40000793          	li	a5,1024
10000b06:	c49c                	sw	a5,8(s1)
10000b08:	c002                	sw	zero,0(sp)
10000b0a:	4702                	lw	a4,0(sp)
10000b0c:	47a5                	li	a5,9
10000b0e:	00e7c963          	blt	a5,a4,10000b20 <sys_entry+0x9e>
10000b12:	873e                	mv	a4,a5
10000b14:	4782                	lw	a5,0(sp)
10000b16:	0785                	addi	a5,a5,1
10000b18:	c03e                	sw	a5,0(sp)
10000b1a:	4782                	lw	a5,0(sp)
10000b1c:	fef75ce3          	bge	a4,a5,10000b14 <sys_entry+0x92>
10000b20:	400007b7          	lui	a5,0x40000
10000b24:	0007a423          	sw	zero,8(a5) # 40000008 <__StackTop+0x1fffc008>
10000b28:	300467f3          	csrrsi	a5,mstatus,8
10000b2c:	d88ff0ef          	jal	100000b4 <main>
10000b30:	40b2                	lw	ra,12(sp)
10000b32:	4422                	lw	s0,8(sp)
10000b34:	4492                	lw	s1,4(sp)
10000b36:	0141                	addi	sp,sp,16
10000b38:	8082                	ret

10000b3a <otp_load_cfg>:
10000b3a:	1f8046b7          	lui	a3,0x1f804
10000b3e:	f3068713          	addi	a4,a3,-208 # 1f803f30 <__etext+0xf802e34>
10000b42:	200007b7          	lui	a5,0x20000
10000b46:	16478793          	addi	a5,a5,356 # 20000164 <g_otp_cfg>
10000b4a:	f7868693          	addi	a3,a3,-136
10000b4e:	00072383          	lw	t2,0(a4)
10000b52:	00472283          	lw	t0,4(a4)
10000b56:	00872303          	lw	t1,8(a4)
10000b5a:	4748                	lw	a0,12(a4)
10000b5c:	4b0c                	lw	a1,16(a4)
10000b5e:	4b50                	lw	a2,20(a4)
10000b60:	0077a023          	sw	t2,0(a5)
10000b64:	0057a223          	sw	t0,4(a5)
10000b68:	0067a423          	sw	t1,8(a5)
10000b6c:	c7c8                	sw	a0,12(a5)
10000b6e:	cb8c                	sw	a1,16(a5)
10000b70:	cbd0                	sw	a2,20(a5)
10000b72:	0761                	addi	a4,a4,24
10000b74:	07e1                	addi	a5,a5,24
10000b76:	fcd71ce3          	bne	a4,a3,10000b4e <otp_load_cfg+0x14>
10000b7a:	200007b7          	lui	a5,0x20000
10000b7e:	1647c703          	lbu	a4,356(a5) # 20000164 <g_otp_cfg>
10000b82:	0ff00793          	li	a5,255
10000b86:	00f71d63          	bne	a4,a5,10000ba0 <otp_load_cfg+0x66>
10000b8a:	20000737          	lui	a4,0x20000
10000b8e:	16470713          	addi	a4,a4,356 # 20000164 <g_otp_cfg>
10000b92:	00074783          	lbu	a5,0(a4)
10000b96:	9bc1                	andi	a5,a5,-16
10000b98:	00a7e793          	ori	a5,a5,10
10000b9c:	00f70023          	sb	a5,0(a4)
10000ba0:	200007b7          	lui	a5,0x20000
10000ba4:	1667c703          	lbu	a4,358(a5) # 20000166 <g_otp_cfg+0x2>
10000ba8:	0ff00793          	li	a5,255
10000bac:	10f70f63          	beq	a4,a5,10000cca <otp_load_cfg+0x190>
10000bb0:	200007b7          	lui	a5,0x20000
10000bb4:	1687d703          	lhu	a4,360(a5) # 20000168 <g_otp_cfg+0x4>
10000bb8:	67c1                	lui	a5,0x10
10000bba:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
10000bbc:	12f70363          	beq	a4,a5,10000ce2 <otp_load_cfg+0x1a8>
10000bc0:	200007b7          	lui	a5,0x20000
10000bc4:	16a7d703          	lhu	a4,362(a5) # 2000016a <g_otp_cfg+0x6>
10000bc8:	67c1                	lui	a5,0x10
10000bca:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
10000bcc:	12f70263          	beq	a4,a5,10000cf0 <otp_load_cfg+0x1b6>
10000bd0:	200007b7          	lui	a5,0x20000
10000bd4:	16c7d703          	lhu	a4,364(a5) # 2000016c <g_otp_cfg+0x8>
10000bd8:	67c1                	lui	a5,0x10
10000bda:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
10000bdc:	12f70163          	beq	a4,a5,10000cfe <otp_load_cfg+0x1c4>
10000be0:	200007b7          	lui	a5,0x20000
10000be4:	1707a703          	lw	a4,368(a5) # 20000170 <g_otp_cfg+0xc>
10000be8:	57fd                	li	a5,-1
10000bea:	12f70763          	beq	a4,a5,10000d18 <otp_load_cfg+0x1de>
10000bee:	200007b7          	lui	a5,0x20000
10000bf2:	1747a703          	lw	a4,372(a5) # 20000174 <g_otp_cfg+0x10>
10000bf6:	57fd                	li	a5,-1
10000bf8:	14f70263          	beq	a4,a5,10000d3c <otp_load_cfg+0x202>
10000bfc:	200007b7          	lui	a5,0x20000
10000c00:	1787a703          	lw	a4,376(a5) # 20000178 <g_otp_cfg+0x14>
10000c04:	57fd                	li	a5,-1
10000c06:	14f70d63          	beq	a4,a5,10000d60 <otp_load_cfg+0x226>
10000c0a:	200007b7          	lui	a5,0x20000
10000c0e:	17c7a703          	lw	a4,380(a5) # 2000017c <g_otp_cfg+0x18>
10000c12:	57fd                	li	a5,-1
10000c14:	16f70863          	beq	a4,a5,10000d84 <otp_load_cfg+0x24a>
10000c18:	200007b7          	lui	a5,0x20000
10000c1c:	1807a703          	lw	a4,384(a5) # 20000180 <g_otp_cfg+0x1c>
10000c20:	57fd                	li	a5,-1
10000c22:	18f70363          	beq	a4,a5,10000da8 <otp_load_cfg+0x26e>
10000c26:	200007b7          	lui	a5,0x20000
10000c2a:	1847a703          	lw	a4,388(a5) # 20000184 <g_otp_cfg+0x20>
10000c2e:	57fd                	li	a5,-1
10000c30:	18f70e63          	beq	a4,a5,10000dcc <otp_load_cfg+0x292>
10000c34:	200007b7          	lui	a5,0x20000
10000c38:	1887a703          	lw	a4,392(a5) # 20000188 <g_otp_cfg+0x24>
10000c3c:	57fd                	li	a5,-1
10000c3e:	1af70963          	beq	a4,a5,10000df0 <otp_load_cfg+0x2b6>
10000c42:	200007b7          	lui	a5,0x20000
10000c46:	18c7a703          	lw	a4,396(a5) # 2000018c <g_otp_cfg+0x28>
10000c4a:	57fd                	li	a5,-1
10000c4c:	1cf70663          	beq	a4,a5,10000e18 <otp_load_cfg+0x2de>
10000c50:	200007b7          	lui	a5,0x20000
10000c54:	1907d703          	lhu	a4,400(a5) # 20000190 <g_otp_cfg+0x2c>
10000c58:	67c1                	lui	a5,0x10
10000c5a:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
10000c5c:	1ef70063          	beq	a4,a5,10000e3c <otp_load_cfg+0x302>
10000c60:	200007b7          	lui	a5,0x20000
10000c64:	1947d703          	lhu	a4,404(a5) # 20000194 <g_otp_cfg+0x30>
10000c68:	67c1                	lui	a5,0x10
10000c6a:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
10000c6c:	1ef70363          	beq	a4,a5,10000e52 <otp_load_cfg+0x318>
10000c70:	200007b7          	lui	a5,0x20000
10000c74:	1967d703          	lhu	a4,406(a5) # 20000196 <g_otp_cfg+0x32>
10000c78:	67c1                	lui	a5,0x10
10000c7a:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
10000c7c:	1ef70663          	beq	a4,a5,10000e68 <otp_load_cfg+0x32e>
10000c80:	200007b7          	lui	a5,0x20000
10000c84:	1987d703          	lhu	a4,408(a5) # 20000198 <g_otp_cfg+0x34>
10000c88:	67c1                	lui	a5,0x10
10000c8a:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
10000c8c:	1ef70963          	beq	a4,a5,10000e7e <otp_load_cfg+0x344>
10000c90:	200007b7          	lui	a5,0x20000
10000c94:	19c7a703          	lw	a4,412(a5) # 2000019c <g_otp_cfg+0x38>
10000c98:	57fd                	li	a5,-1
10000c9a:	1ef70f63          	beq	a4,a5,10000e98 <otp_load_cfg+0x35e>
10000c9e:	200007b7          	lui	a5,0x20000
10000ca2:	1a07a703          	lw	a4,416(a5) # 200001a0 <g_otp_cfg+0x3c>
10000ca6:	57fd                	li	a5,-1
10000ca8:	20f70463          	beq	a4,a5,10000eb0 <otp_load_cfg+0x376>
10000cac:	200007b7          	lui	a5,0x20000
10000cb0:	1a47a703          	lw	a4,420(a5) # 200001a4 <g_otp_cfg+0x40>
10000cb4:	57fd                	li	a5,-1
10000cb6:	20f70c63          	beq	a4,a5,10000ece <otp_load_cfg+0x394>
10000cba:	200007b7          	lui	a5,0x20000
10000cbe:	1a87a703          	lw	a4,424(a5) # 200001a8 <g_otp_cfg+0x44>
10000cc2:	57fd                	li	a5,-1
10000cc4:	22f70963          	beq	a4,a5,10000ef6 <otp_load_cfg+0x3bc>
10000cc8:	8082                	ret
10000cca:	20000737          	lui	a4,0x20000
10000cce:	16470713          	addi	a4,a4,356 # 20000164 <g_otp_cfg>
10000cd2:	00274783          	lbu	a5,2(a4)
10000cd6:	9bc1                	andi	a5,a5,-16
10000cd8:	0037e793          	ori	a5,a5,3
10000cdc:	00f70123          	sb	a5,2(a4)
10000ce0:	bdc1                	j	10000bb0 <otp_load_cfg+0x76>
10000ce2:	200007b7          	lui	a5,0x20000
10000ce6:	f8d00713          	li	a4,-115
10000cea:	16e78423          	sb	a4,360(a5) # 20000168 <g_otp_cfg+0x4>
10000cee:	bdc9                	j	10000bc0 <otp_load_cfg+0x86>
10000cf0:	200007b7          	lui	a5,0x20000
10000cf4:	fb700713          	li	a4,-73
10000cf8:	16e78523          	sb	a4,362(a5) # 2000016a <g_otp_cfg+0x6>
10000cfc:	bdd1                	j	10000bd0 <otp_load_cfg+0x96>
10000cfe:	20000737          	lui	a4,0x20000
10000d02:	16470713          	addi	a4,a4,356 # 20000164 <g_otp_cfg>
10000d06:	00875783          	lhu	a5,8(a4)
10000d0a:	c007f793          	andi	a5,a5,-1024
10000d0e:	1407e793          	ori	a5,a5,320
10000d12:	00f71423          	sh	a5,8(a4)
10000d16:	b5e9                	j	10000be0 <otp_load_cfg+0xa6>
10000d18:	20000737          	lui	a4,0x20000
10000d1c:	16470713          	addi	a4,a4,356 # 20000164 <g_otp_cfg>
10000d20:	475c                	lw	a5,12(a4)
10000d22:	76fd                	lui	a3,0xfffff
10000d24:	8ff5                	and	a5,a5,a3
10000d26:	2587e793          	ori	a5,a5,600
10000d2a:	fc0106b7          	lui	a3,0xfc010
10000d2e:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000d30:	8ff5                	and	a5,a5,a3
10000d32:	02ab06b7          	lui	a3,0x2ab0
10000d36:	8fd5                	or	a5,a5,a3
10000d38:	c75c                	sw	a5,12(a4)
10000d3a:	bd55                	j	10000bee <otp_load_cfg+0xb4>
10000d3c:	20000737          	lui	a4,0x20000
10000d40:	16470713          	addi	a4,a4,356 # 20000164 <g_otp_cfg>
10000d44:	4b1c                	lw	a5,16(a4)
10000d46:	76fd                	lui	a3,0xfffff
10000d48:	8ff5                	and	a5,a5,a3
10000d4a:	0c87e793          	ori	a5,a5,200
10000d4e:	fc0106b7          	lui	a3,0xfc010
10000d52:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000d54:	8ff5                	and	a5,a5,a3
10000d56:	00e406b7          	lui	a3,0xe40
10000d5a:	8fd5                	or	a5,a5,a3
10000d5c:	cb1c                	sw	a5,16(a4)
10000d5e:	bd79                	j	10000bfc <otp_load_cfg+0xc2>
10000d60:	20000737          	lui	a4,0x20000
10000d64:	16470713          	addi	a4,a4,356 # 20000164 <g_otp_cfg>
10000d68:	4b5c                	lw	a5,20(a4)
10000d6a:	76fd                	lui	a3,0xfffff
10000d6c:	8ff5                	and	a5,a5,a3
10000d6e:	4b07e793          	ori	a5,a5,1200
10000d72:	fc0106b7          	lui	a3,0xfc010
10000d76:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000d78:	8ff5                	and	a5,a5,a3
10000d7a:	02ab06b7          	lui	a3,0x2ab0
10000d7e:	8fd5                	or	a5,a5,a3
10000d80:	cb5c                	sw	a5,20(a4)
10000d82:	b561                	j	10000c0a <otp_load_cfg+0xd0>
10000d84:	20000737          	lui	a4,0x20000
10000d88:	16470713          	addi	a4,a4,356 # 20000164 <g_otp_cfg>
10000d8c:	4f1c                	lw	a5,24(a4)
10000d8e:	76fd                	lui	a3,0xfffff
10000d90:	8ff5                	and	a5,a5,a3
10000d92:	1907e793          	ori	a5,a5,400
10000d96:	fc0106b7          	lui	a3,0xfc010
10000d9a:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000d9c:	8ff5                	and	a5,a5,a3
10000d9e:	00e406b7          	lui	a3,0xe40
10000da2:	8fd5                	or	a5,a5,a3
10000da4:	cf1c                	sw	a5,24(a4)
10000da6:	bd8d                	j	10000c18 <otp_load_cfg+0xde>
10000da8:	20000737          	lui	a4,0x20000
10000dac:	16470713          	addi	a4,a4,356 # 20000164 <g_otp_cfg>
10000db0:	4f5c                	lw	a5,28(a4)
10000db2:	76fd                	lui	a3,0xfffff
10000db4:	8ff5                	and	a5,a5,a3
10000db6:	7087e793          	ori	a5,a5,1800
10000dba:	fc0106b7          	lui	a3,0xfc010
10000dbe:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000dc0:	8ff5                	and	a5,a5,a3
10000dc2:	02ab06b7          	lui	a3,0x2ab0
10000dc6:	8fd5                	or	a5,a5,a3
10000dc8:	cf5c                	sw	a5,28(a4)
10000dca:	bdb1                	j	10000c26 <otp_load_cfg+0xec>
10000dcc:	20000737          	lui	a4,0x20000
10000dd0:	16470713          	addi	a4,a4,356 # 20000164 <g_otp_cfg>
10000dd4:	531c                	lw	a5,32(a4)
10000dd6:	76fd                	lui	a3,0xfffff
10000dd8:	8ff5                	and	a5,a5,a3
10000dda:	2587e793          	ori	a5,a5,600
10000dde:	fc0106b7          	lui	a3,0xfc010
10000de2:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000de4:	8ff5                	and	a5,a5,a3
10000de6:	00e406b7          	lui	a3,0xe40
10000dea:	8fd5                	or	a5,a5,a3
10000dec:	d31c                	sw	a5,32(a4)
10000dee:	b599                	j	10000c34 <otp_load_cfg+0xfa>
10000df0:	20000737          	lui	a4,0x20000
10000df4:	16470713          	addi	a4,a4,356 # 20000164 <g_otp_cfg>
10000df8:	535c                	lw	a5,36(a4)
10000dfa:	76fd                	lui	a3,0xfffff
10000dfc:	8ff5                	and	a5,a5,a3
10000dfe:	6685                	lui	a3,0x1
10000e00:	96068693          	addi	a3,a3,-1696 # 960 <__STACK_SIZE+0x660>
10000e04:	8fd5                	or	a5,a5,a3
10000e06:	fc0106b7          	lui	a3,0xfc010
10000e0a:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000e0c:	8ff5                	and	a5,a5,a3
10000e0e:	02ab06b7          	lui	a3,0x2ab0
10000e12:	8fd5                	or	a5,a5,a3
10000e14:	d35c                	sw	a5,36(a4)
10000e16:	b535                	j	10000c42 <otp_load_cfg+0x108>
10000e18:	20000737          	lui	a4,0x20000
10000e1c:	16470713          	addi	a4,a4,356 # 20000164 <g_otp_cfg>
10000e20:	571c                	lw	a5,40(a4)
10000e22:	76fd                	lui	a3,0xfffff
10000e24:	8ff5                	and	a5,a5,a3
10000e26:	3207e793          	ori	a5,a5,800
10000e2a:	fc0106b7          	lui	a3,0xfc010
10000e2e:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000e30:	8ff5                	and	a5,a5,a3
10000e32:	00e406b7          	lui	a3,0xe40
10000e36:	8fd5                	or	a5,a5,a3
10000e38:	d71c                	sw	a5,40(a4)
10000e3a:	bd19                	j	10000c50 <otp_load_cfg+0x116>
10000e3c:	200007b7          	lui	a5,0x20000
10000e40:	16478793          	addi	a5,a5,356 # 20000164 <g_otp_cfg>
10000e44:	02c7d703          	lhu	a4,44(a5)
10000e48:	3ff76713          	ori	a4,a4,1023
10000e4c:	02e79623          	sh	a4,44(a5)
10000e50:	bd01                	j	10000c60 <otp_load_cfg+0x126>
10000e52:	200007b7          	lui	a5,0x20000
10000e56:	16478793          	addi	a5,a5,356 # 20000164 <g_otp_cfg>
10000e5a:	0307d703          	lhu	a4,48(a5)
10000e5e:	76fd                	lui	a3,0xfffff
10000e60:	8f75                	and	a4,a4,a3
10000e62:	02e79823          	sh	a4,48(a5)
10000e66:	b529                	j	10000c70 <otp_load_cfg+0x136>
10000e68:	200007b7          	lui	a5,0x20000
10000e6c:	16478793          	addi	a5,a5,356 # 20000164 <g_otp_cfg>
10000e70:	0327d703          	lhu	a4,50(a5)
10000e74:	76fd                	lui	a3,0xfffff
10000e76:	8f75                	and	a4,a4,a3
10000e78:	02e79923          	sh	a4,50(a5)
10000e7c:	b511                	j	10000c80 <otp_load_cfg+0x146>
10000e7e:	20000737          	lui	a4,0x20000
10000e82:	16470713          	addi	a4,a4,356 # 20000164 <g_otp_cfg>
10000e86:	03475783          	lhu	a5,52(a4)
10000e8a:	76fd                	lui	a3,0xfffff
10000e8c:	8ff5                	and	a5,a5,a3
10000e8e:	40c7e793          	ori	a5,a5,1036
10000e92:	02f71a23          	sh	a5,52(a4)
10000e96:	bbed                	j	10000c90 <otp_load_cfg+0x156>
10000e98:	20000737          	lui	a4,0x20000
10000e9c:	16470713          	addi	a4,a4,356 # 20000164 <g_otp_cfg>
10000ea0:	5f1c                	lw	a5,56(a4)
10000ea2:	800006b7          	lui	a3,0x80000
10000ea6:	8ff5                	and	a5,a5,a3
10000ea8:	0357e793          	ori	a5,a5,53
10000eac:	df1c                	sw	a5,56(a4)
10000eae:	bbc5                	j	10000c9e <otp_load_cfg+0x164>
10000eb0:	20000737          	lui	a4,0x20000
10000eb4:	16470713          	addi	a4,a4,356 # 20000164 <g_otp_cfg>
10000eb8:	5f5c                	lw	a5,60(a4)
10000eba:	800006b7          	lui	a3,0x80000
10000ebe:	8ff5                	and	a5,a5,a3
10000ec0:	0003b6b7          	lui	a3,0x3b
10000ec4:	98068693          	addi	a3,a3,-1664 # 3a980 <__RAM_SIZE+0x36980>
10000ec8:	8fd5                	or	a5,a5,a3
10000eca:	df5c                	sw	a5,60(a4)
10000ecc:	b3c5                	j	10000cac <otp_load_cfg+0x172>
10000ece:	20000737          	lui	a4,0x20000
10000ed2:	16470713          	addi	a4,a4,356 # 20000164 <g_otp_cfg>
10000ed6:	433c                	lw	a5,64(a4)
10000ed8:	76fd                	lui	a3,0xfffff
10000eda:	8ff5                	and	a5,a5,a3
10000edc:	6685                	lui	a3,0x1
10000ede:	bb868693          	addi	a3,a3,-1096 # bb8 <__STACK_SIZE+0x8b8>
10000ee2:	8fd5                	or	a5,a5,a3
10000ee4:	fc0106b7          	lui	a3,0xfc010
10000ee8:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000eea:	8ff5                	and	a5,a5,a3
10000eec:	035506b7          	lui	a3,0x3550
10000ef0:	8fd5                	or	a5,a5,a3
10000ef2:	c33c                	sw	a5,64(a4)
10000ef4:	b3d9                	j	10000cba <otp_load_cfg+0x180>
10000ef6:	20000737          	lui	a4,0x20000
10000efa:	16470713          	addi	a4,a4,356 # 20000164 <g_otp_cfg>
10000efe:	437c                	lw	a5,68(a4)
10000f00:	76fd                	lui	a3,0xfffff
10000f02:	8ff5                	and	a5,a5,a3
10000f04:	7d07e793          	ori	a5,a5,2000
10000f08:	fc0106b7          	lui	a3,0xfc010
10000f0c:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000f0e:	8ff5                	and	a5,a5,a3
10000f10:	023906b7          	lui	a3,0x2390
10000f14:	8fd5                	or	a5,a5,a3
10000f16:	c37c                	sw	a5,68(a4)
10000f18:	8082                	ret

10000f1a <otp_apply_cfg>:
10000f1a:	400807b7          	lui	a5,0x40080
10000f1e:	1047a603          	lw	a2,260(a5) # 40080104 <__StackTop+0x2007c104>
10000f22:	fffc4737          	lui	a4,0xfffc4
10000f26:	177d                	addi	a4,a4,-1 # fffc3fff <__StackTop+0xdffbffff>
10000f28:	8e79                	and	a2,a2,a4
10000f2a:	20000737          	lui	a4,0x20000
10000f2e:	16470713          	addi	a4,a4,356 # 20000164 <g_otp_cfg>
10000f32:	00275683          	lhu	a3,2(a4)
10000f36:	8abd                	andi	a3,a3,15
10000f38:	06ba                	slli	a3,a3,0xe
10000f3a:	8ed1                	or	a3,a3,a2
10000f3c:	10d7a223          	sw	a3,260(a5)
10000f40:	1087a603          	lw	a2,264(a5)
10000f44:	76c1                	lui	a3,0xffff0
10000f46:	0ff68693          	addi	a3,a3,255 # ffff00ff <__StackTop+0xdffec0ff>
10000f4a:	8e75                	and	a2,a2,a3
10000f4c:	00474683          	lbu	a3,4(a4)
10000f50:	06a2                	slli	a3,a3,0x8
10000f52:	8ed1                	or	a3,a3,a2
10000f54:	10d7a423          	sw	a3,264(a5)
10000f58:	10c7a603          	lw	a2,268(a5)
10000f5c:	76e1                	lui	a3,0xffff8
10000f5e:	07f68693          	addi	a3,a3,127 # ffff807f <__StackTop+0xdfff407f>
10000f62:	8e75                	and	a2,a2,a3
10000f64:	00674683          	lbu	a3,6(a4)
10000f68:	069e                	slli	a3,a3,0x7
10000f6a:	8ed1                	or	a3,a3,a2
10000f6c:	10d7a623          	sw	a3,268(a5)
10000f70:	1107a603          	lw	a2,272(a5)
10000f74:	ff0406b7          	lui	a3,0xff040
10000f78:	16fd                	addi	a3,a3,-1 # ff03ffff <__StackTop+0xdf03bfff>
10000f7a:	8e75                	and	a2,a2,a3
10000f7c:	5f14                	lw	a3,56(a4)
10000f7e:	06ca                	slli	a3,a3,0x12
10000f80:	8ed1                	or	a3,a3,a2
10000f82:	10d7a823          	sw	a3,272(a5)
10000f86:	42002637          	lui	a2,0x42002
10000f8a:	4614                	lw	a3,8(a2)
10000f8c:	880007b7          	lui	a5,0x88000
10000f90:	17fd                	addi	a5,a5,-1 # 87ffffff <__StackTop+0x67ffbfff>
10000f92:	8efd                	and	a3,a3,a5
10000f94:	431c                	lw	a5,0(a4)
10000f96:	8bbd                	andi	a5,a5,15
10000f98:	07ee                	slli	a5,a5,0x1b
10000f9a:	8fd5                	or	a5,a5,a3
10000f9c:	c61c                	sw	a5,8(a2)
10000f9e:	8082                	ret
10000fa0:	5f4b4453          	.insn	4, 0x5f4b4453
10000fa4:	4556                	lw	a0,84(sp)
10000fa6:	5352                	lw	t1,52(sp)
10000fa8:	4f49                	li	t5,18
10000faa:	3a4e                	.insn	2, 0x3a4e
10000fac:	7825                	lui	a6,0xfffe9
10000fae:	0a20                	addi	s0,sp,280
10000fb0:	0000                	unimp
10000fb2:	0000                	unimp
10000fb4:	5f4b4453          	.insn	4, 0x5f4b4453
10000fb8:	4144                	lw	s1,4(a0)
10000fba:	4554                	lw	a3,12(a0)
10000fbc:	253a                	.insn	2, 0x253a
10000fbe:	2078                	.insn	2, 0x2078
10000fc0:	000a                	c.slli	zero,0x2
10000fc2:	0000                	unimp
10000fc4:	74697277          	.insn	4, 0x74697277
10000fc8:	5f65                	li	t5,-7
10000fca:	6461                	lui	s0,0x18
10000fcc:	7264                	.insn	2, 0x7264
10000fce:	775f 665f 6961      	.insn	6, 0x6961665f775f
10000fd4:	0a6c                	addi	a1,sp,284
10000fd6:	0000                	unimp
10000fd8:	74697277          	.insn	4, 0x74697277
10000fdc:	5f65                	li	t5,-7
10000fde:	6572                	.insn	2, 0x6572
10000fe0:	64615f67          	.insn	4, 0x64615f67
10000fe4:	7264                	.insn	2, 0x7264
10000fe6:	665f 6961 0a6c      	.insn	6, 0x0a6c6961665f
10000fec:	0000                	unimp
10000fee:	0000                	unimp
10000ff0:	74697277          	.insn	4, 0x74697277
10000ff4:	5f65                	li	t5,-7
10000ff6:	6164                	.insn	2, 0x6164
10000ff8:	6174                	.insn	2, 0x6174
10000ffa:	665f 6961 0a6c      	.insn	6, 0x0a6c6961665f
10001000:	0000                	unimp
10001002:	0000                	unimp
10001004:	5f72                	lw	t5,60(sp)
10001006:	74697277          	.insn	4, 0x74697277
1000100a:	5f65                	li	t5,-7
1000100c:	6461                	lui	s0,0x18
1000100e:	7264                	.insn	2, 0x7264
10001010:	775f 665f 6961      	.insn	6, 0x6961665f775f
10001016:	0a6c                	addi	a1,sp,284
10001018:	0000                	unimp
1000101a:	0000                	unimp
1000101c:	5f72                	lw	t5,60(sp)
1000101e:	74697277          	.insn	4, 0x74697277
10001022:	5f65                	li	t5,-7
10001024:	6572                	.insn	2, 0x6572
10001026:	64615f67          	.insn	4, 0x64615f67
1000102a:	7264                	.insn	2, 0x7264
1000102c:	665f 6961 0a6c      	.insn	6, 0x0a6c6961665f
10001032:	0000                	unimp
10001034:	5f72                	lw	t5,60(sp)
10001036:	74697277          	.insn	4, 0x74697277
1000103a:	5f65                	li	t5,-7
1000103c:	6461                	lui	s0,0x18
1000103e:	7264                	.insn	2, 0x7264
10001040:	725f 665f 6961      	.insn	6, 0x6961665f725f
10001046:	0a6c                	addi	a1,sp,284
10001048:	0000                	unimp
1000104a:	0000                	unimp
1000104c:	6176                	.insn	2, 0x6176
1000104e:	3a6c                	.insn	2, 0x3a6c
10001050:	6425                	lui	s0,0x9
10001052:	000a                	c.slli	zero,0x2
10001054:	0020                	addi	s0,sp,8
10001056:	0000                	unimp
10001058:	3130                	.insn	2, 0x3130
1000105a:	3332                	.insn	2, 0x3332
1000105c:	3534                	.insn	2, 0x3534
1000105e:	3736                	.insn	2, 0x3736
10001060:	3938                	.insn	2, 0x3938
10001062:	6261                	lui	tp,0x18
10001064:	66656463          	bltu	a0,t1,100016cc <__etext+0x5d0>
10001068:	0000                	unimp
1000106a:	0000                	unimp
1000106c:	3130                	.insn	2, 0x3130
1000106e:	3332                	.insn	2, 0x3332
10001070:	3534                	.insn	2, 0x3534
10001072:	3736                	.insn	2, 0x3736
10001074:	3938                	.insn	2, 0x3938
10001076:	4241                	li	tp,16
10001078:	46454443          	.insn	4, 0x46454443
1000107c:	0000                	unimp
1000107e:	0000                	unimp
10001080:	5245                	li	tp,-15
10001082:	4f52                	lw	t5,20(sp)
10001084:	0052                	c.slli	zero,0x14
10001086:	0000                	unimp
10001088:	05f4                	addi	a3,sp,716
1000108a:	1000                	addi	s0,sp,32
1000108c:	060c                	addi	a1,sp,768
1000108e:	1000                	addi	s0,sp,32
10001090:	06f6                	slli	a3,a3,0x1d
10001092:	1000                	addi	s0,sp,32
10001094:	06f6                	slli	a3,a3,0x1d
10001096:	1000                	addi	s0,sp,32
10001098:	06f6                	slli	a3,a3,0x1d
1000109a:	1000                	addi	s0,sp,32
1000109c:	06f6                	slli	a3,a3,0x1d
1000109e:	1000                	addi	s0,sp,32
100010a0:	06f6                	slli	a3,a3,0x1d
100010a2:	1000                	addi	s0,sp,32
100010a4:	06f6                	slli	a3,a3,0x1d
100010a6:	1000                	addi	s0,sp,32
100010a8:	06f6                	slli	a3,a3,0x1d
100010aa:	1000                	addi	s0,sp,32
100010ac:	05f0                	addi	a2,sp,716
100010ae:	1000                	addi	s0,sp,32
100010b0:	06f6                	slli	a3,a3,0x1d
100010b2:	1000                	addi	s0,sp,32
100010b4:	06f6                	slli	a3,a3,0x1d
100010b6:	1000                	addi	s0,sp,32
100010b8:	06f6                	slli	a3,a3,0x1d
100010ba:	1000                	addi	s0,sp,32
100010bc:	066e                	slli	a2,a2,0x1b
100010be:	1000                	addi	s0,sp,32
100010c0:	06f6                	slli	a3,a3,0x1d
100010c2:	1000                	addi	s0,sp,32
100010c4:	06f6                	slli	a3,a3,0x1d
100010c6:	1000                	addi	s0,sp,32
100010c8:	0622                	slli	a2,a2,0x8
100010ca:	1000                	addi	s0,sp,32
100010cc:	06f6                	slli	a3,a3,0x1d
100010ce:	1000                	addi	s0,sp,32
100010d0:	0662                	slli	a2,a2,0x18
100010d2:	1000                	addi	s0,sp,32
100010d4:	06f6                	slli	a3,a3,0x1d
100010d6:	1000                	addi	s0,sp,32
100010d8:	06f6                	slli	a3,a3,0x1d
100010da:	1000                	addi	s0,sp,32
100010dc:	066e                	slli	a2,a2,0x1b
100010de:	1000                	addi	s0,sp,32
100010e0:	06f6                	slli	a3,a3,0x1d
100010e2:	1000                	addi	s0,sp,32
100010e4:	060c                	addi	a1,sp,768
100010e6:	1000                	addi	s0,sp,32

Disassembly of section .data:

20000000 <__VECTOR_TABLE>:
	...
2000000c:	09a4 1000 0000 0000 0000 0000 0000 0000     ................
2000001c:	09a4 1000 0000 0000 0000 0000 0000 0000     ................
2000002c:	09a4 1000 0000 0000 0000 0000 0000 0000     ................
2000003c:	0000 0000 09a4 1000 09a4 1000 00c0 2000     ............... 
2000004c:	09a4 1000 09a4 1000 09a4 1000 09a4 1000     ................
2000005c:	09a4 1000 09a4 1000 0452 1000 09a4 1000     ........R.......
2000006c:	09a4 1000 09a4 1000 09a4 1000 09a4 1000     ................
2000007c:	09a4 1000 0456 1000 09a4 1000 09a4 1000     ....V...........
2000008c:	09a4 1000 09a4 1000 09a4 1000 09a4 1000     ................
2000009c:	09a4 1000 045a 1000 045e 1000 0462 1000     ....Z...^...b...
200000ac:	0466 1000 046a 1000 09a4 1000 046e 1000     f...j.......n...
200000bc:	0472 1000                                   r...

200000c0 <RADIO_DMA_Handler>:
}
200000c0:	30200073          	mret

200000c4 <poweron_unused_gpio_mask_parse_and_set>:
200000c4:	1171                	addi	sp,sp,-4
200000c6:	c022                	sw	s0,0(sp)
200000c8:	40010337          	lui	t1,0x40010
200000cc:	03032703          	lw	a4,48(t1) # 40010030 <__StackTop+0x2000c030>
200000d0:	fff54793          	not	a5,a0
200000d4:	8ff9                	and	a5,a5,a4
200000d6:	02f32823          	sw	a5,48(t1)
200000da:	20030313          	addi	t1,t1,512
200000de:	4291                	li	t0,4
200000e0:	40010437          	lui	s0,0x40010
200000e4:	21840413          	addi	s0,s0,536 # 40010218 <__StackTop+0x2000c218>
200000e8:	a025                	j	20000110 <poweron_unused_gpio_mask_parse_and_set+0x4c>
200000ea:	8105                	srli	a0,a0,0x1
200000ec:	0722                	slli	a4,a4,0x8
200000ee:	06a2                	slli	a3,a3,0x8
200000f0:	0785                	addi	a5,a5,1
200000f2:	00578a63          	beq	a5,t0,20000106 <poweron_unused_gpio_mask_parse_and_set+0x42>
200000f6:	00157593          	andi	a1,a0,1
200000fa:	d9e5                	beqz	a1,200000ea <poweron_unused_gpio_mask_parse_and_set+0x26>
200000fc:	fff74593          	not	a1,a4
20000100:	8e6d                	and	a2,a2,a1
20000102:	8e55                	or	a2,a2,a3
20000104:	b7dd                	j	200000ea <poweron_unused_gpio_mask_parse_and_set+0x26>
20000106:	00c3a023          	sw	a2,0(t2)
2000010a:	0311                	addi	t1,t1,4
2000010c:	00830b63          	beq	t1,s0,20000122 <poweron_unused_gpio_mask_parse_and_set+0x5e>
20000110:	839a                	mv	t2,t1
20000112:	00032603          	lw	a2,0(t1)
20000116:	0a000693          	li	a3,160
2000011a:	0ff00713          	li	a4,255
2000011e:	4781                	li	a5,0
20000120:	bfd9                	j	200000f6 <poweron_unused_gpio_mask_parse_and_set+0x32>
20000122:	4402                	lw	s0,0(sp)
20000124:	0111                	addi	sp,sp,4
20000126:	8082                	ret

20000128 <delay_us>:
20000128:	1171                	addi	sp,sp,-4
2000012a:	420007b7          	lui	a5,0x42000
2000012e:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
20000132:	c03e                	sw	a5,0(sp)
20000134:	420006b7          	lui	a3,0x42000
20000138:	1046a783          	lw	a5,260(a3) # 42000104 <__StackTop+0x21ffc104>
2000013c:	4702                	lw	a4,0(sp)
2000013e:	8f99                	sub	a5,a5,a4
20000140:	fea7ece3          	bltu	a5,a0,20000138 <delay_us+0x10>
20000144:	0111                	addi	sp,sp,4
20000146:	8082                	ret

20000148 <delay_ms>:
20000148:	1171                	addi	sp,sp,-4
2000014a:	c006                	sw	ra,0(sp)
2000014c:	3e800793          	li	a5,1000
20000150:	02f50533          	mul	a0,a0,a5
20000154:	3fd1                	jal	20000128 <delay_us>
20000156:	4082                	lw	ra,0(sp)
20000158:	0111                	addi	sp,sp,4
2000015a:	8082                	ret
