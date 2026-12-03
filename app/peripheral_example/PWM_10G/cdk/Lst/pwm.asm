
.//Obj/pwm.elf:     file format elf32-littleriscv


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
10000048:	13f000ef          	jal	10000986 <sys_entry>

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
100000b4:	1161                	addi	sp,sp,-8
100000b6:	c022                	sw	s0,0(sp)
	
	REG_WRT(0x40080124,0x13);
100000b8:	40080437          	lui	s0,0x40080
{
100000bc:	c206                	sw	ra,4(sp)
	REG_WRT(0x40080124,0x13);
100000be:	47cd                	li	a5,19
100000c0:	12440413          	addi	s0,s0,292 # 40080124 <__StackTop+0x2007c124>
100000c4:	c01c                	sw	a5,0(s0)
	
#if(LOG_ENABLE)
	log_dbg_init();
100000c6:	261d                	jal	100003ec <log_dbg_init>
	
	log_printf("SDK_VERSION:%x \n",SDK_VERSION);
100000c8:	65c1                	lui	a1,0x10
100000ca:	10001537          	lui	a0,0x10001
100000ce:	10158593          	addi	a1,a1,257 # 10101 <__RAM_SIZE+0xc101>
100000d2:	ea450513          	addi	a0,a0,-348 # 10000ea4 <otp_apply_cfg+0x86>
100000d6:	2e25                	jal	1000040e <log_printf>
	log_printf("SDK_DATE:%x \n",SDK_DATE);
100000d8:	202605b7          	lui	a1,0x20260
100000dc:	10001537          	lui	a0,0x10001
100000e0:	61758593          	addi	a1,a1,1559 # 20260617 <__StackTop+0x25c617>
100000e4:	eb850513          	addi	a0,a0,-328 # 10000eb8 <otp_apply_cfg+0x9a>
100000e8:	261d                	jal	1000040e <log_printf>
#endif
	
	
	log_printf("vdd:%x \r\n",REG_RD(0x40080124));
100000ea:	400c                	lw	a1,0(s0)
100000ec:	10001537          	lui	a0,0x10001
100000f0:	ec850513          	addi	a0,a0,-312 # 10000ec8 <otp_apply_cfg+0xaa>
100000f4:	2e29                	jal	1000040e <log_printf>
	//app
	app_main();
100000f6:	2815                	jal	1000012a <app_main>

    return 0;
100000f8:	4092                	lw	ra,4(sp)
100000fa:	4402                	lw	s0,0(sp)
100000fc:	4501                	li	a0,0
100000fe:	0121                	addi	sp,sp,8
10000100:	8082                	ret

10000102 <pwm_test_independent>:
  * @brief  例程1：两路独立PWM呼吸灯
  * @note   PWM0和PWM1独立输出，占空比同步变化
  */
void pwm_test_independent(void)
{
    log_printf("Independent PWM Test\n");
10000102:	10001537          	lui	a0,0x10001
{
10000106:	1171                	addi	sp,sp,-4
    log_printf("Independent PWM Test\n");
10000108:	ed450513          	addi	a0,a0,-300 # 10000ed4 <otp_apply_cfg+0xb6>
{
1000010c:	c006                	sw	ra,0(sp)
    log_printf("Independent PWM Test\n");
1000010e:	2601                	jal	1000040e <log_printf>
    pwm_init(&pwm_independent[0]);
10000110:	20000537          	lui	a0,0x20000
10000114:	0c050513          	addi	a0,a0,192 # 200000c0 <pwm_independent>
10000118:	21dd                	jal	100005fe <pwm_init>
    //pwm_init(&pwm_independent[1]);
    
    uint8_t step = 0;
    int8_t dir = 1;
	pwm_duty_set(PWM4, PWM_CYCLE_CNT - 1);
1000011a:	6585                	lui	a1,0x1
1000011c:	bb758593          	addi	a1,a1,-1097 # bb7 <__STACK_SIZE+0x8b7>
10000120:	4511                	li	a0,4
10000122:	2341                	jal	100006a2 <pwm_duty_set>
//        
//        // 更新步进
//        step += dir;
//        if(step >= DUTY_STEPS || step == 0) dir = -dir;
        
        clkcal_delayms(10); // 10ms步进，总周期1秒
10000124:	4529                	li	a0,10
10000126:	2609                	jal	10000428 <clkcal_delayms>
    while(1) {
10000128:	bff5                	j	10000124 <pwm_test_independent+0x22>

1000012a <app_main>:
  * @note   系统启动后首先执行的函数
  * @param  无
  * @retval int 程序执行状态（始终返回0）
  */
int app_main(void)
{
1000012a:	1171                	addi	sp,sp,-4
1000012c:	c006                	sw	ra,0(sp)
     WDT_DIS();
1000012e:	400007b7          	lui	a5,0x40000
10000132:	1007a223          	sw	zero,260(a5) # 40000104 <__StackTop+0x1fffc104>
    // 通过注释选择测试例程
	
	//例程1：PWM0和PWM1独立输出，占空比同步变化
    pwm_test_independent();    		
10000136:	37f1                	jal	10000102 <pwm_test_independent>

10000138 <UART1_Handler>:
}

ATTRIBUTE_ISR void UART1_Handler(void)
{

}
10000138:	30200073          	mret

1000013c <WDT_Handler>:
ATTRIBUTE_ISR void GPADC_Handler(void)
{

}

ATTRIBUTE_ISR void WDT_Handler(void)
1000013c:	30200073          	mret

10000140 <GPIO_Handler>:
{

}

ATTRIBUTE_ISR void GPIO_Handler(void)
10000140:	30200073          	mret

10000144 <TIMER0_Handler>:
{

}

ATTRIBUTE_ISR void TIMER0_Handler(void)
10000144:	30200073          	mret

10000148 <TIMER1_Handler>:
{

}

ATTRIBUTE_ISR void TIMER1_Handler(void)
10000148:	30200073          	mret

1000014c <TIMER2_Handler>:
{

}

ATTRIBUTE_ISR void TIMER2_Handler(void)
1000014c:	30200073          	mret

10000150 <TIMER3_Handler>:
{

}

ATTRIBUTE_ISR void TIMER3_Handler(void)
10000150:	30200073          	mret

10000154 <TIMER4_Handler>:
{

}

ATTRIBUTE_ISR void TIMER4_Handler(void)
10000154:	30200073          	mret

10000158 <TIMER6_Handler>:
// ATTRIBUTE_ISR void TIMER5_Handler(void)
// {

// }

ATTRIBUTE_ISR void TIMER6_Handler(void)
10000158:	30200073          	mret

1000015c <TIMER7_Handler>:
{

}

ATTRIBUTE_ISR void TIMER7_Handler(void)
1000015c:	30200073          	mret

10000160 <print_string_to_buf>:

#if(LOG_ENABLE)

static void print_string_to_buf(uint8_t* uartSndBuf, uint8_t* uartSndBufUseLen, uint8_t* buf, int len)
{
	for(uint8_t i = 0; i < len; i ++)
10000160:	4781                	li	a5,0
	{
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
10000162:	0c700313          	li	t1,199
	for(uint8_t i = 0; i < len; i ++)
10000166:	00d7c363          	blt	a5,a3,1000016c <print_string_to_buf+0xc>
		}
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];

		*uartSndBufUseLen = *uartSndBufUseLen+1;
	}
}
1000016a:	8082                	ret
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
1000016c:	0005c703          	lbu	a4,0(a1)
10000170:	fee36de3          	bltu	t1,a4,1000016a <print_string_to_buf+0xa>
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
10000174:	00f602b3          	add	t0,a2,a5
10000178:	0002c283          	lbu	t0,0(t0)
1000017c:	972a                	add	a4,a4,a0
	for(uint8_t i = 0; i < len; i ++)
1000017e:	0785                	addi	a5,a5,1
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
10000180:	00570023          	sb	t0,0(a4)
		*uartSndBufUseLen = *uartSndBufUseLen+1;
10000184:	0005c703          	lbu	a4,0(a1)
	for(uint8_t i = 0; i < len; i ++)
10000188:	0ff7f793          	zext.b	a5,a5
		*uartSndBufUseLen = *uartSndBufUseLen+1;
1000018c:	0705                	addi	a4,a4,1
1000018e:	00e58023          	sb	a4,0(a1)
	for(uint8_t i = 0; i < len; i ++)
10000192:	bfd1                	j	10000166 <print_string_to_buf+0x6>

10000194 <dbg_print_string_raw>:

void dbg_print_string_raw(const char *format, va_list vaArgP)
{
10000194:	f0810113          	addi	sp,sp,-248
10000198:	d7a6                	sw	s1,236(sp)
1000019a:	db86                	sw	ra,244(sp)
1000019c:	d9a2                	sw	s0,240(sp)
1000019e:	c02a                	sw	a0,0(sp)
100001a0:	84ae                	mv	s1,a1
    char *pcStr, pcBuf[16], cFill;
    char HexFormat = 0;
    static const char* const g_pcHex1 = "0123456789abcdef";
    static const char* const g_pcHex2 = "0123456789ABCDEF";
    uint8_t uart_tx_buff[DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE];
    uint8_t uart_tx_local_ptr = 0;
100001a2:	000107a3          	sb	zero,15(sp)
    char HexFormat = 0;
100001a6:	c402                	sw	zero,8(sp)

    while(*format)
100001a8:	4782                	lw	a5,0(sp)
100001aa:	0007c703          	lbu	a4,0(a5)
100001ae:	e721                	bnez	a4,100001f6 <dbg_print_string_raw+0x62>
                }
            }//switch
        }//if
    }//while
    // Send packet
    uart_send(LOG_UART, uart_tx_buff, uart_tx_local_ptr);
100001b0:	00f14603          	lbu	a2,15(sp)
100001b4:	104c                	addi	a1,sp,36
100001b6:	41001537          	lui	a0,0x41001
100001ba:	2dc1                	jal	1000088a <uart_send>
}
100001bc:	50de                	lw	ra,244(sp)
100001be:	544e                	lw	s0,240(sp)
100001c0:	54be                	lw	s1,236(sp)
100001c2:	0f810113          	addi	sp,sp,248
100001c6:	8082                	ret
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
100001c8:	0685                	addi	a3,a3,1
100001ca:	4782                	lw	a5,0(sp)
100001cc:	00d78433          	add	s0,a5,a3
100001d0:	00044703          	lbu	a4,0(s0)
100001d4:	1cc70663          	beq	a4,a2,100003a0 <dbg_print_string_raw+0x20c>
100001d8:	fb65                	bnez	a4,100001c8 <dbg_print_string_raw+0x34>
        if(ulIdx>0)
100001da:	ce81                	beqz	a3,100001f2 <dbg_print_string_raw+0x5e>
            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format, ulIdx);
100001dc:	4602                	lw	a2,0(sp)
100001de:	00f10593          	addi	a1,sp,15
100001e2:	1048                	addi	a0,sp,36
100001e4:	c23a                	sw	a4,4(sp)
100001e6:	3fad                	jal	10000160 <print_string_to_buf>
        if(*format == '%')
100001e8:	4712                	lw	a4,4(sp)
100001ea:	02500693          	li	a3,37
100001ee:	1ad70b63          	beq	a4,a3,100003a4 <dbg_print_string_raw+0x210>
        format += ulIdx;
100001f2:	c022                	sw	s0,0(sp)
100001f4:	bf55                	j	100001a8 <dbg_print_string_raw+0x14>
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
100001f6:	4681                	li	a3,0
100001f8:	02500613          	li	a2,37
100001fc:	b7f9                	j	100001ca <dbg_print_string_raw+0x36>
           switch(*format++)
100001fe:	f9d70713          	addi	a4,a4,-99
10000202:	0ff77713          	zext.b	a4,a4
10000206:	465d                	li	a2,23
10000208:	1ce66c63          	bltu	a2,a4,100003e0 <dbg_print_string_raw+0x24c>
1000020c:	10001637          	lui	a2,0x10001
10000210:	070a                	slli	a4,a4,0x2
10000212:	f2060613          	addi	a2,a2,-224 # 10000f20 <otp_apply_cfg+0x102>
10000216:	9732                	add	a4,a4,a2
10000218:	4318                	lw	a4,0(a4)
1000021a:	8702                	jr	a4
1000021c:	05800693          	li	a3,88
10000220:	1cd71063          	bne	a4,a3,100003e0 <dbg_print_string_raw+0x24c>
                    ulValue = va_arg(vaArgP, unsigned long);
10000224:	00448793          	addi	a5,s1,4
10000228:	c23e                	sw	a5,4(sp)
1000022a:	409c                	lw	a5,0(s1)
                     HexFormat='x';
1000022c:	c43a                	sw	a4,8(sp)
                    ulNeg = 0;
1000022e:	4581                	li	a1,0
                    ulBase = 16;
10000230:	4741                	li	a4,16
                    ulValue = va_arg(vaArgP, unsigned long);
