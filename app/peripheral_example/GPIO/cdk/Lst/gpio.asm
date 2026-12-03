
.//Obj/gpio.elf:     file format elf32-littleriscv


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
10000048:	6ee000ef          	jal	10000736 <sys_entry>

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
100000b8:	26b9                	jal	10000406 <log_dbg_init>
	
	log_printf("SDK_VERSION:%x \n",SDK_VERSION);
100000ba:	65c1                	lui	a1,0x10
100000bc:	10001537          	lui	a0,0x10001
100000c0:	10158593          	addi	a1,a1,257 # 10101 <__RAM_SIZE+0xc101>
100000c4:	c5450513          	addi	a0,a0,-940 # 10000c54 <otp_apply_cfg+0x88>
100000c8:	2685                	jal	10000428 <log_printf>
	log_printf("SDK_DATE:%x \n",SDK_DATE);
100000ca:	202605b7          	lui	a1,0x20260
100000ce:	10001537          	lui	a0,0x10001
100000d2:	61758593          	addi	a1,a1,1559 # 20260617 <__StackTop+0x25c617>
100000d6:	c6850513          	addi	a0,a0,-920 # 10000c68 <otp_apply_cfg+0x9c>
100000da:	26b9                	jal	10000428 <log_printf>
#endif
	
	//app
	app_main();
100000dc:	20b5                	jal	10000148 <app_main>

    return 0;
100000de:	4082                	lw	ra,0(sp)
100000e0:	4501                	li	a0,0
100000e2:	0111                	addi	sp,sp,4
100000e4:	8082                	ret

100000e6 <gpio_input_test>:
 *    - 循环检测并打印输入状态变化
 * @传入参数：无
 ************************************************************************************************/
void gpio_input_test(void)
{
	log_printf("%s \n",__FUNCTION__);
100000e6:	100015b7          	lui	a1,0x10001
100000ea:	10001537          	lui	a0,0x10001
{
100000ee:	1161                	addi	sp,sp,-8
	log_printf("%s \n",__FUNCTION__);
100000f0:	d2c58593          	addi	a1,a1,-724 # 10000d2c <__FUNCTION__.1>
100000f4:	c7850513          	addi	a0,a0,-904 # 10000c78 <otp_apply_cfg+0xac>
{
100000f8:	c206                	sw	ra,4(sp)
100000fa:	c022                	sw	s0,0(sp)
	log_printf("%s \n",__FUNCTION__);
100000fc:	2635                	jal	10000428 <log_printf>
    gpio_set_input(TEST_GPIO_INPUT_PULL_UP, GPIO_MODE_IN_PULL_UP);    // GPIO06上拉
100000fe:	02000593          	li	a1,32
10000102:	00080537          	lui	a0,0x80
10000106:	2e89                	jal	10000458 <gpio_set_input>
    gpio_set_input(TEST_GPIO_INPUT_PULL_DOWN, GPIO_MODE_IN_PULL_DOWN);// GPIO07下拉
10000108:	04000593          	li	a1,64
1000010c:	00100537          	lui	a0,0x100
10000110:	26a1                	jal	10000458 <gpio_set_input>
    
    while(1)
    {
        uint32_t status = gpio_read();
10000112:	2661                	jal	1000049a <gpio_read>
        // 检测GPIO06低电平
        if(!(status & TEST_GPIO_INPUT_PULL_UP)) {
10000114:	00c51793          	slli	a5,a0,0xc
        uint32_t status = gpio_read();
10000118:	842a                	mv	s0,a0
        if(!(status & TEST_GPIO_INPUT_PULL_UP)) {
1000011a:	0007c763          	bltz	a5,10000128 <gpio_input_test+0x42>
            log_printf("GPIO06 LOW detected\n");
1000011e:	10001537          	lui	a0,0x10001
10000122:	c8850513          	addi	a0,a0,-888 # 10000c88 <otp_apply_cfg+0xbc>
10000126:	2609                	jal	10000428 <log_printf>
        }
        // 检测GPIO07高电平
        if(status & TEST_GPIO_INPUT_PULL_DOWN) {
10000128:	00b41793          	slli	a5,s0,0xb
1000012c:	0007d763          	bgez	a5,1000013a <gpio_input_test+0x54>
            log_printf("GPIO07 HIGH detected\n");
10000130:	10001537          	lui	a0,0x10001
10000134:	ca050513          	addi	a0,a0,-864 # 10000ca0 <otp_apply_cfg+0xd4>
10000138:	2cc5                	jal	10000428 <log_printf>
        }
        delay_ms(100);
1000013a:	06400513          	li	a0,100
1000013e:	10000097          	auipc	ra,0x10000
10000142:	0a0080e7          	jalr	160(ra) # 200001de <delay_ms>
    {
10000146:	b7f1                	j	10000112 <gpio_input_test+0x2c>

10000148 <app_main>:
 *    - 通过注释切换不同测试模式
 *    - 当前启用中断测试模式
 * @传入参数：无
 ************************************************************************************************/
int app_main(void)
{
10000148:	1171                	addi	sp,sp,-4
1000014a:	c006                	sw	ra,0(sp)
    WDT_DIS();
1000014c:	400007b7          	lui	a5,0x40000
10000150:	1007a223          	sw	zero,260(a5) # 40000104 <__StackTop+0x1fffc104>
	//GPIO输出测试例程
//	gpio_output_test();
	
	//GPIO输入测试例程
	gpio_input_test();
10000154:	3f49                	jal	100000e6 <gpio_input_test>

10000156 <UART1_Handler>:
}

ATTRIBUTE_ISR void UART1_Handler(void)
{

}
10000156:	30200073          	mret

1000015a <WDT_Handler>:
ATTRIBUTE_ISR void GPADC_Handler(void)
{

}

ATTRIBUTE_ISR void WDT_Handler(void)
1000015a:	30200073          	mret

1000015e <TIMER0_Handler>:
//ATTRIBUTE_ISR void GPIO_Handler(void)
//{
	
//}

ATTRIBUTE_ISR void TIMER0_Handler(void)
1000015e:	30200073          	mret

10000162 <TIMER1_Handler>:
{

}

ATTRIBUTE_ISR void TIMER1_Handler(void)
10000162:	30200073          	mret

10000166 <TIMER2_Handler>:
{

}

ATTRIBUTE_ISR void TIMER2_Handler(void)
10000166:	30200073          	mret

1000016a <TIMER3_Handler>:
{

}

ATTRIBUTE_ISR void TIMER3_Handler(void)
1000016a:	30200073          	mret

1000016e <TIMER4_Handler>:
{

}

ATTRIBUTE_ISR void TIMER4_Handler(void)
1000016e:	30200073          	mret

10000172 <TIMER6_Handler>:
// ATTRIBUTE_ISR void TIMER5_Handler(void)
// {

// }

ATTRIBUTE_ISR void TIMER6_Handler(void)
10000172:	30200073          	mret

10000176 <TIMER7_Handler>:
{

}

ATTRIBUTE_ISR void TIMER7_Handler(void)
10000176:	30200073          	mret

1000017a <print_string_to_buf>:

#if(LOG_ENABLE)

static void print_string_to_buf(uint8_t* uartSndBuf, uint8_t* uartSndBufUseLen, uint8_t* buf, int len)
{
	for(uint8_t i = 0; i < len; i ++)
1000017a:	4781                	li	a5,0
	{
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
1000017c:	0c700313          	li	t1,199
	for(uint8_t i = 0; i < len; i ++)
10000180:	00d7c363          	blt	a5,a3,10000186 <print_string_to_buf+0xc>
		}
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];

		*uartSndBufUseLen = *uartSndBufUseLen+1;
	}
}
10000184:	8082                	ret
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
10000186:	0005c703          	lbu	a4,0(a1)
1000018a:	fee36de3          	bltu	t1,a4,10000184 <print_string_to_buf+0xa>
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
1000018e:	00f602b3          	add	t0,a2,a5
10000192:	0002c283          	lbu	t0,0(t0)
10000196:	972a                	add	a4,a4,a0
	for(uint8_t i = 0; i < len; i ++)
10000198:	0785                	addi	a5,a5,1
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
1000019a:	00570023          	sb	t0,0(a4)
		*uartSndBufUseLen = *uartSndBufUseLen+1;
1000019e:	0005c703          	lbu	a4,0(a1)
	for(uint8_t i = 0; i < len; i ++)
100001a2:	0ff7f793          	zext.b	a5,a5
		*uartSndBufUseLen = *uartSndBufUseLen+1;
100001a6:	0705                	addi	a4,a4,1
100001a8:	00e58023          	sb	a4,0(a1)
	for(uint8_t i = 0; i < len; i ++)
100001ac:	bfd1                	j	10000180 <print_string_to_buf+0x6>

100001ae <dbg_print_string_raw>:

void dbg_print_string_raw(const char *format, va_list vaArgP)
{
100001ae:	f0810113          	addi	sp,sp,-248
100001b2:	d7a6                	sw	s1,236(sp)
100001b4:	db86                	sw	ra,244(sp)
100001b6:	d9a2                	sw	s0,240(sp)
100001b8:	c02a                	sw	a0,0(sp)
100001ba:	84ae                	mv	s1,a1
    char *pcStr, pcBuf[16], cFill;
    char HexFormat = 0;
    static const char* const g_pcHex1 = "0123456789abcdef";
    static const char* const g_pcHex2 = "0123456789ABCDEF";
    uint8_t uart_tx_buff[DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE];
    uint8_t uart_tx_local_ptr = 0;
100001bc:	000107a3          	sb	zero,15(sp)
    char HexFormat = 0;
100001c0:	c402                	sw	zero,8(sp)

    while(*format)
100001c2:	4782                	lw	a5,0(sp)
100001c4:	0007c703          	lbu	a4,0(a5)
100001c8:	e721                	bnez	a4,10000210 <dbg_print_string_raw+0x62>
                }
            }//switch
        }//if
    }//while
    // Send packet
    uart_send(LOG_UART, uart_tx_buff, uart_tx_local_ptr);
100001ca:	00f14603          	lbu	a2,15(sp)
100001ce:	104c                	addi	a1,sp,36
100001d0:	41001537          	lui	a0,0x41001
100001d4:	219d                	jal	1000063a <uart_send>
}
100001d6:	50de                	lw	ra,244(sp)
100001d8:	544e                	lw	s0,240(sp)
100001da:	54be                	lw	s1,236(sp)
100001dc:	0f810113          	addi	sp,sp,248
100001e0:	8082                	ret
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
100001e2:	0685                	addi	a3,a3,1
100001e4:	4782                	lw	a5,0(sp)
100001e6:	00d78433          	add	s0,a5,a3
100001ea:	00044703          	lbu	a4,0(s0)
100001ee:	1cc70663          	beq	a4,a2,100003ba <dbg_print_string_raw+0x20c>
100001f2:	fb65                	bnez	a4,100001e2 <dbg_print_string_raw+0x34>
        if(ulIdx>0)
100001f4:	ce81                	beqz	a3,1000020c <dbg_print_string_raw+0x5e>
            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format, ulIdx);
100001f6:	4602                	lw	a2,0(sp)
100001f8:	00f10593          	addi	a1,sp,15
100001fc:	1048                	addi	a0,sp,36
100001fe:	c23a                	sw	a4,4(sp)
10000200:	3fad                	jal	1000017a <print_string_to_buf>
        if(*format == '%')
10000202:	4712                	lw	a4,4(sp)
10000204:	02500693          	li	a3,37
10000208:	1ad70b63          	beq	a4,a3,100003be <dbg_print_string_raw+0x210>
        format += ulIdx;
