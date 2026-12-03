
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
10000048:	0a3030ef          	jal	100038ea <sys_entry>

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
    // 1~255 를 돌며 큐에 없는 ID 를 찾음
    for (uint8_t id = 1; id < 255; id++) {
        if (id_map[id] == 0) { 
100000b4:	200027b7          	lui	a5,0x20002
{
100000b8:	4505                	li	a0,1
        if (id_map[id] == 0) { 
100000ba:	8e478793          	addi	a5,a5,-1820 # 200018e4 <id_map>
    for (uint8_t id = 1; id < 255; id++) {
100000be:	0ff00713          	li	a4,255
        if (id_map[id] == 0) { 
100000c2:	00a786b3          	add	a3,a5,a0
100000c6:	0006c683          	lbu	a3,0(a3)
100000ca:	c691                	beqz	a3,100000d6 <create_unique_id+0x22>
    for (uint8_t id = 1; id < 255; id++) {
100000cc:	0505                	addi	a0,a0,1
100000ce:	fee51ae3          	bne	a0,a4,100000c2 <create_unique_id+0xe>
            return id;  // 찾으면 → 바로 사용
        }
    }

    // 가득 참 → 0 반환 (가득 찼다는 뜻, 버리거나 가장 오래된 것을 덮어쓸 수 있음)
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
    // 가장 오래된 것 하나를 꺼냄 (큐 앞) + 중복 표시 해제
    if (q_cnt == 0) return;
100000dc:	200027b7          	lui	a5,0x20002
100000e0:	8e478793          	addi	a5,a5,-1820 # 200018e4 <id_map>
100000e4:	1007c583          	lbu	a1,256(a5)
100000e8:	c5a9                	beqz	a1,10000132 <queue_pop_oldest+0x56>
    id_map[data_history[q_head].data_id] &= (uint8_t)~DEDUP_BIT(data_history[q_head].ev);
100000ea:	1017c603          	lbu	a2,257(a5)
100000ee:	4731                	li	a4,12
100000f0:	4685                	li	a3,1
100000f2:	02e60733          	mul	a4,a2,a4
    data_history[q_head].valid = 0;
    q_head = (q_head + 1) % MAX_HISTORY_NUM;
100000f6:	0605                	addi	a2,a2,1
    q_cnt--;
100000f8:	15fd                	addi	a1,a1,-1
100000fa:	10b78023          	sb	a1,256(a5)
    id_map[data_history[q_head].data_id] &= (uint8_t)~DEDUP_BIT(data_history[q_head].ev);
100000fe:	973e                	add	a4,a4,a5
10000100:	10474503          	lbu	a0,260(a4)
10000104:	10574303          	lbu	t1,261(a4)
    data_history[q_head].valid = 0;
10000108:	10070623          	sb	zero,268(a4)
    q_head = (q_head + 1) % MAX_HISTORY_NUM;
1000010c:	03000713          	li	a4,48
10000110:	02e66633          	rem	a2,a2,a4
    id_map[data_history[q_head].data_id] &= (uint8_t)~DEDUP_BIT(data_history[q_head].ev);
10000114:	953e                	add	a0,a0,a5
10000116:	00737313          	andi	t1,t1,7
1000011a:	006696b3          	sll	a3,a3,t1
1000011e:	00054303          	lbu	t1,0(a0)
10000122:	fff6c693          	not	a3,a3
10000126:	0066f6b3          	and	a3,a3,t1
1000012a:	00d50023          	sb	a3,0(a0)
    q_head = (q_head + 1) % MAX_HISTORY_NUM;
1000012e:	10c780a3          	sb	a2,257(a5)
}
10000132:	8082                	ret

10000134 <add_data_id>:
{
10000134:	1131                	addi	sp,sp,-20
    return q_cnt >= MAX_HISTORY_NUM;
10000136:	200027b7          	lui	a5,0x20002
{
1000013a:	c622                	sw	s0,12(sp)
1000013c:	c426                	sw	s1,8(sp)
1000013e:	c806                	sw	ra,16(sp)
    return q_cnt >= MAX_HISTORY_NUM;
10000140:	8e478493          	addi	s1,a5,-1820 # 200018e4 <id_map>
    if(queue_is_full())
10000144:	1004c683          	lbu	a3,256(s1)
{
10000148:	c02e                	sw	a1,0(sp)
    if(queue_is_full())
1000014a:	02f00713          	li	a4,47
{
1000014e:	842a                	mv	s0,a0
    if(queue_is_full())
10000150:	00d77363          	bgeu	a4,a3,10000156 <add_data_id+0x22>
        queue_pop_oldest();
10000154:	3761                	jal	100000dc <queue_pop_oldest>

static inline void queue_push(history_item_t item)
{
    // 가득 차면 가장 오래된 것부터 버림
    if(queue_is_full())
10000156:	1004c683          	lbu	a3,256(s1)
1000015a:	02f00713          	li	a4,47
uint32_t _u32_tick = 0;

/******************************************************************************************/
uint32_t hal_clock_get_system_tick(void)
{
    return _u32_tick;
1000015e:	3444a583          	lw	a1,836(s1)
10000162:	00d77563          	bgeu	a4,a3,1000016c <add_data_id+0x38>
10000166:	c22e                	sw	a1,4(sp)
    {
        queue_pop_oldest();
10000168:	3f95                	jal	100000dc <queue_pop_oldest>
1000016a:	4592                	lw	a1,4(sp)
    }
    data_history[q_tail] = item;
1000016c:	3484c683          	lbu	a3,840(s1)
10000170:	4731                	li	a4,12
10000172:	4782                	lw	a5,0(sp)
10000174:	02e68733          	mul	a4,a3,a4
10000178:	10448613          	addi	a2,s1,260
1000017c:	963a                	add	a2,a2,a4
1000017e:	4705                	li	a4,1
10000180:	00f60023          	sb	a5,0(a2)
10000184:	008600a3          	sb	s0,1(a2)
10000188:	00e60423          	sb	a4,8(a2)
1000018c:	c24c                	sw	a1,4(a2)
    data_history[q_tail].valid = 1;
    q_tail = (q_tail + 1) % MAX_HISTORY_NUM;
1000018e:	96ba                	add	a3,a3,a4
10000190:	03000613          	li	a2,48
10000194:	02c6e6b3          	rem	a3,a3,a2
    id_map[id] |= DEDUP_BIT(ev);
10000198:	97a6                	add	a5,a5,s1
1000019a:	881d                	andi	s0,s0,7
    q_tail = (q_tail + 1) % MAX_HISTORY_NUM;
1000019c:	34d48423          	sb	a3,840(s1)
    q_cnt++;
100001a0:	1004c683          	lbu	a3,256(s1)
100001a4:	96ba                	add	a3,a3,a4
100001a6:	10d48023          	sb	a3,256(s1)
    id_map[id] |= DEDUP_BIT(ev);
100001aa:	0007c683          	lbu	a3,0(a5)
100001ae:	00871733          	sll	a4,a4,s0
100001b2:	8f55                	or	a4,a4,a3
100001b4:	00e78023          	sb	a4,0(a5)
}
100001b8:	40c2                	lw	ra,16(sp)
100001ba:	4432                	lw	s0,12(sp)
100001bc:	44a2                	lw	s1,8(sp)
100001be:	0151                	addi	sp,sp,20
100001c0:	8082                	ret

100001c2 <event_send>:
 * @return 없음
 * @note 이벤트를 큐에 씀
 */
void event_send(uint8_t type, uint32_t data)
{
	event_queue[write_idx].type = type;
100001c2:	200026b7          	lui	a3,0x20002
100001c6:	8e468693          	addi	a3,a3,-1820 # 200018e4 <id_map>
100001ca:	3496c703          	lbu	a4,841(a3)
100001ce:	47b1                	li	a5,12
100001d0:	02f707b3          	mul	a5,a4,a5
	event_queue[write_idx].data = data;
	event_queue[write_idx].group = 0;
	event_queue[write_idx].ev = 0;
	event_queue[write_idx].id = 0;
	event_queue[write_idx].press = 0;
	write_idx = (write_idx + 1) % EVENT_QUEUE_MAX;
100001d4:	0705                	addi	a4,a4,1
	event_queue[write_idx].type = type;
100001d6:	97b6                	add	a5,a5,a3
100001d8:	34a78623          	sb	a0,844(a5)
	event_queue[write_idx].data = data;
100001dc:	34b7a823          	sw	a1,848(a5)
	event_queue[write_idx].group = 0;
100001e0:	3407aa23          	sw	zero,852(a5)
	write_idx = (write_idx + 1) % EVENT_QUEUE_MAX;
100001e4:	47d1                	li	a5,20
100001e6:	02f76733          	rem	a4,a4,a5
100001ea:	34e684a3          	sb	a4,841(a3)
}
100001ee:	8082                	ret

100001f0 <radar_event_condition>:
uint8_t radar_event_condition(void)
{
	//is_already 초기화		param_get_mode() == PARAM_SENSOR_MODE  센서 모드일 때만 트리거 모드로 들어감
	//light_off_lock == 0) && (light_dim_lock == 0 차단
	//(dev_get_ls_status() == LIGHT_SENSOR_DARK) || (dev_get_light_status() != LIGHT_STATUS_ON_DIM && dev_get_light_status() != LIGHT_STATUS_FILCK)  광센서 판정. LIGHT_STATUS_ON_FULL 상태에서는 광센서 판정이 필요 없고, LIGHT_STATUS_FILCK 상태에서는 들어갈 수 없음
	return (is_already && (param_get_mode() == PARAM_SENSOR_MODE) && (light_off_lock == 0) && (light_dim_lock == 0) && (((dev_get_ls_status() == LIGHT_SENSOR_DARK) || (dev_get_light_status() == LIGHT_STATUS_ON_FULL)) && (dev_get_light_status() != LIGHT_STATUS_FILCK) && (dev_get_light_status() != LIGHT_STATUS_SEQ)));
100001f0:	200027b7          	lui	a5,0x20002
100001f4:	8e478793          	addi	a5,a5,-1820 # 200018e4 <id_map>
100001f8:	43c7c703          	lbu	a4,1084(a5)
100001fc:	4501                	li	a0,0
100001fe:	cb05                	beqz	a4,1000022e <radar_event_condition+0x3e>
10000200:	4407c683          	lbu	a3,1088(a5)
10000204:	4705                	li	a4,1
10000206:	02e69463          	bne	a3,a4,1000022e <radar_event_condition+0x3e>
1000020a:	4587c703          	lbu	a4,1112(a5)
1000020e:	4597c603          	lbu	a2,1113(a5)
10000212:	8f51                	or	a4,a4,a2
10000214:	ef09                	bnez	a4,1000022e <radar_event_condition+0x3e>
	light_status = LIGHT_STATUS_OFF;
}

light_status_t dev_get_light_status(void)
{
	return light_status;
10000216:	45c7a703          	lw	a4,1116(a5)
1000021a:	4607a783          	lw	a5,1120(a5)
1000021e:	c399                	beqz	a5,10000224 <radar_event_condition+0x34>
10000220:	00d71763          	bne	a4,a3,1000022e <radar_event_condition+0x3e>
10000224:	1771                	addi	a4,a4,-4
10000226:	00273713          	sltiu	a4,a4,2
1000022a:	00173513          	seqz	a0,a4
}
1000022e:	8082                	ret

10000230 <logic_start_resend>:
}

/* V1.3: 방금 쓴 리모컨 프레임(adv_tx_buf_ir)을 재송신 루프(eliminate_dithering_run)에 등록 */
void logic_start_resend(void)
{
	send_flag_ir_2g4 = 1;
10000230:	200027b7          	lui	a5,0x20002
10000234:	8e478793          	addi	a5,a5,-1820 # 200018e4 <id_map>
10000238:	4705                	li	a4,1
1000023a:	46e78223          	sb	a4,1124(a5)
1000023e:	3447a703          	lw	a4,836(a5)
	send_times_ir_2g4 = 0;
	tick_send_ir_2g4 = hal_clock_get_system_tick();
	random_count_ir = 10 + (tick_send_ir_2g4 % 20);
10000242:	46d1                	li	a3,20
	send_times_ir_2g4 = 0;
10000244:	460782a3          	sb	zero,1125(a5)
	tick_send_ir_2g4 = hal_clock_get_system_tick();
10000248:	46e7a423          	sw	a4,1128(a5)
	random_count_ir = 10 + (tick_send_ir_2g4 % 20);
1000024c:	02d77733          	remu	a4,a4,a3
10000250:	0729                	addi	a4,a4,10
10000252:	46e78623          	sb	a4,1132(a5)
}
10000256:	8082                	ret

10000258 <sync_code>:
static const uint32_t k_sync_lux[] = { PARAM_LUX_LEVEL_1, PARAM_LUX_LEVEL_2, PARAM_LUX_NIGHT, PARAM_LUX_DAY };

#define COUNT_OF(a)		(sizeof(a) / sizeof((a)[0]))

static uint32_t sync_code(const uint32_t *t, uint32_t n, uint32_t v)
{
10000258:	87aa                	mv	a5,a0
	for (uint32_t i = 0; i < n; i++)
1000025a:	4501                	li	a0,0
		if (t[i] == v) return i + 1U;
1000025c:	00251713          	slli	a4,a0,0x2
10000260:	973e                	add	a4,a4,a5
10000262:	4318                	lw	a4,0(a4)
10000264:	0505                	addi	a0,a0,1
10000266:	00c70563          	beq	a4,a2,10000270 <sync_code+0x18>
	for (uint32_t i = 0; i < n; i++)
1000026a:	fea599e3          	bne	a1,a0,1000025c <sync_code+0x4>
	return 0;
1000026e:	4501                	li	a0,0
}
10000270:	8082                	ret

10000272 <feat_grp_ext_add>:
 *   누르는 순간            : 확인 표시 = 입력 성공 (짧게 누름에 표시하는 키만)
 *   누른 지 LONG_ACK_MS    : 확인 표시 한 번 더 = 길게 누름 성공
 *  길게 판정은 누르는 중 0.8 s, 짧게는 손 뗀 뒤 120 ms (ir_receiver.c) */
uint32_t feat_grp_ext_add(uint32_t key)
{
    uint32_t grp = key >> 3, odd = (key >> 1) & 1U;
10000272:	00355713          	srli	a4,a0,0x3
10000276:	8105                	srli	a0,a0,0x1
10000278:	00157793          	andi	a5,a0,1
    if (grp == 0 && !odd) return 4U;
1000027c:	e709                	bnez	a4,10000286 <feat_grp_ext_add+0x14>
1000027e:	078a                	slli	a5,a5,0x2
10000280:	0047c513          	xori	a0,a5,4
10000284:	8082                	ret
    if (grp == 1) return odd ? 12U : 8U;
10000286:	4685                	li	a3,1
    return 0;
10000288:	4501                	li	a0,0
    if (grp == 1) return odd ? 12U : 8U;
1000028a:	00d71663          	bne	a4,a3,10000296 <feat_grp_ext_add+0x24>
1000028e:	17fd                	addi	a5,a5,-1
10000290:	ffc7f513          	andi	a0,a5,-4
10000294:	0531                	addi	a0,a0,12
}
10000296:	8082                	ret

10000298 <feat_grp_win_open>:

uint32_t feat_key_idx(uint32_t key) { return (key & 1U) | ((key >> 1) & 2U); }   /* x0→0 x1→1 x4→2 x5→3 */

uint8_t feat_grp_win_open(void)
{
    return F.grp_win_t && (uint32_t)(NOW() - F.grp_win_t) < MS2US(GROUP_WINDOW_MS);
10000298:	200027b7          	lui	a5,0x20002
1000029c:	8e478793          	addi	a5,a5,-1820 # 200018e4 <id_map>
100002a0:	4987a703          	lw	a4,1176(a5)
100002a4:	4501                	li	a0,0
100002a6:	cb11                	beqz	a4,100002ba <feat_grp_win_open+0x22>
100002a8:	3447a503          	lw	a0,836(a5)
100002ac:	004c57b7          	lui	a5,0x4c5
100002b0:	b4078793          	addi	a5,a5,-1216 # 4c4b40 <__ROM_SIZE+0x484b40>
100002b4:	8d19                	sub	a0,a0,a4
100002b6:	00f53533          	sltu	a0,a0,a5
}
100002ba:	8082                	ret

100002bc <filt_mark>:
}

/* FILT 감지 기록: 시각(|1, 현재보다 미래가 되지 않게 −1) + 감지 수 */
static void filt_mark(void)
{
    F.filt_hit_t = (NOW() - 1U) | 1U;
100002bc:	200027b7          	lui	a5,0x20002
100002c0:	8e478793          	addi	a5,a5,-1820 # 200018e4 <id_map>
100002c4:	3447a703          	lw	a4,836(a5)
100002c8:	48078793          	addi	a5,a5,1152
100002cc:	177d                	addi	a4,a4,-1
100002ce:	00176713          	ori	a4,a4,1
100002d2:	cff8                	sw	a4,92(a5)
    F.n_filt_hits++;
100002d4:	4bf8                	lw	a4,84(a5)
100002d6:	0705                	addi	a4,a4,1
100002d8:	cbf8                	sw	a4,84(a5)
}
100002da:	8082                	ret

100002dc <my_id>:
#endif

/* ════════════════════════════════════ 순차 점등 ════════════════════════════════════ */
static uint32_t my_id(void)
{
    uint32_t m = *(volatile uint32_t *)MAC_ADDR_BASE;
100002dc:	1003f7b7          	lui	a5,0x1003f
100002e0:	439c                	lw	a5,0(a5)
    uint32_t id = (m ^ (m >> 8) ^ (m >> 16) ^ (m >> 24)) & 0xFFU;
100002e2:	0087d513          	srli	a0,a5,0x8
100002e6:	0107d713          	srli	a4,a5,0x10
100002ea:	8d39                	xor	a0,a0,a4
100002ec:	8d3d                	xor	a0,a0,a5
100002ee:	83e1                	srli	a5,a5,0x18
100002f0:	8d3d                	xor	a0,a0,a5
100002f2:	0ff57513          	zext.b	a0,a0
    return id ? id : 1U;
100002f6:	e111                	bnez	a0,100002fa <my_id+0x1e>
100002f8:	4505                	li	a0,1
}
100002fa:	8082                	ret

100002fc <ir_callback>:
 * @파라미터: 없음
 * @반환: 없음
 ************************************************************************************************/
static void ir_callback(uint32_t cmd,uint8_t repeat_flag)
{
	if (repeat_flag) return;		// 누르는 중인지는 수신 엣지 시각으로 판정 (ir_key_held)
100002fc:	e9a1                	bnez	a1,1000034c <ir_callback+0x50>
{
100002fe:	1151                	addi	sp,sp,-12
10000300:	c222                	sw	s0,4(sp)
	if ((myPressStatus.is_send == 0) && myPressStatus.ir_code != 0)
10000302:	20002437          	lui	s0,0x20002
{
10000306:	c026                	sw	s1,0(sp)
10000308:	c406                	sw	ra,8(sp)
	if ((myPressStatus.is_send == 0) && myPressStatus.ir_code != 0)
1000030a:	8e440413          	addi	s0,s0,-1820 # 200018e4 <id_map>
1000030e:	4f544783          	lbu	a5,1269(s0)
10000312:	84aa                	mv	s1,a0
10000314:	eb81                	bnez	a5,10000324 <ir_callback+0x28>
10000316:	4f042583          	lw	a1,1264(s0)
1000031a:	c589                	beqz	a1,10000324 <ir_callback+0x28>
	{
		// 직전 키를 아직 못 보냄 = 0.8 s 전에 뗌
		myPressStatus.press_statu = IR_KEY_SHORT;
1000031c:	4505                	li	a0,1
1000031e:	4ea40a23          	sb	a0,1268(s0)
		event_send(EVENT_IR, myPressStatus.ir_code);
10000322:	3545                	jal	100001c2 <event_send>
		myPressStatus.is_send = 1;
	}
	myPressStatus.ir_cmd_tick = IR_TIMER_US();
10000324:	420007b7          	lui	a5,0x42000
10000328:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
    F.press_code = ircode;
1000032c:	48942623          	sw	s1,1164(s0)
	myPressStatus.ir_code = cmd;
	myPressStatus.is_send = 0;
10000330:	4e040aa3          	sb	zero,1269(s0)
	myPressStatus.ir_cmd_tick = IR_TIMER_US();
10000334:	4ef42623          	sw	a5,1260(s0)
    F.press_new = 1;
10000338:	4785                	li	a5,1
1000033a:	48f40423          	sb	a5,1160(s0)
	myPressStatus.ir_code = cmd;
1000033e:	4e942823          	sw	s1,1264(s0)
	feat_ir_press_isr(cmd);		// V1.3: 누르는 순간 확인 표시 (처리는 메인 루프 feat_task)
}
10000342:	40a2                	lw	ra,8(sp)
10000344:	4412                	lw	s0,4(sp)
10000346:	4482                	lw	s1,0(sp)
10000348:	0131                	addi	sp,sp,12
1000034a:	8082                	ret
1000034c:	8082                	ret

1000034e <ir_key_held>:

/* 수신 엣지마다 ir_get_elapsed_time 이 ir_last_time 을 갱신한다. 프레임 해석에 실패해도(플래시 지우기 중
 * 인터럽트가 밀린 경우 등) 신호가 들어오는 동안은 누르는 중으로 본다 */
uint8_t ir_key_held(void)
{
	uint32_t edge = ir_last_time;		// 타이머보다 먼저 읽어야 함 (그 사이에 인터럽트가 와도 음수가 되지 않게)
1000034e:	200027b7          	lui	a5,0x20002
10000352:	8e478793          	addi	a5,a5,-1820 # 200018e4 <id_map>
10000356:	4f87a703          	lw	a4,1272(a5)
	return !ir_foreign && (uint32_t)(IR_TIMER_US() - edge) < IR_RELEASE_US;
1000035a:	4fc7c783          	lbu	a5,1276(a5)
1000035e:	4501                	li	a0,0
10000360:	eb99                	bnez	a5,10000376 <ir_key_held+0x28>
10000362:	420007b7          	lui	a5,0x42000
10000366:	1047a503          	lw	a0,260(a5) # 42000104 <__StackTop+0x21ffc104>
1000036a:	67f5                	lui	a5,0x1d
1000036c:	4c078793          	addi	a5,a5,1216 # 1d4c0 <hal_clock.c.df309dfa+0x55a4>
10000370:	8d19                	sub	a0,a0,a4
10000372:	00f53533          	sltu	a0,a0,a5
}
10000376:	8082                	ret

10000378 <light_avg_filter>:

// 4점 이동 평균 필터
static uint32_t light_avg_filter(uint32_t raw_val)
{
    uint32_t sum = 0;
    light_avg_buf[light_avg_idx++] = raw_val;
10000378:	200027b7          	lui	a5,0x20002
1000037c:	8e478793          	addi	a5,a5,-1820 # 200018e4 <id_map>
10000380:	4fd7c703          	lbu	a4,1277(a5)
10000384:	00271693          	slli	a3,a4,0x2
10000388:	0705                	addi	a4,a4,1
1000038a:	96be                	add	a3,a3,a5
    light_avg_idx %= LIGHT_AVG_WIN;
1000038c:	8b0d                	andi	a4,a4,3
1000038e:	4ee78ea3          	sb	a4,1277(a5)
    light_avg_buf[light_avg_idx++] = raw_val;
10000392:	50a6a023          	sw	a0,1280(a3)
    
    for(uint8_t i = 0; i < LIGHT_AVG_WIN; i++)
    {
        sum += light_avg_buf[i];
10000396:	50078793          	addi	a5,a5,1280
1000039a:	43d8                	lw	a4,4(a5)
1000039c:	4388                	lw	a0,0(a5)
1000039e:	953a                	add	a0,a0,a4
100003a0:	4798                	lw	a4,8(a5)
100003a2:	47dc                	lw	a5,12(a5)
100003a4:	953a                	add	a0,a0,a4
100003a6:	953e                	add	a0,a0,a5
    }
    return sum / LIGHT_AVG_WIN;
}
100003a8:	8109                	srli	a0,a0,0x2
100003aa:	8082                	ret

100003ac <dev_set_radar_th_iir>:
    memset(radar_adc_list, 0, sizeof(radar_adc_list));
}

void dev_set_radar_th_iir(void)
{
	th_iir = param_get_radar_sensitivity();
100003ac:	200027b7          	lui	a5,0x20002
100003b0:	8e478793          	addi	a5,a5,-1820 # 200018e4 <id_map>
100003b4:	4447a703          	lw	a4,1092(a5)
100003b8:	50e7a823          	sw	a4,1296(a5)
}
100003bc:	8082                	ret

100003be <clkcal_delayms>:
{
    unsigned int ts, td, tl;
    tl = d*32;  // Convert ms to RTC ticks (32us units)
    if(tl < 2) tl = 2;
    
    ts = SYS_CTRL->AON_RTC;
100003be:	400007b7          	lui	a5,0x40000
100003c2:	0b07a703          	lw	a4,176(a5) # 400000b0 <__StackTop+0x1fffc0b0>
    tl = d*32;  // Convert ms to RTC ticks (32us units)
100003c6:	0516                	slli	a0,a0,0x5
    td = ts + tl;
100003c8:	953a                	add	a0,a0,a4
    
    while(1) 
    {
        tl = SYS_CTRL->AON_RTC;
100003ca:	0b07a703          	lw	a4,176(a5)
        if(tl >= td) break;
100003ce:	fea76ee3          	bltu	a4,a0,100003ca <clkcal_delayms+0xc>
    }
}
100003d2:	8082                	ret

100003d4 <gpadc_WaitWorkDone>:
//    log_printf("  INFO AONBG readback: %d\n", t);
}
#define CUR_TIME_TICK_US()       (REG_RD(0x42000104))
void gpadc_WaitWorkDone(void)
{
    volatile uint32_t cur_tick = CUR_TIME_TICK_US();
100003d4:	420007b7          	lui	a5,0x42000
100003d8:	10478793          	addi	a5,a5,260 # 42000104 <__StackTop+0x21ffc104>
100003dc:	4398                	lw	a4,0(a5)
{
100003de:	1171                	addi	sp,sp,-4
}

FlagStatus gpadc_get_status(uint8_t ADC_FLAG)
{
  FlagStatus bitstatus = RESET;
  if ((uint8_t)(GPADC_DIG->GPADC_INT_CTRL & ADC_FLAG) != (uint8_t)RESET)
100003e0:	400406b7          	lui	a3,0x40040
    volatile uint32_t cur_tick = CUR_TIME_TICK_US();
100003e4:	c03a                	sw	a4,0(sp)
  if ((uint8_t)(GPADC_DIG->GPADC_INT_CTRL & ADC_FLAG) != (uint8_t)RESET)
100003e6:	06068693          	addi	a3,a3,96 # 40040060 <__StackTop+0x2003c060>
    while(gpadc_get_status(GPADC_FLAG_SAMP) == 0 && CUR_TIME_TICK_US() - cur_tick < 2000);
100003ea:	7cf00613          	li	a2,1999
  if ((uint8_t)(GPADC_DIG->GPADC_INT_CTRL & ADC_FLAG) != (uint8_t)RESET)
100003ee:	4698                	lw	a4,8(a3)
100003f0:	8b09                	andi	a4,a4,2
100003f2:	e711                	bnez	a4,100003fe <gpadc_WaitWorkDone+0x2a>
    while(gpadc_get_status(GPADC_FLAG_SAMP) == 0 && CUR_TIME_TICK_US() - cur_tick < 2000);
100003f4:	4398                	lw	a4,0(a5)
100003f6:	4582                	lw	a1,0(sp)
100003f8:	8f0d                	sub	a4,a4,a1
100003fa:	fee67ae3          	bgeu	a2,a4,100003ee <gpadc_WaitWorkDone+0x1a>
}
100003fe:	0111                	addi	sp,sp,4
10000400:	8082                	ret

10000402 <gpadc_InternalSearchBATVoltageOffset>:
}

static int16_t gpadc_InternalSearchBATVoltageOffset(uint16_t vbat)
{
    int16_t offset;
    if(vbat < 1900){
10000402:	76b00793          	li	a5,1899
10000406:	04a7f863          	bgeu	a5,a0,10000456 <gpadc_InternalSearchBATVoltageOffset+0x54>
        offset = gpadc_batvoltoffset[0];
    }
    else if(vbat > 3250){
1000040a:	6705                	lui	a4,0x1
1000040c:	cb270713          	addi	a4,a4,-846 # cb2 <__STACK_SIZE+0x9b2>
        offset = gpadc_batvoltoffset[14];
10000410:	57f5                	li	a5,-3
    else if(vbat > 3250){
10000412:	02a76963          	bltu	a4,a0,10000444 <gpadc_InternalSearchBATVoltageOffset+0x42>
    }
    else{
        int i = (vbat-1900)/100;
10000416:	06400793          	li	a5,100
1000041a:	02f547b3          	div	a5,a0,a5
        if((abs(gpadc_batvoltoffset[i+1] - gpadc_batvoltoffset[i])) < 5){
1000041e:	10005737          	lui	a4,0x10005
10000422:	30870713          	addi	a4,a4,776 # 10005308 <gpadc_batvoltoffset>
10000426:	4621                	li	a2,8
10000428:	973e                	add	a4,a4,a5
1000042a:	fee70783          	lb	a5,-18(a4)
1000042e:	fed70703          	lb	a4,-19(a4)
10000432:	40e786b3          	sub	a3,a5,a4
10000436:	0691                	addi	a3,a3,4
10000438:	00d66a63          	bltu	a2,a3,1000044c <gpadc_InternalSearchBATVoltageOffset+0x4a>
            offset = (gpadc_batvoltoffset[i] + gpadc_batvoltoffset[i+1]) / 2;
1000043c:	97ba                	add	a5,a5,a4
1000043e:	4709                	li	a4,2
10000440:	02e7c7b3          	div	a5,a5,a4
        }
        else{
            offset = gpadc_batvoltoffset[i] + ((vbat-1900) >> 3);
        }
    }
    vbat = vbat + offset;
10000444:	953e                	add	a0,a0,a5
    return vbat;
}
10000446:	0542                	slli	a0,a0,0x10
10000448:	8541                	srai	a0,a0,0x10
1000044a:	8082                	ret
        int i = (vbat-1900)/100;
1000044c:	89450793          	addi	a5,a0,-1900
            offset = gpadc_batvoltoffset[i] + ((vbat-1900) >> 3);
10000450:	878d                	srai	a5,a5,0x3
10000452:	97ba                	add	a5,a5,a4
10000454:	bfc5                	j	10000444 <gpadc_InternalSearchBATVoltageOffset+0x42>
        offset = gpadc_batvoltoffset[0];
10000456:	57dd                	li	a5,-9
10000458:	b7f5                	j	10000444 <gpadc_InternalSearchBATVoltageOffset+0x42>

1000045a <gpio_set_output>:
void gpio_set_func(ENUM_GPIO_PIN pin, uint8_t func_code)
{
    if(!VALID_PIN(pin)) return;

    /* Direct register access with boundary check */
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
1000045a:	40010737          	lui	a4,0x40010
 */
void gpio_set_output(uint32_t gpio_bits,uint8_t state)
{
    /* Set GPIO mode to floating input (base configuration) */
	uint32_t cfg_val =  GPIO_MODE_IN_FLOATING;
    for (int pin = 0; pin < GPIO_MAX; pin++)
1000045e:	4781                	li	a5,0
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10000460:	20070713          	addi	a4,a4,512 # 40010200 <__StackTop+0x2000c200>
    for (int pin = 0; pin < GPIO_MAX; pin++)
10000464:	4661                	li	a2,24
    {
		if(gpio_bits & PIN_TO_MASK(pin))
10000466:	00f556b3          	srl	a3,a0,a5
1000046a:	8a85                	andi	a3,a3,1
1000046c:	c689                	beqz	a3,10000476 <gpio_set_output+0x1c>
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
1000046e:	00e786b3          	add	a3,a5,a4
10000472:	00068023          	sb	zero,0(a3)
    for (int pin = 0; pin < GPIO_MAX; pin++)
10000476:	0785                	addi	a5,a5,1
10000478:	fec797e3          	bne	a5,a2,10000466 <gpio_set_output+0xc>

        gpio_set_func(pin, cfg_val);
    }

    /* Update output registers */
    GPIO_INOUT->GPIO_OE |= gpio_bits;
1000047c:	400107b7          	lui	a5,0x40010
10000480:	5b98                	lw	a4,48(a5)
10000482:	8f49                	or	a4,a4,a0
10000484:	db98                	sw	a4,48(a5)
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | gpio_bits) : (GPIO_INOUT->GPIO_O & ~gpio_bits);
10000486:	43b8                	lw	a4,64(a5)
10000488:	c581                	beqz	a1,10000490 <gpio_set_output+0x36>
1000048a:	8d59                	or	a0,a0,a4
1000048c:	c3a8                	sw	a0,64(a5)
}
1000048e:	8082                	ret
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | gpio_bits) : (GPIO_INOUT->GPIO_O & ~gpio_bits);
10000490:	fff54513          	not	a0,a0
10000494:	8d79                	and	a0,a0,a4
10000496:	bfdd                	j	1000048c <gpio_set_output+0x32>

10000498 <scl_output_low>:
static uint32_t      s_sda_mask;

/* -------- SCL 저수준 제어 (외부 풀업 없음) -------- */
static inline void scl_output_low(void)
{
    gpio_set_output(s_scl_mask,GPIO_LOW);
10000498:	200027b7          	lui	a5,0x20002
1000049c:	e187a503          	lw	a0,-488(a5) # 20001e18 <s_scl_mask>
100004a0:	4581                	li	a1,0
100004a2:	bf65                	j	1000045a <gpio_set_output>

100004a4 <sda_output_low>:
}

/* -------- SDA 저수준 제어 (외부 풀업 없음) -------- */
static inline void sda_output_low(void)
{
	gpio_set_output(s_sda_mask,GPIO_LOW);
100004a4:	200027b7          	lui	a5,0x20002
100004a8:	e1c7a503          	lw	a0,-484(a5) # 20001e1c <s_sda_mask>
100004ac:	4581                	li	a1,0
100004ae:	b775                	j	1000045a <gpio_set_output>

100004b0 <timer_disable>:
 * @brief Disable timer peripheral
 * @param TIMERx Timer instance (TIMER0-TIMER7)
 */
void timer_disable(ENUM_TIMER TIMERx)
{
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  &= ~ENABLE;
100004b0:	47d1                	li	a5,20
100004b2:	02f50533          	mul	a0,a0,a5
100004b6:	410087b7          	lui	a5,0x41008
100004ba:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
100004bc:	953e                	add	a0,a0,a5
100004be:	411c                	lw	a5,0(a0)
100004c0:	9bf9                	andi	a5,a5,-2
100004c2:	c11c                	sw	a5,0(a0)
}
100004c4:	8082                	ret

100004c6 <dev_radar_timer_stop>:
	radar_timer_status = 0;
100004c6:	200027b7          	lui	a5,0x20002
100004ca:	8e478793          	addi	a5,a5,-1820 # 200018e4 <id_map>
	radar_timer_stop_tick = hal_clock_get_system_tick();
100004ce:	3447a703          	lw	a4,836(a5)
	timer_disable(TIMER1);
100004d2:	4505                	li	a0,1
	radar_timer_status = 0;
100004d4:	52078e23          	sb	zero,1340(a5)
	radar_timer_stop_tick = hal_clock_get_system_tick();
100004d8:	54e7a023          	sw	a4,1344(a5)
	timer_disable(TIMER1);
100004dc:	bfd1                	j	100004b0 <timer_disable>

100004de <timer_param_init>:
 * 2. Configure clock source and divider
 * 3. Set operation mode and load values
 * 4. Handle PLL clock special case
 */
void timer_param_init(ENUM_TIMER TIMERx,TIMER_InitTypeDef *timer_struct)
{
100004de:	1151                	addi	sp,sp,-12
100004e0:	c222                	sw	s0,4(sp)
100004e2:	c026                	sw	s1,0(sp)
100004e4:	842e                	mv	s0,a1
100004e6:	84aa                	mv	s1,a0
100004e8:	c406                	sw	ra,8(sp)
	timer_disable(TIMERx);
100004ea:	37d9                	jal	100004b0 <timer_disable>
	uint16_t clk = *(volatile uint32_t*)(SYS_CTRL_BASE + 0x30) ;
100004ec:	400006b7          	lui	a3,0x40000
100004f0:	5a98                	lw	a4,48(a3)
	clk &= ~(0x3 << (TIMERx * 2));
100004f2:	00149613          	slli	a2,s1,0x1
100004f6:	478d                	li	a5,3
100004f8:	00c797b3          	sll	a5,a5,a2
100004fc:	fff7c793          	not	a5,a5
10000500:	8ff9                	and	a5,a5,a4
	clk |= (timer_struct->timer_clk << (TIMERx * 2));
10000502:	00845703          	lhu	a4,8(s0)
10000506:	00c71733          	sll	a4,a4,a2
1000050a:	8fd9                	or	a5,a5,a4
1000050c:	07c2                	slli	a5,a5,0x10
1000050e:	83c1                	srli	a5,a5,0x10
	*(volatile uint16_t*)(SYS_CTRL_BASE + 0x30) = clk;
10000510:	02f69823          	sh	a5,48(a3) # 40000030 <__StackTop+0x1fffc030>

	if(timer_struct->timer_clk == TIMER_CLK_SEL_PLL48M)
10000514:	00845703          	lhu	a4,8(s0)
10000518:	4789                	li	a5,2
1000051a:	00f71a63          	bne	a4,a5,1000052e <timer_param_init+0x50>
	{
		*(volatile uint8_t*)(0x42002000) |= 2;
1000051e:	42002737          	lui	a4,0x42002
10000522:	00074783          	lbu	a5,0(a4) # 42002000 <__StackTop+0x21ffe000>
10000526:	0027e793          	ori	a5,a5,2
1000052a:	00f70023          	sb	a5,0(a4)
	}

	uint32_t divide = *(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) ;
1000052e:	40000637          	lui	a2,0x40000
10000532:	5a58                	lw	a4,52(a2)
	divide &= ~(0xf << (TIMERx * 4));
10000534:	00249693          	slli	a3,s1,0x2
10000538:	47bd                	li	a5,15
1000053a:	00d797b3          	sll	a5,a5,a3
1000053e:	fff7c793          	not	a5,a5
10000542:	8ff9                	and	a5,a5,a4
	divide |= (timer_struct->timer_clk_divide << (TIMERx * 4));
10000544:	4458                	lw	a4,12(s0)
10000546:	00d71733          	sll	a4,a4,a3
1000054a:	8fd9                	or	a5,a5,a4
	*(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) = divide;

	uint32_t tmpreg;
	tmpreg = timer_struct->timer_pwm_en | timer_struct->timer_pwm0n100_en | timer_struct->timer_mode;
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx)* 0x14) &= 0x05;
1000054c:	4751                	li	a4,20
1000054e:	02e48733          	mul	a4,s1,a4
	*(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) = divide;
10000552:	da5c                	sw	a5,52(a2)
	tmpreg = timer_struct->timer_pwm_en | timer_struct->timer_pwm0n100_en | timer_struct->timer_mode;
10000554:	00044583          	lbu	a1,0(s0)
10000558:	00144603          	lbu	a2,1(s0)
1000055c:	00244783          	lbu	a5,2(s0)
10000560:	8e4d                	or	a2,a2,a1
10000562:	8e5d                	or	a2,a2,a5
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx)* 0x14) &= 0x05;
10000564:	410087b7          	lui	a5,0x41008
10000568:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
1000056a:	97ba                	add	a5,a5,a4
1000056c:	4388                	lw	a0,0(a5)
1000056e:	8915                	andi	a0,a0,5
10000570:	c388                	sw	a0,0(a5)
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx)* 0x14) |= tmpreg;
10000572:	4388                	lw	a0,0(a5)
10000574:	8e49                	or	a2,a2,a0
10000576:	c390                	sw	a2,0(a5)
	*(volatile uint16_t*)(TIMER_BASE + 0x00 + (TIMERx)* 0x14) = timer_struct->timer_loadcount;
10000578:	410087b7          	lui	a5,0x41008
1000057c:	973e                	add	a4,a4,a5
1000057e:	00445783          	lhu	a5,4(s0)
10000582:	00f71023          	sh	a5,0(a4)
	if(timer_struct->timer_pwm_en == TIMER_PWM_ENABLE)
10000586:	47a1                	li	a5,8
10000588:	00f59b63          	bne	a1,a5,1000059e <timer_param_init+0xc0>
	*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (TIMERx) * 0x4) = timer_struct->timer_loadcount2;
1000058c:	410087b7          	lui	a5,0x41008
10000590:	0b078793          	addi	a5,a5,176 # 410080b0 <__StackTop+0x210040b0>
10000594:	96be                	add	a3,a3,a5
10000596:	00645783          	lhu	a5,6(s0)
1000059a:	00f69023          	sh	a5,0(a3)
}
1000059e:	40a2                	lw	ra,8(sp)
100005a0:	4412                	lw	s0,4(sp)
100005a2:	4482                	lw	s1,0(sp)
100005a4:	0131                	addi	sp,sp,12
100005a6:	8082                	ret

100005a8 <pwm_duty_set>:
 * 
 * @note Maintains total period while updating active/inactive phases
 */
void pwm_duty_set(ENUM_PWM pwm_ch,uint16_t duty_cnt)
{
	uint16_t pwm_cycle = (*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) )+(*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4))+2;
100005a8:	4651                	li	a2,20
100005aa:	02c50633          	mul	a2,a0,a2
100005ae:	104027b7          	lui	a5,0x10402
100005b2:	02c78793          	addi	a5,a5,44 # 1040202c <__etext+0x3fca04>
100005b6:	953e                	add	a0,a0,a5
100005b8:	41008337          	lui	t1,0x41008
100005bc:	00251693          	slli	a3,a0,0x2
100005c0:	9332                	add	t1,t1,a2
100005c2:	00035703          	lhu	a4,0(t1) # 41008000 <__StackTop+0x21004000>
100005c6:	0006d783          	lhu	a5,0(a3)
100005ca:	973e                	add	a4,a4,a5
	uint32_t tmpreg = *(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_ch)* 0x14);
100005cc:	410087b7          	lui	a5,0x41008
100005d0:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
100005d2:	963e                	add	a2,a2,a5
100005d4:	4208                	lw	a0,0(a2)
	uint16_t pwm_cycle = (*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) )+(*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4))+2;
100005d6:	0742                	slli	a4,a4,0x10
100005d8:	8341                	srli	a4,a4,0x10
	
	uint16_t pwm_high_ouput_count = 0;
	uint16_t pwm_low_ouput_count = 0;
	if((duty_cnt == 0)||(duty_cnt == pwm_cycle))
100005da:	e999                	bnez	a1,100005f0 <pwm_duty_set+0x48>
	{
		tmpreg |= TIMER_PWM0N100_ENABLE;
		
		pwm_high_ouput_count = (duty_cnt)?(pwm_cycle -2):0;
		pwm_low_ouput_count =  (duty_cnt)?0:(pwm_cycle -2);
100005dc:	85ba                	mv	a1,a4
		tmpreg |= TIMER_PWM0N100_ENABLE;
100005de:	01056513          	ori	a0,a0,16
		pwm_low_ouput_count =  (duty_cnt)?0:(pwm_cycle -2);
100005e2:	4701                	li	a4,0
	{
		tmpreg &= ~TIMER_PWM0N100_ENABLE;
		pwm_high_ouput_count = duty_cnt -1;
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
	}
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_ch)* 0x14) = tmpreg;
100005e4:	c208                	sw	a0,0(a2)
	*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) = pwm_low_ouput_count;
100005e6:	00b31023          	sh	a1,0(t1)
	*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4) = pwm_high_ouput_count;
100005ea:	00e69023          	sh	a4,0(a3)
}
100005ee:	8082                	ret
	uint16_t pwm_cycle = (*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) )+(*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4))+2;
100005f0:	00270793          	addi	a5,a4,2
100005f4:	07c2                	slli	a5,a5,0x10
100005f6:	83c1                	srli	a5,a5,0x10
	if((duty_cnt == 0)||(duty_cnt == pwm_cycle))
100005f8:	00b79663          	bne	a5,a1,10000604 <pwm_duty_set+0x5c>
		tmpreg |= TIMER_PWM0N100_ENABLE;
100005fc:	01056513          	ori	a0,a0,16
		pwm_low_ouput_count =  (duty_cnt)?0:(pwm_cycle -2);
10000600:	4581                	li	a1,0
10000602:	b7cd                	j	100005e4 <pwm_duty_set+0x3c>
		pwm_high_ouput_count = duty_cnt -1;
10000604:	fff58713          	addi	a4,a1,-1
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
10000608:	40b785b3          	sub	a1,a5,a1
1000060c:	15fd                	addi	a1,a1,-1
		pwm_high_ouput_count = duty_cnt -1;
1000060e:	0742                	slli	a4,a4,0x10
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
10000610:	05c2                	slli	a1,a1,0x10
		tmpreg &= ~TIMER_PWM0N100_ENABLE;
10000612:	993d                	andi	a0,a0,-17
		pwm_high_ouput_count = duty_cnt -1;
10000614:	8341                	srli	a4,a4,0x10
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
10000616:	81c1                	srli	a1,a1,0x10
10000618:	b7f1                	j	100005e4 <pwm_duty_set+0x3c>

1000061a <duty_now>:
    F.fading = 0;
1000061a:	200027b7          	lui	a5,0x20002
1000061e:	8e478793          	addi	a5,a5,-1820 # 200018e4 <id_map>
	pwm_duty_set(my_light_pwm.pwm_CH, (uint16_t)duty);
10000622:	01051593          	slli	a1,a0,0x10
    F.cur = F.tgt = d;
10000626:	46a7aa23          	sw	a0,1140(a5)
1000062a:	46a7a823          	sw	a0,1136(a5)
1000062e:	81c1                	srli	a1,a1,0x10
10000630:	4511                	li	a0,4
    F.fading = 0;
10000632:	46078e23          	sb	zero,1148(a5)
10000636:	bf8d                	j	100005a8 <pwm_duty_set>

10000638 <feat_pwm>:
    if (F.seq_kind) return;                         /* 표시 중에는 출력하지 않음 (시퀀서가 램프를 점유) */
10000638:	200027b7          	lui	a5,0x20002
1000063c:	8e478793          	addi	a5,a5,-1820 # 200018e4 <id_map>
10000640:	47f7c703          	lbu	a4,1151(a5)
10000644:	eb1d                	bnez	a4,1000067a <feat_pwm+0x42>
    if (F.running && feat_fade_on() && duty != F.cur) {
10000646:	47e7c703          	lbu	a4,1150(a5)
1000064a:	cb0d                	beqz	a4,1000067c <feat_pwm+0x44>
1000064c:	4547c703          	lbu	a4,1108(a5)
10000650:	c715                	beqz	a4,1000067c <feat_pwm+0x44>
10000652:	4707a703          	lw	a4,1136(a5)
10000656:	02a70363          	beq	a4,a0,1000067c <feat_pwm+0x44>
    if (!F.fading) { F.fading = 1; F.fade_t = NOW() - 10000U; }
1000065a:	47c7c703          	lbu	a4,1148(a5)
    F.tgt = duty;
1000065e:	46a7aa23          	sw	a0,1140(a5)
    if (!F.fading) { F.fading = 1; F.fade_t = NOW() - 10000U; }
10000662:	ef01                	bnez	a4,1000067a <feat_pwm+0x42>
        if (!F.fading) { F.fading = 1; F.fade_t = NOW() - 10000U; }
10000664:	4705                	li	a4,1
10000666:	46e78e23          	sb	a4,1148(a5)
1000066a:	3447a703          	lw	a4,836(a5)
1000066e:	76f9                	lui	a3,0xffffe
10000670:	8f068693          	addi	a3,a3,-1808 # ffffd8f0 <__StackTop+0xdfff98f0>
10000674:	9736                	add	a4,a4,a3
10000676:	46e7ac23          	sw	a4,1144(a5)
}
1000067a:	8082                	ret
    if (!fade) { duty_now(duty); return; }
1000067c:	bf79                	j	1000061a <duty_now>

1000067e <dev_set_light_on_full>:
{
1000067e:	1161                	addi	sp,sp,-8
10000680:	c022                	sw	s0,0(sp)
    return app_param.group;
}

uint8_t param_get_on_duty(void)
{
	return app_param.on_duty;
10000682:	20002437          	lui	s0,0x20002
10000686:	c206                	sw	ra,4(sp)
10000688:	8e440413          	addi	s0,s0,-1820 # 200018e4 <id_map>
1000068c:	45344783          	lbu	a5,1107(s0)
10000690:	4501                	li	a0,0
	light_out(PCT2DUTY(param_get_on_duty()));
10000692:	c791                	beqz	a5,1000069e <dev_set_light_on_full+0x20>
10000694:	4779                	li	a4,30
10000696:	02e787b3          	mul	a5,a5,a4
1000069a:	fff78513          	addi	a0,a5,-1
	feat_pwm(duty);
1000069e:	3f69                	jal	10000638 <feat_pwm>
	light_status = LIGHT_STATUS_ON_FULL;
100006a0:	4785                	li	a5,1
}
100006a2:	4092                	lw	ra,4(sp)
	light_status = LIGHT_STATUS_ON_FULL;
100006a4:	44f42e23          	sw	a5,1116(s0)
}
100006a8:	4402                	lw	s0,0(sp)
100006aa:	0121                	addi	sp,sp,8
100006ac:	8082                	ret

100006ae <dev_set_light_on_trg>:
{
100006ae:	1161                	addi	sp,sp,-8
100006b0:	c022                	sw	s0,0(sp)
	light_out(PCT2DUTY(app_param.duty));
100006b2:	20002437          	lui	s0,0x20002
{
100006b6:	c206                	sw	ra,4(sp)
	light_out(PCT2DUTY(app_param.duty));
100006b8:	8e440413          	addi	s0,s0,-1820 # 200018e4 <id_map>
100006bc:	44244783          	lbu	a5,1090(s0)
100006c0:	4501                	li	a0,0
100006c2:	c791                	beqz	a5,100006ce <dev_set_light_on_trg+0x20>
100006c4:	4779                	li	a4,30
100006c6:	02e787b3          	mul	a5,a5,a4
100006ca:	fff78513          	addi	a0,a5,-1
	feat_pwm(duty);
100006ce:	37ad                	jal	10000638 <feat_pwm>
	light_status = LIGHT_STATUS_ON_TRG;
100006d0:	4789                	li	a5,2
}
100006d2:	4092                	lw	ra,4(sp)
	light_status = LIGHT_STATUS_ON_TRG;
100006d4:	44f42e23          	sw	a5,1116(s0)
}
100006d8:	4402                	lw	s0,0(sp)
100006da:	0121                	addi	sp,sp,8
100006dc:	8082                	ret

100006de <dev_set_light_on_dim>:
{
100006de:	1161                	addi	sp,sp,-8
100006e0:	c022                	sw	s0,0(sp)
	light_out((PWM_CYCLE_CNT * app_param.dim_duty) / 100);
100006e2:	20002437          	lui	s0,0x20002
{
100006e6:	c206                	sw	ra,4(sp)
	light_out((PWM_CYCLE_CNT * app_param.dim_duty) / 100);
100006e8:	8e440413          	addi	s0,s0,-1820 # 200018e4 <id_map>
100006ec:	44344503          	lbu	a0,1091(s0)
	feat_pwm(duty);
100006f0:	47f9                	li	a5,30
100006f2:	02f50533          	mul	a0,a0,a5
100006f6:	3789                	jal	10000638 <feat_pwm>
	light_status = LIGHT_STATUS_ON_DIM;
100006f8:	478d                	li	a5,3
}
100006fa:	4092                	lw	ra,4(sp)
	light_status = LIGHT_STATUS_ON_DIM;
100006fc:	44f42e23          	sw	a5,1116(s0)
}
10000700:	4402                	lw	s0,0(sp)
10000702:	0121                	addi	sp,sp,8
10000704:	8082                	ret

10000706 <dev_set_light_off>:
{
10000706:	1171                	addi	sp,sp,-4
	feat_pwm(duty);
10000708:	4501                	li	a0,0
{
1000070a:	c006                	sw	ra,0(sp)
	feat_pwm(duty);
1000070c:	3735                	jal	10000638 <feat_pwm>
}
1000070e:	4082                	lw	ra,0(sp)
	light_status = LIGHT_STATUS_OFF;
10000710:	200027b7          	lui	a5,0x20002
10000714:	d407a023          	sw	zero,-704(a5) # 20001d40 <light_status>
}
10000718:	0111                	addi	sp,sp,4
1000071a:	8082                	ret

1000071c <dev_light_reapply>:
}

/* 현재 상태 그대로 밝기만 다시 적용 (밝기 키 ±5 %, 0x02/0x06 등) */
void dev_light_reapply(void)
{
	switch (light_status) {
1000071c:	200027b7          	lui	a5,0x20002
10000720:	d407a783          	lw	a5,-704(a5) # 20001d40 <light_status>
10000724:	4709                	li	a4,2
10000726:	00e78b63          	beq	a5,a4,1000073c <dev_light_reapply+0x20>
1000072a:	00f76463          	bltu	a4,a5,10000732 <dev_light_reapply+0x16>
1000072e:	e791                	bnez	a5,1000073a <dev_light_reapply+0x1e>
		case LIGHT_STATUS_ON_FULL: dev_set_light_on_full(); break;
		case LIGHT_STATUS_ON_TRG:  dev_set_light_on_trg();  break;
		case LIGHT_STATUS_ON_DIM:  dev_set_light_on_dim();  break;
		case LIGHT_STATUS_OFF:     dev_set_light_off();     break;
10000730:	bfd9                	j	10000706 <dev_set_light_off>
	switch (light_status) {
10000732:	470d                	li	a4,3
10000734:	00e78563          	beq	a5,a4,1000073e <dev_light_reapply+0x22>
10000738:	8082                	ret
		case LIGHT_STATUS_ON_FULL: dev_set_light_on_full(); break;
1000073a:	b791                	j	1000067e <dev_set_light_on_full>
		case LIGHT_STATUS_ON_TRG:  dev_set_light_on_trg();  break;
1000073c:	bf8d                	j	100006ae <dev_set_light_on_trg>
		case LIGHT_STATUS_ON_DIM:  dev_set_light_on_dim();  break;
1000073e:	b745                	j	100006de <dev_set_light_on_dim>

10000740 <seq_out>:
    if (d == D_ON) d = PCT2DUTY(param_get_on_duty());
10000740:	67c1                	lui	a5,0x10
10000742:	17fd                	addi	a5,a5,-1 # ffff <driver_gpio.c.1b47d5f9+0xa29>
10000744:	00f51d63          	bne	a0,a5,1000075e <seq_out+0x1e>
10000748:	200027b7          	lui	a5,0x20002
1000074c:	d377c783          	lbu	a5,-713(a5) # 20001d37 <app_param+0x13>
10000750:	4501                	li	a0,0
10000752:	c791                	beqz	a5,1000075e <seq_out+0x1e>
10000754:	4779                	li	a4,30
10000756:	02e787b3          	mul	a5,a5,a4
1000075a:	fff78513          	addi	a0,a5,-1
    if (fade && feat_fade_on()) {
1000075e:	c98d                	beqz	a1,10000790 <seq_out+0x50>
}

uint8_t param_get_fx_fade(void)
{
	return app_param.fx_fade;
10000760:	200027b7          	lui	a5,0x20002
10000764:	8e478793          	addi	a5,a5,-1820 # 200018e4 <id_map>
10000768:	4547c703          	lbu	a4,1108(a5)
1000076c:	c315                	beqz	a4,10000790 <seq_out+0x50>
        if (!F.fading) { F.fading = 1; F.fade_t = NOW() - 10000U; }
1000076e:	47c7c703          	lbu	a4,1148(a5)
        F.tgt = d;
10000772:	46a7aa23          	sw	a0,1140(a5)
        if (!F.fading) { F.fading = 1; F.fade_t = NOW() - 10000U; }
10000776:	ef11                	bnez	a4,10000792 <seq_out+0x52>
10000778:	4705                	li	a4,1
1000077a:	46e78e23          	sb	a4,1148(a5)
1000077e:	3447a703          	lw	a4,836(a5)
10000782:	76f9                	lui	a3,0xffffe
10000784:	8f068693          	addi	a3,a3,-1808 # ffffd8f0 <__StackTop+0xdfff98f0>
10000788:	9736                	add	a4,a4,a3
1000078a:	46e7ac23          	sw	a4,1144(a5)
1000078e:	8082                	ret
        duty_now(d);
10000790:	b569                	j	1000061a <duty_now>
}
10000792:	8082                	ret

10000794 <feat_seq_start>:
    F.seq_kind = (uint8_t)kind; F.seq_step = (uint8_t)first; F.seq_t = NOW();
10000794:	200027b7          	lui	a5,0x20002
10000798:	8e478793          	addi	a5,a5,-1820 # 200018e4 <id_map>
1000079c:	3447a703          	lw	a4,836(a5)
{
100007a0:	1151                	addi	sp,sp,-12
100007a2:	c222                	sw	s0,4(sp)
100007a4:	c026                	sw	s1,0(sp)
100007a6:	c406                	sw	ra,8(sp)
    F.seq_kind = (uint8_t)kind; F.seq_step = (uint8_t)first; F.seq_t = NOW();
100007a8:	48e7a223          	sw	a4,1156(a5)
	light_status = LIGHT_STATUS_SEQ;
100007ac:	4715                	li	a4,5
100007ae:	46a78fa3          	sb	a0,1151(a5)
100007b2:	48b78023          	sb	a1,1152(a5)
100007b6:	44e7ae23          	sw	a4,1116(a5)
    if (kind == SEQ_BOOT && first == 0) duty_now(300);          /* WRR: 10 % 에서 시작 */
100007ba:	40b007b3          	neg	a5,a1
100007be:	0067f413          	andi	s0,a5,6
100007c2:	100054b7          	lui	s1,0x10005
100007c6:	4785                	li	a5,1
100007c8:	30848493          	addi	s1,s1,776 # 10005308 <gpadc_batvoltoffset>
100007cc:	00f50e63          	beq	a0,a5,100007e8 <feat_seq_start+0x54>
static const uint16_t *seq_step_of(uint32_t kind, uint32_t i) { return kind == SEQ_BOOT ? k_seq_boot[i] : k_seq_ack[i]; }
100007d0:	04c1                	addi	s1,s1,16
100007d2:	008487b3          	add	a5,s1,s0
}
100007d6:	4412                	lw	s0,4(sp)
100007d8:	40a2                	lw	ra,8(sp)
100007da:	4482                	lw	s1,0(sp)
    seq_out(s[0], s[2]);
100007dc:	0047d583          	lhu	a1,4(a5)
100007e0:	0007d503          	lhu	a0,0(a5)
}
100007e4:	0131                	addi	sp,sp,12
    seq_out(s[0], s[2]);
100007e6:	bfa9                	j	10000740 <seq_out>
    if (kind == SEQ_BOOT && first == 0) duty_now(300);          /* WRR: 10 % 에서 시작 */
100007e8:	e581                	bnez	a1,100007f0 <feat_seq_start+0x5c>
100007ea:	12c00513          	li	a0,300
100007ee:	3535                	jal	1000061a <duty_now>
static const uint16_t *seq_step_of(uint32_t kind, uint32_t i) { return kind == SEQ_BOOT ? k_seq_boot[i] : k_seq_ack[i]; }
100007f0:	03048493          	addi	s1,s1,48
100007f4:	bff9                	j	100007d2 <feat_seq_start+0x3e>

100007f6 <print_string_to_buf>:

#if(LOG_ENABLE)

static void print_string_to_buf(uint8_t* uartSndBuf, uint8_t* uartSndBufUseLen, uint8_t* buf, int len)
{
	for(uint8_t i = 0; i < len; i ++)
100007f6:	4781                	li	a5,0
	{
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
100007f8:	0c700313          	li	t1,199
	for(uint8_t i = 0; i < len; i ++)
100007fc:	00d7c363          	blt	a5,a3,10000802 <print_string_to_buf+0xc>
		}
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];

		*uartSndBufUseLen = *uartSndBufUseLen+1;
	}
}
10000800:	8082                	ret
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
10000802:	0005c703          	lbu	a4,0(a1)
10000806:	fee36de3          	bltu	t1,a4,10000800 <print_string_to_buf+0xa>
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
1000080a:	00f602b3          	add	t0,a2,a5
1000080e:	0002c283          	lbu	t0,0(t0)
10000812:	972a                	add	a4,a4,a0
	for(uint8_t i = 0; i < len; i ++)
10000814:	0785                	addi	a5,a5,1
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
10000816:	00570023          	sb	t0,0(a4)
		*uartSndBufUseLen = *uartSndBufUseLen+1;
1000081a:	0005c703          	lbu	a4,0(a1)
	for(uint8_t i = 0; i < len; i ++)
1000081e:	0ff7f793          	zext.b	a5,a5
		*uartSndBufUseLen = *uartSndBufUseLen+1;
10000822:	0705                	addi	a4,a4,1
10000824:	00e58023          	sb	a4,0(a1)
	for(uint8_t i = 0; i < len; i ++)
10000828:	bfd1                	j	100007fc <print_string_to_buf+0x6>

1000082a <hal_clock_time_exceed>:
1000082a:	200027b7          	lui	a5,0x20002
uint8_t hal_clock_time_exceed(uint64_t ref, uint32_t span_us)
{
	uint8_t ret = 0;
	uint32_t tick_temp = hal_clock_get_system_tick();

	if(tick_temp >= ref)
1000082e:	c287a783          	lw	a5,-984(a5) # 20001c28 <_u32_tick>
10000832:	ed91                	bnez	a1,1000084e <hal_clock_time_exceed+0x24>
10000834:	00a7ed63          	bltu	a5,a0,1000084e <hal_clock_time_exceed+0x24>
	{
		ret = ((tick_temp - ref) > span_us); 
10000838:	40a78533          	sub	a0,a5,a0
1000083c:	4705                	li	a4,1
1000083e:	00a7e563          	bltu	a5,a0,10000848 <hal_clock_time_exceed+0x1e>
10000842:	00a66363          	bltu	a2,a0,10000848 <hal_clock_time_exceed+0x1e>
10000846:	4701                	li	a4,0
10000848:	0ff77513          	zext.b	a0,a4
1000084c:	8082                	ret
	}
	else
	{
		ret = ((0xFFFFFFFF - ref + tick_temp) > span_us);
1000084e:	fff78713          	addi	a4,a5,-1
10000852:	40a70533          	sub	a0,a4,a0
10000856:	00f037b3          	snez	a5,a5
1000085a:	40b785b3          	sub	a1,a5,a1
1000085e:	00a73733          	sltu	a4,a4,a0
10000862:	4785                	li	a5,1
10000864:	00e59563          	bne	a1,a4,1000086e <hal_clock_time_exceed+0x44>
10000868:	00a66363          	bltu	a2,a0,1000086e <hal_clock_time_exceed+0x44>
1000086c:	4781                	li	a5,0
1000086e:	0ff7f513          	zext.b	a0,a5
	}

	return ret;
}
10000872:	8082                	ret

10000874 <hal_clock_time_run>:

void hal_clock_time_run(void)
{
	static uint32_t pre_tick = 0;

	uint32_t cur_tick = REG_RD(0x42000104);// (SYS_CTRL->AON_RTC);
10000874:	420007b7          	lui	a5,0x42000
10000878:	1047a683          	lw	a3,260(a5) # 42000104 <__StackTop+0x21ffc104>
	
	if(cur_tick >= pre_tick)
1000087c:	200027b7          	lui	a5,0x20002
10000880:	8e478793          	addi	a5,a5,-1820 # 200018e4 <id_map>
10000884:	3447a703          	lw	a4,836(a5)
10000888:	5447a583          	lw	a1,1348(a5)
1000088c:	9736                	add	a4,a4,a3
1000088e:	8f0d                	sub	a4,a4,a1
		_u32_tick += (cur_tick - pre_tick);
		pre_tick = cur_tick;
	}
	else
	{
		_u32_tick += ( 0xFFFFFFFF- pre_tick + cur_tick);
10000890:	fff70613          	addi	a2,a4,-1
	if(cur_tick >= pre_tick)
10000894:	00b6e363          	bltu	a3,a1,1000089a <hal_clock_time_run+0x26>
		_u32_tick += (cur_tick - pre_tick);
10000898:	863a                	mv	a2,a4
1000089a:	34c7a223          	sw	a2,836(a5)
		pre_tick = cur_tick;
1000089e:	54d7a223          	sw	a3,1348(a5)
		pre_tick = cur_tick;
	}

}
100008a2:	8082                	ret

100008a4 <df1_iir_filter.constprop.0>:
void df1_iir_filter(df1_inst_t * S, long * pSrc, long * pDst)
100008a4:	1101                	addi	sp,sp,-32
100008a6:	cc22                	sw	s0,24(sp)
100008a8:	ca26                	sw	s1,20(sp)
100008aa:	ce06                	sw	ra,28(sp)
    int32_t shift = (15 - (int32_t)S->postShift); /* Post shift */
100008ac:	00c54783          	lbu	a5,12(a0)
100008b0:	473d                	li	a4,15
    uint32_t stage = (uint32_t)S->numStages;      /* Stage loop counter */
100008b2:	00054683          	lbu	a3,0(a0)
    int32_t shift = (15 - (int32_t)S->postShift); /* Post shift */
100008b6:	40f707b3          	sub	a5,a4,a5
100008ba:	4504                	lw	s1,8(a0)
    long *pIn = pSrc;                             /* Source pointer */
100008bc:	20002737          	lui	a4,0x20002
100008c0:	4140                	lw	s0,4(a0)
100008c2:	8e470713          	addi	a4,a4,-1820 # 200018e4 <id_map>
    int32_t shift = (15 - (int32_t)S->postShift); /* Post shift */
100008c6:	c23e                	sw	a5,4(sp)
    long *pIn = pSrc;                             /* Source pointer */
100008c8:	54870793          	addi	a5,a4,1352
            Xn = *pIn++;
100008cc:	0007a283          	lw	t0,0(a5)
					  Xn1 = pState[0];
100008d0:	00042303          	lw	t1,0(s0)
            acc = (int32_t) b0 *Xn;
100008d4:	4088                	lw	a0,0(s1)
            acc += (int32_t) b1 *Xn1;
100008d6:	40d0                	lw	a2,4(s1)
					  Yn1 = pState[2];
100008d8:	4418                	lw	a4,8(s0)
            acc = (int32_t) b0 *Xn;
100008da:	02a28533          	mul	a0,t0,a0
100008de:	c836                	sw	a3,16(sp)
					  Yn1 = pState[2];
100008e0:	c03a                	sw	a4,0(sp)
            acc = (int32_t) b0 *Xn;
100008e2:	c616                	sw	t0,12(sp)
            acc += (int32_t) b1 *Xn1;
100008e4:	c41a                	sw	t1,8(sp)
100008e6:	02c30633          	mul	a2,t1,a2
            acc = (int32_t) b0 *Xn;
100008ea:	41f55593          	srai	a1,a0,0x1f
            acc += (int32_t) b1 *Xn1;
100008ee:	41f65793          	srai	a5,a2,0x1f
100008f2:	9532                	add	a0,a0,a2
100008f4:	97ae                	add	a5,a5,a1
100008f6:	00c53633          	sltu	a2,a0,a2
100008fa:	963e                	add	a2,a2,a5
            acc += (int32_t) b2 *Xn2;
100008fc:	404c                	lw	a1,4(s0)
100008fe:	449c                	lw	a5,8(s1)
10000900:	02b787b3          	mul	a5,a5,a1
10000904:	41f7d593          	srai	a1,a5,0x1f
10000908:	95b2                	add	a1,a1,a2
            acc += (int32_t) a1 *Yn1;
1000090a:	44d0                	lw	a2,12(s1)
            acc += (int32_t) b2 *Xn2;
1000090c:	953e                	add	a0,a0,a5
1000090e:	00f537b3          	sltu	a5,a0,a5
            acc += (int32_t) a1 *Yn1;
10000912:	02c70633          	mul	a2,a4,a2
            acc += (int32_t) b2 *Xn2;
10000916:	97ae                	add	a5,a5,a1
            acc += (int32_t) a1 *Yn1;
10000918:	9532                	add	a0,a0,a2
1000091a:	41f65593          	srai	a1,a2,0x1f
1000091e:	95be                	add	a1,a1,a5
10000920:	00c53633          	sltu	a2,a0,a2
10000924:	962e                	add	a2,a2,a1
            acc += (int32_t) a2 *Yn2;
10000926:	489c                	lw	a5,16(s1)
10000928:	444c                	lw	a1,12(s0)
1000092a:	02b787b3          	mul	a5,a5,a1
1000092e:	41f7d593          	srai	a1,a5,0x1f
10000932:	953e                	add	a0,a0,a5
10000934:	95b2                	add	a1,a1,a2
            acc = acc >> shift;
10000936:	4612                	lw	a2,4(sp)
            acc += (int32_t) a2 *Yn2;
10000938:	00f537b3          	sltu	a5,a0,a5
            acc = acc >> shift;
1000093c:	95be                	add	a1,a1,a5
1000093e:	6e4040ef          	jal	10005022 <__ashrdi3>
            acc = acc > MAX_SATURATION_NUM ? MAX_SATURATION_NUM : acc;
10000942:	200027b7          	lui	a5,0x20002
10000946:	4322                	lw	t1,8(sp)
10000948:	42b2                	lw	t0,12(sp)
1000094a:	46c2                	lw	a3,16(sp)
1000094c:	8e478713          	addi	a4,a5,-1820 # 200018e4 <id_map>
10000950:	63a1                	lui	t2,0x8
10000952:	00b04563          	bgtz	a1,1000095c <df1_iir_filter.constprop.0+0xb8>
10000956:	e591                	bnez	a1,10000962 <df1_iir_filter.constprop.0+0xbe>
10000958:	00756563          	bltu	a0,t2,10000962 <df1_iir_filter.constprop.0+0xbe>
1000095c:	67a1                	lui	a5,0x8
1000095e:	fff78513          	addi	a0,a5,-1 # 7fff <param.c.a39b1a33+0x2eb>
            *pState++ = Yn2;
10000962:	4782                	lw	a5,0(sp)
            *pOut++ = (long)acc;
10000964:	54a72623          	sw	a0,1356(a4)
            *pState++ = Xn1;
10000968:	00542023          	sw	t0,0(s0)
            *pState++ = Yn2;
1000096c:	c45c                	sw	a5,12(s0)
            *pState++ = Xn2;
1000096e:	00642223          	sw	t1,4(s0)
            *pState++ = Yn1;
10000972:	c408                	sw	a0,8(s0)
            pIn = pDst;
10000974:	200027b7          	lui	a5,0x20002
       } while (--stage);
10000978:	16fd                	addi	a3,a3,-1
1000097a:	04d1                	addi	s1,s1,20
1000097c:	0441                	addi	s0,s0,16
            pIn = pDst;
1000097e:	e3078793          	addi	a5,a5,-464 # 20001e30 <output>
       } while (--stage);
10000982:	f6a9                	bnez	a3,100008cc <df1_iir_filter.constprop.0+0x28>
}
10000984:	40f2                	lw	ra,28(sp)
10000986:	4462                	lw	s0,24(sp)
10000988:	44d2                	lw	s1,20(sp)
1000098a:	6105                	addi	sp,sp,32
1000098c:	8082                	ret

1000098e <gpio_set_input.constprop.0>:
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
1000098e:	40010737          	lui	a4,0x40010
 * @see ENUM_GPIO_MODE for available input modes
 */
void gpio_set_input(uint32_t gpio_bits,ENUM_GPIO_MODE mode)
{
	uint32_t cfg_val = (mode&0xE0)| 0x0;
    for (int i = 0; i < GPIO_MAX; i++)
10000992:	4781                	li	a5,0
    {
		if(gpio_bits&(0x1<<i))
10000994:	4585                	li	a1,1
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10000996:	20070713          	addi	a4,a4,512 # 40010200 <__StackTop+0x2000c200>
1000099a:	02000313          	li	t1,32
    for (int i = 0; i < GPIO_MAX; i++)
1000099e:	4661                	li	a2,24
		if(gpio_bits&(0x1<<i))
100009a0:	00f596b3          	sll	a3,a1,a5
100009a4:	8ee9                	and	a3,a3,a0
100009a6:	c689                	beqz	a3,100009b0 <gpio_set_input.constprop.0+0x22>
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
100009a8:	00e786b3          	add	a3,a5,a4
100009ac:	00668023          	sb	t1,0(a3)
    for (int i = 0; i < GPIO_MAX; i++)
100009b0:	0785                	addi	a5,a5,1
100009b2:	fec797e3          	bne	a5,a2,100009a0 <gpio_set_input.constprop.0+0x12>

        gpio_set_func(i, cfg_val);
    }

	GPIO_INOUT->GPIO_OE &=~gpio_bits;
100009b6:	400107b7          	lui	a5,0x40010
100009ba:	5b98                	lw	a4,48(a5)
100009bc:	fff54513          	not	a0,a0
100009c0:	8d79                	and	a0,a0,a4
100009c2:	db88                	sw	a0,48(a5)
}
100009c4:	8082                	ret

100009c6 <scl_release_high>:
    gpio_set_input(s_scl_mask, GPIO_MODE_IN_PULL_UP);
100009c6:	200027b7          	lui	a5,0x20002
100009ca:	e187a503          	lw	a0,-488(a5) # 20001e18 <s_scl_mask>
100009ce:	b7c1                	j	1000098e <gpio_set_input.constprop.0>

100009d0 <sda_release_high>:
}

static inline void sda_release_high(void)
{
    gpio_set_input(s_sda_mask, GPIO_MODE_IN_PULL_UP);
100009d0:	200027b7          	lui	a5,0x20002
100009d4:	e1c7a503          	lw	a0,-484(a5) # 20001e1c <s_sda_mask>
100009d8:	bf5d                	j	1000098e <gpio_set_input.constprop.0>

100009da <clkcal_delayus.constprop.0>:
    ts = SYS_CTRL->AON_RTC;
100009da:	40000737          	lui	a4,0x40000
100009de:	0b072783          	lw	a5,176(a4) # 400000b0 <__StackTop+0x1fffc0b0>
    td = ts + tl;
100009e2:	0789                	addi	a5,a5,2
        tl = SYS_CTRL->AON_RTC;
100009e4:	0b072683          	lw	a3,176(a4)
        if(tl >= td) break;
100009e8:	fef6eee3          	bltu	a3,a5,100009e4 <clkcal_delayus.constprop.0+0xa>
}
100009ec:	8082                	ret

100009ee <gpadc_get_sample>:
{
100009ee:	fcc10113          	addi	sp,sp,-52
100009f2:	d622                	sw	s0,44(sp)
    gpadc_ctrl = GPADC_ANA->GPADC_CTRL;
100009f4:	40040437          	lui	s0,0x40040
100009f8:	00445783          	lhu	a5,4(s0) # 40040004 <__StackTop+0x2003c004>
{
100009fc:	d806                	sw	ra,48(sp)
100009fe:	d426                	sw	s1,40(sp)
    gpadc_ctrl = GPADC_ANA->GPADC_CTRL;
10000a00:	07c2                	slli	a5,a5,0x10
10000a02:	83c1                	srli	a5,a5,0x10
10000a04:	c43e                	sw	a5,8(sp)
    gpadc_clk_ctrl = GPADC_DIG->GPADC_CLK_CTRL;
10000a06:	583c                	lw	a5,112(s0)
    GPADC_ANA->GPADC_CTRL_b.RG_GPADC_VIP_SEL = channel;
10000a08:	893d                	andi	a0,a0,15
10000a0a:	200024b7          	lui	s1,0x20002
    gpadc_clk_ctrl = GPADC_DIG->GPADC_CLK_CTRL;
10000a0e:	c83e                	sw	a5,16(sp)
    gpadc_action = GPADC_DIG->GPADC_ACTION;
10000a10:	503c                	lw	a5,96(s0)
10000a12:	8e448493          	addi	s1,s1,-1820 # 200018e4 <id_map>
10000a16:	ca3e                	sw	a5,20(sp)
    gpadc_cmd = GPADC_ANA->GPADC_EN;
10000a18:	00044783          	lbu	a5,0(s0)
10000a1c:	0ff7f793          	zext.b	a5,a5
10000a20:	c63e                	sw	a5,12(sp)
    GPADC_ANA->GPADC_CTRL_b.RG_GPADC_VIP_SEL = channel;
10000a22:	00445783          	lhu	a5,4(s0)
10000a26:	9bc1                	andi	a5,a5,-16
10000a28:	8fc9                	or	a5,a5,a0
10000a2a:	00f41223          	sh	a5,4(s0)
    DELAY_US(2);
10000a2e:	3775                	jal	100009da <clkcal_delayus.constprop.0>
  GPADC_DIG->GPADC_INT_CTRL_BYTE[0] = ~ADC_FLAG;
10000a30:	57f1                	li	a5,-4
10000a32:	06f40423          	sb	a5,104(s0)
    DELAY_US(2);
10000a36:	3755                	jal	100009da <clkcal_delayus.constprop.0>
    GPADC_DIG->GPADC_CLK_CTRL = 0x30E;
10000a38:	30e00793          	li	a5,782
10000a3c:	d83c                	sw	a5,112(s0)
    GPADC_DIG->GPADC_ACTION = 0x7002;
10000a3e:	679d                	lui	a5,0x7
10000a40:	0789                	addi	a5,a5,2 # 7002 <event.c.c981b78e+0x377>
10000a42:	d03c                	sw	a5,96(s0)
    GPADC_ANA->GPADC_EN = 0x0002;
10000a44:	4789                	li	a5,2
10000a46:	00f40023          	sb	a5,0(s0)
    GPADC_DIG->GPADC_ACTION |= (uint32_t)(ENABLE << 31);
10000a4a:	503c                	lw	a5,96(s0)
10000a4c:	80000737          	lui	a4,0x80000
10000a50:	8fd9                	or	a5,a5,a4
10000a52:	d03c                	sw	a5,96(s0)
    gpadc_WaitWorkDone();
10000a54:	3241                	jal	100003d4 <gpadc_WaitWorkDone>
    return GPADC_DIG->GPADC_SAMP;
10000a56:	5468                	lw	a0,108(s0)
    vip_sel = ((GPADC_ANA->GPADC_CTRL) >>  0) & 0x0f;
10000a58:	00445783          	lhu	a5,4(s0)
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x3;
10000a5c:	00445403          	lhu	s0,4(s0)
    if (vip_sel == GPADC_CHANNEL_P_BAT)
10000a60:	4725                	li	a4,9
10000a62:	8bbd                	andi	a5,a5,15
10000a64:	06e78f63          	beq	a5,a4,10000ae2 <gpadc_get_sample+0xf4>
10000a68:	0442                	slli	s0,s0,0x10
10000a6a:	8041                	srli	s0,s0,0x10
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x3;
10000a6c:	8035                	srli	s0,s0,0xd
10000a6e:	880d                	andi	s0,s0,3
        for(int i=0; i<4; i++)
10000a70:	c002                	sw	zero,0(sp)
    GPADC_DIG->GPADC_ACTION |= (uint32_t)(ENABLE << 31);
10000a72:	400407b7          	lui	a5,0x40040
10000a76:	53b8                	lw	a4,96(a5)
10000a78:	800006b7          	lui	a3,0x80000
10000a7c:	8f55                	or	a4,a4,a3
10000a7e:	d3b8                	sw	a4,96(a5)
            gpadc_WaitWorkDone();
10000a80:	3a91                	jal	100003d4 <gpadc_WaitWorkDone>
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x03;
10000a82:	40040637          	lui	a2,0x40040
    return GPADC_DIG->GPADC_SAMP;
10000a86:	400407b7          	lui	a5,0x40040
10000a8a:	57f8                	lw	a4,108(a5)
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x03;
10000a8c:	00465683          	lhu	a3,4(a2) # 40040004 <__StackTop+0x2003c004>
    vip_sel = ((GPADC_ANA->GPADC_CTRL) >>  0) & 0x0f;
10000a90:	00465783          	lhu	a5,4(a2)
    samp = gpadc_GetConversionValue();
10000a94:	0742                	slli	a4,a4,0x10
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x03;
10000a96:	82b5                	srli	a3,a3,0xd
10000a98:	8bbd                	andi	a5,a5,15
10000a9a:	c23e                	sw	a5,4(sp)
    if (vip_sel == GPADC_CHANNEL_P_BAT){
10000a9c:	4612                	lw	a2,4(sp)
10000a9e:	47a5                	li	a5,9
    samp = gpadc_GetConversionValue();
10000aa0:	8341                	srli	a4,a4,0x10
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x03;
10000aa2:	8a8d                	andi	a3,a3,3
    if (vip_sel == GPADC_CHANNEL_P_BAT){
10000aa4:	08f61963          	bne	a2,a5,10000b36 <gpadc_get_sample+0x148>
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
10000aa8:	5504a503          	lw	a0,1360(s1)
10000aac:	5544a783          	lw	a5,1364(s1)
10000ab0:	02a70533          	mul	a0,a4,a0
10000ab4:	953e                	add	a0,a0,a5
10000ab6:	6785                	lui	a5,0x1
10000ab8:	02f54533          	div	a0,a0,a5
        volt = gpadc_InternalSearchBATVoltageOffset(volt);
10000abc:	0542                	slli	a0,a0,0x10
10000abe:	8141                	srli	a0,a0,0x10
10000ac0:	3289                	jal	10000402 <gpadc_InternalSearchBATVoltageOffset>
        return volt;
10000ac2:	01051793          	slli	a5,a0,0x10
    return (uint16_t)volt;
10000ac6:	83c1                	srli	a5,a5,0x10
            volt = GPADC_GetConversionVoltage();
10000ac8:	873e                	mv	a4,a5
            if(((div_sel == 0) && (volt >= GPADC_DIV1_VALID_MIN) && (volt <= GPADC_DIV1_VALID_MAX)) ||
10000aca:	1e041963          	bnez	s0,10000cbc <gpadc_get_sample+0x2ce>
10000ace:	08c00693          	li	a3,140
10000ad2:	02f6da63          	bge	a3,a5,10000b06 <gpadc_get_sample+0x118>
            else if(volt <= GPADC_DIV2_VALID_MAX)   div_sel = 1;
10000ad6:	6a400713          	li	a4,1700
10000ada:	4405                	li	s0,1
10000adc:	20f75c63          	bge	a4,a5,10000cf4 <gpadc_get_sample+0x306>
10000ae0:	aacd                	j	10000cd2 <gpadc_get_sample+0x2e4>
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
10000ae2:	5504a783          	lw	a5,1360(s1)
    samp = gpadc_GetConversionValue();
10000ae6:	0542                	slli	a0,a0,0x10
10000ae8:	8141                	srli	a0,a0,0x10
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
10000aea:	02f50533          	mul	a0,a0,a5
10000aee:	5544a783          	lw	a5,1364(s1)
10000af2:	953e                	add	a0,a0,a5
10000af4:	6785                	lui	a5,0x1
10000af6:	02f54533          	div	a0,a0,a5
        volt = gpadc_InternalSearchBATVoltageOffset(volt);
10000afa:	0542                	slli	a0,a0,0x10
10000afc:	8141                	srli	a0,a0,0x10
10000afe:	3211                	jal	10000402 <gpadc_InternalSearchBATVoltageOffset>
10000b00:	872a                	mv	a4,a0
        g_gpadc_vbat = volt;
10000b02:	54a49c23          	sh	a0,1368(s1)
    GPADC_ANA->GPADC_CTRL = gpadc_ctrl;
10000b06:	46a2                	lw	a3,8(sp)
10000b08:	400407b7          	lui	a5,0x40040
    if(volt < 0) volt = 0;
10000b0c:	fff74513          	not	a0,a4
    GPADC_ANA->GPADC_CTRL = gpadc_ctrl;
10000b10:	00d79223          	sh	a3,4(a5) # 40040004 <__StackTop+0x2003c004>
    GPADC_DIG->GPADC_CLK_CTRL = gpadc_clk_ctrl;
10000b14:	46c2                	lw	a3,16(sp)
}
10000b16:	50c2                	lw	ra,48(sp)
10000b18:	5432                	lw	s0,44(sp)
    GPADC_DIG->GPADC_CLK_CTRL = gpadc_clk_ctrl;
10000b1a:	dbb4                	sw	a3,112(a5)
    GPADC_DIG->GPADC_ACTION = gpadc_action;
10000b1c:	46d2                	lw	a3,20(sp)
    if(volt < 0) volt = 0;
10000b1e:	857d                	srai	a0,a0,0x1f
10000b20:	8d79                	and	a0,a0,a4
    GPADC_DIG->GPADC_ACTION = gpadc_action;
10000b22:	d3b4                	sw	a3,96(a5)
    GPADC_ANA->GPADC_EN = gpadc_cmd;
10000b24:	46b2                	lw	a3,12(sp)
    return volt;
10000b26:	0542                	slli	a0,a0,0x10
}
10000b28:	54a2                	lw	s1,40(sp)
    GPADC_ANA->GPADC_EN = gpadc_cmd;
10000b2a:	00d78023          	sb	a3,0(a5)
    return volt;
10000b2e:	8141                	srli	a0,a0,0x10
}
10000b30:	03410113          	addi	sp,sp,52
10000b34:	8082                	ret
        if(div_sel == 0){
10000b36:	10069563          	bnez	a3,10000c40 <gpadc_get_sample+0x252>
            a = g_gpadc_div1_a;
10000b3a:	55c4a603          	lw	a2,1372(s1)
            b = g_gpadc_div1_b;
10000b3e:	5604a783          	lw	a5,1376(s1)
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
10000b42:	02c70733          	mul	a4,a4,a2
    if (g_gpadc_vbat < 1900){
10000b46:	5584d583          	lhu	a1,1368(s1)
10000b4a:	6305                	lui	t1,0x1
10000b4c:	10005537          	lui	a0,0x10005
10000b50:	d1530313          	addi	t1,t1,-747 # d15 <__STACK_SIZE+0xa15>
10000b54:	30850513          	addi	a0,a0,776 # 10005308 <gpadc_batvoltoffset>
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
10000b58:	973e                	add	a4,a4,a5
10000b5a:	6785                	lui	a5,0x1
10000b5c:	02f74733          	div	a4,a4,a5
    uint16_t div_max[] = {200, 1700, 2600, 3300};
10000b60:	06a407b7          	lui	a5,0x6a40
10000b64:	0c878793          	addi	a5,a5,200 # 6a400c8 <__ROM_SIZE+0x6a000c8>
10000b68:	cc3e                	sw	a5,24(sp)
10000b6a:	0ce417b7          	lui	a5,0xce41
10000b6e:	a2878793          	addi	a5,a5,-1496 # ce40a28 <__ROM_SIZE+0xce00a28>
10000b72:	ce3e                	sw	a5,28(sp)
    uint16_t div_min[] = {0,   120,  1600, 2500};
10000b74:	007807b7          	lui	a5,0x780
10000b78:	d03e                	sw	a5,32(sp)
10000b7a:	09c407b7          	lui	a5,0x9c40
10000b7e:	64078793          	addi	a5,a5,1600 # 9c40640 <__ROM_SIZE+0x9c00640>
10000b82:	d23e                	sw	a5,36(sp)
    if (g_gpadc_vbat < 1900){
10000b84:	76b00793          	li	a5,1899
        volt = gpadc_InternalSearchVoltageOffset(volt, div_sel);
10000b88:	0742                	slli	a4,a4,0x10
10000b8a:	8341                	srli	a4,a4,0x10
    if (g_gpadc_vbat < 1900){
10000b8c:	1ab7ff63          	bgeu	a5,a1,10000d4a <gpadc_get_sample+0x35c>
    else if (1900 <= g_gpadc_vbat && g_gpadc_vbat < 3300){
10000b90:	89458793          	addi	a5,a1,-1900
10000b94:	07c2                	slli	a5,a5,0x10
10000b96:	83c1                	srli	a5,a5,0x10
10000b98:	57700613          	li	a2,1399
10000b9c:	1af66d63          	bltu	a2,a5,10000d56 <gpadc_get_sample+0x368>
        vbat_column = (g_gpadc_vbat - 1900)/100;
10000ba0:	06400613          	li	a2,100
10000ba4:	02c5c633          	div	a2,a1,a2
        voltage_line = 33;
10000ba8:	02100793          	li	a5,33
        vbat_column = (g_gpadc_vbat - 1900)/100;
10000bac:	1635                	addi	a2,a2,-19
10000bae:	0642                	slli	a2,a2,0x10
10000bb0:	8241                	srli	a2,a2,0x10
    if(voltage < 3350){
10000bb2:	04e36763          	bltu	t1,a4,10000c00 <gpadc_get_sample+0x212>
        voltage_line = ((voltage + 50) / 100)-1;
10000bb6:	06400313          	li	t1,100
10000bba:	03270793          	addi	a5,a4,50 # 80000032 <__StackTop+0x5fffc032>
10000bbe:	0267c7b3          	div	a5,a5,t1
        if((voltage+50) > div_max[div_sel]){
10000bc2:	00169313          	slli	t1,a3,0x1
10000bc6:	01810293          	addi	t0,sp,24
10000bca:	01030393          	addi	t2,t1,16
10000bce:	9396                	add	t2,t2,t0
10000bd0:	ff03d383          	lhu	t2,-16(t2) # 7ff0 <param.c.a39b1a33+0x2dc>
10000bd4:	03170293          	addi	t0,a4,49
        voltage_line = ((voltage + 50) / 100)-1;
10000bd8:	07c2                	slli	a5,a5,0x10
10000bda:	83c1                	srli	a5,a5,0x10
        if((voltage+50) > div_max[div_sel]){
10000bdc:	0872d763          	bge	t0,t2,10000c6a <gpadc_get_sample+0x27c>
        voltage_line = ((voltage + 50) / 100)-1;
10000be0:	17fd                	addi	a5,a5,-1
        if((voltage-50) < div_min[div_sel]){
10000be2:	0341                	addi	t1,t1,16
10000be4:	01810393          	addi	t2,sp,24
10000be8:	931e                	add	t1,t1,t2
10000bea:	ff835303          	lhu	t1,-8(t1)
            voltage_line -= 1;
10000bee:	07c2                	slli	a5,a5,0x10
        if((voltage-50) < div_min[div_sel]){
10000bf0:	fcf70293          	addi	t0,a4,-49
            voltage_line -= 1;
10000bf4:	83c1                	srli	a5,a5,0x10
        if((voltage-50) < div_min[div_sel]){
10000bf6:	00534563          	blt	t1,t0,10000c00 <gpadc_get_sample+0x212>
            voltage_line += 1;
10000bfa:	0785                	addi	a5,a5,1
10000bfc:	07c2                	slli	a5,a5,0x10
10000bfe:	83c1                	srli	a5,a5,0x10
    if (g_gpadc_vbat <= 1900){
10000c00:	76c00313          	li	t1,1900
10000c04:	06b36563          	bltu	t1,a1,10000c6e <gpadc_get_sample+0x280>
        offset = gpadc_voltoffset[voltage_line][0];
10000c08:	463d                	li	a2,15
10000c0a:	02c787b3          	mul	a5,a5,a2
10000c0e:	97aa                	add	a5,a5,a0
10000c10:	04878783          	lb	a5,72(a5)
    voltage = voltage + offset;
10000c14:	97ba                	add	a5,a5,a4
        volt = gpadc_InternalSearchVoltageOffset(volt, div_sel);
10000c16:	07c2                	slli	a5,a5,0x10
10000c18:	87c1                	srai	a5,a5,0x10
        if ((div_sel != 0) && (vip_sel == GPADC_CHANNEL_GPIO15)){
10000c1a:	ce89                	beqz	a3,10000c34 <gpadc_get_sample+0x246>
10000c1c:	4692                	lw	a3,4(sp)
10000c1e:	4711                	li	a4,4
10000c20:	00e69a63          	bne	a3,a4,10000c34 <gpadc_get_sample+0x246>
            volt = volt*1000/995;
10000c24:	3e800713          	li	a4,1000
10000c28:	02e787b3          	mul	a5,a5,a4
10000c2c:	3e300713          	li	a4,995
10000c30:	02e7c7b3          	div	a5,a5,a4
    if(volt < 0) volt = 0;
10000c34:	fff7c713          	not	a4,a5
10000c38:	877d                	srai	a4,a4,0x1f
10000c3a:	8ff9                	and	a5,a5,a4
    return (uint16_t)volt;
10000c3c:	07c2                	slli	a5,a5,0x10
10000c3e:	b561                	j	10000ac6 <gpadc_get_sample+0xd8>
        } else if(div_sel == 1){
10000c40:	4785                	li	a5,1
10000c42:	00f69763          	bne	a3,a5,10000c50 <gpadc_get_sample+0x262>
            a = g_gpadc_div2_a;
10000c46:	5644a603          	lw	a2,1380(s1)
            b = g_gpadc_div2_b;
10000c4a:	5684a783          	lw	a5,1384(s1)
10000c4e:	bdd5                	j	10000b42 <gpadc_get_sample+0x154>
        } else if(div_sel == 2){
10000c50:	4789                	li	a5,2
10000c52:	00f69763          	bne	a3,a5,10000c60 <gpadc_get_sample+0x272>
            a = g_gpadc_div3_a;
10000c56:	56c4a603          	lw	a2,1388(s1)
            b = g_gpadc_div3_b;
10000c5a:	5704a783          	lw	a5,1392(s1)
10000c5e:	b5d5                	j	10000b42 <gpadc_get_sample+0x154>
            a = g_gpadc_div4_a;
10000c60:	5744a603          	lw	a2,1396(s1)
            b = g_gpadc_div4_b;
10000c64:	5784a783          	lw	a5,1400(s1)
10000c68:	bde9                	j	10000b42 <gpadc_get_sample+0x154>
            voltage_line -= 1;
10000c6a:	17f9                	addi	a5,a5,-2
10000c6c:	bf9d                	j	10000be2 <gpadc_get_sample+0x1f4>
    else if (g_gpadc_vbat >= 3250){
10000c6e:	6305                	lui	t1,0x1
10000c70:	cb130313          	addi	t1,t1,-847 # cb1 <__STACK_SIZE+0x9b1>
10000c74:	00b37963          	bgeu	t1,a1,10000c86 <gpadc_get_sample+0x298>
        offset = gpadc_voltoffset[voltage_line][14];
10000c78:	463d                	li	a2,15
10000c7a:	02c787b3          	mul	a5,a5,a2
10000c7e:	97aa                	add	a5,a5,a0
10000c80:	05678783          	lb	a5,86(a5)
10000c84:	bf41                	j	10000c14 <gpadc_get_sample+0x226>
        if ((abs(gpadc_voltoffset[voltage_line][vbat_column] - gpadc_voltoffset[voltage_line][vbat_column+1])) <= 4){
10000c86:	433d                	li	t1,15
10000c88:	02678333          	mul	t1,a5,t1
10000c8c:	932a                	add	t1,t1,a0
10000c8e:	9332                	add	t1,t1,a2
10000c90:	04830603          	lb	a2,72(t1)
10000c94:	04930783          	lb	a5,73(t1)
10000c98:	4321                	li	t1,8
10000c9a:	40f60533          	sub	a0,a2,a5
10000c9e:	0511                	addi	a0,a0,4
10000ca0:	00a36763          	bltu	t1,a0,10000cae <gpadc_get_sample+0x2c0>
            offset = (gpadc_voltoffset[voltage_line][vbat_column] + gpadc_voltoffset[voltage_line][vbat_column+1]) / 2;
10000ca4:	97b2                	add	a5,a5,a2
10000ca6:	4609                	li	a2,2
10000ca8:	02c7c7b3          	div	a5,a5,a2
10000cac:	b7a5                	j	10000c14 <gpadc_get_sample+0x226>
            offset = gpadc_voltoffset[voltage_line][vbat_column] + (remainder >> 4);
10000cae:	06400793          	li	a5,100
10000cb2:	02f5f7b3          	remu	a5,a1,a5
10000cb6:	8391                	srli	a5,a5,0x4
10000cb8:	97b2                	add	a5,a5,a2
10000cba:	bfa9                	j	10000c14 <gpadc_get_sample+0x226>
            if(((div_sel == 0) && (volt >= GPADC_DIV1_VALID_MIN) && (volt <= GPADC_DIV1_VALID_MAX)) ||
10000cbc:	4685                	li	a3,1
10000cbe:	06d41a63          	bne	s0,a3,10000d32 <gpadc_get_sample+0x344>
                ((div_sel == 1) && (volt >= GPADC_DIV2_VALID_MIN) && (volt <= GPADC_DIV2_VALID_MAX)) ||
10000cc2:	07700693          	li	a3,119
10000cc6:	06f6d263          	bge	a3,a5,10000d2a <gpadc_get_sample+0x33c>
10000cca:	6a400693          	li	a3,1700
10000cce:	e2f6dce3          	bge	a3,a5,10000b06 <gpadc_get_sample+0x118>
            else if(volt <= GPADC_DIV3_VALID_MAX)   div_sel = 2;
10000cd2:	6405                	lui	s0,0x1
10000cd4:	a2840413          	addi	s0,s0,-1496 # a28 <__STACK_SIZE+0x728>
            else                                    div_sel = 3;
10000cd8:	00f42433          	slt	s0,s0,a5
10000cdc:	0409                	addi	s0,s0,2
10000cde:	a819                	j	10000cf4 <gpadc_get_sample+0x306>
                ((div_sel == 2) && (volt >= GPADC_DIV3_VALID_MIN) && (volt <= GPADC_DIV3_VALID_MAX)) ||
10000ce0:	63f00693          	li	a3,1599
10000ce4:	02f6dd63          	bge	a3,a5,10000d1e <gpadc_get_sample+0x330>
10000ce8:	6685                	lui	a3,0x1
10000cea:	a2868693          	addi	a3,a3,-1496 # a28 <__STACK_SIZE+0x728>
                ((div_sel == 3) && (volt >= GPADC_DIV4_VALID_MIN) && (volt <= GPADC_DIV4_VALID_MAX)))
10000cee:	e0f6dce3          	bge	a3,a5,10000b06 <gpadc_get_sample+0x118>
            else                                    div_sel = 3;
10000cf2:	440d                	li	s0,3
            int t = GPADC_ANA->GPADC_CTRL;
10000cf4:	400406b7          	lui	a3,0x40040
10000cf8:	0046d703          	lhu	a4,4(a3) # 40040004 <__StackTop+0x2003c004>
            t &= (~(3 << 13));
10000cfc:	77e9                	lui	a5,0xffffa
10000cfe:	17fd                	addi	a5,a5,-1 # ffff9fff <__StackTop+0xdfff5fff>
10000d00:	8f7d                	and	a4,a4,a5
            t |= (div_sel << 13);
10000d02:	00d41793          	slli	a5,s0,0xd
            GPADC_ANA->GPADC_CTRL = t;
10000d06:	8fd9                	or	a5,a5,a4
10000d08:	00f69223          	sh	a5,4(a3)
            DELAY_US(2); // wait settle
10000d0c:	31f9                	jal	100009da <clkcal_delayus.constprop.0>
            if(i == 3) volt =0;//return 0xffff; // error value
10000d0e:	4702                	lw	a4,0(sp)
10000d10:	478d                	li	a5,3
10000d12:	00f70e63          	beq	a4,a5,10000d2e <gpadc_get_sample+0x340>
        for(int i=0; i<4; i++)
10000d16:	00170793          	addi	a5,a4,1
10000d1a:	c03e                	sw	a5,0(sp)
10000d1c:	bb99                	j	10000a72 <gpadc_get_sample+0x84>
            if(volt <= GPADC_DIV1_VALID_MAX)        div_sel = 0;
10000d1e:	08c00713          	li	a4,140
10000d22:	4401                	li	s0,0
10000d24:	fcf758e3          	bge	a4,a5,10000cf4 <gpadc_get_sample+0x306>
10000d28:	b37d                	j	10000ad6 <gpadc_get_sample+0xe8>
10000d2a:	4401                	li	s0,0
10000d2c:	b7e1                	j	10000cf4 <gpadc_get_sample+0x306>
            if(i == 3) volt =0;//return 0xffff; // error value
10000d2e:	4701                	li	a4,0
10000d30:	bbd9                	j	10000b06 <gpadc_get_sample+0x118>
                ((div_sel == 1) && (volt >= GPADC_DIV2_VALID_MIN) && (volt <= GPADC_DIV2_VALID_MAX)) ||
10000d32:	4689                	li	a3,2
10000d34:	fad406e3          	beq	s0,a3,10000ce0 <gpadc_get_sample+0x2f2>
                ((div_sel == 3) && (volt >= GPADC_DIV4_VALID_MIN) && (volt <= GPADC_DIV4_VALID_MAX)))
10000d38:	6685                	lui	a3,0x1
10000d3a:	9c368693          	addi	a3,a3,-1597 # 9c3 <__STACK_SIZE+0x6c3>
10000d3e:	fef6d0e3          	bge	a3,a5,10000d1e <gpadc_get_sample+0x330>
10000d42:	6685                	lui	a3,0x1
10000d44:	fa068693          	addi	a3,a3,-96 # fa0 <__STACK_SIZE+0xca0>
10000d48:	b75d                	j	10000cee <gpadc_get_sample+0x300>
        voltage_line = 33;
10000d4a:	02100793          	li	a5,33
    if(voltage < 3350){
10000d4e:	eae36de3          	bltu	t1,a4,10000c08 <gpadc_get_sample+0x21a>
        vbat_column = 0;
10000d52:	4601                	li	a2,0
10000d54:	b58d                	j	10000bb6 <gpadc_get_sample+0x1c8>
        voltage_line = 33;
10000d56:	02100793          	li	a5,33
    if(voltage < 3350){
10000d5a:	f0e36fe3          	bltu	t1,a4,10000c78 <gpadc_get_sample+0x28a>
        vbat_column = 14;
10000d5e:	4639                	li	a2,14
10000d60:	bd99                	j	10000bb6 <gpadc_get_sample+0x1c8>

10000d62 <csi_vic_set_prio.constprop.0>:
  \param [in]      IRQn  Interrupt number.
  \param [in]  priority  Priority to set.
 */
__STATIC_INLINE void csi_vic_set_prio(int32_t IRQn, uint32_t priority)
{
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
10000d62:	e0800737          	lui	a4,0xe0800
10000d66:	435c                	lw	a5,4(a4)
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000d68:	46a1                	li	a3,8
10000d6a:	050a                	slli	a0,a0,0x2
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
10000d6c:	83d5                	srli	a5,a5,0x15
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000d6e:	8bbd                	andi	a5,a5,15
10000d70:	8e9d                	sub	a3,a3,a5
10000d72:	953a                	add	a0,a0,a4

    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10000d74:	6785                	lui	a5,0x1
10000d76:	953e                	add	a0,a0,a5
10000d78:	00354783          	lbu	a5,3(a0)
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000d7c:	0ff00713          	li	a4,255
10000d80:	00d71733          	sll	a4,a4,a3
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10000d84:	fff74713          	not	a4,a4
10000d88:	8ff9                	and	a5,a5,a4
10000d8a:	470d                	li	a4,3
10000d8c:	00d71733          	sll	a4,a4,a3
10000d90:	8fd9                	or	a5,a5,a4
10000d92:	0ff7f793          	zext.b	a5,a5
10000d96:	00f501a3          	sb	a5,3(a0)
}
10000d9a:	8082                	ret

10000d9c <uart_send.constprop.0>:
            return;
        }
    }
    UARTx->THR = c;
}
void uart_send(UART_Sel_e uartx, void * pdata, uint32_t len)
10000d9c:	95aa                	add	a1,a1,a0
    uint8_t  *ptmp = pdata;
    uint32_t pos = 0;

    while (pos < len)
    {
        while (!(UARTx->LSR& LSR_TRANS_EMPTY));
10000d9e:	41001737          	lui	a4,0x41001
    while (pos < len)
10000da2:	00b51363          	bne	a0,a1,10000da8 <uart_send.constprop.0+0xc>

        UARTx->THR = ptmp[pos++];
    }
}
10000da6:	8082                	ret
        while (!(UARTx->LSR& LSR_TRANS_EMPTY));
10000da8:	01475783          	lhu	a5,20(a4) # 41001014 <__StackTop+0x20ffd014>
10000dac:	0207f793          	andi	a5,a5,32
10000db0:	dfe5                	beqz	a5,10000da8 <uart_send.constprop.0+0xc>
        UARTx->THR = ptmp[pos++];
10000db2:	00054783          	lbu	a5,0(a0)
10000db6:	0505                	addi	a0,a0,1
10000db8:	00f71023          	sh	a5,0(a4)
10000dbc:	b7dd                	j	10000da2 <uart_send.constprop.0+0x6>

10000dbe <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>:
    if(cali_hi != 0xffffffff || cali_lo != 0xffffffff){
10000dbe:	00d67733          	and	a4,a2,a3
10000dc2:	57fd                	li	a5,-1
10000dc4:	02f70e63          	beq	a4,a5,10000e00 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0+0x42>
        volt_lo = ((cali_lo >>  0) & 0xfff)*GPADC_FIX_COEF;
10000dc8:	6785                	lui	a5,0x1
10000dca:	17fd                	addi	a5,a5,-1 # fff <__STACK_SIZE+0xcff>
        samp_lo = ((cali_lo >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_lo;
10000dcc:	4106d713          	srai	a4,a3,0x10
        volt_lo = ((cali_lo >>  0) & 0xfff)*GPADC_FIX_COEF;
10000dd0:	8efd                	and	a3,a3,a5
        volt_hi = ((cali_hi >>  0) & 0xfff)*GPADC_FIX_COEF;
10000dd2:	8ff1                	and	a5,a5,a2
        samp_hi = ((cali_hi >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_hi;
10000dd4:	8641                	srai	a2,a2,0x10
        samp_lo = ((cali_lo >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_lo;
10000dd6:	3ff77713          	andi	a4,a4,1023
        samp_hi = ((cali_hi >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_hi;
10000dda:	3ff67613          	andi	a2,a2,1023
        samp_lo = ((cali_lo >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_lo;
10000dde:	0722                	slli	a4,a4,0x8
        *a = (volt_hi - volt_lo)*GPADC_CALI_ZOOM/(samp_hi - samp_lo);
10000de0:	8f95                	sub	a5,a5,a3
        samp_hi = ((cali_hi >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_hi;
10000de2:	0622                	slli	a2,a2,0x8
        *a = (volt_hi - volt_lo)*GPADC_CALI_ZOOM/(samp_hi - samp_lo);
10000de4:	8e19                	sub	a2,a2,a4
10000de6:	07d2                	slli	a5,a5,0x14
10000de8:	02c7c7b3          	div	a5,a5,a2
        *b = (volt_lo*GPADC_CALI_ZOOM - samp_lo*(*a))/GPADC_FIX_COEF;
10000dec:	06d2                	slli	a3,a3,0x14
10000dee:	02f70733          	mul	a4,a4,a5
        *a = (volt_hi - volt_lo)*GPADC_CALI_ZOOM/(samp_hi - samp_lo);
10000df2:	c11c                	sw	a5,0(a0)
        *b = (volt_lo*GPADC_CALI_ZOOM - samp_lo*(*a))/GPADC_FIX_COEF;
10000df4:	10000793          	li	a5,256
10000df8:	8e99                	sub	a3,a3,a4
10000dfa:	02f6c6b3          	div	a3,a3,a5
10000dfe:	c194                	sw	a3,0(a1)
}
10000e00:	8082                	ret

10000e02 <rf_2g4_send_ir>:
{
10000e02:	1141                	addi	sp,sp,-16
10000e04:	c606                	sw	ra,12(sp)
10000e06:	c422                	sw	s0,8(sp)
10000e08:	c226                	sw	s1,4(sp)
10000e0a:	842a                	mv	s0,a0
10000e0c:	c02e                	sw	a1,0(sp)
	uint8_t id = create_unique_id();
10000e0e:	aa6ff0ef          	jal	100000b4 <create_unique_id>
10000e12:	84aa                	mv	s1,a0
	add_data_id(EVENT_IR, id);
10000e14:	85aa                	mv	a1,a0
10000e16:	4505                	li	a0,1
10000e18:	b1cff0ef          	jal	10000134 <add_data_id>
    return app_param.group;
10000e1c:	200027b7          	lui	a5,0x20002
	adv_tx_buf_ir[15] = param_get_group();
10000e20:	d367c783          	lbu	a5,-714(a5) # 20001d36 <app_param+0x12>
10000e24:	20000537          	lui	a0,0x20000
10000e28:	0c050513          	addi	a0,a0,192 # 200000c0 <adv_tx_buf_ir>
10000e2c:	00f507a3          	sb	a5,15(a0)
	adv_tx_buf_ir[17] = EVENT_IR;
10000e30:	4785                	li	a5,1
10000e32:	00f508a3          	sb	a5,17(a0)
	adv_tx_buf_ir[18] = (ir_code >> 24) & 0xFF;
10000e36:	01845793          	srli	a5,s0,0x18
10000e3a:	00f50923          	sb	a5,18(a0)
	adv_tx_buf_ir[19] = (ir_code >> 16) & 0xFF;
10000e3e:	01045793          	srli	a5,s0,0x10
10000e42:	00f509a3          	sb	a5,19(a0)
	adv_tx_buf_ir[20] = (ir_code >> 8) & 0xFF;
10000e46:	01041793          	slli	a5,s0,0x10
	adv_tx_buf_ir[22] = press_status;
10000e4a:	4702                	lw	a4,0(sp)
	adv_tx_buf_ir[20] = (ir_code >> 8) & 0xFF;
10000e4c:	83c1                	srli	a5,a5,0x10
10000e4e:	0422                	slli	s0,s0,0x8
10000e50:	83a1                	srli	a5,a5,0x8
10000e52:	8fc1                	or	a5,a5,s0
	adv_tx_buf_ir[16] = id;
10000e54:	00950823          	sb	s1,16(a0)
	adv_tx_buf_ir[20] = (ir_code >> 8) & 0xFF;
10000e58:	00f51a23          	sh	a5,20(a0)
	adv_tx_buf_ir[22] = press_status;
10000e5c:	00e50b23          	sb	a4,22(a0)
}
10000e60:	4422                	lw	s0,8(sp)
10000e62:	40b2                	lw	ra,12(sp)
10000e64:	4492                	lw	s1,4(sp)
	rf_private_2g4_tx_data(adv_tx_buf_ir,39, rf_cfg.channel);  // 데이터 송신
10000e66:	02855603          	lhu	a2,40(a0)
10000e6a:	02700593          	li	a1,39
}
10000e6e:	0141                	addi	sp,sp,16
	rf_private_2g4_tx_data(adv_tx_buf_ir,39, rf_cfg.channel);  // 데이터 송신
10000e70:	6870306f          	j	10004cf6 <rf_private_2g4_tx_data>

10000e74 <feat_bcast_custom>:
10000e74:	200027b7          	lui	a5,0x20002
}

/* 패치 전용 명령을 그룹에 보냄 (IR 중계 패킷 형식: [0x5C, 부명령, 인자, 0x45], 확인 바이트 자리에 기기 ID) */
void feat_bcast_custom(uint32_t sub, uint32_t arg)
{
    if (param_get_group() == 0xFF) return;
10000e78:	d367c703          	lbu	a4,-714(a5) # 20001d36 <app_param+0x12>
10000e7c:	0ff00793          	li	a5,255
10000e80:	02f70b63          	beq	a4,a5,10000eb6 <feat_bcast_custom+0x42>
{
10000e84:	1151                	addi	sp,sp,-12
10000e86:	c406                	sw	ra,8(sp)
10000e88:	c222                	sw	s0,4(sp)
10000e8a:	c026                	sw	s1,0(sp)
10000e8c:	842a                	mv	s0,a0
10000e8e:	84ae                	mv	s1,a1
    uint32_t code = ((uint32_t)CMD_CUSTOM << 24) | ((sub & 0xFFU) << 16) | ((arg & 0xFFU) << 8) | 0x45U;
    rf_2g4_send_ir(code, (uint8_t)my_id());
10000e90:	c4cff0ef          	jal	100002dc <my_id>
    uint32_t code = ((uint32_t)CMD_CUSTOM << 24) | ((sub & 0xFFU) << 16) | ((arg & 0xFFU) << 8) | 0x45U;
10000e94:	04a2                	slli	s1,s1,0x8
    rf_2g4_send_ir(code, (uint8_t)my_id());
10000e96:	0ff57593          	zext.b	a1,a0
    uint32_t code = ((uint32_t)CMD_CUSTOM << 24) | ((sub & 0xFFU) << 16) | ((arg & 0xFFU) << 8) | 0x45U;
10000e9a:	0442                	slli	s0,s0,0x10
    rf_2g4_send_ir(code, (uint8_t)my_id());
10000e9c:	5c000537          	lui	a0,0x5c000
    uint32_t code = ((uint32_t)CMD_CUSTOM << 24) | ((sub & 0xFFU) << 16) | ((arg & 0xFFU) << 8) | 0x45U;
10000ea0:	8c45                	or	s0,s0,s1
    rf_2g4_send_ir(code, (uint8_t)my_id());
10000ea2:	04550513          	addi	a0,a0,69 # 5c000045 <__StackTop+0x3bffc045>
10000ea6:	8d41                	or	a0,a0,s0
10000ea8:	3fa9                	jal	10000e02 <rf_2g4_send_ir>
    logic_start_resend();
}
10000eaa:	4412                	lw	s0,4(sp)
10000eac:	40a2                	lw	ra,8(sp)
10000eae:	4482                	lw	s1,0(sp)
10000eb0:	0131                	addi	sp,sp,12
    logic_start_resend();
10000eb2:	b7eff06f          	j	10000230 <logic_start_resend>
10000eb6:	8082                	ret

10000eb8 <sim_i2c_start>:
    delay_us(5);
}

/* 시작 조건 */
void sim_i2c_start(void)
{
10000eb8:	1171                	addi	sp,sp,-4
10000eba:	c006                	sw	ra,0(sp)
    sda_release_high();
10000ebc:	3e11                	jal	100009d0 <sda_release_high>
    delay_us(1);
10000ebe:	4505                	li	a0,1
10000ec0:	10000097          	auipc	ra,0x10000
10000ec4:	dde080e7          	jalr	-546(ra) # 20000c9e <delay_us>
    scl_release_high();
10000ec8:	3cfd                	jal	100009c6 <scl_release_high>
    delay_us(2);
10000eca:	4509                	li	a0,2
10000ecc:	10000097          	auipc	ra,0x10000
10000ed0:	dd2080e7          	jalr	-558(ra) # 20000c9e <delay_us>
    sda_output_low();          // SDA Low (SCL High 인 동안)
10000ed4:	dd0ff0ef          	jal	100004a4 <sda_output_low>
    delay_us(2);
10000ed8:	4509                	li	a0,2
10000eda:	10000097          	auipc	ra,0x10000
10000ede:	dc4080e7          	jalr	-572(ra) # 20000c9e <delay_us>
    scl_output_low();          // SCL Low
10000ee2:	db6ff0ef          	jal	10000498 <scl_output_low>
    delay_us(1);
}
10000ee6:	4082                	lw	ra,0(sp)
    delay_us(1);
10000ee8:	4505                	li	a0,1
}
10000eea:	0111                	addi	sp,sp,4
    delay_us(1);
10000eec:	10000317          	auipc	t1,0x10000
10000ef0:	db230067          	jr	-590(t1) # 20000c9e <delay_us>

10000ef4 <sim_i2c_stop>:

/* 정지 조건 */
void sim_i2c_stop(void)
{
10000ef4:	1171                	addi	sp,sp,-4
10000ef6:	c006                	sw	ra,0(sp)
    sda_output_low();
10000ef8:	dacff0ef          	jal	100004a4 <sda_output_low>
    delay_us(1);
10000efc:	4505                	li	a0,1
10000efe:	10000097          	auipc	ra,0x10000
10000f02:	da0080e7          	jalr	-608(ra) # 20000c9e <delay_us>
    scl_release_high();        // SCL High
10000f06:	34c1                	jal	100009c6 <scl_release_high>
    delay_us(2);
10000f08:	4509                	li	a0,2
10000f0a:	10000097          	auipc	ra,0x10000
10000f0e:	d94080e7          	jalr	-620(ra) # 20000c9e <delay_us>
    sda_release_high();        // SDA High (SCL High 인 동안)
10000f12:	3c7d                	jal	100009d0 <sda_release_high>
    delay_us(2);
}
10000f14:	4082                	lw	ra,0(sp)
    delay_us(2);
10000f16:	4509                	li	a0,2
}
10000f18:	0111                	addi	sp,sp,4
    delay_us(2);
10000f1a:	10000317          	auipc	t1,0x10000
10000f1e:	d8430067          	jr	-636(t1) # 20000c9e <delay_us>

10000f22 <sim_i2c_write_byte>:

/* 바이트 송신 */
bool sim_i2c_write_byte(uint8_t byte)
{
10000f22:	1151                	addi	sp,sp,-12
10000f24:	c222                	sw	s0,4(sp)
10000f26:	c026                	sw	s1,0(sp)
10000f28:	c406                	sw	ra,8(sp)
10000f2a:	842a                	mv	s0,a0
    uint8_t bit;
    for (bit = 0; bit < 8; bit++) {
10000f2c:	4481                	li	s1,0
        if (byte & 0x80)
10000f2e:	01841793          	slli	a5,s0,0x18
10000f32:	87e1                	srai	a5,a5,0x18
10000f34:	0807d063          	bgez	a5,10000fb4 <sim_i2c_write_byte+0x92>
            sda_release_high();   // 내부 풀업으로 High
10000f38:	3c61                	jal	100009d0 <sda_release_high>
        else
            sda_output_low();
        byte <<= 1;
        delay_us(1);
10000f3a:	4505                	li	a0,1
10000f3c:	10000097          	auipc	ra,0x10000
10000f40:	d62080e7          	jalr	-670(ra) # 20000c9e <delay_us>
        scl_release_high();       // SCL High, 슬레이브가 샘플링
10000f44:	3449                	jal	100009c6 <scl_release_high>
        delay_us(2);
10000f46:	4509                	li	a0,2
10000f48:	10000097          	auipc	ra,0x10000
10000f4c:	d56080e7          	jalr	-682(ra) # 20000c9e <delay_us>
        scl_output_low();
10000f50:	d48ff0ef          	jal	10000498 <scl_output_low>
        delay_us(1);
10000f54:	4505                	li	a0,1
10000f56:	10000097          	auipc	ra,0x10000
10000f5a:	d48080e7          	jalr	-696(ra) # 20000c9e <delay_us>
    for (bit = 0; bit < 8; bit++) {
10000f5e:	0485                	addi	s1,s1,1
        byte <<= 1;
10000f60:	0406                	slli	s0,s0,0x1
    for (bit = 0; bit < 8; bit++) {
10000f62:	0ff4f493          	zext.b	s1,s1
10000f66:	47a1                	li	a5,8
        byte <<= 1;
10000f68:	0ff47413          	zext.b	s0,s0
    for (bit = 0; bit < 8; bit++) {
10000f6c:	fcf491e3          	bne	s1,a5,10000f2e <sim_i2c_write_byte+0xc>
    }

    // SDA 를 놓고 ACK 읽기 준비
    sda_release_high();
10000f70:	3485                	jal	100009d0 <sda_release_high>
    delay_us(1);
10000f72:	4505                	li	a0,1
10000f74:	10000097          	auipc	ra,0x10000
10000f78:	d2a080e7          	jalr	-726(ra) # 20000c9e <delay_us>
    scl_release_high();           // SCL 을 High 로 올려 ACK 읽기
10000f7c:	34a9                	jal	100009c6 <scl_release_high>
    delay_us(2);
10000f7e:	4509                	li	a0,2
10000f80:	10000097          	auipc	ra,0x10000
10000f84:	d1e080e7          	jalr	-738(ra) # 20000c9e <delay_us>
 *         - 0:
 */
uint8_t gpio_read_bits(uint32_t gpio_bits)
{
	uint8_t ret = 0;
	uint32_t read_gpio_val = GPIO_INOUT->GPIO_I;
10000f88:	400107b7          	lui	a5,0x40010
10000f8c:	5380                	lw	s0,32(a5)
    return gpio_read_bits(s_sda_mask);
10000f8e:	200027b7          	lui	a5,0x20002
	if(gpio_bits&read_gpio_val)
10000f92:	e1c7a783          	lw	a5,-484(a5) # 20001e1c <s_sda_mask>
10000f96:	8c7d                	and	s0,s0,a5
    uint8_t ack = sda_read();
    scl_output_low();
10000f98:	d00ff0ef          	jal	10000498 <scl_output_low>
    delay_us(1);
10000f9c:	4505                	li	a0,1
10000f9e:	10000097          	auipc	ra,0x10000
10000fa2:	d00080e7          	jalr	-768(ra) # 20000c9e <delay_us>

    return (ack == GPIO_LOW);     // ACK 는 Low
}
10000fa6:	40a2                	lw	ra,8(sp)
10000fa8:	00143513          	seqz	a0,s0
10000fac:	4412                	lw	s0,4(sp)
10000fae:	4482                	lw	s1,0(sp)
10000fb0:	0131                	addi	sp,sp,12
10000fb2:	8082                	ret
            sda_output_low();
10000fb4:	cf0ff0ef          	jal	100004a4 <sda_output_low>
10000fb8:	b749                	j	10000f3a <sim_i2c_write_byte+0x18>

10000fba <gpadc_channel_Init>:
 * 3. Apply hardware configuration
 * 4. Perform ADC calibration
 * 5. Enable ADC module
 */
void gpadc_channel_Init(GPADC_ChannelTypeDef channel)
{
10000fba:	1131                	addi	sp,sp,-20
10000fbc:	c622                	sw	s0,12(sp)
10000fbe:	c806                	sw	ra,16(sp)
10000fc0:	c426                	sw	s1,8(sp)
10000fc2:	c02a                	sw	a0,0(sp)
    REG_GPADC_LDO_EN |= 0x303; // ldo_en=1
10000fc4:	420026b7          	lui	a3,0x42002
10000fc8:	0046c783          	lbu	a5,4(a3) # 42002004 <__StackTop+0x21ffe004>
    reg_val = REG_GPADC_LDO_VC;
10000fcc:	40080737          	lui	a4,0x40080
10000fd0:	10470713          	addi	a4,a4,260 # 40080104 <__StackTop+0x2007c104>
10000fd4:	0037e793          	ori	a5,a5,3
    REG_GPADC_LDO_EN |= 0x303; // ldo_en=1
10000fd8:	00f68223          	sb	a5,4(a3)
    reg_val = REG_GPADC_LDO_VC;
10000fdc:	431c                	lw	a5,0(a4)
    reg_val &= ~(0x1f << 8);
10000fde:	7679                	lui	a2,0xffffe
10000fe0:	0ff60613          	addi	a2,a2,255 # ffffe0ff <__StackTop+0xdfffa0ff>
10000fe4:	8ff1                	and	a5,a5,a2
    reg_val |= (0x06 << 8);
10000fe6:	6007e793          	ori	a5,a5,1536
	if(g_gpadc_stat)return;
10000fea:	20002437          	lui	s0,0x20002
	REG_GPADC_LDO_VC = reg_val; // adda vc 0.95V
10000fee:	c31c                	sw	a5,0(a4)
	if(g_gpadc_stat)return;
10000ff0:	8e440413          	addi	s0,s0,-1820 # 200018e4 <id_map>
10000ff4:	57c44783          	lbu	a5,1404(s0)
10000ff8:	14079d63          	bnez	a5,10001152 <gpadc_channel_Init+0x198>
	REG_WRT(0x4000006C,0x3);
10000ffc:	400004b7          	lui	s1,0x40000
10001000:	460d                	li	a2,3
10001002:	d4f0                	sw	a2,108(s1)
    REG_WRT_BITS(0x42002008, 5, 0, 0x1E);
10001004:	4698                	lw	a4,8(a3)
10001006:	fc077713          	andi	a4,a4,-64
1000100a:	01e76713          	ori	a4,a4,30
1000100e:	c698                	sw	a4,8(a3)
	REG_WRT(0x40000050,0x1);
10001010:	4705                	li	a4,1
	delay_us(1); //Tpens 1us
10001012:	853a                	mv	a0,a4
	REG_WRT(0x40000050,0x1);
10001014:	c8b8                	sw	a4,80(s1)
	delay_us(1); //Tpens 1us
10001016:	10000097          	auipc	ra,0x10000
1000101a:	c88080e7          	jalr	-888(ra) # 20000c9e <delay_us>
	REG_WRT(0x40000050,0x3);
1000101e:	460d                	li	a2,3
10001020:	c8b0                	sw	a2,80(s1)
	delay_us(5); //Tpls 5us
10001022:	4515                	li	a0,5
10001024:	10000097          	auipc	ra,0x10000
10001028:	c7a080e7          	jalr	-902(ra) # 20000c9e <delay_us>
	REG_WRT(0x40000050,0x7);
1000102c:	469d                	li	a3,7
	delay_us(1); //Tpls 5us
1000102e:	4705                	li	a4,1
10001030:	853a                	mv	a0,a4
	REG_WRT(0x40000050,0x7);
10001032:	c8b4                	sw	a3,80(s1)
	delay_us(1); //Tpls 5us
10001034:	10000097          	auipc	ra,0x10000
10001038:	c6a080e7          	jalr	-918(ra) # 20000c9e <delay_us>
	REG_WRT(0x40000050,0xF);
1000103c:	473d                	li	a4,15
1000103e:	c8b8                	sw	a4,80(s1)
	delay_us(6); //Tpls 5us
10001040:	4519                	li	a0,6
10001042:	10000097          	auipc	ra,0x10000
10001046:	c5c080e7          	jalr	-932(ra) # 20000c9e <delay_us>
    t = *(volatile int *)(0x1f803f30);
1000104a:	1f8047b7          	lui	a5,0x1f804
1000104e:	f307a783          	lw	a5,-208(a5) # 1f803f30 <__etext+0xf7fe908>
    if(t == 0xffffffff)
10001052:	577d                	li	a4,-1
    t = *(volatile int *)(0x1f803f30);
10001054:	c23e                	sw	a5,4(sp)
    if(t == 0xffffffff)
10001056:	16e78663          	beq	a5,a4,100011c2 <gpadc_channel_Init+0x208>
    p = 0;
1000105a:	4601                	li	a2,0
        for(j=0; j<8; j++)
1000105c:	4701                	li	a4,0
            p ^= (((*(q+i))>>j) & 1);
1000105e:	0ff7f313          	zext.b	t1,a5
        for(j=0; j<8; j++)
10001062:	4521                	li	a0,8
            p ^= (((*(q+i))>>j) & 1);
10001064:	40e356b3          	sra	a3,t1,a4
10001068:	8a85                	andi	a3,a3,1
        for(j=0; j<8; j++)
1000106a:	0705                	addi	a4,a4,1
1000106c:	85b2                	mv	a1,a2
            p ^= (((*(q+i))>>j) & 1);
1000106e:	8e35                	xor	a2,a2,a3
        for(j=0; j<8; j++)
10001070:	fea71ae3          	bne	a4,a0,10001064 <gpadc_channel_Init+0xaa>
            rfbg = 12;
10001074:	4731                	li	a4,12
        if(otp_check_parity((uint8_t *)(t1 + 0), 1))
10001076:	00d58463          	beq	a1,a3,1000107e <gpadc_channel_Init+0xc4>
            rfbg = (t >> 0) & 0xf;
1000107a:	00f7f713          	andi	a4,a5,15
            p ^= (((*(q+i))>>j) & 1);
1000107e:	00614283          	lbu	t0,6(sp)
    p = 0;
10001082:	4581                	li	a1,0
        for(j=0; j<8; j++)
10001084:	4681                	li	a3,0
10001086:	4321                	li	t1,8
            p ^= (((*(q+i))>>j) & 1);
10001088:	40d2d633          	sra	a2,t0,a3
1000108c:	8a05                	andi	a2,a2,1
        for(j=0; j<8; j++)
1000108e:	0685                	addi	a3,a3,1
10001090:	852e                	mv	a0,a1
            p ^= (((*(q+i))>>j) & 1);
10001092:	8db1                	xor	a1,a1,a2
        for(j=0; j<8; j++)
10001094:	fe669ae3          	bne	a3,t1,10001088 <gpadc_channel_Init+0xce>
            aonbg = 0;
10001098:	4681                	li	a3,0
        if(otp_check_parity((uint8_t *)(t1 + 2), 1))
1000109a:	00c50563          	beq	a0,a2,100010a4 <gpadc_channel_Init+0xea>
            aonbg = (t >> 16) & 0xf;
1000109e:	87c1                	srai	a5,a5,0x10
100010a0:	00f7f693          	andi	a3,a5,15
    t = *(volatile int*)(0x42002008);
100010a4:	42002637          	lui	a2,0x42002
100010a8:	461c                	lw	a5,8(a2)
    t &= (~(0xf<<27));
100010aa:	880005b7          	lui	a1,0x88000
100010ae:	15fd                	addi	a1,a1,-1 # 87ffffff <__StackTop+0x67ffbfff>
100010b0:	8fed                	and	a5,a5,a1
    t |= (rfbg << 27);
100010b2:	076e                	slli	a4,a4,0x1b
100010b4:	8fd9                	or	a5,a5,a4
100010b6:	c23e                	sw	a5,4(sp)
    *(volatile int*)(0x42002008) = t;
100010b8:	c61c                	sw	a5,8(a2)
    t = *(volatile int*)(0x42002008);
100010ba:	461c                	lw	a5,8(a2)
    t = *(volatile int*)(0x40080104);
100010bc:	40080737          	lui	a4,0x40080
100010c0:	10470713          	addi	a4,a4,260 # 40080104 <__StackTop+0x2007c104>
    t >>= 27;
100010c4:	87ed                	srai	a5,a5,0x1b
    t &= 0xf;
100010c6:	8bbd                	andi	a5,a5,15
100010c8:	c23e                	sw	a5,4(sp)
    t = *(volatile int*)(0x40080104);
100010ca:	431c                	lw	a5,0(a4)
    t &= (~(0xf<<14));
100010cc:	fffc4637          	lui	a2,0xfffc4
100010d0:	167d                	addi	a2,a2,-1 # fffc3fff <__StackTop+0xdffbffff>
100010d2:	8ff1                	and	a5,a5,a2
    t |= (aonbg << 14);
100010d4:	06ba                	slli	a3,a3,0xe
100010d6:	8fd5                	or	a5,a5,a3
100010d8:	c23e                	sw	a5,4(sp)
    *(volatile int*)(0x40080104) = t;
100010da:	c31c                	sw	a5,0(a4)
    t = *(volatile int*)(0x40080104);
100010dc:	431c                	lw	a5,0(a4)
	stasus = gpadc_InternalCalibrationOneRange(&g_gpadc_div1_a, &g_gpadc_div1_b, GPADC_OTP_CALI_DIV1_HIGH, GPADC_OTP_CALI_DIV1_LOW, GPADC_CALI_DIV1_DELTA_HI, GPADC_CALI_DIV1_DELTA_LO);
100010de:	56040593          	addi	a1,s0,1376
100010e2:	1f8047b7          	lui	a5,0x1f804
100010e6:	f3c7a603          	lw	a2,-196(a5) # 1f803f3c <__etext+0xf7fe914>
100010ea:	f407a683          	lw	a3,-192(a5)
100010ee:	55c40513          	addi	a0,s0,1372
100010f2:	31f1                	jal	10000dbe <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_div2_a, &g_gpadc_div2_b, GPADC_OTP_CALI_DIV2_HIGH, GPADC_OTP_CALI_DIV2_LOW, GPADC_CALI_DIV2_DELTA_HI, GPADC_CALI_DIV2_DELTA_LO);
100010f4:	1f8047b7          	lui	a5,0x1f804
100010f8:	f447a603          	lw	a2,-188(a5) # 1f803f44 <__etext+0xf7fe91c>
100010fc:	f487a683          	lw	a3,-184(a5)
10001100:	56840593          	addi	a1,s0,1384
10001104:	56440513          	addi	a0,s0,1380
10001108:	395d                	jal	10000dbe <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_div3_a, &g_gpadc_div3_b, GPADC_OTP_CALI_DIV3_HIGH, GPADC_OTP_CALI_DIV3_LOW, GPADC_CALI_DIV3_DELTA_HI, GPADC_CALI_DIV3_DELTA_LO);
1000110a:	1f8047b7          	lui	a5,0x1f804
1000110e:	f4c7a603          	lw	a2,-180(a5) # 1f803f4c <__etext+0xf7fe924>
10001112:	f507a683          	lw	a3,-176(a5)
10001116:	57040593          	addi	a1,s0,1392
1000111a:	56c40513          	addi	a0,s0,1388
1000111e:	3145                	jal	10000dbe <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_div4_a, &g_gpadc_div4_b, GPADC_OTP_CALI_DIV4_HIGH, GPADC_OTP_CALI_DIV4_LOW, GPADC_CALI_DIV4_DELTA_HI, GPADC_CALI_DIV4_DELTA_LO);
10001120:	1f8047b7          	lui	a5,0x1f804
10001124:	f547a603          	lw	a2,-172(a5) # 1f803f54 <__etext+0xf7fe92c>
10001128:	f587a683          	lw	a3,-168(a5)
1000112c:	57840593          	addi	a1,s0,1400
10001130:	57440513          	addi	a0,s0,1396
10001134:	3169                	jal	10000dbe <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_vbat_a, &g_gpadc_vbat_b, GPADC_OTP_CALI_VBAT_HIGH, GPADC_OTP_CALI_VBAT_LOW, GPADC_CALI_VBAT_DELTA_HI, GPADC_CALI_VBAT_DELTA_LO);
10001136:	1f8047b7          	lui	a5,0x1f804
1000113a:	f707a603          	lw	a2,-144(a5) # 1f803f70 <__etext+0xf7fe948>
1000113e:	f747a683          	lw	a3,-140(a5)
10001142:	55440593          	addi	a1,s0,1364
10001146:	55040513          	addi	a0,s0,1360
1000114a:	3995                	jal	10000dbe <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    g_gpadc_stat = 1;
1000114c:	4785                	li	a5,1
1000114e:	56f40e23          	sb	a5,1404(s0)
	*(volatile int *)(0x40000028) |= (1<<15);
10001152:	40000737          	lui	a4,0x40000
10001156:	571c                	lw	a5,40(a4)
10001158:	66a1                	lui	a3,0x8
    t &= (~(0x1f<<8));
1000115a:	7679                	lui	a2,0xffffe
	*(volatile int *)(0x40000028) |= (1<<15);
1000115c:	8fd5                	or	a5,a5,a3
1000115e:	d71c                	sw	a5,40(a4)
                                    (GPADC_InitStruct->GPADC_NegativeInputChannel << 4) |
10001160:	4702                	lw	a4,0(sp)
10001162:	679d                	lui	a5,0x7
10001164:	88078793          	addi	a5,a5,-1920 # 6880 <app_2g4.c.2efbe883+0x54c>
10001168:	00f764b3          	or	s1,a4,a5
1000116c:	04c2                	slli	s1,s1,0x10
        GPADC_ANA->GPADC_CTRL =     (GPADC_InitStruct->GPADC_InputDivide << 13)         |
1000116e:	400407b7          	lui	a5,0x40040
                                    (GPADC_InitStruct->GPADC_NegativeInputChannel << 4) |
10001172:	80c1                	srli	s1,s1,0x10
        GPADC_ANA->GPADC_CTRL =     (GPADC_InitStruct->GPADC_InputDivide << 13)         |
10001174:	00979223          	sh	s1,4(a5) # 40040004 <__StackTop+0x2003c004>
    GPADC_DIG->GPADC_ACTION =   (GPADC_InitStruct->GPADC_AverageWindow << 12)       |
10001178:	671d                	lui	a4,0x7
1000117a:	d3b8                	sw	a4,96(a5)
    GPADC_DIG->GPADC_CLK_CTRL = (GPADC_InitStruct->GPADC_ClkDivide << 8)            |
1000117c:	30e00713          	li	a4,782
10001180:	dbb8                	sw	a4,112(a5)
    *(volatile int *)(0x42002004) |= 0x301;
10001182:	420026b7          	lui	a3,0x42002
10001186:	42d8                	lw	a4,4(a3)
    t &= (~(0x1f<<8));
10001188:	0ff60613          	addi	a2,a2,255 # ffffe0ff <__StackTop+0xdfffa0ff>
    GPADC_InitStruct.GPADC_AverageWindow = GPADC_AVG_NUM_128;
    GPADC_InitStruct.GPADC_ContinueMode = DISABLE;
	gpadc_start_calibration();
    gpadc_init(&GPADC_InitStruct);
    gpadc_cmd(ENABLE); // enable
}
1000118c:	40c2                	lw	ra,16(sp)
    *(volatile int *)(0x42002004) |= 0x301;
1000118e:	30176713          	ori	a4,a4,769
10001192:	c2d8                	sw	a4,4(a3)
    t = *(volatile int*)(0x40080104);
10001194:	400806b7          	lui	a3,0x40080
10001198:	10468693          	addi	a3,a3,260 # 40080104 <__StackTop+0x2007c104>
1000119c:	4298                	lw	a4,0(a3)
}
1000119e:	4432                	lw	s0,12(sp)
100011a0:	44a2                	lw	s1,8(sp)
    t &= (~(0x1f<<8));
100011a2:	8f71                	and	a4,a4,a2
    t |= (6 << 8);
100011a4:	60076713          	ori	a4,a4,1536
    *(volatile int*)(0x40080104) = t;
100011a8:	c298                	sw	a4,0(a3)
        GPADC_ANA->GPADC_EN |= (uint32_t)(ENABLE << 1);
100011aa:	0007c703          	lbu	a4,0(a5)
100011ae:	00276713          	ori	a4,a4,2
100011b2:	00e78023          	sb	a4,0(a5)
        GPADC_DIG->GPADC_ACTION |= (uint32_t)(ENABLE << 1);
100011b6:	53b8                	lw	a4,96(a5)
100011b8:	00276713          	ori	a4,a4,2
100011bc:	d3b8                	sw	a4,96(a5)
}
100011be:	0151                	addi	sp,sp,20
100011c0:	8082                	ret
        aonbg = 2;
100011c2:	4689                	li	a3,2
        rfbg = 10;
100011c4:	4729                	li	a4,10
100011c6:	bdf9                	j	100010a4 <gpadc_channel_Init+0xea>

100011c8 <param_save>:
{
100011c8:	1161                	addi	sp,sp,-8
100011ca:	c022                	sw	s0,0(sp)
	flash_write(FLASH_ADDR_BASE, (uint8_t *)&magic_word, sizeof(magic_word));
100011cc:	20002437          	lui	s0,0x20002
{
100011d0:	c206                	sw	ra,4(sp)
	flash_write(FLASH_ADDR_BASE, (uint8_t *)&magic_word, sizeof(magic_word));
100011d2:	8e440413          	addi	s0,s0,-1820 # 200018e4 <id_map>
	flash_sector_erase(FLASH_ADDR_BASE);                                			// Flash 섹터 지우기
100011d6:	0ffff097          	auipc	ra,0xffff
100011da:	60e080e7          	jalr	1550(ra) # 200007e4 <flash_sector_erase.constprop.0>
	flash_write(FLASH_ADDR_BASE, (uint8_t *)&magic_word, sizeof(magic_word));
100011de:	58040593          	addi	a1,s0,1408
100011e2:	4611                	li	a2,4
100011e4:	1003c537          	lui	a0,0x1003c
100011e8:	0ffff097          	auipc	ra,0xffff
100011ec:	702080e7          	jalr	1794(ra) # 200008ea <flash_write>
	flash_write(FLASH_ADDR_BASE + sizeof(magic_word), (uint8_t *)&app_param, PARAMS_SIZE);                // 테스트 데이터를 Flash 에 쓰기
100011f0:	44040593          	addi	a1,s0,1088
}
100011f4:	4402                	lw	s0,0(sp)
100011f6:	4092                	lw	ra,4(sp)
	flash_write(FLASH_ADDR_BASE + sizeof(magic_word), (uint8_t *)&app_param, PARAMS_SIZE);                // 테스트 데이터를 Flash 에 쓰기
100011f8:	1003c537          	lui	a0,0x1003c
100011fc:	4661                	li	a2,24
100011fe:	0511                	addi	a0,a0,4 # 1003c004 <__etext+0x369dc>
}
10001200:	0121                	addi	sp,sp,8
	flash_write(FLASH_ADDR_BASE + sizeof(magic_word), (uint8_t *)&app_param, PARAMS_SIZE);                // 테스트 데이터를 Flash 에 쓰기
10001202:	0ffff317          	auipc	t1,0xffff
10001206:	6e830067          	jr	1768(t1) # 200008ea <flash_write>

1000120a <feat_bright_step>:
	}
}

/* V1.3: 밝기 ±BRIGHT_STEP_PCT % (이 기기만. 그룹에는 SUB_BR_UP/DN 명령으로 전달) */
void feat_bright_step(uint8_t up)
{
1000120a:	1151                	addi	sp,sp,-12
1000120c:	c026                	sw	s1,0(sp)
    return app_param.mode;
1000120e:	200024b7          	lui	s1,0x20002
10001212:	c406                	sw	ra,8(sp)
10001214:	c222                	sw	s0,4(sp)
10001216:	8e448493          	addi	s1,s1,-1820 # 200018e4 <id_map>
1000121a:	4404c683          	lbu	a3,1088(s1)
	uint32_t step = BRIGHT_STEP_PCT;
	uint8_t lamp = (param_get_mode() == PARAM_LAMP_MODE);
	uint32_t v = lamp ? param_get_on_duty() : param_get_duty();
1000121e:	e2a9                	bnez	a3,10001260 <feat_bright_step+0x56>
	return app_param.on_duty;
10001220:	4534c783          	lbu	a5,1107(s1)
	v = up ? (v + step > 100U ? 100U : v + step) : (v < BRIGHT_MIN_PCT + step ? BRIGHT_MIN_PCT : v - step);
10001224:	c129                	beqz	a0,10001266 <feat_bright_step+0x5c>
10001226:	0795                	addi	a5,a5,5
10001228:	06400713          	li	a4,100
1000122c:	00f77363          	bgeu	a4,a5,10001232 <feat_bright_step+0x28>
10001230:	87ba                	mv	a5,a4
	return light_status;
10001232:	45c4a403          	lw	s0,1116(s1)
	if (lamp) param_set_on_duty((uint8_t)v, 1); else param_set_duty((uint8_t)v, 1);
10001236:	0ff7f713          	zext.b	a4,a5
1000123a:	ee85                	bnez	a3,10001272 <feat_bright_step+0x68>
    app_param.on_duty = val;
1000123c:	44e489a3          	sb	a4,1107(s1)
    if(auto_save) param_save();
10001240:	3761                	jal	100011c8 <param_save>
	light_status_t st = dev_get_light_status();
	if ((lamp && st == LIGHT_STATUS_ON_FULL) || (!lamp && st == LIGHT_STATUS_ON_TRG))
10001242:	4785                	li	a5,1
10001244:	00f41963          	bne	s0,a5,10001256 <feat_bright_step+0x4c>
void feat_set_remote(uint8_t on) { F.cause_remote = on; }
10001248:	4785                	li	a5,1
1000124a:	46f48ea3          	sb	a5,1149(s1)
	{
		feat_set_remote(1);
		dev_light_reapply();
1000124e:	cceff0ef          	jal	1000071c <dev_light_reapply>
10001252:	46048ea3          	sb	zero,1149(s1)
		feat_set_remote(0);
	}
}
10001256:	40a2                	lw	ra,8(sp)
10001258:	4412                	lw	s0,4(sp)
1000125a:	4482                	lw	s1,0(sp)
1000125c:	0131                	addi	sp,sp,12
1000125e:	8082                	ret
    return app_param.duty;
10001260:	4424c783          	lbu	a5,1090(s1)
10001264:	b7c1                	j	10001224 <feat_bright_step+0x1a>
	v = up ? (v + step > 100U ? 100U : v + step) : (v < BRIGHT_MIN_PCT + step ? BRIGHT_MIN_PCT : v - step);
10001266:	473d                	li	a4,15
10001268:	00e7f363          	bgeu	a5,a4,1000126e <feat_bright_step+0x64>
1000126c:	87ba                	mv	a5,a4
1000126e:	17ed                	addi	a5,a5,-5
10001270:	b7c9                	j	10001232 <feat_bright_step+0x28>
    if(val > 100) return;
10001272:	06400693          	li	a3,100
10001276:	00f6e563          	bltu	a3,a5,10001280 <feat_bright_step+0x76>
    app_param.duty = val;
1000127a:	44e48123          	sb	a4,1090(s1)
    if(auto_save) param_save();
1000127e:	37a9                	jal	100011c8 <param_save>
	if ((lamp && st == LIGHT_STATUS_ON_FULL) || (!lamp && st == LIGHT_STATUS_ON_TRG))
10001280:	4789                	li	a5,2
10001282:	b7c9                	j	10001244 <feat_bright_step+0x3a>

10001284 <feat_fade_set>:
}

uint8_t param_get_fx_chase(void)
{
	return app_param.fx_chase;
10001284:	200027b7          	lui	a5,0x20002
10001288:	8e478793          	addi	a5,a5,-1820 # 200018e4 <id_map>
1000128c:	4557c683          	lbu	a3,1109(a5)
}

uint8_t param_get_fx_pos(void)
{
	return app_param.fx_pos;
10001290:	4567c703          	lbu	a4,1110(a5)
    app_param.fx_fade = fade ? 1 : 0;
10001294:	44a78a23          	sb	a0,1108(a5)
    app_param.fx_chase = chase ? 1 : 0;
10001298:	00d036b3          	snez	a3,a3
1000129c:	44d78aa3          	sb	a3,1109(a5)
    app_param.fx_pos = (pos > 31) ? 0 : pos;
100012a0:	02073693          	sltiu	a3,a4,32
100012a4:	40d006b3          	neg	a3,a3
100012a8:	8f75                	and	a4,a4,a3
100012aa:	44e78b23          	sb	a4,1110(a5)
    if(auto_save) param_save();
100012ae:	bf29                	j	100011c8 <param_save>

100012b0 <claim>:

static void claim(uint32_t pos)
{
    if (pos > 31U) return;                          /* 31 대까지 */
100012b0:	47fd                	li	a5,31
100012b2:	04a7eb63          	bltu	a5,a0,10001308 <claim+0x58>
{
100012b6:	1141                	addi	sp,sp,-16
100012b8:	c422                	sw	s0,8(sp)
    app_param.fx_fade = fade ? 1 : 0;
100012ba:	20002437          	lui	s0,0x20002
100012be:	c226                	sw	s1,4(sp)
100012c0:	c606                	sw	ra,12(sp)
100012c2:	8e440413          	addi	s0,s0,-1820 # 200018e4 <id_map>
100012c6:	45444783          	lbu	a5,1108(s0)
    param_set_fx(param_get_fx_fade(), 1, (uint8_t)pos, 1);
100012ca:	0ff57493          	zext.b	s1,a0
100012ce:	c02a                	sw	a0,0(sp)
100012d0:	00f037b3          	snez	a5,a5
100012d4:	44f40a23          	sb	a5,1108(s0)
    app_param.fx_chase = chase ? 1 : 0;
100012d8:	4785                	li	a5,1
100012da:	44f40aa3          	sb	a5,1109(s0)
    app_param.fx_pos = (pos > 31) ? 0 : pos;
100012de:	44940b23          	sb	s1,1110(s0)
    if(auto_save) param_save();
100012e2:	35dd                	jal	100011c8 <param_save>
    if (F.next_pos <= pos) F.next_pos = (uint8_t)(pos + 1U);
100012e4:	49d44783          	lbu	a5,1181(s0)
100012e8:	4582                	lw	a1,0(sp)
100012ea:	00f5e563          	bltu	a1,a5,100012f4 <claim+0x44>
100012ee:	0485                	addi	s1,s1,1
100012f0:	48940ea3          	sb	s1,1181(s0)
    feat_bcast_custom(SUB_CLAIM, pos);
100012f4:	450d                	li	a0,3
100012f6:	3ebd                	jal	10000e74 <feat_bcast_custom>
    feat_seq_start(SEQ_ACK, 0);                     /* 번호 받은 노드 확인 표시 */
}
100012f8:	4422                	lw	s0,8(sp)
100012fa:	40b2                	lw	ra,12(sp)
100012fc:	4492                	lw	s1,4(sp)
    feat_seq_start(SEQ_ACK, 0);                     /* 번호 받은 노드 확인 표시 */
100012fe:	4581                	li	a1,0
10001300:	4509                	li	a0,2
}
10001302:	0141                	addi	sp,sp,16
    feat_seq_start(SEQ_ACK, 0);                     /* 번호 받은 노드 확인 표시 */
10001304:	c90ff06f          	j	10000794 <feat_seq_start>
10001308:	8082                	ret

1000130a <feat_learn_begin>:

void feat_learn_begin(void)
{
1000130a:	1161                	addi	sp,sp,-8
1000130c:	c022                	sw	s0,0(sp)
    app_param.fx_fade = fade ? 1 : 0;
1000130e:	20002437          	lui	s0,0x20002
10001312:	c206                	sw	ra,4(sp)
10001314:	8e440413          	addi	s0,s0,-1820 # 200018e4 <id_map>
10001318:	45444783          	lbu	a5,1108(s0)
    app_param.fx_chase = chase ? 1 : 0;
1000131c:	4505                	li	a0,1
1000131e:	44a40aa3          	sb	a0,1109(s0)
    app_param.fx_fade = fade ? 1 : 0;
10001322:	00f037b3          	snez	a5,a5
10001326:	44f40a23          	sb	a5,1108(s0)
    app_param.fx_pos = (pos > 31) ? 0 : pos;
1000132a:	44040b23          	sb	zero,1110(s0)
    if(auto_save) param_save();
1000132e:	3d69                	jal	100011c8 <param_save>
    param_set_fx(param_get_fx_fade(), 1, 0, 1);     /* 전부 다시 학습 */
    F.learning = 1; F.next_pos = 1;
    F.learn_end = NOW() + MS2US(CHASE_LEARN_MS);
10001330:	34442783          	lw	a5,836(s0)
10001334:	07271737          	lui	a4,0x7271
10001338:	e0070713          	addi	a4,a4,-512 # 7270e00 <__ROM_SIZE+0x7230e00>
1000133c:	97ba                	add	a5,a5,a4
1000133e:	4af42023          	sw	a5,1184(s0)
    F.learning = 1; F.next_pos = 1;
10001342:	67c1                	lui	a5,0x10
10001344:	10178793          	addi	a5,a5,257 # 10101 <driver_gpio.c.1b47d5f9+0xb2b>
10001348:	48f42e23          	sw	a5,1180(s0)
    F.prev_det = 1;                                 /* 지금 감지 중이면 한 번 끊긴 뒤부터 */
    F.on_pending = 0;
    feat_seq_start(SEQ_BOOT, 0);
}
1000134c:	4402                	lw	s0,0(sp)
1000134e:	4092                	lw	ra,4(sp)
    feat_seq_start(SEQ_BOOT, 0);
10001350:	4581                	li	a1,0
10001352:	4505                	li	a0,1
}
10001354:	0121                	addi	sp,sp,8
    feat_seq_start(SEQ_BOOT, 0);
10001356:	c3eff06f          	j	10000794 <feat_seq_start>

1000135a <feat_chase_disable_local>:

void feat_chase_disable_local(void)
{
1000135a:	1161                	addi	sp,sp,-8
1000135c:	c022                	sw	s0,0(sp)
	return app_param.fx_pos;
1000135e:	20002437          	lui	s0,0x20002
10001362:	c206                	sw	ra,4(sp)
10001364:	8e440413          	addi	s0,s0,-1820 # 200018e4 <id_map>
    app_param.fx_fade = fade ? 1 : 0;
10001368:	45444703          	lbu	a4,1108(s0)
	return app_param.fx_pos;
1000136c:	45644783          	lbu	a5,1110(s0)
    app_param.fx_chase = chase ? 1 : 0;
10001370:	44040aa3          	sb	zero,1109(s0)
    app_param.fx_fade = fade ? 1 : 0;
10001374:	00e03733          	snez	a4,a4
10001378:	44e40a23          	sb	a4,1108(s0)
    app_param.fx_pos = (pos > 31) ? 0 : pos;
1000137c:	0207b713          	sltiu	a4,a5,32
10001380:	40e00733          	neg	a4,a4
10001384:	8ff9                	and	a5,a5,a4
10001386:	44f40b23          	sb	a5,1110(s0)
    if(auto_save) param_save();
1000138a:	3d3d                	jal	100011c8 <param_save>
    param_set_fx(param_get_fx_fade(), 0, param_get_fx_pos(), 1);
    F.learning = 0; F.on_pending = 0;
1000138c:	48040e23          	sb	zero,1180(s0)
10001390:	48040fa3          	sb	zero,1183(s0)
    feat_seq_start(SEQ_BOOT, 0);
}
10001394:	4402                	lw	s0,0(sp)
10001396:	4092                	lw	ra,4(sp)
    feat_seq_start(SEQ_BOOT, 0);
10001398:	4581                	li	a1,0
1000139a:	4505                	li	a0,1
}
1000139c:	0121                	addi	sp,sp,8
    feat_seq_start(SEQ_BOOT, 0);
1000139e:	bf6ff06f          	j	10000794 <feat_seq_start>

100013a2 <log_printf>:

    return 0;
}

void log_printf(const char *format, ...)
{
100013a2:	eec10113          	addi	sp,sp,-276
100013a6:	c02a                	sw	a0,0(sp)
100013a8:	df86                	sw	ra,252(sp)
100013aa:	dda2                	sw	s0,248(sp)
100013ac:	dba6                	sw	s1,244(sp)
100013ae:	0948                	addi	a0,sp,148
100013b0:	dd7c                	sw	a5,124(a0)
100013b2:	d56c                	sw	a1,108(a0)
100013b4:	d930                	sw	a2,112(a0)
100013b6:	d974                	sw	a3,116(a0)
100013b8:	dd38                	sw	a4,120(a0)
	va_list ap;

	va_start(ap, format);
100013ba:	021c                	addi	a5,sp,256
100013bc:	ca3e                	sw	a5,20(sp)
    uint8_t uart_tx_local_ptr = 0;
100013be:	000109a3          	sb	zero,19(sp)
    char HexFormat = 0;
100013c2:	c202                	sw	zero,4(sp)
    while(*format)
100013c4:	4702                	lw	a4,0(sp)
100013c6:	00074703          	lbu	a4,0(a4)
100013ca:	e729                	bnez	a4,10001414 <log_printf+0x72>
    uart_send(LOG_UART, uart_tx_buff, uart_tx_local_ptr);
100013cc:	01314583          	lbu	a1,19(sp)
100013d0:	1068                	addi	a0,sp,44
100013d2:	32e9                	jal	10000d9c <uart_send.constprop.0>

    dbg_print_string_raw(format, ap);

    va_end(ap);
}
100013d4:	50fe                	lw	ra,252(sp)
100013d6:	546e                	lw	s0,248(sp)
100013d8:	54de                	lw	s1,244(sp)
100013da:	11410113          	addi	sp,sp,276
100013de:	8082                	ret
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
100013e0:	0685                	addi	a3,a3,1
100013e2:	4702                	lw	a4,0(sp)
100013e4:	00d70433          	add	s0,a4,a3
100013e8:	00044703          	lbu	a4,0(s0)
100013ec:	1cc70863          	beq	a4,a2,100015bc <log_printf+0x21a>
100013f0:	fb65                	bnez	a4,100013e0 <log_printf+0x3e>
        if(ulIdx>0)
100013f2:	ce99                	beqz	a3,10001410 <log_printf+0x6e>
            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format, ulIdx);
100013f4:	4602                	lw	a2,0(sp)
100013f6:	01310593          	addi	a1,sp,19
100013fa:	1068                	addi	a0,sp,44
100013fc:	c63e                	sw	a5,12(sp)
100013fe:	c43a                	sw	a4,8(sp)
10001400:	bf6ff0ef          	jal	100007f6 <print_string_to_buf>
        if(*format == '%')
10001404:	4722                	lw	a4,8(sp)
10001406:	02500693          	li	a3,37
1000140a:	47b2                	lw	a5,12(sp)
1000140c:	1ad70a63          	beq	a4,a3,100015c0 <log_printf+0x21e>
        format += ulIdx;
10001410:	c022                	sw	s0,0(sp)
10001412:	bf4d                	j	100013c4 <log_printf+0x22>
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
10001414:	4681                	li	a3,0
10001416:	02500613          	li	a2,37
1000141a:	b7e1                	j	100013e2 <log_printf+0x40>
           switch(*format++)
1000141c:	f9d70713          	addi	a4,a4,-99
10001420:	0ff77713          	zext.b	a4,a4
10001424:	465d                	li	a2,23
10001426:	1ce66b63          	bltu	a2,a4,100015fc <log_printf+0x25a>
1000142a:	10005637          	lui	a2,0x10005
1000142e:	070a                	slli	a4,a4,0x2
10001430:	1ec60613          	addi	a2,a2,492 # 100051ec <__ashrdi3+0x1ca>
10001434:	9732                	add	a4,a4,a2
10001436:	4318                	lw	a4,0(a4)
10001438:	8702                	jr	a4
1000143a:	05800693          	li	a3,88
1000143e:	1ad71f63          	bne	a4,a3,100015fc <log_printf+0x25a>
                    ulValue = va_arg(vaArgP, unsigned long);
10001442:	00478493          	addi	s1,a5,4
10001446:	439c                	lw	a5,0(a5)
                     HexFormat='x';
10001448:	c23a                	sw	a4,4(sp)
                    ulNeg = 0;
1000144a:	4601                	li	a2,0
                    ulBase = 16;
1000144c:	4741                	li	a4,16
                        ulValue = -(long)ulValue;
1000144e:	cc3e                	sw	a5,24(sp)
                    for(ulIdx = 1;
10001450:	4585                	li	a1,1
                        (((ulIdx * ulBase) <= ulValue) &&
10001452:	02e5b6b3          	mulhu	a3,a1,a4
10001456:	02e58533          	mul	a0,a1,a4
1000145a:	00d036b3          	snez	a3,a3
1000145e:	00a7e463          	bltu	a5,a0,10001466 <log_printf+0xc4>
10001462:	10068c63          	beqz	a3,1000157a <log_printf+0x1d8>
                    if(ulNeg)
10001466:	4681                	li	a3,0
10001468:	ce01                	beqz	a2,10001480 <log_printf+0xde>
                    if(ulNeg && (cFill == '0'))
1000146a:	03000513          	li	a0,48
                        ulCount--;
1000146e:	147d                	addi	s0,s0,-1
                    if(ulNeg && (cFill == '0'))
10001470:	00a39863          	bne	t2,a0,10001480 <log_printf+0xde>
                        pcBuf[ulPos++] = '-';
10001474:	02d00693          	li	a3,45
10001478:	00d10e23          	sb	a3,28(sp)
1000147c:	86b2                	mv	a3,a2
                        ulNeg = 0;
1000147e:	4601                	li	a2,0
                    if((ulCount > 1) && (ulCount < 16))
10001480:	ffe40513          	addi	a0,s0,-2
10001484:	42b5                	li	t0,13
10001486:	01c10313          	addi	t1,sp,28
1000148a:	00a2ee63          	bltu	t0,a0,100014a6 <log_printf+0x104>
                        for(ulCount--; ulCount; ulCount--)
1000148e:	fff40513          	addi	a0,s0,-1
10001492:	00d302b3          	add	t0,t1,a3
                            pcBuf[ulPos++] = cFill;
10001496:	00728023          	sb	t2,0(t0)
                        for(ulCount--; ulCount; ulCount--)
1000149a:	157d                	addi	a0,a0,-1
1000149c:	0285                	addi	t0,t0,1
1000149e:	fd65                	bnez	a0,10001496 <log_printf+0xf4>
100014a0:	9436                	add	s0,s0,a3
100014a2:	fff40693          	addi	a3,s0,-1
                    if(ulNeg)
100014a6:	ca11                	beqz	a2,100014ba <log_printf+0x118>
                        pcBuf[ulPos++] = '-';
100014a8:	0e468613          	addi	a2,a3,228
100014ac:	0808                	addi	a0,sp,16
100014ae:	962a                	add	a2,a2,a0
100014b0:	02d00513          	li	a0,45
100014b4:	f2a60423          	sb	a0,-216(a2)
100014b8:	0685                	addi	a3,a3,1
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
100014ba:	10005637          	lui	a2,0x10005
100014be:	06460393          	addi	t2,a2,100 # 10005064 <__ashrdi3+0x42>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
100014c2:	10005637          	lui	a2,0x10005
100014c6:	07800413          	li	s0,120
100014ca:	05060613          	addi	a2,a2,80 # 10005050 <__ashrdi3+0x2e>
                    for(; ulIdx; ulIdx /= ulBase)
100014ce:	e9cd                	bnez	a1,10001580 <log_printf+0x1de>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcBuf, ulPos);
100014d0:	861a                	mv	a2,t1
100014d2:	a035                	j	100014fe <log_printf+0x15c>
                    if((format[-1] == '0') && (ulCount == 0))
100014d4:	03000613          	li	a2,48
100014d8:	00c71463          	bne	a4,a2,100014e0 <log_printf+0x13e>
100014dc:	e011                	bnez	s0,100014e0 <log_printf+0x13e>
                        cFill = '0';
100014de:	83ba                	mv	t2,a4
                    ulCount *= 10;
100014e0:	4629                	li	a2,10
100014e2:	02c40633          	mul	a2,s0,a2
100014e6:	fd060613          	addi	a2,a2,-48
                    ulCount += format[-1] - '0';
100014ea:	00c70433          	add	s0,a4,a2
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
100014ee:	4602                	lw	a2,0(sp)
100014f0:	a0cd                	j	100015d2 <log_printf+0x230>
                    ulValue = va_arg(vaArgP, unsigned long);
100014f2:	00478493          	addi	s1,a5,4
100014f6:	439c                	lw	a5,0(a5)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)&ulValue, 1);
100014f8:	4685                	li	a3,1
100014fa:	0830                	addi	a2,sp,24
                    ulValue = va_arg(vaArgP, unsigned long);
100014fc:	cc3e                	sw	a5,24(sp)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcBuf, ulPos);
100014fe:	01310593          	addi	a1,sp,19
10001502:	1068                	addi	a0,sp,44
10001504:	af2ff0ef          	jal	100007f6 <print_string_to_buf>
                    break;
10001508:	a891                	j	1000155c <log_printf+0x1ba>
                    ulValue = va_arg(vaArgP, unsigned long);
1000150a:	00478493          	addi	s1,a5,4
1000150e:	439c                	lw	a5,0(a5)
                    if((long)ulValue < 0)
10001510:	0407dd63          	bgez	a5,1000156a <log_printf+0x1c8>
                        ulValue = -(long)ulValue;
10001514:	40f007b3          	neg	a5,a5
                        ulNeg = 1;
10001518:	4605                	li	a2,1
                    ulBase = 10;
1000151a:	4729                	li	a4,10
1000151c:	bf0d                	j	1000144e <log_printf+0xac>
                    pcStr = va_arg(vaArgP, char *);
1000151e:	4390                	lw	a2,0(a5)
10001520:	00478493          	addi	s1,a5,4
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
10001524:	4681                	li	a3,0
10001526:	00d607b3          	add	a5,a2,a3
1000152a:	0007c783          	lbu	a5,0(a5)
1000152e:	eb8d                	bnez	a5,10001560 <log_printf+0x1be>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcStr, ulIdx);
10001530:	01310593          	addi	a1,sp,19
10001534:	1068                	addi	a0,sp,44
10001536:	c436                	sw	a3,8(sp)
10001538:	abeff0ef          	jal	100007f6 <print_string_to_buf>
                    if(ulCount > ulIdx)
1000153c:	46a2                	lw	a3,8(sp)
1000153e:	0086ff63          	bgeu	a3,s0,1000155c <log_printf+0x1ba>
                        ulCount -= ulIdx;
10001542:	8c15                	sub	s0,s0,a3
                            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)" ", 1);
10001544:	10005637          	lui	a2,0x10005
10001548:	4685                	li	a3,1
1000154a:	04c60613          	addi	a2,a2,76 # 1000504c <__ashrdi3+0x2a>
1000154e:	01310593          	addi	a1,sp,19
10001552:	1068                	addi	a0,sp,44
10001554:	147d                	addi	s0,s0,-1
10001556:	aa0ff0ef          	jal	100007f6 <print_string_to_buf>
                        while(ulCount--)
1000155a:	f46d                	bnez	s0,10001544 <log_printf+0x1a2>
                        pcBuf[ulPos++] = '-';
1000155c:	87a6                	mv	a5,s1
1000155e:	b59d                	j	100013c4 <log_printf+0x22>
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
10001560:	0685                	addi	a3,a3,1
10001562:	b7d1                	j	10001526 <log_printf+0x184>
                    ulValue = va_arg(vaArgP, unsigned long);
10001564:	00478493          	addi	s1,a5,4
10001568:	439c                	lw	a5,0(a5)
                        ulNeg = 0;
1000156a:	4601                	li	a2,0
1000156c:	b77d                	j	1000151a <log_printf+0x178>
                    ulValue = va_arg(vaArgP, unsigned long);
1000156e:	00478493          	addi	s1,a5,4
                     HexFormat='x';
10001572:	07800713          	li	a4,120
                    ulValue = va_arg(vaArgP, unsigned long);
10001576:	439c                	lw	a5,0(a5)
                     HexFormat='x';
10001578:	bdc1                	j	10001448 <log_printf+0xa6>
                        ulIdx *= ulBase, ulCount--)
1000157a:	147d                	addi	s0,s0,-1
1000157c:	85aa                	mv	a1,a0
1000157e:	bdd1                	j	10001452 <log_printf+0xb0>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
10001580:	02b7d533          	divu	a0,a5,a1
10001584:	4292                	lw	t0,4(sp)
10001586:	02e57533          	remu	a0,a0,a4
1000158a:	00829d63          	bne	t0,s0,100015a4 <log_printf+0x202>
1000158e:	9532                	add	a0,a0,a2
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
10001590:	00054503          	lbu	a0,0(a0)
10001594:	00d302b3          	add	t0,t1,a3
10001598:	0685                	addi	a3,a3,1
1000159a:	00a28023          	sb	a0,0(t0)
                    for(; ulIdx; ulIdx /= ulBase)
1000159e:	02e5d5b3          	divu	a1,a1,a4
100015a2:	b735                	j	100014ce <log_printf+0x12c>
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
100015a4:	951e                	add	a0,a0,t2
100015a6:	b7ed                	j	10001590 <log_printf+0x1ee>
100015a8:	c43e                	sw	a5,8(sp)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format - 1, 1);
100015aa:	4685                	li	a3,1
100015ac:	01310593          	addi	a1,sp,19
100015b0:	1068                	addi	a0,sp,44
100015b2:	a44ff0ef          	jal	100007f6 <print_string_to_buf>
100015b6:	47a2                	lw	a5,8(sp)
                        pcBuf[ulPos++] = '-';
100015b8:	84be                	mv	s1,a5
100015ba:	b74d                	j	1000155c <log_printf+0x1ba>
        if(ulIdx>0)
100015bc:	e2069ce3          	bnez	a3,100013f4 <log_printf+0x52>
            format++;
100015c0:	00140613          	addi	a2,s0,1
            cFill = ' ';
100015c4:	02000393          	li	t2,32
            ulCount = 0;
100015c8:	4401                	li	s0,0
           switch(*format++)
100015ca:	07a00693          	li	a3,122
100015ce:	06200593          	li	a1,98
100015d2:	00160713          	addi	a4,a2,1
100015d6:	c03a                	sw	a4,0(sp)
100015d8:	00064703          	lbu	a4,0(a2)
100015dc:	02e6e063          	bltu	a3,a4,100015fc <log_printf+0x25a>
100015e0:	e2e5eee3          	bltu	a1,a4,1000141c <log_printf+0x7a>
100015e4:	03900513          	li	a0,57
100015e8:	e4e569e3          	bltu	a0,a4,1000143a <log_printf+0x98>
100015ec:	02f00513          	li	a0,47
100015f0:	eee562e3          	bltu	a0,a4,100014d4 <log_printf+0x132>
100015f4:	02500693          	li	a3,37
100015f8:	fad708e3          	beq	a4,a3,100015a8 <log_printf+0x206>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)"ERROR", 5);
100015fc:	10005637          	lui	a2,0x10005
10001600:	c43e                	sw	a5,8(sp)
10001602:	4695                	li	a3,5
10001604:	07860613          	addi	a2,a2,120 # 10005078 <__ashrdi3+0x56>
10001608:	b755                	j	100015ac <log_printf+0x20a>

1000160a <radar_light_on>:
	log_printf("sum1_num:%d\n", sum1_num);
1000160a:	10005537          	lui	a0,0x10005
{
1000160e:	1171                	addi	sp,sp,-4
			sum1_num = 8;
10001610:	200007b7          	lui	a5,0x20000
10001614:	45a1                	li	a1,8
	log_printf("sum1_num:%d\n", sum1_num);
10001616:	08050513          	addi	a0,a0,128 # 10005080 <__ashrdi3+0x5e>
1000161a:	c006                	sw	ra,0(sp)
			sum1_num = 8;
1000161c:	12b7aa23          	sw	a1,308(a5) # 20000134 <sum1_num>
	log_printf("sum1_num:%d\n", sum1_num);
10001620:	3349                	jal	100013a2 <log_printf>
	dev_set_light_on_trg();			//	점등하고 트리거 상태로 설정
10001622:	88cff0ef          	jal	100006ae <dev_set_light_on_trg>
	trg_on_tick_time = hal_clock_get_system_tick();	//트리거 시각 기록
10001626:	200027b7          	lui	a5,0x20002
1000162a:	8e478793          	addi	a5,a5,-1820 # 200018e4 <id_map>
1000162e:	3447a703          	lw	a4,836(a5)
}
10001632:	4082                	lw	ra,0(sp)
	trg_on_tick_time = hal_clock_get_system_tick();	//트리거 시각 기록
10001634:	58e7a223          	sw	a4,1412(a5)
}
10001638:	0111                	addi	sp,sp,4
1000163a:	8082                	ret

1000163c <light_into_dim>:
	hal_clock_time_run();
	start_tick_time = hal_clock_get_system_tick();
}

void light_into_dim(void)
{
1000163c:	1151                	addi	sp,sp,-12
1000163e:	c222                	sw	s0,4(sp)
10001640:	10005537          	lui	a0,0x10005
    return _u32_tick;
10001644:	20002437          	lui	s0,0x20002
10001648:	8e440413          	addi	s0,s0,-1820 # 200018e4 <id_map>
			sum1_num = 32;
1000164c:	200007b7          	lui	a5,0x20000
10001650:	02000593          	li	a1,32
	log_printf("sum1_num:%d\n", sum1_num);
10001654:	08050513          	addi	a0,a0,128 # 10005080 <__ashrdi3+0x5e>
10001658:	c406                	sw	ra,8(sp)
1000165a:	c026                	sw	s1,0(sp)
			sum1_num = 32;
1000165c:	12b7aa23          	sw	a1,308(a5) # 20000134 <sum1_num>
10001660:	34442483          	lw	s1,836(s0)
	log_printf("sum1_num:%d\n", sum1_num);
10001664:	3b3d                	jal	100013a2 <log_printf>
	uint32_t tick_time = hal_clock_get_system_tick();
	dev_set_radar_data_update(0);
	dev_set_light_on_dim();
10001666:	878ff0ef          	jal	100006de <dev_set_light_on_dim>
	trg_on_tick_time = tick_time;
	light_dim_lock = 1;
1000166a:	4785                	li	a5,1
1000166c:	44f40ca3          	sb	a5,1113(s0)
	trg_on_tick_time = tick_time;
10001670:	58942223          	sw	s1,1412(s0)
}
10001674:	40a2                	lw	ra,8(sp)
10001676:	4412                	lw	s0,4(sp)
10001678:	4482                	lw	s1,0(sp)
1000167a:	0131                	addi	sp,sp,12
1000167c:	8082                	ret

1000167e <feat_apply_mode>:
{
1000167e:	1161                	addi	sp,sp,-8
10001680:	c022                	sw	s0,0(sp)
    return app_param.mode;
10001682:	20002437          	lui	s0,0x20002
10001686:	c206                	sw	ra,4(sp)
10001688:	8e440413          	addi	s0,s0,-1820 # 200018e4 <id_map>
1000168c:	44044783          	lbu	a5,1088(s0)
	switch (param_get_mode()) {
10001690:	cf81                	beqz	a5,100016a8 <feat_apply_mode+0x2a>
10001692:	4709                	li	a4,2
10001694:	02e78263          	beq	a5,a4,100016b8 <feat_apply_mode+0x3a>
			light_into_dim();	// 센서 모드: 대기 진입 (2 s 감지 금지 포함)
10001698:	3755                	jal	1000163c <light_into_dim>
			is_already = 1;
1000169a:	4785                	li	a5,1
1000169c:	42f40e23          	sb	a5,1084(s0)
}
100016a0:	4092                	lw	ra,4(sp)
100016a2:	4402                	lw	s0,0(sp)
100016a4:	0121                	addi	sp,sp,8
100016a6:	8082                	ret
			is_already = 1;
100016a8:	4785                	li	a5,1
100016aa:	42f40e23          	sb	a5,1084(s0)
}
100016ae:	4402                	lw	s0,0(sp)
100016b0:	4092                	lw	ra,4(sp)
100016b2:	0121                	addi	sp,sp,8
			dev_set_light_on_full();
100016b4:	fcbfe06f          	j	1000067e <dev_set_light_on_full>
}
100016b8:	4402                	lw	s0,0(sp)
100016ba:	4092                	lw	ra,4(sp)
100016bc:	0121                	addi	sp,sp,8
			dev_set_light_off();
100016be:	848ff06f          	j	10000706 <dev_set_light_off>

100016c2 <ir_event_handle>:
{
100016c2:	fdc10113          	addi	sp,sp,-36
100016c6:	cc26                	sw	s1,24(sp)
100016c8:	d006                	sw	ra,32(sp)
100016ca:	ce22                	sw	s0,28(sp)
100016cc:	c62a                	sw	a0,12(sp)
100016ce:	c22e                	sw	a1,4(sp)
100016d0:	84b2                	mv	s1,a2
	if (is_ir)
100016d2:	c589                	beqz	a1,100016dc <ir_event_handle+0x1a>
	myPressStatus.is_send = 1;
}

uint8_t get_ir_key_statu(void)
{
	return myPressStatus.press_statu;
100016d4:	200027b7          	lui	a5,0x20002
100016d8:	dd87c483          	lbu	s1,-552(a5) # 20001dd8 <myPressStatus+0x8>
	if ((uint8_t)ircode == 0x45)	//커스텀 코드
100016dc:	00c14783          	lbu	a5,12(sp)
100016e0:	04500713          	li	a4,69
100016e4:	02e79e63          	bne	a5,a4,10001720 <ir_event_handle+0x5e>
		uint32_t cmd = ircode >> 24;
100016e8:	47b2                	lw	a5,12(sp)
100016ea:	83e1                	srli	a5,a5,0x18
		uint32_t key = (~cmd) & 0xFFU;
100016ec:	0ff7c713          	xori	a4,a5,255
100016f0:	c03a                	sw	a4,0(sp)
		if (cmd == CMD_CUSTOM)
100016f2:	05c00713          	li	a4,92
100016f6:	08e79563          	bne	a5,a4,10001780 <ir_event_handle+0xbe>
			if (!is_ir) feat_custom_rx((ircode >> 16) & 0xFFU, (ircode >> 8) & 0xFFU, press_sta);
100016fa:	4792                	lw	a5,4(sp)
100016fc:	e395                	bnez	a5,10001720 <ir_event_handle+0x5e>
100016fe:	47b2                	lw	a5,12(sp)

void feat_custom_rx(uint32_t sub, uint32_t arg, uint32_t id)
{
    switch (sub) {
10001700:	4711                	li	a4,4
10001702:	83c1                	srli	a5,a5,0x10
10001704:	0ff7f793          	zext.b	a5,a5
10001708:	17fd                	addi	a5,a5,-1
1000170a:	00f76b63          	bltu	a4,a5,10001720 <ir_event_handle+0x5e>
1000170e:	10005737          	lui	a4,0x10005
10001712:	078a                	slli	a5,a5,0x2
10001714:	24c70713          	addi	a4,a4,588 # 1000524c <__ashrdi3+0x22a>
10001718:	97ba                	add	a5,a5,a4
1000171a:	439c                	lw	a5,0(a5)
1000171c:	8782                	jr	a5
    case SUB_LEARN: if (CHASE_FEATURE) feat_learn_begin(); break;
1000171e:	36f5                	jal	1000130a <feat_learn_begin>
			return 0;
10001720:	c602                	sw	zero,12(sp)
}
10001722:	5082                	lw	ra,32(sp)
10001724:	4472                	lw	s0,28(sp)
10001726:	4532                	lw	a0,12(sp)
10001728:	44e2                	lw	s1,24(sp)
1000172a:	02410113          	addi	sp,sp,36
1000172e:	8082                	ret
    case SUB_OFF:   if (CHASE_FEATURE) feat_chase_disable_local(); break;
10001730:	312d                	jal	1000135a <feat_chase_disable_local>
10001732:	b7fd                	j	10001720 <ir_event_handle+0x5e>
    case SUB_CLAIM:
        if (!F.learning || arg == 0U) break;
10001734:	20002437          	lui	s0,0x20002
10001738:	8e440413          	addi	s0,s0,-1820 # 200018e4 <id_map>
1000173c:	49c44783          	lbu	a5,1180(s0)
10001740:	d3e5                	beqz	a5,10001720 <ir_event_handle+0x5e>
			if (!is_ir) feat_custom_rx((ircode >> 16) & 0xFFU, (ircode >> 8) & 0xFFU, press_sta);
10001742:	47b2                	lw	a5,12(sp)
10001744:	83a1                	srli	a5,a5,0x8
10001746:	0ff7f713          	zext.b	a4,a5
1000174a:	db79                	beqz	a4,10001720 <ir_event_handle+0x5e>
        if (F.next_pos <= arg) F.next_pos = (uint8_t)(arg + 1U);
1000174c:	49d44683          	lbu	a3,1181(s0)
10001750:	00d76563          	bltu	a4,a3,1000175a <ir_event_handle+0x98>
10001754:	0785                	addi	a5,a5,1
10001756:	48f40ea3          	sb	a5,1181(s0)
        if (param_get_fx_pos() == arg && my_id() > id) claim(F.next_pos);   /* 번호 충돌 → ID 큰 쪽이 양보 */
1000175a:	45644783          	lbu	a5,1110(s0)
1000175e:	fcf711e3          	bne	a4,a5,10001720 <ir_event_handle+0x5e>
10001762:	c032                	sw	a2,0(sp)
10001764:	b79fe0ef          	jal	100002dc <my_id>
10001768:	4602                	lw	a2,0(sp)
1000176a:	faa67be3          	bgeu	a2,a0,10001720 <ir_event_handle+0x5e>
1000176e:	49d44503          	lbu	a0,1181(s0)
10001772:	3e3d                	jal	100012b0 <claim>
10001774:	b775                	j	10001720 <ir_event_handle+0x5e>
        break;
    case SUB_BR_UP: feat_bright_step(1); break;
10001776:	4505                	li	a0,1
    case SUB_BR_DN: feat_bright_step(0); break;
10001778:	3c49                	jal	1000120a <feat_bright_step>
1000177a:	b75d                	j	10001720 <ir_event_handle+0x5e>
1000177c:	4501                	li	a0,0
1000177e:	bfed                	j	10001778 <ir_event_handle+0xb6>
		if (is_ir) feat_ir_seen();
10001780:	4712                	lw	a4,4(sp)
10001782:	20002437          	lui	s0,0x20002
10001786:	8e440413          	addi	s0,s0,-1820 # 200018e4 <id_map>
1000178a:	eb3d                	bnez	a4,10001800 <ir_event_handle+0x13e>
    if (!F.seq_kind) return;
1000178c:	47f44703          	lbu	a4,1151(s0)
10001790:	cb19                	beqz	a4,100017a6 <ir_event_handle+0xe4>
    F.cause_remote = 1;
10001792:	4705                	li	a4,1
10001794:	c43e                	sw	a5,8(sp)
    F.seq_kind = 0;                                 /* 표시 중에 다른 키가 오면 표시를 끊고 현재 모드로 복귀 */
10001796:	46040fa3          	sb	zero,1151(s0)
    F.cause_remote = 1;
1000179a:	46e40ea3          	sb	a4,1149(s0)
    feat_apply_mode();
1000179e:	35c5                	jal	1000167e <feat_apply_mode>
    F.cause_remote = 0;
100017a0:	47a2                	lw	a5,8(sp)
100017a2:	46040ea3          	sb	zero,1149(s0)
		if (is_ir && key <= 0x1FU)
100017a6:	4712                	lw	a4,4(sp)
100017a8:	36070c63          	beqz	a4,10001b20 <ir_event_handle+0x45e>
100017ac:	c402                	sw	zero,8(sp)
100017ae:	4682                	lw	a3,0(sp)
100017b0:	477d                	li	a4,31
100017b2:	3ad76063          	bltu	a4,a3,10001b52 <ir_event_handle+0x490>
			uint32_t add = feat_grp_ext_add(key);
100017b6:	8536                	mv	a0,a3
100017b8:	ca3e                	sw	a5,20(sp)
100017ba:	ab9fe0ef          	jal	10000272 <feat_grp_ext_add>
100017be:	c82a                	sw	a0,16(sp)
			uint8_t win = feat_grp_win_open();
100017c0:	ad9fe0ef          	jal	10000298 <feat_grp_win_open>
			if (add && win && !lng && param_get_group() == feat_key_idx(key) + 1U)
100017c4:	4742                	lw	a4,16(sp)
void feat_grp_win_set(uint8_t open) { F.grp_win_t = open ? ((NOW() - 1U) | 1U) : 0U; }
100017c6:	48042c23          	sw	zero,1176(s0)
100017ca:	47d2                	lw	a5,20(sp)
100017cc:	38070363          	beqz	a4,10001b52 <ir_event_handle+0x490>
100017d0:	c931                	beqz	a0,10001824 <ir_event_handle+0x162>
100017d2:	4689                	li	a3,2
100017d4:	38d48463          	beq	s1,a3,10001b5c <ir_event_handle+0x49a>
uint32_t feat_key_idx(uint32_t key) { return (key & 1U) | ((key >> 1) & 2U); }   /* x0→0 x1→1 x4→2 x5→3 */
100017d8:	4682                	lw	a3,0(sp)
100017da:	4582                	lw	a1,0(sp)
    return app_param.group;
100017dc:	45244603          	lbu	a2,1106(s0)
100017e0:	8285                	srli	a3,a3,0x1
100017e2:	8a89                	andi	a3,a3,2
100017e4:	8985                	andi	a1,a1,1
100017e6:	8ecd                	or	a3,a3,a1
100017e8:	0685                	addi	a3,a3,1
100017ea:	36d61163          	bne	a2,a3,10001b4c <ir_event_handle+0x48a>
				param_set_group((uint8_t)(param_get_group() + add), 1);
100017ee:	963a                	add	a2,a2,a4
    app_param.group = val;
100017f0:	44c40923          	sb	a2,1106(s0)
    if(auto_save) param_save();
100017f4:	3ad1                	jal	100011c8 <param_save>
				feat_seq_start(SEQ_BOOT, 0);		// WRR-1020: 그룹 확장 완료 = 부팅 표시
100017f6:	4581                	li	a1,0
100017f8:	4505                	li	a0,1
100017fa:	f9bfe0ef          	jal	10000794 <feat_seq_start>
				return 0;
100017fe:	b70d                	j	10001720 <ir_event_handle+0x5e>
void feat_ir_seen(void) { F.ir_t = NOW() | 1U; }
10001800:	34442703          	lw	a4,836(s0)
10001804:	00176713          	ori	a4,a4,1
10001808:	48e42a23          	sw	a4,1172(s0)
		if (is_ir && lng) feat_long_seen();	// 1.75 s 전에 손을 떼도 길게 성공 표시가 나오게
1000180c:	4709                	li	a4,2
1000180e:	00e49563          	bne	s1,a4,10001818 <ir_event_handle+0x156>
void feat_long_seen(void) { F.long_seen = 1; }
10001812:	4705                	li	a4,1
10001814:	48e409a3          	sb	a4,1171(s0)
		shown = is_ir && feat_press_ack_shown();	// 누르는 순간 확인 표시를 이미 시작함
10001818:	49144703          	lbu	a4,1169(s0)
1000181c:	db25                	beqz	a4,1000178c <ir_event_handle+0xca>
1000181e:	4712                	lw	a4,4(sp)
10001820:	c43a                	sw	a4,8(sp)
10001822:	b771                	j	100017ae <ir_event_handle+0xec>
			if (add == 4U && !lng) feat_grp_win_set(1);
10001824:	4691                	li	a3,4
10001826:	32d71663          	bne	a4,a3,10001b52 <ir_event_handle+0x490>
1000182a:	4709                	li	a4,2
1000182c:	32e48b63          	beq	s1,a4,10001b62 <ir_event_handle+0x4a0>
void feat_grp_win_set(uint8_t open) { F.grp_win_t = open ? ((NOW() - 1U) | 1U) : 0U; }
10001830:	34442703          	lw	a4,836(s0)
10001834:	177d                	addi	a4,a4,-1
10001836:	00176713          	ori	a4,a4,1
1000183a:	48e42c23          	sw	a4,1176(s0)
		if ((key == 0x03U || key == 0x07U) && ((lng && CHASE_FEATURE) || BRIGHT_STEP_WRR))
1000183e:	0fc00713          	li	a4,252
10001842:	04e78a63          	beq	a5,a4,10001896 <ir_event_handle+0x1d4>
10001846:	0f800713          	li	a4,248
1000184a:	2ee79463          	bne	a5,a4,10001b32 <ir_event_handle+0x470>
			if (lng && CHASE_FEATURE)
1000184e:	4709                	li	a4,2
10001850:	04e49363          	bne	s1,a4,10001896 <ir_event_handle+0x1d4>
				if (param_get_group() == 0xFFU)	// 그룹 없음 → 확인 표시만
10001854:	45244683          	lbu	a3,1106(s0)
10001858:	0ff00713          	li	a4,255
1000185c:	00e69c63          	bne	a3,a4,10001874 <ir_event_handle+0x1b2>
					if (!shown) feat_seq_start(SEQ_ACK, 0);
10001860:	47a2                	lw	a5,8(sp)
10001862:	e789                	bnez	a5,1000186c <ir_event_handle+0x1aa>
10001864:	4581                	li	a1,0
10001866:	4509                	li	a0,2
10001868:	f2dfe0ef          	jal	10000794 <feat_seq_start>
void feat_long_ack_mark(void) { F.lfb_done = 1; }
1000186c:	4785                	li	a5,1
1000186e:	48f40923          	sb	a5,1170(s0)
10001872:	b57d                	j	10001720 <ir_event_handle+0x5e>
10001874:	4505                	li	a0,1
10001876:	48a40923          	sb	a0,1170(s0)
				if (key == 0x03U) { feat_learn_begin(); feat_bcast_custom(SUB_LEARN, 0); }
1000187a:	0fc00713          	li	a4,252
1000187e:	00e79863          	bne	a5,a4,1000188e <ir_event_handle+0x1cc>
10001882:	3461                	jal	1000130a <feat_learn_begin>
10001884:	4581                	li	a1,0
10001886:	4505                	li	a0,1
			feat_bcast_custom(key == 0x03U ? SUB_BR_UP : SUB_BR_DN, 0);
10001888:	decff0ef          	jal	10000e74 <feat_bcast_custom>
			return 0;
1000188c:	bd51                	j	10001720 <ir_event_handle+0x5e>
				else              { feat_chase_disable_local(); feat_bcast_custom(SUB_OFF, 0); }
1000188e:	34f1                	jal	1000135a <feat_chase_disable_local>
10001890:	4581                	li	a1,0
10001892:	4509                	li	a0,2
10001894:	bfd5                	j	10001888 <ir_event_handle+0x1c6>
			feat_bright_step(key == 0x03U);
10001896:	f0478413          	addi	s0,a5,-252
1000189a:	00143513          	seqz	a0,s0
1000189e:	32b5                	jal	1000120a <feat_bright_step>
			feat_bcast_custom(key == 0x03U ? SUB_BR_UP : SUB_BR_DN, 0);
100018a0:	00803533          	snez	a0,s0
100018a4:	4581                	li	a1,0
100018a6:	0511                	addi	a0,a0,4
100018a8:	b7c5                	j	10001888 <ir_event_handle+0x1c6>
    app_param.mode = val;
100018aa:	44040023          	sb	zero,1088(s0)
    app_param.on_duty = val;
100018ae:	06400793          	li	a5,100
100018b2:	44f409a3          	sb	a5,1107(s0)
100018b6:	a039                	j	100018c4 <ir_event_handle+0x202>
    app_param.mode = val;
100018b8:	4789                	li	a5,2
100018ba:	44f40023          	sb	a5,1088(s0)
    if(auto_save) param_save();
100018be:	3229                	jal	100011c8 <param_save>
    app_param.on_duty = val;
100018c0:	440409a3          	sb	zero,1107(s0)
    if(auto_save) param_save();
100018c4:	3211                	jal	100011c8 <param_save>
				is_ir_send = 0;
100018c6:	c602                	sw	zero,12(sp)
	if (lng && LONG_ACK && !feat_long_ack_done() && !is_ir)
100018c8:	4789                	li	a5,2
100018ca:	20f49263          	bne	s1,a5,10001ace <ir_event_handle+0x40c>
100018ce:	49244783          	lbu	a5,1170(s0)
100018d2:	4712                	lw	a4,4(sp)
100018d4:	8fd9                	or	a5,a5,a4
100018d6:	1e079c63          	bnez	a5,10001ace <ir_event_handle+0x40c>
		feat_seq_start(SEQ_ACK, 0);		// 그룹에서 받은 길게 명령. 자기 리모컨은 feature.c press_task 가 1.75 s / 뗀 뒤에 표시
100018da:	4581                	li	a1,0
100018dc:	8526                	mv	a0,s1
100018de:	eb7fe0ef          	jal	10000794 <feat_seq_start>
100018e2:	4785                	li	a5,1
100018e4:	48f40923          	sb	a5,1170(s0)
100018e8:	bd2d                	j	10001722 <ir_event_handle+0x60>
    app_param.group = val;
100018ea:	57fd                	li	a5,-1
100018ec:	44f40923          	sb	a5,1106(s0)
100018f0:	bfd1                	j	100018c4 <ir_event_handle+0x202>
				param_set_radar_sensitivity(lng ? SENS_1F_LONG : PARAM_DETECTION_RANGE_SENSOR, 0);
100018f2:	6791                	lui	a5,0x4
100018f4:	4709                	li	a4,2
100018f6:	a9878793          	addi	a5,a5,-1384 # 3a98 <__STACK_SIZE+0x3798>
100018fa:	02e49163          	bne	s1,a4,1000191c <ir_event_handle+0x25a>
100018fe:	873e                	mv	a4,a5
    app_param.radar_sensitivity = val;
10001900:	44e42223          	sw	a4,1092(s0)
    app_param.dim_duty = val;
10001904:	4751                	li	a4,20
    app_param.delay = val;
10001906:	44f42423          	sw	a5,1096(s0)
    app_param.dim_duty = val;
1000190a:	44e401a3          	sb	a4,1091(s0)
				dev_set_radar_th_iir();
1000190e:	a9ffe0ef          	jal	100003ac <dev_set_radar_th_iir>
    app_param.mode = val;
10001912:	4785                	li	a5,1
10001914:	44f40023          	sb	a5,1088(s0)
    if(auto_save) param_save();
10001918:	3845                	jal	100011c8 <param_save>
		if (is_ir_send && is_ir)
1000191a:	a835                	j	10001956 <ir_event_handle+0x294>
				param_set_radar_sensitivity(lng ? SENS_1F_LONG : PARAM_DETECTION_RANGE_SENSOR, 0);
1000191c:	6725                	lui	a4,0x9
1000191e:	8b870713          	addi	a4,a4,-1864 # 88b8 <feature.c.38f453e4+0x5c7>
10001922:	bff9                	j	10001900 <ir_event_handle+0x23e>
    app_param.group = val;
10001924:	4785                	li	a5,1
10001926:	b7d9                	j	100018ec <ir_event_handle+0x22a>
10001928:	4789                	li	a5,2
1000192a:	b7c9                	j	100018ec <ir_event_handle+0x22a>
1000192c:	478d                	li	a5,3
1000192e:	bf7d                	j	100018ec <ir_event_handle+0x22a>
10001930:	4791                	li	a5,4
10001932:	bf6d                	j	100018ec <ir_event_handle+0x22a>
    app_param.duty = val;
10001934:	06400793          	li	a5,100
10001938:	44f40123          	sb	a5,1090(s0)
    if(auto_save) param_save();
1000193c:	3071                	jal	100011c8 <param_save>
				if (param_get_mode() == PARAM_LAMP_MODE) param_set_on_duty(PARAM_POWER_100, 1);	// 강제 ON 중이면 지금 밝기도
1000193e:	44044703          	lbu	a4,1088(s0)
10001942:	06400793          	li	a5,100
10001946:	e701                	bnez	a4,1000194e <ir_event_handle+0x28c>
    app_param.on_duty = val;
10001948:	44f409a3          	sb	a5,1107(s0)
    if(auto_save) param_save();
1000194c:	38b5                	jal	100011c8 <param_save>
				if (lng && FADE_FEATURE) feat_fade_set(1);	// 0x02 길게 = 페이드 켬 (짧게 동작도 같이 실행)
1000194e:	4789                	li	a5,2
10001950:	4505                	li	a0,1
10001952:	02f48763          	beq	s1,a5,10001980 <ir_event_handle+0x2be>
		if (is_ir_send && is_ir)
10001956:	4792                	lw	a5,4(sp)
10001958:	16078863          	beqz	a5,10001ac8 <ir_event_handle+0x406>
1000195c:	aaa1                	j	10001ab4 <ir_event_handle+0x3f2>
    app_param.duty = val;
1000195e:	03200793          	li	a5,50
10001962:	44f40123          	sb	a5,1090(s0)
    if(auto_save) param_save();
10001966:	308d                	jal	100011c8 <param_save>
				if (param_get_mode() == PARAM_LAMP_MODE) param_set_on_duty(PARAM_POWER_50, 1);
10001968:	44044703          	lbu	a4,1088(s0)
1000196c:	03200793          	li	a5,50
10001970:	e701                	bnez	a4,10001978 <ir_event_handle+0x2b6>
    app_param.on_duty = val;
10001972:	44f409a3          	sb	a5,1107(s0)
    if(auto_save) param_save();
10001976:	3889                	jal	100011c8 <param_save>
				if (lng && FADE_FEATURE) feat_fade_set(0);	// 0x06 길게 = 페이드 끔
10001978:	4789                	li	a5,2
1000197a:	fcf49ee3          	bne	s1,a5,10001956 <ir_event_handle+0x294>
1000197e:	4501                	li	a0,0
10001980:	3211                	jal	10001284 <feat_fade_set>
		if (is_ir_send && is_ir)
10001982:	bfd1                	j	10001956 <ir_event_handle+0x294>
				if (param_get_mode() == PARAM_LAMP_MODE || param_get_mode() == PARAM_OFF_MODE)
10001984:	44044783          	lbu	a5,1088(s0)
10001988:	0fd7f793          	andi	a5,a5,253
1000198c:	ff8d                	bnez	a5,100018c6 <ir_event_handle+0x204>
					param_set_on_duty((param_get_on_duty() + 10 <= 100) ? param_get_on_duty() + 10 : 100, 1);
1000198e:	45344683          	lbu	a3,1107(s0)
    app_param.mode = val;
10001992:	44040023          	sb	zero,1088(s0)
10001996:	05a00713          	li	a4,90
1000199a:	87b6                	mv	a5,a3
1000199c:	00d77363          	bgeu	a4,a3,100019a2 <ir_event_handle+0x2e0>
100019a0:	87ba                	mv	a5,a4
100019a2:	07a9                	addi	a5,a5,10
100019a4:	b739                	j	100018b2 <ir_event_handle+0x1f0>
				if (param_get_mode() == PARAM_LAMP_MODE)
100019a6:	44044783          	lbu	a5,1088(s0)
100019aa:	f0079ee3          	bnez	a5,100018c6 <ir_event_handle+0x204>
					param_set_on_duty((param_get_on_duty() - 10 >= 10) ? param_get_on_duty() - 10 : 10, 1);
100019ae:	45344683          	lbu	a3,1107(s0)
100019b2:	4751                	li	a4,20
100019b4:	87b6                	mv	a5,a3
100019b6:	00e6f363          	bgeu	a3,a4,100019bc <ir_event_handle+0x2fa>
100019ba:	87ba                	mv	a5,a4
100019bc:	17d9                	addi	a5,a5,-10
100019be:	bdd5                	j	100018b2 <ir_event_handle+0x1f0>
    app_param.radar_sensitivity = val;
100019c0:	67d1                	lui	a5,0x14
100019c2:	88078793          	addi	a5,a5,-1920 # 13880 <driver_uart.c.8f1afa54+0x637>
100019c6:	44f42223          	sw	a5,1092(s0)
    if(auto_save) param_save();
100019ca:	ffeff0ef          	jal	100011c8 <param_save>
				dev_set_radar_th_iir();
100019ce:	9dffe0ef          	jal	100003ac <dev_set_radar_th_iir>
		if (is_ir_send && is_ir)
100019d2:	b751                	j	10001956 <ir_event_handle+0x294>
    app_param.radar_sensitivity = val;
100019d4:	67bd                	lui	a5,0xf
100019d6:	a6078793          	addi	a5,a5,-1440 # ea60 <driver_gpadc.c.a5384aec+0x44e>
100019da:	b7f5                	j	100019c6 <ir_event_handle+0x304>
100019dc:	67a5                	lui	a5,0x9
100019de:	8b878793          	addi	a5,a5,-1864 # 88b8 <feature.c.38f453e4+0x5c7>
100019e2:	b7d5                	j	100019c6 <ir_event_handle+0x304>
				if (press_statu == IR_KEY_SHORT)
100019e4:	4785                	li	a5,1
100019e6:	00f49663          	bne	s1,a5,100019f2 <ir_event_handle+0x330>
100019ea:	6799                	lui	a5,0x6
100019ec:	1a878793          	addi	a5,a5,424 # 61a8 <app_isr.c.fed03f06+0x273>
100019f0:	bfd9                	j	100019c6 <ir_event_handle+0x304>
				} else if (press_statu == IR_KEY_LONG)
100019f2:	4789                	li	a5,2
100019f4:	fcf49de3          	bne	s1,a5,100019ce <ir_event_handle+0x30c>
100019f8:	6795                	lui	a5,0x5
100019fa:	e2078793          	addi	a5,a5,-480 # 4e20 <__RAM_SIZE+0xe20>
100019fe:	b7e1                	j	100019c6 <ir_event_handle+0x304>
    app_param.dim_duty = val;
10001a00:	440401a3          	sb	zero,1091(s0)
    if(auto_save) param_save();
10001a04:	bf11                	j	10001918 <ir_event_handle+0x256>
    app_param.dim_duty = val;
10001a06:	47a9                	li	a5,10
10001a08:	44f401a3          	sb	a5,1091(s0)
    if(auto_save) param_save();
10001a0c:	b731                	j	10001918 <ir_event_handle+0x256>
    app_param.dim_duty = val;
10001a0e:	47d1                	li	a5,20
10001a10:	bfe5                	j	10001a08 <ir_event_handle+0x346>
10001a12:	47f9                	li	a5,30
10001a14:	bfd5                	j	10001a08 <ir_event_handle+0x346>
				if (press_statu == IR_KEY_SHORT)
10001a16:	4785                	li	a5,1
10001a18:	00f49863          	bne	s1,a5,10001a28 <ir_event_handle+0x366>
    app_param.delay = val;
10001a1c:	6789                	lui	a5,0x2
10001a1e:	71078793          	addi	a5,a5,1808 # 2710 <__STACK_SIZE+0x2410>
10001a22:	44f42423          	sw	a5,1096(s0)
    if(auto_save) param_save();
10001a26:	bdcd                	j	10001918 <ir_event_handle+0x256>
				} else if (press_statu == IR_KEY_LONG)
10001a28:	4789                	li	a5,2
10001a2a:	f2f496e3          	bne	s1,a5,10001956 <ir_event_handle+0x294>
    app_param.delay = val;
10001a2e:	7d000793          	li	a5,2000
10001a32:	bfc5                	j	10001a22 <ir_event_handle+0x360>
				if (press_statu == IR_KEY_SHORT)
10001a34:	4785                	li	a5,1
10001a36:	00f49663          	bne	s1,a5,10001a42 <ir_event_handle+0x380>
10001a3a:	6795                	lui	a5,0x5
10001a3c:	e2078793          	addi	a5,a5,-480 # 4e20 <__RAM_SIZE+0xe20>
10001a40:	b7cd                	j	10001a22 <ir_event_handle+0x360>
				} else if (press_statu == IR_KEY_LONG)
10001a42:	4789                	li	a5,2
10001a44:	f0f499e3          	bne	s1,a5,10001956 <ir_event_handle+0x294>
10001a48:	0002c7b7          	lui	a5,0x2c
10001a4c:	f2078793          	addi	a5,a5,-224 # 2bf20 <hal_clock.c.df309dfa+0x14004>
10001a50:	bfc9                	j	10001a22 <ir_event_handle+0x360>
				if (press_statu == IR_KEY_SHORT)
10001a52:	4785                	li	a5,1
10001a54:	00f49663          	bne	s1,a5,10001a60 <ir_event_handle+0x39e>
10001a58:	679d                	lui	a5,0x7
10001a5a:	53078793          	addi	a5,a5,1328 # 7530 <logic.c.cf8eedea+0x4f8>
10001a5e:	b7d1                	j	10001a22 <ir_event_handle+0x360>
				} else if (press_statu == IR_KEY_LONG)
10001a60:	4789                	li	a5,2
10001a62:	eef49ae3          	bne	s1,a5,10001956 <ir_event_handle+0x294>
10001a66:	000497b7          	lui	a5,0x49
10001a6a:	3e078793          	addi	a5,a5,992 # 493e0 <__ROM_SIZE+0x93e0>
10001a6e:	bf55                	j	10001a22 <ir_event_handle+0x360>
				if (press_statu == IR_KEY_SHORT)
10001a70:	4785                	li	a5,1
10001a72:	00f49663          	bne	s1,a5,10001a7e <ir_event_handle+0x3bc>
10001a76:	67bd                	lui	a5,0xf
10001a78:	a6078793          	addi	a5,a5,-1440 # ea60 <driver_gpadc.c.a5384aec+0x44e>
10001a7c:	b75d                	j	10001a22 <ir_event_handle+0x360>
				} else if (press_statu == IR_KEY_LONG)
10001a7e:	4789                	li	a5,2
10001a80:	ecf49be3          	bne	s1,a5,10001956 <ir_event_handle+0x294>
10001a84:	000927b7          	lui	a5,0x92
10001a88:	7c078793          	addi	a5,a5,1984 # 927c0 <__ROM_SIZE+0x527c0>
10001a8c:	bf59                	j	10001a22 <ir_event_handle+0x360>
    app_param.light_threshold = val;
10001a8e:	6785                	lui	a5,0x1
10001a90:	ba478793          	addi	a5,a5,-1116 # ba4 <__STACK_SIZE+0x8a4>
10001a94:	44f41823          	sh	a5,1104(s0)
    if(auto_save) param_save();
10001a98:	b541                	j	10001918 <ir_event_handle+0x256>
    app_param.light_threshold = val;
10001a9a:	6785                	lui	a5,0x1
10001a9c:	9f678793          	addi	a5,a5,-1546 # 9f6 <__STACK_SIZE+0x6f6>
10001aa0:	bfd5                	j	10001a94 <ir_event_handle+0x3d2>
10001aa2:	6785                	lui	a5,0x1
10001aa4:	c3078793          	addi	a5,a5,-976 # c30 <__STACK_SIZE+0x930>
10001aa8:	b7f5                	j	10001a94 <ir_event_handle+0x3d2>
10001aaa:	44041823          	sh	zero,1104(s0)
10001aae:	b5ad                	j	10001918 <ir_event_handle+0x256>
		if (is_ir_send && is_ir)
10001ab0:	4792                	lw	a5,4(sp)
10001ab2:	c789                	beqz	a5,10001abc <ir_event_handle+0x3fa>
			rf_2g4_send_ir(ircode, press_statu);
10001ab4:	4532                	lw	a0,12(sp)
10001ab6:	85a6                	mv	a1,s1
10001ab8:	b4aff0ef          	jal	10000e02 <rf_2g4_send_ir>
		return is_ir_send;	// 이 키를 이미 중계했는지 반환, 호출 쪽이 2.4G 재송신을 시작할지 판단
10001abc:	4705                	li	a4,1
10001abe:	c63a                	sw	a4,12(sp)
	if (key > 0x1FU) return;
10001ac0:	4702                	lw	a4,0(sp)
10001ac2:	47fd                	li	a5,31
10001ac4:	c4e7efe3          	bltu	a5,a4,10001722 <ir_event_handle+0x60>
				param_set_radar_sensitivity(lng ? SENS_1F_LONG : PARAM_DETECTION_RANGE_SENSOR, 0);
10001ac8:	4785                	li	a5,1
10001aca:	c63e                	sw	a5,12(sp)
10001acc:	bbf5                	j	100018c8 <ir_event_handle+0x206>
	else if (feat_seq_active() && shown)
10001ace:	47f44783          	lbu	a5,1151(s0)
10001ad2:	c781                	beqz	a5,10001ada <ir_event_handle+0x418>
10001ad4:	47a2                	lw	a5,8(sp)
10001ad6:	c40796e3          	bnez	a5,10001722 <ir_event_handle+0x60>
	else if (key == 0x1CU || key == 0x1DU)	// 강제 ON / OFF: 표시 없이 페이드로
10001ada:	4782                	lw	a5,0(sp)
10001adc:	fe478713          	addi	a4,a5,-28
10001ae0:	4785                	li	a5,1
10001ae2:	00e7e663          	bltu	a5,a4,10001aee <ir_event_handle+0x42c>
void feat_set_remote(uint8_t on) { F.cause_remote = on; }
10001ae6:	46f40ea3          	sb	a5,1149(s0)
		feat_apply_mode();
10001aea:	3e51                	jal	1000167e <feat_apply_mode>
10001aec:	a00d                	j	10001b0e <ir_event_handle+0x44c>
	else if ((key & 0x1AU) == 0x02U || key - 0x18U < 4U)	// 02 03 06 07, 18~1B: 밝기 키는 표시 없음
10001aee:	4702                	lw	a4,0(sp)
10001af0:	4509                	li	a0,2
10001af2:	8b69                	andi	a4,a4,26
10001af4:	00a70863          	beq	a4,a0,10001b04 <ir_event_handle+0x442>
10001af8:	4702                	lw	a4,0(sp)
10001afa:	fe870693          	addi	a3,a4,-24
10001afe:	470d                	li	a4,3
10001b00:	00d76a63          	bltu	a4,a3,10001b14 <ir_event_handle+0x452>
10001b04:	4785                	li	a5,1
10001b06:	46f40ea3          	sb	a5,1149(s0)
		dev_light_reapply();
10001b0a:	c13fe0ef          	jal	1000071c <dev_light_reapply>
10001b0e:	46040ea3          	sb	zero,1149(s0)
10001b12:	b901                	j	10001722 <ir_event_handle+0x60>
	else if (shown)				// 확인 표시는 누르는 중 이미 끝남
10001b14:	4722                	lw	a4,8(sp)
10001b16:	fb61                	bnez	a4,10001ae6 <ir_event_handle+0x424>
		feat_seq_start(SEQ_ACK, 0);	// 설정 키: 꺼짐-켜짐-꺼짐-켜짐 → 꺼짐 → 대기
10001b18:	4581                	li	a1,0
10001b1a:	c7bfe0ef          	jal	10000794 <feat_seq_start>
10001b1e:	b111                	j	10001722 <ir_event_handle+0x60>
		if ((key == 0x03U || key == 0x07U) && ((lng && CHASE_FEATURE) || BRIGHT_STEP_WRR))
10001b20:	0fc00713          	li	a4,252
10001b24:	bee78ee3          	beq	a5,a4,10001720 <ir_event_handle+0x5e>
10001b28:	0f800713          	li	a4,248
10001b2c:	bee78ae3          	beq	a5,a4,10001720 <ir_event_handle+0x5e>
10001b30:	c402                	sw	zero,8(sp)
		switch (cmd) {
10001b32:	f2078793          	addi	a5,a5,-224
10001b36:	477d                	li	a4,31
10001b38:	f6f76ce3          	bltu	a4,a5,10001ab0 <ir_event_handle+0x3ee>
10001b3c:	10005737          	lui	a4,0x10005
10001b40:	078a                	slli	a5,a5,0x2
10001b42:	26070713          	addi	a4,a4,608 # 10005260 <__ashrdi3+0x23e>
10001b46:	97ba                	add	a5,a5,a4
10001b48:	439c                	lw	a5,0(a5)
10001b4a:	8782                	jr	a5
			if (add == 4U && !lng) feat_grp_win_set(1);
10001b4c:	4691                	li	a3,4
10001b4e:	ced701e3          	beq	a4,a3,10001830 <ir_event_handle+0x16e>
		if ((key == 0x03U || key == 0x07U) && ((lng && CHASE_FEATURE) || BRIGHT_STEP_WRR))
10001b52:	0fc00713          	li	a4,252
10001b56:	cee798e3          	bne	a5,a4,10001846 <ir_event_handle+0x184>
10001b5a:	b9d5                	j	1000184e <ir_event_handle+0x18c>
			if (add == 4U && !lng) feat_grp_win_set(1);
10001b5c:	4691                	li	a3,4
10001b5e:	fed71ae3          	bne	a4,a3,10001b52 <ir_event_handle+0x490>
		if ((key == 0x03U || key == 0x07U) && ((lng && CHASE_FEATURE) || BRIGHT_STEP_WRR))
10001b62:	0fc00713          	li	a4,252
10001b66:	cee790e3          	bne	a5,a4,10001846 <ir_event_handle+0x184>
10001b6a:	b1ed                	j	10001854 <ir_event_handle+0x192>

10001b6c <dev_sim_i2c_read_reg>:
    return true;
}

/* 레지스터 읽기 */
bool dev_sim_i2c_read_reg(uint8_t reg_addr, uint8_t *data)
{
10001b6c:	1131                	addi	sp,sp,-20
10001b6e:	c622                	sw	s0,12(sp)
10001b70:	c806                	sw	ra,16(sp)
10001b72:	c426                	sw	s1,8(sp)
10001b74:	842a                	mv	s0,a0
10001b76:	c22e                	sw	a1,4(sp)
    uint8_t addr_w = (IIC_DEVICE_ADDR << 1) | 0x00;
    uint8_t addr_r = (IIC_DEVICE_ADDR << 1) | 0x01;

    // Step1: 레지스터 주소 쓰기 (쓰기 방향)
    sim_i2c_start();
10001b78:	b40ff0ef          	jal	10000eb8 <sim_i2c_start>
    if (!sim_i2c_write_byte(addr_w)) {
10001b7c:	05000513          	li	a0,80
10001b80:	ba2ff0ef          	jal	10000f22 <sim_i2c_write_byte>
10001b84:	e105                	bnez	a0,10001ba4 <dev_sim_i2c_read_reg+0x38>
        sim_i2c_stop();
10001b86:	b6eff0ef          	jal	10000ef4 <sim_i2c_stop>
		log_printf("r_write_addr_w_fail\n");
10001b8a:	10005537          	lui	a0,0x10005
10001b8e:	09050513          	addi	a0,a0,144 # 10005090 <__ashrdi3+0x6e>
        return false;
    }
    if (!sim_i2c_write_byte(reg_addr)) {
        sim_i2c_stop();
		log_printf("r_write_reg_addr_fail\n");
10001b92:	811ff0ef          	jal	100013a2 <log_printf>
        return false;
10001b96:	c002                	sw	zero,0(sp)
    // Step3: 데이터 읽기
	*data = sim_i2c_read_byte(0);  // 마지막 바이트는 NACK 송신

    sim_i2c_stop();
    return true;
}
10001b98:	40c2                	lw	ra,16(sp)
10001b9a:	4432                	lw	s0,12(sp)
10001b9c:	4502                	lw	a0,0(sp)
10001b9e:	44a2                	lw	s1,8(sp)
10001ba0:	0151                	addi	sp,sp,20
10001ba2:	8082                	ret
    if (!sim_i2c_write_byte(reg_addr)) {
10001ba4:	8522                	mv	a0,s0
10001ba6:	b7cff0ef          	jal	10000f22 <sim_i2c_write_byte>
10001baa:	e901                	bnez	a0,10001bba <dev_sim_i2c_read_reg+0x4e>
        sim_i2c_stop();
10001bac:	b48ff0ef          	jal	10000ef4 <sim_i2c_stop>
		log_printf("r_write_reg_addr_fail\n");
10001bb0:	10005537          	lui	a0,0x10005
10001bb4:	0a850513          	addi	a0,a0,168 # 100050a8 <__ashrdi3+0x86>
10001bb8:	bfe9                	j	10001b92 <dev_sim_i2c_read_reg+0x26>
    sim_i2c_start();
10001bba:	afeff0ef          	jal	10000eb8 <sim_i2c_start>
    if (!sim_i2c_write_byte(addr_r)) {
10001bbe:	05100513          	li	a0,81
10001bc2:	b60ff0ef          	jal	10000f22 <sim_i2c_write_byte>
10001bc6:	c02a                	sw	a0,0(sp)
10001bc8:	e901                	bnez	a0,10001bd8 <dev_sim_i2c_read_reg+0x6c>
        sim_i2c_stop();
10001bca:	b2aff0ef          	jal	10000ef4 <sim_i2c_stop>
		log_printf("r_write_addr_r_fail\n");
10001bce:	10005537          	lui	a0,0x10005
10001bd2:	0c050513          	addi	a0,a0,192 # 100050c0 <__ashrdi3+0x9e>
10001bd6:	bf75                	j	10001b92 <dev_sim_i2c_read_reg+0x26>
    sda_release_high();           // SDA 를 놓고 수신 준비
10001bd8:	df9fe0ef          	jal	100009d0 <sda_release_high>
    delay_us(1);
10001bdc:	4505                	li	a0,1
10001bde:	0ffff097          	auipc	ra,0xffff
10001be2:	0c0080e7          	jalr	192(ra) # 20000c9e <delay_us>
    for (bit = 0; bit < 8; bit++) {
10001be6:	4401                	li	s0,0
    uint8_t byte = 0;
10001be8:	4481                	li	s1,0
        scl_release_high();
10001bea:	dddfe0ef          	jal	100009c6 <scl_release_high>
        delay_us(2);
10001bee:	4509                	li	a0,2
10001bf0:	0ffff097          	auipc	ra,0xffff
10001bf4:	0ae080e7          	jalr	174(ra) # 20000c9e <delay_us>
	uint32_t read_gpio_val = GPIO_INOUT->GPIO_I;
10001bf8:	40010737          	lui	a4,0x40010
10001bfc:	5314                	lw	a3,32(a4)
    return gpio_read_bits(s_sda_mask);
10001bfe:	20002737          	lui	a4,0x20002
	if(gpio_bits&read_gpio_val)
10001c02:	e1c72703          	lw	a4,-484(a4) # 20001e1c <s_sda_mask>
10001c06:	8ef9                	and	a3,a3,a4
10001c08:	00149713          	slli	a4,s1,0x1
            byte <<= 1;
10001c0c:	0ff77493          	zext.b	s1,a4
10001c10:	c689                	beqz	a3,10001c1a <dev_sim_i2c_read_reg+0xae>
            byte = (byte << 1) | 0x01;
10001c12:	00176713          	ori	a4,a4,1
10001c16:	0ff77493          	zext.b	s1,a4
        scl_output_low();
10001c1a:	87ffe0ef          	jal	10000498 <scl_output_low>
        delay_us(1);
10001c1e:	4505                	li	a0,1
10001c20:	0ffff097          	auipc	ra,0xffff
10001c24:	07e080e7          	jalr	126(ra) # 20000c9e <delay_us>
    for (bit = 0; bit < 8; bit++) {
10001c28:	00140793          	addi	a5,s0,1
10001c2c:	0ff7f413          	zext.b	s0,a5
10001c30:	4721                	li	a4,8
10001c32:	fae41ce3          	bne	s0,a4,10001bea <dev_sim_i2c_read_reg+0x7e>
        sda_release_high();       // NACK: SDA 놓음 (풀업으로 High)
10001c36:	d9bfe0ef          	jal	100009d0 <sda_release_high>
    delay_us(1);
10001c3a:	4505                	li	a0,1
10001c3c:	0ffff097          	auipc	ra,0xffff
10001c40:	062080e7          	jalr	98(ra) # 20000c9e <delay_us>
    scl_release_high();
10001c44:	d83fe0ef          	jal	100009c6 <scl_release_high>
    delay_us(2);
10001c48:	4509                	li	a0,2
10001c4a:	0ffff097          	auipc	ra,0xffff
10001c4e:	054080e7          	jalr	84(ra) # 20000c9e <delay_us>
    scl_output_low();
10001c52:	847fe0ef          	jal	10000498 <scl_output_low>
    delay_us(1);
10001c56:	4505                	li	a0,1
10001c58:	0ffff097          	auipc	ra,0xffff
10001c5c:	046080e7          	jalr	70(ra) # 20000c9e <delay_us>
    sda_release_high();           // SDA 놓음
10001c60:	d71fe0ef          	jal	100009d0 <sda_release_high>
	*data = sim_i2c_read_byte(0);  // 마지막 바이트는 NACK 송신
10001c64:	4792                	lw	a5,4(sp)
10001c66:	00978023          	sb	s1,0(a5)
    sim_i2c_stop();
10001c6a:	a8aff0ef          	jal	10000ef4 <sim_i2c_stop>
    return true;
10001c6e:	b72d                	j	10001b98 <dev_sim_i2c_read_reg+0x2c>

10001c70 <dev_sim_i2c_write_reg.isra.0>:
bool dev_sim_i2c_write_reg(uint8_t reg_addr, uint8_t data)
10001c70:	1151                	addi	sp,sp,-12
10001c72:	c222                	sw	s0,4(sp)
10001c74:	c026                	sw	s1,0(sp)
10001c76:	c406                	sw	ra,8(sp)
10001c78:	84aa                	mv	s1,a0
10001c7a:	842e                	mv	s0,a1
    sim_i2c_start();
10001c7c:	a3cff0ef          	jal	10000eb8 <sim_i2c_start>
    if (!sim_i2c_write_byte(addr_w)) {
10001c80:	05000513          	li	a0,80
10001c84:	a9eff0ef          	jal	10000f22 <sim_i2c_write_byte>
10001c88:	ed09                	bnez	a0,10001ca2 <dev_sim_i2c_write_reg.isra.0+0x32>
        sim_i2c_stop();
10001c8a:	a6aff0ef          	jal	10000ef4 <sim_i2c_stop>
		log_printf("write_addr_w_fail\n");
10001c8e:	10005537          	lui	a0,0x10005
10001c92:	0d850513          	addi	a0,a0,216 # 100050d8 <__ashrdi3+0xb6>
}
10001c96:	4412                	lw	s0,4(sp)
10001c98:	40a2                	lw	ra,8(sp)
10001c9a:	4482                	lw	s1,0(sp)
10001c9c:	0131                	addi	sp,sp,12
		log_printf("write_reg_addr_fail\n");
10001c9e:	f04ff06f          	j	100013a2 <log_printf>
    if (!sim_i2c_write_byte(reg_addr)) {
10001ca2:	8526                	mv	a0,s1
10001ca4:	a7eff0ef          	jal	10000f22 <sim_i2c_write_byte>
10001ca8:	e901                	bnez	a0,10001cb8 <dev_sim_i2c_write_reg.isra.0+0x48>
        sim_i2c_stop();
10001caa:	a4aff0ef          	jal	10000ef4 <sim_i2c_stop>
		log_printf("write_reg_addr_fail\n");
10001cae:	10005537          	lui	a0,0x10005
10001cb2:	0ec50513          	addi	a0,a0,236 # 100050ec <__ashrdi3+0xca>
10001cb6:	b7c5                	j	10001c96 <dev_sim_i2c_write_reg.isra.0+0x26>
	if (!sim_i2c_write_byte(data)) {
10001cb8:	8522                	mv	a0,s0
10001cba:	a68ff0ef          	jal	10000f22 <sim_i2c_write_byte>
10001cbe:	e901                	bnez	a0,10001cce <dev_sim_i2c_write_reg.isra.0+0x5e>
		sim_i2c_stop();
10001cc0:	a34ff0ef          	jal	10000ef4 <sim_i2c_stop>
		log_printf("write_data_fail\n");
10001cc4:	10005537          	lui	a0,0x10005
10001cc8:	10450513          	addi	a0,a0,260 # 10005104 <__ashrdi3+0xe2>
10001ccc:	b7e9                	j	10001c96 <dev_sim_i2c_write_reg.isra.0+0x26>
}
10001cce:	4412                	lw	s0,4(sp)
10001cd0:	40a2                	lw	ra,8(sp)
10001cd2:	4482                	lw	s1,0(sp)
10001cd4:	0131                	addi	sp,sp,12
    sim_i2c_stop();
10001cd6:	a1eff06f          	j	10000ef4 <sim_i2c_stop>

10001cda <at10_wv>:
{
10001cda:	1131                	addi	sp,sp,-20
10001cdc:	c622                	sw	s0,12(sp)
10001cde:	c426                	sw	s1,8(sp)
10001ce0:	c806                	sw	ra,16(sp)
10001ce2:	c02a                	sw	a0,0(sp)
10001ce4:	84ae                	mv	s1,a1
    for (int n = 0; n < 5; n++) {
10001ce6:	4401                	li	s0,0
        dev_sim_i2c_write_reg(reg, val);
10001ce8:	4502                	lw	a0,0(sp)
        uint8_t r = 0;
10001cea:	000103a3          	sb	zero,7(sp)
 * @warning Must be called before counter underflow to prevent reset
 */
void wdt_feed(uint16_t ms)
{
    wdt_period = (32000 - ms) / 125;
    SYS_CTRL->WDT_SET = wdt_period;  ///< Write to WDT_SET register:
10001cee:	40000737          	lui	a4,0x40000
10001cf2:	56a1                	li	a3,-24
        dev_sim_i2c_write_reg(reg, val);
10001cf4:	85a6                	mv	a1,s1
10001cf6:	10d70023          	sb	a3,256(a4) # 40000100 <__StackTop+0x1fffc100>
10001cfa:	3f9d                	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
        if (dev_sim_i2c_read_reg(reg, &r) && r == val) return 1;
10001cfc:	4502                	lw	a0,0(sp)
10001cfe:	00710593          	addi	a1,sp,7
10001d02:	35ad                	jal	10001b6c <dev_sim_i2c_read_reg>
10001d04:	c919                	beqz	a0,10001d1a <at10_wv+0x40>
10001d06:	00714703          	lbu	a4,7(sp)
10001d0a:	00971863          	bne	a4,s1,10001d1a <at10_wv+0x40>
10001d0e:	4505                	li	a0,1
}
10001d10:	40c2                	lw	ra,16(sp)
10001d12:	4432                	lw	s0,12(sp)
10001d14:	44a2                	lw	s1,8(sp)
10001d16:	0151                	addi	sp,sp,20
10001d18:	8082                	ret
    for (int n = 0; n < 5; n++) {
10001d1a:	0405                	addi	s0,s0,1
10001d1c:	4715                	li	a4,5
10001d1e:	fce415e3          	bne	s0,a4,10001ce8 <at10_wv+0xe>
    return 0;
10001d22:	4501                	li	a0,0
10001d24:	b7f5                	j	10001d10 <at10_wv+0x36>

10001d26 <at10_apply_thr>:
    for (uint32_t i = 0; i < sizeof(k) / sizeof(k[0]); i++)
10001d26:	10005737          	lui	a4,0x10005
{
10001d2a:	1141                	addi	sp,sp,-16
10001d2c:	30870713          	addi	a4,a4,776 # 10005308 <gpadc_batvoltoffset>
10001d30:	c606                	sw	ra,12(sp)
10001d32:	c422                	sw	s0,8(sp)
10001d34:	c226                	sw	s1,4(sp)
10001d36:	23870693          	addi	a3,a4,568
    for (uint32_t i = 0; i < sizeof(k) / sizeof(k[0]); i++)
10001d3a:	4781                	li	a5,0
10001d3c:	461d                	li	a2,7
        if (k[i][0] == sens) return k[i][1];
10001d3e:	428c                	lw	a1,0(a3)
10001d40:	06b51163          	bne	a0,a1,10001da2 <at10_apply_thr+0x7c>
10001d44:	078e                	slli	a5,a5,0x3
10001d46:	973e                	add	a4,a4,a5
10001d48:	23c72783          	lw	a5,572(a4)
    uint32_t f = 0, thr = AT10_THR_REG(feat_at10_thr_of(sens));
10001d4c:	1f478793          	addi	a5,a5,500
10001d50:	000fa737          	lui	a4,0xfa
10001d54:	3ff00413          	li	s0,1023
10001d58:	00e7f663          	bgeu	a5,a4,10001d64 <at10_apply_thr+0x3e>
10001d5c:	3e800413          	li	s0,1000
10001d60:	0287d433          	divu	s0,a5,s0
    if (!at10_wv(0x6E, 0xA0U | 0x40U)) f |= 0x01;      /* 원본 0xA0 + bit6 (임계 레지스터 제어) */
10001d64:	0e000593          	li	a1,224
10001d68:	06e00513          	li	a0,110
10001d6c:	37bd                	jal	10001cda <at10_wv>
10001d6e:	c02a                	sw	a0,0(sp)
    if (!at10_wv(0x0F, thr & 0xFFU))   f |= 0x02;
10001d70:	0ff47593          	zext.b	a1,s0
10001d74:	453d                	li	a0,15
10001d76:	3795                	jal	10001cda <at10_wv>
10001d78:	4782                	lw	a5,0(sp)
10001d7a:	0037c493          	xori	s1,a5,3
10001d7e:	c119                	beqz	a0,10001d84 <at10_apply_thr+0x5e>
10001d80:	0017c493          	xori	s1,a5,1
    if (!at10_wv(0x10, thr >> 8))      f |= 0x04;
10001d84:	00845593          	srli	a1,s0,0x8
10001d88:	0ff5f593          	zext.b	a1,a1
10001d8c:	4541                	li	a0,16
10001d8e:	37b1                	jal	10001cda <at10_wv>
10001d90:	e119                	bnez	a0,10001d96 <at10_apply_thr+0x70>
10001d92:	0044e493          	ori	s1,s1,4
}
10001d96:	40b2                	lw	ra,12(sp)
10001d98:	4422                	lw	s0,8(sp)
10001d9a:	8526                	mv	a0,s1
10001d9c:	4492                	lw	s1,4(sp)
10001d9e:	0141                	addi	sp,sp,16
10001da0:	8082                	ret
    for (uint32_t i = 0; i < sizeof(k) / sizeof(k[0]); i++)
10001da2:	0785                	addi	a5,a5,1
10001da4:	06a1                	addi	a3,a3,8
10001da6:	f8c79ce3          	bne	a5,a2,10001d3e <at10_apply_thr+0x18>
    return AT10_THR_FACTORY;                    /* 모르는 값 */
10001daa:	679d                	lui	a5,0x7
10001dac:	d6078793          	addi	a5,a5,-672 # 6d60 <event.c.c981b78e+0xd5>
10001db0:	bf71                	j	10001d4c <at10_apply_thr+0x26>

10001db2 <UART1_Handler>:
}

ATTRIBUTE_ISR void UART1_Handler(void)
{

}
10001db2:	30200073          	mret

10001db6 <WDT_Handler>:
ATTRIBUTE_ISR void GPADC_Handler(void)
{

}

ATTRIBUTE_ISR void WDT_Handler(void)
10001db6:	30200073          	mret

10001dba <TIMER0_Handler>:
		ir_Intr_Handler();
	}
}

ATTRIBUTE_ISR void TIMER0_Handler(void)
{
10001dba:	1171                	addi	sp,sp,-4
10001dbc:	c03e                	sw	a5,0(sp)
	*(volatile uint8_t*)(TIMER_BASE + 0x0C + (TIMERx * 0x14));
10001dbe:	410087b7          	lui	a5,0x41008
10001dc2:	00c7c783          	lbu	a5,12(a5) # 4100800c <__StackTop+0x2100400c>
//	log_printf("timer 0 int \n");
	timerx_int_clear(TIMER0);
}
10001dc6:	4782                	lw	a5,0(sp)
10001dc8:	0111                	addi	sp,sp,4
10001dca:	30200073          	mret

10001dce <TIMER1_Handler>:

uint8_t ls_adc_flag = 0;
ATTRIBUTE_ISR void TIMER1_Handler(void)
{
10001dce:	fcc10113          	addi	sp,sp,-52
10001dd2:	d022                	sw	s0,32(sp)
10001dd4:	d806                	sw	ra,48(sp)
10001dd6:	d616                	sw	t0,44(sp)
10001dd8:	d41a                	sw	t1,40(sp)
10001dda:	d21e                	sw	t2,36(sp)
10001ddc:	ce26                	sw	s1,28(sp)
10001dde:	cc2a                	sw	a0,24(sp)
10001de0:	ca2e                	sw	a1,20(sp)
10001de2:	c832                	sw	a2,16(sp)
10001de4:	c636                	sw	a3,12(sp)
10001de6:	c43a                	sw	a4,8(sp)
10001de8:	c23e                	sw	a5,4(sp)
10001dea:	20002437          	lui	s0,0x20002
		uint8_t gpadc_busy_flag = is_gpadc_ilde();
10001dee:	13c030ef          	jal	10004f2a <is_gpadc_ilde>
		if (gpadc_busy_flag)
10001df2:	8e440413          	addi	s0,s0,-1820 # 200018e4 <id_map>
10001df6:	c535                	beqz	a0,10001e62 <TIMER1_Handler+0x94>
			gpadc_channel_Init(RADAR_CHANNAL);
10001df8:	4505                	li	a0,1
10001dfa:	9c0ff0ef          	jal	10000fba <gpadc_channel_Init>
			adc_t = gpadc_get_sample(RADAR_CHANNAL);
10001dfe:	4505                	li	a0,1
10001e00:	beffe0ef          	jal	100009ee <gpadc_get_sample>
10001e04:	84aa                	mv	s1,a0
			set_gpadc_idle();
10001e06:	134030ef          	jal	10004f3a <set_gpadc_idle>
			if ((adc_t > 900) || (adc_t < 700))
10001e0a:	d4448793          	addi	a5,s1,-700
10001e0e:	07c2                	slli	a5,a5,0x10
10001e10:	83c1                	srli	a5,a5,0x10
10001e12:	0c800713          	li	a4,200
10001e16:	02f77163          	bgeu	a4,a5,10001e38 <TIMER1_Handler+0x6a>
				log_printf("radar_adc:%d\n", adc_t);
10001e1a:	10005537          	lui	a0,0x10005
10001e1e:	85a6                	mv	a1,s1
10001e20:	1dc50513          	addi	a0,a0,476 # 100051dc <__ashrdi3+0x1ba>
10001e24:	d7eff0ef          	jal	100013a2 <log_printf>
	while (!((adc_t >= 30) && (adc_t <= 2000)))
10001e28:	fe248793          	addi	a5,s1,-30
10001e2c:	07c2                	slli	a5,a5,0x10
10001e2e:	83c1                	srli	a5,a5,0x10
10001e30:	7b200713          	li	a4,1970
10001e34:	02f76763          	bltu	a4,a5,10001e62 <TIMER1_Handler+0x94>
	adc_count++;
10001e38:	6d445783          	lhu	a5,1748(s0)
    return ((radar_fifo_wr_idx + 1) % RADAR_ADC_LIST_LEN_MAX) == radar_fifo_rd_idx;
10001e3c:	5af44683          	lbu	a3,1455(s0)
	adc_count++;
10001e40:	0785                	addi	a5,a5,1
10001e42:	6cf41a23          	sh	a5,1748(s0)
    return ((radar_fifo_wr_idx + 1) % RADAR_ADC_LIST_LEN_MAX) == radar_fifo_rd_idx;
10001e46:	5ae44783          	lbu	a5,1454(s0)
10001e4a:	00178713          	addi	a4,a5,1
10001e4e:	8b3d                	andi	a4,a4,15
    if(radar_adc_fifo_is_full())
10001e50:	00d70963          	beq	a4,a3,10001e62 <TIMER1_Handler+0x94>
    radar_adc_list[radar_fifo_wr_idx] = adc_val;
10001e54:	078a                	slli	a5,a5,0x2
10001e56:	97a2                	add	a5,a5,s0
	radar_adc_fifo_enqueue(adc_t << 3);
10001e58:	048e                	slli	s1,s1,0x3
    radar_adc_list[radar_fifo_wr_idx] = adc_val;
10001e5a:	5a97a823          	sw	s1,1456(a5)
    radar_fifo_wr_idx = (radar_fifo_wr_idx + 1) % RADAR_ADC_LIST_LEN_MAX;
10001e5e:	5ae40723          	sb	a4,1454(s0)
//	hal_clock_time_run();  
//	uint32_t t_tick_time1 = hal_clock_get_system_tick();

	set_radar_flag_true();
	if (ls_adc_flag++ >= 125)
10001e62:	6d644783          	lbu	a5,1750(s0)
10001e66:	00178713          	addi	a4,a5,1
10001e6a:	6ce40b23          	sb	a4,1750(s0)
10001e6e:	07c00713          	li	a4,124
10001e72:	04f77863          	bgeu	a4,a5,10001ec2 <TIMER1_Handler+0xf4>

uint8_t is_gpadc_ilde(void);
void set_gpadc_idle(void);
uint32_t light_sample_filter(void)
{
	uint8_t gpadc_busy_flag = is_gpadc_ilde();
10001e76:	0b4030ef          	jal	10004f2a <is_gpadc_ilde>
	
	if (gpadc_busy_flag)
10001e7a:	c95d                	beqz	a0,10001f30 <TIMER1_Handler+0x162>
	{
		uint32_t curr_raw = gpadc_get_sample(LS_CHANNEL);
10001e7c:	4511                	li	a0,4
10001e7e:	b71fe0ef          	jal	100009ee <gpadc_get_sample>
10001e82:	84aa                	mv	s1,a0
10001e84:	c02a                	sw	a0,0(sp)
		set_gpadc_idle();
10001e86:	0b4030ef          	jal	10004f3a <set_gpadc_idle>
		
		uint32_t last = light_last_valid;
10001e8a:	6d842503          	lw	a0,1752(s0)
		uint32_t curr;

		if(last == 0)
10001e8e:	4682                	lw	a3,0(sp)
10001e90:	ed29                	bnez	a0,10001eea <TIMER1_Handler+0x11c>
		{
			light_last_valid = curr_raw;
			light_err_cnt = 0;
			// 평균 윈도에 기록
			light_avg_filter(curr_raw);
10001e92:	8526                	mv	a0,s1
			light_last_valid = curr_raw;
10001e94:	6c942c23          	sw	s1,1752(s0)
			light_err_cnt = 0;
10001e98:	6c040e23          	sb	zero,1756(s0)
			light_avg_filter(curr_raw);
10001e9c:	cdcfe0ef          	jal	10000378 <light_avg_filter>
		if (ls_val >= param_get_light_threshold())
10001ea0:	45045583          	lhu	a1,1104(s0)
10001ea4:	04c2                	slli	s1,s1,0x10
		if (new_status != current_status)
10001ea6:	46042783          	lw	a5,1120(s0)
		if (ls_val >= param_get_light_threshold())
10001eaa:	80c1                	srli	s1,s1,0x10
10001eac:	00b4b5b3          	sltu	a1,s1,a1
		if (new_status != current_status)
10001eb0:	00b78763          	beq	a5,a1,10001ebe <TIMER1_Handler+0xf0>
			event_send(EVENT_LIGHT_SENSOR, current_status);
10001eb4:	4511                	li	a0,4
			current_status = new_status;
10001eb6:	46b42023          	sw	a1,1120(s0)
			event_send(EVENT_LIGHT_SENSOR, current_status);
10001eba:	b08fe0ef          	jal	100001c2 <event_send>
	{
		dev_ls_detect();
		ls_adc_flag = 0;
10001ebe:	6c040b23          	sb	zero,1750(s0)
//	uint32_t t_tick_time2 = hal_clock_get_system_tick();
//	
//	log_printf("t_tick_time2 - t_tick_time1:%d\n", t_tick_time2 - t_tick_time1);
	//log_printf("timer1\n");
	timerx_int_clear(TIMER1);
}
10001ec2:	5402                	lw	s0,32(sp)
10001ec4:	410087b7          	lui	a5,0x41008
10001ec8:	0207c783          	lbu	a5,32(a5) # 41008020 <__StackTop+0x21004020>
10001ecc:	50c2                	lw	ra,48(sp)
10001ece:	52b2                	lw	t0,44(sp)
10001ed0:	5322                	lw	t1,40(sp)
10001ed2:	5392                	lw	t2,36(sp)
10001ed4:	44f2                	lw	s1,28(sp)
10001ed6:	4562                	lw	a0,24(sp)
10001ed8:	45d2                	lw	a1,20(sp)
10001eda:	4642                	lw	a2,16(sp)
10001edc:	46b2                	lw	a3,12(sp)
10001ede:	4722                	lw	a4,8(sp)
10001ee0:	4792                	lw	a5,4(sp)
10001ee2:	03410113          	addi	sp,sp,52
10001ee6:	30200073          	mret
			return curr_raw;
		}

		uint32_t dynamic_thr = (last * LIGHT_JUMP_PERCENT) / 100;
10001eea:	4779                	li	a4,30
10001eec:	02e50733          	mul	a4,a0,a4
10001ef0:	06400793          	li	a5,100
10001ef4:	02f75733          	divu	a4,a4,a5
		int32_t diff = (int32_t)curr_raw - (int32_t)last;
10001ef8:	40a687b3          	sub	a5,a3,a0
		if(diff < 0) diff = -diff;
10001efc:	41f7d613          	srai	a2,a5,0x1f
10001f00:	8fb1                	xor	a5,a5,a2
10001f02:	8f91                	sub	a5,a5,a2

		if((uint32_t)diff > dynamic_thr)
10001f04:	02f77263          	bgeu	a4,a5,10001f28 <TIMER1_Handler+0x15a>
		{
			light_err_cnt++;
10001f08:	6dc44783          	lbu	a5,1756(s0)
			if(light_err_cnt >= LIGHT_ERR_MAX_CNT)
10001f0c:	470d                	li	a4,3
			light_err_cnt++;
10001f0e:	0785                	addi	a5,a5,1
10001f10:	0ff7f793          	zext.b	a5,a5
			if(light_err_cnt >= LIGHT_ERR_MAX_CNT)
10001f14:	00f76a63          	bltu	a4,a5,10001f28 <TIMER1_Handler+0x15a>
			light_err_cnt++;
10001f18:	6cf40e23          	sb	a5,1756(s0)
		{
			light_err_cnt = 0;
			curr = curr_raw;
		}
		// 걸러진 유효값을 다시 4점 평활
		uint32_t out = light_avg_filter(curr);
10001f1c:	c5cfe0ef          	jal	10000378 <light_avg_filter>
10001f20:	84aa                	mv	s1,a0
		light_last_valid = out;
10001f22:	6ca42c23          	sw	a0,1752(s0)
		return out;
10001f26:	bfad                	j	10001ea0 <TIMER1_Handler+0xd2>
			light_err_cnt = 0;
10001f28:	6c040e23          	sb	zero,1756(s0)
			curr = curr_raw;
10001f2c:	8536                	mv	a0,a3
10001f2e:	b7fd                	j	10001f1c <TIMER1_Handler+0x14e>
	}
	return light_last_valid;
10001f30:	6d842483          	lw	s1,1752(s0)
10001f34:	b7b5                	j	10001ea0 <TIMER1_Handler+0xd2>

10001f36 <TIMER2_Handler>:

ATTRIBUTE_ISR void TIMER2_Handler(void)
{
10001f36:	fd810113          	addi	sp,sp,-40
10001f3a:	ca2a                	sw	a0,20(sp)
	
	timer_disable(TIMER2);
10001f3c:	4509                	li	a0,2
{
10001f3e:	c03e                	sw	a5,0(sp)
10001f40:	d206                	sw	ra,36(sp)
10001f42:	d016                	sw	t0,32(sp)
10001f44:	ce1a                	sw	t1,28(sp)
10001f46:	cc1e                	sw	t2,24(sp)
10001f48:	c82e                	sw	a1,16(sp)
10001f4a:	c632                	sw	a2,12(sp)
10001f4c:	c436                	sw	a3,8(sp)
10001f4e:	c23a                	sw	a4,4(sp)
	timer_disable(TIMER2);
10001f50:	d60fe0ef          	jal	100004b0 <timer_disable>
10001f54:	410087b7          	lui	a5,0x41008
10001f58:	0347c783          	lbu	a5,52(a5) # 41008034 <__StackTop+0x21004034>
	timerx_int_clear(TIMER2);
}
10001f5c:	5092                	lw	ra,36(sp)
10001f5e:	5282                	lw	t0,32(sp)
10001f60:	4372                	lw	t1,28(sp)
10001f62:	43e2                	lw	t2,24(sp)
10001f64:	4552                	lw	a0,20(sp)
10001f66:	45c2                	lw	a1,16(sp)
10001f68:	4632                	lw	a2,12(sp)
10001f6a:	46a2                	lw	a3,8(sp)
10001f6c:	4712                	lw	a4,4(sp)
10001f6e:	4782                	lw	a5,0(sp)
10001f70:	02810113          	addi	sp,sp,40
10001f74:	30200073          	mret

10001f78 <TIMER3_Handler>:

ATTRIBUTE_ISR void TIMER3_Handler(void)
10001f78:	30200073          	mret

10001f7c <TIMER4_Handler>:
{

}

ATTRIBUTE_ISR void TIMER4_Handler(void)
10001f7c:	30200073          	mret

10001f80 <TIMER5_Handler>:
{

}

ATTRIBUTE_ISR void TIMER5_Handler(void)
10001f80:	30200073          	mret

10001f84 <TIMER6_Handler>:
{

}

ATTRIBUTE_ISR void TIMER6_Handler(void)
10001f84:	30200073          	mret

10001f88 <TIMER7_Handler>:
{

}

ATTRIBUTE_ISR void TIMER7_Handler(void)
10001f88:	30200073          	mret

10001f8c <strlen>:
{
10001f8c:	872a                	mv	a4,a0
    while(str[c++] != '\0');
10001f8e:	4781                	li	a5,0
10001f90:	853e                	mv	a0,a5
10001f92:	0785                	addi	a5,a5,1
10001f94:	00f706b3          	add	a3,a4,a5
10001f98:	fff6c683          	lbu	a3,-1(a3)
10001f9c:	faf5                	bnez	a3,10001f90 <strlen+0x4>
}
10001f9e:	8082                	ret

10001fa0 <puts>:
{
10001fa0:	1161                	addi	sp,sp,-8
10001fa2:	c206                	sw	ra,4(sp)
10001fa4:	c022                	sw	s0,0(sp)
10001fa6:	842a                	mv	s0,a0
    uart_send(LOG_UART, (void *)str, strlen(str));
10001fa8:	37d5                	jal	10001f8c <strlen>
10001faa:	85aa                	mv	a1,a0
10001fac:	8522                	mv	a0,s0
10001fae:	deffe0ef          	jal	10000d9c <uart_send.constprop.0>
    uart_send(LOG_UART, "\n", 1);
10001fb2:	10005537          	lui	a0,0x10005
10001fb6:	13850513          	addi	a0,a0,312 # 10005138 <__ashrdi3+0x116>
10001fba:	4585                	li	a1,1
10001fbc:	de1fe0ef          	jal	10000d9c <uart_send.constprop.0>
}
10001fc0:	4092                	lw	ra,4(sp)
10001fc2:	4402                	lw	s0,0(sp)
10001fc4:	4501                	li	a0,0
10001fc6:	0121                	addi	sp,sp,8
10001fc8:	8082                	ret

10001fca <main>:
 * @param 없음
 * @return 실행 상태, 0 = 정상
 * @note 프로그램 진입점, 로그를 초기화하고 RF 테스트 함수를 호출
 */
int main(void)
{
10001fca:	fbc10113          	addi	sp,sp,-68
10001fce:	c086                	sw	ra,64(sp)
10001fd0:	de22                	sw	s0,60(sp)
10001fd2:	dc26                	sw	s1,56(sp)
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10001fd4:	400107b7          	lui	a5,0x40010
10001fd8:	02800713          	li	a4,40
10001fdc:	20e78423          	sb	a4,520(a5) # 40010208 <__StackTop+0x2000c208>
10001fe0:	4725                	li	a4,9
10001fe2:	20e784a3          	sb	a4,521(a5)
    SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = 1;
10001fe6:	400006b7          	lui	a3,0x40000
10001fea:	52dc                	lw	a5,36(a3)
10001fec:	767d                	lui	a2,0xfffff
10001fee:	3ff60613          	addi	a2,a2,1023 # fffff3ff <__StackTop+0xdfffb3ff>
10001ff2:	8ff1                	and	a5,a5,a2
10001ff4:	4007e793          	ori	a5,a5,1024
10001ff8:	d2dc                	sw	a5,36(a3)
	RESET_UART(uart_id);
10001ffa:	40000793          	li	a5,1024
10001ffe:	c69c                	sw	a5,8(a3)
10002000:	d202                	sw	zero,36(sp)
10002002:	5792                	lw	a5,36(sp)
10002004:	0cf75ce3          	bge	a4,a5,100028dc <main+0x912>
10002008:	400006b7          	lui	a3,0x40000
1000200c:	0006a423          	sw	zero,8(a3) # 40000008 <__StackTop+0x1fffc008>
    if( SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL == 2)
10002010:	52dc                	lw	a5,36(a3)
10002012:	4709                	li	a4,2
10002014:	83a9                	srli	a5,a5,0xa
10002016:	8b8d                	andi	a5,a5,3
10002018:	0ce797e3          	bne	a5,a4,100028e6 <main+0x91c>
        return 48000000;
1000201c:	02dc7737          	lui	a4,0x2dc7
10002020:	c0070713          	addi	a4,a4,-1024 # 2dc6c00 <__ROM_SIZE+0x2d86c00>
    if( SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL == 2)
10002024:	52dc                	lw	a5,36(a3)
    NVIC_SetPriority(irq_n, IRQ_HIGH_PRIORITY);
10002026:	4561                	li	a0,24
    UARTx->LCR_b.DLAB = 1;
10002028:	410017b7          	lui	a5,0x41001
1000202c:	00c7c683          	lbu	a3,12(a5) # 4100100c <__StackTop+0x20ffd00c>
    CLIC->CLICINT[IRQn].IE |= CLIC_INTIE_IE_Msk;
10002030:	e0801437          	lui	s0,0xe0801
10002034:	f806e693          	ori	a3,a3,-128
10002038:	00d78623          	sb	a3,12(a5)
    int divisor = ((get_uart_clk() / baudrate) >> 4);
1000203c:	66f1                	lui	a3,0x1c
1000203e:	20068693          	addi	a3,a3,512 # 1c200 <hal_clock.c.df309dfa+0x42e4>
10002042:	02d75733          	divu	a4,a4,a3
10002046:	8311                	srli	a4,a4,0x4
    UARTx->DLL = divisor & 0xff;
10002048:	0ff77713          	zext.b	a4,a4
1000204c:	00e78023          	sb	a4,0(a5)
    UARTx->DLH = (divisor >> 8) & 0xff;
10002050:	00078223          	sb	zero,4(a5)
    UARTx->DLF = fract;
10002054:	0c078023          	sb	zero,192(a5)
    UARTx->LCR_b.DLAB = 0;
10002058:	00c7c703          	lbu	a4,12(a5)
1000205c:	07f77713          	andi	a4,a4,127
10002060:	00e78623          	sb	a4,12(a5)
    UARTx->LCR &= (~LCR_PARITY_ENABLE);
10002064:	00c7c703          	lbu	a4,12(a5)
10002068:	0f777713          	andi	a4,a4,247
1000206c:	00e78623          	sb	a4,12(a5)
    UARTx->LCR |= LCR_WORD_SIZE_8;
10002070:	00c7c703          	lbu	a4,12(a5)
10002074:	00376713          	ori	a4,a4,3
10002078:	00e78623          	sb	a4,12(a5)
    UARTx->LCR &= LCR_STOP_BIT1;
1000207c:	00c7c703          	lbu	a4,12(a5)
10002080:	0fb77713          	andi	a4,a4,251
10002084:	00e78623          	sb	a4,12(a5)
    UARTx->IER_b.ERBFI = 0;
10002088:	0047c703          	lbu	a4,4(a5)
1000208c:	9b79                	andi	a4,a4,-2
1000208e:	00e78223          	sb	a4,4(a5)
    UARTx->IER_b.ETBEI = 0;
10002092:	0047c703          	lbu	a4,4(a5)
10002096:	9b75                	andi	a4,a4,-3
10002098:	00e78223          	sb	a4,4(a5)
    UARTx->FCR_b.FIFOE = 0x1;
1000209c:	0087c703          	lbu	a4,8(a5)
100020a0:	00176713          	ori	a4,a4,1
100020a4:	00e78423          	sb	a4,8(a5)
    UARTx->FCR_b.RT = 1;
100020a8:	0087c703          	lbu	a4,8(a5)
100020ac:	03f77713          	andi	a4,a4,63
100020b0:	04076713          	ori	a4,a4,64
100020b4:	00e78423          	sb	a4,8(a5)
    NVIC_SetPriority(irq_n, IRQ_HIGH_PRIORITY);
100020b8:	cabfe0ef          	jal	10000d62 <csi_vic_set_prio.constprop.0>
100020bc:	06144783          	lbu	a5,97(s0) # e0801061 <__StackTop+0xc07fd061>
	//set_sys_clk(SYS_CLK_PLL48M);
	
#if(LOG_ENABLE)
	log_dbg_init();                           		// 로그 디버그 기능 초기화
	
	log_printf("SDK_VERSION:%x \n",SDK_VERSION);  	// SDK 버전 출력
100020c0:	65c1                	lui	a1,0x10
100020c2:	10005537          	lui	a0,0x10005
100020c6:	0017e793          	ori	a5,a5,1
100020ca:	06f400a3          	sb	a5,97(s0)
100020ce:	10158593          	addi	a1,a1,257 # 10101 <driver_gpio.c.1b47d5f9+0xb2b>
100020d2:	11850513          	addi	a0,a0,280 # 10005118 <__ashrdi3+0xf6>
100020d6:	accff0ef          	jal	100013a2 <log_printf>
	log_printf("SDK_DATE:%x \n",SDK_DATE);    	 	// SDK 날짜 출력
100020da:	202605b7          	lui	a1,0x20260
100020de:	10005537          	lui	a0,0x10005
100020e2:	61758593          	addi	a1,a1,1559 # 20260617 <__StackTop+0x25c617>
100020e6:	12c50513          	addi	a0,a0,300 # 1000512c <__ashrdi3+0x10a>
100020ea:	ab8ff0ef          	jal	100013a2 <log_printf>
#endif

	flash_unlock(); 
100020ee:	0fffe097          	auipc	ra,0xfffe
100020f2:	566080e7          	jalr	1382(ra) # 20000654 <flash_unlock>
        memcpy(&adv_tx_data_buf[4], MAC_ADDR, 6);
100020f6:	200007b7          	lui	a5,0x20000
100020fa:	0c078793          	addi	a5,a5,192 # 200000c0 <adv_tx_buf_ir>
100020fe:	c03e                	sw	a5,0(sp)
10002100:	1003f7b7          	lui	a5,0x1003f
10002104:	4398                	lw	a4,0(a5)
10002106:	4682                	lw	a3,0(sp)
10002108:	def8                	sw	a4,124(a3)
1000210a:	0047d783          	lhu	a5,4(a5) # 1003f004 <__etext+0x399dc>
	rf_private_2g4_init(&rf_cfg);          // 사설 2.4G 프로토콜 초기화
1000210e:	02868513          	addi	a0,a3,40
		memcpy(&adv_tx_bugger_buf[4], MAC_ADDR, 6);
10002112:	0ae6a223          	sw	a4,164(a3)
        memcpy(&adv_tx_data_buf[4], MAC_ADDR, 6);
10002116:	08f69023          	sh	a5,128(a3)
		memcpy(&adv_tx_bugger_buf[4], MAC_ADDR, 6);
1000211a:	0af69423          	sh	a5,168(a3)
		memcpy(&adv_tx_buf_ir[4], MAC_ADDR, 6);
1000211e:	c2d8                	sw	a4,4(a3)
10002120:	00f69423          	sh	a5,8(a3)
		memcpy(&adv_tx_sync_buf[4], MAC_ADDR, 6);
10002124:	0ce6a623          	sw	a4,204(a3)
10002128:	0cf69823          	sh	a5,208(a3)
	rf_private_2g4_init(&rf_cfg);          // 사설 2.4G 프로토콜 초기화
1000212c:	623020ef          	jal	10004f4e <rf_private_2g4_init>
	rf_2g4_set_tx_power(10);                   // 송신 출력을 10db 로 설정
10002130:	4529                	li	a0,10
10002132:	5cf020ef          	jal	10004f00 <rf_2g4_set_tx_power>
	rf_private_2g4_rx_data(rf_2g4_rx_data_buf,39,rf_cfg.channel);  // 수신 데이터 설정
10002136:	4782                	lw	a5,0(sp)
10002138:	20002537          	lui	a0,0x20002
1000213c:	02700593          	li	a1,39
10002140:	0287d603          	lhu	a2,40(a5)
10002144:	18050513          	addi	a0,a0,384 # 20002180 <rf_2g4_rx_data_buf>
10002148:	495020ef          	jal	10004ddc <rf_private_2g4_rx_data>
    s_scl_mask = (1UL << s_scl_pin);
1000214c:	200027b7          	lui	a5,0x20002
10002150:	8e478493          	addi	s1,a5,-1820 # 200018e4 <id_map>
10002154:	50048713          	addi	a4,s1,1280
10002158:	001006b7          	lui	a3,0x100
1000215c:	db54                	sw	a3,52(a4)
    s_sda_mask = (1UL << s_sda_pin);
1000215e:	000806b7          	lui	a3,0x80
10002162:	df14                	sw	a3,56(a4)
    scl_release_high();
10002164:	863fe0ef          	jal	100009c6 <scl_release_high>
    sda_release_high();
10002168:	869fe0ef          	jal	100009d0 <sda_release_high>
    delay_us(5);
1000216c:	4515                	li	a0,5
1000216e:	0ffff097          	auipc	ra,0xffff
10002172:	b30080e7          	jalr	-1232(ra) # 20000c9e <delay_us>
	gpadc_channel_Init(LS_CHANNEL);
10002176:	4511                	li	a0,4
10002178:	e43fe0ef          	jal	10000fba <gpadc_channel_Init>
    log_printf("IR Receiver Init\n");
1000217c:	10005537          	lui	a0,0x10005
10002180:	13c50513          	addi	a0,a0,316 # 1000513c <__ashrdi3+0x11a>
10002184:	a1eff0ef          	jal	100013a2 <log_printf>
    gpio_set_input(IR_RECEIVER_PIN, GPIO_MODE_IN_PULL_UP);
10002188:	4509                	li	a0,2
1000218a:	805fe0ef          	jal	1000098e <gpio_set_input.constprop.0>
}

void gpio_interrupt_config(uint32_t gpio_bits,GPIO_IT_TYPE_E int_type)
{

	GPIO_INTR->GPIO_IE |= gpio_bits;
1000218e:	40010737          	lui	a4,0x40010
10002192:	14070713          	addi	a4,a4,320 # 40010140 <__StackTop+0x2000c140>
10002196:	4314                	lw	a3,0(a4)
	
	*(uint32_t*)(GPIO_INTR_BASE + int_type) |= gpio_bits;
	
	NVIC_SetPriority(GPIO_IRQn, IRQ_HIGH_PRIORITY);
10002198:	02000513          	li	a0,32
	GPIO_INTR->GPIO_IE |= gpio_bits;
1000219c:	0026e693          	ori	a3,a3,2
100021a0:	c314                	sw	a3,0(a4)
	*(uint32_t*)(GPIO_INTR_BASE + int_type) |= gpio_bits;
100021a2:	40010737          	lui	a4,0x40010
100021a6:	1a070713          	addi	a4,a4,416 # 400101a0 <__StackTop+0x2000c1a0>
100021aa:	4314                	lw	a3,0(a4)
100021ac:	0026e693          	ori	a3,a3,2
100021b0:	c314                	sw	a3,0(a4)
	NVIC_SetPriority(GPIO_IRQn, IRQ_HIGH_PRIORITY);
100021b2:	bb1fe0ef          	jal	10000d62 <csi_vic_set_prio.constprop.0>
100021b6:	08144703          	lbu	a4,129(s0)
    ir_data_callback = callback;
100021ba:	58048693          	addi	a3,s1,1408
	timer_disable(pwm_cfg->pwm_CH);
100021be:	4511                	li	a0,4
100021c0:	00176713          	ori	a4,a4,1
100021c4:	08e400a3          	sb	a4,129(s0)
100021c8:	10000737          	lui	a4,0x10000
100021cc:	2fc70713          	addi	a4,a4,764 # 100002fc <ir_callback>
100021d0:	c698                	sw	a4,8(a3)
    ir_state = 0;
100021d2:	58048823          	sb	zero,1424(s1)
    ir_bits = 0;
100021d6:	580488a3          	sb	zero,1425(s1)
    ir_data = 0;
100021da:	5804aa23          	sw	zero,1428(s1)
    ir_last_time = 0;
100021de:	4e04ac23          	sw	zero,1272(s1)
    ir_last_cmd = 0;
100021e2:	58048c23          	sb	zero,1432(s1)
    ir_valid_cmd = 0; // 유효 명령 표시 리셋
100021e6:	58048ca3          	sb	zero,1433(s1)
	ir_rx_end_flag = 0;
100021ea:	58048d23          	sb	zero,1434(s1)
	ir_lead_callback = lead_callback;
100021ee:	10000737          	lui	a4,0x10000
	ir_rx_cmd = 0;
100021f2:	58048da3          	sb	zero,1435(s1)
	ir_lead_callback = lead_callback;
100021f6:	4c670713          	addi	a4,a4,1222 # 100004c6 <dev_radar_timer_stop>
	ir_repeat_flag = 0;
100021fa:	58048e23          	sb	zero,1436(s1)
	ir_lead_callback = lead_callback;
100021fe:	c6d8                	sw	a4,12(a3)
	pwm_init_struct.timer_loadcount = pwm_cfg->pwm_Cycle_CNT - pwm_cfg->pwm_Init_Duty_CNT -2;
10002200:	6705                	lui	a4,0x1
	ir_app_pending_cmd = 0;
10002202:	58048ea3          	sb	zero,1437(s1)
10002206:	bb670713          	addi	a4,a4,-1098 # bb6 <__STACK_SIZE+0x8b6>
	ir_app_pending_repeat_flag = 0;
1000220a:	58048f23          	sb	zero,1438(s1)
1000220e:	d63a                	sw	a4,44(sp)
	pwm_init_struct.timer_pwm_en = TIMER_PWM_ENABLE;
10002210:	4721                	li	a4,8
	ir_app_event_seq = 0;
10002212:	5a04a023          	sw	zero,1440(s1)
10002216:	02e11423          	sh	a4,40(sp)
	pwm_init_struct.timer_mode = TIMER_MODE_USER_DEFINED;
1000221a:	4709                	li	a4,2
1000221c:	02e10523          	sb	a4,42(sp)
	ir_app_consumed_seq = 0;
10002220:	5a04a223          	sw	zero,1444(s1)
	pwm_init_struct.timer_clk_divide = TIMER_CLK_DIVIDE_2;
10002224:	da02                	sw	zero,52(sp)
	pwm_init_struct.timer_clk = TIMER_CLK_SEL_XTAL24M;
10002226:	02011823          	sh	zero,48(sp)
	timer_disable(pwm_cfg->pwm_CH);
1000222a:	a86fe0ef          	jal	100004b0 <timer_disable>
	timer_param_init(pwm_cfg->pwm_CH,&pwm_init_struct);
1000222e:	102c                	addi	a1,sp,40
10002230:	4511                	li	a0,4
10002232:	aacfe0ef          	jal	100004de <timer_param_init>
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10002236:	40010737          	lui	a4,0x40010
1000223a:	02600693          	li	a3,38
1000223e:	20d70223          	sb	a3,516(a4) # 40010204 <__StackTop+0x2000c204>
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  |= (TIMER_INTR_DISABLE);
10002242:	41008737          	lui	a4,0x41008
10002246:	4f34                	lw	a3,88(a4)
10002248:	0046e693          	ori	a3,a3,4
1000224c:	cf34                	sw	a3,88(a4)
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  |= ENABLE ;
1000224e:	4f34                	lw	a3,88(a4)
10002250:	0016e693          	ori	a3,a3,1
10002254:	cf34                	sw	a3,88(a4)
	for(int i=0;i<300;i++)asm("nop");
10002256:	4701                	li	a4,0
10002258:	12c00693          	li	a3,300
1000225c:	0001                	nop
1000225e:	0705                	addi	a4,a4,1 # 41008001 <__StackTop+0x21004001>
10002260:	fed71ee3          	bne	a4,a3,1000225c <main+0x292>
	uint32_t tmpreg = *(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_cfg->pwm_CH)* 0x14);
10002264:	410086b7          	lui	a3,0x41008
10002268:	4eb8                	lw	a4,88(a3)
	log_printf("dev_light_init\n");
1000226a:	10005537          	lui	a0,0x10005
1000226e:	15050513          	addi	a0,a0,336 # 10005150 <__ashrdi3+0x12e>
	tmpreg |= TIMER_PWM0N100_ENABLE;
10002272:	01076713          	ori	a4,a4,16
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_cfg->pwm_CH)* 0x14) = tmpreg;
10002276:	ceb8                	sw	a4,88(a3)
10002278:	92aff0ef          	jal	100013a2 <log_printf>
	flash_read(FLASH_ADDR_BASE, (uint8_t *)&magic_word, sizeof(magic_word));
1000227c:	58048413          	addi	s0,s1,1408
10002280:	4611                	li	a2,4
10002282:	85a2                	mv	a1,s0
10002284:	1003c537          	lui	a0,0x1003c
10002288:	0fffe097          	auipc	ra,0xfffe
1000228c:	74a080e7          	jalr	1866(ra) # 200009d2 <flash_read>
	if (magic_word != PARAM_MAGIC_WORD)
10002290:	5804a683          	lw	a3,1408(s1)
10002294:	a5a5a737          	lui	a4,0xa5a5a
10002298:	5a570713          	addi	a4,a4,1445 # a5a5a5a5 <__StackTop+0x85a565a5>
1000229c:	64e68b63          	beq	a3,a4,100028f2 <main+0x928>
	app_param.mode = PARAM_SENSOR_MODE;
100022a0:	146406b7          	lui	a3,0x14640
100022a4:	10168693          	addi	a3,a3,257 # 14640101 <__etext+0x463aad9>
		magic_word = PARAM_MAGIC_WORD;
100022a8:	c018                	sw	a4,0(s0)
	app_param.mode = PARAM_SENSOR_MODE;
100022aa:	40048713          	addi	a4,s1,1024
100022ae:	c334                	sw	a3,64(a4)
	app_param.radar_sensitivity = PARAM_DETECTION_RANGE_SENSOR;
100022b0:	66a5                	lui	a3,0x9
100022b2:	8b868693          	addi	a3,a3,-1864 # 88b8 <feature.c.38f453e4+0x5c7>
100022b6:	c374                	sw	a3,68(a4)
	app_param.delay = PARAM_ON_TIMER_15S;						// V1.2 첫 부팅 유지시간 (HOLD_FIRST_BOOT)
100022b8:	6691                	lui	a3,0x4
100022ba:	a9868693          	addi	a3,a3,-1384 # 3a98 <__STACK_SIZE+0x3798>
100022be:	c734                	sw	a3,72(a4)
	app_param.dim_delay = (STANDBY_TIME_S < 0) ? 0xFFFFFFFF : (uint32_t)STANDBY_TIME_S * 1000;
100022c0:	56fd                	li	a3,-1
100022c2:	c774                	sw	a3,76(a4)
	app_param.light_threshold = LUX_FIRST_BOOT;
100022c4:	64ff06b7          	lui	a3,0x64ff0
100022c8:	cb34                	sw	a3,80(a4)
	app_param.fx_fade = FADE_DEFAULT_ON;
100022ca:	4705                	li	a4,1
100022cc:	44e49a23          	sh	a4,1108(s1)
	app_param.fx_pos = 0;
100022d0:	44048b23          	sb	zero,1110(s1)
	param_save();
100022d4:	ef5fe0ef          	jal	100011c8 <param_save>
}

/* ════════════════════════════════════ 초기화 / 주기 ════════════════════════════════════ */
void feat_init(void)
{
    hal_clock_time_run();
100022d8:	d9cfe0ef          	jal	10000874 <hal_clock_time_run>
    uint32_t keep_cur = F.cur;
100022dc:	40048413          	addi	s0,s1,1024
100022e0:	583c                	lw	a5,112(s0)
    memset(&F, 0, sizeof(F));
100022e2:	07400613          	li	a2,116
100022e6:	4581                	li	a1,0
100022e8:	47848513          	addi	a0,s1,1144
    uint32_t keep_cur = F.cur;
100022ec:	c23e                	sw	a5,4(sp)
    memset(&F, 0, sizeof(F));
100022ee:	523020ef          	jal	10005010 <memset>
    F.cur = F.tgt = keep_cur;
100022f2:	4792                	lw	a5,4(sp)
    F.next_pos = 1;
    F.last_det = NOW() - 0x40000000U;               /* 부팅 직후 LED 꺼짐 */
100022f4:	c00006b7          	lui	a3,0xc0000
    F.next_pos = 1;
100022f8:	4585                	li	a1,1
    F.cur = F.tgt = keep_cur;
100022fa:	d87c                	sw	a5,116(s0)
    F.last_det = NOW() - 0x40000000U;               /* 부팅 직후 LED 꺼짐 */
100022fc:	30048413          	addi	s0,s1,768
10002300:	4078                	lw	a4,68(s0)
    gpio_set_output(1UL << LED_GPIO, LED_ACTIVE_LOW ? GPIO_HIGH : GPIO_LOW);   /* 꺼짐으로 시작 */
10002302:	08000513          	li	a0,128
    F.next_pos = 1;
10002306:	48b48ea3          	sb	a1,1181(s1)
    F.last_det = NOW() - 0x40000000U;               /* 부팅 직후 LED 꺼짐 */
1000230a:	9736                	add	a4,a4,a3
1000230c:	48048693          	addi	a3,s1,1152
10002310:	d2d8                	sw	a4,36(a3)
    F.sens_applied = 0xFFFFFFFFU;
10002312:	577d                	li	a4,-1
10002314:	d2f8                	sw	a4,100(a3)
    gpio_set_output(1UL << LED_GPIO, LED_ACTIVE_LOW ? GPIO_HIGH : GPIO_LOW);   /* 꺼짐으로 시작 */
10002316:	944fe0ef          	jal	1000045a <gpio_set_output>
    led_init();
#if (USE_AT10 && AT10_OUT_GPIO >= 0)
    gpio_set_input(1UL << AT10_OUT_GPIO, GPIO_MODE_IN_PULL_UP);       /* AT10 감지 출력 (입력, 풀업) */
1000231a:	00040537          	lui	a0,0x40
    F.led_on = 0;
1000231e:	4a048623          	sb	zero,1196(s1)
    gpio_set_input(1UL << AT10_OUT_GPIO, GPIO_MODE_IN_PULL_UP);       /* AT10 감지 출력 (입력, 풀업) */
10002322:	e6cfe0ef          	jal	1000098e <gpio_set_input.constprop.0>
	dev_set_light_on_full();
10002326:	b58fe0ef          	jal	1000067e <dev_set_light_on_full>
	hal_clock_time_run();
1000232a:	d4afe0ef          	jal	10000874 <hal_clock_time_run>
	start_tick_time = hal_clock_get_system_tick();
1000232e:	4078                	lw	a4,68(s0)
10002330:	4781                	li	a5,0
10002332:	5ae4a423          	sw	a4,1448(s1)
	return app_param.on_duty;
10002336:	4534c703          	lbu	a4,1107(s1)
    uint32_t t = PCT2DUTY(param_get_on_duty());
1000233a:	c711                	beqz	a4,10002346 <main+0x37c>
1000233c:	46f9                	li	a3,30
1000233e:	02d70733          	mul	a4,a4,a3
10002342:	fff70793          	addi	a5,a4,-1
    duty_now(300);                                  /* 10 % 에서 시작 */
10002346:	12c00513          	li	a0,300
1000234a:	c23e                	sw	a5,4(sp)
1000234c:	acefe0ef          	jal	1000061a <duty_now>
    for (uint32_t i = 0; i < 100U; i++) {
10002350:	4792                	lw	a5,4(sp)
10002352:	4401                	li	s0,0
        duty_now(feat_fade_on() ? fade_step(F.cur, t) : t);
10002354:	4544c703          	lbu	a4,1108(s1)
10002358:	853e                	mv	a0,a5
1000235a:	cf09                	beqz	a4,10002374 <main+0x3aa>
1000235c:	4704a703          	lw	a4,1136(s1)
    if (c < t) return (t - c > FADE_UP_STEP)   ? c + FADE_UP_STEP   : t;
10002360:	5cf77963          	bgeu	a4,a5,10002932 <main+0x968>
10002364:	40e786b3          	sub	a3,a5,a4
10002368:	03c00613          	li	a2,60
1000236c:	00d67463          	bgeu	a2,a3,10002374 <main+0x3aa>
10002370:	00c70533          	add	a0,a4,a2
10002374:	c23e                	sw	a5,4(sp)
        duty_now(feat_fade_on() ? fade_step(F.cur, t) : t);
10002376:	aa4fe0ef          	jal	1000061a <duty_now>
        DELAY_MS(10);
1000237a:	4529                	li	a0,10
1000237c:	842fe0ef          	jal	100003be <clkcal_delayms>
    for (uint32_t i = 0; i < 100U; i++) {
10002380:	0405                	addi	s0,s0,1
10002382:	06400713          	li	a4,100
10002386:	4792                	lw	a5,4(sp)
10002388:	fce416e3          	bne	s0,a4,10002354 <main+0x38a>
	gpadc_channel_Init(RADAR_CHANNAL);
1000238c:	4505                	li	a0,1
1000238e:	c2dfe0ef          	jal	10000fba <gpadc_channel_Init>
	if_adc12b = gpadc_get_sample(RADAR_CHANNAL);
10002392:	4505                	li	a0,1
10002394:	e5afe0ef          	jal	100009ee <gpadc_get_sample>
10002398:	5aa49623          	sh	a0,1452(s1)
	DELAY_MS(10);
1000239c:	4529                	li	a0,10
1000239e:	820fe0ef          	jal	100003be <clkcal_delayms>
	  dev_sim_i2c_write_reg(0x00,0x00);   //리셋
100023a2:	4581                	li	a1,0
100023a4:	4501                	li	a0,0
100023a6:	30e9                	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
	  dev_sim_i2c_write_reg(0x00,0x01);   //
100023a8:	4585                	li	a1,1
100023aa:	4501                	li	a0,0
100023ac:	30d1                	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
	  dev_sim_i2c_write_reg(0x37,0x3f);   //bit5~0, 값이 클수록 송신 출력이 큼
100023ae:	03f00593          	li	a1,63
100023b2:	03700513          	li	a0,55
100023b6:	386d                	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
	  dev_sim_i2c_write_reg(0x55,0x14);   //bit7~0 = 0x0a, ADC 끔
100023b8:	45d1                	li	a1,20
100023ba:	05500513          	li	a0,85
100023be:	384d                	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
	  dev_sim_i2c_write_reg(0x61,0x65);   //bit7~0 = 0x46, tia 출력 끔
100023c0:	06500593          	li	a1,101
100023c4:	06100513          	li	a0,97
100023c8:	3065                	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
	  dev_sim_i2c_write_reg(0x68,0x55);   //bit7~0 = 0xaa, 아날로그 회로 끔
100023ca:	05500593          	li	a1,85
100023ce:	06800513          	li	a0,104
100023d2:	3879                	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x60,0x33);   //bit7~4 = 0000 - 1101, 3db/step, 값이 클수록 이득이 작음
100023d4:	03300593          	li	a1,51
100023d8:	06000513          	li	a0,96
100023dc:	3851                	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x69,0xbd);   //bit2~0 = 000 - 101, 6db/step, 값이 클수록 이득이 큼
100023de:	0bd00593          	li	a1,189
100023e2:	06900513          	li	a0,105
100023e6:	3069                	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x6c,0xD3);   //bit6 = 1, 동작 모드를 레지스터로 설정; bit6 = 0, 동작 모드를 burst_en pin 으로 설정;  광센서 레지스터 위치 중복
100023e8:	0d300593          	li	a1,211
100023ec:	06c00513          	li	a0,108
100023f0:	3041                	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x6d,0xff);   //bit3 = 1, 파라미터를 레지스터로 조정; bit3 = 0, 파라미터 고정
100023f2:	0ff00593          	li	a1,255
100023f6:	06d00513          	li	a0,109
100023fa:	389d                	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x6e,0xA0);   //bit5 = 1, 파라미터를 레지스터로 조정; bit5 = 0, 파라미터 고정
100023fc:	0a000593          	li	a1,160
10002400:	06e00513          	li	a0,110
10002404:	30b5                	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x67,0x2A);   //bit0 = 1, 주파수를 교정값으로 제어; bit0 = 0, 주파수를 레지스터로 제어;
10002406:	02a00593          	li	a1,42
1000240a:	06700513          	li	a0,103
1000240e:	308d                	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x63,0x08);   //0x63<3:0> = VCO<8:5> , 0x63<4> = VCO<1>
10002410:	45a1                	li	a1,8
10002412:	06300513          	li	a0,99
10002416:	38a9                	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x64,0x47);   //0x64<2:0> = VCO<4:2> 
10002418:	04700593          	li	a1,71
1000241c:	8522                	mv	a0,s0
1000241e:	3889                	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x62,0x98);   //0x63<7>   = VCO<0>
10002420:	09800593          	li	a1,152
10002424:	06200513          	li	a0,98
10002428:	849ff0ef          	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
		DELAY_MS(10);
1000242c:	4529                	li	a0,10
1000242e:	f91fd0ef          	jal	100003be <clkcal_delayms>
		dev_sim_i2c_write_reg(0x08, 0x03); // adc out, filter_en_dr=1, filter_en_reg=1
10002432:	458d                	li	a1,3
10002434:	4521                	li	a0,8
10002436:	83bff0ef          	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x09, 0x1d); // fifo_format=1(fifo_empty), fifo_auto_clr=0, fifo_en = 1
1000243a:	45f5                	li	a1,29
1000243c:	4525                	li	a0,9
1000243e:	833ff0ef          	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x00, 0x00);
10002442:	4581                	li	a1,0
10002444:	4501                	li	a0,0
10002446:	82bff0ef          	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x00, 0x01);	
1000244a:	4585                	li	a1,1
1000244c:	4501                	li	a0,0
1000244e:	823ff0ef          	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
		DELAY_MS(100);    //delayms(1000);//delay 100ms
10002452:	8522                	mv	a0,s0
10002454:	f6bfd0ef          	jal	100003be <clkcal_delayms>
		VCO = (unsigned char )(if_adc12b);
10002458:	5ac4c583          	lbu	a1,1452(s1)
		if(VCO < VCO_START)  VCO *= 3;
1000245c:	04600713          	li	a4,70
10002460:	00b76763          	bltu	a4,a1,1000246e <main+0x4a4>
10002464:	470d                	li	a4,3
10002466:	02e585b3          	mul	a1,a1,a4
1000246a:	0ff5f593          	zext.b	a1,a1
		VCO = VCO_START + (VCO % (VCO_END - VCO_START + 1));
1000246e:	05100713          	li	a4,81
10002472:	02e5f5b3          	remu	a1,a1,a4
		dev_sim_i2c_write_reg(0x67,0x28);	//주파수를 레지스터로 설정
10002476:	06700513          	li	a0,103
		VCO = VCO_START + (VCO % (VCO_END - VCO_START + 1));
1000247a:	04758413          	addi	s0,a1,71
		dev_sim_i2c_write_reg(0x67,0x28);	//주파수를 레지스터로 설정
1000247e:	02800593          	li	a1,40
10002482:	feeff0ef          	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
		R0c = 0x40 | ((VCO >> 3) & 0x07);	//주파수를 5870/10.980 이하로 제한
10002486:	00345593          	srli	a1,s0,0x3
		R0c |= ((VCO & 0x07) << 3);
1000248a:	00341713          	slli	a4,s0,0x3
1000248e:	03877713          	andi	a4,a4,56
10002492:	899d                	andi	a1,a1,7
10002494:	8dd9                	or	a1,a1,a4
		dev_sim_i2c_write_reg(0x63, R0c);
10002496:	0405e593          	ori	a1,a1,64
1000249a:	06300513          	li	a0,99
1000249e:	fd2ff0ef          	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
		R0b = 0x9C | (VCO >> 6);
100024a2:	00645593          	srli	a1,s0,0x6
		dev_sim_i2c_write_reg(0x64, R0b);	
100024a6:	09c5e593          	ori	a1,a1,156
100024aa:	06400513          	li	a0,100
100024ae:	fc2ff0ef          	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x08, 0x00); // IIR out,  filter_en_dr=1, filter_en_reg=1
100024b2:	4581                	li	a1,0
100024b4:	4521                	li	a0,8
100024b6:	fbaff0ef          	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x09, 0x04); // fifo_format=1(fifo_empty), fifo_auto_clr=0, fifo_en = 1
100024ba:	4591                	li	a1,4
100024bc:	4525                	li	a0,9
100024be:	fb2ff0ef          	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
    hal_clock_time_run();
100024c2:	bb2fe0ef          	jal	10000874 <hal_clock_time_run>
    for (uint32_t i = 0; i < sizeof(k_init) / 3U; i++)
100024c6:	10005737          	lui	a4,0x10005
100024ca:	30870793          	addi	a5,a4,776 # 10005308 <gpadc_batvoltoffset>
100024ce:	c43e                	sw	a5,8(sp)
100024d0:	27078413          	addi	s0,a5,624
    uint32_t f = 0;
100024d4:	4781                	li	a5,0
        if (!at10_wv(k_init[i][0], k_init[i][1])) f |= k_init[i][2];
100024d6:	00144583          	lbu	a1,1(s0)
100024da:	00044503          	lbu	a0,0(s0)
100024de:	c23e                	sw	a5,4(sp)
100024e0:	ffaff0ef          	jal	10001cda <at10_wv>
100024e4:	10005737          	lui	a4,0x10005
100024e8:	4792                	lw	a5,4(sp)
100024ea:	59370713          	addi	a4,a4,1427 # 10005593 <k_init.0+0x1b>
100024ee:	e501                	bnez	a0,100024f6 <main+0x52c>
100024f0:	00244683          	lbu	a3,2(s0)
100024f4:	8fd5                	or	a5,a5,a3
    for (uint32_t i = 0; i < sizeof(k_init) / 3U; i++)
100024f6:	040d                	addi	s0,s0,3
100024f8:	fc871fe3          	bne	a4,s0,100024d6 <main+0x50c>
    f |= at10_apply_thr(app_param.radar_sensitivity);
100024fc:	40048413          	addi	s0,s1,1024
10002500:	4068                	lw	a0,68(s0)
10002502:	c23e                	sw	a5,4(sp)
10002504:	823ff0ef          	jal	10001d26 <at10_apply_thr>
    F.sens_applied = app_param.radar_sensitivity;
10002508:	4074                	lw	a3,68(s0)
1000250a:	48048713          	addi	a4,s1,1152
    f |= at10_apply_thr(app_param.radar_sensitivity);
1000250e:	4792                	lw	a5,4(sp)
    F.sens_applied = app_param.radar_sensitivity;
10002510:	d374                	sw	a3,100(a4)
    F.ignore_until = NOW();
10002512:	3444a683          	lw	a3,836(s1)
    f |= at10_apply_thr(app_param.radar_sensitivity);
10002516:	00f565b3          	or	a1,a0,a5
    F.at10_fail = f;
1000251a:	d72c                	sw	a1,104(a4)
    F.ignore_until = NOW();
1000251c:	c374                	sw	a3,68(a4)
    if (f) log_printf("AT10 init fail:%x\n", f);
1000251e:	c599                	beqz	a1,1000252c <main+0x562>
10002520:	10005537          	lui	a0,0x10005
10002524:	16050513          	addi	a0,a0,352 # 10005160 <__ashrdi3+0x13e>
10002528:	e7bfe0ef          	jal	100013a2 <log_printf>
		dev_sim_i2c_write_reg(0x00,0x00);   //software reset
1000252c:	4581                	li	a1,0
1000252e:	4501                	li	a0,0
10002530:	f40ff0ef          	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
		dev_sim_i2c_write_reg(0x00,0x01);   //
10002534:	4585                	li	a1,1
10002536:	4501                	li	a0,0
10002538:	f38ff0ef          	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
    memset(radar_adc_list, 0, sizeof(radar_adc_list));
1000253c:	04000613          	li	a2,64
10002540:	4581                	li	a1,0
10002542:	5b048513          	addi	a0,s1,1456
    radar_fifo_wr_idx = 0;
10002546:	5a048723          	sb	zero,1454(s1)
    radar_fifo_rd_idx = 0;
1000254a:	5a0487a3          	sb	zero,1455(s1)
    memset(radar_adc_list, 0, sizeof(radar_adc_list));
1000254e:	2c3020ef          	jal	10005010 <memset>
    S->postShift = postShift;
10002552:	4785                	li	a5,1
10002554:	5ef48e23          	sb	a5,1532(s1)
    S->pCoeffs = pCoeffs;
10002558:	4782                	lw	a5,0(sp)
    memset(pState, 0, (4U * (uint32_t) numStages) * sizeof(long));
1000255a:	60048413          	addi	s0,s1,1536
    S->pCoeffs = pCoeffs;
1000255e:	58048693          	addi	a3,s1,1408
10002562:	0f078613          	addi	a2,a5,240
    S->numStages = numStages;
10002566:	470d                	li	a4,3
    S->pCoeffs = pCoeffs;
10002568:	deb0                	sw	a2,120(a3)
    memset(pState, 0, (4U * (uint32_t) numStages) * sizeof(long));
1000256a:	4581                	li	a1,0
1000256c:	03000613          	li	a2,48
10002570:	8522                	mv	a0,s0
    S->numStages = numStages;
10002572:	5ee48823          	sb	a4,1520(s1)
    memset(pState, 0, (4U * (uint32_t) numStages) * sizeof(long));
10002576:	29b020ef          	jal	10005010 <memset>
    S->pState = pState;
1000257a:	200027b7          	lui	a5,0x20002
1000257e:	e6478693          	addi	a3,a5,-412 # 20001e64 <magic_word>
    S->postShift = postShift;
10002582:	4785                	li	a5,1
10002584:	62f48e23          	sb	a5,1596(s1)
    S->pCoeffs = pCoeffs;
10002588:	4782                	lw	a5,0(sp)
    S->numStages = numStages;
1000258a:	470d                	li	a4,3
1000258c:	62e48823          	sb	a4,1584(s1)
    S->pCoeffs = pCoeffs;
10002590:	12c78713          	addi	a4,a5,300
10002594:	dc18                	sw	a4,56(s0)
    memset(pState, 0, (4U * (uint32_t) numStages) * sizeof(long));
10002596:	64048713          	addi	a4,s1,1600
1000259a:	853a                	mv	a0,a4
1000259c:	03000613          	li	a2,48
100025a0:	4581                	li	a1,0
    S->pState = pState;
100025a2:	dae0                	sw	s0,116(a3)
    memset(pState, 0, (4U * (uint32_t) numStages) * sizeof(long));
100025a4:	26d020ef          	jal	10005010 <memset>
	radar_adc_out_sum0 = 32000000;
100025a8:	01e85737          	lui	a4,0x1e85
100025ac:	80070713          	addi	a4,a4,-2048 # 1e84800 <__ROM_SIZE+0x1e44800>
100025b0:	d838                	sw	a4,112(s0)
	th_iir = app_param.radar_sensitivity;
100025b2:	4444a703          	lw	a4,1092(s1)
	sum1_num = 4;
100025b6:	4782                	lw	a5,0(sp)
    S->pState = pState;
100025b8:	d848                	sw	a0,52(s0)
	th_iir = app_param.radar_sensitivity;
100025ba:	50e4a823          	sw	a4,1296(s1)
	sum1_num = 4;
100025be:	4711                	li	a4,4
100025c0:	dbf8                	sw	a4,116(a5)
	radar_adc_out_sum = 0;
100025c2:	6604aa23          	sw	zero,1652(s1)
	for(uint8_t numx = 0; numx < 128;)
100025c6:	4401                	li	s0,0
		uint8_t gpadc_busy_flag = is_gpadc_ilde();
100025c8:	163020ef          	jal	10004f2a <is_gpadc_ilde>
		if (gpadc_busy_flag)
100025cc:	dd75                	beqz	a0,100025c8 <main+0x5fe>
			if_adc12b = gpadc_get_sample(RADAR_CHANNAL);
100025ce:	4505                	li	a0,1
100025d0:	c1efe0ef          	jal	100009ee <gpadc_get_sample>
			radar_adc_out_sum += if_adc12b;
100025d4:	6744a703          	lw	a4,1652(s1)
			if_adc12b = gpadc_get_sample(RADAR_CHANNAL);
100025d8:	5aa49623          	sh	a0,1452(s1)
			numx++;
100025dc:	0405                	addi	s0,s0,1
			radar_adc_out_sum += if_adc12b;
100025de:	972a                	add	a4,a4,a0
100025e0:	66e4aa23          	sw	a4,1652(s1)
			set_gpadc_idle();
100025e4:	157020ef          	jal	10004f3a <set_gpadc_idle>
			numx++;
100025e8:	0ff47413          	zext.b	s0,s0
	for(uint8_t numx = 0; numx < 128;)
100025ec:	08000713          	li	a4,128
100025f0:	fce41ce3          	bne	s0,a4,100025c8 <main+0x5fe>
	radar_adc_average = radar_adc_out_sum >> 7;	 									    //2^7=128
100025f4:	6744a703          	lw	a4,1652(s1)
	NVIC_SetPriority(timer_irq, IRQ_HIGH_PRIORITY);
100025f8:	02900513          	li	a0,41
    wdt_feed(WDT_TIME_MS);
}

void dev_wdt_init(void)
{
	WDT_DIS();
100025fc:	40000437          	lui	s0,0x40000
10002600:	831d                	srli	a4,a4,0x7
10002602:	66e4ac23          	sw	a4,1656(s1)
10002606:	f5cfe0ef          	jal	10000d62 <csi_vic_set_prio.constprop.0>
1000260a:	e08016b7          	lui	a3,0xe0801
1000260e:	0a56c703          	lbu	a4,165(a3) # e08010a5 <__StackTop+0xc07fd0a5>
	timer_disable(timer_x);
10002612:	4505                	li	a0,1
10002614:	00176713          	ori	a4,a4,1
10002618:	0ae682a3          	sb	a4,165(a3)
	timer_init_struct.timer_mode = TIMER_MODE_USER_DEFINED;  //Timer mode
1000261c:	4709                	li	a4,2
1000261e:	02e10523          	sb	a4,42(sp)
	timer_struct->timer_loadcount = period_cnt;
10002622:	6719                	lui	a4,0x6
10002624:	dc070713          	addi	a4,a4,-576 # 5dc0 <main.c.d282dbc9+0x3d>
10002628:	d63a                	sw	a4,44(sp)
	timer_struct->timer_clk_divide = TIMER_CLK_DIVIDE_2;
1000262a:	da02                	sw	zero,52(sp)
	timer_struct->timer_pwm_en = TIMER_PWM_DISABLE;
1000262c:	02011423          	sh	zero,40(sp)
	timer_struct->timer_clk = TIMER_CLK_SEL_XTAL24M;
10002630:	02011823          	sh	zero,48(sp)
	timer_disable(timer_x);
10002634:	e7dfd0ef          	jal	100004b0 <timer_disable>
	timer_param_init(timer_x,&timer_init_struct);
10002638:	102c                	addi	a1,sp,40
1000263a:	4505                	li	a0,1
1000263c:	ea3fd0ef          	jal	100004de <timer_param_init>
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  &= ~(TIMER_INTR_DISABLE);
10002640:	41008737          	lui	a4,0x41008
10002644:	4f54                	lw	a3,28(a4)
	log_printf("dev_radar_init\n");
10002646:	10005537          	lui	a0,0x10005
1000264a:	17450513          	addi	a0,a0,372 # 10005174 <__ashrdi3+0x152>
1000264e:	9aed                	andi	a3,a3,-5
10002650:	cf54                	sw	a3,28(a4)
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  |= ENABLE ;
10002652:	4f54                	lw	a3,28(a4)
10002654:	0016e693          	ori	a3,a3,1
10002658:	cf54                	sw	a3,28(a4)
1000265a:	d49fe0ef          	jal	100013a2 <log_printf>
	log_printf("event_init\n");
1000265e:	10005537          	lui	a0,0x10005
10002662:	18450513          	addi	a0,a0,388 # 10005184 <__ashrdi3+0x162>
	write_idx = 0;
10002666:	340484a3          	sb	zero,841(s1)
	read_idx = 0;
1000266a:	66048e23          	sb	zero,1660(s1)
	log_printf("event_init\n");
1000266e:	d35fe0ef          	jal	100013a2 <log_printf>
10002672:	10042223          	sw	zero,260(s0) # 40000104 <__StackTop+0x1fffc104>
void wdt_enble(FunctionalState state)
{
    if(state == ENABLE) {
        SYS_CTRL->WDT_CFG |= SYS_CTRL_WDT_CFG_WDT_EN_Msk;  ///< Enable WDT operation
    } else {
        SYS_CTRL->WDT_CFG &= ~SYS_CTRL_WDT_CFG_WDT_EN_Msk; ///< Stop WDT (safe mode)
10002676:	10444703          	lbu	a4,260(s0)
    SYS_CTRL->WDT_SET = wdt_period;  ///< Write to WDT_SET register:
1000267a:	57a1                	li	a5,-24
		.mode = WDT_RESET_MODE,	//mode: WDT_INT_MODE 인터럽트 모드로 설정
		.period_ms = WDT_TIME_MS		//period_ms: 타임아웃 2000 ms
	};
    // 전달한 설정 파라미터로 워치독 초기화
    wdt_init(&cfg);
	log_printf("dev_wdt_init\n");
1000267c:	10005537          	lui	a0,0x10005
        SYS_CTRL->WDT_CFG &= ~SYS_CTRL_WDT_CFG_WDT_EN_Msk; ///< Stop WDT (safe mode)
10002680:	0fe77713          	andi	a4,a4,254
10002684:	10e40223          	sb	a4,260(s0)
    SYS_CTRL->WDT_SET = wdt_period;  ///< Write to WDT_SET register:
10002688:	10f40023          	sb	a5,256(s0)
 * - ISR must feed WDT to prevent eventual reset
 */
void wdt_set_mode(ENUM_WDT_MODE mode)
{
    if(mode == WDT_RESET_MODE) {
        SYS_CTRL->WDT_CFG &= ~SYS_CTRL_WDT_CFG_WDT_INT_EN_Msk;  ///< Direct reset on timeout
1000268c:	10444703          	lbu	a4,260(s0)
10002690:	19050513          	addi	a0,a0,400 # 10005190 <__ashrdi3+0x16e>
10002694:	0fd77713          	andi	a4,a4,253
10002698:	10e40223          	sb	a4,260(s0)
        SYS_CTRL->WDT_CFG |= SYS_CTRL_WDT_CFG_WDT_EN_Msk;  ///< Enable WDT operation
1000269c:	10444703          	lbu	a4,260(s0)
100026a0:	00176713          	ori	a4,a4,1
100026a4:	10e40223          	sb	a4,260(s0)
100026a8:	cfbfe0ef          	jal	100013a2 <log_printf>
    SYS_CTRL->WDT_SET = wdt_period;  ///< Write to WDT_SET register:
100026ac:	57a1                	li	a5,-24
    feat_seq_start(SEQ_BOOT, 1);                    /* 첫 단계(10 % → 점등)는 feat_boot_fade_in 이 이미 함 */
100026ae:	4585                	li	a1,1
100026b0:	852e                	mv	a0,a1
100026b2:	10f40023          	sb	a5,256(s0)
100026b6:	8defe0ef          	jal	10000794 <feat_seq_start>
	app_init();
	
	uint8_t data1 = 0;
	dev_sim_i2c_read_reg(0x60, &data1);
100026ba:	02310593          	addi	a1,sp,35
100026be:	06000513          	li	a0,96
	uint8_t data1 = 0;
100026c2:	020101a3          	sb	zero,35(sp)
	dev_sim_i2c_read_reg(0x60, &data1);
100026c6:	ca6ff0ef          	jal	10001b6c <dev_sim_i2c_read_reg>
	log_printf("data1:%d\n", data1);
100026ca:	02314583          	lbu	a1,35(sp)
100026ce:	10005537          	lui	a0,0x10005
100026d2:	1a050513          	addi	a0,a0,416 # 100051a0 <__ashrdi3+0x17e>
100026d6:	ccdfe0ef          	jal	100013a2 <log_printf>
//	app_param.dim_delay = 100;
//	param_save();

	while (1)
	{
		hal_clock_time_run();  
100026da:	99afe0ef          	jal	10000874 <hal_clock_time_run>
	if (send_flag_ir_2g4 && hal_clock_time_exceed(tick_send_ir_2g4, random_count_ir * 1000))
100026de:	4644c703          	lbu	a4,1124(s1)
100026e2:	cb15                	beqz	a4,10002716 <main+0x74c>
100026e4:	46c4c603          	lbu	a2,1132(s1)
100026e8:	3e800713          	li	a4,1000
100026ec:	4684a503          	lw	a0,1128(s1)
100026f0:	02e60633          	mul	a2,a2,a4
100026f4:	4581                	li	a1,0
100026f6:	934fe0ef          	jal	1000082a <hal_clock_time_exceed>
100026fa:	cd11                	beqz	a0,10002716 <main+0x74c>
		if (send_times_ir_2g4++ > 20)
100026fc:	4654c703          	lbu	a4,1125(s1)
10002700:	4451                	li	s0,20
10002702:	00170693          	addi	a3,a4,1 # 41008001 <__StackTop+0x21004001>
10002706:	46d482a3          	sb	a3,1125(s1)
1000270a:	22e47d63          	bgeu	s0,a4,10002944 <main+0x97a>
			send_flag_ir_2g4 = 0;
1000270e:	46048223          	sb	zero,1124(s1)
			send_times_ir_2g4 = 0;
10002712:	460482a3          	sb	zero,1125(s1)
	if (is_sync)
10002716:	67d4c703          	lbu	a4,1661(s1)
1000271a:	14070163          	beqz	a4,1000285c <main+0x892>
		if (hal_clock_time_exceed(tick_sync, 10 * 1000 * 1000))
1000271e:	6804a503          	lw	a0,1664(s1)
10002722:	00989637          	lui	a2,0x989
10002726:	68060613          	addi	a2,a2,1664 # 989680 <__ROM_SIZE+0x949680>
1000272a:	4581                	li	a1,0
1000272c:	8fefe0ef          	jal	1000082a <hal_clock_time_exceed>
10002730:	0e050663          	beqz	a0,1000281c <main+0x852>
	if (param_get_group() == 0xFF) return;
10002734:	4524c683          	lbu	a3,1106(s1)
10002738:	0ff00713          	li	a4,255
1000273c:	0ae68f63          	beq	a3,a4,100027fa <main+0x830>
	uint32_t msg = (sync_code(k_sync_delay, COUNT_OF(k_sync_delay), param_get_delay()) << 28)
10002740:	47a2                	lw	a5,8(sp)
10002742:	4484a603          	lw	a2,1096(s1)
10002746:	45a5                	li	a1,9
10002748:	28c78513          	addi	a0,a5,652
1000274c:	b0dfd0ef          	jal	10000258 <sync_code>
		| (sync_code(k_sync_duty, COUNT_OF(k_sync_duty), param_get_duty()) << 24)
10002750:	47a2                	lw	a5,8(sp)
10002752:	4424c603          	lbu	a2,1090(s1)
	uint32_t msg = (sync_code(k_sync_delay, COUNT_OF(k_sync_delay), param_get_delay()) << 28)
10002756:	842a                	mv	s0,a0
		| (sync_code(k_sync_duty, COUNT_OF(k_sync_duty), param_get_duty()) << 24)
10002758:	4589                	li	a1,2
1000275a:	2b078513          	addi	a0,a5,688
1000275e:	afbfd0ef          	jal	10000258 <sync_code>
		| (sync_code(k_sync_dim, COUNT_OF(k_sync_dim), param_get_dim_duty()) << 20)
10002762:	47a2                	lw	a5,8(sp)
10002764:	4434c603          	lbu	a2,1091(s1)
		| (sync_code(k_sync_duty, COUNT_OF(k_sync_duty), param_get_duty()) << 24)
10002768:	0562                	slli	a0,a0,0x18
	uint32_t msg = (sync_code(k_sync_delay, COUNT_OF(k_sync_delay), param_get_delay()) << 28)
1000276a:	0472                	slli	s0,s0,0x1c
		| (sync_code(k_sync_duty, COUNT_OF(k_sync_duty), param_get_duty()) << 24)
1000276c:	8c49                	or	s0,s0,a0
		| (sync_code(k_sync_dim, COUNT_OF(k_sync_dim), param_get_dim_duty()) << 20)
1000276e:	4591                	li	a1,4
10002770:	2b878513          	addi	a0,a5,696
10002774:	ae5fd0ef          	jal	10000258 <sync_code>
		| (sync_code(k_sync_sens, COUNT_OF(k_sync_sens), param_get_radar_sensitivity()) << 16)
10002778:	47a2                	lw	a5,8(sp)
1000277a:	4444a603          	lw	a2,1092(s1)
		| (sync_code(k_sync_dim, COUNT_OF(k_sync_dim), param_get_dim_duty()) << 20)
1000277e:	0552                	slli	a0,a0,0x14
10002780:	8c49                	or	s0,s0,a0
		| (sync_code(k_sync_sens, COUNT_OF(k_sync_sens), param_get_radar_sensitivity()) << 16)
10002782:	459d                	li	a1,7
10002784:	2c878513          	addi	a0,a5,712
10002788:	ad1fd0ef          	jal	10000258 <sync_code>
1000278c:	01051793          	slli	a5,a0,0x10
10002790:	8c5d                	or	s0,s0,a5
		| (sync_code(k_sync_lux, COUNT_OF(k_sync_lux), param_get_light_threshold()) << 12);
10002792:	47a2                	lw	a5,8(sp)
10002794:	4504d603          	lhu	a2,1104(s1)
10002798:	4591                	li	a1,4
1000279a:	2e478513          	addi	a0,a5,740
1000279e:	abbfd0ef          	jal	10000258 <sync_code>
100027a2:	00c51793          	slli	a5,a0,0xc
	uint32_t msg = (sync_code(k_sync_delay, COUNT_OF(k_sync_delay), param_get_delay()) << 28)
100027a6:	8c5d                	or	s0,s0,a5
	uint8_t id = create_unique_id();
100027a8:	90dfd0ef          	jal	100000b4 <create_unique_id>
100027ac:	85aa                	mv	a1,a0
	add_data_id(EVENT_BLE_SYNC, id);
100027ae:	c22a                	sw	a0,4(sp)
100027b0:	4515                	li	a0,5
100027b2:	983fd0ef          	jal	10000134 <add_data_id>
	adv_tx_sync_buf[15] = param_get_group();
100027b6:	4782                	lw	a5,0(sp)
100027b8:	4524c703          	lbu	a4,1106(s1)
	adv_tx_sync_buf[16] = id;
100027bc:	4592                	lw	a1,4(sp)
	rf_private_2g4_tx_data(adv_tx_sync_buf,39, rf_cfg.channel);
100027be:	0287d603          	lhu	a2,40(a5)
	adv_tx_sync_buf[15] = param_get_group();
100027c2:	0ce78ba3          	sb	a4,215(a5)
	adv_tx_sync_buf[17] = EVENT_BLE_SYNC;
100027c6:	4715                	li	a4,5
100027c8:	0ce78ca3          	sb	a4,217(a5)
	adv_tx_sync_buf[18] = (data >> 24) & 0xFF;
100027cc:	01845713          	srli	a4,s0,0x18
	adv_tx_sync_buf[16] = id;
100027d0:	0cb78c23          	sb	a1,216(a5)
	adv_tx_sync_buf[18] = (data >> 24) & 0xFF;
100027d4:	0ce78d23          	sb	a4,218(a5)
	rf_private_2g4_tx_data(adv_tx_sync_buf,39, rf_cfg.channel);
100027d8:	02700593          	li	a1,39
	adv_tx_sync_buf[19] = (data >> 16) & 0xFF;
100027dc:	01045713          	srli	a4,s0,0x10
	rf_private_2g4_tx_data(adv_tx_sync_buf,39, rf_cfg.channel);
100027e0:	0c878513          	addi	a0,a5,200
	adv_tx_sync_buf[20] = (data >> 8) & 0xFF;
100027e4:	8021                	srli	s0,s0,0x8
	adv_tx_sync_buf[19] = (data >> 16) & 0xFF;
100027e6:	0ce78da3          	sb	a4,219(a5)
	adv_tx_sync_buf[20] = (data >> 8) & 0xFF;
100027ea:	0c878e23          	sb	s0,220(a5)
	adv_tx_sync_buf[21] = (data) & 0xFF;
100027ee:	0c078ea3          	sb	zero,221(a5)
	adv_tx_sync_buf[22] = 0;
100027f2:	0c078f23          	sb	zero,222(a5)
	rf_private_2g4_tx_data(adv_tx_sync_buf,39, rf_cfg.channel);
100027f6:	500020ef          	jal	10004cf6 <rf_private_2g4_tx_data>
100027fa:	3444a703          	lw	a4,836(s1)
			if (++sync_count >= 60)
100027fe:	03b00693          	li	a3,59
			tick_sync = hal_clock_get_system_tick();
10002802:	68e4a023          	sw	a4,1664(s1)
			tick_burst = tick_sync;
10002806:	68e4a223          	sw	a4,1668(s1)
			if (++sync_count >= 60)
1000280a:	6884c703          	lbu	a4,1672(s1)
1000280e:	0705                	addi	a4,a4,1
10002810:	0ff77713          	zext.b	a4,a4
10002814:	14e6ea63          	bltu	a3,a4,10002968 <main+0x99e>
10002818:	68e48423          	sb	a4,1672(s1)
		if ((sync_count % 10) && hal_clock_time_exceed(tick_burst, 20 * 1000))
1000281c:	6884c403          	lbu	s0,1672(s1)
10002820:	46a9                	li	a3,10
10002822:	02d476b3          	remu	a3,s0,a3
10002826:	ca9d                	beqz	a3,1000285c <main+0x892>
10002828:	6844a503          	lw	a0,1668(s1)
1000282c:	6615                	lui	a2,0x5
1000282e:	e2060613          	addi	a2,a2,-480 # 4e20 <__RAM_SIZE+0xe20>
10002832:	4581                	li	a1,0
10002834:	ff7fd0ef          	jal	1000082a <hal_clock_time_exceed>
10002838:	c115                	beqz	a0,1000285c <main+0x892>
1000283a:	4782                	lw	a5,0(sp)
			tick_burst = hal_clock_get_system_tick();
1000283c:	3444a703          	lw	a4,836(s1)
10002840:	02700593          	li	a1,39
10002844:	0287d603          	lhu	a2,40(a5)
10002848:	68e4a223          	sw	a4,1668(s1)
1000284c:	0c878513          	addi	a0,a5,200
			sync_count++;
10002850:	00140713          	addi	a4,s0,1
10002854:	68e48423          	sb	a4,1672(s1)
10002858:	49e020ef          	jal	10004cf6 <rf_private_2g4_tx_data>
	if ((send_flag_2g4 == 1) && !send_flag_ir_2g4 && hal_clock_time_exceed(tick_send_2g4, random_count * 1000))
1000285c:	6894c683          	lbu	a3,1673(s1)
10002860:	4705                	li	a4,1
10002862:	02e69e63          	bne	a3,a4,1000289e <main+0x8d4>
10002866:	4644c703          	lbu	a4,1124(s1)
1000286a:	eb15                	bnez	a4,1000289e <main+0x8d4>
1000286c:	68a4c603          	lbu	a2,1674(s1)
10002870:	3e800713          	li	a4,1000
10002874:	68c4a503          	lw	a0,1676(s1)
10002878:	02e60633          	mul	a2,a2,a4
1000287c:	4581                	li	a1,0
1000287e:	fadfd0ef          	jal	1000082a <hal_clock_time_exceed>
10002882:	cd11                	beqz	a0,1000289e <main+0x8d4>
		if (send_times_2g4++ > 15)
10002884:	6904c703          	lbu	a4,1680(s1)
10002888:	00170693          	addi	a3,a4,1
1000288c:	68d48823          	sb	a3,1680(s1)
10002890:	46bd                	li	a3,15
10002892:	0ee6f063          	bgeu	a3,a4,10002972 <main+0x9a8>
			send_flag_2g4 = 0;
10002896:	680484a3          	sb	zero,1673(s1)
			send_times_2g4 = 0;
1000289a:	68048823          	sb	zero,1680(s1)
 * @return 실행 상태, 1 = 처리할 이벤트 있음
 * @note 없음
 */
uint8_t event_available(void)
{
	return (write_idx != read_idx);
1000289e:	3494c303          	lbu	t1,841(s1)
100028a2:	67c4c503          	lbu	a0,1660(s1)
100028a6:	4581                	li	a1,0
100028a8:	20002737          	lui	a4,0x20002
100028ac:	8e470413          	addi	s0,a4,-1820 # 200018e4 <id_map>
	while (event_available())
100028b0:	0ea31663          	bne	t1,a0,1000299c <main+0x9d2>
100028b4:	c199                	beqz	a1,100028ba <main+0x8f0>
100028b6:	66648e23          	sb	t1,1660(s1)
100028ba:	3444a783          	lw	a5,836(s1)
	switch (light_status) {
100028be:	45c4a683          	lw	a3,1116(s1)
100028c2:	4611                	li	a2,4
100028c4:	c23e                	sw	a5,4(sp)
100028c6:	66d66763          	bltu	a2,a3,10002f34 <main+0xf6a>
100028ca:	10005637          	lui	a2,0x10005
100028ce:	2e060613          	addi	a2,a2,736 # 100052e0 <__ashrdi3+0x2be>
100028d2:	068a                	slli	a3,a3,0x2
100028d4:	96b2                	add	a3,a3,a2
100028d6:	4290                	lw	a2,0(a3)
100028d8:	4685                	li	a3,1
100028da:	8602                	jr	a2
	RESET_UART(uart_id);
100028dc:	5792                	lw	a5,36(sp)
100028de:	0785                	addi	a5,a5,1
100028e0:	d23e                	sw	a5,36(sp)
100028e2:	f20ff06f          	j	10002002 <main+0x38>
        return 24000000;
100028e6:	016e3737          	lui	a4,0x16e3
100028ea:	60070713          	addi	a4,a4,1536 # 16e3600 <__ROM_SIZE+0x16a3600>
100028ee:	f36ff06f          	j	10002024 <main+0x5a>
	flash_read(FLASH_ADDR_BASE + sizeof(magic_word), (uint8_t *)&app_param, PARAMS_SIZE);                  // Flash 에서 버퍼로 데이터 읽기
100028f2:	1003c537          	lui	a0,0x1003c
100028f6:	4661                	li	a2,24
100028f8:	44048593          	addi	a1,s1,1088
100028fc:	0511                	addi	a0,a0,4 # 1003c004 <__etext+0x369dc>
100028fe:	0fffe097          	auipc	ra,0xfffe
10002902:	0d4080e7          	jalr	212(ra) # 200009d2 <flash_read>
	if (app_param.fx_fade > 1)  app_param.fx_fade = FADE_DEFAULT_ON;
10002906:	4544c683          	lbu	a3,1108(s1)
1000290a:	4705                	li	a4,1
1000290c:	00d77463          	bgeu	a4,a3,10002914 <main+0x94a>
10002910:	44e48a23          	sb	a4,1108(s1)
	if (app_param.fx_chase > 1) app_param.fx_chase = 0;
10002914:	4554c683          	lbu	a3,1109(s1)
10002918:	4705                	li	a4,1
1000291a:	00d77463          	bgeu	a4,a3,10002922 <main+0x958>
1000291e:	44048aa3          	sb	zero,1109(s1)
	if (app_param.fx_pos > 31)  app_param.fx_pos = 0;
10002922:	4564c683          	lbu	a3,1110(s1)
10002926:	477d                	li	a4,31
10002928:	9ad778e3          	bgeu	a4,a3,100022d8 <main+0x30e>
1000292c:	44048b23          	sb	zero,1110(s1)
10002930:	b265                	j	100022d8 <main+0x30e>
    return            (c - t > FADE_DOWN_STEP) ? c - FADE_DOWN_STEP : t;
10002932:	40f706b3          	sub	a3,a4,a5
10002936:	02a00613          	li	a2,42
1000293a:	a2d67de3          	bgeu	a2,a3,10002374 <main+0x3aa>
1000293e:	fd670513          	addi	a0,a4,-42
10002942:	bc0d                	j	10002374 <main+0x3aa>
	rf_private_2g4_tx_data(adv_tx_buf_ir,39, rf_cfg.channel);
10002944:	4782                	lw	a5,0(sp)
10002946:	02700593          	li	a1,39
1000294a:	0287d603          	lhu	a2,40(a5)
1000294e:	853e                	mv	a0,a5
10002950:	3a6020ef          	jal	10004cf6 <rf_private_2g4_tx_data>
10002954:	3444a703          	lw	a4,836(s1)
			tick_send_ir_2g4 = hal_clock_get_system_tick();
10002958:	46e4a423          	sw	a4,1128(s1)
			random_count_ir = 10 + (tick_send_ir_2g4 % 20);
1000295c:	02877733          	remu	a4,a4,s0
10002960:	0729                	addi	a4,a4,10
10002962:	46e48623          	sb	a4,1132(s1)
10002966:	bb45                	j	10002716 <main+0x74c>
				sync_count = 0;
10002968:	68048423          	sb	zero,1672(s1)
				is_sync = 0;
1000296c:	66048ea3          	sb	zero,1661(s1)
10002970:	b575                	j	1000281c <main+0x852>
	rf_private_2g4_tx_data(adv_tx_data_buf,39, rf_cfg.channel);  // 데이터 송신
10002972:	4782                	lw	a5,0(sp)
10002974:	02700593          	li	a1,39
10002978:	0287d603          	lhu	a2,40(a5)
1000297c:	07878513          	addi	a0,a5,120
10002980:	376020ef          	jal	10004cf6 <rf_private_2g4_tx_data>
10002984:	3444a703          	lw	a4,836(s1)
			random_count = 10 + (tick_send_2g4 % 40);
10002988:	02800693          	li	a3,40
			tick_send_2g4 = hal_clock_get_system_tick();
1000298c:	68e4a623          	sw	a4,1676(s1)
			random_count = 10 + (tick_send_2g4 % 40);
10002990:	02d77733          	remu	a4,a4,a3
10002994:	0729                	addi	a4,a4,10
10002996:	68e48523          	sb	a4,1674(s1)
1000299a:	b711                	j	1000289e <main+0x8d4>
		*msg = event_queue[read_idx];
1000299c:	4631                	li	a2,12
1000299e:	02c50733          	mul	a4,a0,a2
100029a2:	c62a                	sw	a0,12(sp)
100029a4:	1028                	addi	a0,sp,40
100029a6:	ca1a                	sw	t1,20(sp)
100029a8:	9726                	add	a4,a4,s1
100029aa:	34c70593          	addi	a1,a4,844
100029ae:	c23a                	sw	a4,4(sp)
100029b0:	648020ef          	jal	10004ff8 <memcpy>
100029b4:	4712                	lw	a4,4(sp)
		switch(msg.type)
100029b6:	4291                	li	t0,4
100029b8:	4352                	lw	t1,20(sp)
100029ba:	35075683          	lhu	a3,848(a4)
100029be:	4585                	li	a1,1
100029c0:	0086d613          	srli	a2,a3,0x8
100029c4:	0ff6f693          	zext.b	a3,a3
100029c8:	06a2                	slli	a3,a3,0x8
100029ca:	00c6e7b3          	or	a5,a3,a2
100029ce:	c83e                	sw	a5,16(sp)
		read_idx = (read_idx + 1) % EVENT_QUEUE_MAX;
100029d0:	47b2                	lw	a5,12(sp)
100029d2:	4651                	li	a2,20
		*msg = event_queue[read_idx];
100029d4:	35072683          	lw	a3,848(a4)
		read_idx = (read_idx + 1) % EVENT_QUEUE_MAX;
100029d8:	00178513          	addi	a0,a5,1
100029dc:	02c56533          	rem	a0,a0,a2
100029e0:	34c74603          	lbu	a2,844(a4)
100029e4:	ecc2e2e3          	bltu	t0,a2,100028a8 <main+0x8de>
100029e8:	100055b7          	lui	a1,0x10005
100029ec:	060a                	slli	a2,a2,0x2
100029ee:	2f458593          	addi	a1,a1,756 # 100052f4 <__ashrdi3+0x2d2>
100029f2:	962e                	add	a2,a2,a1
100029f4:	4210                	lw	a2,0(a2)
100029f6:	8602                	jr	a2
			own_tick = hal_clock_get_system_tick();
100029f8:	3444a703          	lw	a4,836(s1)
100029fc:	66a48e23          	sb	a0,1660(s1)
			uint8_t relayed = ir_event_handle(msg.data, 1, 0);
10002a00:	4601                	li	a2,0
10002a02:	4585                	li	a1,1
10002a04:	8536                	mv	a0,a3
			own_tick = hal_clock_get_system_tick();
10002a06:	68e4ac23          	sw	a4,1688(s1)
    return app_param.group;
10002a0a:	4524c403          	lbu	s0,1106(s1)
			own_code = msg.data;
10002a0e:	68d4aa23          	sw	a3,1684(s1)
			uint8_t relayed = ir_event_handle(msg.data, 1, 0);
10002a12:	cb1fe0ef          	jal	100016c2 <ir_event_handle>
			if (param_get_group() != group)
10002a16:	4524c703          	lbu	a4,1106(s1)
10002a1a:	00870563          	beq	a4,s0,10002a24 <main+0xa5a>
				is_sync = 0;		// 그룹을 바꿨으면 새 그룹에 이전 설정을 밀어 넣지 않음
10002a1e:	66048ea3          	sb	zero,1661(s1)
10002a22:	bdb5                	j	1000289e <main+0x8d4>
			else if (relayed)
10002a24:	e6050de3          	beqz	a0,1000289e <main+0x8d4>
				logic_start_resend();
10002a28:	809fd0ef          	jal	10000230 <logic_start_resend>
				is_sync = 1;
10002a2c:	4705                	li	a4,1
10002a2e:	66e48ea3          	sb	a4,1661(s1)
				tick_sync = hal_clock_get_system_tick();
10002a32:	3444a703          	lw	a4,836(s1)
				sync_count = 0;
10002a36:	68048423          	sb	zero,1672(s1)
				tick_sync = hal_clock_get_system_tick();
10002a3a:	68e4a023          	sw	a4,1664(s1)
10002a3e:	b585                	j	1000289e <main+0x8d4>
		*msg = event_queue[read_idx];
10002a40:	4631                	li	a2,12
10002a42:	02c78633          	mul	a2,a5,a2
10002a46:	66a48e23          	sb	a0,1660(s1)
				if (msg.ev == EVENT_IR)
10002a4a:	4285                	li	t0,1
10002a4c:	9626                	add	a2,a2,s1
10002a4e:	35464783          	lbu	a5,852(a2)
10002a52:	35764703          	lbu	a4,855(a2)
10002a56:	35564303          	lbu	t1,853(a2)
10002a5a:	c23e                	sw	a5,4(sp)
10002a5c:	ca3a                	sw	a4,20(sp)
10002a5e:	35664783          	lbu	a5,854(a2)
10002a62:	0ff00613          	li	a2,255
10002a66:	14531463          	bne	t1,t0,10002bae <main+0xbe4>
	if (group == 0xff || is_data_id_exist(EVENT_IR, id))
10002a6a:	4712                	lw	a4,4(sp)
10002a6c:	ce36                	sw	a3,28(sp)
10002a6e:	e2c708e3          	beq	a4,a2,1000289e <main+0x8d4>
    return (id_map[id] & DEDUP_BIT(ev)) ? 1 : 0;
10002a72:	00f48633          	add	a2,s1,a5
10002a76:	00064603          	lbu	a2,0(a2)
	if (group == 0xff || is_data_id_exist(EVENT_IR, id))
10002a7a:	8a09                	andi	a2,a2,2
10002a7c:	e20611e3          	bnez	a2,1000289e <main+0x8d4>
	add_data_id(EVENT_IR, id);
10002a80:	85be                	mv	a1,a5
10002a82:	851a                	mv	a0,t1
10002a84:	cc3e                	sw	a5,24(sp)
10002a86:	c61a                	sw	t1,12(sp)
10002a88:	eacfd0ef          	jal	10000134 <add_data_id>
	adv_tx_buf_ir[15] = group;
10002a8c:	4782                	lw	a5,0(sp)
10002a8e:	4712                	lw	a4,4(sp)
	adv_tx_buf_ir[18] = (ircode >> 24) & 0xFF;
10002a90:	46f2                	lw	a3,28(sp)
	adv_tx_buf_ir[17] = EVENT_IR;
10002a92:	4332                	lw	t1,12(sp)
	adv_tx_buf_ir[15] = group;
10002a94:	00e787a3          	sb	a4,15(a5)
	adv_tx_buf_ir[16] = id;
10002a98:	873e                	mv	a4,a5
10002a9a:	47e2                	lw	a5,24(sp)
	adv_tx_buf_ir[17] = EVENT_IR;
10002a9c:	006708a3          	sb	t1,17(a4)
	rf_private_2g4_tx_data(adv_tx_buf_ir,39, rf_cfg.channel);
10002aa0:	02700593          	li	a1,39
	adv_tx_buf_ir[16] = id;
10002aa4:	00f70823          	sb	a5,16(a4)
	adv_tx_buf_ir[18] = (ircode >> 24) & 0xFF;
10002aa8:	0186d793          	srli	a5,a3,0x18
10002aac:	cc3e                	sw	a5,24(sp)
10002aae:	87ba                	mv	a5,a4
10002ab0:	0186d713          	srli	a4,a3,0x18
10002ab4:	00e78923          	sb	a4,18(a5)
	adv_tx_buf_ir[19] = (ircode >> 16) & 0xFF;
10002ab8:	0106d793          	srli	a5,a3,0x10
10002abc:	c63e                	sw	a5,12(sp)
10002abe:	4732                	lw	a4,12(sp)
10002ac0:	4782                	lw	a5,0(sp)
10002ac2:	00e789a3          	sb	a4,19(a5)
	adv_tx_buf_ir[20] = (ircode >> 8) & 0xFF;
10002ac6:	4742                	lw	a4,16(sp)
	rf_private_2g4_tx_data(adv_tx_buf_ir,39, rf_cfg.channel);
10002ac8:	0287d603          	lhu	a2,40(a5)
10002acc:	853e                	mv	a0,a5
	adv_tx_buf_ir[20] = (ircode >> 8) & 0xFF;
10002ace:	00e79a23          	sh	a4,20(a5)
	adv_tx_buf_ir[22] = press_status;
10002ad2:	4752                	lw	a4,20(sp)
10002ad4:	00e78b23          	sb	a4,22(a5)
	rf_private_2g4_tx_data(adv_tx_buf_ir,39, rf_cfg.channel);
10002ad8:	21e020ef          	jal	10004cf6 <rf_private_2g4_tx_data>
						logic_start_resend();
10002adc:	f54fd0ef          	jal	10000230 <logic_start_resend>
						if (msg.group == param_get_group() && !is_own_echo(msg.data))
10002ae0:	4524c603          	lbu	a2,1106(s1)
10002ae4:	4792                	lw	a5,4(sp)
10002ae6:	46f2                	lw	a3,28(sp)
10002ae8:	daf61be3          	bne	a2,a5,1000289e <main+0x8d4>
	uint8_t pending = (!myPressStatus.is_send && myPressStatus.ir_code != 0);
10002aec:	4f54c603          	lbu	a2,1269(s1)
10002af0:	4301                	li	t1,0
10002af2:	e609                	bnez	a2,10002afc <main+0xb32>
10002af4:	4f04a303          	lw	t1,1264(s1)
10002af8:	00603333          	snez	t1,t1
	uint8_t recent = (own_code != 0 && !hal_clock_time_exceed(own_tick, OWN_ECHO_US));
10002afc:	6944a783          	lw	a5,1684(s1)
10002b00:	4501                	li	a0,0
10002b02:	c785                	beqz	a5,10002b2a <main+0xb60>
10002b04:	6984a503          	lw	a0,1688(s1)
10002b08:	000f4637          	lui	a2,0xf4
10002b0c:	24060613          	addi	a2,a2,576 # f4240 <__ROM_SIZE+0xb4240>
10002b10:	4581                	li	a1,0
10002b12:	ce36                	sw	a3,28(sp)
10002b14:	c81a                	sw	t1,16(sp)
10002b16:	c23e                	sw	a5,4(sp)
10002b18:	d13fd0ef          	jal	1000082a <hal_clock_time_exceed>
10002b1c:	46f2                	lw	a3,28(sp)
10002b1e:	4342                	lw	t1,16(sp)
10002b20:	4792                	lw	a5,4(sp)
10002b22:	00154513          	xori	a0,a0,1
10002b26:	0ff57513          	zext.b	a0,a0
	if ((code >> 24) == CMD_CUSTOM)
10002b2a:	4762                	lw	a4,24(sp)
10002b2c:	05c00613          	li	a2,92
10002b30:	06c71363          	bne	a4,a2,10002b96 <main+0xbcc>
		uint32_t sub = (code >> 16) & 0xFFU, key;
10002b34:	4732                	lw	a4,12(sp)
10002b36:	4611                	li	a2,4
10002b38:	0ff77593          	zext.b	a1,a4
		if (sub == SUB_LEARN || sub == SUB_BR_UP) key = 0x03U;
10002b3c:	04c58b63          	beq	a1,a2,10002b92 <main+0xbc8>
10002b40:	02b66663          	bltu	a2,a1,10002b6c <main+0xba2>
10002b44:	4605                	li	a2,1
10002b46:	04c58663          	beq	a1,a2,10002b92 <main+0xbc8>
10002b4a:	4289                	li	t0,2
		uint32_t sub = (code >> 16) & 0xFFU, key;
10002b4c:	461d                	li	a2,7
10002b4e:	02558363          	beq	a1,t0,10002b74 <main+0xbaa>
							if (!((msg.data >> 24) == CMD_CUSTOM && ((msg.data >> 16) & 0xFFU) == SUB_CLAIM))
10002b52:	00ff0637          	lui	a2,0xff0
10002b56:	8e75                	and	a2,a2,a3
10002b58:	000305b7          	lui	a1,0x30
10002b5c:	04b61663          	bne	a2,a1,10002ba8 <main+0xbde>
							ir_event_handle(msg.data, 0, msg.press);
10002b60:	4652                	lw	a2,20(sp)
10002b62:	4581                	li	a1,0
10002b64:	8536                	mv	a0,a3
10002b66:	b5dfe0ef          	jal	100016c2 <ir_event_handle>
10002b6a:	bb15                	j	1000289e <main+0x8d4>
10002b6c:	4615                	li	a2,5
10002b6e:	fec592e3          	bne	a1,a2,10002b52 <main+0xb88>
		uint32_t sub = (code >> 16) & 0xFFU, key;
10002b72:	461d                	li	a2,7
		return (pending && ((~(myPressStatus.ir_code >> 24)) & 0xFFU) == key) ||
10002b74:	00030863          	beqz	t1,10002b84 <main+0xbba>
10002b78:	4f344583          	lbu	a1,1267(s0)
10002b7c:	0ff5c593          	xori	a1,a1,255
10002b80:	d0c58fe3          	beq	a1,a2,1000289e <main+0x8d4>
10002b84:	d579                	beqz	a0,10002b52 <main+0xb88>
		       (recent && ((~(own_code >> 24)) & 0xFFU) == key);
10002b86:	83e1                	srli	a5,a5,0x18
10002b88:	0ff7c793          	xori	a5,a5,255
10002b8c:	fcf613e3          	bne	a2,a5,10002b52 <main+0xb88>
10002b90:	b339                	j	1000289e <main+0x8d4>
		uint32_t sub = (code >> 16) & 0xFFU, key;
10002b92:	460d                	li	a2,3
10002b94:	b7c5                	j	10002b74 <main+0xbaa>
	return (pending && myPressStatus.ir_code == code) || (recent && own_code == code);
10002b96:	00030663          	beqz	t1,10002ba2 <main+0xbd8>
10002b9a:	4f042603          	lw	a2,1264(s0)
10002b9e:	d0d600e3          	beq	a2,a3,1000289e <main+0x8d4>
10002ba2:	c119                	beqz	a0,10002ba8 <main+0xbde>
10002ba4:	ced78de3          	beq	a5,a3,1000289e <main+0x8d4>
								is_sync = 0;	// 더 새 명령이 다른 램프에서 옴 → 내 동기화는 중단
10002ba8:	66040ea3          	sb	zero,1661(s0)
10002bac:	bf55                	j	10002b60 <main+0xb96>
	if (group == 0xff || is_data_id_exist(ev, id))
10002bae:	4712                	lw	a4,4(sp)
10002bb0:	cc36                	sw	a3,24(sp)
10002bb2:	cec706e3          	beq	a4,a2,1000289e <main+0x8d4>
    return (id_map[id] & DEDUP_BIT(ev)) ? 1 : 0;
10002bb6:	00f485b3          	add	a1,s1,a5
10002bba:	0005c583          	lbu	a1,0(a1) # 30000 <hal_clock.c.df309dfa+0x180e4>
10002bbe:	00737613          	andi	a2,t1,7
10002bc2:	00c29633          	sll	a2,t0,a2
	if (group == 0xff || is_data_id_exist(ev, id))
10002bc6:	8e6d                	and	a2,a2,a1
10002bc8:	cc061be3          	bnez	a2,1000289e <main+0x8d4>
	add_data_id(ev, id);
10002bcc:	85be                	mv	a1,a5
10002bce:	851a                	mv	a0,t1
10002bd0:	ca3e                	sw	a5,20(sp)
10002bd2:	c61a                	sw	t1,12(sp)
10002bd4:	d60fd0ef          	jal	10000134 <add_data_id>
	adv_tx_data_buf[15] = group;
10002bd8:	4782                	lw	a5,0(sp)
10002bda:	4712                	lw	a4,4(sp)
	adv_tx_data_buf[18] = (payload >> 24) & 0xFF;
10002bdc:	46e2                	lw	a3,24(sp)
	adv_tx_data_buf[17] = ev;
10002bde:	4332                	lw	t1,12(sp)
	adv_tx_data_buf[15] = group;
10002be0:	08e783a3          	sb	a4,135(a5)
	adv_tx_data_buf[16] = id;
10002be4:	873e                	mv	a4,a5
10002be6:	47d2                	lw	a5,20(sp)
	adv_tx_data_buf[17] = ev;
10002be8:	086704a3          	sb	t1,137(a4)
	adv_tx_data_buf[19] = (payload >> 16) & 0xFF;
10002bec:	0106d393          	srli	t2,a3,0x10
	adv_tx_data_buf[16] = id;
10002bf0:	08f70423          	sb	a5,136(a4)
	adv_tx_data_buf[18] = (payload >> 24) & 0xFF;
10002bf4:	0186d793          	srli	a5,a3,0x18
10002bf8:	cc3e                	sw	a5,24(sp)
10002bfa:	87ba                	mv	a5,a4
10002bfc:	0186d713          	srli	a4,a3,0x18
10002c00:	08e78523          	sb	a4,138(a5)
	rf_private_2g4_tx_data(adv_tx_data_buf,39, rf_cfg.channel);  // 데이터 송신
10002c04:	0287d603          	lhu	a2,40(a5)
	adv_tx_data_buf[20] = (payload >> 8) & 0xFF;
10002c08:	4742                	lw	a4,16(sp)
	rf_private_2g4_tx_data(adv_tx_data_buf,39, rf_cfg.channel);  // 데이터 송신
10002c0a:	02700593          	li	a1,39
10002c0e:	07878513          	addi	a0,a5,120
	adv_tx_data_buf[17] = ev;
10002c12:	ce1a                	sw	t1,28(sp)
	adv_tx_data_buf[19] = (payload >> 16) & 0xFF;
10002c14:	ca36                	sw	a3,20(sp)
10002c16:	087785a3          	sb	t2,139(a5)
10002c1a:	c61e                	sw	t2,12(sp)
	adv_tx_data_buf[20] = (payload >> 8) & 0xFF;
10002c1c:	08e79623          	sh	a4,140(a5)
	adv_tx_data_buf[22] = 0;
10002c20:	08078723          	sb	zero,142(a5)
	rf_private_2g4_tx_data(adv_tx_data_buf,39, rf_cfg.channel);  // 데이터 송신
10002c24:	0d2020ef          	jal	10004cf6 <rf_private_2g4_tx_data>
					if (event)
10002c28:	4372                	lw	t1,28(sp)
10002c2a:	c6030ae3          	beqz	t1,1000289e <main+0x8d4>
10002c2e:	3444a603          	lw	a2,836(s1)
						random_count = 10 + (tick_send_2g4 % 40);
10002c32:	02800593          	li	a1,40
						if (msg.group == param_get_group())
10002c36:	4792                	lw	a5,4(sp)
						random_count = 10 + (tick_send_2g4 % 40);
10002c38:	02b675b3          	remu	a1,a2,a1
						send_flag_2g4 = 1;
10002c3c:	4285                	li	t0,1
10002c3e:	685484a3          	sb	t0,1673(s1)
						send_times_2g4 = 0;
10002c42:	68048823          	sb	zero,1680(s1)
						tick_send_2g4 = hal_clock_get_system_tick();
10002c46:	68c4a623          	sw	a2,1676(s1)
						if (msg.group == param_get_group())
10002c4a:	43b2                	lw	t2,12(sp)
10002c4c:	46d2                	lw	a3,20(sp)
						random_count = 10 + (tick_send_2g4 % 40);
10002c4e:	05a9                	addi	a1,a1,10
10002c50:	68b48523          	sb	a1,1674(s1)
						if (msg.group == param_get_group())
10002c54:	4524c583          	lbu	a1,1106(s1)
10002c58:	c4f593e3          	bne	a1,a5,1000289e <main+0x8d4>
							if (event == EVENT_RADAR)	//점등 조건을 만족하는지
10002c5c:	4589                	li	a1,2
10002c5e:	08b31763          	bne	t1,a1,10002cec <main+0xd22>
10002c62:	c836                	sw	a3,16(sp)
10002c64:	c632                	sw	a2,12(sp)
10002c66:	c21e                	sw	t2,4(sp)
								if (radar_event_condition())
10002c68:	d88fd0ef          	jal	100001f0 <radar_event_condition>
10002c6c:	4392                	lw	t2,4(sp)
10002c6e:	4632                	lw	a2,12(sp)
10002c70:	46c2                	lw	a3,16(sp)
10002c72:	c20506e3          	beqz	a0,1000289e <main+0x8d4>
    if (mark == WAVE_MARK && (data & 0xFFFFU) == ((chk << 8) | chk)) {
10002c76:	47e2                	lw	a5,24(sp)
10002c78:	0c500593          	li	a1,197
10002c7c:	06b79563          	bne	a5,a1,10002ce6 <main+0xd1c>
    uint32_t mark = data >> 24, org = (data >> 16) & 0xFFU, chk = (org ^ 0x3CU) & 0xFFU;
10002c80:	0ff3f513          	zext.b	a0,t2
10002c84:	03c54593          	xori	a1,a0,60
    if (mark == WAVE_MARK && (data & 0xFFFFU) == ((chk << 8) | chk)) {
10002c88:	10100313          	li	t1,257
10002c8c:	026585b3          	mul	a1,a1,t1
10002c90:	06c2                	slli	a3,a3,0x10
10002c92:	82c1                	srli	a3,a3,0x10
10002c94:	04b69963          	bne	a3,a1,10002ce6 <main+0xd1c>
    return CHASE_FEATURE && param_get_fx_chase() && param_get_fx_pos() != 0;
10002c98:	4554c683          	lbu	a3,1109(s1)
10002c9c:	c6a9                	beqz	a3,10002ce6 <main+0xd1c>
	return app_param.fx_pos;
10002c9e:	45644683          	lbu	a3,1110(s0)
10002ca2:	c2b1                	beqz	a3,10002ce6 <main+0xd1c>
        if (feat_chase_active() && org != 0U) {
10002ca4:	c129                	beqz	a0,10002ce6 <main+0xd1c>
            uint32_t me = param_get_fx_pos(), k = org > me ? org - me : me - org;
10002ca6:	02a6fa63          	bgeu	a3,a0,10002cda <main+0xd10>
10002caa:	40d506b3          	sub	a3,a0,a3
                uint32_t due = NOW() + MS2US(delay);
10002cae:	000495b7          	lui	a1,0x49
10002cb2:	3e058593          	addi	a1,a1,992 # 493e0 <__ROM_SIZE+0x93e0>
10002cb6:	02b686b3          	mul	a3,a3,a1
10002cba:	96b2                	add	a3,a3,a2
                if (!F.on_pending || (int32_t)(due - F.on_due) < 0) { F.on_due = due; F.on_pending = 1; }
10002cbc:	49f44603          	lbu	a2,1183(s0)
10002cc0:	c619                	beqz	a2,10002cce <main+0xd04>
10002cc2:	4a842603          	lw	a2,1192(s0)
10002cc6:	40c68633          	sub	a2,a3,a2
10002cca:	bc065ae3          	bgez	a2,1000289e <main+0x8d4>
10002cce:	4ad42423          	sw	a3,1192(s0)
10002cd2:	4685                	li	a3,1
10002cd4:	48d40fa3          	sb	a3,1183(s0)
10002cd8:	b6d9                	j	1000289e <main+0x8d4>
            uint32_t me = param_get_fx_pos(), k = org > me ? org - me : me - org;
10002cda:	8e89                	sub	a3,a3,a0
            uint32_t delay = k * CFG_STEP_MS;
10002cdc:	12c00593          	li	a1,300
10002ce0:	02b685b3          	mul	a1,a3,a1
            if (delay > 0) {
10002ce4:	f5e9                	bnez	a1,10002cae <main+0xce4>
					radar_light_on();
10002ce6:	925fe0ef          	jal	1000160a <radar_light_on>
10002cea:	be55                	j	1000289e <main+0x8d4>
							else if (event == EVENT_BLE_SYNC && !is_sync)	// 내가 동기화 중이면 남의 값은 안 받음
10002cec:	4615                	li	a2,5
10002cee:	bac318e3          	bne	t1,a2,1000289e <main+0x8d4>
10002cf2:	67d4c603          	lbu	a2,1661(s1)
10002cf6:	ba0614e3          	bnez	a2,1000289e <main+0x8d4>
	params before = app_param;
10002cfa:	4424c783          	lbu	a5,1090(s1)
10002cfe:	4484a703          	lw	a4,1096(s1)
	c = message >> 28;
10002d02:	01c6d593          	srli	a1,a3,0x1c
	params before = app_param;
10002d06:	c63e                	sw	a5,12(sp)
10002d08:	4434c783          	lbu	a5,1091(s1)
	if (c >= 1U && c <= COUNT_OF(k_sync_delay)) param_set_delay(k_sync_delay[c - 1U], 0);
10002d0c:	15fd                	addi	a1,a1,-1
10002d0e:	4521                	li	a0,8
	params before = app_param;
10002d10:	c83e                	sw	a5,16(sp)
10002d12:	4444a783          	lw	a5,1092(s1)
10002d16:	863a                	mv	a2,a4
10002d18:	ca3e                	sw	a5,20(sp)
10002d1a:	4504d783          	lhu	a5,1104(s1)
	if (c >= 1U && c <= COUNT_OF(k_sync_delay)) param_set_delay(k_sync_delay[c - 1U], 0);
10002d1e:	00b56963          	bltu	a0,a1,10002d30 <main+0xd66>
10002d22:	4622                	lw	a2,8(sp)
10002d24:	058a                	slli	a1,a1,0x2
10002d26:	95b2                	add	a1,a1,a2
10002d28:	28c5a603          	lw	a2,652(a1)
    app_param.delay = val;
10002d2c:	44c4a423          	sw	a2,1096(s1)
	c = (message >> 24) & 0xFU;
10002d30:	45e2                	lw	a1,24(sp)
10002d32:	4332                	lw	t1,12(sp)
	if (c >= 1U && c <= COUNT_OF(k_sync_duty)) param_set_duty((uint8_t)k_sync_duty[c - 1U], 0);
10002d34:	4505                	li	a0,1
	c = (message >> 24) & 0xFU;
10002d36:	89bd                	andi	a1,a1,15
	if (c >= 1U && c <= COUNT_OF(k_sync_duty)) param_set_duty((uint8_t)k_sync_duty[c - 1U], 0);
10002d38:	15fd                	addi	a1,a1,-1
10002d3a:	c21a                	sw	t1,4(sp)
10002d3c:	00b56f63          	bltu	a0,a1,10002d5a <main+0xd90>
10002d40:	4522                	lw	a0,8(sp)
10002d42:	058a                	slli	a1,a1,0x2
10002d44:	95aa                	add	a1,a1,a0
10002d46:	2b05c583          	lbu	a1,688(a1)
10002d4a:	c22e                	sw	a1,4(sp)
    if(val > 100) return;
10002d4c:	4512                	lw	a0,4(sp)
10002d4e:	06400593          	li	a1,100
10002d52:	08a5e863          	bltu	a1,a0,10002de2 <main+0xe18>
    app_param.duty = val;
10002d56:	44a40123          	sb	a0,1090(s0)
	c = (message >> 20) & 0xFU;
10002d5a:	0146d513          	srli	a0,a3,0x14
10002d5e:	893d                	andi	a0,a0,15
	if (c >= 1U && c <= COUNT_OF(k_sync_dim)) param_set_dim_duty((uint8_t)k_sync_dim[c - 1U], 0);
10002d60:	157d                	addi	a0,a0,-1
10002d62:	430d                	li	t1,3
10002d64:	45c2                	lw	a1,16(sp)
10002d66:	00a36d63          	bltu	t1,a0,10002d80 <main+0xdb6>
10002d6a:	45a2                	lw	a1,8(sp)
10002d6c:	050a                	slli	a0,a0,0x2
10002d6e:	952e                	add	a0,a0,a1
10002d70:	2b854583          	lbu	a1,696(a0)
    if(val > 100) return;
10002d74:	06400513          	li	a0,100
10002d78:	06b56863          	bltu	a0,a1,10002de8 <main+0xe1e>
    app_param.dim_duty = val;
10002d7c:	44b401a3          	sb	a1,1091(s0)
	c = (message >> 16) & 0xFU;
10002d80:	00f3f393          	andi	t2,t2,15
	if (c >= 1U && c <= COUNT_OF(k_sync_sens)) param_set_radar_sensitivity(k_sync_sens[c - 1U], 0);
10002d84:	13fd                	addi	t2,t2,-1
10002d86:	4319                	li	t1,6
10002d88:	4552                	lw	a0,20(sp)
10002d8a:	00736963          	bltu	t1,t2,10002d9c <main+0xdd2>
10002d8e:	4522                	lw	a0,8(sp)
10002d90:	038a                	slli	t2,t2,0x2
10002d92:	93aa                	add	t2,t2,a0
10002d94:	2c83a503          	lw	a0,712(t2)
    app_param.radar_sensitivity = val;
10002d98:	44a42223          	sw	a0,1092(s0)
	c = (message >> 12) & 0xFU;
10002d9c:	82b1                	srli	a3,a3,0xc
10002d9e:	8abd                	andi	a3,a3,15
	if (c >= 1U && c <= COUNT_OF(k_sync_lux)) param_set_light_threshold((uint16_t)k_sync_lux[c - 1U], 0);
10002da0:	16fd                	addi	a3,a3,-1
10002da2:	428d                	li	t0,3
10002da4:	833e                	mv	t1,a5
10002da6:	00d2e963          	bltu	t0,a3,10002db8 <main+0xdee>
10002daa:	4322                	lw	t1,8(sp)
10002dac:	068a                	slli	a3,a3,0x2
10002dae:	969a                	add	a3,a3,t1
10002db0:	2e46d303          	lhu	t1,740(a3)
    app_param.light_threshold = val;
10002db4:	44641823          	sh	t1,1104(s0)
	if (!(delay_ch || duty_ch || dim_ch || sens_ch || lux_ch)) return;
10002db8:	02c71c63          	bne	a4,a2,10002df0 <main+0xe26>
10002dbc:	4732                	lw	a4,12(sp)
10002dbe:	4692                	lw	a3,4(sp)
10002dc0:	02d71863          	bne	a4,a3,10002df0 <main+0xe26>
10002dc4:	4742                	lw	a4,16(sp)
10002dc6:	02b71563          	bne	a4,a1,10002df0 <main+0xe26>
10002dca:	4752                	lw	a4,20(sp)
10002dcc:	02a70063          	beq	a4,a0,10002dec <main+0xe22>
10002dd0:	ca2e                	sw	a1,20(sp)
	param_save();
10002dd2:	bf6fe0ef          	jal	100011c8 <param_save>
	if (sens_ch) dev_set_radar_th_iir();
10002dd6:	45d2                	lw	a1,20(sp)
10002dd8:	ca2e                	sw	a1,20(sp)
10002dda:	dd2fd0ef          	jal	100003ac <dev_set_radar_th_iir>
10002dde:	45d2                	lw	a1,20(sp)
10002de0:	a00d                	j	10002e02 <main+0xe38>
10002de2:	45b2                	lw	a1,12(sp)
10002de4:	c22e                	sw	a1,4(sp)
10002de6:	bf95                	j	10002d5a <main+0xd90>
10002de8:	45c2                	lw	a1,16(sp)
10002dea:	bf59                	j	10002d80 <main+0xdb6>
	if (!(delay_ch || duty_ch || dim_ch || sens_ch || lux_ch)) return;
10002dec:	aaf309e3          	beq	t1,a5,1000289e <main+0x8d4>
10002df0:	ce2a                	sw	a0,28(sp)
10002df2:	cc2e                	sw	a1,24(sp)
	param_save();
10002df4:	bd4fe0ef          	jal	100011c8 <param_save>
	if (sens_ch) dev_set_radar_th_iir();
10002df8:	47d2                	lw	a5,20(sp)
10002dfa:	4572                	lw	a0,28(sp)
10002dfc:	45e2                	lw	a1,24(sp)
10002dfe:	fca79de3          	bne	a5,a0,10002dd8 <main+0xe0e>
	if (!feat_seq_active() && ((dim_ch && st == LIGHT_STATUS_ON_DIM) || (duty_ch && st == LIGHT_STATUS_ON_TRG)))
10002e02:	47f44683          	lbu	a3,1151(s0)
10002e06:	a8069ce3          	bnez	a3,1000289e <main+0x8d4>
10002e0a:	47c2                	lw	a5,16(sp)
	return light_status;
10002e0c:	45c42683          	lw	a3,1116(s0)
10002e10:	00b78563          	beq	a5,a1,10002e1a <main+0xe50>
10002e14:	460d                	li	a2,3
10002e16:	00c68963          	beq	a3,a2,10002e28 <main+0xe5e>
10002e1a:	47b2                	lw	a5,12(sp)
10002e1c:	4712                	lw	a4,4(sp)
10002e1e:	a8e780e3          	beq	a5,a4,1000289e <main+0x8d4>
10002e22:	4609                	li	a2,2
10002e24:	a6c69de3          	bne	a3,a2,1000289e <main+0x8d4>
void feat_set_remote(uint8_t on) { F.cause_remote = on; }
10002e28:	4685                	li	a3,1
10002e2a:	46d40ea3          	sb	a3,1149(s0)
		dev_light_reapply();
10002e2e:	8effd0ef          	jal	1000071c <dev_light_reapply>
10002e32:	46040ea3          	sb	zero,1149(s0)
10002e36:	b4a5                	j	1000289e <main+0x8d4>
10002e38:	66a48e23          	sb	a0,1660(s1)
				if (radar_event_condition())	//점등 조건을 만족하는지
10002e3c:	bb4fd0ef          	jal	100001f0 <radar_event_condition>
10002e40:	a4050fe3          	beqz	a0,1000289e <main+0x8d4>
		uint8_t id = create_unique_id();
10002e44:	a70fd0ef          	jal	100000b4 <create_unique_id>
10002e48:	842a                	mv	s0,a0
		add_data_id(EVENT_RADAR, id);
10002e4a:	85aa                	mv	a1,a0
10002e4c:	4509                	li	a0,2
10002e4e:	ae6fd0ef          	jal	10000134 <add_data_id>
		adv_tx_data_buf[15] = param_get_group();
10002e52:	4782                	lw	a5,0(sp)
10002e54:	4524c703          	lbu	a4,1106(s1)
		adv_tx_data_buf[16] = id;
10002e58:	08878423          	sb	s0,136(a5)
		adv_tx_data_buf[15] = param_get_group();
10002e5c:	08e783a3          	sb	a4,135(a5)
		adv_tx_data_buf[17] = EVENT_RADAR;
10002e60:	4709                	li	a4,2
10002e62:	08e784a3          	sb	a4,137(a5)
    return CHASE_FEATURE && param_get_fx_chase() && param_get_fx_pos() != 0;
10002e66:	4554c703          	lbu	a4,1109(s1)
10002e6a:	c701                	beqz	a4,10002e72 <main+0xea8>
	return app_param.fx_pos;
10002e6c:	4564c703          	lbu	a4,1110(s1)
10002e70:	e331                	bnez	a4,10002eb4 <main+0xeea>
        p[0] = p[1] = p[2] = p[3] = 0;
10002e72:	4782                	lw	a5,0(sp)
10002e74:	08079523          	sh	zero,138(a5)
10002e78:	08079623          	sh	zero,140(a5)
    p[4] = 0;
10002e7c:	4782                	lw	a5,0(sp)
		rf_private_2g4_tx_data(adv_tx_data_buf,39, rf_cfg.channel);  // 데이터 송신
10002e7e:	02700593          	li	a1,39
10002e82:	0287d603          	lhu	a2,40(a5)
10002e86:	07878513          	addi	a0,a5,120
10002e8a:	08078723          	sb	zero,142(a5)
10002e8e:	669010ef          	jal	10004cf6 <rf_private_2g4_tx_data>
					send_flag_2g4 = 1;
10002e92:	4705                	li	a4,1
10002e94:	68e484a3          	sb	a4,1673(s1)
10002e98:	3444a703          	lw	a4,836(s1)
					random_count = 10 + (tick_send_2g4 % 40);
10002e9c:	02800693          	li	a3,40
					send_times_2g4 = 0;
10002ea0:	68048823          	sb	zero,1680(s1)
					tick_send_2g4 = hal_clock_get_system_tick();
10002ea4:	68e4a623          	sw	a4,1676(s1)
					random_count = 10 + (tick_send_2g4 % 40);
10002ea8:	02d77733          	remu	a4,a4,a3
10002eac:	0729                	addi	a4,a4,10
10002eae:	68e48523          	sb	a4,1674(s1)
10002eb2:	bd15                	j	10002ce6 <main+0xd1c>
        p[0] = WAVE_MARK; p[1] = (uint8_t)pos;
10002eb4:	4782                	lw	a5,0(sp)
10002eb6:	fc500693          	li	a3,-59
10002eba:	08e785a3          	sb	a4,139(a5)
        p[2] = p[3] = (uint8_t)(pos ^ 0x3CU);
10002ebe:	03c74713          	xori	a4,a4,60
        p[0] = WAVE_MARK; p[1] = (uint8_t)pos;
10002ec2:	08d78523          	sb	a3,138(a5)
        p[2] = p[3] = (uint8_t)(pos ^ 0x3CU);
10002ec6:	08e786a3          	sb	a4,141(a5)
10002eca:	08e78623          	sb	a4,140(a5)
10002ece:	b77d                	j	10002e7c <main+0xeb2>
10002ed0:	66a48e23          	sb	a0,1660(s1)
				log_printf("event_light_sensor\n"); 
10002ed4:	10005537          	lui	a0,0x10005
10002ed8:	1ac50513          	addi	a0,a0,428 # 100051ac <__ashrdi3+0x18a>
				log_printf("event_none\n"); 
10002edc:	cc6fe0ef          	jal	100013a2 <log_printf>
				break;
10002ee0:	ba7d                	j	1000289e <main+0x8d4>
10002ee2:	66a48e23          	sb	a0,1660(s1)
				log_printf("event_none\n"); 
10002ee6:	10005537          	lui	a0,0x10005
10002eea:	1c050513          	addi	a0,a0,448 # 100051c0 <__ashrdi3+0x19e>
10002eee:	b7fd                	j	10002edc <main+0xf12>
			if (!is_already && (hal_clock_time_exceed(start_tick_time, 5000 * 1000)))
10002ef0:	43c4c683          	lbu	a3,1084(s1)
10002ef4:	e2a1                	bnez	a3,10002f34 <main+0xf6a>
10002ef6:	5a84a503          	lw	a0,1448(s1)
10002efa:	004c5637          	lui	a2,0x4c5
10002efe:	b4060613          	addi	a2,a2,-1216 # 4c4b40 <__ROM_SIZE+0x484b40>
10002f02:	4581                	li	a1,0
10002f04:	927fd0ef          	jal	1000082a <hal_clock_time_exceed>
10002f08:	c515                	beqz	a0,10002f34 <main+0xf6a>
				light_into_dim();
10002f0a:	f32fe0ef          	jal	1000163c <light_into_dim>
				is_already = 1;
10002f0e:	4685                	li	a3,1
10002f10:	42d48e23          	sb	a3,1084(s1)
10002f14:	a005                	j	10002f34 <main+0xf6a>
			if (tick_time - trg_on_tick_time > app_param.delay * 1000)	//유지 시간이 지나면 소등
10002f16:	4484a683          	lw	a3,1096(s1)
10002f1a:	3e800593          	li	a1,1000
10002f1e:	5844a603          	lw	a2,1412(s1)
10002f22:	02b686b3          	mul	a3,a3,a1
10002f26:	4792                	lw	a5,4(sp)
10002f28:	40c78633          	sub	a2,a5,a2
10002f2c:	00c6f463          	bgeu	a3,a2,10002f34 <main+0xf6a>
				light_into_dim();
10002f30:	f0cfe0ef          	jal	1000163c <light_into_dim>
    if (F.press_new) {
10002f34:	4884c683          	lbu	a3,1160(s1)
#endif
}

void feat_task(void)
{
    F.running = 1;
10002f38:	4785                	li	a5,1
10002f3a:	46f48f23          	sb	a5,1150(s1)
    if (F.press_new) {
10002f3e:	c6ad                	beqz	a3,10002fa8 <main+0xfde>
        F.press_new = 0;
10002f40:	48048423          	sb	zero,1160(s1)
        uint32_t code = F.press_code, key = (~(code >> 24)) & 0xFFU;
10002f44:	48c4a503          	lw	a0,1164(s1)
        F.pressing = 1; F.lfb_done = 0; F.press_pa = 0; F.long_seen = 0;
10002f48:	48f4a823          	sw	a5,1168(s1)
        if ((code & 0xFFU) == 0x45U && key <= 0x1FU) {
10002f4c:	04500693          	li	a3,69
10002f50:	0ff57613          	zext.b	a2,a0
10002f54:	04d61d63          	bne	a2,a3,10002fae <main+0xfe4>
        uint32_t code = F.press_code, key = (~(code >> 24)) & 0xFFU;
10002f58:	8161                	srli	a0,a0,0x18
10002f5a:	0ff54513          	xori	a0,a0,255
        if ((code & 0xFFU) == 0x45U && key <= 0x1FU) {
10002f5e:	46fd                	li	a3,31
10002f60:	04a6e763          	bltu	a3,a0,10002fae <main+0xfe4>
    if (key - 0x18U <= 5U) return 0;
10002f64:	fe850613          	addi	a2,a0,-24
10002f68:	4595                	li	a1,5
10002f6a:	4681                	li	a3,0
10002f6c:	02c5f263          	bgeu	a1,a2,10002f90 <main+0xfc6>
    if ((key & 0x1AU) == 0x02U) return 0;
10002f70:	01a57613          	andi	a2,a0,26
10002f74:	4589                	li	a1,2
10002f76:	00b60d63          	beq	a2,a1,10002f90 <main+0xfc6>
    if (GROUP_EXT && feat_grp_ext_add(key) && feat_grp_win_open()) return 0;   /* 그룹 확장 창 안: 결과는 손 뗀 뒤 */
10002f7a:	af8fd0ef          	jal	10000272 <feat_grp_ext_add>
    return 1;
10002f7e:	4785                	li	a5,1
10002f80:	86be                	mv	a3,a5
    if (GROUP_EXT && feat_grp_ext_add(key) && feat_grp_win_open()) return 0;   /* 그룹 확장 창 안: 결과는 손 뗀 뒤 */
10002f82:	c519                	beqz	a0,10002f90 <main+0xfc6>
10002f84:	b14fd0ef          	jal	10000298 <feat_grp_win_open>
10002f88:	00154693          	xori	a3,a0,1
10002f8c:	0ff6f693          	zext.b	a3,a3
void feat_ir_seen(void) { F.ir_t = NOW() | 1U; }
10002f90:	4792                	lw	a5,4(sp)
            F.press_pa = feat_key_press_ack(key);
10002f92:	48d488a3          	sb	a3,1169(s1)
void feat_ir_seen(void) { F.ir_t = NOW() | 1U; }
10002f96:	0017e613          	ori	a2,a5,1
10002f9a:	48c4aa23          	sw	a2,1172(s1)
            if (F.press_pa) feat_seq_start(SEQ_ACK, 0);   /* 입력 성공 표시 */
10002f9e:	ca81                	beqz	a3,10002fae <main+0xfe4>
10002fa0:	4581                	li	a1,0
10002fa2:	4509                	li	a0,2
10002fa4:	ff0fd0ef          	jal	10000794 <feat_seq_start>
    if (F.pressing) {
10002fa8:	4904c683          	lbu	a3,1168(s1)
10002fac:	ceb9                	beqz	a3,1000300a <main+0x1040>
        uint8_t held = ir_key_held();
10002fae:	ba0fd0ef          	jal	1000034e <ir_key_held>
        if (!F.lfb_done && !F.seq_kind && (LONG_ACK || F.press_pa) &&
10002fb2:	4924c683          	lbu	a3,1170(s1)
10002fb6:	47f4c603          	lbu	a2,1151(s1)
        uint8_t held = ir_key_held();
10002fba:	87aa                	mv	a5,a0
        if (!F.lfb_done && !F.seq_kind && (LONG_ACK || F.press_pa) &&
10002fbc:	8ed1                	or	a3,a3,a2
10002fbe:	ea95                	bnez	a3,10002ff2 <main+0x1028>
10002fc0:	66078d63          	beqz	a5,1000363a <main+0x1670>
            (held ? (uint32_t)(IR_TIMER_US() - myPressStatus.ir_cmd_tick) >= MS2US(LONG_ACK_MS) : F.long_seen)) {
10002fc4:	420006b7          	lui	a3,0x42000
10002fc8:	4ec4a603          	lw	a2,1260(s1)
10002fcc:	1046a683          	lw	a3,260(a3) # 42000104 <__StackTop+0x21ffc104>
10002fd0:	8e91                	sub	a3,a3,a2
        if (!F.lfb_done && !F.seq_kind && (LONG_ACK || F.press_pa) &&
10002fd2:	001ab637          	lui	a2,0x1ab
10002fd6:	3ef60613          	addi	a2,a2,1007 # 1ab3ef <__ROM_SIZE+0x16b3ef>
10002fda:	00d636b3          	sltu	a3,a2,a3
10002fde:	ca91                	beqz	a3,10002ff2 <main+0x1028>
            F.lfb_done = 1;
10002fe0:	4685                	li	a3,1
            feat_seq_start(SEQ_ACK, 0);
10002fe2:	4581                	li	a1,0
10002fe4:	4509                	li	a0,2
10002fe6:	c63e                	sw	a5,12(sp)
            F.lfb_done = 1;
10002fe8:	48d48923          	sb	a3,1170(s1)
            feat_seq_start(SEQ_ACK, 0);
10002fec:	fa8fd0ef          	jal	10000794 <feat_seq_start>
10002ff0:	47b2                	lw	a5,12(sp)
        if (!held && myPressStatus.is_send && !event_available() && (!F.long_seen || F.lfb_done)) F.pressing = 0;
10002ff2:	ef81                	bnez	a5,1000300a <main+0x1040>
10002ff4:	4f54c683          	lbu	a3,1269(s1)
10002ff8:	ca89                	beqz	a3,1000300a <main+0x1040>
10002ffa:	4934c683          	lbu	a3,1171(s1)
10002ffe:	c681                	beqz	a3,10003006 <main+0x103c>
10003000:	4924c683          	lbu	a3,1170(s1)
10003004:	c299                	beqz	a3,1000300a <main+0x1040>
10003006:	48048823          	sb	zero,1168(s1)
    if (!F.seq_kind) return;
1000300a:	47f4c583          	lbu	a1,1151(s1)
1000300e:	c1a5                	beqz	a1,1000306e <main+0x10a4>
    const uint16_t *s = seq_step_of(F.seq_kind, F.seq_step);
10003010:	4804c683          	lbu	a3,1152(s1)
static const uint16_t *seq_step_of(uint32_t kind, uint32_t i) { return kind == SEQ_BOOT ? k_seq_boot[i] : k_seq_ack[i]; }
10003014:	4619                	li	a2,6
10003016:	4505                	li	a0,1
10003018:	02c68633          	mul	a2,a3,a2
1000301c:	47a2                	lw	a5,8(sp)
1000301e:	62a59363          	bne	a1,a0,10003644 <main+0x167a>
10003022:	03078513          	addi	a0,a5,48
10003026:	962a                	add	a2,a2,a0
    if (!ELAPSED(F.seq_t, MS2US(s[1]))) return;
10003028:	00265603          	lhu	a2,2(a2)
1000302c:	3e800313          	li	t1,1000
10003030:	4844a503          	lw	a0,1156(s1)
10003034:	4792                	lw	a5,4(sp)
10003036:	02660633          	mul	a2,a2,t1
1000303a:	40a78533          	sub	a0,a5,a0
1000303e:	02c56863          	bltu	a0,a2,1000306e <main+0x10a4>
    F.seq_step++;
10003042:	0685                	addi	a3,a3,1
10003044:	0ff6f693          	zext.b	a3,a3
10003048:	48d48023          	sb	a3,1152(s1)
static uint32_t seq_len(uint32_t kind) { return kind == SEQ_BOOT ? 4U : 5U; }
1000304c:	4605                	li	a2,1
1000304e:	7ac59963          	bne	a1,a2,10003800 <main+0x1836>
    if (F.seq_step >= seq_len(F.seq_kind)) { seq_end(); return; }
10003052:	460d                	li	a2,3
10003054:	5ed67b63          	bgeu	a2,a3,1000364a <main+0x1680>
    is_already = 1;                                 /* 원본: 부팅 5 s 점등이 끝났다는 표시 */
10003058:	4685                	li	a3,1
    F.seq_kind = 0;
1000305a:	46048fa3          	sb	zero,1151(s1)
    is_already = 1;                                 /* 원본: 부팅 5 s 점등이 끝났다는 표시 */
1000305e:	42d48e23          	sb	a3,1084(s1)
    F.cause_remote = 1;
10003062:	46d48ea3          	sb	a3,1149(s1)
    feat_apply_mode();
10003066:	e18fe0ef          	jal	1000167e <feat_apply_mode>
    F.cause_remote = 0;
1000306a:	46048ea3          	sb	zero,1149(s1)
    if (!F.fading || !ELAPSED(F.fade_t, 10000U)) return;
1000306e:	47c4c683          	lbu	a3,1148(s1)
10003072:	cea1                	beqz	a3,100030ca <main+0x1100>
10003074:	4784a603          	lw	a2,1144(s1)
10003078:	4792                	lw	a5,4(sp)
1000307a:	6689                	lui	a3,0x2
1000307c:	70f68693          	addi	a3,a3,1807 # 270f <__STACK_SIZE+0x240f>
10003080:	40c78633          	sub	a2,a5,a2
10003084:	04c6f363          	bgeu	a3,a2,100030ca <main+0x1100>
    uint32_t t = F.tgt, c = fade_step(F.cur, t);
10003088:	4744a683          	lw	a3,1140(s1)
1000308c:	4704a583          	lw	a1,1136(s1)
    F.fade_t = NOW();
10003090:	46f4ac23          	sw	a5,1144(s1)
    if (c < t) return (t - c > FADE_UP_STEP)   ? c + FADE_UP_STEP   : t;
10003094:	5cd5fc63          	bgeu	a1,a3,1000366c <main+0x16a2>
10003098:	40b68633          	sub	a2,a3,a1
1000309c:	03c00513          	li	a0,60
    return            (c - t > FADE_DOWN_STEP) ? c - FADE_DOWN_STEP : t;
100030a0:	87b6                	mv	a5,a3
    if (c < t) return (t - c > FADE_UP_STEP)   ? c + FADE_UP_STEP   : t;
100030a2:	00c57463          	bgeu	a0,a2,100030aa <main+0x10e0>
100030a6:	00a587b3          	add	a5,a1,a0
	pwm_duty_set(my_light_pwm.pwm_CH, (uint16_t)duty);
100030aa:	01079593          	slli	a1,a5,0x10
100030ae:	81c1                	srli	a1,a1,0x10
100030b0:	4511                	li	a0,4
100030b2:	c836                	sw	a3,16(sp)
    F.cur = c;
100030b4:	46f4a823          	sw	a5,1136(s1)
100030b8:	c63e                	sw	a5,12(sp)
100030ba:	ceefd0ef          	jal	100005a8 <pwm_duty_set>
    if (c == t) F.fading = 0;
100030be:	47b2                	lw	a5,12(sp)
100030c0:	46c2                	lw	a3,16(sp)
100030c2:	00f69463          	bne	a3,a5,100030ca <main+0x1100>
100030c6:	46048e23          	sb	zero,1148(s1)
    uint8_t on = !ELAPSED(F.last_det, MS2US(LED_DET_HOLD_MS)) || (F.ir_t && !ELAPSED(F.ir_t, MS2US(LED_IR_MS)));
100030ca:	4a44a583          	lw	a1,1188(s1)
100030ce:	4792                	lw	a5,4(sp)
100030d0:	00049637          	lui	a2,0x49
100030d4:	3df60613          	addi	a2,a2,991 # 493df <__ROM_SIZE+0x93df>
100030d8:	40b785b3          	sub	a1,a5,a1
100030dc:	4685                	li	a3,1
100030de:	00b67e63          	bgeu	a2,a1,100030fa <main+0x1130>
100030e2:	4944a603          	lw	a2,1172(s1)
100030e6:	4681                	li	a3,0
100030e8:	ca09                	beqz	a2,100030fa <main+0x1130>
100030ea:	000316b7          	lui	a3,0x31
100030ee:	40c78633          	sub	a2,a5,a2
100030f2:	d4068693          	addi	a3,a3,-704 # 30d40 <hal_clock.c.df309dfa+0x18e24>
100030f6:	00d636b3          	sltu	a3,a2,a3
    if (on != F.led_on) led_write(on);
100030fa:	4ac4c603          	lbu	a2,1196(s1)
    uint8_t on = !ELAPSED(F.last_det, MS2US(LED_DET_HOLD_MS)) || (F.ir_t && !ELAPSED(F.ir_t, MS2US(LED_IR_MS)));
100030fe:	0ff6f593          	zext.b	a1,a3
    if (on != F.led_on) led_write(on);
10003102:	00d60d63          	beq	a2,a3,1000311c <main+0x1152>
    gpio_write(1UL << LED_GPIO, hi ? GPIO_HIGH : GPIO_LOW);
10003106:	40010637          	lui	a2,0x40010
1000310a:	0641                	addi	a2,a2,16 # 40010010 <__StackTop+0x2000c010>
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | gpio_bits) : (GPIO_INOUT->GPIO_O & ~gpio_bits);
1000310c:	56069a63          	bnez	a3,10003680 <main+0x16b6>
10003110:	5a14                	lw	a3,48(a2)
10003112:	0806e693          	ori	a3,a3,128
10003116:	da14                	sw	a3,48(a2)
    F.led_on = on;
10003118:	4ab40623          	sb	a1,1196(s0)
    if (F.on_pending && (int32_t)(NOW() - F.on_due) >= 0) {
1000311c:	49f4c683          	lbu	a3,1183(s1)
10003120:	ce99                	beqz	a3,1000313e <main+0x1174>
10003122:	4a84a683          	lw	a3,1192(s1)
10003126:	4792                	lw	a5,4(sp)
10003128:	40d786b3          	sub	a3,a5,a3
1000312c:	0006c963          	bltz	a3,1000313e <main+0x1174>
        F.on_pending = 0;
10003130:	48048fa3          	sb	zero,1183(s1)
        if (radar_event_condition()) radar_light_on();
10003134:	8bcfd0ef          	jal	100001f0 <radar_event_condition>
10003138:	c119                	beqz	a0,1000313e <main+0x1174>
1000313a:	cd0fe0ef          	jal	1000160a <radar_light_on>
    if (F.learning) {
1000313e:	49c44683          	lbu	a3,1180(s0)
10003142:	ca91                	beqz	a3,10003156 <main+0x118c>
        if ((int32_t)(NOW() - F.learn_end) >= 0) { F.learning = 0; return; }
10003144:	4a042683          	lw	a3,1184(s0)
10003148:	4792                	lw	a5,4(sp)
1000314a:	40d786b3          	sub	a3,a5,a3
1000314e:	5206cd63          	bltz	a3,10003688 <main+0x16be>
10003152:	48040e23          	sb	zero,1180(s0)
    uint32_t tok = app_param.radar_sensitivity;
10003156:	44442783          	lw	a5,1092(s0)
    if (tok != F.sens_applied && (!F.retry_pending || (uint32_t)(now - F.retry_t) > 5000000U)) {
1000315a:	4e442603          	lw	a2,1252(s0)
1000315e:	34442683          	lw	a3,836(s0)
10003162:	04c78f63          	beq	a5,a2,100031c0 <main+0x11f6>
10003166:	4b244603          	lbu	a2,1202(s0)
1000316a:	ca19                	beqz	a2,10003180 <main+0x11b6>
1000316c:	4c842583          	lw	a1,1224(s0)
10003170:	004c5637          	lui	a2,0x4c5
10003174:	b4060613          	addi	a2,a2,-1216 # 4c4b40 <__ROM_SIZE+0x484b40>
10003178:	40b685b3          	sub	a1,a3,a1
1000317c:	04b67263          	bgeu	a2,a1,100031c0 <main+0x11f6>
        uint32_t f = at10_apply_thr(tok);
10003180:	853e                	mv	a0,a5
10003182:	c63e                	sw	a5,12(sp)
10003184:	ba3fe0ef          	jal	10001d26 <at10_apply_thr>
10003188:	c22a                	sw	a0,4(sp)
    dev_sim_i2c_write_reg(0x00, 0x00);
1000318a:	4581                	li	a1,0
1000318c:	4501                	li	a0,0
1000318e:	ae3fe0ef          	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
    dev_sim_i2c_write_reg(0x00, 0x01);
10003192:	4585                	li	a1,1
10003194:	4501                	li	a0,0
10003196:	adbfe0ef          	jal	10001c70 <dev_sim_i2c_write_reg.isra.0>
1000319a:	34442683          	lw	a3,836(s0)
        if (f) { F.retry_t = NOW(); F.retry_pending = 1; F.at10_fail |= f; }
1000319e:	4712                	lw	a4,4(sp)
100031a0:	4e842603          	lw	a2,1256(s0)
    F.ignore_until = NOW();
100031a4:	4cd42223          	sw	a3,1220(s0)
        if (f) { F.retry_t = NOW(); F.retry_pending = 1; F.at10_fail |= f; }
100031a8:	47b2                	lw	a5,12(sp)
100031aa:	52070263          	beqz	a4,100036ce <main+0x1704>
100031ae:	00c76533          	or	a0,a4,a2
100031b2:	4cd42423          	sw	a3,1224(s0)
100031b6:	4605                	li	a2,1
        else   { F.sens_applied = tok; F.retry_pending = 0; F.at10_fail &= ~0x07U; }
100031b8:	4ac40923          	sb	a2,1202(s0)
100031bc:	4ea42423          	sw	a0,1256(s0)
    if ((uint32_t)(now - F.ignore_until) < MS2US(AT10_IGNORE_AFTER_RESET_MS)) raw = 0;
100031c0:	4c442583          	lw	a1,1220(s0)
	uint32_t read_gpio_val = GPIO_INOUT->GPIO_I;
100031c4:	40010637          	lui	a2,0x40010
100031c8:	0641                	addi	a2,a2,16 # 40010010 <__StackTop+0x2000c010>
100031ca:	4a10                	lw	a2,16(a2)
100031cc:	00092537          	lui	a0,0x92
100031d0:	7bf50513          	addi	a0,a0,1983 # 927bf <__ROM_SIZE+0x527bf>
100031d4:	40b685b3          	sub	a1,a3,a1
100031d8:	00b535b3          	sltu	a1,a0,a1
    if (raw != F.raw_prev) {
100031dc:	4ae44503          	lbu	a0,1198(s0)
	if(gpio_bits&read_gpio_val)
100031e0:	8249                	srli	a2,a2,0x12
    if ((uint32_t)(now - F.ignore_until) < MS2US(AT10_IGNORE_AFTER_RESET_MS)) raw = 0;
100031e2:	8e6d                	and	a2,a2,a1
    if (raw != F.raw_prev) {
100031e4:	4ec50b63          	beq	a0,a2,100036da <main+0x1710>
        F.raw_prev = raw; F.raw_t = now; F.n_at10_edges++;
100031e8:	4ac40723          	sb	a2,1198(s0)
100031ec:	4cc42603          	lw	a2,1228(s0)
100031f0:	4ad42a23          	sw	a3,1204(s0)
100031f4:	0605                	addi	a2,a2,1
100031f6:	4cc42623          	sw	a2,1228(s0)
    if (F.at10_active) { F.last_hi = now; feat_motion_seen(); }
100031fa:	4ad44603          	lbu	a2,1197(s0)
100031fe:	c619                	beqz	a2,1000320c <main+0x1242>
void feat_motion_seen(void) { F.last_det = NOW(); }
10003200:	34442583          	lw	a1,836(s0)
    if (F.at10_active) { F.last_hi = now; feat_motion_seen(); }
10003204:	4ad42c23          	sw	a3,1208(s0)
void feat_motion_seen(void) { F.last_det = NOW(); }
10003208:	4ab42223          	sw	a1,1188(s0)
    if (F.fallback && (cur == SRC_AT10 || cur == SRC_VERIFY)) cur = SRC_FILT;
1000320c:	4af44583          	lbu	a1,1199(s0)
10003210:	e589                	bnez	a1,1000321a <main+0x1250>
        if (!F.at10_active) {
10003212:	4e061463          	bnez	a2,100036fa <main+0x1730>
            F.v_state = 0;
10003216:	4a040823          	sb	zero,1200(s0)
	if (!dev_get_radar_timer_status())
1000321a:	53c44683          	lbu	a3,1340(s0)
1000321e:	e685                	bnez	a3,10003246 <main+0x127c>
	if (hal_clock_time_exceed(radar_timer_stop_tick, 200 * 1000))
10003220:	54042503          	lw	a0,1344(s0)
10003224:	00031637          	lui	a2,0x31
10003228:	d4060613          	addi	a2,a2,-704 # 30d40 <hal_clock.c.df309dfa+0x18e24>
1000322c:	4581                	li	a1,0
1000322e:	dfcfd0ef          	jal	1000082a <hal_clock_time_exceed>
10003232:	c911                	beqz	a0,10003246 <main+0x127c>
		radar_timer_status = 1;
10003234:	4685                	li	a3,1
10003236:	52d40e23          	sb	a3,1340(s0)
1000323a:	410086b7          	lui	a3,0x41008
1000323e:	4ed0                	lw	a2,28(a3)
10003240:	00166613          	ori	a2,a2,1
10003244:	ced0                	sw	a2,28(a3)
    return (radar_fifo_wr_idx == radar_fifo_rd_idx);
10003246:	200007b7          	lui	a5,0x20000
1000324a:	5af44683          	lbu	a3,1455(s0)
	if (!radar_adc_fifo_is_empty())	// 8번 수집할 때마다
1000324e:	5ae44603          	lbu	a2,1454(s0)
10003252:	0c078793          	addi	a5,a5,192 # 200000c0 <adv_tx_buf_ir>
10003256:	c23e                	sw	a5,4(sp)
10003258:	22d60b63          	beq	a2,a3,1000348e <main+0x14c4>
    *p_val = radar_adc_list[radar_fifo_rd_idx];
1000325c:	00269613          	slli	a2,a3,0x2
10003260:	9622                	add	a2,a2,s0
10003262:	5b062603          	lw	a2,1456(a2)
    radar_fifo_rd_idx = (radar_fifo_rd_idx + 1) % RADAR_ADC_LIST_LEN_MAX;
10003266:	0685                	addi	a3,a3,1 # 41008001 <__StackTop+0x21004001>
10003268:	8abd                	andi	a3,a3,15
		input = radar_adc_out;
1000326a:	50040793          	addi	a5,s0,1280
		df1_iir_filter(&df1_inst050, &input, &output);//50Hz 부근 신호 제거
1000326e:	5f040513          	addi	a0,s0,1520
		input = radar_adc_out;
10003272:	c7b0                	sw	a2,72(a5)
    *p_val = radar_adc_list[radar_fifo_rd_idx];
10003274:	6ac42423          	sw	a2,1704(s0)
    radar_fifo_rd_idx = (radar_fifo_rd_idx + 1) % RADAR_ADC_LIST_LEN_MAX;
10003278:	5ad407a3          	sb	a3,1455(s0)
		df1_iir_filter(&df1_inst050, &input, &output);//50Hz 부근 신호 제거
1000327c:	e28fd0ef          	jal	100008a4 <df1_iir_filter.constprop.0>
		input=output;               
10003280:	200027b7          	lui	a5,0x20002
10003284:	de478713          	addi	a4,a5,-540 # 20001de4 <light_avg_buf>
10003288:	4774                	lw	a3,76(a4)
		df1_iir_filter(&df1_inst090, &input,&output);	//90Hz 이상 신호 제거
1000328a:	63040513          	addi	a0,s0,1584
		input=output;               
1000328e:	c734                	sw	a3,72(a4)
		df1_iir_filter(&df1_inst090, &input,&output);	//90Hz 이상 신호 제거
10003290:	e14fd0ef          	jal	100008a4 <df1_iir_filter.constprop.0>
		radar_adc_out = output;														    //필터 후 출력 데이터
10003294:	200027b7          	lui	a5,0x20002
		radar_adc_out_sum += radar_adc_out;
10003298:	60040613          	addi	a2,s0,1536
		radar_adc_out = output;														    //필터 후 출력 데이터
1000329c:	de478793          	addi	a5,a5,-540 # 20001de4 <light_avg_buf>
		radar_adc_out_sum += radar_adc_out;
100032a0:	5a74                	lw	a3,116(a2)
		radar_adc_out = output;														    //필터 후 출력 데이터
100032a2:	47e8                	lw	a0,76(a5)
		radar_adc_out_sum += radar_adc_out;
100032a4:	00d507b3          	add	a5,a0,a3
		time++;
100032a8:	6ac45683          	lhu	a3,1708(s0)
		radar_adc_out_sum += radar_adc_out;
100032ac:	da7c                	sw	a5,116(a2)
		if (radar_adc_out > radar_adc_average)
100032ae:	5e30                	lw	a2,120(a2)
		time++;
100032b0:	0685                	addi	a3,a3,1
100032b2:	06c2                	slli	a3,a3,0x10
100032b4:	82c1                	srli	a3,a3,0x10
100032b6:	6ad41623          	sh	a3,1708(s0)
			radar_adc_out = radar_adc_average - radar_adc_out;
100032ba:	40a605b3          	sub	a1,a2,a0
		if (radar_adc_out > radar_adc_average)
100032be:	00a67463          	bgeu	a2,a0,100032c6 <main+0x12fc>
			radar_adc_out -= radar_adc_average;
100032c2:	40c505b3          	sub	a1,a0,a2
100032c6:	68040513          	addi	a0,s0,1664
		radar_adc_out_sum1 += radar_adc_out;
100032ca:	03052303          	lw	t1,48(a0)
100032ce:	d50c                	sw	a1,40(a0)
100032d0:	959a                	add	a1,a1,t1
100032d2:	d90c                	sw	a1,48(a0)
    if (F.win_thr && part > F.win_thr) {
100032d4:	4e042503          	lw	a0,1248(s0)
100032d8:	c121                	beqz	a0,10003318 <main+0x134e>
100032da:	02b57f63          	bgeu	a0,a1,10003318 <main+0x134e>
        uint32_t h = F.filt_hit_t;                  /* 같은 창 안에서는 한 번만 셈 */
100032de:	4dc42503          	lw	a0,1244(s0)
100032e2:	ce2e                	sw	a1,28(sp)
100032e4:	cc32                	sw	a2,24(sp)
100032e6:	ca36                	sw	a3,20(sp)
100032e8:	c83e                	sw	a5,16(sp)
100032ea:	c62a                	sw	a0,12(sp)
        filt_mark();
100032ec:	fd1fc0ef          	jal	100002bc <filt_mark>
        if (h && (uint32_t)(NOW() - h) <= 128000U) F.n_filt_hits--;
100032f0:	4532                	lw	a0,12(sp)
100032f2:	47c2                	lw	a5,16(sp)
100032f4:	46d2                	lw	a3,20(sp)
100032f6:	4662                	lw	a2,24(sp)
100032f8:	45f2                	lw	a1,28(sp)
100032fa:	cd19                	beqz	a0,10003318 <main+0x134e>
100032fc:	34442303          	lw	t1,836(s0)
10003300:	40a30333          	sub	t1,t1,a0
10003304:	657d                	lui	a0,0x1f
10003306:	40050513          	addi	a0,a0,1024 # 1f400 <hal_clock.c.df309dfa+0x74e4>
1000330a:	00656763          	bltu	a0,t1,10003318 <main+0x134e>
1000330e:	4d442503          	lw	a0,1236(s0)
10003312:	157d                	addi	a0,a0,-1
10003314:	4ca42a23          	sw	a0,1236(s0)
		if (time >= RADAR_COUNT)
10003318:	07f00513          	li	a0,127
1000331c:	16d57963          	bgeu	a0,a3,1000348e <main+0x14c4>
			radar_adc_average += radar_adc_out_sum >> 7;
10003320:	0077d693          	srli	a3,a5,0x7
10003324:	96b2                	add	a3,a3,a2
			radar_adc_average >>= 1;
10003326:	60040513          	addi	a0,s0,1536
1000332a:	8285                	srli	a3,a3,0x1
			radar_adc_out_sum1 += radar_adc_out_sum21;
1000332c:	6b442303          	lw	t1,1716(s0)
			radar_adc_out_sum1 += radar_adc_out_sum22;
10003330:	6bc42603          	lw	a2,1724(s0)
			radar_adc_average >>= 1;
10003334:	dd34                	sw	a3,120(a0)
			radar_adc_out_sum1 += radar_adc_out_sum22;
10003336:	6b842683          	lw	a3,1720(s0)
1000333a:	961a                	add	a2,a2,t1
			if (radar_adc_out_sum0 == 32000000)
1000333c:	593c                	lw	a5,112(a0)
			radar_adc_out_sum1 += radar_adc_out_sum22;
1000333e:	9636                	add	a2,a2,a3
			radar_adc_out_sum = radar_adc_out_sum1;
10003340:	d96c                	sw	a1,116(a0)
			radar_adc_out_sum1 += radar_adc_out_sum22;
10003342:	962e                	add	a2,a2,a1
			if (radar_adc_out_sum0 == 32000000)
10003344:	01e85537          	lui	a0,0x1e85
			radar_adc_out_sum1 += radar_adc_out_sum22;
10003348:	6ac42823          	sw	a2,1712(s0)
			if (radar_adc_out_sum0 == 32000000)
1000334c:	80050513          	addi	a0,a0,-2048 # 1e84800 <__ROM_SIZE+0x1e44800>
10003350:	00a79e63          	bne	a5,a0,1000336c <main+0x13a2>
				radar_adc_out_sum0 = radar_adc_out_sum1 + 3000;
10003354:	6785                	lui	a5,0x1
10003356:	bb878793          	addi	a5,a5,-1096 # bb8 <__STACK_SIZE+0x8b8>
				if (radar_adc_out_sum0 > 150000)
1000335a:	00025537          	lui	a0,0x25
				radar_adc_out_sum0 = radar_adc_out_sum1 + 3000;
1000335e:	97b2                	add	a5,a5,a2
				if (radar_adc_out_sum0 > 150000)
10003360:	9f050513          	addi	a0,a0,-1552 # 249f0 <hal_clock.c.df309dfa+0xcad4>
10003364:	42f56c63          	bltu	a0,a5,1000379c <main+0x17d2>
					radar_adc_out_sum0 = 10000;
10003368:	66f42823          	sw	a5,1648(s0)
			radar_adc_out_sum20 = radar_adc_out_sum21;
1000336c:	68040513          	addi	a0,s0,1664
10003370:	02652e23          	sw	t1,60(a0)
			if (sum1_counter == 0)
10003374:	04052303          	lw	t1,64(a0)
			radar_adc_out_sum21 = radar_adc_out_sum22;
10003378:	d954                	sw	a3,52(a0)
			radar_adc_out_sum22 = radar_adc_out_sum;
1000337a:	dd0c                	sw	a1,56(a0)
			time = 0;
1000337c:	6a041623          	sh	zero,1708(s0)
			if (sum1_counter == 0)
10003380:	00031763          	bnez	t1,1000338e <main+0x13c4>
				max_delta = 1;
10003384:	4685                	li	a3,1
				sum10 = radar_adc_out_sum1;
10003386:	6cc42223          	sw	a2,1732(s0)
				max_delta = 1;
1000338a:	6cd42423          	sw	a3,1736(s0)
			if ((sum10 < (radar_adc_out_sum1 + max_delta)) && (radar_adc_out_sum1 < (sum10 + max_delta)))		//새 IF 출력 radar_adc_out_sum1 을 이전 노이즈 sum10 과 비교해 노이즈 범위 안인지 판단하고, 범위 안이면 환경 노이즈 갱신 로직 수행
1000338e:	6c842683          	lw	a3,1736(s0)
10003392:	6c442503          	lw	a0,1732(s0)
10003396:	00d602b3          	add	t0,a2,a3
1000339a:	06557f63          	bgeu	a0,t0,10003418 <main+0x144e>
1000339e:	96aa                	add	a3,a3,a0
100033a0:	06d67c63          	bgeu	a2,a3,10003418 <main+0x144e>
				sum1_counter++;
100033a4:	68040513          	addi	a0,s0,1664
				all_sum1 += radar_adc_out_sum1;
100033a8:	04c52283          	lw	t0,76(a0)
				sum1_counter++;
100033ac:	0305                	addi	t1,t1,1
100033ae:	04652023          	sw	t1,64(a0)
				all_sum1 += radar_adc_out_sum1;
100033b2:	92b2                	add	t0,t0,a2
				sum10 = all_sum1 / sum1_counter;
100033b4:	0262d6b3          	divu	a3,t0,t1
				all_sum1 += radar_adc_out_sum1;
100033b8:	04552623          	sw	t0,76(a0)
				if (max_delta > MAX_DELTA1_IIR)
100033bc:	6285                	lui	t0,0x1
100033be:	fa028293          	addi	t0,t0,-96 # fa0 <__STACK_SIZE+0xca0>
				sum10 = all_sum1 / sum1_counter;
100033c2:	c174                	sw	a3,68(a0)
				max_delta = sum10 >> 3;
100033c4:	0036d513          	srli	a0,a3,0x3
				if (max_delta > MAX_DELTA1_IIR)
100033c8:	00a2f363          	bgeu	t0,a0,100033ce <main+0x1404>
100033cc:	8516                	mv	a0,t0
				if (max_delta < MAX_DELTA0_IIR)
100033ce:	3e800293          	li	t0,1000
100033d2:	00557363          	bgeu	a0,t0,100033d8 <main+0x140e>
100033d6:	8516                	mv	a0,t0
				max_delta = sum10 >> 3;
100033d8:	6ca42423          	sw	a0,1736(s0)
				if (radar_adc_out_sum0 > sum10)
100033dc:	3ef6f263          	bgeu	a3,a5,100037c0 <main+0x17f6>
					if ((radar_adc_out_sum > 80000))
100033e0:	62d1                	lui	t0,0x14
					radar_adc_out_sum = radar_adc_out_sum0 - sum10;
100033e2:	40d78533          	sub	a0,a5,a3
					if ((radar_adc_out_sum > 80000))
100033e6:	88028293          	addi	t0,t0,-1920 # 13880 <driver_uart.c.8f1afa54+0x637>
100033ea:	4712                	lw	a4,4(sp)
					radar_adc_out_sum = radar_adc_out_sum0 - sum10;
100033ec:	66a42a23          	sw	a0,1652(s0)
						sum0_num = 5;
100033f0:	00a2b533          	sltu	a0,t0,a0
100033f4:	00153513          	seqz	a0,a0
100033f8:	0515                	addi	a0,a0,5
100033fa:	16a72423          	sw	a0,360(a4)
					if ((sum1_counter >= sum0_num))
100033fe:	02a36163          	bltu	t1,a0,10003420 <main+0x1456>
						if (sum1_num > 16)
10003402:	07472283          	lw	t0,116(a4)
10003406:	4341                	li	t1,16
10003408:	00537863          	bgeu	t1,t0,10003418 <main+0x144e>
							if (sum0_num <= 5)
1000340c:	4315                	li	t1,5
1000340e:	38651b63          	bne	a0,t1,100037a4 <main+0x17da>
								radar_adc_out_sum0 = sum10;
10003412:	66d42823          	sw	a3,1648(s0)
10003416:	87b6                	mv	a5,a3
				sum1_counter = 0;
10003418:	6c042023          	sw	zero,1728(s0)
				all_sum1 = 0;
1000341c:	6c042623          	sw	zero,1740(s0)
			feat_filt_window(win_energy, radar_adc_out_sum1, radar_adc_out_sum0, th_iir);
10003420:	51042503          	lw	a0,1296(s0)
    uint32_t wt = (floor_ + (th >> 4) * VERIFY_FILT_X16) / 4U;
10003424:	4329                	li	t1,10
10003426:	00455693          	srli	a3,a0,0x4
1000342a:	026686b3          	mul	a3,a3,t1
1000342e:	96be                	add	a3,a3,a5
10003430:	8289                	srli	a3,a3,0x2
    F.win_thr = wt;
10003432:	4ed42023          	sw	a3,1248(s0)
    if (win_energy > wt) filt_mark();
10003436:	00b6fa63          	bgeu	a3,a1,1000344a <main+0x1480>
1000343a:	ca3e                	sw	a5,20(sp)
1000343c:	c82a                	sw	a0,16(sp)
1000343e:	c632                	sw	a2,12(sp)
10003440:	e7dfc0ef          	jal	100002bc <filt_mark>
10003444:	47d2                	lw	a5,20(sp)
10003446:	4542                	lw	a0,16(sp)
10003448:	4632                	lw	a2,12(sp)
    if (!(sum4 > floor_ + th)) return;
1000344a:	97aa                	add	a5,a5,a0
1000344c:	02c7fd63          	bgeu	a5,a2,10003486 <main+0x14bc>
    filt_mark();
10003450:	e6dfc0ef          	jal	100002bc <filt_mark>
    if ((DETECT_SOURCE == SRC_AT10 || DETECT_SOURCE == SRC_VERIFY) && AT10_AUTO_FALLBACK &&
10003454:	4af44683          	lbu	a3,1199(s0)
10003458:	ee99                	bnez	a3,10003476 <main+0x14ac>
        !F.fallback && F.n_at10_edges == 0U && ++F.n_fb_hits >= 3U) {
1000345a:	4cc42683          	lw	a3,1228(s0)
1000345e:	e685                	bnez	a3,10003486 <main+0x14bc>
10003460:	4d042683          	lw	a3,1232(s0)
10003464:	4609                	li	a2,2
10003466:	0685                	addi	a3,a3,1
10003468:	4cd42823          	sw	a3,1232(s0)
1000346c:	00d67d63          	bgeu	a2,a3,10003486 <main+0x14bc>
        F.fallback = 1;                             /* AT10 출력이 한 번도 안 움직였는데 FILT 는 3번 감지 → FILT 로 */
10003470:	4685                	li	a3,1
10003472:	4ad407a3          	sb	a3,1199(s0)
void feat_motion_seen(void) { F.last_det = NOW(); }
10003476:	34442683          	lw	a3,836(s0)
        event_send(EVENT_RADAR, 0);
1000347a:	4581                	li	a1,0
1000347c:	4509                	li	a0,2
void feat_motion_seen(void) { F.last_det = NOW(); }
1000347e:	4ad42223          	sw	a3,1188(s0)
        event_send(EVENT_RADAR, 0);
10003482:	d41fc0ef          	jal	100001c2 <event_send>
			radar_adc_out_sum = 0;
10003486:	66042a23          	sw	zero,1652(s0)
			radar_adc_out_sum1 = 0;
1000348a:	6a042823          	sw	zero,1712(s0)
	rf_private2g4_rx_start(rf_cfg.channel);
1000348e:	4792                	lw	a5,4(sp)
10003490:	0287d503          	lhu	a0,40(a5)
10003494:	23f010ef          	jal	10004ed2 <rf_private2g4_rx_start>
10003498:	34442783          	lw	a5,836(s0)
    while (q_cnt > 0 && (now - data_history[q_head].timestamp) > DATA_TTL_MS * 1000)
1000349c:	10044683          	lbu	a3,256(s0)
100034a0:	c28d                	beqz	a3,100034c2 <main+0x14f8>
100034a2:	10144683          	lbu	a3,257(s0)
100034a6:	4631                	li	a2,12
100034a8:	02c686b3          	mul	a3,a3,a2
100034ac:	96a2                	add	a3,a3,s0
100034ae:	1086a603          	lw	a2,264(a3)
100034b2:	002dc6b7          	lui	a3,0x2dc
100034b6:	6c068693          	addi	a3,a3,1728 # 2dc6c0 <__ROM_SIZE+0x29c6c0>
100034ba:	40c78633          	sub	a2,a5,a2
100034be:	32c6e563          	bltu	a3,a2,100037e8 <main+0x181e>
	uint32_t rej = ir_rejected;
100034c2:	6d042583          	lw	a1,1744(s0)
	if (rej)
100034c6:	c989                	beqz	a1,100034d8 <main+0x150e>
		log_printf("IR ignore:%08x\n", rej);
100034c8:	10005537          	lui	a0,0x10005
100034cc:	1cc50513          	addi	a0,a0,460 # 100051cc <__ashrdi3+0x1aa>
		ir_rejected = 0;
100034d0:	6c042823          	sw	zero,1744(s0)
		log_printf("IR ignore:%08x\n", rej);
100034d4:	ecffd0ef          	jal	100013a2 <log_printf>
	if (myPressStatus.is_send || myPressStatus.ir_code == 0) return;
100034d8:	4f544683          	lbu	a3,1269(s0)
100034dc:	e2b1                	bnez	a3,10003520 <main+0x1556>
100034de:	4f042583          	lw	a1,1264(s0)
100034e2:	c22e                	sw	a1,4(sp)
100034e4:	cd95                	beqz	a1,10003520 <main+0x1556>
	uint8_t held = ir_key_held();
100034e6:	e69fc0ef          	jal	1000034e <ir_key_held>
	uint32_t dur = (held ? IR_TIMER_US() : ir_last_time) - myPressStatus.ir_cmd_tick;
100034ea:	4592                	lw	a1,4(sp)
100034ec:	30050363          	beqz	a0,100037f2 <main+0x1828>
100034f0:	420006b7          	lui	a3,0x42000
100034f4:	1046a683          	lw	a3,260(a3) # 42000104 <__StackTop+0x21ffc104>
100034f8:	4ec42603          	lw	a2,1260(s0)
100034fc:	8e91                	sub	a3,a3,a2
	if (held && dur <= IR_LONG_US) return;		// 아직 누르는 중
100034fe:	000c3637          	lui	a2,0xc3
10003502:	50060613          	addi	a2,a2,1280 # c3500 <__ROM_SIZE+0x83500>
10003506:	2e050963          	beqz	a0,100037f8 <main+0x182e>
1000350a:	00d67b63          	bgeu	a2,a3,10003520 <main+0x1556>
	myPressStatus.press_statu = (dur > IR_LONG_US) ? IR_KEY_LONG : IR_KEY_SHORT;
1000350e:	4689                	li	a3,2
	event_send(EVENT_IR, myPressStatus.ir_code);
10003510:	4505                	li	a0,1
	myPressStatus.press_statu = (dur > IR_LONG_US) ? IR_KEY_LONG : IR_KEY_SHORT;
10003512:	4ed40a23          	sb	a3,1268(s0)
	event_send(EVENT_IR, myPressStatus.ir_code);
10003516:	cadfc0ef          	jal	100001c2 <event_send>
	myPressStatus.is_send = 1;
1000351a:	4685                	li	a3,1
1000351c:	4ed40aa3          	sb	a3,1269(s0)
10003520:	40000737          	lui	a4,0x40000
10003524:	56a1                	li	a3,-24
10003526:	10d70023          	sb	a3,256(a4) # 40000100 <__StackTop+0x1fffc100>
}
1000352a:	9b0ff06f          	j	100026da <main+0x710>
			if ((light_dim_lock == 1) && (tick_time - trg_on_tick_time > PARA_TRG_OFF_SIL_MS * 1000))
1000352e:	4594c603          	lbu	a2,1113(s1)
10003532:	00d61f63          	bne	a2,a3,10003550 <main+0x1586>
10003536:	5844a603          	lw	a2,1412(s1)
1000353a:	4792                	lw	a5,4(sp)
1000353c:	001e86b7          	lui	a3,0x1e8
10003540:	48068693          	addi	a3,a3,1152 # 1e8480 <__ROM_SIZE+0x1a8480>
10003544:	40c78633          	sub	a2,a5,a2
10003548:	00c6f463          	bgeu	a3,a2,10003550 <main+0x1586>
				light_dim_lock = 0;
1000354c:	44048ca3          	sb	zero,1113(s1)
			if ((app_param.dim_delay != 0xFFFFFFFF)  && (tick_time - trg_on_tick_time > app_param.dim_delay * 1000))
10003550:	44c4a683          	lw	a3,1100(s1)
10003554:	567d                	li	a2,-1
10003556:	9cc68fe3          	beq	a3,a2,10002f34 <main+0xf6a>
1000355a:	3e800593          	li	a1,1000
1000355e:	02b686b3          	mul	a3,a3,a1
10003562:	5844a603          	lw	a2,1412(s1)
10003566:	4792                	lw	a5,4(sp)
10003568:	40c78633          	sub	a2,a5,a2
1000356c:	9cc6f4e3          	bgeu	a3,a2,10002f34 <main+0xf6a>
			sum1_num = 32;
10003570:	4782                	lw	a5,0(sp)
	log_printf("sum1_num:%d\n", sum1_num);
10003572:	10005537          	lui	a0,0x10005
			sum1_num = 32;
10003576:	02000593          	li	a1,32
	log_printf("sum1_num:%d\n", sum1_num);
1000357a:	08050513          	addi	a0,a0,128 # 10005080 <__ashrdi3+0x5e>
			sum1_num = 32;
1000357e:	dbec                	sw	a1,116(a5)
	log_printf("sum1_num:%d\n", sum1_num);
10003580:	e23fd0ef          	jal	100013a2 <log_printf>
				dev_set_light_off();
10003584:	982fd0ef          	jal	10000706 <dev_set_light_off>
				trg_on_tick_time = tick_time;
10003588:	4792                	lw	a5,4(sp)
				light_off_lock = 1;
1000358a:	4685                	li	a3,1
1000358c:	44d48c23          	sb	a3,1112(s1)
				trg_on_tick_time = tick_time;
10003590:	58f4a223          	sw	a5,1412(s1)
				light_off_lock = 1;
10003594:	b245                	j	10002f34 <main+0xf6a>
			if ((light_off_lock == 1) && (tick_time - trg_on_tick_time > PARA_TRG_OFF_SIL_MS * 1000))
10003596:	4584c603          	lbu	a2,1112(s1)
1000359a:	98d61de3          	bne	a2,a3,10002f34 <main+0xf6a>
1000359e:	5844a603          	lw	a2,1412(s1)
100035a2:	4792                	lw	a5,4(sp)
100035a4:	001e86b7          	lui	a3,0x1e8
100035a8:	48068693          	addi	a3,a3,1152 # 1e8480 <__ROM_SIZE+0x1a8480>
100035ac:	40c78633          	sub	a2,a5,a2
100035b0:	98c6f2e3          	bgeu	a3,a2,10002f34 <main+0xf6a>
				light_off_lock = 0;
100035b4:	44048c23          	sb	zero,1112(s1)
100035b8:	bab5                	j	10002f34 <main+0xf6a>
			if (tick_time - trg_on_tick_time > FLICKER_PERIODS_MS * 1000)	//트리거 시각 기록
100035ba:	5844a603          	lw	a2,1412(s1)
100035be:	4792                	lw	a5,4(sp)
100035c0:	0007a6b7          	lui	a3,0x7a
100035c4:	12068693          	addi	a3,a3,288 # 7a120 <__ROM_SIZE+0x3a120>
100035c8:	40c78633          	sub	a2,a5,a2
100035cc:	96c6f4e3          	bgeu	a3,a2,10002f34 <main+0xf6a>
	blink.remain--;
100035d0:	69d4c683          	lbu	a3,1693(s1)
100035d4:	16fd                	addi	a3,a3,-1
100035d6:	0ff6f693          	zext.b	a3,a3
100035da:	68d48ea3          	sb	a3,1693(s1)
	if (!blink.remain)		// 깜빡임 횟수가 끝나면 목표 상태로 설정
100035de:	ea9d                	bnez	a3,10003614 <main+0x164a>
		switch (blink.last_staus) {
100035e0:	6a04a683          	lw	a3,1696(s1)
100035e4:	4609                	li	a2,2
100035e6:	02c68163          	beq	a3,a2,10003608 <main+0x163e>
100035ea:	00d66663          	bltu	a2,a3,100035f6 <main+0x162c>
100035ee:	ea91                	bnez	a3,10003602 <main+0x1638>
				dev_set_light_off();
100035f0:	916fd0ef          	jal	10000706 <dev_set_light_off>
				break;
100035f4:	a021                	j	100035fc <main+0x1632>
		switch (blink.last_staus) {
100035f6:	460d                	li	a2,3
100035f8:	00c68b63          	beq	a3,a2,1000360e <main+0x1644>
		blink.active = 0;
100035fc:	68048e23          	sb	zero,1692(s1)
}
10003600:	b239                	j	10002f0e <main+0xf44>
				dev_set_light_on_full();
10003602:	87cfd0ef          	jal	1000067e <dev_set_light_on_full>
				break;
10003606:	bfdd                	j	100035fc <main+0x1632>
				dev_set_light_on_trg();
10003608:	8a6fd0ef          	jal	100006ae <dev_set_light_on_trg>
				break;
1000360c:	bfc5                	j	100035fc <main+0x1632>
				dev_set_light_on_dim();
1000360e:	8d0fd0ef          	jal	100006de <dev_set_light_on_dim>
				break;
10003612:	b7ed                	j	100035fc <main+0x1632>
		if ((blink.phase_on == LIGHT_STATUS_ON_FULL) || (blink.phase_on == LIGHT_STATUS_ON_TRG))
10003614:	69e4c683          	lbu	a3,1694(s1)
10003618:	4585                	li	a1,1
1000361a:	4679                	li	a2,30
1000361c:	16fd                	addi	a3,a3,-1
1000361e:	0ff6f693          	zext.b	a3,a3
10003622:	00d5e963          	bltu	a1,a3,10003634 <main+0x166a>
			light_out((PWM_CYCLE_CNT * param_get_dim_duty()) / 100);
10003626:	4434c503          	lbu	a0,1091(s1)
	feat_pwm(duty);
1000362a:	02c50533          	mul	a0,a0,a2
1000362e:	80afd0ef          	jal	10000638 <feat_pwm>
}
10003632:	b8f1                	j	10002f0e <main+0xf44>
			light_out((PWM_CYCLE_CNT * param_get_duty()) / 100);
10003634:	4424c503          	lbu	a0,1090(s1)
10003638:	bfcd                	j	1000362a <main+0x1660>
        if (!F.lfb_done && !F.seq_kind && (LONG_ACK || F.press_pa) &&
1000363a:	4934c683          	lbu	a3,1171(s1)
1000363e:	00d036b3          	snez	a3,a3
10003642:	ba71                	j	10002fde <main+0x1014>
static const uint16_t *seq_step_of(uint32_t kind, uint32_t i) { return kind == SEQ_BOOT ? k_seq_boot[i] : k_seq_ack[i]; }
10003644:	01078513          	addi	a0,a5,16
10003648:	baf9                	j	10003026 <main+0x105c>
1000364a:	47a2                	lw	a5,8(sp)
1000364c:	03078613          	addi	a2,a5,48
10003650:	4599                	li	a1,6
10003652:	02b686b3          	mul	a3,a3,a1
10003656:	96b2                	add	a3,a3,a2
10003658:	0006d503          	lhu	a0,0(a3)
    seq_out(s[0], s[2]);
1000365c:	0046d583          	lhu	a1,4(a3)
10003660:	8e0fd0ef          	jal	10000740 <seq_out>
    F.seq_t = NOW();
10003664:	4792                	lw	a5,4(sp)
10003666:	48f4a223          	sw	a5,1156(s1)
1000366a:	b411                	j	1000306e <main+0x10a4>
    return            (c - t > FADE_DOWN_STEP) ? c - FADE_DOWN_STEP : t;
1000366c:	40d58633          	sub	a2,a1,a3
10003670:	02a00513          	li	a0,42
10003674:	87b6                	mv	a5,a3
10003676:	a2c57ae3          	bgeu	a0,a2,100030aa <main+0x10e0>
1000367a:	fd658793          	addi	a5,a1,-42
1000367e:	b435                	j	100030aa <main+0x10e0>
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | gpio_bits) : (GPIO_INOUT->GPIO_O & ~gpio_bits);
10003680:	5a14                	lw	a3,48(a2)
10003682:	f7f6f693          	andi	a3,a3,-129
10003686:	bc41                	j	10003116 <main+0x114c>
        uint8_t det = !ELAPSED(F.last_det, 1000000U);       /* 1 s 안에 감지 있었음 */
10003688:	4792                	lw	a5,4(sp)
1000368a:	4a442683          	lw	a3,1188(s0)
        if (det && !F.prev_det && param_get_fx_pos() == 0 && !F.seq_kind) claim(F.next_pos);
1000368e:	000f4637          	lui	a2,0xf4
10003692:	23f60613          	addi	a2,a2,575 # f423f <__ROM_SIZE+0xb423f>
        uint8_t det = !ELAPSED(F.last_det, 1000000U);       /* 1 s 안에 감지 있었음 */
10003696:	40d786b3          	sub	a3,a5,a3
1000369a:	000f47b7          	lui	a5,0xf4
1000369e:	24078793          	addi	a5,a5,576 # f4240 <__ROM_SIZE+0xb4240>
100036a2:	00f6b7b3          	sltu	a5,a3,a5
        if (det && !F.prev_det && param_get_fx_pos() == 0 && !F.seq_kind) claim(F.next_pos);
100036a6:	02d66163          	bltu	a2,a3,100036c8 <main+0x16fe>
100036aa:	45644603          	lbu	a2,1110(s0)
100036ae:	49e44683          	lbu	a3,1182(s0)
100036b2:	8ed1                	or	a3,a3,a2
100036b4:	47f44603          	lbu	a2,1151(s0)
100036b8:	8ed1                	or	a3,a3,a2
100036ba:	e699                	bnez	a3,100036c8 <main+0x16fe>
100036bc:	49d44503          	lbu	a0,1181(s0)
100036c0:	c23e                	sw	a5,4(sp)
100036c2:	beffd0ef          	jal	100012b0 <claim>
100036c6:	4792                	lw	a5,4(sp)
        F.prev_det = det;
100036c8:	48f40f23          	sb	a5,1182(s0)
100036cc:	b469                	j	10003156 <main+0x118c>
        else   { F.sens_applied = tok; F.retry_pending = 0; F.at10_fail &= ~0x07U; }
100036ce:	ff867513          	andi	a0,a2,-8
100036d2:	4ef42223          	sw	a5,1252(s0)
100036d6:	4601                	li	a2,0
100036d8:	b4c5                	j	100031b8 <main+0x11ee>
    } else if (raw != F.at10_active && (uint32_t)(now - F.raw_t) >= MS2US(AT10_DEB_MS)) {
100036da:	4ad44603          	lbu	a2,1197(s0)
100036de:	b0a60ee3          	beq	a2,a0,100031fa <main+0x1230>
100036e2:	4b442583          	lw	a1,1204(s0)
100036e6:	6611                	lui	a2,0x4
100036e8:	a9760613          	addi	a2,a2,-1385 # 3a97 <__STACK_SIZE+0x3797>
100036ec:	40b685b3          	sub	a1,a3,a1
100036f0:	b0b675e3          	bgeu	a2,a1,100031fa <main+0x1230>
        F.at10_active = raw;
100036f4:	4aa406a3          	sb	a0,1197(s0)
100036f8:	b609                	j	100031fa <main+0x1230>
            if (F.v_state == 0) { F.v_state = 1; F.v_t0 = now; }
100036fa:	4b044583          	lbu	a1,1200(s0)
100036fe:	4605                	li	a2,1
10003700:	e5a1                	bnez	a1,10003748 <main+0x177e>
10003702:	4ac40823          	sb	a2,1200(s0)
10003706:	4cd42023          	sw	a3,1216(s0)
1000370a:	85b2                	mv	a1,a2
                if (F.filt_hit_t && (uint32_t)(now - F.filt_hit_t) <= MS2US(VERIFY_WIN_MS)) {
1000370c:	4dc42603          	lw	a2,1244(s0)
10003710:	ca21                	beqz	a2,10003760 <main+0x1796>
10003712:	00049537          	lui	a0,0x49
10003716:	40c68633          	sub	a2,a3,a2
1000371a:	3e050513          	addi	a0,a0,992 # 493e0 <__ROM_SIZE+0x93e0>
1000371e:	04c56163          	bltu	a0,a2,10003760 <main+0x1796>
                    F.v_state = 2;
10003722:	4609                	li	a2,2
10003724:	4ac40823          	sb	a2,1200(s0)
        (uint32_t)(now - F.last_post) >= MS2US(AT10_REPOST_MS)) {
10003728:	4bc42583          	lw	a1,1212(s0)
    if ((((src_is(SRC_AT10) || src_is(SRC_OR)) && F.at10_active) || v_ok) &&
1000372c:	667d                	lui	a2,0x1f
1000372e:	3ff60613          	addi	a2,a2,1023 # 1f3ff <hal_clock.c.df309dfa+0x74e3>
        (uint32_t)(now - F.last_post) >= MS2US(AT10_REPOST_MS)) {
10003732:	40b685b3          	sub	a1,a3,a1
    if ((((src_is(SRC_AT10) || src_is(SRC_OR)) && F.at10_active) || v_ok) &&
10003736:	aeb672e3          	bgeu	a2,a1,1000321a <main+0x1250>
        event_send(EVENT_RADAR, 0);
1000373a:	4581                	li	a1,0
1000373c:	4509                	li	a0,2
        F.last_post = now;
1000373e:	4ad42e23          	sw	a3,1212(s0)
        event_send(EVENT_RADAR, 0);
10003742:	a81fc0ef          	jal	100001c2 <event_send>
10003746:	bcd1                	j	1000321a <main+0x1250>
            if (F.v_state == 1 || F.v_state == 3) {
10003748:	0fd5f513          	andi	a0,a1,253
1000374c:	fcc500e3          	beq	a0,a2,1000370c <main+0x1742>
            v_ok = F.v_state == 2 || F.v_bypass;
10003750:	4609                	li	a2,2
10003752:	fcc58be3          	beq	a1,a2,10003728 <main+0x175e>
10003756:	4b144603          	lbu	a2,1201(s0)
1000375a:	ac0600e3          	beqz	a2,1000321a <main+0x1250>
1000375e:	b7e9                	j	10003728 <main+0x175e>
                } else if (F.v_state == 1 && (uint32_t)(now - F.v_t0) > MS2US(VERIFY_WIN_MS)) {
10003760:	4605                	li	a2,1
10003762:	fec59ae3          	bne	a1,a2,10003756 <main+0x178c>
10003766:	4c042503          	lw	a0,1216(s0)
1000376a:	00049637          	lui	a2,0x49
1000376e:	3e060613          	addi	a2,a2,992 # 493e0 <__ROM_SIZE+0x93e0>
10003772:	40a68533          	sub	a0,a3,a0
10003776:	fea670e3          	bgeu	a2,a0,10003756 <main+0x178c>
                    F.v_state = 3;                  /* 창 안에 확인 없음 — 계수만 (자동 전환 판단용) */
1000377a:	460d                	li	a2,3
1000377c:	4ac40823          	sb	a2,1200(s0)
                    F.n_v_reject++;
10003780:	4d842603          	lw	a2,1240(s0)
                    if (VERIFY_AUTO_BYPASS && F.n_filt_hits == 0U && F.n_v_reject >= 3U) F.v_bypass = 1;
10003784:	4d442503          	lw	a0,1236(s0)
                    F.n_v_reject++;
10003788:	0605                	addi	a2,a2,1
1000378a:	4cc42c23          	sw	a2,1240(s0)
                    if (VERIFY_AUTO_BYPASS && F.n_filt_hits == 0U && F.n_v_reject >= 3U) F.v_bypass = 1;
1000378e:	f561                	bnez	a0,10003756 <main+0x178c>
10003790:	4509                	li	a0,2
10003792:	fcc572e3          	bgeu	a0,a2,10003756 <main+0x178c>
10003796:	4ab408a3          	sb	a1,1201(s0)
            v_ok = F.v_state == 2 || F.v_bypass;
1000379a:	b779                	j	10003728 <main+0x175e>
					radar_adc_out_sum0 = 10000;
1000379c:	6789                	lui	a5,0x2
1000379e:	71078793          	addi	a5,a5,1808 # 2710 <__STACK_SIZE+0x2410>
100037a2:	b6d9                	j	10003368 <main+0x139e>
							} else if (radar_adc_out_sum0 > (sum10 + 4000)) {
100037a4:	6505                	lui	a0,0x1
100037a6:	fa050513          	addi	a0,a0,-96 # fa0 <__STACK_SIZE+0xca0>
100037aa:	9536                	add	a0,a0,a3
100037ac:	c6f576e3          	bgeu	a0,a5,10003418 <main+0x144e>
								radar_adc_out_sum0 += sum10;
100037b0:	96be                	add	a3,a3,a5
								radar_adc_out_sum0 /= 2;
100037b2:	0016d793          	srli	a5,a3,0x1
100037b6:	200026b7          	lui	a3,0x20002
100037ba:	f4f6aa23          	sw	a5,-172(a3) # 20001f54 <radar_adc_out_sum0>
						sum1_counter = 0;
100037be:	b9a9                	j	10003418 <main+0x144e>
				else if (sum1_counter >= sum1_num)
100037c0:	4712                	lw	a4,4(sp)
100037c2:	5b68                	lw	a0,116(a4)
100037c4:	c4a36ee3          	bltu	t1,a0,10003420 <main+0x1456>
					radar_adc_out_sum = sum10 - radar_adc_out_sum0;
100037c8:	40f68333          	sub	t1,a3,a5
					if (radar_adc_out_sum < 1500000)
100037cc:	0016e537          	lui	a0,0x16e
					radar_adc_out_sum = sum10 - radar_adc_out_sum0;
100037d0:	66642a23          	sw	t1,1652(s0)
					if (radar_adc_out_sum < 1500000)
100037d4:	35f50513          	addi	a0,a0,863 # 16e35f <__ROM_SIZE+0x12e35f>
100037d8:	c46560e3          	bltu	a0,t1,10003418 <main+0x144e>
						radar_adc_out_sum0 += sum10;
100037dc:	96be                	add	a3,a3,a5
						radar_adc_out_sum0 /= 2;
100037de:	0016d793          	srli	a5,a3,0x1
100037e2:	66f42823          	sw	a5,1648(s0)
					sum1_counter = 0;
100037e6:	b90d                	j	10003418 <main+0x144e>
100037e8:	c23e                	sw	a5,4(sp)
        queue_pop_oldest();
100037ea:	8f3fc0ef          	jal	100000dc <queue_pop_oldest>
100037ee:	4792                	lw	a5,4(sp)
100037f0:	b175                	j	1000349c <main+0x14d2>
	uint32_t dur = (held ? IR_TIMER_US() : ir_last_time) - myPressStatus.ir_cmd_tick;
100037f2:	4f842683          	lw	a3,1272(s0)
100037f6:	b309                	j	100034f8 <main+0x152e>
	myPressStatus.press_statu = (dur > IR_LONG_US) ? IR_KEY_LONG : IR_KEY_SHORT;
100037f8:	00d636b3          	sltu	a3,a2,a3
100037fc:	0685                	addi	a3,a3,1
100037fe:	bb09                	j	10003510 <main+0x1546>
    if (F.seq_step >= seq_len(F.seq_kind)) { seq_end(); return; }
10003800:	4611                	li	a2,4
10003802:	84d66be3          	bltu	a2,a3,10003058 <main+0x108e>
static const uint16_t *seq_step_of(uint32_t kind, uint32_t i) { return kind == SEQ_BOOT ? k_seq_boot[i] : k_seq_ack[i]; }
10003806:	47a2                	lw	a5,8(sp)
10003808:	01078613          	addi	a2,a5,16
1000380c:	b591                	j	10003650 <main+0x1686>

1000380e <Default_Handler>:
1000380e:	400007b7          	lui	a5,0x40000
10003812:	0f800713          	li	a4,248
10003816:	10e7a023          	sw	a4,256(a5) # 40000100 <__StackTop+0x1fffc100>
1000381a:	a001                	j	1000381a <Default_Handler+0xc>

1000381c <clic_init>:
1000381c:	e0800737          	lui	a4,0xe0800
10003820:	435c                	lw	a5,4(a4)
10003822:	83d1                	srli	a5,a5,0x14
10003824:	8bf9                	andi	a5,a5,30
10003826:	00f70023          	sb	a5,0(a4) # e0800000 <__StackTop+0xc07fc000>
1000382a:	4701                	li	a4,0
1000382c:	e0800537          	lui	a0,0xe0800
10003830:	6585                	lui	a1,0x1
10003832:	4685                	li	a3,1
10003834:	03000613          	li	a2,48
10003838:	00271793          	slli	a5,a4,0x2
1000383c:	97aa                	add	a5,a5,a0
1000383e:	97ae                	add	a5,a5,a1
10003840:	00d78023          	sb	a3,0(a5)
10003844:	000780a3          	sb	zero,1(a5)
10003848:	00d78123          	sb	a3,2(a5)
1000384c:	0705                	addi	a4,a4,1
1000384e:	fec715e3          	bne	a4,a2,10003838 <clic_init+0x1c>
10003852:	8082                	ret

10003854 <t1100_rom_init>:
10003854:	8082                	ret

10003856 <ram_init>:
10003856:	1171                	addi	sp,sp,-4
10003858:	c006                	sw	ra,0(sp)
1000385a:	10005737          	lui	a4,0x10005
1000385e:	61470713          	addi	a4,a4,1556 # 10005614 <__exidx_end>
10003862:	100057b7          	lui	a5,0x10005
10003866:	62078793          	addi	a5,a5,1568 # 10005620 <__copy_table_end__>
1000386a:	86ba                	mv	a3,a4
1000386c:	853e                	mv	a0,a5
1000386e:	04f76563          	bltu	a4,a5,100038b8 <ram_init+0x62>
10003872:	10005737          	lui	a4,0x10005
10003876:	62070713          	addi	a4,a4,1568 # 10005620 <__copy_table_end__>
1000387a:	100057b7          	lui	a5,0x10005
1000387e:	62878793          	addi	a5,a5,1576 # 10005628 <__etext>
10003882:	06f77063          	bgeu	a4,a5,100038e2 <ram_init+0x8c>
10003886:	86ba                	mv	a3,a4
10003888:	100055b7          	lui	a1,0x10005
1000388c:	62758593          	addi	a1,a1,1575 # 10005627 <__copy_table_end__+0x7>
10003890:	8d99                	sub	a1,a1,a4
10003892:	99e1                	andi	a1,a1,-8
10003894:	05a1                	addi	a1,a1,8
10003896:	95ba                	add	a1,a1,a4
10003898:	a089                	j	100038da <ram_init+0x84>
1000389a:	00279613          	slli	a2,a5,0x2
1000389e:	4298                	lw	a4,0(a3)
100038a0:	9732                	add	a4,a4,a2
100038a2:	430c                	lw	a1,0(a4)
100038a4:	42d8                	lw	a4,4(a3)
100038a6:	9732                	add	a4,a4,a2
100038a8:	c30c                	sw	a1,0(a4)
100038aa:	0785                	addi	a5,a5,1
100038ac:	4698                	lw	a4,8(a3)
100038ae:	fee7e6e3          	bltu	a5,a4,1000389a <ram_init+0x44>
100038b2:	06b1                	addi	a3,a3,12
100038b4:	faa6ffe3          	bgeu	a3,a0,10003872 <ram_init+0x1c>
100038b8:	4698                	lw	a4,8(a3)
100038ba:	4781                	li	a5,0
100038bc:	ff79                	bnez	a4,1000389a <ram_init+0x44>
100038be:	bfd5                	j	100038b2 <ram_init+0x5c>
100038c0:	4298                	lw	a4,0(a3)
100038c2:	00279613          	slli	a2,a5,0x2
100038c6:	9732                	add	a4,a4,a2
100038c8:	00072023          	sw	zero,0(a4)
100038cc:	0785                	addi	a5,a5,1
100038ce:	42d8                	lw	a4,4(a3)
100038d0:	fee7e8e3          	bltu	a5,a4,100038c0 <ram_init+0x6a>
100038d4:	06a1                	addi	a3,a3,8
100038d6:	00b68663          	beq	a3,a1,100038e2 <ram_init+0x8c>
100038da:	42d8                	lw	a4,4(a3)
100038dc:	4781                	li	a5,0
100038de:	f36d                	bnez	a4,100038c0 <ram_init+0x6a>
100038e0:	bfd5                	j	100038d4 <ram_init+0x7e>
100038e2:	3f8d                	jal	10003854 <t1100_rom_init>
100038e4:	4082                	lw	ra,0(sp)
100038e6:	0111                	addi	sp,sp,4
100038e8:	8082                	ret

100038ea <sys_entry>:
100038ea:	400007b7          	lui	a5,0x40000
100038ee:	4398                	lw	a4,0(a5)
100038f0:	6785                	lui	a5,0x1
100038f2:	10178793          	addi	a5,a5,257 # 1101 <__STACK_SIZE+0xe01>
100038f6:	00f70363          	beq	a4,a5,100038fc <sys_entry+0x12>
100038fa:	8082                	ret
100038fc:	1141                	addi	sp,sp,-16
100038fe:	c606                	sw	ra,12(sp)
10003900:	c422                	sw	s0,8(sp)
10003902:	c226                	sw	s1,4(sp)
10003904:	3f89                	jal	10003856 <ram_init>
10003906:	3f19                	jal	1000381c <clic_init>
10003908:	40080437          	lui	s0,0x40080
1000390c:	4785                	li	a5,1
1000390e:	c83c                	sw	a5,80(s0)
10003910:	42000737          	lui	a4,0x42000
10003914:	6785                	lui	a5,0x1
10003916:	70178793          	addi	a5,a5,1793 # 1701 <__STACK_SIZE+0x1401>
1000391a:	10f72023          	sw	a5,256(a4) # 42000100 <__StackTop+0x21ffc100>
1000391e:	2059                	jal	100039a4 <otp_load_cfg>
10003920:	2195                	jal	10003d84 <otp_apply_cfg>
10003922:	52d000ef          	jal	1000464e <PMU_OnChip_Init>
10003926:	400004b7          	lui	s1,0x40000
1000392a:	50dc                	lw	a5,36(s1)
1000392c:	001007b7          	lui	a5,0x100
10003930:	40078793          	addi	a5,a5,1024 # 100400 <__ROM_SIZE+0xc0400>
10003934:	d0dc                	sw	a5,36(s1)
10003936:	42002737          	lui	a4,0x42002
1000393a:	431c                	lw	a5,0(a4)
1000393c:	9bf5                	andi	a5,a5,-3
1000393e:	c31c                	sw	a5,0(a4)
10003940:	11042783          	lw	a5,272(s0) # 40080110 <__StackTop+0x2007c110>
10003944:	6721                	lui	a4,0x8
10003946:	80070713          	addi	a4,a4,-2048 # 7800 <logic.c.cf8eedea+0x7c8>
1000394a:	8fd9                	or	a5,a5,a4
1000394c:	10f42823          	sw	a5,272(s0)
10003950:	00fcd537          	lui	a0,0xfcd
10003954:	bff50513          	addi	a0,a0,-1025 # fccbff <__ROM_SIZE+0xf8cbff>
10003958:	0fffd097          	auipc	ra,0xfffd
1000395c:	2e2080e7          	jalr	738(ra) # 20000c3a <poweron_unused_gpio_mask_parse_and_set>
10003960:	12044783          	lbu	a5,288(s0)
10003964:	0047e793          	ori	a5,a5,4
10003968:	12f40023          	sb	a5,288(s0)
1000396c:	40000793          	li	a5,1024
10003970:	c49c                	sw	a5,8(s1)
10003972:	c002                	sw	zero,0(sp)
10003974:	4702                	lw	a4,0(sp)
10003976:	47a5                	li	a5,9
10003978:	00e7c963          	blt	a5,a4,1000398a <sys_entry+0xa0>
1000397c:	873e                	mv	a4,a5
1000397e:	4782                	lw	a5,0(sp)
10003980:	0785                	addi	a5,a5,1
10003982:	c03e                	sw	a5,0(sp)
10003984:	4782                	lw	a5,0(sp)
10003986:	fef75ce3          	bge	a4,a5,1000397e <sys_entry+0x94>
1000398a:	400007b7          	lui	a5,0x40000
1000398e:	0007a423          	sw	zero,8(a5) # 40000008 <__StackTop+0x1fffc008>
10003992:	300467f3          	csrrsi	a5,mstatus,8
10003996:	e34fe0ef          	jal	10001fca <main>
1000399a:	40b2                	lw	ra,12(sp)
1000399c:	4422                	lw	s0,8(sp)
1000399e:	4492                	lw	s1,4(sp)
100039a0:	0141                	addi	sp,sp,16
100039a2:	8082                	ret

100039a4 <otp_load_cfg>:
100039a4:	1f8046b7          	lui	a3,0x1f804
100039a8:	f3068713          	addi	a4,a3,-208 # 1f803f30 <__etext+0xf7fe908>
100039ac:	200027b7          	lui	a5,0x20002
100039b0:	fc478793          	addi	a5,a5,-60 # 20001fc4 <g_otp_cfg>
100039b4:	f7868693          	addi	a3,a3,-136
100039b8:	00072383          	lw	t2,0(a4)
100039bc:	00472283          	lw	t0,4(a4)
100039c0:	00872303          	lw	t1,8(a4)
100039c4:	4748                	lw	a0,12(a4)
100039c6:	4b0c                	lw	a1,16(a4)
100039c8:	4b50                	lw	a2,20(a4)
100039ca:	0077a023          	sw	t2,0(a5)
100039ce:	0057a223          	sw	t0,4(a5)
100039d2:	0067a423          	sw	t1,8(a5)
100039d6:	c7c8                	sw	a0,12(a5)
100039d8:	cb8c                	sw	a1,16(a5)
100039da:	cbd0                	sw	a2,20(a5)
100039dc:	0761                	addi	a4,a4,24
100039de:	07e1                	addi	a5,a5,24
100039e0:	fcd71ce3          	bne	a4,a3,100039b8 <otp_load_cfg+0x14>
100039e4:	200027b7          	lui	a5,0x20002
100039e8:	fc47c703          	lbu	a4,-60(a5) # 20001fc4 <g_otp_cfg>
100039ec:	0ff00793          	li	a5,255
100039f0:	00f71d63          	bne	a4,a5,10003a0a <otp_load_cfg+0x66>
100039f4:	20002737          	lui	a4,0x20002
100039f8:	fc470713          	addi	a4,a4,-60 # 20001fc4 <g_otp_cfg>
100039fc:	00074783          	lbu	a5,0(a4)
10003a00:	9bc1                	andi	a5,a5,-16
10003a02:	00a7e793          	ori	a5,a5,10
10003a06:	00f70023          	sb	a5,0(a4)
10003a0a:	200027b7          	lui	a5,0x20002
10003a0e:	fc67c703          	lbu	a4,-58(a5) # 20001fc6 <g_otp_cfg+0x2>
10003a12:	0ff00793          	li	a5,255
10003a16:	10f70f63          	beq	a4,a5,10003b34 <otp_load_cfg+0x190>
10003a1a:	200027b7          	lui	a5,0x20002
10003a1e:	fc87d703          	lhu	a4,-56(a5) # 20001fc8 <g_otp_cfg+0x4>
10003a22:	67c1                	lui	a5,0x10
10003a24:	17fd                	addi	a5,a5,-1 # ffff <driver_gpio.c.1b47d5f9+0xa29>
10003a26:	12f70363          	beq	a4,a5,10003b4c <otp_load_cfg+0x1a8>
10003a2a:	200027b7          	lui	a5,0x20002
10003a2e:	fca7d703          	lhu	a4,-54(a5) # 20001fca <g_otp_cfg+0x6>
10003a32:	67c1                	lui	a5,0x10
10003a34:	17fd                	addi	a5,a5,-1 # ffff <driver_gpio.c.1b47d5f9+0xa29>
10003a36:	12f70263          	beq	a4,a5,10003b5a <otp_load_cfg+0x1b6>
10003a3a:	200027b7          	lui	a5,0x20002
10003a3e:	fcc7d703          	lhu	a4,-52(a5) # 20001fcc <g_otp_cfg+0x8>
10003a42:	67c1                	lui	a5,0x10
10003a44:	17fd                	addi	a5,a5,-1 # ffff <driver_gpio.c.1b47d5f9+0xa29>
10003a46:	12f70163          	beq	a4,a5,10003b68 <otp_load_cfg+0x1c4>
10003a4a:	200027b7          	lui	a5,0x20002
10003a4e:	fd07a703          	lw	a4,-48(a5) # 20001fd0 <g_otp_cfg+0xc>
10003a52:	57fd                	li	a5,-1
10003a54:	12f70763          	beq	a4,a5,10003b82 <otp_load_cfg+0x1de>
10003a58:	200027b7          	lui	a5,0x20002
10003a5c:	fd47a703          	lw	a4,-44(a5) # 20001fd4 <g_otp_cfg+0x10>
10003a60:	57fd                	li	a5,-1
10003a62:	14f70263          	beq	a4,a5,10003ba6 <otp_load_cfg+0x202>
10003a66:	200027b7          	lui	a5,0x20002
10003a6a:	fd87a703          	lw	a4,-40(a5) # 20001fd8 <g_otp_cfg+0x14>
10003a6e:	57fd                	li	a5,-1
10003a70:	14f70d63          	beq	a4,a5,10003bca <otp_load_cfg+0x226>
10003a74:	200027b7          	lui	a5,0x20002
10003a78:	fdc7a703          	lw	a4,-36(a5) # 20001fdc <g_otp_cfg+0x18>
10003a7c:	57fd                	li	a5,-1
10003a7e:	16f70863          	beq	a4,a5,10003bee <otp_load_cfg+0x24a>
10003a82:	200027b7          	lui	a5,0x20002
10003a86:	fe07a703          	lw	a4,-32(a5) # 20001fe0 <g_otp_cfg+0x1c>
10003a8a:	57fd                	li	a5,-1
10003a8c:	18f70363          	beq	a4,a5,10003c12 <otp_load_cfg+0x26e>
10003a90:	200027b7          	lui	a5,0x20002
10003a94:	fe47a703          	lw	a4,-28(a5) # 20001fe4 <g_otp_cfg+0x20>
10003a98:	57fd                	li	a5,-1
10003a9a:	18f70e63          	beq	a4,a5,10003c36 <otp_load_cfg+0x292>
10003a9e:	200027b7          	lui	a5,0x20002
10003aa2:	fe87a703          	lw	a4,-24(a5) # 20001fe8 <g_otp_cfg+0x24>
10003aa6:	57fd                	li	a5,-1
10003aa8:	1af70963          	beq	a4,a5,10003c5a <otp_load_cfg+0x2b6>
10003aac:	200027b7          	lui	a5,0x20002
10003ab0:	fec7a703          	lw	a4,-20(a5) # 20001fec <g_otp_cfg+0x28>
10003ab4:	57fd                	li	a5,-1
10003ab6:	1cf70663          	beq	a4,a5,10003c82 <otp_load_cfg+0x2de>
10003aba:	200027b7          	lui	a5,0x20002
10003abe:	ff07d703          	lhu	a4,-16(a5) # 20001ff0 <g_otp_cfg+0x2c>
10003ac2:	67c1                	lui	a5,0x10
10003ac4:	17fd                	addi	a5,a5,-1 # ffff <driver_gpio.c.1b47d5f9+0xa29>
10003ac6:	1ef70063          	beq	a4,a5,10003ca6 <otp_load_cfg+0x302>
10003aca:	200027b7          	lui	a5,0x20002
10003ace:	ff47d703          	lhu	a4,-12(a5) # 20001ff4 <g_otp_cfg+0x30>
10003ad2:	67c1                	lui	a5,0x10
10003ad4:	17fd                	addi	a5,a5,-1 # ffff <driver_gpio.c.1b47d5f9+0xa29>
10003ad6:	1ef70363          	beq	a4,a5,10003cbc <otp_load_cfg+0x318>
10003ada:	200027b7          	lui	a5,0x20002
10003ade:	ff67d703          	lhu	a4,-10(a5) # 20001ff6 <g_otp_cfg+0x32>
10003ae2:	67c1                	lui	a5,0x10
10003ae4:	17fd                	addi	a5,a5,-1 # ffff <driver_gpio.c.1b47d5f9+0xa29>
10003ae6:	1ef70663          	beq	a4,a5,10003cd2 <otp_load_cfg+0x32e>
10003aea:	200027b7          	lui	a5,0x20002
10003aee:	ff87d703          	lhu	a4,-8(a5) # 20001ff8 <g_otp_cfg+0x34>
10003af2:	67c1                	lui	a5,0x10
10003af4:	17fd                	addi	a5,a5,-1 # ffff <driver_gpio.c.1b47d5f9+0xa29>
10003af6:	1ef70963          	beq	a4,a5,10003ce8 <otp_load_cfg+0x344>
10003afa:	200027b7          	lui	a5,0x20002
10003afe:	ffc7a703          	lw	a4,-4(a5) # 20001ffc <g_otp_cfg+0x38>
10003b02:	57fd                	li	a5,-1
10003b04:	1ef70f63          	beq	a4,a5,10003d02 <otp_load_cfg+0x35e>
10003b08:	200027b7          	lui	a5,0x20002
10003b0c:	0007a703          	lw	a4,0(a5) # 20002000 <g_otp_cfg+0x3c>
10003b10:	57fd                	li	a5,-1
10003b12:	20f70463          	beq	a4,a5,10003d1a <otp_load_cfg+0x376>
10003b16:	200027b7          	lui	a5,0x20002
10003b1a:	0047a703          	lw	a4,4(a5) # 20002004 <g_otp_cfg+0x40>
10003b1e:	57fd                	li	a5,-1
10003b20:	20f70c63          	beq	a4,a5,10003d38 <otp_load_cfg+0x394>
10003b24:	200027b7          	lui	a5,0x20002
10003b28:	0087a703          	lw	a4,8(a5) # 20002008 <g_otp_cfg+0x44>
10003b2c:	57fd                	li	a5,-1
10003b2e:	22f70963          	beq	a4,a5,10003d60 <otp_load_cfg+0x3bc>
10003b32:	8082                	ret
10003b34:	20002737          	lui	a4,0x20002
10003b38:	fc470713          	addi	a4,a4,-60 # 20001fc4 <g_otp_cfg>
10003b3c:	00274783          	lbu	a5,2(a4)
10003b40:	9bc1                	andi	a5,a5,-16
10003b42:	0037e793          	ori	a5,a5,3
10003b46:	00f70123          	sb	a5,2(a4)
10003b4a:	bdc1                	j	10003a1a <otp_load_cfg+0x76>
10003b4c:	200027b7          	lui	a5,0x20002
10003b50:	f8d00713          	li	a4,-115
10003b54:	fce78423          	sb	a4,-56(a5) # 20001fc8 <g_otp_cfg+0x4>
10003b58:	bdc9                	j	10003a2a <otp_load_cfg+0x86>
10003b5a:	200027b7          	lui	a5,0x20002
10003b5e:	fb700713          	li	a4,-73
10003b62:	fce78523          	sb	a4,-54(a5) # 20001fca <g_otp_cfg+0x6>
10003b66:	bdd1                	j	10003a3a <otp_load_cfg+0x96>
10003b68:	20002737          	lui	a4,0x20002
10003b6c:	fc470713          	addi	a4,a4,-60 # 20001fc4 <g_otp_cfg>
10003b70:	00875783          	lhu	a5,8(a4)
10003b74:	c007f793          	andi	a5,a5,-1024
10003b78:	1407e793          	ori	a5,a5,320
10003b7c:	00f71423          	sh	a5,8(a4)
10003b80:	b5e9                	j	10003a4a <otp_load_cfg+0xa6>
10003b82:	20002737          	lui	a4,0x20002
10003b86:	fc470713          	addi	a4,a4,-60 # 20001fc4 <g_otp_cfg>
10003b8a:	475c                	lw	a5,12(a4)
10003b8c:	76fd                	lui	a3,0xfffff
10003b8e:	8ff5                	and	a5,a5,a3
10003b90:	2587e793          	ori	a5,a5,600
10003b94:	fc0106b7          	lui	a3,0xfc010
10003b98:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003b9a:	8ff5                	and	a5,a5,a3
10003b9c:	02ab06b7          	lui	a3,0x2ab0
10003ba0:	8fd5                	or	a5,a5,a3
10003ba2:	c75c                	sw	a5,12(a4)
10003ba4:	bd55                	j	10003a58 <otp_load_cfg+0xb4>
10003ba6:	20002737          	lui	a4,0x20002
10003baa:	fc470713          	addi	a4,a4,-60 # 20001fc4 <g_otp_cfg>
10003bae:	4b1c                	lw	a5,16(a4)
10003bb0:	76fd                	lui	a3,0xfffff
10003bb2:	8ff5                	and	a5,a5,a3
10003bb4:	0c87e793          	ori	a5,a5,200
10003bb8:	fc0106b7          	lui	a3,0xfc010
10003bbc:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003bbe:	8ff5                	and	a5,a5,a3
10003bc0:	00e406b7          	lui	a3,0xe40
10003bc4:	8fd5                	or	a5,a5,a3
10003bc6:	cb1c                	sw	a5,16(a4)
10003bc8:	bd79                	j	10003a66 <otp_load_cfg+0xc2>
10003bca:	20002737          	lui	a4,0x20002
10003bce:	fc470713          	addi	a4,a4,-60 # 20001fc4 <g_otp_cfg>
10003bd2:	4b5c                	lw	a5,20(a4)
10003bd4:	76fd                	lui	a3,0xfffff
10003bd6:	8ff5                	and	a5,a5,a3
10003bd8:	4b07e793          	ori	a5,a5,1200
10003bdc:	fc0106b7          	lui	a3,0xfc010
10003be0:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003be2:	8ff5                	and	a5,a5,a3
10003be4:	02ab06b7          	lui	a3,0x2ab0
10003be8:	8fd5                	or	a5,a5,a3
10003bea:	cb5c                	sw	a5,20(a4)
10003bec:	b561                	j	10003a74 <otp_load_cfg+0xd0>
10003bee:	20002737          	lui	a4,0x20002
10003bf2:	fc470713          	addi	a4,a4,-60 # 20001fc4 <g_otp_cfg>
10003bf6:	4f1c                	lw	a5,24(a4)
10003bf8:	76fd                	lui	a3,0xfffff
10003bfa:	8ff5                	and	a5,a5,a3
10003bfc:	1907e793          	ori	a5,a5,400
10003c00:	fc0106b7          	lui	a3,0xfc010
10003c04:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003c06:	8ff5                	and	a5,a5,a3
10003c08:	00e406b7          	lui	a3,0xe40
10003c0c:	8fd5                	or	a5,a5,a3
10003c0e:	cf1c                	sw	a5,24(a4)
10003c10:	bd8d                	j	10003a82 <otp_load_cfg+0xde>
10003c12:	20002737          	lui	a4,0x20002
10003c16:	fc470713          	addi	a4,a4,-60 # 20001fc4 <g_otp_cfg>
10003c1a:	4f5c                	lw	a5,28(a4)
10003c1c:	76fd                	lui	a3,0xfffff
10003c1e:	8ff5                	and	a5,a5,a3
10003c20:	7087e793          	ori	a5,a5,1800
10003c24:	fc0106b7          	lui	a3,0xfc010
10003c28:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003c2a:	8ff5                	and	a5,a5,a3
10003c2c:	02ab06b7          	lui	a3,0x2ab0
10003c30:	8fd5                	or	a5,a5,a3
10003c32:	cf5c                	sw	a5,28(a4)
10003c34:	bdb1                	j	10003a90 <otp_load_cfg+0xec>
10003c36:	20002737          	lui	a4,0x20002
10003c3a:	fc470713          	addi	a4,a4,-60 # 20001fc4 <g_otp_cfg>
10003c3e:	531c                	lw	a5,32(a4)
10003c40:	76fd                	lui	a3,0xfffff
10003c42:	8ff5                	and	a5,a5,a3
10003c44:	2587e793          	ori	a5,a5,600
10003c48:	fc0106b7          	lui	a3,0xfc010
10003c4c:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003c4e:	8ff5                	and	a5,a5,a3
10003c50:	00e406b7          	lui	a3,0xe40
10003c54:	8fd5                	or	a5,a5,a3
10003c56:	d31c                	sw	a5,32(a4)
10003c58:	b599                	j	10003a9e <otp_load_cfg+0xfa>
10003c5a:	20002737          	lui	a4,0x20002
10003c5e:	fc470713          	addi	a4,a4,-60 # 20001fc4 <g_otp_cfg>
10003c62:	535c                	lw	a5,36(a4)
10003c64:	76fd                	lui	a3,0xfffff
10003c66:	8ff5                	and	a5,a5,a3
10003c68:	6685                	lui	a3,0x1
10003c6a:	96068693          	addi	a3,a3,-1696 # 960 <__STACK_SIZE+0x660>
10003c6e:	8fd5                	or	a5,a5,a3
10003c70:	fc0106b7          	lui	a3,0xfc010
10003c74:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003c76:	8ff5                	and	a5,a5,a3
10003c78:	02ab06b7          	lui	a3,0x2ab0
10003c7c:	8fd5                	or	a5,a5,a3
10003c7e:	d35c                	sw	a5,36(a4)
10003c80:	b535                	j	10003aac <otp_load_cfg+0x108>
10003c82:	20002737          	lui	a4,0x20002
10003c86:	fc470713          	addi	a4,a4,-60 # 20001fc4 <g_otp_cfg>
10003c8a:	571c                	lw	a5,40(a4)
10003c8c:	76fd                	lui	a3,0xfffff
10003c8e:	8ff5                	and	a5,a5,a3
10003c90:	3207e793          	ori	a5,a5,800
10003c94:	fc0106b7          	lui	a3,0xfc010
10003c98:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003c9a:	8ff5                	and	a5,a5,a3
10003c9c:	00e406b7          	lui	a3,0xe40
10003ca0:	8fd5                	or	a5,a5,a3
10003ca2:	d71c                	sw	a5,40(a4)
10003ca4:	bd19                	j	10003aba <otp_load_cfg+0x116>
10003ca6:	200027b7          	lui	a5,0x20002
10003caa:	fc478793          	addi	a5,a5,-60 # 20001fc4 <g_otp_cfg>
10003cae:	02c7d703          	lhu	a4,44(a5)
10003cb2:	3ff76713          	ori	a4,a4,1023
10003cb6:	02e79623          	sh	a4,44(a5)
10003cba:	bd01                	j	10003aca <otp_load_cfg+0x126>
10003cbc:	200027b7          	lui	a5,0x20002
10003cc0:	fc478793          	addi	a5,a5,-60 # 20001fc4 <g_otp_cfg>
10003cc4:	0307d703          	lhu	a4,48(a5)
10003cc8:	76fd                	lui	a3,0xfffff
10003cca:	8f75                	and	a4,a4,a3
10003ccc:	02e79823          	sh	a4,48(a5)
10003cd0:	b529                	j	10003ada <otp_load_cfg+0x136>
10003cd2:	200027b7          	lui	a5,0x20002
10003cd6:	fc478793          	addi	a5,a5,-60 # 20001fc4 <g_otp_cfg>
10003cda:	0327d703          	lhu	a4,50(a5)
10003cde:	76fd                	lui	a3,0xfffff
10003ce0:	8f75                	and	a4,a4,a3
10003ce2:	02e79923          	sh	a4,50(a5)
10003ce6:	b511                	j	10003aea <otp_load_cfg+0x146>
10003ce8:	20002737          	lui	a4,0x20002
10003cec:	fc470713          	addi	a4,a4,-60 # 20001fc4 <g_otp_cfg>
10003cf0:	03475783          	lhu	a5,52(a4)
10003cf4:	76fd                	lui	a3,0xfffff
10003cf6:	8ff5                	and	a5,a5,a3
10003cf8:	40c7e793          	ori	a5,a5,1036
10003cfc:	02f71a23          	sh	a5,52(a4)
10003d00:	bbed                	j	10003afa <otp_load_cfg+0x156>
10003d02:	20002737          	lui	a4,0x20002
10003d06:	fc470713          	addi	a4,a4,-60 # 20001fc4 <g_otp_cfg>
10003d0a:	5f1c                	lw	a5,56(a4)
10003d0c:	800006b7          	lui	a3,0x80000
10003d10:	8ff5                	and	a5,a5,a3
10003d12:	0357e793          	ori	a5,a5,53
10003d16:	df1c                	sw	a5,56(a4)
10003d18:	bbc5                	j	10003b08 <otp_load_cfg+0x164>
10003d1a:	20002737          	lui	a4,0x20002
10003d1e:	fc470713          	addi	a4,a4,-60 # 20001fc4 <g_otp_cfg>
10003d22:	5f5c                	lw	a5,60(a4)
10003d24:	800006b7          	lui	a3,0x80000
10003d28:	8ff5                	and	a5,a5,a3
10003d2a:	0003b6b7          	lui	a3,0x3b
10003d2e:	98068693          	addi	a3,a3,-1664 # 3a980 <hal_clock.c.df309dfa+0x22a64>
10003d32:	8fd5                	or	a5,a5,a3
10003d34:	df5c                	sw	a5,60(a4)
10003d36:	b3c5                	j	10003b16 <otp_load_cfg+0x172>
10003d38:	20002737          	lui	a4,0x20002
10003d3c:	fc470713          	addi	a4,a4,-60 # 20001fc4 <g_otp_cfg>
10003d40:	433c                	lw	a5,64(a4)
10003d42:	76fd                	lui	a3,0xfffff
10003d44:	8ff5                	and	a5,a5,a3
10003d46:	6685                	lui	a3,0x1
10003d48:	bb868693          	addi	a3,a3,-1096 # bb8 <__STACK_SIZE+0x8b8>
10003d4c:	8fd5                	or	a5,a5,a3
10003d4e:	fc0106b7          	lui	a3,0xfc010
10003d52:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003d54:	8ff5                	and	a5,a5,a3
10003d56:	035506b7          	lui	a3,0x3550
10003d5a:	8fd5                	or	a5,a5,a3
10003d5c:	c33c                	sw	a5,64(a4)
10003d5e:	b3d9                	j	10003b24 <otp_load_cfg+0x180>
10003d60:	20002737          	lui	a4,0x20002
10003d64:	fc470713          	addi	a4,a4,-60 # 20001fc4 <g_otp_cfg>
10003d68:	437c                	lw	a5,68(a4)
10003d6a:	76fd                	lui	a3,0xfffff
10003d6c:	8ff5                	and	a5,a5,a3
10003d6e:	7d07e793          	ori	a5,a5,2000
10003d72:	fc0106b7          	lui	a3,0xfc010
10003d76:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003d78:	8ff5                	and	a5,a5,a3
10003d7a:	023906b7          	lui	a3,0x2390
10003d7e:	8fd5                	or	a5,a5,a3
10003d80:	c37c                	sw	a5,68(a4)
10003d82:	8082                	ret

10003d84 <otp_apply_cfg>:
10003d84:	400807b7          	lui	a5,0x40080
10003d88:	1047a603          	lw	a2,260(a5) # 40080104 <__StackTop+0x2007c104>
10003d8c:	fffc4737          	lui	a4,0xfffc4
10003d90:	177d                	addi	a4,a4,-1 # fffc3fff <__StackTop+0xdffbffff>
10003d92:	8e79                	and	a2,a2,a4
10003d94:	20002737          	lui	a4,0x20002
10003d98:	fc470713          	addi	a4,a4,-60 # 20001fc4 <g_otp_cfg>
10003d9c:	00275683          	lhu	a3,2(a4)
10003da0:	8abd                	andi	a3,a3,15
10003da2:	06ba                	slli	a3,a3,0xe
10003da4:	8ed1                	or	a3,a3,a2
10003da6:	10d7a223          	sw	a3,260(a5)
10003daa:	1087a603          	lw	a2,264(a5)
10003dae:	76c1                	lui	a3,0xffff0
10003db0:	0ff68693          	addi	a3,a3,255 # ffff00ff <__StackTop+0xdffec0ff>
10003db4:	8e75                	and	a2,a2,a3
10003db6:	00474683          	lbu	a3,4(a4)
10003dba:	06a2                	slli	a3,a3,0x8
10003dbc:	8ed1                	or	a3,a3,a2
10003dbe:	10d7a423          	sw	a3,264(a5)
10003dc2:	10c7a603          	lw	a2,268(a5)
10003dc6:	76e1                	lui	a3,0xffff8
10003dc8:	07f68693          	addi	a3,a3,127 # ffff807f <__StackTop+0xdfff407f>
10003dcc:	8e75                	and	a2,a2,a3
10003dce:	00674683          	lbu	a3,6(a4)
10003dd2:	069e                	slli	a3,a3,0x7
10003dd4:	8ed1                	or	a3,a3,a2
10003dd6:	10d7a623          	sw	a3,268(a5)
10003dda:	1107a603          	lw	a2,272(a5)
10003dde:	ff0406b7          	lui	a3,0xff040
10003de2:	16fd                	addi	a3,a3,-1 # ff03ffff <__StackTop+0xdf03bfff>
10003de4:	8e75                	and	a2,a2,a3
10003de6:	5f14                	lw	a3,56(a4)
10003de8:	06ca                	slli	a3,a3,0x12
10003dea:	8ed1                	or	a3,a3,a2
10003dec:	10d7a823          	sw	a3,272(a5)
10003df0:	42002637          	lui	a2,0x42002
10003df4:	4614                	lw	a3,8(a2)
10003df6:	880007b7          	lui	a5,0x88000
10003dfa:	17fd                	addi	a5,a5,-1 # 87ffffff <__StackTop+0x67ffbfff>
10003dfc:	8efd                	and	a3,a3,a5
10003dfe:	431c                	lw	a5,0(a4)
10003e00:	8bbd                	andi	a5,a5,15
10003e02:	07ee                	slli	a5,a5,0x1b
10003e04:	8fd5                	or	a5,a5,a3
10003e06:	c61c                	sw	a5,8(a2)
10003e08:	8082                	ret

10003e0a <cal_autolen_pkt_desc_offset>:
10003e0a:	200027b7          	lui	a5,0x20002
10003e0e:	00078623          	sb	zero,12(a5) # 2000200c <autolen_pkt_desc_offset>
10003e12:	200027b7          	lui	a5,0x20002
10003e16:	0307c783          	lbu	a5,48(a5) # 20002030 <rf_2g4_mgr+0x1c>
10003e1a:	cf9d                	beqz	a5,10003e58 <cal_autolen_pkt_desc_offset+0x4e>
10003e1c:	200027b7          	lui	a5,0x20002
10003e20:	0317c783          	lbu	a5,49(a5) # 20002031 <rf_2g4_mgr+0x1d>
10003e24:	c791                	beqz	a5,10003e30 <cal_autolen_pkt_desc_offset+0x26>
10003e26:	200027b7          	lui	a5,0x20002
10003e2a:	4705                	li	a4,1
10003e2c:	00e78623          	sb	a4,12(a5) # 2000200c <autolen_pkt_desc_offset>
10003e30:	200027b7          	lui	a5,0x20002
10003e34:	00c78793          	addi	a5,a5,12 # 2000200c <autolen_pkt_desc_offset>
10003e38:	0007c703          	lbu	a4,0(a5)
10003e3c:	00170693          	addi	a3,a4,1
10003e40:	00d78023          	sb	a3,0(a5)
10003e44:	200027b7          	lui	a5,0x20002
10003e48:	0337c783          	lbu	a5,51(a5) # 20002033 <rf_2g4_mgr+0x1f>
10003e4c:	c791                	beqz	a5,10003e58 <cal_autolen_pkt_desc_offset+0x4e>
10003e4e:	0709                	addi	a4,a4,2
10003e50:	200027b7          	lui	a5,0x20002
10003e54:	00e78623          	sb	a4,12(a5) # 2000200c <autolen_pkt_desc_offset>
10003e58:	8082                	ret

10003e5a <RF_2G4_DescInit_Mode>:
10003e5a:	200027b7          	lui	a5,0x20002
10003e5e:	0a27c703          	lbu	a4,162(a5) # 200020a2 <rf_2g4_thld+0x2>
10003e62:	200027b7          	lui	a5,0x20002
10003e66:	0f878793          	addi	a5,a5,248 # 200020f8 <rf_common_desc_modem_rx>
10003e6a:	08f50c63          	beq	a0,a5,10003f02 <RF_2G4_DescInit_Mode+0xa8>
10003e6e:	420026b7          	lui	a3,0x42002
10003e72:	0c06a783          	lw	a5,192(a3) # 420020c0 <__StackTop+0x21ffe0c0>
10003e76:	07f7f793          	andi	a5,a5,127
10003e7a:	0cf6a023          	sw	a5,192(a3)
10003e7e:	200027b7          	lui	a5,0x20002
10003e82:	0167c783          	lbu	a5,22(a5) # 20002016 <rf_2g4_mgr+0x2>
10003e86:	46c5                	li	a3,17
10003e88:	cf95                	beqz	a5,10003ec4 <RF_2G4_DescInit_Mode+0x6a>
10003e8a:	4605                	li	a2,1
10003e8c:	04c78463          	beq	a5,a2,10003ed4 <RF_2G4_DescInit_Mode+0x7a>
10003e90:	08000793          	li	a5,128
10003e94:	42001637          	lui	a2,0x42001
10003e98:	00460593          	addi	a1,a2,4 # 42001004 <__StackTop+0x21ffd004>
10003e9c:	c10c                	sw	a1,0(a0)
10003e9e:	06c2                	slli	a3,a3,0x10
10003ea0:	6589                	lui	a1,0x2
10003ea2:	8ecd                	or	a3,a3,a1
10003ea4:	c154                	sw	a3,4(a0)
10003ea6:	08c60693          	addi	a3,a2,140
10003eaa:	c514                	sw	a3,8(a0)
10003eac:	0742                	slli	a4,a4,0x10
10003eae:	8f4d                	or	a4,a4,a1
10003eb0:	c558                	sw	a4,12(a0)
10003eb2:	05060613          	addi	a2,a2,80
10003eb6:	c910                	sw	a2,16(a0)
10003eb8:	07c2                	slli	a5,a5,0x10
10003eba:	8fcd                	or	a5,a5,a1
10003ebc:	0087e793          	ori	a5,a5,8
10003ec0:	c95c                	sw	a5,20(a0)
10003ec2:	8082                	ret
10003ec4:	46c5                	li	a3,17
10003ec6:	200027b7          	lui	a5,0x20002
10003eca:	0a07c703          	lbu	a4,160(a5) # 200020a0 <rf_2g4_thld>
10003ece:	08000793          	li	a5,128
10003ed2:	b7c9                	j	10003e94 <RF_2G4_DescInit_Mode+0x3a>
10003ed4:	420026b7          	lui	a3,0x42002
10003ed8:	0c06a703          	lw	a4,192(a3) # 420020c0 <__StackTop+0x21ffe0c0>
10003edc:	08076713          	ori	a4,a4,128
10003ee0:	0ce6a023          	sw	a4,192(a3)
10003ee4:	20002737          	lui	a4,0x20002
10003ee8:	0f870713          	addi	a4,a4,248 # 200020f8 <rf_common_desc_modem_rx>
10003eec:	468d                	li	a3,3
10003eee:	00e50363          	beq	a0,a4,10003ef4 <RF_2G4_DescInit_Mode+0x9a>
10003ef2:	86be                	mv	a3,a5
10003ef4:	200027b7          	lui	a5,0x20002
10003ef8:	0a17c703          	lbu	a4,161(a5) # 200020a1 <rf_2g4_thld+0x1>
10003efc:	08400793          	li	a5,132
10003f00:	bf51                	j	10003e94 <RF_2G4_DescInit_Mode+0x3a>
10003f02:	420026b7          	lui	a3,0x42002
10003f06:	0c06a783          	lw	a5,192(a3) # 420020c0 <__StackTop+0x21ffe0c0>
10003f0a:	07f7f793          	andi	a5,a5,127
10003f0e:	0cf6a023          	sw	a5,192(a3)
10003f12:	200027b7          	lui	a5,0x20002
10003f16:	0167c783          	lbu	a5,22(a5) # 20002016 <rf_2g4_mgr+0x2>
10003f1a:	4685                	li	a3,1
10003f1c:	f7bd                	bnez	a5,10003e8a <RF_2G4_DescInit_Mode+0x30>
10003f1e:	4685                	li	a3,1
10003f20:	b75d                	j	10003ec6 <RF_2G4_DescInit_Mode+0x6c>

10003f22 <RF_2G4_UpdateDesc_TxCommon>:
10003f22:	20002537          	lui	a0,0x20002
10003f26:	0a850513          	addi	a0,a0,168 # 200020a8 <rf_2g4_tx_pkt_desc>
10003f2a:	200027b7          	lui	a5,0x20002
10003f2e:	05078793          	addi	a5,a5,80 # 20002050 <rf_2g4_preamble>
10003f32:	c11c                	sw	a5,0(a0)
10003f34:	200026b7          	lui	a3,0x20002
10003f38:	01468693          	addi	a3,a3,20 # 20002014 <rf_2g4_mgr>
10003f3c:	0036c703          	lbu	a4,3(a3)
10003f40:	070e                	slli	a4,a4,0x3
10003f42:	177d                	addi	a4,a4,-1
10003f44:	0742                	slli	a4,a4,0x10
10003f46:	6605                	lui	a2,0x1
10003f48:	8f51                	or	a4,a4,a2
10003f4a:	c158                	sw	a4,4(a0)
10003f4c:	00468793          	addi	a5,a3,4
10003f50:	c51c                	sw	a5,8(a0)
10003f52:	00c6c783          	lbu	a5,12(a3)
10003f56:	078e                	slli	a5,a5,0x3
10003f58:	17fd                	addi	a5,a5,-1
10003f5a:	07c2                	slli	a5,a5,0x10
10003f5c:	8fd1                	or	a5,a5,a2
10003f5e:	c55c                	sw	a5,12(a0)
10003f60:	0521                	addi	a0,a0,8
10003f62:	8082                	ret

10003f64 <RF_2G4_UpdateDesc_TxPkt>:
10003f64:	1131                	addi	sp,sp,-20
10003f66:	c806                	sw	ra,16(sp)
10003f68:	c622                	sw	s0,12(sp)
10003f6a:	c426                	sw	s1,8(sp)
10003f6c:	20002437          	lui	s0,0x20002
10003f70:	01440413          	addi	s0,s0,20 # 20002014 <rf_2g4_mgr>
10003f74:	00f44783          	lbu	a5,15(s0)
10003f78:	079a                	slli	a5,a5,0x6
10003f7a:	0407f793          	andi	a5,a5,64
10003f7e:	c03e                	sw	a5,0(sp)
10003f80:	01244783          	lbu	a5,18(s0)
10003f84:	0792                	slli	a5,a5,0x4
10003f86:	8bc1                	andi	a5,a5,16
10003f88:	c23e                	sw	a5,4(sp)
10003f8a:	00179493          	slli	s1,a5,0x1
10003f8e:	3f51                	jal	10003f22 <RF_2G4_UpdateDesc_TxCommon>
10003f90:	00850713          	addi	a4,a0,8
10003f94:	505c                	lw	a5,36(s0)
10003f96:	0087d693          	srli	a3,a5,0x8
10003f9a:	02344603          	lbu	a2,35(s0)
10003f9e:	0ff7f793          	zext.b	a5,a5
10003fa2:	07a2                	slli	a5,a5,0x8
10003fa4:	8fd1                	or	a5,a5,a2
10003fa6:	40f687b3          	sub	a5,a3,a5
10003faa:	200026b7          	lui	a3,0x20002
10003fae:	0af69223          	sh	a5,164(a3) # 200020a4 <rf_2g4_trans_len>
10003fb2:	01c44783          	lbu	a5,28(s0)
10003fb6:	c7b5                	beqz	a5,10004022 <RF_2G4_UpdateDesc_TxPkt+0xbe>
10003fb8:	200027b7          	lui	a5,0x20002
10003fbc:	0317c783          	lbu	a5,49(a5) # 20002031 <rf_2g4_mgr+0x1d>
10003fc0:	c79d                	beqz	a5,10003fee <RF_2G4_UpdateDesc_TxPkt+0x8a>
10003fc2:	20002737          	lui	a4,0x20002
10003fc6:	01470713          	addi	a4,a4,20 # 20002014 <rf_2g4_mgr>
10003fca:	01e70793          	addi	a5,a4,30
10003fce:	c51c                	sw	a5,8(a0)
10003fd0:	01d74783          	lbu	a5,29(a4)
10003fd4:	17fd                	addi	a5,a5,-1
10003fd6:	07c2                	slli	a5,a5,0x10
10003fd8:	01174703          	lbu	a4,17(a4)
10003fdc:	8f45                	or	a4,a4,s1
10003fde:	8fd9                	or	a5,a5,a4
10003fe0:	4702                	lw	a4,0(sp)
10003fe2:	8fd9                	or	a5,a5,a4
10003fe4:	6705                	lui	a4,0x1
10003fe6:	8fd9                	or	a5,a5,a4
10003fe8:	c55c                	sw	a5,12(a0)
10003fea:	01050713          	addi	a4,a0,16
10003fee:	200027b7          	lui	a5,0x20002
10003ff2:	0a478793          	addi	a5,a5,164 # 200020a4 <rf_2g4_trans_len>
10003ff6:	c31c                	sw	a5,0(a4)
10003ff8:	200026b7          	lui	a3,0x20002
10003ffc:	01468693          	addi	a3,a3,20 # 20002014 <rf_2g4_mgr>
10004000:	01c6c783          	lbu	a5,28(a3)
10004004:	17fd                	addi	a5,a5,-1
10004006:	07c2                	slli	a5,a5,0x10
10004008:	0116c603          	lbu	a2,17(a3)
1000400c:	8e45                	or	a2,a2,s1
1000400e:	8fd1                	or	a5,a5,a2
10004010:	4602                	lw	a2,0(sp)
10004012:	8fd1                	or	a5,a5,a2
10004014:	6605                	lui	a2,0x1
10004016:	8fd1                	or	a5,a5,a2
10004018:	c35c                	sw	a5,4(a4)
1000401a:	01f6c783          	lbu	a5,31(a3)
1000401e:	ebb9                	bnez	a5,10004074 <RF_2G4_UpdateDesc_TxPkt+0x110>
10004020:	0721                	addi	a4,a4,8 # 1008 <__STACK_SIZE+0xd08>
10004022:	200026b7          	lui	a3,0x20002
10004026:	01468693          	addi	a3,a3,20 # 20002014 <rf_2g4_mgr>
1000402a:	0236c603          	lbu	a2,35(a3)
1000402e:	0246c783          	lbu	a5,36(a3)
10004032:	07a2                	slli	a5,a5,0x8
10004034:	8fd1                	or	a5,a5,a2
10004036:	20002637          	lui	a2,0x20002
1000403a:	01062603          	lw	a2,16(a2) # 20002010 <rf_2g4_fifo>
1000403e:	97b2                	add	a5,a5,a2
10004040:	c31c                	sw	a5,0(a4)
10004042:	200027b7          	lui	a5,0x20002
10004046:	0a47d783          	lhu	a5,164(a5) # 200020a4 <rf_2g4_trans_len>
1000404a:	078e                	slli	a5,a5,0x3
1000404c:	17fd                	addi	a5,a5,-1
1000404e:	07c2                	slli	a5,a5,0x10
10004050:	0116c683          	lbu	a3,17(a3)
10004054:	8cd5                	or	s1,s1,a3
10004056:	8fc5                	or	a5,a5,s1
10004058:	4692                	lw	a3,4(sp)
1000405a:	8fd5                	or	a5,a5,a3
1000405c:	4682                	lw	a3,0(sp)
1000405e:	8fd5                	or	a5,a5,a3
10004060:	6685                	lui	a3,0x1
10004062:	8fd5                	or	a5,a5,a3
10004064:	0087e793          	ori	a5,a5,8
10004068:	c35c                	sw	a5,4(a4)
1000406a:	40c2                	lw	ra,16(sp)
1000406c:	4432                	lw	s0,12(sp)
1000406e:	44a2                	lw	s1,8(sp)
10004070:	0151                	addi	sp,sp,20
10004072:	8082                	ret
10004074:	200026b7          	lui	a3,0x20002
10004078:	01468693          	addi	a3,a3,20 # 20002014 <rf_2g4_mgr>
1000407c:	02068793          	addi	a5,a3,32
10004080:	c71c                	sw	a5,8(a4)
10004082:	01f6c783          	lbu	a5,31(a3)
10004086:	17fd                	addi	a5,a5,-1
10004088:	07c2                	slli	a5,a5,0x10
1000408a:	0116c683          	lbu	a3,17(a3)
1000408e:	8ec5                	or	a3,a3,s1
10004090:	8fd5                	or	a5,a5,a3
10004092:	4682                	lw	a3,0(sp)
10004094:	8fd5                	or	a5,a5,a3
10004096:	6685                	lui	a3,0x1
10004098:	8fd5                	or	a5,a5,a3
1000409a:	c75c                	sw	a5,12(a4)
1000409c:	0741                	addi	a4,a4,16
1000409e:	b751                	j	10004022 <RF_2G4_UpdateDesc_TxPkt+0xbe>

100040a0 <reverse8>:
100040a0:	00151793          	slli	a5,a0,0x1
100040a4:	8505                	srai	a0,a0,0x1
100040a6:	05557713          	andi	a4,a0,85
100040aa:	0aa7f513          	andi	a0,a5,170
100040ae:	8d59                	or	a0,a0,a4
100040b0:	00251793          	slli	a5,a0,0x2
100040b4:	8509                	srai	a0,a0,0x2
100040b6:	03357513          	andi	a0,a0,51
100040ba:	0cc7f793          	andi	a5,a5,204
100040be:	8d5d                	or	a0,a0,a5
100040c0:	00451793          	slli	a5,a0,0x4
100040c4:	8111                	srli	a0,a0,0x4
100040c6:	8d5d                	or	a0,a0,a5
100040c8:	0ff57513          	zext.b	a0,a0
100040cc:	8082                	ret

100040ce <omw_svc_2g4_set_phy_divisor>:
100040ce:	87aa                	mv	a5,a0
100040d0:	e111                	bnez	a0,100040d4 <omw_svc_2g4_set_phy_divisor+0x6>
100040d2:	4785                	li	a5,1
100040d4:	0ff7f793          	zext.b	a5,a5
100040d8:	20002737          	lui	a4,0x20002
100040dc:	01674683          	lbu	a3,22(a4) # 20002016 <rf_2g4_mgr+0x2>
100040e0:	4705                	li	a4,1
100040e2:	04d77163          	bgeu	a4,a3,10004124 <omw_svc_2g4_set_phy_divisor+0x56>
100040e6:	00279713          	slli	a4,a5,0x2
100040ea:	973e                	add	a4,a4,a5
100040ec:	0746                	slli	a4,a4,0x11
100040ee:	6695                	lui	a3,0x5
100040f0:	06a1                	addi	a3,a3,8 # 5008 <__RAM_SIZE+0x1008>
100040f2:	8f55                	or	a4,a4,a3
100040f4:	200006b7          	lui	a3,0x20000
100040f8:	3ae6ac23          	sw	a4,952(a3) # 200003b8 <rf_common_desc_tx_end_delay+0x4>
100040fc:	4705                	li	a4,1
100040fe:	02a77b63          	bgeu	a4,a0,10004134 <omw_svc_2g4_set_phy_divisor+0x66>
10004102:	0ff78693          	addi	a3,a5,255
10004106:	42001737          	lui	a4,0x42001
1000410a:	06d71823          	sh	a3,112(a4) # 42001070 <__StackTop+0x21ffd070>
1000410e:	42000737          	lui	a4,0x42000
10004112:	4685                	li	a3,1
10004114:	0cd707a3          	sb	a3,207(a4) # 420000cf <__StackTop+0x21ffc0cf>
10004118:	6741                	lui	a4,0x10
1000411a:	97ba                	add	a5,a5,a4
1000411c:	42000737          	lui	a4,0x42000
10004120:	cf7c                	sw	a5,92(a4)
10004122:	8082                	ret
10004124:	00279713          	slli	a4,a5,0x2
10004128:	973e                	add	a4,a4,a5
1000412a:	0742                	slli	a4,a4,0x10
1000412c:	6695                	lui	a3,0x5
1000412e:	06a1                	addi	a3,a3,8 # 5008 <__RAM_SIZE+0x1008>
10004130:	8f55                	or	a4,a4,a3
10004132:	b7c9                	j	100040f4 <omw_svc_2g4_set_phy_divisor+0x26>
10004134:	42001737          	lui	a4,0x42001
10004138:	06071823          	sh	zero,112(a4) # 42001070 <__StackTop+0x21ffd070>
1000413c:	42000737          	lui	a4,0x42000
10004140:	0c0707a3          	sb	zero,207(a4) # 420000cf <__StackTop+0x21ffc0cf>
10004144:	bfd1                	j	10004118 <omw_svc_2g4_set_phy_divisor+0x4a>

10004146 <RF_2G4_PrepareStart>:
10004146:	1151                	addi	sp,sp,-12
10004148:	c406                	sw	ra,8(sp)
1000414a:	c222                	sw	s0,4(sp)
1000414c:	c026                	sw	s1,0(sp)
1000414e:	20002437          	lui	s0,0x20002
10004152:	01440413          	addi	s0,s0,20 # 20002014 <rf_2g4_mgr>
10004156:	00244703          	lbu	a4,2(s0)
1000415a:	100057b7          	lui	a5,0x10005
1000415e:	5fc78793          	addi	a5,a5,1532 # 100055fc <freq_ratios>
10004162:	97ba                	add	a5,a5,a4
10004164:	0007c503          	lbu	a0,0(a5)
10004168:	379d                	jal	100040ce <omw_svc_2g4_set_phy_divisor>
1000416a:	4048                	lw	a0,4(s0)
1000416c:	0fffd097          	auipc	ra,0xfffd
10004170:	b7c080e7          	jalr	-1156(ra) # 20000ce8 <omw_svc_2g4_set_access_word>
10004174:	01344783          	lbu	a5,19(s0)
10004178:	420004b7          	lui	s1,0x42000
1000417c:	ccdc                	sw	a5,28(s1)
1000417e:	485c                	lw	a5,20(s0)
10004180:	d09c                	sw	a5,32(s1)
10004182:	4c1c                	lw	a5,24(s0)
10004184:	d0dc                	sw	a5,36(s1)
10004186:	01c44783          	lbu	a5,28(s0)
1000418a:	04f48a23          	sb	a5,84(s1) # 42000054 <__StackTop+0x21ffc054>
1000418e:	20002537          	lui	a0,0x20002
10004192:	11050513          	addi	a0,a0,272 # 20002110 <rf_common_desc_modem_tx>
10004196:	31d1                	jal	10003e5a <RF_2G4_DescInit_Mode>
10004198:	20002537          	lui	a0,0x20002
1000419c:	0f850513          	addi	a0,a0,248 # 200020f8 <rf_common_desc_modem_rx>
100041a0:	396d                	jal	10003e5a <RF_2G4_DescInit_Mode>
100041a2:	01044783          	lbu	a5,16(s0)
100041a6:	00f49a23          	sh	a5,20(s1)
100041aa:	00045583          	lhu	a1,0(s0)
100041ae:	20000537          	lui	a0,0x20000
100041b2:	55050513          	addi	a0,a0,1360 # 20000550 <rf_common_desc_tx_setfreq>
100041b6:	0fffd097          	auipc	ra,0xfffd
100041ba:	094080e7          	jalr	148(ra) # 2000124a <RADIO_CommonDescInit_SetFreq>
100041be:	00045583          	lhu	a1,0(s0)
100041c2:	20000537          	lui	a0,0x20000
100041c6:	4c050513          	addi	a0,a0,1216 # 200004c0 <rf_common_desc_rx_setfreq>
100041ca:	0fffd097          	auipc	ra,0xfffd
100041ce:	080080e7          	jalr	128(ra) # 2000124a <RADIO_CommonDescInit_SetFreq>
100041d2:	200007b7          	lui	a5,0x20000
100041d6:	26478793          	addi	a5,a5,612 # 20000264 <rf_2g4_common_desc_pll_delay>
100041da:	0047d703          	lhu	a4,4(a5)
100041de:	001e06b7          	lui	a3,0x1e0
100041e2:	8f55                	or	a4,a4,a3
100041e4:	c3d8                	sw	a4,4(a5)
100041e6:	20000737          	lui	a4,0x20000
100041ea:	200027b7          	lui	a5,0x20002
100041ee:	0a878793          	addi	a5,a5,168 # 200020a8 <rf_2g4_tx_pkt_desc>
100041f2:	2ef72a23          	sw	a5,756(a4) # 200002f4 <rf_call_desc_list_tx_process+0x38>
100041f6:	20000737          	lui	a4,0x20000
100041fa:	200027b7          	lui	a5,0x20002
100041fe:	06078793          	addi	a5,a5,96 # 20002060 <rf_2g4_rx_pkt_desc>
10004202:	28f72e23          	sw	a5,668(a4) # 2000029c <rf_call_desc_list_rx_process+0x30>
10004206:	4cbc                	lw	a5,88(s1)
10004208:	83a1                	srli	a5,a5,0x8
1000420a:	8b85                	andi	a5,a5,1
1000420c:	00444703          	lbu	a4,4(s0)
10004210:	8b05                	andi	a4,a4,1
10004212:	05500693          	li	a3,85
10004216:	02e78f63          	beq	a5,a4,10004254 <RF_2G4_PrepareStart+0x10e>
1000421a:	200027b7          	lui	a5,0x20002
1000421e:	0177c703          	lbu	a4,23(a5) # 20002017 <rf_2g4_mgr+0x3>
10004222:	cb19                	beqz	a4,10004238 <RF_2G4_PrepareStart+0xf2>
10004224:	200027b7          	lui	a5,0x20002
10004228:	05078793          	addi	a5,a5,80 # 20002050 <rf_2g4_preamble>
1000422c:	973e                	add	a4,a4,a5
1000422e:	00d78023          	sb	a3,0(a5)
10004232:	0785                	addi	a5,a5,1
10004234:	fee79de3          	bne	a5,a4,1000422e <RF_2G4_PrepareStart+0xe8>
10004238:	200027b7          	lui	a5,0x20002
1000423c:	01478793          	addi	a5,a5,20 # 20002014 <rf_2g4_mgr>
10004240:	4705                	li	a4,1
10004242:	02e787a3          	sb	a4,47(a5)
10004246:	02078823          	sb	zero,48(a5)
1000424a:	40a2                	lw	ra,8(sp)
1000424c:	4412                	lw	s0,4(sp)
1000424e:	4482                	lw	s1,0(sp)
10004250:	0131                	addi	sp,sp,12
10004252:	8082                	ret
10004254:	0aa00693          	li	a3,170
10004258:	b7c9                	j	1000421a <RF_2G4_PrepareStart+0xd4>

1000425a <RF_2G4_UpdateDesc_RxPkt>:
1000425a:	1131                	addi	sp,sp,-20
1000425c:	c806                	sw	ra,16(sp)
1000425e:	c622                	sw	s0,12(sp)
10004260:	c426                	sw	s1,8(sp)
10004262:	200024b7          	lui	s1,0x20002
10004266:	01448493          	addi	s1,s1,20 # 20002014 <rf_2g4_mgr>
1000426a:	00f4c783          	lbu	a5,15(s1)
1000426e:	079a                	slli	a5,a5,0x6
10004270:	0407f793          	andi	a5,a5,64
10004274:	c03e                	sw	a5,0(sp)
10004276:	0124c403          	lbu	s0,18(s1)
1000427a:	0412                	slli	s0,s0,0x4
1000427c:	8841                	andi	s0,s0,16
1000427e:	00141713          	slli	a4,s0,0x1
10004282:	c23a                	sw	a4,4(sp)
10004284:	44c8                	lw	a0,12(s1)
10004286:	8121                	srli	a0,a0,0x8
10004288:	0542                	slli	a0,a0,0x10
1000428a:	8141                	srli	a0,a0,0x10
1000428c:	0fffd097          	auipc	ra,0xfffd
10004290:	a46080e7          	jalr	-1466(ra) # 20000cd2 <omw_svc_2g4_update_rx_to>
10004294:	200027b7          	lui	a5,0x20002
10004298:	6711                	lui	a4,0x4
1000429a:	06e7a623          	sw	a4,108(a5) # 2000206c <rf_2g4_rx_pkt_desc+0xc>
1000429e:	01c4c683          	lbu	a3,28(s1)
100042a2:	c2e1                	beqz	a3,10004362 <RF_2G4_UpdateDesc_RxPkt+0x108>
100042a4:	200027b7          	lui	a5,0x20002
100042a8:	0317c703          	lbu	a4,49(a5) # 20002031 <rf_2g4_mgr+0x1d>
100042ac:	cb05                	beqz	a4,100042dc <RF_2G4_UpdateDesc_RxPkt+0x82>
100042ae:	200027b7          	lui	a5,0x20002
100042b2:	06078793          	addi	a5,a5,96 # 20002060 <rf_2g4_rx_pkt_desc>
100042b6:	20002637          	lui	a2,0x20002
100042ba:	01460613          	addi	a2,a2,20 # 20002014 <rf_2g4_mgr>
100042be:	01e60593          	addi	a1,a2,30
100042c2:	cb8c                	sw	a1,16(a5)
100042c4:	177d                	addi	a4,a4,-1 # 3fff <__STACK_SIZE+0x3cff>
100042c6:	0742                	slli	a4,a4,0x10
100042c8:	01164603          	lbu	a2,17(a2)
100042cc:	8f51                	or	a4,a4,a2
100042ce:	4602                	lw	a2,0(sp)
100042d0:	8f51                	or	a4,a4,a2
100042d2:	4612                	lw	a2,4(sp)
100042d4:	8f51                	or	a4,a4,a2
100042d6:	cbd8                	sw	a4,20(a5)
100042d8:	07e1                	addi	a5,a5,24
100042da:	a029                	j	100042e4 <RF_2G4_UpdateDesc_RxPkt+0x8a>
100042dc:	200027b7          	lui	a5,0x20002
100042e0:	07078793          	addi	a5,a5,112 # 20002070 <rf_2g4_rx_pkt_desc+0x10>
100042e4:	20002737          	lui	a4,0x20002
100042e8:	01470713          	addi	a4,a4,20 # 20002014 <rf_2g4_mgr>
100042ec:	02570613          	addi	a2,a4,37
100042f0:	c390                	sw	a2,0(a5)
100042f2:	01174603          	lbu	a2,17(a4)
100042f6:	4582                	lw	a1,0(sp)
100042f8:	8dd1                	or	a1,a1,a2
100042fa:	4512                	lw	a0,4(sp)
100042fc:	8dc9                	or	a1,a1,a0
100042fe:	16fd                	addi	a3,a3,-1 # 1dffff <__ROM_SIZE+0x19ffff>
10004300:	06c2                	slli	a3,a3,0x10
10004302:	8ecd                	or	a3,a3,a1
10004304:	1006e693          	ori	a3,a3,256
10004308:	c3d4                	sw	a3,4(a5)
1000430a:	01f74703          	lbu	a4,31(a4)
1000430e:	ef1d                	bnez	a4,1000434c <RF_2G4_UpdateDesc_RxPkt+0xf2>
10004310:	07a1                	addi	a5,a5,8
10004312:	20002737          	lui	a4,0x20002
10004316:	01072703          	lw	a4,16(a4) # 20002010 <rf_2g4_fifo>
1000431a:	c398                	sw	a4,0(a5)
1000431c:	20002737          	lui	a4,0x20002
10004320:	03472703          	lw	a4,52(a4) # 20002034 <rf_2g4_mgr+0x20>
10004324:	8321                	srli	a4,a4,0x8
10004326:	0742                	slli	a4,a4,0x10
10004328:	4692                	lw	a3,4(sp)
1000432a:	8e55                	or	a2,a2,a3
1000432c:	8f51                	or	a4,a4,a2
1000432e:	4682                	lw	a3,0(sp)
10004330:	8f55                	or	a4,a4,a3
10004332:	8c59                	or	s0,s0,a4
10004334:	20046413          	ori	s0,s0,512
10004338:	c3c0                	sw	s0,4(a5)
1000433a:	43d8                	lw	a4,4(a5)
1000433c:	00876713          	ori	a4,a4,8
10004340:	c3d8                	sw	a4,4(a5)
10004342:	40c2                	lw	ra,16(sp)
10004344:	4432                	lw	s0,12(sp)
10004346:	44a2                	lw	s1,8(sp)
10004348:	0151                	addi	sp,sp,20
1000434a:	8082                	ret
1000434c:	200026b7          	lui	a3,0x20002
10004350:	03468693          	addi	a3,a3,52 # 20002034 <rf_2g4_mgr+0x20>
10004354:	c794                	sw	a3,8(a5)
10004356:	177d                	addi	a4,a4,-1
10004358:	0742                	slli	a4,a4,0x10
1000435a:	8dd9                	or	a1,a1,a4
1000435c:	c7cc                	sw	a1,12(a5)
1000435e:	07c1                	addi	a5,a5,16
10004360:	bf4d                	j	10004312 <RF_2G4_UpdateDesc_RxPkt+0xb8>
10004362:	200027b7          	lui	a5,0x20002
10004366:	06078793          	addi	a5,a5,96 # 20002060 <rf_2g4_rx_pkt_desc>
1000436a:	20002737          	lui	a4,0x20002
1000436e:	01072703          	lw	a4,16(a4) # 20002010 <rf_2g4_fifo>
10004372:	cb98                	sw	a4,16(a5)
10004374:	200026b7          	lui	a3,0x20002
10004378:	01468693          	addi	a3,a3,20 # 20002014 <rf_2g4_mgr>
1000437c:	52d8                	lw	a4,36(a3)
1000437e:	8321                	srli	a4,a4,0x8
10004380:	0742                	slli	a4,a4,0x10
10004382:	8341                	srli	a4,a4,0x10
10004384:	070e                	slli	a4,a4,0x3
10004386:	177d                	addi	a4,a4,-1
10004388:	0742                	slli	a4,a4,0x10
1000438a:	0116c683          	lbu	a3,17(a3)
1000438e:	8f55                	or	a4,a4,a3
10004390:	8c59                	or	s0,s0,a4
10004392:	4702                	lw	a4,0(sp)
10004394:	8c59                	or	s0,s0,a4
10004396:	4712                	lw	a4,4(sp)
10004398:	8c59                	or	s0,s0,a4
1000439a:	cbc0                	sw	s0,20(a5)
1000439c:	07c1                	addi	a5,a5,16
1000439e:	bf71                	j	1000433a <RF_2G4_UpdateDesc_RxPkt+0xe0>

100043a0 <omw_svc_2g4_init>:
100043a0:	1151                	addi	sp,sp,-12
100043a2:	c406                	sw	ra,8(sp)
100043a4:	85aa                	mv	a1,a0
100043a6:	200027b7          	lui	a5,0x20002
100043aa:	0a078793          	addi	a5,a5,160 # 200020a0 <rf_2g4_thld>
100043ae:	4709                	li	a4,2
100043b0:	00e78023          	sb	a4,0(a5)
100043b4:	00e780a3          	sb	a4,1(a5)
100043b8:	00e78123          	sb	a4,2(a5)
100043bc:	00e781a3          	sb	a4,3(a5)
100043c0:	03b00613          	li	a2,59
100043c4:	20002537          	lui	a0,0x20002
100043c8:	01450513          	addi	a0,a0,20 # 20002014 <rf_2g4_mgr>
100043cc:	42d000ef          	jal	10004ff8 <memcpy>
100043d0:	3c2d                	jal	10003e0a <cal_autolen_pkt_desc_offset>
100043d2:	40a2                	lw	ra,8(sp)
100043d4:	0131                	addi	sp,sp,12
100043d6:	8082                	ret

100043d8 <omw_rf_init>:
100043d8:	1151                	addi	sp,sp,-12
100043da:	c406                	sw	ra,8(sp)
100043dc:	420006b7          	lui	a3,0x42000
100043e0:	6605                	lui	a2,0x1
100043e2:	70160793          	addi	a5,a2,1793 # 1701 <__STACK_SIZE+0x1401>
100043e6:	10f69023          	sh	a5,256(a3) # 42000100 <__StackTop+0x21ffc100>
100043ea:	478d                	li	a5,3
100043ec:	06f68023          	sb	a5,96(a3)
100043f0:	e08007b7          	lui	a5,0xe0800
100043f4:	43d8                	lw	a4,4(a5)
100043f6:	8355                	srli	a4,a4,0x15
100043f8:	00f77793          	andi	a5,a4,15
100043fc:	4721                	li	a4,8
100043fe:	8f1d                	sub	a4,a4,a5
10004400:	e08015b7          	lui	a1,0xe0801
10004404:	04b5c783          	lbu	a5,75(a1) # e080104b <__StackTop+0xc07fd04b>
10004408:	0ff7f513          	zext.b	a0,a5
1000440c:	0ff00793          	li	a5,255
10004410:	00e797b3          	sll	a5,a5,a4
10004414:	fff7c793          	not	a5,a5
10004418:	8fe9                	and	a5,a5,a0
1000441a:	4511                	li	a0,4
1000441c:	00e51733          	sll	a4,a0,a4
10004420:	8fd9                	or	a5,a5,a4
10004422:	0ff7f793          	zext.b	a5,a5
10004426:	04f585a3          	sb	a5,75(a1)
1000442a:	0495c783          	lbu	a5,73(a1)
1000442e:	0ff7f793          	zext.b	a5,a5
10004432:	0017e793          	ori	a5,a5,1
10004436:	04f584a3          	sb	a5,73(a1)
1000443a:	02f00713          	li	a4,47
1000443e:	0ce6a623          	sw	a4,204(a3)
10004442:	77fd                	lui	a5,0xfffff
10004444:	70078793          	addi	a5,a5,1792 # fffff700 <__StackTop+0xdfffb700>
10004448:	00f69423          	sh	a5,8(a3)
1000444c:	420017b7          	lui	a5,0x42001
10004450:	a0160613          	addi	a2,a2,-1535
10004454:	db90                	sw	a2,48(a5)
10004456:	0ca68723          	sb	a0,206(a3)
1000445a:	02c00713          	li	a4,44
1000445e:	10e79023          	sh	a4,256(a5) # 42001100 <__StackTop+0x21ffd100>
10004462:	24ad                	jal	100046cc <RF_OnChip_Init>
10004464:	40a2                	lw	ra,8(sp)
10004466:	0131                	addi	sp,sp,12
10004468:	8082                	ret

1000446a <rf_get_ad_pll_counter>:
1000446a:	1131                	addi	sp,sp,-20
1000446c:	c806                	sw	ra,16(sp)
1000446e:	c622                	sw	s0,12(sp)
10004470:	c426                	sw	s1,8(sp)
10004472:	c02a                	sw	a0,0(sp)
10004474:	c22e                	sw	a1,4(sp)
10004476:	4415                	li	s0,5
10004478:	4481                	li	s1,0
1000447a:	400006b7          	lui	a3,0x40000
1000447e:	1846a783          	lw	a5,388(a3) # 40000184 <__StackTop+0x1fffc184>
10004482:	7741                	lui	a4,0xffff0
10004484:	8ff9                	and	a5,a5,a4
10004486:	4712                	lw	a4,4(sp)
10004488:	8fd9                	or	a5,a5,a4
1000448a:	18f6a223          	sw	a5,388(a3)
1000448e:	4502                	lw	a0,0(sp)
10004490:	0fffd097          	auipc	ra,0xfffd
10004494:	efe080e7          	jalr	-258(ra) # 2000138e <_rf_kvco_read_y>
10004498:	94aa                	add	s1,s1,a0
1000449a:	147d                	addi	s0,s0,-1
1000449c:	fc79                	bnez	s0,1000447a <rf_get_ad_pll_counter+0x10>
1000449e:	4515                	li	a0,5
100044a0:	02a4d533          	divu	a0,s1,a0
100044a4:	40c2                	lw	ra,16(sp)
100044a6:	4432                	lw	s0,12(sp)
100044a8:	44a2                	lw	s1,8(sp)
100044aa:	0151                	addi	sp,sp,20
100044ac:	8082                	ret

100044ae <omw_set_gpadc_busy>:
100044ae:	c141                	beqz	a0,1000452e <omw_set_gpadc_busy+0x80>
100044b0:	400806b7          	lui	a3,0x40080
100044b4:	1046a703          	lw	a4,260(a3) # 40080104 <__StackTop+0x2007c104>
100044b8:	200027b7          	lui	a5,0x20002
100044bc:	12e7a823          	sw	a4,304(a5) # 20002130 <bk_0x40080104>
100044c0:	42002737          	lui	a4,0x42002
100044c4:	4350                	lw	a2,4(a4)
100044c6:	200027b7          	lui	a5,0x20002
100044ca:	12c7aa23          	sw	a2,308(a5) # 20002134 <bk_0x42002004>
100044ce:	4710                	lw	a2,8(a4)
100044d0:	200027b7          	lui	a5,0x20002
100044d4:	12c7ac23          	sw	a2,312(a5) # 20002138 <bk_0x42002008>
100044d8:	471c                	lw	a5,8(a4)
100044da:	880005b7          	lui	a1,0x88000
100044de:	15fd                	addi	a1,a1,-1 # 87ffffff <__StackTop+0x67ffbfff>
100044e0:	8dfd                	and	a1,a1,a5
100044e2:	20002637          	lui	a2,0x20002
100044e6:	fc460613          	addi	a2,a2,-60 # 20001fc4 <g_otp_cfg>
100044ea:	421c                	lw	a5,0(a2)
100044ec:	8bbd                	andi	a5,a5,15
100044ee:	07ee                	slli	a5,a5,0x1b
100044f0:	8fcd                	or	a5,a5,a1
100044f2:	c71c                	sw	a5,8(a4)
100044f4:	1046a783          	lw	a5,260(a3)
100044f8:	fffc45b7          	lui	a1,0xfffc4
100044fc:	15fd                	addi	a1,a1,-1 # fffc3fff <__StackTop+0xdffbffff>
100044fe:	8dfd                	and	a1,a1,a5
10004500:	00265783          	lhu	a5,2(a2)
10004504:	8bbd                	andi	a5,a5,15
10004506:	07ba                	slli	a5,a5,0xe
10004508:	8fcd                	or	a5,a5,a1
1000450a:	10f6a223          	sw	a5,260(a3)
1000450e:	1046a783          	lw	a5,260(a3)
10004512:	7679                	lui	a2,0xffffe
10004514:	0ff60613          	addi	a2,a2,255 # ffffe0ff <__StackTop+0xdfffa0ff>
10004518:	8ff1                	and	a5,a5,a2
1000451a:	6007e793          	ori	a5,a5,1536
1000451e:	10f6a223          	sw	a5,260(a3)
10004522:	435c                	lw	a5,4(a4)
10004524:	3017e793          	ori	a5,a5,769
10004528:	c35c                	sw	a5,4(a4)
1000452a:	4505                	li	a0,1
1000452c:	8082                	ret
1000452e:	200027b7          	lui	a5,0x20002
10004532:	1387a703          	lw	a4,312(a5) # 20002138 <bk_0x42002008>
10004536:	420027b7          	lui	a5,0x42002
1000453a:	c798                	sw	a4,8(a5)
1000453c:	20002737          	lui	a4,0x20002
10004540:	13472703          	lw	a4,308(a4) # 20002134 <bk_0x42002004>
10004544:	c3d8                	sw	a4,4(a5)
10004546:	200027b7          	lui	a5,0x20002
1000454a:	1307a703          	lw	a4,304(a5) # 20002130 <bk_0x40080104>
1000454e:	400807b7          	lui	a5,0x40080
10004552:	10e7a223          	sw	a4,260(a5) # 40080104 <__StackTop+0x2007c104>
10004556:	bfd1                	j	1000452a <omw_set_gpadc_busy+0x7c>

10004558 <omw_rf_set_tx_pwr_lvl>:
10004558:	200027b7          	lui	a5,0x20002
1000455c:	15d78783          	lb	a5,349(a5) # 2000215d <g_rf_cfg+0x9>
10004560:	953e                	add	a0,a0,a5
10004562:	57a5                	li	a5,-23
10004564:	00f55363          	bge	a0,a5,1000456a <omw_rf_set_tx_pwr_lvl+0x12>
10004568:	5525                	li	a0,-23
1000456a:	47b5                	li	a5,13
1000456c:	00a7d363          	bge	a5,a0,10004572 <omw_rf_set_tx_pwr_lvl+0x1a>
10004570:	4535                	li	a0,13
10004572:	01750793          	addi	a5,a0,23
10004576:	0ff7f793          	zext.b	a5,a5
1000457a:	20002737          	lui	a4,0x20002
1000457e:	15674683          	lbu	a3,342(a4) # 20002156 <g_rf_cfg+0x2>
10004582:	01968593          	addi	a1,a3,25
10004586:	0ff5f593          	zext.b	a1,a1
1000458a:	02100713          	li	a4,33
1000458e:	4601                	li	a2,0
10004590:	00f77d63          	bgeu	a4,a5,100045aa <omw_rf_set_tx_pwr_lvl+0x52>
10004594:	fde78713          	addi	a4,a5,-34
10004598:	00171613          	slli	a2,a4,0x1
1000459c:	20000737          	lui	a4,0x20000
100045a0:	63470713          	addi	a4,a4,1588 # 20000634 <rf_pwr_lvl_map_1>
100045a4:	9732                	add	a4,a4,a2
100045a6:	00075603          	lhu	a2,0(a4)
100045aa:	00561713          	slli	a4,a2,0x5
100045ae:	80077713          	andi	a4,a4,-2048
100045b2:	03f67613          	andi	a2,a2,63
100045b6:	8e59                	or	a2,a2,a4
100045b8:	00168713          	addi	a4,a3,1
100045bc:	072e                	slli	a4,a4,0xb
100045be:	06be                	slli	a3,a3,0xf
100045c0:	8ecd                	or	a3,a3,a1
100045c2:	8ed9                	or	a3,a3,a4
100045c4:	00c68733          	add	a4,a3,a2
100045c8:	00179693          	slli	a3,a5,0x1
100045cc:	200007b7          	lui	a5,0x20000
100045d0:	5e878793          	addi	a5,a5,1512 # 200005e8 <rf_pwr_lvl_map_0>
100045d4:	97b6                	add	a5,a5,a3
100045d6:	0007d783          	lhu	a5,0(a5)
100045da:	420026b7          	lui	a3,0x42002
100045de:	08c6a583          	lw	a1,140(a3) # 4200208c <__StackTop+0x21ffe08c>
100045e2:	03f7f613          	andi	a2,a5,63
100045e6:	fffc0537          	lui	a0,0xfffc0
100045ea:	7c050513          	addi	a0,a0,1984 # fffc07c0 <__StackTop+0xdffbc7c0>
100045ee:	8de9                	and	a1,a1,a0
100045f0:	8e4d                	or	a2,a2,a1
100045f2:	0796                	slli	a5,a5,0x5
100045f4:	8007f793          	andi	a5,a5,-2048
100045f8:	8fd1                	or	a5,a5,a2
100045fa:	08f6a623          	sw	a5,140(a3)
100045fe:	469c                	lw	a5,8(a3)
10004600:	fff80637          	lui	a2,0xfff80
10004604:	7c060613          	addi	a2,a2,1984 # fff807c0 <__StackTop+0xdff7c7c0>
10004608:	8ff1                	and	a5,a5,a2
1000460a:	8fd9                	or	a5,a5,a4
1000460c:	c69c                	sw	a5,8(a3)
1000460e:	200007b7          	lui	a5,0x20000
10004612:	55078793          	addi	a5,a5,1360 # 20000550 <rf_common_desc_tx_setfreq>
10004616:	00b75693          	srli	a3,a4,0xb
1000461a:	8abd                	andi	a3,a3,15
1000461c:	06ce                	slli	a3,a3,0x13
1000461e:	5bcc                	lw	a1,52(a5)
10004620:	ff010637          	lui	a2,0xff010
10004624:	167d                	addi	a2,a2,-1 # ff00ffff <__StackTop+0xdf00bfff>
10004626:	8df1                	and	a1,a1,a2
10004628:	8ecd                	or	a3,a3,a1
1000462a:	dbd4                	sw	a3,52(a5)
1000462c:	00f75693          	srli	a3,a4,0xf
10004630:	8a85                	andi	a3,a3,1
10004632:	06de                	slli	a3,a3,0x17
10004634:	5fcc                	lw	a1,60(a5)
10004636:	8df1                	and	a1,a1,a2
10004638:	8ecd                	or	a3,a3,a1
1000463a:	dfd4                	sw	a3,60(a5)
1000463c:	000706b7          	lui	a3,0x70
10004640:	8f75                	and	a4,a4,a3
10004642:	43f4                	lw	a3,68(a5)
10004644:	8e75                	and	a2,a2,a3
10004646:	8f51                	or	a4,a4,a2
10004648:	c3f8                	sw	a4,68(a5)
1000464a:	4501                	li	a0,0
1000464c:	8082                	ret

1000464e <PMU_OnChip_Init>:
1000464e:	1151                	addi	sp,sp,-12
10004650:	c406                	sw	ra,8(sp)
10004652:	21a5                	jal	10004aba <omw_rf_cal>
10004654:	400807b7          	lui	a5,0x40080
10004658:	1107a703          	lw	a4,272(a5) # 40080110 <__StackTop+0x2007c110>
1000465c:	00776713          	ori	a4,a4,7
10004660:	10e7a823          	sw	a4,272(a5)
10004664:	6725                	lui	a4,0x9
10004666:	64270713          	addi	a4,a4,1602 # 9642 <dev_iic.c.48e60a8a+0x438>
1000466a:	d3b8                	sw	a4,96(a5)
1000466c:	6719                	lui	a4,0x6
1000466e:	bab70713          	addi	a4,a4,-1109 # 5bab <__RAM_SIZE+0x1bab>
10004672:	10e7a623          	sw	a4,268(a5)
10004676:	21290737          	lui	a4,0x21290
1000467a:	177d                	addi	a4,a4,-1 # 2128ffff <__StackTop+0x128bfff>
1000467c:	c798                	sw	a4,8(a5)
1000467e:	1107a703          	lw	a4,272(a5)
10004682:	ff0386b7          	lui	a3,0xff038
10004686:	7ff68693          	addi	a3,a3,2047 # ff0387ff <__StackTop+0xdf0347ff>
1000468a:	8f75                	and	a4,a4,a3
1000468c:	00d046b7          	lui	a3,0xd04
10004690:	8f55                	or	a4,a4,a3
10004692:	10e7a823          	sw	a4,272(a5)
10004696:	40a2                	lw	ra,8(sp)
10004698:	0131                	addi	sp,sp,12
1000469a:	8082                	ret

1000469c <Radio_OnChip_Set_Freq_Sw>:
1000469c:	0505                	addi	a0,a0,1
1000469e:	4719                	li	a4,6
100046a0:	02e547b3          	div	a5,a0,a4
100046a4:	0c878793          	addi	a5,a5,200
100046a8:	07d2                	slli	a5,a5,0x14
100046aa:	02e56533          	rem	a0,a0,a4
100046ae:	0002b737          	lui	a4,0x2b
100046b2:	aaa70713          	addi	a4,a4,-1366 # 2aaaa <hal_clock.c.df309dfa+0x12b8e>
100046b6:	02e50533          	mul	a0,a0,a4
100046ba:	8fc9                	or	a5,a5,a0
100046bc:	8385                	srli	a5,a5,0x1
100046be:	80000737          	lui	a4,0x80000
100046c2:	8fd9                	or	a5,a5,a4
100046c4:	42001737          	lui	a4,0x42001
100046c8:	d35c                	sw	a5,36(a4)
100046ca:	8082                	ret

100046cc <RF_OnChip_Init>:
100046cc:	fcc10113          	addi	sp,sp,-52
100046d0:	d806                	sw	ra,48(sp)
100046d2:	d622                	sw	s0,44(sp)
100046d4:	d426                	sw	s1,40(sp)
100046d6:	0fffd097          	auipc	ra,0xfffd
100046da:	014080e7          	jalr	20(ra) # 200016ea <RF_OnChip_Base_Init>
100046de:	200025b7          	lui	a1,0x20002
100046e2:	15458593          	addi	a1,a1,340 # 20002154 <g_rf_cfg>
100046e6:	0025c703          	lbu	a4,2(a1)
100046ea:	20000537          	lui	a0,0x20000
100046ee:	4b050513          	addi	a0,a0,1200 # 200004b0 <rf_common_desc_rftx_on>
100046f2:	4154                	lw	a3,4(a0)
100046f4:	ff0107b7          	lui	a5,0xff010
100046f8:	17fd                	addi	a5,a5,-1 # ff00ffff <__StackTop+0xdf00bfff>
100046fa:	8efd                	and	a3,a3,a5
100046fc:	01970613          	addi	a2,a4,25 # 42001019 <__StackTop+0x21ffd019>
10004700:	0ff67613          	zext.b	a2,a2
10004704:	0642                	slli	a2,a2,0x10
10004706:	8ed1                	or	a3,a3,a2
10004708:	c154                	sw	a3,4(a0)
1000470a:	20000637          	lui	a2,0x20000
1000470e:	4a060613          	addi	a2,a2,1184 # 200004a0 <rf_common_desc_rftx_off>
10004712:	4254                	lw	a3,4(a2)
10004714:	8efd                	and	a3,a3,a5
10004716:	0055c503          	lbu	a0,5(a1)
1000471a:	0542                	slli	a0,a0,0x10
1000471c:	8ec9                	or	a3,a3,a0
1000471e:	c254                	sw	a3,4(a2)
10004720:	20000537          	lui	a0,0x20000
10004724:	55050613          	addi	a2,a0,1360 # 20000550 <rf_common_desc_tx_setfreq>
10004728:	4674                	lw	a3,76(a2)
1000472a:	8efd                	and	a3,a3,a5
1000472c:	0065c303          	lbu	t1,6(a1)
10004730:	0342                	slli	t1,t1,0x10
10004732:	0066e6b3          	or	a3,a3,t1
10004736:	c674                	sw	a3,76(a2)
10004738:	00170393          	addi	t2,a4,1
1000473c:	0ff3f693          	zext.b	a3,t2
10004740:	03462303          	lw	t1,52(a2)
10004744:	00f37333          	and	t1,t1,a5
10004748:	00168293          	addi	t0,a3,1 # d04001 <__ROM_SIZE+0xcc4001>
1000474c:	02ce                	slli	t0,t0,0x13
1000474e:	00536333          	or	t1,t1,t0
10004752:	02662a23          	sw	t1,52(a2)
10004756:	03c62283          	lw	t0,60(a2)
1000475a:	00f2f2b3          	and	t0,t0,a5
1000475e:	01769413          	slli	s0,a3,0x17
10004762:	00ff0337          	lui	t1,0xff0
10004766:	00647433          	and	s0,s0,t1
1000476a:	0082e2b3          	or	t0,t0,s0
1000476e:	02562e23          	sw	t0,60(a2)
10004772:	04462283          	lw	t0,68(a2)
10004776:	00f2f2b3          	and	t0,t0,a5
1000477a:	8285                	srli	a3,a3,0x1
1000477c:	06c2                	slli	a3,a3,0x10
1000477e:	00d2e6b3          	or	a3,t0,a3
10004782:	c274                	sw	a3,68(a2)
10004784:	200006b7          	lui	a3,0x20000
10004788:	4c068693          	addi	a3,a3,1216 # 200004c0 <rf_common_desc_rx_setfreq>
1000478c:	0346a283          	lw	t0,52(a3)
10004790:	00f2f2b3          	and	t0,t0,a5
10004794:	03ce                	slli	t2,t2,0x13
10004796:	0072e2b3          	or	t0,t0,t2
1000479a:	0256aa23          	sw	t0,52(a3)
1000479e:	03c6a283          	lw	t0,60(a3)
100047a2:	00f2f2b3          	and	t0,t0,a5
100047a6:	01771393          	slli	t2,a4,0x17
100047aa:	0063f3b3          	and	t2,t2,t1
100047ae:	0072e2b3          	or	t0,t0,t2
100047b2:	0256ae23          	sw	t0,60(a3)
100047b6:	0446a283          	lw	t0,68(a3)
100047ba:	00f2f2b3          	and	t0,t0,a5
100047be:	00175393          	srli	t2,a4,0x1
100047c2:	03c2                	slli	t2,t2,0x10
100047c4:	0072e2b3          	or	t0,t0,t2
100047c8:	0456a223          	sw	t0,68(a3)
100047cc:	1779                	addi	a4,a4,-2
100047ce:	0ff77713          	zext.b	a4,a4
100047d2:	200006b7          	lui	a3,0x20000
100047d6:	48068693          	addi	a3,a3,1152 # 20000480 <rf_common_desc_rfrx_on>
100047da:	00c6a283          	lw	t0,12(a3)
100047de:	00f2f2b3          	and	t0,t0,a5
100047e2:	01771393          	slli	t2,a4,0x17
100047e6:	0063f3b3          	and	t2,t2,t1
100047ea:	0072e2b3          	or	t0,t0,t2
100047ee:	0056a623          	sw	t0,12(a3)
100047f2:	0146a283          	lw	t0,20(a3)
100047f6:	00f2f2b3          	and	t0,t0,a5
100047fa:	8305                	srli	a4,a4,0x1
100047fc:	0742                	slli	a4,a4,0x10
100047fe:	00e2e733          	or	a4,t0,a4
10004802:	cad8                	sw	a4,20(a3)
10004804:	0035c703          	lbu	a4,3(a1)
10004808:	200006b7          	lui	a3,0x20000
1000480c:	46068693          	addi	a3,a3,1120 # 20000460 <rf_common_desc_rfrx_off>
10004810:	42cc                	lw	a1,4(a3)
10004812:	8dfd                	and	a1,a1,a5
10004814:	01771293          	slli	t0,a4,0x17
10004818:	0062f333          	and	t1,t0,t1
1000481c:	0065e333          	or	t1,a1,t1
10004820:	0066a223          	sw	t1,4(a3)
10004824:	46cc                	lw	a1,12(a3)
10004826:	8fed                	and	a5,a5,a1
10004828:	8305                	srli	a4,a4,0x1
1000482a:	0742                	slli	a4,a4,0x10
1000482c:	8f5d                	or	a4,a4,a5
1000482e:	c6d8                	sw	a4,12(a3)
10004830:	42001737          	lui	a4,0x42001
10004834:	4b3c                	lw	a5,80(a4)
10004836:	0207e793          	ori	a5,a5,32
1000483a:	cb3c                	sw	a5,80(a4)
1000483c:	6785                	lui	a5,0x1
1000483e:	40778793          	addi	a5,a5,1031 # 1407 <__STACK_SIZE+0x1107>
10004842:	02f11223          	sh	a5,36(sp)
10004846:	02100793          	li	a5,33
1000484a:	02f10323          	sb	a5,38(sp)
1000484e:	420027b7          	lui	a5,0x42002
10004852:	60600713          	li	a4,1542
10004856:	cbd8                	sw	a4,20(a5)
10004858:	400006b7          	lui	a3,0x40000
1000485c:	1846a783          	lw	a5,388(a3) # 40000184 <__StackTop+0x1fffc184>
10004860:	7701                	lui	a4,0xfffe0
10004862:	8ff9                	and	a5,a5,a4
10004864:	6741                	lui	a4,0x10
10004866:	20070713          	addi	a4,a4,512 # 10200 <driver_gpio.c.1b47d5f9+0xc2a>
1000486a:	8fd9                	or	a5,a5,a4
1000486c:	18f6a223          	sw	a5,388(a3)
10004870:	8660b7b7          	lui	a5,0x8660b
10004874:	53878793          	addi	a5,a5,1336 # 8660b538 <__StackTop+0x66607538>
10004878:	c21c                	sw	a5,0(a2)
1000487a:	55050513          	addi	a0,a0,1360
1000487e:	0fffd097          	auipc	ra,0xfffd
10004882:	bac080e7          	jalr	-1108(ra) # 2000142a <start_await_dma>
10004886:	200027b7          	lui	a5,0x20002
1000488a:	14078793          	addi	a5,a5,320 # 20002140 <g_hp>
1000488e:	cc3e                	sw	a5,24(sp)
10004890:	105c                	addi	a5,sp,36
10004892:	ce3e                	sw	a5,28(sp)
10004894:	6785                	lui	a5,0x1
10004896:	80078793          	addi	a5,a5,-2048 # 800 <__STACK_SIZE+0x500>
1000489a:	d03e                	sw	a5,32(sp)
1000489c:	a29d                	j	10004a02 <RF_OnChip_Init+0x336>
1000489e:	4789                	li	a5,2
100048a0:	4702                	lw	a4,0(sp)
100048a2:	12e7c463          	blt	a5,a4,100049ca <RF_OnChip_Init+0x2fe>
100048a6:	47f2                	lw	a5,28(sp)
100048a8:	0007c503          	lbu	a0,0(a5)
100048ac:	3bc5                	jal	1000469c <Radio_OnChip_Set_Freq_Sw>
100048ae:	42002437          	lui	s0,0x42002
100048b2:	00042c23          	sw	zero,24(s0) # 42002018 <__StackTop+0x21ffe018>
100048b6:	4785                	li	a5,1
100048b8:	cc1c                	sw	a5,24(s0)
100048ba:	470d                	li	a4,3
100048bc:	cc18                	sw	a4,24(s0)
100048be:	cc1c                	sw	a5,24(s0)
100048c0:	0c800513          	li	a0,200
100048c4:	0fffc097          	auipc	ra,0xfffc
100048c8:	3da080e7          	jalr	986(ra) # 20000c9e <delay_us>
100048cc:	4c5c                	lw	a5,28(s0)
100048ce:	0002c737          	lui	a4,0x2c
100048d2:	8fd9                	or	a5,a5,a4
100048d4:	cc5c                	sw	a5,28(s0)
100048d6:	67a5                	lui	a5,0x9
100048d8:	80278793          	addi	a5,a5,-2046 # 8802 <feature.c.38f453e4+0x511>
100048dc:	0cf42a23          	sw	a5,212(s0)
100048e0:	4c5c                	lw	a5,28(s0)
100048e2:	83b9                	srli	a5,a5,0xe
100048e4:	8b8d                	andi	a5,a5,3
100048e6:	5702                	lw	a4,32(sp)
100048e8:	00f714b3          	sll	s1,a4,a5
100048ec:	01049713          	slli	a4,s1,0x10
100048f0:	8341                	srli	a4,a4,0x10
100048f2:	19c00593          	li	a1,412
100048f6:	c23a                	sw	a4,4(sp)
100048f8:	853a                	mv	a0,a4
100048fa:	3e85                	jal	1000446a <rf_get_ad_pll_counter>
100048fc:	c42a                	sw	a0,8(sp)
100048fe:	26400593          	li	a1,612
10004902:	4512                	lw	a0,4(sp)
10004904:	369d                	jal	1000446a <rf_get_ad_pll_counter>
10004906:	4c5c                	lw	a5,28(s0)
10004908:	7701                	lui	a4,0xfffe0
1000490a:	177d                	addi	a4,a4,-1 # fffdffff <__StackTop+0xdffdbfff>
1000490c:	8ff9                	and	a5,a5,a4
1000490e:	cc5c                	sw	a5,28(s0)
10004910:	67a5                	lui	a5,0x9
10004912:	81978793          	addi	a5,a5,-2023 # 8819 <feature.c.38f453e4+0x528>
10004916:	0cf42a23          	sw	a5,212(s0)
1000491a:	47a2                	lw	a5,8(sp)
1000491c:	8d1d                	sub	a0,a0,a5
1000491e:	00151793          	slli	a5,a0,0x1
10004922:	953e                	add	a0,a0,a5
10004924:	050a                	slli	a0,a0,0x2
10004926:	00549713          	slli	a4,s1,0x5
1000492a:	8f05                	sub	a4,a4,s1
1000492c:	070a                	slli	a4,a4,0x2
1000492e:	9726                	add	a4,a4,s1
10004930:	02a75733          	divu	a4,a4,a0
10004934:	4329                	li	t1,10
10004936:	026777b3          	remu	a5,a4,t1
1000493a:	0057b793          	sltiu	a5,a5,5
1000493e:	0017c793          	xori	a5,a5,1
10004942:	02675733          	divu	a4,a4,t1
10004946:	973e                	add	a4,a4,a5
10004948:	0ff77713          	zext.b	a4,a4
1000494c:	4462                	lw	s0,24(sp)
1000494e:	85a2                	mv	a1,s0
10004950:	00e40123          	sb	a4,2(s0)
10004954:	0fa00793          	li	a5,250
10004958:	02f487b3          	mul	a5,s1,a5
1000495c:	02a7d7b3          	divu	a5,a5,a0
10004960:	0267f6b3          	remu	a3,a5,t1
10004964:	0056b693          	sltiu	a3,a3,5
10004968:	0016c693          	xori	a3,a3,1
1000496c:	0267d7b3          	divu	a5,a5,t1
10004970:	97b6                	add	a5,a5,a3
10004972:	0ff7f693          	zext.b	a3,a5
10004976:	00d40023          	sb	a3,0(s0)
1000497a:	1f400793          	li	a5,500
1000497e:	02f487b3          	mul	a5,s1,a5
10004982:	02a7d7b3          	divu	a5,a5,a0
10004986:	0267f633          	remu	a2,a5,t1
1000498a:	00563613          	sltiu	a2,a2,5
1000498e:	00164613          	xori	a2,a2,1
10004992:	0267d7b3          	divu	a5,a5,t1
10004996:	97b2                	add	a5,a5,a2
10004998:	0ff7f793          	zext.b	a5,a5
1000499c:	00f400a3          	sb	a5,1(s0)
100049a0:	fc068613          	addi	a2,a3,-64
100049a4:	0ff67613          	zext.b	a2,a2
100049a8:	03f00513          	li	a0,63
100049ac:	eec569e3          	bltu	a0,a2,1000489e <RF_OnChip_Init+0x1d2>
100049b0:	4632                	lw	a2,12(sp)
100049b2:	96b2                	add	a3,a3,a2
100049b4:	c636                	sw	a3,12(sp)
100049b6:	46c2                	lw	a3,16(sp)
100049b8:	97b6                	add	a5,a5,a3
100049ba:	c83e                	sw	a5,16(sp)
100049bc:	47d2                	lw	a5,20(sp)
100049be:	97ba                	add	a5,a5,a4
100049c0:	ca3e                	sw	a5,20(sp)
100049c2:	4782                	lw	a5,0(sp)
100049c4:	0785                	addi	a5,a5,1
100049c6:	c03e                	sw	a5,0(sp)
100049c8:	bdd9                	j	1000489e <RF_OnChip_Init+0x1d2>
100049ca:	478d                	li	a5,3
100049cc:	4732                	lw	a4,12(sp)
100049ce:	02f75733          	divu	a4,a4,a5
100049d2:	00e58023          	sb	a4,0(a1)
100049d6:	4742                	lw	a4,16(sp)
100049d8:	02f75733          	divu	a4,a4,a5
100049dc:	00e580a3          	sb	a4,1(a1)
100049e0:	4752                	lw	a4,20(sp)
100049e2:	02f757b3          	divu	a5,a4,a5
100049e6:	00f58123          	sb	a5,2(a1)
100049ea:	47e2                	lw	a5,24(sp)
100049ec:	078d                	addi	a5,a5,3
100049ee:	cc3e                	sw	a5,24(sp)
100049f0:	4772                	lw	a4,28(sp)
100049f2:	0705                	addi	a4,a4,1
100049f4:	ce3a                	sw	a4,28(sp)
100049f6:	20002737          	lui	a4,0x20002
100049fa:	14970713          	addi	a4,a4,329 # 20002149 <g_hp+0x9>
100049fe:	00e78763          	beq	a5,a4,10004a0c <RF_OnChip_Init+0x340>
10004a02:	c002                	sw	zero,0(sp)
10004a04:	ca02                	sw	zero,20(sp)
10004a06:	c802                	sw	zero,16(sp)
10004a08:	c602                	sw	zero,12(sp)
10004a0a:	bd71                	j	100048a6 <RF_OnChip_Init+0x1da>
10004a0c:	20000537          	lui	a0,0x20000
10004a10:	4a050513          	addi	a0,a0,1184 # 200004a0 <rf_common_desc_rftx_off>
10004a14:	0fffd097          	auipc	ra,0xfffd
10004a18:	a16080e7          	jalr	-1514(ra) # 2000142a <start_await_dma>
10004a1c:	40000737          	lui	a4,0x40000
10004a20:	18472783          	lw	a5,388(a4) # 40000184 <__StackTop+0x1fffc184>
10004a24:	7681                	lui	a3,0xfffe0
10004a26:	8ff5                	and	a5,a5,a3
10004a28:	2007e793          	ori	a5,a5,512
10004a2c:	18f72223          	sw	a5,388(a4)
10004a30:	420027b7          	lui	a5,0x42002
10004a34:	471d                	li	a4,7
10004a36:	cbd8                	sw	a4,20(a5)
10004a38:	0fffd097          	auipc	ra,0xfffd
10004a3c:	9a6080e7          	jalr	-1626(ra) # 200013de <trigger_gpadc_temp_sampling>
10004a40:	4529                	li	a0,10
10004a42:	0fffc097          	auipc	ra,0xfffc
10004a46:	25c080e7          	jalr	604(ra) # 20000c9e <delay_us>
10004a4a:	400407b7          	lui	a5,0x40040
10004a4e:	57f8                	lw	a4,108(a5)
10004a50:	200027b7          	lui	a5,0x20002
10004a54:	14e78e23          	sb	a4,348(a5) # 2000215c <g_rf_cfg+0x8>
10004a58:	2829                	jal	10004a72 <disable_gpadc>
10004a5a:	0fffd097          	auipc	ra,0xfffd
10004a5e:	d4a080e7          	jalr	-694(ra) # 200017a4 <RF_OnChip_Cali_Cfg>
10004a62:	4501                	li	a0,0
10004a64:	3cd5                	jal	10004558 <omw_rf_set_tx_pwr_lvl>
10004a66:	50c2                	lw	ra,48(sp)
10004a68:	5432                	lw	s0,44(sp)
10004a6a:	54a2                	lw	s1,40(sp)
10004a6c:	03410113          	addi	sp,sp,52
10004a70:	8082                	ret

10004a72 <disable_gpadc>:
10004a72:	420027b7          	lui	a5,0x42002
10004a76:	0e87a703          	lw	a4,232(a5) # 420020e8 <__StackTop+0x21ffe0e8>
10004a7a:	9b79                	andi	a4,a4,-2
10004a7c:	0ee7a423          	sw	a4,232(a5)
10004a80:	40040737          	lui	a4,0x40040
10004a84:	00072023          	sw	zero,0(a4) # 40040000 <__StackTop+0x2003c000>
10004a88:	43d8                	lw	a4,4(a5)
10004a8a:	9b79                	andi	a4,a4,-2
10004a8c:	c3d8                	sw	a4,4(a5)
10004a8e:	8082                	ret

10004a90 <get_vtrim>:
10004a90:	c609                	beqz	a2,10004a9a <get_vtrim+0xa>
10004a92:	479d                	li	a5,7
10004a94:	00a7d363          	bge	a5,a0,10004a9a <get_vtrim+0xa>
10004a98:	1541                	addi	a0,a0,-16
10004a9a:	952e                	add	a0,a0,a1
10004a9c:	00c54663          	blt	a0,a2,10004aa8 <get_vtrim+0x18>
10004aa0:	063d                	addi	a2,a2,15
10004aa2:	00c55363          	bge	a0,a2,10004aa8 <get_vtrim+0x18>
10004aa6:	862a                	mv	a2,a0
10004aa8:	0641                	addi	a2,a2,16
10004aaa:	41f65513          	srai	a0,a2,0x1f
10004aae:	8171                	srli	a0,a0,0x1c
10004ab0:	962a                	add	a2,a2,a0
10004ab2:	8a3d                	andi	a2,a2,15
10004ab4:	40a60533          	sub	a0,a2,a0
10004ab8:	8082                	ret

10004aba <omw_rf_cal>:
10004aba:	1131                	addi	sp,sp,-20
10004abc:	c806                	sw	ra,16(sp)
10004abe:	c622                	sw	s0,12(sp)
10004ac0:	c426                	sw	s1,8(sp)
10004ac2:	200027b7          	lui	a5,0x20002
10004ac6:	ff37c703          	lbu	a4,-13(a5) # 20001ff3 <g_otp_cfg+0x2f>
10004aca:	8b3d                	andi	a4,a4,15
10004acc:	479d                	li	a5,7
10004ace:	0ee7fb63          	bgeu	a5,a4,10004bc4 <omw_rf_cal+0x10a>
10004ad2:	ff070793          	addi	a5,a4,-16
10004ad6:	0ff7f693          	zext.b	a3,a5
10004ada:	200025b7          	lui	a1,0x20002
10004ade:	15458593          	addi	a1,a1,340 # 20002154 <g_rf_cfg>
10004ae2:	00f585a3          	sb	a5,11(a1)
10004ae6:	1755                	addi	a4,a4,-11
10004ae8:	0ff77613          	zext.b	a2,a4
10004aec:	00c581a3          	sb	a2,3(a1)
10004af0:	0f000713          	li	a4,240
10004af4:	0ec77463          	bgeu	a4,a2,10004bdc <omw_rf_cal+0x122>
10004af8:	4701                	li	a4,0
10004afa:	20002637          	lui	a2,0x20002
10004afe:	14e60b23          	sb	a4,342(a2) # 20002156 <g_rf_cfg+0x2>
10004b02:	00378713          	addi	a4,a5,3
10004b06:	0706                	slli	a4,a4,0x1
10004b08:	0ff77713          	zext.b	a4,a4
10004b0c:	0f000613          	li	a2,240
10004b10:	4581                	li	a1,0
10004b12:	00e66963          	bltu	a2,a4,10004b24 <omw_rf_cal+0x6a>
10004b16:	85ba                	mv	a1,a4
10004b18:	467d                	li	a2,31
10004b1a:	00e67363          	bgeu	a2,a4,10004b20 <omw_rf_cal+0x66>
10004b1e:	45fd                	li	a1,31
10004b20:	0ff5f593          	zext.b	a1,a1
10004b24:	20002637          	lui	a2,0x20002
10004b28:	15460613          	addi	a2,a2,340 # 20002154 <g_rf_cfg>
10004b2c:	00b60223          	sb	a1,4(a2)
10004b30:	00169713          	slli	a4,a3,0x1
10004b34:	0ff77713          	zext.b	a4,a4
10004b38:	00770693          	addi	a3,a4,7
10004b3c:	00d602a3          	sb	a3,5(a2)
10004b40:	07b1                	addi	a5,a5,12
10004b42:	0786                	slli	a5,a5,0x1
10004b44:	00f60323          	sb	a5,6(a2)
10004b48:	0715                	addi	a4,a4,5
10004b4a:	00e603a3          	sb	a4,7(a2)
10004b4e:	200027b7          	lui	a5,0x20002
10004b52:	ff07a783          	lw	a5,-16(a5) # 20001ff0 <g_otp_cfg+0x2c>
10004b56:	83d1                	srli	a5,a5,0x14
10004b58:	8bbd                	andi	a5,a5,15
10004b5a:	471d                	li	a4,7
10004b5c:	08f77863          	bgeu	a4,a5,10004bec <omw_rf_cal+0x132>
10004b60:	17c1                	addi	a5,a5,-16
10004b62:	01879493          	slli	s1,a5,0x18
10004b66:	84e1                	srai	s1,s1,0x18
10004b68:	20002437          	lui	s0,0x20002
10004b6c:	15440413          	addi	s0,s0,340 # 20002154 <g_rf_cfg>
10004b70:	00940523          	sb	s1,10(s0)
10004b74:	200027b7          	lui	a5,0x20002
10004b78:	fc478793          	addi	a5,a5,-60 # 20001fc4 <g_otp_cfg>
10004b7c:	c03e                	sw	a5,0(sp)
10004b7e:	4398                	lw	a4,0(a5)
10004b80:	4601                	li	a2,0
10004b82:	85a6                	mv	a1,s1
10004b84:	c23a                	sw	a4,4(sp)
10004b86:	00f77513          	andi	a0,a4,15
10004b8a:	3719                	jal	10004a90 <get_vtrim>
10004b8c:	00a40023          	sb	a0,0(s0)
10004b90:	4712                	lw	a4,4(sp)
10004b92:	01075513          	srli	a0,a4,0x10
10004b96:	5661                	li	a2,-8
10004b98:	85a6                	mv	a1,s1
10004b9a:	893d                	andi	a0,a0,15
10004b9c:	3dd5                	jal	10004a90 <get_vtrim>
10004b9e:	00a400a3          	sb	a0,1(s0)
10004ba2:	478d                	li	a5,3
10004ba4:	00f404a3          	sb	a5,9(s0)
10004ba8:	4782                	lw	a5,0(sp)
10004baa:	5bd0                	lw	a2,52(a5)
10004bac:	0652                	slli	a2,a2,0x14
10004bae:	8251                	srli	a2,a2,0x14
10004bb0:	100057b7          	lui	a5,0x10005
10004bb4:	60878793          	addi	a5,a5,1544 # 10005608 <rssi_thresholds>
10004bb8:	00c78593          	addi	a1,a5,12
10004bbc:	4501                	li	a0,0
10004bbe:	470d                	li	a4,3
10004bc0:	4305                	li	t1,1
10004bc2:	a825                	j	10004bfa <omw_rf_cal+0x140>
10004bc4:	200025b7          	lui	a1,0x20002
10004bc8:	15458593          	addi	a1,a1,340 # 20002154 <g_rf_cfg>
10004bcc:	00e585a3          	sb	a4,11(a1)
10004bd0:	87ba                	mv	a5,a4
10004bd2:	86ba                	mv	a3,a4
10004bd4:	00570613          	addi	a2,a4,5
10004bd8:	00c581a3          	sb	a2,3(a1)
10004bdc:	8732                	mv	a4,a2
10004bde:	45bd                	li	a1,15
10004be0:	00c5f363          	bgeu	a1,a2,10004be6 <omw_rf_cal+0x12c>
10004be4:	473d                	li	a4,15
10004be6:	0ff77713          	zext.b	a4,a4
10004bea:	bf01                	j	10004afa <omw_rf_cal+0x40>
10004bec:	01879493          	slli	s1,a5,0x18
10004bf0:	84e1                	srai	s1,s1,0x18
10004bf2:	bf9d                	j	10004b68 <omw_rf_cal+0xae>
10004bf4:	0789                	addi	a5,a5,2
10004bf6:	00b78b63          	beq	a5,a1,10004c0c <omw_rf_cal+0x152>
10004bfa:	0007d683          	lhu	a3,0(a5)
10004bfe:	fed64be3          	blt	a2,a3,10004bf4 <omw_rf_cal+0x13a>
10004c02:	177d                	addi	a4,a4,-1
10004c04:	0762                	slli	a4,a4,0x18
10004c06:	8761                	srai	a4,a4,0x18
10004c08:	851a                	mv	a0,t1
10004c0a:	b7ed                	j	10004bf4 <omw_rf_cal+0x13a>
10004c0c:	c509                	beqz	a0,10004c16 <omw_rf_cal+0x15c>
10004c0e:	200027b7          	lui	a5,0x20002
10004c12:	14e78ea3          	sb	a4,349(a5) # 2000215d <g_rf_cfg+0x9>
10004c16:	40c2                	lw	ra,16(sp)
10004c18:	4432                	lw	s0,12(sp)
10004c1a:	44a2                	lw	s1,8(sp)
10004c1c:	0151                	addi	sp,sp,20
10004c1e:	8082                	ret

10004c20 <rf_private_2g4_channel_width>:
10004c20:	87aa                	mv	a5,a0
10004c22:	4709                	li	a4,2
10004c24:	00e50d63          	beq	a0,a4,10004c3e <rf_private_2g4_channel_width+0x1e>
10004c28:	470d                	li	a4,3
10004c2a:	4505                	li	a0,1
10004c2c:	00e78663          	beq	a5,a4,10004c38 <rf_private_2g4_channel_width+0x18>
10004c30:	4705                	li	a4,1
10004c32:	4501                	li	a0,0
10004c34:	00e78363          	beq	a5,a4,10004c3a <rf_private_2g4_channel_width+0x1a>
10004c38:	8082                	ret
10004c3a:	4551                	li	a0,20
10004c3c:	8082                	ret
10004c3e:	4515                	li	a0,5
10004c40:	bfe5                	j	10004c38 <rf_private_2g4_channel_width+0x18>

10004c42 <rf_private_2g4_white_init>:
10004c42:	4789                	li	a5,2
10004c44:	08f50563          	beq	a0,a5,10004cce <rf_private_2g4_white_init+0x8c>
10004c48:	02a7e663          	bltu	a5,a0,10004c74 <rf_private_2g4_white_init+0x32>
10004c4c:	04050d63          	beqz	a0,10004ca6 <rf_private_2g4_white_init+0x64>
10004c50:	47cd                	li	a5,19
10004c52:	02500513          	li	a0,37
10004c56:	04f58563          	beq	a1,a5,10004ca0 <rf_private_2g4_white_init+0x5e>
10004c5a:	47fd                	li	a5,31
10004c5c:	02600513          	li	a0,38
10004c60:	04f58063          	beq	a1,a5,10004ca0 <rf_private_2g4_white_init+0x5e>
10004c64:	03a00793          	li	a5,58
10004c68:	02700513          	li	a0,39
10004c6c:	02f58a63          	beq	a1,a5,10004ca0 <rf_private_2g4_white_init+0x5e>
10004c70:	852e                	mv	a0,a1
10004c72:	8082                	ret
10004c74:	478d                	li	a5,3
10004c76:	02f51663          	bne	a0,a5,10004ca2 <rf_private_2g4_white_init+0x60>
10004c7a:	17c00793          	li	a5,380
10004c7e:	02500513          	li	a0,37
10004c82:	00f58f63          	beq	a1,a5,10004ca0 <rf_private_2g4_white_init+0x5e>
10004c86:	26c00793          	li	a5,620
10004c8a:	02600513          	li	a0,38
10004c8e:	00f58963          	beq	a1,a5,10004ca0 <rf_private_2g4_white_init+0x5e>
10004c92:	48800793          	li	a5,1160
10004c96:	02700513          	li	a0,39
10004c9a:	00f58363          	beq	a1,a5,10004ca0 <rf_private_2g4_white_init+0x5e>
10004c9e:	852e                	mv	a0,a1
10004ca0:	8082                	ret
10004ca2:	4501                	li	a0,0
10004ca4:	8082                	ret
10004ca6:	02600793          	li	a5,38
10004caa:	02500513          	li	a0,37
10004cae:	fef589e3          	beq	a1,a5,10004ca0 <rf_private_2g4_white_init+0x5e>
10004cb2:	03e00793          	li	a5,62
10004cb6:	02600513          	li	a0,38
10004cba:	fef583e3          	beq	a1,a5,10004ca0 <rf_private_2g4_white_init+0x5e>
10004cbe:	07400793          	li	a5,116
10004cc2:	02700513          	li	a0,39
10004cc6:	fcf58de3          	beq	a1,a5,10004ca0 <rf_private_2g4_white_init+0x5e>
10004cca:	852e                	mv	a0,a1
10004ccc:	8082                	ret
10004cce:	04c00793          	li	a5,76
10004cd2:	02500513          	li	a0,37
10004cd6:	fcf585e3          	beq	a1,a5,10004ca0 <rf_private_2g4_white_init+0x5e>
10004cda:	07c00793          	li	a5,124
10004cde:	02600513          	li	a0,38
10004ce2:	faf58fe3          	beq	a1,a5,10004ca0 <rf_private_2g4_white_init+0x5e>
10004ce6:	0e800793          	li	a5,232
10004cea:	02700513          	li	a0,39
10004cee:	faf589e3          	beq	a1,a5,10004ca0 <rf_private_2g4_white_init+0x5e>
10004cf2:	852e                	mv	a0,a1
10004cf4:	8082                	ret

10004cf6 <rf_private_2g4_tx_data>:
10004cf6:	1121                	addi	sp,sp,-24
10004cf8:	ca06                	sw	ra,20(sp)
10004cfa:	c822                	sw	s0,16(sp)
10004cfc:	c626                	sw	s1,12(sp)
10004cfe:	c22a                	sw	a0,4(sp)
10004d00:	c42e                	sw	a1,8(sp)
10004d02:	84b2                	mv	s1,a2
10004d04:	200027b7          	lui	a5,0x20002
10004d08:	17c7a783          	lw	a5,380(a5) # 2000217c <rf_2g4_para>
10004d0c:	0027c403          	lbu	s0,2(a5)
10004d10:	8522                	mv	a0,s0
10004d12:	3739                	jal	10004c20 <rf_private_2g4_channel_width>
10004d14:	052e                	slli	a0,a0,0xb
10004d16:	8d45                	or	a0,a0,s1
10004d18:	01051793          	slli	a5,a0,0x10
10004d1c:	83c1                	srli	a5,a5,0x10
10004d1e:	c03e                	sw	a5,0(sp)
10004d20:	85a6                	mv	a1,s1
10004d22:	8522                	mv	a0,s0
10004d24:	3f39                	jal	10004c42 <rf_private_2g4_white_init>
10004d26:	842a                	mv	s0,a0
10004d28:	200027b7          	lui	a5,0x20002
10004d2c:	1757c783          	lbu	a5,373(a5) # 20002175 <current_tx_rx_switch_flag>
10004d30:	0ff7f793          	zext.b	a5,a5
10004d34:	c7a5                	beqz	a5,10004d9c <rf_private_2g4_tx_data+0xa6>
10004d36:	20002737          	lui	a4,0x20002
10004d3a:	4785                	li	a5,1
10004d3c:	16f70aa3          	sb	a5,373(a4) # 20002175 <current_tx_rx_switch_flag>
10004d40:	20002737          	lui	a4,0x20002
10004d44:	1a070623          	sb	zero,428(a4) # 200021ac <rx_restart_flag>
10004d48:	20002737          	lui	a4,0x20002
10004d4c:	1af706a3          	sb	a5,429(a4) # 200021ad <tx_restart_flag>
10004d50:	200027b7          	lui	a5,0x20002
10004d54:	1ae7c783          	lbu	a5,430(a5) # 200021ae <tx_rx_cfg_mode>
10004d58:	0ff7f793          	zext.b	a5,a5
10004d5c:	eba9                	bnez	a5,10004dae <rf_private_2g4_tx_data+0xb8>
10004d5e:	4512                	lw	a0,4(sp)
10004d60:	00054703          	lbu	a4,0(a0)
10004d64:	200027b7          	lui	a5,0x20002
10004d68:	02e78923          	sb	a4,50(a5) # 20002032 <rf_2g4_mgr+0x1e>
10004d6c:	47a2                	lw	a5,8(sp)
10004d6e:	ffe78593          	addi	a1,a5,-2
10004d72:	0ff47693          	zext.b	a3,s0
10004d76:	4602                	lw	a2,0(sp)
10004d78:	05c2                	slli	a1,a1,0x10
10004d7a:	81c1                	srli	a1,a1,0x10
10004d7c:	0509                	addi	a0,a0,2
10004d7e:	0fffc097          	auipc	ra,0xfffc
10004d82:	2d2080e7          	jalr	722(ra) # 20001050 <omw_svc_2g4_tx_data>
10004d86:	1f400513          	li	a0,500
10004d8a:	0fffc097          	auipc	ra,0xfffc
10004d8e:	f14080e7          	jalr	-236(ra) # 20000c9e <delay_us>
10004d92:	40d2                	lw	ra,20(sp)
10004d94:	4442                	lw	s0,16(sp)
10004d96:	44b2                	lw	s1,12(sp)
10004d98:	0161                	addi	sp,sp,24
10004d9a:	8082                	ret
10004d9c:	0fffc097          	auipc	ra,0xfffc
10004da0:	350080e7          	jalr	848(ra) # 200010ec <omw_svc_2g4_set_idle>
10004da4:	200027b7          	lui	a5,0x20002
10004da8:	1a0786a3          	sb	zero,429(a5) # 200021ad <tx_restart_flag>
10004dac:	b769                	j	10004d36 <rf_private_2g4_tx_data+0x40>
10004dae:	0ff47693          	zext.b	a3,s0
10004db2:	4602                	lw	a2,0(sp)
10004db4:	45a2                	lw	a1,8(sp)
10004db6:	4512                	lw	a0,4(sp)
10004db8:	0fffc097          	auipc	ra,0xfffc
10004dbc:	298080e7          	jalr	664(ra) # 20001050 <omw_svc_2g4_tx_data>
10004dc0:	b7d9                	j	10004d86 <rf_private_2g4_tx_data+0x90>

10004dc2 <rf_2g4_set_idle>:
10004dc2:	1151                	addi	sp,sp,-12
10004dc4:	c406                	sw	ra,8(sp)
10004dc6:	30047073          	csrci	mstatus,8
10004dca:	0fffc097          	auipc	ra,0xfffc
10004dce:	322080e7          	jalr	802(ra) # 200010ec <omw_svc_2g4_set_idle>
10004dd2:	30046073          	csrsi	mstatus,8
10004dd6:	40a2                	lw	ra,8(sp)
10004dd8:	0131                	addi	sp,sp,12
10004dda:	8082                	ret

10004ddc <rf_private_2g4_rx_data>:
10004ddc:	1131                	addi	sp,sp,-20
10004dde:	c806                	sw	ra,16(sp)
10004de0:	c622                	sw	s0,12(sp)
10004de2:	c426                	sw	s1,8(sp)
10004de4:	c22a                	sw	a0,4(sp)
10004de6:	c02e                	sw	a1,0(sp)
10004de8:	8432                	mv	s0,a2
10004dea:	200027b7          	lui	a5,0x20002
10004dee:	17c7a783          	lw	a5,380(a5) # 2000217c <rf_2g4_para>
10004df2:	0027c483          	lbu	s1,2(a5)
10004df6:	200027b7          	lui	a5,0x20002
10004dfa:	1a0786a3          	sb	zero,429(a5) # 200021ad <tx_restart_flag>
10004dfe:	200027b7          	lui	a5,0x20002
10004e02:	1757c783          	lbu	a5,373(a5) # 20002175 <current_tx_rx_switch_flag>
10004e06:	0ff7f793          	zext.b	a5,a5
10004e0a:	4705                	li	a4,1
10004e0c:	08e78e63          	beq	a5,a4,10004ea8 <rf_private_2g4_rx_data+0xcc>
10004e10:	0ff47793          	zext.b	a5,s0
10004e14:	20002737          	lui	a4,0x20002
10004e18:	16f70a23          	sb	a5,372(a4) # 20002174 <current_2g_4chl>
10004e1c:	200007b7          	lui	a5,0x20000
10004e20:	4702                	lw	a4,0(sp)
10004e22:	62e79e23          	sh	a4,1596(a5) # 2000063c <rf_2g4_rx_data_length>
10004e26:	200027b7          	lui	a5,0x20002
10004e2a:	16078aa3          	sb	zero,373(a5) # 20002175 <current_tx_rx_switch_flag>
10004e2e:	200027b7          	lui	a5,0x20002
10004e32:	1ac7c783          	lbu	a5,428(a5) # 200021ac <rx_restart_flag>
10004e36:	0ff7f793          	zext.b	a5,a5
10004e3a:	e3b5                	bnez	a5,10004e9e <rf_private_2g4_rx_data+0xc2>
10004e3c:	8526                	mv	a0,s1
10004e3e:	33cd                	jal	10004c20 <rf_private_2g4_channel_width>
10004e40:	052e                	slli	a0,a0,0xb
10004e42:	8d41                	or	a0,a0,s0
10004e44:	01051793          	slli	a5,a0,0x10
10004e48:	83c1                	srli	a5,a5,0x10
10004e4a:	c03e                	sw	a5,0(sp)
10004e4c:	85a2                	mv	a1,s0
10004e4e:	8526                	mv	a0,s1
10004e50:	3bcd                	jal	10004c42 <rf_private_2g4_white_init>
10004e52:	200027b7          	lui	a5,0x20002
10004e56:	4712                	lw	a4,4(sp)
10004e58:	16e7ac23          	sw	a4,376(a5) # 20002178 <ptr_rx_data>
10004e5c:	200027b7          	lui	a5,0x20002
10004e60:	1ae7c783          	lbu	a5,430(a5) # 200021ae <tx_rx_cfg_mode>
10004e64:	0ff7f793          	zext.b	a5,a5
10004e68:	e7b1                	bnez	a5,10004eb4 <rf_private_2g4_rx_data+0xd8>
10004e6a:	200007b7          	lui	a5,0x20000
10004e6e:	63c7d583          	lhu	a1,1596(a5) # 2000063c <rf_2g4_rx_data_length>
10004e72:	0ff57693          	zext.b	a3,a0
10004e76:	4602                	lw	a2,0(sp)
10004e78:	05c2                	slli	a1,a1,0x10
10004e7a:	81c1                	srli	a1,a1,0x10
10004e7c:	00270513          	addi	a0,a4,2
10004e80:	0fffc097          	auipc	ra,0xfffc
10004e84:	13e080e7          	jalr	318(ra) # 20000fbe <omw_svc_2g4_rx_data>
10004e88:	200027b7          	lui	a5,0x20002
10004e8c:	4705                	li	a4,1
10004e8e:	01478793          	addi	a5,a5,20 # 20002014 <rf_2g4_mgr>
10004e92:	02e78fa3          	sb	a4,63(a5)
10004e96:	200027b7          	lui	a5,0x20002
10004e9a:	1ae78623          	sb	a4,428(a5) # 200021ac <rx_restart_flag>
10004e9e:	40c2                	lw	ra,16(sp)
10004ea0:	4432                	lw	s0,12(sp)
10004ea2:	44a2                	lw	s1,8(sp)
10004ea4:	0151                	addi	sp,sp,20
10004ea6:	8082                	ret
10004ea8:	3f29                	jal	10004dc2 <rf_2g4_set_idle>
10004eaa:	200027b7          	lui	a5,0x20002
10004eae:	1a078623          	sb	zero,428(a5) # 200021ac <rx_restart_flag>
10004eb2:	bfb9                	j	10004e10 <rf_private_2g4_rx_data+0x34>
10004eb4:	200007b7          	lui	a5,0x20000
10004eb8:	63c7d583          	lhu	a1,1596(a5) # 2000063c <rf_2g4_rx_data_length>
10004ebc:	0ff57693          	zext.b	a3,a0
10004ec0:	4602                	lw	a2,0(sp)
10004ec2:	05c2                	slli	a1,a1,0x10
10004ec4:	81c1                	srli	a1,a1,0x10
10004ec6:	4512                	lw	a0,4(sp)
10004ec8:	0fffc097          	auipc	ra,0xfffc
10004ecc:	0f6080e7          	jalr	246(ra) # 20000fbe <omw_svc_2g4_rx_data>
10004ed0:	bf65                	j	10004e88 <rf_private_2g4_rx_data+0xac>

10004ed2 <rf_private2g4_rx_start>:
10004ed2:	200027b7          	lui	a5,0x20002
10004ed6:	1787a783          	lw	a5,376(a5) # 20002178 <ptr_rx_data>
10004eda:	e391                	bnez	a5,10004ede <rf_private2g4_rx_start+0xc>
10004edc:	8082                	ret
10004ede:	1151                	addi	sp,sp,-12
10004ee0:	c406                	sw	ra,8(sp)
10004ee2:	862a                	mv	a2,a0
10004ee4:	200027b7          	lui	a5,0x20002
10004ee8:	1787a503          	lw	a0,376(a5) # 20002178 <ptr_rx_data>
10004eec:	200007b7          	lui	a5,0x20000
10004ef0:	63c7d583          	lhu	a1,1596(a5) # 2000063c <rf_2g4_rx_data_length>
10004ef4:	05c2                	slli	a1,a1,0x10
10004ef6:	81c1                	srli	a1,a1,0x10
10004ef8:	35d5                	jal	10004ddc <rf_private_2g4_rx_data>
10004efa:	40a2                	lw	ra,8(sp)
10004efc:	0131                	addi	sp,sp,12
10004efe:	8082                	ret

10004f00 <rf_2g4_set_tx_power>:
10004f00:	01950713          	addi	a4,a0,25
10004f04:	02500793          	li	a5,37
10004f08:	00e7f363          	bgeu	a5,a4,10004f0e <rf_2g4_set_tx_power+0xe>
10004f0c:	8082                	ret
10004f0e:	1151                	addi	sp,sp,-12
10004f10:	c406                	sw	ra,8(sp)
10004f12:	c222                	sw	s0,4(sp)
10004f14:	842a                	mv	s0,a0
10004f16:	e42ff0ef          	jal	10004558 <omw_rf_set_tx_pwr_lvl>
10004f1a:	200027b7          	lui	a5,0x20002
10004f1e:	1a87a423          	sw	s0,424(a5) # 200021a8 <rf_current_power>
10004f22:	40a2                	lw	ra,8(sp)
10004f24:	4412                	lw	s0,4(sp)
10004f26:	0131                	addi	sp,sp,12
10004f28:	8082                	ret

10004f2a <is_gpadc_ilde>:
10004f2a:	1151                	addi	sp,sp,-12
10004f2c:	c406                	sw	ra,8(sp)
10004f2e:	4505                	li	a0,1
10004f30:	d7eff0ef          	jal	100044ae <omw_set_gpadc_busy>
10004f34:	40a2                	lw	ra,8(sp)
10004f36:	0131                	addi	sp,sp,12
10004f38:	8082                	ret

10004f3a <set_gpadc_idle>:
10004f3a:	1151                	addi	sp,sp,-12
10004f3c:	c406                	sw	ra,8(sp)
10004f3e:	4501                	li	a0,0
10004f40:	d6eff0ef          	jal	100044ae <omw_set_gpadc_busy>
10004f44:	40a2                	lw	ra,8(sp)
10004f46:	0131                	addi	sp,sp,12
10004f48:	8082                	ret

10004f4a <omw_svc_2g4_en_whiten_tx>:
10004f4a:	8082                	ret

10004f4c <omw_svc_2g4_en_whiten_rx>:
10004f4c:	8082                	ret

10004f4e <rf_private_2g4_init>:
10004f4e:	1151                	addi	sp,sp,-12
10004f50:	c406                	sw	ra,8(sp)
10004f52:	c222                	sw	s0,4(sp)
10004f54:	842a                	mv	s0,a0
10004f56:	30047073          	csrci	mstatus,8
10004f5a:	c7eff0ef          	jal	100043d8 <omw_rf_init>
10004f5e:	20002737          	lui	a4,0x20002
10004f62:	200027b7          	lui	a5,0x20002
10004f66:	18078793          	addi	a5,a5,384 # 20002180 <rf_2g4_rx_data_buf>
10004f6a:	00f72823          	sw	a5,16(a4) # 20002010 <rf_2g4_fifo>
10004f6e:	20002737          	lui	a4,0x20002
10004f72:	200027b7          	lui	a5,0x20002
10004f76:	01478793          	addi	a5,a5,20 # 20002014 <rf_2g4_mgr>
10004f7a:	16f72e23          	sw	a5,380(a4) # 2000217c <rf_2g4_para>
10004f7e:	8522                	mv	a0,s0
10004f80:	c20ff0ef          	jal	100043a0 <omw_svc_2g4_init>
10004f84:	4501                	li	a0,0
10004f86:	dd2ff0ef          	jal	10004558 <omw_rf_set_tx_pwr_lvl>
10004f8a:	9bcff0ef          	jal	10004146 <RF_2G4_PrepareStart>
10004f8e:	fd7fe0ef          	jal	10003f64 <RF_2G4_UpdateDesc_TxPkt>
10004f92:	ac8ff0ef          	jal	1000425a <RF_2G4_UpdateDesc_RxPkt>
10004f96:	400807b7          	lui	a5,0x40080
10004f9a:	07a00713          	li	a4,122
10004f9e:	c398                	sw	a4,0(a5)
10004fa0:	00f44503          	lbu	a0,15(s0)
10004fa4:	3765                	jal	10004f4c <omw_svc_2g4_en_whiten_rx>
10004fa6:	00f44503          	lbu	a0,15(s0)
10004faa:	3745                	jal	10004f4a <omw_svc_2g4_en_whiten_tx>
10004fac:	01c44783          	lbu	a5,28(s0)
10004fb0:	cf8d                	beqz	a5,10004fea <rf_private_2g4_init+0x9c>
10004fb2:	200027b7          	lui	a5,0x20002
10004fb6:	1a078723          	sb	zero,430(a5) # 200021ae <tx_rx_cfg_mode>
10004fba:	200027b7          	lui	a5,0x20002
10004fbe:	01478793          	addi	a5,a5,20 # 20002014 <rf_2g4_mgr>
10004fc2:	02078fa3          	sb	zero,63(a5)
10004fc6:	200027b7          	lui	a5,0x20002
10004fca:	16078aa3          	sb	zero,373(a5) # 20002175 <current_tx_rx_switch_flag>
10004fce:	200027b7          	lui	a5,0x20002
10004fd2:	1a078623          	sb	zero,428(a5) # 200021ac <rx_restart_flag>
10004fd6:	200027b7          	lui	a5,0x20002
10004fda:	1a0786a3          	sb	zero,429(a5) # 200021ad <tx_restart_flag>
10004fde:	30046073          	csrsi	mstatus,8
10004fe2:	40a2                	lw	ra,8(sp)
10004fe4:	4412                	lw	s0,4(sp)
10004fe6:	0131                	addi	sp,sp,12
10004fe8:	8082                	ret
10004fea:	200027b7          	lui	a5,0x20002
10004fee:	4705                	li	a4,1
10004ff0:	1ae78723          	sb	a4,430(a5) # 200021ae <tx_rx_cfg_mode>
10004ff4:	b7d9                	j	10004fba <rf_private_2g4_init+0x6c>
	...

10004ff8 <memcpy>:
10004ff8:	832a                	mv	t1,a0
10004ffa:	ca09                	beqz	a2,1000500c <memcpy+0x14>
10004ffc:	0005c383          	lbu	t2,0(a1)
10005000:	00730023          	sb	t2,0(t1) # ff0000 <__ROM_SIZE+0xfb0000>
10005004:	167d                	addi	a2,a2,-1
10005006:	0305                	addi	t1,t1,1
10005008:	0585                	addi	a1,a1,1
1000500a:	fa6d                	bnez	a2,10004ffc <memcpy+0x4>
1000500c:	8082                	ret
	...

10005010 <memset>:
10005010:	832a                	mv	t1,a0
10005012:	c611                	beqz	a2,1000501e <memset+0xe>
10005014:	00b30023          	sb	a1,0(t1)
10005018:	167d                	addi	a2,a2,-1
1000501a:	0305                	addi	t1,t1,1
1000501c:	fe65                	bnez	a2,10005014 <memset+0x4>
1000501e:	8082                	ret
	...

10005022 <__ashrdi3>:
10005022:	ce01                	beqz	a2,1000503a <__ashrdi3+0x18>
10005024:	02000793          	li	a5,32
10005028:	8f91                	sub	a5,a5,a2
1000502a:	00f04963          	bgtz	a5,1000503c <__ashrdi3+0x1a>
1000502e:	1601                	addi	a2,a2,-32
10005030:	41f5d713          	srai	a4,a1,0x1f
10005034:	40c5d533          	sra	a0,a1,a2
10005038:	85ba                	mv	a1,a4
1000503a:	8082                	ret
1000503c:	40c5d733          	sra	a4,a1,a2
10005040:	00c55533          	srl	a0,a0,a2
10005044:	00f595b3          	sll	a1,a1,a5
10005048:	8d4d                	or	a0,a0,a1
1000504a:	b7fd                	j	10005038 <__ashrdi3+0x16>
1000504c:	0020                	addi	s0,sp,8
1000504e:	0000                	unimp
10005050:	3130                	.insn	2, 0x3130
10005052:	3332                	.insn	2, 0x3332
10005054:	3534                	.insn	2, 0x3534
10005056:	3736                	.insn	2, 0x3736
10005058:	3938                	.insn	2, 0x3938
1000505a:	6261                	lui	tp,0x18
1000505c:	66656463          	bltu	a0,t1,100056c4 <__etext+0x9c>
10005060:	0000                	unimp
10005062:	0000                	unimp
10005064:	3130                	.insn	2, 0x3130
10005066:	3332                	.insn	2, 0x3332
10005068:	3534                	.insn	2, 0x3534
1000506a:	3736                	.insn	2, 0x3736
1000506c:	3938                	.insn	2, 0x3938
1000506e:	4241                	li	tp,16
10005070:	46454443          	.insn	4, 0x46454443
10005074:	0000                	unimp
10005076:	0000                	unimp
10005078:	5245                	li	tp,-15
1000507a:	4f52                	lw	t5,20(sp)
1000507c:	0052                	c.slli	zero,0x14
1000507e:	0000                	unimp
10005080:	316d7573          	.insn	4, 0x316d7573
10005084:	6e5f 6d75 253a      	.insn	6, 0x253a6d756e5f
1000508a:	0a64                	addi	s1,sp,284
1000508c:	0000                	unimp
1000508e:	0000                	unimp
10005090:	5f72                	lw	t5,60(sp)
10005092:	74697277          	.insn	4, 0x74697277
10005096:	5f65                	li	t5,-7
10005098:	6461                	lui	s0,0x18
1000509a:	7264                	.insn	2, 0x7264
1000509c:	775f 665f 6961      	.insn	6, 0x6961665f775f
100050a2:	0a6c                	addi	a1,sp,284
100050a4:	0000                	unimp
100050a6:	0000                	unimp
100050a8:	5f72                	lw	t5,60(sp)
100050aa:	74697277          	.insn	4, 0x74697277
100050ae:	5f65                	li	t5,-7
100050b0:	6572                	.insn	2, 0x6572
100050b2:	64615f67          	.insn	4, 0x64615f67
100050b6:	7264                	.insn	2, 0x7264
100050b8:	665f 6961 0a6c      	.insn	6, 0x0a6c6961665f
100050be:	0000                	unimp
100050c0:	5f72                	lw	t5,60(sp)
100050c2:	74697277          	.insn	4, 0x74697277
100050c6:	5f65                	li	t5,-7
100050c8:	6461                	lui	s0,0x18
100050ca:	7264                	.insn	2, 0x7264
100050cc:	725f 665f 6961      	.insn	6, 0x6961665f725f
100050d2:	0a6c                	addi	a1,sp,284
100050d4:	0000                	unimp
100050d6:	0000                	unimp
100050d8:	74697277          	.insn	4, 0x74697277
100050dc:	5f65                	li	t5,-7
100050de:	6461                	lui	s0,0x18
100050e0:	7264                	.insn	2, 0x7264
100050e2:	775f 665f 6961      	.insn	6, 0x6961665f775f
100050e8:	0a6c                	addi	a1,sp,284
100050ea:	0000                	unimp
100050ec:	74697277          	.insn	4, 0x74697277
100050f0:	5f65                	li	t5,-7
100050f2:	6572                	.insn	2, 0x6572
100050f4:	64615f67          	.insn	4, 0x64615f67
100050f8:	7264                	.insn	2, 0x7264
100050fa:	665f 6961 0a6c      	.insn	6, 0x0a6c6961665f
10005100:	0000                	unimp
10005102:	0000                	unimp
10005104:	74697277          	.insn	4, 0x74697277
10005108:	5f65                	li	t5,-7
1000510a:	6164                	.insn	2, 0x6164
1000510c:	6174                	.insn	2, 0x6174
1000510e:	665f 6961 0a6c      	.insn	6, 0x0a6c6961665f
10005114:	0000                	unimp
10005116:	0000                	unimp
10005118:	5f4b4453          	.insn	4, 0x5f4b4453
1000511c:	4556                	lw	a0,84(sp)
1000511e:	5352                	lw	t1,52(sp)
10005120:	4f49                	li	t5,18
10005122:	3a4e                	.insn	2, 0x3a4e
10005124:	7825                	lui	a6,0xfffe9
10005126:	0a20                	addi	s0,sp,280
10005128:	0000                	unimp
1000512a:	0000                	unimp
1000512c:	5f4b4453          	.insn	4, 0x5f4b4453
10005130:	4144                	lw	s1,4(a0)
10005132:	4554                	lw	a3,12(a0)
10005134:	253a                	.insn	2, 0x253a
10005136:	2078                	.insn	2, 0x2078
10005138:	000a                	c.slli	zero,0x2
1000513a:	0000                	unimp
1000513c:	5249                	li	tp,-14
1000513e:	5220                	lw	s0,96(a2)
10005140:	6365                	lui	t1,0x19
10005142:	6965                	lui	s2,0x19
10005144:	6576                	.insn	2, 0x6576
10005146:	2072                	.insn	2, 0x2072
10005148:	6e49                	lui	t3,0x12
1000514a:	7469                	lui	s0,0xffffa
1000514c:	000a                	c.slli	zero,0x2
1000514e:	0000                	unimp
10005150:	6564                	.insn	2, 0x6564
10005152:	5f76                	lw	t5,124(sp)
10005154:	696c                	.insn	2, 0x696c
10005156:	5f746867          	.insn	4, 0x5f746867
1000515a:	6e69                	lui	t3,0x1a
1000515c:	7469                	lui	s0,0xffffa
1000515e:	000a                	c.slli	zero,0x2
10005160:	5441                	li	s0,-16
10005162:	3031                	jal	1000496e <RF_OnChip_Init+0x2a2>
10005164:	6920                	.insn	2, 0x6920
10005166:	696e                	.insn	2, 0x696e
10005168:	2074                	.insn	2, 0x2074
1000516a:	6166                	.insn	2, 0x6166
1000516c:	6c69                	lui	s8,0x1a
1000516e:	253a                	.insn	2, 0x253a
10005170:	0a78                	addi	a4,sp,284
10005172:	0000                	unimp
10005174:	6564                	.insn	2, 0x6564
10005176:	5f76                	lw	t5,124(sp)
10005178:	6172                	.insn	2, 0x6172
1000517a:	6164                	.insn	2, 0x6164
1000517c:	5f72                	lw	t5,60(sp)
1000517e:	6e69                	lui	t3,0x1a
10005180:	7469                	lui	s0,0xffffa
10005182:	000a                	c.slli	zero,0x2
10005184:	7665                	lui	a2,0xffff9
10005186:	6e65                	lui	t3,0x19
10005188:	5f74                	lw	a3,124(a4)
1000518a:	6e69                	lui	t3,0x1a
1000518c:	7469                	lui	s0,0xffffa
1000518e:	000a                	c.slli	zero,0x2
10005190:	6564                	.insn	2, 0x6564
10005192:	5f76                	lw	t5,124(sp)
10005194:	5f746477          	.insn	4, 0x5f746477
10005198:	6e69                	lui	t3,0x1a
1000519a:	7469                	lui	s0,0xffffa
1000519c:	000a                	c.slli	zero,0x2
1000519e:	0000                	unimp
100051a0:	6164                	.insn	2, 0x6164
100051a2:	6174                	.insn	2, 0x6174
100051a4:	3a31                	jal	10004ac0 <omw_rf_cal+0x6>
100051a6:	6425                	lui	s0,0x9
100051a8:	000a                	c.slli	zero,0x2
100051aa:	0000                	unimp
100051ac:	7665                	lui	a2,0xffff9
100051ae:	6e65                	lui	t3,0x19
100051b0:	5f74                	lw	a3,124(a4)
100051b2:	696c                	.insn	2, 0x696c
100051b4:	5f746867          	.insn	4, 0x5f746867
100051b8:	736e6573          	.insn	4, 0x736e6573
100051bc:	000a726f          	jal	tp,100ac1bc <__etext+0xa6b94>
100051c0:	7665                	lui	a2,0xffff9
100051c2:	6e65                	lui	t3,0x19
100051c4:	5f74                	lw	a3,124(a4)
100051c6:	6f6e                	.insn	2, 0x6f6e
100051c8:	656e                	.insn	2, 0x656e
100051ca:	000a                	c.slli	zero,0x2
100051cc:	5249                	li	tp,-14
100051ce:	6920                	.insn	2, 0x6920
100051d0:	726f6e67          	.insn	4, 0x726f6e67
100051d4:	3a65                	jal	10004b8c <omw_rf_cal+0xd2>
100051d6:	3025                	jal	100049fe <RF_OnChip_Init+0x332>
100051d8:	7838                	.insn	2, 0x7838
100051da:	000a                	c.slli	zero,0x2
100051dc:	6172                	.insn	2, 0x6172
100051de:	6164                	.insn	2, 0x6164
100051e0:	5f72                	lw	t5,60(sp)
100051e2:	6461                	lui	s0,0x18
100051e4:	64253a63          	.insn	4, 0x64253a63
100051e8:	000a                	c.slli	zero,0x2
100051ea:	0000                	unimp
100051ec:	14f2                	slli	s1,s1,0x3c
100051ee:	1000                	addi	s0,sp,32
100051f0:	150a                	slli	a0,a0,0x22
100051f2:	1000                	addi	s0,sp,32
100051f4:	15fc                	addi	a5,sp,748
100051f6:	1000                	addi	s0,sp,32
100051f8:	15fc                	addi	a5,sp,748
100051fa:	1000                	addi	s0,sp,32
100051fc:	15fc                	addi	a5,sp,748
100051fe:	1000                	addi	s0,sp,32
10005200:	15fc                	addi	a5,sp,748
10005202:	1000                	addi	s0,sp,32
10005204:	15fc                	addi	a5,sp,748
10005206:	1000                	addi	s0,sp,32
10005208:	15fc                	addi	a5,sp,748
1000520a:	1000                	addi	s0,sp,32
1000520c:	15fc                	addi	a5,sp,748
1000520e:	1000                	addi	s0,sp,32
10005210:	14ee                	slli	s1,s1,0x3b
10005212:	1000                	addi	s0,sp,32
10005214:	15fc                	addi	a5,sp,748
10005216:	1000                	addi	s0,sp,32
10005218:	15fc                	addi	a5,sp,748
1000521a:	1000                	addi	s0,sp,32
1000521c:	15fc                	addi	a5,sp,748
1000521e:	1000                	addi	s0,sp,32
10005220:	156e                	slli	a0,a0,0x3b
10005222:	1000                	addi	s0,sp,32
10005224:	15fc                	addi	a5,sp,748
10005226:	1000                	addi	s0,sp,32
10005228:	15fc                	addi	a5,sp,748
1000522a:	1000                	addi	s0,sp,32
1000522c:	151e                	slli	a0,a0,0x27
1000522e:	1000                	addi	s0,sp,32
10005230:	15fc                	addi	a5,sp,748
10005232:	1000                	addi	s0,sp,32
10005234:	1564                	addi	s1,sp,684
10005236:	1000                	addi	s0,sp,32
10005238:	15fc                	addi	a5,sp,748
1000523a:	1000                	addi	s0,sp,32
1000523c:	15fc                	addi	a5,sp,748
1000523e:	1000                	addi	s0,sp,32
10005240:	156e                	slli	a0,a0,0x3b
10005242:	1000                	addi	s0,sp,32
10005244:	15fc                	addi	a5,sp,748
10005246:	1000                	addi	s0,sp,32
10005248:	150a                	slli	a0,a0,0x22
1000524a:	1000                	addi	s0,sp,32
1000524c:	171e                	slli	a4,a4,0x27
1000524e:	1000                	addi	s0,sp,32
10005250:	1730                	addi	a2,sp,936
10005252:	1000                	addi	s0,sp,32
10005254:	1734                	addi	a3,sp,936
10005256:	1000                	addi	s0,sp,32
10005258:	1776                	slli	a4,a4,0x3d
1000525a:	1000                	addi	s0,sp,32
1000525c:	177c                	addi	a5,sp,940
1000525e:	1000                	addi	s0,sp,32
10005260:	18f2                	slli	a7,a7,0x3c
10005262:	1000                	addi	s0,sp,32
10005264:	18ea                	slli	a7,a7,0x3a
10005266:	1000                	addi	s0,sp,32
10005268:	18b8                	addi	a4,sp,120
1000526a:	1000                	addi	s0,sp,32
1000526c:	18aa                	slli	a7,a7,0x2a
1000526e:	1000                	addi	s0,sp,32
10005270:	1ab0                	addi	a2,sp,376
10005272:	1000                	addi	s0,sp,32
10005274:	1ab0                	addi	a2,sp,376
10005276:	1000                	addi	s0,sp,32
10005278:	1ab0                	addi	a2,sp,376
1000527a:	1000                	addi	s0,sp,32
1000527c:	1ab0                	addi	a2,sp,376
1000527e:	1000                	addi	s0,sp,32
10005280:	1aaa                	slli	s5,s5,0x2a
10005282:	1000                	addi	s0,sp,32
10005284:	1a9a                	slli	s5,s5,0x26
10005286:	1000                	addi	s0,sp,32
10005288:	1a70                	addi	a2,sp,316
1000528a:	1000                	addi	s0,sp,32
1000528c:	1a52                	slli	s4,s4,0x34
1000528e:	1000                	addi	s0,sp,32
10005290:	1aa2                	slli	s5,s5,0x28
10005292:	1000                	addi	s0,sp,32
10005294:	1a8e                	slli	s5,s5,0x23
10005296:	1000                	addi	s0,sp,32
10005298:	1a34                	addi	a3,sp,312
1000529a:	1000                	addi	s0,sp,32
1000529c:	1a16                	slli	s4,s4,0x25
1000529e:	1000                	addi	s0,sp,32
100052a0:	1a12                	slli	s4,s4,0x24
100052a2:	1000                	addi	s0,sp,32
100052a4:	1a0e                	slli	s4,s4,0x23
100052a6:	1000                	addi	s0,sp,32
100052a8:	19e4                	addi	s1,sp,252
100052aa:	1000                	addi	s0,sp,32
100052ac:	19dc                	addi	a5,sp,244
100052ae:	1000                	addi	s0,sp,32
100052b0:	1a06                	slli	s4,s4,0x21
100052b2:	1000                	addi	s0,sp,32
100052b4:	1a00                	addi	s0,sp,304
100052b6:	1000                	addi	s0,sp,32
100052b8:	19d4                	addi	a3,sp,244
100052ba:	1000                	addi	s0,sp,32
100052bc:	19c0                	addi	s0,sp,244
100052be:	1000                	addi	s0,sp,32
100052c0:	19a6                	slli	s3,s3,0x29
100052c2:	1000                	addi	s0,sp,32
100052c4:	195e                	slli	s2,s2,0x37
100052c6:	1000                	addi	s0,sp,32
100052c8:	1930                	addi	a2,sp,184
100052ca:	1000                	addi	s0,sp,32
100052cc:	192c                	addi	a1,sp,184
100052ce:	1000                	addi	s0,sp,32
100052d0:	1984                	addi	s1,sp,240
100052d2:	1000                	addi	s0,sp,32
100052d4:	1934                	addi	a3,sp,184
100052d6:	1000                	addi	s0,sp,32
100052d8:	1928                	addi	a0,sp,184
100052da:	1000                	addi	s0,sp,32
100052dc:	1924                	addi	s1,sp,184
100052de:	1000                	addi	s0,sp,32
100052e0:	3596                	.insn	2, 0x3596
100052e2:	1000                	addi	s0,sp,32
100052e4:	2ef0                	.insn	2, 0x2ef0
100052e6:	1000                	addi	s0,sp,32
100052e8:	2f16                	.insn	2, 0x2f16
100052ea:	1000                	addi	s0,sp,32
100052ec:	352e                	.insn	2, 0x352e
100052ee:	1000                	addi	s0,sp,32
100052f0:	35ba                	.insn	2, 0x35ba
100052f2:	1000                	addi	s0,sp,32
100052f4:	2ee2                	.insn	2, 0x2ee2
100052f6:	1000                	addi	s0,sp,32
100052f8:	29f8                	.insn	2, 0x29f8
100052fa:	1000                	addi	s0,sp,32
100052fc:	2e38                	.insn	2, 0x2e38
100052fe:	1000                	addi	s0,sp,32
10005300:	2a40                	.insn	2, 0x2a40
10005302:	1000                	addi	s0,sp,32
10005304:	2ed0                	.insn	2, 0x2ed0
10005306:	1000                	addi	s0,sp,32

10005308 <gpadc_batvoltoffset>:
10005308:	01f7 0504 0807 0608 0406 0002 feff 00fd     ................

10005318 <k_seq_ack>:
10005318:	0000 00c8 0000 0bb8 00c8 0000 0000 00c8     ................
10005328:	0000 0bb8 00c8 0000 0000 00c8 0000 0000     ................

10005338 <k_seq_boot>:
10005338:	ffff 03e8 0001 0384 02bc 0001 ffff 03e8     ................
10005348:	0001 0000 07d0 0001                         ........

10005350 <gpadc_voltoffset>:
10005350:	fcf9 fffd ffff 0000 0101 0101 0001 f2ff     ................
10005360:	f9f6 fefc feff 00ff 0100 0201 0202 f8f2     ................
10005370:	fcf9 fefd 00ff 0000 0001 0100 f201 faf7     ................
10005380:	fdfc fefe ffff 0100 0101 0000 f7f3 fcf9     ................
10005390:	fefd 00ff 0000 0100 0101 f501 fbf9 fefc     ................
100053a0:	fffe ffff 00ff 0000 0000 faf7 fefc fffe     ................
100053b0:	fffe 00ff ffff 00ff fb00 fdfc fefd feff     ................
100053c0:	fffe ff00 ffff 0000 0001 00ff 0000 0000     ................
100053d0:	0100 0000 0100 0601 0405 0302 0202 0301     ................
100053e0:	0203 0102 0201 0807 0507 0204 0102 0202     ................
100053f0:	0102 0001 0301 0a0a 0508 0304 0202 0202     ................
10005400:	0102 0100 0600 0909 0609 0304 0202 0102     ................
10005410:	0101 ff01 0704 0a0a 0708 0404 0303 0101     ................
10005420:	0100 03fc 0806 0a0a 0708 0405 0203 0102     ................
10005430:	fc02 0401 0a07 0b0a 0709 0406 0304 0202     ................
10005440:	fbf1 02ff 0607 0909 0607 0404 0304 ef01     ................
10005450:	fbf7 0300 0504 0807 0507 0303 0102 f5ee     ................
10005460:	fefb 0300 0504 0707 0407 0202 ee02 f6f2     ................
10005470:	fffb 00fe 0302 0504 0204 0001 f2ee f9f5     ................
10005480:	fefc ffff 0200 0303 0203 ee00 f5f2 faf6     ................
10005490:	fffe 00ff 0102 0303 0002 f2ee f6f5 f9f7     ................
100054a0:	fcfb fefc fffe 0000 ee00 f5f2 f7f6 faf8     ................
100054b0:	fbfb fefe fffe 0000 f2ee f6f5 f8f7 faf8     ................
100054c0:	fbfa fdfd fefe eefe f5f2 f7f6 f8f8 fdfc     ................
100054d0:	00ff 0202 0202 f2ee f6f5 f8f7 fcf8 0100     ................
100054e0:	0100 0402 ee03 f5f2 f7f6 f8f8 00fc 0100     ................
100054f0:	0301 0204 f2ee f6f5 f8f7 fcf8 0000 0000     ................
10005500:	0302 ee02 f5f2 f7f6 f8f8 00fc 0000 0201     ................
10005510:	0202 f2ee f6f5 f8f7 fcf8 0000 0100 0202     ................
10005520:	ee02 f5f2 f7f6 f8f8 00fc 0000 0201 0203     ................
10005530:	f2ee f6f5 f8f7 fcf8 0000 0100 0302 0003     ................

10005540 <k.1>:
10005540:	3880 0001 9c40 0000 ea60 0000 84d0 0000     .8..@...`.......
10005550:	88b8 0000 6d60 0000 61a8 0000 55f0 0000     ....`m...a...U..
10005560:	4e20 0000 3e80 0000 88b8 0000 6d60 0000      N...>......`m..
10005570:	3a98 0000 3e80 0000                         .:...>..

10005578 <k_init.0>:
10005578:	643c 3d10 1000 2c46 4720 2001 0048 4920     <d.=..F, G. H. I
10005588:	2000 0145 5220 40e8 0353 0040               . E. R.@S.@.

10005594 <k_sync_delay>:
10005594:	07d0 0000 2710 0000 4e20 0000 7530 0000     .....'.. N..0u..
100055a4:	ea60 0000 bf20 0002 93e0 0004 27c0 0009     `... ........'..
100055b4:	3a98 0000                                   .:..

100055b8 <k_sync_duty>:
100055b8:	0032 0000 0064 0000                         2...d...

100055c0 <k_sync_dim>:
100055c0:	0000 0000 000a 0000 0014 0000 001e 0000     ................

100055d0 <k_sync_sens>:
100055d0:	3880 0001 ea60 0000 88b8 0000 61a8 0000     .8..`........a..
100055e0:	4e20 0000 88b8 0000 3a98 0000                N.......:..

100055ec <k_sync_lux>:
100055ec:	0ba4 0000 09f6 0000 0c30 0000 0000 0000     ........0.......

100055fc <freq_ratios>:
100055fc:	0101 0101 0402 1408 6428 00fa               ........(d..

10005608 <rssi_thresholds>:
10005608:	0309 0368 03d2 0449 04cf 0566               ..h...I...f.

Disassembly of section .data:

20000000 <__VECTOR_TABLE>:
	...
2000000c:	380e 1000 0000 0000 0000 0000 0000 0000     .8..............
2000001c:	380e 1000 0000 0000 0000 0000 0000 0000     .8..............
2000002c:	380e 1000 0000 0000 0000 0000 0000 0000     .8..............
2000003c:	0000 0000 1db6 1000 380e 1000 09da 2000     .........8..... 
2000004c:	380e 1000 380e 1000 380e 1000 380e 1000     .8...8...8...8..
2000005c:	380e 1000 380e 1000 1db2 1000 380e 1000     .8...8.......8..
2000006c:	380e 1000 380e 1000 380e 1000 380e 1000     .8...8...8...8..
2000007c:	380e 1000 0a10 2000 380e 1000 380e 1000     .8..... .8...8..
2000008c:	380e 1000 380e 1000 380e 1000 380e 1000     .8...8...8...8..
2000009c:	380e 1000 1dba 1000 1dce 1000 1f36 1000     .8..........6...
200000ac:	1f78 1000 1f7c 1000 1f80 1000 1f84 1000     x...|...........
200000bc:	1f88 1000                                   ....

200000c0 <adv_tx_buf_ir>:
200000c0:	0000 2542 2211 4433 6655 0102 1b06 0003     ..B%."3DUf......
200000d0:	0001 0000 0000 0000 0000 0000 0000 0000     ................
	...

200000e8 <rf_cfg>:
200000e8:	0038 0100 bed6 8e89 0000 0000 2004 014e     8............ N.
200000f8:	0053 0301 5555 0055 065b 0100 0000 0000     S...UUU.[.......
20000108:	0000 0000 2700 0000 0000 0000 0000 0000     .....'..........
	...

20000134 <sum1_num>:
20000134:	0018 0000                                   ....

20000138 <adv_tx_data_buf>:
20000138:	0000 2542 2211 4433 6655 0102 1b06 0003     ..B%."3DUf......
20000148:	0001 0000 0000 0000 0000 0000 0000 0000     ................
	...

20000160 <adv_tx_bugger_buf>:
20000160:	0000 2542 2211 4433 6655 0102 1b06 0003     ..B%."3DUf......
20000170:	0001 0000 0000 0000 0000 0000 0000 0000     ................
	...

20000188 <adv_tx_sync_buf>:
20000188:	0000 2542 2211 4433 6655 0102 1b06 0003     ..B%."3DUf......
20000198:	0001 0000 0000 0000 0000 0000 0000 0000     ................
	...

200001b0 <coeffs050>:
200001b0:	38a9 0000 aede ffff 38a9 0000 5a6d 0000     .8.......8..mZ..
200001c0:	c09d ffff 38b2 0000 abd9 ffff 38b2 0000     .....8.......8..
200001d0:	5f44 0000 c094 ffff 4e45 0000 8dd4 ffff     D_......EN......
200001e0:	4e45 0000 5a81 0000 c3f0 ffff               EN...Z......

200001ec <coeffs090>:
200001ec:	3f40 0000 a36c ffff 3f40 0000 5e5e 0000     @?..l...@?..^^..
200001fc:	c252 ffff 226a 0000 d6e3 ffff 226a 0000     R...j"......j"..
2000020c:	533d 0000 d10f ffff 0e85 0000 0e85 0000     =S..............
2000021c:	0000 0000 208b 0000 0000 0000               ..... ......

20000228 <sum0_num>:
20000228:	0008 0000                                   ....

2000022c <is_rx>:
2000022c:	0001 0000                                   ....

20000230 <reversed_access>:
20000230:	201c 2000                                   . . 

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
2000027c:	032c 2000 6000 0000 20f8 2000 6000 0000     ,.. .`... . .`..
2000028c:	0364 2000 6000 0000 0344 2000 6000 0000     d.. .`..D.. .`..
2000029c:	0000 0000 6000 0000 033c 2000 6000 0000     .....`..<.. .`..
200002ac:	035c 2000 6000 0000 0460 2000 6008 0000     \.. .`..`.. .`..

200002bc <rf_call_desc_list_tx_process>:
200002bc:	0354 2000 6000 0000 04b0 2000 6000 0000     T.. .`..... .`..
200002cc:	2110 2000 6000 0000 037c 2000 6000 0000     .!. .`..|.. .`..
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
200003ac:	2128 2000 1008 0007                         (!. ....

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
20000678:	0007a023          	sw	zero,0(a5) # 1f000000 <__etext+0xeffa9d8>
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
200006dc:	06c1                	addi	a3,a3,16 # 1f000010 <__etext+0xeffa9e8>
200006de:	4288                	lw	a0,0(a3)
200006e0:	00279713          	slli	a4,a5,0x2
200006e4:	972e                	add	a4,a4,a1
200006e6:	c308                	sw	a0,0(a4)
    for(i=0;i<len_word;i++)
200006e8:	0785                	addi	a5,a5,1 # 1f000001 <__etext+0xeffa9d9>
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
200006f8:	df840413          	addi	s0,s0,-520 # 20001df8 <wdalignbuf>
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
20000742:	00072023          	sw	zero,0(a4) # 1f000000 <__etext+0xeffa9d8>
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
20000756:	ffc60793          	addi	a5,a2,-4 # ffff8ffc <__StackTop+0xdfff4ffc>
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
200007a0:	df858593          	addi	a1,a1,-520 # 20001df8 <wdalignbuf>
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
200007b8:	df870593          	addi	a1,a4,-520 # 20001df8 <wdalignbuf>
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
200007f0:	0007a023          	sw	zero,0(a5) # 1f000000 <__etext+0xeffa9d8>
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
200008ac:	df868693          	addi	a3,a3,-520 # 20001df8 <wdalignbuf>
200008b0:	8536                	mv	a0,a3
200008b2:	c816                	sw	t0,16(sp)
200008b4:	c61a                	sw	t1,12(sp)
200008b6:	c432                	sw	a2,8(sp)
200008b8:	f0004097          	auipc	ra,0xf0004
200008bc:	740080e7          	jalr	1856(ra) # 10004ff8 <memcpy>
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
2000097c:	df858593          	addi	a1,a1,-520 # 20001df8 <wdalignbuf>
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
200009ac:	f0004097          	auipc	ra,0xf0004
200009b0:	64c080e7          	jalr	1612(ra) # 10004ff8 <memcpy>
200009b4:	47c2                	lw	a5,16(sp)
200009b6:	4332                	lw	t1,12(sp)
200009b8:	46a2                	lw	a3,8(sp)
200009ba:	4612                	lw	a2,4(sp)
			dst_addr += (1 << cur_len_bits);
200009bc:	9432                	add	s0,s0,a2
		for (int i = 0; i < cur_tms; i++)
200009be:	0305                	addi	t1,t1,1 # 19001 <hal_clock.c.df309dfa+0x10e5>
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
200009f2:	26d9                	jal	20000db8 <RF_2G4_RADIO_Handler>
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
20000a3e:	8e440413          	addi	s0,s0,-1820 # 200018e4 <__data_end__>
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
20000a58:	4f842783          	lw	a5,1272(s0)
        elapsed = (0xFFFFFFFF - ir_last_time) + current_time + 1;
20000a5c:	4f842783          	lw	a5,1272(s0)
    ir_last_time = current_time;
20000a60:	4ee42c23          	sw	a4,1272(s0)
        elapsed = (0xFFFFFFFF - ir_last_time) + current_time + 1;
20000a64:	40f707b3          	sub	a5,a4,a5
    if(ir_state == 0) {
20000a68:	59044703          	lbu	a4,1424(s0)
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
20000a84:	59944783          	lbu	a5,1433(s0)
20000a88:	cb91                	beqz	a5,20000a9c <GPIO_Handler+0x8c>
20000a8a:	58842783          	lw	a5,1416(s0)
20000a8e:	c799                	beqz	a5,20000a9c <GPIO_Handler+0x8c>
                ir_data_callback(ir_last_cmd,0x01);
20000a90:	58842783          	lw	a5,1416(s0)
20000a94:	59844503          	lbu	a0,1432(s0)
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
20000ac6:	58f40823          	sb	a5,1424(s0)
            ir_bits = 0;
20000aca:	580408a3          	sb	zero,1425(s0)
            ir_data = 0;
20000ace:	58042a23          	sw	zero,1428(s0)
		ir_lead_callback();
20000ad2:	58c42783          	lw	a5,1420(s0)
20000ad6:	9782                	jalr	a5
        return;
20000ad8:	b7d1                	j	20000a9c <GPIO_Handler+0x8c>
    if(ir_state == 1) {
20000ada:	59044703          	lbu	a4,1424(s0)
20000ade:	4605                	li	a2,1
20000ae0:	0ff77693          	zext.b	a3,a4
20000ae4:	fac71ce3          	bne	a4,a2,20000a9c <GPIO_Handler+0x8c>
        if(pulse_time >= NEC_LOGIC1_MIN && pulse_time <= NEC_LOGIC1_MAX) {
20000ae8:	8f878713          	addi	a4,a5,-1800
20000aec:	00f73633          	sltu	a2,a4,a5
20000af0:	0ad61b63          	bne	a2,a3,20000ba6 <GPIO_Handler+0x196>
20000af4:	2ee00693          	li	a3,750
20000af8:	0ae6e763          	bltu	a3,a4,20000ba6 <GPIO_Handler+0x196>
            ir_data = (ir_data << 1) | 1;
20000afc:	59442783          	lw	a5,1428(s0)
20000b00:	0786                	slli	a5,a5,0x1
20000b02:	0017e793          	ori	a5,a5,1
            ir_data = (ir_data << 1);
20000b06:	58f42a23          	sw	a5,1428(s0)
            ir_bits++;
20000b0a:	59144783          	lbu	a5,1425(s0)
20000b0e:	0785                	addi	a5,a5,1
20000b10:	0ff7f793          	zext.b	a5,a5
20000b14:	58f408a3          	sb	a5,1425(s0)
        if(ir_bits >= 32) {
20000b18:	59144703          	lbu	a4,1425(s0)
20000b1c:	47fd                	li	a5,31
20000b1e:	f6e7ffe3          	bgeu	a5,a4,20000a9c <GPIO_Handler+0x8c>
            uint32_t flipped_data = 0;
20000b22:	4701                	li	a4,0
            for(int i = 0; i < 32; i++) {
20000b24:	4781                	li	a5,0
                if(ir_data & (1 << i))
20000b26:	4585                	li	a1,1
                    flipped_data |= (1 << (31 - i));
20000b28:	80000537          	lui	a0,0x80000
            for(int i = 0; i < 32; i++) {
20000b2c:	02000613          	li	a2,32
                if(ir_data & (1 << i))
20000b30:	59442303          	lw	t1,1428(s0)
20000b34:	00f596b3          	sll	a3,a1,a5
20000b38:	0066f6b3          	and	a3,a3,t1
20000b3c:	c681                	beqz	a3,20000b44 <GPIO_Handler+0x134>
                    flipped_data |= (1 << (31 - i));
20000b3e:	00f556b3          	srl	a3,a0,a5
20000b42:	8f55                	or	a4,a4,a3
            for(int i = 0; i < 32; i++) {
20000b44:	0785                	addi	a5,a5,1
20000b46:	fec795e3          	bne	a5,a2,20000b30 <GPIO_Handler+0x120>
            ir_data = flipped_data;
20000b4a:	58e42a23          	sw	a4,1428(s0)
            uint8_t cmd = (ir_data >> 16) & 0xFF;
20000b4e:	59442783          	lw	a5,1428(s0)
            uint8_t cmd_inv = (ir_data >> 24) & 0xFF;
20000b52:	59442703          	lw	a4,1428(s0)
            if((cmd ^ cmd_inv) == 0xFF) {
20000b56:	0ff00693          	li	a3,255
            uint8_t cmd = (ir_data >> 16) & 0xFF;
20000b5a:	83c1                	srli	a5,a5,0x10
20000b5c:	0ff7f793          	zext.b	a5,a5
            uint8_t cmd_inv = (ir_data >> 24) & 0xFF;
20000b60:	8361                	srli	a4,a4,0x18
            if((cmd ^ cmd_inv) == 0xFF) {
20000b62:	8f3d                	xor	a4,a4,a5
20000b64:	02d71e63          	bne	a4,a3,20000ba0 <GPIO_Handler+0x190>
                if((ir_data & 0xFFFFU) == IR_ADDR_CODE && cmd <= 0x1FU) {
20000b68:	59442683          	lw	a3,1428(s0)
20000b6c:	6731                	lui	a4,0xc
20000b6e:	a4570713          	addi	a4,a4,-1467 # ba45 <driver_clkcal.c.bfc47ba2+0x42f>
20000b72:	06c2                	slli	a3,a3,0x10
20000b74:	82c1                	srli	a3,a3,0x10
20000b76:	04e69463          	bne	a3,a4,20000bbe <GPIO_Handler+0x1ae>
20000b7a:	477d                	li	a4,31
20000b7c:	04f76163          	bltu	a4,a5,20000bbe <GPIO_Handler+0x1ae>
                    ir_foreign = 0;
20000b80:	4e040e23          	sb	zero,1276(s0)
                    ir_last_cmd = cmd;
20000b84:	58f40c23          	sb	a5,1432(s0)
                    ir_valid_cmd = 1; // 유효 명령 있음 표시
20000b88:	4785                	li	a5,1
20000b8a:	58f40ca3          	sb	a5,1433(s0)
                    if(ir_data_callback) {
20000b8e:	58842783          	lw	a5,1416(s0)
20000b92:	c799                	beqz	a5,20000ba0 <GPIO_Handler+0x190>
                        ir_data_callback(ir_data,0x00);
20000b94:	58842783          	lw	a5,1416(s0)
20000b98:	59442503          	lw	a0,1428(s0)
20000b9c:	4581                	li	a1,0
20000b9e:	9782                	jalr	a5
            ir_state = 0;
20000ba0:	58040823          	sb	zero,1424(s0)
20000ba4:	bde5                	j	20000a9c <GPIO_Handler+0x8c>
        } else if(pulse_time >= NEC_LOGIC0_MIN && pulse_time <= NEC_LOGIC0_MAX) {
20000ba6:	c7c78713          	addi	a4,a5,-900
20000baa:	fef77be3          	bgeu	a4,a5,20000ba0 <GPIO_Handler+0x190>
20000bae:	25800793          	li	a5,600
20000bb2:	fee7e7e3          	bltu	a5,a4,20000ba0 <GPIO_Handler+0x190>
            ir_data = (ir_data << 1);
20000bb6:	59442783          	lw	a5,1428(s0)
20000bba:	0786                	slli	a5,a5,0x1
20000bbc:	b7a9                	j	20000b06 <GPIO_Handler+0xf6>
                    ir_foreign = 1;
20000bbe:	4785                	li	a5,1
20000bc0:	4ef40e23          	sb	a5,1276(s0)
                    ir_valid_cmd = 0;
20000bc4:	58040ca3          	sb	zero,1433(s0)
                    ir_rejected = ir_data;
20000bc8:	59442783          	lw	a5,1428(s0)
20000bcc:	6cf42823          	sw	a5,1744(s0)
20000bd0:	bfc1                	j	20000ba0 <GPIO_Handler+0x190>

20000bd2 <rf_2g4_rx_handler>:
		((uint32_t)rx_data[18] << 24) | ((uint32_t)rx_data[19] << 16) |
20000bd2:	01254703          	lbu	a4,18(a0) # 80000012 <__StackTop+0x5fffc012>
20000bd6:	01354783          	lbu	a5,19(a0)
	event_queue[write_idx].type = EVENT_BLE;
20000bda:	20002337          	lui	t1,0x20002
20000bde:	0762                	slli	a4,a4,0x18
20000be0:	07c2                	slli	a5,a5,0x10
20000be2:	8f5d                	or	a4,a4,a5
		((uint32_t)rx_data[20] << 8)  |  (uint32_t)rx_data[21],
20000be4:	01554783          	lbu	a5,21(a0)
20000be8:	8e430313          	addi	t1,t1,-1820 # 200018e4 <__data_end__>
	event_send_ble(rx_data[15], rx_data[17], rx_data[16],
20000bec:	00f54583          	lbu	a1,15(a0)
20000bf0:	8f5d                	or	a4,a4,a5
		((uint32_t)rx_data[20] << 8)  |  (uint32_t)rx_data[21],
20000bf2:	01454783          	lbu	a5,20(a0)
	event_send_ble(rx_data[15], rx_data[17], rx_data[16],
20000bf6:	01154603          	lbu	a2,17(a0)
20000bfa:	01054683          	lbu	a3,16(a0)
20000bfe:	01654283          	lbu	t0,22(a0)
20000c02:	34934503          	lbu	a0,841(t1)
		((uint32_t)rx_data[20] << 8)  |  (uint32_t)rx_data[21],
20000c06:	07a2                	slli	a5,a5,0x8
	event_send_ble(rx_data[15], rx_data[17], rx_data[16],
20000c08:	8f5d                	or	a4,a4,a5
20000c0a:	47b1                	li	a5,12
20000c0c:	02f507b3          	mul	a5,a0,a5
20000c10:	438d                	li	t2,3
	write_idx = (write_idx + 1) % EVENT_QUEUE_MAX;
20000c12:	0505                	addi	a0,a0,1
	event_queue[write_idx].type = EVENT_BLE;
20000c14:	979a                	add	a5,a5,t1
20000c16:	34778623          	sb	t2,844(a5)
	event_queue[write_idx].data = payload;
20000c1a:	34e7a823          	sw	a4,848(a5)
	event_queue[write_idx].group = group;
20000c1e:	34b78a23          	sb	a1,852(a5)
	event_queue[write_idx].ev = ev;
20000c22:	34c78aa3          	sb	a2,853(a5)
	event_queue[write_idx].id = id;
20000c26:	34d78b23          	sb	a3,854(a5)
	event_queue[write_idx].press = press;
20000c2a:	34578ba3          	sb	t0,855(a5)
	write_idx = (write_idx + 1) % EVENT_QUEUE_MAX;
20000c2e:	47d1                	li	a5,20
20000c30:	02f56533          	rem	a0,a0,a5
20000c34:	34a304a3          	sb	a0,841(t1)
}
20000c38:	8082                	ret

20000c3a <poweron_unused_gpio_mask_parse_and_set>:
20000c3a:	1171                	addi	sp,sp,-4
20000c3c:	c022                	sw	s0,0(sp)
20000c3e:	40010337          	lui	t1,0x40010
20000c42:	03032703          	lw	a4,48(t1) # 40010030 <__StackTop+0x2000c030>
20000c46:	fff54793          	not	a5,a0
20000c4a:	8ff9                	and	a5,a5,a4
20000c4c:	02f32823          	sw	a5,48(t1)
20000c50:	20030313          	addi	t1,t1,512
20000c54:	4291                	li	t0,4
20000c56:	40010437          	lui	s0,0x40010
20000c5a:	21840413          	addi	s0,s0,536 # 40010218 <__StackTop+0x2000c218>
20000c5e:	a025                	j	20000c86 <poweron_unused_gpio_mask_parse_and_set+0x4c>
20000c60:	8105                	srli	a0,a0,0x1
20000c62:	0722                	slli	a4,a4,0x8
20000c64:	06a2                	slli	a3,a3,0x8
20000c66:	0785                	addi	a5,a5,1
20000c68:	00578a63          	beq	a5,t0,20000c7c <poweron_unused_gpio_mask_parse_and_set+0x42>
20000c6c:	00157593          	andi	a1,a0,1
20000c70:	d9e5                	beqz	a1,20000c60 <poweron_unused_gpio_mask_parse_and_set+0x26>
20000c72:	fff74593          	not	a1,a4
20000c76:	8e6d                	and	a2,a2,a1
20000c78:	8e55                	or	a2,a2,a3
20000c7a:	b7dd                	j	20000c60 <poweron_unused_gpio_mask_parse_and_set+0x26>
20000c7c:	00c3a023          	sw	a2,0(t2)
20000c80:	0311                	addi	t1,t1,4
20000c82:	00830b63          	beq	t1,s0,20000c98 <poweron_unused_gpio_mask_parse_and_set+0x5e>
20000c86:	839a                	mv	t2,t1
20000c88:	00032603          	lw	a2,0(t1)
20000c8c:	0a000693          	li	a3,160
20000c90:	0ff00713          	li	a4,255
20000c94:	4781                	li	a5,0
20000c96:	bfd9                	j	20000c6c <poweron_unused_gpio_mask_parse_and_set+0x32>
20000c98:	4402                	lw	s0,0(sp)
20000c9a:	0111                	addi	sp,sp,4
20000c9c:	8082                	ret

20000c9e <delay_us>:
20000c9e:	1171                	addi	sp,sp,-4
20000ca0:	420007b7          	lui	a5,0x42000
20000ca4:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
20000ca8:	c03e                	sw	a5,0(sp)
20000caa:	420006b7          	lui	a3,0x42000
20000cae:	1046a783          	lw	a5,260(a3) # 42000104 <__StackTop+0x21ffc104>
20000cb2:	4702                	lw	a4,0(sp)
20000cb4:	8f99                	sub	a5,a5,a4
20000cb6:	fea7ece3          	bltu	a5,a0,20000cae <delay_us+0x10>
20000cba:	0111                	addi	sp,sp,4
20000cbc:	8082                	ret

20000cbe <delay_ms>:
20000cbe:	1171                	addi	sp,sp,-4
20000cc0:	c006                	sw	ra,0(sp)
20000cc2:	3e800793          	li	a5,1000
20000cc6:	02f50533          	mul	a0,a0,a5
20000cca:	3fd1                	jal	20000c9e <delay_us>
20000ccc:	4082                	lw	ra,0(sp)
20000cce:	0111                	addi	sp,sp,4
20000cd0:	8082                	ret

20000cd2 <omw_svc_2g4_update_rx_to>:
20000cd2:	200027b7          	lui	a5,0x20002
20000cd6:	06078793          	addi	a5,a5,96 # 20002060 <rf_2g4_rx_pkt_desc>
20000cda:	0007a023          	sw	zero,0(a5)
20000cde:	0542                	slli	a0,a0,0x10
20000ce0:	09056513          	ori	a0,a0,144
20000ce4:	c3c8                	sw	a0,4(a5)
20000ce6:	8082                	ret

20000ce8 <omw_svc_2g4_set_access_word>:
20000ce8:	1131                	addi	sp,sp,-20
20000cea:	c806                	sw	ra,16(sp)
20000cec:	c622                	sw	s0,12(sp)
20000cee:	c426                	sw	s1,8(sp)
20000cf0:	200027b7          	lui	a5,0x20002
20000cf4:	00a7ac23          	sw	a0,24(a5) # 20002018 <rf_2g4_mgr+0x4>
20000cf8:	420007b7          	lui	a5,0x42000
20000cfc:	4fbc                	lw	a5,88(a5)
20000cfe:	83a1                	srli	a5,a5,0x8
20000d00:	8b85                	andi	a5,a5,1
20000d02:	c7d1                	beqz	a5,20000d8e <omw_svc_2g4_set_access_word+0xa6>
20000d04:	4401                	li	s0,0
20000d06:	200004b7          	lui	s1,0x20000
20000d0a:	200027b7          	lui	a5,0x20002
20000d0e:	01478793          	addi	a5,a5,20 # 20002014 <rf_2g4_mgr>
20000d12:	c23e                	sw	a5,4(sp)
20000d14:	2304a783          	lw	a5,560(s1) # 20000230 <reversed_access>
20000d18:	97a2                	add	a5,a5,s0
20000d1a:	c03e                	sw	a5,0(sp)
20000d1c:	4712                	lw	a4,4(sp)
20000d1e:	008707b3          	add	a5,a4,s0
20000d22:	0047c503          	lbu	a0,4(a5)
20000d26:	f0003097          	auipc	ra,0xf0003
20000d2a:	37a080e7          	jalr	890(ra) # 100040a0 <reverse8>
20000d2e:	4782                	lw	a5,0(sp)
20000d30:	00a78023          	sb	a0,0(a5)
20000d34:	0405                	addi	s0,s0,1
20000d36:	4791                	li	a5,4
20000d38:	fcf41ee3          	bne	s0,a5,20000d14 <omw_svc_2g4_set_access_word+0x2c>
20000d3c:	200007b7          	lui	a5,0x20000
20000d40:	2307a783          	lw	a5,560(a5) # 20000230 <reversed_access>
20000d44:	4398                	lw	a4,0(a5)
20000d46:	420007b7          	lui	a5,0x42000
20000d4a:	08e7a023          	sw	a4,128(a5) # 42000080 <__StackTop+0x21ffc080>
20000d4e:	200027b7          	lui	a5,0x20002
20000d52:	0187c783          	lbu	a5,24(a5) # 20002018 <rf_2g4_mgr+0x4>
20000d56:	8b85                	andi	a5,a5,1
20000d58:	40f007b3          	neg	a5,a5
20000d5c:	fab7f793          	andi	a5,a5,-85
20000d60:	0aa78793          	addi	a5,a5,170
20000d64:	200026b7          	lui	a3,0x20002
20000d68:	05068693          	addi	a3,a3,80 # 20002050 <rf_2g4_preamble>
20000d6c:	0ff7f793          	zext.b	a5,a5
20000d70:	00879713          	slli	a4,a5,0x8
20000d74:	97ba                	add	a5,a5,a4
20000d76:	01079713          	slli	a4,a5,0x10
20000d7a:	97ba                	add	a5,a5,a4
20000d7c:	c29c                	sw	a5,0(a3)
20000d7e:	c2dc                	sw	a5,4(a3)
20000d80:	c69c                	sw	a5,8(a3)
20000d82:	c6dc                	sw	a5,12(a3)
20000d84:	40c2                	lw	ra,16(sp)
20000d86:	4432                	lw	s0,12(sp)
20000d88:	44a2                	lw	s1,8(sp)
20000d8a:	0151                	addi	sp,sp,20
20000d8c:	8082                	ret
20000d8e:	420007b7          	lui	a5,0x42000
20000d92:	08a7a023          	sw	a0,128(a5) # 42000080 <__StackTop+0x21ffc080>
20000d96:	bf65                	j	20000d4e <omw_svc_2g4_set_access_word+0x66>

20000d98 <omw_svc_2g4_get_sync_time>:
20000d98:	420007b7          	lui	a5,0x42000
20000d9c:	5fc8                	lw	a0,60(a5)
20000d9e:	8082                	ret

20000da0 <omw_svc_2g4_get_pend_time>:
20000da0:	420007b7          	lui	a5,0x42000
20000da4:	43a8                	lw	a0,64(a5)
20000da6:	8082                	ret

20000da8 <omw_svc_24g_is_txrx_idle>:
20000da8:	420007b7          	lui	a5,0x42000
20000dac:	43c8                	lw	a0,4(a5)
20000dae:	8909                	andi	a0,a0,2
20000db0:	8082                	ret
20000db2:	8082                	ret
20000db4:	8082                	ret

20000db6 <omw_svc_24g_sync_end>:
20000db6:	8082                	ret

20000db8 <RF_2G4_RADIO_Handler>:
20000db8:	1141                	addi	sp,sp,-16
20000dba:	c606                	sw	ra,12(sp)
20000dbc:	c422                	sw	s0,8(sp)
20000dbe:	c226                	sw	s1,4(sp)
20000dc0:	420007b7          	lui	a5,0x42000
20000dc4:	4705                	li	a4,1
20000dc6:	06e78223          	sb	a4,100(a5) # 42000064 <__StackTop+0x21ffc064>
20000dca:	43c0                	lw	s0,4(a5)
20000dcc:	01041793          	slli	a5,s0,0x10
20000dd0:	83c1                	srli	a5,a5,0x10
20000dd2:	c03e                	sw	a5,0(sp)
20000dd4:	00847493          	andi	s1,s0,8
20000dd8:	8811                	andi	s0,s0,4
20000dda:	200007b7          	lui	a5,0x20000
20000dde:	22c7c783          	lbu	a5,556(a5) # 2000022c <is_rx>
20000de2:	0ff7f793          	zext.b	a5,a5
20000de6:	cfdd                	beqz	a5,20000ea4 <RF_2G4_RADIO_Handler+0xec>
20000de8:	200027b7          	lui	a5,0x20002
20000dec:	00d7c783          	lbu	a5,13(a5) # 2000200d <is_sync>
20000df0:	0ff7f793          	zext.b	a5,a5
20000df4:	ebc5                	bnez	a5,20000ea4 <RF_2G4_RADIO_Handler+0xec>
20000df6:	04049a63          	bnez	s1,20000e4a <RF_2G4_RADIO_Handler+0x92>
20000dfa:	200027b7          	lui	a5,0x20002
20000dfe:	0e07a623          	sw	zero,236(a5) # 200020ec <rf_stop_desc>
20000e02:	42001737          	lui	a4,0x42001
20000e06:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
20000e0a:	0ff7f793          	zext.b	a5,a5
20000e0e:	20002637          	lui	a2,0x20002
20000e12:	0ef62823          	sw	a5,240(a2) # 200020f0 <rssi>
20000e16:	1ec74783          	lbu	a5,492(a4)
20000e1a:	0ff7f793          	zext.b	a5,a5
20000e1e:	200026b7          	lui	a3,0x20002
20000e22:	0ef6aa23          	sw	a5,244(a3) # 200020f4 <rx_gain>
20000e26:	00070023          	sb	zero,0(a4)
20000e2a:	420007b7          	lui	a5,0x42000
20000e2e:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
20000e32:	200027b7          	lui	a5,0x20002
20000e36:	0e87c783          	lbu	a5,232(a5) # 200020e8 <rf_2g4_wait_ack>
20000e3a:	4705                	li	a4,1
20000e3c:	0ae79763          	bne	a5,a4,20000eea <RF_2G4_RADIO_Handler+0x132>
20000e40:	200027b7          	lui	a5,0x20002
20000e44:	0e078423          	sb	zero,232(a5) # 200020e8 <rf_2g4_wait_ack>
20000e48:	a8e9                	j	20000f22 <RF_2G4_RADIO_Handler+0x16a>
20000e4a:	37b5                	jal	20000db6 <omw_svc_24g_sync_end>
20000e4c:	200027b7          	lui	a5,0x20002
20000e50:	4705                	li	a4,1
20000e52:	00e786a3          	sb	a4,13(a5) # 2000200d <is_sync>
20000e56:	4782                	lw	a5,0(sp)
20000e58:	8b89                	andi	a5,a5,2
20000e5a:	cbfd                	beqz	a5,20000f50 <RF_2G4_RADIO_Handler+0x198>
20000e5c:	200027b7          	lui	a5,0x20002
20000e60:	0e07a623          	sw	zero,236(a5) # 200020ec <rf_stop_desc>
20000e64:	42001737          	lui	a4,0x42001
20000e68:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
20000e6c:	0ff7f793          	zext.b	a5,a5
20000e70:	20002637          	lui	a2,0x20002
20000e74:	0ef62823          	sw	a5,240(a2) # 200020f0 <rssi>
20000e78:	1ec74783          	lbu	a5,492(a4)
20000e7c:	0ff7f793          	zext.b	a5,a5
20000e80:	200026b7          	lui	a3,0x20002
20000e84:	0ef6aa23          	sw	a5,244(a3) # 200020f4 <rx_gain>
20000e88:	00070023          	sb	zero,0(a4)
20000e8c:	420007b7          	lui	a5,0x42000
20000e90:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
20000e94:	200027b7          	lui	a5,0x20002
20000e98:	0e87c783          	lbu	a5,232(a5) # 200020e8 <rf_2g4_wait_ack>
20000e9c:	4705                	li	a4,1
20000e9e:	04e79663          	bne	a5,a4,20000eea <RF_2G4_RADIO_Handler+0x132>
20000ea2:	a0ad                	j	20000f0c <RF_2G4_RADIO_Handler+0x154>
20000ea4:	200027b7          	lui	a5,0x20002
20000ea8:	0e07a623          	sw	zero,236(a5) # 200020ec <rf_stop_desc>
20000eac:	42001737          	lui	a4,0x42001
20000eb0:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
20000eb4:	0ff7f793          	zext.b	a5,a5
20000eb8:	20002637          	lui	a2,0x20002
20000ebc:	0ef62823          	sw	a5,240(a2) # 200020f0 <rssi>
20000ec0:	1ec74783          	lbu	a5,492(a4)
20000ec4:	0ff7f793          	zext.b	a5,a5
20000ec8:	200026b7          	lui	a3,0x20002
20000ecc:	0ef6aa23          	sw	a5,244(a3) # 200020f4 <rx_gain>
20000ed0:	00070023          	sb	zero,0(a4)
20000ed4:	420007b7          	lui	a5,0x42000
20000ed8:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
20000edc:	200027b7          	lui	a5,0x20002
20000ee0:	0e87c783          	lbu	a5,232(a5) # 200020e8 <rf_2g4_wait_ack>
20000ee4:	4705                	li	a4,1
20000ee6:	02e78263          	beq	a5,a4,20000f0a <RF_2G4_RADIO_Handler+0x152>
20000eea:	4709                	li	a4,2
20000eec:	06e78763          	beq	a5,a4,20000f5a <RF_2G4_RADIO_Handler+0x1a2>
20000ef0:	470d                	li	a4,3
20000ef2:	08e78263          	beq	a5,a4,20000f76 <RF_2G4_RADIO_Handler+0x1be>
20000ef6:	200027b7          	lui	a5,0x20002
20000efa:	0267c783          	lbu	a5,38(a5) # 20002026 <rf_2g4_mgr+0x12>
20000efe:	c3d5                	beqz	a5,20000fa2 <RF_2G4_RADIO_Handler+0x1ea>
20000f00:	0a048963          	beqz	s1,20000fb2 <RF_2G4_RADIO_Handler+0x1fa>
20000f04:	0a041763          	bnez	s0,20000fb2 <RF_2G4_RADIO_Handler+0x1fa>
20000f08:	a871                	j	20000fa4 <RF_2G4_RADIO_Handler+0x1ec>
20000f0a:	d89d                	beqz	s1,20000e40 <RF_2G4_RADIO_Handler+0x88>
20000f0c:	200027b7          	lui	a5,0x20002
20000f10:	0e078423          	sb	zero,232(a5) # 200020e8 <rf_2g4_wait_ack>
20000f14:	200027b7          	lui	a5,0x20002
20000f18:	01478793          	addi	a5,a5,20 # 20002014 <rf_2g4_mgr>
20000f1c:	4705                	li	a4,1
20000f1e:	02e78823          	sb	a4,48(a5)
20000f22:	200027b7          	lui	a5,0x20002
20000f26:	01478793          	addi	a5,a5,20 # 20002014 <rf_2g4_mgr>
20000f2a:	020787a3          	sb	zero,47(a5)
20000f2e:	200007b7          	lui	a5,0x20000
20000f32:	22c7c783          	lbu	a5,556(a5) # 2000022c <is_rx>
20000f36:	0ff7f793          	zext.b	a5,a5
20000f3a:	c3b9                	beqz	a5,20000f80 <RF_2G4_RADIO_Handler+0x1c8>
20000f3c:	200007b7          	lui	a5,0x20000
20000f40:	22078623          	sb	zero,556(a5) # 2000022c <is_rx>
20000f44:	4505                	li	a0,1
20000f46:	c099                	beqz	s1,20000f4c <RF_2G4_RADIO_Handler+0x194>
20000f48:	00803533          	snez	a0,s0
20000f4c:	0fd000ef          	jal	20001848 <omw_svc_24g_rx_end>
20000f50:	40b2                	lw	ra,12(sp)
20000f52:	4422                	lw	s0,8(sp)
20000f54:	4492                	lw	s1,4(sp)
20000f56:	0141                	addi	sp,sp,16
20000f58:	8082                	ret
20000f5a:	200027b7          	lui	a5,0x20002
20000f5e:	0267c783          	lbu	a5,38(a5) # 20002026 <rf_2g4_mgr+0x12>
20000f62:	c395                	beqz	a5,20000f86 <RF_2G4_RADIO_Handler+0x1ce>
20000f64:	00048463          	beqz	s1,20000f6c <RF_2G4_RADIO_Handler+0x1b4>
20000f68:	02040063          	beqz	s0,20000f88 <RF_2G4_RADIO_Handler+0x1d0>
20000f6c:	200027b7          	lui	a5,0x20002
20000f70:	0e078423          	sb	zero,232(a5) # 200020e8 <rf_2g4_wait_ack>
20000f74:	b77d                	j	20000f22 <RF_2G4_RADIO_Handler+0x16a>
20000f76:	200027b7          	lui	a5,0x20002
20000f7a:	0e078423          	sb	zero,232(a5) # 200020e8 <rf_2g4_wait_ack>
20000f7e:	b755                	j	20000f22 <RF_2G4_RADIO_Handler+0x16a>
20000f80:	0b5000ef          	jal	20001834 <omw_svc_24g_tx_end>
20000f84:	b7f1                	j	20000f50 <RF_2G4_RADIO_Handler+0x198>
20000f86:	d0fd                	beqz	s1,20000f6c <RF_2G4_RADIO_Handler+0x1b4>
20000f88:	200027b7          	lui	a5,0x20002
20000f8c:	470d                	li	a4,3
20000f8e:	0ee78423          	sb	a4,232(a5) # 200020e8 <rf_2g4_wait_ack>
20000f92:	200027b7          	lui	a5,0x20002
20000f96:	01478793          	addi	a5,a5,20 # 20002014 <rf_2g4_mgr>
20000f9a:	4705                	li	a4,1
20000f9c:	02e78823          	sb	a4,48(a5)
20000fa0:	b779                	j	20000f2e <RF_2G4_RADIO_Handler+0x176>
20000fa2:	c881                	beqz	s1,20000fb2 <RF_2G4_RADIO_Handler+0x1fa>
20000fa4:	200027b7          	lui	a5,0x20002
20000fa8:	01478793          	addi	a5,a5,20 # 20002014 <rf_2g4_mgr>
20000fac:	4705                	li	a4,1
20000fae:	02e78823          	sb	a4,48(a5)
20000fb2:	200027b7          	lui	a5,0x20002
20000fb6:	0e87c783          	lbu	a5,232(a5) # 200020e8 <rf_2g4_wait_ack>
20000fba:	fbb5                	bnez	a5,20000f2e <RF_2G4_RADIO_Handler+0x176>
20000fbc:	b79d                	j	20000f22 <RF_2G4_RADIO_Handler+0x16a>

20000fbe <omw_svc_2g4_rx_data>:
20000fbe:	1151                	addi	sp,sp,-12
20000fc0:	c406                	sw	ra,8(sp)
20000fc2:	c222                	sw	s0,4(sp)
20000fc4:	c026                	sw	s1,0(sp)
20000fc6:	87ae                	mv	a5,a1
20000fc8:	4405                	li	s0,1
20000fca:	20002737          	lui	a4,0x20002
20000fce:	01470713          	addi	a4,a4,20 # 20002014 <rf_2g4_mgr>
20000fd2:	028707a3          	sb	s0,47(a4)
20000fd6:	20000737          	lui	a4,0x20000
20000fda:	22870623          	sb	s0,556(a4) # 2000022c <is_rx>
20000fde:	20002737          	lui	a4,0x20002
20000fe2:	000706a3          	sb	zero,13(a4) # 2000200d <is_sync>
20000fe6:	20002737          	lui	a4,0x20002
20000fea:	00c74703          	lbu	a4,12(a4) # 2000200c <autolen_pkt_desc_offset>
20000fee:	0709                	addi	a4,a4,2
20000ff0:	0ff77713          	zext.b	a4,a4
20000ff4:	00371593          	slli	a1,a4,0x3
20000ff8:	20002737          	lui	a4,0x20002
20000ffc:	06070713          	addi	a4,a4,96 # 20002060 <rf_2g4_rx_pkt_desc>
20001000:	972e                	add	a4,a4,a1
20001002:	c308                	sw	a0,0(a4)
20001004:	078e                	slli	a5,a5,0x3
20001006:	17fd                	addi	a5,a5,-1
20001008:	07c2                	slli	a5,a5,0x10
2000100a:	00475583          	lhu	a1,4(a4)
2000100e:	8fcd                	or	a5,a5,a1
20001010:	c35c                	sw	a5,4(a4)
20001012:	06c2                	slli	a3,a3,0x10
20001014:	82c1                	srli	a3,a3,0x10
20001016:	420004b7          	lui	s1,0x42000
2000101a:	00d49a23          	sh	a3,20(s1) # 42000014 <__StackTop+0x21ffc014>
2000101e:	85b2                	mv	a1,a2
20001020:	20000537          	lui	a0,0x20000
20001024:	4c050513          	addi	a0,a0,1216 # 200004c0 <rf_common_desc_rx_setfreq>
20001028:	240d                	jal	2000124a <RADIO_CommonDescInit_SetFreq>
2000102a:	20002737          	lui	a4,0x20002
2000102e:	200007b7          	lui	a5,0x20000
20001032:	2a478793          	addi	a5,a5,676 # 200002a4 <rf_call_desc_list_rx_process+0x38>
20001036:	0ef72623          	sw	a5,236(a4) # 200020ec <rf_stop_desc>
2000103a:	200007b7          	lui	a5,0x20000
2000103e:	23478793          	addi	a5,a5,564 # 20000234 <rf_2g4_call_desc_list_rx>
20001042:	c4dc                	sw	a5,12(s1)
20001044:	c080                	sw	s0,0(s1)
20001046:	40a2                	lw	ra,8(sp)
20001048:	4412                	lw	s0,4(sp)
2000104a:	4482                	lw	s1,0(sp)
2000104c:	0131                	addi	sp,sp,12
2000104e:	8082                	ret

20001050 <omw_svc_2g4_tx_data>:
20001050:	1151                	addi	sp,sp,-12
20001052:	c406                	sw	ra,8(sp)
20001054:	c222                	sw	s0,4(sp)
20001056:	c026                	sw	s1,0(sp)
20001058:	8436                	mv	s0,a3
2000105a:	4485                	li	s1,1
2000105c:	20002737          	lui	a4,0x20002
20001060:	01470713          	addi	a4,a4,20 # 20002014 <rf_2g4_mgr>
20001064:	029707a3          	sb	s1,47(a4)
20001068:	20000737          	lui	a4,0x20000
2000106c:	22070623          	sb	zero,556(a4) # 2000022c <is_rx>
20001070:	20002737          	lui	a4,0x20002
20001074:	00c74703          	lbu	a4,12(a4) # 2000200c <autolen_pkt_desc_offset>
20001078:	0709                	addi	a4,a4,2
2000107a:	0ff77713          	zext.b	a4,a4
2000107e:	200026b7          	lui	a3,0x20002
20001082:	0ab69223          	sh	a1,164(a3) # 200020a4 <rf_2g4_trans_len>
20001086:	00371693          	slli	a3,a4,0x3
2000108a:	20002737          	lui	a4,0x20002
2000108e:	0a870713          	addi	a4,a4,168 # 200020a8 <rf_2g4_tx_pkt_desc>
20001092:	9736                	add	a4,a4,a3
20001094:	c308                	sw	a0,0(a4)
20001096:	00359793          	slli	a5,a1,0x3
2000109a:	17fd                	addi	a5,a5,-1
2000109c:	07c2                	slli	a5,a5,0x10
2000109e:	00475683          	lhu	a3,4(a4)
200010a2:	8fd5                	or	a5,a5,a3
200010a4:	c35c                	sw	a5,4(a4)
200010a6:	85b2                	mv	a1,a2
200010a8:	20000537          	lui	a0,0x20000
200010ac:	55050513          	addi	a0,a0,1360 # 20000550 <rf_common_desc_tx_setfreq>
200010b0:	2a69                	jal	2000124a <RADIO_CommonDescInit_SetFreq>
200010b2:	20002737          	lui	a4,0x20002
200010b6:	200007b7          	lui	a5,0x20000
200010ba:	30478793          	addi	a5,a5,772 # 20000304 <rf_call_desc_list_tx_process+0x48>
200010be:	0ef72623          	sw	a5,236(a4) # 200020ec <rf_stop_desc>
200010c2:	0442                	slli	s0,s0,0x10
200010c4:	8041                	srli	s0,s0,0x10
200010c6:	420007b7          	lui	a5,0x42000
200010ca:	00879a23          	sh	s0,20(a5) # 42000014 <__StackTop+0x21ffc014>
200010ce:	20000737          	lui	a4,0x20000
200010d2:	24c70713          	addi	a4,a4,588 # 2000024c <rf_2g4_call_desc_list_tx>
200010d6:	c7d8                	sw	a4,12(a5)
200010d8:	30047773          	csrrci	a4,mstatus,8
200010dc:	c384                	sw	s1,0(a5)
200010de:	30071073          	csrw	mstatus,a4
200010e2:	40a2                	lw	ra,8(sp)
200010e4:	4412                	lw	s0,4(sp)
200010e6:	4482                	lw	s1,0(sp)
200010e8:	0131                	addi	sp,sp,12
200010ea:	8082                	ret

200010ec <omw_svc_2g4_set_idle>:
200010ec:	420007b7          	lui	a5,0x42000
200010f0:	4709                	li	a4,2
200010f2:	c398                	sw	a4,0(a5)
200010f4:	200027b7          	lui	a5,0x20002
200010f8:	0ec7a503          	lw	a0,236(a5) # 200020ec <rf_stop_desc>
200010fc:	cd19                	beqz	a0,2000111a <omw_svc_2g4_set_idle+0x2e>
200010fe:	1151                	addi	sp,sp,-12
20001100:	c406                	sw	ra,8(sp)
20001102:	2625                	jal	2000142a <start_await_dma>
20001104:	200027b7          	lui	a5,0x20002
20001108:	01478793          	addi	a5,a5,20 # 20002014 <rf_2g4_mgr>
2000110c:	020787a3          	sb	zero,47(a5)
20001110:	02078823          	sb	zero,48(a5)
20001114:	40a2                	lw	ra,8(sp)
20001116:	0131                	addi	sp,sp,12
20001118:	8082                	ret
2000111a:	200027b7          	lui	a5,0x20002
2000111e:	01478793          	addi	a5,a5,20 # 20002014 <rf_2g4_mgr>
20001122:	020787a3          	sb	zero,47(a5)
20001126:	02078823          	sb	zero,48(a5)
2000112a:	8082                	ret

2000112c <RADIO_DescInit_Freq>:
2000112c:	1141                	addi	sp,sp,-16
2000112e:	c606                	sw	ra,12(sp)
20001130:	c422                	sw	s0,8(sp)
20001132:	c226                	sw	s1,4(sp)
20001134:	84aa                	mv	s1,a0
20001136:	00b5d713          	srli	a4,a1,0xb
2000113a:	06400793          	li	a5,100
2000113e:	02f707b3          	mul	a5,a4,a5
20001142:	e399                	bnez	a5,20001148 <RADIO_DescInit_Freq+0x1c>
20001144:	3e800793          	li	a5,1000
20001148:	7ff5f593          	andi	a1,a1,2047
2000114c:	02f58533          	mul	a0,a1,a5
20001150:	670d                	lui	a4,0x3
20001152:	ee070713          	addi	a4,a4,-288 # 2ee0 <__STACK_SIZE+0x2be0>
20001156:	02e54433          	div	s0,a0,a4
2000115a:	0c540413          	addi	s0,s0,197
2000115e:	0442                	slli	s0,s0,0x10
20001160:	8041                	srli	s0,s0,0x10
20001162:	02f74733          	div	a4,a4,a5
20001166:	02e5e5b3          	rem	a1,a1,a4
2000116a:	02f585b3          	mul	a1,a1,a5
2000116e:	67d5                	lui	a5,0x15
20001170:	55578793          	addi	a5,a5,1365 # 15555 <driver_wdt.c.c9bc7073+0x5df>
20001174:	02f585b3          	mul	a1,a1,a5
20001178:	3e800793          	li	a5,1000
2000117c:	02f5c7b3          	div	a5,a1,a5
20001180:	c03e                	sw	a5,0(sp)
20001182:	200007b7          	lui	a5,0x20000
20001186:	4c078793          	addi	a5,a5,1216 # 200004c0 <rf_common_desc_rx_setfreq>
2000118a:	04f48463          	beq	s1,a5,200011d2 <RADIO_DescInit_Freq+0xa6>
2000118e:	200027b7          	lui	a5,0x20002
20001192:	0167c783          	lbu	a5,22(a5) # 20002016 <rf_2g4_mgr+0x2>
20001196:	85be                	mv	a1,a5
20001198:	4709                	li	a4,2
2000119a:	00f77363          	bgeu	a4,a5,200011a0 <RADIO_DescInit_Freq+0x74>
2000119e:	4589                	li	a1,2
200011a0:	7d000793          	li	a5,2000
200011a4:	02f54533          	div	a0,a0,a5
200011a8:	0ff5f593          	zext.b	a1,a1
200011ac:	0ff57513          	zext.b	a0,a0
200011b0:	2e51                	jal	20001544 <RF_OnChip_Cfg_KVCO_Cal_val>
200011b2:	4681                	li	a3,0
200011b4:	4701                	li	a4,0
200011b6:	01441793          	slli	a5,s0,0x14
200011ba:	4602                	lw	a2,0(sp)
200011bc:	8fd1                	or	a5,a5,a2
200011be:	8f99                	sub	a5,a5,a4
200011c0:	8385                	srli	a5,a5,0x1
200011c2:	8fd5                	or	a5,a5,a3
200011c4:	c09c                	sw	a5,0(s1)
200011c6:	8526                	mv	a0,s1
200011c8:	40b2                	lw	ra,12(sp)
200011ca:	4422                	lw	s0,8(sp)
200011cc:	4492                	lw	s1,4(sp)
200011ce:	0141                	addi	sp,sp,16
200011d0:	8082                	ret
200011d2:	200027b7          	lui	a5,0x20002
200011d6:	0167c703          	lbu	a4,22(a5) # 20002016 <rf_2g4_mgr+0x2>
200011da:	4785                	li	a5,1
200011dc:	02f70f63          	beq	a4,a5,2000121a <RADIO_DescInit_Freq+0xee>
200011e0:	420026b7          	lui	a3,0x42002
200011e4:	0cc6a783          	lw	a5,204(a3) # 420020cc <__StackTop+0x21ffe0cc>
200011e8:	ffd00737          	lui	a4,0xffd00
200011ec:	cff70713          	addi	a4,a4,-769 # ffcffcff <__StackTop+0xdfcfbcff>
200011f0:	8ff9                	and	a5,a5,a4
200011f2:	00300737          	lui	a4,0x300
200011f6:	30070713          	addi	a4,a4,768 # 300300 <__ROM_SIZE+0x2c0300>
200011fa:	8fd9                	or	a5,a5,a4
200011fc:	0cf6a623          	sw	a5,204(a3)
20001200:	200027b7          	lui	a5,0x20002
20001204:	0167c703          	lbu	a4,22(a5) # 20002016 <rf_2g4_mgr+0x2>
20001208:	4785                	li	a5,1
2000120a:	02f70963          	beq	a4,a5,2000123c <RADIO_DescInit_Freq+0x110>
2000120e:	800006b7          	lui	a3,0x80000
20001212:	67d5                	lui	a5,0x15
20001214:	55578713          	addi	a4,a5,1365 # 15555 <driver_wdt.c.c9bc7073+0x5df>
20001218:	bf79                	j	200011b6 <RADIO_DescInit_Freq+0x8a>
2000121a:	420026b7          	lui	a3,0x42002
2000121e:	0cc6a783          	lw	a5,204(a3) # 420020cc <__StackTop+0x21ffe0cc>
20001222:	ffd00737          	lui	a4,0xffd00
20001226:	cff70713          	addi	a4,a4,-769 # ffcffcff <__StackTop+0xdfcfbcff>
2000122a:	8ff9                	and	a5,a5,a4
2000122c:	00300737          	lui	a4,0x300
20001230:	30070713          	addi	a4,a4,768 # 300300 <__ROM_SIZE+0x2c0300>
20001234:	8fd9                	or	a5,a5,a4
20001236:	0cf6a623          	sw	a5,204(a3)
2000123a:	b7d9                	j	20001200 <RADIO_DescInit_Freq+0xd4>
2000123c:	800006b7          	lui	a3,0x80000
20001240:	0002b737          	lui	a4,0x2b
20001244:	aab70713          	addi	a4,a4,-1365 # 2aaab <hal_clock.c.df309dfa+0x12b8f>
20001248:	b7bd                	j	200011b6 <RADIO_DescInit_Freq+0x8a>

2000124a <RADIO_CommonDescInit_SetFreq>:
2000124a:	1151                	addi	sp,sp,-12
2000124c:	c406                	sw	ra,8(sp)
2000124e:	4601                	li	a2,0
20001250:	3df1                	jal	2000112c <RADIO_DescInit_Freq>
20001252:	40a2                	lw	ra,8(sp)
20001254:	0131                	addi	sp,sp,12
20001256:	8082                	ret

20001258 <omw_rf_set_high_perf_apply>:
20001258:	200027b7          	lui	a5,0x20002
2000125c:	1517c783          	lbu	a5,337(a5) # 20002151 <is_high_perf>
20001260:	0ff7f793          	zext.b	a5,a5
20001264:	c7c5                	beqz	a5,2000130c <omw_rf_set_high_perf_apply+0xb4>
20001266:	200027b7          	lui	a5,0x20002
2000126a:	1507c783          	lbu	a5,336(a5) # 20002150 <is_add_rf_aon_adda_vc>
2000126e:	ef99                	bnez	a5,2000128c <omw_rf_set_high_perf_apply+0x34>
20001270:	200027b7          	lui	a5,0x20002
20001274:	15478793          	addi	a5,a5,340 # 20002154 <g_rf_cfg>
20001278:	0057c703          	lbu	a4,5(a5)
2000127c:	0709                	addi	a4,a4,2
2000127e:	00e782a3          	sb	a4,5(a5)
20001282:	200027b7          	lui	a5,0x20002
20001286:	4705                	li	a4,1
20001288:	14e78823          	sb	a4,336(a5) # 20002150 <is_add_rf_aon_adda_vc>
2000128c:	420027b7          	lui	a5,0x42002
20001290:	57b8                	lw	a4,104(a5)
20001292:	9b41                	andi	a4,a4,-16
20001294:	00476713          	ori	a4,a4,4
20001298:	d7b8                	sw	a4,104(a5)
2000129a:	57f8                	lw	a4,108(a5)
2000129c:	9b41                	andi	a4,a4,-16
2000129e:	00776713          	ori	a4,a4,7
200012a2:	d7f8                	sw	a4,108(a5)
200012a4:	5bb8                	lw	a4,112(a5)
200012a6:	9b41                	andi	a4,a4,-16
200012a8:	00776713          	ori	a4,a4,7
200012ac:	dbb8                	sw	a4,112(a5)
200012ae:	5bf8                	lw	a4,116(a5)
200012b0:	9b41                	andi	a4,a4,-16
200012b2:	00776713          	ori	a4,a4,7
200012b6:	dbf8                	sw	a4,116(a5)
200012b8:	5fb8                	lw	a4,120(a5)
200012ba:	9b41                	andi	a4,a4,-16
200012bc:	00776713          	ori	a4,a4,7
200012c0:	dfb8                	sw	a4,120(a5)
200012c2:	5ff0                	lw	a2,124(a5)
200012c4:	76fd                	lui	a3,0xfffff
200012c6:	0ff68693          	addi	a3,a3,255 # fffff0ff <__StackTop+0xdfffb0ff>
200012ca:	8e75                	and	a2,a2,a3
200012cc:	6705                	lui	a4,0x1
200012ce:	80070713          	addi	a4,a4,-2048 # 800 <__STACK_SIZE+0x500>
200012d2:	8e59                	or	a2,a2,a4
200012d4:	dff0                	sw	a2,124(a5)
200012d6:	0807a603          	lw	a2,128(a5) # 42002080 <__StackTop+0x21ffe080>
200012da:	8e75                	and	a2,a2,a3
200012dc:	8e59                	or	a2,a2,a4
200012de:	08c7a023          	sw	a2,128(a5)
200012e2:	0847a603          	lw	a2,132(a5)
200012e6:	8e75                	and	a2,a2,a3
200012e8:	8e59                	or	a2,a2,a4
200012ea:	08c7a223          	sw	a2,132(a5)
200012ee:	0887a603          	lw	a2,136(a5)
200012f2:	8ef1                	and	a3,a3,a2
200012f4:	8f55                	or	a4,a4,a3
200012f6:	08e7a423          	sw	a4,136(a5)
200012fa:	0c87a703          	lw	a4,200(a5)
200012fe:	8ff77713          	andi	a4,a4,-1793
20001302:	20076713          	ori	a4,a4,512
20001306:	0ce7a423          	sw	a4,200(a5)
2000130a:	8082                	ret
2000130c:	420027b7          	lui	a5,0x42002
20001310:	57b8                	lw	a4,104(a5)
20001312:	9b41                	andi	a4,a4,-16
20001314:	00476713          	ori	a4,a4,4
20001318:	d7b8                	sw	a4,104(a5)
2000131a:	57f8                	lw	a4,108(a5)
2000131c:	9b41                	andi	a4,a4,-16
2000131e:	00776713          	ori	a4,a4,7
20001322:	d7f8                	sw	a4,108(a5)
20001324:	5bb8                	lw	a4,112(a5)
20001326:	9b41                	andi	a4,a4,-16
20001328:	00776713          	ori	a4,a4,7
2000132c:	dbb8                	sw	a4,112(a5)
2000132e:	5bf8                	lw	a4,116(a5)
20001330:	9b41                	andi	a4,a4,-16
20001332:	00776713          	ori	a4,a4,7
20001336:	dbf8                	sw	a4,116(a5)
20001338:	5fb8                	lw	a4,120(a5)
2000133a:	9b41                	andi	a4,a4,-16
2000133c:	00776713          	ori	a4,a4,7
20001340:	dfb8                	sw	a4,120(a5)
20001342:	5ff4                	lw	a3,124(a5)
20001344:	777d                	lui	a4,0xfffff
20001346:	0ff70713          	addi	a4,a4,255 # fffff0ff <__StackTop+0xdfffb0ff>
2000134a:	8ef9                	and	a3,a3,a4
2000134c:	2006e693          	ori	a3,a3,512
20001350:	dff4                	sw	a3,124(a5)
20001352:	0807a683          	lw	a3,128(a5) # 42002080 <__StackTop+0x21ffe080>
20001356:	8ef9                	and	a3,a3,a4
20001358:	2006e693          	ori	a3,a3,512
2000135c:	08d7a023          	sw	a3,128(a5)
20001360:	0847a683          	lw	a3,132(a5)
20001364:	8ef9                	and	a3,a3,a4
20001366:	2006e693          	ori	a3,a3,512
2000136a:	08d7a223          	sw	a3,132(a5)
2000136e:	0887a683          	lw	a3,136(a5)
20001372:	8f75                	and	a4,a4,a3
20001374:	20076713          	ori	a4,a4,512
20001378:	08e7a423          	sw	a4,136(a5)
2000137c:	0c87a703          	lw	a4,200(a5)
20001380:	8ff77713          	andi	a4,a4,-1793
20001384:	20076713          	ori	a4,a4,512
20001388:	0ce7a423          	sw	a4,200(a5)
2000138c:	8082                	ret

2000138e <_rf_kvco_read_y>:
2000138e:	1151                	addi	sp,sp,-12
20001390:	c406                	sw	ra,8(sp)
20001392:	c222                	sw	s0,4(sp)
20001394:	42002437          	lui	s0,0x42002
20001398:	0cc42783          	lw	a5,204(s0) # 420020cc <__StackTop+0x21ffe0cc>
2000139c:	10000737          	lui	a4,0x10000
200013a0:	8fd9                	or	a5,a5,a4
200013a2:	0cf42623          	sw	a5,204(s0)
200013a6:	0cc42783          	lw	a5,204(s0)
200013aa:	f0000737          	lui	a4,0xf0000
200013ae:	177d                	addi	a4,a4,-1 # efffffff <__StackTop+0xcfffbfff>
200013b0:	8ff9                	and	a5,a5,a4
200013b2:	0cf42623          	sw	a5,204(s0)
200013b6:	4785                	li	a5,1
200013b8:	cc1c                	sw	a5,24(s0)
200013ba:	4795                	li	a5,5
200013bc:	cc1c                	sw	a5,24(s0)
200013be:	03000793          	li	a5,48
200013c2:	02f55533          	divu	a0,a0,a5
200013c6:	0515                	addi	a0,a0,5
200013c8:	0542                	slli	a0,a0,0x10
200013ca:	8141                	srli	a0,a0,0x10
200013cc:	38c9                	jal	20000c9e <delay_us>
200013ce:	0f042503          	lw	a0,240(s0)
200013d2:	052e                	slli	a0,a0,0xb
200013d4:	812d                	srli	a0,a0,0xb
200013d6:	40a2                	lw	ra,8(sp)
200013d8:	4412                	lw	s0,4(sp)
200013da:	0131                	addi	sp,sp,12
200013dc:	8082                	ret

200013de <trigger_gpadc_temp_sampling>:
200013de:	1151                	addi	sp,sp,-12
200013e0:	c406                	sw	ra,8(sp)
200013e2:	c222                	sw	s0,4(sp)
200013e4:	420027b7          	lui	a5,0x42002
200013e8:	43d8                	lw	a4,4(a5)
200013ea:	00176713          	ori	a4,a4,1
200013ee:	c3d8                	sw	a4,4(a5)
200013f0:	40040437          	lui	s0,0x40040
200013f4:	4709                	li	a4,2
200013f6:	c018                	sw	a4,0(s0)
200013f8:	0e87a703          	lw	a4,232(a5) # 420020e8 <__StackTop+0x21ffe0e8>
200013fc:	00176713          	ori	a4,a4,1
20001400:	0ee7a423          	sw	a4,232(a5)
20001404:	08800793          	li	a5,136
20001408:	c05c                	sw	a5,4(s0)
2000140a:	6791                	lui	a5,0x4
2000140c:	0789                	addi	a5,a5,2 # 4002 <__RAM_SIZE+0x2>
2000140e:	d03c                	sw	a5,96(s0)
20001410:	30f00793          	li	a5,783
20001414:	d83c                	sw	a5,112(s0)
20001416:	4511                	li	a0,4
20001418:	3059                	jal	20000c9e <delay_us>
2000141a:	800047b7          	lui	a5,0x80004
2000141e:	0789                	addi	a5,a5,2 # 80004002 <__StackTop+0x60000002>
20001420:	d03c                	sw	a5,96(s0)
20001422:	40a2                	lw	ra,8(sp)
20001424:	4412                	lw	s0,4(sp)
20001426:	0131                	addi	sp,sp,12
20001428:	8082                	ret

2000142a <start_await_dma>:
2000142a:	420007b7          	lui	a5,0x42000
2000142e:	06078023          	sb	zero,96(a5) # 42000060 <__StackTop+0x21ffc060>
20001432:	c7c8                	sw	a0,12(a5)
20001434:	4705                	li	a4,1
20001436:	c398                	sw	a4,0(a5)
20001438:	42000737          	lui	a4,0x42000
2000143c:	06474783          	lbu	a5,100(a4) # 42000064 <__StackTop+0x21ffc064>
20001440:	0ff7f793          	zext.b	a5,a5
20001444:	dfe5                	beqz	a5,2000143c <start_await_dma+0x12>
20001446:	420007b7          	lui	a5,0x42000
2000144a:	4705                	li	a4,1
2000144c:	06e78223          	sb	a4,100(a5) # 42000064 <__StackTop+0x21ffc064>
20001450:	06e78023          	sb	a4,96(a5)
20001454:	8082                	ret

20001456 <calc_hp_offset_at_curr_temp>:
20001456:	200027b7          	lui	a5,0x20002
2000145a:	12c7a783          	lw	a5,300(a5) # 2000212c <aon_tick.0>
2000145e:	cb99                	beqz	a5,20001474 <calc_hp_offset_at_curr_temp+0x1e>
20001460:	40000737          	lui	a4,0x40000
20001464:	0b072703          	lw	a4,176(a4) # 400000b0 <__StackTop+0x1fffc0b0>
20001468:	8f1d                	sub	a4,a4,a5
2000146a:	000287b7          	lui	a5,0x28
2000146e:	17ed                	addi	a5,a5,-5 # 27ffb <hal_clock.c.df309dfa+0x100df>
20001470:	0ce7f963          	bgeu	a5,a4,20001542 <calc_hp_offset_at_curr_temp+0xec>
20001474:	1101                	addi	sp,sp,-32
20001476:	ce06                	sw	ra,28(sp)
20001478:	cc22                	sw	s0,24(sp)
2000147a:	ca26                	sw	s1,20(sp)
2000147c:	400807b7          	lui	a5,0x40080
20001480:	47d4                	lw	a3,12(a5)
20001482:	40040437          	lui	s0,0x40040
20001486:	4018                	lw	a4,0(s0)
20001488:	c03a                	sw	a4,0(sp)
2000148a:	4050                	lw	a2,4(s0)
2000148c:	c232                	sw	a2,4(sp)
2000148e:	502c                	lw	a1,96(s0)
20001490:	c42e                	sw	a1,8(sp)
20001492:	47d8                	lw	a4,12(a5)
20001494:	00876713          	ori	a4,a4,8
20001498:	c7d8                	sw	a4,12(a5)
2000149a:	5828                	lw	a0,112(s0)
2000149c:	c62a                	sw	a0,12(sp)
2000149e:	40000637          	lui	a2,0x40000
200014a2:	560c                	lw	a1,40(a2)
200014a4:	5838                	lw	a4,112(s0)
200014a6:	00176713          	ori	a4,a4,1
200014aa:	d838                	sw	a4,112(s0)
200014ac:	420024b7          	lui	s1,0x42002
200014b0:	3ff00713          	li	a4,1023
200014b4:	c0d8                	sw	a4,4(s1)
200014b6:	6721                	lui	a4,0x8
200014b8:	c82e                	sw	a1,16(sp)
200014ba:	8f4d                	or	a4,a4,a1
200014bc:	d618                	sw	a4,40(a2)
200014be:	c7d4                	sw	a3,12(a5)
200014c0:	3f39                	jal	200013de <trigger_gpadc_temp_sampling>
200014c2:	4521                	li	a0,8
200014c4:	fdaff0ef          	jal	20000c9e <delay_us>
200014c8:	547c                	lw	a5,108(s0)
200014ca:	20002737          	lui	a4,0x20002
200014ce:	15c74703          	lbu	a4,348(a4) # 2000215c <g_rf_cfg+0x8>
200014d2:	8f99                	sub	a5,a5,a4
200014d4:	0791                	addi	a5,a5,4 # 40080004 <__StackTop+0x2007c004>
200014d6:	4037d713          	srai	a4,a5,0x3
200014da:	200027b7          	lui	a5,0x20002
200014de:	ff07a783          	lw	a5,-16(a5) # 20001ff0 <g_otp_cfg+0x2c>
200014e2:	83bd                	srli	a5,a5,0xf
200014e4:	8bfd                	andi	a5,a5,31
200014e6:	02e787b3          	mul	a5,a5,a4
200014ea:	0795                	addi	a5,a5,5
200014ec:	4729                	li	a4,10
200014ee:	02e7c7b3          	div	a5,a5,a4
200014f2:	20002737          	lui	a4,0x20002
200014f6:	14f72623          	sw	a5,332(a4) # 2000214c <g_hp_offset>
200014fa:	400006b7          	lui	a3,0x40000
200014fe:	0b06a703          	lw	a4,176(a3) # 400000b0 <__StackTop+0x1fffc0b0>
20001502:	200027b7          	lui	a5,0x20002
20001506:	12e7a623          	sw	a4,300(a5) # 2000212c <aon_tick.0>
2000150a:	0e84a783          	lw	a5,232(s1) # 420020e8 <__StackTop+0x21ffe0e8>
2000150e:	9bf9                	andi	a5,a5,-2
20001510:	0ef4a423          	sw	a5,232(s1)
20001514:	06042023          	sw	zero,96(s0) # 40040060 <__StackTop+0x2003c060>
20001518:	06042823          	sw	zero,112(s0)
2000151c:	40dc                	lw	a5,4(s1)
2000151e:	9bf9                	andi	a5,a5,-2
20001520:	c0dc                	sw	a5,4(s1)
20001522:	4702                	lw	a4,0(sp)
20001524:	c018                	sw	a4,0(s0)
20001526:	4612                	lw	a2,4(sp)
20001528:	c050                	sw	a2,4(s0)
2000152a:	47a2                	lw	a5,8(sp)
2000152c:	d03c                	sw	a5,96(s0)
2000152e:	4532                	lw	a0,12(sp)
20001530:	d828                	sw	a0,112(s0)
20001532:	45c2                	lw	a1,16(sp)
20001534:	d68c                	sw	a1,40(a3)
20001536:	547c                	lw	a5,108(s0)
20001538:	40f2                	lw	ra,28(sp)
2000153a:	4462                	lw	s0,24(sp)
2000153c:	44d2                	lw	s1,20(sp)
2000153e:	6105                	addi	sp,sp,32
20001540:	8082                	ret
20001542:	8082                	ret

20001544 <RF_OnChip_Cfg_KVCO_Cal_val>:
20001544:	1171                	addi	sp,sp,-4
20001546:	6785                	lui	a5,0x1
20001548:	80478793          	addi	a5,a5,-2044 # 804 <__STACK_SIZE+0x504>
2000154c:	00f11023          	sh	a5,0(sp)
20001550:	4789                	li	a5,2
20001552:	00f10123          	sb	a5,2(sp)
20001556:	832e                	mv	t1,a1
20001558:	005c                	addi	a5,sp,4
2000155a:	97ae                	add	a5,a5,a1
2000155c:	ffc78603          	lb	a2,-4(a5)
20001560:	47c9                	li	a5,18
20001562:	06a7e263          	bltu	a5,a0,200015c6 <RF_OnChip_Cfg_KVCO_Cal_val+0x82>
20001566:	47a1                	li	a5,8
20001568:	00a7e763          	bltu	a5,a0,20001576 <RF_OnChip_Cfg_KVCO_Cal_val+0x32>
2000156c:	00161713          	slli	a4,a2,0x1
20001570:	01871613          	slli	a2,a4,0x18
20001574:	8661                	srai	a2,a2,0x18
20001576:	4785                	li	a5,1
20001578:	10f58d63          	beq	a1,a5,20001692 <RF_OnChip_Cfg_KVCO_Cal_val+0x14e>
2000157c:	4581                	li	a1,0
2000157e:	00159793          	slli	a5,a1,0x1
20001582:	97ae                	add	a5,a5,a1
20001584:	200025b7          	lui	a1,0x20002
20001588:	14058593          	addi	a1,a1,320 # 20002140 <g_hp>
2000158c:	95be                	add	a1,a1,a5
2000158e:	959a                	add	a1,a1,t1
20001590:	0005c703          	lbu	a4,0(a1)
20001594:	200027b7          	lui	a5,0x20002
20001598:	14c7a683          	lw	a3,332(a5) # 2000214c <g_hp_offset>
2000159c:	96ba                	add	a3,a3,a4
2000159e:	420015b7          	lui	a1,0x42001
200015a2:	5188                	lw	a0,32(a1)
200015a4:	77c1                	lui	a5,0xffff0
200015a6:	8d7d                	and	a0,a0,a5
200015a8:	20000737          	lui	a4,0x20000
200015ac:	3bc70713          	addi	a4,a4,956 # 200003bc <g_lp>
200015b0:	971a                	add	a4,a4,t1
200015b2:	00074783          	lbu	a5,0(a4)
200015b6:	07a2                	slli	a5,a5,0x8
200015b8:	00d60733          	add	a4,a2,a3
200015bc:	8fd9                	or	a5,a5,a4
200015be:	8fc9                	or	a5,a5,a0
200015c0:	d19c                	sw	a5,32(a1)
200015c2:	0111                	addi	sp,sp,4
200015c4:	8082                	ret
200015c6:	03a00793          	li	a5,58
200015ca:	02a7f563          	bgeu	a5,a0,200015f4 <RF_OnChip_Cfg_KVCO_Cal_val+0xb0>
200015ce:	04400793          	li	a5,68
200015d2:	00a7f763          	bgeu	a5,a0,200015e0 <RF_OnChip_Cfg_KVCO_Cal_val+0x9c>
200015d6:	00161713          	slli	a4,a2,0x1
200015da:	01871613          	slli	a2,a4,0x18
200015de:	8661                	srai	a2,a2,0x18
200015e0:	40c00733          	neg	a4,a2
200015e4:	01871613          	slli	a2,a4,0x18
200015e8:	8661                	srai	a2,a2,0x18
200015ea:	4785                	li	a5,1
200015ec:	04f58963          	beq	a1,a5,2000163e <RF_OnChip_Cfg_KVCO_Cal_val+0xfa>
200015f0:	4589                	li	a1,2
200015f2:	b771                	j	2000157e <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
200015f4:	fed50793          	addi	a5,a0,-19
200015f8:	0ff7f793          	zext.b	a5,a5
200015fc:	4735                	li	a4,13
200015fe:	00f77b63          	bgeu	a4,a5,20001614 <RF_OnChip_Cfg_KVCO_Cal_val+0xd0>
20001602:	4769                	li	a4,26
20001604:	0af76463          	bltu	a4,a5,200016ac <RF_OnChip_Cfg_KVCO_Cal_val+0x168>
20001608:	4705                	li	a4,1
2000160a:	00e58f63          	beq	a1,a4,20001628 <RF_OnChip_Cfg_KVCO_Cal_val+0xe4>
2000160e:	4601                	li	a2,0
20001610:	4585                	li	a1,1
20001612:	b7b5                	j	2000157e <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
20001614:	4705                	li	a4,1
20001616:	00e58563          	beq	a1,a4,20001620 <RF_OnChip_Cfg_KVCO_Cal_val+0xdc>
2000161a:	4601                	li	a2,0
2000161c:	4581                	li	a1,0
2000161e:	b785                	j	2000157e <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
20001620:	4711                	li	a4,4
20001622:	06f77563          	bgeu	a4,a5,2000168c <RF_OnChip_Cfg_KVCO_Cal_val+0x148>
20001626:	4581                	li	a1,0
20001628:	fdf50513          	addi	a0,a0,-33
2000162c:	0ff57513          	zext.b	a0,a0
20001630:	470d                	li	a4,3
20001632:	4601                	li	a2,0
20001634:	06a77063          	bgeu	a4,a0,20001694 <RF_OnChip_Cfg_KVCO_Cal_val+0x150>
20001638:	a031                	j	20001644 <RF_OnChip_Cfg_KVCO_Cal_val+0x100>
2000163a:	4589                	li	a1,2
2000163c:	b7f5                	j	20001628 <RF_OnChip_Cfg_KVCO_Cal_val+0xe4>
2000163e:	02800793          	li	a5,40
20001642:	4589                	li	a1,2
20001644:	fe578713          	addi	a4,a5,-27 # fffeffe5 <__StackTop+0xdffebfe5>
20001648:	0ff77713          	zext.b	a4,a4
2000164c:	468d                	li	a3,3
2000164e:	04e6f363          	bgeu	a3,a4,20001694 <RF_OnChip_Cfg_KVCO_Cal_val+0x150>
20001652:	ff678713          	addi	a4,a5,-10
20001656:	0ff77713          	zext.b	a4,a4
2000165a:	468d                	li	a3,3
2000165c:	00e6fc63          	bgeu	a3,a4,20001674 <RF_OnChip_Cfg_KVCO_Cal_val+0x130>
20001660:	fe978713          	addi	a4,a5,-23
20001664:	0ff77713          	zext.b	a4,a4
20001668:	00e6f663          	bgeu	a3,a4,20001674 <RF_OnChip_Cfg_KVCO_Cal_val+0x130>
2000166c:	02300713          	li	a4,35
20001670:	f0f777e3          	bgeu	a4,a5,2000157e <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
20001674:	00159793          	slli	a5,a1,0x1
20001678:	97ae                	add	a5,a5,a1
2000167a:	200025b7          	lui	a1,0x20002
2000167e:	14058593          	addi	a1,a1,320 # 20002140 <g_hp>
20001682:	95be                	add	a1,a1,a5
20001684:	0015c703          	lbu	a4,1(a1)
20001688:	1779                	addi	a4,a4,-2
2000168a:	b729                	j	20001594 <RF_OnChip_Cfg_KVCO_Cal_val+0x50>
2000168c:	4601                	li	a2,0
2000168e:	4581                	li	a1,0
20001690:	a011                	j	20001694 <RF_OnChip_Cfg_KVCO_Cal_val+0x150>
20001692:	4581                	li	a1,0
20001694:	00159793          	slli	a5,a1,0x1
20001698:	97ae                	add	a5,a5,a1
2000169a:	200025b7          	lui	a1,0x20002
2000169e:	14058593          	addi	a1,a1,320 # 20002140 <g_hp>
200016a2:	95be                	add	a1,a1,a5
200016a4:	0015c703          	lbu	a4,1(a1)
200016a8:	0709                	addi	a4,a4,2
200016aa:	b5ed                	j	20001594 <RF_OnChip_Cfg_KVCO_Cal_val+0x50>
200016ac:	4705                	li	a4,1
200016ae:	f8e586e3          	beq	a1,a4,2000163a <RF_OnChip_Cfg_KVCO_Cal_val+0xf6>
200016b2:	4601                	li	a2,0
200016b4:	4589                	li	a1,2
200016b6:	b5e1                	j	2000157e <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>

200016b8 <RF_OnChip_Corner_Cal_Cfg>:
200016b8:	1151                	addi	sp,sp,-12
200016ba:	c406                	sw	ra,8(sp)
200016bc:	28dd                	jal	200017b2 <omw_rf_cal_apply_core>
200016be:	40a2                	lw	ra,8(sp)
200016c0:	0131                	addi	sp,sp,12
200016c2:	8082                	ret

200016c4 <RF_OnChip_DCOC_Cal_Bw_Cfg>:
200016c4:	200027b7          	lui	a5,0x20002
200016c8:	13c7c783          	lbu	a5,316(a5) # 2000213c <cur_bw>
200016cc:	00a78663          	beq	a5,a0,200016d8 <RF_OnChip_DCOC_Cal_Bw_Cfg+0x14>
200016d0:	200027b7          	lui	a5,0x20002
200016d4:	12a78e23          	sb	a0,316(a5) # 2000213c <cur_bw>
200016d8:	8082                	ret

200016da <RF_OnChip_DCOC_Cal_Cfg>:
200016da:	200027b7          	lui	a5,0x20002
200016de:	577d                	li	a4,-1
200016e0:	12e78e23          	sb	a4,316(a5) # 2000213c <cur_bw>
200016e4:	8082                	ret

200016e6 <RF_OnChip_RC_Cal_Cfg>:
200016e6:	8082                	ret

200016e8 <RF_OnChip_KVCO_Cal_Cfg>:
200016e8:	8082                	ret

200016ea <RF_OnChip_Base_Init>:
200016ea:	1151                	addi	sp,sp,-12
200016ec:	c406                	sw	ra,8(sp)
200016ee:	c222                	sw	s0,4(sp)
200016f0:	c026                	sw	s1,0(sp)
200016f2:	42002437          	lui	s0,0x42002
200016f6:	441c                	lw	a5,8(s0)
200016f8:	fc07f793          	andi	a5,a5,-64
200016fc:	01e7e793          	ori	a5,a5,30
20001700:	c41c                	sw	a5,8(s0)
20001702:	479d                	li	a5,7
20001704:	c85c                	sw	a5,20(s0)
20001706:	4c5c                	lw	a5,28(s0)
20001708:	7771                	lui	a4,0xffffc
2000170a:	0741                	addi	a4,a4,16 # ffffc010 <__StackTop+0xdfff8010>
2000170c:	8ff9                	and	a5,a5,a4
2000170e:	6711                	lui	a4,0x4
20001710:	f8870713          	addi	a4,a4,-120 # 3f88 <__STACK_SIZE+0x3c88>
20001714:	8fd9                	or	a5,a5,a4
20001716:	cc5c                	sw	a5,28(s0)
20001718:	420014b7          	lui	s1,0x42001
2000171c:	509c                	lw	a5,32(s1)
2000171e:	ff010737          	lui	a4,0xff010
20001722:	177d                	addi	a4,a4,-1 # ff00ffff <__StackTop+0xdf00bfff>
20001724:	8ff9                	and	a5,a5,a4
20001726:	00140737          	lui	a4,0x140
2000172a:	8fd9                	or	a5,a5,a4
2000172c:	d09c                	sw	a5,32(s1)
2000172e:	47b1                	li	a5,12
20001730:	14f4a823          	sw	a5,336(s1) # 42001150 <__StackTop+0x21ffd150>
20001734:	405c                	lw	a5,4(s0)
20001736:	2007e793          	ori	a5,a5,512
2000173a:	c05c                	sw	a5,4(s0)
2000173c:	400007b7          	lui	a5,0x40000
20001740:	470d                	li	a4,3
20001742:	30e7a023          	sw	a4,768(a5) # 40000300 <__StackTop+0x1fffc300>
20001746:	0e042783          	lw	a5,224(s0) # 420020e0 <__StackTop+0x21ffe0e0>
2000174a:	e3f7f793          	andi	a5,a5,-449
2000174e:	0c07e793          	ori	a5,a5,192
20001752:	0ef42023          	sw	a5,224(s0)
20001756:	0e442783          	lw	a5,228(s0)
2000175a:	e1f7f793          	andi	a5,a5,-481
2000175e:	1607e793          	ori	a5,a5,352
20001762:	0ef42223          	sw	a5,228(s0)
20001766:	0d442783          	lw	a5,212(s0)
2000176a:	6705                	lui	a4,0x1
2000176c:	80070713          	addi	a4,a4,-2048 # 800 <__STACK_SIZE+0x500>
20001770:	8fd9                	or	a5,a5,a4
20001772:	0cf42a23          	sw	a5,212(s0)
20001776:	34cd                	jal	20001258 <omw_rf_set_high_perf_apply>
20001778:	0ac42783          	lw	a5,172(s0)
2000177c:	eff7f793          	andi	a5,a5,-257
20001780:	0af42623          	sw	a5,172(s0)
20001784:	200007b7          	lui	a5,0x20000
20001788:	63a7c783          	lbu	a5,1594(a5) # 2000063a <rf_wb_sat_th>
2000178c:	10f4ac23          	sw	a5,280(s1)
20001790:	6711                	lui	a4,0x4
20001792:	fff70793          	addi	a5,a4,-1 # 3fff <__STACK_SIZE+0x3cff>
20001796:	12f4a823          	sw	a5,304(s1)
2000179a:	40a2                	lw	ra,8(sp)
2000179c:	4412                	lw	s0,4(sp)
2000179e:	4482                	lw	s1,0(sp)
200017a0:	0131                	addi	sp,sp,12
200017a2:	8082                	ret

200017a4 <RF_OnChip_Cali_Cfg>:
200017a4:	1151                	addi	sp,sp,-12
200017a6:	c406                	sw	ra,8(sp)
200017a8:	3f01                	jal	200016b8 <RF_OnChip_Corner_Cal_Cfg>
200017aa:	3f05                	jal	200016da <RF_OnChip_DCOC_Cal_Cfg>
200017ac:	40a2                	lw	ra,8(sp)
200017ae:	0131                	addi	sp,sp,12
200017b0:	8082                	ret

200017b2 <omw_rf_cal_apply_core>:
200017b2:	400806b7          	lui	a3,0x40080
200017b6:	1046a603          	lw	a2,260(a3) # 40080104 <__StackTop+0x2007c104>
200017ba:	20002737          	lui	a4,0x20002
200017be:	15470713          	addi	a4,a4,340 # 20002154 <g_rf_cfg>
200017c2:	00474783          	lbu	a5,4(a4)
200017c6:	078e                	slli	a5,a5,0x3
200017c8:	00574583          	lbu	a1,5(a4)
200017cc:	05a2                	slli	a1,a1,0x8
200017ce:	8fcd                	or	a5,a5,a1
200017d0:	00174583          	lbu	a1,1(a4)
200017d4:	05ba                	slli	a1,a1,0xe
200017d6:	8fcd                	or	a5,a5,a1
200017d8:	fffc05b7          	lui	a1,0xfffc0
200017dc:	8e6d                	and	a2,a2,a1
200017de:	8fd1                	or	a5,a5,a2
200017e0:	6609                	lui	a2,0x2
200017e2:	0609                	addi	a2,a2,2 # 2002 <__STACK_SIZE+0x1d02>
200017e4:	8fd1                	or	a5,a5,a2
200017e6:	10f6a223          	sw	a5,260(a3)
200017ea:	1106a783          	lw	a5,272(a3)
200017ee:	87f7f613          	andi	a2,a5,-1921
200017f2:	00774783          	lbu	a5,7(a4)
200017f6:	17f9                	addi	a5,a5,-2
200017f8:	079e                	slli	a5,a5,0x7
200017fa:	8fd1                	or	a5,a5,a2
200017fc:	10f6a823          	sw	a5,272(a3)
20001800:	42002637          	lui	a2,0x42002
20001804:	460c                	lw	a1,8(a2)
20001806:	800807b7          	lui	a5,0x80080
2000180a:	87f78793          	addi	a5,a5,-1921 # 8007f87f <__StackTop+0x6007b87f>
2000180e:	8dfd                	and	a1,a1,a5
20001810:	00274683          	lbu	a3,2(a4)
20001814:	0685                	addi	a3,a3,1
20001816:	00374783          	lbu	a5,3(a4)
2000181a:	079e                	slli	a5,a5,0x7
2000181c:	00074703          	lbu	a4,0(a4)
20001820:	076e                	slli	a4,a4,0x1b
20001822:	8fd9                	or	a5,a5,a4
20001824:	01369713          	slli	a4,a3,0x13
20001828:	8fd9                	or	a5,a5,a4
2000182a:	06de                	slli	a3,a3,0x17
2000182c:	8fd5                	or	a5,a5,a3
2000182e:	8fcd                	or	a5,a5,a1
20001830:	c61c                	sw	a5,8(a2)
20001832:	8082                	ret

20001834 <omw_svc_24g_tx_end>:
20001834:	200027b7          	lui	a5,0x20002
20001838:	1a0786a3          	sb	zero,429(a5) # 200021ad <tx_restart_flag>
2000183c:	200027b7          	lui	a5,0x20002
20001840:	4705                	li	a4,1
20001842:	16e78aa3          	sb	a4,373(a5) # 20002175 <current_tx_rx_switch_flag>
20001846:	8082                	ret

20001848 <omw_svc_24g_rx_end>:
20001848:	200027b7          	lui	a5,0x20002
2000184c:	01478793          	addi	a5,a5,20 # 20002014 <rf_2g4_mgr>
20001850:	02078fa3          	sb	zero,63(a5)
20001854:	200027b7          	lui	a5,0x20002
20001858:	1a078623          	sb	zero,428(a5) # 200021ac <rx_restart_flag>
2000185c:	e151                	bnez	a0,200018e0 <omw_svc_24g_rx_end+0x98>
2000185e:	200027b7          	lui	a5,0x20002
20001862:	1787a783          	lw	a5,376(a5) # 20002178 <ptr_rx_data>
20001866:	cfad                	beqz	a5,200018e0 <omw_svc_24g_rx_end+0x98>
20001868:	1151                	addi	sp,sp,-12
2000186a:	c406                	sw	ra,8(sp)
2000186c:	c222                	sw	s0,4(sp)
2000186e:	200027b7          	lui	a5,0x20002
20001872:	1ae7c783          	lbu	a5,430(a5) # 200021ae <tx_rx_cfg_mode>
20001876:	0ff7f793          	zext.b	a5,a5
2000187a:	e7b1                	bnez	a5,200018c6 <omw_svc_24g_rx_end+0x7e>
2000187c:	200027b7          	lui	a5,0x20002
20001880:	17878793          	addi	a5,a5,376 # 20002178 <ptr_rx_data>
20001884:	4398                	lw	a4,0(a5)
20001886:	20002437          	lui	s0,0x20002
2000188a:	01440413          	addi	s0,s0,20 # 20002014 <rf_2g4_mgr>
2000188e:	01e44683          	lbu	a3,30(s0)
20001892:	00d70023          	sb	a3,0(a4)
20001896:	4398                	lw	a4,0(a5)
20001898:	02544683          	lbu	a3,37(s0)
2000189c:	00d700a3          	sb	a3,1(a4)
200018a0:	4388                	lw	a0,0(a5)
200018a2:	439c                	lw	a5,0(a5)
200018a4:	0017c583          	lbu	a1,1(a5)
200018a8:	0589                	addi	a1,a1,2 # fffc0002 <__StackTop+0xdffbc002>
200018aa:	0ff5f593          	zext.b	a1,a1
200018ae:	b24ff0ef          	jal	20000bd2 <rf_2g4_rx_handler>
200018b2:	00040f23          	sb	zero,30(s0)
200018b6:	020402a3          	sb	zero,37(s0)
200018ba:	02040323          	sb	zero,38(s0)
200018be:	40a2                	lw	ra,8(sp)
200018c0:	4412                	lw	s0,4(sp)
200018c2:	0131                	addi	sp,sp,12
200018c4:	8082                	ret
200018c6:	200027b7          	lui	a5,0x20002
200018ca:	1787a503          	lw	a0,376(a5) # 20002178 <ptr_rx_data>
200018ce:	200007b7          	lui	a5,0x20000
200018d2:	63c7d583          	lhu	a1,1596(a5) # 2000063c <rf_2g4_rx_data_length>
200018d6:	0ff5f593          	zext.b	a1,a1
200018da:	af8ff0ef          	jal	20000bd2 <rf_2g4_rx_handler>
200018de:	b7c5                	j	200018be <omw_svc_24g_rx_end+0x76>
200018e0:	8082                	ret
	...