10000232:	c83e                	sw	a5,16(sp)
                    for(ulIdx = 1;
10000234:	4505                	li	a0,1
                        (((ulIdx * ulBase) <= ulValue) &&
10000236:	02e536b3          	mulhu	a3,a0,a4
1000023a:	02e50633          	mul	a2,a0,a4
1000023e:	00d036b3          	snez	a3,a3
10000242:	00c7e463          	bltu	a5,a2,1000024a <dbg_print_string_raw+0xb6>
10000246:	12068063          	beqz	a3,10000366 <dbg_print_string_raw+0x1d2>
                    if(ulNeg)
1000024a:	4681                	li	a3,0
1000024c:	cd81                	beqz	a1,10000264 <dbg_print_string_raw+0xd0>
                    if(ulNeg && (cFill == '0'))
1000024e:	03000613          	li	a2,48
                        ulCount--;
10000252:	147d                	addi	s0,s0,-1
                    if(ulNeg && (cFill == '0'))
10000254:	00c39863          	bne	t2,a2,10000264 <dbg_print_string_raw+0xd0>
                        pcBuf[ulPos++] = '-';
10000258:	02d00693          	li	a3,45
1000025c:	00d10a23          	sb	a3,20(sp)
10000260:	86ae                	mv	a3,a1
                        ulNeg = 0;
10000262:	4581                	li	a1,0
                    if((ulCount > 1) && (ulCount < 16))
10000264:	ffe40313          	addi	t1,s0,-2
10000268:	42b5                	li	t0,13
1000026a:	0850                	addi	a2,sp,20
1000026c:	0062ef63          	bltu	t0,t1,1000028a <dbg_print_string_raw+0xf6>
                        for(ulCount--; ulCount; ulCount--)
10000270:	fff40313          	addi	t1,s0,-1
10000274:	00d602b3          	add	t0,a2,a3
                            pcBuf[ulPos++] = cFill;
10000278:	00728023          	sb	t2,0(t0)
                        for(ulCount--; ulCount; ulCount--)
1000027c:	137d                	addi	t1,t1,-1
1000027e:	0285                	addi	t0,t0,1
10000280:	fe031ce3          	bnez	t1,10000278 <dbg_print_string_raw+0xe4>
10000284:	9436                	add	s0,s0,a3
10000286:	fff40693          	addi	a3,s0,-1
                    if(ulNeg)
1000028a:	c991                	beqz	a1,1000029e <dbg_print_string_raw+0x10a>
                        pcBuf[ulPos++] = '-';
1000028c:	0e068593          	addi	a1,a3,224
10000290:	0060                	addi	s0,sp,12
10000292:	95a2                	add	a1,a1,s0
10000294:	02d00313          	li	t1,45
10000298:	f2658423          	sb	t1,-216(a1)
1000029c:	0685                	addi	a3,a3,1
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
1000029e:	100015b7          	lui	a1,0x10001
100002a2:	f0458393          	addi	t2,a1,-252 # 10000f04 <otp_apply_cfg+0xe6>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
100002a6:	100015b7          	lui	a1,0x10001
100002aa:	07800413          	li	s0,120
100002ae:	ef058593          	addi	a1,a1,-272 # 10000ef0 <otp_apply_cfg+0xd2>
                    for(; ulIdx; ulIdx /= ulBase)
100002b2:	ed4d                	bnez	a0,1000036c <dbg_print_string_raw+0x1d8>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcBuf, ulPos);
100002b4:	00f10593          	addi	a1,sp,15
100002b8:	1048                	addi	a0,sp,36
100002ba:	355d                	jal	10000160 <print_string_to_buf>
                    break;
100002bc:	4492                	lw	s1,4(sp)
100002be:	b5ed                	j	100001a8 <dbg_print_string_raw+0x14>
                    if((format[-1] == '0') && (ulCount == 0))
100002c0:	03000613          	li	a2,48
100002c4:	00c71463          	bne	a4,a2,100002cc <dbg_print_string_raw+0x138>
100002c8:	e011                	bnez	s0,100002cc <dbg_print_string_raw+0x138>
                        cFill = '0';
100002ca:	83ba                	mv	t2,a4
                    ulCount *= 10;
100002cc:	4629                	li	a2,10
100002ce:	02c40633          	mul	a2,s0,a2
100002d2:	fd060613          	addi	a2,a2,-48
                    ulCount += format[-1] - '0';
100002d6:	00c70433          	add	s0,a4,a2
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
100002da:	4602                	lw	a2,0(sp)
100002dc:	a8e9                	j	100003b6 <dbg_print_string_raw+0x222>
                    ulValue = va_arg(vaArgP, unsigned long);
100002de:	409c                	lw	a5,0(s1)
100002e0:	00448413          	addi	s0,s1,4
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)&ulValue, 1);
100002e4:	4685                	li	a3,1
100002e6:	0810                	addi	a2,sp,16
100002e8:	00f10593          	addi	a1,sp,15
100002ec:	1048                	addi	a0,sp,36
                    ulValue = va_arg(vaArgP, unsigned long);
100002ee:	c83e                	sw	a5,16(sp)
100002f0:	84a2                	mv	s1,s0
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)&ulValue, 1);
100002f2:	35bd                	jal	10000160 <print_string_to_buf>
                    break;
100002f4:	bd55                	j	100001a8 <dbg_print_string_raw+0x14>
                    ulValue = va_arg(vaArgP, unsigned long);
100002f6:	00448793          	addi	a5,s1,4
100002fa:	c23e                	sw	a5,4(sp)
100002fc:	409c                	lw	a5,0(s1)
                    if((long)ulValue < 0)
100002fe:	0407db63          	bgez	a5,10000354 <dbg_print_string_raw+0x1c0>
                        ulValue = -(long)ulValue;
10000302:	40f007b3          	neg	a5,a5
                        ulNeg = 1;
10000306:	4585                	li	a1,1
                    ulBase = 10;
10000308:	4729                	li	a4,10
1000030a:	b725                	j	10000232 <dbg_print_string_raw+0x9e>
                    pcStr = va_arg(vaArgP, char *);
1000030c:	4090                	lw	a2,0(s1)
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
1000030e:	4681                	li	a3,0
10000310:	00d60733          	add	a4,a2,a3
10000314:	00074703          	lbu	a4,0(a4)
10000318:	eb19                	bnez	a4,1000032e <dbg_print_string_raw+0x19a>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcStr, ulIdx);
1000031a:	00f10593          	addi	a1,sp,15
1000031e:	1048                	addi	a0,sp,36
10000320:	c236                	sw	a3,4(sp)
10000322:	3d3d                	jal	10000160 <print_string_to_buf>
                    if(ulCount > ulIdx)
10000324:	4692                	lw	a3,4(sp)
10000326:	0086e663          	bltu	a3,s0,10000332 <dbg_print_string_raw+0x19e>
                    pcStr = va_arg(vaArgP, char *);
1000032a:	0491                	addi	s1,s1,4
1000032c:	bdb5                	j	100001a8 <dbg_print_string_raw+0x14>
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
1000032e:	0685                	addi	a3,a3,1
10000330:	b7c5                	j	10000310 <dbg_print_string_raw+0x17c>
                        ulCount -= ulIdx;
10000332:	8c15                	sub	s0,s0,a3
                            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)" ", 1);
10000334:	10001637          	lui	a2,0x10001
10000338:	4685                	li	a3,1
1000033a:	eec60613          	addi	a2,a2,-276 # 10000eec <otp_apply_cfg+0xce>
1000033e:	00f10593          	addi	a1,sp,15
10000342:	1048                	addi	a0,sp,36
10000344:	147d                	addi	s0,s0,-1
10000346:	3d29                	jal	10000160 <print_string_to_buf>
                        while(ulCount--)
10000348:	f475                	bnez	s0,10000334 <dbg_print_string_raw+0x1a0>
1000034a:	b7c5                	j	1000032a <dbg_print_string_raw+0x196>
                    ulValue = va_arg(vaArgP, unsigned long);
1000034c:	00448793          	addi	a5,s1,4
10000350:	c23e                	sw	a5,4(sp)
10000352:	409c                	lw	a5,0(s1)
                        ulNeg = 0;
10000354:	4581                	li	a1,0
10000356:	bf4d                	j	10000308 <dbg_print_string_raw+0x174>
                    ulValue = va_arg(vaArgP, unsigned long);
10000358:	00448793          	addi	a5,s1,4
1000035c:	c23e                	sw	a5,4(sp)
                     HexFormat='x';
1000035e:	07800713          	li	a4,120
                    ulValue = va_arg(vaArgP, unsigned long);
10000362:	409c                	lw	a5,0(s1)
                     HexFormat='x';
10000364:	b5e1                	j	1000022c <dbg_print_string_raw+0x98>
                        ulIdx *= ulBase, ulCount--)
10000366:	147d                	addi	s0,s0,-1
10000368:	8532                	mv	a0,a2
1000036a:	b5f1                	j	10000236 <dbg_print_string_raw+0xa2>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
1000036c:	02a7d333          	divu	t1,a5,a0
10000370:	44a2                	lw	s1,8(sp)
10000372:	02e37333          	remu	t1,t1,a4
10000376:	00849d63          	bne	s1,s0,10000390 <dbg_print_string_raw+0x1fc>
1000037a:	932e                	add	t1,t1,a1
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
1000037c:	00034303          	lbu	t1,0(t1)
10000380:	00d602b3          	add	t0,a2,a3
10000384:	0685                	addi	a3,a3,1
10000386:	00628023          	sb	t1,0(t0)
                    for(; ulIdx; ulIdx /= ulBase)
1000038a:	02e55533          	divu	a0,a0,a4
1000038e:	b715                	j	100002b2 <dbg_print_string_raw+0x11e>
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
10000390:	931e                	add	t1,t1,t2
10000392:	b7ed                	j	1000037c <dbg_print_string_raw+0x1e8>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format - 1, 1);
10000394:	4685                	li	a3,1
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)"ERROR", 5);
10000396:	00f10593          	addi	a1,sp,15
1000039a:	1048                	addi	a0,sp,36
1000039c:	33d1                	jal	10000160 <print_string_to_buf>
                    break;
1000039e:	b529                	j	100001a8 <dbg_print_string_raw+0x14>
        if(ulIdx>0)
100003a0:	e2069ee3          	bnez	a3,100001dc <dbg_print_string_raw+0x48>
            format++;
100003a4:	00140613          	addi	a2,s0,1
            cFill = ' ';
100003a8:	02000393          	li	t2,32
            ulCount = 0;
100003ac:	4401                	li	s0,0
           switch(*format++)
100003ae:	07a00693          	li	a3,122
100003b2:	06200593          	li	a1,98
100003b6:	00064703          	lbu	a4,0(a2)
100003ba:	00160793          	addi	a5,a2,1
100003be:	c03e                	sw	a5,0(sp)
100003c0:	02e6e063          	bltu	a3,a4,100003e0 <dbg_print_string_raw+0x24c>
100003c4:	e2e5ede3          	bltu	a1,a4,100001fe <dbg_print_string_raw+0x6a>
100003c8:	03900513          	li	a0,57
100003cc:	e4e568e3          	bltu	a0,a4,1000021c <dbg_print_string_raw+0x88>
100003d0:	02f00513          	li	a0,47
100003d4:	eee566e3          	bltu	a0,a4,100002c0 <dbg_print_string_raw+0x12c>
100003d8:	02500693          	li	a3,37
100003dc:	fad70ce3          	beq	a4,a3,10000394 <dbg_print_string_raw+0x200>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)"ERROR", 5);
100003e0:	10001637          	lui	a2,0x10001
100003e4:	4695                	li	a3,5
100003e6:	f1860613          	addi	a2,a2,-232 # 10000f18 <otp_apply_cfg+0xfa>
100003ea:	b775                	j	10000396 <dbg_print_string_raw+0x202>

100003ec <log_dbg_init>:

void log_dbg_init(void)
{
100003ec:	1171                	addi	sp,sp,-4
	gpio_set_func(LOG_UART_RX_PIN, LOG_UART_RX_FUNC|0x20);
100003ee:	02800593          	li	a1,40
100003f2:	4521                	li	a0,8
{
100003f4:	c006                	sw	ra,0(sp)
	gpio_set_func(LOG_UART_RX_PIN, LOG_UART_RX_FUNC|0x20);
100003f6:	2881                	jal	10000446 <gpio_set_func>
    gpio_set_func(LOG_UART_TX_PIN, LOG_UART_TX_FUNC);
100003f8:	45a5                	li	a1,9
100003fa:	852e                	mv	a0,a1
100003fc:	20a9                	jal	10000446 <gpio_set_func>
	
    uart_init(LOG_UART, LOG_UART_BAUDRATE);
}
100003fe:	4082                	lw	ra,0(sp)
    uart_init(LOG_UART, LOG_UART_BAUDRATE);
10000400:	65f1                	lui	a1,0x1c
10000402:	20058593          	addi	a1,a1,512 # 1c200 <__RAM_SIZE+0x18200>
10000406:	41001537          	lui	a0,0x41001
}
1000040a:	0111                	addi	sp,sp,4
    uart_init(LOG_UART, LOG_UART_BAUDRATE);
1000040c:	a649                	j	1000078e <uart_init>

1000040e <log_printf>:

    return 0;
}