1000020c:	c022                	sw	s0,0(sp)
1000020e:	bf55                	j	100001c2 <dbg_print_string_raw+0x14>
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
10000210:	4681                	li	a3,0
10000212:	02500613          	li	a2,37
10000216:	b7f9                	j	100001e4 <dbg_print_string_raw+0x36>
           switch(*format++)
10000218:	f9d70713          	addi	a4,a4,-99
1000021c:	0ff77713          	zext.b	a4,a4
10000220:	465d                	li	a2,23
10000222:	1ce66c63          	bltu	a2,a4,100003fa <dbg_print_string_raw+0x24c>
10000226:	10001637          	lui	a2,0x10001
1000022a:	070a                	slli	a4,a4,0x2
1000022c:	d3c60613          	addi	a2,a2,-708 # 10000d3c <__FUNCTION__.1+0x10>
10000230:	9732                	add	a4,a4,a2
10000232:	4318                	lw	a4,0(a4)
10000234:	8702                	jr	a4
10000236:	05800693          	li	a3,88
1000023a:	1cd71063          	bne	a4,a3,100003fa <dbg_print_string_raw+0x24c>
                    ulValue = va_arg(vaArgP, unsigned long);
1000023e:	00448793          	addi	a5,s1,4
10000242:	c23e                	sw	a5,4(sp)
10000244:	409c                	lw	a5,0(s1)
                     HexFormat='x';
10000246:	c43a                	sw	a4,8(sp)
                    ulNeg = 0;
10000248:	4581                	li	a1,0
                    ulBase = 16;
1000024a:	4741                	li	a4,16
                    ulValue = va_arg(vaArgP, unsigned long);
1000024c:	c83e                	sw	a5,16(sp)
                    for(ulIdx = 1;
1000024e:	4505                	li	a0,1
                        (((ulIdx * ulBase) <= ulValue) &&
10000250:	02e536b3          	mulhu	a3,a0,a4
10000254:	02e50633          	mul	a2,a0,a4
10000258:	00d036b3          	snez	a3,a3
1000025c:	00c7e463          	bltu	a5,a2,10000264 <dbg_print_string_raw+0xb6>
10000260:	12068063          	beqz	a3,10000380 <dbg_print_string_raw+0x1d2>
                    if(ulNeg)
10000264:	4681                	li	a3,0
10000266:	cd81                	beqz	a1,1000027e <dbg_print_string_raw+0xd0>
                    if(ulNeg && (cFill == '0'))
10000268:	03000613          	li	a2,48
                        ulCount--;
1000026c:	147d                	addi	s0,s0,-1
                    if(ulNeg && (cFill == '0'))
1000026e:	00c39863          	bne	t2,a2,1000027e <dbg_print_string_raw+0xd0>
                        pcBuf[ulPos++] = '-';
10000272:	02d00693          	li	a3,45
10000276:	00d10a23          	sb	a3,20(sp)
1000027a:	86ae                	mv	a3,a1
                        ulNeg = 0;
1000027c:	4581                	li	a1,0
                    if((ulCount > 1) && (ulCount < 16))
1000027e:	ffe40313          	addi	t1,s0,-2
10000282:	42b5                	li	t0,13
10000284:	0850                	addi	a2,sp,20
10000286:	0062ef63          	bltu	t0,t1,100002a4 <dbg_print_string_raw+0xf6>
                        for(ulCount--; ulCount; ulCount--)
1000028a:	fff40313          	addi	t1,s0,-1
1000028e:	00d602b3          	add	t0,a2,a3
                            pcBuf[ulPos++] = cFill;
10000292:	00728023          	sb	t2,0(t0)
                        for(ulCount--; ulCount; ulCount--)
10000296:	137d                	addi	t1,t1,-1
10000298:	0285                	addi	t0,t0,1
1000029a:	fe031ce3          	bnez	t1,10000292 <dbg_print_string_raw+0xe4>
1000029e:	9436                	add	s0,s0,a3
100002a0:	fff40693          	addi	a3,s0,-1
                    if(ulNeg)
100002a4:	c991                	beqz	a1,100002b8 <dbg_print_string_raw+0x10a>
                        pcBuf[ulPos++] = '-';
100002a6:	0e068593          	addi	a1,a3,224
100002aa:	0060                	addi	s0,sp,12
100002ac:	95a2                	add	a1,a1,s0
100002ae:	02d00313          	li	t1,45
100002b2:	f2658423          	sb	t1,-216(a1)
100002b6:	0685                	addi	a3,a3,1
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
100002b8:	100015b7          	lui	a1,0x10001
100002bc:	d1058393          	addi	t2,a1,-752 # 10000d10 <otp_apply_cfg+0x144>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
100002c0:	100015b7          	lui	a1,0x10001
100002c4:	07800413          	li	s0,120
100002c8:	cfc58593          	addi	a1,a1,-772 # 10000cfc <otp_apply_cfg+0x130>
                    for(; ulIdx; ulIdx /= ulBase)
100002cc:	ed4d                	bnez	a0,10000386 <dbg_print_string_raw+0x1d8>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcBuf, ulPos);
100002ce:	00f10593          	addi	a1,sp,15
100002d2:	1048                	addi	a0,sp,36
100002d4:	355d                	jal	1000017a <print_string_to_buf>
                    break;
100002d6:	4492                	lw	s1,4(sp)
100002d8:	b5ed                	j	100001c2 <dbg_print_string_raw+0x14>
                    if((format[-1] == '0') && (ulCount == 0))
100002da:	03000613          	li	a2,48
100002de:	00c71463          	bne	a4,a2,100002e6 <dbg_print_string_raw+0x138>
100002e2:	e011                	bnez	s0,100002e6 <dbg_print_string_raw+0x138>
                        cFill = '0';
100002e4:	83ba                	mv	t2,a4
                    ulCount *= 10;
100002e6:	4629                	li	a2,10
100002e8:	02c40633          	mul	a2,s0,a2
100002ec:	fd060613          	addi	a2,a2,-48
                    ulCount += format[-1] - '0';
100002f0:	00c70433          	add	s0,a4,a2
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
100002f4:	4602                	lw	a2,0(sp)
100002f6:	a8e9                	j	100003d0 <dbg_print_string_raw+0x222>
                    ulValue = va_arg(vaArgP, unsigned long);
100002f8:	409c                	lw	a5,0(s1)
100002fa:	00448413          	addi	s0,s1,4
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)&ulValue, 1);
100002fe:	4685                	li	a3,1
10000300:	0810                	addi	a2,sp,16
10000302:	00f10593          	addi	a1,sp,15
10000306:	1048                	addi	a0,sp,36
                    ulValue = va_arg(vaArgP, unsigned long);
10000308:	c83e                	sw	a5,16(sp)
1000030a:	84a2                	mv	s1,s0
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)&ulValue, 1);
1000030c:	35bd                	jal	1000017a <print_string_to_buf>
                    break;
1000030e:	bd55                	j	100001c2 <dbg_print_string_raw+0x14>
                    ulValue = va_arg(vaArgP, unsigned long);
10000310:	00448793          	addi	a5,s1,4
10000314:	c23e                	sw	a5,4(sp)
10000316:	409c                	lw	a5,0(s1)
                    if((long)ulValue < 0)
10000318:	0407db63          	bgez	a5,1000036e <dbg_print_string_raw+0x1c0>
                        ulValue = -(long)ulValue;
1000031c:	40f007b3          	neg	a5,a5
                        ulNeg = 1;
10000320:	4585                	li	a1,1
                    ulBase = 10;
10000322:	4729                	li	a4,10
10000324:	b725                	j	1000024c <dbg_print_string_raw+0x9e>
                    pcStr = va_arg(vaArgP, char *);
10000326:	4090                	lw	a2,0(s1)
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
10000328:	4681                	li	a3,0
1000032a:	00d60733          	add	a4,a2,a3
1000032e:	00074703          	lbu	a4,0(a4)
10000332:	eb19                	bnez	a4,10000348 <dbg_print_string_raw+0x19a>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcStr, ulIdx);
10000334:	00f10593          	addi	a1,sp,15
10000338:	1048                	addi	a0,sp,36
1000033a:	c236                	sw	a3,4(sp)
1000033c:	3d3d                	jal	1000017a <print_string_to_buf>
                    if(ulCount > ulIdx)
1000033e:	4692                	lw	a3,4(sp)
10000340:	0086e663          	bltu	a3,s0,1000034c <dbg_print_string_raw+0x19e>
                    pcStr = va_arg(vaArgP, char *);
10000344:	0491                	addi	s1,s1,4
10000346:	bdb5                	j	100001c2 <dbg_print_string_raw+0x14>
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
10000348:	0685                	addi	a3,a3,1
1000034a:	b7c5                	j	1000032a <dbg_print_string_raw+0x17c>
                        ulCount -= ulIdx;
1000034c:	8c15                	sub	s0,s0,a3
                            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)" ", 1);
1000034e:	10001637          	lui	a2,0x10001
10000352:	4685                	li	a3,1
10000354:	cf860613          	addi	a2,a2,-776 # 10000cf8 <otp_apply_cfg+0x12c>
10000358:	00f10593          	addi	a1,sp,15
1000035c:	1048                	addi	a0,sp,36
1000035e:	147d                	addi	s0,s0,-1
10000360:	3d29                	jal	1000017a <print_string_to_buf>
                        while(ulCount--)
10000362:	f475                	bnez	s0,1000034e <dbg_print_string_raw+0x1a0>
10000364:	b7c5                	j	10000344 <dbg_print_string_raw+0x196>
                    ulValue = va_arg(vaArgP, unsigned long);
10000366:	00448793          	addi	a5,s1,4
1000036a:	c23e                	sw	a5,4(sp)
1000036c:	409c                	lw	a5,0(s1)
                        ulNeg = 0;
1000036e:	4581                	li	a1,0
10000370:	bf4d                	j	10000322 <dbg_print_string_raw+0x174>
                    ulValue = va_arg(vaArgP, unsigned long);
10000372:	00448793          	addi	a5,s1,4
10000376:	c23e                	sw	a5,4(sp)
                     HexFormat='x';
10000378:	07800713          	li	a4,120
                    ulValue = va_arg(vaArgP, unsigned long);
1000037c:	409c                	lw	a5,0(s1)
                     HexFormat='x';
1000037e:	b5e1                	j	10000246 <dbg_print_string_raw+0x98>
                        ulIdx *= ulBase, ulCount--)
10000380:	147d                	addi	s0,s0,-1
10000382:	8532                	mv	a0,a2
10000384:	b5f1                	j	10000250 <dbg_print_string_raw+0xa2>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
10000386:	02a7d333          	divu	t1,a5,a0
1000038a:	44a2                	lw	s1,8(sp)
1000038c:	02e37333          	remu	t1,t1,a4
10000390:	00849d63          	bne	s1,s0,100003aa <dbg_print_string_raw+0x1fc>
10000394:	932e                	add	t1,t1,a1
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
10000396:	00034303          	lbu	t1,0(t1)
1000039a:	00d602b3          	add	t0,a2,a3
1000039e:	0685                	addi	a3,a3,1
100003a0:	00628023          	sb	t1,0(t0)
                    for(; ulIdx; ulIdx /= ulBase)
100003a4:	02e55533          	divu	a0,a0,a4
100003a8:	b715                	j	100002cc <dbg_print_string_raw+0x11e>
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
100003aa:	931e                	add	t1,t1,t2
100003ac:	b7ed                	j	10000396 <dbg_print_string_raw+0x1e8>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format - 1, 1);
100003ae:	4685                	li	a3,1
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)"ERROR", 5);
100003b0:	00f10593          	addi	a1,sp,15
100003b4:	1048                	addi	a0,sp,36
100003b6:	33d1                	jal	1000017a <print_string_to_buf>
                    break;
