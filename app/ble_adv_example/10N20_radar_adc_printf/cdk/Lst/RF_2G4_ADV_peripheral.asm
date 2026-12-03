
.//Obj/RF_2G4_ADV_peripheral.elf:     file format elf32-littleriscv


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
10000048:	136030ef          	jal	1000317e <sys_entry>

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

100000b4 <app_init>:
 * @param 无S
 * @return 无
 * @note 调用设备层外设初始化函数
 */
void app_init(void)
{
100000b4:	1171                	addi	sp,sp,-4
100000b6:	c006                	sw	ra,0(sp)
	app_rf_2g4_init();
100000b8:	2af1                	jal	10000294 <app_rf_2g4_init>
	dev_sim_i2c_init();
100000ba:	49d000ef          	jal	10000d56 <dev_sim_i2c_init>
	dev_ls_init();
100000be:	46a010ef          	jal	10001528 <dev_ls_init>
	ir_init(dev_radar_timer_stop);
100000c2:	10002537          	lui	a0,0x10002
100000c6:	86c50513          	addi	a0,a0,-1940 # 1000186c <dev_radar_timer_stop>
100000ca:	1c8010ef          	jal	10001292 <ir_init>
	dev_light_init();
100000ce:	23e010ef          	jal	1000130c <dev_light_init>
	param_init();
100000d2:	341000ef          	jal	10000c12 <param_init>
	record_start_time();
100000d6:	121000ef          	jal	100009f6 <record_start_time>
	DELAY_MS(1000);
100000da:	3e800513          	li	a0,1000
100000de:	4e5010ef          	jal	10001dc2 <clkcal_delayms>
	dev_radar_init();
100000e2:	34f010ef          	jal	10001c30 <dev_radar_init>
	event_init();
100000e6:	2131                	jal	100004f2 <event_init>
	dev_wdt_init();
100000e8:	483010ef          	jal	10001d6a <dev_wdt_init>
	dev_wdt_feed();
	//gpio_set_output(1<<GPIO_PIN4,GPIO_HIGH);
}
100000ec:	4082                	lw	ra,0(sp)
100000ee:	0111                	addi	sp,sp,4
	dev_wdt_feed();
100000f0:	4710106f          	j	10001d60 <dev_wdt_feed>

100000f4 <main>:
 * @param 无
 * @return 程序执行状态，0表示正常
 * @note 程序入口点，初始化日志并调用RF测试函数
 */
int main(void)
{
100000f4:	1161                	addi	sp,sp,-8
100000f6:	c206                	sw	ra,4(sp)
	//set_sys_clk(SYS_CLK_PLL48M);
	
#if(LOG_ENABLE)
	log_dbg_init();                           		// 初始化日志调试功能
100000f8:	6e5020ef          	jal	10002fdc <log_dbg_init>
	
	log_printf("SDK_VERSION:%x \n",SDK_VERSION);  	// 打印SDK版本
100000fc:	65c1                	lui	a1,0x10
100000fe:	10005537          	lui	a0,0x10005
10000102:	10158593          	addi	a1,a1,257 # 10101 <__RAM_SIZE+0xc101>
10000106:	8b450513          	addi	a0,a0,-1868 # 100048b4 <memset+0x14>
1000010a:	6fb020ef          	jal	10003004 <log_printf>
	log_printf("SDK_DATE:%x \n",SDK_DATE);    	 	// 打印SDK日期
1000010e:	202605b7          	lui	a1,0x20260
10000112:	10005537          	lui	a0,0x10005
10000116:	61758593          	addi	a1,a1,1559 # 20260617 <__StackTop+0x25c617>
1000011a:	8c850513          	addi	a0,a0,-1848 # 100048c8 <memset+0x28>
1000011e:	6e7020ef          	jal	10003004 <log_printf>
#endif

	flash_unlock(); 
10000122:	10000097          	auipc	ra,0x10000
10000126:	774080e7          	jalr	1908(ra) # 20000896 <flash_unlock>
	app_init();
1000012a:	3769                	jal	100000b4 <app_init>
	
	uint8_t data1 = 0;
	dev_sim_i2c_read_reg(0x60, &data1);
1000012c:	00310593          	addi	a1,sp,3
10000130:	06000513          	li	a0,96
	uint8_t data1 = 0;
10000134:	000101a3          	sb	zero,3(sp)
	dev_sim_i2c_read_reg(0x60, &data1);
10000138:	637000ef          	jal	10000f6e <dev_sim_i2c_read_reg>
	log_printf("data1:%d\n", data1);
1000013c:	00314583          	lbu	a1,3(sp)
10000140:	10005537          	lui	a0,0x10005
10000144:	8d850513          	addi	a0,a0,-1832 # 100048d8 <memset+0x38>
10000148:	6bd020ef          	jal	10003004 <log_printf>
//	app_param.dim_delay = 100;
//	param_save();

	while (1)
	{
		hal_clock_time_run();  
1000014c:	727020ef          	jal	10003072 <hal_clock_time_run>
		
		eliminate_dithering_run();
10000150:	2965                	jal	10000608 <eliminate_dithering_run>
		// 事件处理
		app_process_events();
10000152:	2771                	jal	100008de <app_process_events>
		// 灯控
		light_process();
10000154:	0f1000ef          	jal	10000a44 <light_process>
		// 雷达
		dev_radar_process();
10000158:	043010ef          	jal	1000199a <dev_radar_process>
		// 蓝牙
		//rf_2g4_process();
		// 红外
		ir_process();
1000015c:	290d                	jal	1000058e <ir_process>
		
		dev_wdt_feed();
1000015e:	403010ef          	jal	10001d60 <dev_wdt_feed>
	while (1)
10000162:	b7ed                	j	1000014c <main+0x58>

10000164 <UART1_Handler>:
}

ATTRIBUTE_ISR void UART1_Handler(void)
{

}
10000164:	30200073          	mret

10000168 <WDT_Handler>:
ATTRIBUTE_ISR void GPADC_Handler(void)
{

}

ATTRIBUTE_ISR void WDT_Handler(void)
10000168:	30200073          	mret

1000016c <TIMER0_Handler>:
		ir_Intr_Handler();
	}
}

ATTRIBUTE_ISR void TIMER0_Handler(void)
{
1000016c:	fd810113          	addi	sp,sp,-40
10000170:	ca2a                	sw	a0,20(sp)
//	log_printf("timer 0 int \n");
	timerx_int_clear(TIMER0);
10000172:	4501                	li	a0,0
{
10000174:	d206                	sw	ra,36(sp)
10000176:	d016                	sw	t0,32(sp)
10000178:	ce1a                	sw	t1,28(sp)
1000017a:	cc1e                	sw	t2,24(sp)
1000017c:	c82e                	sw	a1,16(sp)
1000017e:	c632                	sw	a2,12(sp)
10000180:	c436                	sw	a3,8(sp)
10000182:	c23a                	sw	a4,4(sp)
10000184:	c03e                	sw	a5,0(sp)
	timerx_int_clear(TIMER0);
10000186:	71c020ef          	jal	100028a2 <timerx_int_clear>
}
1000018a:	5092                	lw	ra,36(sp)
1000018c:	5282                	lw	t0,32(sp)
1000018e:	4372                	lw	t1,28(sp)
10000190:	43e2                	lw	t2,24(sp)
10000192:	4552                	lw	a0,20(sp)
10000194:	45c2                	lw	a1,16(sp)
10000196:	4632                	lw	a2,12(sp)
10000198:	46a2                	lw	a3,8(sp)
1000019a:	4712                	lw	a4,4(sp)
1000019c:	4782                	lw	a5,0(sp)
1000019e:	02810113          	addi	sp,sp,40
100001a2:	30200073          	mret

100001a6 <TIMER1_Handler>:

uint8_t ls_adc_flag = 0;
ATTRIBUTE_ISR void TIMER1_Handler(void)
{
100001a6:	fd410113          	addi	sp,sp,-44
100001aa:	cc22                	sw	s0,24(sp)
100001ac:	c23a                	sw	a4,4(sp)
100001ae:	c03e                	sw	a5,0(sp)
//	hal_clock_time_run();  
//	uint32_t t_tick_time1 = hal_clock_get_system_tick();

	set_radar_flag_true();
	if (ls_adc_flag++ >= 125)
100001b0:	20002437          	lui	s0,0x20002
{
100001b4:	d406                	sw	ra,40(sp)
100001b6:	d216                	sw	t0,36(sp)
100001b8:	d01a                	sw	t1,32(sp)
100001ba:	ce1e                	sw	t2,28(sp)
100001bc:	ca2a                	sw	a0,20(sp)
100001be:	c82e                	sw	a1,16(sp)
100001c0:	c632                	sw	a2,12(sp)
100001c2:	c436                	sw	a3,8(sp)
	set_radar_flag_true();
100001c4:	732010ef          	jal	100018f6 <set_radar_flag_true>
	if (ls_adc_flag++ >= 125)
100001c8:	a6844783          	lbu	a5,-1432(s0) # 20001a68 <ls_adc_flag>
100001cc:	00178713          	addi	a4,a5,1
100001d0:	a6e40423          	sb	a4,-1432(s0)
100001d4:	07c00713          	li	a4,124
100001d8:	00f77663          	bgeu	a4,a5,100001e4 <TIMER1_Handler+0x3e>
	{
		dev_ls_detect();
100001dc:	3ea010ef          	jal	100015c6 <dev_ls_detect>
		ls_adc_flag = 0;
100001e0:	a6040423          	sb	zero,-1432(s0)
//	hal_clock_time_run();  
//	uint32_t t_tick_time2 = hal_clock_get_system_tick();
//	
//	log_printf("t_tick_time2 - t_tick_time1:%d\n", t_tick_time2 - t_tick_time1);
	//log_printf("timer1\n");
	timerx_int_clear(TIMER1);
100001e4:	4505                	li	a0,1
100001e6:	6bc020ef          	jal	100028a2 <timerx_int_clear>
}
100001ea:	4462                	lw	s0,24(sp)
100001ec:	50a2                	lw	ra,40(sp)
100001ee:	5292                	lw	t0,36(sp)
100001f0:	5302                	lw	t1,32(sp)
100001f2:	43f2                	lw	t2,28(sp)
100001f4:	4552                	lw	a0,20(sp)
100001f6:	45c2                	lw	a1,16(sp)
100001f8:	4632                	lw	a2,12(sp)
100001fa:	46a2                	lw	a3,8(sp)
100001fc:	4712                	lw	a4,4(sp)
100001fe:	4782                	lw	a5,0(sp)
10000200:	02c10113          	addi	sp,sp,44
10000204:	30200073          	mret

10000208 <TIMER2_Handler>:

ATTRIBUTE_ISR void TIMER2_Handler(void)
{
10000208:	fd810113          	addi	sp,sp,-40
1000020c:	ca2a                	sw	a0,20(sp)
	
	timer_disable(TIMER2);
1000020e:	4509                	li	a0,2
{
10000210:	d206                	sw	ra,36(sp)
10000212:	d016                	sw	t0,32(sp)
10000214:	ce1a                	sw	t1,28(sp)
10000216:	cc1e                	sw	t2,24(sp)
10000218:	c82e                	sw	a1,16(sp)
1000021a:	c632                	sw	a2,12(sp)
1000021c:	c436                	sw	a3,8(sp)
1000021e:	c23a                	sw	a4,4(sp)
10000220:	c03e                	sw	a5,0(sp)
	timer_disable(TIMER2);
10000222:	55c020ef          	jal	1000277e <timer_disable>
	timerx_int_clear(TIMER2);
10000226:	4509                	li	a0,2
10000228:	67a020ef          	jal	100028a2 <timerx_int_clear>
}
1000022c:	5092                	lw	ra,36(sp)
1000022e:	5282                	lw	t0,32(sp)
10000230:	4372                	lw	t1,28(sp)
10000232:	43e2                	lw	t2,24(sp)
10000234:	4552                	lw	a0,20(sp)
10000236:	45c2                	lw	a1,16(sp)
10000238:	4632                	lw	a2,12(sp)
1000023a:	46a2                	lw	a3,8(sp)
1000023c:	4712                	lw	a4,4(sp)
1000023e:	4782                	lw	a5,0(sp)
10000240:	02810113          	addi	sp,sp,40
10000244:	30200073          	mret

10000248 <TIMER3_Handler>:

ATTRIBUTE_ISR void TIMER3_Handler(void)
10000248:	30200073          	mret

1000024c <TIMER4_Handler>:
{

}

ATTRIBUTE_ISR void TIMER4_Handler(void)
1000024c:	30200073          	mret

10000250 <TIMER5_Handler>:
{

}

ATTRIBUTE_ISR void TIMER5_Handler(void)
10000250:	30200073          	mret

10000254 <TIMER6_Handler>:
{

}

ATTRIBUTE_ISR void TIMER6_Handler(void)
10000254:	30200073          	mret

10000258 <TIMER7_Handler>:
{

}

ATTRIBUTE_ISR void TIMER7_Handler(void)
10000258:	30200073          	mret

1000025c <queue_pop_oldest>:
}

static inline void queue_pop_oldest(void)
{
    // 弹出最旧一条（队头）
    data_history[q_head].valid = 0;
1000025c:	20002637          	lui	a2,0x20002
10000260:	b9664783          	lbu	a5,-1130(a2) # 20001b96 <q_head>
10000264:	46b1                	li	a3,12
10000266:	20002737          	lui	a4,0x20002
1000026a:	02d786b3          	mul	a3,a5,a3
1000026e:	b9870713          	addi	a4,a4,-1128 # 20001b98 <data_history>
    q_head = (q_head + 1) % MAX_HISTORY_NUM;
10000272:	0785                	addi	a5,a5,1
    data_history[q_head].valid = 0;
10000274:	9736                	add	a4,a4,a3
10000276:	00070423          	sb	zero,8(a4)
    q_head = (q_head + 1) % MAX_HISTORY_NUM;
1000027a:	4751                	li	a4,20
1000027c:	02e7e7b3          	rem	a5,a5,a4
    q_cnt--;
10000280:	20002737          	lui	a4,0x20002
    q_head = (q_head + 1) % MAX_HISTORY_NUM;
10000284:	b8f60b23          	sb	a5,-1130(a2)
    q_cnt--;
10000288:	b9474783          	lbu	a5,-1132(a4) # 20001b94 <q_cnt>
1000028c:	17fd                	addi	a5,a5,-1
1000028e:	b8f70a23          	sb	a5,-1132(a4)
}
10000292:	8082                	ret

10000294 <app_rf_2g4_init>:
{
10000294:	1161                	addi	sp,sp,-8
10000296:	c206                	sw	ra,4(sp)
10000298:	c022                	sw	s0,0(sp)
        memcpy(&adv_tx_data_buf[4], MAC_ADDR, 6);
1000029a:	1003f737          	lui	a4,0x1003f
1000029e:	4314                	lw	a3,0(a4)
100002a0:	200007b7          	lui	a5,0x20000
100002a4:	13878793          	addi	a5,a5,312 # 20000138 <adv_tx_data_buf+0x4>
100002a8:	c394                	sw	a3,0(a5)
100002aa:	00475603          	lhu	a2,4(a4) # 1003f004 <__etext+0x3a288>
	rf_private_2g4_init(&rf_cfg);          // 初始化私有2.4G协议
100002ae:	20000437          	lui	s0,0x20000
100002b2:	0c040513          	addi	a0,s0,192 # 200000c0 <rf_cfg>
        memcpy(&adv_tx_data_buf[4], MAC_ADDR, 6);
100002b6:	00c79223          	sh	a2,4(a5)
		memcpy(&adv_tx_bugger_buf[4], MAC_ADDR, 6);
100002ba:	200007b7          	lui	a5,0x20000
100002be:	11078793          	addi	a5,a5,272 # 20000110 <adv_tx_bugger_buf+0x4>
100002c2:	c394                	sw	a3,0(a5)
100002c4:	00475703          	lhu	a4,4(a4)
100002c8:	00e79223          	sh	a4,4(a5)
	rf_private_2g4_init(&rf_cfg);          // 初始化私有2.4G协议
100002cc:	4e8040ef          	jal	100047b4 <rf_private_2g4_init>
	rf_2g4_set_tx_power(10);                   // 设置发射功率为10db
100002d0:	4529                	li	a0,10
100002d2:	494040ef          	jal	10004766 <rf_2g4_set_tx_power>
	rf_private_2g4_rx_data(rf_2g4_rx_data_buf,39,rf_cfg.channel);  // 配置接收数据
100002d6:	0c045603          	lhu	a2,192(s0)
}
100002da:	4402                	lw	s0,0(sp)
100002dc:	4092                	lw	ra,4(sp)
	rf_private_2g4_rx_data(rf_2g4_rx_data_buf,39,rf_cfg.channel);  // 配置接收数据
100002de:	20002537          	lui	a0,0x20002
100002e2:	02700593          	li	a1,39
100002e6:	0f050513          	addi	a0,a0,240 # 200020f0 <rf_2g4_rx_data_buf>
}
100002ea:	0121                	addi	sp,sp,8
	rf_private_2g4_rx_data(rf_2g4_rx_data_buf,39,rf_cfg.channel);  // 配置接收数据
100002ec:	3840406f          	j	10004670 <rf_private_2g4_rx_data>

100002f0 <rf_2g4_send_data>:
	rf_private_2g4_tx_data(adv_tx_data_buf,39, rf_cfg.channel);  // 发送数据
100002f0:	200007b7          	lui	a5,0x20000
100002f4:	0c07d603          	lhu	a2,192(a5) # 200000c0 <rf_cfg>
100002f8:	20000537          	lui	a0,0x20000
100002fc:	02700593          	li	a1,39
10000300:	13450513          	addi	a0,a0,308 # 20000134 <adv_tx_data_buf>
10000304:	2860406f          	j	1000458a <rf_private_2g4_tx_data>

10000308 <add_data_id>:
{
10000308:	1121                	addi	sp,sp,-24
1000030a:	c626                	sw	s1,12(sp)
    return q_cnt >= MAX_HISTORY_NUM;
1000030c:	200024b7          	lui	s1,0x20002
10000310:	200026b7          	lui	a3,0x20002
    if(queue_is_full())
10000314:	b944c703          	lbu	a4,-1132(s1) # 20001b94 <q_cnt>
10000318:	a9468693          	addi	a3,a3,-1388 # 20001a94 <id_map>
{
1000031c:	c822                	sw	s0,16(sp)
1000031e:	ca06                	sw	ra,20(sp)
10000320:	20002437          	lui	s0,0x20002
10000324:	c02a                	sw	a0,0(sp)
    if(queue_is_full())
10000326:	47cd                	li	a5,19
10000328:	c236                	sw	a3,4(sp)
1000032a:	b9840413          	addi	s0,s0,-1128 # 20001b98 <data_history>
1000032e:	02e7f063          	bgeu	a5,a4,1000034e <add_data_id+0x46>
        uint8_t old_id = data_history[q_head].data_id;
10000332:	200027b7          	lui	a5,0x20002
10000336:	b967c783          	lbu	a5,-1130(a5) # 20001b96 <q_head>
1000033a:	4731                	li	a4,12
1000033c:	02e787b3          	mul	a5,a5,a4
10000340:	97a2                	add	a5,a5,s0
        id_map[old_id] = 0;
10000342:	0007c783          	lbu	a5,0(a5)
10000346:	97b6                	add	a5,a5,a3
10000348:	00078023          	sb	zero,0(a5)
        queue_pop_oldest();
1000034c:	3f01                	jal	1000025c <queue_pop_oldest>
        .timestamp = hal_clock_get_system_tick(),
1000034e:	4d1020ef          	jal	1000301e <hal_clock_get_system_tick>

static inline void queue_push(history_item_t item)
{
    // 满则先淘汰最旧
    if(queue_is_full())
10000352:	b944c703          	lbu	a4,-1132(s1)
10000356:	47cd                	li	a5,19
10000358:	00e7f563          	bgeu	a5,a4,10000362 <add_data_id+0x5a>
1000035c:	c42a                	sw	a0,8(sp)
    {
        queue_pop_oldest();
1000035e:	3dfd                	jal	1000025c <queue_pop_oldest>
10000360:	4522                	lw	a0,8(sp)
    }
    data_history[q_tail] = item;
10000362:	200026b7          	lui	a3,0x20002
10000366:	b956c783          	lbu	a5,-1131(a3) # 20001b95 <q_tail>
1000036a:	4731                	li	a4,12
    data_history[q_tail].valid = 1;
    q_tail = (q_tail + 1) % MAX_HISTORY_NUM;
1000036c:	4651                	li	a2,20
    data_history[q_tail] = item;
1000036e:	02e78733          	mul	a4,a5,a4
10000372:	943a                	add	s0,s0,a4
10000374:	4702                	lw	a4,0(sp)
10000376:	c048                	sw	a0,4(s0)
10000378:	00e40023          	sb	a4,0(s0)
1000037c:	4705                	li	a4,1
    q_tail = (q_tail + 1) % MAX_HISTORY_NUM;
1000037e:	97ba                	add	a5,a5,a4
10000380:	02c7e7b3          	rem	a5,a5,a2
    data_history[q_tail] = item;
10000384:	00e40423          	sb	a4,8(s0)
    q_tail = (q_tail + 1) % MAX_HISTORY_NUM;
10000388:	b8f68aa3          	sb	a5,-1131(a3)
    q_cnt++;
1000038c:	b944c783          	lbu	a5,-1132(s1)
    id_map[id] = 1; // 标记该ID已存在
10000390:	4682                	lw	a3,0(sp)
    q_cnt++;
10000392:	97ba                	add	a5,a5,a4
10000394:	b8f48a23          	sb	a5,-1132(s1)
    id_map[id] = 1; // 标记该ID已存在
10000398:	4792                	lw	a5,4(sp)
1000039a:	97b6                	add	a5,a5,a3
1000039c:	00e78023          	sb	a4,0(a5)
}
100003a0:	40d2                	lw	ra,20(sp)
100003a2:	4442                	lw	s0,16(sp)
100003a4:	44b2                	lw	s1,12(sp)
100003a6:	0161                	addi	sp,sp,24
100003a8:	8082                	ret

100003aa <rf_2g4_reward_data>:
{
100003aa:	1151                	addi	sp,sp,-12
100003ac:	c026                	sw	s1,0(sp)
	if ((adv_rx_data_buf[15] != 0xff))// 同一组发送事件
100003ae:	200024b7          	lui	s1,0x20002
{
100003b2:	c406                	sw	ra,8(sp)
100003b4:	c222                	sw	s0,4(sp)
	if ((adv_rx_data_buf[15] != 0xff))// 同一组发送事件
100003b6:	a6c48493          	addi	s1,s1,-1428 # 20001a6c <adv_rx_data_buf>
100003ba:	00f4c703          	lbu	a4,15(s1)
100003be:	0ff00793          	li	a5,255
100003c2:	00f71863          	bne	a4,a5,100003d2 <rf_2g4_reward_data+0x28>
	return 0;
100003c6:	4501                	li	a0,0
}
100003c8:	40a2                	lw	ra,8(sp)
100003ca:	4412                	lw	s0,4(sp)
100003cc:	4482                	lw	s1,0(sp)
100003ce:	0131                	addi	sp,sp,12
100003d0:	8082                	ret
		if (!is_data_id_exist(adv_rx_data_buf[16]))		//查询id是否存在，是否需要转发
100003d2:	0104c503          	lbu	a0,16(s1)
    return id_map[id];
100003d6:	200027b7          	lui	a5,0x20002
100003da:	a9478793          	addi	a5,a5,-1388 # 20001a94 <id_map>
100003de:	97aa                	add	a5,a5,a0
		if (!is_data_id_exist(adv_rx_data_buf[16]))		//查询id是否存在，是否需要转发
100003e0:	0007c783          	lbu	a5,0(a5)
100003e4:	f3ed                	bnez	a5,100003c6 <rf_2g4_reward_data+0x1c>
			add_data_id(adv_rx_data_buf[16]);
100003e6:	370d                	jal	10000308 <add_data_id>
			adv_tx_data_buf[15] = adv_rx_data_buf[15];
100003e8:	00f4c703          	lbu	a4,15(s1)
100003ec:	20000437          	lui	s0,0x20000
100003f0:	13440413          	addi	s0,s0,308 # 20000134 <adv_tx_data_buf>
100003f4:	00e407a3          	sb	a4,15(s0)
			adv_tx_data_buf[16] = adv_rx_data_buf[16];
100003f8:	4898                	lw	a4,16(s1)
			adv_tx_data_buf[22] = adv_rx_data_buf[22];
100003fa:	0164c783          	lbu	a5,22(s1)
			adv_tx_data_buf[16] = adv_rx_data_buf[16];
100003fe:	c818                	sw	a4,16(s0)
			adv_tx_data_buf[20] = adv_rx_data_buf[20];
10000400:	0144d703          	lhu	a4,20(s1)
			adv_tx_data_buf[22] = adv_rx_data_buf[22];
10000404:	00f40b23          	sb	a5,22(s0)
			adv_tx_data_buf[20] = adv_rx_data_buf[20];
10000408:	00e41a23          	sh	a4,20(s0)
			rf_2g4_send_data();
1000040c:	35d5                	jal	100002f0 <rf_2g4_send_data>
			if (adv_tx_data_buf[15] == param_get_group())
1000040e:	00f44483          	lbu	s1,15(s0)
10000412:	0f5000ef          	jal	10000d06 <param_get_group>
10000416:	faa498e3          	bne	s1,a0,100003c6 <rf_2g4_reward_data+0x1c>
				return adv_tx_data_buf[17];
1000041a:	01144503          	lbu	a0,17(s0)
1000041e:	b76d                	j	100003c8 <rf_2g4_reward_data+0x1e>

10000420 <create_unique_id>:
    return id_map[id];
10000420:	200027b7          	lui	a5,0x20002
{
10000424:	4505                	li	a0,1
    return id_map[id];
10000426:	a9478793          	addi	a5,a5,-1388 # 20001a94 <id_map>
    for (uint8_t id = 1; id < 255; id++) {
1000042a:	0ff00713          	li	a4,255
    return id_map[id];
1000042e:	00f506b3          	add	a3,a0,a5
        if (!is_data_id_exist(id)) { 
10000432:	0006c683          	lbu	a3,0(a3)
10000436:	c691                	beqz	a3,10000442 <create_unique_id+0x22>
    for (uint8_t id = 1; id < 255; id++) {
10000438:	0505                	addi	a0,a0,1
1000043a:	fee51ae3          	bne	a0,a4,1000042e <create_unique_id+0xe>
    return 0;
1000043e:	4501                	li	a0,0
10000440:	8082                	ret
10000442:	0ff57513          	zext.b	a0,a0
}
10000446:	8082                	ret

10000448 <rf_2g4_creatAndSend_data>:
{
10000448:	1161                	addi	sp,sp,-8
1000044a:	c206                	sw	ra,4(sp)
1000044c:	c022                	sw	s0,0(sp)
		uint8_t id = create_unique_id();
1000044e:	3fc9                	jal	10000420 <create_unique_id>
10000450:	842a                	mv	s0,a0
		add_data_id(id);
10000452:	3d5d                	jal	10000308 <add_data_id>
		adv_tx_data_buf[15] = param_get_group();
10000454:	0b3000ef          	jal	10000d06 <param_get_group>
10000458:	200007b7          	lui	a5,0x20000
1000045c:	13478793          	addi	a5,a5,308 # 20000134 <adv_tx_data_buf>
		adv_tx_data_buf[17] = EVENT_RADAR;
10000460:	4709                	li	a4,2
		adv_tx_data_buf[15] = param_get_group();
10000462:	00a787a3          	sb	a0,15(a5)
		adv_tx_data_buf[17] = EVENT_RADAR;
10000466:	00e788a3          	sb	a4,17(a5)
		adv_tx_data_buf[16] = id;
1000046a:	00878823          	sb	s0,16(a5)
}
1000046e:	4402                	lw	s0,0(sp)
		rf_private_2g4_tx_data(adv_tx_data_buf,39, rf_cfg.channel);  // 发送数据
10000470:	20000737          	lui	a4,0x20000
}
10000474:	4092                	lw	ra,4(sp)
		rf_private_2g4_tx_data(adv_tx_data_buf,39, rf_cfg.channel);  // 发送数据
10000476:	0c075603          	lhu	a2,192(a4) # 200000c0 <rf_cfg>
1000047a:	02700593          	li	a1,39
1000047e:	853e                	mv	a0,a5
}
10000480:	0121                	addi	sp,sp,8
		rf_private_2g4_tx_data(adv_tx_data_buf,39, rf_cfg.channel);  // 发送数据
10000482:	1080406f          	j	1000458a <rf_private_2g4_tx_data>

10000486 <rf_2g4_send_ir>:
{
10000486:	1141                	addi	sp,sp,-16
10000488:	c606                	sw	ra,12(sp)
1000048a:	c422                	sw	s0,8(sp)
1000048c:	c226                	sw	s1,4(sp)
1000048e:	842a                	mv	s0,a0
10000490:	84ae                	mv	s1,a1
	uint8_t id = create_unique_id();
10000492:	3779                	jal	10000420 <create_unique_id>
10000494:	c02a                	sw	a0,0(sp)
	add_data_id(id);
10000496:	3d8d                	jal	10000308 <add_data_id>
	adv_tx_data_buf[15] = param_get_group();
10000498:	06f000ef          	jal	10000d06 <param_get_group>
	adv_tx_data_buf[16] = id;
1000049c:	4702                	lw	a4,0(sp)
	adv_tx_data_buf[15] = param_get_group();
1000049e:	200007b7          	lui	a5,0x20000
100004a2:	13478793          	addi	a5,a5,308 # 20000134 <adv_tx_data_buf>
	adv_tx_data_buf[16] = id;
100004a6:	00e78823          	sb	a4,16(a5)
	adv_tx_data_buf[17] = EVENT_IR;
100004aa:	4705                	li	a4,1
100004ac:	00e788a3          	sb	a4,17(a5)
	adv_tx_data_buf[18] = (ir_code >> 24) & 0xFF;
100004b0:	01845713          	srli	a4,s0,0x18
100004b4:	00e78923          	sb	a4,18(a5)
	adv_tx_data_buf[19] = (ir_code >> 16) & 0xFF;
100004b8:	01045713          	srli	a4,s0,0x10
100004bc:	00e789a3          	sb	a4,19(a5)
	adv_tx_data_buf[20] = (ir_code >> 8) & 0xFF;
100004c0:	01041713          	slli	a4,s0,0x10
100004c4:	8341                	srli	a4,a4,0x10
100004c6:	0422                	slli	s0,s0,0x8
100004c8:	8321                	srli	a4,a4,0x8
100004ca:	8f41                	or	a4,a4,s0
	adv_tx_data_buf[15] = param_get_group();
100004cc:	00a787a3          	sb	a0,15(a5)
	adv_tx_data_buf[20] = (ir_code >> 8) & 0xFF;
100004d0:	00e79a23          	sh	a4,20(a5)
	adv_tx_data_buf[22] = press_status;
100004d4:	00978b23          	sb	s1,22(a5)
}
100004d8:	4422                	lw	s0,8(sp)
	rf_private_2g4_tx_data(adv_tx_data_buf,39, rf_cfg.channel);  // 发送数据
100004da:	20000737          	lui	a4,0x20000
}
100004de:	40b2                	lw	ra,12(sp)
100004e0:	4492                	lw	s1,4(sp)
	rf_private_2g4_tx_data(adv_tx_data_buf,39, rf_cfg.channel);  // 发送数据
100004e2:	0c075603          	lhu	a2,192(a4) # 200000c0 <rf_cfg>
100004e6:	02700593          	li	a1,39
100004ea:	853e                	mv	a0,a5
}
100004ec:	0141                	addi	sp,sp,16
	rf_private_2g4_tx_data(adv_tx_data_buf,39, rf_cfg.channel);  // 发送数据
100004ee:	09c0406f          	j	1000458a <rf_private_2g4_tx_data>

100004f2 <event_init>:
 * @return 无
 * @note 初始化读写标识为0
 */
void event_init(void)
{
	write_idx = 0;
100004f2:	200027b7          	lui	a5,0x20002
	read_idx = 0;
	log_printf("event_init\n");
100004f6:	10005537          	lui	a0,0x10005
	write_idx = 0;
100004fa:	c80784a3          	sb	zero,-887(a5) # 20001c89 <write_idx>
	log_printf("event_init\n");
100004fe:	8e450513          	addi	a0,a0,-1820 # 100048e4 <memset+0x44>
	read_idx = 0;
10000502:	200027b7          	lui	a5,0x20002
10000506:	c8078423          	sb	zero,-888(a5) # 20001c88 <read_idx>
	log_printf("event_init\n");
1000050a:	2fb0206f          	j	10003004 <log_printf>

1000050e <event_send>:
 * @return 无
 * @note 将事件写入队列
 */
void event_send(uint8_t type, uint32_t data)
{
	event_queue[write_idx].type = type;
1000050e:	200026b7          	lui	a3,0x20002
10000512:	c896c783          	lbu	a5,-887(a3) # 20001c89 <write_idx>
10000516:	20002737          	lui	a4,0x20002
1000051a:	c8c70713          	addi	a4,a4,-884 # 20001c8c <event_queue>
1000051e:	00379613          	slli	a2,a5,0x3
10000522:	9732                	add	a4,a4,a2
10000524:	00a70023          	sb	a0,0(a4)
	event_queue[write_idx].data = data;
10000528:	c34c                	sw	a1,4(a4)
	write_idx = (write_idx + 1) % EVENT_QUEUE_MAX;
1000052a:	0785                	addi	a5,a5,1
1000052c:	4751                	li	a4,20
1000052e:	02e7e7b3          	rem	a5,a5,a4
10000532:	c8f684a3          	sb	a5,-887(a3)
}
10000536:	8082                	ret

10000538 <event_available>:
 * @return 程序执行状态，1为有事件待处理
 * @note 无
 */
uint8_t event_available(void)
{
	return (write_idx != read_idx);
10000538:	200027b7          	lui	a5,0x20002
1000053c:	c897c503          	lbu	a0,-887(a5) # 20001c89 <write_idx>
10000540:	200027b7          	lui	a5,0x20002
10000544:	c887c783          	lbu	a5,-888(a5) # 20001c88 <read_idx>
10000548:	8d1d                	sub	a0,a0,a5
}
1000054a:	00a03533          	snez	a0,a0
1000054e:	8082                	ret

10000550 <event_get>:
{
10000550:	1161                	addi	sp,sp,-8
10000552:	c022                	sw	s0,0(sp)
10000554:	c206                	sw	ra,4(sp)
10000556:	842a                	mv	s0,a0
	if (event_available())
10000558:	37c5                	jal	10000538 <event_available>
1000055a:	c515                	beqz	a0,10000586 <event_get+0x36>
		*msg = event_queue[read_idx];
1000055c:	200026b7          	lui	a3,0x20002
10000560:	c886c783          	lbu	a5,-888(a3) # 20001c88 <read_idx>
10000564:	20002737          	lui	a4,0x20002
10000568:	c8c70713          	addi	a4,a4,-884 # 20001c8c <event_queue>
1000056c:	00379613          	slli	a2,a5,0x3
10000570:	9732                	add	a4,a4,a2
10000572:	4310                	lw	a2,0(a4)
		read_idx = (read_idx + 1) % EVENT_QUEUE_MAX;
10000574:	0785                	addi	a5,a5,1
		*msg = event_queue[read_idx];
10000576:	c010                	sw	a2,0(s0)
10000578:	4358                	lw	a4,4(a4)
1000057a:	c058                	sw	a4,4(s0)
		read_idx = (read_idx + 1) % EVENT_QUEUE_MAX;
1000057c:	4751                	li	a4,20
1000057e:	02e7e7b3          	rem	a5,a5,a4
10000582:	c8f68423          	sb	a5,-888(a3)
}
10000586:	4092                	lw	ra,4(sp)
10000588:	4402                	lw	s0,0(sp)
1000058a:	0121                	addi	sp,sp,8
1000058c:	8082                	ret

1000058e <ir_process>:
}

void ir_process(void)
{
	//ir_app_run();
	ir_key_scan();
1000058e:	5110006f          	j	1000129e <ir_key_scan>

10000592 <radar_light_on>:
 * @param 无
 * @return 无
 * @note 雷达触发亮灯时的相关逻辑处理
 */
void radar_light_on(void)
{
10000592:	1171                	addi	sp,sp,-4
	dev_set_radar_data_update(1);
10000594:	4505                	li	a0,1
{
10000596:	c006                	sw	ra,0(sp)
	dev_set_radar_data_update(1);
10000598:	144010ef          	jal	100016dc <dev_set_radar_data_update>
	dev_set_light_on_trg();			//	亮灯设置触发状态
1000059c:	5d5000ef          	jal	10001370 <dev_set_light_on_trg>
	//dev_set_radar_data_update(0);
	//log_printf("LIGHT_STATUS_ON_TRG\n");
	trg_on_tick_time = hal_clock_get_system_tick();	//记录触发时间
100005a0:	27f020ef          	jal	1000301e <hal_clock_get_system_tick>
}
100005a4:	4082                	lw	ra,0(sp)
	trg_on_tick_time = hal_clock_get_system_tick();	//记录触发时间
100005a6:	200027b7          	lui	a5,0x20002
100005aa:	d2a7ac23          	sw	a0,-712(a5) # 20001d38 <trg_on_tick_time>
}
100005ae:	0111                	addi	sp,sp,4
100005b0:	8082                	ret

100005b2 <radar_event_condition>:
uint8_t radar_event_condition(void)
{
	//is_already 初始化		param_get_mode() == PARAM_SENSOR_MODE  感应模式下才需要进入触发模式
	//light_off_lock == 0) && (light_dim_lock == 0 闭锁
	//(dev_get_ls_status() == LIGHT_SENSOR_DARK) || (dev_get_light_status() != LIGHT_STATUS_ON_DIM && dev_get_light_status() != LIGHT_STATUS_FILCK)  光敏判断以及在LIGHT_STATUS_ON_FULL状态不需要判断光敏同时在LIGHT_STATUS_FILCK状态也不能进入
	return (is_already && (param_get_mode() == PARAM_SENSOR_MODE) && (light_off_lock == 0) && (light_dim_lock == 0) && (((dev_get_ls_status() == LIGHT_SENSOR_DARK) || (dev_get_light_status() == LIGHT_STATUS_ON_FULL)) && (dev_get_light_status() != LIGHT_STATUS_FILCK)));
100005b2:	200027b7          	lui	a5,0x20002
100005b6:	d3e7c783          	lbu	a5,-706(a5) # 20001d3e <is_already>
100005ba:	e399                	bnez	a5,100005c0 <radar_event_condition+0xe>
100005bc:	4501                	li	a0,0
}
100005be:	8082                	ret
{
100005c0:	1161                	addi	sp,sp,-8
100005c2:	c022                	sw	s0,0(sp)
100005c4:	c206                	sw	ra,4(sp)
	return (is_already && (param_get_mode() == PARAM_SENSOR_MODE) && (light_off_lock == 0) && (light_dim_lock == 0) && (((dev_get_ls_status() == LIGHT_SENSOR_DARK) || (dev_get_light_status() == LIGHT_STATUS_ON_FULL)) && (dev_get_light_status() != LIGHT_STATUS_FILCK)));
100005c6:	2731                	jal	10000cd2 <param_get_mode>
100005c8:	4785                	li	a5,1
100005ca:	842a                	mv	s0,a0
100005cc:	02f51963          	bne	a0,a5,100005fe <radar_event_condition+0x4c>
100005d0:	200027b7          	lui	a5,0x20002
100005d4:	20002737          	lui	a4,0x20002
100005d8:	d347c783          	lbu	a5,-716(a5) # 20001d34 <light_off_lock>
100005dc:	d3574703          	lbu	a4,-715(a4) # 20001d35 <light_dim_lock>
100005e0:	8fd9                	or	a5,a5,a4
100005e2:	ef91                	bnez	a5,100005fe <radar_event_condition+0x4c>
100005e4:	74b000ef          	jal	1000152e <dev_get_ls_status>
100005e8:	e519                	bnez	a0,100005f6 <radar_event_condition+0x44>
100005ea:	627000ef          	jal	10001410 <dev_get_light_status>
100005ee:	1571                	addi	a0,a0,-4
100005f0:	00a03533          	snez	a0,a0
100005f4:	a031                	j	10000600 <radar_event_condition+0x4e>
100005f6:	61b000ef          	jal	10001410 <dev_get_light_status>
100005fa:	fe8508e3          	beq	a0,s0,100005ea <radar_event_condition+0x38>
100005fe:	4501                	li	a0,0
}
10000600:	4092                	lw	ra,4(sp)
10000602:	4402                	lw	s0,0(sp)
10000604:	0121                	addi	sp,sp,8
10000606:	8082                	ret

10000608 <eliminate_dithering_run>:

void eliminate_dithering_run(void)
{
	static uint32_t run_tick = 0;
	if ((send_flag_2g4 == 1) && hal_clock_time_exceed(tick_send_2g4, random_count * 1000))
10000608:	20002737          	lui	a4,0x20002
1000060c:	d3d74683          	lbu	a3,-707(a4) # 20001d3d <send_flag_2g4>
10000610:	4785                	li	a5,1
10000612:	06f69963          	bne	a3,a5,10000684 <eliminate_dithering_run+0x7c>
{
10000616:	1151                	addi	sp,sp,-12
10000618:	c222                	sw	s0,4(sp)
	if ((send_flag_2g4 == 1) && hal_clock_time_exceed(tick_send_2g4, random_count * 1000))
1000061a:	20002437          	lui	s0,0x20002
1000061e:	d2c44603          	lbu	a2,-724(s0) # 20001d2c <random_count>
10000622:	3e800793          	li	a5,1000
{
10000626:	c026                	sw	s1,0(sp)
	if ((send_flag_2g4 == 1) && hal_clock_time_exceed(tick_send_2g4, random_count * 1000))
10000628:	02f60633          	mul	a2,a2,a5
1000062c:	200024b7          	lui	s1,0x20002
10000630:	d304a503          	lw	a0,-720(s1) # 20001d30 <tick_send_2g4>
10000634:	4581                	li	a1,0
{
10000636:	c406                	sw	ra,8(sp)
	if ((send_flag_2g4 == 1) && hal_clock_time_exceed(tick_send_2g4, random_count * 1000))
10000638:	1f1020ef          	jal	10003028 <hal_clock_time_exceed>
1000063c:	c115                	beqz	a0,10000660 <eliminate_dithering_run+0x58>
	{
		if (send_times_2g4++ > 15)
1000063e:	200027b7          	lui	a5,0x20002
10000642:	d3c7c683          	lbu	a3,-708(a5) # 20001d3c <send_times_2g4>
10000646:	00168613          	addi	a2,a3,1
1000064a:	d2c78e23          	sb	a2,-708(a5)
1000064e:	463d                	li	a2,15
10000650:	00d67d63          	bgeu	a2,a3,1000066a <eliminate_dithering_run+0x62>
		{
			send_flag_2g4 = 0;
10000654:	20002737          	lui	a4,0x20002
10000658:	d2070ea3          	sb	zero,-707(a4) # 20001d3d <send_flag_2g4>
			send_times_2g4 = 0;
1000065c:	d2078e23          	sb	zero,-708(a5)
//		run_tick = hal_clock_get_system_tick();
//		rf_2g4_send_bugger();
//	}
	

}
10000660:	40a2                	lw	ra,8(sp)
10000662:	4412                	lw	s0,4(sp)
10000664:	4482                	lw	s1,0(sp)
10000666:	0131                	addi	sp,sp,12
10000668:	8082                	ret
			rf_2g4_send_data();
1000066a:	3159                	jal	100002f0 <rf_2g4_send_data>
			tick_send_2g4 = hal_clock_get_system_tick();
1000066c:	1b3020ef          	jal	1000301e <hal_clock_get_system_tick>
			random_count = 10 + (tick_send_2g4 % 40);
10000670:	02800793          	li	a5,40
			tick_send_2g4 = hal_clock_get_system_tick();
10000674:	d2a4a823          	sw	a0,-720(s1)
			random_count = 10 + (tick_send_2g4 % 40);
10000678:	02f57533          	remu	a0,a0,a5
1000067c:	0529                	addi	a0,a0,10
1000067e:	d2a40623          	sb	a0,-724(s0)
}
10000682:	bff9                	j	10000660 <eliminate_dithering_run+0x58>
10000684:	8082                	ret

10000686 <ir_event_handle>:

uint8_t ir_event_handle(uint32_t ircode, uint8_t is_ir, uint8_t press_sta)
{
10000686:	1131                	addi	sp,sp,-20
10000688:	c622                	sw	s0,12(sp)
1000068a:	c426                	sw	s1,8(sp)
1000068c:	c806                	sw	ra,16(sp)
1000068e:	c02a                	sw	a0,0(sp)
10000690:	84ae                	mv	s1,a1
10000692:	8432                	mv	s0,a2
	uint8_t light_last_status = LIGHT_STATUS_ON_TRG;
	uint8_t press_statu = 0;
	if (is_ir)
10000694:	c581                	beqz	a1,1000069c <ir_event_handle+0x16>
	{
		press_statu = get_ir_key_statu();
10000696:	46d000ef          	jal	10001302 <get_ir_key_statu>
1000069a:	842a                	mv	s0,a0
	} else {
		press_statu = press_sta;
	}
	uint8_t is_flicker = 0;
	uint8_t is_ir_send = 1;
	if (param_get_mode() == PARAM_SENSOR_MODE)
1000069c:	2d1d                	jal	10000cd2 <param_get_mode>
	{
		is_flicker = 1;
	}
	//log_printf("press_statu:%d\n", press_statu);
	if ((uint8_t)ircode == 0x45)	//用户码
1000069e:	00014783          	lbu	a5,0(sp)
100006a2:	04500713          	li	a4,69
100006a6:	00e78963          	beq	a5,a4,100006b8 <ir_event_handle+0x32>
			trg_on_tick_time = hal_clock_get_system_tick();	//记录触发时间
		}
		
		return is_ir_send;	// 返回该键是否已转发，供调用方决定是否启动2.4G重发
	}
	return 0;
100006aa:	4781                	li	a5,0
}
100006ac:	40c2                	lw	ra,16(sp)
100006ae:	4432                	lw	s0,12(sp)
100006b0:	44a2                	lw	s1,8(sp)
100006b2:	853e                	mv	a0,a5
100006b4:	0151                	addi	sp,sp,20
100006b6:	8082                	ret
	if (param_get_mode() == PARAM_SENSOR_MODE)
100006b8:	157d                	addi	a0,a0,-1
100006ba:	00153793          	seqz	a5,a0
100006be:	c23e                	sw	a5,4(sp)
		switch (ircode >> 24) {
100006c0:	4782                	lw	a5,0(sp)
100006c2:	477d                	li	a4,31
100006c4:	83e1                	srli	a5,a5,0x18
100006c6:	f2078793          	addi	a5,a5,-224
100006ca:	0af76163          	bltu	a4,a5,1000076c <ir_event_handle+0xe6>
100006ce:	10005737          	lui	a4,0x10005
100006d2:	078a                	slli	a5,a5,0x2
100006d4:	a3c70713          	addi	a4,a4,-1476 # 10004a3c <memset+0x19c>
100006d8:	97ba                	add	a5,a5,a4
100006da:	439c                	lw	a5,0(a5)
100006dc:	8782                	jr	a5
				param_set_mode(PARAM_LAMP_MODE, 0);
100006de:	4581                	li	a1,0
100006e0:	4501                	li	a0,0
100006e2:	2b85                	jal	10000c52 <param_set_mode>
				param_set_on_duty(100, 1);
100006e4:	4585                	li	a1,1
100006e6:	06400513          	li	a0,100
					param_set_on_duty((param_get_on_duty() + 10 <= 100) ? param_get_on_duty() + 10 : 100, 1);
100006ea:	2be9                	jal	10000cc4 <param_set_on_duty>
				is_ir_send = 0;
100006ec:	4781                	li	a5,0
				light_last_status = LIGHT_STATUS_ON_FULL;
100006ee:	4605                	li	a2,1
100006f0:	a809                	j	10000702 <ir_event_handle+0x7c>
				param_set_mode(PARAM_OFF_MODE, 1);
100006f2:	4585                	li	a1,1
100006f4:	4509                	li	a0,2
100006f6:	2bb1                	jal	10000c52 <param_set_mode>
				param_set_on_duty(0, 1);
100006f8:	4585                	li	a1,1
100006fa:	4501                	li	a0,0
100006fc:	23e1                	jal	10000cc4 <param_set_on_duty>
				is_ir_send = 0;
100006fe:	4781                	li	a5,0
				light_last_status = LIGHT_STATUS_OFF;
10000700:	4601                	li	a2,0
			dev_light_ficker_start(100, 1, light_last_status);
10000702:	4585                	li	a1,1
10000704:	06400513          	li	a0,100
10000708:	c03e                	sw	a5,0(sp)
1000070a:	5a7000ef          	jal	100014b0 <dev_light_ficker_start>
			trg_on_tick_time = hal_clock_get_system_tick();	//记录触发时间
1000070e:	111020ef          	jal	1000301e <hal_clock_get_system_tick>
10000712:	20002737          	lui	a4,0x20002
10000716:	4782                	lw	a5,0(sp)
10000718:	d2a72c23          	sw	a0,-712(a4) # 20001d38 <trg_on_tick_time>
1000071c:	bf41                	j	100006ac <ir_event_handle+0x26>
				param_set_group(0xff, 1);
1000071e:	4585                	li	a1,1
10000720:	0ff00513          	li	a0,255
				param_set_group(2, 1);
10000724:	2b49                	jal	10000cb6 <param_set_group>
				is_ir_send = 0;
10000726:	4781                	li	a5,0
		if (is_flicker)
10000728:	4712                	lw	a4,4(sp)
1000072a:	d349                	beqz	a4,100006ac <ir_event_handle+0x26>
1000072c:	a831                	j	10000748 <ir_event_handle+0xc2>
				param_set_radar_sensitivity(PARAM_DETECTION_RANGE_SENSOR, 0);
1000072e:	6561                	lui	a0,0x18
10000730:	4581                	li	a1,0
10000732:	6a050513          	addi	a0,a0,1696 # 186a0 <__RAM_SIZE+0x146a0>
10000736:	2b25                	jal	10000c6e <param_set_radar_sensitivity>
				dev_set_radar_th_iir();
10000738:	612010ef          	jal	10001d4a <dev_set_radar_th_iir>
				param_set_mode(PARAM_SENSOR_MODE, 1);
1000073c:	4585                	li	a1,1
1000073e:	852e                	mv	a0,a1
10000740:	2b09                	jal	10000c52 <param_set_mode>
				is_flicker = 1;
10000742:	4785                	li	a5,1
		if (is_ir_send && is_ir)
10000744:	18049b63          	bnez	s1,100008da <ir_event_handle+0x254>
10000748:	4609                	li	a2,2
1000074a:	bf65                	j	10000702 <ir_event_handle+0x7c>
				param_set_group(1, 1);
1000074c:	4585                	li	a1,1
1000074e:	852e                	mv	a0,a1
10000750:	bfd1                	j	10000724 <ir_event_handle+0x9e>
				param_set_group(2, 1);
10000752:	4585                	li	a1,1
10000754:	4509                	li	a0,2
10000756:	b7f9                	j	10000724 <ir_event_handle+0x9e>
				param_set_group(3, 1);
10000758:	4585                	li	a1,1
1000075a:	450d                	li	a0,3
1000075c:	b7e1                	j	10000724 <ir_event_handle+0x9e>
				param_set_group(4, 1);
1000075e:	4585                	li	a1,1
10000760:	4511                	li	a0,4
10000762:	b7c9                	j	10000724 <ir_event_handle+0x9e>
				param_set_duty(100, 1);
10000764:	4585                	li	a1,1
10000766:	06400513          	li	a0,100
				param_set_duty(50, 1);
1000076a:	2305                	jal	10000c8a <param_set_duty>
		if (is_ir_send && is_ir)
1000076c:	4785                	li	a5,1
1000076e:	dccd                	beqz	s1,10000728 <ir_event_handle+0xa2>
			rf_2g4_send_ir(ircode, press_statu);
10000770:	4502                	lw	a0,0(sp)
10000772:	85a2                	mv	a1,s0
10000774:	3b09                	jal	10000486 <rf_2g4_send_ir>
10000776:	4785                	li	a5,1
10000778:	bf45                	j	10000728 <ir_event_handle+0xa2>
				param_set_duty(50, 1);
1000077a:	4585                	li	a1,1
1000077c:	03200513          	li	a0,50
10000780:	b7ed                	j	1000076a <ir_event_handle+0xe4>
				if (param_get_mode() == PARAM_LAMP_MODE || param_get_mode() == PARAM_OFF_MODE)
10000782:	2b81                	jal	10000cd2 <param_get_mode>
10000784:	ed09                	bnez	a0,1000079e <ir_event_handle+0x118>
					param_set_mode(PARAM_LAMP_MODE, 0);
10000786:	4581                	li	a1,0
10000788:	4501                	li	a0,0
1000078a:	21e1                	jal	10000c52 <param_set_mode>
					param_set_on_duty((param_get_on_duty() + 10 <= 100) ? param_get_on_duty() + 10 : 100, 1);
1000078c:	2351                	jal	10000d10 <param_get_on_duty>
1000078e:	05a00793          	li	a5,90
10000792:	00a7fb63          	bgeu	a5,a0,100007a8 <ir_event_handle+0x122>
10000796:	06400513          	li	a0,100
1000079a:	4585                	li	a1,1
1000079c:	b7b9                	j	100006ea <ir_event_handle+0x64>
				if (param_get_mode() == PARAM_LAMP_MODE || param_get_mode() == PARAM_OFF_MODE)
1000079e:	2b15                	jal	10000cd2 <param_get_mode>
100007a0:	4789                	li	a5,2
100007a2:	f0f514e3          	bne	a0,a5,100006aa <ir_event_handle+0x24>
100007a6:	b7c5                	j	10000786 <ir_event_handle+0x100>
					param_set_on_duty((param_get_on_duty() + 10 <= 100) ? param_get_on_duty() + 10 : 100, 1);
100007a8:	23a5                	jal	10000d10 <param_get_on_duty>
100007aa:	0529                	addi	a0,a0,10
100007ac:	0ff57513          	zext.b	a0,a0
100007b0:	b7ed                	j	1000079a <ir_event_handle+0x114>
				if (param_get_mode() == PARAM_LAMP_MODE)
100007b2:	2305                	jal	10000cd2 <param_get_mode>
100007b4:	ee051be3          	bnez	a0,100006aa <ir_event_handle+0x24>
					param_set_on_duty((param_get_on_duty() - 10 >= 10) ? param_get_on_duty() - 10 : 10, 1);
100007b8:	2ba1                	jal	10000d10 <param_get_on_duty>
100007ba:	872a                	mv	a4,a0
100007bc:	47cd                	li	a5,19
100007be:	4529                	li	a0,10
100007c0:	fce7fde3          	bgeu	a5,a4,1000079a <ir_event_handle+0x114>
100007c4:	23b1                	jal	10000d10 <param_get_on_duty>
100007c6:	1559                	addi	a0,a0,-10
100007c8:	b7d5                	j	100007ac <ir_event_handle+0x126>
				param_set_radar_sensitivity(PARAM_DETECTION_RANGE_LEVEL1, 1);
100007ca:	6551                	lui	a0,0x14
100007cc:	4585                	li	a1,1
100007ce:	88050513          	addi	a0,a0,-1920 # 13880 <__RAM_SIZE+0xf880>
				param_set_radar_sensitivity(PARAM_DETECTION_RANGE_LEVEL2, 1);
100007d2:	2971                	jal	10000c6e <param_set_radar_sensitivity>
				log_printf("th_iir:%d\n", param_get_radar_sensitivity());
100007d4:	2b09                	jal	10000ce6 <param_get_radar_sensitivity>
100007d6:	85aa                	mv	a1,a0
100007d8:	10005537          	lui	a0,0x10005
100007dc:	8f050513          	addi	a0,a0,-1808 # 100048f0 <memset+0x50>
100007e0:	025020ef          	jal	10003004 <log_printf>
				dev_set_radar_th_iir();
100007e4:	566010ef          	jal	10001d4a <dev_set_radar_th_iir>
		if (is_ir_send && is_ir)
100007e8:	b751                	j	1000076c <ir_event_handle+0xe6>
				param_set_radar_sensitivity(PARAM_DETECTION_RANGE_LEVEL2, 1);
100007ea:	653d                	lui	a0,0xf
100007ec:	4585                	li	a1,1
100007ee:	a6050513          	addi	a0,a0,-1440 # ea60 <__RAM_SIZE+0xaa60>
100007f2:	b7c5                	j	100007d2 <ir_event_handle+0x14c>
				param_set_radar_sensitivity(PARAM_DETECTION_RANGE_LEVEL3, 1);
100007f4:	6529                	lui	a0,0xa
100007f6:	4585                	li	a1,1
100007f8:	c4050513          	addi	a0,a0,-960 # 9c40 <__RAM_SIZE+0x5c40>
100007fc:	bfd9                	j	100007d2 <ir_event_handle+0x14c>
				if (press_statu == IR_KEY_SHORT)
100007fe:	4585                	li	a1,1
10000800:	00b41763          	bne	s0,a1,1000080e <ir_event_handle+0x188>
					param_set_radar_sensitivity(PARAM_DETECTION_RANGE_LEVEL4, 1);
10000804:	651d                	lui	a0,0x7
10000806:	85a2                	mv	a1,s0
10000808:	53050513          	addi	a0,a0,1328 # 7530 <__RAM_SIZE+0x3530>
1000080c:	b7d9                	j	100007d2 <ir_event_handle+0x14c>
				} else if (press_statu == IR_KEY_LONG)
1000080e:	4789                	li	a5,2
10000810:	fcf41ae3          	bne	s0,a5,100007e4 <ir_event_handle+0x15e>
					param_set_radar_sensitivity(PARAM_DETECTION_RANGE_LEVEL5, 1);
10000814:	6525                	lui	a0,0x9
10000816:	47050513          	addi	a0,a0,1136 # 9470 <__RAM_SIZE+0x5470>
1000081a:	2991                	jal	10000c6e <param_set_radar_sensitivity>
				dev_set_radar_th_iir();
1000081c:	b7e1                	j	100007e4 <ir_event_handle+0x15e>
				param_set_dim_duty(0, 1);
1000081e:	4585                	li	a1,1
10000820:	4501                	li	a0,0
				param_set_dim_duty(30, 1);
10000822:	29bd                	jal	10000ca0 <param_set_dim_duty>
		if (is_ir_send && is_ir)
10000824:	b7a1                	j	1000076c <ir_event_handle+0xe6>
				param_set_dim_duty(10, 1);
10000826:	4585                	li	a1,1
10000828:	4529                	li	a0,10
1000082a:	bfe5                	j	10000822 <ir_event_handle+0x19c>
				param_set_dim_duty(20, 1);
1000082c:	4585                	li	a1,1
1000082e:	4551                	li	a0,20
10000830:	bfcd                	j	10000822 <ir_event_handle+0x19c>
				param_set_dim_duty(30, 1);
10000832:	4585                	li	a1,1
10000834:	4579                	li	a0,30
10000836:	b7f5                	j	10000822 <ir_event_handle+0x19c>
				if (press_statu == IR_KEY_SHORT)
10000838:	4585                	li	a1,1
1000083a:	00b41863          	bne	s0,a1,1000084a <ir_event_handle+0x1c4>
					param_set_delay(PARAM_ON_TIMER_10S, 1);
1000083e:	6509                	lui	a0,0x2
10000840:	85a2                	mv	a1,s0
10000842:	71050513          	addi	a0,a0,1808 # 2710 <__STACK_SIZE+0x2410>
					param_set_delay(PARAM_ON_TIMER_5MIN, 1);
10000846:	291d                	jal	10000c7c <param_set_delay>
		if (is_ir_send && is_ir)
10000848:	b715                	j	1000076c <ir_event_handle+0xe6>
				} else if (press_statu == IR_KEY_LONG)
1000084a:	4789                	li	a5,2
					param_set_delay(PARAM_ON_TIMER_2S, 1);
1000084c:	7d000513          	li	a0,2000
				} else if (press_statu == IR_KEY_LONG)
10000850:	f0f41ee3          	bne	s0,a5,1000076c <ir_event_handle+0xe6>
10000854:	bfcd                	j	10000846 <ir_event_handle+0x1c0>
				if (press_statu == IR_KEY_SHORT)
10000856:	4585                	li	a1,1
10000858:	00b41763          	bne	s0,a1,10000866 <ir_event_handle+0x1e0>
					param_set_delay(PARAM_ON_TIMER_20S, 1);
1000085c:	6515                	lui	a0,0x5
1000085e:	85a2                	mv	a1,s0
10000860:	e2050513          	addi	a0,a0,-480 # 4e20 <__RAM_SIZE+0xe20>
10000864:	b7cd                	j	10000846 <ir_event_handle+0x1c0>
				} else if (press_statu == IR_KEY_LONG)
10000866:	4789                	li	a5,2
10000868:	f0f412e3          	bne	s0,a5,1000076c <ir_event_handle+0xe6>
					param_set_delay(PARAM_ON_TIMER_3MIN, 1);
1000086c:	0002c537          	lui	a0,0x2c
10000870:	f2050513          	addi	a0,a0,-224 # 2bf20 <__RAM_SIZE+0x27f20>
10000874:	bfc9                	j	10000846 <ir_event_handle+0x1c0>
				if (press_statu == IR_KEY_SHORT)
10000876:	4585                	li	a1,1
10000878:	00b41763          	bne	s0,a1,10000886 <ir_event_handle+0x200>
					param_set_delay(PARAM_ON_TIMER_30S, 1);
1000087c:	651d                	lui	a0,0x7
1000087e:	85a2                	mv	a1,s0
10000880:	53050513          	addi	a0,a0,1328 # 7530 <__RAM_SIZE+0x3530>
10000884:	b7c9                	j	10000846 <ir_event_handle+0x1c0>
				} else if (press_statu == IR_KEY_LONG)
10000886:	4789                	li	a5,2
10000888:	eef412e3          	bne	s0,a5,1000076c <ir_event_handle+0xe6>
					param_set_delay(PARAM_ON_TIMER_5MIN, 1);
1000088c:	00049537          	lui	a0,0x49
10000890:	3e050513          	addi	a0,a0,992 # 493e0 <__ROM_SIZE+0x93e0>
10000894:	bf4d                	j	10000846 <ir_event_handle+0x1c0>
				if (press_statu == IR_KEY_SHORT)
10000896:	4585                	li	a1,1
10000898:	00b41763          	bne	s0,a1,100008a6 <ir_event_handle+0x220>
					param_set_delay(PARAM_ON_TIMER_60S, 1);
1000089c:	653d                	lui	a0,0xf
1000089e:	85a2                	mv	a1,s0
100008a0:	a6050513          	addi	a0,a0,-1440 # ea60 <__RAM_SIZE+0xaa60>
100008a4:	b74d                	j	10000846 <ir_event_handle+0x1c0>
				} else if (press_statu == IR_KEY_LONG)
100008a6:	4789                	li	a5,2
100008a8:	ecf412e3          	bne	s0,a5,1000076c <ir_event_handle+0xe6>
					param_set_delay(PARAM_ON_TIMER_10MIN, 1);
100008ac:	00092537          	lui	a0,0x92
100008b0:	7c050513          	addi	a0,a0,1984 # 927c0 <__ROM_SIZE+0x527c0>
100008b4:	bf49                	j	10000846 <ir_event_handle+0x1c0>
				param_set_light_threshold(PARAM_LUX_LEVEL_1, 1);
100008b6:	6505                	lui	a0,0x1
100008b8:	4585                	li	a1,1
100008ba:	96050513          	addi	a0,a0,-1696 # 960 <__STACK_SIZE+0x660>
				param_set_light_threshold(PARAM_LUX_DAY, 1);
100008be:	264d                	jal	10000c60 <param_set_light_threshold>
		if (is_ir_send && is_ir)
100008c0:	b575                	j	1000076c <ir_event_handle+0xe6>
				param_set_light_threshold(PARAM_LUX_LEVEL_2, 1);
100008c2:	6505                	lui	a0,0x1
100008c4:	4585                	li	a1,1
100008c6:	8ac50513          	addi	a0,a0,-1876 # 8ac <__STACK_SIZE+0x5ac>
100008ca:	bfd5                	j	100008be <ir_event_handle+0x238>
				param_set_light_threshold(PARAM_LUX_NIGHT, 1);
100008cc:	4585                	li	a1,1
100008ce:	0bb00513          	li	a0,187
100008d2:	b7f5                	j	100008be <ir_event_handle+0x238>
				param_set_light_threshold(PARAM_LUX_DAY, 1);
100008d4:	4585                	li	a1,1
100008d6:	4501                	li	a0,0
100008d8:	b7dd                	j	100008be <ir_event_handle+0x238>
				is_flicker = 1;
100008da:	c23e                	sw	a5,4(sp)
100008dc:	bd51                	j	10000770 <ir_event_handle+0xea>

100008de <app_process_events>:
{
100008de:	1131                	addi	sp,sp,-20
100008e0:	c806                	sw	ra,16(sp)
100008e2:	c622                	sw	s0,12(sp)
100008e4:	c426                	sw	s1,8(sp)
	while (event_available())
100008e6:	3989                	jal	10000538 <event_available>
100008e8:	e511                	bnez	a0,100008f4 <app_process_events+0x16>
}
100008ea:	40c2                	lw	ra,16(sp)
100008ec:	4432                	lw	s0,12(sp)
100008ee:	44a2                	lw	s1,8(sp)
100008f0:	0151                	addi	sp,sp,20
100008f2:	8082                	ret
		event_get(&msg);
100008f4:	850a                	mv	a0,sp
100008f6:	39a9                	jal	10000550 <event_get>
		switch(msg.type)
100008f8:	00014783          	lbu	a5,0(sp)
100008fc:	4711                	li	a4,4
100008fe:	fef764e3          	bltu	a4,a5,100008e6 <app_process_events+0x8>
10000902:	10005737          	lui	a4,0x10005
10000906:	078a                	slli	a5,a5,0x2
10000908:	abc70713          	addi	a4,a4,-1348 # 10004abc <memset+0x21c>
1000090c:	97ba                	add	a5,a5,a4
1000090e:	439c                	lw	a5,0(a5)
10000910:	8782                	jr	a5
			if (ir_event_handle(msg.data, 1, 0))
10000912:	4512                	lw	a0,4(sp)
10000914:	4601                	li	a2,0
10000916:	4585                	li	a1,1
10000918:	33bd                	jal	10000686 <ir_event_handle>
1000091a:	d571                	beqz	a0,100008e6 <app_process_events+0x8>
				send_flag_2g4 = 1;
1000091c:	200027b7          	lui	a5,0x20002
10000920:	4705                	li	a4,1
10000922:	d2e78ea3          	sb	a4,-707(a5) # 20001d3d <send_flag_2g4>
				send_times_2g4 = 0;
10000926:	200027b7          	lui	a5,0x20002
1000092a:	d2078e23          	sb	zero,-708(a5) # 20001d3c <send_times_2g4>
				tick_send_2g4 = hal_clock_get_system_tick();
1000092e:	6f0020ef          	jal	1000301e <hal_clock_get_system_tick>
10000932:	200027b7          	lui	a5,0x20002
10000936:	d2a7a823          	sw	a0,-720(a5) # 20001d30 <tick_send_2g4>
				random_count = 10 + (tick_send_2g4 % 40);
1000093a:	02800793          	li	a5,40
1000093e:	02f57533          	remu	a0,a0,a5
10000942:	200027b7          	lui	a5,0x20002
10000946:	0529                	addi	a0,a0,10
10000948:	d2a78623          	sb	a0,-724(a5) # 20001d2c <random_count>
1000094c:	bf69                	j	100008e6 <app_process_events+0x8>
				event = rf_2g4_reward_data();
1000094e:	3cb1                	jal	100003aa <rf_2g4_reward_data>
10000950:	842a                	mv	s0,a0
				if (event)
10000952:	d951                	beqz	a0,100008e6 <app_process_events+0x8>
					send_flag_2g4 = 1;
10000954:	200027b7          	lui	a5,0x20002
10000958:	4485                	li	s1,1
1000095a:	d2978ea3          	sb	s1,-707(a5) # 20001d3d <send_flag_2g4>
					send_times_2g4 = 0;
1000095e:	200027b7          	lui	a5,0x20002
10000962:	d2078e23          	sb	zero,-708(a5) # 20001d3c <send_times_2g4>
					tick_send_2g4 = hal_clock_get_system_tick();
10000966:	6b8020ef          	jal	1000301e <hal_clock_get_system_tick>
1000096a:	200027b7          	lui	a5,0x20002
1000096e:	d2a7a823          	sw	a0,-720(a5) # 20001d30 <tick_send_2g4>
					random_count = 10 + (tick_send_2g4 % 40);
10000972:	02800793          	li	a5,40
10000976:	02f577b3          	remu	a5,a0,a5
1000097a:	20002737          	lui	a4,0x20002
1000097e:	07a9                	addi	a5,a5,10
10000980:	d2f70623          	sb	a5,-724(a4) # 20001d2c <random_count>
					if (event == EVENT_RADAR)	//是否满足亮灯条件
10000984:	4789                	li	a5,2
10000986:	00f41663          	bne	s0,a5,10000992 <app_process_events+0xb4>
						if (radar_event_condition())
1000098a:	3125                	jal	100005b2 <radar_event_condition>
1000098c:	dd29                	beqz	a0,100008e6 <app_process_events+0x8>
					radar_light_on();
1000098e:	3111                	jal	10000592 <radar_light_on>
10000990:	bf99                	j	100008e6 <app_process_events+0x8>
					} else if (event == EVENT_IR){
10000992:	f4941ae3          	bne	s0,s1,100008e6 <app_process_events+0x8>
						ir_event_handle(msg.data, 0, adv_rx_data_buf[22]);
10000996:	200027b7          	lui	a5,0x20002
1000099a:	a827c603          	lbu	a2,-1406(a5) # 20001a82 <adv_rx_data_buf+0x16>
1000099e:	4512                	lw	a0,4(sp)
100009a0:	4581                	li	a1,0
100009a2:	31d5                	jal	10000686 <ir_event_handle>
100009a4:	b789                	j	100008e6 <app_process_events+0x8>
				if (radar_event_condition())	//是否满足亮灯条件
100009a6:	3131                	jal	100005b2 <radar_event_condition>
100009a8:	dd1d                	beqz	a0,100008e6 <app_process_events+0x8>
					rf_2g4_creatAndSend_data();
100009aa:	3c79                	jal	10000448 <rf_2g4_creatAndSend_data>
					send_flag_2g4 = 1;
100009ac:	200027b7          	lui	a5,0x20002
100009b0:	4705                	li	a4,1
100009b2:	d2e78ea3          	sb	a4,-707(a5) # 20001d3d <send_flag_2g4>
					send_times_2g4 = 0;
100009b6:	200027b7          	lui	a5,0x20002
100009ba:	d2078e23          	sb	zero,-708(a5) # 20001d3c <send_times_2g4>
					tick_send_2g4 = hal_clock_get_system_tick();
100009be:	660020ef          	jal	1000301e <hal_clock_get_system_tick>
100009c2:	200027b7          	lui	a5,0x20002
100009c6:	d2a7a823          	sw	a0,-720(a5) # 20001d30 <tick_send_2g4>
					random_count = 10 + (tick_send_2g4 % 40);
100009ca:	02800793          	li	a5,40
100009ce:	02f57533          	remu	a0,a0,a5
100009d2:	200027b7          	lui	a5,0x20002
100009d6:	0529                	addi	a0,a0,10
100009d8:	d2a78623          	sb	a0,-724(a5) # 20001d2c <random_count>
100009dc:	bf4d                	j	1000098e <app_process_events+0xb0>
				log_printf("event_light_sensor\n"); 
100009de:	10005537          	lui	a0,0x10005
100009e2:	8fc50513          	addi	a0,a0,-1796 # 100048fc <memset+0x5c>
				log_printf("event_none\n"); 
100009e6:	61e020ef          	jal	10003004 <log_printf>
				break;
100009ea:	bdf5                	j	100008e6 <app_process_events+0x8>
				log_printf("event_none\n"); 
100009ec:	10005537          	lui	a0,0x10005
100009f0:	91050513          	addi	a0,a0,-1776 # 10004910 <memset+0x70>
100009f4:	bfcd                	j	100009e6 <app_process_events+0x108>

100009f6 <record_start_time>:

void record_start_time(void)
{
100009f6:	1171                	addi	sp,sp,-4
100009f8:	c006                	sw	ra,0(sp)
	dev_set_light_on_full();
100009fa:	133000ef          	jal	1000132c <dev_set_light_on_full>
	hal_clock_time_run();
100009fe:	674020ef          	jal	10003072 <hal_clock_time_run>
	start_tick_time = hal_clock_get_system_tick();
10000a02:	61c020ef          	jal	1000301e <hal_clock_get_system_tick>
}
10000a06:	4082                	lw	ra,0(sp)
	start_tick_time = hal_clock_get_system_tick();
10000a08:	200027b7          	lui	a5,0x20002
10000a0c:	d4a7a023          	sw	a0,-704(a5) # 20001d40 <start_tick_time>
}
10000a10:	0111                	addi	sp,sp,4
10000a12:	8082                	ret

10000a14 <light_into_dim>:

void light_into_dim(void)
{
10000a14:	1161                	addi	sp,sp,-8
10000a16:	c206                	sw	ra,4(sp)
10000a18:	c022                	sw	s0,0(sp)
	uint32_t tick_time = hal_clock_get_system_tick();
10000a1a:	604020ef          	jal	1000301e <hal_clock_get_system_tick>
10000a1e:	842a                	mv	s0,a0
	dev_set_radar_data_update(0);
10000a20:	4501                	li	a0,0
10000a22:	4bb000ef          	jal	100016dc <dev_set_radar_data_update>
	dev_set_light_on_dim();
10000a26:	18b000ef          	jal	100013b0 <dev_set_light_on_dim>
	trg_on_tick_time = tick_time;
10000a2a:	200027b7          	lui	a5,0x20002
10000a2e:	d287ac23          	sw	s0,-712(a5) # 20001d38 <trg_on_tick_time>
	light_dim_lock = 1;
}
10000a32:	4092                	lw	ra,4(sp)
10000a34:	4402                	lw	s0,0(sp)
	light_dim_lock = 1;
10000a36:	200027b7          	lui	a5,0x20002
10000a3a:	4705                	li	a4,1
10000a3c:	d2e78aa3          	sb	a4,-715(a5) # 20001d35 <light_dim_lock>
}
10000a40:	0121                	addi	sp,sp,8
10000a42:	8082                	ret

10000a44 <light_process>:
{
10000a44:	1151                	addi	sp,sp,-12
10000a46:	c406                	sw	ra,8(sp)
10000a48:	c222                	sw	s0,4(sp)
10000a4a:	c026                	sw	s1,0(sp)
	uint32_t tick_time = hal_clock_get_system_tick();
10000a4c:	5d2020ef          	jal	1000301e <hal_clock_get_system_tick>
10000a50:	842a                	mv	s0,a0
	light_status_t light_status = dev_get_light_status();
10000a52:	1bf000ef          	jal	10001410 <dev_get_light_status>
	switch (light_status) {
10000a56:	4791                	li	a5,4
10000a58:	02a7ef63          	bltu	a5,a0,10000a96 <light_process+0x52>
10000a5c:	100057b7          	lui	a5,0x10005
10000a60:	ad078793          	addi	a5,a5,-1328 # 10004ad0 <memset+0x230>
10000a64:	050a                	slli	a0,a0,0x2
10000a66:	953e                	add	a0,a0,a5
10000a68:	411c                	lw	a5,0(a0)
10000a6a:	8782                	jr	a5
			if (!is_already && (hal_clock_time_exceed(start_tick_time, 5000 * 1000)))
10000a6c:	20002437          	lui	s0,0x20002
10000a70:	d3e44783          	lbu	a5,-706(s0) # 20001d3e <is_already>
10000a74:	e38d                	bnez	a5,10000a96 <light_process+0x52>
10000a76:	200027b7          	lui	a5,0x20002
10000a7a:	d407a503          	lw	a0,-704(a5) # 20001d40 <start_tick_time>
10000a7e:	004c5637          	lui	a2,0x4c5
10000a82:	b4060613          	addi	a2,a2,-1216 # 4c4b40 <__ROM_SIZE+0x484b40>
10000a86:	4581                	li	a1,0
10000a88:	5a0020ef          	jal	10003028 <hal_clock_time_exceed>
10000a8c:	c509                	beqz	a0,10000a96 <light_process+0x52>
				light_into_dim();
10000a8e:	3759                	jal	10000a14 <light_into_dim>
				is_already = 1;
10000a90:	4785                	li	a5,1
10000a92:	d2f40f23          	sb	a5,-706(s0)
}
10000a96:	40a2                	lw	ra,8(sp)
10000a98:	4412                	lw	s0,4(sp)
10000a9a:	4482                	lw	s1,0(sp)
10000a9c:	0131                	addi	sp,sp,12
10000a9e:	8082                	ret
			if (tick_time - trg_on_tick_time > app_param.delay * 1000)	//如果延时时间到，灭灯
10000aa0:	200027b7          	lui	a5,0x20002
10000aa4:	d387a703          	lw	a4,-712(a5) # 20001d38 <trg_on_tick_time>
10000aa8:	200027b7          	lui	a5,0x20002
10000aac:	d4878793          	addi	a5,a5,-696 # 20001d48 <app_param>
10000ab0:	479c                	lw	a5,8(a5)
10000ab2:	3e800693          	li	a3,1000
10000ab6:	40e40733          	sub	a4,s0,a4
10000aba:	02d787b3          	mul	a5,a5,a3
10000abe:	fce7fce3          	bgeu	a5,a4,10000a96 <light_process+0x52>
}
10000ac2:	4412                	lw	s0,4(sp)
10000ac4:	40a2                	lw	ra,8(sp)
10000ac6:	4482                	lw	s1,0(sp)
10000ac8:	0131                	addi	sp,sp,12
				light_into_dim();
10000aca:	b7a9                	j	10000a14 <light_into_dim>
			if ((light_dim_lock == 1) && (tick_time - trg_on_tick_time > PARA_TRG_OFF_SIL_MS * 1000))
10000acc:	200026b7          	lui	a3,0x20002
10000ad0:	d356c703          	lbu	a4,-715(a3) # 20001d35 <light_dim_lock>
10000ad4:	4785                	li	a5,1
10000ad6:	02f71063          	bne	a4,a5,10000af6 <light_process+0xb2>
10000ada:	200027b7          	lui	a5,0x20002
10000ade:	d387a703          	lw	a4,-712(a5) # 20001d38 <trg_on_tick_time>
10000ae2:	001e87b7          	lui	a5,0x1e8
10000ae6:	48078793          	addi	a5,a5,1152 # 1e8480 <__ROM_SIZE+0x1a8480>
10000aea:	40e40733          	sub	a4,s0,a4
10000aee:	00e7f463          	bgeu	a5,a4,10000af6 <light_process+0xb2>
				light_dim_lock = 0;
10000af2:	d2068aa3          	sb	zero,-715(a3)
			if ((app_param.dim_delay != 0xFFFFFFFF)  && (tick_time - trg_on_tick_time > app_param.dim_delay * 1000))
10000af6:	200027b7          	lui	a5,0x20002
10000afa:	d4878793          	addi	a5,a5,-696 # 20001d48 <app_param>
10000afe:	47dc                	lw	a5,12(a5)
10000b00:	577d                	li	a4,-1
10000b02:	f8e78ae3          	beq	a5,a4,10000a96 <light_process+0x52>
10000b06:	3e800693          	li	a3,1000
10000b0a:	02d787b3          	mul	a5,a5,a3
10000b0e:	200024b7          	lui	s1,0x20002
10000b12:	d384a703          	lw	a4,-712(s1) # 20001d38 <trg_on_tick_time>
10000b16:	40e40733          	sub	a4,s0,a4
10000b1a:	f6e7fee3          	bgeu	a5,a4,10000a96 <light_process+0x52>
				dev_set_radar_data_update(0);
10000b1e:	4501                	li	a0,0
10000b20:	3bd000ef          	jal	100016dc <dev_set_radar_data_update>
				dev_set_light_off();
10000b24:	0cb000ef          	jal	100013ee <dev_set_light_off>
				light_off_lock = 1;
10000b28:	200027b7          	lui	a5,0x20002
10000b2c:	4705                	li	a4,1
				trg_on_tick_time = tick_time;
10000b2e:	d284ac23          	sw	s0,-712(s1)
				light_off_lock = 1;
10000b32:	d2e78a23          	sb	a4,-716(a5) # 20001d34 <light_off_lock>
10000b36:	b785                	j	10000a96 <light_process+0x52>
			if ((light_off_lock == 1) && (tick_time - trg_on_tick_time > PARA_TRG_OFF_SIL_MS * 1000))
10000b38:	200026b7          	lui	a3,0x20002
10000b3c:	d346c703          	lbu	a4,-716(a3) # 20001d34 <light_off_lock>
10000b40:	4785                	li	a5,1
10000b42:	f4f71ae3          	bne	a4,a5,10000a96 <light_process+0x52>
10000b46:	200027b7          	lui	a5,0x20002
10000b4a:	d387a703          	lw	a4,-712(a5) # 20001d38 <trg_on_tick_time>
10000b4e:	001e87b7          	lui	a5,0x1e8
10000b52:	48078793          	addi	a5,a5,1152 # 1e8480 <__ROM_SIZE+0x1a8480>
10000b56:	40e40733          	sub	a4,s0,a4
10000b5a:	f2e7fee3          	bgeu	a5,a4,10000a96 <light_process+0x52>
				light_off_lock = 0;
10000b5e:	d2068a23          	sb	zero,-716(a3)
10000b62:	bf15                	j	10000a96 <light_process+0x52>
			if (tick_time - trg_on_tick_time > FLICKER_PERIODS_MS * 1000)	//记录触发时间
10000b64:	200027b7          	lui	a5,0x20002
10000b68:	d387a783          	lw	a5,-712(a5) # 20001d38 <trg_on_tick_time>
10000b6c:	8c1d                	sub	s0,s0,a5
10000b6e:	0007a7b7          	lui	a5,0x7a
10000b72:	12078793          	addi	a5,a5,288 # 7a120 <__ROM_SIZE+0x3a120>
10000b76:	f287f0e3          	bgeu	a5,s0,10000a96 <light_process+0x52>
				dev_light_ficker_dim();
10000b7a:	0a1000ef          	jal	1000141a <dev_light_ficker_dim>
				is_already = 1;
10000b7e:	200027b7          	lui	a5,0x20002
10000b82:	4705                	li	a4,1
10000b84:	d2e78f23          	sb	a4,-706(a5) # 20001d3e <is_already>
}
10000b88:	b739                	j	10000a96 <light_process+0x52>

10000b8a <param_load>:
	//params_printf();
}

void param_load(void)
{
	flash_read(FLASH_ADDR_BASE + sizeof(magic_word), (uint8_t *)&app_param, PARAMS_SIZE);                  // 从Flash读取数据到缓冲区
10000b8a:	200025b7          	lui	a1,0x20002
10000b8e:	1003c537          	lui	a0,0x1003c
10000b92:	4651                	li	a2,20
10000b94:	d4858593          	addi	a1,a1,-696 # 20001d48 <app_param>
10000b98:	0511                	addi	a0,a0,4 # 1003c004 <__etext+0x37288>
10000b9a:	10000317          	auipc	t1,0x10000
10000b9e:	06830067          	jr	104(t1) # 20000c02 <flash_read>

10000ba2 <param_save>:
	//params_printf();
}

void param_save(void)
{
10000ba2:	1171                	addi	sp,sp,-4
	flash_sector_erase(FLASH_ADDR_BASE);                                			// 擦除Flash扇区
10000ba4:	1003c537          	lui	a0,0x1003c
{
10000ba8:	c006                	sw	ra,0(sp)
	flash_sector_erase(FLASH_ADDR_BASE);                                			// 擦除Flash扇区
10000baa:	10000097          	auipc	ra,0x10000
10000bae:	d7e080e7          	jalr	-642(ra) # 20000928 <flash_sector_erase>
	flash_write(FLASH_ADDR_BASE, (uint8_t *)&magic_word, sizeof(magic_word));
10000bb2:	200025b7          	lui	a1,0x20002
10000bb6:	4611                	li	a2,4
10000bb8:	d4458593          	addi	a1,a1,-700 # 20001d44 <magic_word>
10000bbc:	1003c537          	lui	a0,0x1003c
10000bc0:	10000097          	auipc	ra,0x10000
10000bc4:	04a080e7          	jalr	74(ra) # 20000c0a <flash_write>
	flash_write(FLASH_ADDR_BASE + sizeof(magic_word), (uint8_t *)&app_param, PARAMS_SIZE);                // 将测试数据写入Flash
}
10000bc8:	4082                	lw	ra,0(sp)
	flash_write(FLASH_ADDR_BASE + sizeof(magic_word), (uint8_t *)&app_param, PARAMS_SIZE);                // 将测试数据写入Flash
10000bca:	200025b7          	lui	a1,0x20002
10000bce:	1003c537          	lui	a0,0x1003c
10000bd2:	4651                	li	a2,20
10000bd4:	d4858593          	addi	a1,a1,-696 # 20001d48 <app_param>
10000bd8:	0511                	addi	a0,a0,4 # 1003c004 <__etext+0x37288>
}
10000bda:	0111                	addi	sp,sp,4
	flash_write(FLASH_ADDR_BASE + sizeof(magic_word), (uint8_t *)&app_param, PARAMS_SIZE);                // 将测试数据写入Flash
10000bdc:	10000317          	auipc	t1,0x10000
10000be0:	02e30067          	jr	46(t1) # 20000c0a <flash_write>

10000be4 <param_default>:
	app_param.mode = PARAM_SENSOR_MODE;
10000be4:	1e640737          	lui	a4,0x1e640
10000be8:	200027b7          	lui	a5,0x20002
10000bec:	10170713          	addi	a4,a4,257 # 1e640101 <__etext+0xe63b385>
10000bf0:	d4e7a423          	sw	a4,-696(a5) # 20001d48 <app_param>
	app_param.radar_sensitivity = PARAM_DETECTION_RANGE_SENSOR;
10000bf4:	6761                	lui	a4,0x18
10000bf6:	d4878793          	addi	a5,a5,-696
10000bfa:	6a070713          	addi	a4,a4,1696 # 186a0 <__RAM_SIZE+0x146a0>
10000bfe:	c3d8                	sw	a4,4(a5)
	app_param.delay = PARAM_ON_TIMER_2S;
10000c00:	7d000713          	li	a4,2000
10000c04:	c798                	sw	a4,8(a5)
	app_param.dim_delay = 0xFFFFFFFF;
10000c06:	577d                	li	a4,-1
10000c08:	c7d8                	sw	a4,12(a5)
	app_param.light_threshold = PARAM_LUX_DAY;
10000c0a:	64ff0737          	lui	a4,0x64ff0
10000c0e:	cb98                	sw	a4,16(a5)
	param_save();
10000c10:	bf49                	j	10000ba2 <param_save>

10000c12 <param_init>:
{
10000c12:	1161                	addi	sp,sp,-8
10000c14:	c022                	sw	s0,0(sp)
	flash_read(FLASH_ADDR_BASE, (uint8_t *)&magic_word, sizeof(magic_word));
10000c16:	20002437          	lui	s0,0x20002
10000c1a:	4611                	li	a2,4
10000c1c:	d4440593          	addi	a1,s0,-700 # 20001d44 <magic_word>
10000c20:	1003c537          	lui	a0,0x1003c
{
10000c24:	c206                	sw	ra,4(sp)
	flash_read(FLASH_ADDR_BASE, (uint8_t *)&magic_word, sizeof(magic_word));
10000c26:	10000097          	auipc	ra,0x10000
10000c2a:	fdc080e7          	jalr	-36(ra) # 20000c02 <flash_read>
	if (magic_word != PARAM_MAGIC_WORD)
10000c2e:	d4442703          	lw	a4,-700(s0)
10000c32:	a5a5a7b7          	lui	a5,0xa5a5a
10000c36:	5a578793          	addi	a5,a5,1445 # a5a5a5a5 <__StackTop+0x85a565a5>
10000c3a:	00f70863          	beq	a4,a5,10000c4a <param_init+0x38>
		magic_word = PARAM_MAGIC_WORD;
10000c3e:	d4f42223          	sw	a5,-700(s0)
}
10000c42:	4402                	lw	s0,0(sp)
10000c44:	4092                	lw	ra,4(sp)
10000c46:	0121                	addi	sp,sp,8
		param_default();
10000c48:	bf71                	j	10000be4 <param_default>
}
10000c4a:	4402                	lw	s0,0(sp)
10000c4c:	4092                	lw	ra,4(sp)
10000c4e:	0121                	addi	sp,sp,8
		param_load();
10000c50:	bf2d                	j	10000b8a <param_load>

10000c52 <param_set_mode>:

// ===================== Set 设置函数 =====================
void param_set_mode(uint8_t val, uint8_t auto_save)
{
    app_param.mode = val;
10000c52:	200027b7          	lui	a5,0x20002
10000c56:	d4a78423          	sb	a0,-696(a5) # 20001d48 <app_param>
    if(auto_save) param_save();
10000c5a:	c191                	beqz	a1,10000c5e <param_set_mode+0xc>
10000c5c:	b799                	j	10000ba2 <param_save>
}
10000c5e:	8082                	ret

10000c60 <param_set_light_threshold>:
    if(auto_save) param_save();
}

void param_set_light_threshold(uint16_t val, uint8_t auto_save)
{
    app_param.light_threshold = val;
10000c60:	200027b7          	lui	a5,0x20002
10000c64:	d4a79c23          	sh	a0,-680(a5) # 20001d58 <app_param+0x10>
    if(auto_save) param_save();
10000c68:	c191                	beqz	a1,10000c6c <param_set_light_threshold+0xc>
10000c6a:	bf25                	j	10000ba2 <param_save>
}
10000c6c:	8082                	ret

10000c6e <param_set_radar_sensitivity>:

void param_set_radar_sensitivity(uint32_t val, uint8_t auto_save)
{
    app_param.radar_sensitivity = val;
10000c6e:	200027b7          	lui	a5,0x20002
10000c72:	d4a7a623          	sw	a0,-692(a5) # 20001d4c <app_param+0x4>
    if(auto_save) param_save();
10000c76:	c191                	beqz	a1,10000c7a <param_set_radar_sensitivity+0xc>
10000c78:	b72d                	j	10000ba2 <param_save>
}
10000c7a:	8082                	ret

10000c7c <param_set_delay>:

void param_set_delay(uint32_t val, uint8_t auto_save)
{
    app_param.delay = val;
10000c7c:	200027b7          	lui	a5,0x20002
10000c80:	d4a7a823          	sw	a0,-688(a5) # 20001d50 <app_param+0x8>
    if(auto_save) param_save();
10000c84:	c191                	beqz	a1,10000c88 <param_set_delay+0xc>
10000c86:	bf31                	j	10000ba2 <param_save>
}
10000c88:	8082                	ret

10000c8a <param_set_duty>:
    if(auto_save) param_save();
}

void param_set_duty(uint8_t val, uint8_t auto_save)
{
    if(val > 100) return;
10000c8a:	06400793          	li	a5,100
10000c8e:	00a7e863          	bltu	a5,a0,10000c9e <param_set_duty+0x14>
    app_param.duty = val;
10000c92:	200027b7          	lui	a5,0x20002
10000c96:	d4a78523          	sb	a0,-694(a5) # 20001d4a <app_param+0x2>
    if(auto_save) param_save();
10000c9a:	c191                	beqz	a1,10000c9e <param_set_duty+0x14>
10000c9c:	b719                	j	10000ba2 <param_save>
}
10000c9e:	8082                	ret

10000ca0 <param_set_dim_duty>:

void param_set_dim_duty(uint8_t val, uint8_t auto_save)
{
    if(val > 100) return;
10000ca0:	06400793          	li	a5,100
10000ca4:	00a7e863          	bltu	a5,a0,10000cb4 <param_set_dim_duty+0x14>
    app_param.dim_duty = val;
10000ca8:	200027b7          	lui	a5,0x20002
10000cac:	d4a785a3          	sb	a0,-693(a5) # 20001d4b <app_param+0x3>
    if(auto_save) param_save();
10000cb0:	c191                	beqz	a1,10000cb4 <param_set_dim_duty+0x14>
10000cb2:	bdc5                	j	10000ba2 <param_save>
}
10000cb4:	8082                	ret

10000cb6 <param_set_group>:

void param_set_group(uint8_t val, uint8_t auto_save)
{
    app_param.group = val;
10000cb6:	200027b7          	lui	a5,0x20002
10000cba:	d4a78d23          	sb	a0,-678(a5) # 20001d5a <app_param+0x12>
    if(auto_save) param_save();
10000cbe:	c191                	beqz	a1,10000cc2 <param_set_group+0xc>
10000cc0:	b5cd                	j	10000ba2 <param_save>
}
10000cc2:	8082                	ret

10000cc4 <param_set_on_duty>:

void param_set_on_duty(uint8_t val, uint8_t auto_save)
{
    app_param.on_duty = val;
10000cc4:	200027b7          	lui	a5,0x20002
10000cc8:	d4a78da3          	sb	a0,-677(a5) # 20001d5b <app_param+0x13>
    if(auto_save) param_save();
10000ccc:	c191                	beqz	a1,10000cd0 <param_set_on_duty+0xc>
10000cce:	bdd1                	j	10000ba2 <param_save>
}
10000cd0:	8082                	ret

10000cd2 <param_get_mode>:

// ===================== 新增 Get 获取函数 =====================
uint8_t param_get_mode(void)
{
    return app_param.mode;
}
10000cd2:	200027b7          	lui	a5,0x20002
10000cd6:	d487c503          	lbu	a0,-696(a5) # 20001d48 <app_param>
10000cda:	8082                	ret

10000cdc <param_get_light_threshold>:
}

uint16_t param_get_light_threshold(void)
{
    return app_param.light_threshold;
}
10000cdc:	200027b7          	lui	a5,0x20002
10000ce0:	d587d503          	lhu	a0,-680(a5) # 20001d58 <app_param+0x10>
10000ce4:	8082                	ret

10000ce6 <param_get_radar_sensitivity>:

uint32_t param_get_radar_sensitivity(void)
{
    return app_param.radar_sensitivity;
10000ce6:	200027b7          	lui	a5,0x20002
}
10000cea:	d4878793          	addi	a5,a5,-696 # 20001d48 <app_param>
10000cee:	43c8                	lw	a0,4(a5)
10000cf0:	8082                	ret

10000cf2 <param_get_duty>:
}

uint8_t param_get_duty(void)
{
    return app_param.duty;
}
10000cf2:	200027b7          	lui	a5,0x20002
10000cf6:	d4a7c503          	lbu	a0,-694(a5) # 20001d4a <app_param+0x2>
10000cfa:	8082                	ret

10000cfc <param_get_dim_duty>:

uint8_t param_get_dim_duty(void)
{
    return app_param.dim_duty;
}
10000cfc:	200027b7          	lui	a5,0x20002
10000d00:	d4b7c503          	lbu	a0,-693(a5) # 20001d4b <app_param+0x3>
10000d04:	8082                	ret

10000d06 <param_get_group>:

uint8_t param_get_group(void)
{
    return app_param.group;
}
10000d06:	200027b7          	lui	a5,0x20002
10000d0a:	d5a7c503          	lbu	a0,-678(a5) # 20001d5a <app_param+0x12>
10000d0e:	8082                	ret

10000d10 <param_get_on_duty>:

uint8_t param_get_on_duty(void)
{
	return app_param.on_duty;
}
10000d10:	200027b7          	lui	a5,0x20002
10000d14:	d5b7c503          	lbu	a0,-677(a5) # 20001d5b <app_param+0x13>
10000d18:	8082                	ret

10000d1a <scl_release_high>:
}

static inline void scl_release_high(void)
{
    // 释放总线，切换为输入上拉，利用内部上拉电阻拉高
    gpio_set_input(s_scl_mask, GPIO_MODE_IN_PULL_UP);
10000d1a:	200027b7          	lui	a5,0x20002
10000d1e:	d607a503          	lw	a0,-672(a5) # 20001d60 <s_scl_mask>
10000d22:	02000593          	li	a1,32
10000d26:	1770106f          	j	1000269c <gpio_set_input>

10000d2a <sda_release_high>:
	gpio_set_output(s_sda_mask,GPIO_LOW);
}

static inline void sda_release_high(void)
{
    gpio_set_input(s_sda_mask, GPIO_MODE_IN_PULL_UP);
10000d2a:	200027b7          	lui	a5,0x20002
10000d2e:	d5c7a503          	lw	a0,-676(a5) # 20001d5c <s_sda_mask>
10000d32:	02000593          	li	a1,32
10000d36:	1670106f          	j	1000269c <gpio_set_input>

10000d3a <sda_output_low>:
	gpio_set_output(s_sda_mask,GPIO_LOW);
10000d3a:	200027b7          	lui	a5,0x20002
10000d3e:	d5c7a503          	lw	a0,-676(a5) # 20001d5c <s_sda_mask>
10000d42:	4581                	li	a1,0
10000d44:	10b0106f          	j	1000264e <gpio_set_output>

10000d48 <scl_output_low>:
    gpio_set_output(s_scl_mask,GPIO_LOW);
10000d48:	200027b7          	lui	a5,0x20002
10000d4c:	d607a503          	lw	a0,-672(a5) # 20001d60 <s_scl_mask>
10000d50:	4581                	li	a1,0
10000d52:	0fd0106f          	j	1000264e <gpio_set_output>

10000d56 <dev_sim_i2c_init>:
/* 初始化 */
void dev_sim_i2c_init(void)
{
    s_scl_pin = SOFT_I2C_SCL_PIN;
    s_sda_pin = SOFT_I2C_SDA_PIN;
    s_scl_mask = (1UL << s_scl_pin);
10000d56:	200027b7          	lui	a5,0x20002
10000d5a:	00100737          	lui	a4,0x100
{
10000d5e:	1171                	addi	sp,sp,-4
    s_scl_mask = (1UL << s_scl_pin);
10000d60:	d6e7a023          	sw	a4,-672(a5) # 20001d60 <s_scl_mask>
    s_sda_mask = (1UL << s_sda_pin);
10000d64:	200027b7          	lui	a5,0x20002
10000d68:	00080737          	lui	a4,0x80
{
10000d6c:	c006                	sw	ra,0(sp)
    s_sda_mask = (1UL << s_sda_pin);
10000d6e:	d4e7ae23          	sw	a4,-676(a5) # 20001d5c <s_sda_mask>

    // 初始都释放，内部上拉生效
    scl_release_high();
10000d72:	3765                	jal	10000d1a <scl_release_high>
    sda_release_high();
10000d74:	3f5d                	jal	10000d2a <sda_release_high>
    delay_us(5);
}
10000d76:	4082                	lw	ra,0(sp)
    delay_us(5);
10000d78:	4515                	li	a0,5
}
10000d7a:	0111                	addi	sp,sp,4
    delay_us(5);
10000d7c:	10000317          	auipc	t1,0x10000
10000d80:	0a630067          	jr	166(t1) # 20000e22 <delay_us>

10000d84 <sim_i2c_start>:

/* 起始条件 */
void sim_i2c_start(void)
{
10000d84:	1171                	addi	sp,sp,-4
10000d86:	c006                	sw	ra,0(sp)
    sda_release_high();
10000d88:	374d                	jal	10000d2a <sda_release_high>
    delay_us(1);
10000d8a:	4505                	li	a0,1
10000d8c:	10000097          	auipc	ra,0x10000
10000d90:	096080e7          	jalr	150(ra) # 20000e22 <delay_us>
    scl_release_high();
10000d94:	3759                	jal	10000d1a <scl_release_high>
    delay_us(2);
10000d96:	4509                	li	a0,2
10000d98:	10000097          	auipc	ra,0x10000
10000d9c:	08a080e7          	jalr	138(ra) # 20000e22 <delay_us>
    sda_output_low();          // SDA 拉低（SCL 高时）
10000da0:	3f69                	jal	10000d3a <sda_output_low>
    delay_us(2);
10000da2:	4509                	li	a0,2
10000da4:	10000097          	auipc	ra,0x10000
10000da8:	07e080e7          	jalr	126(ra) # 20000e22 <delay_us>
    scl_output_low();          // SCL 拉低
10000dac:	3f71                	jal	10000d48 <scl_output_low>
    delay_us(1);
}
10000dae:	4082                	lw	ra,0(sp)
    delay_us(1);
10000db0:	4505                	li	a0,1
}
10000db2:	0111                	addi	sp,sp,4
    delay_us(1);
10000db4:	10000317          	auipc	t1,0x10000
10000db8:	06e30067          	jr	110(t1) # 20000e22 <delay_us>

10000dbc <sim_i2c_stop>:

/* 停止条件 */
void sim_i2c_stop(void)
{
10000dbc:	1171                	addi	sp,sp,-4
10000dbe:	c006                	sw	ra,0(sp)
    sda_output_low();
10000dc0:	3fad                	jal	10000d3a <sda_output_low>
    delay_us(1);
10000dc2:	4505                	li	a0,1
10000dc4:	10000097          	auipc	ra,0x10000
10000dc8:	05e080e7          	jalr	94(ra) # 20000e22 <delay_us>
    scl_release_high();        // SCL 高
10000dcc:	37b9                	jal	10000d1a <scl_release_high>
    delay_us(2);
10000dce:	4509                	li	a0,2
10000dd0:	10000097          	auipc	ra,0x10000
10000dd4:	052080e7          	jalr	82(ra) # 20000e22 <delay_us>
    sda_release_high();        // SDA 高（SCL 高时）
10000dd8:	3f89                	jal	10000d2a <sda_release_high>
    delay_us(2);
}
10000dda:	4082                	lw	ra,0(sp)
    delay_us(2);
10000ddc:	4509                	li	a0,2
}
10000dde:	0111                	addi	sp,sp,4
    delay_us(2);
10000de0:	10000317          	auipc	t1,0x10000
10000de4:	04230067          	jr	66(t1) # 20000e22 <delay_us>

10000de8 <sim_i2c_write_byte>:

/* 发送字节 */
bool sim_i2c_write_byte(uint8_t byte)
{
10000de8:	1151                	addi	sp,sp,-12
10000dea:	c222                	sw	s0,4(sp)
10000dec:	c026                	sw	s1,0(sp)
10000dee:	c406                	sw	ra,8(sp)
10000df0:	842a                	mv	s0,a0
    uint8_t bit;
    for (bit = 0; bit < 8; bit++) {
10000df2:	4481                	li	s1,0
        if (byte & 0x80)
10000df4:	01841793          	slli	a5,s0,0x18
10000df8:	87e1                	srai	a5,a5,0x18
10000dfa:	0607dd63          	bgez	a5,10000e74 <sim_i2c_write_byte+0x8c>
            sda_release_high();   // 由内部上拉拉高
10000dfe:	3735                	jal	10000d2a <sda_release_high>
        else
            sda_output_low();
        byte <<= 1;
        delay_us(1);
10000e00:	4505                	li	a0,1
10000e02:	10000097          	auipc	ra,0x10000
10000e06:	020080e7          	jalr	32(ra) # 20000e22 <delay_us>
        scl_release_high();       // SCL 高，从机采样
10000e0a:	3f01                	jal	10000d1a <scl_release_high>
        delay_us(2);
10000e0c:	4509                	li	a0,2
10000e0e:	10000097          	auipc	ra,0x10000
10000e12:	014080e7          	jalr	20(ra) # 20000e22 <delay_us>
        scl_output_low();
10000e16:	3f0d                	jal	10000d48 <scl_output_low>
        delay_us(1);
10000e18:	4505                	li	a0,1
10000e1a:	10000097          	auipc	ra,0x10000
10000e1e:	008080e7          	jalr	8(ra) # 20000e22 <delay_us>
    for (bit = 0; bit < 8; bit++) {
10000e22:	0485                	addi	s1,s1,1
        byte <<= 1;
10000e24:	0406                	slli	s0,s0,0x1
    for (bit = 0; bit < 8; bit++) {
10000e26:	0ff4f493          	zext.b	s1,s1
10000e2a:	47a1                	li	a5,8
        byte <<= 1;
10000e2c:	0ff47413          	zext.b	s0,s0
    for (bit = 0; bit < 8; bit++) {
10000e30:	fcf492e3          	bne	s1,a5,10000df4 <sim_i2c_write_byte+0xc>
    }

    // 释放 SDA，准备读 ACK
    sda_release_high();
10000e34:	3ddd                	jal	10000d2a <sda_release_high>
    delay_us(1);
10000e36:	4505                	li	a0,1
10000e38:	10000097          	auipc	ra,0x10000
10000e3c:	fea080e7          	jalr	-22(ra) # 20000e22 <delay_us>
    scl_release_high();           // 拉高 SCL 读取 ACK
10000e40:	3de9                	jal	10000d1a <scl_release_high>
    delay_us(2);
10000e42:	4509                	li	a0,2
10000e44:	10000097          	auipc	ra,0x10000
10000e48:	fde080e7          	jalr	-34(ra) # 20000e22 <delay_us>
    return gpio_read_bits(s_sda_mask);
10000e4c:	200027b7          	lui	a5,0x20002
10000e50:	d5c7a503          	lw	a0,-676(a5) # 20001d5c <s_sda_mask>
10000e54:	08b010ef          	jal	100026de <gpio_read_bits>
10000e58:	842a                	mv	s0,a0
    uint8_t ack = sda_read();
    scl_output_low();
10000e5a:	35fd                	jal	10000d48 <scl_output_low>
    delay_us(1);
10000e5c:	4505                	li	a0,1
10000e5e:	10000097          	auipc	ra,0x10000
10000e62:	fc4080e7          	jalr	-60(ra) # 20000e22 <delay_us>

    return (ack == GPIO_LOW);     // ACK 为低
}
10000e66:	40a2                	lw	ra,8(sp)
10000e68:	00143513          	seqz	a0,s0
10000e6c:	4412                	lw	s0,4(sp)
10000e6e:	4482                	lw	s1,0(sp)
10000e70:	0131                	addi	sp,sp,12
10000e72:	8082                	ret
            sda_output_low();
10000e74:	35d9                	jal	10000d3a <sda_output_low>
10000e76:	b769                	j	10000e00 <sim_i2c_write_byte+0x18>

10000e78 <sim_i2c_read_byte>:

/* 接收字节 */
uint8_t sim_i2c_read_byte(bool send_ack)
{
10000e78:	1141                	addi	sp,sp,-16
10000e7a:	c606                	sw	ra,12(sp)
10000e7c:	c422                	sw	s0,8(sp)
10000e7e:	c226                	sw	s1,4(sp)
10000e80:	c02a                	sw	a0,0(sp)
    uint8_t byte = 0;
    uint8_t bit;

    sda_release_high();           // 释放 SDA，准备接收
10000e82:	3565                	jal	10000d2a <sda_release_high>
    delay_us(1);
10000e84:	4505                	li	a0,1
10000e86:	10000097          	auipc	ra,0x10000
10000e8a:	f9c080e7          	jalr	-100(ra) # 20000e22 <delay_us>

    for (bit = 0; bit < 8; bit++) {
10000e8e:	4481                	li	s1,0
    uint8_t byte = 0;
10000e90:	4401                	li	s0,0
        scl_release_high();
10000e92:	3561                	jal	10000d1a <scl_release_high>
        delay_us(2);
10000e94:	4509                	li	a0,2
10000e96:	10000097          	auipc	ra,0x10000
10000e9a:	f8c080e7          	jalr	-116(ra) # 20000e22 <delay_us>
    return gpio_read_bits(s_sda_mask);
10000e9e:	20002737          	lui	a4,0x20002
10000ea2:	d5c72503          	lw	a0,-676(a4) # 20001d5c <s_sda_mask>
10000ea6:	039010ef          	jal	100026de <gpio_read_bits>
10000eaa:	00141713          	slli	a4,s0,0x1
        if (sda_read() == GPIO_HIGH)
10000eae:	4685                	li	a3,1
            byte = (byte << 1) | 0x01;
        else
            byte <<= 1;
10000eb0:	0ff77413          	zext.b	s0,a4
        if (sda_read() == GPIO_HIGH)
10000eb4:	00d51563          	bne	a0,a3,10000ebe <sim_i2c_read_byte+0x46>
            byte = (byte << 1) | 0x01;
10000eb8:	8f55                	or	a4,a4,a3
10000eba:	0ff77413          	zext.b	s0,a4
        scl_output_low();
10000ebe:	3569                	jal	10000d48 <scl_output_low>
        delay_us(1);
10000ec0:	4505                	li	a0,1
10000ec2:	10000097          	auipc	ra,0x10000
10000ec6:	f60080e7          	jalr	-160(ra) # 20000e22 <delay_us>
    for (bit = 0; bit < 8; bit++) {
10000eca:	00148793          	addi	a5,s1,1
10000ece:	0ff7f493          	zext.b	s1,a5
10000ed2:	4721                	li	a4,8
10000ed4:	fae49fe3          	bne	s1,a4,10000e92 <sim_i2c_read_byte+0x1a>
    }

    // 发送应答位
    if (send_ack)
10000ed8:	4782                	lw	a5,0(sp)
10000eda:	cb95                	beqz	a5,10000f0e <sim_i2c_read_byte+0x96>
        sda_output_low();         // ACK：拉低 SDA
10000edc:	3db9                	jal	10000d3a <sda_output_low>
    else
        sda_release_high();       // NACK：释放 SDA（由上拉拉高）
    delay_us(1);
10000ede:	4505                	li	a0,1
10000ee0:	10000097          	auipc	ra,0x10000
10000ee4:	f42080e7          	jalr	-190(ra) # 20000e22 <delay_us>
    scl_release_high();
10000ee8:	3d0d                	jal	10000d1a <scl_release_high>
    delay_us(2);
10000eea:	4509                	li	a0,2
10000eec:	10000097          	auipc	ra,0x10000
10000ef0:	f36080e7          	jalr	-202(ra) # 20000e22 <delay_us>
    scl_output_low();
10000ef4:	3d91                	jal	10000d48 <scl_output_low>
    delay_us(1);
10000ef6:	4505                	li	a0,1
10000ef8:	10000097          	auipc	ra,0x10000
10000efc:	f2a080e7          	jalr	-214(ra) # 20000e22 <delay_us>
    sda_release_high();           // 释放 SDA
10000f00:	352d                	jal	10000d2a <sda_release_high>

    return byte;
}
10000f02:	40b2                	lw	ra,12(sp)
10000f04:	8522                	mv	a0,s0
10000f06:	4422                	lw	s0,8(sp)
10000f08:	4492                	lw	s1,4(sp)
10000f0a:	0141                	addi	sp,sp,16
10000f0c:	8082                	ret
        sda_release_high();       // NACK：释放 SDA（由上拉拉高）
10000f0e:	3d31                	jal	10000d2a <sda_release_high>
10000f10:	b7f9                	j	10000ede <sim_i2c_read_byte+0x66>

10000f12 <dev_sim_i2c_write_reg>:

/* 写寄存器 */
bool dev_sim_i2c_write_reg(uint8_t reg_addr, uint8_t data)
{
10000f12:	1141                	addi	sp,sp,-16
10000f14:	c422                	sw	s0,8(sp)
10000f16:	c226                	sw	s1,4(sp)
10000f18:	c606                	sw	ra,12(sp)
10000f1a:	84aa                	mv	s1,a0
10000f1c:	842e                	mv	s0,a1
    uint8_t addr_w = (IIC_DEVICE_ADDR << 1) | 0x00;  // 写方向

    sim_i2c_start();
10000f1e:	359d                	jal	10000d84 <sim_i2c_start>
    if (!sim_i2c_write_byte(addr_w)) {
10000f20:	05000513          	li	a0,80
10000f24:	35d1                	jal	10000de8 <sim_i2c_write_byte>
10000f26:	ed11                	bnez	a0,10000f42 <dev_sim_i2c_write_reg+0x30>
        sim_i2c_stop();
10000f28:	3d51                	jal	10000dbc <sim_i2c_stop>
		log_printf("write_addr_w_fail\n");
10000f2a:	10005537          	lui	a0,0x10005
10000f2e:	91c50513          	addi	a0,a0,-1764 # 1000491c <memset+0x7c>
        return false;
    }
    // 发送寄存器地址
    if (!sim_i2c_write_byte(reg_addr)) {
        sim_i2c_stop();
		log_printf("write_reg_addr_fail\n");
10000f32:	0d2020ef          	jal	10003004 <log_printf>
        return false;
10000f36:	4501                	li	a0,0
		log_printf("write_data_fail\n");
		return false;
	}
    sim_i2c_stop();
    return true;
}
10000f38:	40b2                	lw	ra,12(sp)
10000f3a:	4422                	lw	s0,8(sp)
10000f3c:	4492                	lw	s1,4(sp)
10000f3e:	0141                	addi	sp,sp,16
10000f40:	8082                	ret
    if (!sim_i2c_write_byte(reg_addr)) {
10000f42:	8526                	mv	a0,s1
10000f44:	3555                	jal	10000de8 <sim_i2c_write_byte>
10000f46:	e519                	bnez	a0,10000f54 <dev_sim_i2c_write_reg+0x42>
        sim_i2c_stop();
10000f48:	3d95                	jal	10000dbc <sim_i2c_stop>
		log_printf("write_reg_addr_fail\n");
10000f4a:	10005537          	lui	a0,0x10005
10000f4e:	93050513          	addi	a0,a0,-1744 # 10004930 <memset+0x90>
10000f52:	b7c5                	j	10000f32 <dev_sim_i2c_write_reg+0x20>
	if (!sim_i2c_write_byte(data)) {
10000f54:	8522                	mv	a0,s0
10000f56:	3d49                	jal	10000de8 <sim_i2c_write_byte>
10000f58:	e519                	bnez	a0,10000f66 <dev_sim_i2c_write_reg+0x54>
		sim_i2c_stop();
10000f5a:	358d                	jal	10000dbc <sim_i2c_stop>
		log_printf("write_data_fail\n");
10000f5c:	10005537          	lui	a0,0x10005
10000f60:	94850513          	addi	a0,a0,-1720 # 10004948 <memset+0xa8>
10000f64:	b7f9                	j	10000f32 <dev_sim_i2c_write_reg+0x20>
10000f66:	c02a                	sw	a0,0(sp)
    sim_i2c_stop();
10000f68:	3d91                	jal	10000dbc <sim_i2c_stop>
10000f6a:	4502                	lw	a0,0(sp)
    return true;
10000f6c:	b7f1                	j	10000f38 <dev_sim_i2c_write_reg+0x26>

10000f6e <dev_sim_i2c_read_reg>:

/* 读寄存器 */
bool dev_sim_i2c_read_reg(uint8_t reg_addr, uint8_t *data)
{
10000f6e:	1151                	addi	sp,sp,-12
10000f70:	c222                	sw	s0,4(sp)
10000f72:	c026                	sw	s1,0(sp)
10000f74:	c406                	sw	ra,8(sp)
10000f76:	842a                	mv	s0,a0
10000f78:	84ae                	mv	s1,a1
    uint8_t addr_w = (IIC_DEVICE_ADDR << 1) | 0x00;
    uint8_t addr_r = (IIC_DEVICE_ADDR << 1) | 0x01;

    // Step1: 写寄存器地址（写方向）
    sim_i2c_start();
10000f7a:	3529                	jal	10000d84 <sim_i2c_start>
    if (!sim_i2c_write_byte(addr_w)) {
10000f7c:	05000513          	li	a0,80
10000f80:	35a5                	jal	10000de8 <sim_i2c_write_byte>
10000f82:	ed19                	bnez	a0,10000fa0 <dev_sim_i2c_read_reg+0x32>
        sim_i2c_stop();
10000f84:	3d25                	jal	10000dbc <sim_i2c_stop>
		log_printf("r_write_addr_w_fail\n");
10000f86:	10005537          	lui	a0,0x10005
10000f8a:	95c50513          	addi	a0,a0,-1700 # 1000495c <memset+0xbc>
        return false;
    }
    if (!sim_i2c_write_byte(reg_addr)) {
        sim_i2c_stop();
		log_printf("r_write_reg_addr_fail\n");
10000f8e:	076020ef          	jal	10003004 <log_printf>
        return false;
10000f92:	4401                	li	s0,0
    // Step3: 读取数据
	*data = sim_i2c_read_byte(0);  // 最后一个发 NACK

    sim_i2c_stop();
    return true;
}
10000f94:	40a2                	lw	ra,8(sp)
10000f96:	8522                	mv	a0,s0
10000f98:	4412                	lw	s0,4(sp)
10000f9a:	4482                	lw	s1,0(sp)
10000f9c:	0131                	addi	sp,sp,12
10000f9e:	8082                	ret
    if (!sim_i2c_write_byte(reg_addr)) {
10000fa0:	8522                	mv	a0,s0
10000fa2:	3599                	jal	10000de8 <sim_i2c_write_byte>
10000fa4:	e519                	bnez	a0,10000fb2 <dev_sim_i2c_read_reg+0x44>
        sim_i2c_stop();
10000fa6:	3d19                	jal	10000dbc <sim_i2c_stop>
		log_printf("r_write_reg_addr_fail\n");
10000fa8:	10005537          	lui	a0,0x10005
10000fac:	97450513          	addi	a0,a0,-1676 # 10004974 <memset+0xd4>
10000fb0:	bff9                	j	10000f8e <dev_sim_i2c_read_reg+0x20>
    sim_i2c_start();
10000fb2:	3bc9                	jal	10000d84 <sim_i2c_start>
    if (!sim_i2c_write_byte(addr_r)) {
10000fb4:	05100513          	li	a0,81
10000fb8:	3d05                	jal	10000de8 <sim_i2c_write_byte>
10000fba:	842a                	mv	s0,a0
10000fbc:	e519                	bnez	a0,10000fca <dev_sim_i2c_read_reg+0x5c>
        sim_i2c_stop();
10000fbe:	3bfd                	jal	10000dbc <sim_i2c_stop>
		log_printf("r_write_addr_r_fail\n");
10000fc0:	10005537          	lui	a0,0x10005
10000fc4:	98c50513          	addi	a0,a0,-1652 # 1000498c <memset+0xec>
10000fc8:	b7d9                	j	10000f8e <dev_sim_i2c_read_reg+0x20>
	*data = sim_i2c_read_byte(0);  // 最后一个发 NACK
10000fca:	4501                	li	a0,0
10000fcc:	3575                	jal	10000e78 <sim_i2c_read_byte>
10000fce:	00a48023          	sb	a0,0(s1)
    sim_i2c_stop();
10000fd2:	33ed                	jal	10000dbc <sim_i2c_stop>
    return true;
10000fd4:	b7c1                	j	10000f94 <dev_sim_i2c_read_reg+0x26>

10000fd6 <ir_callback>:
 * @功能: 上报事件至事件队列
 * @参数: 无
 * @返回: 无
 ************************************************************************************************/
static void ir_callback(uint32_t cmd,uint8_t repeat_flag)
{
10000fd6:	1141                	addi	sp,sp,-16
10000fd8:	c422                	sw	s0,8(sp)
10000fda:	c226                	sw	s1,4(sp)
10000fdc:	c02e                	sw	a1,0(sp)
10000fde:	c606                	sw	ra,12(sp)
10000fe0:	84aa                	mv	s1,a0
	hal_clock_time_run();
10000fe2:	090020ef          	jal	10003072 <hal_clock_time_run>
	if (repeat_flag)
10000fe6:	4582                	lw	a1,0(sp)
10000fe8:	20002437          	lui	s0,0x20002
10000fec:	d8c40413          	addi	s0,s0,-628 # 20001d8c <myPressStatus>
10000ff0:	c989                	beqz	a1,10001002 <ir_callback+0x2c>
	{
		myPressStatus.ir_last_tick = hal_clock_get_system_tick();
10000ff2:	02c020ef          	jal	1000301e <hal_clock_get_system_tick>
10000ff6:	c048                	sw	a0,4(s0)
		myPressStatus.ir_last_tick = hal_clock_get_system_tick();
		myPressStatus.ir_code = cmd;
		myPressStatus.is_send = 0;
	}
	//event_send(EVENT_IR, cmd);
}
10000ff8:	40b2                	lw	ra,12(sp)
10000ffa:	4422                	lw	s0,8(sp)
10000ffc:	4492                	lw	s1,4(sp)
10000ffe:	0141                	addi	sp,sp,16
10001000:	8082                	ret
		if ((myPressStatus.is_send == 0) && myPressStatus.ir_code != 0)
10001002:	00d44783          	lbu	a5,13(s0)
10001006:	e78d                	bnez	a5,10001030 <ir_callback+0x5a>
10001008:	440c                	lw	a1,8(s0)
1000100a:	c19d                	beqz	a1,10001030 <ir_callback+0x5a>
			if (myPressStatus.ir_last_tick - myPressStatus.ir_cmd_tick > 800 * 1000)
1000100c:	4018                	lw	a4,0(s0)
1000100e:	405c                	lw	a5,4(s0)
			event_send(EVENT_IR, myPressStatus.ir_code);
10001010:	4505                	li	a0,1
			if (myPressStatus.ir_last_tick - myPressStatus.ir_cmd_tick > 800 * 1000)
10001012:	8f99                	sub	a5,a5,a4
10001014:	000c3737          	lui	a4,0xc3
10001018:	50070713          	addi	a4,a4,1280 # c3500 <__ROM_SIZE+0x83500>
				myPressStatus.press_statu = IR_KEY_LONG;
1000101c:	00f737b3          	sltu	a5,a4,a5
10001020:	0785                	addi	a5,a5,1
10001022:	00f40623          	sb	a5,12(s0)
			event_send(EVENT_IR, myPressStatus.ir_code);
10001026:	ce8ff0ef          	jal	1000050e <event_send>
			myPressStatus.is_send = 1;
1000102a:	4785                	li	a5,1
1000102c:	00f406a3          	sb	a5,13(s0)
		myPressStatus.ir_cmd_tick = hal_clock_get_system_tick();
10001030:	7ef010ef          	jal	1000301e <hal_clock_get_system_tick>
10001034:	c008                	sw	a0,0(s0)
		myPressStatus.ir_last_tick = hal_clock_get_system_tick();
10001036:	7e9010ef          	jal	1000301e <hal_clock_get_system_tick>
1000103a:	c048                	sw	a0,4(s0)
		myPressStatus.ir_code = cmd;
1000103c:	c404                	sw	s1,8(s0)
		myPressStatus.is_send = 0;
1000103e:	000406a3          	sb	zero,13(s0)
}
10001042:	bf5d                	j	10000ff8 <ir_callback+0x22>

10001044 <ir_receiver_driver_init>:
{
10001044:	1171                	addi	sp,sp,-4
    gpio_set_input(IR_RECEIVER_PIN, GPIO_MODE_IN_PULL_UP);
10001046:	02000593          	li	a1,32
1000104a:	4509                	li	a0,2
{
1000104c:	c006                	sw	ra,0(sp)
    gpio_set_input(IR_RECEIVER_PIN, GPIO_MODE_IN_PULL_UP);
1000104e:	64e010ef          	jal	1000269c <gpio_set_input>
}
10001052:	4082                	lw	ra,0(sp)
    gpio_interrupt_config(IR_RECEIVER_PIN, GPIO_IT_FALLING);
10001054:	06000593          	li	a1,96
10001058:	4509                	li	a0,2
}
1000105a:	0111                	addi	sp,sp,4
    gpio_interrupt_config(IR_RECEIVER_PIN, GPIO_IT_FALLING);
1000105c:	6900106f          	j	100026ec <gpio_interrupt_config>

10001060 <ir_receiver_init>:
{
10001060:	1151                	addi	sp,sp,-12
10001062:	c026                	sw	s1,0(sp)
10001064:	84aa                	mv	s1,a0
    log_printf("IR Receiver Init\n");
10001066:	10005537          	lui	a0,0x10005
1000106a:	9a450513          	addi	a0,a0,-1628 # 100049a4 <memset+0x104>
{
1000106e:	c406                	sw	ra,8(sp)
10001070:	c222                	sw	s0,4(sp)
10001072:	842e                	mv	s0,a1
    log_printf("IR Receiver Init\n");
10001074:	791010ef          	jal	10003004 <log_printf>
	ir_receiver_driver_init();
10001078:	37f1                	jal	10001044 <ir_receiver_driver_init>
    ir_data_callback = callback;
1000107a:	200027b7          	lui	a5,0x20002
1000107e:	d697ac23          	sw	s1,-648(a5) # 20001d78 <ir_data_callback>
	ir_lead_callback = lead_callback;
10001082:	200027b7          	lui	a5,0x20002
10001086:	d687aa23          	sw	s0,-652(a5) # 20001d74 <ir_lead_callback>
    ir_state = 0;
1000108a:	200027b7          	lui	a5,0x20002
1000108e:	d8078223          	sb	zero,-636(a5) # 20001d84 <ir_state>
    ir_bits = 0;
10001092:	200027b7          	lui	a5,0x20002
10001096:	d80782a3          	sb	zero,-635(a5) # 20001d85 <ir_bits>
    ir_data = 0;
1000109a:	200027b7          	lui	a5,0x20002
1000109e:	d807a423          	sw	zero,-632(a5) # 20001d88 <ir_data>
    ir_last_time = 0;
100010a2:	200027b7          	lui	a5,0x20002
100010a6:	d807a023          	sw	zero,-640(a5) # 20001d80 <ir_last_time>
    ir_last_cmd = 0;
100010aa:	200027b7          	lui	a5,0x20002
100010ae:	d6078ea3          	sb	zero,-643(a5) # 20001d7d <ir_last_cmd>
    ir_valid_cmd = 0; // 重置有效命令标志
100010b2:	200027b7          	lui	a5,0x20002
100010b6:	d6078e23          	sb	zero,-644(a5) # 20001d7c <ir_valid_cmd>
	ir_rx_end_flag = 0;
100010ba:	200027b7          	lui	a5,0x20002
100010be:	d6078823          	sb	zero,-656(a5) # 20001d70 <ir_rx_end_flag>
	ir_rx_cmd = 0;
100010c2:	200027b7          	lui	a5,0x20002
100010c6:	d60787a3          	sb	zero,-657(a5) # 20001d6f <ir_rx_cmd>
	ir_repeat_flag = 0;
100010ca:	200027b7          	lui	a5,0x20002
100010ce:	d6078723          	sb	zero,-658(a5) # 20001d6e <ir_repeat_flag>
	ir_app_pending_cmd = 0;
100010d2:	200027b7          	lui	a5,0x20002
100010d6:	d60786a3          	sb	zero,-659(a5) # 20001d6d <ir_app_pending_cmd>
	ir_app_pending_repeat_flag = 0;
100010da:	200027b7          	lui	a5,0x20002
100010de:	d6078623          	sb	zero,-660(a5) # 20001d6c <ir_app_pending_repeat_flag>
}
100010e2:	40a2                	lw	ra,8(sp)
100010e4:	4412                	lw	s0,4(sp)
	ir_app_event_seq = 0;
100010e6:	200027b7          	lui	a5,0x20002
100010ea:	d607a423          	sw	zero,-664(a5) # 20001d68 <ir_app_event_seq>
	ir_app_consumed_seq = 0;
100010ee:	200027b7          	lui	a5,0x20002
100010f2:	d607a223          	sw	zero,-668(a5) # 20001d64 <ir_app_consumed_seq>
}
100010f6:	4482                	lw	s1,0(sp)
100010f8:	0131                	addi	sp,sp,12
100010fa:	8082                	ret

100010fc <ir_Intr_Handler>:
    uint32_t current_time =  REG_RD(0x42000104);
100010fc:	420007b7          	lui	a5,0x42000
10001100:	1047a683          	lw	a3,260(a5) # 42000104 <__StackTop+0x21ffc104>
    if(current_time >= ir_last_time) {
10001104:	20002737          	lui	a4,0x20002
10001108:	d8072783          	lw	a5,-640(a4) # 20001d80 <ir_last_time>
{
1000110c:	1161                	addi	sp,sp,-8
        elapsed = (0xFFFFFFFF - ir_last_time) + current_time + 1;
1000110e:	d8072783          	lw	a5,-640(a4)
{
10001112:	c022                	sw	s0,0(sp)
    ir_last_time = current_time;
10001114:	d8d72023          	sw	a3,-640(a4)
    if(ir_state == 0) {
10001118:	20002437          	lui	s0,0x20002
1000111c:	d8444703          	lbu	a4,-636(s0) # 20001d84 <ir_state>
{
10001120:	c206                	sw	ra,4(sp)
        elapsed = (0xFFFFFFFF - ir_last_time) + current_time + 1;
10001122:	40f687b3          	sub	a5,a3,a5
    if(ir_state == 0) {
10001126:	eb3d                	bnez	a4,1000119c <ir_Intr_Handler+0xa0>
        if(pulse_time >= NEC_REPEAT_MIN && pulse_time <= NEC_REPEAT_MAX) {
10001128:	7779                	lui	a4,0xffffe
1000112a:	0c070713          	addi	a4,a4,192 # ffffe0c0 <__StackTop+0xdfffa0c0>
1000112e:	973e                	add	a4,a4,a5
10001130:	04f77e63          	bgeu	a4,a5,1000118c <ir_Intr_Handler+0x90>
10001134:	6785                	lui	a5,0x1
10001136:	fa078793          	addi	a5,a5,-96 # fa0 <__STACK_SIZE+0xca0>
1000113a:	02e7e963          	bltu	a5,a4,1000116c <ir_Intr_Handler+0x70>
            if(ir_valid_cmd && ir_data_callback) {
1000113e:	200027b7          	lui	a5,0x20002
10001142:	d7c7c783          	lbu	a5,-644(a5) # 20001d7c <ir_valid_cmd>
10001146:	12078463          	beqz	a5,1000126e <ir_Intr_Handler+0x172>
1000114a:	200027b7          	lui	a5,0x20002
1000114e:	d787a703          	lw	a4,-648(a5) # 20001d78 <ir_data_callback>
10001152:	10070e63          	beqz	a4,1000126e <ir_Intr_Handler+0x172>
}
10001156:	4402                	lw	s0,0(sp)
                ir_data_callback(ir_last_cmd,0x01);
10001158:	20002737          	lui	a4,0x20002
1000115c:	d787a783          	lw	a5,-648(a5)
}
10001160:	4092                	lw	ra,4(sp)
                ir_data_callback(ir_last_cmd,0x01);
10001162:	d7d74503          	lbu	a0,-643(a4) # 20001d7d <ir_last_cmd>
10001166:	4585                	li	a1,1
}
10001168:	0121                	addi	sp,sp,8
                ir_data_callback(ir_last_cmd,0x01);
1000116a:	8782                	jr	a5
        else if(pulse_time >= NEC_LEAD_MIN && pulse_time <= NEC_LEAD_MAX) {
1000116c:	6789                	lui	a5,0x2
1000116e:	1b178793          	addi	a5,a5,433 # 21b1 <__STACK_SIZE+0x1eb1>
10001172:	00e7ed63          	bltu	a5,a4,1000118c <ir_Intr_Handler+0x90>
            ir_state = 1;
10001176:	4785                	li	a5,1
10001178:	d8f40223          	sb	a5,-636(s0)
            ir_bits = 0;
1000117c:	200027b7          	lui	a5,0x20002
10001180:	d80782a3          	sb	zero,-635(a5) # 20001d85 <ir_bits>
            ir_data = 0;
10001184:	200027b7          	lui	a5,0x20002
10001188:	d807a423          	sw	zero,-632(a5) # 20001d88 <ir_data>
}
1000118c:	4402                	lw	s0,0(sp)
		ir_lead_callback();
1000118e:	200027b7          	lui	a5,0x20002
}
10001192:	4092                	lw	ra,4(sp)
		ir_lead_callback();
10001194:	d747a783          	lw	a5,-652(a5) # 20001d74 <ir_lead_callback>
}
10001198:	0121                	addi	sp,sp,8
		ir_lead_callback();
1000119a:	8782                	jr	a5
    if(ir_state == 1) {
1000119c:	d8444703          	lbu	a4,-636(s0)
100011a0:	4605                	li	a2,1
100011a2:	0ff77693          	zext.b	a3,a4
100011a6:	0cc71463          	bne	a4,a2,1000126e <ir_Intr_Handler+0x172>
        if(pulse_time >= NEC_LOGIC1_MIN && pulse_time <= NEC_LOGIC1_MAX) {
100011aa:	8f878713          	addi	a4,a5,-1800
100011ae:	00f73633          	sltu	a2,a4,a5
100011b2:	0cd61263          	bne	a2,a3,10001276 <ir_Intr_Handler+0x17a>
100011b6:	2ee00693          	li	a3,750
100011ba:	0ae6ee63          	bltu	a3,a4,10001276 <ir_Intr_Handler+0x17a>
            ir_data = (ir_data << 1) | 1;
100011be:	20002737          	lui	a4,0x20002
100011c2:	d8872783          	lw	a5,-632(a4) # 20001d88 <ir_data>
100011c6:	0786                	slli	a5,a5,0x1
100011c8:	0017e793          	ori	a5,a5,1
            ir_data = (ir_data << 1);
100011cc:	d8f72423          	sw	a5,-632(a4)
            ir_bits++;
100011d0:	20002737          	lui	a4,0x20002
100011d4:	d8574783          	lbu	a5,-635(a4) # 20001d85 <ir_bits>
100011d8:	0785                	addi	a5,a5,1
100011da:	0ff7f793          	zext.b	a5,a5
100011de:	d8f702a3          	sb	a5,-635(a4)
        if(ir_bits >= 32) {
100011e2:	200027b7          	lui	a5,0x20002
100011e6:	d857c703          	lbu	a4,-635(a5) # 20001d85 <ir_bits>
100011ea:	47fd                	li	a5,31
100011ec:	08e7f163          	bgeu	a5,a4,1000126e <ir_Intr_Handler+0x172>
            uint32_t flipped_data = 0;
100011f0:	4681                	li	a3,0
            for(int i = 0; i < 32; i++) {
100011f2:	4701                	li	a4,0
                if(ir_data & (1 << i))
100011f4:	200027b7          	lui	a5,0x20002
100011f8:	4505                	li	a0,1
                    flipped_data |= (1 << (31 - i));
100011fa:	80000337          	lui	t1,0x80000
            for(int i = 0; i < 32; i++) {
100011fe:	02000593          	li	a1,32
                if(ir_data & (1 << i))
10001202:	d887a283          	lw	t0,-632(a5) # 20001d88 <ir_data>
10001206:	00e51633          	sll	a2,a0,a4
1000120a:	00567633          	and	a2,a2,t0
1000120e:	c601                	beqz	a2,10001216 <ir_Intr_Handler+0x11a>
                    flipped_data |= (1 << (31 - i));
10001210:	00e35633          	srl	a2,t1,a4
10001214:	8ed1                	or	a3,a3,a2
            for(int i = 0; i < 32; i++) {
10001216:	0705                	addi	a4,a4,1
10001218:	feb715e3          	bne	a4,a1,10001202 <ir_Intr_Handler+0x106>
            ir_data = flipped_data;
1000121c:	d8d7a423          	sw	a3,-632(a5)
            uint16_t addr = (ir_data<<8 & 0xFF00)|(ir_data>>8 & 0xFF);
10001220:	d887a703          	lw	a4,-632(a5)
10001224:	d887a703          	lw	a4,-632(a5)
            uint8_t cmd = (ir_data >> 16) & 0xFF;
10001228:	d887a703          	lw	a4,-632(a5)
            uint8_t cmd_inv = (ir_data >> 24) & 0xFF;
1000122c:	d887a683          	lw	a3,-632(a5)
            if((cmd ^ cmd_inv) == 0xFF) {
10001230:	0ff00613          	li	a2,255
            uint8_t cmd = (ir_data >> 16) & 0xFF;
10001234:	8341                	srli	a4,a4,0x10
10001236:	0ff77713          	zext.b	a4,a4
            uint8_t cmd_inv = (ir_data >> 24) & 0xFF;
1000123a:	82e1                	srli	a3,a3,0x18
            if((cmd ^ cmd_inv) == 0xFF) {
1000123c:	8eb9                	xor	a3,a3,a4
1000123e:	02c69663          	bne	a3,a2,1000126a <ir_Intr_Handler+0x16e>
                    ir_last_cmd = cmd;
10001242:	200026b7          	lui	a3,0x20002
10001246:	d6e68ea3          	sb	a4,-643(a3) # 20001d7d <ir_last_cmd>
                    ir_valid_cmd = 1; // 标记有有效命令
1000124a:	20002737          	lui	a4,0x20002
1000124e:	4685                	li	a3,1
10001250:	d6d70e23          	sb	a3,-644(a4) # 20001d7c <ir_valid_cmd>
                    if(ir_data_callback) {
10001254:	20002737          	lui	a4,0x20002
10001258:	d7872683          	lw	a3,-648(a4) # 20001d78 <ir_data_callback>
1000125c:	c699                	beqz	a3,1000126a <ir_Intr_Handler+0x16e>
                        ir_data_callback(ir_data,0x00);
1000125e:	d7872703          	lw	a4,-648(a4)
10001262:	d887a503          	lw	a0,-632(a5)
10001266:	4581                	li	a1,0
10001268:	9702                	jalr	a4
            ir_state = 0;
1000126a:	d8040223          	sb	zero,-636(s0)
}
1000126e:	4092                	lw	ra,4(sp)
10001270:	4402                	lw	s0,0(sp)
10001272:	0121                	addi	sp,sp,8
10001274:	8082                	ret
        } else if(pulse_time >= NEC_LOGIC0_MIN && pulse_time <= NEC_LOGIC0_MAX) {
10001276:	c7c78713          	addi	a4,a5,-900
1000127a:	fef778e3          	bgeu	a4,a5,1000126a <ir_Intr_Handler+0x16e>
1000127e:	25800793          	li	a5,600
10001282:	fee7e4e3          	bltu	a5,a4,1000126a <ir_Intr_Handler+0x16e>
            ir_data = (ir_data << 1);
10001286:	20002737          	lui	a4,0x20002
1000128a:	d8872783          	lw	a5,-632(a4) # 20001d88 <ir_data>
1000128e:	0786                	slli	a5,a5,0x1
10001290:	bf35                	j	100011cc <ir_Intr_Handler+0xd0>

10001292 <ir_init>:

void ir_init(void(*callback)(void))
{
10001292:	85aa                	mv	a1,a0
	ir_receiver_init(ir_callback, callback);
10001294:	10001537          	lui	a0,0x10001
10001298:	fd650513          	addi	a0,a0,-42 # 10000fd6 <ir_callback>
1000129c:	b3d1                	j	10001060 <ir_receiver_init>

1000129e <ir_key_scan>:
 * @功能: 轮询判断单个按键是否松开，松开则发送事件
 * @参数: 无
 * @返回: 无
 ************************************************************************************************/
void ir_key_scan(void)
{
1000129e:	1161                	addi	sp,sp,-8
100012a0:	c022                	sw	s0,0(sp)
	if (!myPressStatus.is_send)
100012a2:	20002437          	lui	s0,0x20002
{
100012a6:	c206                	sw	ra,4(sp)
	if (!myPressStatus.is_send)
100012a8:	d8c40413          	addi	s0,s0,-628 # 20001d8c <myPressStatus>
100012ac:	00d44783          	lbu	a5,13(s0)
100012b0:	e795                	bnez	a5,100012dc <ir_key_scan+0x3e>
	{
		hal_clock_time_run();
100012b2:	5c1010ef          	jal	10003072 <hal_clock_time_run>
		uint32_t now_ir_tick = hal_clock_get_system_tick();
100012b6:	569010ef          	jal	1000301e <hal_clock_get_system_tick>
		if ((now_ir_tick - myPressStatus.ir_last_tick >= 200 * 1000) || (myPressStatus.ir_last_tick - myPressStatus.ir_cmd_tick > 800 * 1000)) 
100012ba:	4058                	lw	a4,4(s0)
100012bc:	401c                	lw	a5,0(s0)
100012be:	000316b7          	lui	a3,0x31
100012c2:	8d19                	sub	a0,a0,a4
100012c4:	40f707b3          	sub	a5,a4,a5
100012c8:	d3f68693          	addi	a3,a3,-705 # 30d3f <__RAM_SIZE+0x2cd3f>
100012cc:	000c3737          	lui	a4,0xc3
100012d0:	50070713          	addi	a4,a4,1280 # c3500 <__ROM_SIZE+0x83500>
100012d4:	00a6e863          	bltu	a3,a0,100012e4 <ir_key_scan+0x46>
100012d8:	02f76363          	bltu	a4,a5,100012fe <ir_key_scan+0x60>
			//log_printf("ir_key_scan\n");
			event_send(EVENT_IR, myPressStatus.ir_code);
			myPressStatus.is_send = 1;
		}
	}
}
100012dc:	4092                	lw	ra,4(sp)
100012de:	4402                	lw	s0,0(sp)
100012e0:	0121                	addi	sp,sp,8
100012e2:	8082                	ret
				myPressStatus.press_statu = IR_KEY_SHORT;
100012e4:	00f737b3          	sltu	a5,a4,a5
100012e8:	0785                	addi	a5,a5,1
			event_send(EVENT_IR, myPressStatus.ir_code);
100012ea:	440c                	lw	a1,8(s0)
100012ec:	4505                	li	a0,1
100012ee:	00f40623          	sb	a5,12(s0)
100012f2:	a1cff0ef          	jal	1000050e <event_send>
			myPressStatus.is_send = 1;
100012f6:	4785                	li	a5,1
100012f8:	00f406a3          	sb	a5,13(s0)
}
100012fc:	b7c5                	j	100012dc <ir_key_scan+0x3e>
				myPressStatus.press_statu = IR_KEY_LONG;
100012fe:	4789                	li	a5,2
10001300:	b7ed                	j	100012ea <ir_key_scan+0x4c>

10001302 <get_ir_key_statu>:

uint8_t get_ir_key_statu(void)
{
	return myPressStatus.press_statu;
}
10001302:	200027b7          	lui	a5,0x20002
10001306:	d987c503          	lbu	a0,-616(a5) # 20001d98 <myPressStatus+0xc>
1000130a:	8082                	ret

1000130c <dev_light_init>:
 * @参数: 无
 * @返回: 无
 ************************************************************************************************/
void dev_light_init(void)
{
	pwm_init(&my_light_pwm);
1000130c:	20000537          	lui	a0,0x20000
{
10001310:	1171                	addi	sp,sp,-4
	pwm_init(&my_light_pwm);
10001312:	15c50513          	addi	a0,a0,348 # 2000015c <my_light_pwm>
{
10001316:	c006                	sw	ra,0(sp)
	pwm_init(&my_light_pwm);
10001318:	6fc010ef          	jal	10002a14 <pwm_init>
	log_printf("dev_light_init\n");
}
1000131c:	4082                	lw	ra,0(sp)
	log_printf("dev_light_init\n");
1000131e:	10005537          	lui	a0,0x10005
10001322:	9b850513          	addi	a0,a0,-1608 # 100049b8 <memset+0x118>
}
10001326:	0111                	addi	sp,sp,4
	log_printf("dev_light_init\n");
10001328:	4dd0106f          	j	10003004 <log_printf>

1000132c <dev_set_light_on_full>:
 * @参数: 无
 * @返回: 无
 ************************************************************************************************/
void dev_set_light_on_full(void)
{
	pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT) * param_get_on_duty() / 100 - 1);
1000132c:	200007b7          	lui	a5,0x20000
{
10001330:	1151                	addi	sp,sp,-12
	pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT) * param_get_on_duty() / 100 - 1);
10001332:	15c78793          	addi	a5,a5,348 # 2000015c <my_light_pwm>
{
10001336:	c026                	sw	s1,0(sp)
	pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT) * param_get_on_duty() / 100 - 1);
10001338:	0007d483          	lhu	s1,0(a5)
{
1000133c:	c406                	sw	ra,8(sp)
1000133e:	c222                	sw	s0,4(sp)
	pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT) * param_get_on_duty() / 100 - 1);
10001340:	47c0                	lw	s0,12(a5)
10001342:	32f9                	jal	10000d10 <param_get_on_duty>
10001344:	029505b3          	mul	a1,a0,s1
10001348:	06400793          	li	a5,100
1000134c:	8522                	mv	a0,s0
1000134e:	02f5c5b3          	div	a1,a1,a5
10001352:	15fd                	addi	a1,a1,-1
10001354:	05c2                	slli	a1,a1,0x10
10001356:	81c1                	srli	a1,a1,0x10
10001358:	760010ef          	jal	10002ab8 <pwm_duty_set>
	light_status = LIGHT_STATUS_ON_FULL;
}
1000135c:	40a2                	lw	ra,8(sp)
1000135e:	4412                	lw	s0,4(sp)
	light_status = LIGHT_STATUS_ON_FULL;
10001360:	200027b7          	lui	a5,0x20002
10001364:	4705                	li	a4,1
10001366:	dae7a423          	sw	a4,-600(a5) # 20001da8 <light_status>
}
1000136a:	4482                	lw	s1,0(sp)
1000136c:	0131                	addi	sp,sp,12
1000136e:	8082                	ret

10001370 <dev_set_light_on_trg>:
 * @参数: 无
 * @返回: 无
 ************************************************************************************************/
void dev_set_light_on_trg(void)
{
	pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * app_param.duty) / 100 - 1);
10001370:	200007b7          	lui	a5,0x20000
10001374:	15c78793          	addi	a5,a5,348 # 2000015c <my_light_pwm>
10001378:	20002737          	lui	a4,0x20002
1000137c:	0007d583          	lhu	a1,0(a5)
10001380:	d4a74703          	lbu	a4,-694(a4) # 20001d4a <app_param+0x2>
10001384:	47c8                	lw	a0,12(a5)
{
10001386:	1171                	addi	sp,sp,-4
	pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * app_param.duty) / 100 - 1);
10001388:	02e585b3          	mul	a1,a1,a4
1000138c:	06400713          	li	a4,100
{
10001390:	c006                	sw	ra,0(sp)
	pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * app_param.duty) / 100 - 1);
10001392:	02e5c5b3          	div	a1,a1,a4
10001396:	15fd                	addi	a1,a1,-1
10001398:	05c2                	slli	a1,a1,0x10
1000139a:	81c1                	srli	a1,a1,0x10
1000139c:	71c010ef          	jal	10002ab8 <pwm_duty_set>
	light_status = LIGHT_STATUS_ON_TRG;
}
100013a0:	4082                	lw	ra,0(sp)
	light_status = LIGHT_STATUS_ON_TRG;
100013a2:	200027b7          	lui	a5,0x20002
100013a6:	4709                	li	a4,2
100013a8:	dae7a423          	sw	a4,-600(a5) # 20001da8 <light_status>
}
100013ac:	0111                	addi	sp,sp,4
100013ae:	8082                	ret

100013b0 <dev_set_light_on_dim>:
 * @参数: 无
 * @返回: 无
 ************************************************************************************************/
void dev_set_light_on_dim(void)
{
	pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * app_param.dim_duty) / 100);
100013b0:	200007b7          	lui	a5,0x20000
100013b4:	15c78793          	addi	a5,a5,348 # 2000015c <my_light_pwm>
100013b8:	20002737          	lui	a4,0x20002
100013bc:	0007d583          	lhu	a1,0(a5)
100013c0:	d4b74703          	lbu	a4,-693(a4) # 20001d4b <app_param+0x3>
100013c4:	47c8                	lw	a0,12(a5)
{
100013c6:	1171                	addi	sp,sp,-4
	pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * app_param.dim_duty) / 100);
100013c8:	02e585b3          	mul	a1,a1,a4
100013cc:	06400713          	li	a4,100
{
100013d0:	c006                	sw	ra,0(sp)
	pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * app_param.dim_duty) / 100);
100013d2:	02e5c5b3          	div	a1,a1,a4
100013d6:	05c2                	slli	a1,a1,0x10
100013d8:	81c1                	srli	a1,a1,0x10
100013da:	6de010ef          	jal	10002ab8 <pwm_duty_set>
	light_status = LIGHT_STATUS_ON_DIM;
}
100013de:	4082                	lw	ra,0(sp)
	light_status = LIGHT_STATUS_ON_DIM;
100013e0:	200027b7          	lui	a5,0x20002
100013e4:	470d                	li	a4,3
100013e6:	dae7a423          	sw	a4,-600(a5) # 20001da8 <light_status>
}
100013ea:	0111                	addi	sp,sp,4
100013ec:	8082                	ret

100013ee <dev_set_light_off>:
 * @参数: 无
 * @返回: 无
 ************************************************************************************************/
void dev_set_light_off(void)
{
	pwm_duty_set(my_light_pwm.pwm_CH, 0);
100013ee:	200007b7          	lui	a5,0x20000
100013f2:	15c78793          	addi	a5,a5,348 # 2000015c <my_light_pwm>
100013f6:	47c8                	lw	a0,12(a5)
{
100013f8:	1171                	addi	sp,sp,-4
	pwm_duty_set(my_light_pwm.pwm_CH, 0);
100013fa:	4581                	li	a1,0
{
100013fc:	c006                	sw	ra,0(sp)
	pwm_duty_set(my_light_pwm.pwm_CH, 0);
100013fe:	6ba010ef          	jal	10002ab8 <pwm_duty_set>
	light_status = LIGHT_STATUS_OFF;
}
10001402:	4082                	lw	ra,0(sp)
	light_status = LIGHT_STATUS_OFF;
10001404:	200027b7          	lui	a5,0x20002
10001408:	da07a423          	sw	zero,-600(a5) # 20001da8 <light_status>
}
1000140c:	0111                	addi	sp,sp,4
1000140e:	8082                	ret

10001410 <dev_get_light_status>:

light_status_t dev_get_light_status(void)
{
	return light_status;
}
10001410:	200027b7          	lui	a5,0x20002
10001414:	da87a503          	lw	a0,-600(a5) # 20001da8 <light_status>
10001418:	8082                	ret

1000141a <dev_light_ficker_dim>:
	dev_light_ficker_dim();
}

// 在一阶和二阶亮度之间的闪烁函数
void dev_light_ficker_dim(void)
{
1000141a:	1141                	addi	sp,sp,-16
1000141c:	c422                	sw	s0,8(sp)
	blink.remain--;
1000141e:	20002437          	lui	s0,0x20002
{
10001422:	c606                	sw	ra,12(sp)
10001424:	c226                	sw	s1,4(sp)
	blink.remain--;
10001426:	d9c40413          	addi	s0,s0,-612 # 20001d9c <blink>
1000142a:	00144783          	lbu	a5,1(s0)
1000142e:	17fd                	addi	a5,a5,-1
10001430:	0ff7f793          	zext.b	a5,a5
10001434:	00f400a3          	sb	a5,1(s0)
	if (!blink.remain)		// 如果闪烁次数完毕，置为目标状态
10001438:	eb95                	bnez	a5,1000146c <dev_light_ficker_dim+0x52>
	{
		switch (blink.last_staus) {
1000143a:	405c                	lw	a5,4(s0)
1000143c:	4709                	li	a4,2
1000143e:	02e78363          	beq	a5,a4,10001464 <dev_light_ficker_dim+0x4a>
10001442:	00f76563          	bltu	a4,a5,1000144c <dev_light_ficker_dim+0x32>
10001446:	ef89                	bnez	a5,10001460 <dev_light_ficker_dim+0x46>
				break;
			case LIGHT_STATUS_ON_DIM:
				dev_set_light_on_dim();
				break;
			case LIGHT_STATUS_OFF:
				dev_set_light_off();
10001448:	375d                	jal	100013ee <dev_set_light_off>
				break;
1000144a:	a021                	j	10001452 <dev_light_ficker_dim+0x38>
		switch (blink.last_staus) {
1000144c:	470d                	li	a4,3
1000144e:	00e78d63          	beq	a5,a4,10001468 <dev_light_ficker_dim+0x4e>
			default:
				break;
		}
		blink.active = 0;
10001452:	00040023          	sb	zero,0(s0)
			pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * param_get_dim_duty()) / 100);
		} else {
			pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * param_get_duty()) / 100);
		}
	}
}
10001456:	40b2                	lw	ra,12(sp)
10001458:	4422                	lw	s0,8(sp)
1000145a:	4492                	lw	s1,4(sp)
1000145c:	0141                	addi	sp,sp,16
1000145e:	8082                	ret
				dev_set_light_on_full();
10001460:	35f1                	jal	1000132c <dev_set_light_on_full>
				break;
10001462:	bfc5                	j	10001452 <dev_light_ficker_dim+0x38>
				dev_set_light_on_trg();
10001464:	3731                	jal	10001370 <dev_set_light_on_trg>
				break;
10001466:	b7f5                	j	10001452 <dev_light_ficker_dim+0x38>
				dev_set_light_on_dim();
10001468:	37a1                	jal	100013b0 <dev_set_light_on_dim>
				break;
1000146a:	b7e5                	j	10001452 <dev_light_ficker_dim+0x38>
			pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * param_get_dim_duty()) / 100);
1000146c:	200007b7          	lui	a5,0x20000
10001470:	15c78793          	addi	a5,a5,348 # 2000015c <my_light_pwm>
10001474:	47d8                	lw	a4,12(a5)
10001476:	0007d483          	lhu	s1,0(a5)
		if ((blink.phase_on == LIGHT_STATUS_ON_FULL) || (blink.phase_on == LIGHT_STATUS_ON_TRG))
1000147a:	00244783          	lbu	a5,2(s0)
			pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * param_get_dim_duty()) / 100);
1000147e:	c03a                	sw	a4,0(sp)
		if ((blink.phase_on == LIGHT_STATUS_ON_FULL) || (blink.phase_on == LIGHT_STATUS_ON_TRG))
10001480:	4705                	li	a4,1
10001482:	17fd                	addi	a5,a5,-1
10001484:	0ff7f793          	zext.b	a5,a5
10001488:	06400413          	li	s0,100
1000148c:	02f76063          	bltu	a4,a5,100014ac <dev_light_ficker_dim+0x92>
			pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * param_get_dim_duty()) / 100);
10001490:	30b5                	jal	10000cfc <param_get_dim_duty>
			pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * param_get_duty()) / 100);
10001492:	029505b3          	mul	a1,a0,s1
}
10001496:	40b2                	lw	ra,12(sp)
			pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * param_get_duty()) / 100);
10001498:	4502                	lw	a0,0(sp)
}
1000149a:	4492                	lw	s1,4(sp)
			pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * param_get_duty()) / 100);
1000149c:	0285c5b3          	div	a1,a1,s0
}
100014a0:	4422                	lw	s0,8(sp)
100014a2:	0141                	addi	sp,sp,16
			pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * param_get_duty()) / 100);
100014a4:	05c2                	slli	a1,a1,0x10
100014a6:	81c1                	srli	a1,a1,0x10
100014a8:	6100106f          	j	10002ab8 <pwm_duty_set>
100014ac:	3099                	jal	10000cf2 <param_get_duty>
100014ae:	b7d5                	j	10001492 <dev_light_ficker_dim+0x78>

100014b0 <dev_light_ficker_start>:
	return light_status;
100014b0:	200026b7          	lui	a3,0x20002
	if ((dev_get_light_status() == LIGHT_STATUS_ON_FULL) || (dev_get_light_status() == LIGHT_STATUS_ON_TRG))	// 如果是亮灯时进行闪烁，闪烁的次数必须为双数
100014b4:	da86a703          	lw	a4,-600(a3) # 20001da8 <light_status>
    blink.last_staus = last_staus;
100014b8:	200027b7          	lui	a5,0x20002
100014bc:	d9c78793          	addi	a5,a5,-612 # 20001d9c <blink>
100014c0:	c3d0                	sw	a2,4(a5)
	if ((dev_get_light_status() == LIGHT_STATUS_ON_FULL) || (dev_get_light_status() == LIGHT_STATUS_ON_TRG))	// 如果是亮灯时进行闪烁，闪烁的次数必须为双数
100014c2:	177d                	addi	a4,a4,-1
100014c4:	4305                	li	t1,1
100014c6:	00e36563          	bltu	t1,a4,100014d0 <dev_light_ficker_start+0x20>
		blink.remain = flick_times + flick_times % 2; 
100014ca:	959a                	add	a1,a1,t1
100014cc:	0fe5f593          	andi	a1,a1,254
    blink.period_us = period_ms * 1000;
100014d0:	3e800713          	li	a4,1000
100014d4:	02e50533          	mul	a0,a0,a4
	if ((blink.last_staus == LIGHT_STATUS_ON_FULL) || (blink.last_staus == LIGHT_STATUS_ON_TRG))
100014d8:	167d                	addi	a2,a2,-1
100014da:	00263613          	sltiu	a2,a2,2
    blink.active = 1;
100014de:	4705                	li	a4,1
100014e0:	00b780a3          	sb	a1,1(a5)
	if ((blink.last_staus == LIGHT_STATUS_ON_FULL) || (blink.last_staus == LIGHT_STATUS_ON_TRG))
100014e4:	00c78123          	sb	a2,2(a5)
    blink.active = 1;
100014e8:	00e78023          	sb	a4,0(a5)
    blink.period_us = period_ms * 1000;
100014ec:	c788                	sw	a0,8(a5)
    light_status = LIGHT_STATUS_FILCK;
100014ee:	4791                	li	a5,4
100014f0:	daf6a423          	sw	a5,-600(a3)
	dev_light_ficker_dim();
100014f4:	b71d                	j	1000141a <dev_light_ficker_dim>

100014f6 <light_avg_filter>:

// 4点滑动均值滤波
static uint32_t light_avg_filter(uint32_t raw_val)
{
    uint32_t sum = 0;
    light_avg_buf[light_avg_idx++] = raw_val;
100014f6:	20002637          	lui	a2,0x20002
100014fa:	dac64703          	lbu	a4,-596(a2) # 20001dac <light_avg_idx>
100014fe:	200027b7          	lui	a5,0x20002
10001502:	db078793          	addi	a5,a5,-592 # 20001db0 <light_avg_buf>
10001506:	00271693          	slli	a3,a4,0x2
1000150a:	96be                	add	a3,a3,a5
1000150c:	0705                	addi	a4,a4,1
1000150e:	c288                	sw	a0,0(a3)
    light_avg_idx %= LIGHT_AVG_WIN;
10001510:	8b0d                	andi	a4,a4,3
    
    for(uint8_t i = 0; i < LIGHT_AVG_WIN; i++)
    {
        sum += light_avg_buf[i];
10001512:	4388                	lw	a0,0(a5)
    light_avg_idx %= LIGHT_AVG_WIN;
10001514:	dae60623          	sb	a4,-596(a2)
        sum += light_avg_buf[i];
10001518:	43d8                	lw	a4,4(a5)
1000151a:	953a                	add	a0,a0,a4
1000151c:	4798                	lw	a4,8(a5)
1000151e:	47dc                	lw	a5,12(a5)
10001520:	953a                	add	a0,a0,a4
10001522:	953e                	add	a0,a0,a5
    }
    return sum / LIGHT_AVG_WIN;
}
10001524:	8109                	srli	a0,a0,0x2
10001526:	8082                	ret

10001528 <dev_ls_init>:
	gpadc_channel_Init(LS_CHANNEL);
10001528:	4511                	li	a0,4
1000152a:	0d80106f          	j	10002602 <gpadc_channel_Init>

1000152e <dev_get_ls_status>:
}
1000152e:	200027b7          	lui	a5,0x20002
10001532:	dc87a503          	lw	a0,-568(a5) # 20001dc8 <current_status>
10001536:	8082                	ret

10001538 <light_sample_filter>:

uint8_t is_gpadc_ilde(void);
void set_gpadc_idle(void);
uint32_t light_sample_filter(void)
{
10001538:	1151                	addi	sp,sp,-12
1000153a:	c026                	sw	s1,0(sp)
1000153c:	c406                	sw	ra,8(sp)
1000153e:	c222                	sw	s0,4(sp)
	uint8_t gpadc_busy_flag = is_gpadc_ilde();
10001540:	250030ef          	jal	10004790 <is_gpadc_ilde>
	
	if (gpadc_busy_flag)
10001544:	200024b7          	lui	s1,0x20002
10001548:	cd25                	beqz	a0,100015c0 <light_sample_filter+0x88>
	{
		uint32_t curr_raw = gpadc_get_sample(LS_CHANNEL);
1000154a:	4511                	li	a0,4
1000154c:	71f000ef          	jal	1000246a <gpadc_get_sample>
10001550:	842a                	mv	s0,a0
		set_gpadc_idle();
10001552:	24e030ef          	jal	100047a0 <set_gpadc_idle>
		
		uint32_t last = light_last_valid;
10001556:	dc44a603          	lw	a2,-572(s1) # 20001dc4 <light_last_valid>
		uint32_t curr;

		if(last == 0)
1000155a:	200025b7          	lui	a1,0x20002
1000155e:	ee09                	bnez	a2,10001578 <light_sample_filter+0x40>
		{
			light_last_valid = curr_raw;
			light_err_cnt = 0;
			// 写入均值窗口
			light_avg_filter(curr_raw);
10001560:	8522                	mv	a0,s0
			light_last_valid = curr_raw;
10001562:	dc84a223          	sw	s0,-572(s1)
			light_err_cnt = 0;
10001566:	dc058023          	sb	zero,-576(a1) # 20001dc0 <light_err_cnt>
			light_avg_filter(curr_raw);
1000156a:	3771                	jal	100014f6 <light_avg_filter>
		uint32_t out = light_avg_filter(curr);
		light_last_valid = out;
		return out;
	}
	return light_last_valid;
}
1000156c:	40a2                	lw	ra,8(sp)
1000156e:	8522                	mv	a0,s0
10001570:	4412                	lw	s0,4(sp)
10001572:	4482                	lw	s1,0(sp)
10001574:	0131                	addi	sp,sp,12
10001576:	8082                	ret
		uint32_t dynamic_thr = (last * LIGHT_JUMP_PERCENT) / 100;
10001578:	46f9                	li	a3,30
1000157a:	02d606b3          	mul	a3,a2,a3
1000157e:	06400793          	li	a5,100
10001582:	02f6d6b3          	divu	a3,a3,a5
		int32_t diff = (int32_t)curr_raw - (int32_t)last;
10001586:	40c407b3          	sub	a5,s0,a2
		if(diff < 0) diff = -diff;
1000158a:	41f7d713          	srai	a4,a5,0x1f
1000158e:	8fb9                	xor	a5,a5,a4
10001590:	40e78733          	sub	a4,a5,a4
10001594:	4781                	li	a5,0
		if((uint32_t)diff > dynamic_thr)
10001596:	00e6fb63          	bgeu	a3,a4,100015ac <light_sample_filter+0x74>
			light_err_cnt++;
1000159a:	dc05c783          	lbu	a5,-576(a1)
			if(light_err_cnt >= LIGHT_ERR_MAX_CNT)
1000159e:	470d                	li	a4,3
			light_err_cnt++;
100015a0:	0785                	addi	a5,a5,1
100015a2:	0ff7f793          	zext.b	a5,a5
			if(light_err_cnt >= LIGHT_ERR_MAX_CNT)
100015a6:	00f76b63          	bltu	a4,a5,100015bc <light_sample_filter+0x84>
				curr = last;
100015aa:	8432                	mv	s0,a2
		uint32_t out = light_avg_filter(curr);
100015ac:	8522                	mv	a0,s0
			light_err_cnt++;
100015ae:	dcf58023          	sb	a5,-576(a1)
		uint32_t out = light_avg_filter(curr);
100015b2:	3791                	jal	100014f6 <light_avg_filter>
100015b4:	842a                	mv	s0,a0
		light_last_valid = out;
100015b6:	dca4a223          	sw	a0,-572(s1)
		return out;
100015ba:	bf4d                	j	1000156c <light_sample_filter+0x34>
100015bc:	4781                	li	a5,0
100015be:	b7fd                	j	100015ac <light_sample_filter+0x74>
	return light_last_valid;
100015c0:	dc44a403          	lw	s0,-572(s1)
100015c4:	b765                	j	1000156c <light_sample_filter+0x34>

100015c6 <dev_ls_detect>:
{
100015c6:	1161                	addi	sp,sp,-8
100015c8:	c206                	sw	ra,4(sp)
100015ca:	c022                	sw	s0,0(sp)
		uint16_t ls_val = light_sample_filter();
100015cc:	37b5                	jal	10001538 <light_sample_filter>
100015ce:	842a                	mv	s0,a0
		if (ls_val >= param_get_light_threshold())
100015d0:	f0cff0ef          	jal	10000cdc <param_get_light_threshold>
		if (new_status != current_status)
100015d4:	200027b7          	lui	a5,0x20002
		if (ls_val >= param_get_light_threshold())
100015d8:	0442                	slli	s0,s0,0x10
		if (new_status != current_status)
100015da:	dc87a703          	lw	a4,-568(a5) # 20001dc8 <current_status>
		if (ls_val >= param_get_light_threshold())
100015de:	8041                	srli	s0,s0,0x10
100015e0:	00a435b3          	sltu	a1,s0,a0
		if (new_status != current_status)
100015e4:	00b70a63          	beq	a4,a1,100015f8 <dev_ls_detect+0x32>
}
100015e8:	4402                	lw	s0,0(sp)
100015ea:	4092                	lw	ra,4(sp)
			current_status = new_status;
100015ec:	dcb7a423          	sw	a1,-568(a5)
			event_send(EVENT_LIGHT_SENSOR, current_status);
100015f0:	4511                	li	a0,4
}
100015f2:	0121                	addi	sp,sp,8
			event_send(EVENT_LIGHT_SENSOR, current_status);
100015f4:	f1bfe06f          	j	1000050e <event_send>
}
100015f8:	4092                	lw	ra,4(sp)
100015fa:	4402                	lw	s0,0(sp)
100015fc:	0121                	addi	sp,sp,8
100015fe:	8082                	ret

10001600 <df1_iir_filter>:
                 Finally, the result is saturated to 1.15 format.
*/
//----------------------------------------------------------------------------------------
//----------------------------------------------------------------------------------------
void df1_iir_filter(df1_inst_t * S, long * pSrc, long * pDst)
{
10001600:	fdc10113          	addi	sp,sp,-36
10001604:	ce22                	sw	s0,28(sp)
10001606:	cc26                	sw	s1,24(sp)
10001608:	d006                	sw	ra,32(sp)
    long *pOut = pDst;                            /* Destination pointer */
    long b0, b1, b2, a1, a2;                      /* Filter coefficients */
    long Xn1, Xn2, Yn1, Yn2;                      /* Filter state variables */
    long Xn;                                      /* temporary input */
    int64_t acc;                                  /* Accumulator */
    int32_t shift = (15 - (int32_t)S->postShift); /* Post shift */
1000160a:	00c54783          	lbu	a5,12(a0)
1000160e:	46bd                	li	a3,15
10001610:	4140                	lw	s0,4(a0)
10001612:	40f687b3          	sub	a5,a3,a5
10001616:	4504                	lw	s1,8(a0)
    long *pState = S->pState;                     /* State pointer */
    const long *pCoeffs = S->pCoeffs;             /* Coefficient pointer */
    uint32_t stage = (uint32_t)S->numStages;      /* Stage loop counter */
10001618:	00054683          	lbu	a3,0(a0)
{
1000161c:	8732                	mv	a4,a2
    int32_t shift = (15 - (int32_t)S->postShift); /* Post shift */
1000161e:	c23e                	sw	a5,4(sp)
					 /* The variables acc holds the output value that is computed:
					  *    acc =  b0 * x[n] + b1 * x[n-1] + b2 * x[n-2] + a1 * y[n-1] + a2 * y[n-2]
					  */
          
			      /* Read the input */
            Xn = *pIn++;
10001620:	0005a283          	lw	t0,0(a1)
					  Xn1 = pState[0];
10001624:	00042303          	lw	t1,0(s0)

            /* acc =  b0 * x[n] + b1 * x[n-1] + b2 * x[n-2] + a1 * y[n-1] + a2 * y[n-2] */
            /* acc =  b0 * x[n] */
            acc = (int32_t) b0 *Xn;
10001628:	4088                	lw	a0,0(s1)

            /* acc +=  b1 * x[n-1] */
            acc += (int32_t) b1 *Xn1;
1000162a:	40d0                	lw	a2,4(s1)
					  Yn1 = pState[2];
1000162c:	441c                	lw	a5,8(s0)
            acc = (int32_t) b0 *Xn;
1000162e:	02a28533          	mul	a0,t0,a0
10001632:	ca3a                	sw	a4,20(sp)
					  Yn1 = pState[2];
10001634:	c03e                	sw	a5,0(sp)
            /* acc +=  b[2] * x[n-2] */
            acc += (int32_t) b2 *Xn2;
            /* acc +=  a1 * y[n-1] */
            acc += (int32_t) a1 *Yn1;
10001636:	4702                	lw	a4,0(sp)
10001638:	c836                	sw	a3,16(sp)
            acc = (int32_t) b0 *Xn;
1000163a:	c616                	sw	t0,12(sp)
            acc += (int32_t) b1 *Xn1;
1000163c:	c41a                	sw	t1,8(sp)
1000163e:	02c30633          	mul	a2,t1,a2
            acc = (int32_t) b0 *Xn;
10001642:	41f55593          	srai	a1,a0,0x1f
            acc += (int32_t) b1 *Xn1;
10001646:	41f65793          	srai	a5,a2,0x1f
1000164a:	9532                	add	a0,a0,a2
1000164c:	97ae                	add	a5,a5,a1
1000164e:	00c53633          	sltu	a2,a0,a2
10001652:	963e                	add	a2,a2,a5
            acc += (int32_t) b2 *Xn2;
10001654:	404c                	lw	a1,4(s0)
10001656:	449c                	lw	a5,8(s1)
10001658:	02b787b3          	mul	a5,a5,a1
1000165c:	41f7d593          	srai	a1,a5,0x1f
10001660:	95b2                	add	a1,a1,a2
            acc += (int32_t) a1 *Yn1;
10001662:	44d0                	lw	a2,12(s1)
            acc += (int32_t) b2 *Xn2;
10001664:	953e                	add	a0,a0,a5
10001666:	00f537b3          	sltu	a5,a0,a5
            acc += (int32_t) a1 *Yn1;
1000166a:	02c70633          	mul	a2,a4,a2
            acc += (int32_t) b2 *Xn2;
1000166e:	97ae                	add	a5,a5,a1
            acc += (int32_t) a1 *Yn1;
10001670:	9532                	add	a0,a0,a2
10001672:	41f65593          	srai	a1,a2,0x1f
10001676:	95be                	add	a1,a1,a5
10001678:	00c53633          	sltu	a2,a0,a2
1000167c:	962e                	add	a2,a2,a1
            /* acc +=  a2 * y[n-2] */
            acc += (int32_t) a2 *Yn2;
1000167e:	489c                	lw	a5,16(s1)
10001680:	444c                	lw	a1,12(s0)
10001682:	02b787b3          	mul	a5,a5,a1
10001686:	41f7d593          	srai	a1,a5,0x1f
1000168a:	953e                	add	a0,a0,a5
1000168c:	95b2                	add	a1,a1,a2

            /* The result is converted to 1.31  */
            acc = acc >> shift;
1000168e:	4612                	lw	a2,4(sp)
            acc += (int32_t) a2 *Yn2;
10001690:	00f537b3          	sltu	a5,a0,a5
            acc = acc >> shift;
10001694:	95be                	add	a1,a1,a5
10001696:	1c6030ef          	jal	1000485c <__ashrdi3>
            acc = acc > MAX_SATURATION_NUM ? MAX_SATURATION_NUM : acc;
1000169a:	4322                	lw	t1,8(sp)
1000169c:	42b2                	lw	t0,12(sp)
1000169e:	46c2                	lw	a3,16(sp)
100016a0:	4752                	lw	a4,20(sp)
100016a2:	63a1                	lui	t2,0x8
100016a4:	00b04563          	bgtz	a1,100016ae <df1_iir_filter+0xae>
100016a8:	e591                	bnez	a1,100016b4 <df1_iir_filter+0xb4>
100016aa:	00756563          	bltu	a0,t2,100016b4 <df1_iir_filter+0xb4>
100016ae:	67a1                	lui	a5,0x8
100016b0:	fff78513          	addi	a0,a5,-1 # 7fff <__RAM_SIZE+0x3fff>

            /*  Store the updated state variables back into the pState array */
            *pState++ = Xn1;
            *pState++ = Xn2;
            *pState++ = Yn1;
            *pState++ = Yn2;
100016b4:	4782                	lw	a5,0(sp)
            *pOut++ = (long)acc;
100016b6:	c308                	sw	a0,0(a4)
            *pState++ = Xn1;
100016b8:	00542023          	sw	t0,0(s0)
            *pState++ = Xn2;
100016bc:	00642223          	sw	t1,4(s0)
            *pState++ = Yn1;
100016c0:	c408                	sw	a0,8(s0)
            *pState++ = Yn2;
100016c2:	c45c                	sw	a5,12(s0)

       } while (--stage);
100016c4:	16fd                	addi	a3,a3,-1
100016c6:	0441                	addi	s0,s0,16
100016c8:	04d1                	addi	s1,s1,20
100016ca:	e699                	bnez	a3,100016d8 <df1_iir_filter+0xd8>
}
100016cc:	5082                	lw	ra,32(sp)
100016ce:	4472                	lw	s0,28(sp)
100016d0:	44e2                	lw	s1,24(sp)
100016d2:	02410113          	addi	sp,sp,36
100016d6:	8082                	ret
            pIn = pDst;
100016d8:	85ba                	mv	a1,a4
100016da:	b799                	j	10001620 <df1_iir_filter+0x20>

100016dc <dev_set_radar_data_update>:
	th_iir = radar_sensitivity;
}

void dev_set_radar_data_update(uint32_t level)
{
	switch (level) {
100016dc:	200007b7          	lui	a5,0x20000
100016e0:	cd01                	beqz	a0,100016f8 <dev_set_radar_data_update+0x1c>
100016e2:	4705                	li	a4,1
100016e4:	00e50f63          	beq	a0,a4,10001702 <dev_set_radar_data_update+0x26>
			sum1_num = 8;
			break;
		default:
			break;
	}
	log_printf("sum1_num:%d\n", sum1_num);
100016e8:	1f07a583          	lw	a1,496(a5) # 200001f0 <sum1_num>
100016ec:	10005537          	lui	a0,0x10005
100016f0:	9c850513          	addi	a0,a0,-1592 # 100049c8 <memset+0x128>
100016f4:	1110106f          	j	10003004 <log_printf>
			sum1_num = 32;
100016f8:	02000713          	li	a4,32
			sum1_num = 8;
100016fc:	1ee7a823          	sw	a4,496(a5)
			break;
10001700:	b7e5                	j	100016e8 <dev_set_radar_data_update+0xc>
			sum1_num = 8;
10001702:	4721                	li	a4,8
10001704:	bfe5                	j	100016fc <dev_set_radar_data_update+0x20>

10001706 <AT10L4LDB_RANDOM_VCO_SET>:
  * @param  无                                                                      *
  * @retval 无                                                                      *
  *         I2C_ADDR : 0x50 (写数)    0x51 (读数)                                   *
*************************************************************************************/
void AT10L4LDB_RANDOM_VCO_SET (void)
{
10001706:	1161                	addi	sp,sp,-8
		unsigned char VCO = 0;
		unsigned char R0b = 0, R0c = 0;

		//config adc for random f0
		dev_sim_i2c_write_reg(0x08, 0x03); // adc out, filter_en_dr=1, filter_en_reg=1
10001708:	458d                	li	a1,3
1000170a:	4521                	li	a0,8
{
1000170c:	c206                	sw	ra,4(sp)
1000170e:	c022                	sw	s0,0(sp)
		dev_sim_i2c_write_reg(0x08, 0x03); // adc out, filter_en_dr=1, filter_en_reg=1
10001710:	803ff0ef          	jal	10000f12 <dev_sim_i2c_write_reg>
		dev_sim_i2c_write_reg(0x09, 0x1d); // fifo_format=1(fifo_empty), fifo_auto_clr=0, fifo_en = 1
10001714:	45f5                	li	a1,29
10001716:	4525                	li	a0,9
10001718:	ffaff0ef          	jal	10000f12 <dev_sim_i2c_write_reg>
	
		//soft Reset
		dev_sim_i2c_write_reg(0x00, 0x00);
1000171c:	4581                	li	a1,0
1000171e:	4501                	li	a0,0
10001720:	ff2ff0ef          	jal	10000f12 <dev_sim_i2c_write_reg>
		dev_sim_i2c_write_reg(0x00, 0x01);	
10001724:	4585                	li	a1,1
10001726:	4501                	li	a0,0
10001728:	feaff0ef          	jal	10000f12 <dev_sim_i2c_write_reg>
		DELAY_MS(100);    //delayms(1000);//delay 100ms
1000172c:	06400513          	li	a0,100
10001730:	2d49                	jal	10001dc2 <clkcal_delayms>
				VCO = ((R0b-0x80)>>1) & 0xFF;
		}
		
		VCO = (VCO << 8) | (R0c & 0xFF);
#else
		VCO = (unsigned char )(if_adc12b);
10001732:	200027b7          	lui	a5,0x20002
10001736:	e707c583          	lbu	a1,-400(a5) # 20001e70 <if_adc12b>
		if(VCO < VCO_START)  VCO *= 3;
1000173a:	04600793          	li	a5,70
1000173e:	00b7e763          	bltu	a5,a1,1000174c <AT10L4LDB_RANDOM_VCO_SET+0x46>
10001742:	478d                	li	a5,3
10001744:	02f585b3          	mul	a1,a1,a5
10001748:	0ff5f593          	zext.b	a1,a1
#endif
		
		//printf ("\r\nRANDOM_VCO:%hd\r\n", VCO);		
		VCO = VCO_START + (VCO % (VCO_END - VCO_START + 1));
1000174c:	05100793          	li	a5,81
10001750:	02f5f5b3          	remu	a1,a1,a5
		R0c |= ((VCO & 0x07) << 3);
	
//		printf ("\r\nRANDOM_VCO:%hd\r\n", VCO + 256);
	
		//reconfig freq
		dev_sim_i2c_write_reg(0x67,0x28);	//频率由寄存器配置
10001754:	06700513          	li	a0,103
		VCO = VCO_START + (VCO % (VCO_END - VCO_START + 1));
10001758:	04758413          	addi	s0,a1,71
		dev_sim_i2c_write_reg(0x67,0x28);	//频率由寄存器配置
1000175c:	02800593          	li	a1,40
10001760:	fb2ff0ef          	jal	10000f12 <dev_sim_i2c_write_reg>
		R0c |= ((VCO & 0x07) << 3);
10001764:	00341593          	slli	a1,s0,0x3
		R0c = 0x40 | ((VCO >> 3) & 0x07);	//频率控制在5870/10.980以下
10001768:	00345793          	srli	a5,s0,0x3
		R0c |= ((VCO & 0x07) << 3);
1000176c:	8b9d                	andi	a5,a5,7
1000176e:	0385f593          	andi	a1,a1,56
10001772:	8ddd                	or	a1,a1,a5
		dev_sim_i2c_write_reg(0x63, R0c);
10001774:	0405e593          	ori	a1,a1,64
10001778:	06300513          	li	a0,99
1000177c:	f96ff0ef          	jal	10000f12 <dev_sim_i2c_write_reg>
		R0b = 0x9C | (VCO >> 6);
10001780:	00645593          	srli	a1,s0,0x6
		dev_sim_i2c_write_reg(0x64, R0b);	
10001784:	09c5e593          	ori	a1,a1,156
10001788:	06400513          	li	a0,100
1000178c:	f86ff0ef          	jal	10000f12 <dev_sim_i2c_write_reg>
	
		//reconfig adc
		dev_sim_i2c_write_reg(0x08, 0x00); // IIR out,  filter_en_dr=1, filter_en_reg=1
10001790:	4581                	li	a1,0
10001792:	4521                	li	a0,8
10001794:	f7eff0ef          	jal	10000f12 <dev_sim_i2c_write_reg>
		dev_sim_i2c_write_reg(0x09, 0x04); // fifo_format=1(fifo_empty), fifo_auto_clr=0, fifo_en = 1
	
	  //soft Reset
	  //AT5815_WriteOneByte(0x00,0x00);
	  //AT5815_WriteOneByte(0x00,0x01);
}
10001798:	4402                	lw	s0,0(sp)
1000179a:	4092                	lw	ra,4(sp)
		dev_sim_i2c_write_reg(0x09, 0x04); // fifo_format=1(fifo_empty), fifo_auto_clr=0, fifo_en = 1
1000179c:	4591                	li	a1,4
1000179e:	4525                	li	a0,9
}
100017a0:	0121                	addi	sp,sp,8
		dev_sim_i2c_write_reg(0x09, 0x04); // fifo_format=1(fifo_empty), fifo_auto_clr=0, fifo_en = 1
100017a2:	f70ff06f          	j	10000f12 <dev_sim_i2c_write_reg>

100017a6 <AT10L4LDB_InItial>:
{
100017a6:	1171                	addi	sp,sp,-4
	  dev_sim_i2c_write_reg(0x00,0x00);   //复位
100017a8:	4581                	li	a1,0
100017aa:	4501                	li	a0,0
{
100017ac:	c006                	sw	ra,0(sp)
	  dev_sim_i2c_write_reg(0x00,0x00);   //复位
100017ae:	f64ff0ef          	jal	10000f12 <dev_sim_i2c_write_reg>
	  dev_sim_i2c_write_reg(0x00,0x01);   //
100017b2:	4585                	li	a1,1
100017b4:	4501                	li	a0,0
100017b6:	f5cff0ef          	jal	10000f12 <dev_sim_i2c_write_reg>
	  dev_sim_i2c_write_reg(0x37,0x3f);   //bit5~0,值越大发射功率越大
100017ba:	03f00593          	li	a1,63
100017be:	03700513          	li	a0,55
100017c2:	f50ff0ef          	jal	10000f12 <dev_sim_i2c_write_reg>
	  dev_sim_i2c_write_reg(0x55,0x14);   //bit7~0 = 0x0a，关闭ADC
100017c6:	45d1                	li	a1,20
100017c8:	05500513          	li	a0,85
100017cc:	f46ff0ef          	jal	10000f12 <dev_sim_i2c_write_reg>
	  dev_sim_i2c_write_reg(0x61,0x65);   //bit7~0 = 0x46, 关闭tia输出
100017d0:	06500593          	li	a1,101
100017d4:	06100513          	li	a0,97
100017d8:	f3aff0ef          	jal	10000f12 <dev_sim_i2c_write_reg>
	  dev_sim_i2c_write_reg(0x68,0x55);   //bit7~0 = 0xaa，关闭模拟电路
100017dc:	05500593          	li	a1,85
100017e0:	06800513          	li	a0,104
100017e4:	f2eff0ef          	jal	10000f12 <dev_sim_i2c_write_reg>
		dev_sim_i2c_write_reg(0x60,0x33);   //bit7~4 = 0000 - 1101，3db/step,值越大增益越小
100017e8:	03300593          	li	a1,51
100017ec:	06000513          	li	a0,96
100017f0:	f22ff0ef          	jal	10000f12 <dev_sim_i2c_write_reg>
		dev_sim_i2c_write_reg(0x69,0xbd);   //bit2~0 = 000 - 101, 6db/step,值越大增益越大
100017f4:	0bd00593          	li	a1,189
100017f8:	06900513          	li	a0,105
100017fc:	f16ff0ef          	jal	10000f12 <dev_sim_i2c_write_reg>
		dev_sim_i2c_write_reg(0x6c,0xD3);   //bit6 = 1,工作模式由寄存器配置；bit6 = 0,工作模式由burst_en pin配置；  光敏寄存器位置重复  
10001800:	0d300593          	li	a1,211
10001804:	06c00513          	li	a0,108
10001808:	f0aff0ef          	jal	10000f12 <dev_sim_i2c_write_reg>
		dev_sim_i2c_write_reg(0x6d,0xff);   //bit3 = 1,参数由寄存器调整；bit3 = 0,参数固定；
1000180c:	0ff00593          	li	a1,255
10001810:	06d00513          	li	a0,109
10001814:	efeff0ef          	jal	10000f12 <dev_sim_i2c_write_reg>
		dev_sim_i2c_write_reg(0x6e,0xA0);   //bit5 = 1,参数由寄存器调整；bit5 = 0,参数固定；
10001818:	0a000593          	li	a1,160
1000181c:	06e00513          	li	a0,110
10001820:	ef2ff0ef          	jal	10000f12 <dev_sim_i2c_write_reg>
		dev_sim_i2c_write_reg(0x67,0x2A);   //bit0 = 1,频率由校准值控制；bit0 = 0,频率由寄存器控制； 
10001824:	02a00593          	li	a1,42
10001828:	06700513          	li	a0,103
1000182c:	ee6ff0ef          	jal	10000f12 <dev_sim_i2c_write_reg>
		dev_sim_i2c_write_reg(0x63,0x08);   //0x63<3:0> = VCO<8:5> , 0x63<4> = VCO<1>
10001830:	45a1                	li	a1,8
10001832:	06300513          	li	a0,99
10001836:	edcff0ef          	jal	10000f12 <dev_sim_i2c_write_reg>
		dev_sim_i2c_write_reg(0x64,0x47);   //0x64<2:0> = VCO<4:2> 
1000183a:	04700593          	li	a1,71
1000183e:	06400513          	li	a0,100
10001842:	ed0ff0ef          	jal	10000f12 <dev_sim_i2c_write_reg>
		dev_sim_i2c_write_reg(0x62,0x98);   //0x63<7>   = VCO<0>
10001846:	09800593          	li	a1,152
1000184a:	06200513          	li	a0,98
1000184e:	ec4ff0ef          	jal	10000f12 <dev_sim_i2c_write_reg>
		DELAY_MS(10);
10001852:	4529                	li	a0,10
10001854:	23bd                	jal	10001dc2 <clkcal_delayms>
		AT10L4LDB_RANDOM_VCO_SET();          //该函数会执行10L4LDB soft Reset
10001856:	3d45                	jal	10001706 <AT10L4LDB_RANDOM_VCO_SET>
		dev_sim_i2c_write_reg(0x00,0x00);   //software reset
10001858:	4581                	li	a1,0
1000185a:	4501                	li	a0,0
1000185c:	eb6ff0ef          	jal	10000f12 <dev_sim_i2c_write_reg>
}
10001860:	4082                	lw	ra,0(sp)
		dev_sim_i2c_write_reg(0x00,0x01);   //
10001862:	4585                	li	a1,1
10001864:	4501                	li	a0,0
}
10001866:	0111                	addi	sp,sp,4
		dev_sim_i2c_write_reg(0x00,0x01);   //
10001868:	eaaff06f          	j	10000f12 <dev_sim_i2c_write_reg>

1000186c <dev_radar_timer_stop>:

void dev_radar_timer_stop(void)
{
1000186c:	1171                	addi	sp,sp,-4
	radar_timer_status = 0;
1000186e:	200027b7          	lui	a5,0x20002
{
10001872:	c006                	sw	ra,0(sp)
	radar_timer_status = 0;
10001874:	e8078c23          	sb	zero,-360(a5) # 20001e98 <radar_timer_status>
	radar_timer_stop_tick = hal_clock_get_system_tick();
10001878:	7a6010ef          	jal	1000301e <hal_clock_get_system_tick>
	timer_disable(TIMER1);
}
1000187c:	4082                	lw	ra,0(sp)
	radar_timer_stop_tick = hal_clock_get_system_tick();
1000187e:	200027b7          	lui	a5,0x20002
10001882:	e8a7aa23          	sw	a0,-364(a5) # 20001e94 <radar_timer_stop_tick>
	timer_disable(TIMER1);
10001886:	4505                	li	a0,1
}
10001888:	0111                	addi	sp,sp,4
	timer_disable(TIMER1);
1000188a:	6f50006f          	j	1000277e <timer_disable>

1000188e <dev_radar_timer_start>:

void dev_radar_timer_start(void)
{
	if (hal_clock_time_exceed(radar_timer_stop_tick, 200 * 1000))
1000188e:	200027b7          	lui	a5,0x20002
10001892:	e947a503          	lw	a0,-364(a5) # 20001e94 <radar_timer_stop_tick>
10001896:	00031637          	lui	a2,0x31
{
1000189a:	1171                	addi	sp,sp,-4
	if (hal_clock_time_exceed(radar_timer_stop_tick, 200 * 1000))
1000189c:	d4060613          	addi	a2,a2,-704 # 30d40 <__RAM_SIZE+0x2cd40>
100018a0:	4581                	li	a1,0
{
100018a2:	c006                	sw	ra,0(sp)
	if (hal_clock_time_exceed(radar_timer_stop_tick, 200 * 1000))
100018a4:	784010ef          	jal	10003028 <hal_clock_time_exceed>
100018a8:	c911                	beqz	a0,100018bc <dev_radar_timer_start+0x2e>
	{
		//log_printf("start\n");
		radar_timer_status = 1;
		timer_enable(TIMER1);
	}
}
100018aa:	4082                	lw	ra,0(sp)
		radar_timer_status = 1;
100018ac:	4505                	li	a0,1
100018ae:	200027b7          	lui	a5,0x20002
100018b2:	e8a78c23          	sb	a0,-360(a5) # 20001e98 <radar_timer_status>
}
100018b6:	0111                	addi	sp,sp,4
		timer_enable(TIMER1);
100018b8:	6af0006f          	j	10002766 <timer_enable>
}
100018bc:	4082                	lw	ra,0(sp)
100018be:	0111                	addi	sp,sp,4
100018c0:	8082                	ret

100018c2 <radar_adc_fifo_enqueue>:
	return radar_timer_status;
}

static uint8_t radar_adc_fifo_is_full(void)
{
    return ((radar_fifo_wr_idx + 1) % RADAR_ADC_LIST_LEN_MAX) == radar_fifo_rd_idx;
100018c2:	20002637          	lui	a2,0x20002
100018c6:	e9a64683          	lbu	a3,-358(a2) # 20001e9a <radar_fifo_wr_idx>
100018ca:	200027b7          	lui	a5,0x20002
100018ce:	e997c783          	lbu	a5,-359(a5) # 20001e99 <radar_fifo_rd_idx>
100018d2:	00168713          	addi	a4,a3,1
100018d6:	8b3d                	andi	a4,a4,15
    }
}

uint8_t radar_adc_fifo_enqueue(uint32_t adc_val)
{
    if(radar_adc_fifo_is_full())
100018d8:	00f70d63          	beq	a4,a5,100018f2 <radar_adc_fifo_enqueue+0x30>
    {
        return 1;
    }

    radar_adc_list[radar_fifo_wr_idx] = adc_val;
100018dc:	200027b7          	lui	a5,0x20002
100018e0:	068a                	slli	a3,a3,0x2
100018e2:	e9c78793          	addi	a5,a5,-356 # 20001e9c <radar_adc_list>
100018e6:	97b6                	add	a5,a5,a3
100018e8:	c388                	sw	a0,0(a5)
    radar_fifo_wr_idx = (radar_fifo_wr_idx + 1) % RADAR_ADC_LIST_LEN_MAX;
100018ea:	e8e60d23          	sb	a4,-358(a2)
100018ee:	4501                	li	a0,0
100018f0:	8082                	ret
        return 1;
100018f2:	4505                	li	a0,1
    return 0;
}
100018f4:	8082                	ret

100018f6 <set_radar_flag_true>:
{
100018f6:	1161                	addi	sp,sp,-8
100018f8:	c206                	sw	ra,4(sp)
100018fa:	c022                	sw	s0,0(sp)
		uint8_t gpadc_busy_flag = is_gpadc_ilde();
100018fc:	695020ef          	jal	10004790 <is_gpadc_ilde>
		if (gpadc_busy_flag)
10001900:	cd31                	beqz	a0,1000195c <set_radar_flag_true+0x66>
			gpadc_channel_Init(RADAR_CHANNAL);
10001902:	4505                	li	a0,1
10001904:	4ff000ef          	jal	10002602 <gpadc_channel_Init>
			adc_t = gpadc_get_sample(RADAR_CHANNAL);
10001908:	4505                	li	a0,1
1000190a:	361000ef          	jal	1000246a <gpadc_get_sample>
1000190e:	842a                	mv	s0,a0
			set_gpadc_idle();
10001910:	691020ef          	jal	100047a0 <set_gpadc_idle>
			if ((adc_t > 900) || (adc_t < 700))
10001914:	d4440793          	addi	a5,s0,-700
10001918:	07c2                	slli	a5,a5,0x10
1000191a:	83c1                	srli	a5,a5,0x10
1000191c:	0c800713          	li	a4,200
10001920:	02f77163          	bgeu	a4,a5,10001942 <set_radar_flag_true+0x4c>
				log_printf("radar_adc:%d\n", adc_t);
10001924:	10005537          	lui	a0,0x10005
10001928:	85a2                	mv	a1,s0
1000192a:	9d850513          	addi	a0,a0,-1576 # 100049d8 <memset+0x138>
1000192e:	6d6010ef          	jal	10003004 <log_printf>
	while (!((adc_t >= 30) && (adc_t <= 2000)))
10001932:	fe240793          	addi	a5,s0,-30
10001936:	07c2                	slli	a5,a5,0x10
10001938:	83c1                	srli	a5,a5,0x10
1000193a:	7b200713          	li	a4,1970
1000193e:	00f76f63          	bltu	a4,a5,1000195c <set_radar_flag_true+0x66>
	adc_count++;
10001942:	20002737          	lui	a4,0x20002
10001946:	dcc75783          	lhu	a5,-564(a4) # 20001dcc <adc_count>
	radar_adc_fifo_enqueue(adc_t << 3);
1000194a:	00341513          	slli	a0,s0,0x3
}
1000194e:	4402                	lw	s0,0(sp)
10001950:	4092                	lw	ra,4(sp)
	adc_count++;
10001952:	0785                	addi	a5,a5,1
10001954:	dcf71623          	sh	a5,-564(a4)
}
10001958:	0121                	addi	sp,sp,8
	radar_adc_fifo_enqueue(adc_t << 3);
1000195a:	b7a5                	j	100018c2 <radar_adc_fifo_enqueue>
}
1000195c:	4092                	lw	ra,4(sp)
1000195e:	4402                	lw	s0,0(sp)
10001960:	0121                	addi	sp,sp,8
10001962:	8082                	ret

10001964 <radar_adc_fifo_dequeue>:
    return (radar_fifo_wr_idx == radar_fifo_rd_idx);
10001964:	200026b7          	lui	a3,0x20002
10001968:	20002737          	lui	a4,0x20002
1000196c:	e996c783          	lbu	a5,-359(a3) # 20001e99 <radar_fifo_rd_idx>

uint8_t radar_adc_fifo_dequeue(uint32_t *p_val)
{
    if(radar_adc_fifo_is_empty())
10001970:	e9a74703          	lbu	a4,-358(a4) # 20001e9a <radar_fifo_wr_idx>
10001974:	02f70163          	beq	a4,a5,10001996 <radar_adc_fifo_dequeue+0x32>
    {
        return 1;
    }

    *p_val = radar_adc_list[radar_fifo_rd_idx];
10001978:	20002737          	lui	a4,0x20002
1000197c:	00279613          	slli	a2,a5,0x2
10001980:	e9c70713          	addi	a4,a4,-356 # 20001e9c <radar_adc_list>
10001984:	9732                	add	a4,a4,a2
10001986:	4318                	lw	a4,0(a4)
    radar_fifo_rd_idx = (radar_fifo_rd_idx + 1) % RADAR_ADC_LIST_LEN_MAX;
10001988:	0785                	addi	a5,a5,1
1000198a:	8bbd                	andi	a5,a5,15
    *p_val = radar_adc_list[radar_fifo_rd_idx];
1000198c:	c118                	sw	a4,0(a0)
    radar_fifo_rd_idx = (radar_fifo_rd_idx + 1) % RADAR_ADC_LIST_LEN_MAX;
1000198e:	e8f68ca3          	sb	a5,-359(a3)
10001992:	4501                	li	a0,0
10001994:	8082                	ret
        return 1;
10001996:	4505                	li	a0,1
    return 0;
}
10001998:	8082                	ret

1000199a <dev_radar_process>:
	return radar_timer_status;
1000199a:	200027b7          	lui	a5,0x20002
	if (!dev_get_radar_timer_status())
1000199e:	e987c783          	lbu	a5,-360(a5) # 20001e98 <radar_timer_status>
{
100019a2:	1141                	addi	sp,sp,-16
100019a4:	c606                	sw	ra,12(sp)
100019a6:	c422                	sw	s0,8(sp)
100019a8:	c226                	sw	s1,4(sp)
	if (!dev_get_radar_timer_status())
100019aa:	e391                	bnez	a5,100019ae <dev_radar_process+0x14>
		dev_radar_timer_start();
100019ac:	35cd                	jal	1000188e <dev_radar_timer_start>
	if (!radar_adc_fifo_is_empty())	// 每采集8次
100019ae:	200027b7          	lui	a5,0x20002
100019b2:	e9a7c703          	lbu	a4,-358(a5) # 20001e9a <radar_fifo_wr_idx>
100019b6:	200027b7          	lui	a5,0x20002
100019ba:	e997c783          	lbu	a5,-359(a5) # 20001e99 <radar_fifo_rd_idx>
100019be:	1ef70b63          	beq	a4,a5,10001bb4 <dev_radar_process+0x21a>
		radar_adc_fifo_dequeue(&radar_adc_out);
100019c2:	200024b7          	lui	s1,0x20002
100019c6:	e9048513          	addi	a0,s1,-368 # 20001e90 <radar_adc_out>
100019ca:	3f69                	jal	10001964 <radar_adc_fifo_dequeue>
		input = radar_adc_out;
100019cc:	e904a703          	lw	a4,-368(s1)
		df1_iir_filter(&df1_inst050, &input, &output);//滤除50Hz左右信号		
100019d0:	20002437          	lui	s0,0x20002
		input = radar_adc_out;
100019d4:	200027b7          	lui	a5,0x20002
		df1_iir_filter(&df1_inst050, &input, &output);//滤除50Hz左右信号		
100019d8:	20002537          	lui	a0,0x20002
100019dc:	e3440613          	addi	a2,s0,-460 # 20001e34 <output>
100019e0:	e3878593          	addi	a1,a5,-456 # 20001e38 <input>
100019e4:	e3c50513          	addi	a0,a0,-452 # 20001e3c <df1_inst050>
		input = radar_adc_out;
100019e8:	e2e7ac23          	sw	a4,-456(a5)
		df1_iir_filter(&df1_inst050, &input, &output);//滤除50Hz左右信号		
100019ec:	3911                	jal	10001600 <df1_iir_filter>
		input=output;               
100019ee:	e3442703          	lw	a4,-460(s0)
100019f2:	200027b7          	lui	a5,0x20002
		df1_iir_filter(&df1_inst090, &input,&output);	//滤除90Hz以上信号
100019f6:	20002537          	lui	a0,0x20002
100019fa:	e3440613          	addi	a2,s0,-460
100019fe:	e3878593          	addi	a1,a5,-456 # 20001e38 <input>
10001a02:	e4c50513          	addi	a0,a0,-436 # 20001e4c <df1_inst090>
		input=output;               
10001a06:	e2e7ac23          	sw	a4,-456(a5)
		df1_iir_filter(&df1_inst090, &input,&output);	//滤除90Hz以上信号
10001a0a:	3edd                	jal	10001600 <df1_iir_filter>
		time++;
10001a0c:	20002637          	lui	a2,0x20002
10001a10:	e5c65703          	lhu	a4,-420(a2) # 20001e5c <time>
		radar_adc_out = output;														    //滤波后输出数据
10001a14:	e3442303          	lw	t1,-460(s0)
		radar_adc_out_sum += radar_adc_out;
10001a18:	20002437          	lui	s0,0x20002
10001a1c:	e7c42783          	lw	a5,-388(s0) # 20001e7c <radar_adc_out_sum>
		time++;
10001a20:	0705                	addi	a4,a4,1
		if (radar_adc_out > radar_adc_average)
10001a22:	20002537          	lui	a0,0x20002
10001a26:	e8052583          	lw	a1,-384(a0) # 20001e80 <radar_adc_average>
		time++;
10001a2a:	0742                	slli	a4,a4,0x10
		radar_adc_out_sum += radar_adc_out;
10001a2c:	979a                	add	a5,a5,t1
		time++;
10001a2e:	8341                	srli	a4,a4,0x10
		radar_adc_out_sum += radar_adc_out;
10001a30:	e6f42e23          	sw	a5,-388(s0)
		time++;
10001a34:	e4e61e23          	sh	a4,-420(a2)
			radar_adc_out = radar_adc_average - radar_adc_out;
10001a38:	406586b3          	sub	a3,a1,t1
		if (radar_adc_out > radar_adc_average)
10001a3c:	0065f463          	bgeu	a1,t1,10001a44 <dev_radar_process+0xaa>
			radar_adc_out -= radar_adc_average;
10001a40:	40b306b3          	sub	a3,t1,a1
10001a44:	e8d4a823          	sw	a3,-368(s1)
		radar_adc_out_sum1 += radar_adc_out;
10001a48:	200024b7          	lui	s1,0x20002
10001a4c:	e744a303          	lw	t1,-396(s1) # 20001e74 <radar_adc_out_sum1>
10001a50:	969a                	add	a3,a3,t1
10001a52:	e6d4aa23          	sw	a3,-396(s1)
		if (time >= RADAR_COUNT)
10001a56:	07f00313          	li	t1,127
10001a5a:	14e37d63          	bgeu	t1,a4,10001bb4 <dev_radar_process+0x21a>
			radar_adc_average += radar_adc_out_sum >> 7;
10001a5e:	839d                	srli	a5,a5,0x7
10001a60:	97ae                	add	a5,a5,a1
			radar_adc_average >>= 1;
10001a62:	8385                	srli	a5,a5,0x1
10001a64:	e8f52023          	sw	a5,-384(a0)
			radar_adc_out_sum1 += radar_adc_out_sum20;
10001a68:	200022b7          	lui	t0,0x20002
			radar_adc_out_sum1 += radar_adc_out_sum21;
10001a6c:	200027b7          	lui	a5,0x20002
10001a70:	e887a383          	lw	t2,-376(a5) # 20001e88 <radar_adc_out_sum21>
			radar_adc_out_sum1 += radar_adc_out_sum22;
10001a74:	e8c2a703          	lw	a4,-372(t0) # 20001e8c <radar_adc_out_sum20>
10001a78:	200027b7          	lui	a5,0x20002
10001a7c:	e847a303          	lw	t1,-380(a5) # 20001e84 <radar_adc_out_sum22>
10001a80:	971e                	add	a4,a4,t2
			if (radar_adc_out_sum0 == 32000000)
10001a82:	200025b7          	lui	a1,0x20002
			radar_adc_out_sum1 += radar_adc_out_sum22;
10001a86:	971a                	add	a4,a4,t1
			if (radar_adc_out_sum0 == 32000000)
10001a88:	e785a783          	lw	a5,-392(a1) # 20001e78 <radar_adc_out_sum0>
			radar_adc_out_sum1 += radar_adc_out_sum22;
10001a8c:	9736                	add	a4,a4,a3
			if (radar_adc_out_sum0 == 32000000)
10001a8e:	01e85537          	lui	a0,0x1e85
			radar_adc_out_sum = radar_adc_out_sum1;
10001a92:	e6d42e23          	sw	a3,-388(s0)
			radar_adc_out_sum1 += radar_adc_out_sum22;
10001a96:	e6e4aa23          	sw	a4,-396(s1)
			if (radar_adc_out_sum0 == 32000000)
10001a9a:	80050513          	addi	a0,a0,-2048 # 1e84800 <__ROM_SIZE+0x1e44800>
10001a9e:	00a79e63          	bne	a5,a0,10001aba <dev_radar_process+0x120>
				radar_adc_out_sum0 = radar_adc_out_sum1 + 3000;
10001aa2:	6785                	lui	a5,0x1
10001aa4:	bb878793          	addi	a5,a5,-1096 # bb8 <__STACK_SIZE+0x8b8>
				if (radar_adc_out_sum0 > 150000)
10001aa8:	00025537          	lui	a0,0x25
				radar_adc_out_sum0 = radar_adc_out_sum1 + 3000;
10001aac:	97ba                	add	a5,a5,a4
				if (radar_adc_out_sum0 > 150000)
10001aae:	9f050513          	addi	a0,a0,-1552 # 249f0 <__RAM_SIZE+0x209f0>
10001ab2:	10f56663          	bltu	a0,a5,10001bbe <dev_radar_process+0x224>
					radar_adc_out_sum0 = 10000;
10001ab6:	e6f5ac23          	sw	a5,-392(a1)
			radar_adc_out_sum21 = radar_adc_out_sum22;
10001aba:	200025b7          	lui	a1,0x20002
10001abe:	e865a423          	sw	t1,-376(a1) # 20001e88 <radar_adc_out_sum21>
			time = 0;
10001ac2:	e4061e23          	sh	zero,-420(a2)
			radar_adc_out_sum22 = radar_adc_out_sum;
10001ac6:	200025b7          	lui	a1,0x20002
			if (sum1_counter == 0)
10001aca:	20002637          	lui	a2,0x20002
			radar_adc_out_sum22 = radar_adc_out_sum;
10001ace:	e8d5a223          	sw	a3,-380(a1) # 20001e84 <radar_adc_out_sum22>
			if (sum1_counter == 0)
10001ad2:	e6c62683          	lw	a3,-404(a2) # 20001e6c <sum1_counter>
			radar_adc_out_sum20 = radar_adc_out_sum21;
10001ad6:	e872a623          	sw	t2,-372(t0)
			if (sum1_counter == 0)
10001ada:	20002337          	lui	t1,0x20002
10001ade:	c036                	sw	a3,0(sp)
10001ae0:	200022b7          	lui	t0,0x20002
10001ae4:	e691                	bnez	a3,10001af0 <dev_radar_process+0x156>
				max_delta = 1;
10001ae6:	4585                	li	a1,1
				sum10 = radar_adc_out_sum1;
10001ae8:	e6e2a223          	sw	a4,-412(t0) # 20001e64 <sum10>
				max_delta = 1;
10001aec:	e6b32423          	sw	a1,-408(t1) # 20001e68 <max_delta>
			if ((sum10 < (radar_adc_out_sum1 + max_delta)) && (radar_adc_out_sum1 < (sum10 + max_delta)))		//新一轮的中频输出radar_adc_out_sum1与之前的噪声sum10相比，是否在噪声范围内，如果在范围内，则进行环境噪声更新逻辑
10001af0:	e6832583          	lw	a1,-408(t1)
10001af4:	e642a383          	lw	t2,-412(t0)
10001af8:	00b70533          	add	a0,a4,a1
10001afc:	86aa                	mv	a3,a0
10001afe:	20002537          	lui	a0,0x20002
10001b02:	10d3f163          	bgeu	t2,a3,10001c04 <dev_radar_process+0x26a>
10001b06:	959e                	add	a1,a1,t2
10001b08:	0eb77e63          	bgeu	a4,a1,10001c04 <dev_radar_process+0x26a>
				all_sum1 += radar_adc_out_sum1;
10001b0c:	e6052383          	lw	t2,-416(a0) # 20001e60 <all_sum1>
				sum1_counter++;
10001b10:	4682                	lw	a3,0(sp)
				all_sum1 += radar_adc_out_sum1;
10001b12:	93ba                	add	t2,t2,a4
				sum1_counter++;
10001b14:	0685                	addi	a3,a3,1
				sum10 = all_sum1 / sum1_counter;
10001b16:	02d3d5b3          	divu	a1,t2,a3
				all_sum1 += radar_adc_out_sum1;
10001b1a:	e6752023          	sw	t2,-416(a0)
				sum1_counter++;
10001b1e:	e6d62623          	sw	a3,-404(a2)
				sum10 = all_sum1 / sum1_counter;
10001b22:	e6b2a223          	sw	a1,-412(t0)
				if (max_delta > MAX_DELTA1_IIR)
10001b26:	6285                	lui	t0,0x1
				max_delta = sum10 >> 3;
10001b28:	0035d513          	srli	a0,a1,0x3
				if (max_delta > MAX_DELTA1_IIR)
10001b2c:	fa028293          	addi	t0,t0,-96 # fa0 <__STACK_SIZE+0xca0>
10001b30:	00a2f363          	bgeu	t0,a0,10001b36 <dev_radar_process+0x19c>
10001b34:	8516                	mv	a0,t0
				if (max_delta < MAX_DELTA0_IIR)
10001b36:	3e800293          	li	t0,1000
10001b3a:	00557363          	bgeu	a0,t0,10001b40 <dev_radar_process+0x1a6>
10001b3e:	8516                	mv	a0,t0
				max_delta = sum10 >> 3;
10001b40:	e6a32423          	sw	a0,-408(t1)
				if (radar_adc_out_sum0 > sum10)
10001b44:	08f5ff63          	bgeu	a1,a5,10001be2 <dev_radar_process+0x248>
					if ((radar_adc_out_sum > 80000))
10001b48:	6351                	lui	t1,0x14
					radar_adc_out_sum = radar_adc_out_sum0 - sum10;
10001b4a:	40b78533          	sub	a0,a5,a1
					if ((radar_adc_out_sum > 80000))
10001b4e:	88030313          	addi	t1,t1,-1920 # 13880 <__RAM_SIZE+0xf880>
					radar_adc_out_sum = radar_adc_out_sum0 - sum10;
10001b52:	e6a42e23          	sw	a0,-388(s0)
						sum0_num = 5;
10001b56:	00a33533          	sltu	a0,t1,a0
10001b5a:	00153513          	seqz	a0,a0
10001b5e:	0515                	addi	a0,a0,5
10001b60:	20000337          	lui	t1,0x20000
10001b64:	1ea32623          	sw	a0,492(t1) # 200001ec <sum0_num>
					if ((sum1_counter >= sum0_num))
10001b68:	02a6e763          	bltu	a3,a0,10001b96 <dev_radar_process+0x1fc>
						if (sum1_num > 16)
10001b6c:	200006b7          	lui	a3,0x20000
10001b70:	1f06a303          	lw	t1,496(a3) # 200001f0 <sum1_num>
10001b74:	46c1                	li	a3,16
10001b76:	0066fa63          	bgeu	a3,t1,10001b8a <dev_radar_process+0x1f0>
							if (sum0_num <= 5)
10001b7a:	4695                	li	a3,5
10001b7c:	04d51563          	bne	a0,a3,10001bc6 <dev_radar_process+0x22c>
								radar_adc_out_sum0 = sum10;
10001b80:	200027b7          	lui	a5,0x20002
10001b84:	e6b7ac23          	sw	a1,-392(a5) # 20001e78 <radar_adc_out_sum0>
10001b88:	87ae                	mv	a5,a1
					all_sum1 = 0;
10001b8a:	200026b7          	lui	a3,0x20002
					sum1_counter = 0;
10001b8e:	e6062623          	sw	zero,-404(a2)
					all_sum1 = 0;
10001b92:	e606a023          	sw	zero,-416(a3) # 20001e60 <all_sum1>
			if (radar_adc_out_sum1 > (radar_adc_out_sum0 + th_iir))
10001b96:	200026b7          	lui	a3,0x20002
10001b9a:	e306a683          	lw	a3,-464(a3) # 20001e30 <th_iir>
10001b9e:	97b6                	add	a5,a5,a3
10001ba0:	00e7f663          	bgeu	a5,a4,10001bac <dev_radar_process+0x212>
				event_send(EVENT_RADAR, 0);
10001ba4:	4581                	li	a1,0
10001ba6:	4509                	li	a0,2
10001ba8:	967fe0ef          	jal	1000050e <event_send>
			radar_adc_out_sum = 0;
10001bac:	e6042e23          	sw	zero,-388(s0)
			radar_adc_out_sum1 = 0;
10001bb0:	e604aa23          	sw	zero,-396(s1)
}
10001bb4:	40b2                	lw	ra,12(sp)
10001bb6:	4422                	lw	s0,8(sp)
10001bb8:	4492                	lw	s1,4(sp)
10001bba:	0141                	addi	sp,sp,16
10001bbc:	8082                	ret
					radar_adc_out_sum0 = 10000;
10001bbe:	6789                	lui	a5,0x2
10001bc0:	71078793          	addi	a5,a5,1808 # 2710 <__STACK_SIZE+0x2410>
10001bc4:	bdcd                	j	10001ab6 <dev_radar_process+0x11c>
							} else if (radar_adc_out_sum0 > (sum10 + 4000)) {
10001bc6:	6685                	lui	a3,0x1
10001bc8:	fa068693          	addi	a3,a3,-96 # fa0 <__STACK_SIZE+0xca0>
10001bcc:	96ae                	add	a3,a3,a1
10001bce:	faf6fee3          	bgeu	a3,a5,10001b8a <dev_radar_process+0x1f0>
						radar_adc_out_sum0 += sum10;
10001bd2:	95be                	add	a1,a1,a5
						radar_adc_out_sum0 /= 2;
10001bd4:	0015d793          	srli	a5,a1,0x1
10001bd8:	200026b7          	lui	a3,0x20002
10001bdc:	e6f6ac23          	sw	a5,-392(a3) # 20001e78 <radar_adc_out_sum0>
10001be0:	b76d                	j	10001b8a <dev_radar_process+0x1f0>
				else if (sum1_counter >= sum1_num)
10001be2:	20000537          	lui	a0,0x20000
10001be6:	1f052503          	lw	a0,496(a0) # 200001f0 <sum1_num>
10001bea:	faa6e6e3          	bltu	a3,a0,10001b96 <dev_radar_process+0x1fc>
					radar_adc_out_sum = sum10 - radar_adc_out_sum0;
10001bee:	40f58533          	sub	a0,a1,a5
					if (radar_adc_out_sum < 1500000)
10001bf2:	0016e6b7          	lui	a3,0x16e
					radar_adc_out_sum = sum10 - radar_adc_out_sum0;
10001bf6:	e6a42e23          	sw	a0,-388(s0)
					if (radar_adc_out_sum < 1500000)
10001bfa:	35f68693          	addi	a3,a3,863 # 16e35f <__ROM_SIZE+0x12e35f>
10001bfe:	f8a6e6e3          	bltu	a3,a0,10001b8a <dev_radar_process+0x1f0>
10001c02:	bfc1                	j	10001bd2 <dev_radar_process+0x238>
				sum1_counter = 0;
10001c04:	e6062623          	sw	zero,-404(a2)
				all_sum1 = 0;
10001c08:	e6052023          	sw	zero,-416(a0)
10001c0c:	b769                	j	10001b96 <dev_radar_process+0x1fc>

10001c0e <radar_adc_fifo_reset>:

void radar_adc_fifo_reset(void)
{
    radar_fifo_wr_idx = 0;
10001c0e:	200027b7          	lui	a5,0x20002
    radar_fifo_rd_idx = 0;
    memset(radar_adc_list, 0, sizeof(radar_adc_list));
10001c12:	20002537          	lui	a0,0x20002
    radar_fifo_wr_idx = 0;
10001c16:	e8078d23          	sb	zero,-358(a5) # 20001e9a <radar_fifo_wr_idx>
    memset(radar_adc_list, 0, sizeof(radar_adc_list));
10001c1a:	04000613          	li	a2,64
    radar_fifo_rd_idx = 0;
10001c1e:	200027b7          	lui	a5,0x20002
    memset(radar_adc_list, 0, sizeof(radar_adc_list));
10001c22:	4581                	li	a1,0
10001c24:	e9c50513          	addi	a0,a0,-356 # 20001e9c <radar_adc_list>
    radar_fifo_rd_idx = 0;
10001c28:	e8078ca3          	sb	zero,-359(a5) # 20001e99 <radar_fifo_rd_idx>
    memset(radar_adc_list, 0, sizeof(radar_adc_list));
10001c2c:	4750206f          	j	100048a0 <memset>

10001c30 <dev_radar_init>:
{
10001c30:	1151                	addi	sp,sp,-12
	gpadc_channel_Init(RADAR_CHANNAL);
10001c32:	4505                	li	a0,1
{
10001c34:	c406                	sw	ra,8(sp)
10001c36:	c222                	sw	s0,4(sp)
10001c38:	c026                	sw	s1,0(sp)
	gpadc_channel_Init(RADAR_CHANNAL);
10001c3a:	1c9000ef          	jal	10002602 <gpadc_channel_Init>
	if_adc12b = gpadc_get_sample(RADAR_CHANNAL);
10001c3e:	4505                	li	a0,1
10001c40:	02b000ef          	jal	1000246a <gpadc_get_sample>
10001c44:	200027b7          	lui	a5,0x20002
10001c48:	e6a79823          	sh	a0,-400(a5) # 20001e70 <if_adc12b>
	DELAY_MS(10);
10001c4c:	4529                	li	a0,10
10001c4e:	2a95                	jal	10001dc2 <clkcal_delayms>
	AT10L4LDB_InItial();
10001c50:	3e99                	jal	100017a6 <AT10L4LDB_InItial>
	radar_adc_fifo_reset();
10001c52:	3f75                	jal	10001c0e <radar_adc_fifo_reset>
    S->numStages = numStages;
10001c54:	20002437          	lui	s0,0x20002
    S->pCoeffs = pCoeffs;
10001c58:	200007b7          	lui	a5,0x20000
    S->numStages = numStages;
10001c5c:	e3c40413          	addi	s0,s0,-452 # 20001e3c <df1_inst050>
    S->pCoeffs = pCoeffs;
10001c60:	1b078793          	addi	a5,a5,432 # 200001b0 <coeffs050>
10001c64:	c41c                	sw	a5,8(s0)
    memset(pState, 0, (4U * (uint32_t) numStages) * sizeof(long));
10001c66:	200027b7          	lui	a5,0x20002
10001c6a:	e0078793          	addi	a5,a5,-512 # 20001e00 <state050>
    S->numStages = numStages;
10001c6e:	468d                	li	a3,3
    S->postShift = postShift;
10001c70:	4485                	li	s1,1
    memset(pState, 0, (4U * (uint32_t) numStages) * sizeof(long));
10001c72:	03000613          	li	a2,48
10001c76:	4581                	li	a1,0
10001c78:	853e                	mv	a0,a5
    S->numStages = numStages;
10001c7a:	00d40023          	sb	a3,0(s0)
    S->postShift = postShift;
10001c7e:	00940623          	sb	s1,12(s0)
    memset(pState, 0, (4U * (uint32_t) numStages) * sizeof(long));
10001c82:	41f020ef          	jal	100048a0 <memset>
    S->pState = pState;
10001c86:	c048                	sw	a0,4(s0)
    S->pCoeffs = pCoeffs;
10001c88:	200007b7          	lui	a5,0x20000
    S->numStages = numStages;
10001c8c:	20002437          	lui	s0,0x20002
10001c90:	e4c40413          	addi	s0,s0,-436 # 20001e4c <df1_inst090>
    S->pCoeffs = pCoeffs;
10001c94:	17478793          	addi	a5,a5,372 # 20000174 <coeffs090>
10001c98:	c41c                	sw	a5,8(s0)
    memset(pState, 0, (4U * (uint32_t) numStages) * sizeof(long));
10001c9a:	200027b7          	lui	a5,0x20002
10001c9e:	dd078793          	addi	a5,a5,-560 # 20001dd0 <state090>
    S->numStages = numStages;
10001ca2:	468d                	li	a3,3
    memset(pState, 0, (4U * (uint32_t) numStages) * sizeof(long));
10001ca4:	853e                	mv	a0,a5
10001ca6:	03000613          	li	a2,48
10001caa:	4581                	li	a1,0
    S->postShift = postShift;
10001cac:	00940623          	sb	s1,12(s0)
    S->numStages = numStages;
10001cb0:	00d40023          	sb	a3,0(s0)
    memset(pState, 0, (4U * (uint32_t) numStages) * sizeof(long));
10001cb4:	3ed020ef          	jal	100048a0 <memset>
	radar_adc_out_sum0 = 32000000;
10001cb8:	01e857b7          	lui	a5,0x1e85
10001cbc:	20002737          	lui	a4,0x20002
10001cc0:	80078793          	addi	a5,a5,-2048 # 1e84800 <__ROM_SIZE+0x1e44800>
10001cc4:	e6f72c23          	sw	a5,-392(a4) # 20001e78 <radar_adc_out_sum0>
	th_iir = app_param.radar_sensitivity;
10001cc8:	200027b7          	lui	a5,0x20002
10001ccc:	d4878793          	addi	a5,a5,-696 # 20001d48 <app_param>
10001cd0:	43d8                	lw	a4,4(a5)
10001cd2:	200027b7          	lui	a5,0x20002
	radar_adc_out_sum = 0;
10001cd6:	200024b7          	lui	s1,0x20002
	th_iir = app_param.radar_sensitivity;
10001cda:	e2e7a823          	sw	a4,-464(a5) # 20001e30 <th_iir>
	sum1_num = 4;
10001cde:	200007b7          	lui	a5,0x20000
10001ce2:	4711                	li	a4,4
    S->pState = pState;
10001ce4:	c048                	sw	a0,4(s0)
	sum1_num = 4;
10001ce6:	1ee7a823          	sw	a4,496(a5) # 200001f0 <sum1_num>
	radar_adc_out_sum = 0;
10001cea:	e604ae23          	sw	zero,-388(s1) # 20001e7c <radar_adc_out_sum>
	for(uint8_t numx = 0; numx < 128;)
10001cee:	4401                	li	s0,0
		uint8_t gpadc_busy_flag = is_gpadc_ilde();
10001cf0:	2a1020ef          	jal	10004790 <is_gpadc_ilde>
		if (gpadc_busy_flag)
10001cf4:	dd75                	beqz	a0,10001cf0 <dev_radar_init+0xc0>
			if_adc12b = gpadc_get_sample(RADAR_CHANNAL);
10001cf6:	4505                	li	a0,1
10001cf8:	2f8d                	jal	1000246a <gpadc_get_sample>
			radar_adc_out_sum += if_adc12b;
10001cfa:	e7c4a703          	lw	a4,-388(s1)
			if_adc12b = gpadc_get_sample(RADAR_CHANNAL);
10001cfe:	200027b7          	lui	a5,0x20002
10001d02:	e6a79823          	sh	a0,-400(a5) # 20001e70 <if_adc12b>
			radar_adc_out_sum += if_adc12b;
10001d06:	972a                	add	a4,a4,a0
10001d08:	e6e4ae23          	sw	a4,-388(s1)
			numx++;
10001d0c:	0405                	addi	s0,s0,1
			set_gpadc_idle();
10001d0e:	293020ef          	jal	100047a0 <set_gpadc_idle>
			numx++;
10001d12:	0ff47413          	zext.b	s0,s0
	for(uint8_t numx = 0; numx < 128;)
10001d16:	08000713          	li	a4,128
10001d1a:	fce41be3          	bne	s0,a4,10001cf0 <dev_radar_init+0xc0>
	radar_adc_average = radar_adc_out_sum >> 7;	 									    //2^7=128
10001d1e:	e7c4a783          	lw	a5,-388(s1)
10001d22:	20002737          	lui	a4,0x20002
	timer_init(TIMER1,TIMER1_PERIOD); 				// 初始化定时器1，设置定时周期为TIMER1_PERIOD
10001d26:	4505                	li	a0,1
	radar_adc_average = radar_adc_out_sum >> 7;	 									    //2^7=128
10001d28:	839d                	srli	a5,a5,0x7
	timer_init(TIMER1,TIMER1_PERIOD); 				// 初始化定时器1，设置定时周期为TIMER1_PERIOD
10001d2a:	7d000593          	li	a1,2000
	radar_adc_average = radar_adc_out_sum >> 7;	 									    //2^7=128
10001d2e:	e8f72023          	sw	a5,-384(a4) # 20001e80 <radar_adc_average>
	timer_init(TIMER1,TIMER1_PERIOD); 				// 初始化定时器1，设置定时周期为TIMER1_PERIOD
10001d32:	385000ef          	jal	100028b6 <timer_init>
}
10001d36:	4412                	lw	s0,4(sp)
10001d38:	40a2                	lw	ra,8(sp)
10001d3a:	4482                	lw	s1,0(sp)
	log_printf("dev_radar_init\n");
10001d3c:	10005537          	lui	a0,0x10005
10001d40:	9e850513          	addi	a0,a0,-1560 # 100049e8 <memset+0x148>
}
10001d44:	0131                	addi	sp,sp,12
	log_printf("dev_radar_init\n");
10001d46:	2be0106f          	j	10003004 <log_printf>

10001d4a <dev_set_radar_th_iir>:
}

void dev_set_radar_th_iir(void)
{
10001d4a:	1171                	addi	sp,sp,-4
10001d4c:	c006                	sw	ra,0(sp)
	th_iir = param_get_radar_sensitivity();
10001d4e:	f99fe0ef          	jal	10000ce6 <param_get_radar_sensitivity>
}
10001d52:	4082                	lw	ra,0(sp)
	th_iir = param_get_radar_sensitivity();
10001d54:	200027b7          	lui	a5,0x20002
10001d58:	e2a7a823          	sw	a0,-464(a5) # 20001e30 <th_iir>
}
10001d5c:	0111                	addi	sp,sp,4
10001d5e:	8082                	ret

10001d60 <dev_wdt_feed>:
#include "dev_wdt.h"

void dev_wdt_feed(void)
{
    // 喂狗操作，重置看门狗计数器，超时时间设置为2000毫秒
    wdt_feed(WDT_TIME_MS);
10001d60:	6505                	lui	a0,0x1
10001d62:	bb850513          	addi	a0,a0,-1096 # bb8 <__STACK_SIZE+0x8b8>
10001d66:	7590006f          	j	10002cbe <wdt_feed>

10001d6a <dev_wdt_init>:
}

void dev_wdt_init(void)
{
10001d6a:	1141                	addi	sp,sp,-16
10001d6c:	c606                	sw	ra,12(sp)
	WDT_DIS();
10001d6e:	400007b7          	lui	a5,0x40000
    // 配置看门狗参数：
    wdt_cfg_t cfg = 
10001d72:	100055b7          	lui	a1,0x10005
	WDT_DIS();
10001d76:	1007a223          	sw	zero,260(a5) # 40000104 <__StackTop+0x1fffc104>
    wdt_cfg_t cfg = 
10001d7a:	4631                	li	a2,12
10001d7c:	ae458593          	addi	a1,a1,-1308 # 10004ae4 <memset+0x244>
10001d80:	850a                	mv	a0,sp
10001d82:	307020ef          	jal	10004888 <memcpy>
	{	.enable_status = TRUE, 	//enable_status: TRUE 表示使能看门狗
		.mode = WDT_RESET_MODE,	//mode: WDT_INT_MODE 设置为中断模式
		.period_ms = WDT_TIME_MS		//period_ms: 2000 毫秒超时
	};
    // 初始化看门狗，根据传入的配置参数
    wdt_init(&cfg);
10001d86:	850a                	mv	a0,sp
10001d88:	7a9000ef          	jal	10002d30 <wdt_init>
	log_printf("dev_wdt_init\n");
10001d8c:	10005537          	lui	a0,0x10005
10001d90:	9f850513          	addi	a0,a0,-1544 # 100049f8 <memset+0x158>
10001d94:	270010ef          	jal	10003004 <log_printf>
    
    // 在NVIC中设置看门狗中断的优先级，设置为中等优先级
    //NVIC_SetPriority(WDT_IRQn, IRQ_MED_PRIORITY);
    // 使能看门狗中断，使系统能够响应看门狗超时时的中断请求
    //NVIC_EnableIRQ(WDT_IRQn);
}
10001d98:	40b2                	lw	ra,12(sp)
10001d9a:	0141                	addi	sp,sp,16
10001d9c:	8082                	ret

10001d9e <clkcal_delayus>:
 * @note Minimum delay is 2*32=64us due to RTC granularity
 */
void clkcal_delayus(int d) 
{
    unsigned int ts, td, tl;
    tl = d/32;  // Convert us to RTC ticks (assuming 32us per tick)
10001d9e:	02000713          	li	a4,32
10001da2:	02e54533          	div	a0,a0,a4
    if(tl < 2) tl = 2;  // Enforce minimum delay
    
    ts = SYS_CTRL->AON_RTC;
10001da6:	400007b7          	lui	a5,0x40000
10001daa:	0b07a683          	lw	a3,176(a5) # 400000b0 <__StackTop+0x1fffc0b0>
    if(tl < 2) tl = 2;  // Enforce minimum delay
10001dae:	4709                	li	a4,2
10001db0:	00e57363          	bgeu	a0,a4,10001db6 <clkcal_delayus+0x18>
10001db4:	853a                	mv	a0,a4
    td = ts + tl;
10001db6:	9536                	add	a0,a0,a3
    
    while(1) 
    {
        tl = SYS_CTRL->AON_RTC;
10001db8:	0b07a703          	lw	a4,176(a5)
        if(tl >= td) break;
10001dbc:	fea76ee3          	bltu	a4,a0,10001db8 <clkcal_delayus+0x1a>
    }
}
10001dc0:	8082                	ret

10001dc2 <clkcal_delayms>:
{
    unsigned int ts, td, tl;
    tl = d*32;  // Convert ms to RTC ticks (32us units)
    if(tl < 2) tl = 2;
    
    ts = SYS_CTRL->AON_RTC;
10001dc2:	400007b7          	lui	a5,0x40000
10001dc6:	0b07a683          	lw	a3,176(a5) # 400000b0 <__StackTop+0x1fffc0b0>
    tl = d*32;  // Convert ms to RTC ticks (32us units)
10001dca:	0516                	slli	a0,a0,0x5
    if(tl < 2) tl = 2;
10001dcc:	4709                	li	a4,2
10001dce:	00e57363          	bgeu	a0,a4,10001dd4 <clkcal_delayms+0x12>
10001dd2:	853a                	mv	a0,a4
    td = ts + tl;
10001dd4:	9536                	add	a0,a0,a3
    
    while(1) 
    {
        tl = SYS_CTRL->AON_RTC;
10001dd6:	0b07a703          	lw	a4,176(a5)
        if(tl >= td) break;
10001dda:	fea76ee3          	bltu	a4,a0,10001dd6 <clkcal_delayms+0x14>
    }
}
10001dde:	8082                	ret

10001de0 <flash_write_enable>:
 * @brief Enable flash write operations
 * @note Sends WREN (Write Enable) command to flash
 */
static inline void flash_write_enable()
{
    *(reg32_t*)(REG_CMD_TYPE) = CMD_ONLY;
10001de0:	1f0007b7          	lui	a5,0x1f000
10001de4:	0007a023          	sw	zero,0(a5) # 1f000000 <__etext+0xeffb284>
    *(reg32_t*)(REG_CMD_CODE) = 6;
10001de8:	4719                	li	a4,6
10001dea:	c3d8                	sw	a4,4(a5)
    *(reg32_t*)(REG_CMD_REQ ) = 1;
10001dec:	4705                	li	a4,1
10001dee:	cfd8                	sw	a4,28(a5)
}
10001df0:	8082                	ret

10001df2 <flash_wp_set.constprop.0>:
}


static inline  void flash_wp_set(uint8_t wp_pin,uint8_t state)
{
	*(volatile uint8_t *)(GPIO_ATF_BASE + wp_pin) = 0;
10001df2:	400107b7          	lui	a5,0x40010
10001df6:	20078b23          	sb	zero,534(a5) # 40010216 <__StackTop+0x2000c216>
    GPIO_INOUT->GPIO_OE |= 1<<wp_pin;
10001dfa:	5b98                	lw	a4,48(a5)
10001dfc:	004006b7          	lui	a3,0x400
10001e00:	8f55                	or	a4,a4,a3
10001e02:	db98                	sw	a4,48(a5)
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | (1<<wp_pin)) : (GPIO_INOUT->GPIO_O & ~(1<<wp_pin));
10001e04:	43b8                	lw	a4,64(a5)
10001e06:	c501                	beqz	a0,10001e0e <flash_wp_set.constprop.0+0x1c>
10001e08:	8f55                	or	a4,a4,a3
10001e0a:	c3b8                	sw	a4,64(a5)
}
10001e0c:	8082                	ret
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | (1<<wp_pin)) : (GPIO_INOUT->GPIO_O & ~(1<<wp_pin));
10001e0e:	ffc006b7          	lui	a3,0xffc00
10001e12:	16fd                	addi	a3,a3,-1 # ffbfffff <__StackTop+0xdfbfbfff>
10001e14:	8f75                	and	a4,a4,a3
10001e16:	bfd5                	j	10001e0a <flash_wp_set.constprop.0+0x18>

10001e18 <gpadc_InternalSearchBATVoltageOffset>:
}

static int16_t gpadc_InternalSearchBATVoltageOffset(uint16_t vbat)
{
    int16_t offset;
    if(vbat < 1900){
10001e18:	76b00793          	li	a5,1899
10001e1c:	04a7f863          	bgeu	a5,a0,10001e6c <gpadc_InternalSearchBATVoltageOffset+0x54>
        offset = gpadc_batvoltoffset[0];
    }
    else if(vbat > 3250){
10001e20:	6705                	lui	a4,0x1
10001e22:	cb270713          	addi	a4,a4,-846 # cb2 <__STACK_SIZE+0x9b2>
        offset = gpadc_batvoltoffset[14];
10001e26:	57f5                	li	a5,-3
    else if(vbat > 3250){
10001e28:	02a76963          	bltu	a4,a0,10001e5a <gpadc_InternalSearchBATVoltageOffset+0x42>
    }
    else{
        int i = (vbat-1900)/100;
10001e2c:	06400793          	li	a5,100
10001e30:	02f547b3          	div	a5,a0,a5
        if((abs(gpadc_batvoltoffset[i+1] - gpadc_batvoltoffset[i])) < 5){
10001e34:	10005737          	lui	a4,0x10005
10001e38:	ce070713          	addi	a4,a4,-800 # 10004ce0 <gpadc_batvoltoffset>
10001e3c:	4621                	li	a2,8
10001e3e:	973e                	add	a4,a4,a5
10001e40:	fee70783          	lb	a5,-18(a4)
10001e44:	fed70703          	lb	a4,-19(a4)
10001e48:	40e786b3          	sub	a3,a5,a4
10001e4c:	0691                	addi	a3,a3,4
10001e4e:	00d66a63          	bltu	a2,a3,10001e62 <gpadc_InternalSearchBATVoltageOffset+0x4a>
            offset = (gpadc_batvoltoffset[i] + gpadc_batvoltoffset[i+1]) / 2;
10001e52:	97ba                	add	a5,a5,a4
10001e54:	4709                	li	a4,2
10001e56:	02e7c7b3          	div	a5,a5,a4
        }
        else{
            offset = gpadc_batvoltoffset[i] + ((vbat-1900) >> 3);
        }
    }
    vbat = vbat + offset;
10001e5a:	953e                	add	a0,a0,a5
    return vbat;
}
10001e5c:	0542                	slli	a0,a0,0x10
10001e5e:	8541                	srai	a0,a0,0x10
10001e60:	8082                	ret
        int i = (vbat-1900)/100;
10001e62:	89450793          	addi	a5,a0,-1900
            offset = gpadc_batvoltoffset[i] + ((vbat-1900) >> 3);
10001e66:	878d                	srai	a5,a5,0x3
10001e68:	97ba                	add	a5,a5,a4
10001e6a:	bfc5                	j	10001e5a <gpadc_InternalSearchBATVoltageOffset+0x42>
        offset = gpadc_batvoltoffset[0];
10001e6c:	57dd                	li	a5,-9
10001e6e:	b7f5                	j	10001e5a <gpadc_InternalSearchBATVoltageOffset+0x42>

10001e70 <gpadc_cmd.part.0>:
        GPADC_ANA->GPADC_EN |= (uint32_t)(ENABLE << 1);
10001e70:	400407b7          	lui	a5,0x40040
10001e74:	0007c703          	lbu	a4,0(a5) # 40040000 <__StackTop+0x2003c000>
10001e78:	00276713          	ori	a4,a4,2
10001e7c:	00e78023          	sb	a4,0(a5)
        GPADC_DIG->GPADC_ACTION |= (uint32_t)(ENABLE << 1);
10001e80:	53b8                	lw	a4,96(a5)
10001e82:	00276713          	ori	a4,a4,2
10001e86:	d3b8                	sw	a4,96(a5)
}
10001e88:	8082                	ret

10001e8a <ADC_SoftwareStartConvCmd.part.0>:
    GPADC_DIG->GPADC_ACTION |= (uint32_t)(ENABLE << 31);
10001e8a:	40040737          	lui	a4,0x40040
10001e8e:	533c                	lw	a5,96(a4)
10001e90:	800006b7          	lui	a3,0x80000
10001e94:	8fd5                	or	a5,a5,a3
10001e96:	d33c                	sw	a5,96(a4)
}
10001e98:	8082                	ret

10001e9a <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>:
    if(cali_hi != 0xffffffff || cali_lo != 0xffffffff){
10001e9a:	00d67733          	and	a4,a2,a3
10001e9e:	57fd                	li	a5,-1
10001ea0:	02f70e63          	beq	a4,a5,10001edc <gpadc_InternalCalibrationOneRange.constprop.0.isra.0+0x42>
        volt_lo = ((cali_lo >>  0) & 0xfff)*GPADC_FIX_COEF;
10001ea4:	6785                	lui	a5,0x1
10001ea6:	17fd                	addi	a5,a5,-1 # fff <__STACK_SIZE+0xcff>
        samp_lo = ((cali_lo >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_lo;
10001ea8:	4106d713          	srai	a4,a3,0x10
        volt_lo = ((cali_lo >>  0) & 0xfff)*GPADC_FIX_COEF;
10001eac:	8efd                	and	a3,a3,a5
        volt_hi = ((cali_hi >>  0) & 0xfff)*GPADC_FIX_COEF;
10001eae:	8ff1                	and	a5,a5,a2
        samp_hi = ((cali_hi >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_hi;
10001eb0:	8641                	srai	a2,a2,0x10
        samp_lo = ((cali_lo >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_lo;
10001eb2:	3ff77713          	andi	a4,a4,1023
        samp_hi = ((cali_hi >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_hi;
10001eb6:	3ff67613          	andi	a2,a2,1023
        samp_lo = ((cali_lo >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_lo;
10001eba:	0722                	slli	a4,a4,0x8
        *a = (volt_hi - volt_lo)*GPADC_CALI_ZOOM/(samp_hi - samp_lo);
10001ebc:	8f95                	sub	a5,a5,a3
        samp_hi = ((cali_hi >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_hi;
10001ebe:	0622                	slli	a2,a2,0x8
        *a = (volt_hi - volt_lo)*GPADC_CALI_ZOOM/(samp_hi - samp_lo);
10001ec0:	8e19                	sub	a2,a2,a4
10001ec2:	07d2                	slli	a5,a5,0x14
10001ec4:	02c7c7b3          	div	a5,a5,a2
        *b = (volt_lo*GPADC_CALI_ZOOM - samp_lo*(*a))/GPADC_FIX_COEF;
10001ec8:	06d2                	slli	a3,a3,0x14
10001eca:	02f70733          	mul	a4,a4,a5
        *a = (volt_hi - volt_lo)*GPADC_CALI_ZOOM/(samp_hi - samp_lo);
10001ece:	c11c                	sw	a5,0(a0)
        *b = (volt_lo*GPADC_CALI_ZOOM - samp_lo*(*a))/GPADC_FIX_COEF;
10001ed0:	10000793          	li	a5,256
10001ed4:	8e99                	sub	a3,a3,a4
10001ed6:	02f6c6b3          	div	a3,a3,a5
10001eda:	c194                	sw	a3,0(a1)
}
10001edc:	8082                	ret

10001ede <gpadc_init>:
	*(volatile int *)(0x40000028) |= (1<<15);
10001ede:	40000737          	lui	a4,0x40000
10001ee2:	571c                	lw	a5,40(a4)
10001ee4:	66a1                	lui	a3,0x8
    if (GPADC_InitStruct->GPADC_PositiveInputChannel == GPADC_CHANNEL_P_BAT)
10001ee6:	4625                	li	a2,9
	*(volatile int *)(0x40000028) |= (1<<15);
10001ee8:	8fd5                	or	a5,a5,a3
10001eea:	d71c                	sw	a5,40(a4)
                                    (GPADC_InitStruct->GPADC_DiffEN << 12)              |
10001eec:	4158                	lw	a4,4(a0)
                                    (GPADC_InitStruct->GPADC_NegativeInputChannel << 4) |
10001eee:	00854783          	lbu	a5,8(a0)
    if (GPADC_InitStruct->GPADC_PositiveInputChannel == GPADC_CHANNEL_P_BAT)
10001ef2:	00954683          	lbu	a3,9(a0)
                                    (GPADC_InitStruct->GPADC_DiffEN << 12)              |
10001ef6:	8b3d                	andi	a4,a4,15
                                    (GPADC_InitStruct->GPADC_NegativeInputChannel << 4) |
10001ef8:	0ff7f793          	zext.b	a5,a5
                                    (GPADC_InitStruct->GPADC_DiffEN << 12)              |
10001efc:	0732                	slli	a4,a4,0xc
                                    (GPADC_InitStruct->GPADC_NegativeInputChannel << 4) |
10001efe:	0792                	slli	a5,a5,0x4
    if (GPADC_InitStruct->GPADC_PositiveInputChannel == GPADC_CHANNEL_P_BAT)
10001f00:	0ec69363          	bne	a3,a2,10001fe6 <gpadc_init+0x108>
                                    (8 << 8)                                            |
10001f04:	8f5d                	or	a4,a4,a5
                                    (GPADC_InitStruct->GPADC_NegativeInputChannel << 4) |
10001f06:	6795                	lui	a5,0x5
10001f08:	80978793          	addi	a5,a5,-2039 # 4809 <__RAM_SIZE+0x809>
10001f0c:	8f5d                	or	a4,a4,a5
        GPADC_ANA->GPADC_CTRL =     (GPADC_INPUT_DIV3 << 13)         |
10001f0e:	400407b7          	lui	a5,0x40040
10001f12:	00e79223          	sh	a4,4(a5) # 40040004 <__StackTop+0x2003c004>
    GPADC_DIG->GPADC_ACTION =   (GPADC_InitStruct->GPADC_AverageWindow << 12)       |
10001f16:	00a54783          	lbu	a5,10(a0)
                                (GPADC_InitStruct->GPADC_TimerSelect << 4)          |
10001f1a:	01054703          	lbu	a4,16(a0)
                                (GPADC_InitStruct->GPADC_ContinueMode << 2)         ;
10001f1e:	4954                	lw	a3,20(a0)
    GPADC_DIG->GPADC_ACTION =   (GPADC_InitStruct->GPADC_AverageWindow << 12)       |
10001f20:	07b2                	slli	a5,a5,0xc
                                (GPADC_InitStruct->GPADC_TimerSelect << 4)          |
10001f22:	0712                	slli	a4,a4,0x4
    GPADC_DIG->GPADC_ACTION =   (GPADC_InitStruct->GPADC_AverageWindow << 12)       |
10001f24:	8fd9                	or	a5,a5,a4
                                (GPADC_InitStruct->GPADC_TimerTrigEN << 3)          |
10001f26:	4558                	lw	a4,12(a0)
                                (GPADC_InitStruct->GPADC_ContinueMode << 2)         ;
10001f28:	068a                	slli	a3,a3,0x2
                                (GPADC_InitStruct->GPADC_TimerTrigEN << 3)          |
10001f2a:	070e                	slli	a4,a4,0x3
10001f2c:	8f55                	or	a4,a4,a3
10001f2e:	8fd9                	or	a5,a5,a4
    GPADC_DIG->GPADC_ACTION =   (GPADC_InitStruct->GPADC_AverageWindow << 12)       |
10001f30:	400406b7          	lui	a3,0x40040
10001f34:	d2bc                	sw	a5,96(a3)
                                (GPADC_InitStruct->GPADC_ClkAutoGate << 1)          |
10001f36:	4d5c                	lw	a5,28(a0)
                                (GPADC_InitStruct->GPADC_ClkSelect << 0)            ;
10001f38:	01954703          	lbu	a4,25(a0)
                                (GPADC_InitStruct->GPADC_ClkAutoGate << 1)          |
10001f3c:	0786                	slli	a5,a5,0x1
10001f3e:	8fd9                	or	a5,a5,a4
                                (3 << 2)                                            |
10001f40:	01854703          	lbu	a4,24(a0)
10001f44:	0722                	slli	a4,a4,0x8
                                (GPADC_InitStruct->GPADC_ClkAutoGate << 1)          |
10001f46:	8fd9                	or	a5,a5,a4
10001f48:	00c7e793          	ori	a5,a5,12
    GPADC_DIG->GPADC_CLK_CTRL = (GPADC_InitStruct->GPADC_ClkDivide << 8)            |
10001f4c:	dabc                	sw	a5,112(a3)
    if(g_gpadc_stat == 0){
10001f4e:	200027b7          	lui	a5,0x20002
10001f52:	f287c783          	lbu	a5,-216(a5) # 20001f28 <g_gpadc_stat>
10001f56:	e7ad                	bnez	a5,10001fc0 <gpadc_init+0xe2>
        g_gpadc_div1_a = 3600;
10001f58:	6785                	lui	a5,0x1
10001f5a:	20002737          	lui	a4,0x20002
10001f5e:	e1078793          	addi	a5,a5,-496 # e10 <__STACK_SIZE+0xb10>
10001f62:	f2f72223          	sw	a5,-220(a4) # 20001f24 <g_gpadc_div1_a>
        g_gpadc_div1_b = 0;
10001f66:	200027b7          	lui	a5,0x20002
10001f6a:	f207a023          	sw	zero,-224(a5) # 20001f20 <g_gpadc_div1_b>
        g_gpadc_div2_a = 2 * g_gpadc_div1_a;
10001f6e:	6789                	lui	a5,0x2
10001f70:	20002737          	lui	a4,0x20002
10001f74:	c2078793          	addi	a5,a5,-992 # 1c20 <__STACK_SIZE+0x1920>
10001f78:	f0f72e23          	sw	a5,-228(a4) # 20001f1c <g_gpadc_div2_a>
        g_gpadc_div2_b = 2 * g_gpadc_div1_b;
10001f7c:	200027b7          	lui	a5,0x20002
10001f80:	f007ac23          	sw	zero,-232(a5) # 20001f18 <g_gpadc_div2_b>
        g_gpadc_div3_a = 3 * g_gpadc_div1_a;
10001f84:	678d                	lui	a5,0x3
10001f86:	20002737          	lui	a4,0x20002
10001f8a:	a3078793          	addi	a5,a5,-1488 # 2a30 <__STACK_SIZE+0x2730>
10001f8e:	f0f72a23          	sw	a5,-236(a4) # 20001f14 <g_gpadc_div3_a>
        g_gpadc_div3_b = 3 * g_gpadc_div1_b;
10001f92:	200027b7          	lui	a5,0x20002
10001f96:	f007a823          	sw	zero,-240(a5) # 20001f10 <g_gpadc_div3_b>
        g_gpadc_div4_a = 4 * g_gpadc_div1_a;
10001f9a:	6791                	lui	a5,0x4
10001f9c:	84078793          	addi	a5,a5,-1984 # 3840 <__STACK_SIZE+0x3540>
10001fa0:	20002737          	lui	a4,0x20002
10001fa4:	f0f72623          	sw	a5,-244(a4) # 20001f0c <g_gpadc_div4_a>
        g_gpadc_div4_b = 4 * g_gpadc_div1_b;
10001fa8:	20002737          	lui	a4,0x20002
10001fac:	f0072423          	sw	zero,-248(a4) # 20001f08 <g_gpadc_div4_b>
        g_gpadc_vbat_a = 4 * g_gpadc_div1_a;
10001fb0:	20002737          	lui	a4,0x20002
10001fb4:	f0f72223          	sw	a5,-252(a4) # 20001f04 <g_gpadc_vbat_a>
        g_gpadc_vbat_b = 4 * g_gpadc_div1_b;
10001fb8:	200027b7          	lui	a5,0x20002
10001fbc:	f007a023          	sw	zero,-256(a5) # 20001f00 <g_gpadc_vbat_b>
    *(volatile int *)(0x42002004) |= 0x301;
10001fc0:	42002737          	lui	a4,0x42002
10001fc4:	435c                	lw	a5,4(a4)
    t &= (~(0x1f<<8));
10001fc6:	76f9                	lui	a3,0xffffe
10001fc8:	0ff68693          	addi	a3,a3,255 # ffffe0ff <__StackTop+0xdfffa0ff>
    *(volatile int *)(0x42002004) |= 0x301;
10001fcc:	3017e793          	ori	a5,a5,769
10001fd0:	c35c                	sw	a5,4(a4)
    t = *(volatile int*)(0x40080104);
10001fd2:	40080737          	lui	a4,0x40080
10001fd6:	10470713          	addi	a4,a4,260 # 40080104 <__StackTop+0x2007c104>
10001fda:	431c                	lw	a5,0(a4)
    t &= (~(0x1f<<8));
10001fdc:	8ff5                	and	a5,a5,a3
    t |= (6 << 8);
10001fde:	6007e793          	ori	a5,a5,1536
    *(volatile int*)(0x40080104) = t;
10001fe2:	c31c                	sw	a5,0(a4)
}
10001fe4:	8082                	ret
        GPADC_ANA->GPADC_CTRL =     (GPADC_InitStruct->GPADC_InputDivide << 13)         |
10001fe6:	00054603          	lbu	a2,0(a0)
10001fea:	0636                	slli	a2,a2,0xd
                                    (GPADC_InitStruct->GPADC_NegativeInputChannel << 4) |
10001fec:	8f51                	or	a4,a4,a2
10001fee:	8ed9                	or	a3,a3,a4
10001ff0:	6705                	lui	a4,0x1
10001ff2:	80070713          	addi	a4,a4,-2048 # 800 <__STACK_SIZE+0x500>
10001ff6:	8fd5                	or	a5,a5,a3
10001ff8:	8fd9                	or	a5,a5,a4
10001ffa:	07c2                	slli	a5,a5,0x10
10001ffc:	83c1                	srli	a5,a5,0x10
        GPADC_ANA->GPADC_CTRL =     (GPADC_InitStruct->GPADC_InputDivide << 13)         |
10001ffe:	40040737          	lui	a4,0x40040
10002002:	00f71223          	sh	a5,4(a4) # 40040004 <__StackTop+0x2003c004>
10002006:	bf01                	j	10001f16 <gpadc_init+0x38>

10002008 <gpadc_structInit>:
    GPADC_InitStruct->GPADC_NegativeInputChannel= GPADC_CHANNEL_N_REF0V9;
10002008:	6785                	lui	a5,0x1
1000200a:	a0878793          	addi	a5,a5,-1528 # a08 <__STACK_SIZE+0x708>
1000200e:	00f51423          	sh	a5,8(a0)
    GPADC_InitStruct->GPADC_AverageWindow = GPADC_AVG_NUM_32; // default 3M/32 ~= 100K
10002012:	4795                	li	a5,5
    GPADC_InitStruct->GPADC_InputDivide = GPADC_INPUT_DIV2;
10002014:	4705                	li	a4,1
    GPADC_InitStruct->GPADC_AverageWindow = GPADC_AVG_NUM_32; // default 3M/32 ~= 100K
10002016:	00f50523          	sb	a5,10(a0)
    GPADC_InitStruct->GPADC_ClkDivide = 3; // default sample rate: 12m/(ClkDivide+1) = 3M
1000201a:	478d                	li	a5,3
    GPADC_InitStruct->GPADC_InputDivide = GPADC_INPUT_DIV2;
1000201c:	00e50023          	sb	a4,0(a0)
    GPADC_InitStruct->GPADC_DiffEN = DISABLE;
10002020:	00052223          	sw	zero,4(a0)
    GPADC_InitStruct->GPADC_TimerSelect = 0;
10002024:	00050823          	sb	zero,16(a0)
    GPADC_InitStruct->GPADC_TimerTrigEN = DISABLE;
10002028:	00052623          	sw	zero,12(a0)
    GPADC_InitStruct->GPADC_ContinueMode = DISABLE;
1000202c:	00052a23          	sw	zero,20(a0)
    GPADC_InitStruct->GPADC_ClkDivide = 3; // default sample rate: 12m/(ClkDivide+1) = 3M
10002030:	00f51c23          	sh	a5,24(a0)
    GPADC_InitStruct->GPADC_ClkAutoGate = ENABLE; // default enable
10002034:	cd58                	sw	a4,28(a0)
}
10002036:	8082                	ret

10002038 <GPADC_GetConversionVoltage>:
    return GPADC_DIG->GPADC_SAMP;
10002038:	400407b7          	lui	a5,0x40040
1000203c:	57ec                	lw	a1,108(a5)
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x03;
1000203e:	0047d703          	lhu	a4,4(a5) # 40040004 <__StackTop+0x2003c004>
    vip_sel = ((GPADC_ANA->GPADC_CTRL) >>  0) & 0x0f;
10002042:	0047d683          	lhu	a3,4(a5)
{
10002046:	1121                	addi	sp,sp,-24
    samp = gpadc_GetConversionValue();
10002048:	05c2                	slli	a1,a1,0x10
{
1000204a:	ca06                	sw	ra,20(sp)
1000204c:	c822                	sw	s0,16(sp)
1000204e:	8abd                	andi	a3,a3,15
    if (vip_sel == GPADC_CHANNEL_P_BAT){
10002050:	47a5                	li	a5,9
    samp = gpadc_GetConversionValue();
10002052:	81c1                	srli	a1,a1,0x10
    if (vip_sel == GPADC_CHANNEL_P_BAT){
10002054:	02f69963          	bne	a3,a5,10002086 <GPADC_GetConversionVoltage+0x4e>
        a = g_gpadc_vbat_a;
10002058:	200027b7          	lui	a5,0x20002
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
1000205c:	f047a503          	lw	a0,-252(a5) # 20001f04 <g_gpadc_vbat_a>
        b = g_gpadc_vbat_b;
10002060:	200027b7          	lui	a5,0x20002
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
10002064:	f007a783          	lw	a5,-256(a5) # 20001f00 <g_gpadc_vbat_b>
10002068:	02a58533          	mul	a0,a1,a0
1000206c:	953e                	add	a0,a0,a5
1000206e:	6785                	lui	a5,0x1
10002070:	02f54533          	div	a0,a0,a5
        volt = gpadc_InternalSearchBATVoltageOffset(volt);
10002074:	0542                	slli	a0,a0,0x10
10002076:	8141                	srli	a0,a0,0x10
10002078:	3345                	jal	10001e18 <gpadc_InternalSearchBATVoltageOffset>
}
1000207a:	40d2                	lw	ra,20(sp)
1000207c:	4442                	lw	s0,16(sp)
    return (uint16_t)volt;
1000207e:	0542                	slli	a0,a0,0x10
10002080:	8141                	srli	a0,a0,0x10
}
10002082:	0161                	addi	sp,sp,24
10002084:	8082                	ret
10002086:	8335                	srli	a4,a4,0xd
10002088:	8b0d                	andi	a4,a4,3
        if(div_sel == 0){
1000208a:	10071563          	bnez	a4,10002194 <GPADC_GetConversionVoltage+0x15c>
            a = g_gpadc_div1_a;
1000208e:	200027b7          	lui	a5,0x20002
10002092:	f247a603          	lw	a2,-220(a5) # 20001f24 <g_gpadc_div1_a>
            b = g_gpadc_div1_b;
10002096:	200027b7          	lui	a5,0x20002
1000209a:	f207a783          	lw	a5,-224(a5) # 20001f20 <g_gpadc_div1_b>
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
1000209e:	02b60633          	mul	a2,a2,a1
100020a2:	6505                	lui	a0,0x1
100020a4:	100052b7          	lui	t0,0x10005
100020a8:	d1550513          	addi	a0,a0,-747 # d15 <__STACK_SIZE+0xa15>
100020ac:	af028293          	addi	t0,t0,-1296 # 10004af0 <gpadc_voltoffset>
100020b0:	963e                	add	a2,a2,a5
100020b2:	6785                	lui	a5,0x1
100020b4:	02f64633          	div	a2,a2,a5
    uint16_t div_max[] = {200, 1700, 2600, 3300};
100020b8:	06a407b7          	lui	a5,0x6a40
100020bc:	0c878793          	addi	a5,a5,200 # 6a400c8 <__ROM_SIZE+0x6a000c8>
100020c0:	c03e                	sw	a5,0(sp)
100020c2:	0ce417b7          	lui	a5,0xce41
100020c6:	a2878793          	addi	a5,a5,-1496 # ce40a28 <__ROM_SIZE+0xce00a28>
100020ca:	c23e                	sw	a5,4(sp)
    uint16_t div_min[] = {0,   120,  1600, 2500};
100020cc:	007807b7          	lui	a5,0x780
100020d0:	c43e                	sw	a5,8(sp)
100020d2:	09c407b7          	lui	a5,0x9c40
100020d6:	64078793          	addi	a5,a5,1600 # 9c40640 <__ROM_SIZE+0x9c00640>
100020da:	c63e                	sw	a5,12(sp)
    if (g_gpadc_vbat < 1900){
100020dc:	200027b7          	lui	a5,0x20002
100020e0:	efc7d303          	lhu	t1,-260(a5) # 20001efc <g_gpadc_vbat>
100020e4:	76b00793          	li	a5,1899
        volt = gpadc_InternalSearchVoltageOffset(volt, div_sel);
100020e8:	0642                	slli	a2,a2,0x10
100020ea:	8241                	srli	a2,a2,0x10
    if (g_gpadc_vbat < 1900){
100020ec:	1467f463          	bgeu	a5,t1,10002234 <GPADC_GetConversionVoltage+0x1fc>
    else if (1900 <= g_gpadc_vbat && g_gpadc_vbat < 3300){
100020f0:	89430793          	addi	a5,t1,-1900
100020f4:	07c2                	slli	a5,a5,0x10
100020f6:	83c1                	srli	a5,a5,0x10
100020f8:	57700593          	li	a1,1399
100020fc:	12f5e663          	bltu	a1,a5,10002228 <GPADC_GetConversionVoltage+0x1f0>
        vbat_column = (g_gpadc_vbat - 1900)/100;
10002100:	06400593          	li	a1,100
10002104:	02b345b3          	div	a1,t1,a1
        voltage_line = 33;
10002108:	02100793          	li	a5,33
        vbat_column = (g_gpadc_vbat - 1900)/100;
1000210c:	15b5                	addi	a1,a1,-19
1000210e:	05c2                	slli	a1,a1,0x10
10002110:	81c1                	srli	a1,a1,0x10
    if(voltage < 3350){
10002112:	04c56363          	bltu	a0,a2,10002158 <GPADC_GetConversionVoltage+0x120>
        voltage_line = ((voltage + 50) / 100)-1;
10002116:	06400513          	li	a0,100
1000211a:	03260793          	addi	a5,a2,50
1000211e:	02a7c7b3          	div	a5,a5,a0
        if((voltage+50) > div_max[div_sel]){
10002122:	00171513          	slli	a0,a4,0x1
10002126:	01050413          	addi	s0,a0,16
1000212a:	940a                	add	s0,s0,sp
1000212c:	ff045403          	lhu	s0,-16(s0)
10002130:	03160393          	addi	t2,a2,49
        voltage_line = ((voltage + 50) / 100)-1;
10002134:	07c2                	slli	a5,a5,0x10
10002136:	83c1                	srli	a5,a5,0x10
        if((voltage+50) > div_max[div_sel]){
10002138:	0883df63          	bge	t2,s0,100021d6 <GPADC_GetConversionVoltage+0x19e>
        voltage_line = ((voltage + 50) / 100)-1;
1000213c:	17fd                	addi	a5,a5,-1
        if((voltage-50) < div_min[div_sel]){
1000213e:	0541                	addi	a0,a0,16
10002140:	950a                	add	a0,a0,sp
10002142:	ff855403          	lhu	s0,-8(a0)
            voltage_line -= 1;
10002146:	07c2                	slli	a5,a5,0x10
        if((voltage-50) < div_min[div_sel]){
10002148:	fcf60393          	addi	t2,a2,-49
            voltage_line -= 1;
1000214c:	83c1                	srli	a5,a5,0x10
        if((voltage-50) < div_min[div_sel]){
1000214e:	00744563          	blt	s0,t2,10002158 <GPADC_GetConversionVoltage+0x120>
            voltage_line += 1;
10002152:	0785                	addi	a5,a5,1
10002154:	07c2                	slli	a5,a5,0x10
10002156:	83c1                	srli	a5,a5,0x10
    if (g_gpadc_vbat <= 1900){
10002158:	76c00513          	li	a0,1900
1000215c:	06656f63          	bltu	a0,t1,100021da <GPADC_GetConversionVoltage+0x1a2>
        offset = gpadc_voltoffset[voltage_line][0];
10002160:	45bd                	li	a1,15
10002162:	02b787b3          	mul	a5,a5,a1
10002166:	9796                	add	a5,a5,t0
10002168:	00078503          	lb	a0,0(a5)
    voltage = voltage + offset;
1000216c:	9532                	add	a0,a0,a2
        volt = gpadc_InternalSearchVoltageOffset(volt, div_sel);
1000216e:	0542                	slli	a0,a0,0x10
10002170:	8541                	srai	a0,a0,0x10
        if ((div_sel != 0) && (vip_sel == GPADC_CHANNEL_GPIO15)){
10002172:	cf01                	beqz	a4,1000218a <GPADC_GetConversionVoltage+0x152>
10002174:	4791                	li	a5,4
10002176:	00f69a63          	bne	a3,a5,1000218a <GPADC_GetConversionVoltage+0x152>
            volt = volt*1000/995;
1000217a:	3e800793          	li	a5,1000
1000217e:	02f50533          	mul	a0,a0,a5
10002182:	3e300793          	li	a5,995
10002186:	02f54533          	div	a0,a0,a5
    if(volt < 0) volt = 0;
1000218a:	fff54793          	not	a5,a0
1000218e:	87fd                	srai	a5,a5,0x1f
10002190:	8d7d                	and	a0,a0,a5
10002192:	b5e5                	j	1000207a <GPADC_GetConversionVoltage+0x42>
        } else if(div_sel == 1){
10002194:	4785                	li	a5,1
10002196:	00f71b63          	bne	a4,a5,100021ac <GPADC_GetConversionVoltage+0x174>
            a = g_gpadc_div2_a;
1000219a:	200027b7          	lui	a5,0x20002
1000219e:	f1c7a603          	lw	a2,-228(a5) # 20001f1c <g_gpadc_div2_a>
            b = g_gpadc_div2_b;
100021a2:	200027b7          	lui	a5,0x20002
100021a6:	f187a783          	lw	a5,-232(a5) # 20001f18 <g_gpadc_div2_b>
100021aa:	bdd5                	j	1000209e <GPADC_GetConversionVoltage+0x66>
        } else if(div_sel == 2){
100021ac:	4789                	li	a5,2
100021ae:	00f71b63          	bne	a4,a5,100021c4 <GPADC_GetConversionVoltage+0x18c>
            a = g_gpadc_div3_a;
100021b2:	200027b7          	lui	a5,0x20002
100021b6:	f147a603          	lw	a2,-236(a5) # 20001f14 <g_gpadc_div3_a>
            b = g_gpadc_div3_b;
100021ba:	200027b7          	lui	a5,0x20002
100021be:	f107a783          	lw	a5,-240(a5) # 20001f10 <g_gpadc_div3_b>
100021c2:	bdf1                	j	1000209e <GPADC_GetConversionVoltage+0x66>
            a = g_gpadc_div4_a;
100021c4:	200027b7          	lui	a5,0x20002
100021c8:	f0c7a603          	lw	a2,-244(a5) # 20001f0c <g_gpadc_div4_a>
            b = g_gpadc_div4_b;
100021cc:	200027b7          	lui	a5,0x20002
100021d0:	f087a783          	lw	a5,-248(a5) # 20001f08 <g_gpadc_div4_b>
100021d4:	b5e9                	j	1000209e <GPADC_GetConversionVoltage+0x66>
            voltage_line -= 1;
100021d6:	17f9                	addi	a5,a5,-2
100021d8:	b79d                	j	1000213e <GPADC_GetConversionVoltage+0x106>
    else if (g_gpadc_vbat >= 3250){
100021da:	6505                	lui	a0,0x1
100021dc:	cb150513          	addi	a0,a0,-847 # cb1 <__STACK_SIZE+0x9b1>
100021e0:	00657963          	bgeu	a0,t1,100021f2 <GPADC_GetConversionVoltage+0x1ba>
        offset = gpadc_voltoffset[voltage_line][14];
100021e4:	45bd                	li	a1,15
100021e6:	02b787b3          	mul	a5,a5,a1
100021ea:	9796                	add	a5,a5,t0
100021ec:	00e78503          	lb	a0,14(a5)
100021f0:	bfb5                	j	1000216c <GPADC_GetConversionVoltage+0x134>
        if ((abs(gpadc_voltoffset[voltage_line][vbat_column] - gpadc_voltoffset[voltage_line][vbat_column+1])) <= 4){
100021f2:	453d                	li	a0,15
100021f4:	02a787b3          	mul	a5,a5,a0
100021f8:	9796                	add	a5,a5,t0
100021fa:	97ae                	add	a5,a5,a1
100021fc:	00078583          	lb	a1,0(a5)
10002200:	00178503          	lb	a0,1(a5)
10002204:	42a1                	li	t0,8
10002206:	40a587b3          	sub	a5,a1,a0
1000220a:	0791                	addi	a5,a5,4
1000220c:	00f2e763          	bltu	t0,a5,1000221a <GPADC_GetConversionVoltage+0x1e2>
            offset = (gpadc_voltoffset[voltage_line][vbat_column] + gpadc_voltoffset[voltage_line][vbat_column+1]) / 2;
10002210:	952e                	add	a0,a0,a1
10002212:	4789                	li	a5,2
10002214:	02f54533          	div	a0,a0,a5
10002218:	bf91                	j	1000216c <GPADC_GetConversionVoltage+0x134>
            offset = gpadc_voltoffset[voltage_line][vbat_column] + (remainder >> 4);
1000221a:	06400513          	li	a0,100
1000221e:	02a37533          	remu	a0,t1,a0
10002222:	8111                	srli	a0,a0,0x4
10002224:	952e                	add	a0,a0,a1
10002226:	b799                	j	1000216c <GPADC_GetConversionVoltage+0x134>
        voltage_line = 33;
10002228:	02100793          	li	a5,33
    if(voltage < 3350){
1000222c:	fac56ce3          	bltu	a0,a2,100021e4 <GPADC_GetConversionVoltage+0x1ac>
        vbat_column = 14;
10002230:	45b9                	li	a1,14
10002232:	b5d5                	j	10002116 <GPADC_GetConversionVoltage+0xde>
        voltage_line = 33;
10002234:	02100793          	li	a5,33
    if(voltage < 3350){
10002238:	f2c564e3          	bltu	a0,a2,10002160 <GPADC_GetConversionVoltage+0x128>
        vbat_column = 0;
1000223c:	4581                	li	a1,0
1000223e:	bde1                	j	10002116 <GPADC_GetConversionVoltage+0xde>

10002240 <gpadc_changeChannel>:
{
10002240:	1171                	addi	sp,sp,-4
10002242:	c006                	sw	ra,0(sp)
    GPADC_ANA->GPADC_CTRL_b.RG_GPADC_VIP_SEL = channel;
10002244:	40040737          	lui	a4,0x40040
10002248:	00475783          	lhu	a5,4(a4) # 40040004 <__StackTop+0x2003c004>
1000224c:	00f57693          	andi	a3,a0,15
10002250:	9bc1                	andi	a5,a5,-16
10002252:	8fd5                	or	a5,a5,a3
10002254:	00f71223          	sh	a5,4(a4)
    if(channel == GPADC_CHANNEL_P_BAT)
10002258:	47a5                	li	a5,9
1000225a:	00f51b63          	bne	a0,a5,10002270 <gpadc_changeChannel+0x30>
        GPADC_ANA->GPADC_CTRL_b.RG_GPADC_ATT_SEL = GPADC_INPUT_DIV3;
1000225e:	00475783          	lhu	a5,4(a4)
10002262:	76e9                	lui	a3,0xffffa
10002264:	16fd                	addi	a3,a3,-1 # ffff9fff <__StackTop+0xdfff5fff>
10002266:	8ff5                	and	a5,a5,a3
10002268:	6691                	lui	a3,0x4
1000226a:	8fd5                	or	a5,a5,a3
1000226c:	00f71223          	sh	a5,4(a4)
    DELAY_US(2);
10002270:	4509                	li	a0,2
10002272:	3635                	jal	10001d9e <clkcal_delayus>
}
10002274:	4082                	lw	ra,0(sp)
  GPADC_DIG->GPADC_INT_CTRL_BYTE[0] = ~ADC_FLAG;
10002276:	400407b7          	lui	a5,0x40040
1000227a:	5771                	li	a4,-4
1000227c:	06e78423          	sb	a4,104(a5) # 40040068 <__StackTop+0x2003c068>
    DELAY_US(2);
10002280:	4509                	li	a0,2
}
10002282:	0111                	addi	sp,sp,4
    DELAY_US(2);
10002284:	b1bff06f          	j	10001d9e <clkcal_delayus>

10002288 <gpadc_get_status>:
  if ((uint8_t)(GPADC_DIG->GPADC_INT_CTRL & ADC_FLAG) != (uint8_t)RESET)
10002288:	400407b7          	lui	a5,0x40040
1000228c:	57bc                	lw	a5,104(a5)
1000228e:	8d7d                	and	a0,a0,a5
}
10002290:	00a03533          	snez	a0,a0
10002294:	8082                	ret

10002296 <gpadc_WaitWorkDone>:
    volatile uint32_t cur_tick = CUR_TIME_TICK_US();
10002296:	420007b7          	lui	a5,0x42000
1000229a:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
{
1000229e:	1161                	addi	sp,sp,-8
100022a0:	c206                	sw	ra,4(sp)
    volatile uint32_t cur_tick = CUR_TIME_TICK_US();
100022a2:	c03e                	sw	a5,0(sp)
    while(gpadc_get_status(GPADC_FLAG_SAMP) == 0 && CUR_TIME_TICK_US() - cur_tick < 2000);
100022a4:	4509                	li	a0,2
100022a6:	37cd                	jal	10002288 <gpadc_get_status>
100022a8:	e919                	bnez	a0,100022be <gpadc_WaitWorkDone+0x28>
100022aa:	420007b7          	lui	a5,0x42000
100022ae:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
100022b2:	4702                	lw	a4,0(sp)
100022b4:	8f99                	sub	a5,a5,a4
100022b6:	7cf00713          	li	a4,1999
100022ba:	fef775e3          	bgeu	a4,a5,100022a4 <gpadc_WaitWorkDone+0xe>
}
100022be:	4092                	lw	ra,4(sp)
100022c0:	0121                	addi	sp,sp,8
100022c2:	8082                	ret

100022c4 <gpadc_start_calibration>:
{
100022c4:	1141                	addi	sp,sp,-16
100022c6:	c422                	sw	s0,8(sp)
	if(g_gpadc_stat)return;
100022c8:	20002437          	lui	s0,0x20002
100022cc:	f2844783          	lbu	a5,-216(s0) # 20001f28 <g_gpadc_stat>
{
100022d0:	c606                	sw	ra,12(sp)
100022d2:	c226                	sw	s1,4(sp)
	if(g_gpadc_stat)return;
100022d4:	18079363          	bnez	a5,1000245a <gpadc_start_calibration+0x196>
	REG_WRT(0x4000006C,0x3);
100022d8:	400004b7          	lui	s1,0x40000
100022dc:	470d                	li	a4,3
    REG_WRT_BITS(0x42002008, 5, 0, 0x1E);
100022de:	420026b7          	lui	a3,0x42002
	REG_WRT(0x4000006C,0x3);
100022e2:	d4f8                	sw	a4,108(s1)
    REG_WRT_BITS(0x42002008, 5, 0, 0x1E);
100022e4:	469c                	lw	a5,8(a3)
100022e6:	fc07f793          	andi	a5,a5,-64
100022ea:	01e7e793          	ori	a5,a5,30
100022ee:	c69c                	sw	a5,8(a3)
	REG_WRT(0x40000050,0x1);
100022f0:	4785                	li	a5,1
	delay_us(1); //Tpens 1us
100022f2:	853e                	mv	a0,a5
	REG_WRT(0x40000050,0x1);
100022f4:	c8bc                	sw	a5,80(s1)
	delay_us(1); //Tpens 1us
100022f6:	0ffff097          	auipc	ra,0xffff
100022fa:	b2c080e7          	jalr	-1236(ra) # 20000e22 <delay_us>
	REG_WRT(0x40000050,0x3);
100022fe:	470d                	li	a4,3
10002300:	c8b8                	sw	a4,80(s1)
	delay_us(5); //Tpls 5us
10002302:	4515                	li	a0,5
10002304:	0ffff097          	auipc	ra,0xffff
10002308:	b1e080e7          	jalr	-1250(ra) # 20000e22 <delay_us>
	REG_WRT(0x40000050,0x7);
1000230c:	471d                	li	a4,7
	delay_us(1); //Tpls 5us
1000230e:	4785                	li	a5,1
	REG_WRT(0x40000050,0x7);
10002310:	c8b8                	sw	a4,80(s1)
	delay_us(1); //Tpls 5us
10002312:	853e                	mv	a0,a5
10002314:	0ffff097          	auipc	ra,0xffff
10002318:	b0e080e7          	jalr	-1266(ra) # 20000e22 <delay_us>
	REG_WRT(0x40000050,0xF);
1000231c:	47bd                	li	a5,15
1000231e:	c8bc                	sw	a5,80(s1)
	delay_us(6); //Tpls 5us
10002320:	4519                	li	a0,6
10002322:	0ffff097          	auipc	ra,0xffff
10002326:	b00080e7          	jalr	-1280(ra) # 20000e22 <delay_us>
    t = *(volatile int *)(0x1f803f30);
1000232a:	1f8047b7          	lui	a5,0x1f804
1000232e:	f307a783          	lw	a5,-208(a5) # 1f803f30 <__etext+0xf7ff1b4>
    if(t == 0xffffffff)
10002332:	577d                	li	a4,-1
    t = *(volatile int *)(0x1f803f30);
10002334:	c03e                	sw	a5,0(sp)
    if(t == 0xffffffff)
10002336:	12e78763          	beq	a5,a4,10002464 <gpadc_start_calibration+0x1a0>
    p = 0;
1000233a:	4601                	li	a2,0
        for(j=0; j<8; j++)
1000233c:	4701                	li	a4,0
            p ^= (((*(q+i))>>j) & 1);
1000233e:	0ff7f313          	zext.b	t1,a5
        for(j=0; j<8; j++)
10002342:	4521                	li	a0,8
            p ^= (((*(q+i))>>j) & 1);
10002344:	40e356b3          	sra	a3,t1,a4
10002348:	8a85                	andi	a3,a3,1
        for(j=0; j<8; j++)
1000234a:	0705                	addi	a4,a4,1
1000234c:	85b2                	mv	a1,a2
            p ^= (((*(q+i))>>j) & 1);
1000234e:	8e35                	xor	a2,a2,a3
        for(j=0; j<8; j++)
10002350:	fea71ae3          	bne	a4,a0,10002344 <gpadc_start_calibration+0x80>
            rfbg = 12;
10002354:	4731                	li	a4,12
        if(otp_check_parity((uint8_t *)(t1 + 0), 1))
10002356:	00d58463          	beq	a1,a3,1000235e <gpadc_start_calibration+0x9a>
            rfbg = (t >> 0) & 0xf;
1000235a:	00f7f713          	andi	a4,a5,15
            p ^= (((*(q+i))>>j) & 1);
1000235e:	00214283          	lbu	t0,2(sp)
    p = 0;
10002362:	4581                	li	a1,0
        for(j=0; j<8; j++)
10002364:	4681                	li	a3,0
10002366:	4321                	li	t1,8
            p ^= (((*(q+i))>>j) & 1);
10002368:	40d2d633          	sra	a2,t0,a3
1000236c:	8a05                	andi	a2,a2,1
        for(j=0; j<8; j++)
1000236e:	0685                	addi	a3,a3,1 # 42002001 <__StackTop+0x21ffe001>
10002370:	852e                	mv	a0,a1
            p ^= (((*(q+i))>>j) & 1);
10002372:	8db1                	xor	a1,a1,a2
        for(j=0; j<8; j++)
10002374:	fe669ae3          	bne	a3,t1,10002368 <gpadc_start_calibration+0xa4>
            aonbg = 0;
10002378:	4681                	li	a3,0
        if(otp_check_parity((uint8_t *)(t1 + 2), 1))
1000237a:	00a60563          	beq	a2,a0,10002384 <gpadc_start_calibration+0xc0>
            aonbg = (t >> 16) & 0xf;
1000237e:	87c1                	srai	a5,a5,0x10
10002380:	00f7f693          	andi	a3,a5,15
    t = *(volatile int*)(0x42002008);
10002384:	42002637          	lui	a2,0x42002
10002388:	461c                	lw	a5,8(a2)
    t &= (~(0xf<<27));
1000238a:	880005b7          	lui	a1,0x88000
1000238e:	15fd                	addi	a1,a1,-1 # 87ffffff <__StackTop+0x67ffbfff>
10002390:	8fed                	and	a5,a5,a1
    t |= (rfbg << 27);
10002392:	076e                	slli	a4,a4,0x1b
10002394:	8fd9                	or	a5,a5,a4
10002396:	c03e                	sw	a5,0(sp)
    *(volatile int*)(0x42002008) = t;
10002398:	c61c                	sw	a5,8(a2)
    t = *(volatile int*)(0x42002008);
1000239a:	461c                	lw	a5,8(a2)
    t = *(volatile int*)(0x40080104);
1000239c:	40080737          	lui	a4,0x40080
100023a0:	10470713          	addi	a4,a4,260 # 40080104 <__StackTop+0x2007c104>
    t >>= 27;
100023a4:	87ed                	srai	a5,a5,0x1b
    t &= 0xf;
100023a6:	8bbd                	andi	a5,a5,15
100023a8:	c03e                	sw	a5,0(sp)
    t = *(volatile int*)(0x40080104);
100023aa:	431c                	lw	a5,0(a4)
    t &= (~(0xf<<14));
100023ac:	fffc4637          	lui	a2,0xfffc4
100023b0:	167d                	addi	a2,a2,-1 # fffc3fff <__StackTop+0xdffbffff>
100023b2:	8ff1                	and	a5,a5,a2
    t |= (aonbg << 14);
100023b4:	06ba                	slli	a3,a3,0xe
100023b6:	8fd5                	or	a5,a5,a3
100023b8:	c03e                	sw	a5,0(sp)
    *(volatile int*)(0x40080104) = t;
100023ba:	c31c                	sw	a5,0(a4)
    t = *(volatile int*)(0x40080104);
100023bc:	431c                	lw	a5,0(a4)
	stasus = gpadc_InternalCalibrationOneRange(&g_gpadc_div1_a, &g_gpadc_div1_b, GPADC_OTP_CALI_DIV1_HIGH, GPADC_OTP_CALI_DIV1_LOW, GPADC_CALI_DIV1_DELTA_HI, GPADC_CALI_DIV1_DELTA_LO);
100023be:	200025b7          	lui	a1,0x20002
100023c2:	1f8047b7          	lui	a5,0x1f804
100023c6:	f3c7a603          	lw	a2,-196(a5) # 1f803f3c <__etext+0xf7ff1c0>
100023ca:	f407a683          	lw	a3,-192(a5)
100023ce:	20002537          	lui	a0,0x20002
100023d2:	f2058593          	addi	a1,a1,-224 # 20001f20 <g_gpadc_div1_b>
100023d6:	f2450513          	addi	a0,a0,-220 # 20001f24 <g_gpadc_div1_a>
100023da:	34c1                	jal	10001e9a <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_div2_a, &g_gpadc_div2_b, GPADC_OTP_CALI_DIV2_HIGH, GPADC_OTP_CALI_DIV2_LOW, GPADC_CALI_DIV2_DELTA_HI, GPADC_CALI_DIV2_DELTA_LO);
100023dc:	1f8047b7          	lui	a5,0x1f804
100023e0:	f447a603          	lw	a2,-188(a5) # 1f803f44 <__etext+0xf7ff1c8>
100023e4:	f487a683          	lw	a3,-184(a5)
100023e8:	200025b7          	lui	a1,0x20002
100023ec:	20002537          	lui	a0,0x20002
100023f0:	f1858593          	addi	a1,a1,-232 # 20001f18 <g_gpadc_div2_b>
100023f4:	f1c50513          	addi	a0,a0,-228 # 20001f1c <g_gpadc_div2_a>
100023f8:	344d                	jal	10001e9a <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_div3_a, &g_gpadc_div3_b, GPADC_OTP_CALI_DIV3_HIGH, GPADC_OTP_CALI_DIV3_LOW, GPADC_CALI_DIV3_DELTA_HI, GPADC_CALI_DIV3_DELTA_LO);
100023fa:	1f8047b7          	lui	a5,0x1f804
100023fe:	f4c7a603          	lw	a2,-180(a5) # 1f803f4c <__etext+0xf7ff1d0>
10002402:	f507a683          	lw	a3,-176(a5)
10002406:	200025b7          	lui	a1,0x20002
1000240a:	20002537          	lui	a0,0x20002
1000240e:	f1058593          	addi	a1,a1,-240 # 20001f10 <g_gpadc_div3_b>
10002412:	f1450513          	addi	a0,a0,-236 # 20001f14 <g_gpadc_div3_a>
10002416:	3451                	jal	10001e9a <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_div4_a, &g_gpadc_div4_b, GPADC_OTP_CALI_DIV4_HIGH, GPADC_OTP_CALI_DIV4_LOW, GPADC_CALI_DIV4_DELTA_HI, GPADC_CALI_DIV4_DELTA_LO);
10002418:	1f8047b7          	lui	a5,0x1f804
1000241c:	f547a603          	lw	a2,-172(a5) # 1f803f54 <__etext+0xf7ff1d8>
10002420:	f587a683          	lw	a3,-168(a5)
10002424:	200025b7          	lui	a1,0x20002
10002428:	20002537          	lui	a0,0x20002
1000242c:	f0858593          	addi	a1,a1,-248 # 20001f08 <g_gpadc_div4_b>
10002430:	f0c50513          	addi	a0,a0,-244 # 20001f0c <g_gpadc_div4_a>
10002434:	349d                	jal	10001e9a <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_vbat_a, &g_gpadc_vbat_b, GPADC_OTP_CALI_VBAT_HIGH, GPADC_OTP_CALI_VBAT_LOW, GPADC_CALI_VBAT_DELTA_HI, GPADC_CALI_VBAT_DELTA_LO);
10002436:	1f8047b7          	lui	a5,0x1f804
1000243a:	f707a603          	lw	a2,-144(a5) # 1f803f70 <__etext+0xf7ff1f4>
1000243e:	f747a683          	lw	a3,-140(a5)
10002442:	200025b7          	lui	a1,0x20002
10002446:	20002537          	lui	a0,0x20002
1000244a:	f0058593          	addi	a1,a1,-256 # 20001f00 <g_gpadc_vbat_b>
1000244e:	f0450513          	addi	a0,a0,-252 # 20001f04 <g_gpadc_vbat_a>
10002452:	34a1                	jal	10001e9a <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    g_gpadc_stat = 1;
10002454:	4785                	li	a5,1
10002456:	f2f40423          	sb	a5,-216(s0)
}
1000245a:	40b2                	lw	ra,12(sp)
1000245c:	4422                	lw	s0,8(sp)
1000245e:	4492                	lw	s1,4(sp)
10002460:	0141                	addi	sp,sp,16
10002462:	8082                	ret
        aonbg = 2;
10002464:	4689                	li	a3,2
        rfbg = 10;
10002466:	4729                	li	a4,10
10002468:	bf31                	j	10002384 <gpadc_start_calibration+0xc0>

1000246a <gpadc_get_sample>:
{
1000246a:	1111                	addi	sp,sp,-28
1000246c:	ca22                	sw	s0,20(sp)
    gpadc_ctrl = GPADC_ANA->GPADC_CTRL;
1000246e:	40040437          	lui	s0,0x40040
10002472:	00445703          	lhu	a4,4(s0) # 40040004 <__StackTop+0x2003c004>
    gpadc_changeChannel(adc_ch);
10002476:	0ff57513          	zext.b	a0,a0
{
1000247a:	cc06                	sw	ra,24(sp)
    gpadc_ctrl = GPADC_ANA->GPADC_CTRL;
1000247c:	01071793          	slli	a5,a4,0x10
10002480:	83c1                	srli	a5,a5,0x10
10002482:	c03e                	sw	a5,0(sp)
    gpadc_clk_ctrl = GPADC_DIG->GPADC_CLK_CTRL;
10002484:	583c                	lw	a5,112(s0)
{
10002486:	c826                	sw	s1,16(sp)
    gpadc_clk_ctrl = GPADC_DIG->GPADC_CLK_CTRL;
10002488:	c43e                	sw	a5,8(sp)
    gpadc_action = GPADC_DIG->GPADC_ACTION;
1000248a:	503c                	lw	a5,96(s0)
    gpadc_cmd = GPADC_ANA->GPADC_EN;
1000248c:	00044703          	lbu	a4,0(s0)
    gpadc_action = GPADC_DIG->GPADC_ACTION;
10002490:	c63e                	sw	a5,12(sp)
    gpadc_cmd = GPADC_ANA->GPADC_EN;
10002492:	0ff77793          	zext.b	a5,a4
10002496:	c23e                	sw	a5,4(sp)
    gpadc_changeChannel(adc_ch);
10002498:	3365                	jal	10002240 <gpadc_changeChannel>
    GPADC_DIG->GPADC_CLK_CTRL = 0x30E;
1000249a:	30e00713          	li	a4,782
1000249e:	d838                	sw	a4,112(s0)
    GPADC_DIG->GPADC_ACTION = 0x7002;
100024a0:	671d                	lui	a4,0x7
100024a2:	0709                	addi	a4,a4,2 # 7002 <__RAM_SIZE+0x3002>
100024a4:	d038                	sw	a4,96(s0)
    GPADC_ANA->GPADC_EN = 0x0002;
100024a6:	4709                	li	a4,2
100024a8:	00e40023          	sb	a4,0(s0)
  if (NewState != DISABLE)
100024ac:	3af9                	jal	10001e8a <ADC_SoftwareStartConvCmd.part.0>
    gpadc_WaitWorkDone();
100024ae:	33e5                	jal	10002296 <gpadc_WaitWorkDone>
    return GPADC_DIG->GPADC_SAMP;
100024b0:	5468                	lw	a0,108(s0)
    vip_sel = ((GPADC_ANA->GPADC_CTRL) >>  0) & 0x0f;
100024b2:	00445703          	lhu	a4,4(s0)
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x3;
100024b6:	00445783          	lhu	a5,4(s0)
    if (vip_sel == GPADC_CHANNEL_P_BAT)
100024ba:	46a5                	li	a3,9
100024bc:	8b3d                	andi	a4,a4,15
100024be:	02d70863          	beq	a4,a3,100024ee <gpadc_get_sample+0x84>
100024c2:	07c2                	slli	a5,a5,0x10
100024c4:	83c1                	srli	a5,a5,0x10
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x3;
100024c6:	83b5                	srli	a5,a5,0xd
100024c8:	0037f493          	andi	s1,a5,3
        for(int i=0; i<4; i++)
100024cc:	4401                	li	s0,0
  if (NewState != DISABLE)
100024ce:	3a75                	jal	10001e8a <ADC_SoftwareStartConvCmd.part.0>
            gpadc_WaitWorkDone();
100024d0:	33d9                	jal	10002296 <gpadc_WaitWorkDone>
            volt = GPADC_GetConversionVoltage();
100024d2:	369d                	jal	10002038 <GPADC_GetConversionVoltage>
100024d4:	872a                	mv	a4,a0
100024d6:	86aa                	mv	a3,a0
            if(((div_sel == 0) && (volt >= GPADC_DIV1_VALID_MIN) && (volt <= GPADC_DIV1_VALID_MAX)) ||
100024d8:	e8b5                	bnez	s1,1000254c <gpadc_get_sample+0xe2>
100024da:	08c00793          	li	a5,140
100024de:	04a7d063          	bge	a5,a0,1000251e <gpadc_get_sample+0xb4>
            else if(volt <= GPADC_DIV2_VALID_MAX)   div_sel = 1;
100024e2:	6a400693          	li	a3,1700
100024e6:	4485                	li	s1,1
100024e8:	08e6de63          	bge	a3,a4,10002584 <gpadc_get_sample+0x11a>
100024ec:	a89d                	j	10002562 <gpadc_get_sample+0xf8>
        a = g_gpadc_vbat_a;
100024ee:	200027b7          	lui	a5,0x20002
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
100024f2:	f047a783          	lw	a5,-252(a5) # 20001f04 <g_gpadc_vbat_a>
    samp = gpadc_GetConversionValue();
100024f6:	0542                	slli	a0,a0,0x10
100024f8:	8141                	srli	a0,a0,0x10
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
100024fa:	02f50533          	mul	a0,a0,a5
        b = g_gpadc_vbat_b;
100024fe:	200027b7          	lui	a5,0x20002
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
10002502:	f007a783          	lw	a5,-256(a5) # 20001f00 <g_gpadc_vbat_b>
10002506:	953e                	add	a0,a0,a5
10002508:	6785                	lui	a5,0x1
1000250a:	02f54533          	div	a0,a0,a5
        volt = gpadc_InternalSearchBATVoltageOffset(volt);
1000250e:	0542                	slli	a0,a0,0x10
10002510:	8141                	srli	a0,a0,0x10
10002512:	3219                	jal	10001e18 <gpadc_InternalSearchBATVoltageOffset>
        g_gpadc_vbat = volt;
10002514:	200027b7          	lui	a5,0x20002
        volt = gpadc_InternalSearchBATVoltageOffset(volt);
10002518:	86aa                	mv	a3,a0
        g_gpadc_vbat = volt;
1000251a:	eea79e23          	sh	a0,-260(a5) # 20001efc <g_gpadc_vbat>
    GPADC_ANA->GPADC_CTRL = gpadc_ctrl;
1000251e:	4702                	lw	a4,0(sp)
10002520:	400407b7          	lui	a5,0x40040
    if(volt < 0) volt = 0;
10002524:	fff6c513          	not	a0,a3
    GPADC_ANA->GPADC_CTRL = gpadc_ctrl;
10002528:	00e79223          	sh	a4,4(a5) # 40040004 <__StackTop+0x2003c004>
    GPADC_DIG->GPADC_CLK_CTRL = gpadc_clk_ctrl;
1000252c:	4722                	lw	a4,8(sp)
}
1000252e:	40e2                	lw	ra,24(sp)
10002530:	4452                	lw	s0,20(sp)
    GPADC_DIG->GPADC_CLK_CTRL = gpadc_clk_ctrl;
10002532:	dbb8                	sw	a4,112(a5)
    GPADC_DIG->GPADC_ACTION = gpadc_action;
10002534:	4732                	lw	a4,12(sp)
    if(volt < 0) volt = 0;
10002536:	857d                	srai	a0,a0,0x1f
10002538:	8d75                	and	a0,a0,a3
    GPADC_DIG->GPADC_ACTION = gpadc_action;
1000253a:	d3b8                	sw	a4,96(a5)
    GPADC_ANA->GPADC_EN = gpadc_cmd;
1000253c:	4712                	lw	a4,4(sp)
    return volt;
1000253e:	0542                	slli	a0,a0,0x10
}
10002540:	44c2                	lw	s1,16(sp)
    GPADC_ANA->GPADC_EN = gpadc_cmd;
10002542:	00e78023          	sb	a4,0(a5)
    return volt;
10002546:	8141                	srli	a0,a0,0x10
}
10002548:	0171                	addi	sp,sp,28
1000254a:	8082                	ret
            if(((div_sel == 0) && (volt >= GPADC_DIV1_VALID_MIN) && (volt <= GPADC_DIV1_VALID_MAX)) ||
1000254c:	4585                	li	a1,1
1000254e:	06b49963          	bne	s1,a1,100025c0 <gpadc_get_sample+0x156>
                ((div_sel == 1) && (volt >= GPADC_DIV2_VALID_MIN) && (volt <= GPADC_DIV2_VALID_MAX)) ||
10002552:	07700793          	li	a5,119
10002556:	06a7d163          	bge	a5,a0,100025b8 <gpadc_get_sample+0x14e>
1000255a:	6a400793          	li	a5,1700
1000255e:	fca7d0e3          	bge	a5,a0,1000251e <gpadc_get_sample+0xb4>
            else if(volt <= GPADC_DIV3_VALID_MAX)   div_sel = 2;
10002562:	6785                	lui	a5,0x1
10002564:	a2878793          	addi	a5,a5,-1496 # a28 <__STACK_SIZE+0x728>
            else                                    div_sel = 3;
10002568:	00e7a4b3          	slt	s1,a5,a4
1000256c:	0489                	addi	s1,s1,2 # 40000002 <__StackTop+0x1fffc002>
1000256e:	a819                	j	10002584 <gpadc_get_sample+0x11a>
                ((div_sel == 2) && (volt >= GPADC_DIV3_VALID_MIN) && (volt <= GPADC_DIV3_VALID_MAX)) ||
10002570:	63f00793          	li	a5,1599
10002574:	02e7dc63          	bge	a5,a4,100025ac <gpadc_get_sample+0x142>
10002578:	6785                	lui	a5,0x1
1000257a:	a2878793          	addi	a5,a5,-1496 # a28 <__STACK_SIZE+0x728>
                ((div_sel == 3) && (volt >= GPADC_DIV4_VALID_MIN) && (volt <= GPADC_DIV4_VALID_MAX)))
1000257e:	fae7d0e3          	bge	a5,a4,1000251e <gpadc_get_sample+0xb4>
            else                                    div_sel = 3;
10002582:	448d                	li	s1,3
            int t = GPADC_ANA->GPADC_CTRL;
10002584:	400405b7          	lui	a1,0x40040
10002588:	0045d683          	lhu	a3,4(a1) # 40040004 <__StackTop+0x2003c004>
            t &= (~(3 << 13));
1000258c:	7769                	lui	a4,0xffffa
1000258e:	177d                	addi	a4,a4,-1 # ffff9fff <__StackTop+0xdfff5fff>
10002590:	8ef9                	and	a3,a3,a4
            t |= (div_sel << 13);
10002592:	00d49713          	slli	a4,s1,0xd
            GPADC_ANA->GPADC_CTRL = t;
10002596:	8f55                	or	a4,a4,a3
10002598:	00e59223          	sh	a4,4(a1)
            DELAY_US(2); // wait settle
1000259c:	4509                	li	a0,2
1000259e:	801ff0ef          	jal	10001d9e <clkcal_delayus>
            if(i == 3) volt =0;//return 0xffff; // error value
100025a2:	470d                	li	a4,3
100025a4:	00e40c63          	beq	s0,a4,100025bc <gpadc_get_sample+0x152>
        for(int i=0; i<4; i++)
100025a8:	0405                	addi	s0,s0,1
100025aa:	b715                	j	100024ce <gpadc_get_sample+0x64>
            if(volt <= GPADC_DIV1_VALID_MAX)        div_sel = 0;
100025ac:	08c00693          	li	a3,140
100025b0:	4481                	li	s1,0
100025b2:	fce6d9e3          	bge	a3,a4,10002584 <gpadc_get_sample+0x11a>
100025b6:	b735                	j	100024e2 <gpadc_get_sample+0x78>
100025b8:	4481                	li	s1,0
100025ba:	b7e9                	j	10002584 <gpadc_get_sample+0x11a>
            if(i == 3) volt =0;//return 0xffff; // error value
100025bc:	4681                	li	a3,0
100025be:	b785                	j	1000251e <gpadc_get_sample+0xb4>
                ((div_sel == 1) && (volt >= GPADC_DIV2_VALID_MIN) && (volt <= GPADC_DIV2_VALID_MAX)) ||
100025c0:	4589                	li	a1,2
100025c2:	fab487e3          	beq	s1,a1,10002570 <gpadc_get_sample+0x106>
                ((div_sel == 3) && (volt >= GPADC_DIV4_VALID_MIN) && (volt <= GPADC_DIV4_VALID_MAX)))
100025c6:	6785                	lui	a5,0x1
100025c8:	9c378793          	addi	a5,a5,-1597 # 9c3 <__STACK_SIZE+0x6c3>
100025cc:	fee7d0e3          	bge	a5,a4,100025ac <gpadc_get_sample+0x142>
100025d0:	6785                	lui	a5,0x1
100025d2:	fa078793          	addi	a5,a5,-96 # fa0 <__STACK_SIZE+0xca0>
100025d6:	b765                	j	1000257e <gpadc_get_sample+0x114>

100025d8 <gpadc_LDOInit>:
 * - Set VCORE to 0.95V (0x06 << 8)
 */
void gpadc_LDOInit(void)
{
    uint32_t reg_val;
    REG_GPADC_LDO_EN |= 0x303; // ldo_en=1
100025d8:	42002737          	lui	a4,0x42002
100025dc:	00474783          	lbu	a5,4(a4) # 42002004 <__StackTop+0x21ffe004>
    reg_val = REG_GPADC_LDO_VC;
    reg_val &= ~(0x1f << 8);
100025e0:	76f9                	lui	a3,0xffffe
100025e2:	0ff68693          	addi	a3,a3,255 # ffffe0ff <__StackTop+0xdfffa0ff>
100025e6:	0037e793          	ori	a5,a5,3
    REG_GPADC_LDO_EN |= 0x303; // ldo_en=1
100025ea:	00f70223          	sb	a5,4(a4)
    reg_val = REG_GPADC_LDO_VC;
100025ee:	40080737          	lui	a4,0x40080
100025f2:	10470713          	addi	a4,a4,260 # 40080104 <__StackTop+0x2007c104>
100025f6:	431c                	lw	a5,0(a4)
    reg_val &= ~(0x1f << 8);
100025f8:	8ff5                	and	a5,a5,a3
    reg_val |= (0x06 << 8);
100025fa:	6007e793          	ori	a5,a5,1536
	REG_GPADC_LDO_VC = reg_val; // adda vc 0.95V
100025fe:	c31c                	sw	a5,0(a4)
}
10002600:	8082                	ret

10002602 <gpadc_channel_Init>:
 * 3. Apply hardware configuration
 * 4. Perform ADC calibration
 * 5. Enable ADC module
 */
void gpadc_channel_Init(GPADC_ChannelTypeDef channel)
{
10002602:	fd810113          	addi	sp,sp,-40
10002606:	d206                	sw	ra,36(sp)
10002608:	d022                	sw	s0,32(sp)
1000260a:	842a                	mv	s0,a0
    gpadc_LDOInit();
1000260c:	37f1                	jal	100025d8 <gpadc_LDOInit>
    GPADC_InitTypeDef GPADC_InitStruct;
    gpadc_structInit(&GPADC_InitStruct);
1000260e:	850a                	mv	a0,sp
10002610:	3ae5                	jal	10002008 <gpadc_structInit>

    GPADC_InitStruct.GPADC_InputDivide = GPADC_INPUT_DIV4;
10002612:	478d                	li	a5,3
10002614:	00f10023          	sb	a5,0(sp)
    GPADC_InitStruct.GPADC_DiffEN = DISABLE;
    GPADC_InitStruct.GPADC_PositiveInputChannel = channel;
    GPADC_InitStruct.GPADC_AverageWindow = GPADC_AVG_NUM_128;
10002618:	479d                	li	a5,7
    GPADC_InitStruct.GPADC_PositiveInputChannel = channel;
1000261a:	008104a3          	sb	s0,9(sp)
    GPADC_InitStruct.GPADC_AverageWindow = GPADC_AVG_NUM_128;
1000261e:	00f10523          	sb	a5,10(sp)
    GPADC_InitStruct.GPADC_DiffEN = DISABLE;
10002622:	c202                	sw	zero,4(sp)
    GPADC_InitStruct.GPADC_ContinueMode = DISABLE;
10002624:	ca02                	sw	zero,20(sp)
	gpadc_start_calibration();
10002626:	3979                	jal	100022c4 <gpadc_start_calibration>
    gpadc_init(&GPADC_InitStruct);
10002628:	850a                	mv	a0,sp
1000262a:	3855                	jal	10001ede <gpadc_init>
    gpadc_cmd(ENABLE); // enable
}
1000262c:	5402                	lw	s0,32(sp)
1000262e:	5092                	lw	ra,36(sp)
10002630:	02810113          	addi	sp,sp,40
10002634:	83dff06f          	j	10001e70 <gpadc_cmd.part.0>

10002638 <gpio_set_func>:
 * @note This function directly writes to the GPIO configuration register.
 *       Bit[7:5]: Mode selection, Bit[4:0]: Function selection
 */
void gpio_set_func(ENUM_GPIO_PIN pin, uint8_t func_code)
{
    if(!VALID_PIN(pin)) return;
10002638:	47dd                	li	a5,23
1000263a:	00a7e963          	bltu	a5,a0,1000264c <gpio_set_func+0x14>

    /* Direct register access with boundary check */
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
1000263e:	400107b7          	lui	a5,0x40010
10002642:	20078793          	addi	a5,a5,512 # 40010200 <__StackTop+0x2000c200>
10002646:	953e                	add	a0,a0,a5
10002648:	00b50023          	sb	a1,0(a0)
}
1000264c:	8082                	ret

1000264e <gpio_set_output>:
 * @brief Configure GPIO pins as output and set initial state
 * @param gpio_bits Bitmask of GPIO pins to configure
 * @param state Initial output state (GPIO_HIGH/GPIO_LOW)
 */
void gpio_set_output(uint32_t gpio_bits,uint8_t state)
{
1000264e:	1141                	addi	sp,sp,-16
10002650:	c422                	sw	s0,8(sp)
10002652:	c226                	sw	s1,4(sp)
10002654:	c606                	sw	ra,12(sp)
10002656:	842a                	mv	s0,a0
10002658:	872e                	mv	a4,a1
    /* Set GPIO mode to floating input (base configuration) */
	uint32_t cfg_val =  GPIO_MODE_IN_FLOATING;
    for (int pin = 0; pin < GPIO_MAX; pin++)
1000265a:	4481                	li	s1,0
    {
		if(gpio_bits & PIN_TO_MASK(pin))
1000265c:	009457b3          	srl	a5,s0,s1
10002660:	8b85                	andi	a5,a5,1
10002662:	c791                	beqz	a5,1000266e <gpio_set_output+0x20>

        gpio_set_func(pin, cfg_val);
10002664:	4581                	li	a1,0
10002666:	8526                	mv	a0,s1
10002668:	c03a                	sw	a4,0(sp)
1000266a:	37f9                	jal	10002638 <gpio_set_func>
1000266c:	4702                	lw	a4,0(sp)
    for (int pin = 0; pin < GPIO_MAX; pin++)
1000266e:	0485                	addi	s1,s1,1
10002670:	47e1                	li	a5,24
10002672:	fef495e3          	bne	s1,a5,1000265c <gpio_set_output+0xe>
    }

    /* Update output registers */
    GPIO_INOUT->GPIO_OE |= gpio_bits;
10002676:	400107b7          	lui	a5,0x40010
1000267a:	5b94                	lw	a3,48(a5)
1000267c:	8ec1                	or	a3,a3,s0
1000267e:	db94                	sw	a3,48(a5)
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | gpio_bits) : (GPIO_INOUT->GPIO_O & ~gpio_bits);
10002680:	cb09                	beqz	a4,10002692 <gpio_set_output+0x44>
10002682:	43b8                	lw	a4,64(a5)
10002684:	8c59                	or	s0,s0,a4
}
10002686:	40b2                	lw	ra,12(sp)
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | gpio_bits) : (GPIO_INOUT->GPIO_O & ~gpio_bits);
10002688:	c3a0                	sw	s0,64(a5)
}
1000268a:	4422                	lw	s0,8(sp)
1000268c:	4492                	lw	s1,4(sp)
1000268e:	0141                	addi	sp,sp,16
10002690:	8082                	ret
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | gpio_bits) : (GPIO_INOUT->GPIO_O & ~gpio_bits);
10002692:	43b8                	lw	a4,64(a5)
10002694:	fff44413          	not	s0,s0
10002698:	8c79                	and	s0,s0,a4
1000269a:	b7f5                	j	10002686 <gpio_set_output+0x38>

1000269c <gpio_set_input>:
 * @param mode Input mode configuration (pull-up/pull-down/etc)
 * 
 * @see ENUM_GPIO_MODE for available input modes
 */
void gpio_set_input(uint32_t gpio_bits,ENUM_GPIO_MODE mode)
{
1000269c:	1141                	addi	sp,sp,-16
1000269e:	c422                	sw	s0,8(sp)
100026a0:	c226                	sw	s1,4(sp)
100026a2:	c606                	sw	ra,12(sp)
100026a4:	842a                	mv	s0,a0
	uint32_t cfg_val = (mode&0xE0)| 0x0;
100026a6:	0e05f593          	andi	a1,a1,224
    for (int i = 0; i < GPIO_MAX; i++)
100026aa:	4481                	li	s1,0
    {
		if(gpio_bits&(0x1<<i))
100026ac:	4785                	li	a5,1
100026ae:	009797b3          	sll	a5,a5,s1
100026b2:	8fe1                	and	a5,a5,s0
100026b4:	c789                	beqz	a5,100026be <gpio_set_input+0x22>

        gpio_set_func(i, cfg_val);
100026b6:	8526                	mv	a0,s1
100026b8:	c02e                	sw	a1,0(sp)
100026ba:	3fbd                	jal	10002638 <gpio_set_func>
100026bc:	4582                	lw	a1,0(sp)
    for (int i = 0; i < GPIO_MAX; i++)
100026be:	0485                	addi	s1,s1,1
100026c0:	47e1                	li	a5,24
100026c2:	fef495e3          	bne	s1,a5,100026ac <gpio_set_input+0x10>
    }

	GPIO_INOUT->GPIO_OE &=~gpio_bits;
100026c6:	400107b7          	lui	a5,0x40010
100026ca:	5b98                	lw	a4,48(a5)
100026cc:	fff44413          	not	s0,s0
}
100026d0:	40b2                	lw	ra,12(sp)
	GPIO_INOUT->GPIO_OE &=~gpio_bits;
100026d2:	8c79                	and	s0,s0,a4
100026d4:	db80                	sw	s0,48(a5)
}
100026d6:	4422                	lw	s0,8(sp)
100026d8:	4492                	lw	s1,4(sp)
100026da:	0141                	addi	sp,sp,16
100026dc:	8082                	ret

100026de <gpio_read_bits>:
 *         - 0：
 */
uint8_t gpio_read_bits(uint32_t gpio_bits)
{
	uint8_t ret = 0;
	uint32_t read_gpio_val = GPIO_INOUT->GPIO_I;
100026de:	400107b7          	lui	a5,0x40010
100026e2:	539c                	lw	a5,32(a5)
	if(gpio_bits&read_gpio_val)
100026e4:	8d7d                	and	a0,a0,a5
		ret = 1;
	else
		ret = 0;
	return ret;
}
100026e6:	00a03533          	snez	a0,a0
100026ea:	8082                	ret

100026ec <gpio_interrupt_config>:

void gpio_interrupt_config(uint32_t gpio_bits,GPIO_IT_TYPE_E int_type)
{

	GPIO_INTR->GPIO_IE |= gpio_bits;
100026ec:	400107b7          	lui	a5,0x40010
100026f0:	14078793          	addi	a5,a5,320 # 40010140 <__StackTop+0x2000c140>
100026f4:	4398                	lw	a4,0(a5)
__STATIC_INLINE void csi_vic_set_prio(int32_t IRQn, uint32_t priority)
{
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));

    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
100026f6:	e08016b7          	lui	a3,0xe0801
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
100026fa:	4621                	li	a2,8
100026fc:	8f49                	or	a4,a4,a0
100026fe:	c398                	sw	a4,0(a5)
	
	*(uint32_t*)(GPIO_INTR_BASE + int_type) |= gpio_bits;
10002700:	97ae                	add	a5,a5,a1
10002702:	4398                	lw	a4,0(a5)
10002704:	8f49                	or	a4,a4,a0
10002706:	c398                	sw	a4,0(a5)
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
10002708:	e08007b7          	lui	a5,0xe0800
1000270c:	43dc                	lw	a5,4(a5)
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
1000270e:	0ff00713          	li	a4,255
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
10002712:	83d5                	srli	a5,a5,0x15
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10002714:	8bbd                	andi	a5,a5,15
10002716:	8e1d                	sub	a2,a2,a5
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10002718:	0836c783          	lbu	a5,131(a3) # e0801083 <__StackTop+0xc07fd083>
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
1000271c:	00c71733          	sll	a4,a4,a2
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10002720:	fff74713          	not	a4,a4
10002724:	8ff9                	and	a5,a5,a4
10002726:	470d                	li	a4,3
10002728:	00c71733          	sll	a4,a4,a2
1000272c:	8fd9                	or	a5,a5,a4
1000272e:	0ff7f793          	zext.b	a5,a5
10002732:	08f681a3          	sb	a5,131(a3)
    CLIC->CLICINT[IRQn].IE |= CLIC_INTIE_IE_Msk;
10002736:	0816c783          	lbu	a5,129(a3)
1000273a:	0017e793          	ori	a5,a5,1
1000273e:	08f680a3          	sb	a5,129(a3)
	
	NVIC_SetPriority(GPIO_IRQn, IRQ_HIGH_PRIORITY);
	NVIC_EnableIRQ(GPIO_IRQn);

}
10002742:	8082                	ret

10002744 <gpio_get_int_status>:
uint32_t gpio_get_int_status(void)
{
	return GPIO_INTR->GPIO_MIS;
10002744:	400107b7          	lui	a5,0x40010
10002748:	14078793          	addi	a5,a5,320 # 40010140 <__StackTop+0x2000c140>
1000274c:	5388                	lw	a0,32(a5)
}
1000274e:	8082                	ret

10002750 <gpio_int_clear>:
void gpio_int_clear(uint32_t gpio_bits)
{
	GPIO_INTR->GPIO_MIS |= gpio_bits;;
10002750:	400107b7          	lui	a5,0x40010
10002754:	14078793          	addi	a5,a5,320 # 40010140 <__StackTop+0x2000c140>
10002758:	5398                	lw	a4,32(a5)
1000275a:	8f49                	or	a4,a4,a0
1000275c:	d398                	sw	a4,32(a5)
	GPIO_INTR->GPIO_IS |= gpio_bits;
1000275e:	4b98                	lw	a4,16(a5)
10002760:	8f49                	or	a4,a4,a0
10002762:	cb98                	sw	a4,16(a5)
}
10002764:	8082                	ret

10002766 <timer_enable>:
 * 
 * @note Accesses CTRL register at offset 0x08 per timer instance
 */
void timer_enable(ENUM_TIMER TIMERx)
{
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  |= ENABLE ;
10002766:	47d1                	li	a5,20
10002768:	02f50533          	mul	a0,a0,a5
1000276c:	410087b7          	lui	a5,0x41008
10002770:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
10002772:	953e                	add	a0,a0,a5
10002774:	411c                	lw	a5,0(a0)
10002776:	0017e793          	ori	a5,a5,1
1000277a:	c11c                	sw	a5,0(a0)
}
1000277c:	8082                	ret

1000277e <timer_disable>:
 * @brief Disable timer peripheral
 * @param TIMERx Timer instance (TIMER0-TIMER7)
 */
void timer_disable(ENUM_TIMER TIMERx)
{
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  &= ~ENABLE;
1000277e:	47d1                	li	a5,20
10002780:	02f50533          	mul	a0,a0,a5
10002784:	410087b7          	lui	a5,0x41008
10002788:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
1000278a:	953e                	add	a0,a0,a5
1000278c:	411c                	lw	a5,0(a0)
1000278e:	9bf9                	andi	a5,a5,-2
10002790:	c11c                	sw	a5,0(a0)
}
10002792:	8082                	ret

10002794 <timer_int_enable>:
 * 
 * @note Clears interrupt mask bit in CTRL register
 */
void timer_int_enable(ENUM_TIMER TIMERx)
{
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  &= ~(TIMER_INTR_DISABLE);
10002794:	47d1                	li	a5,20
10002796:	02f50533          	mul	a0,a0,a5
1000279a:	410087b7          	lui	a5,0x41008
1000279e:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
100027a0:	953e                	add	a0,a0,a5
100027a2:	411c                	lw	a5,0(a0)
100027a4:	9bed                	andi	a5,a5,-5
100027a6:	c11c                	sw	a5,0(a0)
}
100027a8:	8082                	ret

100027aa <timer_int_disable>:
 * @brief Disable timer interrupts
 * @param TIMERx Timer instance (TIMER0-TIMER7)
 */
void timer_int_disable(ENUM_TIMER TIMERx)
{
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  |= (TIMER_INTR_DISABLE);
100027aa:	47d1                	li	a5,20
100027ac:	02f50533          	mul	a0,a0,a5
100027b0:	410087b7          	lui	a5,0x41008
100027b4:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
100027b6:	953e                	add	a0,a0,a5
100027b8:	411c                	lw	a5,0(a0)
100027ba:	0047e793          	ori	a5,a5,4
100027be:	c11c                	sw	a5,0(a0)
}
100027c0:	8082                	ret

100027c2 <timer_param_init>:
 * 2. Configure clock source and divider
 * 3. Set operation mode and load values
 * 4. Handle PLL clock special case
 */
void timer_param_init(ENUM_TIMER TIMERx,TIMER_InitTypeDef *timer_struct)
{
100027c2:	1151                	addi	sp,sp,-12
100027c4:	c222                	sw	s0,4(sp)
100027c6:	c026                	sw	s1,0(sp)
100027c8:	842e                	mv	s0,a1
100027ca:	84aa                	mv	s1,a0
100027cc:	c406                	sw	ra,8(sp)
	timer_disable(TIMERx);
100027ce:	3f45                	jal	1000277e <timer_disable>
	uint16_t clk = *(volatile uint32_t*)(SYS_CTRL_BASE + 0x30) ;
100027d0:	400006b7          	lui	a3,0x40000
100027d4:	5a98                	lw	a4,48(a3)
	clk &= ~(0x3 << (TIMERx * 2));
100027d6:	00149613          	slli	a2,s1,0x1
100027da:	478d                	li	a5,3
100027dc:	00c797b3          	sll	a5,a5,a2
100027e0:	fff7c793          	not	a5,a5
100027e4:	8ff9                	and	a5,a5,a4
	clk |= (timer_struct->timer_clk << (TIMERx * 2));
100027e6:	00845703          	lhu	a4,8(s0)
100027ea:	00c71733          	sll	a4,a4,a2
100027ee:	8fd9                	or	a5,a5,a4
100027f0:	07c2                	slli	a5,a5,0x10
100027f2:	83c1                	srli	a5,a5,0x10
	*(volatile uint16_t*)(SYS_CTRL_BASE + 0x30) = clk;
100027f4:	02f69823          	sh	a5,48(a3) # 40000030 <__StackTop+0x1fffc030>

	if(timer_struct->timer_clk == TIMER_CLK_SEL_PLL48M)
100027f8:	00845703          	lhu	a4,8(s0)
100027fc:	4789                	li	a5,2
100027fe:	00f71a63          	bne	a4,a5,10002812 <timer_param_init+0x50>
	{
		*(volatile uint8_t*)(0x42002000) |= 2;
10002802:	42002737          	lui	a4,0x42002
10002806:	00074783          	lbu	a5,0(a4) # 42002000 <__StackTop+0x21ffe000>
1000280a:	0027e793          	ori	a5,a5,2
1000280e:	00f70023          	sb	a5,0(a4)
	}

	uint32_t divide = *(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) ;
10002812:	40000637          	lui	a2,0x40000
10002816:	5a58                	lw	a4,52(a2)
	divide &= ~(0xf << (TIMERx * 4));
10002818:	00249693          	slli	a3,s1,0x2
1000281c:	47bd                	li	a5,15
1000281e:	00d797b3          	sll	a5,a5,a3
10002822:	fff7c793          	not	a5,a5
10002826:	8ff9                	and	a5,a5,a4
	divide |= (timer_struct->timer_clk_divide << (TIMERx * 4));
10002828:	4458                	lw	a4,12(s0)
1000282a:	00d71733          	sll	a4,a4,a3
1000282e:	8fd9                	or	a5,a5,a4
	*(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) = divide;

	uint32_t tmpreg;
	tmpreg = timer_struct->timer_pwm_en | timer_struct->timer_pwm0n100_en | timer_struct->timer_mode;
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx)* 0x14) &= 0x05;
10002830:	4751                	li	a4,20
10002832:	02e48733          	mul	a4,s1,a4
	*(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) = divide;
10002836:	da5c                	sw	a5,52(a2)
	tmpreg = timer_struct->timer_pwm_en | timer_struct->timer_pwm0n100_en | timer_struct->timer_mode;
10002838:	00044583          	lbu	a1,0(s0)
1000283c:	00144603          	lbu	a2,1(s0)
10002840:	00244783          	lbu	a5,2(s0)
10002844:	8e4d                	or	a2,a2,a1
10002846:	8e5d                	or	a2,a2,a5
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx)* 0x14) &= 0x05;
10002848:	410087b7          	lui	a5,0x41008
1000284c:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
1000284e:	97ba                	add	a5,a5,a4
10002850:	4388                	lw	a0,0(a5)
10002852:	8915                	andi	a0,a0,5
10002854:	c388                	sw	a0,0(a5)
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx)* 0x14) |= tmpreg;
10002856:	4388                	lw	a0,0(a5)
10002858:	8e49                	or	a2,a2,a0
1000285a:	c390                	sw	a2,0(a5)
	*(volatile uint16_t*)(TIMER_BASE + 0x00 + (TIMERx)* 0x14) = timer_struct->timer_loadcount;
1000285c:	410087b7          	lui	a5,0x41008
10002860:	973e                	add	a4,a4,a5
10002862:	00445783          	lhu	a5,4(s0)
10002866:	00f71023          	sh	a5,0(a4)
	if(timer_struct->timer_pwm_en == TIMER_PWM_ENABLE)
1000286a:	47a1                	li	a5,8
1000286c:	00f59b63          	bne	a1,a5,10002882 <timer_param_init+0xc0>
	*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (TIMERx) * 0x4) = timer_struct->timer_loadcount2;
10002870:	410087b7          	lui	a5,0x41008
10002874:	0b078793          	addi	a5,a5,176 # 410080b0 <__StackTop+0x210040b0>
10002878:	96be                	add	a3,a3,a5
1000287a:	00645783          	lhu	a5,6(s0)
1000287e:	00f69023          	sh	a5,0(a3)
}
10002882:	40a2                	lw	ra,8(sp)
10002884:	4412                	lw	s0,4(sp)
10002886:	4482                	lw	s1,0(sp)
10002888:	0131                	addi	sp,sp,12
1000288a:	8082                	ret

1000288c <timer_param_default>:
void timer_param_default(TIMER_InitTypeDef *timer_struct)
{
	timer_struct->timer_pwm_en = TIMER_PWM_DISABLE;
	timer_struct->timer_pwm0n100_en = TIMER_PWM0N100_DISABLE;
	timer_struct->timer_mode = TIMER_MODE_FREE_RUNNING;
	timer_struct->timer_loadcount = 0xffff;
1000288c:	57fd                	li	a5,-1
	timer_struct->timer_pwm_en = TIMER_PWM_DISABLE;
1000288e:	00051023          	sh	zero,0(a0)
	timer_struct->timer_mode = TIMER_MODE_FREE_RUNNING;
10002892:	00050123          	sb	zero,2(a0)
	timer_struct->timer_loadcount = 0xffff;
10002896:	c15c                	sw	a5,4(a0)
	timer_struct->timer_loadcount2= 0xffff;
	timer_struct->timer_clk = TIMER_CLK_SEL_XTAL24M;
10002898:	00051423          	sh	zero,8(a0)
	timer_struct->timer_clk_divide = TIMER_CLK_DIVIDE_2;
1000289c:	00052623          	sw	zero,12(a0)
}
100028a0:	8082                	ret

100028a2 <timerx_int_clear>:
 * @brief Clear timer interrupts
 * @param TIMERx Timer instance (TIMER0-TIMER7)
 */
void timerx_int_clear(ENUM_TIMER TIMERx)
{
	*(volatile uint8_t*)(TIMER_BASE + 0x0C + (TIMERx * 0x14));
100028a2:	47d1                	li	a5,20
100028a4:	02f50533          	mul	a0,a0,a5
100028a8:	410087b7          	lui	a5,0x41008
100028ac:	07b1                	addi	a5,a5,12 # 4100800c <__StackTop+0x2100400c>
100028ae:	953e                	add	a0,a0,a5
100028b0:	00054783          	lbu	a5,0(a0)
}
100028b4:	8082                	ret

100028b6 <timer_init>:
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
100028b6:	e0800737          	lui	a4,0xe0800
100028ba:	435c                	lw	a5,4(a4)
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
100028bc:	4621                	li	a2,8
100028be:	0ff00693          	li	a3,255
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
100028c2:	83d5                	srli	a5,a5,0x15
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
100028c4:	8bbd                	andi	a5,a5,15
100028c6:	8e1d                	sub	a2,a2,a5
 * @param  period_us:  set timer interrupt period.range: 10 uS - 5592320 uS
 * @retval
 */
void timer_init(ENUM_TIMER timer_x,uint32_t period_us)
{
	IRQn_Type timer_irq = TIMER0_IRQn + timer_x ;
100028c8:	02850793          	addi	a5,a0,40
100028cc:	078a                	slli	a5,a5,0x2
100028ce:	97ba                	add	a5,a5,a4
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
100028d0:	6705                	lui	a4,0x1
100028d2:	97ba                	add	a5,a5,a4
100028d4:	0037c703          	lbu	a4,3(a5)
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
100028d8:	00c696b3          	sll	a3,a3,a2
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
100028dc:	fff6c693          	not	a3,a3
100028e0:	8f75                	and	a4,a4,a3
100028e2:	468d                	li	a3,3
100028e4:	00c696b3          	sll	a3,a3,a2
{
100028e8:	1111                	addi	sp,sp,-28
100028ea:	8f55                	or	a4,a4,a3
100028ec:	ca22                	sw	s0,20(sp)
100028ee:	c826                	sw	s1,16(sp)
100028f0:	cc06                	sw	ra,24(sp)
100028f2:	0ff77713          	zext.b	a4,a4
100028f6:	00e781a3          	sb	a4,3(a5)
    CLIC->CLICINT[IRQn].IE |= CLIC_INTIE_IE_Msk;
100028fa:	0017c703          	lbu	a4,1(a5)
100028fe:	842a                	mv	s0,a0
	TIMER_InitTypeDef timer_init_struct;

	NVIC_SetPriority(timer_irq, IRQ_HIGH_PRIORITY);
	NVIC_EnableIRQ(timer_irq);

	timer_param_default(&timer_init_struct);
10002900:	850a                	mv	a0,sp
10002902:	00176713          	ori	a4,a4,1
10002906:	00e780a3          	sb	a4,1(a5)
{
1000290a:	84ae                	mv	s1,a1
	timer_param_default(&timer_init_struct);
1000290c:	3741                	jal	1000288c <timer_param_default>
	timer_init_struct.timer_mode = TIMER_MODE_USER_DEFINED;  //Timer mode
1000290e:	4789                	li	a5,2
10002910:	00f10123          	sb	a5,2(sp)
	if(period_us > TIMER_MAX_PERIOD_US )
10002914:	005557b7          	lui	a5,0x555
	timer_init_struct.timer_clk = TIMER_CLK_SEL_XTAL24M;    //Clock source,default is 24MHz
10002918:	00011423          	sh	zero,8(sp)
	if(period_us > TIMER_MAX_PERIOD_US )
1000291c:	50078793          	addi	a5,a5,1280 # 555500 <__ROM_SIZE+0x515500>
10002920:	0497e163          	bltu	a5,s1,10002962 <timer_init+0xac>
	uint32_t period_cnt = period_us*12;
10002924:	45b1                	li	a1,12
10002926:	02b485b3          	mul	a1,s1,a1
	if(period_cnt > 0xffff)
1000292a:	67c1                	lui	a5,0x10
	ENUM_TIMER_CLK_DIVIDE divider = TIMER_CLK_DIVIDE_2;
1000292c:	4701                	li	a4,0
	if(period_cnt > 0xffff)
1000292e:	02f5e763          	bltu	a1,a5,1000295c <timer_init+0xa6>
		divider_cnt += (period_cnt % 0xFFFF)?1:0;
10002932:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
10002934:	02f5f7b3          	remu	a5,a1,a5
		divider_cnt = (period_cnt>>16);
10002938:	0105d713          	srli	a4,a1,0x10
		for(uint8_t i=TIMER_CLK_DIVIDE_2;i< TIMER_CLK_DIVIDE_2048;i++)
1000293c:	46ad                	li	a3,11
		divider_cnt += (period_cnt % 0xFFFF)?1:0;
1000293e:	00f037b3          	snez	a5,a5
10002942:	97ba                	add	a5,a5,a4
10002944:	4705                	li	a4,1
		  if(( 1<<(i+1) ) >= divider_cnt)
10002946:	863a                	mv	a2,a4
10002948:	00e61533          	sll	a0,a2,a4
1000294c:	00f57663          	bgeu	a0,a5,10002958 <timer_init+0xa2>
		for(uint8_t i=TIMER_CLK_DIVIDE_2;i< TIMER_CLK_DIVIDE_2048;i++)
10002950:	0705                	addi	a4,a4,1 # 1001 <__STACK_SIZE+0xd01>
10002952:	fed71be3          	bne	a4,a3,10002948 <timer_init+0x92>
	ENUM_TIMER_CLK_DIVIDE divider = TIMER_CLK_DIVIDE_2;
10002956:	4701                	li	a4,0
		period_cnt = period_cnt /(1<<(divider));
10002958:	00e5d5b3          	srl	a1,a1,a4
	timer_struct->timer_clk_divide = divider;
1000295c:	c63a                	sw	a4,12(sp)
	timer_struct->timer_loadcount = period_cnt;
1000295e:	00b11223          	sh	a1,4(sp)
//  timer_init_struct.timer_clk_divide = TIMER_CLK_DIVIDE_2; //Clock divider,default is 2
//  timer_init_struct.timer_loadcount = 12*period_us;  
	timer_div_calc(&timer_init_struct,period_us);
	timer_init_struct.timer_loadcount2 = 0;
	timer_init_struct.timer_pwm_en = TIMER_PWM_DISABLE; 
	timer_disable(timer_x);
10002962:	8522                	mv	a0,s0
	timer_init_struct.timer_loadcount2 = 0;
10002964:	00011323          	sh	zero,6(sp)
	timer_init_struct.timer_pwm_en = TIMER_PWM_DISABLE; 
10002968:	00010023          	sb	zero,0(sp)
	timer_disable(timer_x);
1000296c:	3d09                	jal	1000277e <timer_disable>
	timer_param_init(timer_x,&timer_init_struct);
1000296e:	858a                	mv	a1,sp
10002970:	8522                	mv	a0,s0
10002972:	3d81                	jal	100027c2 <timer_param_init>
	timer_int_enable(timer_x);
10002974:	8522                	mv	a0,s0
10002976:	3d39                	jal	10002794 <timer_int_enable>
	timer_enable(timer_x);
10002978:	8522                	mv	a0,s0
}
1000297a:	4452                	lw	s0,20(sp)
1000297c:	40e2                	lw	ra,24(sp)
1000297e:	44c2                	lw	s1,16(sp)
10002980:	0171                	addi	sp,sp,28
	timer_enable(timer_x);
10002982:	de5ff06f          	j	10002766 <timer_enable>

10002986 <pwm_reverse_set>:
 * @param pwm_ch PWM channel
 * @param reverse_en Enable flag for reverse mode
 */
void pwm_reverse_set(ENUM_PWM pwm_ch,uint8_t reverse_en)
{
	uint32_t tmpreg_val = *(volatile uint32_t*) (TIMER_BASE + 0x08 + (pwm_ch)* 0x14); 
10002986:	47d1                	li	a5,20
10002988:	02f50533          	mul	a0,a0,a5
1000298c:	410087b7          	lui	a5,0x41008
10002990:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
10002992:	953e                	add	a0,a0,a5
10002994:	411c                	lw	a5,0(a0)
	if(reverse_en)
10002996:	c589                	beqz	a1,100029a0 <pwm_reverse_set+0x1a>
	{
		tmpreg_val |=0x1<<16;
10002998:	6741                	lui	a4,0x10
1000299a:	8fd9                	or	a5,a5,a4
	}
	else
	{
		tmpreg_val &= ~(1<<16);
	}
	*(volatile uint32_t*) (TIMER_BASE + 0x08 + (pwm_ch)* 0x14) = tmpreg_val;
1000299c:	c11c                	sw	a5,0(a0)
}
1000299e:	8082                	ret
		tmpreg_val &= ~(1<<16);
100029a0:	7741                	lui	a4,0xffff0
100029a2:	177d                	addi	a4,a4,-1 # fffeffff <__StackTop+0xdffebfff>
100029a4:	8ff9                	and	a5,a5,a4
100029a6:	bfdd                	j	1000299c <pwm_reverse_set+0x16>

100029a8 <pwm_dead_time_set>:
 * @param pwm_ch PWM channel
 * @param dead_time_cnt Dead time count value
 */
void pwm_dead_time_set(ENUM_PWM pwm_ch,uint16_t dead_time_cnt)
{
	uint32_t tmpreg_val = *(volatile uint32_t*) (TIMER_BASE + 0x08 + (pwm_ch)* 0x14); 
100029a8:	47d1                	li	a5,20
100029aa:	02f50733          	mul	a4,a0,a5
100029ae:	410087b7          	lui	a5,0x41008
100029b2:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
100029b4:	973e                	add	a4,a4,a5
100029b6:	431c                	lw	a5,0(a4)
	uint16_t tmp_dead_time = 0;
	if(dead_time_cnt)
100029b8:	c989                	beqz	a1,100029ca <pwm_dead_time_set+0x22>
	{
		tmpreg_val |= 0x1<<5;
		if(dead_time_cnt <= 0x3f)
100029ba:	03f00693          	li	a3,63
100029be:	00b6e863          	bltu	a3,a1,100029ce <pwm_dead_time_set+0x26>
		{
			tmpreg_val |= 0x0<<14;
			tmpreg_val |= (dead_time_cnt&0x3F)<<8;
100029c2:	05a2                	slli	a1,a1,0x8
100029c4:	8ddd                	or	a1,a1,a5
100029c6:	0205e793          	ori	a5,a1,32
			tmp_dead_time = dead_time_cnt>>4;
			tmpreg_val |= (tmp_dead_time&0x3F)<<8;
		}
	}

  *(volatile uint32_t*) (TIMER_BASE + 0x08 + (pwm_ch)* 0x14) = tmpreg_val;
100029ca:	c31c                	sw	a5,0(a4)
}
100029cc:	8082                	ret
		else if((dead_time_cnt>0x3f)&&(dead_time_cnt<=0xFF))
100029ce:	fc058693          	addi	a3,a1,-64
100029d2:	06c2                	slli	a3,a3,0x10
100029d4:	82c1                	srli	a3,a3,0x10
100029d6:	0bf00613          	li	a2,191
100029da:	00d66a63          	bltu	a2,a3,100029ee <pwm_dead_time_set+0x46>
			tmpreg_val |= (tmp_dead_time&0x3F)<<8;
100029de:	8189                	srli	a1,a1,0x2
100029e0:	05a2                	slli	a1,a1,0x8
100029e2:	8ddd                	or	a1,a1,a5
100029e4:	6791                	lui	a5,0x4
			tmpreg_val |= (tmp_dead_time&0x3F)<<8;
100029e6:	02078793          	addi	a5,a5,32 # 4020 <__RAM_SIZE+0x20>
100029ea:	8fcd                	or	a5,a5,a1
100029ec:	bff9                	j	100029ca <pwm_dead_time_set+0x22>
		else if((dead_time_cnt>0xff)&&(dead_time_cnt<=0x1FF))
100029ee:	f0058693          	addi	a3,a1,-256
100029f2:	06c2                	slli	a3,a3,0x10
100029f4:	82c1                	srli	a3,a3,0x10
100029f6:	0ff00613          	li	a2,255
100029fa:	00d66763          	bltu	a2,a3,10002a08 <pwm_dead_time_set+0x60>
			tmpreg_val |= (tmp_dead_time&0x3F)<<8;
100029fe:	818d                	srli	a1,a1,0x3
10002a00:	05a2                	slli	a1,a1,0x8
10002a02:	8ddd                	or	a1,a1,a5
10002a04:	67a1                	lui	a5,0x8
10002a06:	b7c5                	j	100029e6 <pwm_dead_time_set+0x3e>
			tmpreg_val |= (tmp_dead_time&0x3F)<<8;
10002a08:	3f05f593          	andi	a1,a1,1008
10002a0c:	0592                	slli	a1,a1,0x4
10002a0e:	8ddd                	or	a1,a1,a5
10002a10:	67b1                	lui	a5,0xc
10002a12:	bfd1                	j	100029e6 <pwm_dead_time_set+0x3e>

10002a14 <pwm_init>:
{
	TIMER_InitTypeDef pwm_init_struct;
	pwm_init_struct.timer_mode = TIMER_MODE_USER_DEFINED;
	pwm_init_struct.timer_clk_divide = TIMER_CLK_DIVIDE_2;
	pwm_init_struct.timer_clk = TIMER_CLK_SEL_XTAL24M;
	pwm_init_struct.timer_loadcount = pwm_cfg->pwm_Cycle_CNT - pwm_cfg->pwm_Init_Duty_CNT -2;
10002a14:	00055783          	lhu	a5,0(a0)
10002a18:	00255703          	lhu	a4,2(a0)
{
10002a1c:	1111                	addi	sp,sp,-28
	pwm_init_struct.timer_loadcount = pwm_cfg->pwm_Cycle_CNT - pwm_cfg->pwm_Init_Duty_CNT -2;
10002a1e:	17f9                	addi	a5,a5,-2 # bffe <__RAM_SIZE+0x7ffe>
10002a20:	8f99                	sub	a5,a5,a4
{
10002a22:	ca22                	sw	s0,20(sp)
10002a24:	842a                	mv	s0,a0
	pwm_init_struct.timer_pwm_en = TIMER_PWM_ENABLE;
	pwm_init_struct.timer_loadcount2 = pwm_cfg->pwm_Init_Duty_CNT;
	pwm_init_struct.timer_pwm0n100_en = TIMER_PWM0N100_DISABLE;
	
	timer_disable(pwm_cfg->pwm_CH);
10002a26:	4548                	lw	a0,12(a0)
	pwm_init_struct.timer_loadcount = pwm_cfg->pwm_Cycle_CNT - pwm_cfg->pwm_Init_Duty_CNT -2;
10002a28:	00f11423          	sh	a5,8(sp)
	pwm_init_struct.timer_pwm_en = TIMER_PWM_ENABLE;
10002a2c:	47a1                	li	a5,8
10002a2e:	00f11223          	sh	a5,4(sp)
	pwm_init_struct.timer_mode = TIMER_MODE_USER_DEFINED;
10002a32:	4789                	li	a5,2
	pwm_init_struct.timer_loadcount2 = pwm_cfg->pwm_Init_Duty_CNT;
10002a34:	00e11523          	sh	a4,10(sp)
	pwm_init_struct.timer_mode = TIMER_MODE_USER_DEFINED;
10002a38:	00f10323          	sb	a5,6(sp)
{
10002a3c:	cc06                	sw	ra,24(sp)
	timer_disable(pwm_cfg->pwm_CH);
10002a3e:	c02a                	sw	a0,0(sp)
	pwm_init_struct.timer_clk_divide = TIMER_CLK_DIVIDE_2;
10002a40:	c802                	sw	zero,16(sp)
	pwm_init_struct.timer_clk = TIMER_CLK_SEL_XTAL24M;
10002a42:	00011623          	sh	zero,12(sp)
	timer_disable(pwm_cfg->pwm_CH);
10002a46:	3b25                	jal	1000277e <timer_disable>
	timer_param_init(pwm_cfg->pwm_CH,&pwm_init_struct);
10002a48:	4502                	lw	a0,0(sp)
10002a4a:	004c                	addi	a1,sp,4
10002a4c:	3b9d                	jal	100027c2 <timer_param_init>
	
	if(PWM_COMP == pwm_cfg->pwm_Mode)
10002a4e:	405c                	lw	a5,4(s0)
10002a50:	470d                	li	a4,3
10002a52:	00e79b63          	bne	a5,a4,10002a68 <pwm_init+0x54>
	{
		pwm_dead_time_set(pwm_cfg->pwm_CH,pwm_cfg->pwm_DT_CNT);
10002a56:	00845583          	lhu	a1,8(s0)
10002a5a:	4448                	lw	a0,12(s0)
10002a5c:	37b1                	jal	100029a8 <pwm_dead_time_set>
	}
	
	if(PWM_POS&pwm_cfg->pwm_Mode)
	{
		gpio_set_func(pwm_cfg->pwm_Pin,TIMER_PWM_FUNC|0x20);
10002a5e:	4808                	lw	a0,16(s0)
10002a60:	02600593          	li	a1,38
10002a64:	3ed1                	jal	10002638 <gpio_set_func>
10002a66:	a019                	j	10002a6c <pwm_init+0x58>
	if(PWM_POS&pwm_cfg->pwm_Mode)
10002a68:	8b85                	andi	a5,a5,1
10002a6a:	fbf5                	bnez	a5,10002a5e <pwm_init+0x4a>
	}
	if(PWM_NEG&pwm_cfg->pwm_Mode)
10002a6c:	405c                	lw	a5,4(s0)
10002a6e:	8b89                	andi	a5,a5,2
10002a70:	cb81                	beqz	a5,10002a80 <pwm_init+0x6c>
	{
		pwm_reverse_set(pwm_cfg->pwm_CH,1);
10002a72:	4448                	lw	a0,12(s0)
10002a74:	4585                	li	a1,1
10002a76:	3f01                	jal	10002986 <pwm_reverse_set>
		gpio_set_func(pwm_cfg->pwm_N_Pin,TIMER_PWM_N_FUNC|0x20);
10002a78:	4848                	lw	a0,20(s0)
10002a7a:	02700593          	li	a1,39
10002a7e:	3e6d                	jal	10002638 <gpio_set_func>
	}
	timer_int_disable(pwm_cfg->pwm_CH);
10002a80:	4448                	lw	a0,12(s0)
10002a82:	c02a                	sw	a0,0(sp)
10002a84:	331d                	jal	100027aa <timer_int_disable>
	timer_enable(pwm_cfg->pwm_CH);
10002a86:	4502                	lw	a0,0(sp)
10002a88:	39f9                	jal	10002766 <timer_enable>

	for(int i=0;i<300;i++)asm("nop");
10002a8a:	4781                	li	a5,0
10002a8c:	12c00713          	li	a4,300
10002a90:	0001                	nop
10002a92:	0785                	addi	a5,a5,1
10002a94:	fee79ee3          	bne	a5,a4,10002a90 <pwm_init+0x7c>
	uint32_t tmpreg = *(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_cfg->pwm_CH)* 0x14);
10002a98:	445c                	lw	a5,12(s0)
10002a9a:	4751                	li	a4,20
	tmpreg |= TIMER_PWM0N100_ENABLE;
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_cfg->pwm_CH)* 0x14) = tmpreg;
}
10002a9c:	40e2                	lw	ra,24(sp)
	uint32_t tmpreg = *(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_cfg->pwm_CH)* 0x14);
10002a9e:	02e787b3          	mul	a5,a5,a4
10002aa2:	41008737          	lui	a4,0x41008
10002aa6:	0721                	addi	a4,a4,8 # 41008008 <__StackTop+0x21004008>
}
10002aa8:	4452                	lw	s0,20(sp)
	uint32_t tmpreg = *(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_cfg->pwm_CH)* 0x14);
10002aaa:	97ba                	add	a5,a5,a4
10002aac:	4398                	lw	a4,0(a5)
	tmpreg |= TIMER_PWM0N100_ENABLE;
10002aae:	01076713          	ori	a4,a4,16
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_cfg->pwm_CH)* 0x14) = tmpreg;
10002ab2:	c398                	sw	a4,0(a5)
}
10002ab4:	0171                	addi	sp,sp,28
10002ab6:	8082                	ret

10002ab8 <pwm_duty_set>:
 * 
 * @note Maintains total period while updating active/inactive phases
 */
void pwm_duty_set(ENUM_PWM pwm_ch,uint16_t duty_cnt)
{
	uint16_t pwm_cycle = (*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) )+(*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4))+2;
10002ab8:	4651                	li	a2,20
10002aba:	02c50633          	mul	a2,a0,a2
10002abe:	104027b7          	lui	a5,0x10402
10002ac2:	02c78793          	addi	a5,a5,44 # 1040202c <__etext+0x3fd2b0>
10002ac6:	953e                	add	a0,a0,a5
10002ac8:	41008337          	lui	t1,0x41008
10002acc:	00251693          	slli	a3,a0,0x2
10002ad0:	9332                	add	t1,t1,a2
10002ad2:	00035703          	lhu	a4,0(t1) # 41008000 <__StackTop+0x21004000>
10002ad6:	0006d783          	lhu	a5,0(a3)
10002ada:	973e                	add	a4,a4,a5
	uint32_t tmpreg = *(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_ch)* 0x14);
10002adc:	410087b7          	lui	a5,0x41008
10002ae0:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
10002ae2:	963e                	add	a2,a2,a5
10002ae4:	4208                	lw	a0,0(a2)
	uint16_t pwm_cycle = (*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) )+(*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4))+2;
10002ae6:	0742                	slli	a4,a4,0x10
10002ae8:	8341                	srli	a4,a4,0x10
	
	uint16_t pwm_high_ouput_count = 0;
	uint16_t pwm_low_ouput_count = 0;
	if((duty_cnt == 0)||(duty_cnt == pwm_cycle))
10002aea:	e999                	bnez	a1,10002b00 <pwm_duty_set+0x48>
	{
		tmpreg |= TIMER_PWM0N100_ENABLE;
		
		pwm_high_ouput_count = (duty_cnt)?(pwm_cycle -2):0;
		pwm_low_ouput_count =  (duty_cnt)?0:(pwm_cycle -2);
10002aec:	85ba                	mv	a1,a4
		tmpreg |= TIMER_PWM0N100_ENABLE;
10002aee:	01056513          	ori	a0,a0,16
		pwm_low_ouput_count =  (duty_cnt)?0:(pwm_cycle -2);
10002af2:	4701                	li	a4,0
	{
		tmpreg &= ~TIMER_PWM0N100_ENABLE;
		pwm_high_ouput_count = duty_cnt -1;
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
	}
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_ch)* 0x14) = tmpreg;
10002af4:	c208                	sw	a0,0(a2)
	*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) = pwm_low_ouput_count;
10002af6:	00b31023          	sh	a1,0(t1)
	*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4) = pwm_high_ouput_count;
10002afa:	00e69023          	sh	a4,0(a3)
}
10002afe:	8082                	ret
	uint16_t pwm_cycle = (*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) )+(*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4))+2;
10002b00:	00270793          	addi	a5,a4,2
10002b04:	07c2                	slli	a5,a5,0x10
10002b06:	83c1                	srli	a5,a5,0x10
	if((duty_cnt == 0)||(duty_cnt == pwm_cycle))
10002b08:	00b79663          	bne	a5,a1,10002b14 <pwm_duty_set+0x5c>
		tmpreg |= TIMER_PWM0N100_ENABLE;
10002b0c:	01056513          	ori	a0,a0,16
		pwm_low_ouput_count =  (duty_cnt)?0:(pwm_cycle -2);
10002b10:	4581                	li	a1,0
10002b12:	b7cd                	j	10002af4 <pwm_duty_set+0x3c>
		pwm_high_ouput_count = duty_cnt -1;
10002b14:	fff58713          	addi	a4,a1,-1
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
10002b18:	40b785b3          	sub	a1,a5,a1
10002b1c:	15fd                	addi	a1,a1,-1
		pwm_high_ouput_count = duty_cnt -1;
10002b1e:	0742                	slli	a4,a4,0x10
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
10002b20:	05c2                	slli	a1,a1,0x10
		tmpreg &= ~TIMER_PWM0N100_ENABLE;
10002b22:	993d                	andi	a0,a0,-17
		pwm_high_ouput_count = duty_cnt -1;
10002b24:	8341                	srli	a4,a4,0x10
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
10002b26:	81c1                	srli	a1,a1,0x10
10002b28:	b7f1                	j	10002af4 <pwm_duty_set+0x3c>

10002b2a <get_uart_clk>:
 * 
 * @note Checks SYS_CLKSEL register configuration
 */
uint32_t get_uart_clk(void)
{
    if( SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL == 2)
10002b2a:	400007b7          	lui	a5,0x40000
10002b2e:	53dc                	lw	a5,36(a5)
10002b30:	4709                	li	a4,2
10002b32:	83a9                	srli	a5,a5,0xa
10002b34:	8b8d                	andi	a5,a5,3
10002b36:	00e79763          	bne	a5,a4,10002b44 <get_uart_clk+0x1a>
    {
        return 48000000;
10002b3a:	02dc7537          	lui	a0,0x2dc7
10002b3e:	c0050513          	addi	a0,a0,-1024 # 2dc6c00 <__ROM_SIZE+0x2d86c00>
10002b42:	8082                	ret
    }
    else
    {
        return 24000000;
10002b44:	016e3537          	lui	a0,0x16e3
10002b48:	60050513          	addi	a0,a0,1536 # 16e3600 <__ROM_SIZE+0x16a3600>
    }
}
10002b4c:	8082                	ret

10002b4e <uart_set_baudrate>:
 * 2. Set Divisor Latch Access Bit (DLAB)
 * 3. Program DLL/DLH/DLF registers
 * 4. Clear DLAB
 */
void uart_set_baudrate(UART_Sel_e uartx, UART_BAUDRATE_E baudrate)
{
10002b4e:	1141                	addi	sp,sp,-16
10002b50:	c606                	sw	ra,12(sp)
10002b52:	c422                	sw	s0,8(sp)
10002b54:	c226                	sw	s1,4(sp)
10002b56:	c02a                	sw	a0,0(sp)
10002b58:	84ae                	mv	s1,a1
	UART_Type *UARTx = (UART_Type*)uartx;

    int divisor = ((get_uart_clk() / baudrate) >> 4);
10002b5a:	3fc1                	jal	10002b2a <get_uart_clk>
10002b5c:	02955433          	divu	s0,a0,s1
	
	int fract = (get_uart_clk() / baudrate)&0xF;
10002b60:	37e9                	jal	10002b2a <get_uart_clk>
	
    //Set Divisor Latch Access Bit (DLAB)
    UARTx->LCR_b.DLAB = 1;
10002b62:	4782                	lw	a5,0(sp)
    UARTx->DLH = (divisor >> 8) & 0xff;
    UARTx->DLF = fract;
    
    //Clear DLAB
    UARTx->LCR_b.DLAB = 0;
}
10002b64:	40b2                	lw	ra,12(sp)
    UARTx->LCR_b.DLAB = 1;
10002b66:	00c7c703          	lbu	a4,12(a5) # 4000000c <__StackTop+0x1fffc00c>
10002b6a:	f8076713          	ori	a4,a4,-128
10002b6e:	00e78623          	sb	a4,12(a5)
	int fract = (get_uart_clk() / baudrate)&0xF;
10002b72:	02955533          	divu	a0,a0,s1
    int divisor = ((get_uart_clk() / baudrate) >> 4);
10002b76:	8011                	srli	s0,s0,0x4
    UARTx->DLL = divisor & 0xff;
10002b78:	0ff47713          	zext.b	a4,s0
    UARTx->DLH = (divisor >> 8) & 0xff;
10002b7c:	8421                	srai	s0,s0,0x8
    UARTx->DLL = divisor & 0xff;
10002b7e:	00e78023          	sb	a4,0(a5)
    UARTx->DLH = (divisor >> 8) & 0xff;
10002b82:	0ff47413          	zext.b	s0,s0
10002b86:	00878223          	sb	s0,4(a5)
}
10002b8a:	4422                	lw	s0,8(sp)
10002b8c:	4492                	lw	s1,4(sp)
    UARTx->DLF = fract;
10002b8e:	893d                	andi	a0,a0,15
10002b90:	0ca78023          	sb	a0,192(a5)
    UARTx->LCR_b.DLAB = 0;
10002b94:	00c7c703          	lbu	a4,12(a5)
10002b98:	07f77713          	andi	a4,a4,127
10002b9c:	00e78623          	sb	a4,12(a5)
}
10002ba0:	0141                	addi	sp,sp,16
10002ba2:	8082                	ret

10002ba4 <uart_init>:
 * - 8 data bits, 1 stop bit, no parity
 * - FIFO enabled with selected trigger level
 * - Receiver interrupt enabled
 */
void uart_init(UART_Sel_e uartx, UART_BAUDRATE_E baudrate)
{
10002ba4:	1151                	addi	sp,sp,-12
10002ba6:	c222                	sw	s0,4(sp)
	UART_Type *UARTx = (UART_Type*)uartx;
    
    //Clock select: 24MHz
    SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = 1;
10002ba8:	40000737          	lui	a4,0x40000
{
10002bac:	c406                	sw	ra,8(sp)
    SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = 1;
10002bae:	535c                	lw	a5,36(a4)
10002bb0:	76fd                	lui	a3,0xfffff
10002bb2:	3ff68693          	addi	a3,a3,1023 # fffff3ff <__StackTop+0xdfffb3ff>
10002bb6:	8ff5                	and	a5,a5,a3
10002bb8:	4007e793          	ori	a5,a5,1024
10002bbc:	d35c                	sw	a5,36(a4)

    //make uart device in idle state before starting to config
	uint8_t uart_id =(uartx == UART0)?0:1;    //modify, 20250502
10002bbe:	befff7b7          	lui	a5,0xbefff
10002bc2:	97aa                	add	a5,a5,a0
10002bc4:	00f037b3          	snez	a5,a5
	RESET_UART(uart_id);
10002bc8:	07a9                	addi	a5,a5,10 # befff00a <__StackTop+0x9effb00a>
10002bca:	4685                	li	a3,1
10002bcc:	00f697b3          	sll	a5,a3,a5
10002bd0:	c71c                	sw	a5,8(a4)
{
10002bd2:	842a                	mv	s0,a0
	RESET_UART(uart_id);
10002bd4:	c002                	sw	zero,0(sp)
10002bd6:	4725                	li	a4,9
10002bd8:	4782                	lw	a5,0(sp)
10002bda:	0af75f63          	bge	a4,a5,10002c98 <uart_init+0xf4>
10002bde:	400007b7          	lui	a5,0x40000
10002be2:	0007a423          	sw	zero,8(a5) # 40000008 <__StackTop+0x1fffc008>
    
    //Baudrate config
    uart_set_baudrate(uartx, baudrate);
10002be6:	8522                	mv	a0,s0
10002be8:	379d                	jal	10002b4e <uart_set_baudrate>

    //SetParity: NONE
    UARTx->LCR &= (~LCR_PARITY_ENABLE);
10002bea:	00c44783          	lbu	a5,12(s0)
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
10002bee:	e08006b7          	lui	a3,0xe0800
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10002bf2:	4621                	li	a2,8
10002bf4:	0f77f793          	andi	a5,a5,247
10002bf8:	00f40623          	sb	a5,12(s0)

    //SetWordSize: LCR_WORD_SIZE_8
    UARTx->LCR |= LCR_WORD_SIZE_8;
10002bfc:	00c44783          	lbu	a5,12(s0)
    UARTx->FCR_b.RT = 1;
    
    uint32_t irq_n  = (uartx == UART0)?UART0_IRQn:UART1_IRQn;
    NVIC_SetPriority(irq_n, IRQ_HIGH_PRIORITY);
    NVIC_EnableIRQ(irq_n);
}
10002c00:	40a2                	lw	ra,8(sp)
    UARTx->LCR |= LCR_WORD_SIZE_8;
10002c02:	0037e793          	ori	a5,a5,3
10002c06:	00f40623          	sb	a5,12(s0)
    UARTx->LCR &= LCR_STOP_BIT1;
10002c0a:	00c44783          	lbu	a5,12(s0)
10002c0e:	0fb7f793          	andi	a5,a5,251
10002c12:	00f40623          	sb	a5,12(s0)
    UARTx->IER_b.ERBFI = 0;
10002c16:	00444783          	lbu	a5,4(s0)
10002c1a:	9bf9                	andi	a5,a5,-2
10002c1c:	00f40223          	sb	a5,4(s0)
    UARTx->IER_b.ETBEI = 0;
10002c20:	00444783          	lbu	a5,4(s0)
10002c24:	9bf5                	andi	a5,a5,-3
10002c26:	00f40223          	sb	a5,4(s0)
    UARTx->FCR_b.FIFOE = 0x1;
10002c2a:	00844783          	lbu	a5,8(s0)
10002c2e:	0017e793          	ori	a5,a5,1
10002c32:	00f40423          	sb	a5,8(s0)
    UARTx->FCR_b.RT = 1;
10002c36:	00844783          	lbu	a5,8(s0)
10002c3a:	03f7f793          	andi	a5,a5,63
10002c3e:	0407e793          	ori	a5,a5,64
10002c42:	00f40423          	sb	a5,8(s0)
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
10002c46:	42d8                	lw	a4,4(a3)
    uint32_t irq_n  = (uartx == UART0)?UART0_IRQn:UART1_IRQn;
10002c48:	410017b7          	lui	a5,0x41001
10002c4c:	40f407b3          	sub	a5,s0,a5
10002c50:	00f037b3          	snez	a5,a5
10002c54:	07e1                	addi	a5,a5,24 # 41001018 <__StackTop+0x20ffd018>
10002c56:	8355                	srli	a4,a4,0x15
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10002c58:	8b3d                	andi	a4,a4,15
10002c5a:	078a                	slli	a5,a5,0x2
10002c5c:	8e19                	sub	a2,a2,a4
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10002c5e:	97b6                	add	a5,a5,a3
10002c60:	6705                	lui	a4,0x1
10002c62:	97ba                	add	a5,a5,a4
10002c64:	0037c703          	lbu	a4,3(a5)
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10002c68:	0ff00693          	li	a3,255
10002c6c:	00c696b3          	sll	a3,a3,a2
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10002c70:	fff6c693          	not	a3,a3
10002c74:	8f75                	and	a4,a4,a3
10002c76:	468d                	li	a3,3
10002c78:	00c696b3          	sll	a3,a3,a2
10002c7c:	8f55                	or	a4,a4,a3
10002c7e:	0ff77713          	zext.b	a4,a4
10002c82:	00e781a3          	sb	a4,3(a5)
    CLIC->CLICINT[IRQn].IE |= CLIC_INTIE_IE_Msk;
10002c86:	0017c703          	lbu	a4,1(a5)
}
10002c8a:	4412                	lw	s0,4(sp)
10002c8c:	00176713          	ori	a4,a4,1
10002c90:	00e780a3          	sb	a4,1(a5)
10002c94:	0131                	addi	sp,sp,12
10002c96:	8082                	ret
	RESET_UART(uart_id);
10002c98:	4782                	lw	a5,0(sp)
10002c9a:	0785                	addi	a5,a5,1
10002c9c:	c03e                	sw	a5,0(sp)
10002c9e:	bf2d                	j	10002bd8 <uart_init+0x34>

10002ca0 <uart_send>:
{
	UART_Type *UARTx = (UART_Type*)uartx;
    uint8_t  *ptmp = pdata;
    uint32_t pos = 0;

    while (pos < len)
10002ca0:	962e                	add	a2,a2,a1
10002ca2:	00c59363          	bne	a1,a2,10002ca8 <uart_send+0x8>
    {
        while (!(UARTx->LSR& LSR_TRANS_EMPTY));

        UARTx->THR = ptmp[pos++];
    }
}
10002ca6:	8082                	ret
        while (!(UARTx->LSR& LSR_TRANS_EMPTY));
10002ca8:	01455783          	lhu	a5,20(a0)
10002cac:	0207f793          	andi	a5,a5,32
10002cb0:	dfe5                	beqz	a5,10002ca8 <uart_send+0x8>
        UARTx->THR = ptmp[pos++];
10002cb2:	0005c783          	lbu	a5,0(a1)
10002cb6:	0585                	addi	a1,a1,1
10002cb8:	00f51023          	sh	a5,0(a0)
10002cbc:	b7dd                	j	10002ca2 <uart_send+0x2>

10002cbe <wdt_feed>:
 * 
 * @warning Must be called before counter underflow to prevent reset
 */
void wdt_feed(uint16_t ms)
{
    wdt_period = (32000 - ms) / 125;
10002cbe:	67a1                	lui	a5,0x8
10002cc0:	d0078793          	addi	a5,a5,-768 # 7d00 <__RAM_SIZE+0x3d00>
10002cc4:	40a78533          	sub	a0,a5,a0
10002cc8:	07d00793          	li	a5,125
10002ccc:	02f54533          	div	a0,a0,a5
10002cd0:	200027b7          	lui	a5,0x20002
10002cd4:	f2a79523          	sh	a0,-214(a5) # 20001f2a <wdt_period>
    SYS_CTRL->WDT_SET = wdt_period;  ///< Write to WDT_SET register:
10002cd8:	0ff57513          	zext.b	a0,a0
10002cdc:	400007b7          	lui	a5,0x40000
10002ce0:	10a78023          	sb	a0,256(a5) # 40000100 <__StackTop+0x1fffc100>
                                     ///< - Upper 8 bits: Period value
                                     ///< - Lower 8 bits: Feed code (0x5A)
}
10002ce4:	8082                	ret

10002ce6 <wdt_enble>:
 * 
 * @note Disabling WDT clears counter but preserves configuration
 */
void wdt_enble(FunctionalState state)
{
    if(state == ENABLE) {
10002ce6:	4705                	li	a4,1
10002ce8:	400007b7          	lui	a5,0x40000
10002cec:	00e51963          	bne	a0,a4,10002cfe <wdt_enble+0x18>
        SYS_CTRL->WDT_CFG |= SYS_CTRL_WDT_CFG_WDT_EN_Msk;  ///< Enable WDT operation
10002cf0:	1047c703          	lbu	a4,260(a5) # 40000104 <__StackTop+0x1fffc104>
10002cf4:	00176713          	ori	a4,a4,1
    } else {
        SYS_CTRL->WDT_CFG &= ~SYS_CTRL_WDT_CFG_WDT_EN_Msk; ///< Stop WDT (safe mode)
10002cf8:	10e78223          	sb	a4,260(a5)
    }
}
10002cfc:	8082                	ret
        SYS_CTRL->WDT_CFG &= ~SYS_CTRL_WDT_CFG_WDT_EN_Msk; ///< Stop WDT (safe mode)
10002cfe:	1047c703          	lbu	a4,260(a5)
10002d02:	0fe77713          	andi	a4,a4,254
10002d06:	bfcd                	j	10002cf8 <wdt_enble+0x12>

10002d08 <wdt_set_mode>:
 * - Requires ISR to handle timeout
 * - ISR must feed WDT to prevent eventual reset
 */
void wdt_set_mode(ENUM_WDT_MODE mode)
{
    if(mode == WDT_RESET_MODE) {
10002d08:	e911                	bnez	a0,10002d1c <wdt_set_mode+0x14>
        SYS_CTRL->WDT_CFG &= ~SYS_CTRL_WDT_CFG_WDT_INT_EN_Msk;  ///< Direct reset on timeout
10002d0a:	40000737          	lui	a4,0x40000
10002d0e:	10474783          	lbu	a5,260(a4) # 40000104 <__StackTop+0x1fffc104>
10002d12:	0fd7f793          	andi	a5,a5,253
    } else if(mode == WDT_INT_MODE) {
        SYS_CTRL->WDT_CFG |= SYS_CTRL_WDT_CFG_WDT_INT_EN_Msk;   ///< Generate interrupt first
10002d16:	10f70223          	sb	a5,260(a4)
    }
}
10002d1a:	8082                	ret
    } else if(mode == WDT_INT_MODE) {
10002d1c:	4785                	li	a5,1
10002d1e:	fef51ee3          	bne	a0,a5,10002d1a <wdt_set_mode+0x12>
        SYS_CTRL->WDT_CFG |= SYS_CTRL_WDT_CFG_WDT_INT_EN_Msk;   ///< Generate interrupt first
10002d22:	40000737          	lui	a4,0x40000
10002d26:	10474783          	lbu	a5,260(a4) # 40000104 <__StackTop+0x1fffc104>
10002d2a:	0027e793          	ori	a5,a5,2
10002d2e:	b7e5                	j	10002d16 <wdt_set_mode+0xe>

10002d30 <wdt_init>:
 * 2. Set timeout period
 * 3. Configure operation mode
 * 4. Apply enable state
 */
void wdt_init(wdt_cfg_t *cfg)
{
10002d30:	1161                	addi	sp,sp,-8
10002d32:	c022                	sw	s0,0(sp)
10002d34:	842a                	mv	s0,a0
    wdt_enble(DISABLE);
10002d36:	4501                	li	a0,0
{
10002d38:	c206                	sw	ra,4(sp)
    wdt_enble(DISABLE);
10002d3a:	3775                	jal	10002ce6 <wdt_enble>
    wdt_feed(cfg->period_ms);
10002d3c:	00845503          	lhu	a0,8(s0)
10002d40:	3fbd                	jal	10002cbe <wdt_feed>
    wdt_set_mode(cfg->mode);
10002d42:	4048                	lw	a0,4(s0)
10002d44:	37d1                	jal	10002d08 <wdt_set_mode>
    wdt_enble(cfg->enable_status);
10002d46:	4008                	lw	a0,0(s0)
}
10002d48:	4402                	lw	s0,0(sp)
10002d4a:	4092                	lw	ra,4(sp)
10002d4c:	0121                	addi	sp,sp,8
    wdt_enble(cfg->enable_status);
10002d4e:	bf61                	j	10002ce6 <wdt_enble>

10002d50 <print_string_to_buf>:

#if(LOG_ENABLE)

static void print_string_to_buf(uint8_t* uartSndBuf, uint8_t* uartSndBufUseLen, uint8_t* buf, int len)
{
	for(uint8_t i = 0; i < len; i ++)
10002d50:	4781                	li	a5,0
	{
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
10002d52:	0c700313          	li	t1,199
	for(uint8_t i = 0; i < len; i ++)
10002d56:	00d7c363          	blt	a5,a3,10002d5c <print_string_to_buf+0xc>
		}
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];

		*uartSndBufUseLen = *uartSndBufUseLen+1;
	}
}
10002d5a:	8082                	ret
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
10002d5c:	0005c703          	lbu	a4,0(a1)
10002d60:	fee36de3          	bltu	t1,a4,10002d5a <print_string_to_buf+0xa>
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
10002d64:	00f602b3          	add	t0,a2,a5
10002d68:	0002c283          	lbu	t0,0(t0)
10002d6c:	972a                	add	a4,a4,a0
	for(uint8_t i = 0; i < len; i ++)
10002d6e:	0785                	addi	a5,a5,1
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
10002d70:	00570023          	sb	t0,0(a4)
		*uartSndBufUseLen = *uartSndBufUseLen+1;
10002d74:	0005c703          	lbu	a4,0(a1)
	for(uint8_t i = 0; i < len; i ++)
10002d78:	0ff7f793          	zext.b	a5,a5
		*uartSndBufUseLen = *uartSndBufUseLen+1;
10002d7c:	0705                	addi	a4,a4,1
10002d7e:	00e58023          	sb	a4,0(a1)
	for(uint8_t i = 0; i < len; i ++)
10002d82:	bfd1                	j	10002d56 <print_string_to_buf+0x6>

10002d84 <dbg_print_string_raw>:

void dbg_print_string_raw(const char *format, va_list vaArgP)
{
10002d84:	f0810113          	addi	sp,sp,-248
10002d88:	d7a6                	sw	s1,236(sp)
10002d8a:	db86                	sw	ra,244(sp)
10002d8c:	d9a2                	sw	s0,240(sp)
10002d8e:	c02a                	sw	a0,0(sp)
10002d90:	84ae                	mv	s1,a1
    char *pcStr, pcBuf[16], cFill;
    char HexFormat = 0;
    static const char* const g_pcHex1 = "0123456789abcdef";
    static const char* const g_pcHex2 = "0123456789ABCDEF";
    uint8_t uart_tx_buff[DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE];
    uint8_t uart_tx_local_ptr = 0;
10002d92:	000107a3          	sb	zero,15(sp)
    char HexFormat = 0;
10002d96:	c402                	sw	zero,8(sp)

    while(*format)
10002d98:	4782                	lw	a5,0(sp)
10002d9a:	0007c703          	lbu	a4,0(a5)
10002d9e:	e721                	bnez	a4,10002de6 <dbg_print_string_raw+0x62>
                }
            }//switch
        }//if
    }//while
    // Send packet
    uart_send(LOG_UART, uart_tx_buff, uart_tx_local_ptr);
10002da0:	00f14603          	lbu	a2,15(sp)
10002da4:	104c                	addi	a1,sp,36
10002da6:	41001537          	lui	a0,0x41001
10002daa:	3ddd                	jal	10002ca0 <uart_send>
}
10002dac:	50de                	lw	ra,244(sp)
10002dae:	544e                	lw	s0,240(sp)
10002db0:	54be                	lw	s1,236(sp)
10002db2:	0f810113          	addi	sp,sp,248
10002db6:	8082                	ret
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
10002db8:	0685                	addi	a3,a3,1 # e0800001 <__StackTop+0xc07fc001>
10002dba:	4782                	lw	a5,0(sp)
10002dbc:	00d78433          	add	s0,a5,a3
10002dc0:	00044703          	lbu	a4,0(s0)
10002dc4:	1cc70663          	beq	a4,a2,10002f90 <dbg_print_string_raw+0x20c>
10002dc8:	fb65                	bnez	a4,10002db8 <dbg_print_string_raw+0x34>
        if(ulIdx>0)
10002dca:	ce81                	beqz	a3,10002de2 <dbg_print_string_raw+0x5e>
            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format, ulIdx);
10002dcc:	4602                	lw	a2,0(sp)
10002dce:	00f10593          	addi	a1,sp,15
10002dd2:	1048                	addi	a0,sp,36
10002dd4:	c23a                	sw	a4,4(sp)
10002dd6:	3fad                	jal	10002d50 <print_string_to_buf>
        if(*format == '%')
10002dd8:	4712                	lw	a4,4(sp)
10002dda:	02500693          	li	a3,37
10002dde:	1ad70b63          	beq	a4,a3,10002f94 <dbg_print_string_raw+0x210>
        format += ulIdx;
10002de2:	c022                	sw	s0,0(sp)
10002de4:	bf55                	j	10002d98 <dbg_print_string_raw+0x14>
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
10002de6:	4681                	li	a3,0
10002de8:	02500613          	li	a2,37
10002dec:	b7f9                	j	10002dba <dbg_print_string_raw+0x36>
           switch(*format++)
10002dee:	f9d70713          	addi	a4,a4,-99
10002df2:	0ff77713          	zext.b	a4,a4
10002df6:	465d                	li	a2,23
10002df8:	1ce66c63          	bltu	a2,a4,10002fd0 <dbg_print_string_raw+0x24c>
10002dfc:	10005637          	lui	a2,0x10005
10002e00:	070a                	slli	a4,a4,0x2
10002e02:	cf060613          	addi	a2,a2,-784 # 10004cf0 <gpadc_batvoltoffset+0x10>
10002e06:	9732                	add	a4,a4,a2
10002e08:	4318                	lw	a4,0(a4)
10002e0a:	8702                	jr	a4
10002e0c:	05800693          	li	a3,88
10002e10:	1cd71063          	bne	a4,a3,10002fd0 <dbg_print_string_raw+0x24c>
                    ulValue = va_arg(vaArgP, unsigned long);
10002e14:	00448793          	addi	a5,s1,4
10002e18:	c23e                	sw	a5,4(sp)
10002e1a:	409c                	lw	a5,0(s1)
                     HexFormat='x';
10002e1c:	c43a                	sw	a4,8(sp)
                    ulNeg = 0;
10002e1e:	4581                	li	a1,0
                    ulBase = 16;
10002e20:	4741                	li	a4,16
                    ulValue = va_arg(vaArgP, unsigned long);
10002e22:	c83e                	sw	a5,16(sp)
                    for(ulIdx = 1;
10002e24:	4505                	li	a0,1
                        (((ulIdx * ulBase) <= ulValue) &&
10002e26:	02e536b3          	mulhu	a3,a0,a4
10002e2a:	02e50633          	mul	a2,a0,a4
10002e2e:	00d036b3          	snez	a3,a3
10002e32:	00c7e463          	bltu	a5,a2,10002e3a <dbg_print_string_raw+0xb6>
10002e36:	12068063          	beqz	a3,10002f56 <dbg_print_string_raw+0x1d2>
                    if(ulNeg)
10002e3a:	4681                	li	a3,0
10002e3c:	cd81                	beqz	a1,10002e54 <dbg_print_string_raw+0xd0>
                    if(ulNeg && (cFill == '0'))
10002e3e:	03000613          	li	a2,48
                        ulCount--;
10002e42:	147d                	addi	s0,s0,-1
                    if(ulNeg && (cFill == '0'))
10002e44:	00c39863          	bne	t2,a2,10002e54 <dbg_print_string_raw+0xd0>
                        pcBuf[ulPos++] = '-';
10002e48:	02d00693          	li	a3,45
10002e4c:	00d10a23          	sb	a3,20(sp)
10002e50:	86ae                	mv	a3,a1
                        ulNeg = 0;
10002e52:	4581                	li	a1,0
                    if((ulCount > 1) && (ulCount < 16))
10002e54:	ffe40313          	addi	t1,s0,-2
10002e58:	42b5                	li	t0,13
10002e5a:	0850                	addi	a2,sp,20
10002e5c:	0062ef63          	bltu	t0,t1,10002e7a <dbg_print_string_raw+0xf6>
                        for(ulCount--; ulCount; ulCount--)
10002e60:	fff40313          	addi	t1,s0,-1
10002e64:	00d602b3          	add	t0,a2,a3
                            pcBuf[ulPos++] = cFill;
10002e68:	00728023          	sb	t2,0(t0)
                        for(ulCount--; ulCount; ulCount--)
10002e6c:	137d                	addi	t1,t1,-1
10002e6e:	0285                	addi	t0,t0,1
10002e70:	fe031ce3          	bnez	t1,10002e68 <dbg_print_string_raw+0xe4>
10002e74:	9436                	add	s0,s0,a3
10002e76:	fff40693          	addi	a3,s0,-1
                    if(ulNeg)
10002e7a:	c991                	beqz	a1,10002e8e <dbg_print_string_raw+0x10a>
                        pcBuf[ulPos++] = '-';
10002e7c:	0e068593          	addi	a1,a3,224
10002e80:	0060                	addi	s0,sp,12
10002e82:	95a2                	add	a1,a1,s0
10002e84:	02d00313          	li	t1,45
10002e88:	f2658423          	sb	t1,-216(a1)
10002e8c:	0685                	addi	a3,a3,1
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
10002e8e:	100055b7          	lui	a1,0x10005
10002e92:	a2058393          	addi	t2,a1,-1504 # 10004a20 <memset+0x180>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
10002e96:	100055b7          	lui	a1,0x10005
10002e9a:	07800413          	li	s0,120
10002e9e:	a0c58593          	addi	a1,a1,-1524 # 10004a0c <memset+0x16c>
                    for(; ulIdx; ulIdx /= ulBase)
10002ea2:	ed4d                	bnez	a0,10002f5c <dbg_print_string_raw+0x1d8>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcBuf, ulPos);
10002ea4:	00f10593          	addi	a1,sp,15
10002ea8:	1048                	addi	a0,sp,36
10002eaa:	355d                	jal	10002d50 <print_string_to_buf>
                    break;
10002eac:	4492                	lw	s1,4(sp)
10002eae:	b5ed                	j	10002d98 <dbg_print_string_raw+0x14>
                    if((format[-1] == '0') && (ulCount == 0))
10002eb0:	03000613          	li	a2,48
10002eb4:	00c71463          	bne	a4,a2,10002ebc <dbg_print_string_raw+0x138>
10002eb8:	e011                	bnez	s0,10002ebc <dbg_print_string_raw+0x138>
                        cFill = '0';
10002eba:	83ba                	mv	t2,a4
                    ulCount *= 10;
10002ebc:	4629                	li	a2,10
10002ebe:	02c40633          	mul	a2,s0,a2
10002ec2:	fd060613          	addi	a2,a2,-48
                    ulCount += format[-1] - '0';
10002ec6:	00c70433          	add	s0,a4,a2
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
10002eca:	4602                	lw	a2,0(sp)
10002ecc:	a8e9                	j	10002fa6 <dbg_print_string_raw+0x222>
                    ulValue = va_arg(vaArgP, unsigned long);
10002ece:	409c                	lw	a5,0(s1)
10002ed0:	00448413          	addi	s0,s1,4
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)&ulValue, 1);
10002ed4:	4685                	li	a3,1
10002ed6:	0810                	addi	a2,sp,16
10002ed8:	00f10593          	addi	a1,sp,15
10002edc:	1048                	addi	a0,sp,36
                    ulValue = va_arg(vaArgP, unsigned long);
10002ede:	c83e                	sw	a5,16(sp)
10002ee0:	84a2                	mv	s1,s0
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)&ulValue, 1);
10002ee2:	35bd                	jal	10002d50 <print_string_to_buf>
                    break;
10002ee4:	bd55                	j	10002d98 <dbg_print_string_raw+0x14>
                    ulValue = va_arg(vaArgP, unsigned long);
10002ee6:	00448793          	addi	a5,s1,4
10002eea:	c23e                	sw	a5,4(sp)
10002eec:	409c                	lw	a5,0(s1)
                    if((long)ulValue < 0)
10002eee:	0407db63          	bgez	a5,10002f44 <dbg_print_string_raw+0x1c0>
                        ulValue = -(long)ulValue;
10002ef2:	40f007b3          	neg	a5,a5
                        ulNeg = 1;
10002ef6:	4585                	li	a1,1
                    ulBase = 10;
10002ef8:	4729                	li	a4,10
10002efa:	b725                	j	10002e22 <dbg_print_string_raw+0x9e>
                    pcStr = va_arg(vaArgP, char *);
10002efc:	4090                	lw	a2,0(s1)
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
10002efe:	4681                	li	a3,0
10002f00:	00d60733          	add	a4,a2,a3
10002f04:	00074703          	lbu	a4,0(a4)
10002f08:	eb19                	bnez	a4,10002f1e <dbg_print_string_raw+0x19a>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcStr, ulIdx);
10002f0a:	00f10593          	addi	a1,sp,15
10002f0e:	1048                	addi	a0,sp,36
10002f10:	c236                	sw	a3,4(sp)
10002f12:	3d3d                	jal	10002d50 <print_string_to_buf>
                    if(ulCount > ulIdx)
10002f14:	4692                	lw	a3,4(sp)
10002f16:	0086e663          	bltu	a3,s0,10002f22 <dbg_print_string_raw+0x19e>
                    pcStr = va_arg(vaArgP, char *);
10002f1a:	0491                	addi	s1,s1,4
10002f1c:	bdb5                	j	10002d98 <dbg_print_string_raw+0x14>
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
10002f1e:	0685                	addi	a3,a3,1
10002f20:	b7c5                	j	10002f00 <dbg_print_string_raw+0x17c>
                        ulCount -= ulIdx;
10002f22:	8c15                	sub	s0,s0,a3
                            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)" ", 1);
10002f24:	10005637          	lui	a2,0x10005
10002f28:	4685                	li	a3,1
10002f2a:	a0860613          	addi	a2,a2,-1528 # 10004a08 <memset+0x168>
10002f2e:	00f10593          	addi	a1,sp,15
10002f32:	1048                	addi	a0,sp,36
10002f34:	147d                	addi	s0,s0,-1
10002f36:	3d29                	jal	10002d50 <print_string_to_buf>
                        while(ulCount--)
10002f38:	f475                	bnez	s0,10002f24 <dbg_print_string_raw+0x1a0>
10002f3a:	b7c5                	j	10002f1a <dbg_print_string_raw+0x196>
                    ulValue = va_arg(vaArgP, unsigned long);
10002f3c:	00448793          	addi	a5,s1,4
10002f40:	c23e                	sw	a5,4(sp)
10002f42:	409c                	lw	a5,0(s1)
                        ulNeg = 0;
10002f44:	4581                	li	a1,0
10002f46:	bf4d                	j	10002ef8 <dbg_print_string_raw+0x174>
                    ulValue = va_arg(vaArgP, unsigned long);
10002f48:	00448793          	addi	a5,s1,4
10002f4c:	c23e                	sw	a5,4(sp)
                     HexFormat='x';
10002f4e:	07800713          	li	a4,120
                    ulValue = va_arg(vaArgP, unsigned long);
10002f52:	409c                	lw	a5,0(s1)
                     HexFormat='x';
10002f54:	b5e1                	j	10002e1c <dbg_print_string_raw+0x98>
                        ulIdx *= ulBase, ulCount--)
10002f56:	147d                	addi	s0,s0,-1
10002f58:	8532                	mv	a0,a2
10002f5a:	b5f1                	j	10002e26 <dbg_print_string_raw+0xa2>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
10002f5c:	02a7d333          	divu	t1,a5,a0
10002f60:	44a2                	lw	s1,8(sp)
10002f62:	02e37333          	remu	t1,t1,a4
10002f66:	00849d63          	bne	s1,s0,10002f80 <dbg_print_string_raw+0x1fc>
10002f6a:	932e                	add	t1,t1,a1
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
10002f6c:	00034303          	lbu	t1,0(t1)
10002f70:	00d602b3          	add	t0,a2,a3
10002f74:	0685                	addi	a3,a3,1
10002f76:	00628023          	sb	t1,0(t0)
                    for(; ulIdx; ulIdx /= ulBase)
10002f7a:	02e55533          	divu	a0,a0,a4
10002f7e:	b715                	j	10002ea2 <dbg_print_string_raw+0x11e>
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
10002f80:	931e                	add	t1,t1,t2
10002f82:	b7ed                	j	10002f6c <dbg_print_string_raw+0x1e8>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format - 1, 1);
10002f84:	4685                	li	a3,1
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)"ERROR", 5);
10002f86:	00f10593          	addi	a1,sp,15
10002f8a:	1048                	addi	a0,sp,36
10002f8c:	33d1                	jal	10002d50 <print_string_to_buf>
                    break;
10002f8e:	b529                	j	10002d98 <dbg_print_string_raw+0x14>
        if(ulIdx>0)
10002f90:	e2069ee3          	bnez	a3,10002dcc <dbg_print_string_raw+0x48>
            format++;
10002f94:	00140613          	addi	a2,s0,1
            cFill = ' ';
10002f98:	02000393          	li	t2,32
            ulCount = 0;
10002f9c:	4401                	li	s0,0
           switch(*format++)
10002f9e:	07a00693          	li	a3,122
10002fa2:	06200593          	li	a1,98
10002fa6:	00064703          	lbu	a4,0(a2)
10002faa:	00160793          	addi	a5,a2,1
10002fae:	c03e                	sw	a5,0(sp)
10002fb0:	02e6e063          	bltu	a3,a4,10002fd0 <dbg_print_string_raw+0x24c>
10002fb4:	e2e5ede3          	bltu	a1,a4,10002dee <dbg_print_string_raw+0x6a>
10002fb8:	03900513          	li	a0,57
10002fbc:	e4e568e3          	bltu	a0,a4,10002e0c <dbg_print_string_raw+0x88>
10002fc0:	02f00513          	li	a0,47
10002fc4:	eee566e3          	bltu	a0,a4,10002eb0 <dbg_print_string_raw+0x12c>
10002fc8:	02500693          	li	a3,37
10002fcc:	fad70ce3          	beq	a4,a3,10002f84 <dbg_print_string_raw+0x200>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)"ERROR", 5);
10002fd0:	10005637          	lui	a2,0x10005
10002fd4:	4695                	li	a3,5
10002fd6:	a3460613          	addi	a2,a2,-1484 # 10004a34 <memset+0x194>
10002fda:	b775                	j	10002f86 <dbg_print_string_raw+0x202>

10002fdc <log_dbg_init>:

void log_dbg_init(void)
{
10002fdc:	1171                	addi	sp,sp,-4
	gpio_set_func(LOG_UART_RX_PIN, LOG_UART_RX_FUNC|0x20);
10002fde:	02800593          	li	a1,40
10002fe2:	4521                	li	a0,8
{
10002fe4:	c006                	sw	ra,0(sp)
	gpio_set_func(LOG_UART_RX_PIN, LOG_UART_RX_FUNC|0x20);
10002fe6:	e52ff0ef          	jal	10002638 <gpio_set_func>
    gpio_set_func(LOG_UART_TX_PIN, LOG_UART_TX_FUNC);
10002fea:	45a5                	li	a1,9
10002fec:	852e                	mv	a0,a1
10002fee:	e4aff0ef          	jal	10002638 <gpio_set_func>
	
    uart_init(LOG_UART, LOG_UART_BAUDRATE);
}
10002ff2:	4082                	lw	ra,0(sp)
    uart_init(LOG_UART, LOG_UART_BAUDRATE);
10002ff4:	65f1                	lui	a1,0x1c
10002ff6:	20058593          	addi	a1,a1,512 # 1c200 <__RAM_SIZE+0x18200>
10002ffa:	41001537          	lui	a0,0x41001
}
10002ffe:	0111                	addi	sp,sp,4
    uart_init(LOG_UART, LOG_UART_BAUDRATE);
10003000:	ba5ff06f          	j	10002ba4 <uart_init>

10003004 <log_printf>:

    return 0;
}

void log_printf(const char *format, ...)
{
10003004:	1111                	addi	sp,sp,-28
10003006:	c42e                	sw	a1,8(sp)
	va_list ap;

	va_start(ap, format);
10003008:	002c                	addi	a1,sp,8
{
1000300a:	c206                	sw	ra,4(sp)
1000300c:	c632                	sw	a2,12(sp)
1000300e:	c836                	sw	a3,16(sp)
10003010:	ca3a                	sw	a4,20(sp)
10003012:	cc3e                	sw	a5,24(sp)
	va_start(ap, format);
10003014:	c02e                	sw	a1,0(sp)

    dbg_print_string_raw(format, ap);
10003016:	33bd                	jal	10002d84 <dbg_print_string_raw>

    va_end(ap);
}
10003018:	4092                	lw	ra,4(sp)
1000301a:	0171                	addi	sp,sp,28
1000301c:	8082                	ret

1000301e <hal_clock_get_system_tick>:

/******************************************************************************************/
uint32_t hal_clock_get_system_tick(void)
{
    return _u32_tick;
}
1000301e:	200027b7          	lui	a5,0x20002
10003022:	f307a503          	lw	a0,-208(a5) # 20001f30 <_u32_tick>
10003026:	8082                	ret

10003028 <hal_clock_time_exceed>:
    return _u32_tick;
10003028:	200027b7          	lui	a5,0x20002
uint8_t hal_clock_time_exceed(uint64_t ref, uint32_t span_us)
{
	uint8_t ret = 0;
	uint32_t tick_temp = hal_clock_get_system_tick();

	if(tick_temp >= ref)
1000302c:	f307a783          	lw	a5,-208(a5) # 20001f30 <_u32_tick>
10003030:	ed91                	bnez	a1,1000304c <hal_clock_time_exceed+0x24>
10003032:	00a7ed63          	bltu	a5,a0,1000304c <hal_clock_time_exceed+0x24>
	{
		ret = ((tick_temp - ref) > span_us); 
10003036:	40a78533          	sub	a0,a5,a0
1000303a:	4705                	li	a4,1
1000303c:	00a7e563          	bltu	a5,a0,10003046 <hal_clock_time_exceed+0x1e>
10003040:	00a66363          	bltu	a2,a0,10003046 <hal_clock_time_exceed+0x1e>
10003044:	4701                	li	a4,0
10003046:	0ff77513          	zext.b	a0,a4
1000304a:	8082                	ret
	}
	else
	{
		ret = ((0xFFFFFFFF - ref + tick_temp) > span_us);
1000304c:	fff78713          	addi	a4,a5,-1
10003050:	40a70533          	sub	a0,a4,a0
10003054:	00f037b3          	snez	a5,a5
10003058:	40b785b3          	sub	a1,a5,a1
1000305c:	00a73733          	sltu	a4,a4,a0
10003060:	4785                	li	a5,1
10003062:	00e59563          	bne	a1,a4,1000306c <hal_clock_time_exceed+0x44>
10003066:	00a66363          	bltu	a2,a0,1000306c <hal_clock_time_exceed+0x44>
1000306a:	4781                	li	a5,0
1000306c:	0ff7f513          	zext.b	a0,a5
	}

	return ret;
}
10003070:	8082                	ret

10003072 <hal_clock_time_run>:

void hal_clock_time_run(void)
{
	static uint32_t pre_tick = 0;

	uint32_t cur_tick = REG_RD(0x42000104);// (SYS_CTRL->AON_RTC);
10003072:	420007b7          	lui	a5,0x42000
	
	if(cur_tick >= pre_tick)
	{   
		_u32_tick += (cur_tick - pre_tick);
10003076:	20002637          	lui	a2,0x20002
	uint32_t cur_tick = REG_RD(0x42000104);// (SYS_CTRL->AON_RTC);
1000307a:	1047a703          	lw	a4,260(a5) # 42000104 <__StackTop+0x21ffc104>
	if(cur_tick >= pre_tick)
1000307e:	200026b7          	lui	a3,0x20002
10003082:	f3062783          	lw	a5,-208(a2) # 20001f30 <_u32_tick>
10003086:	f2c6a503          	lw	a0,-212(a3) # 20001f2c <pre_tick.0>
1000308a:	97ba                	add	a5,a5,a4
1000308c:	8f89                	sub	a5,a5,a0
		pre_tick = cur_tick;
	}
	else
	{
		_u32_tick += ( 0xFFFFFFFF- pre_tick + cur_tick);
1000308e:	fff78593          	addi	a1,a5,-1
	if(cur_tick >= pre_tick)
10003092:	00a76363          	bltu	a4,a0,10003098 <hal_clock_time_run+0x26>
		_u32_tick += (cur_tick - pre_tick);
10003096:	85be                	mv	a1,a5
10003098:	f2b62823          	sw	a1,-208(a2)
		pre_tick = cur_tick;
1000309c:	f2e6a623          	sw	a4,-212(a3)
		pre_tick = cur_tick;
	}

}
100030a0:	8082                	ret

100030a2 <Default_Handler>:
100030a2:	400007b7          	lui	a5,0x40000
100030a6:	0f800713          	li	a4,248
100030aa:	10e7a023          	sw	a4,256(a5) # 40000100 <__StackTop+0x1fffc100>
100030ae:	a001                	j	100030ae <Default_Handler+0xc>

100030b0 <clic_init>:
100030b0:	e0800737          	lui	a4,0xe0800
100030b4:	435c                	lw	a5,4(a4)
100030b6:	83d1                	srli	a5,a5,0x14
100030b8:	8bf9                	andi	a5,a5,30
100030ba:	00f70023          	sb	a5,0(a4) # e0800000 <__StackTop+0xc07fc000>
100030be:	4701                	li	a4,0
100030c0:	e0800537          	lui	a0,0xe0800
100030c4:	6585                	lui	a1,0x1
100030c6:	4685                	li	a3,1
100030c8:	03000613          	li	a2,48
100030cc:	00271793          	slli	a5,a4,0x2
100030d0:	97aa                	add	a5,a5,a0
100030d2:	97ae                	add	a5,a5,a1
100030d4:	00d78023          	sb	a3,0(a5)
100030d8:	000780a3          	sb	zero,1(a5)
100030dc:	00d78123          	sb	a3,2(a5)
100030e0:	0705                	addi	a4,a4,1
100030e2:	fec715e3          	bne	a4,a2,100030cc <clic_init+0x1c>
100030e6:	8082                	ret

100030e8 <t1100_rom_init>:
100030e8:	8082                	ret

100030ea <ram_init>:
100030ea:	1171                	addi	sp,sp,-4
100030ec:	c006                	sw	ra,0(sp)
100030ee:	10005737          	lui	a4,0x10005
100030f2:	d6870713          	addi	a4,a4,-664 # 10004d68 <__exidx_end>
100030f6:	100057b7          	lui	a5,0x10005
100030fa:	d7478793          	addi	a5,a5,-652 # 10004d74 <__copy_table_end__>
100030fe:	86ba                	mv	a3,a4
10003100:	853e                	mv	a0,a5
10003102:	04f76563          	bltu	a4,a5,1000314c <ram_init+0x62>
10003106:	10005737          	lui	a4,0x10005
1000310a:	d7470713          	addi	a4,a4,-652 # 10004d74 <__copy_table_end__>
1000310e:	100057b7          	lui	a5,0x10005
10003112:	d7c78793          	addi	a5,a5,-644 # 10004d7c <__etext>
10003116:	06f77063          	bgeu	a4,a5,10003176 <ram_init+0x8c>
1000311a:	86ba                	mv	a3,a4
1000311c:	100055b7          	lui	a1,0x10005
10003120:	d7b58593          	addi	a1,a1,-645 # 10004d7b <__copy_table_end__+0x7>
10003124:	8d99                	sub	a1,a1,a4
10003126:	99e1                	andi	a1,a1,-8
10003128:	05a1                	addi	a1,a1,8
1000312a:	95ba                	add	a1,a1,a4
1000312c:	a089                	j	1000316e <ram_init+0x84>
1000312e:	00279613          	slli	a2,a5,0x2
10003132:	4298                	lw	a4,0(a3)
10003134:	9732                	add	a4,a4,a2
10003136:	430c                	lw	a1,0(a4)
10003138:	42d8                	lw	a4,4(a3)
1000313a:	9732                	add	a4,a4,a2
1000313c:	c30c                	sw	a1,0(a4)
1000313e:	0785                	addi	a5,a5,1
10003140:	4698                	lw	a4,8(a3)
10003142:	fee7e6e3          	bltu	a5,a4,1000312e <ram_init+0x44>
10003146:	06b1                	addi	a3,a3,12
10003148:	faa6ffe3          	bgeu	a3,a0,10003106 <ram_init+0x1c>
1000314c:	4698                	lw	a4,8(a3)
1000314e:	4781                	li	a5,0
10003150:	ff79                	bnez	a4,1000312e <ram_init+0x44>
10003152:	bfd5                	j	10003146 <ram_init+0x5c>
10003154:	4298                	lw	a4,0(a3)
10003156:	00279613          	slli	a2,a5,0x2
1000315a:	9732                	add	a4,a4,a2
1000315c:	00072023          	sw	zero,0(a4)
10003160:	0785                	addi	a5,a5,1
10003162:	42d8                	lw	a4,4(a3)
10003164:	fee7e8e3          	bltu	a5,a4,10003154 <ram_init+0x6a>
10003168:	06a1                	addi	a3,a3,8
1000316a:	00b68663          	beq	a3,a1,10003176 <ram_init+0x8c>
1000316e:	42d8                	lw	a4,4(a3)
10003170:	4781                	li	a5,0
10003172:	f36d                	bnez	a4,10003154 <ram_init+0x6a>
10003174:	bfd5                	j	10003168 <ram_init+0x7e>
10003176:	3f8d                	jal	100030e8 <t1100_rom_init>
10003178:	4082                	lw	ra,0(sp)
1000317a:	0111                	addi	sp,sp,4
1000317c:	8082                	ret

1000317e <sys_entry>:
1000317e:	400007b7          	lui	a5,0x40000
10003182:	4398                	lw	a4,0(a5)
10003184:	6785                	lui	a5,0x1
10003186:	10178793          	addi	a5,a5,257 # 1101 <__STACK_SIZE+0xe01>
1000318a:	00f70363          	beq	a4,a5,10003190 <sys_entry+0x12>
1000318e:	8082                	ret
10003190:	1141                	addi	sp,sp,-16
10003192:	c606                	sw	ra,12(sp)
10003194:	c422                	sw	s0,8(sp)
10003196:	c226                	sw	s1,4(sp)
10003198:	3f89                	jal	100030ea <ram_init>
1000319a:	3f19                	jal	100030b0 <clic_init>
1000319c:	40080437          	lui	s0,0x40080
100031a0:	4785                	li	a5,1
100031a2:	c83c                	sw	a5,80(s0)
100031a4:	42000737          	lui	a4,0x42000
100031a8:	6785                	lui	a5,0x1
100031aa:	70178793          	addi	a5,a5,1793 # 1701 <__STACK_SIZE+0x1401>
100031ae:	10f72023          	sw	a5,256(a4) # 42000100 <__StackTop+0x21ffc100>
100031b2:	2059                	jal	10003238 <otp_load_cfg>
100031b4:	2195                	jal	10003618 <otp_apply_cfg>
100031b6:	52d000ef          	jal	10003ee2 <PMU_OnChip_Init>
100031ba:	400004b7          	lui	s1,0x40000
100031be:	50dc                	lw	a5,36(s1)
100031c0:	001007b7          	lui	a5,0x100
100031c4:	40078793          	addi	a5,a5,1024 # 100400 <__ROM_SIZE+0xc0400>
100031c8:	d0dc                	sw	a5,36(s1)
100031ca:	42002737          	lui	a4,0x42002
100031ce:	431c                	lw	a5,0(a4)
100031d0:	9bf5                	andi	a5,a5,-3
100031d2:	c31c                	sw	a5,0(a4)
100031d4:	11042783          	lw	a5,272(s0) # 40080110 <__StackTop+0x2007c110>
100031d8:	6721                	lui	a4,0x8
100031da:	80070713          	addi	a4,a4,-2048 # 7800 <__RAM_SIZE+0x3800>
100031de:	8fd9                	or	a5,a5,a4
100031e0:	10f42823          	sw	a5,272(s0)
100031e4:	00fcd537          	lui	a0,0xfcd
100031e8:	bff50513          	addi	a0,a0,-1025 # fccbff <__ROM_SIZE+0xf8cbff>
100031ec:	0fffe097          	auipc	ra,0xfffe
100031f0:	bd2080e7          	jalr	-1070(ra) # 20000dbe <poweron_unused_gpio_mask_parse_and_set>
100031f4:	12044783          	lbu	a5,288(s0)
100031f8:	0047e793          	ori	a5,a5,4
100031fc:	12f40023          	sb	a5,288(s0)
10003200:	40000793          	li	a5,1024
10003204:	c49c                	sw	a5,8(s1)
10003206:	c002                	sw	zero,0(sp)
10003208:	4702                	lw	a4,0(sp)
1000320a:	47a5                	li	a5,9
1000320c:	00e7c963          	blt	a5,a4,1000321e <sys_entry+0xa0>
10003210:	873e                	mv	a4,a5
10003212:	4782                	lw	a5,0(sp)
10003214:	0785                	addi	a5,a5,1
10003216:	c03e                	sw	a5,0(sp)
10003218:	4782                	lw	a5,0(sp)
1000321a:	fef75ce3          	bge	a4,a5,10003212 <sys_entry+0x94>
1000321e:	400007b7          	lui	a5,0x40000
10003222:	0007a423          	sw	zero,8(a5) # 40000008 <__StackTop+0x1fffc008>
10003226:	300467f3          	csrrsi	a5,mstatus,8
1000322a:	ecbfc0ef          	jal	100000f4 <main>
1000322e:	40b2                	lw	ra,12(sp)
10003230:	4422                	lw	s0,8(sp)
10003232:	4492                	lw	s1,4(sp)
10003234:	0141                	addi	sp,sp,16
10003236:	8082                	ret

10003238 <otp_load_cfg>:
10003238:	1f8046b7          	lui	a3,0x1f804
1000323c:	f3068713          	addi	a4,a3,-208 # 1f803f30 <__etext+0xf7ff1b4>
10003240:	200027b7          	lui	a5,0x20002
10003244:	f3478793          	addi	a5,a5,-204 # 20001f34 <g_otp_cfg>
10003248:	f7868693          	addi	a3,a3,-136
1000324c:	00072383          	lw	t2,0(a4)
10003250:	00472283          	lw	t0,4(a4)
10003254:	00872303          	lw	t1,8(a4)
10003258:	4748                	lw	a0,12(a4)
1000325a:	4b0c                	lw	a1,16(a4)
1000325c:	4b50                	lw	a2,20(a4)
1000325e:	0077a023          	sw	t2,0(a5)
10003262:	0057a223          	sw	t0,4(a5)
10003266:	0067a423          	sw	t1,8(a5)
1000326a:	c7c8                	sw	a0,12(a5)
1000326c:	cb8c                	sw	a1,16(a5)
1000326e:	cbd0                	sw	a2,20(a5)
10003270:	0761                	addi	a4,a4,24
10003272:	07e1                	addi	a5,a5,24
10003274:	fcd71ce3          	bne	a4,a3,1000324c <otp_load_cfg+0x14>
10003278:	200027b7          	lui	a5,0x20002
1000327c:	f347c703          	lbu	a4,-204(a5) # 20001f34 <g_otp_cfg>
10003280:	0ff00793          	li	a5,255
10003284:	00f71d63          	bne	a4,a5,1000329e <otp_load_cfg+0x66>
10003288:	20002737          	lui	a4,0x20002
1000328c:	f3470713          	addi	a4,a4,-204 # 20001f34 <g_otp_cfg>
10003290:	00074783          	lbu	a5,0(a4)
10003294:	9bc1                	andi	a5,a5,-16
10003296:	00a7e793          	ori	a5,a5,10
1000329a:	00f70023          	sb	a5,0(a4)
1000329e:	200027b7          	lui	a5,0x20002
100032a2:	f367c703          	lbu	a4,-202(a5) # 20001f36 <g_otp_cfg+0x2>
100032a6:	0ff00793          	li	a5,255
100032aa:	10f70f63          	beq	a4,a5,100033c8 <otp_load_cfg+0x190>
100032ae:	200027b7          	lui	a5,0x20002
100032b2:	f387d703          	lhu	a4,-200(a5) # 20001f38 <g_otp_cfg+0x4>
100032b6:	67c1                	lui	a5,0x10
100032b8:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
100032ba:	12f70363          	beq	a4,a5,100033e0 <otp_load_cfg+0x1a8>
100032be:	200027b7          	lui	a5,0x20002
100032c2:	f3a7d703          	lhu	a4,-198(a5) # 20001f3a <g_otp_cfg+0x6>
100032c6:	67c1                	lui	a5,0x10
100032c8:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
100032ca:	12f70263          	beq	a4,a5,100033ee <otp_load_cfg+0x1b6>
100032ce:	200027b7          	lui	a5,0x20002
100032d2:	f3c7d703          	lhu	a4,-196(a5) # 20001f3c <g_otp_cfg+0x8>
100032d6:	67c1                	lui	a5,0x10
100032d8:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
100032da:	12f70163          	beq	a4,a5,100033fc <otp_load_cfg+0x1c4>
100032de:	200027b7          	lui	a5,0x20002
100032e2:	f407a703          	lw	a4,-192(a5) # 20001f40 <g_otp_cfg+0xc>
100032e6:	57fd                	li	a5,-1
100032e8:	12f70763          	beq	a4,a5,10003416 <otp_load_cfg+0x1de>
100032ec:	200027b7          	lui	a5,0x20002
100032f0:	f447a703          	lw	a4,-188(a5) # 20001f44 <g_otp_cfg+0x10>
100032f4:	57fd                	li	a5,-1
100032f6:	14f70263          	beq	a4,a5,1000343a <otp_load_cfg+0x202>
100032fa:	200027b7          	lui	a5,0x20002
100032fe:	f487a703          	lw	a4,-184(a5) # 20001f48 <g_otp_cfg+0x14>
10003302:	57fd                	li	a5,-1
10003304:	14f70d63          	beq	a4,a5,1000345e <otp_load_cfg+0x226>
10003308:	200027b7          	lui	a5,0x20002
1000330c:	f4c7a703          	lw	a4,-180(a5) # 20001f4c <g_otp_cfg+0x18>
10003310:	57fd                	li	a5,-1
10003312:	16f70863          	beq	a4,a5,10003482 <otp_load_cfg+0x24a>
10003316:	200027b7          	lui	a5,0x20002
1000331a:	f507a703          	lw	a4,-176(a5) # 20001f50 <g_otp_cfg+0x1c>
1000331e:	57fd                	li	a5,-1
10003320:	18f70363          	beq	a4,a5,100034a6 <otp_load_cfg+0x26e>
10003324:	200027b7          	lui	a5,0x20002
10003328:	f547a703          	lw	a4,-172(a5) # 20001f54 <g_otp_cfg+0x20>
1000332c:	57fd                	li	a5,-1
1000332e:	18f70e63          	beq	a4,a5,100034ca <otp_load_cfg+0x292>
10003332:	200027b7          	lui	a5,0x20002
10003336:	f587a703          	lw	a4,-168(a5) # 20001f58 <g_otp_cfg+0x24>
1000333a:	57fd                	li	a5,-1
1000333c:	1af70963          	beq	a4,a5,100034ee <otp_load_cfg+0x2b6>
10003340:	200027b7          	lui	a5,0x20002
10003344:	f5c7a703          	lw	a4,-164(a5) # 20001f5c <g_otp_cfg+0x28>
10003348:	57fd                	li	a5,-1
1000334a:	1cf70663          	beq	a4,a5,10003516 <otp_load_cfg+0x2de>
1000334e:	200027b7          	lui	a5,0x20002
10003352:	f607d703          	lhu	a4,-160(a5) # 20001f60 <g_otp_cfg+0x2c>
10003356:	67c1                	lui	a5,0x10
10003358:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
1000335a:	1ef70063          	beq	a4,a5,1000353a <otp_load_cfg+0x302>
1000335e:	200027b7          	lui	a5,0x20002
10003362:	f647d703          	lhu	a4,-156(a5) # 20001f64 <g_otp_cfg+0x30>
10003366:	67c1                	lui	a5,0x10
10003368:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
1000336a:	1ef70363          	beq	a4,a5,10003550 <otp_load_cfg+0x318>
1000336e:	200027b7          	lui	a5,0x20002
10003372:	f667d703          	lhu	a4,-154(a5) # 20001f66 <g_otp_cfg+0x32>
10003376:	67c1                	lui	a5,0x10
10003378:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
1000337a:	1ef70663          	beq	a4,a5,10003566 <otp_load_cfg+0x32e>
1000337e:	200027b7          	lui	a5,0x20002
10003382:	f687d703          	lhu	a4,-152(a5) # 20001f68 <g_otp_cfg+0x34>
10003386:	67c1                	lui	a5,0x10
10003388:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
1000338a:	1ef70963          	beq	a4,a5,1000357c <otp_load_cfg+0x344>
1000338e:	200027b7          	lui	a5,0x20002
10003392:	f6c7a703          	lw	a4,-148(a5) # 20001f6c <g_otp_cfg+0x38>
10003396:	57fd                	li	a5,-1
10003398:	1ef70f63          	beq	a4,a5,10003596 <otp_load_cfg+0x35e>
1000339c:	200027b7          	lui	a5,0x20002
100033a0:	f707a703          	lw	a4,-144(a5) # 20001f70 <g_otp_cfg+0x3c>
100033a4:	57fd                	li	a5,-1
100033a6:	20f70463          	beq	a4,a5,100035ae <otp_load_cfg+0x376>
100033aa:	200027b7          	lui	a5,0x20002
100033ae:	f747a703          	lw	a4,-140(a5) # 20001f74 <g_otp_cfg+0x40>
100033b2:	57fd                	li	a5,-1
100033b4:	20f70c63          	beq	a4,a5,100035cc <otp_load_cfg+0x394>
100033b8:	200027b7          	lui	a5,0x20002
100033bc:	f787a703          	lw	a4,-136(a5) # 20001f78 <g_otp_cfg+0x44>
100033c0:	57fd                	li	a5,-1
100033c2:	22f70963          	beq	a4,a5,100035f4 <otp_load_cfg+0x3bc>
100033c6:	8082                	ret
100033c8:	20002737          	lui	a4,0x20002
100033cc:	f3470713          	addi	a4,a4,-204 # 20001f34 <g_otp_cfg>
100033d0:	00274783          	lbu	a5,2(a4)
100033d4:	9bc1                	andi	a5,a5,-16
100033d6:	0037e793          	ori	a5,a5,3
100033da:	00f70123          	sb	a5,2(a4)
100033de:	bdc1                	j	100032ae <otp_load_cfg+0x76>
100033e0:	200027b7          	lui	a5,0x20002
100033e4:	f8d00713          	li	a4,-115
100033e8:	f2e78c23          	sb	a4,-200(a5) # 20001f38 <g_otp_cfg+0x4>
100033ec:	bdc9                	j	100032be <otp_load_cfg+0x86>
100033ee:	200027b7          	lui	a5,0x20002
100033f2:	fb700713          	li	a4,-73
100033f6:	f2e78d23          	sb	a4,-198(a5) # 20001f3a <g_otp_cfg+0x6>
100033fa:	bdd1                	j	100032ce <otp_load_cfg+0x96>
100033fc:	20002737          	lui	a4,0x20002
10003400:	f3470713          	addi	a4,a4,-204 # 20001f34 <g_otp_cfg>
10003404:	00875783          	lhu	a5,8(a4)
10003408:	c007f793          	andi	a5,a5,-1024
1000340c:	1407e793          	ori	a5,a5,320
10003410:	00f71423          	sh	a5,8(a4)
10003414:	b5e9                	j	100032de <otp_load_cfg+0xa6>
10003416:	20002737          	lui	a4,0x20002
1000341a:	f3470713          	addi	a4,a4,-204 # 20001f34 <g_otp_cfg>
1000341e:	475c                	lw	a5,12(a4)
10003420:	76fd                	lui	a3,0xfffff
10003422:	8ff5                	and	a5,a5,a3
10003424:	2587e793          	ori	a5,a5,600
10003428:	fc0106b7          	lui	a3,0xfc010
1000342c:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
1000342e:	8ff5                	and	a5,a5,a3
10003430:	02ab06b7          	lui	a3,0x2ab0
10003434:	8fd5                	or	a5,a5,a3
10003436:	c75c                	sw	a5,12(a4)
10003438:	bd55                	j	100032ec <otp_load_cfg+0xb4>
1000343a:	20002737          	lui	a4,0x20002
1000343e:	f3470713          	addi	a4,a4,-204 # 20001f34 <g_otp_cfg>
10003442:	4b1c                	lw	a5,16(a4)
10003444:	76fd                	lui	a3,0xfffff
10003446:	8ff5                	and	a5,a5,a3
10003448:	0c87e793          	ori	a5,a5,200
1000344c:	fc0106b7          	lui	a3,0xfc010
10003450:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003452:	8ff5                	and	a5,a5,a3
10003454:	00e406b7          	lui	a3,0xe40
10003458:	8fd5                	or	a5,a5,a3
1000345a:	cb1c                	sw	a5,16(a4)
1000345c:	bd79                	j	100032fa <otp_load_cfg+0xc2>
1000345e:	20002737          	lui	a4,0x20002
10003462:	f3470713          	addi	a4,a4,-204 # 20001f34 <g_otp_cfg>
10003466:	4b5c                	lw	a5,20(a4)
10003468:	76fd                	lui	a3,0xfffff
1000346a:	8ff5                	and	a5,a5,a3
1000346c:	4b07e793          	ori	a5,a5,1200
10003470:	fc0106b7          	lui	a3,0xfc010
10003474:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003476:	8ff5                	and	a5,a5,a3
10003478:	02ab06b7          	lui	a3,0x2ab0
1000347c:	8fd5                	or	a5,a5,a3
1000347e:	cb5c                	sw	a5,20(a4)
10003480:	b561                	j	10003308 <otp_load_cfg+0xd0>
10003482:	20002737          	lui	a4,0x20002
10003486:	f3470713          	addi	a4,a4,-204 # 20001f34 <g_otp_cfg>
1000348a:	4f1c                	lw	a5,24(a4)
1000348c:	76fd                	lui	a3,0xfffff
1000348e:	8ff5                	and	a5,a5,a3
10003490:	1907e793          	ori	a5,a5,400
10003494:	fc0106b7          	lui	a3,0xfc010
10003498:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
1000349a:	8ff5                	and	a5,a5,a3
1000349c:	00e406b7          	lui	a3,0xe40
100034a0:	8fd5                	or	a5,a5,a3
100034a2:	cf1c                	sw	a5,24(a4)
100034a4:	bd8d                	j	10003316 <otp_load_cfg+0xde>
100034a6:	20002737          	lui	a4,0x20002
100034aa:	f3470713          	addi	a4,a4,-204 # 20001f34 <g_otp_cfg>
100034ae:	4f5c                	lw	a5,28(a4)
100034b0:	76fd                	lui	a3,0xfffff
100034b2:	8ff5                	and	a5,a5,a3
100034b4:	7087e793          	ori	a5,a5,1800
100034b8:	fc0106b7          	lui	a3,0xfc010
100034bc:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
100034be:	8ff5                	and	a5,a5,a3
100034c0:	02ab06b7          	lui	a3,0x2ab0
100034c4:	8fd5                	or	a5,a5,a3
100034c6:	cf5c                	sw	a5,28(a4)
100034c8:	bdb1                	j	10003324 <otp_load_cfg+0xec>
100034ca:	20002737          	lui	a4,0x20002
100034ce:	f3470713          	addi	a4,a4,-204 # 20001f34 <g_otp_cfg>
100034d2:	531c                	lw	a5,32(a4)
100034d4:	76fd                	lui	a3,0xfffff
100034d6:	8ff5                	and	a5,a5,a3
100034d8:	2587e793          	ori	a5,a5,600
100034dc:	fc0106b7          	lui	a3,0xfc010
100034e0:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
100034e2:	8ff5                	and	a5,a5,a3
100034e4:	00e406b7          	lui	a3,0xe40
100034e8:	8fd5                	or	a5,a5,a3
100034ea:	d31c                	sw	a5,32(a4)
100034ec:	b599                	j	10003332 <otp_load_cfg+0xfa>
100034ee:	20002737          	lui	a4,0x20002
100034f2:	f3470713          	addi	a4,a4,-204 # 20001f34 <g_otp_cfg>
100034f6:	535c                	lw	a5,36(a4)
100034f8:	76fd                	lui	a3,0xfffff
100034fa:	8ff5                	and	a5,a5,a3
100034fc:	6685                	lui	a3,0x1
100034fe:	96068693          	addi	a3,a3,-1696 # 960 <__STACK_SIZE+0x660>
10003502:	8fd5                	or	a5,a5,a3
10003504:	fc0106b7          	lui	a3,0xfc010
10003508:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
1000350a:	8ff5                	and	a5,a5,a3
1000350c:	02ab06b7          	lui	a3,0x2ab0
10003510:	8fd5                	or	a5,a5,a3
10003512:	d35c                	sw	a5,36(a4)
10003514:	b535                	j	10003340 <otp_load_cfg+0x108>
10003516:	20002737          	lui	a4,0x20002
1000351a:	f3470713          	addi	a4,a4,-204 # 20001f34 <g_otp_cfg>
1000351e:	571c                	lw	a5,40(a4)
10003520:	76fd                	lui	a3,0xfffff
10003522:	8ff5                	and	a5,a5,a3
10003524:	3207e793          	ori	a5,a5,800
10003528:	fc0106b7          	lui	a3,0xfc010
1000352c:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
1000352e:	8ff5                	and	a5,a5,a3
10003530:	00e406b7          	lui	a3,0xe40
10003534:	8fd5                	or	a5,a5,a3
10003536:	d71c                	sw	a5,40(a4)
10003538:	bd19                	j	1000334e <otp_load_cfg+0x116>
1000353a:	200027b7          	lui	a5,0x20002
1000353e:	f3478793          	addi	a5,a5,-204 # 20001f34 <g_otp_cfg>
10003542:	02c7d703          	lhu	a4,44(a5)
10003546:	3ff76713          	ori	a4,a4,1023
1000354a:	02e79623          	sh	a4,44(a5)
1000354e:	bd01                	j	1000335e <otp_load_cfg+0x126>
10003550:	200027b7          	lui	a5,0x20002
10003554:	f3478793          	addi	a5,a5,-204 # 20001f34 <g_otp_cfg>
10003558:	0307d703          	lhu	a4,48(a5)
1000355c:	76fd                	lui	a3,0xfffff
1000355e:	8f75                	and	a4,a4,a3
10003560:	02e79823          	sh	a4,48(a5)
10003564:	b529                	j	1000336e <otp_load_cfg+0x136>
10003566:	200027b7          	lui	a5,0x20002
1000356a:	f3478793          	addi	a5,a5,-204 # 20001f34 <g_otp_cfg>
1000356e:	0327d703          	lhu	a4,50(a5)
10003572:	76fd                	lui	a3,0xfffff
10003574:	8f75                	and	a4,a4,a3
10003576:	02e79923          	sh	a4,50(a5)
1000357a:	b511                	j	1000337e <otp_load_cfg+0x146>
1000357c:	20002737          	lui	a4,0x20002
10003580:	f3470713          	addi	a4,a4,-204 # 20001f34 <g_otp_cfg>
10003584:	03475783          	lhu	a5,52(a4)
10003588:	76fd                	lui	a3,0xfffff
1000358a:	8ff5                	and	a5,a5,a3
1000358c:	40c7e793          	ori	a5,a5,1036
10003590:	02f71a23          	sh	a5,52(a4)
10003594:	bbed                	j	1000338e <otp_load_cfg+0x156>
10003596:	20002737          	lui	a4,0x20002
1000359a:	f3470713          	addi	a4,a4,-204 # 20001f34 <g_otp_cfg>
1000359e:	5f1c                	lw	a5,56(a4)
100035a0:	800006b7          	lui	a3,0x80000
100035a4:	8ff5                	and	a5,a5,a3
100035a6:	0357e793          	ori	a5,a5,53
100035aa:	df1c                	sw	a5,56(a4)
100035ac:	bbc5                	j	1000339c <otp_load_cfg+0x164>
100035ae:	20002737          	lui	a4,0x20002
100035b2:	f3470713          	addi	a4,a4,-204 # 20001f34 <g_otp_cfg>
100035b6:	5f5c                	lw	a5,60(a4)
100035b8:	800006b7          	lui	a3,0x80000
100035bc:	8ff5                	and	a5,a5,a3
100035be:	0003b6b7          	lui	a3,0x3b
100035c2:	98068693          	addi	a3,a3,-1664 # 3a980 <__RAM_SIZE+0x36980>
100035c6:	8fd5                	or	a5,a5,a3
100035c8:	df5c                	sw	a5,60(a4)
100035ca:	b3c5                	j	100033aa <otp_load_cfg+0x172>
100035cc:	20002737          	lui	a4,0x20002
100035d0:	f3470713          	addi	a4,a4,-204 # 20001f34 <g_otp_cfg>
100035d4:	433c                	lw	a5,64(a4)
100035d6:	76fd                	lui	a3,0xfffff
100035d8:	8ff5                	and	a5,a5,a3
100035da:	6685                	lui	a3,0x1
100035dc:	bb868693          	addi	a3,a3,-1096 # bb8 <__STACK_SIZE+0x8b8>
100035e0:	8fd5                	or	a5,a5,a3
100035e2:	fc0106b7          	lui	a3,0xfc010
100035e6:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
100035e8:	8ff5                	and	a5,a5,a3
100035ea:	035506b7          	lui	a3,0x3550
100035ee:	8fd5                	or	a5,a5,a3
100035f0:	c33c                	sw	a5,64(a4)
100035f2:	b3d9                	j	100033b8 <otp_load_cfg+0x180>
100035f4:	20002737          	lui	a4,0x20002
100035f8:	f3470713          	addi	a4,a4,-204 # 20001f34 <g_otp_cfg>
100035fc:	437c                	lw	a5,68(a4)
100035fe:	76fd                	lui	a3,0xfffff
10003600:	8ff5                	and	a5,a5,a3
10003602:	7d07e793          	ori	a5,a5,2000
10003606:	fc0106b7          	lui	a3,0xfc010
1000360a:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
1000360c:	8ff5                	and	a5,a5,a3
1000360e:	023906b7          	lui	a3,0x2390
10003612:	8fd5                	or	a5,a5,a3
10003614:	c37c                	sw	a5,68(a4)
10003616:	8082                	ret

10003618 <otp_apply_cfg>:
10003618:	400807b7          	lui	a5,0x40080
1000361c:	1047a603          	lw	a2,260(a5) # 40080104 <__StackTop+0x2007c104>
10003620:	fffc4737          	lui	a4,0xfffc4
10003624:	177d                	addi	a4,a4,-1 # fffc3fff <__StackTop+0xdffbffff>
10003626:	8e79                	and	a2,a2,a4
10003628:	20002737          	lui	a4,0x20002
1000362c:	f3470713          	addi	a4,a4,-204 # 20001f34 <g_otp_cfg>
10003630:	00275683          	lhu	a3,2(a4)
10003634:	8abd                	andi	a3,a3,15
10003636:	06ba                	slli	a3,a3,0xe
10003638:	8ed1                	or	a3,a3,a2
1000363a:	10d7a223          	sw	a3,260(a5)
1000363e:	1087a603          	lw	a2,264(a5)
10003642:	76c1                	lui	a3,0xffff0
10003644:	0ff68693          	addi	a3,a3,255 # ffff00ff <__StackTop+0xdffec0ff>
10003648:	8e75                	and	a2,a2,a3
1000364a:	00474683          	lbu	a3,4(a4)
1000364e:	06a2                	slli	a3,a3,0x8
10003650:	8ed1                	or	a3,a3,a2
10003652:	10d7a423          	sw	a3,264(a5)
10003656:	10c7a603          	lw	a2,268(a5)
1000365a:	76e1                	lui	a3,0xffff8
1000365c:	07f68693          	addi	a3,a3,127 # ffff807f <__StackTop+0xdfff407f>
10003660:	8e75                	and	a2,a2,a3
10003662:	00674683          	lbu	a3,6(a4)
10003666:	069e                	slli	a3,a3,0x7
10003668:	8ed1                	or	a3,a3,a2
1000366a:	10d7a623          	sw	a3,268(a5)
1000366e:	1107a603          	lw	a2,272(a5)
10003672:	ff0406b7          	lui	a3,0xff040
10003676:	16fd                	addi	a3,a3,-1 # ff03ffff <__StackTop+0xdf03bfff>
10003678:	8e75                	and	a2,a2,a3
1000367a:	5f14                	lw	a3,56(a4)
1000367c:	06ca                	slli	a3,a3,0x12
1000367e:	8ed1                	or	a3,a3,a2
10003680:	10d7a823          	sw	a3,272(a5)
10003684:	42002637          	lui	a2,0x42002
10003688:	4614                	lw	a3,8(a2)
1000368a:	880007b7          	lui	a5,0x88000
1000368e:	17fd                	addi	a5,a5,-1 # 87ffffff <__StackTop+0x67ffbfff>
10003690:	8efd                	and	a3,a3,a5
10003692:	431c                	lw	a5,0(a4)
10003694:	8bbd                	andi	a5,a5,15
10003696:	07ee                	slli	a5,a5,0x1b
10003698:	8fd5                	or	a5,a5,a3
1000369a:	c61c                	sw	a5,8(a2)
1000369c:	8082                	ret

1000369e <cal_autolen_pkt_desc_offset>:
1000369e:	200027b7          	lui	a5,0x20002
100036a2:	f6078e23          	sb	zero,-132(a5) # 20001f7c <autolen_pkt_desc_offset>
100036a6:	200027b7          	lui	a5,0x20002
100036aa:	fa07c783          	lbu	a5,-96(a5) # 20001fa0 <rf_2g4_mgr+0x1c>
100036ae:	cf9d                	beqz	a5,100036ec <cal_autolen_pkt_desc_offset+0x4e>
100036b0:	200027b7          	lui	a5,0x20002
100036b4:	fa17c783          	lbu	a5,-95(a5) # 20001fa1 <rf_2g4_mgr+0x1d>
100036b8:	c791                	beqz	a5,100036c4 <cal_autolen_pkt_desc_offset+0x26>
100036ba:	200027b7          	lui	a5,0x20002
100036be:	4705                	li	a4,1
100036c0:	f6e78e23          	sb	a4,-132(a5) # 20001f7c <autolen_pkt_desc_offset>
100036c4:	200027b7          	lui	a5,0x20002
100036c8:	f7c78793          	addi	a5,a5,-132 # 20001f7c <autolen_pkt_desc_offset>
100036cc:	0007c703          	lbu	a4,0(a5)
100036d0:	00170693          	addi	a3,a4,1
100036d4:	00d78023          	sb	a3,0(a5)
100036d8:	200027b7          	lui	a5,0x20002
100036dc:	fa37c783          	lbu	a5,-93(a5) # 20001fa3 <rf_2g4_mgr+0x1f>
100036e0:	c791                	beqz	a5,100036ec <cal_autolen_pkt_desc_offset+0x4e>
100036e2:	0709                	addi	a4,a4,2
100036e4:	200027b7          	lui	a5,0x20002
100036e8:	f6e78e23          	sb	a4,-132(a5) # 20001f7c <autolen_pkt_desc_offset>
100036ec:	8082                	ret

100036ee <RF_2G4_DescInit_Mode>:
100036ee:	200027b7          	lui	a5,0x20002
100036f2:	0127c703          	lbu	a4,18(a5) # 20002012 <rf_2g4_thld+0x2>
100036f6:	200027b7          	lui	a5,0x20002
100036fa:	06878793          	addi	a5,a5,104 # 20002068 <rf_common_desc_modem_rx>
100036fe:	08f50c63          	beq	a0,a5,10003796 <RF_2G4_DescInit_Mode+0xa8>
10003702:	420026b7          	lui	a3,0x42002
10003706:	0c06a783          	lw	a5,192(a3) # 420020c0 <__StackTop+0x21ffe0c0>
1000370a:	07f7f793          	andi	a5,a5,127
1000370e:	0cf6a023          	sw	a5,192(a3)
10003712:	200027b7          	lui	a5,0x20002
10003716:	f867c783          	lbu	a5,-122(a5) # 20001f86 <rf_2g4_mgr+0x2>
1000371a:	46c5                	li	a3,17
1000371c:	cf95                	beqz	a5,10003758 <RF_2G4_DescInit_Mode+0x6a>
1000371e:	4605                	li	a2,1
10003720:	04c78463          	beq	a5,a2,10003768 <RF_2G4_DescInit_Mode+0x7a>
10003724:	08000793          	li	a5,128
10003728:	42001637          	lui	a2,0x42001
1000372c:	00460593          	addi	a1,a2,4 # 42001004 <__StackTop+0x21ffd004>
10003730:	c10c                	sw	a1,0(a0)
10003732:	06c2                	slli	a3,a3,0x10
10003734:	6589                	lui	a1,0x2
10003736:	8ecd                	or	a3,a3,a1
10003738:	c154                	sw	a3,4(a0)
1000373a:	08c60693          	addi	a3,a2,140
1000373e:	c514                	sw	a3,8(a0)
10003740:	0742                	slli	a4,a4,0x10
10003742:	8f4d                	or	a4,a4,a1
10003744:	c558                	sw	a4,12(a0)
10003746:	05060613          	addi	a2,a2,80
1000374a:	c910                	sw	a2,16(a0)
1000374c:	07c2                	slli	a5,a5,0x10
1000374e:	8fcd                	or	a5,a5,a1
10003750:	0087e793          	ori	a5,a5,8
10003754:	c95c                	sw	a5,20(a0)
10003756:	8082                	ret
10003758:	46c5                	li	a3,17
1000375a:	200027b7          	lui	a5,0x20002
1000375e:	0107c703          	lbu	a4,16(a5) # 20002010 <rf_2g4_thld>
10003762:	08000793          	li	a5,128
10003766:	b7c9                	j	10003728 <RF_2G4_DescInit_Mode+0x3a>
10003768:	420026b7          	lui	a3,0x42002
1000376c:	0c06a703          	lw	a4,192(a3) # 420020c0 <__StackTop+0x21ffe0c0>
10003770:	08076713          	ori	a4,a4,128
10003774:	0ce6a023          	sw	a4,192(a3)
10003778:	20002737          	lui	a4,0x20002
1000377c:	06870713          	addi	a4,a4,104 # 20002068 <rf_common_desc_modem_rx>
10003780:	468d                	li	a3,3
10003782:	00e50363          	beq	a0,a4,10003788 <RF_2G4_DescInit_Mode+0x9a>
10003786:	86be                	mv	a3,a5
10003788:	200027b7          	lui	a5,0x20002
1000378c:	0117c703          	lbu	a4,17(a5) # 20002011 <rf_2g4_thld+0x1>
10003790:	08400793          	li	a5,132
10003794:	bf51                	j	10003728 <RF_2G4_DescInit_Mode+0x3a>
10003796:	420026b7          	lui	a3,0x42002
1000379a:	0c06a783          	lw	a5,192(a3) # 420020c0 <__StackTop+0x21ffe0c0>
1000379e:	07f7f793          	andi	a5,a5,127
100037a2:	0cf6a023          	sw	a5,192(a3)
100037a6:	200027b7          	lui	a5,0x20002
100037aa:	f867c783          	lbu	a5,-122(a5) # 20001f86 <rf_2g4_mgr+0x2>
100037ae:	4685                	li	a3,1
100037b0:	f7bd                	bnez	a5,1000371e <RF_2G4_DescInit_Mode+0x30>
100037b2:	4685                	li	a3,1
100037b4:	b75d                	j	1000375a <RF_2G4_DescInit_Mode+0x6c>

100037b6 <RF_2G4_UpdateDesc_TxCommon>:
100037b6:	20002537          	lui	a0,0x20002
100037ba:	01850513          	addi	a0,a0,24 # 20002018 <rf_2g4_tx_pkt_desc>
100037be:	200027b7          	lui	a5,0x20002
100037c2:	fc078793          	addi	a5,a5,-64 # 20001fc0 <rf_2g4_preamble>
100037c6:	c11c                	sw	a5,0(a0)
100037c8:	200026b7          	lui	a3,0x20002
100037cc:	f8468693          	addi	a3,a3,-124 # 20001f84 <rf_2g4_mgr>
100037d0:	0036c703          	lbu	a4,3(a3)
100037d4:	070e                	slli	a4,a4,0x3
100037d6:	177d                	addi	a4,a4,-1
100037d8:	0742                	slli	a4,a4,0x10
100037da:	6605                	lui	a2,0x1
100037dc:	8f51                	or	a4,a4,a2
100037de:	c158                	sw	a4,4(a0)
100037e0:	00468793          	addi	a5,a3,4
100037e4:	c51c                	sw	a5,8(a0)
100037e6:	00c6c783          	lbu	a5,12(a3)
100037ea:	078e                	slli	a5,a5,0x3
100037ec:	17fd                	addi	a5,a5,-1
100037ee:	07c2                	slli	a5,a5,0x10
100037f0:	8fd1                	or	a5,a5,a2
100037f2:	c55c                	sw	a5,12(a0)
100037f4:	0521                	addi	a0,a0,8
100037f6:	8082                	ret

100037f8 <RF_2G4_UpdateDesc_TxPkt>:
100037f8:	1131                	addi	sp,sp,-20
100037fa:	c806                	sw	ra,16(sp)
100037fc:	c622                	sw	s0,12(sp)
100037fe:	c426                	sw	s1,8(sp)
10003800:	20002437          	lui	s0,0x20002
10003804:	f8440413          	addi	s0,s0,-124 # 20001f84 <rf_2g4_mgr>
10003808:	00f44783          	lbu	a5,15(s0)
1000380c:	079a                	slli	a5,a5,0x6
1000380e:	0407f793          	andi	a5,a5,64
10003812:	c03e                	sw	a5,0(sp)
10003814:	01244783          	lbu	a5,18(s0)
10003818:	0792                	slli	a5,a5,0x4
1000381a:	8bc1                	andi	a5,a5,16
1000381c:	c23e                	sw	a5,4(sp)
1000381e:	00179493          	slli	s1,a5,0x1
10003822:	3f51                	jal	100037b6 <RF_2G4_UpdateDesc_TxCommon>
10003824:	00850713          	addi	a4,a0,8
10003828:	505c                	lw	a5,36(s0)
1000382a:	0087d693          	srli	a3,a5,0x8
1000382e:	02344603          	lbu	a2,35(s0)
10003832:	0ff7f793          	zext.b	a5,a5
10003836:	07a2                	slli	a5,a5,0x8
10003838:	8fd1                	or	a5,a5,a2
1000383a:	40f687b3          	sub	a5,a3,a5
1000383e:	200026b7          	lui	a3,0x20002
10003842:	00f69a23          	sh	a5,20(a3) # 20002014 <rf_2g4_trans_len>
10003846:	01c44783          	lbu	a5,28(s0)
1000384a:	c7b5                	beqz	a5,100038b6 <RF_2G4_UpdateDesc_TxPkt+0xbe>
1000384c:	200027b7          	lui	a5,0x20002
10003850:	fa17c783          	lbu	a5,-95(a5) # 20001fa1 <rf_2g4_mgr+0x1d>
10003854:	c79d                	beqz	a5,10003882 <RF_2G4_UpdateDesc_TxPkt+0x8a>
10003856:	20002737          	lui	a4,0x20002
1000385a:	f8470713          	addi	a4,a4,-124 # 20001f84 <rf_2g4_mgr>
1000385e:	01e70793          	addi	a5,a4,30
10003862:	c51c                	sw	a5,8(a0)
10003864:	01d74783          	lbu	a5,29(a4)
10003868:	17fd                	addi	a5,a5,-1
1000386a:	07c2                	slli	a5,a5,0x10
1000386c:	01174703          	lbu	a4,17(a4)
10003870:	8f45                	or	a4,a4,s1
10003872:	8fd9                	or	a5,a5,a4
10003874:	4702                	lw	a4,0(sp)
10003876:	8fd9                	or	a5,a5,a4
10003878:	6705                	lui	a4,0x1
1000387a:	8fd9                	or	a5,a5,a4
1000387c:	c55c                	sw	a5,12(a0)
1000387e:	01050713          	addi	a4,a0,16
10003882:	200027b7          	lui	a5,0x20002
10003886:	01478793          	addi	a5,a5,20 # 20002014 <rf_2g4_trans_len>
1000388a:	c31c                	sw	a5,0(a4)
1000388c:	200026b7          	lui	a3,0x20002
10003890:	f8468693          	addi	a3,a3,-124 # 20001f84 <rf_2g4_mgr>
10003894:	01c6c783          	lbu	a5,28(a3)
10003898:	17fd                	addi	a5,a5,-1
1000389a:	07c2                	slli	a5,a5,0x10
1000389c:	0116c603          	lbu	a2,17(a3)
100038a0:	8e45                	or	a2,a2,s1
100038a2:	8fd1                	or	a5,a5,a2
100038a4:	4602                	lw	a2,0(sp)
100038a6:	8fd1                	or	a5,a5,a2
100038a8:	6605                	lui	a2,0x1
100038aa:	8fd1                	or	a5,a5,a2
100038ac:	c35c                	sw	a5,4(a4)
100038ae:	01f6c783          	lbu	a5,31(a3)
100038b2:	ebb9                	bnez	a5,10003908 <RF_2G4_UpdateDesc_TxPkt+0x110>
100038b4:	0721                	addi	a4,a4,8 # 1008 <__STACK_SIZE+0xd08>
100038b6:	200026b7          	lui	a3,0x20002
100038ba:	f8468693          	addi	a3,a3,-124 # 20001f84 <rf_2g4_mgr>
100038be:	0236c603          	lbu	a2,35(a3)
100038c2:	0246c783          	lbu	a5,36(a3)
100038c6:	07a2                	slli	a5,a5,0x8
100038c8:	8fd1                	or	a5,a5,a2
100038ca:	20002637          	lui	a2,0x20002
100038ce:	f8062603          	lw	a2,-128(a2) # 20001f80 <rf_2g4_fifo>
100038d2:	97b2                	add	a5,a5,a2
100038d4:	c31c                	sw	a5,0(a4)
100038d6:	200027b7          	lui	a5,0x20002
100038da:	0147d783          	lhu	a5,20(a5) # 20002014 <rf_2g4_trans_len>
100038de:	078e                	slli	a5,a5,0x3
100038e0:	17fd                	addi	a5,a5,-1
100038e2:	07c2                	slli	a5,a5,0x10
100038e4:	0116c683          	lbu	a3,17(a3)
100038e8:	8cd5                	or	s1,s1,a3
100038ea:	8fc5                	or	a5,a5,s1
100038ec:	4692                	lw	a3,4(sp)
100038ee:	8fd5                	or	a5,a5,a3
100038f0:	4682                	lw	a3,0(sp)
100038f2:	8fd5                	or	a5,a5,a3
100038f4:	6685                	lui	a3,0x1
100038f6:	8fd5                	or	a5,a5,a3
100038f8:	0087e793          	ori	a5,a5,8
100038fc:	c35c                	sw	a5,4(a4)
100038fe:	40c2                	lw	ra,16(sp)
10003900:	4432                	lw	s0,12(sp)
10003902:	44a2                	lw	s1,8(sp)
10003904:	0151                	addi	sp,sp,20
10003906:	8082                	ret
10003908:	200026b7          	lui	a3,0x20002
1000390c:	f8468693          	addi	a3,a3,-124 # 20001f84 <rf_2g4_mgr>
10003910:	02068793          	addi	a5,a3,32
10003914:	c71c                	sw	a5,8(a4)
10003916:	01f6c783          	lbu	a5,31(a3)
1000391a:	17fd                	addi	a5,a5,-1
1000391c:	07c2                	slli	a5,a5,0x10
1000391e:	0116c683          	lbu	a3,17(a3)
10003922:	8ec5                	or	a3,a3,s1
10003924:	8fd5                	or	a5,a5,a3
10003926:	4682                	lw	a3,0(sp)
10003928:	8fd5                	or	a5,a5,a3
1000392a:	6685                	lui	a3,0x1
1000392c:	8fd5                	or	a5,a5,a3
1000392e:	c75c                	sw	a5,12(a4)
10003930:	0741                	addi	a4,a4,16
10003932:	b751                	j	100038b6 <RF_2G4_UpdateDesc_TxPkt+0xbe>

10003934 <reverse8>:
10003934:	00151793          	slli	a5,a0,0x1
10003938:	8505                	srai	a0,a0,0x1
1000393a:	05557713          	andi	a4,a0,85
1000393e:	0aa7f513          	andi	a0,a5,170
10003942:	8d59                	or	a0,a0,a4
10003944:	00251793          	slli	a5,a0,0x2
10003948:	8509                	srai	a0,a0,0x2
1000394a:	03357513          	andi	a0,a0,51
1000394e:	0cc7f793          	andi	a5,a5,204
10003952:	8d5d                	or	a0,a0,a5
10003954:	00451793          	slli	a5,a0,0x4
10003958:	8111                	srli	a0,a0,0x4
1000395a:	8d5d                	or	a0,a0,a5
1000395c:	0ff57513          	zext.b	a0,a0
10003960:	8082                	ret

10003962 <omw_svc_2g4_set_phy_divisor>:
10003962:	87aa                	mv	a5,a0
10003964:	e111                	bnez	a0,10003968 <omw_svc_2g4_set_phy_divisor+0x6>
10003966:	4785                	li	a5,1
10003968:	0ff7f793          	zext.b	a5,a5
1000396c:	20002737          	lui	a4,0x20002
10003970:	f8674683          	lbu	a3,-122(a4) # 20001f86 <rf_2g4_mgr+0x2>
10003974:	4705                	li	a4,1
10003976:	04d77163          	bgeu	a4,a3,100039b8 <omw_svc_2g4_set_phy_divisor+0x56>
1000397a:	00279713          	slli	a4,a5,0x2
1000397e:	973e                	add	a4,a4,a5
10003980:	0746                	slli	a4,a4,0x11
10003982:	6695                	lui	a3,0x5
10003984:	06a1                	addi	a3,a3,8 # 5008 <__RAM_SIZE+0x1008>
10003986:	8f55                	or	a4,a4,a3
10003988:	200006b7          	lui	a3,0x20000
1000398c:	38e6a023          	sw	a4,896(a3) # 20000380 <rf_common_desc_tx_end_delay+0x4>
10003990:	4705                	li	a4,1
10003992:	02a77b63          	bgeu	a4,a0,100039c8 <omw_svc_2g4_set_phy_divisor+0x66>
10003996:	0ff78693          	addi	a3,a5,255
1000399a:	42001737          	lui	a4,0x42001
1000399e:	06d71823          	sh	a3,112(a4) # 42001070 <__StackTop+0x21ffd070>
100039a2:	42000737          	lui	a4,0x42000
100039a6:	4685                	li	a3,1
100039a8:	0cd707a3          	sb	a3,207(a4) # 420000cf <__StackTop+0x21ffc0cf>
100039ac:	6741                	lui	a4,0x10
100039ae:	97ba                	add	a5,a5,a4
100039b0:	42000737          	lui	a4,0x42000
100039b4:	cf7c                	sw	a5,92(a4)
100039b6:	8082                	ret
100039b8:	00279713          	slli	a4,a5,0x2
100039bc:	973e                	add	a4,a4,a5
100039be:	0742                	slli	a4,a4,0x10
100039c0:	6695                	lui	a3,0x5
100039c2:	06a1                	addi	a3,a3,8 # 5008 <__RAM_SIZE+0x1008>
100039c4:	8f55                	or	a4,a4,a3
100039c6:	b7c9                	j	10003988 <omw_svc_2g4_set_phy_divisor+0x26>
100039c8:	42001737          	lui	a4,0x42001
100039cc:	06071823          	sh	zero,112(a4) # 42001070 <__StackTop+0x21ffd070>
100039d0:	42000737          	lui	a4,0x42000
100039d4:	0c0707a3          	sb	zero,207(a4) # 420000cf <__StackTop+0x21ffc0cf>
100039d8:	bfd1                	j	100039ac <omw_svc_2g4_set_phy_divisor+0x4a>

100039da <RF_2G4_PrepareStart>:
100039da:	1151                	addi	sp,sp,-12
100039dc:	c406                	sw	ra,8(sp)
100039de:	c222                	sw	s0,4(sp)
100039e0:	c026                	sw	s1,0(sp)
100039e2:	20002437          	lui	s0,0x20002
100039e6:	f8440413          	addi	s0,s0,-124 # 20001f84 <rf_2g4_mgr>
100039ea:	00244703          	lbu	a4,2(s0)
100039ee:	100057b7          	lui	a5,0x10005
100039f2:	d5078793          	addi	a5,a5,-688 # 10004d50 <freq_ratios>
100039f6:	97ba                	add	a5,a5,a4
100039f8:	0007c503          	lbu	a0,0(a5)
100039fc:	379d                	jal	10003962 <omw_svc_2g4_set_phy_divisor>
100039fe:	4048                	lw	a0,4(s0)
10003a00:	0fffd097          	auipc	ra,0xfffd
10003a04:	46c080e7          	jalr	1132(ra) # 20000e6c <omw_svc_2g4_set_access_word>
10003a08:	01344783          	lbu	a5,19(s0)
10003a0c:	420004b7          	lui	s1,0x42000
10003a10:	ccdc                	sw	a5,28(s1)
10003a12:	485c                	lw	a5,20(s0)
10003a14:	d09c                	sw	a5,32(s1)
10003a16:	4c1c                	lw	a5,24(s0)
10003a18:	d0dc                	sw	a5,36(s1)
10003a1a:	01c44783          	lbu	a5,28(s0)
10003a1e:	04f48a23          	sb	a5,84(s1) # 42000054 <__StackTop+0x21ffc054>
10003a22:	20002537          	lui	a0,0x20002
10003a26:	08050513          	addi	a0,a0,128 # 20002080 <rf_common_desc_modem_tx>
10003a2a:	31d1                	jal	100036ee <RF_2G4_DescInit_Mode>
10003a2c:	20002537          	lui	a0,0x20002
10003a30:	06850513          	addi	a0,a0,104 # 20002068 <rf_common_desc_modem_rx>
10003a34:	396d                	jal	100036ee <RF_2G4_DescInit_Mode>
10003a36:	01044783          	lbu	a5,16(s0)
10003a3a:	00f49a23          	sh	a5,20(s1)
10003a3e:	00045583          	lhu	a1,0(s0)
10003a42:	20000537          	lui	a0,0x20000
10003a46:	51850513          	addi	a0,a0,1304 # 20000518 <rf_common_desc_tx_setfreq>
10003a4a:	0fffe097          	auipc	ra,0xfffe
10003a4e:	984080e7          	jalr	-1660(ra) # 200013ce <RADIO_CommonDescInit_SetFreq>
10003a52:	00045583          	lhu	a1,0(s0)
10003a56:	20000537          	lui	a0,0x20000
10003a5a:	48850513          	addi	a0,a0,1160 # 20000488 <rf_common_desc_rx_setfreq>
10003a5e:	0fffe097          	auipc	ra,0xfffe
10003a62:	970080e7          	jalr	-1680(ra) # 200013ce <RADIO_CommonDescInit_SetFreq>
10003a66:	200007b7          	lui	a5,0x20000
10003a6a:	22c78793          	addi	a5,a5,556 # 2000022c <rf_2g4_common_desc_pll_delay>
10003a6e:	0047d703          	lhu	a4,4(a5)
10003a72:	001e06b7          	lui	a3,0x1e0
10003a76:	8f55                	or	a4,a4,a3
10003a78:	c3d8                	sw	a4,4(a5)
10003a7a:	20000737          	lui	a4,0x20000
10003a7e:	200027b7          	lui	a5,0x20002
10003a82:	01878793          	addi	a5,a5,24 # 20002018 <rf_2g4_tx_pkt_desc>
10003a86:	2af72e23          	sw	a5,700(a4) # 200002bc <rf_call_desc_list_tx_process+0x38>
10003a8a:	20000737          	lui	a4,0x20000
10003a8e:	200027b7          	lui	a5,0x20002
10003a92:	fd078793          	addi	a5,a5,-48 # 20001fd0 <rf_2g4_rx_pkt_desc>
10003a96:	26f72223          	sw	a5,612(a4) # 20000264 <rf_call_desc_list_rx_process+0x30>
10003a9a:	4cbc                	lw	a5,88(s1)
10003a9c:	83a1                	srli	a5,a5,0x8
10003a9e:	8b85                	andi	a5,a5,1
10003aa0:	00444703          	lbu	a4,4(s0)
10003aa4:	8b05                	andi	a4,a4,1
10003aa6:	05500693          	li	a3,85
10003aaa:	02e78f63          	beq	a5,a4,10003ae8 <RF_2G4_PrepareStart+0x10e>
10003aae:	200027b7          	lui	a5,0x20002
10003ab2:	f877c703          	lbu	a4,-121(a5) # 20001f87 <rf_2g4_mgr+0x3>
10003ab6:	cb19                	beqz	a4,10003acc <RF_2G4_PrepareStart+0xf2>
10003ab8:	200027b7          	lui	a5,0x20002
10003abc:	fc078793          	addi	a5,a5,-64 # 20001fc0 <rf_2g4_preamble>
10003ac0:	973e                	add	a4,a4,a5
10003ac2:	00d78023          	sb	a3,0(a5)
10003ac6:	0785                	addi	a5,a5,1
10003ac8:	fee79de3          	bne	a5,a4,10003ac2 <RF_2G4_PrepareStart+0xe8>
10003acc:	200027b7          	lui	a5,0x20002
10003ad0:	f8478793          	addi	a5,a5,-124 # 20001f84 <rf_2g4_mgr>
10003ad4:	4705                	li	a4,1
10003ad6:	02e787a3          	sb	a4,47(a5)
10003ada:	02078823          	sb	zero,48(a5)
10003ade:	40a2                	lw	ra,8(sp)
10003ae0:	4412                	lw	s0,4(sp)
10003ae2:	4482                	lw	s1,0(sp)
10003ae4:	0131                	addi	sp,sp,12
10003ae6:	8082                	ret
10003ae8:	0aa00693          	li	a3,170
10003aec:	b7c9                	j	10003aae <RF_2G4_PrepareStart+0xd4>

10003aee <RF_2G4_UpdateDesc_RxPkt>:
10003aee:	1131                	addi	sp,sp,-20
10003af0:	c806                	sw	ra,16(sp)
10003af2:	c622                	sw	s0,12(sp)
10003af4:	c426                	sw	s1,8(sp)
10003af6:	200024b7          	lui	s1,0x20002
10003afa:	f8448493          	addi	s1,s1,-124 # 20001f84 <rf_2g4_mgr>
10003afe:	00f4c783          	lbu	a5,15(s1)
10003b02:	079a                	slli	a5,a5,0x6
10003b04:	0407f793          	andi	a5,a5,64
10003b08:	c03e                	sw	a5,0(sp)
10003b0a:	0124c403          	lbu	s0,18(s1)
10003b0e:	0412                	slli	s0,s0,0x4
10003b10:	8841                	andi	s0,s0,16
10003b12:	00141713          	slli	a4,s0,0x1
10003b16:	c23a                	sw	a4,4(sp)
10003b18:	44c8                	lw	a0,12(s1)
10003b1a:	8121                	srli	a0,a0,0x8
10003b1c:	0542                	slli	a0,a0,0x10
10003b1e:	8141                	srli	a0,a0,0x10
10003b20:	0fffd097          	auipc	ra,0xfffd
10003b24:	336080e7          	jalr	822(ra) # 20000e56 <omw_svc_2g4_update_rx_to>
10003b28:	200027b7          	lui	a5,0x20002
10003b2c:	6711                	lui	a4,0x4
10003b2e:	fce7ae23          	sw	a4,-36(a5) # 20001fdc <rf_2g4_rx_pkt_desc+0xc>
10003b32:	01c4c683          	lbu	a3,28(s1)
10003b36:	c2e1                	beqz	a3,10003bf6 <RF_2G4_UpdateDesc_RxPkt+0x108>
10003b38:	200027b7          	lui	a5,0x20002
10003b3c:	fa17c703          	lbu	a4,-95(a5) # 20001fa1 <rf_2g4_mgr+0x1d>
10003b40:	cb05                	beqz	a4,10003b70 <RF_2G4_UpdateDesc_RxPkt+0x82>
10003b42:	200027b7          	lui	a5,0x20002
10003b46:	fd078793          	addi	a5,a5,-48 # 20001fd0 <rf_2g4_rx_pkt_desc>
10003b4a:	20002637          	lui	a2,0x20002
10003b4e:	f8460613          	addi	a2,a2,-124 # 20001f84 <rf_2g4_mgr>
10003b52:	01e60593          	addi	a1,a2,30
10003b56:	cb8c                	sw	a1,16(a5)
10003b58:	177d                	addi	a4,a4,-1 # 3fff <__STACK_SIZE+0x3cff>
10003b5a:	0742                	slli	a4,a4,0x10
10003b5c:	01164603          	lbu	a2,17(a2)
10003b60:	8f51                	or	a4,a4,a2
10003b62:	4602                	lw	a2,0(sp)
10003b64:	8f51                	or	a4,a4,a2
10003b66:	4612                	lw	a2,4(sp)
10003b68:	8f51                	or	a4,a4,a2
10003b6a:	cbd8                	sw	a4,20(a5)
10003b6c:	07e1                	addi	a5,a5,24
10003b6e:	a029                	j	10003b78 <RF_2G4_UpdateDesc_RxPkt+0x8a>
10003b70:	200027b7          	lui	a5,0x20002
10003b74:	fe078793          	addi	a5,a5,-32 # 20001fe0 <rf_2g4_rx_pkt_desc+0x10>
10003b78:	20002737          	lui	a4,0x20002
10003b7c:	f8470713          	addi	a4,a4,-124 # 20001f84 <rf_2g4_mgr>
10003b80:	02570613          	addi	a2,a4,37
10003b84:	c390                	sw	a2,0(a5)
10003b86:	01174603          	lbu	a2,17(a4)
10003b8a:	4582                	lw	a1,0(sp)
10003b8c:	8dd1                	or	a1,a1,a2
10003b8e:	4512                	lw	a0,4(sp)
10003b90:	8dc9                	or	a1,a1,a0
10003b92:	16fd                	addi	a3,a3,-1 # 1dffff <__ROM_SIZE+0x19ffff>
10003b94:	06c2                	slli	a3,a3,0x10
10003b96:	8ecd                	or	a3,a3,a1
10003b98:	1006e693          	ori	a3,a3,256
10003b9c:	c3d4                	sw	a3,4(a5)
10003b9e:	01f74703          	lbu	a4,31(a4)
10003ba2:	ef1d                	bnez	a4,10003be0 <RF_2G4_UpdateDesc_RxPkt+0xf2>
10003ba4:	07a1                	addi	a5,a5,8
10003ba6:	20002737          	lui	a4,0x20002
10003baa:	f8072703          	lw	a4,-128(a4) # 20001f80 <rf_2g4_fifo>
10003bae:	c398                	sw	a4,0(a5)
10003bb0:	20002737          	lui	a4,0x20002
10003bb4:	fa472703          	lw	a4,-92(a4) # 20001fa4 <rf_2g4_mgr+0x20>
10003bb8:	8321                	srli	a4,a4,0x8
10003bba:	0742                	slli	a4,a4,0x10
10003bbc:	4692                	lw	a3,4(sp)
10003bbe:	8e55                	or	a2,a2,a3
10003bc0:	8f51                	or	a4,a4,a2
10003bc2:	4682                	lw	a3,0(sp)
10003bc4:	8f55                	or	a4,a4,a3
10003bc6:	8c59                	or	s0,s0,a4
10003bc8:	20046413          	ori	s0,s0,512
10003bcc:	c3c0                	sw	s0,4(a5)
10003bce:	43d8                	lw	a4,4(a5)
10003bd0:	00876713          	ori	a4,a4,8
10003bd4:	c3d8                	sw	a4,4(a5)
10003bd6:	40c2                	lw	ra,16(sp)
10003bd8:	4432                	lw	s0,12(sp)
10003bda:	44a2                	lw	s1,8(sp)
10003bdc:	0151                	addi	sp,sp,20
10003bde:	8082                	ret
10003be0:	200026b7          	lui	a3,0x20002
10003be4:	fa468693          	addi	a3,a3,-92 # 20001fa4 <rf_2g4_mgr+0x20>
10003be8:	c794                	sw	a3,8(a5)
10003bea:	177d                	addi	a4,a4,-1
10003bec:	0742                	slli	a4,a4,0x10
10003bee:	8dd9                	or	a1,a1,a4
10003bf0:	c7cc                	sw	a1,12(a5)
10003bf2:	07c1                	addi	a5,a5,16
10003bf4:	bf4d                	j	10003ba6 <RF_2G4_UpdateDesc_RxPkt+0xb8>
10003bf6:	200027b7          	lui	a5,0x20002
10003bfa:	fd078793          	addi	a5,a5,-48 # 20001fd0 <rf_2g4_rx_pkt_desc>
10003bfe:	20002737          	lui	a4,0x20002
10003c02:	f8072703          	lw	a4,-128(a4) # 20001f80 <rf_2g4_fifo>
10003c06:	cb98                	sw	a4,16(a5)
10003c08:	200026b7          	lui	a3,0x20002
10003c0c:	f8468693          	addi	a3,a3,-124 # 20001f84 <rf_2g4_mgr>
10003c10:	52d8                	lw	a4,36(a3)
10003c12:	8321                	srli	a4,a4,0x8
10003c14:	0742                	slli	a4,a4,0x10
10003c16:	8341                	srli	a4,a4,0x10
10003c18:	070e                	slli	a4,a4,0x3
10003c1a:	177d                	addi	a4,a4,-1
10003c1c:	0742                	slli	a4,a4,0x10
10003c1e:	0116c683          	lbu	a3,17(a3)
10003c22:	8f55                	or	a4,a4,a3
10003c24:	8c59                	or	s0,s0,a4
10003c26:	4702                	lw	a4,0(sp)
10003c28:	8c59                	or	s0,s0,a4
10003c2a:	4712                	lw	a4,4(sp)
10003c2c:	8c59                	or	s0,s0,a4
10003c2e:	cbc0                	sw	s0,20(a5)
10003c30:	07c1                	addi	a5,a5,16
10003c32:	bf71                	j	10003bce <RF_2G4_UpdateDesc_RxPkt+0xe0>

10003c34 <omw_svc_2g4_init>:
10003c34:	1151                	addi	sp,sp,-12
10003c36:	c406                	sw	ra,8(sp)
10003c38:	85aa                	mv	a1,a0
10003c3a:	200027b7          	lui	a5,0x20002
10003c3e:	01078793          	addi	a5,a5,16 # 20002010 <rf_2g4_thld>
10003c42:	4709                	li	a4,2
10003c44:	00e78023          	sb	a4,0(a5)
10003c48:	00e780a3          	sb	a4,1(a5)
10003c4c:	00e78123          	sb	a4,2(a5)
10003c50:	00e781a3          	sb	a4,3(a5)
10003c54:	03b00613          	li	a2,59
10003c58:	20002537          	lui	a0,0x20002
10003c5c:	f8450513          	addi	a0,a0,-124 # 20001f84 <rf_2g4_mgr>
10003c60:	429000ef          	jal	10004888 <memcpy>
10003c64:	3c2d                	jal	1000369e <cal_autolen_pkt_desc_offset>
10003c66:	40a2                	lw	ra,8(sp)
10003c68:	0131                	addi	sp,sp,12
10003c6a:	8082                	ret

10003c6c <omw_rf_init>:
10003c6c:	1151                	addi	sp,sp,-12
10003c6e:	c406                	sw	ra,8(sp)
10003c70:	420006b7          	lui	a3,0x42000
10003c74:	6605                	lui	a2,0x1
10003c76:	70160793          	addi	a5,a2,1793 # 1701 <__STACK_SIZE+0x1401>
10003c7a:	10f69023          	sh	a5,256(a3) # 42000100 <__StackTop+0x21ffc100>
10003c7e:	478d                	li	a5,3
10003c80:	06f68023          	sb	a5,96(a3)
10003c84:	e08007b7          	lui	a5,0xe0800
10003c88:	43d8                	lw	a4,4(a5)
10003c8a:	8355                	srli	a4,a4,0x15
10003c8c:	00f77793          	andi	a5,a4,15
10003c90:	4721                	li	a4,8
10003c92:	8f1d                	sub	a4,a4,a5
10003c94:	e08015b7          	lui	a1,0xe0801
10003c98:	04b5c783          	lbu	a5,75(a1) # e080104b <__StackTop+0xc07fd04b>
10003c9c:	0ff7f513          	zext.b	a0,a5
10003ca0:	0ff00793          	li	a5,255
10003ca4:	00e797b3          	sll	a5,a5,a4
10003ca8:	fff7c793          	not	a5,a5
10003cac:	8fe9                	and	a5,a5,a0
10003cae:	4511                	li	a0,4
10003cb0:	00e51733          	sll	a4,a0,a4
10003cb4:	8fd9                	or	a5,a5,a4
10003cb6:	0ff7f793          	zext.b	a5,a5
10003cba:	04f585a3          	sb	a5,75(a1)
10003cbe:	0495c783          	lbu	a5,73(a1)
10003cc2:	0ff7f793          	zext.b	a5,a5
10003cc6:	0017e793          	ori	a5,a5,1
10003cca:	04f584a3          	sb	a5,73(a1)
10003cce:	02f00713          	li	a4,47
10003cd2:	0ce6a623          	sw	a4,204(a3)
10003cd6:	77fd                	lui	a5,0xfffff
10003cd8:	70078793          	addi	a5,a5,1792 # fffff700 <__StackTop+0xdfffb700>
10003cdc:	00f69423          	sh	a5,8(a3)
10003ce0:	420017b7          	lui	a5,0x42001
10003ce4:	a0160613          	addi	a2,a2,-1535
10003ce8:	db90                	sw	a2,48(a5)
10003cea:	0ca68723          	sb	a0,206(a3)
10003cee:	02c00713          	li	a4,44
10003cf2:	10e79023          	sh	a4,256(a5) # 42001100 <__StackTop+0x21ffd100>
10003cf6:	24ad                	jal	10003f60 <RF_OnChip_Init>
10003cf8:	40a2                	lw	ra,8(sp)
10003cfa:	0131                	addi	sp,sp,12
10003cfc:	8082                	ret

10003cfe <rf_get_ad_pll_counter>:
10003cfe:	1131                	addi	sp,sp,-20
10003d00:	c806                	sw	ra,16(sp)
10003d02:	c622                	sw	s0,12(sp)
10003d04:	c426                	sw	s1,8(sp)
10003d06:	c02a                	sw	a0,0(sp)
10003d08:	c22e                	sw	a1,4(sp)
10003d0a:	4415                	li	s0,5
10003d0c:	4481                	li	s1,0
10003d0e:	400006b7          	lui	a3,0x40000
10003d12:	1846a783          	lw	a5,388(a3) # 40000184 <__StackTop+0x1fffc184>
10003d16:	7741                	lui	a4,0xffff0
10003d18:	8ff9                	and	a5,a5,a4
10003d1a:	4712                	lw	a4,4(sp)
10003d1c:	8fd9                	or	a5,a5,a4
10003d1e:	18f6a223          	sw	a5,388(a3)
10003d22:	4502                	lw	a0,0(sp)
10003d24:	0fffd097          	auipc	ra,0xfffd
10003d28:	7ee080e7          	jalr	2030(ra) # 20001512 <_rf_kvco_read_y>
10003d2c:	94aa                	add	s1,s1,a0
10003d2e:	147d                	addi	s0,s0,-1
10003d30:	fc79                	bnez	s0,10003d0e <rf_get_ad_pll_counter+0x10>
10003d32:	4515                	li	a0,5
10003d34:	02a4d533          	divu	a0,s1,a0
10003d38:	40c2                	lw	ra,16(sp)
10003d3a:	4432                	lw	s0,12(sp)
10003d3c:	44a2                	lw	s1,8(sp)
10003d3e:	0151                	addi	sp,sp,20
10003d40:	8082                	ret

10003d42 <omw_set_gpadc_busy>:
10003d42:	c141                	beqz	a0,10003dc2 <omw_set_gpadc_busy+0x80>
10003d44:	400806b7          	lui	a3,0x40080
10003d48:	1046a703          	lw	a4,260(a3) # 40080104 <__StackTop+0x2007c104>
10003d4c:	200027b7          	lui	a5,0x20002
10003d50:	0ae7a023          	sw	a4,160(a5) # 200020a0 <bk_0x40080104>
10003d54:	42002737          	lui	a4,0x42002
10003d58:	4350                	lw	a2,4(a4)
10003d5a:	200027b7          	lui	a5,0x20002
10003d5e:	0ac7a223          	sw	a2,164(a5) # 200020a4 <bk_0x42002004>
10003d62:	4710                	lw	a2,8(a4)
10003d64:	200027b7          	lui	a5,0x20002
10003d68:	0ac7a423          	sw	a2,168(a5) # 200020a8 <bk_0x42002008>
10003d6c:	471c                	lw	a5,8(a4)
10003d6e:	880005b7          	lui	a1,0x88000
10003d72:	15fd                	addi	a1,a1,-1 # 87ffffff <__StackTop+0x67ffbfff>
10003d74:	8dfd                	and	a1,a1,a5
10003d76:	20002637          	lui	a2,0x20002
10003d7a:	f3460613          	addi	a2,a2,-204 # 20001f34 <g_otp_cfg>
10003d7e:	421c                	lw	a5,0(a2)
10003d80:	8bbd                	andi	a5,a5,15
10003d82:	07ee                	slli	a5,a5,0x1b
10003d84:	8fcd                	or	a5,a5,a1
10003d86:	c71c                	sw	a5,8(a4)
10003d88:	1046a783          	lw	a5,260(a3)
10003d8c:	fffc45b7          	lui	a1,0xfffc4
10003d90:	15fd                	addi	a1,a1,-1 # fffc3fff <__StackTop+0xdffbffff>
10003d92:	8dfd                	and	a1,a1,a5
10003d94:	00265783          	lhu	a5,2(a2)
10003d98:	8bbd                	andi	a5,a5,15
10003d9a:	07ba                	slli	a5,a5,0xe
10003d9c:	8fcd                	or	a5,a5,a1
10003d9e:	10f6a223          	sw	a5,260(a3)
10003da2:	1046a783          	lw	a5,260(a3)
10003da6:	7679                	lui	a2,0xffffe
10003da8:	0ff60613          	addi	a2,a2,255 # ffffe0ff <__StackTop+0xdfffa0ff>
10003dac:	8ff1                	and	a5,a5,a2
10003dae:	6007e793          	ori	a5,a5,1536
10003db2:	10f6a223          	sw	a5,260(a3)
10003db6:	435c                	lw	a5,4(a4)
10003db8:	3017e793          	ori	a5,a5,769
10003dbc:	c35c                	sw	a5,4(a4)
10003dbe:	4505                	li	a0,1
10003dc0:	8082                	ret
10003dc2:	200027b7          	lui	a5,0x20002
10003dc6:	0a87a703          	lw	a4,168(a5) # 200020a8 <bk_0x42002008>
10003dca:	420027b7          	lui	a5,0x42002
10003dce:	c798                	sw	a4,8(a5)
10003dd0:	20002737          	lui	a4,0x20002
10003dd4:	0a472703          	lw	a4,164(a4) # 200020a4 <bk_0x42002004>
10003dd8:	c3d8                	sw	a4,4(a5)
10003dda:	200027b7          	lui	a5,0x20002
10003dde:	0a07a703          	lw	a4,160(a5) # 200020a0 <bk_0x40080104>
10003de2:	400807b7          	lui	a5,0x40080
10003de6:	10e7a223          	sw	a4,260(a5) # 40080104 <__StackTop+0x2007c104>
10003dea:	bfd1                	j	10003dbe <omw_set_gpadc_busy+0x7c>

10003dec <omw_rf_set_tx_pwr_lvl>:
10003dec:	200027b7          	lui	a5,0x20002
10003df0:	0cd78783          	lb	a5,205(a5) # 200020cd <g_rf_cfg+0x9>
10003df4:	953e                	add	a0,a0,a5
10003df6:	57a5                	li	a5,-23
10003df8:	00f55363          	bge	a0,a5,10003dfe <omw_rf_set_tx_pwr_lvl+0x12>
10003dfc:	5525                	li	a0,-23
10003dfe:	47b5                	li	a5,13
10003e00:	00a7d363          	bge	a5,a0,10003e06 <omw_rf_set_tx_pwr_lvl+0x1a>
10003e04:	4535                	li	a0,13
10003e06:	01750793          	addi	a5,a0,23
10003e0a:	0ff7f793          	zext.b	a5,a5
10003e0e:	20002737          	lui	a4,0x20002
10003e12:	0c674683          	lbu	a3,198(a4) # 200020c6 <g_rf_cfg+0x2>
10003e16:	01968593          	addi	a1,a3,25
10003e1a:	0ff5f593          	zext.b	a1,a1
10003e1e:	02100713          	li	a4,33
10003e22:	4601                	li	a2,0
10003e24:	00f77d63          	bgeu	a4,a5,10003e3e <omw_rf_set_tx_pwr_lvl+0x52>
10003e28:	fde78713          	addi	a4,a5,-34
10003e2c:	00171613          	slli	a2,a4,0x1
10003e30:	20000737          	lui	a4,0x20000
10003e34:	5fc70713          	addi	a4,a4,1532 # 200005fc <rf_pwr_lvl_map_1>
10003e38:	9732                	add	a4,a4,a2
10003e3a:	00075603          	lhu	a2,0(a4)
10003e3e:	00561713          	slli	a4,a2,0x5
10003e42:	80077713          	andi	a4,a4,-2048
10003e46:	03f67613          	andi	a2,a2,63
10003e4a:	8e59                	or	a2,a2,a4
10003e4c:	00168713          	addi	a4,a3,1
10003e50:	072e                	slli	a4,a4,0xb
10003e52:	06be                	slli	a3,a3,0xf
10003e54:	8ecd                	or	a3,a3,a1
10003e56:	8ed9                	or	a3,a3,a4
10003e58:	00c68733          	add	a4,a3,a2
10003e5c:	00179693          	slli	a3,a5,0x1
10003e60:	200007b7          	lui	a5,0x20000
10003e64:	5b078793          	addi	a5,a5,1456 # 200005b0 <rf_pwr_lvl_map_0>
10003e68:	97b6                	add	a5,a5,a3
10003e6a:	0007d783          	lhu	a5,0(a5)
10003e6e:	420026b7          	lui	a3,0x42002
10003e72:	08c6a583          	lw	a1,140(a3) # 4200208c <__StackTop+0x21ffe08c>
10003e76:	03f7f613          	andi	a2,a5,63
10003e7a:	fffc0537          	lui	a0,0xfffc0
10003e7e:	7c050513          	addi	a0,a0,1984 # fffc07c0 <__StackTop+0xdffbc7c0>
10003e82:	8de9                	and	a1,a1,a0
10003e84:	8e4d                	or	a2,a2,a1
10003e86:	0796                	slli	a5,a5,0x5
10003e88:	8007f793          	andi	a5,a5,-2048
10003e8c:	8fd1                	or	a5,a5,a2
10003e8e:	08f6a623          	sw	a5,140(a3)
10003e92:	469c                	lw	a5,8(a3)
10003e94:	fff80637          	lui	a2,0xfff80
10003e98:	7c060613          	addi	a2,a2,1984 # fff807c0 <__StackTop+0xdff7c7c0>
10003e9c:	8ff1                	and	a5,a5,a2
10003e9e:	8fd9                	or	a5,a5,a4
10003ea0:	c69c                	sw	a5,8(a3)
10003ea2:	200007b7          	lui	a5,0x20000
10003ea6:	51878793          	addi	a5,a5,1304 # 20000518 <rf_common_desc_tx_setfreq>
10003eaa:	00b75693          	srli	a3,a4,0xb
10003eae:	8abd                	andi	a3,a3,15
10003eb0:	06ce                	slli	a3,a3,0x13
10003eb2:	5bcc                	lw	a1,52(a5)
10003eb4:	ff010637          	lui	a2,0xff010
10003eb8:	167d                	addi	a2,a2,-1 # ff00ffff <__StackTop+0xdf00bfff>
10003eba:	8df1                	and	a1,a1,a2
10003ebc:	8ecd                	or	a3,a3,a1
10003ebe:	dbd4                	sw	a3,52(a5)
10003ec0:	00f75693          	srli	a3,a4,0xf
10003ec4:	8a85                	andi	a3,a3,1
10003ec6:	06de                	slli	a3,a3,0x17
10003ec8:	5fcc                	lw	a1,60(a5)
10003eca:	8df1                	and	a1,a1,a2
10003ecc:	8ecd                	or	a3,a3,a1
10003ece:	dfd4                	sw	a3,60(a5)
10003ed0:	000706b7          	lui	a3,0x70
10003ed4:	8f75                	and	a4,a4,a3
10003ed6:	43f4                	lw	a3,68(a5)
10003ed8:	8e75                	and	a2,a2,a3
10003eda:	8f51                	or	a4,a4,a2
10003edc:	c3f8                	sw	a4,68(a5)
10003ede:	4501                	li	a0,0
10003ee0:	8082                	ret

10003ee2 <PMU_OnChip_Init>:
10003ee2:	1151                	addi	sp,sp,-12
10003ee4:	c406                	sw	ra,8(sp)
10003ee6:	21a5                	jal	1000434e <omw_rf_cal>
10003ee8:	400807b7          	lui	a5,0x40080
10003eec:	1107a703          	lw	a4,272(a5) # 40080110 <__StackTop+0x2007c110>
10003ef0:	00776713          	ori	a4,a4,7
10003ef4:	10e7a823          	sw	a4,272(a5)
10003ef8:	6725                	lui	a4,0x9
10003efa:	64270713          	addi	a4,a4,1602 # 9642 <__RAM_SIZE+0x5642>
10003efe:	d3b8                	sw	a4,96(a5)
10003f00:	6719                	lui	a4,0x6
10003f02:	bab70713          	addi	a4,a4,-1109 # 5bab <__RAM_SIZE+0x1bab>
10003f06:	10e7a623          	sw	a4,268(a5)
10003f0a:	21290737          	lui	a4,0x21290
10003f0e:	177d                	addi	a4,a4,-1 # 2128ffff <__StackTop+0x128bfff>
10003f10:	c798                	sw	a4,8(a5)
10003f12:	1107a703          	lw	a4,272(a5)
10003f16:	ff0386b7          	lui	a3,0xff038
10003f1a:	7ff68693          	addi	a3,a3,2047 # ff0387ff <__StackTop+0xdf0347ff>
10003f1e:	8f75                	and	a4,a4,a3
10003f20:	00d046b7          	lui	a3,0xd04
10003f24:	8f55                	or	a4,a4,a3
10003f26:	10e7a823          	sw	a4,272(a5)
10003f2a:	40a2                	lw	ra,8(sp)
10003f2c:	0131                	addi	sp,sp,12
10003f2e:	8082                	ret

10003f30 <Radio_OnChip_Set_Freq_Sw>:
10003f30:	0505                	addi	a0,a0,1
10003f32:	4719                	li	a4,6
10003f34:	02e547b3          	div	a5,a0,a4
10003f38:	0c878793          	addi	a5,a5,200
10003f3c:	07d2                	slli	a5,a5,0x14
10003f3e:	02e56533          	rem	a0,a0,a4
10003f42:	0002b737          	lui	a4,0x2b
10003f46:	aaa70713          	addi	a4,a4,-1366 # 2aaaa <__RAM_SIZE+0x26aaa>
10003f4a:	02e50533          	mul	a0,a0,a4
10003f4e:	8fc9                	or	a5,a5,a0
10003f50:	8385                	srli	a5,a5,0x1
10003f52:	80000737          	lui	a4,0x80000
10003f56:	8fd9                	or	a5,a5,a4
10003f58:	42001737          	lui	a4,0x42001
10003f5c:	d35c                	sw	a5,36(a4)
10003f5e:	8082                	ret

10003f60 <RF_OnChip_Init>:
10003f60:	fcc10113          	addi	sp,sp,-52
10003f64:	d806                	sw	ra,48(sp)
10003f66:	d622                	sw	s0,44(sp)
10003f68:	d426                	sw	s1,40(sp)
10003f6a:	0fffe097          	auipc	ra,0xfffe
10003f6e:	904080e7          	jalr	-1788(ra) # 2000186e <RF_OnChip_Base_Init>
10003f72:	200025b7          	lui	a1,0x20002
10003f76:	0c458593          	addi	a1,a1,196 # 200020c4 <g_rf_cfg>
10003f7a:	0025c703          	lbu	a4,2(a1)
10003f7e:	20000537          	lui	a0,0x20000
10003f82:	47850513          	addi	a0,a0,1144 # 20000478 <rf_common_desc_rftx_on>
10003f86:	4154                	lw	a3,4(a0)
10003f88:	ff0107b7          	lui	a5,0xff010
10003f8c:	17fd                	addi	a5,a5,-1 # ff00ffff <__StackTop+0xdf00bfff>
10003f8e:	8efd                	and	a3,a3,a5
10003f90:	01970613          	addi	a2,a4,25 # 42001019 <__StackTop+0x21ffd019>
10003f94:	0ff67613          	zext.b	a2,a2
10003f98:	0642                	slli	a2,a2,0x10
10003f9a:	8ed1                	or	a3,a3,a2
10003f9c:	c154                	sw	a3,4(a0)
10003f9e:	20000637          	lui	a2,0x20000
10003fa2:	46860613          	addi	a2,a2,1128 # 20000468 <rf_common_desc_rftx_off>
10003fa6:	4254                	lw	a3,4(a2)
10003fa8:	8efd                	and	a3,a3,a5
10003faa:	0055c503          	lbu	a0,5(a1)
10003fae:	0542                	slli	a0,a0,0x10
10003fb0:	8ec9                	or	a3,a3,a0
10003fb2:	c254                	sw	a3,4(a2)
10003fb4:	20000537          	lui	a0,0x20000
10003fb8:	51850613          	addi	a2,a0,1304 # 20000518 <rf_common_desc_tx_setfreq>
10003fbc:	4674                	lw	a3,76(a2)
10003fbe:	8efd                	and	a3,a3,a5
10003fc0:	0065c303          	lbu	t1,6(a1)
10003fc4:	0342                	slli	t1,t1,0x10
10003fc6:	0066e6b3          	or	a3,a3,t1
10003fca:	c674                	sw	a3,76(a2)
10003fcc:	00170393          	addi	t2,a4,1
10003fd0:	0ff3f693          	zext.b	a3,t2
10003fd4:	03462303          	lw	t1,52(a2)
10003fd8:	00f37333          	and	t1,t1,a5
10003fdc:	00168293          	addi	t0,a3,1 # d04001 <__ROM_SIZE+0xcc4001>
10003fe0:	02ce                	slli	t0,t0,0x13
10003fe2:	00536333          	or	t1,t1,t0
10003fe6:	02662a23          	sw	t1,52(a2)
10003fea:	03c62283          	lw	t0,60(a2)
10003fee:	00f2f2b3          	and	t0,t0,a5
10003ff2:	01769413          	slli	s0,a3,0x17
10003ff6:	00ff0337          	lui	t1,0xff0
10003ffa:	00647433          	and	s0,s0,t1
10003ffe:	0082e2b3          	or	t0,t0,s0
10004002:	02562e23          	sw	t0,60(a2)
10004006:	04462283          	lw	t0,68(a2)
1000400a:	00f2f2b3          	and	t0,t0,a5
1000400e:	8285                	srli	a3,a3,0x1
10004010:	06c2                	slli	a3,a3,0x10
10004012:	00d2e6b3          	or	a3,t0,a3
10004016:	c274                	sw	a3,68(a2)
10004018:	200006b7          	lui	a3,0x20000
1000401c:	48868693          	addi	a3,a3,1160 # 20000488 <rf_common_desc_rx_setfreq>
10004020:	0346a283          	lw	t0,52(a3)
10004024:	00f2f2b3          	and	t0,t0,a5
10004028:	03ce                	slli	t2,t2,0x13
1000402a:	0072e2b3          	or	t0,t0,t2
1000402e:	0256aa23          	sw	t0,52(a3)
10004032:	03c6a283          	lw	t0,60(a3)
10004036:	00f2f2b3          	and	t0,t0,a5
1000403a:	01771393          	slli	t2,a4,0x17
1000403e:	0063f3b3          	and	t2,t2,t1
10004042:	0072e2b3          	or	t0,t0,t2
10004046:	0256ae23          	sw	t0,60(a3)
1000404a:	0446a283          	lw	t0,68(a3)
1000404e:	00f2f2b3          	and	t0,t0,a5
10004052:	00175393          	srli	t2,a4,0x1
10004056:	03c2                	slli	t2,t2,0x10
10004058:	0072e2b3          	or	t0,t0,t2
1000405c:	0456a223          	sw	t0,68(a3)
10004060:	1779                	addi	a4,a4,-2
10004062:	0ff77713          	zext.b	a4,a4
10004066:	200006b7          	lui	a3,0x20000
1000406a:	44868693          	addi	a3,a3,1096 # 20000448 <rf_common_desc_rfrx_on>
1000406e:	00c6a283          	lw	t0,12(a3)
10004072:	00f2f2b3          	and	t0,t0,a5
10004076:	01771393          	slli	t2,a4,0x17
1000407a:	0063f3b3          	and	t2,t2,t1
1000407e:	0072e2b3          	or	t0,t0,t2
10004082:	0056a623          	sw	t0,12(a3)
10004086:	0146a283          	lw	t0,20(a3)
1000408a:	00f2f2b3          	and	t0,t0,a5
1000408e:	8305                	srli	a4,a4,0x1
10004090:	0742                	slli	a4,a4,0x10
10004092:	00e2e733          	or	a4,t0,a4
10004096:	cad8                	sw	a4,20(a3)
10004098:	0035c703          	lbu	a4,3(a1)
1000409c:	200006b7          	lui	a3,0x20000
100040a0:	42868693          	addi	a3,a3,1064 # 20000428 <rf_common_desc_rfrx_off>
100040a4:	42cc                	lw	a1,4(a3)
100040a6:	8dfd                	and	a1,a1,a5
100040a8:	01771293          	slli	t0,a4,0x17
100040ac:	0062f333          	and	t1,t0,t1
100040b0:	0065e333          	or	t1,a1,t1
100040b4:	0066a223          	sw	t1,4(a3)
100040b8:	46cc                	lw	a1,12(a3)
100040ba:	8fed                	and	a5,a5,a1
100040bc:	8305                	srli	a4,a4,0x1
100040be:	0742                	slli	a4,a4,0x10
100040c0:	8f5d                	or	a4,a4,a5
100040c2:	c6d8                	sw	a4,12(a3)
100040c4:	42001737          	lui	a4,0x42001
100040c8:	4b3c                	lw	a5,80(a4)
100040ca:	0207e793          	ori	a5,a5,32
100040ce:	cb3c                	sw	a5,80(a4)
100040d0:	6785                	lui	a5,0x1
100040d2:	40778793          	addi	a5,a5,1031 # 1407 <__STACK_SIZE+0x1107>
100040d6:	02f11223          	sh	a5,36(sp)
100040da:	02100793          	li	a5,33
100040de:	02f10323          	sb	a5,38(sp)
100040e2:	420027b7          	lui	a5,0x42002
100040e6:	60600713          	li	a4,1542
100040ea:	cbd8                	sw	a4,20(a5)
100040ec:	400006b7          	lui	a3,0x40000
100040f0:	1846a783          	lw	a5,388(a3) # 40000184 <__StackTop+0x1fffc184>
100040f4:	7701                	lui	a4,0xfffe0
100040f6:	8ff9                	and	a5,a5,a4
100040f8:	6741                	lui	a4,0x10
100040fa:	20070713          	addi	a4,a4,512 # 10200 <__RAM_SIZE+0xc200>
100040fe:	8fd9                	or	a5,a5,a4
10004100:	18f6a223          	sw	a5,388(a3)
10004104:	8660b7b7          	lui	a5,0x8660b
10004108:	53878793          	addi	a5,a5,1336 # 8660b538 <__StackTop+0x66607538>
1000410c:	c21c                	sw	a5,0(a2)
1000410e:	51850513          	addi	a0,a0,1304
10004112:	0fffd097          	auipc	ra,0xfffd
10004116:	49c080e7          	jalr	1180(ra) # 200015ae <start_await_dma>
1000411a:	200027b7          	lui	a5,0x20002
1000411e:	0b078793          	addi	a5,a5,176 # 200020b0 <g_hp>
10004122:	cc3e                	sw	a5,24(sp)
10004124:	105c                	addi	a5,sp,36
10004126:	ce3e                	sw	a5,28(sp)
10004128:	6785                	lui	a5,0x1
1000412a:	80078793          	addi	a5,a5,-2048 # 800 <__STACK_SIZE+0x500>
1000412e:	d03e                	sw	a5,32(sp)
10004130:	a29d                	j	10004296 <RF_OnChip_Init+0x336>
10004132:	4789                	li	a5,2
10004134:	4702                	lw	a4,0(sp)
10004136:	12e7c463          	blt	a5,a4,1000425e <RF_OnChip_Init+0x2fe>
1000413a:	47f2                	lw	a5,28(sp)
1000413c:	0007c503          	lbu	a0,0(a5)
10004140:	3bc5                	jal	10003f30 <Radio_OnChip_Set_Freq_Sw>
10004142:	42002437          	lui	s0,0x42002
10004146:	00042c23          	sw	zero,24(s0) # 42002018 <__StackTop+0x21ffe018>
1000414a:	4785                	li	a5,1
1000414c:	cc1c                	sw	a5,24(s0)
1000414e:	470d                	li	a4,3
10004150:	cc18                	sw	a4,24(s0)
10004152:	cc1c                	sw	a5,24(s0)
10004154:	0c800513          	li	a0,200
10004158:	0fffd097          	auipc	ra,0xfffd
1000415c:	cca080e7          	jalr	-822(ra) # 20000e22 <delay_us>
10004160:	4c5c                	lw	a5,28(s0)
10004162:	0002c737          	lui	a4,0x2c
10004166:	8fd9                	or	a5,a5,a4
10004168:	cc5c                	sw	a5,28(s0)
1000416a:	67a5                	lui	a5,0x9
1000416c:	80278793          	addi	a5,a5,-2046 # 8802 <__RAM_SIZE+0x4802>
10004170:	0cf42a23          	sw	a5,212(s0)
10004174:	4c5c                	lw	a5,28(s0)
10004176:	83b9                	srli	a5,a5,0xe
10004178:	8b8d                	andi	a5,a5,3
1000417a:	5702                	lw	a4,32(sp)
1000417c:	00f714b3          	sll	s1,a4,a5
10004180:	01049713          	slli	a4,s1,0x10
10004184:	8341                	srli	a4,a4,0x10
10004186:	19c00593          	li	a1,412
1000418a:	c23a                	sw	a4,4(sp)
1000418c:	853a                	mv	a0,a4
1000418e:	3e85                	jal	10003cfe <rf_get_ad_pll_counter>
10004190:	c42a                	sw	a0,8(sp)
10004192:	26400593          	li	a1,612
10004196:	4512                	lw	a0,4(sp)
10004198:	369d                	jal	10003cfe <rf_get_ad_pll_counter>
1000419a:	4c5c                	lw	a5,28(s0)
1000419c:	7701                	lui	a4,0xfffe0
1000419e:	177d                	addi	a4,a4,-1 # fffdffff <__StackTop+0xdffdbfff>
100041a0:	8ff9                	and	a5,a5,a4
100041a2:	cc5c                	sw	a5,28(s0)
100041a4:	67a5                	lui	a5,0x9
100041a6:	81978793          	addi	a5,a5,-2023 # 8819 <__RAM_SIZE+0x4819>
100041aa:	0cf42a23          	sw	a5,212(s0)
100041ae:	47a2                	lw	a5,8(sp)
100041b0:	8d1d                	sub	a0,a0,a5
100041b2:	00151793          	slli	a5,a0,0x1
100041b6:	953e                	add	a0,a0,a5
100041b8:	050a                	slli	a0,a0,0x2
100041ba:	00549713          	slli	a4,s1,0x5
100041be:	8f05                	sub	a4,a4,s1
100041c0:	070a                	slli	a4,a4,0x2
100041c2:	9726                	add	a4,a4,s1
100041c4:	02a75733          	divu	a4,a4,a0
100041c8:	4329                	li	t1,10
100041ca:	026777b3          	remu	a5,a4,t1
100041ce:	0057b793          	sltiu	a5,a5,5
100041d2:	0017c793          	xori	a5,a5,1
100041d6:	02675733          	divu	a4,a4,t1
100041da:	973e                	add	a4,a4,a5
100041dc:	0ff77713          	zext.b	a4,a4
100041e0:	4462                	lw	s0,24(sp)
100041e2:	85a2                	mv	a1,s0
100041e4:	00e40123          	sb	a4,2(s0)
100041e8:	0fa00793          	li	a5,250
100041ec:	02f487b3          	mul	a5,s1,a5
100041f0:	02a7d7b3          	divu	a5,a5,a0
100041f4:	0267f6b3          	remu	a3,a5,t1
100041f8:	0056b693          	sltiu	a3,a3,5
100041fc:	0016c693          	xori	a3,a3,1
10004200:	0267d7b3          	divu	a5,a5,t1
10004204:	97b6                	add	a5,a5,a3
10004206:	0ff7f693          	zext.b	a3,a5
1000420a:	00d40023          	sb	a3,0(s0)
1000420e:	1f400793          	li	a5,500
10004212:	02f487b3          	mul	a5,s1,a5
10004216:	02a7d7b3          	divu	a5,a5,a0
1000421a:	0267f633          	remu	a2,a5,t1
1000421e:	00563613          	sltiu	a2,a2,5
10004222:	00164613          	xori	a2,a2,1
10004226:	0267d7b3          	divu	a5,a5,t1
1000422a:	97b2                	add	a5,a5,a2
1000422c:	0ff7f793          	zext.b	a5,a5
10004230:	00f400a3          	sb	a5,1(s0)
10004234:	fc068613          	addi	a2,a3,-64
10004238:	0ff67613          	zext.b	a2,a2
1000423c:	03f00513          	li	a0,63
10004240:	eec569e3          	bltu	a0,a2,10004132 <RF_OnChip_Init+0x1d2>
10004244:	4632                	lw	a2,12(sp)
10004246:	96b2                	add	a3,a3,a2
10004248:	c636                	sw	a3,12(sp)
1000424a:	46c2                	lw	a3,16(sp)
1000424c:	97b6                	add	a5,a5,a3
1000424e:	c83e                	sw	a5,16(sp)
10004250:	47d2                	lw	a5,20(sp)
10004252:	97ba                	add	a5,a5,a4
10004254:	ca3e                	sw	a5,20(sp)
10004256:	4782                	lw	a5,0(sp)
10004258:	0785                	addi	a5,a5,1
1000425a:	c03e                	sw	a5,0(sp)
1000425c:	bdd9                	j	10004132 <RF_OnChip_Init+0x1d2>
1000425e:	478d                	li	a5,3
10004260:	4732                	lw	a4,12(sp)
10004262:	02f75733          	divu	a4,a4,a5
10004266:	00e58023          	sb	a4,0(a1)
1000426a:	4742                	lw	a4,16(sp)
1000426c:	02f75733          	divu	a4,a4,a5
10004270:	00e580a3          	sb	a4,1(a1)
10004274:	4752                	lw	a4,20(sp)
10004276:	02f757b3          	divu	a5,a4,a5
1000427a:	00f58123          	sb	a5,2(a1)
1000427e:	47e2                	lw	a5,24(sp)
10004280:	078d                	addi	a5,a5,3
10004282:	cc3e                	sw	a5,24(sp)
10004284:	4772                	lw	a4,28(sp)
10004286:	0705                	addi	a4,a4,1
10004288:	ce3a                	sw	a4,28(sp)
1000428a:	20002737          	lui	a4,0x20002
1000428e:	0b970713          	addi	a4,a4,185 # 200020b9 <g_hp+0x9>
10004292:	00e78763          	beq	a5,a4,100042a0 <RF_OnChip_Init+0x340>
10004296:	c002                	sw	zero,0(sp)
10004298:	ca02                	sw	zero,20(sp)
1000429a:	c802                	sw	zero,16(sp)
1000429c:	c602                	sw	zero,12(sp)
1000429e:	bd71                	j	1000413a <RF_OnChip_Init+0x1da>
100042a0:	20000537          	lui	a0,0x20000
100042a4:	46850513          	addi	a0,a0,1128 # 20000468 <rf_common_desc_rftx_off>
100042a8:	0fffd097          	auipc	ra,0xfffd
100042ac:	306080e7          	jalr	774(ra) # 200015ae <start_await_dma>
100042b0:	40000737          	lui	a4,0x40000
100042b4:	18472783          	lw	a5,388(a4) # 40000184 <__StackTop+0x1fffc184>
100042b8:	7681                	lui	a3,0xfffe0
100042ba:	8ff5                	and	a5,a5,a3
100042bc:	2007e793          	ori	a5,a5,512
100042c0:	18f72223          	sw	a5,388(a4)
100042c4:	420027b7          	lui	a5,0x42002
100042c8:	471d                	li	a4,7
100042ca:	cbd8                	sw	a4,20(a5)
100042cc:	0fffd097          	auipc	ra,0xfffd
100042d0:	296080e7          	jalr	662(ra) # 20001562 <trigger_gpadc_temp_sampling>
100042d4:	4529                	li	a0,10
100042d6:	0fffd097          	auipc	ra,0xfffd
100042da:	b4c080e7          	jalr	-1204(ra) # 20000e22 <delay_us>
100042de:	400407b7          	lui	a5,0x40040
100042e2:	57f8                	lw	a4,108(a5)
100042e4:	200027b7          	lui	a5,0x20002
100042e8:	0ce78623          	sb	a4,204(a5) # 200020cc <g_rf_cfg+0x8>
100042ec:	2829                	jal	10004306 <disable_gpadc>
100042ee:	0fffd097          	auipc	ra,0xfffd
100042f2:	63a080e7          	jalr	1594(ra) # 20001928 <RF_OnChip_Cali_Cfg>
100042f6:	4501                	li	a0,0
100042f8:	3cd5                	jal	10003dec <omw_rf_set_tx_pwr_lvl>
100042fa:	50c2                	lw	ra,48(sp)
100042fc:	5432                	lw	s0,44(sp)
100042fe:	54a2                	lw	s1,40(sp)
10004300:	03410113          	addi	sp,sp,52
10004304:	8082                	ret

10004306 <disable_gpadc>:
10004306:	420027b7          	lui	a5,0x42002
1000430a:	0e87a703          	lw	a4,232(a5) # 420020e8 <__StackTop+0x21ffe0e8>
1000430e:	9b79                	andi	a4,a4,-2
10004310:	0ee7a423          	sw	a4,232(a5)
10004314:	40040737          	lui	a4,0x40040
10004318:	00072023          	sw	zero,0(a4) # 40040000 <__StackTop+0x2003c000>
1000431c:	43d8                	lw	a4,4(a5)
1000431e:	9b79                	andi	a4,a4,-2
10004320:	c3d8                	sw	a4,4(a5)
10004322:	8082                	ret

10004324 <get_vtrim>:
10004324:	c609                	beqz	a2,1000432e <get_vtrim+0xa>
10004326:	479d                	li	a5,7
10004328:	00a7d363          	bge	a5,a0,1000432e <get_vtrim+0xa>
1000432c:	1541                	addi	a0,a0,-16
1000432e:	952e                	add	a0,a0,a1
10004330:	00c54663          	blt	a0,a2,1000433c <get_vtrim+0x18>
10004334:	063d                	addi	a2,a2,15
10004336:	00c55363          	bge	a0,a2,1000433c <get_vtrim+0x18>
1000433a:	862a                	mv	a2,a0
1000433c:	0641                	addi	a2,a2,16
1000433e:	41f65513          	srai	a0,a2,0x1f
10004342:	8171                	srli	a0,a0,0x1c
10004344:	962a                	add	a2,a2,a0
10004346:	8a3d                	andi	a2,a2,15
10004348:	40a60533          	sub	a0,a2,a0
1000434c:	8082                	ret

1000434e <omw_rf_cal>:
1000434e:	1131                	addi	sp,sp,-20
10004350:	c806                	sw	ra,16(sp)
10004352:	c622                	sw	s0,12(sp)
10004354:	c426                	sw	s1,8(sp)
10004356:	200027b7          	lui	a5,0x20002
1000435a:	f637c703          	lbu	a4,-157(a5) # 20001f63 <g_otp_cfg+0x2f>
1000435e:	8b3d                	andi	a4,a4,15
10004360:	479d                	li	a5,7
10004362:	0ee7fb63          	bgeu	a5,a4,10004458 <omw_rf_cal+0x10a>
10004366:	ff070793          	addi	a5,a4,-16
1000436a:	0ff7f693          	zext.b	a3,a5
1000436e:	200025b7          	lui	a1,0x20002
10004372:	0c458593          	addi	a1,a1,196 # 200020c4 <g_rf_cfg>
10004376:	00f585a3          	sb	a5,11(a1)
1000437a:	1755                	addi	a4,a4,-11
1000437c:	0ff77613          	zext.b	a2,a4
10004380:	00c581a3          	sb	a2,3(a1)
10004384:	0f000713          	li	a4,240
10004388:	0ec77463          	bgeu	a4,a2,10004470 <omw_rf_cal+0x122>
1000438c:	4701                	li	a4,0
1000438e:	20002637          	lui	a2,0x20002
10004392:	0ce60323          	sb	a4,198(a2) # 200020c6 <g_rf_cfg+0x2>
10004396:	00378713          	addi	a4,a5,3
1000439a:	0706                	slli	a4,a4,0x1
1000439c:	0ff77713          	zext.b	a4,a4
100043a0:	0f000613          	li	a2,240
100043a4:	4581                	li	a1,0
100043a6:	00e66963          	bltu	a2,a4,100043b8 <omw_rf_cal+0x6a>
100043aa:	85ba                	mv	a1,a4
100043ac:	467d                	li	a2,31
100043ae:	00e67363          	bgeu	a2,a4,100043b4 <omw_rf_cal+0x66>
100043b2:	45fd                	li	a1,31
100043b4:	0ff5f593          	zext.b	a1,a1
100043b8:	20002637          	lui	a2,0x20002
100043bc:	0c460613          	addi	a2,a2,196 # 200020c4 <g_rf_cfg>
100043c0:	00b60223          	sb	a1,4(a2)
100043c4:	00169713          	slli	a4,a3,0x1
100043c8:	0ff77713          	zext.b	a4,a4
100043cc:	00770693          	addi	a3,a4,7
100043d0:	00d602a3          	sb	a3,5(a2)
100043d4:	07b1                	addi	a5,a5,12
100043d6:	0786                	slli	a5,a5,0x1
100043d8:	00f60323          	sb	a5,6(a2)
100043dc:	0715                	addi	a4,a4,5
100043de:	00e603a3          	sb	a4,7(a2)
100043e2:	200027b7          	lui	a5,0x20002
100043e6:	f607a783          	lw	a5,-160(a5) # 20001f60 <g_otp_cfg+0x2c>
100043ea:	83d1                	srli	a5,a5,0x14
100043ec:	8bbd                	andi	a5,a5,15
100043ee:	471d                	li	a4,7
100043f0:	08f77863          	bgeu	a4,a5,10004480 <omw_rf_cal+0x132>
100043f4:	17c1                	addi	a5,a5,-16
100043f6:	01879493          	slli	s1,a5,0x18
100043fa:	84e1                	srai	s1,s1,0x18
100043fc:	20002437          	lui	s0,0x20002
10004400:	0c440413          	addi	s0,s0,196 # 200020c4 <g_rf_cfg>
10004404:	00940523          	sb	s1,10(s0)
10004408:	200027b7          	lui	a5,0x20002
1000440c:	f3478793          	addi	a5,a5,-204 # 20001f34 <g_otp_cfg>
10004410:	c03e                	sw	a5,0(sp)
10004412:	4398                	lw	a4,0(a5)
10004414:	4601                	li	a2,0
10004416:	85a6                	mv	a1,s1
10004418:	c23a                	sw	a4,4(sp)
1000441a:	00f77513          	andi	a0,a4,15
1000441e:	3719                	jal	10004324 <get_vtrim>
10004420:	00a40023          	sb	a0,0(s0)
10004424:	4712                	lw	a4,4(sp)
10004426:	01075513          	srli	a0,a4,0x10
1000442a:	5661                	li	a2,-8
1000442c:	85a6                	mv	a1,s1
1000442e:	893d                	andi	a0,a0,15
10004430:	3dd5                	jal	10004324 <get_vtrim>
10004432:	00a400a3          	sb	a0,1(s0)
10004436:	478d                	li	a5,3
10004438:	00f404a3          	sb	a5,9(s0)
1000443c:	4782                	lw	a5,0(sp)
1000443e:	5bd0                	lw	a2,52(a5)
10004440:	0652                	slli	a2,a2,0x14
10004442:	8251                	srli	a2,a2,0x14
10004444:	100057b7          	lui	a5,0x10005
10004448:	d5c78793          	addi	a5,a5,-676 # 10004d5c <rssi_thresholds>
1000444c:	00c78593          	addi	a1,a5,12
10004450:	4501                	li	a0,0
10004452:	470d                	li	a4,3
10004454:	4305                	li	t1,1
10004456:	a825                	j	1000448e <omw_rf_cal+0x140>
10004458:	200025b7          	lui	a1,0x20002
1000445c:	0c458593          	addi	a1,a1,196 # 200020c4 <g_rf_cfg>
10004460:	00e585a3          	sb	a4,11(a1)
10004464:	87ba                	mv	a5,a4
10004466:	86ba                	mv	a3,a4
10004468:	00570613          	addi	a2,a4,5
1000446c:	00c581a3          	sb	a2,3(a1)
10004470:	8732                	mv	a4,a2
10004472:	45bd                	li	a1,15
10004474:	00c5f363          	bgeu	a1,a2,1000447a <omw_rf_cal+0x12c>
10004478:	473d                	li	a4,15
1000447a:	0ff77713          	zext.b	a4,a4
1000447e:	bf01                	j	1000438e <omw_rf_cal+0x40>
10004480:	01879493          	slli	s1,a5,0x18
10004484:	84e1                	srai	s1,s1,0x18
10004486:	bf9d                	j	100043fc <omw_rf_cal+0xae>
10004488:	0789                	addi	a5,a5,2
1000448a:	00b78b63          	beq	a5,a1,100044a0 <omw_rf_cal+0x152>
1000448e:	0007d683          	lhu	a3,0(a5)
10004492:	fed64be3          	blt	a2,a3,10004488 <omw_rf_cal+0x13a>
10004496:	177d                	addi	a4,a4,-1
10004498:	0762                	slli	a4,a4,0x18
1000449a:	8761                	srai	a4,a4,0x18
1000449c:	851a                	mv	a0,t1
1000449e:	b7ed                	j	10004488 <omw_rf_cal+0x13a>
100044a0:	c509                	beqz	a0,100044aa <omw_rf_cal+0x15c>
100044a2:	200027b7          	lui	a5,0x20002
100044a6:	0ce786a3          	sb	a4,205(a5) # 200020cd <g_rf_cfg+0x9>
100044aa:	40c2                	lw	ra,16(sp)
100044ac:	4432                	lw	s0,12(sp)
100044ae:	44a2                	lw	s1,8(sp)
100044b0:	0151                	addi	sp,sp,20
100044b2:	8082                	ret

100044b4 <rf_private_2g4_channel_width>:
100044b4:	87aa                	mv	a5,a0
100044b6:	4709                	li	a4,2
100044b8:	00e50d63          	beq	a0,a4,100044d2 <rf_private_2g4_channel_width+0x1e>
100044bc:	470d                	li	a4,3
100044be:	4505                	li	a0,1
100044c0:	00e78663          	beq	a5,a4,100044cc <rf_private_2g4_channel_width+0x18>
100044c4:	4705                	li	a4,1
100044c6:	4501                	li	a0,0
100044c8:	00e78363          	beq	a5,a4,100044ce <rf_private_2g4_channel_width+0x1a>
100044cc:	8082                	ret
100044ce:	4551                	li	a0,20
100044d0:	8082                	ret
100044d2:	4515                	li	a0,5
100044d4:	bfe5                	j	100044cc <rf_private_2g4_channel_width+0x18>

100044d6 <rf_private_2g4_white_init>:
100044d6:	4789                	li	a5,2
100044d8:	08f50563          	beq	a0,a5,10004562 <rf_private_2g4_white_init+0x8c>
100044dc:	02a7e663          	bltu	a5,a0,10004508 <rf_private_2g4_white_init+0x32>
100044e0:	04050d63          	beqz	a0,1000453a <rf_private_2g4_white_init+0x64>
100044e4:	47cd                	li	a5,19
100044e6:	02500513          	li	a0,37
100044ea:	04f58563          	beq	a1,a5,10004534 <rf_private_2g4_white_init+0x5e>
100044ee:	47fd                	li	a5,31
100044f0:	02600513          	li	a0,38
100044f4:	04f58063          	beq	a1,a5,10004534 <rf_private_2g4_white_init+0x5e>
100044f8:	03a00793          	li	a5,58
100044fc:	02700513          	li	a0,39
10004500:	02f58a63          	beq	a1,a5,10004534 <rf_private_2g4_white_init+0x5e>
10004504:	852e                	mv	a0,a1
10004506:	8082                	ret
10004508:	478d                	li	a5,3
1000450a:	02f51663          	bne	a0,a5,10004536 <rf_private_2g4_white_init+0x60>
1000450e:	17c00793          	li	a5,380
10004512:	02500513          	li	a0,37
10004516:	00f58f63          	beq	a1,a5,10004534 <rf_private_2g4_white_init+0x5e>
1000451a:	26c00793          	li	a5,620
1000451e:	02600513          	li	a0,38
10004522:	00f58963          	beq	a1,a5,10004534 <rf_private_2g4_white_init+0x5e>
10004526:	48800793          	li	a5,1160
1000452a:	02700513          	li	a0,39
1000452e:	00f58363          	beq	a1,a5,10004534 <rf_private_2g4_white_init+0x5e>
10004532:	852e                	mv	a0,a1
10004534:	8082                	ret
10004536:	4501                	li	a0,0
10004538:	8082                	ret
1000453a:	02600793          	li	a5,38
1000453e:	02500513          	li	a0,37
10004542:	fef589e3          	beq	a1,a5,10004534 <rf_private_2g4_white_init+0x5e>
10004546:	03e00793          	li	a5,62
1000454a:	02600513          	li	a0,38
1000454e:	fef583e3          	beq	a1,a5,10004534 <rf_private_2g4_white_init+0x5e>
10004552:	07400793          	li	a5,116
10004556:	02700513          	li	a0,39
1000455a:	fcf58de3          	beq	a1,a5,10004534 <rf_private_2g4_white_init+0x5e>
1000455e:	852e                	mv	a0,a1
10004560:	8082                	ret
10004562:	04c00793          	li	a5,76
10004566:	02500513          	li	a0,37
1000456a:	fcf585e3          	beq	a1,a5,10004534 <rf_private_2g4_white_init+0x5e>
1000456e:	07c00793          	li	a5,124
10004572:	02600513          	li	a0,38
10004576:	faf58fe3          	beq	a1,a5,10004534 <rf_private_2g4_white_init+0x5e>
1000457a:	0e800793          	li	a5,232
1000457e:	02700513          	li	a0,39
10004582:	faf589e3          	beq	a1,a5,10004534 <rf_private_2g4_white_init+0x5e>
10004586:	852e                	mv	a0,a1
10004588:	8082                	ret

1000458a <rf_private_2g4_tx_data>:
1000458a:	1121                	addi	sp,sp,-24
1000458c:	ca06                	sw	ra,20(sp)
1000458e:	c822                	sw	s0,16(sp)
10004590:	c626                	sw	s1,12(sp)
10004592:	c22a                	sw	a0,4(sp)
10004594:	c42e                	sw	a1,8(sp)
10004596:	84b2                	mv	s1,a2
10004598:	200027b7          	lui	a5,0x20002
1000459c:	0ec7a783          	lw	a5,236(a5) # 200020ec <rf_2g4_para>
100045a0:	0027c403          	lbu	s0,2(a5)
100045a4:	8522                	mv	a0,s0
100045a6:	3739                	jal	100044b4 <rf_private_2g4_channel_width>
100045a8:	052e                	slli	a0,a0,0xb
100045aa:	8d45                	or	a0,a0,s1
100045ac:	01051793          	slli	a5,a0,0x10
100045b0:	83c1                	srli	a5,a5,0x10
100045b2:	c03e                	sw	a5,0(sp)
100045b4:	85a6                	mv	a1,s1
100045b6:	8522                	mv	a0,s0
100045b8:	3f39                	jal	100044d6 <rf_private_2g4_white_init>
100045ba:	842a                	mv	s0,a0
100045bc:	200027b7          	lui	a5,0x20002
100045c0:	0e57c783          	lbu	a5,229(a5) # 200020e5 <current_tx_rx_switch_flag>
100045c4:	0ff7f793          	zext.b	a5,a5
100045c8:	c7a5                	beqz	a5,10004630 <rf_private_2g4_tx_data+0xa6>
100045ca:	20002737          	lui	a4,0x20002
100045ce:	4785                	li	a5,1
100045d0:	0ef702a3          	sb	a5,229(a4) # 200020e5 <current_tx_rx_switch_flag>
100045d4:	20002737          	lui	a4,0x20002
100045d8:	10070e23          	sb	zero,284(a4) # 2000211c <rx_restart_flag>
100045dc:	20002737          	lui	a4,0x20002
100045e0:	10f70ea3          	sb	a5,285(a4) # 2000211d <tx_restart_flag>
100045e4:	200027b7          	lui	a5,0x20002
100045e8:	11e7c783          	lbu	a5,286(a5) # 2000211e <tx_rx_cfg_mode>
100045ec:	0ff7f793          	zext.b	a5,a5
100045f0:	eba9                	bnez	a5,10004642 <rf_private_2g4_tx_data+0xb8>
100045f2:	4512                	lw	a0,4(sp)
100045f4:	00054703          	lbu	a4,0(a0)
100045f8:	200027b7          	lui	a5,0x20002
100045fc:	fae78123          	sb	a4,-94(a5) # 20001fa2 <rf_2g4_mgr+0x1e>
10004600:	47a2                	lw	a5,8(sp)
10004602:	ffe78593          	addi	a1,a5,-2
10004606:	0ff47693          	zext.b	a3,s0
1000460a:	4602                	lw	a2,0(sp)
1000460c:	05c2                	slli	a1,a1,0x10
1000460e:	81c1                	srli	a1,a1,0x10
10004610:	0509                	addi	a0,a0,2
10004612:	0fffd097          	auipc	ra,0xfffd
10004616:	bc2080e7          	jalr	-1086(ra) # 200011d4 <omw_svc_2g4_tx_data>
1000461a:	1f400513          	li	a0,500
1000461e:	0fffd097          	auipc	ra,0xfffd
10004622:	804080e7          	jalr	-2044(ra) # 20000e22 <delay_us>
10004626:	40d2                	lw	ra,20(sp)
10004628:	4442                	lw	s0,16(sp)
1000462a:	44b2                	lw	s1,12(sp)
1000462c:	0161                	addi	sp,sp,24
1000462e:	8082                	ret
10004630:	0fffd097          	auipc	ra,0xfffd
10004634:	c40080e7          	jalr	-960(ra) # 20001270 <omw_svc_2g4_set_idle>
10004638:	200027b7          	lui	a5,0x20002
1000463c:	10078ea3          	sb	zero,285(a5) # 2000211d <tx_restart_flag>
10004640:	b769                	j	100045ca <rf_private_2g4_tx_data+0x40>
10004642:	0ff47693          	zext.b	a3,s0
10004646:	4602                	lw	a2,0(sp)
10004648:	45a2                	lw	a1,8(sp)
1000464a:	4512                	lw	a0,4(sp)
1000464c:	0fffd097          	auipc	ra,0xfffd
10004650:	b88080e7          	jalr	-1144(ra) # 200011d4 <omw_svc_2g4_tx_data>
10004654:	b7d9                	j	1000461a <rf_private_2g4_tx_data+0x90>

10004656 <rf_2g4_set_idle>:
10004656:	1151                	addi	sp,sp,-12
10004658:	c406                	sw	ra,8(sp)
1000465a:	30047073          	csrci	mstatus,8
1000465e:	0fffd097          	auipc	ra,0xfffd
10004662:	c12080e7          	jalr	-1006(ra) # 20001270 <omw_svc_2g4_set_idle>
10004666:	30046073          	csrsi	mstatus,8
1000466a:	40a2                	lw	ra,8(sp)
1000466c:	0131                	addi	sp,sp,12
1000466e:	8082                	ret

10004670 <rf_private_2g4_rx_data>:
10004670:	1131                	addi	sp,sp,-20
10004672:	c806                	sw	ra,16(sp)
10004674:	c622                	sw	s0,12(sp)
10004676:	c426                	sw	s1,8(sp)
10004678:	c22a                	sw	a0,4(sp)
1000467a:	c02e                	sw	a1,0(sp)
1000467c:	8432                	mv	s0,a2
1000467e:	200027b7          	lui	a5,0x20002
10004682:	0ec7a783          	lw	a5,236(a5) # 200020ec <rf_2g4_para>
10004686:	0027c483          	lbu	s1,2(a5)
1000468a:	200027b7          	lui	a5,0x20002
1000468e:	10078ea3          	sb	zero,285(a5) # 2000211d <tx_restart_flag>
10004692:	200027b7          	lui	a5,0x20002
10004696:	0e57c783          	lbu	a5,229(a5) # 200020e5 <current_tx_rx_switch_flag>
1000469a:	0ff7f793          	zext.b	a5,a5
1000469e:	4705                	li	a4,1
100046a0:	08e78e63          	beq	a5,a4,1000473c <rf_private_2g4_rx_data+0xcc>
100046a4:	0ff47793          	zext.b	a5,s0
100046a8:	20002737          	lui	a4,0x20002
100046ac:	0ef70223          	sb	a5,228(a4) # 200020e4 <current_2g_4chl>
100046b0:	200007b7          	lui	a5,0x20000
100046b4:	4702                	lw	a4,0(sp)
100046b6:	60e79223          	sh	a4,1540(a5) # 20000604 <rf_2g4_rx_data_length>
100046ba:	200027b7          	lui	a5,0x20002
100046be:	0e0782a3          	sb	zero,229(a5) # 200020e5 <current_tx_rx_switch_flag>
100046c2:	200027b7          	lui	a5,0x20002
100046c6:	11c7c783          	lbu	a5,284(a5) # 2000211c <rx_restart_flag>
100046ca:	0ff7f793          	zext.b	a5,a5
100046ce:	e3b5                	bnez	a5,10004732 <rf_private_2g4_rx_data+0xc2>
100046d0:	8526                	mv	a0,s1
100046d2:	33cd                	jal	100044b4 <rf_private_2g4_channel_width>
100046d4:	052e                	slli	a0,a0,0xb
100046d6:	8d41                	or	a0,a0,s0
100046d8:	01051793          	slli	a5,a0,0x10
100046dc:	83c1                	srli	a5,a5,0x10
100046de:	c03e                	sw	a5,0(sp)
100046e0:	85a2                	mv	a1,s0
100046e2:	8526                	mv	a0,s1
100046e4:	3bcd                	jal	100044d6 <rf_private_2g4_white_init>
100046e6:	200027b7          	lui	a5,0x20002
100046ea:	4712                	lw	a4,4(sp)
100046ec:	0ee7a423          	sw	a4,232(a5) # 200020e8 <ptr_rx_data>
100046f0:	200027b7          	lui	a5,0x20002
100046f4:	11e7c783          	lbu	a5,286(a5) # 2000211e <tx_rx_cfg_mode>
100046f8:	0ff7f793          	zext.b	a5,a5
100046fc:	e7b1                	bnez	a5,10004748 <rf_private_2g4_rx_data+0xd8>
100046fe:	200007b7          	lui	a5,0x20000
10004702:	6047d583          	lhu	a1,1540(a5) # 20000604 <rf_2g4_rx_data_length>
10004706:	0ff57693          	zext.b	a3,a0
1000470a:	4602                	lw	a2,0(sp)
1000470c:	05c2                	slli	a1,a1,0x10
1000470e:	81c1                	srli	a1,a1,0x10
10004710:	00270513          	addi	a0,a4,2
10004714:	0fffd097          	auipc	ra,0xfffd
10004718:	a2e080e7          	jalr	-1490(ra) # 20001142 <omw_svc_2g4_rx_data>
1000471c:	200027b7          	lui	a5,0x20002
10004720:	4705                	li	a4,1
10004722:	f8478793          	addi	a5,a5,-124 # 20001f84 <rf_2g4_mgr>
10004726:	02e78fa3          	sb	a4,63(a5)
1000472a:	200027b7          	lui	a5,0x20002
1000472e:	10e78e23          	sb	a4,284(a5) # 2000211c <rx_restart_flag>
10004732:	40c2                	lw	ra,16(sp)
10004734:	4432                	lw	s0,12(sp)
10004736:	44a2                	lw	s1,8(sp)
10004738:	0151                	addi	sp,sp,20
1000473a:	8082                	ret
1000473c:	3f29                	jal	10004656 <rf_2g4_set_idle>
1000473e:	200027b7          	lui	a5,0x20002
10004742:	10078e23          	sb	zero,284(a5) # 2000211c <rx_restart_flag>
10004746:	bfb9                	j	100046a4 <rf_private_2g4_rx_data+0x34>
10004748:	200007b7          	lui	a5,0x20000
1000474c:	6047d583          	lhu	a1,1540(a5) # 20000604 <rf_2g4_rx_data_length>
10004750:	0ff57693          	zext.b	a3,a0
10004754:	4602                	lw	a2,0(sp)
10004756:	05c2                	slli	a1,a1,0x10
10004758:	81c1                	srli	a1,a1,0x10
1000475a:	4512                	lw	a0,4(sp)
1000475c:	0fffd097          	auipc	ra,0xfffd
10004760:	9e6080e7          	jalr	-1562(ra) # 20001142 <omw_svc_2g4_rx_data>
10004764:	bf65                	j	1000471c <rf_private_2g4_rx_data+0xac>

10004766 <rf_2g4_set_tx_power>:
10004766:	01950713          	addi	a4,a0,25
1000476a:	02500793          	li	a5,37
1000476e:	00e7f363          	bgeu	a5,a4,10004774 <rf_2g4_set_tx_power+0xe>
10004772:	8082                	ret
10004774:	1151                	addi	sp,sp,-12
10004776:	c406                	sw	ra,8(sp)
10004778:	c222                	sw	s0,4(sp)
1000477a:	842a                	mv	s0,a0
1000477c:	e70ff0ef          	jal	10003dec <omw_rf_set_tx_pwr_lvl>
10004780:	200027b7          	lui	a5,0x20002
10004784:	1087ac23          	sw	s0,280(a5) # 20002118 <rf_current_power>
10004788:	40a2                	lw	ra,8(sp)
1000478a:	4412                	lw	s0,4(sp)
1000478c:	0131                	addi	sp,sp,12
1000478e:	8082                	ret

10004790 <is_gpadc_ilde>:
10004790:	1151                	addi	sp,sp,-12
10004792:	c406                	sw	ra,8(sp)
10004794:	4505                	li	a0,1
10004796:	dacff0ef          	jal	10003d42 <omw_set_gpadc_busy>
1000479a:	40a2                	lw	ra,8(sp)
1000479c:	0131                	addi	sp,sp,12
1000479e:	8082                	ret

100047a0 <set_gpadc_idle>:
100047a0:	1151                	addi	sp,sp,-12
100047a2:	c406                	sw	ra,8(sp)
100047a4:	4501                	li	a0,0
100047a6:	d9cff0ef          	jal	10003d42 <omw_set_gpadc_busy>
100047aa:	40a2                	lw	ra,8(sp)
100047ac:	0131                	addi	sp,sp,12
100047ae:	8082                	ret

100047b0 <omw_svc_2g4_en_whiten_tx>:
100047b0:	8082                	ret

100047b2 <omw_svc_2g4_en_whiten_rx>:
100047b2:	8082                	ret

100047b4 <rf_private_2g4_init>:
100047b4:	1151                	addi	sp,sp,-12
100047b6:	c406                	sw	ra,8(sp)
100047b8:	c222                	sw	s0,4(sp)
100047ba:	842a                	mv	s0,a0
100047bc:	30047073          	csrci	mstatus,8
100047c0:	cacff0ef          	jal	10003c6c <omw_rf_init>
100047c4:	20002737          	lui	a4,0x20002
100047c8:	200027b7          	lui	a5,0x20002
100047cc:	0f078793          	addi	a5,a5,240 # 200020f0 <rf_2g4_rx_data_buf>
100047d0:	f8f72023          	sw	a5,-128(a4) # 20001f80 <rf_2g4_fifo>
100047d4:	20002737          	lui	a4,0x20002
100047d8:	200027b7          	lui	a5,0x20002
100047dc:	f8478793          	addi	a5,a5,-124 # 20001f84 <rf_2g4_mgr>
100047e0:	0ef72623          	sw	a5,236(a4) # 200020ec <rf_2g4_para>
100047e4:	8522                	mv	a0,s0
100047e6:	c4eff0ef          	jal	10003c34 <omw_svc_2g4_init>
100047ea:	4501                	li	a0,0
100047ec:	e00ff0ef          	jal	10003dec <omw_rf_set_tx_pwr_lvl>
100047f0:	9eaff0ef          	jal	100039da <RF_2G4_PrepareStart>
100047f4:	804ff0ef          	jal	100037f8 <RF_2G4_UpdateDesc_TxPkt>
100047f8:	af6ff0ef          	jal	10003aee <RF_2G4_UpdateDesc_RxPkt>
100047fc:	400807b7          	lui	a5,0x40080
10004800:	07a00713          	li	a4,122
10004804:	c398                	sw	a4,0(a5)
10004806:	00f44503          	lbu	a0,15(s0)
1000480a:	3765                	jal	100047b2 <omw_svc_2g4_en_whiten_rx>
1000480c:	00f44503          	lbu	a0,15(s0)
10004810:	3745                	jal	100047b0 <omw_svc_2g4_en_whiten_tx>
10004812:	01c44783          	lbu	a5,28(s0)
10004816:	cf8d                	beqz	a5,10004850 <rf_private_2g4_init+0x9c>
10004818:	200027b7          	lui	a5,0x20002
1000481c:	10078f23          	sb	zero,286(a5) # 2000211e <tx_rx_cfg_mode>
10004820:	200027b7          	lui	a5,0x20002
10004824:	f8478793          	addi	a5,a5,-124 # 20001f84 <rf_2g4_mgr>
10004828:	02078fa3          	sb	zero,63(a5)
1000482c:	200027b7          	lui	a5,0x20002
10004830:	0e0782a3          	sb	zero,229(a5) # 200020e5 <current_tx_rx_switch_flag>
10004834:	200027b7          	lui	a5,0x20002
10004838:	10078e23          	sb	zero,284(a5) # 2000211c <rx_restart_flag>
1000483c:	200027b7          	lui	a5,0x20002
10004840:	10078ea3          	sb	zero,285(a5) # 2000211d <tx_restart_flag>
10004844:	30046073          	csrsi	mstatus,8
10004848:	40a2                	lw	ra,8(sp)
1000484a:	4412                	lw	s0,4(sp)
1000484c:	0131                	addi	sp,sp,12
1000484e:	8082                	ret
10004850:	200027b7          	lui	a5,0x20002
10004854:	4705                	li	a4,1
10004856:	10e78f23          	sb	a4,286(a5) # 2000211e <tx_rx_cfg_mode>
1000485a:	b7d9                	j	10004820 <rf_private_2g4_init+0x6c>

1000485c <__ashrdi3>:
1000485c:	ce01                	beqz	a2,10004874 <__ashrdi3+0x18>
1000485e:	02000793          	li	a5,32
10004862:	8f91                	sub	a5,a5,a2
10004864:	00f04963          	bgtz	a5,10004876 <__ashrdi3+0x1a>
10004868:	1601                	addi	a2,a2,-32
1000486a:	41f5d713          	srai	a4,a1,0x1f
1000486e:	40c5d533          	sra	a0,a1,a2
10004872:	85ba                	mv	a1,a4
10004874:	8082                	ret
10004876:	40c5d733          	sra	a4,a1,a2
1000487a:	00c55533          	srl	a0,a0,a2
1000487e:	00f595b3          	sll	a1,a1,a5
10004882:	8d4d                	or	a0,a0,a1
10004884:	b7fd                	j	10004872 <__ashrdi3+0x16>
	...

10004888 <memcpy>:
10004888:	832a                	mv	t1,a0
1000488a:	ca09                	beqz	a2,1000489c <memcpy+0x14>
1000488c:	0005c383          	lbu	t2,0(a1)
10004890:	00730023          	sb	t2,0(t1) # ff0000 <__ROM_SIZE+0xfb0000>
10004894:	167d                	addi	a2,a2,-1
10004896:	0305                	addi	t1,t1,1
10004898:	0585                	addi	a1,a1,1
1000489a:	fa6d                	bnez	a2,1000488c <memcpy+0x4>
1000489c:	8082                	ret
	...

100048a0 <memset>:
100048a0:	832a                	mv	t1,a0
100048a2:	c611                	beqz	a2,100048ae <memset+0xe>
100048a4:	00b30023          	sb	a1,0(t1)
100048a8:	167d                	addi	a2,a2,-1
100048aa:	0305                	addi	t1,t1,1
100048ac:	fe65                	bnez	a2,100048a4 <memset+0x4>
100048ae:	8082                	ret
100048b0:	0000                	unimp
100048b2:	0000                	unimp
100048b4:	5f4b4453          	.insn	4, 0x5f4b4453
100048b8:	4556                	lw	a0,84(sp)
100048ba:	5352                	lw	t1,52(sp)
100048bc:	4f49                	li	t5,18
100048be:	3a4e                	.insn	2, 0x3a4e
100048c0:	7825                	lui	a6,0xfffe9
100048c2:	0a20                	addi	s0,sp,280
100048c4:	0000                	unimp
100048c6:	0000                	unimp
100048c8:	5f4b4453          	.insn	4, 0x5f4b4453
100048cc:	4144                	lw	s1,4(a0)
100048ce:	4554                	lw	a3,12(a0)
100048d0:	253a                	.insn	2, 0x253a
100048d2:	2078                	.insn	2, 0x2078
100048d4:	000a                	c.slli	zero,0x2
100048d6:	0000                	unimp
100048d8:	6164                	.insn	2, 0x6164
100048da:	6174                	.insn	2, 0x6174
100048dc:	3a31                	jal	100041f8 <RF_OnChip_Init+0x298>
100048de:	6425                	lui	s0,0x9
100048e0:	000a                	c.slli	zero,0x2
100048e2:	0000                	unimp
100048e4:	7665                	lui	a2,0xffff9
100048e6:	6e65                	lui	t3,0x19
100048e8:	5f74                	lw	a3,124(a4)
100048ea:	6e69                	lui	t3,0x1a
100048ec:	7469                	lui	s0,0xffffa
100048ee:	000a                	c.slli	zero,0x2
100048f0:	6874                	.insn	2, 0x6874
100048f2:	695f 7269 253a      	.insn	6, 0x253a7269695f
100048f8:	0a64                	addi	s1,sp,284
100048fa:	0000                	unimp
100048fc:	7665                	lui	a2,0xffff9
100048fe:	6e65                	lui	t3,0x19
10004900:	5f74                	lw	a3,124(a4)
10004902:	696c                	.insn	2, 0x696c
10004904:	5f746867          	.insn	4, 0x5f746867
10004908:	736e6573          	.insn	4, 0x736e6573
1000490c:	000a726f          	jal	tp,100ab90c <__etext+0xa6b90>
10004910:	7665                	lui	a2,0xffff9
10004912:	6e65                	lui	t3,0x19
10004914:	5f74                	lw	a3,124(a4)
10004916:	6f6e                	.insn	2, 0x6f6e
10004918:	656e                	.insn	2, 0x656e
1000491a:	000a                	c.slli	zero,0x2
1000491c:	74697277          	.insn	4, 0x74697277
10004920:	5f65                	li	t5,-7
10004922:	6461                	lui	s0,0x18
10004924:	7264                	.insn	2, 0x7264
10004926:	775f 665f 6961      	.insn	6, 0x6961665f775f
1000492c:	0a6c                	addi	a1,sp,284
1000492e:	0000                	unimp
10004930:	74697277          	.insn	4, 0x74697277
10004934:	5f65                	li	t5,-7
10004936:	6572                	.insn	2, 0x6572
10004938:	64615f67          	.insn	4, 0x64615f67
1000493c:	7264                	.insn	2, 0x7264
1000493e:	665f 6961 0a6c      	.insn	6, 0x0a6c6961665f
10004944:	0000                	unimp
10004946:	0000                	unimp
10004948:	74697277          	.insn	4, 0x74697277
1000494c:	5f65                	li	t5,-7
1000494e:	6164                	.insn	2, 0x6164
10004950:	6174                	.insn	2, 0x6174
10004952:	665f 6961 0a6c      	.insn	6, 0x0a6c6961665f
10004958:	0000                	unimp
1000495a:	0000                	unimp
1000495c:	5f72                	lw	t5,60(sp)
1000495e:	74697277          	.insn	4, 0x74697277
10004962:	5f65                	li	t5,-7
10004964:	6461                	lui	s0,0x18
10004966:	7264                	.insn	2, 0x7264
10004968:	775f 665f 6961      	.insn	6, 0x6961665f775f
1000496e:	0a6c                	addi	a1,sp,284
10004970:	0000                	unimp
10004972:	0000                	unimp
10004974:	5f72                	lw	t5,60(sp)
10004976:	74697277          	.insn	4, 0x74697277
1000497a:	5f65                	li	t5,-7
1000497c:	6572                	.insn	2, 0x6572
1000497e:	64615f67          	.insn	4, 0x64615f67
10004982:	7264                	.insn	2, 0x7264
10004984:	665f 6961 0a6c      	.insn	6, 0x0a6c6961665f
1000498a:	0000                	unimp
1000498c:	5f72                	lw	t5,60(sp)
1000498e:	74697277          	.insn	4, 0x74697277
10004992:	5f65                	li	t5,-7
10004994:	6461                	lui	s0,0x18
10004996:	7264                	.insn	2, 0x7264
10004998:	725f 665f 6961      	.insn	6, 0x6961665f725f
1000499e:	0a6c                	addi	a1,sp,284
100049a0:	0000                	unimp
100049a2:	0000                	unimp
100049a4:	5249                	li	tp,-14
100049a6:	5220                	lw	s0,96(a2)
100049a8:	6365                	lui	t1,0x19
100049aa:	6965                	lui	s2,0x19
100049ac:	6576                	.insn	2, 0x6576
100049ae:	2072                	.insn	2, 0x2072
100049b0:	6e49                	lui	t3,0x12
100049b2:	7469                	lui	s0,0xffffa
100049b4:	000a                	c.slli	zero,0x2
100049b6:	0000                	unimp
100049b8:	6564                	.insn	2, 0x6564
100049ba:	5f76                	lw	t5,124(sp)
100049bc:	696c                	.insn	2, 0x696c
100049be:	5f746867          	.insn	4, 0x5f746867
100049c2:	6e69                	lui	t3,0x1a
100049c4:	7469                	lui	s0,0xffffa
100049c6:	000a                	c.slli	zero,0x2
100049c8:	316d7573          	.insn	4, 0x316d7573
100049cc:	6e5f 6d75 253a      	.insn	6, 0x253a6d756e5f
100049d2:	0a64                	addi	s1,sp,284
100049d4:	0000                	unimp
100049d6:	0000                	unimp
100049d8:	6172                	.insn	2, 0x6172
100049da:	6164                	.insn	2, 0x6164
100049dc:	5f72                	lw	t5,60(sp)
100049de:	6461                	lui	s0,0x18
100049e0:	64253a63          	.insn	4, 0x64253a63
100049e4:	000a                	c.slli	zero,0x2
100049e6:	0000                	unimp
100049e8:	6564                	.insn	2, 0x6564
100049ea:	5f76                	lw	t5,124(sp)
100049ec:	6172                	.insn	2, 0x6172
100049ee:	6164                	.insn	2, 0x6164
100049f0:	5f72                	lw	t5,60(sp)
100049f2:	6e69                	lui	t3,0x1a
100049f4:	7469                	lui	s0,0xffffa
100049f6:	000a                	c.slli	zero,0x2
100049f8:	6564                	.insn	2, 0x6564
100049fa:	5f76                	lw	t5,124(sp)
100049fc:	5f746477          	.insn	4, 0x5f746477
10004a00:	6e69                	lui	t3,0x1a
10004a02:	7469                	lui	s0,0xffffa
10004a04:	000a                	c.slli	zero,0x2
10004a06:	0000                	unimp
10004a08:	0020                	addi	s0,sp,8
10004a0a:	0000                	unimp
10004a0c:	3130                	.insn	2, 0x3130
10004a0e:	3332                	.insn	2, 0x3332
10004a10:	3534                	.insn	2, 0x3534
10004a12:	3736                	.insn	2, 0x3736
10004a14:	3938                	.insn	2, 0x3938
10004a16:	6261                	lui	tp,0x18
10004a18:	66656463          	bltu	a0,t1,10005080 <__etext+0x304>
10004a1c:	0000                	unimp
10004a1e:	0000                	unimp
10004a20:	3130                	.insn	2, 0x3130
10004a22:	3332                	.insn	2, 0x3332
10004a24:	3534                	.insn	2, 0x3534
10004a26:	3736                	.insn	2, 0x3736
10004a28:	3938                	.insn	2, 0x3938
10004a2a:	4241                	li	tp,16
10004a2c:	46454443          	.insn	4, 0x46454443
10004a30:	0000                	unimp
10004a32:	0000                	unimp
10004a34:	5245                	li	tp,-15
10004a36:	4f52                	lw	t5,20(sp)
10004a38:	0052                	c.slli	zero,0x14
10004a3a:	0000                	unimp
10004a3c:	072e                	slli	a4,a4,0xb
10004a3e:	1000                	addi	s0,sp,32
10004a40:	071e                	slli	a4,a4,0x7
10004a42:	1000                	addi	s0,sp,32
10004a44:	06f2                	slli	a3,a3,0x1c
10004a46:	1000                	addi	s0,sp,32
10004a48:	06de                	slli	a3,a3,0x17
10004a4a:	1000                	addi	s0,sp,32
10004a4c:	076c                	addi	a1,sp,908
10004a4e:	1000                	addi	s0,sp,32
10004a50:	076c                	addi	a1,sp,908
10004a52:	1000                	addi	s0,sp,32
10004a54:	076c                	addi	a1,sp,908
10004a56:	1000                	addi	s0,sp,32
10004a58:	076c                	addi	a1,sp,908
10004a5a:	1000                	addi	s0,sp,32
10004a5c:	08d4                	addi	a3,sp,84
10004a5e:	1000                	addi	s0,sp,32
10004a60:	08c2                	slli	a7,a7,0x10
10004a62:	1000                	addi	s0,sp,32
10004a64:	0896                	slli	a7,a7,0x5
10004a66:	1000                	addi	s0,sp,32
10004a68:	0876                	slli	a6,a6,0x1d
10004a6a:	1000                	addi	s0,sp,32
10004a6c:	08cc                	addi	a1,sp,84
10004a6e:	1000                	addi	s0,sp,32
10004a70:	08b6                	slli	a7,a7,0xd
10004a72:	1000                	addi	s0,sp,32
10004a74:	0856                	slli	a6,a6,0x15
10004a76:	1000                	addi	s0,sp,32
10004a78:	0838                	addi	a4,sp,24
10004a7a:	1000                	addi	s0,sp,32
10004a7c:	0832                	slli	a6,a6,0xc
10004a7e:	1000                	addi	s0,sp,32
10004a80:	082c                	addi	a1,sp,24
10004a82:	1000                	addi	s0,sp,32
10004a84:	07fe                	slli	a5,a5,0x1f
10004a86:	1000                	addi	s0,sp,32
10004a88:	07f4                	addi	a3,sp,972
10004a8a:	1000                	addi	s0,sp,32
10004a8c:	0826                	slli	a6,a6,0x9
10004a8e:	1000                	addi	s0,sp,32
10004a90:	081e                	slli	a6,a6,0x7
10004a92:	1000                	addi	s0,sp,32
10004a94:	07ea                	slli	a5,a5,0x1a
10004a96:	1000                	addi	s0,sp,32
10004a98:	07ca                	slli	a5,a5,0x12
10004a9a:	1000                	addi	s0,sp,32
10004a9c:	07b2                	slli	a5,a5,0xc
10004a9e:	1000                	addi	s0,sp,32
10004aa0:	077a                	slli	a4,a4,0x1e
10004aa2:	1000                	addi	s0,sp,32
10004aa4:	075e                	slli	a4,a4,0x17
10004aa6:	1000                	addi	s0,sp,32
10004aa8:	0758                	addi	a4,sp,900
10004aaa:	1000                	addi	s0,sp,32
10004aac:	0782                	c.slli64	a5
10004aae:	1000                	addi	s0,sp,32
10004ab0:	0764                	addi	s1,sp,908
10004ab2:	1000                	addi	s0,sp,32
10004ab4:	0752                	slli	a4,a4,0x14
10004ab6:	1000                	addi	s0,sp,32
10004ab8:	074c                	addi	a1,sp,900
10004aba:	1000                	addi	s0,sp,32
10004abc:	09ec                	addi	a1,sp,220
10004abe:	1000                	addi	s0,sp,32
10004ac0:	0912                	slli	s2,s2,0x4
10004ac2:	1000                	addi	s0,sp,32
10004ac4:	09a6                	slli	s3,s3,0x9
10004ac6:	1000                	addi	s0,sp,32
10004ac8:	094e                	slli	s2,s2,0x13
10004aca:	1000                	addi	s0,sp,32
10004acc:	09de                	slli	s3,s3,0x17
10004ace:	1000                	addi	s0,sp,32
10004ad0:	0b38                	addi	a4,sp,408
10004ad2:	1000                	addi	s0,sp,32
10004ad4:	0a6c                	addi	a1,sp,284
10004ad6:	1000                	addi	s0,sp,32
10004ad8:	0aa0                	addi	s0,sp,344
10004ada:	1000                	addi	s0,sp,32
10004adc:	0acc                	addi	a1,sp,340
10004ade:	1000                	addi	s0,sp,32
10004ae0:	0b64                	addi	s1,sp,412
10004ae2:	1000                	addi	s0,sp,32
10004ae4:	0001                	nop
10004ae6:	0000                	unimp
10004ae8:	0000                	unimp
10004aea:	0000                	unimp
10004aec:	0bb8                	addi	a4,sp,472
	...

10004af0 <gpadc_voltoffset>:
10004af0:	fcf9 fffd ffff 0000 0101 0101 0001 f2ff     ................
10004b00:	f9f6 fefc feff 00ff 0100 0201 0202 f8f2     ................
10004b10:	fcf9 fefd 00ff 0000 0001 0100 f201 faf7     ................
10004b20:	fdfc fefe ffff 0100 0101 0000 f7f3 fcf9     ................
10004b30:	fefd 00ff 0000 0100 0101 f501 fbf9 fefc     ................
10004b40:	fffe ffff 00ff 0000 0000 faf7 fefc fffe     ................
10004b50:	fffe 00ff ffff 00ff fb00 fdfc fefd feff     ................
10004b60:	fffe ff00 ffff 0000 0001 00ff 0000 0000     ................
10004b70:	0100 0000 0100 0601 0405 0302 0202 0301     ................
10004b80:	0203 0102 0201 0807 0507 0204 0102 0202     ................
10004b90:	0102 0001 0301 0a0a 0508 0304 0202 0202     ................
10004ba0:	0102 0100 0600 0909 0609 0304 0202 0102     ................
10004bb0:	0101 ff01 0704 0a0a 0708 0404 0303 0101     ................
10004bc0:	0100 03fc 0806 0a0a 0708 0405 0203 0102     ................
10004bd0:	fc02 0401 0a07 0b0a 0709 0406 0304 0202     ................
10004be0:	fbf1 02ff 0607 0909 0607 0404 0304 ef01     ................
10004bf0:	fbf7 0300 0504 0807 0507 0303 0102 f5ee     ................
10004c00:	fefb 0300 0504 0707 0407 0202 ee02 f6f2     ................
10004c10:	fffb 00fe 0302 0504 0204 0001 f2ee f9f5     ................
10004c20:	fefc ffff 0200 0303 0203 ee00 f5f2 faf6     ................
10004c30:	fffe 00ff 0102 0303 0002 f2ee f6f5 f9f7     ................
10004c40:	fcfb fefc fffe 0000 ee00 f5f2 f7f6 faf8     ................
10004c50:	fbfb fefe fffe 0000 f2ee f6f5 f8f7 faf8     ................
10004c60:	fbfa fdfd fefe eefe f5f2 f7f6 f8f8 fdfc     ................
10004c70:	00ff 0202 0202 f2ee f6f5 f8f7 fcf8 0100     ................
10004c80:	0100 0402 ee03 f5f2 f7f6 f8f8 00fc 0100     ................
10004c90:	0301 0204 f2ee f6f5 f8f7 fcf8 0000 0000     ................
10004ca0:	0302 ee02 f5f2 f7f6 f8f8 00fc 0000 0201     ................
10004cb0:	0202 f2ee f6f5 f8f7 fcf8 0000 0100 0202     ................
10004cc0:	ee02 f5f2 f7f6 f8f8 00fc 0000 0201 0203     ................
10004cd0:	f2ee f6f5 f8f7 fcf8 0000 0100 0302 0003     ................

10004ce0 <gpadc_batvoltoffset>:
10004ce0:	01f7 0504 0807 0608 0406 0002 feff 00fd     ................
10004cf0:	2ece 1000 2ee6 1000 2fd0 1000 2fd0 1000     ........./.../..
10004d00:	2fd0 1000 2fd0 1000 2fd0 1000 2fd0 1000     ./.../.../.../..
10004d10:	2fd0 1000 2eca 1000 2fd0 1000 2fd0 1000     ./......./.../..
10004d20:	2fd0 1000 2f48 1000 2fd0 1000 2fd0 1000     ./..H/.../.../..
10004d30:	2efc 1000 2fd0 1000 2f3c 1000 2fd0 1000     ...../..</.../..
10004d40:	2fd0 1000 2f48 1000 2fd0 1000 2ee6 1000     ./..H/.../......

10004d50 <freq_ratios>:
10004d50:	0101 0101 0402 1408 6428 00fa               ........(d..

10004d5c <rssi_thresholds>:
10004d5c:	0309 0368 03d2 0449 04cf 0566               ..h...I...f.

Disassembly of section .data:

20000000 <__VECTOR_TABLE>:
	...
2000000c:	30a2 1000 0000 0000 0000 0000 0000 0000     .0..............
2000001c:	30a2 1000 0000 0000 0000 0000 0000 0000     .0..............
2000002c:	30a2 1000 0000 0000 0000 0000 0000 0000     .0..............
2000003c:	0000 0000 0168 1000 30a2 1000 0608 2000     ....h....0..... 
2000004c:	30a2 1000 30a2 1000 30a2 1000 30a2 1000     .0...0...0...0..
2000005c:	30a2 1000 30a2 1000 0164 1000 30a2 1000     .0...0..d....0..
2000006c:	30a2 1000 30a2 1000 30a2 1000 30a2 1000     .0...0...0...0..
2000007c:	30a2 1000 0640 2000 30a2 1000 30a2 1000     .0..@.. .0...0..
2000008c:	30a2 1000 30a2 1000 30a2 1000 30a2 1000     .0...0...0...0..
2000009c:	30a2 1000 016c 1000 01a6 1000 0208 1000     .0..l...........
200000ac:	0248 1000 024c 1000 0250 1000 0254 1000     H...L...P...T...
200000bc:	0258 1000                                   X...

200000c0 <rf_cfg>:
200000c0:	0038 0100 bed6 8e89 0000 0000 2004 014e     8............ N.
200000d0:	0053 0301 5555 0055 065b 0100 0000 0000     S...UUU.[.......
200000e0:	0000 0000 2700 0000 0000 0000 0000 0000     .....'..........
	...

2000010c <adv_tx_bugger_buf>:
2000010c:	0000 2542 2211 4433 6655 0102 1b06 0003     ..B%."3DUf......
2000011c:	0001 0000 0000 0000 0000 0000 0000 0000     ................
	...

20000134 <adv_tx_data_buf>:
20000134:	0000 2542 2211 4433 6655 0102 1b06 0003     ..B%."3DUf......
20000144:	0001 0000 0000 0000 0000 0000 0000 0000     ................
	...

2000015c <my_light_pwm>:
2000015c:	0bb8 0000 0001 0000 0000 0000 0004 0000     ................
2000016c:	0004 0000 0000 0000                         ........

20000174 <coeffs090>:
20000174:	3f33 0000 997b ffff 3f33 0000 67a3 0000     3?..{...3?...g..
20000184:	c252 ffff 22c6 0000 ce57 ffff 22c6 0000     R...."..W...."..
20000194:	5b10 0000 d10f ffff 0e85 0000 0e85 0000     .[..............
200001a4:	0000 0000 208b 0000 0000 0000               ..... ......

200001b0 <coeffs050>:
200001b0:	38ae 0000 a558 ffff 38ae 0000 6550 0000     .8..X....8..Pe..
200001c0:	c09d ffff 38ae 0000 a339 ffff 38ae 0000     .....8..9....8..
200001d0:	68c9 0000 c094 ffff 4e54 0000 8138 ffff     .h......TN..8...
200001e0:	4e54 0000 6466 0000 c3f0 ffff               TN..fd......

200001ec <sum0_num>:
200001ec:	0008 0000                                   ....

200001f0 <sum1_num>:
200001f0:	0018 0000                                   ....

200001f4 <is_rx>:
200001f4:	0001 0000                                   ....

200001f8 <reversed_access>:
200001f8:	1f8c 2000                                   ... 

200001fc <rf_2g4_call_desc_list_rx>:
200001fc:	0488 2000 6000 0000 022c 2000 6000 0000     ... .`..,.. .`..
2000020c:	0234 2000 6008 0000                         4.. .`..

20000214 <rf_2g4_call_desc_list_tx>:
20000214:	0518 2000 6000 0000 022c 2000 6000 0000     ... .`..,.. .`..
20000224:	0284 2000 6008 0000                         ... .`..

2000022c <rf_2g4_common_desc_pll_delay>:
2000022c:	0000 0000 5008 001e                         .....P..

20000234 <rf_call_desc_list_rx_process>:
20000234:	031c 2000 6000 0000 0448 2000 6000 0000     ... .`..H.. .`..
20000244:	02f4 2000 6000 0000 2068 2000 6000 0000     ... .`..h . .`..
20000254:	032c 2000 6000 0000 030c 2000 6000 0000     ,.. .`..... .`..
20000264:	0000 0000 6000 0000 0304 2000 6000 0000     .....`..... .`..
20000274:	0324 2000 6000 0000 0428 2000 6008 0000     $.. .`..(.. .`..

20000284 <rf_call_desc_list_tx_process>:
20000284:	031c 2000 6000 0000 0478 2000 6000 0000     ... .`..x.. .`..
20000294:	2080 2000 6000 0000 0344 2000 6000 0000     . . .`..D.. .`..
200002a4:	0354 2000 6000 0000 0374 2000 6000 0000     T.. .`..t.. .`..
200002b4:	0388 2000 6000 0000 0000 0000 6000 0000     ... .`.......`..
200002c4:	037c 2000 6000 0000 034c 2000 6000 0000     |.. .`..L.. .`..
200002d4:	0314 2000 6000 0000 0334 2000 6000 0000     ... .`..4.. .`..
200002e4:	0304 2000 6000 0000 0468 2000 6008 0000     ... .`..h.. .`..

200002f4 <rf_common_desc_coded_recal>:
200002f4:	0000 0000 5008 0001 0000 0000 0000 0000     .....P..........

20000304 <rf_common_desc_mdm_off>:
20000304:	1000 4200 2008 0000                         ...B. ..

2000030c <rf_common_desc_mdm_rxon>:
2000030c:	1000 4200 2008 000c                         ...B. ..

20000314 <rf_common_desc_mdm_txoff>:
20000314:	1000 4200 2008 0001                         ...B. ..

2000031c <rf_common_desc_resetmdm>:
2000031c:	0000 4200 2008 0006                         ...B. ..

20000324 <rf_common_desc_rf_off>:
20000324:	0084 4200 2008 0000                         ...B. ..

2000032c <rf_common_desc_rf_rxon>:
2000032c:	0084 4200 2008 0001                         ...B. ..

20000334 <rf_common_desc_rf_tx_dac_off>:
20000334:	2015 4200 3040 0200 0084 4200 3048 0200     . .B@0.....BH0..

20000344 <rf_common_desc_rf_tx_dac_on>:
20000344:	0084 4200 3048 0202                         ...BH0..

2000034c <rf_common_desc_rf_tx_pa_off>:
2000034c:	2015 4200 3048 0500                         . .BH0..

20000354 <rf_common_desc_rf_tx_pa_on>:
20000354:	2015 4200 3048 0101                         . .BH0..

2000035c <rf_common_desc_setfreq>:
2000035c:	1000 4200 2000 0000 0000 4200 2000 0006     ...B. .....B. ..
2000036c:	0000 0000 5008 0001                         .....P..

20000374 <rf_common_desc_tx_carrier>:
20000374:	2098 2000 1008 0007                         . . ....

2000037c <rf_common_desc_tx_end_delay>:
2000037c:	0000 0000 5008 0005                         .....P..

20000384 <g_lp>:
20000384:	2b15 000b                                   .+..

20000388 <rf_common_desc_mdm_txon_ext>:
20000388:	1000 4200 2000 0003 0000 0000 5080 0002     ...B. .......P..
20000398:	1027 4200 3048 8000                         '..BH0..

200003a0 <rf_common_desc_pll_on_3>:
200003a0:	200c 4200 2080 00ff 0000 0000 5000 000a     . .B. .......P..
200003b0:	2004 4200 3040 0400 200c 4200 3040 0100     . .B@0... .B@0..
200003c0:	2018 4200 3040 0100 2018 4200 3040 0101     . .B@0... .B@0..
200003d0:	2018 4200 3040 0200 2018 4200 3040 0202     . .B@0... .B@0..
200003e0:	2018 4200 3040 0200 035c 2000 6008 0000     . .B@0..\.. .`..

200003f0 <rf_common_desc_rfpll_off>:
200003f0:	2018 4200 3040 0100 2000 4200 3040 0100     . .B@0... .B@0..
20000400:	200c 4200 2080 0000 2004 4200 3040 0100     . .B. ... .B@0..
20000410:	2004 4200 3040 0200 2004 4200 3040 fc00     . .B@0... .B@0..
20000420:	2005 4200 3048 0100                         . .BH0..

20000428 <rf_common_desc_rfrx_off>:
20000428:	2008 4200 3040 8080 2009 4200 3040 0702     . .B@0... .B@0..
20000438:	2010 4200 2080 0000 03f0 2000 6008 0000     . .B. ..... .`..

20000448 <rf_common_desc_rfrx_on>:
20000448:	20d2 4200 3040 0f0f 2008 4200 3040 8080     . .B@0... .B@0..
20000458:	2009 4200 3040 0701 2010 4200 2088 01ff     . .B@0... .B. ..

20000468 <rf_common_desc_rftx_off>:
20000468:	0105 4008 3040 1f05 03f0 2000 6008 0000     ...@@0..... .`..

20000478 <rf_common_desc_rftx_on>:
20000478:	2008 4200 3040 3f1e 20d2 4200 3048 0f03     . .B@0.?. .BH0..

20000488 <rf_common_desc_rx_setfreq>:
20000488:	0000 0000 2020 1024 20dc 4200 3040 c080     ....  $.. .B@0..
20000498:	20dd 4200 3040 0701 20dc 4200 3040 3c3c     . .B@0... .B@0<<
200004a8:	20e4 4200 3040 1c0c 20de 4200 3040 0404     . .B@0... .B@0..
200004b8:	2009 4200 3040 7820 2009 4200 3040 8000     . .B@0 x. .B@0..
200004c8:	200a 4200 3040 0702 20dd 4200 3040 0800     . .B@0... .B@0..
200004d8:	20e2 4200 3040 8000 20e3 4200 3040 0300     . .B@0... .B@0..
200004e8:	2000 4200 3040 0101 2004 4200 3040 0101     . .B@0... .B@0..
200004f8:	2004 4200 3040 fcfc 2005 4200 3040 0101     . .B@0... .B@0..
20000508:	201c 4200 3040 1000 03a0 2000 6008 0000     . .B@0..... .`..

20000518 <rf_common_desc_tx_setfreq>:
20000518:	0000 0000 2020 1024 20dc 4200 3040 c000     ....  $.. .B@0..
20000528:	20dd 4200 3040 0700 20dc 4200 3040 3c3c     . .B@0... .B@0<<
20000538:	20e4 4200 3040 1c08 20de 4200 3040 0404     . .B@0... .B@0..
20000548:	2009 4200 3040 7830 2009 4200 3040 8080     . .B@00x. .B@0..
20000558:	200a 4200 3040 0702 0105 4008 3040 1f10     . .B@0.....@@0..
20000568:	20dd 4200 3040 0808 20e2 4200 3040 8080     . .B@0... .B@0..
20000578:	20e3 4200 3040 0303 2000 4200 3040 0101     . .B@0... .B@0..
20000588:	2004 4200 2080 03ff 2015 4200 3040 0606     . .B. ... .B@0..
20000598:	201c 4200 3040 1010 1027 4200 3040 8080     . .B@0..'..B@0..
200005a8:	03a0 2000 6008 0000                         ... .`..

200005b0 <rf_pwr_lvl_map_0>:
200005b0:	100e 101a 101d 1029 102b 102d 1039 103a     ......).+.-.9.:.
200005c0:	103b 103d 184d 1888 1889 188a 188b 188c     ;.=.M...........
200005d0:	188d 18ca 18cb 18cc 18ce 190c 190d 194c     ..............L.
200005e0:	194d 198d 19cd 1a0d 1a4d 1a8d 1acd 1b4d     M.......M.....M.
200005f0:	1bcd 1ccd 1e4d 1fce 1fce 0000               ....M.......

200005fc <rf_pwr_lvl_map_1>:
200005fc:	0080 0082 008a                              ......

20000602 <rf_wb_sat_th>:
20000602:	0070                                        p.

20000604 <rf_2g4_rx_data_length>:
20000604:	0027 0000                                   '...

20000608 <RADIO_DMA_Handler>:
{
20000608:	fd810113          	addi	sp,sp,-40
2000060c:	d206                	sw	ra,36(sp)
2000060e:	d016                	sw	t0,32(sp)
20000610:	ce1a                	sw	t1,28(sp)
20000612:	cc1e                	sw	t2,24(sp)
20000614:	ca2a                	sw	a0,20(sp)
20000616:	c82e                	sw	a1,16(sp)
20000618:	c632                	sw	a2,12(sp)
2000061a:	c436                	sw	a3,8(sp)
2000061c:	c23a                	sw	a4,4(sp)
2000061e:	c03e                	sw	a5,0(sp)
    RF_2G4_RADIO_Handler();
20000620:	11d000ef          	jal	20000f3c <RF_2G4_RADIO_Handler>
}
20000624:	5092                	lw	ra,36(sp)
20000626:	5282                	lw	t0,32(sp)
20000628:	4372                	lw	t1,28(sp)
2000062a:	43e2                	lw	t2,24(sp)
2000062c:	4552                	lw	a0,20(sp)
2000062e:	45c2                	lw	a1,16(sp)
20000630:	4632                	lw	a2,12(sp)
20000632:	46a2                	lw	a3,8(sp)
20000634:	4712                	lw	a4,4(sp)
20000636:	4782                	lw	a5,0(sp)
20000638:	02810113          	addi	sp,sp,40
2000063c:	30200073          	mret

20000640 <GPIO_Handler>:
{
20000640:	fd810113          	addi	sp,sp,-40
20000644:	d206                	sw	ra,36(sp)
20000646:	d016                	sw	t0,32(sp)
20000648:	ce1a                	sw	t1,28(sp)
2000064a:	cc1e                	sw	t2,24(sp)
2000064c:	ca2a                	sw	a0,20(sp)
2000064e:	c82e                	sw	a1,16(sp)
20000650:	c632                	sw	a2,12(sp)
20000652:	c436                	sw	a3,8(sp)
20000654:	c23a                	sw	a4,4(sp)
20000656:	c03e                	sw	a5,0(sp)
	uint32_t status = gpio_get_int_status();
20000658:	f0002097          	auipc	ra,0xf0002
2000065c:	0ec080e7          	jalr	236(ra) # 10002744 <gpio_get_int_status>
    if(status & IR_RECEIVER_PIN) {
20000660:	8909                	andi	a0,a0,2
20000662:	c911                	beqz	a0,20000676 <GPIO_Handler+0x36>
        gpio_int_clear(IR_RECEIVER_PIN);
20000664:	4509                	li	a0,2
20000666:	f0002097          	auipc	ra,0xf0002
2000066a:	0ea080e7          	jalr	234(ra) # 10002750 <gpio_int_clear>
		ir_Intr_Handler();
2000066e:	f0001097          	auipc	ra,0xf0001
20000672:	a8e080e7          	jalr	-1394(ra) # 100010fc <ir_Intr_Handler>
}
20000676:	5092                	lw	ra,36(sp)
20000678:	5282                	lw	t0,32(sp)
2000067a:	4372                	lw	t1,28(sp)
2000067c:	43e2                	lw	t2,24(sp)
2000067e:	4552                	lw	a0,20(sp)
20000680:	45c2                	lw	a1,16(sp)
20000682:	4632                	lw	a2,12(sp)
20000684:	46a2                	lw	a3,8(sp)
20000686:	4712                	lw	a4,4(sp)
20000688:	4782                	lw	a5,0(sp)
2000068a:	02810113          	addi	sp,sp,40
2000068e:	30200073          	mret

20000692 <rf_2g4_rx_handler>:
{
20000692:	1161                	addi	sp,sp,-8
20000694:	c022                	sw	s0,0(sp)
	memcpy(adv_rx_data_buf,rx_data,39);
20000696:	85aa                	mv	a1,a0
{
20000698:	842a                	mv	s0,a0
	memcpy(adv_rx_data_buf,rx_data,39);
2000069a:	20002537          	lui	a0,0x20002
2000069e:	02700613          	li	a2,39
200006a2:	a6c50513          	addi	a0,a0,-1428 # 20001a6c <adv_rx_data_buf>
{
200006a6:	c206                	sw	ra,4(sp)
	memcpy(adv_rx_data_buf,rx_data,39);
200006a8:	f0004097          	auipc	ra,0xf0004
200006ac:	1e0080e7          	jalr	480(ra) # 10004888 <memcpy>
	uint32_t data = rx_data[18] << 24 | rx_data[19] << 16 | rx_data[20] << 8 | rx_data[21];
200006b0:	01244783          	lbu	a5,18(s0) # ffffa012 <__StackTop+0xdfff6012>
200006b4:	01344703          	lbu	a4,19(s0)
200006b8:	01444583          	lbu	a1,20(s0)
200006bc:	07e2                	slli	a5,a5,0x18
200006be:	0742                	slli	a4,a4,0x10
200006c0:	8fd9                	or	a5,a5,a4
200006c2:	01544703          	lbu	a4,21(s0)
}
200006c6:	4402                	lw	s0,0(sp)
200006c8:	4092                	lw	ra,4(sp)
	uint32_t data = rx_data[18] << 24 | rx_data[19] << 16 | rx_data[20] << 8 | rx_data[21];
200006ca:	8fd9                	or	a5,a5,a4
200006cc:	05a2                	slli	a1,a1,0x8
	event_send(EVENT_BLE, data);
200006ce:	8ddd                	or	a1,a1,a5
200006d0:	450d                	li	a0,3
}
200006d2:	0121                	addi	sp,sp,8
	event_send(EVENT_BLE, data);
200006d4:	f0000317          	auipc	t1,0xf0000
200006d8:	e3a30067          	jr	-454(t1) # 1000050e <event_send>

200006dc <flash_page_read>:
static void flash_page_read(int addr, int * data, int len)
{
    int len_word;
    int i;

    *(reg32_t*)(REG_CMD_TYPE) = rd_cmd;
200006dc:	1f0007b7          	lui	a5,0x1f000
200006e0:	4719                	li	a4,6
200006e2:	c398                	sw	a4,0(a5)
    *(reg32_t*)(REG_CMD_CODE) = rd_code;
200006e4:	03b00713          	li	a4,59
200006e8:	c3d8                	sw	a4,4(a5)

    *(reg32_t*)(REG_CMD_ADDR) = addr;
200006ea:	c788                	sw	a0,8(a5)
    *(reg32_t*)(REG_CMD_LEN ) = len; // byte
200006ec:	c7d0                	sw	a2,12(a5)

    *(reg32_t*)(REG_CMD_REQ ) = 1;
200006ee:	4705                	li	a4,1

    len_word = (len >> 2);

    for(i=0;i<len_word;i++)
    {
        data[i] = *(reg32_t*)(REG_CMD_DATA);
200006f0:	1f0006b7          	lui	a3,0x1f000
    *(reg32_t*)(REG_CMD_REQ ) = 1;
200006f4:	cfd8                	sw	a4,28(a5)
    len_word = (len >> 2);
200006f6:	8609                	srai	a2,a2,0x2
    for(i=0;i<len_word;i++)
200006f8:	4781                	li	a5,0
        data[i] = *(reg32_t*)(REG_CMD_DATA);
200006fa:	06c1                	addi	a3,a3,16 # 1f000010 <__etext+0xeffb294>
200006fc:	4288                	lw	a0,0(a3)
200006fe:	00279713          	slli	a4,a5,0x2
20000702:	972e                	add	a4,a4,a1
20000704:	c308                	sw	a0,0(a4)
    for(i=0;i<len_word;i++)
20000706:	0785                	addi	a5,a5,1 # 1f000001 <__etext+0xeffb285>
20000708:	fef61ae3          	bne	a2,a5,200006fc <flash_page_read+0x20>
    }
}
2000070c:	8082                	ret

2000070e <flash_read_less_one_word>:

__RAM_CODE_SECTION
static void flash_read_less_one_word(int addr, int off, char * pbuf, int len)
{
2000070e:	1131                	addi	sp,sp,-20
20000710:	c622                	sw	s0,12(sp)
	char * ptmp = (char *)wdalignbuf;
	flash_page_read(addr, wdalignbuf, 4);
20000712:	20002437          	lui	s0,0x20002
{
20000716:	c22e                	sw	a1,4(sp)
20000718:	c032                	sw	a2,0(sp)
	flash_page_read(addr, wdalignbuf, 4);
2000071a:	edc40593          	addi	a1,s0,-292 # 20001edc <wdalignbuf>
2000071e:	4611                	li	a2,4
{
20000720:	c426                	sw	s1,8(sp)
20000722:	c806                	sw	ra,16(sp)
20000724:	84b6                	mv	s1,a3
	flash_page_read(addr, wdalignbuf, 4);
20000726:	3f5d                	jal	200006dc <flash_page_read>
	for (int i = 0; i < len; i++)
20000728:	4302                	lw	t1,0(sp)
2000072a:	4712                	lw	a4,4(sp)
2000072c:	4781                	li	a5,0
	{
		pbuf[i] = ptmp[off + i];
2000072e:	edc40413          	addi	s0,s0,-292
	for (int i = 0; i < len; i++)
20000732:	0097c763          	blt	a5,s1,20000740 <flash_read_less_one_word+0x32>
	}
}
20000736:	40c2                	lw	ra,16(sp)
20000738:	4432                	lw	s0,12(sp)
2000073a:	44a2                	lw	s1,8(sp)
2000073c:	0151                	addi	sp,sp,20
2000073e:	8082                	ret
		pbuf[i] = ptmp[off + i];
20000740:	00f706b3          	add	a3,a4,a5
20000744:	96a2                	add	a3,a3,s0
20000746:	0006c603          	lbu	a2,0(a3)
2000074a:	00f306b3          	add	a3,t1,a5
	for (int i = 0; i < len; i++)
2000074e:	0785                	addi	a5,a5,1
		pbuf[i] = ptmp[off + i];
20000750:	00c68023          	sb	a2,0(a3)
	for (int i = 0; i < len; i++)
20000754:	bff9                	j	20000732 <flash_read_less_one_word+0x24>

20000756 <flashRead.isra.0>:
 * - Handles unaligned accesses via temporary buffer
 * - Optimized multi-word reads (32/16/4 bytes)
 * - Progressive read size adaptation
 */
__RAM_CODE_SECTION
static int flashRead(char* dst, char *src, int length){
20000756:	fdc10113          	addi	sp,sp,-36
2000075a:	ce22                	sw	s0,28(sp)
2000075c:	cc26                	sw	s1,24(sp)
2000075e:	832e                	mv	t1,a1
	int rm_len;
	int cur_len_bits;
	int dst_addr, src_addr, ua_off, ua_len;

	dst_addr = (int)dst;
	src_addr = (int)src;
20000760:	84ae                	mv	s1,a1
static int flashRead(char* dst, char *src, int length){
20000762:	d006                	sw	ra,32(sp)
	rm_len = length;
	cur_len_bits = 5;
	ua_off = src_addr & 0x3;
20000764:	898d                	andi	a1,a1,3
static int flashRead(char* dst, char *src, int length){
20000766:	87b2                	mv	a5,a2
20000768:	842a                	mv	s0,a0
	ua_len = 4 - ua_off;
	ua_len = (ua_len > rm_len) ? rm_len:ua_len;

	if (ua_off > 0)
2000076a:	c585                	beqz	a1,20000792 <flashRead.isra.0+0x3c>
	ua_len = 4 - ua_off;
2000076c:	4411                	li	s0,4
2000076e:	8c0d                	sub	s0,s0,a1
20000770:	82aa                	mv	t0,a0
	ua_len = (ua_len > rm_len) ? rm_len:ua_len;
20000772:	00865363          	bge	a2,s0,20000778 <flashRead.isra.0+0x22>
20000776:	8432                	mv	s0,a2
	{
		
		src_addr = src_addr & (~0x3);
20000778:	ffc37493          	andi	s1,t1,-4
		flash_read_less_one_word(src_addr, ua_off, dst, ua_len);
2000077c:	86a2                	mv	a3,s0
2000077e:	8616                	mv	a2,t0
20000780:	8526                	mv	a0,s1
20000782:	c23e                	sw	a5,4(sp)
20000784:	c016                	sw	t0,0(sp)
20000786:	3761                	jal	2000070e <flash_read_less_one_word>
		rm_len -= ua_len;
20000788:	4792                	lw	a5,4(sp)
		src_addr += 4;  //word aligned
		dst_addr += ua_len;
2000078a:	4282                	lw	t0,0(sp)
		src_addr += 4;  //word aligned
2000078c:	0491                	addi	s1,s1,4
		rm_len -= ua_len;
2000078e:	8f81                	sub	a5,a5,s0
		dst_addr += ua_len;
20000790:	9416                	add	s0,s0,t0
		{
			cur_len_bits = 4;
		}
		else if (4 == cur_len_bits)
		{
			cur_len_bits = 2;
20000792:	4695                	li	a3,5
	while(rm_len >= 4)
20000794:	460d                	li	a2,3
20000796:	00f64e63          	blt	a2,a5,200007b2 <flashRead.isra.0+0x5c>
			break;
		}
	}
	

	if (rm_len > 0)
2000079a:	08f05b63          	blez	a5,20000830 <flashRead.isra.0+0xda>
	{
		flash_read_less_one_word(src_addr, 0, (char *)dst_addr, rm_len);
2000079e:	8622                	mv	a2,s0
	}

	return 0;
}
200007a0:	4472                	lw	s0,28(sp)
200007a2:	5082                	lw	ra,32(sp)
		flash_read_less_one_word(src_addr, 0, (char *)dst_addr, rm_len);
200007a4:	8526                	mv	a0,s1
}
200007a6:	44e2                	lw	s1,24(sp)
		flash_read_less_one_word(src_addr, 0, (char *)dst_addr, rm_len);
200007a8:	86be                	mv	a3,a5
200007aa:	4581                	li	a1,0
}
200007ac:	02410113          	addi	sp,sp,36
		flash_read_less_one_word(src_addr, 0, (char *)dst_addr, rm_len);
200007b0:	bfb9                	j	2000070e <flash_read_less_one_word>
		int cur_tms = (rm_len >> cur_len_bits);
200007b2:	40d7d733          	sra	a4,a5,a3
200007b6:	c03a                	sw	a4,0(sp)
		for (int i = 0; i < cur_tms; i++)
200007b8:	4301                	li	t1,0
200007ba:	4702                	lw	a4,0(sp)
200007bc:	4605                	li	a2,1
200007be:	00671e63          	bne	a4,t1,200007da <flashRead.isra.0+0x84>
	    rm_len = (rm_len & ((1 << cur_len_bits) - 1));
200007c2:	00d61633          	sll	a2,a2,a3
200007c6:	167d                	addi	a2,a2,-1 # ffff8fff <__StackTop+0xdfff4fff>
		if (5 == cur_len_bits)
200007c8:	4595                	li	a1,5
	    rm_len = (rm_len & ((1 << cur_len_bits) - 1));
200007ca:	8ff1                	and	a5,a5,a2
		if (5 == cur_len_bits)
200007cc:	4611                	li	a2,4
200007ce:	04b68f63          	beq	a3,a1,2000082c <flashRead.isra.0+0xd6>
		else if (4 == cur_len_bits)
200007d2:	fcc694e3          	bne	a3,a2,2000079a <flashRead.isra.0+0x44>
			cur_len_bits = 2;
200007d6:	4689                	li	a3,2
200007d8:	bf75                	j	20000794 <flashRead.isra.0+0x3e>
			if (0 != (cur_dst & 0x3))
200007da:	00347513          	andi	a0,s0,3
			int cur_dst = dst_addr;
200007de:	85a2                	mv	a1,s0
			if (0 != (cur_dst & 0x3))
200007e0:	c509                	beqz	a0,200007ea <flashRead.isra.0+0x94>
				cur_dst = (int)wdalignbuf;
200007e2:	200025b7          	lui	a1,0x20002
200007e6:	edc58593          	addi	a1,a1,-292 # 20001edc <wdalignbuf>
			flash_page_read(src_addr, (int *)cur_dst, (1 << cur_len_bits));
200007ea:	00d61633          	sll	a2,a2,a3
200007ee:	8526                	mv	a0,s1
200007f0:	ca3e                	sw	a5,20(sp)
200007f2:	c81a                	sw	t1,16(sp)
200007f4:	c636                	sw	a3,12(sp)
200007f6:	c432                	sw	a2,8(sp)
200007f8:	c22e                	sw	a1,4(sp)
200007fa:	35cd                	jal	200006dc <flash_page_read>
			src_addr += (1 << cur_len_bits);
200007fc:	4622                	lw	a2,8(sp)
			if (cur_dst != dst_addr)
200007fe:	4592                	lw	a1,4(sp)
20000800:	46b2                	lw	a3,12(sp)
20000802:	4342                	lw	t1,16(sp)
20000804:	47d2                	lw	a5,20(sp)
			src_addr += (1 << cur_len_bits);
20000806:	94b2                	add	s1,s1,a2
			if (cur_dst != dst_addr)
20000808:	00b40f63          	beq	s0,a1,20000826 <flashRead.isra.0+0xd0>
				memcpy((void *)dst_addr, (void *)cur_dst, (1 << cur_len_bits));
2000080c:	8522                	mv	a0,s0
2000080e:	c83e                	sw	a5,16(sp)
20000810:	c61a                	sw	t1,12(sp)
20000812:	c436                	sw	a3,8(sp)
20000814:	c232                	sw	a2,4(sp)
20000816:	f0004097          	auipc	ra,0xf0004
2000081a:	072080e7          	jalr	114(ra) # 10004888 <memcpy>
2000081e:	47c2                	lw	a5,16(sp)
20000820:	4332                	lw	t1,12(sp)
20000822:	46a2                	lw	a3,8(sp)
20000824:	4612                	lw	a2,4(sp)
			dst_addr += (1 << cur_len_bits);
20000826:	9432                	add	s0,s0,a2
		for (int i = 0; i < cur_tms; i++)
20000828:	0305                	addi	t1,t1,1
2000082a:	bf41                	j	200007ba <flashRead.isra.0+0x64>
			cur_len_bits = 4;
2000082c:	86b2                	mv	a3,a2
2000082e:	b79d                	j	20000794 <flashRead.isra.0+0x3e>
}
20000830:	5082                	lw	ra,32(sp)
20000832:	4472                	lw	s0,28(sp)
20000834:	44e2                	lw	s1,24(sp)
20000836:	02410113          	addi	sp,sp,36
2000083a:	8082                	ret

2000083c <flash_read_status>:
    *(reg32_t*)(REG_CMD_TYPE) = CMD_READ;
2000083c:	1f0007b7          	lui	a5,0x1f000
20000840:	4705                	li	a4,1
20000842:	c398                	sw	a4,0(a5)
    *(reg32_t*)(REG_CMD_CODE) = 5;
20000844:	4695                	li	a3,5
20000846:	c3d4                	sw	a3,4(a5)
    *(reg32_t*)(REG_CMD_LEN ) = 1;
20000848:	c7d8                	sw	a4,12(a5)
    *(reg32_t*)(REG_CMD_REQ ) = 1;
2000084a:	cfd8                	sw	a4,28(a5)
    status = *(reg32_t*)(REG_CMD_REQ);
2000084c:	4fc8                	lw	a0,28(a5)
}
2000084e:	8082                	ret

20000850 <flash_lock>:
{
20000850:	1171                	addi	sp,sp,-4
	flash_wp_set(FLASH_WP_PIN,1);
20000852:	4505                	li	a0,1
{
20000854:	c006                	sw	ra,0(sp)
	flash_wp_set(FLASH_WP_PIN,1);
20000856:	f0001097          	auipc	ra,0xf0001
2000085a:	59c080e7          	jalr	1436(ra) # 10001df2 <flash_wp_set.constprop.0>
	ATOMIC_SECTION_BEGIN();
2000085e:	300477f3          	csrrci	a5,mstatus,8
    flash_write_enable();
20000862:	f0001097          	auipc	ra,0xf0001
20000866:	57e080e7          	jalr	1406(ra) # 10001de0 <flash_write_enable>
    *(reg32_t*)(REG_CMD_TYPE) = CMD_WRITE;
2000086a:	1f0007b7          	lui	a5,0x1f000
2000086e:	4709                	li	a4,2
20000870:	c398                	sw	a4,0(a5)
    *(reg32_t*)(REG_CMD_CODE) = 0x01;//write status register
20000872:	4705                	li	a4,1
20000874:	c3d8                	sw	a4,4(a5)
	*(reg32_t*)(REG_CMD_LEN ) = 1; // byte
20000876:	c7d8                	sw	a4,12(a5)
	*(reg32_t*)(REG_CMD_DATA) = 0x9E;
20000878:	09e00693          	li	a3,158
2000087c:	cb94                	sw	a3,16(a5)
	*(reg32_t*)(REG_CMD_REQ ) = 1;
2000087e:	cfd8                	sw	a4,28(a5)
	while(1 == (0x1 & flash_read_status()));
20000880:	3f75                	jal	2000083c <flash_read_status>
20000882:	8905                	andi	a0,a0,1
20000884:	fd75                	bnez	a0,20000880 <flash_lock+0x30>
	ATOMIC_SECTION_END();
20000886:	300467f3          	csrrsi	a5,mstatus,8
}
2000088a:	4082                	lw	ra,0(sp)
2000088c:	0111                	addi	sp,sp,4
	flash_wp_set(FLASH_WP_PIN,0);
2000088e:	f0001317          	auipc	t1,0xf0001
20000892:	56430067          	jr	1380(t1) # 10001df2 <flash_wp_set.constprop.0>

20000896 <flash_unlock>:
{
20000896:	1171                	addi	sp,sp,-4
	flash_wp_set(FLASH_WP_PIN,1);
20000898:	4505                	li	a0,1
{
2000089a:	c006                	sw	ra,0(sp)
	flash_wp_set(FLASH_WP_PIN,1);
2000089c:	f0001097          	auipc	ra,0xf0001
200008a0:	556080e7          	jalr	1366(ra) # 10001df2 <flash_wp_set.constprop.0>
	ATOMIC_SECTION_BEGIN();
200008a4:	300477f3          	csrrci	a5,mstatus,8
    flash_write_enable();
200008a8:	f0001097          	auipc	ra,0xf0001
200008ac:	538080e7          	jalr	1336(ra) # 10001de0 <flash_write_enable>
    *(reg32_t*)(REG_CMD_TYPE) = CMD_WRITE;
200008b0:	1f0007b7          	lui	a5,0x1f000
200008b4:	4689                	li	a3,2
200008b6:	c394                	sw	a3,0(a5)
    *(reg32_t*)(REG_CMD_CODE) = 0x01;//write status register
200008b8:	4705                	li	a4,1
200008ba:	c3d8                	sw	a4,4(a5)
	*(reg32_t*)(REG_CMD_LEN ) = 1; // byte
200008bc:	c7d8                	sw	a4,12(a5)
	*(reg32_t*)(REG_CMD_DATA) = 0x02;
200008be:	cb94                	sw	a3,16(a5)
	*(reg32_t*)(REG_CMD_REQ ) = 1;
200008c0:	cfd8                	sw	a4,28(a5)
	while(1 == (0x1 & flash_read_status()));
200008c2:	3fad                	jal	2000083c <flash_read_status>
200008c4:	8905                	andi	a0,a0,1
200008c6:	fd75                	bnez	a0,200008c2 <flash_unlock+0x2c>
	ATOMIC_SECTION_END();
200008c8:	300467f3          	csrrsi	a5,mstatus,8
}
200008cc:	4082                	lw	ra,0(sp)
200008ce:	0111                	addi	sp,sp,4
	flash_wp_set(FLASH_WP_PIN,0);
200008d0:	f0001317          	auipc	t1,0xf0001
200008d4:	52230067          	jr	1314(t1) # 10001df2 <flash_wp_set.constprop.0>

200008d8 <flash_lock_memory_region>:
{
200008d8:	1161                	addi	sp,sp,-8
200008da:	c022                	sw	s0,0(sp)
200008dc:	842a                	mv	s0,a0
	flash_wp_set(FLASH_WP_PIN,1);
200008de:	4505                	li	a0,1
{
200008e0:	c206                	sw	ra,4(sp)
	flash_wp_set(FLASH_WP_PIN,1);
200008e2:	f0001097          	auipc	ra,0xf0001
200008e6:	510080e7          	jalr	1296(ra) # 10001df2 <flash_wp_set.constprop.0>
	ATOMIC_SECTION_BEGIN();
200008ea:	300477f3          	csrrci	a5,mstatus,8
    flash_write_enable();
200008ee:	f0001097          	auipc	ra,0xf0001
200008f2:	4f2080e7          	jalr	1266(ra) # 10001de0 <flash_write_enable>
    *(reg32_t*)(REG_CMD_TYPE) = CMD_WRITE;
200008f6:	1f0007b7          	lui	a5,0x1f000
200008fa:	4709                	li	a4,2
200008fc:	c398                	sw	a4,0(a5)
	*(reg32_t*)(REG_CMD_DATA) = (0x82|((region & 0x7)<<2));
200008fe:	040a                	slli	s0,s0,0x2
    *(reg32_t*)(REG_CMD_CODE) = 0x01;//write status register
20000900:	4705                	li	a4,1
20000902:	c3d8                	sw	a4,4(a5)
	*(reg32_t*)(REG_CMD_DATA) = (0x82|((region & 0x7)<<2));
20000904:	8871                	andi	s0,s0,28
	*(reg32_t*)(REG_CMD_LEN ) = 1; // byte
20000906:	c7d8                	sw	a4,12(a5)
	*(reg32_t*)(REG_CMD_DATA) = (0x82|((region & 0x7)<<2));
20000908:	08246413          	ori	s0,s0,130
2000090c:	cb80                	sw	s0,16(a5)
	*(reg32_t*)(REG_CMD_REQ ) = 1;
2000090e:	cfd8                	sw	a4,28(a5)
	while(1 == (0x1 & flash_read_status()));
20000910:	3735                	jal	2000083c <flash_read_status>
20000912:	8905                	andi	a0,a0,1
20000914:	fd75                	bnez	a0,20000910 <flash_lock_memory_region+0x38>
	ATOMIC_SECTION_END();
20000916:	300467f3          	csrrsi	a5,mstatus,8
}
2000091a:	4402                	lw	s0,0(sp)
2000091c:	4092                	lw	ra,4(sp)
2000091e:	0121                	addi	sp,sp,8
	flash_wp_set(FLASH_WP_PIN,0);
20000920:	f0001317          	auipc	t1,0xf0001
20000924:	4d230067          	jr	1234(t1) # 10001df2 <flash_wp_set.constprop.0>

20000928 <flash_sector_erase>:
{
20000928:	1161                	addi	sp,sp,-8
2000092a:	c022                	sw	s0,0(sp)
2000092c:	c206                	sw	ra,4(sp)
2000092e:	842a                	mv	s0,a0
	ATOMIC_SECTION_BEGIN();
20000930:	300477f3          	csrrci	a5,mstatus,8
    flash_write_enable();
20000934:	f0001097          	auipc	ra,0xf0001
20000938:	4ac080e7          	jalr	1196(ra) # 10001de0 <flash_write_enable>
    *(reg32_t*)(REG_CMD_TYPE) = CMD_ADDR;
2000093c:	1f0007b7          	lui	a5,0x1f000
20000940:	470d                	li	a4,3
20000942:	c398                	sw	a4,0(a5)
    *(reg32_t*)(REG_CMD_CODE) = 0x20;
20000944:	02000713          	li	a4,32
20000948:	c3d8                	sw	a4,4(a5)
    *(reg32_t*)(REG_CMD_ADDR) = addr;
2000094a:	c780                	sw	s0,8(a5)
    *(reg32_t*)(REG_CMD_REQ ) = 1;
2000094c:	4705                	li	a4,1
2000094e:	cfd8                	sw	a4,28(a5)
    while(1 == (0x1 & flash_read_status())){}
20000950:	35f5                	jal	2000083c <flash_read_status>
20000952:	8905                	andi	a0,a0,1
20000954:	fd75                	bnez	a0,20000950 <flash_sector_erase+0x28>
	ATOMIC_SECTION_END();
20000956:	300467f3          	csrrsi	a5,mstatus,8
}
2000095a:	4092                	lw	ra,4(sp)
2000095c:	4402                	lw	s0,0(sp)
2000095e:	0121                	addi	sp,sp,8
20000960:	8082                	ret

20000962 <flash_block_erase>:
{
20000962:	1161                	addi	sp,sp,-8
20000964:	c022                	sw	s0,0(sp)
20000966:	c206                	sw	ra,4(sp)
20000968:	842a                	mv	s0,a0
	ATOMIC_SECTION_BEGIN();
2000096a:	300477f3          	csrrci	a5,mstatus,8
    flash_write_enable();
2000096e:	f0001097          	auipc	ra,0xf0001
20000972:	472080e7          	jalr	1138(ra) # 10001de0 <flash_write_enable>
    *(reg32_t*)(REG_CMD_TYPE) = CMD_ADDR;
20000976:	1f0007b7          	lui	a5,0x1f000
2000097a:	470d                	li	a4,3
2000097c:	c398                	sw	a4,0(a5)
    *(reg32_t*)(REG_CMD_CODE) = 0x52;
2000097e:	05200713          	li	a4,82
20000982:	c3d8                	sw	a4,4(a5)
    *(reg32_t*)(REG_CMD_ADDR) = addr;
20000984:	c780                	sw	s0,8(a5)
    *(reg32_t*)(REG_CMD_REQ ) = 1;
20000986:	4705                	li	a4,1
20000988:	cfd8                	sw	a4,28(a5)
    while(1 == (0x1 & flash_read_status())){}
2000098a:	3d4d                	jal	2000083c <flash_read_status>
2000098c:	8905                	andi	a0,a0,1
2000098e:	fd75                	bnez	a0,2000098a <flash_block_erase+0x28>
	ATOMIC_SECTION_END();
20000990:	300467f3          	csrrsi	a5,mstatus,8
}
20000994:	4092                	lw	ra,4(sp)
20000996:	4402                	lw	s0,0(sp)
20000998:	0121                	addi	sp,sp,8
2000099a:	8082                	ret

2000099c <flash_block64k_erase>:
{
2000099c:	1161                	addi	sp,sp,-8
2000099e:	c022                	sw	s0,0(sp)
200009a0:	c206                	sw	ra,4(sp)
200009a2:	842a                	mv	s0,a0
	ATOMIC_SECTION_BEGIN();
200009a4:	300477f3          	csrrci	a5,mstatus,8
    flash_write_enable();
200009a8:	f0001097          	auipc	ra,0xf0001
200009ac:	438080e7          	jalr	1080(ra) # 10001de0 <flash_write_enable>
    *(reg32_t*)(REG_CMD_TYPE) = CMD_ADDR;
200009b0:	1f0007b7          	lui	a5,0x1f000
200009b4:	470d                	li	a4,3
200009b6:	c398                	sw	a4,0(a5)
    *(reg32_t*)(REG_CMD_CODE) = 0xD8;
200009b8:	0d800713          	li	a4,216
200009bc:	c3d8                	sw	a4,4(a5)
    *(reg32_t*)(REG_CMD_ADDR) = addr;
200009be:	c780                	sw	s0,8(a5)
    *(reg32_t*)(REG_CMD_REQ ) = 1;
200009c0:	4705                	li	a4,1
200009c2:	cfd8                	sw	a4,28(a5)
    while(1 == (0x1 & flash_read_status())){}
200009c4:	3da5                	jal	2000083c <flash_read_status>
200009c6:	8905                	andi	a0,a0,1
200009c8:	fd75                	bnez	a0,200009c4 <flash_block64k_erase+0x28>
	ATOMIC_SECTION_END();
200009ca:	300467f3          	csrrsi	a5,mstatus,8
}
200009ce:	4092                	lw	ra,4(sp)
200009d0:	4402                	lw	s0,0(sp)
200009d2:	0121                	addi	sp,sp,8
200009d4:	8082                	ret

200009d6 <flash_chip_erase>:
{
200009d6:	1171                	addi	sp,sp,-4
200009d8:	c006                	sw	ra,0(sp)
	ATOMIC_SECTION_BEGIN();
200009da:	300477f3          	csrrci	a5,mstatus,8
    flash_write_enable();
200009de:	f0001097          	auipc	ra,0xf0001
200009e2:	402080e7          	jalr	1026(ra) # 10001de0 <flash_write_enable>
    *(reg32_t*)(REG_CMD_TYPE) = CMD_ONLY;
200009e6:	1f0007b7          	lui	a5,0x1f000
200009ea:	0007a023          	sw	zero,0(a5) # 1f000000 <__etext+0xeffb284>
    *(reg32_t*)(REG_CMD_CODE) = 0xC7;
200009ee:	0c700713          	li	a4,199
200009f2:	c3d8                	sw	a4,4(a5)
    *(reg32_t*)(REG_CMD_REQ ) = 1;
200009f4:	4705                	li	a4,1
200009f6:	cfd8                	sw	a4,28(a5)
    while(1 == (0x1 & flash_read_status())){}
200009f8:	3591                	jal	2000083c <flash_read_status>
200009fa:	8905                	andi	a0,a0,1
200009fc:	fd75                	bnez	a0,200009f8 <flash_chip_erase+0x22>
	ATOMIC_SECTION_END();
200009fe:	300467f3          	csrrsi	a5,mstatus,8
}
20000a02:	4082                	lw	ra,0(sp)
20000a04:	0111                	addi	sp,sp,4
20000a06:	8082                	ret

20000a08 <flash_page_erase>:
{
20000a08:	1161                	addi	sp,sp,-8
20000a0a:	c022                	sw	s0,0(sp)
20000a0c:	c206                	sw	ra,4(sp)
20000a0e:	842a                	mv	s0,a0
	ATOMIC_SECTION_BEGIN();
20000a10:	300477f3          	csrrci	a5,mstatus,8
    flash_write_enable();
20000a14:	f0001097          	auipc	ra,0xf0001
20000a18:	3cc080e7          	jalr	972(ra) # 10001de0 <flash_write_enable>
    *(reg32_t*)(REG_CMD_TYPE) = CMD_ADDR;
20000a1c:	1f0007b7          	lui	a5,0x1f000
20000a20:	470d                	li	a4,3
20000a22:	c398                	sw	a4,0(a5)
    *(reg32_t*)(REG_CMD_CODE) = 0x81;
20000a24:	08100713          	li	a4,129
20000a28:	c3d8                	sw	a4,4(a5)
    *(reg32_t*)(REG_CMD_ADDR) = addr;
20000a2a:	c780                	sw	s0,8(a5)
    *(reg32_t*)(REG_CMD_REQ ) = 1;
20000a2c:	4705                	li	a4,1
20000a2e:	cfd8                	sw	a4,28(a5)
    while(1 == (0x1 & flash_read_status())){}
20000a30:	3531                	jal	2000083c <flash_read_status>
20000a32:	8905                	andi	a0,a0,1
20000a34:	fd75                	bnez	a0,20000a30 <flash_page_erase+0x28>
	ATOMIC_SECTION_END();
20000a36:	300467f3          	csrrsi	a5,mstatus,8
}
20000a3a:	4092                	lw	ra,4(sp)
20000a3c:	4402                	lw	s0,0(sp)
20000a3e:	0121                	addi	sp,sp,8
20000a40:	8082                	ret

20000a42 <flash_page_program>:
 * 3. Write data to flash buffer
 * 4. Wait for completion
 */
__FLASH_RAM_CODE_SECTION
void flash_page_program(int addr, int * data, int len)
{
20000a42:	1141                	addi	sp,sp,-16
20000a44:	c422                	sw	s0,8(sp)
20000a46:	c226                	sw	s1,4(sp)
20000a48:	c606                	sw	ra,12(sp)
20000a4a:	c02a                	sw	a0,0(sp)
20000a4c:	84ae                	mv	s1,a1
20000a4e:	8432                	mv	s0,a2
    int len_word;
    int i;

	ATOMIC_SECTION_BEGIN();
20000a50:	300477f3          	csrrci	a5,mstatus,8

    flash_write_enable();
20000a54:	f0001097          	auipc	ra,0xf0001
20000a58:	38c080e7          	jalr	908(ra) # 10001de0 <flash_write_enable>

    *(reg32_t*)(REG_CMD_TYPE) = wt_cmd;
20000a5c:	1f0007b7          	lui	a5,0x1f000
    *(reg32_t*)(REG_CMD_CODE) = wt_code;

    *(reg32_t*)(REG_CMD_ADDR) = addr;
20000a60:	4502                	lw	a0,0(sp)
    *(reg32_t*)(REG_CMD_TYPE) = wt_cmd;
20000a62:	4715                	li	a4,5
20000a64:	c398                	sw	a4,0(a5)
    *(reg32_t*)(REG_CMD_CODE) = wt_code;
20000a66:	4709                	li	a4,2
20000a68:	c3d8                	sw	a4,4(a5)
    *(reg32_t*)(REG_CMD_ADDR) = addr;
20000a6a:	c788                	sw	a0,8(a5)

    len_word = (len >> 2);

    for(i=0;i<len_word;i++)
    {
        *(volatile reg32_t*)(REG_CMD_DATA) = data[i];
20000a6c:	1f000737          	lui	a4,0x1f000
    *(reg32_t*)(REG_CMD_LEN ) = len; // byte
20000a70:	c7c0                	sw	s0,12(a5)
        *(volatile reg32_t*)(REG_CMD_DATA) = data[i];
20000a72:	0741                	addi	a4,a4,16 # 1f000010 <__etext+0xeffb294>
    len_word = (len >> 2);
20000a74:	8409                	srai	s0,s0,0x2
    for(i=0;i<len_word;i++)
20000a76:	4781                	li	a5,0
20000a78:	0287c063          	blt	a5,s0,20000a98 <flash_page_program+0x56>
    }

    *(reg32_t*)(REG_CMD_REQ) = 1;
20000a7c:	1f0007b7          	lui	a5,0x1f000
20000a80:	4705                	li	a4,1
20000a82:	cfd8                	sw	a4,28(a5)

    while(1 == (0x1 & flash_read_status())){}
20000a84:	3b65                	jal	2000083c <flash_read_status>
20000a86:	8905                	andi	a0,a0,1
20000a88:	fd75                	bnez	a0,20000a84 <flash_page_program+0x42>

	ATOMIC_SECTION_END();
20000a8a:	300467f3          	csrrsi	a5,mstatus,8
	
}
20000a8e:	40b2                	lw	ra,12(sp)
20000a90:	4422                	lw	s0,8(sp)
20000a92:	4492                	lw	s1,4(sp)
20000a94:	0141                	addi	sp,sp,16
20000a96:	8082                	ret
        *(volatile reg32_t*)(REG_CMD_DATA) = data[i];
20000a98:	00279693          	slli	a3,a5,0x2
20000a9c:	96a6                	add	a3,a3,s1
20000a9e:	4294                	lw	a3,0(a3)
    for(i=0;i<len_word;i++)
20000aa0:	0785                	addi	a5,a5,1 # 1f000001 <__etext+0xeffb285>
        *(volatile reg32_t*)(REG_CMD_DATA) = data[i];
20000aa2:	c314                	sw	a3,0(a4)
    for(i=0;i<len_word;i++)
20000aa4:	bfd1                	j	20000a78 <flash_page_program+0x36>

20000aa6 <flash_write_less_one_word>:

__RAM_CODE_SECTION
static void flash_write_less_one_word(int addr, int off, char * pdata, int len)
{
20000aa6:	1121                	addi	sp,sp,-24
20000aa8:	c626                	sw	s1,12(sp)
	char * ptmp = (char *)wdalignbuf;
	flash_page_read(addr, wdalignbuf, 4);
20000aaa:	200024b7          	lui	s1,0x20002
{
20000aae:	c822                	sw	s0,16(sp)
20000ab0:	c432                	sw	a2,8(sp)
20000ab2:	842e                	mv	s0,a1
	flash_page_read(addr, wdalignbuf, 4);
20000ab4:	4611                	li	a2,4
20000ab6:	edc48593          	addi	a1,s1,-292 # 20001edc <wdalignbuf>
{
20000aba:	c236                	sw	a3,4(sp)
20000abc:	ca06                	sw	ra,20(sp)
20000abe:	c02a                	sw	a0,0(sp)
	flash_page_read(addr, wdalignbuf, 4);
20000ac0:	3931                	jal	200006dc <flash_page_read>

	for (int i = 0; i < len; i++)
20000ac2:	4692                	lw	a3,4(sp)
20000ac4:	4322                	lw	t1,8(sp)
20000ac6:	4781                	li	a5,0
	{
		ptmp[off + i] = pdata[i];
20000ac8:	edc48593          	addi	a1,s1,-292
	for (int i = 0; i < len; i++)
20000acc:	00d7cb63          	blt	a5,a3,20000ae2 <flash_write_less_one_word+0x3c>
	}

	flash_page_program(addr, wdalignbuf, 4);
}
20000ad0:	4442                	lw	s0,16(sp)
	flash_page_program(addr, wdalignbuf, 4);
20000ad2:	4502                	lw	a0,0(sp)
}
20000ad4:	40d2                	lw	ra,20(sp)
	flash_page_program(addr, wdalignbuf, 4);
20000ad6:	edc48593          	addi	a1,s1,-292
}
20000ada:	44b2                	lw	s1,12(sp)
	flash_page_program(addr, wdalignbuf, 4);
20000adc:	4611                	li	a2,4
}
20000ade:	0161                	addi	sp,sp,24
	flash_page_program(addr, wdalignbuf, 4);
20000ae0:	b78d                	j	20000a42 <flash_page_program>
		ptmp[off + i] = pdata[i];
20000ae2:	00f30633          	add	a2,t1,a5
20000ae6:	00064503          	lbu	a0,0(a2)
20000aea:	00f40633          	add	a2,s0,a5
20000aee:	962e                	add	a2,a2,a1
20000af0:	00a60023          	sb	a0,0(a2)
	for (int i = 0; i < len; i++)
20000af4:	0785                	addi	a5,a5,1
20000af6:	bfd9                	j	20000acc <flash_write_less_one_word+0x26>

20000af8 <flashProgram.isra.0>:

__RAM_CODE_SECTION
static int flashProgram(char* dst, char *src, int length)
20000af8:	1101                	addi	sp,sp,-32
20000afa:	cc22                	sw	s0,24(sp)
20000afc:	ca26                	sw	s1,20(sp)
20000afe:	872e                	mv	a4,a1
	int dst_addr, src_addr, ua_off, ua_len;

	cur_len_bits = 5;
	rm_len = length;
	dst_addr = (int)dst;
	src_addr = (int)src;
20000b00:	842e                	mv	s0,a1
static int flashProgram(char* dst, char *src, int length)
20000b02:	ce06                	sw	ra,28(sp)
	ua_off = dst_addr & 0x3;
20000b04:	00357593          	andi	a1,a0,3
static int flashProgram(char* dst, char *src, int length)
20000b08:	84b2                	mv	s1,a2
	ua_len = 4 - ua_off;
	ua_len = (ua_len > rm_len) ? rm_len:ua_len;

	if (ua_off > 0)
20000b0a:	832a                	mv	t1,a0
20000b0c:	c19d                	beqz	a1,20000b32 <flashProgram.isra.0+0x3a>
	ua_len = 4 - ua_off;
20000b0e:	4791                	li	a5,4
20000b10:	40b78433          	sub	s0,a5,a1
	ua_len = (ua_len > rm_len) ? rm_len:ua_len;
20000b14:	00865363          	bge	a2,s0,20000b1a <flashProgram.isra.0+0x22>
20000b18:	8432                	mv	s0,a2
	{
		dst_addr = dst_addr & (~0x3);
20000b1a:	9971                	andi	a0,a0,-4
		flash_write_less_one_word(dst_addr, ua_off, src, ua_len);
20000b1c:	86a2                	mv	a3,s0
20000b1e:	863a                	mv	a2,a4
20000b20:	c23a                	sw	a4,4(sp)
20000b22:	c02a                	sw	a0,0(sp)
20000b24:	3749                	jal	20000aa6 <flash_write_less_one_word>
		rm_len -= ua_len;
		dst_addr += 4; //word aligned
20000b26:	4502                	lw	a0,0(sp)
		src_addr += ua_len;
20000b28:	4712                	lw	a4,4(sp)
		rm_len -= ua_len;
20000b2a:	8c81                	sub	s1,s1,s0
		dst_addr += 4; //word aligned
20000b2c:	00450313          	addi	t1,a0,4
		src_addr += ua_len;
20000b30:	943a                	add	s0,s0,a4
	}

	while(rm_len >= 4)
	{
		int cur_tms = (rm_len >> cur_len_bits);
		for (int i = 0; i < cur_tms; i++)
20000b32:	c002                	sw	zero,0(sp)
20000b34:	4615                	li	a2,5
	while(rm_len >= 4)
20000b36:	468d                	li	a3,3
20000b38:	0296d663          	bge	a3,s1,20000b64 <flashProgram.isra.0+0x6c>
		int cur_tms = (rm_len >> cur_len_bits);
20000b3c:	40c4d7b3          	sra	a5,s1,a2
		{
			int cur_src = src_addr;
			if (0 != (cur_src & 0x3))
			{//not word aligned
				memcpy(wdalignbuf, (void *)src_addr, (1 << cur_len_bits));
20000b40:	4685                	li	a3,1
		int cur_tms = (rm_len >> cur_len_bits);
20000b42:	c23e                	sw	a5,4(sp)
				memcpy(wdalignbuf, (void *)src_addr, (1 << cur_len_bits));
20000b44:	00c69633          	sll	a2,a3,a2
		for (int i = 0; i < cur_tms; i++)
20000b48:	4281                	li	t0,0
20000b4a:	4792                	lw	a5,4(sp)
20000b4c:	02579763          	bne	a5,t0,20000b7a <flashProgram.isra.0+0x82>
			flash_page_program(dst_addr, (int *)cur_src, (1 << cur_len_bits));

			src_addr += (1 << cur_len_bits);
			dst_addr += (1 << cur_len_bits);
		}
	    rm_len = (rm_len & ((1 << cur_len_bits) - 1));
20000b50:	4782                	lw	a5,0(sp)
20000b52:	167d                	addi	a2,a2,-1
20000b54:	8cf1                	and	s1,s1,a2
		if (5 == cur_len_bits)
20000b56:	00178693          	addi	a3,a5,1
20000b5a:	4785                	li	a5,1
		{
			cur_len_bits = 2;
20000b5c:	4609                	li	a2,2
20000b5e:	c03e                	sw	a5,0(sp)
		if (5 == cur_len_bits)
20000b60:	fcc69be3          	bne	a3,a2,20000b36 <flashProgram.isra.0+0x3e>
		{
			break;
		}
	}

	if (rm_len > 0)
20000b64:	04905b63          	blez	s1,20000bba <flashProgram.isra.0+0xc2>
	{
		flash_write_less_one_word(dst_addr, 0, (char *)src_addr, rm_len);
20000b68:	8622                	mv	a2,s0
	}

	return 0;
}
20000b6a:	4462                	lw	s0,24(sp)
20000b6c:	40f2                	lw	ra,28(sp)
		flash_write_less_one_word(dst_addr, 0, (char *)src_addr, rm_len);
20000b6e:	86a6                	mv	a3,s1
}
20000b70:	44d2                	lw	s1,20(sp)
		flash_write_less_one_word(dst_addr, 0, (char *)src_addr, rm_len);
20000b72:	4581                	li	a1,0
20000b74:	851a                	mv	a0,t1
}
20000b76:	6105                	addi	sp,sp,32
		flash_write_less_one_word(dst_addr, 0, (char *)src_addr, rm_len);
20000b78:	b73d                	j	20000aa6 <flash_write_less_one_word>
			if (0 != (cur_src & 0x3))
20000b7a:	00347693          	andi	a3,s0,3
			int cur_src = src_addr;
20000b7e:	85a2                	mv	a1,s0
			if (0 != (cur_src & 0x3))
20000b80:	c28d                	beqz	a3,20000ba2 <flashProgram.isra.0+0xaa>
				memcpy(wdalignbuf, (void *)src_addr, (1 << cur_len_bits));
20000b82:	200026b7          	lui	a3,0x20002
20000b86:	edc68693          	addi	a3,a3,-292 # 20001edc <wdalignbuf>
20000b8a:	8536                	mv	a0,a3
20000b8c:	c816                	sw	t0,16(sp)
20000b8e:	c61a                	sw	t1,12(sp)
20000b90:	c432                	sw	a2,8(sp)
20000b92:	f0004097          	auipc	ra,0xf0004
20000b96:	cf6080e7          	jalr	-778(ra) # 10004888 <memcpy>
				cur_src = (int)wdalignbuf;
20000b9a:	42c2                	lw	t0,16(sp)
20000b9c:	4332                	lw	t1,12(sp)
20000b9e:	4622                	lw	a2,8(sp)
20000ba0:	85aa                	mv	a1,a0
			flash_page_program(dst_addr, (int *)cur_src, (1 << cur_len_bits));
20000ba2:	851a                	mv	a0,t1
20000ba4:	c816                	sw	t0,16(sp)
20000ba6:	c632                	sw	a2,12(sp)
20000ba8:	c41a                	sw	t1,8(sp)
20000baa:	3d61                	jal	20000a42 <flash_page_program>
			src_addr += (1 << cur_len_bits);
20000bac:	4632                	lw	a2,12(sp)
			dst_addr += (1 << cur_len_bits);
20000bae:	4322                	lw	t1,8(sp)
		for (int i = 0; i < cur_tms; i++)
20000bb0:	42c2                	lw	t0,16(sp)
			src_addr += (1 << cur_len_bits);
20000bb2:	9432                	add	s0,s0,a2
			dst_addr += (1 << cur_len_bits);
20000bb4:	9332                	add	t1,t1,a2
		for (int i = 0; i < cur_tms; i++)
20000bb6:	0285                	addi	t0,t0,1
20000bb8:	bf49                	j	20000b4a <flashProgram.isra.0+0x52>
}
20000bba:	40f2                	lw	ra,28(sp)
20000bbc:	4462                	lw	s0,24(sp)
20000bbe:	44d2                	lw	s1,20(sp)
20000bc0:	6105                	addi	sp,sp,32
20000bc2:	8082                	ret

20000bc4 <flash_erase_base>:
void flash_erase_base(char *dst, int length
                            #ifdef FLASH_HAS_PE
                            , uint8_t pe_flag
                            #endif
                            )
{
20000bc4:	1131                	addi	sp,sp,-20
20000bc6:	c622                	sw	s0,12(sp)
20000bc8:	c426                	sw	s1,8(sp)
20000bca:	c806                	sw	ra,16(sp)
20000bcc:	c02e                	sw	a1,0(sp)
20000bce:	84b2                	mv	s1,a2
    int cur_addr = (int)dst;
    int len_pages = length;

    for (int i = 0; i < len_pages; i++)
20000bd0:	4401                	li	s0,0
20000bd2:	4782                	lw	a5,0(sp)
20000bd4:	00f44763          	blt	s0,a5,20000be2 <flash_erase_base+0x1e>
            flash_page_erase(cur_addr);
            cur_addr += FLASH_PAGE_SIZE;
        }
        #endif
    }
}
20000bd8:	40c2                	lw	ra,16(sp)
20000bda:	4432                	lw	s0,12(sp)
20000bdc:	44a2                	lw	s1,8(sp)
20000bde:	0151                	addi	sp,sp,20
20000be0:	8082                	ret
            flash_sector_erase(cur_addr);
20000be2:	c22a                	sw	a0,4(sp)
        if (!pe_flag) {
20000be4:	e499                	bnez	s1,20000bf2 <flash_erase_base+0x2e>
            flash_sector_erase(cur_addr);
20000be6:	3389                	jal	20000928 <flash_sector_erase>
            cur_addr += FLASH_SECTOR_SIZE;
20000be8:	4512                	lw	a0,4(sp)
20000bea:	6705                	lui	a4,0x1
20000bec:	953a                	add	a0,a0,a4
    for (int i = 0; i < len_pages; i++)
20000bee:	0405                	addi	s0,s0,1
20000bf0:	b7cd                	j	20000bd2 <flash_erase_base+0xe>
            flash_page_erase(cur_addr);
20000bf2:	3d19                	jal	20000a08 <flash_page_erase>
            cur_addr += FLASH_PAGE_SIZE;
20000bf4:	4512                	lw	a0,4(sp)
20000bf6:	10050513          	addi	a0,a0,256
20000bfa:	bfd5                	j	20000bee <flash_erase_base+0x2a>

20000bfc <flash_erase>:

__RAM_CODE_SECTION
void flash_erase(uint32_t addr)
{
	#ifndef FAKE_FLASH
	flash_erase_base((char *)addr, 1
20000bfc:	4605                	li	a2,1
20000bfe:	85b2                	mv	a1,a2
20000c00:	b7d1                	j	20000bc4 <flash_erase_base>

20000c02 <flash_read>:
	#endif
}

__RAM_CODE_SECTION
void flash_read(uint32_t addr, uint8_t * buf, uint32_t len)
{
20000c02:	87ae                	mv	a5,a1
	#ifndef FAKE_FLASH
	flashRead((char *)buf, (char *)addr, len);
20000c04:	85aa                	mv	a1,a0
20000c06:	853e                	mv	a0,a5
20000c08:	b6b9                	j	20000756 <flashRead.isra.0>

20000c0a <flash_write>:

__RAM_CODE_SECTION
void flash_write(uint32_t addr, uint8_t * buf, uint32_t len)
{
	#ifndef FAKE_FLASH
	flashProgram((char *)addr, (char *)buf,  len);
20000c0a:	b5fd                	j	20000af8 <flashProgram.isra.0>

20000c0c <flash_overwrite>:
 * @warning Temporary buffer uses stack space - ensure adequate stack size
 */
__RAM_CODE_SECTION void flash_overwrite(uint32_t addr, uint8_t * buf, uint32_t len)
{
	uint32_t pg_s_idx = (addr >> FLASH_PS_BITS);
	uint32_t pg_e_idx = ((addr + len + FLASH_PS - 1) >> FLASH_PS_BITS);
20000c0c:	0ff60793          	addi	a5,a2,255
{
20000c10:	ed410113          	addi	sp,sp,-300
	uint32_t pg_e_idx = ((addr + len + FLASH_PS - 1) >> FLASH_PS_BITS);
20000c14:	97aa                	add	a5,a5,a0
{
20000c16:	12812223          	sw	s0,292(sp)
20000c1a:	12112423          	sw	ra,296(sp)
20000c1e:	12912023          	sw	s1,288(sp)
20000c22:	c42e                	sw	a1,8(sp)
	uint32_t pg_s_idx = (addr >> FLASH_PS_BITS);
20000c24:	00855693          	srli	a3,a0,0x8
	uint32_t pg_e_idx = ((addr + len + FLASH_PS - 1) >> FLASH_PS_BITS);
20000c28:	83a1                	srli	a5,a5,0x8
	uint32_t addr_st = (pg_s_idx << FLASH_PS_BITS);
	uint8_t  first_o = addr - addr_st;

	uint8_t  tmp_buf[FLASH_PS]; //!!!!!!!!STACK MAYBE OVERFLOW

	if (pg_s_idx == pg_e_idx) last_l = 0;
20000c2a:	c002                	sw	zero,0(sp)
	uint32_t addr_st = (pg_s_idx << FLASH_PS_BITS);
20000c2c:	f0057413          	andi	s0,a0,-256
	if (pg_s_idx == pg_e_idx) last_l = 0;
20000c30:	00f68763          	beq	a3,a5,20000c3e <flash_overwrite+0x32>
	uint8_t  last_l   = (addr + len) & (FLASH_PS - 1);
20000c34:	00c50733          	add	a4,a0,a2
20000c38:	0ff77713          	zext.b	a4,a4
20000c3c:	c03a                	sw	a4,0(sp)

	uint32_t cp_l = len > (FLASH_PS - first_o)?(FLASH_PS - first_o) : len;
20000c3e:	0ff57713          	zext.b	a4,a0
20000c42:	10000593          	li	a1,256
20000c46:	40e584b3          	sub	s1,a1,a4
20000c4a:	00967363          	bgeu	a2,s1,20000c50 <flash_overwrite+0x44>
20000c4e:	84b2                	mv	s1,a2
	flashRead((char *)addr_st, (char *)tmp_buf, FLASH_PS);
20000c50:	10000613          	li	a2,256
20000c54:	100c                	addi	a1,sp,32
20000c56:	8522                	mv	a0,s0
20000c58:	c236                	sw	a3,4(sp)
20000c5a:	c83a                	sw	a4,16(sp)
20000c5c:	c63e                	sw	a5,12(sp)
20000c5e:	3ce5                	jal	20000756 <flashRead.isra.0>
	memcpy(tmp_buf + first_o, buf, cp_l);
20000c60:	4742                	lw	a4,16(sp)
20000c62:	45a2                	lw	a1,8(sp)
20000c64:	8626                	mv	a2,s1
20000c66:	02070793          	addi	a5,a4,32 # 1020 <__STACK_SIZE+0xd20>
20000c6a:	00278533          	add	a0,a5,sp
20000c6e:	f0004097          	auipc	ra,0xf0004
20000c72:	c1a080e7          	jalr	-998(ra) # 10004888 <memcpy>

	flash_page_erase(addr_st);
20000c76:	8522                	mv	a0,s0
20000c78:	3b41                	jal	20000a08 <flash_page_erase>
	flashProgram((char *)addr_st, (char *)tmp_buf,  FLASH_PS);
20000c7a:	8522                	mv	a0,s0
20000c7c:	10000613          	li	a2,256
20000c80:	100c                	addi	a1,sp,32
20000c82:	3d9d                	jal	20000af8 <flashProgram.isra.0>
	addr_st += FLASH_PS;
	pg_s_idx++;
20000c84:	4692                	lw	a3,4(sp)

	while(pg_s_idx < pg_e_idx)
20000c86:	47b2                	lw	a5,12(sp)
	addr_st += FLASH_PS;
20000c88:	10040713          	addi	a4,s0,256
	pg_s_idx++;
20000c8c:	00168293          	addi	t0,a3,1
	addr_st += FLASH_PS;
20000c90:	853a                	mv	a0,a4
	pg_s_idx++;
20000c92:	8316                	mv	t1,t0
	while(pg_s_idx < pg_e_idx)
20000c94:	04f36d63          	bltu	t1,a5,20000cee <flash_overwrite+0xe2>
		pg_s_idx++;
		addr_st += FLASH_PS;
		cp_l    += FLASH_PS;
	}

	if (last_l)
20000c98:	4602                	lw	a2,0(sp)
20000c9a:	c229                	beqz	a2,20000cdc <flash_overwrite+0xd0>
20000c9c:	4401                	li	s0,0
20000c9e:	0057e663          	bltu	a5,t0,20000caa <flash_overwrite+0x9e>
20000ca2:	8f95                	sub	a5,a5,a3
20000ca4:	17fd                	addi	a5,a5,-1
20000ca6:	00879413          	slli	s0,a5,0x8
20000caa:	008707b3          	add	a5,a4,s0
	{
		flashRead((char *)addr_st, (char *)tmp_buf, FLASH_PS);
20000cae:	853e                	mv	a0,a5
20000cb0:	10000613          	li	a2,256
20000cb4:	100c                	addi	a1,sp,32
20000cb6:	c23e                	sw	a5,4(sp)
20000cb8:	3c79                	jal	20000756 <flashRead.isra.0>
		memcpy(tmp_buf, buf + cp_l, last_l);
20000cba:	47a2                	lw	a5,8(sp)
20000cbc:	4602                	lw	a2,0(sp)
20000cbe:	008485b3          	add	a1,s1,s0
20000cc2:	95be                	add	a1,a1,a5
20000cc4:	1008                	addi	a0,sp,32
20000cc6:	f0004097          	auipc	ra,0xf0004
20000cca:	bc2080e7          	jalr	-1086(ra) # 10004888 <memcpy>
		flash_page_erase(addr_st);
20000cce:	4512                	lw	a0,4(sp)
20000cd0:	3b25                	jal	20000a08 <flash_page_erase>
		flashProgram((char *)addr_st, (char *)tmp_buf,  FLASH_PS);
20000cd2:	4512                	lw	a0,4(sp)
20000cd4:	10000613          	li	a2,256
20000cd8:	100c                	addi	a1,sp,32
20000cda:	3d39                	jal	20000af8 <flashProgram.isra.0>
	}
}
20000cdc:	12812083          	lw	ra,296(sp)
20000ce0:	12412403          	lw	s0,292(sp)
20000ce4:	12012483          	lw	s1,288(sp)
20000ce8:	12c10113          	addi	sp,sp,300
20000cec:	8082                	ret
20000cee:	ce16                	sw	t0,28(sp)
20000cf0:	cc3a                	sw	a4,24(sp)
20000cf2:	c836                	sw	a3,16(sp)
20000cf4:	c61a                	sw	t1,12(sp)
		flash_page_erase(addr_st);
20000cf6:	ca3e                	sw	a5,20(sp)
20000cf8:	c22a                	sw	a0,4(sp)
20000cfa:	3339                	jal	20000a08 <flash_page_erase>
		flashProgram((char *)addr_st, (char *)(buf + cp_l),  FLASH_PS);
20000cfc:	47a2                	lw	a5,8(sp)
20000cfe:	4512                	lw	a0,4(sp)
20000d00:	10000613          	li	a2,256
20000d04:	f0078593          	addi	a1,a5,-256
20000d08:	8d81                	sub	a1,a1,s0
20000d0a:	95a6                	add	a1,a1,s1
20000d0c:	95aa                	add	a1,a1,a0
20000d0e:	33ed                	jal	20000af8 <flashProgram.isra.0>
		pg_s_idx++;
20000d10:	4332                	lw	t1,12(sp)
		addr_st += FLASH_PS;
20000d12:	4512                	lw	a0,4(sp)
20000d14:	42f2                	lw	t0,28(sp)
20000d16:	4762                	lw	a4,24(sp)
20000d18:	47d2                	lw	a5,20(sp)
20000d1a:	46c2                	lw	a3,16(sp)
		pg_s_idx++;
20000d1c:	0305                	addi	t1,t1,1
		addr_st += FLASH_PS;
20000d1e:	10050513          	addi	a0,a0,256
		cp_l    += FLASH_PS;
20000d22:	bf8d                	j	20000c94 <flash_overwrite+0x88>

20000d24 <flash_get_uid>:
 * @cmd RDID (Read Identification) 0x4B
 */
__RAM_CODE_SECTION void flash_get_uid( uint32_t * data)
{
	int i=0;
	*(reg32_t*)(REG_CMD_TYPE) = CMD_ADDR_READ;
20000d24:	1f0007b7          	lui	a5,0x1f000
20000d28:	4711                	li	a4,4
20000d2a:	c398                	sw	a4,0(a5)
    *(reg32_t*)(REG_CMD_CODE) = 0x4B;
20000d2c:	04b00713          	li	a4,75
20000d30:	c3d8                	sw	a4,4(a5)
    *(reg32_t*)(REG_CMD_LEN)  = 16;
20000d32:	4741                	li	a4,16
20000d34:	c7d8                	sw	a4,12(a5)
	*(reg32_t*)(REG_CMD_ADDR) = 0x00000000;
20000d36:	0007a423          	sw	zero,8(a5) # 1f000008 <__etext+0xeffb28c>
    *(reg32_t*)(REG_CMD_REQ)  = 1;
20000d3a:	4705                	li	a4,1
20000d3c:	cfd8                	sw	a4,28(a5)

    for(i=0;i<4;i++)
    {
        data[i] = *(reg32_t*)(REG_CMD_DATA);
20000d3e:	4b98                	lw	a4,16(a5)
20000d40:	c118                	sw	a4,0(a0)
20000d42:	4b98                	lw	a4,16(a5)
20000d44:	c158                	sw	a4,4(a0)
20000d46:	4b98                	lw	a4,16(a5)
20000d48:	4b9c                	lw	a5,16(a5)
20000d4a:	c518                	sw	a4,8(a0)
20000d4c:	c55c                	sw	a5,12(a0)
    }
}
20000d4e:	8082                	ret

20000d50 <flash_get_device_address>:
 * @return uint32_t Unique device address
 * 
 * @algorithm Combines XOR results from UID words
 */
__RAM_CODE_SECTION uint32_t flash_get_device_address( uint32_t * data)
{
20000d50:	1161                	addi	sp,sp,-8
20000d52:	c022                	sw	s0,0(sp)
20000d54:	c206                	sw	ra,4(sp)
20000d56:	842a                	mv	s0,a0
  flash_get_uid(data);
20000d58:	37f1                	jal	20000d24 <flash_get_uid>
  uint32_t addr_1 = data[0]^data[2]^data[3];
20000d5a:	4414                	lw	a3,8(s0)
20000d5c:	401c                	lw	a5,0(s0)
  uint16_t  addr_2 =(uint16_t) (data[1]>>16)^(data[1]);
20000d5e:	4058                	lw	a4,4(s0)
  uint32_t addr = (uint32_t) (addr_1<<8)  | addr_2 ;
  return addr;
}
20000d60:	4092                	lw	ra,4(sp)
  uint32_t addr_1 = data[0]^data[2]^data[3];
20000d62:	8fb5                	xor	a5,a5,a3
20000d64:	4454                	lw	a3,12(s0)
  uint16_t  addr_2 =(uint16_t) (data[1]>>16)^(data[1]);
20000d66:	01075513          	srli	a0,a4,0x10
}
20000d6a:	4402                	lw	s0,0(sp)
  uint16_t  addr_2 =(uint16_t) (data[1]>>16)^(data[1]);
20000d6c:	8d39                	xor	a0,a0,a4
  uint32_t addr_1 = data[0]^data[2]^data[3];
20000d6e:	8fb5                	xor	a5,a5,a3
  uint32_t addr = (uint32_t) (addr_1<<8)  | addr_2 ;
20000d70:	0542                	slli	a0,a0,0x10
20000d72:	07a2                	slli	a5,a5,0x8
20000d74:	8141                	srli	a0,a0,0x10
}
20000d76:	8d5d                	or	a0,a0,a5
20000d78:	0121                	addi	sp,sp,8
20000d7a:	8082                	ret

20000d7c <flash_get_device_addr>:

#define ADDR_SZ  6

__RAM_CODE_SECTION
void flash_get_device_addr(uint8_t *dev_addr)
{
20000d7c:	1111                	addi	sp,sp,-28
20000d7e:	ca22                	sw	s0,20(sp)
20000d80:	842a                	mv	s0,a0
   uint32_t data[5];
   uint8_t * psrc = (uint8_t *)data;

   flash_get_uid(data);
20000d82:	850a                	mv	a0,sp
{
20000d84:	cc06                	sw	ra,24(sp)
   flash_get_uid(data);
20000d86:	3f79                	jal	20000d24 <flash_get_uid>

    psrc[16] = psrc[0];
20000d88:	00015783          	lhu	a5,0(sp)
    psrc[17] = psrc[1];

    for (int i = 0; i < ADDR_SZ; i++)
20000d8c:	4681                	li	a3,0
20000d8e:	4619                	li	a2,6
    psrc[16] = psrc[0];
20000d90:	00f11823          	sh	a5,16(sp)
    for (int i = 0; i < ADDR_SZ; i++)
20000d94:	878a                	mv	a5,sp
    {
       dev_addr[i] = psrc[i] ^ psrc[i + 6] ^ psrc[i + 12];
20000d96:	0067c503          	lbu	a0,6(a5)
20000d9a:	0007c703          	lbu	a4,0(a5)
20000d9e:	00d405b3          	add	a1,s0,a3
    for (int i = 0; i < ADDR_SZ; i++)
20000da2:	0685                	addi	a3,a3,1
       dev_addr[i] = psrc[i] ^ psrc[i + 6] ^ psrc[i + 12];
20000da4:	8f29                	xor	a4,a4,a0
20000da6:	00c7c503          	lbu	a0,12(a5)
    for (int i = 0; i < ADDR_SZ; i++)
20000daa:	0785                	addi	a5,a5,1
       dev_addr[i] = psrc[i] ^ psrc[i + 6] ^ psrc[i + 12];
20000dac:	8f29                	xor	a4,a4,a0
20000dae:	00e58023          	sb	a4,0(a1)
    for (int i = 0; i < ADDR_SZ; i++)
20000db2:	fec692e3          	bne	a3,a2,20000d96 <flash_get_device_addr+0x1a>
    }
}
20000db6:	40e2                	lw	ra,24(sp)
20000db8:	4452                	lw	s0,20(sp)
20000dba:	0171                	addi	sp,sp,28
20000dbc:	8082                	ret

20000dbe <poweron_unused_gpio_mask_parse_and_set>:
20000dbe:	1171                	addi	sp,sp,-4
20000dc0:	c022                	sw	s0,0(sp)
20000dc2:	40010337          	lui	t1,0x40010
20000dc6:	03032703          	lw	a4,48(t1) # 40010030 <__StackTop+0x2000c030>
20000dca:	fff54793          	not	a5,a0
20000dce:	8ff9                	and	a5,a5,a4
20000dd0:	02f32823          	sw	a5,48(t1)
20000dd4:	20030313          	addi	t1,t1,512
20000dd8:	4291                	li	t0,4
20000dda:	40010437          	lui	s0,0x40010
20000dde:	21840413          	addi	s0,s0,536 # 40010218 <__StackTop+0x2000c218>
20000de2:	a025                	j	20000e0a <poweron_unused_gpio_mask_parse_and_set+0x4c>
20000de4:	8105                	srli	a0,a0,0x1
20000de6:	0722                	slli	a4,a4,0x8
20000de8:	06a2                	slli	a3,a3,0x8
20000dea:	0785                	addi	a5,a5,1
20000dec:	00578a63          	beq	a5,t0,20000e00 <poweron_unused_gpio_mask_parse_and_set+0x42>
20000df0:	00157593          	andi	a1,a0,1
20000df4:	d9e5                	beqz	a1,20000de4 <poweron_unused_gpio_mask_parse_and_set+0x26>
20000df6:	fff74593          	not	a1,a4
20000dfa:	8e6d                	and	a2,a2,a1
20000dfc:	8e55                	or	a2,a2,a3
20000dfe:	b7dd                	j	20000de4 <poweron_unused_gpio_mask_parse_and_set+0x26>
20000e00:	00c3a023          	sw	a2,0(t2) # 8000 <__RAM_SIZE+0x4000>
20000e04:	0311                	addi	t1,t1,4
20000e06:	00830b63          	beq	t1,s0,20000e1c <poweron_unused_gpio_mask_parse_and_set+0x5e>
20000e0a:	839a                	mv	t2,t1
20000e0c:	00032603          	lw	a2,0(t1)
20000e10:	0a000693          	li	a3,160
20000e14:	0ff00713          	li	a4,255
20000e18:	4781                	li	a5,0
20000e1a:	bfd9                	j	20000df0 <poweron_unused_gpio_mask_parse_and_set+0x32>
20000e1c:	4402                	lw	s0,0(sp)
20000e1e:	0111                	addi	sp,sp,4
20000e20:	8082                	ret

20000e22 <delay_us>:
20000e22:	1171                	addi	sp,sp,-4
20000e24:	420007b7          	lui	a5,0x42000
20000e28:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
20000e2c:	c03e                	sw	a5,0(sp)
20000e2e:	420006b7          	lui	a3,0x42000
20000e32:	1046a783          	lw	a5,260(a3) # 42000104 <__StackTop+0x21ffc104>
20000e36:	4702                	lw	a4,0(sp)
20000e38:	8f99                	sub	a5,a5,a4
20000e3a:	fea7ece3          	bltu	a5,a0,20000e32 <delay_us+0x10>
20000e3e:	0111                	addi	sp,sp,4
20000e40:	8082                	ret

20000e42 <delay_ms>:
20000e42:	1171                	addi	sp,sp,-4
20000e44:	c006                	sw	ra,0(sp)
20000e46:	3e800793          	li	a5,1000
20000e4a:	02f50533          	mul	a0,a0,a5
20000e4e:	3fd1                	jal	20000e22 <delay_us>
20000e50:	4082                	lw	ra,0(sp)
20000e52:	0111                	addi	sp,sp,4
20000e54:	8082                	ret

20000e56 <omw_svc_2g4_update_rx_to>:
20000e56:	200027b7          	lui	a5,0x20002
20000e5a:	fd078793          	addi	a5,a5,-48 # 20001fd0 <rf_2g4_rx_pkt_desc>
20000e5e:	0007a023          	sw	zero,0(a5)
20000e62:	0542                	slli	a0,a0,0x10
20000e64:	09056513          	ori	a0,a0,144
20000e68:	c3c8                	sw	a0,4(a5)
20000e6a:	8082                	ret

20000e6c <omw_svc_2g4_set_access_word>:
20000e6c:	1131                	addi	sp,sp,-20
20000e6e:	c806                	sw	ra,16(sp)
20000e70:	c622                	sw	s0,12(sp)
20000e72:	c426                	sw	s1,8(sp)
20000e74:	200027b7          	lui	a5,0x20002
20000e78:	f8a7a423          	sw	a0,-120(a5) # 20001f88 <rf_2g4_mgr+0x4>
20000e7c:	420007b7          	lui	a5,0x42000
20000e80:	4fbc                	lw	a5,88(a5)
20000e82:	83a1                	srli	a5,a5,0x8
20000e84:	8b85                	andi	a5,a5,1
20000e86:	c7d1                	beqz	a5,20000f12 <omw_svc_2g4_set_access_word+0xa6>
20000e88:	4401                	li	s0,0
20000e8a:	200004b7          	lui	s1,0x20000
20000e8e:	200027b7          	lui	a5,0x20002
20000e92:	f8478793          	addi	a5,a5,-124 # 20001f84 <rf_2g4_mgr>
20000e96:	c23e                	sw	a5,4(sp)
20000e98:	1f84a783          	lw	a5,504(s1) # 200001f8 <reversed_access>
20000e9c:	97a2                	add	a5,a5,s0
20000e9e:	c03e                	sw	a5,0(sp)
20000ea0:	4712                	lw	a4,4(sp)
20000ea2:	008707b3          	add	a5,a4,s0
20000ea6:	0047c503          	lbu	a0,4(a5)
20000eaa:	f0003097          	auipc	ra,0xf0003
20000eae:	a8a080e7          	jalr	-1398(ra) # 10003934 <reverse8>
20000eb2:	4782                	lw	a5,0(sp)
20000eb4:	00a78023          	sb	a0,0(a5)
20000eb8:	0405                	addi	s0,s0,1
20000eba:	4791                	li	a5,4
20000ebc:	fcf41ee3          	bne	s0,a5,20000e98 <omw_svc_2g4_set_access_word+0x2c>
20000ec0:	200007b7          	lui	a5,0x20000
20000ec4:	1f87a783          	lw	a5,504(a5) # 200001f8 <reversed_access>
20000ec8:	4398                	lw	a4,0(a5)
20000eca:	420007b7          	lui	a5,0x42000
20000ece:	08e7a023          	sw	a4,128(a5) # 42000080 <__StackTop+0x21ffc080>
20000ed2:	200027b7          	lui	a5,0x20002
20000ed6:	f887c783          	lbu	a5,-120(a5) # 20001f88 <rf_2g4_mgr+0x4>
20000eda:	8b85                	andi	a5,a5,1
20000edc:	40f007b3          	neg	a5,a5
20000ee0:	fab7f793          	andi	a5,a5,-85
20000ee4:	0aa78793          	addi	a5,a5,170
20000ee8:	200026b7          	lui	a3,0x20002
20000eec:	fc068693          	addi	a3,a3,-64 # 20001fc0 <rf_2g4_preamble>
20000ef0:	0ff7f793          	zext.b	a5,a5
20000ef4:	00879713          	slli	a4,a5,0x8
20000ef8:	97ba                	add	a5,a5,a4
20000efa:	01079713          	slli	a4,a5,0x10
20000efe:	97ba                	add	a5,a5,a4
20000f00:	c29c                	sw	a5,0(a3)
20000f02:	c2dc                	sw	a5,4(a3)
20000f04:	c69c                	sw	a5,8(a3)
20000f06:	c6dc                	sw	a5,12(a3)
20000f08:	40c2                	lw	ra,16(sp)
20000f0a:	4432                	lw	s0,12(sp)
20000f0c:	44a2                	lw	s1,8(sp)
20000f0e:	0151                	addi	sp,sp,20
20000f10:	8082                	ret
20000f12:	420007b7          	lui	a5,0x42000
20000f16:	08a7a023          	sw	a0,128(a5) # 42000080 <__StackTop+0x21ffc080>
20000f1a:	bf65                	j	20000ed2 <omw_svc_2g4_set_access_word+0x66>

20000f1c <omw_svc_2g4_get_sync_time>:
20000f1c:	420007b7          	lui	a5,0x42000
20000f20:	5fc8                	lw	a0,60(a5)
20000f22:	8082                	ret

20000f24 <omw_svc_2g4_get_pend_time>:
20000f24:	420007b7          	lui	a5,0x42000
20000f28:	43a8                	lw	a0,64(a5)
20000f2a:	8082                	ret

20000f2c <omw_svc_24g_is_txrx_idle>:
20000f2c:	420007b7          	lui	a5,0x42000
20000f30:	43c8                	lw	a0,4(a5)
20000f32:	8909                	andi	a0,a0,2
20000f34:	8082                	ret
20000f36:	8082                	ret
20000f38:	8082                	ret

20000f3a <omw_svc_24g_sync_end>:
20000f3a:	8082                	ret

20000f3c <RF_2G4_RADIO_Handler>:
20000f3c:	1141                	addi	sp,sp,-16
20000f3e:	c606                	sw	ra,12(sp)
20000f40:	c422                	sw	s0,8(sp)
20000f42:	c226                	sw	s1,4(sp)
20000f44:	420007b7          	lui	a5,0x42000
20000f48:	4705                	li	a4,1
20000f4a:	06e78223          	sb	a4,100(a5) # 42000064 <__StackTop+0x21ffc064>
20000f4e:	43c0                	lw	s0,4(a5)
20000f50:	01041793          	slli	a5,s0,0x10
20000f54:	83c1                	srli	a5,a5,0x10
20000f56:	c03e                	sw	a5,0(sp)
20000f58:	00847493          	andi	s1,s0,8
20000f5c:	8811                	andi	s0,s0,4
20000f5e:	200007b7          	lui	a5,0x20000
20000f62:	1f47c783          	lbu	a5,500(a5) # 200001f4 <is_rx>
20000f66:	0ff7f793          	zext.b	a5,a5
20000f6a:	cfdd                	beqz	a5,20001028 <RF_2G4_RADIO_Handler+0xec>
20000f6c:	200027b7          	lui	a5,0x20002
20000f70:	f7d7c783          	lbu	a5,-131(a5) # 20001f7d <is_sync>
20000f74:	0ff7f793          	zext.b	a5,a5
20000f78:	ebc5                	bnez	a5,20001028 <RF_2G4_RADIO_Handler+0xec>
20000f7a:	04049a63          	bnez	s1,20000fce <RF_2G4_RADIO_Handler+0x92>
20000f7e:	200027b7          	lui	a5,0x20002
20000f82:	0407ae23          	sw	zero,92(a5) # 2000205c <rf_stop_desc>
20000f86:	42001737          	lui	a4,0x42001
20000f8a:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
20000f8e:	0ff7f793          	zext.b	a5,a5
20000f92:	20002637          	lui	a2,0x20002
20000f96:	06f62023          	sw	a5,96(a2) # 20002060 <rssi>
20000f9a:	1ec74783          	lbu	a5,492(a4)
20000f9e:	0ff7f793          	zext.b	a5,a5
20000fa2:	200026b7          	lui	a3,0x20002
20000fa6:	06f6a223          	sw	a5,100(a3) # 20002064 <rx_gain>
20000faa:	00070023          	sb	zero,0(a4)
20000fae:	420007b7          	lui	a5,0x42000
20000fb2:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
20000fb6:	200027b7          	lui	a5,0x20002
20000fba:	0587c783          	lbu	a5,88(a5) # 20002058 <rf_2g4_wait_ack>
20000fbe:	4705                	li	a4,1
20000fc0:	0ae79763          	bne	a5,a4,2000106e <RF_2G4_RADIO_Handler+0x132>
20000fc4:	200027b7          	lui	a5,0x20002
20000fc8:	04078c23          	sb	zero,88(a5) # 20002058 <rf_2g4_wait_ack>
20000fcc:	a8e9                	j	200010a6 <RF_2G4_RADIO_Handler+0x16a>
20000fce:	37b5                	jal	20000f3a <omw_svc_24g_sync_end>
20000fd0:	200027b7          	lui	a5,0x20002
20000fd4:	4705                	li	a4,1
20000fd6:	f6e78ea3          	sb	a4,-131(a5) # 20001f7d <is_sync>
20000fda:	4782                	lw	a5,0(sp)
20000fdc:	8b89                	andi	a5,a5,2
20000fde:	cbfd                	beqz	a5,200010d4 <RF_2G4_RADIO_Handler+0x198>
20000fe0:	200027b7          	lui	a5,0x20002
20000fe4:	0407ae23          	sw	zero,92(a5) # 2000205c <rf_stop_desc>
20000fe8:	42001737          	lui	a4,0x42001
20000fec:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
20000ff0:	0ff7f793          	zext.b	a5,a5
20000ff4:	20002637          	lui	a2,0x20002
20000ff8:	06f62023          	sw	a5,96(a2) # 20002060 <rssi>
20000ffc:	1ec74783          	lbu	a5,492(a4)
20001000:	0ff7f793          	zext.b	a5,a5
20001004:	200026b7          	lui	a3,0x20002
20001008:	06f6a223          	sw	a5,100(a3) # 20002064 <rx_gain>
2000100c:	00070023          	sb	zero,0(a4)
20001010:	420007b7          	lui	a5,0x42000
20001014:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
20001018:	200027b7          	lui	a5,0x20002
2000101c:	0587c783          	lbu	a5,88(a5) # 20002058 <rf_2g4_wait_ack>
20001020:	4705                	li	a4,1
20001022:	04e79663          	bne	a5,a4,2000106e <RF_2G4_RADIO_Handler+0x132>
20001026:	a0ad                	j	20001090 <RF_2G4_RADIO_Handler+0x154>
20001028:	200027b7          	lui	a5,0x20002
2000102c:	0407ae23          	sw	zero,92(a5) # 2000205c <rf_stop_desc>
20001030:	42001737          	lui	a4,0x42001
20001034:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
20001038:	0ff7f793          	zext.b	a5,a5
2000103c:	20002637          	lui	a2,0x20002
20001040:	06f62023          	sw	a5,96(a2) # 20002060 <rssi>
20001044:	1ec74783          	lbu	a5,492(a4)
20001048:	0ff7f793          	zext.b	a5,a5
2000104c:	200026b7          	lui	a3,0x20002
20001050:	06f6a223          	sw	a5,100(a3) # 20002064 <rx_gain>
20001054:	00070023          	sb	zero,0(a4)
20001058:	420007b7          	lui	a5,0x42000
2000105c:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
20001060:	200027b7          	lui	a5,0x20002
20001064:	0587c783          	lbu	a5,88(a5) # 20002058 <rf_2g4_wait_ack>
20001068:	4705                	li	a4,1
2000106a:	02e78263          	beq	a5,a4,2000108e <RF_2G4_RADIO_Handler+0x152>
2000106e:	4709                	li	a4,2
20001070:	06e78763          	beq	a5,a4,200010de <RF_2G4_RADIO_Handler+0x1a2>
20001074:	470d                	li	a4,3
20001076:	08e78263          	beq	a5,a4,200010fa <RF_2G4_RADIO_Handler+0x1be>
2000107a:	200027b7          	lui	a5,0x20002
2000107e:	f967c783          	lbu	a5,-106(a5) # 20001f96 <rf_2g4_mgr+0x12>
20001082:	c3d5                	beqz	a5,20001126 <RF_2G4_RADIO_Handler+0x1ea>
20001084:	0a048963          	beqz	s1,20001136 <RF_2G4_RADIO_Handler+0x1fa>
20001088:	0a041763          	bnez	s0,20001136 <RF_2G4_RADIO_Handler+0x1fa>
2000108c:	a871                	j	20001128 <RF_2G4_RADIO_Handler+0x1ec>
2000108e:	d89d                	beqz	s1,20000fc4 <RF_2G4_RADIO_Handler+0x88>
20001090:	200027b7          	lui	a5,0x20002
20001094:	04078c23          	sb	zero,88(a5) # 20002058 <rf_2g4_wait_ack>
20001098:	200027b7          	lui	a5,0x20002
2000109c:	f8478793          	addi	a5,a5,-124 # 20001f84 <rf_2g4_mgr>
200010a0:	4705                	li	a4,1
200010a2:	02e78823          	sb	a4,48(a5)
200010a6:	200027b7          	lui	a5,0x20002
200010aa:	f8478793          	addi	a5,a5,-124 # 20001f84 <rf_2g4_mgr>
200010ae:	020787a3          	sb	zero,47(a5)
200010b2:	200007b7          	lui	a5,0x20000
200010b6:	1f47c783          	lbu	a5,500(a5) # 200001f4 <is_rx>
200010ba:	0ff7f793          	zext.b	a5,a5
200010be:	c3b9                	beqz	a5,20001104 <RF_2G4_RADIO_Handler+0x1c8>
200010c0:	200007b7          	lui	a5,0x20000
200010c4:	1e078a23          	sb	zero,500(a5) # 200001f4 <is_rx>
200010c8:	4505                	li	a0,1
200010ca:	c099                	beqz	s1,200010d0 <RF_2G4_RADIO_Handler+0x194>
200010cc:	00803533          	snez	a0,s0
200010d0:	0fd000ef          	jal	200019cc <omw_svc_24g_rx_end>
200010d4:	40b2                	lw	ra,12(sp)
200010d6:	4422                	lw	s0,8(sp)
200010d8:	4492                	lw	s1,4(sp)
200010da:	0141                	addi	sp,sp,16
200010dc:	8082                	ret
200010de:	200027b7          	lui	a5,0x20002
200010e2:	f967c783          	lbu	a5,-106(a5) # 20001f96 <rf_2g4_mgr+0x12>
200010e6:	c395                	beqz	a5,2000110a <RF_2G4_RADIO_Handler+0x1ce>
200010e8:	00048463          	beqz	s1,200010f0 <RF_2G4_RADIO_Handler+0x1b4>
200010ec:	02040063          	beqz	s0,2000110c <RF_2G4_RADIO_Handler+0x1d0>
200010f0:	200027b7          	lui	a5,0x20002
200010f4:	04078c23          	sb	zero,88(a5) # 20002058 <rf_2g4_wait_ack>
200010f8:	b77d                	j	200010a6 <RF_2G4_RADIO_Handler+0x16a>
200010fa:	200027b7          	lui	a5,0x20002
200010fe:	04078c23          	sb	zero,88(a5) # 20002058 <rf_2g4_wait_ack>
20001102:	b755                	j	200010a6 <RF_2G4_RADIO_Handler+0x16a>
20001104:	0b5000ef          	jal	200019b8 <omw_svc_24g_tx_end>
20001108:	b7f1                	j	200010d4 <RF_2G4_RADIO_Handler+0x198>
2000110a:	d0fd                	beqz	s1,200010f0 <RF_2G4_RADIO_Handler+0x1b4>
2000110c:	200027b7          	lui	a5,0x20002
20001110:	470d                	li	a4,3
20001112:	04e78c23          	sb	a4,88(a5) # 20002058 <rf_2g4_wait_ack>
20001116:	200027b7          	lui	a5,0x20002
2000111a:	f8478793          	addi	a5,a5,-124 # 20001f84 <rf_2g4_mgr>
2000111e:	4705                	li	a4,1
20001120:	02e78823          	sb	a4,48(a5)
20001124:	b779                	j	200010b2 <RF_2G4_RADIO_Handler+0x176>
20001126:	c881                	beqz	s1,20001136 <RF_2G4_RADIO_Handler+0x1fa>
20001128:	200027b7          	lui	a5,0x20002
2000112c:	f8478793          	addi	a5,a5,-124 # 20001f84 <rf_2g4_mgr>
20001130:	4705                	li	a4,1
20001132:	02e78823          	sb	a4,48(a5)
20001136:	200027b7          	lui	a5,0x20002
2000113a:	0587c783          	lbu	a5,88(a5) # 20002058 <rf_2g4_wait_ack>
2000113e:	fbb5                	bnez	a5,200010b2 <RF_2G4_RADIO_Handler+0x176>
20001140:	b79d                	j	200010a6 <RF_2G4_RADIO_Handler+0x16a>

20001142 <omw_svc_2g4_rx_data>:
20001142:	1151                	addi	sp,sp,-12
20001144:	c406                	sw	ra,8(sp)
20001146:	c222                	sw	s0,4(sp)
20001148:	c026                	sw	s1,0(sp)
2000114a:	87ae                	mv	a5,a1
2000114c:	4405                	li	s0,1
2000114e:	20002737          	lui	a4,0x20002
20001152:	f8470713          	addi	a4,a4,-124 # 20001f84 <rf_2g4_mgr>
20001156:	028707a3          	sb	s0,47(a4)
2000115a:	20000737          	lui	a4,0x20000
2000115e:	1e870a23          	sb	s0,500(a4) # 200001f4 <is_rx>
20001162:	20002737          	lui	a4,0x20002
20001166:	f6070ea3          	sb	zero,-131(a4) # 20001f7d <is_sync>
2000116a:	20002737          	lui	a4,0x20002
2000116e:	f7c74703          	lbu	a4,-132(a4) # 20001f7c <autolen_pkt_desc_offset>
20001172:	0709                	addi	a4,a4,2
20001174:	0ff77713          	zext.b	a4,a4
20001178:	00371593          	slli	a1,a4,0x3
2000117c:	20002737          	lui	a4,0x20002
20001180:	fd070713          	addi	a4,a4,-48 # 20001fd0 <rf_2g4_rx_pkt_desc>
20001184:	972e                	add	a4,a4,a1
20001186:	c308                	sw	a0,0(a4)
20001188:	078e                	slli	a5,a5,0x3
2000118a:	17fd                	addi	a5,a5,-1
2000118c:	07c2                	slli	a5,a5,0x10
2000118e:	00475583          	lhu	a1,4(a4)
20001192:	8fcd                	or	a5,a5,a1
20001194:	c35c                	sw	a5,4(a4)
20001196:	06c2                	slli	a3,a3,0x10
20001198:	82c1                	srli	a3,a3,0x10
2000119a:	420004b7          	lui	s1,0x42000
2000119e:	00d49a23          	sh	a3,20(s1) # 42000014 <__StackTop+0x21ffc014>
200011a2:	85b2                	mv	a1,a2
200011a4:	20000537          	lui	a0,0x20000
200011a8:	48850513          	addi	a0,a0,1160 # 20000488 <rf_common_desc_rx_setfreq>
200011ac:	240d                	jal	200013ce <RADIO_CommonDescInit_SetFreq>
200011ae:	20002737          	lui	a4,0x20002
200011b2:	200007b7          	lui	a5,0x20000
200011b6:	26c78793          	addi	a5,a5,620 # 2000026c <rf_call_desc_list_rx_process+0x38>
200011ba:	04f72e23          	sw	a5,92(a4) # 2000205c <rf_stop_desc>
200011be:	200007b7          	lui	a5,0x20000
200011c2:	1fc78793          	addi	a5,a5,508 # 200001fc <rf_2g4_call_desc_list_rx>
200011c6:	c4dc                	sw	a5,12(s1)
200011c8:	c080                	sw	s0,0(s1)
200011ca:	40a2                	lw	ra,8(sp)
200011cc:	4412                	lw	s0,4(sp)
200011ce:	4482                	lw	s1,0(sp)
200011d0:	0131                	addi	sp,sp,12
200011d2:	8082                	ret

200011d4 <omw_svc_2g4_tx_data>:
200011d4:	1151                	addi	sp,sp,-12
200011d6:	c406                	sw	ra,8(sp)
200011d8:	c222                	sw	s0,4(sp)
200011da:	c026                	sw	s1,0(sp)
200011dc:	8436                	mv	s0,a3
200011de:	4485                	li	s1,1
200011e0:	20002737          	lui	a4,0x20002
200011e4:	f8470713          	addi	a4,a4,-124 # 20001f84 <rf_2g4_mgr>
200011e8:	029707a3          	sb	s1,47(a4)
200011ec:	20000737          	lui	a4,0x20000
200011f0:	1e070a23          	sb	zero,500(a4) # 200001f4 <is_rx>
200011f4:	20002737          	lui	a4,0x20002
200011f8:	f7c74703          	lbu	a4,-132(a4) # 20001f7c <autolen_pkt_desc_offset>
200011fc:	0709                	addi	a4,a4,2
200011fe:	0ff77713          	zext.b	a4,a4
20001202:	200026b7          	lui	a3,0x20002
20001206:	00b69a23          	sh	a1,20(a3) # 20002014 <rf_2g4_trans_len>
2000120a:	00371693          	slli	a3,a4,0x3
2000120e:	20002737          	lui	a4,0x20002
20001212:	01870713          	addi	a4,a4,24 # 20002018 <rf_2g4_tx_pkt_desc>
20001216:	9736                	add	a4,a4,a3
20001218:	c308                	sw	a0,0(a4)
2000121a:	00359793          	slli	a5,a1,0x3
2000121e:	17fd                	addi	a5,a5,-1
20001220:	07c2                	slli	a5,a5,0x10
20001222:	00475683          	lhu	a3,4(a4)
20001226:	8fd5                	or	a5,a5,a3
20001228:	c35c                	sw	a5,4(a4)
2000122a:	85b2                	mv	a1,a2
2000122c:	20000537          	lui	a0,0x20000
20001230:	51850513          	addi	a0,a0,1304 # 20000518 <rf_common_desc_tx_setfreq>
20001234:	2a69                	jal	200013ce <RADIO_CommonDescInit_SetFreq>
20001236:	20002737          	lui	a4,0x20002
2000123a:	200007b7          	lui	a5,0x20000
2000123e:	2cc78793          	addi	a5,a5,716 # 200002cc <rf_call_desc_list_tx_process+0x48>
20001242:	04f72e23          	sw	a5,92(a4) # 2000205c <rf_stop_desc>
20001246:	0442                	slli	s0,s0,0x10
20001248:	8041                	srli	s0,s0,0x10
2000124a:	420007b7          	lui	a5,0x42000
2000124e:	00879a23          	sh	s0,20(a5) # 42000014 <__StackTop+0x21ffc014>
20001252:	20000737          	lui	a4,0x20000
20001256:	21470713          	addi	a4,a4,532 # 20000214 <rf_2g4_call_desc_list_tx>
2000125a:	c7d8                	sw	a4,12(a5)
2000125c:	30047773          	csrrci	a4,mstatus,8
20001260:	c384                	sw	s1,0(a5)
20001262:	30071073          	csrw	mstatus,a4
20001266:	40a2                	lw	ra,8(sp)
20001268:	4412                	lw	s0,4(sp)
2000126a:	4482                	lw	s1,0(sp)
2000126c:	0131                	addi	sp,sp,12
2000126e:	8082                	ret

20001270 <omw_svc_2g4_set_idle>:
20001270:	420007b7          	lui	a5,0x42000
20001274:	4709                	li	a4,2
20001276:	c398                	sw	a4,0(a5)
20001278:	200027b7          	lui	a5,0x20002
2000127c:	05c7a503          	lw	a0,92(a5) # 2000205c <rf_stop_desc>
20001280:	cd19                	beqz	a0,2000129e <omw_svc_2g4_set_idle+0x2e>
20001282:	1151                	addi	sp,sp,-12
20001284:	c406                	sw	ra,8(sp)
20001286:	2625                	jal	200015ae <start_await_dma>
20001288:	200027b7          	lui	a5,0x20002
2000128c:	f8478793          	addi	a5,a5,-124 # 20001f84 <rf_2g4_mgr>
20001290:	020787a3          	sb	zero,47(a5)
20001294:	02078823          	sb	zero,48(a5)
20001298:	40a2                	lw	ra,8(sp)
2000129a:	0131                	addi	sp,sp,12
2000129c:	8082                	ret
2000129e:	200027b7          	lui	a5,0x20002
200012a2:	f8478793          	addi	a5,a5,-124 # 20001f84 <rf_2g4_mgr>
200012a6:	020787a3          	sb	zero,47(a5)
200012aa:	02078823          	sb	zero,48(a5)
200012ae:	8082                	ret

200012b0 <RADIO_DescInit_Freq>:
200012b0:	1141                	addi	sp,sp,-16
200012b2:	c606                	sw	ra,12(sp)
200012b4:	c422                	sw	s0,8(sp)
200012b6:	c226                	sw	s1,4(sp)
200012b8:	84aa                	mv	s1,a0
200012ba:	00b5d713          	srli	a4,a1,0xb
200012be:	06400793          	li	a5,100
200012c2:	02f707b3          	mul	a5,a4,a5
200012c6:	e399                	bnez	a5,200012cc <RADIO_DescInit_Freq+0x1c>
200012c8:	3e800793          	li	a5,1000
200012cc:	7ff5f593          	andi	a1,a1,2047
200012d0:	02f58533          	mul	a0,a1,a5
200012d4:	670d                	lui	a4,0x3
200012d6:	ee070713          	addi	a4,a4,-288 # 2ee0 <__STACK_SIZE+0x2be0>
200012da:	02e54433          	div	s0,a0,a4
200012de:	0c540413          	addi	s0,s0,197
200012e2:	0442                	slli	s0,s0,0x10
200012e4:	8041                	srli	s0,s0,0x10
200012e6:	02f74733          	div	a4,a4,a5
200012ea:	02e5e5b3          	rem	a1,a1,a4
200012ee:	02f585b3          	mul	a1,a1,a5
200012f2:	67d5                	lui	a5,0x15
200012f4:	55578793          	addi	a5,a5,1365 # 15555 <__RAM_SIZE+0x11555>
200012f8:	02f585b3          	mul	a1,a1,a5
200012fc:	3e800793          	li	a5,1000
20001300:	02f5c7b3          	div	a5,a1,a5
20001304:	c03e                	sw	a5,0(sp)
20001306:	200007b7          	lui	a5,0x20000
2000130a:	48878793          	addi	a5,a5,1160 # 20000488 <rf_common_desc_rx_setfreq>
2000130e:	04f48463          	beq	s1,a5,20001356 <RADIO_DescInit_Freq+0xa6>
20001312:	200027b7          	lui	a5,0x20002
20001316:	f867c783          	lbu	a5,-122(a5) # 20001f86 <rf_2g4_mgr+0x2>
2000131a:	85be                	mv	a1,a5
2000131c:	4709                	li	a4,2
2000131e:	00f77363          	bgeu	a4,a5,20001324 <RADIO_DescInit_Freq+0x74>
20001322:	4589                	li	a1,2
20001324:	7d000793          	li	a5,2000
20001328:	02f54533          	div	a0,a0,a5
2000132c:	0ff5f593          	zext.b	a1,a1
20001330:	0ff57513          	zext.b	a0,a0
20001334:	2e51                	jal	200016c8 <RF_OnChip_Cfg_KVCO_Cal_val>
20001336:	4681                	li	a3,0
20001338:	4701                	li	a4,0
2000133a:	01441793          	slli	a5,s0,0x14
2000133e:	4602                	lw	a2,0(sp)
20001340:	8fd1                	or	a5,a5,a2
20001342:	8f99                	sub	a5,a5,a4
20001344:	8385                	srli	a5,a5,0x1
20001346:	8fd5                	or	a5,a5,a3
20001348:	c09c                	sw	a5,0(s1)
2000134a:	8526                	mv	a0,s1
2000134c:	40b2                	lw	ra,12(sp)
2000134e:	4422                	lw	s0,8(sp)
20001350:	4492                	lw	s1,4(sp)
20001352:	0141                	addi	sp,sp,16
20001354:	8082                	ret
20001356:	200027b7          	lui	a5,0x20002
2000135a:	f867c703          	lbu	a4,-122(a5) # 20001f86 <rf_2g4_mgr+0x2>
2000135e:	4785                	li	a5,1
20001360:	02f70f63          	beq	a4,a5,2000139e <RADIO_DescInit_Freq+0xee>
20001364:	420026b7          	lui	a3,0x42002
20001368:	0cc6a783          	lw	a5,204(a3) # 420020cc <__StackTop+0x21ffe0cc>
2000136c:	ffd00737          	lui	a4,0xffd00
20001370:	cff70713          	addi	a4,a4,-769 # ffcffcff <__StackTop+0xdfcfbcff>
20001374:	8ff9                	and	a5,a5,a4
20001376:	00300737          	lui	a4,0x300
2000137a:	30070713          	addi	a4,a4,768 # 300300 <__ROM_SIZE+0x2c0300>
2000137e:	8fd9                	or	a5,a5,a4
20001380:	0cf6a623          	sw	a5,204(a3)
20001384:	200027b7          	lui	a5,0x20002
20001388:	f867c703          	lbu	a4,-122(a5) # 20001f86 <rf_2g4_mgr+0x2>
2000138c:	4785                	li	a5,1
2000138e:	02f70963          	beq	a4,a5,200013c0 <RADIO_DescInit_Freq+0x110>
20001392:	800006b7          	lui	a3,0x80000
20001396:	67d5                	lui	a5,0x15
20001398:	55578713          	addi	a4,a5,1365 # 15555 <__RAM_SIZE+0x11555>
2000139c:	bf79                	j	2000133a <RADIO_DescInit_Freq+0x8a>
2000139e:	420026b7          	lui	a3,0x42002
200013a2:	0cc6a783          	lw	a5,204(a3) # 420020cc <__StackTop+0x21ffe0cc>
200013a6:	ffd00737          	lui	a4,0xffd00
200013aa:	cff70713          	addi	a4,a4,-769 # ffcffcff <__StackTop+0xdfcfbcff>
200013ae:	8ff9                	and	a5,a5,a4
200013b0:	00300737          	lui	a4,0x300
200013b4:	30070713          	addi	a4,a4,768 # 300300 <__ROM_SIZE+0x2c0300>
200013b8:	8fd9                	or	a5,a5,a4
200013ba:	0cf6a623          	sw	a5,204(a3)
200013be:	b7d9                	j	20001384 <RADIO_DescInit_Freq+0xd4>
200013c0:	800006b7          	lui	a3,0x80000
200013c4:	0002b737          	lui	a4,0x2b
200013c8:	aab70713          	addi	a4,a4,-1365 # 2aaab <__RAM_SIZE+0x26aab>
200013cc:	b7bd                	j	2000133a <RADIO_DescInit_Freq+0x8a>

200013ce <RADIO_CommonDescInit_SetFreq>:
200013ce:	1151                	addi	sp,sp,-12
200013d0:	c406                	sw	ra,8(sp)
200013d2:	4601                	li	a2,0
200013d4:	3df1                	jal	200012b0 <RADIO_DescInit_Freq>
200013d6:	40a2                	lw	ra,8(sp)
200013d8:	0131                	addi	sp,sp,12
200013da:	8082                	ret

200013dc <omw_rf_set_high_perf_apply>:
200013dc:	200027b7          	lui	a5,0x20002
200013e0:	0c17c783          	lbu	a5,193(a5) # 200020c1 <is_high_perf>
200013e4:	0ff7f793          	zext.b	a5,a5
200013e8:	c7c5                	beqz	a5,20001490 <omw_rf_set_high_perf_apply+0xb4>
200013ea:	200027b7          	lui	a5,0x20002
200013ee:	0c07c783          	lbu	a5,192(a5) # 200020c0 <is_add_rf_aon_adda_vc>
200013f2:	ef99                	bnez	a5,20001410 <omw_rf_set_high_perf_apply+0x34>
200013f4:	200027b7          	lui	a5,0x20002
200013f8:	0c478793          	addi	a5,a5,196 # 200020c4 <g_rf_cfg>
200013fc:	0057c703          	lbu	a4,5(a5)
20001400:	0709                	addi	a4,a4,2
20001402:	00e782a3          	sb	a4,5(a5)
20001406:	200027b7          	lui	a5,0x20002
2000140a:	4705                	li	a4,1
2000140c:	0ce78023          	sb	a4,192(a5) # 200020c0 <is_add_rf_aon_adda_vc>
20001410:	420027b7          	lui	a5,0x42002
20001414:	57b8                	lw	a4,104(a5)
20001416:	9b41                	andi	a4,a4,-16
20001418:	00476713          	ori	a4,a4,4
2000141c:	d7b8                	sw	a4,104(a5)
2000141e:	57f8                	lw	a4,108(a5)
20001420:	9b41                	andi	a4,a4,-16
20001422:	00776713          	ori	a4,a4,7
20001426:	d7f8                	sw	a4,108(a5)
20001428:	5bb8                	lw	a4,112(a5)
2000142a:	9b41                	andi	a4,a4,-16
2000142c:	00776713          	ori	a4,a4,7
20001430:	dbb8                	sw	a4,112(a5)
20001432:	5bf8                	lw	a4,116(a5)
20001434:	9b41                	andi	a4,a4,-16
20001436:	00776713          	ori	a4,a4,7
2000143a:	dbf8                	sw	a4,116(a5)
2000143c:	5fb8                	lw	a4,120(a5)
2000143e:	9b41                	andi	a4,a4,-16
20001440:	00776713          	ori	a4,a4,7
20001444:	dfb8                	sw	a4,120(a5)
20001446:	5ff0                	lw	a2,124(a5)
20001448:	76fd                	lui	a3,0xfffff
2000144a:	0ff68693          	addi	a3,a3,255 # fffff0ff <__StackTop+0xdfffb0ff>
2000144e:	8e75                	and	a2,a2,a3
20001450:	6705                	lui	a4,0x1
20001452:	80070713          	addi	a4,a4,-2048 # 800 <__STACK_SIZE+0x500>
20001456:	8e59                	or	a2,a2,a4
20001458:	dff0                	sw	a2,124(a5)
2000145a:	0807a603          	lw	a2,128(a5) # 42002080 <__StackTop+0x21ffe080>
2000145e:	8e75                	and	a2,a2,a3
20001460:	8e59                	or	a2,a2,a4
20001462:	08c7a023          	sw	a2,128(a5)
20001466:	0847a603          	lw	a2,132(a5)
2000146a:	8e75                	and	a2,a2,a3
2000146c:	8e59                	or	a2,a2,a4
2000146e:	08c7a223          	sw	a2,132(a5)
20001472:	0887a603          	lw	a2,136(a5)
20001476:	8ef1                	and	a3,a3,a2
20001478:	8f55                	or	a4,a4,a3
2000147a:	08e7a423          	sw	a4,136(a5)
2000147e:	0c87a703          	lw	a4,200(a5)
20001482:	8ff77713          	andi	a4,a4,-1793
20001486:	20076713          	ori	a4,a4,512
2000148a:	0ce7a423          	sw	a4,200(a5)
2000148e:	8082                	ret
20001490:	420027b7          	lui	a5,0x42002
20001494:	57b8                	lw	a4,104(a5)
20001496:	9b41                	andi	a4,a4,-16
20001498:	00476713          	ori	a4,a4,4
2000149c:	d7b8                	sw	a4,104(a5)
2000149e:	57f8                	lw	a4,108(a5)
200014a0:	9b41                	andi	a4,a4,-16
200014a2:	00776713          	ori	a4,a4,7
200014a6:	d7f8                	sw	a4,108(a5)
200014a8:	5bb8                	lw	a4,112(a5)
200014aa:	9b41                	andi	a4,a4,-16
200014ac:	00776713          	ori	a4,a4,7
200014b0:	dbb8                	sw	a4,112(a5)
200014b2:	5bf8                	lw	a4,116(a5)
200014b4:	9b41                	andi	a4,a4,-16
200014b6:	00776713          	ori	a4,a4,7
200014ba:	dbf8                	sw	a4,116(a5)
200014bc:	5fb8                	lw	a4,120(a5)
200014be:	9b41                	andi	a4,a4,-16
200014c0:	00776713          	ori	a4,a4,7
200014c4:	dfb8                	sw	a4,120(a5)
200014c6:	5ff4                	lw	a3,124(a5)
200014c8:	777d                	lui	a4,0xfffff
200014ca:	0ff70713          	addi	a4,a4,255 # fffff0ff <__StackTop+0xdfffb0ff>
200014ce:	8ef9                	and	a3,a3,a4
200014d0:	2006e693          	ori	a3,a3,512
200014d4:	dff4                	sw	a3,124(a5)
200014d6:	0807a683          	lw	a3,128(a5) # 42002080 <__StackTop+0x21ffe080>
200014da:	8ef9                	and	a3,a3,a4
200014dc:	2006e693          	ori	a3,a3,512
200014e0:	08d7a023          	sw	a3,128(a5)
200014e4:	0847a683          	lw	a3,132(a5)
200014e8:	8ef9                	and	a3,a3,a4
200014ea:	2006e693          	ori	a3,a3,512
200014ee:	08d7a223          	sw	a3,132(a5)
200014f2:	0887a683          	lw	a3,136(a5)
200014f6:	8f75                	and	a4,a4,a3
200014f8:	20076713          	ori	a4,a4,512
200014fc:	08e7a423          	sw	a4,136(a5)
20001500:	0c87a703          	lw	a4,200(a5)
20001504:	8ff77713          	andi	a4,a4,-1793
20001508:	20076713          	ori	a4,a4,512
2000150c:	0ce7a423          	sw	a4,200(a5)
20001510:	8082                	ret

20001512 <_rf_kvco_read_y>:
20001512:	1151                	addi	sp,sp,-12
20001514:	c406                	sw	ra,8(sp)
20001516:	c222                	sw	s0,4(sp)
20001518:	42002437          	lui	s0,0x42002
2000151c:	0cc42783          	lw	a5,204(s0) # 420020cc <__StackTop+0x21ffe0cc>
20001520:	10000737          	lui	a4,0x10000
20001524:	8fd9                	or	a5,a5,a4
20001526:	0cf42623          	sw	a5,204(s0)
2000152a:	0cc42783          	lw	a5,204(s0)
2000152e:	f0000737          	lui	a4,0xf0000
20001532:	177d                	addi	a4,a4,-1 # efffffff <__StackTop+0xcfffbfff>
20001534:	8ff9                	and	a5,a5,a4
20001536:	0cf42623          	sw	a5,204(s0)
2000153a:	4785                	li	a5,1
2000153c:	cc1c                	sw	a5,24(s0)
2000153e:	4795                	li	a5,5
20001540:	cc1c                	sw	a5,24(s0)
20001542:	03000793          	li	a5,48
20001546:	02f55533          	divu	a0,a0,a5
2000154a:	0515                	addi	a0,a0,5
2000154c:	0542                	slli	a0,a0,0x10
2000154e:	8141                	srli	a0,a0,0x10
20001550:	38c9                	jal	20000e22 <delay_us>
20001552:	0f042503          	lw	a0,240(s0)
20001556:	052e                	slli	a0,a0,0xb
20001558:	812d                	srli	a0,a0,0xb
2000155a:	40a2                	lw	ra,8(sp)
2000155c:	4412                	lw	s0,4(sp)
2000155e:	0131                	addi	sp,sp,12
20001560:	8082                	ret

20001562 <trigger_gpadc_temp_sampling>:
20001562:	1151                	addi	sp,sp,-12
20001564:	c406                	sw	ra,8(sp)
20001566:	c222                	sw	s0,4(sp)
20001568:	420027b7          	lui	a5,0x42002
2000156c:	43d8                	lw	a4,4(a5)
2000156e:	00176713          	ori	a4,a4,1
20001572:	c3d8                	sw	a4,4(a5)
20001574:	40040437          	lui	s0,0x40040
20001578:	4709                	li	a4,2
2000157a:	c018                	sw	a4,0(s0)
2000157c:	0e87a703          	lw	a4,232(a5) # 420020e8 <__StackTop+0x21ffe0e8>
20001580:	00176713          	ori	a4,a4,1
20001584:	0ee7a423          	sw	a4,232(a5)
20001588:	08800793          	li	a5,136
2000158c:	c05c                	sw	a5,4(s0)
2000158e:	6791                	lui	a5,0x4
20001590:	0789                	addi	a5,a5,2 # 4002 <__RAM_SIZE+0x2>
20001592:	d03c                	sw	a5,96(s0)
20001594:	30f00793          	li	a5,783
20001598:	d83c                	sw	a5,112(s0)
2000159a:	4511                	li	a0,4
2000159c:	3059                	jal	20000e22 <delay_us>
2000159e:	800047b7          	lui	a5,0x80004
200015a2:	0789                	addi	a5,a5,2 # 80004002 <__StackTop+0x60000002>
200015a4:	d03c                	sw	a5,96(s0)
200015a6:	40a2                	lw	ra,8(sp)
200015a8:	4412                	lw	s0,4(sp)
200015aa:	0131                	addi	sp,sp,12
200015ac:	8082                	ret

200015ae <start_await_dma>:
200015ae:	420007b7          	lui	a5,0x42000
200015b2:	06078023          	sb	zero,96(a5) # 42000060 <__StackTop+0x21ffc060>
200015b6:	c7c8                	sw	a0,12(a5)
200015b8:	4705                	li	a4,1
200015ba:	c398                	sw	a4,0(a5)
200015bc:	42000737          	lui	a4,0x42000
200015c0:	06474783          	lbu	a5,100(a4) # 42000064 <__StackTop+0x21ffc064>
200015c4:	0ff7f793          	zext.b	a5,a5
200015c8:	dfe5                	beqz	a5,200015c0 <start_await_dma+0x12>
200015ca:	420007b7          	lui	a5,0x42000
200015ce:	4705                	li	a4,1
200015d0:	06e78223          	sb	a4,100(a5) # 42000064 <__StackTop+0x21ffc064>
200015d4:	06e78023          	sb	a4,96(a5)
200015d8:	8082                	ret

200015da <calc_hp_offset_at_curr_temp>:
200015da:	200027b7          	lui	a5,0x20002
200015de:	09c7a783          	lw	a5,156(a5) # 2000209c <aon_tick.0>
200015e2:	cb99                	beqz	a5,200015f8 <calc_hp_offset_at_curr_temp+0x1e>
200015e4:	40000737          	lui	a4,0x40000
200015e8:	0b072703          	lw	a4,176(a4) # 400000b0 <__StackTop+0x1fffc0b0>
200015ec:	8f1d                	sub	a4,a4,a5
200015ee:	000287b7          	lui	a5,0x28
200015f2:	17ed                	addi	a5,a5,-5 # 27ffb <__RAM_SIZE+0x23ffb>
200015f4:	0ce7f963          	bgeu	a5,a4,200016c6 <calc_hp_offset_at_curr_temp+0xec>
200015f8:	1101                	addi	sp,sp,-32
200015fa:	ce06                	sw	ra,28(sp)
200015fc:	cc22                	sw	s0,24(sp)
200015fe:	ca26                	sw	s1,20(sp)
20001600:	400807b7          	lui	a5,0x40080
20001604:	47d4                	lw	a3,12(a5)
20001606:	40040437          	lui	s0,0x40040
2000160a:	4018                	lw	a4,0(s0)
2000160c:	c03a                	sw	a4,0(sp)
2000160e:	4050                	lw	a2,4(s0)
20001610:	c232                	sw	a2,4(sp)
20001612:	502c                	lw	a1,96(s0)
20001614:	c42e                	sw	a1,8(sp)
20001616:	47d8                	lw	a4,12(a5)
20001618:	00876713          	ori	a4,a4,8
2000161c:	c7d8                	sw	a4,12(a5)
2000161e:	5828                	lw	a0,112(s0)
20001620:	c62a                	sw	a0,12(sp)
20001622:	40000637          	lui	a2,0x40000
20001626:	560c                	lw	a1,40(a2)
20001628:	5838                	lw	a4,112(s0)
2000162a:	00176713          	ori	a4,a4,1
2000162e:	d838                	sw	a4,112(s0)
20001630:	420024b7          	lui	s1,0x42002
20001634:	3ff00713          	li	a4,1023
20001638:	c0d8                	sw	a4,4(s1)
2000163a:	6721                	lui	a4,0x8
2000163c:	c82e                	sw	a1,16(sp)
2000163e:	8f4d                	or	a4,a4,a1
20001640:	d618                	sw	a4,40(a2)
20001642:	c7d4                	sw	a3,12(a5)
20001644:	3f39                	jal	20001562 <trigger_gpadc_temp_sampling>
20001646:	4521                	li	a0,8
20001648:	fdaff0ef          	jal	20000e22 <delay_us>
2000164c:	547c                	lw	a5,108(s0)
2000164e:	20002737          	lui	a4,0x20002
20001652:	0cc74703          	lbu	a4,204(a4) # 200020cc <g_rf_cfg+0x8>
20001656:	8f99                	sub	a5,a5,a4
20001658:	0791                	addi	a5,a5,4 # 40080004 <__StackTop+0x2007c004>
2000165a:	4037d713          	srai	a4,a5,0x3
2000165e:	200027b7          	lui	a5,0x20002
20001662:	f607a783          	lw	a5,-160(a5) # 20001f60 <g_otp_cfg+0x2c>
20001666:	83bd                	srli	a5,a5,0xf
20001668:	8bfd                	andi	a5,a5,31
2000166a:	02e787b3          	mul	a5,a5,a4
2000166e:	0795                	addi	a5,a5,5
20001670:	4729                	li	a4,10
20001672:	02e7c7b3          	div	a5,a5,a4
20001676:	20002737          	lui	a4,0x20002
2000167a:	0af72e23          	sw	a5,188(a4) # 200020bc <g_hp_offset>
2000167e:	400006b7          	lui	a3,0x40000
20001682:	0b06a703          	lw	a4,176(a3) # 400000b0 <__StackTop+0x1fffc0b0>
20001686:	200027b7          	lui	a5,0x20002
2000168a:	08e7ae23          	sw	a4,156(a5) # 2000209c <aon_tick.0>
2000168e:	0e84a783          	lw	a5,232(s1) # 420020e8 <__StackTop+0x21ffe0e8>
20001692:	9bf9                	andi	a5,a5,-2
20001694:	0ef4a423          	sw	a5,232(s1)
20001698:	06042023          	sw	zero,96(s0) # 40040060 <__StackTop+0x2003c060>
2000169c:	06042823          	sw	zero,112(s0)
200016a0:	40dc                	lw	a5,4(s1)
200016a2:	9bf9                	andi	a5,a5,-2
200016a4:	c0dc                	sw	a5,4(s1)
200016a6:	4702                	lw	a4,0(sp)
200016a8:	c018                	sw	a4,0(s0)
200016aa:	4612                	lw	a2,4(sp)
200016ac:	c050                	sw	a2,4(s0)
200016ae:	47a2                	lw	a5,8(sp)
200016b0:	d03c                	sw	a5,96(s0)
200016b2:	4532                	lw	a0,12(sp)
200016b4:	d828                	sw	a0,112(s0)
200016b6:	45c2                	lw	a1,16(sp)
200016b8:	d68c                	sw	a1,40(a3)
200016ba:	547c                	lw	a5,108(s0)
200016bc:	40f2                	lw	ra,28(sp)
200016be:	4462                	lw	s0,24(sp)
200016c0:	44d2                	lw	s1,20(sp)
200016c2:	6105                	addi	sp,sp,32
200016c4:	8082                	ret
200016c6:	8082                	ret

200016c8 <RF_OnChip_Cfg_KVCO_Cal_val>:
200016c8:	1171                	addi	sp,sp,-4
200016ca:	6785                	lui	a5,0x1
200016cc:	80478793          	addi	a5,a5,-2044 # 804 <__STACK_SIZE+0x504>
200016d0:	00f11023          	sh	a5,0(sp)
200016d4:	4789                	li	a5,2
200016d6:	00f10123          	sb	a5,2(sp)
200016da:	832e                	mv	t1,a1
200016dc:	005c                	addi	a5,sp,4
200016de:	97ae                	add	a5,a5,a1
200016e0:	ffc78603          	lb	a2,-4(a5)
200016e4:	47c9                	li	a5,18
200016e6:	06a7e263          	bltu	a5,a0,2000174a <RF_OnChip_Cfg_KVCO_Cal_val+0x82>
200016ea:	47a1                	li	a5,8
200016ec:	00a7e763          	bltu	a5,a0,200016fa <RF_OnChip_Cfg_KVCO_Cal_val+0x32>
200016f0:	00161713          	slli	a4,a2,0x1
200016f4:	01871613          	slli	a2,a4,0x18
200016f8:	8661                	srai	a2,a2,0x18
200016fa:	4785                	li	a5,1
200016fc:	10f58d63          	beq	a1,a5,20001816 <RF_OnChip_Cfg_KVCO_Cal_val+0x14e>
20001700:	4581                	li	a1,0
20001702:	00159793          	slli	a5,a1,0x1
20001706:	97ae                	add	a5,a5,a1
20001708:	200025b7          	lui	a1,0x20002
2000170c:	0b058593          	addi	a1,a1,176 # 200020b0 <g_hp>
20001710:	95be                	add	a1,a1,a5
20001712:	959a                	add	a1,a1,t1
20001714:	0005c703          	lbu	a4,0(a1)
20001718:	200027b7          	lui	a5,0x20002
2000171c:	0bc7a683          	lw	a3,188(a5) # 200020bc <g_hp_offset>
20001720:	96ba                	add	a3,a3,a4
20001722:	420015b7          	lui	a1,0x42001
20001726:	5188                	lw	a0,32(a1)
20001728:	77c1                	lui	a5,0xffff0
2000172a:	8d7d                	and	a0,a0,a5
2000172c:	20000737          	lui	a4,0x20000
20001730:	38470713          	addi	a4,a4,900 # 20000384 <g_lp>
20001734:	971a                	add	a4,a4,t1
20001736:	00074783          	lbu	a5,0(a4)
2000173a:	07a2                	slli	a5,a5,0x8
2000173c:	00d60733          	add	a4,a2,a3
20001740:	8fd9                	or	a5,a5,a4
20001742:	8fc9                	or	a5,a5,a0
20001744:	d19c                	sw	a5,32(a1)
20001746:	0111                	addi	sp,sp,4
20001748:	8082                	ret
2000174a:	03a00793          	li	a5,58
2000174e:	02a7f563          	bgeu	a5,a0,20001778 <RF_OnChip_Cfg_KVCO_Cal_val+0xb0>
20001752:	04400793          	li	a5,68
20001756:	00a7f763          	bgeu	a5,a0,20001764 <RF_OnChip_Cfg_KVCO_Cal_val+0x9c>
2000175a:	00161713          	slli	a4,a2,0x1
2000175e:	01871613          	slli	a2,a4,0x18
20001762:	8661                	srai	a2,a2,0x18
20001764:	40c00733          	neg	a4,a2
20001768:	01871613          	slli	a2,a4,0x18
2000176c:	8661                	srai	a2,a2,0x18
2000176e:	4785                	li	a5,1
20001770:	04f58963          	beq	a1,a5,200017c2 <RF_OnChip_Cfg_KVCO_Cal_val+0xfa>
20001774:	4589                	li	a1,2
20001776:	b771                	j	20001702 <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
20001778:	fed50793          	addi	a5,a0,-19
2000177c:	0ff7f793          	zext.b	a5,a5
20001780:	4735                	li	a4,13
20001782:	00f77b63          	bgeu	a4,a5,20001798 <RF_OnChip_Cfg_KVCO_Cal_val+0xd0>
20001786:	4769                	li	a4,26
20001788:	0af76463          	bltu	a4,a5,20001830 <RF_OnChip_Cfg_KVCO_Cal_val+0x168>
2000178c:	4705                	li	a4,1
2000178e:	00e58f63          	beq	a1,a4,200017ac <RF_OnChip_Cfg_KVCO_Cal_val+0xe4>
20001792:	4601                	li	a2,0
20001794:	4585                	li	a1,1
20001796:	b7b5                	j	20001702 <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
20001798:	4705                	li	a4,1
2000179a:	00e58563          	beq	a1,a4,200017a4 <RF_OnChip_Cfg_KVCO_Cal_val+0xdc>
2000179e:	4601                	li	a2,0
200017a0:	4581                	li	a1,0
200017a2:	b785                	j	20001702 <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
200017a4:	4711                	li	a4,4
200017a6:	06f77563          	bgeu	a4,a5,20001810 <RF_OnChip_Cfg_KVCO_Cal_val+0x148>
200017aa:	4581                	li	a1,0
200017ac:	fdf50513          	addi	a0,a0,-33
200017b0:	0ff57513          	zext.b	a0,a0
200017b4:	470d                	li	a4,3
200017b6:	4601                	li	a2,0
200017b8:	06a77063          	bgeu	a4,a0,20001818 <RF_OnChip_Cfg_KVCO_Cal_val+0x150>
200017bc:	a031                	j	200017c8 <RF_OnChip_Cfg_KVCO_Cal_val+0x100>
200017be:	4589                	li	a1,2
200017c0:	b7f5                	j	200017ac <RF_OnChip_Cfg_KVCO_Cal_val+0xe4>
200017c2:	02800793          	li	a5,40
200017c6:	4589                	li	a1,2
200017c8:	fe578713          	addi	a4,a5,-27 # fffeffe5 <__StackTop+0xdffebfe5>
200017cc:	0ff77713          	zext.b	a4,a4
200017d0:	468d                	li	a3,3
200017d2:	04e6f363          	bgeu	a3,a4,20001818 <RF_OnChip_Cfg_KVCO_Cal_val+0x150>
200017d6:	ff678713          	addi	a4,a5,-10
200017da:	0ff77713          	zext.b	a4,a4
200017de:	468d                	li	a3,3
200017e0:	00e6fc63          	bgeu	a3,a4,200017f8 <RF_OnChip_Cfg_KVCO_Cal_val+0x130>
200017e4:	fe978713          	addi	a4,a5,-23
200017e8:	0ff77713          	zext.b	a4,a4
200017ec:	00e6f663          	bgeu	a3,a4,200017f8 <RF_OnChip_Cfg_KVCO_Cal_val+0x130>
200017f0:	02300713          	li	a4,35
200017f4:	f0f777e3          	bgeu	a4,a5,20001702 <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
200017f8:	00159793          	slli	a5,a1,0x1
200017fc:	97ae                	add	a5,a5,a1
200017fe:	200025b7          	lui	a1,0x20002
20001802:	0b058593          	addi	a1,a1,176 # 200020b0 <g_hp>
20001806:	95be                	add	a1,a1,a5
20001808:	0015c703          	lbu	a4,1(a1)
2000180c:	1779                	addi	a4,a4,-2
2000180e:	b729                	j	20001718 <RF_OnChip_Cfg_KVCO_Cal_val+0x50>
20001810:	4601                	li	a2,0
20001812:	4581                	li	a1,0
20001814:	a011                	j	20001818 <RF_OnChip_Cfg_KVCO_Cal_val+0x150>
20001816:	4581                	li	a1,0
20001818:	00159793          	slli	a5,a1,0x1
2000181c:	97ae                	add	a5,a5,a1
2000181e:	200025b7          	lui	a1,0x20002
20001822:	0b058593          	addi	a1,a1,176 # 200020b0 <g_hp>
20001826:	95be                	add	a1,a1,a5
20001828:	0015c703          	lbu	a4,1(a1)
2000182c:	0709                	addi	a4,a4,2
2000182e:	b5ed                	j	20001718 <RF_OnChip_Cfg_KVCO_Cal_val+0x50>
20001830:	4705                	li	a4,1
20001832:	f8e586e3          	beq	a1,a4,200017be <RF_OnChip_Cfg_KVCO_Cal_val+0xf6>
20001836:	4601                	li	a2,0
20001838:	4589                	li	a1,2
2000183a:	b5e1                	j	20001702 <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>

2000183c <RF_OnChip_Corner_Cal_Cfg>:
2000183c:	1151                	addi	sp,sp,-12
2000183e:	c406                	sw	ra,8(sp)
20001840:	28dd                	jal	20001936 <omw_rf_cal_apply_core>
20001842:	40a2                	lw	ra,8(sp)
20001844:	0131                	addi	sp,sp,12
20001846:	8082                	ret

20001848 <RF_OnChip_DCOC_Cal_Bw_Cfg>:
20001848:	200027b7          	lui	a5,0x20002
2000184c:	0ac7c783          	lbu	a5,172(a5) # 200020ac <cur_bw>
20001850:	00a78663          	beq	a5,a0,2000185c <RF_OnChip_DCOC_Cal_Bw_Cfg+0x14>
20001854:	200027b7          	lui	a5,0x20002
20001858:	0aa78623          	sb	a0,172(a5) # 200020ac <cur_bw>
2000185c:	8082                	ret

2000185e <RF_OnChip_DCOC_Cal_Cfg>:
2000185e:	200027b7          	lui	a5,0x20002
20001862:	577d                	li	a4,-1
20001864:	0ae78623          	sb	a4,172(a5) # 200020ac <cur_bw>
20001868:	8082                	ret

2000186a <RF_OnChip_RC_Cal_Cfg>:
2000186a:	8082                	ret

2000186c <RF_OnChip_KVCO_Cal_Cfg>:
2000186c:	8082                	ret

2000186e <RF_OnChip_Base_Init>:
2000186e:	1151                	addi	sp,sp,-12
20001870:	c406                	sw	ra,8(sp)
20001872:	c222                	sw	s0,4(sp)
20001874:	c026                	sw	s1,0(sp)
20001876:	42002437          	lui	s0,0x42002
2000187a:	441c                	lw	a5,8(s0)
2000187c:	fc07f793          	andi	a5,a5,-64
20001880:	01e7e793          	ori	a5,a5,30
20001884:	c41c                	sw	a5,8(s0)
20001886:	479d                	li	a5,7
20001888:	c85c                	sw	a5,20(s0)
2000188a:	4c5c                	lw	a5,28(s0)
2000188c:	7771                	lui	a4,0xffffc
2000188e:	0741                	addi	a4,a4,16 # ffffc010 <__StackTop+0xdfff8010>
20001890:	8ff9                	and	a5,a5,a4
20001892:	6711                	lui	a4,0x4
20001894:	f8870713          	addi	a4,a4,-120 # 3f88 <__STACK_SIZE+0x3c88>
20001898:	8fd9                	or	a5,a5,a4
2000189a:	cc5c                	sw	a5,28(s0)
2000189c:	420014b7          	lui	s1,0x42001
200018a0:	509c                	lw	a5,32(s1)
200018a2:	ff010737          	lui	a4,0xff010
200018a6:	177d                	addi	a4,a4,-1 # ff00ffff <__StackTop+0xdf00bfff>
200018a8:	8ff9                	and	a5,a5,a4
200018aa:	00140737          	lui	a4,0x140
200018ae:	8fd9                	or	a5,a5,a4
200018b0:	d09c                	sw	a5,32(s1)
200018b2:	47b1                	li	a5,12
200018b4:	14f4a823          	sw	a5,336(s1) # 42001150 <__StackTop+0x21ffd150>
200018b8:	405c                	lw	a5,4(s0)
200018ba:	2007e793          	ori	a5,a5,512
200018be:	c05c                	sw	a5,4(s0)
200018c0:	400007b7          	lui	a5,0x40000
200018c4:	470d                	li	a4,3
200018c6:	30e7a023          	sw	a4,768(a5) # 40000300 <__StackTop+0x1fffc300>
200018ca:	0e042783          	lw	a5,224(s0) # 420020e0 <__StackTop+0x21ffe0e0>
200018ce:	e3f7f793          	andi	a5,a5,-449
200018d2:	0c07e793          	ori	a5,a5,192
200018d6:	0ef42023          	sw	a5,224(s0)
200018da:	0e442783          	lw	a5,228(s0)
200018de:	e1f7f793          	andi	a5,a5,-481
200018e2:	1607e793          	ori	a5,a5,352
200018e6:	0ef42223          	sw	a5,228(s0)
200018ea:	0d442783          	lw	a5,212(s0)
200018ee:	6705                	lui	a4,0x1
200018f0:	80070713          	addi	a4,a4,-2048 # 800 <__STACK_SIZE+0x500>
200018f4:	8fd9                	or	a5,a5,a4
200018f6:	0cf42a23          	sw	a5,212(s0)
200018fa:	34cd                	jal	200013dc <omw_rf_set_high_perf_apply>
200018fc:	0ac42783          	lw	a5,172(s0)
20001900:	eff7f793          	andi	a5,a5,-257
20001904:	0af42623          	sw	a5,172(s0)
20001908:	200007b7          	lui	a5,0x20000
2000190c:	6027c783          	lbu	a5,1538(a5) # 20000602 <rf_wb_sat_th>
20001910:	10f4ac23          	sw	a5,280(s1)
20001914:	6711                	lui	a4,0x4
20001916:	fff70793          	addi	a5,a4,-1 # 3fff <__STACK_SIZE+0x3cff>
2000191a:	12f4a823          	sw	a5,304(s1)
2000191e:	40a2                	lw	ra,8(sp)
20001920:	4412                	lw	s0,4(sp)
20001922:	4482                	lw	s1,0(sp)
20001924:	0131                	addi	sp,sp,12
20001926:	8082                	ret

20001928 <RF_OnChip_Cali_Cfg>:
20001928:	1151                	addi	sp,sp,-12
2000192a:	c406                	sw	ra,8(sp)
2000192c:	3f01                	jal	2000183c <RF_OnChip_Corner_Cal_Cfg>
2000192e:	3f05                	jal	2000185e <RF_OnChip_DCOC_Cal_Cfg>
20001930:	40a2                	lw	ra,8(sp)
20001932:	0131                	addi	sp,sp,12
20001934:	8082                	ret

20001936 <omw_rf_cal_apply_core>:
20001936:	400806b7          	lui	a3,0x40080
2000193a:	1046a603          	lw	a2,260(a3) # 40080104 <__StackTop+0x2007c104>
2000193e:	20002737          	lui	a4,0x20002
20001942:	0c470713          	addi	a4,a4,196 # 200020c4 <g_rf_cfg>
20001946:	00474783          	lbu	a5,4(a4)
2000194a:	078e                	slli	a5,a5,0x3
2000194c:	00574583          	lbu	a1,5(a4)
20001950:	05a2                	slli	a1,a1,0x8
20001952:	8fcd                	or	a5,a5,a1
20001954:	00174583          	lbu	a1,1(a4)
20001958:	05ba                	slli	a1,a1,0xe
2000195a:	8fcd                	or	a5,a5,a1
2000195c:	fffc05b7          	lui	a1,0xfffc0
20001960:	8e6d                	and	a2,a2,a1
20001962:	8fd1                	or	a5,a5,a2
20001964:	6609                	lui	a2,0x2
20001966:	0609                	addi	a2,a2,2 # 2002 <__STACK_SIZE+0x1d02>
20001968:	8fd1                	or	a5,a5,a2
2000196a:	10f6a223          	sw	a5,260(a3)
2000196e:	1106a783          	lw	a5,272(a3)
20001972:	87f7f613          	andi	a2,a5,-1921
20001976:	00774783          	lbu	a5,7(a4)
2000197a:	17f9                	addi	a5,a5,-2
2000197c:	079e                	slli	a5,a5,0x7
2000197e:	8fd1                	or	a5,a5,a2
20001980:	10f6a823          	sw	a5,272(a3)
20001984:	42002637          	lui	a2,0x42002
20001988:	460c                	lw	a1,8(a2)
2000198a:	800807b7          	lui	a5,0x80080
2000198e:	87f78793          	addi	a5,a5,-1921 # 8007f87f <__StackTop+0x6007b87f>
20001992:	8dfd                	and	a1,a1,a5
20001994:	00274683          	lbu	a3,2(a4)
20001998:	0685                	addi	a3,a3,1
2000199a:	00374783          	lbu	a5,3(a4)
2000199e:	079e                	slli	a5,a5,0x7
200019a0:	00074703          	lbu	a4,0(a4)
200019a4:	076e                	slli	a4,a4,0x1b
200019a6:	8fd9                	or	a5,a5,a4
200019a8:	01369713          	slli	a4,a3,0x13
200019ac:	8fd9                	or	a5,a5,a4
200019ae:	06de                	slli	a3,a3,0x17
200019b0:	8fd5                	or	a5,a5,a3
200019b2:	8fcd                	or	a5,a5,a1
200019b4:	c61c                	sw	a5,8(a2)
200019b6:	8082                	ret

200019b8 <omw_svc_24g_tx_end>:
200019b8:	200027b7          	lui	a5,0x20002
200019bc:	10078ea3          	sb	zero,285(a5) # 2000211d <tx_restart_flag>
200019c0:	200027b7          	lui	a5,0x20002
200019c4:	4705                	li	a4,1
200019c6:	0ee782a3          	sb	a4,229(a5) # 200020e5 <current_tx_rx_switch_flag>
200019ca:	8082                	ret

200019cc <omw_svc_24g_rx_end>:
200019cc:	200027b7          	lui	a5,0x20002
200019d0:	f8478793          	addi	a5,a5,-124 # 20001f84 <rf_2g4_mgr>
200019d4:	02078fa3          	sb	zero,63(a5)
200019d8:	200027b7          	lui	a5,0x20002
200019dc:	10078e23          	sb	zero,284(a5) # 2000211c <rx_restart_flag>
200019e0:	e151                	bnez	a0,20001a64 <omw_svc_24g_rx_end+0x98>
200019e2:	200027b7          	lui	a5,0x20002
200019e6:	0e87a783          	lw	a5,232(a5) # 200020e8 <ptr_rx_data>
200019ea:	cfad                	beqz	a5,20001a64 <omw_svc_24g_rx_end+0x98>
200019ec:	1151                	addi	sp,sp,-12
200019ee:	c406                	sw	ra,8(sp)
200019f0:	c222                	sw	s0,4(sp)
200019f2:	200027b7          	lui	a5,0x20002
200019f6:	11e7c783          	lbu	a5,286(a5) # 2000211e <tx_rx_cfg_mode>
200019fa:	0ff7f793          	zext.b	a5,a5
200019fe:	e7b1                	bnez	a5,20001a4a <omw_svc_24g_rx_end+0x7e>
20001a00:	200027b7          	lui	a5,0x20002
20001a04:	0e878793          	addi	a5,a5,232 # 200020e8 <ptr_rx_data>
20001a08:	4398                	lw	a4,0(a5)
20001a0a:	20002437          	lui	s0,0x20002
20001a0e:	f8440413          	addi	s0,s0,-124 # 20001f84 <rf_2g4_mgr>
20001a12:	01e44683          	lbu	a3,30(s0)
20001a16:	00d70023          	sb	a3,0(a4)
20001a1a:	4398                	lw	a4,0(a5)
20001a1c:	02544683          	lbu	a3,37(s0)
20001a20:	00d700a3          	sb	a3,1(a4)
20001a24:	4388                	lw	a0,0(a5)
20001a26:	439c                	lw	a5,0(a5)
20001a28:	0017c583          	lbu	a1,1(a5)
20001a2c:	0589                	addi	a1,a1,2 # fffc0002 <__StackTop+0xdffbc002>
20001a2e:	0ff5f593          	zext.b	a1,a1
20001a32:	c61fe0ef          	jal	20000692 <rf_2g4_rx_handler>
20001a36:	00040f23          	sb	zero,30(s0)
20001a3a:	020402a3          	sb	zero,37(s0)
20001a3e:	02040323          	sb	zero,38(s0)
20001a42:	40a2                	lw	ra,8(sp)
20001a44:	4412                	lw	s0,4(sp)
20001a46:	0131                	addi	sp,sp,12
20001a48:	8082                	ret
20001a4a:	200027b7          	lui	a5,0x20002
20001a4e:	0e87a503          	lw	a0,232(a5) # 200020e8 <ptr_rx_data>
20001a52:	200007b7          	lui	a5,0x20000
20001a56:	6047d583          	lhu	a1,1540(a5) # 20000604 <rf_2g4_rx_data_length>
20001a5a:	0ff5f593          	zext.b	a1,a1
20001a5e:	c35fe0ef          	jal	20000692 <rf_2g4_rx_handler>
20001a62:	b7c5                	j	20001a42 <omw_svc_24g_rx_end+0x76>
20001a64:	8082                	ret
	...
