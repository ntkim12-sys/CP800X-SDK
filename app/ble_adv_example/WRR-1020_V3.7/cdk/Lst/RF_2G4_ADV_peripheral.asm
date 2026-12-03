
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
10000048:	1bd020ef          	jal	10002a04 <sys_entry>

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

100000b4 <create_unique_id>:
 */
uint8_t create_unique_id(void)
{
    // 从 1~255 遍历，找一个不在队列里的ID
    for (uint8_t id = 1; id < 255; id++) {
        if (id_map[id] == 0) { 
100000b4:	200027b7          	lui	a5,0x20002
{
100000b8:	4505                	li	a0,1
        if (id_map[id] == 0) { 
100000ba:	8b478793          	addi	a5,a5,-1868 # 200018b4 <id_map>
    for (uint8_t id = 1; id < 255; id++) {
100000be:	0ff00713          	li	a4,255
        if (id_map[id] == 0) { 
100000c2:	00a786b3          	add	a3,a5,a0
100000c6:	0006c683          	lbu	a3,0(a3)
100000ca:	c691                	beqz	a3,100000d6 <create_unique_id+0x22>
    for (uint8_t id = 1; id < 255; id++) {
100000cc:	0505                	addi	a0,a0,1
100000ce:	fee51ae3          	bne	a0,a4,100000c2 <create_unique_id+0xe>
            return id;  // 找到 → 直接用
        }
    }

    // 满了 → 返回 0（表示满了，你可以选择丢弃或覆盖最旧）
    return 0;
100000d2:	4501                	li	a0,0
100000d4:	8082                	ret
100000d6:	0ff57513          	zext.b	a0,a0
}
100000da:	8082                	ret

100000dc <queue_pop_oldest>:
}

static inline void queue_pop_oldest(void)
{
    // 弹出最旧一条（队头），同时清掉它的去重位
    if (q_cnt == 0)
100000dc:	200027b7          	lui	a5,0x20002
100000e0:	8b478793          	addi	a5,a5,-1868 # 200018b4 <id_map>
100000e4:	1007c583          	lbu	a1,256(a5)
100000e8:	c5a1                	beqz	a1,10000130 <queue_pop_oldest+0x54>
    {
        return;
    }
    id_map[data_history[q_head].data_id] &= (uint8_t)~DEDUP_TYPE_BIT(data_history[q_head].ev);
100000ea:	1017c683          	lbu	a3,257(a5)
100000ee:	4705                	li	a4,1
    data_history[q_head].valid = 0;
    q_head = (q_head + 1) % MAX_HISTORY_NUM;
    q_cnt--;
100000f0:	15fd                	addi	a1,a1,-1
    id_map[data_history[q_head].data_id] &= (uint8_t)~DEDUP_TYPE_BIT(data_history[q_head].ev);
100000f2:	00369613          	slli	a2,a3,0x3
100000f6:	963e                	add	a2,a2,a5
100000f8:	10864503          	lbu	a0,264(a2)
100000fc:	10964303          	lbu	t1,265(a2)
    q_head = (q_head + 1) % MAX_HISTORY_NUM;
10000100:	0685                	addi	a3,a3,1
    id_map[data_history[q_head].data_id] &= (uint8_t)~DEDUP_TYPE_BIT(data_history[q_head].ev);
10000102:	953e                	add	a0,a0,a5
10000104:	00737313          	andi	t1,t1,7
10000108:	00671733          	sll	a4,a4,t1
1000010c:	00054303          	lbu	t1,0(a0)
10000110:	fff74713          	not	a4,a4
    data_history[q_head].valid = 0;
10000114:	10060523          	sb	zero,266(a2)
    id_map[data_history[q_head].data_id] &= (uint8_t)~DEDUP_TYPE_BIT(data_history[q_head].ev);
10000118:	00677733          	and	a4,a4,t1
1000011c:	00e50023          	sb	a4,0(a0)
    q_head = (q_head + 1) % MAX_HISTORY_NUM;
10000120:	03000713          	li	a4,48
10000124:	02e6e6b3          	rem	a3,a3,a4
    q_cnt--;
10000128:	10b78023          	sb	a1,256(a5)
    q_head = (q_head + 1) % MAX_HISTORY_NUM;
1000012c:	10d780a3          	sb	a3,257(a5)
}
10000130:	8082                	ret

10000132 <add_data_id>:
{
10000132:	1131                	addi	sp,sp,-20
    return q_cnt >= MAX_HISTORY_NUM;
10000134:	200027b7          	lui	a5,0x20002
{
10000138:	c622                	sw	s0,12(sp)
1000013a:	c426                	sw	s1,8(sp)
1000013c:	c806                	sw	ra,16(sp)
    return q_cnt >= MAX_HISTORY_NUM;
1000013e:	8b478493          	addi	s1,a5,-1868 # 200018b4 <id_map>
    if(queue_is_full())
10000142:	1004c683          	lbu	a3,256(s1)
{
10000146:	c02e                	sw	a1,0(sp)
    if(queue_is_full())
10000148:	02f00713          	li	a4,47
{
1000014c:	842a                	mv	s0,a0
    if(queue_is_full())
1000014e:	00d77363          	bgeu	a4,a3,10000154 <add_data_id+0x22>
        queue_pop_oldest();         // 淘汰最旧ID，queue_pop_oldest 内部已清对应去重位
10000152:	3769                	jal	100000dc <queue_pop_oldest>

static inline void queue_push(history_item_t item)
{
    // 满则先淘汰最旧
    if(queue_is_full())
10000154:	1004c603          	lbu	a2,256(s1)
10000158:	02f00693          	li	a3,47
uint32_t _u32_tick = 0;

/******************************************************************************************/
uint32_t hal_clock_get_system_tick(void)
{
    return _u32_tick;
1000015c:	2844a703          	lw	a4,644(s1)
10000160:	00c6f563          	bgeu	a3,a2,1000016a <add_data_id+0x38>
10000164:	c23a                	sw	a4,4(sp)
    {
        queue_pop_oldest();
10000166:	3f9d                	jal	100000dc <queue_pop_oldest>
10000168:	4712                	lw	a4,4(sp)
    }
    data_history[q_tail] = item;
1000016a:	2884c683          	lbu	a3,648(s1)
1000016e:	4782                	lw	a5,0(sp)
10000170:	10448613          	addi	a2,s1,260
10000174:	00369593          	slli	a1,a3,0x3
10000178:	962e                	add	a2,a2,a1
1000017a:	c218                	sw	a4,0(a2)
1000017c:	4705                	li	a4,1
1000017e:	00f60223          	sb	a5,4(a2)
10000182:	008602a3          	sb	s0,5(a2)
10000186:	00e60323          	sb	a4,6(a2)
    data_history[q_tail].valid = 1;
    q_tail = (q_tail + 1) % MAX_HISTORY_NUM;
1000018a:	96ba                	add	a3,a3,a4
1000018c:	03000613          	li	a2,48
10000190:	02c6e6b3          	rem	a3,a3,a2
    id_map[id] |= DEDUP_TYPE_BIT(ev);   // 标记 (事件类型,ID) 已存在
10000194:	97a6                	add	a5,a5,s1
10000196:	881d                	andi	s0,s0,7
    q_tail = (q_tail + 1) % MAX_HISTORY_NUM;
10000198:	28d48423          	sb	a3,648(s1)
    q_cnt++;
1000019c:	1004c683          	lbu	a3,256(s1)
100001a0:	96ba                	add	a3,a3,a4
100001a2:	10d48023          	sb	a3,256(s1)
    id_map[id] |= DEDUP_TYPE_BIT(ev);   // 标记 (事件类型,ID) 已存在
100001a6:	0007c683          	lbu	a3,0(a5)
100001aa:	00871733          	sll	a4,a4,s0
100001ae:	8f55                	or	a4,a4,a3
100001b0:	00e78023          	sb	a4,0(a5)
}
100001b4:	40c2                	lw	ra,16(sp)
100001b6:	4432                	lw	s0,12(sp)
100001b8:	44a2                	lw	s1,8(sp)
100001ba:	0151                	addi	sp,sp,20
100001bc:	8082                	ret

100001be <event_send>:
 * @return 无
 * @note 将事件写入队列
 */
void event_send(uint8_t type, uint32_t data)
{
	event_queue[write_idx].type = type;
100001be:	200026b7          	lui	a3,0x20002
100001c2:	8b468693          	addi	a3,a3,-1868 # 200018b4 <id_map>
100001c6:	2896c703          	lbu	a4,649(a3)
100001ca:	47b1                	li	a5,12
100001cc:	02f707b3          	mul	a5,a4,a5
	event_queue[write_idx].data = data;
	event_queue[write_idx].group = 0;
	event_queue[write_idx].ev = 0;
	event_queue[write_idx].id = 0;
	event_queue[write_idx].press = 0;
	write_idx = (write_idx + 1) % EVENT_QUEUE_MAX;
100001d0:	0705                	addi	a4,a4,1
	event_queue[write_idx].type = type;
100001d2:	97b6                	add	a5,a5,a3
100001d4:	28a78623          	sb	a0,652(a5)
	event_queue[write_idx].data = data;
100001d8:	28b7a823          	sw	a1,656(a5)
	event_queue[write_idx].group = 0;
100001dc:	2807aa23          	sw	zero,660(a5)
	write_idx = (write_idx + 1) % EVENT_QUEUE_MAX;
100001e0:	47d1                	li	a5,20
100001e2:	02f76733          	rem	a4,a4,a5
100001e6:	28e684a3          	sb	a4,649(a3)
}
100001ea:	8082                	ret

100001ec <radar_event_condition>:
uint8_t radar_event_condition(void)
{
	//is_already 初始化		param_get_mode() == PARAM_SENSOR_MODE  感应模式下才需要进入触发模式
	//light_off_lock == 0) && (light_dim_lock == 0 闭锁
	//(dev_get_ls_status() == LIGHT_SENSOR_DARK) || (dev_get_light_status() != LIGHT_STATUS_ON_DIM && dev_get_light_status() != LIGHT_STATUS_FILCK)  光敏判断以及在LIGHT_STATUS_ON_FULL状态不需要判断光敏同时在LIGHT_STATUS_FILCK状态也不能进入
	return (is_already && (param_get_mode() == PARAM_SENSOR_MODE) && (light_off_lock == 0) && (light_dim_lock == 0) && (((dev_get_ls_status() == LIGHT_SENSOR_DARK) || (dev_get_light_status() == LIGHT_STATUS_ON_FULL) || (dev_get_light_status() == LIGHT_STATUS_ON_TRG)) && (dev_get_light_status() != LIGHT_STATUS_FILCK)));
100001ec:	200027b7          	lui	a5,0x20002
100001f0:	8b478793          	addi	a5,a5,-1868 # 200018b4 <id_map>
100001f4:	37c7c703          	lbu	a4,892(a5)
100001f8:	4501                	li	a0,0
100001fa:	cb05                	beqz	a4,1000022a <radar_event_condition+0x3e>
100001fc:	3807c683          	lbu	a3,896(a5)
10000200:	4705                	li	a4,1
10000202:	02e69463          	bne	a3,a4,1000022a <radar_event_condition+0x3e>
10000206:	3947c703          	lbu	a4,916(a5)
1000020a:	3957c603          	lbu	a2,917(a5)
1000020e:	8f51                	or	a4,a4,a2
10000210:	ef09                	bnez	a4,1000022a <radar_event_condition+0x3e>
	light_status = LIGHT_STATUS_OFF;
}

light_status_t dev_get_light_status(void)
{
	return light_status;
10000212:	3987a703          	lw	a4,920(a5)
10000216:	39c7a783          	lw	a5,924(a5)
1000021a:	c789                	beqz	a5,10000224 <radar_event_condition+0x38>
1000021c:	fff70793          	addi	a5,a4,-1
10000220:	00f6e563          	bltu	a3,a5,1000022a <radar_event_condition+0x3e>
10000224:	1771                	addi	a4,a4,-4
10000226:	00e03533          	snez	a0,a4
}
1000022a:	8082                	ret

1000022c <light_avg_filter>:

// 4点滑动均值滤波
static uint32_t light_avg_filter(uint32_t raw_val)
{
    uint32_t sum = 0;
    light_avg_buf[light_avg_idx++] = raw_val;
1000022c:	200027b7          	lui	a5,0x20002
10000230:	8b478793          	addi	a5,a5,-1868 # 200018b4 <id_map>
10000234:	3a07c703          	lbu	a4,928(a5)
10000238:	00271693          	slli	a3,a4,0x2
1000023c:	0705                	addi	a4,a4,1
1000023e:	96be                	add	a3,a3,a5
    light_avg_idx %= LIGHT_AVG_WIN;
10000240:	8b0d                	andi	a4,a4,3
10000242:	3ae78023          	sb	a4,928(a5)
    light_avg_buf[light_avg_idx++] = raw_val;
10000246:	3aa6a223          	sw	a0,932(a3)
    
    for(uint8_t i = 0; i < LIGHT_AVG_WIN; i++)
    {
        sum += light_avg_buf[i];
1000024a:	38078793          	addi	a5,a5,896
1000024e:	5798                	lw	a4,40(a5)
10000250:	53c8                	lw	a0,36(a5)
10000252:	953a                	add	a0,a0,a4
10000254:	57d8                	lw	a4,44(a5)
10000256:	5b9c                	lw	a5,48(a5)
10000258:	953a                	add	a0,a0,a4
1000025a:	953e                	add	a0,a0,a5
    }
    return sum / LIGHT_AVG_WIN;
}
1000025c:	8109                	srli	a0,a0,0x2
1000025e:	8082                	ret

10000260 <clkcal_delayms>:
{
    unsigned int ts, td, tl;
    tl = d*32;  // Convert ms to RTC ticks (32us units)
    if(tl < 2) tl = 2;
    
    ts = SYS_CTRL->AON_RTC;
10000260:	400007b7          	lui	a5,0x40000
10000264:	0b07a703          	lw	a4,176(a5) # 400000b0 <__StackTop+0x1fffc0b0>
    tl = d*32;  // Convert ms to RTC ticks (32us units)
10000268:	0516                	slli	a0,a0,0x5
    td = ts + tl;
1000026a:	953a                	add	a0,a0,a4
    
    while(1) 
    {
        tl = SYS_CTRL->AON_RTC;
1000026c:	0b07a703          	lw	a4,176(a5)
        if(tl >= td) break;
10000270:	fea76ee3          	bltu	a4,a0,1000026c <clkcal_delayms+0xc>
    }
}
10000274:	8082                	ret

10000276 <gpadc_WaitWorkDone>:
//    log_printf("  INFO AONBG readback: %d\n", t);
}
#define CUR_TIME_TICK_US()       (REG_RD(0x42000104))
void gpadc_WaitWorkDone(void)
{
    volatile uint32_t cur_tick = CUR_TIME_TICK_US();
10000276:	420007b7          	lui	a5,0x42000
1000027a:	10478793          	addi	a5,a5,260 # 42000104 <__StackTop+0x21ffc104>
1000027e:	4398                	lw	a4,0(a5)
{
10000280:	1171                	addi	sp,sp,-4
}

FlagStatus gpadc_get_status(uint8_t ADC_FLAG)
{
  FlagStatus bitstatus = RESET;
  if ((uint8_t)(GPADC_DIG->GPADC_INT_CTRL & ADC_FLAG) != (uint8_t)RESET)
10000282:	400406b7          	lui	a3,0x40040
    volatile uint32_t cur_tick = CUR_TIME_TICK_US();
10000286:	c03a                	sw	a4,0(sp)
  if ((uint8_t)(GPADC_DIG->GPADC_INT_CTRL & ADC_FLAG) != (uint8_t)RESET)
10000288:	06068693          	addi	a3,a3,96 # 40040060 <__StackTop+0x2003c060>
    while(gpadc_get_status(GPADC_FLAG_SAMP) == 0 && CUR_TIME_TICK_US() - cur_tick < 2000);
1000028c:	7cf00613          	li	a2,1999
  if ((uint8_t)(GPADC_DIG->GPADC_INT_CTRL & ADC_FLAG) != (uint8_t)RESET)
10000290:	4698                	lw	a4,8(a3)
10000292:	8b09                	andi	a4,a4,2
10000294:	e711                	bnez	a4,100002a0 <gpadc_WaitWorkDone+0x2a>
    while(gpadc_get_status(GPADC_FLAG_SAMP) == 0 && CUR_TIME_TICK_US() - cur_tick < 2000);
10000296:	4398                	lw	a4,0(a5)
10000298:	4582                	lw	a1,0(sp)
1000029a:	8f0d                	sub	a4,a4,a1
1000029c:	fee67ae3          	bgeu	a2,a4,10000290 <gpadc_WaitWorkDone+0x1a>
}
100002a0:	0111                	addi	sp,sp,4
100002a2:	8082                	ret

100002a4 <gpadc_InternalSearchBATVoltageOffset>:
}

static int16_t gpadc_InternalSearchBATVoltageOffset(uint16_t vbat)
{
    int16_t offset;
    if(vbat < 1900){
100002a4:	76b00793          	li	a5,1899
100002a8:	04a7f863          	bgeu	a5,a0,100002f8 <gpadc_InternalSearchBATVoltageOffset+0x54>
        offset = gpadc_batvoltoffset[0];
    }
    else if(vbat > 3250){
100002ac:	6705                	lui	a4,0x1
100002ae:	cb270713          	addi	a4,a4,-846 # cb2 <__STACK_SIZE+0x9b2>
        offset = gpadc_batvoltoffset[14];
100002b2:	57f5                	li	a5,-3
    else if(vbat > 3250){
100002b4:	02a76963          	bltu	a4,a0,100002e6 <gpadc_InternalSearchBATVoltageOffset+0x42>
    }
    else{
        int i = (vbat-1900)/100;
100002b8:	06400793          	li	a5,100
100002bc:	02f547b3          	div	a5,a0,a5
        if((abs(gpadc_batvoltoffset[i+1] - gpadc_batvoltoffset[i])) < 5){
100002c0:	10004737          	lui	a4,0x10004
100002c4:	29070713          	addi	a4,a4,656 # 10004290 <gpadc_batvoltoffset>
100002c8:	4621                	li	a2,8
100002ca:	973e                	add	a4,a4,a5
100002cc:	fee70783          	lb	a5,-18(a4)
100002d0:	fed70703          	lb	a4,-19(a4)
100002d4:	40e786b3          	sub	a3,a5,a4
100002d8:	0691                	addi	a3,a3,4
100002da:	00d66a63          	bltu	a2,a3,100002ee <gpadc_InternalSearchBATVoltageOffset+0x4a>
            offset = (gpadc_batvoltoffset[i] + gpadc_batvoltoffset[i+1]) / 2;
100002de:	97ba                	add	a5,a5,a4
100002e0:	4709                	li	a4,2
100002e2:	02e7c7b3          	div	a5,a5,a4
        }
        else{
            offset = gpadc_batvoltoffset[i] + ((vbat-1900) >> 3);
        }
    }
    vbat = vbat + offset;
100002e6:	953e                	add	a0,a0,a5
    return vbat;
}
100002e8:	0542                	slli	a0,a0,0x10
100002ea:	8541                	srai	a0,a0,0x10
100002ec:	8082                	ret
        int i = (vbat-1900)/100;
100002ee:	89450793          	addi	a5,a0,-1900
            offset = gpadc_batvoltoffset[i] + ((vbat-1900) >> 3);
100002f2:	878d                	srai	a5,a5,0x3
100002f4:	97ba                	add	a5,a5,a4
100002f6:	bfc5                	j	100002e6 <gpadc_InternalSearchBATVoltageOffset+0x42>
        offset = gpadc_batvoltoffset[0];
100002f8:	57dd                	li	a5,-9
100002fa:	b7f5                	j	100002e6 <gpadc_InternalSearchBATVoltageOffset+0x42>

100002fc <timer_disable>:
 * @brief Disable timer peripheral
 * @param TIMERx Timer instance (TIMER0-TIMER7)
 */
void timer_disable(ENUM_TIMER TIMERx)
{
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  &= ~ENABLE;
100002fc:	47d1                	li	a5,20
100002fe:	02f50533          	mul	a0,a0,a5
10000302:	410087b7          	lui	a5,0x41008
10000306:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
10000308:	953e                	add	a0,a0,a5
1000030a:	411c                	lw	a5,0(a0)
1000030c:	9bf9                	andi	a5,a5,-2
1000030e:	c11c                	sw	a5,0(a0)
}
10000310:	8082                	ret

10000312 <dev_radar_timer_stop>:
	  //AT5815_WriteOneByte(0x00,0x01);
}

void dev_radar_timer_stop(void)
{
	radar_timer_status = 0;
10000312:	200027b7          	lui	a5,0x20002
10000316:	8b478793          	addi	a5,a5,-1868 # 200018b4 <id_map>
	radar_timer_stop_tick = hal_clock_get_system_tick();
1000031a:	2847a703          	lw	a4,644(a5)
	timer_disable(TIMER1);
1000031e:	4505                	li	a0,1
	radar_timer_status = 0;
10000320:	3c078a23          	sb	zero,980(a5)
	radar_timer_stop_tick = hal_clock_get_system_tick();
10000324:	3ce7ac23          	sw	a4,984(a5)
	timer_disable(TIMER1);
10000328:	bfd1                	j	100002fc <timer_disable>

1000032a <timer_param_init>:
 * 2. Configure clock source and divider
 * 3. Set operation mode and load values
 * 4. Handle PLL clock special case
 */
void timer_param_init(ENUM_TIMER TIMERx,TIMER_InitTypeDef *timer_struct)
{
1000032a:	1151                	addi	sp,sp,-12
1000032c:	c222                	sw	s0,4(sp)
1000032e:	c026                	sw	s1,0(sp)
10000330:	842e                	mv	s0,a1
10000332:	84aa                	mv	s1,a0
10000334:	c406                	sw	ra,8(sp)
	timer_disable(TIMERx);
10000336:	37d9                	jal	100002fc <timer_disable>
	uint16_t clk = *(volatile uint32_t*)(SYS_CTRL_BASE + 0x30) ;
10000338:	400006b7          	lui	a3,0x40000
1000033c:	5a98                	lw	a4,48(a3)
	clk &= ~(0x3 << (TIMERx * 2));
1000033e:	00149613          	slli	a2,s1,0x1
10000342:	478d                	li	a5,3
10000344:	00c797b3          	sll	a5,a5,a2
10000348:	fff7c793          	not	a5,a5
1000034c:	8ff9                	and	a5,a5,a4
	clk |= (timer_struct->timer_clk << (TIMERx * 2));
1000034e:	00845703          	lhu	a4,8(s0)
10000352:	00c71733          	sll	a4,a4,a2
10000356:	8fd9                	or	a5,a5,a4
10000358:	07c2                	slli	a5,a5,0x10
1000035a:	83c1                	srli	a5,a5,0x10
	*(volatile uint16_t*)(SYS_CTRL_BASE + 0x30) = clk;
1000035c:	02f69823          	sh	a5,48(a3) # 40000030 <__StackTop+0x1fffc030>

	if(timer_struct->timer_clk == TIMER_CLK_SEL_PLL48M)
10000360:	00845703          	lhu	a4,8(s0)
10000364:	4789                	li	a5,2
10000366:	00f71a63          	bne	a4,a5,1000037a <timer_param_init+0x50>
	{
		*(volatile uint8_t*)(0x42002000) |= 2;
1000036a:	42002737          	lui	a4,0x42002
1000036e:	00074783          	lbu	a5,0(a4) # 42002000 <__StackTop+0x21ffe000>
10000372:	0027e793          	ori	a5,a5,2
10000376:	00f70023          	sb	a5,0(a4)
	}

	uint32_t divide = *(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) ;
1000037a:	40000637          	lui	a2,0x40000
1000037e:	5a58                	lw	a4,52(a2)
	divide &= ~(0xf << (TIMERx * 4));
10000380:	00249693          	slli	a3,s1,0x2
10000384:	47bd                	li	a5,15
10000386:	00d797b3          	sll	a5,a5,a3
1000038a:	fff7c793          	not	a5,a5
1000038e:	8ff9                	and	a5,a5,a4
	divide |= (timer_struct->timer_clk_divide << (TIMERx * 4));
10000390:	4458                	lw	a4,12(s0)
10000392:	00d71733          	sll	a4,a4,a3
10000396:	8fd9                	or	a5,a5,a4
	*(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) = divide;

	uint32_t tmpreg;
	tmpreg = timer_struct->timer_pwm_en | timer_struct->timer_pwm0n100_en | timer_struct->timer_mode;
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx)* 0x14) &= 0x05;
10000398:	4751                	li	a4,20
1000039a:	02e48733          	mul	a4,s1,a4
	*(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) = divide;
1000039e:	da5c                	sw	a5,52(a2)
	tmpreg = timer_struct->timer_pwm_en | timer_struct->timer_pwm0n100_en | timer_struct->timer_mode;
100003a0:	00044583          	lbu	a1,0(s0)
100003a4:	00144603          	lbu	a2,1(s0)
100003a8:	00244783          	lbu	a5,2(s0)
100003ac:	8e4d                	or	a2,a2,a1
100003ae:	8e5d                	or	a2,a2,a5
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx)* 0x14) &= 0x05;
100003b0:	410087b7          	lui	a5,0x41008
100003b4:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
100003b6:	97ba                	add	a5,a5,a4
100003b8:	4388                	lw	a0,0(a5)
100003ba:	8915                	andi	a0,a0,5
100003bc:	c388                	sw	a0,0(a5)
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx)* 0x14) |= tmpreg;
100003be:	4388                	lw	a0,0(a5)
100003c0:	8e49                	or	a2,a2,a0
100003c2:	c390                	sw	a2,0(a5)
	*(volatile uint16_t*)(TIMER_BASE + 0x00 + (TIMERx)* 0x14) = timer_struct->timer_loadcount;
100003c4:	410087b7          	lui	a5,0x41008
100003c8:	973e                	add	a4,a4,a5
100003ca:	00445783          	lhu	a5,4(s0)
100003ce:	00f71023          	sh	a5,0(a4)
	if(timer_struct->timer_pwm_en == TIMER_PWM_ENABLE)
100003d2:	47a1                	li	a5,8
100003d4:	00f59b63          	bne	a1,a5,100003ea <timer_param_init+0xc0>
	*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (TIMERx) * 0x4) = timer_struct->timer_loadcount2;
100003d8:	410087b7          	lui	a5,0x41008
100003dc:	0b078793          	addi	a5,a5,176 # 410080b0 <__StackTop+0x210040b0>
100003e0:	96be                	add	a3,a3,a5
100003e2:	00645783          	lhu	a5,6(s0)
100003e6:	00f69023          	sh	a5,0(a3)
}
100003ea:	40a2                	lw	ra,8(sp)
100003ec:	4412                	lw	s0,4(sp)
100003ee:	4482                	lw	s1,0(sp)
100003f0:	0131                	addi	sp,sp,12
100003f2:	8082                	ret

100003f4 <pwm_duty_set>:
 * 
 * @note Maintains total period while updating active/inactive phases
 */
void pwm_duty_set(ENUM_PWM pwm_ch,uint16_t duty_cnt)
{
	uint16_t pwm_cycle = (*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) )+(*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4))+2;
100003f4:	4651                	li	a2,20
100003f6:	02c50633          	mul	a2,a0,a2
100003fa:	104027b7          	lui	a5,0x10402
100003fe:	02c78793          	addi	a5,a5,44 # 1040202c <__etext+0x3fda28>
10000402:	953e                	add	a0,a0,a5
10000404:	41008337          	lui	t1,0x41008
10000408:	00251693          	slli	a3,a0,0x2
1000040c:	9332                	add	t1,t1,a2
1000040e:	00035703          	lhu	a4,0(t1) # 41008000 <__StackTop+0x21004000>
10000412:	0006d783          	lhu	a5,0(a3)
10000416:	973e                	add	a4,a4,a5
	uint32_t tmpreg = *(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_ch)* 0x14);
10000418:	410087b7          	lui	a5,0x41008
1000041c:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
1000041e:	963e                	add	a2,a2,a5
10000420:	4208                	lw	a0,0(a2)
	uint16_t pwm_cycle = (*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) )+(*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4))+2;
10000422:	0742                	slli	a4,a4,0x10
10000424:	8341                	srli	a4,a4,0x10
	
	uint16_t pwm_high_ouput_count = 0;
	uint16_t pwm_low_ouput_count = 0;
	if((duty_cnt == 0)||(duty_cnt == pwm_cycle))
10000426:	e999                	bnez	a1,1000043c <pwm_duty_set+0x48>
	{
		tmpreg |= TIMER_PWM0N100_ENABLE;
		
		pwm_high_ouput_count = (duty_cnt)?(pwm_cycle -2):0;
		pwm_low_ouput_count =  (duty_cnt)?0:(pwm_cycle -2);
10000428:	85ba                	mv	a1,a4
		tmpreg |= TIMER_PWM0N100_ENABLE;
1000042a:	01056513          	ori	a0,a0,16
		pwm_low_ouput_count =  (duty_cnt)?0:(pwm_cycle -2);
1000042e:	4701                	li	a4,0
	{
		tmpreg &= ~TIMER_PWM0N100_ENABLE;
		pwm_high_ouput_count = duty_cnt -1;
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
	}
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_ch)* 0x14) = tmpreg;
10000430:	c208                	sw	a0,0(a2)
	*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) = pwm_low_ouput_count;
10000432:	00b31023          	sh	a1,0(t1)
	*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4) = pwm_high_ouput_count;
10000436:	00e69023          	sh	a4,0(a3)
}
1000043a:	8082                	ret
	uint16_t pwm_cycle = (*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) )+(*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4))+2;
1000043c:	00270793          	addi	a5,a4,2
10000440:	07c2                	slli	a5,a5,0x10
10000442:	83c1                	srli	a5,a5,0x10
	if((duty_cnt == 0)||(duty_cnt == pwm_cycle))
10000444:	00b79663          	bne	a5,a1,10000450 <pwm_duty_set+0x5c>
		tmpreg |= TIMER_PWM0N100_ENABLE;
10000448:	01056513          	ori	a0,a0,16
		pwm_low_ouput_count =  (duty_cnt)?0:(pwm_cycle -2);
1000044c:	4581                	li	a1,0
1000044e:	b7cd                	j	10000430 <pwm_duty_set+0x3c>
		pwm_high_ouput_count = duty_cnt -1;
10000450:	fff58713          	addi	a4,a1,-1
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
10000454:	40b785b3          	sub	a1,a5,a1
10000458:	15fd                	addi	a1,a1,-1
		pwm_high_ouput_count = duty_cnt -1;
1000045a:	0742                	slli	a4,a4,0x10
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
1000045c:	05c2                	slli	a1,a1,0x10
		tmpreg &= ~TIMER_PWM0N100_ENABLE;
1000045e:	993d                	andi	a0,a0,-17
		pwm_high_ouput_count = duty_cnt -1;
10000460:	8341                	srli	a4,a4,0x10
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
10000462:	81c1                	srli	a1,a1,0x10
10000464:	b7f1                	j	10000430 <pwm_duty_set+0x3c>

10000466 <dev_set_light_on_full>:
{
10000466:	1161                	addi	sp,sp,-8
10000468:	c022                	sw	s0,0(sp)
    return app_param.group;
}

uint8_t param_get_on_duty(void)
{
	return app_param.on_duty;
1000046a:	20002437          	lui	s0,0x20002
1000046e:	c206                	sw	ra,4(sp)
10000470:	8b440413          	addi	s0,s0,-1868 # 200018b4 <id_map>
	pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT) * param_get_on_duty() / 100 - 1);
10000474:	39344583          	lbu	a1,915(s0)
10000478:	47f9                	li	a5,30
1000047a:	4511                	li	a0,4
1000047c:	02f585b3          	mul	a1,a1,a5
10000480:	15fd                	addi	a1,a1,-1
10000482:	05c2                	slli	a1,a1,0x10
10000484:	81c1                	srli	a1,a1,0x10
10000486:	37bd                	jal	100003f4 <pwm_duty_set>
	light_status = LIGHT_STATUS_ON_FULL;
10000488:	4785                	li	a5,1
}
1000048a:	4092                	lw	ra,4(sp)
	light_status = LIGHT_STATUS_ON_FULL;
1000048c:	38f42c23          	sw	a5,920(s0)
}
10000490:	4402                	lw	s0,0(sp)
10000492:	0121                	addi	sp,sp,8
10000494:	8082                	ret

10000496 <dev_set_light_on_trg>:
{
10000496:	1161                	addi	sp,sp,-8
10000498:	c022                	sw	s0,0(sp)
	pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * app_param.duty) / 100 - 1);
1000049a:	20002437          	lui	s0,0x20002
{
1000049e:	c206                	sw	ra,4(sp)
	pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * app_param.duty) / 100 - 1);
100004a0:	8b440413          	addi	s0,s0,-1868 # 200018b4 <id_map>
100004a4:	38244583          	lbu	a1,898(s0)
100004a8:	47f9                	li	a5,30
100004aa:	4511                	li	a0,4
100004ac:	02f585b3          	mul	a1,a1,a5
100004b0:	15fd                	addi	a1,a1,-1
100004b2:	05c2                	slli	a1,a1,0x10
100004b4:	81c1                	srli	a1,a1,0x10
100004b6:	3f3d                	jal	100003f4 <pwm_duty_set>
	light_status = LIGHT_STATUS_ON_TRG;
100004b8:	4789                	li	a5,2
}
100004ba:	4092                	lw	ra,4(sp)
	light_status = LIGHT_STATUS_ON_TRG;
100004bc:	38f42c23          	sw	a5,920(s0)
}
100004c0:	4402                	lw	s0,0(sp)
100004c2:	0121                	addi	sp,sp,8
100004c4:	8082                	ret

100004c6 <dev_set_light_on_dim>:
{
100004c6:	1161                	addi	sp,sp,-8
100004c8:	c022                	sw	s0,0(sp)
	pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * app_param.dim_duty) / 100);
100004ca:	20002437          	lui	s0,0x20002
{
100004ce:	c206                	sw	ra,4(sp)
	pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * app_param.dim_duty) / 100);
100004d0:	8b440413          	addi	s0,s0,-1868 # 200018b4 <id_map>
100004d4:	38344583          	lbu	a1,899(s0)
100004d8:	47f9                	li	a5,30
100004da:	4511                	li	a0,4
100004dc:	02f585b3          	mul	a1,a1,a5
100004e0:	3f11                	jal	100003f4 <pwm_duty_set>
	light_status = LIGHT_STATUS_ON_DIM;
100004e2:	478d                	li	a5,3
}
100004e4:	4092                	lw	ra,4(sp)
	light_status = LIGHT_STATUS_ON_DIM;
100004e6:	38f42c23          	sw	a5,920(s0)
}
100004ea:	4402                	lw	s0,0(sp)
100004ec:	0121                	addi	sp,sp,8
100004ee:	8082                	ret

100004f0 <dev_light_ficker_dim>:
	dev_light_ficker_dim();
}

// 在一阶和二阶亮度之间的闪烁函数
void dev_light_ficker_dim(void)
{
100004f0:	1161                	addi	sp,sp,-8
100004f2:	c022                	sw	s0,0(sp)
	blink.remain--;
100004f4:	20002437          	lui	s0,0x20002
{
100004f8:	c206                	sw	ra,4(sp)
	blink.remain--;
100004fa:	8b440413          	addi	s0,s0,-1868 # 200018b4 <id_map>
100004fe:	3dd44783          	lbu	a5,989(s0)
10000502:	17fd                	addi	a5,a5,-1
10000504:	0ff7f793          	zext.b	a5,a5
10000508:	3cf40ea3          	sb	a5,989(s0)
	if (!blink.remain)		// 如果闪烁次数完毕，置为目标状态
1000050c:	ef95                	bnez	a5,10000548 <dev_light_ficker_dim+0x58>
	{
		switch (blink.last_staus) {
1000050e:	3e042783          	lw	a5,992(s0)
10000512:	4709                	li	a4,2
10000514:	02e78663          	beq	a5,a4,10000540 <dev_light_ficker_dim+0x50>
10000518:	00f76963          	bltu	a4,a5,1000052a <dev_light_ficker_dim+0x3a>
1000051c:	e385                	bnez	a5,1000053c <dev_light_ficker_dim+0x4c>
	pwm_duty_set(my_light_pwm.pwm_CH, 0);
1000051e:	4581                	li	a1,0
10000520:	4511                	li	a0,4
10000522:	3dc9                	jal	100003f4 <pwm_duty_set>
	light_status = LIGHT_STATUS_OFF;
10000524:	38042c23          	sw	zero,920(s0)
}
10000528:	a021                	j	10000530 <dev_light_ficker_dim+0x40>
		switch (blink.last_staus) {
1000052a:	470d                	li	a4,3
1000052c:	00e78c63          	beq	a5,a4,10000544 <dev_light_ficker_dim+0x54>
				dev_set_light_off();
				break;
			default:
				break;
		}
		blink.active = 0;
10000530:	3c040e23          	sb	zero,988(s0)
			pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * param_get_dim_duty()) / 100);
		} else {
			pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * param_get_duty()) / 100);
		}
	}
}
10000534:	4092                	lw	ra,4(sp)
10000536:	4402                	lw	s0,0(sp)
10000538:	0121                	addi	sp,sp,8
1000053a:	8082                	ret
				dev_set_light_on_full();
1000053c:	372d                	jal	10000466 <dev_set_light_on_full>
				break;
1000053e:	bfcd                	j	10000530 <dev_light_ficker_dim+0x40>
				dev_set_light_on_trg();
10000540:	3f99                	jal	10000496 <dev_set_light_on_trg>
				break;
10000542:	b7fd                	j	10000530 <dev_light_ficker_dim+0x40>
				dev_set_light_on_dim();
10000544:	3749                	jal	100004c6 <dev_set_light_on_dim>
				break;
10000546:	b7ed                	j	10000530 <dev_light_ficker_dim+0x40>
		if ((blink.phase_on == LIGHT_STATUS_ON_FULL) || (blink.phase_on == LIGHT_STATUS_ON_TRG))
10000548:	3de44783          	lbu	a5,990(s0)
1000054c:	4685                	li	a3,1
1000054e:	4779                	li	a4,30
10000550:	17fd                	addi	a5,a5,-1
10000552:	0ff7f793          	zext.b	a5,a5
10000556:	00f6eb63          	bltu	a3,a5,1000056c <dev_light_ficker_dim+0x7c>
			pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * param_get_dim_duty()) / 100);
1000055a:	38344583          	lbu	a1,899(s0)
			pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * param_get_duty()) / 100);
1000055e:	02e585b3          	mul	a1,a1,a4
}
10000562:	4402                	lw	s0,0(sp)
10000564:	4092                	lw	ra,4(sp)
			pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * param_get_duty()) / 100);
10000566:	4511                	li	a0,4
}
10000568:	0121                	addi	sp,sp,8
			pwm_duty_set(my_light_pwm.pwm_CH, (my_light_pwm.pwm_Cycle_CNT * param_get_duty()) / 100);
1000056a:	b569                	j	100003f4 <pwm_duty_set>
1000056c:	38244583          	lbu	a1,898(s0)
10000570:	b7fd                	j	1000055e <dev_light_ficker_dim+0x6e>

10000572 <print_string_to_buf>:

#if(LOG_ENABLE)

static void print_string_to_buf(uint8_t* uartSndBuf, uint8_t* uartSndBufUseLen, uint8_t* buf, int len)
{
	for(uint8_t i = 0; i < len; i ++)
10000572:	4781                	li	a5,0
	{
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
10000574:	0c700313          	li	t1,199
	for(uint8_t i = 0; i < len; i ++)
10000578:	00d7c363          	blt	a5,a3,1000057e <print_string_to_buf+0xc>
		}
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];

		*uartSndBufUseLen = *uartSndBufUseLen+1;
	}
}
1000057c:	8082                	ret
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
1000057e:	0005c703          	lbu	a4,0(a1)
10000582:	fee36de3          	bltu	t1,a4,1000057c <print_string_to_buf+0xa>
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
10000586:	00f602b3          	add	t0,a2,a5
1000058a:	0002c283          	lbu	t0,0(t0)
1000058e:	972a                	add	a4,a4,a0
	for(uint8_t i = 0; i < len; i ++)
10000590:	0785                	addi	a5,a5,1
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
10000592:	00570023          	sb	t0,0(a4)
		*uartSndBufUseLen = *uartSndBufUseLen+1;
10000596:	0005c703          	lbu	a4,0(a1)
	for(uint8_t i = 0; i < len; i ++)
1000059a:	0ff7f793          	zext.b	a5,a5
		*uartSndBufUseLen = *uartSndBufUseLen+1;
1000059e:	0705                	addi	a4,a4,1
100005a0:	00e58023          	sb	a4,0(a1)
	for(uint8_t i = 0; i < len; i ++)
100005a4:	bfd1                	j	10000578 <print_string_to_buf+0x6>

100005a6 <hal_clock_time_exceed>:
100005a6:	200027b7          	lui	a5,0x20002
uint8_t hal_clock_time_exceed(uint64_t ref, uint32_t span_us)
{
	uint8_t ret = 0;
	uint32_t tick_temp = hal_clock_get_system_tick();

	if(tick_temp >= ref)
100005aa:	b387a783          	lw	a5,-1224(a5) # 20001b38 <_u32_tick>
100005ae:	ed91                	bnez	a1,100005ca <hal_clock_time_exceed+0x24>
100005b0:	00a7ed63          	bltu	a5,a0,100005ca <hal_clock_time_exceed+0x24>
	{
		ret = ((tick_temp - ref) > span_us); 
100005b4:	40a78533          	sub	a0,a5,a0
100005b8:	4705                	li	a4,1
100005ba:	00a7e563          	bltu	a5,a0,100005c4 <hal_clock_time_exceed+0x1e>
100005be:	00a66363          	bltu	a2,a0,100005c4 <hal_clock_time_exceed+0x1e>
100005c2:	4701                	li	a4,0
100005c4:	0ff77513          	zext.b	a0,a4
100005c8:	8082                	ret
	}
	else
	{
		ret = ((0xFFFFFFFF - ref + tick_temp) > span_us);
100005ca:	fff78713          	addi	a4,a5,-1
100005ce:	40a70533          	sub	a0,a4,a0
100005d2:	00f037b3          	snez	a5,a5
100005d6:	40b785b3          	sub	a1,a5,a1
100005da:	00a73733          	sltu	a4,a4,a0
100005de:	4785                	li	a5,1
100005e0:	00e59563          	bne	a1,a4,100005ea <hal_clock_time_exceed+0x44>
100005e4:	00a66363          	bltu	a2,a0,100005ea <hal_clock_time_exceed+0x44>
100005e8:	4781                	li	a5,0
100005ea:	0ff7f513          	zext.b	a0,a5
	}

	return ret;
}
100005ee:	8082                	ret

100005f0 <hal_clock_time_run>:

void hal_clock_time_run(void)
{
	static uint32_t pre_tick = 0;

	uint32_t cur_tick = REG_RD(0x42000104);// (SYS_CTRL->AON_RTC);
100005f0:	420007b7          	lui	a5,0x42000
100005f4:	1047a683          	lw	a3,260(a5) # 42000104 <__StackTop+0x21ffc104>
	
	if(cur_tick >= pre_tick)
100005f8:	200027b7          	lui	a5,0x20002
100005fc:	8b478793          	addi	a5,a5,-1868 # 200018b4 <id_map>
10000600:	2847a703          	lw	a4,644(a5)
10000604:	3e87a583          	lw	a1,1000(a5)
10000608:	9736                	add	a4,a4,a3
1000060a:	8f0d                	sub	a4,a4,a1
		_u32_tick += (cur_tick - pre_tick);
		pre_tick = cur_tick;
	}
	else
	{
		_u32_tick += ( 0xFFFFFFFF- pre_tick + cur_tick);
1000060c:	fff70613          	addi	a2,a4,-1
	if(cur_tick >= pre_tick)
10000610:	00b6e363          	bltu	a3,a1,10000616 <hal_clock_time_run+0x26>
		_u32_tick += (cur_tick - pre_tick);
10000614:	863a                	mv	a2,a4
10000616:	28c7a223          	sw	a2,644(a5)
		pre_tick = cur_tick;
1000061a:	3ed7a423          	sw	a3,1000(a5)
		pre_tick = cur_tick;
	}

}
1000061e:	8082                	ret

10000620 <ir_callback>:
 * @功能: 上报事件至事件队列
 * @参数: 无
 * @返回: 无
 ************************************************************************************************/
static void ir_callback(uint32_t cmd,uint8_t repeat_flag)
{
10000620:	1141                	addi	sp,sp,-16
10000622:	c422                	sw	s0,8(sp)
10000624:	c226                	sw	s1,4(sp)
10000626:	c02e                	sw	a1,0(sp)
10000628:	c606                	sw	ra,12(sp)
1000062a:	84aa                	mv	s1,a0
	hal_clock_time_run();
1000062c:	37d1                	jal	100005f0 <hal_clock_time_run>
	if (repeat_flag)
1000062e:	4582                	lw	a1,0(sp)
    return _u32_tick;
10000630:	20002437          	lui	s0,0x20002
10000634:	8b440413          	addi	s0,s0,-1868 # 200018b4 <id_map>
10000638:	28442703          	lw	a4,644(s0)
1000063c:	c981                	beqz	a1,1000064c <ir_callback+0x2c>
	{
		myPressStatus.ir_last_tick = hal_clock_get_system_tick();
1000063e:	3ee42823          	sw	a4,1008(s0)
		myPressStatus.ir_last_tick = hal_clock_get_system_tick();
		myPressStatus.ir_code = cmd;
		myPressStatus.is_send = 0;
	}
	//event_send(EVENT_IR, cmd);
}
10000642:	40b2                	lw	ra,12(sp)
10000644:	4422                	lw	s0,8(sp)
10000646:	4492                	lw	s1,4(sp)
10000648:	0141                	addi	sp,sp,16
1000064a:	8082                	ret
		if ((myPressStatus.is_send == 0) && myPressStatus.ir_code != 0)
1000064c:	3f944783          	lbu	a5,1017(s0)
10000650:	e795                	bnez	a5,1000067c <ir_callback+0x5c>
10000652:	3f442583          	lw	a1,1012(s0)
10000656:	c19d                	beqz	a1,1000067c <ir_callback+0x5c>
			if (myPressStatus.ir_last_tick - myPressStatus.ir_cmd_tick > 800 * 1000)
10000658:	3ec42683          	lw	a3,1004(s0)
1000065c:	3f042783          	lw	a5,1008(s0)
			event_send(EVENT_IR, myPressStatus.ir_code);
10000660:	4505                	li	a0,1
10000662:	c03a                	sw	a4,0(sp)
			if (myPressStatus.ir_last_tick - myPressStatus.ir_cmd_tick > 800 * 1000)
10000664:	8f95                	sub	a5,a5,a3
10000666:	000c36b7          	lui	a3,0xc3
1000066a:	50068693          	addi	a3,a3,1280 # c3500 <__ROM_SIZE+0x83500>
				myPressStatus.press_statu = IR_KEY_LONG;
1000066e:	00f6b7b3          	sltu	a5,a3,a5
10000672:	0785                	addi	a5,a5,1
10000674:	3ef40c23          	sb	a5,1016(s0)
			event_send(EVENT_IR, myPressStatus.ir_code);
10000678:	3699                	jal	100001be <event_send>
1000067a:	4702                	lw	a4,0(sp)
		myPressStatus.ir_cmd_tick = hal_clock_get_system_tick();
1000067c:	3ee42623          	sw	a4,1004(s0)
		myPressStatus.ir_last_tick = hal_clock_get_system_tick();
10000680:	3ee42823          	sw	a4,1008(s0)
		myPressStatus.ir_code = cmd;
10000684:	3e942a23          	sw	s1,1012(s0)
		myPressStatus.is_send = 0;
10000688:	3e040ca3          	sb	zero,1017(s0)
}
1000068c:	bf5d                	j	10000642 <ir_callback+0x22>

1000068e <df1_iir_filter.constprop.0>:
void df1_iir_filter(df1_inst_t * S, long * pSrc, long * pDst)
1000068e:	1101                	addi	sp,sp,-32
10000690:	cc22                	sw	s0,24(sp)
10000692:	ca26                	sw	s1,20(sp)
10000694:	ce06                	sw	ra,28(sp)
    int32_t shift = (15 - (int32_t)S->postShift); /* Post shift */
10000696:	00c54783          	lbu	a5,12(a0)
1000069a:	473d                	li	a4,15
    uint32_t stage = (uint32_t)S->numStages;      /* Stage loop counter */
1000069c:	00054683          	lbu	a3,0(a0)
    int32_t shift = (15 - (int32_t)S->postShift); /* Post shift */
100006a0:	40f707b3          	sub	a5,a4,a5
100006a4:	4504                	lw	s1,8(a0)
    long *pIn = pSrc;                             /* Source pointer */
100006a6:	20002737          	lui	a4,0x20002
100006aa:	4140                	lw	s0,4(a0)
100006ac:	8b470713          	addi	a4,a4,-1868 # 200018b4 <id_map>
    int32_t shift = (15 - (int32_t)S->postShift); /* Post shift */
100006b0:	c23e                	sw	a5,4(sp)
    long *pIn = pSrc;                             /* Source pointer */
100006b2:	3fc70793          	addi	a5,a4,1020
            Xn = *pIn++;
100006b6:	0007a283          	lw	t0,0(a5)
					  Xn1 = pState[0];
100006ba:	00042303          	lw	t1,0(s0)
            acc = (int32_t) b0 *Xn;
100006be:	4088                	lw	a0,0(s1)
            acc += (int32_t) b1 *Xn1;
100006c0:	40d0                	lw	a2,4(s1)
					  Yn1 = pState[2];
100006c2:	4418                	lw	a4,8(s0)
            acc = (int32_t) b0 *Xn;
100006c4:	02a28533          	mul	a0,t0,a0
100006c8:	c836                	sw	a3,16(sp)
					  Yn1 = pState[2];
100006ca:	c03a                	sw	a4,0(sp)
            acc = (int32_t) b0 *Xn;
100006cc:	c616                	sw	t0,12(sp)
            acc += (int32_t) b1 *Xn1;
100006ce:	c41a                	sw	t1,8(sp)
100006d0:	02c30633          	mul	a2,t1,a2
            acc = (int32_t) b0 *Xn;
100006d4:	41f55593          	srai	a1,a0,0x1f
            acc += (int32_t) b1 *Xn1;
100006d8:	41f65793          	srai	a5,a2,0x1f
100006dc:	9532                	add	a0,a0,a2
100006de:	97ae                	add	a5,a5,a1
100006e0:	00c53633          	sltu	a2,a0,a2
100006e4:	963e                	add	a2,a2,a5
            acc += (int32_t) b2 *Xn2;
100006e6:	404c                	lw	a1,4(s0)
100006e8:	449c                	lw	a5,8(s1)
100006ea:	02b787b3          	mul	a5,a5,a1
100006ee:	41f7d593          	srai	a1,a5,0x1f
100006f2:	95b2                	add	a1,a1,a2
            acc += (int32_t) a1 *Yn1;
100006f4:	44d0                	lw	a2,12(s1)
            acc += (int32_t) b2 *Xn2;
100006f6:	953e                	add	a0,a0,a5
100006f8:	00f537b3          	sltu	a5,a0,a5
            acc += (int32_t) a1 *Yn1;
100006fc:	02c70633          	mul	a2,a4,a2
            acc += (int32_t) b2 *Xn2;
10000700:	97ae                	add	a5,a5,a1
            acc += (int32_t) a1 *Yn1;
10000702:	9532                	add	a0,a0,a2
10000704:	41f65593          	srai	a1,a2,0x1f
10000708:	95be                	add	a1,a1,a5
1000070a:	00c53633          	sltu	a2,a0,a2
1000070e:	962e                	add	a2,a2,a1
            acc += (int32_t) a2 *Yn2;
10000710:	489c                	lw	a5,16(s1)
10000712:	444c                	lw	a1,12(s0)
10000714:	02b787b3          	mul	a5,a5,a1
10000718:	41f7d593          	srai	a1,a5,0x1f
1000071c:	953e                	add	a0,a0,a5
1000071e:	95b2                	add	a1,a1,a2
            acc = acc >> shift;
10000720:	4612                	lw	a2,4(sp)
            acc += (int32_t) a2 *Yn2;
10000722:	00f537b3          	sltu	a5,a0,a5
            acc = acc >> shift;
10000726:	95be                	add	a1,a1,a5
10000728:	213030ef          	jal	1000413a <__ashrdi3>
            acc = acc > MAX_SATURATION_NUM ? MAX_SATURATION_NUM : acc;
1000072c:	200027b7          	lui	a5,0x20002
10000730:	4322                	lw	t1,8(sp)
10000732:	42b2                	lw	t0,12(sp)
10000734:	46c2                	lw	a3,16(sp)
10000736:	8b478713          	addi	a4,a5,-1868 # 200018b4 <id_map>
1000073a:	63a1                	lui	t2,0x8
1000073c:	00b04563          	bgtz	a1,10000746 <df1_iir_filter.constprop.0+0xb8>
10000740:	e591                	bnez	a1,1000074c <df1_iir_filter.constprop.0+0xbe>
10000742:	00756563          	bltu	a0,t2,1000074c <df1_iir_filter.constprop.0+0xbe>
10000746:	67a1                	lui	a5,0x8
10000748:	fff78513          	addi	a0,a5,-1 # 7fff <dev_ls.c.98629515+0x40d>
            *pState++ = Yn2;
1000074c:	4782                	lw	a5,0(sp)
            *pOut++ = (long)acc;
1000074e:	40a72023          	sw	a0,1024(a4)
            *pState++ = Xn1;
10000752:	00542023          	sw	t0,0(s0)
            *pState++ = Yn2;
10000756:	c45c                	sw	a5,12(s0)
            *pState++ = Xn2;
10000758:	00642223          	sw	t1,4(s0)
            *pState++ = Yn1;
1000075c:	c408                	sw	a0,8(s0)
            pIn = pDst;
1000075e:	200027b7          	lui	a5,0x20002
       } while (--stage);
10000762:	16fd                	addi	a3,a3,-1
10000764:	04d1                	addi	s1,s1,20
10000766:	0441                	addi	s0,s0,16
            pIn = pDst;
10000768:	cb478793          	addi	a5,a5,-844 # 20001cb4 <output>
       } while (--stage);
1000076c:	f6a9                	bnez	a3,100006b6 <df1_iir_filter.constprop.0+0x28>
}
1000076e:	40f2                	lw	ra,28(sp)
10000770:	4462                	lw	s0,24(sp)
10000772:	44d2                	lw	s1,20(sp)
10000774:	6105                	addi	sp,sp,32
10000776:	8082                	ret

10000778 <gpio_set_output.constprop.0>:
void gpio_set_func(ENUM_GPIO_PIN pin, uint8_t func_code)
{
    if(!VALID_PIN(pin)) return;

    /* Direct register access with boundary check */
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10000778:	40010737          	lui	a4,0x40010
 */
void gpio_set_output(uint32_t gpio_bits,uint8_t state)
{
    /* Set GPIO mode to floating input (base configuration) */
	uint32_t cfg_val =  GPIO_MODE_IN_FLOATING;
    for (int pin = 0; pin < GPIO_MAX; pin++)
1000077c:	4781                	li	a5,0
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
1000077e:	20070713          	addi	a4,a4,512 # 40010200 <__StackTop+0x2000c200>
    for (int pin = 0; pin < GPIO_MAX; pin++)
10000782:	4661                	li	a2,24
    {
		if(gpio_bits & PIN_TO_MASK(pin))
10000784:	00f556b3          	srl	a3,a0,a5
10000788:	8a85                	andi	a3,a3,1
1000078a:	c689                	beqz	a3,10000794 <gpio_set_output.constprop.0+0x1c>
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
1000078c:	00e786b3          	add	a3,a5,a4
10000790:	00068023          	sb	zero,0(a3)
    for (int pin = 0; pin < GPIO_MAX; pin++)
10000794:	0785                	addi	a5,a5,1
10000796:	fec797e3          	bne	a5,a2,10000784 <gpio_set_output.constprop.0+0xc>

        gpio_set_func(pin, cfg_val);
    }

    /* Update output registers */
    GPIO_INOUT->GPIO_OE |= gpio_bits;
1000079a:	400107b7          	lui	a5,0x40010
1000079e:	5b98                	lw	a4,48(a5)
100007a0:	8f49                	or	a4,a4,a0
100007a2:	db98                	sw	a4,48(a5)
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | gpio_bits) : (GPIO_INOUT->GPIO_O & ~gpio_bits);
100007a4:	43b8                	lw	a4,64(a5)
100007a6:	fff54513          	not	a0,a0
100007aa:	8d79                	and	a0,a0,a4
100007ac:	c3a8                	sw	a0,64(a5)
}
100007ae:	8082                	ret

100007b0 <scl_output_low>:
static uint32_t      s_sda_mask;

/* -------- SCL 底层控制（无外部上拉）-------- */
static inline void scl_output_low(void)
{
    gpio_set_output(s_scl_mask,GPIO_LOW);
100007b0:	200027b7          	lui	a5,0x20002
100007b4:	cb87a503          	lw	a0,-840(a5) # 20001cb8 <s_scl_mask>
100007b8:	b7c1                	j	10000778 <gpio_set_output.constprop.0>

100007ba <sda_output_low>:
}

/* -------- SDA 底层控制（无外部上拉）-------- */
static inline void sda_output_low(void)
{
	gpio_set_output(s_sda_mask,GPIO_LOW);
100007ba:	200027b7          	lui	a5,0x20002
100007be:	cbc7a503          	lw	a0,-836(a5) # 20001cbc <s_sda_mask>
100007c2:	bf5d                	j	10000778 <gpio_set_output.constprop.0>

100007c4 <gpio_set_input.constprop.0>:
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
100007c4:	40010737          	lui	a4,0x40010
 * @see ENUM_GPIO_MODE for available input modes
 */
void gpio_set_input(uint32_t gpio_bits,ENUM_GPIO_MODE mode)
{
	uint32_t cfg_val = (mode&0xE0)| 0x0;
    for (int i = 0; i < GPIO_MAX; i++)
100007c8:	4781                	li	a5,0
    {
		if(gpio_bits&(0x1<<i))
100007ca:	4585                	li	a1,1
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
100007cc:	20070713          	addi	a4,a4,512 # 40010200 <__StackTop+0x2000c200>
100007d0:	02000313          	li	t1,32
    for (int i = 0; i < GPIO_MAX; i++)
100007d4:	4661                	li	a2,24
		if(gpio_bits&(0x1<<i))
100007d6:	00f596b3          	sll	a3,a1,a5
100007da:	8ee9                	and	a3,a3,a0
100007dc:	c689                	beqz	a3,100007e6 <gpio_set_input.constprop.0+0x22>
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
100007de:	00e786b3          	add	a3,a5,a4
100007e2:	00668023          	sb	t1,0(a3)
    for (int i = 0; i < GPIO_MAX; i++)
100007e6:	0785                	addi	a5,a5,1
100007e8:	fec797e3          	bne	a5,a2,100007d6 <gpio_set_input.constprop.0+0x12>

        gpio_set_func(i, cfg_val);
    }

	GPIO_INOUT->GPIO_OE &=~gpio_bits;
100007ec:	400107b7          	lui	a5,0x40010
100007f0:	5b98                	lw	a4,48(a5)
100007f2:	fff54513          	not	a0,a0
100007f6:	8d79                	and	a0,a0,a4
100007f8:	db88                	sw	a0,48(a5)
}
100007fa:	8082                	ret

100007fc <scl_release_high>:
    gpio_set_input(s_scl_mask, GPIO_MODE_IN_PULL_UP);
100007fc:	200027b7          	lui	a5,0x20002
10000800:	cb87a503          	lw	a0,-840(a5) # 20001cb8 <s_scl_mask>
10000804:	b7c1                	j	100007c4 <gpio_set_input.constprop.0>

10000806 <sda_release_high>:
}

static inline void sda_release_high(void)
{
    gpio_set_input(s_sda_mask, GPIO_MODE_IN_PULL_UP);
10000806:	200027b7          	lui	a5,0x20002
1000080a:	cbc7a503          	lw	a0,-836(a5) # 20001cbc <s_sda_mask>
1000080e:	bf5d                	j	100007c4 <gpio_set_input.constprop.0>

10000810 <clkcal_delayus.constprop.0>:
    ts = SYS_CTRL->AON_RTC;
10000810:	40000737          	lui	a4,0x40000
10000814:	0b072783          	lw	a5,176(a4) # 400000b0 <__StackTop+0x1fffc0b0>
    td = ts + tl;
10000818:	0789                	addi	a5,a5,2
        tl = SYS_CTRL->AON_RTC;
1000081a:	0b072683          	lw	a3,176(a4)
        if(tl >= td) break;
1000081e:	fef6eee3          	bltu	a3,a5,1000081a <clkcal_delayus.constprop.0+0xa>
}
10000822:	8082                	ret

10000824 <gpadc_get_sample>:
{
10000824:	fcc10113          	addi	sp,sp,-52
10000828:	d622                	sw	s0,44(sp)
    gpadc_ctrl = GPADC_ANA->GPADC_CTRL;
1000082a:	40040437          	lui	s0,0x40040
1000082e:	00445783          	lhu	a5,4(s0) # 40040004 <__StackTop+0x2003c004>
{
10000832:	d806                	sw	ra,48(sp)
10000834:	d426                	sw	s1,40(sp)
    gpadc_ctrl = GPADC_ANA->GPADC_CTRL;
10000836:	07c2                	slli	a5,a5,0x10
10000838:	83c1                	srli	a5,a5,0x10
1000083a:	c43e                	sw	a5,8(sp)
    gpadc_clk_ctrl = GPADC_DIG->GPADC_CLK_CTRL;
1000083c:	583c                	lw	a5,112(s0)
    GPADC_ANA->GPADC_CTRL_b.RG_GPADC_VIP_SEL = channel;
1000083e:	893d                	andi	a0,a0,15
10000840:	200024b7          	lui	s1,0x20002
    gpadc_clk_ctrl = GPADC_DIG->GPADC_CLK_CTRL;
10000844:	c83e                	sw	a5,16(sp)
    gpadc_action = GPADC_DIG->GPADC_ACTION;
10000846:	503c                	lw	a5,96(s0)
10000848:	8b448493          	addi	s1,s1,-1868 # 200018b4 <id_map>
1000084c:	ca3e                	sw	a5,20(sp)
    gpadc_cmd = GPADC_ANA->GPADC_EN;
1000084e:	00044783          	lbu	a5,0(s0)
10000852:	0ff7f793          	zext.b	a5,a5
10000856:	c63e                	sw	a5,12(sp)
    GPADC_ANA->GPADC_CTRL_b.RG_GPADC_VIP_SEL = channel;
10000858:	00445783          	lhu	a5,4(s0)
1000085c:	9bc1                	andi	a5,a5,-16
1000085e:	8fc9                	or	a5,a5,a0
10000860:	00f41223          	sh	a5,4(s0)
    DELAY_US(2);
10000864:	3775                	jal	10000810 <clkcal_delayus.constprop.0>
  GPADC_DIG->GPADC_INT_CTRL_BYTE[0] = ~ADC_FLAG;
10000866:	57f1                	li	a5,-4
10000868:	06f40423          	sb	a5,104(s0)
    DELAY_US(2);
1000086c:	3755                	jal	10000810 <clkcal_delayus.constprop.0>
    GPADC_DIG->GPADC_CLK_CTRL = 0x30E;
1000086e:	30e00793          	li	a5,782
10000872:	d83c                	sw	a5,112(s0)
    GPADC_DIG->GPADC_ACTION = 0x7002;
10000874:	679d                	lui	a5,0x7
10000876:	0789                	addi	a5,a5,2 # 7002 <ir_receiver.c.667551a3+0x214>
10000878:	d03c                	sw	a5,96(s0)
    GPADC_ANA->GPADC_EN = 0x0002;
1000087a:	4789                	li	a5,2
1000087c:	00f40023          	sb	a5,0(s0)
    GPADC_DIG->GPADC_ACTION |= (uint32_t)(ENABLE << 31);
10000880:	503c                	lw	a5,96(s0)
10000882:	80000737          	lui	a4,0x80000
10000886:	8fd9                	or	a5,a5,a4
10000888:	d03c                	sw	a5,96(s0)
    gpadc_WaitWorkDone();
1000088a:	32f5                	jal	10000276 <gpadc_WaitWorkDone>
    return GPADC_DIG->GPADC_SAMP;
1000088c:	5468                	lw	a0,108(s0)
    vip_sel = ((GPADC_ANA->GPADC_CTRL) >>  0) & 0x0f;
1000088e:	00445783          	lhu	a5,4(s0)
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x3;
10000892:	00445403          	lhu	s0,4(s0)
    if (vip_sel == GPADC_CHANNEL_P_BAT)
10000896:	4725                	li	a4,9
10000898:	8bbd                	andi	a5,a5,15
1000089a:	06e78f63          	beq	a5,a4,10000918 <gpadc_get_sample+0xf4>
1000089e:	0442                	slli	s0,s0,0x10
100008a0:	8041                	srli	s0,s0,0x10
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x3;
100008a2:	8035                	srli	s0,s0,0xd
100008a4:	880d                	andi	s0,s0,3
        for(int i=0; i<4; i++)
100008a6:	c002                	sw	zero,0(sp)
    GPADC_DIG->GPADC_ACTION |= (uint32_t)(ENABLE << 31);
100008a8:	400407b7          	lui	a5,0x40040
100008ac:	53b8                	lw	a4,96(a5)
100008ae:	800006b7          	lui	a3,0x80000
100008b2:	8f55                	or	a4,a4,a3
100008b4:	d3b8                	sw	a4,96(a5)
            gpadc_WaitWorkDone();
100008b6:	32c1                	jal	10000276 <gpadc_WaitWorkDone>
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x03;
100008b8:	40040637          	lui	a2,0x40040
    return GPADC_DIG->GPADC_SAMP;
100008bc:	400407b7          	lui	a5,0x40040
100008c0:	57f8                	lw	a4,108(a5)
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x03;
100008c2:	00465683          	lhu	a3,4(a2) # 40040004 <__StackTop+0x2003c004>
    vip_sel = ((GPADC_ANA->GPADC_CTRL) >>  0) & 0x0f;
100008c6:	00465783          	lhu	a5,4(a2)
    samp = gpadc_GetConversionValue();
100008ca:	0742                	slli	a4,a4,0x10
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x03;
100008cc:	82b5                	srli	a3,a3,0xd
100008ce:	8bbd                	andi	a5,a5,15
100008d0:	c23e                	sw	a5,4(sp)
    if (vip_sel == GPADC_CHANNEL_P_BAT){
100008d2:	4612                	lw	a2,4(sp)
100008d4:	47a5                	li	a5,9
    samp = gpadc_GetConversionValue();
100008d6:	8341                	srli	a4,a4,0x10
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x03;
100008d8:	8a8d                	andi	a3,a3,3
    if (vip_sel == GPADC_CHANNEL_P_BAT){
100008da:	08f61963          	bne	a2,a5,1000096c <gpadc_get_sample+0x148>
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
100008de:	40c4a503          	lw	a0,1036(s1)
100008e2:	4104a783          	lw	a5,1040(s1)
100008e6:	02a70533          	mul	a0,a4,a0
100008ea:	953e                	add	a0,a0,a5
100008ec:	6785                	lui	a5,0x1
100008ee:	02f54533          	div	a0,a0,a5
        volt = gpadc_InternalSearchBATVoltageOffset(volt);
100008f2:	0542                	slli	a0,a0,0x10
100008f4:	8141                	srli	a0,a0,0x10
100008f6:	327d                	jal	100002a4 <gpadc_InternalSearchBATVoltageOffset>
        return volt;
100008f8:	01051793          	slli	a5,a0,0x10
    return (uint16_t)volt;
100008fc:	83c1                	srli	a5,a5,0x10
            volt = GPADC_GetConversionVoltage();
100008fe:	873e                	mv	a4,a5
            if(((div_sel == 0) && (volt >= GPADC_DIV1_VALID_MIN) && (volt <= GPADC_DIV1_VALID_MAX)) ||
10000900:	1e041963          	bnez	s0,10000af2 <gpadc_get_sample+0x2ce>
10000904:	08c00693          	li	a3,140
10000908:	02f6da63          	bge	a3,a5,1000093c <gpadc_get_sample+0x118>
            else if(volt <= GPADC_DIV2_VALID_MAX)   div_sel = 1;
1000090c:	6a400713          	li	a4,1700
10000910:	4405                	li	s0,1
10000912:	20f75c63          	bge	a4,a5,10000b2a <gpadc_get_sample+0x306>
10000916:	aacd                	j	10000b08 <gpadc_get_sample+0x2e4>
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
10000918:	40c4a783          	lw	a5,1036(s1)
    samp = gpadc_GetConversionValue();
1000091c:	0542                	slli	a0,a0,0x10
1000091e:	8141                	srli	a0,a0,0x10
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
10000920:	02f50533          	mul	a0,a0,a5
10000924:	4104a783          	lw	a5,1040(s1)
10000928:	953e                	add	a0,a0,a5
1000092a:	6785                	lui	a5,0x1
1000092c:	02f54533          	div	a0,a0,a5
        volt = gpadc_InternalSearchBATVoltageOffset(volt);
10000930:	0542                	slli	a0,a0,0x10
10000932:	8141                	srli	a0,a0,0x10
10000934:	3a85                	jal	100002a4 <gpadc_InternalSearchBATVoltageOffset>
10000936:	872a                	mv	a4,a0
        g_gpadc_vbat = volt;
10000938:	40a49a23          	sh	a0,1044(s1)
    GPADC_ANA->GPADC_CTRL = gpadc_ctrl;
1000093c:	46a2                	lw	a3,8(sp)
1000093e:	400407b7          	lui	a5,0x40040
    if(volt < 0) volt = 0;
10000942:	fff74513          	not	a0,a4
    GPADC_ANA->GPADC_CTRL = gpadc_ctrl;
10000946:	00d79223          	sh	a3,4(a5) # 40040004 <__StackTop+0x2003c004>
    GPADC_DIG->GPADC_CLK_CTRL = gpadc_clk_ctrl;
1000094a:	46c2                	lw	a3,16(sp)
}
1000094c:	50c2                	lw	ra,48(sp)
1000094e:	5432                	lw	s0,44(sp)
    GPADC_DIG->GPADC_CLK_CTRL = gpadc_clk_ctrl;
10000950:	dbb4                	sw	a3,112(a5)
    GPADC_DIG->GPADC_ACTION = gpadc_action;
10000952:	46d2                	lw	a3,20(sp)
    if(volt < 0) volt = 0;
10000954:	857d                	srai	a0,a0,0x1f
10000956:	8d79                	and	a0,a0,a4
    GPADC_DIG->GPADC_ACTION = gpadc_action;
10000958:	d3b4                	sw	a3,96(a5)
    GPADC_ANA->GPADC_EN = gpadc_cmd;
1000095a:	46b2                	lw	a3,12(sp)
    return volt;
1000095c:	0542                	slli	a0,a0,0x10
}
1000095e:	54a2                	lw	s1,40(sp)
    GPADC_ANA->GPADC_EN = gpadc_cmd;
10000960:	00d78023          	sb	a3,0(a5)
    return volt;
10000964:	8141                	srli	a0,a0,0x10
}
10000966:	03410113          	addi	sp,sp,52
1000096a:	8082                	ret
        if(div_sel == 0){
1000096c:	10069563          	bnez	a3,10000a76 <gpadc_get_sample+0x252>
            a = g_gpadc_div1_a;
10000970:	4184a603          	lw	a2,1048(s1)
            b = g_gpadc_div1_b;
10000974:	41c4a783          	lw	a5,1052(s1)
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
10000978:	02c70733          	mul	a4,a4,a2
    if (g_gpadc_vbat < 1900){
1000097c:	4144d583          	lhu	a1,1044(s1)
10000980:	6305                	lui	t1,0x1
10000982:	10004537          	lui	a0,0x10004
10000986:	d1530313          	addi	t1,t1,-747 # d15 <__STACK_SIZE+0xa15>
1000098a:	29050513          	addi	a0,a0,656 # 10004290 <gpadc_batvoltoffset>
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
1000098e:	973e                	add	a4,a4,a5
10000990:	6785                	lui	a5,0x1
10000992:	02f74733          	div	a4,a4,a5
    uint16_t div_max[] = {200, 1700, 2600, 3300};
10000996:	06a407b7          	lui	a5,0x6a40
1000099a:	0c878793          	addi	a5,a5,200 # 6a400c8 <__ROM_SIZE+0x6a000c8>
1000099e:	cc3e                	sw	a5,24(sp)
100009a0:	0ce417b7          	lui	a5,0xce41
100009a4:	a2878793          	addi	a5,a5,-1496 # ce40a28 <__ROM_SIZE+0xce00a28>
100009a8:	ce3e                	sw	a5,28(sp)
    uint16_t div_min[] = {0,   120,  1600, 2500};
100009aa:	007807b7          	lui	a5,0x780
100009ae:	d03e                	sw	a5,32(sp)
100009b0:	09c407b7          	lui	a5,0x9c40
100009b4:	64078793          	addi	a5,a5,1600 # 9c40640 <__ROM_SIZE+0x9c00640>
100009b8:	d23e                	sw	a5,36(sp)
    if (g_gpadc_vbat < 1900){
100009ba:	76b00793          	li	a5,1899
        volt = gpadc_InternalSearchVoltageOffset(volt, div_sel);
100009be:	0742                	slli	a4,a4,0x10
100009c0:	8341                	srli	a4,a4,0x10
    if (g_gpadc_vbat < 1900){
100009c2:	1ab7ff63          	bgeu	a5,a1,10000b80 <gpadc_get_sample+0x35c>
    else if (1900 <= g_gpadc_vbat && g_gpadc_vbat < 3300){
100009c6:	89458793          	addi	a5,a1,-1900
100009ca:	07c2                	slli	a5,a5,0x10
100009cc:	83c1                	srli	a5,a5,0x10
100009ce:	57700613          	li	a2,1399
100009d2:	1af66d63          	bltu	a2,a5,10000b8c <gpadc_get_sample+0x368>
        vbat_column = (g_gpadc_vbat - 1900)/100;
100009d6:	06400613          	li	a2,100
100009da:	02c5c633          	div	a2,a1,a2
        voltage_line = 33;
100009de:	02100793          	li	a5,33
        vbat_column = (g_gpadc_vbat - 1900)/100;
100009e2:	1635                	addi	a2,a2,-19
100009e4:	0642                	slli	a2,a2,0x10
100009e6:	8241                	srli	a2,a2,0x10
    if(voltage < 3350){
100009e8:	04e36763          	bltu	t1,a4,10000a36 <gpadc_get_sample+0x212>
        voltage_line = ((voltage + 50) / 100)-1;
100009ec:	06400313          	li	t1,100
100009f0:	03270793          	addi	a5,a4,50 # 80000032 <__StackTop+0x5fffc032>
100009f4:	0267c7b3          	div	a5,a5,t1
        if((voltage+50) > div_max[div_sel]){
100009f8:	00169313          	slli	t1,a3,0x1
100009fc:	01810293          	addi	t0,sp,24
10000a00:	01030393          	addi	t2,t1,16
10000a04:	9396                	add	t2,t2,t0
10000a06:	ff03d383          	lhu	t2,-16(t2) # 7ff0 <dev_ls.c.98629515+0x3fe>
10000a0a:	03170293          	addi	t0,a4,49
        voltage_line = ((voltage + 50) / 100)-1;
10000a0e:	07c2                	slli	a5,a5,0x10
10000a10:	83c1                	srli	a5,a5,0x10
        if((voltage+50) > div_max[div_sel]){
10000a12:	0872d763          	bge	t0,t2,10000aa0 <gpadc_get_sample+0x27c>
        voltage_line = ((voltage + 50) / 100)-1;
10000a16:	17fd                	addi	a5,a5,-1
        if((voltage-50) < div_min[div_sel]){
10000a18:	0341                	addi	t1,t1,16
10000a1a:	01810393          	addi	t2,sp,24
10000a1e:	931e                	add	t1,t1,t2
10000a20:	ff835303          	lhu	t1,-8(t1)
            voltage_line -= 1;
10000a24:	07c2                	slli	a5,a5,0x10
        if((voltage-50) < div_min[div_sel]){
10000a26:	fcf70293          	addi	t0,a4,-49
            voltage_line -= 1;
10000a2a:	83c1                	srli	a5,a5,0x10
        if((voltage-50) < div_min[div_sel]){
10000a2c:	00534563          	blt	t1,t0,10000a36 <gpadc_get_sample+0x212>
            voltage_line += 1;
10000a30:	0785                	addi	a5,a5,1
10000a32:	07c2                	slli	a5,a5,0x10
10000a34:	83c1                	srli	a5,a5,0x10
    if (g_gpadc_vbat <= 1900){
10000a36:	76c00313          	li	t1,1900
10000a3a:	06b36563          	bltu	t1,a1,10000aa4 <gpadc_get_sample+0x280>
        offset = gpadc_voltoffset[voltage_line][0];
10000a3e:	463d                	li	a2,15
10000a40:	02c787b3          	mul	a5,a5,a2
10000a44:	97aa                	add	a5,a5,a0
10000a46:	01078783          	lb	a5,16(a5)
    voltage = voltage + offset;
10000a4a:	97ba                	add	a5,a5,a4
        volt = gpadc_InternalSearchVoltageOffset(volt, div_sel);
10000a4c:	07c2                	slli	a5,a5,0x10
10000a4e:	87c1                	srai	a5,a5,0x10
        if ((div_sel != 0) && (vip_sel == GPADC_CHANNEL_GPIO15)){
10000a50:	ce89                	beqz	a3,10000a6a <gpadc_get_sample+0x246>
10000a52:	4692                	lw	a3,4(sp)
10000a54:	4711                	li	a4,4
10000a56:	00e69a63          	bne	a3,a4,10000a6a <gpadc_get_sample+0x246>
            volt = volt*1000/995;
10000a5a:	3e800713          	li	a4,1000
10000a5e:	02e787b3          	mul	a5,a5,a4
10000a62:	3e300713          	li	a4,995
10000a66:	02e7c7b3          	div	a5,a5,a4
    if(volt < 0) volt = 0;
10000a6a:	fff7c713          	not	a4,a5
10000a6e:	877d                	srai	a4,a4,0x1f
10000a70:	8ff9                	and	a5,a5,a4
    return (uint16_t)volt;
10000a72:	07c2                	slli	a5,a5,0x10
10000a74:	b561                	j	100008fc <gpadc_get_sample+0xd8>
        } else if(div_sel == 1){
10000a76:	4785                	li	a5,1
10000a78:	00f69763          	bne	a3,a5,10000a86 <gpadc_get_sample+0x262>
            a = g_gpadc_div2_a;
10000a7c:	4204a603          	lw	a2,1056(s1)
            b = g_gpadc_div2_b;
10000a80:	4244a783          	lw	a5,1060(s1)
10000a84:	bdd5                	j	10000978 <gpadc_get_sample+0x154>
        } else if(div_sel == 2){
10000a86:	4789                	li	a5,2
10000a88:	00f69763          	bne	a3,a5,10000a96 <gpadc_get_sample+0x272>
            a = g_gpadc_div3_a;
10000a8c:	4284a603          	lw	a2,1064(s1)
            b = g_gpadc_div3_b;
10000a90:	42c4a783          	lw	a5,1068(s1)
10000a94:	b5d5                	j	10000978 <gpadc_get_sample+0x154>
            a = g_gpadc_div4_a;
10000a96:	4304a603          	lw	a2,1072(s1)
            b = g_gpadc_div4_b;
10000a9a:	4344a783          	lw	a5,1076(s1)
10000a9e:	bde9                	j	10000978 <gpadc_get_sample+0x154>
            voltage_line -= 1;
10000aa0:	17f9                	addi	a5,a5,-2
10000aa2:	bf9d                	j	10000a18 <gpadc_get_sample+0x1f4>
    else if (g_gpadc_vbat >= 3250){
10000aa4:	6305                	lui	t1,0x1
10000aa6:	cb130313          	addi	t1,t1,-847 # cb1 <__STACK_SIZE+0x9b1>
10000aaa:	00b37963          	bgeu	t1,a1,10000abc <gpadc_get_sample+0x298>
        offset = gpadc_voltoffset[voltage_line][14];
10000aae:	463d                	li	a2,15
10000ab0:	02c787b3          	mul	a5,a5,a2
10000ab4:	97aa                	add	a5,a5,a0
10000ab6:	01e78783          	lb	a5,30(a5)
10000aba:	bf41                	j	10000a4a <gpadc_get_sample+0x226>
        if ((abs(gpadc_voltoffset[voltage_line][vbat_column] - gpadc_voltoffset[voltage_line][vbat_column+1])) <= 4){
10000abc:	433d                	li	t1,15
10000abe:	02678333          	mul	t1,a5,t1
10000ac2:	932a                	add	t1,t1,a0
10000ac4:	9332                	add	t1,t1,a2
10000ac6:	01030603          	lb	a2,16(t1)
10000aca:	01130783          	lb	a5,17(t1)
10000ace:	4321                	li	t1,8
10000ad0:	40f60533          	sub	a0,a2,a5
10000ad4:	0511                	addi	a0,a0,4
10000ad6:	00a36763          	bltu	t1,a0,10000ae4 <gpadc_get_sample+0x2c0>
            offset = (gpadc_voltoffset[voltage_line][vbat_column] + gpadc_voltoffset[voltage_line][vbat_column+1]) / 2;
10000ada:	97b2                	add	a5,a5,a2
10000adc:	4609                	li	a2,2
10000ade:	02c7c7b3          	div	a5,a5,a2
10000ae2:	b7a5                	j	10000a4a <gpadc_get_sample+0x226>
            offset = gpadc_voltoffset[voltage_line][vbat_column] + (remainder >> 4);
10000ae4:	06400793          	li	a5,100
10000ae8:	02f5f7b3          	remu	a5,a1,a5
10000aec:	8391                	srli	a5,a5,0x4
10000aee:	97b2                	add	a5,a5,a2
10000af0:	bfa9                	j	10000a4a <gpadc_get_sample+0x226>
            if(((div_sel == 0) && (volt >= GPADC_DIV1_VALID_MIN) && (volt <= GPADC_DIV1_VALID_MAX)) ||
10000af2:	4685                	li	a3,1
10000af4:	06d41a63          	bne	s0,a3,10000b68 <gpadc_get_sample+0x344>
                ((div_sel == 1) && (volt >= GPADC_DIV2_VALID_MIN) && (volt <= GPADC_DIV2_VALID_MAX)) ||
10000af8:	07700693          	li	a3,119
10000afc:	06f6d263          	bge	a3,a5,10000b60 <gpadc_get_sample+0x33c>
10000b00:	6a400693          	li	a3,1700
10000b04:	e2f6dce3          	bge	a3,a5,1000093c <gpadc_get_sample+0x118>
            else if(volt <= GPADC_DIV3_VALID_MAX)   div_sel = 2;
10000b08:	6405                	lui	s0,0x1
10000b0a:	a2840413          	addi	s0,s0,-1496 # a28 <__STACK_SIZE+0x728>
            else                                    div_sel = 3;
10000b0e:	00f42433          	slt	s0,s0,a5
10000b12:	0409                	addi	s0,s0,2
10000b14:	a819                	j	10000b2a <gpadc_get_sample+0x306>
                ((div_sel == 2) && (volt >= GPADC_DIV3_VALID_MIN) && (volt <= GPADC_DIV3_VALID_MAX)) ||
10000b16:	63f00693          	li	a3,1599
10000b1a:	02f6dd63          	bge	a3,a5,10000b54 <gpadc_get_sample+0x330>
10000b1e:	6685                	lui	a3,0x1
10000b20:	a2868693          	addi	a3,a3,-1496 # a28 <__STACK_SIZE+0x728>
                ((div_sel == 3) && (volt >= GPADC_DIV4_VALID_MIN) && (volt <= GPADC_DIV4_VALID_MAX)))
10000b24:	e0f6dce3          	bge	a3,a5,1000093c <gpadc_get_sample+0x118>
            else                                    div_sel = 3;
10000b28:	440d                	li	s0,3
            int t = GPADC_ANA->GPADC_CTRL;
10000b2a:	400406b7          	lui	a3,0x40040
10000b2e:	0046d703          	lhu	a4,4(a3) # 40040004 <__StackTop+0x2003c004>
            t &= (~(3 << 13));
10000b32:	77e9                	lui	a5,0xffffa
10000b34:	17fd                	addi	a5,a5,-1 # ffff9fff <__StackTop+0xdfff5fff>
10000b36:	8f7d                	and	a4,a4,a5
            t |= (div_sel << 13);
10000b38:	00d41793          	slli	a5,s0,0xd
            GPADC_ANA->GPADC_CTRL = t;
10000b3c:	8fd9                	or	a5,a5,a4
10000b3e:	00f69223          	sh	a5,4(a3)
            DELAY_US(2); // wait settle
10000b42:	31f9                	jal	10000810 <clkcal_delayus.constprop.0>
            if(i == 3) volt =0;//return 0xffff; // error value
10000b44:	4702                	lw	a4,0(sp)
10000b46:	478d                	li	a5,3
10000b48:	00f70e63          	beq	a4,a5,10000b64 <gpadc_get_sample+0x340>
        for(int i=0; i<4; i++)
10000b4c:	00170793          	addi	a5,a4,1
10000b50:	c03e                	sw	a5,0(sp)
10000b52:	bb99                	j	100008a8 <gpadc_get_sample+0x84>
            if(volt <= GPADC_DIV1_VALID_MAX)        div_sel = 0;
10000b54:	08c00713          	li	a4,140
10000b58:	4401                	li	s0,0
10000b5a:	fcf758e3          	bge	a4,a5,10000b2a <gpadc_get_sample+0x306>
10000b5e:	b37d                	j	1000090c <gpadc_get_sample+0xe8>
10000b60:	4401                	li	s0,0
10000b62:	b7e1                	j	10000b2a <gpadc_get_sample+0x306>
            if(i == 3) volt =0;//return 0xffff; // error value
10000b64:	4701                	li	a4,0
10000b66:	bbd9                	j	1000093c <gpadc_get_sample+0x118>
                ((div_sel == 1) && (volt >= GPADC_DIV2_VALID_MIN) && (volt <= GPADC_DIV2_VALID_MAX)) ||
10000b68:	4689                	li	a3,2
10000b6a:	fad406e3          	beq	s0,a3,10000b16 <gpadc_get_sample+0x2f2>
                ((div_sel == 3) && (volt >= GPADC_DIV4_VALID_MIN) && (volt <= GPADC_DIV4_VALID_MAX)))
10000b6e:	6685                	lui	a3,0x1
10000b70:	9c368693          	addi	a3,a3,-1597 # 9c3 <__STACK_SIZE+0x6c3>
10000b74:	fef6d0e3          	bge	a3,a5,10000b54 <gpadc_get_sample+0x330>
10000b78:	6685                	lui	a3,0x1
10000b7a:	fa068693          	addi	a3,a3,-96 # fa0 <__STACK_SIZE+0xca0>
10000b7e:	b75d                	j	10000b24 <gpadc_get_sample+0x300>
        voltage_line = 33;
10000b80:	02100793          	li	a5,33
    if(voltage < 3350){
10000b84:	eae36de3          	bltu	t1,a4,10000a3e <gpadc_get_sample+0x21a>
        vbat_column = 0;
10000b88:	4601                	li	a2,0
10000b8a:	b58d                	j	100009ec <gpadc_get_sample+0x1c8>
        voltage_line = 33;
10000b8c:	02100793          	li	a5,33
    if(voltage < 3350){
10000b90:	f0e36fe3          	bltu	t1,a4,10000aae <gpadc_get_sample+0x28a>
        vbat_column = 14;
10000b94:	4639                	li	a2,14
10000b96:	bd99                	j	100009ec <gpadc_get_sample+0x1c8>

10000b98 <csi_vic_set_prio.constprop.0>:
  \param [in]      IRQn  Interrupt number.
  \param [in]  priority  Priority to set.
 */
__STATIC_INLINE void csi_vic_set_prio(int32_t IRQn, uint32_t priority)
{
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
10000b98:	e0800737          	lui	a4,0xe0800
10000b9c:	435c                	lw	a5,4(a4)
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000b9e:	46a1                	li	a3,8
10000ba0:	050a                	slli	a0,a0,0x2
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
10000ba2:	83d5                	srli	a5,a5,0x15
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000ba4:	8bbd                	andi	a5,a5,15
10000ba6:	8e9d                	sub	a3,a3,a5
10000ba8:	953a                	add	a0,a0,a4

    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10000baa:	6785                	lui	a5,0x1
10000bac:	953e                	add	a0,a0,a5
10000bae:	00354783          	lbu	a5,3(a0)
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000bb2:	0ff00713          	li	a4,255
10000bb6:	00d71733          	sll	a4,a4,a3
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10000bba:	fff74713          	not	a4,a4
10000bbe:	8ff9                	and	a5,a5,a4
10000bc0:	470d                	li	a4,3
10000bc2:	00d71733          	sll	a4,a4,a3
10000bc6:	8fd9                	or	a5,a5,a4
10000bc8:	0ff7f793          	zext.b	a5,a5
10000bcc:	00f501a3          	sb	a5,3(a0)
}
10000bd0:	8082                	ret

10000bd2 <uart_send.constprop.0>:
            return;
        }
    }
    UARTx->THR = c;
}
void uart_send(UART_Sel_e uartx, void * pdata, uint32_t len)
10000bd2:	95aa                	add	a1,a1,a0
    uint8_t  *ptmp = pdata;
    uint32_t pos = 0;

    while (pos < len)
    {
        while (!(UARTx->LSR& LSR_TRANS_EMPTY));
10000bd4:	41001737          	lui	a4,0x41001
    while (pos < len)
10000bd8:	00b51363          	bne	a0,a1,10000bde <uart_send.constprop.0+0xc>

        UARTx->THR = ptmp[pos++];
    }
}
10000bdc:	8082                	ret
        while (!(UARTx->LSR& LSR_TRANS_EMPTY));
10000bde:	01475783          	lhu	a5,20(a4) # 41001014 <__StackTop+0x20ffd014>
10000be2:	0207f793          	andi	a5,a5,32
10000be6:	dfe5                	beqz	a5,10000bde <uart_send.constprop.0+0xc>
        UARTx->THR = ptmp[pos++];
10000be8:	00054783          	lbu	a5,0(a0)
10000bec:	0505                	addi	a0,a0,1
10000bee:	00f71023          	sh	a5,0(a4)
10000bf2:	b7dd                	j	10000bd8 <uart_send.constprop.0+0x6>

10000bf4 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>:
    if(cali_hi != 0xffffffff || cali_lo != 0xffffffff){
10000bf4:	00d67733          	and	a4,a2,a3
10000bf8:	57fd                	li	a5,-1
10000bfa:	02f70e63          	beq	a4,a5,10000c36 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0+0x42>
        volt_lo = ((cali_lo >>  0) & 0xfff)*GPADC_FIX_COEF;
10000bfe:	6785                	lui	a5,0x1
10000c00:	17fd                	addi	a5,a5,-1 # fff <__STACK_SIZE+0xcff>
        samp_lo = ((cali_lo >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_lo;
10000c02:	4106d713          	srai	a4,a3,0x10
        volt_lo = ((cali_lo >>  0) & 0xfff)*GPADC_FIX_COEF;
10000c06:	8efd                	and	a3,a3,a5
        volt_hi = ((cali_hi >>  0) & 0xfff)*GPADC_FIX_COEF;
10000c08:	8ff1                	and	a5,a5,a2
        samp_hi = ((cali_hi >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_hi;
10000c0a:	8641                	srai	a2,a2,0x10
        samp_lo = ((cali_lo >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_lo;
10000c0c:	3ff77713          	andi	a4,a4,1023
        samp_hi = ((cali_hi >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_hi;
10000c10:	3ff67613          	andi	a2,a2,1023
        samp_lo = ((cali_lo >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_lo;
10000c14:	0722                	slli	a4,a4,0x8
        *a = (volt_hi - volt_lo)*GPADC_CALI_ZOOM/(samp_hi - samp_lo);
10000c16:	8f95                	sub	a5,a5,a3
        samp_hi = ((cali_hi >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_hi;
10000c18:	0622                	slli	a2,a2,0x8
        *a = (volt_hi - volt_lo)*GPADC_CALI_ZOOM/(samp_hi - samp_lo);
10000c1a:	8e19                	sub	a2,a2,a4
10000c1c:	07d2                	slli	a5,a5,0x14
10000c1e:	02c7c7b3          	div	a5,a5,a2
        *b = (volt_lo*GPADC_CALI_ZOOM - samp_lo*(*a))/GPADC_FIX_COEF;
10000c22:	06d2                	slli	a3,a3,0x14
10000c24:	02f70733          	mul	a4,a4,a5
        *a = (volt_hi - volt_lo)*GPADC_CALI_ZOOM/(samp_hi - samp_lo);
10000c28:	c11c                	sw	a5,0(a0)
        *b = (volt_lo*GPADC_CALI_ZOOM - samp_lo*(*a))/GPADC_FIX_COEF;
10000c2a:	10000793          	li	a5,256
10000c2e:	8e99                	sub	a3,a3,a4
10000c30:	02f6c6b3          	div	a3,a3,a5
10000c34:	c194                	sw	a3,0(a1)
}
10000c36:	8082                	ret

10000c38 <sim_i2c_start>:
    delay_us(5);
}

/* 起始条件 */
void sim_i2c_start(void)
{
10000c38:	1171                	addi	sp,sp,-4
10000c3a:	c006                	sw	ra,0(sp)
    sda_release_high();
10000c3c:	36e9                	jal	10000806 <sda_release_high>
    delay_us(1);
10000c3e:	4505                	li	a0,1
10000c40:	10000097          	auipc	ra,0x10000
10000c44:	030080e7          	jalr	48(ra) # 20000c70 <delay_us>
    scl_release_high();
10000c48:	3e55                	jal	100007fc <scl_release_high>
    delay_us(2);
10000c4a:	4509                	li	a0,2
10000c4c:	10000097          	auipc	ra,0x10000
10000c50:	024080e7          	jalr	36(ra) # 20000c70 <delay_us>
    sda_output_low();          // SDA 拉低（SCL 高时）
10000c54:	369d                	jal	100007ba <sda_output_low>
    delay_us(2);
10000c56:	4509                	li	a0,2
10000c58:	10000097          	auipc	ra,0x10000
10000c5c:	018080e7          	jalr	24(ra) # 20000c70 <delay_us>
    scl_output_low();          // SCL 拉低
10000c60:	3e81                	jal	100007b0 <scl_output_low>
    delay_us(1);
}
10000c62:	4082                	lw	ra,0(sp)
    delay_us(1);
10000c64:	4505                	li	a0,1
}
10000c66:	0111                	addi	sp,sp,4
    delay_us(1);
10000c68:	10000317          	auipc	t1,0x10000
10000c6c:	00830067          	jr	8(t1) # 20000c70 <delay_us>

10000c70 <sim_i2c_stop>:

/* 停止条件 */
void sim_i2c_stop(void)
{
10000c70:	1171                	addi	sp,sp,-4
10000c72:	c006                	sw	ra,0(sp)
    sda_output_low();
10000c74:	3699                	jal	100007ba <sda_output_low>
    delay_us(1);
10000c76:	4505                	li	a0,1
10000c78:	10000097          	auipc	ra,0x10000
10000c7c:	ff8080e7          	jalr	-8(ra) # 20000c70 <delay_us>
    scl_release_high();        // SCL 高
10000c80:	3eb5                	jal	100007fc <scl_release_high>
    delay_us(2);
10000c82:	4509                	li	a0,2
10000c84:	10000097          	auipc	ra,0x10000
10000c88:	fec080e7          	jalr	-20(ra) # 20000c70 <delay_us>
    sda_release_high();        // SDA 高（SCL 高时）
10000c8c:	3ead                	jal	10000806 <sda_release_high>
    delay_us(2);
}
10000c8e:	4082                	lw	ra,0(sp)
    delay_us(2);
10000c90:	4509                	li	a0,2
}
10000c92:	0111                	addi	sp,sp,4
    delay_us(2);
10000c94:	10000317          	auipc	t1,0x10000
10000c98:	fdc30067          	jr	-36(t1) # 20000c70 <delay_us>

10000c9c <sim_i2c_write_byte>:

/* 发送字节 */
bool sim_i2c_write_byte(uint8_t byte)
{
10000c9c:	1151                	addi	sp,sp,-12
10000c9e:	c222                	sw	s0,4(sp)
10000ca0:	c026                	sw	s1,0(sp)
10000ca2:	c406                	sw	ra,8(sp)
10000ca4:	842a                	mv	s0,a0
    uint8_t bit;
    for (bit = 0; bit < 8; bit++) {
10000ca6:	4481                	li	s1,0
        if (byte & 0x80)
10000ca8:	01841793          	slli	a5,s0,0x18
10000cac:	87e1                	srai	a5,a5,0x18
10000cae:	0607de63          	bgez	a5,10000d2a <sim_i2c_write_byte+0x8e>
            sda_release_high();   // 由内部上拉拉高
10000cb2:	3e91                	jal	10000806 <sda_release_high>
        else
            sda_output_low();
        byte <<= 1;
        delay_us(1);
10000cb4:	4505                	li	a0,1
10000cb6:	10000097          	auipc	ra,0x10000
10000cba:	fba080e7          	jalr	-70(ra) # 20000c70 <delay_us>
        scl_release_high();       // SCL 高，从机采样
10000cbe:	3e3d                	jal	100007fc <scl_release_high>
        delay_us(2);
10000cc0:	4509                	li	a0,2
10000cc2:	10000097          	auipc	ra,0x10000
10000cc6:	fae080e7          	jalr	-82(ra) # 20000c70 <delay_us>
        scl_output_low();
10000cca:	34dd                	jal	100007b0 <scl_output_low>
        delay_us(1);
10000ccc:	4505                	li	a0,1
10000cce:	10000097          	auipc	ra,0x10000
10000cd2:	fa2080e7          	jalr	-94(ra) # 20000c70 <delay_us>
    for (bit = 0; bit < 8; bit++) {
10000cd6:	0485                	addi	s1,s1,1
        byte <<= 1;
10000cd8:	0406                	slli	s0,s0,0x1
    for (bit = 0; bit < 8; bit++) {
10000cda:	0ff4f493          	zext.b	s1,s1
10000cde:	47a1                	li	a5,8
        byte <<= 1;
10000ce0:	0ff47413          	zext.b	s0,s0
    for (bit = 0; bit < 8; bit++) {
10000ce4:	fcf492e3          	bne	s1,a5,10000ca8 <sim_i2c_write_byte+0xc>
    }

    // 释放 SDA，准备读 ACK
    sda_release_high();
10000ce8:	3e39                	jal	10000806 <sda_release_high>
    delay_us(1);
10000cea:	4505                	li	a0,1
10000cec:	10000097          	auipc	ra,0x10000
10000cf0:	f84080e7          	jalr	-124(ra) # 20000c70 <delay_us>
    scl_release_high();           // 拉高 SCL 读取 ACK
10000cf4:	3621                	jal	100007fc <scl_release_high>
    delay_us(2);
10000cf6:	4509                	li	a0,2
10000cf8:	10000097          	auipc	ra,0x10000
10000cfc:	f78080e7          	jalr	-136(ra) # 20000c70 <delay_us>
 *         - 0：
 */
uint8_t gpio_read_bits(uint32_t gpio_bits)
{
	uint8_t ret = 0;
	uint32_t read_gpio_val = GPIO_INOUT->GPIO_I;
10000d00:	400107b7          	lui	a5,0x40010
10000d04:	5380                	lw	s0,32(a5)
    return gpio_read_bits(s_sda_mask);
10000d06:	200027b7          	lui	a5,0x20002
	if(gpio_bits&read_gpio_val)
10000d0a:	cbc7a783          	lw	a5,-836(a5) # 20001cbc <s_sda_mask>
10000d0e:	8c7d                	and	s0,s0,a5
    uint8_t ack = sda_read();
    scl_output_low();
10000d10:	3445                	jal	100007b0 <scl_output_low>
    delay_us(1);
10000d12:	4505                	li	a0,1
10000d14:	10000097          	auipc	ra,0x10000
10000d18:	f5c080e7          	jalr	-164(ra) # 20000c70 <delay_us>

    return (ack == GPIO_LOW);     // ACK 为低
}
10000d1c:	40a2                	lw	ra,8(sp)
10000d1e:	00143513          	seqz	a0,s0
10000d22:	4412                	lw	s0,4(sp)
10000d24:	4482                	lw	s1,0(sp)
10000d26:	0131                	addi	sp,sp,12
10000d28:	8082                	ret
            sda_output_low();
10000d2a:	3c41                	jal	100007ba <sda_output_low>
10000d2c:	b761                	j	10000cb4 <sim_i2c_write_byte+0x18>

10000d2e <gpadc_channel_Init>:
 * 3. Apply hardware configuration
 * 4. Perform ADC calibration
 * 5. Enable ADC module
 */
void gpadc_channel_Init(GPADC_ChannelTypeDef channel)
{
10000d2e:	1131                	addi	sp,sp,-20
10000d30:	c622                	sw	s0,12(sp)
10000d32:	c806                	sw	ra,16(sp)
10000d34:	c426                	sw	s1,8(sp)
10000d36:	c02a                	sw	a0,0(sp)
    REG_GPADC_LDO_EN |= 0x303; // ldo_en=1
10000d38:	420026b7          	lui	a3,0x42002
10000d3c:	0046c783          	lbu	a5,4(a3) # 42002004 <__StackTop+0x21ffe004>
    reg_val = REG_GPADC_LDO_VC;
10000d40:	40080737          	lui	a4,0x40080
10000d44:	10470713          	addi	a4,a4,260 # 40080104 <__StackTop+0x2007c104>
10000d48:	0037e793          	ori	a5,a5,3
    REG_GPADC_LDO_EN |= 0x303; // ldo_en=1
10000d4c:	00f68223          	sb	a5,4(a3)
    reg_val = REG_GPADC_LDO_VC;
10000d50:	431c                	lw	a5,0(a4)
    reg_val &= ~(0x1f << 8);
10000d52:	7679                	lui	a2,0xffffe
10000d54:	0ff60613          	addi	a2,a2,255 # ffffe0ff <__StackTop+0xdfffa0ff>
10000d58:	8ff1                	and	a5,a5,a2
    reg_val |= (0x06 << 8);
10000d5a:	6007e793          	ori	a5,a5,1536
	if(g_gpadc_stat)return;
10000d5e:	20002437          	lui	s0,0x20002
	REG_GPADC_LDO_VC = reg_val; // adda vc 0.95V
10000d62:	c31c                	sw	a5,0(a4)
	if(g_gpadc_stat)return;
10000d64:	8b440413          	addi	s0,s0,-1868 # 200018b4 <id_map>
10000d68:	43844783          	lbu	a5,1080(s0)
10000d6c:	14079d63          	bnez	a5,10000ec6 <gpadc_channel_Init+0x198>
	REG_WRT(0x4000006C,0x3);
10000d70:	400004b7          	lui	s1,0x40000
10000d74:	460d                	li	a2,3
10000d76:	d4f0                	sw	a2,108(s1)
    REG_WRT_BITS(0x42002008, 5, 0, 0x1E);
10000d78:	4698                	lw	a4,8(a3)
10000d7a:	fc077713          	andi	a4,a4,-64
10000d7e:	01e76713          	ori	a4,a4,30
10000d82:	c698                	sw	a4,8(a3)
	REG_WRT(0x40000050,0x1);
10000d84:	4705                	li	a4,1
	delay_us(1); //Tpens 1us
10000d86:	853a                	mv	a0,a4
	REG_WRT(0x40000050,0x1);
10000d88:	c8b8                	sw	a4,80(s1)
	delay_us(1); //Tpens 1us
10000d8a:	10000097          	auipc	ra,0x10000
10000d8e:	ee6080e7          	jalr	-282(ra) # 20000c70 <delay_us>
	REG_WRT(0x40000050,0x3);
10000d92:	460d                	li	a2,3
10000d94:	c8b0                	sw	a2,80(s1)
	delay_us(5); //Tpls 5us
10000d96:	4515                	li	a0,5
10000d98:	10000097          	auipc	ra,0x10000
10000d9c:	ed8080e7          	jalr	-296(ra) # 20000c70 <delay_us>
	REG_WRT(0x40000050,0x7);
10000da0:	469d                	li	a3,7
	delay_us(1); //Tpls 5us
10000da2:	4705                	li	a4,1
10000da4:	853a                	mv	a0,a4
	REG_WRT(0x40000050,0x7);
10000da6:	c8b4                	sw	a3,80(s1)
	delay_us(1); //Tpls 5us
10000da8:	10000097          	auipc	ra,0x10000
10000dac:	ec8080e7          	jalr	-312(ra) # 20000c70 <delay_us>
	REG_WRT(0x40000050,0xF);
10000db0:	473d                	li	a4,15
10000db2:	c8b8                	sw	a4,80(s1)
	delay_us(6); //Tpls 5us
10000db4:	4519                	li	a0,6
10000db6:	10000097          	auipc	ra,0x10000
10000dba:	eba080e7          	jalr	-326(ra) # 20000c70 <delay_us>
    t = *(volatile int *)(0x1f803f30);
10000dbe:	1f8047b7          	lui	a5,0x1f804
10000dc2:	f307a783          	lw	a5,-208(a5) # 1f803f30 <__etext+0xf7ff92c>
    if(t == 0xffffffff)
10000dc6:	577d                	li	a4,-1
    t = *(volatile int *)(0x1f803f30);
10000dc8:	c23e                	sw	a5,4(sp)
    if(t == 0xffffffff)
10000dca:	16e78663          	beq	a5,a4,10000f36 <gpadc_channel_Init+0x208>
    p = 0;
10000dce:	4601                	li	a2,0
        for(j=0; j<8; j++)
10000dd0:	4701                	li	a4,0
            p ^= (((*(q+i))>>j) & 1);
10000dd2:	0ff7f313          	zext.b	t1,a5
        for(j=0; j<8; j++)
10000dd6:	4521                	li	a0,8
            p ^= (((*(q+i))>>j) & 1);
10000dd8:	40e356b3          	sra	a3,t1,a4
10000ddc:	8a85                	andi	a3,a3,1
        for(j=0; j<8; j++)
10000dde:	0705                	addi	a4,a4,1
10000de0:	85b2                	mv	a1,a2
            p ^= (((*(q+i))>>j) & 1);
10000de2:	8e35                	xor	a2,a2,a3
        for(j=0; j<8; j++)
10000de4:	fea71ae3          	bne	a4,a0,10000dd8 <gpadc_channel_Init+0xaa>
            rfbg = 12;
10000de8:	4731                	li	a4,12
        if(otp_check_parity((uint8_t *)(t1 + 0), 1))
10000dea:	00d58463          	beq	a1,a3,10000df2 <gpadc_channel_Init+0xc4>
            rfbg = (t >> 0) & 0xf;
10000dee:	00f7f713          	andi	a4,a5,15
            p ^= (((*(q+i))>>j) & 1);
10000df2:	00614283          	lbu	t0,6(sp)
    p = 0;
10000df6:	4581                	li	a1,0
        for(j=0; j<8; j++)
10000df8:	4681                	li	a3,0
10000dfa:	4321                	li	t1,8
            p ^= (((*(q+i))>>j) & 1);
10000dfc:	40d2d633          	sra	a2,t0,a3
10000e00:	8a05                	andi	a2,a2,1
        for(j=0; j<8; j++)
10000e02:	0685                	addi	a3,a3,1
10000e04:	852e                	mv	a0,a1
            p ^= (((*(q+i))>>j) & 1);
10000e06:	8db1                	xor	a1,a1,a2
        for(j=0; j<8; j++)
10000e08:	fe669ae3          	bne	a3,t1,10000dfc <gpadc_channel_Init+0xce>
            aonbg = 0;
10000e0c:	4681                	li	a3,0
        if(otp_check_parity((uint8_t *)(t1 + 2), 1))
10000e0e:	00c50563          	beq	a0,a2,10000e18 <gpadc_channel_Init+0xea>
            aonbg = (t >> 16) & 0xf;
10000e12:	87c1                	srai	a5,a5,0x10
10000e14:	00f7f693          	andi	a3,a5,15
    t = *(volatile int*)(0x42002008);
10000e18:	42002637          	lui	a2,0x42002
10000e1c:	461c                	lw	a5,8(a2)
    t &= (~(0xf<<27));
10000e1e:	880005b7          	lui	a1,0x88000
10000e22:	15fd                	addi	a1,a1,-1 # 87ffffff <__StackTop+0x67ffbfff>
10000e24:	8fed                	and	a5,a5,a1
    t |= (rfbg << 27);
10000e26:	076e                	slli	a4,a4,0x1b
10000e28:	8fd9                	or	a5,a5,a4
10000e2a:	c23e                	sw	a5,4(sp)
    *(volatile int*)(0x42002008) = t;
10000e2c:	c61c                	sw	a5,8(a2)
    t = *(volatile int*)(0x42002008);
10000e2e:	461c                	lw	a5,8(a2)
    t = *(volatile int*)(0x40080104);
10000e30:	40080737          	lui	a4,0x40080
10000e34:	10470713          	addi	a4,a4,260 # 40080104 <__StackTop+0x2007c104>
    t >>= 27;
10000e38:	87ed                	srai	a5,a5,0x1b
    t &= 0xf;
10000e3a:	8bbd                	andi	a5,a5,15
10000e3c:	c23e                	sw	a5,4(sp)
    t = *(volatile int*)(0x40080104);
10000e3e:	431c                	lw	a5,0(a4)
    t &= (~(0xf<<14));
10000e40:	fffc4637          	lui	a2,0xfffc4
10000e44:	167d                	addi	a2,a2,-1 # fffc3fff <__StackTop+0xdffbffff>
10000e46:	8ff1                	and	a5,a5,a2
    t |= (aonbg << 14);
10000e48:	06ba                	slli	a3,a3,0xe
10000e4a:	8fd5                	or	a5,a5,a3
10000e4c:	c23e                	sw	a5,4(sp)
    *(volatile int*)(0x40080104) = t;
10000e4e:	c31c                	sw	a5,0(a4)
    t = *(volatile int*)(0x40080104);
10000e50:	431c                	lw	a5,0(a4)
	stasus = gpadc_InternalCalibrationOneRange(&g_gpadc_div1_a, &g_gpadc_div1_b, GPADC_OTP_CALI_DIV1_HIGH, GPADC_OTP_CALI_DIV1_LOW, GPADC_CALI_DIV1_DELTA_HI, GPADC_CALI_DIV1_DELTA_LO);
10000e52:	41c40593          	addi	a1,s0,1052
10000e56:	1f8047b7          	lui	a5,0x1f804
10000e5a:	f3c7a603          	lw	a2,-196(a5) # 1f803f3c <__etext+0xf7ff938>
10000e5e:	f407a683          	lw	a3,-192(a5)
10000e62:	41840513          	addi	a0,s0,1048
10000e66:	3379                	jal	10000bf4 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_div2_a, &g_gpadc_div2_b, GPADC_OTP_CALI_DIV2_HIGH, GPADC_OTP_CALI_DIV2_LOW, GPADC_CALI_DIV2_DELTA_HI, GPADC_CALI_DIV2_DELTA_LO);
10000e68:	1f8047b7          	lui	a5,0x1f804
10000e6c:	f447a603          	lw	a2,-188(a5) # 1f803f44 <__etext+0xf7ff940>
10000e70:	f487a683          	lw	a3,-184(a5)
10000e74:	42440593          	addi	a1,s0,1060
10000e78:	42040513          	addi	a0,s0,1056
10000e7c:	3ba5                	jal	10000bf4 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_div3_a, &g_gpadc_div3_b, GPADC_OTP_CALI_DIV3_HIGH, GPADC_OTP_CALI_DIV3_LOW, GPADC_CALI_DIV3_DELTA_HI, GPADC_CALI_DIV3_DELTA_LO);
10000e7e:	1f8047b7          	lui	a5,0x1f804
10000e82:	f4c7a603          	lw	a2,-180(a5) # 1f803f4c <__etext+0xf7ff948>
10000e86:	f507a683          	lw	a3,-176(a5)
10000e8a:	42c40593          	addi	a1,s0,1068
10000e8e:	42840513          	addi	a0,s0,1064
10000e92:	338d                	jal	10000bf4 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_div4_a, &g_gpadc_div4_b, GPADC_OTP_CALI_DIV4_HIGH, GPADC_OTP_CALI_DIV4_LOW, GPADC_CALI_DIV4_DELTA_HI, GPADC_CALI_DIV4_DELTA_LO);
10000e94:	1f8047b7          	lui	a5,0x1f804
10000e98:	f547a603          	lw	a2,-172(a5) # 1f803f54 <__etext+0xf7ff950>
10000e9c:	f587a683          	lw	a3,-168(a5)
10000ea0:	43440593          	addi	a1,s0,1076
10000ea4:	43040513          	addi	a0,s0,1072
10000ea8:	33b1                	jal	10000bf4 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_vbat_a, &g_gpadc_vbat_b, GPADC_OTP_CALI_VBAT_HIGH, GPADC_OTP_CALI_VBAT_LOW, GPADC_CALI_VBAT_DELTA_HI, GPADC_CALI_VBAT_DELTA_LO);
10000eaa:	1f8047b7          	lui	a5,0x1f804
10000eae:	f707a603          	lw	a2,-144(a5) # 1f803f70 <__etext+0xf7ff96c>
10000eb2:	f747a683          	lw	a3,-140(a5)
10000eb6:	41040593          	addi	a1,s0,1040
10000eba:	40c40513          	addi	a0,s0,1036
10000ebe:	3b1d                	jal	10000bf4 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    g_gpadc_stat = 1;
10000ec0:	4785                	li	a5,1
10000ec2:	42f40c23          	sb	a5,1080(s0)
	*(volatile int *)(0x40000028) |= (1<<15);
10000ec6:	40000737          	lui	a4,0x40000
10000eca:	571c                	lw	a5,40(a4)
10000ecc:	66a1                	lui	a3,0x8
    t &= (~(0x1f<<8));
10000ece:	7679                	lui	a2,0xffffe
	*(volatile int *)(0x40000028) |= (1<<15);
10000ed0:	8fd5                	or	a5,a5,a3
10000ed2:	d71c                	sw	a5,40(a4)
                                    (GPADC_InitStruct->GPADC_NegativeInputChannel << 4) |
10000ed4:	4702                	lw	a4,0(sp)
10000ed6:	679d                	lui	a5,0x7
10000ed8:	88078793          	addi	a5,a5,-1920 # 6880 <param.c.a50d06f2+0x4bf>
10000edc:	00f764b3          	or	s1,a4,a5
10000ee0:	04c2                	slli	s1,s1,0x10
        GPADC_ANA->GPADC_CTRL =     (GPADC_InitStruct->GPADC_InputDivide << 13)         |
10000ee2:	400407b7          	lui	a5,0x40040
                                    (GPADC_InitStruct->GPADC_NegativeInputChannel << 4) |
10000ee6:	80c1                	srli	s1,s1,0x10
        GPADC_ANA->GPADC_CTRL =     (GPADC_InitStruct->GPADC_InputDivide << 13)         |
10000ee8:	00979223          	sh	s1,4(a5) # 40040004 <__StackTop+0x2003c004>
    GPADC_DIG->GPADC_ACTION =   (GPADC_InitStruct->GPADC_AverageWindow << 12)       |
10000eec:	671d                	lui	a4,0x7
10000eee:	d3b8                	sw	a4,96(a5)
    GPADC_DIG->GPADC_CLK_CTRL = (GPADC_InitStruct->GPADC_ClkDivide << 8)            |
10000ef0:	30e00713          	li	a4,782
10000ef4:	dbb8                	sw	a4,112(a5)
    *(volatile int *)(0x42002004) |= 0x301;
10000ef6:	420026b7          	lui	a3,0x42002
10000efa:	42d8                	lw	a4,4(a3)
    t &= (~(0x1f<<8));
10000efc:	0ff60613          	addi	a2,a2,255 # ffffe0ff <__StackTop+0xdfffa0ff>
    GPADC_InitStruct.GPADC_AverageWindow = GPADC_AVG_NUM_128;
    GPADC_InitStruct.GPADC_ContinueMode = DISABLE;
	gpadc_start_calibration();
    gpadc_init(&GPADC_InitStruct);
    gpadc_cmd(ENABLE); // enable
}
10000f00:	40c2                	lw	ra,16(sp)
    *(volatile int *)(0x42002004) |= 0x301;
10000f02:	30176713          	ori	a4,a4,769
10000f06:	c2d8                	sw	a4,4(a3)
    t = *(volatile int*)(0x40080104);
10000f08:	400806b7          	lui	a3,0x40080
10000f0c:	10468693          	addi	a3,a3,260 # 40080104 <__StackTop+0x2007c104>
10000f10:	4298                	lw	a4,0(a3)
}
10000f12:	4432                	lw	s0,12(sp)
10000f14:	44a2                	lw	s1,8(sp)
    t &= (~(0x1f<<8));
10000f16:	8f71                	and	a4,a4,a2
    t |= (6 << 8);
10000f18:	60076713          	ori	a4,a4,1536
    *(volatile int*)(0x40080104) = t;
10000f1c:	c298                	sw	a4,0(a3)
        GPADC_ANA->GPADC_EN |= (uint32_t)(ENABLE << 1);
10000f1e:	0007c703          	lbu	a4,0(a5)
10000f22:	00276713          	ori	a4,a4,2
10000f26:	00e78023          	sb	a4,0(a5)
        GPADC_DIG->GPADC_ACTION |= (uint32_t)(ENABLE << 1);
10000f2a:	53b8                	lw	a4,96(a5)
10000f2c:	00276713          	ori	a4,a4,2
10000f30:	d3b8                	sw	a4,96(a5)
}
10000f32:	0151                	addi	sp,sp,20
10000f34:	8082                	ret
        aonbg = 2;
10000f36:	4689                	li	a3,2
        rfbg = 10;
10000f38:	4729                	li	a4,10
10000f3a:	bdf9                	j	10000e18 <gpadc_channel_Init+0xea>

10000f3c <param_save>:
{
10000f3c:	1161                	addi	sp,sp,-8
10000f3e:	c022                	sw	s0,0(sp)
	flash_write(FLASH_ADDR_BASE, (uint8_t *)&magic_word, sizeof(magic_word));
10000f40:	20002437          	lui	s0,0x20002
{
10000f44:	c206                	sw	ra,4(sp)
	flash_write(FLASH_ADDR_BASE, (uint8_t *)&magic_word, sizeof(magic_word));
10000f46:	8b440413          	addi	s0,s0,-1868 # 200018b4 <id_map>
	flash_sector_erase(FLASH_ADDR_BASE);                                			// 擦除Flash扇区
10000f4a:	10000097          	auipc	ra,0x10000
10000f4e:	89a080e7          	jalr	-1894(ra) # 200007e4 <flash_sector_erase.constprop.0>
	flash_write(FLASH_ADDR_BASE, (uint8_t *)&magic_word, sizeof(magic_word));
10000f52:	43c40593          	addi	a1,s0,1084
10000f56:	4611                	li	a2,4
10000f58:	1003c537          	lui	a0,0x1003c
10000f5c:	10000097          	auipc	ra,0x10000
10000f60:	98e080e7          	jalr	-1650(ra) # 200008ea <flash_write>
	flash_write(FLASH_ADDR_BASE + sizeof(magic_word), (uint8_t *)&app_param, PARAMS_SIZE);                // 将测试数据写入Flash
10000f64:	38040593          	addi	a1,s0,896
}
10000f68:	4402                	lw	s0,0(sp)
10000f6a:	4092                	lw	ra,4(sp)
	flash_write(FLASH_ADDR_BASE + sizeof(magic_word), (uint8_t *)&app_param, PARAMS_SIZE);                // 将测试数据写入Flash
10000f6c:	1003c537          	lui	a0,0x1003c
10000f70:	4651                	li	a2,20
10000f72:	0511                	addi	a0,a0,4 # 1003c004 <__etext+0x37a00>
}
10000f74:	0121                	addi	sp,sp,8
	flash_write(FLASH_ADDR_BASE + sizeof(magic_word), (uint8_t *)&app_param, PARAMS_SIZE);                // 将测试数据写入Flash
10000f76:	10000317          	auipc	t1,0x10000
10000f7a:	97430067          	jr	-1676(t1) # 200008ea <flash_write>

10000f7e <ir_event_handle>:
		ir_key_lock = 0;
	}
}

uint8_t ir_event_handle(uint32_t ircode, uint8_t is_ir, uint8_t press_sta)
{
10000f7e:	1101                	addi	sp,sp,-32
10000f80:	cc22                	sw	s0,24(sp)
	if (ir_key_lock) return 0;
10000f82:	20002437          	lui	s0,0x20002
{
10000f86:	ce06                	sw	ra,28(sp)
10000f88:	ca26                	sw	s1,20(sp)
	if (ir_key_lock) return 0;
10000f8a:	8b440413          	addi	s0,s0,-1868 # 200018b4 <id_map>
10000f8e:	44044783          	lbu	a5,1088(s0)
{
10000f92:	c22a                	sw	a0,4(sp)
10000f94:	c82e                	sw	a1,16(sp)
	if (ir_key_lock) return 0;
10000f96:	c03e                	sw	a5,0(sp)
10000f98:	28079d63          	bnez	a5,10001232 <ir_event_handle+0x2b4>
10000f9c:	84b2                	mv	s1,a2
	
	uint8_t light_last_status = LIGHT_STATUS_ON_TRG;
	uint8_t press_statu = 0;
	if (is_ir)
10000f9e:	c199                	beqz	a1,10000fa4 <ir_event_handle+0x26>
	}
}

uint8_t get_ir_key_statu(void)
{
	return myPressStatus.press_statu;
10000fa0:	3f844483          	lbu	s1,1016(s0)
	if (param_get_mode() == PARAM_SENSOR_MODE)
	{
		is_flicker = 1;
	}
	//log_printf("press_statu:%d\n", press_statu);
	if ((uint8_t)ircode == 0x45)	//用户码
10000fa4:	00414783          	lbu	a5,4(sp)
10000fa8:	04500713          	li	a4,69
10000fac:	08e79a63          	bne	a5,a4,10001040 <ir_event_handle+0xc2>
    return app_param.mode;
10000fb0:	38044703          	lbu	a4,896(s0)
	{
		switch (ircode >> 24) {
10000fb4:	46fd                	li	a3,31
	if (param_get_mode() == PARAM_SENSOR_MODE)
10000fb6:	fff70793          	addi	a5,a4,-1 # 6fff <ir_receiver.c.667551a3+0x211>
10000fba:	0017b793          	seqz	a5,a5
10000fbe:	c63e                	sw	a5,12(sp)
		switch (ircode >> 24) {
10000fc0:	4792                	lw	a5,4(sp)
10000fc2:	83e1                	srli	a5,a5,0x18
10000fc4:	c43e                	sw	a5,8(sp)
10000fc6:	f2078793          	addi	a5,a5,-224
10000fca:	0af6ed63          	bltu	a3,a5,10001084 <ir_event_handle+0x106>
10000fce:	100046b7          	lui	a3,0x10004
10000fd2:	078a                	slli	a5,a5,0x2
10000fd4:	16468693          	addi	a3,a3,356 # 10004164 <__ashrdi3+0x2a>
10000fd8:	97b6                	add	a5,a5,a3
10000fda:	439c                	lw	a5,0(a5)
10000fdc:	8782                	jr	a5
    app_param.mode = val;
10000fde:	38040023          	sb	zero,896(s0)
    app_param.on_duty = val;
10000fe2:	06400793          	li	a5,100
10000fe6:	38f409a3          	sb	a5,915(s0)
    if(auto_save) param_save();
10000fea:	3f89                	jal	10000f3c <param_save>
			case LAMP_MODE:
				is_flicker = 1;
				param_set_mode(PARAM_LAMP_MODE, 0);
				param_set_on_duty(100, 1);
				light_last_status = LIGHT_STATUS_ON_FULL;
10000fec:	4785                	li	a5,1
10000fee:	a809                	j	10001000 <ir_event_handle+0x82>
    app_param.mode = val;
10000ff0:	4789                	li	a5,2
10000ff2:	38f40023          	sb	a5,896(s0)
    if(auto_save) param_save();
10000ff6:	3799                	jal	10000f3c <param_save>
    app_param.on_duty = val;
10000ff8:	380409a3          	sb	zero,915(s0)
    if(auto_save) param_save();
10000ffc:	3781                	jal	10000f3c <param_save>
				break;
			case OFF:
				is_flicker = 1;
				param_set_mode(PARAM_OFF_MODE, 1);
				param_set_on_duty(0, 1);
				light_last_status = LIGHT_STATUS_OFF;
10000ffe:	4781                	li	a5,0
	if ((dev_get_light_status() == LIGHT_STATUS_ON_FULL) || (dev_get_light_status() == LIGHT_STATUS_ON_TRG))	// 如果是亮灯时进行闪烁，闪烁的次数必须为双数
10001000:	39842703          	lw	a4,920(s0)
    blink.last_staus = last_staus;
10001004:	3ef42023          	sw	a5,992(s0)
	if ((blink.last_staus == LIGHT_STATUS_ON_FULL) || (blink.last_staus == LIGHT_STATUS_ON_TRG))
10001008:	17fd                	addi	a5,a5,-1
	if ((dev_get_light_status() == LIGHT_STATUS_ON_FULL) || (dev_get_light_status() == LIGHT_STATUS_ON_TRG))	// 如果是亮灯时进行闪烁，闪烁的次数必须为双数
1000100a:	177d                	addi	a4,a4,-1
	if ((blink.last_staus == LIGHT_STATUS_ON_FULL) || (blink.last_staus == LIGHT_STATUS_ON_TRG))
1000100c:	0027b793          	sltiu	a5,a5,2
		blink.remain = flick_times + flick_times % 2; 
10001010:	00273713          	sltiu	a4,a4,2
10001014:	0705                	addi	a4,a4,1
	if ((blink.last_staus == LIGHT_STATUS_ON_FULL) || (blink.last_staus == LIGHT_STATUS_ON_TRG))
10001016:	3cf40f23          	sb	a5,990(s0)
    blink.period_us = period_ms * 1000;
1000101a:	67e1                	lui	a5,0x18
1000101c:	3ce40ea3          	sb	a4,989(s0)
10001020:	6a078793          	addi	a5,a5,1696 # 186a0 <hal_clock.c.088e3e55+0x311d>
10001024:	38040713          	addi	a4,s0,896
10001028:	d37c                	sw	a5,100(a4)
    blink.active = 1;
1000102a:	4785                	li	a5,1
1000102c:	3cf40e23          	sb	a5,988(s0)
    light_status = LIGHT_STATUS_FILCK;
10001030:	4791                	li	a5,4
10001032:	cf1c                	sw	a5,24(a4)
	dev_light_ficker_dim();
10001034:	cbcff0ef          	jal	100004f0 <dev_light_ficker_dim>
		}
		
		if (is_flicker)
		{
			dev_light_ficker_start(100, 1, light_last_status);
			trg_on_tick_time = hal_clock_get_system_tick();	//记录触发时间
10001038:	28442783          	lw	a5,644(s0)
1000103c:	44f42623          	sw	a5,1100(s0)
		}
		
		return is_ir_send;	// 返回该键是否已转发，供调用方决定是否启动2.4G重发
	}
	return 0;
}
10001040:	40f2                	lw	ra,28(sp)
10001042:	4462                	lw	s0,24(sp)
10001044:	4502                	lw	a0,0(sp)
10001046:	44d2                	lw	s1,20(sp)
10001048:	6105                	addi	sp,sp,32
1000104a:	8082                	ret
    app_param.group = val;
1000104c:	57fd                	li	a5,-1
1000104e:	38f40923          	sb	a5,914(s0)
    if(auto_save) param_save();
10001052:	35ed                	jal	10000f3c <param_save>
				ir_key_lock = 1;
10001054:	4785                	li	a5,1
10001056:	44f40023          	sb	a5,1088(s0)
				tick_ir_key_lock = hal_clock_get_system_tick();
1000105a:	28442783          	lw	a5,644(s0)
1000105e:	44f42223          	sw	a5,1092(s0)
		if (is_flicker)
10001062:	47b2                	lw	a5,12(sp)
10001064:	dff1                	beqz	a5,10001040 <ir_event_handle+0xc2>
10001066:	4789                	li	a5,2
10001068:	bf61                	j	10001000 <ir_event_handle+0x82>
    app_param.radar_sensitivity = val;
1000106a:	67b5                	lui	a5,0xd
1000106c:	6d878793          	addi	a5,a5,1752 # d6d8 <driver_gpio.c.3c9d1777+0xa9b>
10001070:	38f42223          	sw	a5,900(s0)
    memset(radar_adc_list, 0, sizeof(radar_adc_list));
}

void dev_set_radar_th_iir(void)
{
	th_iir = param_get_radar_sensitivity();
10001074:	44f42423          	sw	a5,1096(s0)
    app_param.mode = val;
10001078:	4785                	li	a5,1
1000107a:	38f40023          	sb	a5,896(s0)
    if(auto_save) param_save();
1000107e:	3d7d                	jal	10000f3c <param_save>
				is_flicker = 1;
10001080:	4785                	li	a5,1
10001082:	c63e                	sw	a5,12(sp)
		if (is_ir_send && is_ir)
10001084:	47c2                	lw	a5,16(sp)
10001086:	cfa9                	beqz	a5,100010e0 <ir_event_handle+0x162>
	uint8_t id = create_unique_id();
10001088:	82cff0ef          	jal	100000b4 <create_unique_id>
1000108c:	85aa                	mv	a1,a0
	add_data_id(EVENT_IR, id);
1000108e:	c02a                	sw	a0,0(sp)
10001090:	4505                	li	a0,1
10001092:	8a0ff0ef          	jal	10000132 <add_data_id>
	adv_tx_buf_ir[15] = param_get_group();
10001096:	200007b7          	lui	a5,0x20000
1000109a:	0c078513          	addi	a0,a5,192 # 200000c0 <adv_tx_buf_ir>
1000109e:	39244783          	lbu	a5,914(s0)
	adv_tx_buf_ir[16] = id;
100010a2:	4582                	lw	a1,0(sp)
	rf_private_2g4_tx_data(adv_tx_buf_ir,39, rf_cfg.channel);  // 发送数据
100010a4:	02855603          	lhu	a2,40(a0)
	adv_tx_buf_ir[15] = param_get_group();
100010a8:	00f507a3          	sb	a5,15(a0)
	adv_tx_buf_ir[17] = EVENT_IR;
100010ac:	4785                	li	a5,1
100010ae:	00f508a3          	sb	a5,17(a0)
	adv_tx_buf_ir[18] = (ir_code >> 24) & 0xFF;
100010b2:	47a2                	lw	a5,8(sp)
	adv_tx_buf_ir[16] = id;
100010b4:	00b50823          	sb	a1,16(a0)
	rf_private_2g4_tx_data(adv_tx_buf_ir,39, rf_cfg.channel);  // 发送数据
100010b8:	02700593          	li	a1,39
	adv_tx_buf_ir[18] = (ir_code >> 24) & 0xFF;
100010bc:	00f50923          	sb	a5,18(a0)
	adv_tx_buf_ir[19] = (ir_code >> 16) & 0xFF;
100010c0:	4792                	lw	a5,4(sp)
	adv_tx_buf_ir[22] = press_status;
100010c2:	00950b23          	sb	s1,22(a0)
	adv_tx_buf_ir[19] = (ir_code >> 16) & 0xFF;
100010c6:	83c1                	srli	a5,a5,0x10
100010c8:	00f509a3          	sb	a5,19(a0)
	adv_tx_buf_ir[20] = (ir_code >> 8) & 0xFF;
100010cc:	4792                	lw	a5,4(sp)
100010ce:	83a1                	srli	a5,a5,0x8
100010d0:	00f50a23          	sb	a5,20(a0)
	adv_tx_buf_ir[21] = (ir_code) & 0xFF;
100010d4:	04500793          	li	a5,69
100010d8:	00f50aa3          	sb	a5,21(a0)
	rf_private_2g4_tx_data(adv_tx_buf_ir,39, rf_cfg.channel);  // 发送数据
100010dc:	535020ef          	jal	10003e10 <rf_private_2g4_tx_data>
				is_flicker = 1;
100010e0:	4785                	li	a5,1
100010e2:	c03e                	sw	a5,0(sp)
100010e4:	bfbd                	j	10001062 <ir_event_handle+0xe4>
    app_param.group = val;
100010e6:	4785                	li	a5,1
100010e8:	38f40923          	sb	a5,914(s0)
    if(auto_save) param_save();
100010ec:	3d81                	jal	10000f3c <param_save>
		if (is_ir_send && is_ir)
100010ee:	bf95                	j	10001062 <ir_event_handle+0xe4>
    app_param.group = val;
100010f0:	4789                	li	a5,2
100010f2:	bfdd                	j	100010e8 <ir_event_handle+0x16a>
100010f4:	478d                	li	a5,3
100010f6:	bfcd                	j	100010e8 <ir_event_handle+0x16a>
100010f8:	4791                	li	a5,4
100010fa:	b7fd                	j	100010e8 <ir_event_handle+0x16a>
    app_param.duty = val;
100010fc:	06400793          	li	a5,100
10001100:	38f40123          	sb	a5,898(s0)
    if(auto_save) param_save();
10001104:	3d25                	jal	10000f3c <param_save>
10001106:	bfbd                	j	10001084 <ir_event_handle+0x106>
    app_param.duty = val;
10001108:	03200793          	li	a5,50
1000110c:	bfd5                	j	10001100 <ir_event_handle+0x182>
				if (param_get_mode() == PARAM_LAMP_MODE || param_get_mode() == PARAM_OFF_MODE)
1000110e:	0fd77713          	andi	a4,a4,253
10001112:	f71d                	bnez	a4,10001040 <ir_event_handle+0xc2>
					param_set_on_duty((param_get_on_duty() + 10 <= 100) ? param_get_on_duty() + 10 : 100, 1);
10001114:	39344683          	lbu	a3,915(s0)
    app_param.mode = val;
10001118:	38040023          	sb	zero,896(s0)
1000111c:	05a00713          	li	a4,90
10001120:	87b6                	mv	a5,a3
10001122:	00d77363          	bgeu	a4,a3,10001128 <ir_event_handle+0x1aa>
10001126:	87ba                	mv	a5,a4
10001128:	07a9                	addi	a5,a5,10
1000112a:	bd75                	j	10000fe6 <ir_event_handle+0x68>
				if (param_get_mode() == PARAM_LAMP_MODE)
1000112c:	f0071ae3          	bnez	a4,10001040 <ir_event_handle+0xc2>
					param_set_on_duty((param_get_on_duty() - 10 >= 10) ? param_get_on_duty() - 10 : 10, 1);
10001130:	39344683          	lbu	a3,915(s0)
10001134:	4751                	li	a4,20
10001136:	87b6                	mv	a5,a3
10001138:	00e6f363          	bgeu	a3,a4,1000113e <ir_event_handle+0x1c0>
1000113c:	87ba                	mv	a5,a4
1000113e:	17d9                	addi	a5,a5,-10
10001140:	b55d                	j	10000fe6 <ir_event_handle+0x68>
    app_param.radar_sensitivity = val;
10001142:	67d9                	lui	a5,0x16
10001144:	f9078793          	addi	a5,a5,-112 # 15f90 <hal_clock.c.088e3e55+0xa0d>
10001148:	38f42223          	sw	a5,900(s0)
    if(auto_save) param_save();
1000114c:	3bc5                	jal	10000f3c <param_save>
1000114e:	38442783          	lw	a5,900(s0)
10001152:	44f42423          	sw	a5,1096(s0)
}
10001156:	b73d                	j	10001084 <ir_event_handle+0x106>
    app_param.radar_sensitivity = val;
10001158:	67c5                	lui	a5,0x11
1000115a:	17078793          	addi	a5,a5,368 # 11170 <driver_uart.c.e401cd91+0x8c0>
1000115e:	b7ed                	j	10001148 <ir_event_handle+0x1ca>
10001160:	67ad                	lui	a5,0xb
10001162:	fc878793          	addi	a5,a5,-56 # afc8 <driver_flash.c.7d11200a+0x130>
10001166:	b7cd                	j	10001148 <ir_event_handle+0x1ca>
				if (press_statu == IR_KEY_SHORT)
10001168:	4785                	li	a5,1
1000116a:	00f49663          	bne	s1,a5,10001176 <ir_event_handle+0x1f8>
1000116e:	67a5                	lui	a5,0x9
10001170:	8b878793          	addi	a5,a5,-1864 # 88b8 <dev_radar.c.0f11d19a+0x831>
10001174:	bfd1                	j	10001148 <ir_event_handle+0x1ca>
				} else if (press_statu == IR_KEY_LONG)
10001176:	4789                	li	a5,2
10001178:	fcf49be3          	bne	s1,a5,1000114e <ir_event_handle+0x1d0>
1000117c:	67a1                	lui	a5,0x8
1000117e:	0e878793          	addi	a5,a5,232 # 80e8 <dev_radar.c.0f11d19a+0x61>
10001182:	b7d9                	j	10001148 <ir_event_handle+0x1ca>
    app_param.dim_duty = val;
10001184:	380401a3          	sb	zero,899(s0)
10001188:	bfb5                	j	10001104 <ir_event_handle+0x186>
1000118a:	47a9                	li	a5,10
1000118c:	38f401a3          	sb	a5,899(s0)
10001190:	bf95                	j	10001104 <ir_event_handle+0x186>
10001192:	47d1                	li	a5,20
10001194:	bfe5                	j	1000118c <ir_event_handle+0x20e>
10001196:	47f9                	li	a5,30
10001198:	bfd5                	j	1000118c <ir_event_handle+0x20e>
				if (press_statu == IR_KEY_SHORT)
1000119a:	4785                	li	a5,1
1000119c:	00f49863          	bne	s1,a5,100011ac <ir_event_handle+0x22e>
    app_param.delay = val;
100011a0:	6789                	lui	a5,0x2
100011a2:	71078793          	addi	a5,a5,1808 # 2710 <__STACK_SIZE+0x2410>
100011a6:	38f42423          	sw	a5,904(s0)
100011aa:	bfa9                	j	10001104 <ir_event_handle+0x186>
				} else if (press_statu == IR_KEY_LONG)
100011ac:	4789                	li	a5,2
100011ae:	ecf49be3          	bne	s1,a5,10001084 <ir_event_handle+0x106>
100011b2:	7d000793          	li	a5,2000
100011b6:	bfc5                	j	100011a6 <ir_event_handle+0x228>
				if (press_statu == IR_KEY_SHORT)
100011b8:	4785                	li	a5,1
100011ba:	00f49663          	bne	s1,a5,100011c6 <ir_event_handle+0x248>
100011be:	6795                	lui	a5,0x5
100011c0:	e2078793          	addi	a5,a5,-480 # 4e20 <app_2g4.c.725945f9+0xb5>
100011c4:	b7cd                	j	100011a6 <ir_event_handle+0x228>
				} else if (press_statu == IR_KEY_LONG)
100011c6:	4789                	li	a5,2
100011c8:	eaf49ee3          	bne	s1,a5,10001084 <ir_event_handle+0x106>
100011cc:	0002c7b7          	lui	a5,0x2c
100011d0:	f2078793          	addi	a5,a5,-224 # 2bf20 <hal_clock.c.088e3e55+0x1699d>
100011d4:	bfc9                	j	100011a6 <ir_event_handle+0x228>
				if (press_statu == IR_KEY_SHORT)
100011d6:	4785                	li	a5,1
100011d8:	00f49663          	bne	s1,a5,100011e4 <ir_event_handle+0x266>
100011dc:	679d                	lui	a5,0x7
100011de:	53078793          	addi	a5,a5,1328 # 7530 <ir_receiver.c.667551a3+0x742>
100011e2:	b7d1                	j	100011a6 <ir_event_handle+0x228>
				} else if (press_statu == IR_KEY_LONG)
100011e4:	4789                	li	a5,2
100011e6:	e8f49fe3          	bne	s1,a5,10001084 <ir_event_handle+0x106>
100011ea:	000497b7          	lui	a5,0x49
100011ee:	3e078793          	addi	a5,a5,992 # 493e0 <__ROM_SIZE+0x93e0>
100011f2:	bf55                	j	100011a6 <ir_event_handle+0x228>
				if (press_statu == IR_KEY_SHORT)
100011f4:	4785                	li	a5,1
100011f6:	00f49663          	bne	s1,a5,10001202 <ir_event_handle+0x284>
100011fa:	67bd                	lui	a5,0xf
100011fc:	a6078793          	addi	a5,a5,-1440 # ea60 <driver_timer.c.91026fd2+0xc2>
10001200:	b75d                	j	100011a6 <ir_event_handle+0x228>
				} else if (press_statu == IR_KEY_LONG)
10001202:	4789                	li	a5,2
10001204:	e8f490e3          	bne	s1,a5,10001084 <ir_event_handle+0x106>
10001208:	000927b7          	lui	a5,0x92
1000120c:	7c078793          	addi	a5,a5,1984 # 927c0 <__ROM_SIZE+0x527c0>
10001210:	bf59                	j	100011a6 <ir_event_handle+0x228>
    app_param.light_threshold = val;
10001212:	6785                	lui	a5,0x1
10001214:	96078793          	addi	a5,a5,-1696 # 960 <__STACK_SIZE+0x660>
10001218:	38f41823          	sh	a5,912(s0)
1000121c:	b5e5                	j	10001104 <ir_event_handle+0x186>
1000121e:	6785                	lui	a5,0x1
10001220:	8ac78793          	addi	a5,a5,-1876 # 8ac <__STACK_SIZE+0x5ac>
10001224:	bfd5                	j	10001218 <ir_event_handle+0x29a>
10001226:	0bb00793          	li	a5,187
1000122a:	b7fd                	j	10001218 <ir_event_handle+0x29a>
1000122c:	38041823          	sh	zero,912(s0)
10001230:	bdd1                	j	10001104 <ir_event_handle+0x186>
	if (ir_key_lock) return 0;
10001232:	c002                	sw	zero,0(sp)
10001234:	b531                	j	10001040 <ir_event_handle+0xc2>

10001236 <log_printf>:

    return 0;
}

void log_printf(const char *format, ...)
{
10001236:	eec10113          	addi	sp,sp,-276
1000123a:	c02a                	sw	a0,0(sp)
1000123c:	df86                	sw	ra,252(sp)
1000123e:	dda2                	sw	s0,248(sp)
10001240:	dba6                	sw	s1,244(sp)
10001242:	0948                	addi	a0,sp,148
10001244:	dd7c                	sw	a5,124(a0)
10001246:	d56c                	sw	a1,108(a0)
10001248:	d930                	sw	a2,112(a0)
1000124a:	d974                	sw	a3,116(a0)
1000124c:	dd38                	sw	a4,120(a0)
	va_list ap;

	va_start(ap, format);
1000124e:	021c                	addi	a5,sp,256
10001250:	ca3e                	sw	a5,20(sp)
    uint8_t uart_tx_local_ptr = 0;
10001252:	000109a3          	sb	zero,19(sp)
    char HexFormat = 0;
10001256:	c202                	sw	zero,4(sp)
    while(*format)
10001258:	4702                	lw	a4,0(sp)
1000125a:	00074703          	lbu	a4,0(a4)
1000125e:	e729                	bnez	a4,100012a8 <log_printf+0x72>
    uart_send(LOG_UART, uart_tx_buff, uart_tx_local_ptr);
10001260:	01314583          	lbu	a1,19(sp)
10001264:	1068                	addi	a0,sp,44
10001266:	32b5                	jal	10000bd2 <uart_send.constprop.0>

    dbg_print_string_raw(format, ap);

    va_end(ap);
}
10001268:	50fe                	lw	ra,252(sp)
1000126a:	546e                	lw	s0,248(sp)
1000126c:	54de                	lw	s1,244(sp)
1000126e:	11410113          	addi	sp,sp,276
10001272:	8082                	ret
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
10001274:	0685                	addi	a3,a3,1
10001276:	4702                	lw	a4,0(sp)
10001278:	00d70433          	add	s0,a4,a3
1000127c:	00044703          	lbu	a4,0(s0)
10001280:	1cc70863          	beq	a4,a2,10001450 <log_printf+0x21a>
10001284:	fb65                	bnez	a4,10001274 <log_printf+0x3e>
        if(ulIdx>0)
10001286:	ce99                	beqz	a3,100012a4 <log_printf+0x6e>
            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format, ulIdx);
10001288:	4602                	lw	a2,0(sp)
1000128a:	01310593          	addi	a1,sp,19
1000128e:	1068                	addi	a0,sp,44
10001290:	c63e                	sw	a5,12(sp)
10001292:	c43a                	sw	a4,8(sp)
10001294:	adeff0ef          	jal	10000572 <print_string_to_buf>
        if(*format == '%')
10001298:	4722                	lw	a4,8(sp)
1000129a:	02500693          	li	a3,37
1000129e:	47b2                	lw	a5,12(sp)
100012a0:	1ad70a63          	beq	a4,a3,10001454 <log_printf+0x21e>
        format += ulIdx;
100012a4:	c022                	sw	s0,0(sp)
100012a6:	bf4d                	j	10001258 <log_printf+0x22>
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
100012a8:	4681                	li	a3,0
100012aa:	02500613          	li	a2,37
100012ae:	b7e1                	j	10001276 <log_printf+0x40>
           switch(*format++)
100012b0:	f9d70713          	addi	a4,a4,-99
100012b4:	0ff77713          	zext.b	a4,a4
100012b8:	465d                	li	a2,23
100012ba:	1ce66b63          	bltu	a2,a4,10001490 <log_printf+0x25a>
100012be:	10004637          	lui	a2,0x10004
100012c2:	070a                	slli	a4,a4,0x2
100012c4:	1e460613          	addi	a2,a2,484 # 100041e4 <__ashrdi3+0xaa>
100012c8:	9732                	add	a4,a4,a2
100012ca:	4318                	lw	a4,0(a4)
100012cc:	8702                	jr	a4
100012ce:	05800693          	li	a3,88
100012d2:	1ad71f63          	bne	a4,a3,10001490 <log_printf+0x25a>
                    ulValue = va_arg(vaArgP, unsigned long);
100012d6:	00478493          	addi	s1,a5,4
100012da:	439c                	lw	a5,0(a5)
                     HexFormat='x';
100012dc:	c23a                	sw	a4,4(sp)
                    ulNeg = 0;
100012de:	4601                	li	a2,0
                    ulBase = 16;
100012e0:	4741                	li	a4,16
                        ulValue = -(long)ulValue;
100012e2:	cc3e                	sw	a5,24(sp)
                    for(ulIdx = 1;
100012e4:	4585                	li	a1,1
                        (((ulIdx * ulBase) <= ulValue) &&
100012e6:	02e5b6b3          	mulhu	a3,a1,a4
100012ea:	02e58533          	mul	a0,a1,a4
100012ee:	00d036b3          	snez	a3,a3
100012f2:	00a7e463          	bltu	a5,a0,100012fa <log_printf+0xc4>
100012f6:	10068c63          	beqz	a3,1000140e <log_printf+0x1d8>
                    if(ulNeg)
100012fa:	4681                	li	a3,0
100012fc:	ce01                	beqz	a2,10001314 <log_printf+0xde>
                    if(ulNeg && (cFill == '0'))
100012fe:	03000513          	li	a0,48
                        ulCount--;
10001302:	147d                	addi	s0,s0,-1
                    if(ulNeg && (cFill == '0'))
10001304:	00a39863          	bne	t2,a0,10001314 <log_printf+0xde>
                        pcBuf[ulPos++] = '-';
10001308:	02d00693          	li	a3,45
1000130c:	00d10e23          	sb	a3,28(sp)
10001310:	86b2                	mv	a3,a2
                        ulNeg = 0;
10001312:	4601                	li	a2,0
                    if((ulCount > 1) && (ulCount < 16))
10001314:	ffe40513          	addi	a0,s0,-2
10001318:	42b5                	li	t0,13
1000131a:	01c10313          	addi	t1,sp,28
1000131e:	00a2ee63          	bltu	t0,a0,1000133a <log_printf+0x104>
                        for(ulCount--; ulCount; ulCount--)
10001322:	fff40513          	addi	a0,s0,-1
10001326:	00d302b3          	add	t0,t1,a3
                            pcBuf[ulPos++] = cFill;
1000132a:	00728023          	sb	t2,0(t0)
                        for(ulCount--; ulCount; ulCount--)
1000132e:	157d                	addi	a0,a0,-1
10001330:	0285                	addi	t0,t0,1
10001332:	fd65                	bnez	a0,1000132a <log_printf+0xf4>
10001334:	9436                	add	s0,s0,a3
10001336:	fff40693          	addi	a3,s0,-1
                    if(ulNeg)
1000133a:	ca11                	beqz	a2,1000134e <log_printf+0x118>
                        pcBuf[ulPos++] = '-';
1000133c:	0e468613          	addi	a2,a3,228
10001340:	0808                	addi	a0,sp,16
10001342:	962a                	add	a2,a2,a0
10001344:	02d00513          	li	a0,45
10001348:	f2a60423          	sb	a0,-216(a2)
1000134c:	0685                	addi	a3,a3,1
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
1000134e:	10004637          	lui	a2,0x10004
10001352:	4a860393          	addi	t2,a2,1192 # 100044a8 <gpadc_voltoffset+0x208>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
10001356:	10004637          	lui	a2,0x10004
1000135a:	07800413          	li	s0,120
1000135e:	49460613          	addi	a2,a2,1172 # 10004494 <gpadc_voltoffset+0x1f4>
                    for(; ulIdx; ulIdx /= ulBase)
10001362:	e9cd                	bnez	a1,10001414 <log_printf+0x1de>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcBuf, ulPos);
10001364:	861a                	mv	a2,t1
10001366:	a035                	j	10001392 <log_printf+0x15c>
                    if((format[-1] == '0') && (ulCount == 0))
10001368:	03000613          	li	a2,48
1000136c:	00c71463          	bne	a4,a2,10001374 <log_printf+0x13e>
10001370:	e011                	bnez	s0,10001374 <log_printf+0x13e>
                        cFill = '0';
10001372:	83ba                	mv	t2,a4
                    ulCount *= 10;
10001374:	4629                	li	a2,10
10001376:	02c40633          	mul	a2,s0,a2
1000137a:	fd060613          	addi	a2,a2,-48
                    ulCount += format[-1] - '0';
1000137e:	00c70433          	add	s0,a4,a2
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
10001382:	4602                	lw	a2,0(sp)
10001384:	a0cd                	j	10001466 <log_printf+0x230>
                    ulValue = va_arg(vaArgP, unsigned long);
10001386:	00478493          	addi	s1,a5,4
1000138a:	439c                	lw	a5,0(a5)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)&ulValue, 1);
1000138c:	4685                	li	a3,1
1000138e:	0830                	addi	a2,sp,24
                    ulValue = va_arg(vaArgP, unsigned long);
10001390:	cc3e                	sw	a5,24(sp)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcBuf, ulPos);
10001392:	01310593          	addi	a1,sp,19
10001396:	1068                	addi	a0,sp,44
10001398:	9daff0ef          	jal	10000572 <print_string_to_buf>
                    break;
1000139c:	a891                	j	100013f0 <log_printf+0x1ba>
                    ulValue = va_arg(vaArgP, unsigned long);
1000139e:	00478493          	addi	s1,a5,4
100013a2:	439c                	lw	a5,0(a5)
                    if((long)ulValue < 0)
100013a4:	0407dd63          	bgez	a5,100013fe <log_printf+0x1c8>
                        ulValue = -(long)ulValue;
100013a8:	40f007b3          	neg	a5,a5
                        ulNeg = 1;
100013ac:	4605                	li	a2,1
                    ulBase = 10;
100013ae:	4729                	li	a4,10
100013b0:	bf0d                	j	100012e2 <log_printf+0xac>
                    pcStr = va_arg(vaArgP, char *);
100013b2:	4390                	lw	a2,0(a5)
100013b4:	00478493          	addi	s1,a5,4
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
100013b8:	4681                	li	a3,0
100013ba:	00d607b3          	add	a5,a2,a3
100013be:	0007c783          	lbu	a5,0(a5)
100013c2:	eb8d                	bnez	a5,100013f4 <log_printf+0x1be>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcStr, ulIdx);
100013c4:	01310593          	addi	a1,sp,19
100013c8:	1068                	addi	a0,sp,44
100013ca:	c436                	sw	a3,8(sp)
100013cc:	9a6ff0ef          	jal	10000572 <print_string_to_buf>
                    if(ulCount > ulIdx)
100013d0:	46a2                	lw	a3,8(sp)
100013d2:	0086ff63          	bgeu	a3,s0,100013f0 <log_printf+0x1ba>
                        ulCount -= ulIdx;
100013d6:	8c15                	sub	s0,s0,a3
                            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)" ", 1);
100013d8:	10004637          	lui	a2,0x10004
100013dc:	4685                	li	a3,1
100013de:	49060613          	addi	a2,a2,1168 # 10004490 <gpadc_voltoffset+0x1f0>
100013e2:	01310593          	addi	a1,sp,19
100013e6:	1068                	addi	a0,sp,44
100013e8:	147d                	addi	s0,s0,-1
100013ea:	988ff0ef          	jal	10000572 <print_string_to_buf>
                        while(ulCount--)
100013ee:	f46d                	bnez	s0,100013d8 <log_printf+0x1a2>
                        pcBuf[ulPos++] = '-';
100013f0:	87a6                	mv	a5,s1
100013f2:	b59d                	j	10001258 <log_printf+0x22>
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
100013f4:	0685                	addi	a3,a3,1
100013f6:	b7d1                	j	100013ba <log_printf+0x184>
                    ulValue = va_arg(vaArgP, unsigned long);
100013f8:	00478493          	addi	s1,a5,4
100013fc:	439c                	lw	a5,0(a5)
                        ulNeg = 0;
100013fe:	4601                	li	a2,0
10001400:	b77d                	j	100013ae <log_printf+0x178>
                    ulValue = va_arg(vaArgP, unsigned long);
10001402:	00478493          	addi	s1,a5,4
                     HexFormat='x';
10001406:	07800713          	li	a4,120
                    ulValue = va_arg(vaArgP, unsigned long);
1000140a:	439c                	lw	a5,0(a5)
                     HexFormat='x';
1000140c:	bdc1                	j	100012dc <log_printf+0xa6>
                        ulIdx *= ulBase, ulCount--)
1000140e:	147d                	addi	s0,s0,-1
10001410:	85aa                	mv	a1,a0
10001412:	bdd1                	j	100012e6 <log_printf+0xb0>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
10001414:	02b7d533          	divu	a0,a5,a1
10001418:	4292                	lw	t0,4(sp)
1000141a:	02e57533          	remu	a0,a0,a4
1000141e:	00829d63          	bne	t0,s0,10001438 <log_printf+0x202>
10001422:	9532                	add	a0,a0,a2
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
10001424:	00054503          	lbu	a0,0(a0)
10001428:	00d302b3          	add	t0,t1,a3
1000142c:	0685                	addi	a3,a3,1
1000142e:	00a28023          	sb	a0,0(t0)
                    for(; ulIdx; ulIdx /= ulBase)
10001432:	02e5d5b3          	divu	a1,a1,a4
10001436:	b735                	j	10001362 <log_printf+0x12c>
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
10001438:	951e                	add	a0,a0,t2
1000143a:	b7ed                	j	10001424 <log_printf+0x1ee>
1000143c:	c43e                	sw	a5,8(sp)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format - 1, 1);
1000143e:	4685                	li	a3,1
10001440:	01310593          	addi	a1,sp,19
10001444:	1068                	addi	a0,sp,44
10001446:	92cff0ef          	jal	10000572 <print_string_to_buf>
1000144a:	47a2                	lw	a5,8(sp)
                        pcBuf[ulPos++] = '-';
1000144c:	84be                	mv	s1,a5
1000144e:	b74d                	j	100013f0 <log_printf+0x1ba>
        if(ulIdx>0)
10001450:	e2069ce3          	bnez	a3,10001288 <log_printf+0x52>
            format++;
10001454:	00140613          	addi	a2,s0,1
            cFill = ' ';
10001458:	02000393          	li	t2,32
            ulCount = 0;
1000145c:	4401                	li	s0,0
           switch(*format++)
1000145e:	07a00693          	li	a3,122
10001462:	06200593          	li	a1,98
10001466:	00160713          	addi	a4,a2,1
1000146a:	c03a                	sw	a4,0(sp)
1000146c:	00064703          	lbu	a4,0(a2)
10001470:	02e6e063          	bltu	a3,a4,10001490 <log_printf+0x25a>
10001474:	e2e5eee3          	bltu	a1,a4,100012b0 <log_printf+0x7a>
10001478:	03900513          	li	a0,57
1000147c:	e4e569e3          	bltu	a0,a4,100012ce <log_printf+0x98>
10001480:	02f00513          	li	a0,47
10001484:	eee562e3          	bltu	a0,a4,10001368 <log_printf+0x132>
10001488:	02500693          	li	a3,37
1000148c:	fad708e3          	beq	a4,a3,1000143c <log_printf+0x206>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)"ERROR", 5);
10001490:	10004637          	lui	a2,0x10004
10001494:	c43e                	sw	a5,8(sp)
10001496:	4695                	li	a3,5
10001498:	4bc60613          	addi	a2,a2,1212 # 100044bc <gpadc_voltoffset+0x21c>
1000149c:	b755                	j	10001440 <log_printf+0x20a>

1000149e <dev_sim_i2c_write_reg.isra.0>:

    return byte;
}

/* 写寄存器 */
bool dev_sim_i2c_write_reg(uint8_t reg_addr, uint8_t data)
1000149e:	1151                	addi	sp,sp,-12
100014a0:	c222                	sw	s0,4(sp)
100014a2:	c026                	sw	s1,0(sp)
100014a4:	c406                	sw	ra,8(sp)
100014a6:	84aa                	mv	s1,a0
100014a8:	842e                	mv	s0,a1
{
    uint8_t addr_w = (IIC_DEVICE_ADDR << 1) | 0x00;  // 写方向

    sim_i2c_start();
100014aa:	f8eff0ef          	jal	10000c38 <sim_i2c_start>
    if (!sim_i2c_write_byte(addr_w)) {
100014ae:	05000513          	li	a0,80
100014b2:	feaff0ef          	jal	10000c9c <sim_i2c_write_byte>
100014b6:	ed01                	bnez	a0,100014ce <dev_sim_i2c_write_reg.isra.0+0x30>
        sim_i2c_stop();
100014b8:	fb8ff0ef          	jal	10000c70 <sim_i2c_stop>
		log_printf("write_addr_w_fail\n");
100014bc:	10004537          	lui	a0,0x10004
100014c0:	4c450513          	addi	a0,a0,1220 # 100044c4 <gpadc_voltoffset+0x224>
		log_printf("write_data_fail\n");
		return false;
	}
    sim_i2c_stop();
    return true;
}
100014c4:	4412                	lw	s0,4(sp)
100014c6:	40a2                	lw	ra,8(sp)
100014c8:	4482                	lw	s1,0(sp)
100014ca:	0131                	addi	sp,sp,12
		log_printf("write_reg_addr_fail\n");
100014cc:	b3ad                	j	10001236 <log_printf>
    if (!sim_i2c_write_byte(reg_addr)) {
100014ce:	8526                	mv	a0,s1
100014d0:	fccff0ef          	jal	10000c9c <sim_i2c_write_byte>
100014d4:	e901                	bnez	a0,100014e4 <dev_sim_i2c_write_reg.isra.0+0x46>
        sim_i2c_stop();
100014d6:	f9aff0ef          	jal	10000c70 <sim_i2c_stop>
		log_printf("write_reg_addr_fail\n");
100014da:	10004537          	lui	a0,0x10004
100014de:	4d850513          	addi	a0,a0,1240 # 100044d8 <gpadc_voltoffset+0x238>
100014e2:	b7cd                	j	100014c4 <dev_sim_i2c_write_reg.isra.0+0x26>
	if (!sim_i2c_write_byte(data)) {
100014e4:	8522                	mv	a0,s0
100014e6:	fb6ff0ef          	jal	10000c9c <sim_i2c_write_byte>
100014ea:	e901                	bnez	a0,100014fa <dev_sim_i2c_write_reg.isra.0+0x5c>
		sim_i2c_stop();
100014ec:	f84ff0ef          	jal	10000c70 <sim_i2c_stop>
		log_printf("write_data_fail\n");
100014f0:	10004537          	lui	a0,0x10004
100014f4:	4f050513          	addi	a0,a0,1264 # 100044f0 <gpadc_voltoffset+0x250>
100014f8:	b7f1                	j	100014c4 <dev_sim_i2c_write_reg.isra.0+0x26>
}
100014fa:	4412                	lw	s0,4(sp)
100014fc:	40a2                	lw	ra,8(sp)
100014fe:	4482                	lw	s1,0(sp)
10001500:	0131                	addi	sp,sp,12
    sim_i2c_stop();
10001502:	f6eff06f          	j	10000c70 <sim_i2c_stop>

10001506 <UART1_Handler>:
}

ATTRIBUTE_ISR void UART1_Handler(void)
{

}
10001506:	30200073          	mret

1000150a <WDT_Handler>:
ATTRIBUTE_ISR void GPADC_Handler(void)
{

}

ATTRIBUTE_ISR void WDT_Handler(void)
1000150a:	30200073          	mret

1000150e <TIMER0_Handler>:
		ir_Intr_Handler();
	}
}

ATTRIBUTE_ISR void TIMER0_Handler(void)
{
1000150e:	1171                	addi	sp,sp,-4
10001510:	c03e                	sw	a5,0(sp)
	*(volatile uint8_t*)(TIMER_BASE + 0x0C + (TIMERx * 0x14));
10001512:	410087b7          	lui	a5,0x41008
10001516:	00c7c783          	lbu	a5,12(a5) # 4100800c <__StackTop+0x2100400c>
//	log_printf("timer 0 int \n");
	timerx_int_clear(TIMER0);
}
1000151a:	4782                	lw	a5,0(sp)
1000151c:	0111                	addi	sp,sp,4
1000151e:	30200073          	mret

10001522 <TIMER1_Handler>:

extern void calc_hp_offset_at_curr_temp(void);
uint8_t ls_adc_flag = 0;
ATTRIBUTE_ISR void TIMER1_Handler(void)
{
10001522:	fcc10113          	addi	sp,sp,-52
10001526:	d022                	sw	s0,32(sp)
10001528:	d806                	sw	ra,48(sp)
1000152a:	d616                	sw	t0,44(sp)
1000152c:	d41a                	sw	t1,40(sp)
1000152e:	d21e                	sw	t2,36(sp)
10001530:	ce26                	sw	s1,28(sp)
10001532:	cc2a                	sw	a0,24(sp)
10001534:	ca2e                	sw	a1,20(sp)
10001536:	c832                	sw	a2,16(sp)
10001538:	c636                	sw	a3,12(sp)
1000153a:	c43a                	sw	a4,8(sp)
1000153c:	c23e                	sw	a5,4(sp)
1000153e:	20002437          	lui	s0,0x20002
		uint8_t gpadc_busy_flag = is_gpadc_ilde();
10001542:	303020ef          	jal	10004044 <is_gpadc_ilde>
		if (gpadc_busy_flag)
10001546:	8b440413          	addi	s0,s0,-1868 # 200018b4 <id_map>
1000154a:	c521                	beqz	a0,10001592 <TIMER1_Handler+0x70>
			adc_t = gpadc_get_sample(RADAR_CHANNAL);
1000154c:	4505                	li	a0,1
1000154e:	ad6ff0ef          	jal	10000824 <gpadc_get_sample>
10001552:	84aa                	mv	s1,a0
			set_gpadc_idle();
10001554:	301020ef          	jal	10004054 <set_gpadc_idle>
	while (!((adc_t > 0) && (adc_t <= 1300)))
10001558:	fff48793          	addi	a5,s1,-1 # 3fffffff <__StackTop+0x1fffbfff>
1000155c:	07c2                	slli	a5,a5,0x10
1000155e:	83c1                	srli	a5,a5,0x10
10001560:	51300713          	li	a4,1299
10001564:	02f76763          	bltu	a4,a5,10001592 <TIMER1_Handler+0x70>
	adc_count++;
10001568:	59045783          	lhu	a5,1424(s0)
    return ((radar_fifo_wr_idx + 1) % RADAR_ADC_LIST_LEN_MAX) == radar_fifo_rd_idx;
1000156c:	47b44683          	lbu	a3,1147(s0)
	adc_count++;
10001570:	0785                	addi	a5,a5,1
10001572:	58f41823          	sh	a5,1424(s0)
    return ((radar_fifo_wr_idx + 1) % RADAR_ADC_LIST_LEN_MAX) == radar_fifo_rd_idx;
10001576:	47a44783          	lbu	a5,1146(s0)
1000157a:	00178713          	addi	a4,a5,1
1000157e:	8b3d                	andi	a4,a4,15
    if(radar_adc_fifo_is_full())
10001580:	00d70963          	beq	a4,a3,10001592 <TIMER1_Handler+0x70>
    radar_adc_list[radar_fifo_wr_idx] = adc_val;
10001584:	078a                	slli	a5,a5,0x2
10001586:	97a2                	add	a5,a5,s0
	radar_adc_fifo_enqueue(adc_t << 3);
10001588:	048e                	slli	s1,s1,0x3
    radar_adc_list[radar_fifo_wr_idx] = adc_val;
1000158a:	4697ae23          	sw	s1,1148(a5)
    radar_fifo_wr_idx = (radar_fifo_wr_idx + 1) % RADAR_ADC_LIST_LEN_MAX;
1000158e:	46e40d23          	sb	a4,1146(s0)
//	hal_clock_time_run();  
//	uint32_t t_tick_time1 = hal_clock_get_system_tick();

	set_radar_flag_true();
	if (ls_adc_flag++ >= 125)
10001592:	59244783          	lbu	a5,1426(s0)
10001596:	00178713          	addi	a4,a5,1
1000159a:	58e40923          	sb	a4,1426(s0)
1000159e:	07c00713          	li	a4,124
100015a2:	04f77c63          	bgeu	a4,a5,100015fa <TIMER1_Handler+0xd8>
	{
		calc_hp_offset_at_curr_temp();  //定时温度补偿，必须
100015a6:	10000097          	auipc	ra,0x10000
100015aa:	e82080e7          	jalr	-382(ra) # 20001428 <calc_hp_offset_at_curr_temp>

uint8_t is_gpadc_ilde(void);
void set_gpadc_idle(void);
uint32_t light_sample_filter(void)
{
	uint8_t gpadc_busy_flag = is_gpadc_ilde();
100015ae:	297020ef          	jal	10004044 <is_gpadc_ilde>
	
	if (gpadc_busy_flag)
100015b2:	c95d                	beqz	a0,10001668 <TIMER1_Handler+0x146>
	{
		uint32_t curr_raw = gpadc_get_sample(LS_CHANNEL);
100015b4:	4511                	li	a0,4
100015b6:	a6eff0ef          	jal	10000824 <gpadc_get_sample>
100015ba:	84aa                	mv	s1,a0
100015bc:	c02a                	sw	a0,0(sp)
		set_gpadc_idle();
100015be:	297020ef          	jal	10004054 <set_gpadc_idle>
		
		uint32_t last = light_last_valid;
100015c2:	59442503          	lw	a0,1428(s0)
		uint32_t curr;

		if(last == 0)
100015c6:	4682                	lw	a3,0(sp)
100015c8:	ed29                	bnez	a0,10001622 <TIMER1_Handler+0x100>
		{
			light_last_valid = curr_raw;
			light_err_cnt = 0;
			// 写入均值窗口
			light_avg_filter(curr_raw);
100015ca:	8526                	mv	a0,s1
			light_last_valid = curr_raw;
100015cc:	58942a23          	sw	s1,1428(s0)
			light_err_cnt = 0;
100015d0:	58040c23          	sb	zero,1432(s0)
			light_avg_filter(curr_raw);
100015d4:	c59fe0ef          	jal	1000022c <light_avg_filter>
		if (ls_val >= param_get_light_threshold())
100015d8:	39045583          	lhu	a1,912(s0)
100015dc:	04c2                	slli	s1,s1,0x10
		if (new_status != current_status)
100015de:	39c42783          	lw	a5,924(s0)
		if (ls_val >= param_get_light_threshold())
100015e2:	80c1                	srli	s1,s1,0x10
100015e4:	00b4b5b3          	sltu	a1,s1,a1
		if (new_status != current_status)
100015e8:	00b78763          	beq	a5,a1,100015f6 <TIMER1_Handler+0xd4>
			event_send(EVENT_LIGHT_SENSOR, current_status);
100015ec:	4511                	li	a0,4
			current_status = new_status;
100015ee:	38b42e23          	sw	a1,924(s0)
			event_send(EVENT_LIGHT_SENSOR, current_status);
100015f2:	bcdfe0ef          	jal	100001be <event_send>
		dev_ls_detect();
		ls_adc_flag = 0;
100015f6:	58040923          	sb	zero,1426(s0)
//	uint32_t t_tick_time2 = hal_clock_get_system_tick();
//	
//	log_printf("t_tick_time2 - t_tick_time1:%d\n", t_tick_time2 - t_tick_time1);
	//log_printf("timer1\n");
	timerx_int_clear(TIMER1);
}
100015fa:	5402                	lw	s0,32(sp)
100015fc:	410087b7          	lui	a5,0x41008
10001600:	0207c783          	lbu	a5,32(a5) # 41008020 <__StackTop+0x21004020>
10001604:	50c2                	lw	ra,48(sp)
10001606:	52b2                	lw	t0,44(sp)
10001608:	5322                	lw	t1,40(sp)
1000160a:	5392                	lw	t2,36(sp)
1000160c:	44f2                	lw	s1,28(sp)
1000160e:	4562                	lw	a0,24(sp)
10001610:	45d2                	lw	a1,20(sp)
10001612:	4642                	lw	a2,16(sp)
10001614:	46b2                	lw	a3,12(sp)
10001616:	4722                	lw	a4,8(sp)
10001618:	4792                	lw	a5,4(sp)
1000161a:	03410113          	addi	sp,sp,52
1000161e:	30200073          	mret
			return curr_raw;
		}

		uint32_t dynamic_thr = (last * LIGHT_JUMP_PERCENT) / 100;
10001622:	4779                	li	a4,30
10001624:	02e50733          	mul	a4,a0,a4
10001628:	06400793          	li	a5,100
1000162c:	02f75733          	divu	a4,a4,a5
		int32_t diff = (int32_t)curr_raw - (int32_t)last;
10001630:	40a687b3          	sub	a5,a3,a0
		if(diff < 0) diff = -diff;
10001634:	41f7d613          	srai	a2,a5,0x1f
10001638:	8fb1                	xor	a5,a5,a2
1000163a:	8f91                	sub	a5,a5,a2

		if((uint32_t)diff > dynamic_thr)
1000163c:	02f77263          	bgeu	a4,a5,10001660 <TIMER1_Handler+0x13e>
		{
			light_err_cnt++;
10001640:	59844783          	lbu	a5,1432(s0)
			if(light_err_cnt >= LIGHT_ERR_MAX_CNT)
10001644:	470d                	li	a4,3
			light_err_cnt++;
10001646:	0785                	addi	a5,a5,1
10001648:	0ff7f793          	zext.b	a5,a5
			if(light_err_cnt >= LIGHT_ERR_MAX_CNT)
1000164c:	00f76a63          	bltu	a4,a5,10001660 <TIMER1_Handler+0x13e>
			light_err_cnt++;
10001650:	58f40c23          	sb	a5,1432(s0)
		{
			light_err_cnt = 0;
			curr = curr_raw;
		}
		// 过滤后的有效值再做4点平滑
		uint32_t out = light_avg_filter(curr);
10001654:	bd9fe0ef          	jal	1000022c <light_avg_filter>
10001658:	84aa                	mv	s1,a0
		light_last_valid = out;
1000165a:	58a42a23          	sw	a0,1428(s0)
		return out;
1000165e:	bfad                	j	100015d8 <TIMER1_Handler+0xb6>
			light_err_cnt = 0;
10001660:	58040c23          	sb	zero,1432(s0)
			curr = curr_raw;
10001664:	8536                	mv	a0,a3
10001666:	b7fd                	j	10001654 <TIMER1_Handler+0x132>
	}
	return light_last_valid;
10001668:	59442483          	lw	s1,1428(s0)
1000166c:	b7b5                	j	100015d8 <TIMER1_Handler+0xb6>

1000166e <TIMER2_Handler>:

ATTRIBUTE_ISR void TIMER2_Handler(void)
{
1000166e:	fd810113          	addi	sp,sp,-40
10001672:	ca2a                	sw	a0,20(sp)
	
	timer_disable(TIMER2);
10001674:	4509                	li	a0,2
{
10001676:	c03e                	sw	a5,0(sp)
10001678:	d206                	sw	ra,36(sp)
1000167a:	d016                	sw	t0,32(sp)
1000167c:	ce1a                	sw	t1,28(sp)
1000167e:	cc1e                	sw	t2,24(sp)
10001680:	c82e                	sw	a1,16(sp)
10001682:	c632                	sw	a2,12(sp)
10001684:	c436                	sw	a3,8(sp)
10001686:	c23a                	sw	a4,4(sp)
	timer_disable(TIMER2);
10001688:	c75fe0ef          	jal	100002fc <timer_disable>
1000168c:	410087b7          	lui	a5,0x41008
10001690:	0347c783          	lbu	a5,52(a5) # 41008034 <__StackTop+0x21004034>
	timerx_int_clear(TIMER2);
}
10001694:	5092                	lw	ra,36(sp)
10001696:	5282                	lw	t0,32(sp)
10001698:	4372                	lw	t1,28(sp)
1000169a:	43e2                	lw	t2,24(sp)
1000169c:	4552                	lw	a0,20(sp)
1000169e:	45c2                	lw	a1,16(sp)
100016a0:	4632                	lw	a2,12(sp)
100016a2:	46a2                	lw	a3,8(sp)
100016a4:	4712                	lw	a4,4(sp)
100016a6:	4782                	lw	a5,0(sp)
100016a8:	02810113          	addi	sp,sp,40
100016ac:	30200073          	mret

100016b0 <TIMER3_Handler>:

ATTRIBUTE_ISR void TIMER3_Handler(void)
100016b0:	30200073          	mret

100016b4 <TIMER4_Handler>:
{

}

ATTRIBUTE_ISR void TIMER4_Handler(void)
100016b4:	30200073          	mret

100016b8 <TIMER5_Handler>:
{

}

ATTRIBUTE_ISR void TIMER5_Handler(void)
100016b8:	30200073          	mret

100016bc <TIMER6_Handler>:
{

}

ATTRIBUTE_ISR void TIMER6_Handler(void)
100016bc:	30200073          	mret

100016c0 <TIMER7_Handler>:
{

}

ATTRIBUTE_ISR void TIMER7_Handler(void)
100016c0:	30200073          	mret

100016c4 <strlen>:
{
100016c4:	872a                	mv	a4,a0
    while(str[c++] != '\0');
100016c6:	4781                	li	a5,0
100016c8:	853e                	mv	a0,a5
100016ca:	0785                	addi	a5,a5,1
100016cc:	00f706b3          	add	a3,a4,a5
100016d0:	fff6c683          	lbu	a3,-1(a3)
100016d4:	faf5                	bnez	a3,100016c8 <strlen+0x4>
}
100016d6:	8082                	ret

100016d8 <puts>:
{
100016d8:	1161                	addi	sp,sp,-8
100016da:	c206                	sw	ra,4(sp)
100016dc:	c022                	sw	s0,0(sp)
100016de:	842a                	mv	s0,a0
    uart_send(LOG_UART, (void *)str, strlen(str));
100016e0:	37d5                	jal	100016c4 <strlen>
100016e2:	85aa                	mv	a1,a0
100016e4:	8522                	mv	a0,s0
100016e6:	cecff0ef          	jal	10000bd2 <uart_send.constprop.0>
    uart_send(LOG_UART, "\n", 1);
100016ea:	10004537          	lui	a0,0x10004
100016ee:	52450513          	addi	a0,a0,1316 # 10004524 <gpadc_voltoffset+0x284>
100016f2:	4585                	li	a1,1
100016f4:	cdeff0ef          	jal	10000bd2 <uart_send.constprop.0>
}
100016f8:	4092                	lw	ra,4(sp)
100016fa:	4402                	lw	s0,0(sp)
100016fc:	4501                	li	a0,0
100016fe:	0121                	addi	sp,sp,8
10001700:	8082                	ret

10001702 <main>:
 * @param 无
 * @return 程序执行状态，0表示正常
 * @note 程序入口点，初始化日志并调用RF测试函数
 */
int main(void)
{
10001702:	fbc10113          	addi	sp,sp,-68
10001706:	c086                	sw	ra,64(sp)
10001708:	de22                	sw	s0,60(sp)
1000170a:	dc26                	sw	s1,56(sp)
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
1000170c:	400107b7          	lui	a5,0x40010
10001710:	02800713          	li	a4,40
10001714:	20e78423          	sb	a4,520(a5) # 40010208 <__StackTop+0x2000c208>
10001718:	4725                	li	a4,9
1000171a:	20e784a3          	sb	a4,521(a5)
    SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = 1;
1000171e:	400006b7          	lui	a3,0x40000
10001722:	52dc                	lw	a5,36(a3)
10001724:	767d                	lui	a2,0xfffff
10001726:	3ff60613          	addi	a2,a2,1023 # fffff3ff <__StackTop+0xdfffb3ff>
1000172a:	8ff1                	and	a5,a5,a2
1000172c:	4007e793          	ori	a5,a5,1024
10001730:	d2dc                	sw	a5,36(a3)
	RESET_UART(uart_id);
10001732:	40000793          	li	a5,1024
10001736:	c69c                	sw	a5,8(a3)
10001738:	d202                	sw	zero,36(sp)
1000173a:	5792                	lw	a5,36(sp)
1000173c:	7ef75563          	bge	a4,a5,10001f26 <main+0x824>
10001740:	400006b7          	lui	a3,0x40000
10001744:	0006a423          	sw	zero,8(a3) # 40000008 <__StackTop+0x1fffc008>
    if( SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL == 2)
10001748:	52dc                	lw	a5,36(a3)
1000174a:	4709                	li	a4,2
1000174c:	83a9                	srli	a5,a5,0xa
1000174e:	8b8d                	andi	a5,a5,3
10001750:	7ee79063          	bne	a5,a4,10001f30 <main+0x82e>
        return 48000000;
10001754:	02dc7737          	lui	a4,0x2dc7
10001758:	c0070713          	addi	a4,a4,-1024 # 2dc6c00 <__ROM_SIZE+0x2d86c00>
    if( SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL == 2)
1000175c:	52dc                	lw	a5,36(a3)
    NVIC_SetPriority(irq_n, IRQ_HIGH_PRIORITY);
1000175e:	4561                	li	a0,24
    UARTx->LCR_b.DLAB = 1;
10001760:	410017b7          	lui	a5,0x41001
10001764:	00c7c683          	lbu	a3,12(a5) # 4100100c <__StackTop+0x20ffd00c>
10001768:	f806e693          	ori	a3,a3,-128
1000176c:	00d78623          	sb	a3,12(a5)
    int divisor = ((get_uart_clk() / baudrate) >> 4);
10001770:	66f1                	lui	a3,0x1c
10001772:	20068693          	addi	a3,a3,512 # 1c200 <hal_clock.c.088e3e55+0x6c7d>
10001776:	02d75733          	divu	a4,a4,a3
1000177a:	8311                	srli	a4,a4,0x4
    UARTx->DLL = divisor & 0xff;
1000177c:	0ff77713          	zext.b	a4,a4
10001780:	00e78023          	sb	a4,0(a5)
    UARTx->DLH = (divisor >> 8) & 0xff;
10001784:	00078223          	sb	zero,4(a5)
    UARTx->DLF = fract;
10001788:	0c078023          	sb	zero,192(a5)
    UARTx->LCR_b.DLAB = 0;
1000178c:	00c7c703          	lbu	a4,12(a5)
10001790:	07f77713          	andi	a4,a4,127
10001794:	00e78623          	sb	a4,12(a5)
    UARTx->LCR &= (~LCR_PARITY_ENABLE);
10001798:	00c7c703          	lbu	a4,12(a5)
1000179c:	0f777713          	andi	a4,a4,247
100017a0:	00e78623          	sb	a4,12(a5)
    UARTx->LCR |= LCR_WORD_SIZE_8;
100017a4:	00c7c703          	lbu	a4,12(a5)
100017a8:	00376713          	ori	a4,a4,3
100017ac:	00e78623          	sb	a4,12(a5)
    UARTx->LCR &= LCR_STOP_BIT1;
100017b0:	00c7c703          	lbu	a4,12(a5)
100017b4:	0fb77713          	andi	a4,a4,251
100017b8:	00e78623          	sb	a4,12(a5)
    UARTx->IER_b.ERBFI = 0;
100017bc:	0047c703          	lbu	a4,4(a5)
100017c0:	9b79                	andi	a4,a4,-2
100017c2:	00e78223          	sb	a4,4(a5)
    UARTx->IER_b.ETBEI = 0;
100017c6:	0047c703          	lbu	a4,4(a5)
100017ca:	9b75                	andi	a4,a4,-3
100017cc:	00e78223          	sb	a4,4(a5)
    UARTx->FCR_b.FIFOE = 0x1;
100017d0:	0087c703          	lbu	a4,8(a5)
100017d4:	00176713          	ori	a4,a4,1
100017d8:	00e78423          	sb	a4,8(a5)
    UARTx->FCR_b.RT = 1;
100017dc:	0087c703          	lbu	a4,8(a5)
100017e0:	03f77713          	andi	a4,a4,63
100017e4:	04076713          	ori	a4,a4,64
100017e8:	00e78423          	sb	a4,8(a5)
    NVIC_SetPriority(irq_n, IRQ_HIGH_PRIORITY);
100017ec:	bacff0ef          	jal	10000b98 <csi_vic_set_prio.constprop.0>
    CLIC->CLICINT[IRQn].IE |= CLIC_INTIE_IE_Msk;
100017f0:	e0801337          	lui	t1,0xe0801
100017f4:	06134783          	lbu	a5,97(t1) # e0801061 <__StackTop+0xc07fd061>
	//set_sys_clk(SYS_CLK_PLL48M);
	
#if(LOG_ENABLE)
	log_dbg_init();                           		// 初始化日志调试功能
	
	log_printf("SDK_VERSION:%x \n",SDK_VERSION);  	// 打印SDK版本
100017f8:	65c1                	lui	a1,0x10
100017fa:	10004537          	lui	a0,0x10004
100017fe:	0017e793          	ori	a5,a5,1
10001802:	06f300a3          	sb	a5,97(t1)
10001806:	10158593          	addi	a1,a1,257 # 10101 <driver_timer.c.91026fd2+0x1763>
1000180a:	50450513          	addi	a0,a0,1284 # 10004504 <gpadc_voltoffset+0x264>
1000180e:	3425                	jal	10001236 <log_printf>
	log_printf("SDK_DATE:%x \n",SDK_DATE);    	 	// 打印SDK日期
10001810:	202605b7          	lui	a1,0x20260
10001814:	10004537          	lui	a0,0x10004
10001818:	61758593          	addi	a1,a1,1559 # 20260617 <__StackTop+0x25c617>
1000181c:	51850513          	addi	a0,a0,1304 # 10004518 <gpadc_voltoffset+0x278>
10001820:	3c19                	jal	10001236 <log_printf>
#endif

	flash_unlock(); 
10001822:	0ffff097          	auipc	ra,0xffff
10001826:	e32080e7          	jalr	-462(ra) # 20000654 <flash_unlock>
        memcpy(&adv_tx_data_buf[4], MAC_ADDR, 6);
1000182a:	200007b7          	lui	a5,0x20000
1000182e:	0c078793          	addi	a5,a5,192 # 200000c0 <adv_tx_buf_ir>
10001832:	c03e                	sw	a5,0(sp)
10001834:	1003f7b7          	lui	a5,0x1003f
10001838:	4682                	lw	a3,0(sp)
1000183a:	4398                	lw	a4,0(a5)
	rf_private_2g4_init(&rf_cfg);          // 初始化私有2.4G协议
1000183c:	02868513          	addi	a0,a3,40
        memcpy(&adv_tx_data_buf[4], MAC_ADDR, 6);
10001840:	deb8                	sw	a4,120(a3)
10001842:	0047d783          	lhu	a5,4(a5) # 1003f004 <__etext+0x3aa00>
		memcpy(&adv_tx_bugger_buf[4], MAC_ADDR, 6);
10001846:	0ae6a023          	sw	a4,160(a3)
		memcpy(&adv_tx_buf_ir[4], MAC_ADDR, 6);
1000184a:	c2d8                	sw	a4,4(a3)
        memcpy(&adv_tx_data_buf[4], MAC_ADDR, 6);
1000184c:	06f69e23          	sh	a5,124(a3)
		memcpy(&adv_tx_bugger_buf[4], MAC_ADDR, 6);
10001850:	0af69223          	sh	a5,164(a3)
		memcpy(&adv_tx_buf_ir[4], MAC_ADDR, 6);
10001854:	00f69423          	sh	a5,8(a3)
	rf_private_2g4_init(&rf_cfg);          // 初始化私有2.4G协议
10001858:	011020ef          	jal	10004068 <rf_private_2g4_init>
	rf_2g4_set_tx_power(10);                   // 设置发射功率为10db
1000185c:	4529                	li	a0,10
1000185e:	7bc020ef          	jal	1000401a <rf_2g4_set_tx_power>
	rf_private_2g4_rx_data(rf_2g4_rx_data_buf,39,rf_cfg.channel);  // 配置接收数据
10001862:	4782                	lw	a5,0(sp)
10001864:	20002537          	lui	a0,0x20002
10001868:	02700593          	li	a1,39
1000186c:	0287d603          	lhu	a2,40(a5)
10001870:	00c50513          	addi	a0,a0,12 # 2000200c <rf_2g4_rx_data_buf>
10001874:	682020ef          	jal	10003ef6 <rf_private_2g4_rx_data>
    s_scl_mask = (1UL << s_scl_pin);
10001878:	200027b7          	lui	a5,0x20002
1000187c:	8b478493          	addi	s1,a5,-1868 # 200018b4 <id_map>
10001880:	40048413          	addi	s0,s1,1024
10001884:	00100737          	lui	a4,0x100
10001888:	c058                	sw	a4,4(s0)
    s_sda_mask = (1UL << s_sda_pin);
1000188a:	00080737          	lui	a4,0x80
1000188e:	c418                	sw	a4,8(s0)
    scl_release_high();
10001890:	f6dfe0ef          	jal	100007fc <scl_release_high>
    sda_release_high();
10001894:	f73fe0ef          	jal	10000806 <sda_release_high>
    delay_us(5);
10001898:	4515                	li	a0,5
1000189a:	0ffff097          	auipc	ra,0xffff
1000189e:	3d6080e7          	jalr	982(ra) # 20000c70 <delay_us>
	gpadc_channel_Init(LS_CHANNEL);
100018a2:	4511                	li	a0,4
100018a4:	c8aff0ef          	jal	10000d2e <gpadc_channel_Init>
    log_printf("IR Receiver Init\n");
100018a8:	10004537          	lui	a0,0x10004
100018ac:	52850513          	addi	a0,a0,1320 # 10004528 <gpadc_voltoffset+0x288>
100018b0:	3259                	jal	10001236 <log_printf>
    gpio_set_input(IR_RECEIVER_PIN, GPIO_MODE_IN_PULL_UP);
100018b2:	4509                	li	a0,2
100018b4:	f11fe0ef          	jal	100007c4 <gpio_set_input.constprop.0>
}

void gpio_interrupt_config(uint32_t gpio_bits,GPIO_IT_TYPE_E int_type)
{

	GPIO_INTR->GPIO_IE |= gpio_bits;
100018b8:	40010737          	lui	a4,0x40010
100018bc:	14070713          	addi	a4,a4,320 # 40010140 <__StackTop+0x2000c140>
100018c0:	4314                	lw	a3,0(a4)
	
	*(uint32_t*)(GPIO_INTR_BASE + int_type) |= gpio_bits;
	
	NVIC_SetPriority(GPIO_IRQn, IRQ_HIGH_PRIORITY);
100018c2:	02000513          	li	a0,32
	GPIO_INTR->GPIO_IE |= gpio_bits;
100018c6:	0026e693          	ori	a3,a3,2
100018ca:	c314                	sw	a3,0(a4)
	*(uint32_t*)(GPIO_INTR_BASE + int_type) |= gpio_bits;
100018cc:	40010737          	lui	a4,0x40010
100018d0:	1a070713          	addi	a4,a4,416 # 400101a0 <__StackTop+0x2000c1a0>
100018d4:	4314                	lw	a3,0(a4)
100018d6:	0026e693          	ori	a3,a3,2
100018da:	c314                	sw	a3,0(a4)
	NVIC_SetPriority(GPIO_IRQn, IRQ_HIGH_PRIORITY);
100018dc:	abcff0ef          	jal	10000b98 <csi_vic_set_prio.constprop.0>
100018e0:	e0801337          	lui	t1,0xe0801
100018e4:	08134703          	lbu	a4,129(t1) # e0801081 <__StackTop+0xc07fd081>
	timer_disable(pwm_cfg->pwm_CH);
100018e8:	4511                	li	a0,4
100018ea:	00176713          	ori	a4,a4,1
100018ee:	08e300a3          	sb	a4,129(t1)
    ir_data_callback = callback;
100018f2:	10000737          	lui	a4,0x10000
100018f6:	62070713          	addi	a4,a4,1568 # 10000620 <ir_callback>
100018fa:	c838                	sw	a4,80(s0)
    ir_state = 0;
100018fc:	44048c23          	sb	zero,1112(s1)
    ir_bits = 0;
10001900:	44048ca3          	sb	zero,1113(s1)
    ir_data = 0;
10001904:	4404ae23          	sw	zero,1116(s1)
    ir_last_time = 0;
10001908:	4604a023          	sw	zero,1120(s1)
    ir_last_cmd = 0;
1000190c:	46048223          	sb	zero,1124(s1)
    ir_valid_cmd = 0; // 重置有效命令标志
10001910:	460482a3          	sb	zero,1125(s1)
	ir_rx_end_flag = 0;
10001914:	46048323          	sb	zero,1126(s1)
	ir_lead_callback = lead_callback;
10001918:	10000737          	lui	a4,0x10000
	ir_rx_cmd = 0;
1000191c:	460483a3          	sb	zero,1127(s1)
	ir_lead_callback = lead_callback;
10001920:	31270713          	addi	a4,a4,786 # 10000312 <dev_radar_timer_stop>
	ir_repeat_flag = 0;
10001924:	46048423          	sb	zero,1128(s1)
	ir_lead_callback = lead_callback;
10001928:	c878                	sw	a4,84(s0)
	pwm_init_struct.timer_loadcount = pwm_cfg->pwm_Cycle_CNT - pwm_cfg->pwm_Init_Duty_CNT -2;
1000192a:	6705                	lui	a4,0x1
	ir_app_pending_cmd = 0;
1000192c:	460484a3          	sb	zero,1129(s1)
10001930:	bb670713          	addi	a4,a4,-1098 # bb6 <__STACK_SIZE+0x8b6>
	ir_app_pending_repeat_flag = 0;
10001934:	46048523          	sb	zero,1130(s1)
10001938:	d63a                	sw	a4,44(sp)
	pwm_init_struct.timer_pwm_en = TIMER_PWM_ENABLE;
1000193a:	4721                	li	a4,8
	ir_app_event_seq = 0;
1000193c:	4604a623          	sw	zero,1132(s1)
10001940:	02e11423          	sh	a4,40(sp)
	pwm_init_struct.timer_mode = TIMER_MODE_USER_DEFINED;
10001944:	4709                	li	a4,2
10001946:	02e10523          	sb	a4,42(sp)
	ir_app_consumed_seq = 0;
1000194a:	4604a823          	sw	zero,1136(s1)
	pwm_init_struct.timer_clk_divide = TIMER_CLK_DIVIDE_2;
1000194e:	da02                	sw	zero,52(sp)
	pwm_init_struct.timer_clk = TIMER_CLK_SEL_XTAL24M;
10001950:	02011823          	sh	zero,48(sp)
	timer_disable(pwm_cfg->pwm_CH);
10001954:	9a9fe0ef          	jal	100002fc <timer_disable>
	timer_param_init(pwm_cfg->pwm_CH,&pwm_init_struct);
10001958:	102c                	addi	a1,sp,40
1000195a:	4511                	li	a0,4
1000195c:	9cffe0ef          	jal	1000032a <timer_param_init>
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10001960:	40010737          	lui	a4,0x40010
10001964:	02600693          	li	a3,38
10001968:	20d70223          	sb	a3,516(a4) # 40010204 <__StackTop+0x2000c204>
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  |= (TIMER_INTR_DISABLE);
1000196c:	41008737          	lui	a4,0x41008
10001970:	4f34                	lw	a3,88(a4)
10001972:	0046e693          	ori	a3,a3,4
10001976:	cf34                	sw	a3,88(a4)
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  |= ENABLE ;
10001978:	4f34                	lw	a3,88(a4)
1000197a:	0016e693          	ori	a3,a3,1
1000197e:	cf34                	sw	a3,88(a4)
	for(int i=0;i<300;i++)asm("nop");
10001980:	4701                	li	a4,0
10001982:	12c00693          	li	a3,300
10001986:	0001                	nop
10001988:	0705                	addi	a4,a4,1 # 41008001 <__StackTop+0x21004001>
1000198a:	fed71ee3          	bne	a4,a3,10001986 <main+0x284>
	uint32_t tmpreg = *(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_cfg->pwm_CH)* 0x14);
1000198e:	410086b7          	lui	a3,0x41008
10001992:	4eb8                	lw	a4,88(a3)
	log_printf("dev_light_init\n");
10001994:	10004537          	lui	a0,0x10004
10001998:	53c50513          	addi	a0,a0,1340 # 1000453c <gpadc_voltoffset+0x29c>
	tmpreg |= TIMER_PWM0N100_ENABLE;
1000199c:	01076713          	ori	a4,a4,16
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_cfg->pwm_CH)* 0x14) = tmpreg;
100019a0:	ceb8                	sw	a4,88(a3)
100019a2:	3851                	jal	10001236 <log_printf>
	flash_read(FLASH_ADDR_BASE, (uint8_t *)&magic_word, sizeof(magic_word));
100019a4:	4611                	li	a2,4
100019a6:	43c48593          	addi	a1,s1,1084
100019aa:	1003c537          	lui	a0,0x1003c
100019ae:	0ffff097          	auipc	ra,0xffff
100019b2:	024080e7          	jalr	36(ra) # 200009d2 <flash_read>
	if (magic_word != PARAM_MAGIC_WORD)
100019b6:	43c4a683          	lw	a3,1084(s1)
100019ba:	a5a5a737          	lui	a4,0xa5a5a
100019be:	5a570713          	addi	a4,a4,1445 # a5a5a5a5 <__StackTop+0x85a565a5>
100019c2:	56e68d63          	beq	a3,a4,10001f3c <main+0x83a>
	app_param.mode = PARAM_SENSOR_MODE;
100019c6:	1e6406b7          	lui	a3,0x1e640
100019ca:	10168693          	addi	a3,a3,257 # 1e640101 <__etext+0xe63bafd>
		magic_word = PARAM_MAGIC_WORD;
100019ce:	42e4ae23          	sw	a4,1084(s1)
	app_param.mode = PARAM_SENSOR_MODE;
100019d2:	38048713          	addi	a4,s1,896
100019d6:	c314                	sw	a3,0(a4)
	app_param.radar_sensitivity = PARAM_DETECTION_RANGE_SENSOR;
100019d8:	66b5                	lui	a3,0xd
100019da:	6d868693          	addi	a3,a3,1752 # d6d8 <driver_gpio.c.3c9d1777+0xa9b>
100019de:	c354                	sw	a3,4(a4)
	app_param.delay = PARAM_ON_TIMER_15S;
100019e0:	6691                	lui	a3,0x4
100019e2:	a9868693          	addi	a3,a3,-1384 # 3a98 <__STACK_SIZE+0x3798>
100019e6:	c714                	sw	a3,8(a4)
	app_param.dim_delay = 0xFFFFFFFF;
100019e8:	56fd                	li	a3,-1
100019ea:	c754                	sw	a3,12(a4)
	app_param.light_threshold = PARAM_LUX_DAY;
100019ec:	64ff06b7          	lui	a3,0x64ff0
100019f0:	cb14                	sw	a3,16(a4)
	param_save();
100019f2:	d4aff0ef          	jal	10000f3c <param_save>

void record_start_time(void)
{
	dev_set_light_on_full();
100019f6:	a71fe0ef          	jal	10000466 <dev_set_light_on_full>
	hal_clock_time_run();
100019fa:	bf7fe0ef          	jal	100005f0 <hal_clock_time_run>
	start_tick_time = hal_clock_get_system_tick();
100019fe:	2844a703          	lw	a4,644(s1)
	DELAY_MS(1000);
10001a02:	3e800513          	li	a0,1000
10001a06:	46e4aa23          	sw	a4,1140(s1)
10001a0a:	857fe0ef          	jal	10000260 <clkcal_delayms>
	gpadc_channel_Init(RADAR_CHANNAL);
10001a0e:	4505                	li	a0,1
10001a10:	b1eff0ef          	jal	10000d2e <gpadc_channel_Init>
	if_adc12b = gpadc_get_sample(RADAR_CHANNAL);
10001a14:	4505                	li	a0,1
10001a16:	e0ffe0ef          	jal	10000824 <gpadc_get_sample>
10001a1a:	46a49c23          	sh	a0,1144(s1)
	DELAY_MS(10);
10001a1e:	4529                	li	a0,10
10001a20:	841fe0ef          	jal	10000260 <clkcal_delayms>
	  dev_sim_i2c_write_reg(0x00,0x00);   //复位
10001a24:	4581                	li	a1,0
10001a26:	4501                	li	a0,0
10001a28:	3c9d                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
	  dev_sim_i2c_write_reg(0x00,0x01);   //
10001a2a:	4585                	li	a1,1
10001a2c:	4501                	li	a0,0
10001a2e:	3c85                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
	  dev_sim_i2c_write_reg(0x37,0x3f);   //bit5~0,值越大发射功率越大
10001a30:	03f00593          	li	a1,63
10001a34:	03700513          	li	a0,55
10001a38:	349d                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
	  dev_sim_i2c_write_reg(0x55,0x14);   //bit7~0 = 0x0a，关闭ADC
10001a3a:	45d1                	li	a1,20
10001a3c:	05500513          	li	a0,85
10001a40:	3cb9                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
	  dev_sim_i2c_write_reg(0x61,0x65);   //bit7~0 = 0x46, 关闭tia输出
10001a42:	06500593          	li	a1,101
10001a46:	06100513          	li	a0,97
10001a4a:	3c91                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
	  dev_sim_i2c_write_reg(0x68,0x55);   //bit7~0 = 0xaa，关闭模拟电路
10001a4c:	05500593          	li	a1,85
10001a50:	06800513          	li	a0,104
10001a54:	34a9                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x60,0x33);   //bit7~4 = 0000 - 1101，3db/step,值越大增益越小
10001a56:	03300593          	li	a1,51
10001a5a:	06000513          	li	a0,96
10001a5e:	3481                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x69,0xbd);   //bit2~0 = 000 - 101, 6db/step,值越大增益越大
10001a60:	0bd00593          	li	a1,189
10001a64:	06900513          	li	a0,105
10001a68:	3c1d                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x6c,0xD3);   //bit6 = 1,工作模式由寄存器配置；bit6 = 0,工作模式由burst_en pin配置；  光敏寄存器位置重复  
10001a6a:	0d300593          	li	a1,211
10001a6e:	06c00513          	li	a0,108
10001a72:	3435                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x6d,0xff);   //bit3 = 1,参数由寄存器调整；bit3 = 0,参数固定；
10001a74:	0ff00593          	li	a1,255
10001a78:	06d00513          	li	a0,109
10001a7c:	340d                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x6e,0xA0);   //bit5 = 1,参数由寄存器调整；bit5 = 0,参数固定；
10001a7e:	0a000593          	li	a1,160
10001a82:	06e00513          	li	a0,110
10001a86:	3c21                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x67,0x2A);   //bit0 = 1,频率由校准值控制；bit0 = 0,频率由寄存器控制； 
10001a88:	02a00593          	li	a1,42
10001a8c:	06700513          	li	a0,103
10001a90:	3439                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x63,0x08);   //0x63<3:0> = VCO<8:5> , 0x63<4> = VCO<1>
10001a92:	45a1                	li	a1,8
10001a94:	06300513          	li	a0,99
10001a98:	3419                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x64,0x47);   //0x64<2:0> = VCO<4:2> 
10001a9a:	04700593          	li	a1,71
10001a9e:	06400513          	li	a0,100
10001aa2:	3af5                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x62,0x98);   //0x63<7>   = VCO<0>
10001aa4:	09800593          	li	a1,152
10001aa8:	06200513          	li	a0,98
10001aac:	3acd                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
		DELAY_MS(10);
10001aae:	4529                	li	a0,10
10001ab0:	fb0fe0ef          	jal	10000260 <clkcal_delayms>
		dev_sim_i2c_write_reg(0x08, 0x03); // adc out, filter_en_dr=1, filter_en_reg=1
10001ab4:	458d                	li	a1,3
10001ab6:	4521                	li	a0,8
10001ab8:	32dd                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x09, 0x1d); // fifo_format=1(fifo_empty), fifo_auto_clr=0, fifo_en = 1
10001aba:	45f5                	li	a1,29
10001abc:	4525                	li	a0,9
10001abe:	32c5                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x00, 0x00);
10001ac0:	4581                	li	a1,0
10001ac2:	4501                	li	a0,0
10001ac4:	3ae9                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x00, 0x01);	
10001ac6:	4585                	li	a1,1
10001ac8:	4501                	li	a0,0
10001aca:	3ad1                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
		DELAY_MS(100);    //delayms(1000);//delay 100ms
10001acc:	06400513          	li	a0,100
10001ad0:	f90fe0ef          	jal	10000260 <clkcal_delayms>
		VCO = (unsigned char )(if_adc12b);
10001ad4:	4784c583          	lbu	a1,1144(s1)
		if(VCO < VCO_START)  VCO *= 3;
10001ad8:	04600713          	li	a4,70
10001adc:	00b76763          	bltu	a4,a1,10001aea <main+0x3e8>
10001ae0:	470d                	li	a4,3
10001ae2:	02e585b3          	mul	a1,a1,a4
10001ae6:	0ff5f593          	zext.b	a1,a1
		VCO = VCO_START + (VCO % (VCO_END - VCO_START + 1));
10001aea:	05100713          	li	a4,81
10001aee:	02e5f5b3          	remu	a1,a1,a4
		dev_sim_i2c_write_reg(0x67,0x28);	//频率由寄存器配置
10001af2:	06700513          	li	a0,103
		VCO = VCO_START + (VCO % (VCO_END - VCO_START + 1));
10001af6:	04758413          	addi	s0,a1,71
		dev_sim_i2c_write_reg(0x67,0x28);	//频率由寄存器配置
10001afa:	02800593          	li	a1,40
10001afe:	3245                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
		R0c = 0x40 | ((VCO >> 3) & 0x07);	//频率控制在5870/10.980以下
10001b00:	00345593          	srli	a1,s0,0x3
		R0c |= ((VCO & 0x07) << 3);
10001b04:	00341713          	slli	a4,s0,0x3
10001b08:	03877713          	andi	a4,a4,56
10001b0c:	899d                	andi	a1,a1,7
10001b0e:	8dd9                	or	a1,a1,a4
		dev_sim_i2c_write_reg(0x63, R0c);
10001b10:	0405e593          	ori	a1,a1,64
10001b14:	06300513          	li	a0,99
10001b18:	3259                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
		R0b = 0x9C | (VCO >> 6);
10001b1a:	00645593          	srli	a1,s0,0x6
		dev_sim_i2c_write_reg(0x64, R0b);	
10001b1e:	09c5e593          	ori	a1,a1,156
10001b22:	06400513          	li	a0,100
10001b26:	3aa5                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x08, 0x00); // IIR out,  filter_en_dr=1, filter_en_reg=1
10001b28:	4581                	li	a1,0
10001b2a:	4521                	li	a0,8
10001b2c:	3a8d                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x09, 0x04); // fifo_format=1(fifo_empty), fifo_auto_clr=0, fifo_en = 1
10001b2e:	4591                	li	a1,4
10001b30:	4525                	li	a0,9
10001b32:	32b5                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x00,0x00);   //software reset
10001b34:	4581                	li	a1,0
10001b36:	4501                	li	a0,0
10001b38:	329d                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x00,0x01);   //
10001b3a:	4585                	li	a1,1
10001b3c:	4501                	li	a0,0
10001b3e:	3285                	jal	1000149e <dev_sim_i2c_write_reg.isra.0>
    memset(radar_adc_list, 0, sizeof(radar_adc_list));
10001b40:	04000613          	li	a2,64
10001b44:	4581                	li	a1,0
10001b46:	47c48513          	addi	a0,s1,1148
    radar_fifo_wr_idx = 0;
10001b4a:	46048d23          	sb	zero,1146(s1)
    radar_fifo_rd_idx = 0;
10001b4e:	46048da3          	sb	zero,1147(s1)
    memset(radar_adc_list, 0, sizeof(radar_adc_list));
10001b52:	5d6020ef          	jal	10004128 <memset>
    S->numStages = numStages;
10001b56:	478d                	li	a5,3
10001b58:	4af48e23          	sb	a5,1212(s1)
    S->pCoeffs = pCoeffs;
10001b5c:	4782                	lw	a5,0(sp)
10001b5e:	48048713          	addi	a4,s1,1152
    S->postShift = postShift;
10001b62:	4405                	li	s0,1
    S->pCoeffs = pCoeffs;
10001b64:	0c478693          	addi	a3,a5,196
10001b68:	c374                	sw	a3,68(a4)
    memset(pState, 0, (4U * (uint32_t) numStages) * sizeof(long));
10001b6a:	4cc48693          	addi	a3,s1,1228
10001b6e:	03000613          	li	a2,48
10001b72:	4581                	li	a1,0
10001b74:	8536                	mv	a0,a3
    S->postShift = postShift;
10001b76:	4c848423          	sb	s0,1224(s1)
    memset(pState, 0, (4U * (uint32_t) numStages) * sizeof(long));
10001b7a:	5ae020ef          	jal	10004128 <memset>
    S->pState = pState;
10001b7e:	200027b7          	lui	a5,0x20002
10001b82:	d3478713          	addi	a4,a5,-716 # 20001d34 <radar_adc_list+0x4>
    S->numStages = numStages;
10001b86:	478d                	li	a5,3
10001b88:	4ef48e23          	sb	a5,1276(s1)
    S->pCoeffs = pCoeffs;
10001b8c:	4782                	lw	a5,0(sp)
    S->pState = pState;
10001b8e:	c328                	sw	a0,64(a4)
    S->postShift = postShift;
10001b90:	50848423          	sb	s0,1288(s1)
    S->pCoeffs = pCoeffs;
10001b94:	10078713          	addi	a4,a5,256
10001b98:	50048413          	addi	s0,s1,1280
10001b9c:	c058                	sw	a4,4(s0)
    memset(pState, 0, (4U * (uint32_t) numStages) * sizeof(long));
10001b9e:	50c48713          	addi	a4,s1,1292
10001ba2:	853a                	mv	a0,a4
10001ba4:	03000613          	li	a2,48
10001ba8:	4581                	li	a1,0
10001baa:	57e020ef          	jal	10004128 <memset>
	radar_adc_out_sum0 = 32000000;
10001bae:	01e85737          	lui	a4,0x1e85
10001bb2:	80070713          	addi	a4,a4,-2048 # 1e84800 <__ROM_SIZE+0x1e44800>
10001bb6:	dc58                	sw	a4,60(s0)
	th_iir = app_param.radar_sensitivity;
10001bb8:	3844a703          	lw	a4,900(s1)
	sum1_num = 4;
10001bbc:	4782                	lw	a5,0(sp)
    S->pState = pState;
10001bbe:	c008                	sw	a0,0(s0)
	th_iir = app_param.radar_sensitivity;
10001bc0:	44e4a423          	sw	a4,1096(s1)
	sum1_num = 4;
10001bc4:	4711                	li	a4,4
10001bc6:	12e7ae23          	sw	a4,316(a5)
	radar_adc_out_sum = 0;
10001bca:	5404a023          	sw	zero,1344(s1)
	for(uint8_t numx = 0; numx < 128;)
10001bce:	4401                	li	s0,0
		uint8_t gpadc_busy_flag = is_gpadc_ilde();
10001bd0:	474020ef          	jal	10004044 <is_gpadc_ilde>
		if (gpadc_busy_flag)
10001bd4:	dd75                	beqz	a0,10001bd0 <main+0x4ce>
			if_adc12b = gpadc_get_sample(RADAR_CHANNAL);
10001bd6:	4505                	li	a0,1
10001bd8:	c4dfe0ef          	jal	10000824 <gpadc_get_sample>
			radar_adc_out_sum += if_adc12b;
10001bdc:	5404a703          	lw	a4,1344(s1)
			if_adc12b = gpadc_get_sample(RADAR_CHANNAL);
10001be0:	46a49c23          	sh	a0,1144(s1)
			numx++;
10001be4:	0405                	addi	s0,s0,1
			radar_adc_out_sum += if_adc12b;
10001be6:	972a                	add	a4,a4,a0
10001be8:	54e4a023          	sw	a4,1344(s1)
			set_gpadc_idle();
10001bec:	468020ef          	jal	10004054 <set_gpadc_idle>
			numx++;
10001bf0:	0ff47413          	zext.b	s0,s0
	for(uint8_t numx = 0; numx < 128;)
10001bf4:	08000713          	li	a4,128
10001bf8:	fce41ce3          	bne	s0,a4,10001bd0 <main+0x4ce>
	radar_adc_average = radar_adc_out_sum >> 7;	 									    //2^7=128
10001bfc:	5404a703          	lw	a4,1344(s1)
	NVIC_SetPriority(timer_irq, IRQ_HIGH_PRIORITY);
10001c00:	02900513          	li	a0,41
    wdt_feed(WDT_TIME_MS);
}

void dev_wdt_init(void)
{
	WDT_DIS();
10001c04:	40000437          	lui	s0,0x40000
10001c08:	831d                	srli	a4,a4,0x7
10001c0a:	54e4a223          	sw	a4,1348(s1)
10001c0e:	f8bfe0ef          	jal	10000b98 <csi_vic_set_prio.constprop.0>
10001c12:	e08016b7          	lui	a3,0xe0801
10001c16:	0a56c703          	lbu	a4,165(a3) # e08010a5 <__StackTop+0xc07fd0a5>
	timer_disable(timer_x);
10001c1a:	4505                	li	a0,1
10001c1c:	00176713          	ori	a4,a4,1
10001c20:	0ae682a3          	sb	a4,165(a3)
	timer_init_struct.timer_mode = TIMER_MODE_USER_DEFINED;  //Timer mode
10001c24:	4709                	li	a4,2
10001c26:	02e10523          	sb	a4,42(sp)
	timer_struct->timer_loadcount = period_cnt;
10001c2a:	6719                	lui	a4,0x6
10001c2c:	dc070713          	addi	a4,a4,-576 # 5dc0 <logic.c.ea299836+0x355>
10001c30:	d63a                	sw	a4,44(sp)
	timer_struct->timer_clk_divide = TIMER_CLK_DIVIDE_2;
10001c32:	da02                	sw	zero,52(sp)
	timer_struct->timer_pwm_en = TIMER_PWM_DISABLE;
10001c34:	02011423          	sh	zero,40(sp)
	timer_struct->timer_clk = TIMER_CLK_SEL_XTAL24M;
10001c38:	02011823          	sh	zero,48(sp)
	timer_disable(timer_x);
10001c3c:	ec0fe0ef          	jal	100002fc <timer_disable>
	timer_param_init(timer_x,&timer_init_struct);
10001c40:	102c                	addi	a1,sp,40
10001c42:	4505                	li	a0,1
10001c44:	ee6fe0ef          	jal	1000032a <timer_param_init>
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  &= ~(TIMER_INTR_DISABLE);
10001c48:	41008737          	lui	a4,0x41008
10001c4c:	4f54                	lw	a3,28(a4)
	log_printf("dev_radar_init\n");
10001c4e:	10004537          	lui	a0,0x10004
10001c52:	54c50513          	addi	a0,a0,1356 # 1000454c <gpadc_voltoffset+0x2ac>
10001c56:	9aed                	andi	a3,a3,-5
10001c58:	cf54                	sw	a3,28(a4)
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  |= ENABLE ;
10001c5a:	4f54                	lw	a3,28(a4)
10001c5c:	0016e693          	ori	a3,a3,1
10001c60:	cf54                	sw	a3,28(a4)
10001c62:	dd4ff0ef          	jal	10001236 <log_printf>
	log_printf("event_init\n");
10001c66:	10004537          	lui	a0,0x10004
10001c6a:	55c50513          	addi	a0,a0,1372 # 1000455c <gpadc_voltoffset+0x2bc>
	write_idx = 0;
10001c6e:	280484a3          	sb	zero,649(s1)
	read_idx = 0;
10001c72:	54048423          	sb	zero,1352(s1)
	log_printf("event_init\n");
10001c76:	dc0ff0ef          	jal	10001236 <log_printf>
10001c7a:	10042223          	sw	zero,260(s0) # 40000104 <__StackTop+0x1fffc104>
void wdt_enble(FunctionalState state)
{
    if(state == ENABLE) {
        SYS_CTRL->WDT_CFG |= SYS_CTRL_WDT_CFG_WDT_EN_Msk;  ///< Enable WDT operation
    } else {
        SYS_CTRL->WDT_CFG &= ~SYS_CTRL_WDT_CFG_WDT_EN_Msk; ///< Stop WDT (safe mode)
10001c7e:	10444703          	lbu	a4,260(s0)
    SYS_CTRL->WDT_SET = wdt_period;  ///< Write to WDT_SET register:
10001c82:	57a1                	li	a5,-24
		.mode = WDT_RESET_MODE,	//mode: WDT_INT_MODE 设置为中断模式
		.period_ms = WDT_TIME_MS		//period_ms: 2000 毫秒超时
	};
    // 初始化看门狗，根据传入的配置参数
    wdt_init(&cfg);
	log_printf("dev_wdt_init\n");
10001c84:	10004537          	lui	a0,0x10004
        SYS_CTRL->WDT_CFG &= ~SYS_CTRL_WDT_CFG_WDT_EN_Msk; ///< Stop WDT (safe mode)
10001c88:	0fe77713          	andi	a4,a4,254
10001c8c:	10e40223          	sb	a4,260(s0)
    SYS_CTRL->WDT_SET = wdt_period;  ///< Write to WDT_SET register:
10001c90:	10f40023          	sb	a5,256(s0)
 * - ISR must feed WDT to prevent eventual reset
 */
void wdt_set_mode(ENUM_WDT_MODE mode)
{
    if(mode == WDT_RESET_MODE) {
        SYS_CTRL->WDT_CFG &= ~SYS_CTRL_WDT_CFG_WDT_INT_EN_Msk;  ///< Direct reset on timeout
10001c94:	10444703          	lbu	a4,260(s0)
10001c98:	56850513          	addi	a0,a0,1384 # 10004568 <gpadc_voltoffset+0x2c8>
10001c9c:	0fd77713          	andi	a4,a4,253
10001ca0:	10e40223          	sb	a4,260(s0)
        SYS_CTRL->WDT_CFG |= SYS_CTRL_WDT_CFG_WDT_EN_Msk;  ///< Enable WDT operation
10001ca4:	10444703          	lbu	a4,260(s0)
10001ca8:	00176713          	ori	a4,a4,1
10001cac:	10e40223          	sb	a4,260(s0)
10001cb0:	d86ff0ef          	jal	10001236 <log_printf>
    SYS_CTRL->WDT_SET = wdt_period;  ///< Write to WDT_SET register:
10001cb4:	57a1                	li	a5,-24
10001cb6:	10f40023          	sb	a5,256(s0)
{
    uint8_t addr_w = (IIC_DEVICE_ADDR << 1) | 0x00;
    uint8_t addr_r = (IIC_DEVICE_ADDR << 1) | 0x01;

    // Step1: 写寄存器地址（写方向）
    sim_i2c_start();
10001cba:	f7ffe0ef          	jal	10000c38 <sim_i2c_start>
    if (!sim_i2c_write_byte(addr_w)) {
10001cbe:	05000513          	li	a0,80
10001cc2:	fdbfe0ef          	jal	10000c9c <sim_i2c_write_byte>
10001cc6:	28051663          	bnez	a0,10001f52 <main+0x850>
        sim_i2c_stop();
10001cca:	fa7fe0ef          	jal	10000c70 <sim_i2c_stop>
		log_printf("r_write_addr_w_fail\n");
10001cce:	10004537          	lui	a0,0x10004
10001cd2:	57850513          	addi	a0,a0,1400 # 10004578 <gpadc_voltoffset+0x2d8>
        return false;
    }
    if (!sim_i2c_write_byte(reg_addr)) {
        sim_i2c_stop();
		log_printf("r_write_reg_addr_fail\n");
10001cd6:	d60ff0ef          	jal	10001236 <log_printf>
	app_init();
	
	uint8_t data1 = 0;
10001cda:	4401                	li	s0,0
	dev_sim_i2c_read_reg(0x60, &data1);
	log_printf("data1:%d\n", data1);
10001cdc:	10004537          	lui	a0,0x10004
10001ce0:	85a2                	mv	a1,s0
10001ce2:	5c050513          	addi	a0,a0,1472 # 100045c0 <gpadc_voltoffset+0x320>
10001ce6:	d50ff0ef          	jal	10001236 <log_printf>
//	app_param.dim_delay = 100;
//	param_save();

	while (1)
	{
		hal_clock_time_run();  
10001cea:	907fe0ef          	jal	100005f0 <hal_clock_time_run>
	if ((send_flag_ir_2g4 == 1) && hal_clock_time_exceed(tick_send_ir_2g4, random_count_ir * 1000))
10001cee:	5494c683          	lbu	a3,1353(s1)
10001cf2:	4705                	li	a4,1
10001cf4:	02e69b63          	bne	a3,a4,10001d2a <main+0x628>
10001cf8:	54a4c603          	lbu	a2,1354(s1)
10001cfc:	3e800713          	li	a4,1000
10001d00:	54c4a503          	lw	a0,1356(s1)
10001d04:	02e60633          	mul	a2,a2,a4
10001d08:	4581                	li	a1,0
10001d0a:	89dfe0ef          	jal	100005a6 <hal_clock_time_exceed>
10001d0e:	cd11                	beqz	a0,10001d2a <main+0x628>
		if (send_times_ir_2g4++ > 20)
10001d10:	5504c703          	lbu	a4,1360(s1)
10001d14:	4451                	li	s0,20
10001d16:	00170693          	addi	a3,a4,1 # 41008001 <__StackTop+0x21004001>
10001d1a:	54d48823          	sb	a3,1360(s1)
10001d1e:	2ee47e63          	bgeu	s0,a4,1000201a <main+0x918>
			send_flag_ir_2g4 = 0;
10001d22:	540484a3          	sb	zero,1353(s1)
			send_times_ir_2g4 = 0;
10001d26:	54048823          	sb	zero,1360(s1)
	if ((send_flag_2g4 == 1) && (send_flag_ir_2g4 == 0) && hal_clock_time_exceed(tick_send_2g4, random_count * 1000))
10001d2a:	5514c683          	lbu	a3,1361(s1)
10001d2e:	4705                	li	a4,1
10001d30:	02e69e63          	bne	a3,a4,10001d6c <main+0x66a>
10001d34:	5494c703          	lbu	a4,1353(s1)
10001d38:	eb15                	bnez	a4,10001d6c <main+0x66a>
10001d3a:	5524c603          	lbu	a2,1362(s1)
10001d3e:	3e800713          	li	a4,1000
10001d42:	5544a503          	lw	a0,1364(s1)
10001d46:	02e60633          	mul	a2,a2,a4
10001d4a:	4581                	li	a1,0
10001d4c:	85bfe0ef          	jal	100005a6 <hal_clock_time_exceed>
10001d50:	cd11                	beqz	a0,10001d6c <main+0x66a>
		if (send_times_2g4++ > 15)
10001d52:	5584c703          	lbu	a4,1368(s1)
10001d56:	00170693          	addi	a3,a4,1
10001d5a:	54d48c23          	sb	a3,1368(s1)
10001d5e:	46bd                	li	a3,15
10001d60:	2ce6ff63          	bgeu	a3,a4,1000203e <main+0x93c>
			send_flag_2g4 = 0;
10001d64:	540488a3          	sb	zero,1361(s1)
			send_times_2g4 = 0;
10001d68:	54048c23          	sb	zero,1368(s1)
	if (is_sync_flag == 1)
10001d6c:	5594c403          	lbu	s0,1369(s1)
10001d70:	4705                	li	a4,1
10001d72:	18e41363          	bne	s0,a4,10001ef8 <main+0x7f6>
		if (hal_clock_time_exceed(tick_sync, 10 * 1000 * 1000))
10001d76:	55c4a503          	lw	a0,1372(s1)
10001d7a:	00989637          	lui	a2,0x989
10001d7e:	68060613          	addi	a2,a2,1664 # 989680 <__ROM_SIZE+0x949680>
10001d82:	4581                	li	a1,0
10001d84:	823fe0ef          	jal	100005a6 <hal_clock_time_exceed>
10001d88:	12050963          	beqz	a0,10001eba <main+0x7b8>
    return app_param.delay;
10001d8c:	3884a683          	lw	a3,904(s1)
	uint32_t delay = param_get_delay();
	uint8_t duty = param_get_duty();
	uint8_t dim_duty = param_get_dim_duty();
	uint32_t radar_sensitivity = param_get_radar_sensitivity();
	uint32_t light_threshold = param_get_light_threshold();
	if (delay == PARAM_ON_TIMER_2S)
10001d90:	7d000293          	li	t0,2000
    return app_param.duty;
10001d94:	3824c303          	lbu	t1,898(s1)
    return app_param.dim_duty;
10001d98:	3834c503          	lbu	a0,899(s1)
    return app_param.radar_sensitivity;
10001d9c:	3844a583          	lw	a1,900(s1)
	uint32_t light_threshold = param_get_light_threshold();
10001da0:	3904d603          	lhu	a2,912(s1)
	{
		message = 0x01;
10001da4:	8722                	mv	a4,s0
	if (delay == PARAM_ON_TIMER_2S)
10001da6:	06568163          	beq	a3,t0,10001e08 <main+0x706>
	} else if (delay == PARAM_ON_TIMER_10S)
10001daa:	6289                	lui	t0,0x2
10001dac:	71028293          	addi	t0,t0,1808 # 2710 <__STACK_SIZE+0x2410>
	{
		message = 0x02;
10001db0:	4709                	li	a4,2
	} else if (delay == PARAM_ON_TIMER_10S)
10001db2:	04568b63          	beq	a3,t0,10001e08 <main+0x706>
	} else if (delay == PARAM_ON_TIMER_20S)
10001db6:	6295                	lui	t0,0x5
10001db8:	e2028293          	addi	t0,t0,-480 # 4e20 <app_2g4.c.725945f9+0xb5>
	{
		message = 0x03;
10001dbc:	470d                	li	a4,3
	} else if (delay == PARAM_ON_TIMER_20S)
10001dbe:	04568563          	beq	a3,t0,10001e08 <main+0x706>
	} else if (delay == PARAM_ON_TIMER_30S)
10001dc2:	629d                	lui	t0,0x7
10001dc4:	53028293          	addi	t0,t0,1328 # 7530 <ir_receiver.c.667551a3+0x742>
	{
		message = 0x04;
10001dc8:	4711                	li	a4,4
	} else if (delay == PARAM_ON_TIMER_30S)
10001dca:	02568f63          	beq	a3,t0,10001e08 <main+0x706>
	} else if (delay == PARAM_ON_TIMER_60S)
10001dce:	62bd                	lui	t0,0xf
10001dd0:	a6028293          	addi	t0,t0,-1440 # ea60 <driver_timer.c.91026fd2+0xc2>
	{
		message = 0x05;
10001dd4:	4715                	li	a4,5
	} else if (delay == PARAM_ON_TIMER_60S)
10001dd6:	02568963          	beq	a3,t0,10001e08 <main+0x706>
	} else if (delay == PARAM_ON_TIMER_3MIN)
10001dda:	0002c2b7          	lui	t0,0x2c
10001dde:	f2028293          	addi	t0,t0,-224 # 2bf20 <hal_clock.c.088e3e55+0x1699d>
	{
		message = 0x06;
10001de2:	4719                	li	a4,6
	} else if (delay == PARAM_ON_TIMER_3MIN)
10001de4:	02568263          	beq	a3,t0,10001e08 <main+0x706>
	} else if (delay == PARAM_ON_TIMER_5MIN)
10001de8:	000492b7          	lui	t0,0x49
10001dec:	3e028293          	addi	t0,t0,992 # 493e0 <__ROM_SIZE+0x93e0>
	{
		message = 0x07;
10001df0:	471d                	li	a4,7
	} else if (delay == PARAM_ON_TIMER_5MIN)
10001df2:	00568b63          	beq	a3,t0,10001e08 <main+0x706>
	} else if (delay == PARAM_ON_TIMER_10MIN)
10001df6:	fff6e737          	lui	a4,0xfff6e
10001dfa:	84070713          	addi	a4,a4,-1984 # fff6d840 <__StackTop+0xdff69840>
10001dfe:	96ba                	add	a3,a3,a4
10001e00:	0016b693          	seqz	a3,a3
10001e04:	00369713          	slli	a4,a3,0x3
	{
		message = 0x08;
	}
	message <<= 4;
	
	if (duty == 50)
10001e08:	03200693          	li	a3,50
	message <<= 4;
10001e0c:	0712                	slli	a4,a4,0x4
	if (duty == 50)
10001e0e:	24d31d63          	bne	t1,a3,10002068 <main+0x966>
	{
		message |= 0x01;
10001e12:	00176713          	ori	a4,a4,1
	} else if (duty == 100)
	{
		message |= 0x02;
	}
	message <<= 4;
10001e16:	0712                	slli	a4,a4,0x4
	
	if (dim_duty == 0)
10001e18:	24051f63          	bnez	a0,10002076 <main+0x974>
	{
		message |= 0x01;
10001e1c:	00176713          	ori	a4,a4,1
	{
		message |= 0x04;
	}
	message <<= 4;
	
	if (radar_sensitivity == PARAM_DETECTION_RANGE_LEVEL1)
10001e20:	66d9                	lui	a3,0x16
10001e22:	f9068693          	addi	a3,a3,-112 # 15f90 <hal_clock.c.088e3e55+0xa0d>
	message <<= 4;
10001e26:	0712                	slli	a4,a4,0x4
	if (radar_sensitivity == PARAM_DETECTION_RANGE_LEVEL1)
10001e28:	26d59963          	bne	a1,a3,1000209a <main+0x998>
	{
		message |= 0x01;
10001e2c:	00176713          	ori	a4,a4,1
	{
		message |= 0x06;
	}
	message <<= 4;
	
	if (light_threshold == PARAM_LUX_LEVEL_1)
10001e30:	6685                	lui	a3,0x1
10001e32:	96068693          	addi	a3,a3,-1696 # 960 <__STACK_SIZE+0x660>
	message <<= 4;
10001e36:	0712                	slli	a4,a4,0x4
	if (light_threshold == PARAM_LUX_LEVEL_1)
10001e38:	2ad61963          	bne	a2,a3,100020ea <main+0x9e8>
	{
		message |= 0x01;
10001e3c:	00176713          	ori	a4,a4,1
	} else if (light_threshold == PARAM_LUX_DAY)
	{
		message |= 0x04;
	}
	message <<= 4;
	message <<= 8;
10001e40:	00c71413          	slli	s0,a4,0xc
	rf_private_2g4_tx_data(adv_tx_sync_data, 39, rf_cfg.channel);  // 发送数据
}

void rf_2g4_sync_init(uint32_t data)
{
	uint8_t id = create_unique_id();
10001e44:	a70fe0ef          	jal	100000b4 <create_unique_id>
10001e48:	85aa                	mv	a1,a0
	add_data_id(EVENT_BLE_SYNC, id);
10001e4a:	c22a                	sw	a0,4(sp)
10001e4c:	4515                	li	a0,5
10001e4e:	ae4fe0ef          	jal	10000132 <add_data_id>
	adv_tx_sync_data[15] = param_get_group();
10001e52:	4782                	lw	a5,0(sp)
10001e54:	3924c703          	lbu	a4,914(s1)
	adv_tx_sync_data[16] = id;
10001e58:	4592                	lw	a1,4(sp)
	adv_tx_sync_data[17] = EVENT_BLE_SYNC;
	adv_tx_sync_data[18] = (data >> 24) & 0xFF;
	adv_tx_sync_data[19] = (data >> 16) & 0xFF;
	adv_tx_sync_data[20] = (data >> 8) & 0xFF;
	adv_tx_sync_data[21] = (data) & 0xFF;
	rf_private_2g4_tx_data(adv_tx_sync_data, 39, rf_cfg.channel);  // 发送数据
10001e5a:	0287d603          	lhu	a2,40(a5)
	adv_tx_sync_data[15] = param_get_group();
10001e5e:	14e787a3          	sb	a4,335(a5)
	adv_tx_sync_data[17] = EVENT_BLE_SYNC;
10001e62:	4715                	li	a4,5
10001e64:	14e788a3          	sb	a4,337(a5)
	adv_tx_sync_data[18] = (data >> 24) & 0xFF;
10001e68:	01845713          	srli	a4,s0,0x18
10001e6c:	14e78923          	sb	a4,338(a5)
	adv_tx_sync_data[19] = (data >> 16) & 0xFF;
10001e70:	01045713          	srli	a4,s0,0x10
	adv_tx_sync_data[16] = id;
10001e74:	14b78823          	sb	a1,336(a5)
	adv_tx_sync_data[19] = (data >> 16) & 0xFF;
10001e78:	14e789a3          	sb	a4,339(a5)
	rf_private_2g4_tx_data(adv_tx_sync_data, 39, rf_cfg.channel);  // 发送数据
10001e7c:	02700593          	li	a1,39
	adv_tx_sync_data[20] = (data >> 8) & 0xFF;
10001e80:	00845713          	srli	a4,s0,0x8
	rf_private_2g4_tx_data(adv_tx_sync_data, 39, rf_cfg.channel);  // 发送数据
10001e84:	14078513          	addi	a0,a5,320
	adv_tx_sync_data[20] = (data >> 8) & 0xFF;
10001e88:	14e78a23          	sb	a4,340(a5)
	adv_tx_sync_data[21] = (data) & 0xFF;
10001e8c:	14078aa3          	sb	zero,341(a5)
	rf_private_2g4_tx_data(adv_tx_sync_data, 39, rf_cfg.channel);  // 发送数据
10001e90:	781010ef          	jal	10003e10 <rf_private_2g4_tx_data>
			sync_count++;
10001e94:	5604c703          	lbu	a4,1376(s1)
			tick_sync = hal_clock_get_system_tick();
10001e98:	2844a683          	lw	a3,644(s1)
			sync_count++;
10001e9c:	0705                	addi	a4,a4,1
10001e9e:	0ff77713          	zext.b	a4,a4
			tick_sync = hal_clock_get_system_tick();
10001ea2:	54d4ae23          	sw	a3,1372(s1)
			sync_count++;
10001ea6:	56e48023          	sb	a4,1376(s1)
			if (sync_count >= 60)
10001eaa:	03b00693          	li	a3,59
10001eae:	00e6f663          	bgeu	a3,a4,10001eba <main+0x7b8>
				sync_count = 0;
10001eb2:	56048023          	sb	zero,1376(s1)
				is_sync_flag = 0;
10001eb6:	54048ca3          	sb	zero,1369(s1)
		if ((sync_count % 10) && (hal_clock_time_exceed(sta_sync_tick, 20 * 1000)))
10001eba:	5604c403          	lbu	s0,1376(s1)
10001ebe:	4729                	li	a4,10
10001ec0:	02e47733          	remu	a4,s0,a4
10001ec4:	cb15                	beqz	a4,10001ef8 <main+0x7f6>
10001ec6:	5644a503          	lw	a0,1380(s1)
10001eca:	6615                	lui	a2,0x5
10001ecc:	e2060613          	addi	a2,a2,-480 # 4e20 <app_2g4.c.725945f9+0xb5>
10001ed0:	4581                	li	a1,0
10001ed2:	ed4fe0ef          	jal	100005a6 <hal_clock_time_exceed>
10001ed6:	c10d                	beqz	a0,10001ef8 <main+0x7f6>
	rf_private_2g4_tx_data(adv_tx_sync_data, 39, rf_cfg.channel);  // 发送数据
10001ed8:	4782                	lw	a5,0(sp)
			sta_sync_tick = hal_clock_get_system_tick();
10001eda:	2844a703          	lw	a4,644(s1)
			sync_count++;
10001ede:	0405                	addi	s0,s0,1
10001ee0:	0287d603          	lhu	a2,40(a5)
10001ee4:	02700593          	li	a1,39
10001ee8:	14078513          	addi	a0,a5,320
			sta_sync_tick = hal_clock_get_system_tick();
10001eec:	56e4a223          	sw	a4,1380(s1)
			sync_count++;
10001ef0:	56848023          	sb	s0,1376(s1)
10001ef4:	71d010ef          	jal	10003e10 <rf_private_2g4_tx_data>
	if ((ir_key_lock == 1) && (hal_clock_time_exceed(tick_ir_key_lock, 5000 * 1000)))
10001ef8:	4404c683          	lbu	a3,1088(s1)
10001efc:	4705                	li	a4,1
10001efe:	00e69e63          	bne	a3,a4,10001f1a <main+0x818>
10001f02:	4444a503          	lw	a0,1092(s1)
10001f06:	004c5637          	lui	a2,0x4c5
10001f0a:	b4060613          	addi	a2,a2,-1216 # 4c4b40 <__ROM_SIZE+0x484b40>
10001f0e:	4581                	li	a1,0
10001f10:	e96fe0ef          	jal	100005a6 <hal_clock_time_exceed>
10001f14:	c119                	beqz	a0,10001f1a <main+0x818>
		ir_key_lock = 0;
10001f16:	44048023          	sb	zero,1088(s1)
 * @return 程序执行状态，1为有事件待处理
 * @note 无
 */
uint8_t event_available(void)
{
	return (write_idx != read_idx);
10001f1a:	2894c303          	lbu	t1,649(s1)
10001f1e:	5484c503          	lbu	a0,1352(s1)
10001f22:	4681                	li	a3,0
10001f24:	acb9                	j	10002182 <main+0xa80>
	RESET_UART(uart_id);
10001f26:	5792                	lw	a5,36(sp)
10001f28:	0785                	addi	a5,a5,1
10001f2a:	d23e                	sw	a5,36(sp)
10001f2c:	80fff06f          	j	1000173a <main+0x38>
        return 24000000;
10001f30:	016e3737          	lui	a4,0x16e3
10001f34:	60070713          	addi	a4,a4,1536 # 16e3600 <__ROM_SIZE+0x16a3600>
10001f38:	825ff06f          	j	1000175c <main+0x5a>
	flash_read(FLASH_ADDR_BASE + sizeof(magic_word), (uint8_t *)&app_param, PARAMS_SIZE);                  // 从Flash读取数据到缓冲区
10001f3c:	1003c537          	lui	a0,0x1003c
10001f40:	4651                	li	a2,20
10001f42:	38048593          	addi	a1,s1,896
10001f46:	0511                	addi	a0,a0,4 # 1003c004 <__etext+0x37a00>
10001f48:	0ffff097          	auipc	ra,0xffff
10001f4c:	a8a080e7          	jalr	-1398(ra) # 200009d2 <flash_read>
}
10001f50:	b45d                	j	100019f6 <main+0x2f4>
    if (!sim_i2c_write_byte(reg_addr)) {
10001f52:	06000513          	li	a0,96
10001f56:	d47fe0ef          	jal	10000c9c <sim_i2c_write_byte>
10001f5a:	e901                	bnez	a0,10001f6a <main+0x868>
        sim_i2c_stop();
10001f5c:	d15fe0ef          	jal	10000c70 <sim_i2c_stop>
		log_printf("r_write_reg_addr_fail\n");
10001f60:	10004537          	lui	a0,0x10004
10001f64:	59050513          	addi	a0,a0,1424 # 10004590 <gpadc_voltoffset+0x2f0>
10001f68:	b3bd                	j	10001cd6 <main+0x5d4>
    }

    // Step2: 重启（或先停止再起始），改为读方向
    // 这里采用“停止 → 重新起始”的方式（简单可靠）
    //sim_i2c_stop();
    sim_i2c_start();
10001f6a:	ccffe0ef          	jal	10000c38 <sim_i2c_start>

    if (!sim_i2c_write_byte(addr_r)) {
10001f6e:	05100513          	li	a0,81
10001f72:	d2bfe0ef          	jal	10000c9c <sim_i2c_write_byte>
10001f76:	e901                	bnez	a0,10001f86 <main+0x884>
        sim_i2c_stop();
10001f78:	cf9fe0ef          	jal	10000c70 <sim_i2c_stop>
		log_printf("r_write_addr_r_fail\n");
10001f7c:	10004537          	lui	a0,0x10004
10001f80:	5a850513          	addi	a0,a0,1448 # 100045a8 <gpadc_voltoffset+0x308>
10001f84:	bb89                	j	10001cd6 <main+0x5d4>
    sda_release_high();           // 释放 SDA，准备接收
10001f86:	881fe0ef          	jal	10000806 <sda_release_high>
    delay_us(1);
10001f8a:	4505                	li	a0,1
10001f8c:	0ffff097          	auipc	ra,0xffff
10001f90:	ce4080e7          	jalr	-796(ra) # 20000c70 <delay_us>
    for (bit = 0; bit < 8; bit++) {
10001f94:	4781                	li	a5,0
    uint8_t byte = 0;
10001f96:	4401                	li	s0,0
10001f98:	c23e                	sw	a5,4(sp)
        scl_release_high();
10001f9a:	863fe0ef          	jal	100007fc <scl_release_high>
        delay_us(2);
10001f9e:	4509                	li	a0,2
10001fa0:	0ffff097          	auipc	ra,0xffff
10001fa4:	cd0080e7          	jalr	-816(ra) # 20000c70 <delay_us>
	uint32_t read_gpio_val = GPIO_INOUT->GPIO_I;
10001fa8:	40010737          	lui	a4,0x40010
10001fac:	5314                	lw	a3,32(a4)
	if(gpio_bits&read_gpio_val)
10001fae:	4084a703          	lw	a4,1032(s1)
10001fb2:	4792                	lw	a5,4(sp)
10001fb4:	8ef9                	and	a3,a3,a4
10001fb6:	00141713          	slli	a4,s0,0x1
            byte <<= 1;
10001fba:	0ff77413          	zext.b	s0,a4
10001fbe:	c689                	beqz	a3,10001fc8 <main+0x8c6>
            byte = (byte << 1) | 0x01;
10001fc0:	00176713          	ori	a4,a4,1
10001fc4:	0ff77413          	zext.b	s0,a4
10001fc8:	c23e                	sw	a5,4(sp)
        scl_output_low();
10001fca:	fe6fe0ef          	jal	100007b0 <scl_output_low>
        delay_us(1);
10001fce:	4505                	li	a0,1
10001fd0:	0ffff097          	auipc	ra,0xffff
10001fd4:	ca0080e7          	jalr	-864(ra) # 20000c70 <delay_us>
    for (bit = 0; bit < 8; bit++) {
10001fd8:	4792                	lw	a5,4(sp)
10001fda:	4721                	li	a4,8
10001fdc:	0785                	addi	a5,a5,1
10001fde:	0ff7f793          	zext.b	a5,a5
10001fe2:	fae79be3          	bne	a5,a4,10001f98 <main+0x896>
        sda_release_high();       // NACK：释放 SDA（由上拉拉高）
10001fe6:	821fe0ef          	jal	10000806 <sda_release_high>
    delay_us(1);
10001fea:	4505                	li	a0,1
10001fec:	0ffff097          	auipc	ra,0xffff
10001ff0:	c84080e7          	jalr	-892(ra) # 20000c70 <delay_us>
    scl_release_high();
10001ff4:	809fe0ef          	jal	100007fc <scl_release_high>
    delay_us(2);
10001ff8:	4509                	li	a0,2
10001ffa:	0ffff097          	auipc	ra,0xffff
10001ffe:	c76080e7          	jalr	-906(ra) # 20000c70 <delay_us>
    scl_output_low();
10002002:	faefe0ef          	jal	100007b0 <scl_output_low>
    delay_us(1);
10002006:	4505                	li	a0,1
10002008:	0ffff097          	auipc	ra,0xffff
1000200c:	c68080e7          	jalr	-920(ra) # 20000c70 <delay_us>
    sda_release_high();           // 释放 SDA
10002010:	ff6fe0ef          	jal	10000806 <sda_release_high>
    }

    // Step3: 读取数据
	*data = sim_i2c_read_byte(0);  // 最后一个发 NACK

    sim_i2c_stop();
10002014:	c5dfe0ef          	jal	10000c70 <sim_i2c_stop>
    return true;
10002018:	b1d1                	j	10001cdc <main+0x5da>
	rf_private_2g4_tx_data(adv_tx_buf_ir,39, rf_cfg.channel);  // 发送数据
1000201a:	4782                	lw	a5,0(sp)
1000201c:	02700593          	li	a1,39
10002020:	0287d603          	lhu	a2,40(a5)
10002024:	853e                	mv	a0,a5
10002026:	5eb010ef          	jal	10003e10 <rf_private_2g4_tx_data>
1000202a:	2844a703          	lw	a4,644(s1)
			tick_send_ir_2g4 = hal_clock_get_system_tick();
1000202e:	54e4a623          	sw	a4,1356(s1)
			random_count_ir = 10 + (tick_send_ir_2g4 % 20);
10002032:	02877733          	remu	a4,a4,s0
10002036:	0729                	addi	a4,a4,10 # 4001000a <__StackTop+0x2000c00a>
10002038:	54e48523          	sb	a4,1354(s1)
1000203c:	b1fd                	j	10001d2a <main+0x628>
	rf_private_2g4_tx_data(adv_tx_data_buf,39, rf_cfg.channel);  // 发送数据
1000203e:	4782                	lw	a5,0(sp)
10002040:	02700593          	li	a1,39
10002044:	0287d603          	lhu	a2,40(a5)
10002048:	07478513          	addi	a0,a5,116
1000204c:	5c5010ef          	jal	10003e10 <rf_private_2g4_tx_data>
10002050:	2844a703          	lw	a4,644(s1)
			random_count = 10 + (tick_send_2g4 % 40);
10002054:	02800693          	li	a3,40
			tick_send_2g4 = hal_clock_get_system_tick();
10002058:	54e4aa23          	sw	a4,1364(s1)
			random_count = 10 + (tick_send_2g4 % 40);
1000205c:	02d77733          	remu	a4,a4,a3
10002060:	0729                	addi	a4,a4,10
10002062:	54e48923          	sb	a4,1362(s1)
10002066:	b319                	j	10001d6c <main+0x66a>
	} else if (duty == 100)
10002068:	06400693          	li	a3,100
1000206c:	dad315e3          	bne	t1,a3,10001e16 <main+0x714>
		message |= 0x02;
10002070:	00276713          	ori	a4,a4,2
10002074:	b34d                	j	10001e16 <main+0x714>
	} else if (dim_duty == 10)
10002076:	46a9                	li	a3,10
10002078:	00d51563          	bne	a0,a3,10002082 <main+0x980>
		message |= 0x02;
1000207c:	00276713          	ori	a4,a4,2
10002080:	b345                	j	10001e20 <main+0x71e>
	} else if (dim_duty == 20)
10002082:	46d1                	li	a3,20
10002084:	00d51563          	bne	a0,a3,1000208e <main+0x98c>
		message |= 0x03;
10002088:	00376713          	ori	a4,a4,3
1000208c:	bb51                	j	10001e20 <main+0x71e>
	} else if (dim_duty == 30)
1000208e:	46f9                	li	a3,30
10002090:	d8d518e3          	bne	a0,a3,10001e20 <main+0x71e>
		message |= 0x04;
10002094:	00476713          	ori	a4,a4,4
10002098:	b361                	j	10001e20 <main+0x71e>
	} else if (radar_sensitivity == PARAM_DETECTION_RANGE_LEVEL2)
1000209a:	66c5                	lui	a3,0x11
1000209c:	17068693          	addi	a3,a3,368 # 11170 <driver_uart.c.e401cd91+0x8c0>
100020a0:	00d59563          	bne	a1,a3,100020aa <main+0x9a8>
		message |= 0x02;
100020a4:	00276713          	ori	a4,a4,2
100020a8:	b361                	j	10001e30 <main+0x72e>
	} else if (radar_sensitivity == PARAM_DETECTION_RANGE_LEVEL3)
100020aa:	66ad                	lui	a3,0xb
100020ac:	fc868693          	addi	a3,a3,-56 # afc8 <driver_flash.c.7d11200a+0x130>
100020b0:	00d59563          	bne	a1,a3,100020ba <main+0x9b8>
		message |= 0x03;
100020b4:	00376713          	ori	a4,a4,3
100020b8:	bba5                	j	10001e30 <main+0x72e>
	} else if (radar_sensitivity == PARAM_DETECTION_RANGE_LEVEL4)
100020ba:	66a5                	lui	a3,0x9
100020bc:	8b868693          	addi	a3,a3,-1864 # 88b8 <dev_radar.c.0f11d19a+0x831>
100020c0:	00d59563          	bne	a1,a3,100020ca <main+0x9c8>
		message |= 0x04;
100020c4:	00476713          	ori	a4,a4,4
100020c8:	b3a5                	j	10001e30 <main+0x72e>
	} else if (radar_sensitivity == PARAM_DETECTION_RANGE_LEVEL5)
100020ca:	66a1                	lui	a3,0x8
100020cc:	0e868693          	addi	a3,a3,232 # 80e8 <dev_radar.c.0f11d19a+0x61>
100020d0:	00d59563          	bne	a1,a3,100020da <main+0x9d8>
		message |= 0x05;
100020d4:	00576713          	ori	a4,a4,5
100020d8:	bba1                	j	10001e30 <main+0x72e>
	} else if (radar_sensitivity == PARAM_DETECTION_RANGE_SENSOR)
100020da:	66b5                	lui	a3,0xd
100020dc:	6d868693          	addi	a3,a3,1752 # d6d8 <driver_gpio.c.3c9d1777+0xa9b>
100020e0:	d4d598e3          	bne	a1,a3,10001e30 <main+0x72e>
		message |= 0x06;
100020e4:	00676713          	ori	a4,a4,6
100020e8:	b3a1                	j	10001e30 <main+0x72e>
	} else if (light_threshold == PARAM_LUX_LEVEL_2)
100020ea:	6685                	lui	a3,0x1
100020ec:	8ac68693          	addi	a3,a3,-1876 # 8ac <__STACK_SIZE+0x5ac>
100020f0:	00d61563          	bne	a2,a3,100020fa <main+0x9f8>
		message |= 0x02;
100020f4:	00276713          	ori	a4,a4,2
100020f8:	b3a1                	j	10001e40 <main+0x73e>
	} else if (light_threshold == PARAM_LUX_NIGHT)
100020fa:	0bb00693          	li	a3,187
100020fe:	00d61563          	bne	a2,a3,10002108 <main+0xa06>
		message |= 0x03;
10002102:	00376713          	ori	a4,a4,3
10002106:	bb2d                	j	10001e40 <main+0x73e>
	} else if (light_threshold == PARAM_LUX_DAY)
10002108:	d2061ce3          	bnez	a2,10001e40 <main+0x73e>
		message |= 0x04;
1000210c:	00476713          	ori	a4,a4,4
10002110:	bb05                	j	10001e40 <main+0x73e>
		*msg = event_queue[read_idx];
10002112:	4631                	li	a2,12
10002114:	02c507b3          	mul	a5,a0,a2
10002118:	c42a                	sw	a0,8(sp)
1000211a:	1028                	addi	a0,sp,40
1000211c:	c61a                	sw	t1,12(sp)
1000211e:	00f48433          	add	s0,s1,a5
10002122:	28c40593          	addi	a1,s0,652
10002126:	7eb010ef          	jal	10004110 <memcpy>
		read_idx = (read_idx + 1) % EVENT_QUEUE_MAX;
1000212a:	4722                	lw	a4,8(sp)
		*msg = event_queue[read_idx];
1000212c:	28c44403          	lbu	s0,652(s0)
		read_idx = (read_idx + 1) % EVENT_QUEUE_MAX;
10002130:	42d1                	li	t0,20
10002132:	00170513          	addi	a0,a4,1
		switch(msg.type)
10002136:	4389                	li	t2,2
10002138:	02556533          	rem	a0,a0,t0
1000213c:	3c740763          	beq	s0,t2,1000250a <main+0xe08>
10002140:	4631                	li	a2,12
10002142:	4332                	lw	t1,12(sp)
10002144:	02c70633          	mul	a2,a4,a2
10002148:	9626                	add	a2,a2,s1
1000214a:	29065703          	lhu	a4,656(a2)
1000214e:	00875693          	srli	a3,a4,0x8
10002152:	0ff77713          	zext.b	a4,a4
10002156:	0722                	slli	a4,a4,0x8
10002158:	00d767b3          	or	a5,a4,a3
1000215c:	c83e                	sw	a5,16(sp)
		*msg = event_queue[read_idx];
1000215e:	29062703          	lw	a4,656(a2)
10002162:	0083ec63          	bltu	t2,s0,1000217a <main+0xa78>
10002166:	e439                	bnez	s0,100021b4 <main+0xab2>
10002168:	54a48423          	sb	a0,1352(s1)
				log_printf("event_none\n"); 
1000216c:	10004537          	lui	a0,0x10004
10002170:	5cc50513          	addi	a0,a0,1484 # 100045cc <gpadc_voltoffset+0x32c>
10002174:	8c2ff0ef          	jal	10001236 <log_printf>
				break;
10002178:	b34d                	j	10001f1a <main+0x818>
		switch(msg.type)
1000217a:	458d                	li	a1,3
1000217c:	4685                	li	a3,1
1000217e:	06b40863          	beq	s0,a1,100021ee <main+0xaec>
	return (write_idx != read_idx);
10002182:	20002737          	lui	a4,0x20002
10002186:	8b470793          	addi	a5,a4,-1868 # 200018b4 <id_map>
1000218a:	c23e                	sw	a5,4(sp)
	while (event_available())
1000218c:	f8a313e3          	bne	t1,a0,10002112 <main+0xa10>
10002190:	c299                	beqz	a3,10002196 <main+0xa94>
10002192:	54648423          	sb	t1,1352(s1)
	switch (light_status) {
10002196:	3984a703          	lw	a4,920(s1)
1000219a:	4691                	li	a3,4
1000219c:	2844a403          	lw	s0,644(s1)
100021a0:	42e6e963          	bltu	a3,a4,100025d2 <main+0xed0>
100021a4:	100046b7          	lui	a3,0x10004
100021a8:	070a                	slli	a4,a4,0x2
100021aa:	24468693          	addi	a3,a3,580 # 10004244 <__ashrdi3+0x10a>
100021ae:	9736                	add	a4,a4,a3
100021b0:	4318                	lw	a4,0(a4)
100021b2:	8702                	jr	a4
100021b4:	54a48423          	sb	a0,1352(s1)
			if (ir_event_handle(msg.data, 1, 0))
100021b8:	4601                	li	a2,0
100021ba:	4585                	li	a1,1
100021bc:	853a                	mv	a0,a4
100021be:	dc1fe0ef          	jal	10000f7e <ir_event_handle>
100021c2:	42d1                	li	t0,20
100021c4:	d4050be3          	beqz	a0,10001f1a <main+0x818>
100021c8:	2844a703          	lw	a4,644(s1)
				is_sync_flag = 1;
100021cc:	4685                	li	a3,1
100021ce:	54d48ca3          	sb	a3,1369(s1)
				tick_sync = hal_clock_get_system_tick();
100021d2:	54e4ae23          	sw	a4,1372(s1)
				tick_send_ir_2g4 = hal_clock_get_system_tick();
100021d6:	54e4a623          	sw	a4,1356(s1)
				random_count_ir = 10 + (tick_send_ir_2g4 % 20);
100021da:	02577733          	remu	a4,a4,t0
				send_flag_ir_2g4 = 1;
100021de:	54d484a3          	sb	a3,1353(s1)
				send_times_ir_2g4 = 0;
100021e2:	54048823          	sb	zero,1360(s1)
				random_count_ir = 10 + (tick_send_ir_2g4 % 20);
100021e6:	0729                	addi	a4,a4,10
100021e8:	54e48523          	sb	a4,1354(s1)
100021ec:	b33d                	j	10001f1a <main+0x818>
		*msg = event_queue[read_idx];
100021ee:	29464783          	lbu	a5,660(a2)
100021f2:	29564303          	lbu	t1,661(a2)
100021f6:	54a48423          	sb	a0,1352(s1)
100021fa:	c43e                	sw	a5,8(sp)
100021fc:	29664583          	lbu	a1,662(a2)
10002200:	29764403          	lbu	s0,663(a2)
10002204:	0ff00613          	li	a2,255
				if (msg.ev == EVENT_IR)
10002208:	08d31d63          	bne	t1,a3,100022a2 <main+0xba0>
1000220c:	ca3a                	sw	a4,20(sp)
	if (group == 0xff)// 废包，不转发
1000220e:	d0c786e3          	beq	a5,a2,10001f1a <main+0x818>
    return (id_map[id] & DEDUP_TYPE_BIT(ev)) ? 1 : 0;
10002212:	00b48633          	add	a2,s1,a1
10002216:	00064603          	lbu	a2,0(a2)
	if (is_data_id_exist(EVENT_IR, id))		//查询 (事件类型,ID) 是否存在，是否需要转发
1000221a:	8a09                	andi	a2,a2,2
1000221c:	ce061fe3          	bnez	a2,10001f1a <main+0x818>
	add_data_id(EVENT_IR, id);
10002220:	8536                	mv	a0,a3
10002222:	c62e                	sw	a1,12(sp)
10002224:	c236                	sw	a3,4(sp)
10002226:	f0dfd0ef          	jal	10000132 <add_data_id>
	adv_tx_buf_ir[15] = group;
1000222a:	4782                	lw	a5,0(sp)
1000222c:	4722                	lw	a4,8(sp)
	adv_tx_buf_ir[16] = id;
1000222e:	45b2                	lw	a1,12(sp)
	adv_tx_buf_ir[17] = EVENT_IR;
10002230:	4692                	lw	a3,4(sp)
	adv_tx_buf_ir[15] = group;
10002232:	00e787a3          	sb	a4,15(a5)
	adv_tx_buf_ir[18] = (ircode >> 24) & 0xFF;
10002236:	4752                	lw	a4,20(sp)
	adv_tx_buf_ir[16] = id;
10002238:	00b78823          	sb	a1,16(a5)
	rf_private_2g4_tx_data(adv_tx_buf_ir,39, rf_cfg.channel);  // 发送数据
1000223c:	853e                	mv	a0,a5
	adv_tx_buf_ir[18] = (ircode >> 24) & 0xFF;
1000223e:	01875613          	srli	a2,a4,0x18
10002242:	00c78923          	sb	a2,18(a5)
	adv_tx_buf_ir[19] = (ircode >> 16) & 0xFF;
10002246:	01075613          	srli	a2,a4,0x10
1000224a:	00c789a3          	sb	a2,19(a5)
1000224e:	c23a                	sw	a4,4(sp)
	rf_private_2g4_tx_data(adv_tx_buf_ir,39, rf_cfg.channel);  // 发送数据
10002250:	0287d603          	lhu	a2,40(a5)
	adv_tx_buf_ir[20] = (ircode >> 8) & 0xFF;
10002254:	4742                	lw	a4,16(sp)
	rf_private_2g4_tx_data(adv_tx_buf_ir,39, rf_cfg.channel);  // 发送数据
10002256:	02700593          	li	a1,39
	adv_tx_buf_ir[17] = EVENT_IR;
1000225a:	00d788a3          	sb	a3,17(a5)
	adv_tx_buf_ir[20] = (ircode >> 8) & 0xFF;
1000225e:	00e79a23          	sh	a4,20(a5)
	adv_tx_buf_ir[17] = EVENT_IR;
10002262:	c636                	sw	a3,12(sp)
	adv_tx_buf_ir[22] = press_status;
10002264:	00878b23          	sb	s0,22(a5)
	rf_private_2g4_tx_data(adv_tx_buf_ir,39, rf_cfg.channel);  // 发送数据
10002268:	3a9010ef          	jal	10003e10 <rf_private_2g4_tx_data>
						send_flag_ir_2g4 = 1;
1000226c:	46b2                	lw	a3,12(sp)
						random_count_ir = 10 + (tick_send_ir_2g4 % 20);
1000226e:	42d1                	li	t0,20
						if (msg.group == param_get_group())
10002270:	47a2                	lw	a5,8(sp)
						send_flag_ir_2g4 = 1;
10002272:	54d484a3          	sb	a3,1353(s1)
10002276:	2844a683          	lw	a3,644(s1)
						send_times_ir_2g4 = 0;
1000227a:	54048823          	sb	zero,1360(s1)
						if (msg.group == param_get_group())
1000227e:	4712                	lw	a4,4(sp)
						tick_send_ir_2g4 = hal_clock_get_system_tick();
10002280:	54d4a623          	sw	a3,1356(s1)
						random_count_ir = 10 + (tick_send_ir_2g4 % 20);
10002284:	0256f6b3          	remu	a3,a3,t0
10002288:	06a9                	addi	a3,a3,10
1000228a:	54d48523          	sb	a3,1354(s1)
						if (msg.group == param_get_group())
1000228e:	3924c683          	lbu	a3,914(s1)
10002292:	c8f694e3          	bne	a3,a5,10001f1a <main+0x818>
							ir_event_handle(msg.data, 0, msg.press);
10002296:	8622                	mv	a2,s0
10002298:	4581                	li	a1,0
1000229a:	853a                	mv	a0,a4
1000229c:	ce3fe0ef          	jal	10000f7e <ir_event_handle>
100022a0:	b9ad                	j	10001f1a <main+0x818>
	if (group == 0xff)// 废包，不转发
100022a2:	47a2                	lw	a5,8(sp)
100022a4:	cc3a                	sw	a4,24(sp)
100022a6:	c6c78ae3          	beq	a5,a2,10001f1a <main+0x818>
    return (id_map[id] & DEDUP_TYPE_BIT(ev)) ? 1 : 0;
100022aa:	00b48533          	add	a0,s1,a1
100022ae:	00054503          	lbu	a0,0(a0)
100022b2:	00737613          	andi	a2,t1,7
100022b6:	00c69633          	sll	a2,a3,a2
100022ba:	d036                	sw	a3,32(sp)
	if (is_data_id_exist(ev, id))		//查询 (事件类型,ID) 是否存在，是否需要转发
100022bc:	8e69                	and	a2,a2,a0
100022be:	c4061ee3          	bnez	a2,10001f1a <main+0x818>
	add_data_id(ev, id);
100022c2:	851a                	mv	a0,t1
100022c4:	ca2e                	sw	a1,20(sp)
100022c6:	c61a                	sw	t1,12(sp)
100022c8:	e6bfd0ef          	jal	10000132 <add_data_id>
	adv_tx_data_buf[15] = group;
100022cc:	4782                	lw	a5,0(sp)
100022ce:	4722                	lw	a4,8(sp)
	adv_tx_data_buf[17] = ev;
100022d0:	4332                	lw	t1,12(sp)
	adv_tx_data_buf[16] = id;
100022d2:	45d2                	lw	a1,20(sp)
	adv_tx_data_buf[15] = group;
100022d4:	08e781a3          	sb	a4,131(a5)
	adv_tx_data_buf[18] = (payload >> 24) & 0xFF;
100022d8:	4762                	lw	a4,24(sp)
	adv_tx_data_buf[16] = id;
100022da:	08b78223          	sb	a1,132(a5)
	adv_tx_data_buf[17] = ev;
100022de:	086782a3          	sb	t1,133(a5)
	adv_tx_data_buf[18] = (payload >> 24) & 0xFF;
100022e2:	01875293          	srli	t0,a4,0x18
	adv_tx_data_buf[19] = (payload >> 16) & 0xFF;
100022e6:	01075413          	srli	s0,a4,0x10
	adv_tx_data_buf[18] = (payload >> 24) & 0xFF;
100022ea:	08578323          	sb	t0,134(a5)
	adv_tx_data_buf[19] = (payload >> 16) & 0xFF;
100022ee:	0ff47793          	zext.b	a5,s0
100022f2:	c63e                	sw	a5,12(sp)
100022f4:	ca3a                	sw	a4,20(sp)
100022f6:	4782                	lw	a5,0(sp)
100022f8:	4732                	lw	a4,12(sp)
	rf_private_2g4_tx_data(adv_tx_data_buf,39, rf_cfg.channel);  // 发送数据
100022fa:	02700593          	li	a1,39
100022fe:	0287d603          	lhu	a2,40(a5)
	adv_tx_data_buf[19] = (payload >> 16) & 0xFF;
10002302:	08e783a3          	sb	a4,135(a5)
	adv_tx_data_buf[20] = (payload >> 8) & 0xFF;
10002306:	4742                	lw	a4,16(sp)
	rf_private_2g4_tx_data(adv_tx_data_buf,39, rf_cfg.channel);  // 发送数据
10002308:	07478513          	addi	a0,a5,116
	adv_tx_data_buf[17] = ev;
1000230c:	ce1a                	sw	t1,28(sp)
	adv_tx_data_buf[18] = (payload >> 24) & 0xFF;
1000230e:	cc16                	sw	t0,24(sp)
	adv_tx_data_buf[20] = (payload >> 8) & 0xFF;
10002310:	08e79423          	sh	a4,136(a5)
	adv_tx_data_buf[22] = 0;
10002314:	08078523          	sb	zero,138(a5)
	rf_private_2g4_tx_data(adv_tx_data_buf,39, rf_cfg.channel);  // 发送数据
10002318:	2f9010ef          	jal	10003e10 <rf_private_2g4_tx_data>
				else if (rf_2g4_reward_data(msg.group, msg.ev, msg.id, msg.data))
1000231c:	4372                	lw	t1,28(sp)
1000231e:	be030ee3          	beqz	t1,10001f1a <main+0x818>
					send_flag_2g4 = 1;
10002322:	5682                	lw	a3,32(sp)
10002324:	2844a403          	lw	s0,644(s1)
					if (msg.group == param_get_group())
10002328:	47a2                	lw	a5,8(sp)
					send_flag_2g4 = 1;
1000232a:	54d488a3          	sb	a3,1361(s1)
					random_count = 10 + (tick_send_2g4 % 40);
1000232e:	02800693          	li	a3,40
10002332:	02d476b3          	remu	a3,s0,a3
					send_times_2g4 = 0;
10002336:	54048c23          	sb	zero,1368(s1)
					tick_send_2g4 = hal_clock_get_system_tick();
1000233a:	5484aa23          	sw	s0,1364(s1)
					if (msg.group == param_get_group())
1000233e:	4752                	lw	a4,20(sp)
10002340:	42e2                	lw	t0,24(sp)
10002342:	4389                	li	t2,2
					random_count = 10 + (tick_send_2g4 % 40);
10002344:	06a9                	addi	a3,a3,10
10002346:	54d48923          	sb	a3,1362(s1)
					if (msg.group == param_get_group())
1000234a:	3924c683          	lbu	a3,914(s1)
1000234e:	bcf696e3          	bne	a3,a5,10001f1a <main+0x818>
						if (msg.ev == EVENT_RADAR)	//是否满足亮灯条件
10002352:	00731f63          	bne	t1,t2,10002370 <main+0xc6e>
							if (radar_event_condition())
10002356:	e97fd0ef          	jal	100001ec <radar_event_condition>
1000235a:	bc0500e3          	beqz	a0,10001f1a <main+0x818>
			sum1_num = 8;
1000235e:	4782                	lw	a5,0(sp)
10002360:	4721                	li	a4,8
10002362:	12e7ae23          	sw	a4,316(a5)
	dev_set_light_on_trg();			//	亮灯设置触发状态
10002366:	930fe0ef          	jal	10000496 <dev_set_light_on_trg>
	trg_on_tick_time = hal_clock_get_system_tick();	//记录触发时间
1000236a:	4484a623          	sw	s0,1100(s1)
}
1000236e:	b675                	j	10001f1a <main+0x818>
						} else if (msg.ev == EVENT_BLE_SYNC)
10002370:	4695                	li	a3,5
10002372:	bad314e3          	bne	t1,a3,10001f1a <main+0x818>
	uint8_t duty = (message >> 24) & 0xF;
10002376:	00f2f793          	andi	a5,t0,15
1000237a:	c83e                	sw	a5,16(sp)
	uint8_t dim_duty = (message >> 20) & 0xF;
1000237c:	01475793          	srli	a5,a4,0x14
10002380:	0ff7f693          	zext.b	a3,a5
10002384:	8bbd                	andi	a5,a5,15
10002386:	c43e                	sw	a5,8(sp)
	uint8_t radar_sensitivity = (message >> 16) & 0xF;
10002388:	47b2                	lw	a5,12(sp)
	uint8_t light_threshold = (message >> 12) & 0xF;
1000238a:	00c75413          	srli	s0,a4,0xc
	uint8_t delay = message >> 28;
1000238e:	8371                	srli	a4,a4,0x1c
	uint8_t radar_sensitivity = (message >> 16) & 0xF;
10002390:	8bbd                	andi	a5,a5,15
10002392:	c63e                	sw	a5,12(sp)
	uint8_t light_threshold = (message >> 12) & 0xF;
10002394:	0ff47793          	zext.b	a5,s0
	uint8_t dim_duty = (message >> 20) & 0xF;
10002398:	ca36                	sw	a3,20(sp)
	uint8_t light_threshold = (message >> 12) & 0xF;
1000239a:	cc3e                	sw	a5,24(sp)
	switch (delay) 
1000239c:	177d                	addi	a4,a4,-1
1000239e:	469d                	li	a3,7
	uint8_t light_threshold = (message >> 12) & 0xF;
100023a0:	883d                	andi	s0,s0,15
	switch (delay) 
100023a2:	02e6e063          	bltu	a3,a4,100023c2 <main+0xcc0>
100023a6:	100046b7          	lui	a3,0x10004
100023aa:	070a                	slli	a4,a4,0x2
100023ac:	25868693          	addi	a3,a3,600 # 10004258 <__ashrdi3+0x11e>
100023b0:	9736                	add	a4,a4,a3
100023b2:	4318                	lw	a4,0(a4)
100023b4:	8702                	jr	a4
    app_param.delay = val;
100023b6:	7d000713          	li	a4,2000
100023ba:	38e4a423          	sw	a4,904(s1)
    if(auto_save) param_save();
100023be:	b7ffe0ef          	jal	10000f3c <param_save>
	switch (duty) 
100023c2:	47c2                	lw	a5,16(sp)
100023c4:	4705                	li	a4,1
100023c6:	08e78363          	beq	a5,a4,1000244c <main+0xd4a>
100023ca:	4709                	li	a4,2
100023cc:	08e78763          	beq	a5,a4,1000245a <main+0xd58>
	switch (dim_duty) 
100023d0:	47a2                	lw	a5,8(sp)
100023d2:	470d                	li	a4,3
100023d4:	0ae78763          	beq	a5,a4,10002482 <main+0xd80>
100023d8:	47d2                	lw	a5,20(sp)
100023da:	00c7f713          	andi	a4,a5,12
100023de:	e349                	bnez	a4,10002460 <main+0xd5e>
100023e0:	47a2                	lw	a5,8(sp)
100023e2:	4705                	li	a4,1
100023e4:	08e78463          	beq	a5,a4,1000246c <main+0xd6a>
100023e8:	4709                	li	a4,2
100023ea:	08e78763          	beq	a5,a4,10002478 <main+0xd76>
	switch (radar_sensitivity) 
100023ee:	47b2                	lw	a5,12(sp)
100023f0:	4695                	li	a3,5
100023f2:	fff78713          	addi	a4,a5,-1
100023f6:	0ff77713          	zext.b	a4,a4
100023fa:	0ae6e063          	bltu	a3,a4,1000249a <main+0xd98>
100023fe:	100046b7          	lui	a3,0x10004
10002402:	070a                	slli	a4,a4,0x2
10002404:	27868693          	addi	a3,a3,632 # 10004278 <__ashrdi3+0x13e>
10002408:	9736                	add	a4,a4,a3
1000240a:	4318                	lw	a4,0(a4)
1000240c:	8702                	jr	a4
    app_param.delay = val;
1000240e:	6709                	lui	a4,0x2
10002410:	71070713          	addi	a4,a4,1808 # 2710 <__STACK_SIZE+0x2410>
10002414:	b75d                	j	100023ba <main+0xcb8>
10002416:	6715                	lui	a4,0x5
10002418:	e2070713          	addi	a4,a4,-480 # 4e20 <app_2g4.c.725945f9+0xb5>
1000241c:	bf79                	j	100023ba <main+0xcb8>
1000241e:	671d                	lui	a4,0x7
10002420:	53070713          	addi	a4,a4,1328 # 7530 <ir_receiver.c.667551a3+0x742>
10002424:	bf59                	j	100023ba <main+0xcb8>
10002426:	673d                	lui	a4,0xf
10002428:	a6070713          	addi	a4,a4,-1440 # ea60 <driver_timer.c.91026fd2+0xc2>
1000242c:	b779                	j	100023ba <main+0xcb8>
1000242e:	0002c737          	lui	a4,0x2c
10002432:	f2070713          	addi	a4,a4,-224 # 2bf20 <hal_clock.c.088e3e55+0x1699d>
10002436:	b751                	j	100023ba <main+0xcb8>
10002438:	00049737          	lui	a4,0x49
1000243c:	3e070713          	addi	a4,a4,992 # 493e0 <__ROM_SIZE+0x93e0>
10002440:	bfad                	j	100023ba <main+0xcb8>
10002442:	00092737          	lui	a4,0x92
10002446:	7c070713          	addi	a4,a4,1984 # 927c0 <__ROM_SIZE+0x527c0>
1000244a:	bf85                	j	100023ba <main+0xcb8>
    app_param.duty = val;
1000244c:	03200713          	li	a4,50
10002450:	38e48123          	sb	a4,898(s1)
    if(auto_save) param_save();
10002454:	ae9fe0ef          	jal	10000f3c <param_save>
		break;
10002458:	bfa5                	j	100023d0 <main+0xcce>
    app_param.duty = val;
1000245a:	06400713          	li	a4,100
1000245e:	bfcd                	j	10002450 <main+0xd4e>
	switch (dim_duty) 
10002460:	47a2                	lw	a5,8(sp)
10002462:	4711                	li	a4,4
10002464:	f8e795e3          	bne	a5,a4,100023ee <main+0xcec>
    app_param.dim_duty = val;
10002468:	4779                	li	a4,30
1000246a:	a801                	j	1000247a <main+0xd78>
1000246c:	4792                	lw	a5,4(sp)
1000246e:	380781a3          	sb	zero,899(a5)
    if(auto_save) param_save();
10002472:	acbfe0ef          	jal	10000f3c <param_save>
		break;
10002476:	bfa5                	j	100023ee <main+0xcec>
    app_param.dim_duty = val;
10002478:	4729                	li	a4,10
1000247a:	4792                	lw	a5,4(sp)
1000247c:	38e781a3          	sb	a4,899(a5)
10002480:	bfcd                	j	10002472 <main+0xd70>
10002482:	4751                	li	a4,20
10002484:	38e481a3          	sb	a4,899(s1)
10002488:	b7ed                	j	10002472 <main+0xd70>
    app_param.radar_sensitivity = val;
1000248a:	6759                	lui	a4,0x16
1000248c:	f9070713          	addi	a4,a4,-112 # 15f90 <hal_clock.c.088e3e55+0xa0d>
10002490:	4792                	lw	a5,4(sp)
10002492:	38e7a223          	sw	a4,900(a5)
    if(auto_save) param_save();
10002496:	aa7fe0ef          	jal	10000f3c <param_save>
	switch (light_threshold) 
1000249a:	470d                	li	a4,3
1000249c:	06e40463          	beq	s0,a4,10002504 <main+0xe02>
100024a0:	47e2                	lw	a5,24(sp)
100024a2:	00c7f713          	andi	a4,a5,12
100024a6:	ef1d                	bnez	a4,100024e4 <main+0xde2>
100024a8:	4705                	li	a4,1
100024aa:	04e40463          	beq	s0,a4,100024f2 <main+0xdf0>
100024ae:	4709                	li	a4,2
100024b0:	a6e415e3          	bne	s0,a4,10001f1a <main+0x818>
    app_param.light_threshold = val;
100024b4:	6705                	lui	a4,0x1
100024b6:	8ac70713          	addi	a4,a4,-1876 # 8ac <__STACK_SIZE+0x5ac>
100024ba:	a83d                	j	100024f8 <main+0xdf6>
    app_param.radar_sensitivity = val;
100024bc:	6745                	lui	a4,0x11
100024be:	17070713          	addi	a4,a4,368 # 11170 <driver_uart.c.e401cd91+0x8c0>
100024c2:	b7f9                	j	10002490 <main+0xd8e>
100024c4:	672d                	lui	a4,0xb
100024c6:	fc870713          	addi	a4,a4,-56 # afc8 <driver_flash.c.7d11200a+0x130>
100024ca:	b7d9                	j	10002490 <main+0xd8e>
100024cc:	6725                	lui	a4,0x9
100024ce:	8b870713          	addi	a4,a4,-1864 # 88b8 <dev_radar.c.0f11d19a+0x831>
100024d2:	bf7d                	j	10002490 <main+0xd8e>
100024d4:	6721                	lui	a4,0x8
100024d6:	0e870713          	addi	a4,a4,232 # 80e8 <dev_radar.c.0f11d19a+0x61>
100024da:	bf5d                	j	10002490 <main+0xd8e>
100024dc:	6735                	lui	a4,0xd
100024de:	6d870713          	addi	a4,a4,1752 # d6d8 <driver_gpio.c.3c9d1777+0xa9b>
100024e2:	b77d                	j	10002490 <main+0xd8e>
100024e4:	4711                	li	a4,4
100024e6:	a2e41ae3          	bne	s0,a4,10001f1a <main+0x818>
    app_param.light_threshold = val;
100024ea:	4792                	lw	a5,4(sp)
100024ec:	38079823          	sh	zero,912(a5)
100024f0:	a039                	j	100024fe <main+0xdfc>
100024f2:	6705                	lui	a4,0x1
100024f4:	96070713          	addi	a4,a4,-1696 # 960 <__STACK_SIZE+0x660>
100024f8:	4792                	lw	a5,4(sp)
100024fa:	38e79823          	sh	a4,912(a5)
    if(auto_save) param_save();
100024fe:	a3ffe0ef          	jal	10000f3c <param_save>
		break;
10002502:	bc21                	j	10001f1a <main+0x818>
    app_param.light_threshold = val;
10002504:	0bb00713          	li	a4,187
10002508:	bfc5                	j	100024f8 <main+0xdf6>
1000250a:	54a48423          	sb	a0,1352(s1)
				if (radar_event_condition())	//是否满足亮灯条件
1000250e:	cdffd0ef          	jal	100001ec <radar_event_condition>
10002512:	a00504e3          	beqz	a0,10001f1a <main+0x818>
		uint8_t id = create_unique_id();
10002516:	b9ffd0ef          	jal	100000b4 <create_unique_id>
1000251a:	85aa                	mv	a1,a0
		add_data_id(EVENT_RADAR, id);
1000251c:	c22a                	sw	a0,4(sp)
1000251e:	8522                	mv	a0,s0
10002520:	c13fd0ef          	jal	10000132 <add_data_id>
		adv_tx_data_buf[15] = param_get_group();
10002524:	4782                	lw	a5,0(sp)
		adv_tx_data_buf[16] = id;
10002526:	4592                	lw	a1,4(sp)
		adv_tx_data_buf[15] = param_get_group();
10002528:	3924c703          	lbu	a4,914(s1)
		rf_private_2g4_tx_data(adv_tx_data_buf,39, rf_cfg.channel);  // 发送数据
1000252c:	0287d603          	lhu	a2,40(a5)
		adv_tx_data_buf[16] = id;
10002530:	08b78223          	sb	a1,132(a5)
		rf_private_2g4_tx_data(adv_tx_data_buf,39, rf_cfg.channel);  // 发送数据
10002534:	07478513          	addi	a0,a5,116
10002538:	02700593          	li	a1,39
		adv_tx_data_buf[15] = param_get_group();
1000253c:	08e781a3          	sb	a4,131(a5)
		adv_tx_data_buf[17] = EVENT_RADAR;
10002540:	088782a3          	sb	s0,133(a5)
		rf_private_2g4_tx_data(adv_tx_data_buf,39, rf_cfg.channel);  // 发送数据
10002544:	0cd010ef          	jal	10003e10 <rf_private_2g4_tx_data>
10002548:	2844a403          	lw	s0,644(s1)
					send_flag_2g4 = 1;
1000254c:	4705                	li	a4,1
1000254e:	54e488a3          	sb	a4,1361(s1)
					random_count = 10 + (tick_send_2g4 % 40);
10002552:	02800713          	li	a4,40
10002556:	02e47733          	remu	a4,s0,a4
					send_times_2g4 = 0;
1000255a:	54048c23          	sb	zero,1368(s1)
					tick_send_2g4 = hal_clock_get_system_tick();
1000255e:	5484aa23          	sw	s0,1364(s1)
					random_count = 10 + (tick_send_2g4 % 40);
10002562:	0729                	addi	a4,a4,10
10002564:	54e48923          	sb	a4,1362(s1)
10002568:	bbdd                	j	1000235e <main+0xc5c>
			if (!is_already && (hal_clock_time_exceed(start_tick_time, 5000 * 1000)))
1000256a:	37c4c703          	lbu	a4,892(s1)
1000256e:	e335                	bnez	a4,100025d2 <main+0xed0>
10002570:	4744a503          	lw	a0,1140(s1)
10002574:	004c5637          	lui	a2,0x4c5
10002578:	b4060613          	addi	a2,a2,-1216 # 4c4b40 <__ROM_SIZE+0x484b40>
1000257c:	4581                	li	a1,0
1000257e:	828fe0ef          	jal	100005a6 <hal_clock_time_exceed>
10002582:	c921                	beqz	a0,100025d2 <main+0xed0>
			sum1_num = 32;
10002584:	4782                	lw	a5,0(sp)
10002586:	02000713          	li	a4,32
1000258a:	12e7ae23          	sw	a4,316(a5)
	dev_set_light_on_dim();
1000258e:	f39fd0ef          	jal	100004c6 <dev_set_light_on_dim>
	light_dim_lock = 1;
10002592:	4705                	li	a4,1
	trg_on_tick_time = tick_time;
10002594:	4484a623          	sw	s0,1100(s1)
	light_dim_lock = 1;
10002598:	38e48aa3          	sb	a4,917(s1)
				is_already = 1;
1000259c:	36e48e23          	sb	a4,892(s1)
100025a0:	a80d                	j	100025d2 <main+0xed0>
			if (tick_time - trg_on_tick_time > app_param.delay * 1000)	//如果延时时间到，灭灯
100025a2:	3884a703          	lw	a4,904(s1)
100025a6:	3e800613          	li	a2,1000
100025aa:	44c4a683          	lw	a3,1100(s1)
100025ae:	02c70733          	mul	a4,a4,a2
100025b2:	40d406b3          	sub	a3,s0,a3
100025b6:	00d77e63          	bgeu	a4,a3,100025d2 <main+0xed0>
100025ba:	4782                	lw	a5,0(sp)
100025bc:	02000713          	li	a4,32
100025c0:	12e7ae23          	sw	a4,316(a5)
	dev_set_light_on_dim();
100025c4:	f03fd0ef          	jal	100004c6 <dev_set_light_on_dim>
	light_dim_lock = 1;
100025c8:	4705                	li	a4,1
	trg_on_tick_time = tick_time;
100025ca:	4484a623          	sw	s0,1100(s1)
	light_dim_lock = 1;
100025ce:	38e48aa3          	sb	a4,917(s1)
	if (!dev_get_radar_timer_status())
100025d2:	3d44c703          	lbu	a4,980(s1)
100025d6:	e705                	bnez	a4,100025fe <main+0xefc>
	if (hal_clock_time_exceed(radar_timer_stop_tick, 200 * 1000))
100025d8:	3d84a503          	lw	a0,984(s1)
100025dc:	00031637          	lui	a2,0x31
100025e0:	d4060613          	addi	a2,a2,-704 # 30d40 <hal_clock.c.088e3e55+0x1b7bd>
100025e4:	4581                	li	a1,0
100025e6:	fc1fd0ef          	jal	100005a6 <hal_clock_time_exceed>
100025ea:	c911                	beqz	a0,100025fe <main+0xefc>
		radar_timer_status = 1;
100025ec:	4705                	li	a4,1
100025ee:	3ce48a23          	sb	a4,980(s1)
100025f2:	41008737          	lui	a4,0x41008
100025f6:	4f54                	lw	a3,28(a4)
100025f8:	0016e693          	ori	a3,a3,1
100025fc:	cf54                	sw	a3,28(a4)
    return (radar_fifo_wr_idx == radar_fifo_rd_idx);
100025fe:	47b4c703          	lbu	a4,1147(s1)
	if (!radar_adc_fifo_is_empty())	// 每采集8次
10002602:	47a4c683          	lbu	a3,1146(s1)
10002606:	18e68e63          	beq	a3,a4,100027a2 <main+0x10a0>
    *p_val = radar_adc_list[radar_fifo_rd_idx];
1000260a:	00271693          	slli	a3,a4,0x2
1000260e:	96a6                	add	a3,a3,s1
10002610:	47c6a683          	lw	a3,1148(a3)
    radar_fifo_rd_idx = (radar_fifo_rd_idx + 1) % RADAR_ADC_LIST_LEN_MAX;
10002614:	0705                	addi	a4,a4,1 # 41008001 <__StackTop+0x21004001>
10002616:	8b3d                	andi	a4,a4,15
    *p_val = radar_adc_list[radar_fifo_rd_idx];
10002618:	50048413          	addi	s0,s1,1280
    radar_fifo_rd_idx = (radar_fifo_rd_idx + 1) % RADAR_ADC_LIST_LEN_MAX;
1000261c:	46e48da3          	sb	a4,1147(s1)
		df1_iir_filter(&df1_inst050, &input, &output);//滤除50Hz左右信号		
10002620:	4bc48513          	addi	a0,s1,1212
		input = radar_adc_out;
10002624:	38048713          	addi	a4,s1,896
10002628:	df74                	sw	a3,124(a4)
    *p_val = radar_adc_list[radar_fifo_rd_idx];
1000262a:	d434                	sw	a3,104(s0)
		df1_iir_filter(&df1_inst050, &input, &output);//滤除50Hz左右信号		
1000262c:	862fe0ef          	jal	1000068e <df1_iir_filter.constprop.0>
		input=output;               
10002630:	40048793          	addi	a5,s1,1024
10002634:	4394                	lw	a3,0(a5)
10002636:	200027b7          	lui	a5,0x20002
1000263a:	c3478713          	addi	a4,a5,-972 # 20001c34 <app_param>
		df1_iir_filter(&df1_inst090, &input,&output);	//滤除90Hz以上信号
1000263e:	4fc48513          	addi	a0,s1,1276
		input=output;               
10002642:	df74                	sw	a3,124(a4)
		df1_iir_filter(&df1_inst090, &input,&output);	//滤除90Hz以上信号
10002644:	84afe0ef          	jal	1000068e <df1_iir_filter.constprop.0>
		time++;
10002648:	56c4d683          	lhu	a3,1388(s1)
		radar_adc_out = output;														    //滤波后输出数据
1000264c:	200027b7          	lui	a5,0x20002
10002650:	cb478793          	addi	a5,a5,-844 # 20001cb4 <output>
10002654:	4388                	lw	a0,0(a5)
		radar_adc_out_sum += radar_adc_out;
10002656:	4038                	lw	a4,64(s0)
		time++;
10002658:	0685                	addi	a3,a3,1
		if (radar_adc_out > radar_adc_average)
1000265a:	406c                	lw	a1,68(s0)
		time++;
1000265c:	06c2                	slli	a3,a3,0x10
		radar_adc_out_sum += radar_adc_out;
1000265e:	972a                	add	a4,a4,a0
		time++;
10002660:	82c1                	srli	a3,a3,0x10
		radar_adc_out_sum += radar_adc_out;
10002662:	c038                	sw	a4,64(s0)
		time++;
10002664:	56d49623          	sh	a3,1388(s1)
			radar_adc_out = radar_adc_average - radar_adc_out;
10002668:	40a58633          	sub	a2,a1,a0
		if (radar_adc_out > radar_adc_average)
1000266c:	00a5f463          	bgeu	a1,a0,10002674 <main+0xf72>
			radar_adc_out -= radar_adc_average;
10002670:	40b50633          	sub	a2,a0,a1
		radar_adc_out_sum1 += radar_adc_out;
10002674:	5704a503          	lw	a0,1392(s1)
10002678:	56c4a423          	sw	a2,1384(s1)
1000267c:	962a                	add	a2,a2,a0
1000267e:	56c4a823          	sw	a2,1392(s1)
		if (time >= RADAR_COUNT)
10002682:	07f00513          	li	a0,127
10002686:	10d57e63          	bgeu	a0,a3,100027a2 <main+0x10a0>
			radar_adc_average += radar_adc_out_sum >> 7;
1000268a:	831d                	srli	a4,a4,0x7
1000268c:	972e                	add	a4,a4,a1
			radar_adc_average >>= 1;
1000268e:	50048593          	addi	a1,s1,1280
			radar_adc_out_sum1 += radar_adc_out_sum21;
10002692:	0745a303          	lw	t1,116(a1)
			radar_adc_out_sum1 += radar_adc_out_sum22;
10002696:	5df4                	lw	a3,124(a1)
10002698:	5da8                	lw	a0,120(a1)
			radar_adc_average >>= 1;
1000269a:	8305                	srli	a4,a4,0x1
			radar_adc_out_sum1 += radar_adc_out_sum22;
1000269c:	969a                	add	a3,a3,t1
1000269e:	96aa                	add	a3,a3,a0
			radar_adc_average >>= 1;
100026a0:	c1f8                	sw	a4,68(a1)
			radar_adc_out_sum1 += radar_adc_out_sum22;
100026a2:	96b2                	add	a3,a3,a2
			if (radar_adc_out_sum0 == 32000000)
100026a4:	5dd8                	lw	a4,60(a1)
			radar_adc_out_sum = radar_adc_out_sum1;
100026a6:	c1b0                	sw	a2,64(a1)
			radar_adc_out_sum1 += radar_adc_out_sum22;
100026a8:	d9b4                	sw	a3,112(a1)
			if (radar_adc_out_sum0 == 32000000)
100026aa:	01e855b7          	lui	a1,0x1e85
100026ae:	80058593          	addi	a1,a1,-2048 # 1e84800 <__ROM_SIZE+0x1e44800>
100026b2:	00b71e63          	bne	a4,a1,100026ce <main+0xfcc>
				radar_adc_out_sum0 = radar_adc_out_sum1 + 3000;
100026b6:	6705                	lui	a4,0x1
100026b8:	bb870713          	addi	a4,a4,-1096 # bb8 <__STACK_SIZE+0x8b8>
				if (radar_adc_out_sum0 > 150000)
100026bc:	000255b7          	lui	a1,0x25
				radar_adc_out_sum0 = radar_adc_out_sum1 + 3000;
100026c0:	9736                	add	a4,a4,a3
				if (radar_adc_out_sum0 > 150000)
100026c2:	9f058593          	addi	a1,a1,-1552 # 249f0 <hal_clock.c.088e3e55+0xf46d>
100026c6:	1ce5ec63          	bltu	a1,a4,1000289e <main+0x119c>
					radar_adc_out_sum0 = 40000;
100026ca:	52e4ae23          	sw	a4,1340(s1)
			radar_adc_out_sum20 = radar_adc_out_sum21;
100026ce:	50048593          	addi	a1,s1,1280
			radar_adc_out_sum21 = radar_adc_out_sum22;
100026d2:	d9e8                	sw	a0,116(a1)
			if (sum1_counter == 0)
100026d4:	5804a503          	lw	a0,1408(s1)
			radar_adc_out_sum20 = radar_adc_out_sum21;
100026d8:	0665ae23          	sw	t1,124(a1)
			radar_adc_out_sum22 = radar_adc_out_sum;
100026dc:	ddb0                	sw	a2,120(a1)
			time = 0;
100026de:	56049623          	sh	zero,1388(s1)
			if (sum1_counter == 0)
100026e2:	e511                	bnez	a0,100026ee <main+0xfec>
				max_delta = 1;
100026e4:	4605                	li	a2,1
				sum10 = radar_adc_out_sum1;
100026e6:	58d4a223          	sw	a3,1412(s1)
				max_delta = 1;
100026ea:	58c4a423          	sw	a2,1416(s1)
			if ((sum10 < (radar_adc_out_sum1 + max_delta)) && (radar_adc_out_sum1 < (sum10 + max_delta)))		//新一轮的中频输出radar_adc_out_sum1与之前的噪声sum10相比，是否在噪声范围内，如果在范围内，则进行环境噪声更新逻辑
100026ee:	5884a603          	lw	a2,1416(s1)
100026f2:	5844a583          	lw	a1,1412(s1)
100026f6:	00c68333          	add	t1,a3,a2
100026fa:	1e65f363          	bgeu	a1,t1,100028e0 <main+0x11de>
100026fe:	962e                	add	a2,a2,a1
10002700:	1ec6f063          	bgeu	a3,a2,100028e0 <main+0x11de>
				sum1_counter++;
10002704:	58048593          	addi	a1,s1,1408
				all_sum1 += radar_adc_out_sum1;
10002708:	00c5a303          	lw	t1,12(a1)
				sum1_counter++;
1000270c:	0505                	addi	a0,a0,1
1000270e:	c188                	sw	a0,0(a1)
				all_sum1 += radar_adc_out_sum1;
10002710:	9336                	add	t1,t1,a3
				sum10 = all_sum1 / sum1_counter;
10002712:	02a35633          	divu	a2,t1,a0
				all_sum1 += radar_adc_out_sum1;
10002716:	0065a623          	sw	t1,12(a1)
				if (max_delta > MAX_DELTA1_IIR)
1000271a:	6305                	lui	t1,0x1
1000271c:	fa030313          	addi	t1,t1,-96 # fa0 <__STACK_SIZE+0xca0>
				sum10 = all_sum1 / sum1_counter;
10002720:	c1d0                	sw	a2,4(a1)
				max_delta = sum10 >> 3;
10002722:	00365593          	srli	a1,a2,0x3
				if (max_delta > MAX_DELTA1_IIR)
10002726:	00b37363          	bgeu	t1,a1,1000272c <main+0x102a>
1000272a:	859a                	mv	a1,t1
				if (max_delta < MAX_DELTA0_IIR)
1000272c:	3e800313          	li	t1,1000
10002730:	0065f363          	bgeu	a1,t1,10002736 <main+0x1034>
10002734:	859a                	mv	a1,t1
				max_delta = sum10 >> 3;
10002736:	58b4a423          	sw	a1,1416(s1)
				if (radar_adc_out_sum0 > sum10)
1000273a:	18e67263          	bgeu	a2,a4,100028be <main+0x11bc>
					if ((radar_adc_out_sum > 80000))
1000273e:	6351                	lui	t1,0x14
					radar_adc_out_sum = radar_adc_out_sum0 - sum10;
10002740:	40c705b3          	sub	a1,a4,a2
					if ((radar_adc_out_sum > 80000))
10002744:	88030313          	addi	t1,t1,-1920 # 13880 <driver_wdt.c.30c950ab+0x12a3>
					radar_adc_out_sum = radar_adc_out_sum0 - sum10;
10002748:	54b4a023          	sw	a1,1344(s1)
						sum0_num = 5;
1000274c:	00b335b3          	sltu	a1,t1,a1
10002750:	0015b593          	seqz	a1,a1
10002754:	20000337          	lui	t1,0x20000
10002758:	0595                	addi	a1,a1,5
1000275a:	0c030313          	addi	t1,t1,192 # 200000c0 <adv_tx_buf_ir>
1000275e:	16b32423          	sw	a1,360(t1)
					if ((sum1_counter >= sum0_num))
10002762:	02b56363          	bltu	a0,a1,10002788 <main+0x1086>
						if (sum1_num > 16)
10002766:	13c32303          	lw	t1,316(t1)
1000276a:	4541                	li	a0,16
1000276c:	00657963          	bgeu	a0,t1,1000277e <main+0x107c>
							if (sum0_num <= 5)
10002770:	4515                	li	a0,5
10002772:	12a59a63          	bne	a1,a0,100028a6 <main+0x11a4>
								radar_adc_out_sum0 = sum10;
10002776:	4792                	lw	a5,4(sp)
10002778:	8732                	mv	a4,a2
1000277a:	52c7ae23          	sw	a2,1340(a5)
					sum1_counter = 0;
1000277e:	4792                	lw	a5,4(sp)
10002780:	5807a023          	sw	zero,1408(a5)
					all_sum1 = 0;
10002784:	5807a623          	sw	zero,1420(a5)
			if (radar_adc_out_sum1 > (radar_adc_out_sum0 + th_iir))
10002788:	4484a603          	lw	a2,1096(s1)
1000278c:	9732                	add	a4,a4,a2
1000278e:	00d77663          	bgeu	a4,a3,1000279a <main+0x1098>
				event_send(EVENT_RADAR, 0);
10002792:	4581                	li	a1,0
10002794:	4509                	li	a0,2
10002796:	a29fd0ef          	jal	100001be <event_send>
			radar_adc_out_sum = 0;
1000279a:	5404a023          	sw	zero,1344(s1)
			radar_adc_out_sum1 = 0;
1000279e:	5604a823          	sw	zero,1392(s1)
	rf_private2g4_rx_start(rf_cfg.channel);
100027a2:	4782                	lw	a5,0(sp)
100027a4:	0287d503          	lhu	a0,40(a5)
100027a8:	045010ef          	jal	10003fec <rf_private2g4_rx_start>
100027ac:	2844a403          	lw	s0,644(s1)
    while (q_cnt > 0)
100027b0:	1004c703          	lbu	a4,256(s1)
100027b4:	12071b63          	bnez	a4,100028ea <main+0x11e8>
	if (!myPressStatus.is_send)
100027b8:	3f94c703          	lbu	a4,1017(s1)
100027bc:	eb0d                	bnez	a4,100027ee <main+0x10ec>
		hal_clock_time_run();
100027be:	e33fd0ef          	jal	100005f0 <hal_clock_time_run>
		if ((now_ir_tick - myPressStatus.ir_last_tick >= 200 * 1000) || (myPressStatus.ir_last_tick - myPressStatus.ir_cmd_tick > 800 * 1000)) 
100027c2:	3f04a703          	lw	a4,1008(s1)
100027c6:	3ec4a603          	lw	a2,1004(s1)
100027ca:	2844a583          	lw	a1,644(s1)
100027ce:	000c36b7          	lui	a3,0xc3
100027d2:	40c70633          	sub	a2,a4,a2
100027d6:	8d99                	sub	a1,a1,a4
100027d8:	00031737          	lui	a4,0x31
100027dc:	d3f70713          	addi	a4,a4,-705 # 30d3f <hal_clock.c.088e3e55+0x1b7bc>
100027e0:	50068693          	addi	a3,a3,1280 # c3500 <__ROM_SIZE+0x83500>
100027e4:	12b76463          	bltu	a4,a1,1000290c <main+0x120a>
				myPressStatus.press_statu = IR_KEY_LONG;
100027e8:	4709                	li	a4,2
		if ((now_ir_tick - myPressStatus.ir_last_tick >= 200 * 1000) || (myPressStatus.ir_last_tick - myPressStatus.ir_cmd_tick > 800 * 1000)) 
100027ea:	12c6e463          	bltu	a3,a2,10002912 <main+0x1210>
100027ee:	40000737          	lui	a4,0x40000
100027f2:	56a1                	li	a3,-24
100027f4:	10d70023          	sb	a3,256(a4) # 40000100 <__StackTop+0x1fffc100>
}
100027f8:	cf2ff06f          	j	10001cea <main+0x5e8>
			if ((light_dim_lock == 1) && (tick_time - trg_on_tick_time > PARA_TRG_OFF_SIL_MS * 1000))
100027fc:	3954c683          	lbu	a3,917(s1)
10002800:	4705                	li	a4,1
10002802:	00e69e63          	bne	a3,a4,1000281e <main+0x111c>
10002806:	44c4a683          	lw	a3,1100(s1)
1000280a:	001e8737          	lui	a4,0x1e8
1000280e:	48070713          	addi	a4,a4,1152 # 1e8480 <__ROM_SIZE+0x1a8480>
10002812:	40d406b3          	sub	a3,s0,a3
10002816:	00d77463          	bgeu	a4,a3,1000281e <main+0x111c>
				light_dim_lock = 0;
1000281a:	38048aa3          	sb	zero,917(s1)
			if ((app_param.dim_delay != 0xFFFFFFFF)  && (tick_time - trg_on_tick_time > app_param.dim_delay * 1000))
1000281e:	38c4a703          	lw	a4,908(s1)
10002822:	56fd                	li	a3,-1
10002824:	dad707e3          	beq	a4,a3,100025d2 <main+0xed0>
10002828:	3e800613          	li	a2,1000
1000282c:	02c70733          	mul	a4,a4,a2
10002830:	44c4a683          	lw	a3,1100(s1)
10002834:	40d406b3          	sub	a3,s0,a3
10002838:	d8d77de3          	bgeu	a4,a3,100025d2 <main+0xed0>
			sum1_num = 32;
1000283c:	4782                	lw	a5,0(sp)
1000283e:	02000713          	li	a4,32
	pwm_duty_set(my_light_pwm.pwm_CH, 0);
10002842:	4581                	li	a1,0
10002844:	4511                	li	a0,4
10002846:	12e7ae23          	sw	a4,316(a5)
1000284a:	babfd0ef          	jal	100003f4 <pwm_duty_set>
				light_off_lock = 1;
1000284e:	4705                	li	a4,1
	light_status = LIGHT_STATUS_OFF;
10002850:	3804ac23          	sw	zero,920(s1)
				trg_on_tick_time = tick_time;
10002854:	4484a623          	sw	s0,1100(s1)
				light_off_lock = 1;
10002858:	38e48a23          	sb	a4,916(s1)
1000285c:	bb9d                	j	100025d2 <main+0xed0>
			if ((light_off_lock == 1) && (tick_time - trg_on_tick_time > PARA_TRG_OFF_SIL_MS * 1000))
1000285e:	3944c683          	lbu	a3,916(s1)
10002862:	4705                	li	a4,1
10002864:	d6e697e3          	bne	a3,a4,100025d2 <main+0xed0>
10002868:	44c4a683          	lw	a3,1100(s1)
1000286c:	001e8737          	lui	a4,0x1e8
10002870:	48070713          	addi	a4,a4,1152 # 1e8480 <__ROM_SIZE+0x1a8480>
10002874:	40d406b3          	sub	a3,s0,a3
10002878:	d4d77de3          	bgeu	a4,a3,100025d2 <main+0xed0>
				light_off_lock = 0;
1000287c:	38048a23          	sb	zero,916(s1)
10002880:	bb89                	j	100025d2 <main+0xed0>
			if (tick_time - trg_on_tick_time > FLICKER_PERIODS_MS * 1000)	//记录触发时间
10002882:	44c4a703          	lw	a4,1100(s1)
10002886:	0007a6b7          	lui	a3,0x7a
1000288a:	12068693          	addi	a3,a3,288 # 7a120 <__ROM_SIZE+0x3a120>
1000288e:	40e40733          	sub	a4,s0,a4
10002892:	d4e6f0e3          	bgeu	a3,a4,100025d2 <main+0xed0>
				dev_light_ficker_dim();
10002896:	c5bfd0ef          	jal	100004f0 <dev_light_ficker_dim>
				is_already = 1;
1000289a:	4705                	li	a4,1
1000289c:	b301                	j	1000259c <main+0xe9a>
					radar_adc_out_sum0 = 40000;
1000289e:	6729                	lui	a4,0xa
100028a0:	c4070713          	addi	a4,a4,-960 # 9c40 <driver_clkcal.c.80fa004c+0xfc3>
100028a4:	b51d                	j	100026ca <main+0xfc8>
							} else if (radar_adc_out_sum0 > (sum10 + 4000)) {
100028a6:	6585                	lui	a1,0x1
100028a8:	fa058593          	addi	a1,a1,-96 # fa0 <__STACK_SIZE+0xca0>
100028ac:	95b2                	add	a1,a1,a2
100028ae:	ece5f8e3          	bgeu	a1,a4,1000277e <main+0x107c>
								radar_adc_out_sum0 += sum10;
100028b2:	9732                	add	a4,a4,a2
								radar_adc_out_sum0 /= 2;
100028b4:	8305                	srli	a4,a4,0x1
						radar_adc_out_sum0 /= 2;
100028b6:	4792                	lw	a5,4(sp)
100028b8:	52e7ae23          	sw	a4,1340(a5)
100028bc:	b5c9                	j	1000277e <main+0x107c>
				else if (sum1_counter >= sum1_num)
100028be:	4782                	lw	a5,0(sp)
100028c0:	13c7a583          	lw	a1,316(a5)
100028c4:	ecb562e3          	bltu	a0,a1,10002788 <main+0x1086>
					if (radar_adc_out_sum < 1500000)
100028c8:	0016e5b7          	lui	a1,0x16e
					radar_adc_out_sum = sum10 - radar_adc_out_sum0;
100028cc:	40e60533          	sub	a0,a2,a4
					if (radar_adc_out_sum < 1500000)
100028d0:	35f58593          	addi	a1,a1,863 # 16e35f <__ROM_SIZE+0x12e35f>
100028d4:	eaa5e5e3          	bltu	a1,a0,1000277e <main+0x107c>
						radar_adc_out_sum0 += sum10;
100028d8:	963a                	add	a2,a2,a4
						radar_adc_out_sum0 /= 2;
100028da:	00165713          	srli	a4,a2,0x1
100028de:	bfe1                	j	100028b6 <main+0x11b4>
				sum1_counter = 0;
100028e0:	5804a023          	sw	zero,1408(s1)
				all_sum1 = 0;
100028e4:	5804a623          	sw	zero,1420(s1)
100028e8:	b545                	j	10002788 <main+0x1086>
        if ((now - data_history[q_head].timestamp) > DATA_TTL_MS * 1000)
100028ea:	1014c703          	lbu	a4,257(s1)
100028ee:	070e                	slli	a4,a4,0x3
100028f0:	9726                	add	a4,a4,s1
100028f2:	10472683          	lw	a3,260(a4)
100028f6:	002dc737          	lui	a4,0x2dc
100028fa:	6c070713          	addi	a4,a4,1728 # 2dc6c0 <__ROM_SIZE+0x29c6c0>
100028fe:	40d406b3          	sub	a3,s0,a3
10002902:	ead77be3          	bgeu	a4,a3,100027b8 <main+0x10b6>
            queue_pop_oldest();     // 内部会清掉该条目的去重位
10002906:	fd6fd0ef          	jal	100000dc <queue_pop_oldest>
1000290a:	b55d                	j	100027b0 <main+0x10ae>
				myPressStatus.press_statu = IR_KEY_SHORT;
1000290c:	00c6b733          	sltu	a4,a3,a2
10002910:	0705                	addi	a4,a4,1
			event_send(EVENT_IR, myPressStatus.ir_code);
10002912:	3f44a583          	lw	a1,1012(s1)
10002916:	4505                	li	a0,1
10002918:	3ee48c23          	sb	a4,1016(s1)
1000291c:	8a3fd0ef          	jal	100001be <event_send>
			myPressStatus.is_send = 1;
10002920:	4705                	li	a4,1
10002922:	3ee48ca3          	sb	a4,1017(s1)
10002926:	b5e1                	j	100027ee <main+0x10ec>

10002928 <Default_Handler>:
10002928:	400007b7          	lui	a5,0x40000
1000292c:	0f800713          	li	a4,248
10002930:	10e7a023          	sw	a4,256(a5) # 40000100 <__StackTop+0x1fffc100>
10002934:	a001                	j	10002934 <Default_Handler+0xc>

10002936 <clic_init>:
10002936:	e0800737          	lui	a4,0xe0800
1000293a:	435c                	lw	a5,4(a4)
1000293c:	83d1                	srli	a5,a5,0x14
1000293e:	8bf9                	andi	a5,a5,30
10002940:	00f70023          	sb	a5,0(a4) # e0800000 <__StackTop+0xc07fc000>
10002944:	4701                	li	a4,0
10002946:	e0800537          	lui	a0,0xe0800
1000294a:	6585                	lui	a1,0x1
1000294c:	4685                	li	a3,1
1000294e:	03000613          	li	a2,48
10002952:	00271793          	slli	a5,a4,0x2
10002956:	97aa                	add	a5,a5,a0
10002958:	97ae                	add	a5,a5,a1
1000295a:	00d78023          	sb	a3,0(a5)
1000295e:	000780a3          	sb	zero,1(a5)
10002962:	00d78123          	sb	a3,2(a5)
10002966:	0705                	addi	a4,a4,1
10002968:	fec715e3          	bne	a4,a2,10002952 <clic_init+0x1c>
1000296c:	8082                	ret

1000296e <t1100_rom_init>:
1000296e:	8082                	ret

10002970 <ram_init>:
10002970:	1171                	addi	sp,sp,-4
10002972:	c006                	sw	ra,0(sp)
10002974:	10004737          	lui	a4,0x10004
10002978:	5f070713          	addi	a4,a4,1520 # 100045f0 <__exidx_end>
1000297c:	100047b7          	lui	a5,0x10004
10002980:	5fc78793          	addi	a5,a5,1532 # 100045fc <__copy_table_end__>
10002984:	86ba                	mv	a3,a4
10002986:	853e                	mv	a0,a5
10002988:	04f76563          	bltu	a4,a5,100029d2 <ram_init+0x62>
1000298c:	10004737          	lui	a4,0x10004
10002990:	5fc70713          	addi	a4,a4,1532 # 100045fc <__copy_table_end__>
10002994:	100047b7          	lui	a5,0x10004
10002998:	60478793          	addi	a5,a5,1540 # 10004604 <__etext>
1000299c:	06f77063          	bgeu	a4,a5,100029fc <ram_init+0x8c>
100029a0:	86ba                	mv	a3,a4
100029a2:	100045b7          	lui	a1,0x10004
100029a6:	60358593          	addi	a1,a1,1539 # 10004603 <__copy_table_end__+0x7>
100029aa:	8d99                	sub	a1,a1,a4
100029ac:	99e1                	andi	a1,a1,-8
100029ae:	05a1                	addi	a1,a1,8
100029b0:	95ba                	add	a1,a1,a4
100029b2:	a089                	j	100029f4 <ram_init+0x84>
100029b4:	00279613          	slli	a2,a5,0x2
100029b8:	4298                	lw	a4,0(a3)
100029ba:	9732                	add	a4,a4,a2
100029bc:	430c                	lw	a1,0(a4)
100029be:	42d8                	lw	a4,4(a3)
100029c0:	9732                	add	a4,a4,a2
100029c2:	c30c                	sw	a1,0(a4)
100029c4:	0785                	addi	a5,a5,1
100029c6:	4698                	lw	a4,8(a3)
100029c8:	fee7e6e3          	bltu	a5,a4,100029b4 <ram_init+0x44>
100029cc:	06b1                	addi	a3,a3,12
100029ce:	faa6ffe3          	bgeu	a3,a0,1000298c <ram_init+0x1c>
100029d2:	4698                	lw	a4,8(a3)
100029d4:	4781                	li	a5,0
100029d6:	ff79                	bnez	a4,100029b4 <ram_init+0x44>
100029d8:	bfd5                	j	100029cc <ram_init+0x5c>
100029da:	4298                	lw	a4,0(a3)
100029dc:	00279613          	slli	a2,a5,0x2
100029e0:	9732                	add	a4,a4,a2
100029e2:	00072023          	sw	zero,0(a4)
100029e6:	0785                	addi	a5,a5,1
100029e8:	42d8                	lw	a4,4(a3)
100029ea:	fee7e8e3          	bltu	a5,a4,100029da <ram_init+0x6a>
100029ee:	06a1                	addi	a3,a3,8
100029f0:	00b68663          	beq	a3,a1,100029fc <ram_init+0x8c>
100029f4:	42d8                	lw	a4,4(a3)
100029f6:	4781                	li	a5,0
100029f8:	f36d                	bnez	a4,100029da <ram_init+0x6a>
100029fa:	bfd5                	j	100029ee <ram_init+0x7e>
100029fc:	3f8d                	jal	1000296e <t1100_rom_init>
100029fe:	4082                	lw	ra,0(sp)
10002a00:	0111                	addi	sp,sp,4
10002a02:	8082                	ret

10002a04 <sys_entry>:
10002a04:	400007b7          	lui	a5,0x40000
10002a08:	4398                	lw	a4,0(a5)
10002a0a:	6785                	lui	a5,0x1
10002a0c:	10178793          	addi	a5,a5,257 # 1101 <__STACK_SIZE+0xe01>
10002a10:	00f70363          	beq	a4,a5,10002a16 <sys_entry+0x12>
10002a14:	8082                	ret
10002a16:	1141                	addi	sp,sp,-16
10002a18:	c606                	sw	ra,12(sp)
10002a1a:	c422                	sw	s0,8(sp)
10002a1c:	c226                	sw	s1,4(sp)
10002a1e:	3f89                	jal	10002970 <ram_init>
10002a20:	3f19                	jal	10002936 <clic_init>
10002a22:	40080437          	lui	s0,0x40080
10002a26:	4785                	li	a5,1
10002a28:	c83c                	sw	a5,80(s0)
10002a2a:	42000737          	lui	a4,0x42000
10002a2e:	6785                	lui	a5,0x1
10002a30:	70178793          	addi	a5,a5,1793 # 1701 <__STACK_SIZE+0x1401>
10002a34:	10f72023          	sw	a5,256(a4) # 42000100 <__StackTop+0x21ffc100>
10002a38:	2059                	jal	10002abe <otp_load_cfg>
10002a3a:	2195                	jal	10002e9e <otp_apply_cfg>
10002a3c:	52d000ef          	jal	10003768 <PMU_OnChip_Init>
10002a40:	400004b7          	lui	s1,0x40000
10002a44:	50dc                	lw	a5,36(s1)
10002a46:	001007b7          	lui	a5,0x100
10002a4a:	40078793          	addi	a5,a5,1024 # 100400 <__ROM_SIZE+0xc0400>
10002a4e:	d0dc                	sw	a5,36(s1)
10002a50:	42002737          	lui	a4,0x42002
10002a54:	431c                	lw	a5,0(a4)
10002a56:	9bf5                	andi	a5,a5,-3
10002a58:	c31c                	sw	a5,0(a4)
10002a5a:	11042783          	lw	a5,272(s0) # 40080110 <__StackTop+0x2007c110>
10002a5e:	6721                	lui	a4,0x8
10002a60:	80070713          	addi	a4,a4,-2048 # 7800 <dev_light.c.7b5a460a+0x2ad>
10002a64:	8fd9                	or	a5,a5,a4
10002a66:	10f42823          	sw	a5,272(s0)
10002a6a:	00fcd537          	lui	a0,0xfcd
10002a6e:	bff50513          	addi	a0,a0,-1025 # fccbff <__ROM_SIZE+0xf8cbff>
10002a72:	0fffe097          	auipc	ra,0xfffe
10002a76:	19a080e7          	jalr	410(ra) # 20000c0c <poweron_unused_gpio_mask_parse_and_set>
10002a7a:	12044783          	lbu	a5,288(s0)
10002a7e:	0047e793          	ori	a5,a5,4
10002a82:	12f40023          	sb	a5,288(s0)
10002a86:	40000793          	li	a5,1024
10002a8a:	c49c                	sw	a5,8(s1)
10002a8c:	c002                	sw	zero,0(sp)
10002a8e:	4702                	lw	a4,0(sp)
10002a90:	47a5                	li	a5,9
10002a92:	00e7c963          	blt	a5,a4,10002aa4 <sys_entry+0xa0>
10002a96:	873e                	mv	a4,a5
10002a98:	4782                	lw	a5,0(sp)
10002a9a:	0785                	addi	a5,a5,1
10002a9c:	c03e                	sw	a5,0(sp)
10002a9e:	4782                	lw	a5,0(sp)
10002aa0:	fef75ce3          	bge	a4,a5,10002a98 <sys_entry+0x94>
10002aa4:	400007b7          	lui	a5,0x40000
10002aa8:	0007a423          	sw	zero,8(a5) # 40000008 <__StackTop+0x1fffc008>
10002aac:	300467f3          	csrrsi	a5,mstatus,8
10002ab0:	c53fe0ef          	jal	10001702 <main>
10002ab4:	40b2                	lw	ra,12(sp)
10002ab6:	4422                	lw	s0,8(sp)
10002ab8:	4492                	lw	s1,4(sp)
10002aba:	0141                	addi	sp,sp,16
10002abc:	8082                	ret

10002abe <otp_load_cfg>:
10002abe:	1f8046b7          	lui	a3,0x1f804
10002ac2:	f3068713          	addi	a4,a3,-208 # 1f803f30 <__etext+0xf7ff92c>
10002ac6:	200027b7          	lui	a5,0x20002
10002aca:	e5078793          	addi	a5,a5,-432 # 20001e50 <g_otp_cfg>
10002ace:	f7868693          	addi	a3,a3,-136
10002ad2:	00072383          	lw	t2,0(a4)
10002ad6:	00472283          	lw	t0,4(a4)
10002ada:	00872303          	lw	t1,8(a4)
10002ade:	4748                	lw	a0,12(a4)
10002ae0:	4b0c                	lw	a1,16(a4)
10002ae2:	4b50                	lw	a2,20(a4)
10002ae4:	0077a023          	sw	t2,0(a5)
10002ae8:	0057a223          	sw	t0,4(a5)
10002aec:	0067a423          	sw	t1,8(a5)
10002af0:	c7c8                	sw	a0,12(a5)
10002af2:	cb8c                	sw	a1,16(a5)
10002af4:	cbd0                	sw	a2,20(a5)
10002af6:	0761                	addi	a4,a4,24
10002af8:	07e1                	addi	a5,a5,24
10002afa:	fcd71ce3          	bne	a4,a3,10002ad2 <otp_load_cfg+0x14>
10002afe:	200027b7          	lui	a5,0x20002
10002b02:	e507c703          	lbu	a4,-432(a5) # 20001e50 <g_otp_cfg>
10002b06:	0ff00793          	li	a5,255
10002b0a:	00f71d63          	bne	a4,a5,10002b24 <otp_load_cfg+0x66>
10002b0e:	20002737          	lui	a4,0x20002
10002b12:	e5070713          	addi	a4,a4,-432 # 20001e50 <g_otp_cfg>
10002b16:	00074783          	lbu	a5,0(a4)
10002b1a:	9bc1                	andi	a5,a5,-16
10002b1c:	00a7e793          	ori	a5,a5,10
10002b20:	00f70023          	sb	a5,0(a4)
10002b24:	200027b7          	lui	a5,0x20002
10002b28:	e527c703          	lbu	a4,-430(a5) # 20001e52 <g_otp_cfg+0x2>
10002b2c:	0ff00793          	li	a5,255
10002b30:	10f70f63          	beq	a4,a5,10002c4e <otp_load_cfg+0x190>
10002b34:	200027b7          	lui	a5,0x20002
10002b38:	e547d703          	lhu	a4,-428(a5) # 20001e54 <g_otp_cfg+0x4>
10002b3c:	67c1                	lui	a5,0x10
10002b3e:	17fd                	addi	a5,a5,-1 # ffff <driver_timer.c.91026fd2+0x1661>
10002b40:	12f70363          	beq	a4,a5,10002c66 <otp_load_cfg+0x1a8>
10002b44:	200027b7          	lui	a5,0x20002
10002b48:	e567d703          	lhu	a4,-426(a5) # 20001e56 <g_otp_cfg+0x6>
10002b4c:	67c1                	lui	a5,0x10
10002b4e:	17fd                	addi	a5,a5,-1 # ffff <driver_timer.c.91026fd2+0x1661>
10002b50:	12f70263          	beq	a4,a5,10002c74 <otp_load_cfg+0x1b6>
10002b54:	200027b7          	lui	a5,0x20002
10002b58:	e587d703          	lhu	a4,-424(a5) # 20001e58 <g_otp_cfg+0x8>
10002b5c:	67c1                	lui	a5,0x10
10002b5e:	17fd                	addi	a5,a5,-1 # ffff <driver_timer.c.91026fd2+0x1661>
10002b60:	12f70163          	beq	a4,a5,10002c82 <otp_load_cfg+0x1c4>
10002b64:	200027b7          	lui	a5,0x20002
10002b68:	e5c7a703          	lw	a4,-420(a5) # 20001e5c <g_otp_cfg+0xc>
10002b6c:	57fd                	li	a5,-1
10002b6e:	12f70763          	beq	a4,a5,10002c9c <otp_load_cfg+0x1de>
10002b72:	200027b7          	lui	a5,0x20002
10002b76:	e607a703          	lw	a4,-416(a5) # 20001e60 <g_otp_cfg+0x10>
10002b7a:	57fd                	li	a5,-1
10002b7c:	14f70263          	beq	a4,a5,10002cc0 <otp_load_cfg+0x202>
10002b80:	200027b7          	lui	a5,0x20002
10002b84:	e647a703          	lw	a4,-412(a5) # 20001e64 <g_otp_cfg+0x14>
10002b88:	57fd                	li	a5,-1
10002b8a:	14f70d63          	beq	a4,a5,10002ce4 <otp_load_cfg+0x226>
10002b8e:	200027b7          	lui	a5,0x20002
10002b92:	e687a703          	lw	a4,-408(a5) # 20001e68 <g_otp_cfg+0x18>
10002b96:	57fd                	li	a5,-1
10002b98:	16f70863          	beq	a4,a5,10002d08 <otp_load_cfg+0x24a>
10002b9c:	200027b7          	lui	a5,0x20002
10002ba0:	e6c7a703          	lw	a4,-404(a5) # 20001e6c <g_otp_cfg+0x1c>
10002ba4:	57fd                	li	a5,-1
10002ba6:	18f70363          	beq	a4,a5,10002d2c <otp_load_cfg+0x26e>
10002baa:	200027b7          	lui	a5,0x20002
10002bae:	e707a703          	lw	a4,-400(a5) # 20001e70 <g_otp_cfg+0x20>
10002bb2:	57fd                	li	a5,-1
10002bb4:	18f70e63          	beq	a4,a5,10002d50 <otp_load_cfg+0x292>
10002bb8:	200027b7          	lui	a5,0x20002
10002bbc:	e747a703          	lw	a4,-396(a5) # 20001e74 <g_otp_cfg+0x24>
10002bc0:	57fd                	li	a5,-1
10002bc2:	1af70963          	beq	a4,a5,10002d74 <otp_load_cfg+0x2b6>
10002bc6:	200027b7          	lui	a5,0x20002
10002bca:	e787a703          	lw	a4,-392(a5) # 20001e78 <g_otp_cfg+0x28>
10002bce:	57fd                	li	a5,-1
10002bd0:	1cf70663          	beq	a4,a5,10002d9c <otp_load_cfg+0x2de>
10002bd4:	200027b7          	lui	a5,0x20002
10002bd8:	e7c7d703          	lhu	a4,-388(a5) # 20001e7c <g_otp_cfg+0x2c>
10002bdc:	67c1                	lui	a5,0x10
10002bde:	17fd                	addi	a5,a5,-1 # ffff <driver_timer.c.91026fd2+0x1661>
10002be0:	1ef70063          	beq	a4,a5,10002dc0 <otp_load_cfg+0x302>
10002be4:	200027b7          	lui	a5,0x20002
10002be8:	e807d703          	lhu	a4,-384(a5) # 20001e80 <g_otp_cfg+0x30>
10002bec:	67c1                	lui	a5,0x10
10002bee:	17fd                	addi	a5,a5,-1 # ffff <driver_timer.c.91026fd2+0x1661>
10002bf0:	1ef70363          	beq	a4,a5,10002dd6 <otp_load_cfg+0x318>
10002bf4:	200027b7          	lui	a5,0x20002
10002bf8:	e827d703          	lhu	a4,-382(a5) # 20001e82 <g_otp_cfg+0x32>
10002bfc:	67c1                	lui	a5,0x10
10002bfe:	17fd                	addi	a5,a5,-1 # ffff <driver_timer.c.91026fd2+0x1661>
10002c00:	1ef70663          	beq	a4,a5,10002dec <otp_load_cfg+0x32e>
10002c04:	200027b7          	lui	a5,0x20002
10002c08:	e847d703          	lhu	a4,-380(a5) # 20001e84 <g_otp_cfg+0x34>
10002c0c:	67c1                	lui	a5,0x10
10002c0e:	17fd                	addi	a5,a5,-1 # ffff <driver_timer.c.91026fd2+0x1661>
10002c10:	1ef70963          	beq	a4,a5,10002e02 <otp_load_cfg+0x344>
10002c14:	200027b7          	lui	a5,0x20002
10002c18:	e887a703          	lw	a4,-376(a5) # 20001e88 <g_otp_cfg+0x38>
10002c1c:	57fd                	li	a5,-1
10002c1e:	1ef70f63          	beq	a4,a5,10002e1c <otp_load_cfg+0x35e>
10002c22:	200027b7          	lui	a5,0x20002
10002c26:	e8c7a703          	lw	a4,-372(a5) # 20001e8c <g_otp_cfg+0x3c>
10002c2a:	57fd                	li	a5,-1
10002c2c:	20f70463          	beq	a4,a5,10002e34 <otp_load_cfg+0x376>
10002c30:	200027b7          	lui	a5,0x20002
10002c34:	e907a703          	lw	a4,-368(a5) # 20001e90 <g_otp_cfg+0x40>
10002c38:	57fd                	li	a5,-1
10002c3a:	20f70c63          	beq	a4,a5,10002e52 <otp_load_cfg+0x394>
10002c3e:	200027b7          	lui	a5,0x20002
10002c42:	e947a703          	lw	a4,-364(a5) # 20001e94 <g_otp_cfg+0x44>
10002c46:	57fd                	li	a5,-1
10002c48:	22f70963          	beq	a4,a5,10002e7a <otp_load_cfg+0x3bc>
10002c4c:	8082                	ret
10002c4e:	20002737          	lui	a4,0x20002
10002c52:	e5070713          	addi	a4,a4,-432 # 20001e50 <g_otp_cfg>
10002c56:	00274783          	lbu	a5,2(a4)
10002c5a:	9bc1                	andi	a5,a5,-16
10002c5c:	0037e793          	ori	a5,a5,3
10002c60:	00f70123          	sb	a5,2(a4)
10002c64:	bdc1                	j	10002b34 <otp_load_cfg+0x76>
10002c66:	200027b7          	lui	a5,0x20002
10002c6a:	f8d00713          	li	a4,-115
10002c6e:	e4e78a23          	sb	a4,-428(a5) # 20001e54 <g_otp_cfg+0x4>
10002c72:	bdc9                	j	10002b44 <otp_load_cfg+0x86>
10002c74:	200027b7          	lui	a5,0x20002
10002c78:	fb700713          	li	a4,-73
10002c7c:	e4e78b23          	sb	a4,-426(a5) # 20001e56 <g_otp_cfg+0x6>
10002c80:	bdd1                	j	10002b54 <otp_load_cfg+0x96>
10002c82:	20002737          	lui	a4,0x20002
10002c86:	e5070713          	addi	a4,a4,-432 # 20001e50 <g_otp_cfg>
10002c8a:	00875783          	lhu	a5,8(a4)
10002c8e:	c007f793          	andi	a5,a5,-1024
10002c92:	1407e793          	ori	a5,a5,320
10002c96:	00f71423          	sh	a5,8(a4)
10002c9a:	b5e9                	j	10002b64 <otp_load_cfg+0xa6>
10002c9c:	20002737          	lui	a4,0x20002
10002ca0:	e5070713          	addi	a4,a4,-432 # 20001e50 <g_otp_cfg>
10002ca4:	475c                	lw	a5,12(a4)
10002ca6:	76fd                	lui	a3,0xfffff
10002ca8:	8ff5                	and	a5,a5,a3
10002caa:	2587e793          	ori	a5,a5,600
10002cae:	fc0106b7          	lui	a3,0xfc010
10002cb2:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10002cb4:	8ff5                	and	a5,a5,a3
10002cb6:	02ab06b7          	lui	a3,0x2ab0
10002cba:	8fd5                	or	a5,a5,a3
10002cbc:	c75c                	sw	a5,12(a4)
10002cbe:	bd55                	j	10002b72 <otp_load_cfg+0xb4>
10002cc0:	20002737          	lui	a4,0x20002
10002cc4:	e5070713          	addi	a4,a4,-432 # 20001e50 <g_otp_cfg>
10002cc8:	4b1c                	lw	a5,16(a4)
10002cca:	76fd                	lui	a3,0xfffff
10002ccc:	8ff5                	and	a5,a5,a3
10002cce:	0c87e793          	ori	a5,a5,200
10002cd2:	fc0106b7          	lui	a3,0xfc010
10002cd6:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10002cd8:	8ff5                	and	a5,a5,a3
10002cda:	00e406b7          	lui	a3,0xe40
10002cde:	8fd5                	or	a5,a5,a3
10002ce0:	cb1c                	sw	a5,16(a4)
10002ce2:	bd79                	j	10002b80 <otp_load_cfg+0xc2>
10002ce4:	20002737          	lui	a4,0x20002
10002ce8:	e5070713          	addi	a4,a4,-432 # 20001e50 <g_otp_cfg>
10002cec:	4b5c                	lw	a5,20(a4)
10002cee:	76fd                	lui	a3,0xfffff
10002cf0:	8ff5                	and	a5,a5,a3
10002cf2:	4b07e793          	ori	a5,a5,1200
10002cf6:	fc0106b7          	lui	a3,0xfc010
10002cfa:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10002cfc:	8ff5                	and	a5,a5,a3
10002cfe:	02ab06b7          	lui	a3,0x2ab0
10002d02:	8fd5                	or	a5,a5,a3
10002d04:	cb5c                	sw	a5,20(a4)
10002d06:	b561                	j	10002b8e <otp_load_cfg+0xd0>
10002d08:	20002737          	lui	a4,0x20002
10002d0c:	e5070713          	addi	a4,a4,-432 # 20001e50 <g_otp_cfg>
10002d10:	4f1c                	lw	a5,24(a4)
10002d12:	76fd                	lui	a3,0xfffff
10002d14:	8ff5                	and	a5,a5,a3
10002d16:	1907e793          	ori	a5,a5,400
10002d1a:	fc0106b7          	lui	a3,0xfc010
10002d1e:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10002d20:	8ff5                	and	a5,a5,a3
10002d22:	00e406b7          	lui	a3,0xe40
10002d26:	8fd5                	or	a5,a5,a3
10002d28:	cf1c                	sw	a5,24(a4)
10002d2a:	bd8d                	j	10002b9c <otp_load_cfg+0xde>
10002d2c:	20002737          	lui	a4,0x20002
10002d30:	e5070713          	addi	a4,a4,-432 # 20001e50 <g_otp_cfg>
10002d34:	4f5c                	lw	a5,28(a4)
10002d36:	76fd                	lui	a3,0xfffff
10002d38:	8ff5                	and	a5,a5,a3
10002d3a:	7087e793          	ori	a5,a5,1800
10002d3e:	fc0106b7          	lui	a3,0xfc010
10002d42:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10002d44:	8ff5                	and	a5,a5,a3
10002d46:	02ab06b7          	lui	a3,0x2ab0
10002d4a:	8fd5                	or	a5,a5,a3
10002d4c:	cf5c                	sw	a5,28(a4)
10002d4e:	bdb1                	j	10002baa <otp_load_cfg+0xec>
10002d50:	20002737          	lui	a4,0x20002
10002d54:	e5070713          	addi	a4,a4,-432 # 20001e50 <g_otp_cfg>
10002d58:	531c                	lw	a5,32(a4)
10002d5a:	76fd                	lui	a3,0xfffff
10002d5c:	8ff5                	and	a5,a5,a3
10002d5e:	2587e793          	ori	a5,a5,600
10002d62:	fc0106b7          	lui	a3,0xfc010
10002d66:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10002d68:	8ff5                	and	a5,a5,a3
10002d6a:	00e406b7          	lui	a3,0xe40
10002d6e:	8fd5                	or	a5,a5,a3
10002d70:	d31c                	sw	a5,32(a4)
10002d72:	b599                	j	10002bb8 <otp_load_cfg+0xfa>
10002d74:	20002737          	lui	a4,0x20002
10002d78:	e5070713          	addi	a4,a4,-432 # 20001e50 <g_otp_cfg>
10002d7c:	535c                	lw	a5,36(a4)
10002d7e:	76fd                	lui	a3,0xfffff
10002d80:	8ff5                	and	a5,a5,a3
10002d82:	6685                	lui	a3,0x1
10002d84:	96068693          	addi	a3,a3,-1696 # 960 <__STACK_SIZE+0x660>
10002d88:	8fd5                	or	a5,a5,a3
10002d8a:	fc0106b7          	lui	a3,0xfc010
10002d8e:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10002d90:	8ff5                	and	a5,a5,a3
10002d92:	02ab06b7          	lui	a3,0x2ab0
10002d96:	8fd5                	or	a5,a5,a3
10002d98:	d35c                	sw	a5,36(a4)
10002d9a:	b535                	j	10002bc6 <otp_load_cfg+0x108>
10002d9c:	20002737          	lui	a4,0x20002
10002da0:	e5070713          	addi	a4,a4,-432 # 20001e50 <g_otp_cfg>
10002da4:	571c                	lw	a5,40(a4)
10002da6:	76fd                	lui	a3,0xfffff
10002da8:	8ff5                	and	a5,a5,a3
10002daa:	3207e793          	ori	a5,a5,800
10002dae:	fc0106b7          	lui	a3,0xfc010
10002db2:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10002db4:	8ff5                	and	a5,a5,a3
10002db6:	00e406b7          	lui	a3,0xe40
10002dba:	8fd5                	or	a5,a5,a3
10002dbc:	d71c                	sw	a5,40(a4)
10002dbe:	bd19                	j	10002bd4 <otp_load_cfg+0x116>
10002dc0:	200027b7          	lui	a5,0x20002
10002dc4:	e5078793          	addi	a5,a5,-432 # 20001e50 <g_otp_cfg>
10002dc8:	02c7d703          	lhu	a4,44(a5)
10002dcc:	3ff76713          	ori	a4,a4,1023
10002dd0:	02e79623          	sh	a4,44(a5)
10002dd4:	bd01                	j	10002be4 <otp_load_cfg+0x126>
10002dd6:	200027b7          	lui	a5,0x20002
10002dda:	e5078793          	addi	a5,a5,-432 # 20001e50 <g_otp_cfg>
10002dde:	0307d703          	lhu	a4,48(a5)
10002de2:	76fd                	lui	a3,0xfffff
10002de4:	8f75                	and	a4,a4,a3
10002de6:	02e79823          	sh	a4,48(a5)
10002dea:	b529                	j	10002bf4 <otp_load_cfg+0x136>
10002dec:	200027b7          	lui	a5,0x20002
10002df0:	e5078793          	addi	a5,a5,-432 # 20001e50 <g_otp_cfg>
10002df4:	0327d703          	lhu	a4,50(a5)
10002df8:	76fd                	lui	a3,0xfffff
10002dfa:	8f75                	and	a4,a4,a3
10002dfc:	02e79923          	sh	a4,50(a5)
10002e00:	b511                	j	10002c04 <otp_load_cfg+0x146>
10002e02:	20002737          	lui	a4,0x20002
10002e06:	e5070713          	addi	a4,a4,-432 # 20001e50 <g_otp_cfg>
10002e0a:	03475783          	lhu	a5,52(a4)
10002e0e:	76fd                	lui	a3,0xfffff
10002e10:	8ff5                	and	a5,a5,a3
10002e12:	40c7e793          	ori	a5,a5,1036
10002e16:	02f71a23          	sh	a5,52(a4)
10002e1a:	bbed                	j	10002c14 <otp_load_cfg+0x156>
10002e1c:	20002737          	lui	a4,0x20002
10002e20:	e5070713          	addi	a4,a4,-432 # 20001e50 <g_otp_cfg>
10002e24:	5f1c                	lw	a5,56(a4)
10002e26:	800006b7          	lui	a3,0x80000
10002e2a:	8ff5                	and	a5,a5,a3
10002e2c:	0357e793          	ori	a5,a5,53
10002e30:	df1c                	sw	a5,56(a4)
10002e32:	bbc5                	j	10002c22 <otp_load_cfg+0x164>
10002e34:	20002737          	lui	a4,0x20002
10002e38:	e5070713          	addi	a4,a4,-432 # 20001e50 <g_otp_cfg>
10002e3c:	5f5c                	lw	a5,60(a4)
10002e3e:	800006b7          	lui	a3,0x80000
10002e42:	8ff5                	and	a5,a5,a3
10002e44:	0003b6b7          	lui	a3,0x3b
10002e48:	98068693          	addi	a3,a3,-1664 # 3a980 <hal_clock.c.088e3e55+0x253fd>
10002e4c:	8fd5                	or	a5,a5,a3
10002e4e:	df5c                	sw	a5,60(a4)
10002e50:	b3c5                	j	10002c30 <otp_load_cfg+0x172>
10002e52:	20002737          	lui	a4,0x20002
10002e56:	e5070713          	addi	a4,a4,-432 # 20001e50 <g_otp_cfg>
10002e5a:	433c                	lw	a5,64(a4)
10002e5c:	76fd                	lui	a3,0xfffff
10002e5e:	8ff5                	and	a5,a5,a3
10002e60:	6685                	lui	a3,0x1
10002e62:	bb868693          	addi	a3,a3,-1096 # bb8 <__STACK_SIZE+0x8b8>
10002e66:	8fd5                	or	a5,a5,a3
10002e68:	fc0106b7          	lui	a3,0xfc010
10002e6c:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10002e6e:	8ff5                	and	a5,a5,a3
10002e70:	035506b7          	lui	a3,0x3550
10002e74:	8fd5                	or	a5,a5,a3
10002e76:	c33c                	sw	a5,64(a4)
10002e78:	b3d9                	j	10002c3e <otp_load_cfg+0x180>
10002e7a:	20002737          	lui	a4,0x20002
10002e7e:	e5070713          	addi	a4,a4,-432 # 20001e50 <g_otp_cfg>
10002e82:	437c                	lw	a5,68(a4)
10002e84:	76fd                	lui	a3,0xfffff
10002e86:	8ff5                	and	a5,a5,a3
10002e88:	7d07e793          	ori	a5,a5,2000
10002e8c:	fc0106b7          	lui	a3,0xfc010
10002e90:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10002e92:	8ff5                	and	a5,a5,a3
10002e94:	023906b7          	lui	a3,0x2390
10002e98:	8fd5                	or	a5,a5,a3
10002e9a:	c37c                	sw	a5,68(a4)
10002e9c:	8082                	ret

10002e9e <otp_apply_cfg>:
10002e9e:	400807b7          	lui	a5,0x40080
10002ea2:	1047a603          	lw	a2,260(a5) # 40080104 <__StackTop+0x2007c104>
10002ea6:	fffc4737          	lui	a4,0xfffc4
10002eaa:	177d                	addi	a4,a4,-1 # fffc3fff <__StackTop+0xdffbffff>
10002eac:	8e79                	and	a2,a2,a4
10002eae:	20002737          	lui	a4,0x20002
10002eb2:	e5070713          	addi	a4,a4,-432 # 20001e50 <g_otp_cfg>
10002eb6:	00275683          	lhu	a3,2(a4)
10002eba:	8abd                	andi	a3,a3,15
10002ebc:	06ba                	slli	a3,a3,0xe
10002ebe:	8ed1                	or	a3,a3,a2
10002ec0:	10d7a223          	sw	a3,260(a5)
10002ec4:	1087a603          	lw	a2,264(a5)
10002ec8:	76c1                	lui	a3,0xffff0
10002eca:	0ff68693          	addi	a3,a3,255 # ffff00ff <__StackTop+0xdffec0ff>
10002ece:	8e75                	and	a2,a2,a3
10002ed0:	00474683          	lbu	a3,4(a4)
10002ed4:	06a2                	slli	a3,a3,0x8
10002ed6:	8ed1                	or	a3,a3,a2
10002ed8:	10d7a423          	sw	a3,264(a5)
10002edc:	10c7a603          	lw	a2,268(a5)
10002ee0:	76e1                	lui	a3,0xffff8
10002ee2:	07f68693          	addi	a3,a3,127 # ffff807f <__StackTop+0xdfff407f>
10002ee6:	8e75                	and	a2,a2,a3
10002ee8:	00674683          	lbu	a3,6(a4)
10002eec:	069e                	slli	a3,a3,0x7
10002eee:	8ed1                	or	a3,a3,a2
10002ef0:	10d7a623          	sw	a3,268(a5)
10002ef4:	1107a603          	lw	a2,272(a5)
10002ef8:	ff0406b7          	lui	a3,0xff040
10002efc:	16fd                	addi	a3,a3,-1 # ff03ffff <__StackTop+0xdf03bfff>
10002efe:	8e75                	and	a2,a2,a3
10002f00:	5f14                	lw	a3,56(a4)
10002f02:	06ca                	slli	a3,a3,0x12
10002f04:	8ed1                	or	a3,a3,a2
10002f06:	10d7a823          	sw	a3,272(a5)
10002f0a:	42002637          	lui	a2,0x42002
10002f0e:	4614                	lw	a3,8(a2)
10002f10:	880007b7          	lui	a5,0x88000
10002f14:	17fd                	addi	a5,a5,-1 # 87ffffff <__StackTop+0x67ffbfff>
10002f16:	8efd                	and	a3,a3,a5
10002f18:	431c                	lw	a5,0(a4)
10002f1a:	8bbd                	andi	a5,a5,15
10002f1c:	07ee                	slli	a5,a5,0x1b
10002f1e:	8fd5                	or	a5,a5,a3
10002f20:	c61c                	sw	a5,8(a2)
10002f22:	8082                	ret

10002f24 <cal_autolen_pkt_desc_offset>:
10002f24:	200027b7          	lui	a5,0x20002
10002f28:	e8078c23          	sb	zero,-360(a5) # 20001e98 <autolen_pkt_desc_offset>
10002f2c:	200027b7          	lui	a5,0x20002
10002f30:	ebc7c783          	lbu	a5,-324(a5) # 20001ebc <rf_2g4_mgr+0x1c>
10002f34:	cf9d                	beqz	a5,10002f72 <cal_autolen_pkt_desc_offset+0x4e>
10002f36:	200027b7          	lui	a5,0x20002
10002f3a:	ebd7c783          	lbu	a5,-323(a5) # 20001ebd <rf_2g4_mgr+0x1d>
10002f3e:	c791                	beqz	a5,10002f4a <cal_autolen_pkt_desc_offset+0x26>
10002f40:	200027b7          	lui	a5,0x20002
10002f44:	4705                	li	a4,1
10002f46:	e8e78c23          	sb	a4,-360(a5) # 20001e98 <autolen_pkt_desc_offset>
10002f4a:	200027b7          	lui	a5,0x20002
10002f4e:	e9878793          	addi	a5,a5,-360 # 20001e98 <autolen_pkt_desc_offset>
10002f52:	0007c703          	lbu	a4,0(a5)
10002f56:	00170693          	addi	a3,a4,1
10002f5a:	00d78023          	sb	a3,0(a5)
10002f5e:	200027b7          	lui	a5,0x20002
10002f62:	ebf7c783          	lbu	a5,-321(a5) # 20001ebf <rf_2g4_mgr+0x1f>
10002f66:	c791                	beqz	a5,10002f72 <cal_autolen_pkt_desc_offset+0x4e>
10002f68:	0709                	addi	a4,a4,2
10002f6a:	200027b7          	lui	a5,0x20002
10002f6e:	e8e78c23          	sb	a4,-360(a5) # 20001e98 <autolen_pkt_desc_offset>
10002f72:	8082                	ret

10002f74 <RF_2G4_DescInit_Mode>:
10002f74:	200027b7          	lui	a5,0x20002
10002f78:	f2e7c703          	lbu	a4,-210(a5) # 20001f2e <rf_2g4_thld+0x2>
10002f7c:	200027b7          	lui	a5,0x20002
10002f80:	f8478793          	addi	a5,a5,-124 # 20001f84 <rf_common_desc_modem_rx>
10002f84:	08f50c63          	beq	a0,a5,1000301c <RF_2G4_DescInit_Mode+0xa8>
10002f88:	420026b7          	lui	a3,0x42002
10002f8c:	0c06a783          	lw	a5,192(a3) # 420020c0 <__StackTop+0x21ffe0c0>
10002f90:	07f7f793          	andi	a5,a5,127
10002f94:	0cf6a023          	sw	a5,192(a3)
10002f98:	200027b7          	lui	a5,0x20002
10002f9c:	ea27c783          	lbu	a5,-350(a5) # 20001ea2 <rf_2g4_mgr+0x2>
10002fa0:	46c5                	li	a3,17
10002fa2:	cf95                	beqz	a5,10002fde <RF_2G4_DescInit_Mode+0x6a>
10002fa4:	4605                	li	a2,1
10002fa6:	04c78463          	beq	a5,a2,10002fee <RF_2G4_DescInit_Mode+0x7a>
10002faa:	08000793          	li	a5,128
10002fae:	42001637          	lui	a2,0x42001
10002fb2:	00460593          	addi	a1,a2,4 # 42001004 <__StackTop+0x21ffd004>
10002fb6:	c10c                	sw	a1,0(a0)
10002fb8:	06c2                	slli	a3,a3,0x10
10002fba:	6589                	lui	a1,0x2
10002fbc:	8ecd                	or	a3,a3,a1
10002fbe:	c154                	sw	a3,4(a0)
10002fc0:	08c60693          	addi	a3,a2,140
10002fc4:	c514                	sw	a3,8(a0)
10002fc6:	0742                	slli	a4,a4,0x10
10002fc8:	8f4d                	or	a4,a4,a1
10002fca:	c558                	sw	a4,12(a0)
10002fcc:	05060613          	addi	a2,a2,80
10002fd0:	c910                	sw	a2,16(a0)
10002fd2:	07c2                	slli	a5,a5,0x10
10002fd4:	8fcd                	or	a5,a5,a1
10002fd6:	0087e793          	ori	a5,a5,8
10002fda:	c95c                	sw	a5,20(a0)
10002fdc:	8082                	ret
10002fde:	46c5                	li	a3,17
10002fe0:	200027b7          	lui	a5,0x20002
10002fe4:	f2c7c703          	lbu	a4,-212(a5) # 20001f2c <rf_2g4_thld>
10002fe8:	08000793          	li	a5,128
10002fec:	b7c9                	j	10002fae <RF_2G4_DescInit_Mode+0x3a>
10002fee:	420026b7          	lui	a3,0x42002
10002ff2:	0c06a703          	lw	a4,192(a3) # 420020c0 <__StackTop+0x21ffe0c0>
10002ff6:	08076713          	ori	a4,a4,128
10002ffa:	0ce6a023          	sw	a4,192(a3)
10002ffe:	20002737          	lui	a4,0x20002
10003002:	f8470713          	addi	a4,a4,-124 # 20001f84 <rf_common_desc_modem_rx>
10003006:	468d                	li	a3,3
10003008:	00e50363          	beq	a0,a4,1000300e <RF_2G4_DescInit_Mode+0x9a>
1000300c:	86be                	mv	a3,a5
1000300e:	200027b7          	lui	a5,0x20002
10003012:	f2d7c703          	lbu	a4,-211(a5) # 20001f2d <rf_2g4_thld+0x1>
10003016:	08400793          	li	a5,132
1000301a:	bf51                	j	10002fae <RF_2G4_DescInit_Mode+0x3a>
1000301c:	420026b7          	lui	a3,0x42002
10003020:	0c06a783          	lw	a5,192(a3) # 420020c0 <__StackTop+0x21ffe0c0>
10003024:	07f7f793          	andi	a5,a5,127
10003028:	0cf6a023          	sw	a5,192(a3)
1000302c:	200027b7          	lui	a5,0x20002
10003030:	ea27c783          	lbu	a5,-350(a5) # 20001ea2 <rf_2g4_mgr+0x2>
10003034:	4685                	li	a3,1
10003036:	f7bd                	bnez	a5,10002fa4 <RF_2G4_DescInit_Mode+0x30>
10003038:	4685                	li	a3,1
1000303a:	b75d                	j	10002fe0 <RF_2G4_DescInit_Mode+0x6c>

1000303c <RF_2G4_UpdateDesc_TxCommon>:
1000303c:	20002537          	lui	a0,0x20002
10003040:	f3450513          	addi	a0,a0,-204 # 20001f34 <rf_2g4_tx_pkt_desc>
10003044:	200027b7          	lui	a5,0x20002
10003048:	edc78793          	addi	a5,a5,-292 # 20001edc <rf_2g4_preamble>
1000304c:	c11c                	sw	a5,0(a0)
1000304e:	200026b7          	lui	a3,0x20002
10003052:	ea068693          	addi	a3,a3,-352 # 20001ea0 <rf_2g4_mgr>
10003056:	0036c703          	lbu	a4,3(a3)
1000305a:	070e                	slli	a4,a4,0x3
1000305c:	177d                	addi	a4,a4,-1
1000305e:	0742                	slli	a4,a4,0x10
10003060:	6605                	lui	a2,0x1
10003062:	8f51                	or	a4,a4,a2
10003064:	c158                	sw	a4,4(a0)
10003066:	00468793          	addi	a5,a3,4
1000306a:	c51c                	sw	a5,8(a0)
1000306c:	00c6c783          	lbu	a5,12(a3)
10003070:	078e                	slli	a5,a5,0x3
10003072:	17fd                	addi	a5,a5,-1
10003074:	07c2                	slli	a5,a5,0x10
10003076:	8fd1                	or	a5,a5,a2
10003078:	c55c                	sw	a5,12(a0)
1000307a:	0521                	addi	a0,a0,8
1000307c:	8082                	ret

1000307e <RF_2G4_UpdateDesc_TxPkt>:
1000307e:	1131                	addi	sp,sp,-20
10003080:	c806                	sw	ra,16(sp)
10003082:	c622                	sw	s0,12(sp)
10003084:	c426                	sw	s1,8(sp)
10003086:	20002437          	lui	s0,0x20002
1000308a:	ea040413          	addi	s0,s0,-352 # 20001ea0 <rf_2g4_mgr>
1000308e:	00f44783          	lbu	a5,15(s0)
10003092:	079a                	slli	a5,a5,0x6
10003094:	0407f793          	andi	a5,a5,64
10003098:	c03e                	sw	a5,0(sp)
1000309a:	01244783          	lbu	a5,18(s0)
1000309e:	0792                	slli	a5,a5,0x4
100030a0:	8bc1                	andi	a5,a5,16
100030a2:	c23e                	sw	a5,4(sp)
100030a4:	00179493          	slli	s1,a5,0x1
100030a8:	3f51                	jal	1000303c <RF_2G4_UpdateDesc_TxCommon>
100030aa:	00850713          	addi	a4,a0,8
100030ae:	505c                	lw	a5,36(s0)
100030b0:	0087d693          	srli	a3,a5,0x8
100030b4:	02344603          	lbu	a2,35(s0)
100030b8:	0ff7f793          	zext.b	a5,a5
100030bc:	07a2                	slli	a5,a5,0x8
100030be:	8fd1                	or	a5,a5,a2
100030c0:	40f687b3          	sub	a5,a3,a5
100030c4:	200026b7          	lui	a3,0x20002
100030c8:	f2f69823          	sh	a5,-208(a3) # 20001f30 <rf_2g4_trans_len>
100030cc:	01c44783          	lbu	a5,28(s0)
100030d0:	c7b5                	beqz	a5,1000313c <RF_2G4_UpdateDesc_TxPkt+0xbe>
100030d2:	200027b7          	lui	a5,0x20002
100030d6:	ebd7c783          	lbu	a5,-323(a5) # 20001ebd <rf_2g4_mgr+0x1d>
100030da:	c79d                	beqz	a5,10003108 <RF_2G4_UpdateDesc_TxPkt+0x8a>
100030dc:	20002737          	lui	a4,0x20002
100030e0:	ea070713          	addi	a4,a4,-352 # 20001ea0 <rf_2g4_mgr>
100030e4:	01e70793          	addi	a5,a4,30
100030e8:	c51c                	sw	a5,8(a0)
100030ea:	01d74783          	lbu	a5,29(a4)
100030ee:	17fd                	addi	a5,a5,-1
100030f0:	07c2                	slli	a5,a5,0x10
100030f2:	01174703          	lbu	a4,17(a4)
100030f6:	8f45                	or	a4,a4,s1
100030f8:	8fd9                	or	a5,a5,a4
100030fa:	4702                	lw	a4,0(sp)
100030fc:	8fd9                	or	a5,a5,a4
100030fe:	6705                	lui	a4,0x1
10003100:	8fd9                	or	a5,a5,a4
10003102:	c55c                	sw	a5,12(a0)
10003104:	01050713          	addi	a4,a0,16
10003108:	200027b7          	lui	a5,0x20002
1000310c:	f3078793          	addi	a5,a5,-208 # 20001f30 <rf_2g4_trans_len>
10003110:	c31c                	sw	a5,0(a4)
10003112:	200026b7          	lui	a3,0x20002
10003116:	ea068693          	addi	a3,a3,-352 # 20001ea0 <rf_2g4_mgr>
1000311a:	01c6c783          	lbu	a5,28(a3)
1000311e:	17fd                	addi	a5,a5,-1
10003120:	07c2                	slli	a5,a5,0x10
10003122:	0116c603          	lbu	a2,17(a3)
10003126:	8e45                	or	a2,a2,s1
10003128:	8fd1                	or	a5,a5,a2
1000312a:	4602                	lw	a2,0(sp)
1000312c:	8fd1                	or	a5,a5,a2
1000312e:	6605                	lui	a2,0x1
10003130:	8fd1                	or	a5,a5,a2
10003132:	c35c                	sw	a5,4(a4)
10003134:	01f6c783          	lbu	a5,31(a3)
10003138:	ebb9                	bnez	a5,1000318e <RF_2G4_UpdateDesc_TxPkt+0x110>
1000313a:	0721                	addi	a4,a4,8 # 1008 <__STACK_SIZE+0xd08>
1000313c:	200026b7          	lui	a3,0x20002
10003140:	ea068693          	addi	a3,a3,-352 # 20001ea0 <rf_2g4_mgr>
10003144:	0236c603          	lbu	a2,35(a3)
10003148:	0246c783          	lbu	a5,36(a3)
1000314c:	07a2                	slli	a5,a5,0x8
1000314e:	8fd1                	or	a5,a5,a2
10003150:	20002637          	lui	a2,0x20002
10003154:	e9c62603          	lw	a2,-356(a2) # 20001e9c <rf_2g4_fifo>
10003158:	97b2                	add	a5,a5,a2
1000315a:	c31c                	sw	a5,0(a4)
1000315c:	200027b7          	lui	a5,0x20002
10003160:	f307d783          	lhu	a5,-208(a5) # 20001f30 <rf_2g4_trans_len>
10003164:	078e                	slli	a5,a5,0x3
10003166:	17fd                	addi	a5,a5,-1
10003168:	07c2                	slli	a5,a5,0x10
1000316a:	0116c683          	lbu	a3,17(a3)
1000316e:	8cd5                	or	s1,s1,a3
10003170:	8fc5                	or	a5,a5,s1
10003172:	4692                	lw	a3,4(sp)
10003174:	8fd5                	or	a5,a5,a3
10003176:	4682                	lw	a3,0(sp)
10003178:	8fd5                	or	a5,a5,a3
1000317a:	6685                	lui	a3,0x1
1000317c:	8fd5                	or	a5,a5,a3
1000317e:	0087e793          	ori	a5,a5,8
10003182:	c35c                	sw	a5,4(a4)
10003184:	40c2                	lw	ra,16(sp)
10003186:	4432                	lw	s0,12(sp)
10003188:	44a2                	lw	s1,8(sp)
1000318a:	0151                	addi	sp,sp,20
1000318c:	8082                	ret
1000318e:	200026b7          	lui	a3,0x20002
10003192:	ea068693          	addi	a3,a3,-352 # 20001ea0 <rf_2g4_mgr>
10003196:	02068793          	addi	a5,a3,32
1000319a:	c71c                	sw	a5,8(a4)
1000319c:	01f6c783          	lbu	a5,31(a3)
100031a0:	17fd                	addi	a5,a5,-1
100031a2:	07c2                	slli	a5,a5,0x10
100031a4:	0116c683          	lbu	a3,17(a3)
100031a8:	8ec5                	or	a3,a3,s1
100031aa:	8fd5                	or	a5,a5,a3
100031ac:	4682                	lw	a3,0(sp)
100031ae:	8fd5                	or	a5,a5,a3
100031b0:	6685                	lui	a3,0x1
100031b2:	8fd5                	or	a5,a5,a3
100031b4:	c75c                	sw	a5,12(a4)
100031b6:	0741                	addi	a4,a4,16
100031b8:	b751                	j	1000313c <RF_2G4_UpdateDesc_TxPkt+0xbe>

100031ba <reverse8>:
100031ba:	00151793          	slli	a5,a0,0x1
100031be:	8505                	srai	a0,a0,0x1
100031c0:	05557713          	andi	a4,a0,85
100031c4:	0aa7f513          	andi	a0,a5,170
100031c8:	8d59                	or	a0,a0,a4
100031ca:	00251793          	slli	a5,a0,0x2
100031ce:	8509                	srai	a0,a0,0x2
100031d0:	03357513          	andi	a0,a0,51
100031d4:	0cc7f793          	andi	a5,a5,204
100031d8:	8d5d                	or	a0,a0,a5
100031da:	00451793          	slli	a5,a0,0x4
100031de:	8111                	srli	a0,a0,0x4
100031e0:	8d5d                	or	a0,a0,a5
100031e2:	0ff57513          	zext.b	a0,a0
100031e6:	8082                	ret

100031e8 <omw_svc_2g4_set_phy_divisor>:
100031e8:	87aa                	mv	a5,a0
100031ea:	e111                	bnez	a0,100031ee <omw_svc_2g4_set_phy_divisor+0x6>
100031ec:	4785                	li	a5,1
100031ee:	0ff7f793          	zext.b	a5,a5
100031f2:	20002737          	lui	a4,0x20002
100031f6:	ea274683          	lbu	a3,-350(a4) # 20001ea2 <rf_2g4_mgr+0x2>
100031fa:	4705                	li	a4,1
100031fc:	04d77163          	bgeu	a4,a3,1000323e <omw_svc_2g4_set_phy_divisor+0x56>
10003200:	00279713          	slli	a4,a5,0x2
10003204:	973e                	add	a4,a4,a5
10003206:	0746                	slli	a4,a4,0x11
10003208:	6695                	lui	a3,0x5
1000320a:	06a1                	addi	a3,a3,8 # 5008 <app_2g4.c.725945f9+0x29d>
1000320c:	8f55                	or	a4,a4,a3
1000320e:	200006b7          	lui	a3,0x20000
10003212:	3ae6ac23          	sw	a4,952(a3) # 200003b8 <rf_common_desc_tx_end_delay+0x4>
10003216:	4705                	li	a4,1
10003218:	02a77b63          	bgeu	a4,a0,1000324e <omw_svc_2g4_set_phy_divisor+0x66>
1000321c:	0ff78693          	addi	a3,a5,255
10003220:	42001737          	lui	a4,0x42001
10003224:	06d71823          	sh	a3,112(a4) # 42001070 <__StackTop+0x21ffd070>
10003228:	42000737          	lui	a4,0x42000
1000322c:	4685                	li	a3,1
1000322e:	0cd707a3          	sb	a3,207(a4) # 420000cf <__StackTop+0x21ffc0cf>
10003232:	6741                	lui	a4,0x10
10003234:	97ba                	add	a5,a5,a4
10003236:	42000737          	lui	a4,0x42000
1000323a:	cf7c                	sw	a5,92(a4)
1000323c:	8082                	ret
1000323e:	00279713          	slli	a4,a5,0x2
10003242:	973e                	add	a4,a4,a5
10003244:	0742                	slli	a4,a4,0x10
10003246:	6695                	lui	a3,0x5
10003248:	06a1                	addi	a3,a3,8 # 5008 <app_2g4.c.725945f9+0x29d>
1000324a:	8f55                	or	a4,a4,a3
1000324c:	b7c9                	j	1000320e <omw_svc_2g4_set_phy_divisor+0x26>
1000324e:	42001737          	lui	a4,0x42001
10003252:	06071823          	sh	zero,112(a4) # 42001070 <__StackTop+0x21ffd070>
10003256:	42000737          	lui	a4,0x42000
1000325a:	0c0707a3          	sb	zero,207(a4) # 420000cf <__StackTop+0x21ffc0cf>
1000325e:	bfd1                	j	10003232 <omw_svc_2g4_set_phy_divisor+0x4a>

10003260 <RF_2G4_PrepareStart>:
10003260:	1151                	addi	sp,sp,-12
10003262:	c406                	sw	ra,8(sp)
10003264:	c222                	sw	s0,4(sp)
10003266:	c026                	sw	s1,0(sp)
10003268:	20002437          	lui	s0,0x20002
1000326c:	ea040413          	addi	s0,s0,-352 # 20001ea0 <rf_2g4_mgr>
10003270:	00244703          	lbu	a4,2(s0)
10003274:	100047b7          	lui	a5,0x10004
10003278:	5d878793          	addi	a5,a5,1496 # 100045d8 <freq_ratios>
1000327c:	97ba                	add	a5,a5,a4
1000327e:	0007c503          	lbu	a0,0(a5)
10003282:	379d                	jal	100031e8 <omw_svc_2g4_set_phy_divisor>
10003284:	4048                	lw	a0,4(s0)
10003286:	0fffe097          	auipc	ra,0xfffe
1000328a:	a34080e7          	jalr	-1484(ra) # 20000cba <omw_svc_2g4_set_access_word>
1000328e:	01344783          	lbu	a5,19(s0)
10003292:	420004b7          	lui	s1,0x42000
10003296:	ccdc                	sw	a5,28(s1)
10003298:	485c                	lw	a5,20(s0)
1000329a:	d09c                	sw	a5,32(s1)
1000329c:	4c1c                	lw	a5,24(s0)
1000329e:	d0dc                	sw	a5,36(s1)
100032a0:	01c44783          	lbu	a5,28(s0)
100032a4:	04f48a23          	sb	a5,84(s1) # 42000054 <__StackTop+0x21ffc054>
100032a8:	20002537          	lui	a0,0x20002
100032ac:	f9c50513          	addi	a0,a0,-100 # 20001f9c <rf_common_desc_modem_tx>
100032b0:	31d1                	jal	10002f74 <RF_2G4_DescInit_Mode>
100032b2:	20002537          	lui	a0,0x20002
100032b6:	f8450513          	addi	a0,a0,-124 # 20001f84 <rf_common_desc_modem_rx>
100032ba:	396d                	jal	10002f74 <RF_2G4_DescInit_Mode>
100032bc:	01044783          	lbu	a5,16(s0)
100032c0:	00f49a23          	sh	a5,20(s1)
100032c4:	00045583          	lhu	a1,0(s0)
100032c8:	20000537          	lui	a0,0x20000
100032cc:	55050513          	addi	a0,a0,1360 # 20000550 <rf_common_desc_tx_setfreq>
100032d0:	0fffe097          	auipc	ra,0xfffe
100032d4:	f4c080e7          	jalr	-180(ra) # 2000121c <RADIO_CommonDescInit_SetFreq>
100032d8:	00045583          	lhu	a1,0(s0)
100032dc:	20000537          	lui	a0,0x20000
100032e0:	4c050513          	addi	a0,a0,1216 # 200004c0 <rf_common_desc_rx_setfreq>
100032e4:	0fffe097          	auipc	ra,0xfffe
100032e8:	f38080e7          	jalr	-200(ra) # 2000121c <RADIO_CommonDescInit_SetFreq>
100032ec:	200007b7          	lui	a5,0x20000
100032f0:	26478793          	addi	a5,a5,612 # 20000264 <rf_2g4_common_desc_pll_delay>
100032f4:	0047d703          	lhu	a4,4(a5)
100032f8:	001e06b7          	lui	a3,0x1e0
100032fc:	8f55                	or	a4,a4,a3
100032fe:	c3d8                	sw	a4,4(a5)
10003300:	20000737          	lui	a4,0x20000
10003304:	200027b7          	lui	a5,0x20002
10003308:	f3478793          	addi	a5,a5,-204 # 20001f34 <rf_2g4_tx_pkt_desc>
1000330c:	2ef72a23          	sw	a5,756(a4) # 200002f4 <rf_call_desc_list_tx_process+0x38>
10003310:	20000737          	lui	a4,0x20000
10003314:	200027b7          	lui	a5,0x20002
10003318:	eec78793          	addi	a5,a5,-276 # 20001eec <rf_2g4_rx_pkt_desc>
1000331c:	28f72e23          	sw	a5,668(a4) # 2000029c <rf_call_desc_list_rx_process+0x30>
10003320:	4cbc                	lw	a5,88(s1)
10003322:	83a1                	srli	a5,a5,0x8
10003324:	8b85                	andi	a5,a5,1
10003326:	00444703          	lbu	a4,4(s0)
1000332a:	8b05                	andi	a4,a4,1
1000332c:	05500693          	li	a3,85
10003330:	02e78f63          	beq	a5,a4,1000336e <RF_2G4_PrepareStart+0x10e>
10003334:	200027b7          	lui	a5,0x20002
10003338:	ea37c703          	lbu	a4,-349(a5) # 20001ea3 <rf_2g4_mgr+0x3>
1000333c:	cb19                	beqz	a4,10003352 <RF_2G4_PrepareStart+0xf2>
1000333e:	200027b7          	lui	a5,0x20002
10003342:	edc78793          	addi	a5,a5,-292 # 20001edc <rf_2g4_preamble>
10003346:	973e                	add	a4,a4,a5
10003348:	00d78023          	sb	a3,0(a5)
1000334c:	0785                	addi	a5,a5,1
1000334e:	fee79de3          	bne	a5,a4,10003348 <RF_2G4_PrepareStart+0xe8>
10003352:	200027b7          	lui	a5,0x20002
10003356:	ea078793          	addi	a5,a5,-352 # 20001ea0 <rf_2g4_mgr>
1000335a:	4705                	li	a4,1
1000335c:	02e787a3          	sb	a4,47(a5)
10003360:	02078823          	sb	zero,48(a5)
10003364:	40a2                	lw	ra,8(sp)
10003366:	4412                	lw	s0,4(sp)
10003368:	4482                	lw	s1,0(sp)
1000336a:	0131                	addi	sp,sp,12
1000336c:	8082                	ret
1000336e:	0aa00693          	li	a3,170
10003372:	b7c9                	j	10003334 <RF_2G4_PrepareStart+0xd4>

10003374 <RF_2G4_UpdateDesc_RxPkt>:
10003374:	1131                	addi	sp,sp,-20
10003376:	c806                	sw	ra,16(sp)
10003378:	c622                	sw	s0,12(sp)
1000337a:	c426                	sw	s1,8(sp)
1000337c:	200024b7          	lui	s1,0x20002
10003380:	ea048493          	addi	s1,s1,-352 # 20001ea0 <rf_2g4_mgr>
10003384:	00f4c783          	lbu	a5,15(s1)
10003388:	079a                	slli	a5,a5,0x6
1000338a:	0407f793          	andi	a5,a5,64
1000338e:	c03e                	sw	a5,0(sp)
10003390:	0124c403          	lbu	s0,18(s1)
10003394:	0412                	slli	s0,s0,0x4
10003396:	8841                	andi	s0,s0,16
10003398:	00141713          	slli	a4,s0,0x1
1000339c:	c23a                	sw	a4,4(sp)
1000339e:	44c8                	lw	a0,12(s1)
100033a0:	8121                	srli	a0,a0,0x8
100033a2:	0542                	slli	a0,a0,0x10
100033a4:	8141                	srli	a0,a0,0x10
100033a6:	0fffe097          	auipc	ra,0xfffe
100033aa:	8fe080e7          	jalr	-1794(ra) # 20000ca4 <omw_svc_2g4_update_rx_to>
100033ae:	200027b7          	lui	a5,0x20002
100033b2:	6711                	lui	a4,0x4
100033b4:	eee7ac23          	sw	a4,-264(a5) # 20001ef8 <rf_2g4_rx_pkt_desc+0xc>
100033b8:	01c4c683          	lbu	a3,28(s1)
100033bc:	c2e1                	beqz	a3,1000347c <RF_2G4_UpdateDesc_RxPkt+0x108>
100033be:	200027b7          	lui	a5,0x20002
100033c2:	ebd7c703          	lbu	a4,-323(a5) # 20001ebd <rf_2g4_mgr+0x1d>
100033c6:	cb05                	beqz	a4,100033f6 <RF_2G4_UpdateDesc_RxPkt+0x82>
100033c8:	200027b7          	lui	a5,0x20002
100033cc:	eec78793          	addi	a5,a5,-276 # 20001eec <rf_2g4_rx_pkt_desc>
100033d0:	20002637          	lui	a2,0x20002
100033d4:	ea060613          	addi	a2,a2,-352 # 20001ea0 <rf_2g4_mgr>
100033d8:	01e60593          	addi	a1,a2,30
100033dc:	cb8c                	sw	a1,16(a5)
100033de:	177d                	addi	a4,a4,-1 # 3fff <__STACK_SIZE+0x3cff>
100033e0:	0742                	slli	a4,a4,0x10
100033e2:	01164603          	lbu	a2,17(a2)
100033e6:	8f51                	or	a4,a4,a2
100033e8:	4602                	lw	a2,0(sp)
100033ea:	8f51                	or	a4,a4,a2
100033ec:	4612                	lw	a2,4(sp)
100033ee:	8f51                	or	a4,a4,a2
100033f0:	cbd8                	sw	a4,20(a5)
100033f2:	07e1                	addi	a5,a5,24
100033f4:	a029                	j	100033fe <RF_2G4_UpdateDesc_RxPkt+0x8a>
100033f6:	200027b7          	lui	a5,0x20002
100033fa:	efc78793          	addi	a5,a5,-260 # 20001efc <rf_2g4_rx_pkt_desc+0x10>
100033fe:	20002737          	lui	a4,0x20002
10003402:	ea070713          	addi	a4,a4,-352 # 20001ea0 <rf_2g4_mgr>
10003406:	02570613          	addi	a2,a4,37
1000340a:	c390                	sw	a2,0(a5)
1000340c:	01174603          	lbu	a2,17(a4)
10003410:	4582                	lw	a1,0(sp)
10003412:	8dd1                	or	a1,a1,a2
10003414:	4512                	lw	a0,4(sp)
10003416:	8dc9                	or	a1,a1,a0
10003418:	16fd                	addi	a3,a3,-1 # 1dffff <__ROM_SIZE+0x19ffff>
1000341a:	06c2                	slli	a3,a3,0x10
1000341c:	8ecd                	or	a3,a3,a1
1000341e:	1006e693          	ori	a3,a3,256
10003422:	c3d4                	sw	a3,4(a5)
10003424:	01f74703          	lbu	a4,31(a4)
10003428:	ef1d                	bnez	a4,10003466 <RF_2G4_UpdateDesc_RxPkt+0xf2>
1000342a:	07a1                	addi	a5,a5,8
1000342c:	20002737          	lui	a4,0x20002
10003430:	e9c72703          	lw	a4,-356(a4) # 20001e9c <rf_2g4_fifo>
10003434:	c398                	sw	a4,0(a5)
10003436:	20002737          	lui	a4,0x20002
1000343a:	ec072703          	lw	a4,-320(a4) # 20001ec0 <rf_2g4_mgr+0x20>
1000343e:	8321                	srli	a4,a4,0x8
10003440:	0742                	slli	a4,a4,0x10
10003442:	4692                	lw	a3,4(sp)
10003444:	8e55                	or	a2,a2,a3
10003446:	8f51                	or	a4,a4,a2
10003448:	4682                	lw	a3,0(sp)
1000344a:	8f55                	or	a4,a4,a3
1000344c:	8c59                	or	s0,s0,a4
1000344e:	20046413          	ori	s0,s0,512
10003452:	c3c0                	sw	s0,4(a5)
10003454:	43d8                	lw	a4,4(a5)
10003456:	00876713          	ori	a4,a4,8
1000345a:	c3d8                	sw	a4,4(a5)
1000345c:	40c2                	lw	ra,16(sp)
1000345e:	4432                	lw	s0,12(sp)
10003460:	44a2                	lw	s1,8(sp)
10003462:	0151                	addi	sp,sp,20
10003464:	8082                	ret
10003466:	200026b7          	lui	a3,0x20002
1000346a:	ec068693          	addi	a3,a3,-320 # 20001ec0 <rf_2g4_mgr+0x20>
1000346e:	c794                	sw	a3,8(a5)
10003470:	177d                	addi	a4,a4,-1
10003472:	0742                	slli	a4,a4,0x10
10003474:	8dd9                	or	a1,a1,a4
10003476:	c7cc                	sw	a1,12(a5)
10003478:	07c1                	addi	a5,a5,16
1000347a:	bf4d                	j	1000342c <RF_2G4_UpdateDesc_RxPkt+0xb8>
1000347c:	200027b7          	lui	a5,0x20002
10003480:	eec78793          	addi	a5,a5,-276 # 20001eec <rf_2g4_rx_pkt_desc>
10003484:	20002737          	lui	a4,0x20002
10003488:	e9c72703          	lw	a4,-356(a4) # 20001e9c <rf_2g4_fifo>
1000348c:	cb98                	sw	a4,16(a5)
1000348e:	200026b7          	lui	a3,0x20002
10003492:	ea068693          	addi	a3,a3,-352 # 20001ea0 <rf_2g4_mgr>
10003496:	52d8                	lw	a4,36(a3)
10003498:	8321                	srli	a4,a4,0x8
1000349a:	0742                	slli	a4,a4,0x10
1000349c:	8341                	srli	a4,a4,0x10
1000349e:	070e                	slli	a4,a4,0x3
100034a0:	177d                	addi	a4,a4,-1
100034a2:	0742                	slli	a4,a4,0x10
100034a4:	0116c683          	lbu	a3,17(a3)
100034a8:	8f55                	or	a4,a4,a3
100034aa:	8c59                	or	s0,s0,a4
100034ac:	4702                	lw	a4,0(sp)
100034ae:	8c59                	or	s0,s0,a4
100034b0:	4712                	lw	a4,4(sp)
100034b2:	8c59                	or	s0,s0,a4
100034b4:	cbc0                	sw	s0,20(a5)
100034b6:	07c1                	addi	a5,a5,16
100034b8:	bf71                	j	10003454 <RF_2G4_UpdateDesc_RxPkt+0xe0>

100034ba <omw_svc_2g4_init>:
100034ba:	1151                	addi	sp,sp,-12
100034bc:	c406                	sw	ra,8(sp)
100034be:	85aa                	mv	a1,a0
100034c0:	200027b7          	lui	a5,0x20002
100034c4:	f2c78793          	addi	a5,a5,-212 # 20001f2c <rf_2g4_thld>
100034c8:	4709                	li	a4,2
100034ca:	00e78023          	sb	a4,0(a5)
100034ce:	00e780a3          	sb	a4,1(a5)
100034d2:	00e78123          	sb	a4,2(a5)
100034d6:	00e781a3          	sb	a4,3(a5)
100034da:	03b00613          	li	a2,59
100034de:	20002537          	lui	a0,0x20002
100034e2:	ea050513          	addi	a0,a0,-352 # 20001ea0 <rf_2g4_mgr>
100034e6:	42b000ef          	jal	10004110 <memcpy>
100034ea:	3c2d                	jal	10002f24 <cal_autolen_pkt_desc_offset>
100034ec:	40a2                	lw	ra,8(sp)
100034ee:	0131                	addi	sp,sp,12
100034f0:	8082                	ret

100034f2 <omw_rf_init>:
100034f2:	1151                	addi	sp,sp,-12
100034f4:	c406                	sw	ra,8(sp)
100034f6:	420006b7          	lui	a3,0x42000
100034fa:	6605                	lui	a2,0x1
100034fc:	70160793          	addi	a5,a2,1793 # 1701 <__STACK_SIZE+0x1401>
10003500:	10f69023          	sh	a5,256(a3) # 42000100 <__StackTop+0x21ffc100>
10003504:	478d                	li	a5,3
10003506:	06f68023          	sb	a5,96(a3)
1000350a:	e08007b7          	lui	a5,0xe0800
1000350e:	43d8                	lw	a4,4(a5)
10003510:	8355                	srli	a4,a4,0x15
10003512:	00f77793          	andi	a5,a4,15
10003516:	4721                	li	a4,8
10003518:	8f1d                	sub	a4,a4,a5
1000351a:	e08015b7          	lui	a1,0xe0801
1000351e:	04b5c783          	lbu	a5,75(a1) # e080104b <__StackTop+0xc07fd04b>
10003522:	0ff7f513          	zext.b	a0,a5
10003526:	0ff00793          	li	a5,255
1000352a:	00e797b3          	sll	a5,a5,a4
1000352e:	fff7c793          	not	a5,a5
10003532:	8fe9                	and	a5,a5,a0
10003534:	4511                	li	a0,4
10003536:	00e51733          	sll	a4,a0,a4
1000353a:	8fd9                	or	a5,a5,a4
1000353c:	0ff7f793          	zext.b	a5,a5
10003540:	04f585a3          	sb	a5,75(a1)
10003544:	0495c783          	lbu	a5,73(a1)
10003548:	0ff7f793          	zext.b	a5,a5
1000354c:	0017e793          	ori	a5,a5,1
10003550:	04f584a3          	sb	a5,73(a1)
10003554:	02f00713          	li	a4,47
10003558:	0ce6a623          	sw	a4,204(a3)
1000355c:	77fd                	lui	a5,0xfffff
1000355e:	70078793          	addi	a5,a5,1792 # fffff700 <__StackTop+0xdfffb700>
10003562:	00f69423          	sh	a5,8(a3)
10003566:	420017b7          	lui	a5,0x42001
1000356a:	a0160613          	addi	a2,a2,-1535
1000356e:	db90                	sw	a2,48(a5)
10003570:	0ca68723          	sb	a0,206(a3)
10003574:	02c00713          	li	a4,44
10003578:	10e79023          	sh	a4,256(a5) # 42001100 <__StackTop+0x21ffd100>
1000357c:	24ad                	jal	100037e6 <RF_OnChip_Init>
1000357e:	40a2                	lw	ra,8(sp)
10003580:	0131                	addi	sp,sp,12
10003582:	8082                	ret

10003584 <rf_get_ad_pll_counter>:
10003584:	1131                	addi	sp,sp,-20
10003586:	c806                	sw	ra,16(sp)
10003588:	c622                	sw	s0,12(sp)
1000358a:	c426                	sw	s1,8(sp)
1000358c:	c02a                	sw	a0,0(sp)
1000358e:	c22e                	sw	a1,4(sp)
10003590:	4415                	li	s0,5
10003592:	4481                	li	s1,0
10003594:	400006b7          	lui	a3,0x40000
10003598:	1846a783          	lw	a5,388(a3) # 40000184 <__StackTop+0x1fffc184>
1000359c:	7741                	lui	a4,0xffff0
1000359e:	8ff9                	and	a5,a5,a4
100035a0:	4712                	lw	a4,4(sp)
100035a2:	8fd9                	or	a5,a5,a4
100035a4:	18f6a223          	sw	a5,388(a3)
100035a8:	4502                	lw	a0,0(sp)
100035aa:	0fffe097          	auipc	ra,0xfffe
100035ae:	db6080e7          	jalr	-586(ra) # 20001360 <_rf_kvco_read_y>
100035b2:	94aa                	add	s1,s1,a0
100035b4:	147d                	addi	s0,s0,-1
100035b6:	fc79                	bnez	s0,10003594 <rf_get_ad_pll_counter+0x10>
100035b8:	4515                	li	a0,5
100035ba:	02a4d533          	divu	a0,s1,a0
100035be:	40c2                	lw	ra,16(sp)
100035c0:	4432                	lw	s0,12(sp)
100035c2:	44a2                	lw	s1,8(sp)
100035c4:	0151                	addi	sp,sp,20
100035c6:	8082                	ret

100035c8 <omw_set_gpadc_busy>:
100035c8:	c141                	beqz	a0,10003648 <omw_set_gpadc_busy+0x80>
100035ca:	400806b7          	lui	a3,0x40080
100035ce:	1046a703          	lw	a4,260(a3) # 40080104 <__StackTop+0x2007c104>
100035d2:	200027b7          	lui	a5,0x20002
100035d6:	fae7ae23          	sw	a4,-68(a5) # 20001fbc <bk_0x40080104>
100035da:	42002737          	lui	a4,0x42002
100035de:	4350                	lw	a2,4(a4)
100035e0:	200027b7          	lui	a5,0x20002
100035e4:	fcc7a023          	sw	a2,-64(a5) # 20001fc0 <bk_0x42002004>
100035e8:	4710                	lw	a2,8(a4)
100035ea:	200027b7          	lui	a5,0x20002
100035ee:	fcc7a223          	sw	a2,-60(a5) # 20001fc4 <bk_0x42002008>
100035f2:	471c                	lw	a5,8(a4)
100035f4:	880005b7          	lui	a1,0x88000
100035f8:	15fd                	addi	a1,a1,-1 # 87ffffff <__StackTop+0x67ffbfff>
100035fa:	8dfd                	and	a1,a1,a5
100035fc:	20002637          	lui	a2,0x20002
10003600:	e5060613          	addi	a2,a2,-432 # 20001e50 <g_otp_cfg>
10003604:	421c                	lw	a5,0(a2)
10003606:	8bbd                	andi	a5,a5,15
10003608:	07ee                	slli	a5,a5,0x1b
1000360a:	8fcd                	or	a5,a5,a1
1000360c:	c71c                	sw	a5,8(a4)
1000360e:	1046a783          	lw	a5,260(a3)
10003612:	fffc45b7          	lui	a1,0xfffc4
10003616:	15fd                	addi	a1,a1,-1 # fffc3fff <__StackTop+0xdffbffff>
10003618:	8dfd                	and	a1,a1,a5
1000361a:	00265783          	lhu	a5,2(a2)
1000361e:	8bbd                	andi	a5,a5,15
10003620:	07ba                	slli	a5,a5,0xe
10003622:	8fcd                	or	a5,a5,a1
10003624:	10f6a223          	sw	a5,260(a3)
10003628:	1046a783          	lw	a5,260(a3)
1000362c:	7679                	lui	a2,0xffffe
1000362e:	0ff60613          	addi	a2,a2,255 # ffffe0ff <__StackTop+0xdfffa0ff>
10003632:	8ff1                	and	a5,a5,a2
10003634:	6007e793          	ori	a5,a5,1536
10003638:	10f6a223          	sw	a5,260(a3)
1000363c:	435c                	lw	a5,4(a4)
1000363e:	3017e793          	ori	a5,a5,769
10003642:	c35c                	sw	a5,4(a4)
10003644:	4505                	li	a0,1
10003646:	8082                	ret
10003648:	200027b7          	lui	a5,0x20002
1000364c:	fc47a703          	lw	a4,-60(a5) # 20001fc4 <bk_0x42002008>
10003650:	420027b7          	lui	a5,0x42002
10003654:	c798                	sw	a4,8(a5)
10003656:	20002737          	lui	a4,0x20002
1000365a:	fc072703          	lw	a4,-64(a4) # 20001fc0 <bk_0x42002004>
1000365e:	c3d8                	sw	a4,4(a5)
10003660:	200027b7          	lui	a5,0x20002
10003664:	fbc7a703          	lw	a4,-68(a5) # 20001fbc <bk_0x40080104>
10003668:	400807b7          	lui	a5,0x40080
1000366c:	10e7a223          	sw	a4,260(a5) # 40080104 <__StackTop+0x2007c104>
10003670:	bfd1                	j	10003644 <omw_set_gpadc_busy+0x7c>

10003672 <omw_rf_set_tx_pwr_lvl>:
10003672:	200027b7          	lui	a5,0x20002
10003676:	fe978783          	lb	a5,-23(a5) # 20001fe9 <g_rf_cfg+0x9>
1000367a:	953e                	add	a0,a0,a5
1000367c:	57a5                	li	a5,-23
1000367e:	00f55363          	bge	a0,a5,10003684 <omw_rf_set_tx_pwr_lvl+0x12>
10003682:	5525                	li	a0,-23
10003684:	47b5                	li	a5,13
10003686:	00a7d363          	bge	a5,a0,1000368c <omw_rf_set_tx_pwr_lvl+0x1a>
1000368a:	4535                	li	a0,13
1000368c:	01750793          	addi	a5,a0,23
10003690:	0ff7f793          	zext.b	a5,a5
10003694:	20002737          	lui	a4,0x20002
10003698:	fe274683          	lbu	a3,-30(a4) # 20001fe2 <g_rf_cfg+0x2>
1000369c:	01968593          	addi	a1,a3,25
100036a0:	0ff5f593          	zext.b	a1,a1
100036a4:	02100713          	li	a4,33
100036a8:	4601                	li	a2,0
100036aa:	00f77d63          	bgeu	a4,a5,100036c4 <omw_rf_set_tx_pwr_lvl+0x52>
100036ae:	fde78713          	addi	a4,a5,-34
100036b2:	00171613          	slli	a2,a4,0x1
100036b6:	20000737          	lui	a4,0x20000
100036ba:	63470713          	addi	a4,a4,1588 # 20000634 <rf_pwr_lvl_map_1>
100036be:	9732                	add	a4,a4,a2
100036c0:	00075603          	lhu	a2,0(a4)
100036c4:	00561713          	slli	a4,a2,0x5
100036c8:	80077713          	andi	a4,a4,-2048
100036cc:	03f67613          	andi	a2,a2,63
100036d0:	8e59                	or	a2,a2,a4
100036d2:	00168713          	addi	a4,a3,1
100036d6:	072e                	slli	a4,a4,0xb
100036d8:	06be                	slli	a3,a3,0xf
100036da:	8ecd                	or	a3,a3,a1
100036dc:	8ed9                	or	a3,a3,a4
100036de:	00c68733          	add	a4,a3,a2
100036e2:	00179693          	slli	a3,a5,0x1
100036e6:	200007b7          	lui	a5,0x20000
100036ea:	5e878793          	addi	a5,a5,1512 # 200005e8 <rf_pwr_lvl_map_0>
100036ee:	97b6                	add	a5,a5,a3
100036f0:	0007d783          	lhu	a5,0(a5)
100036f4:	420026b7          	lui	a3,0x42002
100036f8:	08c6a583          	lw	a1,140(a3) # 4200208c <__StackTop+0x21ffe08c>
100036fc:	03f7f613          	andi	a2,a5,63
10003700:	fffc0537          	lui	a0,0xfffc0
10003704:	7c050513          	addi	a0,a0,1984 # fffc07c0 <__StackTop+0xdffbc7c0>
10003708:	8de9                	and	a1,a1,a0
1000370a:	8e4d                	or	a2,a2,a1
1000370c:	0796                	slli	a5,a5,0x5
1000370e:	8007f793          	andi	a5,a5,-2048
10003712:	8fd1                	or	a5,a5,a2
10003714:	08f6a623          	sw	a5,140(a3)
10003718:	469c                	lw	a5,8(a3)
1000371a:	fff80637          	lui	a2,0xfff80
1000371e:	7c060613          	addi	a2,a2,1984 # fff807c0 <__StackTop+0xdff7c7c0>
10003722:	8ff1                	and	a5,a5,a2
10003724:	8fd9                	or	a5,a5,a4
10003726:	c69c                	sw	a5,8(a3)
10003728:	200007b7          	lui	a5,0x20000
1000372c:	55078793          	addi	a5,a5,1360 # 20000550 <rf_common_desc_tx_setfreq>
10003730:	00b75693          	srli	a3,a4,0xb
10003734:	8abd                	andi	a3,a3,15
10003736:	06ce                	slli	a3,a3,0x13
10003738:	5bcc                	lw	a1,52(a5)
1000373a:	ff010637          	lui	a2,0xff010
1000373e:	167d                	addi	a2,a2,-1 # ff00ffff <__StackTop+0xdf00bfff>
10003740:	8df1                	and	a1,a1,a2
10003742:	8ecd                	or	a3,a3,a1
10003744:	dbd4                	sw	a3,52(a5)
10003746:	00f75693          	srli	a3,a4,0xf
1000374a:	8a85                	andi	a3,a3,1
1000374c:	06de                	slli	a3,a3,0x17
1000374e:	5fcc                	lw	a1,60(a5)
10003750:	8df1                	and	a1,a1,a2
10003752:	8ecd                	or	a3,a3,a1
10003754:	dfd4                	sw	a3,60(a5)
10003756:	000706b7          	lui	a3,0x70
1000375a:	8f75                	and	a4,a4,a3
1000375c:	43f4                	lw	a3,68(a5)
1000375e:	8e75                	and	a2,a2,a3
10003760:	8f51                	or	a4,a4,a2
10003762:	c3f8                	sw	a4,68(a5)
10003764:	4501                	li	a0,0
10003766:	8082                	ret

10003768 <PMU_OnChip_Init>:
10003768:	1151                	addi	sp,sp,-12
1000376a:	c406                	sw	ra,8(sp)
1000376c:	21a5                	jal	10003bd4 <omw_rf_cal>
1000376e:	400807b7          	lui	a5,0x40080
10003772:	1107a703          	lw	a4,272(a5) # 40080110 <__StackTop+0x2007c110>
10003776:	00776713          	ori	a4,a4,7
1000377a:	10e7a823          	sw	a4,272(a5)
1000377e:	6725                	lui	a4,0x9
10003780:	64270713          	addi	a4,a4,1602 # 9642 <driver_clkcal.c.80fa004c+0x9c5>
10003784:	d3b8                	sw	a4,96(a5)
10003786:	6719                	lui	a4,0x6
10003788:	bab70713          	addi	a4,a4,-1109 # 5bab <logic.c.ea299836+0x140>
1000378c:	10e7a623          	sw	a4,268(a5)
10003790:	21290737          	lui	a4,0x21290
10003794:	177d                	addi	a4,a4,-1 # 2128ffff <__StackTop+0x128bfff>
10003796:	c798                	sw	a4,8(a5)
10003798:	1107a703          	lw	a4,272(a5)
1000379c:	ff0386b7          	lui	a3,0xff038
100037a0:	7ff68693          	addi	a3,a3,2047 # ff0387ff <__StackTop+0xdf0347ff>
100037a4:	8f75                	and	a4,a4,a3
100037a6:	00d046b7          	lui	a3,0xd04
100037aa:	8f55                	or	a4,a4,a3
100037ac:	10e7a823          	sw	a4,272(a5)
100037b0:	40a2                	lw	ra,8(sp)
100037b2:	0131                	addi	sp,sp,12
100037b4:	8082                	ret

100037b6 <Radio_OnChip_Set_Freq_Sw>:
100037b6:	0505                	addi	a0,a0,1
100037b8:	4719                	li	a4,6
100037ba:	02e547b3          	div	a5,a0,a4
100037be:	0c878793          	addi	a5,a5,200
100037c2:	07d2                	slli	a5,a5,0x14
100037c4:	02e56533          	rem	a0,a0,a4
100037c8:	0002b737          	lui	a4,0x2b
100037cc:	aaa70713          	addi	a4,a4,-1366 # 2aaaa <hal_clock.c.088e3e55+0x15527>
100037d0:	02e50533          	mul	a0,a0,a4
100037d4:	8fc9                	or	a5,a5,a0
100037d6:	8385                	srli	a5,a5,0x1
100037d8:	80000737          	lui	a4,0x80000
100037dc:	8fd9                	or	a5,a5,a4
100037de:	42001737          	lui	a4,0x42001
100037e2:	d35c                	sw	a5,36(a4)
100037e4:	8082                	ret

100037e6 <RF_OnChip_Init>:
100037e6:	fcc10113          	addi	sp,sp,-52
100037ea:	d806                	sw	ra,48(sp)
100037ec:	d622                	sw	s0,44(sp)
100037ee:	d426                	sw	s1,40(sp)
100037f0:	0fffe097          	auipc	ra,0xfffe
100037f4:	ecc080e7          	jalr	-308(ra) # 200016bc <RF_OnChip_Base_Init>
100037f8:	200025b7          	lui	a1,0x20002
100037fc:	fe058593          	addi	a1,a1,-32 # 20001fe0 <g_rf_cfg>
10003800:	0025c703          	lbu	a4,2(a1)
10003804:	20000537          	lui	a0,0x20000
10003808:	4b050513          	addi	a0,a0,1200 # 200004b0 <rf_common_desc_rftx_on>
1000380c:	4154                	lw	a3,4(a0)
1000380e:	ff0107b7          	lui	a5,0xff010
10003812:	17fd                	addi	a5,a5,-1 # ff00ffff <__StackTop+0xdf00bfff>
10003814:	8efd                	and	a3,a3,a5
10003816:	01970613          	addi	a2,a4,25 # 42001019 <__StackTop+0x21ffd019>
1000381a:	0ff67613          	zext.b	a2,a2
1000381e:	0642                	slli	a2,a2,0x10
10003820:	8ed1                	or	a3,a3,a2
10003822:	c154                	sw	a3,4(a0)
10003824:	20000637          	lui	a2,0x20000
10003828:	4a060613          	addi	a2,a2,1184 # 200004a0 <rf_common_desc_rftx_off>
1000382c:	4254                	lw	a3,4(a2)
1000382e:	8efd                	and	a3,a3,a5
10003830:	0055c503          	lbu	a0,5(a1)
10003834:	0542                	slli	a0,a0,0x10
10003836:	8ec9                	or	a3,a3,a0
10003838:	c254                	sw	a3,4(a2)
1000383a:	20000537          	lui	a0,0x20000
1000383e:	55050613          	addi	a2,a0,1360 # 20000550 <rf_common_desc_tx_setfreq>
10003842:	4674                	lw	a3,76(a2)
10003844:	8efd                	and	a3,a3,a5
10003846:	0065c303          	lbu	t1,6(a1)
1000384a:	0342                	slli	t1,t1,0x10
1000384c:	0066e6b3          	or	a3,a3,t1
10003850:	c674                	sw	a3,76(a2)
10003852:	00170393          	addi	t2,a4,1
10003856:	0ff3f693          	zext.b	a3,t2
1000385a:	03462303          	lw	t1,52(a2)
1000385e:	00f37333          	and	t1,t1,a5
10003862:	00168293          	addi	t0,a3,1 # d04001 <__ROM_SIZE+0xcc4001>
10003866:	02ce                	slli	t0,t0,0x13
10003868:	00536333          	or	t1,t1,t0
1000386c:	02662a23          	sw	t1,52(a2)
10003870:	03c62283          	lw	t0,60(a2)
10003874:	00f2f2b3          	and	t0,t0,a5
10003878:	01769413          	slli	s0,a3,0x17
1000387c:	00ff0337          	lui	t1,0xff0
10003880:	00647433          	and	s0,s0,t1
10003884:	0082e2b3          	or	t0,t0,s0
10003888:	02562e23          	sw	t0,60(a2)
1000388c:	04462283          	lw	t0,68(a2)
10003890:	00f2f2b3          	and	t0,t0,a5
10003894:	8285                	srli	a3,a3,0x1
10003896:	06c2                	slli	a3,a3,0x10
10003898:	00d2e6b3          	or	a3,t0,a3
1000389c:	c274                	sw	a3,68(a2)
1000389e:	200006b7          	lui	a3,0x20000
100038a2:	4c068693          	addi	a3,a3,1216 # 200004c0 <rf_common_desc_rx_setfreq>
100038a6:	0346a283          	lw	t0,52(a3)
100038aa:	00f2f2b3          	and	t0,t0,a5
100038ae:	03ce                	slli	t2,t2,0x13
100038b0:	0072e2b3          	or	t0,t0,t2
100038b4:	0256aa23          	sw	t0,52(a3)
100038b8:	03c6a283          	lw	t0,60(a3)
100038bc:	00f2f2b3          	and	t0,t0,a5
100038c0:	01771393          	slli	t2,a4,0x17
100038c4:	0063f3b3          	and	t2,t2,t1
100038c8:	0072e2b3          	or	t0,t0,t2
100038cc:	0256ae23          	sw	t0,60(a3)
100038d0:	0446a283          	lw	t0,68(a3)
100038d4:	00f2f2b3          	and	t0,t0,a5
100038d8:	00175393          	srli	t2,a4,0x1
100038dc:	03c2                	slli	t2,t2,0x10
100038de:	0072e2b3          	or	t0,t0,t2
100038e2:	0456a223          	sw	t0,68(a3)
100038e6:	1779                	addi	a4,a4,-2
100038e8:	0ff77713          	zext.b	a4,a4
100038ec:	200006b7          	lui	a3,0x20000
100038f0:	48068693          	addi	a3,a3,1152 # 20000480 <rf_common_desc_rfrx_on>
100038f4:	00c6a283          	lw	t0,12(a3)
100038f8:	00f2f2b3          	and	t0,t0,a5
100038fc:	01771393          	slli	t2,a4,0x17
10003900:	0063f3b3          	and	t2,t2,t1
10003904:	0072e2b3          	or	t0,t0,t2
10003908:	0056a623          	sw	t0,12(a3)
1000390c:	0146a283          	lw	t0,20(a3)
10003910:	00f2f2b3          	and	t0,t0,a5
10003914:	8305                	srli	a4,a4,0x1
10003916:	0742                	slli	a4,a4,0x10
10003918:	00e2e733          	or	a4,t0,a4
1000391c:	cad8                	sw	a4,20(a3)
1000391e:	0035c703          	lbu	a4,3(a1)
10003922:	200006b7          	lui	a3,0x20000
10003926:	46068693          	addi	a3,a3,1120 # 20000460 <rf_common_desc_rfrx_off>
1000392a:	42cc                	lw	a1,4(a3)
1000392c:	8dfd                	and	a1,a1,a5
1000392e:	01771293          	slli	t0,a4,0x17
10003932:	0062f333          	and	t1,t0,t1
10003936:	0065e333          	or	t1,a1,t1
1000393a:	0066a223          	sw	t1,4(a3)
1000393e:	46cc                	lw	a1,12(a3)
10003940:	8fed                	and	a5,a5,a1
10003942:	8305                	srli	a4,a4,0x1
10003944:	0742                	slli	a4,a4,0x10
10003946:	8f5d                	or	a4,a4,a5
10003948:	c6d8                	sw	a4,12(a3)
1000394a:	42001737          	lui	a4,0x42001
1000394e:	4b3c                	lw	a5,80(a4)
10003950:	0207e793          	ori	a5,a5,32
10003954:	cb3c                	sw	a5,80(a4)
10003956:	6785                	lui	a5,0x1
10003958:	40778793          	addi	a5,a5,1031 # 1407 <__STACK_SIZE+0x1107>
1000395c:	02f11223          	sh	a5,36(sp)
10003960:	02100793          	li	a5,33
10003964:	02f10323          	sb	a5,38(sp)
10003968:	420027b7          	lui	a5,0x42002
1000396c:	60600713          	li	a4,1542
10003970:	cbd8                	sw	a4,20(a5)
10003972:	400006b7          	lui	a3,0x40000
10003976:	1846a783          	lw	a5,388(a3) # 40000184 <__StackTop+0x1fffc184>
1000397a:	7701                	lui	a4,0xfffe0
1000397c:	8ff9                	and	a5,a5,a4
1000397e:	6741                	lui	a4,0x10
10003980:	20070713          	addi	a4,a4,512 # 10200 <driver_timer.c.91026fd2+0x1862>
10003984:	8fd9                	or	a5,a5,a4
10003986:	18f6a223          	sw	a5,388(a3)
1000398a:	8660b7b7          	lui	a5,0x8660b
1000398e:	53878793          	addi	a5,a5,1336 # 8660b538 <__StackTop+0x66607538>
10003992:	c21c                	sw	a5,0(a2)
10003994:	55050513          	addi	a0,a0,1360
10003998:	0fffe097          	auipc	ra,0xfffe
1000399c:	a64080e7          	jalr	-1436(ra) # 200013fc <start_await_dma>
100039a0:	200027b7          	lui	a5,0x20002
100039a4:	fcc78793          	addi	a5,a5,-52 # 20001fcc <g_hp>
100039a8:	cc3e                	sw	a5,24(sp)
100039aa:	105c                	addi	a5,sp,36
100039ac:	ce3e                	sw	a5,28(sp)
100039ae:	6785                	lui	a5,0x1
100039b0:	80078793          	addi	a5,a5,-2048 # 800 <__STACK_SIZE+0x500>
100039b4:	d03e                	sw	a5,32(sp)
100039b6:	a29d                	j	10003b1c <RF_OnChip_Init+0x336>
100039b8:	4789                	li	a5,2
100039ba:	4702                	lw	a4,0(sp)
100039bc:	12e7c463          	blt	a5,a4,10003ae4 <RF_OnChip_Init+0x2fe>
100039c0:	47f2                	lw	a5,28(sp)
100039c2:	0007c503          	lbu	a0,0(a5)
100039c6:	3bc5                	jal	100037b6 <Radio_OnChip_Set_Freq_Sw>
100039c8:	42002437          	lui	s0,0x42002
100039cc:	00042c23          	sw	zero,24(s0) # 42002018 <__StackTop+0x21ffe018>
100039d0:	4785                	li	a5,1
100039d2:	cc1c                	sw	a5,24(s0)
100039d4:	470d                	li	a4,3
100039d6:	cc18                	sw	a4,24(s0)
100039d8:	cc1c                	sw	a5,24(s0)
100039da:	0c800513          	li	a0,200
100039de:	0fffd097          	auipc	ra,0xfffd
100039e2:	292080e7          	jalr	658(ra) # 20000c70 <delay_us>
100039e6:	4c5c                	lw	a5,28(s0)
100039e8:	0002c737          	lui	a4,0x2c
100039ec:	8fd9                	or	a5,a5,a4
100039ee:	cc5c                	sw	a5,28(s0)
100039f0:	67a5                	lui	a5,0x9
100039f2:	80278793          	addi	a5,a5,-2046 # 8802 <dev_radar.c.0f11d19a+0x77b>
100039f6:	0cf42a23          	sw	a5,212(s0)
100039fa:	4c5c                	lw	a5,28(s0)
100039fc:	83b9                	srli	a5,a5,0xe
100039fe:	8b8d                	andi	a5,a5,3
10003a00:	5702                	lw	a4,32(sp)
10003a02:	00f714b3          	sll	s1,a4,a5
10003a06:	01049713          	slli	a4,s1,0x10
10003a0a:	8341                	srli	a4,a4,0x10
10003a0c:	19c00593          	li	a1,412
10003a10:	c23a                	sw	a4,4(sp)
10003a12:	853a                	mv	a0,a4
10003a14:	3e85                	jal	10003584 <rf_get_ad_pll_counter>
10003a16:	c42a                	sw	a0,8(sp)
10003a18:	26400593          	li	a1,612
10003a1c:	4512                	lw	a0,4(sp)
10003a1e:	369d                	jal	10003584 <rf_get_ad_pll_counter>
10003a20:	4c5c                	lw	a5,28(s0)
10003a22:	7701                	lui	a4,0xfffe0
10003a24:	177d                	addi	a4,a4,-1 # fffdffff <__StackTop+0xdffdbfff>
10003a26:	8ff9                	and	a5,a5,a4
10003a28:	cc5c                	sw	a5,28(s0)
10003a2a:	67a5                	lui	a5,0x9
10003a2c:	81978793          	addi	a5,a5,-2023 # 8819 <dev_radar.c.0f11d19a+0x792>
10003a30:	0cf42a23          	sw	a5,212(s0)
10003a34:	47a2                	lw	a5,8(sp)
10003a36:	8d1d                	sub	a0,a0,a5
10003a38:	00151793          	slli	a5,a0,0x1
10003a3c:	953e                	add	a0,a0,a5
10003a3e:	050a                	slli	a0,a0,0x2
10003a40:	00549713          	slli	a4,s1,0x5
10003a44:	8f05                	sub	a4,a4,s1
10003a46:	070a                	slli	a4,a4,0x2
10003a48:	9726                	add	a4,a4,s1
10003a4a:	02a75733          	divu	a4,a4,a0
10003a4e:	4329                	li	t1,10
10003a50:	026777b3          	remu	a5,a4,t1
10003a54:	0057b793          	sltiu	a5,a5,5
10003a58:	0017c793          	xori	a5,a5,1
10003a5c:	02675733          	divu	a4,a4,t1
10003a60:	973e                	add	a4,a4,a5
10003a62:	0ff77713          	zext.b	a4,a4
10003a66:	4462                	lw	s0,24(sp)
10003a68:	85a2                	mv	a1,s0
10003a6a:	00e40123          	sb	a4,2(s0)
10003a6e:	0fa00793          	li	a5,250
10003a72:	02f487b3          	mul	a5,s1,a5
10003a76:	02a7d7b3          	divu	a5,a5,a0
10003a7a:	0267f6b3          	remu	a3,a5,t1
10003a7e:	0056b693          	sltiu	a3,a3,5
10003a82:	0016c693          	xori	a3,a3,1
10003a86:	0267d7b3          	divu	a5,a5,t1
10003a8a:	97b6                	add	a5,a5,a3
10003a8c:	0ff7f693          	zext.b	a3,a5
10003a90:	00d40023          	sb	a3,0(s0)
10003a94:	1f400793          	li	a5,500
10003a98:	02f487b3          	mul	a5,s1,a5
10003a9c:	02a7d7b3          	divu	a5,a5,a0
10003aa0:	0267f633          	remu	a2,a5,t1
10003aa4:	00563613          	sltiu	a2,a2,5
10003aa8:	00164613          	xori	a2,a2,1
10003aac:	0267d7b3          	divu	a5,a5,t1
10003ab0:	97b2                	add	a5,a5,a2
10003ab2:	0ff7f793          	zext.b	a5,a5
10003ab6:	00f400a3          	sb	a5,1(s0)
10003aba:	fc068613          	addi	a2,a3,-64
10003abe:	0ff67613          	zext.b	a2,a2
10003ac2:	03f00513          	li	a0,63
10003ac6:	eec569e3          	bltu	a0,a2,100039b8 <RF_OnChip_Init+0x1d2>
10003aca:	4632                	lw	a2,12(sp)
10003acc:	96b2                	add	a3,a3,a2
10003ace:	c636                	sw	a3,12(sp)
10003ad0:	46c2                	lw	a3,16(sp)
10003ad2:	97b6                	add	a5,a5,a3
10003ad4:	c83e                	sw	a5,16(sp)
10003ad6:	47d2                	lw	a5,20(sp)
10003ad8:	97ba                	add	a5,a5,a4
10003ada:	ca3e                	sw	a5,20(sp)
10003adc:	4782                	lw	a5,0(sp)
10003ade:	0785                	addi	a5,a5,1
10003ae0:	c03e                	sw	a5,0(sp)
10003ae2:	bdd9                	j	100039b8 <RF_OnChip_Init+0x1d2>
10003ae4:	478d                	li	a5,3
10003ae6:	4732                	lw	a4,12(sp)
10003ae8:	02f75733          	divu	a4,a4,a5
10003aec:	00e58023          	sb	a4,0(a1)
10003af0:	4742                	lw	a4,16(sp)
10003af2:	02f75733          	divu	a4,a4,a5
10003af6:	00e580a3          	sb	a4,1(a1)
10003afa:	4752                	lw	a4,20(sp)
10003afc:	02f757b3          	divu	a5,a4,a5
10003b00:	00f58123          	sb	a5,2(a1)
10003b04:	47e2                	lw	a5,24(sp)
10003b06:	078d                	addi	a5,a5,3
10003b08:	cc3e                	sw	a5,24(sp)
10003b0a:	4772                	lw	a4,28(sp)
10003b0c:	0705                	addi	a4,a4,1
10003b0e:	ce3a                	sw	a4,28(sp)
10003b10:	20002737          	lui	a4,0x20002
10003b14:	fd570713          	addi	a4,a4,-43 # 20001fd5 <g_hp+0x9>
10003b18:	00e78763          	beq	a5,a4,10003b26 <RF_OnChip_Init+0x340>
10003b1c:	c002                	sw	zero,0(sp)
10003b1e:	ca02                	sw	zero,20(sp)
10003b20:	c802                	sw	zero,16(sp)
10003b22:	c602                	sw	zero,12(sp)
10003b24:	bd71                	j	100039c0 <RF_OnChip_Init+0x1da>
10003b26:	20000537          	lui	a0,0x20000
10003b2a:	4a050513          	addi	a0,a0,1184 # 200004a0 <rf_common_desc_rftx_off>
10003b2e:	0fffe097          	auipc	ra,0xfffe
10003b32:	8ce080e7          	jalr	-1842(ra) # 200013fc <start_await_dma>
10003b36:	40000737          	lui	a4,0x40000
10003b3a:	18472783          	lw	a5,388(a4) # 40000184 <__StackTop+0x1fffc184>
10003b3e:	7681                	lui	a3,0xfffe0
10003b40:	8ff5                	and	a5,a5,a3
10003b42:	2007e793          	ori	a5,a5,512
10003b46:	18f72223          	sw	a5,388(a4)
10003b4a:	420027b7          	lui	a5,0x42002
10003b4e:	471d                	li	a4,7
10003b50:	cbd8                	sw	a4,20(a5)
10003b52:	0fffe097          	auipc	ra,0xfffe
10003b56:	85e080e7          	jalr	-1954(ra) # 200013b0 <trigger_gpadc_temp_sampling>
10003b5a:	4529                	li	a0,10
10003b5c:	0fffd097          	auipc	ra,0xfffd
10003b60:	114080e7          	jalr	276(ra) # 20000c70 <delay_us>
10003b64:	400407b7          	lui	a5,0x40040
10003b68:	57f8                	lw	a4,108(a5)
10003b6a:	200027b7          	lui	a5,0x20002
10003b6e:	fee78423          	sb	a4,-24(a5) # 20001fe8 <g_rf_cfg+0x8>
10003b72:	2829                	jal	10003b8c <disable_gpadc>
10003b74:	0fffe097          	auipc	ra,0xfffe
10003b78:	c02080e7          	jalr	-1022(ra) # 20001776 <RF_OnChip_Cali_Cfg>
10003b7c:	4501                	li	a0,0
10003b7e:	3cd5                	jal	10003672 <omw_rf_set_tx_pwr_lvl>
10003b80:	50c2                	lw	ra,48(sp)
10003b82:	5432                	lw	s0,44(sp)
10003b84:	54a2                	lw	s1,40(sp)
10003b86:	03410113          	addi	sp,sp,52
10003b8a:	8082                	ret

10003b8c <disable_gpadc>:
10003b8c:	420027b7          	lui	a5,0x42002
10003b90:	0e87a703          	lw	a4,232(a5) # 420020e8 <__StackTop+0x21ffe0e8>
10003b94:	9b79                	andi	a4,a4,-2
10003b96:	0ee7a423          	sw	a4,232(a5)
10003b9a:	40040737          	lui	a4,0x40040
10003b9e:	00072023          	sw	zero,0(a4) # 40040000 <__StackTop+0x2003c000>
10003ba2:	43d8                	lw	a4,4(a5)
10003ba4:	9b79                	andi	a4,a4,-2
10003ba6:	c3d8                	sw	a4,4(a5)
10003ba8:	8082                	ret

10003baa <get_vtrim>:
10003baa:	c609                	beqz	a2,10003bb4 <get_vtrim+0xa>
10003bac:	479d                	li	a5,7
10003bae:	00a7d363          	bge	a5,a0,10003bb4 <get_vtrim+0xa>
10003bb2:	1541                	addi	a0,a0,-16
10003bb4:	952e                	add	a0,a0,a1
10003bb6:	00c54663          	blt	a0,a2,10003bc2 <get_vtrim+0x18>
10003bba:	063d                	addi	a2,a2,15
10003bbc:	00c55363          	bge	a0,a2,10003bc2 <get_vtrim+0x18>
10003bc0:	862a                	mv	a2,a0
10003bc2:	0641                	addi	a2,a2,16
10003bc4:	41f65513          	srai	a0,a2,0x1f
10003bc8:	8171                	srli	a0,a0,0x1c
10003bca:	962a                	add	a2,a2,a0
10003bcc:	8a3d                	andi	a2,a2,15
10003bce:	40a60533          	sub	a0,a2,a0
10003bd2:	8082                	ret

10003bd4 <omw_rf_cal>:
10003bd4:	1131                	addi	sp,sp,-20
10003bd6:	c806                	sw	ra,16(sp)
10003bd8:	c622                	sw	s0,12(sp)
10003bda:	c426                	sw	s1,8(sp)
10003bdc:	200027b7          	lui	a5,0x20002
10003be0:	e7f7c703          	lbu	a4,-385(a5) # 20001e7f <g_otp_cfg+0x2f>
10003be4:	8b3d                	andi	a4,a4,15
10003be6:	479d                	li	a5,7
10003be8:	0ee7fb63          	bgeu	a5,a4,10003cde <omw_rf_cal+0x10a>
10003bec:	ff070793          	addi	a5,a4,-16
10003bf0:	0ff7f693          	zext.b	a3,a5
10003bf4:	200025b7          	lui	a1,0x20002
10003bf8:	fe058593          	addi	a1,a1,-32 # 20001fe0 <g_rf_cfg>
10003bfc:	00f585a3          	sb	a5,11(a1)
10003c00:	1755                	addi	a4,a4,-11
10003c02:	0ff77613          	zext.b	a2,a4
10003c06:	00c581a3          	sb	a2,3(a1)
10003c0a:	0f000713          	li	a4,240
10003c0e:	0ec77463          	bgeu	a4,a2,10003cf6 <omw_rf_cal+0x122>
10003c12:	4701                	li	a4,0
10003c14:	20002637          	lui	a2,0x20002
10003c18:	fee60123          	sb	a4,-30(a2) # 20001fe2 <g_rf_cfg+0x2>
10003c1c:	00378713          	addi	a4,a5,3
10003c20:	0706                	slli	a4,a4,0x1
10003c22:	0ff77713          	zext.b	a4,a4
10003c26:	0f000613          	li	a2,240
10003c2a:	4581                	li	a1,0
10003c2c:	00e66963          	bltu	a2,a4,10003c3e <omw_rf_cal+0x6a>
10003c30:	85ba                	mv	a1,a4
10003c32:	467d                	li	a2,31
10003c34:	00e67363          	bgeu	a2,a4,10003c3a <omw_rf_cal+0x66>
10003c38:	45fd                	li	a1,31
10003c3a:	0ff5f593          	zext.b	a1,a1
10003c3e:	20002637          	lui	a2,0x20002
10003c42:	fe060613          	addi	a2,a2,-32 # 20001fe0 <g_rf_cfg>
10003c46:	00b60223          	sb	a1,4(a2)
10003c4a:	00169713          	slli	a4,a3,0x1
10003c4e:	0ff77713          	zext.b	a4,a4
10003c52:	00770693          	addi	a3,a4,7
10003c56:	00d602a3          	sb	a3,5(a2)
10003c5a:	07b1                	addi	a5,a5,12
10003c5c:	0786                	slli	a5,a5,0x1
10003c5e:	00f60323          	sb	a5,6(a2)
10003c62:	0715                	addi	a4,a4,5
10003c64:	00e603a3          	sb	a4,7(a2)
10003c68:	200027b7          	lui	a5,0x20002
10003c6c:	e7c7a783          	lw	a5,-388(a5) # 20001e7c <g_otp_cfg+0x2c>
10003c70:	83d1                	srli	a5,a5,0x14
10003c72:	8bbd                	andi	a5,a5,15
10003c74:	471d                	li	a4,7
10003c76:	08f77863          	bgeu	a4,a5,10003d06 <omw_rf_cal+0x132>
10003c7a:	17c1                	addi	a5,a5,-16
10003c7c:	01879493          	slli	s1,a5,0x18
10003c80:	84e1                	srai	s1,s1,0x18
10003c82:	20002437          	lui	s0,0x20002
10003c86:	fe040413          	addi	s0,s0,-32 # 20001fe0 <g_rf_cfg>
10003c8a:	00940523          	sb	s1,10(s0)
10003c8e:	200027b7          	lui	a5,0x20002
10003c92:	e5078793          	addi	a5,a5,-432 # 20001e50 <g_otp_cfg>
10003c96:	c03e                	sw	a5,0(sp)
10003c98:	4398                	lw	a4,0(a5)
10003c9a:	4601                	li	a2,0
10003c9c:	85a6                	mv	a1,s1
10003c9e:	c23a                	sw	a4,4(sp)
10003ca0:	00f77513          	andi	a0,a4,15
10003ca4:	3719                	jal	10003baa <get_vtrim>
10003ca6:	00a40023          	sb	a0,0(s0)
10003caa:	4712                	lw	a4,4(sp)
10003cac:	01075513          	srli	a0,a4,0x10
10003cb0:	5661                	li	a2,-8
10003cb2:	85a6                	mv	a1,s1
10003cb4:	893d                	andi	a0,a0,15
10003cb6:	3dd5                	jal	10003baa <get_vtrim>
10003cb8:	00a400a3          	sb	a0,1(s0)
10003cbc:	478d                	li	a5,3
10003cbe:	00f404a3          	sb	a5,9(s0)
10003cc2:	4782                	lw	a5,0(sp)
10003cc4:	5bd0                	lw	a2,52(a5)
10003cc6:	0652                	slli	a2,a2,0x14
10003cc8:	8251                	srli	a2,a2,0x14
10003cca:	100047b7          	lui	a5,0x10004
10003cce:	5e478793          	addi	a5,a5,1508 # 100045e4 <rssi_thresholds>
10003cd2:	00c78593          	addi	a1,a5,12
10003cd6:	4501                	li	a0,0
10003cd8:	470d                	li	a4,3
10003cda:	4305                	li	t1,1
10003cdc:	a825                	j	10003d14 <omw_rf_cal+0x140>
10003cde:	200025b7          	lui	a1,0x20002
10003ce2:	fe058593          	addi	a1,a1,-32 # 20001fe0 <g_rf_cfg>
10003ce6:	00e585a3          	sb	a4,11(a1)
10003cea:	87ba                	mv	a5,a4
10003cec:	86ba                	mv	a3,a4
10003cee:	00570613          	addi	a2,a4,5
10003cf2:	00c581a3          	sb	a2,3(a1)
10003cf6:	8732                	mv	a4,a2
10003cf8:	45bd                	li	a1,15
10003cfa:	00c5f363          	bgeu	a1,a2,10003d00 <omw_rf_cal+0x12c>
10003cfe:	473d                	li	a4,15
10003d00:	0ff77713          	zext.b	a4,a4
10003d04:	bf01                	j	10003c14 <omw_rf_cal+0x40>
10003d06:	01879493          	slli	s1,a5,0x18
10003d0a:	84e1                	srai	s1,s1,0x18
10003d0c:	bf9d                	j	10003c82 <omw_rf_cal+0xae>
10003d0e:	0789                	addi	a5,a5,2
10003d10:	00b78b63          	beq	a5,a1,10003d26 <omw_rf_cal+0x152>
10003d14:	0007d683          	lhu	a3,0(a5)
10003d18:	fed64be3          	blt	a2,a3,10003d0e <omw_rf_cal+0x13a>
10003d1c:	177d                	addi	a4,a4,-1
10003d1e:	0762                	slli	a4,a4,0x18
10003d20:	8761                	srai	a4,a4,0x18
10003d22:	851a                	mv	a0,t1
10003d24:	b7ed                	j	10003d0e <omw_rf_cal+0x13a>
10003d26:	c509                	beqz	a0,10003d30 <omw_rf_cal+0x15c>
10003d28:	200027b7          	lui	a5,0x20002
10003d2c:	fee784a3          	sb	a4,-23(a5) # 20001fe9 <g_rf_cfg+0x9>
10003d30:	40c2                	lw	ra,16(sp)
10003d32:	4432                	lw	s0,12(sp)
10003d34:	44a2                	lw	s1,8(sp)
10003d36:	0151                	addi	sp,sp,20
10003d38:	8082                	ret

10003d3a <rf_private_2g4_channel_width>:
10003d3a:	87aa                	mv	a5,a0
10003d3c:	4709                	li	a4,2
10003d3e:	00e50d63          	beq	a0,a4,10003d58 <rf_private_2g4_channel_width+0x1e>
10003d42:	470d                	li	a4,3
10003d44:	4505                	li	a0,1
10003d46:	00e78663          	beq	a5,a4,10003d52 <rf_private_2g4_channel_width+0x18>
10003d4a:	4705                	li	a4,1
10003d4c:	4501                	li	a0,0
10003d4e:	00e78363          	beq	a5,a4,10003d54 <rf_private_2g4_channel_width+0x1a>
10003d52:	8082                	ret
10003d54:	4551                	li	a0,20
10003d56:	8082                	ret
10003d58:	4515                	li	a0,5
10003d5a:	bfe5                	j	10003d52 <rf_private_2g4_channel_width+0x18>

10003d5c <rf_private_2g4_white_init>:
10003d5c:	4789                	li	a5,2
10003d5e:	08f50563          	beq	a0,a5,10003de8 <rf_private_2g4_white_init+0x8c>
10003d62:	02a7e663          	bltu	a5,a0,10003d8e <rf_private_2g4_white_init+0x32>
10003d66:	04050d63          	beqz	a0,10003dc0 <rf_private_2g4_white_init+0x64>
10003d6a:	47cd                	li	a5,19
10003d6c:	02500513          	li	a0,37
10003d70:	04f58563          	beq	a1,a5,10003dba <rf_private_2g4_white_init+0x5e>
10003d74:	47fd                	li	a5,31
10003d76:	02600513          	li	a0,38
10003d7a:	04f58063          	beq	a1,a5,10003dba <rf_private_2g4_white_init+0x5e>
10003d7e:	03a00793          	li	a5,58
10003d82:	02700513          	li	a0,39
10003d86:	02f58a63          	beq	a1,a5,10003dba <rf_private_2g4_white_init+0x5e>
10003d8a:	852e                	mv	a0,a1
10003d8c:	8082                	ret
10003d8e:	478d                	li	a5,3
10003d90:	02f51663          	bne	a0,a5,10003dbc <rf_private_2g4_white_init+0x60>
10003d94:	17c00793          	li	a5,380
10003d98:	02500513          	li	a0,37
10003d9c:	00f58f63          	beq	a1,a5,10003dba <rf_private_2g4_white_init+0x5e>
10003da0:	26c00793          	li	a5,620
10003da4:	02600513          	li	a0,38
10003da8:	00f58963          	beq	a1,a5,10003dba <rf_private_2g4_white_init+0x5e>
10003dac:	48800793          	li	a5,1160
10003db0:	02700513          	li	a0,39
10003db4:	00f58363          	beq	a1,a5,10003dba <rf_private_2g4_white_init+0x5e>
10003db8:	852e                	mv	a0,a1
10003dba:	8082                	ret
10003dbc:	4501                	li	a0,0
10003dbe:	8082                	ret
10003dc0:	02600793          	li	a5,38
10003dc4:	02500513          	li	a0,37
10003dc8:	fef589e3          	beq	a1,a5,10003dba <rf_private_2g4_white_init+0x5e>
10003dcc:	03e00793          	li	a5,62
10003dd0:	02600513          	li	a0,38
10003dd4:	fef583e3          	beq	a1,a5,10003dba <rf_private_2g4_white_init+0x5e>
10003dd8:	07400793          	li	a5,116
10003ddc:	02700513          	li	a0,39
10003de0:	fcf58de3          	beq	a1,a5,10003dba <rf_private_2g4_white_init+0x5e>
10003de4:	852e                	mv	a0,a1
10003de6:	8082                	ret
10003de8:	04c00793          	li	a5,76
10003dec:	02500513          	li	a0,37
10003df0:	fcf585e3          	beq	a1,a5,10003dba <rf_private_2g4_white_init+0x5e>
10003df4:	07c00793          	li	a5,124
10003df8:	02600513          	li	a0,38
10003dfc:	faf58fe3          	beq	a1,a5,10003dba <rf_private_2g4_white_init+0x5e>
10003e00:	0e800793          	li	a5,232
10003e04:	02700513          	li	a0,39
10003e08:	faf589e3          	beq	a1,a5,10003dba <rf_private_2g4_white_init+0x5e>
10003e0c:	852e                	mv	a0,a1
10003e0e:	8082                	ret

10003e10 <rf_private_2g4_tx_data>:
10003e10:	1121                	addi	sp,sp,-24
10003e12:	ca06                	sw	ra,20(sp)
10003e14:	c822                	sw	s0,16(sp)
10003e16:	c626                	sw	s1,12(sp)
10003e18:	c22a                	sw	a0,4(sp)
10003e1a:	c42e                	sw	a1,8(sp)
10003e1c:	84b2                	mv	s1,a2
10003e1e:	200027b7          	lui	a5,0x20002
10003e22:	0087a783          	lw	a5,8(a5) # 20002008 <rf_2g4_para>
10003e26:	0027c403          	lbu	s0,2(a5)
10003e2a:	8522                	mv	a0,s0
10003e2c:	3739                	jal	10003d3a <rf_private_2g4_channel_width>
10003e2e:	052e                	slli	a0,a0,0xb
10003e30:	8d45                	or	a0,a0,s1
10003e32:	01051793          	slli	a5,a0,0x10
10003e36:	83c1                	srli	a5,a5,0x10
10003e38:	c03e                	sw	a5,0(sp)
10003e3a:	85a6                	mv	a1,s1
10003e3c:	8522                	mv	a0,s0
10003e3e:	3f39                	jal	10003d5c <rf_private_2g4_white_init>
10003e40:	842a                	mv	s0,a0
10003e42:	200027b7          	lui	a5,0x20002
10003e46:	0017c783          	lbu	a5,1(a5) # 20002001 <current_tx_rx_switch_flag>
10003e4a:	0ff7f793          	zext.b	a5,a5
10003e4e:	c7a5                	beqz	a5,10003eb6 <rf_private_2g4_tx_data+0xa6>
10003e50:	20002737          	lui	a4,0x20002
10003e54:	4785                	li	a5,1
10003e56:	00f700a3          	sb	a5,1(a4) # 20002001 <current_tx_rx_switch_flag>
10003e5a:	20002737          	lui	a4,0x20002
10003e5e:	02070c23          	sb	zero,56(a4) # 20002038 <rx_restart_flag>
10003e62:	20002737          	lui	a4,0x20002
10003e66:	02f70ca3          	sb	a5,57(a4) # 20002039 <tx_restart_flag>
10003e6a:	200027b7          	lui	a5,0x20002
10003e6e:	03a7c783          	lbu	a5,58(a5) # 2000203a <tx_rx_cfg_mode>
10003e72:	0ff7f793          	zext.b	a5,a5
10003e76:	eba9                	bnez	a5,10003ec8 <rf_private_2g4_tx_data+0xb8>
10003e78:	4512                	lw	a0,4(sp)
10003e7a:	00054703          	lbu	a4,0(a0)
10003e7e:	200027b7          	lui	a5,0x20002
10003e82:	eae78f23          	sb	a4,-322(a5) # 20001ebe <rf_2g4_mgr+0x1e>
10003e86:	47a2                	lw	a5,8(sp)
10003e88:	ffe78593          	addi	a1,a5,-2
10003e8c:	0ff47693          	zext.b	a3,s0
10003e90:	4602                	lw	a2,0(sp)
10003e92:	05c2                	slli	a1,a1,0x10
10003e94:	81c1                	srli	a1,a1,0x10
10003e96:	0509                	addi	a0,a0,2
10003e98:	0fffd097          	auipc	ra,0xfffd
10003e9c:	18a080e7          	jalr	394(ra) # 20001022 <omw_svc_2g4_tx_data>
10003ea0:	1f400513          	li	a0,500
10003ea4:	0fffd097          	auipc	ra,0xfffd
10003ea8:	dcc080e7          	jalr	-564(ra) # 20000c70 <delay_us>
10003eac:	40d2                	lw	ra,20(sp)
10003eae:	4442                	lw	s0,16(sp)
10003eb0:	44b2                	lw	s1,12(sp)
10003eb2:	0161                	addi	sp,sp,24
10003eb4:	8082                	ret
10003eb6:	0fffd097          	auipc	ra,0xfffd
10003eba:	208080e7          	jalr	520(ra) # 200010be <omw_svc_2g4_set_idle>
10003ebe:	200027b7          	lui	a5,0x20002
10003ec2:	02078ca3          	sb	zero,57(a5) # 20002039 <tx_restart_flag>
10003ec6:	b769                	j	10003e50 <rf_private_2g4_tx_data+0x40>
10003ec8:	0ff47693          	zext.b	a3,s0
10003ecc:	4602                	lw	a2,0(sp)
10003ece:	45a2                	lw	a1,8(sp)
10003ed0:	4512                	lw	a0,4(sp)
10003ed2:	0fffd097          	auipc	ra,0xfffd
10003ed6:	150080e7          	jalr	336(ra) # 20001022 <omw_svc_2g4_tx_data>
10003eda:	b7d9                	j	10003ea0 <rf_private_2g4_tx_data+0x90>

10003edc <rf_2g4_set_idle>:
10003edc:	1151                	addi	sp,sp,-12
10003ede:	c406                	sw	ra,8(sp)
10003ee0:	30047073          	csrci	mstatus,8
10003ee4:	0fffd097          	auipc	ra,0xfffd
10003ee8:	1da080e7          	jalr	474(ra) # 200010be <omw_svc_2g4_set_idle>
10003eec:	30046073          	csrsi	mstatus,8
10003ef0:	40a2                	lw	ra,8(sp)
10003ef2:	0131                	addi	sp,sp,12
10003ef4:	8082                	ret

10003ef6 <rf_private_2g4_rx_data>:
10003ef6:	1131                	addi	sp,sp,-20
10003ef8:	c806                	sw	ra,16(sp)
10003efa:	c622                	sw	s0,12(sp)
10003efc:	c426                	sw	s1,8(sp)
10003efe:	c22a                	sw	a0,4(sp)
10003f00:	c02e                	sw	a1,0(sp)
10003f02:	8432                	mv	s0,a2
10003f04:	200027b7          	lui	a5,0x20002
10003f08:	0087a783          	lw	a5,8(a5) # 20002008 <rf_2g4_para>
10003f0c:	0027c483          	lbu	s1,2(a5)
10003f10:	200027b7          	lui	a5,0x20002
10003f14:	02078ca3          	sb	zero,57(a5) # 20002039 <tx_restart_flag>
10003f18:	200027b7          	lui	a5,0x20002
10003f1c:	0017c783          	lbu	a5,1(a5) # 20002001 <current_tx_rx_switch_flag>
10003f20:	0ff7f793          	zext.b	a5,a5
10003f24:	4705                	li	a4,1
10003f26:	08e78e63          	beq	a5,a4,10003fc2 <rf_private_2g4_rx_data+0xcc>
10003f2a:	0ff47793          	zext.b	a5,s0
10003f2e:	20002737          	lui	a4,0x20002
10003f32:	00f70023          	sb	a5,0(a4) # 20002000 <current_2g_4chl>
10003f36:	200007b7          	lui	a5,0x20000
10003f3a:	4702                	lw	a4,0(sp)
10003f3c:	62e79e23          	sh	a4,1596(a5) # 2000063c <rf_2g4_rx_data_length>
10003f40:	200027b7          	lui	a5,0x20002
10003f44:	000780a3          	sb	zero,1(a5) # 20002001 <current_tx_rx_switch_flag>
10003f48:	200027b7          	lui	a5,0x20002
10003f4c:	0387c783          	lbu	a5,56(a5) # 20002038 <rx_restart_flag>
10003f50:	0ff7f793          	zext.b	a5,a5
10003f54:	e3b5                	bnez	a5,10003fb8 <rf_private_2g4_rx_data+0xc2>
10003f56:	8526                	mv	a0,s1
10003f58:	33cd                	jal	10003d3a <rf_private_2g4_channel_width>
10003f5a:	052e                	slli	a0,a0,0xb
10003f5c:	8d41                	or	a0,a0,s0
10003f5e:	01051793          	slli	a5,a0,0x10
10003f62:	83c1                	srli	a5,a5,0x10
10003f64:	c03e                	sw	a5,0(sp)
10003f66:	85a2                	mv	a1,s0
10003f68:	8526                	mv	a0,s1
10003f6a:	3bcd                	jal	10003d5c <rf_private_2g4_white_init>
10003f6c:	200027b7          	lui	a5,0x20002
10003f70:	4712                	lw	a4,4(sp)
10003f72:	00e7a223          	sw	a4,4(a5) # 20002004 <ptr_rx_data>
10003f76:	200027b7          	lui	a5,0x20002
10003f7a:	03a7c783          	lbu	a5,58(a5) # 2000203a <tx_rx_cfg_mode>
10003f7e:	0ff7f793          	zext.b	a5,a5
10003f82:	e7b1                	bnez	a5,10003fce <rf_private_2g4_rx_data+0xd8>
10003f84:	200007b7          	lui	a5,0x20000
10003f88:	63c7d583          	lhu	a1,1596(a5) # 2000063c <rf_2g4_rx_data_length>
10003f8c:	0ff57693          	zext.b	a3,a0
10003f90:	4602                	lw	a2,0(sp)
10003f92:	05c2                	slli	a1,a1,0x10
10003f94:	81c1                	srli	a1,a1,0x10
10003f96:	00270513          	addi	a0,a4,2
10003f9a:	0fffd097          	auipc	ra,0xfffd
10003f9e:	ff6080e7          	jalr	-10(ra) # 20000f90 <omw_svc_2g4_rx_data>
10003fa2:	200027b7          	lui	a5,0x20002
10003fa6:	4705                	li	a4,1
10003fa8:	ea078793          	addi	a5,a5,-352 # 20001ea0 <rf_2g4_mgr>
10003fac:	02e78fa3          	sb	a4,63(a5)
10003fb0:	200027b7          	lui	a5,0x20002
10003fb4:	02e78c23          	sb	a4,56(a5) # 20002038 <rx_restart_flag>
10003fb8:	40c2                	lw	ra,16(sp)
10003fba:	4432                	lw	s0,12(sp)
10003fbc:	44a2                	lw	s1,8(sp)
10003fbe:	0151                	addi	sp,sp,20
10003fc0:	8082                	ret
10003fc2:	3f29                	jal	10003edc <rf_2g4_set_idle>
10003fc4:	200027b7          	lui	a5,0x20002
10003fc8:	02078c23          	sb	zero,56(a5) # 20002038 <rx_restart_flag>
10003fcc:	bfb9                	j	10003f2a <rf_private_2g4_rx_data+0x34>
10003fce:	200007b7          	lui	a5,0x20000
10003fd2:	63c7d583          	lhu	a1,1596(a5) # 2000063c <rf_2g4_rx_data_length>
10003fd6:	0ff57693          	zext.b	a3,a0
10003fda:	4602                	lw	a2,0(sp)
10003fdc:	05c2                	slli	a1,a1,0x10
10003fde:	81c1                	srli	a1,a1,0x10
10003fe0:	4512                	lw	a0,4(sp)
10003fe2:	0fffd097          	auipc	ra,0xfffd
10003fe6:	fae080e7          	jalr	-82(ra) # 20000f90 <omw_svc_2g4_rx_data>
10003fea:	bf65                	j	10003fa2 <rf_private_2g4_rx_data+0xac>

10003fec <rf_private2g4_rx_start>:
10003fec:	200027b7          	lui	a5,0x20002
10003ff0:	0047a783          	lw	a5,4(a5) # 20002004 <ptr_rx_data>
10003ff4:	e391                	bnez	a5,10003ff8 <rf_private2g4_rx_start+0xc>
10003ff6:	8082                	ret
10003ff8:	1151                	addi	sp,sp,-12
10003ffa:	c406                	sw	ra,8(sp)
10003ffc:	862a                	mv	a2,a0
10003ffe:	200027b7          	lui	a5,0x20002
10004002:	0047a503          	lw	a0,4(a5) # 20002004 <ptr_rx_data>
10004006:	200007b7          	lui	a5,0x20000
1000400a:	63c7d583          	lhu	a1,1596(a5) # 2000063c <rf_2g4_rx_data_length>
1000400e:	05c2                	slli	a1,a1,0x10
10004010:	81c1                	srli	a1,a1,0x10
10004012:	35d5                	jal	10003ef6 <rf_private_2g4_rx_data>
10004014:	40a2                	lw	ra,8(sp)
10004016:	0131                	addi	sp,sp,12
10004018:	8082                	ret

1000401a <rf_2g4_set_tx_power>:
1000401a:	01950713          	addi	a4,a0,25
1000401e:	02500793          	li	a5,37
10004022:	00e7f363          	bgeu	a5,a4,10004028 <rf_2g4_set_tx_power+0xe>
10004026:	8082                	ret
10004028:	1151                	addi	sp,sp,-12
1000402a:	c406                	sw	ra,8(sp)
1000402c:	c222                	sw	s0,4(sp)
1000402e:	842a                	mv	s0,a0
10004030:	e42ff0ef          	jal	10003672 <omw_rf_set_tx_pwr_lvl>
10004034:	200027b7          	lui	a5,0x20002
10004038:	0287aa23          	sw	s0,52(a5) # 20002034 <rf_current_power>
1000403c:	40a2                	lw	ra,8(sp)
1000403e:	4412                	lw	s0,4(sp)
10004040:	0131                	addi	sp,sp,12
10004042:	8082                	ret

10004044 <is_gpadc_ilde>:
10004044:	1151                	addi	sp,sp,-12
10004046:	c406                	sw	ra,8(sp)
10004048:	4505                	li	a0,1
1000404a:	d7eff0ef          	jal	100035c8 <omw_set_gpadc_busy>
1000404e:	40a2                	lw	ra,8(sp)
10004050:	0131                	addi	sp,sp,12
10004052:	8082                	ret

10004054 <set_gpadc_idle>:
10004054:	1151                	addi	sp,sp,-12
10004056:	c406                	sw	ra,8(sp)
10004058:	4501                	li	a0,0
1000405a:	d6eff0ef          	jal	100035c8 <omw_set_gpadc_busy>
1000405e:	40a2                	lw	ra,8(sp)
10004060:	0131                	addi	sp,sp,12
10004062:	8082                	ret

10004064 <omw_svc_2g4_en_whiten_tx>:
10004064:	8082                	ret

10004066 <omw_svc_2g4_en_whiten_rx>:
10004066:	8082                	ret

10004068 <rf_private_2g4_init>:
10004068:	1151                	addi	sp,sp,-12
1000406a:	c406                	sw	ra,8(sp)
1000406c:	c222                	sw	s0,4(sp)
1000406e:	842a                	mv	s0,a0
10004070:	30047073          	csrci	mstatus,8
10004074:	c7eff0ef          	jal	100034f2 <omw_rf_init>
10004078:	20002737          	lui	a4,0x20002
1000407c:	200027b7          	lui	a5,0x20002
10004080:	00c78793          	addi	a5,a5,12 # 2000200c <rf_2g4_rx_data_buf>
10004084:	e8f72e23          	sw	a5,-356(a4) # 20001e9c <rf_2g4_fifo>
10004088:	20002737          	lui	a4,0x20002
1000408c:	200027b7          	lui	a5,0x20002
10004090:	ea078793          	addi	a5,a5,-352 # 20001ea0 <rf_2g4_mgr>
10004094:	00f72423          	sw	a5,8(a4) # 20002008 <rf_2g4_para>
10004098:	8522                	mv	a0,s0
1000409a:	c20ff0ef          	jal	100034ba <omw_svc_2g4_init>
1000409e:	4501                	li	a0,0
100040a0:	dd2ff0ef          	jal	10003672 <omw_rf_set_tx_pwr_lvl>
100040a4:	9bcff0ef          	jal	10003260 <RF_2G4_PrepareStart>
100040a8:	fd7fe0ef          	jal	1000307e <RF_2G4_UpdateDesc_TxPkt>
100040ac:	ac8ff0ef          	jal	10003374 <RF_2G4_UpdateDesc_RxPkt>
100040b0:	400807b7          	lui	a5,0x40080
100040b4:	07a00713          	li	a4,122
100040b8:	c398                	sw	a4,0(a5)
100040ba:	00f44503          	lbu	a0,15(s0)
100040be:	3765                	jal	10004066 <omw_svc_2g4_en_whiten_rx>
100040c0:	00f44503          	lbu	a0,15(s0)
100040c4:	3745                	jal	10004064 <omw_svc_2g4_en_whiten_tx>
100040c6:	01c44783          	lbu	a5,28(s0)
100040ca:	cf8d                	beqz	a5,10004104 <rf_private_2g4_init+0x9c>
100040cc:	200027b7          	lui	a5,0x20002
100040d0:	02078d23          	sb	zero,58(a5) # 2000203a <tx_rx_cfg_mode>
100040d4:	200027b7          	lui	a5,0x20002
100040d8:	ea078793          	addi	a5,a5,-352 # 20001ea0 <rf_2g4_mgr>
100040dc:	02078fa3          	sb	zero,63(a5)
100040e0:	200027b7          	lui	a5,0x20002
100040e4:	000780a3          	sb	zero,1(a5) # 20002001 <current_tx_rx_switch_flag>
100040e8:	200027b7          	lui	a5,0x20002
100040ec:	02078c23          	sb	zero,56(a5) # 20002038 <rx_restart_flag>
100040f0:	200027b7          	lui	a5,0x20002
100040f4:	02078ca3          	sb	zero,57(a5) # 20002039 <tx_restart_flag>
100040f8:	30046073          	csrsi	mstatus,8
100040fc:	40a2                	lw	ra,8(sp)
100040fe:	4412                	lw	s0,4(sp)
10004100:	0131                	addi	sp,sp,12
10004102:	8082                	ret
10004104:	200027b7          	lui	a5,0x20002
10004108:	4705                	li	a4,1
1000410a:	02e78d23          	sb	a4,58(a5) # 2000203a <tx_rx_cfg_mode>
1000410e:	b7d9                	j	100040d4 <rf_private_2g4_init+0x6c>

10004110 <memcpy>:
10004110:	832a                	mv	t1,a0
10004112:	ca09                	beqz	a2,10004124 <memcpy+0x14>
10004114:	0005c383          	lbu	t2,0(a1)
10004118:	00730023          	sb	t2,0(t1) # ff0000 <__ROM_SIZE+0xfb0000>
1000411c:	167d                	addi	a2,a2,-1
1000411e:	0305                	addi	t1,t1,1
10004120:	0585                	addi	a1,a1,1
10004122:	fa6d                	bnez	a2,10004114 <memcpy+0x4>
10004124:	8082                	ret
	...

10004128 <memset>:
10004128:	832a                	mv	t1,a0
1000412a:	c611                	beqz	a2,10004136 <memset+0xe>
1000412c:	00b30023          	sb	a1,0(t1)
10004130:	167d                	addi	a2,a2,-1
10004132:	0305                	addi	t1,t1,1
10004134:	fe65                	bnez	a2,1000412c <memset+0x4>
10004136:	8082                	ret
	...

1000413a <__ashrdi3>:
1000413a:	ce01                	beqz	a2,10004152 <__ashrdi3+0x18>
1000413c:	02000793          	li	a5,32
10004140:	8f91                	sub	a5,a5,a2
10004142:	00f04963          	bgtz	a5,10004154 <__ashrdi3+0x1a>
10004146:	1601                	addi	a2,a2,-32
10004148:	41f5d713          	srai	a4,a1,0x1f
1000414c:	40c5d533          	sra	a0,a1,a2
10004150:	85ba                	mv	a1,a4
10004152:	8082                	ret
10004154:	40c5d733          	sra	a4,a1,a2
10004158:	00c55533          	srl	a0,a0,a2
1000415c:	00f595b3          	sll	a1,a1,a5
10004160:	8d4d                	or	a0,a0,a1
10004162:	b7fd                	j	10004150 <__ashrdi3+0x16>
10004164:	106a                	c.slli	zero,0x3a
10004166:	1000                	addi	s0,sp,32
10004168:	104c                	addi	a1,sp,36
1000416a:	1000                	addi	s0,sp,32
1000416c:	0ff0                	addi	a2,sp,988
1000416e:	1000                	addi	s0,sp,32
10004170:	0fde                	slli	t6,t6,0x17
10004172:	1000                	addi	s0,sp,32
10004174:	1084                	addi	s1,sp,96
10004176:	1000                	addi	s0,sp,32
10004178:	1084                	addi	s1,sp,96
1000417a:	1000                	addi	s0,sp,32
1000417c:	1084                	addi	s1,sp,96
1000417e:	1000                	addi	s0,sp,32
10004180:	1084                	addi	s1,sp,96
10004182:	1000                	addi	s0,sp,32
10004184:	122c                	addi	a1,sp,296
10004186:	1000                	addi	s0,sp,32
10004188:	121e                	slli	tp,tp,0x27
1000418a:	1000                	addi	s0,sp,32
1000418c:	11f4                	addi	a3,sp,236
1000418e:	1000                	addi	s0,sp,32
10004190:	11d6                	slli	gp,gp,0x35
10004192:	1000                	addi	s0,sp,32
10004194:	1226                	slli	tp,tp,0x29
10004196:	1000                	addi	s0,sp,32
10004198:	1212                	slli	tp,tp,0x24
1000419a:	1000                	addi	s0,sp,32
1000419c:	11b8                	addi	a4,sp,232
1000419e:	1000                	addi	s0,sp,32
100041a0:	119a                	slli	gp,gp,0x26
100041a2:	1000                	addi	s0,sp,32
100041a4:	1196                	slli	gp,gp,0x25
100041a6:	1000                	addi	s0,sp,32
100041a8:	1192                	slli	gp,gp,0x24
100041aa:	1000                	addi	s0,sp,32
100041ac:	1168                	addi	a0,sp,172
100041ae:	1000                	addi	s0,sp,32
100041b0:	1160                	addi	s0,sp,172
100041b2:	1000                	addi	s0,sp,32
100041b4:	118a                	slli	gp,gp,0x22
100041b6:	1000                	addi	s0,sp,32
100041b8:	1184                	addi	s1,sp,224
100041ba:	1000                	addi	s0,sp,32
100041bc:	1158                	addi	a4,sp,164
100041be:	1000                	addi	s0,sp,32
100041c0:	1142                	slli	sp,sp,0x30
100041c2:	1000                	addi	s0,sp,32
100041c4:	112c                	addi	a1,sp,168
100041c6:	1000                	addi	s0,sp,32
100041c8:	1108                	addi	a0,sp,160
100041ca:	1000                	addi	s0,sp,32
100041cc:	10f8                	addi	a4,sp,108
100041ce:	1000                	addi	s0,sp,32
100041d0:	10f4                	addi	a3,sp,108
100041d2:	1000                	addi	s0,sp,32
100041d4:	110e                	slli	sp,sp,0x23
100041d6:	1000                	addi	s0,sp,32
100041d8:	10fc                	addi	a5,sp,108
100041da:	1000                	addi	s0,sp,32
100041dc:	10f0                	addi	a2,sp,108
100041de:	1000                	addi	s0,sp,32
100041e0:	10e6                	slli	ra,ra,0x39
100041e2:	1000                	addi	s0,sp,32
100041e4:	1386                	slli	t2,t2,0x21
100041e6:	1000                	addi	s0,sp,32
100041e8:	139e                	slli	t2,t2,0x27
100041ea:	1000                	addi	s0,sp,32
100041ec:	1490                	addi	a2,sp,608
100041ee:	1000                	addi	s0,sp,32
100041f0:	1490                	addi	a2,sp,608
100041f2:	1000                	addi	s0,sp,32
100041f4:	1490                	addi	a2,sp,608
100041f6:	1000                	addi	s0,sp,32
100041f8:	1490                	addi	a2,sp,608
100041fa:	1000                	addi	s0,sp,32
100041fc:	1490                	addi	a2,sp,608
100041fe:	1000                	addi	s0,sp,32
10004200:	1490                	addi	a2,sp,608
10004202:	1000                	addi	s0,sp,32
10004204:	1490                	addi	a2,sp,608
10004206:	1000                	addi	s0,sp,32
10004208:	1382                	slli	t2,t2,0x20
1000420a:	1000                	addi	s0,sp,32
1000420c:	1490                	addi	a2,sp,608
1000420e:	1000                	addi	s0,sp,32
10004210:	1490                	addi	a2,sp,608
10004212:	1000                	addi	s0,sp,32
10004214:	1490                	addi	a2,sp,608
10004216:	1000                	addi	s0,sp,32
10004218:	1402                	slli	s0,s0,0x20
1000421a:	1000                	addi	s0,sp,32
1000421c:	1490                	addi	a2,sp,608
1000421e:	1000                	addi	s0,sp,32
10004220:	1490                	addi	a2,sp,608
10004222:	1000                	addi	s0,sp,32
10004224:	13b2                	slli	t2,t2,0x2c
10004226:	1000                	addi	s0,sp,32
10004228:	1490                	addi	a2,sp,608
1000422a:	1000                	addi	s0,sp,32
1000422c:	13f8                	addi	a4,sp,492
1000422e:	1000                	addi	s0,sp,32
10004230:	1490                	addi	a2,sp,608
10004232:	1000                	addi	s0,sp,32
10004234:	1490                	addi	a2,sp,608
10004236:	1000                	addi	s0,sp,32
10004238:	1402                	slli	s0,s0,0x20
1000423a:	1000                	addi	s0,sp,32
1000423c:	1490                	addi	a2,sp,608
1000423e:	1000                	addi	s0,sp,32
10004240:	139e                	slli	t2,t2,0x27
10004242:	1000                	addi	s0,sp,32
10004244:	285e                	.insn	2, 0x285e
10004246:	1000                	addi	s0,sp,32
10004248:	256a                	.insn	2, 0x256a
1000424a:	1000                	addi	s0,sp,32
1000424c:	25a2                	.insn	2, 0x25a2
1000424e:	1000                	addi	s0,sp,32
10004250:	27fc                	.insn	2, 0x27fc
10004252:	1000                	addi	s0,sp,32
10004254:	2882                	.insn	2, 0x2882
10004256:	1000                	addi	s0,sp,32
10004258:	23b6                	.insn	2, 0x23b6
1000425a:	1000                	addi	s0,sp,32
1000425c:	240e                	.insn	2, 0x240e
1000425e:	1000                	addi	s0,sp,32
10004260:	2416                	.insn	2, 0x2416
10004262:	1000                	addi	s0,sp,32
10004264:	241e                	.insn	2, 0x241e
10004266:	1000                	addi	s0,sp,32
10004268:	2426                	.insn	2, 0x2426
1000426a:	1000                	addi	s0,sp,32
1000426c:	242e                	.insn	2, 0x242e
1000426e:	1000                	addi	s0,sp,32
10004270:	2438                	.insn	2, 0x2438
10004272:	1000                	addi	s0,sp,32
10004274:	2442                	.insn	2, 0x2442
10004276:	1000                	addi	s0,sp,32
10004278:	248a                	.insn	2, 0x248a
1000427a:	1000                	addi	s0,sp,32
1000427c:	24bc                	.insn	2, 0x24bc
1000427e:	1000                	addi	s0,sp,32
10004280:	24c4                	.insn	2, 0x24c4
10004282:	1000                	addi	s0,sp,32
10004284:	24cc                	.insn	2, 0x24cc
10004286:	1000                	addi	s0,sp,32
10004288:	24d4                	.insn	2, 0x24d4
1000428a:	1000                	addi	s0,sp,32
1000428c:	24dc                	.insn	2, 0x24dc
1000428e:	1000                	addi	s0,sp,32

10004290 <gpadc_batvoltoffset>:
10004290:	01f7 0504 0807 0608 0406 0002 feff 00fd     ................

100042a0 <gpadc_voltoffset>:
100042a0:	fcf9 fffd ffff 0000 0101 0101 0001 f2ff     ................
100042b0:	f9f6 fefc feff 00ff 0100 0201 0202 f8f2     ................
100042c0:	fcf9 fefd 00ff 0000 0001 0100 f201 faf7     ................
100042d0:	fdfc fefe ffff 0100 0101 0000 f7f3 fcf9     ................
100042e0:	fefd 00ff 0000 0100 0101 f501 fbf9 fefc     ................
100042f0:	fffe ffff 00ff 0000 0000 faf7 fefc fffe     ................
10004300:	fffe 00ff ffff 00ff fb00 fdfc fefd feff     ................
10004310:	fffe ff00 ffff 0000 0001 00ff 0000 0000     ................
10004320:	0100 0000 0100 0601 0405 0302 0202 0301     ................
10004330:	0203 0102 0201 0807 0507 0204 0102 0202     ................
10004340:	0102 0001 0301 0a0a 0508 0304 0202 0202     ................
10004350:	0102 0100 0600 0909 0609 0304 0202 0102     ................
10004360:	0101 ff01 0704 0a0a 0708 0404 0303 0101     ................
10004370:	0100 03fc 0806 0a0a 0708 0405 0203 0102     ................
10004380:	fc02 0401 0a07 0b0a 0709 0406 0304 0202     ................
10004390:	fbf1 02ff 0607 0909 0607 0404 0304 ef01     ................
100043a0:	fbf7 0300 0504 0807 0507 0303 0102 f5ee     ................
100043b0:	fefb 0300 0504 0707 0407 0202 ee02 f6f2     ................
100043c0:	fffb 00fe 0302 0504 0204 0001 f2ee f9f5     ................
100043d0:	fefc ffff 0200 0303 0203 ee00 f5f2 faf6     ................
100043e0:	fffe 00ff 0102 0303 0002 f2ee f6f5 f9f7     ................
100043f0:	fcfb fefc fffe 0000 ee00 f5f2 f7f6 faf8     ................
10004400:	fbfb fefe fffe 0000 f2ee f6f5 f8f7 faf8     ................
10004410:	fbfa fdfd fefe eefe f5f2 f7f6 f8f8 fdfc     ................
10004420:	00ff 0202 0202 f2ee f6f5 f8f7 fcf8 0100     ................
10004430:	0100 0402 ee03 f5f2 f7f6 f8f8 00fc 0100     ................
10004440:	0301 0204 f2ee f6f5 f8f7 fcf8 0000 0000     ................
10004450:	0302 ee02 f5f2 f7f6 f8f8 00fc 0000 0201     ................
10004460:	0202 f2ee f6f5 f8f7 fcf8 0000 0100 0202     ................
10004470:	ee02 f5f2 f7f6 f8f8 00fc 0000 0201 0203     ................
10004480:	f2ee f6f5 f8f7 fcf8 0000 0100 0302 0003     ................
10004490:	0020 0000 3130 3332 3534 3736 3938 6261      ...0123456789ab
100044a0:	6463 6665 0000 0000 3130 3332 3534 3736     cdef....01234567
100044b0:	3938 4241 4443 4645 0000 0000 5245 4f52     89ABCDEF....ERRO
100044c0:	0052 0000 7277 7469 5f65 6461 7264 775f     R...write_addr_w
100044d0:	665f 6961 0a6c 0000 7277 7469 5f65 6572     _fail...write_re
100044e0:	5f67 6461 7264 665f 6961 0a6c 0000 0000     g_addr_fail.....
100044f0:	7277 7469 5f65 6164 6174 665f 6961 0a6c     write_data_fail.
10004500:	0000 0000 4453 5f4b 4556 5352 4f49 3a4e     ....SDK_VERSION:
10004510:	7825 0a20 0000 0000 4453 5f4b 4144 4554     %x .....SDK_DATE
10004520:	253a 2078 000a 0000 5249 5220 6365 6965     :%x ....IR Recei
10004530:	6576 2072 6e49 7469 000a 0000 6564 5f76     ver Init....dev_
10004540:	696c 6867 5f74 6e69 7469 000a 6564 5f76     light_init..dev_
10004550:	6172 6164 5f72 6e69 7469 000a 7665 6e65     radar_init..even
10004560:	5f74 6e69 7469 000a 6564 5f76 6477 5f74     t_init..dev_wdt_
10004570:	6e69 7469 000a 0000 5f72 7277 7469 5f65     init....r_write_
10004580:	6461 7264 775f 665f 6961 0a6c 0000 0000     addr_w_fail.....
10004590:	5f72 7277 7469 5f65 6572 5f67 6461 7264     r_write_reg_addr
100045a0:	665f 6961 0a6c 0000 5f72 7277 7469 5f65     _fail...r_write_
100045b0:	6461 7264 725f 665f 6961 0a6c 0000 0000     addr_r_fail.....
100045c0:	6164 6174 3a31 6425 000a 0000 7665 6e65     data1:%d....even
100045d0:	5f74 6f6e 656e 000a                         t_none..

100045d8 <freq_ratios>:
100045d8:	0101 0101 0402 1408 6428 00fa               ........(d..

100045e4 <rssi_thresholds>:
100045e4:	0309 0368 03d2 0449 04cf 0566               ..h...I...f.

Disassembly of section .data:

20000000 <__VECTOR_TABLE>:
	...
2000000c:	2928 1000 0000 0000 0000 0000 0000 0000     ()..............
2000001c:	2928 1000 0000 0000 0000 0000 0000 0000     ()..............
2000002c:	2928 1000 0000 0000 0000 0000 0000 0000     ()..............
2000003c:	0000 0000 150a 1000 2928 1000 09da 2000     ........()..... 
2000004c:	2928 1000 2928 1000 2928 1000 2928 1000     ()..()..()..()..
2000005c:	2928 1000 2928 1000 1506 1000 2928 1000     ()..()......()..
2000006c:	2928 1000 2928 1000 2928 1000 2928 1000     ()..()..()..()..
2000007c:	2928 1000 0a10 2000 2928 1000 2928 1000     ()..... ()..()..
2000008c:	2928 1000 2928 1000 2928 1000 2928 1000     ()..()..()..()..
2000009c:	2928 1000 150e 1000 1522 1000 166e 1000     ()......"...n...
200000ac:	16b0 1000 16b4 1000 16b8 1000 16bc 1000     ................
200000bc:	16c0 1000                                   ....

200000c0 <adv_tx_buf_ir>:
200000c0:	0000 2542 2211 4433 6655 0102 1b06 0003     ..B%."3DUf......
200000d0:	0001 0000 0000 0000 0000 0000 0000 0000     ................
	...

200000e8 <rf_cfg>:
200000e8:	0038 0100 bed6 8e89 0000 0000 2004 014e     8............ N.
200000f8:	0053 0301 5555 0055 065b 0100 0000 0000     S...UUU.[.......
20000108:	0000 0000 2700 0000 0000 0000 0000 0000     .....'..........
	...

20000134 <adv_tx_data_buf>:
20000134:	0000 2542 2211 4433 6655 0102 1b06 0003     ..B%."3DUf......
20000144:	0001 0000 0000 0000 0000 0000 0000 0000     ................
	...

2000015c <adv_tx_bugger_buf>:
2000015c:	0000 2542 2211 4433 6655 0102 1b06 0003     ..B%."3DUf......
2000016c:	0001 0000 0000 0000 0000 0000 0000 0000     ................
	...

20000184 <coeffs050>:
20000184:	38ae 0000 a558 ffff 38ae 0000 6550 0000     .8..X....8..Pe..
20000194:	c09d ffff 38ae 0000 a339 ffff 38ae 0000     .....8..9....8..
200001a4:	68c9 0000 c094 ffff 4e54 0000 8138 ffff     .h......TN..8...
200001b4:	4e54 0000 6466 0000 c3f0 ffff               TN..fd......

200001c0 <coeffs090>:
200001c0:	3f33 0000 997b ffff 3f33 0000 67a3 0000     3?..{...3?...g..
200001d0:	c252 ffff 22c6 0000 ce57 ffff 22c6 0000     R...."..W...."..
200001e0:	5b10 0000 d10f ffff 0e85 0000 0e85 0000     .[..............
200001f0:	0000 0000 208b 0000 0000 0000               ..... ......

200001fc <sum1_num>:
200001fc:	0018 0000                                   ....

20000200 <adv_tx_sync_data>:
20000200:	0000 2542 2211 4433 6655 0102 1b06 0003     ..B%."3DUf......
20000210:	0001 0000 0000 0000 0000 0000 0000 0000     ................
	...

20000228 <sum0_num>:
20000228:	0008 0000                                   ....

2000022c <is_rx>:
2000022c:	0001 0000                                   ....

20000230 <reversed_access>:
20000230:	1ea8 2000                                   ... 

20000234 <rf_2g4_call_desc_list_rx>:
20000234:	04c0 2000 6000 0000 0264 2000 6000 0000     ... .`..d.. .`..
20000244:	026c 2000 6008 0000                         l.. .`..

2000024c <rf_2g4_call_desc_list_tx>:
2000024c:	0550 2000 6000 0000 0264 2000 6000 0000     P.. .`..d.. .`..
2000025c:	02bc 2000 6008 0000                         ... .`..

20000264 <rf_2g4_common_desc_pll_delay>:
20000264:	0000 0000 5008 001e                         .....P..

2000026c <rf_call_desc_list_rx_process>:
2000026c:	0354 2000 6000 0000 0480 2000 6000 0000     T.. .`..... .`..
2000027c:	032c 2000 6000 0000 1f84 2000 6000 0000     ,.. .`..... .`..
2000028c:	0364 2000 6000 0000 0344 2000 6000 0000     d.. .`..D.. .`..
2000029c:	0000 0000 6000 0000 033c 2000 6000 0000     .....`..<.. .`..
200002ac:	035c 2000 6000 0000 0460 2000 6008 0000     \.. .`..`.. .`..

200002bc <rf_call_desc_list_tx_process>:
200002bc:	0354 2000 6000 0000 04b0 2000 6000 0000     T.. .`..... .`..
200002cc:	1f9c 2000 6000 0000 037c 2000 6000 0000     ... .`..|.. .`..
200002dc:	038c 2000 6000 0000 03ac 2000 6000 0000     ... .`..... .`..
200002ec:	03c0 2000 6000 0000 0000 0000 6000 0000     ... .`.......`..
200002fc:	03b4 2000 6000 0000 0384 2000 6000 0000     ... .`..... .`..
2000030c:	034c 2000 6000 0000 036c 2000 6000 0000     L.. .`..l.. .`..
2000031c:	033c 2000 6000 0000 04a0 2000 6008 0000     <.. .`..... .`..

2000032c <rf_common_desc_coded_recal>:
2000032c:	0000 0000 5008 0001 0000 0000 0000 0000     .....P..........

2000033c <rf_common_desc_mdm_off>:
2000033c:	1000 4200 2008 0000                         ...B. ..

20000344 <rf_common_desc_mdm_rxon>:
20000344:	1000 4200 2008 000c                         ...B. ..

2000034c <rf_common_desc_mdm_txoff>:
2000034c:	1000 4200 2008 0001                         ...B. ..

20000354 <rf_common_desc_resetmdm>:
20000354:	0000 4200 2008 0006                         ...B. ..

2000035c <rf_common_desc_rf_off>:
2000035c:	0084 4200 2008 0000                         ...B. ..

20000364 <rf_common_desc_rf_rxon>:
20000364:	0084 4200 2008 0001                         ...B. ..

2000036c <rf_common_desc_rf_tx_dac_off>:
2000036c:	2015 4200 3040 0200 0084 4200 3048 0200     . .B@0.....BH0..

2000037c <rf_common_desc_rf_tx_dac_on>:
2000037c:	0084 4200 3048 0202                         ...BH0..

20000384 <rf_common_desc_rf_tx_pa_off>:
20000384:	2015 4200 3048 0500                         . .BH0..

2000038c <rf_common_desc_rf_tx_pa_on>:
2000038c:	2015 4200 3048 0101                         . .BH0..

20000394 <rf_common_desc_setfreq>:
20000394:	1000 4200 2000 0000 0000 4200 2000 0006     ...B. .....B. ..
200003a4:	0000 0000 5008 0001                         .....P..

200003ac <rf_common_desc_tx_carrier>:
200003ac:	1fb4 2000 1008 0007                         ... ....

200003b4 <rf_common_desc_tx_end_delay>:
200003b4:	0000 0000 5008 0005                         .....P..

200003bc <g_lp>:
200003bc:	2b15 000b                                   .+..

200003c0 <rf_common_desc_mdm_txon_ext>:
200003c0:	1000 4200 2000 0003 0000 0000 5080 0002     ...B. .......P..
200003d0:	1027 4200 3048 8000                         '..BH0..

200003d8 <rf_common_desc_pll_on_3>:
200003d8:	200c 4200 2080 00ff 0000 0000 5000 000a     . .B. .......P..
200003e8:	2004 4200 3040 0400 200c 4200 3040 0100     . .B@0... .B@0..
200003f8:	2018 4200 3040 0100 2018 4200 3040 0101     . .B@0... .B@0..
20000408:	2018 4200 3040 0200 2018 4200 3040 0202     . .B@0... .B@0..
20000418:	2018 4200 3040 0200 0394 2000 6008 0000     . .B@0..... .`..

20000428 <rf_common_desc_rfpll_off>:
20000428:	2018 4200 3040 0100 2000 4200 3040 0100     . .B@0... .B@0..
20000438:	200c 4200 2080 0000 2004 4200 3040 0100     . .B. ... .B@0..
20000448:	2004 4200 3040 0200 2004 4200 3040 fc00     . .B@0... .B@0..
20000458:	2005 4200 3048 0100                         . .BH0..

20000460 <rf_common_desc_rfrx_off>:
20000460:	2008 4200 3040 8080 2009 4200 3040 0702     . .B@0... .B@0..
20000470:	2010 4200 2080 0000 0428 2000 6008 0000     . .B. ..(.. .`..

20000480 <rf_common_desc_rfrx_on>:
20000480:	20d2 4200 3040 0f0f 2008 4200 3040 8080     . .B@0... .B@0..
20000490:	2009 4200 3040 0701 2010 4200 2088 01ff     . .B@0... .B. ..

200004a0 <rf_common_desc_rftx_off>:
200004a0:	0105 4008 3040 1f05 0428 2000 6008 0000     ...@@0..(.. .`..

200004b0 <rf_common_desc_rftx_on>:
200004b0:	2008 4200 3040 3f1e 20d2 4200 3048 0f03     . .B@0.?. .BH0..

200004c0 <rf_common_desc_rx_setfreq>:
200004c0:	0000 0000 2020 1024 20dc 4200 3040 c080     ....  $.. .B@0..
200004d0:	20dd 4200 3040 0701 20dc 4200 3040 3c3c     . .B@0... .B@0<<
200004e0:	20e4 4200 3040 1c0c 20de 4200 3040 0404     . .B@0... .B@0..
200004f0:	2009 4200 3040 7820 2009 4200 3040 8000     . .B@0 x. .B@0..
20000500:	200a 4200 3040 0702 20dd 4200 3040 0800     . .B@0... .B@0..
20000510:	20e2 4200 3040 8000 20e3 4200 3040 0300     . .B@0... .B@0..
20000520:	2000 4200 3040 0101 2004 4200 3040 0101     . .B@0... .B@0..
20000530:	2004 4200 3040 fcfc 2005 4200 3040 0101     . .B@0... .B@0..
20000540:	201c 4200 3040 1000 03d8 2000 6008 0000     . .B@0..... .`..

20000550 <rf_common_desc_tx_setfreq>:
20000550:	0000 0000 2020 1024 20dc 4200 3040 c000     ....  $.. .B@0..
20000560:	20dd 4200 3040 0700 20dc 4200 3040 3c3c     . .B@0... .B@0<<
20000570:	20e4 4200 3040 1c08 20de 4200 3040 0404     . .B@0... .B@0..
20000580:	2009 4200 3040 7830 2009 4200 3040 8080     . .B@00x. .B@0..
20000590:	200a 4200 3040 0702 0105 4008 3040 1f10     . .B@0.....@@0..
200005a0:	20dd 4200 3040 0808 20e2 4200 3040 8080     . .B@0... .B@0..
200005b0:	20e3 4200 3040 0303 2000 4200 3040 0101     . .B@0... .B@0..
200005c0:	2004 4200 2080 03ff 2015 4200 3040 0606     . .B. ... .B@0..
200005d0:	201c 4200 3040 1010 1027 4200 3040 8080     . .B@0..'..B@0..
200005e0:	03d8 2000 6008 0000                         ... .`..

200005e8 <rf_pwr_lvl_map_0>:
200005e8:	100e 101a 101d 1029 102b 102d 1039 103a     ......).+.-.9.:.
200005f8:	103b 103d 184d 1888 1889 188a 188b 188c     ;.=.M...........
20000608:	188d 18ca 18cb 18cc 18ce 190c 190d 194c     ..............L.
20000618:	194d 198d 19cd 1a0d 1a4d 1a8d 1acd 1b4d     M.......M.....M.
20000628:	1bcd 1ccd 1e4d 1fce 1fce 0000               ....M.......

20000634 <rf_pwr_lvl_map_1>:
20000634:	0080 0082 008a                              ......

2000063a <rf_wb_sat_th>:
2000063a:	0070                                        p.

2000063c <rf_2g4_rx_data_length>:
2000063c:	0027 0000                                   '...

20000640 <flash_read_status>:
}

__FLASH_RAM_CODE_SECTION int flash_read_status(void)
{
    int status;
    *(reg32_t*)(REG_CMD_TYPE) = CMD_READ;
20000640:	1f0007b7          	lui	a5,0x1f000
20000644:	4705                	li	a4,1
20000646:	c398                	sw	a4,0(a5)
    *(reg32_t*)(REG_CMD_CODE) = 5;
20000648:	4695                	li	a3,5
2000064a:	c3d4                	sw	a3,4(a5)
    *(reg32_t*)(REG_CMD_LEN ) = 1;
2000064c:	c7d8                	sw	a4,12(a5)
    *(reg32_t*)(REG_CMD_REQ ) = 1;
2000064e:	cfd8                	sw	a4,28(a5)

    status = *(reg32_t*)(REG_CMD_REQ);
20000650:	4fc8                	lw	a0,28(a5)
    return status;
}
20000652:	8082                	ret

20000654 <flash_unlock>:
	//WP IO config LOW,Hardware Protected
	flash_wp_set(FLASH_WP_PIN,0);
}

__RAM_CODE_SECTION void flash_unlock(void)
{
20000654:	1171                	addi	sp,sp,-4
	*(volatile uint8_t *)(GPIO_ATF_BASE + wp_pin) = 0;
20000656:	400107b7          	lui	a5,0x40010
{
2000065a:	c006                	sw	ra,0(sp)
	*(volatile uint8_t *)(GPIO_ATF_BASE + wp_pin) = 0;
2000065c:	20078b23          	sb	zero,534(a5) # 40010216 <__StackTop+0x2000c216>
    GPIO_INOUT->GPIO_OE |= 1<<wp_pin;
20000660:	5b98                	lw	a4,48(a5)
20000662:	004006b7          	lui	a3,0x400
20000666:	8f55                	or	a4,a4,a3
20000668:	db98                	sw	a4,48(a5)
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | (1<<wp_pin)) : (GPIO_INOUT->GPIO_O & ~(1<<wp_pin));
2000066a:	43b8                	lw	a4,64(a5)
2000066c:	8f55                	or	a4,a4,a3
2000066e:	c3b8                	sw	a4,64(a5)
	//WP IO config HIGH,Hardware Unprotected

	flash_wp_set(FLASH_WP_PIN,1);
	ATOMIC_SECTION_BEGIN();
20000670:	300477f3          	csrrci	a5,mstatus,8
    *(reg32_t*)(REG_CMD_TYPE) = CMD_ONLY;
20000674:	1f0007b7          	lui	a5,0x1f000
20000678:	0007a023          	sw	zero,0(a5) # 1f000000 <__etext+0xeffb9fc>
    *(reg32_t*)(REG_CMD_CODE) = 6;
2000067c:	4719                	li	a4,6
2000067e:	c3d8                	sw	a4,4(a5)
    *(reg32_t*)(REG_CMD_REQ ) = 1;
20000680:	4705                	li	a4,1
20000682:	cfd8                	sw	a4,28(a5)

    flash_write_enable();

    *(reg32_t*)(REG_CMD_TYPE) = CMD_WRITE;
20000684:	4689                	li	a3,2
20000686:	c394                	sw	a3,0(a5)
    *(reg32_t*)(REG_CMD_CODE) = 0x01;//write status register
20000688:	c3d8                	sw	a4,4(a5)
	*(reg32_t*)(REG_CMD_LEN ) = 1; // byte
2000068a:	c7d8                	sw	a4,12(a5)
	*(reg32_t*)(REG_CMD_DATA) = 0x02;
2000068c:	cb94                	sw	a3,16(a5)
	*(reg32_t*)(REG_CMD_REQ ) = 1;
2000068e:	cfd8                	sw	a4,28(a5)

	while(1 == (0x1 & flash_read_status()));
20000690:	3f45                	jal	20000640 <flash_read_status>
20000692:	8905                	andi	a0,a0,1
20000694:	fd75                	bnez	a0,20000690 <flash_unlock+0x3c>
	ATOMIC_SECTION_END();
20000696:	300467f3          	csrrsi	a5,mstatus,8
	*(volatile uint8_t *)(GPIO_ATF_BASE + wp_pin) = 0;
2000069a:	400107b7          	lui	a5,0x40010
2000069e:	20078b23          	sb	zero,534(a5) # 40010216 <__StackTop+0x2000c216>
    GPIO_INOUT->GPIO_OE |= 1<<wp_pin;
200006a2:	5b98                	lw	a4,48(a5)
200006a4:	004006b7          	lui	a3,0x400
	
	flash_wp_set(FLASH_WP_PIN,0);
}
200006a8:	4082                	lw	ra,0(sp)
    GPIO_INOUT->GPIO_OE |= 1<<wp_pin;
200006aa:	8f55                	or	a4,a4,a3
200006ac:	db98                	sw	a4,48(a5)
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | (1<<wp_pin)) : (GPIO_INOUT->GPIO_O & ~(1<<wp_pin));
200006ae:	43b8                	lw	a4,64(a5)
200006b0:	ffc006b7          	lui	a3,0xffc00
200006b4:	16fd                	addi	a3,a3,-1 # ffbfffff <__StackTop+0xdfbfbfff>
200006b6:	8f75                	and	a4,a4,a3
200006b8:	c3b8                	sw	a4,64(a5)
}
200006ba:	0111                	addi	sp,sp,4
200006bc:	8082                	ret

200006be <flash_page_read>:
static void flash_page_read(int addr, int * data, int len)
{
    int len_word;
    int i;

    *(reg32_t*)(REG_CMD_TYPE) = rd_cmd;
200006be:	1f0007b7          	lui	a5,0x1f000
200006c2:	4719                	li	a4,6
200006c4:	c398                	sw	a4,0(a5)
    *(reg32_t*)(REG_CMD_CODE) = rd_code;
200006c6:	03b00713          	li	a4,59
200006ca:	c3d8                	sw	a4,4(a5)

    *(reg32_t*)(REG_CMD_ADDR) = addr;
200006cc:	c788                	sw	a0,8(a5)
    *(reg32_t*)(REG_CMD_LEN ) = len; // byte
200006ce:	c7d0                	sw	a2,12(a5)

    *(reg32_t*)(REG_CMD_REQ ) = 1;
200006d0:	4705                	li	a4,1

    len_word = (len >> 2);

    for(i=0;i<len_word;i++)
    {
        data[i] = *(reg32_t*)(REG_CMD_DATA);
200006d2:	1f0006b7          	lui	a3,0x1f000
    *(reg32_t*)(REG_CMD_REQ ) = 1;
200006d6:	cfd8                	sw	a4,28(a5)
    len_word = (len >> 2);
200006d8:	8609                	srai	a2,a2,0x2
    for(i=0;i<len_word;i++)
200006da:	4781                	li	a5,0
        data[i] = *(reg32_t*)(REG_CMD_DATA);
200006dc:	06c1                	addi	a3,a3,16 # 1f000010 <__etext+0xeffba0c>
200006de:	4288                	lw	a0,0(a3)
200006e0:	00279713          	slli	a4,a5,0x2
200006e4:	972e                	add	a4,a4,a1
200006e6:	c308                	sw	a0,0(a4)
    for(i=0;i<len_word;i++)
200006e8:	0785                	addi	a5,a5,1 # 1f000001 <__etext+0xeffb9fd>
200006ea:	fef61ae3          	bne	a2,a5,200006de <flash_page_read+0x20>
    }
}
200006ee:	8082                	ret

200006f0 <flash_read_less_one_word>:

__RAM_CODE_SECTION
static void flash_read_less_one_word(int addr, int off, char * pbuf, int len)
{
200006f0:	1131                	addi	sp,sp,-20
200006f2:	c622                	sw	s0,12(sp)
	char * ptmp = (char *)wdalignbuf;
	flash_page_read(addr, wdalignbuf, 4);
200006f4:	20002437          	lui	s0,0x20002
200006f8:	c6840413          	addi	s0,s0,-920 # 20001c68 <wdalignbuf>
{
200006fc:	c22e                	sw	a1,4(sp)
200006fe:	c032                	sw	a2,0(sp)
	flash_page_read(addr, wdalignbuf, 4);
20000700:	85a2                	mv	a1,s0
20000702:	4611                	li	a2,4
{
20000704:	c426                	sw	s1,8(sp)
20000706:	c806                	sw	ra,16(sp)
20000708:	84b6                	mv	s1,a3
	flash_page_read(addr, wdalignbuf, 4);
2000070a:	3f55                	jal	200006be <flash_page_read>
	for (int i = 0; i < len; i++)
2000070c:	4302                	lw	t1,0(sp)
2000070e:	4712                	lw	a4,4(sp)
20000710:	4781                	li	a5,0
20000712:	0097c763          	blt	a5,s1,20000720 <flash_read_less_one_word+0x30>
	{
		pbuf[i] = ptmp[off + i];
	}
}
20000716:	40c2                	lw	ra,16(sp)
20000718:	4432                	lw	s0,12(sp)
2000071a:	44a2                	lw	s1,8(sp)
2000071c:	0151                	addi	sp,sp,20
2000071e:	8082                	ret
		pbuf[i] = ptmp[off + i];
20000720:	00f706b3          	add	a3,a4,a5
20000724:	96a2                	add	a3,a3,s0
20000726:	0006c603          	lbu	a2,0(a3)
2000072a:	00f306b3          	add	a3,t1,a5
	for (int i = 0; i < len; i++)
2000072e:	0785                	addi	a5,a5,1
		pbuf[i] = ptmp[off + i];
20000730:	00c68023          	sb	a2,0(a3)
	for (int i = 0; i < len; i++)
20000734:	bff9                	j	20000712 <flash_read_less_one_word+0x22>

20000736 <flash_page_program>:
 * 3. Write data to flash buffer
 * 4. Wait for completion
 */
__FLASH_RAM_CODE_SECTION
void flash_page_program(int addr, int * data, int len)
{
20000736:	1171                	addi	sp,sp,-4
20000738:	c006                	sw	ra,0(sp)
    int len_word;
    int i;

	ATOMIC_SECTION_BEGIN();
2000073a:	300477f3          	csrrci	a5,mstatus,8
    *(reg32_t*)(REG_CMD_TYPE) = CMD_ONLY;
2000073e:	1f000737          	lui	a4,0x1f000
20000742:	00072023          	sw	zero,0(a4) # 1f000000 <__etext+0xeffb9fc>
    *(reg32_t*)(REG_CMD_CODE) = 6;
20000746:	4799                	li	a5,6
20000748:	c35c                	sw	a5,4(a4)
    *(reg32_t*)(REG_CMD_REQ ) = 1;
2000074a:	4785                	li	a5,1
2000074c:	cf5c                	sw	a5,28(a4)

    flash_write_enable();

    *(reg32_t*)(REG_CMD_TYPE) = wt_cmd;
2000074e:	4795                	li	a5,5
20000750:	c31c                	sw	a5,0(a4)
    *(reg32_t*)(REG_CMD_CODE) = wt_code;
20000752:	4789                	li	a5,2
20000754:	c35c                	sw	a5,4(a4)

    *(reg32_t*)(REG_CMD_ADDR) = addr;
    *(reg32_t*)(REG_CMD_LEN ) = len; // byte

    len_word = (len >> 2);
20000756:	ffc60793          	addi	a5,a2,-4
2000075a:	00f037b3          	snez	a5,a5
2000075e:	40f007b3          	neg	a5,a5
    *(reg32_t*)(REG_CMD_ADDR) = addr;
20000762:	c708                	sw	a0,8(a4)
    len_word = (len >> 2);
20000764:	8b9d                	andi	a5,a5,7
    *(reg32_t*)(REG_CMD_LEN ) = len; // byte
20000766:	c750                	sw	a2,12(a4)
    len_word = (len >> 2);
20000768:	0785                	addi	a5,a5,1

    for(i=0;i<len_word;i++)
2000076a:	4681                	li	a3,0
    {
        *(volatile reg32_t*)(REG_CMD_DATA) = data[i];
2000076c:	01070613          	addi	a2,a4,16
20000770:	00269513          	slli	a0,a3,0x2
20000774:	952e                	add	a0,a0,a1
20000776:	4108                	lw	a0,0(a0)
    for(i=0;i<len_word;i++)
20000778:	0685                	addi	a3,a3,1
        *(volatile reg32_t*)(REG_CMD_DATA) = data[i];
2000077a:	c208                	sw	a0,0(a2)
    for(i=0;i<len_word;i++)
2000077c:	fed79ae3          	bne	a5,a3,20000770 <flash_page_program+0x3a>
    }

    *(reg32_t*)(REG_CMD_REQ) = 1;
20000780:	4785                	li	a5,1
20000782:	cf5c                	sw	a5,28(a4)

    while(1 == (0x1 & flash_read_status())){}
20000784:	3d75                	jal	20000640 <flash_read_status>
20000786:	8905                	andi	a0,a0,1
20000788:	fd75                	bnez	a0,20000784 <flash_page_program+0x4e>

	ATOMIC_SECTION_END();
2000078a:	300467f3          	csrrsi	a5,mstatus,8
	
}
2000078e:	4082                	lw	ra,0(sp)
20000790:	0111                	addi	sp,sp,4
20000792:	8082                	ret

20000794 <flash_write_less_one_word>:

__RAM_CODE_SECTION
static void flash_write_less_one_word(int addr, int off, char * pdata, int len)
{
20000794:	1131                	addi	sp,sp,-20
20000796:	c622                	sw	s0,12(sp)
20000798:	842e                	mv	s0,a1
	char * ptmp = (char *)wdalignbuf;
	flash_page_read(addr, wdalignbuf, 4);
2000079a:	200025b7          	lui	a1,0x20002
{
2000079e:	c232                	sw	a2,4(sp)
	flash_page_read(addr, wdalignbuf, 4);
200007a0:	c6858593          	addi	a1,a1,-920 # 20001c68 <wdalignbuf>
200007a4:	4611                	li	a2,4
{
200007a6:	c426                	sw	s1,8(sp)
200007a8:	c806                	sw	ra,16(sp)
200007aa:	c02a                	sw	a0,0(sp)
200007ac:	84b6                	mv	s1,a3
	flash_page_read(addr, wdalignbuf, 4);
200007ae:	3f01                	jal	200006be <flash_page_read>

	for (int i = 0; i < len; i++)
200007b0:	4312                	lw	t1,4(sp)
200007b2:	20002737          	lui	a4,0x20002
200007b6:	4781                	li	a5,0
200007b8:	c6870593          	addi	a1,a4,-920 # 20001c68 <wdalignbuf>
200007bc:	0097c963          	blt	a5,s1,200007ce <flash_write_less_one_word+0x3a>
	{
		ptmp[off + i] = pdata[i];
	}

	flash_page_program(addr, wdalignbuf, 4);
}
200007c0:	4432                	lw	s0,12(sp)
	flash_page_program(addr, wdalignbuf, 4);
200007c2:	4502                	lw	a0,0(sp)
}
200007c4:	40c2                	lw	ra,16(sp)
200007c6:	44a2                	lw	s1,8(sp)
	flash_page_program(addr, wdalignbuf, 4);
200007c8:	4611                	li	a2,4
}
200007ca:	0151                	addi	sp,sp,20
	flash_page_program(addr, wdalignbuf, 4);
200007cc:	b7ad                	j	20000736 <flash_page_program>
		ptmp[off + i] = pdata[i];
200007ce:	00f306b3          	add	a3,t1,a5
200007d2:	0006c603          	lbu	a2,0(a3)
200007d6:	00f406b3          	add	a3,s0,a5
200007da:	96ae                	add	a3,a3,a1
200007dc:	00c68023          	sb	a2,0(a3)
	for (int i = 0; i < len; i++)
200007e0:	0785                	addi	a5,a5,1
200007e2:	bfe9                	j	200007bc <flash_write_less_one_word+0x28>

200007e4 <flash_sector_erase.constprop.0>:
void flash_sector_erase(int addr)
200007e4:	1171                	addi	sp,sp,-4
200007e6:	c006                	sw	ra,0(sp)
	ATOMIC_SECTION_BEGIN();
200007e8:	300477f3          	csrrci	a5,mstatus,8
    *(reg32_t*)(REG_CMD_TYPE) = CMD_ONLY;
200007ec:	1f0007b7          	lui	a5,0x1f000
200007f0:	0007a023          	sw	zero,0(a5) # 1f000000 <__etext+0xeffb9fc>
    *(reg32_t*)(REG_CMD_CODE) = 6;
200007f4:	4719                	li	a4,6
200007f6:	c3d8                	sw	a4,4(a5)
    *(reg32_t*)(REG_CMD_REQ ) = 1;
200007f8:	4705                	li	a4,1
200007fa:	cfd8                	sw	a4,28(a5)
    *(reg32_t*)(REG_CMD_TYPE) = CMD_ADDR;
200007fc:	468d                	li	a3,3
200007fe:	c394                	sw	a3,0(a5)
    *(reg32_t*)(REG_CMD_CODE) = 0x20;
20000800:	02000693          	li	a3,32
20000804:	c3d4                	sw	a3,4(a5)
    *(reg32_t*)(REG_CMD_ADDR) = addr;
20000806:	1003c6b7          	lui	a3,0x1003c
2000080a:	c794                	sw	a3,8(a5)
    *(reg32_t*)(REG_CMD_REQ ) = 1;
2000080c:	cfd8                	sw	a4,28(a5)
    while(1 == (0x1 & flash_read_status())){}
2000080e:	3d0d                	jal	20000640 <flash_read_status>
20000810:	8905                	andi	a0,a0,1
20000812:	fd75                	bnez	a0,2000080e <flash_sector_erase.constprop.0+0x2a>
	ATOMIC_SECTION_END();
20000814:	300467f3          	csrrsi	a5,mstatus,8
}
20000818:	4082                	lw	ra,0(sp)
2000081a:	0111                	addi	sp,sp,4
2000081c:	8082                	ret

2000081e <flashProgram.isra.0>:

__RAM_CODE_SECTION
static int flashProgram(char* dst, char *src, int length)
2000081e:	1101                	addi	sp,sp,-32
20000820:	cc22                	sw	s0,24(sp)
20000822:	ca26                	sw	s1,20(sp)
20000824:	872e                	mv	a4,a1
	int dst_addr, src_addr, ua_off, ua_len;

	cur_len_bits = 5;
	rm_len = length;
	dst_addr = (int)dst;
	src_addr = (int)src;
20000826:	842e                	mv	s0,a1
static int flashProgram(char* dst, char *src, int length)
20000828:	ce06                	sw	ra,28(sp)
	ua_off = dst_addr & 0x3;
2000082a:	00357593          	andi	a1,a0,3
static int flashProgram(char* dst, char *src, int length)
2000082e:	84b2                	mv	s1,a2
20000830:	832a                	mv	t1,a0
	ua_len = 4 - ua_off;
	ua_len = (ua_len > rm_len) ? rm_len:ua_len;

	if (ua_off > 0)
20000832:	c19d                	beqz	a1,20000858 <flashProgram.isra.0+0x3a>
	ua_len = 4 - ua_off;
20000834:	4791                	li	a5,4
20000836:	40b78433          	sub	s0,a5,a1
	ua_len = (ua_len > rm_len) ? rm_len:ua_len;
2000083a:	00865363          	bge	a2,s0,20000840 <flashProgram.isra.0+0x22>
2000083e:	8432                	mv	s0,a2
	{
		dst_addr = dst_addr & (~0x3);
20000840:	9971                	andi	a0,a0,-4
		flash_write_less_one_word(dst_addr, ua_off, src, ua_len);
20000842:	86a2                	mv	a3,s0
20000844:	863a                	mv	a2,a4
20000846:	c23a                	sw	a4,4(sp)
20000848:	c02a                	sw	a0,0(sp)
2000084a:	37a9                	jal	20000794 <flash_write_less_one_word>
		rm_len -= ua_len;
		dst_addr += 4; //word aligned
2000084c:	4502                	lw	a0,0(sp)
		src_addr += ua_len;
2000084e:	4712                	lw	a4,4(sp)
		rm_len -= ua_len;
20000850:	8c81                	sub	s1,s1,s0
		dst_addr += 4; //word aligned
20000852:	00450313          	addi	t1,a0,4
		src_addr += ua_len;
20000856:	943a                	add	s0,s0,a4
	}

	while(rm_len >= 4)
	{
		int cur_tms = (rm_len >> cur_len_bits);
		for (int i = 0; i < cur_tms; i++)
20000858:	c002                	sw	zero,0(sp)
2000085a:	4615                	li	a2,5
	while(rm_len >= 4)
2000085c:	468d                	li	a3,3
2000085e:	0296d663          	bge	a3,s1,2000088a <flashProgram.isra.0+0x6c>
		int cur_tms = (rm_len >> cur_len_bits);
20000862:	40c4d7b3          	sra	a5,s1,a2
		{
			int cur_src = src_addr;
			if (0 != (cur_src & 0x3))
			{//not word aligned
				memcpy(wdalignbuf, (void *)src_addr, (1 << cur_len_bits));
20000866:	4685                	li	a3,1
		int cur_tms = (rm_len >> cur_len_bits);
20000868:	c23e                	sw	a5,4(sp)
				memcpy(wdalignbuf, (void *)src_addr, (1 << cur_len_bits));
2000086a:	00c69633          	sll	a2,a3,a2
		for (int i = 0; i < cur_tms; i++)
2000086e:	4281                	li	t0,0
20000870:	4792                	lw	a5,4(sp)
20000872:	02579763          	bne	a5,t0,200008a0 <flashProgram.isra.0+0x82>
20000876:	4782                	lw	a5,0(sp)
			flash_page_program(dst_addr, (int *)cur_src, (1 << cur_len_bits));

			src_addr += (1 << cur_len_bits);
			dst_addr += (1 << cur_len_bits);
		}
	    rm_len = (rm_len & ((1 << cur_len_bits) - 1));
20000878:	167d                	addi	a2,a2,-1
2000087a:	8cf1                	and	s1,s1,a2
2000087c:	00178693          	addi	a3,a5,1
20000880:	4785                	li	a5,1
		if (5 == cur_len_bits)
		{
			cur_len_bits = 2;
20000882:	4609                	li	a2,2
20000884:	c03e                	sw	a5,0(sp)
		if (5 == cur_len_bits)
20000886:	fcc69be3          	bne	a3,a2,2000085c <flashProgram.isra.0+0x3e>
		{
			break;
		}
	}

	if (rm_len > 0)
2000088a:	04905b63          	blez	s1,200008e0 <flashProgram.isra.0+0xc2>
	{
		flash_write_less_one_word(dst_addr, 0, (char *)src_addr, rm_len);
2000088e:	8622                	mv	a2,s0
	}

	return 0;
}
20000890:	4462                	lw	s0,24(sp)
20000892:	40f2                	lw	ra,28(sp)
		flash_write_less_one_word(dst_addr, 0, (char *)src_addr, rm_len);
20000894:	86a6                	mv	a3,s1
}
20000896:	44d2                	lw	s1,20(sp)
		flash_write_less_one_word(dst_addr, 0, (char *)src_addr, rm_len);
20000898:	4581                	li	a1,0
2000089a:	851a                	mv	a0,t1
}
2000089c:	6105                	addi	sp,sp,32
		flash_write_less_one_word(dst_addr, 0, (char *)src_addr, rm_len);
2000089e:	bddd                	j	20000794 <flash_write_less_one_word>
			if (0 != (cur_src & 0x3))
200008a0:	00347693          	andi	a3,s0,3
			int cur_src = src_addr;
200008a4:	85a2                	mv	a1,s0
			if (0 != (cur_src & 0x3))
200008a6:	c28d                	beqz	a3,200008c8 <flashProgram.isra.0+0xaa>
				memcpy(wdalignbuf, (void *)src_addr, (1 << cur_len_bits));
200008a8:	200026b7          	lui	a3,0x20002
200008ac:	c6868693          	addi	a3,a3,-920 # 20001c68 <wdalignbuf>
200008b0:	8536                	mv	a0,a3
200008b2:	c816                	sw	t0,16(sp)
200008b4:	c61a                	sw	t1,12(sp)
200008b6:	c432                	sw	a2,8(sp)
200008b8:	f0004097          	auipc	ra,0xf0004
200008bc:	858080e7          	jalr	-1960(ra) # 10004110 <memcpy>
				cur_src = (int)wdalignbuf;
200008c0:	42c2                	lw	t0,16(sp)
200008c2:	4332                	lw	t1,12(sp)
200008c4:	4622                	lw	a2,8(sp)
200008c6:	85aa                	mv	a1,a0
			flash_page_program(dst_addr, (int *)cur_src, (1 << cur_len_bits));
200008c8:	851a                	mv	a0,t1
200008ca:	c816                	sw	t0,16(sp)
200008cc:	c632                	sw	a2,12(sp)
200008ce:	c41a                	sw	t1,8(sp)
200008d0:	359d                	jal	20000736 <flash_page_program>
			src_addr += (1 << cur_len_bits);
200008d2:	4632                	lw	a2,12(sp)
			dst_addr += (1 << cur_len_bits);
200008d4:	4322                	lw	t1,8(sp)
		for (int i = 0; i < cur_tms; i++)
200008d6:	42c2                	lw	t0,16(sp)
			src_addr += (1 << cur_len_bits);
200008d8:	9432                	add	s0,s0,a2
			dst_addr += (1 << cur_len_bits);
200008da:	9332                	add	t1,t1,a2
		for (int i = 0; i < cur_tms; i++)
200008dc:	0285                	addi	t0,t0,1
200008de:	bf49                	j	20000870 <flashProgram.isra.0+0x52>
}
200008e0:	40f2                	lw	ra,28(sp)
200008e2:	4462                	lw	s0,24(sp)
200008e4:	44d2                	lw	s1,20(sp)
200008e6:	6105                	addi	sp,sp,32
200008e8:	8082                	ret

200008ea <flash_write>:

__RAM_CODE_SECTION
void flash_write(uint32_t addr, uint8_t * buf, uint32_t len)
{
	#ifndef FAKE_FLASH
	flashProgram((char *)addr, (char *)buf,  len);
200008ea:	bf15                	j	2000081e <flashProgram.isra.0>

200008ec <flashRead.isra.0>:
static int flashRead(char* dst, char *src, int length){
200008ec:	fdc10113          	addi	sp,sp,-36
200008f0:	ce22                	sw	s0,28(sp)
200008f2:	cc26                	sw	s1,24(sp)
200008f4:	832e                	mv	t1,a1
	src_addr = (int)src;
200008f6:	84ae                	mv	s1,a1
static int flashRead(char* dst, char *src, int length){
200008f8:	d006                	sw	ra,32(sp)
	ua_off = src_addr & 0x3;
200008fa:	898d                	andi	a1,a1,3
static int flashRead(char* dst, char *src, int length){
200008fc:	87b2                	mv	a5,a2
200008fe:	842a                	mv	s0,a0
	if (ua_off > 0)
20000900:	c585                	beqz	a1,20000928 <flashRead.isra.0+0x3c>
	ua_len = 4 - ua_off;
20000902:	4411                	li	s0,4
20000904:	8c0d                	sub	s0,s0,a1
20000906:	82aa                	mv	t0,a0
	ua_len = (ua_len > rm_len) ? rm_len:ua_len;
20000908:	00865363          	bge	a2,s0,2000090e <flashRead.isra.0+0x22>
2000090c:	8432                	mv	s0,a2
		src_addr = src_addr & (~0x3);
2000090e:	ffc37493          	andi	s1,t1,-4
		flash_read_less_one_word(src_addr, ua_off, dst, ua_len);
20000912:	86a2                	mv	a3,s0
20000914:	8616                	mv	a2,t0
20000916:	8526                	mv	a0,s1
20000918:	c23e                	sw	a5,4(sp)
2000091a:	c016                	sw	t0,0(sp)
2000091c:	3bd1                	jal	200006f0 <flash_read_less_one_word>
		rm_len -= ua_len;
2000091e:	4792                	lw	a5,4(sp)
		dst_addr += ua_len;
20000920:	4282                	lw	t0,0(sp)
		src_addr += 4;  //word aligned
20000922:	0491                	addi	s1,s1,4
		rm_len -= ua_len;
20000924:	8f81                	sub	a5,a5,s0
		dst_addr += ua_len;
20000926:	9416                	add	s0,s0,t0
			cur_len_bits = 2;
20000928:	4695                	li	a3,5
	while(rm_len >= 4)
2000092a:	460d                	li	a2,3
2000092c:	00f64e63          	blt	a2,a5,20000948 <flashRead.isra.0+0x5c>
	if (rm_len > 0)
20000930:	08f05b63          	blez	a5,200009c6 <flashRead.isra.0+0xda>
		flash_read_less_one_word(src_addr, 0, (char *)dst_addr, rm_len);
20000934:	8622                	mv	a2,s0
}
20000936:	4472                	lw	s0,28(sp)
20000938:	5082                	lw	ra,32(sp)
		flash_read_less_one_word(src_addr, 0, (char *)dst_addr, rm_len);
2000093a:	8526                	mv	a0,s1
}
2000093c:	44e2                	lw	s1,24(sp)
		flash_read_less_one_word(src_addr, 0, (char *)dst_addr, rm_len);
2000093e:	86be                	mv	a3,a5
20000940:	4581                	li	a1,0
}
20000942:	02410113          	addi	sp,sp,36
		flash_read_less_one_word(src_addr, 0, (char *)dst_addr, rm_len);
20000946:	b36d                	j	200006f0 <flash_read_less_one_word>
		int cur_tms = (rm_len >> cur_len_bits);
20000948:	40d7d733          	sra	a4,a5,a3
2000094c:	c03a                	sw	a4,0(sp)
		for (int i = 0; i < cur_tms; i++)
2000094e:	4301                	li	t1,0
20000950:	4702                	lw	a4,0(sp)
20000952:	4605                	li	a2,1
20000954:	00671e63          	bne	a4,t1,20000970 <flashRead.isra.0+0x84>
	    rm_len = (rm_len & ((1 << cur_len_bits) - 1));
20000958:	00d61633          	sll	a2,a2,a3
2000095c:	167d                	addi	a2,a2,-1
		if (5 == cur_len_bits)
2000095e:	4595                	li	a1,5
	    rm_len = (rm_len & ((1 << cur_len_bits) - 1));
20000960:	8ff1                	and	a5,a5,a2
20000962:	4611                	li	a2,4
		if (5 == cur_len_bits)
20000964:	04b68f63          	beq	a3,a1,200009c2 <flashRead.isra.0+0xd6>
		else if (4 == cur_len_bits)
20000968:	fcc694e3          	bne	a3,a2,20000930 <flashRead.isra.0+0x44>
			cur_len_bits = 2;
2000096c:	4689                	li	a3,2
2000096e:	bf75                	j	2000092a <flashRead.isra.0+0x3e>
			if (0 != (cur_dst & 0x3))
20000970:	00347513          	andi	a0,s0,3
			int cur_dst = dst_addr;
20000974:	85a2                	mv	a1,s0
			if (0 != (cur_dst & 0x3))
20000976:	c509                	beqz	a0,20000980 <flashRead.isra.0+0x94>
				cur_dst = (int)wdalignbuf;
20000978:	200025b7          	lui	a1,0x20002
2000097c:	c6858593          	addi	a1,a1,-920 # 20001c68 <wdalignbuf>
			flash_page_read(src_addr, (int *)cur_dst, (1 << cur_len_bits));
20000980:	00d61633          	sll	a2,a2,a3
20000984:	8526                	mv	a0,s1
20000986:	ca3e                	sw	a5,20(sp)
20000988:	c81a                	sw	t1,16(sp)
2000098a:	c636                	sw	a3,12(sp)
2000098c:	c432                	sw	a2,8(sp)
2000098e:	c22e                	sw	a1,4(sp)
20000990:	333d                	jal	200006be <flash_page_read>
			src_addr += (1 << cur_len_bits);
20000992:	4622                	lw	a2,8(sp)
			if (cur_dst != dst_addr)
20000994:	4592                	lw	a1,4(sp)
20000996:	46b2                	lw	a3,12(sp)
20000998:	4342                	lw	t1,16(sp)
2000099a:	47d2                	lw	a5,20(sp)
			src_addr += (1 << cur_len_bits);
2000099c:	94b2                	add	s1,s1,a2
			if (cur_dst != dst_addr)
2000099e:	00b40f63          	beq	s0,a1,200009bc <flashRead.isra.0+0xd0>
				memcpy((void *)dst_addr, (void *)cur_dst, (1 << cur_len_bits));
200009a2:	8522                	mv	a0,s0
200009a4:	c83e                	sw	a5,16(sp)
200009a6:	c61a                	sw	t1,12(sp)
200009a8:	c436                	sw	a3,8(sp)
200009aa:	c232                	sw	a2,4(sp)
200009ac:	f0003097          	auipc	ra,0xf0003
200009b0:	764080e7          	jalr	1892(ra) # 10004110 <memcpy>
200009b4:	47c2                	lw	a5,16(sp)
200009b6:	4332                	lw	t1,12(sp)
200009b8:	46a2                	lw	a3,8(sp)
200009ba:	4612                	lw	a2,4(sp)
			dst_addr += (1 << cur_len_bits);
200009bc:	9432                	add	s0,s0,a2
		for (int i = 0; i < cur_tms; i++)
200009be:	0305                	addi	t1,t1,1
200009c0:	bf41                	j	20000950 <flashRead.isra.0+0x64>
			cur_len_bits = 4;
200009c2:	86b2                	mv	a3,a2
200009c4:	b79d                	j	2000092a <flashRead.isra.0+0x3e>
}
200009c6:	5082                	lw	ra,32(sp)
200009c8:	4472                	lw	s0,28(sp)
200009ca:	44e2                	lw	s1,24(sp)
200009cc:	02410113          	addi	sp,sp,36
200009d0:	8082                	ret

200009d2 <flash_read>:
{
200009d2:	87ae                	mv	a5,a1
	flashRead((char *)buf, (char *)addr, len);
200009d4:	85aa                	mv	a1,a0
200009d6:	853e                	mv	a0,a5
200009d8:	bf11                	j	200008ec <flashRead.isra.0>

200009da <RADIO_DMA_Handler>:
{
200009da:	fd810113          	addi	sp,sp,-40
200009de:	d206                	sw	ra,36(sp)
200009e0:	d016                	sw	t0,32(sp)
200009e2:	ce1a                	sw	t1,28(sp)
200009e4:	cc1e                	sw	t2,24(sp)
200009e6:	ca2a                	sw	a0,20(sp)
200009e8:	c82e                	sw	a1,16(sp)
200009ea:	c632                	sw	a2,12(sp)
200009ec:	c436                	sw	a3,8(sp)
200009ee:	c23a                	sw	a4,4(sp)
200009f0:	c03e                	sw	a5,0(sp)
    RF_2G4_RADIO_Handler();
200009f2:	2e61                	jal	20000d8a <RF_2G4_RADIO_Handler>
}
200009f4:	5092                	lw	ra,36(sp)
200009f6:	5282                	lw	t0,32(sp)
200009f8:	4372                	lw	t1,28(sp)
200009fa:	43e2                	lw	t2,24(sp)
200009fc:	4552                	lw	a0,20(sp)
200009fe:	45c2                	lw	a1,16(sp)
20000a00:	4632                	lw	a2,12(sp)
20000a02:	46a2                	lw	a3,8(sp)
20000a04:	4712                	lw	a4,4(sp)
20000a06:	4782                	lw	a5,0(sp)
20000a08:	02810113          	addi	sp,sp,40
20000a0c:	30200073          	mret

20000a10 <GPIO_Handler>:
{
20000a10:	fd410113          	addi	sp,sp,-44
20000a14:	c03e                	sw	a5,0(sp)
	NVIC_EnableIRQ(GPIO_IRQn);

}
uint32_t gpio_get_int_status(void)
{
	return GPIO_INTR->GPIO_MIS;
20000a16:	400107b7          	lui	a5,0x40010
20000a1a:	14078793          	addi	a5,a5,320 # 40010140 <__StackTop+0x2000c140>
20000a1e:	c23a                	sw	a4,4(sp)
20000a20:	5398                	lw	a4,32(a5)
20000a22:	d406                	sw	ra,40(sp)
20000a24:	d216                	sw	t0,36(sp)
20000a26:	d01a                	sw	t1,32(sp)
20000a28:	ce1e                	sw	t2,28(sp)
20000a2a:	cc22                	sw	s0,24(sp)
20000a2c:	ca2a                	sw	a0,20(sp)
20000a2e:	c82e                	sw	a1,16(sp)
20000a30:	c632                	sw	a2,12(sp)
20000a32:	c436                	sw	a3,8(sp)
    if(status & IR_RECEIVER_PIN) {
20000a34:	8b09                	andi	a4,a4,2
20000a36:	c33d                	beqz	a4,20000a9c <GPIO_Handler+0x8c>
}
void gpio_int_clear(uint32_t gpio_bits)
{
	GPIO_INTR->GPIO_MIS |= gpio_bits;;
20000a38:	5398                	lw	a4,32(a5)
    if(current_time >= ir_last_time) {
20000a3a:	20002437          	lui	s0,0x20002
20000a3e:	8b440413          	addi	s0,s0,-1868 # 200018b4 <__data_end__>
20000a42:	00276713          	ori	a4,a4,2
20000a46:	d398                	sw	a4,32(a5)
	GPIO_INTR->GPIO_IS |= gpio_bits;
20000a48:	4b98                	lw	a4,16(a5)
20000a4a:	00276713          	ori	a4,a4,2
20000a4e:	cb98                	sw	a4,16(a5)
    uint32_t current_time =  REG_RD(0x42000104);
20000a50:	420007b7          	lui	a5,0x42000
20000a54:	1047a703          	lw	a4,260(a5) # 42000104 <__StackTop+0x21ffc104>
    if(current_time >= ir_last_time) {
20000a58:	46042783          	lw	a5,1120(s0)
        elapsed = (0xFFFFFFFF - ir_last_time) + current_time + 1;
20000a5c:	46042783          	lw	a5,1120(s0)
    ir_last_time = current_time;
20000a60:	46e42023          	sw	a4,1120(s0)
        elapsed = (0xFFFFFFFF - ir_last_time) + current_time + 1;
20000a64:	40f707b3          	sub	a5,a4,a5
    if(ir_state == 0) {
20000a68:	45844703          	lbu	a4,1112(s0)
20000a6c:	e73d                	bnez	a4,20000ada <GPIO_Handler+0xca>
        if(pulse_time >= NEC_REPEAT_MIN && pulse_time <= NEC_REPEAT_MAX) {
20000a6e:	7779                	lui	a4,0xffffe
20000a70:	0c070713          	addi	a4,a4,192 # ffffe0c0 <__StackTop+0xdfffa0c0>
20000a74:	973e                	add	a4,a4,a5
20000a76:	04f77e63          	bgeu	a4,a5,20000ad2 <GPIO_Handler+0xc2>
20000a7a:	6785                	lui	a5,0x1
20000a7c:	fa078793          	addi	a5,a5,-96 # fa0 <__STACK_SIZE+0xca0>
20000a80:	02e7ed63          	bltu	a5,a4,20000aba <GPIO_Handler+0xaa>
            if(ir_valid_cmd && ir_data_callback) {
20000a84:	46544783          	lbu	a5,1125(s0)
20000a88:	cb91                	beqz	a5,20000a9c <GPIO_Handler+0x8c>
20000a8a:	45042783          	lw	a5,1104(s0)
20000a8e:	c799                	beqz	a5,20000a9c <GPIO_Handler+0x8c>
                ir_data_callback(ir_last_cmd,0x01);
20000a90:	45042783          	lw	a5,1104(s0)
20000a94:	46444503          	lbu	a0,1124(s0)
20000a98:	4585                	li	a1,1
20000a9a:	9782                	jalr	a5
}
20000a9c:	4462                	lw	s0,24(sp)
20000a9e:	50a2                	lw	ra,40(sp)
20000aa0:	5292                	lw	t0,36(sp)
20000aa2:	5302                	lw	t1,32(sp)
20000aa4:	43f2                	lw	t2,28(sp)
20000aa6:	4552                	lw	a0,20(sp)
20000aa8:	45c2                	lw	a1,16(sp)
20000aaa:	4632                	lw	a2,12(sp)
20000aac:	46a2                	lw	a3,8(sp)
20000aae:	4712                	lw	a4,4(sp)
20000ab0:	4782                	lw	a5,0(sp)
20000ab2:	02c10113          	addi	sp,sp,44
20000ab6:	30200073          	mret
        else if(pulse_time >= NEC_LEAD_MIN && pulse_time <= NEC_LEAD_MAX) {
20000aba:	6789                	lui	a5,0x2
20000abc:	1b178793          	addi	a5,a5,433 # 21b1 <__STACK_SIZE+0x1eb1>
20000ac0:	00e7e963          	bltu	a5,a4,20000ad2 <GPIO_Handler+0xc2>
            ir_state = 1;
20000ac4:	4785                	li	a5,1
20000ac6:	44f40c23          	sb	a5,1112(s0)
            ir_bits = 0;
20000aca:	44040ca3          	sb	zero,1113(s0)
            ir_data = 0;
20000ace:	44042e23          	sw	zero,1116(s0)
		ir_lead_callback();
20000ad2:	45442783          	lw	a5,1108(s0)
20000ad6:	9782                	jalr	a5
        return;
20000ad8:	b7d1                	j	20000a9c <GPIO_Handler+0x8c>
    if(ir_state == 1) {
20000ada:	45844703          	lbu	a4,1112(s0)
20000ade:	4605                	li	a2,1
20000ae0:	0ff77693          	zext.b	a3,a4
20000ae4:	fac71ce3          	bne	a4,a2,20000a9c <GPIO_Handler+0x8c>
        if(pulse_time >= NEC_LOGIC1_MIN && pulse_time <= NEC_LOGIC1_MAX) {
20000ae8:	8f878713          	addi	a4,a5,-1800
20000aec:	00f73633          	sltu	a2,a4,a5
20000af0:	08d61e63          	bne	a2,a3,20000b8c <GPIO_Handler+0x17c>
20000af4:	2ee00693          	li	a3,750
20000af8:	08e6ea63          	bltu	a3,a4,20000b8c <GPIO_Handler+0x17c>
            ir_data = (ir_data << 1) | 1;
20000afc:	45c42783          	lw	a5,1116(s0)
20000b00:	0786                	slli	a5,a5,0x1
20000b02:	0017e793          	ori	a5,a5,1
            ir_data = (ir_data << 1);
20000b06:	44f42e23          	sw	a5,1116(s0)
            ir_bits++;
20000b0a:	45944783          	lbu	a5,1113(s0)
20000b0e:	0785                	addi	a5,a5,1
20000b10:	0ff7f793          	zext.b	a5,a5
20000b14:	44f40ca3          	sb	a5,1113(s0)
        if(ir_bits >= 32) {
20000b18:	45944703          	lbu	a4,1113(s0)
20000b1c:	47fd                	li	a5,31
20000b1e:	f6e7ffe3          	bgeu	a5,a4,20000a9c <GPIO_Handler+0x8c>
            uint32_t flipped_data = 0;
20000b22:	4681                	li	a3,0
            for(int i = 0; i < 32; i++) {
20000b24:	4781                	li	a5,0
                if(ir_data & (1 << i))
20000b26:	4585                	li	a1,1
                    flipped_data |= (1 << (31 - i));
20000b28:	80000537          	lui	a0,0x80000
            for(int i = 0; i < 32; i++) {
20000b2c:	02000613          	li	a2,32
                if(ir_data & (1 << i))
20000b30:	45c42303          	lw	t1,1116(s0)
20000b34:	00f59733          	sll	a4,a1,a5
20000b38:	00677733          	and	a4,a4,t1
20000b3c:	c701                	beqz	a4,20000b44 <GPIO_Handler+0x134>
                    flipped_data |= (1 << (31 - i));
20000b3e:	00f55733          	srl	a4,a0,a5
20000b42:	8ed9                	or	a3,a3,a4
            for(int i = 0; i < 32; i++) {
20000b44:	0785                	addi	a5,a5,1
20000b46:	fec795e3          	bne	a5,a2,20000b30 <GPIO_Handler+0x120>
            ir_data = flipped_data;
20000b4a:	40040713          	addi	a4,s0,1024
20000b4e:	cf74                	sw	a3,92(a4)
            uint16_t addr = (ir_data<<8 & 0xFF00)|(ir_data>>8 & 0xFF);
20000b50:	4f7c                	lw	a5,92(a4)
20000b52:	4f7c                	lw	a5,92(a4)
            uint8_t cmd = (ir_data >> 16) & 0xFF;
20000b54:	4f7c                	lw	a5,92(a4)
            uint8_t cmd_inv = (ir_data >> 24) & 0xFF;
20000b56:	4f78                	lw	a4,92(a4)
            if((cmd ^ cmd_inv) == 0xFF) {
20000b58:	0ff00693          	li	a3,255
            uint8_t cmd = (ir_data >> 16) & 0xFF;
20000b5c:	83c1                	srli	a5,a5,0x10
20000b5e:	0ff7f793          	zext.b	a5,a5
            uint8_t cmd_inv = (ir_data >> 24) & 0xFF;
20000b62:	8361                	srli	a4,a4,0x18
            if((cmd ^ cmd_inv) == 0xFF) {
20000b64:	8f3d                	xor	a4,a4,a5
20000b66:	02d71063          	bne	a4,a3,20000b86 <GPIO_Handler+0x176>
                    ir_last_cmd = cmd;
20000b6a:	46f40223          	sb	a5,1124(s0)
                    ir_valid_cmd = 1; // 标记有有效命令
20000b6e:	4785                	li	a5,1
20000b70:	46f402a3          	sb	a5,1125(s0)
                    if(ir_data_callback) {
20000b74:	45042783          	lw	a5,1104(s0)
20000b78:	c799                	beqz	a5,20000b86 <GPIO_Handler+0x176>
                        ir_data_callback(ir_data,0x00);
20000b7a:	45042783          	lw	a5,1104(s0)
20000b7e:	45c42503          	lw	a0,1116(s0)
20000b82:	4581                	li	a1,0
20000b84:	9782                	jalr	a5
            ir_state = 0;
20000b86:	44040c23          	sb	zero,1112(s0)
20000b8a:	bf09                	j	20000a9c <GPIO_Handler+0x8c>
        } else if(pulse_time >= NEC_LOGIC0_MIN && pulse_time <= NEC_LOGIC0_MAX) {
20000b8c:	c7c78713          	addi	a4,a5,-900
20000b90:	fef77be3          	bgeu	a4,a5,20000b86 <GPIO_Handler+0x176>
20000b94:	25800793          	li	a5,600
20000b98:	fee7e7e3          	bltu	a5,a4,20000b86 <GPIO_Handler+0x176>
            ir_data = (ir_data << 1);
20000b9c:	45c42783          	lw	a5,1116(s0)
20000ba0:	0786                	slli	a5,a5,0x1
20000ba2:	b795                	j	20000b06 <GPIO_Handler+0xf6>

20000ba4 <rf_2g4_rx_handler>:
	               ((uint32_t)rx_data[18] << 24) | ((uint32_t)rx_data[19] << 16) |
20000ba4:	01254703          	lbu	a4,18(a0) # 80000012 <__StackTop+0x5fffc012>
20000ba8:	01354783          	lbu	a5,19(a0)
	event_queue[write_idx].type = EVENT_BLE;
20000bac:	20002337          	lui	t1,0x20002
20000bb0:	0762                	slli	a4,a4,0x18
20000bb2:	07c2                	slli	a5,a5,0x10
20000bb4:	8f5d                	or	a4,a4,a5
	               ((uint32_t)rx_data[20] << 8)  |  (uint32_t)rx_data[21],
20000bb6:	01554783          	lbu	a5,21(a0)
20000bba:	8b430313          	addi	t1,t1,-1868 # 200018b4 <__data_end__>
	event_send_ble(rx_data[15], rx_data[17], rx_data[16],
20000bbe:	00f54583          	lbu	a1,15(a0)
20000bc2:	8f5d                	or	a4,a4,a5
	               ((uint32_t)rx_data[20] << 8)  |  (uint32_t)rx_data[21],
20000bc4:	01454783          	lbu	a5,20(a0)
	event_send_ble(rx_data[15], rx_data[17], rx_data[16],
20000bc8:	01154603          	lbu	a2,17(a0)
20000bcc:	01054683          	lbu	a3,16(a0)
20000bd0:	01654283          	lbu	t0,22(a0)
20000bd4:	28934503          	lbu	a0,649(t1)
	               ((uint32_t)rx_data[20] << 8)  |  (uint32_t)rx_data[21],
20000bd8:	07a2                	slli	a5,a5,0x8
	event_send_ble(rx_data[15], rx_data[17], rx_data[16],
20000bda:	8f5d                	or	a4,a4,a5
20000bdc:	47b1                	li	a5,12
20000bde:	02f507b3          	mul	a5,a0,a5
20000be2:	438d                	li	t2,3
	write_idx = (write_idx + 1) % EVENT_QUEUE_MAX;
20000be4:	0505                	addi	a0,a0,1
	event_queue[write_idx].type = EVENT_BLE;
20000be6:	979a                	add	a5,a5,t1
20000be8:	28778623          	sb	t2,652(a5)
	event_queue[write_idx].data = payload;
20000bec:	28e7a823          	sw	a4,656(a5)
	event_queue[write_idx].group = group;
20000bf0:	28b78a23          	sb	a1,660(a5)
	event_queue[write_idx].ev = ev;
20000bf4:	28c78aa3          	sb	a2,661(a5)
	event_queue[write_idx].id = id;
20000bf8:	28d78b23          	sb	a3,662(a5)
	event_queue[write_idx].press = press;
20000bfc:	28578ba3          	sb	t0,663(a5)
	write_idx = (write_idx + 1) % EVENT_QUEUE_MAX;
20000c00:	47d1                	li	a5,20
20000c02:	02f56533          	rem	a0,a0,a5
20000c06:	28a304a3          	sb	a0,649(t1)
}
20000c0a:	8082                	ret

20000c0c <poweron_unused_gpio_mask_parse_and_set>:
20000c0c:	1171                	addi	sp,sp,-4
20000c0e:	c022                	sw	s0,0(sp)
20000c10:	40010337          	lui	t1,0x40010
20000c14:	03032703          	lw	a4,48(t1) # 40010030 <__StackTop+0x2000c030>
20000c18:	fff54793          	not	a5,a0
20000c1c:	8ff9                	and	a5,a5,a4
20000c1e:	02f32823          	sw	a5,48(t1)
20000c22:	20030313          	addi	t1,t1,512
20000c26:	4291                	li	t0,4
20000c28:	40010437          	lui	s0,0x40010
20000c2c:	21840413          	addi	s0,s0,536 # 40010218 <__StackTop+0x2000c218>
20000c30:	a025                	j	20000c58 <poweron_unused_gpio_mask_parse_and_set+0x4c>
20000c32:	8105                	srli	a0,a0,0x1
20000c34:	0722                	slli	a4,a4,0x8
20000c36:	06a2                	slli	a3,a3,0x8
20000c38:	0785                	addi	a5,a5,1
20000c3a:	00578a63          	beq	a5,t0,20000c4e <poweron_unused_gpio_mask_parse_and_set+0x42>
20000c3e:	00157593          	andi	a1,a0,1
20000c42:	d9e5                	beqz	a1,20000c32 <poweron_unused_gpio_mask_parse_and_set+0x26>
20000c44:	fff74593          	not	a1,a4
20000c48:	8e6d                	and	a2,a2,a1
20000c4a:	8e55                	or	a2,a2,a3
20000c4c:	b7dd                	j	20000c32 <poweron_unused_gpio_mask_parse_and_set+0x26>
20000c4e:	00c3a023          	sw	a2,0(t2)
20000c52:	0311                	addi	t1,t1,4
20000c54:	00830b63          	beq	t1,s0,20000c6a <poweron_unused_gpio_mask_parse_and_set+0x5e>
20000c58:	839a                	mv	t2,t1
20000c5a:	00032603          	lw	a2,0(t1)
20000c5e:	0a000693          	li	a3,160
20000c62:	0ff00713          	li	a4,255
20000c66:	4781                	li	a5,0
20000c68:	bfd9                	j	20000c3e <poweron_unused_gpio_mask_parse_and_set+0x32>
20000c6a:	4402                	lw	s0,0(sp)
20000c6c:	0111                	addi	sp,sp,4
20000c6e:	8082                	ret

20000c70 <delay_us>:
20000c70:	1171                	addi	sp,sp,-4
20000c72:	420007b7          	lui	a5,0x42000
20000c76:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
20000c7a:	c03e                	sw	a5,0(sp)
20000c7c:	420006b7          	lui	a3,0x42000
20000c80:	1046a783          	lw	a5,260(a3) # 42000104 <__StackTop+0x21ffc104>
20000c84:	4702                	lw	a4,0(sp)
20000c86:	8f99                	sub	a5,a5,a4
20000c88:	fea7ece3          	bltu	a5,a0,20000c80 <delay_us+0x10>
20000c8c:	0111                	addi	sp,sp,4
20000c8e:	8082                	ret

20000c90 <delay_ms>:
20000c90:	1171                	addi	sp,sp,-4
20000c92:	c006                	sw	ra,0(sp)
20000c94:	3e800793          	li	a5,1000
20000c98:	02f50533          	mul	a0,a0,a5
20000c9c:	3fd1                	jal	20000c70 <delay_us>
20000c9e:	4082                	lw	ra,0(sp)
20000ca0:	0111                	addi	sp,sp,4
20000ca2:	8082                	ret

20000ca4 <omw_svc_2g4_update_rx_to>:
20000ca4:	200027b7          	lui	a5,0x20002
20000ca8:	eec78793          	addi	a5,a5,-276 # 20001eec <rf_2g4_rx_pkt_desc>
20000cac:	0007a023          	sw	zero,0(a5)
20000cb0:	0542                	slli	a0,a0,0x10
20000cb2:	09056513          	ori	a0,a0,144
20000cb6:	c3c8                	sw	a0,4(a5)
20000cb8:	8082                	ret

20000cba <omw_svc_2g4_set_access_word>:
20000cba:	1131                	addi	sp,sp,-20
20000cbc:	c806                	sw	ra,16(sp)
20000cbe:	c622                	sw	s0,12(sp)
20000cc0:	c426                	sw	s1,8(sp)
20000cc2:	200027b7          	lui	a5,0x20002
20000cc6:	eaa7a223          	sw	a0,-348(a5) # 20001ea4 <rf_2g4_mgr+0x4>
20000cca:	420007b7          	lui	a5,0x42000
20000cce:	4fbc                	lw	a5,88(a5)
20000cd0:	83a1                	srli	a5,a5,0x8
20000cd2:	8b85                	andi	a5,a5,1
20000cd4:	c7d1                	beqz	a5,20000d60 <omw_svc_2g4_set_access_word+0xa6>
20000cd6:	4401                	li	s0,0
20000cd8:	200004b7          	lui	s1,0x20000
20000cdc:	200027b7          	lui	a5,0x20002
20000ce0:	ea078793          	addi	a5,a5,-352 # 20001ea0 <rf_2g4_mgr>
20000ce4:	c23e                	sw	a5,4(sp)
20000ce6:	2304a783          	lw	a5,560(s1) # 20000230 <reversed_access>
20000cea:	97a2                	add	a5,a5,s0
20000cec:	c03e                	sw	a5,0(sp)
20000cee:	4712                	lw	a4,4(sp)
20000cf0:	008707b3          	add	a5,a4,s0
20000cf4:	0047c503          	lbu	a0,4(a5)
20000cf8:	f0002097          	auipc	ra,0xf0002
20000cfc:	4c2080e7          	jalr	1218(ra) # 100031ba <reverse8>
20000d00:	4782                	lw	a5,0(sp)
20000d02:	00a78023          	sb	a0,0(a5)
20000d06:	0405                	addi	s0,s0,1
20000d08:	4791                	li	a5,4
20000d0a:	fcf41ee3          	bne	s0,a5,20000ce6 <omw_svc_2g4_set_access_word+0x2c>
20000d0e:	200007b7          	lui	a5,0x20000
20000d12:	2307a783          	lw	a5,560(a5) # 20000230 <reversed_access>
20000d16:	4398                	lw	a4,0(a5)
20000d18:	420007b7          	lui	a5,0x42000
20000d1c:	08e7a023          	sw	a4,128(a5) # 42000080 <__StackTop+0x21ffc080>
20000d20:	200027b7          	lui	a5,0x20002
20000d24:	ea47c783          	lbu	a5,-348(a5) # 20001ea4 <rf_2g4_mgr+0x4>
20000d28:	8b85                	andi	a5,a5,1
20000d2a:	40f007b3          	neg	a5,a5
20000d2e:	fab7f793          	andi	a5,a5,-85
20000d32:	0aa78793          	addi	a5,a5,170
20000d36:	200026b7          	lui	a3,0x20002
20000d3a:	edc68693          	addi	a3,a3,-292 # 20001edc <rf_2g4_preamble>
20000d3e:	0ff7f793          	zext.b	a5,a5
20000d42:	00879713          	slli	a4,a5,0x8
20000d46:	97ba                	add	a5,a5,a4
20000d48:	01079713          	slli	a4,a5,0x10
20000d4c:	97ba                	add	a5,a5,a4
20000d4e:	c29c                	sw	a5,0(a3)
20000d50:	c2dc                	sw	a5,4(a3)
20000d52:	c69c                	sw	a5,8(a3)
20000d54:	c6dc                	sw	a5,12(a3)
20000d56:	40c2                	lw	ra,16(sp)
20000d58:	4432                	lw	s0,12(sp)
20000d5a:	44a2                	lw	s1,8(sp)
20000d5c:	0151                	addi	sp,sp,20
20000d5e:	8082                	ret
20000d60:	420007b7          	lui	a5,0x42000
20000d64:	08a7a023          	sw	a0,128(a5) # 42000080 <__StackTop+0x21ffc080>
20000d68:	bf65                	j	20000d20 <omw_svc_2g4_set_access_word+0x66>

20000d6a <omw_svc_2g4_get_sync_time>:
20000d6a:	420007b7          	lui	a5,0x42000
20000d6e:	5fc8                	lw	a0,60(a5)
20000d70:	8082                	ret

20000d72 <omw_svc_2g4_get_pend_time>:
20000d72:	420007b7          	lui	a5,0x42000
20000d76:	43a8                	lw	a0,64(a5)
20000d78:	8082                	ret

20000d7a <omw_svc_24g_is_txrx_idle>:
20000d7a:	420007b7          	lui	a5,0x42000
20000d7e:	43c8                	lw	a0,4(a5)
20000d80:	8909                	andi	a0,a0,2
20000d82:	8082                	ret
20000d84:	8082                	ret
20000d86:	8082                	ret

20000d88 <omw_svc_24g_sync_end>:
20000d88:	8082                	ret

20000d8a <RF_2G4_RADIO_Handler>:
20000d8a:	1141                	addi	sp,sp,-16
20000d8c:	c606                	sw	ra,12(sp)
20000d8e:	c422                	sw	s0,8(sp)
20000d90:	c226                	sw	s1,4(sp)
20000d92:	420007b7          	lui	a5,0x42000
20000d96:	4705                	li	a4,1
20000d98:	06e78223          	sb	a4,100(a5) # 42000064 <__StackTop+0x21ffc064>
20000d9c:	43c0                	lw	s0,4(a5)
20000d9e:	01041793          	slli	a5,s0,0x10
20000da2:	83c1                	srli	a5,a5,0x10
20000da4:	c03e                	sw	a5,0(sp)
20000da6:	00847493          	andi	s1,s0,8
20000daa:	8811                	andi	s0,s0,4
20000dac:	200007b7          	lui	a5,0x20000
20000db0:	22c7c783          	lbu	a5,556(a5) # 2000022c <is_rx>
20000db4:	0ff7f793          	zext.b	a5,a5
20000db8:	cfdd                	beqz	a5,20000e76 <RF_2G4_RADIO_Handler+0xec>
20000dba:	200027b7          	lui	a5,0x20002
20000dbe:	e997c783          	lbu	a5,-359(a5) # 20001e99 <is_sync>
20000dc2:	0ff7f793          	zext.b	a5,a5
20000dc6:	ebc5                	bnez	a5,20000e76 <RF_2G4_RADIO_Handler+0xec>
20000dc8:	04049a63          	bnez	s1,20000e1c <RF_2G4_RADIO_Handler+0x92>
20000dcc:	200027b7          	lui	a5,0x20002
20000dd0:	f607ac23          	sw	zero,-136(a5) # 20001f78 <rf_stop_desc>
20000dd4:	42001737          	lui	a4,0x42001
20000dd8:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
20000ddc:	0ff7f793          	zext.b	a5,a5
20000de0:	20002637          	lui	a2,0x20002
20000de4:	f6f62e23          	sw	a5,-132(a2) # 20001f7c <rssi>
20000de8:	1ec74783          	lbu	a5,492(a4)
20000dec:	0ff7f793          	zext.b	a5,a5
20000df0:	200026b7          	lui	a3,0x20002
20000df4:	f8f6a023          	sw	a5,-128(a3) # 20001f80 <rx_gain>
20000df8:	00070023          	sb	zero,0(a4)
20000dfc:	420007b7          	lui	a5,0x42000
20000e00:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
20000e04:	200027b7          	lui	a5,0x20002
20000e08:	f747c783          	lbu	a5,-140(a5) # 20001f74 <rf_2g4_wait_ack>
20000e0c:	4705                	li	a4,1
20000e0e:	0ae79763          	bne	a5,a4,20000ebc <RF_2G4_RADIO_Handler+0x132>
20000e12:	200027b7          	lui	a5,0x20002
20000e16:	f6078a23          	sb	zero,-140(a5) # 20001f74 <rf_2g4_wait_ack>
20000e1a:	a8e9                	j	20000ef4 <RF_2G4_RADIO_Handler+0x16a>
20000e1c:	37b5                	jal	20000d88 <omw_svc_24g_sync_end>
20000e1e:	200027b7          	lui	a5,0x20002
20000e22:	4705                	li	a4,1
20000e24:	e8e78ca3          	sb	a4,-359(a5) # 20001e99 <is_sync>
20000e28:	4782                	lw	a5,0(sp)
20000e2a:	8b89                	andi	a5,a5,2
20000e2c:	cbfd                	beqz	a5,20000f22 <RF_2G4_RADIO_Handler+0x198>
20000e2e:	200027b7          	lui	a5,0x20002
20000e32:	f607ac23          	sw	zero,-136(a5) # 20001f78 <rf_stop_desc>
20000e36:	42001737          	lui	a4,0x42001
20000e3a:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
20000e3e:	0ff7f793          	zext.b	a5,a5
20000e42:	20002637          	lui	a2,0x20002
20000e46:	f6f62e23          	sw	a5,-132(a2) # 20001f7c <rssi>
20000e4a:	1ec74783          	lbu	a5,492(a4)
20000e4e:	0ff7f793          	zext.b	a5,a5
20000e52:	200026b7          	lui	a3,0x20002
20000e56:	f8f6a023          	sw	a5,-128(a3) # 20001f80 <rx_gain>
20000e5a:	00070023          	sb	zero,0(a4)
20000e5e:	420007b7          	lui	a5,0x42000
20000e62:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
20000e66:	200027b7          	lui	a5,0x20002
20000e6a:	f747c783          	lbu	a5,-140(a5) # 20001f74 <rf_2g4_wait_ack>
20000e6e:	4705                	li	a4,1
20000e70:	04e79663          	bne	a5,a4,20000ebc <RF_2G4_RADIO_Handler+0x132>
20000e74:	a0ad                	j	20000ede <RF_2G4_RADIO_Handler+0x154>
20000e76:	200027b7          	lui	a5,0x20002
20000e7a:	f607ac23          	sw	zero,-136(a5) # 20001f78 <rf_stop_desc>
20000e7e:	42001737          	lui	a4,0x42001
20000e82:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
20000e86:	0ff7f793          	zext.b	a5,a5
20000e8a:	20002637          	lui	a2,0x20002
20000e8e:	f6f62e23          	sw	a5,-132(a2) # 20001f7c <rssi>
20000e92:	1ec74783          	lbu	a5,492(a4)
20000e96:	0ff7f793          	zext.b	a5,a5
20000e9a:	200026b7          	lui	a3,0x20002
20000e9e:	f8f6a023          	sw	a5,-128(a3) # 20001f80 <rx_gain>
20000ea2:	00070023          	sb	zero,0(a4)
20000ea6:	420007b7          	lui	a5,0x42000
20000eaa:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
20000eae:	200027b7          	lui	a5,0x20002
20000eb2:	f747c783          	lbu	a5,-140(a5) # 20001f74 <rf_2g4_wait_ack>
20000eb6:	4705                	li	a4,1
20000eb8:	02e78263          	beq	a5,a4,20000edc <RF_2G4_RADIO_Handler+0x152>
20000ebc:	4709                	li	a4,2
20000ebe:	06e78763          	beq	a5,a4,20000f2c <RF_2G4_RADIO_Handler+0x1a2>
20000ec2:	470d                	li	a4,3
20000ec4:	08e78263          	beq	a5,a4,20000f48 <RF_2G4_RADIO_Handler+0x1be>
20000ec8:	200027b7          	lui	a5,0x20002
20000ecc:	eb27c783          	lbu	a5,-334(a5) # 20001eb2 <rf_2g4_mgr+0x12>
20000ed0:	c3d5                	beqz	a5,20000f74 <RF_2G4_RADIO_Handler+0x1ea>
20000ed2:	0a048963          	beqz	s1,20000f84 <RF_2G4_RADIO_Handler+0x1fa>
20000ed6:	0a041763          	bnez	s0,20000f84 <RF_2G4_RADIO_Handler+0x1fa>
20000eda:	a871                	j	20000f76 <RF_2G4_RADIO_Handler+0x1ec>
20000edc:	d89d                	beqz	s1,20000e12 <RF_2G4_RADIO_Handler+0x88>
20000ede:	200027b7          	lui	a5,0x20002
20000ee2:	f6078a23          	sb	zero,-140(a5) # 20001f74 <rf_2g4_wait_ack>
20000ee6:	200027b7          	lui	a5,0x20002
20000eea:	ea078793          	addi	a5,a5,-352 # 20001ea0 <rf_2g4_mgr>
20000eee:	4705                	li	a4,1
20000ef0:	02e78823          	sb	a4,48(a5)
20000ef4:	200027b7          	lui	a5,0x20002
20000ef8:	ea078793          	addi	a5,a5,-352 # 20001ea0 <rf_2g4_mgr>
20000efc:	020787a3          	sb	zero,47(a5)
20000f00:	200007b7          	lui	a5,0x20000
20000f04:	22c7c783          	lbu	a5,556(a5) # 2000022c <is_rx>
20000f08:	0ff7f793          	zext.b	a5,a5
20000f0c:	c3b9                	beqz	a5,20000f52 <RF_2G4_RADIO_Handler+0x1c8>
20000f0e:	200007b7          	lui	a5,0x20000
20000f12:	22078623          	sb	zero,556(a5) # 2000022c <is_rx>
20000f16:	4505                	li	a0,1
20000f18:	c099                	beqz	s1,20000f1e <RF_2G4_RADIO_Handler+0x194>
20000f1a:	00803533          	snez	a0,s0
20000f1e:	0fd000ef          	jal	2000181a <omw_svc_24g_rx_end>
20000f22:	40b2                	lw	ra,12(sp)
20000f24:	4422                	lw	s0,8(sp)
20000f26:	4492                	lw	s1,4(sp)
20000f28:	0141                	addi	sp,sp,16
20000f2a:	8082                	ret
20000f2c:	200027b7          	lui	a5,0x20002
20000f30:	eb27c783          	lbu	a5,-334(a5) # 20001eb2 <rf_2g4_mgr+0x12>
20000f34:	c395                	beqz	a5,20000f58 <RF_2G4_RADIO_Handler+0x1ce>
20000f36:	00048463          	beqz	s1,20000f3e <RF_2G4_RADIO_Handler+0x1b4>
20000f3a:	02040063          	beqz	s0,20000f5a <RF_2G4_RADIO_Handler+0x1d0>
20000f3e:	200027b7          	lui	a5,0x20002
20000f42:	f6078a23          	sb	zero,-140(a5) # 20001f74 <rf_2g4_wait_ack>
20000f46:	b77d                	j	20000ef4 <RF_2G4_RADIO_Handler+0x16a>
20000f48:	200027b7          	lui	a5,0x20002
20000f4c:	f6078a23          	sb	zero,-140(a5) # 20001f74 <rf_2g4_wait_ack>
20000f50:	b755                	j	20000ef4 <RF_2G4_RADIO_Handler+0x16a>
20000f52:	0b5000ef          	jal	20001806 <omw_svc_24g_tx_end>
20000f56:	b7f1                	j	20000f22 <RF_2G4_RADIO_Handler+0x198>
20000f58:	d0fd                	beqz	s1,20000f3e <RF_2G4_RADIO_Handler+0x1b4>
20000f5a:	200027b7          	lui	a5,0x20002
20000f5e:	470d                	li	a4,3
20000f60:	f6e78a23          	sb	a4,-140(a5) # 20001f74 <rf_2g4_wait_ack>
20000f64:	200027b7          	lui	a5,0x20002
20000f68:	ea078793          	addi	a5,a5,-352 # 20001ea0 <rf_2g4_mgr>
20000f6c:	4705                	li	a4,1
20000f6e:	02e78823          	sb	a4,48(a5)
20000f72:	b779                	j	20000f00 <RF_2G4_RADIO_Handler+0x176>
20000f74:	c881                	beqz	s1,20000f84 <RF_2G4_RADIO_Handler+0x1fa>
20000f76:	200027b7          	lui	a5,0x20002
20000f7a:	ea078793          	addi	a5,a5,-352 # 20001ea0 <rf_2g4_mgr>
20000f7e:	4705                	li	a4,1
20000f80:	02e78823          	sb	a4,48(a5)
20000f84:	200027b7          	lui	a5,0x20002
20000f88:	f747c783          	lbu	a5,-140(a5) # 20001f74 <rf_2g4_wait_ack>
20000f8c:	fbb5                	bnez	a5,20000f00 <RF_2G4_RADIO_Handler+0x176>
20000f8e:	b79d                	j	20000ef4 <RF_2G4_RADIO_Handler+0x16a>

20000f90 <omw_svc_2g4_rx_data>:
20000f90:	1151                	addi	sp,sp,-12
20000f92:	c406                	sw	ra,8(sp)
20000f94:	c222                	sw	s0,4(sp)
20000f96:	c026                	sw	s1,0(sp)
20000f98:	87ae                	mv	a5,a1
20000f9a:	4405                	li	s0,1
20000f9c:	20002737          	lui	a4,0x20002
20000fa0:	ea070713          	addi	a4,a4,-352 # 20001ea0 <rf_2g4_mgr>
20000fa4:	028707a3          	sb	s0,47(a4)
20000fa8:	20000737          	lui	a4,0x20000
20000fac:	22870623          	sb	s0,556(a4) # 2000022c <is_rx>
20000fb0:	20002737          	lui	a4,0x20002
20000fb4:	e8070ca3          	sb	zero,-359(a4) # 20001e99 <is_sync>
20000fb8:	20002737          	lui	a4,0x20002
20000fbc:	e9874703          	lbu	a4,-360(a4) # 20001e98 <autolen_pkt_desc_offset>
20000fc0:	0709                	addi	a4,a4,2
20000fc2:	0ff77713          	zext.b	a4,a4
20000fc6:	00371593          	slli	a1,a4,0x3
20000fca:	20002737          	lui	a4,0x20002
20000fce:	eec70713          	addi	a4,a4,-276 # 20001eec <rf_2g4_rx_pkt_desc>
20000fd2:	972e                	add	a4,a4,a1
20000fd4:	c308                	sw	a0,0(a4)
20000fd6:	078e                	slli	a5,a5,0x3
20000fd8:	17fd                	addi	a5,a5,-1
20000fda:	07c2                	slli	a5,a5,0x10
20000fdc:	00475583          	lhu	a1,4(a4)
20000fe0:	8fcd                	or	a5,a5,a1
20000fe2:	c35c                	sw	a5,4(a4)
20000fe4:	06c2                	slli	a3,a3,0x10
20000fe6:	82c1                	srli	a3,a3,0x10
20000fe8:	420004b7          	lui	s1,0x42000
20000fec:	00d49a23          	sh	a3,20(s1) # 42000014 <__StackTop+0x21ffc014>
20000ff0:	85b2                	mv	a1,a2
20000ff2:	20000537          	lui	a0,0x20000
20000ff6:	4c050513          	addi	a0,a0,1216 # 200004c0 <rf_common_desc_rx_setfreq>
20000ffa:	240d                	jal	2000121c <RADIO_CommonDescInit_SetFreq>
20000ffc:	20002737          	lui	a4,0x20002
20001000:	200007b7          	lui	a5,0x20000
20001004:	2a478793          	addi	a5,a5,676 # 200002a4 <rf_call_desc_list_rx_process+0x38>
20001008:	f6f72c23          	sw	a5,-136(a4) # 20001f78 <rf_stop_desc>
2000100c:	200007b7          	lui	a5,0x20000
20001010:	23478793          	addi	a5,a5,564 # 20000234 <rf_2g4_call_desc_list_rx>
20001014:	c4dc                	sw	a5,12(s1)
20001016:	c080                	sw	s0,0(s1)
20001018:	40a2                	lw	ra,8(sp)
2000101a:	4412                	lw	s0,4(sp)
2000101c:	4482                	lw	s1,0(sp)
2000101e:	0131                	addi	sp,sp,12
20001020:	8082                	ret

20001022 <omw_svc_2g4_tx_data>:
20001022:	1151                	addi	sp,sp,-12
20001024:	c406                	sw	ra,8(sp)
20001026:	c222                	sw	s0,4(sp)
20001028:	c026                	sw	s1,0(sp)
2000102a:	8436                	mv	s0,a3
2000102c:	4485                	li	s1,1
2000102e:	20002737          	lui	a4,0x20002
20001032:	ea070713          	addi	a4,a4,-352 # 20001ea0 <rf_2g4_mgr>
20001036:	029707a3          	sb	s1,47(a4)
2000103a:	20000737          	lui	a4,0x20000
2000103e:	22070623          	sb	zero,556(a4) # 2000022c <is_rx>
20001042:	20002737          	lui	a4,0x20002
20001046:	e9874703          	lbu	a4,-360(a4) # 20001e98 <autolen_pkt_desc_offset>
2000104a:	0709                	addi	a4,a4,2
2000104c:	0ff77713          	zext.b	a4,a4
20001050:	200026b7          	lui	a3,0x20002
20001054:	f2b69823          	sh	a1,-208(a3) # 20001f30 <rf_2g4_trans_len>
20001058:	00371693          	slli	a3,a4,0x3
2000105c:	20002737          	lui	a4,0x20002
20001060:	f3470713          	addi	a4,a4,-204 # 20001f34 <rf_2g4_tx_pkt_desc>
20001064:	9736                	add	a4,a4,a3
20001066:	c308                	sw	a0,0(a4)
20001068:	00359793          	slli	a5,a1,0x3
2000106c:	17fd                	addi	a5,a5,-1
2000106e:	07c2                	slli	a5,a5,0x10
20001070:	00475683          	lhu	a3,4(a4)
20001074:	8fd5                	or	a5,a5,a3
20001076:	c35c                	sw	a5,4(a4)
20001078:	85b2                	mv	a1,a2
2000107a:	20000537          	lui	a0,0x20000
2000107e:	55050513          	addi	a0,a0,1360 # 20000550 <rf_common_desc_tx_setfreq>
20001082:	2a69                	jal	2000121c <RADIO_CommonDescInit_SetFreq>
20001084:	20002737          	lui	a4,0x20002
20001088:	200007b7          	lui	a5,0x20000
2000108c:	30478793          	addi	a5,a5,772 # 20000304 <rf_call_desc_list_tx_process+0x48>
20001090:	f6f72c23          	sw	a5,-136(a4) # 20001f78 <rf_stop_desc>
20001094:	0442                	slli	s0,s0,0x10
20001096:	8041                	srli	s0,s0,0x10
20001098:	420007b7          	lui	a5,0x42000
2000109c:	00879a23          	sh	s0,20(a5) # 42000014 <__StackTop+0x21ffc014>
200010a0:	20000737          	lui	a4,0x20000
200010a4:	24c70713          	addi	a4,a4,588 # 2000024c <rf_2g4_call_desc_list_tx>
200010a8:	c7d8                	sw	a4,12(a5)
200010aa:	30047773          	csrrci	a4,mstatus,8
200010ae:	c384                	sw	s1,0(a5)
200010b0:	30071073          	csrw	mstatus,a4
200010b4:	40a2                	lw	ra,8(sp)
200010b6:	4412                	lw	s0,4(sp)
200010b8:	4482                	lw	s1,0(sp)
200010ba:	0131                	addi	sp,sp,12
200010bc:	8082                	ret

200010be <omw_svc_2g4_set_idle>:
200010be:	420007b7          	lui	a5,0x42000
200010c2:	4709                	li	a4,2
200010c4:	c398                	sw	a4,0(a5)
200010c6:	200027b7          	lui	a5,0x20002
200010ca:	f787a503          	lw	a0,-136(a5) # 20001f78 <rf_stop_desc>
200010ce:	cd19                	beqz	a0,200010ec <omw_svc_2g4_set_idle+0x2e>
200010d0:	1151                	addi	sp,sp,-12
200010d2:	c406                	sw	ra,8(sp)
200010d4:	2625                	jal	200013fc <start_await_dma>
200010d6:	200027b7          	lui	a5,0x20002
200010da:	ea078793          	addi	a5,a5,-352 # 20001ea0 <rf_2g4_mgr>
200010de:	020787a3          	sb	zero,47(a5)
200010e2:	02078823          	sb	zero,48(a5)
200010e6:	40a2                	lw	ra,8(sp)
200010e8:	0131                	addi	sp,sp,12
200010ea:	8082                	ret
200010ec:	200027b7          	lui	a5,0x20002
200010f0:	ea078793          	addi	a5,a5,-352 # 20001ea0 <rf_2g4_mgr>
200010f4:	020787a3          	sb	zero,47(a5)
200010f8:	02078823          	sb	zero,48(a5)
200010fc:	8082                	ret

200010fe <RADIO_DescInit_Freq>:
200010fe:	1141                	addi	sp,sp,-16
20001100:	c606                	sw	ra,12(sp)
20001102:	c422                	sw	s0,8(sp)
20001104:	c226                	sw	s1,4(sp)
20001106:	84aa                	mv	s1,a0
20001108:	00b5d713          	srli	a4,a1,0xb
2000110c:	06400793          	li	a5,100
20001110:	02f707b3          	mul	a5,a4,a5
20001114:	e399                	bnez	a5,2000111a <RADIO_DescInit_Freq+0x1c>
20001116:	3e800793          	li	a5,1000
2000111a:	7ff5f593          	andi	a1,a1,2047
2000111e:	02f58533          	mul	a0,a1,a5
20001122:	670d                	lui	a4,0x3
20001124:	ee070713          	addi	a4,a4,-288 # 2ee0 <__STACK_SIZE+0x2be0>
20001128:	02e54433          	div	s0,a0,a4
2000112c:	0c540413          	addi	s0,s0,197
20001130:	0442                	slli	s0,s0,0x10
20001132:	8041                	srli	s0,s0,0x10
20001134:	02f74733          	div	a4,a4,a5
20001138:	02e5e5b3          	rem	a1,a1,a4
2000113c:	02f585b3          	mul	a1,a1,a5
20001140:	67d5                	lui	a5,0x15
20001142:	55578793          	addi	a5,a5,1365 # 15555 <log_dbg.c.84ce4ea3+0xc6d>
20001146:	02f585b3          	mul	a1,a1,a5
2000114a:	3e800793          	li	a5,1000
2000114e:	02f5c7b3          	div	a5,a1,a5
20001152:	c03e                	sw	a5,0(sp)
20001154:	200007b7          	lui	a5,0x20000
20001158:	4c078793          	addi	a5,a5,1216 # 200004c0 <rf_common_desc_rx_setfreq>
2000115c:	04f48463          	beq	s1,a5,200011a4 <RADIO_DescInit_Freq+0xa6>
20001160:	200027b7          	lui	a5,0x20002
20001164:	ea27c783          	lbu	a5,-350(a5) # 20001ea2 <rf_2g4_mgr+0x2>
20001168:	85be                	mv	a1,a5
2000116a:	4709                	li	a4,2
2000116c:	00f77363          	bgeu	a4,a5,20001172 <RADIO_DescInit_Freq+0x74>
20001170:	4589                	li	a1,2
20001172:	7d000793          	li	a5,2000
20001176:	02f54533          	div	a0,a0,a5
2000117a:	0ff5f593          	zext.b	a1,a1
2000117e:	0ff57513          	zext.b	a0,a0
20001182:	2e51                	jal	20001516 <RF_OnChip_Cfg_KVCO_Cal_val>
20001184:	4681                	li	a3,0
20001186:	4701                	li	a4,0
20001188:	01441793          	slli	a5,s0,0x14
2000118c:	4602                	lw	a2,0(sp)
2000118e:	8fd1                	or	a5,a5,a2
20001190:	8f99                	sub	a5,a5,a4
20001192:	8385                	srli	a5,a5,0x1
20001194:	8fd5                	or	a5,a5,a3
20001196:	c09c                	sw	a5,0(s1)
20001198:	8526                	mv	a0,s1
2000119a:	40b2                	lw	ra,12(sp)
2000119c:	4422                	lw	s0,8(sp)
2000119e:	4492                	lw	s1,4(sp)
200011a0:	0141                	addi	sp,sp,16
200011a2:	8082                	ret
200011a4:	200027b7          	lui	a5,0x20002
200011a8:	ea27c703          	lbu	a4,-350(a5) # 20001ea2 <rf_2g4_mgr+0x2>
200011ac:	4785                	li	a5,1
200011ae:	02f70f63          	beq	a4,a5,200011ec <RADIO_DescInit_Freq+0xee>
200011b2:	420026b7          	lui	a3,0x42002
200011b6:	0cc6a783          	lw	a5,204(a3) # 420020cc <__StackTop+0x21ffe0cc>
200011ba:	ffd00737          	lui	a4,0xffd00
200011be:	cff70713          	addi	a4,a4,-769 # ffcffcff <__StackTop+0xdfcfbcff>
200011c2:	8ff9                	and	a5,a5,a4
200011c4:	00300737          	lui	a4,0x300
200011c8:	30070713          	addi	a4,a4,768 # 300300 <__ROM_SIZE+0x2c0300>
200011cc:	8fd9                	or	a5,a5,a4
200011ce:	0cf6a623          	sw	a5,204(a3)
200011d2:	200027b7          	lui	a5,0x20002
200011d6:	ea27c703          	lbu	a4,-350(a5) # 20001ea2 <rf_2g4_mgr+0x2>
200011da:	4785                	li	a5,1
200011dc:	02f70963          	beq	a4,a5,2000120e <RADIO_DescInit_Freq+0x110>
200011e0:	800006b7          	lui	a3,0x80000
200011e4:	67d5                	lui	a5,0x15
200011e6:	55578713          	addi	a4,a5,1365 # 15555 <log_dbg.c.84ce4ea3+0xc6d>
200011ea:	bf79                	j	20001188 <RADIO_DescInit_Freq+0x8a>
200011ec:	420026b7          	lui	a3,0x42002
200011f0:	0cc6a783          	lw	a5,204(a3) # 420020cc <__StackTop+0x21ffe0cc>
200011f4:	ffd00737          	lui	a4,0xffd00
200011f8:	cff70713          	addi	a4,a4,-769 # ffcffcff <__StackTop+0xdfcfbcff>
200011fc:	8ff9                	and	a5,a5,a4
200011fe:	00300737          	lui	a4,0x300
20001202:	30070713          	addi	a4,a4,768 # 300300 <__ROM_SIZE+0x2c0300>
20001206:	8fd9                	or	a5,a5,a4
20001208:	0cf6a623          	sw	a5,204(a3)
2000120c:	b7d9                	j	200011d2 <RADIO_DescInit_Freq+0xd4>
2000120e:	800006b7          	lui	a3,0x80000
20001212:	0002b737          	lui	a4,0x2b
20001216:	aab70713          	addi	a4,a4,-1365 # 2aaab <hal_clock.c.088e3e55+0x15528>
2000121a:	b7bd                	j	20001188 <RADIO_DescInit_Freq+0x8a>

2000121c <RADIO_CommonDescInit_SetFreq>:
2000121c:	1151                	addi	sp,sp,-12
2000121e:	c406                	sw	ra,8(sp)
20001220:	4601                	li	a2,0
20001222:	3df1                	jal	200010fe <RADIO_DescInit_Freq>
20001224:	40a2                	lw	ra,8(sp)
20001226:	0131                	addi	sp,sp,12
20001228:	8082                	ret

2000122a <omw_rf_set_high_perf_apply>:
2000122a:	200027b7          	lui	a5,0x20002
2000122e:	fdd7c783          	lbu	a5,-35(a5) # 20001fdd <is_high_perf>
20001232:	0ff7f793          	zext.b	a5,a5
20001236:	c7c5                	beqz	a5,200012de <omw_rf_set_high_perf_apply+0xb4>
20001238:	200027b7          	lui	a5,0x20002
2000123c:	fdc7c783          	lbu	a5,-36(a5) # 20001fdc <is_add_rf_aon_adda_vc>
20001240:	ef99                	bnez	a5,2000125e <omw_rf_set_high_perf_apply+0x34>
20001242:	200027b7          	lui	a5,0x20002
20001246:	fe078793          	addi	a5,a5,-32 # 20001fe0 <g_rf_cfg>
2000124a:	0057c703          	lbu	a4,5(a5)
2000124e:	0709                	addi	a4,a4,2
20001250:	00e782a3          	sb	a4,5(a5)
20001254:	200027b7          	lui	a5,0x20002
20001258:	4705                	li	a4,1
2000125a:	fce78e23          	sb	a4,-36(a5) # 20001fdc <is_add_rf_aon_adda_vc>
2000125e:	420027b7          	lui	a5,0x42002
20001262:	57b8                	lw	a4,104(a5)
20001264:	9b41                	andi	a4,a4,-16
20001266:	00476713          	ori	a4,a4,4
2000126a:	d7b8                	sw	a4,104(a5)
2000126c:	57f8                	lw	a4,108(a5)
2000126e:	9b41                	andi	a4,a4,-16
20001270:	00776713          	ori	a4,a4,7
20001274:	d7f8                	sw	a4,108(a5)
20001276:	5bb8                	lw	a4,112(a5)
20001278:	9b41                	andi	a4,a4,-16
2000127a:	00776713          	ori	a4,a4,7
2000127e:	dbb8                	sw	a4,112(a5)
20001280:	5bf8                	lw	a4,116(a5)
20001282:	9b41                	andi	a4,a4,-16
20001284:	00776713          	ori	a4,a4,7
20001288:	dbf8                	sw	a4,116(a5)
2000128a:	5fb8                	lw	a4,120(a5)
2000128c:	9b41                	andi	a4,a4,-16
2000128e:	00776713          	ori	a4,a4,7
20001292:	dfb8                	sw	a4,120(a5)
20001294:	5ff0                	lw	a2,124(a5)
20001296:	76fd                	lui	a3,0xfffff
20001298:	0ff68693          	addi	a3,a3,255 # fffff0ff <__StackTop+0xdfffb0ff>
2000129c:	8e75                	and	a2,a2,a3
2000129e:	6705                	lui	a4,0x1
200012a0:	80070713          	addi	a4,a4,-2048 # 800 <__STACK_SIZE+0x500>
200012a4:	8e59                	or	a2,a2,a4
200012a6:	dff0                	sw	a2,124(a5)
200012a8:	0807a603          	lw	a2,128(a5) # 42002080 <__StackTop+0x21ffe080>
200012ac:	8e75                	and	a2,a2,a3
200012ae:	8e59                	or	a2,a2,a4
200012b0:	08c7a023          	sw	a2,128(a5)
200012b4:	0847a603          	lw	a2,132(a5)
200012b8:	8e75                	and	a2,a2,a3
200012ba:	8e59                	or	a2,a2,a4
200012bc:	08c7a223          	sw	a2,132(a5)
200012c0:	0887a603          	lw	a2,136(a5)
200012c4:	8ef1                	and	a3,a3,a2
200012c6:	8f55                	or	a4,a4,a3
200012c8:	08e7a423          	sw	a4,136(a5)
200012cc:	0c87a703          	lw	a4,200(a5)
200012d0:	8ff77713          	andi	a4,a4,-1793
200012d4:	20076713          	ori	a4,a4,512
200012d8:	0ce7a423          	sw	a4,200(a5)
200012dc:	8082                	ret
200012de:	420027b7          	lui	a5,0x42002
200012e2:	57b8                	lw	a4,104(a5)
200012e4:	9b41                	andi	a4,a4,-16
200012e6:	00476713          	ori	a4,a4,4
200012ea:	d7b8                	sw	a4,104(a5)
200012ec:	57f8                	lw	a4,108(a5)
200012ee:	9b41                	andi	a4,a4,-16
200012f0:	00776713          	ori	a4,a4,7
200012f4:	d7f8                	sw	a4,108(a5)
200012f6:	5bb8                	lw	a4,112(a5)
200012f8:	9b41                	andi	a4,a4,-16
200012fa:	00776713          	ori	a4,a4,7
200012fe:	dbb8                	sw	a4,112(a5)
20001300:	5bf8                	lw	a4,116(a5)
20001302:	9b41                	andi	a4,a4,-16
20001304:	00776713          	ori	a4,a4,7
20001308:	dbf8                	sw	a4,116(a5)
2000130a:	5fb8                	lw	a4,120(a5)
2000130c:	9b41                	andi	a4,a4,-16
2000130e:	00776713          	ori	a4,a4,7
20001312:	dfb8                	sw	a4,120(a5)
20001314:	5ff4                	lw	a3,124(a5)
20001316:	777d                	lui	a4,0xfffff
20001318:	0ff70713          	addi	a4,a4,255 # fffff0ff <__StackTop+0xdfffb0ff>
2000131c:	8ef9                	and	a3,a3,a4
2000131e:	2006e693          	ori	a3,a3,512
20001322:	dff4                	sw	a3,124(a5)
20001324:	0807a683          	lw	a3,128(a5) # 42002080 <__StackTop+0x21ffe080>
20001328:	8ef9                	and	a3,a3,a4
2000132a:	2006e693          	ori	a3,a3,512
2000132e:	08d7a023          	sw	a3,128(a5)
20001332:	0847a683          	lw	a3,132(a5)
20001336:	8ef9                	and	a3,a3,a4
20001338:	2006e693          	ori	a3,a3,512
2000133c:	08d7a223          	sw	a3,132(a5)
20001340:	0887a683          	lw	a3,136(a5)
20001344:	8f75                	and	a4,a4,a3
20001346:	20076713          	ori	a4,a4,512
2000134a:	08e7a423          	sw	a4,136(a5)
2000134e:	0c87a703          	lw	a4,200(a5)
20001352:	8ff77713          	andi	a4,a4,-1793
20001356:	20076713          	ori	a4,a4,512
2000135a:	0ce7a423          	sw	a4,200(a5)
2000135e:	8082                	ret

20001360 <_rf_kvco_read_y>:
20001360:	1151                	addi	sp,sp,-12
20001362:	c406                	sw	ra,8(sp)
20001364:	c222                	sw	s0,4(sp)
20001366:	42002437          	lui	s0,0x42002
2000136a:	0cc42783          	lw	a5,204(s0) # 420020cc <__StackTop+0x21ffe0cc>
2000136e:	10000737          	lui	a4,0x10000
20001372:	8fd9                	or	a5,a5,a4
20001374:	0cf42623          	sw	a5,204(s0)
20001378:	0cc42783          	lw	a5,204(s0)
2000137c:	f0000737          	lui	a4,0xf0000
20001380:	177d                	addi	a4,a4,-1 # efffffff <__StackTop+0xcfffbfff>
20001382:	8ff9                	and	a5,a5,a4
20001384:	0cf42623          	sw	a5,204(s0)
20001388:	4785                	li	a5,1
2000138a:	cc1c                	sw	a5,24(s0)
2000138c:	4795                	li	a5,5
2000138e:	cc1c                	sw	a5,24(s0)
20001390:	03000793          	li	a5,48
20001394:	02f55533          	divu	a0,a0,a5
20001398:	0515                	addi	a0,a0,5
2000139a:	0542                	slli	a0,a0,0x10
2000139c:	8141                	srli	a0,a0,0x10
2000139e:	38c9                	jal	20000c70 <delay_us>
200013a0:	0f042503          	lw	a0,240(s0)
200013a4:	052e                	slli	a0,a0,0xb
200013a6:	812d                	srli	a0,a0,0xb
200013a8:	40a2                	lw	ra,8(sp)
200013aa:	4412                	lw	s0,4(sp)
200013ac:	0131                	addi	sp,sp,12
200013ae:	8082                	ret

200013b0 <trigger_gpadc_temp_sampling>:
200013b0:	1151                	addi	sp,sp,-12
200013b2:	c406                	sw	ra,8(sp)
200013b4:	c222                	sw	s0,4(sp)
200013b6:	420027b7          	lui	a5,0x42002
200013ba:	43d8                	lw	a4,4(a5)
200013bc:	00176713          	ori	a4,a4,1
200013c0:	c3d8                	sw	a4,4(a5)
200013c2:	40040437          	lui	s0,0x40040
200013c6:	4709                	li	a4,2
200013c8:	c018                	sw	a4,0(s0)
200013ca:	0e87a703          	lw	a4,232(a5) # 420020e8 <__StackTop+0x21ffe0e8>
200013ce:	00176713          	ori	a4,a4,1
200013d2:	0ee7a423          	sw	a4,232(a5)
200013d6:	08800793          	li	a5,136
200013da:	c05c                	sw	a5,4(s0)
200013dc:	6791                	lui	a5,0x4
200013de:	0789                	addi	a5,a5,2 # 4002 <__RAM_SIZE+0x2>
200013e0:	d03c                	sw	a5,96(s0)
200013e2:	30f00793          	li	a5,783
200013e6:	d83c                	sw	a5,112(s0)
200013e8:	4511                	li	a0,4
200013ea:	3059                	jal	20000c70 <delay_us>
200013ec:	800047b7          	lui	a5,0x80004
200013f0:	0789                	addi	a5,a5,2 # 80004002 <__StackTop+0x60000002>
200013f2:	d03c                	sw	a5,96(s0)
200013f4:	40a2                	lw	ra,8(sp)
200013f6:	4412                	lw	s0,4(sp)
200013f8:	0131                	addi	sp,sp,12
200013fa:	8082                	ret

200013fc <start_await_dma>:
200013fc:	420007b7          	lui	a5,0x42000
20001400:	06078023          	sb	zero,96(a5) # 42000060 <__StackTop+0x21ffc060>
20001404:	c7c8                	sw	a0,12(a5)
20001406:	4705                	li	a4,1
20001408:	c398                	sw	a4,0(a5)
2000140a:	42000737          	lui	a4,0x42000
2000140e:	06474783          	lbu	a5,100(a4) # 42000064 <__StackTop+0x21ffc064>
20001412:	0ff7f793          	zext.b	a5,a5
20001416:	dfe5                	beqz	a5,2000140e <start_await_dma+0x12>
20001418:	420007b7          	lui	a5,0x42000
2000141c:	4705                	li	a4,1
2000141e:	06e78223          	sb	a4,100(a5) # 42000064 <__StackTop+0x21ffc064>
20001422:	06e78023          	sb	a4,96(a5)
20001426:	8082                	ret

20001428 <calc_hp_offset_at_curr_temp>:
20001428:	200027b7          	lui	a5,0x20002
2000142c:	fb87a783          	lw	a5,-72(a5) # 20001fb8 <aon_tick.0>
20001430:	cb99                	beqz	a5,20001446 <calc_hp_offset_at_curr_temp+0x1e>
20001432:	40000737          	lui	a4,0x40000
20001436:	0b072703          	lw	a4,176(a4) # 400000b0 <__StackTop+0x1fffc0b0>
2000143a:	8f1d                	sub	a4,a4,a5
2000143c:	000287b7          	lui	a5,0x28
20001440:	17ed                	addi	a5,a5,-5 # 27ffb <hal_clock.c.088e3e55+0x12a78>
20001442:	0ce7f963          	bgeu	a5,a4,20001514 <calc_hp_offset_at_curr_temp+0xec>
20001446:	1101                	addi	sp,sp,-32
20001448:	ce06                	sw	ra,28(sp)
2000144a:	cc22                	sw	s0,24(sp)
2000144c:	ca26                	sw	s1,20(sp)
2000144e:	400807b7          	lui	a5,0x40080
20001452:	47d4                	lw	a3,12(a5)
20001454:	40040437          	lui	s0,0x40040
20001458:	4018                	lw	a4,0(s0)
2000145a:	c03a                	sw	a4,0(sp)
2000145c:	4050                	lw	a2,4(s0)
2000145e:	c232                	sw	a2,4(sp)
20001460:	502c                	lw	a1,96(s0)
20001462:	c42e                	sw	a1,8(sp)
20001464:	47d8                	lw	a4,12(a5)
20001466:	00876713          	ori	a4,a4,8
2000146a:	c7d8                	sw	a4,12(a5)
2000146c:	5828                	lw	a0,112(s0)
2000146e:	c62a                	sw	a0,12(sp)
20001470:	40000637          	lui	a2,0x40000
20001474:	560c                	lw	a1,40(a2)
20001476:	5838                	lw	a4,112(s0)
20001478:	00176713          	ori	a4,a4,1
2000147c:	d838                	sw	a4,112(s0)
2000147e:	420024b7          	lui	s1,0x42002
20001482:	3ff00713          	li	a4,1023
20001486:	c0d8                	sw	a4,4(s1)
20001488:	6721                	lui	a4,0x8
2000148a:	c82e                	sw	a1,16(sp)
2000148c:	8f4d                	or	a4,a4,a1
2000148e:	d618                	sw	a4,40(a2)
20001490:	c7d4                	sw	a3,12(a5)
20001492:	3f39                	jal	200013b0 <trigger_gpadc_temp_sampling>
20001494:	4521                	li	a0,8
20001496:	fdaff0ef          	jal	20000c70 <delay_us>
2000149a:	547c                	lw	a5,108(s0)
2000149c:	20002737          	lui	a4,0x20002
200014a0:	fe874703          	lbu	a4,-24(a4) # 20001fe8 <g_rf_cfg+0x8>
200014a4:	8f99                	sub	a5,a5,a4
200014a6:	0791                	addi	a5,a5,4 # 40080004 <__StackTop+0x2007c004>
200014a8:	4037d713          	srai	a4,a5,0x3
200014ac:	200027b7          	lui	a5,0x20002
200014b0:	e7c7a783          	lw	a5,-388(a5) # 20001e7c <g_otp_cfg+0x2c>
200014b4:	83bd                	srli	a5,a5,0xf
200014b6:	8bfd                	andi	a5,a5,31
200014b8:	02e787b3          	mul	a5,a5,a4
200014bc:	0795                	addi	a5,a5,5
200014be:	4729                	li	a4,10
200014c0:	02e7c7b3          	div	a5,a5,a4
200014c4:	20002737          	lui	a4,0x20002
200014c8:	fcf72c23          	sw	a5,-40(a4) # 20001fd8 <g_hp_offset>
200014cc:	400006b7          	lui	a3,0x40000
200014d0:	0b06a703          	lw	a4,176(a3) # 400000b0 <__StackTop+0x1fffc0b0>
200014d4:	200027b7          	lui	a5,0x20002
200014d8:	fae7ac23          	sw	a4,-72(a5) # 20001fb8 <aon_tick.0>
200014dc:	0e84a783          	lw	a5,232(s1) # 420020e8 <__StackTop+0x21ffe0e8>
200014e0:	9bf9                	andi	a5,a5,-2
200014e2:	0ef4a423          	sw	a5,232(s1)
200014e6:	06042023          	sw	zero,96(s0) # 40040060 <__StackTop+0x2003c060>
200014ea:	06042823          	sw	zero,112(s0)
200014ee:	40dc                	lw	a5,4(s1)
200014f0:	9bf9                	andi	a5,a5,-2
200014f2:	c0dc                	sw	a5,4(s1)
200014f4:	4702                	lw	a4,0(sp)
200014f6:	c018                	sw	a4,0(s0)
200014f8:	4612                	lw	a2,4(sp)
200014fa:	c050                	sw	a2,4(s0)
200014fc:	47a2                	lw	a5,8(sp)
200014fe:	d03c                	sw	a5,96(s0)
20001500:	4532                	lw	a0,12(sp)
20001502:	d828                	sw	a0,112(s0)
20001504:	45c2                	lw	a1,16(sp)
20001506:	d68c                	sw	a1,40(a3)
20001508:	547c                	lw	a5,108(s0)
2000150a:	40f2                	lw	ra,28(sp)
2000150c:	4462                	lw	s0,24(sp)
2000150e:	44d2                	lw	s1,20(sp)
20001510:	6105                	addi	sp,sp,32
20001512:	8082                	ret
20001514:	8082                	ret

20001516 <RF_OnChip_Cfg_KVCO_Cal_val>:
20001516:	1171                	addi	sp,sp,-4
20001518:	6785                	lui	a5,0x1
2000151a:	80478793          	addi	a5,a5,-2044 # 804 <__STACK_SIZE+0x504>
2000151e:	00f11023          	sh	a5,0(sp)
20001522:	4789                	li	a5,2
20001524:	00f10123          	sb	a5,2(sp)
20001528:	832e                	mv	t1,a1
2000152a:	005c                	addi	a5,sp,4
2000152c:	97ae                	add	a5,a5,a1
2000152e:	ffc78603          	lb	a2,-4(a5)
20001532:	47c9                	li	a5,18
20001534:	06a7e263          	bltu	a5,a0,20001598 <RF_OnChip_Cfg_KVCO_Cal_val+0x82>
20001538:	47a1                	li	a5,8
2000153a:	00a7e763          	bltu	a5,a0,20001548 <RF_OnChip_Cfg_KVCO_Cal_val+0x32>
2000153e:	00161713          	slli	a4,a2,0x1
20001542:	01871613          	slli	a2,a4,0x18
20001546:	8661                	srai	a2,a2,0x18
20001548:	4785                	li	a5,1
2000154a:	10f58d63          	beq	a1,a5,20001664 <RF_OnChip_Cfg_KVCO_Cal_val+0x14e>
2000154e:	4581                	li	a1,0
20001550:	00159793          	slli	a5,a1,0x1
20001554:	97ae                	add	a5,a5,a1
20001556:	200025b7          	lui	a1,0x20002
2000155a:	fcc58593          	addi	a1,a1,-52 # 20001fcc <g_hp>
2000155e:	95be                	add	a1,a1,a5
20001560:	959a                	add	a1,a1,t1
20001562:	0005c703          	lbu	a4,0(a1)
20001566:	200027b7          	lui	a5,0x20002
2000156a:	fd87a683          	lw	a3,-40(a5) # 20001fd8 <g_hp_offset>
2000156e:	96ba                	add	a3,a3,a4
20001570:	420015b7          	lui	a1,0x42001
20001574:	5188                	lw	a0,32(a1)
20001576:	77c1                	lui	a5,0xffff0
20001578:	8d7d                	and	a0,a0,a5
2000157a:	20000737          	lui	a4,0x20000
2000157e:	3bc70713          	addi	a4,a4,956 # 200003bc <g_lp>
20001582:	971a                	add	a4,a4,t1
20001584:	00074783          	lbu	a5,0(a4)
20001588:	07a2                	slli	a5,a5,0x8
2000158a:	00d60733          	add	a4,a2,a3
2000158e:	8fd9                	or	a5,a5,a4
20001590:	8fc9                	or	a5,a5,a0
20001592:	d19c                	sw	a5,32(a1)
20001594:	0111                	addi	sp,sp,4
20001596:	8082                	ret
20001598:	03a00793          	li	a5,58
2000159c:	02a7f563          	bgeu	a5,a0,200015c6 <RF_OnChip_Cfg_KVCO_Cal_val+0xb0>
200015a0:	04400793          	li	a5,68
200015a4:	00a7f763          	bgeu	a5,a0,200015b2 <RF_OnChip_Cfg_KVCO_Cal_val+0x9c>
200015a8:	00161713          	slli	a4,a2,0x1
200015ac:	01871613          	slli	a2,a4,0x18
200015b0:	8661                	srai	a2,a2,0x18
200015b2:	40c00733          	neg	a4,a2
200015b6:	01871613          	slli	a2,a4,0x18
200015ba:	8661                	srai	a2,a2,0x18
200015bc:	4785                	li	a5,1
200015be:	04f58963          	beq	a1,a5,20001610 <RF_OnChip_Cfg_KVCO_Cal_val+0xfa>
200015c2:	4589                	li	a1,2
200015c4:	b771                	j	20001550 <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
200015c6:	fed50793          	addi	a5,a0,-19
200015ca:	0ff7f793          	zext.b	a5,a5
200015ce:	4735                	li	a4,13
200015d0:	00f77b63          	bgeu	a4,a5,200015e6 <RF_OnChip_Cfg_KVCO_Cal_val+0xd0>
200015d4:	4769                	li	a4,26
200015d6:	0af76463          	bltu	a4,a5,2000167e <RF_OnChip_Cfg_KVCO_Cal_val+0x168>
200015da:	4705                	li	a4,1
200015dc:	00e58f63          	beq	a1,a4,200015fa <RF_OnChip_Cfg_KVCO_Cal_val+0xe4>
200015e0:	4601                	li	a2,0
200015e2:	4585                	li	a1,1
200015e4:	b7b5                	j	20001550 <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
200015e6:	4705                	li	a4,1
200015e8:	00e58563          	beq	a1,a4,200015f2 <RF_OnChip_Cfg_KVCO_Cal_val+0xdc>
200015ec:	4601                	li	a2,0
200015ee:	4581                	li	a1,0
200015f0:	b785                	j	20001550 <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
200015f2:	4711                	li	a4,4
200015f4:	06f77563          	bgeu	a4,a5,2000165e <RF_OnChip_Cfg_KVCO_Cal_val+0x148>
200015f8:	4581                	li	a1,0
200015fa:	fdf50513          	addi	a0,a0,-33
200015fe:	0ff57513          	zext.b	a0,a0
20001602:	470d                	li	a4,3
20001604:	4601                	li	a2,0
20001606:	06a77063          	bgeu	a4,a0,20001666 <RF_OnChip_Cfg_KVCO_Cal_val+0x150>
2000160a:	a031                	j	20001616 <RF_OnChip_Cfg_KVCO_Cal_val+0x100>
2000160c:	4589                	li	a1,2
2000160e:	b7f5                	j	200015fa <RF_OnChip_Cfg_KVCO_Cal_val+0xe4>
20001610:	02800793          	li	a5,40
20001614:	4589                	li	a1,2
20001616:	fe578713          	addi	a4,a5,-27 # fffeffe5 <__StackTop+0xdffebfe5>
2000161a:	0ff77713          	zext.b	a4,a4
2000161e:	468d                	li	a3,3
20001620:	04e6f363          	bgeu	a3,a4,20001666 <RF_OnChip_Cfg_KVCO_Cal_val+0x150>
20001624:	ff678713          	addi	a4,a5,-10
20001628:	0ff77713          	zext.b	a4,a4
2000162c:	468d                	li	a3,3
2000162e:	00e6fc63          	bgeu	a3,a4,20001646 <RF_OnChip_Cfg_KVCO_Cal_val+0x130>
20001632:	fe978713          	addi	a4,a5,-23
20001636:	0ff77713          	zext.b	a4,a4
2000163a:	00e6f663          	bgeu	a3,a4,20001646 <RF_OnChip_Cfg_KVCO_Cal_val+0x130>
2000163e:	02300713          	li	a4,35
20001642:	f0f777e3          	bgeu	a4,a5,20001550 <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
20001646:	00159793          	slli	a5,a1,0x1
2000164a:	97ae                	add	a5,a5,a1
2000164c:	200025b7          	lui	a1,0x20002
20001650:	fcc58593          	addi	a1,a1,-52 # 20001fcc <g_hp>
20001654:	95be                	add	a1,a1,a5
20001656:	0015c703          	lbu	a4,1(a1)
2000165a:	1779                	addi	a4,a4,-2
2000165c:	b729                	j	20001566 <RF_OnChip_Cfg_KVCO_Cal_val+0x50>
2000165e:	4601                	li	a2,0
20001660:	4581                	li	a1,0
20001662:	a011                	j	20001666 <RF_OnChip_Cfg_KVCO_Cal_val+0x150>
20001664:	4581                	li	a1,0
20001666:	00159793          	slli	a5,a1,0x1
2000166a:	97ae                	add	a5,a5,a1
2000166c:	200025b7          	lui	a1,0x20002
20001670:	fcc58593          	addi	a1,a1,-52 # 20001fcc <g_hp>
20001674:	95be                	add	a1,a1,a5
20001676:	0015c703          	lbu	a4,1(a1)
2000167a:	0709                	addi	a4,a4,2
2000167c:	b5ed                	j	20001566 <RF_OnChip_Cfg_KVCO_Cal_val+0x50>
2000167e:	4705                	li	a4,1
20001680:	f8e586e3          	beq	a1,a4,2000160c <RF_OnChip_Cfg_KVCO_Cal_val+0xf6>
20001684:	4601                	li	a2,0
20001686:	4589                	li	a1,2
20001688:	b5e1                	j	20001550 <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>

2000168a <RF_OnChip_Corner_Cal_Cfg>:
2000168a:	1151                	addi	sp,sp,-12
2000168c:	c406                	sw	ra,8(sp)
2000168e:	28dd                	jal	20001784 <omw_rf_cal_apply_core>
20001690:	40a2                	lw	ra,8(sp)
20001692:	0131                	addi	sp,sp,12
20001694:	8082                	ret

20001696 <RF_OnChip_DCOC_Cal_Bw_Cfg>:
20001696:	200027b7          	lui	a5,0x20002
2000169a:	fc87c783          	lbu	a5,-56(a5) # 20001fc8 <cur_bw>
2000169e:	00a78663          	beq	a5,a0,200016aa <RF_OnChip_DCOC_Cal_Bw_Cfg+0x14>
200016a2:	200027b7          	lui	a5,0x20002
200016a6:	fca78423          	sb	a0,-56(a5) # 20001fc8 <cur_bw>
200016aa:	8082                	ret

200016ac <RF_OnChip_DCOC_Cal_Cfg>:
200016ac:	200027b7          	lui	a5,0x20002
200016b0:	577d                	li	a4,-1
200016b2:	fce78423          	sb	a4,-56(a5) # 20001fc8 <cur_bw>
200016b6:	8082                	ret

200016b8 <RF_OnChip_RC_Cal_Cfg>:
200016b8:	8082                	ret

200016ba <RF_OnChip_KVCO_Cal_Cfg>:
200016ba:	8082                	ret

200016bc <RF_OnChip_Base_Init>:
200016bc:	1151                	addi	sp,sp,-12
200016be:	c406                	sw	ra,8(sp)
200016c0:	c222                	sw	s0,4(sp)
200016c2:	c026                	sw	s1,0(sp)
200016c4:	42002437          	lui	s0,0x42002
200016c8:	441c                	lw	a5,8(s0)
200016ca:	fc07f793          	andi	a5,a5,-64
200016ce:	01e7e793          	ori	a5,a5,30
200016d2:	c41c                	sw	a5,8(s0)
200016d4:	479d                	li	a5,7
200016d6:	c85c                	sw	a5,20(s0)
200016d8:	4c5c                	lw	a5,28(s0)
200016da:	7771                	lui	a4,0xffffc
200016dc:	0741                	addi	a4,a4,16 # ffffc010 <__StackTop+0xdfff8010>
200016de:	8ff9                	and	a5,a5,a4
200016e0:	6711                	lui	a4,0x4
200016e2:	f8870713          	addi	a4,a4,-120 # 3f88 <__STACK_SIZE+0x3c88>
200016e6:	8fd9                	or	a5,a5,a4
200016e8:	cc5c                	sw	a5,28(s0)
200016ea:	420014b7          	lui	s1,0x42001
200016ee:	509c                	lw	a5,32(s1)
200016f0:	ff010737          	lui	a4,0xff010
200016f4:	177d                	addi	a4,a4,-1 # ff00ffff <__StackTop+0xdf00bfff>
200016f6:	8ff9                	and	a5,a5,a4
200016f8:	00140737          	lui	a4,0x140
200016fc:	8fd9                	or	a5,a5,a4
200016fe:	d09c                	sw	a5,32(s1)
20001700:	47b1                	li	a5,12
20001702:	14f4a823          	sw	a5,336(s1) # 42001150 <__StackTop+0x21ffd150>
20001706:	405c                	lw	a5,4(s0)
20001708:	2007e793          	ori	a5,a5,512
2000170c:	c05c                	sw	a5,4(s0)
2000170e:	400007b7          	lui	a5,0x40000
20001712:	470d                	li	a4,3
20001714:	30e7a023          	sw	a4,768(a5) # 40000300 <__StackTop+0x1fffc300>
20001718:	0e042783          	lw	a5,224(s0) # 420020e0 <__StackTop+0x21ffe0e0>
2000171c:	e3f7f793          	andi	a5,a5,-449
20001720:	0c07e793          	ori	a5,a5,192
20001724:	0ef42023          	sw	a5,224(s0)
20001728:	0e442783          	lw	a5,228(s0)
2000172c:	e1f7f793          	andi	a5,a5,-481
20001730:	1607e793          	ori	a5,a5,352
20001734:	0ef42223          	sw	a5,228(s0)
20001738:	0d442783          	lw	a5,212(s0)
2000173c:	6705                	lui	a4,0x1
2000173e:	80070713          	addi	a4,a4,-2048 # 800 <__STACK_SIZE+0x500>
20001742:	8fd9                	or	a5,a5,a4
20001744:	0cf42a23          	sw	a5,212(s0)
20001748:	34cd                	jal	2000122a <omw_rf_set_high_perf_apply>
2000174a:	0ac42783          	lw	a5,172(s0)
2000174e:	eff7f793          	andi	a5,a5,-257
20001752:	0af42623          	sw	a5,172(s0)
20001756:	200007b7          	lui	a5,0x20000
2000175a:	63a7c783          	lbu	a5,1594(a5) # 2000063a <rf_wb_sat_th>
2000175e:	10f4ac23          	sw	a5,280(s1)
20001762:	6711                	lui	a4,0x4
20001764:	fff70793          	addi	a5,a4,-1 # 3fff <__STACK_SIZE+0x3cff>
20001768:	12f4a823          	sw	a5,304(s1)
2000176c:	40a2                	lw	ra,8(sp)
2000176e:	4412                	lw	s0,4(sp)
20001770:	4482                	lw	s1,0(sp)
20001772:	0131                	addi	sp,sp,12
20001774:	8082                	ret

20001776 <RF_OnChip_Cali_Cfg>:
20001776:	1151                	addi	sp,sp,-12
20001778:	c406                	sw	ra,8(sp)
2000177a:	3f01                	jal	2000168a <RF_OnChip_Corner_Cal_Cfg>
2000177c:	3f05                	jal	200016ac <RF_OnChip_DCOC_Cal_Cfg>
2000177e:	40a2                	lw	ra,8(sp)
20001780:	0131                	addi	sp,sp,12
20001782:	8082                	ret

20001784 <omw_rf_cal_apply_core>:
20001784:	400806b7          	lui	a3,0x40080
20001788:	1046a603          	lw	a2,260(a3) # 40080104 <__StackTop+0x2007c104>
2000178c:	20002737          	lui	a4,0x20002
20001790:	fe070713          	addi	a4,a4,-32 # 20001fe0 <g_rf_cfg>
20001794:	00474783          	lbu	a5,4(a4)
20001798:	078e                	slli	a5,a5,0x3
2000179a:	00574583          	lbu	a1,5(a4)
2000179e:	05a2                	slli	a1,a1,0x8
200017a0:	8fcd                	or	a5,a5,a1
200017a2:	00174583          	lbu	a1,1(a4)
200017a6:	05ba                	slli	a1,a1,0xe
200017a8:	8fcd                	or	a5,a5,a1
200017aa:	fffc05b7          	lui	a1,0xfffc0
200017ae:	8e6d                	and	a2,a2,a1
200017b0:	8fd1                	or	a5,a5,a2
200017b2:	6609                	lui	a2,0x2
200017b4:	0609                	addi	a2,a2,2 # 2002 <__STACK_SIZE+0x1d02>
200017b6:	8fd1                	or	a5,a5,a2
200017b8:	10f6a223          	sw	a5,260(a3)
200017bc:	1106a783          	lw	a5,272(a3)
200017c0:	87f7f613          	andi	a2,a5,-1921
200017c4:	00774783          	lbu	a5,7(a4)
200017c8:	17f9                	addi	a5,a5,-2
200017ca:	079e                	slli	a5,a5,0x7
200017cc:	8fd1                	or	a5,a5,a2
200017ce:	10f6a823          	sw	a5,272(a3)
200017d2:	42002637          	lui	a2,0x42002
200017d6:	460c                	lw	a1,8(a2)
200017d8:	800807b7          	lui	a5,0x80080
200017dc:	87f78793          	addi	a5,a5,-1921 # 8007f87f <__StackTop+0x6007b87f>
200017e0:	8dfd                	and	a1,a1,a5
200017e2:	00274683          	lbu	a3,2(a4)
200017e6:	0685                	addi	a3,a3,1
200017e8:	00374783          	lbu	a5,3(a4)
200017ec:	079e                	slli	a5,a5,0x7
200017ee:	00074703          	lbu	a4,0(a4)
200017f2:	076e                	slli	a4,a4,0x1b
200017f4:	8fd9                	or	a5,a5,a4
200017f6:	01369713          	slli	a4,a3,0x13
200017fa:	8fd9                	or	a5,a5,a4
200017fc:	06de                	slli	a3,a3,0x17
200017fe:	8fd5                	or	a5,a5,a3
20001800:	8fcd                	or	a5,a5,a1
20001802:	c61c                	sw	a5,8(a2)
20001804:	8082                	ret

20001806 <omw_svc_24g_tx_end>:
20001806:	200027b7          	lui	a5,0x20002
2000180a:	02078ca3          	sb	zero,57(a5) # 20002039 <tx_restart_flag>
2000180e:	200027b7          	lui	a5,0x20002
20001812:	4705                	li	a4,1
20001814:	00e780a3          	sb	a4,1(a5) # 20002001 <current_tx_rx_switch_flag>
20001818:	8082                	ret

2000181a <omw_svc_24g_rx_end>:
2000181a:	200027b7          	lui	a5,0x20002
2000181e:	ea078793          	addi	a5,a5,-352 # 20001ea0 <rf_2g4_mgr>
20001822:	02078fa3          	sb	zero,63(a5)
20001826:	200027b7          	lui	a5,0x20002
2000182a:	02078c23          	sb	zero,56(a5) # 20002038 <rx_restart_flag>
2000182e:	e151                	bnez	a0,200018b2 <omw_svc_24g_rx_end+0x98>
20001830:	200027b7          	lui	a5,0x20002
20001834:	0047a783          	lw	a5,4(a5) # 20002004 <ptr_rx_data>
20001838:	cfad                	beqz	a5,200018b2 <omw_svc_24g_rx_end+0x98>
2000183a:	1151                	addi	sp,sp,-12
2000183c:	c406                	sw	ra,8(sp)
2000183e:	c222                	sw	s0,4(sp)
20001840:	200027b7          	lui	a5,0x20002
20001844:	03a7c783          	lbu	a5,58(a5) # 2000203a <tx_rx_cfg_mode>
20001848:	0ff7f793          	zext.b	a5,a5
2000184c:	e7b1                	bnez	a5,20001898 <omw_svc_24g_rx_end+0x7e>
2000184e:	200027b7          	lui	a5,0x20002
20001852:	00478793          	addi	a5,a5,4 # 20002004 <ptr_rx_data>
20001856:	4398                	lw	a4,0(a5)
20001858:	20002437          	lui	s0,0x20002
2000185c:	ea040413          	addi	s0,s0,-352 # 20001ea0 <rf_2g4_mgr>
20001860:	01e44683          	lbu	a3,30(s0)
20001864:	00d70023          	sb	a3,0(a4)
20001868:	4398                	lw	a4,0(a5)
2000186a:	02544683          	lbu	a3,37(s0)
2000186e:	00d700a3          	sb	a3,1(a4)
20001872:	4388                	lw	a0,0(a5)
20001874:	439c                	lw	a5,0(a5)
20001876:	0017c583          	lbu	a1,1(a5)
2000187a:	0589                	addi	a1,a1,2 # fffc0002 <__StackTop+0xdffbc002>
2000187c:	0ff5f593          	zext.b	a1,a1
20001880:	b24ff0ef          	jal	20000ba4 <rf_2g4_rx_handler>
20001884:	00040f23          	sb	zero,30(s0)
20001888:	020402a3          	sb	zero,37(s0)
2000188c:	02040323          	sb	zero,38(s0)
20001890:	40a2                	lw	ra,8(sp)
20001892:	4412                	lw	s0,4(sp)
20001894:	0131                	addi	sp,sp,12
20001896:	8082                	ret
20001898:	200027b7          	lui	a5,0x20002
2000189c:	0047a503          	lw	a0,4(a5) # 20002004 <ptr_rx_data>
200018a0:	200007b7          	lui	a5,0x20000
200018a4:	63c7d583          	lhu	a1,1596(a5) # 2000063c <rf_2g4_rx_data_length>
200018a8:	0ff5f593          	zext.b	a1,a1
200018ac:	af8ff0ef          	jal	20000ba4 <rf_2g4_rx_handler>
200018b0:	b7c5                	j	20001890 <omw_svc_24g_rx_end+0x76>
200018b2:	8082                	ret
