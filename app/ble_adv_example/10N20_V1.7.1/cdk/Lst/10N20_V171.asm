
.//Obj/10N20_V171.elf:     file format elf32-littleriscv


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
10000048:	703040ef          	jal	10004f4a <sys_entry>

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

100000b4 <set_state>:
static uint32_t lit_duty(uint8_t pct) { return pct ? (uint32_t)pct * (LIGHT_FULL / 100U) - 1U : 0U; }
static uint32_t standby_duty(void)    { return (uint32_t)cfg.standby_pct * (LIGHT_FULL / 100U); }

static void set_state(lamp_state_t s)
{
    if (state == LAMP_RECHECK && s != LAMP_RECHECK) dev_ls_fresh_cancel();   /* 리모컨·앱이 재확인을 끊은 경우 */
100000b4:	200027b7          	lui	a5,0x20002
100000b8:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
100000bc:	4398                	lw	a4,0(a5)
100000be:	4695                	li	a3,5
100000c0:	00d71863          	bne	a4,a3,100000d0 <set_state+0x1c>
100000c4:	00e50663          	beq	a0,a4,100000d0 <set_state+0x1c>
    fresh = 1;
}

void dev_ls_fresh_cancel(void)
{
    fresh = 0;
100000c8:	00078223          	sb	zero,4(a5)
    fresh_done = 0;
100000cc:	000782a3          	sb	zero,5(a5)
    state = s;
    state_t0 = NOW();
100000d0:	47d8                	lw	a4,12(a5)
    state = s;
100000d2:	c388                	sw	a0,0(a5)
    state_t0 = NOW();
100000d4:	c798                	sw	a4,8(a5)
}
100000d6:	8082                	ret

100000d8 <blank_start>:

static void blank_start(void)
{
    blank = 1;
100000d8:	200027b7          	lui	a5,0x20002
100000dc:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
100000e0:	4705                	li	a4,1
100000e2:	00e78823          	sb	a4,16(a5)
    blank_t0 = NOW();
100000e6:	47d8                	lw	a4,12(a5)
100000e8:	cbd8                	sw	a4,20(a5)
}
100000ea:	8082                	ret

100000ec <lamp_motion_allowed>:
/* ═════════════════════════════════ 상태 머신 API ═════════════════════════════════ */
lamp_state_t lamp_state(void) { return state; }

uint8_t lamp_motion_allowed(void)
{
    return boot_done && !em_on && cfg.mode == MODE_SENSOR && !blank && state != LAMP_SEQ && state != LAMP_RECHECK &&
100000ec:	200027b7          	lui	a5,0x20002
100000f0:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
100000f4:	0187c703          	lbu	a4,24(a5)
100000f8:	4501                	li	a0,0
100000fa:	cb05                	beqz	a4,1000012a <lamp_motion_allowed+0x3e>
100000fc:	01c7c683          	lbu	a3,28(a5)
10000100:	4705                	li	a4,1
10000102:	02e69463          	bne	a3,a4,1000012a <lamp_motion_allowed+0x3e>
10000106:	0307c703          	lbu	a4,48(a5)
1000010a:	0107c603          	lbu	a2,16(a5)
1000010e:	8f51                	or	a4,a4,a2
10000110:	ef09                	bnez	a4,1000012a <lamp_motion_allowed+0x3e>
10000112:	4398                	lw	a4,0(a5)
10000114:	ffc70613          	addi	a2,a4,-4
10000118:	00c6f963          	bgeu	a3,a2,1000012a <lamp_motion_allowed+0x3e>
ls_status_t dev_ls_status(void) { return status; }
1000011c:	5bdc                	lw	a5,52(a5)
1000011e:	8536                	mv	a0,a3
10000120:	00d79563          	bne	a5,a3,1000012a <lamp_motion_allowed+0x3e>
           (dev_ls_status() != LIGHT_SENSOR_BRIGHT || state == LAMP_MANUAL);
10000124:	177d                	addi	a4,a4,-1
10000126:	00173513          	seqz	a0,a4
}
1000012a:	8082                	ret

1000012c <lamp_seq_abort>:
    seq_apply(&tab[first_step]);
}

void lamp_seq_abort(void)
{
    if (seq_kind == SEQ_NONE) return;
1000012c:	200027b7          	lui	a5,0x20002
10000130:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
10000134:	5f98                	lw	a4,56(a5)
10000136:	c711                	beqz	a4,10000142 <lamp_seq_abort+0x16>
    seq_kind = SEQ_NONE;
    boot_done = 1;
10000138:	4705                	li	a4,1
    seq_kind = SEQ_NONE;
1000013a:	0207ac23          	sw	zero,56(a5)
    boot_done = 1;
1000013e:	00e78c23          	sb	a4,24(a5)
}
10000142:	8082                	ret

10000144 <lamp_motion_recent>:

/* ═════════════════════════════════ 상태 LED ═════════════════════════════════ */
void lamp_led_motion(void) { det_flag = 1; det_t = NOW(); }
void lamp_led_remote(void) { ir_flag = 1;  ir_t = NOW(); }

uint8_t lamp_motion_recent(uint32_t within_ms) { return det_flag && !ELAPSED(det_t, MS2US(within_ms)); }
10000144:	20002737          	lui	a4,0x20002
10000148:	cd470713          	addi	a4,a4,-812 # 20001cd4 <state>
1000014c:	03c74783          	lbu	a5,60(a4)
10000150:	c39d                	beqz	a5,10000176 <lamp_motion_recent+0x32>
10000152:	475c                	lw	a5,12(a4)
10000154:	4338                	lw	a4,64(a4)
10000156:	ed450513          	addi	a0,a0,-300
1000015a:	8f99                	sub	a5,a5,a4
1000015c:	e901                	bnez	a0,1000016c <lamp_motion_recent+0x28>
1000015e:	00049737          	lui	a4,0x49
10000162:	3e070713          	addi	a4,a4,992 # 493e0 <__ROM_SIZE+0x93e0>
10000166:	00e7b533          	sltu	a0,a5,a4
1000016a:	8082                	ret
1000016c:	000f4737          	lui	a4,0xf4
10000170:	24070713          	addi	a4,a4,576 # f4240 <__ROM_SIZE+0xb4240>
10000174:	bfcd                	j	10000166 <lamp_motion_recent+0x22>
10000176:	4501                	li	a0,0
10000178:	8082                	ret

1000017a <led_task>:

static void led_task(void)
{
1000017a:	1151                	addi	sp,sp,-12
1000017c:	c222                	sw	s0,4(sp)
    if (det_flag && ELAPSED(det_t, 1000000U)) det_flag = 0;
1000017e:	20002437          	lui	s0,0x20002
{
10000182:	c406                	sw	ra,8(sp)
10000184:	c026                	sw	s1,0(sp)
    if (det_flag && ELAPSED(det_t, 1000000U)) det_flag = 0;
10000186:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
1000018a:	03c44783          	lbu	a5,60(s0)
1000018e:	cf81                	beqz	a5,100001a6 <led_task+0x2c>
10000190:	403c                	lw	a5,64(s0)
10000192:	4458                	lw	a4,12(s0)
10000194:	8f1d                	sub	a4,a4,a5
10000196:	000f47b7          	lui	a5,0xf4
1000019a:	23f78793          	addi	a5,a5,575 # f423f <__ROM_SIZE+0xb423f>
1000019e:	00e7f463          	bgeu	a5,a4,100001a6 <led_task+0x2c>
100001a2:	02040e23          	sb	zero,60(s0)
    if (ir_flag && ELAPSED(ir_t, MS2US(LED_IR_MS))) ir_flag = 0;
100001a6:	04444483          	lbu	s1,68(s0)
100001aa:	ec85                	bnez	s1,100001e2 <led_task+0x68>
{
100001ac:	4481                	li	s1,0
#if LED_ENABLE
    uint8_t on = lamp_motion_recent(LED_DET_HOLD_MS) || ir_flag;
100001ae:	12c00513          	li	a0,300
100001b2:	3f49                	jal	10000144 <lamp_motion_recent>
100001b4:	8d45                	or	a0,a0,s1
    if (on != led_on) {
100001b6:	04c44703          	lbu	a4,76(s0)
100001ba:	0ff57513          	zext.b	a0,a0
    uint8_t on = lamp_motion_recent(LED_DET_HOLD_MS) || ir_flag;
100001be:	00a037b3          	snez	a5,a0
    if (on != led_on) {
100001c2:	00f70b63          	beq	a4,a5,100001d8 <led_task+0x5e>
        led_on = on;
100001c6:	04f40623          	sb	a5,76(s0)
        gpio_write(1UL << LED_GPIO, (LED_ACTIVE_LOW ? !on : on) ? GPIO_HIGH : GPIO_LOW);
100001ca:	40010737          	lui	a4,0x40010
 * 
 * @note This is atomic operation that preserves other pins' states
 */
void gpio_write(uint32_t gpio_bits,uint8_t state)
{
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | gpio_bits) : (GPIO_INOUT->GPIO_O & ~gpio_bits);
100001ce:	433c                	lw	a5,64(a4)
100001d0:	e50d                	bnez	a0,100001fa <led_task+0x80>
100001d2:	0807e793          	ori	a5,a5,128
100001d6:	c33c                	sw	a5,64(a4)
    }
#else
    (void)led_on;
#endif
}
100001d8:	40a2                	lw	ra,8(sp)
100001da:	4412                	lw	s0,4(sp)
100001dc:	4482                	lw	s1,0(sp)
100001de:	0131                	addi	sp,sp,12
100001e0:	8082                	ret
    if (ir_flag && ELAPSED(ir_t, MS2US(LED_IR_MS))) ir_flag = 0;
100001e2:	443c                	lw	a5,72(s0)
100001e4:	4458                	lw	a4,12(s0)
100001e6:	8f1d                	sub	a4,a4,a5
100001e8:	000317b7          	lui	a5,0x31
100001ec:	d3f78793          	addi	a5,a5,-705 # 30d3f <hal_clock.c.08a0a252+0x1457f>
100001f0:	fae7ffe3          	bgeu	a5,a4,100001ae <led_task+0x34>
100001f4:	04040223          	sb	zero,68(s0)
100001f8:	bf55                	j	100001ac <led_task+0x32>
100001fa:	f7f7f793          	andi	a5,a5,-129
100001fe:	bfe1                	j	100001d6 <led_task+0x5c>

10000200 <lit_now>:
 *  주간 소등·꺼짐·대기 0 % : 실시간 조도 판정. 주간 소등 중 야간이 되면 대기 밝기로 → 다시 30 분 뒤 재확인.
 *  조도 기준이 새로 정해지면(부팅, 리모컨 0x16/0x12/0x13, 앱) 켜져 있는 경우 바로 한 번 재확인.
 *  수동(강제 ON)에는 적용하지 않음. */
static uint8_t lit_now(void)
{
    return !em_on && (state == LAMP_ON || (state == LAMP_STANDBY && cfg.standby_pct != 0));
10000200:	200027b7          	lui	a5,0x20002
10000204:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
10000208:	0307c703          	lbu	a4,48(a5)
1000020c:	4501                	li	a0,0
1000020e:	ef11                	bnez	a4,1000022a <lit_now+0x2a>
10000210:	4398                	lw	a4,0(a5)
10000212:	4689                	li	a3,2
10000214:	00d70a63          	beq	a4,a3,10000228 <lit_now+0x28>
10000218:	468d                	li	a3,3
1000021a:	00d71863          	bne	a4,a3,1000022a <lit_now+0x2a>
1000021e:	01f7c503          	lbu	a0,31(a5)
10000222:	00a03533          	snez	a0,a0
10000226:	8082                	ret
10000228:	4505                	li	a0,1
}
1000022a:	8082                	ret

1000022c <grp_ext_add>:

/* ═══════════════════════════════════ 도우미 ═══════════════════════════════════ */
/* 그룹 확장 위치 키 : 00 01 04 05 → +4, 08 09 0C 0D → +8, 0A 0B 0E 0F → +12, 그 외 0 */
static uint8_t grp_ext_add(uint8_t key)
{
    uint8_t row = key >> 3, odd = (key >> 1) & 1U;
1000022c:	00355713          	srli	a4,a0,0x3
10000230:	8105                	srli	a0,a0,0x1
10000232:	00157793          	andi	a5,a0,1
    if (row == 0 && !odd) return 4;
10000236:	e709                	bnez	a4,10000240 <grp_ext_add+0x14>
10000238:	078a                	slli	a5,a5,0x2
1000023a:	0047c513          	xori	a0,a5,4
1000023e:	8082                	ret
    if (row == 1) return odd ? 12 : 8;
10000240:	4685                	li	a3,1
    return 0;
10000242:	4501                	li	a0,0
    if (row == 1) return odd ? 12 : 8;
10000244:	00d71663          	bne	a4,a3,10000250 <grp_ext_add+0x24>
10000248:	17fd                	addi	a5,a5,-1
1000024a:	ffc7f513          	andi	a0,a5,-4
1000024e:	0531                	addi	a0,a0,12
}
10000250:	8082                	ret

10000252 <grp_ext_match>:

static uint8_t is_brightness_key(uint8_t key) { return (key & 0x1AU) == 0x02U; }            /* 02 03 06 07 */

/* 선택 창이 열려 있고, 이 키가 방금 지정한 그룹과 같은 위치인가 */
static uint8_t grp_ext_match(uint8_t key)
{
10000252:	1151                	addi	sp,sp,-12
10000254:	c026                	sw	s1,0(sp)
    return grp_win && grp_ext_add(key) && cfg.group == key_index(key) + 1U;
10000256:	200024b7          	lui	s1,0x20002
{
1000025a:	c406                	sw	ra,8(sp)
1000025c:	c222                	sw	s0,4(sp)
    return grp_win && grp_ext_add(key) && cfg.group == key_index(key) + 1U;
1000025e:	cd448493          	addi	s1,s1,-812 # 20001cd4 <state>
10000262:	04d4c783          	lbu	a5,77(s1)
10000266:	c795                	beqz	a5,10000292 <grp_ext_match+0x40>
10000268:	842a                	mv	s0,a0
1000026a:	37c9                	jal	1000022c <grp_ext_add>
1000026c:	4781                	li	a5,0
1000026e:	cd01                	beqz	a0,10000286 <grp_ext_match+0x34>
static uint8_t key_index(uint8_t key) { return (uint8_t)((key & 1U) | ((key >> 1) & 2U)); } /* x0 x1 x4 x5 → 0..3 */
10000270:	00145713          	srli	a4,s0,0x1
    return grp_win && grp_ext_add(key) && cfg.group == key_index(key) + 1U;
10000274:	02e4c783          	lbu	a5,46(s1)
static uint8_t key_index(uint8_t key) { return (uint8_t)((key & 1U) | ((key >> 1) & 2U)); } /* x0 x1 x4 x5 → 0..3 */
10000278:	8b09                	andi	a4,a4,2
1000027a:	8805                	andi	s0,s0,1
1000027c:	8f41                	or	a4,a4,s0
    return grp_win && grp_ext_add(key) && cfg.group == key_index(key) + 1U;
1000027e:	0705                	addi	a4,a4,1 # 40010001 <__StackTop+0x2000c001>
10000280:	8f99                	sub	a5,a5,a4
10000282:	0017b793          	seqz	a5,a5
}
10000286:	40a2                	lw	ra,8(sp)
10000288:	4412                	lw	s0,4(sp)
1000028a:	4482                	lw	s1,0(sp)
1000028c:	853e                	mv	a0,a5
1000028e:	0131                	addi	sp,sp,12
10000290:	8082                	ret
    return grp_win && grp_ext_add(key) && cfg.group == key_index(key) + 1U;
10000292:	4781                	li	a5,0
10000294:	bfcd                	j	10000286 <grp_ext_match+0x34>

10000296 <is_own_echo>:

/* ═══════════════════════════════ 그룹에서 온 명령 ═══════════════════════════════ */
/* 같은 리모컨을 나도 직접 받았는가 */
static uint8_t is_own_echo(uint8_t key, uint8_t press)
{
    if (pr.active && !pr.sent && pr.key == key) return 1;
10000296:	20002737          	lui	a4,0x20002
1000029a:	cd470713          	addi	a4,a4,-812 # 20001cd4 <state>
1000029e:	05074783          	lbu	a5,80(a4)
{
100002a2:	86aa                	mv	a3,a0
    if (pr.active && !pr.sent && pr.key == key) return 1;
100002a4:	cb89                	beqz	a5,100002b6 <is_own_echo+0x20>
100002a6:	05174783          	lbu	a5,81(a4)
100002aa:	e791                	bnez	a5,100002b6 <is_own_echo+0x20>
100002ac:	05674783          	lbu	a5,86(a4)
100002b0:	4505                	li	a0,1
100002b2:	02d78163          	beq	a5,a3,100002d4 <is_own_echo+0x3e>
    return echo_valid && echo_key == key && echo_press == press;
100002b6:	06074603          	lbu	a2,96(a4)
100002ba:	4781                	li	a5,0
100002bc:	ca11                	beqz	a2,100002d0 <is_own_echo+0x3a>
100002be:	06174603          	lbu	a2,97(a4)
100002c2:	00d61763          	bne	a2,a3,100002d0 <is_own_echo+0x3a>
100002c6:	06274503          	lbu	a0,98(a4)
100002ca:	8d0d                	sub	a0,a0,a1
100002cc:	00153793          	seqz	a5,a0
100002d0:	0ff7f513          	zext.b	a0,a5
}
100002d4:	8082                	ret

100002d6 <hist_pop>:

#define TYPE_BIT(t)     ((uint8_t)(1u << ((t) & 0x07)))

static void hist_pop(void)
{
    if (!hist_cnt) return;
100002d6:	200027b7          	lui	a5,0x20002
100002da:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
100002de:	0637c603          	lbu	a2,99(a5)
100002e2:	ce05                	beqz	a2,1000031a <hist_pop+0x44>
    id_map[hist[hist_head].id] &= (uint8_t)~hist[hist_head].bit;
100002e4:	0647c703          	lbu	a4,100(a5)
    hist_head = (uint8_t)((hist_head + 1U) % HISTORY_NUM);
    hist_cnt--;
100002e8:	167d                	addi	a2,a2,-1
100002ea:	06c781a3          	sb	a2,99(a5)
    id_map[hist[hist_head].id] &= (uint8_t)~hist[hist_head].bit;
100002ee:	00371693          	slli	a3,a4,0x3
100002f2:	96be                	add	a3,a3,a5
100002f4:	06c6c583          	lbu	a1,108(a3)
100002f8:	06d6c683          	lbu	a3,109(a3)
    hist_head = (uint8_t)((hist_head + 1U) % HISTORY_NUM);
100002fc:	0705                	addi	a4,a4,1
    id_map[hist[hist_head].id] &= (uint8_t)~hist[hist_head].bit;
100002fe:	95be                	add	a1,a1,a5
10000300:	1e85c503          	lbu	a0,488(a1)
10000304:	fff6c693          	not	a3,a3
10000308:	8ee9                	and	a3,a3,a0
1000030a:	1ed58423          	sb	a3,488(a1)
    hist_head = (uint8_t)((hist_head + 1U) % HISTORY_NUM);
1000030e:	03000693          	li	a3,48
10000312:	02d77733          	remu	a4,a4,a3
10000316:	06e78223          	sb	a4,100(a5)
}
1000031a:	8082                	ret

1000031c <hist_add>:

static void hist_add(uint8_t type, uint8_t id)
{
1000031c:	1141                	addi	sp,sp,-16
1000031e:	c422                	sw	s0,8(sp)
    uint8_t i;
    if (hist_cnt >= HISTORY_NUM) hist_pop();
10000320:	20002437          	lui	s0,0x20002
{
10000324:	c226                	sw	s1,4(sp)
10000326:	c606                	sw	ra,12(sp)
    if (hist_cnt >= HISTORY_NUM) hist_pop();
10000328:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
1000032c:	06344703          	lbu	a4,99(s0)
10000330:	02f00793          	li	a5,47
{
10000334:	84ae                	mv	s1,a1
    if (hist_cnt >= HISTORY_NUM) hist_pop();
10000336:	00e7f563          	bgeu	a5,a4,10000340 <hist_add+0x24>
1000033a:	c02a                	sw	a0,0(sp)
1000033c:	3f69                	jal	100002d6 <hist_pop>
1000033e:	4502                	lw	a0,0(sp)
    i = (uint8_t)((hist_head + hist_cnt) % HISTORY_NUM);
10000340:	06344703          	lbu	a4,99(s0)
10000344:	06444783          	lbu	a5,100(s0)
10000348:	03000693          	li	a3,48
1000034c:	97ba                	add	a5,a5,a4
1000034e:	02d7e7b3          	rem	a5,a5,a3
    hist[i].t = NOW();
10000352:	4454                	lw	a3,12(s0)
    hist[i].id = id;
    hist[i].bit = TYPE_BIT(type);
    hist_cnt++;
10000354:	0705                	addi	a4,a4,1
10000356:	06e401a3          	sb	a4,99(s0)
    hist[i].t = NOW();
1000035a:	078e                	slli	a5,a5,0x3
1000035c:	97a2                	add	a5,a5,s0
1000035e:	d7b4                	sw	a3,104(a5)
    hist[i].bit = TYPE_BIT(type);
10000360:	00757693          	andi	a3,a0,7
10000364:	4505                	li	a0,1
10000366:	00d51533          	sll	a0,a0,a3
    id_map[id] |= TYPE_BIT(type);
1000036a:	9426                	add	s0,s0,s1
    hist[i].bit = TYPE_BIT(type);
1000036c:	0ff57513          	zext.b	a0,a0
10000370:	06a786a3          	sb	a0,109(a5)
    hist[i].id = id;
10000374:	06978623          	sb	s1,108(a5)
    id_map[id] |= TYPE_BIT(type);
10000378:	1e844783          	lbu	a5,488(s0)
1000037c:	8d5d                	or	a0,a0,a5
1000037e:	1ea40423          	sb	a0,488(s0)
}
10000382:	40b2                	lw	ra,12(sp)
10000384:	4422                	lw	s0,8(sp)
10000386:	4492                	lw	s1,4(sp)
10000388:	0141                	addi	sp,sp,16
1000038a:	8082                	ret

1000038c <new_id>:

static uint8_t hist_has(uint8_t type, uint8_t id) { return (id_map[id] & TYPE_BIT(type)) != 0; }

static uint8_t new_id(uint8_t type)
{
1000038c:	1161                	addi	sp,sp,-8
    uint8_t id = 0;
    for (uint32_t i = 1; i < 255; i++)
        if (id_map[i] == 0) { id = (uint8_t)i; break; }
1000038e:	200027b7          	lui	a5,0x20002
{
10000392:	c206                	sw	ra,4(sp)
10000394:	c022                	sw	s0,0(sp)
    for (uint32_t i = 1; i < 255; i++)
10000396:	4585                	li	a1,1
        if (id_map[i] == 0) { id = (uint8_t)i; break; }
10000398:	ebc78793          	addi	a5,a5,-324 # 20001ebc <id_map>
    for (uint32_t i = 1; i < 255; i++)
1000039c:	0ff00713          	li	a4,255
        if (id_map[i] == 0) { id = (uint8_t)i; break; }
100003a0:	00b786b3          	add	a3,a5,a1
100003a4:	0006c683          	lbu	a3,0(a3)
100003a8:	ea91                	bnez	a3,100003bc <new_id+0x30>
100003aa:	0ff5f413          	zext.b	s0,a1
    hist_add(type, id);
100003ae:	85a2                	mv	a1,s0
100003b0:	37b5                	jal	1000031c <hist_add>
    return id;
}
100003b2:	4092                	lw	ra,4(sp)
100003b4:	8522                	mv	a0,s0
100003b6:	4402                	lw	s0,0(sp)
100003b8:	0121                	addi	sp,sp,8
100003ba:	8082                	ret
    for (uint32_t i = 1; i < 255; i++)
100003bc:	0585                	addi	a1,a1,1
100003be:	fee591e3          	bne	a1,a4,100003a0 <new_id+0x14>
    uint8_t id = 0;
100003c2:	4401                	li	s0,0
100003c4:	b7ed                	j	100003ae <new_id+0x22>

100003c6 <resend_start>:

static uint8_t resend_gap(uint32_t spread) { return (uint8_t)(NOW() % spread + 10U); }

static void resend_start(resend_t *r, uint32_t spread)
{
    r->active = 1;
100003c6:	4785                	li	a5,1
100003c8:	00f51023          	sh	a5,0(a0)
uint32_t _u32_tick = 0;

/******************************************************************************************/
uint32_t hal_clock_get_system_tick(void)
{
    return _u32_tick;
100003cc:	200027b7          	lui	a5,0x20002
100003d0:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
100003d4:	47dc                	lw	a5,12(a5)
    r->count = 0;
    r->t0 = NOW();
100003d6:	c15c                	sw	a5,4(a0)
static uint8_t resend_gap(uint32_t spread) { return (uint8_t)(NOW() % spread + 10U); }
100003d8:	02b7f7b3          	remu	a5,a5,a1
100003dc:	07a9                	addi	a5,a5,10
    r->gap_ms = resend_gap(spread);
100003de:	00f501a3          	sb	a5,3(a0)
}
100003e2:	8082                	ret

100003e4 <group_my_id>:
const uint8_t *group_lamp_addr(void) { return lamp_addr; }

uint8_t group_my_id(void)
{
    const uint8_t *m = lamp_addr;
    uint8_t id = (uint8_t)(m[0] ^ m[1] ^ m[2] ^ m[3]);
100003e4:	20002737          	lui	a4,0x20002
100003e8:	cd470713          	addi	a4,a4,-812 # 20001cd4 <state>
100003ec:	2e974683          	lbu	a3,745(a4)
100003f0:	2e874783          	lbu	a5,744(a4)
    return id ? id : 1U;
100003f4:	4505                	li	a0,1
    uint8_t id = (uint8_t)(m[0] ^ m[1] ^ m[2] ^ m[3]);
100003f6:	8fb5                	xor	a5,a5,a3
100003f8:	2ea74683          	lbu	a3,746(a4)
100003fc:	2eb74703          	lbu	a4,747(a4)
10000400:	8fb5                	xor	a5,a5,a3
    return id ? id : 1U;
10000402:	00e78463          	beq	a5,a4,1000040a <group_my_id+0x26>
    uint8_t id = (uint8_t)(m[0] ^ m[1] ^ m[2] ^ m[3]);
10000406:	00e7c533          	xor	a0,a5,a4
}
1000040a:	8082                	ret

1000040c <code_of>:

#define COUNT(a)    (sizeof(a) / sizeof((a)[0]))

static uint32_t code_of(const code_t *t, uint32_t n, uint32_t value)
{
    for (uint32_t i = 0; i < n; i++)
1000040c:	058e                	slli	a1,a1,0x3
1000040e:	95aa                	add	a1,a1,a0
        if (t[i].value == value) return t[i].code;
10000410:	415c                	lw	a5,4(a0)
10000412:	00c79563          	bne	a5,a2,1000041c <code_of+0x10>
10000416:	00054503          	lbu	a0,0(a0)
1000041a:	8082                	ret
    for (uint32_t i = 0; i < n; i++)
1000041c:	0521                	addi	a0,a0,8
1000041e:	feb519e3          	bne	a0,a1,10000410 <code_of+0x4>
    return 0;
10000422:	4501                	li	a0,0
}
10000424:	8082                	ret

10000426 <value_of>:

static uint32_t value_of(const code_t *t, uint32_t n, uint32_t code, uint32_t keep)
{
10000426:	87aa                	mv	a5,a0
10000428:	058e                	slli	a1,a1,0x3
1000042a:	8536                	mv	a0,a3
1000042c:	95be                	add	a1,a1,a5
    for (uint32_t i = 0; i < n; i++)
        if (t[i].code == code) return t[i].value;
1000042e:	0007c703          	lbu	a4,0(a5)
10000432:	00c71463          	bne	a4,a2,1000043a <value_of+0x14>
10000436:	43c8                	lw	a0,4(a5)
10000438:	8082                	ret
    for (uint32_t i = 0; i < n; i++)
1000043a:	07a1                	addi	a5,a5,8
1000043c:	feb799e3          	bne	a5,a1,1000042e <value_of+0x8>
    return keep;
}
10000440:	8082                	ret

10000442 <group_sync_start>:
    settings_save();                                /* 바뀐 것이 있을 때 한 번만 */
}

void group_sync_start(void)
{
    sync_tx.active = 1;
10000442:	200027b7          	lui	a5,0x20002
10000446:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
1000044a:	4705                	li	a4,1
1000044c:	2ee79823          	sh	a4,752(a5)
10000450:	47d8                	lw	a4,12(a5)
    sync_tx.count = 0;
    sync_tx.t0 = sync_tx.fast_t0 = NOW();
10000452:	2ee7ac23          	sw	a4,760(a5)
10000456:	2ee7aa23          	sw	a4,756(a5)
}
1000045a:	8082                	ret

1000045c <filt_mark>:
    lamp_on_by_motion();
}

static void filt_mark(void)
{
    filt_hit = 1;
1000045c:	200027b7          	lui	a5,0x20002
10000460:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
    filt_hit_t = NOW();
10000464:	47d4                	lw	a3,12(a5)
    filt_hit = 1;
10000466:	4705                	li	a4,1
10000468:	2ee78e23          	sb	a4,764(a5)
    filt_hit_t = NOW();
1000046c:	30d7a023          	sw	a3,768(a5)
    filt_ever = 1;
10000470:	30e78223          	sb	a4,772(a5)
}
10000474:	8082                	ret

10000476 <put_state>:
    for (i = 0; i < 8U; i++) h[i] += v[i];
}

static void put_state(const uint32_t h[8], uint8_t out[32])
{
    for (uint32_t i = 0; i < 32U; i++)
10000476:	4781                	li	a5,0
10000478:	02000613          	li	a2,32
        out[i] = (uint8_t)(h[i >> 2] >> (24U - 8U * (i & 3U)));
1000047c:	ffc7f693          	andi	a3,a5,-4
10000480:	96aa                	add	a3,a3,a0
10000482:	4294                	lw	a3,0(a3)
10000484:	fff7c713          	not	a4,a5
10000488:	8b0d                	andi	a4,a4,3
1000048a:	070e                	slli	a4,a4,0x3
1000048c:	00f58333          	add	t1,a1,a5
10000490:	00e6d733          	srl	a4,a3,a4
10000494:	00e30023          	sb	a4,0(t1)
    for (uint32_t i = 0; i < 32U; i++)
10000498:	0785                	addi	a5,a5,1
1000049a:	fec791e3          	bne	a5,a2,1000047c <put_state+0x6>
}
1000049e:	8082                	ret

100004a0 <ble_group_busy>:
static uint32_t grp_busy_t;

void ble_group_busy(void)
{
#if (BLE_BUSY_HOLD_MS > 0)
    grp_busy = 1;
100004a0:	200027b7          	lui	a5,0x20002
100004a4:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
100004a8:	4705                	li	a4,1
100004aa:	32e78623          	sb	a4,812(a5)
    grp_busy_t = NOW();
100004ae:	47d8                	lw	a4,12(a5)
100004b0:	32e7a823          	sw	a4,816(a5)
#endif
}
100004b4:	8082                	ret

100004b6 <get32>:
    put16(p + 2, v);
}

static uint32_t get32(const uint8_t *p)
{
    return ((uint32_t)p[0] << 24) | ((uint32_t)p[1] << 16) | ((uint32_t)p[2] << 8) | p[3];
100004b6:	00054783          	lbu	a5,0(a0)
100004ba:	00154703          	lbu	a4,1(a0)
100004be:	07e2                	slli	a5,a5,0x18
100004c0:	0742                	slli	a4,a4,0x10
100004c2:	8fd9                	or	a5,a5,a4
100004c4:	00354703          	lbu	a4,3(a0)
100004c8:	00254503          	lbu	a0,2(a0)
100004cc:	8fd9                	or	a5,a5,a4
100004ce:	0522                	slli	a0,a0,0x8
}
100004d0:	8d5d                	or	a0,a0,a5
100004d2:	8082                	ret

100004d4 <value_ok>:
/* ══════════════════════════════ 설정 적용 ════════════════════════════════════ */
static uint8_t value_ok(uint8_t op, uint32_t v)
{
    static const uint16_t hold[] = { 2, 10, 15, 20, 30, 60, 180, 300, 600 };

    switch (op) {
100004d4:	4721                	li	a4,8
100004d6:	04a76063          	bltu	a4,a0,10000516 <value_ok+0x42>
100004da:	10006737          	lui	a4,0x10006
100004de:	00251793          	slli	a5,a0,0x2
100004e2:	6b870713          	addi	a4,a4,1720 # 100066b8 <memcmp+0x26>
100004e6:	97ba                	add	a5,a5,a4
100004e8:	439c                	lw	a5,0(a5)
100004ea:	8782                	jr	a5
    case OP_QUERY:   return v == 0U;
100004ec:	0015b513          	seqz	a0,a1
100004f0:	8082                	ret
    case OP_SENS:    return v >= 1U && v <= 6U;
100004f2:	fff58513          	addi	a0,a1,-1
100004f6:	00653513          	sltiu	a0,a0,6
100004fa:	8082                	ret
100004fc:	100077b7          	lui	a5,0x10007
10000500:	80478793          	addi	a5,a5,-2044 # 10006804 <hold.8>
10000504:	01278713          	addi	a4,a5,18
    case OP_HOLD:
        for (uint32_t i = 0; i < sizeof(hold) / sizeof(hold[0]); i++)
            if (v == hold[i]) return 1;
10000508:	0007d683          	lhu	a3,0(a5)
1000050c:	06b68763          	beq	a3,a1,1000057a <value_ok+0xa6>
        for (uint32_t i = 0; i < sizeof(hold) / sizeof(hold[0]); i++)
10000510:	0789                	addi	a5,a5,2
10000512:	fee79be3          	bne	a5,a4,10000508 <value_ok+0x34>
        return 0;
10000516:	4501                	li	a0,0
10000518:	8082                	ret
    case OP_STANDBY: return v == 0U || v == 10U || v == 20U || v == 30U;
1000051a:	4779                	li	a4,30
    switch (op) {
1000051c:	4781                	li	a5,0
1000051e:	00b76963          	bltu	a4,a1,10000530 <value_ok+0x5c>
10000522:	401007b7          	lui	a5,0x40100
10000526:	40178793          	addi	a5,a5,1025 # 40100401 <__StackTop+0x200fc401>
1000052a:	00b7d7b3          	srl	a5,a5,a1
1000052e:	8b85                	andi	a5,a5,1
    case OP_ON_PCT:  return v >= BRIGHT_MIN_PCT && v <= 100U && v % 5U == 0U;
10000530:	0ff7f513          	zext.b	a0,a5
10000534:	8082                	ret
10000536:	ff658713          	addi	a4,a1,-10
1000053a:	05a00693          	li	a3,90
1000053e:	4781                	li	a5,0
10000540:	fee6e8e3          	bltu	a3,a4,10000530 <value_ok+0x5c>
10000544:	4795                	li	a5,5
10000546:	02f5f7b3          	remu	a5,a1,a5
1000054a:	0017b793          	seqz	a5,a5
1000054e:	b7cd                	j	10000530 <value_ok+0x5c>
    case OP_LUX:     return v <= 3U;
10000550:	0045b513          	sltiu	a0,a1,4
10000554:	8082                	ret
    case OP_FADE:    return v <= 1U;
10000556:	0025b513          	sltiu	a0,a1,2
1000055a:	8082                	ret
    /* V1.7.1 : 0xFF = 그룹 해제 (리모컨 1E 짧게와 같음, 키 잠금은 없음) */
    case OP_GROUP:   return ((v & 0xFFU) >= 1U && (v & 0xFFU) <= GROUP_MAX) || (v & 0xFFU) == GROUP_NONE;
1000055c:	0ff5f793          	zext.b	a5,a1
10000560:	fff78693          	addi	a3,a5,-1
10000564:	473d                	li	a4,15
10000566:	4505                	li	a0,1
10000568:	00d77663          	bgeu	a4,a3,10000574 <value_ok+0xa0>
1000056c:	f0178793          	addi	a5,a5,-255
10000570:	0017b513          	seqz	a0,a5
10000574:	0ff57513          	zext.b	a0,a0
10000578:	8082                	ret
            if (v == hold[i]) return 1;
1000057a:	4505                	li	a0,1
    default:         return 0;                      /* 01 (강제 ON/OFF) 은 앱에 없음 */
    }
}
1000057c:	8082                	ret

1000057e <biquad>:
static uint32_t noise_floor = NF_INIT;
static uint32_t stab_cnt, stab_ref, stab_tol, stab_sum;
static uint32_t floor_hold = 4;

static int32_t biquad(const int32_t *c, bq_state_t *s, int32_t x)
{
1000057e:	1161                	addi	sp,sp,-8
10000580:	c222                	sw	s0,4(sp)
10000582:	c026                	sw	s1,0(sp)
10000584:	86aa                	mv	a3,a0
    for (uint32_t i = 0; i < NSTAGE; i++, c += 5, s++) {
10000586:	03c50293          	addi	t0,a0,60
        int64_t acc = (int64_t)(int32_t)(c[0] * x)
                    + (int32_t)(c[1] * s->x1) + (int32_t)(c[2] * s->x2)
                    + (int32_t)(c[3] * s->y1) + (int32_t)(c[4] * s->y2);
        acc >>= 14;
        if (acc > OUT_MAX) acc = OUT_MAX;
1000058a:	63a1                	lui	t2,0x8
        int64_t acc = (int64_t)(int32_t)(c[0] * x)
1000058c:	429c                	lw	a5,0(a3)
                    + (int32_t)(c[1] * s->x1) + (int32_t)(c[2] * s->x2)
1000058e:	42c8                	lw	a0,4(a3)
10000590:	4180                	lw	s0,0(a1)
        int64_t acc = (int64_t)(int32_t)(c[0] * x)
10000592:	02f607b3          	mul	a5,a2,a5
                    + (int32_t)(c[3] * s->y1) + (int32_t)(c[4] * s->y2);
10000596:	0085a303          	lw	t1,8(a1)
                    + (int32_t)(c[1] * s->x1) + (int32_t)(c[2] * s->x2)
1000059a:	02a40533          	mul	a0,s0,a0
        int64_t acc = (int64_t)(int32_t)(c[0] * x)
1000059e:	41f7d493          	srai	s1,a5,0x1f
                    + (int32_t)(c[1] * s->x1) + (int32_t)(c[2] * s->x2)
100005a2:	41f55713          	srai	a4,a0,0x1f
100005a6:	953e                	add	a0,a0,a5
100005a8:	00f537b3          	sltu	a5,a0,a5
100005ac:	94ba                	add	s1,s1,a4
100005ae:	00978733          	add	a4,a5,s1
100005b2:	469c                	lw	a5,8(a3)
100005b4:	41c4                	lw	s1,4(a1)
100005b6:	029787b3          	mul	a5,a5,s1
100005ba:	41f7d493          	srai	s1,a5,0x1f
100005be:	97aa                	add	a5,a5,a0
100005c0:	9726                	add	a4,a4,s1
100005c2:	00a7b533          	sltu	a0,a5,a0
100005c6:	953a                	add	a0,a0,a4
                    + (int32_t)(c[3] * s->y1) + (int32_t)(c[4] * s->y2);
100005c8:	46d8                	lw	a4,12(a3)
100005ca:	02e30733          	mul	a4,t1,a4
100005ce:	41f75493          	srai	s1,a4,0x1f
100005d2:	973e                	add	a4,a4,a5
100005d4:	00f737b3          	sltu	a5,a4,a5
100005d8:	9526                	add	a0,a0,s1
100005da:	00a784b3          	add	s1,a5,a0
100005de:	4a9c                	lw	a5,16(a3)
100005e0:	45c8                	lw	a0,12(a1)
        s->x2 = s->x1;
        s->x1 = x;
100005e2:	c190                	sw	a2,0(a1)
        s->x2 = s->x1;
100005e4:	c1c0                	sw	s0,4(a1)
                    + (int32_t)(c[3] * s->y1) + (int32_t)(c[4] * s->y2);
100005e6:	02a787b3          	mul	a5,a5,a0
        s->y2 = s->y1;
100005ea:	0065a623          	sw	t1,12(a1)
                    + (int32_t)(c[3] * s->y1) + (int32_t)(c[4] * s->y2);
100005ee:	41f7d513          	srai	a0,a5,0x1f
        int64_t acc = (int64_t)(int32_t)(c[0] * x)
100005f2:	97ba                	add	a5,a5,a4
100005f4:	94aa                	add	s1,s1,a0
100005f6:	00e7b733          	sltu	a4,a5,a4
100005fa:	9726                	add	a4,a4,s1
        acc >>= 14;
100005fc:	01271613          	slli	a2,a4,0x12
10000600:	00e7d513          	srli	a0,a5,0xe
10000604:	8739                	srai	a4,a4,0xe
10000606:	8d51                	or	a0,a0,a2
        if (acc > OUT_MAX) acc = OUT_MAX;
10000608:	e711                	bnez	a4,10000614 <biquad+0x96>
1000060a:	67a1                	lui	a5,0x8
1000060c:	00f56463          	bltu	a0,a5,10000614 <biquad+0x96>
10000610:	fff38513          	addi	a0,t2,-1 # 7fff <settings.c.6d3ed1a6+0x303>
        s->y1 = (int32_t)acc;
10000614:	c588                	sw	a0,8(a1)
    for (uint32_t i = 0; i < NSTAGE; i++, c += 5, s++) {
10000616:	06d1                	addi	a3,a3,20
        s->y1 = (int32_t)acc;
10000618:	862a                	mv	a2,a0
    for (uint32_t i = 0; i < NSTAGE; i++, c += 5, s++) {
1000061a:	05c1                	addi	a1,a1,16
1000061c:	f65698e3          	bne	a3,t0,1000058c <biquad+0xe>
        x = (int32_t)acc;
    }
    return x;
}
10000620:	4412                	lw	s0,4(sp)
10000622:	4482                	lw	s1,0(sp)
10000624:	0121                	addi	sp,sp,8
10000626:	8082                	ret

10000628 <at10_threshold_reg>:
{
    static const uint32_t filt[6] = { SENS_L1, SENS_L2, SENS_L3, SENS_L4, SENS_L5, SENS_L6 };
    static const uint32_t x100[6] = USER_SENS_TABLE;
    uint32_t lv = 2, reg;
    for (uint32_t i = 0; i < 6U; i++)
        if (filt[i] == sens) { lv = i; break; }
10000628:	6751                	lui	a4,0x14
1000062a:	88070713          	addi	a4,a4,-1920 # 13880 <driver_gpio.c.1312add3+0x1b82>
    for (uint32_t i = 0; i < 6U; i++)
1000062e:	4781                	li	a5,0
        if (filt[i] == sens) { lv = i; break; }
10000630:	04e50163          	beq	a0,a4,10000672 <at10_threshold_reg+0x4a>
10000634:	673d                	lui	a4,0xf
10000636:	a6070713          	addi	a4,a4,-1440 # ea60 <driver_clkcal.c.db9fd763+0xd22>
    for (uint32_t i = 0; i < 6U; i++)
1000063a:	4785                	li	a5,1
        if (filt[i] == sens) { lv = i; break; }
1000063c:	02e50b63          	beq	a0,a4,10000672 <at10_threshold_reg+0x4a>
10000640:	6725                	lui	a4,0x9
10000642:	8b870713          	addi	a4,a4,-1864 # 88b8 <lamp.c.529b4077+0x7c8>
    for (uint32_t i = 0; i < 6U; i++)
10000646:	4789                	li	a5,2
        if (filt[i] == sens) { lv = i; break; }
10000648:	02e50563          	beq	a0,a4,10000672 <at10_threshold_reg+0x4a>
1000064c:	671d                	lui	a4,0x7
1000064e:	53070713          	addi	a4,a4,1328 # 7530 <__RAM_SIZE+0x3530>
    for (uint32_t i = 0; i < 6U; i++)
10000652:	478d                	li	a5,3
        if (filt[i] == sens) { lv = i; break; }
10000654:	00e50f63          	beq	a0,a4,10000672 <at10_threshold_reg+0x4a>
10000658:	6719                	lui	a4,0x6
1000065a:	1a870713          	addi	a4,a4,424 # 61a8 <__RAM_SIZE+0x21a8>
    for (uint32_t i = 0; i < 6U; i++)
1000065e:	4791                	li	a5,4
        if (filt[i] == sens) { lv = i; break; }
10000660:	00e50963          	beq	a0,a4,10000672 <at10_threshold_reg+0x4a>
10000664:	6715                	lui	a4,0x5
10000666:	e2070713          	addi	a4,a4,-480 # 4e20 <__RAM_SIZE+0xe20>
    uint32_t lv = 2, reg;
1000066a:	4789                	li	a5,2
        if (filt[i] == sens) { lv = i; break; }
1000066c:	00e51363          	bne	a0,a4,10000672 <at10_threshold_reg+0x4a>
10000670:	4795                	li	a5,5
    reg = (x100[lv] + 50U) / 100U;
10000672:	10007737          	lui	a4,0x10007
10000676:	80470713          	addi	a4,a4,-2044 # 10006804 <hold.8>
1000067a:	078a                	slli	a5,a5,0x2
1000067c:	97ba                	add	a5,a5,a4
1000067e:	4bdc                	lw	a5,20(a5)
    if (reg < 1U) reg = 1U;
10000680:	06300713          	li	a4,99
10000684:	4505                	li	a0,1
    reg = (x100[lv] + 50U) / 100U;
10000686:	03278793          	addi	a5,a5,50 # 8032 <settings.c.6d3ed1a6+0x336>
    if (reg < 1U) reg = 1U;
1000068a:	00f77663          	bgeu	a4,a5,10000696 <at10_threshold_reg+0x6e>
    reg = (x100[lv] + 50U) / 100U;
1000068e:	06400513          	li	a0,100
10000692:	02a7d533          	divu	a0,a5,a0
    return reg > 1023U ? 1023U : reg;
10000696:	3ff00793          	li	a5,1023
1000069a:	00a7f363          	bgeu	a5,a0,100006a0 <at10_threshold_reg+0x78>
1000069e:	853e                	mv	a0,a5
}
100006a0:	8082                	ret

100006a2 <dev_light_set>:
 * 
 * @note Maintains total period while updating active/inactive phases
 */
void pwm_duty_set(ENUM_PWM pwm_ch,uint16_t duty_cnt)
{
	uint16_t pwm_cycle = (*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) )+(*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4))+2;
100006a2:	41008737          	lui	a4,0x41008
100006a6:	05075783          	lhu	a5,80(a4) # 41008050 <__StackTop+0x21004050>
100006aa:	0c075683          	lhu	a3,192(a4)
100006ae:	97b6                	add	a5,a5,a3
	uint32_t tmpreg = *(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_ch)* 0x14);
100006b0:	4f34                	lw	a3,88(a4)
	uint16_t pwm_cycle = (*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) )+(*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4))+2;
100006b2:	07c2                	slli	a5,a5,0x10
100006b4:	83c1                	srli	a5,a5,0x10
	
	uint16_t pwm_high_ouput_count = 0;
	uint16_t pwm_low_ouput_count = 0;
	if((duty_cnt == 0)||(duty_cnt == pwm_cycle))
100006b6:	ed09                	bnez	a0,100006d0 <dev_light_set+0x2e>
	{
		tmpreg |= TIMER_PWM0N100_ENABLE;
		
		pwm_high_ouput_count = (duty_cnt)?(pwm_cycle -2):0;
		pwm_low_ouput_count =  (duty_cnt)?0:(pwm_cycle -2);
100006b8:	873e                	mv	a4,a5
		tmpreg |= TIMER_PWM0N100_ENABLE;
100006ba:	0106e693          	ori	a3,a3,16
		pwm_low_ouput_count =  (duty_cnt)?0:(pwm_cycle -2);
100006be:	4781                	li	a5,0
	{
		tmpreg &= ~TIMER_PWM0N100_ENABLE;
		pwm_high_ouput_count = duty_cnt -1;
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
	}
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_ch)* 0x14) = tmpreg;
100006c0:	41008637          	lui	a2,0x41008
100006c4:	ce34                	sw	a3,88(a2)
	*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) = pwm_low_ouput_count;
100006c6:	04e61823          	sh	a4,80(a2) # 41008050 <__StackTop+0x21004050>
	*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4) = pwm_high_ouput_count;
100006ca:	0cf61023          	sh	a5,192(a2)

void dev_light_set(uint32_t duty)
{
    if (duty > LIGHT_FULL) duty = LIGHT_FULL;
    pwm_duty_set(light_pwm.pwm_CH, (uint16_t)duty);
}
100006ce:	8082                	ret
    if (duty > LIGHT_FULL) duty = LIGHT_FULL;
100006d0:	6705                	lui	a4,0x1
100006d2:	bb870713          	addi	a4,a4,-1096 # bb8 <__STACK_SIZE+0x7b8>
100006d6:	00a77363          	bgeu	a4,a0,100006dc <dev_light_set+0x3a>
100006da:	853a                	mv	a0,a4
	uint16_t pwm_cycle = (*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) )+(*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4))+2;
100006dc:	00278713          	addi	a4,a5,2
    pwm_duty_set(light_pwm.pwm_CH, (uint16_t)duty);
100006e0:	0542                	slli	a0,a0,0x10
	if((duty_cnt == 0)||(duty_cnt == pwm_cycle))
100006e2:	0742                	slli	a4,a4,0x10
100006e4:	8141                	srli	a0,a0,0x10
100006e6:	8341                	srli	a4,a4,0x10
100006e8:	00e51663          	bne	a0,a4,100006f4 <dev_light_set+0x52>
		tmpreg |= TIMER_PWM0N100_ENABLE;
100006ec:	0106e693          	ori	a3,a3,16
		pwm_low_ouput_count =  (duty_cnt)?0:(pwm_cycle -2);
100006f0:	4701                	li	a4,0
100006f2:	b7f9                	j	100006c0 <dev_light_set+0x1e>
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
100006f4:	00178713          	addi	a4,a5,1
		pwm_high_ouput_count = duty_cnt -1;
100006f8:	fff50613          	addi	a2,a0,-1
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
100006fc:	8f09                	sub	a4,a4,a0
100006fe:	0742                	slli	a4,a4,0x10
		pwm_high_ouput_count = duty_cnt -1;
10000700:	01061793          	slli	a5,a2,0x10
		tmpreg &= ~TIMER_PWM0N100_ENABLE;
10000704:	9abd                	andi	a3,a3,-17
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
10000706:	8341                	srli	a4,a4,0x10
		pwm_high_ouput_count = duty_cnt -1;
10000708:	83c1                	srli	a5,a5,0x10
1000070a:	bf5d                	j	100006c0 <dev_light_set+0x1e>

1000070c <duty_now>:
    fading = 0;
1000070c:	200027b7          	lui	a5,0x20002
10000710:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
10000714:	32078a23          	sb	zero,820(a5)
    cur_duty = tgt_duty = d;
10000718:	32a7ac23          	sw	a0,824(a5)
1000071c:	32a7ae23          	sw	a0,828(a5)
    dev_light_set(em_on ? EM_DUTY : d);
10000720:	0307c783          	lbu	a5,48(a5)
10000724:	c399                	beqz	a5,1000072a <duty_now+0x1e>
10000726:	5dc00513          	li	a0,1500
1000072a:	bfa5                	j	100006a2 <dev_light_set>

1000072c <duty_to>:
    if (!(cfg.flags & FL_FADE) || d == cur_duty) {
1000072c:	200027b7          	lui	a5,0x20002
10000730:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
10000734:	01d7c703          	lbu	a4,29(a5)
10000738:	04077713          	andi	a4,a4,64
1000073c:	c709                	beqz	a4,10000746 <duty_to+0x1a>
1000073e:	33c7a703          	lw	a4,828(a5)
10000742:	00a71363          	bne	a4,a0,10000748 <duty_to+0x1c>
        duty_now(d);
10000746:	b7d9                	j	1000070c <duty_now>
    if (!fading) {
10000748:	3347c703          	lbu	a4,820(a5)
    tgt_duty = d;
1000074c:	32a7ac23          	sw	a0,824(a5)
    if (!fading) {
10000750:	eb19                	bnez	a4,10000766 <duty_to+0x3a>
        fading = 1;
10000752:	4705                	li	a4,1
10000754:	32e78a23          	sb	a4,820(a5)
        fade_t = NOW() - FADE_TICK_US;
10000758:	47d8                	lw	a4,12(a5)
1000075a:	76f9                	lui	a3,0xffffe
1000075c:	8f068693          	addi	a3,a3,-1808 # ffffd8f0 <__StackTop+0xdfff98f0>
10000760:	9736                	add	a4,a4,a3
10000762:	34e7a023          	sw	a4,832(a5)
}
10000766:	8082                	ret

10000768 <go_manual>:
    duty_to(lit_duty(cfg.manual_pct));
10000768:	200027b7          	lui	a5,0x20002
1000076c:	d037c783          	lbu	a5,-765(a5) # 20001d03 <cfg+0x13>
{
10000770:	1171                	addi	sp,sp,-4
10000772:	c006                	sw	ra,0(sp)
10000774:	4501                	li	a0,0
static uint32_t lit_duty(uint8_t pct) { return pct ? (uint32_t)pct * (LIGHT_FULL / 100U) - 1U : 0U; }
10000776:	c791                	beqz	a5,10000782 <go_manual+0x1a>
10000778:	4779                	li	a4,30
1000077a:	02e787b3          	mul	a5,a5,a4
1000077e:	fff78513          	addi	a0,a5,-1
    duty_to(lit_duty(cfg.manual_pct));
10000782:	376d                	jal	1000072c <duty_to>
}
10000784:	4082                	lw	ra,0(sp)
    set_state(LAMP_MANUAL);
10000786:	4505                	li	a0,1
}
10000788:	0111                	addi	sp,sp,4
    set_state(LAMP_MANUAL);
1000078a:	b22d                	j	100000b4 <set_state>

1000078c <go_on>:
    duty_to(lit_duty(cfg.on_pct));
1000078c:	200027b7          	lui	a5,0x20002
10000790:	cf27c783          	lbu	a5,-782(a5) # 20001cf2 <cfg+0x2>
{
10000794:	1171                	addi	sp,sp,-4
10000796:	c006                	sw	ra,0(sp)
10000798:	4501                	li	a0,0
static uint32_t lit_duty(uint8_t pct) { return pct ? (uint32_t)pct * (LIGHT_FULL / 100U) - 1U : 0U; }
1000079a:	c791                	beqz	a5,100007a6 <go_on+0x1a>
1000079c:	4779                	li	a4,30
1000079e:	02e787b3          	mul	a5,a5,a4
100007a2:	fff78513          	addi	a0,a5,-1
    duty_to(lit_duty(cfg.on_pct));
100007a6:	3759                	jal	1000072c <duty_to>
}
100007a8:	4082                	lw	ra,0(sp)
    set_state(LAMP_ON);
100007aa:	4509                	li	a0,2
}
100007ac:	0111                	addi	sp,sp,4
    set_state(LAMP_ON);
100007ae:	b219                	j	100000b4 <set_state>

100007b0 <go_off>:
{
100007b0:	1171                	addi	sp,sp,-4
    duty_to(0);
100007b2:	4501                	li	a0,0
{
100007b4:	c006                	sw	ra,0(sp)
    duty_to(0);
100007b6:	3f9d                	jal	1000072c <duty_to>
    set_state(LAMP_OFF);
100007b8:	4501                	li	a0,0
100007ba:	38ed                	jal	100000b4 <set_state>
}
100007bc:	4082                	lw	ra,0(sp)
100007be:	0111                	addi	sp,sp,4
    blank_start();
100007c0:	ba21                	j	100000d8 <blank_start>

100007c2 <lamp_refresh_brightness>:
    if (state == LAMP_MANUAL)  duty_to(lit_duty(cfg.manual_pct));
100007c2:	200027b7          	lui	a5,0x20002
100007c6:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
100007ca:	4398                	lw	a4,0(a5)
100007cc:	4685                	li	a3,1
100007ce:	00d71c63          	bne	a4,a3,100007e6 <lamp_refresh_brightness+0x24>
100007d2:	02f7c783          	lbu	a5,47(a5)
static uint32_t lit_duty(uint8_t pct) { return pct ? (uint32_t)pct * (LIGHT_FULL / 100U) - 1U : 0U; }
100007d6:	4501                	li	a0,0
100007d8:	c791                	beqz	a5,100007e4 <lamp_refresh_brightness+0x22>
100007da:	4779                	li	a4,30
100007dc:	02e787b3          	mul	a5,a5,a4
100007e0:	fff78513          	addi	a0,a5,-1
    else if (state == LAMP_ON) duty_to(lit_duty(cfg.on_pct));
100007e4:	b7a1                	j	1000072c <duty_to>
100007e6:	4689                	li	a3,2
100007e8:	00d71563          	bne	a4,a3,100007f2 <lamp_refresh_brightness+0x30>
100007ec:	01e7c783          	lbu	a5,30(a5)
100007f0:	b7dd                	j	100007d6 <lamp_refresh_brightness+0x14>
}
100007f2:	8082                	ret

100007f4 <push>:
    buf[idx] = v;
100007f4:	200027b7          	lui	a5,0x20002
100007f8:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
100007fc:	3447c703          	lbu	a4,836(a5)
10000800:	00271693          	slli	a3,a4,0x2
    idx = (uint8_t)((idx + 1U) & 3U);
10000804:	0705                	addi	a4,a4,1
    buf[idx] = v;
10000806:	96be                	add	a3,a3,a5
    idx = (uint8_t)((idx + 1U) & 3U);
10000808:	8b0d                	andi	a4,a4,3
1000080a:	34e78223          	sb	a4,836(a5)
    buf[idx] = v;
1000080e:	34a6a423          	sw	a0,840(a3)
    return (buf[0] + buf[1] + buf[2] + buf[3]) >> 2;
10000812:	30078793          	addi	a5,a5,768
10000816:	47f8                	lw	a4,76(a5)
10000818:	47a8                	lw	a0,72(a5)
1000081a:	953a                	add	a0,a0,a4
1000081c:	4bb8                	lw	a4,80(a5)
1000081e:	4bfc                	lw	a5,84(a5)
10000820:	953a                	add	a0,a0,a4
10000822:	953e                	add	a0,a0,a5
}
10000824:	8109                	srli	a0,a0,0x2
10000826:	8082                	ret

10000828 <clkcal_delayms>:
{
    unsigned int ts, td, tl;
    tl = d*32;  // Convert ms to RTC ticks (32us units)
    if(tl < 2) tl = 2;
    
    ts = SYS_CTRL->AON_RTC;
10000828:	400007b7          	lui	a5,0x40000
1000082c:	0b07a703          	lw	a4,176(a5) # 400000b0 <__StackTop+0x1fffc0b0>
    tl = d*32;  // Convert ms to RTC ticks (32us units)
10000830:	0516                	slli	a0,a0,0x5
    td = ts + tl;
10000832:	953a                	add	a0,a0,a4
    
    while(1) 
    {
        tl = SYS_CTRL->AON_RTC;
10000834:	0b07a703          	lw	a4,176(a5)
        if(tl >= td) break;
10000838:	fea76ee3          	bltu	a4,a0,10000834 <clkcal_delayms+0xc>
    }
}
1000083c:	8082                	ret

1000083e <gpadc_WaitWorkDone>:
//    log_printf("  INFO AONBG readback: %d\n", t);
}
#define CUR_TIME_TICK_US()       (REG_RD(0x42000104))
void gpadc_WaitWorkDone(void)
{
    volatile uint32_t cur_tick = CUR_TIME_TICK_US();
1000083e:	420007b7          	lui	a5,0x42000
10000842:	10478793          	addi	a5,a5,260 # 42000104 <__StackTop+0x21ffc104>
10000846:	4398                	lw	a4,0(a5)
{
10000848:	1171                	addi	sp,sp,-4
}

FlagStatus gpadc_get_status(uint8_t ADC_FLAG)
{
  FlagStatus bitstatus = RESET;
  if ((uint8_t)(GPADC_DIG->GPADC_INT_CTRL & ADC_FLAG) != (uint8_t)RESET)
1000084a:	400406b7          	lui	a3,0x40040
    volatile uint32_t cur_tick = CUR_TIME_TICK_US();
1000084e:	c03a                	sw	a4,0(sp)
  if ((uint8_t)(GPADC_DIG->GPADC_INT_CTRL & ADC_FLAG) != (uint8_t)RESET)
10000850:	06068693          	addi	a3,a3,96 # 40040060 <__StackTop+0x2003c060>
    while(gpadc_get_status(GPADC_FLAG_SAMP) == 0 && CUR_TIME_TICK_US() - cur_tick < 2000);
10000854:	7cf00613          	li	a2,1999
  if ((uint8_t)(GPADC_DIG->GPADC_INT_CTRL & ADC_FLAG) != (uint8_t)RESET)
10000858:	4698                	lw	a4,8(a3)
1000085a:	8b09                	andi	a4,a4,2
1000085c:	e711                	bnez	a4,10000868 <gpadc_WaitWorkDone+0x2a>
    while(gpadc_get_status(GPADC_FLAG_SAMP) == 0 && CUR_TIME_TICK_US() - cur_tick < 2000);
1000085e:	4398                	lw	a4,0(a5)
10000860:	4582                	lw	a1,0(sp)
10000862:	8f0d                	sub	a4,a4,a1
10000864:	fee67ae3          	bgeu	a2,a4,10000858 <gpadc_WaitWorkDone+0x1a>
}
10000868:	0111                	addi	sp,sp,4
1000086a:	8082                	ret

1000086c <gpadc_InternalSearchBATVoltageOffset>:
}

static int16_t gpadc_InternalSearchBATVoltageOffset(uint16_t vbat)
{
    int16_t offset;
    if(vbat < 1900){
1000086c:	76b00793          	li	a5,1899
10000870:	04a7f863          	bgeu	a5,a0,100008c0 <gpadc_InternalSearchBATVoltageOffset+0x54>
        offset = gpadc_batvoltoffset[0];
    }
    else if(vbat > 3250){
10000874:	6705                	lui	a4,0x1
10000876:	cb270713          	addi	a4,a4,-846 # cb2 <__STACK_SIZE+0x8b2>
        offset = gpadc_batvoltoffset[14];
1000087a:	57f5                	li	a5,-3
    else if(vbat > 3250){
1000087c:	02a76963          	bltu	a4,a0,100008ae <gpadc_InternalSearchBATVoltageOffset+0x42>
    }
    else{
        int i = (vbat-1900)/100;
10000880:	06400793          	li	a5,100
10000884:	02f547b3          	div	a5,a0,a5
        if((abs(gpadc_batvoltoffset[i+1] - gpadc_batvoltoffset[i])) < 5){
10000888:	10007737          	lui	a4,0x10007
1000088c:	80470713          	addi	a4,a4,-2044 # 10006804 <hold.8>
10000890:	4621                	li	a2,8
10000892:	973e                	add	a4,a4,a5
10000894:	01a70783          	lb	a5,26(a4)
10000898:	01970703          	lb	a4,25(a4)
1000089c:	40e786b3          	sub	a3,a5,a4
100008a0:	0691                	addi	a3,a3,4
100008a2:	00d66a63          	bltu	a2,a3,100008b6 <gpadc_InternalSearchBATVoltageOffset+0x4a>
            offset = (gpadc_batvoltoffset[i] + gpadc_batvoltoffset[i+1]) / 2;
100008a6:	97ba                	add	a5,a5,a4
100008a8:	4709                	li	a4,2
100008aa:	02e7c7b3          	div	a5,a5,a4
        }
        else{
            offset = gpadc_batvoltoffset[i] + ((vbat-1900) >> 3);
        }
    }
    vbat = vbat + offset;
100008ae:	953e                	add	a0,a0,a5
    return vbat;
}
100008b0:	0542                	slli	a0,a0,0x10
100008b2:	8541                	srai	a0,a0,0x10
100008b4:	8082                	ret
        int i = (vbat-1900)/100;
100008b6:	89450793          	addi	a5,a0,-1900
            offset = gpadc_batvoltoffset[i] + ((vbat-1900) >> 3);
100008ba:	878d                	srai	a5,a5,0x3
100008bc:	97ba                	add	a5,a5,a4
100008be:	bfc5                	j	100008ae <gpadc_InternalSearchBATVoltageOffset+0x42>
        offset = gpadc_batvoltoffset[0];
100008c0:	57dd                	li	a5,-9
100008c2:	b7f5                	j	100008ae <gpadc_InternalSearchBATVoltageOffset+0x42>

100008c4 <gpio_set_output>:
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
100008c4:	40010737          	lui	a4,0x40010
    for (int pin = 0; pin < GPIO_MAX; pin++)
100008c8:	4781                	li	a5,0
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
100008ca:	20070713          	addi	a4,a4,512 # 40010200 <__StackTop+0x2000c200>
    for (int pin = 0; pin < GPIO_MAX; pin++)
100008ce:	4661                	li	a2,24
		if(gpio_bits & PIN_TO_MASK(pin))
100008d0:	00f556b3          	srl	a3,a0,a5
100008d4:	8a85                	andi	a3,a3,1
100008d6:	c689                	beqz	a3,100008e0 <gpio_set_output+0x1c>
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
100008d8:	00e786b3          	add	a3,a5,a4
100008dc:	00068023          	sb	zero,0(a3)
    for (int pin = 0; pin < GPIO_MAX; pin++)
100008e0:	0785                	addi	a5,a5,1
100008e2:	fec797e3          	bne	a5,a2,100008d0 <gpio_set_output+0xc>
    GPIO_INOUT->GPIO_OE |= gpio_bits;
100008e6:	400107b7          	lui	a5,0x40010
100008ea:	5b98                	lw	a4,48(a5)
100008ec:	8f49                	or	a4,a4,a0
100008ee:	db98                	sw	a4,48(a5)
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | gpio_bits) : (GPIO_INOUT->GPIO_O & ~gpio_bits);
100008f0:	43b8                	lw	a4,64(a5)
100008f2:	c581                	beqz	a1,100008fa <gpio_set_output+0x36>
100008f4:	8d59                	or	a0,a0,a4
100008f6:	c3a8                	sw	a0,64(a5)
}
100008f8:	8082                	ret
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | gpio_bits) : (GPIO_INOUT->GPIO_O & ~gpio_bits);
100008fa:	fff54513          	not	a0,a0
100008fe:	8d79                	and	a0,a0,a4
10000900:	bfdd                	j	100008f6 <gpio_set_output+0x32>

10000902 <scl_output_low>:
static uint32_t      s_sda_mask;

/* -------- SCL 저수준 제어 (외부 풀업 없음) -------- */
static inline void scl_output_low(void)
{
    gpio_set_output(s_scl_mask,GPIO_LOW);
10000902:	200027b7          	lui	a5,0x20002
10000906:	0887a503          	lw	a0,136(a5) # 20002088 <s_scl_mask>
1000090a:	4581                	li	a1,0
1000090c:	bf65                	j	100008c4 <gpio_set_output>

1000090e <sda_output_low>:
}

/* -------- SDA 저수준 제어 (외부 풀업 없음) -------- */
static inline void sda_output_low(void)
{
	gpio_set_output(s_sda_mask,GPIO_LOW);
1000090e:	200027b7          	lui	a5,0x20002
10000912:	08c7a503          	lw	a0,140(a5) # 2000208c <s_sda_mask>
10000916:	4581                	li	a1,0
10000918:	b775                	j	100008c4 <gpio_set_output>

1000091a <timer_disable>:
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  &= ~ENABLE;
1000091a:	47d1                	li	a5,20
1000091c:	02f50533          	mul	a0,a0,a5
10000920:	410087b7          	lui	a5,0x41008
10000924:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
10000926:	953e                	add	a0,a0,a5
10000928:	411c                	lw	a5,0(a0)
1000092a:	9bf9                	andi	a5,a5,-2
1000092c:	c11c                	sw	a5,0(a0)
}
1000092e:	8082                	ret

10000930 <timer_param_init>:
{
10000930:	1151                	addi	sp,sp,-12
10000932:	c222                	sw	s0,4(sp)
10000934:	c026                	sw	s1,0(sp)
10000936:	842e                	mv	s0,a1
10000938:	84aa                	mv	s1,a0
1000093a:	c406                	sw	ra,8(sp)
	timer_disable(TIMERx);
1000093c:	3ff9                	jal	1000091a <timer_disable>
	uint16_t clk = *(volatile uint32_t*)(SYS_CTRL_BASE + 0x30) ;
1000093e:	400006b7          	lui	a3,0x40000
10000942:	5a98                	lw	a4,48(a3)
	clk &= ~(0x3 << (TIMERx * 2));
10000944:	00149613          	slli	a2,s1,0x1
10000948:	478d                	li	a5,3
1000094a:	00c797b3          	sll	a5,a5,a2
1000094e:	fff7c793          	not	a5,a5
10000952:	8ff9                	and	a5,a5,a4
	clk |= (timer_struct->timer_clk << (TIMERx * 2));
10000954:	00845703          	lhu	a4,8(s0)
10000958:	00c71733          	sll	a4,a4,a2
1000095c:	8fd9                	or	a5,a5,a4
1000095e:	07c2                	slli	a5,a5,0x10
10000960:	83c1                	srli	a5,a5,0x10
	*(volatile uint16_t*)(SYS_CTRL_BASE + 0x30) = clk;
10000962:	02f69823          	sh	a5,48(a3) # 40000030 <__StackTop+0x1fffc030>
	if(timer_struct->timer_clk == TIMER_CLK_SEL_PLL48M)
10000966:	00845703          	lhu	a4,8(s0)
1000096a:	4789                	li	a5,2
1000096c:	00f71a63          	bne	a4,a5,10000980 <timer_param_init+0x50>
		*(volatile uint8_t*)(0x42002000) |= 2;
10000970:	42002737          	lui	a4,0x42002
10000974:	00074783          	lbu	a5,0(a4) # 42002000 <__StackTop+0x21ffe000>
10000978:	0027e793          	ori	a5,a5,2
1000097c:	00f70023          	sb	a5,0(a4)
	uint32_t divide = *(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) ;
10000980:	40000637          	lui	a2,0x40000
10000984:	5a58                	lw	a4,52(a2)
	divide &= ~(0xf << (TIMERx * 4));
10000986:	00249693          	slli	a3,s1,0x2
1000098a:	47bd                	li	a5,15
1000098c:	00d797b3          	sll	a5,a5,a3
10000990:	fff7c793          	not	a5,a5
10000994:	8ff9                	and	a5,a5,a4
	divide |= (timer_struct->timer_clk_divide << (TIMERx * 4));
10000996:	4458                	lw	a4,12(s0)
10000998:	00d71733          	sll	a4,a4,a3
1000099c:	8fd9                	or	a5,a5,a4
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx)* 0x14) &= 0x05;
1000099e:	4751                	li	a4,20
100009a0:	02e48733          	mul	a4,s1,a4
	*(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) = divide;
100009a4:	da5c                	sw	a5,52(a2)
	tmpreg = timer_struct->timer_pwm_en | timer_struct->timer_pwm0n100_en | timer_struct->timer_mode;
100009a6:	00044583          	lbu	a1,0(s0)
100009aa:	00144603          	lbu	a2,1(s0)
100009ae:	00244783          	lbu	a5,2(s0)
100009b2:	8e4d                	or	a2,a2,a1
100009b4:	8e5d                	or	a2,a2,a5
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx)* 0x14) &= 0x05;
100009b6:	410087b7          	lui	a5,0x41008
100009ba:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
100009bc:	97ba                	add	a5,a5,a4
100009be:	4388                	lw	a0,0(a5)
100009c0:	8915                	andi	a0,a0,5
100009c2:	c388                	sw	a0,0(a5)
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx)* 0x14) |= tmpreg;
100009c4:	4388                	lw	a0,0(a5)
100009c6:	8e49                	or	a2,a2,a0
100009c8:	c390                	sw	a2,0(a5)
	*(volatile uint16_t*)(TIMER_BASE + 0x00 + (TIMERx)* 0x14) = timer_struct->timer_loadcount;
100009ca:	410087b7          	lui	a5,0x41008
100009ce:	973e                	add	a4,a4,a5
100009d0:	00445783          	lhu	a5,4(s0)
100009d4:	00f71023          	sh	a5,0(a4)
	if(timer_struct->timer_pwm_en == TIMER_PWM_ENABLE)
100009d8:	47a1                	li	a5,8
100009da:	00f59b63          	bne	a1,a5,100009f0 <timer_param_init+0xc0>
	*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (TIMERx) * 0x4) = timer_struct->timer_loadcount2;
100009de:	410087b7          	lui	a5,0x41008
100009e2:	0b078793          	addi	a5,a5,176 # 410080b0 <__StackTop+0x210040b0>
100009e6:	96be                	add	a3,a3,a5
100009e8:	00645783          	lhu	a5,6(s0)
100009ec:	00f69023          	sh	a5,0(a3)
}
100009f0:	40a2                	lw	ra,8(sp)
100009f2:	4412                	lw	s0,4(sp)
100009f4:	4482                	lw	s1,0(sp)
100009f6:	0131                	addi	sp,sp,12
100009f8:	8082                	ret

100009fa <print_string_to_buf>:

#if(LOG_ENABLE)

static void print_string_to_buf(uint8_t* uartSndBuf, uint8_t* uartSndBufUseLen, uint8_t* buf, int len)
{
	for(uint8_t i = 0; i < len; i ++)
100009fa:	4781                	li	a5,0
	{
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
100009fc:	0c700313          	li	t1,199
	for(uint8_t i = 0; i < len; i ++)
10000a00:	00d7c363          	blt	a5,a3,10000a06 <print_string_to_buf+0xc>
		}
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];

		*uartSndBufUseLen = *uartSndBufUseLen+1;
	}
}
10000a04:	8082                	ret
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
10000a06:	0005c703          	lbu	a4,0(a1)
10000a0a:	fee36de3          	bltu	t1,a4,10000a04 <print_string_to_buf+0xa>
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
10000a0e:	00f602b3          	add	t0,a2,a5
10000a12:	0002c283          	lbu	t0,0(t0)
10000a16:	972a                	add	a4,a4,a0
	for(uint8_t i = 0; i < len; i ++)
10000a18:	0785                	addi	a5,a5,1
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
10000a1a:	00570023          	sb	t0,0(a4)
		*uartSndBufUseLen = *uartSndBufUseLen+1;
10000a1e:	0005c703          	lbu	a4,0(a1)
	for(uint8_t i = 0; i < len; i ++)
10000a22:	0ff7f793          	zext.b	a5,a5
		*uartSndBufUseLen = *uartSndBufUseLen+1;
10000a26:	0705                	addi	a4,a4,1
10000a28:	00e58023          	sb	a4,0(a1)
	for(uint8_t i = 0; i < len; i ++)
10000a2c:	bfd1                	j	10000a00 <print_string_to_buf+0x6>

10000a2e <hal_clock_time_run>:

void hal_clock_time_run(void)
{
	static uint32_t pre_tick = 0;

	uint32_t cur_tick = REG_RD(0x42000104);// (SYS_CTRL->AON_RTC);
10000a2e:	420007b7          	lui	a5,0x42000
10000a32:	1047a683          	lw	a3,260(a5) # 42000104 <__StackTop+0x21ffc104>
	
	if(cur_tick >= pre_tick)
10000a36:	200027b7          	lui	a5,0x20002
10000a3a:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
10000a3e:	47d8                	lw	a4,12(a5)
10000a40:	3c07a583          	lw	a1,960(a5)
10000a44:	9736                	add	a4,a4,a3
10000a46:	8f0d                	sub	a4,a4,a1
		_u32_tick += (cur_tick - pre_tick);
		pre_tick = cur_tick;
	}
	else
	{
		_u32_tick += ( 0xFFFFFFFF- pre_tick + cur_tick);
10000a48:	fff70613          	addi	a2,a4,-1
	if(cur_tick >= pre_tick)
10000a4c:	00b6e363          	bltu	a3,a1,10000a52 <hal_clock_time_run+0x24>
		_u32_tick += (cur_tick - pre_tick);
10000a50:	863a                	mv	a2,a4
10000a52:	c7d0                	sw	a2,12(a5)
		pre_tick = cur_tick;
10000a54:	3cd7a023          	sw	a3,960(a5)
		pre_tick = cur_tick;
	}

}
10000a58:	8082                	ret

10000a5a <addr_blank.constprop.0>:
        ff += (m[i] == 0xFFU);
10000a5a:	20002537          	lui	a0,0x20002
    uint32_t ff = 0, zero = 0;
10000a5e:	4781                	li	a5,0
10000a60:	4601                	li	a2,0
    for (uint32_t i = 0; i < 6U; i++) {
10000a62:	4701                	li	a4,0
        ff += (m[i] == 0xFFU);
10000a64:	fbc50513          	addi	a0,a0,-68 # 20001fbc <lamp_addr>
    for (uint32_t i = 0; i < 6U; i++) {
10000a68:	4319                	li	t1,6
        ff += (m[i] == 0xFFU);
10000a6a:	00e506b3          	add	a3,a0,a4
10000a6e:	0006c683          	lbu	a3,0(a3)
    for (uint32_t i = 0; i < 6U; i++) {
10000a72:	0705                	addi	a4,a4,1
        ff += (m[i] == 0xFFU);
10000a74:	f0168593          	addi	a1,a3,-255
10000a78:	0015b593          	seqz	a1,a1
        zero += (m[i] == 0x00U);
10000a7c:	0016b693          	seqz	a3,a3
        ff += (m[i] == 0xFFU);
10000a80:	962e                	add	a2,a2,a1
        zero += (m[i] == 0x00U);
10000a82:	97b6                	add	a5,a5,a3
    for (uint32_t i = 0; i < 6U; i++) {
10000a84:	fe6713e3          	bne	a4,t1,10000a6a <addr_blank.constprop.0+0x10>
    return ff == 6U || zero == 6U;
10000a88:	4505                	li	a0,1
10000a8a:	00e60563          	beq	a2,a4,10000a94 <addr_blank.constprop.0+0x3a>
10000a8e:	17e9                	addi	a5,a5,-6
10000a90:	0017b513          	seqz	a0,a5
}
10000a94:	8082                	ret

10000a96 <clkcal_delayus.constprop.0>:
    ts = SYS_CTRL->AON_RTC;
10000a96:	40000737          	lui	a4,0x40000
10000a9a:	0b072783          	lw	a5,176(a4) # 400000b0 <__StackTop+0x1fffc0b0>
    td = ts + tl;
10000a9e:	0789                	addi	a5,a5,2
        tl = SYS_CTRL->AON_RTC;
10000aa0:	0b072683          	lw	a3,176(a4)
        if(tl >= td) break;
10000aa4:	fef6eee3          	bltu	a3,a5,10000aa0 <clkcal_delayus.constprop.0+0xa>
}
10000aa8:	8082                	ret

10000aaa <gpadc_get_sample>:
{
10000aaa:	fcc10113          	addi	sp,sp,-52
10000aae:	d622                	sw	s0,44(sp)
    gpadc_ctrl = GPADC_ANA->GPADC_CTRL;
10000ab0:	40040437          	lui	s0,0x40040
10000ab4:	00445783          	lhu	a5,4(s0) # 40040004 <__StackTop+0x2003c004>
{
10000ab8:	d806                	sw	ra,48(sp)
10000aba:	d426                	sw	s1,40(sp)
    gpadc_ctrl = GPADC_ANA->GPADC_CTRL;
10000abc:	07c2                	slli	a5,a5,0x10
10000abe:	83c1                	srli	a5,a5,0x10
10000ac0:	c43e                	sw	a5,8(sp)
    gpadc_clk_ctrl = GPADC_DIG->GPADC_CLK_CTRL;
10000ac2:	583c                	lw	a5,112(s0)
    GPADC_ANA->GPADC_CTRL_b.RG_GPADC_VIP_SEL = channel;
10000ac4:	893d                	andi	a0,a0,15
10000ac6:	200024b7          	lui	s1,0x20002
    gpadc_clk_ctrl = GPADC_DIG->GPADC_CLK_CTRL;
10000aca:	c83e                	sw	a5,16(sp)
    gpadc_action = GPADC_DIG->GPADC_ACTION;
10000acc:	503c                	lw	a5,96(s0)
10000ace:	cd448493          	addi	s1,s1,-812 # 20001cd4 <state>
10000ad2:	ca3e                	sw	a5,20(sp)
    gpadc_cmd = GPADC_ANA->GPADC_EN;
10000ad4:	00044783          	lbu	a5,0(s0)
10000ad8:	0ff7f793          	zext.b	a5,a5
10000adc:	c63e                	sw	a5,12(sp)
    GPADC_ANA->GPADC_CTRL_b.RG_GPADC_VIP_SEL = channel;
10000ade:	00445783          	lhu	a5,4(s0)
10000ae2:	9bc1                	andi	a5,a5,-16
10000ae4:	8fc9                	or	a5,a5,a0
10000ae6:	00f41223          	sh	a5,4(s0)
    DELAY_US(2);
10000aea:	3775                	jal	10000a96 <clkcal_delayus.constprop.0>
  GPADC_DIG->GPADC_INT_CTRL_BYTE[0] = ~ADC_FLAG;
10000aec:	57f1                	li	a5,-4
10000aee:	06f40423          	sb	a5,104(s0)
    DELAY_US(2);
10000af2:	3755                	jal	10000a96 <clkcal_delayus.constprop.0>
    GPADC_DIG->GPADC_CLK_CTRL = 0x30E;
10000af4:	30e00793          	li	a5,782
10000af8:	d83c                	sw	a5,112(s0)
    GPADC_DIG->GPADC_ACTION = 0x7002;
10000afa:	679d                	lui	a5,0x7
10000afc:	0789                	addi	a5,a5,2 # 7002 <__RAM_SIZE+0x3002>
10000afe:	d03c                	sw	a5,96(s0)
    GPADC_ANA->GPADC_EN = 0x0002;
10000b00:	4789                	li	a5,2
10000b02:	00f40023          	sb	a5,0(s0)
    GPADC_DIG->GPADC_ACTION |= (uint32_t)(ENABLE << 31);
10000b06:	503c                	lw	a5,96(s0)
10000b08:	80000737          	lui	a4,0x80000
10000b0c:	8fd9                	or	a5,a5,a4
10000b0e:	d03c                	sw	a5,96(s0)
    gpadc_WaitWorkDone();
10000b10:	333d                	jal	1000083e <gpadc_WaitWorkDone>
    return GPADC_DIG->GPADC_SAMP;
10000b12:	5468                	lw	a0,108(s0)
    vip_sel = ((GPADC_ANA->GPADC_CTRL) >>  0) & 0x0f;
10000b14:	00445783          	lhu	a5,4(s0)
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x3;
10000b18:	00445403          	lhu	s0,4(s0)
    if (vip_sel == GPADC_CHANNEL_P_BAT)
10000b1c:	4725                	li	a4,9
10000b1e:	8bbd                	andi	a5,a5,15
10000b20:	06e78f63          	beq	a5,a4,10000b9e <gpadc_get_sample+0xf4>
10000b24:	0442                	slli	s0,s0,0x10
10000b26:	8041                	srli	s0,s0,0x10
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x3;
10000b28:	8035                	srli	s0,s0,0xd
10000b2a:	880d                	andi	s0,s0,3
        for(int i=0; i<4; i++)
10000b2c:	c002                	sw	zero,0(sp)
    GPADC_DIG->GPADC_ACTION |= (uint32_t)(ENABLE << 31);
10000b2e:	400407b7          	lui	a5,0x40040
10000b32:	53b8                	lw	a4,96(a5)
10000b34:	800006b7          	lui	a3,0x80000
10000b38:	8f55                	or	a4,a4,a3
10000b3a:	d3b8                	sw	a4,96(a5)
            gpadc_WaitWorkDone();
10000b3c:	3309                	jal	1000083e <gpadc_WaitWorkDone>
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x03;
10000b3e:	40040637          	lui	a2,0x40040
    return GPADC_DIG->GPADC_SAMP;
10000b42:	400407b7          	lui	a5,0x40040
10000b46:	57f8                	lw	a4,108(a5)
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x03;
10000b48:	00465683          	lhu	a3,4(a2) # 40040004 <__StackTop+0x2003c004>
    vip_sel = ((GPADC_ANA->GPADC_CTRL) >>  0) & 0x0f;
10000b4c:	00465783          	lhu	a5,4(a2)
    samp = gpadc_GetConversionValue();
10000b50:	0742                	slli	a4,a4,0x10
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x03;
10000b52:	82b5                	srli	a3,a3,0xd
10000b54:	8bbd                	andi	a5,a5,15
10000b56:	c23e                	sw	a5,4(sp)
    if (vip_sel == GPADC_CHANNEL_P_BAT){
10000b58:	4612                	lw	a2,4(sp)
10000b5a:	47a5                	li	a5,9
    samp = gpadc_GetConversionValue();
10000b5c:	8341                	srli	a4,a4,0x10
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x03;
10000b5e:	8a8d                	andi	a3,a3,3
    if (vip_sel == GPADC_CHANNEL_P_BAT){
10000b60:	08f61963          	bne	a2,a5,10000bf2 <gpadc_get_sample+0x148>
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
10000b64:	3c44a503          	lw	a0,964(s1)
10000b68:	3c84a783          	lw	a5,968(s1)
10000b6c:	02a70533          	mul	a0,a4,a0
10000b70:	953e                	add	a0,a0,a5
10000b72:	6785                	lui	a5,0x1
10000b74:	02f54533          	div	a0,a0,a5
        volt = gpadc_InternalSearchBATVoltageOffset(volt);
10000b78:	0542                	slli	a0,a0,0x10
10000b7a:	8141                	srli	a0,a0,0x10
10000b7c:	39c5                	jal	1000086c <gpadc_InternalSearchBATVoltageOffset>
        return volt;
10000b7e:	01051793          	slli	a5,a0,0x10
    return (uint16_t)volt;
10000b82:	83c1                	srli	a5,a5,0x10
            volt = GPADC_GetConversionVoltage();
10000b84:	873e                	mv	a4,a5
            if(((div_sel == 0) && (volt >= GPADC_DIV1_VALID_MIN) && (volt <= GPADC_DIV1_VALID_MAX)) ||
10000b86:	1e041963          	bnez	s0,10000d78 <gpadc_get_sample+0x2ce>
10000b8a:	08c00693          	li	a3,140
10000b8e:	02f6da63          	bge	a3,a5,10000bc2 <gpadc_get_sample+0x118>
            else if(volt <= GPADC_DIV2_VALID_MAX)   div_sel = 1;
10000b92:	6a400713          	li	a4,1700
10000b96:	4405                	li	s0,1
10000b98:	20f75c63          	bge	a4,a5,10000db0 <gpadc_get_sample+0x306>
10000b9c:	aacd                	j	10000d8e <gpadc_get_sample+0x2e4>
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
10000b9e:	3c44a783          	lw	a5,964(s1)
    samp = gpadc_GetConversionValue();
10000ba2:	0542                	slli	a0,a0,0x10
10000ba4:	8141                	srli	a0,a0,0x10
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
10000ba6:	02f50533          	mul	a0,a0,a5
10000baa:	3c84a783          	lw	a5,968(s1)
10000bae:	953e                	add	a0,a0,a5
10000bb0:	6785                	lui	a5,0x1
10000bb2:	02f54533          	div	a0,a0,a5
        volt = gpadc_InternalSearchBATVoltageOffset(volt);
10000bb6:	0542                	slli	a0,a0,0x10
10000bb8:	8141                	srli	a0,a0,0x10
10000bba:	394d                	jal	1000086c <gpadc_InternalSearchBATVoltageOffset>
10000bbc:	872a                	mv	a4,a0
        g_gpadc_vbat = volt;
10000bbe:	3ca49623          	sh	a0,972(s1)
    GPADC_ANA->GPADC_CTRL = gpadc_ctrl;
10000bc2:	46a2                	lw	a3,8(sp)
10000bc4:	400407b7          	lui	a5,0x40040
    if(volt < 0) volt = 0;
10000bc8:	fff74513          	not	a0,a4
    GPADC_ANA->GPADC_CTRL = gpadc_ctrl;
10000bcc:	00d79223          	sh	a3,4(a5) # 40040004 <__StackTop+0x2003c004>
    GPADC_DIG->GPADC_CLK_CTRL = gpadc_clk_ctrl;
10000bd0:	46c2                	lw	a3,16(sp)
}
10000bd2:	50c2                	lw	ra,48(sp)
10000bd4:	5432                	lw	s0,44(sp)
    GPADC_DIG->GPADC_CLK_CTRL = gpadc_clk_ctrl;
10000bd6:	dbb4                	sw	a3,112(a5)
    GPADC_DIG->GPADC_ACTION = gpadc_action;
10000bd8:	46d2                	lw	a3,20(sp)
    if(volt < 0) volt = 0;
10000bda:	857d                	srai	a0,a0,0x1f
10000bdc:	8d79                	and	a0,a0,a4
    GPADC_DIG->GPADC_ACTION = gpadc_action;
10000bde:	d3b4                	sw	a3,96(a5)
    GPADC_ANA->GPADC_EN = gpadc_cmd;
10000be0:	46b2                	lw	a3,12(sp)
    return volt;
10000be2:	0542                	slli	a0,a0,0x10
}
10000be4:	54a2                	lw	s1,40(sp)
    GPADC_ANA->GPADC_EN = gpadc_cmd;
10000be6:	00d78023          	sb	a3,0(a5)
    return volt;
10000bea:	8141                	srli	a0,a0,0x10
}
10000bec:	03410113          	addi	sp,sp,52
10000bf0:	8082                	ret
        if(div_sel == 0){
10000bf2:	10069563          	bnez	a3,10000cfc <gpadc_get_sample+0x252>
            a = g_gpadc_div1_a;
10000bf6:	3d04a603          	lw	a2,976(s1)
            b = g_gpadc_div1_b;
10000bfa:	3d44a783          	lw	a5,980(s1)
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
10000bfe:	02c70733          	mul	a4,a4,a2
    if (g_gpadc_vbat < 1900){
10000c02:	3cc4d583          	lhu	a1,972(s1)
10000c06:	6305                	lui	t1,0x1
10000c08:	10007537          	lui	a0,0x10007
10000c0c:	d1530313          	addi	t1,t1,-747 # d15 <__STACK_SIZE+0x915>
10000c10:	80450513          	addi	a0,a0,-2044 # 10006804 <hold.8>
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
10000c14:	973e                	add	a4,a4,a5
10000c16:	6785                	lui	a5,0x1
10000c18:	02f74733          	div	a4,a4,a5
    uint16_t div_max[] = {200, 1700, 2600, 3300};
10000c1c:	06a407b7          	lui	a5,0x6a40
10000c20:	0c878793          	addi	a5,a5,200 # 6a400c8 <__ROM_SIZE+0x6a000c8>
10000c24:	cc3e                	sw	a5,24(sp)
10000c26:	0ce417b7          	lui	a5,0xce41
10000c2a:	a2878793          	addi	a5,a5,-1496 # ce40a28 <__ROM_SIZE+0xce00a28>
10000c2e:	ce3e                	sw	a5,28(sp)
    uint16_t div_min[] = {0,   120,  1600, 2500};
10000c30:	007807b7          	lui	a5,0x780
10000c34:	d03e                	sw	a5,32(sp)
10000c36:	09c407b7          	lui	a5,0x9c40
10000c3a:	64078793          	addi	a5,a5,1600 # 9c40640 <__ROM_SIZE+0x9c00640>
10000c3e:	d23e                	sw	a5,36(sp)
    if (g_gpadc_vbat < 1900){
10000c40:	76b00793          	li	a5,1899
        volt = gpadc_InternalSearchVoltageOffset(volt, div_sel);
10000c44:	0742                	slli	a4,a4,0x10
10000c46:	8341                	srli	a4,a4,0x10
    if (g_gpadc_vbat < 1900){
10000c48:	1ab7ff63          	bgeu	a5,a1,10000e06 <gpadc_get_sample+0x35c>
    else if (1900 <= g_gpadc_vbat && g_gpadc_vbat < 3300){
10000c4c:	89458793          	addi	a5,a1,-1900
10000c50:	07c2                	slli	a5,a5,0x10
10000c52:	83c1                	srli	a5,a5,0x10
10000c54:	57700613          	li	a2,1399
10000c58:	1af66d63          	bltu	a2,a5,10000e12 <gpadc_get_sample+0x368>
        vbat_column = (g_gpadc_vbat - 1900)/100;
10000c5c:	06400613          	li	a2,100
10000c60:	02c5c633          	div	a2,a1,a2
        voltage_line = 33;
10000c64:	02100793          	li	a5,33
        vbat_column = (g_gpadc_vbat - 1900)/100;
10000c68:	1635                	addi	a2,a2,-19
10000c6a:	0642                	slli	a2,a2,0x10
10000c6c:	8241                	srli	a2,a2,0x10
    if(voltage < 3350){
10000c6e:	04e36763          	bltu	t1,a4,10000cbc <gpadc_get_sample+0x212>
        voltage_line = ((voltage + 50) / 100)-1;
10000c72:	06400313          	li	t1,100
10000c76:	03270793          	addi	a5,a4,50 # 80000032 <__StackTop+0x5fffc032>
10000c7a:	0267c7b3          	div	a5,a5,t1
        if((voltage+50) > div_max[div_sel]){
10000c7e:	00169313          	slli	t1,a3,0x1
10000c82:	01810293          	addi	t0,sp,24
10000c86:	01030393          	addi	t2,t1,16
10000c8a:	9396                	add	t2,t2,t0
10000c8c:	ff03d383          	lhu	t2,-16(t2)
10000c90:	03170293          	addi	t0,a4,49
        voltage_line = ((voltage + 50) / 100)-1;
10000c94:	07c2                	slli	a5,a5,0x10
10000c96:	83c1                	srli	a5,a5,0x10
        if((voltage+50) > div_max[div_sel]){
10000c98:	0872d763          	bge	t0,t2,10000d26 <gpadc_get_sample+0x27c>
        voltage_line = ((voltage + 50) / 100)-1;
10000c9c:	17fd                	addi	a5,a5,-1
        if((voltage-50) < div_min[div_sel]){
10000c9e:	0341                	addi	t1,t1,16
10000ca0:	01810393          	addi	t2,sp,24
10000ca4:	931e                	add	t1,t1,t2
10000ca6:	ff835303          	lhu	t1,-8(t1)
            voltage_line -= 1;
10000caa:	07c2                	slli	a5,a5,0x10
        if((voltage-50) < div_min[div_sel]){
10000cac:	fcf70293          	addi	t0,a4,-49
            voltage_line -= 1;
10000cb0:	83c1                	srli	a5,a5,0x10
        if((voltage-50) < div_min[div_sel]){
10000cb2:	00534563          	blt	t1,t0,10000cbc <gpadc_get_sample+0x212>
            voltage_line += 1;
10000cb6:	0785                	addi	a5,a5,1
10000cb8:	07c2                	slli	a5,a5,0x10
10000cba:	83c1                	srli	a5,a5,0x10
    if (g_gpadc_vbat <= 1900){
10000cbc:	76c00313          	li	t1,1900
10000cc0:	06b36563          	bltu	t1,a1,10000d2a <gpadc_get_sample+0x280>
        offset = gpadc_voltoffset[voltage_line][0];
10000cc4:	463d                	li	a2,15
10000cc6:	02c787b3          	mul	a5,a5,a2
10000cca:	97aa                	add	a5,a5,a0
10000ccc:	03c78783          	lb	a5,60(a5)
    voltage = voltage + offset;
10000cd0:	97ba                	add	a5,a5,a4
        volt = gpadc_InternalSearchVoltageOffset(volt, div_sel);
10000cd2:	07c2                	slli	a5,a5,0x10
10000cd4:	87c1                	srai	a5,a5,0x10
        if ((div_sel != 0) && (vip_sel == GPADC_CHANNEL_GPIO15)){
10000cd6:	ce89                	beqz	a3,10000cf0 <gpadc_get_sample+0x246>
10000cd8:	4692                	lw	a3,4(sp)
10000cda:	4711                	li	a4,4
10000cdc:	00e69a63          	bne	a3,a4,10000cf0 <gpadc_get_sample+0x246>
            volt = volt*1000/995;
10000ce0:	3e800713          	li	a4,1000
10000ce4:	02e787b3          	mul	a5,a5,a4
10000ce8:	3e300713          	li	a4,995
10000cec:	02e7c7b3          	div	a5,a5,a4
    if(volt < 0) volt = 0;
10000cf0:	fff7c713          	not	a4,a5
10000cf4:	877d                	srai	a4,a4,0x1f
10000cf6:	8ff9                	and	a5,a5,a4
    return (uint16_t)volt;
10000cf8:	07c2                	slli	a5,a5,0x10
10000cfa:	b561                	j	10000b82 <gpadc_get_sample+0xd8>
        } else if(div_sel == 1){
10000cfc:	4785                	li	a5,1
10000cfe:	00f69763          	bne	a3,a5,10000d0c <gpadc_get_sample+0x262>
            a = g_gpadc_div2_a;
10000d02:	3d84a603          	lw	a2,984(s1)
            b = g_gpadc_div2_b;
10000d06:	3dc4a783          	lw	a5,988(s1)
10000d0a:	bdd5                	j	10000bfe <gpadc_get_sample+0x154>
        } else if(div_sel == 2){
10000d0c:	4789                	li	a5,2
10000d0e:	00f69763          	bne	a3,a5,10000d1c <gpadc_get_sample+0x272>
            a = g_gpadc_div3_a;
10000d12:	3e04a603          	lw	a2,992(s1)
            b = g_gpadc_div3_b;
10000d16:	3e44a783          	lw	a5,996(s1)
10000d1a:	b5d5                	j	10000bfe <gpadc_get_sample+0x154>
            a = g_gpadc_div4_a;
10000d1c:	3e84a603          	lw	a2,1000(s1)
            b = g_gpadc_div4_b;
10000d20:	3ec4a783          	lw	a5,1004(s1)
10000d24:	bde9                	j	10000bfe <gpadc_get_sample+0x154>
            voltage_line -= 1;
10000d26:	17f9                	addi	a5,a5,-2
10000d28:	bf9d                	j	10000c9e <gpadc_get_sample+0x1f4>
    else if (g_gpadc_vbat >= 3250){
10000d2a:	6305                	lui	t1,0x1
10000d2c:	cb130313          	addi	t1,t1,-847 # cb1 <__STACK_SIZE+0x8b1>
10000d30:	00b37963          	bgeu	t1,a1,10000d42 <gpadc_get_sample+0x298>
        offset = gpadc_voltoffset[voltage_line][14];
10000d34:	463d                	li	a2,15
10000d36:	02c787b3          	mul	a5,a5,a2
10000d3a:	97aa                	add	a5,a5,a0
10000d3c:	04a78783          	lb	a5,74(a5)
10000d40:	bf41                	j	10000cd0 <gpadc_get_sample+0x226>
        if ((abs(gpadc_voltoffset[voltage_line][vbat_column] - gpadc_voltoffset[voltage_line][vbat_column+1])) <= 4){
10000d42:	433d                	li	t1,15
10000d44:	02678333          	mul	t1,a5,t1
10000d48:	932a                	add	t1,t1,a0
10000d4a:	9332                	add	t1,t1,a2
10000d4c:	03c30603          	lb	a2,60(t1)
10000d50:	03d30783          	lb	a5,61(t1)
10000d54:	4321                	li	t1,8
10000d56:	40f60533          	sub	a0,a2,a5
10000d5a:	0511                	addi	a0,a0,4
10000d5c:	00a36763          	bltu	t1,a0,10000d6a <gpadc_get_sample+0x2c0>
            offset = (gpadc_voltoffset[voltage_line][vbat_column] + gpadc_voltoffset[voltage_line][vbat_column+1]) / 2;
10000d60:	97b2                	add	a5,a5,a2
10000d62:	4609                	li	a2,2
10000d64:	02c7c7b3          	div	a5,a5,a2
10000d68:	b7a5                	j	10000cd0 <gpadc_get_sample+0x226>
            offset = gpadc_voltoffset[voltage_line][vbat_column] + (remainder >> 4);
10000d6a:	06400793          	li	a5,100
10000d6e:	02f5f7b3          	remu	a5,a1,a5
10000d72:	8391                	srli	a5,a5,0x4
10000d74:	97b2                	add	a5,a5,a2
10000d76:	bfa9                	j	10000cd0 <gpadc_get_sample+0x226>
            if(((div_sel == 0) && (volt >= GPADC_DIV1_VALID_MIN) && (volt <= GPADC_DIV1_VALID_MAX)) ||
10000d78:	4685                	li	a3,1
10000d7a:	06d41a63          	bne	s0,a3,10000dee <gpadc_get_sample+0x344>
                ((div_sel == 1) && (volt >= GPADC_DIV2_VALID_MIN) && (volt <= GPADC_DIV2_VALID_MAX)) ||
10000d7e:	07700693          	li	a3,119
10000d82:	06f6d263          	bge	a3,a5,10000de6 <gpadc_get_sample+0x33c>
10000d86:	6a400693          	li	a3,1700
10000d8a:	e2f6dce3          	bge	a3,a5,10000bc2 <gpadc_get_sample+0x118>
            else if(volt <= GPADC_DIV3_VALID_MAX)   div_sel = 2;
10000d8e:	6405                	lui	s0,0x1
10000d90:	a2840413          	addi	s0,s0,-1496 # a28 <__STACK_SIZE+0x628>
            else                                    div_sel = 3;
10000d94:	00f42433          	slt	s0,s0,a5
10000d98:	0409                	addi	s0,s0,2
10000d9a:	a819                	j	10000db0 <gpadc_get_sample+0x306>
                ((div_sel == 2) && (volt >= GPADC_DIV3_VALID_MIN) && (volt <= GPADC_DIV3_VALID_MAX)) ||
10000d9c:	63f00693          	li	a3,1599
10000da0:	02f6dd63          	bge	a3,a5,10000dda <gpadc_get_sample+0x330>
10000da4:	6685                	lui	a3,0x1
10000da6:	a2868693          	addi	a3,a3,-1496 # a28 <__STACK_SIZE+0x628>
                ((div_sel == 3) && (volt >= GPADC_DIV4_VALID_MIN) && (volt <= GPADC_DIV4_VALID_MAX)))
10000daa:	e0f6dce3          	bge	a3,a5,10000bc2 <gpadc_get_sample+0x118>
            else                                    div_sel = 3;
10000dae:	440d                	li	s0,3
            int t = GPADC_ANA->GPADC_CTRL;
10000db0:	400406b7          	lui	a3,0x40040
10000db4:	0046d703          	lhu	a4,4(a3) # 40040004 <__StackTop+0x2003c004>
            t &= (~(3 << 13));
10000db8:	77e9                	lui	a5,0xffffa
10000dba:	17fd                	addi	a5,a5,-1 # ffff9fff <__StackTop+0xdfff5fff>
10000dbc:	8f7d                	and	a4,a4,a5
            t |= (div_sel << 13);
10000dbe:	00d41793          	slli	a5,s0,0xd
            GPADC_ANA->GPADC_CTRL = t;
10000dc2:	8fd9                	or	a5,a5,a4
10000dc4:	00f69223          	sh	a5,4(a3)
            DELAY_US(2); // wait settle
10000dc8:	31f9                	jal	10000a96 <clkcal_delayus.constprop.0>
            if(i == 3) volt =0;//return 0xffff; // error value
10000dca:	4702                	lw	a4,0(sp)
10000dcc:	478d                	li	a5,3
10000dce:	00f70e63          	beq	a4,a5,10000dea <gpadc_get_sample+0x340>
        for(int i=0; i<4; i++)
10000dd2:	00170793          	addi	a5,a4,1
10000dd6:	c03e                	sw	a5,0(sp)
10000dd8:	bb99                	j	10000b2e <gpadc_get_sample+0x84>
            if(volt <= GPADC_DIV1_VALID_MAX)        div_sel = 0;
10000dda:	08c00713          	li	a4,140
10000dde:	4401                	li	s0,0
10000de0:	fcf758e3          	bge	a4,a5,10000db0 <gpadc_get_sample+0x306>
10000de4:	b37d                	j	10000b92 <gpadc_get_sample+0xe8>
10000de6:	4401                	li	s0,0
10000de8:	b7e1                	j	10000db0 <gpadc_get_sample+0x306>
            if(i == 3) volt =0;//return 0xffff; // error value
10000dea:	4701                	li	a4,0
10000dec:	bbd9                	j	10000bc2 <gpadc_get_sample+0x118>
                ((div_sel == 1) && (volt >= GPADC_DIV2_VALID_MIN) && (volt <= GPADC_DIV2_VALID_MAX)) ||
10000dee:	4689                	li	a3,2
10000df0:	fad406e3          	beq	s0,a3,10000d9c <gpadc_get_sample+0x2f2>
                ((div_sel == 3) && (volt >= GPADC_DIV4_VALID_MIN) && (volt <= GPADC_DIV4_VALID_MAX)))
10000df4:	6685                	lui	a3,0x1
10000df6:	9c368693          	addi	a3,a3,-1597 # 9c3 <__STACK_SIZE+0x5c3>
10000dfa:	fef6d0e3          	bge	a3,a5,10000dda <gpadc_get_sample+0x330>
10000dfe:	6685                	lui	a3,0x1
10000e00:	fa068693          	addi	a3,a3,-96 # fa0 <__STACK_SIZE+0xba0>
10000e04:	b75d                	j	10000daa <gpadc_get_sample+0x300>
        voltage_line = 33;
10000e06:	02100793          	li	a5,33
    if(voltage < 3350){
10000e0a:	eae36de3          	bltu	t1,a4,10000cc4 <gpadc_get_sample+0x21a>
        vbat_column = 0;
10000e0e:	4601                	li	a2,0
10000e10:	b58d                	j	10000c72 <gpadc_get_sample+0x1c8>
        voltage_line = 33;
10000e12:	02100793          	li	a5,33
    if(voltage < 3350){
10000e16:	f0e36fe3          	bltu	t1,a4,10000d34 <gpadc_get_sample+0x28a>
        vbat_column = 14;
10000e1a:	4639                	li	a2,14
10000e1c:	bd99                	j	10000c72 <gpadc_get_sample+0x1c8>

10000e1e <csi_vic_set_prio.constprop.0>:
  \param [in]      IRQn  Interrupt number.
  \param [in]  priority  Priority to set.
 */
__STATIC_INLINE void csi_vic_set_prio(int32_t IRQn, uint32_t priority)
{
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
10000e1e:	e0800737          	lui	a4,0xe0800
10000e22:	435c                	lw	a5,4(a4)
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000e24:	46a1                	li	a3,8
10000e26:	050a                	slli	a0,a0,0x2
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
10000e28:	83d5                	srli	a5,a5,0x15
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000e2a:	8bbd                	andi	a5,a5,15
10000e2c:	8e9d                	sub	a3,a3,a5
10000e2e:	953a                	add	a0,a0,a4

    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10000e30:	6785                	lui	a5,0x1
10000e32:	953e                	add	a0,a0,a5
10000e34:	00354783          	lbu	a5,3(a0)
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000e38:	0ff00713          	li	a4,255
10000e3c:	00d71733          	sll	a4,a4,a3
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10000e40:	fff74713          	not	a4,a4
10000e44:	8ff9                	and	a5,a5,a4
10000e46:	470d                	li	a4,3
10000e48:	00d71733          	sll	a4,a4,a3
10000e4c:	8fd9                	or	a5,a5,a4
10000e4e:	0ff7f793          	zext.b	a5,a5
10000e52:	00f501a3          	sb	a5,3(a0)
}
10000e56:	8082                	ret

10000e58 <gpio_set_input.constprop.0>:
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10000e58:	40010737          	lui	a4,0x40010
 * @see ENUM_GPIO_MODE for available input modes
 */
void gpio_set_input(uint32_t gpio_bits,ENUM_GPIO_MODE mode)
{
	uint32_t cfg_val = (mode&0xE0)| 0x0;
    for (int i = 0; i < GPIO_MAX; i++)
10000e5c:	4781                	li	a5,0
    {
		if(gpio_bits&(0x1<<i))
10000e5e:	4585                	li	a1,1
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10000e60:	20070713          	addi	a4,a4,512 # 40010200 <__StackTop+0x2000c200>
10000e64:	02000313          	li	t1,32
    for (int i = 0; i < GPIO_MAX; i++)
10000e68:	4661                	li	a2,24
		if(gpio_bits&(0x1<<i))
10000e6a:	00f596b3          	sll	a3,a1,a5
10000e6e:	8ee9                	and	a3,a3,a0
10000e70:	c689                	beqz	a3,10000e7a <gpio_set_input.constprop.0+0x22>
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10000e72:	00e786b3          	add	a3,a5,a4
10000e76:	00668023          	sb	t1,0(a3)
    for (int i = 0; i < GPIO_MAX; i++)
10000e7a:	0785                	addi	a5,a5,1 # 1001 <__STACK_SIZE+0xc01>
10000e7c:	fec797e3          	bne	a5,a2,10000e6a <gpio_set_input.constprop.0+0x12>

        gpio_set_func(i, cfg_val);
    }

	GPIO_INOUT->GPIO_OE &=~gpio_bits;
10000e80:	400107b7          	lui	a5,0x40010
10000e84:	5b98                	lw	a4,48(a5)
10000e86:	fff54513          	not	a0,a0
10000e8a:	8d79                	and	a0,a0,a4
10000e8c:	db88                	sw	a0,48(a5)
}
10000e8e:	8082                	ret

10000e90 <scl_release_high>:
    gpio_set_input(s_scl_mask, GPIO_MODE_IN_PULL_UP);
10000e90:	200027b7          	lui	a5,0x20002
10000e94:	0887a503          	lw	a0,136(a5) # 20002088 <s_scl_mask>
10000e98:	b7c1                	j	10000e58 <gpio_set_input.constprop.0>

10000e9a <sda_release_high>:
}

static inline void sda_release_high(void)
{
    gpio_set_input(s_sda_mask, GPIO_MODE_IN_PULL_UP);
10000e9a:	200027b7          	lui	a5,0x20002
10000e9e:	08c7a503          	lw	a0,140(a5) # 2000208c <s_sda_mask>
10000ea2:	bf5d                	j	10000e58 <gpio_set_input.constprop.0>

10000ea4 <uart_send.constprop.0>:
            return;
        }
    }
    UARTx->THR = c;
}
void uart_send(UART_Sel_e uartx, void * pdata, uint32_t len)
10000ea4:	95aa                	add	a1,a1,a0
    uint8_t  *ptmp = pdata;
    uint32_t pos = 0;

    while (pos < len)
    {
        while (!(UARTx->LSR& LSR_TRANS_EMPTY));
10000ea6:	41001737          	lui	a4,0x41001
    while (pos < len)
10000eaa:	00b51363          	bne	a0,a1,10000eb0 <uart_send.constprop.0+0xc>

        UARTx->THR = ptmp[pos++];
    }
}
10000eae:	8082                	ret
        while (!(UARTx->LSR& LSR_TRANS_EMPTY));
10000eb0:	01475783          	lhu	a5,20(a4) # 41001014 <__StackTop+0x20ffd014>
10000eb4:	0207f793          	andi	a5,a5,32
10000eb8:	dfe5                	beqz	a5,10000eb0 <uart_send.constprop.0+0xc>
        UARTx->THR = ptmp[pos++];
10000eba:	00054783          	lbu	a5,0(a0)
10000ebe:	0505                	addi	a0,a0,1
10000ec0:	00f71023          	sh	a5,0(a4)
10000ec4:	b7dd                	j	10000eaa <uart_send.constprop.0+0x6>

10000ec6 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>:
    if(cali_hi != 0xffffffff || cali_lo != 0xffffffff){
10000ec6:	00d67733          	and	a4,a2,a3
10000eca:	57fd                	li	a5,-1
10000ecc:	02f70e63          	beq	a4,a5,10000f08 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0+0x42>
        volt_lo = ((cali_lo >>  0) & 0xfff)*GPADC_FIX_COEF;
10000ed0:	6785                	lui	a5,0x1
10000ed2:	17fd                	addi	a5,a5,-1 # fff <__STACK_SIZE+0xbff>
        samp_lo = ((cali_lo >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_lo;
10000ed4:	4106d713          	srai	a4,a3,0x10
        volt_lo = ((cali_lo >>  0) & 0xfff)*GPADC_FIX_COEF;
10000ed8:	8efd                	and	a3,a3,a5
        volt_hi = ((cali_hi >>  0) & 0xfff)*GPADC_FIX_COEF;
10000eda:	8ff1                	and	a5,a5,a2
        samp_hi = ((cali_hi >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_hi;
10000edc:	8641                	srai	a2,a2,0x10
        samp_lo = ((cali_lo >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_lo;
10000ede:	3ff77713          	andi	a4,a4,1023
        samp_hi = ((cali_hi >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_hi;
10000ee2:	3ff67613          	andi	a2,a2,1023
        samp_lo = ((cali_lo >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_lo;
10000ee6:	0722                	slli	a4,a4,0x8
        *a = (volt_hi - volt_lo)*GPADC_CALI_ZOOM/(samp_hi - samp_lo);
10000ee8:	8f95                	sub	a5,a5,a3
        samp_hi = ((cali_hi >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_hi;
10000eea:	0622                	slli	a2,a2,0x8
        *a = (volt_hi - volt_lo)*GPADC_CALI_ZOOM/(samp_hi - samp_lo);
10000eec:	8e19                	sub	a2,a2,a4
10000eee:	07d2                	slli	a5,a5,0x14
10000ef0:	02c7c7b3          	div	a5,a5,a2
        *b = (volt_lo*GPADC_CALI_ZOOM - samp_lo*(*a))/GPADC_FIX_COEF;
10000ef4:	06d2                	slli	a3,a3,0x14
10000ef6:	02f70733          	mul	a4,a4,a5
        *a = (volt_hi - volt_lo)*GPADC_CALI_ZOOM/(samp_hi - samp_lo);
10000efa:	c11c                	sw	a5,0(a0)
        *b = (volt_lo*GPADC_CALI_ZOOM - samp_lo*(*a))/GPADC_FIX_COEF;
10000efc:	10000793          	li	a5,256
10000f00:	8e99                	sub	a3,a3,a4
10000f02:	02f6c6b3          	div	a3,a3,a5
10000f06:	c194                	sw	a3,0(a1)
}
10000f08:	8082                	ret

10000f0a <seq_apply.isra.0>:
static void seq_apply(const seq_step_t *s)
10000f0a:	1161                	addi	sp,sp,-8
    uint32_t d = (s->duty == D_ON) ? lit_duty(cfg.on_pct) : s->duty;
10000f0c:	67c1                	lui	a5,0x10
static void seq_apply(const seq_step_t *s)
10000f0e:	c022                	sw	s0,0(sp)
10000f10:	c206                	sw	ra,4(sp)
10000f12:	20002437          	lui	s0,0x20002
    uint32_t d = (s->duty == D_ON) ? lit_duty(cfg.on_pct) : s->duty;
10000f16:	17fd                	addi	a5,a5,-1 # ffff <driver_flash.c.bd69ea04+0xa6>
10000f18:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
10000f1c:	00f51b63          	bne	a0,a5,10000f32 <seq_apply.isra.0+0x28>
10000f20:	01e44783          	lbu	a5,30(s0)
static uint32_t lit_duty(uint8_t pct) { return pct ? (uint32_t)pct * (LIGHT_FULL / 100U) - 1U : 0U; }
10000f24:	4501                	li	a0,0
10000f26:	c791                	beqz	a5,10000f32 <seq_apply.isra.0+0x28>
10000f28:	4779                	li	a4,30
10000f2a:	02e787b3          	mul	a5,a5,a4
10000f2e:	fff78513          	addi	a0,a5,-1
    if (s->fade) duty_to(d);
10000f32:	c991                	beqz	a1,10000f46 <seq_apply.isra.0+0x3c>
10000f34:	ff8ff0ef          	jal	1000072c <duty_to>
    seq_t = NOW();
10000f38:	445c                	lw	a5,12(s0)
}
10000f3a:	4092                	lw	ra,4(sp)
    seq_t = NOW();
10000f3c:	3ef42823          	sw	a5,1008(s0)
}
10000f40:	4402                	lw	s0,0(sp)
10000f42:	0121                	addi	sp,sp,8
10000f44:	8082                	ret
    else         duty_now(d);
10000f46:	fc6ff0ef          	jal	1000070c <duty_now>
10000f4a:	b7fd                	j	10000f38 <seq_apply.isra.0+0x2e>

10000f4c <lamp_seq_start>:
{
10000f4c:	1141                	addi	sp,sp,-16
    seq_kind = kind;
10000f4e:	200027b7          	lui	a5,0x20002
{
10000f52:	c422                	sw	s0,8(sp)
10000f54:	c226                	sw	s1,4(sp)
    seq_kind = kind;
10000f56:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
{
10000f5a:	c606                	sw	ra,12(sp)
    seq_kind = kind;
10000f5c:	df88                	sw	a0,56(a5)
10000f5e:	c02a                	sw	a0,0(sp)
    set_state(LAMP_SEQ);
10000f60:	4511                	li	a0,4
    seq_step = first_step;
10000f62:	3eb78a23          	sb	a1,1012(a5)
{
10000f66:	842e                	mv	s0,a1
    set_state(LAMP_SEQ);
10000f68:	94cff0ef          	jal	100000b4 <set_state>
    if (kind == SEQ_BOOT && first_step == 0) duty_now(LIGHT_FULL * 10 / 100);
10000f6c:	4702                	lw	a4,0(sp)
10000f6e:	100074b7          	lui	s1,0x10007
10000f72:	80448493          	addi	s1,s1,-2044 # 10006804 <hold.8>
10000f76:	4685                	li	a3,1
10000f78:	24448793          	addi	a5,s1,580
10000f7c:	00d71563          	bne	a4,a3,10000f86 <lamp_seq_start+0x3a>
10000f80:	c005                	beqz	s0,10000fa0 <lamp_seq_start+0x54>
    if (seq_kind == SEQ_BOOT) { *len = sizeof(k_boot) / sizeof(k_boot[0]); return k_boot; }
10000f82:	22c48793          	addi	a5,s1,556
    seq_apply(&tab[first_step]);
10000f86:	40800433          	neg	s0,s0
10000f8a:	8819                	andi	s0,s0,6
10000f8c:	97a2                	add	a5,a5,s0
}
10000f8e:	4422                	lw	s0,8(sp)
10000f90:	40b2                	lw	ra,12(sp)
10000f92:	4492                	lw	s1,4(sp)
    seq_apply(&tab[first_step]);
10000f94:	0047c583          	lbu	a1,4(a5)
10000f98:	0007d503          	lhu	a0,0(a5)
}
10000f9c:	0141                	addi	sp,sp,16
    seq_apply(&tab[first_step]);
10000f9e:	b7b5                	j	10000f0a <seq_apply.isra.0>
    if (kind == SEQ_BOOT && first_step == 0) duty_now(LIGHT_FULL * 10 / 100);
10000fa0:	12c00513          	li	a0,300
10000fa4:	f68ff0ef          	jal	1000070c <duty_now>
    if (seq_kind == SEQ_BOOT) { *len = sizeof(k_boot) / sizeof(k_boot[0]); return k_boot; }
10000fa8:	bfe9                	j	10000f82 <lamp_seq_start+0x36>

10000faa <go_standby_after_motion>:
    if (cfg.lux_mv != 0 && dev_ls_status() == LIGHT_SENSOR_BRIGHT) {   /* 주간이면 대기 대신 주간 소등 */
10000faa:	200027b7          	lui	a5,0x20002
10000fae:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
10000fb2:	02c7d683          	lhu	a3,44(a5)
{
10000fb6:	1171                	addi	sp,sp,-4
10000fb8:	20000737          	lui	a4,0x20000
10000fbc:	c006                	sw	ra,0(sp)
10000fbe:	0c070713          	addi	a4,a4,192 # 200000c0 <floor_hold>
    if (cfg.lux_mv != 0 && dev_ls_status() == LIGHT_SENSOR_BRIGHT) {   /* 주간이면 대기 대신 주간 소등 */
10000fc2:	c295                	beqz	a3,10000fe6 <go_standby_after_motion+0x3c>
ls_status_t dev_ls_status(void) { return status; }
10000fc4:	5bd0                	lw	a2,52(a5)
10000fc6:	4685                	li	a3,1
10000fc8:	00d61f63          	bne	a2,a3,10000fe6 <go_standby_after_motion+0x3c>
{
    timer_disable(TIMER1);
    pause_req = 1;
}

void dev_radar_floor_speed(uint32_t n) { floor_hold = n; }
10000fcc:	02000793          	li	a5,32
    else     duty_to(0);
10000fd0:	4501                	li	a0,0
10000fd2:	c31c                	sw	a5,0(a4)
10000fd4:	f58ff0ef          	jal	1000072c <duty_to>
    set_state(LAMP_DAY);
10000fd8:	4519                	li	a0,6
    set_state(LAMP_STANDBY);
10000fda:	8daff0ef          	jal	100000b4 <set_state>
}
10000fde:	4082                	lw	ra,0(sp)
10000fe0:	0111                	addi	sp,sp,4
    blank_start();
10000fe2:	8f6ff06f          	j	100000d8 <blank_start>
static uint32_t standby_duty(void)    { return (uint32_t)cfg.standby_pct * (LIGHT_FULL / 100U); }
10000fe6:	01f7c503          	lbu	a0,31(a5)
    duty_to(standby_duty());
10000fea:	47f9                	li	a5,30
10000fec:	02000693          	li	a3,32
10000ff0:	02f50533          	mul	a0,a0,a5
10000ff4:	c314                	sw	a3,0(a4)
10000ff6:	f36ff0ef          	jal	1000072c <duty_to>
    set_state(LAMP_STANDBY);
10000ffa:	450d                	li	a0,3
10000ffc:	bff9                	j	10000fda <go_standby_after_motion+0x30>

10000ffe <lamp_apply_mode>:
    if (cfg.mode == MODE_MANUAL)   go_manual();
10000ffe:	200027b7          	lui	a5,0x20002
10001002:	cf07c783          	lbu	a5,-784(a5) # 20001cf0 <cfg>
10001006:	e399                	bnez	a5,1000100c <lamp_apply_mode+0xe>
10001008:	f60ff06f          	j	10000768 <go_manual>
    else if (cfg.mode == MODE_OFF) go_off();
1000100c:	4709                	li	a4,2
1000100e:	00e79463          	bne	a5,a4,10001016 <lamp_apply_mode+0x18>
10001012:	f9eff06f          	j	100007b0 <go_off>
    else                           go_standby_after_motion();
10001016:	bf51                	j	10000faa <go_standby_after_motion>

10001018 <lamp_restore>:
    if (cfg.mode == MODE_MANUAL) {
10001018:	200027b7          	lui	a5,0x20002
1000101c:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
10001020:	01c7c703          	lbu	a4,28(a5)
10001024:	e319                	bnez	a4,1000102a <lamp_restore+0x12>
        go_manual();
10001026:	f42ff06f          	j	10000768 <go_manual>
    } else if (cfg.mode == MODE_OFF) {
1000102a:	4689                	li	a3,2
1000102c:	00d71463          	bne	a4,a3,10001034 <lamp_restore+0x1c>
        go_off();
10001030:	f80ff06f          	j	100007b0 <go_off>
    } else if (prev == LAMP_ON) {
10001034:	4719                	li	a4,6
10001036:	06a76663          	bltu	a4,a0,100010a2 <lamp_restore+0x8a>
1000103a:	10006737          	lui	a4,0x10006
1000103e:	6dc70713          	addi	a4,a4,1756 # 100066dc <memcmp+0x4a>
10001042:	050a                	slli	a0,a0,0x2
10001044:	953a                	add	a0,a0,a4
10001046:	4118                	lw	a4,0(a0)
{
10001048:	1171                	addi	sp,sp,-4
1000104a:	c006                	sw	ra,0(sp)
1000104c:	8702                	jr	a4
}
1000104e:	4082                	lw	ra,0(sp)
10001050:	0111                	addi	sp,sp,4
        go_on();                                    /* 감지 점등 유지 (유지시간 다시 시작) */
10001052:	f3aff06f          	j	1000078c <go_on>
static uint32_t standby_duty(void)    { return (uint32_t)cfg.standby_pct * (LIGHT_FULL / 100U); }
10001056:	01f7c503          	lbu	a0,31(a5)
        duty_to(standby_duty());
1000105a:	47f9                	li	a5,30
1000105c:	02f50533          	mul	a0,a0,a5
10001060:	eccff0ef          	jal	1000072c <duty_to>
        set_state(LAMP_STANDBY);
10001064:	450d                	li	a0,3
}
10001066:	4082                	lw	ra,0(sp)
10001068:	0111                	addi	sp,sp,4
        set_state(LAMP_OFF);
1000106a:	84aff06f          	j	100000b4 <set_state>
        duty_to(0);
1000106e:	4501                	li	a0,0
10001070:	ebcff0ef          	jal	1000072c <duty_to>
        set_state(LAMP_OFF);
10001074:	4501                	li	a0,0
10001076:	bfc5                	j	10001066 <lamp_restore+0x4e>
10001078:	200007b7          	lui	a5,0x20000
1000107c:	02000713          	li	a4,32
    else     duty_to(0);
10001080:	4501                	li	a0,0
10001082:	0ce7a023          	sw	a4,192(a5) # 200000c0 <floor_hold>
10001086:	ea6ff0ef          	jal	1000072c <duty_to>
    set_state(LAMP_DAY);
1000108a:	4519                	li	a0,6
1000108c:	828ff0ef          	jal	100000b4 <set_state>
}
10001090:	4082                	lw	ra,0(sp)
10001092:	0111                	addi	sp,sp,4
    blank_start();
10001094:	844ff06f          	j	100000d8 <blank_start>
        if (prev == LAMP_RECHECK) recheck_due = 1;  /* 끊긴 재확인은 다시 */
10001098:	4705                	li	a4,1
1000109a:	3ee78aa3          	sb	a4,1013(a5)
}
1000109e:	4082                	lw	ra,0(sp)
100010a0:	0111                	addi	sp,sp,4
        go_standby_after_motion();                  /* 수동 → 센서 모드 */
100010a2:	b721                	j	10000faa <go_standby_after_motion>

100010a4 <frame_fill>:
    p[17] = type;
100010a4:	00d508a3          	sb	a3,17(a0)
    p[18] = (uint8_t)(data >> 24);
100010a8:	01875693          	srli	a3,a4,0x18
100010ac:	00d50923          	sb	a3,18(a0)
    p[19] = (uint8_t)(data >> 16);
100010b0:	01075693          	srli	a3,a4,0x10
100010b4:	00d509a3          	sb	a3,19(a0)
    p[20] = (uint8_t)(data >> 8);
100010b8:	01071693          	slli	a3,a4,0x10
100010bc:	82c1                	srli	a3,a3,0x10
100010be:	82a1                	srli	a3,a3,0x8
100010c0:	0722                	slli	a4,a4,0x8
100010c2:	8f55                	or	a4,a4,a3
    p[15] = group;
100010c4:	00b507a3          	sb	a1,15(a0)
    p[16] = id;
100010c8:	00c50823          	sb	a2,16(a0)
    p[20] = (uint8_t)(data >> 8);
100010cc:	00e51a23          	sh	a4,20(a0)
    p[22] = press;
100010d0:	00f50b23          	sb	a5,22(a0)
    memset(&p[23], 0, 5);
100010d4:	00050ba3          	sb	zero,23(a0)
100010d8:	00050c23          	sb	zero,24(a0)
100010dc:	00050ca3          	sb	zero,25(a0)
100010e0:	00050d23          	sb	zero,26(a0)
100010e4:	00050da3          	sb	zero,27(a0)
}
100010e8:	8082                	ret

100010ea <sim_i2c_start>:
    delay_us(5);
}

/* 시작 조건 */
void sim_i2c_start(void)
{
100010ea:	1171                	addi	sp,sp,-4
100010ec:	c006                	sw	ra,0(sp)
    sda_release_high();
100010ee:	3375                	jal	10000e9a <sda_release_high>
    delay_us(1);
100010f0:	4505                	li	a0,1
100010f2:	10000097          	auipc	ra,0x10000
100010f6:	f9e080e7          	jalr	-98(ra) # 20001090 <delay_us>
    scl_release_high();
100010fa:	3b59                	jal	10000e90 <scl_release_high>
    delay_us(2);
100010fc:	4509                	li	a0,2
100010fe:	10000097          	auipc	ra,0x10000
10001102:	f92080e7          	jalr	-110(ra) # 20001090 <delay_us>
    sda_output_low();          // SDA Low (SCL High 인 동안)
10001106:	809ff0ef          	jal	1000090e <sda_output_low>
    delay_us(2);
1000110a:	4509                	li	a0,2
1000110c:	10000097          	auipc	ra,0x10000
10001110:	f84080e7          	jalr	-124(ra) # 20001090 <delay_us>
    scl_output_low();          // SCL Low
10001114:	feeff0ef          	jal	10000902 <scl_output_low>
    delay_us(1);
}
10001118:	4082                	lw	ra,0(sp)
    delay_us(1);
1000111a:	4505                	li	a0,1
}
1000111c:	0111                	addi	sp,sp,4
    delay_us(1);
1000111e:	10000317          	auipc	t1,0x10000
10001122:	f7230067          	jr	-142(t1) # 20001090 <delay_us>

10001126 <sim_i2c_stop>:

/* 정지 조건 */
void sim_i2c_stop(void)
{
10001126:	1171                	addi	sp,sp,-4
10001128:	c006                	sw	ra,0(sp)
    sda_output_low();
1000112a:	fe4ff0ef          	jal	1000090e <sda_output_low>
    delay_us(1);
1000112e:	4505                	li	a0,1
10001130:	10000097          	auipc	ra,0x10000
10001134:	f60080e7          	jalr	-160(ra) # 20001090 <delay_us>
    scl_release_high();        // SCL High
10001138:	3ba1                	jal	10000e90 <scl_release_high>
    delay_us(2);
1000113a:	4509                	li	a0,2
1000113c:	10000097          	auipc	ra,0x10000
10001140:	f54080e7          	jalr	-172(ra) # 20001090 <delay_us>
    sda_release_high();        // SDA High (SCL High 인 동안)
10001144:	3b99                	jal	10000e9a <sda_release_high>
    delay_us(2);
}
10001146:	4082                	lw	ra,0(sp)
    delay_us(2);
10001148:	4509                	li	a0,2
}
1000114a:	0111                	addi	sp,sp,4
    delay_us(2);
1000114c:	10000317          	auipc	t1,0x10000
10001150:	f4430067          	jr	-188(t1) # 20001090 <delay_us>

10001154 <sim_i2c_write_byte>:

/* 바이트 송신 */
bool sim_i2c_write_byte(uint8_t byte)
{
10001154:	1151                	addi	sp,sp,-12
10001156:	c222                	sw	s0,4(sp)
10001158:	c026                	sw	s1,0(sp)
1000115a:	c406                	sw	ra,8(sp)
1000115c:	842a                	mv	s0,a0
    uint8_t bit;
    for (bit = 0; bit < 8; bit++) {
1000115e:	4481                	li	s1,0
        if (byte & 0x80)
10001160:	01841793          	slli	a5,s0,0x18
10001164:	87e1                	srai	a5,a5,0x18
10001166:	0807d063          	bgez	a5,100011e6 <sim_i2c_write_byte+0x92>
            sda_release_high();   // 내부 풀업으로 High
1000116a:	3b05                	jal	10000e9a <sda_release_high>
        else
            sda_output_low();
        byte <<= 1;
        delay_us(1);
1000116c:	4505                	li	a0,1
1000116e:	10000097          	auipc	ra,0x10000
10001172:	f22080e7          	jalr	-222(ra) # 20001090 <delay_us>
        scl_release_high();       // SCL High, 슬레이브가 샘플링
10001176:	3b29                	jal	10000e90 <scl_release_high>
        delay_us(2);
10001178:	4509                	li	a0,2
1000117a:	10000097          	auipc	ra,0x10000
1000117e:	f16080e7          	jalr	-234(ra) # 20001090 <delay_us>
        scl_output_low();
10001182:	f80ff0ef          	jal	10000902 <scl_output_low>
        delay_us(1);
10001186:	4505                	li	a0,1
10001188:	10000097          	auipc	ra,0x10000
1000118c:	f08080e7          	jalr	-248(ra) # 20001090 <delay_us>
    for (bit = 0; bit < 8; bit++) {
10001190:	0485                	addi	s1,s1,1
        byte <<= 1;
10001192:	0406                	slli	s0,s0,0x1
    for (bit = 0; bit < 8; bit++) {
10001194:	0ff4f493          	zext.b	s1,s1
10001198:	47a1                	li	a5,8
        byte <<= 1;
1000119a:	0ff47413          	zext.b	s0,s0
    for (bit = 0; bit < 8; bit++) {
1000119e:	fcf491e3          	bne	s1,a5,10001160 <sim_i2c_write_byte+0xc>
    }

    // SDA 를 놓고 ACK 읽기 준비
    sda_release_high();
100011a2:	39e5                	jal	10000e9a <sda_release_high>
    delay_us(1);
100011a4:	4505                	li	a0,1
100011a6:	10000097          	auipc	ra,0x10000
100011aa:	eea080e7          	jalr	-278(ra) # 20001090 <delay_us>
    scl_release_high();           // SCL 을 High 로 올려 ACK 읽기
100011ae:	31cd                	jal	10000e90 <scl_release_high>
    delay_us(2);
100011b0:	4509                	li	a0,2
100011b2:	10000097          	auipc	ra,0x10000
100011b6:	ede080e7          	jalr	-290(ra) # 20001090 <delay_us>
 *         - 0:
 */
uint8_t gpio_read_bits(uint32_t gpio_bits)
{
	uint8_t ret = 0;
	uint32_t read_gpio_val = GPIO_INOUT->GPIO_I;
100011ba:	400107b7          	lui	a5,0x40010
100011be:	5380                	lw	s0,32(a5)
    return gpio_read_bits(s_sda_mask);
100011c0:	200027b7          	lui	a5,0x20002
	if(gpio_bits&read_gpio_val)
100011c4:	08c7a783          	lw	a5,140(a5) # 2000208c <s_sda_mask>
100011c8:	8c7d                	and	s0,s0,a5
    uint8_t ack = sda_read();
    scl_output_low();
100011ca:	f38ff0ef          	jal	10000902 <scl_output_low>
    delay_us(1);
100011ce:	4505                	li	a0,1
100011d0:	10000097          	auipc	ra,0x10000
100011d4:	ec0080e7          	jalr	-320(ra) # 20001090 <delay_us>

    return (ack == GPIO_LOW);     // ACK 는 Low
}
100011d8:	40a2                	lw	ra,8(sp)
100011da:	00143513          	seqz	a0,s0
100011de:	4412                	lw	s0,4(sp)
100011e0:	4482                	lw	s1,0(sp)
100011e2:	0131                	addi	sp,sp,12
100011e4:	8082                	ret
            sda_output_low();
100011e6:	f28ff0ef          	jal	1000090e <sda_output_low>
100011ea:	b749                	j	1000116c <sim_i2c_write_byte+0x18>

100011ec <gpadc_channel_Init>:
 * 3. Apply hardware configuration
 * 4. Perform ADC calibration
 * 5. Enable ADC module
 */
void gpadc_channel_Init(GPADC_ChannelTypeDef channel)
{
100011ec:	1131                	addi	sp,sp,-20
100011ee:	c622                	sw	s0,12(sp)
100011f0:	c806                	sw	ra,16(sp)
100011f2:	c426                	sw	s1,8(sp)
100011f4:	c02a                	sw	a0,0(sp)
    REG_GPADC_LDO_EN |= 0x303; // ldo_en=1
100011f6:	420026b7          	lui	a3,0x42002
100011fa:	0046c783          	lbu	a5,4(a3) # 42002004 <__StackTop+0x21ffe004>
    reg_val = REG_GPADC_LDO_VC;
100011fe:	40080737          	lui	a4,0x40080
10001202:	10470713          	addi	a4,a4,260 # 40080104 <__StackTop+0x2007c104>
10001206:	0037e793          	ori	a5,a5,3
    REG_GPADC_LDO_EN |= 0x303; // ldo_en=1
1000120a:	00f68223          	sb	a5,4(a3)
    reg_val = REG_GPADC_LDO_VC;
1000120e:	431c                	lw	a5,0(a4)
    reg_val &= ~(0x1f << 8);
10001210:	7679                	lui	a2,0xffffe
10001212:	0ff60613          	addi	a2,a2,255 # ffffe0ff <__StackTop+0xdfffa0ff>
10001216:	8ff1                	and	a5,a5,a2
    reg_val |= (0x06 << 8);
10001218:	6007e793          	ori	a5,a5,1536
	if(g_gpadc_stat)return;
1000121c:	20002437          	lui	s0,0x20002
	REG_GPADC_LDO_VC = reg_val; // adda vc 0.95V
10001220:	c31c                	sw	a5,0(a4)
	if(g_gpadc_stat)return;
10001222:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
10001226:	3f644783          	lbu	a5,1014(s0)
1000122a:	14079d63          	bnez	a5,10001384 <gpadc_channel_Init+0x198>
	REG_WRT(0x4000006C,0x3);
1000122e:	400004b7          	lui	s1,0x40000
10001232:	460d                	li	a2,3
10001234:	d4f0                	sw	a2,108(s1)
    REG_WRT_BITS(0x42002008, 5, 0, 0x1E);
10001236:	4698                	lw	a4,8(a3)
10001238:	fc077713          	andi	a4,a4,-64
1000123c:	01e76713          	ori	a4,a4,30
10001240:	c698                	sw	a4,8(a3)
	REG_WRT(0x40000050,0x1);
10001242:	4705                	li	a4,1
	delay_us(1); //Tpens 1us
10001244:	853a                	mv	a0,a4
	REG_WRT(0x40000050,0x1);
10001246:	c8b8                	sw	a4,80(s1)
	delay_us(1); //Tpens 1us
10001248:	10000097          	auipc	ra,0x10000
1000124c:	e48080e7          	jalr	-440(ra) # 20001090 <delay_us>
	REG_WRT(0x40000050,0x3);
10001250:	460d                	li	a2,3
10001252:	c8b0                	sw	a2,80(s1)
	delay_us(5); //Tpls 5us
10001254:	4515                	li	a0,5
10001256:	10000097          	auipc	ra,0x10000
1000125a:	e3a080e7          	jalr	-454(ra) # 20001090 <delay_us>
	REG_WRT(0x40000050,0x7);
1000125e:	469d                	li	a3,7
	delay_us(1); //Tpls 5us
10001260:	4705                	li	a4,1
10001262:	853a                	mv	a0,a4
	REG_WRT(0x40000050,0x7);
10001264:	c8b4                	sw	a3,80(s1)
	delay_us(1); //Tpls 5us
10001266:	10000097          	auipc	ra,0x10000
1000126a:	e2a080e7          	jalr	-470(ra) # 20001090 <delay_us>
	REG_WRT(0x40000050,0xF);
1000126e:	473d                	li	a4,15
10001270:	c8b8                	sw	a4,80(s1)
	delay_us(6); //Tpls 5us
10001272:	4519                	li	a0,6
10001274:	10000097          	auipc	ra,0x10000
10001278:	e1c080e7          	jalr	-484(ra) # 20001090 <delay_us>
    t = *(volatile int *)(0x1f803f30);
1000127c:	1f8047b7          	lui	a5,0x1f804
10001280:	f307a783          	lw	a5,-208(a5) # 1f803f30 <__etext+0xf7fcb70>
    if(t == 0xffffffff)
10001284:	577d                	li	a4,-1
    t = *(volatile int *)(0x1f803f30);
10001286:	c23e                	sw	a5,4(sp)
    if(t == 0xffffffff)
10001288:	16e78663          	beq	a5,a4,100013f4 <gpadc_channel_Init+0x208>
    p = 0;
1000128c:	4601                	li	a2,0
        for(j=0; j<8; j++)
1000128e:	4701                	li	a4,0
            p ^= (((*(q+i))>>j) & 1);
10001290:	0ff7f313          	zext.b	t1,a5
        for(j=0; j<8; j++)
10001294:	4521                	li	a0,8
            p ^= (((*(q+i))>>j) & 1);
10001296:	40e356b3          	sra	a3,t1,a4
1000129a:	8a85                	andi	a3,a3,1
        for(j=0; j<8; j++)
1000129c:	0705                	addi	a4,a4,1
1000129e:	85b2                	mv	a1,a2
            p ^= (((*(q+i))>>j) & 1);
100012a0:	8e35                	xor	a2,a2,a3
        for(j=0; j<8; j++)
100012a2:	fea71ae3          	bne	a4,a0,10001296 <gpadc_channel_Init+0xaa>
            rfbg = 12;
100012a6:	4731                	li	a4,12
        if(otp_check_parity((uint8_t *)(t1 + 0), 1))
100012a8:	00d58463          	beq	a1,a3,100012b0 <gpadc_channel_Init+0xc4>
            rfbg = (t >> 0) & 0xf;
100012ac:	00f7f713          	andi	a4,a5,15
            p ^= (((*(q+i))>>j) & 1);
100012b0:	00614283          	lbu	t0,6(sp)
    p = 0;
100012b4:	4581                	li	a1,0
        for(j=0; j<8; j++)
100012b6:	4681                	li	a3,0
100012b8:	4321                	li	t1,8
            p ^= (((*(q+i))>>j) & 1);
100012ba:	40d2d633          	sra	a2,t0,a3
100012be:	8a05                	andi	a2,a2,1
        for(j=0; j<8; j++)
100012c0:	0685                	addi	a3,a3,1
100012c2:	852e                	mv	a0,a1
            p ^= (((*(q+i))>>j) & 1);
100012c4:	8db1                	xor	a1,a1,a2
        for(j=0; j<8; j++)
100012c6:	fe669ae3          	bne	a3,t1,100012ba <gpadc_channel_Init+0xce>
            aonbg = 0;
100012ca:	4681                	li	a3,0
        if(otp_check_parity((uint8_t *)(t1 + 2), 1))
100012cc:	00c50563          	beq	a0,a2,100012d6 <gpadc_channel_Init+0xea>
            aonbg = (t >> 16) & 0xf;
100012d0:	87c1                	srai	a5,a5,0x10
100012d2:	00f7f693          	andi	a3,a5,15
    t = *(volatile int*)(0x42002008);
100012d6:	42002637          	lui	a2,0x42002
100012da:	461c                	lw	a5,8(a2)
    t &= (~(0xf<<27));
100012dc:	880005b7          	lui	a1,0x88000
100012e0:	15fd                	addi	a1,a1,-1 # 87ffffff <__StackTop+0x67ffbfff>
100012e2:	8fed                	and	a5,a5,a1
    t |= (rfbg << 27);
100012e4:	076e                	slli	a4,a4,0x1b
100012e6:	8fd9                	or	a5,a5,a4
100012e8:	c23e                	sw	a5,4(sp)
    *(volatile int*)(0x42002008) = t;
100012ea:	c61c                	sw	a5,8(a2)
    t = *(volatile int*)(0x42002008);
100012ec:	461c                	lw	a5,8(a2)
    t = *(volatile int*)(0x40080104);
100012ee:	40080737          	lui	a4,0x40080
100012f2:	10470713          	addi	a4,a4,260 # 40080104 <__StackTop+0x2007c104>
    t >>= 27;
100012f6:	87ed                	srai	a5,a5,0x1b
    t &= 0xf;
100012f8:	8bbd                	andi	a5,a5,15
100012fa:	c23e                	sw	a5,4(sp)
    t = *(volatile int*)(0x40080104);
100012fc:	431c                	lw	a5,0(a4)
    t &= (~(0xf<<14));
100012fe:	fffc4637          	lui	a2,0xfffc4
10001302:	167d                	addi	a2,a2,-1 # fffc3fff <__StackTop+0xdffbffff>
10001304:	8ff1                	and	a5,a5,a2
    t |= (aonbg << 14);
10001306:	06ba                	slli	a3,a3,0xe
10001308:	8fd5                	or	a5,a5,a3
1000130a:	c23e                	sw	a5,4(sp)
    *(volatile int*)(0x40080104) = t;
1000130c:	c31c                	sw	a5,0(a4)
    t = *(volatile int*)(0x40080104);
1000130e:	431c                	lw	a5,0(a4)
	stasus = gpadc_InternalCalibrationOneRange(&g_gpadc_div1_a, &g_gpadc_div1_b, GPADC_OTP_CALI_DIV1_HIGH, GPADC_OTP_CALI_DIV1_LOW, GPADC_CALI_DIV1_DELTA_HI, GPADC_CALI_DIV1_DELTA_LO);
10001310:	3d440593          	addi	a1,s0,980
10001314:	1f8047b7          	lui	a5,0x1f804
10001318:	f3c7a603          	lw	a2,-196(a5) # 1f803f3c <__etext+0xf7fcb7c>
1000131c:	f407a683          	lw	a3,-192(a5)
10001320:	3d040513          	addi	a0,s0,976
10001324:	364d                	jal	10000ec6 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_div2_a, &g_gpadc_div2_b, GPADC_OTP_CALI_DIV2_HIGH, GPADC_OTP_CALI_DIV2_LOW, GPADC_CALI_DIV2_DELTA_HI, GPADC_CALI_DIV2_DELTA_LO);
10001326:	1f8047b7          	lui	a5,0x1f804
1000132a:	f447a603          	lw	a2,-188(a5) # 1f803f44 <__etext+0xf7fcb84>
1000132e:	f487a683          	lw	a3,-184(a5)
10001332:	3dc40593          	addi	a1,s0,988
10001336:	3d840513          	addi	a0,s0,984
1000133a:	3671                	jal	10000ec6 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_div3_a, &g_gpadc_div3_b, GPADC_OTP_CALI_DIV3_HIGH, GPADC_OTP_CALI_DIV3_LOW, GPADC_CALI_DIV3_DELTA_HI, GPADC_CALI_DIV3_DELTA_LO);
1000133c:	1f8047b7          	lui	a5,0x1f804
10001340:	f4c7a603          	lw	a2,-180(a5) # 1f803f4c <__etext+0xf7fcb8c>
10001344:	f507a683          	lw	a3,-176(a5)
10001348:	3e440593          	addi	a1,s0,996
1000134c:	3e040513          	addi	a0,s0,992
10001350:	3e9d                	jal	10000ec6 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_div4_a, &g_gpadc_div4_b, GPADC_OTP_CALI_DIV4_HIGH, GPADC_OTP_CALI_DIV4_LOW, GPADC_CALI_DIV4_DELTA_HI, GPADC_CALI_DIV4_DELTA_LO);
10001352:	1f8047b7          	lui	a5,0x1f804
10001356:	f547a603          	lw	a2,-172(a5) # 1f803f54 <__etext+0xf7fcb94>
1000135a:	f587a683          	lw	a3,-168(a5)
1000135e:	3ec40593          	addi	a1,s0,1004
10001362:	3e840513          	addi	a0,s0,1000
10001366:	3685                	jal	10000ec6 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_vbat_a, &g_gpadc_vbat_b, GPADC_OTP_CALI_VBAT_HIGH, GPADC_OTP_CALI_VBAT_LOW, GPADC_CALI_VBAT_DELTA_HI, GPADC_CALI_VBAT_DELTA_LO);
10001368:	1f8047b7          	lui	a5,0x1f804
1000136c:	f707a603          	lw	a2,-144(a5) # 1f803f70 <__etext+0xf7fcbb0>
10001370:	f747a683          	lw	a3,-140(a5)
10001374:	3c840593          	addi	a1,s0,968
10001378:	3c440513          	addi	a0,s0,964
1000137c:	36a9                	jal	10000ec6 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    g_gpadc_stat = 1;
1000137e:	4785                	li	a5,1
10001380:	3ef40b23          	sb	a5,1014(s0)
	*(volatile int *)(0x40000028) |= (1<<15);
10001384:	40000737          	lui	a4,0x40000
10001388:	571c                	lw	a5,40(a4)
1000138a:	66a1                	lui	a3,0x8
    t &= (~(0x1f<<8));
1000138c:	7679                	lui	a2,0xffffe
	*(volatile int *)(0x40000028) |= (1<<15);
1000138e:	8fd5                	or	a5,a5,a3
10001390:	d71c                	sw	a5,40(a4)
                                    (GPADC_InitStruct->GPADC_NegativeInputChannel << 4) |
10001392:	4702                	lw	a4,0(sp)
10001394:	679d                	lui	a5,0x7
10001396:	88078793          	addi	a5,a5,-1920 # 6880 <__RAM_SIZE+0x2880>
1000139a:	00f764b3          	or	s1,a4,a5
1000139e:	04c2                	slli	s1,s1,0x10
        GPADC_ANA->GPADC_CTRL =     (GPADC_InitStruct->GPADC_InputDivide << 13)         |
100013a0:	400407b7          	lui	a5,0x40040
                                    (GPADC_InitStruct->GPADC_NegativeInputChannel << 4) |
100013a4:	80c1                	srli	s1,s1,0x10
        GPADC_ANA->GPADC_CTRL =     (GPADC_InitStruct->GPADC_InputDivide << 13)         |
100013a6:	00979223          	sh	s1,4(a5) # 40040004 <__StackTop+0x2003c004>
    GPADC_DIG->GPADC_ACTION =   (GPADC_InitStruct->GPADC_AverageWindow << 12)       |
100013aa:	671d                	lui	a4,0x7
100013ac:	d3b8                	sw	a4,96(a5)
    GPADC_DIG->GPADC_CLK_CTRL = (GPADC_InitStruct->GPADC_ClkDivide << 8)            |
100013ae:	30e00713          	li	a4,782
100013b2:	dbb8                	sw	a4,112(a5)
    *(volatile int *)(0x42002004) |= 0x301;
100013b4:	420026b7          	lui	a3,0x42002
100013b8:	42d8                	lw	a4,4(a3)
    t &= (~(0x1f<<8));
100013ba:	0ff60613          	addi	a2,a2,255 # ffffe0ff <__StackTop+0xdfffa0ff>
    GPADC_InitStruct.GPADC_AverageWindow = GPADC_AVG_NUM_128;
    GPADC_InitStruct.GPADC_ContinueMode = DISABLE;
	gpadc_start_calibration();
    gpadc_init(&GPADC_InitStruct);
    gpadc_cmd(ENABLE); // enable
}
100013be:	40c2                	lw	ra,16(sp)
    *(volatile int *)(0x42002004) |= 0x301;
100013c0:	30176713          	ori	a4,a4,769
100013c4:	c2d8                	sw	a4,4(a3)
    t = *(volatile int*)(0x40080104);
100013c6:	400806b7          	lui	a3,0x40080
100013ca:	10468693          	addi	a3,a3,260 # 40080104 <__StackTop+0x2007c104>
100013ce:	4298                	lw	a4,0(a3)
}
100013d0:	4432                	lw	s0,12(sp)
100013d2:	44a2                	lw	s1,8(sp)
    t &= (~(0x1f<<8));
100013d4:	8f71                	and	a4,a4,a2
    t |= (6 << 8);
100013d6:	60076713          	ori	a4,a4,1536
    *(volatile int*)(0x40080104) = t;
100013da:	c298                	sw	a4,0(a3)
        GPADC_ANA->GPADC_EN |= (uint32_t)(ENABLE << 1);
100013dc:	0007c703          	lbu	a4,0(a5)
100013e0:	00276713          	ori	a4,a4,2
100013e4:	00e78023          	sb	a4,0(a5)
        GPADC_DIG->GPADC_ACTION |= (uint32_t)(ENABLE << 1);
100013e8:	53b8                	lw	a4,96(a5)
100013ea:	00276713          	ori	a4,a4,2
100013ee:	d3b8                	sw	a4,96(a5)
}
100013f0:	0151                	addi	sp,sp,20
100013f2:	8082                	ret
        aonbg = 2;
100013f4:	4689                	li	a3,2
        rfbg = 10;
100013f6:	4729                	li	a4,10
100013f8:	bdf9                	j	100012d6 <gpadc_channel_Init+0xea>

100013fa <key_block.constprop.0>:
    last_block(h, block, n, n);
    put_state(h, out);
    return 1;
}

static void key_block(uint32_t h[8], uint8_t block[64], const uint8_t *key, uint8_t pad)
100013fa:	1141                	addi	sp,sp,-16
100013fc:	c422                	sw	s0,8(sp)
100013fe:	842e                	mv	s0,a1
{
    memcpy(h, h_init, sizeof(h_init));
10001400:	100075b7          	lui	a1,0x10007
static void key_block(uint32_t h[8], uint8_t block[64], const uint8_t *key, uint8_t pad)
10001404:	c226                	sw	s1,4(sp)
    memcpy(h, h_init, sizeof(h_init));
10001406:	a6858593          	addi	a1,a1,-1432 # 10006a68 <h_init>
static void key_block(uint32_t h[8], uint8_t block[64], const uint8_t *key, uint8_t pad)
1000140a:	84b2                	mv	s1,a2
    memcpy(h, h_init, sizeof(h_init));
1000140c:	02000613          	li	a2,32
static void key_block(uint32_t h[8], uint8_t block[64], const uint8_t *key, uint8_t pad)
10001410:	c606                	sw	ra,12(sp)
10001412:	c02a                	sw	a0,0(sp)
    memcpy(h, h_init, sizeof(h_init));
10001414:	254050ef          	jal	10006668 <memcpy>
    memset(block, pad, 64);
10001418:	04000613          	li	a2,64
1000141c:	85a6                	mv	a1,s1
1000141e:	8522                	mv	a0,s0
10001420:	260050ef          	jal	10006680 <memset>
10001424:	20002737          	lui	a4,0x20002
10001428:	87a2                	mv	a5,s0
1000142a:	0cc70713          	addi	a4,a4,204 # 200020cc <store>
1000142e:	01040613          	addi	a2,s0,16
    for (uint32_t i = 0; i < AUTH_KEY_LEN; i++) block[i] ^= key[i];
10001432:	0007c683          	lbu	a3,0(a5)
10001436:	00474583          	lbu	a1,4(a4)
1000143a:	0785                	addi	a5,a5,1
1000143c:	0705                	addi	a4,a4,1
1000143e:	8ead                	xor	a3,a3,a1
10001440:	fed78fa3          	sb	a3,-1(a5)
10001444:	fec797e3          	bne	a5,a2,10001432 <key_block.constprop.0+0x38>
    compress(h, block);
10001448:	85a2                	mv	a1,s0
}
1000144a:	4422                	lw	s0,8(sp)
    compress(h, block);
1000144c:	4502                	lw	a0,0(sp)
}
1000144e:	40b2                	lw	ra,12(sp)
10001450:	4492                	lw	s1,4(sp)
10001452:	0141                	addi	sp,sp,16
    compress(h, block);
10001454:	0ffff317          	auipc	t1,0xffff
10001458:	66430067          	jr	1636(t1) # 20000ab8 <compress>

1000145c <ble_hmac.constprop.0.isra.0>:

int ble_hmac(const uint8_t key[AUTH_KEY_LEN], uint8_t domain, const uint8_t *a, uint32_t na,
1000145c:	f7c10113          	addi	sp,sp,-132
10001460:	dea2                	sw	s0,124(sp)
             const uint8_t *b, uint32_t nb, uint8_t out[32])
{
    uint32_t h[8];
    uint8_t  block[64];
    uint32_t n = 1U + na + nb;
10001462:	00e60433          	add	s0,a2,a4
int ble_hmac(const uint8_t key[AUTH_KEY_LEN], uint8_t domain, const uint8_t *a, uint32_t na,
10001466:	dca6                	sw	s1,120(sp)
10001468:	ca2a                	sw	a0,20(sp)
1000146a:	c42e                	sw	a1,8(sp)
1000146c:	84b2                	mv	s1,a2
1000146e:	c03e                	sw	a5,0(sp)

    if (na > AUTH_MSG_MAX || nb > AUTH_MSG_MAX || n > AUTH_MSG_MAX) return 0;

    key_block(h, block, key, 0x36U);                /* 안쪽 */
10001470:	03600613          	li	a2,54
    uint32_t n = 1U + na + nb;
10001474:	00140793          	addi	a5,s0,1
    key_block(h, block, key, 0x36U);                /* 안쪽 */
10001478:	182c                	addi	a1,sp,56
1000147a:	0828                	addi	a0,sp,24
    uint32_t n = 1U + na + nb;
1000147c:	c83a                	sw	a4,16(sp)
int ble_hmac(const uint8_t key[AUTH_KEY_LEN], uint8_t domain, const uint8_t *a, uint32_t na,
1000147e:	c106                	sw	ra,128(sp)
10001480:	c636                	sw	a3,12(sp)
    uint32_t n = 1U + na + nb;
10001482:	c23e                	sw	a5,4(sp)
    key_block(h, block, key, 0x36U);                /* 안쪽 */
10001484:	3f9d                	jal	100013fa <key_block.constprop.0>
    block[0] = domain;
10001486:	4352                	lw	t1,20(sp)
    memcpy(&block[1], a, na);
10001488:	45a2                	lw	a1,8(sp)
1000148a:	8626                	mv	a2,s1
1000148c:	03910513          	addi	a0,sp,57
    block[0] = domain;
10001490:	02610c23          	sb	t1,56(sp)
    memcpy(&block[1], a, na);
10001494:	1d4050ef          	jal	10006668 <memcpy>
    if (nb) memcpy(&block[1U + na], b, nb);
10001498:	4742                	lw	a4,16(sp)
1000149a:	cb09                	beqz	a4,100014ac <ble_hmac.constprop.0.isra.0+0x50>
1000149c:	45b2                	lw	a1,12(sp)
1000149e:	00148513          	addi	a0,s1,1 # 40000001 <__StackTop+0x1fffc001>
100014a2:	183c                	addi	a5,sp,56
100014a4:	4655                	li	a2,21
100014a6:	953e                	add	a0,a0,a5
100014a8:	1c0050ef          	jal	10006668 <memcpy>
    last_block(h, block, n, 64U + n);
100014ac:	04140793          	addi	a5,s0,65
    block[n] = 0x80U;
100014b0:	0838                	addi	a4,sp,24
    last_block(h, block, n, 64U + n);
100014b2:	c43e                	sw	a5,8(sp)
    block[n] = 0x80U;
100014b4:	06140793          	addi	a5,s0,97
100014b8:	00e78633          	add	a2,a5,a4
    memset(&block[n + 1U], 0, 63U - n);
100014bc:	4792                	lw	a5,4(sp)
    block[n] = 0x80U;
100014be:	f8000493          	li	s1,-128
100014c2:	fc960023          	sb	s1,-64(a2)
    memset(&block[n + 1U], 0, 63U - n);
100014c6:	03f00613          	li	a2,63
100014ca:	8e1d                	sub	a2,a2,a5
100014cc:	00240513          	addi	a0,s0,2
100014d0:	183c                	addi	a5,sp,56
100014d2:	4581                	li	a1,0
100014d4:	953e                	add	a0,a0,a5
100014d6:	1aa050ef          	jal	10006680 <memset>
    block[62] = (uint8_t)((total * 8U) >> 8);
100014da:	47a2                	lw	a5,8(sp)
    compress(h, block);
100014dc:	182c                	addi	a1,sp,56
100014de:	0828                	addi	a0,sp,24
    block[62] = (uint8_t)((total * 8U) >> 8);
100014e0:	078e                	slli	a5,a5,0x3
100014e2:	0087d713          	srli	a4,a5,0x8
100014e6:	06e10b23          	sb	a4,118(sp)
    block[63] = (uint8_t)(total * 8U);
100014ea:	06f10ba3          	sb	a5,119(sp)
    compress(h, block);
100014ee:	0ffff097          	auipc	ra,0xffff
100014f2:	5ca080e7          	jalr	1482(ra) # 20000ab8 <compress>
    put_state(h, out);                              /* 안쪽 결과를 잠시 out 에 */
100014f6:	4582                	lw	a1,0(sp)
100014f8:	0828                	addi	a0,sp,24
100014fa:	f7dfe0ef          	jal	10000476 <put_state>

    key_block(h, block, key, 0x5cU);                /* 바깥쪽 */
100014fe:	182c                	addi	a1,sp,56
10001500:	0828                	addi	a0,sp,24
10001502:	05c00613          	li	a2,92
10001506:	3dd5                	jal	100013fa <key_block.constprop.0>
    memcpy(block, out, 32);
10001508:	4582                	lw	a1,0(sp)
1000150a:	02000613          	li	a2,32
1000150e:	1828                	addi	a0,sp,56
10001510:	158050ef          	jal	10006668 <memcpy>
    memset(&block[n + 1U], 0, 63U - n);
10001514:	467d                	li	a2,31
10001516:	4581                	li	a1,0
10001518:	05910513          	addi	a0,sp,89
    block[n] = 0x80U;
1000151c:	04910c23          	sb	s1,88(sp)
    memset(&block[n + 1U], 0, 63U - n);
10001520:	160050ef          	jal	10006680 <memset>
    block[62] = (uint8_t)((total * 8U) >> 8);
10001524:	478d                	li	a5,3
    compress(h, block);
10001526:	182c                	addi	a1,sp,56
10001528:	0828                	addi	a0,sp,24
    block[62] = (uint8_t)((total * 8U) >> 8);
1000152a:	06f10b23          	sb	a5,118(sp)
    compress(h, block);
1000152e:	0ffff097          	auipc	ra,0xffff
10001532:	58a080e7          	jalr	1418(ra) # 20000ab8 <compress>
    last_block(h, block, 32U, 64U + 32U);
    put_state(h, out);
10001536:	4582                	lw	a1,0(sp)
10001538:	0828                	addi	a0,sp,24
1000153a:	f3dfe0ef          	jal	10000476 <put_state>
    return 1;
}
1000153e:	408a                	lw	ra,128(sp)
10001540:	5476                	lw	s0,124(sp)
10001542:	54e6                	lw	s1,120(sp)
10001544:	08410113          	addi	sp,sp,132
10001548:	8082                	ret

1000154a <settings_save>:
    }
}

void settings_save(void)
{
    uint32_t magic = SETTINGS_MAGIC;
1000154a:	a5a5a7b7          	lui	a5,0xa5a5a
    uint32_t ext;
    if (!chase_ms_ok(cfg_chase_ms)) cfg_chase_ms = CHASE_STEP_MS;
1000154e:	20000737          	lui	a4,0x20000
{
10001552:	1121                	addi	sp,sp,-24
    uint32_t magic = SETTINGS_MAGIC;
10001554:	5a578793          	addi	a5,a5,1445 # a5a5a5a5 <__StackTop+0x85a565a5>
    if (!chase_ms_ok(cfg_chase_ms)) cfg_chase_ms = CHASE_STEP_MS;
10001558:	0c070713          	addi	a4,a4,192 # 200000c0 <floor_hold>
    uint32_t magic = SETTINGS_MAGIC;
1000155c:	c43e                	sw	a5,8(sp)
    if (!chase_ms_ok(cfg_chase_ms)) cfg_chase_ms = CHASE_STEP_MS;
1000155e:	00475783          	lhu	a5,4(a4)
{
10001562:	ca06                	sw	ra,20(sp)
10001564:	c822                	sw	s0,16(sp)
10001566:	c626                	sw	s1,12(sp)
    return ms == CHASE_STEP_MS || ms == CHASE_STEP_KEY_0B_LONG || ms == CHASE_STEP_KEY_0F_LONG;
10001568:	12c00693          	li	a3,300
1000156c:	0ad79363          	bne	a5,a3,10001612 <settings_save+0xc8>
{
10001570:	12c00413          	li	s0,300
    /* 같은 내용이면 쓰지 않음 (섹터를 지우는 동안에는 인터럽트가 밀림) */
    if (saved_valid && memcmp(&saved, &cfg, sizeof(cfg)) == 0 && saved_chase == cfg_chase_ms) return;
10001574:	200027b7          	lui	a5,0x20002
10001578:	cd478493          	addi	s1,a5,-812 # 20001cd4 <state>
1000157c:	4184c703          	lbu	a4,1048(s1)
10001580:	200027b7          	lui	a5,0x20002
10001584:	0f078793          	addi	a5,a5,240 # 200020f0 <saved>
10001588:	200025b7          	lui	a1,0x20002
1000158c:	c03e                	sw	a5,0(sp)
1000158e:	cf058593          	addi	a1,a1,-784 # 20001cf0 <cfg>
10001592:	cf11                	beqz	a4,100015ae <settings_save+0x64>
10001594:	853e                	mv	a0,a5
10001596:	4651                	li	a2,20
10001598:	0fa050ef          	jal	10006692 <memcmp>
1000159c:	200027b7          	lui	a5,0x20002
100015a0:	cf078593          	addi	a1,a5,-784 # 20001cf0 <cfg>
100015a4:	e509                	bnez	a0,100015ae <settings_save+0x64>
100015a6:	4304d703          	lhu	a4,1072(s1)
100015aa:	04870f63          	beq	a4,s0,10001608 <settings_save+0xbe>
    saved = cfg;
100015ae:	4502                	lw	a0,0(sp)
100015b0:	4651                	li	a2,20
100015b2:	0b6050ef          	jal	10006668 <memcpy>
    saved_chase = cfg_chase_ms;
    saved_valid = 1;
    ext = 0xFFFF0000U | cfg_chase_ms;
100015b6:	77c1                	lui	a5,0xffff0
    saved_valid = 1;
100015b8:	4705                	li	a4,1
    saved_chase = cfg_chase_ms;
100015ba:	42849823          	sh	s0,1072(s1)
    flash_sector_erase(SETTINGS_ADDR);
100015be:	1003c537          	lui	a0,0x1003c
    ext = 0xFFFF0000U | cfg_chase_ms;
100015c2:	8c5d                	or	s0,s0,a5
    saved_valid = 1;
100015c4:	40e48c23          	sb	a4,1048(s1)
    ext = 0xFFFF0000U | cfg_chase_ms;
100015c8:	c222                	sw	s0,4(sp)
    flash_sector_erase(SETTINGS_ADDR);
100015ca:	0ffff097          	auipc	ra,0xffff
100015ce:	2fc080e7          	jalr	764(ra) # 200008c6 <flash_sector_erase>
    flash_write(SETTINGS_ADDR, (uint8_t *)&magic, sizeof(magic));
100015d2:	4611                	li	a2,4
100015d4:	002c                	addi	a1,sp,8
100015d6:	1003c537          	lui	a0,0x1003c
100015da:	0ffff097          	auipc	ra,0xffff
100015de:	782080e7          	jalr	1922(ra) # 20000d5c <flash_write>
    flash_write(SETTINGS_ADDR + sizeof(magic), (uint8_t *)&saved, sizeof(saved));
100015e2:	4582                	lw	a1,0(sp)
100015e4:	1003c537          	lui	a0,0x1003c
100015e8:	4651                	li	a2,20
100015ea:	0511                	addi	a0,a0,4 # 1003c004 <__etext+0x34c44>
100015ec:	0ffff097          	auipc	ra,0xffff
100015f0:	770080e7          	jalr	1904(ra) # 20000d5c <flash_write>
    flash_write(EXT_ADDR, (uint8_t *)&ext, sizeof(ext));
100015f4:	4611                	li	a2,4
100015f6:	1003c537          	lui	a0,0x1003c
100015fa:	00c105b3          	add	a1,sp,a2
100015fe:	0561                	addi	a0,a0,24 # 1003c018 <__etext+0x34c58>
10001600:	0ffff097          	auipc	ra,0xffff
10001604:	75c080e7          	jalr	1884(ra) # 20000d5c <flash_write>
}
10001608:	40d2                	lw	ra,20(sp)
1000160a:	4442                	lw	s0,16(sp)
1000160c:	44b2                	lw	s1,12(sp)
1000160e:	0161                	addi	sp,sp,24
10001610:	8082                	ret
    return ms == CHASE_STEP_MS || ms == CHASE_STEP_KEY_0B_LONG || ms == CHASE_STEP_KEY_0F_LONG;
10001612:	19000613          	li	a2,400
10001616:	843e                	mv	s0,a5
10001618:	f4c78ee3          	beq	a5,a2,10001574 <settings_save+0x2a>
1000161c:	1f400613          	li	a2,500
10001620:	f4c78ae3          	beq	a5,a2,10001574 <settings_save+0x2a>
    if (!chase_ms_ok(cfg_chase_ms)) cfg_chase_ms = CHASE_STEP_MS;
10001624:	00d71223          	sh	a3,4(a4)
10001628:	b7a1                	j	10001570 <settings_save+0x26>

1000162a <brightness_step>:
{
1000162a:	1171                	addi	sp,sp,-4
    uint8_t *p = (cfg.mode == MODE_MANUAL) ? &cfg.manual_pct : &cfg.on_pct;
1000162c:	20002737          	lui	a4,0x20002
{
10001630:	c006                	sw	ra,0(sp)
    uint8_t *p = (cfg.mode == MODE_MANUAL) ? &cfg.manual_pct : &cfg.on_pct;
10001632:	cd470713          	addi	a4,a4,-812 # 20001cd4 <state>
10001636:	01c74783          	lbu	a5,28(a4)
1000163a:	e39d                	bnez	a5,10001660 <brightness_step+0x36>
1000163c:	02f74783          	lbu	a5,47(a4)
10001640:	02f70713          	addi	a4,a4,47
    if (up) v = (v + BRIGHT_STEP_PCT > 100U) ? 100U : v + BRIGHT_STEP_PCT;
10001644:	c115                	beqz	a0,10001668 <brightness_step+0x3e>
10001646:	0795                	addi	a5,a5,5 # ffff0005 <__StackTop+0xdffec005>
10001648:	06400693          	li	a3,100
1000164c:	00f6f363          	bgeu	a3,a5,10001652 <brightness_step+0x28>
10001650:	87b6                	mv	a5,a3
    *p = (uint8_t)v;
10001652:	00f70023          	sb	a5,0(a4)
    settings_save();
10001656:	3dd5                	jal	1000154a <settings_save>
}
10001658:	4082                	lw	ra,0(sp)
1000165a:	0111                	addi	sp,sp,4
    lamp_refresh_brightness();
1000165c:	966ff06f          	j	100007c2 <lamp_refresh_brightness>
    uint8_t *p = (cfg.mode == MODE_MANUAL) ? &cfg.manual_pct : &cfg.on_pct;
10001660:	01e74783          	lbu	a5,30(a4)
10001664:	0779                	addi	a4,a4,30
10001666:	bff9                	j	10001644 <brightness_step+0x1a>
    else    v = (v < BRIGHT_MIN_PCT + BRIGHT_STEP_PCT) ? BRIGHT_MIN_PCT : v - BRIGHT_STEP_PCT;
10001668:	46bd                	li	a3,15
1000166a:	00d7f363          	bgeu	a5,a3,10001670 <brightness_step+0x46>
1000166e:	87b6                	mv	a5,a3
10001670:	17ed                	addi	a5,a5,-5
10001672:	b7c5                	j	10001652 <brightness_step+0x28>

10001674 <chase_learn_begin>:
    group_send_custom(SUB_CLAIM, pos, 1);
    lamp_seq_start(SEQ_ACK, 0);                 /* 번호를 받은 기기 표시 */
}

void chase_learn_begin(void)
{
10001674:	1161                	addi	sp,sp,-8
10001676:	c022                	sw	s0,0(sp)
    cfg.flags = (uint8_t)((cfg.flags | FL_CHASE) & ~FL_POS);     /* 전부 다시 학습 */
10001678:	20002437          	lui	s0,0x20002
1000167c:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
{
10001680:	c206                	sw	ra,4(sp)
    cfg.flags = (uint8_t)((cfg.flags | FL_CHASE) & ~FL_POS);     /* 전부 다시 학습 */
10001682:	01d44783          	lbu	a5,29(s0)
10001686:	fc07f793          	andi	a5,a5,-64
1000168a:	0207e793          	ori	a5,a5,32
1000168e:	00f40ea3          	sb	a5,29(s0)
    settings_save();
10001692:	3d65                	jal	1000154a <settings_save>
    learning = 1;
10001694:	4505                	li	a0,1
    next_pos = 1;
10001696:	200007b7          	lui	a5,0x20000
1000169a:	0ca78323          	sb	a0,198(a5) # 200000c6 <next_pos>
    learn_t0 = NOW();
1000169e:	445c                	lw	a5,12(s0)
    learning = 1;
100016a0:	42a40923          	sb	a0,1074(s0)
    prev_det = 1;                               /* 지금 감지 중이면 한 번 끊긴 뒤부터 */
100016a4:	42a40c23          	sb	a0,1080(s0)
    on_pending = 0;
100016a8:	42040ca3          	sb	zero,1081(s0)
    learn_t0 = NOW();
100016ac:	42f42a23          	sw	a5,1076(s0)
    lamp_seq_start(SEQ_BOOT, 0);
}
100016b0:	4402                	lw	s0,0(sp)
100016b2:	4092                	lw	ra,4(sp)
    lamp_seq_start(SEQ_BOOT, 0);
100016b4:	4581                	li	a1,0
}
100016b6:	0121                	addi	sp,sp,8
    lamp_seq_start(SEQ_BOOT, 0);
100016b8:	895ff06f          	j	10000f4c <lamp_seq_start>

100016bc <chase_disable>:

void chase_disable(void)
{
100016bc:	1161                	addi	sp,sp,-8
100016be:	c022                	sw	s0,0(sp)
    cfg.flags &= (uint8_t)~FL_CHASE;
100016c0:	20002437          	lui	s0,0x20002
{
100016c4:	c206                	sw	ra,4(sp)
    cfg.flags &= (uint8_t)~FL_CHASE;
100016c6:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
100016ca:	01d44783          	lbu	a5,29(s0)
100016ce:	fdf7f793          	andi	a5,a5,-33
100016d2:	00f40ea3          	sb	a5,29(s0)
    settings_save();
100016d6:	3d95                	jal	1000154a <settings_save>
    learning = 0;
100016d8:	42040923          	sb	zero,1074(s0)
    on_pending = 0;
100016dc:	42040ca3          	sb	zero,1081(s0)
    lamp_seq_start(SEQ_BOOT, 0);
}
100016e0:	4402                	lw	s0,0(sp)
100016e2:	4092                	lw	ra,4(sp)
    lamp_seq_start(SEQ_BOOT, 0);
100016e4:	4581                	li	a1,0
100016e6:	4505                	li	a0,1
}
100016e8:	0121                	addi	sp,sp,8
    lamp_seq_start(SEQ_BOOT, 0);
100016ea:	863ff06f          	j	10000f4c <lamp_seq_start>

100016ee <setting_apply>:
/* 그룹 명령 02 ~ 07. 모드(센서 / 강제 ON, OFF)는 바꾸지 않고, 확인 표시 없이 적용 */
static void setting_apply(uint8_t op, uint32_t v)
{
    static const uint32_t sens[] = { SENS_L1, SENS_L2, SENS_L3, SENS_L4, SENS_L5, SENS_L6 };

    switch (op) {
100016ee:	ffe50793          	addi	a5,a0,-2
100016f2:	0ff7f793          	zext.b	a5,a5
100016f6:	4715                	li	a4,5
100016f8:	0af76b63          	bltu	a4,a5,100017ae <setting_apply+0xc0>
100016fc:	10006737          	lui	a4,0x10006
10001700:	078a                	slli	a5,a5,0x2
10001702:	6f870713          	addi	a4,a4,1784 # 100066f8 <memcmp+0x66>
10001706:	97ba                	add	a5,a5,a4
10001708:	439c                	lw	a5,0(a5)
{
1000170a:	1151                	addi	sp,sp,-12
1000170c:	c222                	sw	s0,4(sp)
1000170e:	20002437          	lui	s0,0x20002
10001712:	c026                	sw	s1,0(sp)
10001714:	c406                	sw	ra,8(sp)
10001716:	84aa                	mv	s1,a0
10001718:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
    switch (op) {
1000171c:	8782                	jr	a5
    case OP_SENS:    cfg.sens = sens[v - 1U]; break;
1000171e:	100077b7          	lui	a5,0x10007
10001722:	15fd                	addi	a1,a1,-1
10001724:	058a                	slli	a1,a1,0x2
10001726:	c2078793          	addi	a5,a5,-992 # 10006c20 <sens.7>
1000172a:	97ae                	add	a5,a5,a1
1000172c:	439c                	lw	a5,0(a5)
1000172e:	d01c                	sw	a5,32(s0)
    case OP_ON_PCT:  cfg.on_pct = (uint8_t)v; break;
    case OP_LUX:     cfg.lux_mv = k_lux[v]; break;
    case OP_FADE:    cfg.flags = (uint8_t)(v ? (cfg.flags | FL_FADE) : (cfg.flags & ~FL_FADE)); break;
    default:         return;
    }
    settings_save();
10001730:	3d29                	jal	1000154a <settings_save>
    if (!lamp_seq_running()) {                      /* 부팅/확인 표시 중이면 끝날 때 새 값이 적용됨 */
10001732:	5c1c                	lw	a5,56(s0)
10001734:	eba5                	bnez	a5,100017a4 <setting_apply+0xb6>
        lamp_state_t s = lamp_state();
        if (op == OP_STANDBY && s == LAMP_STANDBY) lamp_restore(s);
10001736:	4791                	li	a5,4
10001738:	04f49d63          	bne	s1,a5,10001792 <setting_apply+0xa4>
1000173c:	4008                	lw	a0,0(s0)
1000173e:	478d                	li	a5,3
10001740:	06f51263          	bne	a0,a5,100017a4 <setting_apply+0xb6>
        if (op == OP_ON_PCT) lamp_refresh_brightness();
    }
}
10001744:	4412                	lw	s0,4(sp)
10001746:	40a2                	lw	ra,8(sp)
10001748:	4482                	lw	s1,0(sp)
1000174a:	0131                	addi	sp,sp,12
        if (op == OP_STANDBY && s == LAMP_STANDBY) lamp_restore(s);
1000174c:	8cdff06f          	j	10001018 <lamp_restore>
    case OP_HOLD:    cfg.hold_ms = v * 1000U; break;
10001750:	3e800793          	li	a5,1000
10001754:	02f587b3          	mul	a5,a1,a5
10001758:	d05c                	sw	a5,36(s0)
1000175a:	bfd9                	j	10001730 <setting_apply+0x42>
    case OP_STANDBY: cfg.standby_pct = (uint8_t)v; break;
1000175c:	00b40fa3          	sb	a1,31(s0)
10001760:	bfc1                	j	10001730 <setting_apply+0x42>
    case OP_ON_PCT:  cfg.on_pct = (uint8_t)v; break;
10001762:	00b40f23          	sb	a1,30(s0)
10001766:	b7e9                	j	10001730 <setting_apply+0x42>
    case OP_LUX:     cfg.lux_mv = k_lux[v]; break;
10001768:	100077b7          	lui	a5,0x10007
1000176c:	80478793          	addi	a5,a5,-2044 # 10006804 <hold.8>
10001770:	0586                	slli	a1,a1,0x1
10001772:	95be                	add	a1,a1,a5
10001774:	2845d783          	lhu	a5,644(a1)
10001778:	02f41623          	sh	a5,44(s0)
1000177c:	bf55                	j	10001730 <setting_apply+0x42>
    case OP_FADE:    cfg.flags = (uint8_t)(v ? (cfg.flags | FL_FADE) : (cfg.flags & ~FL_FADE)); break;
1000177e:	01d44703          	lbu	a4,29(s0)
10001782:	0bf77793          	andi	a5,a4,191
10001786:	c199                	beqz	a1,1000178c <setting_apply+0x9e>
10001788:	04076793          	ori	a5,a4,64
1000178c:	00f40ea3          	sb	a5,29(s0)
10001790:	b745                	j	10001730 <setting_apply+0x42>
        if (op == OP_ON_PCT) lamp_refresh_brightness();
10001792:	4795                	li	a5,5
10001794:	00f49863          	bne	s1,a5,100017a4 <setting_apply+0xb6>
}
10001798:	4412                	lw	s0,4(sp)
1000179a:	40a2                	lw	ra,8(sp)
1000179c:	4482                	lw	s1,0(sp)
1000179e:	0131                	addi	sp,sp,12
        if (op == OP_ON_PCT) lamp_refresh_brightness();
100017a0:	822ff06f          	j	100007c2 <lamp_refresh_brightness>
}
100017a4:	40a2                	lw	ra,8(sp)
100017a6:	4412                	lw	s0,4(sp)
100017a8:	4482                	lw	s1,0(sp)
100017aa:	0131                	addi	sp,sp,12
100017ac:	8082                	ret
100017ae:	8082                	ret

100017b0 <store_save>:
{
100017b0:	1171                	addi	sp,sp,-4
    store.magic = STORE_MAGIC;
100017b2:	20002737          	lui	a4,0x20002
100017b6:	314557b7          	lui	a5,0x31455
100017ba:	cd470713          	addi	a4,a4,-812 # 20001cd4 <state>
100017be:	c4278793          	addi	a5,a5,-958 # 31454c42 <__StackTop+0x11450c42>
{
100017c2:	c006                	sw	ra,0(sp)
    store.magic = STORE_MAGIC;
100017c4:	3ef72c23          	sw	a5,1016(a4)
    uint32_t sum = 0x5A5A5A5AU;
100017c8:	5a5a67b7          	lui	a5,0x5a5a6
    for (uint32_t i = 0; i < sizeof(*s) - sizeof(s->check); i++) sum = sum * 31U + p[i];
100017cc:	4681                	li	a3,0
    uint32_t sum = 0x5A5A5A5AU;
100017ce:	a5a78793          	addi	a5,a5,-1446 # 5a5a5a5a <__StackTop+0x3a5a1a5a>
    for (uint32_t i = 0; i < sizeof(*s) - sizeof(s->check); i++) sum = sum * 31U + p[i];
100017d2:	437d                	li	t1,31
100017d4:	3f870593          	addi	a1,a4,1016
100017d8:	4671                	li	a2,28
100017da:	026787b3          	mul	a5,a5,t1
100017de:	00d58533          	add	a0,a1,a3
100017e2:	00054503          	lbu	a0,0(a0)
100017e6:	0685                	addi	a3,a3,1
100017e8:	97aa                	add	a5,a5,a0
100017ea:	fec698e3          	bne	a3,a2,100017da <store_save+0x2a>
    flash_sector_erase(STORE_ADDR);
100017ee:	1003d537          	lui	a0,0x1003d
    store.check = store_sum(&store);
100017f2:	40f72a23          	sw	a5,1044(a4)
    dirty = 0;
100017f6:	42070d23          	sb	zero,1082(a4)
    flash_sector_erase(STORE_ADDR);
100017fa:	0ffff097          	auipc	ra,0xffff
100017fe:	0cc080e7          	jalr	204(ra) # 200008c6 <flash_sector_erase>
}
10001802:	4082                	lw	ra,0(sp)
    flash_write(STORE_ADDR, (uint8_t *)&store, sizeof(store));
10001804:	200027b7          	lui	a5,0x20002
10001808:	02000613          	li	a2,32
1000180c:	0cc78593          	addi	a1,a5,204 # 200020cc <store>
10001810:	1003d537          	lui	a0,0x1003d
}
10001814:	0111                	addi	sp,sp,4
    flash_write(STORE_ADDR, (uint8_t *)&store, sizeof(store));
10001816:	0ffff317          	auipc	t1,0xffff
1000181a:	54630067          	jr	1350(t1) # 20000d5c <flash_write>

1000181e <frame_send>:
    return _u32_tick;
1000181e:	200027b7          	lui	a5,0x20002
10001822:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
10001826:	47d4                	lw	a3,12(a5)
    diag_tx_t = NOW();
10001828:	40078793          	addi	a5,a5,1024
    diag_tx_n++;
1000182c:	43b8                	lw	a4,64(a5)
    diag_tx_t = NOW();
1000182e:	dfd4                	sw	a3,60(a5)
    rf_alive_t = NOW();
10001830:	c3f4                	sw	a3,68(a5)
    diag_tx_n++;
10001832:	0705                	addi	a4,a4,1
10001834:	c3b8                	sw	a4,64(a5)
    rf_private_2g4_tx_data(p, MAX_RF_LENGTH, rf_cfg.channel);
10001836:	200007b7          	lui	a5,0x20000
1000183a:	0c87d603          	lhu	a2,200(a5) # 200000c8 <rf_cfg>
1000183e:	02700593          	li	a1,39
10001842:	3150406f          	j	10006356 <rf_private_2g4_tx_data>

10001846 <resend_task>:
{
10001846:	1141                	addi	sp,sp,-16
10001848:	c422                	sw	s0,8(sp)
1000184a:	c606                	sw	ra,12(sp)
1000184c:	c226                	sw	s1,4(sp)
    if (!r->active || !ELAPSED(r->t0, MS2US(r->gap_ms))) return;
1000184e:	00054783          	lbu	a5,0(a0) # 1003d000 <__etext+0x35c40>
{
10001852:	842a                	mv	s0,a0
    if (!r->active || !ELAPSED(r->t0, MS2US(r->gap_ms))) return;
10001854:	c7a1                	beqz	a5,1000189c <resend_task+0x56>
10001856:	200024b7          	lui	s1,0x20002
1000185a:	cd448493          	addi	s1,s1,-812 # 20001cd4 <state>
1000185e:	415c                	lw	a5,4(a0)
10001860:	44d8                	lw	a4,12(s1)
10001862:	3e800693          	li	a3,1000
10001866:	8f1d                	sub	a4,a4,a5
10001868:	00354783          	lbu	a5,3(a0)
1000186c:	02d787b3          	mul	a5,a5,a3
10001870:	02f76663          	bltu	a4,a5,1000189c <resend_task+0x56>
    if (r->count < r->total) {
10001874:	00154783          	lbu	a5,1(a0)
10001878:	00254703          	lbu	a4,2(a0)
1000187c:	02e7f563          	bgeu	a5,a4,100018a6 <resend_task+0x60>
        r->count++;
10001880:	0785                	addi	a5,a5,1
10001882:	00f400a3          	sb	a5,1(s0)
10001886:	852e                	mv	a0,a1
10001888:	c032                	sw	a2,0(sp)
        frame_send(buf);
1000188a:	3f51                	jal	1000181e <frame_send>
1000188c:	44dc                	lw	a5,12(s1)
static uint8_t resend_gap(uint32_t spread) { return (uint8_t)(NOW() % spread + 10U); }
1000188e:	4602                	lw	a2,0(sp)
        r->t0 = NOW();
10001890:	c05c                	sw	a5,4(s0)
static uint8_t resend_gap(uint32_t spread) { return (uint8_t)(NOW() % spread + 10U); }
10001892:	02c7f7b3          	remu	a5,a5,a2
10001896:	07a9                	addi	a5,a5,10
        r->gap_ms = resend_gap(spread);
10001898:	00f401a3          	sb	a5,3(s0)
}
1000189c:	40b2                	lw	ra,12(sp)
1000189e:	4422                	lw	s0,8(sp)
100018a0:	4492                	lw	s1,4(sp)
100018a2:	0141                	addi	sp,sp,16
100018a4:	8082                	ret
        r->active = 0;
100018a6:	00050023          	sb	zero,0(a0)
100018aa:	bfcd                	j	1000189c <resend_task+0x56>

100018ac <group_send_custom.constprop.0>:
void group_send_custom(uint8_t sub, uint8_t arg, uint8_t resend)
100018ac:	1121                	addi	sp,sp,-24
    if (cfg.group == GROUP_NONE) return;
100018ae:	200026b7          	lui	a3,0x20002
void group_send_custom(uint8_t sub, uint8_t arg, uint8_t resend)
100018b2:	c626                	sw	s1,12(sp)
100018b4:	ca06                	sw	ra,20(sp)
100018b6:	c822                	sw	s0,16(sp)
    if (cfg.group == GROUP_NONE) return;
100018b8:	cd468493          	addi	s1,a3,-812 # 20001cd4 <state>
100018bc:	02e4c703          	lbu	a4,46(s1)
void group_send_custom(uint8_t sub, uint8_t arg, uint8_t resend)
100018c0:	c42e                	sw	a1,8(sp)
    if (cfg.group == GROUP_NONE) return;
100018c2:	0ff00793          	li	a5,255
100018c6:	06f70063          	beq	a4,a5,10001926 <group_send_custom.constprop.0+0x7a>
100018ca:	842a                	mv	s0,a0
    ble_group_busy();
100018cc:	bd5fe0ef          	jal	100004a0 <ble_group_busy>
    frame_fill(tx_ir, cfg.group, new_id(PKT_IR), PKT_IR, code, group_my_id());
100018d0:	02e4c783          	lbu	a5,46(s1)
100018d4:	4505                	li	a0,1
100018d6:	c03e                	sw	a5,0(sp)
100018d8:	ab5fe0ef          	jal	1000038c <new_id>
100018dc:	c22a                	sw	a0,4(sp)
100018de:	b07fe0ef          	jal	100003e4 <group_my_id>
    uint32_t code = ((uint32_t)CMD_CUSTOM << 24) | ((uint32_t)sub << 16) | ((uint32_t)arg << 8) | 0x45U;
100018e2:	45a2                	lw	a1,8(sp)
100018e4:	01041713          	slli	a4,s0,0x10
    frame_fill(tx_ir, cfg.group, new_id(PKT_IR), PKT_IR, code, group_my_id());
100018e8:	4612                	lw	a2,4(sp)
    uint32_t code = ((uint32_t)CMD_CUSTOM << 24) | ((uint32_t)sub << 16) | ((uint32_t)arg << 8) | 0x45U;
100018ea:	05a2                	slli	a1,a1,0x8
100018ec:	8dd9                	or	a1,a1,a4
    frame_fill(tx_ir, cfg.group, new_id(PKT_IR), PKT_IR, code, group_my_id());
100018ee:	5c000737          	lui	a4,0x5c000
100018f2:	04570713          	addi	a4,a4,69 # 5c000045 <__StackTop+0x3bffc045>
100018f6:	8f4d                	or	a4,a4,a1
100018f8:	4582                	lw	a1,0(sp)
100018fa:	87aa                	mv	a5,a0
100018fc:	4685                	li	a3,1
100018fe:	44848513          	addi	a0,s1,1096
10001902:	fa2ff0ef          	jal	100010a4 <frame_fill>
    frame_send(tx_ir);
10001906:	200027b7          	lui	a5,0x20002
1000190a:	11c78513          	addi	a0,a5,284 # 2000211c <tx_ir>
1000190e:	3f01                	jal	1000181e <frame_send>
}
10001910:	4442                	lw	s0,16(sp)
10001912:	40d2                	lw	ra,20(sp)
10001914:	44b2                	lw	s1,12(sp)
    if (resend) resend_start(&rs_ir, 20);
10001916:	20000537          	lui	a0,0x20000
1000191a:	45d1                	li	a1,20
1000191c:	11450513          	addi	a0,a0,276 # 20000114 <rs_ir>
}
10001920:	0161                	addi	sp,sp,24
    if (resend) resend_start(&rs_ir, 20);
10001922:	aa5fe06f          	j	100003c6 <resend_start>
}
10001926:	40d2                	lw	ra,20(sp)
10001928:	4442                	lw	s0,16(sp)
1000192a:	44b2                	lw	s1,12(sp)
1000192c:	0161                	addi	sp,sp,24
1000192e:	8082                	ret

10001930 <claim.part.0>:
static void claim(uint8_t pos)
10001930:	1161                	addi	sp,sp,-8
    cfg.flags = (uint8_t)((cfg.flags & ~FL_POS) | pos);
10001932:	20002737          	lui	a4,0x20002
10001936:	cd470713          	addi	a4,a4,-812 # 20001cd4 <state>
static void claim(uint8_t pos)
1000193a:	c206                	sw	ra,4(sp)
    cfg.flags = (uint8_t)((cfg.flags & ~FL_POS) | pos);
1000193c:	01d74783          	lbu	a5,29(a4)
10001940:	c02a                	sw	a0,0(sp)
10001942:	9b81                	andi	a5,a5,-32
10001944:	8fc9                	or	a5,a5,a0
10001946:	00f70ea3          	sb	a5,29(a4)
    settings_save();
1000194a:	3101                	jal	1000154a <settings_save>
    if (next_pos <= pos) next_pos = (uint8_t)(pos + 1U);
1000194c:	200007b7          	lui	a5,0x20000
10001950:	0c078793          	addi	a5,a5,192 # 200000c0 <floor_hold>
10001954:	0067c703          	lbu	a4,6(a5)
10001958:	4582                	lw	a1,0(sp)
1000195a:	00e5e663          	bltu	a1,a4,10001966 <claim.part.0+0x36>
1000195e:	00158713          	addi	a4,a1,1
10001962:	00e78323          	sb	a4,6(a5)
    group_send_custom(SUB_CLAIM, pos, 1);
10001966:	450d                	li	a0,3
10001968:	3791                	jal	100018ac <group_send_custom.constprop.0>
}
1000196a:	4092                	lw	ra,4(sp)
    lamp_seq_start(SEQ_ACK, 0);                 /* 번호를 받은 기기 표시 */
1000196c:	4581                	li	a1,0
1000196e:	4509                	li	a0,2
}
10001970:	0121                	addi	sp,sp,8
    lamp_seq_start(SEQ_ACK, 0);                 /* 번호를 받은 기기 표시 */
10001972:	ddaff06f          	j	10000f4c <lamp_seq_start>

10001976 <rf_kick>:
 *   quiet : RF_WD_QUIET_MS 동안 받은 것도 보낸 것도 없음 (idle 판정이 안 맞을 때를 위한 대비) */
#if (RF_WATCHDOG)
static uint32_t wd_idle_n, wd_quiet_n;

static void rf_kick(void)
{
10001976:	1161                	addi	sp,sp,-8
    rf_private_2g4_tx_data(tx_kick, MAX_RF_LENGTH, rf_cfg.channel);
10001978:	200007b7          	lui	a5,0x20000
{
1000197c:	c022                	sw	s0,0(sp)
    rf_private_2g4_tx_data(tx_kick, MAX_RF_LENGTH, rf_cfg.channel);
1000197e:	0c87d603          	lhu	a2,200(a5) # 200000c8 <rf_cfg>
10001982:	20002437          	lui	s0,0x20002
10001986:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
1000198a:	47040513          	addi	a0,s0,1136
1000198e:	02700593          	li	a1,39
{
10001992:	c206                	sw	ra,4(sp)
    rf_private_2g4_tx_data(tx_kick, MAX_RF_LENGTH, rf_cfg.channel);
10001994:	1c3040ef          	jal	10006356 <rf_private_2g4_tx_data>
    rf_alive_t = NOW();
10001998:	445c                	lw	a5,12(s0)
}
1000199a:	4092                	lw	ra,4(sp)
    rf_alive_t = NOW();
1000199c:	44f42223          	sw	a5,1092(s0)
}
100019a0:	4402                	lw	s0,0(sp)
100019a2:	0121                	addi	sp,sp,8
100019a4:	8082                	ret

100019a6 <status_send>:
{
100019a6:	7179                	addi	sp,sp,-48
uint32_t dev_ls_mv(void) { return avg; }
100019a8:	20002337          	lui	t1,0x20002
100019ac:	d226                	sw	s1,36(sp)
    p[0] = ADV_HDR;
100019ae:	6789                	lui	a5,0x2
100019b0:	cd430493          	addi	s1,t1,-812 # 20001cd4 <state>
100019b4:	4984a683          	lw	a3,1176(s1)
{
100019b8:	d422                	sw	s0,40(sp)
100019ba:	d606                	sw	ra,44(sp)
    p[0] = ADV_HDR;
100019bc:	54278793          	addi	a5,a5,1346 # 2542 <__STACK_SIZE+0x2142>
100019c0:	48f49e23          	sh	a5,1180(s1)
    memcpy(&p[2], group_lamp_addr(), 6);
100019c4:	200027b7          	lui	a5,0x20002
100019c8:	17278513          	addi	a0,a5,370 # 20002172 <p.4+0x2>
100019cc:	4619                	li	a2,6
100019ce:	2e848593          	addi	a1,s1,744
100019d2:	c036                	sw	a3,0(sp)
lamp_state_t lamp_state(void) { return state; }
100019d4:	4080                	lw	s0,0(s1)
100019d6:	493040ef          	jal	10006668 <memcpy>
    p[7] |= 0xC0U;                                  /* 임의 고정 주소 형식 */
100019da:	4a34c783          	lbu	a5,1187(s1)
uint8_t lamp_em_active(void) { return em_on; }
100019de:	0304c703          	lbu	a4,48(s1)
    b[3] = lamp_em_active() ? MODE_MANUAL : cfg.mode;     /* V1.7.1 EM 50 % 강제 점등 = 앱에 "강제 ON" */
100019e2:	4682                	lw	a3,0(sp)
    p[7] |= 0xC0U;                                  /* 임의 고정 주소 형식 */
100019e4:	fc07e793          	ori	a5,a5,-64
100019e8:	4af481a3          	sb	a5,1187(s1)
    p[AD_FIRST] = 30;                               /* Manufacturer data 하나로 31 B 를 채움 */
100019ec:	f1e00793          	li	a5,-226
100019f0:	4af4a223          	sw	a5,1188(s1)
    b[0] = TYPE_STATUS;
100019f4:	29000793          	li	a5,656
100019f8:	4af49423          	sh	a5,1192(s1)
    b[2] = cfg.group;
100019fc:	02e4c783          	lbu	a5,46(s1)
10001a00:	4af48523          	sb	a5,1194(s1)
10001a04:	4781                	li	a5,0
    b[3] = lamp_em_active() ? MODE_MANUAL : cfg.mode;     /* V1.7.1 EM 50 % 강제 점등 = 앱에 "강제 ON" */
10001a06:	e319                	bnez	a4,10001a0c <status_send+0x66>
10001a08:	01c4c783          	lbu	a5,28(s1)
    b[4] = sens_level(cfg.sens);
10001a0c:	5090                	lw	a2,32(s1)
    b[3] = lamp_em_active() ? MODE_MANUAL : cfg.mode;     /* V1.7.1 EM 50 % 강제 점등 = 앱에 "강제 ON" */
10001a0e:	4af485a3          	sb	a5,1195(s1)
        if (t[i] == sens) return (uint8_t)(i + 1U);
10001a12:	67d1                	lui	a5,0x14
10001a14:	88078793          	addi	a5,a5,-1920 # 13880 <driver_gpio.c.1312add3+0x1b82>
10001a18:	1af60063          	beq	a2,a5,10001bb8 <status_send+0x212>
10001a1c:	67bd                	lui	a5,0xf
10001a1e:	a6078793          	addi	a5,a5,-1440 # ea60 <driver_clkcal.c.db9fd763+0xd22>
10001a22:	18f60d63          	beq	a2,a5,10001bbc <status_send+0x216>
10001a26:	67a5                	lui	a5,0x9
10001a28:	8b878793          	addi	a5,a5,-1864 # 88b8 <lamp.c.529b4077+0x7c8>
10001a2c:	18f60a63          	beq	a2,a5,10001bc0 <status_send+0x21a>
10001a30:	679d                	lui	a5,0x7
10001a32:	53078793          	addi	a5,a5,1328 # 7530 <__RAM_SIZE+0x3530>
10001a36:	18f60763          	beq	a2,a5,10001bc4 <status_send+0x21e>
10001a3a:	6799                	lui	a5,0x6
10001a3c:	1a878793          	addi	a5,a5,424 # 61a8 <__RAM_SIZE+0x21a8>
10001a40:	18f60463          	beq	a2,a5,10001bc8 <status_send+0x222>
10001a44:	6595                	lui	a1,0x5
10001a46:	e2058593          	addi	a1,a1,-480 # 4e20 <__RAM_SIZE+0xe20>
    return 0;
10001a4a:	4781                	li	a5,0
        if (t[i] == sens) return (uint8_t)(i + 1U);
10001a4c:	00b61463          	bne	a2,a1,10001a54 <status_send+0xae>
10001a50:	4795                	li	a5,5
10001a52:	0785                	addi	a5,a5,1
    b[4] = sens_level(cfg.sens);
10001a54:	4af48623          	sb	a5,1196(s1)
    put16(&b[5], cfg.hold_ms / 1000U);
10001a58:	50dc                	lw	a5,36(s1)
10001a5a:	3e800613          	li	a2,1000
10001a5e:	02c7d7b3          	divu	a5,a5,a2
static void put16(uint8_t *p, uint32_t v) { p[0] = (uint8_t)(v >> 8); p[1] = (uint8_t)v; }
10001a62:	0087d613          	srli	a2,a5,0x8
10001a66:	4af48723          	sb	a5,1198(s1)
    b[7] = cfg.standby_pct;
10001a6a:	01f4c783          	lbu	a5,31(s1)
static void put16(uint8_t *p, uint32_t v) { p[0] = (uint8_t)(v >> 8); p[1] = (uint8_t)v; }
10001a6e:	4ac486a3          	sb	a2,1197(s1)
    b[9] = lux_index(cfg.lux_mv);
10001a72:	02c4d603          	lhu	a2,44(s1)
    b[7] = cfg.standby_pct;
10001a76:	4af487a3          	sb	a5,1199(s1)
    b[8] = cfg.on_pct;
10001a7a:	01e4c783          	lbu	a5,30(s1)
10001a7e:	4af48823          	sb	a5,1200(s1)
        if (k_lux[i] == mv) return (uint8_t)i;
10001a82:	14060563          	beqz	a2,10001bcc <status_send+0x226>
10001a86:	6785                	lui	a5,0x1
10001a88:	9f678793          	addi	a5,a5,-1546 # 9f6 <__STACK_SIZE+0x5f6>
10001a8c:	14f60263          	beq	a2,a5,10001bd0 <status_send+0x22a>
10001a90:	6785                	lui	a5,0x1
10001a92:	ba478793          	addi	a5,a5,-1116 # ba4 <__STACK_SIZE+0x7a4>
10001a96:	12f60f63          	beq	a2,a5,10001bd4 <status_send+0x22e>
10001a9a:	6585                	lui	a1,0x1
10001a9c:	c3058593          	addi	a1,a1,-976 # c30 <__STACK_SIZE+0x830>
    return 0xFF;
10001aa0:	0ff00793          	li	a5,255
        if (k_lux[i] == mv) return (uint8_t)i;
10001aa4:	00b61563          	bne	a2,a1,10001aae <status_send+0x108>
    for (uint32_t i = 0; i < 4U; i++)
10001aa8:	478d                	li	a5,3
        if (k_lux[i] == mv) return (uint8_t)i;
10001aaa:	0ff7f793          	zext.b	a5,a5
    b[9] = lux_index(cfg.lux_mv);
10001aae:	4af488a3          	sb	a5,1201(s1)
static void put16(uint8_t *p, uint32_t v) { p[0] = (uint8_t)(v >> 8); p[1] = (uint8_t)v; }
10001ab2:	01069793          	slli	a5,a3,0x10
10001ab6:	83c1                	srli	a5,a5,0x10
10001ab8:	83a1                	srli	a5,a5,0x8
10001aba:	06a2                	slli	a3,a3,0x8
10001abc:	8edd                	or	a3,a3,a5
    b[12] = (uint8_t)((lamp_motion_recent(1000) ? 0x01U : 0U) |
10001abe:	3e800513          	li	a0,1000
static void put16(uint8_t *p, uint32_t v) { p[0] = (uint8_t)(v >> 8); p[1] = (uint8_t)v; }
10001ac2:	4ad49923          	sh	a3,1202(s1)
10001ac6:	c03a                	sw	a4,0(sp)
    b[12] = (uint8_t)((lamp_motion_recent(1000) ? 0x01U : 0U) |
10001ac8:	e7cfe0ef          	jal	10000144 <lamp_motion_recent>
10001acc:	01d4c783          	lbu	a5,29(s1)
                      ((s == LAMP_ON || s == LAMP_MANUAL || lamp_em_active()) ? 0x08U : 0U) |
10001ad0:	147d                	addi	s0,s0,-1
                      ((cfg.flags & FL_CHASE) ? 0x04U : 0U) |
10001ad2:	4605                	li	a2,1
    b[12] = (uint8_t)((lamp_motion_recent(1000) ? 0x01U : 0U) |
10001ad4:	0057d693          	srli	a3,a5,0x5
                      ((cfg.flags & FL_FADE) ? 0x02U : 0U) |
10001ad8:	838d                	srli	a5,a5,0x3
    b[12] = (uint8_t)((lamp_motion_recent(1000) ? 0x01U : 0U) |
10001ada:	8a89                	andi	a3,a3,2
                      ((cfg.flags & FL_FADE) ? 0x02U : 0U) |
10001adc:	8b91                	andi	a5,a5,4
                      ((cfg.flags & FL_CHASE) ? 0x04U : 0U) |
10001ade:	45a1                	li	a1,8
10001ae0:	00867763          	bgeu	a2,s0,10001aee <status_send+0x148>
                      ((s == LAMP_ON || s == LAMP_MANUAL || lamp_em_active()) ? 0x08U : 0U) |
10001ae4:	4702                	lw	a4,0(sp)
10001ae6:	00e03733          	snez	a4,a4
10001aea:	00371593          	slli	a1,a4,0x3
                      (have_key ? 0x20U : 0U));
10001aee:	4c34c603          	lbu	a2,1219(s1)
                      ((s == LAMP_ON || s == LAMP_MANUAL || lamp_em_active()) ? 0x08U : 0U) |
10001af2:	4c44c703          	lbu	a4,1220(s1)
10001af6:	20002437          	lui	s0,0x20002
    b[12] = (uint8_t)((lamp_motion_recent(1000) ? 0x01U : 0U) |
10001afa:	00c032b3          	snez	t0,a2
                      ((s == LAMP_ON || s == LAMP_MANUAL || lamp_em_active()) ? 0x08U : 0U) |
10001afe:	00e03733          	snez	a4,a4
10001b02:	0712                	slli	a4,a4,0x4
    b[12] = (uint8_t)((lamp_motion_recent(1000) ? 0x01U : 0U) |
10001b04:	0296                	slli	t0,t0,0x5
10001b06:	00576733          	or	a4,a4,t0
10001b0a:	8ed9                	or	a3,a3,a4
10001b0c:	8fd5                	or	a5,a5,a3
10001b0e:	8d5d                	or	a0,a0,a5
    put16(&b[13], detect_count);
10001b10:	4c64d783          	lhu	a5,1222(s1)
    b[12] = (uint8_t)((lamp_motion_recent(1000) ? 0x01U : 0U) |
10001b14:	8dc9                	or	a1,a1,a0
10001b16:	4ab48a23          	sb	a1,1204(s1)
static void put16(uint8_t *p, uint32_t v) { p[0] = (uint8_t)(v >> 8); p[1] = (uint8_t)v; }
10001b1a:	0087d713          	srli	a4,a5,0x8
10001b1e:	4af48b23          	sb	a5,1206(s1)
10001b22:	4785                	li	a5,1
10001b24:	4af48ba3          	sb	a5,1207(s1)
10001b28:	07100793          	li	a5,113
10001b2c:	4af48c23          	sb	a5,1208(s1)
    put32(&b[17], applied_seq);
10001b30:	4c84a783          	lw	a5,1224(s1)
static void put16(uint8_t *p, uint32_t v) { p[0] = (uint8_t)(v >> 8); p[1] = (uint8_t)v; }
10001b34:	4ae48aa3          	sb	a4,1205(s1)
    put32(&b[17], applied_seq);
10001b38:	19140413          	addi	s0,s0,401 # 20002191 <p.4+0x21>
static void put16(uint8_t *p, uint32_t v) { p[0] = (uint8_t)(v >> 8); p[1] = (uint8_t)v; }
10001b3c:	0187d713          	srli	a4,a5,0x18
10001b40:	4ae48ca3          	sb	a4,1209(s1)
    put16(p, v >> 16);
10001b44:	0107d713          	srli	a4,a5,0x10
static void put16(uint8_t *p, uint32_t v) { p[0] = (uint8_t)(v >> 8); p[1] = (uint8_t)v; }
10001b48:	4ae48d23          	sb	a4,1210(s1)
10001b4c:	0087d713          	srli	a4,a5,0x8
10001b50:	4ae48da3          	sb	a4,1211(s1)
10001b54:	4af48e23          	sb	a5,1212(s1)
    if (have_key) {
10001b58:	c241                	beqz	a2,10001bd8 <status_send+0x232>
        ble_hmac(store.key, AUTH_DOMAIN_STATUS, &p[2], 6, b, 21, mac);
10001b5a:	200025b7          	lui	a1,0x20002
10001b5e:	4619                	li	a2,6
10001b60:	17258593          	addi	a1,a1,370 # 20002172 <p.4+0x2>
10001b64:	4509                	li	a0,2
10001b66:	005c                	addi	a5,sp,4
10001b68:	4755                	li	a4,21
10001b6a:	4a848693          	addi	a3,s1,1192
10001b6e:	30fd                	jal	1000145c <ble_hmac.constprop.0.isra.0>
        memcpy(&b[21], mac, 6);
10001b70:	4619                	li	a2,6
10001b72:	004c                	addi	a1,sp,4
10001b74:	8522                	mv	a0,s0
10001b76:	2f3040ef          	jal	10006668 <memcpy>
    rf_private_2g4_tx_data(p, MAX_RF_LENGTH, BLE_RF_CH37);
10001b7a:	49c48513          	addi	a0,s1,1180
10001b7e:	02600613          	li	a2,38
10001b82:	02700593          	li	a1,39
10001b86:	7d0040ef          	jal	10006356 <rf_private_2g4_tx_data>
    rf_private_2g4_tx_data(p, MAX_RF_LENGTH, BLE_RF_CH38);
10001b8a:	20002437          	lui	s0,0x20002
10001b8e:	17040513          	addi	a0,s0,368 # 20002170 <p.4>
10001b92:	03e00613          	li	a2,62
10001b96:	02700593          	li	a1,39
10001b9a:	7bc040ef          	jal	10006356 <rf_private_2g4_tx_data>
    rf_private_2g4_tx_data(p, MAX_RF_LENGTH, BLE_RF_CH39);
10001b9e:	17040513          	addi	a0,s0,368
10001ba2:	07400613          	li	a2,116
10001ba6:	02700593          	li	a1,39
10001baa:	7ac040ef          	jal	10006356 <rf_private_2g4_tx_data>
}
10001bae:	50b2                	lw	ra,44(sp)
10001bb0:	5422                	lw	s0,40(sp)
10001bb2:	5492                	lw	s1,36(sp)
10001bb4:	6145                	addi	sp,sp,48
10001bb6:	8082                	ret
    for (uint32_t i = 0; i < 6U; i++)
10001bb8:	4781                	li	a5,0
10001bba:	bd61                	j	10001a52 <status_send+0xac>
10001bbc:	4785                	li	a5,1
10001bbe:	bd51                	j	10001a52 <status_send+0xac>
10001bc0:	4789                	li	a5,2
10001bc2:	bd41                	j	10001a52 <status_send+0xac>
10001bc4:	478d                	li	a5,3
10001bc6:	b571                	j	10001a52 <status_send+0xac>
10001bc8:	4791                	li	a5,4
10001bca:	b561                	j	10001a52 <status_send+0xac>
    for (uint32_t i = 0; i < 4U; i++)
10001bcc:	4781                	li	a5,0
10001bce:	bdf1                	j	10001aaa <status_send+0x104>
10001bd0:	4785                	li	a5,1
10001bd2:	bde1                	j	10001aaa <status_send+0x104>
10001bd4:	4789                	li	a5,2
10001bd6:	bdd1                	j	10001aaa <status_send+0x104>
        memset(&b[21], 0, 6);
10001bd8:	4619                	li	a2,6
10001bda:	4581                	li	a1,0
10001bdc:	8522                	mv	a0,s0
10001bde:	2a3040ef          	jal	10006680 <memset>
10001be2:	bf61                	j	10001b7a <status_send+0x1d4>

10001be4 <log_printf>:

    return 0;
}

void log_printf(const char *format, ...)
{
10001be4:	eec10113          	addi	sp,sp,-276
10001be8:	c02a                	sw	a0,0(sp)
10001bea:	df86                	sw	ra,252(sp)
10001bec:	dda2                	sw	s0,248(sp)
10001bee:	dba6                	sw	s1,244(sp)
10001bf0:	0948                	addi	a0,sp,148
10001bf2:	dd7c                	sw	a5,124(a0)
10001bf4:	d56c                	sw	a1,108(a0)
10001bf6:	d930                	sw	a2,112(a0)
10001bf8:	d974                	sw	a3,116(a0)
10001bfa:	dd38                	sw	a4,120(a0)
	va_list ap;

	va_start(ap, format);
10001bfc:	021c                	addi	a5,sp,256
10001bfe:	ca3e                	sw	a5,20(sp)
    uint8_t uart_tx_local_ptr = 0;
10001c00:	000109a3          	sb	zero,19(sp)
    char HexFormat = 0;
10001c04:	c202                	sw	zero,4(sp)
    while(*format)
10001c06:	4702                	lw	a4,0(sp)
10001c08:	00074703          	lbu	a4,0(a4)
10001c0c:	e731                	bnez	a4,10001c58 <log_printf+0x74>
    uart_send(LOG_UART, uart_tx_buff, uart_tx_local_ptr);
10001c0e:	01314583          	lbu	a1,19(sp)
10001c12:	1068                	addi	a0,sp,44
10001c14:	a90ff0ef          	jal	10000ea4 <uart_send.constprop.0>

    dbg_print_string_raw(format, ap);

    va_end(ap);
}
10001c18:	50fe                	lw	ra,252(sp)
10001c1a:	546e                	lw	s0,248(sp)
10001c1c:	54de                	lw	s1,244(sp)
10001c1e:	11410113          	addi	sp,sp,276
10001c22:	8082                	ret
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
10001c24:	0685                	addi	a3,a3,1
10001c26:	4702                	lw	a4,0(sp)
10001c28:	00d70433          	add	s0,a4,a3
10001c2c:	00044703          	lbu	a4,0(s0)
10001c30:	1cc70863          	beq	a4,a2,10001e00 <log_printf+0x21c>
10001c34:	fb65                	bnez	a4,10001c24 <log_printf+0x40>
        if(ulIdx>0)
10001c36:	ce99                	beqz	a3,10001c54 <log_printf+0x70>
            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format, ulIdx);
10001c38:	4602                	lw	a2,0(sp)
10001c3a:	01310593          	addi	a1,sp,19
10001c3e:	1068                	addi	a0,sp,44
10001c40:	c63e                	sw	a5,12(sp)
10001c42:	c43a                	sw	a4,8(sp)
10001c44:	db7fe0ef          	jal	100009fa <print_string_to_buf>
        if(*format == '%')
10001c48:	4722                	lw	a4,8(sp)
10001c4a:	02500693          	li	a3,37
10001c4e:	47b2                	lw	a5,12(sp)
10001c50:	1ad70a63          	beq	a4,a3,10001e04 <log_printf+0x220>
        format += ulIdx;
10001c54:	c022                	sw	s0,0(sp)
10001c56:	bf45                	j	10001c06 <log_printf+0x22>
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
10001c58:	4681                	li	a3,0
10001c5a:	02500613          	li	a2,37
10001c5e:	b7e1                	j	10001c26 <log_printf+0x42>
           switch(*format++)
10001c60:	f9d70713          	addi	a4,a4,-99
10001c64:	0ff77713          	zext.b	a4,a4
10001c68:	465d                	li	a2,23
10001c6a:	1ce66b63          	bltu	a2,a4,10001e40 <log_printf+0x25c>
10001c6e:	10006637          	lui	a2,0x10006
10001c72:	070a                	slli	a4,a4,0x2
10001c74:	71060613          	addi	a2,a2,1808 # 10006710 <memcmp+0x7e>
10001c78:	9732                	add	a4,a4,a2
10001c7a:	4318                	lw	a4,0(a4)
10001c7c:	8702                	jr	a4
10001c7e:	05800693          	li	a3,88
10001c82:	1ad71f63          	bne	a4,a3,10001e40 <log_printf+0x25c>
                    ulValue = va_arg(vaArgP, unsigned long);
10001c86:	00478493          	addi	s1,a5,4
10001c8a:	439c                	lw	a5,0(a5)
                     HexFormat='x';
10001c8c:	c23a                	sw	a4,4(sp)
                    ulNeg = 0;
10001c8e:	4601                	li	a2,0
                    ulBase = 16;
10001c90:	4741                	li	a4,16
                        ulValue = -(long)ulValue;
10001c92:	cc3e                	sw	a5,24(sp)
                    for(ulIdx = 1;
10001c94:	4585                	li	a1,1
                        (((ulIdx * ulBase) <= ulValue) &&
10001c96:	02e5b6b3          	mulhu	a3,a1,a4
10001c9a:	02e58533          	mul	a0,a1,a4
10001c9e:	00d036b3          	snez	a3,a3
10001ca2:	00a7e463          	bltu	a5,a0,10001caa <log_printf+0xc6>
10001ca6:	10068c63          	beqz	a3,10001dbe <log_printf+0x1da>
                    if(ulNeg)
10001caa:	4681                	li	a3,0
10001cac:	ce01                	beqz	a2,10001cc4 <log_printf+0xe0>
                    if(ulNeg && (cFill == '0'))
10001cae:	03000513          	li	a0,48
                        ulCount--;
10001cb2:	147d                	addi	s0,s0,-1
                    if(ulNeg && (cFill == '0'))
10001cb4:	00a39863          	bne	t2,a0,10001cc4 <log_printf+0xe0>
                        pcBuf[ulPos++] = '-';
10001cb8:	02d00693          	li	a3,45
10001cbc:	00d10e23          	sb	a3,28(sp)
10001cc0:	86b2                	mv	a3,a2
                        ulNeg = 0;
10001cc2:	4601                	li	a2,0
                    if((ulCount > 1) && (ulCount < 16))
10001cc4:	ffe40513          	addi	a0,s0,-2
10001cc8:	42b5                	li	t0,13
10001cca:	01c10313          	addi	t1,sp,28
10001cce:	00a2ee63          	bltu	t0,a0,10001cea <log_printf+0x106>
                        for(ulCount--; ulCount; ulCount--)
10001cd2:	fff40513          	addi	a0,s0,-1
10001cd6:	00d302b3          	add	t0,t1,a3
                            pcBuf[ulPos++] = cFill;
10001cda:	00728023          	sb	t2,0(t0)
                        for(ulCount--; ulCount; ulCount--)
10001cde:	157d                	addi	a0,a0,-1
10001ce0:	0285                	addi	t0,t0,1
10001ce2:	fd65                	bnez	a0,10001cda <log_printf+0xf6>
10001ce4:	9436                	add	s0,s0,a3
10001ce6:	fff40693          	addi	a3,s0,-1
                    if(ulNeg)
10001cea:	ca11                	beqz	a2,10001cfe <log_printf+0x11a>
                        pcBuf[ulPos++] = '-';
10001cec:	0e468613          	addi	a2,a3,228
10001cf0:	0808                	addi	a0,sp,16
10001cf2:	962a                	add	a2,a2,a0
10001cf4:	02d00513          	li	a0,45
10001cf8:	f2a60423          	sb	a0,-216(a2)
10001cfc:	0685                	addi	a3,a3,1
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
10001cfe:	10007637          	lui	a2,0x10007
10001d02:	c5060393          	addi	t2,a2,-944 # 10006c50 <sens.7+0x30>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
10001d06:	10007637          	lui	a2,0x10007
10001d0a:	07800413          	li	s0,120
10001d0e:	c3c60613          	addi	a2,a2,-964 # 10006c3c <sens.7+0x1c>
                    for(; ulIdx; ulIdx /= ulBase)
10001d12:	e9cd                	bnez	a1,10001dc4 <log_printf+0x1e0>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcBuf, ulPos);
10001d14:	861a                	mv	a2,t1
10001d16:	a035                	j	10001d42 <log_printf+0x15e>
                    if((format[-1] == '0') && (ulCount == 0))
10001d18:	03000613          	li	a2,48
10001d1c:	00c71463          	bne	a4,a2,10001d24 <log_printf+0x140>
10001d20:	e011                	bnez	s0,10001d24 <log_printf+0x140>
                        cFill = '0';
10001d22:	83ba                	mv	t2,a4
                    ulCount *= 10;
10001d24:	4629                	li	a2,10
10001d26:	02c40633          	mul	a2,s0,a2
10001d2a:	fd060613          	addi	a2,a2,-48
                    ulCount += format[-1] - '0';
10001d2e:	00c70433          	add	s0,a4,a2
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
10001d32:	4602                	lw	a2,0(sp)
10001d34:	a0cd                	j	10001e16 <log_printf+0x232>
                    ulValue = va_arg(vaArgP, unsigned long);
10001d36:	00478493          	addi	s1,a5,4
10001d3a:	439c                	lw	a5,0(a5)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)&ulValue, 1);
10001d3c:	4685                	li	a3,1
10001d3e:	0830                	addi	a2,sp,24
                    ulValue = va_arg(vaArgP, unsigned long);
10001d40:	cc3e                	sw	a5,24(sp)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcBuf, ulPos);
10001d42:	01310593          	addi	a1,sp,19
10001d46:	1068                	addi	a0,sp,44
10001d48:	cb3fe0ef          	jal	100009fa <print_string_to_buf>
                    break;
10001d4c:	a891                	j	10001da0 <log_printf+0x1bc>
                    ulValue = va_arg(vaArgP, unsigned long);
10001d4e:	00478493          	addi	s1,a5,4
10001d52:	439c                	lw	a5,0(a5)
                    if((long)ulValue < 0)
10001d54:	0407dd63          	bgez	a5,10001dae <log_printf+0x1ca>
                        ulValue = -(long)ulValue;
10001d58:	40f007b3          	neg	a5,a5
                        ulNeg = 1;
10001d5c:	4605                	li	a2,1
                    ulBase = 10;
10001d5e:	4729                	li	a4,10
10001d60:	bf0d                	j	10001c92 <log_printf+0xae>
                    pcStr = va_arg(vaArgP, char *);
10001d62:	4390                	lw	a2,0(a5)
10001d64:	00478493          	addi	s1,a5,4
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
10001d68:	4681                	li	a3,0
10001d6a:	00d607b3          	add	a5,a2,a3
10001d6e:	0007c783          	lbu	a5,0(a5)
10001d72:	eb8d                	bnez	a5,10001da4 <log_printf+0x1c0>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcStr, ulIdx);
10001d74:	01310593          	addi	a1,sp,19
10001d78:	1068                	addi	a0,sp,44
10001d7a:	c436                	sw	a3,8(sp)
10001d7c:	c7ffe0ef          	jal	100009fa <print_string_to_buf>
                    if(ulCount > ulIdx)
10001d80:	46a2                	lw	a3,8(sp)
10001d82:	0086ff63          	bgeu	a3,s0,10001da0 <log_printf+0x1bc>
                        ulCount -= ulIdx;
10001d86:	8c15                	sub	s0,s0,a3
                            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)" ", 1);
10001d88:	10007637          	lui	a2,0x10007
10001d8c:	4685                	li	a3,1
10001d8e:	c3860613          	addi	a2,a2,-968 # 10006c38 <sens.7+0x18>
10001d92:	01310593          	addi	a1,sp,19
10001d96:	1068                	addi	a0,sp,44
10001d98:	147d                	addi	s0,s0,-1
10001d9a:	c61fe0ef          	jal	100009fa <print_string_to_buf>
                        while(ulCount--)
10001d9e:	f46d                	bnez	s0,10001d88 <log_printf+0x1a4>
                        pcBuf[ulPos++] = '-';
10001da0:	87a6                	mv	a5,s1
10001da2:	b595                	j	10001c06 <log_printf+0x22>
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
10001da4:	0685                	addi	a3,a3,1
10001da6:	b7d1                	j	10001d6a <log_printf+0x186>
                    ulValue = va_arg(vaArgP, unsigned long);
10001da8:	00478493          	addi	s1,a5,4
10001dac:	439c                	lw	a5,0(a5)
                        ulNeg = 0;
10001dae:	4601                	li	a2,0
10001db0:	b77d                	j	10001d5e <log_printf+0x17a>
                    ulValue = va_arg(vaArgP, unsigned long);
10001db2:	00478493          	addi	s1,a5,4
                     HexFormat='x';
10001db6:	07800713          	li	a4,120
                    ulValue = va_arg(vaArgP, unsigned long);
10001dba:	439c                	lw	a5,0(a5)
                     HexFormat='x';
10001dbc:	bdc1                	j	10001c8c <log_printf+0xa8>
                        ulIdx *= ulBase, ulCount--)
10001dbe:	147d                	addi	s0,s0,-1
10001dc0:	85aa                	mv	a1,a0
10001dc2:	bdd1                	j	10001c96 <log_printf+0xb2>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
10001dc4:	02b7d533          	divu	a0,a5,a1
10001dc8:	4292                	lw	t0,4(sp)
10001dca:	02e57533          	remu	a0,a0,a4
10001dce:	00829d63          	bne	t0,s0,10001de8 <log_printf+0x204>
10001dd2:	9532                	add	a0,a0,a2
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
10001dd4:	00054503          	lbu	a0,0(a0)
10001dd8:	00d302b3          	add	t0,t1,a3
10001ddc:	0685                	addi	a3,a3,1
10001dde:	00a28023          	sb	a0,0(t0)
                    for(; ulIdx; ulIdx /= ulBase)
10001de2:	02e5d5b3          	divu	a1,a1,a4
10001de6:	b735                	j	10001d12 <log_printf+0x12e>
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
10001de8:	951e                	add	a0,a0,t2
10001dea:	b7ed                	j	10001dd4 <log_printf+0x1f0>
10001dec:	c43e                	sw	a5,8(sp)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format - 1, 1);
10001dee:	4685                	li	a3,1
10001df0:	01310593          	addi	a1,sp,19
10001df4:	1068                	addi	a0,sp,44
10001df6:	c05fe0ef          	jal	100009fa <print_string_to_buf>
10001dfa:	47a2                	lw	a5,8(sp)
                        pcBuf[ulPos++] = '-';
10001dfc:	84be                	mv	s1,a5
10001dfe:	b74d                	j	10001da0 <log_printf+0x1bc>
        if(ulIdx>0)
10001e00:	e2069ce3          	bnez	a3,10001c38 <log_printf+0x54>
            format++;
10001e04:	00140613          	addi	a2,s0,1
            cFill = ' ';
10001e08:	02000393          	li	t2,32
            ulCount = 0;
10001e0c:	4401                	li	s0,0
           switch(*format++)
10001e0e:	07a00693          	li	a3,122
10001e12:	06200593          	li	a1,98
10001e16:	00160713          	addi	a4,a2,1
10001e1a:	c03a                	sw	a4,0(sp)
10001e1c:	00064703          	lbu	a4,0(a2)
10001e20:	02e6e063          	bltu	a3,a4,10001e40 <log_printf+0x25c>
10001e24:	e2e5eee3          	bltu	a1,a4,10001c60 <log_printf+0x7c>
10001e28:	03900513          	li	a0,57
10001e2c:	e4e569e3          	bltu	a0,a4,10001c7e <log_printf+0x9a>
10001e30:	02f00513          	li	a0,47
10001e34:	eee562e3          	bltu	a0,a4,10001d18 <log_printf+0x134>
10001e38:	02500693          	li	a3,37
10001e3c:	fad708e3          	beq	a4,a3,10001dec <log_printf+0x208>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)"ERROR", 5);
10001e40:	10007637          	lui	a2,0x10007
10001e44:	c43e                	sw	a5,8(sp)
10001e46:	4695                	li	a3,5
10001e48:	c6460613          	addi	a2,a2,-924 # 10006c64 <sens.7+0x44>
10001e4c:	b755                	j	10001df0 <log_printf+0x20c>

10001e4e <recheck_start>:

/* back = 측정 뒤 야간이면 돌아갈 상태 (LAMP_ON / LAMP_STANDBY) */
static void recheck_start(lamp_state_t back)
{
10001e4e:	1151                	addi	sp,sp,-12
10001e50:	c222                	sw	s0,4(sp)
10001e52:	20002437          	lui	s0,0x20002
10001e56:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
#if (DIAG_LOG)
    log_printf("[%d] LUX recheck: %s lit %ds, last lux:%d th:%d\n", NOW() / 1000U,
10001e5a:	444c                	lw	a1,12(s0)
10001e5c:	3e800793          	li	a5,1000
{
10001e60:	c026                	sw	s1,0(sp)
    log_printf("[%d] LUX recheck: %s lit %ds, last lux:%d th:%d\n", NOW() / 1000U,
10001e62:	02f5d5b3          	divu	a1,a1,a5
               state == LAMP_ON ? "ON" : (state == LAMP_SEQ ? "BOOT" : "STBY"), lit_s, dev_ls_mv(), cfg.lux_mv);
10001e66:	401c                	lw	a5,0(s0)
{
10001e68:	c406                	sw	ra,8(sp)
    log_printf("[%d] LUX recheck: %s lit %ds, last lux:%d th:%d\n", NOW() / 1000U,
10001e6a:	4709                	li	a4,2
{
10001e6c:	84aa                	mv	s1,a0
    log_printf("[%d] LUX recheck: %s lit %ds, last lux:%d th:%d\n", NOW() / 1000U,
10001e6e:	06e78263          	beq	a5,a4,10001ed2 <recheck_start+0x84>
               state == LAMP_ON ? "ON" : (state == LAMP_SEQ ? "BOOT" : "STBY"), lit_s, dev_ls_mv(), cfg.lux_mv);
10001e72:	4711                	li	a4,4
10001e74:	06e79463          	bne	a5,a4,10001edc <recheck_start+0x8e>
10001e78:	10007637          	lui	a2,0x10007
10001e7c:	c7060613          	addi	a2,a2,-912 # 10006c70 <sens.7+0x50>
    log_printf("[%d] LUX recheck: %s lit %ds, last lux:%d th:%d\n", NOW() / 1000U,
10001e80:	02c45783          	lhu	a5,44(s0)
10001e84:	49842703          	lw	a4,1176(s0)
10001e88:	4cc42683          	lw	a3,1228(s0)
10001e8c:	10007537          	lui	a0,0x10007
10001e90:	c8050513          	addi	a0,a0,-896 # 10006c80 <sens.7+0x60>
10001e94:	3b81                	jal	10001be4 <log_printf>
#endif
    rc_prev = back;
    recheck_due = 0;
    duty_now(0);
10001e96:	4501                	li	a0,0
    rc_prev = back;
10001e98:	4c942823          	sw	s1,1232(s0)
    recheck_due = 0;
10001e9c:	3e040aa3          	sb	zero,1013(s0)
    duty_now(0);
10001ea0:	86dfe0ef          	jal	1000070c <duty_now>
    set_state(LAMP_RECHECK);
10001ea4:	4515                	li	a0,5
10001ea6:	a0efe0ef          	jal	100000b4 <set_state>
    blank_start();                                  /* 빛이 바뀌는 것에 레이더가 반응하지 않게 */
10001eaa:	a2efe0ef          	jal	100000d8 <blank_start>
    fresh = 0;
10001eae:	00040223          	sb	zero,4(s0)
    fresh_done = 0;
10001eb2:	000402a3          	sb	zero,5(s0)
    fresh = 1;
10001eb6:	4785                	li	a5,1
    fresh_n = 0;
10001eb8:	4c040a23          	sb	zero,1236(s0)
    tick_div = 0;
10001ebc:	4c040e23          	sb	zero,1244(s0)
    fresh = 1;
10001ec0:	00f40223          	sb	a5,4(s0)
    dev_ls_fresh_start();
}
10001ec4:	40a2                	lw	ra,8(sp)
    fresh_sum = 0;
10001ec6:	4c042c23          	sw	zero,1240(s0)
10001eca:	4412                	lw	s0,4(sp)
10001ecc:	4482                	lw	s1,0(sp)
10001ece:	0131                	addi	sp,sp,12
10001ed0:	8082                	ret
    log_printf("[%d] LUX recheck: %s lit %ds, last lux:%d th:%d\n", NOW() / 1000U,
10001ed2:	10007637          	lui	a2,0x10007
10001ed6:	c6c60613          	addi	a2,a2,-916 # 10006c6c <sens.7+0x4c>
10001eda:	b75d                	j	10001e80 <recheck_start+0x32>
               state == LAMP_ON ? "ON" : (state == LAMP_SEQ ? "BOOT" : "STBY"), lit_s, dev_ls_mv(), cfg.lux_mv);
10001edc:	10007637          	lui	a2,0x10007
10001ee0:	c7860613          	addi	a2,a2,-904 # 10006c78 <sens.7+0x58>
10001ee4:	bf71                	j	10001e80 <recheck_start+0x32>

10001ee6 <motion>:
{
10001ee6:	1101                	addi	sp,sp,-32
10001ee8:	cc22                	sw	s0,24(sp)
void lamp_led_motion(void) { det_flag = 1; det_t = NOW(); }
10001eea:	20002437          	lui	s0,0x20002
10001eee:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
10001ef2:	ce06                	sw	ra,28(sp)
10001ef4:	4785                	li	a5,1
10001ef6:	4448                	lw	a0,12(s0)
10001ef8:	02f40e23          	sb	a5,60(s0)
    if (!detect_valid || ELAPSED(detect_t, 1000000U)) detect_count++;
10001efc:	4dd44783          	lbu	a5,1245(s0)
10001f00:	c028                	sw	a0,64(s0)
10001f02:	cb99                	beqz	a5,10001f18 <motion+0x32>
10001f04:	4e042703          	lw	a4,1248(s0)
10001f08:	000f47b7          	lui	a5,0xf4
10001f0c:	23f78793          	addi	a5,a5,575 # f423f <__ROM_SIZE+0xb423f>
10001f10:	40e50733          	sub	a4,a0,a4
10001f14:	00e7f763          	bgeu	a5,a4,10001f22 <motion+0x3c>
10001f18:	4c645783          	lhu	a5,1222(s0)
10001f1c:	0785                	addi	a5,a5,1
10001f1e:	4cf41323          	sh	a5,1222(s0)
    detect_valid = 1;
10001f22:	4785                	li	a5,1
10001f24:	4cf40ea3          	sb	a5,1245(s0)
    detect_t = NOW();
10001f28:	48040793          	addi	a5,s0,1152
    log_printf("[%d] DET e:%d thr:%d sens:%d tx:%d send:%d\n", NOW() / 1000U, diag_energy, diag_thr,
10001f2c:	53f0                	lw	a2,100(a5)
10001f2e:	57b4                	lw	a3,104(a5)
10001f30:	d3a8                	sw	a0,96(a5)
uint32_t group_diag_ms_since_tx(void) { return diag_tx_n ? (uint32_t)(NOW() - diag_tx_t) / 1000U : 999999U; }
10001f32:	44042783          	lw	a5,1088(s0)
10001f36:	3e800313          	li	t1,1000
10001f3a:	026555b3          	divu	a1,a0,t1
10001f3e:	5018                	lw	a4,32(s0)
10001f40:	0c078d63          	beqz	a5,1000201a <motion+0x134>
10001f44:	43c42783          	lw	a5,1084(s0)
10001f48:	40f507b3          	sub	a5,a0,a5
10001f4c:	0267d7b3          	divu	a5,a5,t1
10001f50:	ca3e                	sw	a5,20(sp)
10001f52:	c83a                	sw	a4,16(sp)
10001f54:	c636                	sw	a3,12(sp)
10001f56:	c432                	sw	a2,8(sp)
10001f58:	c22e                	sw	a1,4(sp)
               cfg.sens, group_diag_ms_since_tx(), lamp_motion_allowed());
10001f5a:	992fe0ef          	jal	100000ec <lamp_motion_allowed>
    log_printf("[%d] DET e:%d thr:%d sens:%d tx:%d send:%d\n", NOW() / 1000U, diag_energy, diag_thr,
10001f5e:	47d2                	lw	a5,20(sp)
10001f60:	4742                	lw	a4,16(sp)
10001f62:	46b2                	lw	a3,12(sp)
10001f64:	4622                	lw	a2,8(sp)
10001f66:	4592                	lw	a1,4(sp)
10001f68:	c02a                	sw	a0,0(sp)
10001f6a:	10007537          	lui	a0,0x10007
10001f6e:	cb450513          	addi	a0,a0,-844 # 10006cb4 <sens.7+0x94>
10001f72:	398d                	jal	10001be4 <log_printf>
    if (!lamp_motion_allowed()) return;
10001f74:	978fe0ef          	jal	100000ec <lamp_motion_allowed>
10001f78:	c555                	beqz	a0,10002024 <motion+0x13e>
static uint8_t active(void) { return (cfg.flags & FL_CHASE) && my_pos() != 0; }
10001f7a:	01d44783          	lbu	a5,29(s0)
}

uint32_t chase_motion_payload(void)
{
    uint32_t pos, chk;
    if (!active()) return 0;
10001f7e:	4701                	li	a4,0
static uint8_t active(void) { return (cfg.flags & FL_CHASE) && my_pos() != 0; }
10001f80:	0207f693          	andi	a3,a5,32
10001f84:	ce81                	beqz	a3,10001f9c <motion+0xb6>
static uint8_t my_pos(void) { return cfg.flags & FL_POS; }
10001f86:	8bfd                	andi	a5,a5,31
static uint8_t active(void) { return (cfg.flags & FL_CHASE) && my_pos() != 0; }
10001f88:	cb91                	beqz	a5,10001f9c <motion+0xb6>
    pos = my_pos();
    chk = pos ^ 0x3CU;
10001f8a:	03c7c713          	xori	a4,a5,60
    return ((uint32_t)WAVE_MARK << 24) | (pos << 16) | (chk << 8) | chk;
10001f8e:	07c2                	slli	a5,a5,0x10
10001f90:	8fd9                	or	a5,a5,a4
10001f92:	0722                	slli	a4,a4,0x8
10001f94:	8fd9                	or	a5,a5,a4
10001f96:	c5000737          	lui	a4,0xc5000
10001f9a:	8f5d                	or	a4,a4,a5
10001f9c:	c43a                	sw	a4,8(sp)
    ble_group_busy();
10001f9e:	d02fe0ef          	jal	100004a0 <ble_group_busy>
    frame_fill(tx_motion, cfg.group, new_id(PKT_MOTION), PKT_MOTION, payload, 0);
10001fa2:	02e44583          	lbu	a1,46(s0)
10001fa6:	4509                	li	a0,2
10001fa8:	c22e                	sw	a1,4(sp)
10001faa:	be2fe0ef          	jal	1000038c <new_id>
10001fae:	4592                	lw	a1,4(sp)
10001fb0:	4722                	lw	a4,8(sp)
10001fb2:	862a                	mv	a2,a0
10001fb4:	4689                	li	a3,2
10001fb6:	4ec40513          	addi	a0,s0,1260
10001fba:	4781                	li	a5,0
10001fbc:	8e8ff0ef          	jal	100010a4 <frame_fill>
    GRP_COUNT(cnt_tx_motion);
10001fc0:	51445783          	lhu	a5,1300(s0)
    tx_motion[24] = SEQ_MARK;
10001fc4:	fa500713          	li	a4,-91
10001fc8:	50e40223          	sb	a4,1284(s0)
    GRP_COUNT(cnt_tx_motion);
10001fcc:	0785                	addi	a5,a5,1
10001fce:	50f41a23          	sh	a5,1300(s0)
    tx_seq++;
10001fd2:	51645783          	lhu	a5,1302(s0)
10001fd6:	0785                	addi	a5,a5,1
10001fd8:	07c2                	slli	a5,a5,0x10
10001fda:	83c1                	srli	a5,a5,0x10
    tx_motion[25] = (uint8_t)(tx_seq >> 8);
10001fdc:	0087d713          	srli	a4,a5,0x8
    tx_seq++;
10001fe0:	50f41b23          	sh	a5,1302(s0)
    tx_motion[26] = (uint8_t)tx_seq;
10001fe4:	50f40323          	sb	a5,1286(s0)
    frame_send(tx_motion);
10001fe8:	200027b7          	lui	a5,0x20002
10001fec:	1c078513          	addi	a0,a5,448 # 200021c0 <tx_motion>
    tx_motion[25] = (uint8_t)(tx_seq >> 8);
10001ff0:	50e402a3          	sb	a4,1285(s0)
    resend_start(&rs_motion, 40);
10001ff4:	20000437          	lui	s0,0x20000
    frame_send(tx_motion);
10001ff8:	827ff0ef          	jal	1000181e <frame_send>
    resend_start(&rs_motion, 40);
10001ffc:	0c040413          	addi	s0,s0,192 # 200000c0 <floor_hold>
10002000:	05c40513          	addi	a0,s0,92
10002004:	02800593          	li	a1,40
10002008:	bbefe0ef          	jal	100003c6 <resend_start>
1000200c:	47a1                	li	a5,8
1000200e:	c01c                	sw	a5,0(s0)
}
10002010:	4462                	lw	s0,24(sp)
10002012:	40f2                	lw	ra,28(sp)
10002014:	6105                	addi	sp,sp,32
    go_on();
10002016:	f76fe06f          	j	1000078c <go_on>
uint32_t group_diag_ms_since_tx(void) { return diag_tx_n ? (uint32_t)(NOW() - diag_tx_t) / 1000U : 999999U; }
1000201a:	000f47b7          	lui	a5,0xf4
1000201e:	23f78793          	addi	a5,a5,575 # f423f <__ROM_SIZE+0xb423f>
10002022:	b73d                	j	10001f50 <motion+0x6a>
10002024:	40f2                	lw	ra,28(sp)
10002026:	4462                	lw	s0,24(sp)
10002028:	6105                	addi	sp,sp,32
1000202a:	8082                	ret

1000202c <status_request>:
{
1000202c:	1151                	addi	sp,sp,-12
1000202e:	c222                	sw	s0,4(sp)
10002030:	20002437          	lui	s0,0x20002
10002034:	c026                	sw	s1,0(sp)
10002036:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
1000203a:	c406                	sw	ra,8(sp)
    if (!tx_on) {
1000203c:	51844783          	lbu	a5,1304(s0)
10002040:	4444                	lw	s1,12(s0)
10002042:	e39d                	bnez	a5,10002068 <status_request+0x3c>
        log_printf("[%d] BLE status tx on\n", NOW() / 1000U);
10002044:	3e800593          	li	a1,1000
10002048:	02b4d5b3          	divu	a1,s1,a1
1000204c:	10007537          	lui	a0,0x10007
        tx_on = 1;
10002050:	4785                	li	a5,1
        log_printf("[%d] BLE status tx on\n", NOW() / 1000U);
10002052:	ce050513          	addi	a0,a0,-800 # 10006ce0 <sens.7+0xc0>
        tx_on = 1;
10002056:	50f40c23          	sb	a5,1304(s0)
        log_printf("[%d] BLE status tx on\n", NOW() / 1000U);
1000205a:	3669                	jal	10001be4 <log_printf>
    tx_req_t = NOW();
1000205c:	50942e23          	sw	s1,1308(s0)
    if (now) tx_now = 1;
10002060:	4785                	li	a5,1
10002062:	52f40023          	sb	a5,1312(s0)
}
10002066:	a021                	j	1000206e <status_request+0x42>
    tx_req_t = NOW();
10002068:	50942e23          	sw	s1,1308(s0)
    if (now) tx_now = 1;
1000206c:	f975                	bnez	a0,10002060 <status_request+0x34>
}
1000206e:	40a2                	lw	ra,8(sp)
10002070:	4412                	lw	s0,4(sp)
10002072:	4482                	lw	s1,0(sp)
10002074:	0131                	addi	sp,sp,12
10002076:	8082                	ret

10002078 <key_apply>:
    switch (key) {
10002078:	47fd                	li	a5,31
1000207a:	2aa7e063          	bltu	a5,a0,1000231a <key_apply+0x2a2>
1000207e:	100067b7          	lui	a5,0x10006
10002082:	77078793          	addi	a5,a5,1904 # 10006770 <memcmp+0xde>
10002086:	050a                	slli	a0,a0,0x2
10002088:	953e                	add	a0,a0,a5
1000208a:	411c                	lw	a5,0(a0)
{
1000208c:	1151                	addi	sp,sp,-12
1000208e:	c406                	sw	ra,8(sp)
10002090:	c222                	sw	s0,4(sp)
    switch (key) {
10002092:	8782                	jr	a5
    case 0x00: cfg.group = 1; relay = 0; break;
10002094:	200027b7          	lui	a5,0x20002
10002098:	4705                	li	a4,1
    case 0x01: cfg.group = 2; relay = 0; break;
1000209a:	d0e78123          	sb	a4,-766(a5) # 20001d02 <cfg+0x12>
    case 0x00: cfg.group = 1; relay = 0; break;
1000209e:	4501                	li	a0,0
100020a0:	c02a                	sw	a0,0(sp)
    settings_save();
100020a2:	ca8ff0ef          	jal	1000154a <settings_save>
100020a6:	4502                	lw	a0,0(sp)
    return relay;
100020a8:	ac39                	j	100022c6 <key_apply+0x24e>
    case 0x01: cfg.group = 2; relay = 0; break;
100020aa:	200027b7          	lui	a5,0x20002
100020ae:	4709                	li	a4,2
100020b0:	b7ed                	j	1000209a <key_apply+0x22>
    case 0x04: cfg.group = 3; relay = 0; break;
100020b2:	200027b7          	lui	a5,0x20002
100020b6:	470d                	li	a4,3
100020b8:	b7cd                	j	1000209a <key_apply+0x22>
    case 0x05: cfg.group = 4; relay = 0; break;
100020ba:	200027b7          	lui	a5,0x20002
100020be:	4711                	li	a4,4
100020c0:	bfe9                	j	1000209a <key_apply+0x22>
        cfg.on_pct = ON_PCT_KEY_02;
100020c2:	200027b7          	lui	a5,0x20002
100020c6:	06400713          	li	a4,100
100020ca:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
100020ce:	00e78f23          	sb	a4,30(a5)
        if (press == PRESS_LONG) cfg.flags |= FL_FADE;
100020d2:	4709                	li	a4,2
100020d4:	00e59863          	bne	a1,a4,100020e4 <key_apply+0x6c>
100020d8:	01d7c703          	lbu	a4,29(a5)
100020dc:	04076713          	ori	a4,a4,64
100020e0:	00e78ea3          	sb	a4,29(a5)
    uint8_t relay = 1;
100020e4:	4505                	li	a0,1
100020e6:	bf6d                	j	100020a0 <key_apply+0x28>
        cfg.on_pct = ON_PCT_KEY_06;
100020e8:	200027b7          	lui	a5,0x20002
100020ec:	03200713          	li	a4,50
100020f0:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
100020f4:	00e78f23          	sb	a4,30(a5)
        if (press == PRESS_LONG) cfg.flags &= (uint8_t)~FL_FADE;
100020f8:	4709                	li	a4,2
100020fa:	fee595e3          	bne	a1,a4,100020e4 <key_apply+0x6c>
100020fe:	01d7c703          	lbu	a4,29(a5)
10002102:	fbf77713          	andi	a4,a4,-65
10002106:	bfe9                	j	100020e0 <key_apply+0x68>
    case 0x08: cfg.sens = SENS_KEY_08; break;
10002108:	67d1                	lui	a5,0x14
1000210a:	20002737          	lui	a4,0x20002
1000210e:	88078793          	addi	a5,a5,-1920 # 13880 <driver_gpio.c.1312add3+0x1b82>
    case 0x0D: cfg.sens = (press == PRESS_LONG) ? SENS_KEY_0D_LONG : SENS_KEY_0D; break;
10002112:	cef72a23          	sw	a5,-780(a4) # 20001cf4 <cfg+0x4>
10002116:	b7f9                	j	100020e4 <key_apply+0x6c>
    case 0x09: cfg.sens = SENS_KEY_09; break;
10002118:	67bd                	lui	a5,0xf
1000211a:	20002737          	lui	a4,0x20002
1000211e:	a6078793          	addi	a5,a5,-1440 # ea60 <driver_clkcal.c.db9fd763+0xd22>
10002122:	bfc5                	j	10002112 <key_apply+0x9a>
    case 0x0C: cfg.sens = SENS_KEY_0C; break;
10002124:	679d                	lui	a5,0x7
10002126:	20002737          	lui	a4,0x20002
1000212a:	53078793          	addi	a5,a5,1328 # 7530 <__RAM_SIZE+0x3530>
1000212e:	b7d5                	j	10002112 <key_apply+0x9a>
    case 0x0D: cfg.sens = (press == PRESS_LONG) ? SENS_KEY_0D_LONG : SENS_KEY_0D; break;
10002130:	4789                	li	a5,2
10002132:	00f59863          	bne	a1,a5,10002142 <key_apply+0xca>
10002136:	6795                	lui	a5,0x5
10002138:	e2078793          	addi	a5,a5,-480 # 4e20 <__RAM_SIZE+0xe20>
1000213c:	20002737          	lui	a4,0x20002
10002140:	bfc9                	j	10002112 <key_apply+0x9a>
10002142:	6799                	lui	a5,0x6
10002144:	1a878793          	addi	a5,a5,424 # 61a8 <__RAM_SIZE+0x21a8>
10002148:	bfd5                	j	1000213c <key_apply+0xc4>
    case 0x0A: cfg.standby_pct = STANDBY_PCT_KEY_0A; break;
1000214a:	200027b7          	lui	a5,0x20002
1000214e:	ce0789a3          	sb	zero,-781(a5) # 20001cf3 <cfg+0x3>
10002152:	bf49                	j	100020e4 <key_apply+0x6c>
        if (press == PRESS_LONG) cfg_chase_ms = CHASE_STEP_KEY_0B_LONG;
10002154:	4789                	li	a5,2
10002156:	00f59963          	bne	a1,a5,10002168 <key_apply+0xf0>
1000215a:	200007b7          	lui	a5,0x20000
1000215e:	19000713          	li	a4,400
        cfg_chase_ms = CHASE_STEP_MS;       /* V1.7.1 : 순차 점등 간격도 300 ms 로 */
10002162:	0ce79223          	sh	a4,196(a5) # 200000c4 <cfg_chase_ms>
        break;
10002166:	bfbd                	j	100020e4 <key_apply+0x6c>
        else                     cfg.standby_pct = STANDBY_PCT_KEY_0B;
10002168:	200027b7          	lui	a5,0x20002
1000216c:	4729                	li	a4,10
        else                     cfg.standby_pct = STANDBY_PCT_KEY_0F;
1000216e:	cee789a3          	sb	a4,-781(a5) # 20001cf3 <cfg+0x3>
10002172:	bf8d                	j	100020e4 <key_apply+0x6c>
    case 0x0E: cfg.standby_pct = STANDBY_PCT_KEY_0E; break;
10002174:	200027b7          	lui	a5,0x20002
10002178:	4751                	li	a4,20
1000217a:	bfd5                	j	1000216e <key_apply+0xf6>
        if (press == PRESS_LONG) cfg_chase_ms = CHASE_STEP_KEY_0F_LONG;
1000217c:	4789                	li	a5,2
1000217e:	00f59763          	bne	a1,a5,1000218c <key_apply+0x114>
10002182:	200007b7          	lui	a5,0x20000
10002186:	1f400713          	li	a4,500
1000218a:	bfe1                	j	10002162 <key_apply+0xea>
        else                     cfg.standby_pct = STANDBY_PCT_KEY_0F;
1000218c:	200027b7          	lui	a5,0x20002
10002190:	4779                	li	a4,30
10002192:	bff1                	j	1000216e <key_apply+0xf6>
    if (press == PRESS_SHORT)     cfg.hold_ms = short_s * 1000U;
10002194:	4785                	li	a5,1
10002196:	00f59a63          	bne	a1,a5,100021aa <key_apply+0x132>
1000219a:	6789                	lui	a5,0x2
1000219c:	20002737          	lui	a4,0x20002
100021a0:	71078793          	addi	a5,a5,1808 # 2710 <__STACK_SIZE+0x2310>
    else if (press == PRESS_LONG) cfg.hold_ms = long_s * 1000U;
100021a4:	cef72c23          	sw	a5,-776(a4) # 20001cf8 <cfg+0x8>
100021a8:	bf35                	j	100020e4 <key_apply+0x6c>
100021aa:	4789                	li	a5,2
100021ac:	f2f59ce3          	bne	a1,a5,100020e4 <key_apply+0x6c>
100021b0:	200027b7          	lui	a5,0x20002
100021b4:	7d000713          	li	a4,2000
100021b8:	cee7ac23          	sw	a4,-776(a5) # 20001cf8 <cfg+0x8>
100021bc:	b725                	j	100020e4 <key_apply+0x6c>
    if (press == PRESS_SHORT)     cfg.hold_ms = short_s * 1000U;
100021be:	4785                	li	a5,1
100021c0:	00f59863          	bne	a1,a5,100021d0 <key_apply+0x158>
100021c4:	6795                	lui	a5,0x5
100021c6:	20002737          	lui	a4,0x20002
100021ca:	e2078793          	addi	a5,a5,-480 # 4e20 <__RAM_SIZE+0xe20>
100021ce:	bfd9                	j	100021a4 <key_apply+0x12c>
    else if (press == PRESS_LONG) cfg.hold_ms = long_s * 1000U;
100021d0:	4789                	li	a5,2
100021d2:	f0f599e3          	bne	a1,a5,100020e4 <key_apply+0x6c>
100021d6:	0002c7b7          	lui	a5,0x2c
100021da:	20002737          	lui	a4,0x20002
100021de:	f2078793          	addi	a5,a5,-224 # 2bf20 <hal_clock.c.08a0a252+0xf760>
100021e2:	b7c9                	j	100021a4 <key_apply+0x12c>
    if (press == PRESS_SHORT)     cfg.hold_ms = short_s * 1000U;
100021e4:	4785                	li	a5,1
100021e6:	00f59863          	bne	a1,a5,100021f6 <key_apply+0x17e>
100021ea:	679d                	lui	a5,0x7
100021ec:	20002737          	lui	a4,0x20002
100021f0:	53078793          	addi	a5,a5,1328 # 7530 <__RAM_SIZE+0x3530>
100021f4:	bf45                	j	100021a4 <key_apply+0x12c>
    else if (press == PRESS_LONG) cfg.hold_ms = long_s * 1000U;
100021f6:	4789                	li	a5,2
100021f8:	eef596e3          	bne	a1,a5,100020e4 <key_apply+0x6c>
100021fc:	000497b7          	lui	a5,0x49
10002200:	20002737          	lui	a4,0x20002
10002204:	3e078793          	addi	a5,a5,992 # 493e0 <__ROM_SIZE+0x93e0>
10002208:	bf71                	j	100021a4 <key_apply+0x12c>
    if (press == PRESS_SHORT)     cfg.hold_ms = short_s * 1000U;
1000220a:	4785                	li	a5,1
1000220c:	00f59863          	bne	a1,a5,1000221c <key_apply+0x1a4>
10002210:	67bd                	lui	a5,0xf
10002212:	20002737          	lui	a4,0x20002
10002216:	a6078793          	addi	a5,a5,-1440 # ea60 <driver_clkcal.c.db9fd763+0xd22>
1000221a:	b769                	j	100021a4 <key_apply+0x12c>
    else if (press == PRESS_LONG) cfg.hold_ms = long_s * 1000U;
1000221c:	4789                	li	a5,2
1000221e:	ecf593e3          	bne	a1,a5,100020e4 <key_apply+0x6c>
10002222:	000927b7          	lui	a5,0x92
10002226:	20002737          	lui	a4,0x20002
1000222a:	7c078793          	addi	a5,a5,1984 # 927c0 <__ROM_SIZE+0x527c0>
1000222e:	bf9d                	j	100021a4 <key_apply+0x12c>
    case 0x12: cfg.lux_mv = LUX_KEY_12; break;
10002230:	6785                	lui	a5,0x1
10002232:	20002737          	lui	a4,0x20002
10002236:	ba478793          	addi	a5,a5,-1116 # ba4 <__STACK_SIZE+0x7a4>
    case 0x16: cfg.lux_mv = LUX_KEY_16; break;
1000223a:	d0f71023          	sh	a5,-768(a4) # 20001d00 <cfg+0x10>
1000223e:	b55d                	j	100020e4 <key_apply+0x6c>
    case 0x13: cfg.lux_mv = LUX_KEY_13; break;
10002240:	6785                	lui	a5,0x1
10002242:	20002737          	lui	a4,0x20002
10002246:	c3078793          	addi	a5,a5,-976 # c30 <__STACK_SIZE+0x830>
1000224a:	bfc5                	j	1000223a <key_apply+0x1c2>
    case 0x16: cfg.lux_mv = LUX_KEY_16; break;
1000224c:	6785                	lui	a5,0x1
1000224e:	20002737          	lui	a4,0x20002
10002252:	9f678793          	addi	a5,a5,-1546 # 9f6 <__STACK_SIZE+0x5f6>
10002256:	b7d5                	j	1000223a <key_apply+0x1c2>
    case 0x17: cfg.lux_mv = LUX_KEY_17; break;
10002258:	200027b7          	lui	a5,0x20002
1000225c:	d0079023          	sh	zero,-768(a5) # 20001d00 <cfg+0x10>
10002260:	b551                	j	100020e4 <key_apply+0x6c>
        cfg.mode = MODE_MANUAL;
10002262:	200027b7          	lui	a5,0x20002
10002266:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
        cfg.manual_pct = 100;
1000226a:	06400713          	li	a4,100
        cfg.mode = MODE_MANUAL;
1000226e:	00078e23          	sb	zero,28(a5)
        cfg.manual_pct = 100;
10002272:	02e787a3          	sb	a4,47(a5)
        break;
10002276:	b525                	j	1000209e <key_apply+0x26>
        cfg.mode = MODE_OFF;
10002278:	200027b7          	lui	a5,0x20002
1000227c:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
10002280:	4709                	li	a4,2
10002282:	00e78e23          	sb	a4,28(a5)
        cfg.manual_pct = 0;
10002286:	020787a3          	sb	zero,47(a5)
        break;
1000228a:	bd11                	j	1000209e <key_apply+0x26>
1000228c:	200027b7          	lui	a5,0x20002
10002290:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
        if (press == PRESS_LONG) {          /* 앱 키 등록 창. 그룹은 그대로, 키 잠금 없음 */
10002294:	4689                	li	a3,2
10002296:	47d8                	lw	a4,12(a5)
10002298:	4405                	li	s0,1
1000229a:	02d59a63          	bne	a1,a3,100022ce <key_apply+0x256>
{
    reg_open = 1;
    reg_t = NOW();
    have_bad = 0;
#if (DIAG_LOG)
    log_printf("[%d] BLE REG window open %d s\n", NOW() / 1000U, BLE_REG_WINDOW_S);
1000229e:	3e800593          	li	a1,1000
100022a2:	02b755b3          	divu	a1,a4,a1
100022a6:	10007537          	lui	a0,0x10007
100022aa:	cf850513          	addi	a0,a0,-776 # 10006cf8 <sens.7+0xd8>
100022ae:	03c00613          	li	a2,60
    reg_open = 1;
100022b2:	4c878223          	sb	s0,1220(a5)
    reg_t = NOW();
100022b6:	52e7a223          	sw	a4,1316(a5)
    have_bad = 0;
100022ba:	52078423          	sb	zero,1320(a5)
    log_printf("[%d] BLE REG window open %d s\n", NOW() / 1000U, BLE_REG_WINDOW_S);
100022be:	321d                	jal	10001be4 <log_printf>
#endif
    status_request(1);
100022c0:	8522                	mv	a0,s0
100022c2:	33ad                	jal	1000202c <status_request>
            return 0;
100022c4:	4501                	li	a0,0
}
100022c6:	40a2                	lw	ra,8(sp)
100022c8:	4412                	lw	s0,4(sp)
100022ca:	0131                	addi	sp,sp,12
100022cc:	8082                	ret
        cfg.group = GROUP_NONE;             /* 그룹 해제 */
100022ce:	56fd                	li	a3,-1
100022d0:	02d78723          	sb	a3,46(a5)
    locked = 1;
100022d4:	528784a3          	sb	s0,1321(a5)
    lock_t = NOW();
100022d8:	52e7a623          	sw	a4,1324(a5)
}
100022dc:	b3c9                	j	1000209e <key_apply+0x26>
        cfg.mode = MODE_SENSOR;
100022de:	200027b7          	lui	a5,0x20002
100022e2:	4705                	li	a4,1
100022e4:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
100022e8:	00e78e23          	sb	a4,28(a5)
        cfg.sens = (press == PRESS_LONG) ? SENS_1F_LONG : SENS_FACTORY;
100022ec:	4709                	li	a4,2
100022ee:	02e59263          	bne	a1,a4,10002312 <key_apply+0x29a>
100022f2:	6715                	lui	a4,0x5
100022f4:	e2070713          	addi	a4,a4,-480 # 4e20 <__RAM_SIZE+0xe20>
100022f8:	d398                	sw	a4,32(a5)
        cfg.standby_pct = FACTORY_STANDBY_PCT;
100022fa:	4751                	li	a4,20
100022fc:	00e78fa3          	sb	a4,31(a5)
        cfg.hold_ms = FACTORY_HOLD_S * 1000U;
10002300:	6711                	lui	a4,0x4
10002302:	a9870713          	addi	a4,a4,-1384 # 3a98 <__STACK_SIZE+0x3698>
10002306:	d3d8                	sw	a4,36(a5)
        cfg_chase_ms = CHASE_STEP_MS;       /* V1.7.1 : 순차 점등 간격도 300 ms 로 */
10002308:	200007b7          	lui	a5,0x20000
1000230c:	12c00713          	li	a4,300
10002310:	bd89                	j	10002162 <key_apply+0xea>
        cfg.sens = (press == PRESS_LONG) ? SENS_1F_LONG : SENS_FACTORY;
10002312:	6725                	lui	a4,0x9
10002314:	8b870713          	addi	a4,a4,-1864 # 88b8 <lamp.c.529b4077+0x7c8>
10002318:	b7c5                	j	100022f8 <key_apply+0x280>
            return 0;
1000231a:	4501                	li	a0,0
}
1000231c:	8082                	ret

1000231e <dispatch>:
        lamp_seq_start(SEQ_ACK, 0);
}

/* ═════════════════════════════════ 누름 판정 ═════════════════════════════════ */
static void dispatch(uint8_t press)
{
1000231e:	1101                	addi	sp,sp,-32
    pr.sent = 1;
10002320:	20002337          	lui	t1,0x20002
{
10002324:	cc22                	sw	s0,24(sp)
10002326:	ce06                	sw	ra,28(sp)
10002328:	ca26                	sw	s1,20(sp)
    pr.sent = 1;
1000232a:	cd430413          	addi	s0,t1,-812 # 20001cd4 <state>
1000232e:	4785                	li	a5,1
{
10002330:	c02a                	sw	a0,0(sp)
    pr.sent = 1;
10002332:	04f408a3          	sb	a5,81(s0)
    if (press == PRESS_LONG) pr.long_sent = 1;
10002336:	4709                	li	a4,2
10002338:	00e51463          	bne	a0,a4,10002340 <dispatch+0x22>
1000233c:	04f40a23          	sb	a5,84(s0)
    command_local(pr.code, pr.key, press);
10002340:	4c3c                	lw	a5,88(s0)
10002342:	05644483          	lbu	s1,86(s0)
10002346:	c43e                	sw	a5,8(sp)
lamp_state_t lamp_state(void) { return state; }
10002348:	401c                	lw	a5,0(s0)
1000234a:	c23e                	sw	a5,4(sp)
    return s == LAMP_SEQ ? LAMP_STANDBY : s;
1000234c:	4712                	lw	a4,4(sp)
1000234e:	4791                	li	a5,4
10002350:	00f71463          	bne	a4,a5,10002358 <dispatch+0x3a>
10002354:	478d                	li	a5,3
10002356:	c23e                	sw	a5,4(sp)
void lamp_led_remote(void) { ir_flag = 1;  ir_t = NOW(); }
10002358:	4705                	li	a4,1
1000235a:	445c                	lw	a5,12(s0)
1000235c:	04e40223          	sb	a4,68(s0)
    echo_valid = 1;
10002360:	06e40023          	sb	a4,96(s0)
    echo_press = press;
10002364:	4702                	lw	a4,0(sp)
    ext = grp_ext_match(key) && press == PRESS_SHORT;
10002366:	8526                	mv	a0,s1
10002368:	c43c                	sw	a5,72(s0)
    echo_t = NOW();
1000236a:	52f42823          	sw	a5,1328(s0)
1000236e:	c83e                	sw	a5,16(sp)
    echo_press = press;
10002370:	06e40123          	sb	a4,98(s0)
    echo_key = key;
10002374:	069400a3          	sb	s1,97(s0)
    ext = grp_ext_match(key) && press == PRESS_SHORT;
10002378:	edbfd0ef          	jal	10000252 <grp_ext_match>
1000237c:	c62a                	sw	a0,12(sp)
        cfg.group = (uint8_t)(cfg.group + grp_ext_add(key));
1000237e:	8526                	mv	a0,s1
10002380:	eadfd0ef          	jal	1000022c <grp_ext_add>
    ext = grp_ext_match(key) && press == PRESS_SHORT;
10002384:	46b2                	lw	a3,12(sp)
10002386:	47c2                	lw	a5,16(sp)
10002388:	cab1                	beqz	a3,100023dc <dispatch+0xbe>
1000238a:	4682                	lw	a3,0(sp)
1000238c:	4705                	li	a4,1
1000238e:	04e69763          	bne	a3,a4,100023dc <dispatch+0xbe>
        cfg.group = (uint8_t)(cfg.group + grp_ext_add(key));
10002392:	02e44783          	lbu	a5,46(s0)
    grp_win = 0;                                        /* 다른 키가 오면 창은 닫힘 */
10002396:	040406a3          	sb	zero,77(s0)
        cfg.group = (uint8_t)(cfg.group + grp_ext_add(key));
1000239a:	953e                	add	a0,a0,a5
1000239c:	02a40723          	sb	a0,46(s0)
        settings_save();
100023a0:	9aaff0ef          	jal	1000154a <settings_save>
        lamp_seq_start(SEQ_BOOT, 0);                    /* 확장 완료 표시 */
100023a4:	4502                	lw	a0,0(sp)
100023a6:	4581                	li	a1,0
    sync_tx.active = 0;
100023a8:	2e040823          	sb	zero,752(s0)
100023ac:	ba1fe0ef          	jal	10000f4c <lamp_seq_start>
#if (DIAG_LOG)
    /* 이 기기가 리모컨에서 직접 받은 키. press 1 = 짧게, 2 = 길게. win 1 = 그룹 5~16 선택 창 열림 */
    log_printf("[%d] KEY %x press:%d group:%d win:%d\n", NOW() / 1000U, pr.key, press, cfg.group, grp_win);
100023b0:	4448                	lw	a0,12(s0)
100023b2:	3e800593          	li	a1,1000
100023b6:	04d44783          	lbu	a5,77(s0)
100023ba:	02b555b3          	divu	a1,a0,a1
100023be:	02e44703          	lbu	a4,46(s0)
100023c2:	05644603          	lbu	a2,86(s0)
#endif
}
100023c6:	4462                	lw	s0,24(sp)
    log_printf("[%d] KEY %x press:%d group:%d win:%d\n", NOW() / 1000U, pr.key, press, cfg.group, grp_win);
100023c8:	4682                	lw	a3,0(sp)
}
100023ca:	40f2                	lw	ra,28(sp)
100023cc:	44d2                	lw	s1,20(sp)
    log_printf("[%d] KEY %x press:%d group:%d win:%d\n", NOW() / 1000U, pr.key, press, cfg.group, grp_win);
100023ce:	10007537          	lui	a0,0x10007
100023d2:	d6050513          	addi	a0,a0,-672 # 10006d60 <sens.7+0x140>
}
100023d6:	6105                	addi	sp,sp,32
    log_printf("[%d] KEY %x press:%d group:%d win:%d\n", NOW() / 1000U, pr.key, press, cfg.group, grp_win);
100023d8:	80dff06f          	j	10001be4 <log_printf>
    grp_win = 0;                                        /* 다른 키가 오면 창은 닫힘 */
100023dc:	040406a3          	sb	zero,77(s0)
    if (grp_ext_add(key) == 4U && press == PRESS_LONG) {    /* 00 01 04 05 길게 : 그룹 1~4 + 창 열기 */
100023e0:	4711                	li	a4,4
100023e2:	00e51b63          	bne	a0,a4,100023f8 <dispatch+0xda>
100023e6:	4682                	lw	a3,0(sp)
100023e8:	4709                	li	a4,2
100023ea:	00e69763          	bne	a3,a4,100023f8 <dispatch+0xda>
        grp_win = 1;
100023ee:	4705                	li	a4,1
100023f0:	04e406a3          	sb	a4,77(s0)
        grp_win_t = NOW();
100023f4:	52f42a23          	sw	a5,1332(s0)
    if (key == 0x03U || key == 0x07U) {
100023f8:	0fb4f713          	andi	a4,s1,251
100023fc:	468d                	li	a3,3
100023fe:	06d71863          	bne	a4,a3,1000246e <dispatch+0x150>
        if (press == PRESS_LONG) {                      /* 순차 점등 켬+학습 / 끔 (그룹 전체) */
10002402:	4682                	lw	a3,0(sp)
10002404:	4789                	li	a5,2
10002406:	02f69b63          	bne	a3,a5,1000243c <dispatch+0x11e>
            if (cfg.group == GROUP_NONE) return;        /* 확인 표시만 */
1000240a:	02e44683          	lbu	a3,46(s0)
1000240e:	0ff00793          	li	a5,255
10002412:	f8f68fe3          	beq	a3,a5,100023b0 <dispatch+0x92>
            pr.long_ack_done = 1;                       /* 부팅 표시가 길게 성공 표시를 대신함 */
10002416:	4505                	li	a0,1
10002418:	04a40aa3          	sb	a0,85(s0)
            if (key == 0x03U) { chase_learn_begin(); group_send_custom(SUB_LEARN, 0, 1); }
1000241c:	00e49b63          	bne	s1,a4,10002432 <dispatch+0x114>
10002420:	a54ff0ef          	jal	10001674 <chase_learn_begin>
10002424:	4581                	li	a1,0
10002426:	4505                	li	a0,1
            else              { chase_disable();     group_send_custom(SUB_OFF, 0, 1); }
10002428:	c84ff0ef          	jal	100018ac <group_send_custom.constprop.0>
            group_sync_start();
1000242c:	816fe0ef          	jal	10000442 <group_sync_start>
            return;
10002430:	b741                	j	100023b0 <dispatch+0x92>
            else              { chase_disable();     group_send_custom(SUB_OFF, 0, 1); }
10002432:	a8aff0ef          	jal	100016bc <chase_disable>
10002436:	4502                	lw	a0,0(sp)
10002438:	4581                	li	a1,0
1000243a:	b7fd                	j	10002428 <dispatch+0x10a>
        brightness_step(key == 0x03U);                  /* 짧게 : 밝기 ±5 % (그룹 전체) */
1000243c:	14f5                	addi	s1,s1,-3
1000243e:	0014b513          	seqz	a0,s1
10002442:	9e8ff0ef          	jal	1000162a <brightness_step>
        group_send_custom((key == 0x03U) ? SUB_BR_UP : SUB_BR_DN, 0, 1);
10002446:	009034b3          	snez	s1,s1
1000244a:	4581                	li	a1,0
1000244c:	00448513          	addi	a0,s1,4
10002450:	c5cff0ef          	jal	100018ac <group_send_custom.constprop.0>
            group_sync_start();
10002454:	feffd0ef          	jal	10000442 <group_sync_start>
    if (pr.press_ack && lamp_seq_running()) return;
10002458:	05344783          	lbu	a5,83(s0)
1000245c:	c399                	beqz	a5,10002462 <dispatch+0x144>
1000245e:	5c1c                	lw	a5,56(s0)
10002460:	fba1                	bnez	a5,100023b0 <dispatch+0x92>
    lamp_seq_abort();
10002462:	ccbfd0ef          	jal	1000012c <lamp_seq_abort>
    lamp_restore(prev);
10002466:	4512                	lw	a0,4(sp)
10002468:	bb1fe0ef          	jal	10001018 <lamp_restore>
1000246c:	b791                	j	100023b0 <dispatch+0x92>
        if (key_apply(key, press)) {
1000246e:	4582                	lw	a1,0(sp)
10002470:	8526                	mv	a0,s1
10002472:	c63e                	sw	a5,12(sp)
10002474:	3111                	jal	10002078 <key_apply>
10002476:	47b2                	lw	a5,12(sp)
10002478:	c551                	beqz	a0,10002504 <dispatch+0x1e6>
        log_printf("[%d] RF: no group, key not sent\n", NOW() / 1000U);
1000247a:	3e800713          	li	a4,1000
1000247e:	02e7d4b3          	divu	s1,a5,a4
    if (cfg.group == GROUP_NONE) {
10002482:	02e44703          	lbu	a4,46(s0)
10002486:	0ff00793          	li	a5,255
1000248a:	00f71a63          	bne	a4,a5,1000249e <dispatch+0x180>
        log_printf("[%d] RF: no group, key not sent\n", NOW() / 1000U);
1000248e:	10007537          	lui	a0,0x10007
10002492:	85a6                	mv	a1,s1
10002494:	d1850513          	addi	a0,a0,-744 # 10006d18 <sens.7+0xf8>
10002498:	f4cff0ef          	jal	10001be4 <log_printf>
        return;
1000249c:	bf65                	j	10002454 <dispatch+0x136>
    ble_group_busy();
1000249e:	802fe0ef          	jal	100004a0 <ble_group_busy>
    frame_fill(tx_ir, cfg.group, new_id(PKT_IR), PKT_IR, code, press);
100024a2:	02e44583          	lbu	a1,46(s0)
100024a6:	4505                	li	a0,1
100024a8:	c62e                	sw	a1,12(sp)
100024aa:	ee3fd0ef          	jal	1000038c <new_id>
100024ae:	4782                	lw	a5,0(sp)
100024b0:	4722                	lw	a4,8(sp)
100024b2:	45b2                	lw	a1,12(sp)
100024b4:	862a                	mv	a2,a0
100024b6:	20002537          	lui	a0,0x20002
100024ba:	11c50313          	addi	t1,a0,284 # 2000211c <tx_ir>
100024be:	851a                	mv	a0,t1
100024c0:	4685                	li	a3,1
100024c2:	be3fe0ef          	jal	100010a4 <frame_fill>
    GRP_COUNT(cnt_tx_key);
100024c6:	53845783          	lhu	a5,1336(s0)
    log_printf("[%d] RF TX key:%x group:%d id:%d\n", NOW() / 1000U, code, cfg.group, tx_ir[16]);
100024ca:	45844703          	lbu	a4,1112(s0)
100024ce:	02e44683          	lbu	a3,46(s0)
100024d2:	4622                	lw	a2,8(sp)
100024d4:	10007537          	lui	a0,0x10007
    GRP_COUNT(cnt_tx_key);
100024d8:	0785                	addi	a5,a5,1 # 20000001 <__VECTOR_TABLE+0x1>
    log_printf("[%d] RF TX key:%x group:%d id:%d\n", NOW() / 1000U, code, cfg.group, tx_ir[16]);
100024da:	85a6                	mv	a1,s1
100024dc:	d3c50513          	addi	a0,a0,-708 # 10006d3c <sens.7+0x11c>
    GRP_COUNT(cnt_tx_key);
100024e0:	52f41c23          	sh	a5,1336(s0)
    log_printf("[%d] RF TX key:%x group:%d id:%d\n", NOW() / 1000U, code, cfg.group, tx_ir[16]);
100024e4:	f00ff0ef          	jal	10001be4 <log_printf>
    frame_send(tx_ir);
100024e8:	20002537          	lui	a0,0x20002
100024ec:	11c50513          	addi	a0,a0,284 # 2000211c <tx_ir>
100024f0:	b2eff0ef          	jal	1000181e <frame_send>
    resend_start(&rs_ir, 20);
100024f4:	20000537          	lui	a0,0x20000
100024f8:	45d1                	li	a1,20
100024fa:	11450513          	addi	a0,a0,276 # 20000114 <rs_ir>
100024fe:	ec9fd0ef          	jal	100003c6 <resend_start>
10002502:	bf89                	j	10002454 <dispatch+0x136>
        } else if (key <= 0x05U || (key == 0x1EU && !(BLE_APP && press == PRESS_LONG))) {
10002504:	4795                	li	a5,5
10002506:	0097f963          	bgeu	a5,s1,10002518 <dispatch+0x1fa>
1000250a:	47f9                	li	a5,30
1000250c:	f4f496e3          	bne	s1,a5,10002458 <dispatch+0x13a>
10002510:	4702                	lw	a4,0(sp)
10002512:	4789                	li	a5,2
10002514:	f4f702e3          	beq	a4,a5,10002458 <dispatch+0x13a>
    sync_tx.active = 0;
10002518:	2e040823          	sb	zero,752(s0)
}
1000251c:	bf35                	j	10002458 <dispatch+0x13a>

1000251e <reject>:
{
1000251e:	1151                	addi	sp,sp,-12
10002520:	c222                	sw	s0,4(sp)
    memcpy(seen_bad, m, MSG_LEN);
10002522:	20002437          	lui	s0,0x20002
10002526:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
{
1000252a:	c026                	sw	s1,0(sp)
    memcpy(seen_bad, m, MSG_LEN);
1000252c:	4661                	li	a2,24
{
1000252e:	84ae                	mv	s1,a1
    memcpy(seen_bad, m, MSG_LEN);
10002530:	85aa                	mv	a1,a0
10002532:	53c40513          	addi	a0,s0,1340
{
10002536:	c406                	sw	ra,8(sp)
    memcpy(seen_bad, m, MSG_LEN);
10002538:	130040ef          	jal	10006668 <memcpy>
    log_printf("[%d] BLE reject:%s\n", NOW() / 1000U, why);
1000253c:	444c                	lw	a1,12(s0)
    have_bad = 1;
1000253e:	4785                	li	a5,1
10002540:	52f40423          	sb	a5,1320(s0)
    log_printf("[%d] BLE reject:%s\n", NOW() / 1000U, why);
10002544:	3e800793          	li	a5,1000
10002548:	02f5d5b3          	divu	a1,a1,a5
}
1000254c:	4412                	lw	s0,4(sp)
1000254e:	40a2                	lw	ra,8(sp)
    log_printf("[%d] BLE reject:%s\n", NOW() / 1000U, why);
10002550:	8626                	mv	a2,s1
}
10002552:	4482                	lw	s1,0(sp)
    log_printf("[%d] BLE reject:%s\n", NOW() / 1000U, why);
10002554:	10007537          	lui	a0,0x10007
10002558:	d8850513          	addi	a0,a0,-632 # 10006d88 <sens.7+0x168>
}
1000255c:	0131                	addi	sp,sp,12
    log_printf("[%d] BLE reject:%s\n", NOW() / 1000U, why);
1000255e:	e86ff06f          	j	10001be4 <log_printf>

10002562 <command>:
{
10002562:	fbc10113          	addi	sp,sp,-68
    if (!have_key)                                                  { reject(m, "no key"); return; }
10002566:	20002337          	lui	t1,0x20002
{
1000256a:	dc26                	sw	s1,56(sp)
1000256c:	c086                	sw	ra,64(sp)
1000256e:	de22                	sw	s0,60(sp)
    if (!have_key)                                                  { reject(m, "no key"); return; }
10002570:	cd430493          	addi	s1,t1,-812 # 20001cd4 <state>
10002574:	4c34c783          	lbu	a5,1219(s1)
10002578:	eb99                	bnez	a5,1000258e <command+0x2c>
1000257a:	100075b7          	lui	a1,0x10007
1000257e:	d9c58593          	addi	a1,a1,-612 # 10006d9c <sens.7+0x17c>
}
10002582:	5472                	lw	s0,60(sp)
10002584:	4086                	lw	ra,64(sp)
10002586:	54e2                	lw	s1,56(sp)
10002588:	04410113          	addi	sp,sp,68
    if ((((uint32_t)m[2] << 8) | m[3]) != store.site)               { reject(m, "site"); return; }
1000258c:	bf49                	j	1000251e <reject>
1000258e:	00254783          	lbu	a5,2(a0)
10002592:	00354703          	lbu	a4,3(a0)
10002596:	82aa                	mv	t0,a0
10002598:	07a2                	slli	a5,a5,0x8
1000259a:	8fd9                	or	a5,a5,a4
1000259c:	40c4a703          	lw	a4,1036(s1)
100025a0:	00e78763          	beq	a5,a4,100025ae <command+0x4c>
100025a4:	100075b7          	lui	a1,0x10007
100025a8:	da458593          	addi	a1,a1,-604 # 10006da4 <sens.7+0x184>
100025ac:	bfd9                	j	10002582 <command+0x20>
    uint8_t  group = m[4], op = m[9], mac[32];
100025ae:	00454783          	lbu	a5,4(a0)
    uint32_t seq = get32(&m[5]), value = get32(&m[10]);
100025b2:	0515                	addi	a0,a0,5
100025b4:	c616                	sw	t0,12(sp)
    uint8_t  group = m[4], op = m[9], mac[32];
100025b6:	c43e                	sw	a5,8(sp)
100025b8:	00454783          	lbu	a5,4(a0)
100025bc:	c23e                	sw	a5,4(sp)
    uint32_t seq = get32(&m[5]), value = get32(&m[10]);
100025be:	ef9fd0ef          	jal	100004b6 <get32>
100025c2:	42b2                	lw	t0,12(sp)
100025c4:	842a                	mv	s0,a0
100025c6:	00a28513          	addi	a0,t0,10
100025ca:	c816                	sw	t0,16(sp)
100025cc:	eebfd0ef          	jal	100004b6 <get32>
    ble_hmac(store.key, AUTH_DOMAIN_CMD, m, 16, 0, 0, mac);
100025d0:	42c2                	lw	t0,16(sp)
    uint32_t seq = get32(&m[5]), value = get32(&m[10]);
100025d2:	c62a                	sw	a0,12(sp)
    ble_hmac(store.key, AUTH_DOMAIN_CMD, m, 16, 0, 0, mac);
100025d4:	083c                	addi	a5,sp,24
100025d6:	8596                	mv	a1,t0
100025d8:	4701                	li	a4,0
100025da:	4681                	li	a3,0
100025dc:	4641                	li	a2,16
100025de:	4505                	li	a0,1
100025e0:	e7dfe0ef          	jal	1000145c <ble_hmac.constprop.0.isra.0>

int ble_auth_equal(const uint8_t *x, const uint8_t *y, uint32_t n)
{
    uint8_t d = 0;
    for (uint32_t i = 0; i < n; i++) d |= (uint8_t)(x[i] ^ y[i]);
100025e4:	42c2                	lw	t0,16(sp)
    uint8_t d = 0;
100025e6:	4681                	li	a3,0
    for (uint32_t i = 0; i < n; i++) d |= (uint8_t)(x[i] ^ y[i]);
100025e8:	4701                	li	a4,0
100025ea:	45a1                	li	a1,8
100025ec:	083c                	addi	a5,sp,24
100025ee:	00e78633          	add	a2,a5,a4
100025f2:	00e28533          	add	a0,t0,a4
100025f6:	00064603          	lbu	a2,0(a2)
100025fa:	01054503          	lbu	a0,16(a0)
100025fe:	0705                	addi	a4,a4,1
10002600:	8e29                	xor	a2,a2,a0
10002602:	8ed1                	or	a3,a3,a2
10002604:	feb715e3          	bne	a4,a1,100025ee <command+0x8c>
    if (!ble_auth_equal(mac, &m[16], 8))                            { reject(m, "auth"); return; }
10002608:	ce89                	beqz	a3,10002622 <command+0xc0>
1000260a:	100075b7          	lui	a1,0x10007
1000260e:	dac58593          	addi	a1,a1,-596 # 10006dac <sens.7+0x18c>
        (op != OP_QUERY && op != OP_GROUP && group == 0U))          { reject(m, "value"); return; }
10002612:	8516                	mv	a0,t0
10002614:	3729                	jal	1000251e <reject>
}
10002616:	4086                	lw	ra,64(sp)
10002618:	5472                	lw	s0,60(sp)
1000261a:	54e2                	lw	s1,56(sp)
1000261c:	04410113          	addi	sp,sp,68
10002620:	8082                	ret
    if (m[14] || m[15] || !value_ok(op, value) ||
10002622:	00e2c783          	lbu	a5,14(t0)
10002626:	ca3a                	sw	a4,20(sp)
10002628:	e38d                	bnez	a5,1000264a <command+0xe8>
1000262a:	00f2c783          	lbu	a5,15(t0)
1000262e:	ef91                	bnez	a5,1000264a <command+0xe8>
10002630:	45b2                	lw	a1,12(sp)
10002632:	4512                	lw	a0,4(sp)
10002634:	c816                	sw	t0,16(sp)
10002636:	e9ffd0ef          	jal	100004d4 <value_ok>
1000263a:	42c2                	lw	t0,16(sp)
1000263c:	c519                	beqz	a0,1000264a <command+0xe8>
1000263e:	4792                	lw	a5,4(sp)
10002640:	4752                	lw	a4,20(sp)
10002642:	00e79963          	bne	a5,a4,10002654 <command+0xf2>
10002646:	47a2                	lw	a5,8(sp)
10002648:	cf89                	beqz	a5,10002662 <command+0x100>
        (op != OP_QUERY && op != OP_GROUP && group == 0U))          { reject(m, "value"); return; }
1000264a:	100075b7          	lui	a1,0x10007
1000264e:	db458593          	addi	a1,a1,-588 # 10006db4 <sens.7+0x194>
10002652:	b7c1                	j	10002612 <command+0xb0>
    if (m[14] || m[15] || !value_ok(op, value) ||
10002654:	4722                	lw	a4,8(sp)
10002656:	47c1                	li	a5,16
10002658:	fee7e9e3          	bltu	a5,a4,1000264a <command+0xe8>
        (op == OP_GROUP ? group != 0U : group > GROUP_MAX) ||
1000265c:	4792                	lw	a5,4(sp)
1000265e:	c391                	beqz	a5,10002662 <command+0x100>
        (op != OP_QUERY && op != OP_GROUP && group == 0U))          { reject(m, "value"); return; }
10002660:	d76d                	beqz	a4,1000264a <command+0xe8>
    memcpy(seen_ok, m, MSG_LEN);
10002662:	4661                	li	a2,24
10002664:	8596                	mv	a1,t0
10002666:	55448513          	addi	a0,s1,1364
1000266a:	7ff030ef          	jal	10006668 <memcpy>
    if (op == OP_QUERY) {                           /* 그룹 0 = 모두. 순번은 저장하지 않음 */
1000266e:	4712                	lw	a4,4(sp)
    have_ok = 1;
10002670:	4785                	li	a5,1
10002672:	56f48623          	sb	a5,1388(s1)
    if (op == OP_QUERY) {                           /* 그룹 0 = 모두. 순번은 저장하지 않음 */
10002676:	e305                	bnez	a4,10002696 <command+0x134>
        ok_wants_status = (uint8_t)(group == 0U || group == cfg.group);
10002678:	47a2                	lw	a5,8(sp)
1000267a:	c791                	beqz	a5,10002686 <command+0x124>
1000267c:	02e4c783          	lbu	a5,46(s1)
10002680:	4722                	lw	a4,8(sp)
10002682:	00e79763          	bne	a5,a4,10002690 <command+0x12e>
10002686:	4505                	li	a0,1
10002688:	56a486a3          	sb	a0,1389(s1)
    status_request(1);
1000268c:	3245                	jal	1000202c <status_request>
1000268e:	b761                	j	10002616 <command+0xb4>
        ok_wants_status = (uint8_t)(group == 0U || group == cfg.group);
10002690:	560486a3          	sb	zero,1389(s1)
        if (ok_wants_status) status_request(1);
10002694:	b749                	j	10002616 <command+0xb4>
10002696:	44d8                	lw	a4,12(s1)
    if (seq <= store.auth_seq) {
10002698:	4104a683          	lw	a3,1040(s1)
        log_printf("[%d] BLE old seq:%x last:%x\n", NOW() / 1000U, seq, store.auth_seq);
1000269c:	3e800593          	li	a1,1000
    ok_wants_status = 1;                            /* 지난 순번이어도 상태는 알림 : 앱이 순번을 맞춤 */
100026a0:	56f486a3          	sb	a5,1389(s1)
        log_printf("[%d] BLE old seq:%x last:%x\n", NOW() / 1000U, seq, store.auth_seq);
100026a4:	02b755b3          	divu	a1,a4,a1
    if (seq <= store.auth_seq) {
100026a8:	0086eb63          	bltu	a3,s0,100026be <command+0x15c>
        log_printf("[%d] BLE old seq:%x last:%x\n", NOW() / 1000U, seq, store.auth_seq);
100026ac:	10007537          	lui	a0,0x10007
100026b0:	8622                	mv	a2,s0
100026b2:	dbc50513          	addi	a0,a0,-580 # 10006dbc <sens.7+0x19c>
100026b6:	d2eff0ef          	jal	10001be4 <log_printf>
    status_request(1);
100026ba:	4505                	li	a0,1
100026bc:	bfc1                	j	1000268c <command+0x12a>
    dirty = 1;
100026be:	42f48d23          	sb	a5,1082(s1)
    log_printf("[%d] BLE CMD op:%x val:%x group:%d seq:%x (my group:%d)\n", NOW() / 1000U, op, value,
100026c2:	02e4c783          	lbu	a5,46(s1)
    dirty_t = NOW();
100026c6:	56e4a823          	sw	a4,1392(s1)
    log_printf("[%d] BLE CMD op:%x val:%x group:%d seq:%x (my group:%d)\n", NOW() / 1000U, op, value,
100026ca:	46b2                	lw	a3,12(sp)
100026cc:	4722                	lw	a4,8(sp)
100026ce:	4612                	lw	a2,4(sp)
    store.auth_seq = seq;
100026d0:	4084a823          	sw	s0,1040(s1)
    log_printf("[%d] BLE CMD op:%x val:%x group:%d seq:%x (my group:%d)\n", NOW() / 1000U, op, value,
100026d4:	10007537          	lui	a0,0x10007
100026d8:	c03e                	sw	a5,0(sp)
100026da:	ddc50513          	addi	a0,a0,-548 # 10006ddc <sens.7+0x1bc>
100026de:	87a2                	mv	a5,s0
100026e0:	d04ff0ef          	jal	10001be4 <log_printf>
    if (op == OP_GROUP) {
100026e4:	4712                	lw	a4,4(sp)
100026e6:	47a1                	li	a5,8
100026e8:	02f71b63          	bne	a4,a5,1000271e <command+0x1bc>
        if ((value >> 8) == (((uint32_t)a[2] << 16) | ((uint32_t)a[1] << 8) | a[0])) {
100026ec:	47b2                	lw	a5,12(sp)
100026ee:	2e94c683          	lbu	a3,745(s1)
100026f2:	0087d713          	srli	a4,a5,0x8
100026f6:	2ea4c783          	lbu	a5,746(s1)
100026fa:	06a2                	slli	a3,a3,0x8
100026fc:	07c2                	slli	a5,a5,0x10
100026fe:	8fd5                	or	a5,a5,a3
10002700:	2e84c683          	lbu	a3,744(s1)
10002704:	8fd5                	or	a5,a5,a3
10002706:	faf71ae3          	bne	a4,a5,100026ba <command+0x158>
            cfg.group = (uint8_t)value;
1000270a:	47b2                	lw	a5,12(sp)
    sync_tx.active = 0;
1000270c:	2e048823          	sb	zero,752(s1)
10002710:	02f48723          	sb	a5,46(s1)
            settings_save();
10002714:	e37fe0ef          	jal	1000154a <settings_save>
            applied_seq = seq;
10002718:	4c84a423          	sw	s0,1224(s1)
1000271c:	bf79                	j	100026ba <command+0x158>
        if (cfg.group == group && seq != applied_seq) {
1000271e:	02e4c783          	lbu	a5,46(s1)
10002722:	4722                	lw	a4,8(sp)
10002724:	02e79463          	bne	a5,a4,1000274c <command+0x1ea>
10002728:	4c84a783          	lw	a5,1224(s1)
1000272c:	02878063          	beq	a5,s0,1000274c <command+0x1ea>
            setting_apply(op, value);
10002730:	45b2                	lw	a1,12(sp)
10002732:	4512                	lw	a0,4(sp)
10002734:	2e048823          	sb	zero,752(s1)
10002738:	fb7fe0ef          	jal	100016ee <setting_apply>
            if (op != OP_FADE) group_sync_start();  /* 이전 펌웨어 램프도 같은 값이 되도록 */
1000273c:	4712                	lw	a4,4(sp)
            applied_seq = seq;
1000273e:	4c84a423          	sw	s0,1224(s1)
            if (op != OP_FADE) group_sync_start();  /* 이전 펌웨어 램프도 같은 값이 되도록 */
10002742:	479d                	li	a5,7
10002744:	00f70463          	beq	a4,a5,1000274c <command+0x1ea>
10002748:	cfbfd0ef          	jal	10000442 <group_sync_start>
    uint8_t id = (uint8_t)(1U + seq % 254U);
1000274c:	0fe00613          	li	a2,254
10002750:	02c47633          	remu	a2,s0,a2
10002754:	0605                	addi	a2,a2,1
10002756:	0ff67613          	zext.b	a2,a2
static uint8_t hist_has(uint8_t type, uint8_t id) { return (id_map[id] & TYPE_BIT(type)) != 0; }
1000275a:	00c487b3          	add	a5,s1,a2
1000275e:	1e87c783          	lbu	a5,488(a5)
    if (hist_has(PKT_IR, id)) return;               /* 다른 램프가 이미 전달 중 */
10002762:	8b89                	andi	a5,a5,2
10002764:	fbb9                	bnez	a5,100026ba <command+0x158>
    hist_add(PKT_IR, id);
10002766:	85b2                	mv	a1,a2
10002768:	4505                	li	a0,1
1000276a:	c832                	sw	a2,16(sp)
1000276c:	bb1fd0ef          	jal	1000031c <hist_add>
    ble_group_busy();
10002770:	d31fd0ef          	jal	100004a0 <ble_group_busy>
        group_send_app(group, ((uint32_t)CMD_APP << 24) | ((uint32_t)op << 16) | value, seq);
10002774:	4792                	lw	a5,4(sp)
    frame_fill(tx_ir, group, id, PKT_IR, code, 0);
10002776:	45a2                	lw	a1,8(sp)
10002778:	4642                	lw	a2,16(sp)
1000277a:	01079713          	slli	a4,a5,0x10
1000277e:	47b2                	lw	a5,12(sp)
10002780:	5d0006b7          	lui	a3,0x5d000
10002784:	44848513          	addi	a0,s1,1096
10002788:	8f5d                	or	a4,a4,a5
1000278a:	8f55                	or	a4,a4,a3
1000278c:	4781                	li	a5,0
1000278e:	4685                	li	a3,1
10002790:	915fe0ef          	jal	100010a4 <frame_fill>
    p[23] = APP_MARK;
10002794:	fb500793          	li	a5,-75
10002798:	44f48fa3          	sb	a5,1119(s1)
    p[24] = (uint8_t)(seq >> 24);
1000279c:	01845793          	srli	a5,s0,0x18
100027a0:	46f48023          	sb	a5,1120(s1)
    p[25] = (uint8_t)(seq >> 16);
100027a4:	01045793          	srli	a5,s0,0x10
100027a8:	46f480a3          	sb	a5,1121(s1)
    p[26] = (uint8_t)(seq >> 8);
100027ac:	01041793          	slli	a5,s0,0x10
100027b0:	83c1                	srli	a5,a5,0x10
100027b2:	0422                	slli	s0,s0,0x8
100027b4:	83a1                	srli	a5,a5,0x8
100027b6:	8fc1                	or	a5,a5,s0
100027b8:	46f49123          	sh	a5,1122(s1)
    GRP_COUNT(cnt_tx_key);
100027bc:	5384d783          	lhu	a5,1336(s1)
100027c0:	0785                	addi	a5,a5,1
100027c2:	52f49c23          	sh	a5,1336(s1)
    frame_send(tx_ir);
100027c6:	200027b7          	lui	a5,0x20002
100027ca:	11c78513          	addi	a0,a5,284 # 2000211c <tx_ir>
100027ce:	850ff0ef          	jal	1000181e <frame_send>
    resend_start(&rs_ir, 20);
100027d2:	20000537          	lui	a0,0x20000
100027d6:	45d1                	li	a1,20
100027d8:	11450513          	addi	a0,a0,276 # 20000114 <rs_ir>
100027dc:	bebfd0ef          	jal	100003c6 <resend_start>
100027e0:	bde9                	j	100026ba <command+0x158>

100027e2 <registration>:
{
100027e2:	f5410113          	addi	sp,sp,-172
100027e6:	d322                	sw	s0,164(sp)
    if (!reg_open) {                                /* 창이 열리기 전의 광고는 기억하지 않음 */
100027e8:	20002437          	lui	s0,0x20002
{
100027ec:	d126                	sw	s1,160(sp)
100027ee:	d506                	sw	ra,168(sp)
    if (!reg_open) {                                /* 창이 열리기 전의 광고는 기억하지 않음 */
100027f0:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
100027f4:	4c444783          	lbu	a5,1220(s0)
{
100027f8:	84aa                	mv	s1,a0
    if (!reg_open) {                                /* 창이 열리기 전의 광고는 기억하지 않음 */
100027fa:	eb95                	bnez	a5,1000282e <registration+0x4c>
        if (shown != get32(&m[20])) {
100027fc:	0551                	addi	a0,a0,20
100027fe:	cb9fd0ef          	jal	100004b6 <get32>
10002802:	57442783          	lw	a5,1396(s0)
10002806:	12f50863          	beq	a0,a5,10002936 <registration+0x154>
            log_printf("[%d] BLE reg data ignored: window closed\n", NOW() / 1000U);
1000280a:	444c                	lw	a1,12(s0)
1000280c:	3e800793          	li	a5,1000
            shown = get32(&m[20]);
10002810:	56a42a23          	sw	a0,1396(s0)
            log_printf("[%d] BLE reg data ignored: window closed\n", NOW() / 1000U);
10002814:	02f5d5b3          	divu	a1,a1,a5
}
10002818:	541a                	lw	s0,164(sp)
1000281a:	50aa                	lw	ra,168(sp)
1000281c:	548a                	lw	s1,160(sp)
            log_printf("[%d] BLE reg data ignored: window closed\n", NOW() / 1000U);
1000281e:	10007537          	lui	a0,0x10007
10002822:	e1850513          	addi	a0,a0,-488 # 10006e18 <sens.7+0x1f8>
}
10002826:	0ac10113          	addi	sp,sp,172
            log_printf("[%d] BLE reg data ignored: window closed\n", NOW() / 1000U);
1000282a:	bbaff06f          	j	10001be4 <log_printf>
    memcpy(msg, label, 9);
1000282e:	100075b7          	lui	a1,0x10007
10002832:	4625                	li	a2,9
10002834:	e6c58593          	addi	a1,a1,-404 # 10006e6c <sens.7+0x24c>
10002838:	850a                	mv	a0,sp
1000283a:	62f030ef          	jal	10006668 <memcpy>
    memcpy(&msg[9], m, 20);
1000283e:	4651                	li	a2,20
10002840:	85a6                	mv	a1,s1
10002842:	00910513          	addi	a0,sp,9
10002846:	623030ef          	jal	10006668 <memcpy>
    memcpy(h, h_init, sizeof(h));
1000284a:	100075b7          	lui	a1,0x10007
1000284e:	02000613          	li	a2,32
10002852:	a6858593          	addi	a1,a1,-1432 # 10006a68 <h_init>
10002856:	0088                	addi	a0,sp,64
10002858:	611030ef          	jal	10006668 <memcpy>
    memcpy(block, msg, n);
1000285c:	4675                	li	a2,29
1000285e:	858a                	mv	a1,sp
10002860:	1088                	addi	a0,sp,96
10002862:	607030ef          	jal	10006668 <memcpy>
    memset(&block[n + 1U], 0, 63U - n);
10002866:	02100613          	li	a2,33
    block[n] = 0x80U;
1000286a:	f8000793          	li	a5,-128
    memset(&block[n + 1U], 0, 63U - n);
1000286e:	4581                	li	a1,0
10002870:	07e10513          	addi	a0,sp,126
    block[n] = 0x80U;
10002874:	06f10ea3          	sb	a5,125(sp)
    memset(&block[n + 1U], 0, 63U - n);
10002878:	609030ef          	jal	10006680 <memset>
    block[63] = (uint8_t)(total * 8U);
1000287c:	57a1                	li	a5,-24
    compress(h, block);
1000287e:	108c                	addi	a1,sp,96
10002880:	0088                	addi	a0,sp,64
    block[63] = (uint8_t)(total * 8U);
10002882:	08f10fa3          	sb	a5,159(sp)
    compress(h, block);
10002886:	0fffe097          	auipc	ra,0xfffe
1000288a:	232080e7          	jalr	562(ra) # 20000ab8 <compress>
    put_state(h, out);
1000288e:	100c                	addi	a1,sp,32
10002890:	0088                	addi	a0,sp,64
10002892:	be5fd0ef          	jal	10000476 <put_state>
    uint8_t d = 0;
10002896:	4701                	li	a4,0
    for (uint32_t i = 0; i < n; i++) d |= (uint8_t)(x[i] ^ y[i]);
10002898:	4781                	li	a5,0
1000289a:	4611                	li	a2,4
1000289c:	100c                	addi	a1,sp,32
1000289e:	00f586b3          	add	a3,a1,a5
100028a2:	00f48533          	add	a0,s1,a5
100028a6:	0006c683          	lbu	a3,0(a3) # 5d000000 <__StackTop+0x3cffc000>
100028aa:	01454503          	lbu	a0,20(a0)
100028ae:	0785                	addi	a5,a5,1
100028b0:	8ea9                	xor	a3,a3,a0
100028b2:	8f55                	or	a4,a4,a3
100028b4:	fec795e3          	bne	a5,a2,1000289e <registration+0xbc>
    if (!ble_auth_equal(hash, &m[20], 4))           { reject(m, "reg check"); return; }
100028b8:	cf01                	beqz	a4,100028d0 <registration+0xee>
}
100028ba:	541a                	lw	s0,164(sp)
100028bc:	50aa                	lw	ra,168(sp)
    if (!ble_auth_equal(hash, &m[20], 4))           { reject(m, "reg check"); return; }
100028be:	8526                	mv	a0,s1
}
100028c0:	548a                	lw	s1,160(sp)
    if (!ble_auth_equal(hash, &m[20], 4))           { reject(m, "reg check"); return; }
100028c2:	100075b7          	lui	a1,0x10007
100028c6:	e4458593          	addi	a1,a1,-444 # 10006e44 <sens.7+0x224>
}
100028ca:	0ac10113          	addi	sp,sp,172
    if (!ble_auth_equal(hash, &m[20], 4))           { reject(m, "reg check"); return; }
100028ce:	b981                	j	1000251e <reject>
    memcpy(store.key, &m[4], AUTH_KEY_LEN);
100028d0:	00448593          	addi	a1,s1,4
100028d4:	4641                	li	a2,16
100028d6:	3fc40513          	addi	a0,s0,1020
100028da:	58f030ef          	jal	10006668 <memcpy>
    store.site = ((uint32_t)m[2] << 8) | m[3];
100028de:	0024c783          	lbu	a5,2(s1)
100028e2:	0034c703          	lbu	a4,3(s1)
    have_key = 1;
100028e6:	4485                	li	s1,1
    store.site = ((uint32_t)m[2] << 8) | m[3];
100028e8:	07a2                	slli	a5,a5,0x8
100028ea:	8fd9                	or	a5,a5,a4
100028ec:	40f42623          	sw	a5,1036(s0)
    have_key = 1;
100028f0:	4c9401a3          	sb	s1,1219(s0)
    store.auth_seq = 0;
100028f4:	40042823          	sw	zero,1040(s0)
    applied_seq = 0;
100028f8:	4c042423          	sw	zero,1224(s0)
    have_ok = have_bad = 0;                         /* 이전 키로 판정한 기억은 버림 */
100028fc:	52040423          	sb	zero,1320(s0)
10002900:	56040623          	sb	zero,1388(s0)
    reg_open = 0;
10002904:	4c040223          	sb	zero,1220(s0)
    store_save();
10002908:	ea9fe0ef          	jal	100017b0 <store_save>
    log_printf("[%d] BLE REG ok site:%x\n", NOW() / 1000U, store.site);
1000290c:	444c                	lw	a1,12(s0)
1000290e:	3e800793          	li	a5,1000
10002912:	40c42603          	lw	a2,1036(s0)
10002916:	02f5d5b3          	divu	a1,a1,a5
1000291a:	10007537          	lui	a0,0x10007
1000291e:	e5050513          	addi	a0,a0,-432 # 10006e50 <sens.7+0x230>
10002922:	ac2ff0ef          	jal	10001be4 <log_printf>
}
10002926:	541a                	lw	s0,164(sp)
10002928:	50aa                	lw	ra,168(sp)
    status_request(1);
1000292a:	8526                	mv	a0,s1
}
1000292c:	548a                	lw	s1,160(sp)
1000292e:	0ac10113          	addi	sp,sp,172
    status_request(1);
10002932:	efaff06f          	j	1000202c <status_request>
}
10002936:	50aa                	lw	ra,168(sp)
10002938:	541a                	lw	s0,164(sp)
1000293a:	548a                	lw	s1,160(sp)
1000293c:	0ac10113          	addi	sp,sp,172
10002940:	8082                	ret

10002942 <dev_sim_i2c_read_reg>:
    return true;
}

/* 레지스터 읽기 */
bool dev_sim_i2c_read_reg(uint8_t reg_addr, uint8_t *data)
{
10002942:	1131                	addi	sp,sp,-20
10002944:	c622                	sw	s0,12(sp)
10002946:	c806                	sw	ra,16(sp)
10002948:	c426                	sw	s1,8(sp)
1000294a:	842a                	mv	s0,a0
1000294c:	c22e                	sw	a1,4(sp)
    uint8_t addr_w = (IIC_DEVICE_ADDR << 1) | 0x00;
    uint8_t addr_r = (IIC_DEVICE_ADDR << 1) | 0x01;

    // Step1: 레지스터 주소 쓰기 (쓰기 방향)
    sim_i2c_start();
1000294e:	f9cfe0ef          	jal	100010ea <sim_i2c_start>
    if (!sim_i2c_write_byte(addr_w)) {
10002952:	05000513          	li	a0,80
10002956:	ffefe0ef          	jal	10001154 <sim_i2c_write_byte>
1000295a:	e105                	bnez	a0,1000297a <dev_sim_i2c_read_reg+0x38>
        sim_i2c_stop();
1000295c:	fcafe0ef          	jal	10001126 <sim_i2c_stop>
		log_printf("r_write_addr_w_fail\n");
10002960:	10007537          	lui	a0,0x10007
10002964:	e7850513          	addi	a0,a0,-392 # 10006e78 <sens.7+0x258>
        return false;
    }
    if (!sim_i2c_write_byte(reg_addr)) {
        sim_i2c_stop();
		log_printf("r_write_reg_addr_fail\n");
10002968:	a7cff0ef          	jal	10001be4 <log_printf>
        return false;
1000296c:	c002                	sw	zero,0(sp)
    // Step3: 데이터 읽기
	*data = sim_i2c_read_byte(0);  // 마지막 바이트는 NACK 송신

    sim_i2c_stop();
    return true;
}
1000296e:	40c2                	lw	ra,16(sp)
10002970:	4432                	lw	s0,12(sp)
10002972:	4502                	lw	a0,0(sp)
10002974:	44a2                	lw	s1,8(sp)
10002976:	0151                	addi	sp,sp,20
10002978:	8082                	ret
    if (!sim_i2c_write_byte(reg_addr)) {
1000297a:	8522                	mv	a0,s0
1000297c:	fd8fe0ef          	jal	10001154 <sim_i2c_write_byte>
10002980:	e901                	bnez	a0,10002990 <dev_sim_i2c_read_reg+0x4e>
        sim_i2c_stop();
10002982:	fa4fe0ef          	jal	10001126 <sim_i2c_stop>
		log_printf("r_write_reg_addr_fail\n");
10002986:	10007537          	lui	a0,0x10007
1000298a:	e9050513          	addi	a0,a0,-368 # 10006e90 <sens.7+0x270>
1000298e:	bfe9                	j	10002968 <dev_sim_i2c_read_reg+0x26>
    sim_i2c_start();
10002990:	f5afe0ef          	jal	100010ea <sim_i2c_start>
    if (!sim_i2c_write_byte(addr_r)) {
10002994:	05100513          	li	a0,81
10002998:	fbcfe0ef          	jal	10001154 <sim_i2c_write_byte>
1000299c:	c02a                	sw	a0,0(sp)
1000299e:	e901                	bnez	a0,100029ae <dev_sim_i2c_read_reg+0x6c>
        sim_i2c_stop();
100029a0:	f86fe0ef          	jal	10001126 <sim_i2c_stop>
		log_printf("r_write_addr_r_fail\n");
100029a4:	10007537          	lui	a0,0x10007
100029a8:	ea850513          	addi	a0,a0,-344 # 10006ea8 <sens.7+0x288>
100029ac:	bf75                	j	10002968 <dev_sim_i2c_read_reg+0x26>
    sda_release_high();           // SDA 를 놓고 수신 준비
100029ae:	cecfe0ef          	jal	10000e9a <sda_release_high>
    delay_us(1);
100029b2:	4505                	li	a0,1
100029b4:	0fffe097          	auipc	ra,0xfffe
100029b8:	6dc080e7          	jalr	1756(ra) # 20001090 <delay_us>
    for (bit = 0; bit < 8; bit++) {
100029bc:	4401                	li	s0,0
    uint8_t byte = 0;
100029be:	4481                	li	s1,0
        scl_release_high();
100029c0:	cd0fe0ef          	jal	10000e90 <scl_release_high>
        delay_us(2);
100029c4:	4509                	li	a0,2
100029c6:	0fffe097          	auipc	ra,0xfffe
100029ca:	6ca080e7          	jalr	1738(ra) # 20001090 <delay_us>
	uint32_t read_gpio_val = GPIO_INOUT->GPIO_I;
100029ce:	40010737          	lui	a4,0x40010
100029d2:	5314                	lw	a3,32(a4)
    return gpio_read_bits(s_sda_mask);
100029d4:	20002737          	lui	a4,0x20002
	if(gpio_bits&read_gpio_val)
100029d8:	08c72703          	lw	a4,140(a4) # 2000208c <s_sda_mask>
100029dc:	8ef9                	and	a3,a3,a4
100029de:	00149713          	slli	a4,s1,0x1
            byte <<= 1;
100029e2:	0ff77493          	zext.b	s1,a4
100029e6:	c689                	beqz	a3,100029f0 <dev_sim_i2c_read_reg+0xae>
            byte = (byte << 1) | 0x01;
100029e8:	00176713          	ori	a4,a4,1
100029ec:	0ff77493          	zext.b	s1,a4
        scl_output_low();
100029f0:	f13fd0ef          	jal	10000902 <scl_output_low>
        delay_us(1);
100029f4:	4505                	li	a0,1
100029f6:	0fffe097          	auipc	ra,0xfffe
100029fa:	69a080e7          	jalr	1690(ra) # 20001090 <delay_us>
    for (bit = 0; bit < 8; bit++) {
100029fe:	00140793          	addi	a5,s0,1
10002a02:	0ff7f413          	zext.b	s0,a5
10002a06:	4721                	li	a4,8
10002a08:	fae41ce3          	bne	s0,a4,100029c0 <dev_sim_i2c_read_reg+0x7e>
        sda_release_high();       // NACK: SDA 놓음 (풀업으로 High)
10002a0c:	c8efe0ef          	jal	10000e9a <sda_release_high>
    delay_us(1);
10002a10:	4505                	li	a0,1
10002a12:	0fffe097          	auipc	ra,0xfffe
10002a16:	67e080e7          	jalr	1662(ra) # 20001090 <delay_us>
    scl_release_high();
10002a1a:	c76fe0ef          	jal	10000e90 <scl_release_high>
    delay_us(2);
10002a1e:	4509                	li	a0,2
10002a20:	0fffe097          	auipc	ra,0xfffe
10002a24:	670080e7          	jalr	1648(ra) # 20001090 <delay_us>
    scl_output_low();
10002a28:	edbfd0ef          	jal	10000902 <scl_output_low>
    delay_us(1);
10002a2c:	4505                	li	a0,1
10002a2e:	0fffe097          	auipc	ra,0xfffe
10002a32:	662080e7          	jalr	1634(ra) # 20001090 <delay_us>
    sda_release_high();           // SDA 놓음
10002a36:	c64fe0ef          	jal	10000e9a <sda_release_high>
	*data = sim_i2c_read_byte(0);  // 마지막 바이트는 NACK 송신
10002a3a:	4792                	lw	a5,4(sp)
10002a3c:	00978023          	sb	s1,0(a5)
    sim_i2c_stop();
10002a40:	ee6fe0ef          	jal	10001126 <sim_i2c_stop>
    return true;
10002a44:	b72d                	j	1000296e <dev_sim_i2c_read_reg+0x2c>

10002a46 <dev_sim_i2c_write_reg.isra.0>:
bool dev_sim_i2c_write_reg(uint8_t reg_addr, uint8_t data)
10002a46:	1151                	addi	sp,sp,-12
10002a48:	c222                	sw	s0,4(sp)
10002a4a:	c026                	sw	s1,0(sp)
10002a4c:	c406                	sw	ra,8(sp)
10002a4e:	84aa                	mv	s1,a0
10002a50:	842e                	mv	s0,a1
    sim_i2c_start();
10002a52:	e98fe0ef          	jal	100010ea <sim_i2c_start>
    if (!sim_i2c_write_byte(addr_w)) {
10002a56:	05000513          	li	a0,80
10002a5a:	efafe0ef          	jal	10001154 <sim_i2c_write_byte>
10002a5e:	ed09                	bnez	a0,10002a78 <dev_sim_i2c_write_reg.isra.0+0x32>
        sim_i2c_stop();
10002a60:	ec6fe0ef          	jal	10001126 <sim_i2c_stop>
		log_printf("write_addr_w_fail\n");
10002a64:	10007537          	lui	a0,0x10007
10002a68:	ec050513          	addi	a0,a0,-320 # 10006ec0 <sens.7+0x2a0>
}
10002a6c:	4412                	lw	s0,4(sp)
10002a6e:	40a2                	lw	ra,8(sp)
10002a70:	4482                	lw	s1,0(sp)
10002a72:	0131                	addi	sp,sp,12
		log_printf("write_reg_addr_fail\n");
10002a74:	970ff06f          	j	10001be4 <log_printf>
    if (!sim_i2c_write_byte(reg_addr)) {
10002a78:	8526                	mv	a0,s1
10002a7a:	edafe0ef          	jal	10001154 <sim_i2c_write_byte>
10002a7e:	e901                	bnez	a0,10002a8e <dev_sim_i2c_write_reg.isra.0+0x48>
        sim_i2c_stop();
10002a80:	ea6fe0ef          	jal	10001126 <sim_i2c_stop>
		log_printf("write_reg_addr_fail\n");
10002a84:	10007537          	lui	a0,0x10007
10002a88:	ed450513          	addi	a0,a0,-300 # 10006ed4 <sens.7+0x2b4>
10002a8c:	b7c5                	j	10002a6c <dev_sim_i2c_write_reg.isra.0+0x26>
	if (!sim_i2c_write_byte(data)) {
10002a8e:	8522                	mv	a0,s0
10002a90:	ec4fe0ef          	jal	10001154 <sim_i2c_write_byte>
10002a94:	e901                	bnez	a0,10002aa4 <dev_sim_i2c_write_reg.isra.0+0x5e>
		sim_i2c_stop();
10002a96:	e90fe0ef          	jal	10001126 <sim_i2c_stop>
		log_printf("write_data_fail\n");
10002a9a:	10007537          	lui	a0,0x10007
10002a9e:	eec50513          	addi	a0,a0,-276 # 10006eec <sens.7+0x2cc>
10002aa2:	b7e9                	j	10002a6c <dev_sim_i2c_write_reg.isra.0+0x26>
}
10002aa4:	4412                	lw	s0,4(sp)
10002aa6:	40a2                	lw	ra,8(sp)
10002aa8:	4482                	lw	s1,0(sp)
10002aaa:	0131                	addi	sp,sp,12
    sim_i2c_stop();
10002aac:	e7afe06f          	j	10001126 <sim_i2c_stop>

10002ab0 <wr_verify>:
{
10002ab0:	1131                	addi	sp,sp,-20
10002ab2:	c622                	sw	s0,12(sp)
10002ab4:	c426                	sw	s1,8(sp)
10002ab6:	c806                	sw	ra,16(sp)
10002ab8:	c02a                	sw	a0,0(sp)
10002aba:	84ae                	mv	s1,a1
    for (uint32_t n = 0; n < 5; n++) {
10002abc:	4401                	li	s0,0
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10002abe:	4502                	lw	a0,0(sp)
10002ac0:	85a6                	mv	a1,s1
        uint8_t rd = 0;
10002ac2:	000103a3          	sb	zero,7(sp)
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10002ac6:	3741                	jal	10002a46 <dev_sim_i2c_write_reg.isra.0>
        if (dev_sim_i2c_read_reg(reg, &rd) && rd == val) return 1;
10002ac8:	4502                	lw	a0,0(sp)
10002aca:	00710593          	addi	a1,sp,7
10002ace:	3d95                	jal	10002942 <dev_sim_i2c_read_reg>
10002ad0:	c919                	beqz	a0,10002ae6 <wr_verify+0x36>
10002ad2:	00714703          	lbu	a4,7(sp)
10002ad6:	00971863          	bne	a4,s1,10002ae6 <wr_verify+0x36>
10002ada:	4505                	li	a0,1
}
10002adc:	40c2                	lw	ra,16(sp)
10002ade:	4432                	lw	s0,12(sp)
10002ae0:	44a2                	lw	s1,8(sp)
10002ae2:	0151                	addi	sp,sp,20
10002ae4:	8082                	ret
    for (uint32_t n = 0; n < 5; n++) {
10002ae6:	0405                	addi	s0,s0,1
10002ae8:	4715                	li	a4,5
10002aea:	fce41ae3          	bne	s0,a4,10002abe <wr_verify+0xe>
    return 0;
10002aee:	4501                	li	a0,0
10002af0:	b7f5                	j	10002adc <wr_verify+0x2c>

10002af2 <at10_set_threshold>:
#else
uint32_t at10_threshold_reg(uint32_t sens) { (void)sens; return 0; }
#endif

uint32_t at10_set_threshold(uint32_t sens)
{
10002af2:	1151                	addi	sp,sp,-12
10002af4:	c406                	sw	ra,8(sp)
10002af6:	c222                	sw	s0,4(sp)
10002af8:	c026                	sw	s1,0(sp)
    uint32_t fail = 0;
#if (DETECT_SOURCE != SRC_FILT)
    uint32_t thr = at10_threshold_reg(sens);
10002afa:	b2ffd0ef          	jal	10000628 <at10_threshold_reg>
10002afe:	84aa                	mv	s1,a0
    if (!wr_verify(0x6E, 0xA0 | 0x40))      fail |= 0x01;   /* 원본 0xA0 + bit6 (임계 레지스터 사용) */
10002b00:	0e000593          	li	a1,224
10002b04:	06e00513          	li	a0,110
10002b08:	3765                	jal	10002ab0 <wr_verify>
10002b0a:	842a                	mv	s0,a0
    if (!wr_verify(0x0F, (uint8_t)thr))     fail |= 0x02;
10002b0c:	0ff4f593          	zext.b	a1,s1
10002b10:	453d                	li	a0,15
10002b12:	3f79                	jal	10002ab0 <wr_verify>
10002b14:	c505                	beqz	a0,10002b3c <at10_set_threshold+0x4a>
10002b16:	00144413          	xori	s0,s0,1
    if (!wr_verify(0x10, (uint8_t)(thr >> 8))) fail |= 0x04;
10002b1a:	0084d593          	srli	a1,s1,0x8
10002b1e:	0ff5f593          	zext.b	a1,a1
10002b22:	4541                	li	a0,16
10002b24:	0ff47413          	zext.b	s0,s0
10002b28:	3761                	jal	10002ab0 <wr_verify>
10002b2a:	e119                	bnez	a0,10002b30 <at10_set_threshold+0x3e>
10002b2c:	00446413          	ori	s0,s0,4
#else
    (void)sens;
#endif
    return fail;
}
10002b30:	40a2                	lw	ra,8(sp)
10002b32:	8522                	mv	a0,s0
10002b34:	4412                	lw	s0,4(sp)
10002b36:	4482                	lw	s1,0(sp)
10002b38:	0131                	addi	sp,sp,12
10002b3a:	8082                	ret
    if (!wr_verify(0x0F, (uint8_t)thr))     fail |= 0x02;
10002b3c:	00344413          	xori	s0,s0,3
10002b40:	bfe9                	j	10002b1a <at10_set_threshold+0x28>

10002b42 <at10_soft_reset>:
{
10002b42:	1171                	addi	sp,sp,-4
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10002b44:	4581                	li	a1,0
10002b46:	4501                	li	a0,0
{
10002b48:	c006                	sw	ra,0(sp)
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10002b4a:	3df5                	jal	10002a46 <dev_sim_i2c_write_reg.isra.0>
}
10002b4c:	4082                	lw	ra,0(sp)
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10002b4e:	4585                	li	a1,1
10002b50:	4501                	li	a0,0
}
10002b52:	0111                	addi	sp,sp,4
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10002b54:	bdcd                	j	10002a46 <dev_sim_i2c_write_reg.isra.0>

10002b56 <TIMER1_Handler>:
    }
}

/* 레이더 샘플 + 조도 */
ATTRIBUTE_ISR void TIMER1_Handler(void)
{
10002b56:	fcc10113          	addi	sp,sp,-52
10002b5a:	d022                	sw	s0,32(sp)
10002b5c:	d806                	sw	ra,48(sp)
10002b5e:	d616                	sw	t0,44(sp)
10002b60:	d41a                	sw	t1,40(sp)
10002b62:	d21e                	sw	t2,36(sp)
10002b64:	ce26                	sw	s1,28(sp)
10002b66:	cc2a                	sw	a0,24(sp)
10002b68:	ca2e                	sw	a1,20(sp)
10002b6a:	c832                	sw	a2,16(sp)
10002b6c:	c636                	sw	a3,12(sp)
10002b6e:	c43a                	sw	a4,8(sp)
10002b70:	c23e                	sw	a5,4(sp)
10002b72:	20002437          	lui	s0,0x20002
    if (!is_gpadc_ilde()) return 0;
10002b76:	227030ef          	jal	1000659c <is_gpadc_ilde>
10002b7a:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
10002b7e:	c131                	beqz	a0,10002bc2 <TIMER1_Handler+0x6c>
    *mv = gpadc_get_sample(RADAR_ADC_CHANNEL);
10002b80:	4505                	li	a0,1
10002b82:	f29fd0ef          	jal	10000aaa <gpadc_get_sample>
10002b86:	84aa                	mv	s1,a0
    set_gpadc_idle();
10002b88:	225030ef          	jal	100065ac <set_gpadc_idle>
    if (!adc_read(&mv) || mv == 0 || mv > RADAR_ADC_MAX_MV) return;
10002b8c:	fff48793          	addi	a5,s1,-1
10002b90:	07c2                	slli	a5,a5,0x10
10002b92:	83c1                	srli	a5,a5,0x10
10002b94:	51300713          	li	a4,1299
10002b98:	02f76563          	bltu	a4,a5,10002bc2 <TIMER1_Handler+0x6c>
    nx = (uint8_t)((fifo_wr + 1U) % FIFO_NUM);
10002b9c:	71d44783          	lbu	a5,1821(s0)
    if (nx == fifo_rd) return;                  /* 꽉 차면 버림 */
10002ba0:	71c44703          	lbu	a4,1820(s0)
    nx = (uint8_t)((fifo_wr + 1U) % FIFO_NUM);
10002ba4:	0785                	addi	a5,a5,1
10002ba6:	8bbd                	andi	a5,a5,15
    if (nx == fifo_rd) return;                  /* 꽉 차면 버림 */
10002ba8:	00e78d63          	beq	a5,a4,10002bc2 <TIMER1_Handler+0x6c>
    fifo[fifo_wr] = (uint16_t)(mv << 3);
10002bac:	71d44703          	lbu	a4,1821(s0)
10002bb0:	048e                	slli	s1,s1,0x3
10002bb2:	04c2                	slli	s1,s1,0x10
10002bb4:	0706                	slli	a4,a4,0x1
10002bb6:	80c1                	srli	s1,s1,0x10
10002bb8:	9722                	add	a4,a4,s0
10002bba:	72971023          	sh	s1,1824(a4)
    fifo_wr = nx;
10002bbe:	70f40ea3          	sb	a5,1821(s0)
    if (fresh) {
10002bc2:	00444783          	lbu	a5,4(s0)
    dev_radar_sample_isr();
    dev_ls_tick_isr(cfg.lux_mv);        /* 평소 250 ms 마다, 조도 재확인 중 20 ms 마다 (V1.7.1) */
10002bc6:	02c45483          	lhu	s1,44(s0)
10002bca:	c7c5                	beqz	a5,10002c72 <TIMER1_Handler+0x11c>
    if (++tick_div < LS_FRESH_EVERY) return;
10002bcc:	4dc44783          	lbu	a5,1244(s0)
10002bd0:	4725                	li	a4,9
10002bd2:	0785                	addi	a5,a5,1
10002bd4:	0ff7f793          	zext.b	a5,a5
10002bd8:	00f76563          	bltu	a4,a5,10002be2 <TIMER1_Handler+0x8c>
    } else if (!frozen && ++tick_div >= LS_EVERY) {
10002bdc:	4cf40e23          	sb	a5,1244(s0)
10002be0:	a085                	j	10002c40 <TIMER1_Handler+0xea>
    tick_div = 0;
10002be2:	4c040e23          	sb	zero,1244(s0)
    if (!is_gpadc_ilde()) return 0;
10002be6:	1b7030ef          	jal	1000659c <is_gpadc_ilde>
10002bea:	c939                	beqz	a0,10002c40 <TIMER1_Handler+0xea>
    *mv = gpadc_get_sample(LS_ADC_CHANNEL);
10002bec:	4511                	li	a0,4
10002bee:	ebdfd0ef          	jal	10000aaa <gpadc_get_sample>
10002bf2:	c02a                	sw	a0,0(sp)
    set_gpadc_idle();
10002bf4:	1b9030ef          	jal	100065ac <set_gpadc_idle>
    if (++fresh_n <= LS_FRESH_SKIP) return;                 /* 빛이 꺼지고 센서가 따라올 때까지 버림 */
10002bf8:	4d444783          	lbu	a5,1236(s0)
10002bfc:	4729                	li	a4,10
10002bfe:	0785                	addi	a5,a5,1
10002c00:	0ff7f793          	zext.b	a5,a5
10002c04:	4cf40a23          	sb	a5,1236(s0)
10002c08:	02f77c63          	bgeu	a4,a5,10002c40 <TIMER1_Handler+0xea>
    fresh_sum += raw;
10002c0c:	4d842703          	lw	a4,1240(s0)
10002c10:	4502                	lw	a0,0(sp)
10002c12:	953a                	add	a0,a0,a4
10002c14:	4ca42c23          	sw	a0,1240(s0)
    if (fresh_n < LS_FRESH_SKIP + LS_FRESH_SAMPLES) return;
10002c18:	4765                	li	a4,25
10002c1a:	02f77363          	bgeu	a4,a5,10002c40 <TIMER1_Handler+0xea>
    raw = fresh_sum / LS_FRESH_SAMPLES;
10002c1e:	8111                	srli	a0,a0,0x4
    buf[0] = buf[1] = buf[2] = buf[3] = raw;
10002c20:	30040793          	addi	a5,s0,768
10002c24:	cbe8                	sw	a0,84(a5)
10002c26:	cba8                	sw	a0,80(a5)
10002c28:	c7e8                	sw	a0,76(a5)
10002c2a:	c7a8                	sw	a0,72(a5)
    avg = raw;
10002c2c:	48040793          	addi	a5,s0,1152
10002c30:	cf88                	sw	a0,24(a5)
    fresh = 0;
10002c32:	00040223          	sb	zero,4(s0)
    fresh_done = 1;
10002c36:	4785                	li	a5,1
    rejects = 0;
10002c38:	7e040e23          	sb	zero,2044(s0)
    fresh_done = 1;
10002c3c:	00f402a3          	sb	a5,5(s0)
    status = (avg < threshold_mv) ? LIGHT_SENSOR_BRIGHT : LIGHT_SENSOR_DARK;
10002c40:	49842783          	lw	a5,1176(s0)
    timerx_int_clear(TIMER1);
}
10002c44:	50c2                	lw	ra,48(sp)
10002c46:	52b2                	lw	t0,44(sp)
10002c48:	0097b4b3          	sltu	s1,a5,s1
10002c4c:	d844                	sw	s1,52(s0)
10002c4e:	5402                	lw	s0,32(sp)
	*(volatile uint8_t*)(TIMER_BASE + 0x0C + (TIMERx * 0x14));
10002c50:	410087b7          	lui	a5,0x41008
10002c54:	0207c783          	lbu	a5,32(a5) # 41008020 <__StackTop+0x21004020>
10002c58:	5322                	lw	t1,40(sp)
10002c5a:	5392                	lw	t2,36(sp)
10002c5c:	44f2                	lw	s1,28(sp)
10002c5e:	4562                	lw	a0,24(sp)
10002c60:	45d2                	lw	a1,20(sp)
10002c62:	4642                	lw	a2,16(sp)
10002c64:	46b2                	lw	a3,12(sp)
10002c66:	4722                	lw	a4,8(sp)
10002c68:	4792                	lw	a5,4(sp)
10002c6a:	03410113          	addi	sp,sp,52
10002c6e:	30200073          	mret
    } else if (!frozen && ++tick_div >= LS_EVERY) {
10002c72:	71144783          	lbu	a5,1809(s0)
10002c76:	f7e9                	bnez	a5,10002c40 <TIMER1_Handler+0xea>
10002c78:	4dc44783          	lbu	a5,1244(s0)
10002c7c:	07c00713          	li	a4,124
10002c80:	0785                	addi	a5,a5,1
10002c82:	0ff7f793          	zext.b	a5,a5
10002c86:	f4f77be3          	bgeu	a4,a5,10002bdc <TIMER1_Handler+0x86>
        tick_div = 0;
10002c8a:	4c040e23          	sb	zero,1244(s0)
    if (!is_gpadc_ilde()) return 0;
10002c8e:	10f030ef          	jal	1000659c <is_gpadc_ilde>
10002c92:	d55d                	beqz	a0,10002c40 <TIMER1_Handler+0xea>
    *mv = gpadc_get_sample(LS_ADC_CHANNEL);
10002c94:	4511                	li	a0,4
10002c96:	e15fd0ef          	jal	10000aaa <gpadc_get_sample>
10002c9a:	c02a                	sw	a0,0(sp)
    set_gpadc_idle();
10002c9c:	111030ef          	jal	100065ac <set_gpadc_idle>
            uint32_t diff = raw > avg ? raw - avg : avg - raw;
10002ca0:	49842783          	lw	a5,1176(s0)
10002ca4:	4502                	lw	a0,0(sp)
10002ca6:	04a7f563          	bgeu	a5,a0,10002cf0 <TIMER1_Handler+0x19a>
10002caa:	49842783          	lw	a5,1176(s0)
10002cae:	40f507b3          	sub	a5,a0,a5
            if (avg != 0 && diff > avg * 30U / 100U && ++rejects <= 3) {
10002cb2:	49842703          	lw	a4,1176(s0)
10002cb6:	c329                	beqz	a4,10002cf8 <TIMER1_Handler+0x1a2>
10002cb8:	49842703          	lw	a4,1176(s0)
10002cbc:	46f9                	li	a3,30
10002cbe:	02d70733          	mul	a4,a4,a3
10002cc2:	06400693          	li	a3,100
10002cc6:	02d75733          	divu	a4,a4,a3
10002cca:	02f77763          	bgeu	a4,a5,10002cf8 <TIMER1_Handler+0x1a2>
10002cce:	7fc44783          	lbu	a5,2044(s0)
10002cd2:	470d                	li	a4,3
10002cd4:	0785                	addi	a5,a5,1
10002cd6:	0ff7f793          	zext.b	a5,a5
10002cda:	7ef40e23          	sb	a5,2044(s0)
10002cde:	00f76d63          	bltu	a4,a5,10002cf8 <TIMER1_Handler+0x1a2>
                avg = push(avg);
10002ce2:	49842503          	lw	a0,1176(s0)
                avg = push(raw);
10002ce6:	b0ffd0ef          	jal	100007f4 <push>
10002cea:	48a42c23          	sw	a0,1176(s0)
10002cee:	bf89                	j	10002c40 <TIMER1_Handler+0xea>
            uint32_t diff = raw > avg ? raw - avg : avg - raw;
10002cf0:	49842783          	lw	a5,1176(s0)
10002cf4:	8f89                	sub	a5,a5,a0
10002cf6:	bf75                	j	10002cb2 <TIMER1_Handler+0x15c>
                rejects = 0;
10002cf8:	7e040e23          	sb	zero,2044(s0)
10002cfc:	b7ed                	j	10002ce6 <TIMER1_Handler+0x190>

10002cfe <TIMER0_Handler>:

ATTRIBUTE_ISR void TIMER0_Handler(void)
{
10002cfe:	1171                	addi	sp,sp,-4
10002d00:	c03e                	sw	a5,0(sp)
10002d02:	410087b7          	lui	a5,0x41008
10002d06:	00c7c783          	lbu	a5,12(a5) # 4100800c <__StackTop+0x2100400c>
    timerx_int_clear(TIMER0);
}
10002d0a:	4782                	lw	a5,0(sp)
10002d0c:	0111                	addi	sp,sp,4
10002d0e:	30200073          	mret

10002d12 <TIMER2_Handler>:

ATTRIBUTE_ISR void TIMER2_Handler(void)
{
10002d12:	fd810113          	addi	sp,sp,-40
10002d16:	ca2a                	sw	a0,20(sp)
    timer_disable(TIMER2);
10002d18:	4509                	li	a0,2
{
10002d1a:	c03e                	sw	a5,0(sp)
10002d1c:	d206                	sw	ra,36(sp)
10002d1e:	d016                	sw	t0,32(sp)
10002d20:	ce1a                	sw	t1,28(sp)
10002d22:	cc1e                	sw	t2,24(sp)
10002d24:	c82e                	sw	a1,16(sp)
10002d26:	c632                	sw	a2,12(sp)
10002d28:	c436                	sw	a3,8(sp)
10002d2a:	c23a                	sw	a4,4(sp)
    timer_disable(TIMER2);
10002d2c:	beffd0ef          	jal	1000091a <timer_disable>
10002d30:	410087b7          	lui	a5,0x41008
10002d34:	0347c783          	lbu	a5,52(a5) # 41008034 <__StackTop+0x21004034>
    timerx_int_clear(TIMER2);
}
10002d38:	5092                	lw	ra,36(sp)
10002d3a:	5282                	lw	t0,32(sp)
10002d3c:	4372                	lw	t1,28(sp)
10002d3e:	43e2                	lw	t2,24(sp)
10002d40:	4552                	lw	a0,20(sp)
10002d42:	45c2                	lw	a1,16(sp)
10002d44:	4632                	lw	a2,12(sp)
10002d46:	46a2                	lw	a3,8(sp)
10002d48:	4712                	lw	a4,4(sp)
10002d4a:	4782                	lw	a5,0(sp)
10002d4c:	02810113          	addi	sp,sp,40
10002d50:	30200073          	mret

10002d54 <UART1_Handler>:

ATTRIBUTE_ISR void UART1_Handler(void) {}
10002d54:	30200073          	mret

10002d58 <WDT_Handler>:
ATTRIBUTE_ISR void GPADC_Handler(void) {}
ATTRIBUTE_ISR void WDT_Handler(void) {}
10002d58:	30200073          	mret

10002d5c <TIMER3_Handler>:
ATTRIBUTE_ISR void TIMER3_Handler(void) {}
10002d5c:	30200073          	mret

10002d60 <TIMER4_Handler>:
ATTRIBUTE_ISR void TIMER4_Handler(void) {}
10002d60:	30200073          	mret

10002d64 <TIMER5_Handler>:
ATTRIBUTE_ISR void TIMER5_Handler(void) {}
10002d64:	30200073          	mret

10002d68 <TIMER6_Handler>:
ATTRIBUTE_ISR void TIMER6_Handler(void) {}
10002d68:	30200073          	mret

10002d6c <TIMER7_Handler>:
ATTRIBUTE_ISR void TIMER7_Handler(void) {}
10002d6c:	30200073          	mret

10002d70 <strlen>:
{
10002d70:	872a                	mv	a4,a0
    while(str[c++] != '\0');
10002d72:	4781                	li	a5,0
10002d74:	853e                	mv	a0,a5
10002d76:	0785                	addi	a5,a5,1
10002d78:	00f706b3          	add	a3,a4,a5
10002d7c:	fff6c683          	lbu	a3,-1(a3)
10002d80:	faf5                	bnez	a3,10002d74 <strlen+0x4>
}
10002d82:	8082                	ret

10002d84 <puts>:
{
10002d84:	1161                	addi	sp,sp,-8
10002d86:	c206                	sw	ra,4(sp)
10002d88:	c022                	sw	s0,0(sp)
10002d8a:	842a                	mv	s0,a0
    uart_send(LOG_UART, (void *)str, strlen(str));
10002d8c:	37d5                	jal	10002d70 <strlen>
10002d8e:	85aa                	mv	a1,a0
10002d90:	8522                	mv	a0,s0
10002d92:	912fe0ef          	jal	10000ea4 <uart_send.constprop.0>
    uart_send(LOG_UART, "\n", 1);
10002d96:	10007537          	lui	a0,0x10007
10002d9a:	0d850513          	addi	a0,a0,216 # 100070d8 <sens.7+0x4b8>
10002d9e:	4585                	li	a1,1
10002da0:	904fe0ef          	jal	10000ea4 <uart_send.constprop.0>
}
10002da4:	4092                	lw	ra,4(sp)
10002da6:	4402                	lw	s0,0(sp)
10002da8:	4501                	li	a0,0
10002daa:	0121                	addi	sp,sp,8
10002dac:	8082                	ret

10002dae <main>:
    dev_wdt_feed();
    lamp_seq_start(SEQ_BOOT, 1);    /* → 30 % → 점등 → 소등 → 대기 */
}

int main(void)
{
10002dae:	711d                	addi	sp,sp,-96
10002db0:	ce86                	sw	ra,92(sp)
10002db2:	cca2                	sw	s0,88(sp)
10002db4:	caa6                	sw	s1,84(sp)
    __asm volatile("mv %0, sp" : "=r"(sp));
10002db6:	870a                	mv	a4,sp
    for (volatile uint32_t *p = __HeapLimit; (uintptr_t)p < sp - 64U; p++) *p = PAINT;
10002db8:	200027b7          	lui	a5,0x20002
10002dbc:	c3a566b7          	lui	a3,0xc3a56
10002dc0:	6c078793          	addi	a5,a5,1728 # 200026c0 <__HeapLimit>
10002dc4:	fc070713          	addi	a4,a4,-64
10002dc8:	a3c68693          	addi	a3,a3,-1476 # c3a55a3c <__StackTop+0xa3a51a3c>
10002dcc:	22e7eae3          	bltu	a5,a4,10003800 <main+0xa52>
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10002dd0:	400107b7          	lui	a5,0x40010
10002dd4:	02800713          	li	a4,40
10002dd8:	20e78423          	sb	a4,520(a5) # 40010208 <__StackTop+0x2000c208>
10002ddc:	4725                	li	a4,9
10002dde:	20e784a3          	sb	a4,521(a5)
    SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = 1;
10002de2:	400006b7          	lui	a3,0x40000
10002de6:	52dc                	lw	a5,36(a3)
10002de8:	767d                	lui	a2,0xfffff
10002dea:	3ff60613          	addi	a2,a2,1023 # fffff3ff <__StackTop+0xdfffb3ff>
10002dee:	8ff1                	and	a5,a5,a2
10002df0:	4007e793          	ori	a5,a5,1024
10002df4:	d2dc                	sw	a5,36(a3)
	RESET_UART(uart_id);
10002df6:	40000793          	li	a5,1024
10002dfa:	c69c                	sw	a5,8(a3)
10002dfc:	da02                	sw	zero,52(sp)
10002dfe:	57d2                	lw	a5,52(sp)
10002e00:	20f754e3          	bge	a4,a5,10003808 <main+0xa5a>
10002e04:	400006b7          	lui	a3,0x40000
10002e08:	0006a423          	sw	zero,8(a3) # 40000008 <__StackTop+0x1fffc008>
    if( SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL == 2)
10002e0c:	52dc                	lw	a5,36(a3)
10002e0e:	4709                	li	a4,2
10002e10:	83a9                	srli	a5,a5,0xa
10002e12:	8b8d                	andi	a5,a5,3
10002e14:	1ee79fe3          	bne	a5,a4,10003812 <main+0xa64>
        return 48000000;
10002e18:	02dc7737          	lui	a4,0x2dc7
10002e1c:	c0070713          	addi	a4,a4,-1024 # 2dc6c00 <__ROM_SIZE+0x2d86c00>
    if( SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL == 2)
10002e20:	52dc                	lw	a5,36(a3)
    NVIC_SetPriority(irq_n, IRQ_HIGH_PRIORITY);
10002e22:	4561                	li	a0,24
    UARTx->LCR_b.DLAB = 1;
10002e24:	410017b7          	lui	a5,0x41001
10002e28:	00c7c683          	lbu	a3,12(a5) # 4100100c <__StackTop+0x20ffd00c>
 *        - BIT2: Watchdog reset
 *        - BIT3: Software reset
 */
uint32_t get_reset_flag(void) 
{
    return AON_CTRL->CPU_RST_RCD;
10002e2c:	40080437          	lui	s0,0x40080
10002e30:	f806e693          	ori	a3,a3,-128
10002e34:	00d78623          	sb	a3,12(a5)
    int divisor = ((get_uart_clk() / baudrate) >> 4);
10002e38:	66f1                	lui	a3,0x1c
10002e3a:	20068693          	addi	a3,a3,512 # 1c200 <log_dbg.c.056c97ac+0x6db>
10002e3e:	02d75733          	divu	a4,a4,a3
10002e42:	8311                	srli	a4,a4,0x4
    UARTx->DLL = divisor & 0xff;
10002e44:	0ff77713          	zext.b	a4,a4
10002e48:	00e78023          	sb	a4,0(a5)
    UARTx->DLH = (divisor >> 8) & 0xff;
10002e4c:	00078223          	sb	zero,4(a5)
    UARTx->DLF = fract;
10002e50:	0c078023          	sb	zero,192(a5)
    UARTx->LCR_b.DLAB = 0;
10002e54:	00c7c703          	lbu	a4,12(a5)
10002e58:	07f77713          	andi	a4,a4,127
10002e5c:	00e78623          	sb	a4,12(a5)
    UARTx->LCR &= (~LCR_PARITY_ENABLE);
10002e60:	00c7c703          	lbu	a4,12(a5)
10002e64:	0f777713          	andi	a4,a4,247
10002e68:	00e78623          	sb	a4,12(a5)
    UARTx->LCR |= LCR_WORD_SIZE_8;
10002e6c:	00c7c703          	lbu	a4,12(a5)
10002e70:	00376713          	ori	a4,a4,3
10002e74:	00e78623          	sb	a4,12(a5)
    UARTx->LCR &= LCR_STOP_BIT1;
10002e78:	00c7c703          	lbu	a4,12(a5)
10002e7c:	0fb77713          	andi	a4,a4,251
10002e80:	00e78623          	sb	a4,12(a5)
    UARTx->IER_b.ERBFI = 0;
10002e84:	0047c703          	lbu	a4,4(a5)
10002e88:	9b79                	andi	a4,a4,-2
10002e8a:	00e78223          	sb	a4,4(a5)
    UARTx->IER_b.ETBEI = 0;
10002e8e:	0047c703          	lbu	a4,4(a5)
10002e92:	9b75                	andi	a4,a4,-3
10002e94:	00e78223          	sb	a4,4(a5)
    UARTx->FCR_b.FIFOE = 0x1;
10002e98:	0087c703          	lbu	a4,8(a5)
10002e9c:	00176713          	ori	a4,a4,1
10002ea0:	00e78423          	sb	a4,8(a5)
    UARTx->FCR_b.RT = 1;
10002ea4:	0087c703          	lbu	a4,8(a5)
10002ea8:	03f77713          	andi	a4,a4,63
10002eac:	04076713          	ori	a4,a4,64
10002eb0:	00e78423          	sb	a4,8(a5)
    NVIC_SetPriority(irq_n, IRQ_HIGH_PRIORITY);
10002eb4:	f6bfd0ef          	jal	10000e1e <csi_vic_set_prio.constprop.0>
    CLIC->CLICINT[IRQn].IE |= CLIC_INTIE_IE_Msk;
10002eb8:	e0801737          	lui	a4,0xe0801
10002ebc:	06174783          	lbu	a5,97(a4) # e0801061 <__StackTop+0xc07fd061>
    ble_stack_paint();
#if (LOG_ENABLE)
    log_dbg_init();
    log_printf("10N20 V1.7.1 BLE_APP:%d BUSY:%d/%d RF_WD:%d (%s %s)\n", BLE_APP,
10002ec0:	6685                	lui	a3,0x1
10002ec2:	10007537          	lui	a0,0x10007
10002ec6:	0017e793          	ori	a5,a5,1
10002eca:	06f700a3          	sb	a5,97(a4)
10002ece:	100077b7          	lui	a5,0x10007
10002ed2:	fa078793          	addi	a5,a5,-96 # 10006fa0 <sens.7+0x380>
10002ed6:	4705                	li	a4,1
10002ed8:	c03e                	sw	a5,0(sp)
10002eda:	100077b7          	lui	a5,0x10007
10002ede:	85ba                	mv	a1,a4
10002ee0:	bb868693          	addi	a3,a3,-1096 # bb8 <__STACK_SIZE+0x7b8>
10002ee4:	f5c78793          	addi	a5,a5,-164 # 10006f5c <sens.7+0x33c>
10002ee8:	3e800613          	li	a2,1000
10002eec:	f6850513          	addi	a0,a0,-152 # 10006f68 <sens.7+0x348>
10002ef0:	cf5fe0ef          	jal	10001be4 <log_printf>
               BLE_BUSY_PERIOD_MS, BLE_BUSY_HOLD_MS, RF_WATCHDOG, __DATE__, __TIME__);
    log_printf("SDK_VERSION:%x SDK_DATE:%x\n", SDK_VERSION, SDK_DATE);
10002ef4:	20260637          	lui	a2,0x20260
10002ef8:	65c1                	lui	a1,0x10
10002efa:	10007537          	lui	a0,0x10007
10002efe:	61760613          	addi	a2,a2,1559 # 20260617 <__StackTop+0x25c617>
10002f02:	10158593          	addi	a1,a1,257 # 10101 <driver_flash.c.bd69ea04+0x1a8>
10002f06:	fac50513          	addi	a0,a0,-84 # 10006fac <sens.7+0x38c>
10002f0a:	cdbfe0ef          	jal	10001be4 <log_printf>
10002f0e:	08045583          	lhu	a1,128(s0) # 40080080 <__StackTop+0x2007c080>
#endif
#if (DIAG_LOG)
    log_printf("RESET record:%x\n", get_reset_flag());  /* 지난 리셋의 원인 비트 */
10002f12:	10007537          	lui	a0,0x10007
10002f16:	fc850513          	addi	a0,a0,-56 # 10006fc8 <sens.7+0x3a8>
10002f1a:	ccbfe0ef          	jal	10001be4 <log_printf>
 * 
 * @note Write 1 to corresponding bits to clear status
 */
void clear_reset_flag(uint32_t d) 
{
    AON_CTRL->CPU_RST_CLR = d;
10002f1e:	3ff00793          	li	a5,1023
10002f22:	08f41223          	sh	a5,132(s0)
void group_init(void)
{
    static const uint8_t head[] = { 0x00, 0x00, 0x42, 0x25 };
    static const uint8_t tail[] = { 0x02, 0x01, 0x06, 0x1B, 0x03, 0x00, 0x01 };
#if (RF_WATCHDOG)
    uint8_t *bufs[] = { tx_ir, tx_motion, tx_sync, tx_kick };
10002f26:	10007437          	lui	s0,0x10007
    clear_reset_flag(0x3ff);                            /* 지워 두어야 다음 리셋 원인만 남음 */
#endif
    flash_unlock();
10002f2a:	0fffe097          	auipc	ra,0xfffe
10002f2e:	932080e7          	jalr	-1742(ra) # 2000085c <flash_unlock>
10002f32:	80440413          	addi	s0,s0,-2044 # 10006804 <hold.8>
10002f36:	4641                	li	a2,16
10002f38:	28c40593          	addi	a1,s0,652
10002f3c:	1868                	addi	a0,sp,60
10002f3e:	72a030ef          	jal	10006668 <memcpy>
    memcpy(lamp_addr, MAC_ADDR, 6);
10002f42:	200027b7          	lui	a5,0x20002
10002f46:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
10002f4a:	c63e                	sw	a5,12(sp)
10002f4c:	1003f7b7          	lui	a5,0x1003f
10002f50:	4398                	lw	a4,0(a5)
10002f52:	46b2                	lw	a3,12(sp)
10002f54:	2ee6a423          	sw	a4,744(a3)
10002f58:	0047d783          	lhu	a5,4(a5) # 1003f004 <__etext+0x37c44>
10002f5c:	2ef69623          	sh	a5,748(a3)
    if (addr_blank(lamp_addr)) {
10002f60:	afbfd0ef          	jal	10000a5a <addr_blank.constprop.0>
10002f64:	0a050de3          	beqz	a0,1000381e <main+0xa70>
        flash_get_device_addr(lamp_addr);
10002f68:	0fffe097          	auipc	ra,0xfffe
10002f6c:	b08080e7          	jalr	-1272(ra) # 20000a70 <flash_get_device_addr.constprop.0>
        if (addr_blank(lamp_addr)) {
10002f70:	aebfd0ef          	jal	10000a5a <addr_blank.constprop.0>
10002f74:	0a050be3          	beqz	a0,1000382a <main+0xa7c>
            memcpy(lamp_addr, fixed, 6);
10002f78:	4732                	lw	a4,12(sp)
10002f7a:	4e1027b7          	lui	a5,0x4e102
10002f7e:	07d5                	addi	a5,a5,21 # 4e102015 <__StackTop+0x2e0fe015>
10002f80:	2ef72423          	sw	a5,744(a4)
            src = "fixed";
10002f84:	100074b7          	lui	s1,0x10007
            memcpy(lamp_addr, fixed, 6);
10002f88:	65300793          	li	a5,1619
10002f8c:	2ef71623          	sh	a5,748(a4)
            src = "fixed";
10002f90:	f1c48493          	addi	s1,s1,-228 # 10006f1c <sens.7+0x2fc>
               lamp_addr[2], lamp_addr[1], lamp_addr[0], group_my_id(), src);
10002f94:	c50fd0ef          	jal	100003e4 <group_my_id>
    log_printf("ID addr:%x %x %x %x %x %x id:%d from %s\n", lamp_addr[5], lamp_addr[4], lamp_addr[3],
10002f98:	47b2                	lw	a5,12(sp)
10002f9a:	c22a                	sw	a0,4(sp)
10002f9c:	c426                	sw	s1,8(sp)
10002f9e:	2e87c783          	lbu	a5,744(a5)
10002fa2:	4732                	lw	a4,12(sp)
10002fa4:	46b2                	lw	a3,12(sp)
10002fa6:	c03e                	sw	a5,0(sp)
10002fa8:	4632                	lw	a2,12(sp)
10002faa:	47b2                	lw	a5,12(sp)
10002fac:	45b2                	lw	a1,12(sp)
10002fae:	2ea74703          	lbu	a4,746(a4)
10002fb2:	2e97c783          	lbu	a5,745(a5)
10002fb6:	2eb6c683          	lbu	a3,747(a3)
10002fba:	2ec64603          	lbu	a2,748(a2)
10002fbe:	2ed5c583          	lbu	a1,749(a1)
10002fc2:	10007537          	lui	a0,0x10007
10002fc6:	fdc50513          	addi	a0,a0,-36 # 10006fdc <sens.7+0x3bc>
10002fca:	c1bfe0ef          	jal	10001be4 <log_printf>
    uint8_t *bufs[] = { tx_ir, tx_motion, tx_sync };
#endif

    lamp_addr_init();

    for (uint32_t i = 0; i < COUNT(bufs); i++) {
10002fce:	187c                	addi	a5,sp,60
        memcpy(bufs[i], head, sizeof(head));
10002fd0:	4384                	lw	s1,0(a5)
10002fd2:	4611                	li	a2,4
10002fd4:	29c40593          	addi	a1,s0,668
10002fd8:	8526                	mv	a0,s1
10002fda:	c83e                	sw	a5,16(sp)
10002fdc:	68c030ef          	jal	10006668 <memcpy>
        memcpy(bufs[i] + 4, MAC_ADDR, 6);
10002fe0:	4619                	li	a2,6
10002fe2:	1003f5b7          	lui	a1,0x1003f
10002fe6:	00448513          	addi	a0,s1,4
10002fea:	67e030ef          	jal	10006668 <memcpy>
        memcpy(bufs[i] + 10, tail, sizeof(tail));
10002fee:	461d                	li	a2,7
10002ff0:	2a040593          	addi	a1,s0,672
10002ff4:	00a48513          	addi	a0,s1,10
10002ff8:	670030ef          	jal	10006668 <memcpy>
    for (uint32_t i = 0; i < COUNT(bufs); i++) {
10002ffc:	47c2                	lw	a5,16(sp)
10002ffe:	00f8                	addi	a4,sp,76
10003000:	0791                	addi	a5,a5,4
10003002:	fcf717e3          	bne	a4,a5,10002fd0 <main+0x222>
    }
#if (RF_WATCHDOG)
    frame_fill(tx_kick, GROUP_NONE, 0, 0, 0, 0);
10003006:	4532                	lw	a0,12(sp)
10003008:	4681                	li	a3,0
1000300a:	4781                	li	a5,0
1000300c:	4701                	li	a4,0
1000300e:	4601                	li	a2,0
10003010:	0ff00593          	li	a1,255
10003014:	47050513          	addi	a0,a0,1136
#endif
    rf_private_2g4_init(&rf_cfg);
10003018:	200004b7          	lui	s1,0x20000
    frame_fill(tx_kick, GROUP_NONE, 0, 0, 0, 0);
1000301c:	888fe0ef          	jal	100010a4 <frame_fill>
    rf_private_2g4_init(&rf_cfg);
10003020:	0c048493          	addi	s1,s1,192 # 200000c0 <floor_hold>
10003024:	00848513          	addi	a0,s1,8
10003028:	598030ef          	jal	100065c0 <rf_private_2g4_init>
    rf_2g4_set_tx_power(RF_TX_DBM);
1000302c:	4529                	li	a0,10
1000302e:	544030ef          	jal	10006572 <rf_2g4_set_tx_power>
    rf_private_2g4_rx_data(rf_2g4_rx_data_buf, MAX_RF_LENGTH, rf_cfg.channel);
10003032:	0084d603          	lhu	a2,8(s1)
10003036:	20002537          	lui	a0,0x20002
1000303a:	02700593          	li	a1,39
1000303e:	69050513          	addi	a0,a0,1680 # 20002690 <rf_2g4_rx_data_buf>
10003042:	3fa030ef          	jal	1000643c <rf_private_2g4_rx_data>
    s_scl_mask = (1UL << s_scl_pin);
10003046:	4732                	lw	a4,12(sp)
10003048:	001007b7          	lui	a5,0x100
1000304c:	3af72a23          	sw	a5,948(a4)
    s_sda_mask = (1UL << s_sda_pin);
10003050:	000807b7          	lui	a5,0x80
10003054:	3af72c23          	sw	a5,952(a4)
    scl_release_high();
10003058:	e39fd0ef          	jal	10000e90 <scl_release_high>
    sda_release_high();
1000305c:	e3ffd0ef          	jal	10000e9a <sda_release_high>
    delay_us(5);
10003060:	4515                	li	a0,5
10003062:	0fffe097          	auipc	ra,0xfffe
10003066:	02e080e7          	jalr	46(ra) # 20001090 <delay_us>
    gpadc_channel_Init(LS_ADC_CHANNEL);
1000306a:	4511                	li	a0,4
1000306c:	980fe0ef          	jal	100011ec <gpadc_channel_Init>
    }
}

void ir_init(void (*gap_callback)(void))
{
    gap_cb = gap_callback;
10003070:	4732                	lw	a4,12(sp)
10003072:	200017b7          	lui	a5,0x20001
10003076:	a4e78793          	addi	a5,a5,-1458 # 20000a4e <dev_radar_pause>
    gpio_set_input(IR_RECEIVER_PIN, GPIO_MODE_IN_PULL_UP);
1000307a:	4509                	li	a0,2
    gap_cb = gap_callback;
1000307c:	38f72823          	sw	a5,912(a4)
    gpio_set_input(IR_RECEIVER_PIN, GPIO_MODE_IN_PULL_UP);
10003080:	dd9fd0ef          	jal	10000e58 <gpio_set_input.constprop.0>
}

void gpio_interrupt_config(uint32_t gpio_bits,GPIO_IT_TYPE_E int_type)
{

	GPIO_INTR->GPIO_IE |= gpio_bits;
10003084:	400107b7          	lui	a5,0x40010
10003088:	14078793          	addi	a5,a5,320 # 40010140 <__StackTop+0x2000c140>
1000308c:	4398                	lw	a4,0(a5)
	
	*(uint32_t*)(GPIO_INTR_BASE + int_type) |= gpio_bits;
	
	NVIC_SetPriority(GPIO_IRQn, IRQ_HIGH_PRIORITY);
1000308e:	02000513          	li	a0,32
	GPIO_INTR->GPIO_IE |= gpio_bits;
10003092:	00276713          	ori	a4,a4,2
10003096:	c398                	sw	a4,0(a5)
	*(uint32_t*)(GPIO_INTR_BASE + int_type) |= gpio_bits;
10003098:	400107b7          	lui	a5,0x40010
1000309c:	1a078793          	addi	a5,a5,416 # 400101a0 <__StackTop+0x2000c1a0>
100030a0:	4398                	lw	a4,0(a5)
100030a2:	00276713          	ori	a4,a4,2
100030a6:	c398                	sw	a4,0(a5)
	NVIC_SetPriority(GPIO_IRQn, IRQ_HIGH_PRIORITY);
100030a8:	d77fd0ef          	jal	10000e1e <csi_vic_set_prio.constprop.0>
100030ac:	e0801737          	lui	a4,0xe0801
100030b0:	08174783          	lbu	a5,129(a4) # e0801081 <__StackTop+0xc07fd081>
    gpio_interrupt_config(IR_RECEIVER_PIN, GPIO_IT_FALLING);
    log_printf("IR Receiver Init\n");
100030b4:	10007537          	lui	a0,0x10007
100030b8:	00850513          	addi	a0,a0,8 # 10007008 <sens.7+0x3e8>
100030bc:	0017e793          	ori	a5,a5,1
100030c0:	08f700a3          	sb	a5,129(a4)
100030c4:	b21fe0ef          	jal	10001be4 <log_printf>
    flash_read(SETTINGS_ADDR, (uint8_t *)&magic, sizeof(magic));
100030c8:	4611                	li	a2,4
100030ca:	182c                	addi	a1,sp,56
100030cc:	1003c537          	lui	a0,0x1003c
    uint32_t magic = 0;
100030d0:	dc02                	sw	zero,56(sp)
    flash_read(SETTINGS_ADDR, (uint8_t *)&magic, sizeof(magic));
100030d2:	0fffe097          	auipc	ra,0xfffe
100030d6:	d72080e7          	jalr	-654(ra) # 20000e44 <flash_read>
    if (magic == SETTINGS_MAGIC) {
100030da:	5762                	lw	a4,56(sp)
100030dc:	a5a5a7b7          	lui	a5,0xa5a5a
100030e0:	5a578793          	addi	a5,a5,1445 # a5a5a5a5 <__StackTop+0x85a565a5>
100030e4:	74f71963          	bne	a4,a5,10003836 <main+0xa88>
        uint32_t ext = 0xFFFFFFFFU;
100030e8:	57fd                	li	a5,-1
100030ea:	de3e                	sw	a5,60(sp)
        flash_read(SETTINGS_ADDR + sizeof(magic), (uint8_t *)&cfg, sizeof(cfg));
100030ec:	1003c537          	lui	a0,0x1003c
100030f0:	200027b7          	lui	a5,0x20002
100030f4:	cf078593          	addi	a1,a5,-784 # 20001cf0 <cfg>
100030f8:	4651                	li	a2,20
100030fa:	0511                	addi	a0,a0,4 # 1003c004 <__etext+0x34c44>
100030fc:	0fffe097          	auipc	ra,0xfffe
10003100:	d48080e7          	jalr	-696(ra) # 20000e44 <flash_read>
        flash_read(EXT_ADDR, (uint8_t *)&ext, sizeof(ext));
10003104:	1003c537          	lui	a0,0x1003c
10003108:	4611                	li	a2,4
1000310a:	186c                	addi	a1,sp,60
1000310c:	0561                	addi	a0,a0,24 # 1003c018 <__etext+0x34c58>
1000310e:	0fffe097          	auipc	ra,0xfffe
10003112:	d36080e7          	jalr	-714(ra) # 20000e44 <flash_read>
        cfg_chase_ms = chase_ms_ok(ext & 0xFFFFU) ? (uint16_t)ext : CHASE_STEP_MS;
10003116:	57f2                	lw	a5,60(sp)
    return ms == CHASE_STEP_MS || ms == CHASE_STEP_KEY_0B_LONG || ms == CHASE_STEP_KEY_0F_LONG;
10003118:	12c00613          	li	a2,300
        cfg_chase_ms = chase_ms_ok(ext & 0xFFFFU) ? (uint16_t)ext : CHASE_STEP_MS;
1000311c:	01079693          	slli	a3,a5,0x10
10003120:	82c1                	srli	a3,a3,0x10
    return ms == CHASE_STEP_MS || ms == CHASE_STEP_KEY_0B_LONG || ms == CHASE_STEP_KEY_0F_LONG;
10003122:	873e                	mv	a4,a5
10003124:	00c68b63          	beq	a3,a2,1000313a <main+0x38c>
10003128:	19000593          	li	a1,400
1000312c:	00b68763          	beq	a3,a1,1000313a <main+0x38c>
10003130:	1f400593          	li	a1,500
10003134:	00b68363          	beq	a3,a1,1000313a <main+0x38c>
10003138:	8732                	mv	a4,a2
1000313a:	c83e                	sw	a5,16(sp)
        saved = cfg;
1000313c:	200027b7          	lui	a5,0x20002
10003140:	cf078593          	addi	a1,a5,-784 # 20001cf0 <cfg>
10003144:	47b2                	lw	a5,12(sp)
10003146:	4651                	li	a2,20
        cfg_chase_ms = chase_ms_ok(ext & 0xFFFFU) ? (uint16_t)ext : CHASE_STEP_MS;
10003148:	00e49223          	sh	a4,4(s1)
        saved = cfg;
1000314c:	41c78513          	addi	a0,a5,1052
10003150:	518030ef          	jal	10006668 <memcpy>
        saved_chase = (uint16_t)ext;    /* 0xFFFF(이전 펌웨어)면 다음 저장 때 같이 씀 */
10003154:	4732                	lw	a4,12(sp)
10003156:	47c2                	lw	a5,16(sp)
10003158:	42f71823          	sh	a5,1072(a4)
        saved_valid = 1;
1000315c:	4785                	li	a5,1
1000315e:	40f70c23          	sb	a5,1048(a4)
    if (!(cfg.flags & FL_MARK))         /* V1.2 원본 */
10003162:	01d70783          	lb	a5,29(a4)
10003166:	0007c663          	bltz	a5,10003172 <main+0x3c4>
        cfg.flags = FL_MARK | (FADE_DEFAULT_ON ? FL_FADE : 0U);
1000316a:	fc000793          	li	a5,-64
1000316e:	00f70ea3          	sb	a5,29(a4)
    if (cfg.on_pct & 0x80U)             /* patched 의 ±5 % 저장 형식 (bit7 = 절대 %) */
10003172:	47b2                	lw	a5,12(sp)
10003174:	01e7c783          	lbu	a5,30(a5)
10003178:	01879713          	slli	a4,a5,0x18
1000317c:	8761                	srai	a4,a4,0x18
1000317e:	00075763          	bgez	a4,1000318c <main+0x3de>
        cfg.on_pct &= 0x7FU;
10003182:	4732                	lw	a4,12(sp)
10003184:	07f7f793          	andi	a5,a5,127
10003188:	00f70f23          	sb	a5,30(a4)
    if (cfg.on_pct > 100U || cfg.on_pct == 0U) cfg.on_pct = ON_FIRST_BOOT_PCT;
1000318c:	17fd                	addi	a5,a5,-1
1000318e:	0ff7f793          	zext.b	a5,a5
10003192:	06300713          	li	a4,99
10003196:	00f77763          	bgeu	a4,a5,100031a4 <main+0x3f6>
1000319a:	4732                	lw	a4,12(sp)
1000319c:	06400793          	li	a5,100
100031a0:	00f70f23          	sb	a5,30(a4)
    if (cfg.standby_pct > 100U) cfg.standby_pct = FACTORY_STANDBY_PCT;
100031a4:	47b2                	lw	a5,12(sp)
100031a6:	01f7c703          	lbu	a4,31(a5)
100031aa:	06400793          	li	a5,100
100031ae:	00e7f663          	bgeu	a5,a4,100031ba <main+0x40c>
100031b2:	4732                	lw	a4,12(sp)
100031b4:	47d1                	li	a5,20
100031b6:	00f70fa3          	sb	a5,31(a4)
    if (cfg.manual_pct > 100U)  cfg.manual_pct = 100U;
100031ba:	47b2                	lw	a5,12(sp)
100031bc:	02f7c703          	lbu	a4,47(a5)
100031c0:	06400793          	li	a5,100
100031c4:	00e7f563          	bgeu	a5,a4,100031ce <main+0x420>
100031c8:	4732                	lw	a4,12(sp)
100031ca:	02f707a3          	sb	a5,47(a4)
    if (cfg.mode > MODE_OFF)    cfg.mode = MODE_SENSOR;
100031ce:	47b2                	lw	a5,12(sp)
100031d0:	01c7c703          	lbu	a4,28(a5)
100031d4:	4789                	li	a5,2
100031d6:	00e7f663          	bgeu	a5,a4,100031e2 <main+0x434>
100031da:	4732                	lw	a4,12(sp)
100031dc:	4785                	li	a5,1
100031de:	00f70e23          	sb	a5,28(a4)
    if (cfg.sens == 0U || cfg.sens > 1000000U) cfg.sens = SENS_FACTORY;
100031e2:	47b2                	lw	a5,12(sp)
100031e4:	5398                	lw	a4,32(a5)
100031e6:	000f47b7          	lui	a5,0xf4
100031ea:	23f78793          	addi	a5,a5,575 # f423f <__ROM_SIZE+0xb423f>
100031ee:	177d                	addi	a4,a4,-1
100031f0:	00e7f763          	bgeu	a5,a4,100031fe <main+0x450>
100031f4:	4732                	lw	a4,12(sp)
100031f6:	67a5                	lui	a5,0x9
100031f8:	8b878793          	addi	a5,a5,-1864 # 88b8 <lamp.c.529b4077+0x7c8>
100031fc:	d31c                	sw	a5,32(a4)
    if (cfg.hold_ms < 1000U || cfg.hold_ms > 3600000U) cfg.hold_ms = FACTORY_HOLD_S * 1000U;
100031fe:	47b2                	lw	a5,12(sp)
10003200:	53d8                	lw	a4,36(a5)
10003202:	0036f7b7          	lui	a5,0x36f
10003206:	a9878793          	addi	a5,a5,-1384 # 36ea98 <__ROM_SIZE+0x32ea98>
1000320a:	c1870713          	addi	a4,a4,-1000
1000320e:	00e7f763          	bgeu	a5,a4,1000321c <main+0x46e>
10003212:	4732                	lw	a4,12(sp)
10003214:	6791                	lui	a5,0x4
10003216:	a9878793          	addi	a5,a5,-1384 # 3a98 <__STACK_SIZE+0x3698>
1000321a:	d35c                	sw	a5,36(a4)
    flash_read(STORE_ADDR, (uint8_t *)&store, sizeof(store));
1000321c:	47b2                	lw	a5,12(sp)
1000321e:	02000613          	li	a2,32
10003222:	1003d537          	lui	a0,0x1003d
10003226:	3f878693          	addi	a3,a5,1016
1000322a:	85b6                	mv	a1,a3
1000322c:	0fffe097          	auipc	ra,0xfffe
10003230:	c18080e7          	jalr	-1000(ra) # 20000e44 <flash_read>
    have_key = (uint8_t)(store.magic == STORE_MAGIC && store.check == store_sum(&store));
10003234:	47b2                	lw	a5,12(sp)
10003236:	200026b7          	lui	a3,0x20002
1000323a:	0cc68693          	addi	a3,a3,204 # 200020cc <store>
1000323e:	3f87a703          	lw	a4,1016(a5)
10003242:	314557b7          	lui	a5,0x31455
10003246:	c4278793          	addi	a5,a5,-958 # 31454c42 <__StackTop+0x11450c42>
1000324a:	02f71863          	bne	a4,a5,1000327a <main+0x4cc>
1000324e:	47b2                	lw	a5,12(sp)
    for (uint32_t i = 0; i < sizeof(*s) - sizeof(s->check); i++) sum = sum * 31U + p[i];
10003250:	4701                	li	a4,0
10003252:	437d                	li	t1,31
    have_key = (uint8_t)(store.magic == STORE_MAGIC && store.check == store_sum(&store));
10003254:	4147a603          	lw	a2,1044(a5)
    uint32_t sum = 0x5A5A5A5AU;
10003258:	5a5a67b7          	lui	a5,0x5a5a6
1000325c:	a5a78793          	addi	a5,a5,-1446 # 5a5a5a5a <__StackTop+0x3a5a1a5a>
    for (uint32_t i = 0; i < sizeof(*s) - sizeof(s->check); i++) sum = sum * 31U + p[i];
10003260:	45f1                	li	a1,28
10003262:	026787b3          	mul	a5,a5,t1
10003266:	00e68533          	add	a0,a3,a4
1000326a:	00054503          	lbu	a0,0(a0) # 1003d000 <__etext+0x35c40>
1000326e:	0705                	addi	a4,a4,1
10003270:	97aa                	add	a5,a5,a0
10003272:	feb718e3          	bne	a4,a1,10003262 <main+0x4b4>
    have_key = (uint8_t)(store.magic == STORE_MAGIC && store.check == store_sum(&store));
10003276:	5ef60763          	beq	a2,a5,10003864 <main+0xab6>
1000327a:	47b2                	lw	a5,12(sp)
    if (!have_key) memset(&store, 0, sizeof(store));
1000327c:	4581                	li	a1,0
1000327e:	02000613          	li	a2,32
10003282:	8536                	mv	a0,a3
    have_key = (uint8_t)(store.magic == STORE_MAGIC && store.check == store_sum(&store));
10003284:	4c0781a3          	sb	zero,1219(a5)
    if (!have_key) memset(&store, 0, sizeof(store));
10003288:	3f8030ef          	jal	10006680 <memset>
    have_key = (uint8_t)(store.magic == STORE_MAGIC && store.check == store_sum(&store));
1000328c:	4581                	li	a1,0
    applied_seq = store.auth_seq;
1000328e:	47b2                	lw	a5,12(sp)
    log_printf("BLE key:%d site:%x seq:%x\n", have_key, store.site, store.auth_seq);
10003290:	10007537          	lui	a0,0x10007
10003294:	01c50513          	addi	a0,a0,28 # 1000701c <sens.7+0x3fc>
    applied_seq = store.auth_seq;
10003298:	4107a683          	lw	a3,1040(a5)
    log_printf("BLE key:%d site:%x seq:%x\n", have_key, store.site, store.auth_seq);
1000329c:	40c7a603          	lw	a2,1036(a5)
    applied_seq = store.auth_seq;
100032a0:	4cd7a423          	sw	a3,1224(a5)
    log_printf("BLE key:%d site:%x seq:%x\n", have_key, store.site, store.auth_seq);
100032a4:	941fe0ef          	jal	10001be4 <log_printf>
	pwm_init_struct.timer_loadcount = pwm_cfg->pwm_Cycle_CNT - pwm_cfg->pwm_Init_Duty_CNT -2;
100032a8:	6785                	lui	a5,0x1
100032aa:	bb678793          	addi	a5,a5,-1098 # bb6 <__STACK_SIZE+0x7b6>
100032ae:	c0be                	sw	a5,64(sp)
	pwm_init_struct.timer_pwm_en = TIMER_PWM_ENABLE;
100032b0:	47a1                	li	a5,8
100032b2:	02f11e23          	sh	a5,60(sp)
	timer_disable(pwm_cfg->pwm_CH);
100032b6:	4511                	li	a0,4
	pwm_init_struct.timer_mode = TIMER_MODE_USER_DEFINED;
100032b8:	4789                	li	a5,2
100032ba:	02f10f23          	sb	a5,62(sp)
	pwm_init_struct.timer_clk_divide = TIMER_CLK_DIVIDE_2;
100032be:	c482                	sw	zero,72(sp)
	pwm_init_struct.timer_clk = TIMER_CLK_SEL_XTAL24M;
100032c0:	04011223          	sh	zero,68(sp)
	timer_disable(pwm_cfg->pwm_CH);
100032c4:	e56fd0ef          	jal	1000091a <timer_disable>
	timer_param_init(pwm_cfg->pwm_CH,&pwm_init_struct);
100032c8:	186c                	addi	a1,sp,60
100032ca:	4511                	li	a0,4
100032cc:	e64fd0ef          	jal	10000930 <timer_param_init>
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
100032d0:	400107b7          	lui	a5,0x40010
100032d4:	02600713          	li	a4,38
100032d8:	20e78223          	sb	a4,516(a5) # 40010204 <__StackTop+0x2000c204>
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  |= (TIMER_INTR_DISABLE);
100032dc:	410087b7          	lui	a5,0x41008
100032e0:	4fb8                	lw	a4,88(a5)
100032e2:	00476713          	ori	a4,a4,4
100032e6:	cfb8                	sw	a4,88(a5)
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  |= ENABLE ;
100032e8:	4fb8                	lw	a4,88(a5)
100032ea:	00176713          	ori	a4,a4,1
100032ee:	cfb8                	sw	a4,88(a5)
	for(int i=0;i<300;i++)asm("nop");
100032f0:	4781                	li	a5,0
100032f2:	12c00713          	li	a4,300
100032f6:	0001                	nop
100032f8:	0785                	addi	a5,a5,1 # 41008001 <__StackTop+0x21004001>
100032fa:	fee79ee3          	bne	a5,a4,100032f6 <main+0x548>
	uint32_t tmpreg = *(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_cfg->pwm_CH)* 0x14);
100032fe:	41008737          	lui	a4,0x41008
10003302:	4f3c                	lw	a5,88(a4)
    log_printf("dev_light_init\n");
10003304:	10007537          	lui	a0,0x10007
10003308:	03850513          	addi	a0,a0,56 # 10007038 <sens.7+0x418>
	tmpreg |= TIMER_PWM0N100_ENABLE;
1000330c:	0107e793          	ori	a5,a5,16
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_cfg->pwm_CH)* 0x14) = tmpreg;
10003310:	cf3c                	sw	a5,88(a4)
10003312:	8d3fe0ef          	jal	10001be4 <log_printf>
    gpio_set_output(1UL << LED_GPIO, LED_ACTIVE_LOW ? GPIO_HIGH : GPIO_LOW);   /* 꺼짐으로 시작 */
10003316:	4585                	li	a1,1
10003318:	08000513          	li	a0,128
1000331c:	da8fd0ef          	jal	100008c4 <gpio_set_output>
    state = LAMP_SEQ;
10003320:	4732                	lw	a4,12(sp)
10003322:	4791                	li	a5,4
    gpio_set_input(1UL << EM_GPIO, GPIO_MODE_IN_PULL_UP);
10003324:	00200537          	lui	a0,0x200
    state = LAMP_SEQ;
10003328:	c31c                	sw	a5,0(a4)
    boot_done = 0;
1000332a:	00070c23          	sb	zero,24(a4) # 41008018 <__StackTop+0x21004018>
    gpio_set_input(1UL << EM_GPIO, GPIO_MODE_IN_PULL_UP);
1000332e:	b2bfd0ef          	jal	10000e58 <gpio_set_input.constprop.0>
    em_t = NOW();
10003332:	47b2                	lw	a5,12(sp)
10003334:	4732                	lw	a4,12(sp)
        DELAY_MS(2);                                    /* 풀업 안정 */
10003336:	4509                	li	a0,2
    em_t = NOW();
10003338:	47dc                	lw	a5,12(a5)
1000333a:	56f72c23          	sw	a5,1400(a4)
        DELAY_MS(2);                                    /* 풀업 안정 */
1000333e:	ceafd0ef          	jal	10000828 <clkcal_delayms>
        for (uint8_t i = 0; i < 10U; i++) {
10003342:	4781                	li	a5,0
        uint8_t n = 0;
10003344:	4701                	li	a4,0
	uint32_t read_gpio_val = GPIO_INOUT->GPIO_I;
10003346:	400106b7          	lui	a3,0x40010
1000334a:	06c1                	addi	a3,a3,16 # 40010010 <__StackTop+0x2000c010>
1000334c:	4a94                	lw	a3,16(a3)
	if(gpio_bits&read_gpio_val)
1000334e:	00a69613          	slli	a2,a3,0xa
10003352:	00064563          	bltz	a2,1000335c <main+0x5ae>
            if (!gpio_read_bits(1UL << EM_GPIO)) n++;
10003356:	0705                	addi	a4,a4,1
10003358:	0ff77713          	zext.b	a4,a4
            DELAY_MS(1);
1000335c:	4505                	li	a0,1
1000335e:	ca3a                	sw	a4,20(sp)
10003360:	c83e                	sw	a5,16(sp)
10003362:	cc6fd0ef          	jal	10000828 <clkcal_delayms>
        for (uint8_t i = 0; i < 10U; i++) {
10003366:	47c2                	lw	a5,16(sp)
10003368:	46a9                	li	a3,10
1000336a:	4752                	lw	a4,20(sp)
1000336c:	0785                	addi	a5,a5,1
1000336e:	0ff7f793          	zext.b	a5,a5
10003372:	fcd79ae3          	bne	a5,a3,10003346 <main+0x598>
        if (n == 10U) {
10003376:	00f71a63          	bne	a4,a5,1000338a <main+0x5dc>
            em_on = 1;
1000337a:	4732                	lw	a4,12(sp)
1000337c:	4785                	li	a5,1
            dev_light_set(EM_DUTY);
1000337e:	5dc00513          	li	a0,1500
            em_on = 1;
10003382:	02f70823          	sb	a5,48(a4)
            dev_light_set(EM_DUTY);
10003386:	b1cfd0ef          	jal	100006a2 <dev_light_set>
    hal_clock_time_run();
1000338a:	ea4fd0ef          	jal	10000a2e <hal_clock_time_run>
    uint32_t from = LIGHT_FULL * 10 / 100, to = lit_duty(cfg.on_pct);
1000338e:	47b2                	lw	a5,12(sp)
10003390:	01e7c703          	lbu	a4,30(a5)
static uint32_t lit_duty(uint8_t pct) { return pct ? (uint32_t)pct * (LIGHT_FULL / 100U) - 1U : 0U; }
10003394:	4781                	li	a5,0
10003396:	c711                	beqz	a4,100033a2 <main+0x5f4>
10003398:	47f9                	li	a5,30
1000339a:	02f70733          	mul	a4,a4,a5
1000339e:	fff70793          	addi	a5,a4,-1
100033a2:	12c00613          	li	a2,300
100033a6:	ed478313          	addi	t1,a5,-300
100033aa:	8e1d                	sub	a2,a2,a5
100033ac:	4681                	li	a3,0
100033ae:	4581                	li	a1,0
    for (uint32_t i = 0; i <= steps; i++) {
100033b0:	4701                	li	a4,0
        uint32_t d = (to >= from) ? from + (to - from) * i / steps : from - (from - to) * i / steps;
100033b2:	12b00293          	li	t0,299
100033b6:	06400513          	li	a0,100
100033ba:	4af2fa63          	bgeu	t0,a5,1000386e <main+0xac0>
100033be:	02a5d533          	divu	a0,a1,a0
100033c2:	12c50513          	addi	a0,a0,300 # 20012c <__ROM_SIZE+0x1c012c>
100033c6:	d22e                	sw	a1,36(sp)
100033c8:	d01a                	sw	t1,32(sp)
100033ca:	ce36                	sw	a3,28(sp)
100033cc:	cc32                	sw	a2,24(sp)
100033ce:	ca3e                	sw	a5,20(sp)
100033d0:	c83a                	sw	a4,16(sp)
        duty_now(d);
100033d2:	b3afd0ef          	jal	1000070c <duty_now>
        DELAY_MS(10);
100033d6:	4529                	li	a0,10
100033d8:	c50fd0ef          	jal	10000828 <clkcal_delayms>
    for (uint32_t i = 0; i <= steps; i++) {
100033dc:	4742                	lw	a4,16(sp)
100033de:	5302                	lw	t1,32(sp)
100033e0:	5592                	lw	a1,36(sp)
100033e2:	4662                	lw	a2,24(sp)
100033e4:	46f2                	lw	a3,28(sp)
100033e6:	0705                	addi	a4,a4,1
100033e8:	06500513          	li	a0,101
100033ec:	47d2                	lw	a5,20(sp)
100033ee:	959a                	add	a1,a1,t1
100033f0:	96b2                	add	a3,a3,a2
100033f2:	fca710e3          	bne	a4,a0,100033b2 <main+0x604>
    gpadc_channel_Init(RADAR_ADC_CHANNEL);
100033f6:	4505                	li	a0,1
100033f8:	cc3a                	sw	a4,24(sp)
100033fa:	df3fd0ef          	jal	100011ec <gpadc_channel_Init>
    seed = gpadc_get_sample(RADAR_ADC_CHANNEL);     /* 설정 전 IF 전압 = AT10 주파수 난수 */
100033fe:	4505                	li	a0,1
10003400:	eaafd0ef          	jal	10000aaa <gpadc_get_sample>
10003404:	ca2a                	sw	a0,20(sp)
    DELAY_MS(10);
10003406:	4529                	li	a0,10
10003408:	c20fd0ef          	jal	10000828 <clkcal_delayms>
    at10_chip_init(seed, cfg.sens);
1000340c:	47b2                	lw	a5,12(sp)
1000340e:	539c                	lw	a5,32(a5)
10003410:	c83e                	sw	a5,16(sp)

void at10_chip_init(uint16_t seed, uint32_t sens)
{
    uint32_t f;

    at10_soft_reset();
10003412:	f30ff0ef          	jal	10002b42 <at10_soft_reset>
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10003416:	03f00593          	li	a1,63
1000341a:	03700513          	li	a0,55
1000341e:	e28ff0ef          	jal	10002a46 <dev_sim_i2c_write_reg.isra.0>
10003422:	45d1                	li	a1,20
10003424:	05500513          	li	a0,85
10003428:	e1eff0ef          	jal	10002a46 <dev_sim_i2c_write_reg.isra.0>
1000342c:	4762                	lw	a4,24(sp)
1000342e:	06100513          	li	a0,97
10003432:	85ba                	mv	a1,a4
10003434:	e12ff0ef          	jal	10002a46 <dev_sim_i2c_write_reg.isra.0>
10003438:	05500593          	li	a1,85
1000343c:	06800513          	li	a0,104
10003440:	e06ff0ef          	jal	10002a46 <dev_sim_i2c_write_reg.isra.0>
10003444:	03300593          	li	a1,51
10003448:	06000513          	li	a0,96
1000344c:	dfaff0ef          	jal	10002a46 <dev_sim_i2c_write_reg.isra.0>
10003450:	0bd00593          	li	a1,189
10003454:	06900513          	li	a0,105
10003458:	deeff0ef          	jal	10002a46 <dev_sim_i2c_write_reg.isra.0>
1000345c:	0d300593          	li	a1,211
10003460:	06c00513          	li	a0,108
10003464:	de2ff0ef          	jal	10002a46 <dev_sim_i2c_write_reg.isra.0>
10003468:	0ff00593          	li	a1,255
1000346c:	06d00513          	li	a0,109
10003470:	dd6ff0ef          	jal	10002a46 <dev_sim_i2c_write_reg.isra.0>
10003474:	0a000593          	li	a1,160
10003478:	06e00513          	li	a0,110
1000347c:	dcaff0ef          	jal	10002a46 <dev_sim_i2c_write_reg.isra.0>
10003480:	02a00593          	li	a1,42
10003484:	06700513          	li	a0,103
10003488:	dbeff0ef          	jal	10002a46 <dev_sim_i2c_write_reg.isra.0>
1000348c:	45a1                	li	a1,8
1000348e:	06300513          	li	a0,99
10003492:	db4ff0ef          	jal	10002a46 <dev_sim_i2c_write_reg.isra.0>
10003496:	04700593          	li	a1,71
1000349a:	06400513          	li	a0,100
1000349e:	da8ff0ef          	jal	10002a46 <dev_sim_i2c_write_reg.isra.0>
100034a2:	09800593          	li	a1,152
100034a6:	06200513          	li	a0,98
100034aa:	d9cff0ef          	jal	10002a46 <dev_sim_i2c_write_reg.isra.0>
    wr(0x6E, 0xA0);             /* burst */
    wr(0x67, 0x2A);             /* VCO 레지스터 제어 */
    wr(0x63, 0x08);
    wr(0x64, 0x47);
    wr(0x62, 0x98);
    DELAY_MS(10);
100034ae:	4529                	li	a0,10
100034b0:	b78fd0ef          	jal	10000828 <clkcal_delayms>
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
100034b4:	458d                	li	a1,3
100034b6:	4521                	li	a0,8
100034b8:	d8eff0ef          	jal	10002a46 <dev_sim_i2c_write_reg.isra.0>
100034bc:	45f5                	li	a1,29
100034be:	4525                	li	a0,9
100034c0:	d86ff0ef          	jal	10002a46 <dev_sim_i2c_write_reg.isra.0>

    wr(0x08, 0x03);
    wr(0x09, 0x1D);
    at10_soft_reset();
100034c4:	e7eff0ef          	jal	10002b42 <at10_soft_reset>
    DELAY_MS(100);
100034c8:	06400513          	li	a0,100
100034cc:	b5cfd0ef          	jal	10000828 <clkcal_delayms>

    /* 기기마다 다른 중심 주파수 */
    f = seed;
100034d0:	47d2                	lw	a5,20(sp)
100034d2:	853e                	mv	a0,a5
    if (f < VCO_START) f = (f * 3) & 0xFF;
100034d4:	04600793          	li	a5,70
100034d8:	00a7e563          	bltu	a5,a0,100034e2 <main+0x734>
100034dc:	478d                	li	a5,3
100034de:	02f50533          	mul	a0,a0,a5
    f = f % (VCO_END - VCO_START + 1) + VCO_START;
100034e2:	05100793          	li	a5,81
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
100034e6:	02800593          	li	a1,40
    f = f % (VCO_END - VCO_START + 1) + VCO_START;
100034ea:	02f57533          	remu	a0,a0,a5
100034ee:	04750793          	addi	a5,a0,71
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
100034f2:	06700513          	li	a0,103
    f = f % (VCO_END - VCO_START + 1) + VCO_START;
100034f6:	ca3e                	sw	a5,20(sp)
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
100034f8:	d4eff0ef          	jal	10002a46 <dev_sim_i2c_write_reg.isra.0>
    wr(0x67, 0x28);
    wr(0x63, (uint8_t)(((f >> 3) & 0x07) | ((f << 3) & 0x38) | 0x40));
100034fc:	47d2                	lw	a5,20(sp)
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
100034fe:	06300513          	li	a0,99
    wr(0x63, (uint8_t)(((f >> 3) & 0x07) | ((f << 3) & 0x38) | 0x40));
10003502:	0037d593          	srli	a1,a5,0x3
10003506:	00379713          	slli	a4,a5,0x3
1000350a:	03877713          	andi	a4,a4,56
1000350e:	899d                	andi	a1,a1,7
10003510:	8dd9                	or	a1,a1,a4
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10003512:	0405e593          	ori	a1,a1,64
10003516:	d30ff0ef          	jal	10002a46 <dev_sim_i2c_write_reg.isra.0>
    wr(0x64, (uint8_t)((f >> 6) | 0x9C));
1000351a:	47d2                	lw	a5,20(sp)
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
1000351c:	06400513          	li	a0,100
    wr(0x64, (uint8_t)((f >> 6) | 0x9C));
10003520:	0067d593          	srli	a1,a5,0x6
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10003524:	09c5e593          	ori	a1,a1,156
10003528:	d1eff0ef          	jal	10002a46 <dev_sim_i2c_write_reg.isra.0>
1000352c:	4581                	li	a1,0
1000352e:	4521                	li	a0,8
10003530:	d16ff0ef          	jal	10002a46 <dev_sim_i2c_write_reg.isra.0>
10003534:	4591                	li	a1,4
10003536:	4525                	li	a0,9
10003538:	d0eff0ef          	jal	10002a46 <dev_sim_i2c_write_reg.isra.0>
    for (uint32_t i = 0; i < sizeof(k) / sizeof(k[0]); i++) {
1000353c:	2a840713          	addi	a4,s0,680
    uint32_t fail = 0;
10003540:	4401                	li	s0,0
 * @warning Must be called before counter underflow to prevent reset
 */
void wdt_feed(uint16_t ms)
{
    wdt_period = (32000 - ms) / 125;
    SYS_CTRL->WDT_SET = wdt_period;  ///< Write to WDT_SET register:
10003542:	400006b7          	lui	a3,0x40000
10003546:	5621                	li	a2,-24
10003548:	10c68023          	sb	a2,256(a3) # 40000100 <__StackTop+0x1fffc100>
        if (!wr_verify(k[i][0], k[i][1])) fail++;
1000354c:	00174583          	lbu	a1,1(a4)
10003550:	00074503          	lbu	a0,0(a4)
10003554:	ca3a                	sw	a4,20(sp)
10003556:	d5aff0ef          	jal	10002ab0 <wr_verify>
    for (uint32_t i = 0; i < sizeof(k) / sizeof(k[0]); i++) {
1000355a:	4752                	lw	a4,20(sp)
1000355c:	100077b7          	lui	a5,0x10007
        if (!wr_verify(k[i][0], k[i][1])) fail++;
10003560:	00153513          	seqz	a0,a0
    for (uint32_t i = 0; i < sizeof(k) / sizeof(k[0]); i++) {
10003564:	0709                	addi	a4,a4,2
10003566:	abe78793          	addi	a5,a5,-1346 # 10006abe <k.0+0x12>
        if (!wr_verify(k[i][0], k[i][1])) fail++;
1000356a:	942a                	add	s0,s0,a0
    for (uint32_t i = 0; i < sizeof(k) / sizeof(k[0]); i++) {
1000356c:	fce79be3          	bne	a5,a4,10003542 <main+0x794>
    if (at10_set_threshold(sens)) fail++;
10003570:	4542                	lw	a0,16(sp)
10003572:	d80ff0ef          	jal	10002af2 <at10_set_threshold>
10003576:	00a03533          	snez	a0,a0
1000357a:	942a                	add	s0,s0,a0
    if (fail) log_printf("AT10 init fail:%d\n", fail);
1000357c:	c801                	beqz	s0,1000358c <main+0x7de>
1000357e:	10007537          	lui	a0,0x10007
10003582:	85a2                	mv	a1,s0
10003584:	04850513          	addi	a0,a0,72 # 10007048 <sens.7+0x428>
10003588:	e5cfe0ef          	jal	10001be4 <log_printf>
    wr(0x08, 0x00);
    wr(0x09, 0x04);

    output_config(sens);
    at10_soft_reset();
1000358c:	db6ff0ef          	jal	10002b42 <at10_soft_reset>
    floor_hold = 4;
10003590:	4791                	li	a5,4
10003592:	c09c                	sw	a5,0(s1)
    uint32_t sum = 0;
10003594:	4401                	li	s0,0
    for (uint32_t n = 0; n < WINDOW_NUM; ) {
10003596:	4481                	li	s1,0
10003598:	08000793          	li	a5,128
1000359c:	2ef49063          	bne	s1,a5,1000387c <main+0xace>
    baseline = sum >> 7;
100035a0:	4732                	lw	a4,12(sp)
100035a2:	00745793          	srli	a5,s0,0x7
	NVIC_SetPriority(timer_irq, IRQ_HIGH_PRIORITY);
100035a6:	02900513          	li	a0,41
    sum_y = sum;                                    /* V1.2 와 같게 첫 창 합에 남겨 둠 */
100035aa:	58070493          	addi	s1,a4,1408
    baseline = sum >> 7;
100035ae:	56f72e23          	sw	a5,1404(a4)
    sum_y = sum;                                    /* V1.2 와 같게 첫 창 합에 남겨 둠 */
100035b2:	c080                	sw	s0,0(s1)
100035b4:	86bfd0ef          	jal	10000e1e <csi_vic_set_prio.constprop.0>
100035b8:	e0801737          	lui	a4,0xe0801
100035bc:	0a574783          	lbu	a5,165(a4) # e08010a5 <__StackTop+0xc07fd0a5>
	timer_disable(timer_x);
100035c0:	4505                	li	a0,1
    running = 1;
100035c2:	4405                	li	s0,1
100035c4:	0017e793          	ori	a5,a5,1
100035c8:	0af702a3          	sb	a5,165(a4)
	timer_init_struct.timer_mode = TIMER_MODE_USER_DEFINED;  //Timer mode
100035cc:	4789                	li	a5,2
100035ce:	02f10f23          	sb	a5,62(sp)
	timer_struct->timer_loadcount = period_cnt;
100035d2:	6799                	lui	a5,0x6
100035d4:	dc078793          	addi	a5,a5,-576 # 5dc0 <__RAM_SIZE+0x1dc0>
100035d8:	c0be                	sw	a5,64(sp)
	timer_struct->timer_clk_divide = TIMER_CLK_DIVIDE_2;
100035da:	c482                	sw	zero,72(sp)
	timer_struct->timer_pwm_en = TIMER_PWM_DISABLE;
100035dc:	02011e23          	sh	zero,60(sp)
	timer_struct->timer_clk = TIMER_CLK_SEL_XTAL24M;
100035e0:	04011223          	sh	zero,68(sp)
	timer_disable(timer_x);
100035e4:	b36fd0ef          	jal	1000091a <timer_disable>
	timer_param_init(timer_x,&timer_init_struct);
100035e8:	186c                	addi	a1,sp,60
100035ea:	4505                	li	a0,1
100035ec:	b44fd0ef          	jal	10000930 <timer_param_init>
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  &= ~(TIMER_INTR_DISABLE);
100035f0:	410087b7          	lui	a5,0x41008
100035f4:	4fd8                	lw	a4,28(a5)
    log_printf("dev_radar_init\n");
100035f6:	10007537          	lui	a0,0x10007
100035fa:	05c50513          	addi	a0,a0,92 # 1000705c <sens.7+0x43c>
100035fe:	9b6d                	andi	a4,a4,-5
10003600:	cfd8                	sw	a4,28(a5)
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  |= ENABLE ;
10003602:	4fd8                	lw	a4,28(a5)
10003604:	00176713          	ori	a4,a4,1
10003608:	cfd8                	sw	a4,28(a5)
    running = 1;
1000360a:	47b2                	lw	a5,12(sp)
1000360c:	58878223          	sb	s0,1412(a5) # 41008584 <__StackTop+0x21004584>
    log_printf("dev_radar_init\n");
10003610:	dd4fe0ef          	jal	10001be4 <log_printf>
    hal_clock_time_run();
10003614:	c1afd0ef          	jal	10000a2e <hal_clock_time_run>
#endif
}

void detect_init(void)
{
    settling = (DETECT_BOOT_SETTLE_MS > 0);
10003618:	47b2                	lw	a5,12(sp)
    settle_t = NOW();
#if USE_AT10
    gpio_set_input(1UL << AT10_OUT_GPIO, GPIO_MODE_IN_PULL_UP);
1000361a:	00040537          	lui	a0,0x40
    settling = (DETECT_BOOT_SETTLE_MS > 0);
1000361e:	580782a3          	sb	zero,1413(a5)
    gpio_set_input(1UL << AT10_OUT_GPIO, GPIO_MODE_IN_PULL_UP);
10003622:	837fd0ef          	jal	10000e58 <gpio_set_input.constprop.0>
    sens_applied = cfg.sens;            /* dev_radar_init 이 이미 씀 */
10003626:	47b2                	lw	a5,12(sp)
    ignore = 1;
    ignore_t = NOW();
#endif
#if (DIAG_LOG)
    diag_t = NOW();
    log_printf("detect source:%d auto_fallback:%d\n", DETECT_SOURCE, AT10_AUTO_FALLBACK);
10003628:	10007537          	lui	a0,0x10007
1000362c:	4601                	li	a2,0
    sens_applied = cfg.sens;            /* dev_radar_init 이 이미 씀 */
1000362e:	539c                	lw	a5,32(a5)
    log_printf("detect source:%d auto_fallback:%d\n", DETECT_SOURCE, AT10_AUTO_FALLBACK);
10003630:	4591                	li	a1,4
10003632:	06c50513          	addi	a0,a0,108 # 1000706c <sens.7+0x44c>
    sens_applied = cfg.sens;            /* dev_radar_init 이 이미 씀 */
10003636:	c49c                	sw	a5,8(s1)
    ignore = 1;
10003638:	47b2                	lw	a5,12(sp)
1000363a:	58878623          	sb	s0,1420(a5)
1000363e:	47dc                	lw	a5,12(a5)
    ignore_t = NOW();
10003640:	c89c                	sw	a5,16(s1)
    diag_t = NOW();
10003642:	c8dc                	sw	a5,20(s1)
    wdt_feed(WDT_TIME_MS);
}

void dev_wdt_init(void)
{
	WDT_DIS();
10003644:	400004b7          	lui	s1,0x40000
    log_printf("detect source:%d auto_fallback:%d\n", DETECT_SOURCE, AT10_AUTO_FALLBACK);
10003648:	d9cfe0ef          	jal	10001be4 <log_printf>
1000364c:	1004a223          	sw	zero,260(s1) # 40000104 <__StackTop+0x1fffc104>
void wdt_enble(FunctionalState state)
{
    if(state == ENABLE) {
        SYS_CTRL->WDT_CFG |= SYS_CTRL_WDT_CFG_WDT_EN_Msk;  ///< Enable WDT operation
    } else {
        SYS_CTRL->WDT_CFG &= ~SYS_CTRL_WDT_CFG_WDT_EN_Msk; ///< Stop WDT (safe mode)
10003650:	1044c783          	lbu	a5,260(s1)
    SYS_CTRL->WDT_SET = wdt_period;  ///< Write to WDT_SET register:
10003654:	5721                	li	a4,-24
		.mode = WDT_RESET_MODE,	//mode: WDT_INT_MODE 인터럽트 모드로 설정
		.period_ms = WDT_TIME_MS		//period_ms: 타임아웃 2000 ms
	};
    // 전달한 설정 파라미터로 워치독 초기화
    wdt_init(&cfg);
	log_printf("dev_wdt_init\n");
10003656:	10007537          	lui	a0,0x10007
        SYS_CTRL->WDT_CFG &= ~SYS_CTRL_WDT_CFG_WDT_EN_Msk; ///< Stop WDT (safe mode)
1000365a:	0fe7f793          	andi	a5,a5,254
1000365e:	10f48223          	sb	a5,260(s1)
    SYS_CTRL->WDT_SET = wdt_period;  ///< Write to WDT_SET register:
10003662:	10e48023          	sb	a4,256(s1)
 * - ISR must feed WDT to prevent eventual reset
 */
void wdt_set_mode(ENUM_WDT_MODE mode)
{
    if(mode == WDT_RESET_MODE) {
        SYS_CTRL->WDT_CFG &= ~SYS_CTRL_WDT_CFG_WDT_INT_EN_Msk;  ///< Direct reset on timeout
10003666:	1044c783          	lbu	a5,260(s1)
1000366a:	09050513          	addi	a0,a0,144 # 10007090 <sens.7+0x470>
1000366e:	0fd7f793          	andi	a5,a5,253
10003672:	10f48223          	sb	a5,260(s1)
        SYS_CTRL->WDT_CFG |= SYS_CTRL_WDT_CFG_WDT_EN_Msk;  ///< Enable WDT operation
10003676:	1044c783          	lbu	a5,260(s1)
1000367a:	8fc1                	or	a5,a5,s0
1000367c:	10f48223          	sb	a5,260(s1)
10003680:	d64fe0ef          	jal	10001be4 <log_printf>
    SYS_CTRL->WDT_SET = wdt_period;  ///< Write to WDT_SET register:
10003684:	5721                	li	a4,-24
10003686:	10e48023          	sb	a4,256(s1)
    lamp_seq_start(SEQ_BOOT, 1);    /* → 30 % → 점등 → 소등 → 대기 */
1000368a:	85a2                	mv	a1,s0
1000368c:	8522                	mv	a0,s0
1000368e:	8bffd0ef          	jal	10000f4c <lamp_seq_start>
    app_init();
#if (DIAG_LOG)
    log_printf("group:%d sens:%d standby:%d on:%d hold_ms:%d\n",
10003692:	47b2                	lw	a5,12(sp)
10003694:	4732                	lw	a4,12(sp)
10003696:	46b2                	lw	a3,12(sp)
10003698:	4632                	lw	a2,12(sp)
1000369a:	45b2                	lw	a1,12(sp)
1000369c:	53dc                	lw	a5,36(a5)
1000369e:	01e74703          	lbu	a4,30(a4)
100036a2:	01f6c683          	lbu	a3,31(a3)
100036a6:	5210                	lw	a2,32(a2)
100036a8:	02e5c583          	lbu	a1,46(a1) # 1003f02e <__etext+0x37c6e>
100036ac:	10007537          	lui	a0,0x10007
100036b0:	0a050513          	addi	a0,a0,160 # 100070a0 <sens.7+0x480>
100036b4:	d30fe0ef          	jal	10001be4 <log_printf>
               cfg.group, cfg.sens, cfg.standby_pct, cfg.on_pct, cfg.hold_ms);
#endif

    uint8_t id = 0;
    dev_sim_i2c_read_reg(0x60, &id);
100036b8:	182c                	addi	a1,sp,56
100036ba:	06000513          	li	a0,96
    uint8_t id = 0;
100036be:	02010c23          	sb	zero,56(sp)
    dev_sim_i2c_read_reg(0x60, &id);
100036c2:	a80ff0ef          	jal	10002942 <dev_sim_i2c_read_reg>
    log_printf("data1:%d\n", id);   /* 정상이면 51 */
100036c6:	03814583          	lbu	a1,56(sp)
100036ca:	10007537          	lui	a0,0x10007
100036ce:	0d050513          	addi	a0,a0,208 # 100070d0 <sens.7+0x4b0>
100036d2:	d12fe0ef          	jal	10001be4 <log_printf>

    while (1) {
        hal_clock_time_run();
100036d6:	b58fd0ef          	jal	10000a2e <hal_clock_time_run>

void remote_task(void)
{
    ir_press_t ev;

    if (locked && ELAPSED(lock_t, MS2US(IR_LOCK_MS))) locked = 0;
100036da:	47b2                	lw	a5,12(sp)
100036dc:	5297c783          	lbu	a5,1321(a5)
100036e0:	cf99                	beqz	a5,100036fe <main+0x950>
100036e2:	47b2                	lw	a5,12(sp)
100036e4:	47d8                	lw	a4,12(a5)
100036e6:	52c7a783          	lw	a5,1324(a5)
100036ea:	8f1d                	sub	a4,a4,a5
100036ec:	004c57b7          	lui	a5,0x4c5
100036f0:	b3f78793          	addi	a5,a5,-1217 # 4c4b3f <__ROM_SIZE+0x484b3f>
100036f4:	00e7f563          	bgeu	a5,a4,100036fe <main+0x950>
100036f8:	47b2                	lw	a5,12(sp)
100036fa:	520784a3          	sb	zero,1321(a5)
    if (grp_win && ELAPSED(grp_win_t, MS2US(GROUP_WINDOW_MS))) grp_win = 0;
100036fe:	47b2                	lw	a5,12(sp)
10003700:	04d7c783          	lbu	a5,77(a5)
10003704:	cf99                	beqz	a5,10003722 <main+0x974>
10003706:	47b2                	lw	a5,12(sp)
10003708:	47d8                	lw	a4,12(a5)
1000370a:	5347a783          	lw	a5,1332(a5)
1000370e:	8f1d                	sub	a4,a4,a5
10003710:	004c57b7          	lui	a5,0x4c5
10003714:	b3f78793          	addi	a5,a5,-1217 # 4c4b3f <__ROM_SIZE+0x484b3f>
10003718:	00e7f563          	bgeu	a5,a4,10003722 <main+0x974>
1000371c:	47b2                	lw	a5,12(sp)
1000371e:	040786a3          	sb	zero,77(a5)
    if (echo_valid && ELAPSED(echo_t, ECHO_US)) echo_valid = 0;
10003722:	47b2                	lw	a5,12(sp)
10003724:	0607c783          	lbu	a5,96(a5)
10003728:	cf99                	beqz	a5,10003746 <main+0x998>
1000372a:	47b2                	lw	a5,12(sp)
1000372c:	47d8                	lw	a4,12(a5)
1000372e:	5307a783          	lw	a5,1328(a5)
10003732:	8f1d                	sub	a4,a4,a5
10003734:	000f47b7          	lui	a5,0xf4
10003738:	23f78793          	addi	a5,a5,575 # f423f <__ROM_SIZE+0xb423f>
1000373c:	00e7f563          	bgeu	a5,a4,10003746 <main+0x998>
10003740:	47b2                	lw	a5,12(sp)
10003742:	06078023          	sb	zero,96(a5)
}

uint8_t ir_take_press(ir_press_t *p)
{
    if (press_rd == press_wr) return 0;
10003746:	47b2                	lw	a5,12(sp)

    while (ir_take_press(&ev)) {                        /* 새 누름 */
        if (pr.active && !pr.sent) dispatch(PRESS_SHORT);       /* 이전 키는 0.8 s 전에 뗀 것 */
10003748:	4732                	lw	a4,12(sp)
1000374a:	20002337          	lui	t1,0x20002
1000374e:	3617c683          	lbu	a3,865(a5)
10003752:	3607c783          	lbu	a5,864(a5)
10003756:	05074703          	lbu	a4,80(a4)
1000375a:	cd430493          	addi	s1,t1,-812 # 20001cd4 <state>
1000375e:	12f68c63          	beq	a3,a5,10003896 <main+0xae8>
    *p = press_q[press_rd];
10003762:	47b2                	lw	a5,12(sp)
10003764:	46b2                	lw	a3,12(sp)
    press_rd = (uint8_t)((press_rd + 1U) % PRESS_Q);
10003766:	4632                	lw	a2,12(sp)
    *p = press_q[press_rd];
10003768:	3617c783          	lbu	a5,865(a5)
1000376c:	078e                	slli	a5,a5,0x3
1000376e:	97b6                	add	a5,a5,a3
10003770:	3647a403          	lw	s0,868(a5)
10003774:	3687a683          	lw	a3,872(a5)
    press_rd = (uint8_t)((press_rd + 1U) % PRESS_Q);
10003778:	47b2                	lw	a5,12(sp)
1000377a:	3617c783          	lbu	a5,865(a5)
1000377e:	0785                	addi	a5,a5,1
10003780:	8b8d                	andi	a5,a5,3
10003782:	36f600a3          	sb	a5,865(a2)
10003786:	cb11                	beqz	a4,1000379a <main+0x9ec>
10003788:	47b2                	lw	a5,12(sp)
1000378a:	0517c783          	lbu	a5,81(a5)
1000378e:	e791                	bnez	a5,1000379a <main+0x9ec>
10003790:	4505                	li	a0,1
10003792:	c836                	sw	a3,16(sp)
10003794:	b8bfe0ef          	jal	1000231e <dispatch>
10003798:	46c2                	lw	a3,16(sp)
        pr.active = 0;
        if (locked) continue;                           /* 0x1E 뒤 5 s 는 누름 전체를 무시 */
1000379a:	5294c783          	lbu	a5,1321(s1)
        pr.active = 0;
1000379e:	04048823          	sb	zero,80(s1)
        if (locked) continue;                           /* 0x1E 뒤 5 s 는 누름 전체를 무시 */
100037a2:	f3d5                	bnez	a5,10003746 <main+0x998>
        pr.active = 1;
        pr.sent = pr.long_sent = pr.long_ack_done = 0;
        pr.held = 1;
        pr.code = ev.code;
        pr.key = (uint8_t)(ev.code >> 16);
100037a4:	01045513          	srli	a0,s0,0x10
        pr.active = 1;
100037a8:	4705                	li	a4,1
        pr.key = (uint8_t)(ev.code >> 16);
100037aa:	0ff57513          	zext.b	a0,a0
        pr.active = 1;
100037ae:	04e49823          	sh	a4,80(s1)
        pr.held = 1;
100037b2:	04e48923          	sb	a4,82(s1)
static uint8_t is_silent_key(uint8_t key) { return key >= 0x18U && key <= 0x1DU; }
100037b6:	fe850713          	addi	a4,a0,-24
        pr.t0 = ev.t0;
100037ba:	ccf4                	sw	a3,92(s1)
        pr.sent = pr.long_sent = pr.long_ack_done = 0;
100037bc:	04049a23          	sh	zero,84(s1)
        pr.code = ev.code;
100037c0:	cca0                	sw	s0,88(s1)
        pr.key = (uint8_t)(ev.code >> 16);
100037c2:	04a48b23          	sb	a0,86(s1)
    if (is_silent_key(key)) return 0;
100037c6:	0ff77713          	zext.b	a4,a4
100037ca:	4695                	li	a3,5
100037cc:	00e6fd63          	bgeu	a3,a4,100037e6 <main+0xa38>
    if (is_brightness_key(key)) return 0;
100037d0:	01a57713          	andi	a4,a0,26
100037d4:	4689                	li	a3,2
100037d6:	00d70863          	beq	a4,a3,100037e6 <main+0xa38>
    if (grp_ext_match(key)) return 0;                   /* 결과(확장 / 길게)는 뗀 뒤에 알 수 있음 */
100037da:	a79fc0ef          	jal	10000252 <grp_ext_match>
100037de:	00154793          	xori	a5,a0,1
100037e2:	0ff7f793          	zext.b	a5,a5
void lamp_led_remote(void) { ir_flag = 1;  ir_t = NOW(); }
100037e6:	4705                	li	a4,1
100037e8:	04e48223          	sb	a4,68(s1)
100037ec:	44d8                	lw	a4,12(s1)
        pr.press_ack = key_has_press_ack(pr.key);
100037ee:	04f489a3          	sb	a5,83(s1)
100037f2:	c4b8                	sw	a4,72(s1)
        lamp_led_remote();
        if (pr.press_ack) lamp_seq_start(SEQ_ACK, 0);   /* 입력 성공 표시 */
100037f4:	dba9                	beqz	a5,10003746 <main+0x998>
100037f6:	4581                	li	a1,0
100037f8:	4509                	li	a0,2
100037fa:	f52fd0ef          	jal	10000f4c <lamp_seq_start>
100037fe:	b7a1                	j	10003746 <main+0x998>
    for (volatile uint32_t *p = __HeapLimit; (uintptr_t)p < sp - 64U; p++) *p = PAINT;
10003800:	c394                	sw	a3,0(a5)
10003802:	0791                	addi	a5,a5,4
10003804:	dc8ff06f          	j	10002dcc <main+0x1e>
	RESET_UART(uart_id);
10003808:	57d2                	lw	a5,52(sp)
1000380a:	0785                	addi	a5,a5,1
1000380c:	da3e                	sw	a5,52(sp)
1000380e:	df0ff06f          	j	10002dfe <main+0x50>
        return 24000000;
10003812:	016e3737          	lui	a4,0x16e3
10003816:	60070713          	addi	a4,a4,1536 # 16e3600 <__ROM_SIZE+0x16a3600>
1000381a:	e06ff06f          	j	10002e20 <main+0x72>
    const char *src = "flash 0x3f000";
1000381e:	100074b7          	lui	s1,0x10007
10003822:	f0048493          	addi	s1,s1,-256 # 10006f00 <sens.7+0x2e0>
10003826:	f6eff06f          	j	10002f94 <main+0x1e6>
        src = "flash UID";
1000382a:	100074b7          	lui	s1,0x10007
1000382e:	f1048493          	addi	s1,s1,-240 # 10006f10 <sens.7+0x2f0>
10003832:	f62ff06f          	j	10002f94 <main+0x1e6>
    cfg.mode        = MODE_SENSOR;
10003836:	4732                	lw	a4,12(sp)
10003838:	1464c7b7          	lui	a5,0x1464c
1000383c:	0785                	addi	a5,a5,1 # 1464c001 <__etext+0x4644c41>
1000383e:	cf5c                	sw	a5,28(a4)
    cfg.sens        = SENS_FACTORY;
10003840:	67a5                	lui	a5,0x9
10003842:	8b878793          	addi	a5,a5,-1864 # 88b8 <lamp.c.529b4077+0x7c8>
10003846:	d31c                	sw	a5,32(a4)
    cfg.hold_ms     = FACTORY_HOLD_S * 1000U;
10003848:	6791                	lui	a5,0x4
1000384a:	a9878793          	addi	a5,a5,-1384 # 3a98 <__STACK_SIZE+0x3698>
1000384e:	d35c                	sw	a5,36(a4)
    cfg.standby_ms  = (STANDBY_TIME_S < 0) ? STANDBY_FOREVER : (uint32_t)STANDBY_TIME_S * 1000U;
10003850:	57fd                	li	a5,-1
10003852:	d71c                	sw	a5,40(a4)
    cfg.lux_mv      = LUX_FIRST_BOOT;
10003854:	64ff07b7          	lui	a5,0x64ff0
10003858:	d75c                	sw	a5,44(a4)
        saved_valid = 0;
1000385a:	40070c23          	sb	zero,1048(a4)
        settings_save();
1000385e:	cedfd0ef          	jal	1000154a <settings_save>
10003862:	ba6d                	j	1000321c <main+0x46e>
    have_key = (uint8_t)(store.magic == STORE_MAGIC && store.check == store_sum(&store));
10003864:	47b2                	lw	a5,12(sp)
10003866:	4585                	li	a1,1
10003868:	4cb781a3          	sb	a1,1219(a5) # 64ff04c3 <__StackTop+0x44fec4c3>
    if (!have_key) memset(&store, 0, sizeof(store));
1000386c:	b40d                	j	1000328e <main+0x4e0>
        uint32_t d = (to >= from) ? from + (to - from) * i / steps : from - (from - to) * i / steps;
1000386e:	02a6d533          	divu	a0,a3,a0
10003872:	12c00293          	li	t0,300
10003876:	40a28533          	sub	a0,t0,a0
1000387a:	b6b1                	j	100033c6 <main+0x618>
    if (!is_gpadc_ilde()) return 0;
1000387c:	521020ef          	jal	1000659c <is_gpadc_ilde>
10003880:	dd75                	beqz	a0,1000387c <main+0xace>
    *mv = gpadc_get_sample(RADAR_ADC_CHANNEL);
10003882:	4505                	li	a0,1
10003884:	a26fd0ef          	jal	10000aaa <gpadc_get_sample>
10003888:	c82a                	sw	a0,16(sp)
    set_gpadc_idle();
1000388a:	523020ef          	jal	100065ac <set_gpadc_idle>
        if (adc_read(&mv)) { sum += mv; n++; }
1000388e:	4542                	lw	a0,16(sp)
10003890:	0485                	addi	s1,s1,1
10003892:	942a                	add	s0,s0,a0
10003894:	b311                	j	10003598 <main+0x7ea>
    }

    if (!pr.active) return;
10003896:	cb71                	beqz	a4,1000396a <main+0xbbc>

    if (pr.held) {
10003898:	47b2                	lw	a5,12(sp)
1000389a:	0527c783          	lbu	a5,82(a5)
1000389e:	cfad                	beqz	a5,10003918 <main+0xb6a>
    return 1;
}

uint8_t ir_key_held(void)
{
    uint32_t edge = last_edge;          /* 타이머보다 먼저 읽어야 함 (사이에 인터럽트가 와도 음수가 안 됨) */
100038a0:	47b2                	lw	a5,12(sp)
100038a2:	3847a403          	lw	s0,900(a5)
    return !foreign && (uint32_t)(ir_now() - edge) < IR_RELEASE_US;
100038a6:	3587c783          	lbu	a5,856(a5)
100038aa:	36079363          	bnez	a5,10003c10 <main+0xe62>
100038ae:	0fffd097          	auipc	ra,0xfffd
100038b2:	e6e080e7          	jalr	-402(ra) # 2000071c <ir_now>
100038b6:	67f5                	lui	a5,0x1d
100038b8:	8d01                	sub	a0,a0,s0
100038ba:	4bf78793          	addi	a5,a5,1215 # 1d4bf <hal_clock.c.08a0a252+0xcff>
100038be:	34a7e963          	bltu	a5,a0,10003c10 <main+0xe62>
        /* 시각 순서 : held(마지막 엣지)를 먼저 읽고 지금 시각을 읽음 */
        uint8_t  held = ir_key_held();
        uint32_t dur = (held ? ir_now() : ir_last_edge()) - pr.t0;
100038c2:	0fffd097          	auipc	ra,0xfffd
100038c6:	e5a080e7          	jalr	-422(ra) # 2000071c <ir_now>
100038ca:	47b2                	lw	a5,12(sp)
100038cc:	842a                	mv	s0,a0
100038ce:	4685                	li	a3,1
100038d0:	4ffc                	lw	a5,92(a5)
        if (!held) pr.held = 0;
        /* 선택 창 5 s 는 길게 누른 키에서 손을 뗀 때부터 셈 */
        if (grp_win && pr.long_sent && grp_ext_add(pr.key) == 4U) grp_win_t = NOW();
100038d2:	04d4c703          	lbu	a4,77(s1)
100038d6:	c315                	beqz	a4,100038fa <main+0xb4c>
100038d8:	0544c703          	lbu	a4,84(s1)
100038dc:	cf19                	beqz	a4,100038fa <main+0xb4c>
100038de:	0564c503          	lbu	a0,86(s1)
100038e2:	ca36                	sw	a3,20(sp)
100038e4:	c83e                	sw	a5,16(sp)
100038e6:	947fc0ef          	jal	1000022c <grp_ext_add>
100038ea:	4711                	li	a4,4
100038ec:	47c2                	lw	a5,16(sp)
100038ee:	46d2                	lw	a3,20(sp)
100038f0:	00e51563          	bne	a0,a4,100038fa <main+0xb4c>
100038f4:	44d8                	lw	a4,12(s1)
100038f6:	52e4aa23          	sw	a4,1332(s1)
        if (!pr.sent) {
100038fa:	0514c703          	lbu	a4,81(s1)
100038fe:	ef09                	bnez	a4,10003918 <main+0xb6a>
        uint32_t dur = (held ? ir_now() : ir_last_edge()) - pr.t0;
10003900:	8c1d                	sub	s0,s0,a5
            if (dur > MS2US(IR_LONG_MS))  dispatch(PRESS_LONG);     /* 누르는 중 0.8 s */
10003902:	000c37b7          	lui	a5,0xc3
10003906:	50078793          	addi	a5,a5,1280 # c3500 <__ROM_SIZE+0x83500>
1000390a:	4509                	li	a0,2
1000390c:	0087e463          	bltu	a5,s0,10003914 <main+0xb66>
            else if (!held)               dispatch(PRESS_SHORT);
10003910:	e681                	bnez	a3,10003918 <main+0xb6a>
10003912:	4505                	li	a0,1
10003914:	a0bfe0ef          	jal	1000231e <dispatch>
        }
    }

    /* 길게 성공 표시 : 누른 지 1.75 s (그 전에 뗐어도 길게였으면 앞 표시가 끝난 뒤) */
    if (!pr.long_ack_done && !lamp_seq_running() &&
10003918:	0554c783          	lbu	a5,85(s1)
        (pr.held ? (uint32_t)(ir_now() - pr.t0) >= MS2US(LONG_ACK_MS) : pr.long_sent)) {
1000391c:	0524c403          	lbu	s0,82(s1)
    if (!pr.long_ack_done && !lamp_seq_running() &&
10003920:	eb8d                	bnez	a5,10003952 <main+0xba4>
10003922:	5c9c                	lw	a5,56(s1)
10003924:	e79d                	bnez	a5,10003952 <main+0xba4>
10003926:	2e040c63          	beqz	s0,10003c1e <main+0xe70>
        (pr.held ? (uint32_t)(ir_now() - pr.t0) >= MS2US(LONG_ACK_MS) : pr.long_sent)) {
1000392a:	0fffd097          	auipc	ra,0xfffd
1000392e:	df2080e7          	jalr	-526(ra) # 2000071c <ir_now>
10003932:	4cfc                	lw	a5,92(s1)
10003934:	8d1d                	sub	a0,a0,a5
    if (!pr.long_ack_done && !lamp_seq_running() &&
10003936:	001ab7b7          	lui	a5,0x1ab
1000393a:	3ef78793          	addi	a5,a5,1007 # 1ab3ef <__ROM_SIZE+0x16b3ef>
1000393e:	00a7b533          	sltu	a0,a5,a0
10003942:	c901                	beqz	a0,10003952 <main+0xba4>
        pr.long_ack_done = 1;
10003944:	4785                	li	a5,1
        lamp_seq_start(SEQ_ACK, 0);
10003946:	4581                	li	a1,0
10003948:	4509                	li	a0,2
        pr.long_ack_done = 1;
1000394a:	04f48aa3          	sb	a5,85(s1)
        lamp_seq_start(SEQ_ACK, 0);
1000394e:	dfefd0ef          	jal	10000f4c <lamp_seq_start>
    }

    if (!pr.held && pr.sent && (pr.long_ack_done || !pr.long_sent))
10003952:	ec01                	bnez	s0,1000396a <main+0xbbc>
10003954:	0514c783          	lbu	a5,81(s1)
10003958:	cb89                	beqz	a5,1000396a <main+0xbbc>
1000395a:	0554c783          	lbu	a5,85(s1)
1000395e:	e781                	bnez	a5,10003966 <main+0xbb8>
10003960:	0544c783          	lbu	a5,84(s1)
10003964:	e399                	bnez	a5,1000396a <main+0xbbc>
        pr.active = 0;
10003966:	04048823          	sb	zero,80(s1)
}

void ir_log_task(void)
{
    uint32_t r = rejected;
1000396a:	35c4a583          	lw	a1,860(s1)
    if (r) {
1000396e:	c989                	beqz	a1,10003980 <main+0xbd2>
        rejected = 0;
        log_printf("IR ignore:%x\n", r);
10003970:	10007537          	lui	a0,0x10007
10003974:	0dc50513          	addi	a0,a0,220 # 100070dc <sens.7+0x4bc>
        rejected = 0;
10003978:	3404ae23          	sw	zero,860(s1)
        log_printf("IR ignore:%x\n", r);
1000397c:	a68fe0ef          	jal	10001be4 <log_printf>
}

void group_task(void)
{
    while (rxq_rd != rxq_wr) {
10003980:	5984c703          	lbu	a4,1432(s1)
10003984:	6a44c783          	lbu	a5,1700(s1)
10003988:	2af71063          	bne	a4,a5,10003c28 <main+0xe7a>
        rx_msg_t m = rxq[rxq_rd];
        rxq_rd = (uint8_t)((rxq_rd + 1U) % RXQ_NUM);
        rx_handle(&m);
    }
    resend_task(&rs_ir, tx_ir, 20);
1000398c:	200007b7          	lui	a5,0x20000
10003990:	0c078793          	addi	a5,a5,192 # 200000c0 <floor_hold>
10003994:	05478513          	addi	a0,a5,84
10003998:	4651                	li	a2,20
1000399a:	44848593          	addi	a1,s1,1096
1000399e:	c83e                	sw	a5,16(sp)
100039a0:	ea7fd0ef          	jal	10001846 <resend_task>
    if (!rs_ir.active)                              /* 감지 재전송은 리모컨 재전송이 끝난 뒤 */
100039a4:	47c2                	lw	a5,16(sp)
100039a6:	0547c783          	lbu	a5,84(a5)
100039aa:	eb91                	bnez	a5,100039be <main+0xc10>
        resend_task(&rs_motion, tx_motion, 40);
100039ac:	47c2                	lw	a5,16(sp)
100039ae:	02800613          	li	a2,40
100039b2:	4ec48593          	addi	a1,s1,1260
100039b6:	05c78513          	addi	a0,a5,92
100039ba:	e8dfd0ef          	jal	10001846 <resend_task>
    if (!sync_tx.active) return;
100039be:	2f04c783          	lbu	a5,752(s1)
100039c2:	cb89                	beqz	a5,100039d4 <main+0xc26>
    if (cfg.group == GROUP_NONE) { sync_tx.active = 0; return; }
100039c4:	02e4c283          	lbu	t0,46(s1)
100039c8:	0ff00793          	li	a5,255
100039cc:	7cf29063          	bne	t0,a5,1000418c <main+0x13de>
100039d0:	2e048823          	sb	zero,752(s1)
    if (!mail_full) return;
100039d4:	3104c783          	lbu	a5,784(s1)
100039d8:	cb95                	beqz	a5,10003a0c <main+0xc5e>
    memcpy(m, mail, MSG_LEN);
100039da:	4661                	li	a2,24
100039dc:	31448593          	addi	a1,s1,788
100039e0:	1868                	addi	a0,sp,60
100039e2:	487020ef          	jal	10006668 <memcpy>
    if (have_ok && memcmp(m, seen_ok, MSG_LEN) == 0) {
100039e6:	56c4c783          	lbu	a5,1388(s1)
    mail_full = 0;
100039ea:	30048823          	sb	zero,784(s1)
    if (have_ok && memcmp(m, seen_ok, MSG_LEN) == 0) {
100039ee:	0c0780e3          	beqz	a5,100042ae <main+0x1500>
100039f2:	4661                	li	a2,24
100039f4:	55448593          	addi	a1,s1,1364
100039f8:	1868                	addi	a0,sp,60
100039fa:	499020ef          	jal	10006692 <memcmp>
100039fe:	0a0518e3          	bnez	a0,100042ae <main+0x1500>
        if (ok_wants_status) status_request(0);
10003a02:	56d4c783          	lbu	a5,1389(s1)
10003a06:	c399                	beqz	a5,10003a0c <main+0xc5e>
10003a08:	e24fe0ef          	jal	1000202c <status_request>
    if (reg_open && ELAPSED(reg_t, (uint32_t)BLE_REG_WINDOW_S * 1000000U)) {
10003a0c:	4c44c783          	lbu	a5,1220(s1)
10003a10:	44c0                	lw	s0,12(s1)
10003a12:	c79d                	beqz	a5,10003a40 <main+0xc92>
10003a14:	5244a703          	lw	a4,1316(s1)
10003a18:	039387b7          	lui	a5,0x3938
10003a1c:	6ff78793          	addi	a5,a5,1791 # 39386ff <__ROM_SIZE+0x38f86ff>
10003a20:	40e40733          	sub	a4,s0,a4
10003a24:	00e7fe63          	bgeu	a5,a4,10003a40 <main+0xc92>
        log_printf("[%d] BLE REG window closed\n", NOW() / 1000U);
10003a28:	3e800593          	li	a1,1000
10003a2c:	02b455b3          	divu	a1,s0,a1
10003a30:	10007537          	lui	a0,0x10007
10003a34:	17850513          	addi	a0,a0,376 # 10007178 <sens.7+0x558>
        reg_open = 0;
10003a38:	4c048223          	sb	zero,1220(s1)
        log_printf("[%d] BLE REG window closed\n", NOW() / 1000U);
10003a3c:	9a8fe0ef          	jal	10001be4 <log_printf>
    if (tx_on && !reg_open && ELAPSED(tx_req_t, (uint32_t)BLE_STATUS_HOLD_S * 1000000U)) {
10003a40:	5184c783          	lbu	a5,1304(s1)
10003a44:	c3a1                	beqz	a5,10003a84 <main+0xcd6>
10003a46:	4c44c783          	lbu	a5,1220(s1)
10003a4a:	c399                	beqz	a5,10003a50 <main+0xca2>
10003a4c:	3f20106f          	j	10004e3e <main+0x2090>
10003a50:	51c4a703          	lw	a4,1308(s1)
10003a54:	009897b7          	lui	a5,0x989
10003a58:	67f78793          	addi	a5,a5,1663 # 98967f <__ROM_SIZE+0x94967f>
10003a5c:	40e40733          	sub	a4,s0,a4
10003a60:	00e7e463          	bltu	a5,a4,10003a68 <main+0xcba>
10003a64:	3da0106f          	j	10004e3e <main+0x2090>
        log_printf("[%d] BLE status tx off\n", NOW() / 1000U);
10003a68:	3e800593          	li	a1,1000
10003a6c:	02b455b3          	divu	a1,s0,a1
10003a70:	10007537          	lui	a0,0x10007
10003a74:	19450513          	addi	a0,a0,404 # 10007194 <sens.7+0x574>
        tx_on = tx_now = 0;
10003a78:	52048023          	sb	zero,1312(s1)
10003a7c:	50048c23          	sb	zero,1304(s1)
        log_printf("[%d] BLE status tx off\n", NOW() / 1000U);
10003a80:	964fe0ef          	jal	10001be4 <log_printf>
10003a84:	44c0                	lw	s0,12(s1)
    if (!ELAPSED(t, 10000000U)) return;
10003a86:	6d44a703          	lw	a4,1748(s1)
10003a8a:	009897b7          	lui	a5,0x989
10003a8e:	67f78793          	addi	a5,a5,1663 # 98967f <__ROM_SIZE+0x94967f>
10003a92:	40e40733          	sub	a4,s0,a4
10003a96:	04e7fc63          	bgeu	a5,a4,10003aee <main+0xd40>
    const volatile uint32_t *p = __HeapLimit;
10003a9a:	20002637          	lui	a2,0x20002
    while (p < (const volatile uint32_t *)__StackTop && *p == PAINT) p++;
10003a9e:	200046b7          	lui	a3,0x20004
10003aa2:	c3a567b7          	lui	a5,0xc3a56
    t = NOW();
10003aa6:	6c84aa23          	sw	s0,1748(s1)
    const volatile uint32_t *p = __HeapLimit;
10003aaa:	6c060613          	addi	a2,a2,1728 # 200026c0 <__HeapLimit>
    while (p < (const volatile uint32_t *)__StackTop && *p == PAINT) p++;
10003aae:	00068693          	mv	a3,a3
10003ab2:	a3c78793          	addi	a5,a5,-1476 # c3a55a3c <__StackTop+0xa3a51a3c>
10003ab6:	00d67563          	bgeu	a2,a3,10003ac0 <main+0xd12>
10003aba:	4218                	lw	a4,0(a2)
10003abc:	02f708e3          	beq	a4,a5,100042ec <main+0x153e>
    if (used == last) return;                       /* 늘었을 때만 출력 */
10003ac0:	6d84a783          	lw	a5,1752(s1)
    used = (uint32_t)((uintptr_t)__StackTop - (uintptr_t)p);
10003ac4:	40c68633          	sub	a2,a3,a2
    if (used == last) return;                       /* 늘었을 때만 출력 */
10003ac8:	02f60363          	beq	a2,a5,10003aee <main+0xd40>
    log_printf("[%d] STACK max:%d of:%d\n", NOW() / 1000U, used,
10003acc:	3e800593          	li	a1,1000
10003ad0:	02b455b3          	divu	a1,s0,a1
10003ad4:	200047b7          	lui	a5,0x20004
10003ad8:	c0078793          	addi	a5,a5,-1024 # 20003c00 <__StackLimit>
10003adc:	10007537          	lui	a0,0x10007
10003ae0:	8e9d                	sub	a3,a3,a5
10003ae2:	1ac50513          	addi	a0,a0,428 # 100071ac <sens.7+0x58c>
    last = used;
10003ae6:	6cc4ac23          	sw	a2,1752(s1)
    log_printf("[%d] STACK max:%d of:%d\n", NOW() / 1000U, used,
10003aea:	8fafe0ef          	jal	10001be4 <log_printf>
    if (!ELAPSED(t, 10000000U)) return;
10003aee:	6dc4a703          	lw	a4,1756(s1)
10003af2:	009897b7          	lui	a5,0x989
10003af6:	67f78793          	addi	a5,a5,1663 # 98967f <__ROM_SIZE+0x94967f>
10003afa:	40e40733          	sub	a4,s0,a4
10003afe:	02e7f263          	bgeu	a5,a4,10003b22 <main+0xd74>
    log_printf("[%d] BLE adv37 any:%d app:%d\n", NOW() / 1000U, rx_any, rx_app);
10003b02:	3e800593          	li	a1,1000
10003b06:	02b455b3          	divu	a1,s0,a1
10003b0a:	3084a603          	lw	a2,776(s1)
10003b0e:	30c4a683          	lw	a3,780(s1)
10003b12:	10007537          	lui	a0,0x10007
10003b16:	1c850513          	addi	a0,a0,456 # 100071c8 <sens.7+0x5a8>
    t = NOW();
10003b1a:	6c84ae23          	sw	s0,1756(s1)
    log_printf("[%d] BLE adv37 any:%d app:%d\n", NOW() / 1000U, rx_any, rx_app);
10003b1e:	8c6fe0ef          	jal	10001be4 <log_printf>
{
    mail_task();
    status_task();
    stack_report();
    rx_report();
    if (dirty && ELAPSED(dirty_t, (uint32_t)BLE_SAVE_DELAY_MS * 1000U)) store_save();
10003b22:	43a4c783          	lbu	a5,1082(s1)
10003b26:	cf89                	beqz	a5,10003b40 <main+0xd92>
10003b28:	5704a703          	lw	a4,1392(s1)
10003b2c:	004c57b7          	lui	a5,0x4c5
10003b30:	b3f78793          	addi	a5,a5,-1217 # 4c4b3f <__ROM_SIZE+0x484b3f>
10003b34:	40e40733          	sub	a4,s0,a4
10003b38:	00e7f463          	bgeu	a5,a4,10003b40 <main+0xd92>
10003b3c:	c75fd0ef          	jal	100017b0 <store_save>
    if (!ELAPSED(t, 30000000U)) return;
10003b40:	6e04a703          	lw	a4,1760(s1)
10003b44:	01c9c7b7          	lui	a5,0x1c9c
10003b48:	37f78793          	addi	a5,a5,895 # 1c9c37f <__ROM_SIZE+0x1c5c37f>
10003b4c:	40e40733          	sub	a4,s0,a4
10003b50:	04e7fa63          	bgeu	a5,a4,10003ba4 <main+0xdf6>
    log_printf("[%d] GRP tx motion:%d key:%d / rx motion:%d key:%d\n",
10003b54:	3e800593          	li	a1,1000
10003b58:	02b455b3          	divu	a1,s0,a1
10003b5c:	68c4d783          	lhu	a5,1676(s1)
10003b60:	68e4d703          	lhu	a4,1678(s1)
10003b64:	5384d683          	lhu	a3,1336(s1)
10003b68:	5144d603          	lhu	a2,1300(s1)
10003b6c:	10007537          	lui	a0,0x10007
10003b70:	1e850513          	addi	a0,a0,488 # 100071e8 <sens.7+0x5c8>
    t = NOW();
10003b74:	6e84a023          	sw	s0,1760(s1)
    log_printf("[%d] GRP tx motion:%d key:%d / rx motion:%d key:%d\n",
10003b78:	ca2e                	sw	a1,20(sp)
10003b7a:	86afe0ef          	jal	10001be4 <log_printf>
    log_printf("[%d] LINK rx:%d miss:%d maxrun:%d last:%d\n", NOW() / 1000U, link_rx, link_miss, link_run, link_last);
10003b7e:	20002737          	lui	a4,0x20002
10003b82:	35470313          	addi	t1,a4,852 # 20002354 <rxq+0xe4>
10003b86:	6944d783          	lhu	a5,1684(s1)
10003b8a:	01832703          	lw	a4,24(t1)
10003b8e:	01c32683          	lw	a3,28(t1)
10003b92:	01032603          	lw	a2,16(t1)
10003b96:	45d2                	lw	a1,20(sp)
10003b98:	10007537          	lui	a0,0x10007
10003b9c:	21c50513          	addi	a0,a0,540 # 1000721c <sens.7+0x5fc>
10003ba0:	844fe0ef          	jal	10001be4 <log_printf>
    sync_task();

    ble_task();
    grp_count_task();
    rf_private2g4_rx_start(ble_rx_channel(rf_cfg.channel));    /* ★ 수신 다시 켜기 */
10003ba4:	47c2                	lw	a5,16(sp)
10003ba6:	0087d503          	lhu	a0,8(a5)
    if (grp_busy && ELAPSED(grp_busy_t, (uint32_t)BLE_BUSY_HOLD_MS * 1000U)) grp_busy = 0;
10003baa:	32c4c783          	lbu	a5,812(s1)
10003bae:	cf89                	beqz	a5,10003bc8 <main+0xe1a>
10003bb0:	3304a703          	lw	a4,816(s1)
10003bb4:	002dc7b7          	lui	a5,0x2dc
10003bb8:	6bf78793          	addi	a5,a5,1727 # 2dc6bf <__ROM_SIZE+0x29c6bf>
10003bbc:	40e40733          	sub	a4,s0,a4
10003bc0:	00e7f463          	bgeu	a5,a4,10003bc8 <main+0xe1a>
10003bc4:	32048623          	sb	zero,812(s1)
    if (!started || ELAPSED(t0, (grp_busy ? BUSY_PERIOD_US : PERIOD_MIN_US) + jitter)) {
10003bc8:	6e44c783          	lbu	a5,1764(s1)
10003bcc:	c395                	beqz	a5,10003bf0 <main+0xe42>
10003bce:	6e84a703          	lw	a4,1768(s1)
10003bd2:	32c4c783          	lbu	a5,812(s1)
10003bd6:	40e40733          	sub	a4,s0,a4
10003bda:	70078c63          	beqz	a5,100042f2 <main+0x1544>
10003bde:	000f47b7          	lui	a5,0xf4
10003be2:	24078793          	addi	a5,a5,576 # f4240 <__ROM_SIZE+0xb4240>
10003be6:	6ec4a683          	lw	a3,1772(s1)
10003bea:	97b6                	add	a5,a5,a3
10003bec:	70f76863          	bltu	a4,a5,100042fc <main+0x154e>
        started = 1;
10003bf0:	4785                	li	a5,1
10003bf2:	6ef48223          	sb	a5,1764(s1)
        t0 = NOW();
10003bf6:	6e84a423          	sw	s0,1768(s1)
        jitter = (t0 % 64U) * 1000U;
10003bfa:	3e800793          	li	a5,1000
10003bfe:	03f47413          	andi	s0,s0,63
10003c02:	02f40433          	mul	s0,s0,a5
10003c06:	6e84a623          	sw	s0,1772(s1)
    return ELAPSED(t0, WINDOW_US) ? group_channel : BLE_RF_CH37;
10003c0a:	02600513          	li	a0,38
10003c0e:	ade5                	j	10004306 <main+0x1558>
uint32_t ir_last_edge(void) { return last_edge; }
10003c10:	3844a403          	lw	s0,900(s1)
        uint32_t dur = (held ? ir_now() : ir_last_edge()) - pr.t0;
10003c14:	4cfc                	lw	a5,92(s1)
        if (!held) pr.held = 0;
10003c16:	04048923          	sb	zero,82(s1)
10003c1a:	4681                	li	a3,0
10003c1c:	b95d                	j	100038d2 <main+0xb24>
    if (!pr.long_ack_done && !lamp_seq_running() &&
10003c1e:	0544c503          	lbu	a0,84(s1)
10003c22:	00a03533          	snez	a0,a0
10003c26:	bb31                	j	10003942 <main+0xb94>
        rx_msg_t m = rxq[rxq_rd];
10003c28:	5984c783          	lbu	a5,1432(s1)
10003c2c:	4651                	li	a2,20
10003c2e:	1868                	addi	a0,sp,60
10003c30:	02c787b3          	mul	a5,a5,a2
10003c34:	97a6                	add	a5,a5,s1
10003c36:	59c78593          	addi	a1,a5,1436
10003c3a:	c83e                	sw	a5,16(sp)
10003c3c:	22d020ef          	jal	10006668 <memcpy>
10003c40:	47c2                	lw	a5,16(sp)
10003c42:	59c7c703          	lbu	a4,1436(a5)
10003c46:	59e7c403          	lbu	s0,1438(a5)
10003c4a:	ca3a                	sw	a4,20(sp)
10003c4c:	59d7c703          	lbu	a4,1437(a5)
10003c50:	cc3a                	sw	a4,24(sp)
10003c52:	59f7c703          	lbu	a4,1439(a5)
10003c56:	d03a                	sw	a4,32(sp)
10003c58:	5a07a703          	lw	a4,1440(a5)
10003c5c:	c83a                	sw	a4,16(sp)
10003c5e:	5a47d703          	lhu	a4,1444(a5)
10003c62:	00875693          	srli	a3,a4,0x8
10003c66:	0ff77713          	zext.b	a4,a4
10003c6a:	0722                	slli	a4,a4,0x8
10003c6c:	8f55                	or	a4,a4,a3
10003c6e:	d63a                	sw	a4,44(sp)
10003c70:	5a47a703          	lw	a4,1444(a5)
10003c74:	ce3a                	sw	a4,28(sp)
10003c76:	5a87c703          	lbu	a4,1448(a5)
10003c7a:	d43a                	sw	a4,40(sp)
10003c7c:	5aa7d703          	lhu	a4,1450(a5)
10003c80:	5ac7c783          	lbu	a5,1452(a5)
10003c84:	d23a                	sw	a4,36(sp)
10003c86:	d83e                	sw	a5,48(sp)
        rxq_rd = (uint8_t)((rxq_rd + 1U) % RXQ_NUM);
10003c88:	5984c783          	lbu	a5,1432(s1)
10003c8c:	4731                	li	a4,12
10003c8e:	0785                	addi	a5,a5,1
10003c90:	02e7f7b3          	remu	a5,a5,a4
    if (m->group == GROUP_NONE || hist_has(m->type, m->id)) return;
10003c94:	4752                	lw	a4,20(sp)
        rxq_rd = (uint8_t)((rxq_rd + 1U) % RXQ_NUM);
10003c96:	58f48c23          	sb	a5,1432(s1)
    if (m->group == GROUP_NONE || hist_has(m->type, m->id)) return;
10003c9a:	0ff00793          	li	a5,255
10003c9e:	cef701e3          	beq	a4,a5,10003980 <main+0xbd2>
static uint8_t hist_has(uint8_t type, uint8_t id) { return (id_map[id] & TYPE_BIT(type)) != 0; }
10003ca2:	4705                	li	a4,1
10003ca4:	00747793          	andi	a5,s0,7
10003ca8:	00f717b3          	sll	a5,a4,a5
10003cac:	4762                	lw	a4,24(sp)
10003cae:	00e486b3          	add	a3,s1,a4
10003cb2:	1e86c683          	lbu	a3,488(a3) # 200041e8 <__StackTop+0x1e8>
    if (m->group == GROUP_NONE || hist_has(m->type, m->id)) return;
10003cb6:	8ff5                	and	a5,a5,a3
10003cb8:	cc0794e3          	bnez	a5,10003980 <main+0xbd2>
    hist_add(m->type, m->id);
10003cbc:	85ba                	mv	a1,a4
10003cbe:	8522                	mv	a0,s0
10003cc0:	e5cfc0ef          	jal	1000031c <hist_add>
    if (m->type == PKT_IR || m->type == PKT_MOTION) ble_group_busy();
10003cc4:	fff40793          	addi	a5,s0,-1
10003cc8:	0ff7f793          	zext.b	a5,a5
10003ccc:	4705                	li	a4,1
10003cce:	00f76e63          	bltu	a4,a5,10003cea <main+0xf3c>
10003cd2:	fcefc0ef          	jal	100004a0 <ble_group_busy>
    if (m->type == PKT_IR) GRP_COUNT(cnt_rx_key);
10003cd6:	4705                	li	a4,1
    if (m->type == PKT_MOTION && m->has_seq && m->group == cfg.group) link_count(m->seq);
10003cd8:	02e4c683          	lbu	a3,46(s1)
    if (m->type == PKT_IR) GRP_COUNT(cnt_rx_key);
10003cdc:	12e41863          	bne	s0,a4,10003e0c <main+0x105e>
10003ce0:	68c4d783          	lhu	a5,1676(s1)
10003ce4:	97ba                	add	a5,a5,a4
10003ce6:	68f49623          	sh	a5,1676(s1)
    log_printf("[%d] RF RX type:%d group:%d id:%d (my group:%d) data:%x",
10003cea:	44c8                	lw	a0,12(s1)
10003cec:	3e800593          	li	a1,1000
10003cf0:	47c2                	lw	a5,16(sp)
10003cf2:	02b555b3          	divu	a1,a0,a1
10003cf6:	4762                	lw	a4,24(sp)
10003cf8:	c03e                	sw	a5,0(sp)
10003cfa:	02e4c783          	lbu	a5,46(s1)
10003cfe:	46d2                	lw	a3,20(sp)
10003d00:	10007537          	lui	a0,0x10007
10003d04:	8622                	mv	a2,s0
10003d06:	10450513          	addi	a0,a0,260 # 10007104 <sens.7+0x4e4>
10003d0a:	edbfd0ef          	jal	10001be4 <log_printf>
    log_printf(" allow:%d lux:%d th:%d\n", lamp_motion_allowed(), dev_ls_mv(), cfg.lux_mv);
10003d0e:	bdefc0ef          	jal	100000ec <lamp_motion_allowed>
uint32_t dev_ls_mv(void) { return avg; }
10003d12:	4984a603          	lw	a2,1176(s1)
10003d16:	02c4d683          	lhu	a3,44(s1)
10003d1a:	85aa                	mv	a1,a0
10003d1c:	10007537          	lui	a0,0x10007
10003d20:	13c50513          	addi	a0,a0,316 # 1000713c <sens.7+0x51c>
10003d24:	ec1fd0ef          	jal	10001be4 <log_printf>
    if (m->type == PKT_IR) {
10003d28:	4785                	li	a5,1
10003d2a:	2cf41863          	bne	s0,a5,10003ffa <main+0x124c>
        frame_fill(tx_ir, m->group, m->id, m->type, m->data, m->press);
10003d2e:	5782                	lw	a5,32(sp)
10003d30:	4742                	lw	a4,16(sp)
10003d32:	4662                	lw	a2,24(sp)
10003d34:	45d2                	lw	a1,20(sp)
10003d36:	44848513          	addi	a0,s1,1096
10003d3a:	86a2                	mv	a3,s0
10003d3c:	b68fd0ef          	jal	100010a4 <frame_fill>
        if (m->has_app) app_fill(tx_ir, m->app_seq);
10003d40:	57a2                	lw	a5,40(sp)
10003d42:	20002737          	lui	a4,0x20002
10003d46:	11c70513          	addi	a0,a4,284 # 2000211c <tx_ir>
10003d4a:	c385                	beqz	a5,10003d6a <main+0xfbc>
    p[23] = APP_MARK;
10003d4c:	fb500793          	li	a5,-75
10003d50:	44f48fa3          	sb	a5,1119(s1)
    p[24] = (uint8_t)(seq >> 24);
10003d54:	47f2                	lw	a5,28(sp)
10003d56:	83e1                	srli	a5,a5,0x18
10003d58:	46f48023          	sb	a5,1120(s1)
    p[25] = (uint8_t)(seq >> 16);
10003d5c:	47f2                	lw	a5,28(sp)
10003d5e:	83c1                	srli	a5,a5,0x10
10003d60:	46f480a3          	sb	a5,1121(s1)
    p[26] = (uint8_t)(seq >> 8);
10003d64:	57b2                	lw	a5,44(sp)
10003d66:	46f49123          	sh	a5,1122(s1)
        resend_start(&rs_ir, 20);
10003d6a:	20000437          	lui	s0,0x20000
        frame_send(tx_ir);
10003d6e:	ab1fd0ef          	jal	1000181e <frame_send>
        resend_start(&rs_ir, 20);
10003d72:	0c040413          	addi	s0,s0,192 # 200000c0 <floor_hold>
10003d76:	45d1                	li	a1,20
10003d78:	05440513          	addi	a0,s0,84
10003d7c:	e4afc0ef          	jal	100003c6 <resend_start>
        if (cfg.group != m->group) return;
10003d80:	02e4c783          	lbu	a5,46(s1)
10003d84:	4752                	lw	a4,20(sp)
10003d86:	bee79de3          	bne	a5,a4,10003980 <main+0xbd2>
        if ((m->data >> 24) != CMD_APP)
10003d8a:	47c2                	lw	a5,16(sp)
10003d8c:	0187d713          	srli	a4,a5,0x18
10003d90:	05d00793          	li	a5,93
10003d94:	1ef70b63          	beq	a4,a5,10003f8a <main+0x11dc>
    if ((code & 0xFFU) != 0x45U || locked) return;
10003d98:	47c2                	lw	a5,16(sp)
10003d9a:	04500693          	li	a3,69
10003d9e:	0ff7f793          	zext.b	a5,a5
10003da2:	bcd79fe3          	bne	a5,a3,10003980 <main+0xbd2>
10003da6:	5294c783          	lbu	a5,1321(s1)
10003daa:	bc079be3          	bnez	a5,10003980 <main+0xbd2>
    uint8_t key = (uint8_t)(code >> 16);
10003dae:	47c2                	lw	a5,16(sp)
10003db0:	83c1                	srli	a5,a5,0x10
10003db2:	0ff7f613          	zext.b	a2,a5
    if (cmd == CMD_CUSTOM) {
10003db6:	05c00793          	li	a5,92
10003dba:	14f71c63          	bne	a4,a5,10003f12 <main+0x1164>
        if (sub == SUB_CLAIM) {                         /* press = 보낸 기기 ID */
10003dbe:	468d                	li	a3,3
10003dc0:	0cd61963          	bne	a2,a3,10003e92 <main+0x10e4>
    if (!learning || pos == 0U) return;
10003dc4:	4324c783          	lbu	a5,1074(s1)
10003dc8:	ba078ce3          	beqz	a5,10003980 <main+0xbd2>
        uint8_t sub = (uint8_t)(code >> 16), arg = (uint8_t)(code >> 8);
10003dcc:	47c2                	lw	a5,16(sp)
10003dce:	83a1                	srli	a5,a5,0x8
10003dd0:	0ff7f793          	zext.b	a5,a5
10003dd4:	ba0786e3          	beqz	a5,10003980 <main+0xbd2>
    if (next_pos <= pos) next_pos = (uint8_t)(pos + 1U);
10003dd8:	00644703          	lbu	a4,6(s0)
10003ddc:	00e7e663          	bltu	a5,a4,10003de8 <main+0x103a>
10003de0:	00178713          	addi	a4,a5,1
10003de4:	00e40323          	sb	a4,6(s0)
static uint8_t my_pos(void) { return cfg.flags & FL_POS; }
10003de8:	01d4c703          	lbu	a4,29(s1)
    if (my_pos() == pos && group_my_id() > id) claim(next_pos); /* 번호 충돌 → ID 큰 쪽이 양보 */
10003dec:	8b7d                	andi	a4,a4,31
10003dee:	b8e799e3          	bne	a5,a4,10003980 <main+0xbd2>
10003df2:	df2fc0ef          	jal	100003e4 <group_my_id>
10003df6:	5782                	lw	a5,32(sp)
10003df8:	b8a7f4e3          	bgeu	a5,a0,10003980 <main+0xbd2>
10003dfc:	00644503          	lbu	a0,6(s0)
    if (pos > FL_POS) return;                   /* 최대 31 대 */
10003e00:	47fd                	li	a5,31
10003e02:	b6a7efe3          	bltu	a5,a0,10003980 <main+0xbd2>
10003e06:	b2bfd0ef          	jal	10001930 <claim.part.0>
10003e0a:	be9d                	j	10003980 <main+0xbd2>
    if (m->type == PKT_MOTION) GRP_COUNT(cnt_rx_motion);
10003e0c:	68e4d783          	lhu	a5,1678(s1)
10003e10:	0785                	addi	a5,a5,1
10003e12:	68f49723          	sh	a5,1678(s1)
    if (m->type == PKT_MOTION && m->has_seq && m->group == cfg.group) link_count(m->seq);
10003e16:	57c2                	lw	a5,48(sp)
10003e18:	ec0789e3          	beqz	a5,10003cea <main+0xf3c>
10003e1c:	47d2                	lw	a5,20(sp)
10003e1e:	ecd796e3          	bne	a5,a3,10003cea <main+0xf3c>
    if (!link_rx || step == 0U || step > 1000U) {       /* 처음이거나 상대 램프가 재부팅 */
10003e22:	6904a703          	lw	a4,1680(s1)
10003e26:	c30d                	beqz	a4,10003e48 <main+0x109a>
    uint16_t step = (uint16_t)(seq - link_last);
10003e28:	5692                	lw	a3,36(sp)
10003e2a:	6944d783          	lhu	a5,1684(s1)
10003e2e:	40f687b3          	sub	a5,a3,a5
10003e32:	07c2                	slli	a5,a5,0x10
10003e34:	83c1                	srli	a5,a5,0x10
    if (!link_rx || step == 0U || step > 1000U) {       /* 처음이거나 상대 램프가 재부팅 */
10003e36:	fff78613          	addi	a2,a5,-1
10003e3a:	01061593          	slli	a1,a2,0x10
10003e3e:	81c1                	srli	a1,a1,0x10
10003e40:	3e700693          	li	a3,999
10003e44:	02b6f963          	bgeu	a3,a1,10003e76 <main+0x10c8>
        log_printf("[%d] LINK start seq:%d\n", NOW() / 1000U, seq);
10003e48:	44cc                	lw	a1,12(s1)
        link_rx = 1;
10003e4a:	4785                	li	a5,1
10003e4c:	68f4a823          	sw	a5,1680(s1)
        log_printf("[%d] LINK start seq:%d\n", NOW() / 1000U, seq);
10003e50:	3e800793          	li	a5,1000
10003e54:	02f5d5b3          	divu	a1,a1,a5
10003e58:	5612                	lw	a2,36(sp)
10003e5a:	10007537          	lui	a0,0x10007
10003e5e:	0ec50513          	addi	a0,a0,236 # 100070ec <sens.7+0x4cc>
        link_miss = link_run = 0;
10003e62:	6804ac23          	sw	zero,1688(s1)
10003e66:	6804ae23          	sw	zero,1692(s1)
        log_printf("[%d] LINK start seq:%d\n", NOW() / 1000U, seq);
10003e6a:	d7bfd0ef          	jal	10001be4 <log_printf>
    link_last = seq;
10003e6e:	5792                	lw	a5,36(sp)
10003e70:	68f49a23          	sh	a5,1684(s1)
}
10003e74:	bd9d                	j	10003cea <main+0xf3c>
        link_rx++;
10003e76:	68048693          	addi	a3,s1,1664
10003e7a:	0705                	addi	a4,a4,1
10003e7c:	ca98                	sw	a4,16(a3)
        link_miss += step - 1U;
10003e7e:	4ed8                	lw	a4,28(a3)
10003e80:	177d                	addi	a4,a4,-1
10003e82:	97ba                	add	a5,a5,a4
10003e84:	cedc                	sw	a5,28(a3)
        if (step - 1U > link_run) link_run = step - 1U;
10003e86:	4e9c                	lw	a5,24(a3)
10003e88:	fec7f3e3          	bgeu	a5,a2,10003e6e <main+0x10c0>
10003e8c:	68c4ac23          	sw	a2,1688(s1)
10003e90:	bff9                	j	10003e6e <main+0x10c0>
        if (sub == SUB_BR_UP || sub == SUB_BR_DN) {
10003e92:	ffc60413          	addi	s0,a2,-4
10003e96:	0ff47713          	zext.b	a4,s0
10003e9a:	4785                	li	a5,1
10003e9c:	02e7ef63          	bltu	a5,a4,10003eda <main+0x112c>
            if (is_own_echo(sub == SUB_BR_UP ? 0x03 : 0x07, PRESS_SHORT)) return;
10003ea0:	4791                	li	a5,4
10003ea2:	451d                	li	a0,7
10003ea4:	00f61363          	bne	a2,a5,10003eaa <main+0x10fc>
10003ea8:	8536                	mv	a0,a3
10003eaa:	4585                	li	a1,1
10003eac:	beafc0ef          	jal	10000296 <is_own_echo>
10003eb0:	ac0518e3          	bnez	a0,10003980 <main+0xbd2>
lamp_state_t lamp_state(void) { return state; }
10003eb4:	4098                	lw	a4,0(s1)
    sync_tx.active = 0;
10003eb6:	2e048823          	sb	zero,752(s1)
    return s == LAMP_SEQ ? LAMP_STANDBY : s;
10003eba:	4791                	li	a5,4
10003ebc:	00f71363          	bne	a4,a5,10003ec2 <main+0x1114>
10003ec0:	470d                	li	a4,3
10003ec2:	c83a                	sw	a4,16(sp)
            lamp_seq_abort();
10003ec4:	a68fc0ef          	jal	1000012c <lamp_seq_abort>
            brightness_step(sub == SUB_BR_UP);
10003ec8:	00143513          	seqz	a0,s0
10003ecc:	f5efd0ef          	jal	1000162a <brightness_step>
            lamp_restore(prev);
10003ed0:	4742                	lw	a4,16(sp)
10003ed2:	853a                	mv	a0,a4
        lamp_restore(prev);                             /* 밝기 키 : 표시 없이 */
10003ed4:	944fd0ef          	jal	10001018 <lamp_restore>
10003ed8:	b465                	j	10003980 <main+0xbd2>
        } else if (sub == SUB_LEARN || sub == SUB_OFF) {
10003eda:	fff60713          	addi	a4,a2,-1
10003ede:	0ff77713          	zext.b	a4,a4
10003ee2:	a8e7efe3          	bltu	a5,a4,10003980 <main+0xbd2>
            if (is_own_echo(sub == SUB_LEARN ? 0x03 : 0x07, PRESS_LONG)) return;
10003ee6:	451d                	li	a0,7
10003ee8:	00f61363          	bne	a2,a5,10003eee <main+0x1140>
10003eec:	8536                	mv	a0,a3
10003eee:	4589                	li	a1,2
10003ef0:	c832                	sw	a2,16(sp)
10003ef2:	ba4fc0ef          	jal	10000296 <is_own_echo>
10003ef6:	4642                	lw	a2,16(sp)
10003ef8:	a80514e3          	bnez	a0,10003980 <main+0xbd2>
10003efc:	2e048823          	sb	zero,752(s1)
            if (sub == SUB_LEARN) chase_learn_begin();
10003f00:	4785                	li	a5,1
10003f02:	00f61563          	bne	a2,a5,10003f0c <main+0x115e>
10003f06:	f6efd0ef          	jal	10001674 <chase_learn_begin>
10003f0a:	bc9d                	j	10003980 <main+0xbd2>
            else                  chase_disable();
10003f0c:	fb0fd0ef          	jal	100016bc <chase_disable>
10003f10:	bc85                	j	10003980 <main+0xbd2>
    if (cmd != (uint8_t)~key || key > 0x1FU) return;
10003f12:	fff64793          	not	a5,a2
10003f16:	0ff7f793          	zext.b	a5,a5
10003f1a:	a6f713e3          	bne	a4,a5,10003980 <main+0xbd2>
10003f1e:	47fd                	li	a5,31
10003f20:	a6c7e0e3          	bltu	a5,a2,10003980 <main+0xbd2>
    if (is_own_echo(key, press)) return;
10003f24:	5582                	lw	a1,32(sp)
10003f26:	8532                	mv	a0,a2
10003f28:	c832                	sw	a2,16(sp)
10003f2a:	b6cfc0ef          	jal	10000296 <is_own_echo>
10003f2e:	a40519e3          	bnez	a0,10003980 <main+0xbd2>
10003f32:	4080                	lw	s0,0(s1)
10003f34:	2e048823          	sb	zero,752(s1)
    return s == LAMP_SEQ ? LAMP_STANDBY : s;
10003f38:	4791                	li	a5,4
10003f3a:	4642                	lw	a2,16(sp)
10003f3c:	00f41363          	bne	s0,a5,10003f42 <main+0x1194>
10003f40:	440d                	li	s0,3
10003f42:	c832                	sw	a2,16(sp)
    lamp_seq_abort();
10003f44:	9e8fc0ef          	jal	1000012c <lamp_seq_abort>
    key_apply(key, press);
10003f48:	4642                	lw	a2,16(sp)
10003f4a:	5582                	lw	a1,32(sp)
10003f4c:	8532                	mv	a0,a2
10003f4e:	92afe0ef          	jal	10002078 <key_apply>
void lamp_led_remote(void) { ir_flag = 1;  ir_t = NOW(); }
10003f52:	4785                	li	a5,1
10003f54:	04f48223          	sb	a5,68(s1)
10003f58:	44dc                	lw	a5,12(s1)
    if (press != PRESS_LONG && (is_brightness_key(key) || is_silent_key(key)))
10003f5a:	5702                	lw	a4,32(sp)
10003f5c:	c4bc                	sw	a5,72(s1)
10003f5e:	4789                	li	a5,2
10003f60:	02f70063          	beq	a4,a5,10003f80 <main+0x11d2>
10003f64:	4642                	lw	a2,16(sp)
10003f66:	01a67713          	andi	a4,a2,26
10003f6a:	00f70963          	beq	a4,a5,10003f7c <main+0x11ce>
static uint8_t is_silent_key(uint8_t key) { return key >= 0x18U && key <= 0x1DU; }
10003f6e:	fe860793          	addi	a5,a2,-24
    if (press != PRESS_LONG && (is_brightness_key(key) || is_silent_key(key)))
10003f72:	0ff7f713          	zext.b	a4,a5
10003f76:	4795                	li	a5,5
10003f78:	00e7e463          	bltu	a5,a4,10003f80 <main+0x11d2>
        lamp_restore(prev);                             /* 밝기 키 : 표시 없이 */
10003f7c:	8522                	mv	a0,s0
10003f7e:	bf99                	j	10003ed4 <main+0x1126>
        lamp_seq_start(SEQ_ACK, 0);
10003f80:	4581                	li	a1,0
10003f82:	4509                	li	a0,2
10003f84:	fc9fc0ef          	jal	10000f4c <lamp_seq_start>
10003f88:	bae5                	j	10003980 <main+0xbd2>
        else if (m->has_app)
10003f8a:	57a2                	lw	a5,40(sp)
10003f8c:	9e078ae3          	beqz	a5,10003980 <main+0xbd2>
    uint8_t  op = (uint8_t)(code >> 16);
10003f90:	47c2                	lw	a5,16(sp)
    if (op < OP_SENS || op > OP_FADE || !value_ok(op, v)) return;
10003f92:	4695                	li	a3,5
    uint8_t  op = (uint8_t)(code >> 16);
10003f94:	0107d413          	srli	s0,a5,0x10
10003f98:	0ff47793          	zext.b	a5,s0
    if (op < OP_SENS || op > OP_FADE || !value_ok(op, v)) return;
10003f9c:	ffe78713          	addi	a4,a5,-2
10003fa0:	0ff77713          	zext.b	a4,a4
10003fa4:	9ce6eee3          	bltu	a3,a4,10003980 <main+0xbd2>
    uint32_t v = code & 0xFFFFU;
10003fa8:	01015703          	lhu	a4,16(sp)
    if (op < OP_SENS || op > OP_FADE || !value_ok(op, v)) return;
10003fac:	853e                	mv	a0,a5
10003fae:	ca3e                	sw	a5,20(sp)
10003fb0:	85ba                	mv	a1,a4
    uint32_t v = code & 0xFFFFU;
10003fb2:	c83a                	sw	a4,16(sp)
    if (op < OP_SENS || op > OP_FADE || !value_ok(op, v)) return;
10003fb4:	d20fc0ef          	jal	100004d4 <value_ok>
10003fb8:	9c0504e3          	beqz	a0,10003980 <main+0xbd2>
    if (seq == applied_seq) return;                 /* 폰에게서 직접 받아 이미 적용함 */
10003fbc:	4c84a703          	lw	a4,1224(s1)
10003fc0:	47f2                	lw	a5,28(sp)
10003fc2:	9ae78fe3          	beq	a5,a4,10003980 <main+0xbd2>
    setting_apply(op, v);
10003fc6:	47d2                	lw	a5,20(sp)
10003fc8:	45c2                	lw	a1,16(sp)
    sync_tx.active = 0;
10003fca:	2e048823          	sb	zero,752(s1)
10003fce:	853e                	mv	a0,a5
10003fd0:	f1efd0ef          	jal	100016ee <setting_apply>
    applied_seq = seq;
10003fd4:	47f2                	lw	a5,28(sp)
    log_printf("[%d] BLE GRP op:%x val:%d seq:%x\n", NOW() / 1000U, op, v, seq);
10003fd6:	44cc                	lw	a1,12(s1)
10003fd8:	46c2                	lw	a3,16(sp)
    applied_seq = seq;
10003fda:	4cf4a423          	sw	a5,1224(s1)
    log_printf("[%d] BLE GRP op:%x val:%d seq:%x\n", NOW() / 1000U, op, v, seq);
10003fde:	873e                	mv	a4,a5
10003fe0:	3e800793          	li	a5,1000
10003fe4:	02f5d5b3          	divu	a1,a1,a5
10003fe8:	10007537          	lui	a0,0x10007
10003fec:	0ff47613          	zext.b	a2,s0
10003ff0:	15450513          	addi	a0,a0,340 # 10007154 <sens.7+0x534>
10003ff4:	bf1fd0ef          	jal	10001be4 <log_printf>
10003ff8:	b261                	j	10003980 <main+0xbd2>
    frame_fill(tx_motion, m->group, m->id, m->type, m->data, 0);
10003ffa:	4742                	lw	a4,16(sp)
10003ffc:	4662                	lw	a2,24(sp)
10003ffe:	45d2                	lw	a1,20(sp)
10004000:	4ec48513          	addi	a0,s1,1260
10004004:	4781                	li	a5,0
10004006:	86a2                	mv	a3,s0
10004008:	89cfd0ef          	jal	100010a4 <frame_fill>
    frame_send(tx_motion);
1000400c:	200027b7          	lui	a5,0x20002
10004010:	1c078513          	addi	a0,a5,448 # 200021c0 <tx_motion>
    tx_motion[24] = 0;                              /* 중계 프레임에는 순번 표시를 남기지 않음 */
10004014:	50048223          	sb	zero,1284(s1)
    frame_send(tx_motion);
10004018:	807fd0ef          	jal	1000181e <frame_send>
    if (m->type == 0) return;
1000401c:	960402e3          	beqz	s0,10003980 <main+0xbd2>
    resend_start(&rs_motion, 40);
10004020:	200007b7          	lui	a5,0x20000
10004024:	0c078793          	addi	a5,a5,192 # 200000c0 <floor_hold>
10004028:	05c78513          	addi	a0,a5,92
1000402c:	02800593          	li	a1,40
10004030:	cc3e                	sw	a5,24(sp)
10004032:	b94fc0ef          	jal	100003c6 <resend_start>
    if (cfg.group != m->group) return;
10004036:	02e4c783          	lbu	a5,46(s1)
1000403a:	4752                	lw	a4,20(sp)
1000403c:	94e792e3          	bne	a5,a4,10003980 <main+0xbd2>
    if (m->type == PKT_MOTION)
10004040:	4789                	li	a5,2
10004042:	08f41a63          	bne	s0,a5,100040d6 <main+0x1328>
}

void chase_motion_from_group(uint32_t data)
{
    uint32_t mark = data >> 24, org = (data >> 16) & 0xFFU, chk = (org ^ 0x3CU) & 0xFFU;
10004046:	47c2                	lw	a5,16(sp)

    if (mark == WAVE_MARK && (data & 0xFFFFU) == ((chk << 8) | chk) && active() && org != 0U) {
10004048:	0c500713          	li	a4,197
    uint32_t mark = data >> 24, org = (data >> 16) & 0xFFU, chk = (org ^ 0x3CU) & 0xFFU;
1000404c:	83e1                	srli	a5,a5,0x18
    if (mark == WAVE_MARK && (data & 0xFFFFU) == ((chk << 8) | chk) && active() && org != 0U) {
1000404e:	06e79a63          	bne	a5,a4,100040c2 <main+0x1314>
    uint32_t mark = data >> 24, org = (data >> 16) & 0xFFU, chk = (org ^ 0x3CU) & 0xFFU;
10004052:	47c2                	lw	a5,16(sp)
    if (mark == WAVE_MARK && (data & 0xFFFFU) == ((chk << 8) | chk) && active() && org != 0U) {
10004054:	10100613          	li	a2,257
10004058:	01015683          	lhu	a3,16(sp)
    uint32_t mark = data >> 24, org = (data >> 16) & 0xFFU, chk = (org ^ 0x3CU) & 0xFFU;
1000405c:	83c1                	srli	a5,a5,0x10
1000405e:	0ff7f793          	zext.b	a5,a5
10004062:	03c7c713          	xori	a4,a5,60
    if (mark == WAVE_MARK && (data & 0xFFFFU) == ((chk << 8) | chk) && active() && org != 0U) {
10004066:	02c70733          	mul	a4,a4,a2
1000406a:	04e69c63          	bne	a3,a4,100040c2 <main+0x1314>
static uint8_t active(void) { return (cfg.flags & FL_CHASE) && my_pos() != 0; }
1000406e:	01d4c703          	lbu	a4,29(s1)
10004072:	02077693          	andi	a3,a4,32
10004076:	c6b1                	beqz	a3,100040c2 <main+0x1314>
static uint8_t my_pos(void) { return cfg.flags & FL_POS; }
10004078:	8b7d                	andi	a4,a4,31
static uint8_t active(void) { return (cfg.flags & FL_CHASE) && my_pos() != 0; }
1000407a:	c721                	beqz	a4,100040c2 <main+0x1314>
    if (mark == WAVE_MARK && (data & 0xFFFFU) == ((chk << 8) | chk) && active() && org != 0U) {
1000407c:	c3b9                	beqz	a5,100040c2 <main+0x1314>
        uint32_t me = my_pos();
        uint32_t steps = org > me ? org - me : me - org;
1000407e:	40e786b3          	sub	a3,a5,a4
10004082:	00f76663          	bltu	a4,a5,1000408e <main+0x12e0>
10004086:	40f706b3          	sub	a3,a4,a5
        if (steps) {
1000408a:	02f70c63          	beq	a4,a5,100040c2 <main+0x1314>
            uint32_t due = NOW() + MS2US(steps * cfg_chase_ms);    /* V1.7.1 : 0x18/0x19/0x1A */
1000408e:	47e2                	lw	a5,24(sp)
10004090:	3e800713          	li	a4,1000
10004094:	0047d783          	lhu	a5,4(a5)
10004098:	02d787b3          	mul	a5,a5,a3
1000409c:	02e787b3          	mul	a5,a5,a4
100040a0:	44d8                	lw	a4,12(s1)
100040a2:	97ba                	add	a5,a5,a4
            if (!on_pending || (int32_t)(due - on_due) < 0) {
100040a4:	4394c703          	lbu	a4,1081(s1)
100040a8:	c719                	beqz	a4,100040b6 <main+0x1308>
100040aa:	6a04a703          	lw	a4,1696(s1)
100040ae:	40e78733          	sub	a4,a5,a4
100040b2:	8c0757e3          	bgez	a4,10003980 <main+0xbd2>
                on_due = due;
100040b6:	6af4a023          	sw	a5,1696(s1)
                on_pending = 1;
100040ba:	4785                	li	a5,1
100040bc:	42f48ca3          	sb	a5,1081(s1)
100040c0:	b0c1                	j	10003980 <main+0xbd2>
            }
            return;
        }
    }
    if (lamp_motion_allowed()) lamp_on_by_motion();     /* 순차 꺼짐 / 번호 없음 → 바로 */
100040c2:	82afc0ef          	jal	100000ec <lamp_motion_allowed>
100040c6:	8a050de3          	beqz	a0,10003980 <main+0xbd2>
void dev_radar_floor_speed(uint32_t n) { floor_hold = n; }
100040ca:	4762                	lw	a4,24(sp)
100040cc:	47a1                	li	a5,8
100040ce:	c31c                	sw	a5,0(a4)
    go_on();
100040d0:	ebcfc0ef          	jal	1000078c <go_on>
}
100040d4:	b075                	j	10003980 <main+0xbd2>
    else if (m->type == PKT_SYNC && !sync_tx.active)    /* 내가 동기화 중이면 이전 값에 덮이지 않게 무시 */
100040d6:	4715                	li	a4,5
100040d8:	8ae414e3          	bne	s0,a4,10003980 <main+0xbd2>
100040dc:	2f04c703          	lbu	a4,752(s1)
100040e0:	8a0710e3          	bnez	a4,10003980 <main+0xbd2>
    cfg.hold_ms     = value_of(k_hold_code, COUNT(k_hold_code), d >> 28, cfg.hold_ms);
100040e4:	47c2                	lw	a5,16(sp)
100040e6:	50d4                	lw	a3,36(s1)
100040e8:	10007437          	lui	s0,0x10007
100040ec:	80440413          	addi	s0,s0,-2044 # 10006804 <hold.8>
100040f0:	01c7d613          	srli	a2,a5,0x1c
100040f4:	45a5                	li	a1,9
100040f6:	2bc40513          	addi	a0,s0,700
100040fa:	b2cfc0ef          	jal	10000426 <value_of>
    cfg.on_pct      = (uint8_t)value_of(k_on_code, COUNT(k_on_code), (d >> 24) & 0xFU, cfg.on_pct);
100040fe:	47c2                	lw	a5,16(sp)
10004100:	01e4c683          	lbu	a3,30(s1)
    cfg.hold_ms     = value_of(k_hold_code, COUNT(k_hold_code), d >> 28, cfg.hold_ms);
10004104:	d0c8                	sw	a0,36(s1)
    cfg.on_pct      = (uint8_t)value_of(k_on_code, COUNT(k_on_code), (d >> 24) & 0xFU, cfg.on_pct);
10004106:	0187d613          	srli	a2,a5,0x18
1000410a:	4789                	li	a5,2
1000410c:	85be                	mv	a1,a5
1000410e:	8a3d                	andi	a2,a2,15
10004110:	30440513          	addi	a0,s0,772
10004114:	b12fc0ef          	jal	10000426 <value_of>
    cfg.standby_pct = (uint8_t)value_of(k_stby_code, COUNT(k_stby_code), (d >> 20) & 0xFU, cfg.standby_pct);
10004118:	47c2                	lw	a5,16(sp)
1000411a:	01f4c683          	lbu	a3,31(s1)
    cfg.on_pct      = (uint8_t)value_of(k_on_code, COUNT(k_on_code), (d >> 24) & 0xFU, cfg.on_pct);
1000411e:	00a48f23          	sb	a0,30(s1)
    cfg.standby_pct = (uint8_t)value_of(k_stby_code, COUNT(k_stby_code), (d >> 20) & 0xFU, cfg.standby_pct);
10004122:	0147d613          	srli	a2,a5,0x14
10004126:	8a3d                	andi	a2,a2,15
10004128:	4591                	li	a1,4
1000412a:	31440513          	addi	a0,s0,788
1000412e:	af8fc0ef          	jal	10000426 <value_of>
    cfg.sens        = value_of(k_sens_code, COUNT(k_sens_code), (d >> 16) & 0xFU, cfg.sens);
10004132:	47c2                	lw	a5,16(sp)
10004134:	5094                	lw	a3,32(s1)
    cfg.standby_pct = (uint8_t)value_of(k_stby_code, COUNT(k_stby_code), (d >> 20) & 0xFU, cfg.standby_pct);
10004136:	00a48fa3          	sb	a0,31(s1)
    cfg.sens        = value_of(k_sens_code, COUNT(k_sens_code), (d >> 16) & 0xFU, cfg.sens);
1000413a:	0107d613          	srli	a2,a5,0x10
1000413e:	8a3d                	andi	a2,a2,15
10004140:	459d                	li	a1,7
10004142:	33440513          	addi	a0,s0,820
10004146:	ae0fc0ef          	jal	10000426 <value_of>
    cfg.lux_mv      = (uint16_t)value_of(k_lux_code, COUNT(k_lux_code), (d >> 12) & 0xFU, cfg.lux_mv);
1000414a:	47c2                	lw	a5,16(sp)
1000414c:	02c4d683          	lhu	a3,44(s1)
    cfg.sens        = value_of(k_sens_code, COUNT(k_sens_code), (d >> 16) & 0xFU, cfg.sens);
10004150:	d088                	sw	a0,32(s1)
    cfg.lux_mv      = (uint16_t)value_of(k_lux_code, COUNT(k_lux_code), (d >> 12) & 0xFU, cfg.lux_mv);
10004152:	00c7d613          	srli	a2,a5,0xc
10004156:	8a3d                	andi	a2,a2,15
10004158:	4591                	li	a1,4
1000415a:	36c40513          	addi	a0,s0,876
1000415e:	ac8fc0ef          	jal	10000426 <value_of>
    cfg_chase_ms    = (uint16_t)value_of(k_chase_code, COUNT(k_chase_code), (d >> 8) & 0xFU, cfg_chase_ms);
10004162:	47c2                	lw	a5,16(sp)
    cfg.lux_mv      = (uint16_t)value_of(k_lux_code, COUNT(k_lux_code), (d >> 12) & 0xFU, cfg.lux_mv);
10004164:	02a49623          	sh	a0,44(s1)
    cfg_chase_ms    = (uint16_t)value_of(k_chase_code, COUNT(k_chase_code), (d >> 8) & 0xFU, cfg_chase_ms);
10004168:	458d                	li	a1,3
1000416a:	0087d613          	srli	a2,a5,0x8
1000416e:	47e2                	lw	a5,24(sp)
10004170:	8a3d                	andi	a2,a2,15
10004172:	38c40513          	addi	a0,s0,908
10004176:	0047d683          	lhu	a3,4(a5)
1000417a:	aacfc0ef          	jal	10000426 <value_of>
1000417e:	47e2                	lw	a5,24(sp)
10004180:	00a79223          	sh	a0,4(a5)
    settings_save();                                /* 바뀐 것이 있을 때 한 번만 */
10004184:	bc6fd0ef          	jal	1000154a <settings_save>
}
10004188:	ff8ff06f          	j	10003980 <main+0xbd2>
    if (ELAPSED(sync_tx.t0, SYNC_PERIOD_US)) {      /* 새 묶음 : 지금 설정을 새 ID 로 */
1000418c:	2f44a783          	lw	a5,756(s1)
10004190:	44d8                	lw	a4,12(s1)
10004192:	8f1d                	sub	a4,a4,a5
10004194:	009897b7          	lui	a5,0x989
10004198:	67f78793          	addi	a5,a5,1663 # 98967f <__ROM_SIZE+0x94967f>
1000419c:	0ce7fa63          	bgeu	a5,a4,10004270 <main+0x14c2>
        frame_fill(tx_sync, cfg.group, new_id(PKT_SYNC), PKT_SYNC, sync_pack(), 0);
100041a0:	4515                	li	a0,5
100041a2:	ce16                	sw	t0,28(sp)
100041a4:	9e8fc0ef          	jal	1000038c <new_id>
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
100041a8:	50d0                	lw	a2,36(s1)
100041aa:	10007437          	lui	s0,0x10007
100041ae:	80440413          	addi	s0,s0,-2044 # 10006804 <hold.8>
        frame_fill(tx_sync, cfg.group, new_id(PKT_SYNC), PKT_SYNC, sync_pack(), 0);
100041b2:	ca2a                	sw	a0,20(sp)
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
100041b4:	45a5                	li	a1,9
100041b6:	2bc40513          	addi	a0,s0,700
100041ba:	a52fc0ef          	jal	1000040c <code_of>
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
100041be:	01e4c603          	lbu	a2,30(s1)
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
100041c2:	cc2a                	sw	a0,24(sp)
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
100041c4:	4589                	li	a1,2
100041c6:	30440513          	addi	a0,s0,772
100041ca:	a42fc0ef          	jal	1000040c <code_of>
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
100041ce:	47e2                	lw	a5,24(sp)
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
100041d0:	01f4c603          	lbu	a2,31(s1)
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
100041d4:	0562                	slli	a0,a0,0x18
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
100041d6:	07f2                	slli	a5,a5,0x1c
100041d8:	8fc9                	or	a5,a5,a0
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
100041da:	4591                	li	a1,4
100041dc:	31440513          	addi	a0,s0,788
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
100041e0:	cc3e                	sw	a5,24(sp)
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
100041e2:	a2afc0ef          	jal	1000040c <code_of>
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
100041e6:	47e2                	lw	a5,24(sp)
           (code_of(k_sens_code, COUNT(k_sens_code), cfg.sens)        << 16) |
100041e8:	5090                	lw	a2,32(s1)
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
100041ea:	01451713          	slli	a4,a0,0x14
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
100041ee:	8f5d                	or	a4,a4,a5
           (code_of(k_sens_code, COUNT(k_sens_code), cfg.sens)        << 16) |
100041f0:	459d                	li	a1,7
100041f2:	33440513          	addi	a0,s0,820
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
100041f6:	cc3a                	sw	a4,24(sp)
           (code_of(k_sens_code, COUNT(k_sens_code), cfg.sens)        << 16) |
100041f8:	a14fc0ef          	jal	1000040c <code_of>
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
100041fc:	4762                	lw	a4,24(sp)
           (code_of(k_lux_code,  COUNT(k_lux_code),  cfg.lux_mv)      << 12) |
100041fe:	02c4d603          	lhu	a2,44(s1)
           (code_of(k_sens_code, COUNT(k_sens_code), cfg.sens)        << 16) |
10004202:	01051793          	slli	a5,a0,0x10
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
10004206:	8fd9                	or	a5,a5,a4
           (code_of(k_lux_code,  COUNT(k_lux_code),  cfg.lux_mv)      << 12) |
10004208:	4591                	li	a1,4
1000420a:	36c40513          	addi	a0,s0,876
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
1000420e:	cc3e                	sw	a5,24(sp)
           (code_of(k_lux_code,  COUNT(k_lux_code),  cfg.lux_mv)      << 12) |
10004210:	9fcfc0ef          	jal	1000040c <code_of>
           (code_of(k_sens_code, COUNT(k_sens_code), cfg.sens)        << 16) |
10004214:	47e2                	lw	a5,24(sp)
           (code_of(k_lux_code,  COUNT(k_lux_code),  cfg.lux_mv)      << 12) |
10004216:	00c51693          	slli	a3,a0,0xc
           (code_of(k_chase_code, COUNT(k_chase_code), cfg_chase_ms)   << 8);
1000421a:	458d                	li	a1,3
           (code_of(k_sens_code, COUNT(k_sens_code), cfg.sens)        << 16) |
1000421c:	8edd                	or	a3,a3,a5
           (code_of(k_chase_code, COUNT(k_chase_code), cfg_chase_ms)   << 8);
1000421e:	47c2                	lw	a5,16(sp)
10004220:	38c40513          	addi	a0,s0,908
           (code_of(k_sens_code, COUNT(k_sens_code), cfg.sens)        << 16) |
10004224:	cc36                	sw	a3,24(sp)
           (code_of(k_chase_code, COUNT(k_chase_code), cfg_chase_ms)   << 8);
10004226:	0047d603          	lhu	a2,4(a5)
1000422a:	9e2fc0ef          	jal	1000040c <code_of>
        frame_fill(tx_sync, cfg.group, new_id(PKT_SYNC), PKT_SYNC, sync_pack(), 0);
1000422e:	46e2                	lw	a3,24(sp)
10004230:	42f2                	lw	t0,28(sp)
10004232:	4652                	lw	a2,20(sp)
           (code_of(k_chase_code, COUNT(k_chase_code), cfg_chase_ms)   << 8);
10004234:	00851713          	slli	a4,a0,0x8
        frame_fill(tx_sync, cfg.group, new_id(PKT_SYNC), PKT_SYNC, sync_pack(), 0);
10004238:	8f55                	or	a4,a4,a3
1000423a:	6a848513          	addi	a0,s1,1704
1000423e:	4781                	li	a5,0
10004240:	4695                	li	a3,5
10004242:	8596                	mv	a1,t0
10004244:	e61fc0ef          	jal	100010a4 <frame_fill>
        frame_send(tx_sync);
10004248:	200027b7          	lui	a5,0x20002
1000424c:	37c78513          	addi	a0,a5,892 # 2000237c <tx_sync>
10004250:	dcefd0ef          	jal	1000181e <frame_send>
        sync_tx.t0 = NOW();
10004254:	44dc                	lw	a5,12(s1)
        if (++sync_tx.count >= SYNC_COUNT) {
10004256:	03b00713          	li	a4,59
        sync_tx.t0 = NOW();
1000425a:	2ef4aa23          	sw	a5,756(s1)
        if (++sync_tx.count >= SYNC_COUNT) {
1000425e:	2f14c783          	lbu	a5,753(s1)
10004262:	0785                	addi	a5,a5,1
10004264:	0ff7f793          	zext.b	a5,a5
10004268:	04f76063          	bltu	a4,a5,100042a8 <main+0x14fa>
1000426c:	2ef488a3          	sb	a5,753(s1)
    if (sync_tx.count % 10U && ELAPSED(sync_tx.fast_t0, SYNC_FAST_US)) {    /* 묶음 안 반복 */
10004270:	2f14c783          	lbu	a5,753(s1)
10004274:	4729                	li	a4,10
10004276:	02e7f733          	remu	a4,a5,a4
1000427a:	f4070d63          	beqz	a4,100039d4 <main+0xc26>
1000427e:	44d0                	lw	a2,12(s1)
10004280:	2f84a683          	lw	a3,760(s1)
10004284:	6715                	lui	a4,0x5
10004286:	e1f70713          	addi	a4,a4,-481 # 4e1f <__RAM_SIZE+0xe1f>
1000428a:	40d606b3          	sub	a3,a2,a3
1000428e:	f4d77363          	bgeu	a4,a3,100039d4 <main+0xc26>
        sync_tx.count++;
10004292:	0785                	addi	a5,a5,1
        frame_send(tx_sync);
10004294:	6a848513          	addi	a0,s1,1704
        sync_tx.count++;
10004298:	2ef488a3          	sb	a5,753(s1)
        sync_tx.fast_t0 = NOW();
1000429c:	2ec4ac23          	sw	a2,760(s1)
        frame_send(tx_sync);
100042a0:	d7efd0ef          	jal	1000181e <frame_send>
100042a4:	f30ff06f          	j	100039d4 <main+0xc26>
            sync_tx.active = 0;
100042a8:	2e049823          	sh	zero,752(s1)
100042ac:	b7d1                	j	10004270 <main+0x14c2>
    if (have_bad && memcmp(m, seen_bad, MSG_LEN) == 0) return;
100042ae:	5284c783          	lbu	a5,1320(s1)
100042b2:	cb89                	beqz	a5,100042c4 <main+0x1516>
100042b4:	4661                	li	a2,24
100042b6:	53c48593          	addi	a1,s1,1340
100042ba:	1868                	addi	a0,sp,60
100042bc:	3d6020ef          	jal	10006692 <memcmp>
100042c0:	f4050663          	beqz	a0,10003a0c <main+0xc5e>
    if (m[0] == TYPE_CMD) command(m);
100042c4:	03c14703          	lbu	a4,60(sp)
100042c8:	47c1                	li	a5,16
100042ca:	1868                	addi	a0,sp,60
100042cc:	00f71663          	bne	a4,a5,100042d8 <main+0x152a>
100042d0:	a92fe0ef          	jal	10002562 <command>
100042d4:	f38ff06f          	j	10003a0c <main+0xc5e>
    else                  registration(m);
100042d8:	d0afe0ef          	jal	100027e2 <registration>
100042dc:	f30ff06f          	j	10003a0c <main+0xc5e>
    if (tx_now && !ELAPSED(tx_t, (uint32_t)BLE_STATUS_MIN_MS * 1000U)) return;
100042e0:	00031737          	lui	a4,0x31
100042e4:	d3f70713          	addi	a4,a4,-705 # 30d3f <hal_clock.c.08a0a252+0x1457f>
100042e8:	36f0006f          	j	10004e56 <main+0x20a8>
    while (p < (const volatile uint32_t *)__StackTop && *p == PAINT) p++;
100042ec:	0611                	addi	a2,a2,4
100042ee:	fc8ff06f          	j	10003ab6 <main+0xd08>
    if (!started || ELAPSED(t0, (grp_busy ? BUSY_PERIOD_US : PERIOD_MIN_US) + jitter)) {
100042f2:	000317b7          	lui	a5,0x31
100042f6:	d4078793          	addi	a5,a5,-704 # 30d40 <hal_clock.c.08a0a252+0x14580>
100042fa:	b0f5                	j	10003be6 <main+0xe38>
    return ELAPSED(t0, WINDOW_US) ? group_channel : BLE_RF_CH37;
100042fc:	67a9                	lui	a5,0xa
100042fe:	c3f78793          	addi	a5,a5,-961 # 9c3f <group.c.51d00fb9+0x9f6>
10004302:	90e7f4e3          	bgeu	a5,a4,10003c0a <main+0xe5c>
    rf_private2g4_rx_start(ble_rx_channel(rf_cfg.channel));    /* ★ 수신 다시 켜기 */
10004306:	22c020ef          	jal	10006532 <rf_private2g4_rx_start>
    if (frames != rf_rx_frames) {
1000430a:	6f04a783          	lw	a5,1776(s1)
1000430e:	6f44a703          	lw	a4,1780(s1)
10004312:	00f70963          	beq	a4,a5,10004324 <main+0x1576>
        frames = rf_rx_frames;
10004316:	68048793          	addi	a5,s1,1664
1000431a:	5bb8                	lw	a4,112(a5)
1000431c:	dbf8                	sw	a4,116(a5)
        rf_alive_t = NOW();
1000431e:	44dc                	lw	a5,12(s1)
10004320:	44f4a223          	sw	a5,1092(s1)
    if (!rf_2g4_txrx_is_idle() || ELAPSED(sample_t, 20000U))
10004324:	23c020ef          	jal	10006560 <rf_2g4_txrx_is_idle>
10004328:	44dc                	lw	a5,12(s1)
1000432a:	c911                	beqz	a0,1000433e <main+0x1590>
1000432c:	6f84a683          	lw	a3,1784(s1)
10004330:	6715                	lui	a4,0x5
10004332:	e1f70713          	addi	a4,a4,-481 # 4e1f <__RAM_SIZE+0xe1f>
10004336:	40d786b3          	sub	a3,a5,a3
1000433a:	00d77463          	bgeu	a4,a3,10004342 <main+0x1594>
        idle_t = NOW();
1000433e:	6ef4ae23          	sw	a5,1788(s1)
    if (ELAPSED(idle_t, MS2US(RF_WD_IDLE_MS)) && ELAPSED(kick_t, MS2US(RF_WD_MIN_MS))) {
10004342:	6fc4a683          	lw	a3,1788(s1)
10004346:	6761                	lui	a4,0x18
    sample_t = NOW();
10004348:	6ef4ac23          	sw	a5,1784(s1)
    if (ELAPSED(idle_t, MS2US(RF_WD_IDLE_MS)) && ELAPSED(kick_t, MS2US(RF_WD_MIN_MS))) {
1000434c:	40d786b3          	sub	a3,a5,a3
10004350:	69f70713          	addi	a4,a4,1695 # 1869f <driver_uart.c.7aef86d3+0xbb2>
10004354:	12d77463          	bgeu	a4,a3,1000447c <main+0x16ce>
10004358:	7004a683          	lw	a3,1792(s1)
1000435c:	0007a737          	lui	a4,0x7a
10004360:	11f70713          	addi	a4,a4,287 # 7a11f <__ROM_SIZE+0x3a11f>
10004364:	40d786b3          	sub	a3,a5,a3
10004368:	10d77a63          	bgeu	a4,a3,1000447c <main+0x16ce>
        kick_t = idle_t = NOW();
1000436c:	70048713          	addi	a4,s1,1792
        wd_idle_n++;
10004370:	4350                	lw	a2,4(a4)
        kick_t = idle_t = NOW();
10004372:	c31c                	sw	a5,0(a4)
10004374:	6ef4ae23          	sw	a5,1788(s1)
        wd_idle_n++;
10004378:	0605                	addi	a2,a2,1
1000437a:	c350                	sw	a2,4(a4)
        if (wd_idle_n <= 20U || wd_idle_n % 50U == 0U)
1000437c:	4751                	li	a4,20
1000437e:	00c77763          	bgeu	a4,a2,1000438c <main+0x15de>
10004382:	03200713          	li	a4,50
10004386:	02e67733          	remu	a4,a2,a4
1000438a:	ef09                	bnez	a4,100043a4 <main+0x15f6>
            log_printf("[%d] RF KICK idle n:%d rx:%d\n", NOW() / 1000U, wd_idle_n, frames);
1000438c:	3e800593          	li	a1,1000
10004390:	02b7d5b3          	divu	a1,a5,a1
10004394:	6f44a683          	lw	a3,1780(s1)
10004398:	10007537          	lui	a0,0x10007
1000439c:	24850513          	addi	a0,a0,584 # 10007248 <sens.7+0x628>
100043a0:	845fd0ef          	jal	10001be4 <log_printf>
        rf_kick();
100043a4:	dd2fd0ef          	jal	10001976 <rf_kick>
100043a8:	44c0                	lw	s0,12(s1)
        if (ELAPSED(sum_t, 60000000U)) {
100043aa:	70c4a703          	lw	a4,1804(s1)
100043ae:	039387b7          	lui	a5,0x3938
100043b2:	6ff78793          	addi	a5,a5,1791 # 39386ff <__ROM_SIZE+0x38f86ff>
100043b6:	40e40733          	sub	a4,s0,a4
100043ba:	02e7f363          	bgeu	a5,a4,100043e0 <main+0x1632>
            log_printf("[%d] RFWD idle:%d quiet:%d rx:%d\n", NOW() / 1000U, wd_idle_n, wd_quiet_n, frames);
100043be:	3e800593          	li	a1,1000
100043c2:	02b455b3          	divu	a1,s0,a1
            sum_t = NOW();
100043c6:	70048793          	addi	a5,s1,1792
            log_printf("[%d] RFWD idle:%d quiet:%d rx:%d\n", NOW() / 1000U, wd_idle_n, wd_quiet_n, frames);
100043ca:	6f44a703          	lw	a4,1780(s1)
100043ce:	4794                	lw	a3,8(a5)
100043d0:	43d0                	lw	a2,4(a5)
100043d2:	10007537          	lui	a0,0x10007
100043d6:	26850513          	addi	a0,a0,616 # 10007268 <sens.7+0x648>
            sum_t = NOW();
100043da:	c7c0                	sw	s0,12(a5)
            log_printf("[%d] RFWD idle:%d quiet:%d rx:%d\n", NOW() / 1000U, wd_idle_n, wd_quiet_n, frames);
100043dc:	809fd0ef          	jal	10001be4 <log_printf>
    while (hist_cnt && ELAPSED(hist[hist_head].t, HISTORY_TTL_US)) hist_pop();
100043e0:	0634c783          	lbu	a5,99(s1)
100043e4:	cf91                	beqz	a5,10004400 <main+0x1652>
100043e6:	0644c783          	lbu	a5,100(s1)
100043ea:	078e                	slli	a5,a5,0x3
100043ec:	97a6                	add	a5,a5,s1
100043ee:	57b8                	lw	a4,104(a5)
100043f0:	002dc7b7          	lui	a5,0x2dc
100043f4:	6bf78793          	addi	a5,a5,1727 # 2dc6bf <__ROM_SIZE+0x29c6bf>
100043f8:	40e40733          	sub	a4,s0,a4
100043fc:	08e7ef63          	bltu	a5,a4,1000449a <main+0x16ec>
}

void chase_task(void)
{
    if (on_pending && (int32_t)(NOW() - on_due) >= 0) {
10004400:	4394c783          	lbu	a5,1081(s1)
10004404:	c38d                	beqz	a5,10004426 <main+0x1678>
10004406:	6a04a783          	lw	a5,1696(s1)
1000440a:	40f407b3          	sub	a5,s0,a5
1000440e:	0007cc63          	bltz	a5,10004426 <main+0x1678>
        on_pending = 0;
10004412:	42048ca3          	sb	zero,1081(s1)
        if (lamp_motion_allowed()) lamp_on_by_motion();
10004416:	cd7fb0ef          	jal	100000ec <lamp_motion_allowed>
1000441a:	c511                	beqz	a0,10004426 <main+0x1678>
1000441c:	4742                	lw	a4,16(sp)
1000441e:	47a1                	li	a5,8
10004420:	c31c                	sw	a5,0(a4)
    go_on();
10004422:	b6afc0ef          	jal	1000078c <go_on>
    }
    if (learning) {
10004426:	4324c783          	lbu	a5,1074(s1)
1000442a:	cf81                	beqz	a5,10004442 <main+0x1694>
        uint8_t det;
        if (ELAPSED(learn_t0, MS2US(CHASE_LEARN_MS))) { learning = 0; return; }
1000442c:	4344a783          	lw	a5,1076(s1)
10004430:	8c1d                	sub	s0,s0,a5
10004432:	072717b7          	lui	a5,0x7271
10004436:	dff78793          	addi	a5,a5,-513 # 7270dff <__ROM_SIZE+0x7230dff>
1000443a:	0687f363          	bgeu	a5,s0,100044a0 <main+0x16f2>
1000443e:	42048923          	sb	zero,1074(s1)
10004442:	44c0                	lw	s0,12(s1)
    if (!ELAPSED(em_t, 10000U)) return;
10004444:	5784a683          	lw	a3,1400(s1)
10004448:	6789                	lui	a5,0x2
1000444a:	70f78793          	addi	a5,a5,1807 # 270f <__STACK_SIZE+0x230f>
1000444e:	40d406b3          	sub	a3,s0,a3
    if (low == em_on) {
10004452:	0304c703          	lbu	a4,48(s1)
    if (!ELAPSED(em_t, 10000U)) return;
10004456:	02d7f063          	bgeu	a5,a3,10004476 <main+0x16c8>
	uint32_t read_gpio_val = GPIO_INOUT->GPIO_I;
1000445a:	400107b7          	lui	a5,0x40010
    em_t = NOW();
1000445e:	5684ac23          	sw	s0,1400(s1)
10004462:	5394                	lw	a3,32(a5)
	if(gpio_bits&read_gpio_val)
10004464:	002007b7          	lui	a5,0x200
10004468:	8efd                	and	a3,a3,a5
    low = gpio_read_bits(1UL << EM_GPIO) ? 0U : 1U;
1000446a:	0016b613          	seqz	a2,a3
    if (low == em_on) {
1000446e:	06c71363          	bne	a4,a2,100044d4 <main+0x1726>
        em_cnt = 0;
10004472:	70048823          	sb	zero,1808(s1)
void lamp_task(void)
{
    uint8_t lit;

    em_task();
    if (em_on) {                                /* EM : 출력 고정, 상태 머신 멈춤 (풀리면 다시 판정) */
10004476:	3e070e63          	beqz	a4,10004872 <main+0x1ac4>
1000447a:	a045                	j	1000451a <main+0x176c>
    } else if (ELAPSED(rf_alive_t, MS2US(RF_WD_QUIET_MS))) {
1000447c:	4444a703          	lw	a4,1092(s1)
10004480:	8f99                	sub	a5,a5,a4
10004482:	00989737          	lui	a4,0x989
10004486:	67f70713          	addi	a4,a4,1663 # 98967f <__ROM_SIZE+0x94967f>
1000448a:	f0f77fe3          	bgeu	a4,a5,100043a8 <main+0x15fa>
        wd_quiet_n++;
1000448e:	7084a783          	lw	a5,1800(s1)
10004492:	0785                	addi	a5,a5,1 # 200001 <__ROM_SIZE+0x1c0001>
10004494:	70f4a423          	sw	a5,1800(s1)
10004498:	b731                	j	100043a4 <main+0x15f6>
    while (hist_cnt && ELAPSED(hist[hist_head].t, HISTORY_TTL_US)) hist_pop();
1000449a:	e3dfb0ef          	jal	100002d6 <hist_pop>
1000449e:	b789                	j	100043e0 <main+0x1632>
        det = lamp_motion_recent(1000);
100044a0:	3e800513          	li	a0,1000
100044a4:	ca1fb0ef          	jal	10000144 <lamp_motion_recent>
100044a8:	842a                	mv	s0,a0
        if (det && !prev_det && my_pos() == 0 && !lamp_seq_running()) claim(next_pos);
100044aa:	c115                	beqz	a0,100044ce <main+0x1720>
static uint8_t my_pos(void) { return cfg.flags & FL_POS; }
100044ac:	01d4c783          	lbu	a5,29(s1)
        if (det && !prev_det && my_pos() == 0 && !lamp_seq_running()) claim(next_pos);
100044b0:	4384c703          	lbu	a4,1080(s1)
static uint8_t my_pos(void) { return cfg.flags & FL_POS; }
100044b4:	8bfd                	andi	a5,a5,31
        if (det && !prev_det && my_pos() == 0 && !lamp_seq_running()) claim(next_pos);
100044b6:	8fd9                	or	a5,a5,a4
100044b8:	eb99                	bnez	a5,100044ce <main+0x1720>
100044ba:	5c9c                	lw	a5,56(s1)
100044bc:	eb89                	bnez	a5,100044ce <main+0x1720>
100044be:	47c2                	lw	a5,16(sp)
100044c0:	0067c503          	lbu	a0,6(a5)
    if (pos > FL_POS) return;                   /* 최대 31 대 */
100044c4:	47fd                	li	a5,31
100044c6:	00a7e463          	bltu	a5,a0,100044ce <main+0x1720>
100044ca:	c66fd0ef          	jal	10001930 <claim.part.0>
        prev_det = det;
100044ce:	42848c23          	sb	s0,1080(s1)
100044d2:	bf85                	j	10004442 <main+0x1694>
    if (++em_cnt < EM_DEBOUNCE_MS / 10U) return;
100044d4:	7104c783          	lbu	a5,1808(s1)
100044d8:	45a5                	li	a1,9
100044da:	0785                	addi	a5,a5,1
100044dc:	0ff7f793          	zext.b	a5,a5
100044e0:	00f5e563          	bltu	a1,a5,100044ea <main+0x173c>
100044e4:	70f48823          	sb	a5,1808(s1)
100044e8:	b779                	j	10004476 <main+0x16c8>
        log_printf("[%d] EM on : %d %%\n", NOW() / 1000U, EM_PCT);
100044ea:	3e800593          	li	a1,1000
    em_cnt = 0;
100044ee:	70048823          	sb	zero,1808(s1)
    em_on = low;
100044f2:	02c48823          	sb	a2,48(s1)
        log_printf("[%d] EM on : %d %%\n", NOW() / 1000U, EM_PCT);
100044f6:	02b455b3          	divu	a1,s0,a1
    if (em_on) {
100044fa:	34069963          	bnez	a3,1000484c <main+0x1a9e>
        log_printf("[%d] EM on : %d %%\n", NOW() / 1000U, EM_PCT);
100044fe:	10007537          	lui	a0,0x10007
10004502:	28c50513          	addi	a0,a0,652 # 1000728c <sens.7+0x66c>
10004506:	03200613          	li	a2,50
1000450a:	edafd0ef          	jal	10001be4 <log_printf>
        dev_light_set(EM_DUTY);
1000450e:	5dc00513          	li	a0,1500
        fading = 0;
10004512:	32048a23          	sb	zero,820(s1)
        dev_light_set(EM_DUTY);
10004516:	98cfc0ef          	jal	100006a2 <dev_light_set>
void dev_ls_freeze(uint8_t on) { frozen = on ? 1U : 0U; }
1000451a:	4785                	li	a5,1
1000451c:	70f488a3          	sb	a5,1809(s1)
        recheck_start(state);
    } else if (state == LAMP_OFF || state == LAMP_DAY || (state == LAMP_STANDBY && cfg.standby_pct == 0)) {
        recheck_due = 0;                            /* 꺼져 있으면 실시간 판정이 대신함 */
    }
    fade_task();
    led_task();
10004520:	c5bfb0ef          	jal	1000017a <led_task>
10004524:	200027b7          	lui	a5,0x20002
10004528:	cd478313          	addi	t1,a5,-812 # 20001cd4 <state>
    detect_filt_window(cur, energy, noise_floor);
}

void dev_radar_process(void)
{
    if (pause_req) {
1000452c:	3bc4c783          	lbu	a5,956(s1)
10004530:	6e078e63          	beqz	a5,10004c2c <main+0x1e7e>
        pause_req = 0;
10004534:	3a048e23          	sb	zero,956(s1)
        running = 0;
10004538:	58048223          	sb	zero,1412(s1)
        pause_t = NOW();
1000453c:	7084ac23          	sw	s0,1816(s1)
    if (!running && ELAPSED(pause_t, PAUSE_US)) {
        running = 1;
        timer_enable(TIMER1);
    }

    if (fifo_rd == fifo_wr) return;
10004540:	71c4c703          	lbu	a4,1820(s1)
10004544:	71d4c783          	lbu	a5,1821(s1)
}
#endif

void detect_task(void)
{
    if (settling && ELAPSED(settle_t, MS2US(DETECT_BOOT_SETTLE_MS))) settling = 0;
10004548:	5854c283          	lbu	t0,1413(s1)
1000454c:	7cf70863          	beq	a4,a5,10004d1c <main+0x1f6e>
    {
        int32_t  x = fifo[fifo_rd];
10004550:	71c4c783          	lbu	a5,1820(s1)
        uint32_t y;
        fifo_rd = (uint8_t)((fifo_rd + 1U) % FIFO_NUM);

        y = (uint32_t)biquad(k_bq2, bq2_state, biquad(k_bq1, bq1_state, x));
10004554:	10007437          	lui	s0,0x10007
10004558:	80440413          	addi	s0,s0,-2044 # 10006804 <hold.8>
        int32_t  x = fifo[fifo_rd];
1000455c:	0786                	slli	a5,a5,0x1
1000455e:	97a6                	add	a5,a5,s1
10004560:	7207d603          	lhu	a2,1824(a5)
        fifo_rd = (uint8_t)((fifo_rd + 1U) % FIFO_NUM);
10004564:	71c4c783          	lbu	a5,1820(s1)
        y = (uint32_t)biquad(k_bq2, bq2_state, biquad(k_bq1, bq1_state, x));
10004568:	74048593          	addi	a1,s1,1856
1000456c:	3a440513          	addi	a0,s0,932
        fifo_rd = (uint8_t)((fifo_rd + 1U) % FIFO_NUM);
10004570:	0785                	addi	a5,a5,1
10004572:	8bbd                	andi	a5,a5,15
10004574:	ca16                	sw	t0,20(sp)
10004576:	70f48e23          	sb	a5,1820(s1)
        y = (uint32_t)biquad(k_bq2, bq2_state, biquad(k_bq1, bq1_state, x));
1000457a:	804fc0ef          	jal	1000057e <biquad>
1000457e:	862a                	mv	a2,a0
10004580:	77048593          	addi	a1,s1,1904
10004584:	3e040513          	addi	a0,s0,992
10004588:	ff7fb0ef          	jal	1000057e <biquad>
        sum_y += y;
1000458c:	5804a783          	lw	a5,1408(s1)
        win_acc += (baseline < y) ? y - baseline : baseline - y;
10004590:	57c4a583          	lw	a1,1404(s1)
10004594:	20002737          	lui	a4,0x20002
        sum_y += y;
10004598:	97aa                	add	a5,a5,a0
1000459a:	58f4a023          	sw	a5,1408(s1)
        win_acc += (baseline < y) ? y - baseline : baseline - y;
1000459e:	42d2                	lw	t0,20(sp)
100045a0:	40a586b3          	sub	a3,a1,a0
100045a4:	cd470313          	addi	t1,a4,-812 # 20001cd4 <state>
100045a8:	00a5f463          	bgeu	a1,a0,100045b0 <main+0x1802>
100045ac:	40b506b3          	sub	a3,a0,a1
100045b0:	78048613          	addi	a2,s1,1920
100045b4:	5218                	lw	a4,32(a2)

        if (++win_n >= WINDOW_NUM) window_end();
100045b6:	07f00513          	li	a0,127
        win_acc += (baseline < y) ? y - baseline : baseline - y;
100045ba:	96ba                	add	a3,a3,a4
        if (++win_n >= WINDOW_NUM) window_end();
100045bc:	5258                	lw	a4,36(a2)
        win_acc += (baseline < y) ? y - baseline : baseline - y;
100045be:	d214                	sw	a3,32(a2)
        if (++win_n >= WINDOW_NUM) window_end();
100045c0:	0705                	addi	a4,a4,1
100045c2:	d258                	sw	a4,36(a2)
100045c4:	74e57363          	bgeu	a0,a4,10004d0a <main+0x1f5c>
    baseline = ((sum_y >> 7) + baseline) >> 1;
100045c8:	839d                	srli	a5,a5,0x7
100045ca:	97ae                	add	a5,a5,a1
100045cc:	8385                	srli	a5,a5,0x1
    uint32_t cur = win_acc, e3 = win_e2, energy;
100045ce:	5618                	lw	a4,40(a2)
    energy = win_e3 + win_e2 + win_e1 + cur;        /* 4 창 합 */
100045d0:	564c                	lw	a1,44(a2)
    baseline = ((sum_y >> 7) + baseline) >> 1;
100045d2:	56f4ae23          	sw	a5,1404(s1)
    energy = win_e3 + win_e2 + win_e1 + cur;        /* 4 창 합 */
100045d6:	5a1c                	lw	a5,48(a2)
    if (noise_floor == NF_INIT) {
100045d8:	4642                	lw	a2,16(sp)
    energy = win_e3 + win_e2 + win_e1 + cur;        /* 4 창 합 */
100045da:	97ba                	add	a5,a5,a4
    if (noise_floor == NF_INIT) {
100045dc:	5260                	lw	s0,100(a2)
100045de:	01e85637          	lui	a2,0x1e85
    energy = win_e3 + win_e2 + win_e1 + cur;        /* 4 창 합 */
100045e2:	97ae                	add	a5,a5,a1
    if (noise_floor == NF_INIT) {
100045e4:	80060613          	addi	a2,a2,-2048 # 1e84800 <__ROM_SIZE+0x1e44800>
    energy = win_e3 + win_e2 + win_e1 + cur;        /* 4 창 합 */
100045e8:	97b6                	add	a5,a5,a3
    if (noise_floor == NF_INIT) {
100045ea:	00c41e63          	bne	s0,a2,10004606 <main+0x1858>
        noise_floor = energy + 3000;
100045ee:	6405                	lui	s0,0x1
100045f0:	bb840413          	addi	s0,s0,-1096 # bb8 <__STACK_SIZE+0x7b8>
        if (noise_floor > NF_FIRST_LIMIT) noise_floor = NF_FIRST_CLAMP;
100045f4:	00025637          	lui	a2,0x25
        noise_floor = energy + 3000;
100045f8:	943e                	add	s0,s0,a5
        if (noise_floor > NF_FIRST_LIMIT) noise_floor = NF_FIRST_CLAMP;
100045fa:	9f060613          	addi	a2,a2,-1552 # 249f0 <hal_clock.c.08a0a252+0x8230>
100045fe:	64866e63          	bltu	a2,s0,10004c5a <main+0x1eac>
10004602:	4642                	lw	a2,16(sp)
10004604:	d260                	sw	s0,100(a2)
    win_e3 = e3;
10004606:	78048613          	addi	a2,s1,1920
    win_e2 = win_e1;
1000460a:	d60c                	sw	a1,40(a2)
    if (stab_cnt == 0) {
1000460c:	5a4c                	lw	a1,52(a2)
    win_e3 = e3;
1000460e:	da18                	sw	a4,48(a2)
    win_e1 = cur;
10004610:	d654                	sw	a3,44(a2)
    win_n = 0;
10004612:	7a04a223          	sw	zero,1956(s1)
    sum_y = 0;
10004616:	5804a023          	sw	zero,1408(s1)
    win_acc = 0;
1000461a:	7a04a023          	sw	zero,1952(s1)
    if (stab_cnt == 0) {
1000461e:	e591                	bnez	a1,1000462a <main+0x187c>
        stab_tol = 1;
10004620:	4705                	li	a4,1
10004622:	7ae4ac23          	sw	a4,1976(s1)
        stab_ref = energy;
10004626:	7af4ae23          	sw	a5,1980(s1)
    if (!(stab_ref < energy + stab_tol && energy < stab_tol + stab_ref)) {
1000462a:	7b832703          	lw	a4,1976(t1)
1000462e:	7bc32603          	lw	a2,1980(t1)
10004632:	00e78533          	add	a0,a5,a4
10004636:	00a67563          	bgeu	a2,a0,10004640 <main+0x1892>
1000463a:	9732                	add	a4,a4,a2
1000463c:	62e7e363          	bltu	a5,a4,10004c62 <main+0x1eb4>
    stab_cnt = 0;
10004640:	7a032a23          	sw	zero,1972(t1)
    stab_sum = 0;
10004644:	7c032023          	sw	zero,1984(t1)
    if (settling) return;
10004648:	6c029c63          	bnez	t0,10004d20 <main+0x1f72>
    win_thr = (noise_floor + (VERIFY_FILT_X16 >= 16 ? cfg.sens : (cfg.sens >> 4) * VERIFY_FILT_X16)) / 4U;
1000464c:	02032703          	lw	a4,32(t1)
10004650:	4629                	li	a2,10
10004652:	8311                	srli	a4,a4,0x4
10004654:	02c70733          	mul	a4,a4,a2
10004658:	9722                	add	a4,a4,s0
1000465a:	8309                	srli	a4,a4,0x2
1000465c:	7ce32223          	sw	a4,1988(t1)
    if (window_energy > win_thr) filt_mark();
10004660:	00d77a63          	bgeu	a4,a3,10004674 <main+0x18c6>
10004664:	c83e                	sw	a5,16(sp)
10004666:	df7fb0ef          	jal	1000045c <filt_mark>
1000466a:	200027b7          	lui	a5,0x20002
1000466e:	cd478313          	addi	t1,a5,-812 # 20001cd4 <state>
10004672:	47c2                	lw	a5,16(sp)
    diag_thr = noise_floor + cfg.sens;
10004674:	02032703          	lw	a4,32(t1)
    diag_energy = energy4;
10004678:	48030693          	addi	a3,t1,1152
1000467c:	d2fc                	sw	a5,100(a3)
    diag_thr = noise_floor + cfg.sens;
1000467e:	9722                	add	a4,a4,s0
10004680:	d6b8                	sw	a4,104(a3)
    diag_floor = noise_floor;
10004682:	78030693          	addi	a3,t1,1920
10004686:	c6a0                	sw	s0,72(a3)
    if (energy4 > diag_max) diag_max = energy4;
10004688:	46f4                	lw	a3,76(a3)
1000468a:	00f6f463          	bgeu	a3,a5,10004692 <main+0x18e4>
1000468e:	7cf32623          	sw	a5,1996(t1)
    if (!(noise_floor + cfg.sens < energy4)) return;       /* V1.2 판정 */
10004692:	00f77863          	bgeu	a4,a5,100046a2 <main+0x18f4>
    filt_mark();
10004696:	dc7fb0ef          	jal	1000045c <filt_mark>
    else if (source_is(SRC_AND)) {
1000469a:	200027b7          	lui	a5,0x20002
1000469e:	cd478313          	addi	t1,a5,-812 # 20001cd4 <state>
    if (filt_hit && ELAPSED(filt_hit_t, FILT_KEEP_US)) filt_hit = 0;
100046a2:	2fc4c783          	lbu	a5,764(s1)
100046a6:	cf89                	beqz	a5,100046c0 <main+0x1912>
100046a8:	3004a783          	lw	a5,768(s1)
100046ac:	44d8                	lw	a4,12(s1)
100046ae:	8f1d                	sub	a4,a4,a5
100046b0:	000f47b7          	lui	a5,0xf4
100046b4:	23f78793          	addi	a5,a5,575 # f423f <__ROM_SIZE+0xb423f>
100046b8:	00e7f463          	bgeu	a5,a4,100046c0 <main+0x1912>
100046bc:	2e048e23          	sb	zero,764(s1)
    if (cfg.sens == sens_applied) return;
100046c0:	5088                	lw	a0,32(s1)
100046c2:	5884a783          	lw	a5,1416(s1)
100046c6:	06f50663          	beq	a0,a5,10004732 <main+0x1984>
    if (retry_pending && !ELAPSED(retry_t, 5000000U)) return;
100046ca:	7d04c783          	lbu	a5,2000(s1)
100046ce:	cb99                	beqz	a5,100046e4 <main+0x1936>
100046d0:	7d44a783          	lw	a5,2004(s1)
100046d4:	44d8                	lw	a4,12(s1)
100046d6:	8f1d                	sub	a4,a4,a5
100046d8:	004c57b7          	lui	a5,0x4c5
100046dc:	b3f78793          	addi	a5,a5,-1217 # 4c4b3f <__ROM_SIZE+0x484b3f>
100046e0:	04e7f963          	bgeu	a5,a4,10004732 <main+0x1984>
100046e4:	400007b7          	lui	a5,0x40000
100046e8:	5721                	li	a4,-24
100046ea:	10e78023          	sb	a4,256(a5) # 40000100 <__StackTop+0x1fffc100>
    fail = at10_set_threshold(cfg.sens);
100046ee:	c04fe0ef          	jal	10002af2 <at10_set_threshold>
100046f2:	c82a                	sw	a0,16(sp)
    at10_soft_reset();
100046f4:	c4efe0ef          	jal	10002b42 <at10_soft_reset>
    hal_clock_time_run();
100046f8:	b36fc0ef          	jal	10000a2e <hal_clock_time_run>
100046fc:	44dc                	lw	a5,12(s1)
    if (fail) {
100046fe:	45c2                	lw	a1,16(sp)
    ignore = 1;
10004700:	4705                	li	a4,1
    if (fail) {
10004702:	200026b7          	lui	a3,0x20002
    ignore = 1;
10004706:	58e48623          	sb	a4,1420(s1)
    ignore_t = NOW();
1000470a:	58f4a823          	sw	a5,1424(s1)
    if (fail) {
1000470e:	cd468313          	addi	t1,a3,-812 # 20001cd4 <state>
10004712:	60058a63          	beqz	a1,10004d26 <main+0x1f78>
        log_printf("AT10 thr fail:%x\n", fail);
10004716:	10007537          	lui	a0,0x10007
1000471a:	30850513          	addi	a0,a0,776 # 10007308 <sens.7+0x6e8>
        retry_t = NOW();
1000471e:	7cf4aa23          	sw	a5,2004(s1)
        retry_pending = 1;
10004722:	7ce48823          	sb	a4,2000(s1)
        log_printf("AT10 thr fail:%x\n", fail);
10004726:	cbefd0ef          	jal	10001be4 <log_printf>
1000472a:	200027b7          	lui	a5,0x20002
1000472e:	cd478313          	addi	t1,a5,-812 # 20001cd4 <state>
	uint32_t read_gpio_val = GPIO_INOUT->GPIO_I;
10004732:	400107b7          	lui	a5,0x40010
10004736:	5398                	lw	a4,32(a5)

    sens_task();

    raw = gpio_read_bits(1UL << AT10_OUT_GPIO) ? 1 : 0;
    if (!AT10_ACTIVE_HIGH) raw ^= 1;
    if (ignore) {
10004738:	58c4c783          	lbu	a5,1420(s1)
1000473c:	44c0                	lw	s0,12(s1)
1000473e:	cf91                	beqz	a5,1000475a <main+0x19ac>
        if (ELAPSED(ignore_t, MS2US(AT10_IGNORE_AFTER_RESET_MS))) ignore = 0;
10004740:	5904a603          	lw	a2,1424(s1)
10004744:	000926b7          	lui	a3,0x92
10004748:	7bf68693          	addi	a3,a3,1983 # 927bf <__ROM_SIZE+0x527bf>
1000474c:	40c40633          	sub	a2,s0,a2
        else raw = 0;                                   /* 리셋 직후 자체검사 High 무시 */
10004750:	4781                	li	a5,0
        if (ELAPSED(ignore_t, MS2US(AT10_IGNORE_AFTER_RESET_MS))) ignore = 0;
10004752:	00c6f763          	bgeu	a3,a2,10004760 <main+0x19b2>
10004756:	58048623          	sb	zero,1420(s1)
	if(gpio_bits&read_gpio_val)
1000475a:	01275793          	srli	a5,a4,0x12
1000475e:	8b85                	andi	a5,a5,1
    }

    if (raw != raw_prev) {
10004760:	7d84c703          	lbu	a4,2008(s1)
10004764:	5cf70763          	beq	a4,a5,10004d32 <main+0x1f84>
        raw_prev = raw;
10004768:	7cf48c23          	sb	a5,2008(s1)
        raw_t = NOW();
        edge_seen = 1;
#if (DIAG_LOG)
        diag_edges++;
1000476c:	7e04a783          	lw	a5,2016(s1)
        raw_t = NOW();
10004770:	7c84ae23          	sw	s0,2012(s1)
        diag_edges++;
10004774:	0785                	addi	a5,a5,1 # 40010001 <__StackTop+0x2000c001>
10004776:	7ef4a023          	sw	a5,2016(s1)
#endif
    } else if (raw != at10_active && ELAPSED(raw_t, MS2US(AT10_DEB_MS))) {
        at10_active = raw;
    }
    if (at10_active) {
1000477a:	7e434483          	lbu	s1,2020(t1)
1000477e:	5c048a63          	beqz	s1,10004d52 <main+0x1fa4>
        hi_valid = 1;
10004782:	4785                	li	a5,1
10004784:	7ef302a3          	sb	a5,2021(t1)
        last_hi = NOW();
10004788:	7e832423          	sw	s0,2024(t1)
void lamp_led_motion(void) { det_flag = 1; det_t = NOW(); }
1000478c:	02f30e23          	sb	a5,60(t1)
10004790:	04832023          	sw	s0,64(t1)
    } else if (hi_valid && ELAPSED(last_hi, FILT_KEEP_US)) {
        hi_valid = 0;
    }

#if (DIAG_LOG)
    if (at10_active != diag_at10_prev) {
10004794:	7ec34783          	lbu	a5,2028(t1)
10004798:	02978363          	beq	a5,s1,100047be <main+0x1a10>
        diag_at10_prev = at10_active;
        log_printf("[%d] AT10 OUT=%d\n", NOW() / 1000U, at10_active);
1000479c:	3e800593          	li	a1,1000
100047a0:	02b455b3          	divu	a1,s0,a1
100047a4:	10007537          	lui	a0,0x10007
100047a8:	8626                	mv	a2,s1
100047aa:	31c50513          	addi	a0,a0,796 # 1000731c <sens.7+0x6fc>
        diag_at10_prev = at10_active;
100047ae:	7e930623          	sb	s1,2028(t1)
        log_printf("[%d] AT10 OUT=%d\n", NOW() / 1000U, at10_active);
100047b2:	c32fd0ef          	jal	10001be4 <log_printf>
100047b6:	200027b7          	lui	a5,0x20002
100047ba:	cd478313          	addi	t1,a5,-812 # 20001cd4 <state>
    }
    if (ELAPSED(diag_t, 2000000U)) {        /* 2 s 마다 : max = 그 사이 최대 에너지, edges = AT10 변화 누적 */
100047be:	59432703          	lw	a4,1428(t1)
100047c2:	001e87b7          	lui	a5,0x1e8
100047c6:	47f78793          	addi	a5,a5,1151 # 1e847f <__ROM_SIZE+0x1a847f>
100047ca:	40e40733          	sub	a4,s0,a4
100047ce:	06e7f463          	bgeu	a5,a4,10004836 <main+0x1a88>
        diag_t = NOW();
        log_printf("[%d] ST max:%d floor:%d sens:%d edges:%d fb:%d", NOW() / 1000U, diag_max,
100047d2:	3e800593          	li	a1,1000
100047d6:	02b455b3          	divu	a1,s0,a1
        diag_t = NOW();
100047da:	58832a23          	sw	s0,1428(t1)
        log_printf("[%d] ST max:%d floor:%d sens:%d edges:%d fb:%d", NOW() / 1000U, diag_max,
100047de:	78030613          	addi	a2,t1,1920
100047e2:	c002                	sw	zero,0(sp)
100047e4:	02032703          	lw	a4,32(t1)
100047e8:	4634                	lw	a3,72(a2)
100047ea:	523c                	lw	a5,96(a2)
100047ec:	4670                	lw	a2,76(a2)
100047ee:	10007537          	lui	a0,0x10007
100047f2:	33050513          	addi	a0,a0,816 # 10007330 <sens.7+0x710>
100047f6:	beefd0ef          	jal	10001be4 <log_printf>
                   diag_floor, cfg.sens, diag_edges, fallback);
        /* at10 = 임계 레지스터, lux = 광센서 mV, th = 조도 기준 mV (lux < th 이면 주간) */
        log_printf(" at10:%d lux:%d th:%d\n", at10_threshold_reg(cfg.sens), dev_ls_mv(), cfg.lux_mv);
100047fa:	200027b7          	lui	a5,0x20002
100047fe:	cd478313          	addi	t1,a5,-812 # 20001cd4 <state>
10004802:	02032503          	lw	a0,32(t1)
10004806:	e23fb0ef          	jal	10000628 <at10_threshold_reg>
uint32_t dev_ls_mv(void) { return avg; }
1000480a:	200027b7          	lui	a5,0x20002
1000480e:	cd478313          	addi	t1,a5,-812 # 20001cd4 <state>
10004812:	48030793          	addi	a5,t1,1152
10004816:	4f90                	lw	a2,24(a5)
10004818:	02c35683          	lhu	a3,44(t1)
1000481c:	85aa                	mv	a1,a0
1000481e:	10007537          	lui	a0,0x10007
10004822:	36050513          	addi	a0,a0,864 # 10007360 <sens.7+0x740>
10004826:	bbefd0ef          	jal	10001be4 <log_printf>
        diag_max = 0;
1000482a:	200027b7          	lui	a5,0x20002
1000482e:	cd478313          	addi	t1,a5,-812 # 20001cd4 <state>
10004832:	7c032623          	sw	zero,1996(t1)
    if (!at10_active) {
10004836:	52049f63          	bnez	s1,10004d74 <main+0x1fc6>
        v_state = V_IDLE;
1000483a:	7e0306a3          	sb	zero,2029(t1)
1000483e:	400007b7          	lui	a5,0x40000
10004842:	5721                	li	a4,-24
10004844:	10e78023          	sb	a4,256(a5) # 40000100 <__StackTop+0x1fffc100>
}
10004848:	e8ffe06f          	j	100036d6 <main+0x928>
        log_printf("[%d] EM off : auto\n", NOW() / 1000U);
1000484c:	10007537          	lui	a0,0x10007
10004850:	2a050513          	addi	a0,a0,672 # 100072a0 <sens.7+0x680>
10004854:	b90fd0ef          	jal	10001be4 <log_printf>
        cur_duty = tgt_duty = EM_DUTY;          /* 50 % 에서 새 상태로 페이드 */
10004858:	5dc00793          	li	a5,1500
1000485c:	32f4ac23          	sw	a5,824(s1)
10004860:	32f4ae23          	sw	a5,828(s1)
        recheck_due = 1;                        /* EM 빛 때문에 조도를 새로 잼 */
10004864:	4785                	li	a5,1
10004866:	3ef48aa3          	sb	a5,1013(s1)
        lamp_seq_abort();
1000486a:	8c3fb0ef          	jal	1000012c <lamp_seq_abort>
        lamp_apply_mode();                      /* 대기(또는 수동·OFF)부터 다시 판정 */
1000486e:	f90fc0ef          	jal	10000ffe <lamp_apply_mode>
    if (blank && ELAPSED(blank_t0, BLANK_US)) blank = 0;
10004872:	0104c783          	lbu	a5,16(s1)
10004876:	cf81                	beqz	a5,1000488e <main+0x1ae0>
10004878:	48d8                	lw	a4,20(s1)
1000487a:	001e87b7          	lui	a5,0x1e8
1000487e:	47f78793          	addi	a5,a5,1151 # 1e847f <__ROM_SIZE+0x1a847f>
10004882:	40e40733          	sub	a4,s0,a4
10004886:	00e7f463          	bgeu	a5,a4,1000488e <main+0x1ae0>
1000488a:	00048823          	sb	zero,16(s1)
    if (cfg.lux_mv != lux_seen) {
1000488e:	02c4d683          	lhu	a3,44(s1)
10004892:	7124d783          	lhu	a5,1810(s1)
10004896:	00d78863          	beq	a5,a3,100048a6 <main+0x1af8>
        lux_seen = cfg.lux_mv;
1000489a:	70d49923          	sh	a3,1810(s1)
        if (lux_seen != 0) recheck_due = 1;
1000489e:	c681                	beqz	a3,100048a6 <main+0x1af8>
100048a0:	4785                	li	a5,1
100048a2:	3ef48aa3          	sb	a5,1013(s1)
100048a6:	ca36                	sw	a3,20(sp)
    lit = lit_now();
100048a8:	959fb0ef          	jal	10000200 <lit_now>
    if (!lit) {
100048ac:	200027b7          	lui	a5,0x20002
100048b0:	46d2                	lw	a3,20(sp)
100048b2:	cd478313          	addi	t1,a5,-812 # 20001cd4 <state>
100048b6:	c915                	beqz	a0,100048ea <main+0x1b3c>
100048b8:	7144a783          	lw	a5,1812(s1)
100048bc:	4cc4a703          	lw	a4,1228(s1)
        while (ELAPSED(lit_tick, 1000000U)) {
100048c0:	000f4637          	lui	a2,0xf4
100048c4:	23f60393          	addi	t2,a2,575 # f423f <__ROM_SIZE+0xb423f>
    if (!lit) {
100048c8:	4581                	li	a1,0
            lit_tick += 1000000U;
100048ca:	24060613          	addi	a2,a2,576
        while (ELAPSED(lit_tick, 1000000U)) {
100048ce:	40f40533          	sub	a0,s0,a5
100048d2:	00170293          	addi	t0,a4,1
100048d6:	02a3ef63          	bltu	t2,a0,10004914 <main+0x1b66>
100048da:	c589                	beqz	a1,100048e4 <main+0x1b36>
100048dc:	4ce32623          	sw	a4,1228(t1)
100048e0:	70f32a23          	sw	a5,1812(t1)
    dev_ls_freeze(cfg.lux_mv != 0 &&
100048e4:	ca81                	beqz	a3,100048f4 <main+0x1b46>
void dev_ls_freeze(uint8_t on) { frozen = on ? 1U : 0U; }
100048e6:	4785                	li	a5,1
100048e8:	a039                	j	100048f6 <main+0x1b48>
        lit_s = 0;
100048ea:	4c04a623          	sw	zero,1228(s1)
        lit_tick = NOW();
100048ee:	7084aa23          	sw	s0,1812(s1)
    dev_ls_freeze(cfg.lux_mv != 0 &&
100048f2:	e68d                	bnez	a3,1000491c <main+0x1b6e>
100048f4:	4781                	li	a5,0
100048f6:	70f488a3          	sb	a5,1809(s1)
    switch (state) {
100048fa:	409c                	lw	a5,0(s1)
100048fc:	4711                	li	a4,4
100048fe:	17f9                	addi	a5,a5,-2
10004900:	0af76363          	bltu	a4,a5,100049a6 <main+0x1bf8>
10004904:	10006737          	lui	a4,0x10006
10004908:	078a                	slli	a5,a5,0x2
1000490a:	7f070713          	addi	a4,a4,2032 # 100067f0 <memcmp+0x15e>
1000490e:	97ba                	add	a5,a5,a4
10004910:	439c                	lw	a5,0(a5)
10004912:	8782                	jr	a5
            lit_tick += 1000000U;
10004914:	97b2                	add	a5,a5,a2
10004916:	8716                	mv	a4,t0
10004918:	4585                	li	a1,1
1000491a:	bf55                	j	100048ce <main+0x1b20>
                  (lit || state == LAMP_MANUAL || state == LAMP_RECHECK || state == LAMP_SEQ || blank || fading));
1000491c:	409c                	lw	a5,0(s1)
1000491e:	4705                	li	a4,1
10004920:	fce783e3          	beq	a5,a4,100048e6 <main+0x1b38>
10004924:	17f1                	addi	a5,a5,-4
10004926:	fcf770e3          	bgeu	a4,a5,100048e6 <main+0x1b38>
1000492a:	0104c783          	lbu	a5,16(s1)
1000492e:	3344c703          	lbu	a4,820(s1)
10004932:	8fd9                	or	a5,a5,a4
10004934:	00f037b3          	snez	a5,a5
10004938:	bf7d                	j	100048f6 <main+0x1b48>
        if (seq_kind != SEQ_NONE) seq_task();
1000493a:	5c90                	lw	a2,56(s1)
1000493c:	c62d                	beqz	a2,100049a6 <main+0x1bf8>
    if (seq_kind == SEQ_BOOT) { *len = sizeof(k_boot) / sizeof(k_boot[0]); return k_boot; }
1000493e:	100077b7          	lui	a5,0x10007
10004942:	4705                	li	a4,1
10004944:	80478793          	addi	a5,a5,-2044 # 10006804 <hold.8>
10004948:	0ee61c63          	bne	a2,a4,10004a40 <main+0x1c92>
1000494c:	4511                	li	a0,4
1000494e:	22c78793          	addi	a5,a5,556
    if (!ELAPSED(seq_t, MS2US(tab[seq_step].ms))) return;
10004952:	3f032583          	lw	a1,1008(t1)
10004956:	3f434703          	lbu	a4,1012(t1)
1000495a:	4399                	li	t2,6
1000495c:	40b405b3          	sub	a1,s0,a1
10004960:	ca2e                	sw	a1,20(sp)
10004962:	027705b3          	mul	a1,a4,t2
10004966:	3e800293          	li	t0,1000
1000496a:	95be                	add	a1,a1,a5
1000496c:	0025d583          	lhu	a1,2(a1)
10004970:	025585b3          	mul	a1,a1,t0
10004974:	42d2                	lw	t0,20(sp)
10004976:	02b2e863          	bltu	t0,a1,100049a6 <main+0x1bf8>
    if (++seq_step >= len) {
1000497a:	0705                	addi	a4,a4,1
1000497c:	0ff77713          	zext.b	a4,a4
10004980:	3ee30a23          	sb	a4,1012(t1)
10004984:	0ca76563          	bltu	a4,a0,10004a4e <main+0x1ca0>
        boot_done = 1;
10004988:	4785                	li	a5,1
        seq_kind = SEQ_NONE;
1000498a:	02032c23          	sw	zero,56(t1)
        boot_done = 1;
1000498e:	00f30c23          	sb	a5,24(t1)
        if (was_boot && cfg.mode == MODE_SENSOR && cfg.lux_mv != 0) recheck_start(LAMP_STANDBY);
10004992:	0af61b63          	bne	a2,a5,10004a48 <main+0x1c9a>
10004996:	01c34783          	lbu	a5,28(t1)
1000499a:	0ac79763          	bne	a5,a2,10004a48 <main+0x1c9a>
1000499e:	c6cd                	beqz	a3,10004a48 <main+0x1c9a>
100049a0:	450d                	li	a0,3
100049a2:	cacfd0ef          	jal	10001e4e <recheck_start>
    if (lit_now() && cfg.lux_mv != 0 && (lit_s >= LUX_RECHECK_S || recheck_due)) {
100049a6:	85bfb0ef          	jal	10000200 <lit_now>
100049aa:	200027b7          	lui	a5,0x20002
100049ae:	cd478313          	addi	t1,a5,-812 # 20001cd4 <state>
100049b2:	24050463          	beqz	a0,10004bfa <main+0x1e4c>
100049b6:	02c4d783          	lhu	a5,44(s1)
100049ba:	24078063          	beqz	a5,10004bfa <main+0x1e4c>
100049be:	4cc4a703          	lw	a4,1228(s1)
100049c2:	70700793          	li	a5,1799
100049c6:	00e7e663          	bltu	a5,a4,100049d2 <main+0x1c24>
100049ca:	3f54c783          	lbu	a5,1013(s1)
100049ce:	22078663          	beqz	a5,10004bfa <main+0x1e4c>
        recheck_start(state);
100049d2:	00032503          	lw	a0,0(t1)
100049d6:	c78fd0ef          	jal	10001e4e <recheck_start>
100049da:	200027b7          	lui	a5,0x20002
100049de:	cd478313          	addi	t1,a5,-812 # 20001cd4 <state>
    if (!fading || !ELAPSED(fade_t, FADE_TICK_US)) return;
100049e2:	3344c783          	lbu	a5,820(s1)
100049e6:	b2078de3          	beqz	a5,10004520 <main+0x1772>
100049ea:	3404a703          	lw	a4,832(s1)
100049ee:	6789                	lui	a5,0x2
100049f0:	70f78793          	addi	a5,a5,1807 # 270f <__STACK_SIZE+0x230f>
100049f4:	40e40733          	sub	a4,s0,a4
100049f8:	b2e7f4e3          	bgeu	a5,a4,10004520 <main+0x1772>
    if (cur_duty < tgt_duty)
100049fc:	33c4a683          	lw	a3,828(s1)
10004a00:	3384a783          	lw	a5,824(s1)
    fade_t = NOW();
10004a04:	3484a023          	sw	s0,832(s1)
    if (cur_duty < tgt_duty)
10004a08:	20f6f863          	bgeu	a3,a5,10004c18 <main+0x1e6a>
        cur_duty = (tgt_duty - cur_duty > FADE_UP_STEP) ? cur_duty + FADE_UP_STEP : tgt_duty;
10004a0c:	40d78733          	sub	a4,a5,a3
10004a10:	03c00613          	li	a2,60
10004a14:	853e                	mv	a0,a5
10004a16:	00e67463          	bgeu	a2,a4,10004a1e <main+0x1c70>
10004a1a:	00c68533          	add	a0,a3,a2
10004a1e:	32a32e23          	sw	a0,828(t1)
10004a22:	cc3e                	sw	a5,24(sp)
    dev_light_set(em_on ? EM_DUTY : d);
10004a24:	ca2a                	sw	a0,20(sp)
10004a26:	c7dfb0ef          	jal	100006a2 <dev_light_set>
    if (cur_duty == tgt_duty) fading = 0;
10004a2a:	200027b7          	lui	a5,0x20002
10004a2e:	cd478313          	addi	t1,a5,-812 # 20001cd4 <state>
10004a32:	4552                	lw	a0,20(sp)
10004a34:	47e2                	lw	a5,24(sp)
10004a36:	aef515e3          	bne	a0,a5,10004520 <main+0x1772>
10004a3a:	32030a23          	sb	zero,820(t1)
10004a3e:	b4cd                	j	10004520 <main+0x1772>
    *len = sizeof(k_ack) / sizeof(k_ack[0]);
10004a40:	4515                	li	a0,5
    return k_ack;
10004a42:	24478793          	addi	a5,a5,580
10004a46:	b731                	j	10004952 <main+0x1ba4>
        else                                                         lamp_apply_mode();
10004a48:	db6fc0ef          	jal	10000ffe <lamp_apply_mode>
10004a4c:	bfa9                	j	100049a6 <main+0x1bf8>
    seq_apply(&tab[seq_step]);
10004a4e:	02770733          	mul	a4,a4,t2
10004a52:	97ba                	add	a5,a5,a4
10004a54:	0047c583          	lbu	a1,4(a5)
10004a58:	0007d503          	lhu	a0,0(a5)
10004a5c:	caefc0ef          	jal	10000f0a <seq_apply.isra.0>
10004a60:	b799                	j	100049a6 <main+0x1bf8>
        if (ELAPSED(state_t0, MS2US(cfg.hold_ms)))
10004a62:	50dc                	lw	a5,36(s1)
10004a64:	3e800693          	li	a3,1000
10004a68:	4498                	lw	a4,8(s1)
10004a6a:	02d787b3          	mul	a5,a5,a3
10004a6e:	40e40733          	sub	a4,s0,a4
10004a72:	f2f76ae3          	bltu	a4,a5,100049a6 <main+0x1bf8>
            go_standby_after_motion();
10004a76:	d34fc0ef          	jal	10000faa <go_standby_after_motion>
10004a7a:	b735                	j	100049a6 <main+0x1bf8>
        if (ELAPSED(state_t0, MS2US(LUX_RECHECK_OFF_MS)) &&
10004a7c:	449c                	lw	a5,8(s1)
10004a7e:	000f4737          	lui	a4,0xf4
10004a82:	23f70713          	addi	a4,a4,575 # f423f <__ROM_SIZE+0xb423f>
10004a86:	40f407b3          	sub	a5,s0,a5
10004a8a:	f0f77ee3          	bgeu	a4,a5,100049a6 <main+0x1bf8>
}

uint8_t dev_ls_fresh_done(void) { return fresh_done; }
10004a8e:	0054c703          	lbu	a4,5(s1)
10004a92:	e719                	bnez	a4,10004aa0 <main+0x1cf2>
            (dev_ls_fresh_done() || ELAPSED(state_t0, MS2US(LUX_RECHECK_OFF_MS * 2U))))
10004a94:	001e8737          	lui	a4,0x1e8
10004a98:	47f70713          	addi	a4,a4,1151 # 1e847f <__ROM_SIZE+0x1a847f>
10004a9c:	f0f775e3          	bgeu	a4,a5,100049a6 <main+0x1bf8>
10004aa0:	00534703          	lbu	a4,5(t1)
    uint8_t bright = measured && dev_ls_status() == LIGHT_SENSOR_BRIGHT;
10004aa4:	4281                	li	t0,0
10004aa6:	0ff77793          	zext.b	a5,a4
10004aaa:	c711                	beqz	a4,10004ab6 <main+0x1d08>
ls_status_t dev_ls_status(void) { return status; }
10004aac:	03432283          	lw	t0,52(t1)
10004ab0:	12fd                	addi	t0,t0,-1
10004ab2:	0012b293          	seqz	t0,t0
uint32_t dev_ls_mv(void) { return avg; }
10004ab6:	49832603          	lw	a2,1176(t1)
    log_printf("[%d] LUX recheck: lux:%d th:%d -> %s%s\n", NOW() / 1000U, dev_ls_mv(), cfg.lux_mv,
10004aba:	3e800593          	li	a1,1000
10004abe:	02b455b3          	divu	a1,s0,a1
10004ac2:	04029e63          	bnez	t0,10004b1e <main+0x1d70>
               bright ? "BRIGHT day 0%" : (rc_prev == LAMP_ON ? "DARK on" : "DARK standby"),
10004ac6:	4d032503          	lw	a0,1232(t1)
10004aca:	4709                	li	a4,2
10004acc:	04e51e63          	bne	a0,a4,10004b28 <main+0x1d7a>
10004ad0:	10007737          	lui	a4,0x10007
10004ad4:	f3470713          	addi	a4,a4,-204 # 10006f34 <sens.7+0x314>
    log_printf("[%d] LUX recheck: lux:%d th:%d -> %s%s\n", NOW() / 1000U, dev_ls_mv(), cfg.lux_mv,
10004ad8:	cfa9                	beqz	a5,10004b32 <main+0x1d84>
10004ada:	100077b7          	lui	a5,0x10007
10004ade:	e1478793          	addi	a5,a5,-492 # 10006e14 <sens.7+0x1f4>
10004ae2:	10007537          	lui	a0,0x10007
10004ae6:	2b450513          	addi	a0,a0,692 # 100072b4 <sens.7+0x694>
10004aea:	ca16                	sw	t0,20(sp)
10004aec:	8f8fd0ef          	jal	10001be4 <log_printf>
    if (bright) {
10004af0:	42d2                	lw	t0,20(sp)
10004af2:	200007b7          	lui	a5,0x20000
10004af6:	20002737          	lui	a4,0x20002
10004afa:	0c078793          	addi	a5,a5,192 # 200000c0 <floor_hold>
10004afe:	cd470313          	addi	t1,a4,-812 # 20001cd4 <state>
10004b02:	02028d63          	beqz	t0,10004b3c <main+0x1d8e>
void dev_radar_floor_speed(uint32_t n) { floor_hold = n; }
10004b06:	02000713          	li	a4,32
    if (now) duty_now(0);
10004b0a:	4501                	li	a0,0
10004b0c:	c398                	sw	a4,0(a5)
10004b0e:	bfffb0ef          	jal	1000070c <duty_now>
    set_state(LAMP_DAY);
10004b12:	4519                	li	a0,6
            set_state(LAMP_STANDBY);
10004b14:	da0fb0ef          	jal	100000b4 <set_state>
            blank_start();
10004b18:	dc0fb0ef          	jal	100000d8 <blank_start>
10004b1c:	b569                	j	100049a6 <main+0x1bf8>
    log_printf("[%d] LUX recheck: lux:%d th:%d -> %s%s\n", NOW() / 1000U, dev_ls_mv(), cfg.lux_mv,
10004b1e:	10007737          	lui	a4,0x10007
10004b22:	f2470713          	addi	a4,a4,-220 # 10006f24 <sens.7+0x304>
10004b26:	bf4d                	j	10004ad8 <main+0x1d2a>
               bright ? "BRIGHT day 0%" : (rc_prev == LAMP_ON ? "DARK on" : "DARK standby"),
10004b28:	10007737          	lui	a4,0x10007
10004b2c:	f3c70713          	addi	a4,a4,-196 # 10006f3c <sens.7+0x31c>
10004b30:	b765                	j	10004ad8 <main+0x1d2a>
    log_printf("[%d] LUX recheck: lux:%d th:%d -> %s%s\n", NOW() / 1000U, dev_ls_mv(), cfg.lux_mv,
10004b32:	100077b7          	lui	a5,0x10007
10004b36:	f4c78793          	addi	a5,a5,-180 # 10006f4c <sens.7+0x32c>
10004b3a:	b765                	j	10004ae2 <main+0x1d34>
    if (rc_prev == LAMP_ON) {
10004b3c:	4d032683          	lw	a3,1232(t1)
10004b40:	4709                	li	a4,2
10004b42:	02e69163          	bne	a3,a4,10004b64 <main+0x1db6>
10004b46:	4721                	li	a4,8
10004b48:	c398                	sw	a4,0(a5)
        duty_now(lit_duty(cfg.on_pct));
10004b4a:	01e34783          	lbu	a5,30(t1)
static uint32_t lit_duty(uint8_t pct) { return pct ? (uint32_t)pct * (LIGHT_FULL / 100U) - 1U : 0U; }
10004b4e:	4501                	li	a0,0
10004b50:	c791                	beqz	a5,10004b5c <main+0x1dae>
10004b52:	4779                	li	a4,30
10004b54:	02e787b3          	mul	a5,a5,a4
10004b58:	fff78513          	addi	a0,a5,-1
        duty_now(lit_duty(cfg.on_pct));
10004b5c:	bb1fb0ef          	jal	1000070c <duty_now>
        set_state(LAMP_ON);
10004b60:	4509                	li	a0,2
10004b62:	bf4d                	j	10004b14 <main+0x1d66>
static uint32_t standby_duty(void)    { return (uint32_t)cfg.standby_pct * (LIGHT_FULL / 100U); }
10004b64:	01f34503          	lbu	a0,31(t1)
10004b68:	02000713          	li	a4,32
10004b6c:	c398                	sw	a4,0(a5)
        duty_now(standby_duty());
10004b6e:	47f9                	li	a5,30
10004b70:	02f50533          	mul	a0,a0,a5
10004b74:	b99fb0ef          	jal	1000070c <duty_now>
            set_state(LAMP_STANDBY);
10004b78:	450d                	li	a0,3
10004b7a:	bf69                	j	10004b14 <main+0x1d66>
        if (cfg.standby_ms != STANDBY_FOREVER && ELAPSED(state_t0, MS2US(cfg.standby_ms))) {
10004b7c:	549c                	lw	a5,40(s1)
10004b7e:	577d                	li	a4,-1
10004b80:	e2e783e3          	beq	a5,a4,100049a6 <main+0x1bf8>
10004b84:	3e800693          	li	a3,1000
10004b88:	02d787b3          	mul	a5,a5,a3
10004b8c:	4498                	lw	a4,8(s1)
10004b8e:	40e40733          	sub	a4,s0,a4
10004b92:	e0f76ae3          	bltu	a4,a5,100049a6 <main+0x1bf8>
10004b96:	4742                	lw	a4,16(sp)
10004b98:	02000793          	li	a5,32
10004b9c:	c31c                	sw	a5,0(a4)
            go_off();
10004b9e:	c13fb0ef          	jal	100007b0 <go_off>
10004ba2:	b511                	j	100049a6 <main+0x1bf8>
        if (cfg.lux_mv == 0 || cfg.mode != MODE_SENSOR) {
10004ba4:	ea0682e3          	beqz	a3,10004a48 <main+0x1c9a>
10004ba8:	01c34703          	lbu	a4,28(t1)
10004bac:	4785                	li	a5,1
10004bae:	e8f71de3          	bne	a4,a5,10004a48 <main+0x1c9a>
        } else if (!blank && dev_ls_status() == LIGHT_SENSOR_DARK) {
10004bb2:	01034783          	lbu	a5,16(t1)
10004bb6:	de0798e3          	bnez	a5,100049a6 <main+0x1bf8>
ls_status_t dev_ls_status(void) { return status; }
10004bba:	03432783          	lw	a5,52(t1)
10004bbe:	de0794e3          	bnez	a5,100049a6 <main+0x1bf8>
            log_printf("[%d] LUX night: lux:%d th:%d -> standby\n", NOW() / 1000U, dev_ls_mv(), cfg.lux_mv);
10004bc2:	3e800593          	li	a1,1000
10004bc6:	02b455b3          	divu	a1,s0,a1
uint32_t dev_ls_mv(void) { return avg; }
10004bca:	49832603          	lw	a2,1176(t1)
10004bce:	10007537          	lui	a0,0x10007
10004bd2:	2dc50513          	addi	a0,a0,732 # 100072dc <sens.7+0x6bc>
10004bd6:	80efd0ef          	jal	10001be4 <log_printf>
10004bda:	4742                	lw	a4,16(sp)
10004bdc:	02000793          	li	a5,32
10004be0:	c31c                	sw	a5,0(a4)
static uint32_t standby_duty(void)    { return (uint32_t)cfg.standby_pct * (LIGHT_FULL / 100U); }
10004be2:	200027b7          	lui	a5,0x20002
10004be6:	cd478313          	addi	t1,a5,-812 # 20001cd4 <state>
10004bea:	01f34503          	lbu	a0,31(t1)
            duty_to(standby_duty());
10004bee:	47f9                	li	a5,30
10004bf0:	02f50533          	mul	a0,a0,a5
10004bf4:	b39fb0ef          	jal	1000072c <duty_to>
10004bf8:	b741                	j	10004b78 <main+0x1dca>
    } else if (state == LAMP_OFF || state == LAMP_DAY || (state == LAMP_STANDBY && cfg.standby_pct == 0)) {
10004bfa:	409c                	lw	a5,0(s1)
10004bfc:	cb99                	beqz	a5,10004c12 <main+0x1e64>
10004bfe:	4719                	li	a4,6
10004c00:	00e78963          	beq	a5,a4,10004c12 <main+0x1e64>
10004c04:	470d                	li	a4,3
10004c06:	dce79ee3          	bne	a5,a4,100049e2 <main+0x1c34>
10004c0a:	01f4c783          	lbu	a5,31(s1)
10004c0e:	dc079ae3          	bnez	a5,100049e2 <main+0x1c34>
        recheck_due = 0;                            /* 꺼져 있으면 실시간 판정이 대신함 */
10004c12:	3e030aa3          	sb	zero,1013(t1)
10004c16:	b3f1                	j	100049e2 <main+0x1c34>
        cur_duty = (cur_duty - tgt_duty > FADE_DOWN_STEP) ? cur_duty - FADE_DOWN_STEP : tgt_duty;
10004c18:	40f68733          	sub	a4,a3,a5
10004c1c:	02a00613          	li	a2,42
10004c20:	853e                	mv	a0,a5
10004c22:	dee67ee3          	bgeu	a2,a4,10004a1e <main+0x1c70>
10004c26:	fd668513          	addi	a0,a3,-42
10004c2a:	bbd5                	j	10004a1e <main+0x1c70>
    if (!running && ELAPSED(pause_t, PAUSE_US)) {
10004c2c:	5844c783          	lbu	a5,1412(s1)
10004c30:	900798e3          	bnez	a5,10004540 <main+0x1792>
10004c34:	7184a783          	lw	a5,1816(s1)
10004c38:	8c1d                	sub	s0,s0,a5
10004c3a:	000317b7          	lui	a5,0x31
10004c3e:	d3f78793          	addi	a5,a5,-705 # 30d3f <hal_clock.c.08a0a252+0x1457f>
10004c42:	8e87ffe3          	bgeu	a5,s0,10004540 <main+0x1792>
        running = 1;
10004c46:	4785                	li	a5,1
10004c48:	58f48223          	sb	a5,1412(s1)
10004c4c:	410087b7          	lui	a5,0x41008
10004c50:	4fd8                	lw	a4,28(a5)
10004c52:	00176713          	ori	a4,a4,1
10004c56:	cfd8                	sw	a4,28(a5)
}
10004c58:	b0e5                	j	10004540 <main+0x1792>
        if (noise_floor > NF_FIRST_LIMIT) noise_floor = NF_FIRST_CLAMP;
10004c5a:	6409                	lui	s0,0x2
10004c5c:	71040413          	addi	s0,s0,1808 # 2710 <__STACK_SIZE+0x2310>
10004c60:	b24d                	j	10004602 <main+0x1854>
    stab_cnt++;
10004c62:	78030613          	addi	a2,t1,1920
    stab_sum += energy;
10004c66:	4228                	lw	a0,64(a2)
    stab_cnt++;
10004c68:	0585                	addi	a1,a1,1
10004c6a:	da4c                	sw	a1,52(a2)
    stab_sum += energy;
10004c6c:	953e                	add	a0,a0,a5
    stab_ref = stab_sum / stab_cnt;
10004c6e:	02b55733          	divu	a4,a0,a1
    stab_sum += energy;
10004c72:	c228                	sw	a0,64(a2)
    if (stab_tol < 1000) stab_tol = 1000;
10004c74:	3e800513          	li	a0,1000
    stab_ref = stab_sum / stab_cnt;
10004c78:	de58                	sw	a4,60(a2)
    stab_tol = stab_ref >> 3;
10004c7a:	00375613          	srli	a2,a4,0x3
    if (stab_tol < 1000) stab_tol = 1000;
10004c7e:	00a67363          	bgeu	a2,a0,10004c84 <main+0x1ed6>
10004c82:	862a                	mv	a2,a0
    if (stab_tol > 4000) stab_tol = 4000;
10004c84:	6505                	lui	a0,0x1
10004c86:	fa050513          	addi	a0,a0,-96 # fa0 <__STACK_SIZE+0xba0>
10004c8a:	00c57363          	bgeu	a0,a2,10004c90 <main+0x1ee2>
10004c8e:	862a                	mv	a2,a0
    stab_tol = stab_ref >> 3;
10004c90:	7ac32c23          	sw	a2,1976(t1)
    if (stab_ref < noise_floor) {                   /* 더 조용해짐 → 내림 */
10004c94:	04877763          	bgeu	a4,s0,10004ce2 <main+0x1f34>
        uint32_t need = (noise_floor - stab_ref > 80000U) ? 5U : 6U;
10004c98:	6551                	lui	a0,0x14
10004c9a:	40e40633          	sub	a2,s0,a4
10004c9e:	88050513          	addi	a0,a0,-1920 # 13880 <driver_gpio.c.1312add3+0x1b82>
10004ca2:	00c53633          	sltu	a2,a0,a2
10004ca6:	00163613          	seqz	a2,a2
10004caa:	0615                	addi	a2,a2,5
        if (stab_cnt >= need) {
10004cac:	98c5eee3          	bltu	a1,a2,10004648 <main+0x189a>
            if (floor_hold > 16) {
10004cb0:	200005b7          	lui	a1,0x20000
10004cb4:	0c058593          	addi	a1,a1,192 # 200000c0 <floor_hold>
10004cb8:	0005a383          	lw	t2,0(a1)
10004cbc:	4541                	li	a0,16
10004cbe:	987571e3          	bgeu	a0,t2,10004640 <main+0x1892>
                if (need == 5)                          noise_floor = stab_ref;
10004cc2:	4515                	li	a0,5
10004cc4:	00a61563          	bne	a2,a0,10004cce <main+0x1f20>
10004cc8:	d1f8                	sw	a4,100(a1)
10004cca:	843a                	mv	s0,a4
10004ccc:	ba95                	j	10004640 <main+0x1892>
                else if (stab_ref + 4000 < noise_floor) noise_floor = (noise_floor + stab_ref) >> 1;
10004cce:	6605                	lui	a2,0x1
10004cd0:	fa060613          	addi	a2,a2,-96 # fa0 <__STACK_SIZE+0xba0>
10004cd4:	963a                	add	a2,a2,a4
10004cd6:	968675e3          	bgeu	a2,s0,10004640 <main+0x1892>
10004cda:	943a                	add	s0,s0,a4
10004cdc:	8005                	srli	s0,s0,0x1
10004cde:	d1e0                	sw	s0,100(a1)
    stab_cnt = 0;
10004ce0:	b285                	j	10004640 <main+0x1892>
    } else if (stab_cnt >= floor_hold) {            /* 더 시끄러움 → 올림 */
10004ce2:	20000637          	lui	a2,0x20000
10004ce6:	0c060613          	addi	a2,a2,192 # 200000c0 <floor_hold>
10004cea:	4208                	lw	a0,0(a2)
10004cec:	94a5eee3          	bltu	a1,a0,10004648 <main+0x189a>
        if (stab_ref - noise_floor < 1500000U) noise_floor = (noise_floor + stab_ref) >> 1;
10004cf0:	0016e537          	lui	a0,0x16e
10004cf4:	408705b3          	sub	a1,a4,s0
10004cf8:	35f50513          	addi	a0,a0,863 # 16e35f <__ROM_SIZE+0x12e35f>
10004cfc:	94b562e3          	bltu	a0,a1,10004640 <main+0x1892>
10004d00:	9722                	add	a4,a4,s0
10004d02:	00175413          	srli	s0,a4,0x1
10004d06:	d260                	sw	s0,100(a2)
10004d08:	ba25                	j	10004640 <main+0x1892>
    if (!settling && win_thr && window_acc > win_thr) filt_mark();
10004d0a:	00029b63          	bnez	t0,10004d20 <main+0x1f72>
10004d0e:	7c44a783          	lw	a5,1988(s1)
10004d12:	980788e3          	beqz	a5,100046a2 <main+0x18f4>
10004d16:	98d7f6e3          	bgeu	a5,a3,100046a2 <main+0x18f4>
10004d1a:	bab5                	j	10004696 <main+0x18e8>
    if (settling && ELAPSED(settle_t, MS2US(DETECT_BOOT_SETTLE_MS))) settling = 0;
10004d1c:	980283e3          	beqz	t0,100046a2 <main+0x18f4>
10004d20:	580482a3          	sb	zero,1413(s1)
10004d24:	babd                	j	100046a2 <main+0x18f4>
        sens_applied = cfg.sens;
10004d26:	509c                	lw	a5,32(s1)
        retry_pending = 0;
10004d28:	7c048823          	sb	zero,2000(s1)
        sens_applied = cfg.sens;
10004d2c:	58f4a423          	sw	a5,1416(s1)
10004d30:	b409                	j	10004732 <main+0x1984>
    } else if (raw != at10_active && ELAPSED(raw_t, MS2US(AT10_DEB_MS))) {
10004d32:	7e44c703          	lbu	a4,2020(s1)
10004d36:	a4f702e3          	beq	a4,a5,1000477a <main+0x19cc>
10004d3a:	7dc4a683          	lw	a3,2012(s1)
10004d3e:	6711                	lui	a4,0x4
10004d40:	a9770713          	addi	a4,a4,-1385 # 3a97 <__STACK_SIZE+0x3697>
10004d44:	40d406b3          	sub	a3,s0,a3
10004d48:	a2d779e3          	bgeu	a4,a3,1000477a <main+0x19cc>
        at10_active = raw;
10004d4c:	7ef48223          	sb	a5,2020(s1)
10004d50:	b42d                	j	1000477a <main+0x19cc>
    } else if (hi_valid && ELAPSED(last_hi, FILT_KEEP_US)) {
10004d52:	7e534783          	lbu	a5,2021(t1)
10004d56:	a2078fe3          	beqz	a5,10004794 <main+0x19e6>
10004d5a:	7e832703          	lw	a4,2024(t1)
10004d5e:	000f47b7          	lui	a5,0xf4
10004d62:	23f78793          	addi	a5,a5,575 # f423f <__ROM_SIZE+0xb423f>
10004d66:	40e40733          	sub	a4,s0,a4
10004d6a:	a2e7f5e3          	bgeu	a5,a4,10004794 <main+0x19e6>
        hi_valid = 0;
10004d6e:	7e0302a3          	sb	zero,2021(t1)
10004d72:	b40d                	j	10004794 <main+0x19e6>
    if (v_state == V_IDLE) {
10004d74:	7ed34683          	lbu	a3,2029(t1)
10004d78:	4785                	li	a5,1
10004d7a:	e6a1                	bnez	a3,10004dc2 <main+0x2014>
        v_state = V_CHECKING;
10004d7c:	7ef306a3          	sb	a5,2029(t1)
        v_t0 = NOW();
10004d80:	7e832823          	sw	s0,2032(t1)
10004d84:	86be                	mv	a3,a5
        if (filt_hit && !ELAPSED(filt_hit_t, MS2US(VERIFY_WIN_MS))) {
10004d86:	2fc34783          	lbu	a5,764(t1)
10004d8a:	cba1                	beqz	a5,10004dda <main+0x202c>
10004d8c:	30032703          	lw	a4,768(t1)
10004d90:	000497b7          	lui	a5,0x49
10004d94:	3df78793          	addi	a5,a5,991 # 493df <__ROM_SIZE+0x93df>
10004d98:	40e40733          	sub	a4,s0,a4
10004d9c:	02e7ef63          	bltu	a5,a4,10004dda <main+0x202c>
            v_state = V_OK;
10004da0:	4789                	li	a5,2
10004da2:	7ef306a3          	sb	a5,2029(t1)
#endif

    if (source_is(SRC_VERIFY)) verify_task(&v_ok);

    if ((((source_is(SRC_AT10) || source_is(SRC_OR)) && at10_active) || v_ok) &&
        ELAPSED(last_post, MS2US(AT10_REPOST_MS))) {
10004da6:	7f832703          	lw	a4,2040(t1)
    if ((((source_is(SRC_AT10) || source_is(SRC_OR)) && at10_active) || v_ok) &&
10004daa:	67fd                	lui	a5,0x1f
10004dac:	3ff78793          	addi	a5,a5,1023 # 1f3ff <hal_clock.c.08a0a252+0x2c3f>
        ELAPSED(last_post, MS2US(AT10_REPOST_MS))) {
10004db0:	40e40733          	sub	a4,s0,a4
    if ((((source_is(SRC_AT10) || source_is(SRC_OR)) && at10_active) || v_ok) &&
10004db4:	a8e7f5e3          	bgeu	a5,a4,1000483e <main+0x1a90>
        last_post = NOW();
10004db8:	7e832c23          	sw	s0,2040(t1)
        motion();
10004dbc:	92afd0ef          	jal	10001ee6 <motion>
10004dc0:	bcbd                	j	1000483e <main+0x1a90>
    if (v_state == V_CHECKING || v_state == V_REJECTED) {
10004dc2:	0fd6f713          	andi	a4,a3,253
10004dc6:	fcf700e3          	beq	a4,a5,10004d86 <main+0x1fd8>
    *ok = (v_state == V_OK) || v_bypass;
10004dca:	4789                	li	a5,2
10004dcc:	fcf68de3          	beq	a3,a5,10004da6 <main+0x1ff8>
10004dd0:	7f534783          	lbu	a5,2037(t1)
10004dd4:	a60785e3          	beqz	a5,1000483e <main+0x1a90>
10004dd8:	b7f9                	j	10004da6 <main+0x1ff8>
        } else if (v_state == V_CHECKING && ELAPSED(v_t0, MS2US(VERIFY_WIN_MS))) {
10004dda:	4785                	li	a5,1
10004ddc:	fef69ae3          	bne	a3,a5,10004dd0 <main+0x2022>
10004de0:	7f032703          	lw	a4,2032(t1)
10004de4:	000497b7          	lui	a5,0x49
10004de8:	3df78793          	addi	a5,a5,991 # 493df <__ROM_SIZE+0x93df>
10004dec:	40e40733          	sub	a4,s0,a4
10004df0:	fee7f0e3          	bgeu	a5,a4,10004dd0 <main+0x2022>
            v_state = V_REJECTED;
10004df4:	478d                	li	a5,3
10004df6:	7ef306a3          	sb	a5,2029(t1)
            if (v_rejects < 255) v_rejects++;
10004dfa:	7f434783          	lbu	a5,2036(t1)
10004dfe:	0ff00713          	li	a4,255
10004e02:	00e78a63          	beq	a5,a4,10004e16 <main+0x2068>
10004e06:	0785                	addi	a5,a5,1
10004e08:	0ff7f793          	zext.b	a5,a5
10004e0c:	7ef30a23          	sb	a5,2036(t1)
            if (VERIFY_AUTO_BYPASS && !filt_ever && v_rejects >= 3 && !v_bypass) {
10004e10:	4709                	li	a4,2
10004e12:	faf77fe3          	bgeu	a4,a5,10004dd0 <main+0x2022>
10004e16:	30434783          	lbu	a5,772(t1)
10004e1a:	7f534703          	lbu	a4,2037(t1)
10004e1e:	8fd9                	or	a5,a5,a4
10004e20:	fbc5                	bnez	a5,10004dd0 <main+0x2022>
                log_printf("FILT silent -> AT10 only\n");
10004e22:	10007537          	lui	a0,0x10007
                v_bypass = 1;
10004e26:	4785                	li	a5,1
                log_printf("FILT silent -> AT10 only\n");
10004e28:	37850513          	addi	a0,a0,888 # 10007378 <sens.7+0x758>
                v_bypass = 1;
10004e2c:	7ef30aa3          	sb	a5,2037(t1)
                log_printf("FILT silent -> AT10 only\n");
10004e30:	db5fc0ef          	jal	10001be4 <log_printf>
10004e34:	200027b7          	lui	a5,0x20002
10004e38:	cd478313          	addi	t1,a5,-812 # 20001cd4 <state>
10004e3c:	b7ad                	j	10004da6 <main+0x1ff8>
    if (!tx_now && !ELAPSED(tx_t, (uint32_t)BLE_STATUS_MS * 1000U)) return;
10004e3e:	6d04a783          	lw	a5,1744(s1)
10004e42:	5204c703          	lbu	a4,1312(s1)
10004e46:	40f407b3          	sub	a5,s0,a5
10004e4a:	c8071b63          	bnez	a4,100042e0 <main+0x1532>
10004e4e:	000f4737          	lui	a4,0xf4
10004e52:	23f70713          	addi	a4,a4,575 # f423f <__ROM_SIZE+0xb423f>
    if (tx_now && !ELAPSED(tx_t, (uint32_t)BLE_STATUS_MIN_MS * 1000U)) return;
10004e56:	00f76463          	bltu	a4,a5,10004e5e <main+0x20b0>
10004e5a:	c2bfe06f          	j	10003a84 <main+0xcd6>
    tx_now = 0;
10004e5e:	52048023          	sb	zero,1312(s1)
    tx_t = NOW();
10004e62:	6c84a823          	sw	s0,1744(s1)
    status_send();
10004e66:	b41fc0ef          	jal	100019a6 <status_send>
10004e6a:	c1bfe06f          	j	10003a84 <main+0xcd6>

10004e6e <Default_Handler>:
10004e6e:	400007b7          	lui	a5,0x40000
10004e72:	0f800713          	li	a4,248
10004e76:	10e7a023          	sw	a4,256(a5) # 40000100 <__StackTop+0x1fffc100>
10004e7a:	a001                	j	10004e7a <Default_Handler+0xc>

10004e7c <clic_init>:
10004e7c:	e0800737          	lui	a4,0xe0800
10004e80:	435c                	lw	a5,4(a4)
10004e82:	83d1                	srli	a5,a5,0x14
10004e84:	8bf9                	andi	a5,a5,30
10004e86:	00f70023          	sb	a5,0(a4) # e0800000 <__StackTop+0xc07fc000>
10004e8a:	4701                	li	a4,0
10004e8c:	e0800537          	lui	a0,0xe0800
10004e90:	6585                	lui	a1,0x1
10004e92:	4685                	li	a3,1
10004e94:	03000613          	li	a2,48
10004e98:	00271793          	slli	a5,a4,0x2
10004e9c:	97aa                	add	a5,a5,a0
10004e9e:	97ae                	add	a5,a5,a1
10004ea0:	00d78023          	sb	a3,0(a5)
10004ea4:	000780a3          	sb	zero,1(a5)
10004ea8:	00d78123          	sb	a3,2(a5)
10004eac:	0705                	addi	a4,a4,1
10004eae:	fec715e3          	bne	a4,a2,10004e98 <clic_init+0x1c>
10004eb2:	8082                	ret

10004eb4 <t1100_rom_init>:
10004eb4:	8082                	ret

10004eb6 <ram_init>:
10004eb6:	1171                	addi	sp,sp,-4
10004eb8:	c006                	sw	ra,0(sp)
10004eba:	10007737          	lui	a4,0x10007
10004ebe:	3ac70713          	addi	a4,a4,940 # 100073ac <__exidx_end>
10004ec2:	100077b7          	lui	a5,0x10007
10004ec6:	3b878793          	addi	a5,a5,952 # 100073b8 <__copy_table_end__>
10004eca:	86ba                	mv	a3,a4
10004ecc:	853e                	mv	a0,a5
10004ece:	04f76563          	bltu	a4,a5,10004f18 <ram_init+0x62>
10004ed2:	10007737          	lui	a4,0x10007
10004ed6:	3b870713          	addi	a4,a4,952 # 100073b8 <__copy_table_end__>
10004eda:	100077b7          	lui	a5,0x10007
10004ede:	3c078793          	addi	a5,a5,960 # 100073c0 <__etext>
10004ee2:	06f77063          	bgeu	a4,a5,10004f42 <ram_init+0x8c>
10004ee6:	86ba                	mv	a3,a4
10004ee8:	100075b7          	lui	a1,0x10007
10004eec:	3bf58593          	addi	a1,a1,959 # 100073bf <__copy_table_end__+0x7>
10004ef0:	8d99                	sub	a1,a1,a4
10004ef2:	99e1                	andi	a1,a1,-8
10004ef4:	05a1                	addi	a1,a1,8
10004ef6:	95ba                	add	a1,a1,a4
10004ef8:	a089                	j	10004f3a <ram_init+0x84>
10004efa:	00279613          	slli	a2,a5,0x2
10004efe:	4298                	lw	a4,0(a3)
10004f00:	9732                	add	a4,a4,a2
10004f02:	430c                	lw	a1,0(a4)
10004f04:	42d8                	lw	a4,4(a3)
10004f06:	9732                	add	a4,a4,a2
10004f08:	c30c                	sw	a1,0(a4)
10004f0a:	0785                	addi	a5,a5,1
10004f0c:	4698                	lw	a4,8(a3)
10004f0e:	fee7e6e3          	bltu	a5,a4,10004efa <ram_init+0x44>
10004f12:	06b1                	addi	a3,a3,12
10004f14:	faa6ffe3          	bgeu	a3,a0,10004ed2 <ram_init+0x1c>
10004f18:	4698                	lw	a4,8(a3)
10004f1a:	4781                	li	a5,0
10004f1c:	ff79                	bnez	a4,10004efa <ram_init+0x44>
10004f1e:	bfd5                	j	10004f12 <ram_init+0x5c>
10004f20:	4298                	lw	a4,0(a3)
10004f22:	00279613          	slli	a2,a5,0x2
10004f26:	9732                	add	a4,a4,a2
10004f28:	00072023          	sw	zero,0(a4)
10004f2c:	0785                	addi	a5,a5,1
10004f2e:	42d8                	lw	a4,4(a3)
10004f30:	fee7e8e3          	bltu	a5,a4,10004f20 <ram_init+0x6a>
10004f34:	06a1                	addi	a3,a3,8
10004f36:	00b68663          	beq	a3,a1,10004f42 <ram_init+0x8c>
10004f3a:	42d8                	lw	a4,4(a3)
10004f3c:	4781                	li	a5,0
10004f3e:	f36d                	bnez	a4,10004f20 <ram_init+0x6a>
10004f40:	bfd5                	j	10004f34 <ram_init+0x7e>
10004f42:	3f8d                	jal	10004eb4 <t1100_rom_init>
10004f44:	4082                	lw	ra,0(sp)
10004f46:	0111                	addi	sp,sp,4
10004f48:	8082                	ret

10004f4a <sys_entry>:
10004f4a:	400007b7          	lui	a5,0x40000
10004f4e:	4398                	lw	a4,0(a5)
10004f50:	6785                	lui	a5,0x1
10004f52:	10178793          	addi	a5,a5,257 # 1101 <__STACK_SIZE+0xd01>
10004f56:	00f70363          	beq	a4,a5,10004f5c <sys_entry+0x12>
10004f5a:	8082                	ret
10004f5c:	1141                	addi	sp,sp,-16
10004f5e:	c606                	sw	ra,12(sp)
10004f60:	c422                	sw	s0,8(sp)
10004f62:	c226                	sw	s1,4(sp)
10004f64:	3f89                	jal	10004eb6 <ram_init>
10004f66:	3f19                	jal	10004e7c <clic_init>
10004f68:	40080437          	lui	s0,0x40080
10004f6c:	4785                	li	a5,1
10004f6e:	c83c                	sw	a5,80(s0)
10004f70:	42000737          	lui	a4,0x42000
10004f74:	6785                	lui	a5,0x1
10004f76:	70178793          	addi	a5,a5,1793 # 1701 <__STACK_SIZE+0x1301>
10004f7a:	10f72023          	sw	a5,256(a4) # 42000100 <__StackTop+0x21ffc100>
10004f7e:	2059                	jal	10005004 <otp_load_cfg>
10004f80:	2195                	jal	100053e4 <otp_apply_cfg>
10004f82:	52d000ef          	jal	10005cae <PMU_OnChip_Init>
10004f86:	400004b7          	lui	s1,0x40000
10004f8a:	50dc                	lw	a5,36(s1)
10004f8c:	001007b7          	lui	a5,0x100
10004f90:	40078793          	addi	a5,a5,1024 # 100400 <__ROM_SIZE+0xc0400>
10004f94:	d0dc                	sw	a5,36(s1)
10004f96:	42002737          	lui	a4,0x42002
10004f9a:	431c                	lw	a5,0(a4)
10004f9c:	9bf5                	andi	a5,a5,-3
10004f9e:	c31c                	sw	a5,0(a4)
10004fa0:	11042783          	lw	a5,272(s0) # 40080110 <__StackTop+0x2007c110>
10004fa4:	6721                	lui	a4,0x8
10004fa6:	80070713          	addi	a4,a4,-2048 # 7800 <main.c.0279d1b3+0x103>
10004faa:	8fd9                	or	a5,a5,a4
10004fac:	10f42823          	sw	a5,272(s0)
10004fb0:	00fcd537          	lui	a0,0xfcd
10004fb4:	bff50513          	addi	a0,a0,-1025 # fccbff <__ROM_SIZE+0xf8cbff>
10004fb8:	0fffc097          	auipc	ra,0xfffc
10004fbc:	074080e7          	jalr	116(ra) # 2000102c <poweron_unused_gpio_mask_parse_and_set>
10004fc0:	12044783          	lbu	a5,288(s0)
10004fc4:	0047e793          	ori	a5,a5,4
10004fc8:	12f40023          	sb	a5,288(s0)
10004fcc:	40000793          	li	a5,1024
10004fd0:	c49c                	sw	a5,8(s1)
10004fd2:	c002                	sw	zero,0(sp)
10004fd4:	4702                	lw	a4,0(sp)
10004fd6:	47a5                	li	a5,9
10004fd8:	00e7c963          	blt	a5,a4,10004fea <sys_entry+0xa0>
10004fdc:	873e                	mv	a4,a5
10004fde:	4782                	lw	a5,0(sp)
10004fe0:	0785                	addi	a5,a5,1
10004fe2:	c03e                	sw	a5,0(sp)
10004fe4:	4782                	lw	a5,0(sp)
10004fe6:	fef75ce3          	bge	a4,a5,10004fde <sys_entry+0x94>
10004fea:	400007b7          	lui	a5,0x40000
10004fee:	0007a423          	sw	zero,8(a5) # 40000008 <__StackTop+0x1fffc008>
10004ff2:	300467f3          	csrrsi	a5,mstatus,8
10004ff6:	db9fd0ef          	jal	10002dae <main>
10004ffa:	40b2                	lw	ra,12(sp)
10004ffc:	4422                	lw	s0,8(sp)
10004ffe:	4492                	lw	s1,4(sp)
10005000:	0141                	addi	sp,sp,16
10005002:	8082                	ret

10005004 <otp_load_cfg>:
10005004:	1f8046b7          	lui	a3,0x1f804
10005008:	f3068713          	addi	a4,a3,-208 # 1f803f30 <__etext+0xf7fcb70>
1000500c:	200027b7          	lui	a5,0x20002
10005010:	4d478793          	addi	a5,a5,1236 # 200024d4 <g_otp_cfg>
10005014:	f7868693          	addi	a3,a3,-136
10005018:	00072383          	lw	t2,0(a4)
1000501c:	00472283          	lw	t0,4(a4)
10005020:	00872303          	lw	t1,8(a4)
10005024:	4748                	lw	a0,12(a4)
10005026:	4b0c                	lw	a1,16(a4)
10005028:	4b50                	lw	a2,20(a4)
1000502a:	0077a023          	sw	t2,0(a5)
1000502e:	0057a223          	sw	t0,4(a5)
10005032:	0067a423          	sw	t1,8(a5)
10005036:	c7c8                	sw	a0,12(a5)
10005038:	cb8c                	sw	a1,16(a5)
1000503a:	cbd0                	sw	a2,20(a5)
1000503c:	0761                	addi	a4,a4,24
1000503e:	07e1                	addi	a5,a5,24
10005040:	fcd71ce3          	bne	a4,a3,10005018 <otp_load_cfg+0x14>
10005044:	200027b7          	lui	a5,0x20002
10005048:	4d47c703          	lbu	a4,1236(a5) # 200024d4 <g_otp_cfg>
1000504c:	0ff00793          	li	a5,255
10005050:	00f71d63          	bne	a4,a5,1000506a <otp_load_cfg+0x66>
10005054:	20002737          	lui	a4,0x20002
10005058:	4d470713          	addi	a4,a4,1236 # 200024d4 <g_otp_cfg>
1000505c:	00074783          	lbu	a5,0(a4)
10005060:	9bc1                	andi	a5,a5,-16
10005062:	00a7e793          	ori	a5,a5,10
10005066:	00f70023          	sb	a5,0(a4)
1000506a:	200027b7          	lui	a5,0x20002
1000506e:	4d67c703          	lbu	a4,1238(a5) # 200024d6 <g_otp_cfg+0x2>
10005072:	0ff00793          	li	a5,255
10005076:	10f70f63          	beq	a4,a5,10005194 <otp_load_cfg+0x190>
1000507a:	200027b7          	lui	a5,0x20002
1000507e:	4d87d703          	lhu	a4,1240(a5) # 200024d8 <g_otp_cfg+0x4>
10005082:	67c1                	lui	a5,0x10
10005084:	17fd                	addi	a5,a5,-1 # ffff <driver_flash.c.bd69ea04+0xa6>
10005086:	12f70363          	beq	a4,a5,100051ac <otp_load_cfg+0x1a8>
1000508a:	200027b7          	lui	a5,0x20002
1000508e:	4da7d703          	lhu	a4,1242(a5) # 200024da <g_otp_cfg+0x6>
10005092:	67c1                	lui	a5,0x10
10005094:	17fd                	addi	a5,a5,-1 # ffff <driver_flash.c.bd69ea04+0xa6>
10005096:	12f70263          	beq	a4,a5,100051ba <otp_load_cfg+0x1b6>
1000509a:	200027b7          	lui	a5,0x20002
1000509e:	4dc7d703          	lhu	a4,1244(a5) # 200024dc <g_otp_cfg+0x8>
100050a2:	67c1                	lui	a5,0x10
100050a4:	17fd                	addi	a5,a5,-1 # ffff <driver_flash.c.bd69ea04+0xa6>
100050a6:	12f70163          	beq	a4,a5,100051c8 <otp_load_cfg+0x1c4>
100050aa:	200027b7          	lui	a5,0x20002
100050ae:	4e07a703          	lw	a4,1248(a5) # 200024e0 <g_otp_cfg+0xc>
100050b2:	57fd                	li	a5,-1
100050b4:	12f70763          	beq	a4,a5,100051e2 <otp_load_cfg+0x1de>
100050b8:	200027b7          	lui	a5,0x20002
100050bc:	4e47a703          	lw	a4,1252(a5) # 200024e4 <g_otp_cfg+0x10>
100050c0:	57fd                	li	a5,-1
100050c2:	14f70263          	beq	a4,a5,10005206 <otp_load_cfg+0x202>
100050c6:	200027b7          	lui	a5,0x20002
100050ca:	4e87a703          	lw	a4,1256(a5) # 200024e8 <g_otp_cfg+0x14>
100050ce:	57fd                	li	a5,-1
100050d0:	14f70d63          	beq	a4,a5,1000522a <otp_load_cfg+0x226>
100050d4:	200027b7          	lui	a5,0x20002
100050d8:	4ec7a703          	lw	a4,1260(a5) # 200024ec <g_otp_cfg+0x18>
100050dc:	57fd                	li	a5,-1
100050de:	16f70863          	beq	a4,a5,1000524e <otp_load_cfg+0x24a>
100050e2:	200027b7          	lui	a5,0x20002
100050e6:	4f07a703          	lw	a4,1264(a5) # 200024f0 <g_otp_cfg+0x1c>
100050ea:	57fd                	li	a5,-1
100050ec:	18f70363          	beq	a4,a5,10005272 <otp_load_cfg+0x26e>
100050f0:	200027b7          	lui	a5,0x20002
100050f4:	4f47a703          	lw	a4,1268(a5) # 200024f4 <g_otp_cfg+0x20>
100050f8:	57fd                	li	a5,-1
100050fa:	18f70e63          	beq	a4,a5,10005296 <otp_load_cfg+0x292>
100050fe:	200027b7          	lui	a5,0x20002
10005102:	4f87a703          	lw	a4,1272(a5) # 200024f8 <g_otp_cfg+0x24>
10005106:	57fd                	li	a5,-1
10005108:	1af70963          	beq	a4,a5,100052ba <otp_load_cfg+0x2b6>
1000510c:	200027b7          	lui	a5,0x20002
10005110:	4fc7a703          	lw	a4,1276(a5) # 200024fc <g_otp_cfg+0x28>
10005114:	57fd                	li	a5,-1
10005116:	1cf70663          	beq	a4,a5,100052e2 <otp_load_cfg+0x2de>
1000511a:	200027b7          	lui	a5,0x20002
1000511e:	5007d703          	lhu	a4,1280(a5) # 20002500 <g_otp_cfg+0x2c>
10005122:	67c1                	lui	a5,0x10
10005124:	17fd                	addi	a5,a5,-1 # ffff <driver_flash.c.bd69ea04+0xa6>
10005126:	1ef70063          	beq	a4,a5,10005306 <otp_load_cfg+0x302>
1000512a:	200027b7          	lui	a5,0x20002
1000512e:	5047d703          	lhu	a4,1284(a5) # 20002504 <g_otp_cfg+0x30>
10005132:	67c1                	lui	a5,0x10
10005134:	17fd                	addi	a5,a5,-1 # ffff <driver_flash.c.bd69ea04+0xa6>
10005136:	1ef70363          	beq	a4,a5,1000531c <otp_load_cfg+0x318>
1000513a:	200027b7          	lui	a5,0x20002
1000513e:	5067d703          	lhu	a4,1286(a5) # 20002506 <g_otp_cfg+0x32>
10005142:	67c1                	lui	a5,0x10
10005144:	17fd                	addi	a5,a5,-1 # ffff <driver_flash.c.bd69ea04+0xa6>
10005146:	1ef70663          	beq	a4,a5,10005332 <otp_load_cfg+0x32e>
1000514a:	200027b7          	lui	a5,0x20002
1000514e:	5087d703          	lhu	a4,1288(a5) # 20002508 <g_otp_cfg+0x34>
10005152:	67c1                	lui	a5,0x10
10005154:	17fd                	addi	a5,a5,-1 # ffff <driver_flash.c.bd69ea04+0xa6>
10005156:	1ef70963          	beq	a4,a5,10005348 <otp_load_cfg+0x344>
1000515a:	200027b7          	lui	a5,0x20002
1000515e:	50c7a703          	lw	a4,1292(a5) # 2000250c <g_otp_cfg+0x38>
10005162:	57fd                	li	a5,-1
10005164:	1ef70f63          	beq	a4,a5,10005362 <otp_load_cfg+0x35e>
10005168:	200027b7          	lui	a5,0x20002
1000516c:	5107a703          	lw	a4,1296(a5) # 20002510 <g_otp_cfg+0x3c>
10005170:	57fd                	li	a5,-1
10005172:	20f70463          	beq	a4,a5,1000537a <otp_load_cfg+0x376>
10005176:	200027b7          	lui	a5,0x20002
1000517a:	5147a703          	lw	a4,1300(a5) # 20002514 <g_otp_cfg+0x40>
1000517e:	57fd                	li	a5,-1
10005180:	20f70c63          	beq	a4,a5,10005398 <otp_load_cfg+0x394>
10005184:	200027b7          	lui	a5,0x20002
10005188:	5187a703          	lw	a4,1304(a5) # 20002518 <g_otp_cfg+0x44>
1000518c:	57fd                	li	a5,-1
1000518e:	22f70963          	beq	a4,a5,100053c0 <otp_load_cfg+0x3bc>
10005192:	8082                	ret
10005194:	20002737          	lui	a4,0x20002
10005198:	4d470713          	addi	a4,a4,1236 # 200024d4 <g_otp_cfg>
1000519c:	00274783          	lbu	a5,2(a4)
100051a0:	9bc1                	andi	a5,a5,-16
100051a2:	0037e793          	ori	a5,a5,3
100051a6:	00f70123          	sb	a5,2(a4)
100051aa:	bdc1                	j	1000507a <otp_load_cfg+0x76>
100051ac:	200027b7          	lui	a5,0x20002
100051b0:	f8d00713          	li	a4,-115
100051b4:	4ce78c23          	sb	a4,1240(a5) # 200024d8 <g_otp_cfg+0x4>
100051b8:	bdc9                	j	1000508a <otp_load_cfg+0x86>
100051ba:	200027b7          	lui	a5,0x20002
100051be:	fb700713          	li	a4,-73
100051c2:	4ce78d23          	sb	a4,1242(a5) # 200024da <g_otp_cfg+0x6>
100051c6:	bdd1                	j	1000509a <otp_load_cfg+0x96>
100051c8:	20002737          	lui	a4,0x20002
100051cc:	4d470713          	addi	a4,a4,1236 # 200024d4 <g_otp_cfg>
100051d0:	00875783          	lhu	a5,8(a4)
100051d4:	c007f793          	andi	a5,a5,-1024
100051d8:	1407e793          	ori	a5,a5,320
100051dc:	00f71423          	sh	a5,8(a4)
100051e0:	b5e9                	j	100050aa <otp_load_cfg+0xa6>
100051e2:	20002737          	lui	a4,0x20002
100051e6:	4d470713          	addi	a4,a4,1236 # 200024d4 <g_otp_cfg>
100051ea:	475c                	lw	a5,12(a4)
100051ec:	76fd                	lui	a3,0xfffff
100051ee:	8ff5                	and	a5,a5,a3
100051f0:	2587e793          	ori	a5,a5,600
100051f4:	fc0106b7          	lui	a3,0xfc010
100051f8:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
100051fa:	8ff5                	and	a5,a5,a3
100051fc:	02ab06b7          	lui	a3,0x2ab0
10005200:	8fd5                	or	a5,a5,a3
10005202:	c75c                	sw	a5,12(a4)
10005204:	bd55                	j	100050b8 <otp_load_cfg+0xb4>
10005206:	20002737          	lui	a4,0x20002
1000520a:	4d470713          	addi	a4,a4,1236 # 200024d4 <g_otp_cfg>
1000520e:	4b1c                	lw	a5,16(a4)
10005210:	76fd                	lui	a3,0xfffff
10005212:	8ff5                	and	a5,a5,a3
10005214:	0c87e793          	ori	a5,a5,200
10005218:	fc0106b7          	lui	a3,0xfc010
1000521c:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
1000521e:	8ff5                	and	a5,a5,a3
10005220:	00e406b7          	lui	a3,0xe40
10005224:	8fd5                	or	a5,a5,a3
10005226:	cb1c                	sw	a5,16(a4)
10005228:	bd79                	j	100050c6 <otp_load_cfg+0xc2>
1000522a:	20002737          	lui	a4,0x20002
1000522e:	4d470713          	addi	a4,a4,1236 # 200024d4 <g_otp_cfg>
10005232:	4b5c                	lw	a5,20(a4)
10005234:	76fd                	lui	a3,0xfffff
10005236:	8ff5                	and	a5,a5,a3
10005238:	4b07e793          	ori	a5,a5,1200
1000523c:	fc0106b7          	lui	a3,0xfc010
10005240:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10005242:	8ff5                	and	a5,a5,a3
10005244:	02ab06b7          	lui	a3,0x2ab0
10005248:	8fd5                	or	a5,a5,a3
1000524a:	cb5c                	sw	a5,20(a4)
1000524c:	b561                	j	100050d4 <otp_load_cfg+0xd0>
1000524e:	20002737          	lui	a4,0x20002
10005252:	4d470713          	addi	a4,a4,1236 # 200024d4 <g_otp_cfg>
10005256:	4f1c                	lw	a5,24(a4)
10005258:	76fd                	lui	a3,0xfffff
1000525a:	8ff5                	and	a5,a5,a3
1000525c:	1907e793          	ori	a5,a5,400
10005260:	fc0106b7          	lui	a3,0xfc010
10005264:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10005266:	8ff5                	and	a5,a5,a3
10005268:	00e406b7          	lui	a3,0xe40
1000526c:	8fd5                	or	a5,a5,a3
1000526e:	cf1c                	sw	a5,24(a4)
10005270:	bd8d                	j	100050e2 <otp_load_cfg+0xde>
10005272:	20002737          	lui	a4,0x20002
10005276:	4d470713          	addi	a4,a4,1236 # 200024d4 <g_otp_cfg>
1000527a:	4f5c                	lw	a5,28(a4)
1000527c:	76fd                	lui	a3,0xfffff
1000527e:	8ff5                	and	a5,a5,a3
10005280:	7087e793          	ori	a5,a5,1800
10005284:	fc0106b7          	lui	a3,0xfc010
10005288:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
1000528a:	8ff5                	and	a5,a5,a3
1000528c:	02ab06b7          	lui	a3,0x2ab0
10005290:	8fd5                	or	a5,a5,a3
10005292:	cf5c                	sw	a5,28(a4)
10005294:	bdb1                	j	100050f0 <otp_load_cfg+0xec>
10005296:	20002737          	lui	a4,0x20002
1000529a:	4d470713          	addi	a4,a4,1236 # 200024d4 <g_otp_cfg>
1000529e:	531c                	lw	a5,32(a4)
100052a0:	76fd                	lui	a3,0xfffff
100052a2:	8ff5                	and	a5,a5,a3
100052a4:	2587e793          	ori	a5,a5,600
100052a8:	fc0106b7          	lui	a3,0xfc010
100052ac:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
100052ae:	8ff5                	and	a5,a5,a3
100052b0:	00e406b7          	lui	a3,0xe40
100052b4:	8fd5                	or	a5,a5,a3
100052b6:	d31c                	sw	a5,32(a4)
100052b8:	b599                	j	100050fe <otp_load_cfg+0xfa>
100052ba:	20002737          	lui	a4,0x20002
100052be:	4d470713          	addi	a4,a4,1236 # 200024d4 <g_otp_cfg>
100052c2:	535c                	lw	a5,36(a4)
100052c4:	76fd                	lui	a3,0xfffff
100052c6:	8ff5                	and	a5,a5,a3
100052c8:	6685                	lui	a3,0x1
100052ca:	96068693          	addi	a3,a3,-1696 # 960 <__STACK_SIZE+0x560>
100052ce:	8fd5                	or	a5,a5,a3
100052d0:	fc0106b7          	lui	a3,0xfc010
100052d4:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
100052d6:	8ff5                	and	a5,a5,a3
100052d8:	02ab06b7          	lui	a3,0x2ab0
100052dc:	8fd5                	or	a5,a5,a3
100052de:	d35c                	sw	a5,36(a4)
100052e0:	b535                	j	1000510c <otp_load_cfg+0x108>
100052e2:	20002737          	lui	a4,0x20002
100052e6:	4d470713          	addi	a4,a4,1236 # 200024d4 <g_otp_cfg>
100052ea:	571c                	lw	a5,40(a4)
100052ec:	76fd                	lui	a3,0xfffff
100052ee:	8ff5                	and	a5,a5,a3
100052f0:	3207e793          	ori	a5,a5,800
100052f4:	fc0106b7          	lui	a3,0xfc010
100052f8:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
100052fa:	8ff5                	and	a5,a5,a3
100052fc:	00e406b7          	lui	a3,0xe40
10005300:	8fd5                	or	a5,a5,a3
10005302:	d71c                	sw	a5,40(a4)
10005304:	bd19                	j	1000511a <otp_load_cfg+0x116>
10005306:	200027b7          	lui	a5,0x20002
1000530a:	4d478793          	addi	a5,a5,1236 # 200024d4 <g_otp_cfg>
1000530e:	02c7d703          	lhu	a4,44(a5)
10005312:	3ff76713          	ori	a4,a4,1023
10005316:	02e79623          	sh	a4,44(a5)
1000531a:	bd01                	j	1000512a <otp_load_cfg+0x126>
1000531c:	200027b7          	lui	a5,0x20002
10005320:	4d478793          	addi	a5,a5,1236 # 200024d4 <g_otp_cfg>
10005324:	0307d703          	lhu	a4,48(a5)
10005328:	76fd                	lui	a3,0xfffff
1000532a:	8f75                	and	a4,a4,a3
1000532c:	02e79823          	sh	a4,48(a5)
10005330:	b529                	j	1000513a <otp_load_cfg+0x136>
10005332:	200027b7          	lui	a5,0x20002
10005336:	4d478793          	addi	a5,a5,1236 # 200024d4 <g_otp_cfg>
1000533a:	0327d703          	lhu	a4,50(a5)
1000533e:	76fd                	lui	a3,0xfffff
10005340:	8f75                	and	a4,a4,a3
10005342:	02e79923          	sh	a4,50(a5)
10005346:	b511                	j	1000514a <otp_load_cfg+0x146>
10005348:	20002737          	lui	a4,0x20002
1000534c:	4d470713          	addi	a4,a4,1236 # 200024d4 <g_otp_cfg>
10005350:	03475783          	lhu	a5,52(a4)
10005354:	76fd                	lui	a3,0xfffff
10005356:	8ff5                	and	a5,a5,a3
10005358:	40c7e793          	ori	a5,a5,1036
1000535c:	02f71a23          	sh	a5,52(a4)
10005360:	bbed                	j	1000515a <otp_load_cfg+0x156>
10005362:	20002737          	lui	a4,0x20002
10005366:	4d470713          	addi	a4,a4,1236 # 200024d4 <g_otp_cfg>
1000536a:	5f1c                	lw	a5,56(a4)
1000536c:	800006b7          	lui	a3,0x80000
10005370:	8ff5                	and	a5,a5,a3
10005372:	0357e793          	ori	a5,a5,53
10005376:	df1c                	sw	a5,56(a4)
10005378:	bbc5                	j	10005168 <otp_load_cfg+0x164>
1000537a:	20002737          	lui	a4,0x20002
1000537e:	4d470713          	addi	a4,a4,1236 # 200024d4 <g_otp_cfg>
10005382:	5f5c                	lw	a5,60(a4)
10005384:	800006b7          	lui	a3,0x80000
10005388:	8ff5                	and	a5,a5,a3
1000538a:	0003b6b7          	lui	a3,0x3b
1000538e:	98068693          	addi	a3,a3,-1664 # 3a980 <hal_clock.c.08a0a252+0x1e1c0>
10005392:	8fd5                	or	a5,a5,a3
10005394:	df5c                	sw	a5,60(a4)
10005396:	b3c5                	j	10005176 <otp_load_cfg+0x172>
10005398:	20002737          	lui	a4,0x20002
1000539c:	4d470713          	addi	a4,a4,1236 # 200024d4 <g_otp_cfg>
100053a0:	433c                	lw	a5,64(a4)
100053a2:	76fd                	lui	a3,0xfffff
100053a4:	8ff5                	and	a5,a5,a3
100053a6:	6685                	lui	a3,0x1
100053a8:	bb868693          	addi	a3,a3,-1096 # bb8 <__STACK_SIZE+0x7b8>
100053ac:	8fd5                	or	a5,a5,a3
100053ae:	fc0106b7          	lui	a3,0xfc010
100053b2:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
100053b4:	8ff5                	and	a5,a5,a3
100053b6:	035506b7          	lui	a3,0x3550
100053ba:	8fd5                	or	a5,a5,a3
100053bc:	c33c                	sw	a5,64(a4)
100053be:	b3d9                	j	10005184 <otp_load_cfg+0x180>
100053c0:	20002737          	lui	a4,0x20002
100053c4:	4d470713          	addi	a4,a4,1236 # 200024d4 <g_otp_cfg>
100053c8:	437c                	lw	a5,68(a4)
100053ca:	76fd                	lui	a3,0xfffff
100053cc:	8ff5                	and	a5,a5,a3
100053ce:	7d07e793          	ori	a5,a5,2000
100053d2:	fc0106b7          	lui	a3,0xfc010
100053d6:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
100053d8:	8ff5                	and	a5,a5,a3
100053da:	023906b7          	lui	a3,0x2390
100053de:	8fd5                	or	a5,a5,a3
100053e0:	c37c                	sw	a5,68(a4)
100053e2:	8082                	ret

100053e4 <otp_apply_cfg>:
100053e4:	400807b7          	lui	a5,0x40080
100053e8:	1047a603          	lw	a2,260(a5) # 40080104 <__StackTop+0x2007c104>
100053ec:	fffc4737          	lui	a4,0xfffc4
100053f0:	177d                	addi	a4,a4,-1 # fffc3fff <__StackTop+0xdffbffff>
100053f2:	8e79                	and	a2,a2,a4
100053f4:	20002737          	lui	a4,0x20002
100053f8:	4d470713          	addi	a4,a4,1236 # 200024d4 <g_otp_cfg>
100053fc:	00275683          	lhu	a3,2(a4)
10005400:	8abd                	andi	a3,a3,15
10005402:	06ba                	slli	a3,a3,0xe
10005404:	8ed1                	or	a3,a3,a2
10005406:	10d7a223          	sw	a3,260(a5)
1000540a:	1087a603          	lw	a2,264(a5)
1000540e:	76c1                	lui	a3,0xffff0
10005410:	0ff68693          	addi	a3,a3,255 # ffff00ff <__StackTop+0xdffec0ff>
10005414:	8e75                	and	a2,a2,a3
10005416:	00474683          	lbu	a3,4(a4)
1000541a:	06a2                	slli	a3,a3,0x8
1000541c:	8ed1                	or	a3,a3,a2
1000541e:	10d7a423          	sw	a3,264(a5)
10005422:	10c7a603          	lw	a2,268(a5)
10005426:	76e1                	lui	a3,0xffff8
10005428:	07f68693          	addi	a3,a3,127 # ffff807f <__StackTop+0xdfff407f>
1000542c:	8e75                	and	a2,a2,a3
1000542e:	00674683          	lbu	a3,6(a4)
10005432:	069e                	slli	a3,a3,0x7
10005434:	8ed1                	or	a3,a3,a2
10005436:	10d7a623          	sw	a3,268(a5)
1000543a:	1107a603          	lw	a2,272(a5)
1000543e:	ff0406b7          	lui	a3,0xff040
10005442:	16fd                	addi	a3,a3,-1 # ff03ffff <__StackTop+0xdf03bfff>
10005444:	8e75                	and	a2,a2,a3
10005446:	5f14                	lw	a3,56(a4)
10005448:	06ca                	slli	a3,a3,0x12
1000544a:	8ed1                	or	a3,a3,a2
1000544c:	10d7a823          	sw	a3,272(a5)
10005450:	42002637          	lui	a2,0x42002
10005454:	4614                	lw	a3,8(a2)
10005456:	880007b7          	lui	a5,0x88000
1000545a:	17fd                	addi	a5,a5,-1 # 87ffffff <__StackTop+0x67ffbfff>
1000545c:	8efd                	and	a3,a3,a5
1000545e:	431c                	lw	a5,0(a4)
10005460:	8bbd                	andi	a5,a5,15
10005462:	07ee                	slli	a5,a5,0x1b
10005464:	8fd5                	or	a5,a5,a3
10005466:	c61c                	sw	a5,8(a2)
10005468:	8082                	ret

1000546a <cal_autolen_pkt_desc_offset>:
1000546a:	200027b7          	lui	a5,0x20002
1000546e:	50078e23          	sb	zero,1308(a5) # 2000251c <autolen_pkt_desc_offset>
10005472:	200027b7          	lui	a5,0x20002
10005476:	5407c783          	lbu	a5,1344(a5) # 20002540 <rf_2g4_mgr+0x1c>
1000547a:	cf9d                	beqz	a5,100054b8 <cal_autolen_pkt_desc_offset+0x4e>
1000547c:	200027b7          	lui	a5,0x20002
10005480:	5417c783          	lbu	a5,1345(a5) # 20002541 <rf_2g4_mgr+0x1d>
10005484:	c791                	beqz	a5,10005490 <cal_autolen_pkt_desc_offset+0x26>
10005486:	200027b7          	lui	a5,0x20002
1000548a:	4705                	li	a4,1
1000548c:	50e78e23          	sb	a4,1308(a5) # 2000251c <autolen_pkt_desc_offset>
10005490:	200027b7          	lui	a5,0x20002
10005494:	51c78793          	addi	a5,a5,1308 # 2000251c <autolen_pkt_desc_offset>
10005498:	0007c703          	lbu	a4,0(a5)
1000549c:	00170693          	addi	a3,a4,1
100054a0:	00d78023          	sb	a3,0(a5)
100054a4:	200027b7          	lui	a5,0x20002
100054a8:	5437c783          	lbu	a5,1347(a5) # 20002543 <rf_2g4_mgr+0x1f>
100054ac:	c791                	beqz	a5,100054b8 <cal_autolen_pkt_desc_offset+0x4e>
100054ae:	0709                	addi	a4,a4,2
100054b0:	200027b7          	lui	a5,0x20002
100054b4:	50e78e23          	sb	a4,1308(a5) # 2000251c <autolen_pkt_desc_offset>
100054b8:	8082                	ret

100054ba <RF_2G4_DescInit_Mode>:
100054ba:	200027b7          	lui	a5,0x20002
100054be:	5b27c703          	lbu	a4,1458(a5) # 200025b2 <rf_2g4_thld+0x2>
100054c2:	200027b7          	lui	a5,0x20002
100054c6:	60878793          	addi	a5,a5,1544 # 20002608 <rf_common_desc_modem_rx>
100054ca:	08f50c63          	beq	a0,a5,10005562 <RF_2G4_DescInit_Mode+0xa8>
100054ce:	420026b7          	lui	a3,0x42002
100054d2:	0c06a783          	lw	a5,192(a3) # 420020c0 <__StackTop+0x21ffe0c0>
100054d6:	07f7f793          	andi	a5,a5,127
100054da:	0cf6a023          	sw	a5,192(a3)
100054de:	200027b7          	lui	a5,0x20002
100054e2:	5267c783          	lbu	a5,1318(a5) # 20002526 <rf_2g4_mgr+0x2>
100054e6:	46c5                	li	a3,17
100054e8:	cf95                	beqz	a5,10005524 <RF_2G4_DescInit_Mode+0x6a>
100054ea:	4605                	li	a2,1
100054ec:	04c78463          	beq	a5,a2,10005534 <RF_2G4_DescInit_Mode+0x7a>
100054f0:	08000793          	li	a5,128
100054f4:	42001637          	lui	a2,0x42001
100054f8:	00460593          	addi	a1,a2,4 # 42001004 <__StackTop+0x21ffd004>
100054fc:	c10c                	sw	a1,0(a0)
100054fe:	06c2                	slli	a3,a3,0x10
10005500:	6589                	lui	a1,0x2
10005502:	8ecd                	or	a3,a3,a1
10005504:	c154                	sw	a3,4(a0)
10005506:	08c60693          	addi	a3,a2,140
1000550a:	c514                	sw	a3,8(a0)
1000550c:	0742                	slli	a4,a4,0x10
1000550e:	8f4d                	or	a4,a4,a1
10005510:	c558                	sw	a4,12(a0)
10005512:	05060613          	addi	a2,a2,80
10005516:	c910                	sw	a2,16(a0)
10005518:	07c2                	slli	a5,a5,0x10
1000551a:	8fcd                	or	a5,a5,a1
1000551c:	0087e793          	ori	a5,a5,8
10005520:	c95c                	sw	a5,20(a0)
10005522:	8082                	ret
10005524:	46c5                	li	a3,17
10005526:	200027b7          	lui	a5,0x20002
1000552a:	5b07c703          	lbu	a4,1456(a5) # 200025b0 <rf_2g4_thld>
1000552e:	08000793          	li	a5,128
10005532:	b7c9                	j	100054f4 <RF_2G4_DescInit_Mode+0x3a>
10005534:	420026b7          	lui	a3,0x42002
10005538:	0c06a703          	lw	a4,192(a3) # 420020c0 <__StackTop+0x21ffe0c0>
1000553c:	08076713          	ori	a4,a4,128
10005540:	0ce6a023          	sw	a4,192(a3)
10005544:	20002737          	lui	a4,0x20002
10005548:	60870713          	addi	a4,a4,1544 # 20002608 <rf_common_desc_modem_rx>
1000554c:	468d                	li	a3,3
1000554e:	00e50363          	beq	a0,a4,10005554 <RF_2G4_DescInit_Mode+0x9a>
10005552:	86be                	mv	a3,a5
10005554:	200027b7          	lui	a5,0x20002
10005558:	5b17c703          	lbu	a4,1457(a5) # 200025b1 <rf_2g4_thld+0x1>
1000555c:	08400793          	li	a5,132
10005560:	bf51                	j	100054f4 <RF_2G4_DescInit_Mode+0x3a>
10005562:	420026b7          	lui	a3,0x42002
10005566:	0c06a783          	lw	a5,192(a3) # 420020c0 <__StackTop+0x21ffe0c0>
1000556a:	07f7f793          	andi	a5,a5,127
1000556e:	0cf6a023          	sw	a5,192(a3)
10005572:	200027b7          	lui	a5,0x20002
10005576:	5267c783          	lbu	a5,1318(a5) # 20002526 <rf_2g4_mgr+0x2>
1000557a:	4685                	li	a3,1
1000557c:	f7bd                	bnez	a5,100054ea <RF_2G4_DescInit_Mode+0x30>
1000557e:	4685                	li	a3,1
10005580:	b75d                	j	10005526 <RF_2G4_DescInit_Mode+0x6c>

10005582 <RF_2G4_UpdateDesc_TxCommon>:
10005582:	20002537          	lui	a0,0x20002
10005586:	5b850513          	addi	a0,a0,1464 # 200025b8 <rf_2g4_tx_pkt_desc>
1000558a:	200027b7          	lui	a5,0x20002
1000558e:	56078793          	addi	a5,a5,1376 # 20002560 <rf_2g4_preamble>
10005592:	c11c                	sw	a5,0(a0)
10005594:	200026b7          	lui	a3,0x20002
10005598:	52468693          	addi	a3,a3,1316 # 20002524 <rf_2g4_mgr>
1000559c:	0036c703          	lbu	a4,3(a3)
100055a0:	070e                	slli	a4,a4,0x3
100055a2:	177d                	addi	a4,a4,-1
100055a4:	0742                	slli	a4,a4,0x10
100055a6:	6605                	lui	a2,0x1
100055a8:	8f51                	or	a4,a4,a2
100055aa:	c158                	sw	a4,4(a0)
100055ac:	00468793          	addi	a5,a3,4
100055b0:	c51c                	sw	a5,8(a0)
100055b2:	00c6c783          	lbu	a5,12(a3)
100055b6:	078e                	slli	a5,a5,0x3
100055b8:	17fd                	addi	a5,a5,-1
100055ba:	07c2                	slli	a5,a5,0x10
100055bc:	8fd1                	or	a5,a5,a2
100055be:	c55c                	sw	a5,12(a0)
100055c0:	0521                	addi	a0,a0,8
100055c2:	8082                	ret

100055c4 <RF_2G4_UpdateDesc_TxPkt>:
100055c4:	1131                	addi	sp,sp,-20
100055c6:	c806                	sw	ra,16(sp)
100055c8:	c622                	sw	s0,12(sp)
100055ca:	c426                	sw	s1,8(sp)
100055cc:	20002437          	lui	s0,0x20002
100055d0:	52440413          	addi	s0,s0,1316 # 20002524 <rf_2g4_mgr>
100055d4:	00f44783          	lbu	a5,15(s0)
100055d8:	079a                	slli	a5,a5,0x6
100055da:	0407f793          	andi	a5,a5,64
100055de:	c03e                	sw	a5,0(sp)
100055e0:	01244783          	lbu	a5,18(s0)
100055e4:	0792                	slli	a5,a5,0x4
100055e6:	8bc1                	andi	a5,a5,16
100055e8:	c23e                	sw	a5,4(sp)
100055ea:	00179493          	slli	s1,a5,0x1
100055ee:	3f51                	jal	10005582 <RF_2G4_UpdateDesc_TxCommon>
100055f0:	00850713          	addi	a4,a0,8
100055f4:	505c                	lw	a5,36(s0)
100055f6:	0087d693          	srli	a3,a5,0x8
100055fa:	02344603          	lbu	a2,35(s0)
100055fe:	0ff7f793          	zext.b	a5,a5
10005602:	07a2                	slli	a5,a5,0x8
10005604:	8fd1                	or	a5,a5,a2
10005606:	40f687b3          	sub	a5,a3,a5
1000560a:	200026b7          	lui	a3,0x20002
1000560e:	5af69a23          	sh	a5,1460(a3) # 200025b4 <rf_2g4_trans_len>
10005612:	01c44783          	lbu	a5,28(s0)
10005616:	c7b5                	beqz	a5,10005682 <RF_2G4_UpdateDesc_TxPkt+0xbe>
10005618:	200027b7          	lui	a5,0x20002
1000561c:	5417c783          	lbu	a5,1345(a5) # 20002541 <rf_2g4_mgr+0x1d>
10005620:	c79d                	beqz	a5,1000564e <RF_2G4_UpdateDesc_TxPkt+0x8a>
10005622:	20002737          	lui	a4,0x20002
10005626:	52470713          	addi	a4,a4,1316 # 20002524 <rf_2g4_mgr>
1000562a:	01e70793          	addi	a5,a4,30
1000562e:	c51c                	sw	a5,8(a0)
10005630:	01d74783          	lbu	a5,29(a4)
10005634:	17fd                	addi	a5,a5,-1
10005636:	07c2                	slli	a5,a5,0x10
10005638:	01174703          	lbu	a4,17(a4)
1000563c:	8f45                	or	a4,a4,s1
1000563e:	8fd9                	or	a5,a5,a4
10005640:	4702                	lw	a4,0(sp)
10005642:	8fd9                	or	a5,a5,a4
10005644:	6705                	lui	a4,0x1
10005646:	8fd9                	or	a5,a5,a4
10005648:	c55c                	sw	a5,12(a0)
1000564a:	01050713          	addi	a4,a0,16
1000564e:	200027b7          	lui	a5,0x20002
10005652:	5b478793          	addi	a5,a5,1460 # 200025b4 <rf_2g4_trans_len>
10005656:	c31c                	sw	a5,0(a4)
10005658:	200026b7          	lui	a3,0x20002
1000565c:	52468693          	addi	a3,a3,1316 # 20002524 <rf_2g4_mgr>
10005660:	01c6c783          	lbu	a5,28(a3)
10005664:	17fd                	addi	a5,a5,-1
10005666:	07c2                	slli	a5,a5,0x10
10005668:	0116c603          	lbu	a2,17(a3)
1000566c:	8e45                	or	a2,a2,s1
1000566e:	8fd1                	or	a5,a5,a2
10005670:	4602                	lw	a2,0(sp)
10005672:	8fd1                	or	a5,a5,a2
10005674:	6605                	lui	a2,0x1
10005676:	8fd1                	or	a5,a5,a2
10005678:	c35c                	sw	a5,4(a4)
1000567a:	01f6c783          	lbu	a5,31(a3)
1000567e:	ebb9                	bnez	a5,100056d4 <RF_2G4_UpdateDesc_TxPkt+0x110>
10005680:	0721                	addi	a4,a4,8 # 1008 <__STACK_SIZE+0xc08>
10005682:	200026b7          	lui	a3,0x20002
10005686:	52468693          	addi	a3,a3,1316 # 20002524 <rf_2g4_mgr>
1000568a:	0236c603          	lbu	a2,35(a3)
1000568e:	0246c783          	lbu	a5,36(a3)
10005692:	07a2                	slli	a5,a5,0x8
10005694:	8fd1                	or	a5,a5,a2
10005696:	20002637          	lui	a2,0x20002
1000569a:	52062603          	lw	a2,1312(a2) # 20002520 <rf_2g4_fifo>
1000569e:	97b2                	add	a5,a5,a2
100056a0:	c31c                	sw	a5,0(a4)
100056a2:	200027b7          	lui	a5,0x20002
100056a6:	5b47d783          	lhu	a5,1460(a5) # 200025b4 <rf_2g4_trans_len>
100056aa:	078e                	slli	a5,a5,0x3
100056ac:	17fd                	addi	a5,a5,-1
100056ae:	07c2                	slli	a5,a5,0x10
100056b0:	0116c683          	lbu	a3,17(a3)
100056b4:	8cd5                	or	s1,s1,a3
100056b6:	8fc5                	or	a5,a5,s1
100056b8:	4692                	lw	a3,4(sp)
100056ba:	8fd5                	or	a5,a5,a3
100056bc:	4682                	lw	a3,0(sp)
100056be:	8fd5                	or	a5,a5,a3
100056c0:	6685                	lui	a3,0x1
100056c2:	8fd5                	or	a5,a5,a3
100056c4:	0087e793          	ori	a5,a5,8
100056c8:	c35c                	sw	a5,4(a4)
100056ca:	40c2                	lw	ra,16(sp)
100056cc:	4432                	lw	s0,12(sp)
100056ce:	44a2                	lw	s1,8(sp)
100056d0:	0151                	addi	sp,sp,20
100056d2:	8082                	ret
100056d4:	200026b7          	lui	a3,0x20002
100056d8:	52468693          	addi	a3,a3,1316 # 20002524 <rf_2g4_mgr>
100056dc:	02068793          	addi	a5,a3,32
100056e0:	c71c                	sw	a5,8(a4)
100056e2:	01f6c783          	lbu	a5,31(a3)
100056e6:	17fd                	addi	a5,a5,-1
100056e8:	07c2                	slli	a5,a5,0x10
100056ea:	0116c683          	lbu	a3,17(a3)
100056ee:	8ec5                	or	a3,a3,s1
100056f0:	8fd5                	or	a5,a5,a3
100056f2:	4682                	lw	a3,0(sp)
100056f4:	8fd5                	or	a5,a5,a3
100056f6:	6685                	lui	a3,0x1
100056f8:	8fd5                	or	a5,a5,a3
100056fa:	c75c                	sw	a5,12(a4)
100056fc:	0741                	addi	a4,a4,16
100056fe:	b751                	j	10005682 <RF_2G4_UpdateDesc_TxPkt+0xbe>

10005700 <reverse8>:
10005700:	00151793          	slli	a5,a0,0x1
10005704:	8505                	srai	a0,a0,0x1
10005706:	05557713          	andi	a4,a0,85
1000570a:	0aa7f513          	andi	a0,a5,170
1000570e:	8d59                	or	a0,a0,a4
10005710:	00251793          	slli	a5,a0,0x2
10005714:	8509                	srai	a0,a0,0x2
10005716:	03357513          	andi	a0,a0,51
1000571a:	0cc7f793          	andi	a5,a5,204
1000571e:	8d5d                	or	a0,a0,a5
10005720:	00451793          	slli	a5,a0,0x4
10005724:	8111                	srli	a0,a0,0x4
10005726:	8d5d                	or	a0,a0,a5
10005728:	0ff57513          	zext.b	a0,a0
1000572c:	8082                	ret

1000572e <omw_svc_2g4_set_phy_divisor>:
1000572e:	87aa                	mv	a5,a0
10005730:	e111                	bnez	a0,10005734 <omw_svc_2g4_set_phy_divisor+0x6>
10005732:	4785                	li	a5,1
10005734:	0ff7f793          	zext.b	a5,a5
10005738:	20002737          	lui	a4,0x20002
1000573c:	52674683          	lbu	a3,1318(a4) # 20002526 <rf_2g4_mgr+0x2>
10005740:	4705                	li	a4,1
10005742:	04d77163          	bgeu	a4,a3,10005784 <omw_svc_2g4_set_phy_divisor+0x56>
10005746:	00279713          	slli	a4,a5,0x2
1000574a:	973e                	add	a4,a4,a5
1000574c:	0746                	slli	a4,a4,0x11
1000574e:	6695                	lui	a3,0x5
10005750:	06a1                	addi	a3,a3,8 # 5008 <__RAM_SIZE+0x1008>
10005752:	8f55                	or	a4,a4,a3
10005754:	200006b7          	lui	a3,0x20000
10005758:	3ae6aa23          	sw	a4,948(a3) # 200003b4 <rf_common_desc_tx_end_delay+0x4>
1000575c:	4705                	li	a4,1
1000575e:	02a77b63          	bgeu	a4,a0,10005794 <omw_svc_2g4_set_phy_divisor+0x66>
10005762:	0ff78693          	addi	a3,a5,255
10005766:	42001737          	lui	a4,0x42001
1000576a:	06d71823          	sh	a3,112(a4) # 42001070 <__StackTop+0x21ffd070>
1000576e:	42000737          	lui	a4,0x42000
10005772:	4685                	li	a3,1
10005774:	0cd707a3          	sb	a3,207(a4) # 420000cf <__StackTop+0x21ffc0cf>
10005778:	6741                	lui	a4,0x10
1000577a:	97ba                	add	a5,a5,a4
1000577c:	42000737          	lui	a4,0x42000
10005780:	cf7c                	sw	a5,92(a4)
10005782:	8082                	ret
10005784:	00279713          	slli	a4,a5,0x2
10005788:	973e                	add	a4,a4,a5
1000578a:	0742                	slli	a4,a4,0x10
1000578c:	6695                	lui	a3,0x5
1000578e:	06a1                	addi	a3,a3,8 # 5008 <__RAM_SIZE+0x1008>
10005790:	8f55                	or	a4,a4,a3
10005792:	b7c9                	j	10005754 <omw_svc_2g4_set_phy_divisor+0x26>
10005794:	42001737          	lui	a4,0x42001
10005798:	06071823          	sh	zero,112(a4) # 42001070 <__StackTop+0x21ffd070>
1000579c:	42000737          	lui	a4,0x42000
100057a0:	0c0707a3          	sb	zero,207(a4) # 420000cf <__StackTop+0x21ffc0cf>
100057a4:	bfd1                	j	10005778 <omw_svc_2g4_set_phy_divisor+0x4a>

100057a6 <RF_2G4_PrepareStart>:
100057a6:	1151                	addi	sp,sp,-12
100057a8:	c406                	sw	ra,8(sp)
100057aa:	c222                	sw	s0,4(sp)
100057ac:	c026                	sw	s1,0(sp)
100057ae:	20002437          	lui	s0,0x20002
100057b2:	52440413          	addi	s0,s0,1316 # 20002524 <rf_2g4_mgr>
100057b6:	00244703          	lbu	a4,2(s0)
100057ba:	100077b7          	lui	a5,0x10007
100057be:	39478793          	addi	a5,a5,916 # 10007394 <freq_ratios>
100057c2:	97ba                	add	a5,a5,a4
100057c4:	0007c503          	lbu	a0,0(a5)
100057c8:	379d                	jal	1000572e <omw_svc_2g4_set_phy_divisor>
100057ca:	4048                	lw	a0,4(s0)
100057cc:	0fffc097          	auipc	ra,0xfffc
100057d0:	90e080e7          	jalr	-1778(ra) # 200010da <omw_svc_2g4_set_access_word>
100057d4:	01344783          	lbu	a5,19(s0)
100057d8:	420004b7          	lui	s1,0x42000
100057dc:	ccdc                	sw	a5,28(s1)
100057de:	485c                	lw	a5,20(s0)
100057e0:	d09c                	sw	a5,32(s1)
100057e2:	4c1c                	lw	a5,24(s0)
100057e4:	d0dc                	sw	a5,36(s1)
100057e6:	01c44783          	lbu	a5,28(s0)
100057ea:	04f48a23          	sb	a5,84(s1) # 42000054 <__StackTop+0x21ffc054>
100057ee:	20002537          	lui	a0,0x20002
100057f2:	62050513          	addi	a0,a0,1568 # 20002620 <rf_common_desc_modem_tx>
100057f6:	31d1                	jal	100054ba <RF_2G4_DescInit_Mode>
100057f8:	20002537          	lui	a0,0x20002
100057fc:	60850513          	addi	a0,a0,1544 # 20002608 <rf_common_desc_modem_rx>
10005800:	396d                	jal	100054ba <RF_2G4_DescInit_Mode>
10005802:	01044783          	lbu	a5,16(s0)
10005806:	00f49a23          	sh	a5,20(s1)
1000580a:	00045583          	lhu	a1,0(s0)
1000580e:	20000537          	lui	a0,0x20000
10005812:	54c50513          	addi	a0,a0,1356 # 2000054c <rf_common_desc_tx_setfreq>
10005816:	0fffc097          	auipc	ra,0xfffc
1000581a:	e26080e7          	jalr	-474(ra) # 2000163c <RADIO_CommonDescInit_SetFreq>
1000581e:	00045583          	lhu	a1,0(s0)
10005822:	20000537          	lui	a0,0x20000
10005826:	4bc50513          	addi	a0,a0,1212 # 200004bc <rf_common_desc_rx_setfreq>
1000582a:	0fffc097          	auipc	ra,0xfffc
1000582e:	e12080e7          	jalr	-494(ra) # 2000163c <RADIO_CommonDescInit_SetFreq>
10005832:	200007b7          	lui	a5,0x20000
10005836:	26078793          	addi	a5,a5,608 # 20000260 <rf_2g4_common_desc_pll_delay>
1000583a:	0047d703          	lhu	a4,4(a5)
1000583e:	001e06b7          	lui	a3,0x1e0
10005842:	8f55                	or	a4,a4,a3
10005844:	c3d8                	sw	a4,4(a5)
10005846:	20000737          	lui	a4,0x20000
1000584a:	200027b7          	lui	a5,0x20002
1000584e:	5b878793          	addi	a5,a5,1464 # 200025b8 <rf_2g4_tx_pkt_desc>
10005852:	2ef72823          	sw	a5,752(a4) # 200002f0 <rf_call_desc_list_tx_process+0x38>
10005856:	20000737          	lui	a4,0x20000
1000585a:	200027b7          	lui	a5,0x20002
1000585e:	57078793          	addi	a5,a5,1392 # 20002570 <rf_2g4_rx_pkt_desc>
10005862:	28f72c23          	sw	a5,664(a4) # 20000298 <rf_call_desc_list_rx_process+0x30>
10005866:	4cbc                	lw	a5,88(s1)
10005868:	83a1                	srli	a5,a5,0x8
1000586a:	8b85                	andi	a5,a5,1
1000586c:	00444703          	lbu	a4,4(s0)
10005870:	8b05                	andi	a4,a4,1
10005872:	05500693          	li	a3,85
10005876:	02e78f63          	beq	a5,a4,100058b4 <RF_2G4_PrepareStart+0x10e>
1000587a:	200027b7          	lui	a5,0x20002
1000587e:	5277c703          	lbu	a4,1319(a5) # 20002527 <rf_2g4_mgr+0x3>
10005882:	cb19                	beqz	a4,10005898 <RF_2G4_PrepareStart+0xf2>
10005884:	200027b7          	lui	a5,0x20002
10005888:	56078793          	addi	a5,a5,1376 # 20002560 <rf_2g4_preamble>
1000588c:	973e                	add	a4,a4,a5
1000588e:	00d78023          	sb	a3,0(a5)
10005892:	0785                	addi	a5,a5,1
10005894:	fee79de3          	bne	a5,a4,1000588e <RF_2G4_PrepareStart+0xe8>
10005898:	200027b7          	lui	a5,0x20002
1000589c:	52478793          	addi	a5,a5,1316 # 20002524 <rf_2g4_mgr>
100058a0:	4705                	li	a4,1
100058a2:	02e787a3          	sb	a4,47(a5)
100058a6:	02078823          	sb	zero,48(a5)
100058aa:	40a2                	lw	ra,8(sp)
100058ac:	4412                	lw	s0,4(sp)
100058ae:	4482                	lw	s1,0(sp)
100058b0:	0131                	addi	sp,sp,12
100058b2:	8082                	ret
100058b4:	0aa00693          	li	a3,170
100058b8:	b7c9                	j	1000587a <RF_2G4_PrepareStart+0xd4>

100058ba <RF_2G4_UpdateDesc_RxPkt>:
100058ba:	1131                	addi	sp,sp,-20
100058bc:	c806                	sw	ra,16(sp)
100058be:	c622                	sw	s0,12(sp)
100058c0:	c426                	sw	s1,8(sp)
100058c2:	200024b7          	lui	s1,0x20002
100058c6:	52448493          	addi	s1,s1,1316 # 20002524 <rf_2g4_mgr>
100058ca:	00f4c783          	lbu	a5,15(s1)
100058ce:	079a                	slli	a5,a5,0x6
100058d0:	0407f793          	andi	a5,a5,64
100058d4:	c03e                	sw	a5,0(sp)
100058d6:	0124c403          	lbu	s0,18(s1)
100058da:	0412                	slli	s0,s0,0x4
100058dc:	8841                	andi	s0,s0,16
100058de:	00141713          	slli	a4,s0,0x1
100058e2:	c23a                	sw	a4,4(sp)
100058e4:	44c8                	lw	a0,12(s1)
100058e6:	8121                	srli	a0,a0,0x8
100058e8:	0542                	slli	a0,a0,0x10
100058ea:	8141                	srli	a0,a0,0x10
100058ec:	0fffb097          	auipc	ra,0xfffb
100058f0:	7d8080e7          	jalr	2008(ra) # 200010c4 <omw_svc_2g4_update_rx_to>
100058f4:	200027b7          	lui	a5,0x20002
100058f8:	6711                	lui	a4,0x4
100058fa:	56e7ae23          	sw	a4,1404(a5) # 2000257c <rf_2g4_rx_pkt_desc+0xc>
100058fe:	01c4c683          	lbu	a3,28(s1)
10005902:	c2e1                	beqz	a3,100059c2 <RF_2G4_UpdateDesc_RxPkt+0x108>
10005904:	200027b7          	lui	a5,0x20002
10005908:	5417c703          	lbu	a4,1345(a5) # 20002541 <rf_2g4_mgr+0x1d>
1000590c:	cb05                	beqz	a4,1000593c <RF_2G4_UpdateDesc_RxPkt+0x82>
1000590e:	200027b7          	lui	a5,0x20002
10005912:	57078793          	addi	a5,a5,1392 # 20002570 <rf_2g4_rx_pkt_desc>
10005916:	20002637          	lui	a2,0x20002
1000591a:	52460613          	addi	a2,a2,1316 # 20002524 <rf_2g4_mgr>
1000591e:	01e60593          	addi	a1,a2,30
10005922:	cb8c                	sw	a1,16(a5)
10005924:	177d                	addi	a4,a4,-1 # 3fff <__STACK_SIZE+0x3bff>
10005926:	0742                	slli	a4,a4,0x10
10005928:	01164603          	lbu	a2,17(a2)
1000592c:	8f51                	or	a4,a4,a2
1000592e:	4602                	lw	a2,0(sp)
10005930:	8f51                	or	a4,a4,a2
10005932:	4612                	lw	a2,4(sp)
10005934:	8f51                	or	a4,a4,a2
10005936:	cbd8                	sw	a4,20(a5)
10005938:	07e1                	addi	a5,a5,24
1000593a:	a029                	j	10005944 <RF_2G4_UpdateDesc_RxPkt+0x8a>
1000593c:	200027b7          	lui	a5,0x20002
10005940:	58078793          	addi	a5,a5,1408 # 20002580 <rf_2g4_rx_pkt_desc+0x10>
10005944:	20002737          	lui	a4,0x20002
10005948:	52470713          	addi	a4,a4,1316 # 20002524 <rf_2g4_mgr>
1000594c:	02570613          	addi	a2,a4,37
10005950:	c390                	sw	a2,0(a5)
10005952:	01174603          	lbu	a2,17(a4)
10005956:	4582                	lw	a1,0(sp)
10005958:	8dd1                	or	a1,a1,a2
1000595a:	4512                	lw	a0,4(sp)
1000595c:	8dc9                	or	a1,a1,a0
1000595e:	16fd                	addi	a3,a3,-1 # 1dffff <__ROM_SIZE+0x19ffff>
10005960:	06c2                	slli	a3,a3,0x10
10005962:	8ecd                	or	a3,a3,a1
10005964:	1006e693          	ori	a3,a3,256
10005968:	c3d4                	sw	a3,4(a5)
1000596a:	01f74703          	lbu	a4,31(a4)
1000596e:	ef1d                	bnez	a4,100059ac <RF_2G4_UpdateDesc_RxPkt+0xf2>
10005970:	07a1                	addi	a5,a5,8
10005972:	20002737          	lui	a4,0x20002
10005976:	52072703          	lw	a4,1312(a4) # 20002520 <rf_2g4_fifo>
1000597a:	c398                	sw	a4,0(a5)
1000597c:	20002737          	lui	a4,0x20002
10005980:	54472703          	lw	a4,1348(a4) # 20002544 <rf_2g4_mgr+0x20>
10005984:	8321                	srli	a4,a4,0x8
10005986:	0742                	slli	a4,a4,0x10
10005988:	4692                	lw	a3,4(sp)
1000598a:	8e55                	or	a2,a2,a3
1000598c:	8f51                	or	a4,a4,a2
1000598e:	4682                	lw	a3,0(sp)
10005990:	8f55                	or	a4,a4,a3
10005992:	8c59                	or	s0,s0,a4
10005994:	20046413          	ori	s0,s0,512
10005998:	c3c0                	sw	s0,4(a5)
1000599a:	43d8                	lw	a4,4(a5)
1000599c:	00876713          	ori	a4,a4,8
100059a0:	c3d8                	sw	a4,4(a5)
100059a2:	40c2                	lw	ra,16(sp)
100059a4:	4432                	lw	s0,12(sp)
100059a6:	44a2                	lw	s1,8(sp)
100059a8:	0151                	addi	sp,sp,20
100059aa:	8082                	ret
100059ac:	200026b7          	lui	a3,0x20002
100059b0:	54468693          	addi	a3,a3,1348 # 20002544 <rf_2g4_mgr+0x20>
100059b4:	c794                	sw	a3,8(a5)
100059b6:	177d                	addi	a4,a4,-1
100059b8:	0742                	slli	a4,a4,0x10
100059ba:	8dd9                	or	a1,a1,a4
100059bc:	c7cc                	sw	a1,12(a5)
100059be:	07c1                	addi	a5,a5,16
100059c0:	bf4d                	j	10005972 <RF_2G4_UpdateDesc_RxPkt+0xb8>
100059c2:	200027b7          	lui	a5,0x20002
100059c6:	57078793          	addi	a5,a5,1392 # 20002570 <rf_2g4_rx_pkt_desc>
100059ca:	20002737          	lui	a4,0x20002
100059ce:	52072703          	lw	a4,1312(a4) # 20002520 <rf_2g4_fifo>
100059d2:	cb98                	sw	a4,16(a5)
100059d4:	200026b7          	lui	a3,0x20002
100059d8:	52468693          	addi	a3,a3,1316 # 20002524 <rf_2g4_mgr>
100059dc:	52d8                	lw	a4,36(a3)
100059de:	8321                	srli	a4,a4,0x8
100059e0:	0742                	slli	a4,a4,0x10
100059e2:	8341                	srli	a4,a4,0x10
100059e4:	070e                	slli	a4,a4,0x3
100059e6:	177d                	addi	a4,a4,-1
100059e8:	0742                	slli	a4,a4,0x10
100059ea:	0116c683          	lbu	a3,17(a3)
100059ee:	8f55                	or	a4,a4,a3
100059f0:	8c59                	or	s0,s0,a4
100059f2:	4702                	lw	a4,0(sp)
100059f4:	8c59                	or	s0,s0,a4
100059f6:	4712                	lw	a4,4(sp)
100059f8:	8c59                	or	s0,s0,a4
100059fa:	cbc0                	sw	s0,20(a5)
100059fc:	07c1                	addi	a5,a5,16
100059fe:	bf71                	j	1000599a <RF_2G4_UpdateDesc_RxPkt+0xe0>

10005a00 <omw_svc_2g4_init>:
10005a00:	1151                	addi	sp,sp,-12
10005a02:	c406                	sw	ra,8(sp)
10005a04:	85aa                	mv	a1,a0
10005a06:	200027b7          	lui	a5,0x20002
10005a0a:	5b078793          	addi	a5,a5,1456 # 200025b0 <rf_2g4_thld>
10005a0e:	4709                	li	a4,2
10005a10:	00e78023          	sb	a4,0(a5)
10005a14:	00e780a3          	sb	a4,1(a5)
10005a18:	00e78123          	sb	a4,2(a5)
10005a1c:	00e781a3          	sb	a4,3(a5)
10005a20:	03b00613          	li	a2,59
10005a24:	20002537          	lui	a0,0x20002
10005a28:	52450513          	addi	a0,a0,1316 # 20002524 <rf_2g4_mgr>
10005a2c:	43d000ef          	jal	10006668 <memcpy>
10005a30:	3c2d                	jal	1000546a <cal_autolen_pkt_desc_offset>
10005a32:	40a2                	lw	ra,8(sp)
10005a34:	0131                	addi	sp,sp,12
10005a36:	8082                	ret

10005a38 <omw_rf_init>:
10005a38:	1151                	addi	sp,sp,-12
10005a3a:	c406                	sw	ra,8(sp)
10005a3c:	420006b7          	lui	a3,0x42000
10005a40:	6605                	lui	a2,0x1
10005a42:	70160793          	addi	a5,a2,1793 # 1701 <__STACK_SIZE+0x1301>
10005a46:	10f69023          	sh	a5,256(a3) # 42000100 <__StackTop+0x21ffc100>
10005a4a:	478d                	li	a5,3
10005a4c:	06f68023          	sb	a5,96(a3)
10005a50:	e08007b7          	lui	a5,0xe0800
10005a54:	43d8                	lw	a4,4(a5)
10005a56:	8355                	srli	a4,a4,0x15
10005a58:	00f77793          	andi	a5,a4,15
10005a5c:	4721                	li	a4,8
10005a5e:	8f1d                	sub	a4,a4,a5
10005a60:	e08015b7          	lui	a1,0xe0801
10005a64:	04b5c783          	lbu	a5,75(a1) # e080104b <__StackTop+0xc07fd04b>
10005a68:	0ff7f513          	zext.b	a0,a5
10005a6c:	0ff00793          	li	a5,255
10005a70:	00e797b3          	sll	a5,a5,a4
10005a74:	fff7c793          	not	a5,a5
10005a78:	8fe9                	and	a5,a5,a0
10005a7a:	4511                	li	a0,4
10005a7c:	00e51733          	sll	a4,a0,a4
10005a80:	8fd9                	or	a5,a5,a4
10005a82:	0ff7f793          	zext.b	a5,a5
10005a86:	04f585a3          	sb	a5,75(a1)
10005a8a:	0495c783          	lbu	a5,73(a1)
10005a8e:	0ff7f793          	zext.b	a5,a5
10005a92:	0017e793          	ori	a5,a5,1
10005a96:	04f584a3          	sb	a5,73(a1)
10005a9a:	02f00713          	li	a4,47
10005a9e:	0ce6a623          	sw	a4,204(a3)
10005aa2:	77fd                	lui	a5,0xfffff
10005aa4:	70078793          	addi	a5,a5,1792 # fffff700 <__StackTop+0xdfffb700>
10005aa8:	00f69423          	sh	a5,8(a3)
10005aac:	420017b7          	lui	a5,0x42001
10005ab0:	a0160613          	addi	a2,a2,-1535
10005ab4:	db90                	sw	a2,48(a5)
10005ab6:	0ca68723          	sb	a0,206(a3)
10005aba:	02c00713          	li	a4,44
10005abe:	10e79023          	sh	a4,256(a5) # 42001100 <__StackTop+0x21ffd100>
10005ac2:	24ad                	jal	10005d2c <RF_OnChip_Init>
10005ac4:	40a2                	lw	ra,8(sp)
10005ac6:	0131                	addi	sp,sp,12
10005ac8:	8082                	ret

10005aca <rf_get_ad_pll_counter>:
10005aca:	1131                	addi	sp,sp,-20
10005acc:	c806                	sw	ra,16(sp)
10005ace:	c622                	sw	s0,12(sp)
10005ad0:	c426                	sw	s1,8(sp)
10005ad2:	c02a                	sw	a0,0(sp)
10005ad4:	c22e                	sw	a1,4(sp)
10005ad6:	4415                	li	s0,5
10005ad8:	4481                	li	s1,0
10005ada:	400006b7          	lui	a3,0x40000
10005ade:	1846a783          	lw	a5,388(a3) # 40000184 <__StackTop+0x1fffc184>
10005ae2:	7741                	lui	a4,0xffff0
10005ae4:	8ff9                	and	a5,a5,a4
10005ae6:	4712                	lw	a4,4(sp)
10005ae8:	8fd9                	or	a5,a5,a4
10005aea:	18f6a223          	sw	a5,388(a3)
10005aee:	4502                	lw	a0,0(sp)
10005af0:	0fffc097          	auipc	ra,0xfffc
10005af4:	c90080e7          	jalr	-880(ra) # 20001780 <_rf_kvco_read_y>
10005af8:	94aa                	add	s1,s1,a0
10005afa:	147d                	addi	s0,s0,-1
10005afc:	fc79                	bnez	s0,10005ada <rf_get_ad_pll_counter+0x10>
10005afe:	4515                	li	a0,5
10005b00:	02a4d533          	divu	a0,s1,a0
10005b04:	40c2                	lw	ra,16(sp)
10005b06:	4432                	lw	s0,12(sp)
10005b08:	44a2                	lw	s1,8(sp)
10005b0a:	0151                	addi	sp,sp,20
10005b0c:	8082                	ret

10005b0e <omw_set_gpadc_busy>:
10005b0e:	c141                	beqz	a0,10005b8e <omw_set_gpadc_busy+0x80>
10005b10:	400806b7          	lui	a3,0x40080
10005b14:	1046a703          	lw	a4,260(a3) # 40080104 <__StackTop+0x2007c104>
10005b18:	200027b7          	lui	a5,0x20002
10005b1c:	64e7a023          	sw	a4,1600(a5) # 20002640 <bk_0x40080104>
10005b20:	42002737          	lui	a4,0x42002
10005b24:	4350                	lw	a2,4(a4)
10005b26:	200027b7          	lui	a5,0x20002
10005b2a:	64c7a223          	sw	a2,1604(a5) # 20002644 <bk_0x42002004>
10005b2e:	4710                	lw	a2,8(a4)
10005b30:	200027b7          	lui	a5,0x20002
10005b34:	64c7a423          	sw	a2,1608(a5) # 20002648 <bk_0x42002008>
10005b38:	471c                	lw	a5,8(a4)
10005b3a:	880005b7          	lui	a1,0x88000
10005b3e:	15fd                	addi	a1,a1,-1 # 87ffffff <__StackTop+0x67ffbfff>
10005b40:	8dfd                	and	a1,a1,a5
10005b42:	20002637          	lui	a2,0x20002
10005b46:	4d460613          	addi	a2,a2,1236 # 200024d4 <g_otp_cfg>
10005b4a:	421c                	lw	a5,0(a2)
10005b4c:	8bbd                	andi	a5,a5,15
10005b4e:	07ee                	slli	a5,a5,0x1b
10005b50:	8fcd                	or	a5,a5,a1
10005b52:	c71c                	sw	a5,8(a4)
10005b54:	1046a783          	lw	a5,260(a3)
10005b58:	fffc45b7          	lui	a1,0xfffc4
10005b5c:	15fd                	addi	a1,a1,-1 # fffc3fff <__StackTop+0xdffbffff>
10005b5e:	8dfd                	and	a1,a1,a5
10005b60:	00265783          	lhu	a5,2(a2)
10005b64:	8bbd                	andi	a5,a5,15
10005b66:	07ba                	slli	a5,a5,0xe
10005b68:	8fcd                	or	a5,a5,a1
10005b6a:	10f6a223          	sw	a5,260(a3)
10005b6e:	1046a783          	lw	a5,260(a3)
10005b72:	7679                	lui	a2,0xffffe
10005b74:	0ff60613          	addi	a2,a2,255 # ffffe0ff <__StackTop+0xdfffa0ff>
10005b78:	8ff1                	and	a5,a5,a2
10005b7a:	6007e793          	ori	a5,a5,1536
10005b7e:	10f6a223          	sw	a5,260(a3)
10005b82:	435c                	lw	a5,4(a4)
10005b84:	3017e793          	ori	a5,a5,769
10005b88:	c35c                	sw	a5,4(a4)
10005b8a:	4505                	li	a0,1
10005b8c:	8082                	ret
10005b8e:	200027b7          	lui	a5,0x20002
10005b92:	6487a703          	lw	a4,1608(a5) # 20002648 <bk_0x42002008>
10005b96:	420027b7          	lui	a5,0x42002
10005b9a:	c798                	sw	a4,8(a5)
10005b9c:	20002737          	lui	a4,0x20002
10005ba0:	64472703          	lw	a4,1604(a4) # 20002644 <bk_0x42002004>
10005ba4:	c3d8                	sw	a4,4(a5)
10005ba6:	200027b7          	lui	a5,0x20002
10005baa:	6407a703          	lw	a4,1600(a5) # 20002640 <bk_0x40080104>
10005bae:	400807b7          	lui	a5,0x40080
10005bb2:	10e7a223          	sw	a4,260(a5) # 40080104 <__StackTop+0x2007c104>
10005bb6:	bfd1                	j	10005b8a <omw_set_gpadc_busy+0x7c>

10005bb8 <omw_rf_set_tx_pwr_lvl>:
10005bb8:	200027b7          	lui	a5,0x20002
10005bbc:	66d78783          	lb	a5,1645(a5) # 2000266d <g_rf_cfg+0x9>
10005bc0:	953e                	add	a0,a0,a5
10005bc2:	57a5                	li	a5,-23
10005bc4:	00f55363          	bge	a0,a5,10005bca <omw_rf_set_tx_pwr_lvl+0x12>
10005bc8:	5525                	li	a0,-23
10005bca:	47b5                	li	a5,13
10005bcc:	00a7d363          	bge	a5,a0,10005bd2 <omw_rf_set_tx_pwr_lvl+0x1a>
10005bd0:	4535                	li	a0,13
10005bd2:	01750793          	addi	a5,a0,23
10005bd6:	0ff7f793          	zext.b	a5,a5
10005bda:	20002737          	lui	a4,0x20002
10005bde:	66674683          	lbu	a3,1638(a4) # 20002666 <g_rf_cfg+0x2>
10005be2:	01968593          	addi	a1,a3,25
10005be6:	0ff5f593          	zext.b	a1,a1
10005bea:	02100713          	li	a4,33
10005bee:	4601                	li	a2,0
10005bf0:	00f77d63          	bgeu	a4,a5,10005c0a <omw_rf_set_tx_pwr_lvl+0x52>
10005bf4:	fde78713          	addi	a4,a5,-34
10005bf8:	00171613          	slli	a2,a4,0x1
10005bfc:	20000737          	lui	a4,0x20000
10005c00:	63070713          	addi	a4,a4,1584 # 20000630 <rf_pwr_lvl_map_1>
10005c04:	9732                	add	a4,a4,a2
10005c06:	00075603          	lhu	a2,0(a4)
10005c0a:	00561713          	slli	a4,a2,0x5
10005c0e:	80077713          	andi	a4,a4,-2048
10005c12:	03f67613          	andi	a2,a2,63
10005c16:	8e59                	or	a2,a2,a4
10005c18:	00168713          	addi	a4,a3,1
10005c1c:	072e                	slli	a4,a4,0xb
10005c1e:	06be                	slli	a3,a3,0xf
10005c20:	8ecd                	or	a3,a3,a1
10005c22:	8ed9                	or	a3,a3,a4
10005c24:	00c68733          	add	a4,a3,a2
10005c28:	00179693          	slli	a3,a5,0x1
10005c2c:	200007b7          	lui	a5,0x20000
10005c30:	5e478793          	addi	a5,a5,1508 # 200005e4 <rf_pwr_lvl_map_0>
10005c34:	97b6                	add	a5,a5,a3
10005c36:	0007d783          	lhu	a5,0(a5)
10005c3a:	420026b7          	lui	a3,0x42002
10005c3e:	08c6a583          	lw	a1,140(a3) # 4200208c <__StackTop+0x21ffe08c>
10005c42:	03f7f613          	andi	a2,a5,63
10005c46:	fffc0537          	lui	a0,0xfffc0
10005c4a:	7c050513          	addi	a0,a0,1984 # fffc07c0 <__StackTop+0xdffbc7c0>
10005c4e:	8de9                	and	a1,a1,a0
10005c50:	8e4d                	or	a2,a2,a1
10005c52:	0796                	slli	a5,a5,0x5
10005c54:	8007f793          	andi	a5,a5,-2048
10005c58:	8fd1                	or	a5,a5,a2
10005c5a:	08f6a623          	sw	a5,140(a3)
10005c5e:	469c                	lw	a5,8(a3)
10005c60:	fff80637          	lui	a2,0xfff80
10005c64:	7c060613          	addi	a2,a2,1984 # fff807c0 <__StackTop+0xdff7c7c0>
10005c68:	8ff1                	and	a5,a5,a2
10005c6a:	8fd9                	or	a5,a5,a4
10005c6c:	c69c                	sw	a5,8(a3)
10005c6e:	200007b7          	lui	a5,0x20000
10005c72:	54c78793          	addi	a5,a5,1356 # 2000054c <rf_common_desc_tx_setfreq>
10005c76:	00b75693          	srli	a3,a4,0xb
10005c7a:	8abd                	andi	a3,a3,15
10005c7c:	06ce                	slli	a3,a3,0x13
10005c7e:	5bcc                	lw	a1,52(a5)
10005c80:	ff010637          	lui	a2,0xff010
10005c84:	167d                	addi	a2,a2,-1 # ff00ffff <__StackTop+0xdf00bfff>
10005c86:	8df1                	and	a1,a1,a2
10005c88:	8ecd                	or	a3,a3,a1
10005c8a:	dbd4                	sw	a3,52(a5)
10005c8c:	00f75693          	srli	a3,a4,0xf
10005c90:	8a85                	andi	a3,a3,1
10005c92:	06de                	slli	a3,a3,0x17
10005c94:	5fcc                	lw	a1,60(a5)
10005c96:	8df1                	and	a1,a1,a2
10005c98:	8ecd                	or	a3,a3,a1
10005c9a:	dfd4                	sw	a3,60(a5)
10005c9c:	000706b7          	lui	a3,0x70
10005ca0:	8f75                	and	a4,a4,a3
10005ca2:	43f4                	lw	a3,68(a5)
10005ca4:	8e75                	and	a2,a2,a3
10005ca6:	8f51                	or	a4,a4,a2
10005ca8:	c3f8                	sw	a4,68(a5)
10005caa:	4501                	li	a0,0
10005cac:	8082                	ret

10005cae <PMU_OnChip_Init>:
10005cae:	1151                	addi	sp,sp,-12
10005cb0:	c406                	sw	ra,8(sp)
10005cb2:	21a5                	jal	1000611a <omw_rf_cal>
10005cb4:	400807b7          	lui	a5,0x40080
10005cb8:	1107a703          	lw	a4,272(a5) # 40080110 <__StackTop+0x2007c110>
10005cbc:	00776713          	ori	a4,a4,7
10005cc0:	10e7a823          	sw	a4,272(a5)
10005cc4:	6725                	lui	a4,0x9
10005cc6:	64270713          	addi	a4,a4,1602 # 9642 <group.c.51d00fb9+0x3f9>
10005cca:	d3b8                	sw	a4,96(a5)
10005ccc:	6719                	lui	a4,0x6
10005cce:	bab70713          	addi	a4,a4,-1109 # 5bab <__RAM_SIZE+0x1bab>
10005cd2:	10e7a623          	sw	a4,268(a5)
10005cd6:	21290737          	lui	a4,0x21290
10005cda:	177d                	addi	a4,a4,-1 # 2128ffff <__StackTop+0x128bfff>
10005cdc:	c798                	sw	a4,8(a5)
10005cde:	1107a703          	lw	a4,272(a5)
10005ce2:	ff0386b7          	lui	a3,0xff038
10005ce6:	7ff68693          	addi	a3,a3,2047 # ff0387ff <__StackTop+0xdf0347ff>
10005cea:	8f75                	and	a4,a4,a3
10005cec:	00d046b7          	lui	a3,0xd04
10005cf0:	8f55                	or	a4,a4,a3
10005cf2:	10e7a823          	sw	a4,272(a5)
10005cf6:	40a2                	lw	ra,8(sp)
10005cf8:	0131                	addi	sp,sp,12
10005cfa:	8082                	ret

10005cfc <Radio_OnChip_Set_Freq_Sw>:
10005cfc:	0505                	addi	a0,a0,1
10005cfe:	4719                	li	a4,6
10005d00:	02e547b3          	div	a5,a0,a4
10005d04:	0c878793          	addi	a5,a5,200
10005d08:	07d2                	slli	a5,a5,0x14
10005d0a:	02e56533          	rem	a0,a0,a4
10005d0e:	0002b737          	lui	a4,0x2b
10005d12:	aaa70713          	addi	a4,a4,-1366 # 2aaaa <hal_clock.c.08a0a252+0xe2ea>
10005d16:	02e50533          	mul	a0,a0,a4
10005d1a:	8fc9                	or	a5,a5,a0
10005d1c:	8385                	srli	a5,a5,0x1
10005d1e:	80000737          	lui	a4,0x80000
10005d22:	8fd9                	or	a5,a5,a4
10005d24:	42001737          	lui	a4,0x42001
10005d28:	d35c                	sw	a5,36(a4)
10005d2a:	8082                	ret

10005d2c <RF_OnChip_Init>:
10005d2c:	fcc10113          	addi	sp,sp,-52
10005d30:	d806                	sw	ra,48(sp)
10005d32:	d622                	sw	s0,44(sp)
10005d34:	d426                	sw	s1,40(sp)
10005d36:	0fffc097          	auipc	ra,0xfffc
10005d3a:	da6080e7          	jalr	-602(ra) # 20001adc <RF_OnChip_Base_Init>
10005d3e:	200025b7          	lui	a1,0x20002
10005d42:	66458593          	addi	a1,a1,1636 # 20002664 <g_rf_cfg>
10005d46:	0025c703          	lbu	a4,2(a1)
10005d4a:	20000537          	lui	a0,0x20000
10005d4e:	4ac50513          	addi	a0,a0,1196 # 200004ac <rf_common_desc_rftx_on>
10005d52:	4154                	lw	a3,4(a0)
10005d54:	ff0107b7          	lui	a5,0xff010
10005d58:	17fd                	addi	a5,a5,-1 # ff00ffff <__StackTop+0xdf00bfff>
10005d5a:	8efd                	and	a3,a3,a5
10005d5c:	01970613          	addi	a2,a4,25 # 42001019 <__StackTop+0x21ffd019>
10005d60:	0ff67613          	zext.b	a2,a2
10005d64:	0642                	slli	a2,a2,0x10
10005d66:	8ed1                	or	a3,a3,a2
10005d68:	c154                	sw	a3,4(a0)
10005d6a:	20000637          	lui	a2,0x20000
10005d6e:	49c60613          	addi	a2,a2,1180 # 2000049c <rf_common_desc_rftx_off>
10005d72:	4254                	lw	a3,4(a2)
10005d74:	8efd                	and	a3,a3,a5
10005d76:	0055c503          	lbu	a0,5(a1)
10005d7a:	0542                	slli	a0,a0,0x10
10005d7c:	8ec9                	or	a3,a3,a0
10005d7e:	c254                	sw	a3,4(a2)
10005d80:	20000537          	lui	a0,0x20000
10005d84:	54c50613          	addi	a2,a0,1356 # 2000054c <rf_common_desc_tx_setfreq>
10005d88:	4674                	lw	a3,76(a2)
10005d8a:	8efd                	and	a3,a3,a5
10005d8c:	0065c303          	lbu	t1,6(a1)
10005d90:	0342                	slli	t1,t1,0x10
10005d92:	0066e6b3          	or	a3,a3,t1
10005d96:	c674                	sw	a3,76(a2)
10005d98:	00170393          	addi	t2,a4,1
10005d9c:	0ff3f693          	zext.b	a3,t2
10005da0:	03462303          	lw	t1,52(a2)
10005da4:	00f37333          	and	t1,t1,a5
10005da8:	00168293          	addi	t0,a3,1 # d04001 <__ROM_SIZE+0xcc4001>
10005dac:	02ce                	slli	t0,t0,0x13
10005dae:	00536333          	or	t1,t1,t0
10005db2:	02662a23          	sw	t1,52(a2)
10005db6:	03c62283          	lw	t0,60(a2)
10005dba:	00f2f2b3          	and	t0,t0,a5
10005dbe:	01769413          	slli	s0,a3,0x17
10005dc2:	00ff0337          	lui	t1,0xff0
10005dc6:	00647433          	and	s0,s0,t1
10005dca:	0082e2b3          	or	t0,t0,s0
10005dce:	02562e23          	sw	t0,60(a2)
10005dd2:	04462283          	lw	t0,68(a2)
10005dd6:	00f2f2b3          	and	t0,t0,a5
10005dda:	8285                	srli	a3,a3,0x1
10005ddc:	06c2                	slli	a3,a3,0x10
10005dde:	00d2e6b3          	or	a3,t0,a3
10005de2:	c274                	sw	a3,68(a2)
10005de4:	200006b7          	lui	a3,0x20000
10005de8:	4bc68693          	addi	a3,a3,1212 # 200004bc <rf_common_desc_rx_setfreq>
10005dec:	0346a283          	lw	t0,52(a3)
10005df0:	00f2f2b3          	and	t0,t0,a5
10005df4:	03ce                	slli	t2,t2,0x13
10005df6:	0072e2b3          	or	t0,t0,t2
10005dfa:	0256aa23          	sw	t0,52(a3)
10005dfe:	03c6a283          	lw	t0,60(a3)
10005e02:	00f2f2b3          	and	t0,t0,a5
10005e06:	01771393          	slli	t2,a4,0x17
10005e0a:	0063f3b3          	and	t2,t2,t1
10005e0e:	0072e2b3          	or	t0,t0,t2
10005e12:	0256ae23          	sw	t0,60(a3)
10005e16:	0446a283          	lw	t0,68(a3)
10005e1a:	00f2f2b3          	and	t0,t0,a5
10005e1e:	00175393          	srli	t2,a4,0x1
10005e22:	03c2                	slli	t2,t2,0x10
10005e24:	0072e2b3          	or	t0,t0,t2
10005e28:	0456a223          	sw	t0,68(a3)
10005e2c:	1779                	addi	a4,a4,-2
10005e2e:	0ff77713          	zext.b	a4,a4
10005e32:	200006b7          	lui	a3,0x20000
10005e36:	47c68693          	addi	a3,a3,1148 # 2000047c <rf_common_desc_rfrx_on>
10005e3a:	00c6a283          	lw	t0,12(a3)
10005e3e:	00f2f2b3          	and	t0,t0,a5
10005e42:	01771393          	slli	t2,a4,0x17
10005e46:	0063f3b3          	and	t2,t2,t1
10005e4a:	0072e2b3          	or	t0,t0,t2
10005e4e:	0056a623          	sw	t0,12(a3)
10005e52:	0146a283          	lw	t0,20(a3)
10005e56:	00f2f2b3          	and	t0,t0,a5
10005e5a:	8305                	srli	a4,a4,0x1
10005e5c:	0742                	slli	a4,a4,0x10
10005e5e:	00e2e733          	or	a4,t0,a4
10005e62:	cad8                	sw	a4,20(a3)
10005e64:	0035c703          	lbu	a4,3(a1)
10005e68:	200006b7          	lui	a3,0x20000
10005e6c:	45c68693          	addi	a3,a3,1116 # 2000045c <rf_common_desc_rfrx_off>
10005e70:	42cc                	lw	a1,4(a3)
10005e72:	8dfd                	and	a1,a1,a5
10005e74:	01771293          	slli	t0,a4,0x17
10005e78:	0062f333          	and	t1,t0,t1
10005e7c:	0065e333          	or	t1,a1,t1
10005e80:	0066a223          	sw	t1,4(a3)
10005e84:	46cc                	lw	a1,12(a3)
10005e86:	8fed                	and	a5,a5,a1
10005e88:	8305                	srli	a4,a4,0x1
10005e8a:	0742                	slli	a4,a4,0x10
10005e8c:	8f5d                	or	a4,a4,a5
10005e8e:	c6d8                	sw	a4,12(a3)
10005e90:	42001737          	lui	a4,0x42001
10005e94:	4b3c                	lw	a5,80(a4)
10005e96:	0207e793          	ori	a5,a5,32
10005e9a:	cb3c                	sw	a5,80(a4)
10005e9c:	6785                	lui	a5,0x1
10005e9e:	40778793          	addi	a5,a5,1031 # 1407 <__STACK_SIZE+0x1007>
10005ea2:	02f11223          	sh	a5,36(sp)
10005ea6:	02100793          	li	a5,33
10005eaa:	02f10323          	sb	a5,38(sp)
10005eae:	420027b7          	lui	a5,0x42002
10005eb2:	60600713          	li	a4,1542
10005eb6:	cbd8                	sw	a4,20(a5)
10005eb8:	400006b7          	lui	a3,0x40000
10005ebc:	1846a783          	lw	a5,388(a3) # 40000184 <__StackTop+0x1fffc184>
10005ec0:	7701                	lui	a4,0xfffe0
10005ec2:	8ff9                	and	a5,a5,a4
10005ec4:	6741                	lui	a4,0x10
10005ec6:	20070713          	addi	a4,a4,512 # 10200 <driver_flash.c.bd69ea04+0x2a7>
10005eca:	8fd9                	or	a5,a5,a4
10005ecc:	18f6a223          	sw	a5,388(a3)
10005ed0:	8660b7b7          	lui	a5,0x8660b
10005ed4:	53878793          	addi	a5,a5,1336 # 8660b538 <__StackTop+0x66607538>
10005ed8:	c21c                	sw	a5,0(a2)
10005eda:	54c50513          	addi	a0,a0,1356
10005ede:	0fffc097          	auipc	ra,0xfffc
10005ee2:	93e080e7          	jalr	-1730(ra) # 2000181c <start_await_dma>
10005ee6:	200027b7          	lui	a5,0x20002
10005eea:	65078793          	addi	a5,a5,1616 # 20002650 <g_hp>
10005eee:	cc3e                	sw	a5,24(sp)
10005ef0:	105c                	addi	a5,sp,36
10005ef2:	ce3e                	sw	a5,28(sp)
10005ef4:	6785                	lui	a5,0x1
10005ef6:	80078793          	addi	a5,a5,-2048 # 800 <__STACK_SIZE+0x400>
10005efa:	d03e                	sw	a5,32(sp)
10005efc:	a29d                	j	10006062 <RF_OnChip_Init+0x336>
10005efe:	4789                	li	a5,2
10005f00:	4702                	lw	a4,0(sp)
10005f02:	12e7c463          	blt	a5,a4,1000602a <RF_OnChip_Init+0x2fe>
10005f06:	47f2                	lw	a5,28(sp)
10005f08:	0007c503          	lbu	a0,0(a5)
10005f0c:	3bc5                	jal	10005cfc <Radio_OnChip_Set_Freq_Sw>
10005f0e:	42002437          	lui	s0,0x42002
10005f12:	00042c23          	sw	zero,24(s0) # 42002018 <__StackTop+0x21ffe018>
10005f16:	4785                	li	a5,1
10005f18:	cc1c                	sw	a5,24(s0)
10005f1a:	470d                	li	a4,3
10005f1c:	cc18                	sw	a4,24(s0)
10005f1e:	cc1c                	sw	a5,24(s0)
10005f20:	0c800513          	li	a0,200
10005f24:	0fffb097          	auipc	ra,0xfffb
10005f28:	16c080e7          	jalr	364(ra) # 20001090 <delay_us>
10005f2c:	4c5c                	lw	a5,28(s0)
10005f2e:	0002c737          	lui	a4,0x2c
10005f32:	8fd9                	or	a5,a5,a4
10005f34:	cc5c                	sw	a5,28(s0)
10005f36:	67a5                	lui	a5,0x9
10005f38:	80278793          	addi	a5,a5,-2046 # 8802 <lamp.c.529b4077+0x712>
10005f3c:	0cf42a23          	sw	a5,212(s0)
10005f40:	4c5c                	lw	a5,28(s0)
10005f42:	83b9                	srli	a5,a5,0xe
10005f44:	8b8d                	andi	a5,a5,3
10005f46:	5702                	lw	a4,32(sp)
10005f48:	00f714b3          	sll	s1,a4,a5
10005f4c:	01049713          	slli	a4,s1,0x10
10005f50:	8341                	srli	a4,a4,0x10
10005f52:	19c00593          	li	a1,412
10005f56:	c23a                	sw	a4,4(sp)
10005f58:	853a                	mv	a0,a4
10005f5a:	3e85                	jal	10005aca <rf_get_ad_pll_counter>
10005f5c:	c42a                	sw	a0,8(sp)
10005f5e:	26400593          	li	a1,612
10005f62:	4512                	lw	a0,4(sp)
10005f64:	369d                	jal	10005aca <rf_get_ad_pll_counter>
10005f66:	4c5c                	lw	a5,28(s0)
10005f68:	7701                	lui	a4,0xfffe0
10005f6a:	177d                	addi	a4,a4,-1 # fffdffff <__StackTop+0xdffdbfff>
10005f6c:	8ff9                	and	a5,a5,a4
10005f6e:	cc5c                	sw	a5,28(s0)
10005f70:	67a5                	lui	a5,0x9
10005f72:	81978793          	addi	a5,a5,-2023 # 8819 <lamp.c.529b4077+0x729>
10005f76:	0cf42a23          	sw	a5,212(s0)
10005f7a:	47a2                	lw	a5,8(sp)
10005f7c:	8d1d                	sub	a0,a0,a5
10005f7e:	00151793          	slli	a5,a0,0x1
10005f82:	953e                	add	a0,a0,a5
10005f84:	050a                	slli	a0,a0,0x2
10005f86:	00549713          	slli	a4,s1,0x5
10005f8a:	8f05                	sub	a4,a4,s1
10005f8c:	070a                	slli	a4,a4,0x2
10005f8e:	9726                	add	a4,a4,s1
10005f90:	02a75733          	divu	a4,a4,a0
10005f94:	4329                	li	t1,10
10005f96:	026777b3          	remu	a5,a4,t1
10005f9a:	0057b793          	sltiu	a5,a5,5
10005f9e:	0017c793          	xori	a5,a5,1
10005fa2:	02675733          	divu	a4,a4,t1
10005fa6:	973e                	add	a4,a4,a5
10005fa8:	0ff77713          	zext.b	a4,a4
10005fac:	4462                	lw	s0,24(sp)
10005fae:	85a2                	mv	a1,s0
10005fb0:	00e40123          	sb	a4,2(s0)
10005fb4:	0fa00793          	li	a5,250
10005fb8:	02f487b3          	mul	a5,s1,a5
10005fbc:	02a7d7b3          	divu	a5,a5,a0
10005fc0:	0267f6b3          	remu	a3,a5,t1
10005fc4:	0056b693          	sltiu	a3,a3,5
10005fc8:	0016c693          	xori	a3,a3,1
10005fcc:	0267d7b3          	divu	a5,a5,t1
10005fd0:	97b6                	add	a5,a5,a3
10005fd2:	0ff7f693          	zext.b	a3,a5
10005fd6:	00d40023          	sb	a3,0(s0)
10005fda:	1f400793          	li	a5,500
10005fde:	02f487b3          	mul	a5,s1,a5
10005fe2:	02a7d7b3          	divu	a5,a5,a0
10005fe6:	0267f633          	remu	a2,a5,t1
10005fea:	00563613          	sltiu	a2,a2,5
10005fee:	00164613          	xori	a2,a2,1
10005ff2:	0267d7b3          	divu	a5,a5,t1
10005ff6:	97b2                	add	a5,a5,a2
10005ff8:	0ff7f793          	zext.b	a5,a5
10005ffc:	00f400a3          	sb	a5,1(s0)
10006000:	fc068613          	addi	a2,a3,-64
10006004:	0ff67613          	zext.b	a2,a2
10006008:	03f00513          	li	a0,63
1000600c:	eec569e3          	bltu	a0,a2,10005efe <RF_OnChip_Init+0x1d2>
10006010:	4632                	lw	a2,12(sp)
10006012:	96b2                	add	a3,a3,a2
10006014:	c636                	sw	a3,12(sp)
10006016:	46c2                	lw	a3,16(sp)
10006018:	97b6                	add	a5,a5,a3
1000601a:	c83e                	sw	a5,16(sp)
1000601c:	47d2                	lw	a5,20(sp)
1000601e:	97ba                	add	a5,a5,a4
10006020:	ca3e                	sw	a5,20(sp)
10006022:	4782                	lw	a5,0(sp)
10006024:	0785                	addi	a5,a5,1
10006026:	c03e                	sw	a5,0(sp)
10006028:	bdd9                	j	10005efe <RF_OnChip_Init+0x1d2>
1000602a:	478d                	li	a5,3
1000602c:	4732                	lw	a4,12(sp)
1000602e:	02f75733          	divu	a4,a4,a5
10006032:	00e58023          	sb	a4,0(a1)
10006036:	4742                	lw	a4,16(sp)
10006038:	02f75733          	divu	a4,a4,a5
1000603c:	00e580a3          	sb	a4,1(a1)
10006040:	4752                	lw	a4,20(sp)
10006042:	02f757b3          	divu	a5,a4,a5
10006046:	00f58123          	sb	a5,2(a1)
1000604a:	47e2                	lw	a5,24(sp)
1000604c:	078d                	addi	a5,a5,3
1000604e:	cc3e                	sw	a5,24(sp)
10006050:	4772                	lw	a4,28(sp)
10006052:	0705                	addi	a4,a4,1
10006054:	ce3a                	sw	a4,28(sp)
10006056:	20002737          	lui	a4,0x20002
1000605a:	65970713          	addi	a4,a4,1625 # 20002659 <g_hp+0x9>
1000605e:	00e78763          	beq	a5,a4,1000606c <RF_OnChip_Init+0x340>
10006062:	c002                	sw	zero,0(sp)
10006064:	ca02                	sw	zero,20(sp)
10006066:	c802                	sw	zero,16(sp)
10006068:	c602                	sw	zero,12(sp)
1000606a:	bd71                	j	10005f06 <RF_OnChip_Init+0x1da>
1000606c:	20000537          	lui	a0,0x20000
10006070:	49c50513          	addi	a0,a0,1180 # 2000049c <rf_common_desc_rftx_off>
10006074:	0fffb097          	auipc	ra,0xfffb
10006078:	7a8080e7          	jalr	1960(ra) # 2000181c <start_await_dma>
1000607c:	40000737          	lui	a4,0x40000
10006080:	18472783          	lw	a5,388(a4) # 40000184 <__StackTop+0x1fffc184>
10006084:	7681                	lui	a3,0xfffe0
10006086:	8ff5                	and	a5,a5,a3
10006088:	2007e793          	ori	a5,a5,512
1000608c:	18f72223          	sw	a5,388(a4)
10006090:	420027b7          	lui	a5,0x42002
10006094:	471d                	li	a4,7
10006096:	cbd8                	sw	a4,20(a5)
10006098:	0fffb097          	auipc	ra,0xfffb
1000609c:	738080e7          	jalr	1848(ra) # 200017d0 <trigger_gpadc_temp_sampling>
100060a0:	4529                	li	a0,10
100060a2:	0fffb097          	auipc	ra,0xfffb
100060a6:	fee080e7          	jalr	-18(ra) # 20001090 <delay_us>
100060aa:	400407b7          	lui	a5,0x40040
100060ae:	57f8                	lw	a4,108(a5)
100060b0:	200027b7          	lui	a5,0x20002
100060b4:	66e78623          	sb	a4,1644(a5) # 2000266c <g_rf_cfg+0x8>
100060b8:	2829                	jal	100060d2 <disable_gpadc>
100060ba:	0fffc097          	auipc	ra,0xfffc
100060be:	adc080e7          	jalr	-1316(ra) # 20001b96 <RF_OnChip_Cali_Cfg>
100060c2:	4501                	li	a0,0
100060c4:	3cd5                	jal	10005bb8 <omw_rf_set_tx_pwr_lvl>
100060c6:	50c2                	lw	ra,48(sp)
100060c8:	5432                	lw	s0,44(sp)
100060ca:	54a2                	lw	s1,40(sp)
100060cc:	03410113          	addi	sp,sp,52
100060d0:	8082                	ret

100060d2 <disable_gpadc>:
100060d2:	420027b7          	lui	a5,0x42002
100060d6:	0e87a703          	lw	a4,232(a5) # 420020e8 <__StackTop+0x21ffe0e8>
100060da:	9b79                	andi	a4,a4,-2
100060dc:	0ee7a423          	sw	a4,232(a5)
100060e0:	40040737          	lui	a4,0x40040
100060e4:	00072023          	sw	zero,0(a4) # 40040000 <__StackTop+0x2003c000>
100060e8:	43d8                	lw	a4,4(a5)
100060ea:	9b79                	andi	a4,a4,-2
100060ec:	c3d8                	sw	a4,4(a5)
100060ee:	8082                	ret

100060f0 <get_vtrim>:
100060f0:	c609                	beqz	a2,100060fa <get_vtrim+0xa>
100060f2:	479d                	li	a5,7
100060f4:	00a7d363          	bge	a5,a0,100060fa <get_vtrim+0xa>
100060f8:	1541                	addi	a0,a0,-16
100060fa:	952e                	add	a0,a0,a1
100060fc:	00c54663          	blt	a0,a2,10006108 <get_vtrim+0x18>
10006100:	063d                	addi	a2,a2,15
10006102:	00c55363          	bge	a0,a2,10006108 <get_vtrim+0x18>
10006106:	862a                	mv	a2,a0
10006108:	0641                	addi	a2,a2,16
1000610a:	41f65513          	srai	a0,a2,0x1f
1000610e:	8171                	srli	a0,a0,0x1c
10006110:	962a                	add	a2,a2,a0
10006112:	8a3d                	andi	a2,a2,15
10006114:	40a60533          	sub	a0,a2,a0
10006118:	8082                	ret

1000611a <omw_rf_cal>:
1000611a:	1131                	addi	sp,sp,-20
1000611c:	c806                	sw	ra,16(sp)
1000611e:	c622                	sw	s0,12(sp)
10006120:	c426                	sw	s1,8(sp)
10006122:	200027b7          	lui	a5,0x20002
10006126:	5037c703          	lbu	a4,1283(a5) # 20002503 <g_otp_cfg+0x2f>
1000612a:	8b3d                	andi	a4,a4,15
1000612c:	479d                	li	a5,7
1000612e:	0ee7fb63          	bgeu	a5,a4,10006224 <omw_rf_cal+0x10a>
10006132:	ff070793          	addi	a5,a4,-16
10006136:	0ff7f693          	zext.b	a3,a5
1000613a:	200025b7          	lui	a1,0x20002
1000613e:	66458593          	addi	a1,a1,1636 # 20002664 <g_rf_cfg>
10006142:	00f585a3          	sb	a5,11(a1)
10006146:	1755                	addi	a4,a4,-11
10006148:	0ff77613          	zext.b	a2,a4
1000614c:	00c581a3          	sb	a2,3(a1)
10006150:	0f000713          	li	a4,240
10006154:	0ec77463          	bgeu	a4,a2,1000623c <omw_rf_cal+0x122>
10006158:	4701                	li	a4,0
1000615a:	20002637          	lui	a2,0x20002
1000615e:	66e60323          	sb	a4,1638(a2) # 20002666 <g_rf_cfg+0x2>
10006162:	00378713          	addi	a4,a5,3
10006166:	0706                	slli	a4,a4,0x1
10006168:	0ff77713          	zext.b	a4,a4
1000616c:	0f000613          	li	a2,240
10006170:	4581                	li	a1,0
10006172:	00e66963          	bltu	a2,a4,10006184 <omw_rf_cal+0x6a>
10006176:	85ba                	mv	a1,a4
10006178:	467d                	li	a2,31
1000617a:	00e67363          	bgeu	a2,a4,10006180 <omw_rf_cal+0x66>
1000617e:	45fd                	li	a1,31
10006180:	0ff5f593          	zext.b	a1,a1
10006184:	20002637          	lui	a2,0x20002
10006188:	66460613          	addi	a2,a2,1636 # 20002664 <g_rf_cfg>
1000618c:	00b60223          	sb	a1,4(a2)
10006190:	00169713          	slli	a4,a3,0x1
10006194:	0ff77713          	zext.b	a4,a4
10006198:	00770693          	addi	a3,a4,7
1000619c:	00d602a3          	sb	a3,5(a2)
100061a0:	07b1                	addi	a5,a5,12
100061a2:	0786                	slli	a5,a5,0x1
100061a4:	00f60323          	sb	a5,6(a2)
100061a8:	0715                	addi	a4,a4,5
100061aa:	00e603a3          	sb	a4,7(a2)
100061ae:	200027b7          	lui	a5,0x20002
100061b2:	5007a783          	lw	a5,1280(a5) # 20002500 <g_otp_cfg+0x2c>
100061b6:	83d1                	srli	a5,a5,0x14
100061b8:	8bbd                	andi	a5,a5,15
100061ba:	471d                	li	a4,7
100061bc:	08f77863          	bgeu	a4,a5,1000624c <omw_rf_cal+0x132>
100061c0:	17c1                	addi	a5,a5,-16
100061c2:	01879493          	slli	s1,a5,0x18
100061c6:	84e1                	srai	s1,s1,0x18
100061c8:	20002437          	lui	s0,0x20002
100061cc:	66440413          	addi	s0,s0,1636 # 20002664 <g_rf_cfg>
100061d0:	00940523          	sb	s1,10(s0)
100061d4:	200027b7          	lui	a5,0x20002
100061d8:	4d478793          	addi	a5,a5,1236 # 200024d4 <g_otp_cfg>
100061dc:	c03e                	sw	a5,0(sp)
100061de:	4398                	lw	a4,0(a5)
100061e0:	4601                	li	a2,0
100061e2:	85a6                	mv	a1,s1
100061e4:	c23a                	sw	a4,4(sp)
100061e6:	00f77513          	andi	a0,a4,15
100061ea:	3719                	jal	100060f0 <get_vtrim>
100061ec:	00a40023          	sb	a0,0(s0)
100061f0:	4712                	lw	a4,4(sp)
100061f2:	01075513          	srli	a0,a4,0x10
100061f6:	5661                	li	a2,-8
100061f8:	85a6                	mv	a1,s1
100061fa:	893d                	andi	a0,a0,15
100061fc:	3dd5                	jal	100060f0 <get_vtrim>
100061fe:	00a400a3          	sb	a0,1(s0)
10006202:	478d                	li	a5,3
10006204:	00f404a3          	sb	a5,9(s0)
10006208:	4782                	lw	a5,0(sp)
1000620a:	5bd0                	lw	a2,52(a5)
1000620c:	0652                	slli	a2,a2,0x14
1000620e:	8251                	srli	a2,a2,0x14
10006210:	100077b7          	lui	a5,0x10007
10006214:	3a078793          	addi	a5,a5,928 # 100073a0 <rssi_thresholds>
10006218:	00c78593          	addi	a1,a5,12
1000621c:	4501                	li	a0,0
1000621e:	470d                	li	a4,3
10006220:	4305                	li	t1,1
10006222:	a825                	j	1000625a <omw_rf_cal+0x140>
10006224:	200025b7          	lui	a1,0x20002
10006228:	66458593          	addi	a1,a1,1636 # 20002664 <g_rf_cfg>
1000622c:	00e585a3          	sb	a4,11(a1)
10006230:	87ba                	mv	a5,a4
10006232:	86ba                	mv	a3,a4
10006234:	00570613          	addi	a2,a4,5
10006238:	00c581a3          	sb	a2,3(a1)
1000623c:	8732                	mv	a4,a2
1000623e:	45bd                	li	a1,15
10006240:	00c5f363          	bgeu	a1,a2,10006246 <omw_rf_cal+0x12c>
10006244:	473d                	li	a4,15
10006246:	0ff77713          	zext.b	a4,a4
1000624a:	bf01                	j	1000615a <omw_rf_cal+0x40>
1000624c:	01879493          	slli	s1,a5,0x18
10006250:	84e1                	srai	s1,s1,0x18
10006252:	bf9d                	j	100061c8 <omw_rf_cal+0xae>
10006254:	0789                	addi	a5,a5,2
10006256:	00b78b63          	beq	a5,a1,1000626c <omw_rf_cal+0x152>
1000625a:	0007d683          	lhu	a3,0(a5)
1000625e:	fed64be3          	blt	a2,a3,10006254 <omw_rf_cal+0x13a>
10006262:	177d                	addi	a4,a4,-1
10006264:	0762                	slli	a4,a4,0x18
10006266:	8761                	srai	a4,a4,0x18
10006268:	851a                	mv	a0,t1
1000626a:	b7ed                	j	10006254 <omw_rf_cal+0x13a>
1000626c:	c509                	beqz	a0,10006276 <omw_rf_cal+0x15c>
1000626e:	200027b7          	lui	a5,0x20002
10006272:	66e786a3          	sb	a4,1645(a5) # 2000266d <g_rf_cfg+0x9>
10006276:	40c2                	lw	ra,16(sp)
10006278:	4432                	lw	s0,12(sp)
1000627a:	44a2                	lw	s1,8(sp)
1000627c:	0151                	addi	sp,sp,20
1000627e:	8082                	ret

10006280 <rf_private_2g4_channel_width>:
10006280:	87aa                	mv	a5,a0
10006282:	4709                	li	a4,2
10006284:	00e50d63          	beq	a0,a4,1000629e <rf_private_2g4_channel_width+0x1e>
10006288:	470d                	li	a4,3
1000628a:	4505                	li	a0,1
1000628c:	00e78663          	beq	a5,a4,10006298 <rf_private_2g4_channel_width+0x18>
10006290:	4705                	li	a4,1
10006292:	4501                	li	a0,0
10006294:	00e78363          	beq	a5,a4,1000629a <rf_private_2g4_channel_width+0x1a>
10006298:	8082                	ret
1000629a:	4551                	li	a0,20
1000629c:	8082                	ret
1000629e:	4515                	li	a0,5
100062a0:	bfe5                	j	10006298 <rf_private_2g4_channel_width+0x18>

100062a2 <rf_private_2g4_white_init>:
100062a2:	4789                	li	a5,2
100062a4:	08f50563          	beq	a0,a5,1000632e <rf_private_2g4_white_init+0x8c>
100062a8:	02a7e663          	bltu	a5,a0,100062d4 <rf_private_2g4_white_init+0x32>
100062ac:	04050d63          	beqz	a0,10006306 <rf_private_2g4_white_init+0x64>
100062b0:	47cd                	li	a5,19
100062b2:	02500513          	li	a0,37
100062b6:	04f58563          	beq	a1,a5,10006300 <rf_private_2g4_white_init+0x5e>
100062ba:	47fd                	li	a5,31
100062bc:	02600513          	li	a0,38
100062c0:	04f58063          	beq	a1,a5,10006300 <rf_private_2g4_white_init+0x5e>
100062c4:	03a00793          	li	a5,58
100062c8:	02700513          	li	a0,39
100062cc:	02f58a63          	beq	a1,a5,10006300 <rf_private_2g4_white_init+0x5e>
100062d0:	852e                	mv	a0,a1
100062d2:	8082                	ret
100062d4:	478d                	li	a5,3
100062d6:	02f51663          	bne	a0,a5,10006302 <rf_private_2g4_white_init+0x60>
100062da:	17c00793          	li	a5,380
100062de:	02500513          	li	a0,37
100062e2:	00f58f63          	beq	a1,a5,10006300 <rf_private_2g4_white_init+0x5e>
100062e6:	26c00793          	li	a5,620
100062ea:	02600513          	li	a0,38
100062ee:	00f58963          	beq	a1,a5,10006300 <rf_private_2g4_white_init+0x5e>
100062f2:	48800793          	li	a5,1160
100062f6:	02700513          	li	a0,39
100062fa:	00f58363          	beq	a1,a5,10006300 <rf_private_2g4_white_init+0x5e>
100062fe:	852e                	mv	a0,a1
10006300:	8082                	ret
10006302:	4501                	li	a0,0
10006304:	8082                	ret
10006306:	02600793          	li	a5,38
1000630a:	02500513          	li	a0,37
1000630e:	fef589e3          	beq	a1,a5,10006300 <rf_private_2g4_white_init+0x5e>
10006312:	03e00793          	li	a5,62
10006316:	02600513          	li	a0,38
1000631a:	fef583e3          	beq	a1,a5,10006300 <rf_private_2g4_white_init+0x5e>
1000631e:	07400793          	li	a5,116
10006322:	02700513          	li	a0,39
10006326:	fcf58de3          	beq	a1,a5,10006300 <rf_private_2g4_white_init+0x5e>
1000632a:	852e                	mv	a0,a1
1000632c:	8082                	ret
1000632e:	04c00793          	li	a5,76
10006332:	02500513          	li	a0,37
10006336:	fcf585e3          	beq	a1,a5,10006300 <rf_private_2g4_white_init+0x5e>
1000633a:	07c00793          	li	a5,124
1000633e:	02600513          	li	a0,38
10006342:	faf58fe3          	beq	a1,a5,10006300 <rf_private_2g4_white_init+0x5e>
10006346:	0e800793          	li	a5,232
1000634a:	02700513          	li	a0,39
1000634e:	faf589e3          	beq	a1,a5,10006300 <rf_private_2g4_white_init+0x5e>
10006352:	852e                	mv	a0,a1
10006354:	8082                	ret

10006356 <rf_private_2g4_tx_data>:
10006356:	1121                	addi	sp,sp,-24
10006358:	ca06                	sw	ra,20(sp)
1000635a:	c822                	sw	s0,16(sp)
1000635c:	c626                	sw	s1,12(sp)
1000635e:	c22a                	sw	a0,4(sp)
10006360:	c42e                	sw	a1,8(sp)
10006362:	84b2                	mv	s1,a2
10006364:	200027b7          	lui	a5,0x20002
10006368:	68c7a783          	lw	a5,1676(a5) # 2000268c <rf_2g4_para>
1000636c:	0027c403          	lbu	s0,2(a5)
10006370:	8522                	mv	a0,s0
10006372:	3739                	jal	10006280 <rf_private_2g4_channel_width>
10006374:	052e                	slli	a0,a0,0xb
10006376:	8d45                	or	a0,a0,s1
10006378:	01051793          	slli	a5,a0,0x10
1000637c:	83c1                	srli	a5,a5,0x10
1000637e:	c03e                	sw	a5,0(sp)
10006380:	85a6                	mv	a1,s1
10006382:	8522                	mv	a0,s0
10006384:	3f39                	jal	100062a2 <rf_private_2g4_white_init>
10006386:	842a                	mv	s0,a0
10006388:	200027b7          	lui	a5,0x20002
1000638c:	6857c783          	lbu	a5,1669(a5) # 20002685 <current_tx_rx_switch_flag>
10006390:	0ff7f793          	zext.b	a5,a5
10006394:	c7a5                	beqz	a5,100063fc <rf_private_2g4_tx_data+0xa6>
10006396:	20002737          	lui	a4,0x20002
1000639a:	4785                	li	a5,1
1000639c:	68f702a3          	sb	a5,1669(a4) # 20002685 <current_tx_rx_switch_flag>
100063a0:	20002737          	lui	a4,0x20002
100063a4:	6a070e23          	sb	zero,1724(a4) # 200026bc <rx_restart_flag>
100063a8:	20002737          	lui	a4,0x20002
100063ac:	6af70ea3          	sb	a5,1725(a4) # 200026bd <tx_restart_flag>
100063b0:	200027b7          	lui	a5,0x20002
100063b4:	6be7c783          	lbu	a5,1726(a5) # 200026be <tx_rx_cfg_mode>
100063b8:	0ff7f793          	zext.b	a5,a5
100063bc:	eba9                	bnez	a5,1000640e <rf_private_2g4_tx_data+0xb8>
100063be:	4512                	lw	a0,4(sp)
100063c0:	00054703          	lbu	a4,0(a0)
100063c4:	200027b7          	lui	a5,0x20002
100063c8:	54e78123          	sb	a4,1346(a5) # 20002542 <rf_2g4_mgr+0x1e>
100063cc:	47a2                	lw	a5,8(sp)
100063ce:	ffe78593          	addi	a1,a5,-2
100063d2:	0ff47693          	zext.b	a3,s0
100063d6:	4602                	lw	a2,0(sp)
100063d8:	05c2                	slli	a1,a1,0x10
100063da:	81c1                	srli	a1,a1,0x10
100063dc:	0509                	addi	a0,a0,2
100063de:	0fffb097          	auipc	ra,0xfffb
100063e2:	064080e7          	jalr	100(ra) # 20001442 <omw_svc_2g4_tx_data>
100063e6:	1f400513          	li	a0,500
100063ea:	0fffb097          	auipc	ra,0xfffb
100063ee:	ca6080e7          	jalr	-858(ra) # 20001090 <delay_us>
100063f2:	40d2                	lw	ra,20(sp)
100063f4:	4442                	lw	s0,16(sp)
100063f6:	44b2                	lw	s1,12(sp)
100063f8:	0161                	addi	sp,sp,24
100063fa:	8082                	ret
100063fc:	0fffb097          	auipc	ra,0xfffb
10006400:	0e2080e7          	jalr	226(ra) # 200014de <omw_svc_2g4_set_idle>
10006404:	200027b7          	lui	a5,0x20002
10006408:	6a078ea3          	sb	zero,1725(a5) # 200026bd <tx_restart_flag>
1000640c:	b769                	j	10006396 <rf_private_2g4_tx_data+0x40>
1000640e:	0ff47693          	zext.b	a3,s0
10006412:	4602                	lw	a2,0(sp)
10006414:	45a2                	lw	a1,8(sp)
10006416:	4512                	lw	a0,4(sp)
10006418:	0fffb097          	auipc	ra,0xfffb
1000641c:	02a080e7          	jalr	42(ra) # 20001442 <omw_svc_2g4_tx_data>
10006420:	b7d9                	j	100063e6 <rf_private_2g4_tx_data+0x90>

10006422 <rf_2g4_set_idle>:
10006422:	1151                	addi	sp,sp,-12
10006424:	c406                	sw	ra,8(sp)
10006426:	30047073          	csrci	mstatus,8
1000642a:	0fffb097          	auipc	ra,0xfffb
1000642e:	0b4080e7          	jalr	180(ra) # 200014de <omw_svc_2g4_set_idle>
10006432:	30046073          	csrsi	mstatus,8
10006436:	40a2                	lw	ra,8(sp)
10006438:	0131                	addi	sp,sp,12
1000643a:	8082                	ret

1000643c <rf_private_2g4_rx_data>:
1000643c:	1131                	addi	sp,sp,-20
1000643e:	c806                	sw	ra,16(sp)
10006440:	c622                	sw	s0,12(sp)
10006442:	c426                	sw	s1,8(sp)
10006444:	c22a                	sw	a0,4(sp)
10006446:	c02e                	sw	a1,0(sp)
10006448:	8432                	mv	s0,a2
1000644a:	200027b7          	lui	a5,0x20002
1000644e:	68c7a783          	lw	a5,1676(a5) # 2000268c <rf_2g4_para>
10006452:	0027c483          	lbu	s1,2(a5)
10006456:	200027b7          	lui	a5,0x20002
1000645a:	6a078ea3          	sb	zero,1725(a5) # 200026bd <tx_restart_flag>
1000645e:	200027b7          	lui	a5,0x20002
10006462:	6857c783          	lbu	a5,1669(a5) # 20002685 <current_tx_rx_switch_flag>
10006466:	0ff7f793          	zext.b	a5,a5
1000646a:	4705                	li	a4,1
1000646c:	08e78e63          	beq	a5,a4,10006508 <rf_private_2g4_rx_data+0xcc>
10006470:	0ff47793          	zext.b	a5,s0
10006474:	20002737          	lui	a4,0x20002
10006478:	68f70223          	sb	a5,1668(a4) # 20002684 <current_2g_4chl>
1000647c:	200007b7          	lui	a5,0x20000
10006480:	4702                	lw	a4,0(sp)
10006482:	62e79c23          	sh	a4,1592(a5) # 20000638 <rf_2g4_rx_data_length>
10006486:	200027b7          	lui	a5,0x20002
1000648a:	680782a3          	sb	zero,1669(a5) # 20002685 <current_tx_rx_switch_flag>
1000648e:	200027b7          	lui	a5,0x20002
10006492:	6bc7c783          	lbu	a5,1724(a5) # 200026bc <rx_restart_flag>
10006496:	0ff7f793          	zext.b	a5,a5
1000649a:	e3b5                	bnez	a5,100064fe <rf_private_2g4_rx_data+0xc2>
1000649c:	8526                	mv	a0,s1
1000649e:	33cd                	jal	10006280 <rf_private_2g4_channel_width>
100064a0:	052e                	slli	a0,a0,0xb
100064a2:	8d41                	or	a0,a0,s0
100064a4:	01051793          	slli	a5,a0,0x10
100064a8:	83c1                	srli	a5,a5,0x10
100064aa:	c03e                	sw	a5,0(sp)
100064ac:	85a2                	mv	a1,s0
100064ae:	8526                	mv	a0,s1
100064b0:	3bcd                	jal	100062a2 <rf_private_2g4_white_init>
100064b2:	200027b7          	lui	a5,0x20002
100064b6:	4712                	lw	a4,4(sp)
100064b8:	68e7a423          	sw	a4,1672(a5) # 20002688 <ptr_rx_data>
100064bc:	200027b7          	lui	a5,0x20002
100064c0:	6be7c783          	lbu	a5,1726(a5) # 200026be <tx_rx_cfg_mode>
100064c4:	0ff7f793          	zext.b	a5,a5
100064c8:	e7b1                	bnez	a5,10006514 <rf_private_2g4_rx_data+0xd8>
100064ca:	200007b7          	lui	a5,0x20000
100064ce:	6387d583          	lhu	a1,1592(a5) # 20000638 <rf_2g4_rx_data_length>
100064d2:	0ff57693          	zext.b	a3,a0
100064d6:	4602                	lw	a2,0(sp)
100064d8:	05c2                	slli	a1,a1,0x10
100064da:	81c1                	srli	a1,a1,0x10
100064dc:	00270513          	addi	a0,a4,2
100064e0:	0fffb097          	auipc	ra,0xfffb
100064e4:	ed0080e7          	jalr	-304(ra) # 200013b0 <omw_svc_2g4_rx_data>
100064e8:	200027b7          	lui	a5,0x20002
100064ec:	4705                	li	a4,1
100064ee:	52478793          	addi	a5,a5,1316 # 20002524 <rf_2g4_mgr>
100064f2:	02e78fa3          	sb	a4,63(a5)
100064f6:	200027b7          	lui	a5,0x20002
100064fa:	6ae78e23          	sb	a4,1724(a5) # 200026bc <rx_restart_flag>
100064fe:	40c2                	lw	ra,16(sp)
10006500:	4432                	lw	s0,12(sp)
10006502:	44a2                	lw	s1,8(sp)
10006504:	0151                	addi	sp,sp,20
10006506:	8082                	ret
10006508:	3f29                	jal	10006422 <rf_2g4_set_idle>
1000650a:	200027b7          	lui	a5,0x20002
1000650e:	6a078e23          	sb	zero,1724(a5) # 200026bc <rx_restart_flag>
10006512:	bfb9                	j	10006470 <rf_private_2g4_rx_data+0x34>
10006514:	200007b7          	lui	a5,0x20000
10006518:	6387d583          	lhu	a1,1592(a5) # 20000638 <rf_2g4_rx_data_length>
1000651c:	0ff57693          	zext.b	a3,a0
10006520:	4602                	lw	a2,0(sp)
10006522:	05c2                	slli	a1,a1,0x10
10006524:	81c1                	srli	a1,a1,0x10
10006526:	4512                	lw	a0,4(sp)
10006528:	0fffb097          	auipc	ra,0xfffb
1000652c:	e88080e7          	jalr	-376(ra) # 200013b0 <omw_svc_2g4_rx_data>
10006530:	bf65                	j	100064e8 <rf_private_2g4_rx_data+0xac>

10006532 <rf_private2g4_rx_start>:
10006532:	200027b7          	lui	a5,0x20002
10006536:	6887a783          	lw	a5,1672(a5) # 20002688 <ptr_rx_data>
1000653a:	e391                	bnez	a5,1000653e <rf_private2g4_rx_start+0xc>
1000653c:	8082                	ret
1000653e:	1151                	addi	sp,sp,-12
10006540:	c406                	sw	ra,8(sp)
10006542:	862a                	mv	a2,a0
10006544:	200027b7          	lui	a5,0x20002
10006548:	6887a503          	lw	a0,1672(a5) # 20002688 <ptr_rx_data>
1000654c:	200007b7          	lui	a5,0x20000
10006550:	6387d583          	lhu	a1,1592(a5) # 20000638 <rf_2g4_rx_data_length>
10006554:	05c2                	slli	a1,a1,0x10
10006556:	81c1                	srli	a1,a1,0x10
10006558:	35d5                	jal	1000643c <rf_private_2g4_rx_data>
1000655a:	40a2                	lw	ra,8(sp)
1000655c:	0131                	addi	sp,sp,12
1000655e:	8082                	ret

10006560 <rf_2g4_txrx_is_idle>:
10006560:	1151                	addi	sp,sp,-12
10006562:	c406                	sw	ra,8(sp)
10006564:	0fffb097          	auipc	ra,0xfffb
10006568:	c36080e7          	jalr	-970(ra) # 2000119a <omw_svc_24g_is_txrx_idle>
1000656c:	40a2                	lw	ra,8(sp)
1000656e:	0131                	addi	sp,sp,12
10006570:	8082                	ret

10006572 <rf_2g4_set_tx_power>:
10006572:	01950713          	addi	a4,a0,25
10006576:	02500793          	li	a5,37
1000657a:	00e7f363          	bgeu	a5,a4,10006580 <rf_2g4_set_tx_power+0xe>
1000657e:	8082                	ret
10006580:	1151                	addi	sp,sp,-12
10006582:	c406                	sw	ra,8(sp)
10006584:	c222                	sw	s0,4(sp)
10006586:	842a                	mv	s0,a0
10006588:	e30ff0ef          	jal	10005bb8 <omw_rf_set_tx_pwr_lvl>
1000658c:	200027b7          	lui	a5,0x20002
10006590:	6a87ac23          	sw	s0,1720(a5) # 200026b8 <rf_current_power>
10006594:	40a2                	lw	ra,8(sp)
10006596:	4412                	lw	s0,4(sp)
10006598:	0131                	addi	sp,sp,12
1000659a:	8082                	ret

1000659c <is_gpadc_ilde>:
1000659c:	1151                	addi	sp,sp,-12
1000659e:	c406                	sw	ra,8(sp)
100065a0:	4505                	li	a0,1
100065a2:	d6cff0ef          	jal	10005b0e <omw_set_gpadc_busy>
100065a6:	40a2                	lw	ra,8(sp)
100065a8:	0131                	addi	sp,sp,12
100065aa:	8082                	ret

100065ac <set_gpadc_idle>:
100065ac:	1151                	addi	sp,sp,-12
100065ae:	c406                	sw	ra,8(sp)
100065b0:	4501                	li	a0,0
100065b2:	d5cff0ef          	jal	10005b0e <omw_set_gpadc_busy>
100065b6:	40a2                	lw	ra,8(sp)
100065b8:	0131                	addi	sp,sp,12
100065ba:	8082                	ret

100065bc <omw_svc_2g4_en_whiten_tx>:
100065bc:	8082                	ret

100065be <omw_svc_2g4_en_whiten_rx>:
100065be:	8082                	ret

100065c0 <rf_private_2g4_init>:
100065c0:	1151                	addi	sp,sp,-12
100065c2:	c406                	sw	ra,8(sp)
100065c4:	c222                	sw	s0,4(sp)
100065c6:	842a                	mv	s0,a0
100065c8:	30047073          	csrci	mstatus,8
100065cc:	c6cff0ef          	jal	10005a38 <omw_rf_init>
100065d0:	20002737          	lui	a4,0x20002
100065d4:	200027b7          	lui	a5,0x20002
100065d8:	69078793          	addi	a5,a5,1680 # 20002690 <rf_2g4_rx_data_buf>
100065dc:	52f72023          	sw	a5,1312(a4) # 20002520 <rf_2g4_fifo>
100065e0:	20002737          	lui	a4,0x20002
100065e4:	200027b7          	lui	a5,0x20002
100065e8:	52478793          	addi	a5,a5,1316 # 20002524 <rf_2g4_mgr>
100065ec:	68f72623          	sw	a5,1676(a4) # 2000268c <rf_2g4_para>
100065f0:	8522                	mv	a0,s0
100065f2:	c0eff0ef          	jal	10005a00 <omw_svc_2g4_init>
100065f6:	4501                	li	a0,0
100065f8:	dc0ff0ef          	jal	10005bb8 <omw_rf_set_tx_pwr_lvl>
100065fc:	9aaff0ef          	jal	100057a6 <RF_2G4_PrepareStart>
10006600:	fc5fe0ef          	jal	100055c4 <RF_2G4_UpdateDesc_TxPkt>
10006604:	ab6ff0ef          	jal	100058ba <RF_2G4_UpdateDesc_RxPkt>
10006608:	400807b7          	lui	a5,0x40080
1000660c:	07a00713          	li	a4,122
10006610:	c398                	sw	a4,0(a5)
10006612:	00f44503          	lbu	a0,15(s0)
10006616:	3765                	jal	100065be <omw_svc_2g4_en_whiten_rx>
10006618:	00f44503          	lbu	a0,15(s0)
1000661c:	3745                	jal	100065bc <omw_svc_2g4_en_whiten_tx>
1000661e:	01c44783          	lbu	a5,28(s0)
10006622:	cf8d                	beqz	a5,1000665c <rf_private_2g4_init+0x9c>
10006624:	200027b7          	lui	a5,0x20002
10006628:	6a078f23          	sb	zero,1726(a5) # 200026be <tx_rx_cfg_mode>
1000662c:	200027b7          	lui	a5,0x20002
10006630:	52478793          	addi	a5,a5,1316 # 20002524 <rf_2g4_mgr>
10006634:	02078fa3          	sb	zero,63(a5)
10006638:	200027b7          	lui	a5,0x20002
1000663c:	680782a3          	sb	zero,1669(a5) # 20002685 <current_tx_rx_switch_flag>
10006640:	200027b7          	lui	a5,0x20002
10006644:	6a078e23          	sb	zero,1724(a5) # 200026bc <rx_restart_flag>
10006648:	200027b7          	lui	a5,0x20002
1000664c:	6a078ea3          	sb	zero,1725(a5) # 200026bd <tx_restart_flag>
10006650:	30046073          	csrsi	mstatus,8
10006654:	40a2                	lw	ra,8(sp)
10006656:	4412                	lw	s0,4(sp)
10006658:	0131                	addi	sp,sp,12
1000665a:	8082                	ret
1000665c:	200027b7          	lui	a5,0x20002
10006660:	4705                	li	a4,1
10006662:	6ae78f23          	sb	a4,1726(a5) # 200026be <tx_rx_cfg_mode>
10006666:	b7d9                	j	1000662c <rf_private_2g4_init+0x6c>

10006668 <memcpy>:
10006668:	832a                	mv	t1,a0
1000666a:	ca09                	beqz	a2,1000667c <memcpy+0x14>
1000666c:	0005c383          	lbu	t2,0(a1)
10006670:	00730023          	sb	t2,0(t1) # ff0000 <__ROM_SIZE+0xfb0000>
10006674:	167d                	addi	a2,a2,-1
10006676:	0305                	addi	t1,t1,1
10006678:	0585                	addi	a1,a1,1
1000667a:	fa6d                	bnez	a2,1000666c <memcpy+0x4>
1000667c:	8082                	ret
	...

10006680 <memset>:
10006680:	832a                	mv	t1,a0
10006682:	c611                	beqz	a2,1000668e <memset+0xe>
10006684:	00b30023          	sb	a1,0(t1)
10006688:	167d                	addi	a2,a2,-1
1000668a:	0305                	addi	t1,t1,1
1000668c:	fe65                	bnez	a2,10006684 <memset+0x4>
1000668e:	8082                	ret
	...

10006692 <memcmp>:
10006692:	4701                	li	a4,0
10006694:	00e61463          	bne	a2,a4,1000669c <memcmp+0xa>
10006698:	4501                	li	a0,0
1000669a:	8082                	ret
1000669c:	00e507b3          	add	a5,a0,a4
100066a0:	0705                	addi	a4,a4,1
100066a2:	00e586b3          	add	a3,a1,a4
100066a6:	0007c783          	lbu	a5,0(a5)
100066aa:	fff6c683          	lbu	a3,-1(a3) # fffdffff <__StackTop+0xdffdbfff>
100066ae:	fed783e3          	beq	a5,a3,10006694 <memcmp+0x2>
100066b2:	40d78533          	sub	a0,a5,a3
100066b6:	8082                	ret
100066b8:	04ec                	addi	a1,sp,588
100066ba:	1000                	addi	s0,sp,32
100066bc:	0516                	slli	a0,a0,0x5
100066be:	1000                	addi	s0,sp,32
100066c0:	04f2                	slli	s1,s1,0x1c
100066c2:	1000                	addi	s0,sp,32
100066c4:	04fc                	addi	a5,sp,588
100066c6:	1000                	addi	s0,sp,32
100066c8:	051a                	slli	a0,a0,0x6
100066ca:	1000                	addi	s0,sp,32
100066cc:	0536                	slli	a0,a0,0xd
100066ce:	1000                	addi	s0,sp,32
100066d0:	0550                	addi	a2,sp,644
100066d2:	1000                	addi	s0,sp,32
100066d4:	0556                	slli	a0,a0,0x15
100066d6:	1000                	addi	s0,sp,32
100066d8:	055c                	addi	a5,sp,644
100066da:	1000                	addi	s0,sp,32
100066dc:	106e                	c.slli	zero,0x3b
100066de:	1000                	addi	s0,sp,32
100066e0:	109e                	slli	ra,ra,0x27
100066e2:	1000                	addi	s0,sp,32
100066e4:	104e                	c.slli	zero,0x33
100066e6:	1000                	addi	s0,sp,32
100066e8:	1056                	c.slli	zero,0x35
100066ea:	1000                	addi	s0,sp,32
100066ec:	109e                	slli	ra,ra,0x27
100066ee:	1000                	addi	s0,sp,32
100066f0:	1098                	addi	a4,sp,96
100066f2:	1000                	addi	s0,sp,32
100066f4:	1078                	addi	a4,sp,44
100066f6:	1000                	addi	s0,sp,32
100066f8:	171e                	slli	a4,a4,0x27
100066fa:	1000                	addi	s0,sp,32
100066fc:	1750                	addi	a2,sp,932
100066fe:	1000                	addi	s0,sp,32
10006700:	175c                	addi	a5,sp,932
10006702:	1000                	addi	s0,sp,32
10006704:	1762                	slli	a4,a4,0x38
10006706:	1000                	addi	s0,sp,32
10006708:	1768                	addi	a0,sp,940
1000670a:	1000                	addi	s0,sp,32
1000670c:	177e                	slli	a4,a4,0x3f
1000670e:	1000                	addi	s0,sp,32
10006710:	1d36                	slli	s10,s10,0x2d
10006712:	1000                	addi	s0,sp,32
10006714:	1d4e                	slli	s10,s10,0x33
10006716:	1000                	addi	s0,sp,32
10006718:	1e40                	addi	s0,sp,820
1000671a:	1000                	addi	s0,sp,32
1000671c:	1e40                	addi	s0,sp,820
1000671e:	1000                	addi	s0,sp,32
10006720:	1e40                	addi	s0,sp,820
10006722:	1000                	addi	s0,sp,32
10006724:	1e40                	addi	s0,sp,820
10006726:	1000                	addi	s0,sp,32
10006728:	1e40                	addi	s0,sp,820
1000672a:	1000                	addi	s0,sp,32
1000672c:	1e40                	addi	s0,sp,820
1000672e:	1000                	addi	s0,sp,32
10006730:	1e40                	addi	s0,sp,820
10006732:	1000                	addi	s0,sp,32
10006734:	1d32                	slli	s10,s10,0x2c
10006736:	1000                	addi	s0,sp,32
10006738:	1e40                	addi	s0,sp,820
1000673a:	1000                	addi	s0,sp,32
1000673c:	1e40                	addi	s0,sp,820
1000673e:	1000                	addi	s0,sp,32
10006740:	1e40                	addi	s0,sp,820
10006742:	1000                	addi	s0,sp,32
10006744:	1db2                	slli	s11,s11,0x2c
10006746:	1000                	addi	s0,sp,32
10006748:	1e40                	addi	s0,sp,820
1000674a:	1000                	addi	s0,sp,32
1000674c:	1e40                	addi	s0,sp,820
1000674e:	1000                	addi	s0,sp,32
10006750:	1d62                	slli	s10,s10,0x38
10006752:	1000                	addi	s0,sp,32
10006754:	1e40                	addi	s0,sp,820
10006756:	1000                	addi	s0,sp,32
10006758:	1da8                	addi	a0,sp,760
1000675a:	1000                	addi	s0,sp,32
1000675c:	1e40                	addi	s0,sp,820
1000675e:	1000                	addi	s0,sp,32
10006760:	1e40                	addi	s0,sp,820
10006762:	1000                	addi	s0,sp,32
10006764:	1db2                	slli	s11,s11,0x2c
10006766:	1000                	addi	s0,sp,32
10006768:	1e40                	addi	s0,sp,820
1000676a:	1000                	addi	s0,sp,32
1000676c:	1d4e                	slli	s10,s10,0x33
1000676e:	1000                	addi	s0,sp,32
10006770:	2094                	.insn	2, 0x2094
10006772:	1000                	addi	s0,sp,32
10006774:	20aa                	.insn	2, 0x20aa
10006776:	1000                	addi	s0,sp,32
10006778:	20c2                	.insn	2, 0x20c2
1000677a:	1000                	addi	s0,sp,32
1000677c:	22c4                	.insn	2, 0x22c4
1000677e:	1000                	addi	s0,sp,32
10006780:	20b2                	.insn	2, 0x20b2
10006782:	1000                	addi	s0,sp,32
10006784:	20ba                	.insn	2, 0x20ba
10006786:	1000                	addi	s0,sp,32
10006788:	20e8                	.insn	2, 0x20e8
1000678a:	1000                	addi	s0,sp,32
1000678c:	22c4                	.insn	2, 0x22c4
1000678e:	1000                	addi	s0,sp,32
10006790:	2108                	.insn	2, 0x2108
10006792:	1000                	addi	s0,sp,32
10006794:	2118                	.insn	2, 0x2118
10006796:	1000                	addi	s0,sp,32
10006798:	214a                	.insn	2, 0x214a
1000679a:	1000                	addi	s0,sp,32
1000679c:	2154                	.insn	2, 0x2154
1000679e:	1000                	addi	s0,sp,32
100067a0:	2124                	.insn	2, 0x2124
100067a2:	1000                	addi	s0,sp,32
100067a4:	2130                	.insn	2, 0x2130
100067a6:	1000                	addi	s0,sp,32
100067a8:	2174                	.insn	2, 0x2174
100067aa:	1000                	addi	s0,sp,32
100067ac:	217c                	.insn	2, 0x217c
100067ae:	1000                	addi	s0,sp,32
100067b0:	2194                	.insn	2, 0x2194
100067b2:	1000                	addi	s0,sp,32
100067b4:	21be                	.insn	2, 0x21be
100067b6:	1000                	addi	s0,sp,32
100067b8:	2230                	.insn	2, 0x2230
100067ba:	1000                	addi	s0,sp,32
100067bc:	2240                	.insn	2, 0x2240
100067be:	1000                	addi	s0,sp,32
100067c0:	21e4                	.insn	2, 0x21e4
100067c2:	1000                	addi	s0,sp,32
100067c4:	220a                	.insn	2, 0x220a
100067c6:	1000                	addi	s0,sp,32
100067c8:	224c                	.insn	2, 0x224c
100067ca:	1000                	addi	s0,sp,32
100067cc:	2258                	.insn	2, 0x2258
100067ce:	1000                	addi	s0,sp,32
100067d0:	22c4                	.insn	2, 0x22c4
100067d2:	1000                	addi	s0,sp,32
100067d4:	22c4                	.insn	2, 0x22c4
100067d6:	1000                	addi	s0,sp,32
100067d8:	22c4                	.insn	2, 0x22c4
100067da:	1000                	addi	s0,sp,32
100067dc:	22c4                	.insn	2, 0x22c4
100067de:	1000                	addi	s0,sp,32
100067e0:	2262                	.insn	2, 0x2262
100067e2:	1000                	addi	s0,sp,32
100067e4:	2278                	.insn	2, 0x2278
100067e6:	1000                	addi	s0,sp,32
100067e8:	228c                	.insn	2, 0x228c
100067ea:	1000                	addi	s0,sp,32
100067ec:	22de                	.insn	2, 0x22de
100067ee:	1000                	addi	s0,sp,32
100067f0:	4a62                	lw	s4,24(sp)
100067f2:	1000                	addi	s0,sp,32
100067f4:	4b7c                	lw	a5,84(a4)
100067f6:	1000                	addi	s0,sp,32
100067f8:	493a                	lw	s2,140(sp)
100067fa:	1000                	addi	s0,sp,32
100067fc:	4a7c                	lw	a5,84(a2)
100067fe:	1000                	addi	s0,sp,32
10006800:	4ba4                	lw	s1,80(a5)
10006802:	1000                	addi	s0,sp,32

10006804 <hold.8>:
10006804:	0002 000a 000f 0014 001e 003c 00b4 012c     ..........<...,.
10006814:	0258 0000                                   X...

10006818 <x100.1>:
10006818:	0fa0 0000 0dac 0000 0bb8 0000 09c4 0000     ................
10006828:	07d0 0000 0640 0000                         ....@...

10006830 <gpadc_batvoltoffset>:
10006830:	01f7 0504 0807 0608 0406 0002 feff 00fd     ................

10006840 <gpadc_voltoffset>:
10006840:	fcf9 fffd ffff 0000 0101 0101 0001 f2ff     ................
10006850:	f9f6 fefc feff 00ff 0100 0201 0202 f8f2     ................
10006860:	fcf9 fefd 00ff 0000 0001 0100 f201 faf7     ................
10006870:	fdfc fefe ffff 0100 0101 0000 f7f3 fcf9     ................
10006880:	fefd 00ff 0000 0100 0101 f501 fbf9 fefc     ................
10006890:	fffe ffff 00ff 0000 0000 faf7 fefc fffe     ................
100068a0:	fffe 00ff ffff 00ff fb00 fdfc fefd feff     ................
100068b0:	fffe ff00 ffff 0000 0001 00ff 0000 0000     ................
100068c0:	0100 0000 0100 0601 0405 0302 0202 0301     ................
100068d0:	0203 0102 0201 0807 0507 0204 0102 0202     ................
100068e0:	0102 0001 0301 0a0a 0508 0304 0202 0202     ................
100068f0:	0102 0100 0600 0909 0609 0304 0202 0102     ................
10006900:	0101 ff01 0704 0a0a 0708 0404 0303 0101     ................
10006910:	0100 03fc 0806 0a0a 0708 0405 0203 0102     ................
10006920:	fc02 0401 0a07 0b0a 0709 0406 0304 0202     ................
10006930:	fbf1 02ff 0607 0909 0607 0404 0304 ef01     ................
10006940:	fbf7 0300 0504 0807 0507 0303 0102 f5ee     ................
10006950:	fefb 0300 0504 0707 0407 0202 ee02 f6f2     ................
10006960:	fffb 00fe 0302 0504 0204 0001 f2ee f9f5     ................
10006970:	fefc ffff 0200 0303 0203 ee00 f5f2 faf6     ................
10006980:	fffe 00ff 0102 0303 0002 f2ee f6f5 f9f7     ................
10006990:	fcfb fefc fffe 0000 ee00 f5f2 f7f6 faf8     ................
100069a0:	fbfb fefe fffe 0000 f2ee f6f5 f8f7 faf8     ................
100069b0:	fbfa fdfd fefe eefe f5f2 f7f6 f8f8 fdfc     ................
100069c0:	00ff 0202 0202 f2ee f6f5 f8f7 fcf8 0100     ................
100069d0:	0100 0402 ee03 f5f2 f7f6 f8f8 00fc 0100     ................
100069e0:	0301 0204 f2ee f6f5 f8f7 fcf8 0000 0000     ................
100069f0:	0302 ee02 f5f2 f7f6 f8f8 00fc 0000 0201     ................
10006a00:	0202 f2ee f6f5 f8f7 fcf8 0000 0100 0202     ................
10006a10:	ee02 f5f2 f7f6 f8f8 00fc 0000 0201 0203     ................
10006a20:	f2ee f6f5 f8f7 fcf8 0000 0100 0302 0003     ................

10006a30 <k_boot>:
10006a30:	ffff 03e8 0001 0384 02bc 0001 ffff 03e8     ................
10006a40:	0001 0000 07d0 0001                         ........

10006a48 <k_ack>:
10006a48:	0000 00c8 0000 0bb8 00c8 0000 0000 00c8     ................
10006a58:	0000 0bb8 00c8 0000 0000 00c8 0000 0000     ................

10006a68 <h_init>:
10006a68:	e667 6a09 ae85 bb67 f372 3c6e f53a a54f     g..j..g.r.n<:.O.
10006a78:	527f 510e 688c 9b05 d9ab 1f83 cd19 5be0     .R.Q.h.........[

10006a88 <k_lux>:
10006a88:	0000 09f6 0ba4 0c30 211c 2000 21c0 2000     ......0..!. .!. 
10006a98:	237c 2000 2144 2000 0000 2542 0102 1b06     |#. D!. ..B%....
10006aa8:	0003 0001                                   ....

10006aac <k.0>:
10006aac:	643c 003d 2c46 0147 0048 0049 0145 e852     <d=.F,G.H.I.E.R.
10006abc:	0353 0000                                   S...

10006ac0 <k_hold_code>:
10006ac0:	0001 0000 07d0 0000 0002 0000 2710 0000     .............'..
10006ad0:	0003 0000 4e20 0000 0004 0000 7530 0000     .... N......0u..
10006ae0:	0005 0000 ea60 0000 0006 0000 bf20 0002     ....`....... ...
10006af0:	0007 0000 93e0 0004 0008 0000 27c0 0009     .............'..
10006b00:	0009 0000 3a98 0000                         .....:..

10006b08 <k_on_code>:
10006b08:	0001 0000 0032 0000 0002 0000 0064 0000     ....2.......d...

10006b18 <k_stby_code>:
10006b18:	0001 0000 0000 0000 0002 0000 000a 0000     ................
10006b28:	0003 0000 0014 0000 0004 0000 001e 0000     ................

10006b38 <k_sens_code>:
10006b38:	0001 0000 3880 0001 0002 0000 ea60 0000     .....8......`...
10006b48:	0003 0000 88b8 0000 0004 0000 61a8 0000     .............a..
10006b58:	0005 0000 4e20 0000 0006 0000 afc8 0000     .... N..........
10006b68:	0008 0000 7530 0000                         ....0u..

10006b70 <k_lux_code>:
10006b70:	0001 0000 0ba4 0000 0002 0000 09f6 0000     ................
10006b80:	0003 0000 0c30 0000 0004 0000 0000 0000     ....0...........

10006b90 <k_chase_code>:
10006b90:	0001 0000 012c 0000 0002 0000 0190 0000     ....,...........
10006ba0:	0003 0000 01f4 0000                         ........

10006ba8 <k_bq1>:
10006ba8:	38a9 0000 aede ffff 38a9 0000 5a6d 0000     .8.......8..mZ..
10006bb8:	c09d ffff 38b2 0000 abd9 ffff 38b2 0000     .....8.......8..
10006bc8:	5f44 0000 c094 ffff 4e45 0000 8dd4 ffff     D_......EN......
10006bd8:	4e45 0000 5a81 0000 c3f0 ffff               EN...Z......

10006be4 <k_bq2>:
10006be4:	3f40 0000 a36c ffff 3f40 0000 5e5e 0000     @?..l...@?..^^..
10006bf4:	c252 ffff 226a 0000 d6e3 ffff 226a 0000     R...j"......j"..
10006c04:	533d 0000 d10f ffff 0e85 0000 0e85 0000     =S..............
10006c14:	0000 0000 208b 0000 0000 0000               ..... ......

10006c20 <sens.7>:
10006c20:	3880 0001 ea60 0000 88b8 0000 7530 0000     .8..`.......0u..
10006c30:	61a8 0000 4e20 0000 0020 0000 3130 3332     .a.. N.. ...0123
10006c40:	3534 3736 3938 6261 6463 6665 0000 0000     456789abcdef....
10006c50:	3130 3332 3534 3736 3938 4241 4443 4645     0123456789ABCDEF
10006c60:	0000 0000 5245 4f52 0052 0000 4e4f 0000     ....ERROR...ON..
10006c70:	4f42 544f 0000 0000 5453 5942 0000 0000     BOOT....STBY....
10006c80:	255b 5d64 4c20 5855 7220 6365 6568 6b63     [%d] LUX recheck
10006c90:	203a 7325 6c20 7469 2520 7364 202c 616c     : %s lit %ds, la
10006ca0:	7473 6c20 7875 253a 2064 6874 253a 0a64     st lux:%d th:%d.
10006cb0:	0000 0000 255b 5d64 4420 5445 6520 253a     ....[%d] DET e:%
10006cc0:	2064 6874 3a72 6425 7320 6e65 3a73 6425     d thr:%d sens:%d
10006cd0:	7420 3a78 6425 7320 6e65 3a64 6425 000a      tx:%d send:%d..
10006ce0:	255b 5d64 4220 454c 7320 6174 7574 2073     [%d] BLE status 
10006cf0:	7874 6f20 0a6e 0000 255b 5d64 4220 454c     tx on...[%d] BLE
10006d00:	5220 4745 7720 6e69 6f64 2077 706f 6e65      REG window open
10006d10:	2520 2064 0a73 0000 255b 5d64 5220 3a46      %d s...[%d] RF:
10006d20:	6e20 206f 7267 756f 2c70 6b20 7965 6e20      no group, key n
10006d30:	746f 7320 6e65 0a74 0000 0000 255b 5d64     ot sent.....[%d]
10006d40:	5220 2046 5854 6b20 7965 253a 2078 7267      RF TX key:%x gr
10006d50:	756f 3a70 6425 6920 3a64 6425 000a 0000     oup:%d id:%d....
10006d60:	255b 5d64 4b20 5945 2520 2078 7270 7365     [%d] KEY %x pres
10006d70:	3a73 6425 6720 6f72 7075 253a 2064 6977     s:%d group:%d wi
10006d80:	3a6e 6425 000a 0000 255b 5d64 4220 454c     n:%d....[%d] BLE
10006d90:	7220 6a65 6365 3a74 7325 000a 6f6e 6b20      reject:%s..no k
10006da0:	7965 0000 6973 6574 0000 0000 7561 6874     ey..site....auth
10006db0:	0000 0000 6176 756c 0065 0000 255b 5d64     ....value...[%d]
10006dc0:	4220 454c 6f20 646c 7320 7165 253a 2078      BLE old seq:%x 
10006dd0:	616c 7473 253a 0a78 0000 0000 255b 5d64     last:%x.....[%d]
10006de0:	4220 454c 4320 444d 6f20 3a70 7825 7620      BLE CMD op:%x v
10006df0:	6c61 253a 2078 7267 756f 3a70 6425 7320     al:%x group:%d s
10006e00:	7165 253a 2078 6d28 2079 7267 756f 3a70     eq:%x (my group:
10006e10:	6425 0a29 0000 0000 255b 5d64 4220 454c     %d).....[%d] BLE
10006e20:	7220 6765 6420 7461 2061 6769 6f6e 6572      reg data ignore
10006e30:	3a64 7720 6e69 6f64 2077 6c63 736f 6465     d: window closed
10006e40:	000a 0000 6572 2067 6863 6365 006b 0000     ....reg check...
10006e50:	255b 5d64 4220 454c 5220 4745 6f20 206b     [%d] BLE REG ok 
10006e60:	6973 6574 253a 0a78 0000 0000 3031 324e     site:%x.....10N2
10006e70:	2d30 4552 0047 0000 5f72 7277 7469 5f65     0-REG...r_write_
10006e80:	6461 7264 775f 665f 6961 0a6c 0000 0000     addr_w_fail.....
10006e90:	5f72 7277 7469 5f65 6572 5f67 6461 7264     r_write_reg_addr
10006ea0:	665f 6961 0a6c 0000 5f72 7277 7469 5f65     _fail...r_write_
10006eb0:	6461 7264 725f 665f 6961 0a6c 0000 0000     addr_r_fail.....
10006ec0:	7277 7469 5f65 6461 7264 775f 665f 6961     write_addr_w_fai
10006ed0:	0a6c 0000 7277 7469 5f65 6572 5f67 6461     l...write_reg_ad
10006ee0:	7264 665f 6961 0a6c 0000 0000 7277 7469     dr_fail.....writ
10006ef0:	5f65 6164 6174 665f 6961 0a6c 0000 0000     e_data_fail.....
10006f00:	6c66 7361 2068 7830 6633 3030 0030 0000     flash 0x3f000...
10006f10:	6c66 7361 2068 4955 0044 0000 6966 6578     flash UID...fixe
10006f20:	0064 0000 5242 4749 5448 6420 7961 3020     d...BRIGHT day 0
10006f30:	0025 0000 4144 4b52 6f20 006e 4144 4b52     %...DARK on.DARK
10006f40:	7320 6174 646e 7962 0000 0000 2820 6f6e      standby.... (no
10006f50:	7320 6d61 6c70 2965 0000 0000 6544 2063      sample)....Dec 
10006f60:	3120 3220 3230 0036 3031 324e 2030 3156      1 2026.10N20 V1
10006f70:	372e 312e 4220 454c 415f 5050 253a 2064     .7.1 BLE_APP:%d 
10006f80:	5542 5953 253a 2f64 6425 5220 5f46 4457     BUSY:%d/%d RF_WD
10006f90:	253a 2064 2528 2073 7325 0a29 0000 0000     :%d (%s %s).....
10006fa0:	3831 353a 3a37 3134 0000 0000 4453 5f4b     18:57:41....SDK_
10006fb0:	4556 5352 4f49 3a4e 7825 5320 4b44 445f     VERSION:%x SDK_D
10006fc0:	5441 3a45 7825 000a 4552 4553 2054 6572     ATE:%x..RESET re
10006fd0:	6f63 6472 253a 0a78 0000 0000 4449 6120     cord:%x.....ID a
10006fe0:	6464 3a72 7825 2520 2078 7825 2520 2078     ddr:%x %x %x %x 
10006ff0:	7825 2520 2078 6469 253a 2064 7266 6d6f     %x %x id:%d from
10007000:	2520 0a73 0000 0000 5249 5220 6365 6965      %s.....IR Recei
10007010:	6576 2072 6e49 7469 000a 0000 4c42 2045     ver Init....BLE 
10007020:	656b 3a79 6425 7320 7469 3a65 7825 7320     key:%d site:%x s
10007030:	7165 253a 0a78 0000 6564 5f76 696c 6867     eq:%x...dev_ligh
10007040:	5f74 6e69 7469 000a 5441 3031 6920 696e     t_init..AT10 ini
10007050:	2074 6166 6c69 253a 0a64 0000 6564 5f76     t fail:%d...dev_
10007060:	6172 6164 5f72 6e69 7469 000a 6564 6574     radar_init..dete
10007070:	7463 7320 756f 6372 3a65 6425 6120 7475     ct source:%d aut
10007080:	5f6f 6166 6c6c 6162 6b63 253a 0a64 0000     o_fallback:%d...
10007090:	6564 5f76 6477 5f74 6e69 7469 000a 0000     dev_wdt_init....
100070a0:	7267 756f 3a70 6425 7320 6e65 3a73 6425     group:%d sens:%d
100070b0:	7320 6174 646e 7962 253a 2064 6e6f 253a      standby:%d on:%
100070c0:	2064 6f68 646c 6d5f 3a73 6425 000a 0000     d hold_ms:%d....
100070d0:	6164 6174 3a31 6425 000a 0000 5249 6920     data1:%d....IR i
100070e0:	6e67 726f 3a65 7825 000a 0000 255b 5d64     gnore:%x....[%d]
100070f0:	4c20 4e49 204b 7473 7261 2074 6573 3a71      LINK start seq:
10007100:	6425 000a 255b 5d64 5220 2046 5852 7420     %d..[%d] RF RX t
10007110:	7079 3a65 6425 6720 6f72 7075 253a 2064     ype:%d group:%d 
10007120:	6469 253a 2064 6d28 2079 7267 756f 3a70     id:%d (my group:
10007130:	6425 2029 6164 6174 253a 0078 6120 6c6c     %d) data:%x. all
10007140:	776f 253a 2064 756c 3a78 6425 7420 3a68     ow:%d lux:%d th:
10007150:	6425 000a 255b 5d64 4220 454c 4720 5052     %d..[%d] BLE GRP
10007160:	6f20 3a70 7825 7620 6c61 253a 2064 6573      op:%x val:%d se
10007170:	3a71 7825 000a 0000 255b 5d64 4220 454c     q:%x....[%d] BLE
10007180:	5220 4745 7720 6e69 6f64 2077 6c63 736f      REG window clos
10007190:	6465 000a 255b 5d64 4220 454c 7320 6174     ed..[%d] BLE sta
100071a0:	7574 2073 7874 6f20 6666 000a 255b 5d64     tus tx off..[%d]
100071b0:	5320 4154 4b43 6d20 7861 253a 2064 666f      STACK max:%d of
100071c0:	253a 0a64 0000 0000 255b 5d64 4220 454c     :%d.....[%d] BLE
100071d0:	6120 7664 3733 6120 796e 253a 2064 7061      adv37 any:%d ap
100071e0:	3a70 6425 000a 0000 255b 5d64 4720 5052     p:%d....[%d] GRP
100071f0:	7420 2078 6f6d 6974 6e6f 253a 2064 656b      tx motion:%d ke
10007200:	3a79 6425 2f20 7220 2078 6f6d 6974 6e6f     y:%d / rx motion
10007210:	253a 2064 656b 3a79 6425 000a 255b 5d64     :%d key:%d..[%d]
10007220:	4c20 4e49 204b 7872 253a 2064 696d 7373      LINK rx:%d miss
10007230:	253a 2064 616d 7278 6e75 253a 2064 616c     :%d maxrun:%d la
10007240:	7473 253a 0a64 0000 255b 5d64 5220 2046     st:%d...[%d] RF 
10007250:	494b 4b43 6920 6c64 2065 3a6e 6425 7220     KICK idle n:%d r
10007260:	3a78 6425 000a 0000 255b 5d64 5220 5746     x:%d....[%d] RFW
10007270:	2044 6469 656c 253a 2064 7571 6569 3a74     D idle:%d quiet:
10007280:	6425 7220 3a78 6425 000a 0000 255b 5d64     %d rx:%d....[%d]
10007290:	4520 204d 6e6f 3a20 2520 2064 2525 000a      EM on : %d %%..
100072a0:	255b 5d64 4520 204d 666f 2066 203a 7561     [%d] EM off : au
100072b0:	6f74 000a 255b 5d64 4c20 5855 7220 6365     to..[%d] LUX rec
100072c0:	6568 6b63 203a 756c 3a78 6425 7420 3a68     heck: lux:%d th:
100072d0:	6425 2d20 203e 7325 7325 000a 255b 5d64     %d -> %s%s..[%d]
100072e0:	4c20 5855 6e20 6769 7468 203a 756c 3a78      LUX night: lux:
100072f0:	6425 7420 3a68 6425 2d20 203e 7473 6e61     %d th:%d -> stan
10007300:	6264 0a79 0000 0000 5441 3031 7420 7268     dby.....AT10 thr
10007310:	6620 6961 3a6c 7825 000a 0000 255b 5d64      fail:%x....[%d]
10007320:	4120 3154 2030 554f 3d54 6425 000a 0000      AT10 OUT=%d....
10007330:	255b 5d64 5320 2054 616d 3a78 6425 6620     [%d] ST max:%d f
10007340:	6f6c 726f 253a 2064 6573 736e 253a 2064     loor:%d sens:%d 
10007350:	6465 6567 3a73 6425 6620 3a62 6425 0000     edges:%d fb:%d..
10007360:	6120 3174 3a30 6425 6c20 7875 253a 2064      at10:%d lux:%d 
10007370:	6874 253a 0a64 0000 4946 544c 7320 6c69     th:%d...FILT sil
10007380:	6e65 2074 3e2d 4120 3154 2030 6e6f 796c     ent -> AT10 only
10007390:	000a 0000                                   ....

10007394 <freq_ratios>:
10007394:	0101 0101 0402 1408 6428 00fa               ........(d..

100073a0 <rssi_thresholds>:
100073a0:	0309 0368 03d2 0449 04cf 0566               ..h...I...f.

Disassembly of section .data:

20000000 <__VECTOR_TABLE>:
	...
2000000c:	4e6e 1000 0000 0000 0000 0000 0000 0000     nN..............
2000001c:	4e6e 1000 0000 0000 0000 0000 0000 0000     nN..............
2000002c:	4e6e 1000 0000 0000 0000 0000 0000 0000     nN..............
2000003c:	0000 0000 2d58 1000 4e6e 1000 0e4c 2000     ....X-..nN..L.. 
2000004c:	4e6e 1000 4e6e 1000 4e6e 1000 4e6e 1000     nN..nN..nN..nN..
2000005c:	4e6e 1000 4e6e 1000 2d54 1000 4e6e 1000     nN..nN..T-..nN..
2000006c:	4e6e 1000 4e6e 1000 4e6e 1000 4e6e 1000     nN..nN..nN..nN..
2000007c:	4e6e 1000 0e82 2000 4e6e 1000 4e6e 1000     nN..... nN..nN..
2000008c:	4e6e 1000 4e6e 1000 4e6e 1000 4e6e 1000     nN..nN..nN..nN..
2000009c:	4e6e 1000 2cfe 1000 2b56 1000 2d12 1000     nN...,..V+...-..
200000ac:	2d5c 1000 2d60 1000 2d64 1000 2d68 1000     \-..`-..d-..h-..
200000bc:	2d6c 1000                                   l-..

200000c0 <floor_hold>:
200000c0:	0004 0000                                   ....

200000c4 <cfg_chase_ms>:
200000c4:	012c                                        ,.

200000c6 <next_pos>:
200000c6:	0001                                        ..

200000c8 <rf_cfg>:
200000c8:	0038 0100 bed6 8e89 0000 0000 2004 014e     8............ N.
200000d8:	0053 0301 5555 0055 065b 0100 0000 0000     S...UUU.[.......
200000e8:	0000 0000 2700 0000 0000 0000 0000 0000     .....'..........
	...

20000114 <rs_ir>:
20000114:	0000 0015 0000 0000                         ........

2000011c <rs_motion>:
2000011c:	0000 0010 0000 0000                         ........

20000124 <noise_floor>:
20000124:	4800 01e8                                   .H..

20000128 <k_const>:
20000128:	2f98 428a 4491 7137 fbcf b5c0 dba5 e9b5     ./.B.D7q........
20000138:	c25b 3956 11f1 59f1 82a4 923f 5ed5 ab1c     [.V9...Y..?..^..
20000148:	aa98 d807 5b01 1283 85be 2431 7dc3 550c     .....[....1$.}.U
20000158:	5d74 72be b1fe 80de 06a7 9bdc f174 c19b     t].r........t...
20000168:	69c1 e49b 4786 efbe 9dc6 0fc1 a1cc 240c     .i...G.........$
20000178:	2c6f 2de9 84aa 4a74 a9dc 5cb0 88da 76f9     o,.-..tJ...\...v
20000188:	5152 983e c66d a831 27c8 b003 7fc7 bf59     RQ>.m.1..'....Y.
20000198:	0bf3 c6e0 9147 d5a7 6351 06ca 2967 1429     ....G...Qc..g)).
200001a8:	0a85 27b7 2138 2e1b 6dfc 4d2c 0d13 5338     ...'8!...m,M..8S
200001b8:	7354 650a 0abb 766a c92e 81c2 2c85 9272     Ts.e..jv.....,r.
200001c8:	e8a1 a2bf 664b a81a 8b70 c24b 51a3 c76c     ....Kf..p.K..Ql.
200001d8:	e819 d192 0624 d699 3585 f40e a070 106a     ....$....5..p.j.
200001e8:	c116 19a4 6c08 1e37 774c 2748 bcb5 34b0     .....l7.LwH'...4
200001f8:	0cb3 391c aa4a 4ed8 ca4f 5b9c 6ff3 682e     ...9J..NO..[.o.h
20000208:	82ee 748f 636f 78a5 7814 84c8 0208 8cc7     ...toc.x.x......
20000218:	fffa 90be 6ceb a450 a3f7 bef9 78f2 c671     .....lP......xq.

20000228 <is_rx>:
20000228:	0001 0000                                   ....

2000022c <reversed_access>:
2000022c:	252c 2000                                   ,%. 

20000230 <rf_2g4_call_desc_list_rx>:
20000230:	04bc 2000 6000 0000 0260 2000 6000 0000     ... .`..`.. .`..
20000240:	0268 2000 6008 0000                         h.. .`..

20000248 <rf_2g4_call_desc_list_tx>:
20000248:	054c 2000 6000 0000 0260 2000 6000 0000     L.. .`..`.. .`..
20000258:	02b8 2000 6008 0000                         ... .`..

20000260 <rf_2g4_common_desc_pll_delay>:
20000260:	0000 0000 5008 001e                         .....P..

20000268 <rf_call_desc_list_rx_process>:
20000268:	0350 2000 6000 0000 047c 2000 6000 0000     P.. .`..|.. .`..
20000278:	0328 2000 6000 0000 2608 2000 6000 0000     (.. .`...&. .`..
20000288:	0360 2000 6000 0000 0340 2000 6000 0000     `.. .`..@.. .`..
20000298:	0000 0000 6000 0000 0338 2000 6000 0000     .....`..8.. .`..
200002a8:	0358 2000 6000 0000 045c 2000 6008 0000     X.. .`..\.. .`..

200002b8 <rf_call_desc_list_tx_process>:
200002b8:	0350 2000 6000 0000 04ac 2000 6000 0000     P.. .`..... .`..
200002c8:	2620 2000 6000 0000 0378 2000 6000 0000      &. .`..x.. .`..
200002d8:	0388 2000 6000 0000 03a8 2000 6000 0000     ... .`..... .`..
200002e8:	03bc 2000 6000 0000 0000 0000 6000 0000     ... .`.......`..
200002f8:	03b0 2000 6000 0000 0380 2000 6000 0000     ... .`..... .`..
20000308:	0348 2000 6000 0000 0368 2000 6000 0000     H.. .`..h.. .`..
20000318:	0338 2000 6000 0000 049c 2000 6008 0000     8.. .`..... .`..

20000328 <rf_common_desc_coded_recal>:
20000328:	0000 0000 5008 0001 0000 0000 0000 0000     .....P..........

20000338 <rf_common_desc_mdm_off>:
20000338:	1000 4200 2008 0000                         ...B. ..

20000340 <rf_common_desc_mdm_rxon>:
20000340:	1000 4200 2008 000c                         ...B. ..

20000348 <rf_common_desc_mdm_txoff>:
20000348:	1000 4200 2008 0001                         ...B. ..

20000350 <rf_common_desc_resetmdm>:
20000350:	0000 4200 2008 0006                         ...B. ..

20000358 <rf_common_desc_rf_off>:
20000358:	0084 4200 2008 0000                         ...B. ..

20000360 <rf_common_desc_rf_rxon>:
20000360:	0084 4200 2008 0001                         ...B. ..

20000368 <rf_common_desc_rf_tx_dac_off>:
20000368:	2015 4200 3040 0200 0084 4200 3048 0200     . .B@0.....BH0..

20000378 <rf_common_desc_rf_tx_dac_on>:
20000378:	0084 4200 3048 0202                         ...BH0..

20000380 <rf_common_desc_rf_tx_pa_off>:
20000380:	2015 4200 3048 0500                         . .BH0..

20000388 <rf_common_desc_rf_tx_pa_on>:
20000388:	2015 4200 3048 0101                         . .BH0..

20000390 <rf_common_desc_setfreq>:
20000390:	1000 4200 2000 0000 0000 4200 2000 0006     ...B. .....B. ..
200003a0:	0000 0000 5008 0001                         .....P..

200003a8 <rf_common_desc_tx_carrier>:
200003a8:	2638 2000 1008 0007                         8&. ....

200003b0 <rf_common_desc_tx_end_delay>:
200003b0:	0000 0000 5008 0005                         .....P..

200003b8 <g_lp>:
200003b8:	2b15 000b                                   .+..

200003bc <rf_common_desc_mdm_txon_ext>:
200003bc:	1000 4200 2000 0003 0000 0000 5080 0002     ...B. .......P..
200003cc:	1027 4200 3048 8000                         '..BH0..

200003d4 <rf_common_desc_pll_on_3>:
200003d4:	200c 4200 2080 00ff 0000 0000 5000 000a     . .B. .......P..
200003e4:	2004 4200 3040 0400 200c 4200 3040 0100     . .B@0... .B@0..
200003f4:	2018 4200 3040 0100 2018 4200 3040 0101     . .B@0... .B@0..
20000404:	2018 4200 3040 0200 2018 4200 3040 0202     . .B@0... .B@0..
20000414:	2018 4200 3040 0200 0390 2000 6008 0000     . .B@0..... .`..

20000424 <rf_common_desc_rfpll_off>:
20000424:	2018 4200 3040 0100 2000 4200 3040 0100     . .B@0... .B@0..
20000434:	200c 4200 2080 0000 2004 4200 3040 0100     . .B. ... .B@0..
20000444:	2004 4200 3040 0200 2004 4200 3040 fc00     . .B@0... .B@0..
20000454:	2005 4200 3048 0100                         . .BH0..

2000045c <rf_common_desc_rfrx_off>:
2000045c:	2008 4200 3040 8080 2009 4200 3040 0702     . .B@0... .B@0..
2000046c:	2010 4200 2080 0000 0424 2000 6008 0000     . .B. ..$.. .`..

2000047c <rf_common_desc_rfrx_on>:
2000047c:	20d2 4200 3040 0f0f 2008 4200 3040 8080     . .B@0... .B@0..
2000048c:	2009 4200 3040 0701 2010 4200 2088 01ff     . .B@0... .B. ..

2000049c <rf_common_desc_rftx_off>:
2000049c:	0105 4008 3040 1f05 0424 2000 6008 0000     ...@@0..$.. .`..

200004ac <rf_common_desc_rftx_on>:
200004ac:	2008 4200 3040 3f1e 20d2 4200 3048 0f03     . .B@0.?. .BH0..

200004bc <rf_common_desc_rx_setfreq>:
200004bc:	0000 0000 2020 1024 20dc 4200 3040 c080     ....  $.. .B@0..
200004cc:	20dd 4200 3040 0701 20dc 4200 3040 3c3c     . .B@0... .B@0<<
200004dc:	20e4 4200 3040 1c0c 20de 4200 3040 0404     . .B@0... .B@0..
200004ec:	2009 4200 3040 7820 2009 4200 3040 8000     . .B@0 x. .B@0..
200004fc:	200a 4200 3040 0702 20dd 4200 3040 0800     . .B@0... .B@0..
2000050c:	20e2 4200 3040 8000 20e3 4200 3040 0300     . .B@0... .B@0..
2000051c:	2000 4200 3040 0101 2004 4200 3040 0101     . .B@0... .B@0..
2000052c:	2004 4200 3040 fcfc 2005 4200 3040 0101     . .B@0... .B@0..
2000053c:	201c 4200 3040 1000 03d4 2000 6008 0000     . .B@0..... .`..

2000054c <rf_common_desc_tx_setfreq>:
2000054c:	0000 0000 2020 1024 20dc 4200 3040 c000     ....  $.. .B@0..
2000055c:	20dd 4200 3040 0700 20dc 4200 3040 3c3c     . .B@0... .B@0<<
2000056c:	20e4 4200 3040 1c08 20de 4200 3040 0404     . .B@0... .B@0..
2000057c:	2009 4200 3040 7830 2009 4200 3040 8080     . .B@00x. .B@0..
2000058c:	200a 4200 3040 0702 0105 4008 3040 1f10     . .B@0.....@@0..
2000059c:	20dd 4200 3040 0808 20e2 4200 3040 8080     . .B@0... .B@0..
200005ac:	20e3 4200 3040 0303 2000 4200 3040 0101     . .B@0... .B@0..
200005bc:	2004 4200 2080 03ff 2015 4200 3040 0606     . .B. ... .B@0..
200005cc:	201c 4200 3040 1010 1027 4200 3040 8080     . .B@0..'..B@0..
200005dc:	03d4 2000 6008 0000                         ... .`..

200005e4 <rf_pwr_lvl_map_0>:
200005e4:	100e 101a 101d 1029 102b 102d 1039 103a     ......).+.-.9.:.
200005f4:	103b 103d 184d 1888 1889 188a 188b 188c     ;.=.M...........
20000604:	188d 18ca 18cb 18cc 18ce 190c 190d 194c     ..............L.
20000614:	194d 198d 19cd 1a0d 1a4d 1a8d 1acd 1b4d     M.......M.....M.
20000624:	1bcd 1ccd 1e4d 1fce 1fce 0000               ....M.......

20000630 <rf_pwr_lvl_map_1>:
20000630:	0080 0082 008a                              ......

20000636 <rf_wb_sat_th>:
20000636:	0070                                        p.

20000638 <rf_2g4_rx_data_length>:
20000638:	0027 0000                                   '...

2000063c <ble_rx>:
    if ((type != 0x00U && type != 0x02U && type != 0x06U) || d[1] != 0x25U) return;
2000063c:	00054703          	lbu	a4,0(a0)
20000640:	04500793          	li	a5,69
20000644:	8b3d                	andi	a4,a4,15
20000646:	00e7d7b3          	srl	a5,a5,a4
2000064a:	8b85                	andi	a5,a5,1
2000064c:	c7f9                	beqz	a5,2000071a <ble_rx+0xde>
2000064e:	00154703          	lbu	a4,1(a0)
20000652:	02500793          	li	a5,37
20000656:	0cf71263          	bne	a4,a5,2000071a <ble_rx+0xde>
    rx_any++;
2000065a:	200027b7          	lui	a5,0x20002
2000065e:	cd478793          	addi	a5,a5,-812 # 20001cd4 <__data_end__>
20000662:	3087a703          	lw	a4,776(a5)
{
20000666:	1161                	addi	sp,sp,-8
20000668:	c222                	sw	s0,4(sp)
    rx_any++;
2000066a:	0705                	addi	a4,a4,1
{
2000066c:	c026                	sw	s1,0(sp)
    rx_any++;
2000066e:	30e7a423          	sw	a4,776(a5)
    while (i + 1U < MAX_RF_LENGTH) {
20000672:	4425                	li	s0,9
    uint32_t i = AD_FIRST;
20000674:	4721                	li	a4,8
        if (l == 0U || i + 1U + l > MAX_RF_LENGTH) return;
20000676:	02700293          	li	t0,39
        if (d[i + 1U] == 0xFFU && l >= 3U + MSG_LEN &&
2000067a:	0ff00593          	li	a1,255
2000067e:	43e9                	li	t2,26
    while (i + 1U < MAX_RF_LENGTH) {
20000680:	02600313          	li	t1,38
        uint32_t l = d[i];
20000684:	00e50633          	add	a2,a0,a4
20000688:	00064483          	lbu	s1,0(a2)
        if (l == 0U || i + 1U + l > MAX_RF_LENGTH) return;
2000068c:	ccad                	beqz	s1,20000706 <ble_rx+0xca>
2000068e:	00170693          	addi	a3,a4,1
20000692:	96a6                	add	a3,a3,s1
20000694:	06d2e963          	bltu	t0,a3,20000706 <ble_rx+0xca>
        if (d[i + 1U] == 0xFFU && l >= 3U + MSG_LEN &&
20000698:	942a                	add	s0,s0,a0
2000069a:	00044403          	lbu	s0,0(s0)
2000069e:	06b41863          	bne	s0,a1,2000070e <ble_rx+0xd2>
200006a2:	0693f663          	bgeu	t2,s1,2000070e <ble_rx+0xd2>
200006a6:	00264403          	lbu	s0,2(a2)
200006aa:	06b41263          	bne	s0,a1,2000070e <ble_rx+0xd2>
            d[i + 2U] == (uint8_t)(BLE_COMPANY_ID & 0xFFU) && d[i + 3U] == (uint8_t)(BLE_COMPANY_ID >> 8) &&
200006ae:	00364403          	lbu	s0,3(a2)
200006b2:	04b41e63          	bne	s0,a1,2000070e <ble_rx+0xd2>
            (d[i + 4U] == TYPE_CMD || d[i + 4U] == TYPE_REG) && d[i + 5U] == PROTO_VER) {
200006b6:	0711                	addi	a4,a4,4
200006b8:	972a                	add	a4,a4,a0
200006ba:	00074403          	lbu	s0,0(a4)
            d[i + 2U] == (uint8_t)(BLE_COMPANY_ID & 0xFFU) && d[i + 3U] == (uint8_t)(BLE_COMPANY_ID >> 8) &&
200006be:	4485                	li	s1,1
            (d[i + 4U] == TYPE_CMD || d[i + 4U] == TYPE_REG) && d[i + 5U] == PROTO_VER) {
200006c0:	1441                	addi	s0,s0,-16
            d[i + 2U] == (uint8_t)(BLE_COMPANY_ID & 0xFFU) && d[i + 3U] == (uint8_t)(BLE_COMPANY_ID >> 8) &&
200006c2:	0ff47413          	zext.b	s0,s0
200006c6:	0484e463          	bltu	s1,s0,2000070e <ble_rx+0xd2>
            (d[i + 4U] == TYPE_CMD || d[i + 4U] == TYPE_REG) && d[i + 5U] == PROTO_VER) {
200006ca:	00564403          	lbu	s0,5(a2)
200006ce:	4609                	li	a2,2
200006d0:	02c41f63          	bne	s0,a2,2000070e <ble_rx+0xd2>
            rx_app++;
200006d4:	30c7a683          	lw	a3,780(a5)
200006d8:	96a6                	add	a3,a3,s1
200006da:	30d7a623          	sw	a3,780(a5)
            if (!mail_full) {
200006de:	3107c683          	lbu	a3,784(a5)
200006e2:	e295                	bnez	a3,20000706 <ble_rx+0xca>
                for (uint32_t k = 0; k < MSG_LEN; k++) mail[k] = d[i + 4U + k];
200006e4:	31478313          	addi	t1,a5,788
200006e8:	4661                	li	a2,24
200006ea:	00d705b3          	add	a1,a4,a3
200006ee:	0005c503          	lbu	a0,0(a1)
200006f2:	00d305b3          	add	a1,t1,a3
200006f6:	0685                	addi	a3,a3,1
200006f8:	00a58023          	sb	a0,0(a1)
200006fc:	fec697e3          	bne	a3,a2,200006ea <ble_rx+0xae>
                mail_full = 1;
20000700:	4705                	li	a4,1
20000702:	30e78823          	sb	a4,784(a5)
}
20000706:	4412                	lw	s0,4(sp)
20000708:	4482                	lw	s1,0(sp)
2000070a:	0121                	addi	sp,sp,8
2000070c:	8082                	ret
    while (i + 1U < MAX_RF_LENGTH) {
2000070e:	00168413          	addi	s0,a3,1
20000712:	fe836ae3          	bltu	t1,s0,20000706 <ble_rx+0xca>
20000716:	8736                	mv	a4,a3
20000718:	b7b5                	j	20000684 <ble_rx+0x48>
2000071a:	8082                	ret

2000071c <ir_now>:
__RAM_CODE_SECTION uint32_t ir_now(void) { return REG_RD(0x42000104); }
2000071c:	420007b7          	lui	a5,0x42000
20000720:	1047a503          	lw	a0,260(a5) # 42000104 <__StackTop+0x21ffc104>
20000724:	8082                	ret

20000726 <frame_done>:
    uint8_t cmd = (uint8_t)(code >> 16), inv = (uint8_t)(code >> 24), nx;
20000726:	01055713          	srli	a4,a0,0x10
2000072a:	0ff77713          	zext.b	a4,a4
2000072e:	01855793          	srli	a5,a0,0x18
    if ((uint8_t)(cmd ^ inv) != 0xFF) return;
20000732:	8fb9                	xor	a5,a5,a4
20000734:	0ff00693          	li	a3,255
20000738:	04d79f63          	bne	a5,a3,20000796 <frame_done+0x70>
    if ((code & 0xFFFFU) != IR_ADDR_CODE || cmd > 0x1F) {   /* 타사 리모컨 : 버리고 누름 판정도 끝냄 */
2000073c:	01051613          	slli	a2,a0,0x10
20000740:	66b1                	lui	a3,0xc
20000742:	200027b7          	lui	a5,0x20002
20000746:	8241                	srli	a2,a2,0x10
20000748:	a4568693          	addi	a3,a3,-1467 # ba45 <ble_app.c.b7feea1d+0x7ca>
2000074c:	cd478793          	addi	a5,a5,-812 # 20001cd4 <__data_end__>
20000750:	00d61563          	bne	a2,a3,2000075a <frame_done+0x34>
20000754:	46fd                	li	a3,31
20000756:	00e6f863          	bgeu	a3,a4,20000766 <frame_done+0x40>
        foreign = 1;
2000075a:	4705                	li	a4,1
2000075c:	34e78c23          	sb	a4,856(a5)
        rejected = code;
20000760:	34a7ae23          	sw	a0,860(a5)
        return;
20000764:	8082                	ret
    foreign = 0;
20000766:	34078c23          	sb	zero,856(a5)
    nx = (uint8_t)((press_wr + 1U) % PRESS_Q);
2000076a:	3607c703          	lbu	a4,864(a5)
    if (nx == press_rd) return;
2000076e:	3617c683          	lbu	a3,865(a5)
    nx = (uint8_t)((press_wr + 1U) % PRESS_Q);
20000772:	0705                	addi	a4,a4,1
20000774:	8b0d                	andi	a4,a4,3
    if (nx == press_rd) return;
20000776:	02e68063          	beq	a3,a4,20000796 <frame_done+0x70>
    press_q[press_wr].code = code;
2000077a:	3607c683          	lbu	a3,864(a5)
2000077e:	068e                	slli	a3,a3,0x3
20000780:	96be                	add	a3,a3,a5
20000782:	36a6a223          	sw	a0,868(a3)
    press_q[press_wr].t0 = now;
20000786:	3607c683          	lbu	a3,864(a5)
    press_wr = nx;
2000078a:	36e78023          	sb	a4,864(a5)
    press_q[press_wr].t0 = now;
2000078e:	068e                	slli	a3,a3,0x3
20000790:	96be                	add	a3,a3,a5
20000792:	36b6a423          	sw	a1,872(a3)
}
20000796:	8082                	ret

20000798 <ir_isr>:
{
20000798:	1171                	addi	sp,sp,-4
2000079a:	c006                	sw	ra,0(sp)
    uint32_t now = ir_now();
2000079c:	3741                	jal	2000071c <ir_now>
    uint32_t gap = now - last_edge;
2000079e:	200027b7          	lui	a5,0x20002
200007a2:	cd478793          	addi	a5,a5,-812 # 20001cd4 <__data_end__>
200007a6:	3847a703          	lw	a4,900(a5)
    if (!receiving) {
200007aa:	3887c683          	lbu	a3,904(a5)
    last_edge = now;
200007ae:	38a7a223          	sw	a0,900(a5)
    uint32_t gap = now - last_edge;
200007b2:	40e50733          	sub	a4,a0,a4
    if (!receiving) {
200007b6:	ee85                	bnez	a3,200007ee <ir_isr+0x56>
        if (gap >= NEC_REPEAT_MIN && gap <= NEC_REPEAT_MAX) return;     /* 리피트 */
200007b8:	76f9                	lui	a3,0xffffe
200007ba:	0c068693          	addi	a3,a3,192 # ffffe0c0 <__StackTop+0xdfffa0c0>
200007be:	9736                	add	a4,a4,a3
200007c0:	6685                	lui	a3,0x1
200007c2:	fa068693          	addi	a3,a3,-96 # fa0 <__STACK_SIZE+0xba0>
200007c6:	06e6fe63          	bgeu	a3,a4,20000842 <ir_isr+0xaa>
        if (gap >= NEC_LEAD_MIN && gap <= NEC_LEAD_MAX) {
200007ca:	6689                	lui	a3,0x2
200007cc:	1b168693          	addi	a3,a3,433 # 21b1 <__STACK_SIZE+0x1db1>
200007d0:	00e6e963          	bltu	a3,a4,200007e2 <ir_isr+0x4a>
            receiving = 1;
200007d4:	4705                	li	a4,1
200007d6:	38e78423          	sb	a4,904(a5)
            bits = 0;
200007da:	380784a3          	sb	zero,905(a5)
            data = 0;
200007de:	3807a623          	sw	zero,908(a5)
        if (gap_cb) gap_cb();
200007e2:	3907a783          	lw	a5,912(a5)
200007e6:	cfb1                	beqz	a5,20000842 <ir_isr+0xaa>
}
200007e8:	4082                	lw	ra,0(sp)
200007ea:	0111                	addi	sp,sp,4
        if (gap_cb) gap_cb();
200007ec:	8782                	jr	a5
    if (gap >= NEC_LOGIC1_MIN && gap <= NEC_LOGIC1_MAX) {
200007ee:	8f870693          	addi	a3,a4,-1800
200007f2:	2ee00613          	li	a2,750
200007f6:	85aa                	mv	a1,a0
200007f8:	02d66d63          	bltu	a2,a3,20000832 <ir_isr+0x9a>
        data |= 1UL << bits;                                            /* 하위 비트부터 */
200007fc:	3897c683          	lbu	a3,905(a5)
20000800:	4705                	li	a4,1
20000802:	00d71733          	sll	a4,a4,a3
20000806:	38c7a683          	lw	a3,908(a5)
2000080a:	8f55                	or	a4,a4,a3
2000080c:	38e7a623          	sw	a4,908(a5)
    if (++bits >= 32) {
20000810:	3897c703          	lbu	a4,905(a5)
20000814:	46fd                	li	a3,31
20000816:	0705                	addi	a4,a4,1
20000818:	0ff77713          	zext.b	a4,a4
2000081c:	38e784a3          	sb	a4,905(a5)
20000820:	02e6f163          	bgeu	a3,a4,20000842 <ir_isr+0xaa>
        receiving = 0;
20000824:	38078423          	sb	zero,904(a5)
}
20000828:	4082                	lw	ra,0(sp)
        frame_done(data, now);
2000082a:	38c7a503          	lw	a0,908(a5)
}
2000082e:	0111                	addi	sp,sp,4
        frame_done(data, now);
20000830:	bddd                	j	20000726 <frame_done>
    } else if (!(gap >= NEC_LOGIC0_MIN && gap <= NEC_LOGIC0_MAX)) {
20000832:	c7c70713          	addi	a4,a4,-900
20000836:	25800693          	li	a3,600
2000083a:	fce6fbe3          	bgeu	a3,a4,20000810 <ir_isr+0x78>
        receiving = 0;
2000083e:	38078423          	sb	zero,904(a5)
}
20000842:	4082                	lw	ra,0(sp)
20000844:	0111                	addi	sp,sp,4
20000846:	8082                	ret

20000848 <flash_read_status>:
}

__FLASH_RAM_CODE_SECTION int flash_read_status(void)
{
    int status;
    *(reg32_t*)(REG_CMD_TYPE) = CMD_READ;
20000848:	1f0007b7          	lui	a5,0x1f000
2000084c:	4705                	li	a4,1
2000084e:	c398                	sw	a4,0(a5)
    *(reg32_t*)(REG_CMD_CODE) = 5;
20000850:	4695                	li	a3,5
20000852:	c3d4                	sw	a3,4(a5)
    *(reg32_t*)(REG_CMD_LEN ) = 1;
20000854:	c7d8                	sw	a4,12(a5)
    *(reg32_t*)(REG_CMD_REQ ) = 1;
20000856:	cfd8                	sw	a4,28(a5)

    status = *(reg32_t*)(REG_CMD_REQ);
20000858:	4fc8                	lw	a0,28(a5)
    return status;
}
2000085a:	8082                	ret

2000085c <flash_unlock>:
	//WP IO config LOW,Hardware Protected
	flash_wp_set(FLASH_WP_PIN,0);
}

__RAM_CODE_SECTION void flash_unlock(void)
{
2000085c:	1171                	addi	sp,sp,-4
	*(volatile uint8_t *)(GPIO_ATF_BASE + wp_pin) = 0;
2000085e:	400107b7          	lui	a5,0x40010
{
20000862:	c006                	sw	ra,0(sp)
	*(volatile uint8_t *)(GPIO_ATF_BASE + wp_pin) = 0;
20000864:	20078b23          	sb	zero,534(a5) # 40010216 <__StackTop+0x2000c216>
    GPIO_INOUT->GPIO_OE |= 1<<wp_pin;
20000868:	5b98                	lw	a4,48(a5)
2000086a:	004006b7          	lui	a3,0x400
2000086e:	8f55                	or	a4,a4,a3
20000870:	db98                	sw	a4,48(a5)
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | (1<<wp_pin)) : (GPIO_INOUT->GPIO_O & ~(1<<wp_pin));
20000872:	43b8                	lw	a4,64(a5)
20000874:	8f55                	or	a4,a4,a3
20000876:	c3b8                	sw	a4,64(a5)
	//WP IO config HIGH,Hardware Unprotected

	flash_wp_set(FLASH_WP_PIN,1);
	ATOMIC_SECTION_BEGIN();
20000878:	300477f3          	csrrci	a5,mstatus,8
    *(reg32_t*)(REG_CMD_TYPE) = CMD_ONLY;
2000087c:	1f0007b7          	lui	a5,0x1f000
20000880:	0007a023          	sw	zero,0(a5) # 1f000000 <__etext+0xeff8c40>
    *(reg32_t*)(REG_CMD_CODE) = 6;
20000884:	4719                	li	a4,6
20000886:	c3d8                	sw	a4,4(a5)
    *(reg32_t*)(REG_CMD_REQ ) = 1;
20000888:	4705                	li	a4,1
2000088a:	cfd8                	sw	a4,28(a5)

    flash_write_enable();

    *(reg32_t*)(REG_CMD_TYPE) = CMD_WRITE;
2000088c:	4689                	li	a3,2
2000088e:	c394                	sw	a3,0(a5)
    *(reg32_t*)(REG_CMD_CODE) = 0x01;//write status register
20000890:	c3d8                	sw	a4,4(a5)
	*(reg32_t*)(REG_CMD_LEN ) = 1; // byte
20000892:	c7d8                	sw	a4,12(a5)
	*(reg32_t*)(REG_CMD_DATA) = 0x02;
20000894:	cb94                	sw	a3,16(a5)
	*(reg32_t*)(REG_CMD_REQ ) = 1;
20000896:	cfd8                	sw	a4,28(a5)

	while(1 == (0x1 & flash_read_status()));
20000898:	3f45                	jal	20000848 <flash_read_status>
2000089a:	8905                	andi	a0,a0,1
2000089c:	fd75                	bnez	a0,20000898 <flash_unlock+0x3c>
	ATOMIC_SECTION_END();
2000089e:	300467f3          	csrrsi	a5,mstatus,8
	*(volatile uint8_t *)(GPIO_ATF_BASE + wp_pin) = 0;
200008a2:	400107b7          	lui	a5,0x40010
200008a6:	20078b23          	sb	zero,534(a5) # 40010216 <__StackTop+0x2000c216>
    GPIO_INOUT->GPIO_OE |= 1<<wp_pin;
200008aa:	5b98                	lw	a4,48(a5)
200008ac:	004006b7          	lui	a3,0x400
	
	flash_wp_set(FLASH_WP_PIN,0);
}
200008b0:	4082                	lw	ra,0(sp)
    GPIO_INOUT->GPIO_OE |= 1<<wp_pin;
200008b2:	8f55                	or	a4,a4,a3
200008b4:	db98                	sw	a4,48(a5)
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | (1<<wp_pin)) : (GPIO_INOUT->GPIO_O & ~(1<<wp_pin));
200008b6:	43b8                	lw	a4,64(a5)
200008b8:	ffc006b7          	lui	a3,0xffc00
200008bc:	16fd                	addi	a3,a3,-1 # ffbfffff <__StackTop+0xdfbfbfff>
200008be:	8f75                	and	a4,a4,a3
200008c0:	c3b8                	sw	a4,64(a5)
}
200008c2:	0111                	addi	sp,sp,4
200008c4:	8082                	ret

200008c6 <flash_sector_erase>:
 * 2. Send SE (Sector Erase) command
 * 3. Poll status register until completion
 */
__FLASH_RAM_CODE_SECTION
void flash_sector_erase(int addr)
{
200008c6:	1171                	addi	sp,sp,-4
200008c8:	c006                	sw	ra,0(sp)
	ATOMIC_SECTION_BEGIN();
200008ca:	300477f3          	csrrci	a5,mstatus,8
    *(reg32_t*)(REG_CMD_TYPE) = CMD_ONLY;
200008ce:	1f0007b7          	lui	a5,0x1f000
200008d2:	0007a023          	sw	zero,0(a5) # 1f000000 <__etext+0xeff8c40>
    *(reg32_t*)(REG_CMD_CODE) = 6;
200008d6:	4719                	li	a4,6
200008d8:	c3d8                	sw	a4,4(a5)
    *(reg32_t*)(REG_CMD_REQ ) = 1;
200008da:	4705                	li	a4,1
200008dc:	cfd8                	sw	a4,28(a5)

    flash_write_enable();

    *(reg32_t*)(REG_CMD_TYPE) = CMD_ADDR;
200008de:	468d                	li	a3,3
200008e0:	c394                	sw	a3,0(a5)
    *(reg32_t*)(REG_CMD_CODE) = 0x20;
200008e2:	02000693          	li	a3,32
200008e6:	c3d4                	sw	a3,4(a5)
    *(reg32_t*)(REG_CMD_ADDR) = addr;
200008e8:	c788                	sw	a0,8(a5)
    *(reg32_t*)(REG_CMD_REQ ) = 1;
200008ea:	cfd8                	sw	a4,28(a5)

    while(1 == (0x1 & flash_read_status())){}
200008ec:	3fb1                	jal	20000848 <flash_read_status>
200008ee:	8905                	andi	a0,a0,1
200008f0:	fd75                	bnez	a0,200008ec <flash_sector_erase+0x26>

	ATOMIC_SECTION_END();
200008f2:	300467f3          	csrrsi	a5,mstatus,8
}
200008f6:	4082                	lw	ra,0(sp)
200008f8:	0111                	addi	sp,sp,4
200008fa:	8082                	ret

200008fc <flash_page_read>:
static void flash_page_read(int addr, int * data, int len)
{
    int len_word;
    int i;

    *(reg32_t*)(REG_CMD_TYPE) = rd_cmd;
200008fc:	1f0007b7          	lui	a5,0x1f000
20000900:	4719                	li	a4,6
20000902:	c398                	sw	a4,0(a5)
    *(reg32_t*)(REG_CMD_CODE) = rd_code;
20000904:	03b00713          	li	a4,59
20000908:	c3d8                	sw	a4,4(a5)

    *(reg32_t*)(REG_CMD_ADDR) = addr;
2000090a:	c788                	sw	a0,8(a5)
    *(reg32_t*)(REG_CMD_LEN ) = len; // byte
2000090c:	c7d0                	sw	a2,12(a5)

    *(reg32_t*)(REG_CMD_REQ ) = 1;
2000090e:	4705                	li	a4,1

    len_word = (len >> 2);

    for(i=0;i<len_word;i++)
    {
        data[i] = *(reg32_t*)(REG_CMD_DATA);
20000910:	1f0006b7          	lui	a3,0x1f000
    *(reg32_t*)(REG_CMD_REQ ) = 1;
20000914:	cfd8                	sw	a4,28(a5)
    len_word = (len >> 2);
20000916:	8609                	srai	a2,a2,0x2
    for(i=0;i<len_word;i++)
20000918:	4781                	li	a5,0
        data[i] = *(reg32_t*)(REG_CMD_DATA);
2000091a:	06c1                	addi	a3,a3,16 # 1f000010 <__etext+0xeff8c50>
2000091c:	4288                	lw	a0,0(a3)
2000091e:	00279713          	slli	a4,a5,0x2
20000922:	972e                	add	a4,a4,a1
20000924:	c308                	sw	a0,0(a4)
    for(i=0;i<len_word;i++)
20000926:	0785                	addi	a5,a5,1 # 1f000001 <__etext+0xeff8c41>
20000928:	fef61ae3          	bne	a2,a5,2000091c <flash_page_read+0x20>
    }
}
2000092c:	8082                	ret

2000092e <flash_read_less_one_word>:

__RAM_CODE_SECTION
static void flash_read_less_one_word(int addr, int off, char * pbuf, int len)
{
2000092e:	1131                	addi	sp,sp,-20
20000930:	c622                	sw	s0,12(sp)
	char * ptmp = (char *)wdalignbuf;
	flash_page_read(addr, wdalignbuf, 4);
20000932:	20002437          	lui	s0,0x20002
20000936:	06840413          	addi	s0,s0,104 # 20002068 <wdalignbuf>
{
2000093a:	c22e                	sw	a1,4(sp)
2000093c:	c032                	sw	a2,0(sp)
	flash_page_read(addr, wdalignbuf, 4);
2000093e:	85a2                	mv	a1,s0
20000940:	4611                	li	a2,4
{
20000942:	c426                	sw	s1,8(sp)
20000944:	c806                	sw	ra,16(sp)
20000946:	84b6                	mv	s1,a3
	flash_page_read(addr, wdalignbuf, 4);
20000948:	3f55                	jal	200008fc <flash_page_read>
	for (int i = 0; i < len; i++)
2000094a:	4302                	lw	t1,0(sp)
2000094c:	4712                	lw	a4,4(sp)
2000094e:	4781                	li	a5,0
20000950:	0097c763          	blt	a5,s1,2000095e <flash_read_less_one_word+0x30>
	{
		pbuf[i] = ptmp[off + i];
	}
}
20000954:	40c2                	lw	ra,16(sp)
20000956:	4432                	lw	s0,12(sp)
20000958:	44a2                	lw	s1,8(sp)
2000095a:	0151                	addi	sp,sp,20
2000095c:	8082                	ret
		pbuf[i] = ptmp[off + i];
2000095e:	00f706b3          	add	a3,a4,a5
20000962:	96a2                	add	a3,a3,s0
20000964:	0006c603          	lbu	a2,0(a3)
20000968:	00f306b3          	add	a3,t1,a5
	for (int i = 0; i < len; i++)
2000096c:	0785                	addi	a5,a5,1
		pbuf[i] = ptmp[off + i];
2000096e:	00c68023          	sb	a2,0(a3)
	for (int i = 0; i < len; i++)
20000972:	bff9                	j	20000950 <flash_read_less_one_word+0x22>

20000974 <flash_page_program>:
 * 3. Write data to flash buffer
 * 4. Wait for completion
 */
__FLASH_RAM_CODE_SECTION
void flash_page_program(int addr, int * data, int len)
{
20000974:	1171                	addi	sp,sp,-4
20000976:	c006                	sw	ra,0(sp)
    int len_word;
    int i;

	ATOMIC_SECTION_BEGIN();
20000978:	300477f3          	csrrci	a5,mstatus,8
    *(reg32_t*)(REG_CMD_TYPE) = CMD_ONLY;
2000097c:	1f000737          	lui	a4,0x1f000
20000980:	00072023          	sw	zero,0(a4) # 1f000000 <__etext+0xeff8c40>
    *(reg32_t*)(REG_CMD_CODE) = 6;
20000984:	4799                	li	a5,6
20000986:	c35c                	sw	a5,4(a4)
    *(reg32_t*)(REG_CMD_REQ ) = 1;
20000988:	4785                	li	a5,1
2000098a:	cf5c                	sw	a5,28(a4)

    flash_write_enable();

    *(reg32_t*)(REG_CMD_TYPE) = wt_cmd;
2000098c:	4795                	li	a5,5
2000098e:	c31c                	sw	a5,0(a4)
    *(reg32_t*)(REG_CMD_CODE) = wt_code;
20000990:	4789                	li	a5,2
20000992:	c35c                	sw	a5,4(a4)

    *(reg32_t*)(REG_CMD_ADDR) = addr;
    *(reg32_t*)(REG_CMD_LEN ) = len; // byte

    len_word = (len >> 2);
20000994:	ffc60793          	addi	a5,a2,-4
20000998:	00f037b3          	snez	a5,a5
2000099c:	40f007b3          	neg	a5,a5
    *(reg32_t*)(REG_CMD_ADDR) = addr;
200009a0:	c708                	sw	a0,8(a4)
    len_word = (len >> 2);
200009a2:	8b9d                	andi	a5,a5,7
    *(reg32_t*)(REG_CMD_LEN ) = len; // byte
200009a4:	c750                	sw	a2,12(a4)
    len_word = (len >> 2);
200009a6:	0785                	addi	a5,a5,1

    for(i=0;i<len_word;i++)
200009a8:	4681                	li	a3,0
    {
        *(volatile reg32_t*)(REG_CMD_DATA) = data[i];
200009aa:	01070613          	addi	a2,a4,16
200009ae:	00269513          	slli	a0,a3,0x2
200009b2:	952e                	add	a0,a0,a1
200009b4:	4108                	lw	a0,0(a0)
    for(i=0;i<len_word;i++)
200009b6:	0685                	addi	a3,a3,1
        *(volatile reg32_t*)(REG_CMD_DATA) = data[i];
200009b8:	c208                	sw	a0,0(a2)
    for(i=0;i<len_word;i++)
200009ba:	fed79ae3          	bne	a5,a3,200009ae <flash_page_program+0x3a>
    }

    *(reg32_t*)(REG_CMD_REQ) = 1;
200009be:	4785                	li	a5,1
200009c0:	cf5c                	sw	a5,28(a4)

    while(1 == (0x1 & flash_read_status())){}
200009c2:	3559                	jal	20000848 <flash_read_status>
200009c4:	8905                	andi	a0,a0,1
200009c6:	fd75                	bnez	a0,200009c2 <flash_page_program+0x4e>

	ATOMIC_SECTION_END();
200009c8:	300467f3          	csrrsi	a5,mstatus,8
	
}
200009cc:	4082                	lw	ra,0(sp)
200009ce:	0111                	addi	sp,sp,4
200009d0:	8082                	ret

200009d2 <flash_write_less_one_word>:

__RAM_CODE_SECTION
static void flash_write_less_one_word(int addr, int off, char * pdata, int len)
{
200009d2:	1131                	addi	sp,sp,-20
200009d4:	c622                	sw	s0,12(sp)
200009d6:	842e                	mv	s0,a1
	char * ptmp = (char *)wdalignbuf;
	flash_page_read(addr, wdalignbuf, 4);
200009d8:	200025b7          	lui	a1,0x20002
{
200009dc:	c232                	sw	a2,4(sp)
	flash_page_read(addr, wdalignbuf, 4);
200009de:	06858593          	addi	a1,a1,104 # 20002068 <wdalignbuf>
200009e2:	4611                	li	a2,4
{
200009e4:	c426                	sw	s1,8(sp)
200009e6:	c806                	sw	ra,16(sp)
200009e8:	c02a                	sw	a0,0(sp)
200009ea:	84b6                	mv	s1,a3
	flash_page_read(addr, wdalignbuf, 4);
200009ec:	3f01                	jal	200008fc <flash_page_read>

	for (int i = 0; i < len; i++)
200009ee:	4312                	lw	t1,4(sp)
200009f0:	20002737          	lui	a4,0x20002
200009f4:	4781                	li	a5,0
200009f6:	06870593          	addi	a1,a4,104 # 20002068 <wdalignbuf>
200009fa:	0097c963          	blt	a5,s1,20000a0c <flash_write_less_one_word+0x3a>
	{
		ptmp[off + i] = pdata[i];
	}

	flash_page_program(addr, wdalignbuf, 4);
}
200009fe:	4432                	lw	s0,12(sp)
	flash_page_program(addr, wdalignbuf, 4);
20000a00:	4502                	lw	a0,0(sp)
}
20000a02:	40c2                	lw	ra,16(sp)
20000a04:	44a2                	lw	s1,8(sp)
	flash_page_program(addr, wdalignbuf, 4);
20000a06:	4611                	li	a2,4
}
20000a08:	0151                	addi	sp,sp,20
	flash_page_program(addr, wdalignbuf, 4);
20000a0a:	b7ad                	j	20000974 <flash_page_program>
		ptmp[off + i] = pdata[i];
20000a0c:	00f306b3          	add	a3,t1,a5
20000a10:	0006c603          	lbu	a2,0(a3)
20000a14:	00f406b3          	add	a3,s0,a5
20000a18:	96ae                	add	a3,a3,a1
20000a1a:	00c68023          	sb	a2,0(a3)
	for (int i = 0; i < len; i++)
20000a1e:	0785                	addi	a5,a5,1
20000a20:	bfe9                	j	200009fa <flash_write_less_one_word+0x28>

20000a22 <flash_get_uid>:
 * @cmd RDID (Read Identification) 0x4B
 */
__RAM_CODE_SECTION void flash_get_uid( uint32_t * data)
{
	int i=0;
	*(reg32_t*)(REG_CMD_TYPE) = CMD_ADDR_READ;
20000a22:	1f0007b7          	lui	a5,0x1f000
20000a26:	4711                	li	a4,4
20000a28:	c398                	sw	a4,0(a5)
    *(reg32_t*)(REG_CMD_CODE) = 0x4B;
20000a2a:	04b00713          	li	a4,75
20000a2e:	c3d8                	sw	a4,4(a5)
    *(reg32_t*)(REG_CMD_LEN)  = 16;
20000a30:	4741                	li	a4,16
20000a32:	c7d8                	sw	a4,12(a5)
	*(reg32_t*)(REG_CMD_ADDR) = 0x00000000;
20000a34:	0007a423          	sw	zero,8(a5) # 1f000008 <__etext+0xeff8c48>
    *(reg32_t*)(REG_CMD_REQ)  = 1;
20000a38:	4705                	li	a4,1
20000a3a:	cfd8                	sw	a4,28(a5)

    for(i=0;i<4;i++)
    {
        data[i] = *(reg32_t*)(REG_CMD_DATA);
20000a3c:	4b98                	lw	a4,16(a5)
20000a3e:	c118                	sw	a4,0(a0)
20000a40:	4b98                	lw	a4,16(a5)
20000a42:	c158                	sw	a4,4(a0)
20000a44:	4b98                	lw	a4,16(a5)
20000a46:	c518                	sw	a4,8(a0)
20000a48:	4b9c                	lw	a5,16(a5)
20000a4a:	c55c                	sw	a5,12(a0)
    }
}
20000a4c:	8082                	ret

20000a4e <dev_radar_pause>:
{
20000a4e:	1171                	addi	sp,sp,-4
    timer_disable(TIMER1);
20000a50:	4505                	li	a0,1
{
20000a52:	c006                	sw	ra,0(sp)
    timer_disable(TIMER1);
20000a54:	f0000097          	auipc	ra,0xf0000
20000a58:	ec6080e7          	jalr	-314(ra) # 1000091a <timer_disable>
    pause_req = 1;
20000a5c:	200027b7          	lui	a5,0x20002
20000a60:	cd478793          	addi	a5,a5,-812 # 20001cd4 <__data_end__>
20000a64:	4705                	li	a4,1
20000a66:	3ae78e23          	sb	a4,956(a5)
}
20000a6a:	4082                	lw	ra,0(sp)
20000a6c:	0111                	addi	sp,sp,4
20000a6e:	8082                	ret

20000a70 <flash_get_device_addr.constprop.0>:
}

#define ADDR_SZ  6

__RAM_CODE_SECTION
void flash_get_device_addr(uint8_t *dev_addr)
20000a70:	1121                	addi	sp,sp,-24
{
   uint32_t data[5];
   uint8_t * psrc = (uint8_t *)data;

   flash_get_uid(data);
20000a72:	850a                	mv	a0,sp
void flash_get_device_addr(uint8_t *dev_addr)
20000a74:	ca06                	sw	ra,20(sp)
   flash_get_uid(data);
20000a76:	3775                	jal	20000a22 <flash_get_uid>

    psrc[16] = psrc[0];
20000a78:	00015783          	lhu	a5,0(sp)
    psrc[17] = psrc[1];

    for (int i = 0; i < ADDR_SZ; i++)
    {
       dev_addr[i] = psrc[i] ^ psrc[i + 6] ^ psrc[i + 12];
20000a7c:	20002637          	lui	a2,0x20002
    for (int i = 0; i < ADDR_SZ; i++)
20000a80:	4681                	li	a3,0
    psrc[16] = psrc[0];
20000a82:	00f11823          	sh	a5,16(sp)
       dev_addr[i] = psrc[i] ^ psrc[i + 6] ^ psrc[i + 12];
20000a86:	fbc60613          	addi	a2,a2,-68 # 20001fbc <lamp_addr>
20000a8a:	878a                	mv	a5,sp
    for (int i = 0; i < ADDR_SZ; i++)
20000a8c:	4599                	li	a1,6
       dev_addr[i] = psrc[i] ^ psrc[i + 6] ^ psrc[i + 12];
20000a8e:	0067c303          	lbu	t1,6(a5)
20000a92:	0007c703          	lbu	a4,0(a5)
20000a96:	00d60533          	add	a0,a2,a3
    for (int i = 0; i < ADDR_SZ; i++)
20000a9a:	0685                	addi	a3,a3,1
       dev_addr[i] = psrc[i] ^ psrc[i + 6] ^ psrc[i + 12];
20000a9c:	00674733          	xor	a4,a4,t1
20000aa0:	00c7c303          	lbu	t1,12(a5)
    for (int i = 0; i < ADDR_SZ; i++)
20000aa4:	0785                	addi	a5,a5,1
       dev_addr[i] = psrc[i] ^ psrc[i + 6] ^ psrc[i + 12];
20000aa6:	00674733          	xor	a4,a4,t1
20000aaa:	00e50023          	sb	a4,0(a0)
    for (int i = 0; i < ADDR_SZ; i++)
20000aae:	feb690e3          	bne	a3,a1,20000a8e <flash_get_device_addr.constprop.0+0x1e>
    }
}
20000ab2:	40d2                	lw	ra,20(sp)
20000ab4:	0161                	addi	sp,sp,24
20000ab6:	8082                	ret

20000ab8 <compress>:
{
20000ab8:	f7410113          	addi	sp,sp,-140
20000abc:	c506                	sw	ra,136(sp)
20000abe:	c322                	sw	s0,132(sp)
20000ac0:	c126                	sw	s1,128(sp)
20000ac2:	c82a                	sw	a0,16(sp)
20000ac4:	0098                	addi	a4,sp,64
20000ac6:	04058613          	addi	a2,a1,64
        w[i] = ((uint32_t)block[4U * i] << 24) | ((uint32_t)block[4U * i + 1U] << 16) |
20000aca:	0005c783          	lbu	a5,0(a1)
20000ace:	0015c683          	lbu	a3,1(a1)
    for (i = 0; i < 16U; i++)
20000ad2:	0591                	addi	a1,a1,4
        w[i] = ((uint32_t)block[4U * i] << 24) | ((uint32_t)block[4U * i + 1U] << 16) |
20000ad4:	07e2                	slli	a5,a5,0x18
20000ad6:	06c2                	slli	a3,a3,0x10
               ((uint32_t)block[4U * i + 2U] << 8) | (uint32_t)block[4U * i + 3U];
20000ad8:	8fd5                	or	a5,a5,a3
20000ada:	fff5c683          	lbu	a3,-1(a1)
20000ade:	8fd5                	or	a5,a5,a3
20000ae0:	ffe5c683          	lbu	a3,-2(a1)
20000ae4:	06a2                	slli	a3,a3,0x8
20000ae6:	8fd5                	or	a5,a5,a3
        w[i] = ((uint32_t)block[4U * i] << 24) | ((uint32_t)block[4U * i + 1U] << 16) |
20000ae8:	c31c                	sw	a5,0(a4)
    for (i = 0; i < 16U; i++)
20000aea:	0711                	addi	a4,a4,4
20000aec:	fcb61fe3          	bne	a2,a1,20000aca <compress+0x12>
    memcpy(v, h, sizeof(v));
20000af0:	45c2                	lw	a1,16(sp)
20000af2:	02000613          	li	a2,32
20000af6:	00c10533          	add	a0,sp,a2
20000afa:	f0006097          	auipc	ra,0xf0006
20000afe:	b6e080e7          	jalr	-1170(ra) # 10006668 <memcpy>
    for (i = 0; i < 64U; i++) {
20000b02:	5672                	lw	a2,60(sp)
20000b04:	5732                	lw	a4,44(sp)
20000b06:	5682                	lw	a3,32(sp)
20000b08:	c432                	sw	a2,8(sp)
20000b0a:	5652                	lw	a2,52(sp)
20000b0c:	c63a                	sw	a4,12(sp)
20000b0e:	57c2                	lw	a5,48(sp)
20000b10:	c032                	sw	a2,0(sp)
20000b12:	5662                	lw	a2,56(sp)
             k_const[i] + w[i & 15U];
20000b14:	20000737          	lui	a4,0x20000
20000b18:	5312                	lw	t1,36(sp)
20000b1a:	52a2                	lw	t0,40(sp)
20000b1c:	12870713          	addi	a4,a4,296 # 20000128 <k_const>
20000b20:	c232                	sw	a2,4(sp)
    memcpy(v, h, sizeof(v));
20000b22:	4481                	li	s1,0
             k_const[i] + w[i & 15U];
20000b24:	ce3a                	sw	a4,28(sp)
        if (i >= 16U) {
20000b26:	8626                	mv	a2,s1
            w[i & 15U] += (ROR(s0, 7) ^ ROR(s0, 18) ^ (s0 >> 3)) + w[(i + 9U) & 15U] +
20000b28:	00f67713          	andi	a4,a2,15
20000b2c:	cc3a                	sw	a4,24(sp)
        if (i >= 16U) {
20000b2e:	473d                	li	a4,15
            s0 = w[(i + 1U) & 15U];
20000b30:	0485                	addi	s1,s1,1
        if (i >= 16U) {
20000b32:	06c77f63          	bgeu	a4,a2,20000bb0 <compress+0xf8>
            s0 = w[(i + 1U) & 15U];
20000b36:	8f65                	and	a4,a4,s1
20000b38:	008c                	addi	a1,sp,64
20000b3a:	070a                	slli	a4,a4,0x2
20000b3c:	972e                	add	a4,a4,a1
20000b3e:	430c                	lw	a1,0(a4)
            s1 = w[(i + 14U) & 15U];
20000b40:	00e60713          	addi	a4,a2,14
20000b44:	8b3d                	andi	a4,a4,15
20000b46:	0088                	addi	a0,sp,64
20000b48:	070a                	slli	a4,a4,0x2
20000b4a:	972a                	add	a4,a4,a0
20000b4c:	4308                	lw	a0,0(a4)
            w[i & 15U] += (ROR(s0, 7) ^ ROR(s0, 18) ^ (s0 >> 3)) + w[(i + 9U) & 15U] +
20000b4e:	00f67713          	andi	a4,a2,15
20000b52:	00271393          	slli	t2,a4,0x2
20000b56:	0098                	addi	a4,sp,64
20000b58:	971e                	add	a4,a4,t2
20000b5a:	ca3a                	sw	a4,20(sp)
20000b5c:	0075d413          	srli	s0,a1,0x7
20000b60:	01959713          	slli	a4,a1,0x19
20000b64:	8c59                	or	s0,s0,a4
20000b66:	00e59393          	slli	t2,a1,0xe
20000b6a:	0125d713          	srli	a4,a1,0x12
20000b6e:	00776733          	or	a4,a4,t2
20000b72:	8f21                	xor	a4,a4,s0
20000b74:	818d                	srli	a1,a1,0x3
20000b76:	8f2d                	xor	a4,a4,a1
20000b78:	00960593          	addi	a1,a2,9
20000b7c:	89bd                	andi	a1,a1,15
20000b7e:	0080                	addi	s0,sp,64
20000b80:	058a                	slli	a1,a1,0x2
20000b82:	95a2                	add	a1,a1,s0
20000b84:	4452                	lw	s0,20(sp)
20000b86:	418c                	lw	a1,0(a1)
                          (ROR(s1, 17) ^ ROR(s1, 19) ^ (s1 >> 10));
20000b88:	00d51393          	slli	t2,a0,0xd
            w[i & 15U] += (ROR(s0, 7) ^ ROR(s0, 18) ^ (s0 >> 3)) + w[(i + 9U) & 15U] +
20000b8c:	4000                	lw	s0,0(s0)
20000b8e:	95a2                	add	a1,a1,s0
20000b90:	972e                	add	a4,a4,a1
                          (ROR(s1, 17) ^ ROR(s1, 19) ^ (s1 >> 10));
20000b92:	01155413          	srli	s0,a0,0x11
20000b96:	00f51593          	slli	a1,a0,0xf
20000b9a:	8c4d                	or	s0,s0,a1
20000b9c:	01355593          	srli	a1,a0,0x13
20000ba0:	0075e5b3          	or	a1,a1,t2
20000ba4:	8da1                	xor	a1,a1,s0
20000ba6:	8129                	srli	a0,a0,0xa
20000ba8:	8da9                	xor	a1,a1,a0
            w[i & 15U] += (ROR(s0, 7) ^ ROR(s0, 18) ^ (s0 >> 3)) + w[(i + 9U) & 15U] +
20000baa:	972e                	add	a4,a4,a1
20000bac:	45d2                	lw	a1,20(sp)
20000bae:	c198                	sw	a4,0(a1)
        t1 = v[7] + (ROR(e, 6) ^ ROR(e, 11) ^ ROR(e, 25)) + ((e & v[5]) ^ (~e & v[6])) +
20000bb0:	01a79593          	slli	a1,a5,0x1a
20000bb4:	0067d713          	srli	a4,a5,0x6
20000bb8:	8f4d                	or	a4,a4,a1
20000bba:	01579513          	slli	a0,a5,0x15
20000bbe:	00b7d593          	srli	a1,a5,0xb
20000bc2:	8dc9                	or	a1,a1,a0
20000bc4:	8f2d                	xor	a4,a4,a1
20000bc6:	00779513          	slli	a0,a5,0x7
20000bca:	0197d593          	srli	a1,a5,0x19
20000bce:	8dc9                	or	a1,a1,a0
20000bd0:	4512                	lw	a0,4(sp)
20000bd2:	8db9                	xor	a1,a1,a4
20000bd4:	fff7c713          	not	a4,a5
20000bd8:	8f69                	and	a4,a4,a0
20000bda:	4502                	lw	a0,0(sp)
             k_const[i] + w[i & 15U];
20000bdc:	060a                	slli	a2,a2,0x2
        t2 = (ROR(a, 2) ^ ROR(a, 13) ^ ROR(a, 22)) + ((a & v[1]) ^ (a & v[2]) ^ (v[1] & v[2]));
20000bde:	01369393          	slli	t2,a3,0x13
        t1 = v[7] + (ROR(e, 6) ^ ROR(e, 11) ^ ROR(e, 25)) + ((e & v[5]) ^ (~e & v[6])) +
20000be2:	8d7d                	and	a0,a0,a5
20000be4:	8f29                	xor	a4,a4,a0
20000be6:	972e                	add	a4,a4,a1
             k_const[i] + w[i & 15U];
20000be8:	45f2                	lw	a1,28(sp)
20000bea:	962e                	add	a2,a2,a1
        t1 = v[7] + (ROR(e, 6) ^ ROR(e, 11) ^ ROR(e, 25)) + ((e & v[5]) ^ (~e & v[6])) +
20000bec:	4210                	lw	a2,0(a2)
             k_const[i] + w[i & 15U];
20000bee:	008c                	addi	a1,sp,64
        t1 = v[7] + (ROR(e, 6) ^ ROR(e, 11) ^ ROR(e, 25)) + ((e & v[5]) ^ (~e & v[6])) +
20000bf0:	963a                	add	a2,a2,a4
             k_const[i] + w[i & 15U];
20000bf2:	4762                	lw	a4,24(sp)
20000bf4:	070a                	slli	a4,a4,0x2
20000bf6:	972e                	add	a4,a4,a1
        t1 = v[7] + (ROR(e, 6) ^ ROR(e, 11) ^ ROR(e, 25)) + ((e & v[5]) ^ (~e & v[6])) +
20000bf8:	4318                	lw	a4,0(a4)
        t2 = (ROR(a, 2) ^ ROR(a, 13) ^ ROR(a, 22)) + ((a & v[1]) ^ (a & v[2]) ^ (v[1] & v[2]));
20000bfa:	0026d593          	srli	a1,a3,0x2
        t1 = v[7] + (ROR(e, 6) ^ ROR(e, 11) ^ ROR(e, 25)) + ((e & v[5]) ^ (~e & v[6])) +
20000bfe:	963a                	add	a2,a2,a4
20000c00:	4722                	lw	a4,8(sp)
20000c02:	963a                	add	a2,a2,a4
        v[7] = v[6];  v[6] = v[5];  v[5] = v[4];  v[4] = v[3] + t1;
20000c04:	4732                	lw	a4,12(sp)
        v[3] = v[2];  v[2] = v[1];  v[1] = v[0];  v[0] = t1 + t2;
20000c06:	c616                	sw	t0,12(sp)
        v[7] = v[6];  v[6] = v[5];  v[5] = v[4];  v[4] = v[3] + t1;
20000c08:	00e60533          	add	a0,a2,a4
        t2 = (ROR(a, 2) ^ ROR(a, 13) ^ ROR(a, 22)) + ((a & v[1]) ^ (a & v[2]) ^ (v[1] & v[2]));
20000c0c:	01e69713          	slli	a4,a3,0x1e
20000c10:	8dd9                	or	a1,a1,a4
20000c12:	00d6d713          	srli	a4,a3,0xd
20000c16:	00776733          	or	a4,a4,t2
20000c1a:	8db9                	xor	a1,a1,a4
20000c1c:	00a69393          	slli	t2,a3,0xa
20000c20:	0166d713          	srli	a4,a3,0x16
20000c24:	00776733          	or	a4,a4,t2
20000c28:	8f2d                	xor	a4,a4,a1
20000c2a:	005345b3          	xor	a1,t1,t0
20000c2e:	8df5                	and	a1,a1,a3
20000c30:	005373b3          	and	t2,t1,t0
20000c34:	0075c5b3          	xor	a1,a1,t2
20000c38:	972e                	add	a4,a4,a1
        v[3] = v[2];  v[2] = v[1];  v[1] = v[0];  v[0] = t1 + t2;
20000c3a:	9732                	add	a4,a4,a2
        v[7] = v[6];  v[6] = v[5];  v[5] = v[4];  v[4] = v[3] + t1;
20000c3c:	4612                	lw	a2,4(sp)
20000c3e:	c432                	sw	a2,8(sp)
    for (i = 0; i < 64U; i++) {
20000c40:	04000613          	li	a2,64
20000c44:	02c49e63          	bne	s1,a2,20000c80 <compress+0x1c8>
20000c48:	4592                	lw	a1,4(sp)
20000c4a:	da3e                	sw	a5,52(sp)
20000c4c:	47c2                	lw	a5,16(sp)
20000c4e:	de2e                	sw	a1,60(sp)
20000c50:	4582                	lw	a1,0(sp)
20000c52:	d03a                	sw	a4,32(sp)
20000c54:	d82a                	sw	a0,48(sp)
20000c56:	dc2e                	sw	a1,56(sp)
20000c58:	d616                	sw	t0,44(sp)
20000c5a:	d41a                	sw	t1,40(sp)
20000c5c:	d236                	sw	a3,36(sp)
20000c5e:	1018                	addi	a4,sp,32
20000c60:	02078613          	addi	a2,a5,32
    for (i = 0; i < 8U; i++) h[i] += v[i];
20000c64:	4394                	lw	a3,0(a5)
20000c66:	430c                	lw	a1,0(a4)
20000c68:	0711                	addi	a4,a4,4
20000c6a:	96ae                	add	a3,a3,a1
20000c6c:	c394                	sw	a3,0(a5)
20000c6e:	0791                	addi	a5,a5,4
20000c70:	fef61ae3          	bne	a2,a5,20000c64 <compress+0x1ac>
}
20000c74:	40aa                	lw	ra,136(sp)
20000c76:	441a                	lw	s0,132(sp)
20000c78:	448a                	lw	s1,128(sp)
20000c7a:	08c10113          	addi	sp,sp,140
20000c7e:	8082                	ret
        v[3] = v[2];  v[2] = v[1];  v[1] = v[0];  v[0] = t1 + t2;
20000c80:	829a                	mv	t0,t1
20000c82:	8336                	mv	t1,a3
        v[7] = v[6];  v[6] = v[5];  v[5] = v[4];  v[4] = v[3] + t1;
20000c84:	4682                	lw	a3,0(sp)
20000c86:	c03e                	sw	a5,0(sp)
20000c88:	87aa                	mv	a5,a0
20000c8a:	c236                	sw	a3,4(sp)
        v[3] = v[2];  v[2] = v[1];  v[1] = v[0];  v[0] = t1 + t2;
20000c8c:	86ba                	mv	a3,a4
20000c8e:	bd61                	j	20000b26 <compress+0x6e>

20000c90 <flashProgram.isra.0>:
static int flashProgram(char* dst, char *src, int length)
20000c90:	1101                	addi	sp,sp,-32
20000c92:	cc22                	sw	s0,24(sp)
20000c94:	ca26                	sw	s1,20(sp)
20000c96:	872e                	mv	a4,a1
	src_addr = (int)src;
20000c98:	842e                	mv	s0,a1
static int flashProgram(char* dst, char *src, int length)
20000c9a:	ce06                	sw	ra,28(sp)
	ua_off = dst_addr & 0x3;
20000c9c:	00357593          	andi	a1,a0,3
static int flashProgram(char* dst, char *src, int length)
20000ca0:	84b2                	mv	s1,a2
20000ca2:	832a                	mv	t1,a0
	if (ua_off > 0)
20000ca4:	c19d                	beqz	a1,20000cca <flashProgram.isra.0+0x3a>
	ua_len = 4 - ua_off;
20000ca6:	4791                	li	a5,4
20000ca8:	40b78433          	sub	s0,a5,a1
	ua_len = (ua_len > rm_len) ? rm_len:ua_len;
20000cac:	00865363          	bge	a2,s0,20000cb2 <flashProgram.isra.0+0x22>
20000cb0:	8432                	mv	s0,a2
		dst_addr = dst_addr & (~0x3);
20000cb2:	9971                	andi	a0,a0,-4
		flash_write_less_one_word(dst_addr, ua_off, src, ua_len);
20000cb4:	86a2                	mv	a3,s0
20000cb6:	863a                	mv	a2,a4
20000cb8:	c23a                	sw	a4,4(sp)
20000cba:	c02a                	sw	a0,0(sp)
20000cbc:	3b19                	jal	200009d2 <flash_write_less_one_word>
		dst_addr += 4; //word aligned
20000cbe:	4502                	lw	a0,0(sp)
		src_addr += ua_len;
20000cc0:	4712                	lw	a4,4(sp)
		rm_len -= ua_len;
20000cc2:	8c81                	sub	s1,s1,s0
		dst_addr += 4; //word aligned
20000cc4:	00450313          	addi	t1,a0,4
		src_addr += ua_len;
20000cc8:	943a                	add	s0,s0,a4
		for (int i = 0; i < cur_tms; i++)
20000cca:	c002                	sw	zero,0(sp)
20000ccc:	4615                	li	a2,5
	while(rm_len >= 4)
20000cce:	468d                	li	a3,3
20000cd0:	0296d663          	bge	a3,s1,20000cfc <flashProgram.isra.0+0x6c>
		int cur_tms = (rm_len >> cur_len_bits);
20000cd4:	40c4d7b3          	sra	a5,s1,a2
				memcpy(wdalignbuf, (void *)src_addr, (1 << cur_len_bits));
20000cd8:	4685                	li	a3,1
		int cur_tms = (rm_len >> cur_len_bits);
20000cda:	c23e                	sw	a5,4(sp)
				memcpy(wdalignbuf, (void *)src_addr, (1 << cur_len_bits));
20000cdc:	00c69633          	sll	a2,a3,a2
		for (int i = 0; i < cur_tms; i++)
20000ce0:	4281                	li	t0,0
20000ce2:	4792                	lw	a5,4(sp)
20000ce4:	02579763          	bne	a5,t0,20000d12 <flashProgram.isra.0+0x82>
20000ce8:	4782                	lw	a5,0(sp)
	    rm_len = (rm_len & ((1 << cur_len_bits) - 1));
20000cea:	167d                	addi	a2,a2,-1
20000cec:	8cf1                	and	s1,s1,a2
20000cee:	00178693          	addi	a3,a5,1
20000cf2:	4785                	li	a5,1
			cur_len_bits = 2;
20000cf4:	4609                	li	a2,2
20000cf6:	c03e                	sw	a5,0(sp)
		if (5 == cur_len_bits)
20000cf8:	fcc69be3          	bne	a3,a2,20000cce <flashProgram.isra.0+0x3e>
	if (rm_len > 0)
20000cfc:	04905b63          	blez	s1,20000d52 <flashProgram.isra.0+0xc2>
		flash_write_less_one_word(dst_addr, 0, (char *)src_addr, rm_len);
20000d00:	8622                	mv	a2,s0
}
20000d02:	4462                	lw	s0,24(sp)
20000d04:	40f2                	lw	ra,28(sp)
		flash_write_less_one_word(dst_addr, 0, (char *)src_addr, rm_len);
20000d06:	86a6                	mv	a3,s1
}
20000d08:	44d2                	lw	s1,20(sp)
		flash_write_less_one_word(dst_addr, 0, (char *)src_addr, rm_len);
20000d0a:	4581                	li	a1,0
20000d0c:	851a                	mv	a0,t1
}
20000d0e:	6105                	addi	sp,sp,32
		flash_write_less_one_word(dst_addr, 0, (char *)src_addr, rm_len);
20000d10:	b1c9                	j	200009d2 <flash_write_less_one_word>
			if (0 != (cur_src & 0x3))
20000d12:	00347693          	andi	a3,s0,3
			int cur_src = src_addr;
20000d16:	85a2                	mv	a1,s0
			if (0 != (cur_src & 0x3))
20000d18:	c28d                	beqz	a3,20000d3a <flashProgram.isra.0+0xaa>
				memcpy(wdalignbuf, (void *)src_addr, (1 << cur_len_bits));
20000d1a:	200026b7          	lui	a3,0x20002
20000d1e:	06868693          	addi	a3,a3,104 # 20002068 <wdalignbuf>
20000d22:	8536                	mv	a0,a3
20000d24:	c816                	sw	t0,16(sp)
20000d26:	c61a                	sw	t1,12(sp)
20000d28:	c432                	sw	a2,8(sp)
20000d2a:	f0006097          	auipc	ra,0xf0006
20000d2e:	93e080e7          	jalr	-1730(ra) # 10006668 <memcpy>
				cur_src = (int)wdalignbuf;
20000d32:	42c2                	lw	t0,16(sp)
20000d34:	4332                	lw	t1,12(sp)
20000d36:	4622                	lw	a2,8(sp)
20000d38:	85aa                	mv	a1,a0
			flash_page_program(dst_addr, (int *)cur_src, (1 << cur_len_bits));
20000d3a:	851a                	mv	a0,t1
20000d3c:	c816                	sw	t0,16(sp)
20000d3e:	c632                	sw	a2,12(sp)
20000d40:	c41a                	sw	t1,8(sp)
20000d42:	390d                	jal	20000974 <flash_page_program>
			src_addr += (1 << cur_len_bits);
20000d44:	4632                	lw	a2,12(sp)
			dst_addr += (1 << cur_len_bits);
20000d46:	4322                	lw	t1,8(sp)
		for (int i = 0; i < cur_tms; i++)
20000d48:	42c2                	lw	t0,16(sp)
			src_addr += (1 << cur_len_bits);
20000d4a:	9432                	add	s0,s0,a2
			dst_addr += (1 << cur_len_bits);
20000d4c:	9332                	add	t1,t1,a2
		for (int i = 0; i < cur_tms; i++)
20000d4e:	0285                	addi	t0,t0,1
20000d50:	bf49                	j	20000ce2 <flashProgram.isra.0+0x52>
}
20000d52:	40f2                	lw	ra,28(sp)
20000d54:	4462                	lw	s0,24(sp)
20000d56:	44d2                	lw	s1,20(sp)
20000d58:	6105                	addi	sp,sp,32
20000d5a:	8082                	ret

20000d5c <flash_write>:
	flashProgram((char *)addr, (char *)buf,  len);
20000d5c:	bf15                	j	20000c90 <flashProgram.isra.0>

20000d5e <flashRead.isra.0>:
static int flashRead(char* dst, char *src, int length){
20000d5e:	fdc10113          	addi	sp,sp,-36
20000d62:	ce22                	sw	s0,28(sp)
20000d64:	cc26                	sw	s1,24(sp)
20000d66:	832e                	mv	t1,a1
	src_addr = (int)src;
20000d68:	84ae                	mv	s1,a1
static int flashRead(char* dst, char *src, int length){
20000d6a:	d006                	sw	ra,32(sp)
	ua_off = src_addr & 0x3;
20000d6c:	898d                	andi	a1,a1,3
static int flashRead(char* dst, char *src, int length){
20000d6e:	87b2                	mv	a5,a2
20000d70:	842a                	mv	s0,a0
	if (ua_off > 0)
20000d72:	c585                	beqz	a1,20000d9a <flashRead.isra.0+0x3c>
	ua_len = 4 - ua_off;
20000d74:	4411                	li	s0,4
20000d76:	8c0d                	sub	s0,s0,a1
20000d78:	82aa                	mv	t0,a0
	ua_len = (ua_len > rm_len) ? rm_len:ua_len;
20000d7a:	00865363          	bge	a2,s0,20000d80 <flashRead.isra.0+0x22>
20000d7e:	8432                	mv	s0,a2
		src_addr = src_addr & (~0x3);
20000d80:	ffc37493          	andi	s1,t1,-4
		flash_read_less_one_word(src_addr, ua_off, dst, ua_len);
20000d84:	86a2                	mv	a3,s0
20000d86:	8616                	mv	a2,t0
20000d88:	8526                	mv	a0,s1
20000d8a:	c23e                	sw	a5,4(sp)
20000d8c:	c016                	sw	t0,0(sp)
20000d8e:	3645                	jal	2000092e <flash_read_less_one_word>
		rm_len -= ua_len;
20000d90:	4792                	lw	a5,4(sp)
		dst_addr += ua_len;
20000d92:	4282                	lw	t0,0(sp)
		src_addr += 4;  //word aligned
20000d94:	0491                	addi	s1,s1,4
		rm_len -= ua_len;
20000d96:	8f81                	sub	a5,a5,s0
		dst_addr += ua_len;
20000d98:	9416                	add	s0,s0,t0
			cur_len_bits = 2;
20000d9a:	4695                	li	a3,5
	while(rm_len >= 4)
20000d9c:	460d                	li	a2,3
20000d9e:	00f64e63          	blt	a2,a5,20000dba <flashRead.isra.0+0x5c>
	if (rm_len > 0)
20000da2:	08f05b63          	blez	a5,20000e38 <flashRead.isra.0+0xda>
		flash_read_less_one_word(src_addr, 0, (char *)dst_addr, rm_len);
20000da6:	8622                	mv	a2,s0
}
20000da8:	4472                	lw	s0,28(sp)
20000daa:	5082                	lw	ra,32(sp)
		flash_read_less_one_word(src_addr, 0, (char *)dst_addr, rm_len);
20000dac:	8526                	mv	a0,s1
}
20000dae:	44e2                	lw	s1,24(sp)
		flash_read_less_one_word(src_addr, 0, (char *)dst_addr, rm_len);
20000db0:	86be                	mv	a3,a5
20000db2:	4581                	li	a1,0
}
20000db4:	02410113          	addi	sp,sp,36
		flash_read_less_one_word(src_addr, 0, (char *)dst_addr, rm_len);
20000db8:	be9d                	j	2000092e <flash_read_less_one_word>
		int cur_tms = (rm_len >> cur_len_bits);
20000dba:	40d7d733          	sra	a4,a5,a3
20000dbe:	c03a                	sw	a4,0(sp)
		for (int i = 0; i < cur_tms; i++)
20000dc0:	4301                	li	t1,0
20000dc2:	4702                	lw	a4,0(sp)
20000dc4:	4605                	li	a2,1
20000dc6:	00671e63          	bne	a4,t1,20000de2 <flashRead.isra.0+0x84>
	    rm_len = (rm_len & ((1 << cur_len_bits) - 1));
20000dca:	00d61633          	sll	a2,a2,a3
20000dce:	167d                	addi	a2,a2,-1
		if (5 == cur_len_bits)
20000dd0:	4595                	li	a1,5
	    rm_len = (rm_len & ((1 << cur_len_bits) - 1));
20000dd2:	8ff1                	and	a5,a5,a2
20000dd4:	4611                	li	a2,4
		if (5 == cur_len_bits)
20000dd6:	04b68f63          	beq	a3,a1,20000e34 <flashRead.isra.0+0xd6>
		else if (4 == cur_len_bits)
20000dda:	fcc694e3          	bne	a3,a2,20000da2 <flashRead.isra.0+0x44>
			cur_len_bits = 2;
20000dde:	4689                	li	a3,2
20000de0:	bf75                	j	20000d9c <flashRead.isra.0+0x3e>
			if (0 != (cur_dst & 0x3))
20000de2:	00347513          	andi	a0,s0,3
			int cur_dst = dst_addr;
20000de6:	85a2                	mv	a1,s0
			if (0 != (cur_dst & 0x3))
20000de8:	c509                	beqz	a0,20000df2 <flashRead.isra.0+0x94>
				cur_dst = (int)wdalignbuf;
20000dea:	200025b7          	lui	a1,0x20002
20000dee:	06858593          	addi	a1,a1,104 # 20002068 <wdalignbuf>
			flash_page_read(src_addr, (int *)cur_dst, (1 << cur_len_bits));
20000df2:	00d61633          	sll	a2,a2,a3
20000df6:	8526                	mv	a0,s1
20000df8:	ca3e                	sw	a5,20(sp)
20000dfa:	c81a                	sw	t1,16(sp)
20000dfc:	c636                	sw	a3,12(sp)
20000dfe:	c432                	sw	a2,8(sp)
20000e00:	c22e                	sw	a1,4(sp)
20000e02:	3ced                	jal	200008fc <flash_page_read>
			src_addr += (1 << cur_len_bits);
20000e04:	4622                	lw	a2,8(sp)
			if (cur_dst != dst_addr)
20000e06:	4592                	lw	a1,4(sp)
20000e08:	46b2                	lw	a3,12(sp)
20000e0a:	4342                	lw	t1,16(sp)
20000e0c:	47d2                	lw	a5,20(sp)
			src_addr += (1 << cur_len_bits);
20000e0e:	94b2                	add	s1,s1,a2
			if (cur_dst != dst_addr)
20000e10:	00b40f63          	beq	s0,a1,20000e2e <flashRead.isra.0+0xd0>
				memcpy((void *)dst_addr, (void *)cur_dst, (1 << cur_len_bits));
20000e14:	8522                	mv	a0,s0
20000e16:	c83e                	sw	a5,16(sp)
20000e18:	c61a                	sw	t1,12(sp)
20000e1a:	c436                	sw	a3,8(sp)
20000e1c:	c232                	sw	a2,4(sp)
20000e1e:	f0006097          	auipc	ra,0xf0006
20000e22:	84a080e7          	jalr	-1974(ra) # 10006668 <memcpy>
20000e26:	47c2                	lw	a5,16(sp)
20000e28:	4332                	lw	t1,12(sp)
20000e2a:	46a2                	lw	a3,8(sp)
20000e2c:	4612                	lw	a2,4(sp)
			dst_addr += (1 << cur_len_bits);
20000e2e:	9432                	add	s0,s0,a2
		for (int i = 0; i < cur_tms; i++)
20000e30:	0305                	addi	t1,t1,1
20000e32:	bf41                	j	20000dc2 <flashRead.isra.0+0x64>
			cur_len_bits = 4;
20000e34:	86b2                	mv	a3,a2
20000e36:	b79d                	j	20000d9c <flashRead.isra.0+0x3e>
}
20000e38:	5082                	lw	ra,32(sp)
20000e3a:	4472                	lw	s0,28(sp)
20000e3c:	44e2                	lw	s1,24(sp)
20000e3e:	02410113          	addi	sp,sp,36
20000e42:	8082                	ret

20000e44 <flash_read>:
{
20000e44:	87ae                	mv	a5,a1
	flashRead((char *)buf, (char *)addr, len);
20000e46:	85aa                	mv	a1,a0
20000e48:	853e                	mv	a0,a5
20000e4a:	bf11                	j	20000d5e <flashRead.isra.0>

20000e4c <RADIO_DMA_Handler>:
{
20000e4c:	fd810113          	addi	sp,sp,-40
20000e50:	d206                	sw	ra,36(sp)
20000e52:	d016                	sw	t0,32(sp)
20000e54:	ce1a                	sw	t1,28(sp)
20000e56:	cc1e                	sw	t2,24(sp)
20000e58:	ca2a                	sw	a0,20(sp)
20000e5a:	c82e                	sw	a1,16(sp)
20000e5c:	c632                	sw	a2,12(sp)
20000e5e:	c436                	sw	a3,8(sp)
20000e60:	c23a                	sw	a4,4(sp)
20000e62:	c03e                	sw	a5,0(sp)
    RF_2G4_RADIO_Handler();
20000e64:	2699                	jal	200011aa <RF_2G4_RADIO_Handler>
}
20000e66:	5092                	lw	ra,36(sp)
20000e68:	5282                	lw	t0,32(sp)
20000e6a:	4372                	lw	t1,28(sp)
20000e6c:	43e2                	lw	t2,24(sp)
20000e6e:	4552                	lw	a0,20(sp)
20000e70:	45c2                	lw	a1,16(sp)
20000e72:	4632                	lw	a2,12(sp)
20000e74:	46a2                	lw	a3,8(sp)
20000e76:	4712                	lw	a4,4(sp)
20000e78:	4782                	lw	a5,0(sp)
20000e7a:	02810113          	addi	sp,sp,40
20000e7e:	30200073          	mret

20000e82 <GPIO_Handler>:
{
20000e82:	fd810113          	addi	sp,sp,-40
20000e86:	c03e                	sw	a5,0(sp)
	NVIC_EnableIRQ(GPIO_IRQn);

}
uint32_t gpio_get_int_status(void)
{
	return GPIO_INTR->GPIO_MIS;
20000e88:	400107b7          	lui	a5,0x40010
20000e8c:	14078793          	addi	a5,a5,320 # 40010140 <__StackTop+0x2000c140>
20000e90:	c23a                	sw	a4,4(sp)
20000e92:	5398                	lw	a4,32(a5)
20000e94:	d206                	sw	ra,36(sp)
20000e96:	d016                	sw	t0,32(sp)
20000e98:	ce1a                	sw	t1,28(sp)
20000e9a:	cc1e                	sw	t2,24(sp)
20000e9c:	ca2a                	sw	a0,20(sp)
20000e9e:	c82e                	sw	a1,16(sp)
20000ea0:	c632                	sw	a2,12(sp)
20000ea2:	c436                	sw	a3,8(sp)
    if (status & IR_RECEIVER_PIN) {
20000ea4:	8b09                	andi	a4,a4,2
20000ea6:	cb11                	beqz	a4,20000eba <GPIO_Handler+0x38>
}
void gpio_int_clear(uint32_t gpio_bits)
{
	GPIO_INTR->GPIO_MIS |= gpio_bits;;
20000ea8:	5398                	lw	a4,32(a5)
20000eaa:	00276713          	ori	a4,a4,2
20000eae:	d398                	sw	a4,32(a5)
	GPIO_INTR->GPIO_IS |= gpio_bits;
20000eb0:	4b98                	lw	a4,16(a5)
20000eb2:	00276713          	ori	a4,a4,2
20000eb6:	cb98                	sw	a4,16(a5)
        ir_isr();
20000eb8:	30c5                	jal	20000798 <ir_isr>
}
20000eba:	5092                	lw	ra,36(sp)
20000ebc:	5282                	lw	t0,32(sp)
20000ebe:	4372                	lw	t1,28(sp)
20000ec0:	43e2                	lw	t2,24(sp)
20000ec2:	4552                	lw	a0,20(sp)
20000ec4:	45c2                	lw	a1,16(sp)
20000ec6:	4632                	lw	a2,12(sp)
20000ec8:	46a2                	lw	a3,8(sp)
20000eca:	4712                	lw	a4,4(sp)
20000ecc:	4782                	lw	a5,0(sp)
20000ece:	02810113          	addi	sp,sp,40
20000ed2:	30200073          	mret

20000ed6 <rf_2g4_rx_handler>:
    uint8_t nx = (uint8_t)((rxq_wr + 1U) % RXQ_NUM);
20000ed6:	200027b7          	lui	a5,0x20002
20000eda:	cd478793          	addi	a5,a5,-812 # 20001cd4 <__data_end__>
20000ede:	6a47c603          	lbu	a2,1700(a5)
    rf_rx_frames++;
20000ee2:	6f07a703          	lw	a4,1776(a5)
    uint8_t nx = (uint8_t)((rxq_wr + 1U) % RXQ_NUM);
20000ee6:	0ff67613          	zext.b	a2,a2
    rf_rx_frames++;
20000eea:	0705                	addi	a4,a4,1
20000eec:	6ee7a823          	sw	a4,1776(a5)
    if (d[0] != 0x00U || d[1] != 0x00U || d[2] != 0x42U || d[3] != 0x25U) {
20000ef0:	00054703          	lbu	a4,0(a0)
20000ef4:	e305                	bnez	a4,20000f14 <rf_2g4_rx_handler+0x3e>
20000ef6:	00154703          	lbu	a4,1(a0)
20000efa:	ef09                	bnez	a4,20000f14 <rf_2g4_rx_handler+0x3e>
20000efc:	00254683          	lbu	a3,2(a0)
20000f00:	04200713          	li	a4,66
20000f04:	00e69863          	bne	a3,a4,20000f14 <rf_2g4_rx_handler+0x3e>
20000f08:	00354683          	lbu	a3,3(a0)
20000f0c:	02500713          	li	a4,37
20000f10:	00e68463          	beq	a3,a4,20000f18 <rf_2g4_rx_handler+0x42>
        ble_rx(d);
20000f14:	f28ff06f          	j	2000063c <ble_rx>
    uint8_t nx = (uint8_t)((rxq_wr + 1U) % RXQ_NUM);
20000f18:	4731                	li	a4,12
20000f1a:	0605                	addi	a2,a2,1
20000f1c:	02e67633          	remu	a2,a2,a4
    if (nx == rxq_rd) return;                       /* 꽉 참 */
20000f20:	5987c703          	lbu	a4,1432(a5)
20000f24:	10c70363          	beq	a4,a2,2000102a <rf_2g4_rx_handler+0x154>
    rxq[rxq_wr].group = d[15];
20000f28:	6a47c683          	lbu	a3,1700(a5)
20000f2c:	4751                	li	a4,20
20000f2e:	00f54583          	lbu	a1,15(a0)
20000f32:	02e686b3          	mul	a3,a3,a4
20000f36:	96be                	add	a3,a3,a5
20000f38:	58b68e23          	sb	a1,1436(a3)
    rxq[rxq_wr].id    = d[16];
20000f3c:	6a47c683          	lbu	a3,1700(a5)
20000f40:	01054583          	lbu	a1,16(a0)
20000f44:	02e686b3          	mul	a3,a3,a4
20000f48:	96be                	add	a3,a3,a5
20000f4a:	58b68ea3          	sb	a1,1437(a3)
    rxq[rxq_wr].type  = d[17];
20000f4e:	6a47c683          	lbu	a3,1700(a5)
20000f52:	01154583          	lbu	a1,17(a0)
20000f56:	02e686b3          	mul	a3,a3,a4
20000f5a:	96be                	add	a3,a3,a5
20000f5c:	58b68f23          	sb	a1,1438(a3)
    rxq[rxq_wr].data  = ((uint32_t)d[18] << 24) | ((uint32_t)d[19] << 16) |
20000f60:	6a47c583          	lbu	a1,1700(a5)
20000f64:	01254683          	lbu	a3,18(a0)
20000f68:	01354303          	lbu	t1,19(a0)
20000f6c:	02e585b3          	mul	a1,a1,a4
20000f70:	06e2                	slli	a3,a3,0x18
20000f72:	0342                	slli	t1,t1,0x10
20000f74:	0066e6b3          	or	a3,a3,t1
                        ((uint32_t)d[20] << 8)  |  (uint32_t)d[21];
20000f78:	01554303          	lbu	t1,21(a0)
20000f7c:	0066e6b3          	or	a3,a3,t1
20000f80:	01454303          	lbu	t1,20(a0)
    rxq[rxq_wr].data  = ((uint32_t)d[18] << 24) | ((uint32_t)d[19] << 16) |
20000f84:	95be                	add	a1,a1,a5
                        ((uint32_t)d[20] << 8)  |  (uint32_t)d[21];
20000f86:	0322                	slli	t1,t1,0x8
20000f88:	0066e6b3          	or	a3,a3,t1
    rxq[rxq_wr].data  = ((uint32_t)d[18] << 24) | ((uint32_t)d[19] << 16) |
20000f8c:	5ad5a023          	sw	a3,1440(a1)
    rxq[rxq_wr].press = d[22];
20000f90:	6a47c683          	lbu	a3,1700(a5)
20000f94:	01654583          	lbu	a1,22(a0)
20000f98:	02e686b3          	mul	a3,a3,a4
20000f9c:	96be                	add	a3,a3,a5
20000f9e:	58b68fa3          	sb	a1,1439(a3)
    rxq[rxq_wr].has_app = (uint8_t)(d[23] == APP_MARK);
20000fa2:	6a47c683          	lbu	a3,1700(a5)
20000fa6:	01754583          	lbu	a1,23(a0)
20000faa:	02e686b3          	mul	a3,a3,a4
20000fae:	f4b58593          	addi	a1,a1,-181
20000fb2:	0015b593          	seqz	a1,a1
20000fb6:	96be                	add	a3,a3,a5
20000fb8:	5ab68423          	sb	a1,1448(a3)
    rxq[rxq_wr].app_seq = ((uint32_t)d[24] << 24) | ((uint32_t)d[25] << 16) |
20000fbc:	6a47c583          	lbu	a1,1700(a5)
20000fc0:	01854683          	lbu	a3,24(a0)
20000fc4:	01954303          	lbu	t1,25(a0)
20000fc8:	02e585b3          	mul	a1,a1,a4
20000fcc:	06e2                	slli	a3,a3,0x18
20000fce:	0342                	slli	t1,t1,0x10
20000fd0:	0066e6b3          	or	a3,a3,t1
                          ((uint32_t)d[26] << 8)  |  (uint32_t)d[27];
20000fd4:	01b54303          	lbu	t1,27(a0)
20000fd8:	0066e6b3          	or	a3,a3,t1
20000fdc:	01a54303          	lbu	t1,26(a0)
    rxq[rxq_wr].app_seq = ((uint32_t)d[24] << 24) | ((uint32_t)d[25] << 16) |
20000fe0:	95be                	add	a1,a1,a5
                          ((uint32_t)d[26] << 8)  |  (uint32_t)d[27];
20000fe2:	0322                	slli	t1,t1,0x8
20000fe4:	0066e6b3          	or	a3,a3,t1
    rxq[rxq_wr].app_seq = ((uint32_t)d[24] << 24) | ((uint32_t)d[25] << 16) |
20000fe8:	5ad5a223          	sw	a3,1444(a1)
    rxq[rxq_wr].has_seq = (uint8_t)(d[24] == SEQ_MARK);
20000fec:	6a47c683          	lbu	a3,1700(a5)
20000ff0:	01854583          	lbu	a1,24(a0)
20000ff4:	02e686b3          	mul	a3,a3,a4
20000ff8:	f5b58593          	addi	a1,a1,-165
20000ffc:	0015b593          	seqz	a1,a1
20001000:	96be                	add	a3,a3,a5
20001002:	5ab68623          	sb	a1,1452(a3)
    rxq[rxq_wr].seq = (uint16_t)(((uint16_t)d[25] << 8) | d[26]);
20001006:	6a47c683          	lbu	a3,1700(a5)
2000100a:	01954583          	lbu	a1,25(a0)
2000100e:	02e686b3          	mul	a3,a3,a4
20001012:	01a54703          	lbu	a4,26(a0)
    rxq_wr = nx;
20001016:	6ac78223          	sb	a2,1700(a5)
    rxq[rxq_wr].seq = (uint16_t)(((uint16_t)d[25] << 8) | d[26]);
2000101a:	0722                	slli	a4,a4,0x8
2000101c:	8dd9                	or	a1,a1,a4
2000101e:	05a2                	slli	a1,a1,0x8
20001020:	8321                	srli	a4,a4,0x8
20001022:	8f4d                	or	a4,a4,a1
20001024:	96be                	add	a3,a3,a5
20001026:	5ae69523          	sh	a4,1450(a3)
}
2000102a:	8082                	ret

2000102c <poweron_unused_gpio_mask_parse_and_set>:
2000102c:	1171                	addi	sp,sp,-4
2000102e:	c022                	sw	s0,0(sp)
20001030:	40010337          	lui	t1,0x40010
20001034:	03032703          	lw	a4,48(t1) # 40010030 <__StackTop+0x2000c030>
20001038:	fff54793          	not	a5,a0
2000103c:	8ff9                	and	a5,a5,a4
2000103e:	02f32823          	sw	a5,48(t1)
20001042:	20030313          	addi	t1,t1,512
20001046:	4291                	li	t0,4
20001048:	40010437          	lui	s0,0x40010
2000104c:	21840413          	addi	s0,s0,536 # 40010218 <__StackTop+0x2000c218>
20001050:	a025                	j	20001078 <poweron_unused_gpio_mask_parse_and_set+0x4c>
20001052:	8105                	srli	a0,a0,0x1
20001054:	0722                	slli	a4,a4,0x8
20001056:	06a2                	slli	a3,a3,0x8
20001058:	0785                	addi	a5,a5,1
2000105a:	00578a63          	beq	a5,t0,2000106e <poweron_unused_gpio_mask_parse_and_set+0x42>
2000105e:	00157593          	andi	a1,a0,1
20001062:	d9e5                	beqz	a1,20001052 <poweron_unused_gpio_mask_parse_and_set+0x26>
20001064:	fff74593          	not	a1,a4
20001068:	8e6d                	and	a2,a2,a1
2000106a:	8e55                	or	a2,a2,a3
2000106c:	b7dd                	j	20001052 <poweron_unused_gpio_mask_parse_and_set+0x26>
2000106e:	00c3a023          	sw	a2,0(t2)
20001072:	0311                	addi	t1,t1,4
20001074:	00830b63          	beq	t1,s0,2000108a <poweron_unused_gpio_mask_parse_and_set+0x5e>
20001078:	839a                	mv	t2,t1
2000107a:	00032603          	lw	a2,0(t1)
2000107e:	0a000693          	li	a3,160
20001082:	0ff00713          	li	a4,255
20001086:	4781                	li	a5,0
20001088:	bfd9                	j	2000105e <poweron_unused_gpio_mask_parse_and_set+0x32>
2000108a:	4402                	lw	s0,0(sp)
2000108c:	0111                	addi	sp,sp,4
2000108e:	8082                	ret

20001090 <delay_us>:
20001090:	1171                	addi	sp,sp,-4
20001092:	420007b7          	lui	a5,0x42000
20001096:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
2000109a:	c03e                	sw	a5,0(sp)
2000109c:	420006b7          	lui	a3,0x42000
200010a0:	1046a783          	lw	a5,260(a3) # 42000104 <__StackTop+0x21ffc104>
200010a4:	4702                	lw	a4,0(sp)
200010a6:	8f99                	sub	a5,a5,a4
200010a8:	fea7ece3          	bltu	a5,a0,200010a0 <delay_us+0x10>
200010ac:	0111                	addi	sp,sp,4
200010ae:	8082                	ret

200010b0 <delay_ms>:
200010b0:	1171                	addi	sp,sp,-4
200010b2:	c006                	sw	ra,0(sp)
200010b4:	3e800793          	li	a5,1000
200010b8:	02f50533          	mul	a0,a0,a5
200010bc:	3fd1                	jal	20001090 <delay_us>
200010be:	4082                	lw	ra,0(sp)
200010c0:	0111                	addi	sp,sp,4
200010c2:	8082                	ret

200010c4 <omw_svc_2g4_update_rx_to>:
200010c4:	200027b7          	lui	a5,0x20002
200010c8:	57078793          	addi	a5,a5,1392 # 20002570 <rf_2g4_rx_pkt_desc>
200010cc:	0007a023          	sw	zero,0(a5)
200010d0:	0542                	slli	a0,a0,0x10
200010d2:	09056513          	ori	a0,a0,144
200010d6:	c3c8                	sw	a0,4(a5)
200010d8:	8082                	ret

200010da <omw_svc_2g4_set_access_word>:
200010da:	1131                	addi	sp,sp,-20
200010dc:	c806                	sw	ra,16(sp)
200010de:	c622                	sw	s0,12(sp)
200010e0:	c426                	sw	s1,8(sp)
200010e2:	200027b7          	lui	a5,0x20002
200010e6:	52a7a423          	sw	a0,1320(a5) # 20002528 <rf_2g4_mgr+0x4>
200010ea:	420007b7          	lui	a5,0x42000
200010ee:	4fbc                	lw	a5,88(a5)
200010f0:	83a1                	srli	a5,a5,0x8
200010f2:	8b85                	andi	a5,a5,1
200010f4:	c7d1                	beqz	a5,20001180 <omw_svc_2g4_set_access_word+0xa6>
200010f6:	4401                	li	s0,0
200010f8:	200004b7          	lui	s1,0x20000
200010fc:	200027b7          	lui	a5,0x20002
20001100:	52478793          	addi	a5,a5,1316 # 20002524 <rf_2g4_mgr>
20001104:	c23e                	sw	a5,4(sp)
20001106:	22c4a783          	lw	a5,556(s1) # 2000022c <reversed_access>
2000110a:	97a2                	add	a5,a5,s0
2000110c:	c03e                	sw	a5,0(sp)
2000110e:	4712                	lw	a4,4(sp)
20001110:	008707b3          	add	a5,a4,s0
20001114:	0047c503          	lbu	a0,4(a5)
20001118:	f0004097          	auipc	ra,0xf0004
2000111c:	5e8080e7          	jalr	1512(ra) # 10005700 <reverse8>
20001120:	4782                	lw	a5,0(sp)
20001122:	00a78023          	sb	a0,0(a5)
20001126:	0405                	addi	s0,s0,1
20001128:	4791                	li	a5,4
2000112a:	fcf41ee3          	bne	s0,a5,20001106 <omw_svc_2g4_set_access_word+0x2c>
2000112e:	200007b7          	lui	a5,0x20000
20001132:	22c7a783          	lw	a5,556(a5) # 2000022c <reversed_access>
20001136:	4398                	lw	a4,0(a5)
20001138:	420007b7          	lui	a5,0x42000
2000113c:	08e7a023          	sw	a4,128(a5) # 42000080 <__StackTop+0x21ffc080>
20001140:	200027b7          	lui	a5,0x20002
20001144:	5287c783          	lbu	a5,1320(a5) # 20002528 <rf_2g4_mgr+0x4>
20001148:	8b85                	andi	a5,a5,1
2000114a:	40f007b3          	neg	a5,a5
2000114e:	fab7f793          	andi	a5,a5,-85
20001152:	0aa78793          	addi	a5,a5,170
20001156:	200026b7          	lui	a3,0x20002
2000115a:	56068693          	addi	a3,a3,1376 # 20002560 <rf_2g4_preamble>
2000115e:	0ff7f793          	zext.b	a5,a5
20001162:	00879713          	slli	a4,a5,0x8
20001166:	97ba                	add	a5,a5,a4
20001168:	01079713          	slli	a4,a5,0x10
2000116c:	97ba                	add	a5,a5,a4
2000116e:	c29c                	sw	a5,0(a3)
20001170:	c2dc                	sw	a5,4(a3)
20001172:	c69c                	sw	a5,8(a3)
20001174:	c6dc                	sw	a5,12(a3)
20001176:	40c2                	lw	ra,16(sp)
20001178:	4432                	lw	s0,12(sp)
2000117a:	44a2                	lw	s1,8(sp)
2000117c:	0151                	addi	sp,sp,20
2000117e:	8082                	ret
20001180:	420007b7          	lui	a5,0x42000
20001184:	08a7a023          	sw	a0,128(a5) # 42000080 <__StackTop+0x21ffc080>
20001188:	bf65                	j	20001140 <omw_svc_2g4_set_access_word+0x66>

2000118a <omw_svc_2g4_get_sync_time>:
2000118a:	420007b7          	lui	a5,0x42000
2000118e:	5fc8                	lw	a0,60(a5)
20001190:	8082                	ret

20001192 <omw_svc_2g4_get_pend_time>:
20001192:	420007b7          	lui	a5,0x42000
20001196:	43a8                	lw	a0,64(a5)
20001198:	8082                	ret

2000119a <omw_svc_24g_is_txrx_idle>:
2000119a:	420007b7          	lui	a5,0x42000
2000119e:	43c8                	lw	a0,4(a5)
200011a0:	8909                	andi	a0,a0,2
200011a2:	8082                	ret
200011a4:	8082                	ret
200011a6:	8082                	ret

200011a8 <omw_svc_24g_sync_end>:
200011a8:	8082                	ret

200011aa <RF_2G4_RADIO_Handler>:
200011aa:	1141                	addi	sp,sp,-16
200011ac:	c606                	sw	ra,12(sp)
200011ae:	c422                	sw	s0,8(sp)
200011b0:	c226                	sw	s1,4(sp)
200011b2:	420007b7          	lui	a5,0x42000
200011b6:	4705                	li	a4,1
200011b8:	06e78223          	sb	a4,100(a5) # 42000064 <__StackTop+0x21ffc064>
200011bc:	43c0                	lw	s0,4(a5)
200011be:	01041793          	slli	a5,s0,0x10
200011c2:	83c1                	srli	a5,a5,0x10
200011c4:	c03e                	sw	a5,0(sp)
200011c6:	00847493          	andi	s1,s0,8
200011ca:	8811                	andi	s0,s0,4
200011cc:	200007b7          	lui	a5,0x20000
200011d0:	2287c783          	lbu	a5,552(a5) # 20000228 <is_rx>
200011d4:	0ff7f793          	zext.b	a5,a5
200011d8:	cfdd                	beqz	a5,20001296 <RF_2G4_RADIO_Handler+0xec>
200011da:	200027b7          	lui	a5,0x20002
200011de:	51d7c783          	lbu	a5,1309(a5) # 2000251d <is_sync>
200011e2:	0ff7f793          	zext.b	a5,a5
200011e6:	ebc5                	bnez	a5,20001296 <RF_2G4_RADIO_Handler+0xec>
200011e8:	04049a63          	bnez	s1,2000123c <RF_2G4_RADIO_Handler+0x92>
200011ec:	200027b7          	lui	a5,0x20002
200011f0:	5e07ae23          	sw	zero,1532(a5) # 200025fc <rf_stop_desc>
200011f4:	42001737          	lui	a4,0x42001
200011f8:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
200011fc:	0ff7f793          	zext.b	a5,a5
20001200:	20002637          	lui	a2,0x20002
20001204:	60f62023          	sw	a5,1536(a2) # 20002600 <rssi>
20001208:	1ec74783          	lbu	a5,492(a4)
2000120c:	0ff7f793          	zext.b	a5,a5
20001210:	200026b7          	lui	a3,0x20002
20001214:	60f6a223          	sw	a5,1540(a3) # 20002604 <rx_gain>
20001218:	00070023          	sb	zero,0(a4)
2000121c:	420007b7          	lui	a5,0x42000
20001220:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
20001224:	200027b7          	lui	a5,0x20002
20001228:	5f87c783          	lbu	a5,1528(a5) # 200025f8 <rf_2g4_wait_ack>
2000122c:	4705                	li	a4,1
2000122e:	0ae79763          	bne	a5,a4,200012dc <RF_2G4_RADIO_Handler+0x132>
20001232:	200027b7          	lui	a5,0x20002
20001236:	5e078c23          	sb	zero,1528(a5) # 200025f8 <rf_2g4_wait_ack>
2000123a:	a8e9                	j	20001314 <RF_2G4_RADIO_Handler+0x16a>
2000123c:	37b5                	jal	200011a8 <omw_svc_24g_sync_end>
2000123e:	200027b7          	lui	a5,0x20002
20001242:	4705                	li	a4,1
20001244:	50e78ea3          	sb	a4,1309(a5) # 2000251d <is_sync>
20001248:	4782                	lw	a5,0(sp)
2000124a:	8b89                	andi	a5,a5,2
2000124c:	cbfd                	beqz	a5,20001342 <RF_2G4_RADIO_Handler+0x198>
2000124e:	200027b7          	lui	a5,0x20002
20001252:	5e07ae23          	sw	zero,1532(a5) # 200025fc <rf_stop_desc>
20001256:	42001737          	lui	a4,0x42001
2000125a:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
2000125e:	0ff7f793          	zext.b	a5,a5
20001262:	20002637          	lui	a2,0x20002
20001266:	60f62023          	sw	a5,1536(a2) # 20002600 <rssi>
2000126a:	1ec74783          	lbu	a5,492(a4)
2000126e:	0ff7f793          	zext.b	a5,a5
20001272:	200026b7          	lui	a3,0x20002
20001276:	60f6a223          	sw	a5,1540(a3) # 20002604 <rx_gain>
2000127a:	00070023          	sb	zero,0(a4)
2000127e:	420007b7          	lui	a5,0x42000
20001282:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
20001286:	200027b7          	lui	a5,0x20002
2000128a:	5f87c783          	lbu	a5,1528(a5) # 200025f8 <rf_2g4_wait_ack>
2000128e:	4705                	li	a4,1
20001290:	04e79663          	bne	a5,a4,200012dc <RF_2G4_RADIO_Handler+0x132>
20001294:	a0ad                	j	200012fe <RF_2G4_RADIO_Handler+0x154>
20001296:	200027b7          	lui	a5,0x20002
2000129a:	5e07ae23          	sw	zero,1532(a5) # 200025fc <rf_stop_desc>
2000129e:	42001737          	lui	a4,0x42001
200012a2:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
200012a6:	0ff7f793          	zext.b	a5,a5
200012aa:	20002637          	lui	a2,0x20002
200012ae:	60f62023          	sw	a5,1536(a2) # 20002600 <rssi>
200012b2:	1ec74783          	lbu	a5,492(a4)
200012b6:	0ff7f793          	zext.b	a5,a5
200012ba:	200026b7          	lui	a3,0x20002
200012be:	60f6a223          	sw	a5,1540(a3) # 20002604 <rx_gain>
200012c2:	00070023          	sb	zero,0(a4)
200012c6:	420007b7          	lui	a5,0x42000
200012ca:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
200012ce:	200027b7          	lui	a5,0x20002
200012d2:	5f87c783          	lbu	a5,1528(a5) # 200025f8 <rf_2g4_wait_ack>
200012d6:	4705                	li	a4,1
200012d8:	02e78263          	beq	a5,a4,200012fc <RF_2G4_RADIO_Handler+0x152>
200012dc:	4709                	li	a4,2
200012de:	06e78763          	beq	a5,a4,2000134c <RF_2G4_RADIO_Handler+0x1a2>
200012e2:	470d                	li	a4,3
200012e4:	08e78263          	beq	a5,a4,20001368 <RF_2G4_RADIO_Handler+0x1be>
200012e8:	200027b7          	lui	a5,0x20002
200012ec:	5367c783          	lbu	a5,1334(a5) # 20002536 <rf_2g4_mgr+0x12>
200012f0:	c3d5                	beqz	a5,20001394 <RF_2G4_RADIO_Handler+0x1ea>
200012f2:	0a048963          	beqz	s1,200013a4 <RF_2G4_RADIO_Handler+0x1fa>
200012f6:	0a041763          	bnez	s0,200013a4 <RF_2G4_RADIO_Handler+0x1fa>
200012fa:	a871                	j	20001396 <RF_2G4_RADIO_Handler+0x1ec>
200012fc:	d89d                	beqz	s1,20001232 <RF_2G4_RADIO_Handler+0x88>
200012fe:	200027b7          	lui	a5,0x20002
20001302:	5e078c23          	sb	zero,1528(a5) # 200025f8 <rf_2g4_wait_ack>
20001306:	200027b7          	lui	a5,0x20002
2000130a:	52478793          	addi	a5,a5,1316 # 20002524 <rf_2g4_mgr>
2000130e:	4705                	li	a4,1
20001310:	02e78823          	sb	a4,48(a5)
20001314:	200027b7          	lui	a5,0x20002
20001318:	52478793          	addi	a5,a5,1316 # 20002524 <rf_2g4_mgr>
2000131c:	020787a3          	sb	zero,47(a5)
20001320:	200007b7          	lui	a5,0x20000
20001324:	2287c783          	lbu	a5,552(a5) # 20000228 <is_rx>
20001328:	0ff7f793          	zext.b	a5,a5
2000132c:	c3b9                	beqz	a5,20001372 <RF_2G4_RADIO_Handler+0x1c8>
2000132e:	200007b7          	lui	a5,0x20000
20001332:	22078423          	sb	zero,552(a5) # 20000228 <is_rx>
20001336:	4505                	li	a0,1
20001338:	c099                	beqz	s1,2000133e <RF_2G4_RADIO_Handler+0x194>
2000133a:	00803533          	snez	a0,s0
2000133e:	0fd000ef          	jal	20001c3a <omw_svc_24g_rx_end>
20001342:	40b2                	lw	ra,12(sp)
20001344:	4422                	lw	s0,8(sp)
20001346:	4492                	lw	s1,4(sp)
20001348:	0141                	addi	sp,sp,16
2000134a:	8082                	ret
2000134c:	200027b7          	lui	a5,0x20002
20001350:	5367c783          	lbu	a5,1334(a5) # 20002536 <rf_2g4_mgr+0x12>
20001354:	c395                	beqz	a5,20001378 <RF_2G4_RADIO_Handler+0x1ce>
20001356:	00048463          	beqz	s1,2000135e <RF_2G4_RADIO_Handler+0x1b4>
2000135a:	02040063          	beqz	s0,2000137a <RF_2G4_RADIO_Handler+0x1d0>
2000135e:	200027b7          	lui	a5,0x20002
20001362:	5e078c23          	sb	zero,1528(a5) # 200025f8 <rf_2g4_wait_ack>
20001366:	b77d                	j	20001314 <RF_2G4_RADIO_Handler+0x16a>
20001368:	200027b7          	lui	a5,0x20002
2000136c:	5e078c23          	sb	zero,1528(a5) # 200025f8 <rf_2g4_wait_ack>
20001370:	b755                	j	20001314 <RF_2G4_RADIO_Handler+0x16a>
20001372:	0b5000ef          	jal	20001c26 <omw_svc_24g_tx_end>
20001376:	b7f1                	j	20001342 <RF_2G4_RADIO_Handler+0x198>
20001378:	d0fd                	beqz	s1,2000135e <RF_2G4_RADIO_Handler+0x1b4>
2000137a:	200027b7          	lui	a5,0x20002
2000137e:	470d                	li	a4,3
20001380:	5ee78c23          	sb	a4,1528(a5) # 200025f8 <rf_2g4_wait_ack>
20001384:	200027b7          	lui	a5,0x20002
20001388:	52478793          	addi	a5,a5,1316 # 20002524 <rf_2g4_mgr>
2000138c:	4705                	li	a4,1
2000138e:	02e78823          	sb	a4,48(a5)
20001392:	b779                	j	20001320 <RF_2G4_RADIO_Handler+0x176>
20001394:	c881                	beqz	s1,200013a4 <RF_2G4_RADIO_Handler+0x1fa>
20001396:	200027b7          	lui	a5,0x20002
2000139a:	52478793          	addi	a5,a5,1316 # 20002524 <rf_2g4_mgr>
2000139e:	4705                	li	a4,1
200013a0:	02e78823          	sb	a4,48(a5)
200013a4:	200027b7          	lui	a5,0x20002
200013a8:	5f87c783          	lbu	a5,1528(a5) # 200025f8 <rf_2g4_wait_ack>
200013ac:	fbb5                	bnez	a5,20001320 <RF_2G4_RADIO_Handler+0x176>
200013ae:	b79d                	j	20001314 <RF_2G4_RADIO_Handler+0x16a>

200013b0 <omw_svc_2g4_rx_data>:
200013b0:	1151                	addi	sp,sp,-12
200013b2:	c406                	sw	ra,8(sp)
200013b4:	c222                	sw	s0,4(sp)
200013b6:	c026                	sw	s1,0(sp)
200013b8:	87ae                	mv	a5,a1
200013ba:	4405                	li	s0,1
200013bc:	20002737          	lui	a4,0x20002
200013c0:	52470713          	addi	a4,a4,1316 # 20002524 <rf_2g4_mgr>
200013c4:	028707a3          	sb	s0,47(a4)
200013c8:	20000737          	lui	a4,0x20000
200013cc:	22870423          	sb	s0,552(a4) # 20000228 <is_rx>
200013d0:	20002737          	lui	a4,0x20002
200013d4:	50070ea3          	sb	zero,1309(a4) # 2000251d <is_sync>
200013d8:	20002737          	lui	a4,0x20002
200013dc:	51c74703          	lbu	a4,1308(a4) # 2000251c <autolen_pkt_desc_offset>
200013e0:	0709                	addi	a4,a4,2
200013e2:	0ff77713          	zext.b	a4,a4
200013e6:	00371593          	slli	a1,a4,0x3
200013ea:	20002737          	lui	a4,0x20002
200013ee:	57070713          	addi	a4,a4,1392 # 20002570 <rf_2g4_rx_pkt_desc>
200013f2:	972e                	add	a4,a4,a1
200013f4:	c308                	sw	a0,0(a4)
200013f6:	078e                	slli	a5,a5,0x3
200013f8:	17fd                	addi	a5,a5,-1
200013fa:	07c2                	slli	a5,a5,0x10
200013fc:	00475583          	lhu	a1,4(a4)
20001400:	8fcd                	or	a5,a5,a1
20001402:	c35c                	sw	a5,4(a4)
20001404:	06c2                	slli	a3,a3,0x10
20001406:	82c1                	srli	a3,a3,0x10
20001408:	420004b7          	lui	s1,0x42000
2000140c:	00d49a23          	sh	a3,20(s1) # 42000014 <__StackTop+0x21ffc014>
20001410:	85b2                	mv	a1,a2
20001412:	20000537          	lui	a0,0x20000
20001416:	4bc50513          	addi	a0,a0,1212 # 200004bc <rf_common_desc_rx_setfreq>
2000141a:	240d                	jal	2000163c <RADIO_CommonDescInit_SetFreq>
2000141c:	20002737          	lui	a4,0x20002
20001420:	200007b7          	lui	a5,0x20000
20001424:	2a078793          	addi	a5,a5,672 # 200002a0 <rf_call_desc_list_rx_process+0x38>
20001428:	5ef72e23          	sw	a5,1532(a4) # 200025fc <rf_stop_desc>
2000142c:	200007b7          	lui	a5,0x20000
20001430:	23078793          	addi	a5,a5,560 # 20000230 <rf_2g4_call_desc_list_rx>
20001434:	c4dc                	sw	a5,12(s1)
20001436:	c080                	sw	s0,0(s1)
20001438:	40a2                	lw	ra,8(sp)
2000143a:	4412                	lw	s0,4(sp)
2000143c:	4482                	lw	s1,0(sp)
2000143e:	0131                	addi	sp,sp,12
20001440:	8082                	ret

20001442 <omw_svc_2g4_tx_data>:
20001442:	1151                	addi	sp,sp,-12
20001444:	c406                	sw	ra,8(sp)
20001446:	c222                	sw	s0,4(sp)
20001448:	c026                	sw	s1,0(sp)
2000144a:	8436                	mv	s0,a3
2000144c:	4485                	li	s1,1
2000144e:	20002737          	lui	a4,0x20002
20001452:	52470713          	addi	a4,a4,1316 # 20002524 <rf_2g4_mgr>
20001456:	029707a3          	sb	s1,47(a4)
2000145a:	20000737          	lui	a4,0x20000
2000145e:	22070423          	sb	zero,552(a4) # 20000228 <is_rx>
20001462:	20002737          	lui	a4,0x20002
20001466:	51c74703          	lbu	a4,1308(a4) # 2000251c <autolen_pkt_desc_offset>
2000146a:	0709                	addi	a4,a4,2
2000146c:	0ff77713          	zext.b	a4,a4
20001470:	200026b7          	lui	a3,0x20002
20001474:	5ab69a23          	sh	a1,1460(a3) # 200025b4 <rf_2g4_trans_len>
20001478:	00371693          	slli	a3,a4,0x3
2000147c:	20002737          	lui	a4,0x20002
20001480:	5b870713          	addi	a4,a4,1464 # 200025b8 <rf_2g4_tx_pkt_desc>
20001484:	9736                	add	a4,a4,a3
20001486:	c308                	sw	a0,0(a4)
20001488:	00359793          	slli	a5,a1,0x3
2000148c:	17fd                	addi	a5,a5,-1
2000148e:	07c2                	slli	a5,a5,0x10
20001490:	00475683          	lhu	a3,4(a4)
20001494:	8fd5                	or	a5,a5,a3
20001496:	c35c                	sw	a5,4(a4)
20001498:	85b2                	mv	a1,a2
2000149a:	20000537          	lui	a0,0x20000
2000149e:	54c50513          	addi	a0,a0,1356 # 2000054c <rf_common_desc_tx_setfreq>
200014a2:	2a69                	jal	2000163c <RADIO_CommonDescInit_SetFreq>
200014a4:	20002737          	lui	a4,0x20002
200014a8:	200007b7          	lui	a5,0x20000
200014ac:	30078793          	addi	a5,a5,768 # 20000300 <rf_call_desc_list_tx_process+0x48>
200014b0:	5ef72e23          	sw	a5,1532(a4) # 200025fc <rf_stop_desc>
200014b4:	0442                	slli	s0,s0,0x10
200014b6:	8041                	srli	s0,s0,0x10
200014b8:	420007b7          	lui	a5,0x42000
200014bc:	00879a23          	sh	s0,20(a5) # 42000014 <__StackTop+0x21ffc014>
200014c0:	20000737          	lui	a4,0x20000
200014c4:	24870713          	addi	a4,a4,584 # 20000248 <rf_2g4_call_desc_list_tx>
200014c8:	c7d8                	sw	a4,12(a5)
200014ca:	30047773          	csrrci	a4,mstatus,8
200014ce:	c384                	sw	s1,0(a5)
200014d0:	30071073          	csrw	mstatus,a4
200014d4:	40a2                	lw	ra,8(sp)
200014d6:	4412                	lw	s0,4(sp)
200014d8:	4482                	lw	s1,0(sp)
200014da:	0131                	addi	sp,sp,12
200014dc:	8082                	ret

200014de <omw_svc_2g4_set_idle>:
200014de:	420007b7          	lui	a5,0x42000
200014e2:	4709                	li	a4,2
200014e4:	c398                	sw	a4,0(a5)
200014e6:	200027b7          	lui	a5,0x20002
200014ea:	5fc7a503          	lw	a0,1532(a5) # 200025fc <rf_stop_desc>
200014ee:	cd19                	beqz	a0,2000150c <omw_svc_2g4_set_idle+0x2e>
200014f0:	1151                	addi	sp,sp,-12
200014f2:	c406                	sw	ra,8(sp)
200014f4:	2625                	jal	2000181c <start_await_dma>
200014f6:	200027b7          	lui	a5,0x20002
200014fa:	52478793          	addi	a5,a5,1316 # 20002524 <rf_2g4_mgr>
200014fe:	020787a3          	sb	zero,47(a5)
20001502:	02078823          	sb	zero,48(a5)
20001506:	40a2                	lw	ra,8(sp)
20001508:	0131                	addi	sp,sp,12
2000150a:	8082                	ret
2000150c:	200027b7          	lui	a5,0x20002
20001510:	52478793          	addi	a5,a5,1316 # 20002524 <rf_2g4_mgr>
20001514:	020787a3          	sb	zero,47(a5)
20001518:	02078823          	sb	zero,48(a5)
2000151c:	8082                	ret

2000151e <RADIO_DescInit_Freq>:
2000151e:	1141                	addi	sp,sp,-16
20001520:	c606                	sw	ra,12(sp)
20001522:	c422                	sw	s0,8(sp)
20001524:	c226                	sw	s1,4(sp)
20001526:	84aa                	mv	s1,a0
20001528:	00b5d713          	srli	a4,a1,0xb
2000152c:	06400793          	li	a5,100
20001530:	02f707b3          	mul	a5,a4,a5
20001534:	e399                	bnez	a5,2000153a <RADIO_DescInit_Freq+0x1c>
20001536:	3e800793          	li	a5,1000
2000153a:	7ff5f593          	andi	a1,a1,2047
2000153e:	02f58533          	mul	a0,a1,a5
20001542:	670d                	lui	a4,0x3
20001544:	ee070713          	addi	a4,a4,-288 # 2ee0 <__STACK_SIZE+0x2ae0>
20001548:	02e54433          	div	s0,a0,a4
2000154c:	0c540413          	addi	s0,s0,197
20001550:	0442                	slli	s0,s0,0x10
20001552:	8041                	srli	s0,s0,0x10
20001554:	02f74733          	div	a4,a4,a5
20001558:	02e5e5b3          	rem	a1,a1,a4
2000155c:	02f585b3          	mul	a1,a1,a5
20001560:	67d5                	lui	a5,0x15
20001562:	55578793          	addi	a5,a5,1365 # 15555 <driver_sys.c.e70df84e+0x1af6>
20001566:	02f585b3          	mul	a1,a1,a5
2000156a:	3e800793          	li	a5,1000
2000156e:	02f5c7b3          	div	a5,a1,a5
20001572:	c03e                	sw	a5,0(sp)
20001574:	200007b7          	lui	a5,0x20000
20001578:	4bc78793          	addi	a5,a5,1212 # 200004bc <rf_common_desc_rx_setfreq>
2000157c:	04f48463          	beq	s1,a5,200015c4 <RADIO_DescInit_Freq+0xa6>
20001580:	200027b7          	lui	a5,0x20002
20001584:	5267c783          	lbu	a5,1318(a5) # 20002526 <rf_2g4_mgr+0x2>
20001588:	85be                	mv	a1,a5
2000158a:	4709                	li	a4,2
2000158c:	00f77363          	bgeu	a4,a5,20001592 <RADIO_DescInit_Freq+0x74>
20001590:	4589                	li	a1,2
20001592:	7d000793          	li	a5,2000
20001596:	02f54533          	div	a0,a0,a5
2000159a:	0ff5f593          	zext.b	a1,a1
2000159e:	0ff57513          	zext.b	a0,a0
200015a2:	2e51                	jal	20001936 <RF_OnChip_Cfg_KVCO_Cal_val>
200015a4:	4681                	li	a3,0
200015a6:	4701                	li	a4,0
200015a8:	01441793          	slli	a5,s0,0x14
200015ac:	4602                	lw	a2,0(sp)
200015ae:	8fd1                	or	a5,a5,a2
200015b0:	8f99                	sub	a5,a5,a4
200015b2:	8385                	srli	a5,a5,0x1
200015b4:	8fd5                	or	a5,a5,a3
200015b6:	c09c                	sw	a5,0(s1)
200015b8:	8526                	mv	a0,s1
200015ba:	40b2                	lw	ra,12(sp)
200015bc:	4422                	lw	s0,8(sp)
200015be:	4492                	lw	s1,4(sp)
200015c0:	0141                	addi	sp,sp,16
200015c2:	8082                	ret
200015c4:	200027b7          	lui	a5,0x20002
200015c8:	5267c703          	lbu	a4,1318(a5) # 20002526 <rf_2g4_mgr+0x2>
200015cc:	4785                	li	a5,1
200015ce:	02f70f63          	beq	a4,a5,2000160c <RADIO_DescInit_Freq+0xee>
200015d2:	420026b7          	lui	a3,0x42002
200015d6:	0cc6a783          	lw	a5,204(a3) # 420020cc <__StackTop+0x21ffe0cc>
200015da:	ffd00737          	lui	a4,0xffd00
200015de:	cff70713          	addi	a4,a4,-769 # ffcffcff <__StackTop+0xdfcfbcff>
200015e2:	8ff9                	and	a5,a5,a4
200015e4:	00300737          	lui	a4,0x300
200015e8:	30070713          	addi	a4,a4,768 # 300300 <__ROM_SIZE+0x2c0300>
200015ec:	8fd9                	or	a5,a5,a4
200015ee:	0cf6a623          	sw	a5,204(a3)
200015f2:	200027b7          	lui	a5,0x20002
200015f6:	5267c703          	lbu	a4,1318(a5) # 20002526 <rf_2g4_mgr+0x2>
200015fa:	4785                	li	a5,1
200015fc:	02f70963          	beq	a4,a5,2000162e <RADIO_DescInit_Freq+0x110>
20001600:	800006b7          	lui	a3,0x80000
20001604:	67d5                	lui	a5,0x15
20001606:	55578713          	addi	a4,a5,1365 # 15555 <driver_sys.c.e70df84e+0x1af6>
2000160a:	bf79                	j	200015a8 <RADIO_DescInit_Freq+0x8a>
2000160c:	420026b7          	lui	a3,0x42002
20001610:	0cc6a783          	lw	a5,204(a3) # 420020cc <__StackTop+0x21ffe0cc>
20001614:	ffd00737          	lui	a4,0xffd00
20001618:	cff70713          	addi	a4,a4,-769 # ffcffcff <__StackTop+0xdfcfbcff>
2000161c:	8ff9                	and	a5,a5,a4
2000161e:	00300737          	lui	a4,0x300
20001622:	30070713          	addi	a4,a4,768 # 300300 <__ROM_SIZE+0x2c0300>
20001626:	8fd9                	or	a5,a5,a4
20001628:	0cf6a623          	sw	a5,204(a3)
2000162c:	b7d9                	j	200015f2 <RADIO_DescInit_Freq+0xd4>
2000162e:	800006b7          	lui	a3,0x80000
20001632:	0002b737          	lui	a4,0x2b
20001636:	aab70713          	addi	a4,a4,-1365 # 2aaab <hal_clock.c.08a0a252+0xe2eb>
2000163a:	b7bd                	j	200015a8 <RADIO_DescInit_Freq+0x8a>

2000163c <RADIO_CommonDescInit_SetFreq>:
2000163c:	1151                	addi	sp,sp,-12
2000163e:	c406                	sw	ra,8(sp)
20001640:	4601                	li	a2,0
20001642:	3df1                	jal	2000151e <RADIO_DescInit_Freq>
20001644:	40a2                	lw	ra,8(sp)
20001646:	0131                	addi	sp,sp,12
20001648:	8082                	ret

2000164a <omw_rf_set_high_perf_apply>:
2000164a:	200027b7          	lui	a5,0x20002
2000164e:	6617c783          	lbu	a5,1633(a5) # 20002661 <is_high_perf>
20001652:	0ff7f793          	zext.b	a5,a5
20001656:	c7c5                	beqz	a5,200016fe <omw_rf_set_high_perf_apply+0xb4>
20001658:	200027b7          	lui	a5,0x20002
2000165c:	6607c783          	lbu	a5,1632(a5) # 20002660 <is_add_rf_aon_adda_vc>
20001660:	ef99                	bnez	a5,2000167e <omw_rf_set_high_perf_apply+0x34>
20001662:	200027b7          	lui	a5,0x20002
20001666:	66478793          	addi	a5,a5,1636 # 20002664 <g_rf_cfg>
2000166a:	0057c703          	lbu	a4,5(a5)
2000166e:	0709                	addi	a4,a4,2
20001670:	00e782a3          	sb	a4,5(a5)
20001674:	200027b7          	lui	a5,0x20002
20001678:	4705                	li	a4,1
2000167a:	66e78023          	sb	a4,1632(a5) # 20002660 <is_add_rf_aon_adda_vc>
2000167e:	420027b7          	lui	a5,0x42002
20001682:	57b8                	lw	a4,104(a5)
20001684:	9b41                	andi	a4,a4,-16
20001686:	00476713          	ori	a4,a4,4
2000168a:	d7b8                	sw	a4,104(a5)
2000168c:	57f8                	lw	a4,108(a5)
2000168e:	9b41                	andi	a4,a4,-16
20001690:	00776713          	ori	a4,a4,7
20001694:	d7f8                	sw	a4,108(a5)
20001696:	5bb8                	lw	a4,112(a5)
20001698:	9b41                	andi	a4,a4,-16
2000169a:	00776713          	ori	a4,a4,7
2000169e:	dbb8                	sw	a4,112(a5)
200016a0:	5bf8                	lw	a4,116(a5)
200016a2:	9b41                	andi	a4,a4,-16
200016a4:	00776713          	ori	a4,a4,7
200016a8:	dbf8                	sw	a4,116(a5)
200016aa:	5fb8                	lw	a4,120(a5)
200016ac:	9b41                	andi	a4,a4,-16
200016ae:	00776713          	ori	a4,a4,7
200016b2:	dfb8                	sw	a4,120(a5)
200016b4:	5ff0                	lw	a2,124(a5)
200016b6:	76fd                	lui	a3,0xfffff
200016b8:	0ff68693          	addi	a3,a3,255 # fffff0ff <__StackTop+0xdfffb0ff>
200016bc:	8e75                	and	a2,a2,a3
200016be:	6705                	lui	a4,0x1
200016c0:	80070713          	addi	a4,a4,-2048 # 800 <__STACK_SIZE+0x400>
200016c4:	8e59                	or	a2,a2,a4
200016c6:	dff0                	sw	a2,124(a5)
200016c8:	0807a603          	lw	a2,128(a5) # 42002080 <__StackTop+0x21ffe080>
200016cc:	8e75                	and	a2,a2,a3
200016ce:	8e59                	or	a2,a2,a4
200016d0:	08c7a023          	sw	a2,128(a5)
200016d4:	0847a603          	lw	a2,132(a5)
200016d8:	8e75                	and	a2,a2,a3
200016da:	8e59                	or	a2,a2,a4
200016dc:	08c7a223          	sw	a2,132(a5)
200016e0:	0887a603          	lw	a2,136(a5)
200016e4:	8ef1                	and	a3,a3,a2
200016e6:	8f55                	or	a4,a4,a3
200016e8:	08e7a423          	sw	a4,136(a5)
200016ec:	0c87a703          	lw	a4,200(a5)
200016f0:	8ff77713          	andi	a4,a4,-1793
200016f4:	20076713          	ori	a4,a4,512
200016f8:	0ce7a423          	sw	a4,200(a5)
200016fc:	8082                	ret
200016fe:	420027b7          	lui	a5,0x42002
20001702:	57b8                	lw	a4,104(a5)
20001704:	9b41                	andi	a4,a4,-16
20001706:	00476713          	ori	a4,a4,4
2000170a:	d7b8                	sw	a4,104(a5)
2000170c:	57f8                	lw	a4,108(a5)
2000170e:	9b41                	andi	a4,a4,-16
20001710:	00776713          	ori	a4,a4,7
20001714:	d7f8                	sw	a4,108(a5)
20001716:	5bb8                	lw	a4,112(a5)
20001718:	9b41                	andi	a4,a4,-16
2000171a:	00776713          	ori	a4,a4,7
2000171e:	dbb8                	sw	a4,112(a5)
20001720:	5bf8                	lw	a4,116(a5)
20001722:	9b41                	andi	a4,a4,-16
20001724:	00776713          	ori	a4,a4,7
20001728:	dbf8                	sw	a4,116(a5)
2000172a:	5fb8                	lw	a4,120(a5)
2000172c:	9b41                	andi	a4,a4,-16
2000172e:	00776713          	ori	a4,a4,7
20001732:	dfb8                	sw	a4,120(a5)
20001734:	5ff4                	lw	a3,124(a5)
20001736:	777d                	lui	a4,0xfffff
20001738:	0ff70713          	addi	a4,a4,255 # fffff0ff <__StackTop+0xdfffb0ff>
2000173c:	8ef9                	and	a3,a3,a4
2000173e:	2006e693          	ori	a3,a3,512
20001742:	dff4                	sw	a3,124(a5)
20001744:	0807a683          	lw	a3,128(a5) # 42002080 <__StackTop+0x21ffe080>
20001748:	8ef9                	and	a3,a3,a4
2000174a:	2006e693          	ori	a3,a3,512
2000174e:	08d7a023          	sw	a3,128(a5)
20001752:	0847a683          	lw	a3,132(a5)
20001756:	8ef9                	and	a3,a3,a4
20001758:	2006e693          	ori	a3,a3,512
2000175c:	08d7a223          	sw	a3,132(a5)
20001760:	0887a683          	lw	a3,136(a5)
20001764:	8f75                	and	a4,a4,a3
20001766:	20076713          	ori	a4,a4,512
2000176a:	08e7a423          	sw	a4,136(a5)
2000176e:	0c87a703          	lw	a4,200(a5)
20001772:	8ff77713          	andi	a4,a4,-1793
20001776:	20076713          	ori	a4,a4,512
2000177a:	0ce7a423          	sw	a4,200(a5)
2000177e:	8082                	ret

20001780 <_rf_kvco_read_y>:
20001780:	1151                	addi	sp,sp,-12
20001782:	c406                	sw	ra,8(sp)
20001784:	c222                	sw	s0,4(sp)
20001786:	42002437          	lui	s0,0x42002
2000178a:	0cc42783          	lw	a5,204(s0) # 420020cc <__StackTop+0x21ffe0cc>
2000178e:	10000737          	lui	a4,0x10000
20001792:	8fd9                	or	a5,a5,a4
20001794:	0cf42623          	sw	a5,204(s0)
20001798:	0cc42783          	lw	a5,204(s0)
2000179c:	f0000737          	lui	a4,0xf0000
200017a0:	177d                	addi	a4,a4,-1 # efffffff <__StackTop+0xcfffbfff>
200017a2:	8ff9                	and	a5,a5,a4
200017a4:	0cf42623          	sw	a5,204(s0)
200017a8:	4785                	li	a5,1
200017aa:	cc1c                	sw	a5,24(s0)
200017ac:	4795                	li	a5,5
200017ae:	cc1c                	sw	a5,24(s0)
200017b0:	03000793          	li	a5,48
200017b4:	02f55533          	divu	a0,a0,a5
200017b8:	0515                	addi	a0,a0,5
200017ba:	0542                	slli	a0,a0,0x10
200017bc:	8141                	srli	a0,a0,0x10
200017be:	38c9                	jal	20001090 <delay_us>
200017c0:	0f042503          	lw	a0,240(s0)
200017c4:	052e                	slli	a0,a0,0xb
200017c6:	812d                	srli	a0,a0,0xb
200017c8:	40a2                	lw	ra,8(sp)
200017ca:	4412                	lw	s0,4(sp)
200017cc:	0131                	addi	sp,sp,12
200017ce:	8082                	ret

200017d0 <trigger_gpadc_temp_sampling>:
200017d0:	1151                	addi	sp,sp,-12
200017d2:	c406                	sw	ra,8(sp)
200017d4:	c222                	sw	s0,4(sp)
200017d6:	420027b7          	lui	a5,0x42002
200017da:	43d8                	lw	a4,4(a5)
200017dc:	00176713          	ori	a4,a4,1
200017e0:	c3d8                	sw	a4,4(a5)
200017e2:	40040437          	lui	s0,0x40040
200017e6:	4709                	li	a4,2
200017e8:	c018                	sw	a4,0(s0)
200017ea:	0e87a703          	lw	a4,232(a5) # 420020e8 <__StackTop+0x21ffe0e8>
200017ee:	00176713          	ori	a4,a4,1
200017f2:	0ee7a423          	sw	a4,232(a5)
200017f6:	08800793          	li	a5,136
200017fa:	c05c                	sw	a5,4(s0)
200017fc:	6791                	lui	a5,0x4
200017fe:	0789                	addi	a5,a5,2 # 4002 <__RAM_SIZE+0x2>
20001800:	d03c                	sw	a5,96(s0)
20001802:	30f00793          	li	a5,783
20001806:	d83c                	sw	a5,112(s0)
20001808:	4511                	li	a0,4
2000180a:	3059                	jal	20001090 <delay_us>
2000180c:	800047b7          	lui	a5,0x80004
20001810:	0789                	addi	a5,a5,2 # 80004002 <__StackTop+0x60000002>
20001812:	d03c                	sw	a5,96(s0)
20001814:	40a2                	lw	ra,8(sp)
20001816:	4412                	lw	s0,4(sp)
20001818:	0131                	addi	sp,sp,12
2000181a:	8082                	ret

2000181c <start_await_dma>:
2000181c:	420007b7          	lui	a5,0x42000
20001820:	06078023          	sb	zero,96(a5) # 42000060 <__StackTop+0x21ffc060>
20001824:	c7c8                	sw	a0,12(a5)
20001826:	4705                	li	a4,1
20001828:	c398                	sw	a4,0(a5)
2000182a:	42000737          	lui	a4,0x42000
2000182e:	06474783          	lbu	a5,100(a4) # 42000064 <__StackTop+0x21ffc064>
20001832:	0ff7f793          	zext.b	a5,a5
20001836:	dfe5                	beqz	a5,2000182e <start_await_dma+0x12>
20001838:	420007b7          	lui	a5,0x42000
2000183c:	4705                	li	a4,1
2000183e:	06e78223          	sb	a4,100(a5) # 42000064 <__StackTop+0x21ffc064>
20001842:	06e78023          	sb	a4,96(a5)
20001846:	8082                	ret

20001848 <calc_hp_offset_at_curr_temp>:
20001848:	200027b7          	lui	a5,0x20002
2000184c:	63c7a783          	lw	a5,1596(a5) # 2000263c <aon_tick.0>
20001850:	cb99                	beqz	a5,20001866 <calc_hp_offset_at_curr_temp+0x1e>
20001852:	40000737          	lui	a4,0x40000
20001856:	0b072703          	lw	a4,176(a4) # 400000b0 <__StackTop+0x1fffc0b0>
2000185a:	8f1d                	sub	a4,a4,a5
2000185c:	000287b7          	lui	a5,0x28
20001860:	17ed                	addi	a5,a5,-5 # 27ffb <hal_clock.c.08a0a252+0xb83b>
20001862:	0ce7f963          	bgeu	a5,a4,20001934 <calc_hp_offset_at_curr_temp+0xec>
20001866:	1101                	addi	sp,sp,-32
20001868:	ce06                	sw	ra,28(sp)
2000186a:	cc22                	sw	s0,24(sp)
2000186c:	ca26                	sw	s1,20(sp)
2000186e:	400807b7          	lui	a5,0x40080
20001872:	47d4                	lw	a3,12(a5)
20001874:	40040437          	lui	s0,0x40040
20001878:	4018                	lw	a4,0(s0)
2000187a:	c03a                	sw	a4,0(sp)
2000187c:	4050                	lw	a2,4(s0)
2000187e:	c232                	sw	a2,4(sp)
20001880:	502c                	lw	a1,96(s0)
20001882:	c42e                	sw	a1,8(sp)
20001884:	47d8                	lw	a4,12(a5)
20001886:	00876713          	ori	a4,a4,8
2000188a:	c7d8                	sw	a4,12(a5)
2000188c:	5828                	lw	a0,112(s0)
2000188e:	c62a                	sw	a0,12(sp)
20001890:	40000637          	lui	a2,0x40000
20001894:	560c                	lw	a1,40(a2)
20001896:	5838                	lw	a4,112(s0)
20001898:	00176713          	ori	a4,a4,1
2000189c:	d838                	sw	a4,112(s0)
2000189e:	420024b7          	lui	s1,0x42002
200018a2:	3ff00713          	li	a4,1023
200018a6:	c0d8                	sw	a4,4(s1)
200018a8:	6721                	lui	a4,0x8
200018aa:	c82e                	sw	a1,16(sp)
200018ac:	8f4d                	or	a4,a4,a1
200018ae:	d618                	sw	a4,40(a2)
200018b0:	c7d4                	sw	a3,12(a5)
200018b2:	3f39                	jal	200017d0 <trigger_gpadc_temp_sampling>
200018b4:	4521                	li	a0,8
200018b6:	fdaff0ef          	jal	20001090 <delay_us>
200018ba:	547c                	lw	a5,108(s0)
200018bc:	20002737          	lui	a4,0x20002
200018c0:	66c74703          	lbu	a4,1644(a4) # 2000266c <g_rf_cfg+0x8>
200018c4:	8f99                	sub	a5,a5,a4
200018c6:	0791                	addi	a5,a5,4 # 40080004 <__StackTop+0x2007c004>
200018c8:	4037d713          	srai	a4,a5,0x3
200018cc:	200027b7          	lui	a5,0x20002
200018d0:	5007a783          	lw	a5,1280(a5) # 20002500 <g_otp_cfg+0x2c>
200018d4:	83bd                	srli	a5,a5,0xf
200018d6:	8bfd                	andi	a5,a5,31
200018d8:	02e787b3          	mul	a5,a5,a4
200018dc:	0795                	addi	a5,a5,5
200018de:	4729                	li	a4,10
200018e0:	02e7c7b3          	div	a5,a5,a4
200018e4:	20002737          	lui	a4,0x20002
200018e8:	64f72e23          	sw	a5,1628(a4) # 2000265c <g_hp_offset>
200018ec:	400006b7          	lui	a3,0x40000
200018f0:	0b06a703          	lw	a4,176(a3) # 400000b0 <__StackTop+0x1fffc0b0>
200018f4:	200027b7          	lui	a5,0x20002
200018f8:	62e7ae23          	sw	a4,1596(a5) # 2000263c <aon_tick.0>
200018fc:	0e84a783          	lw	a5,232(s1) # 420020e8 <__StackTop+0x21ffe0e8>
20001900:	9bf9                	andi	a5,a5,-2
20001902:	0ef4a423          	sw	a5,232(s1)
20001906:	06042023          	sw	zero,96(s0) # 40040060 <__StackTop+0x2003c060>
2000190a:	06042823          	sw	zero,112(s0)
2000190e:	40dc                	lw	a5,4(s1)
20001910:	9bf9                	andi	a5,a5,-2
20001912:	c0dc                	sw	a5,4(s1)
20001914:	4702                	lw	a4,0(sp)
20001916:	c018                	sw	a4,0(s0)
20001918:	4612                	lw	a2,4(sp)
2000191a:	c050                	sw	a2,4(s0)
2000191c:	47a2                	lw	a5,8(sp)
2000191e:	d03c                	sw	a5,96(s0)
20001920:	4532                	lw	a0,12(sp)
20001922:	d828                	sw	a0,112(s0)
20001924:	45c2                	lw	a1,16(sp)
20001926:	d68c                	sw	a1,40(a3)
20001928:	547c                	lw	a5,108(s0)
2000192a:	40f2                	lw	ra,28(sp)
2000192c:	4462                	lw	s0,24(sp)
2000192e:	44d2                	lw	s1,20(sp)
20001930:	6105                	addi	sp,sp,32
20001932:	8082                	ret
20001934:	8082                	ret

20001936 <RF_OnChip_Cfg_KVCO_Cal_val>:
20001936:	1171                	addi	sp,sp,-4
20001938:	6785                	lui	a5,0x1
2000193a:	80478793          	addi	a5,a5,-2044 # 804 <__STACK_SIZE+0x404>
2000193e:	00f11023          	sh	a5,0(sp)
20001942:	4789                	li	a5,2
20001944:	00f10123          	sb	a5,2(sp)
20001948:	832e                	mv	t1,a1
2000194a:	005c                	addi	a5,sp,4
2000194c:	97ae                	add	a5,a5,a1
2000194e:	ffc78603          	lb	a2,-4(a5)
20001952:	47c9                	li	a5,18
20001954:	06a7e263          	bltu	a5,a0,200019b8 <RF_OnChip_Cfg_KVCO_Cal_val+0x82>
20001958:	47a1                	li	a5,8
2000195a:	00a7e763          	bltu	a5,a0,20001968 <RF_OnChip_Cfg_KVCO_Cal_val+0x32>
2000195e:	00161713          	slli	a4,a2,0x1
20001962:	01871613          	slli	a2,a4,0x18
20001966:	8661                	srai	a2,a2,0x18
20001968:	4785                	li	a5,1
2000196a:	10f58d63          	beq	a1,a5,20001a84 <RF_OnChip_Cfg_KVCO_Cal_val+0x14e>
2000196e:	4581                	li	a1,0
20001970:	00159793          	slli	a5,a1,0x1
20001974:	97ae                	add	a5,a5,a1
20001976:	200025b7          	lui	a1,0x20002
2000197a:	65058593          	addi	a1,a1,1616 # 20002650 <g_hp>
2000197e:	95be                	add	a1,a1,a5
20001980:	959a                	add	a1,a1,t1
20001982:	0005c703          	lbu	a4,0(a1)
20001986:	200027b7          	lui	a5,0x20002
2000198a:	65c7a683          	lw	a3,1628(a5) # 2000265c <g_hp_offset>
2000198e:	96ba                	add	a3,a3,a4
20001990:	420015b7          	lui	a1,0x42001
20001994:	5188                	lw	a0,32(a1)
20001996:	77c1                	lui	a5,0xffff0
20001998:	8d7d                	and	a0,a0,a5
2000199a:	20000737          	lui	a4,0x20000
2000199e:	3b870713          	addi	a4,a4,952 # 200003b8 <g_lp>
200019a2:	971a                	add	a4,a4,t1
200019a4:	00074783          	lbu	a5,0(a4)
200019a8:	07a2                	slli	a5,a5,0x8
200019aa:	00d60733          	add	a4,a2,a3
200019ae:	8fd9                	or	a5,a5,a4
200019b0:	8fc9                	or	a5,a5,a0
200019b2:	d19c                	sw	a5,32(a1)
200019b4:	0111                	addi	sp,sp,4
200019b6:	8082                	ret
200019b8:	03a00793          	li	a5,58
200019bc:	02a7f563          	bgeu	a5,a0,200019e6 <RF_OnChip_Cfg_KVCO_Cal_val+0xb0>
200019c0:	04400793          	li	a5,68
200019c4:	00a7f763          	bgeu	a5,a0,200019d2 <RF_OnChip_Cfg_KVCO_Cal_val+0x9c>
200019c8:	00161713          	slli	a4,a2,0x1
200019cc:	01871613          	slli	a2,a4,0x18
200019d0:	8661                	srai	a2,a2,0x18
200019d2:	40c00733          	neg	a4,a2
200019d6:	01871613          	slli	a2,a4,0x18
200019da:	8661                	srai	a2,a2,0x18
200019dc:	4785                	li	a5,1
200019de:	04f58963          	beq	a1,a5,20001a30 <RF_OnChip_Cfg_KVCO_Cal_val+0xfa>
200019e2:	4589                	li	a1,2
200019e4:	b771                	j	20001970 <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
200019e6:	fed50793          	addi	a5,a0,-19
200019ea:	0ff7f793          	zext.b	a5,a5
200019ee:	4735                	li	a4,13
200019f0:	00f77b63          	bgeu	a4,a5,20001a06 <RF_OnChip_Cfg_KVCO_Cal_val+0xd0>
200019f4:	4769                	li	a4,26
200019f6:	0af76463          	bltu	a4,a5,20001a9e <RF_OnChip_Cfg_KVCO_Cal_val+0x168>
200019fa:	4705                	li	a4,1
200019fc:	00e58f63          	beq	a1,a4,20001a1a <RF_OnChip_Cfg_KVCO_Cal_val+0xe4>
20001a00:	4601                	li	a2,0
20001a02:	4585                	li	a1,1
20001a04:	b7b5                	j	20001970 <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
20001a06:	4705                	li	a4,1
20001a08:	00e58563          	beq	a1,a4,20001a12 <RF_OnChip_Cfg_KVCO_Cal_val+0xdc>
20001a0c:	4601                	li	a2,0
20001a0e:	4581                	li	a1,0
20001a10:	b785                	j	20001970 <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
20001a12:	4711                	li	a4,4
20001a14:	06f77563          	bgeu	a4,a5,20001a7e <RF_OnChip_Cfg_KVCO_Cal_val+0x148>
20001a18:	4581                	li	a1,0
20001a1a:	fdf50513          	addi	a0,a0,-33
20001a1e:	0ff57513          	zext.b	a0,a0
20001a22:	470d                	li	a4,3
20001a24:	4601                	li	a2,0
20001a26:	06a77063          	bgeu	a4,a0,20001a86 <RF_OnChip_Cfg_KVCO_Cal_val+0x150>
20001a2a:	a031                	j	20001a36 <RF_OnChip_Cfg_KVCO_Cal_val+0x100>
20001a2c:	4589                	li	a1,2
20001a2e:	b7f5                	j	20001a1a <RF_OnChip_Cfg_KVCO_Cal_val+0xe4>
20001a30:	02800793          	li	a5,40
20001a34:	4589                	li	a1,2
20001a36:	fe578713          	addi	a4,a5,-27 # fffeffe5 <__StackTop+0xdffebfe5>
20001a3a:	0ff77713          	zext.b	a4,a4
20001a3e:	468d                	li	a3,3
20001a40:	04e6f363          	bgeu	a3,a4,20001a86 <RF_OnChip_Cfg_KVCO_Cal_val+0x150>
20001a44:	ff678713          	addi	a4,a5,-10
20001a48:	0ff77713          	zext.b	a4,a4
20001a4c:	468d                	li	a3,3
20001a4e:	00e6fc63          	bgeu	a3,a4,20001a66 <RF_OnChip_Cfg_KVCO_Cal_val+0x130>
20001a52:	fe978713          	addi	a4,a5,-23
20001a56:	0ff77713          	zext.b	a4,a4
20001a5a:	00e6f663          	bgeu	a3,a4,20001a66 <RF_OnChip_Cfg_KVCO_Cal_val+0x130>
20001a5e:	02300713          	li	a4,35
20001a62:	f0f777e3          	bgeu	a4,a5,20001970 <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
20001a66:	00159793          	slli	a5,a1,0x1
20001a6a:	97ae                	add	a5,a5,a1
20001a6c:	200025b7          	lui	a1,0x20002
20001a70:	65058593          	addi	a1,a1,1616 # 20002650 <g_hp>
20001a74:	95be                	add	a1,a1,a5
20001a76:	0015c703          	lbu	a4,1(a1)
20001a7a:	1779                	addi	a4,a4,-2
20001a7c:	b729                	j	20001986 <RF_OnChip_Cfg_KVCO_Cal_val+0x50>
20001a7e:	4601                	li	a2,0
20001a80:	4581                	li	a1,0
20001a82:	a011                	j	20001a86 <RF_OnChip_Cfg_KVCO_Cal_val+0x150>
20001a84:	4581                	li	a1,0
20001a86:	00159793          	slli	a5,a1,0x1
20001a8a:	97ae                	add	a5,a5,a1
20001a8c:	200025b7          	lui	a1,0x20002
20001a90:	65058593          	addi	a1,a1,1616 # 20002650 <g_hp>
20001a94:	95be                	add	a1,a1,a5
20001a96:	0015c703          	lbu	a4,1(a1)
20001a9a:	0709                	addi	a4,a4,2
20001a9c:	b5ed                	j	20001986 <RF_OnChip_Cfg_KVCO_Cal_val+0x50>
20001a9e:	4705                	li	a4,1
20001aa0:	f8e586e3          	beq	a1,a4,20001a2c <RF_OnChip_Cfg_KVCO_Cal_val+0xf6>
20001aa4:	4601                	li	a2,0
20001aa6:	4589                	li	a1,2
20001aa8:	b5e1                	j	20001970 <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>

20001aaa <RF_OnChip_Corner_Cal_Cfg>:
20001aaa:	1151                	addi	sp,sp,-12
20001aac:	c406                	sw	ra,8(sp)
20001aae:	28dd                	jal	20001ba4 <omw_rf_cal_apply_core>
20001ab0:	40a2                	lw	ra,8(sp)
20001ab2:	0131                	addi	sp,sp,12
20001ab4:	8082                	ret

20001ab6 <RF_OnChip_DCOC_Cal_Bw_Cfg>:
20001ab6:	200027b7          	lui	a5,0x20002
20001aba:	64c7c783          	lbu	a5,1612(a5) # 2000264c <cur_bw>
20001abe:	00a78663          	beq	a5,a0,20001aca <RF_OnChip_DCOC_Cal_Bw_Cfg+0x14>
20001ac2:	200027b7          	lui	a5,0x20002
20001ac6:	64a78623          	sb	a0,1612(a5) # 2000264c <cur_bw>
20001aca:	8082                	ret

20001acc <RF_OnChip_DCOC_Cal_Cfg>:
20001acc:	200027b7          	lui	a5,0x20002
20001ad0:	577d                	li	a4,-1
20001ad2:	64e78623          	sb	a4,1612(a5) # 2000264c <cur_bw>
20001ad6:	8082                	ret

20001ad8 <RF_OnChip_RC_Cal_Cfg>:
20001ad8:	8082                	ret

20001ada <RF_OnChip_KVCO_Cal_Cfg>:
20001ada:	8082                	ret

20001adc <RF_OnChip_Base_Init>:
20001adc:	1151                	addi	sp,sp,-12
20001ade:	c406                	sw	ra,8(sp)
20001ae0:	c222                	sw	s0,4(sp)
20001ae2:	c026                	sw	s1,0(sp)
20001ae4:	42002437          	lui	s0,0x42002
20001ae8:	441c                	lw	a5,8(s0)
20001aea:	fc07f793          	andi	a5,a5,-64
20001aee:	01e7e793          	ori	a5,a5,30
20001af2:	c41c                	sw	a5,8(s0)
20001af4:	479d                	li	a5,7
20001af6:	c85c                	sw	a5,20(s0)
20001af8:	4c5c                	lw	a5,28(s0)
20001afa:	7771                	lui	a4,0xffffc
20001afc:	0741                	addi	a4,a4,16 # ffffc010 <__StackTop+0xdfff8010>
20001afe:	8ff9                	and	a5,a5,a4
20001b00:	6711                	lui	a4,0x4
20001b02:	f8870713          	addi	a4,a4,-120 # 3f88 <__STACK_SIZE+0x3b88>
20001b06:	8fd9                	or	a5,a5,a4
20001b08:	cc5c                	sw	a5,28(s0)
20001b0a:	420014b7          	lui	s1,0x42001
20001b0e:	509c                	lw	a5,32(s1)
20001b10:	ff010737          	lui	a4,0xff010
20001b14:	177d                	addi	a4,a4,-1 # ff00ffff <__StackTop+0xdf00bfff>
20001b16:	8ff9                	and	a5,a5,a4
20001b18:	00140737          	lui	a4,0x140
20001b1c:	8fd9                	or	a5,a5,a4
20001b1e:	d09c                	sw	a5,32(s1)
20001b20:	47b1                	li	a5,12
20001b22:	14f4a823          	sw	a5,336(s1) # 42001150 <__StackTop+0x21ffd150>
20001b26:	405c                	lw	a5,4(s0)
20001b28:	2007e793          	ori	a5,a5,512
20001b2c:	c05c                	sw	a5,4(s0)
20001b2e:	400007b7          	lui	a5,0x40000
20001b32:	470d                	li	a4,3
20001b34:	30e7a023          	sw	a4,768(a5) # 40000300 <__StackTop+0x1fffc300>
20001b38:	0e042783          	lw	a5,224(s0) # 420020e0 <__StackTop+0x21ffe0e0>
20001b3c:	e3f7f793          	andi	a5,a5,-449
20001b40:	0c07e793          	ori	a5,a5,192
20001b44:	0ef42023          	sw	a5,224(s0)
20001b48:	0e442783          	lw	a5,228(s0)
20001b4c:	e1f7f793          	andi	a5,a5,-481
20001b50:	1607e793          	ori	a5,a5,352
20001b54:	0ef42223          	sw	a5,228(s0)
20001b58:	0d442783          	lw	a5,212(s0)
20001b5c:	6705                	lui	a4,0x1
20001b5e:	80070713          	addi	a4,a4,-2048 # 800 <__STACK_SIZE+0x400>
20001b62:	8fd9                	or	a5,a5,a4
20001b64:	0cf42a23          	sw	a5,212(s0)
20001b68:	34cd                	jal	2000164a <omw_rf_set_high_perf_apply>
20001b6a:	0ac42783          	lw	a5,172(s0)
20001b6e:	eff7f793          	andi	a5,a5,-257
20001b72:	0af42623          	sw	a5,172(s0)
20001b76:	200007b7          	lui	a5,0x20000
20001b7a:	6367c783          	lbu	a5,1590(a5) # 20000636 <rf_wb_sat_th>
20001b7e:	10f4ac23          	sw	a5,280(s1)
20001b82:	6711                	lui	a4,0x4
20001b84:	fff70793          	addi	a5,a4,-1 # 3fff <__STACK_SIZE+0x3bff>
20001b88:	12f4a823          	sw	a5,304(s1)
20001b8c:	40a2                	lw	ra,8(sp)
20001b8e:	4412                	lw	s0,4(sp)
20001b90:	4482                	lw	s1,0(sp)
20001b92:	0131                	addi	sp,sp,12
20001b94:	8082                	ret

20001b96 <RF_OnChip_Cali_Cfg>:
20001b96:	1151                	addi	sp,sp,-12
20001b98:	c406                	sw	ra,8(sp)
20001b9a:	3f01                	jal	20001aaa <RF_OnChip_Corner_Cal_Cfg>
20001b9c:	3f05                	jal	20001acc <RF_OnChip_DCOC_Cal_Cfg>
20001b9e:	40a2                	lw	ra,8(sp)
20001ba0:	0131                	addi	sp,sp,12
20001ba2:	8082                	ret

20001ba4 <omw_rf_cal_apply_core>:
20001ba4:	400806b7          	lui	a3,0x40080
20001ba8:	1046a603          	lw	a2,260(a3) # 40080104 <__StackTop+0x2007c104>
20001bac:	20002737          	lui	a4,0x20002
20001bb0:	66470713          	addi	a4,a4,1636 # 20002664 <g_rf_cfg>
20001bb4:	00474783          	lbu	a5,4(a4)
20001bb8:	078e                	slli	a5,a5,0x3
20001bba:	00574583          	lbu	a1,5(a4)
20001bbe:	05a2                	slli	a1,a1,0x8
20001bc0:	8fcd                	or	a5,a5,a1
20001bc2:	00174583          	lbu	a1,1(a4)
20001bc6:	05ba                	slli	a1,a1,0xe
20001bc8:	8fcd                	or	a5,a5,a1
20001bca:	fffc05b7          	lui	a1,0xfffc0
20001bce:	8e6d                	and	a2,a2,a1
20001bd0:	8fd1                	or	a5,a5,a2
20001bd2:	6609                	lui	a2,0x2
20001bd4:	0609                	addi	a2,a2,2 # 2002 <__STACK_SIZE+0x1c02>
20001bd6:	8fd1                	or	a5,a5,a2
20001bd8:	10f6a223          	sw	a5,260(a3)
20001bdc:	1106a783          	lw	a5,272(a3)
20001be0:	87f7f613          	andi	a2,a5,-1921
20001be4:	00774783          	lbu	a5,7(a4)
20001be8:	17f9                	addi	a5,a5,-2
20001bea:	079e                	slli	a5,a5,0x7
20001bec:	8fd1                	or	a5,a5,a2
20001bee:	10f6a823          	sw	a5,272(a3)
20001bf2:	42002637          	lui	a2,0x42002
20001bf6:	460c                	lw	a1,8(a2)
20001bf8:	800807b7          	lui	a5,0x80080
20001bfc:	87f78793          	addi	a5,a5,-1921 # 8007f87f <__StackTop+0x6007b87f>
20001c00:	8dfd                	and	a1,a1,a5
20001c02:	00274683          	lbu	a3,2(a4)
20001c06:	0685                	addi	a3,a3,1
20001c08:	00374783          	lbu	a5,3(a4)
20001c0c:	079e                	slli	a5,a5,0x7
20001c0e:	00074703          	lbu	a4,0(a4)
20001c12:	076e                	slli	a4,a4,0x1b
20001c14:	8fd9                	or	a5,a5,a4
20001c16:	01369713          	slli	a4,a3,0x13
20001c1a:	8fd9                	or	a5,a5,a4
20001c1c:	06de                	slli	a3,a3,0x17
20001c1e:	8fd5                	or	a5,a5,a3
20001c20:	8fcd                	or	a5,a5,a1
20001c22:	c61c                	sw	a5,8(a2)
20001c24:	8082                	ret

20001c26 <omw_svc_24g_tx_end>:
20001c26:	200027b7          	lui	a5,0x20002
20001c2a:	6a078ea3          	sb	zero,1725(a5) # 200026bd <tx_restart_flag>
20001c2e:	200027b7          	lui	a5,0x20002
20001c32:	4705                	li	a4,1
20001c34:	68e782a3          	sb	a4,1669(a5) # 20002685 <current_tx_rx_switch_flag>
20001c38:	8082                	ret

20001c3a <omw_svc_24g_rx_end>:
20001c3a:	200027b7          	lui	a5,0x20002
20001c3e:	52478793          	addi	a5,a5,1316 # 20002524 <rf_2g4_mgr>
20001c42:	02078fa3          	sb	zero,63(a5)
20001c46:	200027b7          	lui	a5,0x20002
20001c4a:	6a078e23          	sb	zero,1724(a5) # 200026bc <rx_restart_flag>
20001c4e:	e151                	bnez	a0,20001cd2 <omw_svc_24g_rx_end+0x98>
20001c50:	200027b7          	lui	a5,0x20002
20001c54:	6887a783          	lw	a5,1672(a5) # 20002688 <ptr_rx_data>
20001c58:	cfad                	beqz	a5,20001cd2 <omw_svc_24g_rx_end+0x98>
20001c5a:	1151                	addi	sp,sp,-12
20001c5c:	c406                	sw	ra,8(sp)
20001c5e:	c222                	sw	s0,4(sp)
20001c60:	200027b7          	lui	a5,0x20002
20001c64:	6be7c783          	lbu	a5,1726(a5) # 200026be <tx_rx_cfg_mode>
20001c68:	0ff7f793          	zext.b	a5,a5
20001c6c:	e7b1                	bnez	a5,20001cb8 <omw_svc_24g_rx_end+0x7e>
20001c6e:	200027b7          	lui	a5,0x20002
20001c72:	68878793          	addi	a5,a5,1672 # 20002688 <ptr_rx_data>
20001c76:	4398                	lw	a4,0(a5)
20001c78:	20002437          	lui	s0,0x20002
20001c7c:	52440413          	addi	s0,s0,1316 # 20002524 <rf_2g4_mgr>
20001c80:	01e44683          	lbu	a3,30(s0)
20001c84:	00d70023          	sb	a3,0(a4)
20001c88:	4398                	lw	a4,0(a5)
20001c8a:	02544683          	lbu	a3,37(s0)
20001c8e:	00d700a3          	sb	a3,1(a4)
20001c92:	4388                	lw	a0,0(a5)
20001c94:	439c                	lw	a5,0(a5)
20001c96:	0017c583          	lbu	a1,1(a5)
20001c9a:	0589                	addi	a1,a1,2 # fffc0002 <__StackTop+0xdffbc002>
20001c9c:	0ff5f593          	zext.b	a1,a1
20001ca0:	a36ff0ef          	jal	20000ed6 <rf_2g4_rx_handler>
20001ca4:	00040f23          	sb	zero,30(s0)
20001ca8:	020402a3          	sb	zero,37(s0)
20001cac:	02040323          	sb	zero,38(s0)
20001cb0:	40a2                	lw	ra,8(sp)
20001cb2:	4412                	lw	s0,4(sp)
20001cb4:	0131                	addi	sp,sp,12
20001cb6:	8082                	ret
20001cb8:	200027b7          	lui	a5,0x20002
20001cbc:	6887a503          	lw	a0,1672(a5) # 20002688 <ptr_rx_data>
20001cc0:	200007b7          	lui	a5,0x20000
20001cc4:	6387d583          	lhu	a1,1592(a5) # 20000638 <rf_2g4_rx_data_length>
20001cc8:	0ff5f593          	zext.b	a1,a1
20001ccc:	a0aff0ef          	jal	20000ed6 <rf_2g4_rx_handler>
20001cd0:	b7c5                	j	20001cb0 <omw_svc_24g_rx_end+0x76>
20001cd2:	8082                	ret
