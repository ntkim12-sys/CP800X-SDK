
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
10000048:	706000ef          	jal	1000074e <sys_entry>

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
100000b8:	2609                	jal	100003ba <log_dbg_init>
	
	log_printf("SDK_VERSION:%x \n",SDK_VERSION);
100000ba:	65c1                	lui	a1,0x10
100000bc:	10001537          	lui	a0,0x10001
100000c0:	10158593          	addi	a1,a1,257 # 10101 <__RAM_SIZE+0xc101>
100000c4:	c6c50513          	addi	a0,a0,-916 # 10000c6c <otp_apply_cfg+0x88>
100000c8:	2e11                	jal	100003dc <log_printf>
	log_printf("SDK_DATE:%x \n",SDK_DATE);
100000ca:	202605b7          	lui	a1,0x20260
100000ce:	10001537          	lui	a0,0x10001
100000d2:	61758593          	addi	a1,a1,1559 # 20260617 <__StackTop+0x25c617>
100000d6:	c8050513          	addi	a0,a0,-896 # 10000c80 <otp_apply_cfg+0x9c>
100000da:	2609                	jal	100003dc <log_printf>
#endif
	
	//app
	app_main();
100000dc:	2029                	jal	100000e6 <app_main>

    return 0;
100000de:	4082                	lw	ra,0(sp)
100000e0:	4501                	li	a0,0
100000e2:	0111                	addi	sp,sp,4
100000e4:	8082                	ret

100000e6 <app_main>:
	log_printf("lvd int:%x \n ",lvd_int_status);
    lvd_int_clear();
}

int app_main(void)
{
100000e6:	1131                	addi	sp,sp,-20
    WDT_DIS();
100000e8:	400007b7          	lui	a5,0x40000
{
100000ec:	c806                	sw	ra,16(sp)
	log_printf(" lvd test \n");
100000ee:	10001537          	lui	a0,0x10001
    WDT_DIS();
100000f2:	1007a223          	sw	zero,260(a5) # 40000104 <__StackTop+0x1fffc104>
	log_printf(" lvd test \n");
100000f6:	ca050513          	addi	a0,a0,-864 # 10000ca0 <otp_apply_cfg+0xbc>
100000fa:	24cd                	jal	100003dc <log_printf>
	
    LVD_InitTypeDef lvd_cfg;
	lvd_cfg.LVD_Threshold = LVD_THRESHOLD_M_2P30V;
100000fc:	47dd                	li	a5,23
100000fe:	c03e                	sw	a5,0(sp)
	lvd_cfg.LVD_IT = LVD_INT_FALLING;
	lvd_init(&lvd_cfg);
10000100:	850a                	mv	a0,sp
	lvd_cfg.LVD_IT = LVD_INT_FALLING;
10000102:	47a1                	li	a5,8
10000104:	c43e                	sw	a5,8(sp)
	lvd_init(&lvd_cfg);
10000106:	2311                	jal	1000060a <lvd_init>
	
	while(1)
10000108:	a001                	j	10000108 <app_main+0x22>

1000010a <UART1_Handler>:
}

ATTRIBUTE_ISR void UART1_Handler(void)
{

}
1000010a:	30200073          	mret

1000010e <WDT_Handler>:
ATTRIBUTE_ISR void GPADC_Handler(void)
{

}

ATTRIBUTE_ISR void WDT_Handler(void)
1000010e:	30200073          	mret

10000112 <TIMER0_Handler>:
//ATTRIBUTE_ISR void GPIO_Handler(void)
//{
	
//}

ATTRIBUTE_ISR void TIMER0_Handler(void)
10000112:	30200073          	mret

10000116 <TIMER1_Handler>:
{

}

ATTRIBUTE_ISR void TIMER1_Handler(void)
10000116:	30200073          	mret

1000011a <TIMER2_Handler>:
{

}

ATTRIBUTE_ISR void TIMER2_Handler(void)
1000011a:	30200073          	mret

1000011e <TIMER3_Handler>:
{

}

ATTRIBUTE_ISR void TIMER3_Handler(void)
1000011e:	30200073          	mret

10000122 <TIMER4_Handler>:
{

}

ATTRIBUTE_ISR void TIMER4_Handler(void)
10000122:	30200073          	mret

10000126 <TIMER6_Handler>:
// ATTRIBUTE_ISR void TIMER5_Handler(void)
// {

// }

ATTRIBUTE_ISR void TIMER6_Handler(void)
10000126:	30200073          	mret

1000012a <TIMER7_Handler>:
{

}

ATTRIBUTE_ISR void TIMER7_Handler(void)
1000012a:	30200073          	mret

1000012e <print_string_to_buf>:

#if(LOG_ENABLE)

static void print_string_to_buf(uint8_t* uartSndBuf, uint8_t* uartSndBufUseLen, uint8_t* buf, int len)
{
	for(uint8_t i = 0; i < len; i ++)
1000012e:	4781                	li	a5,0
	{
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
10000130:	0c700313          	li	t1,199
	for(uint8_t i = 0; i < len; i ++)
10000134:	00d7c363          	blt	a5,a3,1000013a <print_string_to_buf+0xc>
		}
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];

		*uartSndBufUseLen = *uartSndBufUseLen+1;
	}
}
10000138:	8082                	ret
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
1000013a:	0005c703          	lbu	a4,0(a1)
1000013e:	fee36de3          	bltu	t1,a4,10000138 <print_string_to_buf+0xa>
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
10000142:	00f602b3          	add	t0,a2,a5
10000146:	0002c283          	lbu	t0,0(t0)
1000014a:	972a                	add	a4,a4,a0
	for(uint8_t i = 0; i < len; i ++)
1000014c:	0785                	addi	a5,a5,1
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
1000014e:	00570023          	sb	t0,0(a4)
		*uartSndBufUseLen = *uartSndBufUseLen+1;
10000152:	0005c703          	lbu	a4,0(a1)
	for(uint8_t i = 0; i < len; i ++)
10000156:	0ff7f793          	zext.b	a5,a5
		*uartSndBufUseLen = *uartSndBufUseLen+1;
1000015a:	0705                	addi	a4,a4,1
1000015c:	00e58023          	sb	a4,0(a1)
	for(uint8_t i = 0; i < len; i ++)
10000160:	bfd1                	j	10000134 <print_string_to_buf+0x6>

10000162 <dbg_print_string_raw>:

void dbg_print_string_raw(const char *format, va_list vaArgP)
{
10000162:	f0810113          	addi	sp,sp,-248
10000166:	d7a6                	sw	s1,236(sp)
10000168:	db86                	sw	ra,244(sp)
1000016a:	d9a2                	sw	s0,240(sp)
1000016c:	c02a                	sw	a0,0(sp)
1000016e:	84ae                	mv	s1,a1
    char *pcStr, pcBuf[16], cFill;
    char HexFormat = 0;
    static const char* const g_pcHex1 = "0123456789abcdef";
    static const char* const g_pcHex2 = "0123456789ABCDEF";
    uint8_t uart_tx_buff[DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE];
    uint8_t uart_tx_local_ptr = 0;
10000170:	000107a3          	sb	zero,15(sp)
    char HexFormat = 0;
10000174:	c402                	sw	zero,8(sp)

    while(*format)
10000176:	4782                	lw	a5,0(sp)
10000178:	0007c703          	lbu	a4,0(a5)
1000017c:	e721                	bnez	a4,100001c4 <dbg_print_string_raw+0x62>
                }
            }//switch
        }//if
    }//while
    // Send packet
    uart_send(LOG_UART, uart_tx_buff, uart_tx_local_ptr);
1000017e:	00f14603          	lbu	a2,15(sp)
10000182:	104c                	addi	a1,sp,36
10000184:	41001537          	lui	a0,0x41001
10000188:	2eed                	jal	10000582 <uart_send>
}
1000018a:	50de                	lw	ra,244(sp)
1000018c:	544e                	lw	s0,240(sp)
1000018e:	54be                	lw	s1,236(sp)
10000190:	0f810113          	addi	sp,sp,248
10000194:	8082                	ret
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
10000196:	0685                	addi	a3,a3,1
10000198:	4782                	lw	a5,0(sp)
1000019a:	00d78433          	add	s0,a5,a3
1000019e:	00044703          	lbu	a4,0(s0)
100001a2:	1cc70663          	beq	a4,a2,1000036e <dbg_print_string_raw+0x20c>
100001a6:	fb65                	bnez	a4,10000196 <dbg_print_string_raw+0x34>
        if(ulIdx>0)
100001a8:	ce81                	beqz	a3,100001c0 <dbg_print_string_raw+0x5e>
            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format, ulIdx);
100001aa:	4602                	lw	a2,0(sp)
100001ac:	00f10593          	addi	a1,sp,15
100001b0:	1048                	addi	a0,sp,36
100001b2:	c23a                	sw	a4,4(sp)
100001b4:	3fad                	jal	1000012e <print_string_to_buf>
        if(*format == '%')
100001b6:	4712                	lw	a4,4(sp)
100001b8:	02500693          	li	a3,37
100001bc:	1ad70b63          	beq	a4,a3,10000372 <dbg_print_string_raw+0x210>
        format += ulIdx;
100001c0:	c022                	sw	s0,0(sp)
100001c2:	bf55                	j	10000176 <dbg_print_string_raw+0x14>
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
100001c4:	4681                	li	a3,0
100001c6:	02500613          	li	a2,37
100001ca:	b7f9                	j	10000198 <dbg_print_string_raw+0x36>
           switch(*format++)
100001cc:	f9d70713          	addi	a4,a4,-99
100001d0:	0ff77713          	zext.b	a4,a4
100001d4:	465d                	li	a2,23
100001d6:	1ce66c63          	bltu	a2,a4,100003ae <dbg_print_string_raw+0x24c>
100001da:	10001637          	lui	a2,0x10001
100001de:	070a                	slli	a4,a4,0x2
100001e0:	cdc60613          	addi	a2,a2,-804 # 10000cdc <otp_apply_cfg+0xf8>
100001e4:	9732                	add	a4,a4,a2
100001e6:	4318                	lw	a4,0(a4)
100001e8:	8702                	jr	a4
100001ea:	05800693          	li	a3,88
100001ee:	1cd71063          	bne	a4,a3,100003ae <dbg_print_string_raw+0x24c>
                    ulValue = va_arg(vaArgP, unsigned long);
100001f2:	00448793          	addi	a5,s1,4
100001f6:	c23e                	sw	a5,4(sp)
100001f8:	409c                	lw	a5,0(s1)
                     HexFormat='x';
100001fa:	c43a                	sw	a4,8(sp)
                    ulNeg = 0;
100001fc:	4581                	li	a1,0
                    ulBase = 16;
100001fe:	4741                	li	a4,16
                    ulValue = va_arg(vaArgP, unsigned long);