void log_printf(const char *format, ...)
{
1000040e:	1111                	addi	sp,sp,-28
10000410:	c42e                	sw	a1,8(sp)
	va_list ap;

	va_start(ap, format);
10000412:	002c                	addi	a1,sp,8
{
10000414:	c206                	sw	ra,4(sp)
10000416:	c632                	sw	a2,12(sp)
10000418:	c836                	sw	a3,16(sp)
1000041a:	ca3a                	sw	a4,20(sp)
1000041c:	cc3e                	sw	a5,24(sp)
	va_start(ap, format);
1000041e:	c02e                	sw	a1,0(sp)

    dbg_print_string_raw(format, ap);
10000420:	3b95                	jal	10000194 <dbg_print_string_raw>

    va_end(ap);
}
10000422:	4092                	lw	ra,4(sp)
10000424:	0171                	addi	sp,sp,28
10000426:	8082                	ret

10000428 <clkcal_delayms>:
{
    unsigned int ts, td, tl;
    tl = d*32;  // Convert ms to RTC ticks (32us units)
    if(tl < 2) tl = 2;
    
    ts = SYS_CTRL->AON_RTC;
10000428:	400007b7          	lui	a5,0x40000
1000042c:	0b07a683          	lw	a3,176(a5) # 400000b0 <__StackTop+0x1fffc0b0>
    tl = d*32;  // Convert ms to RTC ticks (32us units)
10000430:	0516                	slli	a0,a0,0x5
    if(tl < 2) tl = 2;
10000432:	4709                	li	a4,2
10000434:	00e57363          	bgeu	a0,a4,1000043a <clkcal_delayms+0x12>
10000438:	853a                	mv	a0,a4
    td = ts + tl;
1000043a:	9536                	add	a0,a0,a3
    
    while(1) 
    {
        tl = SYS_CTRL->AON_RTC;
1000043c:	0b07a703          	lw	a4,176(a5)
        if(tl >= td) break;
10000440:	fea76ee3          	bltu	a4,a0,1000043c <clkcal_delayms+0x14>
    }
}
10000444:	8082                	ret

10000446 <gpio_set_func>:
 * @note This function directly writes to the GPIO configuration register.
 *       Bit[7:5]: Mode selection, Bit[4:0]: Function selection
 */
void gpio_set_func(ENUM_GPIO_PIN pin, uint8_t func_code)
{
    if(!VALID_PIN(pin)) return;
10000446:	47dd                	li	a5,23
10000448:	00a7e963          	bltu	a5,a0,1000045a <gpio_set_func+0x14>

    /* Direct register access with boundary check */
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
1000044c:	400107b7          	lui	a5,0x40010
10000450:	20078793          	addi	a5,a5,512 # 40010200 <__StackTop+0x2000c200>
10000454:	953e                	add	a0,a0,a5
10000456:	00b50023          	sb	a1,0(a0) # 41001000 <__StackTop+0x20ffd000>
}
1000045a:	8082                	ret

1000045c <timer_enable>:
 * 
 * @note Accesses CTRL register at offset 0x08 per timer instance
 */
void timer_enable(ENUM_TIMER TIMERx)
{
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  |= ENABLE ;
1000045c:	47d1                	li	a5,20
1000045e:	02f50533          	mul	a0,a0,a5
10000462:	410087b7          	lui	a5,0x41008
10000466:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
10000468:	953e                	add	a0,a0,a5
1000046a:	411c                	lw	a5,0(a0)
1000046c:	0017e793          	ori	a5,a5,1
10000470:	c11c                	sw	a5,0(a0)
}
10000472:	8082                	ret

10000474 <timer_disable>:
 * @brief Disable timer peripheral
 * @param TIMERx Timer instance (TIMER0-TIMER7)
 */
void timer_disable(ENUM_TIMER TIMERx)
{
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  &= ~ENABLE;
10000474:	47d1                	li	a5,20
10000476:	02f50533          	mul	a0,a0,a5
1000047a:	410087b7          	lui	a5,0x41008
1000047e:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
10000480:	953e                	add	a0,a0,a5
10000482:	411c                	lw	a5,0(a0)
10000484:	9bf9                	andi	a5,a5,-2
10000486:	c11c                	sw	a5,0(a0)
}
10000488:	8082                	ret

1000048a <timer_int_disable>:
 * @brief Disable timer interrupts
 * @param TIMERx Timer instance (TIMER0-TIMER7)
 */
void timer_int_disable(ENUM_TIMER TIMERx)
{
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  |= (TIMER_INTR_DISABLE);
1000048a:	47d1                	li	a5,20
1000048c:	02f50533          	mul	a0,a0,a5
10000490:	410087b7          	lui	a5,0x41008
10000494:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
10000496:	953e                	add	a0,a0,a5
10000498:	411c                	lw	a5,0(a0)
1000049a:	0047e793          	ori	a5,a5,4
1000049e:	c11c                	sw	a5,0(a0)
}
100004a0:	8082                	ret

100004a2 <timer_param_init>:
 * 2. Configure clock source and divider
 * 3. Set operation mode and load values
 * 4. Handle PLL clock special case
 */
void timer_param_init(ENUM_TIMER TIMERx,TIMER_InitTypeDef *timer_struct)
{
100004a2:	1151                	addi	sp,sp,-12
100004a4:	c222                	sw	s0,4(sp)
100004a6:	c026                	sw	s1,0(sp)
100004a8:	842e                	mv	s0,a1
100004aa:	84aa                	mv	s1,a0
100004ac:	c406                	sw	ra,8(sp)
	timer_disable(TIMERx);
100004ae:	37d9                	jal	10000474 <timer_disable>
	uint16_t clk = *(volatile uint32_t*)(SYS_CTRL_BASE + 0x30) ;
100004b0:	400006b7          	lui	a3,0x40000
100004b4:	5a98                	lw	a4,48(a3)
	clk &= ~(0x3 << (TIMERx * 2));
100004b6:	00149613          	slli	a2,s1,0x1
100004ba:	478d                	li	a5,3
100004bc:	00c797b3          	sll	a5,a5,a2
100004c0:	fff7c793          	not	a5,a5
100004c4:	8ff9                	and	a5,a5,a4
	clk |= (timer_struct->timer_clk << (TIMERx * 2));
100004c6:	00845703          	lhu	a4,8(s0)
100004ca:	00c71733          	sll	a4,a4,a2
100004ce:	8fd9                	or	a5,a5,a4
100004d0:	07c2                	slli	a5,a5,0x10
100004d2:	83c1                	srli	a5,a5,0x10
	*(volatile uint16_t*)(SYS_CTRL_BASE + 0x30) = clk;
100004d4:	02f69823          	sh	a5,48(a3) # 40000030 <__StackTop+0x1fffc030>

	if(timer_struct->timer_clk == TIMER_CLK_SEL_PLL48M)
100004d8:	00845703          	lhu	a4,8(s0)
100004dc:	4789                	li	a5,2
100004de:	00f71a63          	bne	a4,a5,100004f2 <timer_param_init+0x50>
	{
		*(volatile uint8_t*)(0x42002000) |= 2;
100004e2:	42002737          	lui	a4,0x42002
100004e6:	00074783          	lbu	a5,0(a4) # 42002000 <__StackTop+0x21ffe000>
100004ea:	0027e793          	ori	a5,a5,2
100004ee:	00f70023          	sb	a5,0(a4)
	}

	uint32_t divide = *(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) ;
100004f2:	40000637          	lui	a2,0x40000
100004f6:	5a58                	lw	a4,52(a2)
	divide &= ~(0xf << (TIMERx * 4));
100004f8:	00249693          	slli	a3,s1,0x2
100004fc:	47bd                	li	a5,15
100004fe:	00d797b3          	sll	a5,a5,a3
10000502:	fff7c793          	not	a5,a5
10000506:	8ff9                	and	a5,a5,a4
	divide |= (timer_struct->timer_clk_divide << (TIMERx * 4));
10000508:	4458                	lw	a4,12(s0)
1000050a:	00d71733          	sll	a4,a4,a3
1000050e:	8fd9                	or	a5,a5,a4
	*(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) = divide;

	uint32_t tmpreg;
	tmpreg = timer_struct->timer_pwm_en | timer_struct->timer_pwm0n100_en | timer_struct->timer_mode;
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx)* 0x14) &= 0x05;
10000510:	4751                	li	a4,20
10000512:	02e48733          	mul	a4,s1,a4
	*(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) = divide;
10000516:	da5c                	sw	a5,52(a2)
	tmpreg = timer_struct->timer_pwm_en | timer_struct->timer_pwm0n100_en | timer_struct->timer_mode;
10000518:	00044583          	lbu	a1,0(s0)
1000051c:	00144603          	lbu	a2,1(s0)
10000520:	00244783          	lbu	a5,2(s0)
10000524:	8e4d                	or	a2,a2,a1
10000526:	8e5d                	or	a2,a2,a5
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx)* 0x14) &= 0x05;
10000528:	410087b7          	lui	a5,0x41008
1000052c:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
1000052e:	97ba                	add	a5,a5,a4
10000530:	4388                	lw	a0,0(a5)
10000532:	8915                	andi	a0,a0,5
10000534:	c388                	sw	a0,0(a5)
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx)* 0x14) |= tmpreg;
10000536:	4388                	lw	a0,0(a5)
10000538:	8e49                	or	a2,a2,a0
1000053a:	c390                	sw	a2,0(a5)
	*(volatile uint16_t*)(TIMER_BASE + 0x00 + (TIMERx)* 0x14) = timer_struct->timer_loadcount;
1000053c:	410087b7          	lui	a5,0x41008
10000540:	973e                	add	a4,a4,a5
10000542:	00445783          	lhu	a5,4(s0)
10000546:	00f71023          	sh	a5,0(a4)
	if(timer_struct->timer_pwm_en == TIMER_PWM_ENABLE)
1000054a:	47a1                	li	a5,8
1000054c:	00f59b63          	bne	a1,a5,10000562 <timer_param_init+0xc0>
	*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (TIMERx) * 0x4) = timer_struct->timer_loadcount2;
10000550:	410087b7          	lui	a5,0x41008
10000554:	0b078793          	addi	a5,a5,176 # 410080b0 <__StackTop+0x210040b0>
10000558:	96be                	add	a3,a3,a5
1000055a:	00645783          	lhu	a5,6(s0)
1000055e:	00f69023          	sh	a5,0(a3)
}
10000562:	40a2                	lw	ra,8(sp)
10000564:	4412                	lw	s0,4(sp)
10000566:	4482                	lw	s1,0(sp)
10000568:	0131                	addi	sp,sp,12
1000056a:	8082                	ret

1000056c <pwm_reverse_set>:
 * @param pwm_ch PWM channel
 * @param reverse_en Enable flag for reverse mode
 */
void pwm_reverse_set(ENUM_PWM pwm_ch,uint8_t reverse_en)
{
	uint32_t tmpreg_val = *(volatile uint32_t*) (TIMER_BASE + 0x08 + (pwm_ch)* 0x14); 
1000056c:	47d1                	li	a5,20
1000056e:	02f50533          	mul	a0,a0,a5
10000572:	410087b7          	lui	a5,0x41008
10000576:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
10000578:	953e                	add	a0,a0,a5
1000057a:	411c                	lw	a5,0(a0)
	if(reverse_en)
1000057c:	c589                	beqz	a1,10000586 <pwm_reverse_set+0x1a>
	{
		tmpreg_val |=0x1<<16;
1000057e:	6741                	lui	a4,0x10
10000580:	8fd9                	or	a5,a5,a4
	}
	else
	{
		tmpreg_val &= ~(1<<16);
	}
	*(volatile uint32_t*) (TIMER_BASE + 0x08 + (pwm_ch)* 0x14) = tmpreg_val;
10000582:	c11c                	sw	a5,0(a0)
}
10000584:	8082                	ret
		tmpreg_val &= ~(1<<16);
10000586:	7741                	lui	a4,0xffff0
10000588:	177d                	addi	a4,a4,-1 # fffeffff <__StackTop+0xdffebfff>
1000058a:	8ff9                	and	a5,a5,a4
1000058c:	bfdd                	j	10000582 <pwm_reverse_set+0x16>

1000058e <pwm_dead_time_set>:
 * @param pwm_ch PWM channel
 * @param dead_time_cnt Dead time count value
 */
void pwm_dead_time_set(ENUM_PWM pwm_ch,uint16_t dead_time_cnt)
{
	uint32_t tmpreg_val = *(volatile uint32_t*) (TIMER_BASE + 0x08 + (pwm_ch)* 0x14); 
1000058e:	47d1                	li	a5,20
10000590:	02f507b3          	mul	a5,a0,a5
10000594:	41008737          	lui	a4,0x41008
10000598:	0721                	addi	a4,a4,8 # 41008008 <__StackTop+0x21004008>
1000059a:	97ba                	add	a5,a5,a4
1000059c:	4398                	lw	a4,0(a5)
	uint16_t tmp_dead_time = 0;
	if(dead_time_cnt)
1000059e:	c989                	beqz	a1,100005b0 <pwm_dead_time_set+0x22>
	{
		tmpreg_val |= 0x1<<5;
		if(dead_time_cnt <= 0x3f)
100005a0:	03f00693          	li	a3,63
100005a4:	00b6e863          	bltu	a3,a1,100005b4 <pwm_dead_time_set+0x26>
		{
			tmpreg_val |= 0x0<<14;
			tmpreg_val |= (dead_time_cnt&0x3F)<<8;
100005a8:	05a2                	slli	a1,a1,0x8
100005aa:	8dd9                	or	a1,a1,a4
100005ac:	0205e713          	ori	a4,a1,32
			tmp_dead_time = dead_time_cnt>>4;
			tmpreg_val |= (tmp_dead_time&0x3F)<<8;
		}
	}

  *(volatile uint32_t*) (TIMER_BASE + 0x08 + (pwm_ch)* 0x14) = tmpreg_val;
100005b0:	c398                	sw	a4,0(a5)
}
100005b2:	8082                	ret
		else if((dead_time_cnt>0x3f)&&(dead_time_cnt<=0xFF))
100005b4:	fc058693          	addi	a3,a1,-64
100005b8:	06c2                	slli	a3,a3,0x10
100005ba:	82c1                	srli	a3,a3,0x10
100005bc:	0bf00613          	li	a2,191
100005c0:	00d66a63          	bltu	a2,a3,100005d4 <pwm_dead_time_set+0x46>
			tmpreg_val |= (tmp_dead_time&0x3F)<<8;
100005c4:	8189                	srli	a1,a1,0x2
100005c6:	05a2                	slli	a1,a1,0x8
100005c8:	8dd9                	or	a1,a1,a4
100005ca:	6711                	lui	a4,0x4
			tmpreg_val |= (tmp_dead_time&0x3F)<<8;
100005cc:	02070713          	addi	a4,a4,32 # 4020 <__RAM_SIZE+0x20>
100005d0:	8f4d                	or	a4,a4,a1
100005d2:	bff9                	j	100005b0 <pwm_dead_time_set+0x22>
		else if((dead_time_cnt>0xff)&&(dead_time_cnt<=0x1FF))
