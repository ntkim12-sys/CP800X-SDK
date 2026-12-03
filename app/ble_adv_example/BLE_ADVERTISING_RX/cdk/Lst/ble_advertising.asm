
.//Obj/ble_advertising.elf:     file format elf32-littleriscv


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
10000048:	69c000ef          	jal	100006e4 <sys_entry>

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

100000b4 <print_string_to_buf>:
100000b4:	4781                	li	a5,0
100000b6:	0c700313          	li	t1,199
100000ba:	00d7c363          	blt	a5,a3,100000c0 <print_string_to_buf+0xc>
100000be:	8082                	ret
100000c0:	0005c703          	lbu	a4,0(a1)
100000c4:	fee36de3          	bltu	t1,a4,100000be <print_string_to_buf+0xa>
100000c8:	00f602b3          	add	t0,a2,a5
100000cc:	0002c283          	lbu	t0,0(t0)
100000d0:	972a                	add	a4,a4,a0
100000d2:	0785                	addi	a5,a5,1
100000d4:	00570023          	sb	t0,0(a4)
100000d8:	0005c703          	lbu	a4,0(a1)
100000dc:	0ff7f793          	zext.b	a5,a5
100000e0:	0705                	addi	a4,a4,1
100000e2:	00e58023          	sb	a4,0(a1)
100000e6:	bfd1                	j	100000ba <print_string_to_buf+0x6>

100000e8 <uart_send.constprop.0>:
            return;
        }
    }
    UARTx->THR = c;
}
void uart_send(UART_Sel_e uartx, void * pdata, uint32_t len)
100000e8:	95aa                	add	a1,a1,a0
    uint8_t  *ptmp = pdata;
    uint32_t pos = 0;

    while (pos < len)
    {
        while (!(UARTx->LSR& LSR_TRANS_EMPTY));
100000ea:	41001737          	lui	a4,0x41001
    while (pos < len)
100000ee:	00b51363          	bne	a0,a1,100000f4 <uart_send.constprop.0+0xc>

        UARTx->THR = ptmp[pos++];
    }
}
100000f2:	8082                	ret
        while (!(UARTx->LSR& LSR_TRANS_EMPTY));
100000f4:	01475783          	lhu	a5,20(a4) # 41001014 <__StackTop+0x20ffd014>
100000f8:	0207f793          	andi	a5,a5,32
100000fc:	dfe5                	beqz	a5,100000f4 <uart_send.constprop.0+0xc>
        UARTx->THR = ptmp[pos++];
100000fe:	00054783          	lbu	a5,0(a0)
10000102:	0505                	addi	a0,a0,1
10000104:	00f71023          	sh	a5,0(a4)
10000108:	b7dd                	j	100000ee <uart_send.constprop.0+0x6>

1000010a <log_printf>:

    return 0;
}

void log_printf(const char *format, ...)
{
1000010a:	eec10113          	addi	sp,sp,-276
1000010e:	c02a                	sw	a0,0(sp)
10000110:	df86                	sw	ra,252(sp)
10000112:	dda2                	sw	s0,248(sp)
10000114:	dba6                	sw	s1,244(sp)
10000116:	0948                	addi	a0,sp,148
10000118:	dd7c                	sw	a5,124(a0)
1000011a:	d56c                	sw	a1,108(a0)
1000011c:	d930                	sw	a2,112(a0)
1000011e:	d974                	sw	a3,116(a0)
10000120:	dd38                	sw	a4,120(a0)
	va_list ap;

	va_start(ap, format);
10000122:	021c                	addi	a5,sp,256
10000124:	ca3e                	sw	a5,20(sp)
    uint8_t uart_tx_local_ptr = 0;
10000126:	000109a3          	sb	zero,19(sp)
    char HexFormat = 0;
1000012a:	c202                	sw	zero,4(sp)
    while(*format)
1000012c:	4702                	lw	a4,0(sp)
1000012e:	00074703          	lbu	a4,0(a4)
10000132:	e721                	bnez	a4,1000017a <log_printf+0x70>
    uart_send(LOG_UART, uart_tx_buff, uart_tx_local_ptr);
10000134:	01314583          	lbu	a1,19(sp)
10000138:	1068                	addi	a0,sp,44
1000013a:	377d                	jal	100000e8 <uart_send.constprop.0>

    dbg_print_string_raw(format, ap);

    va_end(ap);
}
1000013c:	50fe                	lw	ra,252(sp)
1000013e:	546e                	lw	s0,248(sp)
10000140:	54de                	lw	s1,244(sp)
10000142:	11410113          	addi	sp,sp,276
10000146:	8082                	ret
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
10000148:	0685                	addi	a3,a3,1
1000014a:	4702                	lw	a4,0(sp)
1000014c:	00d70433          	add	s0,a4,a3
10000150:	00044703          	lbu	a4,0(s0)
10000154:	1cc70363          	beq	a4,a2,1000031a <log_printf+0x210>
10000158:	fb65                	bnez	a4,10000148 <log_printf+0x3e>
        if(ulIdx>0)
1000015a:	ce91                	beqz	a3,10000176 <log_printf+0x6c>
            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format, ulIdx);
1000015c:	4602                	lw	a2,0(sp)
1000015e:	01310593          	addi	a1,sp,19
10000162:	1068                	addi	a0,sp,44
10000164:	c63e                	sw	a5,12(sp)
10000166:	c43a                	sw	a4,8(sp)
10000168:	37b1                	jal	100000b4 <print_string_to_buf>
        if(*format == '%')
1000016a:	4722                	lw	a4,8(sp)
1000016c:	02500693          	li	a3,37
10000170:	47b2                	lw	a5,12(sp)
10000172:	1ad70663          	beq	a4,a3,1000031e <log_printf+0x214>
        format += ulIdx;
10000176:	c022                	sw	s0,0(sp)
10000178:	bf55                	j	1000012c <log_printf+0x22>
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
1000017a:	4681                	li	a3,0
1000017c:	02500613          	li	a2,37
10000180:	b7e9                	j	1000014a <log_printf+0x40>
           switch(*format++)
10000182:	f9d70713          	addi	a4,a4,-99
10000186:	0ff77713          	zext.b	a4,a4
1000018a:	465d                	li	a2,23
1000018c:	1ce66763          	bltu	a2,a4,1000035a <log_printf+0x250>
10000190:	10002637          	lui	a2,0x10002
10000194:	070a                	slli	a4,a4,0x2
10000196:	6ec60613          	addi	a2,a2,1772 # 100026ec <memset+0xa0>
1000019a:	9732                	add	a4,a4,a2
1000019c:	4318                	lw	a4,0(a4)
1000019e:	8702                	jr	a4
100001a0:	05800693          	li	a3,88
100001a4:	1ad71b63          	bne	a4,a3,1000035a <log_printf+0x250>
                    ulValue = va_arg(vaArgP, unsigned long);
100001a8:	00478493          	addi	s1,a5,4
100001ac:	439c                	lw	a5,0(a5)
                     HexFormat='x';
100001ae:	c23a                	sw	a4,4(sp)
                    ulNeg = 0;
100001b0:	4601                	li	a2,0
                    ulBase = 16;
100001b2:	4741                	li	a4,16
                        ulValue = -(long)ulValue;
100001b4:	cc3e                	sw	a5,24(sp)
                    for(ulIdx = 1;
100001b6:	4585                	li	a1,1
                        (((ulIdx * ulBase) <= ulValue) &&
100001b8:	02e5b6b3          	mulhu	a3,a1,a4
100001bc:	02e58533          	mul	a0,a1,a4
100001c0:	00d036b3          	snez	a3,a3
100001c4:	00a7e463          	bltu	a5,a0,100001cc <log_printf+0xc2>
100001c8:	10068963          	beqz	a3,100002da <log_printf+0x1d0>
                    if(ulNeg)
100001cc:	4681                	li	a3,0
100001ce:	ce01                	beqz	a2,100001e6 <log_printf+0xdc>
                    if(ulNeg && (cFill == '0'))
100001d0:	03000513          	li	a0,48
                        ulCount--;
100001d4:	147d                	addi	s0,s0,-1
                    if(ulNeg && (cFill == '0'))
100001d6:	00a39863          	bne	t2,a0,100001e6 <log_printf+0xdc>
                        pcBuf[ulPos++] = '-';
100001da:	02d00693          	li	a3,45
100001de:	00d10e23          	sb	a3,28(sp)
100001e2:	86b2                	mv	a3,a2
                        ulNeg = 0;
100001e4:	4601                	li	a2,0
                    if((ulCount > 1) && (ulCount < 16))
100001e6:	ffe40513          	addi	a0,s0,-2
100001ea:	42b5                	li	t0,13
100001ec:	01c10313          	addi	t1,sp,28
100001f0:	00a2ee63          	bltu	t0,a0,1000020c <log_printf+0x102>
                        for(ulCount--; ulCount; ulCount--)
100001f4:	fff40513          	addi	a0,s0,-1
100001f8:	00d302b3          	add	t0,t1,a3
                            pcBuf[ulPos++] = cFill;
100001fc:	00728023          	sb	t2,0(t0)
                        for(ulCount--; ulCount; ulCount--)
10000200:	157d                	addi	a0,a0,-1
10000202:	0285                	addi	t0,t0,1
10000204:	fd65                	bnez	a0,100001fc <log_printf+0xf2>
10000206:	9436                	add	s0,s0,a3
10000208:	fff40693          	addi	a3,s0,-1
                    if(ulNeg)
1000020c:	ca11                	beqz	a2,10000220 <log_printf+0x116>
                        pcBuf[ulPos++] = '-';
1000020e:	0e468613          	addi	a2,a3,228
10000212:	0808                	addi	a0,sp,16
10000214:	962a                	add	a2,a2,a0
10000216:	02d00513          	li	a0,45
1000021a:	f2a60423          	sb	a0,-216(a2)
1000021e:	0685                	addi	a3,a3,1
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
10000220:	10002637          	lui	a2,0x10002
10000224:	67860393          	addi	t2,a2,1656 # 10002678 <memset+0x2c>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
10000228:	10002637          	lui	a2,0x10002
1000022c:	07800413          	li	s0,120
10000230:	66460613          	addi	a2,a2,1636 # 10002664 <memset+0x18>
                    for(; ulIdx; ulIdx /= ulBase)
10000234:	e5d5                	bnez	a1,100002e0 <log_printf+0x1d6>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcBuf, ulPos);
10000236:	861a                	mv	a2,t1
10000238:	a035                	j	10000264 <log_printf+0x15a>
                    if((format[-1] == '0') && (ulCount == 0))
1000023a:	03000613          	li	a2,48
1000023e:	00c71463          	bne	a4,a2,10000246 <log_printf+0x13c>
10000242:	e011                	bnez	s0,10000246 <log_printf+0x13c>
                        cFill = '0';
10000244:	83ba                	mv	t2,a4
                    ulCount *= 10;
10000246:	4629                	li	a2,10
10000248:	02c40633          	mul	a2,s0,a2
1000024c:	fd060613          	addi	a2,a2,-48
                    ulCount += format[-1] - '0';
10000250:	00c70433          	add	s0,a4,a2
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
10000254:	4602                	lw	a2,0(sp)
10000256:	a8e9                	j	10000330 <log_printf+0x226>
                    ulValue = va_arg(vaArgP, unsigned long);
10000258:	00478493          	addi	s1,a5,4
1000025c:	439c                	lw	a5,0(a5)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)&ulValue, 1);
1000025e:	4685                	li	a3,1
10000260:	0830                	addi	a2,sp,24
                    ulValue = va_arg(vaArgP, unsigned long);
10000262:	cc3e                	sw	a5,24(sp)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcBuf, ulPos);
10000264:	01310593          	addi	a1,sp,19
10000268:	1068                	addi	a0,sp,44
1000026a:	35a9                	jal	100000b4 <print_string_to_buf>
                    break;
1000026c:	a881                	j	100002bc <log_printf+0x1b2>
                    ulValue = va_arg(vaArgP, unsigned long);
1000026e:	00478493          	addi	s1,a5,4
10000272:	439c                	lw	a5,0(a5)
                    if((long)ulValue < 0)
10000274:	0407db63          	bgez	a5,100002ca <log_printf+0x1c0>
                        ulValue = -(long)ulValue;
10000278:	40f007b3          	neg	a5,a5
                        ulNeg = 1;
1000027c:	4605                	li	a2,1
                    ulBase = 10;
1000027e:	4729                	li	a4,10
10000280:	bf15                	j	100001b4 <log_printf+0xaa>
                    pcStr = va_arg(vaArgP, char *);
10000282:	4390                	lw	a2,0(a5)
10000284:	00478493          	addi	s1,a5,4
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
10000288:	4681                	li	a3,0
1000028a:	00d607b3          	add	a5,a2,a3
1000028e:	0007c783          	lbu	a5,0(a5)
10000292:	e79d                	bnez	a5,100002c0 <log_printf+0x1b6>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcStr, ulIdx);
10000294:	01310593          	addi	a1,sp,19
10000298:	1068                	addi	a0,sp,44
1000029a:	c436                	sw	a3,8(sp)
1000029c:	3d21                	jal	100000b4 <print_string_to_buf>
                    if(ulCount > ulIdx)
1000029e:	46a2                	lw	a3,8(sp)
100002a0:	0086fe63          	bgeu	a3,s0,100002bc <log_printf+0x1b2>
                        ulCount -= ulIdx;
100002a4:	8c15                	sub	s0,s0,a3
                            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)" ", 1);
100002a6:	10002637          	lui	a2,0x10002
100002aa:	4685                	li	a3,1
100002ac:	6a460613          	addi	a2,a2,1700 # 100026a4 <memset+0x58>
100002b0:	01310593          	addi	a1,sp,19
100002b4:	1068                	addi	a0,sp,44
100002b6:	147d                	addi	s0,s0,-1
100002b8:	3bf5                	jal	100000b4 <print_string_to_buf>
                        while(ulCount--)
100002ba:	f475                	bnez	s0,100002a6 <log_printf+0x19c>
                        pcBuf[ulPos++] = '-';
100002bc:	87a6                	mv	a5,s1
100002be:	b5bd                	j	1000012c <log_printf+0x22>
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
100002c0:	0685                	addi	a3,a3,1
100002c2:	b7e1                	j	1000028a <log_printf+0x180>
                    ulValue = va_arg(vaArgP, unsigned long);
100002c4:	00478493          	addi	s1,a5,4
100002c8:	439c                	lw	a5,0(a5)
                        ulNeg = 0;
100002ca:	4601                	li	a2,0
100002cc:	bf4d                	j	1000027e <log_printf+0x174>
                    ulValue = va_arg(vaArgP, unsigned long);
100002ce:	00478493          	addi	s1,a5,4
                     HexFormat='x';
100002d2:	07800713          	li	a4,120
                    ulValue = va_arg(vaArgP, unsigned long);
100002d6:	439c                	lw	a5,0(a5)
                     HexFormat='x';
100002d8:	bdd9                	j	100001ae <log_printf+0xa4>
                        ulIdx *= ulBase, ulCount--)
100002da:	147d                	addi	s0,s0,-1
100002dc:	85aa                	mv	a1,a0
100002de:	bde9                	j	100001b8 <log_printf+0xae>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
100002e0:	02b7d533          	divu	a0,a5,a1
100002e4:	4292                	lw	t0,4(sp)
100002e6:	02e57533          	remu	a0,a0,a4
100002ea:	00829d63          	bne	t0,s0,10000304 <log_printf+0x1fa>
100002ee:	9532                	add	a0,a0,a2
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
100002f0:	00054503          	lbu	a0,0(a0)
100002f4:	00d302b3          	add	t0,t1,a3
100002f8:	0685                	addi	a3,a3,1
100002fa:	00a28023          	sb	a0,0(t0)
                    for(; ulIdx; ulIdx /= ulBase)
100002fe:	02e5d5b3          	divu	a1,a1,a4
10000302:	bf0d                	j	10000234 <log_printf+0x12a>
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
10000304:	951e                	add	a0,a0,t2
10000306:	b7ed                	j	100002f0 <log_printf+0x1e6>
10000308:	c43e                	sw	a5,8(sp)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format - 1, 1);
1000030a:	4685                	li	a3,1
1000030c:	01310593          	addi	a1,sp,19
10000310:	1068                	addi	a0,sp,44
10000312:	334d                	jal	100000b4 <print_string_to_buf>
10000314:	47a2                	lw	a5,8(sp)
                        pcBuf[ulPos++] = '-';
10000316:	84be                	mv	s1,a5
10000318:	b755                	j	100002bc <log_printf+0x1b2>
        if(ulIdx>0)
1000031a:	e40691e3          	bnez	a3,1000015c <log_printf+0x52>
            format++;
1000031e:	00140613          	addi	a2,s0,1
            cFill = ' ';
10000322:	02000393          	li	t2,32
            ulCount = 0;
10000326:	4401                	li	s0,0
           switch(*format++)
10000328:	07a00693          	li	a3,122
1000032c:	06200593          	li	a1,98
10000330:	00160713          	addi	a4,a2,1
10000334:	c03a                	sw	a4,0(sp)
10000336:	00064703          	lbu	a4,0(a2)
1000033a:	02e6e063          	bltu	a3,a4,1000035a <log_printf+0x250>
1000033e:	e4e5e2e3          	bltu	a1,a4,10000182 <log_printf+0x78>
10000342:	03900513          	li	a0,57
10000346:	e4e56de3          	bltu	a0,a4,100001a0 <log_printf+0x96>
1000034a:	02f00513          	li	a0,47
1000034e:	eee566e3          	bltu	a0,a4,1000023a <log_printf+0x130>
10000352:	02500693          	li	a3,37
10000356:	fad709e3          	beq	a4,a3,10000308 <log_printf+0x1fe>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)"ERROR", 5);
1000035a:	10002637          	lui	a2,0x10002
1000035e:	c43e                	sw	a5,8(sp)
10000360:	4695                	li	a3,5
10000362:	68c60613          	addi	a2,a2,1676 # 1000268c <memset+0x40>
10000366:	b75d                	j	1000030c <log_printf+0x202>

10000368 <UART1_Handler>:
}

ATTRIBUTE_ISR void UART1_Handler(void)
{

}
10000368:	30200073          	mret

1000036c <WDT_Handler>:
ATTRIBUTE_ISR void GPADC_Handler(void)
{

}

ATTRIBUTE_ISR void WDT_Handler(void)
1000036c:	30200073          	mret

10000370 <GPIO_Handler>:
{

}

ATTRIBUTE_ISR void GPIO_Handler(void)
10000370:	30200073          	mret

10000374 <TIMER0_Handler>:
{

}

ATTRIBUTE_ISR void TIMER0_Handler(void)
{
10000374:	1171                	addi	sp,sp,-4
10000376:	c03e                	sw	a5,0(sp)
 * @brief Clear timer interrupts
 * @param TIMERx Timer instance (TIMER0-TIMER7)
 */
void timerx_int_clear(ENUM_TIMER TIMERx)
{
	*(volatile uint8_t*)(TIMER_BASE + 0x0C + (TIMERx * 0x14));
10000378:	410087b7          	lui	a5,0x41008
1000037c:	00c7c783          	lbu	a5,12(a5) # 4100800c <__StackTop+0x2100400c>
//	log_printf("timer 0 int \n");
	timerx_int_clear(TIMER0);
}
10000380:	4782                	lw	a5,0(sp)
10000382:	0111                	addi	sp,sp,4
10000384:	30200073          	mret

10000388 <TIMER1_Handler>:

ATTRIBUTE_ISR void TIMER1_Handler(void)
{
10000388:	1151                	addi	sp,sp,-12
1000038a:	c03e                	sw	a5,0(sp)
//	log_printf("timer 1 int \n");
	static uint8_t timer_gpio_test_falg =0;

	timer_gpio_test_falg ^=1;
1000038c:	200017b7          	lui	a5,0x20001
{
10000390:	c23a                	sw	a4,4(sp)
	timer_gpio_test_falg ^=1;
10000392:	52478793          	addi	a5,a5,1316 # 20001524 <adv_rx_data_buf>
{
10000396:	c436                	sw	a3,8(sp)
	timer_gpio_test_falg ^=1;
10000398:	0307c683          	lbu	a3,48(a5)
1000039c:	0016c713          	xori	a4,a3,1
100003a0:	02e78823          	sb	a4,48(a5)
 * 
 * @note This is atomic operation that preserves other pins' states
 */
void gpio_write(uint32_t gpio_bits,uint8_t state)
{
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | gpio_bits) : (GPIO_INOUT->GPIO_O & ~gpio_bits);
100003a4:	4785                	li	a5,1
100003a6:	40010737          	lui	a4,0x40010
100003aa:	02f68063          	beq	a3,a5,100003ca <TIMER1_Handler+0x42>
100003ae:	433c                	lw	a5,64(a4)
100003b0:	0407e793          	ori	a5,a5,64
100003b4:	c33c                	sw	a5,64(a4)
100003b6:	410087b7          	lui	a5,0x41008
100003ba:	0207c783          	lbu	a5,32(a5) # 41008020 <__StackTop+0x21004020>
	gpio_write(1<<6, timer_gpio_test_falg);
	timerx_int_clear(TIMER1);
}
100003be:	46a2                	lw	a3,8(sp)
100003c0:	4712                	lw	a4,4(sp)
100003c2:	4782                	lw	a5,0(sp)
100003c4:	0131                	addi	sp,sp,12
100003c6:	30200073          	mret
100003ca:	433c                	lw	a5,64(a4)
100003cc:	fbf7f793          	andi	a5,a5,-65
100003d0:	b7d5                	j	100003b4 <TIMER1_Handler+0x2c>

100003d2 <TIMER2_Handler>:

ATTRIBUTE_ISR void TIMER2_Handler(void)
100003d2:	30200073          	mret

100003d6 <TIMER3_Handler>:
{

}

ATTRIBUTE_ISR void TIMER3_Handler(void)
100003d6:	30200073          	mret

100003da <TIMER4_Handler>:
{

}

ATTRIBUTE_ISR void TIMER4_Handler(void)
100003da:	30200073          	mret

100003de <TIMER5_Handler>:
{

}

ATTRIBUTE_ISR void TIMER5_Handler(void)
100003de:	30200073          	mret

100003e2 <TIMER6_Handler>:
{

}

ATTRIBUTE_ISR void TIMER6_Handler(void)
100003e2:	30200073          	mret

100003e6 <TIMER7_Handler>:
{

}

ATTRIBUTE_ISR void TIMER7_Handler(void)
100003e6:	30200073          	mret

100003ea <strlen>:
{
100003ea:	872a                	mv	a4,a0
    while(str[c++] != '\0');
100003ec:	4781                	li	a5,0
100003ee:	853e                	mv	a0,a5
100003f0:	0785                	addi	a5,a5,1
100003f2:	00f706b3          	add	a3,a4,a5
100003f6:	fff6c683          	lbu	a3,-1(a3)
100003fa:	faf5                	bnez	a3,100003ee <strlen+0x4>
}
100003fc:	8082                	ret

100003fe <puts>:
{
100003fe:	1161                	addi	sp,sp,-8
10000400:	c206                	sw	ra,4(sp)
10000402:	c022                	sw	s0,0(sp)
10000404:	842a                	mv	s0,a0
    uart_send(LOG_UART, (void *)str, strlen(str));
10000406:	37d5                	jal	100003ea <strlen>
10000408:	85aa                	mv	a1,a0
1000040a:	8522                	mv	a0,s0
1000040c:	39f1                	jal	100000e8 <uart_send.constprop.0>
    uart_send(LOG_UART, "\n", 1);
1000040e:	10002537          	lui	a0,0x10002
10000412:	6e850513          	addi	a0,a0,1768 # 100026e8 <memset+0x9c>
10000416:	4585                	li	a1,1
10000418:	39c1                	jal	100000e8 <uart_send.constprop.0>
}
1000041a:	4092                	lw	ra,4(sp)
1000041c:	4402                	lw	s0,0(sp)
1000041e:	4501                	li	a0,0
10000420:	0121                	addi	sp,sp,8
10000422:	8082                	ret

10000424 <main>:
 * @param 无
 * @return 程序执行状态，0表示正常
 * @note 程序入口点，初始化日志并调用RF测试函数
 */
int main(void)
{
10000424:	1141                	addi	sp,sp,-16
10000426:	c606                	sw	ra,12(sp)
10000428:	c422                	sw	s0,8(sp)
1000042a:	c226                	sw	s1,4(sp)
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
1000042c:	400107b7          	lui	a5,0x40010
10000430:	02800713          	li	a4,40
10000434:	20e78423          	sb	a4,520(a5) # 40010208 <__StackTop+0x2000c208>
10000438:	4725                	li	a4,9
1000043a:	20e784a3          	sb	a4,521(a5)
    SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = 1;
1000043e:	400006b7          	lui	a3,0x40000
10000442:	52dc                	lw	a5,36(a3)
10000444:	767d                	lui	a2,0xfffff
10000446:	3ff60613          	addi	a2,a2,1023 # fffff3ff <__StackTop+0xdfffb3ff>
1000044a:	8ff1                	and	a5,a5,a2
1000044c:	4007e793          	ori	a5,a5,1024
10000450:	d2dc                	sw	a5,36(a3)
	RESET_UART(uart_id);
10000452:	40000793          	li	a5,1024
10000456:	c69c                	sw	a5,8(a3)
10000458:	c002                	sw	zero,0(sp)
1000045a:	4782                	lw	a5,0(sp)
1000045c:	18f75063          	bge	a4,a5,100005dc <main+0x1b8>
10000460:	400006b7          	lui	a3,0x40000
10000464:	0006a423          	sw	zero,8(a3) # 40000008 <__StackTop+0x1fffc008>
    if( SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL == 2)
10000468:	52dc                	lw	a5,36(a3)
1000046a:	4709                	li	a4,2
1000046c:	83a9                	srli	a5,a5,0xa
1000046e:	8b8d                	andi	a5,a5,3
10000470:	16e79a63          	bne	a5,a4,100005e4 <main+0x1c0>
        return 48000000;
10000474:	02dc7737          	lui	a4,0x2dc7
10000478:	c0070713          	addi	a4,a4,-1024 # 2dc6c00 <__ROM_SIZE+0x2d86c00>
    if( SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL == 2)
1000047c:	52dc                	lw	a5,36(a3)
  \param [in]  priority  Priority to set.
 */
__STATIC_INLINE void csi_vic_set_prio(int32_t IRQn, uint32_t priority)
{
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
1000047e:	4621                	li	a2,8
    UARTx->LCR_b.DLAB = 1;
10000480:	410017b7          	lui	a5,0x41001
10000484:	00c7c683          	lbu	a3,12(a5) # 4100100c <__StackTop+0x20ffd00c>

#if(LOG_ENABLE)
	log_dbg_init();                           
	
	log_printf("SDK_VERSION:%x \n",SDK_VERSION);  
10000488:	65c1                	lui	a1,0x10
1000048a:	10002537          	lui	a0,0x10002
1000048e:	f806e693          	ori	a3,a3,-128
10000492:	00d78623          	sb	a3,12(a5)
    int divisor = ((get_uart_clk() / baudrate) >> 4);
10000496:	66f1                	lui	a3,0x1c
10000498:	20068693          	addi	a3,a3,512 # 1c200 <hal_clock.c.ca7aeef9+0x14a10>
1000049c:	02d75733          	divu	a4,a4,a3

    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
100004a0:	e08016b7          	lui	a3,0xe0801
100004a4:	10158593          	addi	a1,a1,257 # 10101 <hal_clock.c.ca7aeef9+0x8911>
100004a8:	6b850513          	addi	a0,a0,1720 # 100026b8 <memset+0x6c>
	uint64_t t_loop = 0;
100004ac:	4481                	li	s1,0
100004ae:	8311                	srli	a4,a4,0x4
    UARTx->DLL = divisor & 0xff;
100004b0:	0ff77713          	zext.b	a4,a4
100004b4:	00e78023          	sb	a4,0(a5)
    UARTx->DLH = (divisor >> 8) & 0xff;
100004b8:	00078223          	sb	zero,4(a5)
    UARTx->DLF = fract;
100004bc:	0c078023          	sb	zero,192(a5)
    UARTx->LCR_b.DLAB = 0;
100004c0:	00c7c703          	lbu	a4,12(a5)
100004c4:	07f77713          	andi	a4,a4,127
100004c8:	00e78623          	sb	a4,12(a5)
    UARTx->LCR &= (~LCR_PARITY_ENABLE);
100004cc:	00c7c703          	lbu	a4,12(a5)
100004d0:	0f777713          	andi	a4,a4,247
100004d4:	00e78623          	sb	a4,12(a5)
    UARTx->LCR |= LCR_WORD_SIZE_8;
100004d8:	00c7c703          	lbu	a4,12(a5)
100004dc:	00376713          	ori	a4,a4,3
100004e0:	00e78623          	sb	a4,12(a5)
    UARTx->LCR &= LCR_STOP_BIT1;
100004e4:	00c7c703          	lbu	a4,12(a5)
100004e8:	0fb77713          	andi	a4,a4,251
100004ec:	00e78623          	sb	a4,12(a5)
    UARTx->IER_b.ERBFI = 0;
100004f0:	0047c703          	lbu	a4,4(a5)
100004f4:	9b79                	andi	a4,a4,-2
100004f6:	00e78223          	sb	a4,4(a5)
    UARTx->IER_b.ETBEI = 0;
100004fa:	0047c703          	lbu	a4,4(a5)
100004fe:	9b75                	andi	a4,a4,-3
10000500:	00e78223          	sb	a4,4(a5)
    UARTx->FCR_b.FIFOE = 0x1;
10000504:	0087c703          	lbu	a4,8(a5)
10000508:	00176713          	ori	a4,a4,1
1000050c:	00e78423          	sb	a4,8(a5)
    UARTx->FCR_b.RT = 1;
10000510:	0087c703          	lbu	a4,8(a5)
10000514:	03f77713          	andi	a4,a4,63
10000518:	04076713          	ori	a4,a4,64
1000051c:	00e78423          	sb	a4,8(a5)
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
10000520:	e08007b7          	lui	a5,0xe0800
10000524:	43dc                	lw	a5,4(a5)
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000526:	0ff00713          	li	a4,255
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
1000052a:	83d5                	srli	a5,a5,0x15
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
1000052c:	8bbd                	andi	a5,a5,15
1000052e:	8e1d                	sub	a2,a2,a5
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10000530:	0636c783          	lbu	a5,99(a3) # e0801063 <__StackTop+0xc07fd063>
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000534:	00c71733          	sll	a4,a4,a2
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10000538:	fff74713          	not	a4,a4
1000053c:	8ff9                	and	a5,a5,a4
1000053e:	470d                	li	a4,3
10000540:	00c71733          	sll	a4,a4,a2
10000544:	8fd9                	or	a5,a5,a4
10000546:	0ff7f793          	zext.b	a5,a5
1000054a:	06f681a3          	sb	a5,99(a3)
    CLIC->CLICINT[IRQn].IE |= CLIC_INTIE_IE_Msk;
1000054e:	0616c783          	lbu	a5,97(a3)
10000552:	0017e793          	ori	a5,a5,1
10000556:	06f680a3          	sb	a5,97(a3)
	log_printf("SDK_VERSION:%x \n",SDK_VERSION);  
1000055a:	3e45                	jal	1000010a <log_printf>
	log_printf("SDK_DATE:%x \n",SDK_DATE);    
1000055c:	202605b7          	lui	a1,0x20260
10000560:	10002537          	lui	a0,0x10002
10000564:	61758593          	addi	a1,a1,1559 # 20260617 <__StackTop+0x25c617>
10000568:	6cc50513          	addi	a0,a0,1740 # 100026cc <memset+0x80>
1000056c:	3e79                	jal	1000010a <log_printf>
	rf_2g4_init();                            
1000056e:	7b3010ef          	jal	10002520 <rf_2g4_init>
	rf_2g4_set_tx_power(0);                   
10000572:	4501                	li	a0,0
10000574:	775010ef          	jal	100024e8 <rf_2g4_set_tx_power>
	rf_2g4_rx_data(rf_2g4_rx_data_buf,MAX_RF_LENGTH,rf_channel);  
10000578:	20001537          	lui	a0,0x20001
1000057c:	4601                	li	a2,0
1000057e:	02700593          	li	a1,39
10000582:	71450513          	addi	a0,a0,1812 # 20001714 <rf_2g4_rx_data_buf>
10000586:	64f010ef          	jal	100023d4 <rf_2g4_rx_data>
		WDT_FEED();                            
1000058a:	400007b7          	lui	a5,0x40000
1000058e:	0d800713          	li	a4,216
10000592:	10e7a023          	sw	a4,256(a5) # 40000100 <__StackTop+0x1fffc100>

void hal_clock_time_run(void)
{
	static uint32_t pre_tick = 0;

	uint32_t cur_tick = REG_RD(0x42000104);// (SYS_CTRL->AON_RTC);
10000596:	420007b7          	lui	a5,0x42000
1000059a:	1047a683          	lw	a3,260(a5) # 42000104 <__StackTop+0x21ffc104>
	
	if(cur_tick >= pre_tick)
1000059e:	200017b7          	lui	a5,0x20001
100005a2:	52478793          	addi	a5,a5,1316 # 20001524 <adv_rx_data_buf>
100005a6:	57d8                	lw	a4,44(a5)
100005a8:	5790                	lw	a2,40(a5)
100005aa:	9736                	add	a4,a4,a3
100005ac:	8f11                	sub	a4,a4,a2
		_u32_tick += (cur_tick - pre_tick);
		pre_tick = cur_tick;
	}
	else
	{
		_u32_tick += ( 0xFFFFFFFF- pre_tick + cur_tick);
100005ae:	fff70413          	addi	s0,a4,-1
	if(cur_tick >= pre_tick)
100005b2:	00c6e363          	bltu	a3,a2,100005b8 <main+0x194>
		_u32_tick += (cur_tick - pre_tick);
100005b6:	843a                	mv	s0,a4
100005b8:	d7c0                	sw	s0,44(a5)
		pre_tick = cur_tick;
100005ba:	d794                	sw	a3,40(a5)
	if(tick_temp >= ref)
100005bc:	02946963          	bltu	s0,s1,100005ee <main+0x1ca>
		ret = ((tick_temp - ref) > span_us); 
100005c0:	40940733          	sub	a4,s0,s1
		if (hal_clock_time_exceed(t_loop, 1000 * 1000))  
100005c4:	02e46b63          	bltu	s0,a4,100005fa <main+0x1d6>
100005c8:	000f47b7          	lui	a5,0xf4
100005cc:	24078793          	addi	a5,a5,576 # f4240 <__ROM_SIZE+0xb4240>
100005d0:	02e7e563          	bltu	a5,a4,100005fa <main+0x1d6>
		rf_2g4_rx_start(rf_channel);           
100005d4:	4501                	li	a0,0
100005d6:	6e5010ef          	jal	100024ba <rf_2g4_rx_start>
		WDT_FEED();                            
100005da:	bf45                	j	1000058a <main+0x166>
	RESET_UART(uart_id);
100005dc:	4782                	lw	a5,0(sp)
100005de:	0785                	addi	a5,a5,1
100005e0:	c03e                	sw	a5,0(sp)
100005e2:	bda5                	j	1000045a <main+0x36>
        return 24000000;
100005e4:	016e3737          	lui	a4,0x16e3
100005e8:	60070713          	addi	a4,a4,1536 # 16e3600 <__ROM_SIZE+0x16a3600>
100005ec:	bd41                	j	1000047c <main+0x58>
		ret = ((0xFFFFFFFF - ref + tick_temp) > span_us);
100005ee:	fff4c793          	not	a5,s1
100005f2:	00878733          	add	a4,a5,s0
		if (hal_clock_time_exceed(t_loop, 1000 * 1000))  
100005f6:	fcf779e3          	bgeu	a4,a5,100005c8 <main+0x1a4>
			log_printf("rx loop\n");
100005fa:	10002537          	lui	a0,0x10002
100005fe:	6dc50513          	addi	a0,a0,1756 # 100026dc <memset+0x90>
10000602:	3621                	jal	1000010a <log_printf>
			t_loop = hal_clock_get_system_tick();  
10000604:	84a2                	mv	s1,s0
10000606:	b7f9                	j	100005d4 <main+0x1b0>

10000608 <Default_Handler>:
10000608:	400007b7          	lui	a5,0x40000
1000060c:	0f800713          	li	a4,248
10000610:	10e7a023          	sw	a4,256(a5) # 40000100 <__StackTop+0x1fffc100>
10000614:	a001                	j	10000614 <Default_Handler+0xc>

10000616 <clic_init>:
10000616:	e0800737          	lui	a4,0xe0800
1000061a:	435c                	lw	a5,4(a4)
1000061c:	83d1                	srli	a5,a5,0x14
1000061e:	8bf9                	andi	a5,a5,30
10000620:	00f70023          	sb	a5,0(a4) # e0800000 <__StackTop+0xc07fc000>
10000624:	4701                	li	a4,0
10000626:	e0800537          	lui	a0,0xe0800
1000062a:	6585                	lui	a1,0x1
1000062c:	4685                	li	a3,1
1000062e:	03000613          	li	a2,48
10000632:	00271793          	slli	a5,a4,0x2
10000636:	97aa                	add	a5,a5,a0
10000638:	97ae                	add	a5,a5,a1
1000063a:	00d78023          	sb	a3,0(a5)
1000063e:	000780a3          	sb	zero,1(a5)
10000642:	00d78123          	sb	a3,2(a5)
10000646:	0705                	addi	a4,a4,1
10000648:	fec715e3          	bne	a4,a2,10000632 <clic_init+0x1c>
1000064c:	8082                	ret

1000064e <t1100_rom_init>:
1000064e:	8082                	ret

10000650 <ram_init>:
10000650:	1171                	addi	sp,sp,-4
10000652:	c006                	sw	ra,0(sp)
10000654:	10002737          	lui	a4,0x10002
10000658:	76470713          	addi	a4,a4,1892 # 10002764 <__exidx_end>
1000065c:	100027b7          	lui	a5,0x10002
10000660:	77078793          	addi	a5,a5,1904 # 10002770 <__copy_table_end__>
10000664:	86ba                	mv	a3,a4
10000666:	853e                	mv	a0,a5
10000668:	04f76563          	bltu	a4,a5,100006b2 <ram_init+0x62>
1000066c:	10002737          	lui	a4,0x10002
10000670:	77070713          	addi	a4,a4,1904 # 10002770 <__copy_table_end__>
10000674:	100027b7          	lui	a5,0x10002
10000678:	77878793          	addi	a5,a5,1912 # 10002778 <__etext>
1000067c:	06f77063          	bgeu	a4,a5,100006dc <ram_init+0x8c>
10000680:	86ba                	mv	a3,a4
10000682:	100025b7          	lui	a1,0x10002
10000686:	77758593          	addi	a1,a1,1911 # 10002777 <__copy_table_end__+0x7>
1000068a:	8d99                	sub	a1,a1,a4
1000068c:	99e1                	andi	a1,a1,-8
1000068e:	05a1                	addi	a1,a1,8
10000690:	95ba                	add	a1,a1,a4
10000692:	a089                	j	100006d4 <ram_init+0x84>
10000694:	00279613          	slli	a2,a5,0x2
10000698:	4298                	lw	a4,0(a3)
1000069a:	9732                	add	a4,a4,a2
1000069c:	430c                	lw	a1,0(a4)
1000069e:	42d8                	lw	a4,4(a3)
100006a0:	9732                	add	a4,a4,a2
100006a2:	c30c                	sw	a1,0(a4)
100006a4:	0785                	addi	a5,a5,1
100006a6:	4698                	lw	a4,8(a3)
100006a8:	fee7e6e3          	bltu	a5,a4,10000694 <ram_init+0x44>
100006ac:	06b1                	addi	a3,a3,12
100006ae:	faa6ffe3          	bgeu	a3,a0,1000066c <ram_init+0x1c>
100006b2:	4698                	lw	a4,8(a3)
100006b4:	4781                	li	a5,0
100006b6:	ff79                	bnez	a4,10000694 <ram_init+0x44>
100006b8:	bfd5                	j	100006ac <ram_init+0x5c>
100006ba:	4298                	lw	a4,0(a3)
100006bc:	00279613          	slli	a2,a5,0x2
100006c0:	9732                	add	a4,a4,a2
100006c2:	00072023          	sw	zero,0(a4)
100006c6:	0785                	addi	a5,a5,1
100006c8:	42d8                	lw	a4,4(a3)
100006ca:	fee7e8e3          	bltu	a5,a4,100006ba <ram_init+0x6a>
100006ce:	06a1                	addi	a3,a3,8
100006d0:	00b68663          	beq	a3,a1,100006dc <ram_init+0x8c>
100006d4:	42d8                	lw	a4,4(a3)
100006d6:	4781                	li	a5,0
100006d8:	f36d                	bnez	a4,100006ba <ram_init+0x6a>
100006da:	bfd5                	j	100006ce <ram_init+0x7e>
100006dc:	3f8d                	jal	1000064e <t1100_rom_init>
100006de:	4082                	lw	ra,0(sp)
100006e0:	0111                	addi	sp,sp,4
100006e2:	8082                	ret

100006e4 <sys_entry>:
100006e4:	400007b7          	lui	a5,0x40000
100006e8:	4398                	lw	a4,0(a5)
100006ea:	6785                	lui	a5,0x1
100006ec:	10178793          	addi	a5,a5,257 # 1101 <app_isr.c.a04e5940+0xd9>
100006f0:	00f70363          	beq	a4,a5,100006f6 <sys_entry+0x12>
100006f4:	8082                	ret
100006f6:	1141                	addi	sp,sp,-16
100006f8:	c606                	sw	ra,12(sp)
100006fa:	c422                	sw	s0,8(sp)
100006fc:	c226                	sw	s1,4(sp)
100006fe:	3f89                	jal	10000650 <ram_init>
10000700:	3f19                	jal	10000616 <clic_init>
10000702:	40080437          	lui	s0,0x40080
10000706:	4785                	li	a5,1
10000708:	c83c                	sw	a5,80(s0)
1000070a:	42000737          	lui	a4,0x42000
1000070e:	6785                	lui	a5,0x1
10000710:	70178793          	addi	a5,a5,1793 # 1701 <driver_gpio.c.69701eba+0x54c>
10000714:	10f72023          	sw	a5,256(a4) # 42000100 <__StackTop+0x21ffc100>
10000718:	2051                	jal	1000079c <otp_load_cfg>
1000071a:	218d                	jal	10000b7c <otp_apply_cfg>
1000071c:	13c010ef          	jal	10001858 <PMU_OnChip_Init>
10000720:	400004b7          	lui	s1,0x40000
10000724:	50dc                	lw	a5,36(s1)
10000726:	001007b7          	lui	a5,0x100
1000072a:	40078793          	addi	a5,a5,1024 # 100400 <__ROM_SIZE+0xc0400>
1000072e:	d0dc                	sw	a5,36(s1)
10000730:	42002737          	lui	a4,0x42002
10000734:	431c                	lw	a5,0(a4)
10000736:	9bf5                	andi	a5,a5,-3
10000738:	c31c                	sw	a5,0(a4)
1000073a:	11042783          	lw	a5,272(s0) # 40080110 <__StackTop+0x2007c110>
1000073e:	6721                	lui	a4,0x8
10000740:	80070713          	addi	a4,a4,-2048 # 7800 <hal_clock.c.ca7aeef9+0x10>
10000744:	8fd9                	or	a5,a5,a4
10000746:	10f42823          	sw	a5,272(s0)
1000074a:	00fcd537          	lui	a0,0xfcd
1000074e:	bff50513          	addi	a0,a0,-1025 # fccbff <__ROM_SIZE+0xf8cbff>
10000752:	10000097          	auipc	ra,0x10000
10000756:	ef0080e7          	jalr	-272(ra) # 20000642 <poweron_unused_gpio_mask_parse_and_set>
1000075a:	12044783          	lbu	a5,288(s0)
1000075e:	0047e793          	ori	a5,a5,4
10000762:	12f40023          	sb	a5,288(s0)
10000766:	40000793          	li	a5,1024
1000076a:	c49c                	sw	a5,8(s1)
1000076c:	c002                	sw	zero,0(sp)
1000076e:	4702                	lw	a4,0(sp)
10000770:	47a5                	li	a5,9
10000772:	00e7c963          	blt	a5,a4,10000784 <sys_entry+0xa0>
10000776:	873e                	mv	a4,a5
10000778:	4782                	lw	a5,0(sp)
1000077a:	0785                	addi	a5,a5,1
1000077c:	c03e                	sw	a5,0(sp)
1000077e:	4782                	lw	a5,0(sp)
10000780:	fef75ce3          	bge	a4,a5,10000778 <sys_entry+0x94>
10000784:	400007b7          	lui	a5,0x40000
10000788:	0007a423          	sw	zero,8(a5) # 40000008 <__StackTop+0x1fffc008>
1000078c:	300467f3          	csrrsi	a5,mstatus,8
10000790:	3951                	jal	10000424 <main>
10000792:	40b2                	lw	ra,12(sp)
10000794:	4422                	lw	s0,8(sp)
10000796:	4492                	lw	s1,4(sp)
10000798:	0141                	addi	sp,sp,16
1000079a:	8082                	ret

1000079c <otp_load_cfg>:
1000079c:	1f8046b7          	lui	a3,0x1f804
100007a0:	f3068713          	addi	a4,a3,-208 # 1f803f30 <__etext+0xf8017b8>
100007a4:	200017b7          	lui	a5,0x20001
100007a8:	56078793          	addi	a5,a5,1376 # 20001560 <g_otp_cfg>
100007ac:	f7868693          	addi	a3,a3,-136
100007b0:	00072383          	lw	t2,0(a4)
100007b4:	00472283          	lw	t0,4(a4)
100007b8:	00872303          	lw	t1,8(a4)
100007bc:	4748                	lw	a0,12(a4)
100007be:	4b0c                	lw	a1,16(a4)
100007c0:	4b50                	lw	a2,20(a4)
100007c2:	0077a023          	sw	t2,0(a5)
100007c6:	0057a223          	sw	t0,4(a5)
100007ca:	0067a423          	sw	t1,8(a5)
100007ce:	c7c8                	sw	a0,12(a5)
100007d0:	cb8c                	sw	a1,16(a5)
100007d2:	cbd0                	sw	a2,20(a5)
100007d4:	0761                	addi	a4,a4,24
100007d6:	07e1                	addi	a5,a5,24
100007d8:	fcd71ce3          	bne	a4,a3,100007b0 <otp_load_cfg+0x14>
100007dc:	200017b7          	lui	a5,0x20001
100007e0:	5607c703          	lbu	a4,1376(a5) # 20001560 <g_otp_cfg>
100007e4:	0ff00793          	li	a5,255
100007e8:	00f71d63          	bne	a4,a5,10000802 <otp_load_cfg+0x66>
100007ec:	20001737          	lui	a4,0x20001
100007f0:	56070713          	addi	a4,a4,1376 # 20001560 <g_otp_cfg>
100007f4:	00074783          	lbu	a5,0(a4)
100007f8:	9bc1                	andi	a5,a5,-16
100007fa:	00a7e793          	ori	a5,a5,10
100007fe:	00f70023          	sb	a5,0(a4)
10000802:	200017b7          	lui	a5,0x20001
10000806:	5627c703          	lbu	a4,1378(a5) # 20001562 <g_otp_cfg+0x2>
1000080a:	0ff00793          	li	a5,255
1000080e:	10f70f63          	beq	a4,a5,1000092c <otp_load_cfg+0x190>
10000812:	200017b7          	lui	a5,0x20001
10000816:	5647d703          	lhu	a4,1380(a5) # 20001564 <g_otp_cfg+0x4>
1000081a:	67c1                	lui	a5,0x10
1000081c:	17fd                	addi	a5,a5,-1 # ffff <hal_clock.c.ca7aeef9+0x880f>
1000081e:	12f70363          	beq	a4,a5,10000944 <otp_load_cfg+0x1a8>
10000822:	200017b7          	lui	a5,0x20001
10000826:	5667d703          	lhu	a4,1382(a5) # 20001566 <g_otp_cfg+0x6>
1000082a:	67c1                	lui	a5,0x10
1000082c:	17fd                	addi	a5,a5,-1 # ffff <hal_clock.c.ca7aeef9+0x880f>
1000082e:	12f70263          	beq	a4,a5,10000952 <otp_load_cfg+0x1b6>
10000832:	200017b7          	lui	a5,0x20001
10000836:	5687d703          	lhu	a4,1384(a5) # 20001568 <g_otp_cfg+0x8>
1000083a:	67c1                	lui	a5,0x10
1000083c:	17fd                	addi	a5,a5,-1 # ffff <hal_clock.c.ca7aeef9+0x880f>
1000083e:	12f70163          	beq	a4,a5,10000960 <otp_load_cfg+0x1c4>
10000842:	200017b7          	lui	a5,0x20001
10000846:	56c7a703          	lw	a4,1388(a5) # 2000156c <g_otp_cfg+0xc>
1000084a:	57fd                	li	a5,-1
1000084c:	12f70763          	beq	a4,a5,1000097a <otp_load_cfg+0x1de>
10000850:	200017b7          	lui	a5,0x20001
10000854:	5707a703          	lw	a4,1392(a5) # 20001570 <g_otp_cfg+0x10>
10000858:	57fd                	li	a5,-1
1000085a:	14f70263          	beq	a4,a5,1000099e <otp_load_cfg+0x202>
1000085e:	200017b7          	lui	a5,0x20001
10000862:	5747a703          	lw	a4,1396(a5) # 20001574 <g_otp_cfg+0x14>
10000866:	57fd                	li	a5,-1
10000868:	14f70d63          	beq	a4,a5,100009c2 <otp_load_cfg+0x226>
1000086c:	200017b7          	lui	a5,0x20001
10000870:	5787a703          	lw	a4,1400(a5) # 20001578 <g_otp_cfg+0x18>
10000874:	57fd                	li	a5,-1
10000876:	16f70863          	beq	a4,a5,100009e6 <otp_load_cfg+0x24a>
1000087a:	200017b7          	lui	a5,0x20001
1000087e:	57c7a703          	lw	a4,1404(a5) # 2000157c <g_otp_cfg+0x1c>
10000882:	57fd                	li	a5,-1
10000884:	18f70363          	beq	a4,a5,10000a0a <otp_load_cfg+0x26e>
10000888:	200017b7          	lui	a5,0x20001
1000088c:	5807a703          	lw	a4,1408(a5) # 20001580 <g_otp_cfg+0x20>
10000890:	57fd                	li	a5,-1
10000892:	18f70e63          	beq	a4,a5,10000a2e <otp_load_cfg+0x292>
10000896:	200017b7          	lui	a5,0x20001
1000089a:	5847a703          	lw	a4,1412(a5) # 20001584 <g_otp_cfg+0x24>
1000089e:	57fd                	li	a5,-1
100008a0:	1af70963          	beq	a4,a5,10000a52 <otp_load_cfg+0x2b6>
100008a4:	200017b7          	lui	a5,0x20001
100008a8:	5887a703          	lw	a4,1416(a5) # 20001588 <g_otp_cfg+0x28>
100008ac:	57fd                	li	a5,-1
100008ae:	1cf70663          	beq	a4,a5,10000a7a <otp_load_cfg+0x2de>
100008b2:	200017b7          	lui	a5,0x20001
100008b6:	58c7d703          	lhu	a4,1420(a5) # 2000158c <g_otp_cfg+0x2c>
100008ba:	67c1                	lui	a5,0x10
100008bc:	17fd                	addi	a5,a5,-1 # ffff <hal_clock.c.ca7aeef9+0x880f>
100008be:	1ef70063          	beq	a4,a5,10000a9e <otp_load_cfg+0x302>
100008c2:	200017b7          	lui	a5,0x20001
100008c6:	5907d703          	lhu	a4,1424(a5) # 20001590 <g_otp_cfg+0x30>
100008ca:	67c1                	lui	a5,0x10
100008cc:	17fd                	addi	a5,a5,-1 # ffff <hal_clock.c.ca7aeef9+0x880f>
100008ce:	1ef70363          	beq	a4,a5,10000ab4 <otp_load_cfg+0x318>
100008d2:	200017b7          	lui	a5,0x20001
100008d6:	5927d703          	lhu	a4,1426(a5) # 20001592 <g_otp_cfg+0x32>
100008da:	67c1                	lui	a5,0x10
100008dc:	17fd                	addi	a5,a5,-1 # ffff <hal_clock.c.ca7aeef9+0x880f>
100008de:	1ef70663          	beq	a4,a5,10000aca <otp_load_cfg+0x32e>
100008e2:	200017b7          	lui	a5,0x20001
100008e6:	5947d703          	lhu	a4,1428(a5) # 20001594 <g_otp_cfg+0x34>
100008ea:	67c1                	lui	a5,0x10
100008ec:	17fd                	addi	a5,a5,-1 # ffff <hal_clock.c.ca7aeef9+0x880f>
100008ee:	1ef70963          	beq	a4,a5,10000ae0 <otp_load_cfg+0x344>
100008f2:	200017b7          	lui	a5,0x20001
100008f6:	5987a703          	lw	a4,1432(a5) # 20001598 <g_otp_cfg+0x38>
100008fa:	57fd                	li	a5,-1
100008fc:	1ef70f63          	beq	a4,a5,10000afa <otp_load_cfg+0x35e>
10000900:	200017b7          	lui	a5,0x20001
10000904:	59c7a703          	lw	a4,1436(a5) # 2000159c <g_otp_cfg+0x3c>
10000908:	57fd                	li	a5,-1
1000090a:	20f70463          	beq	a4,a5,10000b12 <otp_load_cfg+0x376>
1000090e:	200017b7          	lui	a5,0x20001
10000912:	5a07a703          	lw	a4,1440(a5) # 200015a0 <g_otp_cfg+0x40>
10000916:	57fd                	li	a5,-1
10000918:	20f70c63          	beq	a4,a5,10000b30 <otp_load_cfg+0x394>
1000091c:	200017b7          	lui	a5,0x20001
10000920:	5a47a703          	lw	a4,1444(a5) # 200015a4 <g_otp_cfg+0x44>
10000924:	57fd                	li	a5,-1
10000926:	22f70963          	beq	a4,a5,10000b58 <otp_load_cfg+0x3bc>
1000092a:	8082                	ret
1000092c:	20001737          	lui	a4,0x20001
10000930:	56070713          	addi	a4,a4,1376 # 20001560 <g_otp_cfg>
10000934:	00274783          	lbu	a5,2(a4)
10000938:	9bc1                	andi	a5,a5,-16
1000093a:	0037e793          	ori	a5,a5,3
1000093e:	00f70123          	sb	a5,2(a4)
10000942:	bdc1                	j	10000812 <otp_load_cfg+0x76>
10000944:	200017b7          	lui	a5,0x20001
10000948:	f8d00713          	li	a4,-115
1000094c:	56e78223          	sb	a4,1380(a5) # 20001564 <g_otp_cfg+0x4>
10000950:	bdc9                	j	10000822 <otp_load_cfg+0x86>
10000952:	200017b7          	lui	a5,0x20001
10000956:	fb700713          	li	a4,-73
1000095a:	56e78323          	sb	a4,1382(a5) # 20001566 <g_otp_cfg+0x6>
1000095e:	bdd1                	j	10000832 <otp_load_cfg+0x96>
10000960:	20001737          	lui	a4,0x20001
10000964:	56070713          	addi	a4,a4,1376 # 20001560 <g_otp_cfg>
10000968:	00875783          	lhu	a5,8(a4)
1000096c:	c007f793          	andi	a5,a5,-1024
10000970:	1407e793          	ori	a5,a5,320
10000974:	00f71423          	sh	a5,8(a4)
10000978:	b5e9                	j	10000842 <otp_load_cfg+0xa6>
1000097a:	20001737          	lui	a4,0x20001
1000097e:	56070713          	addi	a4,a4,1376 # 20001560 <g_otp_cfg>
10000982:	475c                	lw	a5,12(a4)
10000984:	76fd                	lui	a3,0xfffff
10000986:	8ff5                	and	a5,a5,a3
10000988:	2587e793          	ori	a5,a5,600
1000098c:	fc0106b7          	lui	a3,0xfc010
10000990:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000992:	8ff5                	and	a5,a5,a3
10000994:	02ab06b7          	lui	a3,0x2ab0
10000998:	8fd5                	or	a5,a5,a3
1000099a:	c75c                	sw	a5,12(a4)
1000099c:	bd55                	j	10000850 <otp_load_cfg+0xb4>
1000099e:	20001737          	lui	a4,0x20001
100009a2:	56070713          	addi	a4,a4,1376 # 20001560 <g_otp_cfg>
100009a6:	4b1c                	lw	a5,16(a4)
100009a8:	76fd                	lui	a3,0xfffff
100009aa:	8ff5                	and	a5,a5,a3
100009ac:	0c87e793          	ori	a5,a5,200
100009b0:	fc0106b7          	lui	a3,0xfc010
100009b4:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
100009b6:	8ff5                	and	a5,a5,a3
100009b8:	00e406b7          	lui	a3,0xe40
100009bc:	8fd5                	or	a5,a5,a3
100009be:	cb1c                	sw	a5,16(a4)
100009c0:	bd79                	j	1000085e <otp_load_cfg+0xc2>
100009c2:	20001737          	lui	a4,0x20001
100009c6:	56070713          	addi	a4,a4,1376 # 20001560 <g_otp_cfg>
100009ca:	4b5c                	lw	a5,20(a4)
100009cc:	76fd                	lui	a3,0xfffff
100009ce:	8ff5                	and	a5,a5,a3
100009d0:	4b07e793          	ori	a5,a5,1200
100009d4:	fc0106b7          	lui	a3,0xfc010
100009d8:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
100009da:	8ff5                	and	a5,a5,a3
100009dc:	02ab06b7          	lui	a3,0x2ab0
100009e0:	8fd5                	or	a5,a5,a3
100009e2:	cb5c                	sw	a5,20(a4)
100009e4:	b561                	j	1000086c <otp_load_cfg+0xd0>
100009e6:	20001737          	lui	a4,0x20001
100009ea:	56070713          	addi	a4,a4,1376 # 20001560 <g_otp_cfg>
100009ee:	4f1c                	lw	a5,24(a4)
100009f0:	76fd                	lui	a3,0xfffff
100009f2:	8ff5                	and	a5,a5,a3
100009f4:	1907e793          	ori	a5,a5,400
100009f8:	fc0106b7          	lui	a3,0xfc010
100009fc:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
100009fe:	8ff5                	and	a5,a5,a3
10000a00:	00e406b7          	lui	a3,0xe40
10000a04:	8fd5                	or	a5,a5,a3
10000a06:	cf1c                	sw	a5,24(a4)
10000a08:	bd8d                	j	1000087a <otp_load_cfg+0xde>
10000a0a:	20001737          	lui	a4,0x20001
10000a0e:	56070713          	addi	a4,a4,1376 # 20001560 <g_otp_cfg>
10000a12:	4f5c                	lw	a5,28(a4)
10000a14:	76fd                	lui	a3,0xfffff
10000a16:	8ff5                	and	a5,a5,a3
10000a18:	7087e793          	ori	a5,a5,1800
10000a1c:	fc0106b7          	lui	a3,0xfc010
10000a20:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000a22:	8ff5                	and	a5,a5,a3
10000a24:	02ab06b7          	lui	a3,0x2ab0
10000a28:	8fd5                	or	a5,a5,a3
10000a2a:	cf5c                	sw	a5,28(a4)
10000a2c:	bdb1                	j	10000888 <otp_load_cfg+0xec>
10000a2e:	20001737          	lui	a4,0x20001
10000a32:	56070713          	addi	a4,a4,1376 # 20001560 <g_otp_cfg>
10000a36:	531c                	lw	a5,32(a4)
10000a38:	76fd                	lui	a3,0xfffff
10000a3a:	8ff5                	and	a5,a5,a3
10000a3c:	2587e793          	ori	a5,a5,600
10000a40:	fc0106b7          	lui	a3,0xfc010
10000a44:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000a46:	8ff5                	and	a5,a5,a3
10000a48:	00e406b7          	lui	a3,0xe40
10000a4c:	8fd5                	or	a5,a5,a3
10000a4e:	d31c                	sw	a5,32(a4)
10000a50:	b599                	j	10000896 <otp_load_cfg+0xfa>
10000a52:	20001737          	lui	a4,0x20001
10000a56:	56070713          	addi	a4,a4,1376 # 20001560 <g_otp_cfg>
10000a5a:	535c                	lw	a5,36(a4)
10000a5c:	76fd                	lui	a3,0xfffff
10000a5e:	8ff5                	and	a5,a5,a3
10000a60:	6685                	lui	a3,0x1
10000a62:	96068693          	addi	a3,a3,-1696 # 960 <main.c.84df597d+0x194>
10000a66:	8fd5                	or	a5,a5,a3
10000a68:	fc0106b7          	lui	a3,0xfc010
10000a6c:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000a6e:	8ff5                	and	a5,a5,a3
10000a70:	02ab06b7          	lui	a3,0x2ab0
10000a74:	8fd5                	or	a5,a5,a3
10000a76:	d35c                	sw	a5,36(a4)
10000a78:	b535                	j	100008a4 <otp_load_cfg+0x108>
10000a7a:	20001737          	lui	a4,0x20001
10000a7e:	56070713          	addi	a4,a4,1376 # 20001560 <g_otp_cfg>
10000a82:	571c                	lw	a5,40(a4)
10000a84:	76fd                	lui	a3,0xfffff
10000a86:	8ff5                	and	a5,a5,a3
10000a88:	3207e793          	ori	a5,a5,800
10000a8c:	fc0106b7          	lui	a3,0xfc010
10000a90:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000a92:	8ff5                	and	a5,a5,a3
10000a94:	00e406b7          	lui	a3,0xe40
10000a98:	8fd5                	or	a5,a5,a3
10000a9a:	d71c                	sw	a5,40(a4)
10000a9c:	bd19                	j	100008b2 <otp_load_cfg+0x116>
10000a9e:	200017b7          	lui	a5,0x20001
10000aa2:	56078793          	addi	a5,a5,1376 # 20001560 <g_otp_cfg>
10000aa6:	02c7d703          	lhu	a4,44(a5)
10000aaa:	3ff76713          	ori	a4,a4,1023
10000aae:	02e79623          	sh	a4,44(a5)
10000ab2:	bd01                	j	100008c2 <otp_load_cfg+0x126>
10000ab4:	200017b7          	lui	a5,0x20001
10000ab8:	56078793          	addi	a5,a5,1376 # 20001560 <g_otp_cfg>
10000abc:	0307d703          	lhu	a4,48(a5)
10000ac0:	76fd                	lui	a3,0xfffff
10000ac2:	8f75                	and	a4,a4,a3
10000ac4:	02e79823          	sh	a4,48(a5)
10000ac8:	b529                	j	100008d2 <otp_load_cfg+0x136>
10000aca:	200017b7          	lui	a5,0x20001
10000ace:	56078793          	addi	a5,a5,1376 # 20001560 <g_otp_cfg>
10000ad2:	0327d703          	lhu	a4,50(a5)
10000ad6:	76fd                	lui	a3,0xfffff
10000ad8:	8f75                	and	a4,a4,a3
10000ada:	02e79923          	sh	a4,50(a5)
10000ade:	b511                	j	100008e2 <otp_load_cfg+0x146>
10000ae0:	20001737          	lui	a4,0x20001
10000ae4:	56070713          	addi	a4,a4,1376 # 20001560 <g_otp_cfg>
10000ae8:	03475783          	lhu	a5,52(a4)
10000aec:	76fd                	lui	a3,0xfffff
10000aee:	8ff5                	and	a5,a5,a3
10000af0:	40c7e793          	ori	a5,a5,1036
10000af4:	02f71a23          	sh	a5,52(a4)
10000af8:	bbed                	j	100008f2 <otp_load_cfg+0x156>
10000afa:	20001737          	lui	a4,0x20001
10000afe:	56070713          	addi	a4,a4,1376 # 20001560 <g_otp_cfg>
10000b02:	5f1c                	lw	a5,56(a4)
10000b04:	800006b7          	lui	a3,0x80000
10000b08:	8ff5                	and	a5,a5,a3
10000b0a:	0357e793          	ori	a5,a5,53
10000b0e:	df1c                	sw	a5,56(a4)
10000b10:	bbc5                	j	10000900 <otp_load_cfg+0x164>
10000b12:	20001737          	lui	a4,0x20001
10000b16:	56070713          	addi	a4,a4,1376 # 20001560 <g_otp_cfg>
10000b1a:	5f5c                	lw	a5,60(a4)
10000b1c:	800006b7          	lui	a3,0x80000
10000b20:	8ff5                	and	a5,a5,a3
10000b22:	0003b6b7          	lui	a3,0x3b
10000b26:	98068693          	addi	a3,a3,-1664 # 3a980 <hal_clock.c.ca7aeef9+0x33190>
10000b2a:	8fd5                	or	a5,a5,a3
10000b2c:	df5c                	sw	a5,60(a4)
10000b2e:	b3c5                	j	1000090e <otp_load_cfg+0x172>
10000b30:	20001737          	lui	a4,0x20001
10000b34:	56070713          	addi	a4,a4,1376 # 20001560 <g_otp_cfg>
10000b38:	433c                	lw	a5,64(a4)
10000b3a:	76fd                	lui	a3,0xfffff
10000b3c:	8ff5                	and	a5,a5,a3
10000b3e:	6685                	lui	a3,0x1
10000b40:	bb868693          	addi	a3,a3,-1096 # bb8 <main.c.84df597d+0x3ec>
10000b44:	8fd5                	or	a5,a5,a3
10000b46:	fc0106b7          	lui	a3,0xfc010
10000b4a:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000b4c:	8ff5                	and	a5,a5,a3
10000b4e:	035506b7          	lui	a3,0x3550
10000b52:	8fd5                	or	a5,a5,a3
10000b54:	c33c                	sw	a5,64(a4)
10000b56:	b3d9                	j	1000091c <otp_load_cfg+0x180>
10000b58:	20001737          	lui	a4,0x20001
10000b5c:	56070713          	addi	a4,a4,1376 # 20001560 <g_otp_cfg>
10000b60:	437c                	lw	a5,68(a4)
10000b62:	76fd                	lui	a3,0xfffff
10000b64:	8ff5                	and	a5,a5,a3
10000b66:	7d07e793          	ori	a5,a5,2000
10000b6a:	fc0106b7          	lui	a3,0xfc010
10000b6e:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10000b70:	8ff5                	and	a5,a5,a3
10000b72:	023906b7          	lui	a3,0x2390
10000b76:	8fd5                	or	a5,a5,a3
10000b78:	c37c                	sw	a5,68(a4)
10000b7a:	8082                	ret

10000b7c <otp_apply_cfg>:
10000b7c:	400807b7          	lui	a5,0x40080
10000b80:	1047a603          	lw	a2,260(a5) # 40080104 <__StackTop+0x2007c104>
10000b84:	fffc4737          	lui	a4,0xfffc4
10000b88:	177d                	addi	a4,a4,-1 # fffc3fff <__StackTop+0xdffbffff>
10000b8a:	8e79                	and	a2,a2,a4
10000b8c:	20001737          	lui	a4,0x20001
10000b90:	56070713          	addi	a4,a4,1376 # 20001560 <g_otp_cfg>
10000b94:	00275683          	lhu	a3,2(a4)
10000b98:	8abd                	andi	a3,a3,15
10000b9a:	06ba                	slli	a3,a3,0xe
10000b9c:	8ed1                	or	a3,a3,a2
10000b9e:	10d7a223          	sw	a3,260(a5)
10000ba2:	1087a603          	lw	a2,264(a5)
10000ba6:	76c1                	lui	a3,0xffff0
10000ba8:	0ff68693          	addi	a3,a3,255 # ffff00ff <__StackTop+0xdffec0ff>
10000bac:	8e75                	and	a2,a2,a3
10000bae:	00474683          	lbu	a3,4(a4)
10000bb2:	06a2                	slli	a3,a3,0x8
10000bb4:	8ed1                	or	a3,a3,a2
10000bb6:	10d7a423          	sw	a3,264(a5)
10000bba:	10c7a603          	lw	a2,268(a5)
10000bbe:	76e1                	lui	a3,0xffff8
10000bc0:	07f68693          	addi	a3,a3,127 # ffff807f <__StackTop+0xdfff407f>
10000bc4:	8e75                	and	a2,a2,a3
10000bc6:	00674683          	lbu	a3,6(a4)
10000bca:	069e                	slli	a3,a3,0x7
10000bcc:	8ed1                	or	a3,a3,a2
10000bce:	10d7a623          	sw	a3,268(a5)
10000bd2:	1107a603          	lw	a2,272(a5)
10000bd6:	ff0406b7          	lui	a3,0xff040
10000bda:	16fd                	addi	a3,a3,-1 # ff03ffff <__StackTop+0xdf03bfff>
10000bdc:	8e75                	and	a2,a2,a3
10000bde:	5f14                	lw	a3,56(a4)
10000be0:	06ca                	slli	a3,a3,0x12
10000be2:	8ed1                	or	a3,a3,a2
10000be4:	10d7a823          	sw	a3,272(a5)
10000be8:	42002637          	lui	a2,0x42002
10000bec:	4614                	lw	a3,8(a2)
10000bee:	880007b7          	lui	a5,0x88000
10000bf2:	17fd                	addi	a5,a5,-1 # 87ffffff <__StackTop+0x67ffbfff>
10000bf4:	8efd                	and	a3,a3,a5
10000bf6:	431c                	lw	a5,0(a4)
10000bf8:	8bbd                	andi	a5,a5,15
10000bfa:	07ee                	slli	a5,a5,0x1b
10000bfc:	8fd5                	or	a5,a5,a3
10000bfe:	c61c                	sw	a5,8(a2)
10000c00:	8082                	ret

10000c02 <omw_clkcal_delayus>:
10000c02:	41f55793          	srai	a5,a0,0x1f
10000c06:	8bfd                	andi	a5,a5,31
10000c08:	97aa                	add	a5,a5,a0
10000c0a:	40000737          	lui	a4,0x40000
10000c0e:	0b072703          	lw	a4,176(a4) # 400000b0 <__StackTop+0x1fffc0b0>
10000c12:	8795                	srai	a5,a5,0x5
10000c14:	4689                	li	a3,2
10000c16:	00d7f363          	bgeu	a5,a3,10000c1c <omw_clkcal_delayus+0x1a>
10000c1a:	4789                	li	a5,2
10000c1c:	97ba                	add	a5,a5,a4
10000c1e:	400006b7          	lui	a3,0x40000
10000c22:	0b06a703          	lw	a4,176(a3) # 400000b0 <__StackTop+0x1fffc0b0>
10000c26:	fef76ee3          	bltu	a4,a5,10000c22 <omw_clkcal_delayus+0x20>
10000c2a:	8082                	ret

10000c2c <omw_clkcal_reset>:
10000c2c:	1151                	addi	sp,sp,-12
10000c2e:	c406                	sw	ra,8(sp)
10000c30:	c222                	sw	s0,4(sp)
10000c32:	40000437          	lui	s0,0x40000
10000c36:	07044783          	lbu	a5,112(s0) # 40000070 <__StackTop+0x1fffc070>
10000c3a:	0ff7f793          	zext.b	a5,a5
10000c3e:	0027e793          	ori	a5,a5,2
10000c42:	06f40823          	sb	a5,112(s0)
10000c46:	06400513          	li	a0,100
10000c4a:	3f65                	jal	10000c02 <omw_clkcal_delayus>
10000c4c:	07044783          	lbu	a5,112(s0)
10000c50:	0fd7f793          	andi	a5,a5,253
10000c54:	06f40823          	sb	a5,112(s0)
10000c58:	06400513          	li	a0,100
10000c5c:	375d                	jal	10000c02 <omw_clkcal_delayus>
10000c5e:	40a2                	lw	ra,8(sp)
10000c60:	4412                	lw	s0,4(sp)
10000c62:	0131                	addi	sp,sp,12
10000c64:	8082                	ret

10000c66 <omw_clkcal_init>:
10000c66:	40000737          	lui	a4,0x40000
10000c6a:	07074783          	lbu	a5,112(a4) # 40000070 <__StackTop+0x1fffc070>
10000c6e:	0fe7f793          	andi	a5,a5,254
10000c72:	068a                	slli	a3,a3,0x2
10000c74:	8edd                	or	a3,a3,a5
10000c76:	0ff6f693          	zext.b	a3,a3
10000c7a:	06d70823          	sb	a3,112(a4)
10000c7e:	ffd57713          	andi	a4,a0,-3
10000c82:	4785                	li	a5,1
10000c84:	00f70a63          	beq	a4,a5,10000c98 <omw_clkcal_init+0x32>
10000c88:	4785                	li	a5,1
10000c8a:	00a79533          	sll	a0,a5,a0
10000c8e:	0522                	slli	a0,a0,0x8
10000c90:	00b795b3          	sll	a1,a5,a1
10000c94:	8dc9                	or	a1,a1,a0
10000c96:	a039                	j	10000ca4 <omw_clkcal_init+0x3e>
10000c98:	00b795b3          	sll	a1,a5,a1
10000c9c:	05a2                	slli	a1,a1,0x8
10000c9e:	00a79533          	sll	a0,a5,a0
10000ca2:	8dc9                	or	a1,a1,a0
10000ca4:	05c2                	slli	a1,a1,0x10
10000ca6:	81c1                	srli	a1,a1,0x10
10000ca8:	400007b7          	lui	a5,0x40000
10000cac:	06b79a23          	sh	a1,116(a5) # 40000074 <__StackTop+0x1fffc074>
10000cb0:	dfb0                	sw	a2,120(a5)
10000cb2:	8082                	ret

10000cb4 <omw_clkcal_enable>:
10000cb4:	400007b7          	lui	a5,0x40000
10000cb8:	0707c703          	lbu	a4,112(a5) # 40000070 <__StackTop+0x1fffc070>
10000cbc:	0ff77713          	zext.b	a4,a4
10000cc0:	00176793          	ori	a5,a4,1
10000cc4:	e119                	bnez	a0,10000cca <omw_clkcal_enable+0x16>
10000cc6:	ffe77793          	andi	a5,a4,-2
10000cca:	0ff7f793          	zext.b	a5,a5
10000cce:	40000737          	lui	a4,0x40000
10000cd2:	06f70823          	sb	a5,112(a4) # 40000070 <__StackTop+0x1fffc070>
10000cd6:	8082                	ret

10000cd8 <omw_clkcal_calpol>:
10000cd8:	1151                	addi	sp,sp,-12
10000cda:	c406                	sw	ra,8(sp)
10000cdc:	4681                	li	a3,0
10000cde:	3761                	jal	10000c66 <omw_clkcal_init>
10000ce0:	37b1                	jal	10000c2c <omw_clkcal_reset>
10000ce2:	4505                	li	a0,1
10000ce4:	3fc1                	jal	10000cb4 <omw_clkcal_enable>
10000ce6:	40000737          	lui	a4,0x40000
10000cea:	07074783          	lbu	a5,112(a4) # 40000070 <__StackTop+0x1fffc070>
10000cee:	8bc1                	andi	a5,a5,16
10000cf0:	dfed                	beqz	a5,10000cea <omw_clkcal_calpol+0x12>
10000cf2:	400007b7          	lui	a5,0x40000
10000cf6:	5fe8                	lw	a0,124(a5)
10000cf8:	40a2                	lw	ra,8(sp)
10000cfa:	0131                	addi	sp,sp,12
10000cfc:	8082                	ret

10000cfe <omw_clkcal_rc24m_calibration>:
10000cfe:	1111                	addi	sp,sp,-28
10000d00:	cc06                	sw	ra,24(sp)
10000d02:	ca22                	sw	s0,20(sp)
10000d04:	c826                	sw	s1,16(sp)
10000d06:	400807b7          	lui	a5,0x40080
10000d0a:	1087a403          	lw	s0,264(a5) # 40080108 <__StackTop+0x2007c108>
10000d0e:	8421                	srai	s0,s0,0x8
10000d10:	0ff47413          	zext.b	s0,s0
10000d14:	0ff00493          	li	s1,255
10000d18:	c002                	sw	zero,0(sp)
10000d1a:	100007b7          	lui	a5,0x10000
10000d1e:	17fd                	addi	a5,a5,-1 # fffffff <__ROM_SIZE+0xffbffff>
10000d20:	c43e                	sw	a5,8(sp)
10000d22:	c63e                	sw	a5,12(sp)
10000d24:	fffc57b7          	lui	a5,0xfffc5
10000d28:	68078793          	addi	a5,a5,1664 # fffc5680 <__StackTop+0xdffc1680>
10000d2c:	c23e                	sw	a5,4(sp)
10000d2e:	a82d                	j	10000d68 <omw_clkcal_rc24m_calibration+0x6a>
10000d30:	4782                	lw	a5,0(sp)
10000d32:	40f40733          	sub	a4,s0,a5
10000d36:	01f75793          	srli	a5,a4,0x1f
10000d3a:	97ba                	add	a5,a5,a4
10000d3c:	8785                	srai	a5,a5,0x1
10000d3e:	84a2                	mv	s1,s0
10000d40:	8c1d                	sub	s0,s0,a5
10000d42:	c42a                	sw	a0,8(sp)
10000d44:	4782                	lw	a5,0(sp)
10000d46:	04f40663          	beq	s0,a5,10000d92 <omw_clkcal_rc24m_calibration+0x94>
10000d4a:	04940463          	beq	s0,s1,10000d92 <omw_clkcal_rc24m_calibration+0x94>
10000d4e:	400806b7          	lui	a3,0x40080
10000d52:	1086a783          	lw	a5,264(a3) # 40080108 <__StackTop+0x2007c108>
10000d56:	7741                	lui	a4,0xffff0
10000d58:	0ff70713          	addi	a4,a4,255 # ffff00ff <__StackTop+0xdffec0ff>
10000d5c:	8f7d                	and	a4,a4,a5
10000d5e:	00841793          	slli	a5,s0,0x8
10000d62:	8fd9                	or	a5,a5,a4
10000d64:	10f6a423          	sw	a5,264(a3)
10000d68:	0003b637          	lui	a2,0x3b
10000d6c:	98060613          	addi	a2,a2,-1664 # 3a980 <hal_clock.c.ca7aeef9+0x33190>
10000d70:	4585                	li	a1,1
10000d72:	450d                	li	a0,3
10000d74:	3795                	jal	10000cd8 <omw_clkcal_calpol>
10000d76:	4792                	lw	a5,4(sp)
10000d78:	953e                	add	a0,a0,a5
10000d7a:	faa04be3          	bgtz	a0,10000d30 <omw_clkcal_rc24m_calibration+0x32>
10000d7e:	40848733          	sub	a4,s1,s0
10000d82:	01f75793          	srli	a5,a4,0x1f
10000d86:	97ba                	add	a5,a5,a4
10000d88:	8785                	srai	a5,a5,0x1
10000d8a:	c022                	sw	s0,0(sp)
10000d8c:	943e                	add	s0,s0,a5
10000d8e:	c62a                	sw	a0,12(sp)
10000d90:	bf55                	j	10000d44 <omw_clkcal_rc24m_calibration+0x46>
10000d92:	4732                	lw	a4,12(sp)
10000d94:	41f75793          	srai	a5,a4,0x1f
10000d98:	8f3d                	xor	a4,a4,a5
10000d9a:	8f1d                	sub	a4,a4,a5
10000d9c:	47a2                	lw	a5,8(sp)
10000d9e:	41f7d693          	srai	a3,a5,0x1f
10000da2:	8fb5                	xor	a5,a5,a3
10000da4:	8f95                	sub	a5,a5,a3
10000da6:	00e7c363          	blt	a5,a4,10000dac <omw_clkcal_rc24m_calibration+0xae>
10000daa:	4482                	lw	s1,0(sp)
10000dac:	06800793          	li	a5,104
10000db0:	02f487b3          	mul	a5,s1,a5
10000db4:	6711                	lui	a4,0x4
10000db6:	51070713          	addi	a4,a4,1296 # 4510 <__RAM_SIZE+0x510>
10000dba:	97ba                	add	a5,a5,a4
10000dbc:	05a00713          	li	a4,90
10000dc0:	02e7c7b3          	div	a5,a5,a4
10000dc4:	f5678793          	addi	a5,a5,-170
10000dc8:	0ff00713          	li	a4,255
10000dcc:	00f75463          	bge	a4,a5,10000dd4 <omw_clkcal_rc24m_calibration+0xd6>
10000dd0:	0ff00793          	li	a5,255
10000dd4:	40080737          	lui	a4,0x40080
10000dd8:	10872703          	lw	a4,264(a4) # 40080108 <__StackTop+0x2007c108>
10000ddc:	0ff00693          	li	a3,255
10000de0:	0096d463          	bge	a3,s1,10000de8 <omw_clkcal_rc24m_calibration+0xea>
10000de4:	0ff00493          	li	s1,255
10000de8:	fff4c693          	not	a3,s1
10000dec:	86fd                	srai	a3,a3,0x1f
10000dee:	8cf5                	and	s1,s1,a3
10000df0:	04a2                	slli	s1,s1,0x8
10000df2:	ff0006b7          	lui	a3,0xff000
10000df6:	0ff68693          	addi	a3,a3,255 # ff0000ff <__StackTop+0xdeffc0ff>
10000dfa:	8f75                	and	a4,a4,a3
10000dfc:	8cd9                	or	s1,s1,a4
10000dfe:	fff7c713          	not	a4,a5
10000e02:	877d                	srai	a4,a4,0x1f
10000e04:	8ff9                	and	a5,a5,a4
10000e06:	07c2                	slli	a5,a5,0x10
10000e08:	8cdd                	or	s1,s1,a5
10000e0a:	400807b7          	lui	a5,0x40080
10000e0e:	1097a423          	sw	s1,264(a5) # 40080108 <__StackTop+0x2007c108>
10000e12:	4501                	li	a0,0
10000e14:	3545                	jal	10000cb4 <omw_clkcal_enable>
10000e16:	3d19                	jal	10000c2c <omw_clkcal_reset>
10000e18:	40e2                	lw	ra,24(sp)
10000e1a:	4452                	lw	s0,20(sp)
10000e1c:	44c2                	lw	s1,16(sp)
10000e1e:	0171                	addi	sp,sp,28
10000e20:	8082                	ret

10000e22 <omw_clkcal_rc32k_calibration>:
10000e22:	1111                	addi	sp,sp,-28
10000e24:	cc06                	sw	ra,24(sp)
10000e26:	ca22                	sw	s0,20(sp)
10000e28:	c826                	sw	s1,16(sp)
10000e2a:	400807b7          	lui	a5,0x40080
10000e2e:	10c7d403          	lhu	s0,268(a5) # 4008010c <__StackTop+0x2007c10c>
10000e32:	801d                	srli	s0,s0,0x7
10000e34:	0ff47413          	zext.b	s0,s0
10000e38:	0ff00793          	li	a5,255
10000e3c:	c03e                	sw	a5,0(sp)
10000e3e:	4481                	li	s1,0
10000e40:	100007b7          	lui	a5,0x10000
10000e44:	17fd                	addi	a5,a5,-1 # fffffff <__ROM_SIZE+0xffbffff>
10000e46:	c43e                	sw	a5,8(sp)
10000e48:	c63e                	sw	a5,12(sp)
10000e4a:	fffc57b7          	lui	a5,0xfffc5
10000e4e:	68078793          	addi	a5,a5,1664 # fffc5680 <__StackTop+0xdffc1680>
10000e52:	c23e                	sw	a5,4(sp)
10000e54:	a081                	j	10000e94 <omw_clkcal_rc32k_calibration+0x72>
10000e56:	40940733          	sub	a4,s0,s1
10000e5a:	01f75793          	srli	a5,a4,0x1f
10000e5e:	97ba                	add	a5,a5,a4
10000e60:	8785                	srai	a5,a5,0x1
10000e62:	c022                	sw	s0,0(sp)
10000e64:	8c1d                	sub	s0,s0,a5
10000e66:	c42a                	sw	a0,8(sp)
10000e68:	04940a63          	beq	s0,s1,10000ebc <omw_clkcal_rc32k_calibration+0x9a>
10000e6c:	4782                	lw	a5,0(sp)
10000e6e:	04f40763          	beq	s0,a5,10000ebc <omw_clkcal_rc32k_calibration+0x9a>
10000e72:	400806b7          	lui	a3,0x40080
10000e76:	10c6d783          	lhu	a5,268(a3) # 4008010c <__StackTop+0x2007c10c>
10000e7a:	07c2                	slli	a5,a5,0x10
10000e7c:	83c1                	srli	a5,a5,0x10
10000e7e:	7761                	lui	a4,0xffff8
10000e80:	07f70713          	addi	a4,a4,127 # ffff807f <__StackTop+0xdfff407f>
10000e84:	8f7d                	and	a4,a4,a5
10000e86:	00741793          	slli	a5,s0,0x7
10000e8a:	8fd9                	or	a5,a5,a4
10000e8c:	07c2                	slli	a5,a5,0x10
10000e8e:	83c1                	srli	a5,a5,0x10
10000e90:	10f69623          	sh	a5,268(a3)
10000e94:	14700613          	li	a2,327
10000e98:	4581                	li	a1,0
10000e9a:	450d                	li	a0,3
10000e9c:	3d35                	jal	10000cd8 <omw_clkcal_calpol>
10000e9e:	4792                	lw	a5,4(sp)
10000ea0:	953e                	add	a0,a0,a5
10000ea2:	faa04ae3          	bgtz	a0,10000e56 <omw_clkcal_rc32k_calibration+0x34>
10000ea6:	4782                	lw	a5,0(sp)
10000ea8:	40878733          	sub	a4,a5,s0
10000eac:	01f75793          	srli	a5,a4,0x1f
10000eb0:	97ba                	add	a5,a5,a4
10000eb2:	8785                	srai	a5,a5,0x1
10000eb4:	84a2                	mv	s1,s0
10000eb6:	943e                	add	s0,s0,a5
10000eb8:	c62a                	sw	a0,12(sp)
10000eba:	b77d                	j	10000e68 <omw_clkcal_rc32k_calibration+0x46>
10000ebc:	4732                	lw	a4,12(sp)
10000ebe:	41f75793          	srai	a5,a4,0x1f
10000ec2:	8f3d                	xor	a4,a4,a5
10000ec4:	8f1d                	sub	a4,a4,a5
10000ec6:	47a2                	lw	a5,8(sp)
10000ec8:	41f7d693          	srai	a3,a5,0x1f
10000ecc:	8fb5                	xor	a5,a5,a3
10000ece:	8f95                	sub	a5,a5,a3
10000ed0:	00e7c363          	blt	a5,a4,10000ed6 <omw_clkcal_rc32k_calibration+0xb4>
10000ed4:	c026                	sw	s1,0(sp)
10000ed6:	400806b7          	lui	a3,0x40080
10000eda:	10c6d783          	lhu	a5,268(a3) # 4008010c <__StackTop+0x2007c10c>
10000ede:	07c2                	slli	a5,a5,0x10
10000ee0:	83c1                	srli	a5,a5,0x10
10000ee2:	7761                	lui	a4,0xffff8
10000ee4:	07f70713          	addi	a4,a4,127 # ffff807f <__StackTop+0xdfff407f>
10000ee8:	8f7d                	and	a4,a4,a5
10000eea:	4782                	lw	a5,0(sp)
10000eec:	079e                	slli	a5,a5,0x7
10000eee:	8fd9                	or	a5,a5,a4
10000ef0:	07c2                	slli	a5,a5,0x10
10000ef2:	83c1                	srli	a5,a5,0x10
10000ef4:	10f69623          	sh	a5,268(a3)
10000ef8:	4501                	li	a0,0
10000efa:	3b6d                	jal	10000cb4 <omw_clkcal_enable>
10000efc:	3b05                	jal	10000c2c <omw_clkcal_reset>
10000efe:	40e2                	lw	ra,24(sp)
10000f00:	4452                	lw	s0,20(sp)
10000f02:	44c2                	lw	s1,16(sp)
10000f04:	0171                	addi	sp,sp,28
10000f06:	8082                	ret

10000f08 <cal_autolen_pkt_desc_offset>:
10000f08:	200017b7          	lui	a5,0x20001
10000f0c:	5a078423          	sb	zero,1448(a5) # 200015a8 <autolen_pkt_desc_offset>
10000f10:	200017b7          	lui	a5,0x20001
10000f14:	5d07c783          	lbu	a5,1488(a5) # 200015d0 <rf_2g4_mgr+0x1c>
10000f18:	cf9d                	beqz	a5,10000f56 <cal_autolen_pkt_desc_offset+0x4e>
10000f1a:	200017b7          	lui	a5,0x20001
10000f1e:	5d17c783          	lbu	a5,1489(a5) # 200015d1 <rf_2g4_mgr+0x1d>
10000f22:	c791                	beqz	a5,10000f2e <cal_autolen_pkt_desc_offset+0x26>
10000f24:	200017b7          	lui	a5,0x20001
10000f28:	4705                	li	a4,1
10000f2a:	5ae78423          	sb	a4,1448(a5) # 200015a8 <autolen_pkt_desc_offset>
10000f2e:	200017b7          	lui	a5,0x20001
10000f32:	5a878793          	addi	a5,a5,1448 # 200015a8 <autolen_pkt_desc_offset>
10000f36:	0007c703          	lbu	a4,0(a5)
10000f3a:	00170693          	addi	a3,a4,1
10000f3e:	00d78023          	sb	a3,0(a5)
10000f42:	200017b7          	lui	a5,0x20001
10000f46:	5d37c783          	lbu	a5,1491(a5) # 200015d3 <rf_2g4_mgr+0x1f>
10000f4a:	c791                	beqz	a5,10000f56 <cal_autolen_pkt_desc_offset+0x4e>
10000f4c:	0709                	addi	a4,a4,2
10000f4e:	200017b7          	lui	a5,0x20001
10000f52:	5ae78423          	sb	a4,1448(a5) # 200015a8 <autolen_pkt_desc_offset>
10000f56:	8082                	ret

10000f58 <RF_2G4_DescInit_Mode>:
10000f58:	200017b7          	lui	a5,0x20001
10000f5c:	6427c683          	lbu	a3,1602(a5) # 20001642 <rf_2g4_thld+0x2>
10000f60:	200017b7          	lui	a5,0x20001
10000f64:	69878793          	addi	a5,a5,1688 # 20001698 <rf_common_desc_modem_rx>
10000f68:	0af50563          	beq	a0,a5,10001012 <RF_2G4_DescInit_Mode+0xba>
10000f6c:	42002737          	lui	a4,0x42002
10000f70:	0c072783          	lw	a5,192(a4) # 420020c0 <__StackTop+0x21ffe0c0>
10000f74:	07f7f793          	andi	a5,a5,127
10000f78:	0cf72023          	sw	a5,192(a4)
10000f7c:	200017b7          	lui	a5,0x20001
10000f80:	5b67c783          	lbu	a5,1462(a5) # 200015b6 <rf_2g4_mgr+0x2>
10000f84:	4705                	li	a4,1
10000f86:	4645                	li	a2,17
10000f88:	0ae78f63          	beq	a5,a4,10001046 <RF_2G4_DescInit_Mode+0xee>
10000f8c:	4705                	li	a4,1
10000f8e:	02f77663          	bgeu	a4,a5,10000fba <RF_2G4_DescInit_Mode+0x62>
10000f92:	17f9                	addi	a5,a5,-2
10000f94:	0ff7f713          	zext.b	a4,a5
10000f98:	4585                	li	a1,1
10000f9a:	08000793          	li	a5,128
10000f9e:	02e5ea63          	bltu	a1,a4,10000fd2 <RF_2G4_DescInit_Mode+0x7a>
10000fa2:	200017b7          	lui	a5,0x20001
10000fa6:	69878793          	addi	a5,a5,1688 # 20001698 <rf_common_desc_modem_rx>
10000faa:	04f50e63          	beq	a0,a5,10001006 <RF_2G4_DescInit_Mode+0xae>
10000fae:	02400693          	li	a3,36
10000fb2:	08000793          	li	a5,128
10000fb6:	4655                	li	a2,21
10000fb8:	a829                	j	10000fd2 <RF_2G4_DescInit_Mode+0x7a>
10000fba:	200017b7          	lui	a5,0x20001
10000fbe:	69878793          	addi	a5,a5,1688 # 20001698 <rf_common_desc_modem_rx>
10000fc2:	04f50063          	beq	a0,a5,10001002 <RF_2G4_DescInit_Mode+0xaa>
10000fc6:	200017b7          	lui	a5,0x20001
10000fca:	6407c683          	lbu	a3,1600(a5) # 20001640 <rf_2g4_thld>
10000fce:	08000793          	li	a5,128
10000fd2:	42001737          	lui	a4,0x42001
10000fd6:	00470593          	addi	a1,a4,4 # 42001004 <__StackTop+0x21ffd004>
10000fda:	c10c                	sw	a1,0(a0)
10000fdc:	0642                	slli	a2,a2,0x10
10000fde:	6589                	lui	a1,0x2
10000fe0:	8e4d                	or	a2,a2,a1
10000fe2:	c150                	sw	a2,4(a0)
10000fe4:	08c70613          	addi	a2,a4,140
10000fe8:	c510                	sw	a2,8(a0)
10000fea:	06c2                	slli	a3,a3,0x10
10000fec:	8ecd                	or	a3,a3,a1
10000fee:	c554                	sw	a3,12(a0)
10000ff0:	05070713          	addi	a4,a4,80
10000ff4:	c918                	sw	a4,16(a0)
10000ff6:	07c2                	slli	a5,a5,0x10
10000ff8:	8fcd                	or	a5,a5,a1
10000ffa:	0087e793          	ori	a5,a5,8
10000ffe:	c95c                	sw	a5,20(a0)
10001000:	8082                	ret
10001002:	4605                	li	a2,1
10001004:	b7c9                	j	10000fc6 <RF_2G4_DescInit_Mode+0x6e>
10001006:	02400693          	li	a3,36
1000100a:	08000793          	li	a5,128
1000100e:	4615                	li	a2,5
10001010:	b7c9                	j	10000fd2 <RF_2G4_DescInit_Mode+0x7a>
10001012:	42002737          	lui	a4,0x42002
10001016:	0c072783          	lw	a5,192(a4) # 420020c0 <__StackTop+0x21ffe0c0>
1000101a:	07f7f793          	andi	a5,a5,127
1000101e:	0cf72023          	sw	a5,192(a4)
10001022:	200017b7          	lui	a5,0x20001
10001026:	5b67c783          	lbu	a5,1462(a5) # 200015b6 <rf_2g4_mgr+0x2>
1000102a:	4705                	li	a4,1
1000102c:	4605                	li	a2,1
1000102e:	f4e79fe3          	bne	a5,a4,10000f8c <RF_2G4_DescInit_Mode+0x34>
10001032:	42002737          	lui	a4,0x42002
10001036:	0c072783          	lw	a5,192(a4) # 420020c0 <__StackTop+0x21ffe0c0>
1000103a:	0807e793          	ori	a5,a5,128
1000103e:	0cf72023          	sw	a5,192(a4)
10001042:	460d                	li	a2,3
10001044:	a811                	j	10001058 <RF_2G4_DescInit_Mode+0x100>
10001046:	420026b7          	lui	a3,0x42002
1000104a:	0c06a703          	lw	a4,192(a3) # 420020c0 <__StackTop+0x21ffe0c0>
1000104e:	08076713          	ori	a4,a4,128
10001052:	0ce6a023          	sw	a4,192(a3)
10001056:	863e                	mv	a2,a5
10001058:	200017b7          	lui	a5,0x20001
1000105c:	6417c683          	lbu	a3,1601(a5) # 20001641 <rf_2g4_thld+0x1>
10001060:	08400793          	li	a5,132
10001064:	b7bd                	j	10000fd2 <RF_2G4_DescInit_Mode+0x7a>

10001066 <RF_2G4_UpdateDesc_TxCommon>:
10001066:	200016b7          	lui	a3,0x20001
1000106a:	64868693          	addi	a3,a3,1608 # 20001648 <rf_2g4_tx_pkt_desc>
1000106e:	200017b7          	lui	a5,0x20001
10001072:	5f078793          	addi	a5,a5,1520 # 200015f0 <rf_2g4_preamble>
10001076:	c29c                	sw	a5,0(a3)
10001078:	20001737          	lui	a4,0x20001
1000107c:	5b470713          	addi	a4,a4,1460 # 200015b4 <rf_2g4_mgr>
10001080:	00374783          	lbu	a5,3(a4)
10001084:	078e                	slli	a5,a5,0x3
10001086:	17fd                	addi	a5,a5,-1
10001088:	07c2                	slli	a5,a5,0x10
1000108a:	6605                	lui	a2,0x1
1000108c:	8fd1                	or	a5,a5,a2
1000108e:	c2dc                	sw	a5,4(a3)
10001090:	00274783          	lbu	a5,2(a4)
10001094:	470d                	li	a4,3
10001096:	02e78f63          	beq	a5,a4,100010d4 <RF_2G4_UpdateDesc_TxCommon+0x6e>
1000109a:	4709                	li	a4,2
1000109c:	04e78d63          	beq	a5,a4,100010f6 <RF_2G4_UpdateDesc_TxCommon+0x90>
100010a0:	200017b7          	lui	a5,0x20001
100010a4:	20001737          	lui	a4,0x20001
100010a8:	5b878793          	addi	a5,a5,1464 # 200015b8 <rf_2g4_mgr+0x4>
100010ac:	64f72823          	sw	a5,1616(a4) # 20001650 <rf_2g4_tx_pkt_desc+0x8>
100010b0:	4601                	li	a2,0
100010b2:	6705                	lui	a4,0x1
100010b4:	20001537          	lui	a0,0x20001
100010b8:	64850513          	addi	a0,a0,1608 # 20001648 <rf_2g4_tx_pkt_desc>
100010bc:	200016b7          	lui	a3,0x20001
100010c0:	5c06c783          	lbu	a5,1472(a3) # 200015c0 <rf_2g4_mgr+0xc>
100010c4:	078e                	slli	a5,a5,0x3
100010c6:	97b2                	add	a5,a5,a2
100010c8:	17fd                	addi	a5,a5,-1
100010ca:	07c2                	slli	a5,a5,0x10
100010cc:	8fd9                	or	a5,a5,a4
100010ce:	c55c                	sw	a5,12(a0)
100010d0:	0521                	addi	a0,a0,8
100010d2:	8082                	ret
100010d4:	200017b7          	lui	a5,0x20001
100010d8:	5b478793          	addi	a5,a5,1460 # 200015b4 <rf_2g4_mgr>
100010dc:	00078423          	sb	zero,8(a5)
100010e0:	000784a3          	sb	zero,9(a5)
100010e4:	0791                	addi	a5,a5,4
100010e6:	20001737          	lui	a4,0x20001
100010ea:	64f72823          	sw	a5,1616(a4) # 20001650 <rf_2g4_tx_pkt_desc+0x8>
100010ee:	4615                	li	a2,5
100010f0:	6705                	lui	a4,0x1
100010f2:	0709                	addi	a4,a4,2 # 1002 <main.c.84df597d+0x836>
100010f4:	b7c1                	j	100010b4 <RF_2G4_UpdateDesc_TxCommon+0x4e>
100010f6:	200017b7          	lui	a5,0x20001
100010fa:	5b478793          	addi	a5,a5,1460 # 200015b4 <rf_2g4_mgr>
100010fe:	4705                	li	a4,1
10001100:	00e78423          	sb	a4,8(a5)
10001104:	000784a3          	sb	zero,9(a5)
10001108:	0791                	addi	a5,a5,4
1000110a:	20001737          	lui	a4,0x20001
1000110e:	64f72823          	sw	a5,1616(a4) # 20001650 <rf_2g4_tx_pkt_desc+0x8>
10001112:	4615                	li	a2,5
10001114:	6705                	lui	a4,0x1
10001116:	0709                	addi	a4,a4,2 # 1002 <main.c.84df597d+0x836>
10001118:	bf71                	j	100010b4 <RF_2G4_UpdateDesc_TxCommon+0x4e>

1000111a <RF_2G4_UpdateDesc_TxPkt>:
1000111a:	1141                	addi	sp,sp,-16
1000111c:	c606                	sw	ra,12(sp)
1000111e:	c422                	sw	s0,8(sp)
10001120:	c226                	sw	s1,4(sp)
10001122:	200017b7          	lui	a5,0x20001
10001126:	5c37c403          	lbu	s0,1475(a5) # 200015c3 <rf_2g4_mgr+0xf>
1000112a:	00803433          	snez	s0,s0
1000112e:	041a                	slli	s0,s0,0x6
10001130:	200017b7          	lui	a5,0x20001
10001134:	5c67c783          	lbu	a5,1478(a5) # 200015c6 <rf_2g4_mgr+0x12>
10001138:	12079863          	bnez	a5,10001268 <RF_2G4_UpdateDesc_TxPkt+0x14e>
1000113c:	c002                	sw	zero,0(sp)
1000113e:	4481                	li	s1,0
10001140:	371d                	jal	10001066 <RF_2G4_UpdateDesc_TxCommon>
10001142:	00850713          	addi	a4,a0,8
10001146:	200016b7          	lui	a3,0x20001
1000114a:	5b468693          	addi	a3,a3,1460 # 200015b4 <rf_2g4_mgr>
1000114e:	52dc                	lw	a5,36(a3)
10001150:	0087d613          	srli	a2,a5,0x8
10001154:	0236c583          	lbu	a1,35(a3)
10001158:	0ff7f793          	zext.b	a5,a5
1000115c:	07a2                	slli	a5,a5,0x8
1000115e:	8fcd                	or	a5,a5,a1
10001160:	40f607b3          	sub	a5,a2,a5
10001164:	20001637          	lui	a2,0x20001
10001168:	64f61223          	sh	a5,1604(a2) # 20001644 <rf_2g4_trans_len>
1000116c:	200017b7          	lui	a5,0x20001
10001170:	64878793          	addi	a5,a5,1608 # 20001648 <rf_2g4_tx_pkt_desc>
10001174:	40f707b3          	sub	a5,a4,a5
10001178:	878d                	srai	a5,a5,0x3
1000117a:	20001637          	lui	a2,0x20001
1000117e:	5af60623          	sb	a5,1452(a2) # 200015ac <cur_whiten_desc_tx_st>
10001182:	01c6c783          	lbu	a5,28(a3)
10001186:	c7a5                	beqz	a5,100011ee <RF_2G4_UpdateDesc_TxPkt+0xd4>
10001188:	200017b7          	lui	a5,0x20001
1000118c:	5d17c783          	lbu	a5,1489(a5) # 200015d1 <rf_2g4_mgr+0x1d>
10001190:	c795                	beqz	a5,100011bc <RF_2G4_UpdateDesc_TxPkt+0xa2>
10001192:	20001737          	lui	a4,0x20001
10001196:	5b470713          	addi	a4,a4,1460 # 200015b4 <rf_2g4_mgr>
1000119a:	01e70793          	addi	a5,a4,30
1000119e:	c51c                	sw	a5,8(a0)
100011a0:	01d74783          	lbu	a5,29(a4)
100011a4:	17fd                	addi	a5,a5,-1
100011a6:	07c2                	slli	a5,a5,0x10
100011a8:	01174703          	lbu	a4,17(a4)
100011ac:	8f45                	or	a4,a4,s1
100011ae:	8fd9                	or	a5,a5,a4
100011b0:	8fc1                	or	a5,a5,s0
100011b2:	6705                	lui	a4,0x1
100011b4:	8fd9                	or	a5,a5,a4
100011b6:	c55c                	sw	a5,12(a0)
100011b8:	01050713          	addi	a4,a0,16
100011bc:	200017b7          	lui	a5,0x20001
100011c0:	64478793          	addi	a5,a5,1604 # 20001644 <rf_2g4_trans_len>
100011c4:	c31c                	sw	a5,0(a4)
100011c6:	200016b7          	lui	a3,0x20001
100011ca:	5b468693          	addi	a3,a3,1460 # 200015b4 <rf_2g4_mgr>
100011ce:	01c6c783          	lbu	a5,28(a3)
100011d2:	17fd                	addi	a5,a5,-1
100011d4:	07c2                	slli	a5,a5,0x10
100011d6:	0116c603          	lbu	a2,17(a3)
100011da:	8e45                	or	a2,a2,s1
100011dc:	8fd1                	or	a5,a5,a2
100011de:	8fc1                	or	a5,a5,s0
100011e0:	6605                	lui	a2,0x1
100011e2:	8fd1                	or	a5,a5,a2
100011e4:	c35c                	sw	a5,4(a4)
100011e6:	01f6c783          	lbu	a5,31(a3)
100011ea:	e7c1                	bnez	a5,10001272 <RF_2G4_UpdateDesc_TxPkt+0x158>
100011ec:	0721                	addi	a4,a4,8 # 1008 <main.c.84df597d+0x83c>
100011ee:	200016b7          	lui	a3,0x20001
100011f2:	5b468693          	addi	a3,a3,1460 # 200015b4 <rf_2g4_mgr>
100011f6:	0236c603          	lbu	a2,35(a3)
100011fa:	0246c783          	lbu	a5,36(a3)
100011fe:	07a2                	slli	a5,a5,0x8
10001200:	8fd1                	or	a5,a5,a2
10001202:	20001637          	lui	a2,0x20001
10001206:	5b062603          	lw	a2,1456(a2) # 200015b0 <rf_2g4_fifo>
1000120a:	97b2                	add	a5,a5,a2
1000120c:	c31c                	sw	a5,0(a4)
1000120e:	200017b7          	lui	a5,0x20001
10001212:	6447d783          	lhu	a5,1604(a5) # 20001644 <rf_2g4_trans_len>
10001216:	078e                	slli	a5,a5,0x3
10001218:	17fd                	addi	a5,a5,-1
1000121a:	07c2                	slli	a5,a5,0x10
1000121c:	0116c603          	lbu	a2,17(a3)
10001220:	8cd1                	or	s1,s1,a2
10001222:	8cdd                	or	s1,s1,a5
10001224:	8c45                	or	s0,s0,s1
10001226:	4782                	lw	a5,0(sp)
10001228:	8c5d                	or	s0,s0,a5
1000122a:	6785                	lui	a5,0x1
1000122c:	8c5d                	or	s0,s0,a5
1000122e:	c340                	sw	s0,4(a4)
10001230:	200017b7          	lui	a5,0x20001
10001234:	64878793          	addi	a5,a5,1608 # 20001648 <rf_2g4_tx_pkt_desc>
10001238:	40f707b3          	sub	a5,a4,a5
1000123c:	878d                	srai	a5,a5,0x3
1000123e:	20001637          	lui	a2,0x20001
10001242:	5af605a3          	sb	a5,1451(a2) # 200015ab <cur_whiten_desc_tx_ed>
10001246:	0026c783          	lbu	a5,2(a3)
1000124a:	17f9                	addi	a5,a5,-2
1000124c:	0ff7f793          	zext.b	a5,a5
10001250:	4685                	li	a3,1
10001252:	04f6f563          	bgeu	a3,a5,1000129c <RF_2G4_UpdateDesc_TxPkt+0x182>
10001256:	435c                	lw	a5,4(a4)
10001258:	0087e793          	ori	a5,a5,8
1000125c:	c35c                	sw	a5,4(a4)
1000125e:	40b2                	lw	ra,12(sp)
10001260:	4422                	lw	s0,8(sp)
10001262:	4492                	lw	s1,4(sp)
10001264:	0141                	addi	sp,sp,16
10001266:	8082                	ret
10001268:	47c1                	li	a5,16
1000126a:	c03e                	sw	a5,0(sp)
1000126c:	02000493          	li	s1,32
10001270:	bdc1                	j	10001140 <RF_2G4_UpdateDesc_TxPkt+0x26>
10001272:	200016b7          	lui	a3,0x20001
10001276:	5b468693          	addi	a3,a3,1460 # 200015b4 <rf_2g4_mgr>
1000127a:	02068793          	addi	a5,a3,32
1000127e:	c71c                	sw	a5,8(a4)
10001280:	01f6c783          	lbu	a5,31(a3)
10001284:	17fd                	addi	a5,a5,-1
10001286:	07c2                	slli	a5,a5,0x10
10001288:	0116c683          	lbu	a3,17(a3)
1000128c:	8ec5                	or	a3,a3,s1
1000128e:	8fd5                	or	a5,a5,a3
10001290:	8fc1                	or	a5,a5,s0
10001292:	6685                	lui	a3,0x1
10001294:	8fd5                	or	a5,a5,a3
10001296:	c75c                	sw	a5,12(a4)
10001298:	0741                	addi	a4,a4,16
1000129a:	bf91                	j	100011ee <RF_2G4_UpdateDesc_TxPkt+0xd4>
1000129c:	200017b7          	lui	a5,0x20001
100012a0:	5b478793          	addi	a5,a5,1460 # 200015b4 <rf_2g4_mgr>
100012a4:	00978693          	addi	a3,a5,9
100012a8:	c714                	sw	a3,8(a4)
100012aa:	0117c783          	lbu	a5,17(a5)
100012ae:	000216b7          	lui	a3,0x21
100012b2:	8fd5                	or	a5,a5,a3
100012b4:	c75c                	sw	a5,12(a4)
100012b6:	0721                	addi	a4,a4,8
100012b8:	bf79                	j	10001256 <RF_2G4_UpdateDesc_TxPkt+0x13c>

100012ba <reverse8>:
100012ba:	00151793          	slli	a5,a0,0x1
100012be:	8505                	srai	a0,a0,0x1
100012c0:	05557713          	andi	a4,a0,85
100012c4:	0aa7f513          	andi	a0,a5,170
100012c8:	8d59                	or	a0,a0,a4
100012ca:	00251793          	slli	a5,a0,0x2
100012ce:	8509                	srai	a0,a0,0x2
100012d0:	03357513          	andi	a0,a0,51
100012d4:	0cc7f793          	andi	a5,a5,204
100012d8:	8d5d                	or	a0,a0,a5
100012da:	00451793          	slli	a5,a0,0x4
100012de:	8111                	srli	a0,a0,0x4
100012e0:	8d5d                	or	a0,a0,a5
100012e2:	0ff57513          	zext.b	a0,a0
100012e6:	8082                	ret

100012e8 <omw_svc_2g4_set_phy_divisor>:
100012e8:	87aa                	mv	a5,a0
100012ea:	e111                	bnez	a0,100012ee <omw_svc_2g4_set_phy_divisor+0x6>
100012ec:	4785                	li	a5,1
100012ee:	0ff7f793          	zext.b	a5,a5
100012f2:	20001737          	lui	a4,0x20001
100012f6:	5b674683          	lbu	a3,1462(a4) # 200015b6 <rf_2g4_mgr+0x2>
100012fa:	4705                	li	a4,1
100012fc:	04d77163          	bgeu	a4,a3,1000133e <omw_svc_2g4_set_phy_divisor+0x56>
10001300:	00279713          	slli	a4,a5,0x2
10001304:	973e                	add	a4,a4,a5
10001306:	0746                	slli	a4,a4,0x11
10001308:	6695                	lui	a3,0x5
1000130a:	06a1                	addi	a3,a3,8 # 5008 <driver_uart.c.b03f67db+0x1e0>
1000130c:	8f55                	or	a4,a4,a3
1000130e:	200006b7          	lui	a3,0x20000
10001312:	28e6ae23          	sw	a4,668(a3) # 2000029c <rf_common_desc_tx_end_delay+0x4>
10001316:	4705                	li	a4,1
10001318:	02a77b63          	bgeu	a4,a0,1000134e <omw_svc_2g4_set_phy_divisor+0x66>
1000131c:	0ff78693          	addi	a3,a5,255
10001320:	42001737          	lui	a4,0x42001
10001324:	06d71823          	sh	a3,112(a4) # 42001070 <__StackTop+0x21ffd070>
10001328:	42000737          	lui	a4,0x42000
1000132c:	4685                	li	a3,1
1000132e:	0cd707a3          	sb	a3,207(a4) # 420000cf <__StackTop+0x21ffc0cf>
10001332:	6741                	lui	a4,0x10
10001334:	97ba                	add	a5,a5,a4
10001336:	42000737          	lui	a4,0x42000
1000133a:	cf7c                	sw	a5,92(a4)
1000133c:	8082                	ret
1000133e:	00279713          	slli	a4,a5,0x2
10001342:	973e                	add	a4,a4,a5
10001344:	0742                	slli	a4,a4,0x10
10001346:	6695                	lui	a3,0x5
10001348:	06a1                	addi	a3,a3,8 # 5008 <driver_uart.c.b03f67db+0x1e0>
1000134a:	8f55                	or	a4,a4,a3
1000134c:	b7c9                	j	1000130e <omw_svc_2g4_set_phy_divisor+0x26>
1000134e:	42001737          	lui	a4,0x42001
10001352:	06071823          	sh	zero,112(a4) # 42001070 <__StackTop+0x21ffd070>
10001356:	42000737          	lui	a4,0x42000
1000135a:	0c0707a3          	sb	zero,207(a4) # 420000cf <__StackTop+0x21ffc0cf>
1000135e:	bfd1                	j	10001332 <omw_svc_2g4_set_phy_divisor+0x4a>

10001360 <RF_2G4_PrepareStart>:
10001360:	1151                	addi	sp,sp,-12
10001362:	c406                	sw	ra,8(sp)
10001364:	c222                	sw	s0,4(sp)
10001366:	c026                	sw	s1,0(sp)
10001368:	20001437          	lui	s0,0x20001
1000136c:	5b440413          	addi	s0,s0,1460 # 200015b4 <rf_2g4_mgr>
10001370:	00244703          	lbu	a4,2(s0)
10001374:	100027b7          	lui	a5,0x10002
10001378:	74c78793          	addi	a5,a5,1868 # 1000274c <freq_ratios>
1000137c:	97ba                	add	a5,a5,a4
1000137e:	0007c503          	lbu	a0,0(a5)
10001382:	379d                	jal	100012e8 <omw_svc_2g4_set_phy_divisor>
10001384:	4048                	lw	a0,4(s0)
10001386:	0ffff097          	auipc	ra,0xffff
1000138a:	394080e7          	jalr	916(ra) # 2000071a <omw_svc_2g4_set_access_word>
1000138e:	01344783          	lbu	a5,19(s0)
10001392:	420004b7          	lui	s1,0x42000
10001396:	ccdc                	sw	a5,28(s1)
10001398:	485c                	lw	a5,20(s0)
1000139a:	d09c                	sw	a5,32(s1)
1000139c:	4c1c                	lw	a5,24(s0)
1000139e:	d0dc                	sw	a5,36(s1)
100013a0:	01c44783          	lbu	a5,28(s0)
100013a4:	04f48a23          	sb	a5,84(s1) # 42000054 <__StackTop+0x21ffc054>
100013a8:	20001537          	lui	a0,0x20001
100013ac:	6b050513          	addi	a0,a0,1712 # 200016b0 <rf_common_desc_modem_tx>
100013b0:	3665                	jal	10000f58 <RF_2G4_DescInit_Mode>
100013b2:	20001537          	lui	a0,0x20001
100013b6:	69850513          	addi	a0,a0,1688 # 20001698 <rf_common_desc_modem_rx>
100013ba:	3e79                	jal	10000f58 <RF_2G4_DescInit_Mode>
100013bc:	01044783          	lbu	a5,16(s0)
100013c0:	00f49a23          	sh	a5,20(s1)
100013c4:	00045583          	lhu	a1,0(s0)
100013c8:	20000537          	lui	a0,0x20000
100013cc:	44050513          	addi	a0,a0,1088 # 20000440 <rf_common_desc_tx_setfreq>
100013d0:	10000097          	auipc	ra,0x10000
100013d4:	946080e7          	jalr	-1722(ra) # 20000d16 <RADIO_CommonDescInit_SetFreq>
100013d8:	00045583          	lhu	a1,0(s0)
100013dc:	20000537          	lui	a0,0x20000
100013e0:	3b050513          	addi	a0,a0,944 # 200003b0 <rf_common_desc_rx_setfreq>
100013e4:	10000097          	auipc	ra,0x10000
100013e8:	932080e7          	jalr	-1742(ra) # 20000d16 <RADIO_CommonDescInit_SetFreq>
100013ec:	200007b7          	lui	a5,0x20000
100013f0:	12878793          	addi	a5,a5,296 # 20000128 <rf_2g4_common_desc_pll_delay>
100013f4:	0047d703          	lhu	a4,4(a5)
100013f8:	001e06b7          	lui	a3,0x1e0
100013fc:	8f55                	or	a4,a4,a3
100013fe:	c3d8                	sw	a4,4(a5)
10001400:	20000737          	lui	a4,0x20000
10001404:	200017b7          	lui	a5,0x20001
10001408:	64878793          	addi	a5,a5,1608 # 20001648 <rf_2g4_tx_pkt_desc>
1000140c:	1cf72423          	sw	a5,456(a4) # 200001c8 <rf_call_desc_list_tx_process+0x38>
10001410:	20000737          	lui	a4,0x20000
10001414:	200017b7          	lui	a5,0x20001
10001418:	60078793          	addi	a5,a5,1536 # 20001600 <rf_2g4_rx_pkt_desc>
1000141c:	16f72023          	sw	a5,352(a4) # 20000160 <rf_call_desc_list_rx_process+0x30>
10001420:	4cbc                	lw	a5,88(s1)
10001422:	83a1                	srli	a5,a5,0x8
10001424:	8b85                	andi	a5,a5,1
10001426:	00444703          	lbu	a4,4(s0)
1000142a:	8b05                	andi	a4,a4,1
1000142c:	05500693          	li	a3,85
10001430:	04e78963          	beq	a5,a4,10001482 <RF_2G4_PrepareStart+0x122>
10001434:	200017b7          	lui	a5,0x20001
10001438:	5b67c783          	lbu	a5,1462(a5) # 200015b6 <rf_2g4_mgr+0x2>
1000143c:	17f9                	addi	a5,a5,-2
1000143e:	0ff7f793          	zext.b	a5,a5
10001442:	4705                	li	a4,1
10001444:	04f77263          	bgeu	a4,a5,10001488 <RF_2G4_PrepareStart+0x128>
10001448:	200017b7          	lui	a5,0x20001
1000144c:	5b77c703          	lbu	a4,1463(a5) # 200015b7 <rf_2g4_mgr+0x3>
10001450:	cb19                	beqz	a4,10001466 <RF_2G4_PrepareStart+0x106>
10001452:	200017b7          	lui	a5,0x20001
10001456:	5f078793          	addi	a5,a5,1520 # 200015f0 <rf_2g4_preamble>
1000145a:	973e                	add	a4,a4,a5
1000145c:	00d78023          	sb	a3,0(a5)
10001460:	0785                	addi	a5,a5,1
10001462:	fee79de3          	bne	a5,a4,1000145c <RF_2G4_PrepareStart+0xfc>
10001466:	200017b7          	lui	a5,0x20001
1000146a:	5b478793          	addi	a5,a5,1460 # 200015b4 <rf_2g4_mgr>
1000146e:	4705                	li	a4,1
10001470:	02e787a3          	sb	a4,47(a5)
10001474:	02078823          	sb	zero,48(a5)
10001478:	40a2                	lw	ra,8(sp)
1000147a:	4412                	lw	s0,4(sp)
1000147c:	4482                	lw	s1,0(sp)
1000147e:	0131                	addi	sp,sp,12
10001480:	8082                	ret
10001482:	0aa00693          	li	a3,170
10001486:	b77d                	j	10001434 <RF_2G4_PrepareStart+0xd4>
10001488:	03c00693          	li	a3,60
1000148c:	bf75                	j	10001448 <RF_2G4_PrepareStart+0xe8>

1000148e <RF_2G4_UpdateDesc_RxCommon>:
1000148e:	200017b7          	lui	a5,0x20001
10001492:	60078793          	addi	a5,a5,1536 # 20001600 <rf_2g4_rx_pkt_desc>
10001496:	0007a023          	sw	zero,0(a5)
1000149a:	0542                	slli	a0,a0,0x10
1000149c:	09056513          	ori	a0,a0,144
100014a0:	c3c8                	sw	a0,4(a5)
100014a2:	6711                	lui	a4,0x4
100014a4:	c7d8                	sw	a4,12(a5)
100014a6:	01078513          	addi	a0,a5,16
100014aa:	8082                	ret

100014ac <RF_2G4_UpdateDesc_RxPkt>:
100014ac:	1131                	addi	sp,sp,-20
100014ae:	c806                	sw	ra,16(sp)
100014b0:	c622                	sw	s0,12(sp)
100014b2:	c426                	sw	s1,8(sp)
100014b4:	200017b7          	lui	a5,0x20001
100014b8:	5c37c403          	lbu	s0,1475(a5) # 200015c3 <rf_2g4_mgr+0xf>
100014bc:	00803433          	snez	s0,s0
100014c0:	041a                	slli	s0,s0,0x6
100014c2:	200017b7          	lui	a5,0x20001
100014c6:	5c67c783          	lbu	a5,1478(a5) # 200015c6 <rf_2g4_mgr+0x12>
100014ca:	e7f5                	bnez	a5,100015b6 <RF_2G4_UpdateDesc_RxPkt+0x10a>
100014cc:	c202                	sw	zero,4(sp)
100014ce:	c002                	sw	zero,0(sp)
100014d0:	200014b7          	lui	s1,0x20001
100014d4:	5b448493          	addi	s1,s1,1460 # 200015b4 <rf_2g4_mgr>
100014d8:	44c8                	lw	a0,12(s1)
100014da:	8121                	srli	a0,a0,0x8
100014dc:	0542                	slli	a0,a0,0x10
100014de:	8141                	srli	a0,a0,0x10
100014e0:	377d                	jal	1000148e <RF_2G4_UpdateDesc_RxCommon>
100014e2:	200017b7          	lui	a5,0x20001
100014e6:	60078793          	addi	a5,a5,1536 # 20001600 <rf_2g4_rx_pkt_desc>
100014ea:	40f507b3          	sub	a5,a0,a5
100014ee:	878d                	srai	a5,a5,0x3
100014f0:	20001737          	lui	a4,0x20001
100014f4:	5af70523          	sb	a5,1450(a4) # 200015aa <cur_whiten_desc_rx_st>
100014f8:	01c4c783          	lbu	a5,28(s1)
100014fc:	c7fd                	beqz	a5,100015ea <RF_2G4_UpdateDesc_RxPkt+0x13e>
100014fe:	200017b7          	lui	a5,0x20001
10001502:	5d17c783          	lbu	a5,1489(a5) # 200015d1 <rf_2g4_mgr+0x1d>
10001506:	c785                	beqz	a5,1000152e <RF_2G4_UpdateDesc_RxPkt+0x82>
10001508:	20001737          	lui	a4,0x20001
1000150c:	5b470713          	addi	a4,a4,1460 # 200015b4 <rf_2g4_mgr>
10001510:	01e70793          	addi	a5,a4,30
10001514:	c11c                	sw	a5,0(a0)
10001516:	01d74783          	lbu	a5,29(a4)
1000151a:	17fd                	addi	a5,a5,-1
1000151c:	07c2                	slli	a5,a5,0x10
1000151e:	01174703          	lbu	a4,17(a4)
10001522:	8fd9                	or	a5,a5,a4
10001524:	8fc1                	or	a5,a5,s0
10001526:	4702                	lw	a4,0(sp)
10001528:	8fd9                	or	a5,a5,a4
1000152a:	c15c                	sw	a5,4(a0)
1000152c:	0521                	addi	a0,a0,8
1000152e:	200017b7          	lui	a5,0x20001
10001532:	5b478793          	addi	a5,a5,1460 # 200015b4 <rf_2g4_mgr>
10001536:	02578713          	addi	a4,a5,37
1000153a:	c118                	sw	a4,0(a0)
1000153c:	4482                	lw	s1,0(sp)
1000153e:	86a6                	mv	a3,s1
10001540:	8622                	mv	a2,s0
10001542:	01c7c703          	lbu	a4,28(a5)
10001546:	177d                	addi	a4,a4,-1
10001548:	0742                	slli	a4,a4,0x10
1000154a:	0117c583          	lbu	a1,17(a5)
1000154e:	8dc5                	or	a1,a1,s1
10001550:	8f4d                	or	a4,a4,a1
10001552:	8f41                	or	a4,a4,s0
10001554:	10076713          	ori	a4,a4,256
10001558:	c158                	sw	a4,4(a0)
1000155a:	01f7c783          	lbu	a5,31(a5)
1000155e:	e3b5                	bnez	a5,100015c2 <RF_2G4_UpdateDesc_RxPkt+0x116>
10001560:	0521                	addi	a0,a0,8
10001562:	200017b7          	lui	a5,0x20001
10001566:	5b07a783          	lw	a5,1456(a5) # 200015b0 <rf_2g4_fifo>
1000156a:	c11c                	sw	a5,0(a0)
1000156c:	20001737          	lui	a4,0x20001
10001570:	5b470713          	addi	a4,a4,1460 # 200015b4 <rf_2g4_mgr>
10001574:	01174783          	lbu	a5,17(a4)
10001578:	4592                	lw	a1,4(sp)
1000157a:	8fcd                	or	a5,a5,a1
1000157c:	5318                	lw	a4,32(a4)
1000157e:	8321                	srli	a4,a4,0x8
10001580:	0742                	slli	a4,a4,0x10
10001582:	8fd9                	or	a5,a5,a4
10001584:	8fd1                	or	a5,a5,a2
10001586:	8fd5                	or	a5,a5,a3
10001588:	2007e793          	ori	a5,a5,512
1000158c:	c15c                	sw	a5,4(a0)
1000158e:	200017b7          	lui	a5,0x20001
10001592:	60078793          	addi	a5,a5,1536 # 20001600 <rf_2g4_rx_pkt_desc>
10001596:	40f507b3          	sub	a5,a0,a5
1000159a:	878d                	srai	a5,a5,0x3
1000159c:	20001737          	lui	a4,0x20001
100015a0:	5af704a3          	sb	a5,1449(a4) # 200015a9 <cur_whiten_desc_rx_ed>
100015a4:	415c                	lw	a5,4(a0)
100015a6:	0087e793          	ori	a5,a5,8
100015aa:	c15c                	sw	a5,4(a0)
100015ac:	40c2                	lw	ra,16(sp)
100015ae:	4432                	lw	s0,12(sp)
100015b0:	44a2                	lw	s1,8(sp)
100015b2:	0151                	addi	sp,sp,20
100015b4:	8082                	ret
100015b6:	47c1                	li	a5,16
100015b8:	c23e                	sw	a5,4(sp)
100015ba:	02000793          	li	a5,32
100015be:	c03e                	sw	a5,0(sp)
100015c0:	bf01                	j	100014d0 <RF_2G4_UpdateDesc_RxPkt+0x24>
100015c2:	20001737          	lui	a4,0x20001
100015c6:	5b470713          	addi	a4,a4,1460 # 200015b4 <rf_2g4_mgr>
100015ca:	02070793          	addi	a5,a4,32
100015ce:	c51c                	sw	a5,8(a0)
100015d0:	01f74783          	lbu	a5,31(a4)
100015d4:	17fd                	addi	a5,a5,-1
100015d6:	07c2                	slli	a5,a5,0x10
100015d8:	01174703          	lbu	a4,17(a4)
100015dc:	8fd9                	or	a5,a5,a4
100015de:	8c5d                	or	s0,s0,a5
100015e0:	4782                	lw	a5,0(sp)
100015e2:	8c5d                	or	s0,s0,a5
100015e4:	c540                	sw	s0,12(a0)
100015e6:	0541                	addi	a0,a0,16
100015e8:	bfad                	j	10001562 <RF_2G4_UpdateDesc_RxPkt+0xb6>
100015ea:	200017b7          	lui	a5,0x20001
100015ee:	5b07a783          	lw	a5,1456(a5) # 200015b0 <rf_2g4_fifo>
100015f2:	c11c                	sw	a5,0(a0)
100015f4:	20001737          	lui	a4,0x20001
100015f8:	5b470713          	addi	a4,a4,1460 # 200015b4 <rf_2g4_mgr>
100015fc:	535c                	lw	a5,36(a4)
100015fe:	83a1                	srli	a5,a5,0x8
10001600:	07c2                	slli	a5,a5,0x10
10001602:	83c1                	srli	a5,a5,0x10
10001604:	078e                	slli	a5,a5,0x3
10001606:	17fd                	addi	a5,a5,-1
10001608:	07c2                	slli	a5,a5,0x10
1000160a:	01174703          	lbu	a4,17(a4)
1000160e:	8fd9                	or	a5,a5,a4
10001610:	8c5d                	or	s0,s0,a5
10001612:	4792                	lw	a5,4(sp)
10001614:	8c5d                	or	s0,s0,a5
10001616:	4782                	lw	a5,0(sp)
10001618:	8c5d                	or	s0,s0,a5
1000161a:	c140                	sw	s0,4(a0)
1000161c:	bf8d                	j	1000158e <RF_2G4_UpdateDesc_RxPkt+0xe2>

1000161e <omw_svc_2g4_init>:
1000161e:	1151                	addi	sp,sp,-12
10001620:	c406                	sw	ra,8(sp)
10001622:	85aa                	mv	a1,a0
10001624:	200017b7          	lui	a5,0x20001
10001628:	64078793          	addi	a5,a5,1600 # 20001640 <rf_2g4_thld>
1000162c:	4709                	li	a4,2
1000162e:	00e78023          	sb	a4,0(a5)
10001632:	00e780a3          	sb	a4,1(a5)
10001636:	00e78123          	sb	a4,2(a5)
1000163a:	00e781a3          	sb	a4,3(a5)
1000163e:	03b00613          	li	a2,59
10001642:	20001537          	lui	a0,0x20001
10001646:	5b450513          	addi	a0,a0,1460 # 200015b4 <rf_2g4_mgr>
1000164a:	7eb000ef          	jal	10002634 <memcpy>
1000164e:	386d                	jal	10000f08 <cal_autolen_pkt_desc_offset>
10001650:	40a2                	lw	ra,8(sp)
10001652:	0131                	addi	sp,sp,12
10001654:	8082                	ret

10001656 <omw_rf_get_rssi>:
10001656:	200017b7          	lui	a5,0x20001
1000165a:	6907a683          	lw	a3,1680(a5) # 20001690 <rssi>
1000165e:	20001737          	lui	a4,0x20001
10001662:	69472783          	lw	a5,1684(a4) # 20001694 <rx_gain>
10001666:	69472703          	lw	a4,1684(a4)
1000166a:	8791                	srai	a5,a5,0x4
1000166c:	00179513          	slli	a0,a5,0x1
10001670:	97aa                	add	a5,a5,a0
10001672:	8b3d                	andi	a4,a4,15
10001674:	00171513          	slli	a0,a4,0x1
10001678:	972a                	add	a4,a4,a0
1000167a:	00171513          	slli	a0,a4,0x1
1000167e:	97aa                	add	a5,a5,a0
10001680:	40f687b3          	sub	a5,a3,a5
10001684:	01879513          	slli	a0,a5,0x18
10001688:	8561                	srai	a0,a0,0x18
1000168a:	8082                	ret

1000168c <omw_rf_init>:
1000168c:	1151                	addi	sp,sp,-12
1000168e:	c406                	sw	ra,8(sp)
10001690:	420006b7          	lui	a3,0x42000
10001694:	6605                	lui	a2,0x1
10001696:	70160793          	addi	a5,a2,1793 # 1701 <driver_gpio.c.69701eba+0x54c>
1000169a:	10f69023          	sh	a5,256(a3) # 42000100 <__StackTop+0x21ffc100>
1000169e:	478d                	li	a5,3
100016a0:	06f68023          	sb	a5,96(a3)
100016a4:	e08007b7          	lui	a5,0xe0800
100016a8:	43d8                	lw	a4,4(a5)
100016aa:	8355                	srli	a4,a4,0x15
100016ac:	00f77793          	andi	a5,a4,15
100016b0:	4721                	li	a4,8
100016b2:	8f1d                	sub	a4,a4,a5
100016b4:	e08015b7          	lui	a1,0xe0801
100016b8:	04b5c783          	lbu	a5,75(a1) # e080104b <__StackTop+0xc07fd04b>
100016bc:	0ff7f513          	zext.b	a0,a5
100016c0:	0ff00793          	li	a5,255
100016c4:	00e797b3          	sll	a5,a5,a4
100016c8:	fff7c793          	not	a5,a5
100016cc:	8fe9                	and	a5,a5,a0
100016ce:	4511                	li	a0,4
100016d0:	00e51733          	sll	a4,a0,a4
100016d4:	8fd9                	or	a5,a5,a4
100016d6:	0ff7f793          	zext.b	a5,a5
100016da:	04f585a3          	sb	a5,75(a1)
100016de:	0495c783          	lbu	a5,73(a1)
100016e2:	0ff7f793          	zext.b	a5,a5
100016e6:	0017e793          	ori	a5,a5,1
100016ea:	04f584a3          	sb	a5,73(a1)
100016ee:	02f00713          	li	a4,47
100016f2:	0ce6a623          	sw	a4,204(a3)
100016f6:	77fd                	lui	a5,0xfffff
100016f8:	70078793          	addi	a5,a5,1792 # fffff700 <__StackTop+0xdfffb700>
100016fc:	00f69423          	sh	a5,8(a3)
10001700:	420017b7          	lui	a5,0x42001
10001704:	a0160613          	addi	a2,a2,-1535
10001708:	db90                	sw	a2,48(a5)
1000170a:	0ca68723          	sb	a0,206(a3)
1000170e:	02c00713          	li	a4,44
10001712:	10e79023          	sh	a4,256(a5) # 42001100 <__StackTop+0x21ffd100>
10001716:	22c1                	jal	100018d6 <RF_OnChip_Init>
10001718:	40a2                	lw	ra,8(sp)
1000171a:	0131                	addi	sp,sp,12
1000171c:	8082                	ret

1000171e <rf_get_ad_pll_counter>:
1000171e:	1131                	addi	sp,sp,-20
10001720:	c806                	sw	ra,16(sp)
10001722:	c622                	sw	s0,12(sp)
10001724:	c426                	sw	s1,8(sp)
10001726:	c02a                	sw	a0,0(sp)
10001728:	c22e                	sw	a1,4(sp)
1000172a:	4415                	li	s0,5
1000172c:	4481                	li	s1,0
1000172e:	400006b7          	lui	a3,0x40000
10001732:	1846a783          	lw	a5,388(a3) # 40000184 <__StackTop+0x1fffc184>
10001736:	7741                	lui	a4,0xffff0
10001738:	8ff9                	and	a5,a5,a4
1000173a:	4712                	lw	a4,4(sp)
1000173c:	8fd9                	or	a5,a5,a4
1000173e:	18f6a223          	sw	a5,388(a3)
10001742:	4502                	lw	a0,0(sp)
10001744:	0ffff097          	auipc	ra,0xffff
10001748:	716080e7          	jalr	1814(ra) # 20000e5a <_rf_kvco_read_y>
1000174c:	94aa                	add	s1,s1,a0
1000174e:	147d                	addi	s0,s0,-1
10001750:	fc79                	bnez	s0,1000172e <rf_get_ad_pll_counter+0x10>
10001752:	4515                	li	a0,5
10001754:	02a4d533          	divu	a0,s1,a0
10001758:	40c2                	lw	ra,16(sp)
1000175a:	4432                	lw	s0,12(sp)
1000175c:	44a2                	lw	s1,8(sp)
1000175e:	0151                	addi	sp,sp,20
10001760:	8082                	ret

10001762 <omw_rf_set_tx_pwr_lvl>:
10001762:	200017b7          	lui	a5,0x20001
10001766:	6f178783          	lb	a5,1777(a5) # 200016f1 <g_rf_cfg+0x9>
1000176a:	953e                	add	a0,a0,a5
1000176c:	57a5                	li	a5,-23
1000176e:	00f55363          	bge	a0,a5,10001774 <omw_rf_set_tx_pwr_lvl+0x12>
10001772:	5525                	li	a0,-23
10001774:	47b5                	li	a5,13
10001776:	00a7d363          	bge	a5,a0,1000177c <omw_rf_set_tx_pwr_lvl+0x1a>
1000177a:	4535                	li	a0,13
1000177c:	01750793          	addi	a5,a0,23
10001780:	0ff7f793          	zext.b	a5,a5
10001784:	20001737          	lui	a4,0x20001
10001788:	6ea74683          	lbu	a3,1770(a4) # 200016ea <g_rf_cfg+0x2>
1000178c:	01968593          	addi	a1,a3,25
10001790:	0ff5f593          	zext.b	a1,a1
10001794:	02100713          	li	a4,33
10001798:	4601                	li	a2,0
1000179a:	00f77d63          	bgeu	a4,a5,100017b4 <omw_rf_set_tx_pwr_lvl+0x52>
1000179e:	fde78713          	addi	a4,a5,-34
100017a2:	00171613          	slli	a2,a4,0x1
100017a6:	20000737          	lui	a4,0x20000
100017aa:	52470713          	addi	a4,a4,1316 # 20000524 <rf_pwr_lvl_map_1>
100017ae:	9732                	add	a4,a4,a2
100017b0:	00075603          	lhu	a2,0(a4)
100017b4:	00561713          	slli	a4,a2,0x5
100017b8:	80077713          	andi	a4,a4,-2048
100017bc:	03f67613          	andi	a2,a2,63
100017c0:	8e59                	or	a2,a2,a4
100017c2:	00168713          	addi	a4,a3,1
100017c6:	072e                	slli	a4,a4,0xb
100017c8:	06be                	slli	a3,a3,0xf
100017ca:	8ecd                	or	a3,a3,a1
100017cc:	8ed9                	or	a3,a3,a4
100017ce:	00c68733          	add	a4,a3,a2
100017d2:	00179693          	slli	a3,a5,0x1
100017d6:	200007b7          	lui	a5,0x20000
100017da:	4d878793          	addi	a5,a5,1240 # 200004d8 <rf_pwr_lvl_map_0>
100017de:	97b6                	add	a5,a5,a3
100017e0:	0007d783          	lhu	a5,0(a5)
100017e4:	420026b7          	lui	a3,0x42002
100017e8:	08c6a583          	lw	a1,140(a3) # 4200208c <__StackTop+0x21ffe08c>
100017ec:	03f7f613          	andi	a2,a5,63
100017f0:	fffc0537          	lui	a0,0xfffc0
100017f4:	7c050513          	addi	a0,a0,1984 # fffc07c0 <__StackTop+0xdffbc7c0>
100017f8:	8de9                	and	a1,a1,a0
100017fa:	8e4d                	or	a2,a2,a1
100017fc:	0796                	slli	a5,a5,0x5
100017fe:	8007f793          	andi	a5,a5,-2048
10001802:	8fd1                	or	a5,a5,a2
10001804:	08f6a623          	sw	a5,140(a3)
10001808:	469c                	lw	a5,8(a3)
1000180a:	fff80637          	lui	a2,0xfff80
1000180e:	7c060613          	addi	a2,a2,1984 # fff807c0 <__StackTop+0xdff7c7c0>
10001812:	8ff1                	and	a5,a5,a2
10001814:	8fd9                	or	a5,a5,a4
10001816:	c69c                	sw	a5,8(a3)
10001818:	200007b7          	lui	a5,0x20000
1000181c:	44078793          	addi	a5,a5,1088 # 20000440 <rf_common_desc_tx_setfreq>
10001820:	00b75693          	srli	a3,a4,0xb
10001824:	8abd                	andi	a3,a3,15
10001826:	06ce                	slli	a3,a3,0x13
10001828:	5bcc                	lw	a1,52(a5)
1000182a:	ff010637          	lui	a2,0xff010
1000182e:	167d                	addi	a2,a2,-1 # ff00ffff <__StackTop+0xdf00bfff>
10001830:	8df1                	and	a1,a1,a2
10001832:	8ecd                	or	a3,a3,a1
10001834:	dbd4                	sw	a3,52(a5)
10001836:	00f75693          	srli	a3,a4,0xf
1000183a:	8a85                	andi	a3,a3,1
1000183c:	06de                	slli	a3,a3,0x17
1000183e:	5fcc                	lw	a1,60(a5)
10001840:	8df1                	and	a1,a1,a2
10001842:	8ecd                	or	a3,a3,a1
10001844:	dfd4                	sw	a3,60(a5)
10001846:	000706b7          	lui	a3,0x70
1000184a:	8f75                	and	a4,a4,a3
1000184c:	43f4                	lw	a3,68(a5)
1000184e:	8e75                	and	a2,a2,a3
10001850:	8f51                	or	a4,a4,a2
10001852:	c3f8                	sw	a4,68(a5)
10001854:	4501                	li	a0,0
10001856:	8082                	ret

10001858 <PMU_OnChip_Init>:
10001858:	1151                	addi	sp,sp,-12
1000185a:	c406                	sw	ra,8(sp)
1000185c:	2b7d                	jal	10001e1a <omw_rf_cal>
1000185e:	400807b7          	lui	a5,0x40080
10001862:	1107a703          	lw	a4,272(a5) # 40080110 <__StackTop+0x2007c110>
10001866:	00776713          	ori	a4,a4,7
1000186a:	10e7a823          	sw	a4,272(a5)
1000186e:	6725                	lui	a4,0x9
10001870:	64270713          	addi	a4,a4,1602 # 9642 <hal_clock.c.ca7aeef9+0x1e52>
10001874:	d3b8                	sw	a4,96(a5)
10001876:	6719                	lui	a4,0x6
10001878:	bab70713          	addi	a4,a4,-1109 # 5bab <driver_uart.c.b03f67db+0xd83>
1000187c:	10e7a623          	sw	a4,268(a5)
10001880:	21290737          	lui	a4,0x21290
10001884:	177d                	addi	a4,a4,-1 # 2128ffff <__StackTop+0x128bfff>
10001886:	c798                	sw	a4,8(a5)
10001888:	1107a703          	lw	a4,272(a5)
1000188c:	ff0386b7          	lui	a3,0xff038
10001890:	7ff68693          	addi	a3,a3,2047 # ff0387ff <__StackTop+0xdf0347ff>
10001894:	8f75                	and	a4,a4,a3
10001896:	00d046b7          	lui	a3,0xd04
1000189a:	8f55                	or	a4,a4,a3
1000189c:	10e7a823          	sw	a4,272(a5)
100018a0:	40a2                	lw	ra,8(sp)
100018a2:	0131                	addi	sp,sp,12
100018a4:	8082                	ret

100018a6 <Radio_OnChip_Set_Freq_Sw>:
100018a6:	0505                	addi	a0,a0,1
100018a8:	4719                	li	a4,6
100018aa:	02e547b3          	div	a5,a0,a4
100018ae:	0c878793          	addi	a5,a5,200
100018b2:	07d2                	slli	a5,a5,0x14
100018b4:	02e56533          	rem	a0,a0,a4
100018b8:	0002b737          	lui	a4,0x2b
100018bc:	aaa70713          	addi	a4,a4,-1366 # 2aaaa <hal_clock.c.ca7aeef9+0x232ba>
100018c0:	02e50533          	mul	a0,a0,a4
100018c4:	8fc9                	or	a5,a5,a0
100018c6:	8385                	srli	a5,a5,0x1
100018c8:	80000737          	lui	a4,0x80000
100018cc:	8fd9                	or	a5,a5,a4
100018ce:	42001737          	lui	a4,0x42001
100018d2:	d35c                	sw	a5,36(a4)
100018d4:	8082                	ret

100018d6 <RF_OnChip_Init>:
100018d6:	fcc10113          	addi	sp,sp,-52
100018da:	d806                	sw	ra,48(sp)
100018dc:	d622                	sw	s0,44(sp)
100018de:	d426                	sw	s1,40(sp)
100018e0:	10000097          	auipc	ra,0x10000
100018e4:	922080e7          	jalr	-1758(ra) # 20001202 <RF_OnChip_Base_Init>
100018e8:	20001637          	lui	a2,0x20001
100018ec:	6e860613          	addi	a2,a2,1768 # 200016e8 <g_rf_cfg>
100018f0:	00264703          	lbu	a4,2(a2)
100018f4:	20000537          	lui	a0,0x20000
100018f8:	3a050513          	addi	a0,a0,928 # 200003a0 <rf_common_desc_rftx_on>
100018fc:	4154                	lw	a3,4(a0)
100018fe:	ff0107b7          	lui	a5,0xff010
10001902:	17fd                	addi	a5,a5,-1 # ff00ffff <__StackTop+0xdf00bfff>
10001904:	8efd                	and	a3,a3,a5
10001906:	01970593          	addi	a1,a4,25 # 42001019 <__StackTop+0x21ffd019>
1000190a:	0ff5f593          	zext.b	a1,a1
1000190e:	05c2                	slli	a1,a1,0x10
10001910:	8ecd                	or	a3,a3,a1
10001912:	c154                	sw	a3,4(a0)
10001914:	200005b7          	lui	a1,0x20000
10001918:	38858593          	addi	a1,a1,904 # 20000388 <rf_common_desc_rftx_off>
1000191c:	41d4                	lw	a3,4(a1)
1000191e:	8efd                	and	a3,a3,a5
10001920:	00564503          	lbu	a0,5(a2)
10001924:	0542                	slli	a0,a0,0x10
10001926:	8ec9                	or	a3,a3,a0
10001928:	c1d4                	sw	a3,4(a1)
1000192a:	200004b7          	lui	s1,0x20000
1000192e:	44048413          	addi	s0,s1,1088 # 20000440 <rf_common_desc_tx_setfreq>
10001932:	4474                	lw	a3,76(s0)
10001934:	8efd                	and	a3,a3,a5
10001936:	00664583          	lbu	a1,6(a2)
1000193a:	05c2                	slli	a1,a1,0x10
1000193c:	8ecd                	or	a3,a3,a1
1000193e:	c474                	sw	a3,76(s0)
10001940:	00170313          	addi	t1,a4,1
10001944:	0ff37693          	zext.b	a3,t1
10001948:	584c                	lw	a1,52(s0)
1000194a:	8dfd                	and	a1,a1,a5
1000194c:	00168513          	addi	a0,a3,1 # d04001 <__ROM_SIZE+0xcc4001>
10001950:	054e                	slli	a0,a0,0x13
10001952:	8dc9                	or	a1,a1,a0
10001954:	d84c                	sw	a1,52(s0)
10001956:	5c48                	lw	a0,60(s0)
10001958:	8d7d                	and	a0,a0,a5
1000195a:	01769293          	slli	t0,a3,0x17
1000195e:	00ff05b7          	lui	a1,0xff0
10001962:	00b2f2b3          	and	t0,t0,a1
10001966:	00556533          	or	a0,a0,t0
1000196a:	dc48                	sw	a0,60(s0)
1000196c:	4068                	lw	a0,68(s0)
1000196e:	8d7d                	and	a0,a0,a5
10001970:	8285                	srli	a3,a3,0x1
10001972:	06c2                	slli	a3,a3,0x10
10001974:	8ec9                	or	a3,a3,a0
10001976:	c074                	sw	a3,68(s0)
10001978:	200006b7          	lui	a3,0x20000
1000197c:	3b068693          	addi	a3,a3,944 # 200003b0 <rf_common_desc_rx_setfreq>
10001980:	5ac8                	lw	a0,52(a3)
10001982:	8d7d                	and	a0,a0,a5
10001984:	034e                	slli	t1,t1,0x13
10001986:	00656533          	or	a0,a0,t1
1000198a:	dac8                	sw	a0,52(a3)
1000198c:	5ec8                	lw	a0,60(a3)
1000198e:	8d7d                	and	a0,a0,a5
10001990:	01771313          	slli	t1,a4,0x17
10001994:	00b37333          	and	t1,t1,a1
10001998:	00656533          	or	a0,a0,t1
1000199c:	dec8                	sw	a0,60(a3)
1000199e:	42e8                	lw	a0,68(a3)
100019a0:	8d7d                	and	a0,a0,a5
100019a2:	00175313          	srli	t1,a4,0x1
100019a6:	0342                	slli	t1,t1,0x10
100019a8:	00656533          	or	a0,a0,t1
100019ac:	c2e8                	sw	a0,68(a3)
100019ae:	1779                	addi	a4,a4,-2
100019b0:	0ff77713          	zext.b	a4,a4
100019b4:	200006b7          	lui	a3,0x20000
100019b8:	36868693          	addi	a3,a3,872 # 20000368 <rf_common_desc_rfrx_on>
100019bc:	46c8                	lw	a0,12(a3)
100019be:	8d7d                	and	a0,a0,a5
100019c0:	01771313          	slli	t1,a4,0x17
100019c4:	00b37333          	and	t1,t1,a1
100019c8:	00656533          	or	a0,a0,t1
100019cc:	c6c8                	sw	a0,12(a3)
100019ce:	4ac8                	lw	a0,20(a3)
100019d0:	8d7d                	and	a0,a0,a5
100019d2:	8305                	srli	a4,a4,0x1
100019d4:	0742                	slli	a4,a4,0x10
100019d6:	8f49                	or	a4,a4,a0
100019d8:	cad8                	sw	a4,20(a3)
100019da:	00364703          	lbu	a4,3(a2)
100019de:	200006b7          	lui	a3,0x20000
100019e2:	34868693          	addi	a3,a3,840 # 20000348 <rf_common_desc_rfrx_off>
100019e6:	42d0                	lw	a2,4(a3)
100019e8:	8e7d                	and	a2,a2,a5
100019ea:	01771513          	slli	a0,a4,0x17
100019ee:	8de9                	and	a1,a1,a0
100019f0:	8dd1                	or	a1,a1,a2
100019f2:	c2cc                	sw	a1,4(a3)
100019f4:	46d0                	lw	a2,12(a3)
100019f6:	8ff1                	and	a5,a5,a2
100019f8:	8305                	srli	a4,a4,0x1
100019fa:	0742                	slli	a4,a4,0x10
100019fc:	8f5d                	or	a4,a4,a5
100019fe:	c6d8                	sw	a4,12(a3)
10001a00:	09b000ef          	jal	1000229a <omw_rf_dcoc_cal>
10001a04:	6785                	lui	a5,0x1
10001a06:	40778793          	addi	a5,a5,1031 # 1407 <driver_gpio.c.69701eba+0x252>
10001a0a:	02f11223          	sh	a5,36(sp)
10001a0e:	02100793          	li	a5,33
10001a12:	02f10323          	sb	a5,38(sp)
10001a16:	420027b7          	lui	a5,0x42002
10001a1a:	60600713          	li	a4,1542
10001a1e:	cbd8                	sw	a4,20(a5)
10001a20:	400006b7          	lui	a3,0x40000
10001a24:	1846a783          	lw	a5,388(a3) # 40000184 <__StackTop+0x1fffc184>
10001a28:	7701                	lui	a4,0xfffe0
10001a2a:	8ff9                	and	a5,a5,a4
10001a2c:	6741                	lui	a4,0x10
10001a2e:	20070713          	addi	a4,a4,512 # 10200 <hal_clock.c.ca7aeef9+0x8a10>
10001a32:	8fd9                	or	a5,a5,a4
10001a34:	18f6a223          	sw	a5,388(a3)
10001a38:	8660b7b7          	lui	a5,0x8660b
10001a3c:	53878793          	addi	a5,a5,1336 # 8660b538 <__StackTop+0x66607538>
10001a40:	c01c                	sw	a5,0(s0)
10001a42:	44048513          	addi	a0,s1,1088
10001a46:	0ffff097          	auipc	ra,0xffff
10001a4a:	4b4080e7          	jalr	1204(ra) # 20000efa <start_await_dma>
10001a4e:	c002                	sw	zero,0(sp)
10001a50:	c202                	sw	zero,4(sp)
10001a52:	d002                	sw	zero,32(sp)
10001a54:	ce02                	sw	zero,28(sp)
10001a56:	cc02                	sw	zero,24(sp)
10001a58:	ca02                	sw	zero,20(sp)
10001a5a:	200017b7          	lui	a5,0x20001
10001a5e:	6d478793          	addi	a5,a5,1748 # 200016d4 <g_hp>
10001a62:	c83e                	sw	a5,16(sp)
10001a64:	a819                	j	10001a7a <RF_OnChip_Init+0x1a4>
10001a66:	47d2                	lw	a5,20(sp)
10001a68:	0785                	addi	a5,a5,1
10001a6a:	ca3e                	sw	a5,20(sp)
10001a6c:	4789                	li	a5,2
10001a6e:	4712                	lw	a4,4(sp)
10001a70:	14e7cb63          	blt	a5,a4,10001bc6 <RF_OnChip_Init+0x2f0>
10001a74:	4752                	lw	a4,20(sp)
10001a76:	18e7ce63          	blt	a5,a4,10001c12 <RF_OnChip_Init+0x33c>
10001a7a:	103c                	addi	a5,sp,40
10001a7c:	4582                	lw	a1,0(sp)
10001a7e:	97ae                	add	a5,a5,a1
10001a80:	ffc7c503          	lbu	a0,-4(a5)
10001a84:	350d                	jal	100018a6 <Radio_OnChip_Set_Freq_Sw>
10001a86:	42002437          	lui	s0,0x42002
10001a8a:	00042c23          	sw	zero,24(s0) # 42002018 <__StackTop+0x21ffe018>
10001a8e:	4785                	li	a5,1
10001a90:	cc1c                	sw	a5,24(s0)
10001a92:	470d                	li	a4,3
10001a94:	cc18                	sw	a4,24(s0)
10001a96:	cc1c                	sw	a5,24(s0)
10001a98:	0c800513          	li	a0,200
10001a9c:	0ffff097          	auipc	ra,0xffff
10001aa0:	c0a080e7          	jalr	-1014(ra) # 200006a6 <delay_us>
10001aa4:	4c5c                	lw	a5,28(s0)
10001aa6:	0002c737          	lui	a4,0x2c
10001aaa:	8fd9                	or	a5,a5,a4
10001aac:	cc5c                	sw	a5,28(s0)
10001aae:	67a5                	lui	a5,0x9
10001ab0:	80278793          	addi	a5,a5,-2046 # 8802 <hal_clock.c.ca7aeef9+0x1012>
10001ab4:	0cf42a23          	sw	a5,212(s0)
10001ab8:	4c5c                	lw	a5,28(s0)
10001aba:	83b9                	srli	a5,a5,0xe
10001abc:	8b8d                	andi	a5,a5,3
10001abe:	6705                	lui	a4,0x1
10001ac0:	80070713          	addi	a4,a4,-2048 # 800 <main.c.84df597d+0x34>
10001ac4:	00f714b3          	sll	s1,a4,a5
10001ac8:	01049713          	slli	a4,s1,0x10
10001acc:	8341                	srli	a4,a4,0x10
10001ace:	19c00593          	li	a1,412
10001ad2:	c43a                	sw	a4,8(sp)
10001ad4:	853a                	mv	a0,a4
10001ad6:	31a1                	jal	1000171e <rf_get_ad_pll_counter>
10001ad8:	c62a                	sw	a0,12(sp)
10001ada:	26400593          	li	a1,612
10001ade:	4522                	lw	a0,8(sp)
10001ae0:	393d                	jal	1000171e <rf_get_ad_pll_counter>
10001ae2:	4c5c                	lw	a5,28(s0)
10001ae4:	7701                	lui	a4,0xfffe0
10001ae6:	177d                	addi	a4,a4,-1 # fffdffff <__StackTop+0xdffdbfff>
10001ae8:	8ff9                	and	a5,a5,a4
10001aea:	cc5c                	sw	a5,28(s0)
10001aec:	67a5                	lui	a5,0x9
10001aee:	81978793          	addi	a5,a5,-2023 # 8819 <hal_clock.c.ca7aeef9+0x1029>
10001af2:	0cf42a23          	sw	a5,212(s0)
10001af6:	47b2                	lw	a5,12(sp)
10001af8:	8d1d                	sub	a0,a0,a5
10001afa:	00151793          	slli	a5,a0,0x1
10001afe:	953e                	add	a0,a0,a5
10001b00:	050a                	slli	a0,a0,0x2
10001b02:	00549713          	slli	a4,s1,0x5
10001b06:	8f05                	sub	a4,a4,s1
10001b08:	070a                	slli	a4,a4,0x2
10001b0a:	9726                	add	a4,a4,s1
10001b0c:	02a75733          	divu	a4,a4,a0
10001b10:	4582                	lw	a1,0(sp)
10001b12:	0ff5f793          	zext.b	a5,a1
10001b16:	00179693          	slli	a3,a5,0x1
10001b1a:	96be                	add	a3,a3,a5
10001b1c:	4442                	lw	s0,16(sp)
10001b1e:	96a2                	add	a3,a3,s0
10001b20:	4629                	li	a2,10
10001b22:	02c777b3          	remu	a5,a4,a2
10001b26:	0057b793          	sltiu	a5,a5,5
10001b2a:	0017c793          	xori	a5,a5,1
10001b2e:	02c75733          	divu	a4,a4,a2
10001b32:	973e                	add	a4,a4,a5
10001b34:	00e68123          	sb	a4,2(a3)
10001b38:	0fa00713          	li	a4,250
10001b3c:	02e48733          	mul	a4,s1,a4
10001b40:	02a75733          	divu	a4,a4,a0
10001b44:	02c777b3          	remu	a5,a4,a2
10001b48:	0057b793          	sltiu	a5,a5,5
10001b4c:	0017c793          	xori	a5,a5,1
10001b50:	02c75733          	divu	a4,a4,a2
10001b54:	973e                	add	a4,a4,a5
10001b56:	00e68023          	sb	a4,0(a3)
10001b5a:	1f400793          	li	a5,500
10001b5e:	02f487b3          	mul	a5,s1,a5
10001b62:	02a7d7b3          	divu	a5,a5,a0
10001b66:	02c7f733          	remu	a4,a5,a2
10001b6a:	00573713          	sltiu	a4,a4,5
10001b6e:	00174713          	xori	a4,a4,1
10001b72:	02c7d7b3          	divu	a5,a5,a2
10001b76:	97ba                	add	a5,a5,a4
10001b78:	00f680a3          	sb	a5,1(a3)
10001b7c:	00159793          	slli	a5,a1,0x1
10001b80:	97ae                	add	a5,a5,a1
10001b82:	97a2                	add	a5,a5,s0
10001b84:	0007c703          	lbu	a4,0(a5)
10001b88:	fc070793          	addi	a5,a4,-64
10001b8c:	0ff7f793          	zext.b	a5,a5
10001b90:	03f00693          	li	a3,63
10001b94:	ecf6e9e3          	bltu	a3,a5,10001a66 <RF_OnChip_Init+0x190>
10001b98:	47e2                	lw	a5,24(sp)
10001b9a:	97ba                	add	a5,a5,a4
10001b9c:	cc3e                	sw	a5,24(sp)
10001b9e:	4702                	lw	a4,0(sp)
10001ba0:	00171793          	slli	a5,a4,0x1
10001ba4:	97ba                	add	a5,a5,a4
10001ba6:	4742                	lw	a4,16(sp)
10001ba8:	97ba                	add	a5,a5,a4
10001baa:	0017c703          	lbu	a4,1(a5)
10001bae:	46f2                	lw	a3,28(sp)
10001bb0:	9736                	add	a4,a4,a3
10001bb2:	ce3a                	sw	a4,28(sp)
10001bb4:	0027c783          	lbu	a5,2(a5)
10001bb8:	5702                	lw	a4,32(sp)
10001bba:	97ba                	add	a5,a5,a4
10001bbc:	d03e                	sw	a5,32(sp)
10001bbe:	4792                	lw	a5,4(sp)
10001bc0:	0785                	addi	a5,a5,1
10001bc2:	c23e                	sw	a5,4(sp)
10001bc4:	b565                	j	10001a6c <RF_OnChip_Init+0x196>
10001bc6:	4789                	li	a5,2
10001bc8:	4752                	lw	a4,20(sp)
10001bca:	04e7c463          	blt	a5,a4,10001c12 <RF_OnChip_Init+0x33c>
10001bce:	4602                	lw	a2,0(sp)
10001bd0:	00161793          	slli	a5,a2,0x1
10001bd4:	97b2                	add	a5,a5,a2
10001bd6:	4742                	lw	a4,16(sp)
10001bd8:	97ba                	add	a5,a5,a4
10001bda:	470d                	li	a4,3
10001bdc:	46e2                	lw	a3,24(sp)
10001bde:	02e6d6b3          	divu	a3,a3,a4
10001be2:	00d78023          	sb	a3,0(a5)
10001be6:	46f2                	lw	a3,28(sp)
10001be8:	02e6d6b3          	divu	a3,a3,a4
10001bec:	00d780a3          	sb	a3,1(a5)
10001bf0:	5682                	lw	a3,32(sp)
10001bf2:	02e6d733          	divu	a4,a3,a4
10001bf6:	00e78123          	sb	a4,2(a5)
10001bfa:	00160793          	addi	a5,a2,1
10001bfe:	873e                	mv	a4,a5
10001c00:	c03e                	sw	a5,0(sp)
10001c02:	4789                	li	a5,2
10001c04:	04e7cd63          	blt	a5,a4,10001c5e <RF_OnChip_Init+0x388>
10001c08:	c202                	sw	zero,4(sp)
10001c0a:	d002                	sw	zero,32(sp)
10001c0c:	ce02                	sw	zero,28(sp)
10001c0e:	cc02                	sw	zero,24(sp)
10001c10:	b5ad                	j	10001a7a <RF_OnChip_Init+0x1a4>
10001c12:	200017b7          	lui	a5,0x20001
10001c16:	6d478793          	addi	a5,a5,1748 # 200016d4 <g_hp>
10001c1a:	06200713          	li	a4,98
10001c1e:	00e78023          	sb	a4,0(a5)
10001c22:	fc000713          	li	a4,-64
10001c26:	00e780a3          	sb	a4,1(a5)
10001c2a:	02f00713          	li	a4,47
10001c2e:	00e78123          	sb	a4,2(a5)
10001c32:	05e00693          	li	a3,94
10001c36:	00d781a3          	sb	a3,3(a5)
10001c3a:	fbe00693          	li	a3,-66
10001c3e:	00d78223          	sb	a3,4(a5)
10001c42:	00e782a3          	sb	a4,5(a5)
10001c46:	05b00713          	li	a4,91
10001c4a:	00e78323          	sb	a4,6(a5)
10001c4e:	fb800713          	li	a4,-72
10001c52:	00e783a3          	sb	a4,7(a5)
10001c56:	02d00713          	li	a4,45
10001c5a:	00e78423          	sb	a4,8(a5)
10001c5e:	20000537          	lui	a0,0x20000
10001c62:	38850513          	addi	a0,a0,904 # 20000388 <rf_common_desc_rftx_off>
10001c66:	0ffff097          	auipc	ra,0xffff
10001c6a:	294080e7          	jalr	660(ra) # 20000efa <start_await_dma>
10001c6e:	40000737          	lui	a4,0x40000
10001c72:	18472783          	lw	a5,388(a4) # 40000184 <__StackTop+0x1fffc184>
10001c76:	7681                	lui	a3,0xfffe0
10001c78:	8ff5                	and	a5,a5,a3
10001c7a:	2007e793          	ori	a5,a5,512
10001c7e:	18f72223          	sw	a5,388(a4)
10001c82:	420027b7          	lui	a5,0x42002
10001c86:	471d                	li	a4,7
10001c88:	cbd8                	sw	a4,20(a5)
10001c8a:	0ffff097          	auipc	ra,0xffff
10001c8e:	222080e7          	jalr	546(ra) # 20000eac <trigger_gpadc_temp_sampling>
10001c92:	4529                	li	a0,10
10001c94:	0ffff097          	auipc	ra,0xffff
10001c98:	a12080e7          	jalr	-1518(ra) # 200006a6 <delay_us>
10001c9c:	400407b7          	lui	a5,0x40040
10001ca0:	57f8                	lw	a4,108(a5)
10001ca2:	200017b7          	lui	a5,0x20001
10001ca6:	6ee78823          	sb	a4,1776(a5) # 200016f0 <g_rf_cfg+0x8>
10001caa:	285d                	jal	10001d60 <disable_gpadc>
10001cac:	0ffff097          	auipc	ra,0xffff
10001cb0:	60c080e7          	jalr	1548(ra) # 200012b8 <RF_OnChip_Cali_Cfg>
10001cb4:	4501                	li	a0,0
10001cb6:	3475                	jal	10001762 <omw_rf_set_tx_pwr_lvl>
10001cb8:	50c2                	lw	ra,48(sp)
10001cba:	5432                	lw	s0,44(sp)
10001cbc:	54a2                	lw	s1,40(sp)
10001cbe:	03410113          	addi	sp,sp,52
10001cc2:	8082                	ret

10001cc4 <omw_clkcal_poll_corner>:
10001cc4:	1151                	addi	sp,sp,-12
10001cc6:	c406                	sw	ra,8(sp)
10001cc8:	c222                	sw	s0,4(sp)
10001cca:	c026                	sw	s1,0(sp)
10001ccc:	40000437          	lui	s0,0x40000
10001cd0:	07044783          	lbu	a5,112(s0) # 40000070 <__StackTop+0x1fffc070>
10001cd4:	0fe7f793          	andi	a5,a5,254
10001cd8:	06f40823          	sb	a5,112(s0)
10001cdc:	6785                	lui	a5,0x1
10001cde:	07a1                	addi	a5,a5,8 # 1008 <main.c.84df597d+0x83c>
10001ce0:	06f41a23          	sh	a5,116(s0)
10001ce4:	47a9                	li	a5,10
10001ce6:	dc3c                	sw	a5,120(s0)
10001ce8:	583c                	lw	a5,112(s0)
10001cea:	0027e793          	ori	a5,a5,2
10001cee:	d83c                	sw	a5,112(s0)
10001cf0:	06400513          	li	a0,100
10001cf4:	0ffff097          	auipc	ra,0xffff
10001cf8:	9b2080e7          	jalr	-1614(ra) # 200006a6 <delay_us>
10001cfc:	583c                	lw	a5,112(s0)
10001cfe:	9bf5                	andi	a5,a5,-3
10001d00:	d83c                	sw	a5,112(s0)
10001d02:	06400513          	li	a0,100
10001d06:	0ffff097          	auipc	ra,0xffff
10001d0a:	9a0080e7          	jalr	-1632(ra) # 200006a6 <delay_us>
10001d0e:	583c                	lw	a5,112(s0)
10001d10:	0017e793          	ori	a5,a5,1
10001d14:	d83c                	sw	a5,112(s0)
10001d16:	40000737          	lui	a4,0x40000
10001d1a:	07074783          	lbu	a5,112(a4) # 40000070 <__StackTop+0x1fffc070>
10001d1e:	8bc1                	andi	a5,a5,16
10001d20:	dfed                	beqz	a5,10001d1a <omw_clkcal_poll_corner+0x56>
10001d22:	40000437          	lui	s0,0x40000
10001d26:	5c64                	lw	s1,124(s0)
10001d28:	583c                	lw	a5,112(s0)
10001d2a:	9bf9                	andi	a5,a5,-2
10001d2c:	d83c                	sw	a5,112(s0)
10001d2e:	583c                	lw	a5,112(s0)
10001d30:	0027e793          	ori	a5,a5,2
10001d34:	d83c                	sw	a5,112(s0)
10001d36:	06400513          	li	a0,100
10001d3a:	0ffff097          	auipc	ra,0xffff
10001d3e:	96c080e7          	jalr	-1684(ra) # 200006a6 <delay_us>
10001d42:	583c                	lw	a5,112(s0)
10001d44:	9bf5                	andi	a5,a5,-3
10001d46:	d83c                	sw	a5,112(s0)
10001d48:	06400513          	li	a0,100
10001d4c:	0ffff097          	auipc	ra,0xffff
10001d50:	95a080e7          	jalr	-1702(ra) # 200006a6 <delay_us>
10001d54:	8526                	mv	a0,s1
10001d56:	40a2                	lw	ra,8(sp)
10001d58:	4412                	lw	s0,4(sp)
10001d5a:	4482                	lw	s1,0(sp)
10001d5c:	0131                	addi	sp,sp,12
10001d5e:	8082                	ret

10001d60 <disable_gpadc>:
10001d60:	420027b7          	lui	a5,0x42002
10001d64:	0e87a703          	lw	a4,232(a5) # 420020e8 <__StackTop+0x21ffe0e8>
10001d68:	9b79                	andi	a4,a4,-2
10001d6a:	0ee7a423          	sw	a4,232(a5)
10001d6e:	40040737          	lui	a4,0x40040
10001d72:	00072023          	sw	zero,0(a4) # 40040000 <__StackTop+0x2003c000>
10001d76:	43d8                	lw	a4,4(a5)
10001d78:	9b79                	andi	a4,a4,-2
10001d7a:	c3d8                	sw	a4,4(a5)
10001d7c:	8082                	ret

10001d7e <get_vtrim>:
10001d7e:	c609                	beqz	a2,10001d88 <get_vtrim+0xa>
10001d80:	479d                	li	a5,7
10001d82:	00a7d363          	bge	a5,a0,10001d88 <get_vtrim+0xa>
10001d86:	1541                	addi	a0,a0,-16
10001d88:	952e                	add	a0,a0,a1
10001d8a:	00c54663          	blt	a0,a2,10001d96 <get_vtrim+0x18>
10001d8e:	063d                	addi	a2,a2,15
10001d90:	00c55363          	bge	a0,a2,10001d96 <get_vtrim+0x18>
10001d94:	862a                	mv	a2,a0
10001d96:	0641                	addi	a2,a2,16
10001d98:	41f65513          	srai	a0,a2,0x1f
10001d9c:	8171                	srli	a0,a0,0x1c
10001d9e:	962a                	add	a2,a2,a0
10001da0:	8a3d                	andi	a2,a2,15
10001da2:	40a60533          	sub	a0,a2,a0
10001da6:	8082                	ret

10001da8 <get_corner_offset>:
10001da8:	1141                	addi	sp,sp,-16
10001daa:	c606                	sw	ra,12(sp)
10001dac:	c422                	sw	s0,8(sp)
10001dae:	c226                	sw	s1,4(sp)
10001db0:	c02a                	sw	a0,0(sp)
10001db2:	42002437          	lui	s0,0x42002
10001db6:	4044                	lw	s1,4(s0)
10001db8:	445c                	lw	a5,12(s0)
10001dba:	1007e793          	ori	a5,a5,256
10001dbe:	c45c                	sw	a5,12(s0)
10001dc0:	405c                	lw	a5,4(s0)
10001dc2:	01c7e793          	ori	a5,a5,28
10001dc6:	c05c                	sw	a5,4(s0)
10001dc8:	405c                	lw	a5,4(s0)
10001dca:	2007e793          	ori	a5,a5,512
10001dce:	c05c                	sw	a5,4(s0)
10001dd0:	441c                	lw	a5,8(s0)
10001dd2:	87f7f793          	andi	a5,a5,-1921
10001dd6:	2807e793          	ori	a5,a5,640
10001dda:	c41c                	sw	a5,8(s0)
10001ddc:	35e5                	jal	10001cc4 <omw_clkcal_poll_corner>
10001dde:	445c                	lw	a5,12(s0)
10001de0:	eff7f793          	andi	a5,a5,-257
10001de4:	c45c                	sw	a5,12(s0)
10001de6:	c044                	sw	s1,4(s0)
10001de8:	0003b737          	lui	a4,0x3b
10001dec:	98070713          	addi	a4,a4,-1664 # 3a980 <hal_clock.c.ca7aeef9+0x33190>
10001df0:	02a767b3          	rem	a5,a4,a0
10001df4:	01f55693          	srli	a3,a0,0x1f
10001df8:	96aa                	add	a3,a3,a0
10001dfa:	8685                	srai	a3,a3,0x1
10001dfc:	00d7a7b3          	slt	a5,a5,a3
10001e00:	0017c793          	xori	a5,a5,1
10001e04:	02a74533          	div	a0,a4,a0
10001e08:	953e                	add	a0,a0,a5
10001e0a:	4782                	lw	a5,0(sp)
10001e0c:	40a78533          	sub	a0,a5,a0
10001e10:	40b2                	lw	ra,12(sp)
10001e12:	4422                	lw	s0,8(sp)
10001e14:	4492                	lw	s1,4(sp)
10001e16:	0141                	addi	sp,sp,16
10001e18:	8082                	ret

10001e1a <omw_rf_cal>:
10001e1a:	1131                	addi	sp,sp,-20
10001e1c:	c806                	sw	ra,16(sp)
10001e1e:	c622                	sw	s0,12(sp)
10001e20:	c426                	sw	s1,8(sp)
10001e22:	14000513          	li	a0,320
10001e26:	3749                	jal	10001da8 <get_corner_offset>
10001e28:	1f8047b7          	lui	a5,0x1f804
10001e2c:	f5c7a683          	lw	a3,-164(a5) # 1f803f5c <__etext+0xf8017e4>
10001e30:	82a9                	srli	a3,a3,0xa
10001e32:	002007b7          	lui	a5,0x200
10001e36:	17fd                	addi	a5,a5,-1 # 1fffff <__ROM_SIZE+0x1bffff>
10001e38:	8efd                	and	a3,a3,a5
10001e3a:	12f68c63          	beq	a3,a5,10001f72 <omw_rf_cal+0x158>
10001e3e:	200017b7          	lui	a5,0x20001
10001e42:	58f7c783          	lbu	a5,1423(a5) # 2000158f <g_otp_cfg+0x2f>
10001e46:	8bbd                	andi	a5,a5,15
10001e48:	471d                	li	a4,7
10001e4a:	12f77163          	bgeu	a4,a5,10001f6c <omw_rf_cal+0x152>
10001e4e:	17c1                	addi	a5,a5,-16
10001e50:	07e2                	slli	a5,a5,0x18
10001e52:	87e1                	srai	a5,a5,0x18
10001e54:	20001737          	lui	a4,0x20001
10001e58:	6ef709a3          	sb	a5,1779(a4) # 200016f3 <g_rf_cfg+0xb>
10001e5c:	200015b7          	lui	a1,0x20001
10001e60:	6e858593          	addi	a1,a1,1768 # 200016e8 <g_rf_cfg>
10001e64:	00b58703          	lb	a4,11(a1)
10001e68:	0ff77793          	zext.b	a5,a4
10001e6c:	00578613          	addi	a2,a5,5
10001e70:	0ff67613          	zext.b	a2,a2
10001e74:	00570313          	addi	t1,a4,5
10001e78:	006581a3          	sb	t1,3(a1)
10001e7c:	0f000313          	li	t1,240
10001e80:	4581                	li	a1,0
10001e82:	00c36963          	bltu	t1,a2,10001e94 <omw_rf_cal+0x7a>
10001e86:	85b2                	mv	a1,a2
10001e88:	433d                	li	t1,15
10001e8a:	00c37363          	bgeu	t1,a2,10001e90 <omw_rf_cal+0x76>
10001e8e:	45bd                	li	a1,15
10001e90:	0ff5f593          	zext.b	a1,a1
10001e94:	20001637          	lui	a2,0x20001
10001e98:	6eb60523          	sb	a1,1770(a2) # 200016ea <g_rf_cfg+0x2>
10001e9c:	00370613          	addi	a2,a4,3
10001ea0:	0606                	slli	a2,a2,0x1
10001ea2:	0ff67613          	zext.b	a2,a2
10001ea6:	0f000313          	li	t1,240
10001eaa:	4581                	li	a1,0
10001eac:	00c36963          	bltu	t1,a2,10001ebe <omw_rf_cal+0xa4>
10001eb0:	85b2                	mv	a1,a2
10001eb2:	437d                	li	t1,31
10001eb4:	00c37363          	bgeu	t1,a2,10001eba <omw_rf_cal+0xa0>
10001eb8:	45fd                	li	a1,31
10001eba:	0ff5f593          	zext.b	a1,a1
10001ebe:	20001637          	lui	a2,0x20001
10001ec2:	6e860613          	addi	a2,a2,1768 # 200016e8 <g_rf_cfg>
10001ec6:	00b60223          	sb	a1,4(a2)
10001eca:	0786                	slli	a5,a5,0x1
10001ecc:	0ff7f793          	zext.b	a5,a5
10001ed0:	00778593          	addi	a1,a5,7
10001ed4:	00b602a3          	sb	a1,5(a2)
10001ed8:	00c70593          	addi	a1,a4,12
10001edc:	0586                	slli	a1,a1,0x1
10001ede:	00b60323          	sb	a1,6(a2)
10001ee2:	0795                	addi	a5,a5,5
10001ee4:	00f603a3          	sb	a5,7(a2)
10001ee8:	002007b7          	lui	a5,0x200
10001eec:	17fd                	addi	a5,a5,-1 # 1fffff <__ROM_SIZE+0x1bffff>
10001eee:	0af68e63          	beq	a3,a5,10001faa <omw_rf_cal+0x190>
10001ef2:	200017b7          	lui	a5,0x20001
10001ef6:	58c7a783          	lw	a5,1420(a5) # 2000158c <g_otp_cfg+0x2c>
10001efa:	83d1                	srli	a5,a5,0x14
10001efc:	8bbd                	andi	a5,a5,15
10001efe:	471d                	li	a4,7
10001f00:	0af77263          	bgeu	a4,a5,10001fa4 <omw_rf_cal+0x18a>
10001f04:	17c1                	addi	a5,a5,-16
10001f06:	07e2                	slli	a5,a5,0x18
10001f08:	87e1                	srai	a5,a5,0x18
10001f0a:	20001737          	lui	a4,0x20001
10001f0e:	6ef70923          	sb	a5,1778(a4) # 200016f2 <g_rf_cfg+0xa>
10001f12:	20001437          	lui	s0,0x20001
10001f16:	6e840413          	addi	s0,s0,1768 # 200016e8 <g_rf_cfg>
10001f1a:	00a40703          	lb	a4,10(s0)
10001f1e:	200017b7          	lui	a5,0x20001
10001f22:	56078793          	addi	a5,a5,1376 # 20001560 <g_otp_cfg>
10001f26:	c23e                	sw	a5,4(sp)
10001f28:	4384                	lw	s1,0(a5)
10001f2a:	4601                	li	a2,0
10001f2c:	c03a                	sw	a4,0(sp)
10001f2e:	85ba                	mv	a1,a4
10001f30:	00f4f513          	andi	a0,s1,15
10001f34:	35a9                	jal	10001d7e <get_vtrim>
10001f36:	00a40023          	sb	a0,0(s0)
10001f3a:	0104d513          	srli	a0,s1,0x10
10001f3e:	5661                	li	a2,-8
10001f40:	4582                	lw	a1,0(sp)
10001f42:	893d                	andi	a0,a0,15
10001f44:	3d2d                	jal	10001d7e <get_vtrim>
10001f46:	00a400a3          	sb	a0,1(s0)
10001f4a:	478d                	li	a5,3
10001f4c:	00f404a3          	sb	a5,9(s0)
10001f50:	4792                	lw	a5,4(sp)
10001f52:	5bd0                	lw	a2,52(a5)
10001f54:	0652                	slli	a2,a2,0x14
10001f56:	8251                	srli	a2,a2,0x14
10001f58:	100027b7          	lui	a5,0x10002
10001f5c:	75878793          	addi	a5,a5,1880 # 10002758 <rssi_thresholds>
10001f60:	00c78593          	addi	a1,a5,12
10001f64:	4501                	li	a0,0
10001f66:	470d                	li	a4,3
10001f68:	4305                	li	t1,1
10001f6a:	a049                	j	10001fec <omw_rf_cal+0x1d2>
10001f6c:	07e2                	slli	a5,a5,0x18
10001f6e:	87e1                	srai	a5,a5,0x18
10001f70:	b5d5                	j	10001e54 <omw_rf_cal+0x3a>
10001f72:	4661                	li	a2,24
10001f74:	02c54733          	div	a4,a0,a2
10001f78:	41f55593          	srai	a1,a0,0x1f
10001f7c:	00a5c7b3          	xor	a5,a1,a0
10001f80:	8f8d                	sub	a5,a5,a1
10001f82:	02c7e7b3          	rem	a5,a5,a2
10001f86:	45ad                	li	a1,11
10001f88:	4601                	li	a2,0
10001f8a:	00f5d663          	bge	a1,a5,10001f96 <omw_rf_cal+0x17c>
10001f8e:	41f55613          	srai	a2,a0,0x1f
10001f92:	00166613          	ori	a2,a2,1
10001f96:	00c707b3          	add	a5,a4,a2
10001f9a:	20001737          	lui	a4,0x20001
10001f9e:	6ef709a3          	sb	a5,1779(a4) # 200016f3 <g_rf_cfg+0xb>
10001fa2:	bd6d                	j	10001e5c <omw_rf_cal+0x42>
10001fa4:	07e2                	slli	a5,a5,0x18
10001fa6:	87e1                	srai	a5,a5,0x18
10001fa8:	b78d                	j	10001f0a <omw_rf_cal+0xf0>
10001faa:	00271793          	slli	a5,a4,0x2
10001fae:	8f1d                	sub	a4,a4,a5
10001fb0:	070e                	slli	a4,a4,0x3
10001fb2:	953a                	add	a0,a0,a4
10001fb4:	4699                	li	a3,6
10001fb6:	02d54733          	div	a4,a0,a3
10001fba:	41f55613          	srai	a2,a0,0x1f
10001fbe:	00a647b3          	xor	a5,a2,a0
10001fc2:	8f91                	sub	a5,a5,a2
10001fc4:	02d7e7b3          	rem	a5,a5,a3
10001fc8:	4609                	li	a2,2
10001fca:	4681                	li	a3,0
10001fcc:	00f65663          	bge	a2,a5,10001fd8 <omw_rf_cal+0x1be>
10001fd0:	41f55693          	srai	a3,a0,0x1f
10001fd4:	0016e693          	ori	a3,a3,1
10001fd8:	00d707b3          	add	a5,a4,a3
10001fdc:	20001737          	lui	a4,0x20001
10001fe0:	6ef70923          	sb	a5,1778(a4) # 200016f2 <g_rf_cfg+0xa>
10001fe4:	b73d                	j	10001f12 <omw_rf_cal+0xf8>
10001fe6:	0789                	addi	a5,a5,2
10001fe8:	00b78b63          	beq	a5,a1,10001ffe <omw_rf_cal+0x1e4>
10001fec:	0007d683          	lhu	a3,0(a5)
10001ff0:	fed64be3          	blt	a2,a3,10001fe6 <omw_rf_cal+0x1cc>
10001ff4:	177d                	addi	a4,a4,-1
10001ff6:	0762                	slli	a4,a4,0x18
10001ff8:	8761                	srai	a4,a4,0x18
10001ffa:	851a                	mv	a0,t1
10001ffc:	b7ed                	j	10001fe6 <omw_rf_cal+0x1cc>
10001ffe:	c509                	beqz	a0,10002008 <omw_rf_cal+0x1ee>
10002000:	200017b7          	lui	a5,0x20001
10002004:	6ee788a3          	sb	a4,1777(a5) # 200016f1 <g_rf_cfg+0x9>
10002008:	cf7fe0ef          	jal	10000cfe <omw_clkcal_rc24m_calibration>
1000200c:	e17fe0ef          	jal	10000e22 <omw_clkcal_rc32k_calibration>
10002010:	40c2                	lw	ra,16(sp)
10002012:	4432                	lw	s0,12(sp)
10002014:	44a2                	lw	s1,8(sp)
10002016:	0151                	addi	sp,sp,20
10002018:	8082                	ret

1000201a <start_adc_cap>:
1000201a:	1161                	addi	sp,sp,-8
1000201c:	400007b7          	lui	a5,0x40000
10002020:	4705                	li	a4,1
10002022:	16e7a223          	sw	a4,356(a5) # 40000164 <__StackTop+0x1fffc164>
10002026:	420007b7          	lui	a5,0x42000
1000202a:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
1000202e:	c23e                	sw	a5,4(sp)
10002030:	42000637          	lui	a2,0x42000
10002034:	46cd                	li	a3,19
10002036:	10462783          	lw	a5,260(a2) # 42000104 <__StackTop+0x21ffc104>
1000203a:	4712                	lw	a4,4(sp)
1000203c:	8f99                	sub	a5,a5,a4
1000203e:	fef6fce3          	bgeu	a3,a5,10002036 <start_adc_cap+0x1c>
10002042:	400007b7          	lui	a5,0x40000
10002046:	470d                	li	a4,3
10002048:	16e7a223          	sw	a4,356(a5) # 40000164 <__StackTop+0x1fffc164>
1000204c:	420007b7          	lui	a5,0x42000
10002050:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
10002054:	c03e                	sw	a5,0(sp)
10002056:	42000637          	lui	a2,0x42000
1000205a:	46cd                	li	a3,19
1000205c:	10462783          	lw	a5,260(a2) # 42000104 <__StackTop+0x21ffc104>
10002060:	4702                	lw	a4,0(sp)
10002062:	8f99                	sub	a5,a5,a4
10002064:	fef6fce3          	bgeu	a3,a5,1000205c <start_adc_cap+0x42>
10002068:	400007b7          	lui	a5,0x40000
1000206c:	4705                	li	a4,1
1000206e:	16e7a223          	sw	a4,356(a5) # 40000164 <__StackTop+0x1fffc164>
10002072:	40000737          	lui	a4,0x40000
10002076:	16872783          	lw	a5,360(a4) # 40000168 <__StackTop+0x1fffc168>
1000207a:	8b9d                	andi	a5,a5,7
1000207c:	ffed                	bnez	a5,10002076 <start_adc_cap+0x5c>
1000207e:	40000737          	lui	a4,0x40000
10002082:	16072223          	sw	zero,356(a4) # 40000164 <__StackTop+0x1fffc164>
10002086:	000907b7          	lui	a5,0x90
1000208a:	079d                	addi	a5,a5,7 # 90007 <__ROM_SIZE+0x50007>
1000208c:	16f72823          	sw	a5,368(a4)
10002090:	0121                	addi	sp,sp,8
10002092:	8082                	ret

10002094 <get_dc_info_iq>:
10002094:	fcc10113          	addi	sp,sp,-52
10002098:	d806                	sw	ra,48(sp)
1000209a:	d622                	sw	s0,44(sp)
1000209c:	d426                	sw	s1,40(sp)
1000209e:	200007b7          	lui	a5,0x20000
100020a2:	0007a283          	lw	t0,0(a5) # 20000000 <__VECTOR_TABLE>
100020a6:	0047a303          	lw	t1,4(a5)
100020aa:	4788                	lw	a0,8(a5)
100020ac:	47cc                	lw	a1,12(a5)
100020ae:	4b90                	lw	a2,16(a5)
100020b0:	4bd4                	lw	a3,20(a5)
100020b2:	4f98                	lw	a4,24(a5)
100020b4:	4fdc                	lw	a5,28(a5)
100020b6:	c416                	sw	t0,8(sp)
100020b8:	c61a                	sw	t1,12(sp)
100020ba:	c82a                	sw	a0,16(sp)
100020bc:	ca2e                	sw	a1,20(sp)
100020be:	cc32                	sw	a2,24(sp)
100020c0:	ce36                	sw	a3,28(sp)
100020c2:	d03a                	sw	a4,32(sp)
100020c4:	d23e                	sw	a5,36(sp)
100020c6:	400007b7          	lui	a5,0x40000
100020ca:	00110737          	lui	a4,0x110
100020ce:	16e7a023          	sw	a4,352(a5) # 40000160 <__StackTop+0x1fffc160>
100020d2:	01090737          	lui	a4,0x1090
100020d6:	071d                	addi	a4,a4,7 # 1090007 <__ROM_SIZE+0x1050007>
100020d8:	16e7a823          	sw	a4,368(a5)
100020dc:	53d8                	lw	a4,36(a5)
100020de:	6689                	lui	a3,0x2
100020e0:	8f55                	or	a4,a4,a3
100020e2:	d3d8                	sw	a4,36(a5)
100020e4:	47a1                	li	a5,8
100020e6:	c23e                	sw	a5,4(sp)
100020e8:	4401                	li	s0,0
100020ea:	4481                	li	s1,0
100020ec:	200007b7          	lui	a5,0x20000
100020f0:	02078793          	addi	a5,a5,32 # 20000020 <__VECTOR_TABLE+0x20>
100020f4:	c03e                	sw	a5,0(sp)
100020f6:	a82d                	j	10002130 <get_dc_info_iq+0x9c>
100020f8:	943a                	add	s0,s0,a4
100020fa:	0691                	addi	a3,a3,4 # 2004 <driver_gpio.c.69701eba+0xe4f>
100020fc:	4782                	lw	a5,0(sp)
100020fe:	02f68563          	beq	a3,a5,10002128 <get_dc_info_iq+0x94>
10002102:	429c                	lw	a5,0(a3)
10002104:	00a7d713          	srli	a4,a5,0xa
10002108:	3ff77613          	andi	a2,a4,1023
1000210c:	20077713          	andi	a4,a4,512
10002110:	c319                	beqz	a4,10002116 <get_dc_info_iq+0x82>
10002112:	c0060613          	addi	a2,a2,-1024
10002116:	94b2                	add	s1,s1,a2
10002118:	3ff7f713          	andi	a4,a5,1023
1000211c:	2007f793          	andi	a5,a5,512
10002120:	dfe1                	beqz	a5,100020f8 <get_dc_info_iq+0x64>
10002122:	c0070713          	addi	a4,a4,-1024
10002126:	bfc9                	j	100020f8 <get_dc_info_iq+0x64>
10002128:	4792                	lw	a5,4(sp)
1000212a:	17fd                	addi	a5,a5,-1
1000212c:	c23e                	sw	a5,4(sp)
1000212e:	c789                	beqz	a5,10002138 <get_dc_info_iq+0xa4>
10002130:	35ed                	jal	1000201a <start_adc_cap>
10002132:	200006b7          	lui	a3,0x20000
10002136:	b7f1                	j	10002102 <get_dc_info_iq+0x6e>
10002138:	200007b7          	lui	a5,0x20000
1000213c:	42b2                	lw	t0,12(sp)
1000213e:	4342                	lw	t1,16(sp)
10002140:	4552                	lw	a0,20(sp)
10002142:	45e2                	lw	a1,24(sp)
10002144:	4672                	lw	a2,28(sp)
10002146:	5682                	lw	a3,32(sp)
10002148:	5712                	lw	a4,36(sp)
1000214a:	43a2                	lw	t2,8(sp)
1000214c:	0077a023          	sw	t2,0(a5) # 20000000 <__VECTOR_TABLE>
10002150:	0057a223          	sw	t0,4(a5)
10002154:	0067a423          	sw	t1,8(a5)
10002158:	c7c8                	sw	a0,12(a5)
1000215a:	cb8c                	sw	a1,16(a5)
1000215c:	cbd0                	sw	a2,20(a5)
1000215e:	cf94                	sw	a3,24(a5)
10002160:	cfd8                	sw	a4,28(a5)
10002162:	41f4d513          	srai	a0,s1,0x1f
10002166:	03f57513          	andi	a0,a0,63
1000216a:	9526                	add	a0,a0,s1
1000216c:	8519                	srai	a0,a0,0x6
1000216e:	0542                	slli	a0,a0,0x10
10002170:	41f45793          	srai	a5,s0,0x1f
10002174:	03f7f793          	andi	a5,a5,63
10002178:	97a2                	add	a5,a5,s0
1000217a:	8799                	srai	a5,a5,0x6
1000217c:	07c2                	slli	a5,a5,0x10
1000217e:	83c1                	srli	a5,a5,0x10
10002180:	8d5d                	or	a0,a0,a5
10002182:	50c2                	lw	ra,48(sp)
10002184:	5432                	lw	s0,44(sp)
10002186:	54a2                	lw	s1,40(sp)
10002188:	03410113          	addi	sp,sp,52
1000218c:	8082                	ret

1000218e <rf_dcoc_calib_iq_bq>:
1000218e:	1101                	addi	sp,sp,-32
10002190:	ce06                	sw	ra,28(sp)
10002192:	cc22                	sw	s0,24(sp)
10002194:	ca26                	sw	s1,20(sp)
10002196:	10801737          	lui	a4,0x10801
1000219a:	81070713          	addi	a4,a4,-2032 # 10800810 <__etext+0x7fe098>
1000219e:	8f09                	sub	a4,a4,a0
100021a0:	00271793          	slli	a5,a4,0x2
100021a4:	c83e                	sw	a5,16(sp)
100021a6:	47a1                	li	a5,8
100021a8:	8f89                	sub	a5,a5,a0
100021aa:	0792                	slli	a5,a5,0x4
100021ac:	42001737          	lui	a4,0x42001
100021b0:	10f72223          	sw	a5,260(a4) # 42001104 <__StackTop+0x21ffd104>
100021b4:	35c5                	jal	10002094 <get_dc_info_iq>
100021b6:	41055493          	srai	s1,a0,0x10
100021ba:	01051413          	slli	s0,a0,0x10
100021be:	8441                	srai	s0,s0,0x10
100021c0:	0c000793          	li	a5,192
100021c4:	c23e                	sw	a5,4(sp)
100021c6:	fc000793          	li	a5,-64
100021ca:	c03e                	sw	a5,0(sp)
100021cc:	02905163          	blez	s1,100021ee <rf_dcoc_calib_iq_bq+0x60>
100021d0:	0c000793          	li	a5,192
100021d4:	c63e                	sw	a5,12(sp)
100021d6:	fc000793          	li	a5,-64
100021da:	c43e                	sw	a5,8(sp)
100021dc:	00805e63          	blez	s0,100021f8 <rf_dcoc_calib_iq_bq+0x6a>
100021e0:	04d1                	addi	s1,s1,20
100021e2:	0294b493          	sltiu	s1,s1,41
100021e6:	0451                	addi	s0,s0,20
100021e8:	02943413          	sltiu	s0,s0,41
100021ec:	a0b1                	j	10002238 <rf_dcoc_calib_iq_bq+0xaa>
100021ee:	04000793          	li	a5,64
100021f2:	c23e                	sw	a5,4(sp)
100021f4:	c03e                	sw	a5,0(sp)
100021f6:	bfe9                	j	100021d0 <rf_dcoc_calib_iq_bq+0x42>
100021f8:	04000793          	li	a5,64
100021fc:	c63e                	sw	a5,12(sp)
100021fe:	c43e                	sw	a5,8(sp)
10002200:	b7c5                	j	100021e0 <rf_dcoc_calib_iq_bq+0x52>
10002202:	46c2                	lw	a3,16(sp)
10002204:	429c                	lw	a5,0(a3)
10002206:	fff01737          	lui	a4,0xfff01
1000220a:	177d                	addi	a4,a4,-1 # fff00fff <__StackTop+0xdfefcfff>
1000220c:	8f7d                	and	a4,a4,a5
1000220e:	4792                	lw	a5,4(sp)
10002210:	07b2                	slli	a5,a5,0xc
10002212:	8fd9                	or	a5,a5,a4
10002214:	c29c                	sw	a5,0(a3)
10002216:	ec0d                	bnez	s0,10002250 <rf_dcoc_calib_iq_bq+0xc2>
10002218:	a01d                	j	1000223e <rf_dcoc_calib_iq_bq+0xb0>
1000221a:	4592                	lw	a1,4(sp)
1000221c:	95b6                	add	a1,a1,a3
1000221e:	c22e                	sw	a1,4(sp)
10002220:	c036                	sw	a3,0(sp)
10002222:	a8b9                	j	10002280 <rf_dcoc_calib_iq_bq+0xf2>
10002224:	46b2                	lw	a3,12(sp)
10002226:	96b2                	add	a3,a3,a2
10002228:	c636                	sw	a3,12(sp)
1000222a:	c432                	sw	a2,8(sp)
1000222c:	0751                	addi	a4,a4,20
1000222e:	02973493          	sltiu	s1,a4,41
10002232:	07d1                	addi	a5,a5,20
10002234:	0297b413          	sltiu	s0,a5,41
10002238:	d4e9                	beqz	s1,10002202 <rf_dcoc_calib_iq_bq+0x74>
1000223a:	04041b63          	bnez	s0,10002290 <rf_dcoc_calib_iq_bq+0x102>
1000223e:	46c2                	lw	a3,16(sp)
10002240:	429c                	lw	a5,0(a3)
10002242:	777d                	lui	a4,0xfffff
10002244:	073d                	addi	a4,a4,15 # fffff00f <__StackTop+0xdfffb00f>
10002246:	8f7d                	and	a4,a4,a5
10002248:	47b2                	lw	a5,12(sp)
1000224a:	0792                	slli	a5,a5,0x4
1000224c:	8fd9                	or	a5,a5,a4
1000224e:	c29c                	sw	a5,0(a3)
10002250:	3591                	jal	10002094 <get_dc_info_iq>
10002252:	41055713          	srai	a4,a0,0x10
10002256:	01051793          	slli	a5,a0,0x10
1000225a:	87c1                	srai	a5,a5,0x10
1000225c:	4602                	lw	a2,0(sp)
1000225e:	40165693          	srai	a3,a2,0x1
10002262:	02c68763          	beq	a3,a2,10002290 <rf_dcoc_calib_iq_bq+0x102>
10002266:	45a2                	lw	a1,8(sp)
10002268:	4015d613          	srai	a2,a1,0x1
1000226c:	02b60263          	beq	a2,a1,10002290 <rf_dcoc_calib_iq_bq+0x102>
10002270:	00049863          	bnez	s1,10002280 <rf_dcoc_calib_iq_bq+0xf2>
10002274:	fa0743e3          	bltz	a4,1000221a <rf_dcoc_calib_iq_bq+0x8c>
10002278:	4592                	lw	a1,4(sp)
1000227a:	8d95                	sub	a1,a1,a3
1000227c:	c22e                	sw	a1,4(sp)
1000227e:	c036                	sw	a3,0(sp)
10002280:	f455                	bnez	s0,1000222c <rf_dcoc_calib_iq_bq+0x9e>
10002282:	fa07c1e3          	bltz	a5,10002224 <rf_dcoc_calib_iq_bq+0x96>
10002286:	46b2                	lw	a3,12(sp)
10002288:	8e91                	sub	a3,a3,a2
1000228a:	c636                	sw	a3,12(sp)
1000228c:	c432                	sw	a2,8(sp)
1000228e:	bf79                	j	1000222c <rf_dcoc_calib_iq_bq+0x9e>
10002290:	40f2                	lw	ra,28(sp)
10002292:	4462                	lw	s0,24(sp)
10002294:	44d2                	lw	s1,20(sp)
10002296:	6105                	addi	sp,sp,32
10002298:	8082                	ret

1000229a <omw_rf_dcoc_cal>:
1000229a:	1151                	addi	sp,sp,-12
1000229c:	c406                	sw	ra,8(sp)
1000229e:	c222                	sw	s0,4(sp)
100022a0:	c026                	sw	s1,0(sp)
100022a2:	20000737          	lui	a4,0x20000
100022a6:	8660b7b7          	lui	a5,0x8660b
100022aa:	53878793          	addi	a5,a5,1336 # 8660b538 <__StackTop+0x66607538>
100022ae:	3af72823          	sw	a5,944(a4) # 200003b0 <rf_common_desc_rx_setfreq>
100022b2:	20000537          	lui	a0,0x20000
100022b6:	54450513          	addi	a0,a0,1348 # 20000544 <rf_desc_dcoc_calib_rx_on>
100022ba:	0ffff097          	auipc	ra,0xffff
100022be:	c40080e7          	jalr	-960(ra) # 20000efa <start_await_dma>
100022c2:	200017b7          	lui	a5,0x20001
100022c6:	4709                	li	a4,2
100022c8:	6ee78a23          	sb	a4,1780(a5) # 200016f4 <g_rf_cfg+0xc>
100022cc:	42002737          	lui	a4,0x42002
100022d0:	0c472783          	lw	a5,196(a4) # 420020c4 <__StackTop+0x21ffe0c4>
100022d4:	f40006b7          	lui	a3,0xf4000
100022d8:	16fd                	addi	a3,a3,-1 # f3ffffff <__StackTop+0xd3ffbfff>
100022da:	8ff5                	and	a5,a5,a3
100022dc:	080006b7          	lui	a3,0x8000
100022e0:	8fd5                	or	a5,a5,a3
100022e2:	0cf72223          	sw	a5,196(a4)
100022e6:	420016b7          	lui	a3,0x42001
100022ea:	1006a783          	lw	a5,256(a3) # 42001100 <__StackTop+0x21ffd100>
100022ee:	0017e793          	ori	a5,a5,1
100022f2:	10f6a023          	sw	a5,256(a3)
100022f6:	0c072783          	lw	a5,192(a4)
100022fa:	9bbd                	andi	a5,a5,-17
100022fc:	0cf72023          	sw	a5,192(a4)
10002300:	4401                	li	s0,0
10002302:	44a5                	li	s1,9
10002304:	0ff47513          	zext.b	a0,s0
10002308:	3559                	jal	1000218e <rf_dcoc_calib_iq_bq>
1000230a:	0405                	addi	s0,s0,1
1000230c:	fe941ce3          	bne	s0,s1,10002304 <omw_rf_dcoc_cal+0x6a>
10002310:	200016b7          	lui	a3,0x20001
10002314:	6e868693          	addi	a3,a3,1768 # 200016e8 <g_rf_cfg>
10002318:	420027b7          	lui	a5,0x42002
1000231c:	02078793          	addi	a5,a5,32 # 42002020 <__StackTop+0x21ffe020>
10002320:	42002637          	lui	a2,0x42002
10002324:	04460613          	addi	a2,a2,68 # 42002044 <__StackTop+0x21ffe044>
10002328:	4398                	lw	a4,0(a5)
1000232a:	8311                	srli	a4,a4,0x4
1000232c:	00e69723          	sh	a4,14(a3)
10002330:	0791                	addi	a5,a5,4
10002332:	0689                	addi	a3,a3,2
10002334:	fec79ae3          	bne	a5,a2,10002328 <omw_rf_dcoc_cal+0x8e>
10002338:	42002737          	lui	a4,0x42002
1000233c:	0c072783          	lw	a5,192(a4) # 420020c0 <__StackTop+0x21ffe0c0>
10002340:	0107e793          	ori	a5,a5,16
10002344:	0cf72023          	sw	a5,192(a4)
10002348:	42001737          	lui	a4,0x42001
1000234c:	10072783          	lw	a5,256(a4) # 42001100 <__StackTop+0x21ffd100>
10002350:	9bf9                	andi	a5,a5,-2
10002352:	10f72023          	sw	a5,256(a4)
10002356:	20000537          	lui	a0,0x20000
1000235a:	52c50513          	addi	a0,a0,1324 # 2000052c <rf_desc_dcoc_calib_rx_off>
1000235e:	0ffff097          	auipc	ra,0xffff
10002362:	b9c080e7          	jalr	-1124(ra) # 20000efa <start_await_dma>
10002366:	40a2                	lw	ra,8(sp)
10002368:	4412                	lw	s0,4(sp)
1000236a:	4482                	lw	s1,0(sp)
1000236c:	0131                	addi	sp,sp,12
1000236e:	8082                	ret

10002370 <adv_channel_idx_to_channel_num>:
10002370:	02500793          	li	a5,37
10002374:	c905                	beqz	a0,100023a4 <adv_channel_idx_to_channel_num+0x34>
10002376:	fff50793          	addi	a5,a0,-1
1000237a:	0ff7f793          	zext.b	a5,a5
1000237e:	4729                	li	a4,10
10002380:	02f77263          	bgeu	a4,a5,100023a4 <adv_channel_idx_to_channel_num+0x34>
10002384:	47b1                	li	a5,12
10002386:	02f50763          	beq	a0,a5,100023b4 <adv_channel_idx_to_channel_num+0x44>
1000238a:	ff350793          	addi	a5,a0,-13
1000238e:	0ff7f793          	zext.b	a5,a5
10002392:	4765                	li	a4,25
10002394:	00f77a63          	bgeu	a4,a5,100023a8 <adv_channel_idx_to_channel_num+0x38>
10002398:	02700713          	li	a4,39
1000239c:	02500793          	li	a5,37
100023a0:	00e50863          	beq	a0,a4,100023b0 <adv_channel_idx_to_channel_num+0x40>
100023a4:	853e                	mv	a0,a5
100023a6:	8082                	ret
100023a8:	1579                	addi	a0,a0,-2
100023aa:	0ff57793          	zext.b	a5,a0
100023ae:	bfdd                	j	100023a4 <adv_channel_idx_to_channel_num+0x34>
100023b0:	87aa                	mv	a5,a0
100023b2:	bfcd                	j	100023a4 <adv_channel_idx_to_channel_num+0x34>
100023b4:	02600793          	li	a5,38
100023b8:	b7f5                	j	100023a4 <adv_channel_idx_to_channel_num+0x34>

100023ba <rf_2g4_set_idle>:
100023ba:	1151                	addi	sp,sp,-12
100023bc:	c406                	sw	ra,8(sp)
100023be:	30047073          	csrci	mstatus,8
100023c2:	0fffe097          	auipc	ra,0xfffe
100023c6:	7ba080e7          	jalr	1978(ra) # 20000b7c <omw_svc_2g4_set_idle>
100023ca:	30046073          	csrsi	mstatus,8
100023ce:	40a2                	lw	ra,8(sp)
100023d0:	0131                	addi	sp,sp,12
100023d2:	8082                	ret

100023d4 <rf_2g4_rx_data>:
100023d4:	1141                	addi	sp,sp,-16
100023d6:	c606                	sw	ra,12(sp)
100023d8:	c422                	sw	s0,8(sp)
100023da:	c226                	sw	s1,4(sp)
100023dc:	84aa                	mv	s1,a0
100023de:	842e                	mv	s0,a1
100023e0:	c032                	sw	a2,0(sp)
100023e2:	200017b7          	lui	a5,0x20001
100023e6:	740780a3          	sb	zero,1857(a5) # 20001741 <tx_restart_flag>
100023ea:	200017b7          	lui	a5,0x20001
100023ee:	7097c783          	lbu	a5,1801(a5) # 20001709 <current_tx_rx_switch_flag>
100023f2:	0ff7f793          	zext.b	a5,a5
100023f6:	4705                	li	a4,1
100023f8:	02e78d63          	beq	a5,a4,10002432 <rf_2g4_rx_data+0x5e>
100023fc:	4702                	lw	a4,0(sp)
100023fe:	0ff77513          	zext.b	a0,a4
10002402:	200017b7          	lui	a5,0x20001
10002406:	70a78423          	sb	a0,1800(a5) # 20001708 <current_2g_4chl>
1000240a:	200007b7          	lui	a5,0x20000
1000240e:	56879f23          	sh	s0,1406(a5) # 2000057e <rf_2g4_rx_data_length>
10002412:	200017b7          	lui	a5,0x20001
10002416:	700784a3          	sb	zero,1801(a5) # 20001709 <current_tx_rx_switch_flag>
1000241a:	200017b7          	lui	a5,0x20001
1000241e:	7407c783          	lbu	a5,1856(a5) # 20001740 <rx_restart_flag>
10002422:	0ff7f793          	zext.b	a5,a5
10002426:	cf81                	beqz	a5,1000243e <rf_2g4_rx_data+0x6a>
10002428:	40b2                	lw	ra,12(sp)
1000242a:	4422                	lw	s0,8(sp)
1000242c:	4492                	lw	s1,4(sp)
1000242e:	0141                	addi	sp,sp,16
10002430:	8082                	ret
10002432:	3761                	jal	100023ba <rf_2g4_set_idle>
10002434:	200017b7          	lui	a5,0x20001
10002438:	74078023          	sb	zero,1856(a5) # 20001740 <rx_restart_flag>
1000243c:	b7c1                	j	100023fc <rf_2g4_rx_data+0x28>
1000243e:	30047073          	csrci	mstatus,8
10002442:	0ff77793          	zext.b	a5,a4
10002446:	0786                	slli	a5,a5,0x1
10002448:	02678793          	addi	a5,a5,38
1000244c:	20000437          	lui	s0,0x20000
10002450:	57c40413          	addi	s0,s0,1404 # 2000057c <adv_channel_idx>
10002454:	00f41023          	sh	a5,0(s0)
10002458:	3f21                	jal	10002370 <adv_channel_idx_to_channel_num>
1000245a:	200007b7          	lui	a5,0x20000
1000245e:	58078793          	addi	a5,a5,1408 # 20000580 <whiten_chl>
10002462:	00a78023          	sb	a0,0(a5)
10002466:	20001737          	lui	a4,0x20001
1000246a:	74070123          	sb	zero,1858(a4) # 20001742 <tx_rx_cfg_mode>
1000246e:	20000737          	lui	a4,0x20000
10002472:	57e75583          	lhu	a1,1406(a4) # 2000057e <rf_2g4_rx_data_length>
10002476:	00045603          	lhu	a2,0(s0)
1000247a:	0007c683          	lbu	a3,0(a5)
1000247e:	0ff6f693          	zext.b	a3,a3
10002482:	0642                	slli	a2,a2,0x10
10002484:	8241                	srli	a2,a2,0x10
10002486:	05c2                	slli	a1,a1,0x10
10002488:	81c1                	srli	a1,a1,0x10
1000248a:	00248513          	addi	a0,s1,2
1000248e:	0fffe097          	auipc	ra,0xfffe
10002492:	572080e7          	jalr	1394(ra) # 20000a00 <omw_svc_2g4_rx_data>
10002496:	200017b7          	lui	a5,0x20001
1000249a:	7097a623          	sw	s1,1804(a5) # 2000170c <ptr_rx_data>
1000249e:	200017b7          	lui	a5,0x20001
100024a2:	4705                	li	a4,1
100024a4:	5b478793          	addi	a5,a5,1460 # 200015b4 <rf_2g4_mgr>
100024a8:	02e78fa3          	sb	a4,63(a5)
100024ac:	200017b7          	lui	a5,0x20001
100024b0:	74e78023          	sb	a4,1856(a5) # 20001740 <rx_restart_flag>
100024b4:	30046073          	csrsi	mstatus,8
100024b8:	bf85                	j	10002428 <rf_2g4_rx_data+0x54>

100024ba <rf_2g4_rx_start>:
100024ba:	200017b7          	lui	a5,0x20001
100024be:	70c7a783          	lw	a5,1804(a5) # 2000170c <ptr_rx_data>
100024c2:	e391                	bnez	a5,100024c6 <rf_2g4_rx_start+0xc>
100024c4:	8082                	ret
100024c6:	1151                	addi	sp,sp,-12
100024c8:	c406                	sw	ra,8(sp)
100024ca:	862a                	mv	a2,a0
100024cc:	200017b7          	lui	a5,0x20001
100024d0:	70c7a503          	lw	a0,1804(a5) # 2000170c <ptr_rx_data>
100024d4:	200007b7          	lui	a5,0x20000
100024d8:	57e7d583          	lhu	a1,1406(a5) # 2000057e <rf_2g4_rx_data_length>
100024dc:	05c2                	slli	a1,a1,0x10
100024de:	81c1                	srli	a1,a1,0x10
100024e0:	3dd5                	jal	100023d4 <rf_2g4_rx_data>
100024e2:	40a2                	lw	ra,8(sp)
100024e4:	0131                	addi	sp,sp,12
100024e6:	8082                	ret

100024e8 <rf_2g4_set_tx_power>:
100024e8:	01950713          	addi	a4,a0,25
100024ec:	02500793          	li	a5,37
100024f0:	00e7f363          	bgeu	a5,a4,100024f6 <rf_2g4_set_tx_power+0xe>
100024f4:	8082                	ret
100024f6:	1151                	addi	sp,sp,-12
100024f8:	c406                	sw	ra,8(sp)
100024fa:	c222                	sw	s0,4(sp)
100024fc:	842a                	mv	s0,a0
100024fe:	a64ff0ef          	jal	10001762 <omw_rf_set_tx_pwr_lvl>
10002502:	200017b7          	lui	a5,0x20001
10002506:	7287ae23          	sw	s0,1852(a5) # 2000173c <rf_current_power>
1000250a:	40a2                	lw	ra,8(sp)
1000250c:	4412                	lw	s0,4(sp)
1000250e:	0131                	addi	sp,sp,12
10002510:	8082                	ret

10002512 <rf_get_rssi>:
10002512:	1151                	addi	sp,sp,-12
10002514:	c406                	sw	ra,8(sp)
10002516:	940ff0ef          	jal	10001656 <omw_rf_get_rssi>
1000251a:	40a2                	lw	ra,8(sp)
1000251c:	0131                	addi	sp,sp,12
1000251e:	8082                	ret

10002520 <rf_2g4_init>:
10002520:	fa810113          	addi	sp,sp,-88
10002524:	ca86                	sw	ra,84(sp)
10002526:	c8a2                	sw	s0,80(sp)
10002528:	30047073          	csrci	mstatus,8
1000252c:	960ff0ef          	jal	1000168c <omw_rf_init>
10002530:	20001737          	lui	a4,0x20001
10002534:	200017b7          	lui	a5,0x20001
10002538:	71478793          	addi	a5,a5,1812 # 20001714 <rf_2g4_rx_data_buf>
1000253c:	5af72823          	sw	a5,1456(a4) # 200015b0 <rf_2g4_fifo>
10002540:	20001437          	lui	s0,0x20001
10002544:	5b440413          	addi	s0,s0,1460 # 200015b4 <rf_2g4_mgr>
10002548:	200017b7          	lui	a5,0x20001
1000254c:	7087a823          	sw	s0,1808(a5) # 20001710 <rf_2g4_para>
10002550:	04a00613          	li	a2,74
10002554:	4581                	li	a1,0
10002556:	850a                	mv	a0,sp
10002558:	28d5                	jal	1000264c <memset>
1000255a:	03c00793          	li	a5,60
1000255e:	00f11023          	sh	a5,0(sp)
10002562:	4785                	li	a5,1
10002564:	00f101a3          	sb	a5,3(sp)
10002568:	8e89c737          	lui	a4,0x8e89c
1000256c:	ed670713          	addi	a4,a4,-298 # 8e89bed6 <__StackTop+0x6e897ed6>
10002570:	c23a                	sw	a4,4(sp)
10002572:	4711                	li	a4,4
10002574:	00e10623          	sb	a4,12(sp)
10002578:	02000713          	li	a4,32
1000257c:	00e106a3          	sb	a4,13(sp)
10002580:	04e00713          	li	a4,78
10002584:	00e10723          	sb	a4,14(sp)
10002588:	00f107a3          	sb	a5,15(sp)
1000258c:	02500713          	li	a4,37
10002590:	00e10823          	sb	a4,16(sp)
10002594:	00f10923          	sb	a5,18(sp)
10002598:	478d                	li	a5,3
1000259a:	00f109a3          	sb	a5,19(sp)
1000259e:	005557b7          	lui	a5,0x555
100025a2:	55578793          	addi	a5,a5,1365 # 555555 <__ROM_SIZE+0x515555>
100025a6:	ca3e                	sw	a5,20(sp)
100025a8:	010007b7          	lui	a5,0x1000
100025ac:	65b78793          	addi	a5,a5,1627 # 100065b <__ROM_SIZE+0xfc065b>
100025b0:	cc3e                	sw	a5,24(sp)
100025b2:	47a1                	li	a5,8
100025b4:	00f10e23          	sb	a5,28(sp)
100025b8:	00f10ea3          	sb	a5,29(sp)
100025bc:	04200793          	li	a5,66
100025c0:	00f10f23          	sb	a5,30(sp)
100025c4:	02700793          	li	a5,39
100025c8:	02f102a3          	sb	a5,37(sp)
100025cc:	850a                	mv	a0,sp
100025ce:	850ff0ef          	jal	1000161e <omw_svc_2g4_init>
100025d2:	4501                	li	a0,0
100025d4:	98eff0ef          	jal	10001762 <omw_rf_set_tx_pwr_lvl>
100025d8:	d89fe0ef          	jal	10001360 <RF_2G4_PrepareStart>
100025dc:	b3ffe0ef          	jal	1000111a <RF_2G4_UpdateDesc_TxPkt>
100025e0:	ecdfe0ef          	jal	100014ac <RF_2G4_UpdateDesc_RxPkt>
100025e4:	400807b7          	lui	a5,0x40080
100025e8:	07a00713          	li	a4,122
100025ec:	c398                	sw	a4,0(a5)
100025ee:	4505                	li	a0,1
100025f0:	0fffe097          	auipc	ra,0xfffe
100025f4:	566080e7          	jalr	1382(ra) # 20000b56 <omw_svc_2g4_en_whiten_rx>
100025f8:	4505                	li	a0,1
100025fa:	0fffe097          	auipc	ra,0xfffe
100025fe:	536080e7          	jalr	1334(ra) # 20000b30 <omw_svc_2g4_en_whiten_tx>
10002602:	30046073          	csrsi	mstatus,8
10002606:	02040fa3          	sb	zero,63(s0)
1000260a:	200017b7          	lui	a5,0x20001
1000260e:	700784a3          	sb	zero,1801(a5) # 20001709 <current_tx_rx_switch_flag>
10002612:	200017b7          	lui	a5,0x20001
10002616:	74078023          	sb	zero,1856(a5) # 20001740 <rx_restart_flag>
1000261a:	200017b7          	lui	a5,0x20001
1000261e:	740780a3          	sb	zero,1857(a5) # 20001741 <tx_restart_flag>
10002622:	200017b7          	lui	a5,0x20001
10002626:	74078123          	sb	zero,1858(a5) # 20001742 <tx_rx_cfg_mode>
1000262a:	40d6                	lw	ra,84(sp)
1000262c:	4446                	lw	s0,80(sp)
1000262e:	05810113          	addi	sp,sp,88
10002632:	8082                	ret

10002634 <memcpy>:
10002634:	832a                	mv	t1,a0
10002636:	ca09                	beqz	a2,10002648 <memcpy+0x14>
10002638:	00058383          	lb	t2,0(a1)
1000263c:	00730023          	sb	t2,0(t1)
10002640:	167d                	addi	a2,a2,-1
10002642:	0305                	addi	t1,t1,1
10002644:	0585                	addi	a1,a1,1
10002646:	fa6d                	bnez	a2,10002638 <memcpy+0x4>
10002648:	8082                	ret
	...

1000264c <memset>:
1000264c:	832a                	mv	t1,a0
1000264e:	c611                	beqz	a2,1000265a <memset+0xe>
10002650:	00b30023          	sb	a1,0(t1)
10002654:	167d                	addi	a2,a2,-1
10002656:	0305                	addi	t1,t1,1
10002658:	fe65                	bnez	a2,10002650 <memset+0x4>
1000265a:	8082                	ret
	...
10002664:	3130                	.insn	2, 0x3130
10002666:	3332                	.insn	2, 0x3332
10002668:	3534                	.insn	2, 0x3534
1000266a:	3736                	.insn	2, 0x3736
1000266c:	3938                	.insn	2, 0x3938
1000266e:	6261                	lui	tp,0x18
10002670:	66656463          	bltu	a0,t1,10002cd8 <__etext+0x560>
10002674:	0000                	unimp
10002676:	0000                	unimp
10002678:	3130                	.insn	2, 0x3130
1000267a:	3332                	.insn	2, 0x3332
1000267c:	3534                	.insn	2, 0x3534
1000267e:	3736                	.insn	2, 0x3736
10002680:	3938                	.insn	2, 0x3938
10002682:	4241                	li	tp,16
10002684:	46454443          	.insn	4, 0x46454443
10002688:	0000                	unimp
1000268a:	0000                	unimp
1000268c:	5245                	li	tp,-15
1000268e:	4f52                	lw	t5,20(sp)
10002690:	0052                	c.slli	zero,0x14
10002692:	0000                	unimp
10002694:	6672                	.insn	2, 0x6672
10002696:	7220                	.insn	2, 0x7220
10002698:	2078                	.insn	2, 0x2078
1000269a:	6164                	.insn	2, 0x6164
1000269c:	6174                	.insn	2, 0x6174
1000269e:	7220                	.insn	2, 0x7220
100026a0:	6365                	lui	t1,0x19
100026a2:	3a76                	.insn	2, 0x3a76
100026a4:	0020                	addi	s0,sp,8
100026a6:	0000                	unimp
100026a8:	7825                	lui	a6,0xfffe9
100026aa:	0020                	addi	s0,sp,8
100026ac:	200a                	.insn	2, 0x200a
100026ae:	5352                	lw	t1,52(sp)
100026b0:	253a4953          	.insn	4, 0x253a4953
100026b4:	2064                	.insn	2, 0x2064
100026b6:	000a                	c.slli	zero,0x2
100026b8:	5f4b4453          	.insn	4, 0x5f4b4453
100026bc:	4556                	lw	a0,84(sp)
100026be:	5352                	lw	t1,52(sp)
100026c0:	4f49                	li	t5,18
100026c2:	3a4e                	.insn	2, 0x3a4e
100026c4:	7825                	lui	a6,0xfffe9
100026c6:	0a20                	addi	s0,sp,280
100026c8:	0000                	unimp
100026ca:	0000                	unimp
100026cc:	5f4b4453          	.insn	4, 0x5f4b4453
100026d0:	4144                	lw	s1,4(a0)
100026d2:	4554                	lw	a3,12(a0)
100026d4:	253a                	.insn	2, 0x253a
100026d6:	2078                	.insn	2, 0x2078
100026d8:	000a                	c.slli	zero,0x2
100026da:	0000                	unimp
100026dc:	7872                	.insn	2, 0x7872
100026de:	6c20                	.insn	2, 0x6c20
100026e0:	0a706f6f          	jal	t5,10008f86 <__etext+0x680e>
100026e4:	0000                	unimp
100026e6:	0000                	unimp
100026e8:	000a                	c.slli	zero,0x2
100026ea:	0000                	unimp
100026ec:	0258                	addi	a4,sp,260
100026ee:	1000                	addi	s0,sp,32
100026f0:	026e                	slli	tp,tp,0x1b
100026f2:	1000                	addi	s0,sp,32
100026f4:	035a                	slli	t1,t1,0x16
100026f6:	1000                	addi	s0,sp,32
100026f8:	035a                	slli	t1,t1,0x16
100026fa:	1000                	addi	s0,sp,32
100026fc:	035a                	slli	t1,t1,0x16
100026fe:	1000                	addi	s0,sp,32
10002700:	035a                	slli	t1,t1,0x16
10002702:	1000                	addi	s0,sp,32
10002704:	035a                	slli	t1,t1,0x16
10002706:	1000                	addi	s0,sp,32
10002708:	035a                	slli	t1,t1,0x16
1000270a:	1000                	addi	s0,sp,32
1000270c:	035a                	slli	t1,t1,0x16
1000270e:	1000                	addi	s0,sp,32
10002710:	0254                	addi	a3,sp,260
10002712:	1000                	addi	s0,sp,32
10002714:	035a                	slli	t1,t1,0x16
10002716:	1000                	addi	s0,sp,32
10002718:	035a                	slli	t1,t1,0x16
1000271a:	1000                	addi	s0,sp,32
1000271c:	035a                	slli	t1,t1,0x16
1000271e:	1000                	addi	s0,sp,32
10002720:	02ce                	slli	t0,t0,0x13
10002722:	1000                	addi	s0,sp,32
10002724:	035a                	slli	t1,t1,0x16
10002726:	1000                	addi	s0,sp,32
10002728:	035a                	slli	t1,t1,0x16
1000272a:	1000                	addi	s0,sp,32
1000272c:	0282                	c.slli64	t0
1000272e:	1000                	addi	s0,sp,32
10002730:	035a                	slli	t1,t1,0x16
10002732:	1000                	addi	s0,sp,32
10002734:	02c4                	addi	s1,sp,324
10002736:	1000                	addi	s0,sp,32
10002738:	035a                	slli	t1,t1,0x16
1000273a:	1000                	addi	s0,sp,32
1000273c:	035a                	slli	t1,t1,0x16
1000273e:	1000                	addi	s0,sp,32
10002740:	02ce                	slli	t0,t0,0x13
10002742:	1000                	addi	s0,sp,32
10002744:	035a                	slli	t1,t1,0x16
10002746:	1000                	addi	s0,sp,32
10002748:	026e                	slli	tp,tp,0x1b
1000274a:	1000                	addi	s0,sp,32

1000274c <freq_ratios>:
1000274c:	0101 0101 0402 1408 6428 00fa               ........(d..

10002758 <rssi_thresholds>:
10002758:	0309 0368 03d2 0449 04cf 0566               ..h...I...f.

Disassembly of section .data:

20000000 <__VECTOR_TABLE>:
	...
2000000c:	0608 1000 0000 0000 0000 0000 0000 0000     ................
2000001c:	0608 1000 0000 0000 0000 0000 0000 0000     ................
2000002c:	0608 1000 0000 0000 0000 0000 0000 0000     ................
2000003c:	0000 0000 036c 1000 0608 1000 060c 2000     ....l.......... 
2000004c:	0608 1000 0608 1000 0608 1000 0608 1000     ................
2000005c:	0608 1000 0608 1000 0368 1000 0608 1000     ........h.......
2000006c:	0608 1000 0608 1000 0608 1000 0608 1000     ................
2000007c:	0608 1000 0370 1000 0608 1000 0608 1000     ....p...........
2000008c:	0608 1000 0608 1000 0608 1000 0608 1000     ................
2000009c:	0608 1000 0374 1000 0388 1000 03d2 1000     ....t...........
200000ac:	03d6 1000 03da 1000 03de 1000 03e2 1000     ................
200000bc:	03e6 1000                                   ....

200000c0 <is_rx>:
200000c0:	0001 0000                                   ....

200000c4 <reversed_access>:
200000c4:	15bc 2000                                   ... 

200000c8 <rf_2g4_call_desc_list_rx>:
200000c8:	0000 0000 5000 0001 15ad 2000 2000 0001     .....P..... . ..
200000d8:	03b0 2000 6000 0000 0128 2000 6000 0000     ... .`..(.. .`..
200000e8:	15ad 2000 2000 0000 0130 2000 6008 0000     ... . ..0.. .`..

200000f8 <rf_2g4_call_desc_list_tx>:
200000f8:	0000 0000 5000 0001 15ad 2000 2000 0001     .....P..... . ..
20000108:	0440 2000 6000 0000 0128 2000 6000 0000     @.. .`..(.. .`..
20000118:	15ad 2000 2000 0000 0190 2000 6008 0000     ... . ..... .`..

20000128 <rf_2g4_common_desc_pll_delay>:
20000128:	0000 0000 5008 001e                         .....P..

20000130 <rf_call_desc_list_rx_process>:
20000130:	0238 2000 6000 0000 0368 2000 6000 0000     8.. .`..h.. .`..
20000140:	0210 2000 6000 0000 1698 2000 6000 0000     ... .`..... .`..
20000150:	0248 2000 6000 0000 0228 2000 6000 0000     H.. .`..(.. .`..
20000160:	0000 0000 6000 0000 0220 2000 6000 0000     .....`.. .. .`..
20000170:	0240 2000 6000 0000 15ad 2000 2000 0001     @.. .`..... . ..
20000180:	0348 2000 6000 0000 15ad 2000 2008 0000     H.. .`..... . ..

20000190 <rf_call_desc_list_tx_process>:
20000190:	0238 2000 6000 0000 03a0 2000 6000 0000     8.. .`..... .`..
200001a0:	16b0 2000 6000 0000 0260 2000 6000 0000     ... .`..`.. .`..
200001b0:	0270 2000 6000 0000 0290 2000 6000 0000     p.. .`..... .`..
200001c0:	02a8 2000 6000 0000 0000 0000 6000 0000     ... .`.......`..
200001d0:	15ad 2000 2000 0001 0298 2000 6000 0000     ... . ..... .`..
200001e0:	0268 2000 6000 0000 0230 2000 6000 0000     h.. .`..0.. .`..
200001f0:	0250 2000 6000 0000 0220 2000 6000 0000     P.. .`.. .. .`..
20000200:	0388 2000 6000 0000 15ad 2000 2008 0000     ... .`..... . ..

20000210 <rf_common_desc_coded_recal>:
20000210:	0000 0000 5008 0001 0000 0000 0000 0000     .....P..........

20000220 <rf_common_desc_mdm_off>:
20000220:	1000 4200 2008 0000                         ...B. ..

20000228 <rf_common_desc_mdm_rxon>:
20000228:	1000 4200 2008 000c                         ...B. ..

20000230 <rf_common_desc_mdm_txoff>:
20000230:	1000 4200 2008 0001                         ...B. ..

20000238 <rf_common_desc_resetmdm>:
20000238:	0000 4200 2008 0006                         ...B. ..

20000240 <rf_common_desc_rf_off>:
20000240:	0084 4200 2008 0000                         ...B. ..

20000248 <rf_common_desc_rf_rxon>:
20000248:	0084 4200 2008 0001                         ...B. ..

20000250 <rf_common_desc_rf_tx_dac_off>:
20000250:	2015 4200 3040 0200 0084 4200 3048 0200     . .B@0.....BH0..

20000260 <rf_common_desc_rf_tx_dac_on>:
20000260:	0084 4200 3048 0202                         ...BH0..

20000268 <rf_common_desc_rf_tx_pa_off>:
20000268:	2015 4200 3048 0500                         . .BH0..

20000270 <rf_common_desc_rf_tx_pa_on>:
20000270:	2015 4200 3048 0101                         . .BH0..

20000278 <rf_common_desc_setfreq>:
20000278:	1000 4200 2000 0000 0000 4200 2000 0006     ...B. .....B. ..
20000288:	0000 0000 5008 0001                         .....P..

20000290 <rf_common_desc_tx_carrier>:
20000290:	16c8 2000 1008 0007                         ... ....

20000298 <rf_common_desc_tx_end_delay>:
20000298:	0000 0000 5008 0005                         .....P..

200002a0 <dynamic_agc_ctrl_status>:
200002a0:	0001 0000                                   ....

200002a4 <g_lp>:
200002a4:	2b15 000b                                   .+..

200002a8 <rf_common_desc_mdm_txon_ext>:
200002a8:	1000 4200 2000 0003 0000 0000 5080 0002     ...B. .......P..
200002b8:	1027 4200 3048 8000                         '..BH0..

200002c0 <rf_common_desc_pll_on_3>:
200002c0:	200c 4200 2080 00ff 0000 0000 5000 000a     . .B. .......P..
200002d0:	2004 4200 3040 0400 200c 4200 3040 0100     . .B@0... .B@0..
200002e0:	2018 4200 3040 0100 2018 4200 3040 0101     . .B@0... .B@0..
200002f0:	2018 4200 3040 0200 2018 4200 3040 0202     . .B@0... .B@0..
20000300:	2018 4200 3040 0200 0278 2000 6008 0000     . .B@0..x.. .`..

20000310 <rf_common_desc_rfpll_off>:
20000310:	2018 4200 3040 0100 2000 4200 3040 0100     . .B@0... .B@0..
20000320:	200c 4200 2080 0000 2004 4200 3040 0100     . .B. ... .B@0..
20000330:	2004 4200 3040 0200 2004 4200 3040 fc00     . .B@0... .B@0..
20000340:	2005 4200 3048 0100                         . .BH0..

20000348 <rf_common_desc_rfrx_off>:
20000348:	2008 4200 3040 8080 2009 4200 3040 0702     . .B@0... .B@0..
20000358:	2010 4200 2080 0000 0310 2000 6008 0000     . .B. ..... .`..

20000368 <rf_common_desc_rfrx_on>:
20000368:	20d2 4200 3040 0f0f 2008 4200 3040 8080     . .B@0... .B@0..
20000378:	2009 4200 3040 0701 2010 4200 2088 01ff     . .B@0... .B. ..

20000388 <rf_common_desc_rftx_off>:
20000388:	0105 4008 3040 1f05 2008 4200 3040 3f00     ...@@0... .B@0.?
20000398:	0310 2000 6008 0000                         ... .`..

200003a0 <rf_common_desc_rftx_on>:
200003a0:	2008 4200 3040 3f1e 20d2 4200 3048 0f03     . .B@0.?. .BH0..

200003b0 <rf_common_desc_rx_setfreq>:
200003b0:	0000 0000 2020 1024 20dc 4200 3040 c080     ....  $.. .B@0..
200003c0:	20dd 4200 3040 0701 20dc 4200 3040 3c3c     . .B@0... .B@0<<
200003d0:	20e4 4200 3040 1c0c 20de 4200 3040 0404     . .B@0... .B@0..
200003e0:	2009 4200 3040 7820 2009 4200 3040 8000     . .B@0 x. .B@0..
200003f0:	200a 4200 3040 0702 20dd 4200 3040 0800     . .B@0... .B@0..
20000400:	20e2 4200 3040 8000 20e3 4200 3040 0300     . .B@0... .B@0..
20000410:	2000 4200 3040 0101 2004 4200 3040 0101     . .B@0... .B@0..
20000420:	2004 4200 3040 fcfc 2005 4200 3040 0101     . .B@0... .B@0..
20000430:	201c 4200 3040 1000 02c0 2000 6008 0000     . .B@0..... .`..

20000440 <rf_common_desc_tx_setfreq>:
20000440:	0000 0000 2020 1024 20dc 4200 3040 c000     ....  $.. .B@0..
20000450:	20dd 4200 3040 0700 20dc 4200 3040 3c3c     . .B@0... .B@0<<
20000460:	20e4 4200 3040 1c08 20de 4200 3040 0404     . .B@0... .B@0..
20000470:	2009 4200 3040 7830 2009 4200 3040 8080     . .B@00x. .B@0..
20000480:	200a 4200 3040 0702 0105 4008 3040 1f10     . .B@0.....@@0..
20000490:	20dd 4200 3040 0808 20e2 4200 3040 8080     . .B@0... .B@0..
200004a0:	20e3 4200 3040 0303 2000 4200 3040 0101     . .B@0... .B@0..
200004b0:	2004 4200 2080 03ff 2015 4200 3040 0606     . .B. ... .B@0..
200004c0:	201c 4200 3040 1010 1027 4200 3040 8080     . .B@0..'..B@0..
200004d0:	02c0 2000 6008 0000                         ... .`..

200004d8 <rf_pwr_lvl_map_0>:
200004d8:	100e 101a 101d 1029 102b 102d 1039 103a     ......).+.-.9.:.
200004e8:	103b 103d 184d 1888 1889 188a 188b 188c     ;.=.M...........
200004f8:	188d 18ca 18cb 18cc 18ce 190c 190d 194c     ..............L.
20000508:	194d 198d 19cd 1a0d 1a4d 1a8d 1acd 1b4d     M.......M.....M.
20000518:	1bcd 1ccd 1e4d 1fce 1fce 0000               ....M.......

20000524 <rf_pwr_lvl_map_1>:
20000524:	0080 0082 008a                              ......

2000052a <rf_wb_sat_th>:
2000052a:	0070                                        p.

2000052c <rf_desc_dcoc_calib_rx_off>:
2000052c:	0220 2000 6000 0000 0240 2000 6000 0000      .. .`..@.. .`..
2000053c:	0348 2000 6008 0000                         H.. .`..

20000544 <rf_desc_dcoc_calib_rx_on>:
20000544:	03b0 2000 6000 0000 0000 0000 5000 0032     ... .`.......P2.
20000554:	0238 2000 6000 0000 0368 2000 6000 0000     8.. .`..h.. .`..
20000564:	1004 4200 2000 0001 0248 2000 6000 0000     ...B. ..H.. .`..
20000574:	0228 2000 6008 0000                         (.. .`..

2000057c <adv_channel_idx>:
2000057c:	0026                                        &.

2000057e <rf_2g4_rx_data_length>:
2000057e:	0027                                        '.

20000580 <whiten_chl>:
20000580:	0025 0000                                   %...

20000584 <rf_2g4_rx_handler>:
{
20000584:	1141                	addi	sp,sp,-16
20000586:	c422                	sw	s0,8(sp)
20000588:	c226                	sw	s1,4(sp)
2000058a:	c606                	sw	ra,12(sp)
	if (rx_data[5] == 0xff)
2000058c:	00554703          	lbu	a4,5(a0)
20000590:	0ff00793          	li	a5,255
{
20000594:	842a                	mv	s0,a0
20000596:	84ae                	mv	s1,a1
	if (rx_data[5] == 0xff)
20000598:	02f71a63          	bne	a4,a5,200005cc <rf_2g4_rx_handler+0x48>
		log_printf("rf rx data recv: ");
2000059c:	10002537          	lui	a0,0x10002
200005a0:	69450513          	addi	a0,a0,1684 # 10002694 <memset+0x48>
200005a4:	f0000097          	auipc	ra,0xf0000
200005a8:	b66080e7          	jalr	-1178(ra) # 1000010a <log_printf>
		for(int i=0;i<rx_len;i++)
200005ac:	4781                	li	a5,0
200005ae:	0297cd63          	blt	a5,s1,200005e8 <rf_2g4_rx_handler+0x64>
		log_printf("\n RSSI:%d \n",rf_get_rssi());
200005b2:	f0002097          	auipc	ra,0xf0002
200005b6:	f60080e7          	jalr	-160(ra) # 10002512 <rf_get_rssi>
200005ba:	85aa                	mv	a1,a0
200005bc:	10002537          	lui	a0,0x10002
200005c0:	6ac50513          	addi	a0,a0,1708 # 100026ac <memset+0x60>
200005c4:	f0000097          	auipc	ra,0xf0000
200005c8:	b46080e7          	jalr	-1210(ra) # 1000010a <log_printf>
	memcpy(adv_rx_data_buf,rx_data,rx_len);
200005cc:	85a2                	mv	a1,s0
}
200005ce:	4422                	lw	s0,8(sp)
200005d0:	40b2                	lw	ra,12(sp)
	memcpy(adv_rx_data_buf,rx_data,rx_len);
200005d2:	8626                	mv	a2,s1
}
200005d4:	4492                	lw	s1,4(sp)
	memcpy(adv_rx_data_buf,rx_data,rx_len);
200005d6:	20001537          	lui	a0,0x20001
200005da:	52450513          	addi	a0,a0,1316 # 20001524 <__data_end__>
}
200005de:	0141                	addi	sp,sp,16
	memcpy(adv_rx_data_buf,rx_data,rx_len);
200005e0:	f0002317          	auipc	t1,0xf0002
200005e4:	05430067          	jr	84(t1) # 10002634 <memcpy>
			log_printf("%x ",rx_data[i]);
200005e8:	00f40733          	add	a4,s0,a5
200005ec:	00074583          	lbu	a1,0(a4)
200005f0:	10002537          	lui	a0,0x10002
200005f4:	6a850513          	addi	a0,a0,1704 # 100026a8 <memset+0x5c>
200005f8:	c03e                	sw	a5,0(sp)
200005fa:	f0000097          	auipc	ra,0xf0000
200005fe:	b10080e7          	jalr	-1264(ra) # 1000010a <log_printf>
		for(int i=0;i<rx_len;i++)
20000602:	4782                	lw	a5,0(sp)
20000604:	0785                	addi	a5,a5,1
20000606:	b765                	j	200005ae <rf_2g4_rx_handler+0x2a>

20000608 <sleep_wakeup_handler>:
}
20000608:	4505                	li	a0,1
2000060a:	8082                	ret

2000060c <RADIO_DMA_Handler>:
{
2000060c:	fd810113          	addi	sp,sp,-40
20000610:	d206                	sw	ra,36(sp)
20000612:	d016                	sw	t0,32(sp)
20000614:	ce1a                	sw	t1,28(sp)
20000616:	cc1e                	sw	t2,24(sp)
20000618:	ca2a                	sw	a0,20(sp)
2000061a:	c82e                	sw	a1,16(sp)
2000061c:	c632                	sw	a2,12(sp)
2000061e:	c436                	sw	a3,8(sp)
20000620:	c23a                	sw	a4,4(sp)
20000622:	c03e                	sw	a5,0(sp)
    RF_2G4_RADIO_Handler();
20000624:	22d9                	jal	200007ea <RF_2G4_RADIO_Handler>
}
20000626:	5092                	lw	ra,36(sp)
20000628:	5282                	lw	t0,32(sp)
2000062a:	4372                	lw	t1,28(sp)
2000062c:	43e2                	lw	t2,24(sp)
2000062e:	4552                	lw	a0,20(sp)
20000630:	45c2                	lw	a1,16(sp)
20000632:	4632                	lw	a2,12(sp)
20000634:	46a2                	lw	a3,8(sp)
20000636:	4712                	lw	a4,4(sp)
20000638:	4782                	lw	a5,0(sp)
2000063a:	02810113          	addi	sp,sp,40
2000063e:	30200073          	mret

20000642 <poweron_unused_gpio_mask_parse_and_set>:
20000642:	1171                	addi	sp,sp,-4
20000644:	c022                	sw	s0,0(sp)
20000646:	40010337          	lui	t1,0x40010
2000064a:	03032703          	lw	a4,48(t1) # 40010030 <__StackTop+0x2000c030>
2000064e:	fff54793          	not	a5,a0
20000652:	8ff9                	and	a5,a5,a4
20000654:	02f32823          	sw	a5,48(t1)
20000658:	20030313          	addi	t1,t1,512
2000065c:	4291                	li	t0,4
2000065e:	40010437          	lui	s0,0x40010
20000662:	21840413          	addi	s0,s0,536 # 40010218 <__StackTop+0x2000c218>
20000666:	a025                	j	2000068e <poweron_unused_gpio_mask_parse_and_set+0x4c>
20000668:	8105                	srli	a0,a0,0x1
2000066a:	0722                	slli	a4,a4,0x8
2000066c:	06a2                	slli	a3,a3,0x8
2000066e:	0785                	addi	a5,a5,1
20000670:	00578a63          	beq	a5,t0,20000684 <poweron_unused_gpio_mask_parse_and_set+0x42>
20000674:	00157593          	andi	a1,a0,1
20000678:	d9e5                	beqz	a1,20000668 <poweron_unused_gpio_mask_parse_and_set+0x26>
2000067a:	fff74593          	not	a1,a4
2000067e:	8e6d                	and	a2,a2,a1
20000680:	8e55                	or	a2,a2,a3
20000682:	b7dd                	j	20000668 <poweron_unused_gpio_mask_parse_and_set+0x26>
20000684:	00c3a023          	sw	a2,0(t2)
20000688:	0311                	addi	t1,t1,4
2000068a:	00830b63          	beq	t1,s0,200006a0 <poweron_unused_gpio_mask_parse_and_set+0x5e>
2000068e:	839a                	mv	t2,t1
20000690:	00032603          	lw	a2,0(t1)
20000694:	0a000693          	li	a3,160
20000698:	0ff00713          	li	a4,255
2000069c:	4781                	li	a5,0
2000069e:	bfd9                	j	20000674 <poweron_unused_gpio_mask_parse_and_set+0x32>
200006a0:	4402                	lw	s0,0(sp)
200006a2:	0111                	addi	sp,sp,4
200006a4:	8082                	ret

200006a6 <delay_us>:
200006a6:	1171                	addi	sp,sp,-4
200006a8:	420007b7          	lui	a5,0x42000
200006ac:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
200006b0:	c03e                	sw	a5,0(sp)
200006b2:	420006b7          	lui	a3,0x42000
200006b6:	1046a783          	lw	a5,260(a3) # 42000104 <__StackTop+0x21ffc104>
200006ba:	4702                	lw	a4,0(sp)
200006bc:	8f99                	sub	a5,a5,a4
200006be:	fea7ece3          	bltu	a5,a0,200006b6 <delay_us+0x10>
200006c2:	0111                	addi	sp,sp,4
200006c4:	8082                	ret

200006c6 <delay_ms>:
200006c6:	1171                	addi	sp,sp,-4
200006c8:	c006                	sw	ra,0(sp)
200006ca:	3e800793          	li	a5,1000
200006ce:	02f50533          	mul	a0,a0,a5
200006d2:	3fd1                	jal	200006a6 <delay_us>
200006d4:	4082                	lw	ra,0(sp)
200006d6:	0111                	addi	sp,sp,4
200006d8:	8082                	ret

200006da <omw_svc_2g4_mdf_whiten_desc>:
200006da:	00359793          	slli	a5,a1,0x3
200006de:	953e                	add	a0,a0,a5
200006e0:	00b67c63          	bgeu	a2,a1,200006f8 <omw_svc_2g4_mdf_whiten_desc+0x1e>
200006e4:	8082                	ret
200006e6:	0407e793          	ori	a5,a5,64
200006ea:	c15c                	sw	a5,4(a0)
200006ec:	0521                	addi	a0,a0,8
200006ee:	0585                	addi	a1,a1,1
200006f0:	0ff5f593          	zext.b	a1,a1
200006f4:	feb668e3          	bltu	a2,a1,200006e4 <omw_svc_2g4_mdf_whiten_desc+0xa>
200006f8:	415c                	lw	a5,4(a0)
200006fa:	fbf7f793          	andi	a5,a5,-65
200006fe:	f6e5                	bnez	a3,200006e6 <omw_svc_2g4_mdf_whiten_desc+0xc>
20000700:	c15c                	sw	a5,4(a0)
20000702:	b7ed                	j	200006ec <omw_svc_2g4_mdf_whiten_desc+0x12>

20000704 <omw_svc_2g4_update_rx_to>:
20000704:	200017b7          	lui	a5,0x20001
20000708:	60078793          	addi	a5,a5,1536 # 20001600 <rf_2g4_rx_pkt_desc>
2000070c:	0007a023          	sw	zero,0(a5)
20000710:	0542                	slli	a0,a0,0x10
20000712:	09056513          	ori	a0,a0,144
20000716:	c3c8                	sw	a0,4(a5)
20000718:	8082                	ret

2000071a <omw_svc_2g4_set_access_word>:
2000071a:	1131                	addi	sp,sp,-20
2000071c:	c806                	sw	ra,16(sp)
2000071e:	c622                	sw	s0,12(sp)
20000720:	c426                	sw	s1,8(sp)
20000722:	200017b7          	lui	a5,0x20001
20000726:	5aa7ac23          	sw	a0,1464(a5) # 200015b8 <rf_2g4_mgr+0x4>
2000072a:	420007b7          	lui	a5,0x42000
2000072e:	4fbc                	lw	a5,88(a5)
20000730:	83a1                	srli	a5,a5,0x8
20000732:	8b85                	andi	a5,a5,1
20000734:	c7d1                	beqz	a5,200007c0 <omw_svc_2g4_set_access_word+0xa6>
20000736:	4401                	li	s0,0
20000738:	200004b7          	lui	s1,0x20000
2000073c:	200017b7          	lui	a5,0x20001
20000740:	5b478793          	addi	a5,a5,1460 # 200015b4 <rf_2g4_mgr>
20000744:	c23e                	sw	a5,4(sp)
20000746:	0c44a783          	lw	a5,196(s1) # 200000c4 <reversed_access>
2000074a:	97a2                	add	a5,a5,s0
2000074c:	c03e                	sw	a5,0(sp)
2000074e:	4712                	lw	a4,4(sp)
20000750:	008707b3          	add	a5,a4,s0
20000754:	0047c503          	lbu	a0,4(a5)
20000758:	f0001097          	auipc	ra,0xf0001
2000075c:	b62080e7          	jalr	-1182(ra) # 100012ba <reverse8>
20000760:	4782                	lw	a5,0(sp)
20000762:	00a78023          	sb	a0,0(a5)
20000766:	0405                	addi	s0,s0,1
20000768:	4791                	li	a5,4
2000076a:	fcf41ee3          	bne	s0,a5,20000746 <omw_svc_2g4_set_access_word+0x2c>
2000076e:	200007b7          	lui	a5,0x20000
20000772:	0c47a783          	lw	a5,196(a5) # 200000c4 <reversed_access>
20000776:	4398                	lw	a4,0(a5)
20000778:	420007b7          	lui	a5,0x42000
2000077c:	08e7a023          	sw	a4,128(a5) # 42000080 <__StackTop+0x21ffc080>
20000780:	200017b7          	lui	a5,0x20001
20000784:	5b87c783          	lbu	a5,1464(a5) # 200015b8 <rf_2g4_mgr+0x4>
20000788:	8b85                	andi	a5,a5,1
2000078a:	40f007b3          	neg	a5,a5
2000078e:	fab7f793          	andi	a5,a5,-85
20000792:	0aa78793          	addi	a5,a5,170
20000796:	200016b7          	lui	a3,0x20001
2000079a:	5f068693          	addi	a3,a3,1520 # 200015f0 <rf_2g4_preamble>
2000079e:	0ff7f793          	zext.b	a5,a5
200007a2:	00879713          	slli	a4,a5,0x8
200007a6:	97ba                	add	a5,a5,a4
200007a8:	01079713          	slli	a4,a5,0x10
200007ac:	97ba                	add	a5,a5,a4
200007ae:	c29c                	sw	a5,0(a3)
200007b0:	c2dc                	sw	a5,4(a3)
200007b2:	c69c                	sw	a5,8(a3)
200007b4:	c6dc                	sw	a5,12(a3)
200007b6:	40c2                	lw	ra,16(sp)
200007b8:	4432                	lw	s0,12(sp)
200007ba:	44a2                	lw	s1,8(sp)
200007bc:	0151                	addi	sp,sp,20
200007be:	8082                	ret
200007c0:	420007b7          	lui	a5,0x42000
200007c4:	08a7a023          	sw	a0,128(a5) # 42000080 <__StackTop+0x21ffc080>
200007c8:	bf65                	j	20000780 <omw_svc_2g4_set_access_word+0x66>

200007ca <omw_svc_2g4_get_sync_time>:
200007ca:	420007b7          	lui	a5,0x42000
200007ce:	5fc8                	lw	a0,60(a5)
200007d0:	8082                	ret

200007d2 <omw_svc_2g4_get_pend_time>:
200007d2:	420007b7          	lui	a5,0x42000
200007d6:	43a8                	lw	a0,64(a5)
200007d8:	8082                	ret

200007da <omw_svc_24g_is_txrx_idle>:
200007da:	420007b7          	lui	a5,0x42000
200007de:	43c8                	lw	a0,4(a5)
200007e0:	8909                	andi	a0,a0,2
200007e2:	8082                	ret
200007e4:	8082                	ret
200007e6:	8082                	ret

200007e8 <omw_svc_24g_sync_end>:
200007e8:	8082                	ret

200007ea <RF_2G4_RADIO_Handler>:
200007ea:	1131                	addi	sp,sp,-20
200007ec:	c806                	sw	ra,16(sp)
200007ee:	c622                	sw	s0,12(sp)
200007f0:	c426                	sw	s1,8(sp)
200007f2:	420007b7          	lui	a5,0x42000
200007f6:	4705                	li	a4,1
200007f8:	06e78223          	sb	a4,100(a5) # 42000064 <__StackTop+0x21ffc064>
200007fc:	43c0                	lw	s0,4(a5)
200007fe:	01041793          	slli	a5,s0,0x10
20000802:	83c1                	srli	a5,a5,0x10
20000804:	c23e                	sw	a5,4(sp)
20000806:	00847493          	andi	s1,s0,8
2000080a:	00447793          	andi	a5,s0,4
2000080e:	c03e                	sw	a5,0(sp)
20000810:	200007b7          	lui	a5,0x20000
20000814:	0c07c783          	lbu	a5,192(a5) # 200000c0 <is_rx>
20000818:	0ff7f793          	zext.b	a5,a5
2000081c:	c3e1                	beqz	a5,200008dc <RF_2G4_RADIO_Handler+0xf2>
2000081e:	200017b7          	lui	a5,0x20001
20000822:	5ae7c783          	lbu	a5,1454(a5) # 200015ae <is_sync>
20000826:	0ff7f793          	zext.b	a5,a5
2000082a:	ebcd                	bnez	a5,200008dc <RF_2G4_RADIO_Handler+0xf2>
2000082c:	04049a63          	bnez	s1,20000880 <RF_2G4_RADIO_Handler+0x96>
20000830:	200017b7          	lui	a5,0x20001
20000834:	6807a623          	sw	zero,1676(a5) # 2000168c <rf_stop_desc>
20000838:	42001737          	lui	a4,0x42001
2000083c:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
20000840:	0ff7f793          	zext.b	a5,a5
20000844:	20001637          	lui	a2,0x20001
20000848:	68f62823          	sw	a5,1680(a2) # 20001690 <rssi>
2000084c:	1ec74783          	lbu	a5,492(a4)
20000850:	0ff7f793          	zext.b	a5,a5
20000854:	200016b7          	lui	a3,0x20001
20000858:	68f6aa23          	sw	a5,1684(a3) # 20001694 <rx_gain>
2000085c:	00070023          	sb	zero,0(a4)
20000860:	420007b7          	lui	a5,0x42000
20000864:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
20000868:	200017b7          	lui	a5,0x20001
2000086c:	6887c783          	lbu	a5,1672(a5) # 20001688 <rf_2g4_wait_ack>
20000870:	4705                	li	a4,1
20000872:	0ae79863          	bne	a5,a4,20000922 <RF_2G4_RADIO_Handler+0x138>
20000876:	200017b7          	lui	a5,0x20001
2000087a:	68078423          	sb	zero,1672(a5) # 20001688 <rf_2g4_wait_ack>
2000087e:	a8f1                	j	2000095a <RF_2G4_RADIO_Handler+0x170>
20000880:	37a5                	jal	200007e8 <omw_svc_24g_sync_end>
20000882:	200017b7          	lui	a5,0x20001
20000886:	4705                	li	a4,1
20000888:	5ae78723          	sb	a4,1454(a5) # 200015ae <is_sync>
2000088c:	4792                	lw	a5,4(sp)
2000088e:	8b89                	andi	a5,a5,2
20000890:	10078163          	beqz	a5,20000992 <RF_2G4_RADIO_Handler+0x1a8>
20000894:	200017b7          	lui	a5,0x20001
20000898:	6807a623          	sw	zero,1676(a5) # 2000168c <rf_stop_desc>
2000089c:	42001737          	lui	a4,0x42001
200008a0:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
200008a4:	0ff7f793          	zext.b	a5,a5
200008a8:	20001637          	lui	a2,0x20001
200008ac:	68f62823          	sw	a5,1680(a2) # 20001690 <rssi>
200008b0:	1ec74783          	lbu	a5,492(a4)
200008b4:	0ff7f793          	zext.b	a5,a5
200008b8:	200016b7          	lui	a3,0x20001
200008bc:	68f6aa23          	sw	a5,1684(a3) # 20001694 <rx_gain>
200008c0:	00070023          	sb	zero,0(a4)
200008c4:	420007b7          	lui	a5,0x42000
200008c8:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
200008cc:	200017b7          	lui	a5,0x20001
200008d0:	6887c783          	lbu	a5,1672(a5) # 20001688 <rf_2g4_wait_ack>
200008d4:	4705                	li	a4,1
200008d6:	04e79663          	bne	a5,a4,20000922 <RF_2G4_RADIO_Handler+0x138>
200008da:	a0ad                	j	20000944 <RF_2G4_RADIO_Handler+0x15a>
200008dc:	200017b7          	lui	a5,0x20001
200008e0:	6807a623          	sw	zero,1676(a5) # 2000168c <rf_stop_desc>
200008e4:	42001737          	lui	a4,0x42001
200008e8:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
200008ec:	0ff7f793          	zext.b	a5,a5
200008f0:	20001637          	lui	a2,0x20001
200008f4:	68f62823          	sw	a5,1680(a2) # 20001690 <rssi>
200008f8:	1ec74783          	lbu	a5,492(a4)
200008fc:	0ff7f793          	zext.b	a5,a5
20000900:	200016b7          	lui	a3,0x20001
20000904:	68f6aa23          	sw	a5,1684(a3) # 20001694 <rx_gain>
20000908:	00070023          	sb	zero,0(a4)
2000090c:	420007b7          	lui	a5,0x42000
20000910:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
20000914:	200017b7          	lui	a5,0x20001
20000918:	6887c783          	lbu	a5,1672(a5) # 20001688 <rf_2g4_wait_ack>
2000091c:	4705                	li	a4,1
2000091e:	02e78263          	beq	a5,a4,20000942 <RF_2G4_RADIO_Handler+0x158>
20000922:	4709                	li	a4,2
20000924:	06e78c63          	beq	a5,a4,2000099c <RF_2G4_RADIO_Handler+0x1b2>
20000928:	470d                	li	a4,3
2000092a:	08e78763          	beq	a5,a4,200009b8 <RF_2G4_RADIO_Handler+0x1ce>
2000092e:	200017b7          	lui	a5,0x20001
20000932:	5c67c783          	lbu	a5,1478(a5) # 200015c6 <rf_2g4_mgr+0x12>
20000936:	c7dd                	beqz	a5,200009e4 <RF_2G4_RADIO_Handler+0x1fa>
20000938:	0a048e63          	beqz	s1,200009f4 <RF_2G4_RADIO_Handler+0x20a>
2000093c:	4782                	lw	a5,0(sp)
2000093e:	ebdd                	bnez	a5,200009f4 <RF_2G4_RADIO_Handler+0x20a>
20000940:	a05d                	j	200009e6 <RF_2G4_RADIO_Handler+0x1fc>
20000942:	d895                	beqz	s1,20000876 <RF_2G4_RADIO_Handler+0x8c>
20000944:	200017b7          	lui	a5,0x20001
20000948:	68078423          	sb	zero,1672(a5) # 20001688 <rf_2g4_wait_ack>
2000094c:	200017b7          	lui	a5,0x20001
20000950:	5b478793          	addi	a5,a5,1460 # 200015b4 <rf_2g4_mgr>
20000954:	4705                	li	a4,1
20000956:	02e78823          	sb	a4,48(a5)
2000095a:	200017b7          	lui	a5,0x20001
2000095e:	5b478793          	addi	a5,a5,1460 # 200015b4 <rf_2g4_mgr>
20000962:	020787a3          	sb	zero,47(a5)
20000966:	200007b7          	lui	a5,0x20000
2000096a:	0c07c783          	lbu	a5,192(a5) # 200000c0 <is_rx>
2000096e:	0ff7f793          	zext.b	a5,a5
20000972:	cba1                	beqz	a5,200009c2 <RF_2G4_RADIO_Handler+0x1d8>
20000974:	200007b7          	lui	a5,0x20000
20000978:	0c078023          	sb	zero,192(a5) # 200000c0 <is_rx>
2000097c:	00847513          	andi	a0,s0,8
20000980:	147000ef          	jal	200012c6 <dynamic_agc_info_get2>
20000984:	4505                	li	a0,1
20000986:	c481                	beqz	s1,2000098e <RF_2G4_RADIO_Handler+0x1a4>
20000988:	4782                	lw	a5,0(sp)
2000098a:	00f03533          	snez	a0,a5
2000098e:	2fb000ef          	jal	20001488 <omw_svc_24g_rx_end>
20000992:	40c2                	lw	ra,16(sp)
20000994:	4432                	lw	s0,12(sp)
20000996:	44a2                	lw	s1,8(sp)
20000998:	0151                	addi	sp,sp,20
2000099a:	8082                	ret
2000099c:	200017b7          	lui	a5,0x20001
200009a0:	5c67c783          	lbu	a5,1478(a5) # 200015c6 <rf_2g4_mgr+0x12>
200009a4:	c395                	beqz	a5,200009c8 <RF_2G4_RADIO_Handler+0x1de>
200009a6:	00048463          	beqz	s1,200009ae <RF_2G4_RADIO_Handler+0x1c4>
200009aa:	4782                	lw	a5,0(sp)
200009ac:	cf99                	beqz	a5,200009ca <RF_2G4_RADIO_Handler+0x1e0>
200009ae:	200017b7          	lui	a5,0x20001
200009b2:	68078423          	sb	zero,1672(a5) # 20001688 <rf_2g4_wait_ack>
200009b6:	b755                	j	2000095a <RF_2G4_RADIO_Handler+0x170>
200009b8:	200017b7          	lui	a5,0x20001
200009bc:	68078423          	sb	zero,1672(a5) # 20001688 <rf_2g4_wait_ack>
200009c0:	bf69                	j	2000095a <RF_2G4_RADIO_Handler+0x170>
200009c2:	2b3000ef          	jal	20001474 <omw_svc_24g_tx_end>
200009c6:	b7f1                	j	20000992 <RF_2G4_RADIO_Handler+0x1a8>
200009c8:	d0fd                	beqz	s1,200009ae <RF_2G4_RADIO_Handler+0x1c4>
200009ca:	200017b7          	lui	a5,0x20001
200009ce:	470d                	li	a4,3
200009d0:	68e78423          	sb	a4,1672(a5) # 20001688 <rf_2g4_wait_ack>
200009d4:	200017b7          	lui	a5,0x20001
200009d8:	5b478793          	addi	a5,a5,1460 # 200015b4 <rf_2g4_mgr>
200009dc:	4705                	li	a4,1
200009de:	02e78823          	sb	a4,48(a5)
200009e2:	b751                	j	20000966 <RF_2G4_RADIO_Handler+0x17c>
200009e4:	c881                	beqz	s1,200009f4 <RF_2G4_RADIO_Handler+0x20a>
200009e6:	200017b7          	lui	a5,0x20001
200009ea:	5b478793          	addi	a5,a5,1460 # 200015b4 <rf_2g4_mgr>
200009ee:	4705                	li	a4,1
200009f0:	02e78823          	sb	a4,48(a5)
200009f4:	200017b7          	lui	a5,0x20001
200009f8:	6887c783          	lbu	a5,1672(a5) # 20001688 <rf_2g4_wait_ack>
200009fc:	f7ad                	bnez	a5,20000966 <RF_2G4_RADIO_Handler+0x17c>
200009fe:	bfb1                	j	2000095a <RF_2G4_RADIO_Handler+0x170>

20000a00 <omw_svc_2g4_rx_data>:
20000a00:	1151                	addi	sp,sp,-12
20000a02:	c406                	sw	ra,8(sp)
20000a04:	c222                	sw	s0,4(sp)
20000a06:	c026                	sw	s1,0(sp)
20000a08:	87ae                	mv	a5,a1
20000a0a:	4405                	li	s0,1
20000a0c:	20001737          	lui	a4,0x20001
20000a10:	5b470713          	addi	a4,a4,1460 # 200015b4 <rf_2g4_mgr>
20000a14:	028707a3          	sb	s0,47(a4)
20000a18:	20000737          	lui	a4,0x20000
20000a1c:	0c870023          	sb	s0,192(a4) # 200000c0 <is_rx>
20000a20:	20001737          	lui	a4,0x20001
20000a24:	5a070723          	sb	zero,1454(a4) # 200015ae <is_sync>
20000a28:	20001737          	lui	a4,0x20001
20000a2c:	5a874703          	lbu	a4,1448(a4) # 200015a8 <autolen_pkt_desc_offset>
20000a30:	0709                	addi	a4,a4,2
20000a32:	0ff77713          	zext.b	a4,a4
20000a36:	00371593          	slli	a1,a4,0x3
20000a3a:	20001737          	lui	a4,0x20001
20000a3e:	60070713          	addi	a4,a4,1536 # 20001600 <rf_2g4_rx_pkt_desc>
20000a42:	972e                	add	a4,a4,a1
20000a44:	c308                	sw	a0,0(a4)
20000a46:	078e                	slli	a5,a5,0x3
20000a48:	17fd                	addi	a5,a5,-1
20000a4a:	07c2                	slli	a5,a5,0x10
20000a4c:	00475583          	lhu	a1,4(a4)
20000a50:	8fcd                	or	a5,a5,a1
20000a52:	c35c                	sw	a5,4(a4)
20000a54:	06c2                	slli	a3,a3,0x10
20000a56:	82c1                	srli	a3,a3,0x10
20000a58:	420004b7          	lui	s1,0x42000
20000a5c:	00d49a23          	sh	a3,20(s1) # 42000014 <__StackTop+0x21ffc014>
20000a60:	85b2                	mv	a1,a2
20000a62:	20000537          	lui	a0,0x20000
20000a66:	3b050513          	addi	a0,a0,944 # 200003b0 <rf_common_desc_rx_setfreq>
20000a6a:	2475                	jal	20000d16 <RADIO_CommonDescInit_SetFreq>
20000a6c:	20001737          	lui	a4,0x20001
20000a70:	200007b7          	lui	a5,0x20000
20000a74:	16878793          	addi	a5,a5,360 # 20000168 <rf_call_desc_list_rx_process+0x38>
20000a78:	68f72623          	sw	a5,1676(a4) # 2000168c <rf_stop_desc>
20000a7c:	200007b7          	lui	a5,0x20000
20000a80:	0c878793          	addi	a5,a5,200 # 200000c8 <rf_2g4_call_desc_list_rx>
20000a84:	c4dc                	sw	a5,12(s1)
20000a86:	c080                	sw	s0,0(s1)
20000a88:	40a2                	lw	ra,8(sp)
20000a8a:	4412                	lw	s0,4(sp)
20000a8c:	4482                	lw	s1,0(sp)
20000a8e:	0131                	addi	sp,sp,12
20000a90:	8082                	ret

20000a92 <omw_svc_2g4_tx_data>:
20000a92:	1151                	addi	sp,sp,-12
20000a94:	c406                	sw	ra,8(sp)
20000a96:	c222                	sw	s0,4(sp)
20000a98:	c026                	sw	s1,0(sp)
20000a9a:	8436                	mv	s0,a3
20000a9c:	4485                	li	s1,1
20000a9e:	20001737          	lui	a4,0x20001
20000aa2:	5b470713          	addi	a4,a4,1460 # 200015b4 <rf_2g4_mgr>
20000aa6:	029707a3          	sb	s1,47(a4)
20000aaa:	20000737          	lui	a4,0x20000
20000aae:	0c070023          	sb	zero,192(a4) # 200000c0 <is_rx>
20000ab2:	20001737          	lui	a4,0x20001
20000ab6:	5a874703          	lbu	a4,1448(a4) # 200015a8 <autolen_pkt_desc_offset>
20000aba:	0709                	addi	a4,a4,2
20000abc:	0ff77713          	zext.b	a4,a4
20000ac0:	200016b7          	lui	a3,0x20001
20000ac4:	64b69223          	sh	a1,1604(a3) # 20001644 <rf_2g4_trans_len>
20000ac8:	00371693          	slli	a3,a4,0x3
20000acc:	20001737          	lui	a4,0x20001
20000ad0:	64870713          	addi	a4,a4,1608 # 20001648 <rf_2g4_tx_pkt_desc>
20000ad4:	9736                	add	a4,a4,a3
20000ad6:	c308                	sw	a0,0(a4)
20000ad8:	00359793          	slli	a5,a1,0x3
20000adc:	17fd                	addi	a5,a5,-1
20000ade:	07c2                	slli	a5,a5,0x10
20000ae0:	00475683          	lhu	a3,4(a4)
20000ae4:	8fd5                	or	a5,a5,a3
20000ae6:	c35c                	sw	a5,4(a4)
20000ae8:	85b2                	mv	a1,a2
20000aea:	20000537          	lui	a0,0x20000
20000aee:	44050513          	addi	a0,a0,1088 # 20000440 <rf_common_desc_tx_setfreq>
20000af2:	2415                	jal	20000d16 <RADIO_CommonDescInit_SetFreq>
20000af4:	20001737          	lui	a4,0x20001
20000af8:	200007b7          	lui	a5,0x20000
20000afc:	1d878793          	addi	a5,a5,472 # 200001d8 <rf_call_desc_list_tx_process+0x48>
20000b00:	68f72623          	sw	a5,1676(a4) # 2000168c <rf_stop_desc>
20000b04:	0442                	slli	s0,s0,0x10
20000b06:	8041                	srli	s0,s0,0x10
20000b08:	420007b7          	lui	a5,0x42000
20000b0c:	00879a23          	sh	s0,20(a5) # 42000014 <__StackTop+0x21ffc014>
20000b10:	20000737          	lui	a4,0x20000
20000b14:	0f870713          	addi	a4,a4,248 # 200000f8 <rf_2g4_call_desc_list_tx>
20000b18:	c7d8                	sw	a4,12(a5)
20000b1a:	30047473          	csrrci	s0,mstatus,8
20000b1e:	c384                	sw	s1,0(a5)
20000b20:	2119                	jal	20000f26 <calc_hp_offset_at_curr_temp>
20000b22:	30041073          	csrw	mstatus,s0
20000b26:	40a2                	lw	ra,8(sp)
20000b28:	4412                	lw	s0,4(sp)
20000b2a:	4482                	lw	s1,0(sp)
20000b2c:	0131                	addi	sp,sp,12
20000b2e:	8082                	ret

20000b30 <omw_svc_2g4_en_whiten_tx>:
20000b30:	1151                	addi	sp,sp,-12
20000b32:	c406                	sw	ra,8(sp)
20000b34:	86aa                	mv	a3,a0
20000b36:	200017b7          	lui	a5,0x20001
20000b3a:	5ab7c603          	lbu	a2,1451(a5) # 200015ab <cur_whiten_desc_tx_ed>
20000b3e:	200017b7          	lui	a5,0x20001
20000b42:	5ac7c583          	lbu	a1,1452(a5) # 200015ac <cur_whiten_desc_tx_st>
20000b46:	20001537          	lui	a0,0x20001
20000b4a:	64850513          	addi	a0,a0,1608 # 20001648 <rf_2g4_tx_pkt_desc>
20000b4e:	3671                	jal	200006da <omw_svc_2g4_mdf_whiten_desc>
20000b50:	40a2                	lw	ra,8(sp)
20000b52:	0131                	addi	sp,sp,12
20000b54:	8082                	ret

20000b56 <omw_svc_2g4_en_whiten_rx>:
20000b56:	1151                	addi	sp,sp,-12
20000b58:	c406                	sw	ra,8(sp)
20000b5a:	86aa                	mv	a3,a0
20000b5c:	200017b7          	lui	a5,0x20001
20000b60:	5a97c603          	lbu	a2,1449(a5) # 200015a9 <cur_whiten_desc_rx_ed>
20000b64:	200017b7          	lui	a5,0x20001
20000b68:	5aa7c583          	lbu	a1,1450(a5) # 200015aa <cur_whiten_desc_rx_st>
20000b6c:	20001537          	lui	a0,0x20001
20000b70:	60050513          	addi	a0,a0,1536 # 20001600 <rf_2g4_rx_pkt_desc>
20000b74:	369d                	jal	200006da <omw_svc_2g4_mdf_whiten_desc>
20000b76:	40a2                	lw	ra,8(sp)
20000b78:	0131                	addi	sp,sp,12
20000b7a:	8082                	ret

20000b7c <omw_svc_2g4_set_idle>:
20000b7c:	30047073          	csrci	mstatus,8
20000b80:	20001737          	lui	a4,0x20001
20000b84:	5ad70793          	addi	a5,a4,1453 # 200015ad <is_dma_busy>
20000b88:	0007c783          	lbu	a5,0(a5)
20000b8c:	0ff7f793          	zext.b	a5,a5
20000b90:	fbf5                	bnez	a5,20000b84 <omw_svc_2g4_set_idle+0x8>
20000b92:	420007b7          	lui	a5,0x42000
20000b96:	4709                	li	a4,2
20000b98:	c398                	sw	a4,0(a5)
20000b9a:	4705                	li	a4,1
20000b9c:	06e78223          	sb	a4,100(a5) # 42000064 <__StackTop+0x21ffc064>
20000ba0:	200017b7          	lui	a5,0x20001
20000ba4:	68c7a503          	lw	a0,1676(a5) # 2000168c <rf_stop_desc>
20000ba8:	c50d                	beqz	a0,20000bd2 <omw_svc_2g4_set_idle+0x56>
20000baa:	1151                	addi	sp,sp,-12
20000bac:	c406                	sw	ra,8(sp)
20000bae:	26b1                	jal	20000efa <start_await_dma>
20000bb0:	200017b7          	lui	a5,0x20001
20000bb4:	6807a623          	sw	zero,1676(a5) # 2000168c <rf_stop_desc>
20000bb8:	30046073          	csrsi	mstatus,8
20000bbc:	200017b7          	lui	a5,0x20001
20000bc0:	5b478793          	addi	a5,a5,1460 # 200015b4 <rf_2g4_mgr>
20000bc4:	020787a3          	sb	zero,47(a5)
20000bc8:	02078823          	sb	zero,48(a5)
20000bcc:	40a2                	lw	ra,8(sp)
20000bce:	0131                	addi	sp,sp,12
20000bd0:	8082                	ret
20000bd2:	30046073          	csrsi	mstatus,8
20000bd6:	200017b7          	lui	a5,0x20001
20000bda:	5b478793          	addi	a5,a5,1460 # 200015b4 <rf_2g4_mgr>
20000bde:	020787a3          	sb	zero,47(a5)
20000be2:	02078823          	sb	zero,48(a5)
20000be6:	8082                	ret

20000be8 <RADIO_DescInit_Freq>:
20000be8:	1141                	addi	sp,sp,-16
20000bea:	c606                	sw	ra,12(sp)
20000bec:	c422                	sw	s0,8(sp)
20000bee:	c226                	sw	s1,4(sp)
20000bf0:	84aa                	mv	s1,a0
20000bf2:	00b5d713          	srli	a4,a1,0xb
20000bf6:	06400793          	li	a5,100
20000bfa:	02f707b3          	mul	a5,a4,a5
20000bfe:	e399                	bnez	a5,20000c04 <RADIO_DescInit_Freq+0x1c>
20000c00:	3e800793          	li	a5,1000
20000c04:	7ff5f593          	andi	a1,a1,2047
20000c08:	02f58533          	mul	a0,a1,a5
20000c0c:	670d                	lui	a4,0x3
20000c0e:	ee070713          	addi	a4,a4,-288 # 2ee0 <driver_gpio.c.69701eba+0x1d2b>
20000c12:	02e54433          	div	s0,a0,a4
20000c16:	0c540413          	addi	s0,s0,197
20000c1a:	0442                	slli	s0,s0,0x10
20000c1c:	8041                	srli	s0,s0,0x10
20000c1e:	02f74733          	div	a4,a4,a5
20000c22:	02e5e5b3          	rem	a1,a1,a4
20000c26:	02f585b3          	mul	a1,a1,a5
20000c2a:	67d5                	lui	a5,0x15
20000c2c:	55578793          	addi	a5,a5,1365 # 15555 <hal_clock.c.ca7aeef9+0xdd65>
20000c30:	02f585b3          	mul	a1,a1,a5
20000c34:	3e800793          	li	a5,1000
20000c38:	02f5c7b3          	div	a5,a1,a5
20000c3c:	c03e                	sw	a5,0(sp)
20000c3e:	200007b7          	lui	a5,0x20000
20000c42:	3b078793          	addi	a5,a5,944 # 200003b0 <rf_common_desc_rx_setfreq>
20000c46:	04f48c63          	beq	s1,a5,20000c9e <RADIO_DescInit_Freq+0xb6>
20000c4a:	200017b7          	lui	a5,0x20001
20000c4e:	5b67c703          	lbu	a4,1462(a5) # 200015b6 <rf_2g4_mgr+0x2>
20000c52:	7d000793          	li	a5,2000
20000c56:	02f54533          	div	a0,a0,a5
20000c5a:	ffe70793          	addi	a5,a4,-2
20000c5e:	0ff7f793          	zext.b	a5,a5
20000c62:	4685                	li	a3,1
20000c64:	4581                	li	a1,0
20000c66:	00f6f963          	bgeu	a3,a5,20000c78 <RADIO_DescInit_Freq+0x90>
20000c6a:	85ba                	mv	a1,a4
20000c6c:	4789                	li	a5,2
20000c6e:	00e7f363          	bgeu	a5,a4,20000c74 <RADIO_DescInit_Freq+0x8c>
20000c72:	4589                	li	a1,2
20000c74:	0ff5f593          	zext.b	a1,a1
20000c78:	0ff57513          	zext.b	a0,a0
20000c7c:	2e61                	jal	20001014 <RF_OnChip_Cfg_KVCO_Cal_val>
20000c7e:	4681                	li	a3,0
20000c80:	4701                	li	a4,0
20000c82:	01441793          	slli	a5,s0,0x14
20000c86:	4602                	lw	a2,0(sp)
20000c88:	8fd1                	or	a5,a5,a2
20000c8a:	8f99                	sub	a5,a5,a4
20000c8c:	8385                	srli	a5,a5,0x1
20000c8e:	8fd5                	or	a5,a5,a3
20000c90:	c09c                	sw	a5,0(s1)
20000c92:	8526                	mv	a0,s1
20000c94:	40b2                	lw	ra,12(sp)
20000c96:	4422                	lw	s0,8(sp)
20000c98:	4492                	lw	s1,4(sp)
20000c9a:	0141                	addi	sp,sp,16
20000c9c:	8082                	ret
20000c9e:	200017b7          	lui	a5,0x20001
20000ca2:	5b67c703          	lbu	a4,1462(a5) # 200015b6 <rf_2g4_mgr+0x2>
20000ca6:	4785                	li	a5,1
20000ca8:	02f70f63          	beq	a4,a5,20000ce6 <RADIO_DescInit_Freq+0xfe>
20000cac:	420026b7          	lui	a3,0x42002
20000cb0:	0cc6a783          	lw	a5,204(a3) # 420020cc <__StackTop+0x21ffe0cc>
20000cb4:	ffd00737          	lui	a4,0xffd00
20000cb8:	cff70713          	addi	a4,a4,-769 # ffcffcff <__StackTop+0xdfcfbcff>
20000cbc:	8ff9                	and	a5,a5,a4
20000cbe:	00300737          	lui	a4,0x300
20000cc2:	30070713          	addi	a4,a4,768 # 300300 <__ROM_SIZE+0x2c0300>
20000cc6:	8fd9                	or	a5,a5,a4
20000cc8:	0cf6a623          	sw	a5,204(a3)
20000ccc:	200017b7          	lui	a5,0x20001
20000cd0:	5b67c703          	lbu	a4,1462(a5) # 200015b6 <rf_2g4_mgr+0x2>
20000cd4:	4785                	li	a5,1
20000cd6:	02f70963          	beq	a4,a5,20000d08 <RADIO_DescInit_Freq+0x120>
20000cda:	800006b7          	lui	a3,0x80000
20000cde:	6755                	lui	a4,0x15
20000ce0:	55570713          	addi	a4,a4,1365 # 15555 <hal_clock.c.ca7aeef9+0xdd65>
20000ce4:	bf79                	j	20000c82 <RADIO_DescInit_Freq+0x9a>
20000ce6:	420026b7          	lui	a3,0x42002
20000cea:	0cc6a783          	lw	a5,204(a3) # 420020cc <__StackTop+0x21ffe0cc>
20000cee:	ffd00737          	lui	a4,0xffd00
20000cf2:	cff70713          	addi	a4,a4,-769 # ffcffcff <__StackTop+0xdfcfbcff>
20000cf6:	8ff9                	and	a5,a5,a4
20000cf8:	00300737          	lui	a4,0x300
20000cfc:	30070713          	addi	a4,a4,768 # 300300 <__ROM_SIZE+0x2c0300>
20000d00:	8fd9                	or	a5,a5,a4
20000d02:	0cf6a623          	sw	a5,204(a3)
20000d06:	b7d9                	j	20000ccc <RADIO_DescInit_Freq+0xe4>
20000d08:	800006b7          	lui	a3,0x80000
20000d0c:	0002b737          	lui	a4,0x2b
20000d10:	aab70713          	addi	a4,a4,-1365 # 2aaab <hal_clock.c.ca7aeef9+0x232bb>
20000d14:	b7bd                	j	20000c82 <RADIO_DescInit_Freq+0x9a>

20000d16 <RADIO_CommonDescInit_SetFreq>:
20000d16:	1151                	addi	sp,sp,-12
20000d18:	c406                	sw	ra,8(sp)
20000d1a:	4601                	li	a2,0
20000d1c:	35f1                	jal	20000be8 <RADIO_DescInit_Freq>
20000d1e:	40a2                	lw	ra,8(sp)
20000d20:	0131                	addi	sp,sp,12
20000d22:	8082                	ret

20000d24 <omw_rf_set_high_perf_apply>:
20000d24:	200017b7          	lui	a5,0x20001
20000d28:	6e57c783          	lbu	a5,1765(a5) # 200016e5 <is_high_perf>
20000d2c:	0ff7f793          	zext.b	a5,a5
20000d30:	c7c5                	beqz	a5,20000dd8 <omw_rf_set_high_perf_apply+0xb4>
20000d32:	200017b7          	lui	a5,0x20001
20000d36:	6e47c783          	lbu	a5,1764(a5) # 200016e4 <is_add_rf_aon_adda_vc>
20000d3a:	ef99                	bnez	a5,20000d58 <omw_rf_set_high_perf_apply+0x34>
20000d3c:	200017b7          	lui	a5,0x20001
20000d40:	6e878793          	addi	a5,a5,1768 # 200016e8 <g_rf_cfg>
20000d44:	0057c703          	lbu	a4,5(a5)
20000d48:	0709                	addi	a4,a4,2
20000d4a:	00e782a3          	sb	a4,5(a5)
20000d4e:	200017b7          	lui	a5,0x20001
20000d52:	4705                	li	a4,1
20000d54:	6ee78223          	sb	a4,1764(a5) # 200016e4 <is_add_rf_aon_adda_vc>
20000d58:	420027b7          	lui	a5,0x42002
20000d5c:	57b8                	lw	a4,104(a5)
20000d5e:	9b41                	andi	a4,a4,-16
20000d60:	00476713          	ori	a4,a4,4
20000d64:	d7b8                	sw	a4,104(a5)
20000d66:	57f8                	lw	a4,108(a5)
20000d68:	9b41                	andi	a4,a4,-16
20000d6a:	00776713          	ori	a4,a4,7
20000d6e:	d7f8                	sw	a4,108(a5)
20000d70:	5bb8                	lw	a4,112(a5)
20000d72:	9b41                	andi	a4,a4,-16
20000d74:	00776713          	ori	a4,a4,7
20000d78:	dbb8                	sw	a4,112(a5)
20000d7a:	5bf8                	lw	a4,116(a5)
20000d7c:	9b41                	andi	a4,a4,-16
20000d7e:	00776713          	ori	a4,a4,7
20000d82:	dbf8                	sw	a4,116(a5)
20000d84:	5fb8                	lw	a4,120(a5)
20000d86:	9b41                	andi	a4,a4,-16
20000d88:	00776713          	ori	a4,a4,7
20000d8c:	dfb8                	sw	a4,120(a5)
20000d8e:	5ff0                	lw	a2,124(a5)
20000d90:	76fd                	lui	a3,0xfffff
20000d92:	0ff68693          	addi	a3,a3,255 # fffff0ff <__StackTop+0xdfffb0ff>
20000d96:	8e75                	and	a2,a2,a3
20000d98:	6705                	lui	a4,0x1
20000d9a:	80070713          	addi	a4,a4,-2048 # 800 <main.c.84df597d+0x34>
20000d9e:	8e59                	or	a2,a2,a4
20000da0:	dff0                	sw	a2,124(a5)
20000da2:	0807a603          	lw	a2,128(a5) # 42002080 <__StackTop+0x21ffe080>
20000da6:	8e75                	and	a2,a2,a3
20000da8:	8e59                	or	a2,a2,a4
20000daa:	08c7a023          	sw	a2,128(a5)
20000dae:	0847a603          	lw	a2,132(a5)
20000db2:	8e75                	and	a2,a2,a3
20000db4:	8e59                	or	a2,a2,a4
20000db6:	08c7a223          	sw	a2,132(a5)
20000dba:	0887a603          	lw	a2,136(a5)
20000dbe:	8ef1                	and	a3,a3,a2
20000dc0:	8f55                	or	a4,a4,a3
20000dc2:	08e7a423          	sw	a4,136(a5)
20000dc6:	0c87a703          	lw	a4,200(a5)
20000dca:	8ff77713          	andi	a4,a4,-1793
20000dce:	20076713          	ori	a4,a4,512
20000dd2:	0ce7a423          	sw	a4,200(a5)
20000dd6:	8082                	ret
20000dd8:	420027b7          	lui	a5,0x42002
20000ddc:	57b8                	lw	a4,104(a5)
20000dde:	9b41                	andi	a4,a4,-16
20000de0:	00476713          	ori	a4,a4,4
20000de4:	d7b8                	sw	a4,104(a5)
20000de6:	57f8                	lw	a4,108(a5)
20000de8:	9b41                	andi	a4,a4,-16
20000dea:	00776713          	ori	a4,a4,7
20000dee:	d7f8                	sw	a4,108(a5)
20000df0:	5bb8                	lw	a4,112(a5)
20000df2:	9b41                	andi	a4,a4,-16
20000df4:	00776713          	ori	a4,a4,7
20000df8:	dbb8                	sw	a4,112(a5)
20000dfa:	5bf8                	lw	a4,116(a5)
20000dfc:	9b41                	andi	a4,a4,-16
20000dfe:	00776713          	ori	a4,a4,7
20000e02:	dbf8                	sw	a4,116(a5)
20000e04:	5fb8                	lw	a4,120(a5)
20000e06:	9b41                	andi	a4,a4,-16
20000e08:	00776713          	ori	a4,a4,7
20000e0c:	dfb8                	sw	a4,120(a5)
20000e0e:	5ff4                	lw	a3,124(a5)
20000e10:	777d                	lui	a4,0xfffff
20000e12:	0ff70713          	addi	a4,a4,255 # fffff0ff <__StackTop+0xdfffb0ff>
20000e16:	8ef9                	and	a3,a3,a4
20000e18:	2006e693          	ori	a3,a3,512
20000e1c:	dff4                	sw	a3,124(a5)
20000e1e:	0807a683          	lw	a3,128(a5) # 42002080 <__StackTop+0x21ffe080>
20000e22:	8ef9                	and	a3,a3,a4
20000e24:	2006e693          	ori	a3,a3,512
20000e28:	08d7a023          	sw	a3,128(a5)
20000e2c:	0847a683          	lw	a3,132(a5)
20000e30:	8ef9                	and	a3,a3,a4
20000e32:	2006e693          	ori	a3,a3,512
20000e36:	08d7a223          	sw	a3,132(a5)
20000e3a:	0887a683          	lw	a3,136(a5)
20000e3e:	8f75                	and	a4,a4,a3
20000e40:	20076713          	ori	a4,a4,512
20000e44:	08e7a423          	sw	a4,136(a5)
20000e48:	0c87a703          	lw	a4,200(a5)
20000e4c:	8ff77713          	andi	a4,a4,-1793
20000e50:	20076713          	ori	a4,a4,512
20000e54:	0ce7a423          	sw	a4,200(a5)
20000e58:	8082                	ret

20000e5a <_rf_kvco_read_y>:
20000e5a:	1151                	addi	sp,sp,-12
20000e5c:	c406                	sw	ra,8(sp)
20000e5e:	c222                	sw	s0,4(sp)
20000e60:	42002437          	lui	s0,0x42002
20000e64:	0cc42783          	lw	a5,204(s0) # 420020cc <__StackTop+0x21ffe0cc>
20000e68:	10000737          	lui	a4,0x10000
20000e6c:	8fd9                	or	a5,a5,a4
20000e6e:	0cf42623          	sw	a5,204(s0)
20000e72:	0cc42783          	lw	a5,204(s0)
20000e76:	f0000737          	lui	a4,0xf0000
20000e7a:	177d                	addi	a4,a4,-1 # efffffff <__StackTop+0xcfffbfff>
20000e7c:	8ff9                	and	a5,a5,a4
20000e7e:	0cf42623          	sw	a5,204(s0)
20000e82:	4785                	li	a5,1
20000e84:	cc1c                	sw	a5,24(s0)
20000e86:	4795                	li	a5,5
20000e88:	cc1c                	sw	a5,24(s0)
20000e8a:	03000793          	li	a5,48
20000e8e:	02f55533          	divu	a0,a0,a5
20000e92:	0515                	addi	a0,a0,5
20000e94:	0542                	slli	a0,a0,0x10
20000e96:	8141                	srli	a0,a0,0x10
20000e98:	80fff0ef          	jal	200006a6 <delay_us>
20000e9c:	0f042503          	lw	a0,240(s0)
20000ea0:	052e                	slli	a0,a0,0xb
20000ea2:	812d                	srli	a0,a0,0xb
20000ea4:	40a2                	lw	ra,8(sp)
20000ea6:	4412                	lw	s0,4(sp)
20000ea8:	0131                	addi	sp,sp,12
20000eaa:	8082                	ret

20000eac <trigger_gpadc_temp_sampling>:
20000eac:	1151                	addi	sp,sp,-12
20000eae:	c406                	sw	ra,8(sp)
20000eb0:	c222                	sw	s0,4(sp)
20000eb2:	420027b7          	lui	a5,0x42002
20000eb6:	43d8                	lw	a4,4(a5)
20000eb8:	00176713          	ori	a4,a4,1
20000ebc:	c3d8                	sw	a4,4(a5)
20000ebe:	40040437          	lui	s0,0x40040
20000ec2:	4709                	li	a4,2
20000ec4:	c018                	sw	a4,0(s0)
20000ec6:	0e87a703          	lw	a4,232(a5) # 420020e8 <__StackTop+0x21ffe0e8>
20000eca:	00176713          	ori	a4,a4,1
20000ece:	0ee7a423          	sw	a4,232(a5)
20000ed2:	08800793          	li	a5,136
20000ed6:	c05c                	sw	a5,4(s0)
20000ed8:	6791                	lui	a5,0x4
20000eda:	0789                	addi	a5,a5,2 # 4002 <__RAM_SIZE+0x2>
20000edc:	d03c                	sw	a5,96(s0)
20000ede:	30f00793          	li	a5,783
20000ee2:	d83c                	sw	a5,112(s0)
20000ee4:	4511                	li	a0,4
20000ee6:	fc0ff0ef          	jal	200006a6 <delay_us>
20000eea:	800047b7          	lui	a5,0x80004
20000eee:	0789                	addi	a5,a5,2 # 80004002 <__StackTop+0x60000002>
20000ef0:	d03c                	sw	a5,96(s0)
20000ef2:	40a2                	lw	ra,8(sp)
20000ef4:	4412                	lw	s0,4(sp)
20000ef6:	0131                	addi	sp,sp,12
20000ef8:	8082                	ret

20000efa <start_await_dma>:
20000efa:	420007b7          	lui	a5,0x42000
20000efe:	06078023          	sb	zero,96(a5) # 42000060 <__StackTop+0x21ffc060>
20000f02:	c7c8                	sw	a0,12(a5)
20000f04:	4705                	li	a4,1
20000f06:	c398                	sw	a4,0(a5)
20000f08:	42000737          	lui	a4,0x42000
20000f0c:	06474783          	lbu	a5,100(a4) # 42000064 <__StackTop+0x21ffc064>
20000f10:	0ff7f793          	zext.b	a5,a5
20000f14:	dfe5                	beqz	a5,20000f0c <start_await_dma+0x12>
20000f16:	420007b7          	lui	a5,0x42000
20000f1a:	4705                	li	a4,1
20000f1c:	06e78223          	sb	a4,100(a5) # 42000064 <__StackTop+0x21ffc064>
20000f20:	06e78023          	sb	a4,96(a5)
20000f24:	8082                	ret

20000f26 <calc_hp_offset_at_curr_temp>:
20000f26:	200017b7          	lui	a5,0x20001
20000f2a:	6cc7a783          	lw	a5,1740(a5) # 200016cc <aon_tick.0>
20000f2e:	cb99                	beqz	a5,20000f44 <calc_hp_offset_at_curr_temp+0x1e>
20000f30:	40000737          	lui	a4,0x40000
20000f34:	0b072703          	lw	a4,176(a4) # 400000b0 <__StackTop+0x1fffc0b0>
20000f38:	8f1d                	sub	a4,a4,a5
20000f3a:	000287b7          	lui	a5,0x28
20000f3e:	17ed                	addi	a5,a5,-5 # 27ffb <hal_clock.c.ca7aeef9+0x2080b>
20000f40:	0ce7f963          	bgeu	a5,a4,20001012 <calc_hp_offset_at_curr_temp+0xec>
20000f44:	1101                	addi	sp,sp,-32
20000f46:	ce06                	sw	ra,28(sp)
20000f48:	cc22                	sw	s0,24(sp)
20000f4a:	ca26                	sw	s1,20(sp)
20000f4c:	400807b7          	lui	a5,0x40080
20000f50:	47d4                	lw	a3,12(a5)
20000f52:	40040437          	lui	s0,0x40040
20000f56:	4018                	lw	a4,0(s0)
20000f58:	c03a                	sw	a4,0(sp)
20000f5a:	4050                	lw	a2,4(s0)
20000f5c:	c232                	sw	a2,4(sp)
20000f5e:	502c                	lw	a1,96(s0)
20000f60:	c42e                	sw	a1,8(sp)
20000f62:	47d8                	lw	a4,12(a5)
20000f64:	00876713          	ori	a4,a4,8
20000f68:	c7d8                	sw	a4,12(a5)
20000f6a:	5828                	lw	a0,112(s0)
20000f6c:	c62a                	sw	a0,12(sp)
20000f6e:	40000637          	lui	a2,0x40000
20000f72:	560c                	lw	a1,40(a2)
20000f74:	5838                	lw	a4,112(s0)
20000f76:	00176713          	ori	a4,a4,1
20000f7a:	d838                	sw	a4,112(s0)
20000f7c:	420024b7          	lui	s1,0x42002
20000f80:	3ff00713          	li	a4,1023
20000f84:	c0d8                	sw	a4,4(s1)
20000f86:	6721                	lui	a4,0x8
20000f88:	c82e                	sw	a1,16(sp)
20000f8a:	8f4d                	or	a4,a4,a1
20000f8c:	d618                	sw	a4,40(a2)
20000f8e:	c7d4                	sw	a3,12(a5)
20000f90:	3f31                	jal	20000eac <trigger_gpadc_temp_sampling>
20000f92:	4521                	li	a0,8
20000f94:	f12ff0ef          	jal	200006a6 <delay_us>
20000f98:	547c                	lw	a5,108(s0)
20000f9a:	20001737          	lui	a4,0x20001
20000f9e:	6f074703          	lbu	a4,1776(a4) # 200016f0 <g_rf_cfg+0x8>
20000fa2:	8f99                	sub	a5,a5,a4
20000fa4:	0791                	addi	a5,a5,4 # 40080004 <__StackTop+0x2007c004>
20000fa6:	4037d713          	srai	a4,a5,0x3
20000faa:	200017b7          	lui	a5,0x20001
20000fae:	58c7a783          	lw	a5,1420(a5) # 2000158c <g_otp_cfg+0x2c>
20000fb2:	83bd                	srli	a5,a5,0xf
20000fb4:	8bfd                	andi	a5,a5,31
20000fb6:	02e787b3          	mul	a5,a5,a4
20000fba:	0795                	addi	a5,a5,5
20000fbc:	4729                	li	a4,10
20000fbe:	02e7c7b3          	div	a5,a5,a4
20000fc2:	20001737          	lui	a4,0x20001
20000fc6:	6ef72023          	sw	a5,1760(a4) # 200016e0 <g_hp_offset>
20000fca:	400006b7          	lui	a3,0x40000
20000fce:	0b06a703          	lw	a4,176(a3) # 400000b0 <__StackTop+0x1fffc0b0>
20000fd2:	200017b7          	lui	a5,0x20001
20000fd6:	6ce7a623          	sw	a4,1740(a5) # 200016cc <aon_tick.0>
20000fda:	0e84a783          	lw	a5,232(s1) # 420020e8 <__StackTop+0x21ffe0e8>
20000fde:	9bf9                	andi	a5,a5,-2
20000fe0:	0ef4a423          	sw	a5,232(s1)
20000fe4:	06042023          	sw	zero,96(s0) # 40040060 <__StackTop+0x2003c060>
20000fe8:	06042823          	sw	zero,112(s0)
20000fec:	40dc                	lw	a5,4(s1)
20000fee:	9bf9                	andi	a5,a5,-2
20000ff0:	c0dc                	sw	a5,4(s1)
20000ff2:	4702                	lw	a4,0(sp)
20000ff4:	c018                	sw	a4,0(s0)
20000ff6:	4612                	lw	a2,4(sp)
20000ff8:	c050                	sw	a2,4(s0)
20000ffa:	47a2                	lw	a5,8(sp)
20000ffc:	d03c                	sw	a5,96(s0)
20000ffe:	4532                	lw	a0,12(sp)
20001000:	d828                	sw	a0,112(s0)
20001002:	45c2                	lw	a1,16(sp)
20001004:	d68c                	sw	a1,40(a3)
20001006:	547c                	lw	a5,108(s0)
20001008:	40f2                	lw	ra,28(sp)
2000100a:	4462                	lw	s0,24(sp)
2000100c:	44d2                	lw	s1,20(sp)
2000100e:	6105                	addi	sp,sp,32
20001010:	8082                	ret
20001012:	8082                	ret

20001014 <RF_OnChip_Cfg_KVCO_Cal_val>:
20001014:	1171                	addi	sp,sp,-4
20001016:	6785                	lui	a5,0x1
20001018:	80478793          	addi	a5,a5,-2044 # 804 <main.c.84df597d+0x38>
2000101c:	00f11023          	sh	a5,0(sp)
20001020:	4789                	li	a5,2
20001022:	00f10123          	sb	a5,2(sp)
20001026:	832e                	mv	t1,a1
20001028:	005c                	addi	a5,sp,4
2000102a:	97ae                	add	a5,a5,a1
2000102c:	ffc78603          	lb	a2,-4(a5)
20001030:	47c9                	li	a5,18
20001032:	06a7e263          	bltu	a5,a0,20001096 <RF_OnChip_Cfg_KVCO_Cal_val+0x82>
20001036:	47a1                	li	a5,8
20001038:	00a7e763          	bltu	a5,a0,20001046 <RF_OnChip_Cfg_KVCO_Cal_val+0x32>
2000103c:	00161713          	slli	a4,a2,0x1
20001040:	01871613          	slli	a2,a4,0x18
20001044:	8661                	srai	a2,a2,0x18
20001046:	4785                	li	a5,1
20001048:	10f58d63          	beq	a1,a5,20001162 <RF_OnChip_Cfg_KVCO_Cal_val+0x14e>
2000104c:	4581                	li	a1,0
2000104e:	00159793          	slli	a5,a1,0x1
20001052:	97ae                	add	a5,a5,a1
20001054:	200015b7          	lui	a1,0x20001
20001058:	6d458593          	addi	a1,a1,1748 # 200016d4 <g_hp>
2000105c:	95be                	add	a1,a1,a5
2000105e:	959a                	add	a1,a1,t1
20001060:	0005c703          	lbu	a4,0(a1)
20001064:	200017b7          	lui	a5,0x20001
20001068:	6e07a683          	lw	a3,1760(a5) # 200016e0 <g_hp_offset>
2000106c:	96ba                	add	a3,a3,a4
2000106e:	420015b7          	lui	a1,0x42001
20001072:	5188                	lw	a0,32(a1)
20001074:	77c1                	lui	a5,0xffff0
20001076:	8d7d                	and	a0,a0,a5
20001078:	20000737          	lui	a4,0x20000
2000107c:	2a470713          	addi	a4,a4,676 # 200002a4 <g_lp>
20001080:	971a                	add	a4,a4,t1
20001082:	00074783          	lbu	a5,0(a4)
20001086:	07a2                	slli	a5,a5,0x8
20001088:	00d60733          	add	a4,a2,a3
2000108c:	8fd9                	or	a5,a5,a4
2000108e:	8fc9                	or	a5,a5,a0
20001090:	d19c                	sw	a5,32(a1)
20001092:	0111                	addi	sp,sp,4
20001094:	8082                	ret
20001096:	03a00793          	li	a5,58
2000109a:	02a7f563          	bgeu	a5,a0,200010c4 <RF_OnChip_Cfg_KVCO_Cal_val+0xb0>
2000109e:	04400793          	li	a5,68
200010a2:	00a7f763          	bgeu	a5,a0,200010b0 <RF_OnChip_Cfg_KVCO_Cal_val+0x9c>
200010a6:	00161713          	slli	a4,a2,0x1
200010aa:	01871613          	slli	a2,a4,0x18
200010ae:	8661                	srai	a2,a2,0x18
200010b0:	40c00733          	neg	a4,a2
200010b4:	01871613          	slli	a2,a4,0x18
200010b8:	8661                	srai	a2,a2,0x18
200010ba:	4785                	li	a5,1
200010bc:	04f58963          	beq	a1,a5,2000110e <RF_OnChip_Cfg_KVCO_Cal_val+0xfa>
200010c0:	4589                	li	a1,2
200010c2:	b771                	j	2000104e <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
200010c4:	fed50793          	addi	a5,a0,-19
200010c8:	0ff7f793          	zext.b	a5,a5
200010cc:	4735                	li	a4,13
200010ce:	00f77b63          	bgeu	a4,a5,200010e4 <RF_OnChip_Cfg_KVCO_Cal_val+0xd0>
200010d2:	4769                	li	a4,26
200010d4:	0af76463          	bltu	a4,a5,2000117c <RF_OnChip_Cfg_KVCO_Cal_val+0x168>
200010d8:	4705                	li	a4,1
200010da:	00e58f63          	beq	a1,a4,200010f8 <RF_OnChip_Cfg_KVCO_Cal_val+0xe4>
200010de:	4601                	li	a2,0
200010e0:	4585                	li	a1,1
200010e2:	b7b5                	j	2000104e <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
200010e4:	4705                	li	a4,1
200010e6:	00e58563          	beq	a1,a4,200010f0 <RF_OnChip_Cfg_KVCO_Cal_val+0xdc>
200010ea:	4601                	li	a2,0
200010ec:	4581                	li	a1,0
200010ee:	b785                	j	2000104e <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
200010f0:	4711                	li	a4,4
200010f2:	06f77563          	bgeu	a4,a5,2000115c <RF_OnChip_Cfg_KVCO_Cal_val+0x148>
200010f6:	4581                	li	a1,0
200010f8:	fdf50513          	addi	a0,a0,-33
200010fc:	0ff57513          	zext.b	a0,a0
20001100:	470d                	li	a4,3
20001102:	4601                	li	a2,0
20001104:	06a77063          	bgeu	a4,a0,20001164 <RF_OnChip_Cfg_KVCO_Cal_val+0x150>
20001108:	a031                	j	20001114 <RF_OnChip_Cfg_KVCO_Cal_val+0x100>
2000110a:	4589                	li	a1,2
2000110c:	b7f5                	j	200010f8 <RF_OnChip_Cfg_KVCO_Cal_val+0xe4>
2000110e:	02800793          	li	a5,40
20001112:	4589                	li	a1,2
20001114:	fe578713          	addi	a4,a5,-27 # fffeffe5 <__StackTop+0xdffebfe5>
20001118:	0ff77713          	zext.b	a4,a4
2000111c:	468d                	li	a3,3
2000111e:	04e6f363          	bgeu	a3,a4,20001164 <RF_OnChip_Cfg_KVCO_Cal_val+0x150>
20001122:	ff678713          	addi	a4,a5,-10
20001126:	0ff77713          	zext.b	a4,a4
2000112a:	468d                	li	a3,3
2000112c:	00e6fc63          	bgeu	a3,a4,20001144 <RF_OnChip_Cfg_KVCO_Cal_val+0x130>
20001130:	fe978713          	addi	a4,a5,-23
20001134:	0ff77713          	zext.b	a4,a4
20001138:	00e6f663          	bgeu	a3,a4,20001144 <RF_OnChip_Cfg_KVCO_Cal_val+0x130>
2000113c:	02300713          	li	a4,35
20001140:	f0f777e3          	bgeu	a4,a5,2000104e <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
20001144:	00159793          	slli	a5,a1,0x1
20001148:	97ae                	add	a5,a5,a1
2000114a:	200015b7          	lui	a1,0x20001
2000114e:	6d458593          	addi	a1,a1,1748 # 200016d4 <g_hp>
20001152:	95be                	add	a1,a1,a5
20001154:	0015c703          	lbu	a4,1(a1)
20001158:	1779                	addi	a4,a4,-2
2000115a:	b729                	j	20001064 <RF_OnChip_Cfg_KVCO_Cal_val+0x50>
2000115c:	4601                	li	a2,0
2000115e:	4581                	li	a1,0
20001160:	a011                	j	20001164 <RF_OnChip_Cfg_KVCO_Cal_val+0x150>
20001162:	4581                	li	a1,0
20001164:	00159793          	slli	a5,a1,0x1
20001168:	97ae                	add	a5,a5,a1
2000116a:	200015b7          	lui	a1,0x20001
2000116e:	6d458593          	addi	a1,a1,1748 # 200016d4 <g_hp>
20001172:	95be                	add	a1,a1,a5
20001174:	0015c703          	lbu	a4,1(a1)
20001178:	0709                	addi	a4,a4,2
2000117a:	b5ed                	j	20001064 <RF_OnChip_Cfg_KVCO_Cal_val+0x50>
2000117c:	4705                	li	a4,1
2000117e:	f8e586e3          	beq	a1,a4,2000110a <RF_OnChip_Cfg_KVCO_Cal_val+0xf6>
20001182:	4601                	li	a2,0
20001184:	4589                	li	a1,2
20001186:	b5e1                	j	2000104e <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>

20001188 <RF_OnChip_Corner_Cal_Cfg>:
20001188:	1151                	addi	sp,sp,-12
2000118a:	c406                	sw	ra,8(sp)
2000118c:	249d                	jal	200013f2 <omw_rf_cal_apply_core>
2000118e:	40a2                	lw	ra,8(sp)
20001190:	0131                	addi	sp,sp,12
20001192:	8082                	ret

20001194 <RF_OnChip_DCOC_Cal_Bw_Cfg>:
20001194:	200017b7          	lui	a5,0x20001
20001198:	6d07c783          	lbu	a5,1744(a5) # 200016d0 <cur_bw>
2000119c:	00a78663          	beq	a5,a0,200011a8 <RF_OnChip_DCOC_Cal_Bw_Cfg+0x14>
200011a0:	200017b7          	lui	a5,0x20001
200011a4:	6ca78823          	sb	a0,1744(a5) # 200016d0 <cur_bw>
200011a8:	8082                	ret

200011aa <RF_OnChip_DCOC_Cal_Cfg>:
200011aa:	200017b7          	lui	a5,0x20001
200011ae:	577d                	li	a4,-1
200011b0:	6ce78823          	sb	a4,1744(a5) # 200016d0 <cur_bw>
200011b4:	20001637          	lui	a2,0x20001
200011b8:	6e860613          	addi	a2,a2,1768 # 200016e8 <g_rf_cfg>
200011bc:	420026b7          	lui	a3,0x42002
200011c0:	02068693          	addi	a3,a3,32 # 42002020 <__StackTop+0x21ffe020>
200011c4:	4701                	li	a4,0
200011c6:	45a5                	li	a1,9
200011c8:	00e65783          	lhu	a5,14(a2)
200011cc:	0792                	slli	a5,a5,0x4
200011ce:	97ba                	add	a5,a5,a4
200011d0:	c29c                	sw	a5,0(a3)
200011d2:	0705                	addi	a4,a4,1
200011d4:	0609                	addi	a2,a2,2
200011d6:	0691                	addi	a3,a3,4
200011d8:	feb718e3          	bne	a4,a1,200011c8 <RF_OnChip_DCOC_Cal_Cfg+0x1e>
200011dc:	420026b7          	lui	a3,0x42002
200011e0:	0c46a783          	lw	a5,196(a3) # 420020c4 <__StackTop+0x21ffe0c4>
200011e4:	f4000737          	lui	a4,0xf4000
200011e8:	177d                	addi	a4,a4,-1 # f3ffffff <__StackTop+0xd3ffbfff>
200011ea:	8f7d                	and	a4,a4,a5
200011ec:	200017b7          	lui	a5,0x20001
200011f0:	6f47c783          	lbu	a5,1780(a5) # 200016f4 <g_rf_cfg+0xc>
200011f4:	07ea                	slli	a5,a5,0x1a
200011f6:	8fd9                	or	a5,a5,a4
200011f8:	0cf6a223          	sw	a5,196(a3)
200011fc:	8082                	ret

200011fe <RF_OnChip_RC_Cal_Cfg>:
200011fe:	8082                	ret

20001200 <RF_OnChip_KVCO_Cal_Cfg>:
20001200:	8082                	ret

20001202 <RF_OnChip_Base_Init>:
20001202:	1151                	addi	sp,sp,-12
20001204:	c406                	sw	ra,8(sp)
20001206:	c222                	sw	s0,4(sp)
20001208:	c026                	sw	s1,0(sp)
2000120a:	42002437          	lui	s0,0x42002
2000120e:	441c                	lw	a5,8(s0)
20001210:	fc07f793          	andi	a5,a5,-64
20001214:	c41c                	sw	a5,8(s0)
20001216:	479d                	li	a5,7
20001218:	c85c                	sw	a5,20(s0)
2000121a:	4c5c                	lw	a5,28(s0)
2000121c:	7771                	lui	a4,0xffffc
2000121e:	0741                	addi	a4,a4,16 # ffffc010 <__StackTop+0xdfff8010>
20001220:	8ff9                	and	a5,a5,a4
20001222:	6711                	lui	a4,0x4
20001224:	f8870713          	addi	a4,a4,-120 # 3f88 <driver_timer.c.1b329290+0x1072>
20001228:	8fd9                	or	a5,a5,a4
2000122a:	cc5c                	sw	a5,28(s0)
2000122c:	420014b7          	lui	s1,0x42001
20001230:	509c                	lw	a5,32(s1)
20001232:	ff010737          	lui	a4,0xff010
20001236:	177d                	addi	a4,a4,-1 # ff00ffff <__StackTop+0xdf00bfff>
20001238:	8ff9                	and	a5,a5,a4
2000123a:	00140737          	lui	a4,0x140
2000123e:	8fd9                	or	a5,a5,a4
20001240:	d09c                	sw	a5,32(s1)
20001242:	47b1                	li	a5,12
20001244:	14f4a823          	sw	a5,336(s1) # 42001150 <__StackTop+0x21ffd150>
20001248:	405c                	lw	a5,4(s0)
2000124a:	2007e793          	ori	a5,a5,512
2000124e:	c05c                	sw	a5,4(s0)
20001250:	400007b7          	lui	a5,0x40000
20001254:	470d                	li	a4,3
20001256:	30e7a023          	sw	a4,768(a5) # 40000300 <__StackTop+0x1fffc300>
2000125a:	0e042783          	lw	a5,224(s0) # 420020e0 <__StackTop+0x21ffe0e0>
2000125e:	e3f7f793          	andi	a5,a5,-449
20001262:	0c07e793          	ori	a5,a5,192
20001266:	0ef42023          	sw	a5,224(s0)
2000126a:	0e442783          	lw	a5,228(s0)
2000126e:	e1f7f793          	andi	a5,a5,-481
20001272:	1607e793          	ori	a5,a5,352
20001276:	0ef42223          	sw	a5,228(s0)
2000127a:	0d442783          	lw	a5,212(s0)
2000127e:	6705                	lui	a4,0x1
20001280:	80070713          	addi	a4,a4,-2048 # 800 <main.c.84df597d+0x34>
20001284:	8fd9                	or	a5,a5,a4
20001286:	0cf42a23          	sw	a5,212(s0)
2000128a:	3c69                	jal	20000d24 <omw_rf_set_high_perf_apply>
2000128c:	0ac42783          	lw	a5,172(s0)
20001290:	eff7f793          	andi	a5,a5,-257
20001294:	0af42623          	sw	a5,172(s0)
20001298:	200007b7          	lui	a5,0x20000
2000129c:	52a7c783          	lbu	a5,1322(a5) # 2000052a <rf_wb_sat_th>
200012a0:	10f4ac23          	sw	a5,280(s1)
200012a4:	6711                	lui	a4,0x4
200012a6:	fff70793          	addi	a5,a4,-1 # 3fff <driver_timer.c.1b329290+0x10e9>
200012aa:	12f4a823          	sw	a5,304(s1)
200012ae:	40a2                	lw	ra,8(sp)
200012b0:	4412                	lw	s0,4(sp)
200012b2:	4482                	lw	s1,0(sp)
200012b4:	0131                	addi	sp,sp,12
200012b6:	8082                	ret

200012b8 <RF_OnChip_Cali_Cfg>:
200012b8:	1151                	addi	sp,sp,-12
200012ba:	c406                	sw	ra,8(sp)
200012bc:	35f1                	jal	20001188 <RF_OnChip_Corner_Cal_Cfg>
200012be:	35f5                	jal	200011aa <RF_OnChip_DCOC_Cal_Cfg>
200012c0:	40a2                	lw	ra,8(sp)
200012c2:	0131                	addi	sp,sp,12
200012c4:	8082                	ret

200012c6 <dynamic_agc_info_get2>:
200012c6:	200007b7          	lui	a5,0x20000
200012ca:	2a07c783          	lbu	a5,672(a5) # 200002a0 <dynamic_agc_ctrl_status>
200012ce:	cb9d                	beqz	a5,20001304 <dynamic_agc_info_get2+0x3e>
200012d0:	0a050a63          	beqz	a0,20001384 <dynamic_agc_info_get2+0xbe>
200012d4:	42001737          	lui	a4,0x42001
200012d8:	10072703          	lw	a4,256(a4) # 42001100 <__StackTop+0x21ffd100>
200012dc:	8b05                	andi	a4,a4,1
200012de:	e305                	bnez	a4,200012fe <dynamic_agc_info_get2+0x38>
200012e0:	420017b7          	lui	a5,0x42001
200012e4:	1ec7a703          	lw	a4,492(a5) # 420011ec <__StackTop+0x21ffd1ec>
200012e8:	1007a683          	lw	a3,256(a5)
200012ec:	0016e693          	ori	a3,a3,1
200012f0:	10d7a023          	sw	a3,256(a5)
200012f4:	0ff77713          	zext.b	a4,a4
200012f8:	10e7a223          	sw	a4,260(a5)
200012fc:	8082                	ret
200012fe:	4705                	li	a4,1
20001300:	00e78363          	beq	a5,a4,20001306 <dynamic_agc_info_get2+0x40>
20001304:	8082                	ret
20001306:	420017b7          	lui	a5,0x42001
2000130a:	1e07a683          	lw	a3,480(a5) # 420011e0 <__StackTop+0x21ffd1e0>
2000130e:	0ff6f713          	zext.b	a4,a3
20001312:	1e47a783          	lw	a5,484(a5)
20001316:	0ff7f593          	zext.b	a1,a5
2000131a:	07f6f613          	andi	a2,a3,127
2000131e:	0407f793          	andi	a5,a5,64
20001322:	c3cd                	beqz	a5,200013c4 <dynamic_agc_info_get2+0xfe>
20001324:	04077713          	andi	a4,a4,64
20001328:	e319                	bnez	a4,2000132e <dynamic_agc_info_get2+0x68>
2000132a:	07f00613          	li	a2,127
2000132e:	420017b7          	lui	a5,0x42001
20001332:	1ec7a683          	lw	a3,492(a5) # 420011ec <__StackTop+0x21ffd1ec>
20001336:	0ff6f693          	zext.b	a3,a3
2000133a:	0046d793          	srli	a5,a3,0x4
2000133e:	00f6f713          	andi	a4,a3,15
20001342:	07600513          	li	a0,118
20001346:	08b56b63          	bltu	a0,a1,200013dc <dynamic_agc_info_get2+0x116>
2000134a:	06b00513          	li	a0,107
2000134e:	00b56c63          	bltu	a0,a1,20001366 <dynamic_agc_info_get2+0xa0>
20001352:	8aa1                	andi	a3,a3,8
20001354:	ea89                	bnez	a3,20001366 <dynamic_agc_info_get2+0xa0>
20001356:	0705                	addi	a4,a4,1
20001358:	0ff77713          	zext.b	a4,a4
2000135c:	cbb9                	beqz	a5,200013b2 <dynamic_agc_info_get2+0xec>
2000135e:	17fd                	addi	a5,a5,-1
20001360:	0ff7f793          	zext.b	a5,a5
20001364:	a0b9                	j	200013b2 <dynamic_agc_info_get2+0xec>
20001366:	07600693          	li	a3,118
2000136a:	02c6ef63          	bltu	a3,a2,200013a8 <dynamic_agc_info_get2+0xe2>
2000136e:	06b00693          	li	a3,107
20001372:	04c6e063          	bltu	a3,a2,200013b2 <dynamic_agc_info_get2+0xec>
20001376:	469d                	li	a3,7
20001378:	02f6ed63          	bltu	a3,a5,200013b2 <dynamic_agc_info_get2+0xec>
2000137c:	0785                	addi	a5,a5,1
2000137e:	0ff7f793          	zext.b	a5,a5
20001382:	a805                	j	200013b2 <dynamic_agc_info_get2+0xec>
20001384:	42001737          	lui	a4,0x42001
20001388:	10072783          	lw	a5,256(a4) # 42001100 <__StackTop+0x21ffd100>
2000138c:	9bf9                	andi	a5,a5,-2
2000138e:	10f72023          	sw	a5,256(a4)
20001392:	8082                	ret
20001394:	420017b7          	lui	a5,0x42001
20001398:	1ec7a703          	lw	a4,492(a5) # 420011ec <__StackTop+0x21ffd1ec>
2000139c:	0ff77713          	zext.b	a4,a4
200013a0:	00475793          	srli	a5,a4,0x4
200013a4:	8b3d                	andi	a4,a4,15
200013a6:	ef05                	bnez	a4,200013de <dynamic_agc_info_get2+0x118>
200013a8:	00078563          	beqz	a5,200013b2 <dynamic_agc_info_get2+0xec>
200013ac:	17fd                	addi	a5,a5,-1
200013ae:	0ff7f793          	zext.b	a5,a5
200013b2:	0792                	slli	a5,a5,0x4
200013b4:	973e                	add	a4,a4,a5
200013b6:	0ff77713          	zext.b	a4,a4
200013ba:	420017b7          	lui	a5,0x42001
200013be:	10e7a223          	sw	a4,260(a5) # 42001104 <__StackTop+0x21ffd104>
200013c2:	8082                	ret
200013c4:	04077713          	andi	a4,a4,64
200013c8:	d771                	beqz	a4,20001394 <dynamic_agc_info_get2+0xce>
200013ca:	420017b7          	lui	a5,0x42001
200013ce:	1ec7a703          	lw	a4,492(a5) # 420011ec <__StackTop+0x21ffd1ec>
200013d2:	0ff77713          	zext.b	a4,a4
200013d6:	00475793          	srli	a5,a4,0x4
200013da:	8b3d                	andi	a4,a4,15
200013dc:	d749                	beqz	a4,20001366 <dynamic_agc_info_get2+0xa0>
200013de:	177d                	addi	a4,a4,-1
200013e0:	0ff77713          	zext.b	a4,a4
200013e4:	469d                	li	a3,7
200013e6:	fcf6e6e3          	bltu	a3,a5,200013b2 <dynamic_agc_info_get2+0xec>
200013ea:	0785                	addi	a5,a5,1
200013ec:	0ff7f793          	zext.b	a5,a5
200013f0:	b7c9                	j	200013b2 <dynamic_agc_info_get2+0xec>

200013f2 <omw_rf_cal_apply_core>:
200013f2:	400806b7          	lui	a3,0x40080
200013f6:	1046a603          	lw	a2,260(a3) # 40080104 <__StackTop+0x2007c104>
200013fa:	20001737          	lui	a4,0x20001
200013fe:	6e870713          	addi	a4,a4,1768 # 200016e8 <g_rf_cfg>
20001402:	00474783          	lbu	a5,4(a4)
20001406:	078e                	slli	a5,a5,0x3
20001408:	00574583          	lbu	a1,5(a4)
2000140c:	05a2                	slli	a1,a1,0x8
2000140e:	8fcd                	or	a5,a5,a1
20001410:	00174583          	lbu	a1,1(a4)
20001414:	05ba                	slli	a1,a1,0xe
20001416:	8fcd                	or	a5,a5,a1
20001418:	fffc05b7          	lui	a1,0xfffc0
2000141c:	8e6d                	and	a2,a2,a1
2000141e:	8fd1                	or	a5,a5,a2
20001420:	6609                	lui	a2,0x2
20001422:	0609                	addi	a2,a2,2 # 2002 <driver_gpio.c.69701eba+0xe4d>
20001424:	8fd1                	or	a5,a5,a2
20001426:	10f6a223          	sw	a5,260(a3)
2000142a:	1106a783          	lw	a5,272(a3)
2000142e:	87f7f613          	andi	a2,a5,-1921
20001432:	00774783          	lbu	a5,7(a4)
20001436:	17f9                	addi	a5,a5,-2
20001438:	079e                	slli	a5,a5,0x7
2000143a:	8fd1                	or	a5,a5,a2
2000143c:	10f6a823          	sw	a5,272(a3)
20001440:	42002637          	lui	a2,0x42002
20001444:	460c                	lw	a1,8(a2)
20001446:	800807b7          	lui	a5,0x80080
2000144a:	87f78793          	addi	a5,a5,-1921 # 8007f87f <__StackTop+0x6007b87f>
2000144e:	8dfd                	and	a1,a1,a5
20001450:	00274683          	lbu	a3,2(a4)
20001454:	0685                	addi	a3,a3,1
20001456:	00374783          	lbu	a5,3(a4)
2000145a:	079e                	slli	a5,a5,0x7
2000145c:	00074703          	lbu	a4,0(a4)
20001460:	076e                	slli	a4,a4,0x1b
20001462:	8fd9                	or	a5,a5,a4
20001464:	01369713          	slli	a4,a3,0x13
20001468:	8fd9                	or	a5,a5,a4
2000146a:	06de                	slli	a3,a3,0x17
2000146c:	8fd5                	or	a5,a5,a3
2000146e:	8fcd                	or	a5,a5,a1
20001470:	c61c                	sw	a5,8(a2)
20001472:	8082                	ret

20001474 <omw_svc_24g_tx_end>:
20001474:	200017b7          	lui	a5,0x20001
20001478:	740780a3          	sb	zero,1857(a5) # 20001741 <tx_restart_flag>
2000147c:	200017b7          	lui	a5,0x20001
20001480:	4705                	li	a4,1
20001482:	70e784a3          	sb	a4,1801(a5) # 20001709 <current_tx_rx_switch_flag>
20001486:	8082                	ret

20001488 <omw_svc_24g_rx_end>:
20001488:	200017b7          	lui	a5,0x20001
2000148c:	5b478793          	addi	a5,a5,1460 # 200015b4 <rf_2g4_mgr>
20001490:	02078fa3          	sb	zero,63(a5)
20001494:	200017b7          	lui	a5,0x20001
20001498:	74078023          	sb	zero,1856(a5) # 20001740 <rx_restart_flag>
2000149c:	e151                	bnez	a0,20001520 <omw_svc_24g_rx_end+0x98>
2000149e:	200017b7          	lui	a5,0x20001
200014a2:	70c7a783          	lw	a5,1804(a5) # 2000170c <ptr_rx_data>
200014a6:	cfad                	beqz	a5,20001520 <omw_svc_24g_rx_end+0x98>
200014a8:	1151                	addi	sp,sp,-12
200014aa:	c406                	sw	ra,8(sp)
200014ac:	c222                	sw	s0,4(sp)
200014ae:	200017b7          	lui	a5,0x20001
200014b2:	7427c783          	lbu	a5,1858(a5) # 20001742 <tx_rx_cfg_mode>
200014b6:	0ff7f793          	zext.b	a5,a5
200014ba:	e7b1                	bnez	a5,20001506 <omw_svc_24g_rx_end+0x7e>
200014bc:	200017b7          	lui	a5,0x20001
200014c0:	70c78793          	addi	a5,a5,1804 # 2000170c <ptr_rx_data>
200014c4:	4398                	lw	a4,0(a5)
200014c6:	20001437          	lui	s0,0x20001
200014ca:	5b440413          	addi	s0,s0,1460 # 200015b4 <rf_2g4_mgr>
200014ce:	01e44683          	lbu	a3,30(s0)
200014d2:	00d70023          	sb	a3,0(a4)
200014d6:	4398                	lw	a4,0(a5)
200014d8:	02544683          	lbu	a3,37(s0)
200014dc:	00d700a3          	sb	a3,1(a4)
200014e0:	4388                	lw	a0,0(a5)
200014e2:	439c                	lw	a5,0(a5)
200014e4:	0017c583          	lbu	a1,1(a5)
200014e8:	0589                	addi	a1,a1,2 # fffc0002 <__StackTop+0xdffbc002>
200014ea:	0ff5f593          	zext.b	a1,a1
200014ee:	896ff0ef          	jal	20000584 <rf_2g4_rx_handler>
200014f2:	00040f23          	sb	zero,30(s0)
200014f6:	020402a3          	sb	zero,37(s0)
200014fa:	02040323          	sb	zero,38(s0)
200014fe:	40a2                	lw	ra,8(sp)
20001500:	4412                	lw	s0,4(sp)
20001502:	0131                	addi	sp,sp,12
20001504:	8082                	ret
20001506:	200017b7          	lui	a5,0x20001
2000150a:	70c7a503          	lw	a0,1804(a5) # 2000170c <ptr_rx_data>
2000150e:	200007b7          	lui	a5,0x20000
20001512:	57e7d583          	lhu	a1,1406(a5) # 2000057e <rf_2g4_rx_data_length>
20001516:	0ff5f593          	zext.b	a1,a1
2000151a:	86aff0ef          	jal	20000584 <rf_2g4_rx_handler>
2000151e:	b7c5                	j	200014fe <omw_svc_24g_rx_end+0x76>
20001520:	8082                	ret
	...