10000200:	c83e                	sw	a5,16(sp)
                    for(ulIdx = 1;
10000202:	4505                	li	a0,1
                        (((ulIdx * ulBase) <= ulValue) &&
10000204:	02e536b3          	mulhu	a3,a0,a4
10000208:	02e50633          	mul	a2,a0,a4
1000020c:	00d036b3          	snez	a3,a3
10000210:	00c7e463          	bltu	a5,a2,10000218 <dbg_print_string_raw+0xb6>
10000214:	12068063          	beqz	a3,10000334 <dbg_print_string_raw+0x1d2>
                    if(ulNeg)
10000218:	4681                	li	a3,0
1000021a:	cd81                	beqz	a1,10000232 <dbg_print_string_raw+0xd0>
                    if(ulNeg && (cFill == '0'))
1000021c:	03000613          	li	a2,48
                        ulCount--;
10000220:	147d                	addi	s0,s0,-1
                    if(ulNeg && (cFill == '0'))
10000222:	00c39863          	bne	t2,a2,10000232 <dbg_print_string_raw+0xd0>
                        pcBuf[ulPos++] = '-';
10000226:	02d00693          	li	a3,45
1000022a:	00d10a23          	sb	a3,20(sp)
1000022e:	86ae                	mv	a3,a1
                        ulNeg = 0;
10000230:	4581                	li	a1,0
                    if((ulCount > 1) && (ulCount < 16))
10000232:	ffe40313          	addi	t1,s0,-2
10000236:	42b5                	li	t0,13
10000238:	0850                	addi	a2,sp,20
1000023a:	0062ef63          	bltu	t0,t1,10000258 <dbg_print_string_raw+0xf6>
                        for(ulCount--; ulCount; ulCount--)
1000023e:	fff40313          	addi	t1,s0,-1
10000242:	00d602b3          	add	t0,a2,a3
                            pcBuf[ulPos++] = cFill;
10000246:	00728023          	sb	t2,0(t0)
                        for(ulCount--; ulCount; ulCount--)
1000024a:	137d                	addi	t1,t1,-1
1000024c:	0285                	addi	t0,t0,1
1000024e:	fe031ce3          	bnez	t1,10000246 <dbg_print_string_raw+0xe4>
10000252:	9436                	add	s0,s0,a3
10000254:	fff40693          	addi	a3,s0,-1
                    if(ulNeg)
10000258:	c991                	beqz	a1,1000026c <dbg_print_string_raw+0x10a>
                        pcBuf[ulPos++] = '-';
1000025a:	0e068593          	addi	a1,a3,224
1000025e:	0060                	addi	s0,sp,12
10000260:	95a2                	add	a1,a1,s0
10000262:	02d00313          	li	t1,45
10000266:	f2658423          	sb	t1,-216(a1)
1000026a:	0685                	addi	a3,a3,1
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
1000026c:	100015b7          	lui	a1,0x10001
10000270:	cc058393          	addi	t2,a1,-832 # 10000cc0 <otp_apply_cfg+0xdc>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
10000274:	100015b7          	lui	a1,0x10001
10000278:	07800413          	li	s0,120
1000027c:	cac58593          	addi	a1,a1,-852 # 10000cac <otp_apply_cfg+0xc8>
                    for(; ulIdx; ulIdx /= ulBase)
10000280:	ed4d                	bnez	a0,1000033a <dbg_print_string_raw+0x1d8>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcBuf, ulPos);
10000282:	00f10593          	addi	a1,sp,15
10000286:	1048                	addi	a0,sp,36
10000288:	355d                	jal	1000012e <print_string_to_buf>
                    break;
1000028a:	4492                	lw	s1,4(sp)
1000028c:	b5ed                	j	10000176 <dbg_print_string_raw+0x14>
                    if((format[-1] == '0') && (ulCount == 0))
1000028e:	03000613          	li	a2,48
10000292:	00c71463          	bne	a4,a2,1000029a <dbg_print_string_raw+0x138>
10000296:	e011                	bnez	s0,1000029a <dbg_print_string_raw+0x138>
                        cFill = '0';
10000298:	83ba                	mv	t2,a4
                    ulCount *= 10;
1000029a:	4629                	li	a2,10
1000029c:	02c40633          	mul	a2,s0,a2
100002a0:	fd060613          	addi	a2,a2,-48
                    ulCount += format[-1] - '0';
100002a4:	00c70433          	add	s0,a4,a2
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
100002a8:	4602                	lw	a2,0(sp)
100002aa:	a8e9                	j	10000384 <dbg_print_string_raw+0x222>
                    ulValue = va_arg(vaArgP, unsigned long);
100002ac:	409c                	lw	a5,0(s1)
100002ae:	00448413          	addi	s0,s1,4
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)&ulValue, 1);
100002b2:	4685                	li	a3,1
100002b4:	0810                	addi	a2,sp,16
100002b6:	00f10593          	addi	a1,sp,15
100002ba:	1048                	addi	a0,sp,36
                    ulValue = va_arg(vaArgP, unsigned long);
100002bc:	c83e                	sw	a5,16(sp)
100002be:	84a2                	mv	s1,s0
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)&ulValue, 1);
100002c0:	35bd                	jal	1000012e <print_string_to_buf>
                    break;
100002c2:	bd55                	j	10000176 <dbg_print_string_raw+0x14>
                    ulValue = va_arg(vaArgP, unsigned long);
100002c4:	00448793          	addi	a5,s1,4
100002c8:	c23e                	sw	a5,4(sp)
100002ca:	409c                	lw	a5,0(s1)
                    if((long)ulValue < 0)
100002cc:	0407db63          	bgez	a5,10000322 <dbg_print_string_raw+0x1c0>
                        ulValue = -(long)ulValue;
100002d0:	40f007b3          	neg	a5,a5
                        ulNeg = 1;
100002d4:	4585                	li	a1,1
                    ulBase = 10;
100002d6:	4729                	li	a4,10
100002d8:	b725                	j	10000200 <dbg_print_string_raw+0x9e>
                    pcStr = va_arg(vaArgP, char *);
100002da:	4090                	lw	a2,0(s1)
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
100002dc:	4681                	li	a3,0
100002de:	00d60733          	add	a4,a2,a3
100002e2:	00074703          	lbu	a4,0(a4)
100002e6:	eb19                	bnez	a4,100002fc <dbg_print_string_raw+0x19a>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcStr, ulIdx);
100002e8:	00f10593          	addi	a1,sp,15
100002ec:	1048                	addi	a0,sp,36
100002ee:	c236                	sw	a3,4(sp)
100002f0:	3d3d                	jal	1000012e <print_string_to_buf>
                    if(ulCount > ulIdx)
100002f2:	4692                	lw	a3,4(sp)
100002f4:	0086e663          	bltu	a3,s0,10000300 <dbg_print_string_raw+0x19e>
                    pcStr = va_arg(vaArgP, char *);
100002f8:	0491                	addi	s1,s1,4
100002fa:	bdb5                	j	10000176 <dbg_print_string_raw+0x14>
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
100002fc:	0685                	addi	a3,a3,1
100002fe:	b7c5                	j	100002de <dbg_print_string_raw+0x17c>
                        ulCount -= ulIdx;
10000300:	8c15                	sub	s0,s0,a3
                            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)" ", 1);
10000302:	10001637          	lui	a2,0x10001
10000306:	4685                	li	a3,1
10000308:	c9c60613          	addi	a2,a2,-868 # 10000c9c <otp_apply_cfg+0xb8>
1000030c:	00f10593          	addi	a1,sp,15
10000310:	1048                	addi	a0,sp,36
10000312:	147d                	addi	s0,s0,-1
10000314:	3d29                	jal	1000012e <print_string_to_buf>
                        while(ulCount--)
10000316:	f475                	bnez	s0,10000302 <dbg_print_string_raw+0x1a0>
10000318:	b7c5                	j	100002f8 <dbg_print_string_raw+0x196>
                    ulValue = va_arg(vaArgP, unsigned long);
1000031a:	00448793          	addi	a5,s1,4
1000031e:	c23e                	sw	a5,4(sp)
10000320:	409c                	lw	a5,0(s1)
                        ulNeg = 0;
10000322:	4581                	li	a1,0
10000324:	bf4d                	j	100002d6 <dbg_print_string_raw+0x174>
                    ulValue = va_arg(vaArgP, unsigned long);
10000326:	00448793          	addi	a5,s1,4
1000032a:	c23e                	sw	a5,4(sp)
                     HexFormat='x';
1000032c:	07800713          	li	a4,120
                    ulValue = va_arg(vaArgP, unsigned long);
10000330:	409c                	lw	a5,0(s1)
                     HexFormat='x';
10000332:	b5e1                	j	100001fa <dbg_print_string_raw+0x98>
                        ulIdx *= ulBase, ulCount--)
10000334:	147d                	addi	s0,s0,-1
10000336:	8532                	mv	a0,a2
10000338:	b5f1                	j	10000204 <dbg_print_string_raw+0xa2>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
1000033a:	02a7d333          	divu	t1,a5,a0
1000033e:	44a2                	lw	s1,8(sp)
10000340:	02e37333          	remu	t1,t1,a4
10000344:	00849d63          	bne	s1,s0,1000035e <dbg_print_string_raw+0x1fc>
10000348:	932e                	add	t1,t1,a1
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
1000034a:	00034303          	lbu	t1,0(t1)
1000034e:	00d602b3          	add	t0,a2,a3
10000352:	0685                	addi	a3,a3,1
10000354:	00628023          	sb	t1,0(t0)
                    for(; ulIdx; ulIdx /= ulBase)
10000358:	02e55533          	divu	a0,a0,a4
1000035c:	b715                	j	10000280 <dbg_print_string_raw+0x11e>
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
1000035e:	931e                	add	t1,t1,t2
10000360:	b7ed                	j	1000034a <dbg_print_string_raw+0x1e8>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format - 1, 1);
10000362:	4685                	li	a3,1
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)"ERROR", 5);
10000364:	00f10593          	addi	a1,sp,15
10000368:	1048                	addi	a0,sp,36
1000036a:	33d1                	jal	1000012e <print_string_to_buf>
                    break;
1000036c:	b529                	j	10000176 <dbg_print_string_raw+0x14>
        if(ulIdx>0)
1000036e:	e2069ee3          	bnez	a3,100001aa <dbg_print_string_raw+0x48>
            format++;
10000372:	00140613          	addi	a2,s0,1
            cFill = ' ';
10000376:	02000393          	li	t2,32
            ulCount = 0;
1000037a:	4401                	li	s0,0
           switch(*format++)
1000037c:	07a00693          	li	a3,122
10000380:	06200593          	li	a1,98
10000384:	00064703          	lbu	a4,0(a2)
10000388:	00160793          	addi	a5,a2,1
1000038c:	c03e                	sw	a5,0(sp)
1000038e:	02e6e063          	bltu	a3,a4,100003ae <dbg_print_string_raw+0x24c>
10000392:	e2e5ede3          	bltu	a1,a4,100001cc <dbg_print_string_raw+0x6a>
10000396:	03900513          	li	a0,57
1000039a:	e4e568e3          	bltu	a0,a4,100001ea <dbg_print_string_raw+0x88>
1000039e:	02f00513          	li	a0,47
100003a2:	eee566e3          	bltu	a0,a4,1000028e <dbg_print_string_raw+0x12c>
100003a6:	02500693          	li	a3,37
100003aa:	fad70ce3          	beq	a4,a3,10000362 <dbg_print_string_raw+0x200>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)"ERROR", 5);
100003ae:	10001637          	lui	a2,0x10001
100003b2:	4695                	li	a3,5
100003b4:	cd460613          	addi	a2,a2,-812 # 10000cd4 <otp_apply_cfg+0xf0>
100003b8:	b775                	j	10000364 <dbg_print_string_raw+0x202>

100003ba <log_dbg_init>:

void log_dbg_init(void)
{
100003ba:	1171                	addi	sp,sp,-4
	gpio_set_func(LOG_UART_RX_PIN, LOG_UART_RX_FUNC|0x20);
100003bc:	02800593          	li	a1,40
100003c0:	4521                	li	a0,8
{
100003c2:	c006                	sw	ra,0(sp)
	gpio_set_func(LOG_UART_RX_PIN, LOG_UART_RX_FUNC|0x20);
100003c4:	280d                	jal	100003f6 <gpio_set_func>
    gpio_set_func(LOG_UART_TX_PIN, LOG_UART_TX_FUNC);
100003c6:	45a5                	li	a1,9
100003c8:	852e                	mv	a0,a1
100003ca:	2035                	jal	100003f6 <gpio_set_func>
	
    uart_init(LOG_UART, LOG_UART_BAUDRATE);
}
100003cc:	4082                	lw	ra,0(sp)
    uart_init(LOG_UART, LOG_UART_BAUDRATE);
100003ce:	65f1                	lui	a1,0x1c
100003d0:	20058593          	addi	a1,a1,512 # 1c200 <__RAM_SIZE+0x18200>
100003d4:	41001537          	lui	a0,0x41001
}
100003d8:	0111                	addi	sp,sp,4
    uart_init(LOG_UART, LOG_UART_BAUDRATE);
100003da:	a075                	j	10000486 <uart_init>

100003dc <log_printf>:

    return 0;
}

void log_printf(const char *format, ...)
{
100003dc:	1111                	addi	sp,sp,-28
100003de:	c42e                	sw	a1,8(sp)
	va_list ap;

	va_start(ap, format);
100003e0:	002c                	addi	a1,sp,8
{
100003e2:	c206                	sw	ra,4(sp)
100003e4:	c632                	sw	a2,12(sp)
100003e6:	c836                	sw	a3,16(sp)
100003e8:	ca3a                	sw	a4,20(sp)
100003ea:	cc3e                	sw	a5,24(sp)
	va_start(ap, format);
100003ec:	c02e                	sw	a1,0(sp)

    dbg_print_string_raw(format, ap);
100003ee:	3b95                	jal	10000162 <dbg_print_string_raw>

    va_end(ap);
}
100003f0:	4092                	lw	ra,4(sp)
100003f2:	0171                	addi	sp,sp,28
100003f4:	8082                	ret

100003f6 <gpio_set_func>:
 * @note This function directly writes to the GPIO configuration register.
 *       Bit[7:5]: Mode selection, Bit[4:0]: Function selection
 */
void gpio_set_func(ENUM_GPIO_PIN pin, uint8_t func_code)
{
    if(!VALID_PIN(pin)) return;
100003f6:	47dd                	li	a5,23
100003f8:	00a7e963          	bltu	a5,a0,1000040a <gpio_set_func+0x14>

    /* Direct register access with boundary check */
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
100003fc:	400107b7          	lui	a5,0x40010
10000400:	20078793          	addi	a5,a5,512 # 40010200 <__StackTop+0x2000c200>
10000404:	953e                	add	a0,a0,a5
10000406:	00b50023          	sb	a1,0(a0) # 41001000 <__StackTop+0x20ffd000>
}
1000040a:	8082                	ret

1000040c <get_uart_clk>:
 * 
 * @note Checks SYS_CLKSEL register configuration
 */
uint32_t get_uart_clk(void)
{
    if( SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL == 2)
1000040c:	400007b7          	lui	a5,0x40000
10000410:	53dc                	lw	a5,36(a5)
10000412:	4709                	li	a4,2
10000414:	83a9                	srli	a5,a5,0xa
10000416:	8b8d                	andi	a5,a5,3
10000418:	00e79763          	bne	a5,a4,10000426 <get_uart_clk+0x1a>
    {
        return 48000000;
1000041c:	02dc7537          	lui	a0,0x2dc7
10000420:	c0050513          	addi	a0,a0,-1024 # 2dc6c00 <__ROM_SIZE+0x2d86c00>
10000424:	8082                	ret
    }
    else
    {
        return 24000000;
10000426:	016e3537          	lui	a0,0x16e3
1000042a:	60050513          	addi	a0,a0,1536 # 16e3600 <__ROM_SIZE+0x16a3600>
    }
}
1000042e:	8082                	ret

10000430 <uart_set_baudrate>:
 * 2. Set Divisor Latch Access Bit (DLAB)
 * 3. Program DLL/DLH/DLF registers
 * 4. Clear DLAB
 */
void uart_set_baudrate(UART_Sel_e uartx, UART_BAUDRATE_E baudrate)
{
10000430:	1141                	addi	sp,sp,-16
10000432:	c606                	sw	ra,12(sp)
10000434:	c422                	sw	s0,8(sp)
10000436:	c226                	sw	s1,4(sp)
10000438:	c02a                	sw	a0,0(sp)
1000043a:	84ae                	mv	s1,a1
	UART_Type *UARTx = (UART_Type*)uartx;

    int divisor = ((get_uart_clk() / baudrate) >> 4);
1000043c:	3fc1                	jal	1000040c <get_uart_clk>
1000043e:	02955433          	divu	s0,a0,s1
	
	int fract = (get_uart_clk() / baudrate)&0xF;
10000442:	37e9                	jal	1000040c <get_uart_clk>
	
    //Set Divisor Latch Access Bit (DLAB)
    UARTx->LCR_b.DLAB = 1;
10000444:	4782                	lw	a5,0(sp)
    UARTx->DLH = (divisor >> 8) & 0xff;
    UARTx->DLF = fract;
    
    //Clear DLAB
    UARTx->LCR_b.DLAB = 0;
}
10000446:	40b2                	lw	ra,12(sp)
    UARTx->LCR_b.DLAB = 1;
10000448:	00c7c703          	lbu	a4,12(a5) # 4000000c <__StackTop+0x1fffc00c>
1000044c:	f8076713          	ori	a4,a4,-128
10000450:	00e78623          	sb	a4,12(a5)
	int fract = (get_uart_clk() / baudrate)&0xF;
10000454:	02955533          	divu	a0,a0,s1
    int divisor = ((get_uart_clk() / baudrate) >> 4);
10000458:	8011                	srli	s0,s0,0x4
    UARTx->DLL = divisor & 0xff;
1000045a:	0ff47713          	zext.b	a4,s0
    UARTx->DLH = (divisor >> 8) & 0xff;
1000045e:	8421                	srai	s0,s0,0x8
    UARTx->DLL = divisor & 0xff;
10000460:	00e78023          	sb	a4,0(a5)
    UARTx->DLH = (divisor >> 8) & 0xff;
10000464:	0ff47413          	zext.b	s0,s0
10000468:	00878223          	sb	s0,4(a5)
}
1000046c:	4422                	lw	s0,8(sp)
1000046e:	4492                	lw	s1,4(sp)
    UARTx->DLF = fract;
10000470:	893d                	andi	a0,a0,15
10000472:	0ca78023          	sb	a0,192(a5)
    UARTx->LCR_b.DLAB = 0;
10000476:	00c7c703          	lbu	a4,12(a5)
1000047a:	07f77713          	andi	a4,a4,127
1000047e:	00e78623          	sb	a4,12(a5)
}
10000482:	0141                	addi	sp,sp,16
10000484:	8082                	ret

10000486 <uart_init>:
 * - 8 data bits, 1 stop bit, no parity
 * - FIFO enabled with selected trigger level
 * - Receiver interrupt enabled
 */