100005d4:	f0058693          	addi	a3,a1,-256
100005d8:	06c2                	slli	a3,a3,0x10
100005da:	82c1                	srli	a3,a3,0x10
100005dc:	0ff00613          	li	a2,255
100005e0:	00d66763          	bltu	a2,a3,100005ee <pwm_dead_time_set+0x60>
			tmpreg_val |= (tmp_dead_time&0x3F)<<8;
100005e4:	818d                	srli	a1,a1,0x3
100005e6:	05a2                	slli	a1,a1,0x8
100005e8:	8dd9                	or	a1,a1,a4
100005ea:	6721                	lui	a4,0x8
100005ec:	b7c5                	j	100005cc <pwm_dead_time_set+0x3e>
			tmpreg_val |= (tmp_dead_time&0x3F)<<8;
100005ee:	6691                	lui	a3,0x4
100005f0:	0592                	slli	a1,a1,0x4
100005f2:	f0068693          	addi	a3,a3,-256 # 3f00 <__STACK_SIZE+0x3c00>
100005f6:	8df5                	and	a1,a1,a3
100005f8:	8dd9                	or	a1,a1,a4
100005fa:	6731                	lui	a4,0xc
100005fc:	bfc1                	j	100005cc <pwm_dead_time_set+0x3e>

100005fe <pwm_init>:
{
	TIMER_InitTypeDef pwm_init_struct;
	pwm_init_struct.timer_mode = TIMER_MODE_USER_DEFINED;
	pwm_init_struct.timer_clk_divide = TIMER_CLK_DIVIDE_2;
	pwm_init_struct.timer_clk = TIMER_CLK_SEL_XTAL24M;
	pwm_init_struct.timer_loadcount = pwm_cfg->pwm_Cycle_CNT - pwm_cfg->pwm_Init_Duty_CNT -2;
100005fe:	00055783          	lhu	a5,0(a0)
10000602:	00255703          	lhu	a4,2(a0)
{
10000606:	1111                	addi	sp,sp,-28
	pwm_init_struct.timer_loadcount = pwm_cfg->pwm_Cycle_CNT - pwm_cfg->pwm_Init_Duty_CNT -2;
10000608:	17f9                	addi	a5,a5,-2
1000060a:	8f99                	sub	a5,a5,a4
{
1000060c:	ca22                	sw	s0,20(sp)
1000060e:	842a                	mv	s0,a0
	pwm_init_struct.timer_pwm_en = TIMER_PWM_ENABLE;
	pwm_init_struct.timer_loadcount2 = pwm_cfg->pwm_Init_Duty_CNT;
	pwm_init_struct.timer_pwm0n100_en = TIMER_PWM0N100_DISABLE;
	
	timer_disable(pwm_cfg->pwm_CH);
10000610:	4548                	lw	a0,12(a0)
	pwm_init_struct.timer_loadcount = pwm_cfg->pwm_Cycle_CNT - pwm_cfg->pwm_Init_Duty_CNT -2;
10000612:	00f11423          	sh	a5,8(sp)
	pwm_init_struct.timer_pwm_en = TIMER_PWM_ENABLE;
10000616:	47a1                	li	a5,8
10000618:	00f11223          	sh	a5,4(sp)
	pwm_init_struct.timer_mode = TIMER_MODE_USER_DEFINED;
1000061c:	4789                	li	a5,2
	pwm_init_struct.timer_loadcount2 = pwm_cfg->pwm_Init_Duty_CNT;
1000061e:	00e11523          	sh	a4,10(sp)
	pwm_init_struct.timer_mode = TIMER_MODE_USER_DEFINED;
10000622:	00f10323          	sb	a5,6(sp)
{
10000626:	cc06                	sw	ra,24(sp)
	timer_disable(pwm_cfg->pwm_CH);
10000628:	c02a                	sw	a0,0(sp)
	pwm_init_struct.timer_clk_divide = TIMER_CLK_DIVIDE_2;
1000062a:	c802                	sw	zero,16(sp)
	pwm_init_struct.timer_clk = TIMER_CLK_SEL_XTAL24M;
1000062c:	00011623          	sh	zero,12(sp)
	timer_disable(pwm_cfg->pwm_CH);
10000630:	3591                	jal	10000474 <timer_disable>
	timer_param_init(pwm_cfg->pwm_CH,&pwm_init_struct);
10000632:	4502                	lw	a0,0(sp)
10000634:	004c                	addi	a1,sp,4
10000636:	35b5                	jal	100004a2 <timer_param_init>
	
	if(PWM_COMP == pwm_cfg->pwm_Mode)
10000638:	405c                	lw	a5,4(s0)
1000063a:	470d                	li	a4,3
1000063c:	00e79b63          	bne	a5,a4,10000652 <pwm_init+0x54>
	{
		pwm_dead_time_set(pwm_cfg->pwm_CH,pwm_cfg->pwm_DT_CNT);
10000640:	00845583          	lhu	a1,8(s0)
10000644:	4448                	lw	a0,12(s0)
10000646:	37a1                	jal	1000058e <pwm_dead_time_set>
	}
	
	if(PWM_POS&pwm_cfg->pwm_Mode)
	{
		gpio_set_func(pwm_cfg->pwm_Pin,TIMER_PWM_FUNC|0x20);
10000648:	4808                	lw	a0,16(s0)
1000064a:	02600593          	li	a1,38
1000064e:	3be5                	jal	10000446 <gpio_set_func>
10000650:	a019                	j	10000656 <pwm_init+0x58>
	if(PWM_POS&pwm_cfg->pwm_Mode)
10000652:	8b85                	andi	a5,a5,1
10000654:	fbf5                	bnez	a5,10000648 <pwm_init+0x4a>
	}
	if(PWM_NEG&pwm_cfg->pwm_Mode)
10000656:	405c                	lw	a5,4(s0)
10000658:	8b89                	andi	a5,a5,2
1000065a:	cb81                	beqz	a5,1000066a <pwm_init+0x6c>
	{
		pwm_reverse_set(pwm_cfg->pwm_CH,1);
1000065c:	4448                	lw	a0,12(s0)
1000065e:	4585                	li	a1,1
10000660:	3731                	jal	1000056c <pwm_reverse_set>
		gpio_set_func(pwm_cfg->pwm_N_Pin,TIMER_PWM_N_FUNC|0x20);
10000662:	4848                	lw	a0,20(s0)
10000664:	02700593          	li	a1,39
10000668:	3bf9                	jal	10000446 <gpio_set_func>
	}
	timer_int_disable(pwm_cfg->pwm_CH);
1000066a:	4448                	lw	a0,12(s0)
1000066c:	c02a                	sw	a0,0(sp)
1000066e:	3d31                	jal	1000048a <timer_int_disable>
	timer_enable(pwm_cfg->pwm_CH);
10000670:	4502                	lw	a0,0(sp)
10000672:	33ed                	jal	1000045c <timer_enable>

	for(int i=0;i<300;i++)asm("nop");
10000674:	4781                	li	a5,0
10000676:	12c00713          	li	a4,300
1000067a:	0001                	nop
1000067c:	0785                	addi	a5,a5,1
1000067e:	fee79ee3          	bne	a5,a4,1000067a <pwm_init+0x7c>
	uint32_t tmpreg = *(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_cfg->pwm_CH)* 0x14);
10000682:	445c                	lw	a5,12(s0)
10000684:	4751                	li	a4,20
	tmpreg |= TIMER_PWM0N100_ENABLE;
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_cfg->pwm_CH)* 0x14) = tmpreg;
}
10000686:	40e2                	lw	ra,24(sp)
	uint32_t tmpreg = *(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_cfg->pwm_CH)* 0x14);
10000688:	02e787b3          	mul	a5,a5,a4
1000068c:	41008737          	lui	a4,0x41008
10000690:	0721                	addi	a4,a4,8 # 41008008 <__StackTop+0x21004008>
}
10000692:	4452                	lw	s0,20(sp)
	uint32_t tmpreg = *(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_cfg->pwm_CH)* 0x14);
10000694:	97ba                	add	a5,a5,a4
10000696:	4398                	lw	a4,0(a5)
	tmpreg |= TIMER_PWM0N100_ENABLE;
10000698:	01076713          	ori	a4,a4,16
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_cfg->pwm_CH)* 0x14) = tmpreg;
1000069c:	c398                	sw	a4,0(a5)
}
1000069e:	0171                	addi	sp,sp,28
100006a0:	8082                	ret

100006a2 <pwm_duty_set>:
 * 
 * @note Maintains total period while updating active/inactive phases
 */
void pwm_duty_set(ENUM_PWM pwm_ch,uint16_t duty_cnt)
{
	uint16_t pwm_cycle = (*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) )+(*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4))+2;
100006a2:	4651                	li	a2,20
100006a4:	02c50633          	mul	a2,a0,a2
100006a8:	104027b7          	lui	a5,0x10402
100006ac:	02c78793          	addi	a5,a5,44 # 1040202c <__etext+0x401098>
100006b0:	953e                	add	a0,a0,a5
100006b2:	41008337          	lui	t1,0x41008
100006b6:	00251693          	slli	a3,a0,0x2
100006ba:	9332                	add	t1,t1,a2
100006bc:	00035703          	lhu	a4,0(t1) # 41008000 <__StackTop+0x21004000>
100006c0:	0006d783          	lhu	a5,0(a3)
100006c4:	973e                	add	a4,a4,a5
	uint32_t tmpreg = *(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_ch)* 0x14);
100006c6:	410087b7          	lui	a5,0x41008
100006ca:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
100006cc:	963e                	add	a2,a2,a5
100006ce:	4208                	lw	a0,0(a2)
	uint16_t pwm_cycle = (*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) )+(*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4))+2;
100006d0:	0742                	slli	a4,a4,0x10
100006d2:	8341                	srli	a4,a4,0x10
	
	uint16_t pwm_high_ouput_count = 0;
	uint16_t pwm_low_ouput_count = 0;
	if((duty_cnt == 0)||(duty_cnt == pwm_cycle))
100006d4:	e999                	bnez	a1,100006ea <pwm_duty_set+0x48>
	{
		tmpreg |= TIMER_PWM0N100_ENABLE;
		
		pwm_high_ouput_count = (duty_cnt)?(pwm_cycle -2):0;
		pwm_low_ouput_count =  (duty_cnt)?0:(pwm_cycle -2);
100006d6:	85ba                	mv	a1,a4
		tmpreg |= TIMER_PWM0N100_ENABLE;
100006d8:	01056513          	ori	a0,a0,16
		pwm_low_ouput_count =  (duty_cnt)?0:(pwm_cycle -2);
100006dc:	4701                	li	a4,0
	{
		tmpreg &= ~TIMER_PWM0N100_ENABLE;
		pwm_high_ouput_count = duty_cnt -1;
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
	}
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_ch)* 0x14) = tmpreg;
100006de:	c208                	sw	a0,0(a2)
	*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) = pwm_low_ouput_count;
100006e0:	00b31023          	sh	a1,0(t1)
	*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4) = pwm_high_ouput_count;
100006e4:	00e69023          	sh	a4,0(a3)
}
100006e8:	8082                	ret
	uint16_t pwm_cycle = (*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) )+(*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4))+2;
100006ea:	00270793          	addi	a5,a4,2
100006ee:	07c2                	slli	a5,a5,0x10
100006f0:	83c1                	srli	a5,a5,0x10
	if((duty_cnt == 0)||(duty_cnt == pwm_cycle))
100006f2:	00b79663          	bne	a5,a1,100006fe <pwm_duty_set+0x5c>
		tmpreg |= TIMER_PWM0N100_ENABLE;
100006f6:	01056513          	ori	a0,a0,16
		pwm_low_ouput_count =  (duty_cnt)?0:(pwm_cycle -2);
100006fa:	4581                	li	a1,0
100006fc:	b7cd                	j	100006de <pwm_duty_set+0x3c>
		pwm_high_ouput_count = duty_cnt -1;
100006fe:	fff58713          	addi	a4,a1,-1
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
10000702:	40b785b3          	sub	a1,a5,a1
10000706:	15fd                	addi	a1,a1,-1
		pwm_high_ouput_count = duty_cnt -1;
10000708:	0742                	slli	a4,a4,0x10
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
1000070a:	05c2                	slli	a1,a1,0x10
		tmpreg &= ~TIMER_PWM0N100_ENABLE;
1000070c:	993d                	andi	a0,a0,-17
		pwm_high_ouput_count = duty_cnt -1;
1000070e:	8341                	srli	a4,a4,0x10
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
10000710:	81c1                	srli	a1,a1,0x10
10000712:	b7f1                	j	100006de <pwm_duty_set+0x3c>

10000714 <get_uart_clk>:
 * 
 * @note Checks SYS_CLKSEL register configuration
 */
uint32_t get_uart_clk(void)
{
    if( SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL == 2)
10000714:	400007b7          	lui	a5,0x40000
10000718:	53dc                	lw	a5,36(a5)
1000071a:	4709                	li	a4,2
1000071c:	83a9                	srli	a5,a5,0xa
1000071e:	8b8d                	andi	a5,a5,3
10000720:	00e79763          	bne	a5,a4,1000072e <get_uart_clk+0x1a>
    {
        return 48000000;
10000724:	02dc7537          	lui	a0,0x2dc7
10000728:	c0050513          	addi	a0,a0,-1024 # 2dc6c00 <__ROM_SIZE+0x2d86c00>
1000072c:	8082                	ret
    }
    else
    {
        return 24000000;
1000072e:	016e3537          	lui	a0,0x16e3
10000732:	60050513          	addi	a0,a0,1536 # 16e3600 <__ROM_SIZE+0x16a3600>
    }
}
10000736:	8082                	ret

10000738 <uart_set_baudrate>:
 * 2. Set Divisor Latch Access Bit (DLAB)
 * 3. Program DLL/DLH/DLF registers
 * 4. Clear DLAB
 */