100003b8:	b529                	j	100001c2 <dbg_print_string_raw+0x14>
        if(ulIdx>0)
100003ba:	e2069ee3          	bnez	a3,100001f6 <dbg_print_string_raw+0x48>
            format++;
100003be:	00140613          	addi	a2,s0,1
            cFill = ' ';
100003c2:	02000393          	li	t2,32
            ulCount = 0;
100003c6:	4401                	li	s0,0
           switch(*format++)
100003c8:	07a00693          	li	a3,122
100003cc:	06200593          	li	a1,98
100003d0:	00064703          	lbu	a4,0(a2)
100003d4:	00160793          	addi	a5,a2,1
100003d8:	c03e                	sw	a5,0(sp)
100003da:	02e6e063          	bltu	a3,a4,100003fa <dbg_print_string_raw+0x24c>
100003de:	e2e5ede3          	bltu	a1,a4,10000218 <dbg_print_string_raw+0x6a>
100003e2:	03900513          	li	a0,57
100003e6:	e4e568e3          	bltu	a0,a4,10000236 <dbg_print_string_raw+0x88>
100003ea:	02f00513          	li	a0,47
100003ee:	eee566e3          	bltu	a0,a4,100002da <dbg_print_string_raw+0x12c>
100003f2:	02500693          	li	a3,37
100003f6:	fad70ce3          	beq	a4,a3,100003ae <dbg_print_string_raw+0x200>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)"ERROR", 5);
100003fa:	10001637          	lui	a2,0x10001
100003fe:	4695                	li	a3,5
10000400:	d2460613          	addi	a2,a2,-732 # 10000d24 <otp_apply_cfg+0x158>
10000404:	b775                	j	100003b0 <dbg_print_string_raw+0x202>

10000406 <log_dbg_init>:

void log_dbg_init(void)
{
10000406:	1171                	addi	sp,sp,-4
	gpio_set_func(LOG_UART_RX_PIN, LOG_UART_RX_FUNC|0x20);
10000408:	02800593          	li	a1,40
1000040c:	4521                	li	a0,8
{
1000040e:	c006                	sw	ra,0(sp)
	gpio_set_func(LOG_UART_RX_PIN, LOG_UART_RX_FUNC|0x20);
10000410:	280d                	jal	10000442 <gpio_set_func>
    gpio_set_func(LOG_UART_TX_PIN, LOG_UART_TX_FUNC);
10000412:	45a5                	li	a1,9
10000414:	852e                	mv	a0,a1
10000416:	2035                	jal	10000442 <gpio_set_func>
	
    uart_init(LOG_UART, LOG_UART_BAUDRATE);
}
10000418:	4082                	lw	ra,0(sp)
    uart_init(LOG_UART, LOG_UART_BAUDRATE);
1000041a:	65f1                	lui	a1,0x1c
1000041c:	20058593          	addi	a1,a1,512 # 1c200 <__RAM_SIZE+0x18200>
10000420:	41001537          	lui	a0,0x41001
}
10000424:	0111                	addi	sp,sp,4
    uart_init(LOG_UART, LOG_UART_BAUDRATE);
10000426:	aa21                	j	1000053e <uart_init>

10000428 <log_printf>:

    return 0;
}

void log_printf(const char *format, ...)
{
10000428:	1111                	addi	sp,sp,-28
1000042a:	c42e                	sw	a1,8(sp)
	va_list ap;

	va_start(ap, format);
1000042c:	002c                	addi	a1,sp,8
{
1000042e:	c206                	sw	ra,4(sp)
10000430:	c632                	sw	a2,12(sp)
10000432:	c836                	sw	a3,16(sp)
10000434:	ca3a                	sw	a4,20(sp)
10000436:	cc3e                	sw	a5,24(sp)
	va_start(ap, format);
10000438:	c02e                	sw	a1,0(sp)

    dbg_print_string_raw(format, ap);
1000043a:	3b95                	jal	100001ae <dbg_print_string_raw>

    va_end(ap);
}
1000043c:	4092                	lw	ra,4(sp)
1000043e:	0171                	addi	sp,sp,28
10000440:	8082                	ret

10000442 <gpio_set_func>:
 * @note This function directly writes to the GPIO configuration register.
 *       Bit[7:5]: Mode selection, Bit[4:0]: Function selection
 */
void gpio_set_func(ENUM_GPIO_PIN pin, uint8_t func_code)
{
    if(!VALID_PIN(pin)) return;
10000442:	47dd                	li	a5,23
10000444:	00a7e963          	bltu	a5,a0,10000456 <gpio_set_func+0x14>

    /* Direct register access with boundary check */
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10000448:	400107b7          	lui	a5,0x40010
1000044c:	20078793          	addi	a5,a5,512 # 40010200 <__StackTop+0x2000c200>
10000450:	953e                	add	a0,a0,a5
10000452:	00b50023          	sb	a1,0(a0) # 41001000 <__StackTop+0x20ffd000>
}
10000456:	8082                	ret

10000458 <gpio_set_input>:
 * @param mode Input mode configuration (pull-up/pull-down/etc)
 * 
 * @see ENUM_GPIO_MODE for available input modes
 */
void gpio_set_input(uint32_t gpio_bits,ENUM_GPIO_MODE mode)
{
10000458:	1141                	addi	sp,sp,-16
1000045a:	c422                	sw	s0,8(sp)
1000045c:	c226                	sw	s1,4(sp)
1000045e:	c606                	sw	ra,12(sp)
10000460:	842a                	mv	s0,a0
	uint32_t cfg_val = (mode&0xE0)| 0x0;
10000462:	0e05f593          	andi	a1,a1,224
    for (int i = 0; i < GPIO_MAX; i++)
10000466:	4481                	li	s1,0
    {
		if(gpio_bits&(0x1<<i))
10000468:	4785                	li	a5,1
1000046a:	009797b3          	sll	a5,a5,s1
1000046e:	8fe1                	and	a5,a5,s0
10000470:	c789                	beqz	a5,1000047a <gpio_set_input+0x22>

        gpio_set_func(i, cfg_val);
10000472:	8526                	mv	a0,s1
10000474:	c02e                	sw	a1,0(sp)
10000476:	37f1                	jal	10000442 <gpio_set_func>
10000478:	4582                	lw	a1,0(sp)
    for (int i = 0; i < GPIO_MAX; i++)
1000047a:	0485                	addi	s1,s1,1
1000047c:	47e1                	li	a5,24
1000047e:	fef495e3          	bne	s1,a5,10000468 <gpio_set_input+0x10>
    }

	GPIO_INOUT->GPIO_OE &=~gpio_bits;
10000482:	400107b7          	lui	a5,0x40010
10000486:	5b98                	lw	a4,48(a5)
10000488:	fff44413          	not	s0,s0
}
1000048c:	40b2                	lw	ra,12(sp)
	GPIO_INOUT->GPIO_OE &=~gpio_bits;
1000048e:	8c79                	and	s0,s0,a4
10000490:	db80                	sw	s0,48(a5)
}
10000492:	4422                	lw	s0,8(sp)
10000494:	4492                	lw	s1,4(sp)
10000496:	0141                	addi	sp,sp,16
10000498:	8082                	ret

1000049a <gpio_read>:
 * @brief Read entire GPIO input register
 * @return uint32_t Current state of all GPIO inputs (bitmask)
 */
uint32_t gpio_read(void)
{
	return GPIO_INOUT->GPIO_I;
1000049a:	400107b7          	lui	a5,0x40010
1000049e:	5388                	lw	a0,32(a5)
}
100004a0:	8082                	ret

100004a2 <gpio_get_int_status>:
	NVIC_EnableIRQ(GPIO_IRQn);

}
uint32_t gpio_get_int_status(void)
{
	return GPIO_INTR->GPIO_MIS;
100004a2:	400107b7          	lui	a5,0x40010
100004a6:	14078793          	addi	a5,a5,320 # 40010140 <__StackTop+0x2000c140>
100004aa:	5388                	lw	a0,32(a5)
}
100004ac:	8082                	ret

100004ae <gpio_int_clear>:
void gpio_int_clear(uint32_t gpio_bits)
{
	GPIO_INTR->GPIO_MIS |= gpio_bits;;
100004ae:	400107b7          	lui	a5,0x40010
100004b2:	14078793          	addi	a5,a5,320 # 40010140 <__StackTop+0x2000c140>
100004b6:	5398                	lw	a4,32(a5)
100004b8:	8f49                	or	a4,a4,a0
100004ba:	d398                	sw	a4,32(a5)
	GPIO_INTR->GPIO_IS |= gpio_bits;
100004bc:	4b98                	lw	a4,16(a5)
100004be:	8f49                	or	a4,a4,a0
100004c0:	cb98                	sw	a4,16(a5)
}
100004c2:	8082                	ret

100004c4 <get_uart_clk>:
 * 
 * @note Checks SYS_CLKSEL register configuration
 */
uint32_t get_uart_clk(void)
{
    if( SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL == 2)
100004c4:	400007b7          	lui	a5,0x40000
100004c8:	53dc                	lw	a5,36(a5)
100004ca:	4709                	li	a4,2
100004cc:	83a9                	srli	a5,a5,0xa
100004ce:	8b8d                	andi	a5,a5,3
100004d0:	00e79763          	bne	a5,a4,100004de <get_uart_clk+0x1a>
    {
        return 48000000;
100004d4:	02dc7537          	lui	a0,0x2dc7
100004d8:	c0050513          	addi	a0,a0,-1024 # 2dc6c00 <__ROM_SIZE+0x2d86c00>
100004dc:	8082                	ret
    }
    else
    {
        return 24000000;
100004de:	016e3537          	lui	a0,0x16e3
100004e2:	60050513          	addi	a0,a0,1536 # 16e3600 <__ROM_SIZE+0x16a3600>
    }
}
100004e6:	8082                	ret

100004e8 <uart_set_baudrate>:
 * 2. Set Divisor Latch Access Bit (DLAB)
 * 3. Program DLL/DLH/DLF registers
 * 4. Clear DLAB
 */
void uart_set_baudrate(UART_Sel_e uartx, UART_BAUDRATE_E baudrate)
{
100004e8:	1141                	addi	sp,sp,-16
100004ea:	c606                	sw	ra,12(sp)
100004ec:	c422                	sw	s0,8(sp)
100004ee:	c226                	sw	s1,4(sp)
100004f0:	c02a                	sw	a0,0(sp)
100004f2:	84ae                	mv	s1,a1
	UART_Type *UARTx = (UART_Type*)uartx;

    int divisor = ((get_uart_clk() / baudrate) >> 4);
100004f4:	3fc1                	jal	100004c4 <get_uart_clk>
100004f6:	02955433          	divu	s0,a0,s1
	
	int fract = (get_uart_clk() / baudrate)&0xF;
100004fa:	37e9                	jal	100004c4 <get_uart_clk>
	
    //Set Divisor Latch Access Bit (DLAB)
    UARTx->LCR_b.DLAB = 1;
100004fc:	4782                	lw	a5,0(sp)
    UARTx->DLH = (divisor >> 8) & 0xff;
    UARTx->DLF = fract;
    
    //Clear DLAB
    UARTx->LCR_b.DLAB = 0;
}
100004fe:	40b2                	lw	ra,12(sp)
    UARTx->LCR_b.DLAB = 1;