void uart_init(UART_Sel_e uartx, UART_BAUDRATE_E baudrate)
{
10000486:	1151                	addi	sp,sp,-12
10000488:	c222                	sw	s0,4(sp)
	UART_Type *UARTx = (UART_Type*)uartx;
    
    //Clock select: 24MHz
    SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = 1;
1000048a:	40000737          	lui	a4,0x40000
{
1000048e:	c406                	sw	ra,8(sp)
    SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = 1;
10000490:	535c                	lw	a5,36(a4)
10000492:	76fd                	lui	a3,0xfffff
10000494:	3ff68693          	addi	a3,a3,1023 # fffff3ff <__StackTop+0xdfffb3ff>
10000498:	8ff5                	and	a5,a5,a3
1000049a:	4007e793          	ori	a5,a5,1024
1000049e:	d35c                	sw	a5,36(a4)

    //make uart device in idle state before starting to config
	uint8_t uart_id =(uartx == UART0)?0:1;    //modify, 20250502
100004a0:	befff7b7          	lui	a5,0xbefff
100004a4:	97aa                	add	a5,a5,a0
100004a6:	00f037b3          	snez	a5,a5
	RESET_UART(uart_id);
100004aa:	07a9                	addi	a5,a5,10 # befff00a <__StackTop+0x9effb00a>
100004ac:	4685                	li	a3,1
100004ae:	00f697b3          	sll	a5,a3,a5
100004b2:	c71c                	sw	a5,8(a4)
{
100004b4:	842a                	mv	s0,a0
	RESET_UART(uart_id);
100004b6:	c002                	sw	zero,0(sp)
100004b8:	4725                	li	a4,9
100004ba:	4782                	lw	a5,0(sp)
100004bc:	0af75f63          	bge	a4,a5,1000057a <uart_init+0xf4>
100004c0:	400007b7          	lui	a5,0x40000
100004c4:	0007a423          	sw	zero,8(a5) # 40000008 <__StackTop+0x1fffc008>
    
    //Baudrate config
    uart_set_baudrate(uartx, baudrate);
100004c8:	8522                	mv	a0,s0
100004ca:	379d                	jal	10000430 <uart_set_baudrate>

    //SetParity: NONE
    UARTx->LCR &= (~LCR_PARITY_ENABLE);
100004cc:	00c44783          	lbu	a5,12(s0)
  \param [in]      IRQn  Interrupt number.
  \param [in]  priority  Priority to set.
 */
__STATIC_INLINE void csi_vic_set_prio(int32_t IRQn, uint32_t priority)
{
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
100004d0:	e08006b7          	lui	a3,0xe0800
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
100004d4:	4621                	li	a2,8
100004d6:	0f77f793          	andi	a5,a5,247
100004da:	00f40623          	sb	a5,12(s0)

    //SetWordSize: LCR_WORD_SIZE_8
    UARTx->LCR |= LCR_WORD_SIZE_8;
100004de:	00c44783          	lbu	a5,12(s0)
    UARTx->FCR_b.RT = 1;
    
    uint32_t irq_n  = (uartx == UART0)?UART0_IRQn:UART1_IRQn;
    NVIC_SetPriority(irq_n, IRQ_HIGH_PRIORITY);
    NVIC_EnableIRQ(irq_n);
}
100004e2:	40a2                	lw	ra,8(sp)
    UARTx->LCR |= LCR_WORD_SIZE_8;
100004e4:	0037e793          	ori	a5,a5,3
100004e8:	00f40623          	sb	a5,12(s0)
    UARTx->LCR &= LCR_STOP_BIT1;
100004ec:	00c44783          	lbu	a5,12(s0)
100004f0:	0fb7f793          	andi	a5,a5,251
100004f4:	00f40623          	sb	a5,12(s0)
    UARTx->IER_b.ERBFI = 0;
100004f8:	00444783          	lbu	a5,4(s0)
100004fc:	9bf9                	andi	a5,a5,-2
100004fe:	00f40223          	sb	a5,4(s0)
    UARTx->IER_b.ETBEI = 0;
10000502:	00444783          	lbu	a5,4(s0)
10000506:	9bf5                	andi	a5,a5,-3
10000508:	00f40223          	sb	a5,4(s0)
    UARTx->FCR_b.FIFOE = 0x1;
1000050c:	00844783          	lbu	a5,8(s0)
10000510:	0017e793          	ori	a5,a5,1
10000514:	00f40423          	sb	a5,8(s0)
    UARTx->FCR_b.RT = 1;
10000518:	00844783          	lbu	a5,8(s0)
1000051c:	03f7f793          	andi	a5,a5,63
10000520:	0407e793          	ori	a5,a5,64
10000524:	00f40423          	sb	a5,8(s0)
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
10000528:	42d8                	lw	a4,4(a3)
    uint32_t irq_n  = (uartx == UART0)?UART0_IRQn:UART1_IRQn;
1000052a:	410017b7          	lui	a5,0x41001
1000052e:	40f407b3          	sub	a5,s0,a5
10000532:	00f037b3          	snez	a5,a5
10000536:	07e1                	addi	a5,a5,24 # 41001018 <__StackTop+0x20ffd018>
10000538:	8355                	srli	a4,a4,0x15
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
1000053a:	8b3d                	andi	a4,a4,15
1000053c:	078a                	slli	a5,a5,0x2
1000053e:	8e19                	sub	a2,a2,a4

    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10000540:	97b6                	add	a5,a5,a3
10000542:	6705                	lui	a4,0x1
10000544:	97ba                	add	a5,a5,a4
10000546:	0037c703          	lbu	a4,3(a5)
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
1000054a:	0ff00693          	li	a3,255
1000054e:	00c696b3          	sll	a3,a3,a2
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10000552:	fff6c693          	not	a3,a3
10000556:	8f75                	and	a4,a4,a3
10000558:	468d                	li	a3,3
1000055a:	00c696b3          	sll	a3,a3,a2
1000055e:	8f55                	or	a4,a4,a3
10000560:	0ff77713          	zext.b	a4,a4
10000564:	00e781a3          	sb	a4,3(a5)
    CLIC->CLICINT[IRQn].IE |= CLIC_INTIE_IE_Msk;
10000568:	0017c703          	lbu	a4,1(a5)
}
1000056c:	4412                	lw	s0,4(sp)
1000056e:	00176713          	ori	a4,a4,1
10000572:	00e780a3          	sb	a4,1(a5)
10000576:	0131                	addi	sp,sp,12
10000578:	8082                	ret
	RESET_UART(uart_id);
1000057a:	4782                	lw	a5,0(sp)
1000057c:	0785                	addi	a5,a5,1
1000057e:	c03e                	sw	a5,0(sp)
10000580:	bf2d                	j	100004ba <uart_init+0x34>

10000582 <uart_send>:
{
	UART_Type *UARTx = (UART_Type*)uartx;
    uint8_t  *ptmp = pdata;
    uint32_t pos = 0;

    while (pos < len)
10000582:	962e                	add	a2,a2,a1
10000584:	00c59363          	bne	a1,a2,1000058a <uart_send+0x8>
    {
        while (!(UARTx->LSR& LSR_TRANS_EMPTY));

        UARTx->THR = ptmp[pos++];
    }
}
10000588:	8082                	ret
        while (!(UARTx->LSR& LSR_TRANS_EMPTY));
1000058a:	01455783          	lhu	a5,20(a0)
1000058e:	0207f793          	andi	a5,a5,32
10000592:	dfe5                	beqz	a5,1000058a <uart_send+0x8>
        UARTx->THR = ptmp[pos++];
10000594:	0005c783          	lbu	a5,0(a1)
10000598:	0585                	addi	a1,a1,1
1000059a:	00f51023          	sh	a5,0(a0)
1000059e:	b7dd                	j	10000584 <uart_send+0x2>

100005a0 <lvd_enable>:
 * @brief Enable Low Voltage Detection (LVD) function
 *        Enable both analog and digital parts of the LVD module
 */
void lvd_enable(void)
{
    SYS_CTRL->LVD_CTRL_ANA_b.DA_LVD_EN = 1;  // Enable analog part of LVD
100005a0:	400007b7          	lui	a5,0x40000
100005a4:	0c47d703          	lhu	a4,196(a5) # 400000c4 <__StackTop+0x1fffc0c4>
100005a8:	10076713          	ori	a4,a4,256
100005ac:	0ce79223          	sh	a4,196(a5)
    SYS_CTRL->LVD_CTRL_DIG_b.LVD_EN =1;      // Enable digital part of LVD
100005b0:	0c07a703          	lw	a4,192(a5)
100005b4:	00176713          	ori	a4,a4,1
100005b8:	0ce7a023          	sw	a4,192(a5)
}
100005bc:	8082                	ret

100005be <lvd_set_int_type>:
 * @brief Set LVD interrupt type
 * @param lvd_int_type LVD interrupt type configuration, refer to @ref LVD_INT_TYPE_ENUM enumeration
 */
void lvd_set_int_type(LVD_INT_TYPE_ENUM lvd_int_type)
{
    uint32_t lvd_int_type_val = SYS_CTRL->LVD_CTRL_DIG;
100005be:	400007b7          	lui	a5,0x40000
100005c2:	0c07a683          	lw	a3,192(a5) # 400000c0 <__StackTop+0x1fffc0c0>
    lvd_int_type_val &= ~(0x0F << 16);  // Clear previous interrupt type configuration (bits 16-19)
100005c6:	fff10637          	lui	a2,0xfff10
100005ca:	167d                	addi	a2,a2,-1 # fff0ffff <__StackTop+0xdff0bfff>
    SYS_CTRL->LVD_CTRL_DIG = lvd_int_type_val | (lvd_int_type << 16);  // Set new interrupt type configuration
100005cc:	01051713          	slli	a4,a0,0x10
    lvd_int_type_val &= ~(0x0F << 16);  // Clear previous interrupt type configuration (bits 16-19)
100005d0:	8ef1                	and	a3,a3,a2
    SYS_CTRL->LVD_CTRL_DIG = lvd_int_type_val | (lvd_int_type << 16);  // Set new interrupt type configuration
100005d2:	8f55                	or	a4,a4,a3
100005d4:	0ce7a023          	sw	a4,192(a5)
    if(lvd_int_type&0xF)  // If interrupt type is non-zero, enable LVD interrupt
100005d8:	893d                	andi	a0,a0,15
100005da:	c519                	beqz	a0,100005e8 <lvd_set_int_type+0x2a>
        SYS_CTRL->LVD_CTRL_DIG_b.LVD_INT_EN = 1;
100005dc:	0c07a703          	lw	a4,192(a5)
100005e0:	00476713          	ori	a4,a4,4
100005e4:	0ce7a023          	sw	a4,192(a5)
}
100005e8:	8082                	ret

100005ea <lvd_int_clear>:
/**
 * @brief Clear LVD interrupt status flag
 */
void lvd_int_clear(void)
{
    SYS_CTRL->LVD_CTRL_DIG_b.LVD_STAT_CLR = 1;  // Write 1 to clear LVD interrupt status flag
100005ea:	40000737          	lui	a4,0x40000
100005ee:	0c072783          	lw	a5,192(a4) # 400000c0 <__StackTop+0x1fffc0c0>
100005f2:	0107e793          	ori	a5,a5,16
100005f6:	0cf72023          	sw	a5,192(a4)
}
100005fa:	8082                	ret

100005fc <lvd_get_interrupt_status>:
 * @brief Get LVD interrupt status
 * @return Returns current LVD interrupt status (bits 24-27)
 */
uint8_t lvd_get_interrupt_status(void)
{
    uint32_t lvd_int_type_status = SYS_CTRL->LVD_CTRL_DIG;
100005fc:	400007b7          	lui	a5,0x40000
10000600:	0c07a503          	lw	a0,192(a5) # 400000c0 <__StackTop+0x1fffc0c0>
    return (lvd_int_type_status>>24)&0xF;  // Extract and return interrupt status bits
10000604:	8161                	srli	a0,a0,0x18
}
10000606:	893d                	andi	a0,a0,15
10000608:	8082                	ret

1000060a <lvd_init>:
/**
 * @brief Initialize LVD module
 * @param lvd_init Pointer to LVD initialization configuration structure, containing threshold and interrupt type settings
 */
void lvd_init(LVD_InitTypeDef *lvd_init)
{
1000060a:	1171                	addi	sp,sp,-4
1000060c:	c006                	sw	ra,0(sp)
    SYS_CTRL->LVD_CTRL_ANA_b.RG_LVD_VTHC = (lvd_threshold&0x3f);  // Configure LVD threshold voltage (lower 6 bits)
1000060e:	400006b7          	lui	a3,0x40000
10000612:	4118                	lw	a4,0(a0)
10000614:	0c46d783          	lhu	a5,196(a3) # 400000c4 <__StackTop+0x1fffc0c4>
10000618:	03f77713          	andi	a4,a4,63
1000061c:	fc07f793          	andi	a5,a5,-64
10000620:	8fd9                	or	a5,a5,a4
10000622:	0cf69223          	sh	a5,196(a3)
    lvd_set_threshold(lvd_init->LVD_Threshold);  // Set LVD threshold voltage
    lvd_set_int_type(lvd_init->LVD_IT);          // Set LVD interrupt type
10000626:	4508                	lw	a0,8(a0)
10000628:	3f59                	jal	100005be <lvd_set_int_type>
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
1000062a:	e08007b7          	lui	a5,0xe0800
1000062e:	43dc                	lw	a5,4(a5)
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10000630:	e08016b7          	lui	a3,0xe0801
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000634:	4621                	li	a2,8
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
10000636:	83d5                	srli	a5,a5,0x15
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000638:	8bbd                	andi	a5,a5,15
1000063a:	8e1d                	sub	a2,a2,a5
1000063c:	0ff00713          	li	a4,255
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10000640:	09f6c783          	lbu	a5,159(a3) # e080109f <__StackTop+0xc07fd09f>
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000644:	00c71733          	sll	a4,a4,a2
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10000648:	fff74713          	not	a4,a4
1000064c:	8ff9                	and	a5,a5,a4
1000064e:	470d                	li	a4,3
10000650:	00c71733          	sll	a4,a4,a2
10000654:	8fd9                	or	a5,a5,a4
10000656:	0ff7f793          	zext.b	a5,a5
1000065a:	08f68fa3          	sb	a5,159(a3)
    CLIC->CLICINT[IRQn].IE |= CLIC_INTIE_IE_Msk;
1000065e:	09d6c783          	lbu	a5,157(a3)
10000662:	0017e793          	ori	a5,a5,1
10000666:	08f68ea3          	sb	a5,157(a3)
    NVIC_SetPriority(Interrupt23_IRQn, IRQ_HIGH_PRIORITY);  // Set LVD interrupt priority to high
    NVIC_EnableIRQ(Interrupt23_IRQn);            // Enable LVD interrupt
    lvd_enable();                                // Enable LVD module
}
1000066a:	4082                	lw	ra,0(sp)
1000066c:	0111                	addi	sp,sp,4
    lvd_enable();                                // Enable LVD module
1000066e:	bf0d                	j	100005a0 <lvd_enable>

10000670 <Default_Handler>:
10000670:	400007b7          	lui	a5,0x40000
10000674:	0f800713          	li	a4,248
10000678:	10e7a023          	sw	a4,256(a5) # 40000100 <__StackTop+0x1fffc100>
1000067c:	a001                	j	1000067c <Default_Handler+0xc>

1000067e <clic_init>:
1000067e:	e0800737          	lui	a4,0xe0800
10000682:	435c                	lw	a5,4(a4)
10000684:	83d1                	srli	a5,a5,0x14
10000686:	8bf9                	andi	a5,a5,30
10000688:	00f70023          	sb	a5,0(a4) # e0800000 <__StackTop+0xc07fc000>
1000068c:	4701                	li	a4,0
1000068e:	e0800537          	lui	a0,0xe0800
10000692:	6585                	lui	a1,0x1
10000694:	4685                	li	a3,1
10000696:	03000613          	li	a2,48
1000069a:	00271793          	slli	a5,a4,0x2
1000069e:	97aa                	add	a5,a5,a0
100006a0:	97ae                	add	a5,a5,a1
100006a2:	00d78023          	sb	a3,0(a5)
100006a6:	000780a3          	sb	zero,1(a5)
100006aa:	00d78123          	sb	a3,2(a5)
100006ae:	0705                	addi	a4,a4,1
100006b0:	fec715e3          	bne	a4,a2,1000069a <clic_init+0x1c>
100006b4:	8082                	ret

100006b6 <t1100_rom_init>:
100006b6:	8082                	ret

100006b8 <ram_init>:
100006b8:	1171                	addi	sp,sp,-4
100006ba:	c006                	sw	ra,0(sp)
100006bc:	10001737          	lui	a4,0x10001
100006c0:	d3c70713          	addi	a4,a4,-708 # 10000d3c <__exidx_end>
100006c4:	100017b7          	lui	a5,0x10001
100006c8:	d4878793          	addi	a5,a5,-696 # 10000d48 <__copy_table_end__>
100006cc:	86ba                	mv	a3,a4
100006ce:	853e                	mv	a0,a5
100006d0:	04f76563          	bltu	a4,a5,1000071a <ram_init+0x62>
100006d4:	10001737          	lui	a4,0x10001
100006d8:	d4870713          	addi	a4,a4,-696 # 10000d48 <__copy_table_end__>
100006dc:	100017b7          	lui	a5,0x10001
100006e0:	d5078793          	addi	a5,a5,-688 # 10000d50 <__etext>
100006e4:	06f77063          	bgeu	a4,a5,10000744 <ram_init+0x8c>
100006e8:	86ba                	mv	a3,a4
100006ea:	100015b7          	lui	a1,0x10001
100006ee:	d4f58593          	addi	a1,a1,-689 # 10000d4f <__copy_table_end__+0x7>
100006f2:	8d99                	sub	a1,a1,a4
100006f4:	99e1                	andi	a1,a1,-8
100006f6:	05a1                	addi	a1,a1,8
100006f8:	95ba                	add	a1,a1,a4
100006fa:	a089                	j	1000073c <ram_init+0x84>
100006fc:	00279613          	slli	a2,a5,0x2
10000700:	4298                	lw	a4,0(a3)
10000702:	9732                	add	a4,a4,a2
10000704:	430c                	lw	a1,0(a4)
10000706:	42d8                	lw	a4,4(a3)
10000708:	9732                	add	a4,a4,a2
1000070a:	c30c                	sw	a1,0(a4)
1000070c:	0785                	addi	a5,a5,1
1000070e:	4698                	lw	a4,8(a3)
10000710:	fee7e6e3          	bltu	a5,a4,100006fc <ram_init+0x44>
10000714:	06b1                	addi	a3,a3,12
10000716:	faa6ffe3          	bgeu	a3,a0,100006d4 <ram_init+0x1c>
1000071a:	4698                	lw	a4,8(a3)
1000071c:	4781                	li	a5,0
1000071e:	ff79                	bnez	a4,100006fc <ram_init+0x44>
10000720:	bfd5                	j	10000714 <ram_init+0x5c>
10000722:	4298                	lw	a4,0(a3)
10000724:	00279613          	slli	a2,a5,0x2
10000728:	9732                	add	a4,a4,a2
1000072a:	00072023          	sw	zero,0(a4)
1000072e:	0785                	addi	a5,a5,1
10000730:	42d8                	lw	a4,4(a3)
10000732:	fee7e8e3          	bltu	a5,a4,10000722 <ram_init+0x6a>
10000736:	06a1                	addi	a3,a3,8
10000738:	00b68663          	beq	a3,a1,10000744 <ram_init+0x8c>
1000073c:	42d8                	lw	a4,4(a3)
1000073e:	4781                	li	a5,0
10000740:	f36d                	bnez	a4,10000722 <ram_init+0x6a>
10000742:	bfd5                	j	10000736 <ram_init+0x7e>
10000744:	3f8d                	jal	100006b6 <t1100_rom_init>
10000746:	4082                	lw	ra,0(sp)
10000748:	0111                	addi	sp,sp,4
1000074a:	8082                	ret

1000074c <PMU_OnChip_Init>:
1000074c:	8082                	ret

1000074e <sys_entry>:
1000074e:	400007b7          	lui	a5,0x40000
10000752:	4398                	lw	a4,0(a5)
10000754:	6785                	lui	a5,0x1
10000756:	10178793          	addi	a5,a5,257 # 1101 <__STACK_SIZE+0xe01>
1000075a:	00f70363          	beq	a4,a5,10000760 <sys_entry+0x12>
1000075e:	8082                	ret
10000760:	1141                	addi	sp,sp,-16
10000762:	c606                	sw	ra,12(sp)
10000764:	c422                	sw	s0,8(sp)
10000766:	c226                	sw	s1,4(sp)
10000768:	3f81                	jal	100006b8 <ram_init>
1000076a:	3f11                	jal	1000067e <clic_init>
1000076c:	40080437          	lui	s0,0x40080
10000770:	4785                	li	a5,1
10000772:	c83c                	sw	a5,80(s0)
10000774:	42000737          	lui	a4,0x42000
10000778:	6785                	lui	a5,0x1
1000077a:	70178793          	addi	a5,a5,1793 # 1701 <__STACK_SIZE+0x1401>
1000077e:	10f72023          	sw	a5,256(a4) # 42000100 <__StackTop+0x21ffc100>
10000782:	2049                	jal	10000804 <otp_load_cfg>
10000784:	2185                	jal	10000be4 <otp_apply_cfg>
10000786:	37d9                	jal	1000074c <PMU_OnChip_Init>
10000788:	400004b7          	lui	s1,0x40000
1000078c:	50dc                	lw	a5,36(s1)
1000078e:	001007b7          	lui	a5,0x100
10000792:	40078793          	addi	a5,a5,1024 # 100400 <__ROM_SIZE+0xc0400>
10000796:	d0dc                	sw	a5,36(s1)
10000798:	42002737          	lui	a4,0x42002
1000079c:	431c                	lw	a5,0(a4)
1000079e:	9bf5                	andi	a5,a5,-3
100007a0:	c31c                	sw	a5,0(a4)
100007a2:	11042783          	lw	a5,272(s0) # 40080110 <__StackTop+0x2007c110>
100007a6:	6721                	lui	a4,0x8
100007a8:	80070713          	addi	a4,a4,-2048 # 7800 <__RAM_SIZE+0x3800>
100007ac:	8fd9                	or	a5,a5,a4
100007ae:	10f42823          	sw	a5,272(s0)
100007b2:	00fcd537          	lui	a0,0xfcd
100007b6:	bff50513          	addi	a0,a0,-1025 # fccbff <__ROM_SIZE+0xf8cbff>
100007ba:	10000097          	auipc	ra,0x10000
100007be:	960080e7          	jalr	-1696(ra) # 2000011a <poweron_unused_gpio_mask_parse_and_set>
100007c2:	12044783          	lbu	a5,288(s0)
100007c6:	0047e793          	ori	a5,a5,4
100007ca:	12f40023          	sb	a5,288(s0)
100007ce:	40000793          	li	a5,1024
100007d2:	c49c                	sw	a5,8(s1)
100007d4:	c002                	sw	zero,0(sp)
100007d6:	4702                	lw	a4,0(sp)
100007d8:	47a5                	li	a5,9
100007da:	00e7c963          	blt	a5,a4,100007ec <sys_entry+0x9e>
100007de:	873e                	mv	a4,a5
100007e0:	4782                	lw	a5,0(sp)
100007e2:	0785                	addi	a5,a5,1
100007e4:	c03e                	sw	a5,0(sp)
100007e6:	4782                	lw	a5,0(sp)
100007e8:	fef75ce3          	bge	a4,a5,100007e0 <sys_entry+0x92>
100007ec:	400007b7          	lui	a5,0x40000
100007f0:	0007a423          	sw	zero,8(a5) # 40000008 <__StackTop+0x1fffc008>
100007f4:	300467f3          	csrrsi	a5,mstatus,8
100007f8:	3875                	jal	100000b4 <main>
100007fa:	40b2                	lw	ra,12(sp)
100007fc:	4422                	lw	s0,8(sp)
100007fe:	4492                	lw	s1,4(sp)
10000800:	0141                	addi	sp,sp,16
10000802:	8082                	ret

10000804 <otp_load_cfg>:
10000804:	1f8046b7          	lui	a3,0x1f804
10000808:	f3068713          	addi	a4,a3,-208 # 1f803f30 <__etext+0xf8031e0>
1000080c:	200007b7          	lui	a5,0x20000
10000810:	1b478793          	addi	a5,a5,436 # 200001b4 <g_otp_cfg>
10000814:	f7868693          	addi	a3,a3,-136
10000818:	00072383          	lw	t2,0(a4)
1000081c:	00472283          	lw	t0,4(a4)
10000820:	00872303          	lw	t1,8(a4)
10000824:	4748                	lw	a0,12(a4)
10000826:	4b0c                	lw	a1,16(a4)
10000828:	4b50                	lw	a2,20(a4)
1000082a:	0077a023          	sw	t2,0(a5)
1000082e:	0057a223          	sw	t0,4(a5)
10000832:	0067a423          	sw	t1,8(a5)
10000836:	c7c8                	sw	a0,12(a5)
10000838:	cb8c                	sw	a1,16(a5)
1000083a:	cbd0                	sw	a2,20(a5)
1000083c:	0761                	addi	a4,a4,24
1000083e:	07e1                	addi	a5,a5,24
10000840:	fcd71ce3          	bne	a4,a3,10000818 <otp_load_cfg+0x14>
10000844:	200007b7          	lui	a5,0x20000
10000848:	1b47c703          	lbu	a4,436(a5) # 200001b4 <g_otp_cfg>
1000084c:	0ff00793          	li	a5,255
10000850:	00f71d63          	bne	a4,a5,1000086a <otp_load_cfg+0x66>
10000854:	20000737          	lui	a4,0x20000
10000858:	1b470713          	addi	a4,a4,436 # 200001b4 <g_otp_cfg>
1000085c:	00074783          	lbu	a5,0(a4)
10000860:	9bc1                	andi	a5,a5,-16
10000862:	00a7e793          	ori	a5,a5,10
10000866:	00f70023          	sb	a5,0(a4)
1000086a:	200007b7          	lui	a5,0x20000
1000086e:	1b67c703          	lbu	a4,438(a5) # 200001b6 <g_otp_cfg+0x2>
10000872:	0ff00793          	li	a5,255
10000876:	10f70f63          	beq	a4,a5,10000994 <otp_load_cfg+0x190>
1000087a:	200007b7          	lui	a5,0x20000
1000087e:	1b87d703          	lhu	a4,440(a5) # 200001b8 <g_otp_cfg+0x4>
10000882:	67c1                	lui	a5,0x10
10000884:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
10000886:	12f70363          	beq	a4,a5,100009ac <otp_load_cfg+0x1a8>
1000088a:	200007b7          	lui	a5,0x20000
1000088e:	1ba7d703          	lhu	a4,442(a5) # 200001ba <g_otp_cfg+0x6>
10000892:	67c1                	lui	a5,0x10
10000894:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
10000896:	12f70263          	beq	a4,a5,100009ba <otp_load_cfg+0x1b6>
1000089a:	200007b7          	lui	a5,0x20000
1000089e:	1bc7d703          	lhu	a4,444(a5) # 200001bc <g_otp_cfg+0x8>
100008a2:	67c1                	lui	a5,0x10
100008a4:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
100008a6:	12f70163          	beq	a4,a5,100009c8 <otp_load_cfg+0x1c4>
100008aa:	200007b7          	lui	a5,0x20000
100008ae:	1c07a703          	lw	a4,448(a5) # 200001c0 <g_otp_cfg+0xc>
100008b2:	57fd                	li	a5,-1
100008b4:	12f70763          	beq	a4,a5,100009e2 <otp_load_cfg+0x1de>
100008b8:	200007b7          	lui	a5,0x20000
100008bc:	1c47a703          	lw	a4,452(a5) # 200001c4 <g_otp_cfg+0x10>
100008c0:	57fd                	li	a5,-1
100008c2:	14f70263          	beq	a4,a5,10000a06 <otp_load_cfg+0x202>
100008c6:	200007b7          	lui	a5,0x20000
100008ca:	1c87a703          	lw	a4,456(a5) # 200001c8 <g_otp_cfg+0x14>
100008ce:	57fd                	li	a5,-1
100008d0:	14f70d63          	beq	a4,a5,10000a2a <otp_load_cfg+0x226>
100008d4:	200007b7          	lui	a5,0x20000
100008d8:	1cc7a703          	lw	a4,460(a5) # 200001cc <g_otp_cfg+0x18>
100008dc:	57fd                	li	a5,-1
100008de:	16f70863          	beq	a4,a5,10000a4e <otp_load_cfg+0x24a>
100008e2:	200007b7          	lui	a5,0x20000
100008e6:	1d07a703          	lw	a4,464(a5) # 200001d0 <g_otp_cfg+0x1c>
100008ea:	57fd                	li	a5,-1
100008ec:	18f70363          	beq	a4,a5,10000a72 <otp_load_cfg+0x26e>
100008f0:	200007b7          	lui	a5,0x20000
100008f4:	1d47a703          	lw	a4,468(a5) # 200001d4 <g_otp_cfg+0x20>
100008f8:	57fd                	li	a5,-1
100008fa:	18f70e63          	beq	a4,a5,10000a96 <otp_load_cfg+0x292>
100008fe:	200007b7          	lui	a5,0x20000
10000902:	1d87a703          	lw	a4,472(a5) # 200001d8 <g_otp_cfg+0x24>
10000906:	57fd                	li	a5,-1
10000908:	1af70963          	beq	a4,a5,10000aba <otp_load_cfg+0x2b6>
1000090c:	200007b7          	lui	a5,0x20000
10000910:	1dc7a703          	lw	a4,476(a5) # 200001dc <g_otp_cfg+0x28>
10000914:	57fd                	li	a5,-1
10000916:	1cf70663          	beq	a4,a5,10000ae2 <otp_load_cfg+0x2de>
1000091a:	200007b7          	lui	a5,0x20000
1000091e:	1e07d703          	lhu	a4,480(a5) # 200001e0 <g_otp_cfg+0x2c>
10000922:	67c1                	lui	a5,0x10
10000924:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
10000926:	1ef70063          	beq	a4,a5,10000b06 <otp_load_cfg+0x302>
1000092a:	200007b7          	lui	a5,0x20000
1000092e:	1e47d703          	lhu	a4,484(a5) # 200001e4 <g_otp_cfg+0x30>
10000932:	67c1                	lui	a5,0x10
10000934:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
10000936:	1ef70363          	beq	a4,a5,10000b1c <otp_load_cfg+0x318>
1000093a:	200007b7          	lui	a5,0x20000
1000093e:	1e67d703          	lhu	a4,486(a5) # 200001e6 <g_otp_cfg+0x32>
10000942:	67c1                	lui	a5,0x10
10000944:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
10000946:	1ef70663          	beq	a4,a5,10000b32 <otp_load_cfg+0x32e>
1000094a:	200007b7          	lui	a5,0x20000
1000094e:	1e87d703          	lhu	a4,488(a5) # 200001e8 <g_otp_cfg+0x34>
10000952:	67c1                	lui	a5,0x10
10000954:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
10000956:	1ef70963          	beq	a4,a5,10000b48 <otp_load_cfg+0x344>
1000095a:	200007b7          	lui	a5,0x20000
1000095e:	1ec7a703          	lw	a4,492(a5) # 200001ec <g_otp_cfg+0x38>
10000962:	57fd                	li	a5,-1
10000964:	1ef70f63          	beq	a4,a5,10000b62 <otp_load_cfg+0x35e>
10000968:	200007b7          	lui	a5,0x20000
1000096c:	1f07a703          	lw	a4,496(a5) # 200001f0 <g_otp_cfg+0x3c>
10000970:	57fd                	li	a5,-1
10000972:	20f70463          	beq	a4,a5,10000b7a <otp_load_cfg+0x376>
10000976:	200007b7          	lui	a5,0x20000
1000097a:	1f47a703          	lw	a4,500(a5) # 200001f4 <g_otp_cfg+0x40>
1000097e:	57fd                	li	a5,-1
10000980:	20f70c63          	beq	a4,a5,10000b98 <otp_load_cfg+0x394>
10000984:	200007b7          	lui	a5,0x20000
10000988:	1f87a703          	lw	a4,504(a5) # 200001f8 <g_otp_cfg+0x44>
1000098c:	57fd                	li	a5,-1
1000098e:	22f70963          	beq	a4,a5,10000bc0 <otp_load_cfg+0x3bc>
10000992:	8082                	ret
10000994:	20000737          	lui	a4,0x20000
10000998:	1b470713          	addi	a4,a4,436 # 200001b4 <g_otp_cfg>
1000099c:	00274783          	lbu	a5,2(a4)
100009a0:	9bc1                	andi	a5,a5,-16
100009a2:	0037e793          	ori	a5,a5,3
100009a6:	00f70123          	sb	a5,2(a4)
100009aa:	bdc1                	j	1000087a <otp_load_cfg+0x76>
100009ac:	200007b7          	lui	a5,0x20000
100009b0:	f8d00713          	li	a4,-115
100009b4:	1ae78c23          	sb	a4,440(a5) # 200001b8 <g_otp_cfg+0x4>
100009b8:	bdc9                	j	1000088a <otp_load_cfg+0x86>
100009ba:	200007b7          	lui	a5,0x20000
100009be:	fb700713          	li	a4,-73
100009c2:	1ae78d23          	sb	a4,442(a5) # 200001ba <g_otp_cfg+0x6>
100009c6:	bdd1                	j	1000089a <otp_load_cfg+0x96>
100009c8:	20000737          	lui	a4,0x20000
100009cc:	1b470713          	addi	a4,a4,436 # 200001b4 <g_otp_cfg>
100009d0:	00875783          	lhu	a5,8(a4)
100009d4:	c007f793          	andi	a5,a5,-1024
100009d8:	1407e793          	ori	a5,a5,320
100009dc:	00f71423          	sh	a5,8(a4)
100009e0:	b5e9                	j	100008aa <otp_load_cfg+0xa6>
100009e2:	20000737          	lui	a4,0x20000
100009e6:	1b470713          	addi	a4,a4,436 # 200001b4 <g_otp_cfg>
100009ea:	475c                	lw	a5,12(a4)
100009ec:	76fd                	lui	a3,0xfffff
100009ee:	8ff5                	and	a5,a5,a3
100009f0:	2587e793          	ori	a5,a5,600
100009f4:	fc0106b7          	lui	a3,0xfc010
100009f8:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
100009fa:	8ff5                	and	a5,a5,a3
100009fc:	02ab06b7          	lui	a3,0x2ab0
10000a00:	8fd5                	or	a5,a5,a3
10000a02:	c75c                	sw	a5,12(a4)
10000a04:	bd55                	j	100008b8 <otp_load_cfg+0xb4>
10000a06:	20000737          	lui	a4,0x20000
10000a0a:	1b470713          	addi	a4,a4,436 # 200001b4 <g_otp_cfg>
10000a0e:	4b1c                	lw	a5,16(a4)
10000a10:	76fd                	lui	a3,0xfffff
10000a12:	8ff5                	and	a5,a5,a3
10000a14:	0c87e793          	ori	a5,a5,200
10000a18:	fc0106b7          	lui	a3,0xfc010
10000a1c:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000a1e:	8ff5                	and	a5,a5,a3
10000a20:	00e406b7          	lui	a3,0xe40
10000a24:	8fd5                	or	a5,a5,a3
10000a26:	cb1c                	sw	a5,16(a4)
10000a28:	bd79                	j	100008c6 <otp_load_cfg+0xc2>
10000a2a:	20000737          	lui	a4,0x20000
10000a2e:	1b470713          	addi	a4,a4,436 # 200001b4 <g_otp_cfg>
10000a32:	4b5c                	lw	a5,20(a4)
10000a34:	76fd                	lui	a3,0xfffff
10000a36:	8ff5                	and	a5,a5,a3
10000a38:	4b07e793          	ori	a5,a5,1200
10000a3c:	fc0106b7          	lui	a3,0xfc010
10000a40:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000a42:	8ff5                	and	a5,a5,a3
10000a44:	02ab06b7          	lui	a3,0x2ab0
10000a48:	8fd5                	or	a5,a5,a3
10000a4a:	cb5c                	sw	a5,20(a4)
10000a4c:	b561                	j	100008d4 <otp_load_cfg+0xd0>
10000a4e:	20000737          	lui	a4,0x20000
10000a52:	1b470713          	addi	a4,a4,436 # 200001b4 <g_otp_cfg>
10000a56:	4f1c                	lw	a5,24(a4)
10000a58:	76fd                	lui	a3,0xfffff
10000a5a:	8ff5                	and	a5,a5,a3
10000a5c:	1907e793          	ori	a5,a5,400
10000a60:	fc0106b7          	lui	a3,0xfc010
10000a64:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000a66:	8ff5                	and	a5,a5,a3
10000a68:	00e406b7          	lui	a3,0xe40
10000a6c:	8fd5                	or	a5,a5,a3
10000a6e:	cf1c                	sw	a5,24(a4)
10000a70:	bd8d                	j	100008e2 <otp_load_cfg+0xde>
10000a72:	20000737          	lui	a4,0x20000
10000a76:	1b470713          	addi	a4,a4,436 # 200001b4 <g_otp_cfg>
10000a7a:	4f5c                	lw	a5,28(a4)
10000a7c:	76fd                	lui	a3,0xfffff
10000a7e:	8ff5                	and	a5,a5,a3
10000a80:	7087e793          	ori	a5,a5,1800
10000a84:	fc0106b7          	lui	a3,0xfc010
10000a88:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000a8a:	8ff5                	and	a5,a5,a3
10000a8c:	02ab06b7          	lui	a3,0x2ab0
10000a90:	8fd5                	or	a5,a5,a3
10000a92:	cf5c                	sw	a5,28(a4)
10000a94:	bdb1                	j	100008f0 <otp_load_cfg+0xec>
10000a96:	20000737          	lui	a4,0x20000
10000a9a:	1b470713          	addi	a4,a4,436 # 200001b4 <g_otp_cfg>
10000a9e:	531c                	lw	a5,32(a4)
10000aa0:	76fd                	lui	a3,0xfffff
10000aa2:	8ff5                	and	a5,a5,a3
10000aa4:	2587e793          	ori	a5,a5,600
10000aa8:	fc0106b7          	lui	a3,0xfc010
10000aac:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000aae:	8ff5                	and	a5,a5,a3
10000ab0:	00e406b7          	lui	a3,0xe40
10000ab4:	8fd5                	or	a5,a5,a3
10000ab6:	d31c                	sw	a5,32(a4)
10000ab8:	b599                	j	100008fe <otp_load_cfg+0xfa>
10000aba:	20000737          	lui	a4,0x20000
10000abe:	1b470713          	addi	a4,a4,436 # 200001b4 <g_otp_cfg>
10000ac2:	535c                	lw	a5,36(a4)
10000ac4:	76fd                	lui	a3,0xfffff
10000ac6:	8ff5                	and	a5,a5,a3
10000ac8:	6685                	lui	a3,0x1
10000aca:	96068693          	addi	a3,a3,-1696 # 960 <__STACK_SIZE+0x660>
10000ace:	8fd5                	or	a5,a5,a3
10000ad0:	fc0106b7          	lui	a3,0xfc010
10000ad4:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000ad6:	8ff5                	and	a5,a5,a3
10000ad8:	02ab06b7          	lui	a3,0x2ab0
10000adc:	8fd5                	or	a5,a5,a3
10000ade:	d35c                	sw	a5,36(a4)
10000ae0:	b535                	j	1000090c <otp_load_cfg+0x108>
10000ae2:	20000737          	lui	a4,0x20000
10000ae6:	1b470713          	addi	a4,a4,436 # 200001b4 <g_otp_cfg>
10000aea:	571c                	lw	a5,40(a4)
10000aec:	76fd                	lui	a3,0xfffff
10000aee:	8ff5                	and	a5,a5,a3
10000af0:	3207e793          	ori	a5,a5,800
10000af4:	fc0106b7          	lui	a3,0xfc010
10000af8:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000afa:	8ff5                	and	a5,a5,a3
10000afc:	00e406b7          	lui	a3,0xe40
10000b00:	8fd5                	or	a5,a5,a3
10000b02:	d71c                	sw	a5,40(a4)
10000b04:	bd19                	j	1000091a <otp_load_cfg+0x116>
10000b06:	200007b7          	lui	a5,0x20000
10000b0a:	1b478793          	addi	a5,a5,436 # 200001b4 <g_otp_cfg>
10000b0e:	02c7d703          	lhu	a4,44(a5)
10000b12:	3ff76713          	ori	a4,a4,1023
10000b16:	02e79623          	sh	a4,44(a5)
10000b1a:	bd01                	j	1000092a <otp_load_cfg+0x126>
10000b1c:	200007b7          	lui	a5,0x20000
10000b20:	1b478793          	addi	a5,a5,436 # 200001b4 <g_otp_cfg>
10000b24:	0307d703          	lhu	a4,48(a5)
10000b28:	76fd                	lui	a3,0xfffff
10000b2a:	8f75                	and	a4,a4,a3
10000b2c:	02e79823          	sh	a4,48(a5)
10000b30:	b529                	j	1000093a <otp_load_cfg+0x136>
10000b32:	200007b7          	lui	a5,0x20000
10000b36:	1b478793          	addi	a5,a5,436 # 200001b4 <g_otp_cfg>
10000b3a:	0327d703          	lhu	a4,50(a5)
10000b3e:	76fd                	lui	a3,0xfffff
10000b40:	8f75                	and	a4,a4,a3
10000b42:	02e79923          	sh	a4,50(a5)
10000b46:	b511                	j	1000094a <otp_load_cfg+0x146>
10000b48:	20000737          	lui	a4,0x20000
10000b4c:	1b470713          	addi	a4,a4,436 # 200001b4 <g_otp_cfg>
10000b50:	03475783          	lhu	a5,52(a4)
10000b54:	76fd                	lui	a3,0xfffff
10000b56:	8ff5                	and	a5,a5,a3
10000b58:	40c7e793          	ori	a5,a5,1036
10000b5c:	02f71a23          	sh	a5,52(a4)
10000b60:	bbed                	j	1000095a <otp_load_cfg+0x156>
10000b62:	20000737          	lui	a4,0x20000
10000b66:	1b470713          	addi	a4,a4,436 # 200001b4 <g_otp_cfg>
10000b6a:	5f1c                	lw	a5,56(a4)
10000b6c:	800006b7          	lui	a3,0x80000
10000b70:	8ff5                	and	a5,a5,a3
10000b72:	0357e793          	ori	a5,a5,53
10000b76:	df1c                	sw	a5,56(a4)
10000b78:	bbc5                	j	10000968 <otp_load_cfg+0x164>
10000b7a:	20000737          	lui	a4,0x20000
10000b7e:	1b470713          	addi	a4,a4,436 # 200001b4 <g_otp_cfg>
10000b82:	5f5c                	lw	a5,60(a4)
10000b84:	800006b7          	lui	a3,0x80000
10000b88:	8ff5                	and	a5,a5,a3
10000b8a:	0003b6b7          	lui	a3,0x3b
10000b8e:	98068693          	addi	a3,a3,-1664 # 3a980 <__RAM_SIZE+0x36980>
10000b92:	8fd5                	or	a5,a5,a3
10000b94:	df5c                	sw	a5,60(a4)
10000b96:	b3c5                	j	10000976 <otp_load_cfg+0x172>
10000b98:	20000737          	lui	a4,0x20000
10000b9c:	1b470713          	addi	a4,a4,436 # 200001b4 <g_otp_cfg>
10000ba0:	433c                	lw	a5,64(a4)
10000ba2:	76fd                	lui	a3,0xfffff
10000ba4:	8ff5                	and	a5,a5,a3
10000ba6:	6685                	lui	a3,0x1
10000ba8:	bb868693          	addi	a3,a3,-1096 # bb8 <__STACK_SIZE+0x8b8>
10000bac:	8fd5                	or	a5,a5,a3
10000bae:	fc0106b7          	lui	a3,0xfc010
10000bb2:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000bb4:	8ff5                	and	a5,a5,a3
10000bb6:	035506b7          	lui	a3,0x3550
10000bba:	8fd5                	or	a5,a5,a3
10000bbc:	c33c                	sw	a5,64(a4)
10000bbe:	b3d9                	j	10000984 <otp_load_cfg+0x180>
10000bc0:	20000737          	lui	a4,0x20000
10000bc4:	1b470713          	addi	a4,a4,436 # 200001b4 <g_otp_cfg>
10000bc8:	437c                	lw	a5,68(a4)
10000bca:	76fd                	lui	a3,0xfffff
10000bcc:	8ff5                	and	a5,a5,a3
10000bce:	7d07e793          	ori	a5,a5,2000
10000bd2:	fc0106b7          	lui	a3,0xfc010
10000bd6:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000bd8:	8ff5                	and	a5,a5,a3
10000bda:	023906b7          	lui	a3,0x2390
10000bde:	8fd5                	or	a5,a5,a3
10000be0:	c37c                	sw	a5,68(a4)
10000be2:	8082                	ret

10000be4 <otp_apply_cfg>:
10000be4:	400807b7          	lui	a5,0x40080
10000be8:	1047a603          	lw	a2,260(a5) # 40080104 <__StackTop+0x2007c104>
10000bec:	fffc4737          	lui	a4,0xfffc4
10000bf0:	177d                	addi	a4,a4,-1 # fffc3fff <__StackTop+0xdffbffff>
10000bf2:	8e79                	and	a2,a2,a4
10000bf4:	20000737          	lui	a4,0x20000
10000bf8:	1b470713          	addi	a4,a4,436 # 200001b4 <g_otp_cfg>
10000bfc:	00275683          	lhu	a3,2(a4)
10000c00:	8abd                	andi	a3,a3,15
10000c02:	06ba                	slli	a3,a3,0xe
10000c04:	8ed1                	or	a3,a3,a2
10000c06:	10d7a223          	sw	a3,260(a5)
10000c0a:	1087a603          	lw	a2,264(a5)
10000c0e:	76c1                	lui	a3,0xffff0
10000c10:	0ff68693          	addi	a3,a3,255 # ffff00ff <__StackTop+0xdffec0ff>
10000c14:	8e75                	and	a2,a2,a3
10000c16:	00474683          	lbu	a3,4(a4)
10000c1a:	06a2                	slli	a3,a3,0x8
10000c1c:	8ed1                	or	a3,a3,a2
10000c1e:	10d7a423          	sw	a3,264(a5)
10000c22:	10c7a603          	lw	a2,268(a5)
10000c26:	76e1                	lui	a3,0xffff8
10000c28:	07f68693          	addi	a3,a3,127 # ffff807f <__StackTop+0xdfff407f>
10000c2c:	8e75                	and	a2,a2,a3
10000c2e:	00674683          	lbu	a3,6(a4)
10000c32:	069e                	slli	a3,a3,0x7
10000c34:	8ed1                	or	a3,a3,a2
10000c36:	10d7a623          	sw	a3,268(a5)
10000c3a:	1107a603          	lw	a2,272(a5)
10000c3e:	ff0406b7          	lui	a3,0xff040
10000c42:	16fd                	addi	a3,a3,-1 # ff03ffff <__StackTop+0xdf03bfff>
10000c44:	8e75                	and	a2,a2,a3
10000c46:	5f14                	lw	a3,56(a4)
10000c48:	06ca                	slli	a3,a3,0x12
10000c4a:	8ed1                	or	a3,a3,a2
10000c4c:	10d7a823          	sw	a3,272(a5)
10000c50:	42002637          	lui	a2,0x42002
10000c54:	4614                	lw	a3,8(a2)
10000c56:	880007b7          	lui	a5,0x88000
10000c5a:	17fd                	addi	a5,a5,-1 # 87ffffff <__StackTop+0x67ffbfff>
10000c5c:	8efd                	and	a3,a3,a5
10000c5e:	431c                	lw	a5,0(a4)
10000c60:	8bbd                	andi	a5,a5,15
10000c62:	07ee                	slli	a5,a5,0x1b
10000c64:	8fd5                	or	a5,a5,a3
10000c66:	c61c                	sw	a5,8(a2)
10000c68:	8082                	ret
10000c6a:	0000                	unimp
10000c6c:	5f4b4453          	.insn	4, 0x5f4b4453
10000c70:	4556                	lw	a0,84(sp)
10000c72:	5352                	lw	t1,52(sp)
10000c74:	4f49                	li	t5,18
10000c76:	3a4e                	.insn	2, 0x3a4e
10000c78:	7825                	lui	a6,0xfffe9
10000c7a:	0a20                	addi	s0,sp,280
10000c7c:	0000                	unimp
10000c7e:	0000                	unimp
10000c80:	5f4b4453          	.insn	4, 0x5f4b4453
10000c84:	4144                	lw	s1,4(a0)
10000c86:	4554                	lw	a3,12(a0)
10000c88:	253a                	.insn	2, 0x253a
10000c8a:	2078                	.insn	2, 0x2078
10000c8c:	000a                	c.slli	zero,0x2
10000c8e:	0000                	unimp
10000c90:	766c                	.insn	2, 0x766c
10000c92:	2064                	.insn	2, 0x2064
10000c94:	6e69                	lui	t3,0x1a
10000c96:	3a74                	.insn	2, 0x3a74
10000c98:	7825                	lui	a6,0xfffe9
10000c9a:	0a20                	addi	s0,sp,280
10000c9c:	0020                	addi	s0,sp,8
10000c9e:	0000                	unimp
10000ca0:	6c20                	.insn	2, 0x6c20
10000ca2:	6476                	.insn	2, 0x6476
10000ca4:	7420                	.insn	2, 0x7420
10000ca6:	7365                	lui	t1,0xffff9
10000ca8:	2074                	.insn	2, 0x2074
10000caa:	000a                	c.slli	zero,0x2
10000cac:	3130                	.insn	2, 0x3130
10000cae:	3332                	.insn	2, 0x3332
10000cb0:	3534                	.insn	2, 0x3534
10000cb2:	3736                	.insn	2, 0x3736
10000cb4:	3938                	.insn	2, 0x3938
10000cb6:	6261                	lui	tp,0x18
10000cb8:	66656463          	bltu	a0,t1,10001320 <__etext+0x5d0>
10000cbc:	0000                	unimp
10000cbe:	0000                	unimp
10000cc0:	3130                	.insn	2, 0x3130
10000cc2:	3332                	.insn	2, 0x3332
10000cc4:	3534                	.insn	2, 0x3534
10000cc6:	3736                	.insn	2, 0x3736
10000cc8:	3938                	.insn	2, 0x3938
10000cca:	4241                	li	tp,16
10000ccc:	46454443          	.insn	4, 0x46454443
10000cd0:	0000                	unimp
10000cd2:	0000                	unimp
10000cd4:	5245                	li	tp,-15
10000cd6:	4f52                	lw	t5,20(sp)
10000cd8:	0052                	c.slli	zero,0x14
10000cda:	0000                	unimp
10000cdc:	02ac                	addi	a1,sp,328
10000cde:	1000                	addi	s0,sp,32
10000ce0:	02c4                	addi	s1,sp,324
10000ce2:	1000                	addi	s0,sp,32
10000ce4:	03ae                	slli	t2,t2,0xb
10000ce6:	1000                	addi	s0,sp,32
10000ce8:	03ae                	slli	t2,t2,0xb
10000cea:	1000                	addi	s0,sp,32
10000cec:	03ae                	slli	t2,t2,0xb
10000cee:	1000                	addi	s0,sp,32
10000cf0:	03ae                	slli	t2,t2,0xb
10000cf2:	1000                	addi	s0,sp,32
10000cf4:	03ae                	slli	t2,t2,0xb
10000cf6:	1000                	addi	s0,sp,32
10000cf8:	03ae                	slli	t2,t2,0xb
10000cfa:	1000                	addi	s0,sp,32
10000cfc:	03ae                	slli	t2,t2,0xb
10000cfe:	1000                	addi	s0,sp,32
10000d00:	02a8                	addi	a0,sp,328
10000d02:	1000                	addi	s0,sp,32
10000d04:	03ae                	slli	t2,t2,0xb
10000d06:	1000                	addi	s0,sp,32
10000d08:	03ae                	slli	t2,t2,0xb
10000d0a:	1000                	addi	s0,sp,32
10000d0c:	03ae                	slli	t2,t2,0xb
10000d0e:	1000                	addi	s0,sp,32
10000d10:	0326                	slli	t1,t1,0x9
10000d12:	1000                	addi	s0,sp,32
10000d14:	03ae                	slli	t2,t2,0xb
10000d16:	1000                	addi	s0,sp,32
10000d18:	03ae                	slli	t2,t2,0xb
10000d1a:	1000                	addi	s0,sp,32
10000d1c:	02da                	slli	t0,t0,0x16
10000d1e:	1000                	addi	s0,sp,32
10000d20:	03ae                	slli	t2,t2,0xb
10000d22:	1000                	addi	s0,sp,32
10000d24:	031a                	slli	t1,t1,0x6
10000d26:	1000                	addi	s0,sp,32
10000d28:	03ae                	slli	t2,t2,0xb
10000d2a:	1000                	addi	s0,sp,32
10000d2c:	03ae                	slli	t2,t2,0xb
10000d2e:	1000                	addi	s0,sp,32
10000d30:	0326                	slli	t1,t1,0x9
10000d32:	1000                	addi	s0,sp,32
10000d34:	03ae                	slli	t2,t2,0xb
10000d36:	1000                	addi	s0,sp,32
10000d38:	02c4                	addi	s1,sp,324
10000d3a:	1000                	addi	s0,sp,32

Disassembly of section .data:

20000000 <__VECTOR_TABLE>:
	...
2000000c:	0670 1000 0000 0000 0000 0000 0000 0000     p...............
2000001c:	0670 1000 0000 0000 0000 0000 0000 0000     p...............
2000002c:	0670 1000 0000 0000 0000 0000 0000 0000     p...............
2000003c:	0000 0000 010e 1000 0670 1000 0116 2000     ........p...... 
2000004c:	0670 1000 0670 1000 0670 1000 0670 1000     p...p...p...p...
2000005c:	0670 1000 0670 1000 010a 1000 0670 1000     p...p.......p...
2000006c:	0670 1000 0670 1000 0670 1000 0670 1000     p...p...p...p...
2000007c:	0670 1000 0670 1000 0670 1000 0670 1000     p...p...p...p...
2000008c:	0670 1000 0670 1000 0670 1000 0670 1000     p...p...p...p...
2000009c:	00c0 2000 0112 1000 0116 1000 011a 1000     ... ............
200000ac:	011e 1000 0122 1000 0670 1000 0126 1000     ...."...p...&...
200000bc:	012a 1000                                   *...

200000c0 <Interrupt23_Handler>:
{
200000c0:	fd810113          	addi	sp,sp,-40
200000c4:	d206                	sw	ra,36(sp)
200000c6:	d016                	sw	t0,32(sp)
200000c8:	ce1a                	sw	t1,28(sp)
200000ca:	cc1e                	sw	t2,24(sp)
200000cc:	c632                	sw	a2,12(sp)
200000ce:	c436                	sw	a3,8(sp)
200000d0:	c23a                	sw	a4,4(sp)
200000d2:	c03e                	sw	a5,0(sp)
200000d4:	c82e                	sw	a1,16(sp)
200000d6:	ca2a                	sw	a0,20(sp)
	uint8_t lvd_int_status = lvd_get_interrupt_status();
200000d8:	f0000097          	auipc	ra,0xf0000
200000dc:	524080e7          	jalr	1316(ra) # 100005fc <lvd_get_interrupt_status>
200000e0:	85aa                	mv	a1,a0
	log_printf("lvd int:%x \n ",lvd_int_status);
200000e2:	10001537          	lui	a0,0x10001
200000e6:	c9050513          	addi	a0,a0,-880 # 10000c90 <otp_apply_cfg+0xac>
200000ea:	f0000097          	auipc	ra,0xf0000
200000ee:	2f2080e7          	jalr	754(ra) # 100003dc <log_printf>
    lvd_int_clear();
200000f2:	f0000097          	auipc	ra,0xf0000
200000f6:	4f8080e7          	jalr	1272(ra) # 100005ea <lvd_int_clear>
}
200000fa:	5092                	lw	ra,36(sp)
200000fc:	5282                	lw	t0,32(sp)
200000fe:	4372                	lw	t1,28(sp)
20000100:	43e2                	lw	t2,24(sp)
20000102:	4552                	lw	a0,20(sp)
20000104:	45c2                	lw	a1,16(sp)
20000106:	4632                	lw	a2,12(sp)
20000108:	46a2                	lw	a3,8(sp)
2000010a:	4712                	lw	a4,4(sp)
2000010c:	4782                	lw	a5,0(sp)
2000010e:	02810113          	addi	sp,sp,40
20000112:	30200073          	mret

20000116 <RADIO_DMA_Handler>:
}
20000116:	30200073          	mret

2000011a <poweron_unused_gpio_mask_parse_and_set>:
2000011a:	1171                	addi	sp,sp,-4
2000011c:	c022                	sw	s0,0(sp)
2000011e:	40010337          	lui	t1,0x40010
20000122:	03032703          	lw	a4,48(t1) # 40010030 <__StackTop+0x2000c030>
20000126:	fff54793          	not	a5,a0
2000012a:	8ff9                	and	a5,a5,a4
2000012c:	02f32823          	sw	a5,48(t1)
20000130:	20030313          	addi	t1,t1,512
20000134:	4291                	li	t0,4
20000136:	40010437          	lui	s0,0x40010
2000013a:	21840413          	addi	s0,s0,536 # 40010218 <__StackTop+0x2000c218>
2000013e:	a025                	j	20000166 <poweron_unused_gpio_mask_parse_and_set+0x4c>
20000140:	8105                	srli	a0,a0,0x1
20000142:	0722                	slli	a4,a4,0x8
20000144:	06a2                	slli	a3,a3,0x8
20000146:	0785                	addi	a5,a5,1
20000148:	00578a63          	beq	a5,t0,2000015c <poweron_unused_gpio_mask_parse_and_set+0x42>
2000014c:	00157593          	andi	a1,a0,1
20000150:	d9e5                	beqz	a1,20000140 <poweron_unused_gpio_mask_parse_and_set+0x26>
20000152:	fff74593          	not	a1,a4
20000156:	8e6d                	and	a2,a2,a1
20000158:	8e55                	or	a2,a2,a3
2000015a:	b7dd                	j	20000140 <poweron_unused_gpio_mask_parse_and_set+0x26>
2000015c:	00c3a023          	sw	a2,0(t2)
20000160:	0311                	addi	t1,t1,4
20000162:	00830b63          	beq	t1,s0,20000178 <poweron_unused_gpio_mask_parse_and_set+0x5e>
20000166:	839a                	mv	t2,t1
20000168:	00032603          	lw	a2,0(t1)
2000016c:	0a000693          	li	a3,160
20000170:	0ff00713          	li	a4,255
20000174:	4781                	li	a5,0
20000176:	bfd9                	j	2000014c <poweron_unused_gpio_mask_parse_and_set+0x32>
20000178:	4402                	lw	s0,0(sp)
2000017a:	0111                	addi	sp,sp,4
2000017c:	8082                	ret

2000017e <delay_us>:
2000017e:	1171                	addi	sp,sp,-4
20000180:	420007b7          	lui	a5,0x42000
20000184:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
20000188:	c03e                	sw	a5,0(sp)
2000018a:	420006b7          	lui	a3,0x42000
2000018e:	1046a783          	lw	a5,260(a3) # 42000104 <__StackTop+0x21ffc104>
20000192:	4702                	lw	a4,0(sp)
20000194:	8f99                	sub	a5,a5,a4
20000196:	fea7ece3          	bltu	a5,a0,2000018e <delay_us+0x10>
2000019a:	0111                	addi	sp,sp,4
2000019c:	8082                	ret

2000019e <delay_ms>:
2000019e:	1171                	addi	sp,sp,-4
200001a0:	c006                	sw	ra,0(sp)
200001a2:	3e800793          	li	a5,1000
200001a6:	02f50533          	mul	a0,a0,a5
200001aa:	3fd1                	jal	2000017e <delay_us>
200001ac:	4082                	lw	ra,0(sp)
200001ae:	0111                	addi	sp,sp,4
200001b0:	8082                	ret
	...