void uart_set_baudrate(UART_Sel_e uartx, UART_BAUDRATE_E baudrate)
{
10000738:	1141                	addi	sp,sp,-16
1000073a:	c606                	sw	ra,12(sp)
1000073c:	c422                	sw	s0,8(sp)
1000073e:	c226                	sw	s1,4(sp)
10000740:	c02a                	sw	a0,0(sp)
10000742:	84ae                	mv	s1,a1
	UART_Type *UARTx = (UART_Type*)uartx;

    int divisor = ((get_uart_clk() / baudrate) >> 4);
10000744:	3fc1                	jal	10000714 <get_uart_clk>
10000746:	02955433          	divu	s0,a0,s1
	
	int fract = (get_uart_clk() / baudrate)&0xF;
1000074a:	37e9                	jal	10000714 <get_uart_clk>
	
    //Set Divisor Latch Access Bit (DLAB)
    UARTx->LCR_b.DLAB = 1;
1000074c:	4782                	lw	a5,0(sp)
    UARTx->DLH = (divisor >> 8) & 0xff;
    UARTx->DLF = fract;
    
    //Clear DLAB
    UARTx->LCR_b.DLAB = 0;
}
1000074e:	40b2                	lw	ra,12(sp)
    UARTx->LCR_b.DLAB = 1;
10000750:	00c7c703          	lbu	a4,12(a5) # 4000000c <__StackTop+0x1fffc00c>
10000754:	f8076713          	ori	a4,a4,-128
10000758:	00e78623          	sb	a4,12(a5)
	int fract = (get_uart_clk() / baudrate)&0xF;
1000075c:	02955533          	divu	a0,a0,s1
    int divisor = ((get_uart_clk() / baudrate) >> 4);
10000760:	8011                	srli	s0,s0,0x4
    UARTx->DLL = divisor & 0xff;
10000762:	0ff47713          	zext.b	a4,s0
    UARTx->DLH = (divisor >> 8) & 0xff;
10000766:	8421                	srai	s0,s0,0x8
    UARTx->DLL = divisor & 0xff;
10000768:	00e78023          	sb	a4,0(a5)
    UARTx->DLH = (divisor >> 8) & 0xff;
1000076c:	0ff47413          	zext.b	s0,s0
10000770:	00878223          	sb	s0,4(a5)
}
10000774:	4422                	lw	s0,8(sp)
10000776:	4492                	lw	s1,4(sp)
    UARTx->DLF = fract;
10000778:	893d                	andi	a0,a0,15
1000077a:	0ca78023          	sb	a0,192(a5)
    UARTx->LCR_b.DLAB = 0;
1000077e:	00c7c703          	lbu	a4,12(a5)
10000782:	07f77713          	andi	a4,a4,127
10000786:	00e78623          	sb	a4,12(a5)
}
1000078a:	0141                	addi	sp,sp,16
1000078c:	8082                	ret

1000078e <uart_init>:
 * - 8 data bits, 1 stop bit, no parity
 * - FIFO enabled with selected trigger level
 * - Receiver interrupt enabled
 */