10000500:	00c7c703          	lbu	a4,12(a5) # 4000000c <__StackTop+0x1fffc00c>
10000504:	f8076713          	ori	a4,a4,-128
10000508:	00e78623          	sb	a4,12(a5)
	int fract = (get_uart_clk() / baudrate)&0xF;
1000050c:	02955533          	divu	a0,a0,s1
    int divisor = ((get_uart_clk() / baudrate) >> 4);
10000510:	8011                	srli	s0,s0,0x4
    UARTx->DLL = divisor & 0xff;
10000512:	0ff47713          	zext.b	a4,s0
    UARTx->DLH = (divisor >> 8) & 0xff;
10000516:	8421                	srai	s0,s0,0x8
    UARTx->DLL = divisor & 0xff;
10000518:	00e78023          	sb	a4,0(a5)
    UARTx->DLH = (divisor >> 8) & 0xff;
1000051c:	0ff47413          	zext.b	s0,s0
10000520:	00878223          	sb	s0,4(a5)
}
10000524:	4422                	lw	s0,8(sp)
10000526:	4492                	lw	s1,4(sp)
    UARTx->DLF = fract;
10000528:	893d                	andi	a0,a0,15
1000052a:	0ca78023          	sb	a0,192(a5)
    UARTx->LCR_b.DLAB = 0;
1000052e:	00c7c703          	lbu	a4,12(a5)
10000532:	07f77713          	andi	a4,a4,127
10000536:	00e78623          	sb	a4,12(a5)
}
1000053a:	0141                	addi	sp,sp,16
1000053c:	8082                	ret

1000053e <uart_init>:
 * - 8 data bits, 1 stop bit, no parity
 * - FIFO enabled with selected trigger level
 * - Receiver interrupt enabled
 */
void uart_init(UART_Sel_e uartx, UART_BAUDRATE_E baudrate)
{
1000053e:	1151                	addi	sp,sp,-12
10000540:	c222                	sw	s0,4(sp)
	UART_Type *UARTx = (UART_Type*)uartx;
    
    //Clock select: 24MHz
    SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = 1;
10000542:	40000737          	lui	a4,0x40000
{
10000546:	c406                	sw	ra,8(sp)
    SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = 1;
10000548:	535c                	lw	a5,36(a4)
1000054a:	76fd                	lui	a3,0xfffff
1000054c:	3ff68693          	addi	a3,a3,1023 # fffff3ff <__StackTop+0xdfffb3ff>
10000550:	8ff5                	and	a5,a5,a3
10000552:	4007e793          	ori	a5,a5,1024
10000556:	d35c                	sw	a5,36(a4)

    //make uart device in idle state before starting to config
	uint8_t uart_id =(uartx == UART0)?0:1;    //modify, 20250502
10000558:	befff7b7          	lui	a5,0xbefff
1000055c:	97aa                	add	a5,a5,a0
1000055e:	00f037b3          	snez	a5,a5
	RESET_UART(uart_id);
10000562:	07a9                	addi	a5,a5,10 # befff00a <__StackTop+0x9effb00a>
10000564:	4685                	li	a3,1
10000566:	00f697b3          	sll	a5,a3,a5
1000056a:	c71c                	sw	a5,8(a4)
{
1000056c:	842a                	mv	s0,a0
	RESET_UART(uart_id);
1000056e:	c002                	sw	zero,0(sp)
10000570:	4725                	li	a4,9
10000572:	4782                	lw	a5,0(sp)
10000574:	0af75f63          	bge	a4,a5,10000632 <uart_init+0xf4>
10000578:	400007b7          	lui	a5,0x40000
1000057c:	0007a423          	sw	zero,8(a5) # 40000008 <__StackTop+0x1fffc008>
    
    //Baudrate config
    uart_set_baudrate(uartx, baudrate);
10000580:	8522                	mv	a0,s0
10000582:	379d                	jal	100004e8 <uart_set_baudrate>

    //SetParity: NONE
    UARTx->LCR &= (~LCR_PARITY_ENABLE);
10000584:	00c44783          	lbu	a5,12(s0)
  \param [in]      IRQn  Interrupt number.
  \param [in]  priority  Priority to set.
 */
__STATIC_INLINE void csi_vic_set_prio(int32_t IRQn, uint32_t priority)
{
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
10000588:	e08006b7          	lui	a3,0xe0800
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
1000058c:	4621                	li	a2,8
1000058e:	0f77f793          	andi	a5,a5,247
10000592:	00f40623          	sb	a5,12(s0)

    //SetWordSize: LCR_WORD_SIZE_8
    UARTx->LCR |= LCR_WORD_SIZE_8;
10000596:	00c44783          	lbu	a5,12(s0)
    UARTx->FCR_b.RT = 1;
    
    uint32_t irq_n  = (uartx == UART0)?UART0_IRQn:UART1_IRQn;
    NVIC_SetPriority(irq_n, IRQ_HIGH_PRIORITY);
    NVIC_EnableIRQ(irq_n);
}
1000059a:	40a2                	lw	ra,8(sp)
    UARTx->LCR |= LCR_WORD_SIZE_8;
1000059c:	0037e793          	ori	a5,a5,3
100005a0:	00f40623          	sb	a5,12(s0)
    UARTx->LCR &= LCR_STOP_BIT1;
100005a4:	00c44783          	lbu	a5,12(s0)
100005a8:	0fb7f793          	andi	a5,a5,251
100005ac:	00f40623          	sb	a5,12(s0)
    UARTx->IER_b.ERBFI = 0;
100005b0:	00444783          	lbu	a5,4(s0)
100005b4:	9bf9                	andi	a5,a5,-2
100005b6:	00f40223          	sb	a5,4(s0)
    UARTx->IER_b.ETBEI = 0;
100005ba:	00444783          	lbu	a5,4(s0)
100005be:	9bf5                	andi	a5,a5,-3
100005c0:	00f40223          	sb	a5,4(s0)
    UARTx->FCR_b.FIFOE = 0x1;
100005c4:	00844783          	lbu	a5,8(s0)
100005c8:	0017e793          	ori	a5,a5,1
100005cc:	00f40423          	sb	a5,8(s0)
    UARTx->FCR_b.RT = 1;
100005d0:	00844783          	lbu	a5,8(s0)
100005d4:	03f7f793          	andi	a5,a5,63
100005d8:	0407e793          	ori	a5,a5,64
100005dc:	00f40423          	sb	a5,8(s0)
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
100005e0:	42d8                	lw	a4,4(a3)
    uint32_t irq_n  = (uartx == UART0)?UART0_IRQn:UART1_IRQn;
100005e2:	410017b7          	lui	a5,0x41001
100005e6:	40f407b3          	sub	a5,s0,a5
100005ea:	00f037b3          	snez	a5,a5
100005ee:	07e1                	addi	a5,a5,24 # 41001018 <__StackTop+0x20ffd018>
100005f0:	8355                	srli	a4,a4,0x15
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
100005f2:	8b3d                	andi	a4,a4,15
100005f4:	078a                	slli	a5,a5,0x2
100005f6:	8e19                	sub	a2,a2,a4

    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
100005f8:	97b6                	add	a5,a5,a3
100005fa:	6705                	lui	a4,0x1
100005fc:	97ba                	add	a5,a5,a4
100005fe:	0037c703          	lbu	a4,3(a5)
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000602:	0ff00693          	li	a3,255
10000606:	00c696b3          	sll	a3,a3,a2
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
1000060a:	fff6c693          	not	a3,a3
1000060e:	8f75                	and	a4,a4,a3
10000610:	468d                	li	a3,3
10000612:	00c696b3          	sll	a3,a3,a2
10000616:	8f55                	or	a4,a4,a3
10000618:	0ff77713          	zext.b	a4,a4
1000061c:	00e781a3          	sb	a4,3(a5)
    CLIC->CLICINT[IRQn].IE |= CLIC_INTIE_IE_Msk;
10000620:	0017c703          	lbu	a4,1(a5)
}
10000624:	4412                	lw	s0,4(sp)
10000626:	00176713          	ori	a4,a4,1
1000062a:	00e780a3          	sb	a4,1(a5)
1000062e:	0131                	addi	sp,sp,12
10000630:	8082                	ret
	RESET_UART(uart_id);
10000632:	4782                	lw	a5,0(sp)
10000634:	0785                	addi	a5,a5,1
10000636:	c03e                	sw	a5,0(sp)
10000638:	bf2d                	j	10000572 <uart_init+0x34>

1000063a <uart_send>:
{
	UART_Type *UARTx = (UART_Type*)uartx;
    uint8_t  *ptmp = pdata;
    uint32_t pos = 0;

    while (pos < len)
1000063a:	962e                	add	a2,a2,a1
1000063c:	00c59363          	bne	a1,a2,10000642 <uart_send+0x8>
    {
        while (!(UARTx->LSR& LSR_TRANS_EMPTY));

        UARTx->THR = ptmp[pos++];
    }
}
10000640:	8082                	ret
        while (!(UARTx->LSR& LSR_TRANS_EMPTY));
10000642:	01455783          	lhu	a5,20(a0)
10000646:	0207f793          	andi	a5,a5,32
1000064a:	dfe5                	beqz	a5,10000642 <uart_send+0x8>
        UARTx->THR = ptmp[pos++];
1000064c:	0005c783          	lbu	a5,0(a1)
10000650:	0585                	addi	a1,a1,1
10000652:	00f51023          	sh	a5,0(a0)
10000656:	b7dd                	j	1000063c <uart_send+0x2>

10000658 <Default_Handler>:
10000658:	400007b7          	lui	a5,0x40000
1000065c:	0f800713          	li	a4,248
10000660:	10e7a023          	sw	a4,256(a5) # 40000100 <__StackTop+0x1fffc100>
10000664:	a001                	j	10000664 <Default_Handler+0xc>

10000666 <clic_init>:
10000666:	e0800737          	lui	a4,0xe0800
1000066a:	435c                	lw	a5,4(a4)
1000066c:	83d1                	srli	a5,a5,0x14
1000066e:	8bf9                	andi	a5,a5,30
10000670:	00f70023          	sb	a5,0(a4) # e0800000 <__StackTop+0xc07fc000>
10000674:	4701                	li	a4,0
10000676:	e0800537          	lui	a0,0xe0800
1000067a:	6585                	lui	a1,0x1
1000067c:	4685                	li	a3,1
1000067e:	03000613          	li	a2,48
10000682:	00271793          	slli	a5,a4,0x2
10000686:	97aa                	add	a5,a5,a0
10000688:	97ae                	add	a5,a5,a1
1000068a:	00d78023          	sb	a3,0(a5)
1000068e:	000780a3          	sb	zero,1(a5)
10000692:	00d78123          	sb	a3,2(a5)
10000696:	0705                	addi	a4,a4,1
10000698:	fec715e3          	bne	a4,a2,10000682 <clic_init+0x1c>
1000069c:	8082                	ret

1000069e <t1100_rom_init>:
1000069e:	8082                	ret

100006a0 <ram_init>:
100006a0:	1171                	addi	sp,sp,-4
100006a2:	c006                	sw	ra,0(sp)
100006a4:	10001737          	lui	a4,0x10001
100006a8:	d9c70713          	addi	a4,a4,-612 # 10000d9c <__exidx_end>
100006ac:	100017b7          	lui	a5,0x10001
100006b0:	da878793          	addi	a5,a5,-600 # 10000da8 <__copy_table_end__>
100006b4:	86ba                	mv	a3,a4
100006b6:	853e                	mv	a0,a5
100006b8:	04f76563          	bltu	a4,a5,10000702 <ram_init+0x62>
100006bc:	10001737          	lui	a4,0x10001
100006c0:	da870713          	addi	a4,a4,-600 # 10000da8 <__copy_table_end__>
100006c4:	100017b7          	lui	a5,0x10001
100006c8:	db078793          	addi	a5,a5,-592 # 10000db0 <__etext>
100006cc:	06f77063          	bgeu	a4,a5,1000072c <ram_init+0x8c>
100006d0:	86ba                	mv	a3,a4
100006d2:	100015b7          	lui	a1,0x10001
100006d6:	daf58593          	addi	a1,a1,-593 # 10000daf <__copy_table_end__+0x7>
100006da:	8d99                	sub	a1,a1,a4
100006dc:	99e1                	andi	a1,a1,-8
100006de:	05a1                	addi	a1,a1,8
100006e0:	95ba                	add	a1,a1,a4
100006e2:	a089                	j	10000724 <ram_init+0x84>
100006e4:	00279613          	slli	a2,a5,0x2
100006e8:	4298                	lw	a4,0(a3)
100006ea:	9732                	add	a4,a4,a2
100006ec:	430c                	lw	a1,0(a4)
100006ee:	42d8                	lw	a4,4(a3)
100006f0:	9732                	add	a4,a4,a2
100006f2:	c30c                	sw	a1,0(a4)
100006f4:	0785                	addi	a5,a5,1
100006f6:	4698                	lw	a4,8(a3)
100006f8:	fee7e6e3          	bltu	a5,a4,100006e4 <ram_init+0x44>
100006fc:	06b1                	addi	a3,a3,12 # e080000c <__StackTop+0xc07fc00c>
100006fe:	faa6ffe3          	bgeu	a3,a0,100006bc <ram_init+0x1c>
10000702:	4698                	lw	a4,8(a3)
10000704:	4781                	li	a5,0
10000706:	ff79                	bnez	a4,100006e4 <ram_init+0x44>
10000708:	bfd5                	j	100006fc <ram_init+0x5c>
1000070a:	4298                	lw	a4,0(a3)
1000070c:	00279613          	slli	a2,a5,0x2
10000710:	9732                	add	a4,a4,a2
10000712:	00072023          	sw	zero,0(a4)
10000716:	0785                	addi	a5,a5,1
10000718:	42d8                	lw	a4,4(a3)
1000071a:	fee7e8e3          	bltu	a5,a4,1000070a <ram_init+0x6a>
1000071e:	06a1                	addi	a3,a3,8
10000720:	00b68663          	beq	a3,a1,1000072c <ram_init+0x8c>
10000724:	42d8                	lw	a4,4(a3)
10000726:	4781                	li	a5,0
10000728:	f36d                	bnez	a4,1000070a <ram_init+0x6a>
1000072a:	bfd5                	j	1000071e <ram_init+0x7e>
1000072c:	3f8d                	jal	1000069e <t1100_rom_init>
1000072e:	4082                	lw	ra,0(sp)
10000730:	0111                	addi	sp,sp,4
10000732:	8082                	ret

10000734 <PMU_OnChip_Init>:
10000734:	8082                	ret

10000736 <sys_entry>:
10000736:	400007b7          	lui	a5,0x40000
1000073a:	4398                	lw	a4,0(a5)
1000073c:	6785                	lui	a5,0x1
1000073e:	10178793          	addi	a5,a5,257 # 1101 <__STACK_SIZE+0xe01>
10000742:	00f70363          	beq	a4,a5,10000748 <sys_entry+0x12>
10000746:	8082                	ret
10000748:	1141                	addi	sp,sp,-16
1000074a:	c606                	sw	ra,12(sp)
1000074c:	c422                	sw	s0,8(sp)
1000074e:	c226                	sw	s1,4(sp)
10000750:	3f81                	jal	100006a0 <ram_init>
10000752:	3f11                	jal	10000666 <clic_init>
10000754:	40080437          	lui	s0,0x40080
10000758:	4785                	li	a5,1
1000075a:	c83c                	sw	a5,80(s0)
1000075c:	42000737          	lui	a4,0x42000
10000760:	6785                	lui	a5,0x1
10000762:	70178793          	addi	a5,a5,1793 # 1701 <__STACK_SIZE+0x1401>
10000766:	10f72023          	sw	a5,256(a4) # 42000100 <__StackTop+0x21ffc100>
1000076a:	2049                	jal	100007ec <otp_load_cfg>
1000076c:	2185                	jal	10000bcc <otp_apply_cfg>
1000076e:	37d9                	jal	10000734 <PMU_OnChip_Init>
10000770:	400004b7          	lui	s1,0x40000
10000774:	50dc                	lw	a5,36(s1)
10000776:	001007b7          	lui	a5,0x100
1000077a:	40078793          	addi	a5,a5,1024 # 100400 <__ROM_SIZE+0xc0400>
1000077e:	d0dc                	sw	a5,36(s1)
10000780:	42002737          	lui	a4,0x42002
10000784:	431c                	lw	a5,0(a4)
10000786:	9bf5                	andi	a5,a5,-3
10000788:	c31c                	sw	a5,0(a4)
1000078a:	11042783          	lw	a5,272(s0) # 40080110 <__StackTop+0x2007c110>
1000078e:	6721                	lui	a4,0x8
10000790:	80070713          	addi	a4,a4,-2048 # 7800 <__RAM_SIZE+0x3800>
10000794:	8fd9                	or	a5,a5,a4
10000796:	10f42823          	sw	a5,272(s0)
1000079a:	00fcd537          	lui	a0,0xfcd
1000079e:	bff50513          	addi	a0,a0,-1025 # fccbff <__ROM_SIZE+0xf8cbff>
100007a2:	10000097          	auipc	ra,0x10000
100007a6:	9b8080e7          	jalr	-1608(ra) # 2000015a <poweron_unused_gpio_mask_parse_and_set>
100007aa:	12044783          	lbu	a5,288(s0)
100007ae:	0047e793          	ori	a5,a5,4
100007b2:	12f40023          	sb	a5,288(s0)
100007b6:	40000793          	li	a5,1024
100007ba:	c49c                	sw	a5,8(s1)
100007bc:	c002                	sw	zero,0(sp)
100007be:	4702                	lw	a4,0(sp)
100007c0:	47a5                	li	a5,9
100007c2:	00e7c963          	blt	a5,a4,100007d4 <sys_entry+0x9e>
100007c6:	873e                	mv	a4,a5
100007c8:	4782                	lw	a5,0(sp)
100007ca:	0785                	addi	a5,a5,1
100007cc:	c03e                	sw	a5,0(sp)
100007ce:	4782                	lw	a5,0(sp)
100007d0:	fef75ce3          	bge	a4,a5,100007c8 <sys_entry+0x92>
100007d4:	400007b7          	lui	a5,0x40000
100007d8:	0007a423          	sw	zero,8(a5) # 40000008 <__StackTop+0x1fffc008>
100007dc:	300467f3          	csrrsi	a5,mstatus,8
100007e0:	38d1                	jal	100000b4 <main>
100007e2:	40b2                	lw	ra,12(sp)
100007e4:	4422                	lw	s0,8(sp)
100007e6:	4492                	lw	s1,4(sp)
100007e8:	0141                	addi	sp,sp,16
100007ea:	8082                	ret

100007ec <otp_load_cfg>:
100007ec:	1f8046b7          	lui	a3,0x1f804
100007f0:	f3068713          	addi	a4,a3,-208 # 1f803f30 <__etext+0xf803180>
100007f4:	200007b7          	lui	a5,0x20000
100007f8:	1f478793          	addi	a5,a5,500 # 200001f4 <g_otp_cfg>
100007fc:	f7868693          	addi	a3,a3,-136
10000800:	00072383          	lw	t2,0(a4)
10000804:	00472283          	lw	t0,4(a4)
10000808:	00872303          	lw	t1,8(a4)
1000080c:	4748                	lw	a0,12(a4)
1000080e:	4b0c                	lw	a1,16(a4)
10000810:	4b50                	lw	a2,20(a4)
10000812:	0077a023          	sw	t2,0(a5)
10000816:	0057a223          	sw	t0,4(a5)
1000081a:	0067a423          	sw	t1,8(a5)
1000081e:	c7c8                	sw	a0,12(a5)
10000820:	cb8c                	sw	a1,16(a5)
10000822:	cbd0                	sw	a2,20(a5)
10000824:	0761                	addi	a4,a4,24
10000826:	07e1                	addi	a5,a5,24
10000828:	fcd71ce3          	bne	a4,a3,10000800 <otp_load_cfg+0x14>
1000082c:	200007b7          	lui	a5,0x20000
10000830:	1f47c703          	lbu	a4,500(a5) # 200001f4 <g_otp_cfg>
10000834:	0ff00793          	li	a5,255
10000838:	00f71d63          	bne	a4,a5,10000852 <otp_load_cfg+0x66>
1000083c:	20000737          	lui	a4,0x20000
10000840:	1f470713          	addi	a4,a4,500 # 200001f4 <g_otp_cfg>
10000844:	00074783          	lbu	a5,0(a4)
10000848:	9bc1                	andi	a5,a5,-16
1000084a:	00a7e793          	ori	a5,a5,10
1000084e:	00f70023          	sb	a5,0(a4)
10000852:	200007b7          	lui	a5,0x20000
10000856:	1f67c703          	lbu	a4,502(a5) # 200001f6 <g_otp_cfg+0x2>
1000085a:	0ff00793          	li	a5,255
1000085e:	10f70f63          	beq	a4,a5,1000097c <otp_load_cfg+0x190>
10000862:	200007b7          	lui	a5,0x20000
10000866:	1f87d703          	lhu	a4,504(a5) # 200001f8 <g_otp_cfg+0x4>
1000086a:	67c1                	lui	a5,0x10
1000086c:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
1000086e:	12f70363          	beq	a4,a5,10000994 <otp_load_cfg+0x1a8>
10000872:	200007b7          	lui	a5,0x20000
10000876:	1fa7d703          	lhu	a4,506(a5) # 200001fa <g_otp_cfg+0x6>
1000087a:	67c1                	lui	a5,0x10
1000087c:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
1000087e:	12f70263          	beq	a4,a5,100009a2 <otp_load_cfg+0x1b6>
10000882:	200007b7          	lui	a5,0x20000
10000886:	1fc7d703          	lhu	a4,508(a5) # 200001fc <g_otp_cfg+0x8>
1000088a:	67c1                	lui	a5,0x10
1000088c:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
1000088e:	12f70163          	beq	a4,a5,100009b0 <otp_load_cfg+0x1c4>
10000892:	200007b7          	lui	a5,0x20000
10000896:	2007a703          	lw	a4,512(a5) # 20000200 <g_otp_cfg+0xc>
1000089a:	57fd                	li	a5,-1
1000089c:	12f70763          	beq	a4,a5,100009ca <otp_load_cfg+0x1de>
100008a0:	200007b7          	lui	a5,0x20000
100008a4:	2047a703          	lw	a4,516(a5) # 20000204 <g_otp_cfg+0x10>
100008a8:	57fd                	li	a5,-1
100008aa:	14f70263          	beq	a4,a5,100009ee <otp_load_cfg+0x202>
100008ae:	200007b7          	lui	a5,0x20000
100008b2:	2087a703          	lw	a4,520(a5) # 20000208 <g_otp_cfg+0x14>
100008b6:	57fd                	li	a5,-1
100008b8:	14f70d63          	beq	a4,a5,10000a12 <otp_load_cfg+0x226>
100008bc:	200007b7          	lui	a5,0x20000
100008c0:	20c7a703          	lw	a4,524(a5) # 2000020c <g_otp_cfg+0x18>
100008c4:	57fd                	li	a5,-1
100008c6:	16f70863          	beq	a4,a5,10000a36 <otp_load_cfg+0x24a>
100008ca:	200007b7          	lui	a5,0x20000
100008ce:	2107a703          	lw	a4,528(a5) # 20000210 <g_otp_cfg+0x1c>
100008d2:	57fd                	li	a5,-1
100008d4:	18f70363          	beq	a4,a5,10000a5a <otp_load_cfg+0x26e>
100008d8:	200007b7          	lui	a5,0x20000
100008dc:	2147a703          	lw	a4,532(a5) # 20000214 <g_otp_cfg+0x20>
100008e0:	57fd                	li	a5,-1
100008e2:	18f70e63          	beq	a4,a5,10000a7e <otp_load_cfg+0x292>
100008e6:	200007b7          	lui	a5,0x20000
100008ea:	2187a703          	lw	a4,536(a5) # 20000218 <g_otp_cfg+0x24>
100008ee:	57fd                	li	a5,-1
100008f0:	1af70963          	beq	a4,a5,10000aa2 <otp_load_cfg+0x2b6>
100008f4:	200007b7          	lui	a5,0x20000
100008f8:	21c7a703          	lw	a4,540(a5) # 2000021c <g_otp_cfg+0x28>
100008fc:	57fd                	li	a5,-1
100008fe:	1cf70663          	beq	a4,a5,10000aca <otp_load_cfg+0x2de>
10000902:	200007b7          	lui	a5,0x20000
10000906:	2207d703          	lhu	a4,544(a5) # 20000220 <g_otp_cfg+0x2c>
1000090a:	67c1                	lui	a5,0x10
1000090c:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
1000090e:	1ef70063          	beq	a4,a5,10000aee <otp_load_cfg+0x302>
10000912:	200007b7          	lui	a5,0x20000
10000916:	2247d703          	lhu	a4,548(a5) # 20000224 <g_otp_cfg+0x30>
1000091a:	67c1                	lui	a5,0x10
1000091c:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
1000091e:	1ef70363          	beq	a4,a5,10000b04 <otp_load_cfg+0x318>
10000922:	200007b7          	lui	a5,0x20000
10000926:	2267d703          	lhu	a4,550(a5) # 20000226 <g_otp_cfg+0x32>
1000092a:	67c1                	lui	a5,0x10
1000092c:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
1000092e:	1ef70663          	beq	a4,a5,10000b1a <otp_load_cfg+0x32e>
10000932:	200007b7          	lui	a5,0x20000
10000936:	2287d703          	lhu	a4,552(a5) # 20000228 <g_otp_cfg+0x34>
1000093a:	67c1                	lui	a5,0x10
1000093c:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
1000093e:	1ef70963          	beq	a4,a5,10000b30 <otp_load_cfg+0x344>
10000942:	200007b7          	lui	a5,0x20000
10000946:	22c7a703          	lw	a4,556(a5) # 2000022c <g_otp_cfg+0x38>
1000094a:	57fd                	li	a5,-1
1000094c:	1ef70f63          	beq	a4,a5,10000b4a <otp_load_cfg+0x35e>
10000950:	200007b7          	lui	a5,0x20000
10000954:	2307a703          	lw	a4,560(a5) # 20000230 <g_otp_cfg+0x3c>
10000958:	57fd                	li	a5,-1
1000095a:	20f70463          	beq	a4,a5,10000b62 <otp_load_cfg+0x376>
1000095e:	200007b7          	lui	a5,0x20000
10000962:	2347a703          	lw	a4,564(a5) # 20000234 <g_otp_cfg+0x40>
10000966:	57fd                	li	a5,-1
10000968:	20f70c63          	beq	a4,a5,10000b80 <otp_load_cfg+0x394>
1000096c:	200007b7          	lui	a5,0x20000
10000970:	2387a703          	lw	a4,568(a5) # 20000238 <g_otp_cfg+0x44>
10000974:	57fd                	li	a5,-1
10000976:	22f70963          	beq	a4,a5,10000ba8 <otp_load_cfg+0x3bc>
1000097a:	8082                	ret
1000097c:	20000737          	lui	a4,0x20000
10000980:	1f470713          	addi	a4,a4,500 # 200001f4 <g_otp_cfg>
10000984:	00274783          	lbu	a5,2(a4)
10000988:	9bc1                	andi	a5,a5,-16
1000098a:	0037e793          	ori	a5,a5,3
1000098e:	00f70123          	sb	a5,2(a4)
10000992:	bdc1                	j	10000862 <otp_load_cfg+0x76>
10000994:	200007b7          	lui	a5,0x20000
10000998:	f8d00713          	li	a4,-115
1000099c:	1ee78c23          	sb	a4,504(a5) # 200001f8 <g_otp_cfg+0x4>
100009a0:	bdc9                	j	10000872 <otp_load_cfg+0x86>
100009a2:	200007b7          	lui	a5,0x20000
100009a6:	fb700713          	li	a4,-73
100009aa:	1ee78d23          	sb	a4,506(a5) # 200001fa <g_otp_cfg+0x6>
100009ae:	bdd1                	j	10000882 <otp_load_cfg+0x96>
100009b0:	20000737          	lui	a4,0x20000
100009b4:	1f470713          	addi	a4,a4,500 # 200001f4 <g_otp_cfg>
100009b8:	00875783          	lhu	a5,8(a4)
100009bc:	c007f793          	andi	a5,a5,-1024
100009c0:	1407e793          	ori	a5,a5,320
100009c4:	00f71423          	sh	a5,8(a4)
100009c8:	b5e9                	j	10000892 <otp_load_cfg+0xa6>
100009ca:	20000737          	lui	a4,0x20000
100009ce:	1f470713          	addi	a4,a4,500 # 200001f4 <g_otp_cfg>
100009d2:	475c                	lw	a5,12(a4)
100009d4:	76fd                	lui	a3,0xfffff
100009d6:	8ff5                	and	a5,a5,a3
100009d8:	2587e793          	ori	a5,a5,600
100009dc:	fc0106b7          	lui	a3,0xfc010
100009e0:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
100009e2:	8ff5                	and	a5,a5,a3
100009e4:	02ab06b7          	lui	a3,0x2ab0
100009e8:	8fd5                	or	a5,a5,a3
100009ea:	c75c                	sw	a5,12(a4)
100009ec:	bd55                	j	100008a0 <otp_load_cfg+0xb4>
100009ee:	20000737          	lui	a4,0x20000
100009f2:	1f470713          	addi	a4,a4,500 # 200001f4 <g_otp_cfg>
100009f6:	4b1c                	lw	a5,16(a4)
100009f8:	76fd                	lui	a3,0xfffff
100009fa:	8ff5                	and	a5,a5,a3
100009fc:	0c87e793          	ori	a5,a5,200
10000a00:	fc0106b7          	lui	a3,0xfc010
10000a04:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000a06:	8ff5                	and	a5,a5,a3
10000a08:	00e406b7          	lui	a3,0xe40
10000a0c:	8fd5                	or	a5,a5,a3
10000a0e:	cb1c                	sw	a5,16(a4)
10000a10:	bd79                	j	100008ae <otp_load_cfg+0xc2>
10000a12:	20000737          	lui	a4,0x20000
10000a16:	1f470713          	addi	a4,a4,500 # 200001f4 <g_otp_cfg>
10000a1a:	4b5c                	lw	a5,20(a4)
10000a1c:	76fd                	lui	a3,0xfffff
10000a1e:	8ff5                	and	a5,a5,a3
10000a20:	4b07e793          	ori	a5,a5,1200
10000a24:	fc0106b7          	lui	a3,0xfc010
10000a28:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000a2a:	8ff5                	and	a5,a5,a3
10000a2c:	02ab06b7          	lui	a3,0x2ab0
10000a30:	8fd5                	or	a5,a5,a3
10000a32:	cb5c                	sw	a5,20(a4)
10000a34:	b561                	j	100008bc <otp_load_cfg+0xd0>
10000a36:	20000737          	lui	a4,0x20000
10000a3a:	1f470713          	addi	a4,a4,500 # 200001f4 <g_otp_cfg>
10000a3e:	4f1c                	lw	a5,24(a4)
10000a40:	76fd                	lui	a3,0xfffff
10000a42:	8ff5                	and	a5,a5,a3
10000a44:	1907e793          	ori	a5,a5,400
10000a48:	fc0106b7          	lui	a3,0xfc010
10000a4c:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000a4e:	8ff5                	and	a5,a5,a3
10000a50:	00e406b7          	lui	a3,0xe40
10000a54:	8fd5                	or	a5,a5,a3
10000a56:	cf1c                	sw	a5,24(a4)
10000a58:	bd8d                	j	100008ca <otp_load_cfg+0xde>
10000a5a:	20000737          	lui	a4,0x20000
10000a5e:	1f470713          	addi	a4,a4,500 # 200001f4 <g_otp_cfg>
10000a62:	4f5c                	lw	a5,28(a4)
10000a64:	76fd                	lui	a3,0xfffff
10000a66:	8ff5                	and	a5,a5,a3
10000a68:	7087e793          	ori	a5,a5,1800
10000a6c:	fc0106b7          	lui	a3,0xfc010
10000a70:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000a72:	8ff5                	and	a5,a5,a3
10000a74:	02ab06b7          	lui	a3,0x2ab0
10000a78:	8fd5                	or	a5,a5,a3
10000a7a:	cf5c                	sw	a5,28(a4)
10000a7c:	bdb1                	j	100008d8 <otp_load_cfg+0xec>
10000a7e:	20000737          	lui	a4,0x20000
10000a82:	1f470713          	addi	a4,a4,500 # 200001f4 <g_otp_cfg>
10000a86:	531c                	lw	a5,32(a4)
10000a88:	76fd                	lui	a3,0xfffff
10000a8a:	8ff5                	and	a5,a5,a3
10000a8c:	2587e793          	ori	a5,a5,600
10000a90:	fc0106b7          	lui	a3,0xfc010
10000a94:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000a96:	8ff5                	and	a5,a5,a3
10000a98:	00e406b7          	lui	a3,0xe40
10000a9c:	8fd5                	or	a5,a5,a3
10000a9e:	d31c                	sw	a5,32(a4)
10000aa0:	b599                	j	100008e6 <otp_load_cfg+0xfa>
10000aa2:	20000737          	lui	a4,0x20000
10000aa6:	1f470713          	addi	a4,a4,500 # 200001f4 <g_otp_cfg>
10000aaa:	535c                	lw	a5,36(a4)
10000aac:	76fd                	lui	a3,0xfffff
10000aae:	8ff5                	and	a5,a5,a3
10000ab0:	6685                	lui	a3,0x1
10000ab2:	96068693          	addi	a3,a3,-1696 # 960 <__STACK_SIZE+0x660>
10000ab6:	8fd5                	or	a5,a5,a3
10000ab8:	fc0106b7          	lui	a3,0xfc010
10000abc:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000abe:	8ff5                	and	a5,a5,a3
10000ac0:	02ab06b7          	lui	a3,0x2ab0
10000ac4:	8fd5                	or	a5,a5,a3
10000ac6:	d35c                	sw	a5,36(a4)
10000ac8:	b535                	j	100008f4 <otp_load_cfg+0x108>
10000aca:	20000737          	lui	a4,0x20000
10000ace:	1f470713          	addi	a4,a4,500 # 200001f4 <g_otp_cfg>
10000ad2:	571c                	lw	a5,40(a4)
10000ad4:	76fd                	lui	a3,0xfffff
10000ad6:	8ff5                	and	a5,a5,a3
10000ad8:	3207e793          	ori	a5,a5,800
10000adc:	fc0106b7          	lui	a3,0xfc010
10000ae0:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000ae2:	8ff5                	and	a5,a5,a3
10000ae4:	00e406b7          	lui	a3,0xe40
10000ae8:	8fd5                	or	a5,a5,a3
10000aea:	d71c                	sw	a5,40(a4)
10000aec:	bd19                	j	10000902 <otp_load_cfg+0x116>
10000aee:	200007b7          	lui	a5,0x20000
10000af2:	1f478793          	addi	a5,a5,500 # 200001f4 <g_otp_cfg>
10000af6:	02c7d703          	lhu	a4,44(a5)
10000afa:	3ff76713          	ori	a4,a4,1023
10000afe:	02e79623          	sh	a4,44(a5)
10000b02:	bd01                	j	10000912 <otp_load_cfg+0x126>
10000b04:	200007b7          	lui	a5,0x20000
10000b08:	1f478793          	addi	a5,a5,500 # 200001f4 <g_otp_cfg>
10000b0c:	0307d703          	lhu	a4,48(a5)
10000b10:	76fd                	lui	a3,0xfffff
10000b12:	8f75                	and	a4,a4,a3
10000b14:	02e79823          	sh	a4,48(a5)
10000b18:	b529                	j	10000922 <otp_load_cfg+0x136>
10000b1a:	200007b7          	lui	a5,0x20000
10000b1e:	1f478793          	addi	a5,a5,500 # 200001f4 <g_otp_cfg>
10000b22:	0327d703          	lhu	a4,50(a5)
10000b26:	76fd                	lui	a3,0xfffff
10000b28:	8f75                	and	a4,a4,a3
10000b2a:	02e79923          	sh	a4,50(a5)
10000b2e:	b511                	j	10000932 <otp_load_cfg+0x146>
10000b30:	20000737          	lui	a4,0x20000
10000b34:	1f470713          	addi	a4,a4,500 # 200001f4 <g_otp_cfg>
10000b38:	03475783          	lhu	a5,52(a4)
10000b3c:	76fd                	lui	a3,0xfffff
10000b3e:	8ff5                	and	a5,a5,a3
10000b40:	40c7e793          	ori	a5,a5,1036
10000b44:	02f71a23          	sh	a5,52(a4)
10000b48:	bbed                	j	10000942 <otp_load_cfg+0x156>
10000b4a:	20000737          	lui	a4,0x20000
10000b4e:	1f470713          	addi	a4,a4,500 # 200001f4 <g_otp_cfg>
10000b52:	5f1c                	lw	a5,56(a4)
10000b54:	800006b7          	lui	a3,0x80000
10000b58:	8ff5                	and	a5,a5,a3
10000b5a:	0357e793          	ori	a5,a5,53
10000b5e:	df1c                	sw	a5,56(a4)
10000b60:	bbc5                	j	10000950 <otp_load_cfg+0x164>
10000b62:	20000737          	lui	a4,0x20000
10000b66:	1f470713          	addi	a4,a4,500 # 200001f4 <g_otp_cfg>
10000b6a:	5f5c                	lw	a5,60(a4)
10000b6c:	800006b7          	lui	a3,0x80000
10000b70:	8ff5                	and	a5,a5,a3
10000b72:	0003b6b7          	lui	a3,0x3b
10000b76:	98068693          	addi	a3,a3,-1664 # 3a980 <__RAM_SIZE+0x36980>
10000b7a:	8fd5                	or	a5,a5,a3
10000b7c:	df5c                	sw	a5,60(a4)
10000b7e:	b3c5                	j	1000095e <otp_load_cfg+0x172>
10000b80:	20000737          	lui	a4,0x20000
10000b84:	1f470713          	addi	a4,a4,500 # 200001f4 <g_otp_cfg>
10000b88:	433c                	lw	a5,64(a4)
10000b8a:	76fd                	lui	a3,0xfffff
10000b8c:	8ff5                	and	a5,a5,a3
10000b8e:	6685                	lui	a3,0x1
10000b90:	bb868693          	addi	a3,a3,-1096 # bb8 <__STACK_SIZE+0x8b8>
10000b94:	8fd5                	or	a5,a5,a3
10000b96:	fc0106b7          	lui	a3,0xfc010
10000b9a:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000b9c:	8ff5                	and	a5,a5,a3
10000b9e:	035506b7          	lui	a3,0x3550
10000ba2:	8fd5                	or	a5,a5,a3
10000ba4:	c33c                	sw	a5,64(a4)
10000ba6:	b3d9                	j	1000096c <otp_load_cfg+0x180>
10000ba8:	20000737          	lui	a4,0x20000
10000bac:	1f470713          	addi	a4,a4,500 # 200001f4 <g_otp_cfg>
10000bb0:	437c                	lw	a5,68(a4)
10000bb2:	76fd                	lui	a3,0xfffff
10000bb4:	8ff5                	and	a5,a5,a3
10000bb6:	7d07e793          	ori	a5,a5,2000
10000bba:	fc0106b7          	lui	a3,0xfc010
10000bbe:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000bc0:	8ff5                	and	a5,a5,a3
10000bc2:	023906b7          	lui	a3,0x2390
10000bc6:	8fd5                	or	a5,a5,a3
10000bc8:	c37c                	sw	a5,68(a4)
10000bca:	8082                	ret

10000bcc <otp_apply_cfg>:
10000bcc:	400807b7          	lui	a5,0x40080
10000bd0:	1047a603          	lw	a2,260(a5) # 40080104 <__StackTop+0x2007c104>
10000bd4:	fffc4737          	lui	a4,0xfffc4
10000bd8:	177d                	addi	a4,a4,-1 # fffc3fff <__StackTop+0xdffbffff>
10000bda:	8e79                	and	a2,a2,a4
10000bdc:	20000737          	lui	a4,0x20000
10000be0:	1f470713          	addi	a4,a4,500 # 200001f4 <g_otp_cfg>
10000be4:	00275683          	lhu	a3,2(a4)
10000be8:	8abd                	andi	a3,a3,15
10000bea:	06ba                	slli	a3,a3,0xe
10000bec:	8ed1                	or	a3,a3,a2
10000bee:	10d7a223          	sw	a3,260(a5)
10000bf2:	1087a603          	lw	a2,264(a5)
10000bf6:	76c1                	lui	a3,0xffff0
10000bf8:	0ff68693          	addi	a3,a3,255 # ffff00ff <__StackTop+0xdffec0ff>
10000bfc:	8e75                	and	a2,a2,a3
10000bfe:	00474683          	lbu	a3,4(a4)
10000c02:	06a2                	slli	a3,a3,0x8
10000c04:	8ed1                	or	a3,a3,a2
10000c06:	10d7a423          	sw	a3,264(a5)
10000c0a:	10c7a603          	lw	a2,268(a5)
10000c0e:	76e1                	lui	a3,0xffff8
10000c10:	07f68693          	addi	a3,a3,127 # ffff807f <__StackTop+0xdfff407f>
10000c14:	8e75                	and	a2,a2,a3
10000c16:	00674683          	lbu	a3,6(a4)
10000c1a:	069e                	slli	a3,a3,0x7
10000c1c:	8ed1                	or	a3,a3,a2
10000c1e:	10d7a623          	sw	a3,268(a5)
10000c22:	1107a603          	lw	a2,272(a5)
10000c26:	ff0406b7          	lui	a3,0xff040
10000c2a:	16fd                	addi	a3,a3,-1 # ff03ffff <__StackTop+0xdf03bfff>
10000c2c:	8e75                	and	a2,a2,a3
10000c2e:	5f14                	lw	a3,56(a4)
10000c30:	06ca                	slli	a3,a3,0x12
10000c32:	8ed1                	or	a3,a3,a2
10000c34:	10d7a823          	sw	a3,272(a5)
10000c38:	42002637          	lui	a2,0x42002
10000c3c:	4614                	lw	a3,8(a2)
10000c3e:	880007b7          	lui	a5,0x88000
10000c42:	17fd                	addi	a5,a5,-1 # 87ffffff <__StackTop+0x67ffbfff>
10000c44:	8efd                	and	a3,a3,a5
10000c46:	431c                	lw	a5,0(a4)
10000c48:	8bbd                	andi	a5,a5,15
10000c4a:	07ee                	slli	a5,a5,0x1b
10000c4c:	8fd5                	or	a5,a5,a3
10000c4e:	c61c                	sw	a5,8(a2)
10000c50:	8082                	ret
10000c52:	0000                	unimp
10000c54:	5f4b4453          	.insn	4, 0x5f4b4453
10000c58:	4556                	lw	a0,84(sp)
10000c5a:	5352                	lw	t1,52(sp)
10000c5c:	4f49                	li	t5,18
10000c5e:	3a4e                	.insn	2, 0x3a4e
10000c60:	7825                	lui	a6,0xfffe9
10000c62:	0a20                	addi	s0,sp,280
10000c64:	0000                	unimp
10000c66:	0000                	unimp
10000c68:	5f4b4453          	.insn	4, 0x5f4b4453
10000c6c:	4144                	lw	s1,4(a0)
10000c6e:	4554                	lw	a3,12(a0)
10000c70:	253a                	.insn	2, 0x253a
10000c72:	2078                	.insn	2, 0x2078
10000c74:	000a                	c.slli	zero,0x2
10000c76:	0000                	unimp
10000c78:	7325                	lui	t1,0xfffe9
10000c7a:	0a20                	addi	s0,sp,280
10000c7c:	0000                	unimp
10000c7e:	0000                	unimp
10000c80:	6f6c                	.insn	2, 0x6f6c
10000c82:	0a20706f          	j	10007d24 <__etext+0x6f74>
10000c86:	0000                	unimp
10000c88:	4f495047          	.insn	4, 0x4f495047
10000c8c:	3630                	.insn	2, 0x3630
10000c8e:	4c20                	lw	s0,88(s0)
10000c90:	6420574f          	.insn	4, 0x6420574f
10000c94:	7465                	lui	s0,0xffff9
10000c96:	6365                	lui	t1,0x19
10000c98:	6574                	.insn	2, 0x6574
10000c9a:	0a64                	addi	s1,sp,284
10000c9c:	0000                	unimp
10000c9e:	0000                	unimp
10000ca0:	4f495047          	.insn	4, 0x4f495047
10000ca4:	3730                	.insn	2, 0x3730
10000ca6:	4820                	lw	s0,80(s0)
10000ca8:	4749                	li	a4,18
10000caa:	2048                	.insn	2, 0x2048
10000cac:	6564                	.insn	2, 0x6564
10000cae:	6574                	.insn	2, 0x6574
10000cb0:	64657463          	bgeu	a0,t1,100012f8 <__etext+0x548>
10000cb4:	000a                	c.slli	zero,0x2
10000cb6:	0000                	unimp
10000cb8:	4f495047          	.insn	4, 0x4f495047
10000cbc:	3531                	jal	10000ac8 <otp_load_cfg+0x2dc>
10000cbe:	5220                	lw	s0,96(a2)
10000cc0:	7369                	lui	t1,0xffffa
10000cc2:	6e69                	lui	t3,0x1a
10000cc4:	64452067          	.insn	4, 0x64452067
10000cc8:	000a6567          	.insn	4, 0x000a6567
10000ccc:	4f495047          	.insn	4, 0x4f495047
10000cd0:	3831                	jal	100004ec <uart_set_baudrate+0x4>
10000cd2:	4620                	lw	s0,72(a2)
10000cd4:	6c61                	lui	s8,0x18
10000cd6:	696c                	.insn	2, 0x696c
10000cd8:	676e                	.insn	2, 0x676e
10000cda:	4520                	lw	s0,72(a0)
10000cdc:	6764                	.insn	2, 0x6764
10000cde:	0a65                	addi	s4,s4,25
10000ce0:	0000                	unimp
10000ce2:	0000                	unimp
10000ce4:	4f495047          	.insn	4, 0x4f495047
10000ce8:	3032                	.insn	2, 0x3032
10000cea:	4820                	lw	s0,80(s0)
10000cec:	6769                	lui	a4,0x1a
10000cee:	2068                	.insn	2, 0x2068
10000cf0:	654c                	.insn	2, 0x654c
10000cf2:	6576                	.insn	2, 0x6576
10000cf4:	0a6c                	addi	a1,sp,284
10000cf6:	0000                	unimp
10000cf8:	0020                	addi	s0,sp,8
10000cfa:	0000                	unimp
10000cfc:	3130                	.insn	2, 0x3130
10000cfe:	3332                	.insn	2, 0x3332
10000d00:	3534                	.insn	2, 0x3534
10000d02:	3736                	.insn	2, 0x3736
10000d04:	3938                	.insn	2, 0x3938
10000d06:	6261                	lui	tp,0x18
10000d08:	66656463          	bltu	a0,t1,10001370 <__etext+0x5c0>
10000d0c:	0000                	unimp
10000d0e:	0000                	unimp
10000d10:	3130                	.insn	2, 0x3130
10000d12:	3332                	.insn	2, 0x3332
10000d14:	3534                	.insn	2, 0x3534
10000d16:	3736                	.insn	2, 0x3736
10000d18:	3938                	.insn	2, 0x3938
10000d1a:	4241                	li	tp,16
10000d1c:	46454443          	.insn	4, 0x46454443
10000d20:	0000                	unimp
10000d22:	0000                	unimp
10000d24:	5245                	li	tp,-15
10000d26:	4f52                	lw	t5,20(sp)
10000d28:	0052                	c.slli	zero,0x14
	...

10000d2c <__FUNCTION__.1>:
10000d2c:	7067 6f69 695f 706e 7475 745f 7365 0074     gpio_input_test.
10000d3c:	02f8 1000 0310 1000 03fa 1000 03fa 1000     ................
10000d4c:	03fa 1000 03fa 1000 03fa 1000 03fa 1000     ................
10000d5c:	03fa 1000 02f4 1000 03fa 1000 03fa 1000     ................
10000d6c:	03fa 1000 0372 1000 03fa 1000 03fa 1000     ....r...........
10000d7c:	0326 1000 03fa 1000 0366 1000 03fa 1000     &.......f.......
10000d8c:	03fa 1000 0372 1000 03fa 1000 0310 1000     ....r...........

Disassembly of section .data:

20000000 <__VECTOR_TABLE>:
	...
2000000c:	0658 1000 0000 0000 0000 0000 0000 0000     X...............
2000001c:	0658 1000 0000 0000 0000 0000 0000 0000     X...............
2000002c:	0658 1000 0000 0000 0000 0000 0000 0000     X...............
2000003c:	0000 0000 015a 1000 0658 1000 0156 2000     ....Z...X...V.. 
2000004c:	0658 1000 0658 1000 0658 1000 0658 1000     X...X...X...X...
2000005c:	0658 1000 0658 1000 0156 1000 0658 1000     X...X...V...X...
2000006c:	0658 1000 0658 1000 0658 1000 0658 1000     X...X...X...X...
2000007c:	0658 1000 00c0 2000 0658 1000 0658 1000     X...... X...X...
2000008c:	0658 1000 0658 1000 0658 1000 0658 1000     X...X...X...X...
2000009c:	0658 1000 015e 1000 0162 1000 0166 1000     X...^...b...f...
200000ac:	016a 1000 016e 1000 0658 1000 0172 1000     j...n...X...r...
200000bc:	0176 1000                                   v...

200000c0 <GPIO_Handler>:
{
200000c0:	fd410113          	addi	sp,sp,-44
200000c4:	cc22                	sw	s0,24(sp)
200000c6:	c03e                	sw	a5,0(sp)
200000c8:	d406                	sw	ra,40(sp)
200000ca:	d216                	sw	t0,36(sp)
200000cc:	d01a                	sw	t1,32(sp)
200000ce:	ce1e                	sw	t2,28(sp)
200000d0:	ca2a                	sw	a0,20(sp)
200000d2:	c82e                	sw	a1,16(sp)
200000d4:	c632                	sw	a2,12(sp)
200000d6:	c436                	sw	a3,8(sp)
200000d8:	c23a                	sw	a4,4(sp)
	uint32_t status = gpio_get_int_status();
200000da:	f0000097          	auipc	ra,0xf0000
200000de:	3c8080e7          	jalr	968(ra) # 100004a2 <gpio_get_int_status>
    if(status & TEST_GPIO_INTERRUPT_RISING) 	log_printf("GPIO15 Rising Edge\n");
200000e2:	01051793          	slli	a5,a0,0x10
	uint32_t status = gpio_get_int_status();
200000e6:	842a                	mv	s0,a0
    if(status & TEST_GPIO_INTERRUPT_RISING) 	log_printf("GPIO15 Rising Edge\n");
200000e8:	0007da63          	bgez	a5,200000fc <GPIO_Handler+0x3c>
200000ec:	10001537          	lui	a0,0x10001
200000f0:	cb850513          	addi	a0,a0,-840 # 10000cb8 <otp_apply_cfg+0xec>
200000f4:	f0000097          	auipc	ra,0xf0000
200000f8:	334080e7          	jalr	820(ra) # 10000428 <log_printf>
    if(status & TEST_GPIO_INTERRUPT_FALLING) 	log_printf("GPIO18 Falling Edge\n");
200000fc:	00d41793          	slli	a5,s0,0xd
20000100:	0007da63          	bgez	a5,20000114 <GPIO_Handler+0x54>
20000104:	10001537          	lui	a0,0x10001
20000108:	ccc50513          	addi	a0,a0,-820 # 10000ccc <otp_apply_cfg+0x100>
2000010c:	f0000097          	auipc	ra,0xf0000
20000110:	31c080e7          	jalr	796(ra) # 10000428 <log_printf>
    if(status & TEST_GPIO_INTERRUPT_HIGH) 		log_printf("GPIO20 High Level\n");
20000114:	00b41793          	slli	a5,s0,0xb
20000118:	0007da63          	bgez	a5,2000012c <GPIO_Handler+0x6c>
2000011c:	10001537          	lui	a0,0x10001
20000120:	ce450513          	addi	a0,a0,-796 # 10000ce4 <otp_apply_cfg+0x118>
20000124:	f0000097          	auipc	ra,0xf0000
20000128:	304080e7          	jalr	772(ra) # 10000428 <log_printf>
    gpio_int_clear(TEST_GPIO_INTERRUPT_RISING|TEST_GPIO_INTERRUPT_FALLING|TEST_GPIO_INTERRUPT_HIGH);
2000012c:	00148537          	lui	a0,0x148
20000130:	f0000097          	auipc	ra,0xf0000
20000134:	37e080e7          	jalr	894(ra) # 100004ae <gpio_int_clear>
}
20000138:	4462                	lw	s0,24(sp)
2000013a:	50a2                	lw	ra,40(sp)
2000013c:	5292                	lw	t0,36(sp)
2000013e:	5302                	lw	t1,32(sp)
20000140:	43f2                	lw	t2,28(sp)
20000142:	4552                	lw	a0,20(sp)
20000144:	45c2                	lw	a1,16(sp)
20000146:	4632                	lw	a2,12(sp)
20000148:	46a2                	lw	a3,8(sp)
2000014a:	4712                	lw	a4,4(sp)
2000014c:	4782                	lw	a5,0(sp)
2000014e:	02c10113          	addi	sp,sp,44
20000152:	30200073          	mret

20000156 <RADIO_DMA_Handler>:
}
20000156:	30200073          	mret

2000015a <poweron_unused_gpio_mask_parse_and_set>:
2000015a:	1171                	addi	sp,sp,-4
2000015c:	c022                	sw	s0,0(sp)
2000015e:	40010337          	lui	t1,0x40010
20000162:	03032703          	lw	a4,48(t1) # 40010030 <__StackTop+0x2000c030>
20000166:	fff54793          	not	a5,a0
2000016a:	8ff9                	and	a5,a5,a4
2000016c:	02f32823          	sw	a5,48(t1)
20000170:	20030313          	addi	t1,t1,512
20000174:	4291                	li	t0,4
20000176:	40010437          	lui	s0,0x40010
2000017a:	21840413          	addi	s0,s0,536 # 40010218 <__StackTop+0x2000c218>
2000017e:	a025                	j	200001a6 <poweron_unused_gpio_mask_parse_and_set+0x4c>
20000180:	8105                	srli	a0,a0,0x1
20000182:	0722                	slli	a4,a4,0x8
20000184:	06a2                	slli	a3,a3,0x8
20000186:	0785                	addi	a5,a5,1
20000188:	00578a63          	beq	a5,t0,2000019c <poweron_unused_gpio_mask_parse_and_set+0x42>
2000018c:	00157593          	andi	a1,a0,1
20000190:	d9e5                	beqz	a1,20000180 <poweron_unused_gpio_mask_parse_and_set+0x26>
20000192:	fff74593          	not	a1,a4
20000196:	8e6d                	and	a2,a2,a1
20000198:	8e55                	or	a2,a2,a3
2000019a:	b7dd                	j	20000180 <poweron_unused_gpio_mask_parse_and_set+0x26>
2000019c:	00c3a023          	sw	a2,0(t2)
200001a0:	0311                	addi	t1,t1,4
200001a2:	00830b63          	beq	t1,s0,200001b8 <poweron_unused_gpio_mask_parse_and_set+0x5e>
200001a6:	839a                	mv	t2,t1
200001a8:	00032603          	lw	a2,0(t1)
200001ac:	0a000693          	li	a3,160
200001b0:	0ff00713          	li	a4,255
200001b4:	4781                	li	a5,0
200001b6:	bfd9                	j	2000018c <poweron_unused_gpio_mask_parse_and_set+0x32>
200001b8:	4402                	lw	s0,0(sp)
200001ba:	0111                	addi	sp,sp,4
200001bc:	8082                	ret

200001be <delay_us>:
200001be:	1171                	addi	sp,sp,-4
200001c0:	420007b7          	lui	a5,0x42000
200001c4:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
200001c8:	c03e                	sw	a5,0(sp)
200001ca:	420006b7          	lui	a3,0x42000
200001ce:	1046a783          	lw	a5,260(a3) # 42000104 <__StackTop+0x21ffc104>
200001d2:	4702                	lw	a4,0(sp)
200001d4:	8f99                	sub	a5,a5,a4
200001d6:	fea7ece3          	bltu	a5,a0,200001ce <delay_us+0x10>
200001da:	0111                	addi	sp,sp,4
200001dc:	8082                	ret

200001de <delay_ms>:
200001de:	1171                	addi	sp,sp,-4
200001e0:	c006                	sw	ra,0(sp)
200001e2:	3e800793          	li	a5,1000
200001e6:	02f50533          	mul	a0,a0,a5
200001ea:	3fd1                	jal	200001be <delay_us>
200001ec:	4082                	lw	ra,0(sp)
200001ee:	0111                	addi	sp,sp,4
200001f0:	8082                	ret
	...