void uart_init(UART_Sel_e uartx, UART_BAUDRATE_E baudrate)
{
1000078e:	1151                	addi	sp,sp,-12
10000790:	c222                	sw	s0,4(sp)
	UART_Type *UARTx = (UART_Type*)uartx;
    
    //Clock select: 24MHz
    SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = 1;
10000792:	40000737          	lui	a4,0x40000
{
10000796:	c406                	sw	ra,8(sp)
    SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = 1;
10000798:	535c                	lw	a5,36(a4)
1000079a:	76fd                	lui	a3,0xfffff
1000079c:	3ff68693          	addi	a3,a3,1023 # fffff3ff <__StackTop+0xdfffb3ff>
100007a0:	8ff5                	and	a5,a5,a3
100007a2:	4007e793          	ori	a5,a5,1024
100007a6:	d35c                	sw	a5,36(a4)

    //make uart device in idle state before starting to config
	uint8_t uart_id =(uartx == UART0)?0:1;    //modify, 20250502
100007a8:	befff7b7          	lui	a5,0xbefff
100007ac:	97aa                	add	a5,a5,a0
100007ae:	00f037b3          	snez	a5,a5
	RESET_UART(uart_id);
100007b2:	07a9                	addi	a5,a5,10 # befff00a <__StackTop+0x9effb00a>
100007b4:	4685                	li	a3,1
100007b6:	00f697b3          	sll	a5,a3,a5
100007ba:	c71c                	sw	a5,8(a4)
{
100007bc:	842a                	mv	s0,a0
	RESET_UART(uart_id);
100007be:	c002                	sw	zero,0(sp)
100007c0:	4725                	li	a4,9
100007c2:	4782                	lw	a5,0(sp)
100007c4:	0af75f63          	bge	a4,a5,10000882 <uart_init+0xf4>
100007c8:	400007b7          	lui	a5,0x40000
100007cc:	0007a423          	sw	zero,8(a5) # 40000008 <__StackTop+0x1fffc008>
    
    //Baudrate config
    uart_set_baudrate(uartx, baudrate);
100007d0:	8522                	mv	a0,s0
100007d2:	379d                	jal	10000738 <uart_set_baudrate>

    //SetParity: NONE
    UARTx->LCR &= (~LCR_PARITY_ENABLE);
100007d4:	00c44783          	lbu	a5,12(s0)
  \param [in]      IRQn  Interrupt number.
  \param [in]  priority  Priority to set.
 */
__STATIC_INLINE void csi_vic_set_prio(int32_t IRQn, uint32_t priority)
{
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
100007d8:	e08006b7          	lui	a3,0xe0800
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
100007dc:	4621                	li	a2,8
100007de:	0f77f793          	andi	a5,a5,247
100007e2:	00f40623          	sb	a5,12(s0)

    //SetWordSize: LCR_WORD_SIZE_8
    UARTx->LCR |= LCR_WORD_SIZE_8;
100007e6:	00c44783          	lbu	a5,12(s0)
    UARTx->FCR_b.RT = 1;
    
    uint32_t irq_n  = (uartx == UART0)?UART0_IRQn:UART1_IRQn;
    NVIC_SetPriority(irq_n, IRQ_HIGH_PRIORITY);
    NVIC_EnableIRQ(irq_n);
}
100007ea:	40a2                	lw	ra,8(sp)
    UARTx->LCR |= LCR_WORD_SIZE_8;
100007ec:	0037e793          	ori	a5,a5,3
100007f0:	00f40623          	sb	a5,12(s0)
    UARTx->LCR &= LCR_STOP_BIT1;
100007f4:	00c44783          	lbu	a5,12(s0)
100007f8:	0fb7f793          	andi	a5,a5,251
100007fc:	00f40623          	sb	a5,12(s0)
    UARTx->IER_b.ERBFI = 0;
10000800:	00444783          	lbu	a5,4(s0)
10000804:	9bf9                	andi	a5,a5,-2
10000806:	00f40223          	sb	a5,4(s0)
    UARTx->IER_b.ETBEI = 0;
1000080a:	00444783          	lbu	a5,4(s0)
1000080e:	9bf5                	andi	a5,a5,-3
10000810:	00f40223          	sb	a5,4(s0)
    UARTx->FCR_b.FIFOE = 0x1;
10000814:	00844783          	lbu	a5,8(s0)
10000818:	0017e793          	ori	a5,a5,1
1000081c:	00f40423          	sb	a5,8(s0)
    UARTx->FCR_b.RT = 1;
10000820:	00844783          	lbu	a5,8(s0)
10000824:	03f7f793          	andi	a5,a5,63
10000828:	0407e793          	ori	a5,a5,64
1000082c:	00f40423          	sb	a5,8(s0)
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
10000830:	42d8                	lw	a4,4(a3)
    uint32_t irq_n  = (uartx == UART0)?UART0_IRQn:UART1_IRQn;
10000832:	410017b7          	lui	a5,0x41001
10000836:	40f407b3          	sub	a5,s0,a5
1000083a:	00f037b3          	snez	a5,a5
1000083e:	07e1                	addi	a5,a5,24 # 41001018 <__StackTop+0x20ffd018>
10000840:	8355                	srli	a4,a4,0x15
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000842:	8b3d                	andi	a4,a4,15
10000844:	078a                	slli	a5,a5,0x2
10000846:	8e19                	sub	a2,a2,a4

    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10000848:	97b6                	add	a5,a5,a3
1000084a:	6705                	lui	a4,0x1
1000084c:	97ba                	add	a5,a5,a4
1000084e:	0037c703          	lbu	a4,3(a5)
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000852:	0ff00693          	li	a3,255
10000856:	00c696b3          	sll	a3,a3,a2
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
1000085a:	fff6c693          	not	a3,a3
1000085e:	8f75                	and	a4,a4,a3
10000860:	468d                	li	a3,3
10000862:	00c696b3          	sll	a3,a3,a2
10000866:	8f55                	or	a4,a4,a3
10000868:	0ff77713          	zext.b	a4,a4
1000086c:	00e781a3          	sb	a4,3(a5)
    CLIC->CLICINT[IRQn].IE |= CLIC_INTIE_IE_Msk;
10000870:	0017c703          	lbu	a4,1(a5)
}
10000874:	4412                	lw	s0,4(sp)
10000876:	00176713          	ori	a4,a4,1
1000087a:	00e780a3          	sb	a4,1(a5)
1000087e:	0131                	addi	sp,sp,12
10000880:	8082                	ret
	RESET_UART(uart_id);
10000882:	4782                	lw	a5,0(sp)
10000884:	0785                	addi	a5,a5,1
10000886:	c03e                	sw	a5,0(sp)
10000888:	bf2d                	j	100007c2 <uart_init+0x34>

1000088a <uart_send>:
{
	UART_Type *UARTx = (UART_Type*)uartx;
    uint8_t  *ptmp = pdata;
    uint32_t pos = 0;

    while (pos < len)
1000088a:	962e                	add	a2,a2,a1
1000088c:	00c59363          	bne	a1,a2,10000892 <uart_send+0x8>
    {
        while (!(UARTx->LSR& LSR_TRANS_EMPTY));

        UARTx->THR = ptmp[pos++];
    }
}
10000890:	8082                	ret
        while (!(UARTx->LSR& LSR_TRANS_EMPTY));
10000892:	01455783          	lhu	a5,20(a0)
10000896:	0207f793          	andi	a5,a5,32
1000089a:	dfe5                	beqz	a5,10000892 <uart_send+0x8>
        UARTx->THR = ptmp[pos++];
1000089c:	0005c783          	lbu	a5,0(a1)
100008a0:	0585                	addi	a1,a1,1
100008a2:	00f51023          	sh	a5,0(a0)
100008a6:	b7dd                	j	1000088c <uart_send+0x2>

100008a8 <Default_Handler>:
100008a8:	400007b7          	lui	a5,0x40000
100008ac:	0f800713          	li	a4,248
100008b0:	10e7a023          	sw	a4,256(a5) # 40000100 <__StackTop+0x1fffc100>
100008b4:	a001                	j	100008b4 <Default_Handler+0xc>

100008b6 <clic_init>:
100008b6:	e0800737          	lui	a4,0xe0800
100008ba:	435c                	lw	a5,4(a4)
100008bc:	83d1                	srli	a5,a5,0x14
100008be:	8bf9                	andi	a5,a5,30
100008c0:	00f70023          	sb	a5,0(a4) # e0800000 <__StackTop+0xc07fc000>
100008c4:	4701                	li	a4,0
100008c6:	e0800537          	lui	a0,0xe0800
100008ca:	6585                	lui	a1,0x1
100008cc:	4685                	li	a3,1
100008ce:	03000613          	li	a2,48
100008d2:	00271793          	slli	a5,a4,0x2
100008d6:	97aa                	add	a5,a5,a0
100008d8:	97ae                	add	a5,a5,a1
100008da:	00d78023          	sb	a3,0(a5)
100008de:	000780a3          	sb	zero,1(a5)
100008e2:	00d78123          	sb	a3,2(a5)
100008e6:	0705                	addi	a4,a4,1
100008e8:	fec715e3          	bne	a4,a2,100008d2 <clic_init+0x1c>
100008ec:	8082                	ret

100008ee <t1100_rom_init>:
100008ee:	8082                	ret

100008f0 <ram_init>:
100008f0:	1171                	addi	sp,sp,-4
100008f2:	c006                	sw	ra,0(sp)
100008f4:	10001737          	lui	a4,0x10001
100008f8:	f8070713          	addi	a4,a4,-128 # 10000f80 <__exidx_end>
100008fc:	100017b7          	lui	a5,0x10001
10000900:	f8c78793          	addi	a5,a5,-116 # 10000f8c <__copy_table_end__>
10000904:	86ba                	mv	a3,a4
10000906:	853e                	mv	a0,a5
10000908:	04f76563          	bltu	a4,a5,10000952 <ram_init+0x62>
1000090c:	10001737          	lui	a4,0x10001
10000910:	f8c70713          	addi	a4,a4,-116 # 10000f8c <__copy_table_end__>
10000914:	100017b7          	lui	a5,0x10001
10000918:	f9478793          	addi	a5,a5,-108 # 10000f94 <__etext>
1000091c:	06f77063          	bgeu	a4,a5,1000097c <ram_init+0x8c>
10000920:	86ba                	mv	a3,a4
10000922:	100015b7          	lui	a1,0x10001
10000926:	f9358593          	addi	a1,a1,-109 # 10000f93 <__copy_table_end__+0x7>
1000092a:	8d99                	sub	a1,a1,a4
1000092c:	99e1                	andi	a1,a1,-8
1000092e:	05a1                	addi	a1,a1,8
10000930:	95ba                	add	a1,a1,a4
10000932:	a089                	j	10000974 <ram_init+0x84>
10000934:	00279613          	slli	a2,a5,0x2
10000938:	4298                	lw	a4,0(a3)
1000093a:	9732                	add	a4,a4,a2
1000093c:	430c                	lw	a1,0(a4)
1000093e:	42d8                	lw	a4,4(a3)
10000940:	9732                	add	a4,a4,a2
10000942:	c30c                	sw	a1,0(a4)
10000944:	0785                	addi	a5,a5,1
10000946:	4698                	lw	a4,8(a3)
10000948:	fee7e6e3          	bltu	a5,a4,10000934 <ram_init+0x44>
1000094c:	06b1                	addi	a3,a3,12 # e080000c <__StackTop+0xc07fc00c>
1000094e:	faa6ffe3          	bgeu	a3,a0,1000090c <ram_init+0x1c>
10000952:	4698                	lw	a4,8(a3)
10000954:	4781                	li	a5,0
10000956:	ff79                	bnez	a4,10000934 <ram_init+0x44>
10000958:	bfd5                	j	1000094c <ram_init+0x5c>
1000095a:	4298                	lw	a4,0(a3)
1000095c:	00279613          	slli	a2,a5,0x2
10000960:	9732                	add	a4,a4,a2
10000962:	00072023          	sw	zero,0(a4)
10000966:	0785                	addi	a5,a5,1
10000968:	42d8                	lw	a4,4(a3)
1000096a:	fee7e8e3          	bltu	a5,a4,1000095a <ram_init+0x6a>
1000096e:	06a1                	addi	a3,a3,8
10000970:	00b68663          	beq	a3,a1,1000097c <ram_init+0x8c>
10000974:	42d8                	lw	a4,4(a3)
10000976:	4781                	li	a5,0
10000978:	f36d                	bnez	a4,1000095a <ram_init+0x6a>
1000097a:	bfd5                	j	1000096e <ram_init+0x7e>
1000097c:	3f8d                	jal	100008ee <t1100_rom_init>
1000097e:	4082                	lw	ra,0(sp)
10000980:	0111                	addi	sp,sp,4
10000982:	8082                	ret

10000984 <PMU_OnChip_Init>:
10000984:	8082                	ret

10000986 <sys_entry>:
10000986:	400007b7          	lui	a5,0x40000
1000098a:	4398                	lw	a4,0(a5)
1000098c:	6785                	lui	a5,0x1
1000098e:	10178793          	addi	a5,a5,257 # 1101 <__STACK_SIZE+0xe01>
10000992:	00f70363          	beq	a4,a5,10000998 <sys_entry+0x12>
10000996:	8082                	ret
10000998:	1141                	addi	sp,sp,-16
1000099a:	c606                	sw	ra,12(sp)
1000099c:	c422                	sw	s0,8(sp)
1000099e:	c226                	sw	s1,4(sp)
100009a0:	3f81                	jal	100008f0 <ram_init>
100009a2:	3f11                	jal	100008b6 <clic_init>
100009a4:	40080437          	lui	s0,0x40080
100009a8:	4785                	li	a5,1
100009aa:	c83c                	sw	a5,80(s0)
100009ac:	42000737          	lui	a4,0x42000
100009b0:	6785                	lui	a5,0x1
100009b2:	70178793          	addi	a5,a5,1793 # 1701 <__STACK_SIZE+0x1401>
100009b6:	10f72023          	sw	a5,256(a4) # 42000100 <__StackTop+0x21ffc100>
100009ba:	2051                	jal	10000a3e <otp_load_cfg>
100009bc:	218d                	jal	10000e1e <otp_apply_cfg>
100009be:	37d9                	jal	10000984 <PMU_OnChip_Init>
100009c0:	400004b7          	lui	s1,0x40000
100009c4:	50dc                	lw	a5,36(s1)
100009c6:	001007b7          	lui	a5,0x100
100009ca:	40078793          	addi	a5,a5,1024 # 100400 <__ROM_SIZE+0xc0400>
100009ce:	d0dc                	sw	a5,36(s1)
100009d0:	42002737          	lui	a4,0x42002
100009d4:	431c                	lw	a5,0(a4)
100009d6:	9bf5                	andi	a5,a5,-3
100009d8:	c31c                	sw	a5,0(a4)
100009da:	11042783          	lw	a5,272(s0) # 40080110 <__StackTop+0x2007c110>
100009de:	6721                	lui	a4,0x8
100009e0:	80070713          	addi	a4,a4,-2048 # 7800 <__RAM_SIZE+0x3800>
100009e4:	8fd9                	or	a5,a5,a4
100009e6:	10f42823          	sw	a5,272(s0)
100009ea:	00fcd537          	lui	a0,0xfcd
100009ee:	bff50513          	addi	a0,a0,-1025 # fccbff <__ROM_SIZE+0xf8cbff>
100009f2:	0ffff097          	auipc	ra,0xffff
100009f6:	702080e7          	jalr	1794(ra) # 200000f4 <poweron_unused_gpio_mask_parse_and_set>
100009fa:	12044783          	lbu	a5,288(s0)
100009fe:	0047e793          	ori	a5,a5,4
10000a02:	12f40023          	sb	a5,288(s0)
10000a06:	40000793          	li	a5,1024
10000a0a:	c49c                	sw	a5,8(s1)
10000a0c:	c002                	sw	zero,0(sp)
10000a0e:	4702                	lw	a4,0(sp)
10000a10:	47a5                	li	a5,9
10000a12:	00e7c963          	blt	a5,a4,10000a24 <sys_entry+0x9e>
10000a16:	873e                	mv	a4,a5
10000a18:	4782                	lw	a5,0(sp)
10000a1a:	0785                	addi	a5,a5,1
10000a1c:	c03e                	sw	a5,0(sp)
10000a1e:	4782                	lw	a5,0(sp)
10000a20:	fef75ce3          	bge	a4,a5,10000a18 <sys_entry+0x92>
10000a24:	400007b7          	lui	a5,0x40000
10000a28:	0007a423          	sw	zero,8(a5) # 40000008 <__StackTop+0x1fffc008>
10000a2c:	300467f3          	csrrsi	a5,mstatus,8
10000a30:	e84ff0ef          	jal	100000b4 <main>
10000a34:	40b2                	lw	ra,12(sp)
10000a36:	4422                	lw	s0,8(sp)
10000a38:	4492                	lw	s1,4(sp)
10000a3a:	0141                	addi	sp,sp,16
10000a3c:	8082                	ret

10000a3e <otp_load_cfg>:
10000a3e:	1f8046b7          	lui	a3,0x1f804
10000a42:	f3068713          	addi	a4,a3,-208 # 1f803f30 <__etext+0xf802f9c>
10000a46:	200007b7          	lui	a5,0x20000
10000a4a:	18c78793          	addi	a5,a5,396 # 2000018c <g_otp_cfg>
10000a4e:	f7868693          	addi	a3,a3,-136
10000a52:	00072383          	lw	t2,0(a4)
10000a56:	00472283          	lw	t0,4(a4)
10000a5a:	00872303          	lw	t1,8(a4)
10000a5e:	4748                	lw	a0,12(a4)
10000a60:	4b0c                	lw	a1,16(a4)
10000a62:	4b50                	lw	a2,20(a4)
10000a64:	0077a023          	sw	t2,0(a5)
10000a68:	0057a223          	sw	t0,4(a5)
10000a6c:	0067a423          	sw	t1,8(a5)
10000a70:	c7c8                	sw	a0,12(a5)
10000a72:	cb8c                	sw	a1,16(a5)
10000a74:	cbd0                	sw	a2,20(a5)
10000a76:	0761                	addi	a4,a4,24
10000a78:	07e1                	addi	a5,a5,24
10000a7a:	fcd71ce3          	bne	a4,a3,10000a52 <otp_load_cfg+0x14>
10000a7e:	200007b7          	lui	a5,0x20000
10000a82:	18c7c703          	lbu	a4,396(a5) # 2000018c <g_otp_cfg>
10000a86:	0ff00793          	li	a5,255
10000a8a:	00f71d63          	bne	a4,a5,10000aa4 <otp_load_cfg+0x66>
10000a8e:	20000737          	lui	a4,0x20000
10000a92:	18c70713          	addi	a4,a4,396 # 2000018c <g_otp_cfg>
10000a96:	00074783          	lbu	a5,0(a4)
10000a9a:	9bc1                	andi	a5,a5,-16
10000a9c:	00a7e793          	ori	a5,a5,10
10000aa0:	00f70023          	sb	a5,0(a4)
10000aa4:	200007b7          	lui	a5,0x20000
10000aa8:	18e7c703          	lbu	a4,398(a5) # 2000018e <g_otp_cfg+0x2>
10000aac:	0ff00793          	li	a5,255
10000ab0:	10f70f63          	beq	a4,a5,10000bce <otp_load_cfg+0x190>
10000ab4:	200007b7          	lui	a5,0x20000
10000ab8:	1907d703          	lhu	a4,400(a5) # 20000190 <g_otp_cfg+0x4>
10000abc:	67c1                	lui	a5,0x10
10000abe:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
10000ac0:	12f70363          	beq	a4,a5,10000be6 <otp_load_cfg+0x1a8>
10000ac4:	200007b7          	lui	a5,0x20000
10000ac8:	1927d703          	lhu	a4,402(a5) # 20000192 <g_otp_cfg+0x6>
10000acc:	67c1                	lui	a5,0x10
10000ace:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
10000ad0:	12f70263          	beq	a4,a5,10000bf4 <otp_load_cfg+0x1b6>
10000ad4:	200007b7          	lui	a5,0x20000
10000ad8:	1947d703          	lhu	a4,404(a5) # 20000194 <g_otp_cfg+0x8>
10000adc:	67c1                	lui	a5,0x10
10000ade:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
10000ae0:	12f70163          	beq	a4,a5,10000c02 <otp_load_cfg+0x1c4>
10000ae4:	200007b7          	lui	a5,0x20000
10000ae8:	1987a703          	lw	a4,408(a5) # 20000198 <g_otp_cfg+0xc>
10000aec:	57fd                	li	a5,-1
10000aee:	12f70763          	beq	a4,a5,10000c1c <otp_load_cfg+0x1de>
10000af2:	200007b7          	lui	a5,0x20000
10000af6:	19c7a703          	lw	a4,412(a5) # 2000019c <g_otp_cfg+0x10>
10000afa:	57fd                	li	a5,-1
10000afc:	14f70263          	beq	a4,a5,10000c40 <otp_load_cfg+0x202>
10000b00:	200007b7          	lui	a5,0x20000
10000b04:	1a07a703          	lw	a4,416(a5) # 200001a0 <g_otp_cfg+0x14>
10000b08:	57fd                	li	a5,-1
10000b0a:	14f70d63          	beq	a4,a5,10000c64 <otp_load_cfg+0x226>
10000b0e:	200007b7          	lui	a5,0x20000
10000b12:	1a47a703          	lw	a4,420(a5) # 200001a4 <g_otp_cfg+0x18>
10000b16:	57fd                	li	a5,-1
10000b18:	16f70863          	beq	a4,a5,10000c88 <otp_load_cfg+0x24a>
10000b1c:	200007b7          	lui	a5,0x20000
10000b20:	1a87a703          	lw	a4,424(a5) # 200001a8 <g_otp_cfg+0x1c>
10000b24:	57fd                	li	a5,-1
10000b26:	18f70363          	beq	a4,a5,10000cac <otp_load_cfg+0x26e>
10000b2a:	200007b7          	lui	a5,0x20000
10000b2e:	1ac7a703          	lw	a4,428(a5) # 200001ac <g_otp_cfg+0x20>
10000b32:	57fd                	li	a5,-1
10000b34:	18f70e63          	beq	a4,a5,10000cd0 <otp_load_cfg+0x292>
10000b38:	200007b7          	lui	a5,0x20000
10000b3c:	1b07a703          	lw	a4,432(a5) # 200001b0 <g_otp_cfg+0x24>
10000b40:	57fd                	li	a5,-1
10000b42:	1af70963          	beq	a4,a5,10000cf4 <otp_load_cfg+0x2b6>
10000b46:	200007b7          	lui	a5,0x20000
10000b4a:	1b47a703          	lw	a4,436(a5) # 200001b4 <g_otp_cfg+0x28>
10000b4e:	57fd                	li	a5,-1
10000b50:	1cf70663          	beq	a4,a5,10000d1c <otp_load_cfg+0x2de>
10000b54:	200007b7          	lui	a5,0x20000
10000b58:	1b87d703          	lhu	a4,440(a5) # 200001b8 <g_otp_cfg+0x2c>
10000b5c:	67c1                	lui	a5,0x10
10000b5e:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
10000b60:	1ef70063          	beq	a4,a5,10000d40 <otp_load_cfg+0x302>
10000b64:	200007b7          	lui	a5,0x20000
10000b68:	1bc7d703          	lhu	a4,444(a5) # 200001bc <g_otp_cfg+0x30>
10000b6c:	67c1                	lui	a5,0x10
10000b6e:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
10000b70:	1ef70363          	beq	a4,a5,10000d56 <otp_load_cfg+0x318>
10000b74:	200007b7          	lui	a5,0x20000
10000b78:	1be7d703          	lhu	a4,446(a5) # 200001be <g_otp_cfg+0x32>
10000b7c:	67c1                	lui	a5,0x10
10000b7e:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
10000b80:	1ef70663          	beq	a4,a5,10000d6c <otp_load_cfg+0x32e>
10000b84:	200007b7          	lui	a5,0x20000
10000b88:	1c07d703          	lhu	a4,448(a5) # 200001c0 <g_otp_cfg+0x34>
10000b8c:	67c1                	lui	a5,0x10
10000b8e:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
10000b90:	1ef70963          	beq	a4,a5,10000d82 <otp_load_cfg+0x344>
10000b94:	200007b7          	lui	a5,0x20000
10000b98:	1c47a703          	lw	a4,452(a5) # 200001c4 <g_otp_cfg+0x38>
10000b9c:	57fd                	li	a5,-1
10000b9e:	1ef70f63          	beq	a4,a5,10000d9c <otp_load_cfg+0x35e>
10000ba2:	200007b7          	lui	a5,0x20000
10000ba6:	1c87a703          	lw	a4,456(a5) # 200001c8 <g_otp_cfg+0x3c>
10000baa:	57fd                	li	a5,-1
10000bac:	20f70463          	beq	a4,a5,10000db4 <otp_load_cfg+0x376>
10000bb0:	200007b7          	lui	a5,0x20000
10000bb4:	1cc7a703          	lw	a4,460(a5) # 200001cc <g_otp_cfg+0x40>
10000bb8:	57fd                	li	a5,-1
10000bba:	20f70c63          	beq	a4,a5,10000dd2 <otp_load_cfg+0x394>
10000bbe:	200007b7          	lui	a5,0x20000
10000bc2:	1d07a703          	lw	a4,464(a5) # 200001d0 <g_otp_cfg+0x44>
10000bc6:	57fd                	li	a5,-1
10000bc8:	22f70963          	beq	a4,a5,10000dfa <otp_load_cfg+0x3bc>
10000bcc:	8082                	ret
10000bce:	20000737          	lui	a4,0x20000
10000bd2:	18c70713          	addi	a4,a4,396 # 2000018c <g_otp_cfg>
10000bd6:	00274783          	lbu	a5,2(a4)
10000bda:	9bc1                	andi	a5,a5,-16
10000bdc:	0037e793          	ori	a5,a5,3
10000be0:	00f70123          	sb	a5,2(a4)
10000be4:	bdc1                	j	10000ab4 <otp_load_cfg+0x76>
10000be6:	200007b7          	lui	a5,0x20000
10000bea:	f8d00713          	li	a4,-115
10000bee:	18e78823          	sb	a4,400(a5) # 20000190 <g_otp_cfg+0x4>
10000bf2:	bdc9                	j	10000ac4 <otp_load_cfg+0x86>
10000bf4:	200007b7          	lui	a5,0x20000
10000bf8:	fb700713          	li	a4,-73
10000bfc:	18e78923          	sb	a4,402(a5) # 20000192 <g_otp_cfg+0x6>
10000c00:	bdd1                	j	10000ad4 <otp_load_cfg+0x96>
10000c02:	20000737          	lui	a4,0x20000
10000c06:	18c70713          	addi	a4,a4,396 # 2000018c <g_otp_cfg>
10000c0a:	00875783          	lhu	a5,8(a4)
10000c0e:	c007f793          	andi	a5,a5,-1024
10000c12:	1407e793          	ori	a5,a5,320
10000c16:	00f71423          	sh	a5,8(a4)
10000c1a:	b5e9                	j	10000ae4 <otp_load_cfg+0xa6>
10000c1c:	20000737          	lui	a4,0x20000
10000c20:	18c70713          	addi	a4,a4,396 # 2000018c <g_otp_cfg>
10000c24:	475c                	lw	a5,12(a4)
10000c26:	76fd                	lui	a3,0xfffff
10000c28:	8ff5                	and	a5,a5,a3
10000c2a:	2587e793          	ori	a5,a5,600
10000c2e:	fc0106b7          	lui	a3,0xfc010
10000c32:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000c34:	8ff5                	and	a5,a5,a3
10000c36:	02ab06b7          	lui	a3,0x2ab0
10000c3a:	8fd5                	or	a5,a5,a3
10000c3c:	c75c                	sw	a5,12(a4)
10000c3e:	bd55                	j	10000af2 <otp_load_cfg+0xb4>
10000c40:	20000737          	lui	a4,0x20000
10000c44:	18c70713          	addi	a4,a4,396 # 2000018c <g_otp_cfg>
10000c48:	4b1c                	lw	a5,16(a4)
10000c4a:	76fd                	lui	a3,0xfffff
10000c4c:	8ff5                	and	a5,a5,a3
10000c4e:	0c87e793          	ori	a5,a5,200
10000c52:	fc0106b7          	lui	a3,0xfc010
10000c56:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000c58:	8ff5                	and	a5,a5,a3
10000c5a:	00e406b7          	lui	a3,0xe40
10000c5e:	8fd5                	or	a5,a5,a3
10000c60:	cb1c                	sw	a5,16(a4)
10000c62:	bd79                	j	10000b00 <otp_load_cfg+0xc2>
10000c64:	20000737          	lui	a4,0x20000
10000c68:	18c70713          	addi	a4,a4,396 # 2000018c <g_otp_cfg>
10000c6c:	4b5c                	lw	a5,20(a4)
10000c6e:	76fd                	lui	a3,0xfffff
10000c70:	8ff5                	and	a5,a5,a3
10000c72:	4b07e793          	ori	a5,a5,1200
10000c76:	fc0106b7          	lui	a3,0xfc010
10000c7a:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000c7c:	8ff5                	and	a5,a5,a3
10000c7e:	02ab06b7          	lui	a3,0x2ab0
10000c82:	8fd5                	or	a5,a5,a3
10000c84:	cb5c                	sw	a5,20(a4)
10000c86:	b561                	j	10000b0e <otp_load_cfg+0xd0>
10000c88:	20000737          	lui	a4,0x20000
10000c8c:	18c70713          	addi	a4,a4,396 # 2000018c <g_otp_cfg>
10000c90:	4f1c                	lw	a5,24(a4)
10000c92:	76fd                	lui	a3,0xfffff
10000c94:	8ff5                	and	a5,a5,a3
10000c96:	1907e793          	ori	a5,a5,400
10000c9a:	fc0106b7          	lui	a3,0xfc010
10000c9e:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000ca0:	8ff5                	and	a5,a5,a3
10000ca2:	00e406b7          	lui	a3,0xe40
10000ca6:	8fd5                	or	a5,a5,a3
10000ca8:	cf1c                	sw	a5,24(a4)
10000caa:	bd8d                	j	10000b1c <otp_load_cfg+0xde>
10000cac:	20000737          	lui	a4,0x20000
10000cb0:	18c70713          	addi	a4,a4,396 # 2000018c <g_otp_cfg>
10000cb4:	4f5c                	lw	a5,28(a4)
10000cb6:	76fd                	lui	a3,0xfffff
10000cb8:	8ff5                	and	a5,a5,a3
10000cba:	7087e793          	ori	a5,a5,1800
10000cbe:	fc0106b7          	lui	a3,0xfc010
10000cc2:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000cc4:	8ff5                	and	a5,a5,a3
10000cc6:	02ab06b7          	lui	a3,0x2ab0
10000cca:	8fd5                	or	a5,a5,a3
10000ccc:	cf5c                	sw	a5,28(a4)
10000cce:	bdb1                	j	10000b2a <otp_load_cfg+0xec>
10000cd0:	20000737          	lui	a4,0x20000
10000cd4:	18c70713          	addi	a4,a4,396 # 2000018c <g_otp_cfg>
10000cd8:	531c                	lw	a5,32(a4)
10000cda:	76fd                	lui	a3,0xfffff
10000cdc:	8ff5                	and	a5,a5,a3
10000cde:	2587e793          	ori	a5,a5,600
10000ce2:	fc0106b7          	lui	a3,0xfc010
10000ce6:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000ce8:	8ff5                	and	a5,a5,a3
10000cea:	00e406b7          	lui	a3,0xe40
10000cee:	8fd5                	or	a5,a5,a3
10000cf0:	d31c                	sw	a5,32(a4)
10000cf2:	b599                	j	10000b38 <otp_load_cfg+0xfa>
10000cf4:	20000737          	lui	a4,0x20000
10000cf8:	18c70713          	addi	a4,a4,396 # 2000018c <g_otp_cfg>
10000cfc:	535c                	lw	a5,36(a4)
10000cfe:	76fd                	lui	a3,0xfffff
10000d00:	8ff5                	and	a5,a5,a3
10000d02:	6685                	lui	a3,0x1
10000d04:	96068693          	addi	a3,a3,-1696 # 960 <__STACK_SIZE+0x660>
10000d08:	8fd5                	or	a5,a5,a3
10000d0a:	fc0106b7          	lui	a3,0xfc010
10000d0e:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000d10:	8ff5                	and	a5,a5,a3
10000d12:	02ab06b7          	lui	a3,0x2ab0
10000d16:	8fd5                	or	a5,a5,a3
10000d18:	d35c                	sw	a5,36(a4)
10000d1a:	b535                	j	10000b46 <otp_load_cfg+0x108>
10000d1c:	20000737          	lui	a4,0x20000
10000d20:	18c70713          	addi	a4,a4,396 # 2000018c <g_otp_cfg>
10000d24:	571c                	lw	a5,40(a4)
10000d26:	76fd                	lui	a3,0xfffff
10000d28:	8ff5                	and	a5,a5,a3
10000d2a:	3207e793          	ori	a5,a5,800
10000d2e:	fc0106b7          	lui	a3,0xfc010
10000d32:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000d34:	8ff5                	and	a5,a5,a3
10000d36:	00e406b7          	lui	a3,0xe40
10000d3a:	8fd5                	or	a5,a5,a3
10000d3c:	d71c                	sw	a5,40(a4)
10000d3e:	bd19                	j	10000b54 <otp_load_cfg+0x116>
10000d40:	200007b7          	lui	a5,0x20000
10000d44:	18c78793          	addi	a5,a5,396 # 2000018c <g_otp_cfg>
10000d48:	02c7d703          	lhu	a4,44(a5)
10000d4c:	3ff76713          	ori	a4,a4,1023
10000d50:	02e79623          	sh	a4,44(a5)
10000d54:	bd01                	j	10000b64 <otp_load_cfg+0x126>
10000d56:	200007b7          	lui	a5,0x20000
10000d5a:	18c78793          	addi	a5,a5,396 # 2000018c <g_otp_cfg>
10000d5e:	0307d703          	lhu	a4,48(a5)
10000d62:	76fd                	lui	a3,0xfffff
10000d64:	8f75                	and	a4,a4,a3
10000d66:	02e79823          	sh	a4,48(a5)
10000d6a:	b529                	j	10000b74 <otp_load_cfg+0x136>
10000d6c:	200007b7          	lui	a5,0x20000
10000d70:	18c78793          	addi	a5,a5,396 # 2000018c <g_otp_cfg>
10000d74:	0327d703          	lhu	a4,50(a5)
10000d78:	76fd                	lui	a3,0xfffff
10000d7a:	8f75                	and	a4,a4,a3
10000d7c:	02e79923          	sh	a4,50(a5)
10000d80:	b511                	j	10000b84 <otp_load_cfg+0x146>
10000d82:	20000737          	lui	a4,0x20000
10000d86:	18c70713          	addi	a4,a4,396 # 2000018c <g_otp_cfg>
10000d8a:	03475783          	lhu	a5,52(a4)
10000d8e:	76fd                	lui	a3,0xfffff
10000d90:	8ff5                	and	a5,a5,a3
10000d92:	40c7e793          	ori	a5,a5,1036
10000d96:	02f71a23          	sh	a5,52(a4)
10000d9a:	bbed                	j	10000b94 <otp_load_cfg+0x156>
10000d9c:	20000737          	lui	a4,0x20000
10000da0:	18c70713          	addi	a4,a4,396 # 2000018c <g_otp_cfg>
10000da4:	5f1c                	lw	a5,56(a4)
10000da6:	800006b7          	lui	a3,0x80000
10000daa:	8ff5                	and	a5,a5,a3
10000dac:	0357e793          	ori	a5,a5,53
10000db0:	df1c                	sw	a5,56(a4)
10000db2:	bbc5                	j	10000ba2 <otp_load_cfg+0x164>
10000db4:	20000737          	lui	a4,0x20000
10000db8:	18c70713          	addi	a4,a4,396 # 2000018c <g_otp_cfg>
10000dbc:	5f5c                	lw	a5,60(a4)
10000dbe:	800006b7          	lui	a3,0x80000
10000dc2:	8ff5                	and	a5,a5,a3
10000dc4:	0003b6b7          	lui	a3,0x3b
10000dc8:	98068693          	addi	a3,a3,-1664 # 3a980 <__RAM_SIZE+0x36980>
10000dcc:	8fd5                	or	a5,a5,a3
10000dce:	df5c                	sw	a5,60(a4)
10000dd0:	b3c5                	j	10000bb0 <otp_load_cfg+0x172>
10000dd2:	20000737          	lui	a4,0x20000
10000dd6:	18c70713          	addi	a4,a4,396 # 2000018c <g_otp_cfg>
10000dda:	433c                	lw	a5,64(a4)
10000ddc:	76fd                	lui	a3,0xfffff
10000dde:	8ff5                	and	a5,a5,a3
10000de0:	6685                	lui	a3,0x1
10000de2:	bb868693          	addi	a3,a3,-1096 # bb8 <__STACK_SIZE+0x8b8>
10000de6:	8fd5                	or	a5,a5,a3
10000de8:	fc0106b7          	lui	a3,0xfc010
10000dec:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000dee:	8ff5                	and	a5,a5,a3
10000df0:	035506b7          	lui	a3,0x3550
10000df4:	8fd5                	or	a5,a5,a3
10000df6:	c33c                	sw	a5,64(a4)
10000df8:	b3d9                	j	10000bbe <otp_load_cfg+0x180>
10000dfa:	20000737          	lui	a4,0x20000
10000dfe:	18c70713          	addi	a4,a4,396 # 2000018c <g_otp_cfg>
10000e02:	437c                	lw	a5,68(a4)
10000e04:	76fd                	lui	a3,0xfffff
10000e06:	8ff5                	and	a5,a5,a3
10000e08:	7d07e793          	ori	a5,a5,2000
10000e0c:	fc0106b7          	lui	a3,0xfc010
10000e10:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000e12:	8ff5                	and	a5,a5,a3
10000e14:	023906b7          	lui	a3,0x2390
10000e18:	8fd5                	or	a5,a5,a3
10000e1a:	c37c                	sw	a5,68(a4)
10000e1c:	8082                	ret

10000e1e <otp_apply_cfg>:
10000e1e:	400807b7          	lui	a5,0x40080
10000e22:	1047a603          	lw	a2,260(a5) # 40080104 <__StackTop+0x2007c104>
10000e26:	fffc4737          	lui	a4,0xfffc4
10000e2a:	177d                	addi	a4,a4,-1 # fffc3fff <__StackTop+0xdffbffff>
10000e2c:	8e79                	and	a2,a2,a4
10000e2e:	20000737          	lui	a4,0x20000
10000e32:	18c70713          	addi	a4,a4,396 # 2000018c <g_otp_cfg>
10000e36:	00275683          	lhu	a3,2(a4)
10000e3a:	8abd                	andi	a3,a3,15
10000e3c:	06ba                	slli	a3,a3,0xe
10000e3e:	8ed1                	or	a3,a3,a2
10000e40:	10d7a223          	sw	a3,260(a5)
10000e44:	1087a603          	lw	a2,264(a5)
10000e48:	76c1                	lui	a3,0xffff0
10000e4a:	0ff68693          	addi	a3,a3,255 # ffff00ff <__StackTop+0xdffec0ff>
10000e4e:	8e75                	and	a2,a2,a3
10000e50:	00474683          	lbu	a3,4(a4)
10000e54:	06a2                	slli	a3,a3,0x8
10000e56:	8ed1                	or	a3,a3,a2
10000e58:	10d7a423          	sw	a3,264(a5)
10000e5c:	10c7a603          	lw	a2,268(a5)
10000e60:	76e1                	lui	a3,0xffff8
10000e62:	07f68693          	addi	a3,a3,127 # ffff807f <__StackTop+0xdfff407f>
10000e66:	8e75                	and	a2,a2,a3
10000e68:	00674683          	lbu	a3,6(a4)
10000e6c:	069e                	slli	a3,a3,0x7
10000e6e:	8ed1                	or	a3,a3,a2
10000e70:	10d7a623          	sw	a3,268(a5)
10000e74:	1107a603          	lw	a2,272(a5)
10000e78:	ff0406b7          	lui	a3,0xff040
10000e7c:	16fd                	addi	a3,a3,-1 # ff03ffff <__StackTop+0xdf03bfff>
10000e7e:	8e75                	and	a2,a2,a3
10000e80:	5f14                	lw	a3,56(a4)
10000e82:	06ca                	slli	a3,a3,0x12
10000e84:	8ed1                	or	a3,a3,a2
10000e86:	10d7a823          	sw	a3,272(a5)
10000e8a:	42002637          	lui	a2,0x42002
10000e8e:	4614                	lw	a3,8(a2)
10000e90:	880007b7          	lui	a5,0x88000
10000e94:	17fd                	addi	a5,a5,-1 # 87ffffff <__StackTop+0x67ffbfff>
10000e96:	8efd                	and	a3,a3,a5
10000e98:	431c                	lw	a5,0(a4)
10000e9a:	8bbd                	andi	a5,a5,15
10000e9c:	07ee                	slli	a5,a5,0x1b
10000e9e:	8fd5                	or	a5,a5,a3
10000ea0:	c61c                	sw	a5,8(a2)
10000ea2:	8082                	ret
10000ea4:	5f4b4453          	.insn	4, 0x5f4b4453
10000ea8:	4556                	lw	a0,84(sp)
10000eaa:	5352                	lw	t1,52(sp)
10000eac:	4f49                	li	t5,18
10000eae:	3a4e                	.insn	2, 0x3a4e
10000eb0:	7825                	lui	a6,0xfffe9
10000eb2:	0a20                	addi	s0,sp,280
10000eb4:	0000                	unimp
10000eb6:	0000                	unimp
10000eb8:	5f4b4453          	.insn	4, 0x5f4b4453
10000ebc:	4144                	lw	s1,4(a0)
10000ebe:	4554                	lw	a3,12(a0)
10000ec0:	253a                	.insn	2, 0x253a
10000ec2:	2078                	.insn	2, 0x2078
10000ec4:	000a                	c.slli	zero,0x2
10000ec6:	0000                	unimp
10000ec8:	6476                	.insn	2, 0x6476
10000eca:	3a64                	.insn	2, 0x3a64
10000ecc:	7825                	lui	a6,0xfffe9
10000ece:	0d20                	addi	s0,sp,664
10000ed0:	000a                	c.slli	zero,0x2
10000ed2:	0000                	unimp
10000ed4:	6e49                	lui	t3,0x12
10000ed6:	6564                	.insn	2, 0x6564
10000ed8:	6570                	.insn	2, 0x6570
10000eda:	646e                	.insn	2, 0x646e
10000edc:	6e65                	lui	t3,0x19
10000ede:	2074                	.insn	2, 0x2074
10000ee0:	5750                	lw	a2,44(a4)
10000ee2:	204d                	jal	10000f84 <__exidx_end+0x4>
10000ee4:	6554                	.insn	2, 0x6554
10000ee6:	000a7473          	csrrci	s0,0x0,20
10000eea:	0000                	unimp
10000eec:	0020                	addi	s0,sp,8
10000eee:	0000                	unimp
10000ef0:	3130                	.insn	2, 0x3130
10000ef2:	3332                	.insn	2, 0x3332
10000ef4:	3534                	.insn	2, 0x3534
10000ef6:	3736                	.insn	2, 0x3736
10000ef8:	3938                	.insn	2, 0x3938
10000efa:	6261                	lui	tp,0x18
10000efc:	66656463          	bltu	a0,t1,10001564 <__etext+0x5d0>
10000f00:	0000                	unimp
10000f02:	0000                	unimp
10000f04:	3130                	.insn	2, 0x3130
10000f06:	3332                	.insn	2, 0x3332
10000f08:	3534                	.insn	2, 0x3534
10000f0a:	3736                	.insn	2, 0x3736
10000f0c:	3938                	.insn	2, 0x3938
10000f0e:	4241                	li	tp,16
10000f10:	46454443          	.insn	4, 0x46454443
10000f14:	0000                	unimp
10000f16:	0000                	unimp
10000f18:	5245                	li	tp,-15
10000f1a:	4f52                	lw	t5,20(sp)
10000f1c:	0052                	c.slli	zero,0x14
10000f1e:	0000                	unimp
10000f20:	02de                	slli	t0,t0,0x17
10000f22:	1000                	addi	s0,sp,32
10000f24:	02f6                	slli	t0,t0,0x1d
10000f26:	1000                	addi	s0,sp,32
10000f28:	03e0                	addi	s0,sp,460
10000f2a:	1000                	addi	s0,sp,32
10000f2c:	03e0                	addi	s0,sp,460
10000f2e:	1000                	addi	s0,sp,32
10000f30:	03e0                	addi	s0,sp,460
10000f32:	1000                	addi	s0,sp,32
10000f34:	03e0                	addi	s0,sp,460
10000f36:	1000                	addi	s0,sp,32
10000f38:	03e0                	addi	s0,sp,460
10000f3a:	1000                	addi	s0,sp,32
10000f3c:	03e0                	addi	s0,sp,460
10000f3e:	1000                	addi	s0,sp,32
10000f40:	03e0                	addi	s0,sp,460
10000f42:	1000                	addi	s0,sp,32
10000f44:	02da                	slli	t0,t0,0x16
10000f46:	1000                	addi	s0,sp,32
10000f48:	03e0                	addi	s0,sp,460
10000f4a:	1000                	addi	s0,sp,32
10000f4c:	03e0                	addi	s0,sp,460
10000f4e:	1000                	addi	s0,sp,32
10000f50:	03e0                	addi	s0,sp,460
10000f52:	1000                	addi	s0,sp,32
10000f54:	0358                	addi	a4,sp,388
10000f56:	1000                	addi	s0,sp,32
10000f58:	03e0                	addi	s0,sp,460
10000f5a:	1000                	addi	s0,sp,32
10000f5c:	03e0                	addi	s0,sp,460
10000f5e:	1000                	addi	s0,sp,32
10000f60:	030c                	addi	a1,sp,384
10000f62:	1000                	addi	s0,sp,32
10000f64:	03e0                	addi	s0,sp,460
10000f66:	1000                	addi	s0,sp,32
10000f68:	034c                	addi	a1,sp,388
10000f6a:	1000                	addi	s0,sp,32
10000f6c:	03e0                	addi	s0,sp,460
10000f6e:	1000                	addi	s0,sp,32
10000f70:	03e0                	addi	s0,sp,460
10000f72:	1000                	addi	s0,sp,32
10000f74:	0358                	addi	a4,sp,388
10000f76:	1000                	addi	s0,sp,32
10000f78:	03e0                	addi	s0,sp,460
10000f7a:	1000                	addi	s0,sp,32
10000f7c:	02f6                	slli	t0,t0,0x1d
10000f7e:	1000                	addi	s0,sp,32

Disassembly of section .data:

20000000 <__VECTOR_TABLE>:
	...
2000000c:	08a8 1000 0000 0000 0000 0000 0000 0000     ................
2000001c:	08a8 1000 0000 0000 0000 0000 0000 0000     ................
2000002c:	08a8 1000 0000 0000 0000 0000 0000 0000     ................
2000003c:	0000 0000 013c 1000 08a8 1000 00f0 2000     ....<.......... 
2000004c:	08a8 1000 08a8 1000 08a8 1000 08a8 1000     ................
2000005c:	08a8 1000 08a8 1000 0138 1000 08a8 1000     ........8.......
2000006c:	08a8 1000 08a8 1000 08a8 1000 08a8 1000     ................
2000007c:	08a8 1000 0140 1000 08a8 1000 08a8 1000     ....@...........
2000008c:	08a8 1000 08a8 1000 08a8 1000 08a8 1000     ................
2000009c:	08a8 1000 0144 1000 0148 1000 014c 1000     ....D...H...L...
200000ac:	0150 1000 0154 1000 08a8 1000 0158 1000     P...T.......X...
200000bc:	015c 1000                                   \...

200000c0 <pwm_independent>:
200000c0:	0bb8 0000 0001 0000 0000 0000 0004 0000     ................
200000d0:	0004 0000 0000 0000 0bb8 0000 0001 0000     ................
200000e0:	0000 0000 0007 0000 0007 0000 0000 0000     ................

200000f0 <RADIO_DMA_Handler>:
}
200000f0:	30200073          	mret

200000f4 <poweron_unused_gpio_mask_parse_and_set>:
200000f4:	1171                	addi	sp,sp,-4
200000f6:	c022                	sw	s0,0(sp)
200000f8:	40010337          	lui	t1,0x40010
200000fc:	03032703          	lw	a4,48(t1) # 40010030 <__StackTop+0x2000c030>
20000100:	fff54793          	not	a5,a0
20000104:	8ff9                	and	a5,a5,a4
20000106:	02f32823          	sw	a5,48(t1)
2000010a:	20030313          	addi	t1,t1,512
2000010e:	4291                	li	t0,4
20000110:	40010437          	lui	s0,0x40010
20000114:	21840413          	addi	s0,s0,536 # 40010218 <__StackTop+0x2000c218>
20000118:	a025                	j	20000140 <poweron_unused_gpio_mask_parse_and_set+0x4c>
2000011a:	8105                	srli	a0,a0,0x1
2000011c:	0722                	slli	a4,a4,0x8
2000011e:	06a2                	slli	a3,a3,0x8
20000120:	0785                	addi	a5,a5,1
20000122:	00578a63          	beq	a5,t0,20000136 <poweron_unused_gpio_mask_parse_and_set+0x42>
20000126:	00157593          	andi	a1,a0,1
2000012a:	d9e5                	beqz	a1,2000011a <poweron_unused_gpio_mask_parse_and_set+0x26>
2000012c:	fff74593          	not	a1,a4
20000130:	8e6d                	and	a2,a2,a1
20000132:	8e55                	or	a2,a2,a3
20000134:	b7dd                	j	2000011a <poweron_unused_gpio_mask_parse_and_set+0x26>
20000136:	00c3a023          	sw	a2,0(t2)
2000013a:	0311                	addi	t1,t1,4
2000013c:	00830b63          	beq	t1,s0,20000152 <poweron_unused_gpio_mask_parse_and_set+0x5e>
20000140:	839a                	mv	t2,t1
20000142:	00032603          	lw	a2,0(t1)
20000146:	0a000693          	li	a3,160
2000014a:	0ff00713          	li	a4,255
2000014e:	4781                	li	a5,0
20000150:	bfd9                	j	20000126 <poweron_unused_gpio_mask_parse_and_set+0x32>
20000152:	4402                	lw	s0,0(sp)
20000154:	0111                	addi	sp,sp,4
20000156:	8082                	ret

20000158 <delay_us>:
20000158:	1171                	addi	sp,sp,-4
2000015a:	420007b7          	lui	a5,0x42000
2000015e:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
20000162:	c03e                	sw	a5,0(sp)
20000164:	420006b7          	lui	a3,0x42000
20000168:	1046a783          	lw	a5,260(a3) # 42000104 <__StackTop+0x21ffc104>
2000016c:	4702                	lw	a4,0(sp)
2000016e:	8f99                	sub	a5,a5,a4
20000170:	fea7ece3          	bltu	a5,a0,20000168 <delay_us+0x10>
20000174:	0111                	addi	sp,sp,4
20000176:	8082                	ret

20000178 <delay_ms>:
20000178:	1171                	addi	sp,sp,-4
2000017a:	c006                	sw	ra,0(sp)
2000017c:	3e800793          	li	a5,1000
20000180:	02f50533          	mul	a0,a0,a5
20000184:	3fd1                	jal	20000158 <delay_us>
20000186:	4082                	lw	ra,0(sp)
20000188:	0111                	addi	sp,sp,4
2000018a:	8082                	ret
