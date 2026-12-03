
.//Obj/10N20_V17.elf:     file format elf32-littleriscv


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
10000048:	07b040ef          	jal	100048c2 <sys_entry>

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
    state = s;
100000b4:	200027b7          	lui	a5,0x20002
100000b8:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
    state_t0 = NOW();
100000bc:	4798                	lw	a4,8(a5)
    state = s;
100000be:	c388                	sw	a0,0(a5)
    state_t0 = NOW();
100000c0:	c3d8                	sw	a4,4(a5)
}
100000c2:	8082                	ret

100000c4 <lamp_motion_allowed>:
/* ═════════════════════════════════ 상태 머신 API ═════════════════════════════════ */
lamp_state_t lamp_state(void) { return state; }

uint8_t lamp_motion_allowed(void)
{
    return boot_done && cfg.mode == MODE_SENSOR && !blank && state != LAMP_SEQ &&
100000c4:	200027b7          	lui	a5,0x20002
100000c8:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
100000cc:	00c7c703          	lbu	a4,12(a5)
100000d0:	4501                	li	a0,0
100000d2:	c705                	beqz	a4,100000fa <lamp_motion_allowed+0x36>
100000d4:	0107c683          	lbu	a3,16(a5)
100000d8:	4705                	li	a4,1
100000da:	02e69063          	bne	a3,a4,100000fa <lamp_motion_allowed+0x36>
100000de:	0247c703          	lbu	a4,36(a5)
100000e2:	ef01                	bnez	a4,100000fa <lamp_motion_allowed+0x36>
100000e4:	4398                	lw	a4,0(a5)
100000e6:	4611                	li	a2,4
100000e8:	00c70963          	beq	a4,a2,100000fa <lamp_motion_allowed+0x36>
        }
    }
    status = (avg < threshold_mv) ? LIGHT_SENSOR_BRIGHT : LIGHT_SENSOR_DARK;
}

ls_status_t dev_ls_status(void) { return status; }
100000ec:	579c                	lw	a5,40(a5)
100000ee:	8536                	mv	a0,a3
100000f0:	00d79563          	bne	a5,a3,100000fa <lamp_motion_allowed+0x36>
           (dev_ls_status() != LIGHT_SENSOR_BRIGHT || state == LAMP_MANUAL);
100000f4:	177d                	addi	a4,a4,-1
100000f6:	00173513          	seqz	a0,a4
}
100000fa:	8082                	ret

100000fc <lamp_seq_abort>:
    seq_apply(&tab[first_step]);
}

void lamp_seq_abort(void)
{
    if (seq_kind == SEQ_NONE) return;
100000fc:	200027b7          	lui	a5,0x20002
10000100:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
10000104:	57d8                	lw	a4,44(a5)
10000106:	c711                	beqz	a4,10000112 <lamp_seq_abort+0x16>
    seq_kind = SEQ_NONE;
    boot_done = 1;
10000108:	4705                	li	a4,1
    seq_kind = SEQ_NONE;
1000010a:	0207a623          	sw	zero,44(a5)
    boot_done = 1;
1000010e:	00e78623          	sb	a4,12(a5)
}
10000112:	8082                	ret

10000114 <lamp_motion_recent>:

/* ═════════════════════════════════ 상태 LED ═════════════════════════════════ */
void lamp_led_motion(void) { det_flag = 1; det_t = NOW(); }
void lamp_led_remote(void) { ir_flag = 1;  ir_t = NOW(); }

uint8_t lamp_motion_recent(uint32_t within_ms) { return det_flag && !ELAPSED(det_t, MS2US(within_ms)); }
10000114:	20002737          	lui	a4,0x20002
10000118:	cd470713          	addi	a4,a4,-812 # 20001cd4 <state>
1000011c:	03074783          	lbu	a5,48(a4)
10000120:	c39d                	beqz	a5,10000146 <lamp_motion_recent+0x32>
10000122:	471c                	lw	a5,8(a4)
10000124:	5b58                	lw	a4,52(a4)
10000126:	ed450513          	addi	a0,a0,-300
1000012a:	8f99                	sub	a5,a5,a4
1000012c:	e901                	bnez	a0,1000013c <lamp_motion_recent+0x28>
1000012e:	00049737          	lui	a4,0x49
10000132:	3e070713          	addi	a4,a4,992 # 493e0 <__ROM_SIZE+0x93e0>
10000136:	00e7b533          	sltu	a0,a5,a4
1000013a:	8082                	ret
1000013c:	000f4737          	lui	a4,0xf4
10000140:	24070713          	addi	a4,a4,576 # f4240 <__ROM_SIZE+0xb4240>
10000144:	bfcd                	j	10000136 <lamp_motion_recent+0x22>
10000146:	4501                	li	a0,0
10000148:	8082                	ret

1000014a <grp_ext_add>:

/* ═══════════════════════════════════ 도우미 ═══════════════════════════════════ */
/* 그룹 확장 위치 키 : 00 01 04 05 → +4, 08 09 0C 0D → +8, 0A 0B 0E 0F → +12, 그 외 0 */
static uint8_t grp_ext_add(uint8_t key)
{
    uint8_t row = key >> 3, odd = (key >> 1) & 1U;
1000014a:	00355713          	srli	a4,a0,0x3
1000014e:	8105                	srli	a0,a0,0x1
10000150:	00157793          	andi	a5,a0,1
    if (row == 0 && !odd) return 4;
10000154:	e709                	bnez	a4,1000015e <grp_ext_add+0x14>
10000156:	078a                	slli	a5,a5,0x2
10000158:	0047c513          	xori	a0,a5,4
1000015c:	8082                	ret
    if (row == 1) return odd ? 12 : 8;
1000015e:	4685                	li	a3,1
    return 0;
10000160:	4501                	li	a0,0
    if (row == 1) return odd ? 12 : 8;
10000162:	00d71663          	bne	a4,a3,1000016e <grp_ext_add+0x24>
10000166:	17fd                	addi	a5,a5,-1
10000168:	ffc7f513          	andi	a0,a5,-4
1000016c:	0531                	addi	a0,a0,12
}
1000016e:	8082                	ret

10000170 <grp_ext_match>:

static uint8_t is_brightness_key(uint8_t key) { return (key & 0x1AU) == 0x02U; }            /* 02 03 06 07 */

/* 선택 창이 열려 있고, 이 키가 방금 지정한 그룹과 같은 위치인가 */
static uint8_t grp_ext_match(uint8_t key)
{
10000170:	1151                	addi	sp,sp,-12
10000172:	c026                	sw	s1,0(sp)
    return grp_win && grp_ext_add(key) && cfg.group == key_index(key) + 1U;
10000174:	200024b7          	lui	s1,0x20002
{
10000178:	c406                	sw	ra,8(sp)
1000017a:	c222                	sw	s0,4(sp)
    return grp_win && grp_ext_add(key) && cfg.group == key_index(key) + 1U;
1000017c:	cd448493          	addi	s1,s1,-812 # 20001cd4 <state>
10000180:	0384c783          	lbu	a5,56(s1)
10000184:	c795                	beqz	a5,100001b0 <grp_ext_match+0x40>
10000186:	842a                	mv	s0,a0
10000188:	37c9                	jal	1000014a <grp_ext_add>
1000018a:	4781                	li	a5,0
1000018c:	cd01                	beqz	a0,100001a4 <grp_ext_match+0x34>
static uint8_t key_index(uint8_t key) { return (uint8_t)((key & 1U) | ((key >> 1) & 2U)); } /* x0 x1 x4 x5 → 0..3 */
1000018e:	00145713          	srli	a4,s0,0x1
    return grp_win && grp_ext_add(key) && cfg.group == key_index(key) + 1U;
10000192:	0224c783          	lbu	a5,34(s1)
static uint8_t key_index(uint8_t key) { return (uint8_t)((key & 1U) | ((key >> 1) & 2U)); } /* x0 x1 x4 x5 → 0..3 */
10000196:	8b09                	andi	a4,a4,2
10000198:	8805                	andi	s0,s0,1
1000019a:	8f41                	or	a4,a4,s0
    return grp_win && grp_ext_add(key) && cfg.group == key_index(key) + 1U;
1000019c:	0705                	addi	a4,a4,1
1000019e:	8f99                	sub	a5,a5,a4
100001a0:	0017b793          	seqz	a5,a5
}
100001a4:	40a2                	lw	ra,8(sp)
100001a6:	4412                	lw	s0,4(sp)
100001a8:	4482                	lw	s1,0(sp)
100001aa:	853e                	mv	a0,a5
100001ac:	0131                	addi	sp,sp,12
100001ae:	8082                	ret
    return grp_win && grp_ext_add(key) && cfg.group == key_index(key) + 1U;
100001b0:	4781                	li	a5,0
100001b2:	bfcd                	j	100001a4 <grp_ext_match+0x34>

100001b4 <is_own_echo>:

/* ═══════════════════════════════ 그룹에서 온 명령 ═══════════════════════════════ */
/* 같은 리모컨을 나도 직접 받았는가 */
static uint8_t is_own_echo(uint8_t key, uint8_t press)
{
    if (pr.active && !pr.sent && pr.key == key) return 1;
100001b4:	20002737          	lui	a4,0x20002
100001b8:	cd470713          	addi	a4,a4,-812 # 20001cd4 <state>
100001bc:	03c74783          	lbu	a5,60(a4)
{
100001c0:	86aa                	mv	a3,a0
    if (pr.active && !pr.sent && pr.key == key) return 1;
100001c2:	cb89                	beqz	a5,100001d4 <is_own_echo+0x20>
100001c4:	03d74783          	lbu	a5,61(a4)
100001c8:	e791                	bnez	a5,100001d4 <is_own_echo+0x20>
100001ca:	04274783          	lbu	a5,66(a4)
100001ce:	4505                	li	a0,1
100001d0:	02d78163          	beq	a5,a3,100001f2 <is_own_echo+0x3e>
    return echo_valid && echo_key == key && echo_press == press;
100001d4:	04c74603          	lbu	a2,76(a4)
100001d8:	4781                	li	a5,0
100001da:	ca11                	beqz	a2,100001ee <is_own_echo+0x3a>
100001dc:	04d74603          	lbu	a2,77(a4)
100001e0:	00d61763          	bne	a2,a3,100001ee <is_own_echo+0x3a>
100001e4:	04e74503          	lbu	a0,78(a4)
100001e8:	8d0d                	sub	a0,a0,a1
100001ea:	00153793          	seqz	a5,a0
100001ee:	0ff7f513          	zext.b	a0,a5
}
100001f2:	8082                	ret

100001f4 <hist_pop>:

#define TYPE_BIT(t)     ((uint8_t)(1u << ((t) & 0x07)))

static void hist_pop(void)
{
    if (!hist_cnt) return;
100001f4:	200027b7          	lui	a5,0x20002
100001f8:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
100001fc:	04f7c603          	lbu	a2,79(a5)
10000200:	ce05                	beqz	a2,10000238 <hist_pop+0x44>
    id_map[hist[hist_head].id] &= (uint8_t)~hist[hist_head].bit;
10000202:	0507c703          	lbu	a4,80(a5)
    hist_head = (uint8_t)((hist_head + 1U) % HISTORY_NUM);
    hist_cnt--;
10000206:	167d                	addi	a2,a2,-1
10000208:	04c787a3          	sb	a2,79(a5)
    id_map[hist[hist_head].id] &= (uint8_t)~hist[hist_head].bit;
1000020c:	00371693          	slli	a3,a4,0x3
10000210:	96be                	add	a3,a3,a5
10000212:	0586c583          	lbu	a1,88(a3)
10000216:	0596c683          	lbu	a3,89(a3)
    hist_head = (uint8_t)((hist_head + 1U) % HISTORY_NUM);
1000021a:	0705                	addi	a4,a4,1
    id_map[hist[hist_head].id] &= (uint8_t)~hist[hist_head].bit;
1000021c:	95be                	add	a1,a1,a5
1000021e:	1d45c503          	lbu	a0,468(a1)
10000222:	fff6c693          	not	a3,a3
10000226:	8ee9                	and	a3,a3,a0
10000228:	1cd58a23          	sb	a3,468(a1)
    hist_head = (uint8_t)((hist_head + 1U) % HISTORY_NUM);
1000022c:	03000693          	li	a3,48
10000230:	02d77733          	remu	a4,a4,a3
10000234:	04e78823          	sb	a4,80(a5)
}
10000238:	8082                	ret

1000023a <hist_add>:

static void hist_add(uint8_t type, uint8_t id)
{
1000023a:	1141                	addi	sp,sp,-16
1000023c:	c422                	sw	s0,8(sp)
    uint8_t i;
    if (hist_cnt >= HISTORY_NUM) hist_pop();
1000023e:	20002437          	lui	s0,0x20002
{
10000242:	c226                	sw	s1,4(sp)
10000244:	c606                	sw	ra,12(sp)
    if (hist_cnt >= HISTORY_NUM) hist_pop();
10000246:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
1000024a:	04f44703          	lbu	a4,79(s0)
1000024e:	02f00793          	li	a5,47
{
10000252:	84ae                	mv	s1,a1
    if (hist_cnt >= HISTORY_NUM) hist_pop();
10000254:	00e7f563          	bgeu	a5,a4,1000025e <hist_add+0x24>
10000258:	c02a                	sw	a0,0(sp)
1000025a:	3f69                	jal	100001f4 <hist_pop>
1000025c:	4502                	lw	a0,0(sp)
    i = (uint8_t)((hist_head + hist_cnt) % HISTORY_NUM);
1000025e:	04f44703          	lbu	a4,79(s0)
10000262:	05044783          	lbu	a5,80(s0)
10000266:	03000693          	li	a3,48
1000026a:	97ba                	add	a5,a5,a4
1000026c:	02d7e7b3          	rem	a5,a5,a3
    hist[i].t = NOW();
10000270:	4414                	lw	a3,8(s0)
    hist[i].id = id;
    hist[i].bit = TYPE_BIT(type);
    hist_cnt++;
10000272:	0705                	addi	a4,a4,1
10000274:	04e407a3          	sb	a4,79(s0)
    hist[i].t = NOW();
10000278:	078e                	slli	a5,a5,0x3
1000027a:	97a2                	add	a5,a5,s0
1000027c:	cbf4                	sw	a3,84(a5)
    hist[i].bit = TYPE_BIT(type);
1000027e:	00757693          	andi	a3,a0,7
10000282:	4505                	li	a0,1
10000284:	00d51533          	sll	a0,a0,a3
    id_map[id] |= TYPE_BIT(type);
10000288:	9426                	add	s0,s0,s1
    hist[i].bit = TYPE_BIT(type);
1000028a:	0ff57513          	zext.b	a0,a0
1000028e:	04a78ca3          	sb	a0,89(a5)
    hist[i].id = id;
10000292:	04978c23          	sb	s1,88(a5)
    id_map[id] |= TYPE_BIT(type);
10000296:	1d444783          	lbu	a5,468(s0)
1000029a:	8d5d                	or	a0,a0,a5
1000029c:	1ca40a23          	sb	a0,468(s0)
}
100002a0:	40b2                	lw	ra,12(sp)
100002a2:	4422                	lw	s0,8(sp)
100002a4:	4492                	lw	s1,4(sp)
100002a6:	0141                	addi	sp,sp,16
100002a8:	8082                	ret

100002aa <new_id>:

static uint8_t hist_has(uint8_t type, uint8_t id) { return (id_map[id] & TYPE_BIT(type)) != 0; }

static uint8_t new_id(uint8_t type)
{
100002aa:	1161                	addi	sp,sp,-8
    uint8_t id = 0;
    for (uint32_t i = 1; i < 255; i++)
        if (id_map[i] == 0) { id = (uint8_t)i; break; }
100002ac:	200027b7          	lui	a5,0x20002
{
100002b0:	c206                	sw	ra,4(sp)
100002b2:	c022                	sw	s0,0(sp)
    for (uint32_t i = 1; i < 255; i++)
100002b4:	4585                	li	a1,1
        if (id_map[i] == 0) { id = (uint8_t)i; break; }
100002b6:	ea878793          	addi	a5,a5,-344 # 20001ea8 <id_map>
    for (uint32_t i = 1; i < 255; i++)
100002ba:	0ff00713          	li	a4,255
        if (id_map[i] == 0) { id = (uint8_t)i; break; }
100002be:	00b786b3          	add	a3,a5,a1
100002c2:	0006c683          	lbu	a3,0(a3)
100002c6:	ea91                	bnez	a3,100002da <new_id+0x30>
100002c8:	0ff5f413          	zext.b	s0,a1
    hist_add(type, id);
100002cc:	85a2                	mv	a1,s0
100002ce:	37b5                	jal	1000023a <hist_add>
    return id;
}
100002d0:	4092                	lw	ra,4(sp)
100002d2:	8522                	mv	a0,s0
100002d4:	4402                	lw	s0,0(sp)
100002d6:	0121                	addi	sp,sp,8
100002d8:	8082                	ret
    for (uint32_t i = 1; i < 255; i++)
100002da:	0585                	addi	a1,a1,1
100002dc:	fee591e3          	bne	a1,a4,100002be <new_id+0x14>
    uint8_t id = 0;
100002e0:	4401                	li	s0,0
100002e2:	b7ed                	j	100002cc <new_id+0x22>

100002e4 <resend_start>:

static uint8_t resend_gap(uint32_t spread) { return (uint8_t)(NOW() % spread + 10U); }

static void resend_start(resend_t *r, uint32_t spread)
{
    r->active = 1;
100002e4:	4785                	li	a5,1
100002e6:	00f51023          	sh	a5,0(a0)
uint32_t _u32_tick = 0;

/******************************************************************************************/
uint32_t hal_clock_get_system_tick(void)
{
    return _u32_tick;
100002ea:	200027b7          	lui	a5,0x20002
100002ee:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
100002f2:	479c                	lw	a5,8(a5)
    r->count = 0;
    r->t0 = NOW();
100002f4:	c15c                	sw	a5,4(a0)
static uint8_t resend_gap(uint32_t spread) { return (uint8_t)(NOW() % spread + 10U); }
100002f6:	02b7f7b3          	remu	a5,a5,a1
100002fa:	07a9                	addi	a5,a5,10
    r->gap_ms = resend_gap(spread);
100002fc:	00f501a3          	sb	a5,3(a0)
}
10000300:	8082                	ret

10000302 <group_my_id>:
const uint8_t *group_lamp_addr(void) { return lamp_addr; }

uint8_t group_my_id(void)
{
    const uint8_t *m = lamp_addr;
    uint8_t id = (uint8_t)(m[0] ^ m[1] ^ m[2] ^ m[3]);
10000302:	20002737          	lui	a4,0x20002
10000306:	cd470713          	addi	a4,a4,-812 # 20001cd4 <state>
1000030a:	2d574683          	lbu	a3,725(a4)
1000030e:	2d474783          	lbu	a5,724(a4)
    return id ? id : 1U;
10000312:	4505                	li	a0,1
    uint8_t id = (uint8_t)(m[0] ^ m[1] ^ m[2] ^ m[3]);
10000314:	8fb5                	xor	a5,a5,a3
10000316:	2d674683          	lbu	a3,726(a4)
1000031a:	2d774703          	lbu	a4,727(a4)
1000031e:	8fb5                	xor	a5,a5,a3
    return id ? id : 1U;
10000320:	00e78463          	beq	a5,a4,10000328 <group_my_id+0x26>
    uint8_t id = (uint8_t)(m[0] ^ m[1] ^ m[2] ^ m[3]);
10000324:	00e7c533          	xor	a0,a5,a4
}
10000328:	8082                	ret

1000032a <code_of>:

#define COUNT(a)    (sizeof(a) / sizeof((a)[0]))

static uint32_t code_of(const code_t *t, uint32_t n, uint32_t value)
{
    for (uint32_t i = 0; i < n; i++)
1000032a:	058e                	slli	a1,a1,0x3
1000032c:	95aa                	add	a1,a1,a0
        if (t[i].value == value) return t[i].code;
1000032e:	415c                	lw	a5,4(a0)
10000330:	00c79563          	bne	a5,a2,1000033a <code_of+0x10>
10000334:	00054503          	lbu	a0,0(a0)
10000338:	8082                	ret
    for (uint32_t i = 0; i < n; i++)
1000033a:	0521                	addi	a0,a0,8
1000033c:	feb519e3          	bne	a0,a1,1000032e <code_of+0x4>
    return 0;
10000340:	4501                	li	a0,0
}
10000342:	8082                	ret

10000344 <value_of>:

static uint32_t value_of(const code_t *t, uint32_t n, uint32_t code, uint32_t keep)
{
10000344:	87aa                	mv	a5,a0
10000346:	058e                	slli	a1,a1,0x3
10000348:	8536                	mv	a0,a3
1000034a:	95be                	add	a1,a1,a5
    for (uint32_t i = 0; i < n; i++)
        if (t[i].code == code) return t[i].value;
1000034c:	0007c703          	lbu	a4,0(a5)
10000350:	00c71463          	bne	a4,a2,10000358 <value_of+0x14>
10000354:	43c8                	lw	a0,4(a5)
10000356:	8082                	ret
    for (uint32_t i = 0; i < n; i++)
10000358:	07a1                	addi	a5,a5,8
1000035a:	feb799e3          	bne	a5,a1,1000034c <value_of+0x8>
    return keep;
}
1000035e:	8082                	ret

10000360 <group_sync_start>:
    settings_save();                                /* 바뀐 것이 있을 때 한 번만 */
}

void group_sync_start(void)
{
    sync_tx.active = 1;
10000360:	200027b7          	lui	a5,0x20002
10000364:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
10000368:	4705                	li	a4,1
1000036a:	2ce79e23          	sh	a4,732(a5)
1000036e:	4798                	lw	a4,8(a5)
    sync_tx.count = 0;
    sync_tx.t0 = sync_tx.fast_t0 = NOW();
10000370:	2ee7a223          	sw	a4,740(a5)
10000374:	2ee7a023          	sw	a4,736(a5)
}
10000378:	8082                	ret

1000037a <filt_mark>:
    lamp_on_by_motion();
}

static void filt_mark(void)
{
    filt_hit = 1;
1000037a:	200027b7          	lui	a5,0x20002
1000037e:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
    filt_hit_t = NOW();
10000382:	4794                	lw	a3,8(a5)
    filt_hit = 1;
10000384:	4705                	li	a4,1
10000386:	2ee78423          	sb	a4,744(a5)
    filt_hit_t = NOW();
1000038a:	2ed7a623          	sw	a3,748(a5)
    filt_ever = 1;
1000038e:	2ee78823          	sb	a4,752(a5)
}
10000392:	8082                	ret

10000394 <put_state>:
    for (i = 0; i < 8U; i++) h[i] += v[i];
}

static void put_state(const uint32_t h[8], uint8_t out[32])
{
    for (uint32_t i = 0; i < 32U; i++)
10000394:	4781                	li	a5,0
10000396:	02000613          	li	a2,32
        out[i] = (uint8_t)(h[i >> 2] >> (24U - 8U * (i & 3U)));
1000039a:	ffc7f693          	andi	a3,a5,-4
1000039e:	96aa                	add	a3,a3,a0
100003a0:	4294                	lw	a3,0(a3)
100003a2:	fff7c713          	not	a4,a5
100003a6:	8b0d                	andi	a4,a4,3
100003a8:	070e                	slli	a4,a4,0x3
100003aa:	00f58333          	add	t1,a1,a5
100003ae:	00e6d733          	srl	a4,a3,a4
100003b2:	00e30023          	sb	a4,0(t1)
    for (uint32_t i = 0; i < 32U; i++)
100003b6:	0785                	addi	a5,a5,1
100003b8:	fec791e3          	bne	a5,a2,1000039a <put_state+0x6>
}
100003bc:	8082                	ret

100003be <ble_group_busy>:
static uint32_t grp_busy_t;

void ble_group_busy(void)
{
#if (BLE_BUSY_HOLD_MS > 0)
    grp_busy = 1;
100003be:	200027b7          	lui	a5,0x20002
100003c2:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
100003c6:	4705                	li	a4,1
100003c8:	30e78c23          	sb	a4,792(a5)
    grp_busy_t = NOW();
100003cc:	4798                	lw	a4,8(a5)
100003ce:	30e7ae23          	sw	a4,796(a5)
#endif
}
100003d2:	8082                	ret

100003d4 <get32>:
    put16(p + 2, v);
}

static uint32_t get32(const uint8_t *p)
{
    return ((uint32_t)p[0] << 24) | ((uint32_t)p[1] << 16) | ((uint32_t)p[2] << 8) | p[3];
100003d4:	00054783          	lbu	a5,0(a0)
100003d8:	00154703          	lbu	a4,1(a0)
100003dc:	07e2                	slli	a5,a5,0x18
100003de:	0742                	slli	a4,a4,0x10
100003e0:	8fd9                	or	a5,a5,a4
100003e2:	00354703          	lbu	a4,3(a0)
100003e6:	00254503          	lbu	a0,2(a0)
100003ea:	8fd9                	or	a5,a5,a4
100003ec:	0522                	slli	a0,a0,0x8
}
100003ee:	8d5d                	or	a0,a0,a5
100003f0:	8082                	ret

100003f2 <value_ok>:
/* ══════════════════════════════ 설정 적용 ════════════════════════════════════ */
static uint8_t value_ok(uint8_t op, uint32_t v)
{
    static const uint16_t hold[] = { 2, 10, 15, 20, 30, 60, 180, 300, 600 };

    switch (op) {
100003f2:	4721                	li	a4,8
100003f4:	04a76063          	bltu	a4,a0,10000434 <value_ok+0x42>
100003f8:	10006737          	lui	a4,0x10006
100003fc:	00251793          	slli	a5,a0,0x2
10000400:	03070713          	addi	a4,a4,48 # 10006030 <memcmp+0x26>
10000404:	97ba                	add	a5,a5,a4
10000406:	439c                	lw	a5,0(a5)
10000408:	8782                	jr	a5
    case OP_QUERY:   return v == 0U;
1000040a:	0015b513          	seqz	a0,a1
1000040e:	8082                	ret
    case OP_SENS:    return v >= 1U && v <= 6U;
10000410:	fff58513          	addi	a0,a1,-1
10000414:	00653513          	sltiu	a0,a0,6
10000418:	8082                	ret
1000041a:	100067b7          	lui	a5,0x10006
1000041e:	14c78793          	addi	a5,a5,332 # 1000614c <hold.8>
10000422:	01278713          	addi	a4,a5,18
    case OP_HOLD:
        for (uint32_t i = 0; i < sizeof(hold) / sizeof(hold[0]); i++)
            if (v == hold[i]) return 1;
10000426:	0007d683          	lhu	a3,0(a5)
1000042a:	04b68e63          	beq	a3,a1,10000486 <value_ok+0x94>
        for (uint32_t i = 0; i < sizeof(hold) / sizeof(hold[0]); i++)
1000042e:	0789                	addi	a5,a5,2
10000430:	fee79be3          	bne	a5,a4,10000426 <value_ok+0x34>
        return 0;
10000434:	4501                	li	a0,0
10000436:	8082                	ret
    case OP_STANDBY: return v == 0U || v == 10U || v == 20U || v == 30U;
10000438:	4779                	li	a4,30
    switch (op) {
1000043a:	4781                	li	a5,0
1000043c:	00b76963          	bltu	a4,a1,1000044e <value_ok+0x5c>
10000440:	401007b7          	lui	a5,0x40100
10000444:	40178793          	addi	a5,a5,1025 # 40100401 <__StackTop+0x200fc401>
10000448:	00b7d7b3          	srl	a5,a5,a1
1000044c:	8b85                	andi	a5,a5,1
    case OP_ON_PCT:  return v >= BRIGHT_MIN_PCT && v <= 100U && v % 5U == 0U;
1000044e:	0ff7f513          	zext.b	a0,a5
10000452:	8082                	ret
10000454:	ff658713          	addi	a4,a1,-10
10000458:	05a00693          	li	a3,90
1000045c:	4781                	li	a5,0
1000045e:	fee6e8e3          	bltu	a3,a4,1000044e <value_ok+0x5c>
10000462:	4795                	li	a5,5
10000464:	02f5f7b3          	remu	a5,a1,a5
10000468:	0017b793          	seqz	a5,a5
1000046c:	b7cd                	j	1000044e <value_ok+0x5c>
    case OP_LUX:     return v <= 3U;
1000046e:	0045b513          	sltiu	a0,a1,4
10000472:	8082                	ret
    case OP_FADE:    return v <= 1U;
10000474:	0025b513          	sltiu	a0,a1,2
10000478:	8082                	ret
    case OP_GROUP:   return (v & 0xFFU) >= 1U && (v & 0xFFU) <= GROUP_MAX;
1000047a:	0ff5f513          	zext.b	a0,a1
1000047e:	157d                	addi	a0,a0,-1
10000480:	01053513          	sltiu	a0,a0,16
10000484:	8082                	ret
            if (v == hold[i]) return 1;
10000486:	4505                	li	a0,1
    default:         return 0;                      /* 01 (강제 ON/OFF) 은 앱에 없음 */
    }
}
10000488:	8082                	ret

1000048a <biquad>:
static uint32_t noise_floor = NF_INIT;
static uint32_t stab_cnt, stab_ref, stab_tol, stab_sum;
static uint32_t floor_hold = 4;

static int32_t biquad(const int32_t *c, bq_state_t *s, int32_t x)
{
1000048a:	1161                	addi	sp,sp,-8
1000048c:	c222                	sw	s0,4(sp)
1000048e:	c026                	sw	s1,0(sp)
10000490:	86aa                	mv	a3,a0
    for (uint32_t i = 0; i < NSTAGE; i++, c += 5, s++) {
10000492:	03c50293          	addi	t0,a0,60
        int64_t acc = (int64_t)(int32_t)(c[0] * x)
                    + (int32_t)(c[1] * s->x1) + (int32_t)(c[2] * s->x2)
                    + (int32_t)(c[3] * s->y1) + (int32_t)(c[4] * s->y2);
        acc >>= 14;
        if (acc > OUT_MAX) acc = OUT_MAX;
10000496:	63a1                	lui	t2,0x8
        int64_t acc = (int64_t)(int32_t)(c[0] * x)
10000498:	429c                	lw	a5,0(a3)
                    + (int32_t)(c[1] * s->x1) + (int32_t)(c[2] * s->x2)
1000049a:	42c8                	lw	a0,4(a3)
1000049c:	4180                	lw	s0,0(a1)
        int64_t acc = (int64_t)(int32_t)(c[0] * x)
1000049e:	02f607b3          	mul	a5,a2,a5
                    + (int32_t)(c[3] * s->y1) + (int32_t)(c[4] * s->y2);
100004a2:	0085a303          	lw	t1,8(a1)
                    + (int32_t)(c[1] * s->x1) + (int32_t)(c[2] * s->x2)
100004a6:	02a40533          	mul	a0,s0,a0
        int64_t acc = (int64_t)(int32_t)(c[0] * x)
100004aa:	41f7d493          	srai	s1,a5,0x1f
                    + (int32_t)(c[1] * s->x1) + (int32_t)(c[2] * s->x2)
100004ae:	41f55713          	srai	a4,a0,0x1f
100004b2:	953e                	add	a0,a0,a5
100004b4:	00f537b3          	sltu	a5,a0,a5
100004b8:	94ba                	add	s1,s1,a4
100004ba:	00978733          	add	a4,a5,s1
100004be:	469c                	lw	a5,8(a3)
100004c0:	41c4                	lw	s1,4(a1)
100004c2:	029787b3          	mul	a5,a5,s1
100004c6:	41f7d493          	srai	s1,a5,0x1f
100004ca:	97aa                	add	a5,a5,a0
100004cc:	9726                	add	a4,a4,s1
100004ce:	00a7b533          	sltu	a0,a5,a0
100004d2:	953a                	add	a0,a0,a4
                    + (int32_t)(c[3] * s->y1) + (int32_t)(c[4] * s->y2);
100004d4:	46d8                	lw	a4,12(a3)
100004d6:	02e30733          	mul	a4,t1,a4
100004da:	41f75493          	srai	s1,a4,0x1f
100004de:	973e                	add	a4,a4,a5
100004e0:	00f737b3          	sltu	a5,a4,a5
100004e4:	9526                	add	a0,a0,s1
100004e6:	00a784b3          	add	s1,a5,a0
100004ea:	4a9c                	lw	a5,16(a3)
100004ec:	45c8                	lw	a0,12(a1)
        s->x2 = s->x1;
        s->x1 = x;
100004ee:	c190                	sw	a2,0(a1)
        s->x2 = s->x1;
100004f0:	c1c0                	sw	s0,4(a1)
                    + (int32_t)(c[3] * s->y1) + (int32_t)(c[4] * s->y2);
100004f2:	02a787b3          	mul	a5,a5,a0
        s->y2 = s->y1;
100004f6:	0065a623          	sw	t1,12(a1)
                    + (int32_t)(c[3] * s->y1) + (int32_t)(c[4] * s->y2);
100004fa:	41f7d513          	srai	a0,a5,0x1f
        int64_t acc = (int64_t)(int32_t)(c[0] * x)
100004fe:	97ba                	add	a5,a5,a4
10000500:	94aa                	add	s1,s1,a0
10000502:	00e7b733          	sltu	a4,a5,a4
10000506:	9726                	add	a4,a4,s1
        acc >>= 14;
10000508:	01271613          	slli	a2,a4,0x12
1000050c:	00e7d513          	srli	a0,a5,0xe
10000510:	8739                	srai	a4,a4,0xe
10000512:	8d51                	or	a0,a0,a2
        if (acc > OUT_MAX) acc = OUT_MAX;
10000514:	e711                	bnez	a4,10000520 <biquad+0x96>
10000516:	67a1                	lui	a5,0x8
10000518:	00f56463          	bltu	a0,a5,10000520 <biquad+0x96>
1000051c:	fff38513          	addi	a0,t2,-1 # 7fff <remote.c.a33dd327+0x25>
        s->y1 = (int32_t)acc;
10000520:	c588                	sw	a0,8(a1)
    for (uint32_t i = 0; i < NSTAGE; i++, c += 5, s++) {
10000522:	06d1                	addi	a3,a3,20
        s->y1 = (int32_t)acc;
10000524:	862a                	mv	a2,a0
    for (uint32_t i = 0; i < NSTAGE; i++, c += 5, s++) {
10000526:	05c1                	addi	a1,a1,16
10000528:	f65698e3          	bne	a3,t0,10000498 <biquad+0xe>
        x = (int32_t)acc;
    }
    return x;
}
1000052c:	4412                	lw	s0,4(sp)
1000052e:	4482                	lw	s1,0(sp)
10000530:	0121                	addi	sp,sp,8
10000532:	8082                	ret

10000534 <at10_threshold_reg>:
{
    static const uint32_t filt[6] = { SENS_L1, SENS_L2, SENS_L3, SENS_L4, SENS_L5, SENS_L6 };
    static const uint32_t x100[6] = USER_SENS_TABLE;
    uint32_t lv = 2, reg;
    for (uint32_t i = 0; i < 6U; i++)
        if (filt[i] == sens) { lv = i; break; }
10000534:	6751                	lui	a4,0x14
10000536:	88070713          	addi	a4,a4,-1920 # 13880 <driver_sys.c.b0aacb6c+0x9a9>
    for (uint32_t i = 0; i < 6U; i++)
1000053a:	4781                	li	a5,0
        if (filt[i] == sens) { lv = i; break; }
1000053c:	04e50163          	beq	a0,a4,1000057e <at10_threshold_reg+0x4a>
10000540:	673d                	lui	a4,0xf
10000542:	a6070713          	addi	a4,a4,-1440 # ea60 <driver_clkcal.c.cf8549b1+0x18aa>
    for (uint32_t i = 0; i < 6U; i++)
10000546:	4785                	li	a5,1
        if (filt[i] == sens) { lv = i; break; }
10000548:	02e50b63          	beq	a0,a4,1000057e <at10_threshold_reg+0x4a>
1000054c:	6725                	lui	a4,0x9
1000054e:	8b870713          	addi	a4,a4,-1864 # 88b8 <group.c.b4e4c2f4+0xfa>
    for (uint32_t i = 0; i < 6U; i++)
10000552:	4789                	li	a5,2
        if (filt[i] == sens) { lv = i; break; }
10000554:	02e50563          	beq	a0,a4,1000057e <at10_threshold_reg+0x4a>
10000558:	671d                	lui	a4,0x7
1000055a:	53070713          	addi	a4,a4,1328 # 7530 <settings.c.c40151c8+0x3f>
    for (uint32_t i = 0; i < 6U; i++)
1000055e:	478d                	li	a5,3
        if (filt[i] == sens) { lv = i; break; }
10000560:	00e50f63          	beq	a0,a4,1000057e <at10_threshold_reg+0x4a>
10000564:	6719                	lui	a4,0x6
10000566:	1a870713          	addi	a4,a4,424 # 61a8 <__RAM_SIZE+0x21a8>
    for (uint32_t i = 0; i < 6U; i++)
1000056a:	4791                	li	a5,4
        if (filt[i] == sens) { lv = i; break; }
1000056c:	00e50963          	beq	a0,a4,1000057e <at10_threshold_reg+0x4a>
10000570:	6715                	lui	a4,0x5
10000572:	e2070713          	addi	a4,a4,-480 # 4e20 <__RAM_SIZE+0xe20>
    uint32_t lv = 2, reg;
10000576:	4789                	li	a5,2
        if (filt[i] == sens) { lv = i; break; }
10000578:	00e51363          	bne	a0,a4,1000057e <at10_threshold_reg+0x4a>
1000057c:	4795                	li	a5,5
    reg = (x100[lv] + 50U) / 100U;
1000057e:	10006737          	lui	a4,0x10006
10000582:	14c70713          	addi	a4,a4,332 # 1000614c <hold.8>
10000586:	078a                	slli	a5,a5,0x2
10000588:	97ba                	add	a5,a5,a4
1000058a:	4bdc                	lw	a5,20(a5)
    if (reg < 1U) reg = 1U;
1000058c:	06300713          	li	a4,99
10000590:	4505                	li	a0,1
    reg = (x100[lv] + 50U) / 100U;
10000592:	03278793          	addi	a5,a5,50 # 8032 <remote.c.a33dd327+0x58>
    if (reg < 1U) reg = 1U;
10000596:	00f77663          	bgeu	a4,a5,100005a2 <at10_threshold_reg+0x6e>
    reg = (x100[lv] + 50U) / 100U;
1000059a:	06400513          	li	a0,100
1000059e:	02a7d533          	divu	a0,a5,a0
    return reg > 1023U ? 1023U : reg;
100005a2:	3ff00793          	li	a5,1023
100005a6:	00a7f363          	bgeu	a5,a0,100005ac <at10_threshold_reg+0x78>
100005aa:	853e                	mv	a0,a5
}
100005ac:	8082                	ret

100005ae <push>:
    buf[idx] = v;
100005ae:	200027b7          	lui	a5,0x20002
100005b2:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
100005b6:	3207c703          	lbu	a4,800(a5)
100005ba:	00271693          	slli	a3,a4,0x2
    idx = (uint8_t)((idx + 1U) & 3U);
100005be:	0705                	addi	a4,a4,1
    buf[idx] = v;
100005c0:	96be                	add	a3,a3,a5
    idx = (uint8_t)((idx + 1U) & 3U);
100005c2:	8b0d                	andi	a4,a4,3
100005c4:	32e78023          	sb	a4,800(a5)
    buf[idx] = v;
100005c8:	32a6a223          	sw	a0,804(a3)
    return (buf[0] + buf[1] + buf[2] + buf[3]) >> 2;
100005cc:	30078793          	addi	a5,a5,768
100005d0:	5798                	lw	a4,40(a5)
100005d2:	53c8                	lw	a0,36(a5)
100005d4:	953a                	add	a0,a0,a4
100005d6:	57d8                	lw	a4,44(a5)
100005d8:	5b9c                	lw	a5,48(a5)
100005da:	953a                	add	a0,a0,a4
100005dc:	953e                	add	a0,a0,a5
}
100005de:	8109                	srli	a0,a0,0x2
100005e0:	8082                	ret

100005e2 <clkcal_delayms>:
{
    unsigned int ts, td, tl;
    tl = d*32;  // Convert ms to RTC ticks (32us units)
    if(tl < 2) tl = 2;
    
    ts = SYS_CTRL->AON_RTC;
100005e2:	400007b7          	lui	a5,0x40000
100005e6:	0b07a703          	lw	a4,176(a5) # 400000b0 <__StackTop+0x1fffc0b0>
    tl = d*32;  // Convert ms to RTC ticks (32us units)
100005ea:	0516                	slli	a0,a0,0x5
    td = ts + tl;
100005ec:	953a                	add	a0,a0,a4
    
    while(1) 
    {
        tl = SYS_CTRL->AON_RTC;
100005ee:	0b07a703          	lw	a4,176(a5)
        if(tl >= td) break;
100005f2:	fea76ee3          	bltu	a4,a0,100005ee <clkcal_delayms+0xc>
    }
}
100005f6:	8082                	ret

100005f8 <gpadc_WaitWorkDone>:
//    log_printf("  INFO AONBG readback: %d\n", t);
}
#define CUR_TIME_TICK_US()       (REG_RD(0x42000104))
void gpadc_WaitWorkDone(void)
{
    volatile uint32_t cur_tick = CUR_TIME_TICK_US();
100005f8:	420007b7          	lui	a5,0x42000
100005fc:	10478793          	addi	a5,a5,260 # 42000104 <__StackTop+0x21ffc104>
10000600:	4398                	lw	a4,0(a5)
{
10000602:	1171                	addi	sp,sp,-4
}

FlagStatus gpadc_get_status(uint8_t ADC_FLAG)
{
  FlagStatus bitstatus = RESET;
  if ((uint8_t)(GPADC_DIG->GPADC_INT_CTRL & ADC_FLAG) != (uint8_t)RESET)
10000604:	400406b7          	lui	a3,0x40040
    volatile uint32_t cur_tick = CUR_TIME_TICK_US();
10000608:	c03a                	sw	a4,0(sp)
  if ((uint8_t)(GPADC_DIG->GPADC_INT_CTRL & ADC_FLAG) != (uint8_t)RESET)
1000060a:	06068693          	addi	a3,a3,96 # 40040060 <__StackTop+0x2003c060>
    while(gpadc_get_status(GPADC_FLAG_SAMP) == 0 && CUR_TIME_TICK_US() - cur_tick < 2000);
1000060e:	7cf00613          	li	a2,1999
  if ((uint8_t)(GPADC_DIG->GPADC_INT_CTRL & ADC_FLAG) != (uint8_t)RESET)
10000612:	4698                	lw	a4,8(a3)
10000614:	8b09                	andi	a4,a4,2
10000616:	e711                	bnez	a4,10000622 <gpadc_WaitWorkDone+0x2a>
    while(gpadc_get_status(GPADC_FLAG_SAMP) == 0 && CUR_TIME_TICK_US() - cur_tick < 2000);
10000618:	4398                	lw	a4,0(a5)
1000061a:	4582                	lw	a1,0(sp)
1000061c:	8f0d                	sub	a4,a4,a1
1000061e:	fee67ae3          	bgeu	a2,a4,10000612 <gpadc_WaitWorkDone+0x1a>
}
10000622:	0111                	addi	sp,sp,4
10000624:	8082                	ret

10000626 <gpadc_InternalSearchBATVoltageOffset>:
}

static int16_t gpadc_InternalSearchBATVoltageOffset(uint16_t vbat)
{
    int16_t offset;
    if(vbat < 1900){
10000626:	76b00793          	li	a5,1899
1000062a:	04a7f863          	bgeu	a5,a0,1000067a <gpadc_InternalSearchBATVoltageOffset+0x54>
        offset = gpadc_batvoltoffset[0];
    }
    else if(vbat > 3250){
1000062e:	6705                	lui	a4,0x1
10000630:	cb270713          	addi	a4,a4,-846 # cb2 <__STACK_SIZE+0x8b2>
        offset = gpadc_batvoltoffset[14];
10000634:	57f5                	li	a5,-3
    else if(vbat > 3250){
10000636:	02a76963          	bltu	a4,a0,10000668 <gpadc_InternalSearchBATVoltageOffset+0x42>
    }
    else{
        int i = (vbat-1900)/100;
1000063a:	06400793          	li	a5,100
1000063e:	02f547b3          	div	a5,a0,a5
        if((abs(gpadc_batvoltoffset[i+1] - gpadc_batvoltoffset[i])) < 5){
10000642:	10006737          	lui	a4,0x10006
10000646:	14c70713          	addi	a4,a4,332 # 1000614c <hold.8>
1000064a:	4621                	li	a2,8
1000064c:	973e                	add	a4,a4,a5
1000064e:	01a70783          	lb	a5,26(a4)
10000652:	01970703          	lb	a4,25(a4)
10000656:	40e786b3          	sub	a3,a5,a4
1000065a:	0691                	addi	a3,a3,4
1000065c:	00d66a63          	bltu	a2,a3,10000670 <gpadc_InternalSearchBATVoltageOffset+0x4a>
            offset = (gpadc_batvoltoffset[i] + gpadc_batvoltoffset[i+1]) / 2;
10000660:	97ba                	add	a5,a5,a4
10000662:	4709                	li	a4,2
10000664:	02e7c7b3          	div	a5,a5,a4
        }
        else{
            offset = gpadc_batvoltoffset[i] + ((vbat-1900) >> 3);
        }
    }
    vbat = vbat + offset;
10000668:	953e                	add	a0,a0,a5
    return vbat;
}
1000066a:	0542                	slli	a0,a0,0x10
1000066c:	8541                	srai	a0,a0,0x10
1000066e:	8082                	ret
        int i = (vbat-1900)/100;
10000670:	89450793          	addi	a5,a0,-1900
            offset = gpadc_batvoltoffset[i] + ((vbat-1900) >> 3);
10000674:	878d                	srai	a5,a5,0x3
10000676:	97ba                	add	a5,a5,a4
10000678:	bfc5                	j	10000668 <gpadc_InternalSearchBATVoltageOffset+0x42>
        offset = gpadc_batvoltoffset[0];
1000067a:	57dd                	li	a5,-9
1000067c:	b7f5                	j	10000668 <gpadc_InternalSearchBATVoltageOffset+0x42>

1000067e <gpio_set_output>:
void gpio_set_func(ENUM_GPIO_PIN pin, uint8_t func_code)
{
    if(!VALID_PIN(pin)) return;

    /* Direct register access with boundary check */
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
1000067e:	40010737          	lui	a4,0x40010
 */
void gpio_set_output(uint32_t gpio_bits,uint8_t state)
{
    /* Set GPIO mode to floating input (base configuration) */
	uint32_t cfg_val =  GPIO_MODE_IN_FLOATING;
    for (int pin = 0; pin < GPIO_MAX; pin++)
10000682:	4781                	li	a5,0
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10000684:	20070713          	addi	a4,a4,512 # 40010200 <__StackTop+0x2000c200>
    for (int pin = 0; pin < GPIO_MAX; pin++)
10000688:	4661                	li	a2,24
    {
		if(gpio_bits & PIN_TO_MASK(pin))
1000068a:	00f556b3          	srl	a3,a0,a5
1000068e:	8a85                	andi	a3,a3,1
10000690:	c689                	beqz	a3,1000069a <gpio_set_output+0x1c>
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10000692:	00e786b3          	add	a3,a5,a4
10000696:	00068023          	sb	zero,0(a3)
    for (int pin = 0; pin < GPIO_MAX; pin++)
1000069a:	0785                	addi	a5,a5,1
1000069c:	fec797e3          	bne	a5,a2,1000068a <gpio_set_output+0xc>

        gpio_set_func(pin, cfg_val);
    }

    /* Update output registers */
    GPIO_INOUT->GPIO_OE |= gpio_bits;
100006a0:	400107b7          	lui	a5,0x40010
100006a4:	5b98                	lw	a4,48(a5)
100006a6:	8f49                	or	a4,a4,a0
100006a8:	db98                	sw	a4,48(a5)
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | gpio_bits) : (GPIO_INOUT->GPIO_O & ~gpio_bits);
100006aa:	43b8                	lw	a4,64(a5)
100006ac:	c581                	beqz	a1,100006b4 <gpio_set_output+0x36>
100006ae:	8d59                	or	a0,a0,a4
100006b0:	c3a8                	sw	a0,64(a5)
}
100006b2:	8082                	ret
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | gpio_bits) : (GPIO_INOUT->GPIO_O & ~gpio_bits);
100006b4:	fff54513          	not	a0,a0
100006b8:	8d79                	and	a0,a0,a4
100006ba:	bfdd                	j	100006b0 <gpio_set_output+0x32>

100006bc <scl_output_low>:
static uint32_t      s_sda_mask;

/* -------- SCL 저수준 제어 (외부 풀업 없음) -------- */
static inline void scl_output_low(void)
{
    gpio_set_output(s_scl_mask,GPIO_LOW);
100006bc:	200027b7          	lui	a5,0x20002
100006c0:	0647a503          	lw	a0,100(a5) # 20002064 <s_scl_mask>
100006c4:	4581                	li	a1,0
100006c6:	bf65                	j	1000067e <gpio_set_output>

100006c8 <sda_output_low>:
}

/* -------- SDA 저수준 제어 (외부 풀업 없음) -------- */
static inline void sda_output_low(void)
{
	gpio_set_output(s_sda_mask,GPIO_LOW);
100006c8:	200027b7          	lui	a5,0x20002
100006cc:	0687a503          	lw	a0,104(a5) # 20002068 <s_sda_mask>
100006d0:	4581                	li	a1,0
100006d2:	b775                	j	1000067e <gpio_set_output>

100006d4 <timer_disable>:
 * @brief Disable timer peripheral
 * @param TIMERx Timer instance (TIMER0-TIMER7)
 */
void timer_disable(ENUM_TIMER TIMERx)
{
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  &= ~ENABLE;
100006d4:	47d1                	li	a5,20
100006d6:	02f50533          	mul	a0,a0,a5
100006da:	410087b7          	lui	a5,0x41008
100006de:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
100006e0:	953e                	add	a0,a0,a5
100006e2:	411c                	lw	a5,0(a0)
100006e4:	9bf9                	andi	a5,a5,-2
100006e6:	c11c                	sw	a5,0(a0)
}
100006e8:	8082                	ret

100006ea <timer_param_init>:
 * 2. Configure clock source and divider
 * 3. Set operation mode and load values
 * 4. Handle PLL clock special case
 */
void timer_param_init(ENUM_TIMER TIMERx,TIMER_InitTypeDef *timer_struct)
{
100006ea:	1151                	addi	sp,sp,-12
100006ec:	c222                	sw	s0,4(sp)
100006ee:	c026                	sw	s1,0(sp)
100006f0:	842e                	mv	s0,a1
100006f2:	84aa                	mv	s1,a0
100006f4:	c406                	sw	ra,8(sp)
	timer_disable(TIMERx);
100006f6:	3ff9                	jal	100006d4 <timer_disable>
	uint16_t clk = *(volatile uint32_t*)(SYS_CTRL_BASE + 0x30) ;
100006f8:	400006b7          	lui	a3,0x40000
100006fc:	5a98                	lw	a4,48(a3)
	clk &= ~(0x3 << (TIMERx * 2));
100006fe:	00149613          	slli	a2,s1,0x1
10000702:	478d                	li	a5,3
10000704:	00c797b3          	sll	a5,a5,a2
10000708:	fff7c793          	not	a5,a5
1000070c:	8ff9                	and	a5,a5,a4
	clk |= (timer_struct->timer_clk << (TIMERx * 2));
1000070e:	00845703          	lhu	a4,8(s0)
10000712:	00c71733          	sll	a4,a4,a2
10000716:	8fd9                	or	a5,a5,a4
10000718:	07c2                	slli	a5,a5,0x10
1000071a:	83c1                	srli	a5,a5,0x10
	*(volatile uint16_t*)(SYS_CTRL_BASE + 0x30) = clk;
1000071c:	02f69823          	sh	a5,48(a3) # 40000030 <__StackTop+0x1fffc030>

	if(timer_struct->timer_clk == TIMER_CLK_SEL_PLL48M)
10000720:	00845703          	lhu	a4,8(s0)
10000724:	4789                	li	a5,2
10000726:	00f71a63          	bne	a4,a5,1000073a <timer_param_init+0x50>
	{
		*(volatile uint8_t*)(0x42002000) |= 2;
1000072a:	42002737          	lui	a4,0x42002
1000072e:	00074783          	lbu	a5,0(a4) # 42002000 <__StackTop+0x21ffe000>
10000732:	0027e793          	ori	a5,a5,2
10000736:	00f70023          	sb	a5,0(a4)
	}

	uint32_t divide = *(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) ;
1000073a:	40000637          	lui	a2,0x40000
1000073e:	5a58                	lw	a4,52(a2)
	divide &= ~(0xf << (TIMERx * 4));
10000740:	00249693          	slli	a3,s1,0x2
10000744:	47bd                	li	a5,15
10000746:	00d797b3          	sll	a5,a5,a3
1000074a:	fff7c793          	not	a5,a5
1000074e:	8ff9                	and	a5,a5,a4
	divide |= (timer_struct->timer_clk_divide << (TIMERx * 4));
10000750:	4458                	lw	a4,12(s0)
10000752:	00d71733          	sll	a4,a4,a3
10000756:	8fd9                	or	a5,a5,a4
	*(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) = divide;

	uint32_t tmpreg;
	tmpreg = timer_struct->timer_pwm_en | timer_struct->timer_pwm0n100_en | timer_struct->timer_mode;
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx)* 0x14) &= 0x05;
10000758:	4751                	li	a4,20
1000075a:	02e48733          	mul	a4,s1,a4
	*(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) = divide;
1000075e:	da5c                	sw	a5,52(a2)
	tmpreg = timer_struct->timer_pwm_en | timer_struct->timer_pwm0n100_en | timer_struct->timer_mode;
10000760:	00044583          	lbu	a1,0(s0)
10000764:	00144603          	lbu	a2,1(s0)
10000768:	00244783          	lbu	a5,2(s0)
1000076c:	8e4d                	or	a2,a2,a1
1000076e:	8e5d                	or	a2,a2,a5
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx)* 0x14) &= 0x05;
10000770:	410087b7          	lui	a5,0x41008
10000774:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
10000776:	97ba                	add	a5,a5,a4
10000778:	4388                	lw	a0,0(a5)
1000077a:	8915                	andi	a0,a0,5
1000077c:	c388                	sw	a0,0(a5)
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx)* 0x14) |= tmpreg;
1000077e:	4388                	lw	a0,0(a5)
10000780:	8e49                	or	a2,a2,a0
10000782:	c390                	sw	a2,0(a5)
	*(volatile uint16_t*)(TIMER_BASE + 0x00 + (TIMERx)* 0x14) = timer_struct->timer_loadcount;
10000784:	410087b7          	lui	a5,0x41008
10000788:	973e                	add	a4,a4,a5
1000078a:	00445783          	lhu	a5,4(s0)
1000078e:	00f71023          	sh	a5,0(a4)
	if(timer_struct->timer_pwm_en == TIMER_PWM_ENABLE)
10000792:	47a1                	li	a5,8
10000794:	00f59b63          	bne	a1,a5,100007aa <timer_param_init+0xc0>
	*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (TIMERx) * 0x4) = timer_struct->timer_loadcount2;
10000798:	410087b7          	lui	a5,0x41008
1000079c:	0b078793          	addi	a5,a5,176 # 410080b0 <__StackTop+0x210040b0>
100007a0:	96be                	add	a3,a3,a5
100007a2:	00645783          	lhu	a5,6(s0)
100007a6:	00f69023          	sh	a5,0(a3)
}
100007aa:	40a2                	lw	ra,8(sp)
100007ac:	4412                	lw	s0,4(sp)
100007ae:	4482                	lw	s1,0(sp)
100007b0:	0131                	addi	sp,sp,12
100007b2:	8082                	ret

100007b4 <pwm_duty_set>:
 * 
 * @note Maintains total period while updating active/inactive phases
 */
void pwm_duty_set(ENUM_PWM pwm_ch,uint16_t duty_cnt)
{
	uint16_t pwm_cycle = (*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) )+(*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4))+2;
100007b4:	4651                	li	a2,20
100007b6:	02c50633          	mul	a2,a0,a2
100007ba:	104027b7          	lui	a5,0x10402
100007be:	02c78793          	addi	a5,a5,44 # 1040202c <__etext+0x3fb434>
100007c2:	953e                	add	a0,a0,a5
100007c4:	41008337          	lui	t1,0x41008
100007c8:	00251693          	slli	a3,a0,0x2
100007cc:	9332                	add	t1,t1,a2
100007ce:	00035703          	lhu	a4,0(t1) # 41008000 <__StackTop+0x21004000>
100007d2:	0006d783          	lhu	a5,0(a3)
100007d6:	973e                	add	a4,a4,a5
	uint32_t tmpreg = *(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_ch)* 0x14);
100007d8:	410087b7          	lui	a5,0x41008
100007dc:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
100007de:	963e                	add	a2,a2,a5
100007e0:	4208                	lw	a0,0(a2)
	uint16_t pwm_cycle = (*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) )+(*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4))+2;
100007e2:	0742                	slli	a4,a4,0x10
100007e4:	8341                	srli	a4,a4,0x10
	
	uint16_t pwm_high_ouput_count = 0;
	uint16_t pwm_low_ouput_count = 0;
	if((duty_cnt == 0)||(duty_cnt == pwm_cycle))
100007e6:	e999                	bnez	a1,100007fc <pwm_duty_set+0x48>
	{
		tmpreg |= TIMER_PWM0N100_ENABLE;
		
		pwm_high_ouput_count = (duty_cnt)?(pwm_cycle -2):0;
		pwm_low_ouput_count =  (duty_cnt)?0:(pwm_cycle -2);
100007e8:	85ba                	mv	a1,a4
		tmpreg |= TIMER_PWM0N100_ENABLE;
100007ea:	01056513          	ori	a0,a0,16
		pwm_low_ouput_count =  (duty_cnt)?0:(pwm_cycle -2);
100007ee:	4701                	li	a4,0
	{
		tmpreg &= ~TIMER_PWM0N100_ENABLE;
		pwm_high_ouput_count = duty_cnt -1;
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
	}
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_ch)* 0x14) = tmpreg;
100007f0:	c208                	sw	a0,0(a2)
	*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) = pwm_low_ouput_count;
100007f2:	00b31023          	sh	a1,0(t1)
	*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4) = pwm_high_ouput_count;
100007f6:	00e69023          	sh	a4,0(a3)
}
100007fa:	8082                	ret
	uint16_t pwm_cycle = (*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) )+(*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4))+2;
100007fc:	00270793          	addi	a5,a4,2
10000800:	07c2                	slli	a5,a5,0x10
10000802:	83c1                	srli	a5,a5,0x10
	if((duty_cnt == 0)||(duty_cnt == pwm_cycle))
10000804:	00b79663          	bne	a5,a1,10000810 <pwm_duty_set+0x5c>
		tmpreg |= TIMER_PWM0N100_ENABLE;
10000808:	01056513          	ori	a0,a0,16
		pwm_low_ouput_count =  (duty_cnt)?0:(pwm_cycle -2);
1000080c:	4581                	li	a1,0
1000080e:	b7cd                	j	100007f0 <pwm_duty_set+0x3c>
		pwm_high_ouput_count = duty_cnt -1;
10000810:	fff58713          	addi	a4,a1,-1
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
10000814:	40b785b3          	sub	a1,a5,a1
10000818:	15fd                	addi	a1,a1,-1
		pwm_high_ouput_count = duty_cnt -1;
1000081a:	0742                	slli	a4,a4,0x10
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
1000081c:	05c2                	slli	a1,a1,0x10
		tmpreg &= ~TIMER_PWM0N100_ENABLE;
1000081e:	993d                	andi	a0,a0,-17
		pwm_high_ouput_count = duty_cnt -1;
10000820:	8341                	srli	a4,a4,0x10
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
10000822:	81c1                	srli	a1,a1,0x10
10000824:	b7f1                	j	100007f0 <pwm_duty_set+0x3c>

10000826 <duty_now>:
    fading = 0;
10000826:	200027b7          	lui	a5,0x20002
1000082a:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
1000082e:	38078ca3          	sb	zero,921(a5)
    cur_duty = tgt_duty = d;
10000832:	38a7ae23          	sw	a0,924(a5)
10000836:	3aa7a023          	sw	a0,928(a5)
    log_printf("dev_light_init\n");
}

void dev_light_set(uint32_t duty)
{
    if (duty > LIGHT_FULL) duty = LIGHT_FULL;
1000083a:	6785                	lui	a5,0x1
1000083c:	bb878793          	addi	a5,a5,-1096 # bb8 <__STACK_SIZE+0x7b8>
{
10000840:	85aa                	mv	a1,a0
10000842:	00a7f363          	bgeu	a5,a0,10000848 <duty_now+0x22>
10000846:	85be                	mv	a1,a5
    pwm_duty_set(light_pwm.pwm_CH, (uint16_t)duty);
10000848:	05c2                	slli	a1,a1,0x10
1000084a:	81c1                	srli	a1,a1,0x10
1000084c:	4511                	li	a0,4
1000084e:	b79d                	j	100007b4 <pwm_duty_set>

10000850 <duty_to>:
    if (!(cfg.flags & FL_FADE) || d == cur_duty) {
10000850:	200027b7          	lui	a5,0x20002
10000854:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
10000858:	0117c703          	lbu	a4,17(a5)
1000085c:	04077713          	andi	a4,a4,64
10000860:	c709                	beqz	a4,1000086a <duty_to+0x1a>
10000862:	3a07a703          	lw	a4,928(a5)
10000866:	00a71363          	bne	a4,a0,1000086c <duty_to+0x1c>
        duty_now(d);
1000086a:	bf75                	j	10000826 <duty_now>
    if (!fading) {
1000086c:	3997c703          	lbu	a4,921(a5)
    tgt_duty = d;
10000870:	38a7ae23          	sw	a0,924(a5)
    if (!fading) {
10000874:	eb19                	bnez	a4,1000088a <duty_to+0x3a>
        fading = 1;
10000876:	4705                	li	a4,1
10000878:	38e78ca3          	sb	a4,921(a5)
        fade_t = NOW() - FADE_TICK_US;
1000087c:	4798                	lw	a4,8(a5)
1000087e:	76f9                	lui	a3,0xffffe
10000880:	8f068693          	addi	a3,a3,-1808 # ffffd8f0 <__StackTop+0xdfff98f0>
10000884:	9736                	add	a4,a4,a3
10000886:	3ae7a223          	sw	a4,932(a5)
}
1000088a:	8082                	ret

1000088c <go_manual>:
    duty_to(lit_duty(cfg.manual_pct));
1000088c:	200027b7          	lui	a5,0x20002
10000890:	cf77c783          	lbu	a5,-777(a5) # 20001cf7 <cfg+0x13>
{
10000894:	1171                	addi	sp,sp,-4
10000896:	c006                	sw	ra,0(sp)
10000898:	4501                	li	a0,0
static uint32_t lit_duty(uint8_t pct) { return pct ? (uint32_t)pct * (LIGHT_FULL / 100U) - 1U : 0U; }
1000089a:	c791                	beqz	a5,100008a6 <go_manual+0x1a>
1000089c:	4779                	li	a4,30
1000089e:	02e787b3          	mul	a5,a5,a4
100008a2:	fff78513          	addi	a0,a5,-1
    duty_to(lit_duty(cfg.manual_pct));
100008a6:	376d                	jal	10000850 <duty_to>
}
100008a8:	4082                	lw	ra,0(sp)
    set_state(LAMP_MANUAL);
100008aa:	4505                	li	a0,1
}
100008ac:	0111                	addi	sp,sp,4
    set_state(LAMP_MANUAL);
100008ae:	807ff06f          	j	100000b4 <set_state>

100008b2 <go_on>:
    duty_to(lit_duty(cfg.on_pct));
100008b2:	200027b7          	lui	a5,0x20002
100008b6:	ce67c783          	lbu	a5,-794(a5) # 20001ce6 <cfg+0x2>
{
100008ba:	1171                	addi	sp,sp,-4
100008bc:	c006                	sw	ra,0(sp)
100008be:	4501                	li	a0,0
static uint32_t lit_duty(uint8_t pct) { return pct ? (uint32_t)pct * (LIGHT_FULL / 100U) - 1U : 0U; }
100008c0:	c791                	beqz	a5,100008cc <go_on+0x1a>
100008c2:	4779                	li	a4,30
100008c4:	02e787b3          	mul	a5,a5,a4
100008c8:	fff78513          	addi	a0,a5,-1
    duty_to(lit_duty(cfg.on_pct));
100008cc:	3751                	jal	10000850 <duty_to>
}
100008ce:	4082                	lw	ra,0(sp)
    set_state(LAMP_ON);
100008d0:	4509                	li	a0,2
}
100008d2:	0111                	addi	sp,sp,4
    set_state(LAMP_ON);
100008d4:	fe0ff06f          	j	100000b4 <set_state>

100008d8 <go_off>:
{
100008d8:	1171                	addi	sp,sp,-4
    duty_to(0);
100008da:	4501                	li	a0,0
{
100008dc:	c006                	sw	ra,0(sp)
    duty_to(0);
100008de:	3f8d                	jal	10000850 <duty_to>
    set_state(LAMP_OFF);
100008e0:	4501                	li	a0,0
100008e2:	fd2ff0ef          	jal	100000b4 <set_state>
    blank = 1;
100008e6:	200027b7          	lui	a5,0x20002
100008ea:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
100008ee:	4705                	li	a4,1
100008f0:	02e78223          	sb	a4,36(a5)
    blank_t0 = NOW();
100008f4:	4798                	lw	a4,8(a5)
}
100008f6:	4082                	lw	ra,0(sp)
    blank_t0 = NOW();
100008f8:	3ae7a423          	sw	a4,936(a5)
}
100008fc:	0111                	addi	sp,sp,4
100008fe:	8082                	ret

10000900 <go_standby_after_motion>:
{
10000900:	1161                	addi	sp,sp,-8
10000902:	c022                	sw	s0,0(sp)
static uint32_t standby_duty(void)    { return (uint32_t)cfg.standby_pct * (LIGHT_FULL / 100U); }
10000904:	20002437          	lui	s0,0x20002
{
10000908:	c206                	sw	ra,4(sp)
static uint32_t standby_duty(void)    { return (uint32_t)cfg.standby_pct * (LIGHT_FULL / 100U); }
1000090a:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
1000090e:	01344503          	lbu	a0,19(s0)
{
    timer_disable(TIMER1);
    pause_req = 1;
}

void dev_radar_floor_speed(uint32_t n) { floor_hold = n; }
10000912:	02000713          	li	a4,32
10000916:	200007b7          	lui	a5,0x20000
1000091a:	0ce7a023          	sw	a4,192(a5) # 200000c0 <floor_hold>
    duty_to(standby_duty());
1000091e:	47f9                	li	a5,30
10000920:	02f50533          	mul	a0,a0,a5
10000924:	3735                	jal	10000850 <duty_to>
    set_state(LAMP_STANDBY);
10000926:	450d                	li	a0,3
10000928:	f8cff0ef          	jal	100000b4 <set_state>
    blank = 1;
1000092c:	4785                	li	a5,1
1000092e:	02f40223          	sb	a5,36(s0)
    blank_t0 = NOW();
10000932:	441c                	lw	a5,8(s0)
}
10000934:	4092                	lw	ra,4(sp)
    blank_t0 = NOW();
10000936:	3af42423          	sw	a5,936(s0)
}
1000093a:	4402                	lw	s0,0(sp)
1000093c:	0121                	addi	sp,sp,8
1000093e:	8082                	ret

10000940 <lamp_restore>:
    if (cfg.mode == MODE_MANUAL) {
10000940:	200027b7          	lui	a5,0x20002
10000944:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
10000948:	0107c683          	lbu	a3,16(a5)
1000094c:	e291                	bnez	a3,10000950 <lamp_restore+0x10>
        go_manual();
1000094e:	bf3d                	j	1000088c <go_manual>
    } else if (cfg.mode == MODE_OFF) {
10000950:	4709                	li	a4,2
10000952:	00e69363          	bne	a3,a4,10000958 <lamp_restore+0x18>
        go_off();
10000956:	b749                	j	100008d8 <go_off>
{
10000958:	1161                	addi	sp,sp,-8
1000095a:	c022                	sw	s0,0(sp)
1000095c:	c206                	sw	ra,4(sp)
1000095e:	842a                	mv	s0,a0
    } else if (prev == LAMP_ON) {
10000960:	00e51663          	bne	a0,a4,1000096c <lamp_restore+0x2c>
}
10000964:	4402                	lw	s0,0(sp)
10000966:	4092                	lw	ra,4(sp)
10000968:	0121                	addi	sp,sp,8
        go_on();                                    /* 감지 점등 유지 (유지시간 다시 시작) */
1000096a:	b7a1                	j	100008b2 <go_on>
    } else if (prev == LAMP_STANDBY) {
1000096c:	470d                	li	a4,3
1000096e:	00e51e63          	bne	a0,a4,1000098a <lamp_restore+0x4a>
static uint32_t standby_duty(void)    { return (uint32_t)cfg.standby_pct * (LIGHT_FULL / 100U); }
10000972:	0137c503          	lbu	a0,19(a5)
        duty_to(standby_duty());
10000976:	47f9                	li	a5,30
10000978:	02f50533          	mul	a0,a0,a5
1000097c:	3dd1                	jal	10000850 <duty_to>
        set_state(LAMP_STANDBY);
1000097e:	8522                	mv	a0,s0
}
10000980:	4402                	lw	s0,0(sp)
10000982:	4092                	lw	ra,4(sp)
10000984:	0121                	addi	sp,sp,8
        set_state(LAMP_OFF);
10000986:	f2eff06f          	j	100000b4 <set_state>
    } else if (prev == LAMP_OFF) {
1000098a:	e501                	bnez	a0,10000992 <lamp_restore+0x52>
        duty_to(0);
1000098c:	35d1                	jal	10000850 <duty_to>
        set_state(LAMP_OFF);
1000098e:	4501                	li	a0,0
10000990:	bfc5                	j	10000980 <lamp_restore+0x40>
}
10000992:	4402                	lw	s0,0(sp)
10000994:	4092                	lw	ra,4(sp)
10000996:	0121                	addi	sp,sp,8
        go_standby_after_motion();                  /* 수동 → 센서 모드 */
10000998:	b7a5                	j	10000900 <go_standby_after_motion>

1000099a <lamp_refresh_brightness>:
    if (state == LAMP_MANUAL)  duty_to(lit_duty(cfg.manual_pct));
1000099a:	200027b7          	lui	a5,0x20002
1000099e:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
100009a2:	4398                	lw	a4,0(a5)
100009a4:	4685                	li	a3,1
100009a6:	00d71c63          	bne	a4,a3,100009be <lamp_refresh_brightness+0x24>
100009aa:	0237c783          	lbu	a5,35(a5)
static uint32_t lit_duty(uint8_t pct) { return pct ? (uint32_t)pct * (LIGHT_FULL / 100U) - 1U : 0U; }
100009ae:	4501                	li	a0,0
100009b0:	c791                	beqz	a5,100009bc <lamp_refresh_brightness+0x22>
100009b2:	4779                	li	a4,30
100009b4:	02e787b3          	mul	a5,a5,a4
100009b8:	fff78513          	addi	a0,a5,-1
    else if (state == LAMP_ON) duty_to(lit_duty(cfg.on_pct));
100009bc:	bd51                	j	10000850 <duty_to>
100009be:	4689                	li	a3,2
100009c0:	00d71563          	bne	a4,a3,100009ca <lamp_refresh_brightness+0x30>
100009c4:	0127c783          	lbu	a5,18(a5)
100009c8:	b7dd                	j	100009ae <lamp_refresh_brightness+0x14>
}
100009ca:	8082                	ret

100009cc <print_string_to_buf>:

#if(LOG_ENABLE)

static void print_string_to_buf(uint8_t* uartSndBuf, uint8_t* uartSndBufUseLen, uint8_t* buf, int len)
{
	for(uint8_t i = 0; i < len; i ++)
100009cc:	4781                	li	a5,0
	{
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
100009ce:	0c700313          	li	t1,199
	for(uint8_t i = 0; i < len; i ++)
100009d2:	00d7c363          	blt	a5,a3,100009d8 <print_string_to_buf+0xc>
		}
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];

		*uartSndBufUseLen = *uartSndBufUseLen+1;
	}
}
100009d6:	8082                	ret
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
100009d8:	0005c703          	lbu	a4,0(a1)
100009dc:	fee36de3          	bltu	t1,a4,100009d6 <print_string_to_buf+0xa>
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
100009e0:	00f602b3          	add	t0,a2,a5
100009e4:	0002c283          	lbu	t0,0(t0)
100009e8:	972a                	add	a4,a4,a0
	for(uint8_t i = 0; i < len; i ++)
100009ea:	0785                	addi	a5,a5,1
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
100009ec:	00570023          	sb	t0,0(a4)
		*uartSndBufUseLen = *uartSndBufUseLen+1;
100009f0:	0005c703          	lbu	a4,0(a1)
	for(uint8_t i = 0; i < len; i ++)
100009f4:	0ff7f793          	zext.b	a5,a5
		*uartSndBufUseLen = *uartSndBufUseLen+1;
100009f8:	0705                	addi	a4,a4,1
100009fa:	00e58023          	sb	a4,0(a1)
	for(uint8_t i = 0; i < len; i ++)
100009fe:	bfd1                	j	100009d2 <print_string_to_buf+0x6>

10000a00 <hal_clock_time_run>:

void hal_clock_time_run(void)
{
	static uint32_t pre_tick = 0;

	uint32_t cur_tick = REG_RD(0x42000104);// (SYS_CTRL->AON_RTC);
10000a00:	420007b7          	lui	a5,0x42000
10000a04:	1047a683          	lw	a3,260(a5) # 42000104 <__StackTop+0x21ffc104>
	
	if(cur_tick >= pre_tick)
10000a08:	200027b7          	lui	a5,0x20002
10000a0c:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
10000a10:	4798                	lw	a4,8(a5)
10000a12:	3ac7a583          	lw	a1,940(a5)
10000a16:	9736                	add	a4,a4,a3
10000a18:	8f0d                	sub	a4,a4,a1
		_u32_tick += (cur_tick - pre_tick);
		pre_tick = cur_tick;
	}
	else
	{
		_u32_tick += ( 0xFFFFFFFF- pre_tick + cur_tick);
10000a1a:	fff70613          	addi	a2,a4,-1
	if(cur_tick >= pre_tick)
10000a1e:	00b6e363          	bltu	a3,a1,10000a24 <hal_clock_time_run+0x24>
		_u32_tick += (cur_tick - pre_tick);
10000a22:	863a                	mv	a2,a4
10000a24:	c790                	sw	a2,8(a5)
		pre_tick = cur_tick;
10000a26:	3ad7a623          	sw	a3,940(a5)
		pre_tick = cur_tick;
	}

}
10000a2a:	8082                	ret

10000a2c <addr_blank.constprop.0>:
        ff += (m[i] == 0xFFU);
10000a2c:	20002537          	lui	a0,0x20002
    uint32_t ff = 0, zero = 0;
10000a30:	4781                	li	a5,0
10000a32:	4601                	li	a2,0
    for (uint32_t i = 0; i < 6U; i++) {
10000a34:	4701                	li	a4,0
        ff += (m[i] == 0xFFU);
10000a36:	fa850513          	addi	a0,a0,-88 # 20001fa8 <lamp_addr>
    for (uint32_t i = 0; i < 6U; i++) {
10000a3a:	4319                	li	t1,6
        ff += (m[i] == 0xFFU);
10000a3c:	00e506b3          	add	a3,a0,a4
10000a40:	0006c683          	lbu	a3,0(a3)
    for (uint32_t i = 0; i < 6U; i++) {
10000a44:	0705                	addi	a4,a4,1
        ff += (m[i] == 0xFFU);
10000a46:	f0168593          	addi	a1,a3,-255
10000a4a:	0015b593          	seqz	a1,a1
        zero += (m[i] == 0x00U);
10000a4e:	0016b693          	seqz	a3,a3
        ff += (m[i] == 0xFFU);
10000a52:	962e                	add	a2,a2,a1
        zero += (m[i] == 0x00U);
10000a54:	97b6                	add	a5,a5,a3
    for (uint32_t i = 0; i < 6U; i++) {
10000a56:	fe6713e3          	bne	a4,t1,10000a3c <addr_blank.constprop.0+0x10>
    return ff == 6U || zero == 6U;
10000a5a:	4505                	li	a0,1
10000a5c:	00e60563          	beq	a2,a4,10000a66 <addr_blank.constprop.0+0x3a>
10000a60:	17e9                	addi	a5,a5,-6
10000a62:	0017b513          	seqz	a0,a5
}
10000a66:	8082                	ret

10000a68 <clkcal_delayus.constprop.0>:
    ts = SYS_CTRL->AON_RTC;
10000a68:	40000737          	lui	a4,0x40000
10000a6c:	0b072783          	lw	a5,176(a4) # 400000b0 <__StackTop+0x1fffc0b0>
    td = ts + tl;
10000a70:	0789                	addi	a5,a5,2
        tl = SYS_CTRL->AON_RTC;
10000a72:	0b072683          	lw	a3,176(a4)
        if(tl >= td) break;
10000a76:	fef6eee3          	bltu	a3,a5,10000a72 <clkcal_delayus.constprop.0+0xa>
}
10000a7a:	8082                	ret

10000a7c <gpadc_get_sample>:
{
10000a7c:	fcc10113          	addi	sp,sp,-52
10000a80:	d622                	sw	s0,44(sp)
    gpadc_ctrl = GPADC_ANA->GPADC_CTRL;
10000a82:	40040437          	lui	s0,0x40040
10000a86:	00445783          	lhu	a5,4(s0) # 40040004 <__StackTop+0x2003c004>
{
10000a8a:	d806                	sw	ra,48(sp)
10000a8c:	d426                	sw	s1,40(sp)
    gpadc_ctrl = GPADC_ANA->GPADC_CTRL;
10000a8e:	07c2                	slli	a5,a5,0x10
10000a90:	83c1                	srli	a5,a5,0x10
10000a92:	c43e                	sw	a5,8(sp)
    gpadc_clk_ctrl = GPADC_DIG->GPADC_CLK_CTRL;
10000a94:	583c                	lw	a5,112(s0)
    GPADC_ANA->GPADC_CTRL_b.RG_GPADC_VIP_SEL = channel;
10000a96:	893d                	andi	a0,a0,15
10000a98:	200024b7          	lui	s1,0x20002
    gpadc_clk_ctrl = GPADC_DIG->GPADC_CLK_CTRL;
10000a9c:	c83e                	sw	a5,16(sp)
    gpadc_action = GPADC_DIG->GPADC_ACTION;
10000a9e:	503c                	lw	a5,96(s0)
10000aa0:	cd448493          	addi	s1,s1,-812 # 20001cd4 <state>
10000aa4:	ca3e                	sw	a5,20(sp)
    gpadc_cmd = GPADC_ANA->GPADC_EN;
10000aa6:	00044783          	lbu	a5,0(s0)
10000aaa:	0ff7f793          	zext.b	a5,a5
10000aae:	c63e                	sw	a5,12(sp)
    GPADC_ANA->GPADC_CTRL_b.RG_GPADC_VIP_SEL = channel;
10000ab0:	00445783          	lhu	a5,4(s0)
10000ab4:	9bc1                	andi	a5,a5,-16
10000ab6:	8fc9                	or	a5,a5,a0
10000ab8:	00f41223          	sh	a5,4(s0)
    DELAY_US(2);
10000abc:	3775                	jal	10000a68 <clkcal_delayus.constprop.0>
  GPADC_DIG->GPADC_INT_CTRL_BYTE[0] = ~ADC_FLAG;
10000abe:	57f1                	li	a5,-4
10000ac0:	06f40423          	sb	a5,104(s0)
    DELAY_US(2);
10000ac4:	3755                	jal	10000a68 <clkcal_delayus.constprop.0>
    GPADC_DIG->GPADC_CLK_CTRL = 0x30E;
10000ac6:	30e00793          	li	a5,782
10000aca:	d83c                	sw	a5,112(s0)
    GPADC_DIG->GPADC_ACTION = 0x7002;
10000acc:	679d                	lui	a5,0x7
10000ace:	0789                	addi	a5,a5,2 # 7002 <main.c.970cc20b+0x11e>
10000ad0:	d03c                	sw	a5,96(s0)
    GPADC_ANA->GPADC_EN = 0x0002;
10000ad2:	4789                	li	a5,2
10000ad4:	00f40023          	sb	a5,0(s0)
    GPADC_DIG->GPADC_ACTION |= (uint32_t)(ENABLE << 31);
10000ad8:	503c                	lw	a5,96(s0)
10000ada:	80000737          	lui	a4,0x80000
10000ade:	8fd9                	or	a5,a5,a4
10000ae0:	d03c                	sw	a5,96(s0)
    gpadc_WaitWorkDone();
10000ae2:	3e19                	jal	100005f8 <gpadc_WaitWorkDone>
    return GPADC_DIG->GPADC_SAMP;
10000ae4:	5468                	lw	a0,108(s0)
    vip_sel = ((GPADC_ANA->GPADC_CTRL) >>  0) & 0x0f;
10000ae6:	00445783          	lhu	a5,4(s0)
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x3;
10000aea:	00445403          	lhu	s0,4(s0)
    if (vip_sel == GPADC_CHANNEL_P_BAT)
10000aee:	4725                	li	a4,9
10000af0:	8bbd                	andi	a5,a5,15
10000af2:	06e78f63          	beq	a5,a4,10000b70 <gpadc_get_sample+0xf4>
10000af6:	0442                	slli	s0,s0,0x10
10000af8:	8041                	srli	s0,s0,0x10
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x3;
10000afa:	8035                	srli	s0,s0,0xd
10000afc:	880d                	andi	s0,s0,3
        for(int i=0; i<4; i++)
10000afe:	c002                	sw	zero,0(sp)
    GPADC_DIG->GPADC_ACTION |= (uint32_t)(ENABLE << 31);
10000b00:	400407b7          	lui	a5,0x40040
10000b04:	53b8                	lw	a4,96(a5)
10000b06:	800006b7          	lui	a3,0x80000
10000b0a:	8f55                	or	a4,a4,a3
10000b0c:	d3b8                	sw	a4,96(a5)
            gpadc_WaitWorkDone();
10000b0e:	34ed                	jal	100005f8 <gpadc_WaitWorkDone>
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x03;
10000b10:	40040637          	lui	a2,0x40040
    return GPADC_DIG->GPADC_SAMP;
10000b14:	400407b7          	lui	a5,0x40040
10000b18:	57f8                	lw	a4,108(a5)
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x03;
10000b1a:	00465683          	lhu	a3,4(a2) # 40040004 <__StackTop+0x2003c004>
    vip_sel = ((GPADC_ANA->GPADC_CTRL) >>  0) & 0x0f;
10000b1e:	00465783          	lhu	a5,4(a2)
    samp = gpadc_GetConversionValue();
10000b22:	0742                	slli	a4,a4,0x10
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x03;
10000b24:	82b5                	srli	a3,a3,0xd
10000b26:	8bbd                	andi	a5,a5,15
10000b28:	c23e                	sw	a5,4(sp)
    if (vip_sel == GPADC_CHANNEL_P_BAT){
10000b2a:	4612                	lw	a2,4(sp)
10000b2c:	47a5                	li	a5,9
    samp = gpadc_GetConversionValue();
10000b2e:	8341                	srli	a4,a4,0x10
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x03;
10000b30:	8a8d                	andi	a3,a3,3
    if (vip_sel == GPADC_CHANNEL_P_BAT){
10000b32:	08f61963          	bne	a2,a5,10000bc4 <gpadc_get_sample+0x148>
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
10000b36:	3b04a503          	lw	a0,944(s1)
10000b3a:	3b44a783          	lw	a5,948(s1)
10000b3e:	02a70533          	mul	a0,a4,a0
10000b42:	953e                	add	a0,a0,a5
10000b44:	6785                	lui	a5,0x1
10000b46:	02f54533          	div	a0,a0,a5
        volt = gpadc_InternalSearchBATVoltageOffset(volt);
10000b4a:	0542                	slli	a0,a0,0x10
10000b4c:	8141                	srli	a0,a0,0x10
10000b4e:	3ce1                	jal	10000626 <gpadc_InternalSearchBATVoltageOffset>
        return volt;
10000b50:	01051793          	slli	a5,a0,0x10
    return (uint16_t)volt;
10000b54:	83c1                	srli	a5,a5,0x10
            volt = GPADC_GetConversionVoltage();
10000b56:	873e                	mv	a4,a5
            if(((div_sel == 0) && (volt >= GPADC_DIV1_VALID_MIN) && (volt <= GPADC_DIV1_VALID_MAX)) ||
10000b58:	1e041963          	bnez	s0,10000d4a <gpadc_get_sample+0x2ce>
10000b5c:	08c00693          	li	a3,140
10000b60:	02f6da63          	bge	a3,a5,10000b94 <gpadc_get_sample+0x118>
            else if(volt <= GPADC_DIV2_VALID_MAX)   div_sel = 1;
10000b64:	6a400713          	li	a4,1700
10000b68:	4405                	li	s0,1
10000b6a:	20f75c63          	bge	a4,a5,10000d82 <gpadc_get_sample+0x306>
10000b6e:	aacd                	j	10000d60 <gpadc_get_sample+0x2e4>
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
10000b70:	3b04a783          	lw	a5,944(s1)
    samp = gpadc_GetConversionValue();
10000b74:	0542                	slli	a0,a0,0x10
10000b76:	8141                	srli	a0,a0,0x10
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
10000b78:	02f50533          	mul	a0,a0,a5
10000b7c:	3b44a783          	lw	a5,948(s1)
10000b80:	953e                	add	a0,a0,a5
10000b82:	6785                	lui	a5,0x1
10000b84:	02f54533          	div	a0,a0,a5
        volt = gpadc_InternalSearchBATVoltageOffset(volt);
10000b88:	0542                	slli	a0,a0,0x10
10000b8a:	8141                	srli	a0,a0,0x10
10000b8c:	3c69                	jal	10000626 <gpadc_InternalSearchBATVoltageOffset>
10000b8e:	872a                	mv	a4,a0
        g_gpadc_vbat = volt;
10000b90:	3aa49c23          	sh	a0,952(s1)
    GPADC_ANA->GPADC_CTRL = gpadc_ctrl;
10000b94:	46a2                	lw	a3,8(sp)
10000b96:	400407b7          	lui	a5,0x40040
    if(volt < 0) volt = 0;
10000b9a:	fff74513          	not	a0,a4
    GPADC_ANA->GPADC_CTRL = gpadc_ctrl;
10000b9e:	00d79223          	sh	a3,4(a5) # 40040004 <__StackTop+0x2003c004>
    GPADC_DIG->GPADC_CLK_CTRL = gpadc_clk_ctrl;
10000ba2:	46c2                	lw	a3,16(sp)
}
10000ba4:	50c2                	lw	ra,48(sp)
10000ba6:	5432                	lw	s0,44(sp)
    GPADC_DIG->GPADC_CLK_CTRL = gpadc_clk_ctrl;
10000ba8:	dbb4                	sw	a3,112(a5)
    GPADC_DIG->GPADC_ACTION = gpadc_action;
10000baa:	46d2                	lw	a3,20(sp)
    if(volt < 0) volt = 0;
10000bac:	857d                	srai	a0,a0,0x1f
10000bae:	8d79                	and	a0,a0,a4
    GPADC_DIG->GPADC_ACTION = gpadc_action;
10000bb0:	d3b4                	sw	a3,96(a5)
    GPADC_ANA->GPADC_EN = gpadc_cmd;
10000bb2:	46b2                	lw	a3,12(sp)
    return volt;
10000bb4:	0542                	slli	a0,a0,0x10
}
10000bb6:	54a2                	lw	s1,40(sp)
    GPADC_ANA->GPADC_EN = gpadc_cmd;
10000bb8:	00d78023          	sb	a3,0(a5)
    return volt;
10000bbc:	8141                	srli	a0,a0,0x10
}
10000bbe:	03410113          	addi	sp,sp,52
10000bc2:	8082                	ret
        if(div_sel == 0){
10000bc4:	10069563          	bnez	a3,10000cce <gpadc_get_sample+0x252>
            a = g_gpadc_div1_a;
10000bc8:	3bc4a603          	lw	a2,956(s1)
            b = g_gpadc_div1_b;
10000bcc:	3c04a783          	lw	a5,960(s1)
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
10000bd0:	02c70733          	mul	a4,a4,a2
    if (g_gpadc_vbat < 1900){
10000bd4:	3b84d583          	lhu	a1,952(s1)
10000bd8:	6305                	lui	t1,0x1
10000bda:	10006537          	lui	a0,0x10006
10000bde:	d1530313          	addi	t1,t1,-747 # d15 <__STACK_SIZE+0x915>
10000be2:	14c50513          	addi	a0,a0,332 # 1000614c <hold.8>
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
10000be6:	973e                	add	a4,a4,a5
10000be8:	6785                	lui	a5,0x1
10000bea:	02f74733          	div	a4,a4,a5
    uint16_t div_max[] = {200, 1700, 2600, 3300};
10000bee:	06a407b7          	lui	a5,0x6a40
10000bf2:	0c878793          	addi	a5,a5,200 # 6a400c8 <__ROM_SIZE+0x6a000c8>
10000bf6:	cc3e                	sw	a5,24(sp)
10000bf8:	0ce417b7          	lui	a5,0xce41
10000bfc:	a2878793          	addi	a5,a5,-1496 # ce40a28 <__ROM_SIZE+0xce00a28>
10000c00:	ce3e                	sw	a5,28(sp)
    uint16_t div_min[] = {0,   120,  1600, 2500};
10000c02:	007807b7          	lui	a5,0x780
10000c06:	d03e                	sw	a5,32(sp)
10000c08:	09c407b7          	lui	a5,0x9c40
10000c0c:	64078793          	addi	a5,a5,1600 # 9c40640 <__ROM_SIZE+0x9c00640>
10000c10:	d23e                	sw	a5,36(sp)
    if (g_gpadc_vbat < 1900){
10000c12:	76b00793          	li	a5,1899
        volt = gpadc_InternalSearchVoltageOffset(volt, div_sel);
10000c16:	0742                	slli	a4,a4,0x10
10000c18:	8341                	srli	a4,a4,0x10
    if (g_gpadc_vbat < 1900){
10000c1a:	1ab7ff63          	bgeu	a5,a1,10000dd8 <gpadc_get_sample+0x35c>
    else if (1900 <= g_gpadc_vbat && g_gpadc_vbat < 3300){
10000c1e:	89458793          	addi	a5,a1,-1900
10000c22:	07c2                	slli	a5,a5,0x10
10000c24:	83c1                	srli	a5,a5,0x10
10000c26:	57700613          	li	a2,1399
10000c2a:	1af66d63          	bltu	a2,a5,10000de4 <gpadc_get_sample+0x368>
        vbat_column = (g_gpadc_vbat - 1900)/100;
10000c2e:	06400613          	li	a2,100
10000c32:	02c5c633          	div	a2,a1,a2
        voltage_line = 33;
10000c36:	02100793          	li	a5,33
        vbat_column = (g_gpadc_vbat - 1900)/100;
10000c3a:	1635                	addi	a2,a2,-19
10000c3c:	0642                	slli	a2,a2,0x10
10000c3e:	8241                	srli	a2,a2,0x10
    if(voltage < 3350){
10000c40:	04e36763          	bltu	t1,a4,10000c8e <gpadc_get_sample+0x212>
        voltage_line = ((voltage + 50) / 100)-1;
10000c44:	06400313          	li	t1,100
10000c48:	03270793          	addi	a5,a4,50 # 80000032 <__StackTop+0x5fffc032>
10000c4c:	0267c7b3          	div	a5,a5,t1
        if((voltage+50) > div_max[div_sel]){
10000c50:	00169313          	slli	t1,a3,0x1
10000c54:	01810293          	addi	t0,sp,24
10000c58:	01030393          	addi	t2,t1,16
10000c5c:	9396                	add	t2,t2,t0
10000c5e:	ff03d383          	lhu	t2,-16(t2)
10000c62:	03170293          	addi	t0,a4,49
        voltage_line = ((voltage + 50) / 100)-1;
10000c66:	07c2                	slli	a5,a5,0x10
10000c68:	83c1                	srli	a5,a5,0x10
        if((voltage+50) > div_max[div_sel]){
10000c6a:	0872d763          	bge	t0,t2,10000cf8 <gpadc_get_sample+0x27c>
        voltage_line = ((voltage + 50) / 100)-1;
10000c6e:	17fd                	addi	a5,a5,-1
        if((voltage-50) < div_min[div_sel]){
10000c70:	0341                	addi	t1,t1,16
10000c72:	01810393          	addi	t2,sp,24
10000c76:	931e                	add	t1,t1,t2
10000c78:	ff835303          	lhu	t1,-8(t1)
            voltage_line -= 1;
10000c7c:	07c2                	slli	a5,a5,0x10
        if((voltage-50) < div_min[div_sel]){
10000c7e:	fcf70293          	addi	t0,a4,-49
            voltage_line -= 1;
10000c82:	83c1                	srli	a5,a5,0x10
        if((voltage-50) < div_min[div_sel]){
10000c84:	00534563          	blt	t1,t0,10000c8e <gpadc_get_sample+0x212>
            voltage_line += 1;
10000c88:	0785                	addi	a5,a5,1
10000c8a:	07c2                	slli	a5,a5,0x10
10000c8c:	83c1                	srli	a5,a5,0x10
    if (g_gpadc_vbat <= 1900){
10000c8e:	76c00313          	li	t1,1900
10000c92:	06b36563          	bltu	t1,a1,10000cfc <gpadc_get_sample+0x280>
        offset = gpadc_voltoffset[voltage_line][0];
10000c96:	463d                	li	a2,15
10000c98:	02c787b3          	mul	a5,a5,a2
10000c9c:	97aa                	add	a5,a5,a0
10000c9e:	03c78783          	lb	a5,60(a5)
    voltage = voltage + offset;
10000ca2:	97ba                	add	a5,a5,a4
        volt = gpadc_InternalSearchVoltageOffset(volt, div_sel);
10000ca4:	07c2                	slli	a5,a5,0x10
10000ca6:	87c1                	srai	a5,a5,0x10
        if ((div_sel != 0) && (vip_sel == GPADC_CHANNEL_GPIO15)){
10000ca8:	ce89                	beqz	a3,10000cc2 <gpadc_get_sample+0x246>
10000caa:	4692                	lw	a3,4(sp)
10000cac:	4711                	li	a4,4
10000cae:	00e69a63          	bne	a3,a4,10000cc2 <gpadc_get_sample+0x246>
            volt = volt*1000/995;
10000cb2:	3e800713          	li	a4,1000
10000cb6:	02e787b3          	mul	a5,a5,a4
10000cba:	3e300713          	li	a4,995
10000cbe:	02e7c7b3          	div	a5,a5,a4
    if(volt < 0) volt = 0;
10000cc2:	fff7c713          	not	a4,a5
10000cc6:	877d                	srai	a4,a4,0x1f
10000cc8:	8ff9                	and	a5,a5,a4
    return (uint16_t)volt;
10000cca:	07c2                	slli	a5,a5,0x10
10000ccc:	b561                	j	10000b54 <gpadc_get_sample+0xd8>
        } else if(div_sel == 1){
10000cce:	4785                	li	a5,1
10000cd0:	00f69763          	bne	a3,a5,10000cde <gpadc_get_sample+0x262>
            a = g_gpadc_div2_a;
10000cd4:	3c44a603          	lw	a2,964(s1)
            b = g_gpadc_div2_b;
10000cd8:	3c84a783          	lw	a5,968(s1)
10000cdc:	bdd5                	j	10000bd0 <gpadc_get_sample+0x154>
        } else if(div_sel == 2){
10000cde:	4789                	li	a5,2
10000ce0:	00f69763          	bne	a3,a5,10000cee <gpadc_get_sample+0x272>
            a = g_gpadc_div3_a;
10000ce4:	3cc4a603          	lw	a2,972(s1)
            b = g_gpadc_div3_b;
10000ce8:	3d04a783          	lw	a5,976(s1)
10000cec:	b5d5                	j	10000bd0 <gpadc_get_sample+0x154>
            a = g_gpadc_div4_a;
10000cee:	3d44a603          	lw	a2,980(s1)
            b = g_gpadc_div4_b;
10000cf2:	3d84a783          	lw	a5,984(s1)
10000cf6:	bde9                	j	10000bd0 <gpadc_get_sample+0x154>
            voltage_line -= 1;
10000cf8:	17f9                	addi	a5,a5,-2
10000cfa:	bf9d                	j	10000c70 <gpadc_get_sample+0x1f4>
    else if (g_gpadc_vbat >= 3250){
10000cfc:	6305                	lui	t1,0x1
10000cfe:	cb130313          	addi	t1,t1,-847 # cb1 <__STACK_SIZE+0x8b1>
10000d02:	00b37963          	bgeu	t1,a1,10000d14 <gpadc_get_sample+0x298>
        offset = gpadc_voltoffset[voltage_line][14];
10000d06:	463d                	li	a2,15
10000d08:	02c787b3          	mul	a5,a5,a2
10000d0c:	97aa                	add	a5,a5,a0
10000d0e:	04a78783          	lb	a5,74(a5)
10000d12:	bf41                	j	10000ca2 <gpadc_get_sample+0x226>
        if ((abs(gpadc_voltoffset[voltage_line][vbat_column] - gpadc_voltoffset[voltage_line][vbat_column+1])) <= 4){
10000d14:	433d                	li	t1,15
10000d16:	02678333          	mul	t1,a5,t1
10000d1a:	932a                	add	t1,t1,a0
10000d1c:	9332                	add	t1,t1,a2
10000d1e:	03c30603          	lb	a2,60(t1)
10000d22:	03d30783          	lb	a5,61(t1)
10000d26:	4321                	li	t1,8
10000d28:	40f60533          	sub	a0,a2,a5
10000d2c:	0511                	addi	a0,a0,4
10000d2e:	00a36763          	bltu	t1,a0,10000d3c <gpadc_get_sample+0x2c0>
            offset = (gpadc_voltoffset[voltage_line][vbat_column] + gpadc_voltoffset[voltage_line][vbat_column+1]) / 2;
10000d32:	97b2                	add	a5,a5,a2
10000d34:	4609                	li	a2,2
10000d36:	02c7c7b3          	div	a5,a5,a2
10000d3a:	b7a5                	j	10000ca2 <gpadc_get_sample+0x226>
            offset = gpadc_voltoffset[voltage_line][vbat_column] + (remainder >> 4);
10000d3c:	06400793          	li	a5,100
10000d40:	02f5f7b3          	remu	a5,a1,a5
10000d44:	8391                	srli	a5,a5,0x4
10000d46:	97b2                	add	a5,a5,a2
10000d48:	bfa9                	j	10000ca2 <gpadc_get_sample+0x226>
            if(((div_sel == 0) && (volt >= GPADC_DIV1_VALID_MIN) && (volt <= GPADC_DIV1_VALID_MAX)) ||
10000d4a:	4685                	li	a3,1
10000d4c:	06d41a63          	bne	s0,a3,10000dc0 <gpadc_get_sample+0x344>
                ((div_sel == 1) && (volt >= GPADC_DIV2_VALID_MIN) && (volt <= GPADC_DIV2_VALID_MAX)) ||
10000d50:	07700693          	li	a3,119
10000d54:	06f6d263          	bge	a3,a5,10000db8 <gpadc_get_sample+0x33c>
10000d58:	6a400693          	li	a3,1700
10000d5c:	e2f6dce3          	bge	a3,a5,10000b94 <gpadc_get_sample+0x118>
            else if(volt <= GPADC_DIV3_VALID_MAX)   div_sel = 2;
10000d60:	6405                	lui	s0,0x1
10000d62:	a2840413          	addi	s0,s0,-1496 # a28 <__STACK_SIZE+0x628>
            else                                    div_sel = 3;
10000d66:	00f42433          	slt	s0,s0,a5
10000d6a:	0409                	addi	s0,s0,2
10000d6c:	a819                	j	10000d82 <gpadc_get_sample+0x306>
                ((div_sel == 2) && (volt >= GPADC_DIV3_VALID_MIN) && (volt <= GPADC_DIV3_VALID_MAX)) ||
10000d6e:	63f00693          	li	a3,1599
10000d72:	02f6dd63          	bge	a3,a5,10000dac <gpadc_get_sample+0x330>
10000d76:	6685                	lui	a3,0x1
10000d78:	a2868693          	addi	a3,a3,-1496 # a28 <__STACK_SIZE+0x628>
                ((div_sel == 3) && (volt >= GPADC_DIV4_VALID_MIN) && (volt <= GPADC_DIV4_VALID_MAX)))
10000d7c:	e0f6dce3          	bge	a3,a5,10000b94 <gpadc_get_sample+0x118>
            else                                    div_sel = 3;
10000d80:	440d                	li	s0,3
            int t = GPADC_ANA->GPADC_CTRL;
10000d82:	400406b7          	lui	a3,0x40040
10000d86:	0046d703          	lhu	a4,4(a3) # 40040004 <__StackTop+0x2003c004>
            t &= (~(3 << 13));
10000d8a:	77e9                	lui	a5,0xffffa
10000d8c:	17fd                	addi	a5,a5,-1 # ffff9fff <__StackTop+0xdfff5fff>
10000d8e:	8f7d                	and	a4,a4,a5
            t |= (div_sel << 13);
10000d90:	00d41793          	slli	a5,s0,0xd
            GPADC_ANA->GPADC_CTRL = t;
10000d94:	8fd9                	or	a5,a5,a4
10000d96:	00f69223          	sh	a5,4(a3)
            DELAY_US(2); // wait settle
10000d9a:	31f9                	jal	10000a68 <clkcal_delayus.constprop.0>
            if(i == 3) volt =0;//return 0xffff; // error value
10000d9c:	4702                	lw	a4,0(sp)
10000d9e:	478d                	li	a5,3
10000da0:	00f70e63          	beq	a4,a5,10000dbc <gpadc_get_sample+0x340>
        for(int i=0; i<4; i++)
10000da4:	00170793          	addi	a5,a4,1
10000da8:	c03e                	sw	a5,0(sp)
10000daa:	bb99                	j	10000b00 <gpadc_get_sample+0x84>
            if(volt <= GPADC_DIV1_VALID_MAX)        div_sel = 0;
10000dac:	08c00713          	li	a4,140
10000db0:	4401                	li	s0,0
10000db2:	fcf758e3          	bge	a4,a5,10000d82 <gpadc_get_sample+0x306>
10000db6:	b37d                	j	10000b64 <gpadc_get_sample+0xe8>
10000db8:	4401                	li	s0,0
10000dba:	b7e1                	j	10000d82 <gpadc_get_sample+0x306>
            if(i == 3) volt =0;//return 0xffff; // error value
10000dbc:	4701                	li	a4,0
10000dbe:	bbd9                	j	10000b94 <gpadc_get_sample+0x118>
                ((div_sel == 1) && (volt >= GPADC_DIV2_VALID_MIN) && (volt <= GPADC_DIV2_VALID_MAX)) ||
10000dc0:	4689                	li	a3,2
10000dc2:	fad406e3          	beq	s0,a3,10000d6e <gpadc_get_sample+0x2f2>
                ((div_sel == 3) && (volt >= GPADC_DIV4_VALID_MIN) && (volt <= GPADC_DIV4_VALID_MAX)))
10000dc6:	6685                	lui	a3,0x1
10000dc8:	9c368693          	addi	a3,a3,-1597 # 9c3 <__STACK_SIZE+0x5c3>
10000dcc:	fef6d0e3          	bge	a3,a5,10000dac <gpadc_get_sample+0x330>
10000dd0:	6685                	lui	a3,0x1
10000dd2:	fa068693          	addi	a3,a3,-96 # fa0 <__STACK_SIZE+0xba0>
10000dd6:	b75d                	j	10000d7c <gpadc_get_sample+0x300>
        voltage_line = 33;
10000dd8:	02100793          	li	a5,33
    if(voltage < 3350){
10000ddc:	eae36de3          	bltu	t1,a4,10000c96 <gpadc_get_sample+0x21a>
        vbat_column = 0;
10000de0:	4601                	li	a2,0
10000de2:	b58d                	j	10000c44 <gpadc_get_sample+0x1c8>
        voltage_line = 33;
10000de4:	02100793          	li	a5,33
    if(voltage < 3350){
10000de8:	f0e36fe3          	bltu	t1,a4,10000d06 <gpadc_get_sample+0x28a>
        vbat_column = 14;
10000dec:	4639                	li	a2,14
10000dee:	bd99                	j	10000c44 <gpadc_get_sample+0x1c8>

10000df0 <csi_vic_set_prio.constprop.0>:
  \param [in]      IRQn  Interrupt number.
  \param [in]  priority  Priority to set.
 */
__STATIC_INLINE void csi_vic_set_prio(int32_t IRQn, uint32_t priority)
{
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
10000df0:	e0800737          	lui	a4,0xe0800
10000df4:	435c                	lw	a5,4(a4)
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000df6:	46a1                	li	a3,8
10000df8:	050a                	slli	a0,a0,0x2
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
10000dfa:	83d5                	srli	a5,a5,0x15
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000dfc:	8bbd                	andi	a5,a5,15
10000dfe:	8e9d                	sub	a3,a3,a5
10000e00:	953a                	add	a0,a0,a4

    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10000e02:	6785                	lui	a5,0x1
10000e04:	953e                	add	a0,a0,a5
10000e06:	00354783          	lbu	a5,3(a0)
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000e0a:	0ff00713          	li	a4,255
10000e0e:	00d71733          	sll	a4,a4,a3
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10000e12:	fff74713          	not	a4,a4
10000e16:	8ff9                	and	a5,a5,a4
10000e18:	470d                	li	a4,3
10000e1a:	00d71733          	sll	a4,a4,a3
10000e1e:	8fd9                	or	a5,a5,a4
10000e20:	0ff7f793          	zext.b	a5,a5
10000e24:	00f501a3          	sb	a5,3(a0)
}
10000e28:	8082                	ret

10000e2a <gpio_set_input.constprop.0>:
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10000e2a:	40010737          	lui	a4,0x40010
 * @see ENUM_GPIO_MODE for available input modes
 */
void gpio_set_input(uint32_t gpio_bits,ENUM_GPIO_MODE mode)
{
	uint32_t cfg_val = (mode&0xE0)| 0x0;
    for (int i = 0; i < GPIO_MAX; i++)
10000e2e:	4781                	li	a5,0
    {
		if(gpio_bits&(0x1<<i))
10000e30:	4585                	li	a1,1
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10000e32:	20070713          	addi	a4,a4,512 # 40010200 <__StackTop+0x2000c200>
10000e36:	02000313          	li	t1,32
    for (int i = 0; i < GPIO_MAX; i++)
10000e3a:	4661                	li	a2,24
		if(gpio_bits&(0x1<<i))
10000e3c:	00f596b3          	sll	a3,a1,a5
10000e40:	8ee9                	and	a3,a3,a0
10000e42:	c689                	beqz	a3,10000e4c <gpio_set_input.constprop.0+0x22>
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10000e44:	00e786b3          	add	a3,a5,a4
10000e48:	00668023          	sb	t1,0(a3)
    for (int i = 0; i < GPIO_MAX; i++)
10000e4c:	0785                	addi	a5,a5,1 # 1001 <__STACK_SIZE+0xc01>
10000e4e:	fec797e3          	bne	a5,a2,10000e3c <gpio_set_input.constprop.0+0x12>

        gpio_set_func(i, cfg_val);
    }

	GPIO_INOUT->GPIO_OE &=~gpio_bits;
10000e52:	400107b7          	lui	a5,0x40010
10000e56:	5b98                	lw	a4,48(a5)
10000e58:	fff54513          	not	a0,a0
10000e5c:	8d79                	and	a0,a0,a4
10000e5e:	db88                	sw	a0,48(a5)
}
10000e60:	8082                	ret

10000e62 <scl_release_high>:
    gpio_set_input(s_scl_mask, GPIO_MODE_IN_PULL_UP);
10000e62:	200027b7          	lui	a5,0x20002
10000e66:	0647a503          	lw	a0,100(a5) # 20002064 <s_scl_mask>
10000e6a:	b7c1                	j	10000e2a <gpio_set_input.constprop.0>

10000e6c <sda_release_high>:
}

static inline void sda_release_high(void)
{
    gpio_set_input(s_sda_mask, GPIO_MODE_IN_PULL_UP);
10000e6c:	200027b7          	lui	a5,0x20002
10000e70:	0687a503          	lw	a0,104(a5) # 20002068 <s_sda_mask>
10000e74:	bf5d                	j	10000e2a <gpio_set_input.constprop.0>

10000e76 <uart_send.constprop.0>:
            return;
        }
    }
    UARTx->THR = c;
}
void uart_send(UART_Sel_e uartx, void * pdata, uint32_t len)
10000e76:	95aa                	add	a1,a1,a0
    uint8_t  *ptmp = pdata;
    uint32_t pos = 0;

    while (pos < len)
    {
        while (!(UARTx->LSR& LSR_TRANS_EMPTY));
10000e78:	41001737          	lui	a4,0x41001
    while (pos < len)
10000e7c:	00b51363          	bne	a0,a1,10000e82 <uart_send.constprop.0+0xc>

        UARTx->THR = ptmp[pos++];
    }
}
10000e80:	8082                	ret
        while (!(UARTx->LSR& LSR_TRANS_EMPTY));
10000e82:	01475783          	lhu	a5,20(a4) # 41001014 <__StackTop+0x20ffd014>
10000e86:	0207f793          	andi	a5,a5,32
10000e8a:	dfe5                	beqz	a5,10000e82 <uart_send.constprop.0+0xc>
        UARTx->THR = ptmp[pos++];
10000e8c:	00054783          	lbu	a5,0(a0)
10000e90:	0505                	addi	a0,a0,1
10000e92:	00f71023          	sh	a5,0(a4)
10000e96:	b7dd                	j	10000e7c <uart_send.constprop.0+0x6>

10000e98 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>:
    if(cali_hi != 0xffffffff || cali_lo != 0xffffffff){
10000e98:	00d67733          	and	a4,a2,a3
10000e9c:	57fd                	li	a5,-1
10000e9e:	02f70e63          	beq	a4,a5,10000eda <gpadc_InternalCalibrationOneRange.constprop.0.isra.0+0x42>
        volt_lo = ((cali_lo >>  0) & 0xfff)*GPADC_FIX_COEF;
10000ea2:	6785                	lui	a5,0x1
10000ea4:	17fd                	addi	a5,a5,-1 # fff <__STACK_SIZE+0xbff>
        samp_lo = ((cali_lo >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_lo;
10000ea6:	4106d713          	srai	a4,a3,0x10
        volt_lo = ((cali_lo >>  0) & 0xfff)*GPADC_FIX_COEF;
10000eaa:	8efd                	and	a3,a3,a5
        volt_hi = ((cali_hi >>  0) & 0xfff)*GPADC_FIX_COEF;
10000eac:	8ff1                	and	a5,a5,a2
        samp_hi = ((cali_hi >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_hi;
10000eae:	8641                	srai	a2,a2,0x10
        samp_lo = ((cali_lo >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_lo;
10000eb0:	3ff77713          	andi	a4,a4,1023
        samp_hi = ((cali_hi >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_hi;
10000eb4:	3ff67613          	andi	a2,a2,1023
        samp_lo = ((cali_lo >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_lo;
10000eb8:	0722                	slli	a4,a4,0x8
        *a = (volt_hi - volt_lo)*GPADC_CALI_ZOOM/(samp_hi - samp_lo);
10000eba:	8f95                	sub	a5,a5,a3
        samp_hi = ((cali_hi >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_hi;
10000ebc:	0622                	slli	a2,a2,0x8
        *a = (volt_hi - volt_lo)*GPADC_CALI_ZOOM/(samp_hi - samp_lo);
10000ebe:	8e19                	sub	a2,a2,a4
10000ec0:	07d2                	slli	a5,a5,0x14
10000ec2:	02c7c7b3          	div	a5,a5,a2
        *b = (volt_lo*GPADC_CALI_ZOOM - samp_lo*(*a))/GPADC_FIX_COEF;
10000ec6:	06d2                	slli	a3,a3,0x14
10000ec8:	02f70733          	mul	a4,a4,a5
        *a = (volt_hi - volt_lo)*GPADC_CALI_ZOOM/(samp_hi - samp_lo);
10000ecc:	c11c                	sw	a5,0(a0)
        *b = (volt_lo*GPADC_CALI_ZOOM - samp_lo*(*a))/GPADC_FIX_COEF;
10000ece:	10000793          	li	a5,256
10000ed2:	8e99                	sub	a3,a3,a4
10000ed4:	02f6c6b3          	div	a3,a3,a5
10000ed8:	c194                	sw	a3,0(a1)
}
10000eda:	8082                	ret

10000edc <seq_apply.isra.0>:
static void seq_apply(const seq_step_t *s)
10000edc:	1161                	addi	sp,sp,-8
    uint32_t d = (s->duty == D_ON) ? lit_duty(cfg.on_pct) : s->duty;
10000ede:	67c1                	lui	a5,0x10
static void seq_apply(const seq_step_t *s)
10000ee0:	c022                	sw	s0,0(sp)
10000ee2:	c206                	sw	ra,4(sp)
10000ee4:	20002437          	lui	s0,0x20002
    uint32_t d = (s->duty == D_ON) ? lit_duty(cfg.on_pct) : s->duty;
10000ee8:	17fd                	addi	a5,a5,-1 # ffff <driver_flash.c.9fa8c04f+0xc2e>
10000eea:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
10000eee:	00f51b63          	bne	a0,a5,10000f04 <seq_apply.isra.0+0x28>
10000ef2:	01244783          	lbu	a5,18(s0)
static uint32_t lit_duty(uint8_t pct) { return pct ? (uint32_t)pct * (LIGHT_FULL / 100U) - 1U : 0U; }
10000ef6:	4501                	li	a0,0
10000ef8:	c791                	beqz	a5,10000f04 <seq_apply.isra.0+0x28>
10000efa:	4779                	li	a4,30
10000efc:	02e787b3          	mul	a5,a5,a4
10000f00:	fff78513          	addi	a0,a5,-1
    if (s->fade) duty_to(d);
10000f04:	c989                	beqz	a1,10000f16 <seq_apply.isra.0+0x3a>
10000f06:	32a9                	jal	10000850 <duty_to>
    seq_t = NOW();
10000f08:	441c                	lw	a5,8(s0)
}
10000f0a:	4092                	lw	ra,4(sp)
    seq_t = NOW();
10000f0c:	3cf42e23          	sw	a5,988(s0)
}
10000f10:	4402                	lw	s0,0(sp)
10000f12:	0121                	addi	sp,sp,8
10000f14:	8082                	ret
    else         duty_now(d);
10000f16:	3a01                	jal	10000826 <duty_now>
10000f18:	bfc5                	j	10000f08 <seq_apply.isra.0+0x2c>

10000f1a <lamp_seq_start>:
{
10000f1a:	1141                	addi	sp,sp,-16
    seq_kind = kind;
10000f1c:	200027b7          	lui	a5,0x20002
{
10000f20:	c422                	sw	s0,8(sp)
10000f22:	c226                	sw	s1,4(sp)
    seq_kind = kind;
10000f24:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
{
10000f28:	c606                	sw	ra,12(sp)
    seq_kind = kind;
10000f2a:	d7c8                	sw	a0,44(a5)
10000f2c:	c02a                	sw	a0,0(sp)
    set_state(LAMP_SEQ);
10000f2e:	4511                	li	a0,4
    seq_step = first_step;
10000f30:	3eb78023          	sb	a1,992(a5)
{
10000f34:	842e                	mv	s0,a1
    set_state(LAMP_SEQ);
10000f36:	97eff0ef          	jal	100000b4 <set_state>
    if (kind == SEQ_BOOT && first_step == 0) duty_now(LIGHT_FULL * 10 / 100);
10000f3a:	4702                	lw	a4,0(sp)
10000f3c:	100064b7          	lui	s1,0x10006
10000f40:	14c48493          	addi	s1,s1,332 # 1000614c <hold.8>
10000f44:	4685                	li	a3,1
10000f46:	24448793          	addi	a5,s1,580
10000f4a:	00d71563          	bne	a4,a3,10000f54 <lamp_seq_start+0x3a>
10000f4e:	c005                	beqz	s0,10000f6e <lamp_seq_start+0x54>
    if (seq_kind == SEQ_BOOT) { *len = sizeof(k_boot) / sizeof(k_boot[0]); return k_boot; }
10000f50:	22c48793          	addi	a5,s1,556
    seq_apply(&tab[first_step]);
10000f54:	40800433          	neg	s0,s0
10000f58:	8819                	andi	s0,s0,6
10000f5a:	97a2                	add	a5,a5,s0
}
10000f5c:	4422                	lw	s0,8(sp)
10000f5e:	40b2                	lw	ra,12(sp)
10000f60:	4492                	lw	s1,4(sp)
    seq_apply(&tab[first_step]);
10000f62:	0047c583          	lbu	a1,4(a5)
10000f66:	0007d503          	lhu	a0,0(a5)
}
10000f6a:	0141                	addi	sp,sp,16
    seq_apply(&tab[first_step]);
10000f6c:	bf85                	j	10000edc <seq_apply.isra.0>
    if (kind == SEQ_BOOT && first_step == 0) duty_now(LIGHT_FULL * 10 / 100);
10000f6e:	12c00513          	li	a0,300
10000f72:	3855                	jal	10000826 <duty_now>
    if (seq_kind == SEQ_BOOT) { *len = sizeof(k_boot) / sizeof(k_boot[0]); return k_boot; }
10000f74:	bff1                	j	10000f50 <lamp_seq_start+0x36>

10000f76 <frame_fill>:
    p[17] = type;
10000f76:	00d508a3          	sb	a3,17(a0)
    p[18] = (uint8_t)(data >> 24);
10000f7a:	01875693          	srli	a3,a4,0x18
10000f7e:	00d50923          	sb	a3,18(a0)
    p[19] = (uint8_t)(data >> 16);
10000f82:	01075693          	srli	a3,a4,0x10
10000f86:	00d509a3          	sb	a3,19(a0)
    p[20] = (uint8_t)(data >> 8);
10000f8a:	01071693          	slli	a3,a4,0x10
10000f8e:	82c1                	srli	a3,a3,0x10
10000f90:	82a1                	srli	a3,a3,0x8
10000f92:	0722                	slli	a4,a4,0x8
10000f94:	8f55                	or	a4,a4,a3
    p[15] = group;
10000f96:	00b507a3          	sb	a1,15(a0)
    p[16] = id;
10000f9a:	00c50823          	sb	a2,16(a0)
    p[20] = (uint8_t)(data >> 8);
10000f9e:	00e51a23          	sh	a4,20(a0)
    p[22] = press;
10000fa2:	00f50b23          	sb	a5,22(a0)
    memset(&p[23], 0, 5);
10000fa6:	00050ba3          	sb	zero,23(a0)
10000faa:	00050c23          	sb	zero,24(a0)
10000fae:	00050ca3          	sb	zero,25(a0)
10000fb2:	00050d23          	sb	zero,26(a0)
10000fb6:	00050da3          	sb	zero,27(a0)
}
10000fba:	8082                	ret

10000fbc <sim_i2c_start>:
    delay_us(5);
}

/* 시작 조건 */
void sim_i2c_start(void)
{
10000fbc:	1171                	addi	sp,sp,-4
10000fbe:	c006                	sw	ra,0(sp)
    sda_release_high();
10000fc0:	3575                	jal	10000e6c <sda_release_high>
    delay_us(1);
10000fc2:	4505                	li	a0,1
10000fc4:	10000097          	auipc	ra,0x10000
10000fc8:	0cc080e7          	jalr	204(ra) # 20001090 <delay_us>
    scl_release_high();
10000fcc:	3d59                	jal	10000e62 <scl_release_high>
    delay_us(2);
10000fce:	4509                	li	a0,2
10000fd0:	10000097          	auipc	ra,0x10000
10000fd4:	0c0080e7          	jalr	192(ra) # 20001090 <delay_us>
    sda_output_low();          // SDA Low (SCL High 인 동안)
10000fd8:	ef0ff0ef          	jal	100006c8 <sda_output_low>
    delay_us(2);
10000fdc:	4509                	li	a0,2
10000fde:	10000097          	auipc	ra,0x10000
10000fe2:	0b2080e7          	jalr	178(ra) # 20001090 <delay_us>
    scl_output_low();          // SCL Low
10000fe6:	ed6ff0ef          	jal	100006bc <scl_output_low>
    delay_us(1);
}
10000fea:	4082                	lw	ra,0(sp)
    delay_us(1);
10000fec:	4505                	li	a0,1
}
10000fee:	0111                	addi	sp,sp,4
    delay_us(1);
10000ff0:	10000317          	auipc	t1,0x10000
10000ff4:	0a030067          	jr	160(t1) # 20001090 <delay_us>

10000ff8 <sim_i2c_stop>:

/* 정지 조건 */
void sim_i2c_stop(void)
{
10000ff8:	1171                	addi	sp,sp,-4
10000ffa:	c006                	sw	ra,0(sp)
    sda_output_low();
10000ffc:	eccff0ef          	jal	100006c8 <sda_output_low>
    delay_us(1);
10001000:	4505                	li	a0,1
10001002:	10000097          	auipc	ra,0x10000
10001006:	08e080e7          	jalr	142(ra) # 20001090 <delay_us>
    scl_release_high();        // SCL High
1000100a:	3da1                	jal	10000e62 <scl_release_high>
    delay_us(2);
1000100c:	4509                	li	a0,2
1000100e:	10000097          	auipc	ra,0x10000
10001012:	082080e7          	jalr	130(ra) # 20001090 <delay_us>
    sda_release_high();        // SDA High (SCL High 인 동안)
10001016:	3d99                	jal	10000e6c <sda_release_high>
    delay_us(2);
}
10001018:	4082                	lw	ra,0(sp)
    delay_us(2);
1000101a:	4509                	li	a0,2
}
1000101c:	0111                	addi	sp,sp,4
    delay_us(2);
1000101e:	10000317          	auipc	t1,0x10000
10001022:	07230067          	jr	114(t1) # 20001090 <delay_us>

10001026 <sim_i2c_write_byte>:

/* 바이트 송신 */
bool sim_i2c_write_byte(uint8_t byte)
{
10001026:	1151                	addi	sp,sp,-12
10001028:	c222                	sw	s0,4(sp)
1000102a:	c026                	sw	s1,0(sp)
1000102c:	c406                	sw	ra,8(sp)
1000102e:	842a                	mv	s0,a0
    uint8_t bit;
    for (bit = 0; bit < 8; bit++) {
10001030:	4481                	li	s1,0
        if (byte & 0x80)
10001032:	01841793          	slli	a5,s0,0x18
10001036:	87e1                	srai	a5,a5,0x18
10001038:	0807d063          	bgez	a5,100010b8 <sim_i2c_write_byte+0x92>
            sda_release_high();   // 내부 풀업으로 High
1000103c:	3d05                	jal	10000e6c <sda_release_high>
        else
            sda_output_low();
        byte <<= 1;
        delay_us(1);
1000103e:	4505                	li	a0,1
10001040:	10000097          	auipc	ra,0x10000
10001044:	050080e7          	jalr	80(ra) # 20001090 <delay_us>
        scl_release_high();       // SCL High, 슬레이브가 샘플링
10001048:	3d29                	jal	10000e62 <scl_release_high>
        delay_us(2);
1000104a:	4509                	li	a0,2
1000104c:	10000097          	auipc	ra,0x10000
10001050:	044080e7          	jalr	68(ra) # 20001090 <delay_us>
        scl_output_low();
10001054:	e68ff0ef          	jal	100006bc <scl_output_low>
        delay_us(1);
10001058:	4505                	li	a0,1
1000105a:	10000097          	auipc	ra,0x10000
1000105e:	036080e7          	jalr	54(ra) # 20001090 <delay_us>
    for (bit = 0; bit < 8; bit++) {
10001062:	0485                	addi	s1,s1,1
        byte <<= 1;
10001064:	0406                	slli	s0,s0,0x1
    for (bit = 0; bit < 8; bit++) {
10001066:	0ff4f493          	zext.b	s1,s1
1000106a:	47a1                	li	a5,8
        byte <<= 1;
1000106c:	0ff47413          	zext.b	s0,s0
    for (bit = 0; bit < 8; bit++) {
10001070:	fcf491e3          	bne	s1,a5,10001032 <sim_i2c_write_byte+0xc>
    }

    // SDA 를 놓고 ACK 읽기 준비
    sda_release_high();
10001074:	3be5                	jal	10000e6c <sda_release_high>
    delay_us(1);
10001076:	4505                	li	a0,1
10001078:	10000097          	auipc	ra,0x10000
1000107c:	018080e7          	jalr	24(ra) # 20001090 <delay_us>
    scl_release_high();           // SCL 을 High 로 올려 ACK 읽기
10001080:	33cd                	jal	10000e62 <scl_release_high>
    delay_us(2);
10001082:	4509                	li	a0,2
10001084:	10000097          	auipc	ra,0x10000
10001088:	00c080e7          	jalr	12(ra) # 20001090 <delay_us>
 *         - 0:
 */
uint8_t gpio_read_bits(uint32_t gpio_bits)
{
	uint8_t ret = 0;
	uint32_t read_gpio_val = GPIO_INOUT->GPIO_I;
1000108c:	400107b7          	lui	a5,0x40010
10001090:	5380                	lw	s0,32(a5)
    return gpio_read_bits(s_sda_mask);
10001092:	200027b7          	lui	a5,0x20002
	if(gpio_bits&read_gpio_val)
10001096:	0687a783          	lw	a5,104(a5) # 20002068 <s_sda_mask>
1000109a:	8c7d                	and	s0,s0,a5
    uint8_t ack = sda_read();
    scl_output_low();
1000109c:	e20ff0ef          	jal	100006bc <scl_output_low>
    delay_us(1);
100010a0:	4505                	li	a0,1
100010a2:	10000097          	auipc	ra,0x10000
100010a6:	fee080e7          	jalr	-18(ra) # 20001090 <delay_us>

    return (ack == GPIO_LOW);     // ACK 는 Low
}
100010aa:	40a2                	lw	ra,8(sp)
100010ac:	00143513          	seqz	a0,s0
100010b0:	4412                	lw	s0,4(sp)
100010b2:	4482                	lw	s1,0(sp)
100010b4:	0131                	addi	sp,sp,12
100010b6:	8082                	ret
            sda_output_low();
100010b8:	e10ff0ef          	jal	100006c8 <sda_output_low>
100010bc:	b749                	j	1000103e <sim_i2c_write_byte+0x18>

100010be <gpadc_channel_Init>:
 * 3. Apply hardware configuration
 * 4. Perform ADC calibration
 * 5. Enable ADC module
 */
void gpadc_channel_Init(GPADC_ChannelTypeDef channel)
{
100010be:	1131                	addi	sp,sp,-20
100010c0:	c622                	sw	s0,12(sp)
100010c2:	c806                	sw	ra,16(sp)
100010c4:	c426                	sw	s1,8(sp)
100010c6:	c02a                	sw	a0,0(sp)
    REG_GPADC_LDO_EN |= 0x303; // ldo_en=1
100010c8:	420026b7          	lui	a3,0x42002
100010cc:	0046c783          	lbu	a5,4(a3) # 42002004 <__StackTop+0x21ffe004>
    reg_val = REG_GPADC_LDO_VC;
100010d0:	40080737          	lui	a4,0x40080
100010d4:	10470713          	addi	a4,a4,260 # 40080104 <__StackTop+0x2007c104>
100010d8:	0037e793          	ori	a5,a5,3
    REG_GPADC_LDO_EN |= 0x303; // ldo_en=1
100010dc:	00f68223          	sb	a5,4(a3)
    reg_val = REG_GPADC_LDO_VC;
100010e0:	431c                	lw	a5,0(a4)
    reg_val &= ~(0x1f << 8);
100010e2:	7679                	lui	a2,0xffffe
100010e4:	0ff60613          	addi	a2,a2,255 # ffffe0ff <__StackTop+0xdfffa0ff>
100010e8:	8ff1                	and	a5,a5,a2
    reg_val |= (0x06 << 8);
100010ea:	6007e793          	ori	a5,a5,1536
	if(g_gpadc_stat)return;
100010ee:	20002437          	lui	s0,0x20002
	REG_GPADC_LDO_VC = reg_val; // adda vc 0.95V
100010f2:	c31c                	sw	a5,0(a4)
	if(g_gpadc_stat)return;
100010f4:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
100010f8:	3e144783          	lbu	a5,993(s0)
100010fc:	14079d63          	bnez	a5,10001256 <gpadc_channel_Init+0x198>
	REG_WRT(0x4000006C,0x3);
10001100:	400004b7          	lui	s1,0x40000
10001104:	460d                	li	a2,3
10001106:	d4f0                	sw	a2,108(s1)
    REG_WRT_BITS(0x42002008, 5, 0, 0x1E);
10001108:	4698                	lw	a4,8(a3)
1000110a:	fc077713          	andi	a4,a4,-64
1000110e:	01e76713          	ori	a4,a4,30
10001112:	c698                	sw	a4,8(a3)
	REG_WRT(0x40000050,0x1);
10001114:	4705                	li	a4,1
	delay_us(1); //Tpens 1us
10001116:	853a                	mv	a0,a4
	REG_WRT(0x40000050,0x1);
10001118:	c8b8                	sw	a4,80(s1)
	delay_us(1); //Tpens 1us
1000111a:	10000097          	auipc	ra,0x10000
1000111e:	f76080e7          	jalr	-138(ra) # 20001090 <delay_us>
	REG_WRT(0x40000050,0x3);
10001122:	460d                	li	a2,3
10001124:	c8b0                	sw	a2,80(s1)
	delay_us(5); //Tpls 5us
10001126:	4515                	li	a0,5
10001128:	10000097          	auipc	ra,0x10000
1000112c:	f68080e7          	jalr	-152(ra) # 20001090 <delay_us>
	REG_WRT(0x40000050,0x7);
10001130:	469d                	li	a3,7
	delay_us(1); //Tpls 5us
10001132:	4705                	li	a4,1
10001134:	853a                	mv	a0,a4
	REG_WRT(0x40000050,0x7);
10001136:	c8b4                	sw	a3,80(s1)
	delay_us(1); //Tpls 5us
10001138:	10000097          	auipc	ra,0x10000
1000113c:	f58080e7          	jalr	-168(ra) # 20001090 <delay_us>
	REG_WRT(0x40000050,0xF);
10001140:	473d                	li	a4,15
10001142:	c8b8                	sw	a4,80(s1)
	delay_us(6); //Tpls 5us
10001144:	4519                	li	a0,6
10001146:	10000097          	auipc	ra,0x10000
1000114a:	f4a080e7          	jalr	-182(ra) # 20001090 <delay_us>
    t = *(volatile int *)(0x1f803f30);
1000114e:	1f8047b7          	lui	a5,0x1f804
10001152:	f307a783          	lw	a5,-208(a5) # 1f803f30 <__etext+0xf7fd338>
    if(t == 0xffffffff)
10001156:	577d                	li	a4,-1
    t = *(volatile int *)(0x1f803f30);
10001158:	c23e                	sw	a5,4(sp)
    if(t == 0xffffffff)
1000115a:	16e78663          	beq	a5,a4,100012c6 <gpadc_channel_Init+0x208>
    p = 0;
1000115e:	4601                	li	a2,0
        for(j=0; j<8; j++)
10001160:	4701                	li	a4,0
            p ^= (((*(q+i))>>j) & 1);
10001162:	0ff7f313          	zext.b	t1,a5
        for(j=0; j<8; j++)
10001166:	4521                	li	a0,8
            p ^= (((*(q+i))>>j) & 1);
10001168:	40e356b3          	sra	a3,t1,a4
1000116c:	8a85                	andi	a3,a3,1
        for(j=0; j<8; j++)
1000116e:	0705                	addi	a4,a4,1
10001170:	85b2                	mv	a1,a2
            p ^= (((*(q+i))>>j) & 1);
10001172:	8e35                	xor	a2,a2,a3
        for(j=0; j<8; j++)
10001174:	fea71ae3          	bne	a4,a0,10001168 <gpadc_channel_Init+0xaa>
            rfbg = 12;
10001178:	4731                	li	a4,12
        if(otp_check_parity((uint8_t *)(t1 + 0), 1))
1000117a:	00d58463          	beq	a1,a3,10001182 <gpadc_channel_Init+0xc4>
            rfbg = (t >> 0) & 0xf;
1000117e:	00f7f713          	andi	a4,a5,15
            p ^= (((*(q+i))>>j) & 1);
10001182:	00614283          	lbu	t0,6(sp)
    p = 0;
10001186:	4581                	li	a1,0
        for(j=0; j<8; j++)
10001188:	4681                	li	a3,0
1000118a:	4321                	li	t1,8
            p ^= (((*(q+i))>>j) & 1);
1000118c:	40d2d633          	sra	a2,t0,a3
10001190:	8a05                	andi	a2,a2,1
        for(j=0; j<8; j++)
10001192:	0685                	addi	a3,a3,1
10001194:	852e                	mv	a0,a1
            p ^= (((*(q+i))>>j) & 1);
10001196:	8db1                	xor	a1,a1,a2
        for(j=0; j<8; j++)
10001198:	fe669ae3          	bne	a3,t1,1000118c <gpadc_channel_Init+0xce>
            aonbg = 0;
1000119c:	4681                	li	a3,0
        if(otp_check_parity((uint8_t *)(t1 + 2), 1))
1000119e:	00c50563          	beq	a0,a2,100011a8 <gpadc_channel_Init+0xea>
            aonbg = (t >> 16) & 0xf;
100011a2:	87c1                	srai	a5,a5,0x10
100011a4:	00f7f693          	andi	a3,a5,15
    t = *(volatile int*)(0x42002008);
100011a8:	42002637          	lui	a2,0x42002
100011ac:	461c                	lw	a5,8(a2)
    t &= (~(0xf<<27));
100011ae:	880005b7          	lui	a1,0x88000
100011b2:	15fd                	addi	a1,a1,-1 # 87ffffff <__StackTop+0x67ffbfff>
100011b4:	8fed                	and	a5,a5,a1
    t |= (rfbg << 27);
100011b6:	076e                	slli	a4,a4,0x1b
100011b8:	8fd9                	or	a5,a5,a4
100011ba:	c23e                	sw	a5,4(sp)
    *(volatile int*)(0x42002008) = t;
100011bc:	c61c                	sw	a5,8(a2)
    t = *(volatile int*)(0x42002008);
100011be:	461c                	lw	a5,8(a2)
    t = *(volatile int*)(0x40080104);
100011c0:	40080737          	lui	a4,0x40080
100011c4:	10470713          	addi	a4,a4,260 # 40080104 <__StackTop+0x2007c104>
    t >>= 27;
100011c8:	87ed                	srai	a5,a5,0x1b
    t &= 0xf;
100011ca:	8bbd                	andi	a5,a5,15
100011cc:	c23e                	sw	a5,4(sp)
    t = *(volatile int*)(0x40080104);
100011ce:	431c                	lw	a5,0(a4)
    t &= (~(0xf<<14));
100011d0:	fffc4637          	lui	a2,0xfffc4
100011d4:	167d                	addi	a2,a2,-1 # fffc3fff <__StackTop+0xdffbffff>
100011d6:	8ff1                	and	a5,a5,a2
    t |= (aonbg << 14);
100011d8:	06ba                	slli	a3,a3,0xe
100011da:	8fd5                	or	a5,a5,a3
100011dc:	c23e                	sw	a5,4(sp)
    *(volatile int*)(0x40080104) = t;
100011de:	c31c                	sw	a5,0(a4)
    t = *(volatile int*)(0x40080104);
100011e0:	431c                	lw	a5,0(a4)
	stasus = gpadc_InternalCalibrationOneRange(&g_gpadc_div1_a, &g_gpadc_div1_b, GPADC_OTP_CALI_DIV1_HIGH, GPADC_OTP_CALI_DIV1_LOW, GPADC_CALI_DIV1_DELTA_HI, GPADC_CALI_DIV1_DELTA_LO);
100011e2:	3c040593          	addi	a1,s0,960
100011e6:	1f8047b7          	lui	a5,0x1f804
100011ea:	f3c7a603          	lw	a2,-196(a5) # 1f803f3c <__etext+0xf7fd344>
100011ee:	f407a683          	lw	a3,-192(a5)
100011f2:	3bc40513          	addi	a0,s0,956
100011f6:	314d                	jal	10000e98 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_div2_a, &g_gpadc_div2_b, GPADC_OTP_CALI_DIV2_HIGH, GPADC_OTP_CALI_DIV2_LOW, GPADC_CALI_DIV2_DELTA_HI, GPADC_CALI_DIV2_DELTA_LO);
100011f8:	1f8047b7          	lui	a5,0x1f804
100011fc:	f447a603          	lw	a2,-188(a5) # 1f803f44 <__etext+0xf7fd34c>
10001200:	f487a683          	lw	a3,-184(a5)
10001204:	3c840593          	addi	a1,s0,968
10001208:	3c440513          	addi	a0,s0,964
1000120c:	3171                	jal	10000e98 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_div3_a, &g_gpadc_div3_b, GPADC_OTP_CALI_DIV3_HIGH, GPADC_OTP_CALI_DIV3_LOW, GPADC_CALI_DIV3_DELTA_HI, GPADC_CALI_DIV3_DELTA_LO);
1000120e:	1f8047b7          	lui	a5,0x1f804
10001212:	f4c7a603          	lw	a2,-180(a5) # 1f803f4c <__etext+0xf7fd354>
10001216:	f507a683          	lw	a3,-176(a5)
1000121a:	3d040593          	addi	a1,s0,976
1000121e:	3cc40513          	addi	a0,s0,972
10001222:	399d                	jal	10000e98 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_div4_a, &g_gpadc_div4_b, GPADC_OTP_CALI_DIV4_HIGH, GPADC_OTP_CALI_DIV4_LOW, GPADC_CALI_DIV4_DELTA_HI, GPADC_CALI_DIV4_DELTA_LO);
10001224:	1f8047b7          	lui	a5,0x1f804
10001228:	f547a603          	lw	a2,-172(a5) # 1f803f54 <__etext+0xf7fd35c>
1000122c:	f587a683          	lw	a3,-168(a5)
10001230:	3d840593          	addi	a1,s0,984
10001234:	3d440513          	addi	a0,s0,980
10001238:	3185                	jal	10000e98 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_vbat_a, &g_gpadc_vbat_b, GPADC_OTP_CALI_VBAT_HIGH, GPADC_OTP_CALI_VBAT_LOW, GPADC_CALI_VBAT_DELTA_HI, GPADC_CALI_VBAT_DELTA_LO);
1000123a:	1f8047b7          	lui	a5,0x1f804
1000123e:	f707a603          	lw	a2,-144(a5) # 1f803f70 <__etext+0xf7fd378>
10001242:	f747a683          	lw	a3,-140(a5)
10001246:	3b440593          	addi	a1,s0,948
1000124a:	3b040513          	addi	a0,s0,944
1000124e:	31a9                	jal	10000e98 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    g_gpadc_stat = 1;
10001250:	4785                	li	a5,1
10001252:	3ef400a3          	sb	a5,993(s0)
	*(volatile int *)(0x40000028) |= (1<<15);
10001256:	40000737          	lui	a4,0x40000
1000125a:	571c                	lw	a5,40(a4)
1000125c:	66a1                	lui	a3,0x8
    t &= (~(0x1f<<8));
1000125e:	7679                	lui	a2,0xffffe
	*(volatile int *)(0x40000028) |= (1<<15);
10001260:	8fd5                	or	a5,a5,a3
10001262:	d71c                	sw	a5,40(a4)
                                    (GPADC_InitStruct->GPADC_NegativeInputChannel << 4) |
10001264:	4702                	lw	a4,0(sp)
10001266:	679d                	lui	a5,0x7
10001268:	88078793          	addi	a5,a5,-1920 # 6880 <__RAM_SIZE+0x2880>
1000126c:	00f764b3          	or	s1,a4,a5
10001270:	04c2                	slli	s1,s1,0x10
        GPADC_ANA->GPADC_CTRL =     (GPADC_InitStruct->GPADC_InputDivide << 13)         |
10001272:	400407b7          	lui	a5,0x40040
                                    (GPADC_InitStruct->GPADC_NegativeInputChannel << 4) |
10001276:	80c1                	srli	s1,s1,0x10
        GPADC_ANA->GPADC_CTRL =     (GPADC_InitStruct->GPADC_InputDivide << 13)         |
10001278:	00979223          	sh	s1,4(a5) # 40040004 <__StackTop+0x2003c004>
    GPADC_DIG->GPADC_ACTION =   (GPADC_InitStruct->GPADC_AverageWindow << 12)       |
1000127c:	671d                	lui	a4,0x7
1000127e:	d3b8                	sw	a4,96(a5)
    GPADC_DIG->GPADC_CLK_CTRL = (GPADC_InitStruct->GPADC_ClkDivide << 8)            |
10001280:	30e00713          	li	a4,782
10001284:	dbb8                	sw	a4,112(a5)
    *(volatile int *)(0x42002004) |= 0x301;
10001286:	420026b7          	lui	a3,0x42002
1000128a:	42d8                	lw	a4,4(a3)
    t &= (~(0x1f<<8));
1000128c:	0ff60613          	addi	a2,a2,255 # ffffe0ff <__StackTop+0xdfffa0ff>
    GPADC_InitStruct.GPADC_AverageWindow = GPADC_AVG_NUM_128;
    GPADC_InitStruct.GPADC_ContinueMode = DISABLE;
	gpadc_start_calibration();
    gpadc_init(&GPADC_InitStruct);
    gpadc_cmd(ENABLE); // enable
}
10001290:	40c2                	lw	ra,16(sp)
    *(volatile int *)(0x42002004) |= 0x301;
10001292:	30176713          	ori	a4,a4,769
10001296:	c2d8                	sw	a4,4(a3)
    t = *(volatile int*)(0x40080104);
10001298:	400806b7          	lui	a3,0x40080
1000129c:	10468693          	addi	a3,a3,260 # 40080104 <__StackTop+0x2007c104>
100012a0:	4298                	lw	a4,0(a3)
}
100012a2:	4432                	lw	s0,12(sp)
100012a4:	44a2                	lw	s1,8(sp)
    t &= (~(0x1f<<8));
100012a6:	8f71                	and	a4,a4,a2
    t |= (6 << 8);
100012a8:	60076713          	ori	a4,a4,1536
    *(volatile int*)(0x40080104) = t;
100012ac:	c298                	sw	a4,0(a3)
        GPADC_ANA->GPADC_EN |= (uint32_t)(ENABLE << 1);
100012ae:	0007c703          	lbu	a4,0(a5)
100012b2:	00276713          	ori	a4,a4,2
100012b6:	00e78023          	sb	a4,0(a5)
        GPADC_DIG->GPADC_ACTION |= (uint32_t)(ENABLE << 1);
100012ba:	53b8                	lw	a4,96(a5)
100012bc:	00276713          	ori	a4,a4,2
100012c0:	d3b8                	sw	a4,96(a5)
}
100012c2:	0151                	addi	sp,sp,20
100012c4:	8082                	ret
        aonbg = 2;
100012c6:	4689                	li	a3,2
        rfbg = 10;
100012c8:	4729                	li	a4,10
100012ca:	bdf9                	j	100011a8 <gpadc_channel_Init+0xea>

100012cc <key_block.constprop.0>:
    last_block(h, block, n, n);
    put_state(h, out);
    return 1;
}

static void key_block(uint32_t h[8], uint8_t block[64], const uint8_t *key, uint8_t pad)
100012cc:	1141                	addi	sp,sp,-16
100012ce:	c422                	sw	s0,8(sp)
100012d0:	842e                	mv	s0,a1
{
    memcpy(h, h_init, sizeof(h_init));
100012d2:	100065b7          	lui	a1,0x10006
static void key_block(uint32_t h[8], uint8_t block[64], const uint8_t *key, uint8_t pad)
100012d6:	c226                	sw	s1,4(sp)
    memcpy(h, h_init, sizeof(h_init));
100012d8:	3b058593          	addi	a1,a1,944 # 100063b0 <h_init>
static void key_block(uint32_t h[8], uint8_t block[64], const uint8_t *key, uint8_t pad)
100012dc:	84b2                	mv	s1,a2
    memcpy(h, h_init, sizeof(h_init));
100012de:	02000613          	li	a2,32
static void key_block(uint32_t h[8], uint8_t block[64], const uint8_t *key, uint8_t pad)
100012e2:	c606                	sw	ra,12(sp)
100012e4:	c02a                	sw	a0,0(sp)
    memcpy(h, h_init, sizeof(h_init));
100012e6:	4fb040ef          	jal	10005fe0 <memcpy>
    memset(block, pad, 64);
100012ea:	04000613          	li	a2,64
100012ee:	85a6                	mv	a1,s1
100012f0:	8522                	mv	a0,s0
100012f2:	507040ef          	jal	10005ff8 <memset>
100012f6:	20002737          	lui	a4,0x20002
100012fa:	87a2                	mv	a5,s0
100012fc:	0b870713          	addi	a4,a4,184 # 200020b8 <store>
10001300:	01040613          	addi	a2,s0,16
    for (uint32_t i = 0; i < AUTH_KEY_LEN; i++) block[i] ^= key[i];
10001304:	0007c683          	lbu	a3,0(a5)
10001308:	00474583          	lbu	a1,4(a4)
1000130c:	0785                	addi	a5,a5,1
1000130e:	0705                	addi	a4,a4,1
10001310:	8ead                	xor	a3,a3,a1
10001312:	fed78fa3          	sb	a3,-1(a5)
10001316:	fec797e3          	bne	a5,a2,10001304 <key_block.constprop.0+0x38>
    compress(h, block);
1000131a:	85a2                	mv	a1,s0
}
1000131c:	4422                	lw	s0,8(sp)
    compress(h, block);
1000131e:	4502                	lw	a0,0(sp)
}
10001320:	40b2                	lw	ra,12(sp)
10001322:	4492                	lw	s1,4(sp)
10001324:	0141                	addi	sp,sp,16
    compress(h, block);
10001326:	0ffff317          	auipc	t1,0xffff
1000132a:	79230067          	jr	1938(t1) # 20000ab8 <compress>

1000132e <ble_hmac.constprop.0.isra.0>:

int ble_hmac(const uint8_t key[AUTH_KEY_LEN], uint8_t domain, const uint8_t *a, uint32_t na,
1000132e:	f7c10113          	addi	sp,sp,-132
10001332:	dea2                	sw	s0,124(sp)
             const uint8_t *b, uint32_t nb, uint8_t out[32])
{
    uint32_t h[8];
    uint8_t  block[64];
    uint32_t n = 1U + na + nb;
10001334:	00e60433          	add	s0,a2,a4
int ble_hmac(const uint8_t key[AUTH_KEY_LEN], uint8_t domain, const uint8_t *a, uint32_t na,
10001338:	dca6                	sw	s1,120(sp)
1000133a:	ca2a                	sw	a0,20(sp)
1000133c:	c42e                	sw	a1,8(sp)
1000133e:	84b2                	mv	s1,a2
10001340:	c03e                	sw	a5,0(sp)

    if (na > AUTH_MSG_MAX || nb > AUTH_MSG_MAX || n > AUTH_MSG_MAX) return 0;

    key_block(h, block, key, 0x36U);                /* 안쪽 */
10001342:	03600613          	li	a2,54
    uint32_t n = 1U + na + nb;
10001346:	00140793          	addi	a5,s0,1
    key_block(h, block, key, 0x36U);                /* 안쪽 */
1000134a:	182c                	addi	a1,sp,56
1000134c:	0828                	addi	a0,sp,24
    uint32_t n = 1U + na + nb;
1000134e:	c83a                	sw	a4,16(sp)
int ble_hmac(const uint8_t key[AUTH_KEY_LEN], uint8_t domain, const uint8_t *a, uint32_t na,
10001350:	c106                	sw	ra,128(sp)
10001352:	c636                	sw	a3,12(sp)
    uint32_t n = 1U + na + nb;
10001354:	c23e                	sw	a5,4(sp)
    key_block(h, block, key, 0x36U);                /* 안쪽 */
10001356:	3f9d                	jal	100012cc <key_block.constprop.0>
    block[0] = domain;
10001358:	4352                	lw	t1,20(sp)
    memcpy(&block[1], a, na);
1000135a:	45a2                	lw	a1,8(sp)
1000135c:	8626                	mv	a2,s1
1000135e:	03910513          	addi	a0,sp,57
    block[0] = domain;
10001362:	02610c23          	sb	t1,56(sp)
    memcpy(&block[1], a, na);
10001366:	47b040ef          	jal	10005fe0 <memcpy>
    if (nb) memcpy(&block[1U + na], b, nb);
1000136a:	4742                	lw	a4,16(sp)
1000136c:	cb09                	beqz	a4,1000137e <ble_hmac.constprop.0.isra.0+0x50>
1000136e:	45b2                	lw	a1,12(sp)
10001370:	00148513          	addi	a0,s1,1 # 40000001 <__StackTop+0x1fffc001>
10001374:	183c                	addi	a5,sp,56
10001376:	4655                	li	a2,21
10001378:	953e                	add	a0,a0,a5
1000137a:	467040ef          	jal	10005fe0 <memcpy>
    last_block(h, block, n, 64U + n);
1000137e:	04140793          	addi	a5,s0,65
    block[n] = 0x80U;
10001382:	0838                	addi	a4,sp,24
    last_block(h, block, n, 64U + n);
10001384:	c43e                	sw	a5,8(sp)
    block[n] = 0x80U;
10001386:	06140793          	addi	a5,s0,97
1000138a:	00e78633          	add	a2,a5,a4
    memset(&block[n + 1U], 0, 63U - n);
1000138e:	4792                	lw	a5,4(sp)
    block[n] = 0x80U;
10001390:	f8000493          	li	s1,-128
10001394:	fc960023          	sb	s1,-64(a2)
    memset(&block[n + 1U], 0, 63U - n);
10001398:	03f00613          	li	a2,63
1000139c:	8e1d                	sub	a2,a2,a5
1000139e:	00240513          	addi	a0,s0,2
100013a2:	183c                	addi	a5,sp,56
100013a4:	4581                	li	a1,0
100013a6:	953e                	add	a0,a0,a5
100013a8:	451040ef          	jal	10005ff8 <memset>
    block[62] = (uint8_t)((total * 8U) >> 8);
100013ac:	47a2                	lw	a5,8(sp)
    compress(h, block);
100013ae:	182c                	addi	a1,sp,56
100013b0:	0828                	addi	a0,sp,24
    block[62] = (uint8_t)((total * 8U) >> 8);
100013b2:	078e                	slli	a5,a5,0x3
100013b4:	0087d713          	srli	a4,a5,0x8
100013b8:	06e10b23          	sb	a4,118(sp)
    block[63] = (uint8_t)(total * 8U);
100013bc:	06f10ba3          	sb	a5,119(sp)
    compress(h, block);
100013c0:	0ffff097          	auipc	ra,0xffff
100013c4:	6f8080e7          	jalr	1784(ra) # 20000ab8 <compress>
    put_state(h, out);                              /* 안쪽 결과를 잠시 out 에 */
100013c8:	4582                	lw	a1,0(sp)
100013ca:	0828                	addi	a0,sp,24
100013cc:	fc9fe0ef          	jal	10000394 <put_state>

    key_block(h, block, key, 0x5cU);                /* 바깥쪽 */
100013d0:	182c                	addi	a1,sp,56
100013d2:	0828                	addi	a0,sp,24
100013d4:	05c00613          	li	a2,92
100013d8:	3dd5                	jal	100012cc <key_block.constprop.0>
    memcpy(block, out, 32);
100013da:	4582                	lw	a1,0(sp)
100013dc:	02000613          	li	a2,32
100013e0:	1828                	addi	a0,sp,56
100013e2:	3ff040ef          	jal	10005fe0 <memcpy>
    memset(&block[n + 1U], 0, 63U - n);
100013e6:	467d                	li	a2,31
100013e8:	4581                	li	a1,0
100013ea:	05910513          	addi	a0,sp,89
    block[n] = 0x80U;
100013ee:	04910c23          	sb	s1,88(sp)
    memset(&block[n + 1U], 0, 63U - n);
100013f2:	407040ef          	jal	10005ff8 <memset>
    block[62] = (uint8_t)((total * 8U) >> 8);
100013f6:	478d                	li	a5,3
    compress(h, block);
100013f8:	182c                	addi	a1,sp,56
100013fa:	0828                	addi	a0,sp,24
    block[62] = (uint8_t)((total * 8U) >> 8);
100013fc:	06f10b23          	sb	a5,118(sp)
    compress(h, block);
10001400:	0ffff097          	auipc	ra,0xffff
10001404:	6b8080e7          	jalr	1720(ra) # 20000ab8 <compress>
    last_block(h, block, 32U, 64U + 32U);
    put_state(h, out);
10001408:	4582                	lw	a1,0(sp)
1000140a:	0828                	addi	a0,sp,24
1000140c:	f89fe0ef          	jal	10000394 <put_state>
    return 1;
}
10001410:	408a                	lw	ra,128(sp)
10001412:	5476                	lw	s0,124(sp)
10001414:	54e6                	lw	s1,120(sp)
10001416:	08410113          	addi	sp,sp,132
1000141a:	8082                	ret

1000141c <settings_save>:
        settings_save();
    }
}

void settings_save(void)
{
1000141c:	1141                	addi	sp,sp,-16
1000141e:	c226                	sw	s1,4(sp)
    uint32_t magic = SETTINGS_MAGIC;
10001420:	a5a5a7b7          	lui	a5,0xa5a5a
    /* 같은 내용이면 쓰지 않음 (섹터를 지우는 동안에는 인터럽트가 밀림) */
    if (saved_valid && memcmp(&saved, &cfg, sizeof(cfg)) == 0) return;
10001424:	200024b7          	lui	s1,0x20002
{
10001428:	c422                	sw	s0,8(sp)
    uint32_t magic = SETTINGS_MAGIC;
1000142a:	5a578793          	addi	a5,a5,1445 # a5a5a5a5 <__StackTop+0x85a565a5>
{
1000142e:	c606                	sw	ra,12(sp)
    if (saved_valid && memcmp(&saved, &cfg, sizeof(cfg)) == 0) return;
10001430:	cd448493          	addi	s1,s1,-812 # 20001cd4 <state>
    uint32_t magic = SETTINGS_MAGIC;
10001434:	c03e                	sw	a5,0(sp)
    if (saved_valid && memcmp(&saved, &cfg, sizeof(cfg)) == 0) return;
10001436:	4044c783          	lbu	a5,1028(s1)
1000143a:	200025b7          	lui	a1,0x20002
1000143e:	20002437          	lui	s0,0x20002
10001442:	ce458593          	addi	a1,a1,-796 # 20001ce4 <cfg>
10001446:	0dc40413          	addi	s0,s0,220 # 200020dc <saved>
1000144a:	cb91                	beqz	a5,1000145e <settings_save+0x42>
1000144c:	4651                	li	a2,20
1000144e:	8522                	mv	a0,s0
10001450:	3bb040ef          	jal	1000600a <memcmp>
10001454:	200027b7          	lui	a5,0x20002
10001458:	ce478593          	addi	a1,a5,-796 # 20001ce4 <cfg>
1000145c:	cd1d                	beqz	a0,1000149a <settings_save+0x7e>
    saved = cfg;
1000145e:	4651                	li	a2,20
10001460:	8522                	mv	a0,s0
10001462:	37f040ef          	jal	10005fe0 <memcpy>
    saved_valid = 1;
10001466:	4785                	li	a5,1
    flash_sector_erase(SETTINGS_ADDR);
10001468:	1003c537          	lui	a0,0x1003c
    saved_valid = 1;
1000146c:	40f48223          	sb	a5,1028(s1)
    flash_sector_erase(SETTINGS_ADDR);
10001470:	0ffff097          	auipc	ra,0xffff
10001474:	456080e7          	jalr	1110(ra) # 200008c6 <flash_sector_erase>
    flash_write(SETTINGS_ADDR, (uint8_t *)&magic, sizeof(magic));
10001478:	4611                	li	a2,4
1000147a:	858a                	mv	a1,sp
1000147c:	1003c537          	lui	a0,0x1003c
10001480:	10000097          	auipc	ra,0x10000
10001484:	8dc080e7          	jalr	-1828(ra) # 20000d5c <flash_write>
    flash_write(SETTINGS_ADDR + sizeof(magic), (uint8_t *)&saved, sizeof(saved));
10001488:	1003c537          	lui	a0,0x1003c
1000148c:	4651                	li	a2,20
1000148e:	85a2                	mv	a1,s0
10001490:	0511                	addi	a0,a0,4 # 1003c004 <__etext+0x3540c>
10001492:	10000097          	auipc	ra,0x10000
10001496:	8ca080e7          	jalr	-1846(ra) # 20000d5c <flash_write>
}
1000149a:	40b2                	lw	ra,12(sp)
1000149c:	4422                	lw	s0,8(sp)
1000149e:	4492                	lw	s1,4(sp)
100014a0:	0141                	addi	sp,sp,16
100014a2:	8082                	ret

100014a4 <brightness_step>:
{
100014a4:	1171                	addi	sp,sp,-4
    uint8_t *p = (cfg.mode == MODE_MANUAL) ? &cfg.manual_pct : &cfg.on_pct;
100014a6:	20002737          	lui	a4,0x20002
{
100014aa:	c006                	sw	ra,0(sp)
    uint8_t *p = (cfg.mode == MODE_MANUAL) ? &cfg.manual_pct : &cfg.on_pct;
100014ac:	cd470713          	addi	a4,a4,-812 # 20001cd4 <state>
100014b0:	01074783          	lbu	a5,16(a4)
100014b4:	e39d                	bnez	a5,100014da <brightness_step+0x36>
100014b6:	02374783          	lbu	a5,35(a4)
100014ba:	02370713          	addi	a4,a4,35
    if (up) v = (v + BRIGHT_STEP_PCT > 100U) ? 100U : v + BRIGHT_STEP_PCT;
100014be:	c115                	beqz	a0,100014e2 <brightness_step+0x3e>
100014c0:	0795                	addi	a5,a5,5
100014c2:	06400693          	li	a3,100
100014c6:	00f6f363          	bgeu	a3,a5,100014cc <brightness_step+0x28>
100014ca:	87b6                	mv	a5,a3
    *p = (uint8_t)v;
100014cc:	00f70023          	sb	a5,0(a4)
    settings_save();
100014d0:	37b1                	jal	1000141c <settings_save>
}
100014d2:	4082                	lw	ra,0(sp)
100014d4:	0111                	addi	sp,sp,4
    lamp_refresh_brightness();
100014d6:	cc4ff06f          	j	1000099a <lamp_refresh_brightness>
    uint8_t *p = (cfg.mode == MODE_MANUAL) ? &cfg.manual_pct : &cfg.on_pct;
100014da:	01274783          	lbu	a5,18(a4)
100014de:	0749                	addi	a4,a4,18
100014e0:	bff9                	j	100014be <brightness_step+0x1a>
    else    v = (v < BRIGHT_MIN_PCT + BRIGHT_STEP_PCT) ? BRIGHT_MIN_PCT : v - BRIGHT_STEP_PCT;
100014e2:	46bd                	li	a3,15
100014e4:	00d7f363          	bgeu	a5,a3,100014ea <brightness_step+0x46>
100014e8:	87b6                	mv	a5,a3
100014ea:	17ed                	addi	a5,a5,-5
100014ec:	b7c5                	j	100014cc <brightness_step+0x28>

100014ee <chase_learn_begin>:
    group_send_custom(SUB_CLAIM, pos, 1);
    lamp_seq_start(SEQ_ACK, 0);                 /* 번호를 받은 기기 표시 */
}

void chase_learn_begin(void)
{
100014ee:	1161                	addi	sp,sp,-8
100014f0:	c022                	sw	s0,0(sp)
    cfg.flags = (uint8_t)((cfg.flags | FL_CHASE) & ~FL_POS);     /* 전부 다시 학습 */
100014f2:	20002437          	lui	s0,0x20002
100014f6:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
{
100014fa:	c206                	sw	ra,4(sp)
    cfg.flags = (uint8_t)((cfg.flags | FL_CHASE) & ~FL_POS);     /* 전부 다시 학습 */
100014fc:	01144783          	lbu	a5,17(s0)
10001500:	fc07f793          	andi	a5,a5,-64
10001504:	0207e793          	ori	a5,a5,32
10001508:	00f408a3          	sb	a5,17(s0)
    settings_save();
1000150c:	3f01                	jal	1000141c <settings_save>
    learning = 1;
1000150e:	4505                	li	a0,1
    next_pos = 1;
10001510:	200007b7          	lui	a5,0x20000
10001514:	0ca78223          	sb	a0,196(a5) # 200000c4 <next_pos>
    learn_t0 = NOW();
10001518:	441c                	lw	a5,8(s0)
    learning = 1;
1000151a:	40a40e23          	sb	a0,1052(s0)
    prev_det = 1;                               /* 지금 감지 중이면 한 번 끊긴 뒤부터 */
1000151e:	42a40223          	sb	a0,1060(s0)
    on_pending = 0;
10001522:	420402a3          	sb	zero,1061(s0)
    learn_t0 = NOW();
10001526:	42f42023          	sw	a5,1056(s0)
    lamp_seq_start(SEQ_BOOT, 0);
}
1000152a:	4402                	lw	s0,0(sp)
1000152c:	4092                	lw	ra,4(sp)
    lamp_seq_start(SEQ_BOOT, 0);
1000152e:	4581                	li	a1,0
}
10001530:	0121                	addi	sp,sp,8
    lamp_seq_start(SEQ_BOOT, 0);
10001532:	b2e5                	j	10000f1a <lamp_seq_start>

10001534 <chase_disable>:

void chase_disable(void)
{
10001534:	1161                	addi	sp,sp,-8
10001536:	c022                	sw	s0,0(sp)
    cfg.flags &= (uint8_t)~FL_CHASE;
10001538:	20002437          	lui	s0,0x20002
{
1000153c:	c206                	sw	ra,4(sp)
    cfg.flags &= (uint8_t)~FL_CHASE;
1000153e:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
10001542:	01144783          	lbu	a5,17(s0)
10001546:	fdf7f793          	andi	a5,a5,-33
1000154a:	00f408a3          	sb	a5,17(s0)
    settings_save();
1000154e:	35f9                	jal	1000141c <settings_save>
    learning = 0;
10001550:	40040e23          	sb	zero,1052(s0)
    on_pending = 0;
10001554:	420402a3          	sb	zero,1061(s0)
    lamp_seq_start(SEQ_BOOT, 0);
}
10001558:	4402                	lw	s0,0(sp)
1000155a:	4092                	lw	ra,4(sp)
    lamp_seq_start(SEQ_BOOT, 0);
1000155c:	4581                	li	a1,0
1000155e:	4505                	li	a0,1
}
10001560:	0121                	addi	sp,sp,8
    lamp_seq_start(SEQ_BOOT, 0);
10001562:	ba65                	j	10000f1a <lamp_seq_start>

10001564 <setting_apply>:
/* 그룹 명령 02 ~ 07. 모드(센서 / 강제 ON, OFF)는 바꾸지 않고, 확인 표시 없이 적용 */
static void setting_apply(uint8_t op, uint32_t v)
{
    static const uint32_t sens[] = { SENS_L1, SENS_L2, SENS_L3, SENS_L4, SENS_L5, SENS_L6 };

    switch (op) {
10001564:	ffe50793          	addi	a5,a0,-2
10001568:	0ff7f793          	zext.b	a5,a5
1000156c:	4715                	li	a4,5
1000156e:	0af76b63          	bltu	a4,a5,10001624 <setting_apply+0xc0>
10001572:	10006737          	lui	a4,0x10006
10001576:	078a                	slli	a5,a5,0x2
10001578:	05470713          	addi	a4,a4,84 # 10006054 <memcmp+0x4a>
1000157c:	97ba                	add	a5,a5,a4
1000157e:	439c                	lw	a5,0(a5)
{
10001580:	1151                	addi	sp,sp,-12
10001582:	c222                	sw	s0,4(sp)
10001584:	20002437          	lui	s0,0x20002
10001588:	c026                	sw	s1,0(sp)
1000158a:	c406                	sw	ra,8(sp)
1000158c:	84aa                	mv	s1,a0
1000158e:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
    switch (op) {
10001592:	8782                	jr	a5
    case OP_SENS:    cfg.sens = sens[v - 1U]; break;
10001594:	100067b7          	lui	a5,0x10006
10001598:	15fd                	addi	a1,a1,-1
1000159a:	058a                	slli	a1,a1,0x2
1000159c:	55078793          	addi	a5,a5,1360 # 10006550 <sens.7>
100015a0:	97ae                	add	a5,a5,a1
100015a2:	439c                	lw	a5,0(a5)
100015a4:	c85c                	sw	a5,20(s0)
    case OP_ON_PCT:  cfg.on_pct = (uint8_t)v; break;
    case OP_LUX:     cfg.lux_mv = k_lux[v]; break;
    case OP_FADE:    cfg.flags = (uint8_t)(v ? (cfg.flags | FL_FADE) : (cfg.flags & ~FL_FADE)); break;
    default:         return;
    }
    settings_save();
100015a6:	3d9d                	jal	1000141c <settings_save>
    if (!lamp_seq_running()) {                      /* 부팅/확인 표시 중이면 끝날 때 새 값이 적용됨 */
100015a8:	545c                	lw	a5,44(s0)
100015aa:	eba5                	bnez	a5,1000161a <setting_apply+0xb6>
        lamp_state_t s = lamp_state();
        if (op == OP_STANDBY && s == LAMP_STANDBY) lamp_restore(s);
100015ac:	4791                	li	a5,4
100015ae:	04f49d63          	bne	s1,a5,10001608 <setting_apply+0xa4>
100015b2:	4008                	lw	a0,0(s0)
100015b4:	478d                	li	a5,3
100015b6:	06f51263          	bne	a0,a5,1000161a <setting_apply+0xb6>
        if (op == OP_ON_PCT) lamp_refresh_brightness();
    }
}
100015ba:	4412                	lw	s0,4(sp)
100015bc:	40a2                	lw	ra,8(sp)
100015be:	4482                	lw	s1,0(sp)
100015c0:	0131                	addi	sp,sp,12
        if (op == OP_STANDBY && s == LAMP_STANDBY) lamp_restore(s);
100015c2:	b7eff06f          	j	10000940 <lamp_restore>
    case OP_HOLD:    cfg.hold_ms = v * 1000U; break;
100015c6:	3e800793          	li	a5,1000
100015ca:	02f587b3          	mul	a5,a1,a5
100015ce:	cc1c                	sw	a5,24(s0)
100015d0:	bfd9                	j	100015a6 <setting_apply+0x42>
    case OP_STANDBY: cfg.standby_pct = (uint8_t)v; break;
100015d2:	00b409a3          	sb	a1,19(s0)
100015d6:	bfc1                	j	100015a6 <setting_apply+0x42>
    case OP_ON_PCT:  cfg.on_pct = (uint8_t)v; break;
100015d8:	00b40923          	sb	a1,18(s0)
100015dc:	b7e9                	j	100015a6 <setting_apply+0x42>
    case OP_LUX:     cfg.lux_mv = k_lux[v]; break;
100015de:	100067b7          	lui	a5,0x10006
100015e2:	14c78793          	addi	a5,a5,332 # 1000614c <hold.8>
100015e6:	0586                	slli	a1,a1,0x1
100015e8:	95be                	add	a1,a1,a5
100015ea:	2845d783          	lhu	a5,644(a1)
100015ee:	02f41023          	sh	a5,32(s0)
100015f2:	bf55                	j	100015a6 <setting_apply+0x42>
    case OP_FADE:    cfg.flags = (uint8_t)(v ? (cfg.flags | FL_FADE) : (cfg.flags & ~FL_FADE)); break;
100015f4:	01144703          	lbu	a4,17(s0)
100015f8:	0bf77793          	andi	a5,a4,191
100015fc:	c199                	beqz	a1,10001602 <setting_apply+0x9e>
100015fe:	04076793          	ori	a5,a4,64
10001602:	00f408a3          	sb	a5,17(s0)
10001606:	b745                	j	100015a6 <setting_apply+0x42>
        if (op == OP_ON_PCT) lamp_refresh_brightness();
10001608:	4795                	li	a5,5
1000160a:	00f49863          	bne	s1,a5,1000161a <setting_apply+0xb6>
}
1000160e:	4412                	lw	s0,4(sp)
10001610:	40a2                	lw	ra,8(sp)
10001612:	4482                	lw	s1,0(sp)
10001614:	0131                	addi	sp,sp,12
        if (op == OP_ON_PCT) lamp_refresh_brightness();
10001616:	b84ff06f          	j	1000099a <lamp_refresh_brightness>
}
1000161a:	40a2                	lw	ra,8(sp)
1000161c:	4412                	lw	s0,4(sp)
1000161e:	4482                	lw	s1,0(sp)
10001620:	0131                	addi	sp,sp,12
10001622:	8082                	ret
10001624:	8082                	ret

10001626 <store_save>:
{
10001626:	1171                	addi	sp,sp,-4
    store.magic = STORE_MAGIC;
10001628:	20002737          	lui	a4,0x20002
1000162c:	314557b7          	lui	a5,0x31455
10001630:	cd470713          	addi	a4,a4,-812 # 20001cd4 <state>
10001634:	c4278793          	addi	a5,a5,-958 # 31454c42 <__StackTop+0x11450c42>
{
10001638:	c006                	sw	ra,0(sp)
    store.magic = STORE_MAGIC;
1000163a:	3ef72223          	sw	a5,996(a4)
    uint32_t sum = 0x5A5A5A5AU;
1000163e:	5a5a67b7          	lui	a5,0x5a5a6
    for (uint32_t i = 0; i < sizeof(*s) - sizeof(s->check); i++) sum = sum * 31U + p[i];
10001642:	4681                	li	a3,0
    uint32_t sum = 0x5A5A5A5AU;
10001644:	a5a78793          	addi	a5,a5,-1446 # 5a5a5a5a <__StackTop+0x3a5a1a5a>
    for (uint32_t i = 0; i < sizeof(*s) - sizeof(s->check); i++) sum = sum * 31U + p[i];
10001648:	437d                	li	t1,31
1000164a:	3e470593          	addi	a1,a4,996
1000164e:	4671                	li	a2,28
10001650:	026787b3          	mul	a5,a5,t1
10001654:	00d58533          	add	a0,a1,a3
10001658:	00054503          	lbu	a0,0(a0)
1000165c:	0685                	addi	a3,a3,1
1000165e:	97aa                	add	a5,a5,a0
10001660:	fec698e3          	bne	a3,a2,10001650 <store_save+0x2a>
    flash_sector_erase(STORE_ADDR);
10001664:	1003d537          	lui	a0,0x1003d
    store.check = store_sum(&store);
10001668:	40f72023          	sw	a5,1024(a4)
    dirty = 0;
1000166c:	42070323          	sb	zero,1062(a4)
    flash_sector_erase(STORE_ADDR);
10001670:	0ffff097          	auipc	ra,0xffff
10001674:	256080e7          	jalr	598(ra) # 200008c6 <flash_sector_erase>
}
10001678:	4082                	lw	ra,0(sp)
    flash_write(STORE_ADDR, (uint8_t *)&store, sizeof(store));
1000167a:	200027b7          	lui	a5,0x20002
1000167e:	02000613          	li	a2,32
10001682:	0b878593          	addi	a1,a5,184 # 200020b8 <store>
10001686:	1003d537          	lui	a0,0x1003d
}
1000168a:	0111                	addi	sp,sp,4
    flash_write(STORE_ADDR, (uint8_t *)&store, sizeof(store));
1000168c:	0ffff317          	auipc	t1,0xffff
10001690:	6d030067          	jr	1744(t1) # 20000d5c <flash_write>

10001694 <frame_send>:
    return _u32_tick;
10001694:	200027b7          	lui	a5,0x20002
10001698:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
1000169c:	4794                	lw	a3,8(a5)
    diag_tx_t = NOW();
1000169e:	40078793          	addi	a5,a5,1024
    diag_tx_n++;
100016a2:	57d8                	lw	a4,44(a5)
    diag_tx_t = NOW();
100016a4:	d794                	sw	a3,40(a5)
    rf_alive_t = NOW();
100016a6:	db94                	sw	a3,48(a5)
    diag_tx_n++;
100016a8:	0705                	addi	a4,a4,1
100016aa:	d7d8                	sw	a4,44(a5)
    rf_private_2g4_tx_data(p, MAX_RF_LENGTH, rf_cfg.channel);
100016ac:	200007b7          	lui	a5,0x20000
100016b0:	0c87d603          	lhu	a2,200(a5) # 200000c8 <rf_cfg>
100016b4:	02700593          	li	a1,39
100016b8:	6160406f          	j	10005cce <rf_private_2g4_tx_data>

100016bc <resend_task>:
{
100016bc:	1141                	addi	sp,sp,-16
100016be:	c422                	sw	s0,8(sp)
100016c0:	c606                	sw	ra,12(sp)
100016c2:	c226                	sw	s1,4(sp)
    if (!r->active || !ELAPSED(r->t0, MS2US(r->gap_ms))) return;
100016c4:	00054783          	lbu	a5,0(a0) # 1003d000 <__etext+0x36408>
{
100016c8:	842a                	mv	s0,a0
    if (!r->active || !ELAPSED(r->t0, MS2US(r->gap_ms))) return;
100016ca:	c7a1                	beqz	a5,10001712 <resend_task+0x56>
100016cc:	200024b7          	lui	s1,0x20002
100016d0:	cd448493          	addi	s1,s1,-812 # 20001cd4 <state>
100016d4:	415c                	lw	a5,4(a0)
100016d6:	4498                	lw	a4,8(s1)
100016d8:	3e800693          	li	a3,1000
100016dc:	8f1d                	sub	a4,a4,a5
100016de:	00354783          	lbu	a5,3(a0)
100016e2:	02d787b3          	mul	a5,a5,a3
100016e6:	02f76663          	bltu	a4,a5,10001712 <resend_task+0x56>
    if (r->count < r->total) {
100016ea:	00154783          	lbu	a5,1(a0)
100016ee:	00254703          	lbu	a4,2(a0)
100016f2:	02e7f563          	bgeu	a5,a4,1000171c <resend_task+0x60>
        r->count++;
100016f6:	0785                	addi	a5,a5,1
100016f8:	00f400a3          	sb	a5,1(s0)
100016fc:	852e                	mv	a0,a1
100016fe:	c032                	sw	a2,0(sp)
        frame_send(buf);
10001700:	3f51                	jal	10001694 <frame_send>
10001702:	449c                	lw	a5,8(s1)
static uint8_t resend_gap(uint32_t spread) { return (uint8_t)(NOW() % spread + 10U); }
10001704:	4602                	lw	a2,0(sp)
        r->t0 = NOW();
10001706:	c05c                	sw	a5,4(s0)
static uint8_t resend_gap(uint32_t spread) { return (uint8_t)(NOW() % spread + 10U); }
10001708:	02c7f7b3          	remu	a5,a5,a2
1000170c:	07a9                	addi	a5,a5,10
        r->gap_ms = resend_gap(spread);
1000170e:	00f401a3          	sb	a5,3(s0)
}
10001712:	40b2                	lw	ra,12(sp)
10001714:	4422                	lw	s0,8(sp)
10001716:	4492                	lw	s1,4(sp)
10001718:	0141                	addi	sp,sp,16
1000171a:	8082                	ret
        r->active = 0;
1000171c:	00050023          	sb	zero,0(a0)
10001720:	bfcd                	j	10001712 <resend_task+0x56>

10001722 <group_send_custom.constprop.0>:
void group_send_custom(uint8_t sub, uint8_t arg, uint8_t resend)
10001722:	1121                	addi	sp,sp,-24
    if (cfg.group == GROUP_NONE) return;
10001724:	200026b7          	lui	a3,0x20002
void group_send_custom(uint8_t sub, uint8_t arg, uint8_t resend)
10001728:	c626                	sw	s1,12(sp)
1000172a:	ca06                	sw	ra,20(sp)
1000172c:	c822                	sw	s0,16(sp)
    if (cfg.group == GROUP_NONE) return;
1000172e:	cd468493          	addi	s1,a3,-812 # 20001cd4 <state>
10001732:	0224c703          	lbu	a4,34(s1)
void group_send_custom(uint8_t sub, uint8_t arg, uint8_t resend)
10001736:	c42e                	sw	a1,8(sp)
    if (cfg.group == GROUP_NONE) return;
10001738:	0ff00793          	li	a5,255
1000173c:	06f70063          	beq	a4,a5,1000179c <group_send_custom.constprop.0+0x7a>
10001740:	842a                	mv	s0,a0
    ble_group_busy();
10001742:	c7dfe0ef          	jal	100003be <ble_group_busy>
    frame_fill(tx_ir, cfg.group, new_id(PKT_IR), PKT_IR, code, group_my_id());
10001746:	0224c783          	lbu	a5,34(s1)
1000174a:	4505                	li	a0,1
1000174c:	c03e                	sw	a5,0(sp)
1000174e:	b5dfe0ef          	jal	100002aa <new_id>
10001752:	c22a                	sw	a0,4(sp)
10001754:	baffe0ef          	jal	10000302 <group_my_id>
    uint32_t code = ((uint32_t)CMD_CUSTOM << 24) | ((uint32_t)sub << 16) | ((uint32_t)arg << 8) | 0x45U;
10001758:	45a2                	lw	a1,8(sp)
1000175a:	01041713          	slli	a4,s0,0x10
    frame_fill(tx_ir, cfg.group, new_id(PKT_IR), PKT_IR, code, group_my_id());
1000175e:	4612                	lw	a2,4(sp)
    uint32_t code = ((uint32_t)CMD_CUSTOM << 24) | ((uint32_t)sub << 16) | ((uint32_t)arg << 8) | 0x45U;
10001760:	05a2                	slli	a1,a1,0x8
10001762:	8dd9                	or	a1,a1,a4
    frame_fill(tx_ir, cfg.group, new_id(PKT_IR), PKT_IR, code, group_my_id());
10001764:	5c000737          	lui	a4,0x5c000
10001768:	04570713          	addi	a4,a4,69 # 5c000045 <__StackTop+0x3bffc045>
1000176c:	8f4d                	or	a4,a4,a1
1000176e:	4582                	lw	a1,0(sp)
10001770:	87aa                	mv	a5,a0
10001772:	4685                	li	a3,1
10001774:	43448513          	addi	a0,s1,1076
10001778:	ffeff0ef          	jal	10000f76 <frame_fill>
    frame_send(tx_ir);
1000177c:	200027b7          	lui	a5,0x20002
10001780:	10878513          	addi	a0,a5,264 # 20002108 <tx_ir>
10001784:	3f01                	jal	10001694 <frame_send>
}
10001786:	4442                	lw	s0,16(sp)
10001788:	40d2                	lw	ra,20(sp)
1000178a:	44b2                	lw	s1,12(sp)
    if (resend) resend_start(&rs_ir, 20);
1000178c:	20000537          	lui	a0,0x20000
10001790:	45d1                	li	a1,20
10001792:	11450513          	addi	a0,a0,276 # 20000114 <rs_ir>
}
10001796:	0161                	addi	sp,sp,24
    if (resend) resend_start(&rs_ir, 20);
10001798:	b4dfe06f          	j	100002e4 <resend_start>
}
1000179c:	40d2                	lw	ra,20(sp)
1000179e:	4442                	lw	s0,16(sp)
100017a0:	44b2                	lw	s1,12(sp)
100017a2:	0161                	addi	sp,sp,24
100017a4:	8082                	ret

100017a6 <claim.part.0>:
static void claim(uint8_t pos)
100017a6:	1161                	addi	sp,sp,-8
    cfg.flags = (uint8_t)((cfg.flags & ~FL_POS) | pos);
100017a8:	20002737          	lui	a4,0x20002
100017ac:	cd470713          	addi	a4,a4,-812 # 20001cd4 <state>
static void claim(uint8_t pos)
100017b0:	c206                	sw	ra,4(sp)
    cfg.flags = (uint8_t)((cfg.flags & ~FL_POS) | pos);
100017b2:	01174783          	lbu	a5,17(a4)
100017b6:	c02a                	sw	a0,0(sp)
100017b8:	9b81                	andi	a5,a5,-32
100017ba:	8fc9                	or	a5,a5,a0
100017bc:	00f708a3          	sb	a5,17(a4)
    settings_save();
100017c0:	39b1                	jal	1000141c <settings_save>
    if (next_pos <= pos) next_pos = (uint8_t)(pos + 1U);
100017c2:	200007b7          	lui	a5,0x20000
100017c6:	0c078793          	addi	a5,a5,192 # 200000c0 <floor_hold>
100017ca:	0047c703          	lbu	a4,4(a5)
100017ce:	4582                	lw	a1,0(sp)
100017d0:	00e5e663          	bltu	a1,a4,100017dc <claim.part.0+0x36>
100017d4:	00158713          	addi	a4,a1,1
100017d8:	00e78223          	sb	a4,4(a5)
    group_send_custom(SUB_CLAIM, pos, 1);
100017dc:	450d                	li	a0,3
100017de:	3791                	jal	10001722 <group_send_custom.constprop.0>
}
100017e0:	4092                	lw	ra,4(sp)
    lamp_seq_start(SEQ_ACK, 0);                 /* 번호를 받은 기기 표시 */
100017e2:	4581                	li	a1,0
100017e4:	4509                	li	a0,2
}
100017e6:	0121                	addi	sp,sp,8
    lamp_seq_start(SEQ_ACK, 0);                 /* 번호를 받은 기기 표시 */
100017e8:	f32ff06f          	j	10000f1a <lamp_seq_start>

100017ec <rf_kick>:
 *   quiet : RF_WD_QUIET_MS 동안 받은 것도 보낸 것도 없음 (idle 판정이 안 맞을 때를 위한 대비) */
#if (RF_WATCHDOG)
static uint32_t wd_idle_n, wd_quiet_n;

static void rf_kick(void)
{
100017ec:	1161                	addi	sp,sp,-8
    rf_private_2g4_tx_data(tx_kick, MAX_RF_LENGTH, rf_cfg.channel);
100017ee:	200007b7          	lui	a5,0x20000
{
100017f2:	c022                	sw	s0,0(sp)
    rf_private_2g4_tx_data(tx_kick, MAX_RF_LENGTH, rf_cfg.channel);
100017f4:	0c87d603          	lhu	a2,200(a5) # 200000c8 <rf_cfg>
100017f8:	20002437          	lui	s0,0x20002
100017fc:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
10001800:	45c40513          	addi	a0,s0,1116
10001804:	02700593          	li	a1,39
{
10001808:	c206                	sw	ra,4(sp)
    rf_private_2g4_tx_data(tx_kick, MAX_RF_LENGTH, rf_cfg.channel);
1000180a:	4c4040ef          	jal	10005cce <rf_private_2g4_tx_data>
    rf_alive_t = NOW();
1000180e:	441c                	lw	a5,8(s0)
}
10001810:	4092                	lw	ra,4(sp)
    rf_alive_t = NOW();
10001812:	42f42823          	sw	a5,1072(s0)
}
10001816:	4402                	lw	s0,0(sp)
10001818:	0121                	addi	sp,sp,8
1000181a:	8082                	ret

1000181c <status_send>:
{
1000181c:	7179                	addi	sp,sp,-48
1000181e:	20002337          	lui	t1,0x20002
10001822:	d226                	sw	s1,36(sp)
10001824:	cd430493          	addi	s1,t1,-812 # 20001cd4 <state>
10001828:	4844d703          	lhu	a4,1156(s1)
1000182c:	d422                	sw	s0,40(sp)
1000182e:	d606                	sw	ra,44(sp)
10001830:	00875793          	srli	a5,a4,0x8
10001834:	0ff77713          	zext.b	a4,a4
10001838:	0722                	slli	a4,a4,0x8
1000183a:	8f5d                	or	a4,a4,a5
    p[0] = ADV_HDR;
1000183c:	6789                	lui	a5,0x2
1000183e:	54278793          	addi	a5,a5,1346 # 2542 <__STACK_SIZE+0x2142>
10001842:	48f49423          	sh	a5,1160(s1)
    memcpy(&p[2], group_lamp_addr(), 6);
10001846:	200027b7          	lui	a5,0x20002
1000184a:	15e78513          	addi	a0,a5,350 # 2000215e <p.4+0x2>
1000184e:	4619                	li	a2,6
10001850:	2d448593          	addi	a1,s1,724
10001854:	c03a                	sw	a4,0(sp)
lamp_state_t lamp_state(void) { return state; }
10001856:	4080                	lw	s0,0(s1)
10001858:	788040ef          	jal	10005fe0 <memcpy>
    p[7] |= 0xC0U;                                  /* 임의 고정 주소 형식 */
1000185c:	48f4c783          	lbu	a5,1167(s1)
    b[4] = sens_level(cfg.sens);
10001860:	48d4                	lw	a3,20(s1)
        if (t[i] == sens) return (uint8_t)(i + 1U);
10001862:	4702                	lw	a4,0(sp)
    p[7] |= 0xC0U;                                  /* 임의 고정 주소 형식 */
10001864:	fc07e793          	ori	a5,a5,-64
10001868:	48f487a3          	sb	a5,1167(s1)
    p[AD_FIRST] = 30;                               /* Manufacturer data 하나로 31 B 를 채움 */
1000186c:	f1e00793          	li	a5,-226
10001870:	48f4a823          	sw	a5,1168(s1)
    b[0] = TYPE_STATUS;
10001874:	29000793          	li	a5,656
10001878:	48f49a23          	sh	a5,1172(s1)
    b[2] = cfg.group;
1000187c:	0224c783          	lbu	a5,34(s1)
10001880:	48f48b23          	sb	a5,1174(s1)
    b[3] = cfg.mode;
10001884:	0104c783          	lbu	a5,16(s1)
10001888:	48f48ba3          	sb	a5,1175(s1)
        if (t[i] == sens) return (uint8_t)(i + 1U);
1000188c:	67d1                	lui	a5,0x14
1000188e:	88078793          	addi	a5,a5,-1920 # 13880 <driver_sys.c.b0aacb6c+0x9a9>
10001892:	18f68263          	beq	a3,a5,10001a16 <status_send+0x1fa>
10001896:	67bd                	lui	a5,0xf
10001898:	a6078793          	addi	a5,a5,-1440 # ea60 <driver_clkcal.c.cf8549b1+0x18aa>
1000189c:	16f68f63          	beq	a3,a5,10001a1a <status_send+0x1fe>
100018a0:	67a5                	lui	a5,0x9
100018a2:	8b878793          	addi	a5,a5,-1864 # 88b8 <group.c.b4e4c2f4+0xfa>
100018a6:	16f68c63          	beq	a3,a5,10001a1e <status_send+0x202>
100018aa:	679d                	lui	a5,0x7
100018ac:	53078793          	addi	a5,a5,1328 # 7530 <settings.c.c40151c8+0x3f>
100018b0:	16f68963          	beq	a3,a5,10001a22 <status_send+0x206>
100018b4:	6799                	lui	a5,0x6
100018b6:	1a878793          	addi	a5,a5,424 # 61a8 <__RAM_SIZE+0x21a8>
100018ba:	16f68663          	beq	a3,a5,10001a26 <status_send+0x20a>
100018be:	6615                	lui	a2,0x5
100018c0:	e2060613          	addi	a2,a2,-480 # 4e20 <__RAM_SIZE+0xe20>
    return 0;
100018c4:	4781                	li	a5,0
        if (t[i] == sens) return (uint8_t)(i + 1U);
100018c6:	00c69463          	bne	a3,a2,100018ce <status_send+0xb2>
100018ca:	4795                	li	a5,5
100018cc:	0785                	addi	a5,a5,1
    b[4] = sens_level(cfg.sens);
100018ce:	48f48c23          	sb	a5,1176(s1)
    put16(&b[5], cfg.hold_ms / 1000U);
100018d2:	4c9c                	lw	a5,24(s1)
100018d4:	3e800693          	li	a3,1000
100018d8:	02d7d7b3          	divu	a5,a5,a3
static void put16(uint8_t *p, uint32_t v) { p[0] = (uint8_t)(v >> 8); p[1] = (uint8_t)v; }
100018dc:	0087d693          	srli	a3,a5,0x8
100018e0:	48f48d23          	sb	a5,1178(s1)
    b[7] = cfg.standby_pct;
100018e4:	0134c783          	lbu	a5,19(s1)
static void put16(uint8_t *p, uint32_t v) { p[0] = (uint8_t)(v >> 8); p[1] = (uint8_t)v; }
100018e8:	48d48ca3          	sb	a3,1177(s1)
    b[9] = lux_index(cfg.lux_mv);
100018ec:	0204d683          	lhu	a3,32(s1)
    b[7] = cfg.standby_pct;
100018f0:	48f48da3          	sb	a5,1179(s1)
    b[8] = cfg.on_pct;
100018f4:	0124c783          	lbu	a5,18(s1)
100018f8:	48f48e23          	sb	a5,1180(s1)
        if (k_lux[i] == mv) return (uint8_t)i;
100018fc:	12068763          	beqz	a3,10001a2a <status_send+0x20e>
10001900:	6785                	lui	a5,0x1
10001902:	9f678793          	addi	a5,a5,-1546 # 9f6 <__STACK_SIZE+0x5f6>
10001906:	12f68463          	beq	a3,a5,10001a2e <status_send+0x212>
1000190a:	6785                	lui	a5,0x1
1000190c:	ba478793          	addi	a5,a5,-1116 # ba4 <__STACK_SIZE+0x7a4>
10001910:	12f68163          	beq	a3,a5,10001a32 <status_send+0x216>
10001914:	6605                	lui	a2,0x1
10001916:	c3060613          	addi	a2,a2,-976 # c30 <__STACK_SIZE+0x830>
    return 0xFF;
1000191a:	0ff00793          	li	a5,255
        if (k_lux[i] == mv) return (uint8_t)i;
1000191e:	00c69563          	bne	a3,a2,10001928 <status_send+0x10c>
    for (uint32_t i = 0; i < 4U; i++)
10001922:	478d                	li	a5,3
        if (k_lux[i] == mv) return (uint8_t)i;
10001924:	0ff7f793          	zext.b	a5,a5
    b[12] = (uint8_t)((lamp_motion_recent(1000) ? 0x01U : 0U) |
10001928:	3e800513          	li	a0,1000
    b[9] = lux_index(cfg.lux_mv);
1000192c:	48f48ea3          	sb	a5,1181(s1)
static void put16(uint8_t *p, uint32_t v) { p[0] = (uint8_t)(v >> 8); p[1] = (uint8_t)v; }
10001930:	48e49f23          	sh	a4,1182(s1)
    b[12] = (uint8_t)((lamp_motion_recent(1000) ? 0x01U : 0U) |
10001934:	fe0fe0ef          	jal	10000114 <lamp_motion_recent>
                      (have_key ? 0x20U : 0U));
10001938:	4af4c703          	lbu	a4,1199(s1)
                      ((s == LAMP_ON || s == LAMP_MANUAL) ? 0x08U : 0U) |
1000193c:	4b04c783          	lbu	a5,1200(s1)
    b[12] = (uint8_t)((lamp_motion_recent(1000) ? 0x01U : 0U) |
10001940:	0114c683          	lbu	a3,17(s1)
10001944:	00e03633          	snez	a2,a4
                      ((s == LAMP_ON || s == LAMP_MANUAL) ? 0x08U : 0U) |
10001948:	00f037b3          	snez	a5,a5
    b[12] = (uint8_t)((lamp_motion_recent(1000) ? 0x01U : 0U) |
1000194c:	0616                	slli	a2,a2,0x5
                      ((s == LAMP_ON || s == LAMP_MANUAL) ? 0x08U : 0U) |
1000194e:	0792                	slli	a5,a5,0x4
    b[12] = (uint8_t)((lamp_motion_recent(1000) ? 0x01U : 0U) |
10001950:	8fd1                	or	a5,a5,a2
10001952:	0056d613          	srli	a2,a3,0x5
10001956:	8a09                	andi	a2,a2,2
                      ((cfg.flags & FL_FADE) ? 0x02U : 0U) |
10001958:	828d                	srli	a3,a3,0x3
                      ((s == LAMP_ON || s == LAMP_MANUAL) ? 0x08U : 0U) |
1000195a:	147d                	addi	s0,s0,-1
                      ((cfg.flags & FL_FADE) ? 0x02U : 0U) |
1000195c:	8a91                	andi	a3,a3,4
    b[12] = (uint8_t)((lamp_motion_recent(1000) ? 0x01U : 0U) |
1000195e:	8fd1                	or	a5,a5,a2
                      ((cfg.flags & FL_CHASE) ? 0x04U : 0U) |
10001960:	00243413          	sltiu	s0,s0,2
    b[12] = (uint8_t)((lamp_motion_recent(1000) ? 0x01U : 0U) |
10001964:	8fd5                	or	a5,a5,a3
                      ((cfg.flags & FL_CHASE) ? 0x04U : 0U) |
10001966:	040e                	slli	s0,s0,0x3
    b[12] = (uint8_t)((lamp_motion_recent(1000) ? 0x01U : 0U) |
10001968:	8fc1                	or	a5,a5,s0
1000196a:	8d5d                	or	a0,a0,a5
    put16(&b[13], detect_count);
1000196c:	4b24d783          	lhu	a5,1202(s1)
10001970:	20002437          	lui	s0,0x20002
    b[12] = (uint8_t)((lamp_motion_recent(1000) ? 0x01U : 0U) |
10001974:	4aa48023          	sb	a0,1184(s1)
static void put16(uint8_t *p, uint32_t v) { p[0] = (uint8_t)(v >> 8); p[1] = (uint8_t)v; }
10001978:	0087d693          	srli	a3,a5,0x8
1000197c:	4af48123          	sb	a5,1186(s1)
10001980:	4785                	li	a5,1
10001982:	4af481a3          	sb	a5,1187(s1)
10001986:	07000793          	li	a5,112
1000198a:	4af48223          	sb	a5,1188(s1)
    put32(&b[17], applied_seq);
1000198e:	4b44a783          	lw	a5,1204(s1)
static void put16(uint8_t *p, uint32_t v) { p[0] = (uint8_t)(v >> 8); p[1] = (uint8_t)v; }
10001992:	4ad480a3          	sb	a3,1185(s1)
    put32(&b[17], applied_seq);
10001996:	17d40413          	addi	s0,s0,381 # 2000217d <p.4+0x21>
static void put16(uint8_t *p, uint32_t v) { p[0] = (uint8_t)(v >> 8); p[1] = (uint8_t)v; }
1000199a:	0187d693          	srli	a3,a5,0x18
1000199e:	4ad482a3          	sb	a3,1189(s1)
    put16(p, v >> 16);
100019a2:	0107d693          	srli	a3,a5,0x10
static void put16(uint8_t *p, uint32_t v) { p[0] = (uint8_t)(v >> 8); p[1] = (uint8_t)v; }
100019a6:	4ad48323          	sb	a3,1190(s1)
100019aa:	0087d693          	srli	a3,a5,0x8
100019ae:	4ad483a3          	sb	a3,1191(s1)
100019b2:	4af48423          	sb	a5,1192(s1)
    if (have_key) {
100019b6:	c341                	beqz	a4,10001a36 <status_send+0x21a>
        ble_hmac(store.key, AUTH_DOMAIN_STATUS, &p[2], 6, b, 21, mac);
100019b8:	200025b7          	lui	a1,0x20002
100019bc:	4619                	li	a2,6
100019be:	15e58593          	addi	a1,a1,350 # 2000215e <p.4+0x2>
100019c2:	4509                	li	a0,2
100019c4:	005c                	addi	a5,sp,4
100019c6:	4755                	li	a4,21
100019c8:	49448693          	addi	a3,s1,1172
100019cc:	328d                	jal	1000132e <ble_hmac.constprop.0.isra.0>
        memcpy(&b[21], mac, 6);
100019ce:	4619                	li	a2,6
100019d0:	004c                	addi	a1,sp,4
100019d2:	8522                	mv	a0,s0
100019d4:	60c040ef          	jal	10005fe0 <memcpy>
    rf_private_2g4_tx_data(p, MAX_RF_LENGTH, BLE_RF_CH37);
100019d8:	48848513          	addi	a0,s1,1160
100019dc:	02600613          	li	a2,38
100019e0:	02700593          	li	a1,39
100019e4:	2ea040ef          	jal	10005cce <rf_private_2g4_tx_data>
    rf_private_2g4_tx_data(p, MAX_RF_LENGTH, BLE_RF_CH38);
100019e8:	20002437          	lui	s0,0x20002
100019ec:	15c40513          	addi	a0,s0,348 # 2000215c <p.4>
100019f0:	03e00613          	li	a2,62
100019f4:	02700593          	li	a1,39
100019f8:	2d6040ef          	jal	10005cce <rf_private_2g4_tx_data>
    rf_private_2g4_tx_data(p, MAX_RF_LENGTH, BLE_RF_CH39);
100019fc:	15c40513          	addi	a0,s0,348
10001a00:	07400613          	li	a2,116
10001a04:	02700593          	li	a1,39
10001a08:	2c6040ef          	jal	10005cce <rf_private_2g4_tx_data>
}
10001a0c:	50b2                	lw	ra,44(sp)
10001a0e:	5422                	lw	s0,40(sp)
10001a10:	5492                	lw	s1,36(sp)
10001a12:	6145                	addi	sp,sp,48
10001a14:	8082                	ret
    for (uint32_t i = 0; i < 6U; i++)
10001a16:	4781                	li	a5,0
10001a18:	bd55                	j	100018cc <status_send+0xb0>
10001a1a:	4785                	li	a5,1
10001a1c:	bd45                	j	100018cc <status_send+0xb0>
10001a1e:	4789                	li	a5,2
10001a20:	b575                	j	100018cc <status_send+0xb0>
10001a22:	478d                	li	a5,3
10001a24:	b565                	j	100018cc <status_send+0xb0>
10001a26:	4791                	li	a5,4
10001a28:	b555                	j	100018cc <status_send+0xb0>
    for (uint32_t i = 0; i < 4U; i++)
10001a2a:	4781                	li	a5,0
10001a2c:	bde5                	j	10001924 <status_send+0x108>
10001a2e:	4785                	li	a5,1
10001a30:	bdd5                	j	10001924 <status_send+0x108>
10001a32:	4789                	li	a5,2
10001a34:	bdc5                	j	10001924 <status_send+0x108>
        memset(&b[21], 0, 6);
10001a36:	4619                	li	a2,6
10001a38:	4581                	li	a1,0
10001a3a:	8522                	mv	a0,s0
10001a3c:	5bc040ef          	jal	10005ff8 <memset>
10001a40:	bf61                	j	100019d8 <status_send+0x1bc>

10001a42 <log_printf>:

    return 0;
}

void log_printf(const char *format, ...)
{
10001a42:	eec10113          	addi	sp,sp,-276
10001a46:	c02a                	sw	a0,0(sp)
10001a48:	df86                	sw	ra,252(sp)
10001a4a:	dda2                	sw	s0,248(sp)
10001a4c:	dba6                	sw	s1,244(sp)
10001a4e:	0948                	addi	a0,sp,148
10001a50:	dd7c                	sw	a5,124(a0)
10001a52:	d56c                	sw	a1,108(a0)
10001a54:	d930                	sw	a2,112(a0)
10001a56:	d974                	sw	a3,116(a0)
10001a58:	dd38                	sw	a4,120(a0)
	va_list ap;

	va_start(ap, format);
10001a5a:	021c                	addi	a5,sp,256
10001a5c:	ca3e                	sw	a5,20(sp)
    uint8_t uart_tx_local_ptr = 0;
10001a5e:	000109a3          	sb	zero,19(sp)
    char HexFormat = 0;
10001a62:	c202                	sw	zero,4(sp)
    while(*format)
10001a64:	4702                	lw	a4,0(sp)
10001a66:	00074703          	lbu	a4,0(a4)
10001a6a:	e731                	bnez	a4,10001ab6 <log_printf+0x74>
    uart_send(LOG_UART, uart_tx_buff, uart_tx_local_ptr);
10001a6c:	01314583          	lbu	a1,19(sp)
10001a70:	1068                	addi	a0,sp,44
10001a72:	c04ff0ef          	jal	10000e76 <uart_send.constprop.0>

    dbg_print_string_raw(format, ap);

    va_end(ap);
}
10001a76:	50fe                	lw	ra,252(sp)
10001a78:	546e                	lw	s0,248(sp)
10001a7a:	54de                	lw	s1,244(sp)
10001a7c:	11410113          	addi	sp,sp,276
10001a80:	8082                	ret
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
10001a82:	0685                	addi	a3,a3,1
10001a84:	4702                	lw	a4,0(sp)
10001a86:	00d70433          	add	s0,a4,a3
10001a8a:	00044703          	lbu	a4,0(s0)
10001a8e:	1cc70863          	beq	a4,a2,10001c5e <log_printf+0x21c>
10001a92:	fb65                	bnez	a4,10001a82 <log_printf+0x40>
        if(ulIdx>0)
10001a94:	ce99                	beqz	a3,10001ab2 <log_printf+0x70>
            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format, ulIdx);
10001a96:	4602                	lw	a2,0(sp)
10001a98:	01310593          	addi	a1,sp,19
10001a9c:	1068                	addi	a0,sp,44
10001a9e:	c63e                	sw	a5,12(sp)
10001aa0:	c43a                	sw	a4,8(sp)
10001aa2:	f2bfe0ef          	jal	100009cc <print_string_to_buf>
        if(*format == '%')
10001aa6:	4722                	lw	a4,8(sp)
10001aa8:	02500693          	li	a3,37
10001aac:	47b2                	lw	a5,12(sp)
10001aae:	1ad70a63          	beq	a4,a3,10001c62 <log_printf+0x220>
        format += ulIdx;
10001ab2:	c022                	sw	s0,0(sp)
10001ab4:	bf45                	j	10001a64 <log_printf+0x22>
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
10001ab6:	4681                	li	a3,0
10001ab8:	02500613          	li	a2,37
10001abc:	b7e1                	j	10001a84 <log_printf+0x42>
           switch(*format++)
10001abe:	f9d70713          	addi	a4,a4,-99
10001ac2:	0ff77713          	zext.b	a4,a4
10001ac6:	465d                	li	a2,23
10001ac8:	1ce66b63          	bltu	a2,a4,10001c9e <log_printf+0x25c>
10001acc:	10006637          	lui	a2,0x10006
10001ad0:	070a                	slli	a4,a4,0x2
10001ad2:	06c60613          	addi	a2,a2,108 # 1000606c <memcmp+0x62>
10001ad6:	9732                	add	a4,a4,a2
10001ad8:	4318                	lw	a4,0(a4)
10001ada:	8702                	jr	a4
10001adc:	05800693          	li	a3,88
10001ae0:	1ad71f63          	bne	a4,a3,10001c9e <log_printf+0x25c>
                    ulValue = va_arg(vaArgP, unsigned long);
10001ae4:	00478493          	addi	s1,a5,4
10001ae8:	439c                	lw	a5,0(a5)
                     HexFormat='x';
10001aea:	c23a                	sw	a4,4(sp)
                    ulNeg = 0;
10001aec:	4601                	li	a2,0
                    ulBase = 16;
10001aee:	4741                	li	a4,16
                        ulValue = -(long)ulValue;
10001af0:	cc3e                	sw	a5,24(sp)
                    for(ulIdx = 1;
10001af2:	4585                	li	a1,1
                        (((ulIdx * ulBase) <= ulValue) &&
10001af4:	02e5b6b3          	mulhu	a3,a1,a4
10001af8:	02e58533          	mul	a0,a1,a4
10001afc:	00d036b3          	snez	a3,a3
10001b00:	00a7e463          	bltu	a5,a0,10001b08 <log_printf+0xc6>
10001b04:	10068c63          	beqz	a3,10001c1c <log_printf+0x1da>
                    if(ulNeg)
10001b08:	4681                	li	a3,0
10001b0a:	ce01                	beqz	a2,10001b22 <log_printf+0xe0>
                    if(ulNeg && (cFill == '0'))
10001b0c:	03000513          	li	a0,48
                        ulCount--;
10001b10:	147d                	addi	s0,s0,-1
                    if(ulNeg && (cFill == '0'))
10001b12:	00a39863          	bne	t2,a0,10001b22 <log_printf+0xe0>
                        pcBuf[ulPos++] = '-';
10001b16:	02d00693          	li	a3,45
10001b1a:	00d10e23          	sb	a3,28(sp)
10001b1e:	86b2                	mv	a3,a2
                        ulNeg = 0;
10001b20:	4601                	li	a2,0
                    if((ulCount > 1) && (ulCount < 16))
10001b22:	ffe40513          	addi	a0,s0,-2
10001b26:	42b5                	li	t0,13
10001b28:	01c10313          	addi	t1,sp,28
10001b2c:	00a2ee63          	bltu	t0,a0,10001b48 <log_printf+0x106>
                        for(ulCount--; ulCount; ulCount--)
10001b30:	fff40513          	addi	a0,s0,-1
10001b34:	00d302b3          	add	t0,t1,a3
                            pcBuf[ulPos++] = cFill;
10001b38:	00728023          	sb	t2,0(t0)
                        for(ulCount--; ulCount; ulCount--)
10001b3c:	157d                	addi	a0,a0,-1
10001b3e:	0285                	addi	t0,t0,1
10001b40:	fd65                	bnez	a0,10001b38 <log_printf+0xf6>
10001b42:	9436                	add	s0,s0,a3
10001b44:	fff40693          	addi	a3,s0,-1
                    if(ulNeg)
10001b48:	ca11                	beqz	a2,10001b5c <log_printf+0x11a>
                        pcBuf[ulPos++] = '-';
10001b4a:	0e468613          	addi	a2,a3,228
10001b4e:	0808                	addi	a0,sp,16
10001b50:	962a                	add	a2,a2,a0
10001b52:	02d00513          	li	a0,45
10001b56:	f2a60423          	sb	a0,-216(a2)
10001b5a:	0685                	addi	a3,a3,1
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
10001b5c:	10006637          	lui	a2,0x10006
10001b60:	58060393          	addi	t2,a2,1408 # 10006580 <sens.7+0x30>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
10001b64:	10006637          	lui	a2,0x10006
10001b68:	07800413          	li	s0,120
10001b6c:	56c60613          	addi	a2,a2,1388 # 1000656c <sens.7+0x1c>
                    for(; ulIdx; ulIdx /= ulBase)
10001b70:	e9cd                	bnez	a1,10001c22 <log_printf+0x1e0>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcBuf, ulPos);
10001b72:	861a                	mv	a2,t1
10001b74:	a035                	j	10001ba0 <log_printf+0x15e>
                    if((format[-1] == '0') && (ulCount == 0))
10001b76:	03000613          	li	a2,48
10001b7a:	00c71463          	bne	a4,a2,10001b82 <log_printf+0x140>
10001b7e:	e011                	bnez	s0,10001b82 <log_printf+0x140>
                        cFill = '0';
10001b80:	83ba                	mv	t2,a4
                    ulCount *= 10;
10001b82:	4629                	li	a2,10
10001b84:	02c40633          	mul	a2,s0,a2
10001b88:	fd060613          	addi	a2,a2,-48
                    ulCount += format[-1] - '0';
10001b8c:	00c70433          	add	s0,a4,a2
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
10001b90:	4602                	lw	a2,0(sp)
10001b92:	a0cd                	j	10001c74 <log_printf+0x232>
                    ulValue = va_arg(vaArgP, unsigned long);
10001b94:	00478493          	addi	s1,a5,4
10001b98:	439c                	lw	a5,0(a5)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)&ulValue, 1);
10001b9a:	4685                	li	a3,1
10001b9c:	0830                	addi	a2,sp,24
                    ulValue = va_arg(vaArgP, unsigned long);
10001b9e:	cc3e                	sw	a5,24(sp)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcBuf, ulPos);
10001ba0:	01310593          	addi	a1,sp,19
10001ba4:	1068                	addi	a0,sp,44
10001ba6:	e27fe0ef          	jal	100009cc <print_string_to_buf>
                    break;
10001baa:	a891                	j	10001bfe <log_printf+0x1bc>
                    ulValue = va_arg(vaArgP, unsigned long);
10001bac:	00478493          	addi	s1,a5,4
10001bb0:	439c                	lw	a5,0(a5)
                    if((long)ulValue < 0)
10001bb2:	0407dd63          	bgez	a5,10001c0c <log_printf+0x1ca>
                        ulValue = -(long)ulValue;
10001bb6:	40f007b3          	neg	a5,a5
                        ulNeg = 1;
10001bba:	4605                	li	a2,1
                    ulBase = 10;
10001bbc:	4729                	li	a4,10
10001bbe:	bf0d                	j	10001af0 <log_printf+0xae>
                    pcStr = va_arg(vaArgP, char *);
10001bc0:	4390                	lw	a2,0(a5)
10001bc2:	00478493          	addi	s1,a5,4
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
10001bc6:	4681                	li	a3,0
10001bc8:	00d607b3          	add	a5,a2,a3
10001bcc:	0007c783          	lbu	a5,0(a5)
10001bd0:	eb8d                	bnez	a5,10001c02 <log_printf+0x1c0>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcStr, ulIdx);
10001bd2:	01310593          	addi	a1,sp,19
10001bd6:	1068                	addi	a0,sp,44
10001bd8:	c436                	sw	a3,8(sp)
10001bda:	df3fe0ef          	jal	100009cc <print_string_to_buf>
                    if(ulCount > ulIdx)
10001bde:	46a2                	lw	a3,8(sp)
10001be0:	0086ff63          	bgeu	a3,s0,10001bfe <log_printf+0x1bc>
                        ulCount -= ulIdx;
10001be4:	8c15                	sub	s0,s0,a3
                            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)" ", 1);
10001be6:	10006637          	lui	a2,0x10006
10001bea:	4685                	li	a3,1
10001bec:	56860613          	addi	a2,a2,1384 # 10006568 <sens.7+0x18>
10001bf0:	01310593          	addi	a1,sp,19
10001bf4:	1068                	addi	a0,sp,44
10001bf6:	147d                	addi	s0,s0,-1
10001bf8:	dd5fe0ef          	jal	100009cc <print_string_to_buf>
                        while(ulCount--)
10001bfc:	f46d                	bnez	s0,10001be6 <log_printf+0x1a4>
                        pcBuf[ulPos++] = '-';
10001bfe:	87a6                	mv	a5,s1
10001c00:	b595                	j	10001a64 <log_printf+0x22>
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
10001c02:	0685                	addi	a3,a3,1
10001c04:	b7d1                	j	10001bc8 <log_printf+0x186>
                    ulValue = va_arg(vaArgP, unsigned long);
10001c06:	00478493          	addi	s1,a5,4
10001c0a:	439c                	lw	a5,0(a5)
                        ulNeg = 0;
10001c0c:	4601                	li	a2,0
10001c0e:	b77d                	j	10001bbc <log_printf+0x17a>
                    ulValue = va_arg(vaArgP, unsigned long);
10001c10:	00478493          	addi	s1,a5,4
                     HexFormat='x';
10001c14:	07800713          	li	a4,120
                    ulValue = va_arg(vaArgP, unsigned long);
10001c18:	439c                	lw	a5,0(a5)
                     HexFormat='x';
10001c1a:	bdc1                	j	10001aea <log_printf+0xa8>
                        ulIdx *= ulBase, ulCount--)
10001c1c:	147d                	addi	s0,s0,-1
10001c1e:	85aa                	mv	a1,a0
10001c20:	bdd1                	j	10001af4 <log_printf+0xb2>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
10001c22:	02b7d533          	divu	a0,a5,a1
10001c26:	4292                	lw	t0,4(sp)
10001c28:	02e57533          	remu	a0,a0,a4
10001c2c:	00829d63          	bne	t0,s0,10001c46 <log_printf+0x204>
10001c30:	9532                	add	a0,a0,a2
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
10001c32:	00054503          	lbu	a0,0(a0)
10001c36:	00d302b3          	add	t0,t1,a3
10001c3a:	0685                	addi	a3,a3,1
10001c3c:	00a28023          	sb	a0,0(t0)
                    for(; ulIdx; ulIdx /= ulBase)
10001c40:	02e5d5b3          	divu	a1,a1,a4
10001c44:	b735                	j	10001b70 <log_printf+0x12e>
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
10001c46:	951e                	add	a0,a0,t2
10001c48:	b7ed                	j	10001c32 <log_printf+0x1f0>
10001c4a:	c43e                	sw	a5,8(sp)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format - 1, 1);
10001c4c:	4685                	li	a3,1
10001c4e:	01310593          	addi	a1,sp,19
10001c52:	1068                	addi	a0,sp,44
10001c54:	d79fe0ef          	jal	100009cc <print_string_to_buf>
10001c58:	47a2                	lw	a5,8(sp)
                        pcBuf[ulPos++] = '-';
10001c5a:	84be                	mv	s1,a5
10001c5c:	b74d                	j	10001bfe <log_printf+0x1bc>
        if(ulIdx>0)
10001c5e:	e2069ce3          	bnez	a3,10001a96 <log_printf+0x54>
            format++;
10001c62:	00140613          	addi	a2,s0,1
            cFill = ' ';
10001c66:	02000393          	li	t2,32
            ulCount = 0;
10001c6a:	4401                	li	s0,0
           switch(*format++)
10001c6c:	07a00693          	li	a3,122
10001c70:	06200593          	li	a1,98
10001c74:	00160713          	addi	a4,a2,1
10001c78:	c03a                	sw	a4,0(sp)
10001c7a:	00064703          	lbu	a4,0(a2)
10001c7e:	02e6e063          	bltu	a3,a4,10001c9e <log_printf+0x25c>
10001c82:	e2e5eee3          	bltu	a1,a4,10001abe <log_printf+0x7c>
10001c86:	03900513          	li	a0,57
10001c8a:	e4e569e3          	bltu	a0,a4,10001adc <log_printf+0x9a>
10001c8e:	02f00513          	li	a0,47
10001c92:	eee562e3          	bltu	a0,a4,10001b76 <log_printf+0x134>
10001c96:	02500693          	li	a3,37
10001c9a:	fad708e3          	beq	a4,a3,10001c4a <log_printf+0x208>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)"ERROR", 5);
10001c9e:	10006637          	lui	a2,0x10006
10001ca2:	c43e                	sw	a5,8(sp)
10001ca4:	4695                	li	a3,5
10001ca6:	59460613          	addi	a2,a2,1428 # 10006594 <sens.7+0x44>
10001caa:	b755                	j	10001c4e <log_printf+0x20c>

10001cac <motion>:
{
10001cac:	1101                	addi	sp,sp,-32
10001cae:	cc22                	sw	s0,24(sp)
void lamp_led_motion(void) { det_flag = 1; det_t = NOW(); }
10001cb0:	20002437          	lui	s0,0x20002
10001cb4:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
10001cb8:	ce06                	sw	ra,28(sp)
10001cba:	4785                	li	a5,1
10001cbc:	4408                	lw	a0,8(s0)
10001cbe:	02f40823          	sb	a5,48(s0)
    if (!detect_valid || ELAPSED(detect_t, 1000000U)) detect_count++;
10001cc2:	4b844783          	lbu	a5,1208(s0)
10001cc6:	d848                	sw	a0,52(s0)
10001cc8:	cb99                	beqz	a5,10001cde <motion+0x32>
10001cca:	4bc42703          	lw	a4,1212(s0)
10001cce:	000f47b7          	lui	a5,0xf4
10001cd2:	23f78793          	addi	a5,a5,575 # f423f <__ROM_SIZE+0xb423f>
10001cd6:	40e50733          	sub	a4,a0,a4
10001cda:	00e7f763          	bgeu	a5,a4,10001ce8 <motion+0x3c>
10001cde:	4b245783          	lhu	a5,1202(s0)
10001ce2:	0785                	addi	a5,a5,1
10001ce4:	4af41923          	sh	a5,1202(s0)
    detect_valid = 1;
10001ce8:	4785                	li	a5,1
10001cea:	4af40c23          	sb	a5,1208(s0)
    detect_t = NOW();
10001cee:	48040793          	addi	a5,s0,1152
    log_printf("[%d] DET e:%d thr:%d sens:%d tx:%d send:%d\n", NOW() / 1000U, diag_energy, diag_thr,
10001cf2:	43b0                	lw	a2,64(a5)
10001cf4:	43f4                	lw	a3,68(a5)
10001cf6:	dfc8                	sw	a0,60(a5)
uint32_t group_diag_ms_since_tx(void) { return diag_tx_n ? (uint32_t)(NOW() - diag_tx_t) / 1000U : 999999U; }
10001cf8:	42c42783          	lw	a5,1068(s0)
10001cfc:	3e800313          	li	t1,1000
10001d00:	026555b3          	divu	a1,a0,t1
10001d04:	4858                	lw	a4,20(s0)
10001d06:	0c078c63          	beqz	a5,10001dde <motion+0x132>
10001d0a:	42842783          	lw	a5,1064(s0)
10001d0e:	40f507b3          	sub	a5,a0,a5
10001d12:	0267d7b3          	divu	a5,a5,t1
10001d16:	ca3e                	sw	a5,20(sp)
10001d18:	c83a                	sw	a4,16(sp)
10001d1a:	c636                	sw	a3,12(sp)
10001d1c:	c432                	sw	a2,8(sp)
10001d1e:	c22e                	sw	a1,4(sp)
               cfg.sens, group_diag_ms_since_tx(), lamp_motion_allowed());
10001d20:	ba4fe0ef          	jal	100000c4 <lamp_motion_allowed>
    log_printf("[%d] DET e:%d thr:%d sens:%d tx:%d send:%d\n", NOW() / 1000U, diag_energy, diag_thr,
10001d24:	47d2                	lw	a5,20(sp)
10001d26:	4742                	lw	a4,16(sp)
10001d28:	46b2                	lw	a3,12(sp)
10001d2a:	4622                	lw	a2,8(sp)
10001d2c:	4592                	lw	a1,4(sp)
10001d2e:	c02a                	sw	a0,0(sp)
10001d30:	10006537          	lui	a0,0x10006
10001d34:	59c50513          	addi	a0,a0,1436 # 1000659c <sens.7+0x4c>
10001d38:	3329                	jal	10001a42 <log_printf>
    if (!lamp_motion_allowed()) return;
10001d3a:	b8afe0ef          	jal	100000c4 <lamp_motion_allowed>
10001d3e:	c54d                	beqz	a0,10001de8 <motion+0x13c>
static uint8_t active(void) { return (cfg.flags & FL_CHASE) && my_pos() != 0; }
10001d40:	01144783          	lbu	a5,17(s0)
}

uint32_t chase_motion_payload(void)
{
    uint32_t pos, chk;
    if (!active()) return 0;
10001d44:	4701                	li	a4,0
static uint8_t active(void) { return (cfg.flags & FL_CHASE) && my_pos() != 0; }
10001d46:	0207f693          	andi	a3,a5,32
10001d4a:	ce81                	beqz	a3,10001d62 <motion+0xb6>
static uint8_t my_pos(void) { return cfg.flags & FL_POS; }
10001d4c:	8bfd                	andi	a5,a5,31
static uint8_t active(void) { return (cfg.flags & FL_CHASE) && my_pos() != 0; }
10001d4e:	cb91                	beqz	a5,10001d62 <motion+0xb6>
    pos = my_pos();
    chk = pos ^ 0x3CU;
10001d50:	03c7c713          	xori	a4,a5,60
    return ((uint32_t)WAVE_MARK << 24) | (pos << 16) | (chk << 8) | chk;
10001d54:	07c2                	slli	a5,a5,0x10
10001d56:	8fd9                	or	a5,a5,a4
10001d58:	0722                	slli	a4,a4,0x8
10001d5a:	8fd9                	or	a5,a5,a4
10001d5c:	c5000737          	lui	a4,0xc5000
10001d60:	8f5d                	or	a4,a4,a5
10001d62:	c43a                	sw	a4,8(sp)
    ble_group_busy();
10001d64:	e5afe0ef          	jal	100003be <ble_group_busy>
    frame_fill(tx_motion, cfg.group, new_id(PKT_MOTION), PKT_MOTION, payload, 0);
10001d68:	02244583          	lbu	a1,34(s0)
10001d6c:	4509                	li	a0,2
10001d6e:	c22e                	sw	a1,4(sp)
10001d70:	d3afe0ef          	jal	100002aa <new_id>
10001d74:	4592                	lw	a1,4(sp)
10001d76:	4722                	lw	a4,8(sp)
10001d78:	862a                	mv	a2,a0
10001d7a:	4689                	li	a3,2
10001d7c:	4c840513          	addi	a0,s0,1224
10001d80:	4781                	li	a5,0
10001d82:	9f4ff0ef          	jal	10000f76 <frame_fill>
    GRP_COUNT(cnt_tx_motion);
10001d86:	4f045783          	lhu	a5,1264(s0)
    tx_motion[24] = SEQ_MARK;
10001d8a:	fa500713          	li	a4,-91
10001d8e:	4ee40023          	sb	a4,1248(s0)
    GRP_COUNT(cnt_tx_motion);
10001d92:	0785                	addi	a5,a5,1
10001d94:	4ef41823          	sh	a5,1264(s0)
    tx_seq++;
10001d98:	4f245783          	lhu	a5,1266(s0)
10001d9c:	0785                	addi	a5,a5,1
10001d9e:	07c2                	slli	a5,a5,0x10
10001da0:	83c1                	srli	a5,a5,0x10
    tx_motion[25] = (uint8_t)(tx_seq >> 8);
10001da2:	0087d713          	srli	a4,a5,0x8
    tx_seq++;
10001da6:	4ef41923          	sh	a5,1266(s0)
    tx_motion[26] = (uint8_t)tx_seq;
10001daa:	4ef40123          	sb	a5,1250(s0)
    frame_send(tx_motion);
10001dae:	200027b7          	lui	a5,0x20002
10001db2:	19c78513          	addi	a0,a5,412 # 2000219c <tx_motion>
    tx_motion[25] = (uint8_t)(tx_seq >> 8);
10001db6:	4ee400a3          	sb	a4,1249(s0)
    resend_start(&rs_motion, 40);
10001dba:	20000437          	lui	s0,0x20000
    frame_send(tx_motion);
10001dbe:	38d9                	jal	10001694 <frame_send>
    resend_start(&rs_motion, 40);
10001dc0:	0c040413          	addi	s0,s0,192 # 200000c0 <floor_hold>
10001dc4:	05c40513          	addi	a0,s0,92
10001dc8:	02800593          	li	a1,40
10001dcc:	d18fe0ef          	jal	100002e4 <resend_start>
10001dd0:	47a1                	li	a5,8
10001dd2:	c01c                	sw	a5,0(s0)
}
10001dd4:	4462                	lw	s0,24(sp)
10001dd6:	40f2                	lw	ra,28(sp)
10001dd8:	6105                	addi	sp,sp,32
    go_on();
10001dda:	ad9fe06f          	j	100008b2 <go_on>
uint32_t group_diag_ms_since_tx(void) { return diag_tx_n ? (uint32_t)(NOW() - diag_tx_t) / 1000U : 999999U; }
10001dde:	000f47b7          	lui	a5,0xf4
10001de2:	23f78793          	addi	a5,a5,575 # f423f <__ROM_SIZE+0xb423f>
10001de6:	bf05                	j	10001d16 <motion+0x6a>
10001de8:	40f2                	lw	ra,28(sp)
10001dea:	4462                	lw	s0,24(sp)
10001dec:	6105                	addi	sp,sp,32
10001dee:	8082                	ret

10001df0 <status_request>:
{
10001df0:	1151                	addi	sp,sp,-12
10001df2:	c222                	sw	s0,4(sp)
10001df4:	20002437          	lui	s0,0x20002
10001df8:	c026                	sw	s1,0(sp)
10001dfa:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
10001dfe:	c406                	sw	ra,8(sp)
    if (!tx_on) {
10001e00:	4f444783          	lbu	a5,1268(s0)
10001e04:	4404                	lw	s1,8(s0)
10001e06:	e39d                	bnez	a5,10001e2c <status_request+0x3c>
        log_printf("[%d] BLE status tx on\n", NOW() / 1000U);
10001e08:	3e800593          	li	a1,1000
10001e0c:	02b4d5b3          	divu	a1,s1,a1
10001e10:	10006537          	lui	a0,0x10006
        tx_on = 1;
10001e14:	4785                	li	a5,1
        log_printf("[%d] BLE status tx on\n", NOW() / 1000U);
10001e16:	5c850513          	addi	a0,a0,1480 # 100065c8 <sens.7+0x78>
        tx_on = 1;
10001e1a:	4ef40a23          	sb	a5,1268(s0)
        log_printf("[%d] BLE status tx on\n", NOW() / 1000U);
10001e1e:	3115                	jal	10001a42 <log_printf>
    tx_req_t = NOW();
10001e20:	4e942c23          	sw	s1,1272(s0)
    if (now) tx_now = 1;
10001e24:	4785                	li	a5,1
10001e26:	4ef40e23          	sb	a5,1276(s0)
}
10001e2a:	a021                	j	10001e32 <status_request+0x42>
    tx_req_t = NOW();
10001e2c:	4e942c23          	sw	s1,1272(s0)
    if (now) tx_now = 1;
10001e30:	f975                	bnez	a0,10001e24 <status_request+0x34>
}
10001e32:	40a2                	lw	ra,8(sp)
10001e34:	4412                	lw	s0,4(sp)
10001e36:	4482                	lw	s1,0(sp)
10001e38:	0131                	addi	sp,sp,12
10001e3a:	8082                	ret

10001e3c <key_apply>:
    switch (key) {
10001e3c:	47fd                	li	a5,31
10001e3e:	26a7ea63          	bltu	a5,a0,100020b2 <key_apply+0x276>
10001e42:	100067b7          	lui	a5,0x10006
10001e46:	0cc78793          	addi	a5,a5,204 # 100060cc <memcmp+0xc2>
10001e4a:	050a                	slli	a0,a0,0x2
10001e4c:	953e                	add	a0,a0,a5
10001e4e:	411c                	lw	a5,0(a0)
{
10001e50:	1151                	addi	sp,sp,-12
10001e52:	c406                	sw	ra,8(sp)
10001e54:	c222                	sw	s0,4(sp)
    switch (key) {
10001e56:	8782                	jr	a5
    case 0x00: cfg.group = 1; relay = 0; break;
10001e58:	200027b7          	lui	a5,0x20002
10001e5c:	4705                	li	a4,1
    case 0x01: cfg.group = 2; relay = 0; break;
10001e5e:	cee78b23          	sb	a4,-778(a5) # 20001cf6 <cfg+0x12>
    case 0x00: cfg.group = 1; relay = 0; break;
10001e62:	4501                	li	a0,0
10001e64:	c02a                	sw	a0,0(sp)
    settings_save();
10001e66:	db6ff0ef          	jal	1000141c <settings_save>
10001e6a:	4502                	lw	a0,0(sp)
    return relay;
10001e6c:	aaed                	j	10002066 <key_apply+0x22a>
    case 0x01: cfg.group = 2; relay = 0; break;
10001e6e:	200027b7          	lui	a5,0x20002
10001e72:	4709                	li	a4,2
10001e74:	b7ed                	j	10001e5e <key_apply+0x22>
    case 0x04: cfg.group = 3; relay = 0; break;
10001e76:	200027b7          	lui	a5,0x20002
10001e7a:	470d                	li	a4,3
10001e7c:	b7cd                	j	10001e5e <key_apply+0x22>
    case 0x05: cfg.group = 4; relay = 0; break;
10001e7e:	200027b7          	lui	a5,0x20002
10001e82:	4711                	li	a4,4
10001e84:	bfe9                	j	10001e5e <key_apply+0x22>
        cfg.on_pct = ON_PCT_KEY_02;
10001e86:	200027b7          	lui	a5,0x20002
10001e8a:	06400713          	li	a4,100
10001e8e:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
10001e92:	00e78923          	sb	a4,18(a5)
        if (press == PRESS_LONG) cfg.flags |= FL_FADE;
10001e96:	4709                	li	a4,2
10001e98:	00e59863          	bne	a1,a4,10001ea8 <key_apply+0x6c>
10001e9c:	0117c703          	lbu	a4,17(a5)
10001ea0:	04076713          	ori	a4,a4,64
10001ea4:	00e788a3          	sb	a4,17(a5)
    uint8_t relay = 1;
10001ea8:	4505                	li	a0,1
10001eaa:	bf6d                	j	10001e64 <key_apply+0x28>
        cfg.on_pct = ON_PCT_KEY_06;
10001eac:	200027b7          	lui	a5,0x20002
10001eb0:	03200713          	li	a4,50
10001eb4:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
10001eb8:	00e78923          	sb	a4,18(a5)
        if (press == PRESS_LONG) cfg.flags &= (uint8_t)~FL_FADE;
10001ebc:	4709                	li	a4,2
10001ebe:	fee595e3          	bne	a1,a4,10001ea8 <key_apply+0x6c>
10001ec2:	0117c703          	lbu	a4,17(a5)
10001ec6:	fbf77713          	andi	a4,a4,-65
10001eca:	bfe9                	j	10001ea4 <key_apply+0x68>
    case 0x08: cfg.sens = SENS_KEY_08; break;
10001ecc:	67d1                	lui	a5,0x14
10001ece:	20002737          	lui	a4,0x20002
10001ed2:	88078793          	addi	a5,a5,-1920 # 13880 <driver_sys.c.b0aacb6c+0x9a9>
    case 0x0D: cfg.sens = (press == PRESS_LONG) ? SENS_KEY_0D_LONG : SENS_KEY_0D; break;
10001ed6:	cef72423          	sw	a5,-792(a4) # 20001ce8 <cfg+0x4>
10001eda:	b7f9                	j	10001ea8 <key_apply+0x6c>
    case 0x09: cfg.sens = SENS_KEY_09; break;
10001edc:	67bd                	lui	a5,0xf
10001ede:	20002737          	lui	a4,0x20002
10001ee2:	a6078793          	addi	a5,a5,-1440 # ea60 <driver_clkcal.c.cf8549b1+0x18aa>
10001ee6:	bfc5                	j	10001ed6 <key_apply+0x9a>
    case 0x0C: cfg.sens = SENS_KEY_0C; break;
10001ee8:	679d                	lui	a5,0x7
10001eea:	20002737          	lui	a4,0x20002
10001eee:	53078793          	addi	a5,a5,1328 # 7530 <settings.c.c40151c8+0x3f>
10001ef2:	b7d5                	j	10001ed6 <key_apply+0x9a>
    case 0x0D: cfg.sens = (press == PRESS_LONG) ? SENS_KEY_0D_LONG : SENS_KEY_0D; break;
10001ef4:	4789                	li	a5,2
10001ef6:	00f59863          	bne	a1,a5,10001f06 <key_apply+0xca>
10001efa:	6795                	lui	a5,0x5
10001efc:	e2078793          	addi	a5,a5,-480 # 4e20 <__RAM_SIZE+0xe20>
10001f00:	20002737          	lui	a4,0x20002
10001f04:	bfc9                	j	10001ed6 <key_apply+0x9a>
10001f06:	6799                	lui	a5,0x6
10001f08:	1a878793          	addi	a5,a5,424 # 61a8 <__RAM_SIZE+0x21a8>
10001f0c:	bfd5                	j	10001f00 <key_apply+0xc4>
    case 0x0A: cfg.standby_pct = STANDBY_PCT_KEY_0A; break;
10001f0e:	200027b7          	lui	a5,0x20002
10001f12:	ce0783a3          	sb	zero,-793(a5) # 20001ce7 <cfg+0x3>
10001f16:	bf49                	j	10001ea8 <key_apply+0x6c>
    case 0x0B: cfg.standby_pct = STANDBY_PCT_KEY_0B; break;
10001f18:	200027b7          	lui	a5,0x20002
10001f1c:	4729                	li	a4,10
    case 0x0F: cfg.standby_pct = STANDBY_PCT_KEY_0F; break;
10001f1e:	cee783a3          	sb	a4,-793(a5) # 20001ce7 <cfg+0x3>
10001f22:	b759                	j	10001ea8 <key_apply+0x6c>
    case 0x0E: cfg.standby_pct = STANDBY_PCT_KEY_0E; break;
10001f24:	200027b7          	lui	a5,0x20002
10001f28:	4751                	li	a4,20
10001f2a:	bfd5                	j	10001f1e <key_apply+0xe2>
    case 0x0F: cfg.standby_pct = STANDBY_PCT_KEY_0F; break;
10001f2c:	200027b7          	lui	a5,0x20002
10001f30:	4779                	li	a4,30
10001f32:	b7f5                	j	10001f1e <key_apply+0xe2>
    if (press == PRESS_SHORT)     cfg.hold_ms = short_s * 1000U;
10001f34:	4785                	li	a5,1
10001f36:	00f59a63          	bne	a1,a5,10001f4a <key_apply+0x10e>
10001f3a:	6789                	lui	a5,0x2
10001f3c:	20002737          	lui	a4,0x20002
10001f40:	71078793          	addi	a5,a5,1808 # 2710 <__STACK_SIZE+0x2310>
    else if (press == PRESS_LONG) cfg.hold_ms = long_s * 1000U;
10001f44:	cef72623          	sw	a5,-788(a4) # 20001cec <cfg+0x8>
10001f48:	b785                	j	10001ea8 <key_apply+0x6c>
10001f4a:	4789                	li	a5,2
10001f4c:	f4f59ee3          	bne	a1,a5,10001ea8 <key_apply+0x6c>
10001f50:	200027b7          	lui	a5,0x20002
10001f54:	7d000713          	li	a4,2000
10001f58:	cee7a623          	sw	a4,-788(a5) # 20001cec <cfg+0x8>
10001f5c:	b7b1                	j	10001ea8 <key_apply+0x6c>
    if (press == PRESS_SHORT)     cfg.hold_ms = short_s * 1000U;
10001f5e:	4785                	li	a5,1
10001f60:	00f59863          	bne	a1,a5,10001f70 <key_apply+0x134>
10001f64:	6795                	lui	a5,0x5
10001f66:	20002737          	lui	a4,0x20002
10001f6a:	e2078793          	addi	a5,a5,-480 # 4e20 <__RAM_SIZE+0xe20>
10001f6e:	bfd9                	j	10001f44 <key_apply+0x108>
    else if (press == PRESS_LONG) cfg.hold_ms = long_s * 1000U;
10001f70:	4789                	li	a5,2
10001f72:	f2f59be3          	bne	a1,a5,10001ea8 <key_apply+0x6c>
10001f76:	0002c7b7          	lui	a5,0x2c
10001f7a:	20002737          	lui	a4,0x20002
10001f7e:	f2078793          	addi	a5,a5,-224 # 2bf20 <hal_clock.c.a748d34d+0x102e8>
10001f82:	b7c9                	j	10001f44 <key_apply+0x108>
    if (press == PRESS_SHORT)     cfg.hold_ms = short_s * 1000U;
10001f84:	4785                	li	a5,1
10001f86:	00f59863          	bne	a1,a5,10001f96 <key_apply+0x15a>
10001f8a:	679d                	lui	a5,0x7
10001f8c:	20002737          	lui	a4,0x20002
10001f90:	53078793          	addi	a5,a5,1328 # 7530 <settings.c.c40151c8+0x3f>
10001f94:	bf45                	j	10001f44 <key_apply+0x108>
    else if (press == PRESS_LONG) cfg.hold_ms = long_s * 1000U;
10001f96:	4789                	li	a5,2
10001f98:	f0f598e3          	bne	a1,a5,10001ea8 <key_apply+0x6c>
10001f9c:	000497b7          	lui	a5,0x49
10001fa0:	20002737          	lui	a4,0x20002
10001fa4:	3e078793          	addi	a5,a5,992 # 493e0 <__ROM_SIZE+0x93e0>
10001fa8:	bf71                	j	10001f44 <key_apply+0x108>
    if (press == PRESS_SHORT)     cfg.hold_ms = short_s * 1000U;
10001faa:	4785                	li	a5,1
10001fac:	00f59863          	bne	a1,a5,10001fbc <key_apply+0x180>
10001fb0:	67bd                	lui	a5,0xf
10001fb2:	20002737          	lui	a4,0x20002
10001fb6:	a6078793          	addi	a5,a5,-1440 # ea60 <driver_clkcal.c.cf8549b1+0x18aa>
10001fba:	b769                	j	10001f44 <key_apply+0x108>
    else if (press == PRESS_LONG) cfg.hold_ms = long_s * 1000U;
10001fbc:	4789                	li	a5,2
10001fbe:	eef595e3          	bne	a1,a5,10001ea8 <key_apply+0x6c>
10001fc2:	000927b7          	lui	a5,0x92
10001fc6:	20002737          	lui	a4,0x20002
10001fca:	7c078793          	addi	a5,a5,1984 # 927c0 <__ROM_SIZE+0x527c0>
10001fce:	bf9d                	j	10001f44 <key_apply+0x108>
    case 0x12: cfg.lux_mv = LUX_KEY_12; break;
10001fd0:	6785                	lui	a5,0x1
10001fd2:	20002737          	lui	a4,0x20002
10001fd6:	ba478793          	addi	a5,a5,-1116 # ba4 <__STACK_SIZE+0x7a4>
    case 0x16: cfg.lux_mv = LUX_KEY_16; break;
10001fda:	cef71a23          	sh	a5,-780(a4) # 20001cf4 <cfg+0x10>
10001fde:	b5e9                	j	10001ea8 <key_apply+0x6c>
    case 0x13: cfg.lux_mv = LUX_KEY_13; break;
10001fe0:	6785                	lui	a5,0x1
10001fe2:	20002737          	lui	a4,0x20002
10001fe6:	c3078793          	addi	a5,a5,-976 # c30 <__STACK_SIZE+0x830>
10001fea:	bfc5                	j	10001fda <key_apply+0x19e>
    case 0x16: cfg.lux_mv = LUX_KEY_16; break;
10001fec:	6785                	lui	a5,0x1
10001fee:	20002737          	lui	a4,0x20002
10001ff2:	9f678793          	addi	a5,a5,-1546 # 9f6 <__STACK_SIZE+0x5f6>
10001ff6:	b7d5                	j	10001fda <key_apply+0x19e>
    case 0x17: cfg.lux_mv = LUX_KEY_17; break;
10001ff8:	200027b7          	lui	a5,0x20002
10001ffc:	ce079a23          	sh	zero,-780(a5) # 20001cf4 <cfg+0x10>
10002000:	b565                	j	10001ea8 <key_apply+0x6c>
        cfg.mode = MODE_MANUAL;
10002002:	200027b7          	lui	a5,0x20002
10002006:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
        cfg.manual_pct = 100;
1000200a:	06400713          	li	a4,100
        cfg.mode = MODE_MANUAL;
1000200e:	00078823          	sb	zero,16(a5)
        cfg.manual_pct = 100;
10002012:	02e781a3          	sb	a4,35(a5)
        break;
10002016:	b5b1                	j	10001e62 <key_apply+0x26>
        cfg.mode = MODE_OFF;
10002018:	200027b7          	lui	a5,0x20002
1000201c:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
10002020:	4709                	li	a4,2
10002022:	00e78823          	sb	a4,16(a5)
        cfg.manual_pct = 0;
10002026:	020781a3          	sb	zero,35(a5)
        break;
1000202a:	bd25                	j	10001e62 <key_apply+0x26>
1000202c:	200027b7          	lui	a5,0x20002
10002030:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
        if (press == PRESS_LONG) {          /* 앱 키 등록 창. 그룹은 그대로, 키 잠금 없음 */
10002034:	4689                	li	a3,2
10002036:	4798                	lw	a4,8(a5)
10002038:	4405                	li	s0,1
1000203a:	02d59a63          	bne	a1,a3,1000206e <key_apply+0x232>
{
    reg_open = 1;
    reg_t = NOW();
    have_bad = 0;
#if (DIAG_LOG)
    log_printf("[%d] BLE REG window open %d s\n", NOW() / 1000U, BLE_REG_WINDOW_S);
1000203e:	3e800593          	li	a1,1000
10002042:	02b755b3          	divu	a1,a4,a1
10002046:	10006537          	lui	a0,0x10006
1000204a:	5e050513          	addi	a0,a0,1504 # 100065e0 <sens.7+0x90>
1000204e:	03c00613          	li	a2,60
    reg_open = 1;
10002052:	4a878823          	sb	s0,1200(a5)
    reg_t = NOW();
10002056:	50e7a023          	sw	a4,1280(a5)
    have_bad = 0;
1000205a:	50078223          	sb	zero,1284(a5)
    log_printf("[%d] BLE REG window open %d s\n", NOW() / 1000U, BLE_REG_WINDOW_S);
1000205e:	32d5                	jal	10001a42 <log_printf>
#endif
    status_request(1);
10002060:	8522                	mv	a0,s0
10002062:	3379                	jal	10001df0 <status_request>
            return 0;
10002064:	4501                	li	a0,0
}
10002066:	40a2                	lw	ra,8(sp)
10002068:	4412                	lw	s0,4(sp)
1000206a:	0131                	addi	sp,sp,12
1000206c:	8082                	ret
        cfg.group = GROUP_NONE;             /* 그룹 해제 */
1000206e:	56fd                	li	a3,-1
10002070:	02d78123          	sb	a3,34(a5)
    locked = 1;
10002074:	508782a3          	sb	s0,1285(a5)
    lock_t = NOW();
10002078:	50e7a423          	sw	a4,1288(a5)
}
1000207c:	b3dd                	j	10001e62 <key_apply+0x26>
        cfg.mode = MODE_SENSOR;
1000207e:	200027b7          	lui	a5,0x20002
10002082:	4705                	li	a4,1
10002084:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
10002088:	00e78823          	sb	a4,16(a5)
        cfg.sens = (press == PRESS_LONG) ? SENS_1F_LONG : SENS_FACTORY;
1000208c:	4709                	li	a4,2
1000208e:	00e59e63          	bne	a1,a4,100020aa <key_apply+0x26e>
10002092:	6715                	lui	a4,0x5
10002094:	e2070713          	addi	a4,a4,-480 # 4e20 <__RAM_SIZE+0xe20>
10002098:	cbd8                	sw	a4,20(a5)
        cfg.standby_pct = FACTORY_STANDBY_PCT;
1000209a:	4751                	li	a4,20
1000209c:	00e789a3          	sb	a4,19(a5)
        cfg.hold_ms = FACTORY_HOLD_S * 1000U;
100020a0:	6711                	lui	a4,0x4
100020a2:	a9870713          	addi	a4,a4,-1384 # 3a98 <__STACK_SIZE+0x3698>
100020a6:	cf98                	sw	a4,24(a5)
        break;
100020a8:	b501                	j	10001ea8 <key_apply+0x6c>
        cfg.sens = (press == PRESS_LONG) ? SENS_1F_LONG : SENS_FACTORY;
100020aa:	6725                	lui	a4,0x9
100020ac:	8b870713          	addi	a4,a4,-1864 # 88b8 <group.c.b4e4c2f4+0xfa>
100020b0:	b7e5                	j	10002098 <key_apply+0x25c>
            return 0;
100020b2:	4501                	li	a0,0
}
100020b4:	8082                	ret

100020b6 <dispatch>:
        lamp_seq_start(SEQ_ACK, 0);
}

/* ═════════════════════════════════ 누름 판정 ═════════════════════════════════ */
static void dispatch(uint8_t press)
{
100020b6:	1101                	addi	sp,sp,-32
    pr.sent = 1;
100020b8:	20002337          	lui	t1,0x20002
{
100020bc:	cc22                	sw	s0,24(sp)
100020be:	ce06                	sw	ra,28(sp)
100020c0:	ca26                	sw	s1,20(sp)
    pr.sent = 1;
100020c2:	cd430413          	addi	s0,t1,-812 # 20001cd4 <state>
100020c6:	4785                	li	a5,1
{
100020c8:	c02a                	sw	a0,0(sp)
    pr.sent = 1;
100020ca:	02f40ea3          	sb	a5,61(s0)
    if (press == PRESS_LONG) pr.long_sent = 1;
100020ce:	4709                	li	a4,2
100020d0:	00e51463          	bne	a0,a4,100020d8 <dispatch+0x22>
100020d4:	04f40023          	sb	a5,64(s0)
    command_local(pr.code, pr.key, press);
100020d8:	407c                	lw	a5,68(s0)
100020da:	04244483          	lbu	s1,66(s0)
100020de:	c43e                	sw	a5,8(sp)
lamp_state_t lamp_state(void) { return state; }
100020e0:	401c                	lw	a5,0(s0)
100020e2:	c23e                	sw	a5,4(sp)
    return s == LAMP_SEQ ? LAMP_STANDBY : s;
100020e4:	4712                	lw	a4,4(sp)
100020e6:	4791                	li	a5,4
100020e8:	00f71463          	bne	a4,a5,100020f0 <dispatch+0x3a>
100020ec:	478d                	li	a5,3
100020ee:	c23e                	sw	a5,4(sp)
void lamp_led_remote(void) { ir_flag = 1;  ir_t = NOW(); }
100020f0:	4705                	li	a4,1
100020f2:	441c                	lw	a5,8(s0)
100020f4:	50e40623          	sb	a4,1292(s0)
    echo_valid = 1;
100020f8:	04e40623          	sb	a4,76(s0)
    echo_press = press;
100020fc:	4702                	lw	a4,0(sp)
    ext = grp_ext_match(key) && press == PRESS_SHORT;
100020fe:	8526                	mv	a0,s1
10002100:	50f42823          	sw	a5,1296(s0)
    echo_t = NOW();
10002104:	50f42a23          	sw	a5,1300(s0)
10002108:	c83e                	sw	a5,16(sp)
    echo_press = press;
1000210a:	04e40723          	sb	a4,78(s0)
    echo_key = key;
1000210e:	049406a3          	sb	s1,77(s0)
    ext = grp_ext_match(key) && press == PRESS_SHORT;
10002112:	85efe0ef          	jal	10000170 <grp_ext_match>
10002116:	c62a                	sw	a0,12(sp)
        cfg.group = (uint8_t)(cfg.group + grp_ext_add(key));
10002118:	8526                	mv	a0,s1
1000211a:	830fe0ef          	jal	1000014a <grp_ext_add>
    ext = grp_ext_match(key) && press == PRESS_SHORT;
1000211e:	46b2                	lw	a3,12(sp)
10002120:	47c2                	lw	a5,16(sp)
10002122:	caa9                	beqz	a3,10002174 <dispatch+0xbe>
10002124:	4682                	lw	a3,0(sp)
10002126:	4705                	li	a4,1
10002128:	04e69663          	bne	a3,a4,10002174 <dispatch+0xbe>
        cfg.group = (uint8_t)(cfg.group + grp_ext_add(key));
1000212c:	02244783          	lbu	a5,34(s0)
    grp_win = 0;                                        /* 다른 키가 오면 창은 닫힘 */
10002130:	02040c23          	sb	zero,56(s0)
        cfg.group = (uint8_t)(cfg.group + grp_ext_add(key));
10002134:	953e                	add	a0,a0,a5
10002136:	02a40123          	sb	a0,34(s0)
        settings_save();
1000213a:	ae2ff0ef          	jal	1000141c <settings_save>
        lamp_seq_start(SEQ_BOOT, 0);                    /* 확장 완료 표시 */
1000213e:	4502                	lw	a0,0(sp)
10002140:	4581                	li	a1,0
    sync_tx.active = 0;
10002142:	2c040e23          	sb	zero,732(s0)
10002146:	dd5fe0ef          	jal	10000f1a <lamp_seq_start>
#if (DIAG_LOG)
    /* 이 기기가 리모컨에서 직접 받은 키. press 1 = 짧게, 2 = 길게. win 1 = 그룹 5~16 선택 창 열림 */
    log_printf("[%d] KEY %x press:%d group:%d win:%d\n", NOW() / 1000U, pr.key, press, cfg.group, grp_win);
1000214a:	4408                	lw	a0,8(s0)
1000214c:	3e800593          	li	a1,1000
10002150:	03844783          	lbu	a5,56(s0)
10002154:	02b555b3          	divu	a1,a0,a1
10002158:	02244703          	lbu	a4,34(s0)
1000215c:	04244603          	lbu	a2,66(s0)
#endif
}
10002160:	4462                	lw	s0,24(sp)
    log_printf("[%d] KEY %x press:%d group:%d win:%d\n", NOW() / 1000U, pr.key, press, cfg.group, grp_win);
10002162:	4682                	lw	a3,0(sp)
}
10002164:	40f2                	lw	ra,28(sp)
10002166:	44d2                	lw	s1,20(sp)
    log_printf("[%d] KEY %x press:%d group:%d win:%d\n", NOW() / 1000U, pr.key, press, cfg.group, grp_win);
10002168:	10006537          	lui	a0,0x10006
1000216c:	64850513          	addi	a0,a0,1608 # 10006648 <sens.7+0xf8>
}
10002170:	6105                	addi	sp,sp,32
    log_printf("[%d] KEY %x press:%d group:%d win:%d\n", NOW() / 1000U, pr.key, press, cfg.group, grp_win);
10002172:	b8c1                	j	10001a42 <log_printf>
    grp_win = 0;                                        /* 다른 키가 오면 창은 닫힘 */
10002174:	02040c23          	sb	zero,56(s0)
    if (grp_ext_add(key) == 4U && press == PRESS_LONG) {    /* 00 01 04 05 길게 : 그룹 1~4 + 창 열기 */
10002178:	4711                	li	a4,4
1000217a:	00e51b63          	bne	a0,a4,10002190 <dispatch+0xda>
1000217e:	4682                	lw	a3,0(sp)
10002180:	4709                	li	a4,2
10002182:	00e69763          	bne	a3,a4,10002190 <dispatch+0xda>
        grp_win = 1;
10002186:	4705                	li	a4,1
10002188:	02e40c23          	sb	a4,56(s0)
        grp_win_t = NOW();
1000218c:	50f42c23          	sw	a5,1304(s0)
    if (key == 0x03U || key == 0x07U) {
10002190:	0fb4f713          	andi	a4,s1,251
10002194:	468d                	li	a3,3
10002196:	06d71863          	bne	a4,a3,10002206 <dispatch+0x150>
        if (press == PRESS_LONG) {                      /* 순차 점등 켬+학습 / 끔 (그룹 전체) */
1000219a:	4682                	lw	a3,0(sp)
1000219c:	4789                	li	a5,2
1000219e:	02f69b63          	bne	a3,a5,100021d4 <dispatch+0x11e>
            if (cfg.group == GROUP_NONE) return;        /* 확인 표시만 */
100021a2:	02244683          	lbu	a3,34(s0)
100021a6:	0ff00793          	li	a5,255
100021aa:	faf680e3          	beq	a3,a5,1000214a <dispatch+0x94>
            pr.long_ack_done = 1;                       /* 부팅 표시가 길게 성공 표시를 대신함 */
100021ae:	4505                	li	a0,1
100021b0:	04a400a3          	sb	a0,65(s0)
            if (key == 0x03U) { chase_learn_begin(); group_send_custom(SUB_LEARN, 0, 1); }
100021b4:	00e49b63          	bne	s1,a4,100021ca <dispatch+0x114>
100021b8:	b36ff0ef          	jal	100014ee <chase_learn_begin>
100021bc:	4581                	li	a1,0
100021be:	4505                	li	a0,1
            else              { chase_disable();     group_send_custom(SUB_OFF, 0, 1); }
100021c0:	d62ff0ef          	jal	10001722 <group_send_custom.constprop.0>
            group_sync_start();
100021c4:	99cfe0ef          	jal	10000360 <group_sync_start>
            return;
100021c8:	b749                	j	1000214a <dispatch+0x94>
            else              { chase_disable();     group_send_custom(SUB_OFF, 0, 1); }
100021ca:	b6aff0ef          	jal	10001534 <chase_disable>
100021ce:	4502                	lw	a0,0(sp)
100021d0:	4581                	li	a1,0
100021d2:	b7fd                	j	100021c0 <dispatch+0x10a>
        brightness_step(key == 0x03U);                  /* 짧게 : 밝기 ±5 % (그룹 전체) */
100021d4:	14f5                	addi	s1,s1,-3
100021d6:	0014b513          	seqz	a0,s1
100021da:	acaff0ef          	jal	100014a4 <brightness_step>
        group_send_custom((key == 0x03U) ? SUB_BR_UP : SUB_BR_DN, 0, 1);
100021de:	009034b3          	snez	s1,s1
100021e2:	4581                	li	a1,0
100021e4:	00448513          	addi	a0,s1,4
100021e8:	d3aff0ef          	jal	10001722 <group_send_custom.constprop.0>
            group_sync_start();
100021ec:	974fe0ef          	jal	10000360 <group_sync_start>
    if (pr.press_ack && lamp_seq_running()) return;
100021f0:	03f44783          	lbu	a5,63(s0)
100021f4:	c399                	beqz	a5,100021fa <dispatch+0x144>
100021f6:	545c                	lw	a5,44(s0)
100021f8:	fba9                	bnez	a5,1000214a <dispatch+0x94>
    lamp_seq_abort();
100021fa:	f03fd0ef          	jal	100000fc <lamp_seq_abort>
    lamp_restore(prev);
100021fe:	4512                	lw	a0,4(sp)
10002200:	f40fe0ef          	jal	10000940 <lamp_restore>
10002204:	b799                	j	1000214a <dispatch+0x94>
        if (key_apply(key, press)) {
10002206:	4582                	lw	a1,0(sp)
10002208:	8526                	mv	a0,s1
1000220a:	c63e                	sw	a5,12(sp)
1000220c:	3905                	jal	10001e3c <key_apply>
1000220e:	47b2                	lw	a5,12(sp)
10002210:	c551                	beqz	a0,1000229c <dispatch+0x1e6>
        log_printf("[%d] RF: no group, key not sent\n", NOW() / 1000U);
10002212:	3e800713          	li	a4,1000
10002216:	02e7d4b3          	divu	s1,a5,a4
    if (cfg.group == GROUP_NONE) {
1000221a:	02244703          	lbu	a4,34(s0)
1000221e:	0ff00793          	li	a5,255
10002222:	00f71a63          	bne	a4,a5,10002236 <dispatch+0x180>
        log_printf("[%d] RF: no group, key not sent\n", NOW() / 1000U);
10002226:	10006537          	lui	a0,0x10006
1000222a:	85a6                	mv	a1,s1
1000222c:	60050513          	addi	a0,a0,1536 # 10006600 <sens.7+0xb0>
10002230:	813ff0ef          	jal	10001a42 <log_printf>
        return;
10002234:	bf65                	j	100021ec <dispatch+0x136>
    ble_group_busy();
10002236:	988fe0ef          	jal	100003be <ble_group_busy>
    frame_fill(tx_ir, cfg.group, new_id(PKT_IR), PKT_IR, code, press);
1000223a:	02244583          	lbu	a1,34(s0)
1000223e:	4505                	li	a0,1
10002240:	c62e                	sw	a1,12(sp)
10002242:	868fe0ef          	jal	100002aa <new_id>
10002246:	4782                	lw	a5,0(sp)
10002248:	4722                	lw	a4,8(sp)
1000224a:	45b2                	lw	a1,12(sp)
1000224c:	862a                	mv	a2,a0
1000224e:	20002537          	lui	a0,0x20002
10002252:	10850313          	addi	t1,a0,264 # 20002108 <tx_ir>
10002256:	851a                	mv	a0,t1
10002258:	4685                	li	a3,1
1000225a:	d1dfe0ef          	jal	10000f76 <frame_fill>
    GRP_COUNT(cnt_tx_key);
1000225e:	51c45783          	lhu	a5,1308(s0)
    log_printf("[%d] RF TX key:%x group:%d id:%d\n", NOW() / 1000U, code, cfg.group, tx_ir[16]);
10002262:	44444703          	lbu	a4,1092(s0)
10002266:	02244683          	lbu	a3,34(s0)
1000226a:	4622                	lw	a2,8(sp)
1000226c:	10006537          	lui	a0,0x10006
    GRP_COUNT(cnt_tx_key);
10002270:	0785                	addi	a5,a5,1
    log_printf("[%d] RF TX key:%x group:%d id:%d\n", NOW() / 1000U, code, cfg.group, tx_ir[16]);
10002272:	85a6                	mv	a1,s1
10002274:	62450513          	addi	a0,a0,1572 # 10006624 <sens.7+0xd4>
    GRP_COUNT(cnt_tx_key);
10002278:	50f41e23          	sh	a5,1308(s0)
    log_printf("[%d] RF TX key:%x group:%d id:%d\n", NOW() / 1000U, code, cfg.group, tx_ir[16]);
1000227c:	fc6ff0ef          	jal	10001a42 <log_printf>
    frame_send(tx_ir);
10002280:	20002537          	lui	a0,0x20002
10002284:	10850513          	addi	a0,a0,264 # 20002108 <tx_ir>
10002288:	c0cff0ef          	jal	10001694 <frame_send>
    resend_start(&rs_ir, 20);
1000228c:	20000537          	lui	a0,0x20000
10002290:	45d1                	li	a1,20
10002292:	11450513          	addi	a0,a0,276 # 20000114 <rs_ir>
10002296:	84efe0ef          	jal	100002e4 <resend_start>
1000229a:	bf89                	j	100021ec <dispatch+0x136>
        } else if (key <= 0x05U || (key == 0x1EU && !(BLE_APP && press == PRESS_LONG))) {
1000229c:	4795                	li	a5,5
1000229e:	0097f963          	bgeu	a5,s1,100022b0 <dispatch+0x1fa>
100022a2:	47f9                	li	a5,30
100022a4:	f4f496e3          	bne	s1,a5,100021f0 <dispatch+0x13a>
100022a8:	4702                	lw	a4,0(sp)
100022aa:	4789                	li	a5,2
100022ac:	f4f702e3          	beq	a4,a5,100021f0 <dispatch+0x13a>
    sync_tx.active = 0;
100022b0:	2c040e23          	sb	zero,732(s0)
}
100022b4:	bf35                	j	100021f0 <dispatch+0x13a>

100022b6 <reject>:
{
100022b6:	1151                	addi	sp,sp,-12
100022b8:	c222                	sw	s0,4(sp)
    memcpy(seen_bad, m, MSG_LEN);
100022ba:	20002437          	lui	s0,0x20002
100022be:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
{
100022c2:	c026                	sw	s1,0(sp)
    memcpy(seen_bad, m, MSG_LEN);
100022c4:	4661                	li	a2,24
{
100022c6:	84ae                	mv	s1,a1
    memcpy(seen_bad, m, MSG_LEN);
100022c8:	85aa                	mv	a1,a0
100022ca:	52040513          	addi	a0,s0,1312
{
100022ce:	c406                	sw	ra,8(sp)
    memcpy(seen_bad, m, MSG_LEN);
100022d0:	511030ef          	jal	10005fe0 <memcpy>
    log_printf("[%d] BLE reject:%s\n", NOW() / 1000U, why);
100022d4:	440c                	lw	a1,8(s0)
    have_bad = 1;
100022d6:	4785                	li	a5,1
100022d8:	50f40223          	sb	a5,1284(s0)
    log_printf("[%d] BLE reject:%s\n", NOW() / 1000U, why);
100022dc:	3e800793          	li	a5,1000
100022e0:	02f5d5b3          	divu	a1,a1,a5
}
100022e4:	4412                	lw	s0,4(sp)
100022e6:	40a2                	lw	ra,8(sp)
    log_printf("[%d] BLE reject:%s\n", NOW() / 1000U, why);
100022e8:	8626                	mv	a2,s1
}
100022ea:	4482                	lw	s1,0(sp)
    log_printf("[%d] BLE reject:%s\n", NOW() / 1000U, why);
100022ec:	10006537          	lui	a0,0x10006
100022f0:	67050513          	addi	a0,a0,1648 # 10006670 <sens.7+0x120>
}
100022f4:	0131                	addi	sp,sp,12
    log_printf("[%d] BLE reject:%s\n", NOW() / 1000U, why);
100022f6:	f4cff06f          	j	10001a42 <log_printf>

100022fa <command>:
{
100022fa:	fbc10113          	addi	sp,sp,-68
    if (!have_key)                                                  { reject(m, "no key"); return; }
100022fe:	20002337          	lui	t1,0x20002
{
10002302:	dc26                	sw	s1,56(sp)
10002304:	c086                	sw	ra,64(sp)
10002306:	de22                	sw	s0,60(sp)
    if (!have_key)                                                  { reject(m, "no key"); return; }
10002308:	cd430493          	addi	s1,t1,-812 # 20001cd4 <state>
1000230c:	4af4c783          	lbu	a5,1199(s1)
10002310:	eb99                	bnez	a5,10002326 <command+0x2c>
10002312:	100065b7          	lui	a1,0x10006
10002316:	68458593          	addi	a1,a1,1668 # 10006684 <sens.7+0x134>
}
1000231a:	5472                	lw	s0,60(sp)
1000231c:	4086                	lw	ra,64(sp)
1000231e:	54e2                	lw	s1,56(sp)
10002320:	04410113          	addi	sp,sp,68
    if ((((uint32_t)m[2] << 8) | m[3]) != store.site)               { reject(m, "site"); return; }
10002324:	bf49                	j	100022b6 <reject>
10002326:	00254783          	lbu	a5,2(a0)
1000232a:	00354703          	lbu	a4,3(a0)
1000232e:	82aa                	mv	t0,a0
10002330:	07a2                	slli	a5,a5,0x8
10002332:	8fd9                	or	a5,a5,a4
10002334:	3f84a703          	lw	a4,1016(s1)
10002338:	00e78763          	beq	a5,a4,10002346 <command+0x4c>
1000233c:	100065b7          	lui	a1,0x10006
10002340:	68c58593          	addi	a1,a1,1676 # 1000668c <sens.7+0x13c>
10002344:	bfd9                	j	1000231a <command+0x20>
    uint8_t  group = m[4], op = m[9], mac[32];
10002346:	00454783          	lbu	a5,4(a0)
    uint32_t seq = get32(&m[5]), value = get32(&m[10]);
1000234a:	0515                	addi	a0,a0,5
1000234c:	c616                	sw	t0,12(sp)
    uint8_t  group = m[4], op = m[9], mac[32];
1000234e:	c43e                	sw	a5,8(sp)
10002350:	00454783          	lbu	a5,4(a0)
10002354:	c23e                	sw	a5,4(sp)
    uint32_t seq = get32(&m[5]), value = get32(&m[10]);
10002356:	87efe0ef          	jal	100003d4 <get32>
1000235a:	42b2                	lw	t0,12(sp)
1000235c:	842a                	mv	s0,a0
1000235e:	00a28513          	addi	a0,t0,10
10002362:	c816                	sw	t0,16(sp)
10002364:	870fe0ef          	jal	100003d4 <get32>
    ble_hmac(store.key, AUTH_DOMAIN_CMD, m, 16, 0, 0, mac);
10002368:	42c2                	lw	t0,16(sp)
    uint32_t seq = get32(&m[5]), value = get32(&m[10]);
1000236a:	c62a                	sw	a0,12(sp)
    ble_hmac(store.key, AUTH_DOMAIN_CMD, m, 16, 0, 0, mac);
1000236c:	083c                	addi	a5,sp,24
1000236e:	8596                	mv	a1,t0
10002370:	4701                	li	a4,0
10002372:	4681                	li	a3,0
10002374:	4641                	li	a2,16
10002376:	4505                	li	a0,1
10002378:	fb7fe0ef          	jal	1000132e <ble_hmac.constprop.0.isra.0>

int ble_auth_equal(const uint8_t *x, const uint8_t *y, uint32_t n)
{
    uint8_t d = 0;
    for (uint32_t i = 0; i < n; i++) d |= (uint8_t)(x[i] ^ y[i]);
1000237c:	42c2                	lw	t0,16(sp)
    uint8_t d = 0;
1000237e:	4681                	li	a3,0
    for (uint32_t i = 0; i < n; i++) d |= (uint8_t)(x[i] ^ y[i]);
10002380:	4701                	li	a4,0
10002382:	45a1                	li	a1,8
10002384:	083c                	addi	a5,sp,24
10002386:	00e78633          	add	a2,a5,a4
1000238a:	00e28533          	add	a0,t0,a4
1000238e:	00064603          	lbu	a2,0(a2)
10002392:	01054503          	lbu	a0,16(a0)
10002396:	0705                	addi	a4,a4,1
10002398:	8e29                	xor	a2,a2,a0
1000239a:	8ed1                	or	a3,a3,a2
1000239c:	feb715e3          	bne	a4,a1,10002386 <command+0x8c>
    if (!ble_auth_equal(mac, &m[16], 8))                            { reject(m, "auth"); return; }
100023a0:	ce89                	beqz	a3,100023ba <command+0xc0>
100023a2:	100065b7          	lui	a1,0x10006
100023a6:	69458593          	addi	a1,a1,1684 # 10006694 <sens.7+0x144>
        (op != OP_QUERY && op != OP_GROUP && group == 0U))          { reject(m, "value"); return; }
100023aa:	8516                	mv	a0,t0
100023ac:	3729                	jal	100022b6 <reject>
}
100023ae:	4086                	lw	ra,64(sp)
100023b0:	5472                	lw	s0,60(sp)
100023b2:	54e2                	lw	s1,56(sp)
100023b4:	04410113          	addi	sp,sp,68
100023b8:	8082                	ret
    if (m[14] || m[15] || !value_ok(op, value) ||
100023ba:	00e2c783          	lbu	a5,14(t0)
100023be:	ca3a                	sw	a4,20(sp)
100023c0:	e38d                	bnez	a5,100023e2 <command+0xe8>
100023c2:	00f2c783          	lbu	a5,15(t0)
100023c6:	ef91                	bnez	a5,100023e2 <command+0xe8>
100023c8:	45b2                	lw	a1,12(sp)
100023ca:	4512                	lw	a0,4(sp)
100023cc:	c816                	sw	t0,16(sp)
100023ce:	824fe0ef          	jal	100003f2 <value_ok>
100023d2:	42c2                	lw	t0,16(sp)
100023d4:	c519                	beqz	a0,100023e2 <command+0xe8>
100023d6:	4792                	lw	a5,4(sp)
100023d8:	4752                	lw	a4,20(sp)
100023da:	00e79963          	bne	a5,a4,100023ec <command+0xf2>
100023de:	47a2                	lw	a5,8(sp)
100023e0:	cf89                	beqz	a5,100023fa <command+0x100>
        (op != OP_QUERY && op != OP_GROUP && group == 0U))          { reject(m, "value"); return; }
100023e2:	100065b7          	lui	a1,0x10006
100023e6:	69c58593          	addi	a1,a1,1692 # 1000669c <sens.7+0x14c>
100023ea:	b7c1                	j	100023aa <command+0xb0>
    if (m[14] || m[15] || !value_ok(op, value) ||
100023ec:	4722                	lw	a4,8(sp)
100023ee:	47c1                	li	a5,16
100023f0:	fee7e9e3          	bltu	a5,a4,100023e2 <command+0xe8>
        (op == OP_GROUP ? group != 0U : group > GROUP_MAX) ||
100023f4:	4792                	lw	a5,4(sp)
100023f6:	c391                	beqz	a5,100023fa <command+0x100>
        (op != OP_QUERY && op != OP_GROUP && group == 0U))          { reject(m, "value"); return; }
100023f8:	d76d                	beqz	a4,100023e2 <command+0xe8>
    memcpy(seen_ok, m, MSG_LEN);
100023fa:	4661                	li	a2,24
100023fc:	8596                	mv	a1,t0
100023fe:	53848513          	addi	a0,s1,1336
10002402:	3df030ef          	jal	10005fe0 <memcpy>
    if (op == OP_QUERY) {                           /* 그룹 0 = 모두. 순번은 저장하지 않음 */
10002406:	4712                	lw	a4,4(sp)
    have_ok = 1;
10002408:	4785                	li	a5,1
1000240a:	54f48823          	sb	a5,1360(s1)
    if (op == OP_QUERY) {                           /* 그룹 0 = 모두. 순번은 저장하지 않음 */
1000240e:	e305                	bnez	a4,1000242e <command+0x134>
        ok_wants_status = (uint8_t)(group == 0U || group == cfg.group);
10002410:	47a2                	lw	a5,8(sp)
10002412:	c791                	beqz	a5,1000241e <command+0x124>
10002414:	0224c783          	lbu	a5,34(s1)
10002418:	4722                	lw	a4,8(sp)
1000241a:	00e79763          	bne	a5,a4,10002428 <command+0x12e>
1000241e:	4505                	li	a0,1
10002420:	54a488a3          	sb	a0,1361(s1)
    status_request(1);
10002424:	32f1                	jal	10001df0 <status_request>
10002426:	b761                	j	100023ae <command+0xb4>
        ok_wants_status = (uint8_t)(group == 0U || group == cfg.group);
10002428:	540488a3          	sb	zero,1361(s1)
        if (ok_wants_status) status_request(1);
1000242c:	b749                	j	100023ae <command+0xb4>
1000242e:	4498                	lw	a4,8(s1)
    if (seq <= store.auth_seq) {
10002430:	3fc4a683          	lw	a3,1020(s1)
        log_printf("[%d] BLE old seq:%x last:%x\n", NOW() / 1000U, seq, store.auth_seq);
10002434:	3e800593          	li	a1,1000
    ok_wants_status = 1;                            /* 지난 순번이어도 상태는 알림 : 앱이 순번을 맞춤 */
10002438:	54f488a3          	sb	a5,1361(s1)
        log_printf("[%d] BLE old seq:%x last:%x\n", NOW() / 1000U, seq, store.auth_seq);
1000243c:	02b755b3          	divu	a1,a4,a1
    if (seq <= store.auth_seq) {
10002440:	0086eb63          	bltu	a3,s0,10002456 <command+0x15c>
        log_printf("[%d] BLE old seq:%x last:%x\n", NOW() / 1000U, seq, store.auth_seq);
10002444:	10006537          	lui	a0,0x10006
10002448:	8622                	mv	a2,s0
1000244a:	6a450513          	addi	a0,a0,1700 # 100066a4 <sens.7+0x154>
1000244e:	df4ff0ef          	jal	10001a42 <log_printf>
    status_request(1);
10002452:	4505                	li	a0,1
10002454:	bfc1                	j	10002424 <command+0x12a>
    dirty = 1;
10002456:	42f48323          	sb	a5,1062(s1)
    log_printf("[%d] BLE CMD op:%x val:%x group:%d seq:%x (my group:%d)\n", NOW() / 1000U, op, value,
1000245a:	0224c783          	lbu	a5,34(s1)
    dirty_t = NOW();
1000245e:	54e4aa23          	sw	a4,1364(s1)
    log_printf("[%d] BLE CMD op:%x val:%x group:%d seq:%x (my group:%d)\n", NOW() / 1000U, op, value,
10002462:	46b2                	lw	a3,12(sp)
10002464:	4722                	lw	a4,8(sp)
10002466:	4612                	lw	a2,4(sp)
    store.auth_seq = seq;
10002468:	3e84ae23          	sw	s0,1020(s1)
    log_printf("[%d] BLE CMD op:%x val:%x group:%d seq:%x (my group:%d)\n", NOW() / 1000U, op, value,
1000246c:	10006537          	lui	a0,0x10006
10002470:	c03e                	sw	a5,0(sp)
10002472:	6c450513          	addi	a0,a0,1732 # 100066c4 <sens.7+0x174>
10002476:	87a2                	mv	a5,s0
10002478:	dcaff0ef          	jal	10001a42 <log_printf>
    if (op == OP_GROUP) {
1000247c:	4712                	lw	a4,4(sp)
1000247e:	47a1                	li	a5,8
10002480:	02f71b63          	bne	a4,a5,100024b6 <command+0x1bc>
        if ((value >> 8) == (((uint32_t)a[2] << 16) | ((uint32_t)a[1] << 8) | a[0])) {
10002484:	47b2                	lw	a5,12(sp)
10002486:	2d54c683          	lbu	a3,725(s1)
1000248a:	0087d713          	srli	a4,a5,0x8
1000248e:	2d64c783          	lbu	a5,726(s1)
10002492:	06a2                	slli	a3,a3,0x8
10002494:	07c2                	slli	a5,a5,0x10
10002496:	8fd5                	or	a5,a5,a3
10002498:	2d44c683          	lbu	a3,724(s1)
1000249c:	8fd5                	or	a5,a5,a3
1000249e:	faf71ae3          	bne	a4,a5,10002452 <command+0x158>
            cfg.group = (uint8_t)value;
100024a2:	47b2                	lw	a5,12(sp)
    sync_tx.active = 0;
100024a4:	2c048e23          	sb	zero,732(s1)
100024a8:	02f48123          	sb	a5,34(s1)
            settings_save();
100024ac:	f71fe0ef          	jal	1000141c <settings_save>
            applied_seq = seq;
100024b0:	4a84aa23          	sw	s0,1204(s1)
100024b4:	bf79                	j	10002452 <command+0x158>
        if (cfg.group == group && seq != applied_seq) {
100024b6:	0224c783          	lbu	a5,34(s1)
100024ba:	4722                	lw	a4,8(sp)
100024bc:	02e79463          	bne	a5,a4,100024e4 <command+0x1ea>
100024c0:	4b44a783          	lw	a5,1204(s1)
100024c4:	02878063          	beq	a5,s0,100024e4 <command+0x1ea>
            setting_apply(op, value);
100024c8:	45b2                	lw	a1,12(sp)
100024ca:	4512                	lw	a0,4(sp)
100024cc:	2c048e23          	sb	zero,732(s1)
100024d0:	894ff0ef          	jal	10001564 <setting_apply>
            if (op != OP_FADE) group_sync_start();  /* 이전 펌웨어 램프도 같은 값이 되도록 */
100024d4:	4712                	lw	a4,4(sp)
            applied_seq = seq;
100024d6:	4a84aa23          	sw	s0,1204(s1)
            if (op != OP_FADE) group_sync_start();  /* 이전 펌웨어 램프도 같은 값이 되도록 */
100024da:	479d                	li	a5,7
100024dc:	00f70463          	beq	a4,a5,100024e4 <command+0x1ea>
100024e0:	e81fd0ef          	jal	10000360 <group_sync_start>
    uint8_t id = (uint8_t)(1U + seq % 254U);
100024e4:	0fe00613          	li	a2,254
100024e8:	02c47633          	remu	a2,s0,a2
100024ec:	0605                	addi	a2,a2,1
100024ee:	0ff67613          	zext.b	a2,a2
static uint8_t hist_has(uint8_t type, uint8_t id) { return (id_map[id] & TYPE_BIT(type)) != 0; }
100024f2:	00c487b3          	add	a5,s1,a2
100024f6:	1d47c783          	lbu	a5,468(a5)
    if (hist_has(PKT_IR, id)) return;               /* 다른 램프가 이미 전달 중 */
100024fa:	8b89                	andi	a5,a5,2
100024fc:	fbb9                	bnez	a5,10002452 <command+0x158>
    hist_add(PKT_IR, id);
100024fe:	85b2                	mv	a1,a2
10002500:	4505                	li	a0,1
10002502:	c832                	sw	a2,16(sp)
10002504:	d37fd0ef          	jal	1000023a <hist_add>
    ble_group_busy();
10002508:	eb7fd0ef          	jal	100003be <ble_group_busy>
        group_send_app(group, ((uint32_t)CMD_APP << 24) | ((uint32_t)op << 16) | value, seq);
1000250c:	4792                	lw	a5,4(sp)
    frame_fill(tx_ir, group, id, PKT_IR, code, 0);
1000250e:	45a2                	lw	a1,8(sp)
10002510:	4642                	lw	a2,16(sp)
10002512:	01079713          	slli	a4,a5,0x10
10002516:	47b2                	lw	a5,12(sp)
10002518:	5d0006b7          	lui	a3,0x5d000
1000251c:	43448513          	addi	a0,s1,1076
10002520:	8f5d                	or	a4,a4,a5
10002522:	8f55                	or	a4,a4,a3
10002524:	4781                	li	a5,0
10002526:	4685                	li	a3,1
10002528:	a4ffe0ef          	jal	10000f76 <frame_fill>
    p[23] = APP_MARK;
1000252c:	fb500793          	li	a5,-75
10002530:	44f485a3          	sb	a5,1099(s1)
    p[24] = (uint8_t)(seq >> 24);
10002534:	01845793          	srli	a5,s0,0x18
10002538:	44f48623          	sb	a5,1100(s1)
    p[25] = (uint8_t)(seq >> 16);
1000253c:	01045793          	srli	a5,s0,0x10
10002540:	44f486a3          	sb	a5,1101(s1)
    p[26] = (uint8_t)(seq >> 8);
10002544:	01041793          	slli	a5,s0,0x10
10002548:	83c1                	srli	a5,a5,0x10
1000254a:	0422                	slli	s0,s0,0x8
1000254c:	83a1                	srli	a5,a5,0x8
1000254e:	8fc1                	or	a5,a5,s0
10002550:	44f49723          	sh	a5,1102(s1)
    GRP_COUNT(cnt_tx_key);
10002554:	51c4d783          	lhu	a5,1308(s1)
10002558:	0785                	addi	a5,a5,1
1000255a:	50f49e23          	sh	a5,1308(s1)
    frame_send(tx_ir);
1000255e:	200027b7          	lui	a5,0x20002
10002562:	10878513          	addi	a0,a5,264 # 20002108 <tx_ir>
10002566:	92eff0ef          	jal	10001694 <frame_send>
    resend_start(&rs_ir, 20);
1000256a:	20000537          	lui	a0,0x20000
1000256e:	45d1                	li	a1,20
10002570:	11450513          	addi	a0,a0,276 # 20000114 <rs_ir>
10002574:	d71fd0ef          	jal	100002e4 <resend_start>
10002578:	bde9                	j	10002452 <command+0x158>

1000257a <registration>:
{
1000257a:	f5410113          	addi	sp,sp,-172
1000257e:	d322                	sw	s0,164(sp)
    if (!reg_open) {                                /* 창이 열리기 전의 광고는 기억하지 않음 */
10002580:	20002437          	lui	s0,0x20002
{
10002584:	d126                	sw	s1,160(sp)
10002586:	d506                	sw	ra,168(sp)
    if (!reg_open) {                                /* 창이 열리기 전의 광고는 기억하지 않음 */
10002588:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
1000258c:	4b044783          	lbu	a5,1200(s0)
{
10002590:	84aa                	mv	s1,a0
    if (!reg_open) {                                /* 창이 열리기 전의 광고는 기억하지 않음 */
10002592:	eb95                	bnez	a5,100025c6 <registration+0x4c>
        if (shown != get32(&m[20])) {
10002594:	0551                	addi	a0,a0,20
10002596:	e3ffd0ef          	jal	100003d4 <get32>
1000259a:	55842783          	lw	a5,1368(s0)
1000259e:	12f50863          	beq	a0,a5,100026ce <registration+0x154>
            log_printf("[%d] BLE reg data ignored: window closed\n", NOW() / 1000U);
100025a2:	440c                	lw	a1,8(s0)
100025a4:	3e800793          	li	a5,1000
            shown = get32(&m[20]);
100025a8:	54a42c23          	sw	a0,1368(s0)
            log_printf("[%d] BLE reg data ignored: window closed\n", NOW() / 1000U);
100025ac:	02f5d5b3          	divu	a1,a1,a5
}
100025b0:	541a                	lw	s0,164(sp)
100025b2:	50aa                	lw	ra,168(sp)
100025b4:	548a                	lw	s1,160(sp)
            log_printf("[%d] BLE reg data ignored: window closed\n", NOW() / 1000U);
100025b6:	10006537          	lui	a0,0x10006
100025ba:	70050513          	addi	a0,a0,1792 # 10006700 <sens.7+0x1b0>
}
100025be:	0ac10113          	addi	sp,sp,172
            log_printf("[%d] BLE reg data ignored: window closed\n", NOW() / 1000U);
100025c2:	c80ff06f          	j	10001a42 <log_printf>
    memcpy(msg, label, 9);
100025c6:	100065b7          	lui	a1,0x10006
100025ca:	4625                	li	a2,9
100025cc:	75458593          	addi	a1,a1,1876 # 10006754 <sens.7+0x204>
100025d0:	850a                	mv	a0,sp
100025d2:	20f030ef          	jal	10005fe0 <memcpy>
    memcpy(&msg[9], m, 20);
100025d6:	4651                	li	a2,20
100025d8:	85a6                	mv	a1,s1
100025da:	00910513          	addi	a0,sp,9
100025de:	203030ef          	jal	10005fe0 <memcpy>
    memcpy(h, h_init, sizeof(h));
100025e2:	100065b7          	lui	a1,0x10006
100025e6:	02000613          	li	a2,32
100025ea:	3b058593          	addi	a1,a1,944 # 100063b0 <h_init>
100025ee:	0088                	addi	a0,sp,64
100025f0:	1f1030ef          	jal	10005fe0 <memcpy>
    memcpy(block, msg, n);
100025f4:	4675                	li	a2,29
100025f6:	858a                	mv	a1,sp
100025f8:	1088                	addi	a0,sp,96
100025fa:	1e7030ef          	jal	10005fe0 <memcpy>
    memset(&block[n + 1U], 0, 63U - n);
100025fe:	02100613          	li	a2,33
    block[n] = 0x80U;
10002602:	f8000793          	li	a5,-128
    memset(&block[n + 1U], 0, 63U - n);
10002606:	4581                	li	a1,0
10002608:	07e10513          	addi	a0,sp,126
    block[n] = 0x80U;
1000260c:	06f10ea3          	sb	a5,125(sp)
    memset(&block[n + 1U], 0, 63U - n);
10002610:	1e9030ef          	jal	10005ff8 <memset>
    block[63] = (uint8_t)(total * 8U);
10002614:	57a1                	li	a5,-24
    compress(h, block);
10002616:	108c                	addi	a1,sp,96
10002618:	0088                	addi	a0,sp,64
    block[63] = (uint8_t)(total * 8U);
1000261a:	08f10fa3          	sb	a5,159(sp)
    compress(h, block);
1000261e:	0fffe097          	auipc	ra,0xfffe
10002622:	49a080e7          	jalr	1178(ra) # 20000ab8 <compress>
    put_state(h, out);
10002626:	100c                	addi	a1,sp,32
10002628:	0088                	addi	a0,sp,64
1000262a:	d6bfd0ef          	jal	10000394 <put_state>
    uint8_t d = 0;
1000262e:	4701                	li	a4,0
    for (uint32_t i = 0; i < n; i++) d |= (uint8_t)(x[i] ^ y[i]);
10002630:	4781                	li	a5,0
10002632:	4611                	li	a2,4
10002634:	100c                	addi	a1,sp,32
10002636:	00f586b3          	add	a3,a1,a5
1000263a:	00f48533          	add	a0,s1,a5
1000263e:	0006c683          	lbu	a3,0(a3) # 5d000000 <__StackTop+0x3cffc000>
10002642:	01454503          	lbu	a0,20(a0)
10002646:	0785                	addi	a5,a5,1
10002648:	8ea9                	xor	a3,a3,a0
1000264a:	8f55                	or	a4,a4,a3
1000264c:	fec795e3          	bne	a5,a2,10002636 <registration+0xbc>
    if (!ble_auth_equal(hash, &m[20], 4))           { reject(m, "reg check"); return; }
10002650:	cf01                	beqz	a4,10002668 <registration+0xee>
}
10002652:	541a                	lw	s0,164(sp)
10002654:	50aa                	lw	ra,168(sp)
    if (!ble_auth_equal(hash, &m[20], 4))           { reject(m, "reg check"); return; }
10002656:	8526                	mv	a0,s1
}
10002658:	548a                	lw	s1,160(sp)
    if (!ble_auth_equal(hash, &m[20], 4))           { reject(m, "reg check"); return; }
1000265a:	100065b7          	lui	a1,0x10006
1000265e:	72c58593          	addi	a1,a1,1836 # 1000672c <sens.7+0x1dc>
}
10002662:	0ac10113          	addi	sp,sp,172
    if (!ble_auth_equal(hash, &m[20], 4))           { reject(m, "reg check"); return; }
10002666:	b981                	j	100022b6 <reject>
    memcpy(store.key, &m[4], AUTH_KEY_LEN);
10002668:	00448593          	addi	a1,s1,4
1000266c:	4641                	li	a2,16
1000266e:	3e840513          	addi	a0,s0,1000
10002672:	16f030ef          	jal	10005fe0 <memcpy>
    store.site = ((uint32_t)m[2] << 8) | m[3];
10002676:	0024c783          	lbu	a5,2(s1)
1000267a:	0034c703          	lbu	a4,3(s1)
    have_key = 1;
1000267e:	4485                	li	s1,1
    store.site = ((uint32_t)m[2] << 8) | m[3];
10002680:	07a2                	slli	a5,a5,0x8
10002682:	8fd9                	or	a5,a5,a4
10002684:	3ef42c23          	sw	a5,1016(s0)
    have_key = 1;
10002688:	4a9407a3          	sb	s1,1199(s0)
    store.auth_seq = 0;
1000268c:	3e042e23          	sw	zero,1020(s0)
    applied_seq = 0;
10002690:	4a042a23          	sw	zero,1204(s0)
    have_ok = have_bad = 0;                         /* 이전 키로 판정한 기억은 버림 */
10002694:	50040223          	sb	zero,1284(s0)
10002698:	54040823          	sb	zero,1360(s0)
    reg_open = 0;
1000269c:	4a040823          	sb	zero,1200(s0)
    store_save();
100026a0:	f87fe0ef          	jal	10001626 <store_save>
    log_printf("[%d] BLE REG ok site:%x\n", NOW() / 1000U, store.site);
100026a4:	440c                	lw	a1,8(s0)
100026a6:	3e800793          	li	a5,1000
100026aa:	3f842603          	lw	a2,1016(s0)
100026ae:	02f5d5b3          	divu	a1,a1,a5
100026b2:	10006537          	lui	a0,0x10006
100026b6:	73850513          	addi	a0,a0,1848 # 10006738 <sens.7+0x1e8>
100026ba:	b88ff0ef          	jal	10001a42 <log_printf>
}
100026be:	541a                	lw	s0,164(sp)
100026c0:	50aa                	lw	ra,168(sp)
    status_request(1);
100026c2:	8526                	mv	a0,s1
}
100026c4:	548a                	lw	s1,160(sp)
100026c6:	0ac10113          	addi	sp,sp,172
    status_request(1);
100026ca:	f26ff06f          	j	10001df0 <status_request>
}
100026ce:	50aa                	lw	ra,168(sp)
100026d0:	541a                	lw	s0,164(sp)
100026d2:	548a                	lw	s1,160(sp)
100026d4:	0ac10113          	addi	sp,sp,172
100026d8:	8082                	ret

100026da <dev_sim_i2c_read_reg>:
    return true;
}

/* 레지스터 읽기 */
bool dev_sim_i2c_read_reg(uint8_t reg_addr, uint8_t *data)
{
100026da:	1131                	addi	sp,sp,-20
100026dc:	c622                	sw	s0,12(sp)
100026de:	c806                	sw	ra,16(sp)
100026e0:	c426                	sw	s1,8(sp)
100026e2:	842a                	mv	s0,a0
100026e4:	c22e                	sw	a1,4(sp)
    uint8_t addr_w = (IIC_DEVICE_ADDR << 1) | 0x00;
    uint8_t addr_r = (IIC_DEVICE_ADDR << 1) | 0x01;

    // Step1: 레지스터 주소 쓰기 (쓰기 방향)
    sim_i2c_start();
100026e6:	8d7fe0ef          	jal	10000fbc <sim_i2c_start>
    if (!sim_i2c_write_byte(addr_w)) {
100026ea:	05000513          	li	a0,80
100026ee:	939fe0ef          	jal	10001026 <sim_i2c_write_byte>
100026f2:	e105                	bnez	a0,10002712 <dev_sim_i2c_read_reg+0x38>
        sim_i2c_stop();
100026f4:	905fe0ef          	jal	10000ff8 <sim_i2c_stop>
		log_printf("r_write_addr_w_fail\n");
100026f8:	10006537          	lui	a0,0x10006
100026fc:	76050513          	addi	a0,a0,1888 # 10006760 <sens.7+0x210>
        return false;
    }
    if (!sim_i2c_write_byte(reg_addr)) {
        sim_i2c_stop();
		log_printf("r_write_reg_addr_fail\n");
10002700:	b42ff0ef          	jal	10001a42 <log_printf>
        return false;
10002704:	c002                	sw	zero,0(sp)
    // Step3: 데이터 읽기
	*data = sim_i2c_read_byte(0);  // 마지막 바이트는 NACK 송신

    sim_i2c_stop();
    return true;
}
10002706:	40c2                	lw	ra,16(sp)
10002708:	4432                	lw	s0,12(sp)
1000270a:	4502                	lw	a0,0(sp)
1000270c:	44a2                	lw	s1,8(sp)
1000270e:	0151                	addi	sp,sp,20
10002710:	8082                	ret
    if (!sim_i2c_write_byte(reg_addr)) {
10002712:	8522                	mv	a0,s0
10002714:	913fe0ef          	jal	10001026 <sim_i2c_write_byte>
10002718:	e901                	bnez	a0,10002728 <dev_sim_i2c_read_reg+0x4e>
        sim_i2c_stop();
1000271a:	8dffe0ef          	jal	10000ff8 <sim_i2c_stop>
		log_printf("r_write_reg_addr_fail\n");
1000271e:	10006537          	lui	a0,0x10006
10002722:	77850513          	addi	a0,a0,1912 # 10006778 <sens.7+0x228>
10002726:	bfe9                	j	10002700 <dev_sim_i2c_read_reg+0x26>
    sim_i2c_start();
10002728:	895fe0ef          	jal	10000fbc <sim_i2c_start>
    if (!sim_i2c_write_byte(addr_r)) {
1000272c:	05100513          	li	a0,81
10002730:	8f7fe0ef          	jal	10001026 <sim_i2c_write_byte>
10002734:	c02a                	sw	a0,0(sp)
10002736:	e901                	bnez	a0,10002746 <dev_sim_i2c_read_reg+0x6c>
        sim_i2c_stop();
10002738:	8c1fe0ef          	jal	10000ff8 <sim_i2c_stop>
		log_printf("r_write_addr_r_fail\n");
1000273c:	10006537          	lui	a0,0x10006
10002740:	79050513          	addi	a0,a0,1936 # 10006790 <sens.7+0x240>
10002744:	bf75                	j	10002700 <dev_sim_i2c_read_reg+0x26>
    sda_release_high();           // SDA 를 놓고 수신 준비
10002746:	f26fe0ef          	jal	10000e6c <sda_release_high>
    delay_us(1);
1000274a:	4505                	li	a0,1
1000274c:	0ffff097          	auipc	ra,0xffff
10002750:	944080e7          	jalr	-1724(ra) # 20001090 <delay_us>
    for (bit = 0; bit < 8; bit++) {
10002754:	4401                	li	s0,0
    uint8_t byte = 0;
10002756:	4481                	li	s1,0
        scl_release_high();
10002758:	f0afe0ef          	jal	10000e62 <scl_release_high>
        delay_us(2);
1000275c:	4509                	li	a0,2
1000275e:	0ffff097          	auipc	ra,0xffff
10002762:	932080e7          	jalr	-1742(ra) # 20001090 <delay_us>
	uint32_t read_gpio_val = GPIO_INOUT->GPIO_I;
10002766:	40010737          	lui	a4,0x40010
1000276a:	5314                	lw	a3,32(a4)
    return gpio_read_bits(s_sda_mask);
1000276c:	20002737          	lui	a4,0x20002
	if(gpio_bits&read_gpio_val)
10002770:	06872703          	lw	a4,104(a4) # 20002068 <s_sda_mask>
10002774:	8ef9                	and	a3,a3,a4
10002776:	00149713          	slli	a4,s1,0x1
            byte <<= 1;
1000277a:	0ff77493          	zext.b	s1,a4
1000277e:	c689                	beqz	a3,10002788 <dev_sim_i2c_read_reg+0xae>
            byte = (byte << 1) | 0x01;
10002780:	00176713          	ori	a4,a4,1
10002784:	0ff77493          	zext.b	s1,a4
        scl_output_low();
10002788:	f35fd0ef          	jal	100006bc <scl_output_low>
        delay_us(1);
1000278c:	4505                	li	a0,1
1000278e:	0ffff097          	auipc	ra,0xffff
10002792:	902080e7          	jalr	-1790(ra) # 20001090 <delay_us>
    for (bit = 0; bit < 8; bit++) {
10002796:	00140793          	addi	a5,s0,1
1000279a:	0ff7f413          	zext.b	s0,a5
1000279e:	4721                	li	a4,8
100027a0:	fae41ce3          	bne	s0,a4,10002758 <dev_sim_i2c_read_reg+0x7e>
        sda_release_high();       // NACK: SDA 놓음 (풀업으로 High)
100027a4:	ec8fe0ef          	jal	10000e6c <sda_release_high>
    delay_us(1);
100027a8:	4505                	li	a0,1
100027aa:	0ffff097          	auipc	ra,0xffff
100027ae:	8e6080e7          	jalr	-1818(ra) # 20001090 <delay_us>
    scl_release_high();
100027b2:	eb0fe0ef          	jal	10000e62 <scl_release_high>
    delay_us(2);
100027b6:	4509                	li	a0,2
100027b8:	0ffff097          	auipc	ra,0xffff
100027bc:	8d8080e7          	jalr	-1832(ra) # 20001090 <delay_us>
    scl_output_low();
100027c0:	efdfd0ef          	jal	100006bc <scl_output_low>
    delay_us(1);
100027c4:	4505                	li	a0,1
100027c6:	0ffff097          	auipc	ra,0xffff
100027ca:	8ca080e7          	jalr	-1846(ra) # 20001090 <delay_us>
    sda_release_high();           // SDA 놓음
100027ce:	e9efe0ef          	jal	10000e6c <sda_release_high>
	*data = sim_i2c_read_byte(0);  // 마지막 바이트는 NACK 송신
100027d2:	4792                	lw	a5,4(sp)
100027d4:	00978023          	sb	s1,0(a5)
    sim_i2c_stop();
100027d8:	821fe0ef          	jal	10000ff8 <sim_i2c_stop>
    return true;
100027dc:	b72d                	j	10002706 <dev_sim_i2c_read_reg+0x2c>

100027de <dev_sim_i2c_write_reg.isra.0>:
bool dev_sim_i2c_write_reg(uint8_t reg_addr, uint8_t data)
100027de:	1151                	addi	sp,sp,-12
100027e0:	c222                	sw	s0,4(sp)
100027e2:	c026                	sw	s1,0(sp)
100027e4:	c406                	sw	ra,8(sp)
100027e6:	84aa                	mv	s1,a0
100027e8:	842e                	mv	s0,a1
    sim_i2c_start();
100027ea:	fd2fe0ef          	jal	10000fbc <sim_i2c_start>
    if (!sim_i2c_write_byte(addr_w)) {
100027ee:	05000513          	li	a0,80
100027f2:	835fe0ef          	jal	10001026 <sim_i2c_write_byte>
100027f6:	ed09                	bnez	a0,10002810 <dev_sim_i2c_write_reg.isra.0+0x32>
        sim_i2c_stop();
100027f8:	801fe0ef          	jal	10000ff8 <sim_i2c_stop>
		log_printf("write_addr_w_fail\n");
100027fc:	10006537          	lui	a0,0x10006
10002800:	7a850513          	addi	a0,a0,1960 # 100067a8 <sens.7+0x258>
}
10002804:	4412                	lw	s0,4(sp)
10002806:	40a2                	lw	ra,8(sp)
10002808:	4482                	lw	s1,0(sp)
1000280a:	0131                	addi	sp,sp,12
		log_printf("write_reg_addr_fail\n");
1000280c:	a36ff06f          	j	10001a42 <log_printf>
    if (!sim_i2c_write_byte(reg_addr)) {
10002810:	8526                	mv	a0,s1
10002812:	815fe0ef          	jal	10001026 <sim_i2c_write_byte>
10002816:	e901                	bnez	a0,10002826 <dev_sim_i2c_write_reg.isra.0+0x48>
        sim_i2c_stop();
10002818:	fe0fe0ef          	jal	10000ff8 <sim_i2c_stop>
		log_printf("write_reg_addr_fail\n");
1000281c:	10006537          	lui	a0,0x10006
10002820:	7bc50513          	addi	a0,a0,1980 # 100067bc <sens.7+0x26c>
10002824:	b7c5                	j	10002804 <dev_sim_i2c_write_reg.isra.0+0x26>
	if (!sim_i2c_write_byte(data)) {
10002826:	8522                	mv	a0,s0
10002828:	ffefe0ef          	jal	10001026 <sim_i2c_write_byte>
1000282c:	e901                	bnez	a0,1000283c <dev_sim_i2c_write_reg.isra.0+0x5e>
		sim_i2c_stop();
1000282e:	fcafe0ef          	jal	10000ff8 <sim_i2c_stop>
		log_printf("write_data_fail\n");
10002832:	10006537          	lui	a0,0x10006
10002836:	7d450513          	addi	a0,a0,2004 # 100067d4 <sens.7+0x284>
1000283a:	b7e9                	j	10002804 <dev_sim_i2c_write_reg.isra.0+0x26>
}
1000283c:	4412                	lw	s0,4(sp)
1000283e:	40a2                	lw	ra,8(sp)
10002840:	4482                	lw	s1,0(sp)
10002842:	0131                	addi	sp,sp,12
    sim_i2c_stop();
10002844:	fb4fe06f          	j	10000ff8 <sim_i2c_stop>

10002848 <wr_verify>:
{
10002848:	1131                	addi	sp,sp,-20
1000284a:	c622                	sw	s0,12(sp)
1000284c:	c426                	sw	s1,8(sp)
1000284e:	c806                	sw	ra,16(sp)
10002850:	c02a                	sw	a0,0(sp)
10002852:	84ae                	mv	s1,a1
    for (uint32_t n = 0; n < 5; n++) {
10002854:	4401                	li	s0,0
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10002856:	4502                	lw	a0,0(sp)
10002858:	85a6                	mv	a1,s1
        uint8_t rd = 0;
1000285a:	000103a3          	sb	zero,7(sp)
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
1000285e:	3741                	jal	100027de <dev_sim_i2c_write_reg.isra.0>
        if (dev_sim_i2c_read_reg(reg, &rd) && rd == val) return 1;
10002860:	4502                	lw	a0,0(sp)
10002862:	00710593          	addi	a1,sp,7
10002866:	3d95                	jal	100026da <dev_sim_i2c_read_reg>
10002868:	c919                	beqz	a0,1000287e <wr_verify+0x36>
1000286a:	00714703          	lbu	a4,7(sp)
1000286e:	00971863          	bne	a4,s1,1000287e <wr_verify+0x36>
10002872:	4505                	li	a0,1
}
10002874:	40c2                	lw	ra,16(sp)
10002876:	4432                	lw	s0,12(sp)
10002878:	44a2                	lw	s1,8(sp)
1000287a:	0151                	addi	sp,sp,20
1000287c:	8082                	ret
    for (uint32_t n = 0; n < 5; n++) {
1000287e:	0405                	addi	s0,s0,1
10002880:	4715                	li	a4,5
10002882:	fce41ae3          	bne	s0,a4,10002856 <wr_verify+0xe>
    return 0;
10002886:	4501                	li	a0,0
10002888:	b7f5                	j	10002874 <wr_verify+0x2c>

1000288a <at10_set_threshold>:
#else
uint32_t at10_threshold_reg(uint32_t sens) { (void)sens; return 0; }
#endif

uint32_t at10_set_threshold(uint32_t sens)
{
1000288a:	1151                	addi	sp,sp,-12
1000288c:	c406                	sw	ra,8(sp)
1000288e:	c222                	sw	s0,4(sp)
10002890:	c026                	sw	s1,0(sp)
    uint32_t fail = 0;
#if (DETECT_SOURCE != SRC_FILT)
    uint32_t thr = at10_threshold_reg(sens);
10002892:	ca3fd0ef          	jal	10000534 <at10_threshold_reg>
10002896:	84aa                	mv	s1,a0
    if (!wr_verify(0x6E, 0xA0 | 0x40))      fail |= 0x01;   /* 원본 0xA0 + bit6 (임계 레지스터 사용) */
10002898:	0e000593          	li	a1,224
1000289c:	06e00513          	li	a0,110
100028a0:	3765                	jal	10002848 <wr_verify>
100028a2:	842a                	mv	s0,a0
    if (!wr_verify(0x0F, (uint8_t)thr))     fail |= 0x02;
100028a4:	0ff4f593          	zext.b	a1,s1
100028a8:	453d                	li	a0,15
100028aa:	3f79                	jal	10002848 <wr_verify>
100028ac:	c505                	beqz	a0,100028d4 <at10_set_threshold+0x4a>
100028ae:	00144413          	xori	s0,s0,1
    if (!wr_verify(0x10, (uint8_t)(thr >> 8))) fail |= 0x04;
100028b2:	0084d593          	srli	a1,s1,0x8
100028b6:	0ff5f593          	zext.b	a1,a1
100028ba:	4541                	li	a0,16
100028bc:	0ff47413          	zext.b	s0,s0
100028c0:	3761                	jal	10002848 <wr_verify>
100028c2:	e119                	bnez	a0,100028c8 <at10_set_threshold+0x3e>
100028c4:	00446413          	ori	s0,s0,4
#else
    (void)sens;
#endif
    return fail;
}
100028c8:	40a2                	lw	ra,8(sp)
100028ca:	8522                	mv	a0,s0
100028cc:	4412                	lw	s0,4(sp)
100028ce:	4482                	lw	s1,0(sp)
100028d0:	0131                	addi	sp,sp,12
100028d2:	8082                	ret
    if (!wr_verify(0x0F, (uint8_t)thr))     fail |= 0x02;
100028d4:	00344413          	xori	s0,s0,3
100028d8:	bfe9                	j	100028b2 <at10_set_threshold+0x28>

100028da <at10_soft_reset>:
{
100028da:	1171                	addi	sp,sp,-4
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
100028dc:	4581                	li	a1,0
100028de:	4501                	li	a0,0
{
100028e0:	c006                	sw	ra,0(sp)
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
100028e2:	3df5                	jal	100027de <dev_sim_i2c_write_reg.isra.0>
}
100028e4:	4082                	lw	ra,0(sp)
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
100028e6:	4585                	li	a1,1
100028e8:	4501                	li	a0,0
}
100028ea:	0111                	addi	sp,sp,4
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
100028ec:	bdcd                	j	100027de <dev_sim_i2c_write_reg.isra.0>

100028ee <TIMER1_Handler>:
    }
}

/* 레이더 샘플 + 조도 */
ATTRIBUTE_ISR void TIMER1_Handler(void)
{
100028ee:	fcc10113          	addi	sp,sp,-52
100028f2:	d022                	sw	s0,32(sp)
100028f4:	d806                	sw	ra,48(sp)
100028f6:	d616                	sw	t0,44(sp)
100028f8:	d41a                	sw	t1,40(sp)
100028fa:	d21e                	sw	t2,36(sp)
100028fc:	ce26                	sw	s1,28(sp)
100028fe:	cc2a                	sw	a0,24(sp)
10002900:	ca2e                	sw	a1,20(sp)
10002902:	c832                	sw	a2,16(sp)
10002904:	c636                	sw	a3,12(sp)
10002906:	c43a                	sw	a4,8(sp)
10002908:	c23e                	sw	a5,4(sp)
1000290a:	20002437          	lui	s0,0x20002
    if (!is_gpadc_ilde()) return 0;
1000290e:	606030ef          	jal	10005f14 <is_gpadc_ilde>
10002912:	cd440413          	addi	s0,s0,-812 # 20001cd4 <state>
10002916:	c131                	beqz	a0,1000295a <TIMER1_Handler+0x6c>
    *mv = gpadc_get_sample(RADAR_ADC_CHANNEL);
10002918:	4505                	li	a0,1
1000291a:	962fe0ef          	jal	10000a7c <gpadc_get_sample>
1000291e:	84aa                	mv	s1,a0
    set_gpadc_idle();
10002920:	604030ef          	jal	10005f24 <set_gpadc_idle>
    if (!adc_read(&mv) || mv == 0 || mv > RADAR_ADC_MAX_MV) return;
10002924:	fff48793          	addi	a5,s1,-1
10002928:	07c2                	slli	a5,a5,0x10
1000292a:	83c1                	srli	a5,a5,0x10
1000292c:	51300713          	li	a4,1299
10002930:	02f76563          	bltu	a4,a5,1000295a <TIMER1_Handler+0x6c>
    nx = (uint8_t)((fifo_wr + 1U) % FIFO_NUM);
10002934:	6f944783          	lbu	a5,1785(s0)
    if (nx == fifo_rd) return;                  /* 꽉 차면 버림 */
10002938:	6f844703          	lbu	a4,1784(s0)
    nx = (uint8_t)((fifo_wr + 1U) % FIFO_NUM);
1000293c:	0785                	addi	a5,a5,1
1000293e:	8bbd                	andi	a5,a5,15
    if (nx == fifo_rd) return;                  /* 꽉 차면 버림 */
10002940:	00e78d63          	beq	a5,a4,1000295a <TIMER1_Handler+0x6c>
    fifo[fifo_wr] = (uint16_t)(mv << 3);
10002944:	6f944703          	lbu	a4,1785(s0)
10002948:	048e                	slli	s1,s1,0x3
1000294a:	04c2                	slli	s1,s1,0x10
1000294c:	0706                	slli	a4,a4,0x1
1000294e:	80c1                	srli	s1,s1,0x10
10002950:	9722                	add	a4,a4,s0
10002952:	6e971e23          	sh	s1,1788(a4)
    fifo_wr = nx;
10002956:	6ef40ca3          	sb	a5,1785(s0)
    static uint8_t ls_div;

    dev_radar_sample_isr();
    if (++ls_div >= LS_EVERY) {
1000295a:	7d844783          	lbu	a5,2008(s0)
1000295e:	07c00713          	li	a4,124
10002962:	0785                	addi	a5,a5,1
10002964:	0ff7f793          	zext.b	a5,a5
10002968:	02f76863          	bltu	a4,a5,10002998 <TIMER1_Handler+0xaa>
1000296c:	7cf40c23          	sb	a5,2008(s0)
        ls_div = 0;
        dev_ls_sample_isr(cfg.lux_mv);
    }
    timerx_int_clear(TIMER1);
}
10002970:	5402                	lw	s0,32(sp)
	*(volatile uint8_t*)(TIMER_BASE + 0x0C + (TIMERx * 0x14));
10002972:	410087b7          	lui	a5,0x41008
10002976:	0207c783          	lbu	a5,32(a5) # 41008020 <__StackTop+0x21004020>
1000297a:	50c2                	lw	ra,48(sp)
1000297c:	52b2                	lw	t0,44(sp)
1000297e:	5322                	lw	t1,40(sp)
10002980:	5392                	lw	t2,36(sp)
10002982:	44f2                	lw	s1,28(sp)
10002984:	4562                	lw	a0,24(sp)
10002986:	45d2                	lw	a1,20(sp)
10002988:	4642                	lw	a2,16(sp)
1000298a:	46b2                	lw	a3,12(sp)
1000298c:	4722                	lw	a4,8(sp)
1000298e:	4792                	lw	a5,4(sp)
10002990:	03410113          	addi	sp,sp,52
10002994:	30200073          	mret
        dev_ls_sample_isr(cfg.lux_mv);
10002998:	02045483          	lhu	s1,32(s0)
        ls_div = 0;
1000299c:	7c040c23          	sb	zero,2008(s0)
    if (is_gpadc_ilde()) {
100029a0:	574030ef          	jal	10005f14 <is_gpadc_ilde>
100029a4:	c929                	beqz	a0,100029f6 <TIMER1_Handler+0x108>
        uint32_t raw = gpadc_get_sample(LS_ADC_CHANNEL);
100029a6:	4511                	li	a0,4
100029a8:	8d4fe0ef          	jal	10000a7c <gpadc_get_sample>
100029ac:	c02a                	sw	a0,0(sp)
        set_gpadc_idle();
100029ae:	576030ef          	jal	10005f24 <set_gpadc_idle>
        uint32_t diff = raw > avg ? raw - avg : avg - raw;
100029b2:	48442783          	lw	a5,1156(s0)
100029b6:	4502                	lw	a0,0(sp)
100029b8:	40a786b3          	sub	a3,a5,a0
100029bc:	00a7f463          	bgeu	a5,a0,100029c4 <TIMER1_Handler+0xd6>
100029c0:	40f506b3          	sub	a3,a0,a5
        if (avg != 0 && diff > avg * 30U / 100U && ++rejects <= 3) {
100029c4:	cf9d                	beqz	a5,10002a02 <TIMER1_Handler+0x114>
100029c6:	4779                	li	a4,30
100029c8:	02e78733          	mul	a4,a5,a4
100029cc:	06400613          	li	a2,100
100029d0:	02c75733          	divu	a4,a4,a2
100029d4:	02d77763          	bgeu	a4,a3,10002a02 <TIMER1_Handler+0x114>
100029d8:	7d944703          	lbu	a4,2009(s0)
100029dc:	468d                	li	a3,3
100029de:	0705                	addi	a4,a4,1
100029e0:	0ff77713          	zext.b	a4,a4
100029e4:	7ce40ca3          	sb	a4,2009(s0)
100029e8:	00e6ed63          	bltu	a3,a4,10002a02 <TIMER1_Handler+0x114>
            avg = push(avg);
100029ec:	853e                	mv	a0,a5
            avg = push(raw);
100029ee:	bc1fd0ef          	jal	100005ae <push>
100029f2:	48a42223          	sw	a0,1156(s0)
    status = (avg < threshold_mv) ? LIGHT_SENSOR_BRIGHT : LIGHT_SENSOR_DARK;
100029f6:	48442783          	lw	a5,1156(s0)
100029fa:	0097b4b3          	sltu	s1,a5,s1
100029fe:	d404                	sw	s1,40(s0)
}
10002a00:	bf85                	j	10002970 <TIMER1_Handler+0x82>
            rejects = 0;
10002a02:	7c040ca3          	sb	zero,2009(s0)
10002a06:	b7e5                	j	100029ee <TIMER1_Handler+0x100>

10002a08 <TIMER0_Handler>:

ATTRIBUTE_ISR void TIMER0_Handler(void)
{
10002a08:	1171                	addi	sp,sp,-4
10002a0a:	c03e                	sw	a5,0(sp)
10002a0c:	410087b7          	lui	a5,0x41008
10002a10:	00c7c783          	lbu	a5,12(a5) # 4100800c <__StackTop+0x2100400c>
    timerx_int_clear(TIMER0);
}
10002a14:	4782                	lw	a5,0(sp)
10002a16:	0111                	addi	sp,sp,4
10002a18:	30200073          	mret

10002a1c <TIMER2_Handler>:

ATTRIBUTE_ISR void TIMER2_Handler(void)
{
10002a1c:	fd810113          	addi	sp,sp,-40
10002a20:	ca2a                	sw	a0,20(sp)
    timer_disable(TIMER2);
10002a22:	4509                	li	a0,2
{
10002a24:	c03e                	sw	a5,0(sp)
10002a26:	d206                	sw	ra,36(sp)
10002a28:	d016                	sw	t0,32(sp)
10002a2a:	ce1a                	sw	t1,28(sp)
10002a2c:	cc1e                	sw	t2,24(sp)
10002a2e:	c82e                	sw	a1,16(sp)
10002a30:	c632                	sw	a2,12(sp)
10002a32:	c436                	sw	a3,8(sp)
10002a34:	c23a                	sw	a4,4(sp)
    timer_disable(TIMER2);
10002a36:	c9ffd0ef          	jal	100006d4 <timer_disable>
10002a3a:	410087b7          	lui	a5,0x41008
10002a3e:	0347c783          	lbu	a5,52(a5) # 41008034 <__StackTop+0x21004034>
    timerx_int_clear(TIMER2);
}
10002a42:	5092                	lw	ra,36(sp)
10002a44:	5282                	lw	t0,32(sp)
10002a46:	4372                	lw	t1,28(sp)
10002a48:	43e2                	lw	t2,24(sp)
10002a4a:	4552                	lw	a0,20(sp)
10002a4c:	45c2                	lw	a1,16(sp)
10002a4e:	4632                	lw	a2,12(sp)
10002a50:	46a2                	lw	a3,8(sp)
10002a52:	4712                	lw	a4,4(sp)
10002a54:	4782                	lw	a5,0(sp)
10002a56:	02810113          	addi	sp,sp,40
10002a5a:	30200073          	mret

10002a5e <UART1_Handler>:

ATTRIBUTE_ISR void UART1_Handler(void) {}
10002a5e:	30200073          	mret

10002a62 <WDT_Handler>:
ATTRIBUTE_ISR void GPADC_Handler(void) {}
ATTRIBUTE_ISR void WDT_Handler(void) {}
10002a62:	30200073          	mret

10002a66 <TIMER3_Handler>:
ATTRIBUTE_ISR void TIMER3_Handler(void) {}
10002a66:	30200073          	mret

10002a6a <TIMER4_Handler>:
ATTRIBUTE_ISR void TIMER4_Handler(void) {}
10002a6a:	30200073          	mret

10002a6e <TIMER5_Handler>:
ATTRIBUTE_ISR void TIMER5_Handler(void) {}
10002a6e:	30200073          	mret

10002a72 <TIMER6_Handler>:
ATTRIBUTE_ISR void TIMER6_Handler(void) {}
10002a72:	30200073          	mret

10002a76 <TIMER7_Handler>:
ATTRIBUTE_ISR void TIMER7_Handler(void) {}
10002a76:	30200073          	mret

10002a7a <strlen>:
{
10002a7a:	872a                	mv	a4,a0
    while(str[c++] != '\0');
10002a7c:	4781                	li	a5,0
10002a7e:	853e                	mv	a0,a5
10002a80:	0785                	addi	a5,a5,1
10002a82:	00f706b3          	add	a3,a4,a5
10002a86:	fff6c683          	lbu	a3,-1(a3)
10002a8a:	faf5                	bnez	a3,10002a7e <strlen+0x4>
}
10002a8c:	8082                	ret

10002a8e <puts>:
{
10002a8e:	1161                	addi	sp,sp,-8
10002a90:	c206                	sw	ra,4(sp)
10002a92:	c022                	sw	s0,0(sp)
10002a94:	842a                	mv	s0,a0
    uart_send(LOG_UART, (void *)str, strlen(str));
10002a96:	37d5                	jal	10002a7a <strlen>
10002a98:	85aa                	mv	a1,a0
10002a9a:	8522                	mv	a0,s0
10002a9c:	bdafe0ef          	jal	10000e76 <uart_send.constprop.0>
    uart_send(LOG_UART, "\n", 1);
10002aa0:	10007537          	lui	a0,0x10007
10002aa4:	bc850513          	addi	a0,a0,-1080 # 10006bc8 <sens.7+0x678>
10002aa8:	4585                	li	a1,1
10002aaa:	bccfe0ef          	jal	10000e76 <uart_send.constprop.0>
}
10002aae:	4092                	lw	ra,4(sp)
10002ab0:	4402                	lw	s0,0(sp)
10002ab2:	4501                	li	a0,0
10002ab4:	0121                	addi	sp,sp,8
10002ab6:	8082                	ret

10002ab8 <main>:
    dev_wdt_feed();
    lamp_seq_start(SEQ_BOOT, 1);    /* → 30 % → 점등 → 소등 → 대기 */
}

int main(void)
{
10002ab8:	f9c10113          	addi	sp,sp,-100
10002abc:	d086                	sw	ra,96(sp)
10002abe:	cea2                	sw	s0,92(sp)
10002ac0:	cca6                	sw	s1,88(sp)
    __asm volatile("mv %0, sp" : "=r"(sp));
10002ac2:	870a                	mv	a4,sp
    for (volatile uint32_t *p = __HeapLimit; (uintptr_t)p < sp - 64U; p++) *p = PAINT;
10002ac4:	200027b7          	lui	a5,0x20002
10002ac8:	c3a566b7          	lui	a3,0xc3a56
10002acc:	6a078793          	addi	a5,a5,1696 # 200026a0 <__HeapLimit>
10002ad0:	fc070713          	addi	a4,a4,-64
10002ad4:	a3c68693          	addi	a3,a3,-1476 # c3a55a3c <__StackTop+0xa3a51a3c>
10002ad8:	16e7e4e3          	bltu	a5,a4,10003440 <main+0x988>
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10002adc:	400107b7          	lui	a5,0x40010
10002ae0:	02800713          	li	a4,40
10002ae4:	20e78423          	sb	a4,520(a5) # 40010208 <__StackTop+0x2000c208>
10002ae8:	4725                	li	a4,9
10002aea:	20e784a3          	sb	a4,521(a5)
    SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = 1;
10002aee:	400006b7          	lui	a3,0x40000
10002af2:	52dc                	lw	a5,36(a3)
10002af4:	767d                	lui	a2,0xfffff
10002af6:	3ff60613          	addi	a2,a2,1023 # fffff3ff <__StackTop+0xdfffb3ff>
10002afa:	8ff1                	and	a5,a5,a2
10002afc:	4007e793          	ori	a5,a5,1024
10002b00:	d2dc                	sw	a5,36(a3)
	RESET_UART(uart_id);
10002b02:	40000793          	li	a5,1024
10002b06:	c69c                	sw	a5,8(a3)
10002b08:	de02                	sw	zero,60(sp)
10002b0a:	57f2                	lw	a5,60(sp)
10002b0c:	12f75ee3          	bge	a4,a5,10003448 <main+0x990>
10002b10:	400006b7          	lui	a3,0x40000
10002b14:	0006a423          	sw	zero,8(a3) # 40000008 <__StackTop+0x1fffc008>
    if( SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL == 2)
10002b18:	52dc                	lw	a5,36(a3)
10002b1a:	4709                	li	a4,2
10002b1c:	83a9                	srli	a5,a5,0xa
10002b1e:	8b8d                	andi	a5,a5,3
10002b20:	12e799e3          	bne	a5,a4,10003452 <main+0x99a>
        return 48000000;
10002b24:	02dc7737          	lui	a4,0x2dc7
10002b28:	c0070713          	addi	a4,a4,-1024 # 2dc6c00 <__ROM_SIZE+0x2d86c00>
    if( SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL == 2)
10002b2c:	52dc                	lw	a5,36(a3)
    NVIC_SetPriority(irq_n, IRQ_HIGH_PRIORITY);
10002b2e:	4561                	li	a0,24
    UARTx->LCR_b.DLAB = 1;
10002b30:	410017b7          	lui	a5,0x41001
10002b34:	00c7c683          	lbu	a3,12(a5) # 4100100c <__StackTop+0x20ffd00c>
 *        - BIT2: Watchdog reset
 *        - BIT3: Software reset
 */
uint32_t get_reset_flag(void) 
{
    return AON_CTRL->CPU_RST_RCD;
10002b38:	40080437          	lui	s0,0x40080
10002b3c:	f806e693          	ori	a3,a3,-128
10002b40:	00d78623          	sb	a3,12(a5)
    int divisor = ((get_uart_clk() / baudrate) >> 4);
10002b44:	66f1                	lui	a3,0x1c
10002b46:	20068693          	addi	a3,a3,512 # 1c200 <hal_clock.c.a748d34d+0x5c8>
10002b4a:	02d75733          	divu	a4,a4,a3
10002b4e:	8311                	srli	a4,a4,0x4
    UARTx->DLL = divisor & 0xff;
10002b50:	0ff77713          	zext.b	a4,a4
10002b54:	00e78023          	sb	a4,0(a5)
    UARTx->DLH = (divisor >> 8) & 0xff;
10002b58:	00078223          	sb	zero,4(a5)
    UARTx->DLF = fract;
10002b5c:	0c078023          	sb	zero,192(a5)
    UARTx->LCR_b.DLAB = 0;
10002b60:	00c7c703          	lbu	a4,12(a5)
10002b64:	07f77713          	andi	a4,a4,127
10002b68:	00e78623          	sb	a4,12(a5)
    UARTx->LCR &= (~LCR_PARITY_ENABLE);
10002b6c:	00c7c703          	lbu	a4,12(a5)
10002b70:	0f777713          	andi	a4,a4,247
10002b74:	00e78623          	sb	a4,12(a5)
    UARTx->LCR |= LCR_WORD_SIZE_8;
10002b78:	00c7c703          	lbu	a4,12(a5)
10002b7c:	00376713          	ori	a4,a4,3
10002b80:	00e78623          	sb	a4,12(a5)
    UARTx->LCR &= LCR_STOP_BIT1;
10002b84:	00c7c703          	lbu	a4,12(a5)
10002b88:	0fb77713          	andi	a4,a4,251
10002b8c:	00e78623          	sb	a4,12(a5)
    UARTx->IER_b.ERBFI = 0;
10002b90:	0047c703          	lbu	a4,4(a5)
10002b94:	9b79                	andi	a4,a4,-2
10002b96:	00e78223          	sb	a4,4(a5)
    UARTx->IER_b.ETBEI = 0;
10002b9a:	0047c703          	lbu	a4,4(a5)
10002b9e:	9b75                	andi	a4,a4,-3
10002ba0:	00e78223          	sb	a4,4(a5)
    UARTx->FCR_b.FIFOE = 0x1;
10002ba4:	0087c703          	lbu	a4,8(a5)
10002ba8:	00176713          	ori	a4,a4,1
10002bac:	00e78423          	sb	a4,8(a5)
    UARTx->FCR_b.RT = 1;
10002bb0:	0087c703          	lbu	a4,8(a5)
10002bb4:	03f77713          	andi	a4,a4,63
10002bb8:	04076713          	ori	a4,a4,64
10002bbc:	00e78423          	sb	a4,8(a5)
    NVIC_SetPriority(irq_n, IRQ_HIGH_PRIORITY);
10002bc0:	a30fe0ef          	jal	10000df0 <csi_vic_set_prio.constprop.0>
    CLIC->CLICINT[IRQn].IE |= CLIC_INTIE_IE_Msk;
10002bc4:	e0801737          	lui	a4,0xe0801
10002bc8:	06174783          	lbu	a5,97(a4) # e0801061 <__StackTop+0xc07fd061>
    ble_stack_paint();
#if (LOG_ENABLE)
    log_dbg_init();
    log_printf("10N20 V1.7.0 BLE_APP:%d BUSY:%d/%d RF_WD:%d (%s %s)\n", BLE_APP,
10002bcc:	6685                	lui	a3,0x1
10002bce:	10007537          	lui	a0,0x10007
10002bd2:	0017e793          	ori	a5,a5,1
10002bd6:	06f700a3          	sb	a5,97(a4)
10002bda:	100077b7          	lui	a5,0x10007
10002bde:	85078793          	addi	a5,a5,-1968 # 10006850 <sens.7+0x300>
10002be2:	4705                	li	a4,1
10002be4:	c03e                	sw	a5,0(sp)
10002be6:	100077b7          	lui	a5,0x10007
10002bea:	85ba                	mv	a1,a4
10002bec:	bb868693          	addi	a3,a3,-1096 # bb8 <__STACK_SIZE+0x7b8>
10002bf0:	80c78793          	addi	a5,a5,-2036 # 1000680c <sens.7+0x2bc>
10002bf4:	3e800613          	li	a2,1000
10002bf8:	81850513          	addi	a0,a0,-2024 # 10006818 <sens.7+0x2c8>
10002bfc:	e47fe0ef          	jal	10001a42 <log_printf>
               BLE_BUSY_PERIOD_MS, BLE_BUSY_HOLD_MS, RF_WATCHDOG, __DATE__, __TIME__);
    log_printf("SDK_VERSION:%x SDK_DATE:%x\n", SDK_VERSION, SDK_DATE);
10002c00:	20260637          	lui	a2,0x20260
10002c04:	65c1                	lui	a1,0x10
10002c06:	10007537          	lui	a0,0x10007
10002c0a:	61760613          	addi	a2,a2,1559 # 20260617 <__StackTop+0x25c617>
10002c0e:	10158593          	addi	a1,a1,257 # 10101 <driver_flash.c.9fa8c04f+0xd30>
10002c12:	85c50513          	addi	a0,a0,-1956 # 1000685c <sens.7+0x30c>
10002c16:	e2dfe0ef          	jal	10001a42 <log_printf>
10002c1a:	08045583          	lhu	a1,128(s0) # 40080080 <__StackTop+0x2007c080>
#endif
#if (DIAG_LOG)
    log_printf("RESET record:%x\n", get_reset_flag());  /* 지난 리셋의 원인 비트 */
10002c1e:	10007537          	lui	a0,0x10007
10002c22:	87850513          	addi	a0,a0,-1928 # 10006878 <sens.7+0x328>
10002c26:	e1dfe0ef          	jal	10001a42 <log_printf>
 * 
 * @note Write 1 to corresponding bits to clear status
 */
void clear_reset_flag(uint32_t d) 
{
    AON_CTRL->CPU_RST_CLR = d;
10002c2a:	3ff00793          	li	a5,1023
10002c2e:	08f41223          	sh	a5,132(s0)
void group_init(void)
{
    static const uint8_t head[] = { 0x00, 0x00, 0x42, 0x25 };
    static const uint8_t tail[] = { 0x02, 0x01, 0x06, 0x1B, 0x03, 0x00, 0x01 };
#if (RF_WATCHDOG)
    uint8_t *bufs[] = { tx_ir, tx_motion, tx_sync, tx_kick };
10002c32:	10006437          	lui	s0,0x10006
    clear_reset_flag(0x3ff);                            /* 지워 두어야 다음 리셋 원인만 남음 */
#endif
    flash_unlock();
10002c36:	0fffe097          	auipc	ra,0xfffe
10002c3a:	c26080e7          	jalr	-986(ra) # 2000085c <flash_unlock>
10002c3e:	14c40413          	addi	s0,s0,332 # 1000614c <hold.8>
10002c42:	4641                	li	a2,16
10002c44:	28c40593          	addi	a1,s0,652
10002c48:	0088                	addi	a0,sp,64
10002c4a:	396030ef          	jal	10005fe0 <memcpy>
    memcpy(lamp_addr, MAC_ADDR, 6);
10002c4e:	200027b7          	lui	a5,0x20002
10002c52:	cd478793          	addi	a5,a5,-812 # 20001cd4 <state>
10002c56:	c63e                	sw	a5,12(sp)
10002c58:	1003f7b7          	lui	a5,0x1003f
10002c5c:	4398                	lw	a4,0(a5)
10002c5e:	46b2                	lw	a3,12(sp)
10002c60:	2ce6aa23          	sw	a4,724(a3)
10002c64:	0047d783          	lhu	a5,4(a5) # 1003f004 <__etext+0x3840c>
10002c68:	2cf69c23          	sh	a5,728(a3)
    if (addr_blank(lamp_addr)) {
10002c6c:	dc1fd0ef          	jal	10000a2c <addr_blank.constprop.0>
10002c70:	7e050763          	beqz	a0,1000345e <main+0x9a6>
        flash_get_device_addr(lamp_addr);
10002c74:	0fffe097          	auipc	ra,0xfffe
10002c78:	dfc080e7          	jalr	-516(ra) # 20000a70 <flash_get_device_addr.constprop.0>
        if (addr_blank(lamp_addr)) {
10002c7c:	db1fd0ef          	jal	10000a2c <addr_blank.constprop.0>
10002c80:	7e050563          	beqz	a0,1000346a <main+0x9b2>
            memcpy(lamp_addr, fixed, 6);
10002c84:	4732                	lw	a4,12(sp)
10002c86:	4e1027b7          	lui	a5,0x4e102
10002c8a:	07d5                	addi	a5,a5,21 # 4e102015 <__StackTop+0x2e0fe015>
10002c8c:	2cf72a23          	sw	a5,724(a4)
            src = "fixed";
10002c90:	100074b7          	lui	s1,0x10007
            memcpy(lamp_addr, fixed, 6);
10002c94:	65300793          	li	a5,1619
10002c98:	2cf71c23          	sh	a5,728(a4)
            src = "fixed";
10002c9c:	80448493          	addi	s1,s1,-2044 # 10006804 <sens.7+0x2b4>
               lamp_addr[2], lamp_addr[1], lamp_addr[0], group_my_id(), src);
10002ca0:	e62fd0ef          	jal	10000302 <group_my_id>
    log_printf("ID addr:%x %x %x %x %x %x id:%d from %s\n", lamp_addr[5], lamp_addr[4], lamp_addr[3],
10002ca4:	47b2                	lw	a5,12(sp)
10002ca6:	c22a                	sw	a0,4(sp)
10002ca8:	c426                	sw	s1,8(sp)
10002caa:	2d47c783          	lbu	a5,724(a5)
10002cae:	4732                	lw	a4,12(sp)
10002cb0:	46b2                	lw	a3,12(sp)
10002cb2:	c03e                	sw	a5,0(sp)
10002cb4:	4632                	lw	a2,12(sp)
10002cb6:	47b2                	lw	a5,12(sp)
10002cb8:	45b2                	lw	a1,12(sp)
10002cba:	2d674703          	lbu	a4,726(a4)
10002cbe:	2d57c783          	lbu	a5,725(a5)
10002cc2:	2d76c683          	lbu	a3,727(a3)
10002cc6:	2d864603          	lbu	a2,728(a2)
10002cca:	2d95c583          	lbu	a1,729(a1)
10002cce:	10007537          	lui	a0,0x10007
10002cd2:	88c50513          	addi	a0,a0,-1908 # 1000688c <sens.7+0x33c>
10002cd6:	d6dfe0ef          	jal	10001a42 <log_printf>
    uint8_t *bufs[] = { tx_ir, tx_motion, tx_sync };
#endif

    lamp_addr_init();

    for (uint32_t i = 0; i < COUNT(bufs); i++) {
10002cda:	009c                	addi	a5,sp,64
        memcpy(bufs[i], head, sizeof(head));
10002cdc:	4384                	lw	s1,0(a5)
10002cde:	4611                	li	a2,4
10002ce0:	29c40593          	addi	a1,s0,668
10002ce4:	8526                	mv	a0,s1
10002ce6:	c83e                	sw	a5,16(sp)
10002ce8:	2f8030ef          	jal	10005fe0 <memcpy>
        memcpy(bufs[i] + 4, MAC_ADDR, 6);
10002cec:	4619                	li	a2,6
10002cee:	1003f5b7          	lui	a1,0x1003f
10002cf2:	00448513          	addi	a0,s1,4
10002cf6:	2ea030ef          	jal	10005fe0 <memcpy>
        memcpy(bufs[i] + 10, tail, sizeof(tail));
10002cfa:	461d                	li	a2,7
10002cfc:	2a040593          	addi	a1,s0,672
10002d00:	00a48513          	addi	a0,s1,10
10002d04:	2dc030ef          	jal	10005fe0 <memcpy>
    for (uint32_t i = 0; i < COUNT(bufs); i++) {
10002d08:	47c2                	lw	a5,16(sp)
10002d0a:	0898                	addi	a4,sp,80
10002d0c:	0791                	addi	a5,a5,4
10002d0e:	fcf717e3          	bne	a4,a5,10002cdc <main+0x224>
    }
#if (RF_WATCHDOG)
    frame_fill(tx_kick, GROUP_NONE, 0, 0, 0, 0);
10002d12:	4532                	lw	a0,12(sp)
10002d14:	4681                	li	a3,0
10002d16:	4701                	li	a4,0
10002d18:	4601                	li	a2,0
10002d1a:	0ff00593          	li	a1,255
10002d1e:	4781                	li	a5,0
10002d20:	45c50513          	addi	a0,a0,1116
10002d24:	a52fe0ef          	jal	10000f76 <frame_fill>
#endif
    rf_private_2g4_init(&rf_cfg);
10002d28:	200007b7          	lui	a5,0x20000
10002d2c:	0c078793          	addi	a5,a5,192 # 200000c0 <floor_hold>
10002d30:	00878513          	addi	a0,a5,8
10002d34:	cc3e                	sw	a5,24(sp)
10002d36:	202030ef          	jal	10005f38 <rf_private_2g4_init>
    rf_2g4_set_tx_power(RF_TX_DBM);
10002d3a:	4529                	li	a0,10
10002d3c:	1ae030ef          	jal	10005eea <rf_2g4_set_tx_power>
    rf_private_2g4_rx_data(rf_2g4_rx_data_buf, MAX_RF_LENGTH, rf_cfg.channel);
10002d40:	47e2                	lw	a5,24(sp)
10002d42:	20002537          	lui	a0,0x20002
10002d46:	02700593          	li	a1,39
10002d4a:	0087d603          	lhu	a2,8(a5)
10002d4e:	66c50513          	addi	a0,a0,1644 # 2000266c <rf_2g4_rx_data_buf>
10002d52:	062030ef          	jal	10005db4 <rf_private_2g4_rx_data>
    s_scl_mask = (1UL << s_scl_pin);
10002d56:	4732                	lw	a4,12(sp)
10002d58:	001007b7          	lui	a5,0x100
10002d5c:	38f72823          	sw	a5,912(a4)
    s_sda_mask = (1UL << s_sda_pin);
10002d60:	000807b7          	lui	a5,0x80
10002d64:	38f72a23          	sw	a5,916(a4)
    scl_release_high();
10002d68:	8fafe0ef          	jal	10000e62 <scl_release_high>
    sda_release_high();
10002d6c:	900fe0ef          	jal	10000e6c <sda_release_high>
    delay_us(5);
10002d70:	4515                	li	a0,5
10002d72:	0fffe097          	auipc	ra,0xfffe
10002d76:	31e080e7          	jalr	798(ra) # 20001090 <delay_us>
    gpadc_channel_Init(LS_ADC_CHANNEL);
10002d7a:	4511                	li	a0,4
10002d7c:	b42fe0ef          	jal	100010be <gpadc_channel_Init>
    }
}

void ir_init(void (*gap_callback)(void))
{
    gap_cb = gap_callback;
10002d80:	4732                	lw	a4,12(sp)
10002d82:	200017b7          	lui	a5,0x20001
10002d86:	a4e78793          	addi	a5,a5,-1458 # 20000a4e <dev_radar_pause>
    gpio_set_input(IR_RECEIVER_PIN, GPIO_MODE_IN_PULL_UP);
10002d8a:	4509                	li	a0,2
    gap_cb = gap_callback;
10002d8c:	36f72623          	sw	a5,876(a4)
    gpio_set_input(IR_RECEIVER_PIN, GPIO_MODE_IN_PULL_UP);
10002d90:	89afe0ef          	jal	10000e2a <gpio_set_input.constprop.0>
}

void gpio_interrupt_config(uint32_t gpio_bits,GPIO_IT_TYPE_E int_type)
{

	GPIO_INTR->GPIO_IE |= gpio_bits;
10002d94:	400107b7          	lui	a5,0x40010
10002d98:	14078793          	addi	a5,a5,320 # 40010140 <__StackTop+0x2000c140>
10002d9c:	4398                	lw	a4,0(a5)
	
	*(uint32_t*)(GPIO_INTR_BASE + int_type) |= gpio_bits;
	
	NVIC_SetPriority(GPIO_IRQn, IRQ_HIGH_PRIORITY);
10002d9e:	02000513          	li	a0,32
	GPIO_INTR->GPIO_IE |= gpio_bits;
10002da2:	00276713          	ori	a4,a4,2
10002da6:	c398                	sw	a4,0(a5)
	*(uint32_t*)(GPIO_INTR_BASE + int_type) |= gpio_bits;
10002da8:	400107b7          	lui	a5,0x40010
10002dac:	1a078793          	addi	a5,a5,416 # 400101a0 <__StackTop+0x2000c1a0>
10002db0:	4398                	lw	a4,0(a5)
10002db2:	00276713          	ori	a4,a4,2
10002db6:	c398                	sw	a4,0(a5)
	NVIC_SetPriority(GPIO_IRQn, IRQ_HIGH_PRIORITY);
10002db8:	838fe0ef          	jal	10000df0 <csi_vic_set_prio.constprop.0>
10002dbc:	e0801737          	lui	a4,0xe0801
10002dc0:	08174783          	lbu	a5,129(a4) # e0801081 <__StackTop+0xc07fd081>
    gpio_interrupt_config(IR_RECEIVER_PIN, GPIO_IT_FALLING);
    log_printf("IR Receiver Init\n");
10002dc4:	10007537          	lui	a0,0x10007
10002dc8:	8b850513          	addi	a0,a0,-1864 # 100068b8 <sens.7+0x368>
10002dcc:	0017e793          	ori	a5,a5,1
10002dd0:	08f700a3          	sb	a5,129(a4)
10002dd4:	c6ffe0ef          	jal	10001a42 <log_printf>
    flash_read(SETTINGS_ADDR, (uint8_t *)&magic, sizeof(magic));
10002dd8:	4611                	li	a2,4
10002dda:	008c                	addi	a1,sp,64
10002ddc:	1003c537          	lui	a0,0x1003c
    uint32_t magic = 0;
10002de0:	c082                	sw	zero,64(sp)
    flash_read(SETTINGS_ADDR, (uint8_t *)&magic, sizeof(magic));
10002de2:	0fffe097          	auipc	ra,0xfffe
10002de6:	062080e7          	jalr	98(ra) # 20000e44 <flash_read>
    if (magic == SETTINGS_MAGIC) {
10002dea:	4706                	lw	a4,64(sp)
10002dec:	a5a5a7b7          	lui	a5,0xa5a5a
10002df0:	5a578793          	addi	a5,a5,1445 # a5a5a5a5 <__StackTop+0x85a565a5>
10002df4:	68f71163          	bne	a4,a5,10003476 <main+0x9be>
        flash_read(SETTINGS_ADDR + sizeof(magic), (uint8_t *)&cfg, sizeof(cfg));
10002df8:	47b2                	lw	a5,12(sp)
10002dfa:	1003c537          	lui	a0,0x1003c
10002dfe:	4651                	li	a2,20
10002e00:	01078593          	addi	a1,a5,16
10002e04:	0511                	addi	a0,a0,4 # 1003c004 <__etext+0x3540c>
10002e06:	0fffe097          	auipc	ra,0xfffe
10002e0a:	03e080e7          	jalr	62(ra) # 20000e44 <flash_read>
        saved = cfg;
10002e0e:	200027b7          	lui	a5,0x20002
10002e12:	ce478593          	addi	a1,a5,-796 # 20001ce4 <cfg>
10002e16:	47b2                	lw	a5,12(sp)
10002e18:	4651                	li	a2,20
10002e1a:	40878513          	addi	a0,a5,1032
10002e1e:	1c2030ef          	jal	10005fe0 <memcpy>
        saved_valid = 1;
10002e22:	4732                	lw	a4,12(sp)
10002e24:	4785                	li	a5,1
10002e26:	40f70223          	sb	a5,1028(a4)
    if (!(cfg.flags & FL_MARK))         /* V1.2 원본 */
10002e2a:	01170783          	lb	a5,17(a4)
10002e2e:	0007c663          	bltz	a5,10002e3a <main+0x382>
        cfg.flags = FL_MARK | (FADE_DEFAULT_ON ? FL_FADE : 0U);
10002e32:	fc000793          	li	a5,-64
10002e36:	00f708a3          	sb	a5,17(a4)
    if (cfg.on_pct & 0x80U)             /* patched 의 ±5 % 저장 형식 (bit7 = 절대 %) */
10002e3a:	47b2                	lw	a5,12(sp)
10002e3c:	0127c783          	lbu	a5,18(a5)
10002e40:	01879713          	slli	a4,a5,0x18
10002e44:	8761                	srai	a4,a4,0x18
10002e46:	00075763          	bgez	a4,10002e54 <main+0x39c>
        cfg.on_pct &= 0x7FU;
10002e4a:	4732                	lw	a4,12(sp)
10002e4c:	07f7f793          	andi	a5,a5,127
10002e50:	00f70923          	sb	a5,18(a4)
    if (cfg.on_pct > 100U || cfg.on_pct == 0U) cfg.on_pct = ON_FIRST_BOOT_PCT;
10002e54:	17fd                	addi	a5,a5,-1
10002e56:	0ff7f793          	zext.b	a5,a5
10002e5a:	06300713          	li	a4,99
10002e5e:	00f77763          	bgeu	a4,a5,10002e6c <main+0x3b4>
10002e62:	4732                	lw	a4,12(sp)
10002e64:	06400793          	li	a5,100
10002e68:	00f70923          	sb	a5,18(a4)
    if (cfg.standby_pct > 100U) cfg.standby_pct = FACTORY_STANDBY_PCT;
10002e6c:	47b2                	lw	a5,12(sp)
10002e6e:	0137c703          	lbu	a4,19(a5)
10002e72:	06400793          	li	a5,100
10002e76:	00e7f663          	bgeu	a5,a4,10002e82 <main+0x3ca>
10002e7a:	4732                	lw	a4,12(sp)
10002e7c:	47d1                	li	a5,20
10002e7e:	00f709a3          	sb	a5,19(a4)
    if (cfg.manual_pct > 100U)  cfg.manual_pct = 100U;
10002e82:	47b2                	lw	a5,12(sp)
10002e84:	0237c703          	lbu	a4,35(a5)
10002e88:	06400793          	li	a5,100
10002e8c:	00e7f563          	bgeu	a5,a4,10002e96 <main+0x3de>
10002e90:	4732                	lw	a4,12(sp)
10002e92:	02f701a3          	sb	a5,35(a4)
    if (cfg.mode > MODE_OFF)    cfg.mode = MODE_SENSOR;
10002e96:	47b2                	lw	a5,12(sp)
10002e98:	0107c703          	lbu	a4,16(a5)
10002e9c:	4789                	li	a5,2
10002e9e:	00e7f663          	bgeu	a5,a4,10002eaa <main+0x3f2>
10002ea2:	4732                	lw	a4,12(sp)
10002ea4:	4785                	li	a5,1
10002ea6:	00f70823          	sb	a5,16(a4)
    if (cfg.sens == 0U || cfg.sens > 1000000U) cfg.sens = SENS_FACTORY;
10002eaa:	47b2                	lw	a5,12(sp)
10002eac:	4bd8                	lw	a4,20(a5)
10002eae:	000f47b7          	lui	a5,0xf4
10002eb2:	23f78793          	addi	a5,a5,575 # f423f <__ROM_SIZE+0xb423f>
10002eb6:	177d                	addi	a4,a4,-1
10002eb8:	00e7f763          	bgeu	a5,a4,10002ec6 <main+0x40e>
10002ebc:	4732                	lw	a4,12(sp)
10002ebe:	67a5                	lui	a5,0x9
10002ec0:	8b878793          	addi	a5,a5,-1864 # 88b8 <group.c.b4e4c2f4+0xfa>
10002ec4:	cb5c                	sw	a5,20(a4)
    if (cfg.hold_ms < 1000U || cfg.hold_ms > 3600000U) cfg.hold_ms = FACTORY_HOLD_S * 1000U;
10002ec6:	47b2                	lw	a5,12(sp)
10002ec8:	4f98                	lw	a4,24(a5)
10002eca:	0036f7b7          	lui	a5,0x36f
10002ece:	a9878793          	addi	a5,a5,-1384 # 36ea98 <__ROM_SIZE+0x32ea98>
10002ed2:	c1870713          	addi	a4,a4,-1000
10002ed6:	00e7f763          	bgeu	a5,a4,10002ee4 <main+0x42c>
10002eda:	4732                	lw	a4,12(sp)
10002edc:	6791                	lui	a5,0x4
10002ede:	a9878793          	addi	a5,a5,-1384 # 3a98 <__STACK_SIZE+0x3698>
10002ee2:	cf1c                	sw	a5,24(a4)
    flash_read(STORE_ADDR, (uint8_t *)&store, sizeof(store));
10002ee4:	47b2                	lw	a5,12(sp)
10002ee6:	02000613          	li	a2,32
10002eea:	1003d537          	lui	a0,0x1003d
10002eee:	3e478493          	addi	s1,a5,996
10002ef2:	85a6                	mv	a1,s1
10002ef4:	0fffe097          	auipc	ra,0xfffe
10002ef8:	f50080e7          	jalr	-176(ra) # 20000e44 <flash_read>
    have_key = (uint8_t)(store.magic == STORE_MAGIC && store.check == store_sum(&store));
10002efc:	47b2                	lw	a5,12(sp)
10002efe:	3e47a703          	lw	a4,996(a5)
10002f02:	314557b7          	lui	a5,0x31455
10002f06:	c4278793          	addi	a5,a5,-958 # 31454c42 <__StackTop+0x11450c42>
10002f0a:	58f71d63          	bne	a4,a5,100034a4 <main+0x9ec>
10002f0e:	47b2                	lw	a5,12(sp)
    for (uint32_t i = 0; i < sizeof(*s) - sizeof(s->check); i++) sum = sum * 31U + p[i];
10002f10:	4701                	li	a4,0
10002f12:	457d                	li	a0,31
    have_key = (uint8_t)(store.magic == STORE_MAGIC && store.check == store_sum(&store));
10002f14:	4007a683          	lw	a3,1024(a5)
    uint32_t sum = 0x5A5A5A5AU;
10002f18:	5a5a67b7          	lui	a5,0x5a5a6
10002f1c:	a5a78793          	addi	a5,a5,-1446 # 5a5a5a5a <__StackTop+0x3a5a1a5a>
    for (uint32_t i = 0; i < sizeof(*s) - sizeof(s->check); i++) sum = sum * 31U + p[i];
10002f20:	4671                	li	a2,28
10002f22:	02a787b3          	mul	a5,a5,a0
10002f26:	00e485b3          	add	a1,s1,a4
10002f2a:	0005c583          	lbu	a1,0(a1) # 1003f000 <__etext+0x38408>
10002f2e:	0705                	addi	a4,a4,1
10002f30:	97ae                	add	a5,a5,a1
10002f32:	fec718e3          	bne	a4,a2,10002f22 <main+0x46a>
    have_key = (uint8_t)(store.magic == STORE_MAGIC && store.check == store_sum(&store));
10002f36:	56f69763          	bne	a3,a5,100034a4 <main+0x9ec>
10002f3a:	47b2                	lw	a5,12(sp)
10002f3c:	4585                	li	a1,1
10002f3e:	4ab787a3          	sb	a1,1199(a5)
    applied_seq = store.auth_seq;
10002f42:	47b2                	lw	a5,12(sp)
    log_printf("BLE key:%d site:%x seq:%x\n", have_key, store.site, store.auth_seq);
10002f44:	10007537          	lui	a0,0x10007
10002f48:	8cc50513          	addi	a0,a0,-1844 # 100068cc <sens.7+0x37c>
    applied_seq = store.auth_seq;
10002f4c:	3fc7a683          	lw	a3,1020(a5)
    log_printf("BLE key:%d site:%x seq:%x\n", have_key, store.site, store.auth_seq);
10002f50:	3f87a603          	lw	a2,1016(a5)
    applied_seq = store.auth_seq;
10002f54:	4ad7aa23          	sw	a3,1204(a5)
    log_printf("BLE key:%d site:%x seq:%x\n", have_key, store.site, store.auth_seq);
10002f58:	aebfe0ef          	jal	10001a42 <log_printf>
	pwm_init_struct.timer_loadcount = pwm_cfg->pwm_Cycle_CNT - pwm_cfg->pwm_Init_Duty_CNT -2;
10002f5c:	6785                	lui	a5,0x1
10002f5e:	bb678793          	addi	a5,a5,-1098 # bb6 <__STACK_SIZE+0x7b6>
10002f62:	c2be                	sw	a5,68(sp)
	pwm_init_struct.timer_pwm_en = TIMER_PWM_ENABLE;
10002f64:	47a1                	li	a5,8
10002f66:	04f11023          	sh	a5,64(sp)
	timer_disable(pwm_cfg->pwm_CH);
10002f6a:	4511                	li	a0,4
	pwm_init_struct.timer_mode = TIMER_MODE_USER_DEFINED;
10002f6c:	4789                	li	a5,2
10002f6e:	04f10123          	sb	a5,66(sp)
	pwm_init_struct.timer_clk_divide = TIMER_CLK_DIVIDE_2;
10002f72:	c682                	sw	zero,76(sp)
	pwm_init_struct.timer_clk = TIMER_CLK_SEL_XTAL24M;
10002f74:	04011423          	sh	zero,72(sp)
	timer_disable(pwm_cfg->pwm_CH);
10002f78:	f5cfd0ef          	jal	100006d4 <timer_disable>
	timer_param_init(pwm_cfg->pwm_CH,&pwm_init_struct);
10002f7c:	008c                	addi	a1,sp,64
10002f7e:	4511                	li	a0,4
10002f80:	f6afd0ef          	jal	100006ea <timer_param_init>
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10002f84:	400107b7          	lui	a5,0x40010
10002f88:	02600713          	li	a4,38
10002f8c:	20e78223          	sb	a4,516(a5) # 40010204 <__StackTop+0x2000c204>
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  |= (TIMER_INTR_DISABLE);
10002f90:	410087b7          	lui	a5,0x41008
10002f94:	4fb8                	lw	a4,88(a5)
10002f96:	00476713          	ori	a4,a4,4
10002f9a:	cfb8                	sw	a4,88(a5)
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  |= ENABLE ;
10002f9c:	4fb8                	lw	a4,88(a5)
10002f9e:	00176713          	ori	a4,a4,1
10002fa2:	cfb8                	sw	a4,88(a5)
	for(int i=0;i<300;i++)asm("nop");
10002fa4:	4781                	li	a5,0
10002fa6:	12c00713          	li	a4,300
10002faa:	0001                	nop
10002fac:	0785                	addi	a5,a5,1 # 41008001 <__StackTop+0x21004001>
10002fae:	fee79ee3          	bne	a5,a4,10002faa <main+0x4f2>
	uint32_t tmpreg = *(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_cfg->pwm_CH)* 0x14);
10002fb2:	41008737          	lui	a4,0x41008
10002fb6:	4f3c                	lw	a5,88(a4)
    log_printf("dev_light_init\n");
10002fb8:	10007537          	lui	a0,0x10007
10002fbc:	8e850513          	addi	a0,a0,-1816 # 100068e8 <sens.7+0x398>
	tmpreg |= TIMER_PWM0N100_ENABLE;
10002fc0:	0107e793          	ori	a5,a5,16
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_cfg->pwm_CH)* 0x14) = tmpreg;
10002fc4:	cf3c                	sw	a5,88(a4)
10002fc6:	a7dfe0ef          	jal	10001a42 <log_printf>
/* ═════════════════════════════════ 초기화 / 주기 처리 ═════════════════════════════════ */
void lamp_init(void)
{
    dev_light_init();
#if LED_ENABLE
    gpio_set_output(1UL << LED_GPIO, LED_ACTIVE_LOW ? GPIO_HIGH : GPIO_LOW);   /* 꺼짐으로 시작 */
10002fca:	4585                	li	a1,1
10002fcc:	08000513          	li	a0,128
10002fd0:	eaefd0ef          	jal	1000067e <gpio_set_output>
#endif
    state = LAMP_SEQ;
10002fd4:	4732                	lw	a4,12(sp)
10002fd6:	4791                	li	a5,4
static uint32_t lit_duty(uint8_t pct) { return pct ? (uint32_t)pct * (LIGHT_FULL / 100U) - 1U : 0U; }
10002fd8:	4481                	li	s1,0
    state = LAMP_SEQ;
10002fda:	c31c                	sw	a5,0(a4)
    boot_done = 0;
10002fdc:	00070623          	sb	zero,12(a4) # 4100800c <__StackTop+0x2100400c>
    hal_clock_time_run();
10002fe0:	a21fd0ef          	jal	10000a00 <hal_clock_time_run>
}

void lamp_boot_fade_in(uint32_t ms)
{
    uint32_t from = LIGHT_FULL * 10 / 100, to = lit_duty(cfg.on_pct);
10002fe4:	47b2                	lw	a5,12(sp)
10002fe6:	0127c783          	lbu	a5,18(a5)
static uint32_t lit_duty(uint8_t pct) { return pct ? (uint32_t)pct * (LIGHT_FULL / 100U) - 1U : 0U; }
10002fea:	c791                	beqz	a5,10002ff6 <main+0x53e>
10002fec:	4779                	li	a4,30
10002fee:	02e787b3          	mul	a5,a5,a4
10002ff2:	fff78493          	addi	s1,a5,-1
10002ff6:	12c00693          	li	a3,300
10002ffa:	ed448593          	addi	a1,s1,-300
10002ffe:	8e85                	sub	a3,a3,s1
10003000:	4781                	li	a5,0
10003002:	4601                	li	a2,0
    uint32_t steps = ms / 10U;
    for (uint32_t i = 0; i <= steps; i++) {
10003004:	4701                	li	a4,0
        uint32_t d = (to >= from) ? from + (to - from) * i / steps : from - (from - to) * i / steps;
10003006:	12b00313          	li	t1,299
1000300a:	06400513          	li	a0,100
1000300e:	4a937663          	bgeu	t1,s1,100034ba <main+0xa02>
10003012:	02a65533          	divu	a0,a2,a0
10003016:	12c50513          	addi	a0,a0,300
1000301a:	d232                	sw	a2,36(sp)
1000301c:	d02e                	sw	a1,32(sp)
1000301e:	ce3e                	sw	a5,28(sp)
10003020:	ca36                	sw	a3,20(sp)
10003022:	c83a                	sw	a4,16(sp)
        duty_now(d);
10003024:	803fd0ef          	jal	10000826 <duty_now>
        DELAY_MS(10);
10003028:	4529                	li	a0,10
1000302a:	db8fd0ef          	jal	100005e2 <clkcal_delayms>
    for (uint32_t i = 0; i <= steps; i++) {
1000302e:	4742                	lw	a4,16(sp)
10003030:	5582                	lw	a1,32(sp)
10003032:	5612                	lw	a2,36(sp)
10003034:	46d2                	lw	a3,20(sp)
10003036:	47f2                	lw	a5,28(sp)
10003038:	0705                	addi	a4,a4,1
1000303a:	06500513          	li	a0,101
1000303e:	962e                	add	a2,a2,a1
10003040:	97b6                	add	a5,a5,a3
10003042:	fca712e3          	bne	a4,a0,10003006 <main+0x54e>
    gpadc_channel_Init(RADAR_ADC_CHANNEL);
10003046:	4505                	li	a0,1
10003048:	ca3a                	sw	a4,20(sp)
1000304a:	874fe0ef          	jal	100010be <gpadc_channel_Init>
    seed = gpadc_get_sample(RADAR_ADC_CHANNEL);     /* 설정 전 IF 전압 = AT10 주파수 난수 */
1000304e:	4505                	li	a0,1
10003050:	a2dfd0ef          	jal	10000a7c <gpadc_get_sample>
10003054:	84aa                	mv	s1,a0
    DELAY_MS(10);
10003056:	4529                	li	a0,10
10003058:	d8afd0ef          	jal	100005e2 <clkcal_delayms>
    at10_chip_init(seed, cfg.sens);
1000305c:	47b2                	lw	a5,12(sp)
1000305e:	4bdc                	lw	a5,20(a5)
10003060:	c83e                	sw	a5,16(sp)

void at10_chip_init(uint16_t seed, uint32_t sens)
{
    uint32_t f;

    at10_soft_reset();
10003062:	38a5                	jal	100028da <at10_soft_reset>
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10003064:	03f00593          	li	a1,63
10003068:	03700513          	li	a0,55
1000306c:	f72ff0ef          	jal	100027de <dev_sim_i2c_write_reg.isra.0>
10003070:	45d1                	li	a1,20
10003072:	05500513          	li	a0,85
10003076:	f68ff0ef          	jal	100027de <dev_sim_i2c_write_reg.isra.0>
1000307a:	4752                	lw	a4,20(sp)
1000307c:	06100513          	li	a0,97
10003080:	85ba                	mv	a1,a4
10003082:	f5cff0ef          	jal	100027de <dev_sim_i2c_write_reg.isra.0>
10003086:	05500593          	li	a1,85
1000308a:	06800513          	li	a0,104
1000308e:	f50ff0ef          	jal	100027de <dev_sim_i2c_write_reg.isra.0>
10003092:	03300593          	li	a1,51
10003096:	06000513          	li	a0,96
1000309a:	f44ff0ef          	jal	100027de <dev_sim_i2c_write_reg.isra.0>
1000309e:	0bd00593          	li	a1,189
100030a2:	06900513          	li	a0,105
100030a6:	f38ff0ef          	jal	100027de <dev_sim_i2c_write_reg.isra.0>
100030aa:	0d300593          	li	a1,211
100030ae:	06c00513          	li	a0,108
100030b2:	f2cff0ef          	jal	100027de <dev_sim_i2c_write_reg.isra.0>
100030b6:	0ff00593          	li	a1,255
100030ba:	06d00513          	li	a0,109
100030be:	f20ff0ef          	jal	100027de <dev_sim_i2c_write_reg.isra.0>
100030c2:	0a000593          	li	a1,160
100030c6:	06e00513          	li	a0,110
100030ca:	f14ff0ef          	jal	100027de <dev_sim_i2c_write_reg.isra.0>
100030ce:	02a00593          	li	a1,42
100030d2:	06700513          	li	a0,103
100030d6:	f08ff0ef          	jal	100027de <dev_sim_i2c_write_reg.isra.0>
100030da:	45a1                	li	a1,8
100030dc:	06300513          	li	a0,99
100030e0:	efeff0ef          	jal	100027de <dev_sim_i2c_write_reg.isra.0>
100030e4:	04700593          	li	a1,71
100030e8:	06400513          	li	a0,100
100030ec:	ef2ff0ef          	jal	100027de <dev_sim_i2c_write_reg.isra.0>
100030f0:	09800593          	li	a1,152
100030f4:	06200513          	li	a0,98
100030f8:	ee6ff0ef          	jal	100027de <dev_sim_i2c_write_reg.isra.0>
    wr(0x6E, 0xA0);             /* burst */
    wr(0x67, 0x2A);             /* VCO 레지스터 제어 */
    wr(0x63, 0x08);
    wr(0x64, 0x47);
    wr(0x62, 0x98);
    DELAY_MS(10);
100030fc:	4529                	li	a0,10
100030fe:	ce4fd0ef          	jal	100005e2 <clkcal_delayms>
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10003102:	458d                	li	a1,3
10003104:	4521                	li	a0,8
10003106:	ed8ff0ef          	jal	100027de <dev_sim_i2c_write_reg.isra.0>
1000310a:	45f5                	li	a1,29
1000310c:	4525                	li	a0,9
1000310e:	ed0ff0ef          	jal	100027de <dev_sim_i2c_write_reg.isra.0>

    wr(0x08, 0x03);
    wr(0x09, 0x1D);
    at10_soft_reset();
10003112:	fc8ff0ef          	jal	100028da <at10_soft_reset>
    DELAY_MS(100);
10003116:	06400513          	li	a0,100
1000311a:	cc8fd0ef          	jal	100005e2 <clkcal_delayms>

    /* 기기마다 다른 중심 주파수 */
    f = seed;
    if (f < VCO_START) f = (f * 3) & 0xFF;
1000311e:	04600793          	li	a5,70
    f = seed;
10003122:	8526                	mv	a0,s1
    if (f < VCO_START) f = (f * 3) & 0xFF;
10003124:	0097e563          	bltu	a5,s1,1000312e <main+0x676>
10003128:	478d                	li	a5,3
1000312a:	02f48533          	mul	a0,s1,a5
    f = f % (VCO_END - VCO_START + 1) + VCO_START;
1000312e:	05100793          	li	a5,81
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10003132:	02800593          	li	a1,40
    f = f % (VCO_END - VCO_START + 1) + VCO_START;
10003136:	02f57533          	remu	a0,a0,a5
1000313a:	04750493          	addi	s1,a0,71
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
1000313e:	06700513          	li	a0,103
10003142:	e9cff0ef          	jal	100027de <dev_sim_i2c_write_reg.isra.0>
    wr(0x67, 0x28);
    wr(0x63, (uint8_t)(((f >> 3) & 0x07) | ((f << 3) & 0x38) | 0x40));
10003146:	0034d593          	srli	a1,s1,0x3
1000314a:	00349713          	slli	a4,s1,0x3
1000314e:	03877713          	andi	a4,a4,56
10003152:	899d                	andi	a1,a1,7
10003154:	8dd9                	or	a1,a1,a4
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10003156:	0405e593          	ori	a1,a1,64
1000315a:	06300513          	li	a0,99
1000315e:	e80ff0ef          	jal	100027de <dev_sim_i2c_write_reg.isra.0>
    wr(0x64, (uint8_t)((f >> 6) | 0x9C));
10003162:	0064d593          	srli	a1,s1,0x6
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10003166:	09c5e593          	ori	a1,a1,156
1000316a:	06400513          	li	a0,100
1000316e:	e70ff0ef          	jal	100027de <dev_sim_i2c_write_reg.isra.0>
10003172:	4581                	li	a1,0
10003174:	4521                	li	a0,8
10003176:	e68ff0ef          	jal	100027de <dev_sim_i2c_write_reg.isra.0>
1000317a:	4591                	li	a1,4
1000317c:	4525                	li	a0,9
1000317e:	2a840493          	addi	s1,s0,680
10003182:	e5cff0ef          	jal	100027de <dev_sim_i2c_write_reg.isra.0>
    uint32_t fail = 0;
10003186:	4401                	li	s0,0
 * @warning Must be called before counter underflow to prevent reset
 */
void wdt_feed(uint16_t ms)
{
    wdt_period = (32000 - ms) / 125;
    SYS_CTRL->WDT_SET = wdt_period;  ///< Write to WDT_SET register:
10003188:	400006b7          	lui	a3,0x40000
1000318c:	5621                	li	a2,-24
1000318e:	10c68023          	sb	a2,256(a3) # 40000100 <__StackTop+0x1fffc100>
        if (!wr_verify(k[i][0], k[i][1])) fail++;
10003192:	0014c583          	lbu	a1,1(s1)
10003196:	0004c503          	lbu	a0,0(s1)
    for (uint32_t i = 0; i < sizeof(k) / sizeof(k[0]); i++) {
1000319a:	0489                	addi	s1,s1,2
        if (!wr_verify(k[i][0], k[i][1])) fail++;
1000319c:	eacff0ef          	jal	10002848 <wr_verify>
    for (uint32_t i = 0; i < sizeof(k) / sizeof(k[0]); i++) {
100031a0:	100067b7          	lui	a5,0x10006
        if (!wr_verify(k[i][0], k[i][1])) fail++;
100031a4:	00153513          	seqz	a0,a0
    for (uint32_t i = 0; i < sizeof(k) / sizeof(k[0]); i++) {
100031a8:	40678793          	addi	a5,a5,1030 # 10006406 <k.0+0x12>
        if (!wr_verify(k[i][0], k[i][1])) fail++;
100031ac:	942a                	add	s0,s0,a0
    for (uint32_t i = 0; i < sizeof(k) / sizeof(k[0]); i++) {
100031ae:	fc979de3          	bne	a5,s1,10003188 <main+0x6d0>
    if (at10_set_threshold(sens)) fail++;
100031b2:	4542                	lw	a0,16(sp)
100031b4:	ed6ff0ef          	jal	1000288a <at10_set_threshold>
100031b8:	00a03533          	snez	a0,a0
100031bc:	942a                	add	s0,s0,a0
    if (fail) log_printf("AT10 init fail:%d\n", fail);
100031be:	c801                	beqz	s0,100031ce <main+0x716>
100031c0:	10007537          	lui	a0,0x10007
100031c4:	85a2                	mv	a1,s0
100031c6:	8f850513          	addi	a0,a0,-1800 # 100068f8 <sens.7+0x3a8>
100031ca:	879fe0ef          	jal	10001a42 <log_printf>
    wr(0x08, 0x00);
    wr(0x09, 0x04);

    output_config(sens);
    at10_soft_reset();
100031ce:	f0cff0ef          	jal	100028da <at10_soft_reset>
    floor_hold = 4;
100031d2:	4762                	lw	a4,24(sp)
100031d4:	4791                	li	a5,4
    for (uint32_t n = 0; n < WINDOW_NUM; ) {
100031d6:	4481                	li	s1,0
    floor_hold = 4;
100031d8:	c31c                	sw	a5,0(a4)
    uint32_t sum = 0;
100031da:	4401                	li	s0,0
    for (uint32_t n = 0; n < WINDOW_NUM; ) {
100031dc:	08000793          	li	a5,128
100031e0:	2ef49463          	bne	s1,a5,100034c8 <main+0xa10>
    baseline = sum >> 7;
100031e4:	4732                	lw	a4,12(sp)
100031e6:	00745793          	srli	a5,s0,0x7
	NVIC_SetPriority(timer_irq, IRQ_HIGH_PRIORITY);
100031ea:	02900513          	li	a0,41
100031ee:	50070493          	addi	s1,a4,1280
100031f2:	ccfc                	sw	a5,92(s1)
    sum_y = sum;                                    /* V1.2 와 같게 첫 창 합에 남겨 둠 */
100031f4:	d0a0                	sw	s0,96(s1)
100031f6:	bfbfd0ef          	jal	10000df0 <csi_vic_set_prio.constprop.0>
100031fa:	e0801737          	lui	a4,0xe0801
100031fe:	0a574783          	lbu	a5,165(a4) # e08010a5 <__StackTop+0xc07fd0a5>
	timer_disable(timer_x);
10003202:	4505                	li	a0,1
    running = 1;
10003204:	4405                	li	s0,1
10003206:	0017e793          	ori	a5,a5,1
1000320a:	0af702a3          	sb	a5,165(a4)
	timer_init_struct.timer_mode = TIMER_MODE_USER_DEFINED;  //Timer mode
1000320e:	4789                	li	a5,2
10003210:	04f10123          	sb	a5,66(sp)
	timer_struct->timer_loadcount = period_cnt;
10003214:	6799                	lui	a5,0x6
10003216:	dc078793          	addi	a5,a5,-576 # 5dc0 <__RAM_SIZE+0x1dc0>
1000321a:	c2be                	sw	a5,68(sp)
	timer_struct->timer_clk_divide = TIMER_CLK_DIVIDE_2;
1000321c:	c682                	sw	zero,76(sp)
	timer_struct->timer_pwm_en = TIMER_PWM_DISABLE;
1000321e:	04011023          	sh	zero,64(sp)
	timer_struct->timer_clk = TIMER_CLK_SEL_XTAL24M;
10003222:	04011423          	sh	zero,72(sp)
	timer_disable(timer_x);
10003226:	caefd0ef          	jal	100006d4 <timer_disable>
	timer_param_init(timer_x,&timer_init_struct);
1000322a:	008c                	addi	a1,sp,64
1000322c:	4505                	li	a0,1
1000322e:	cbcfd0ef          	jal	100006ea <timer_param_init>
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  &= ~(TIMER_INTR_DISABLE);
10003232:	410087b7          	lui	a5,0x41008
10003236:	4fd8                	lw	a4,28(a5)
    log_printf("dev_radar_init\n");
10003238:	10007537          	lui	a0,0x10007
1000323c:	90c50513          	addi	a0,a0,-1780 # 1000690c <sens.7+0x3bc>
10003240:	9b6d                	andi	a4,a4,-5
10003242:	cfd8                	sw	a4,28(a5)
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  |= ENABLE ;
10003244:	4fd8                	lw	a4,28(a5)
10003246:	00176713          	ori	a4,a4,1
1000324a:	cfd8                	sw	a4,28(a5)
    running = 1;
1000324c:	47b2                	lw	a5,12(sp)
1000324e:	56878223          	sb	s0,1380(a5) # 41008564 <__StackTop+0x21004564>
    log_printf("dev_radar_init\n");
10003252:	ff0fe0ef          	jal	10001a42 <log_printf>
    hal_clock_time_run();
10003256:	faafd0ef          	jal	10000a00 <hal_clock_time_run>
#endif
}

void detect_init(void)
{
    settling = (DETECT_BOOT_SETTLE_MS > 0);
1000325a:	47b2                	lw	a5,12(sp)
    settle_t = NOW();
#if USE_AT10
    gpio_set_input(1UL << AT10_OUT_GPIO, GPIO_MODE_IN_PULL_UP);
1000325c:	00040537          	lui	a0,0x40
    settling = (DETECT_BOOT_SETTLE_MS > 0);
10003260:	560782a3          	sb	zero,1381(a5)
    gpio_set_input(1UL << AT10_OUT_GPIO, GPIO_MODE_IN_PULL_UP);
10003264:	bc7fd0ef          	jal	10000e2a <gpio_set_input.constprop.0>
    sens_applied = cfg.sens;            /* dev_radar_init 이 이미 씀 */
10003268:	47b2                	lw	a5,12(sp)
    ignore = 1;
    ignore_t = NOW();
#endif
#if (DIAG_LOG)
    diag_t = NOW();
    log_printf("detect source:%d auto_fallback:%d\n", DETECT_SOURCE, AT10_AUTO_FALLBACK);
1000326a:	10007537          	lui	a0,0x10007
1000326e:	4601                	li	a2,0
    sens_applied = cfg.sens;            /* dev_radar_init 이 이미 씀 */
10003270:	4bdc                	lw	a5,20(a5)
    log_printf("detect source:%d auto_fallback:%d\n", DETECT_SOURCE, AT10_AUTO_FALLBACK);
10003272:	4591                	li	a1,4
10003274:	91c50513          	addi	a0,a0,-1764 # 1000691c <sens.7+0x3cc>
    sens_applied = cfg.sens;            /* dev_radar_init 이 이미 씀 */
10003278:	d4bc                	sw	a5,104(s1)
    ignore = 1;
1000327a:	47b2                	lw	a5,12(sp)
1000327c:	56878623          	sb	s0,1388(a5)
10003280:	479c                	lw	a5,8(a5)
    ignore_t = NOW();
10003282:	d8bc                	sw	a5,112(s1)
    diag_t = NOW();
10003284:	d8fc                	sw	a5,116(s1)
    wdt_feed(WDT_TIME_MS);
}

void dev_wdt_init(void)
{
	WDT_DIS();
10003286:	400004b7          	lui	s1,0x40000
    log_printf("detect source:%d auto_fallback:%d\n", DETECT_SOURCE, AT10_AUTO_FALLBACK);
1000328a:	fb8fe0ef          	jal	10001a42 <log_printf>
1000328e:	1004a223          	sw	zero,260(s1) # 40000104 <__StackTop+0x1fffc104>
void wdt_enble(FunctionalState state)
{
    if(state == ENABLE) {
        SYS_CTRL->WDT_CFG |= SYS_CTRL_WDT_CFG_WDT_EN_Msk;  ///< Enable WDT operation
    } else {
        SYS_CTRL->WDT_CFG &= ~SYS_CTRL_WDT_CFG_WDT_EN_Msk; ///< Stop WDT (safe mode)
10003292:	1044c783          	lbu	a5,260(s1)
    SYS_CTRL->WDT_SET = wdt_period;  ///< Write to WDT_SET register:
10003296:	5721                	li	a4,-24
		.mode = WDT_RESET_MODE,	//mode: WDT_INT_MODE 인터럽트 모드로 설정
		.period_ms = WDT_TIME_MS		//period_ms: 타임아웃 2000 ms
	};
    // 전달한 설정 파라미터로 워치독 초기화
    wdt_init(&cfg);
	log_printf("dev_wdt_init\n");
10003298:	10007537          	lui	a0,0x10007
        SYS_CTRL->WDT_CFG &= ~SYS_CTRL_WDT_CFG_WDT_EN_Msk; ///< Stop WDT (safe mode)
1000329c:	0fe7f793          	andi	a5,a5,254
100032a0:	10f48223          	sb	a5,260(s1)
    SYS_CTRL->WDT_SET = wdt_period;  ///< Write to WDT_SET register:
100032a4:	10e48023          	sb	a4,256(s1)
 * - ISR must feed WDT to prevent eventual reset
 */
void wdt_set_mode(ENUM_WDT_MODE mode)
{
    if(mode == WDT_RESET_MODE) {
        SYS_CTRL->WDT_CFG &= ~SYS_CTRL_WDT_CFG_WDT_INT_EN_Msk;  ///< Direct reset on timeout
100032a8:	1044c783          	lbu	a5,260(s1)
100032ac:	94050513          	addi	a0,a0,-1728 # 10006940 <sens.7+0x3f0>
100032b0:	0fd7f793          	andi	a5,a5,253
100032b4:	10f48223          	sb	a5,260(s1)
        SYS_CTRL->WDT_CFG |= SYS_CTRL_WDT_CFG_WDT_EN_Msk;  ///< Enable WDT operation
100032b8:	1044c783          	lbu	a5,260(s1)
100032bc:	8fc1                	or	a5,a5,s0
100032be:	10f48223          	sb	a5,260(s1)
100032c2:	f80fe0ef          	jal	10001a42 <log_printf>
    SYS_CTRL->WDT_SET = wdt_period;  ///< Write to WDT_SET register:
100032c6:	5721                	li	a4,-24
100032c8:	10e48023          	sb	a4,256(s1)
    lamp_seq_start(SEQ_BOOT, 1);    /* → 30 % → 점등 → 소등 → 대기 */
100032cc:	85a2                	mv	a1,s0
100032ce:	8522                	mv	a0,s0
100032d0:	c4bfd0ef          	jal	10000f1a <lamp_seq_start>
    app_init();
#if (DIAG_LOG)
    log_printf("group:%d sens:%d standby:%d on:%d hold_ms:%d\n",
100032d4:	47b2                	lw	a5,12(sp)
100032d6:	4732                	lw	a4,12(sp)
100032d8:	46b2                	lw	a3,12(sp)
100032da:	4632                	lw	a2,12(sp)
100032dc:	45b2                	lw	a1,12(sp)
100032de:	4f9c                	lw	a5,24(a5)
100032e0:	01274703          	lbu	a4,18(a4)
100032e4:	0136c683          	lbu	a3,19(a3)
100032e8:	4a50                	lw	a2,20(a2)
100032ea:	0225c583          	lbu	a1,34(a1)
100032ee:	10007537          	lui	a0,0x10007
100032f2:	95050513          	addi	a0,a0,-1712 # 10006950 <sens.7+0x400>
100032f6:	f4cfe0ef          	jal	10001a42 <log_printf>
               cfg.group, cfg.sens, cfg.standby_pct, cfg.on_pct, cfg.hold_ms);
#endif

    uint8_t id = 0;
    dev_sim_i2c_read_reg(0x60, &id);
100032fa:	03b10593          	addi	a1,sp,59
100032fe:	06000513          	li	a0,96
    uint8_t id = 0;
10003302:	02010da3          	sb	zero,59(sp)
    dev_sim_i2c_read_reg(0x60, &id);
10003306:	bd4ff0ef          	jal	100026da <dev_sim_i2c_read_reg>
    log_printf("data1:%d\n", id);   /* 정상이면 51 */
1000330a:	03b14583          	lbu	a1,59(sp)
1000330e:	10007537          	lui	a0,0x10007
10003312:	98050513          	addi	a0,a0,-1664 # 10006980 <sens.7+0x430>
10003316:	f2cfe0ef          	jal	10001a42 <log_printf>

    while (1) {
        hal_clock_time_run();
1000331a:	ee6fd0ef          	jal	10000a00 <hal_clock_time_run>

void remote_task(void)
{
    ir_press_t ev;

    if (locked && ELAPSED(lock_t, MS2US(IR_LOCK_MS))) locked = 0;
1000331e:	47b2                	lw	a5,12(sp)
10003320:	5057c783          	lbu	a5,1285(a5)
10003324:	cf99                	beqz	a5,10003342 <main+0x88a>
10003326:	47b2                	lw	a5,12(sp)
10003328:	4798                	lw	a4,8(a5)
1000332a:	5087a783          	lw	a5,1288(a5)
1000332e:	8f1d                	sub	a4,a4,a5
10003330:	004c57b7          	lui	a5,0x4c5
10003334:	b3f78793          	addi	a5,a5,-1217 # 4c4b3f <__ROM_SIZE+0x484b3f>
10003338:	00e7f563          	bgeu	a5,a4,10003342 <main+0x88a>
1000333c:	47b2                	lw	a5,12(sp)
1000333e:	500782a3          	sb	zero,1285(a5)
    if (grp_win && ELAPSED(grp_win_t, MS2US(GROUP_WINDOW_MS))) grp_win = 0;
10003342:	47b2                	lw	a5,12(sp)
10003344:	0387c783          	lbu	a5,56(a5)
10003348:	cf99                	beqz	a5,10003366 <main+0x8ae>
1000334a:	47b2                	lw	a5,12(sp)
1000334c:	4798                	lw	a4,8(a5)
1000334e:	5187a783          	lw	a5,1304(a5)
10003352:	8f1d                	sub	a4,a4,a5
10003354:	004c57b7          	lui	a5,0x4c5
10003358:	b3f78793          	addi	a5,a5,-1217 # 4c4b3f <__ROM_SIZE+0x484b3f>
1000335c:	00e7f563          	bgeu	a5,a4,10003366 <main+0x8ae>
10003360:	47b2                	lw	a5,12(sp)
10003362:	02078c23          	sb	zero,56(a5)
    if (echo_valid && ELAPSED(echo_t, ECHO_US)) echo_valid = 0;
10003366:	47b2                	lw	a5,12(sp)
10003368:	04c7c783          	lbu	a5,76(a5)
1000336c:	cf99                	beqz	a5,1000338a <main+0x8d2>
1000336e:	47b2                	lw	a5,12(sp)
10003370:	4798                	lw	a4,8(a5)
10003372:	5147a783          	lw	a5,1300(a5)
10003376:	8f1d                	sub	a4,a4,a5
10003378:	000f47b7          	lui	a5,0xf4
1000337c:	23f78793          	addi	a5,a5,575 # f423f <__ROM_SIZE+0xb423f>
10003380:	00e7f563          	bgeu	a5,a4,1000338a <main+0x8d2>
10003384:	47b2                	lw	a5,12(sp)
10003386:	04078623          	sb	zero,76(a5)
}

uint8_t ir_take_press(ir_press_t *p)
{
    if (press_rd == press_wr) return 0;
1000338a:	47b2                	lw	a5,12(sp)

    while (ir_take_press(&ev)) {                        /* 새 누름 */
        if (pr.active && !pr.sent) dispatch(PRESS_SHORT);       /* 이전 키는 0.8 s 전에 뗀 것 */
1000338c:	4732                	lw	a4,12(sp)
1000338e:	33d7c683          	lbu	a3,829(a5)
10003392:	33c7c783          	lbu	a5,828(a5)
10003396:	03c74703          	lbu	a4,60(a4)
1000339a:	14f68463          	beq	a3,a5,100034e2 <main+0xa2a>
    *p = press_q[press_rd];
1000339e:	47b2                	lw	a5,12(sp)
100033a0:	46b2                	lw	a3,12(sp)
100033a2:	33d7c783          	lbu	a5,829(a5)
100033a6:	078e                	slli	a5,a5,0x3
100033a8:	97b6                	add	a5,a5,a3
100033aa:	3407a403          	lw	s0,832(a5)
100033ae:	3447a483          	lw	s1,836(a5)
    press_rd = (uint8_t)((press_rd + 1U) % PRESS_Q);
100033b2:	33d6c783          	lbu	a5,829(a3)
100033b6:	0785                	addi	a5,a5,1
100033b8:	8b8d                	andi	a5,a5,3
100033ba:	32f68ea3          	sb	a5,829(a3)
100033be:	cb01                	beqz	a4,100033ce <main+0x916>
100033c0:	47b2                	lw	a5,12(sp)
100033c2:	03d7c783          	lbu	a5,61(a5)
100033c6:	e781                	bnez	a5,100033ce <main+0x916>
100033c8:	4505                	li	a0,1
100033ca:	cedfe0ef          	jal	100020b6 <dispatch>
        pr.active = 0;
100033ce:	47b2                	lw	a5,12(sp)
100033d0:	02078e23          	sb	zero,60(a5)
        if (locked) continue;                           /* 0x1E 뒤 5 s 는 누름 전체를 무시 */
100033d4:	5057c783          	lbu	a5,1285(a5)
100033d8:	fbcd                	bnez	a5,1000338a <main+0x8d2>
        pr.active = 1;
        pr.sent = pr.long_sent = pr.long_ack_done = 0;
100033da:	4732                	lw	a4,12(sp)
        pr.active = 1;
100033dc:	46b2                	lw	a3,12(sp)
        pr.held = 1;
        pr.code = ev.code;
        pr.key = (uint8_t)(ev.code >> 16);
100033de:	01045513          	srli	a0,s0,0x10
100033e2:	0ff57513          	zext.b	a0,a0
        pr.sent = pr.long_sent = pr.long_ack_done = 0;
100033e6:	04071023          	sh	zero,64(a4)
        pr.active = 1;
100033ea:	4705                	li	a4,1
100033ec:	02e69e23          	sh	a4,60(a3)
        pr.held = 1;
100033f0:	02e68f23          	sb	a4,62(a3)
    if (key >= 0x18U && key <= 0x1DU) return 0;
100033f4:	fe850713          	addi	a4,a0,-24
        pr.code = ev.code;
100033f8:	c2e0                	sw	s0,68(a3)
        pr.key = (uint8_t)(ev.code >> 16);
100033fa:	04a68123          	sb	a0,66(a3)
        pr.t0 = ev.t0;
100033fe:	c6a4                	sw	s1,72(a3)
    if (key >= 0x18U && key <= 0x1DU) return 0;
10003400:	0ff77713          	zext.b	a4,a4
10003404:	4695                	li	a3,5
10003406:	00e6fd63          	bgeu	a3,a4,10003420 <main+0x968>
    if (is_brightness_key(key)) return 0;
1000340a:	01a57713          	andi	a4,a0,26
1000340e:	4689                	li	a3,2
10003410:	00d70863          	beq	a4,a3,10003420 <main+0x968>
    if (grp_ext_match(key)) return 0;                   /* 결과(확장 / 길게)는 뗀 뒤에 알 수 있음 */
10003414:	d5dfc0ef          	jal	10000170 <grp_ext_match>
10003418:	00154793          	xori	a5,a0,1
1000341c:	0ff7f793          	zext.b	a5,a5
        pr.press_ack = key_has_press_ack(pr.key);
10003420:	4732                	lw	a4,12(sp)
void lamp_led_remote(void) { ir_flag = 1;  ir_t = NOW(); }
10003422:	46b2                	lw	a3,12(sp)
10003424:	02f70fa3          	sb	a5,63(a4)
10003428:	4705                	li	a4,1
1000342a:	50e68623          	sb	a4,1292(a3)
1000342e:	4698                	lw	a4,8(a3)
10003430:	50e6a823          	sw	a4,1296(a3)
        lamp_led_remote();
        if (pr.press_ack) lamp_seq_start(SEQ_ACK, 0);   /* 입력 성공 표시 */
10003434:	dbb9                	beqz	a5,1000338a <main+0x8d2>
10003436:	4581                	li	a1,0
10003438:	4509                	li	a0,2
1000343a:	ae1fd0ef          	jal	10000f1a <lamp_seq_start>
1000343e:	b7b1                	j	1000338a <main+0x8d2>
    for (volatile uint32_t *p = __HeapLimit; (uintptr_t)p < sp - 64U; p++) *p = PAINT;
10003440:	c394                	sw	a3,0(a5)
10003442:	0791                	addi	a5,a5,4
10003444:	e94ff06f          	j	10002ad8 <main+0x20>
	RESET_UART(uart_id);
10003448:	57f2                	lw	a5,60(sp)
1000344a:	0785                	addi	a5,a5,1
1000344c:	de3e                	sw	a5,60(sp)
1000344e:	ebcff06f          	j	10002b0a <main+0x52>
        return 24000000;
10003452:	016e3737          	lui	a4,0x16e3
10003456:	60070713          	addi	a4,a4,1536 # 16e3600 <__ROM_SIZE+0x16a3600>
1000345a:	ed2ff06f          	j	10002b2c <main+0x74>
    const char *src = "flash 0x3f000";
1000345e:	100064b7          	lui	s1,0x10006
10003462:	7e848493          	addi	s1,s1,2024 # 100067e8 <sens.7+0x298>
10003466:	83bff06f          	j	10002ca0 <main+0x1e8>
        src = "flash UID";
1000346a:	100064b7          	lui	s1,0x10006
1000346e:	7f848493          	addi	s1,s1,2040 # 100067f8 <sens.7+0x2a8>
10003472:	82fff06f          	j	10002ca0 <main+0x1e8>
    cfg.mode        = MODE_SENSOR;
10003476:	4732                	lw	a4,12(sp)
10003478:	1464c7b7          	lui	a5,0x1464c
1000347c:	0785                	addi	a5,a5,1 # 1464c001 <__etext+0x4645409>
1000347e:	cb1c                	sw	a5,16(a4)
    cfg.sens        = SENS_FACTORY;
10003480:	67a5                	lui	a5,0x9
10003482:	8b878793          	addi	a5,a5,-1864 # 88b8 <group.c.b4e4c2f4+0xfa>
10003486:	cb5c                	sw	a5,20(a4)
    cfg.hold_ms     = FACTORY_HOLD_S * 1000U;
10003488:	6791                	lui	a5,0x4
1000348a:	a9878793          	addi	a5,a5,-1384 # 3a98 <__STACK_SIZE+0x3698>
1000348e:	cf1c                	sw	a5,24(a4)
    cfg.standby_ms  = (STANDBY_TIME_S < 0) ? STANDBY_FOREVER : (uint32_t)STANDBY_TIME_S * 1000U;
10003490:	57fd                	li	a5,-1
10003492:	cf5c                	sw	a5,28(a4)
    cfg.lux_mv      = LUX_FIRST_BOOT;
10003494:	64ff07b7          	lui	a5,0x64ff0
10003498:	d31c                	sw	a5,32(a4)
        saved_valid = 0;
1000349a:	40070223          	sb	zero,1028(a4)
        settings_save();
1000349e:	f7ffd0ef          	jal	1000141c <settings_save>
100034a2:	b489                	j	10002ee4 <main+0x42c>
    have_key = (uint8_t)(store.magic == STORE_MAGIC && store.check == store_sum(&store));
100034a4:	47b2                	lw	a5,12(sp)
    if (!have_key) memset(&store, 0, sizeof(store));
100034a6:	4581                	li	a1,0
100034a8:	02000613          	li	a2,32
100034ac:	8526                	mv	a0,s1
    have_key = (uint8_t)(store.magic == STORE_MAGIC && store.check == store_sum(&store));
100034ae:	4a0787a3          	sb	zero,1199(a5) # 64ff04af <__StackTop+0x44fec4af>
    if (!have_key) memset(&store, 0, sizeof(store));
100034b2:	347020ef          	jal	10005ff8 <memset>
    have_key = (uint8_t)(store.magic == STORE_MAGIC && store.check == store_sum(&store));
100034b6:	4581                	li	a1,0
100034b8:	b469                	j	10002f42 <main+0x48a>
        uint32_t d = (to >= from) ? from + (to - from) * i / steps : from - (from - to) * i / steps;
100034ba:	02a7d533          	divu	a0,a5,a0
100034be:	12c00313          	li	t1,300
100034c2:	40a30533          	sub	a0,t1,a0
100034c6:	be91                	j	1000301a <main+0x562>
    if (!is_gpadc_ilde()) return 0;
100034c8:	24d020ef          	jal	10005f14 <is_gpadc_ilde>
100034cc:	dd75                	beqz	a0,100034c8 <main+0xa10>
    *mv = gpadc_get_sample(RADAR_ADC_CHANNEL);
100034ce:	4505                	li	a0,1
100034d0:	dacfd0ef          	jal	10000a7c <gpadc_get_sample>
100034d4:	c82a                	sw	a0,16(sp)
    set_gpadc_idle();
100034d6:	24f020ef          	jal	10005f24 <set_gpadc_idle>
        if (adc_read(&mv)) { sum += mv; n++; }
100034da:	4542                	lw	a0,16(sp)
100034dc:	0485                	addi	s1,s1,1
100034de:	942a                	add	s0,s0,a0
100034e0:	b9f5                	j	100031dc <main+0x724>
    }

    if (!pr.active) return;
100034e2:	20002337          	lui	t1,0x20002
100034e6:	cd430413          	addi	s0,t1,-812 # 20001cd4 <state>
100034ea:	c37d                	beqz	a4,100035d0 <main+0xb18>

    if (pr.held) {
100034ec:	47b2                	lw	a5,12(sp)
100034ee:	03e7c783          	lbu	a5,62(a5)
100034f2:	c3d9                	beqz	a5,10003578 <main+0xac0>
    return 1;
}

uint8_t ir_key_held(void)
{
    uint32_t edge = last_edge;          /* 타이머보다 먼저 읽어야 함 (사이에 인터럽트가 와도 음수가 안 됨) */
100034f4:	47b2                	lw	a5,12(sp)
100034f6:	3607a483          	lw	s1,864(a5)
    return !foreign && (uint32_t)(ir_now() - edge) < IR_RELEASE_US;
100034fa:	3347c783          	lbu	a5,820(a5)
100034fe:	36079b63          	bnez	a5,10003874 <main+0xdbc>
10003502:	0fffd097          	auipc	ra,0xfffd
10003506:	21a080e7          	jalr	538(ra) # 2000071c <ir_now>
1000350a:	67f5                	lui	a5,0x1d
1000350c:	8d05                	sub	a0,a0,s1
1000350e:	4bf78793          	addi	a5,a5,1215 # 1d4bf <hal_clock.c.a748d34d+0x1887>
10003512:	36a7e163          	bltu	a5,a0,10003874 <main+0xdbc>
        /* 시각 순서 : held(마지막 엣지)를 먼저 읽고 지금 시각을 읽음 */
        uint8_t  held = ir_key_held();
        uint32_t dur = (held ? ir_now() : ir_last_edge()) - pr.t0;
10003516:	0fffd097          	auipc	ra,0xfffd
1000351a:	206080e7          	jalr	518(ra) # 2000071c <ir_now>
1000351e:	47b2                	lw	a5,12(sp)
10003520:	86aa                	mv	a3,a0
10003522:	4485                	li	s1,1
10003524:	47bc                	lw	a5,72(a5)
        if (!held) pr.held = 0;
        /* 선택 창 5 s 는 길게 누른 키에서 손을 뗀 때부터 셈 */
        if (grp_win && pr.long_sent && grp_ext_add(pr.key) == 4U) grp_win_t = NOW();
10003526:	4732                	lw	a4,12(sp)
10003528:	03874703          	lbu	a4,56(a4)
1000352c:	c715                	beqz	a4,10003558 <main+0xaa0>
1000352e:	4732                	lw	a4,12(sp)
10003530:	04074703          	lbu	a4,64(a4)
10003534:	c315                	beqz	a4,10003558 <main+0xaa0>
10003536:	ca3e                	sw	a5,20(sp)
10003538:	47b2                	lw	a5,12(sp)
1000353a:	c836                	sw	a3,16(sp)
1000353c:	0427c503          	lbu	a0,66(a5)
10003540:	c0bfc0ef          	jal	1000014a <grp_ext_add>
10003544:	4711                	li	a4,4
10003546:	46c2                	lw	a3,16(sp)
10003548:	47d2                	lw	a5,20(sp)
1000354a:	00e51763          	bne	a0,a4,10003558 <main+0xaa0>
1000354e:	4732                	lw	a4,12(sp)
10003550:	4632                	lw	a2,12(sp)
10003552:	4718                	lw	a4,8(a4)
10003554:	50e62c23          	sw	a4,1304(a2)
        if (!pr.sent) {
10003558:	03d44703          	lbu	a4,61(s0)
1000355c:	ef11                	bnez	a4,10003578 <main+0xac0>
        uint32_t dur = (held ? ir_now() : ir_last_edge()) - pr.t0;
1000355e:	40f68733          	sub	a4,a3,a5
            if (dur > MS2US(IR_LONG_MS))  dispatch(PRESS_LONG);     /* 누르는 중 0.8 s */
10003562:	000c37b7          	lui	a5,0xc3
10003566:	50078793          	addi	a5,a5,1280 # c3500 <__ROM_SIZE+0x83500>
1000356a:	4509                	li	a0,2
1000356c:	00e7e463          	bltu	a5,a4,10003574 <main+0xabc>
            else if (!held)               dispatch(PRESS_SHORT);
10003570:	e481                	bnez	s1,10003578 <main+0xac0>
10003572:	4505                	li	a0,1
10003574:	b43fe0ef          	jal	100020b6 <dispatch>
        }
    }

    /* 길게 성공 표시 : 누른 지 1.75 s (그 전에 뗐어도 길게였으면 앞 표시가 끝난 뒤) */
    if (!pr.long_ack_done && !lamp_seq_running() &&
        (pr.held ? (uint32_t)(ir_now() - pr.t0) >= MS2US(LONG_ACK_MS) : pr.long_sent)) {
10003578:	47b2                	lw	a5,12(sp)
1000357a:	03e7c483          	lbu	s1,62(a5)
    if (!pr.long_ack_done && !lamp_seq_running() &&
1000357e:	0417c783          	lbu	a5,65(a5)
10003582:	eb9d                	bnez	a5,100035b8 <main+0xb00>
10003584:	47b2                	lw	a5,12(sp)
10003586:	57dc                	lw	a5,44(a5)
10003588:	eb85                	bnez	a5,100035b8 <main+0xb00>
1000358a:	2e048e63          	beqz	s1,10003886 <main+0xdce>
        (pr.held ? (uint32_t)(ir_now() - pr.t0) >= MS2US(LONG_ACK_MS) : pr.long_sent)) {
1000358e:	0fffd097          	auipc	ra,0xfffd
10003592:	18e080e7          	jalr	398(ra) # 2000071c <ir_now>
10003596:	47b2                	lw	a5,12(sp)
10003598:	47bc                	lw	a5,72(a5)
1000359a:	8d1d                	sub	a0,a0,a5
    if (!pr.long_ack_done && !lamp_seq_running() &&
1000359c:	001ab7b7          	lui	a5,0x1ab
100035a0:	3ef78793          	addi	a5,a5,1007 # 1ab3ef <__ROM_SIZE+0x16b3ef>
100035a4:	00a7b533          	sltu	a0,a5,a0
100035a8:	c901                	beqz	a0,100035b8 <main+0xb00>
        pr.long_ack_done = 1;
100035aa:	4785                	li	a5,1
        lamp_seq_start(SEQ_ACK, 0);
100035ac:	4581                	li	a1,0
100035ae:	4509                	li	a0,2
        pr.long_ack_done = 1;
100035b0:	04f400a3          	sb	a5,65(s0)
        lamp_seq_start(SEQ_ACK, 0);
100035b4:	967fd0ef          	jal	10000f1a <lamp_seq_start>
    }

    if (!pr.held && pr.sent && (pr.long_ack_done || !pr.long_sent))
100035b8:	ec81                	bnez	s1,100035d0 <main+0xb18>
100035ba:	03d44783          	lbu	a5,61(s0)
100035be:	cb89                	beqz	a5,100035d0 <main+0xb18>
100035c0:	04144783          	lbu	a5,65(s0)
100035c4:	e781                	bnez	a5,100035cc <main+0xb14>
100035c6:	04044783          	lbu	a5,64(s0)
100035ca:	e399                	bnez	a5,100035d0 <main+0xb18>
        pr.active = 0;
100035cc:	02040e23          	sb	zero,60(s0)
}

void ir_log_task(void)
{
    uint32_t r = rejected;
100035d0:	47b2                	lw	a5,12(sp)
100035d2:	3387a583          	lw	a1,824(a5)
    if (r) {
100035d6:	c989                	beqz	a1,100035e8 <main+0xb30>
        rejected = 0;
        log_printf("IR ignore:%x\n", r);
100035d8:	10007537          	lui	a0,0x10007
100035dc:	98c50513          	addi	a0,a0,-1652 # 1000698c <sens.7+0x43c>
        rejected = 0;
100035e0:	3207ac23          	sw	zero,824(a5)
        log_printf("IR ignore:%x\n", r);
100035e4:	c5efe0ef          	jal	10001a42 <log_printf>
}

void group_task(void)
{
    while (rxq_rd != rxq_wr) {
100035e8:	47b2                	lw	a5,12(sp)
100035ea:	5787c703          	lbu	a4,1400(a5)
100035ee:	6847c783          	lbu	a5,1668(a5)
100035f2:	2af71063          	bne	a4,a5,10003892 <main+0xdda>
        rx_msg_t m = rxq[rxq_rd];
        rxq_rd = (uint8_t)((rxq_rd + 1U) % RXQ_NUM);
        rx_handle(&m);
    }
    resend_task(&rs_ir, tx_ir, 20);
100035f6:	47b2                	lw	a5,12(sp)
100035f8:	4651                	li	a2,20
100035fa:	43478593          	addi	a1,a5,1076
100035fe:	47e2                	lw	a5,24(sp)
10003600:	05478513          	addi	a0,a5,84
10003604:	8b8fe0ef          	jal	100016bc <resend_task>
    if (!rs_ir.active)                              /* 감지 재전송은 리모컨 재전송이 끝난 뒤 */
10003608:	47e2                	lw	a5,24(sp)
1000360a:	0547c783          	lbu	a5,84(a5)
1000360e:	eb99                	bnez	a5,10003624 <main+0xb6c>
        resend_task(&rs_motion, tx_motion, 40);
10003610:	47b2                	lw	a5,12(sp)
10003612:	02800613          	li	a2,40
10003616:	4c878593          	addi	a1,a5,1224
1000361a:	47e2                	lw	a5,24(sp)
1000361c:	05c78513          	addi	a0,a5,92
10003620:	89cfe0ef          	jal	100016bc <resend_task>
    if (!sync_tx.active) return;
10003624:	2dc44783          	lbu	a5,732(s0)
10003628:	cb89                	beqz	a5,1000363a <main+0xb82>
    if (cfg.group == GROUP_NONE) { sync_tx.active = 0; return; }
1000362a:	02244303          	lbu	t1,34(s0)
1000362e:	0ff00793          	li	a5,255
10003632:	7cf31063          	bne	t1,a5,10003df2 <main+0x133a>
10003636:	2c040e23          	sb	zero,732(s0)
    if (!mail_full) return;
1000363a:	2fc44783          	lbu	a5,764(s0)
1000363e:	cb95                	beqz	a5,10003672 <main+0xbba>
    memcpy(m, mail, MSG_LEN);
10003640:	4661                	li	a2,24
10003642:	30040593          	addi	a1,s0,768
10003646:	0088                	addi	a0,sp,64
10003648:	199020ef          	jal	10005fe0 <memcpy>
    if (have_ok && memcmp(m, seen_ok, MSG_LEN) == 0) {
1000364c:	55044783          	lbu	a5,1360(s0)
    mail_full = 0;
10003650:	2e040e23          	sb	zero,764(s0)
    if (have_ok && memcmp(m, seen_ok, MSG_LEN) == 0) {
10003654:	0a0782e3          	beqz	a5,10003ef8 <main+0x1440>
10003658:	4661                	li	a2,24
1000365a:	53840593          	addi	a1,s0,1336
1000365e:	0088                	addi	a0,sp,64
10003660:	1ab020ef          	jal	1000600a <memcmp>
10003664:	08051ae3          	bnez	a0,10003ef8 <main+0x1440>
        if (ok_wants_status) status_request(0);
10003668:	55144783          	lbu	a5,1361(s0)
1000366c:	c399                	beqz	a5,10003672 <main+0xbba>
1000366e:	f82fe0ef          	jal	10001df0 <status_request>
    if (reg_open && ELAPSED(reg_t, (uint32_t)BLE_REG_WINDOW_S * 1000000U)) {
10003672:	4b044783          	lbu	a5,1200(s0)
10003676:	4404                	lw	s1,8(s0)
10003678:	c79d                	beqz	a5,100036a6 <main+0xbee>
1000367a:	50042703          	lw	a4,1280(s0)
1000367e:	039387b7          	lui	a5,0x3938
10003682:	6ff78793          	addi	a5,a5,1791 # 39386ff <__ROM_SIZE+0x38f86ff>
10003686:	40e48733          	sub	a4,s1,a4
1000368a:	00e7fe63          	bgeu	a5,a4,100036a6 <main+0xbee>
        log_printf("[%d] BLE REG window closed\n", NOW() / 1000U);
1000368e:	3e800593          	li	a1,1000
10003692:	02b4d5b3          	divu	a1,s1,a1
10003696:	10007537          	lui	a0,0x10007
1000369a:	a2850513          	addi	a0,a0,-1496 # 10006a28 <sens.7+0x4d8>
        reg_open = 0;
1000369e:	4a040823          	sb	zero,1200(s0)
        log_printf("[%d] BLE REG window closed\n", NOW() / 1000U);
100036a2:	ba0fe0ef          	jal	10001a42 <log_printf>
    if (tx_on && !reg_open && ELAPSED(tx_req_t, (uint32_t)BLE_STATUS_HOLD_S * 1000000U)) {
100036a6:	4f444783          	lbu	a5,1268(s0)
100036aa:	c3a1                	beqz	a5,100036ea <main+0xc32>
100036ac:	4b044783          	lbu	a5,1200(s0)
100036b0:	c399                	beqz	a5,100036b6 <main+0xbfe>
100036b2:	1040106f          	j	100047b6 <main+0x1cfe>
100036b6:	4f842703          	lw	a4,1272(s0)
100036ba:	009897b7          	lui	a5,0x989
100036be:	67f78793          	addi	a5,a5,1663 # 98967f <__ROM_SIZE+0x94967f>
100036c2:	40e48733          	sub	a4,s1,a4
100036c6:	00e7e463          	bltu	a5,a4,100036ce <main+0xc16>
100036ca:	0ec0106f          	j	100047b6 <main+0x1cfe>
        log_printf("[%d] BLE status tx off\n", NOW() / 1000U);
100036ce:	3e800593          	li	a1,1000
100036d2:	02b4d5b3          	divu	a1,s1,a1
100036d6:	10007537          	lui	a0,0x10007
100036da:	a4450513          	addi	a0,a0,-1468 # 10006a44 <sens.7+0x4f4>
        tx_on = tx_now = 0;
100036de:	4e040e23          	sb	zero,1276(s0)
100036e2:	4e040a23          	sb	zero,1268(s0)
        log_printf("[%d] BLE status tx off\n", NOW() / 1000U);
100036e6:	b5cfe0ef          	jal	10001a42 <log_printf>
100036ea:	4404                	lw	s1,8(s0)
    if (!ELAPSED(t, 10000000U)) return;
100036ec:	6b442703          	lw	a4,1716(s0)
100036f0:	009897b7          	lui	a5,0x989
100036f4:	67f78793          	addi	a5,a5,1663 # 98967f <__ROM_SIZE+0x94967f>
100036f8:	40e48733          	sub	a4,s1,a4
100036fc:	04e7fc63          	bgeu	a5,a4,10003754 <main+0xc9c>
    const volatile uint32_t *p = __HeapLimit;
10003700:	20002637          	lui	a2,0x20002
    while (p < (const volatile uint32_t *)__StackTop && *p == PAINT) p++;
10003704:	200046b7          	lui	a3,0x20004
10003708:	c3a567b7          	lui	a5,0xc3a56
    t = NOW();
1000370c:	6a942a23          	sw	s1,1716(s0)
    const volatile uint32_t *p = __HeapLimit;
10003710:	6a060613          	addi	a2,a2,1696 # 200026a0 <__HeapLimit>
    while (p < (const volatile uint32_t *)__StackTop && *p == PAINT) p++;
10003714:	00068693          	mv	a3,a3
10003718:	a3c78793          	addi	a5,a5,-1476 # c3a55a3c <__StackTop+0xa3a51a3c>
1000371c:	00d67563          	bgeu	a2,a3,10003726 <main+0xc6e>
10003720:	4218                	lw	a4,0(a2)
10003722:	00f70ae3          	beq	a4,a5,10003f36 <main+0x147e>
    if (used == last) return;                       /* 늘었을 때만 출력 */
10003726:	6b842783          	lw	a5,1720(s0)
    used = (uint32_t)((uintptr_t)__StackTop - (uintptr_t)p);
1000372a:	40c68633          	sub	a2,a3,a2
    if (used == last) return;                       /* 늘었을 때만 출력 */
1000372e:	02f60363          	beq	a2,a5,10003754 <main+0xc9c>
    log_printf("[%d] STACK max:%d of:%d\n", NOW() / 1000U, used,
10003732:	3e800593          	li	a1,1000
10003736:	02b4d5b3          	divu	a1,s1,a1
1000373a:	200047b7          	lui	a5,0x20004
1000373e:	c0078793          	addi	a5,a5,-1024 # 20003c00 <__StackLimit>
10003742:	10007537          	lui	a0,0x10007
10003746:	8e9d                	sub	a3,a3,a5
10003748:	a5c50513          	addi	a0,a0,-1444 # 10006a5c <sens.7+0x50c>
    last = used;
1000374c:	6ac42c23          	sw	a2,1720(s0)
    log_printf("[%d] STACK max:%d of:%d\n", NOW() / 1000U, used,
10003750:	af2fe0ef          	jal	10001a42 <log_printf>
    if (!ELAPSED(t, 10000000U)) return;
10003754:	6bc42703          	lw	a4,1724(s0)
10003758:	009897b7          	lui	a5,0x989
1000375c:	67f78793          	addi	a5,a5,1663 # 98967f <__ROM_SIZE+0x94967f>
10003760:	40e48733          	sub	a4,s1,a4
10003764:	02e7f263          	bgeu	a5,a4,10003788 <main+0xcd0>
    log_printf("[%d] BLE adv37 any:%d app:%d\n", NOW() / 1000U, rx_any, rx_app);
10003768:	3e800593          	li	a1,1000
1000376c:	02b4d5b3          	divu	a1,s1,a1
10003770:	2f442603          	lw	a2,756(s0)
10003774:	2f842683          	lw	a3,760(s0)
10003778:	10007537          	lui	a0,0x10007
1000377c:	a7850513          	addi	a0,a0,-1416 # 10006a78 <sens.7+0x528>
    t = NOW();
10003780:	6a942e23          	sw	s1,1724(s0)
    log_printf("[%d] BLE adv37 any:%d app:%d\n", NOW() / 1000U, rx_any, rx_app);
10003784:	abefe0ef          	jal	10001a42 <log_printf>
{
    mail_task();
    status_task();
    stack_report();
    rx_report();
    if (dirty && ELAPSED(dirty_t, (uint32_t)BLE_SAVE_DELAY_MS * 1000U)) store_save();
10003788:	42644783          	lbu	a5,1062(s0)
1000378c:	cf89                	beqz	a5,100037a6 <main+0xcee>
1000378e:	55442703          	lw	a4,1364(s0)
10003792:	004c57b7          	lui	a5,0x4c5
10003796:	b3f78793          	addi	a5,a5,-1217 # 4c4b3f <__ROM_SIZE+0x484b3f>
1000379a:	40e48733          	sub	a4,s1,a4
1000379e:	00e7f463          	bgeu	a5,a4,100037a6 <main+0xcee>
100037a2:	e85fd0ef          	jal	10001626 <store_save>
    if (!ELAPSED(t, 30000000U)) return;
100037a6:	6c042703          	lw	a4,1728(s0)
100037aa:	01c9c7b7          	lui	a5,0x1c9c
100037ae:	37f78793          	addi	a5,a5,895 # 1c9c37f <__ROM_SIZE+0x1c5c37f>
100037b2:	40e48733          	sub	a4,s1,a4
100037b6:	04e7f563          	bgeu	a5,a4,10003800 <main+0xd48>
    log_printf("[%d] GRP tx motion:%d key:%d / rx motion:%d key:%d\n",
100037ba:	3e800593          	li	a1,1000
100037be:	02b4d5b3          	divu	a1,s1,a1
100037c2:	66c45783          	lhu	a5,1644(s0)
100037c6:	66e45703          	lhu	a4,1646(s0)
100037ca:	51c45683          	lhu	a3,1308(s0)
100037ce:	4f045603          	lhu	a2,1264(s0)
100037d2:	10007537          	lui	a0,0x10007
100037d6:	a9850513          	addi	a0,a0,-1384 # 10006a98 <sens.7+0x548>
    t = NOW();
100037da:	6c942023          	sw	s1,1728(s0)
    log_printf("[%d] GRP tx motion:%d key:%d / rx motion:%d key:%d\n",
100037de:	c82e                	sw	a1,16(sp)
100037e0:	a62fe0ef          	jal	10001a42 <log_printf>
    log_printf("[%d] LINK rx:%d miss:%d maxrun:%d last:%d\n", NOW() / 1000U, link_rx, link_miss, link_run, link_last);
100037e4:	60040613          	addi	a2,s0,1536
100037e8:	5e38                	lw	a4,120(a2)
100037ea:	5e74                	lw	a3,124(a2)
100037ec:	67445783          	lhu	a5,1652(s0)
100037f0:	5a30                	lw	a2,112(a2)
100037f2:	45c2                	lw	a1,16(sp)
100037f4:	10007537          	lui	a0,0x10007
100037f8:	acc50513          	addi	a0,a0,-1332 # 10006acc <sens.7+0x57c>
100037fc:	a46fe0ef          	jal	10001a42 <log_printf>
    sync_task();

    ble_task();
    grp_count_task();
    rf_private2g4_rx_start(ble_rx_channel(rf_cfg.channel));    /* ★ 수신 다시 켜기 */
10003800:	200007b7          	lui	a5,0x20000
10003804:	0c078793          	addi	a5,a5,192 # 200000c0 <floor_hold>
10003808:	0087d503          	lhu	a0,8(a5)
1000380c:	c83e                	sw	a5,16(sp)
    if (grp_busy && ELAPSED(grp_busy_t, (uint32_t)BLE_BUSY_HOLD_MS * 1000U)) grp_busy = 0;
1000380e:	31844783          	lbu	a5,792(s0)
10003812:	cf89                	beqz	a5,1000382c <main+0xd74>
10003814:	31c42703          	lw	a4,796(s0)
10003818:	002dc7b7          	lui	a5,0x2dc
1000381c:	6bf78793          	addi	a5,a5,1727 # 2dc6bf <__ROM_SIZE+0x29c6bf>
10003820:	40e48733          	sub	a4,s1,a4
10003824:	00e7f463          	bgeu	a5,a4,1000382c <main+0xd74>
10003828:	30040c23          	sb	zero,792(s0)
    if (!started || ELAPSED(t0, (grp_busy ? BUSY_PERIOD_US : PERIOD_MIN_US) + jitter)) {
1000382c:	6c444783          	lbu	a5,1732(s0)
10003830:	c395                	beqz	a5,10003854 <main+0xd9c>
10003832:	6c842703          	lw	a4,1736(s0)
10003836:	31844783          	lbu	a5,792(s0)
1000383a:	40e48733          	sub	a4,s1,a4
1000383e:	6e078f63          	beqz	a5,10003f3c <main+0x1484>
10003842:	000f47b7          	lui	a5,0xf4
10003846:	24078793          	addi	a5,a5,576 # f4240 <__ROM_SIZE+0xb4240>
1000384a:	6cc42683          	lw	a3,1740(s0)
1000384e:	97b6                	add	a5,a5,a3
10003850:	6ef76b63          	bltu	a4,a5,10003f46 <main+0x148e>
        started = 1;
10003854:	4785                	li	a5,1
10003856:	6cf40223          	sb	a5,1732(s0)
        t0 = NOW();
1000385a:	6c942423          	sw	s1,1736(s0)
        jitter = (t0 % 64U) * 1000U;
1000385e:	3e800793          	li	a5,1000
10003862:	03f4f493          	andi	s1,s1,63
10003866:	02f484b3          	mul	s1,s1,a5
1000386a:	6c942623          	sw	s1,1740(s0)
    return ELAPSED(t0, WINDOW_US) ? group_channel : BLE_RF_CH37;
1000386e:	02600513          	li	a0,38
10003872:	adf9                	j	10003f50 <main+0x1498>
uint32_t ir_last_edge(void) { return last_edge; }
10003874:	47b2                	lw	a5,12(sp)
        if (!held) pr.held = 0;
10003876:	4732                	lw	a4,12(sp)
10003878:	4481                	li	s1,0
1000387a:	3607a683          	lw	a3,864(a5)
1000387e:	02070f23          	sb	zero,62(a4)
        uint32_t dur = (held ? ir_now() : ir_last_edge()) - pr.t0;
10003882:	47bc                	lw	a5,72(a5)
        if (!held) pr.held = 0;
10003884:	b14d                	j	10003526 <main+0xa6e>
    if (!pr.long_ack_done && !lamp_seq_running() &&
10003886:	47b2                	lw	a5,12(sp)
10003888:	0407c503          	lbu	a0,64(a5)
1000388c:	00a03533          	snez	a0,a0
10003890:	bb21                	j	100035a8 <main+0xaf0>
        rx_msg_t m = rxq[rxq_rd];
10003892:	47b2                	lw	a5,12(sp)
10003894:	4651                	li	a2,20
10003896:	4732                	lw	a4,12(sp)
10003898:	5787c783          	lbu	a5,1400(a5)
1000389c:	0088                	addi	a0,sp,64
1000389e:	02c787b3          	mul	a5,a5,a2
100038a2:	00f706b3          	add	a3,a4,a5
100038a6:	57c68593          	addi	a1,a3,1404 # 2000457c <__StackTop+0x57c>
100038aa:	c836                	sw	a3,16(sp)
100038ac:	734020ef          	jal	10005fe0 <memcpy>
100038b0:	46c2                	lw	a3,16(sp)
100038b2:	57c6c783          	lbu	a5,1404(a3)
100038b6:	57e6c483          	lbu	s1,1406(a3)
100038ba:	ca3e                	sw	a5,20(sp)
100038bc:	57d6c783          	lbu	a5,1405(a3)
100038c0:	ce3e                	sw	a5,28(sp)
100038c2:	57f6c783          	lbu	a5,1407(a3)
100038c6:	d03e                	sw	a5,32(sp)
100038c8:	5806a783          	lw	a5,1408(a3)
100038cc:	c83e                	sw	a5,16(sp)
100038ce:	5846d783          	lhu	a5,1412(a3)
100038d2:	0087d713          	srli	a4,a5,0x8
100038d6:	0ff7f793          	zext.b	a5,a5
100038da:	07a2                	slli	a5,a5,0x8
100038dc:	8fd9                	or	a5,a5,a4
100038de:	da3e                	sw	a5,52(sp)
100038e0:	5846a783          	lw	a5,1412(a3)
        rxq_rd = (uint8_t)((rxq_rd + 1U) % RXQ_NUM);
100038e4:	4731                	li	a4,12
        rx_msg_t m = rxq[rxq_rd];
100038e6:	d23e                	sw	a5,36(sp)
100038e8:	5886c783          	lbu	a5,1416(a3)
100038ec:	d63e                	sw	a5,44(sp)
100038ee:	58a6d783          	lhu	a5,1418(a3)
100038f2:	d43e                	sw	a5,40(sp)
100038f4:	58c6c783          	lbu	a5,1420(a3)
100038f8:	d83e                	sw	a5,48(sp)
        rxq_rd = (uint8_t)((rxq_rd + 1U) % RXQ_NUM);
100038fa:	47b2                	lw	a5,12(sp)
100038fc:	5787c783          	lbu	a5,1400(a5)
10003900:	0785                	addi	a5,a5,1
10003902:	02e7f7b3          	remu	a5,a5,a4
10003906:	4732                	lw	a4,12(sp)
10003908:	56f70c23          	sb	a5,1400(a4)
    if (m->group == GROUP_NONE || hist_has(m->type, m->id)) return;
1000390c:	4752                	lw	a4,20(sp)
1000390e:	0ff00793          	li	a5,255
10003912:	ccf70be3          	beq	a4,a5,100035e8 <main+0xb30>
static uint8_t hist_has(uint8_t type, uint8_t id) { return (id_map[id] & TYPE_BIT(type)) != 0; }
10003916:	4705                	li	a4,1
10003918:	0074f793          	andi	a5,s1,7
1000391c:	00f717b3          	sll	a5,a4,a5
10003920:	46f2                	lw	a3,28(sp)
10003922:	4732                	lw	a4,12(sp)
10003924:	96ba                	add	a3,a3,a4
10003926:	1d46c683          	lbu	a3,468(a3)
    if (m->group == GROUP_NONE || hist_has(m->type, m->id)) return;
1000392a:	8ff5                	and	a5,a5,a3
1000392c:	ca079ee3          	bnez	a5,100035e8 <main+0xb30>
    hist_add(m->type, m->id);
10003930:	45f2                	lw	a1,28(sp)
10003932:	8526                	mv	a0,s1
10003934:	907fc0ef          	jal	1000023a <hist_add>
    if (m->type == PKT_IR || m->type == PKT_MOTION) ble_group_busy();
10003938:	fff48793          	addi	a5,s1,-1
1000393c:	0ff7f793          	zext.b	a5,a5
10003940:	4705                	li	a4,1
10003942:	02f76063          	bltu	a4,a5,10003962 <main+0xeaa>
10003946:	a79fc0ef          	jal	100003be <ble_group_busy>
    if (m->type == PKT_MOTION && m->has_seq && m->group == cfg.group) link_count(m->seq);
1000394a:	47b2                	lw	a5,12(sp)
    if (m->type == PKT_IR) GRP_COUNT(cnt_rx_key);
1000394c:	4705                	li	a4,1
    if (m->type == PKT_MOTION && m->has_seq && m->group == cfg.group) link_count(m->seq);
1000394e:	0227c683          	lbu	a3,34(a5)
    if (m->type == PKT_IR) GRP_COUNT(cnt_rx_key);
10003952:	14e49263          	bne	s1,a4,10003a96 <main+0xfde>
10003956:	66c7d783          	lhu	a5,1644(a5)
1000395a:	97ba                	add	a5,a5,a4
1000395c:	4732                	lw	a4,12(sp)
1000395e:	66f71623          	sh	a5,1644(a4)
    log_printf("[%d] RF RX type:%d group:%d id:%d (my group:%d) data:%x",
10003962:	4408                	lw	a0,8(s0)
10003964:	3e800593          	li	a1,1000
10003968:	47c2                	lw	a5,16(sp)
1000396a:	02b555b3          	divu	a1,a0,a1
1000396e:	4772                	lw	a4,28(sp)
10003970:	c03e                	sw	a5,0(sp)
10003972:	02244783          	lbu	a5,34(s0)
10003976:	46d2                	lw	a3,20(sp)
10003978:	10007537          	lui	a0,0x10007
1000397c:	8626                	mv	a2,s1
1000397e:	9b450513          	addi	a0,a0,-1612 # 100069b4 <sens.7+0x464>
10003982:	8c0fe0ef          	jal	10001a42 <log_printf>
    log_printf(" allow:%d lux:%d th:%d\n", lamp_motion_allowed(), dev_ls_mv(), cfg.lux_mv);
10003986:	f3efc0ef          	jal	100000c4 <lamp_motion_allowed>
1000398a:	02045683          	lhu	a3,32(s0)
1000398e:	48442603          	lw	a2,1156(s0)
10003992:	85aa                	mv	a1,a0
10003994:	10007537          	lui	a0,0x10007
10003998:	9ec50513          	addi	a0,a0,-1556 # 100069ec <sens.7+0x49c>
1000399c:	8a6fe0ef          	jal	10001a42 <log_printf>
    if (m->type == PKT_IR) {
100039a0:	4785                	li	a5,1
100039a2:	2ef49063          	bne	s1,a5,10003c82 <main+0x11ca>
        frame_fill(tx_ir, m->group, m->id, m->type, m->data, m->press);
100039a6:	5782                	lw	a5,32(sp)
100039a8:	4742                	lw	a4,16(sp)
100039aa:	4672                	lw	a2,28(sp)
100039ac:	45d2                	lw	a1,20(sp)
100039ae:	43440513          	addi	a0,s0,1076
100039b2:	86a6                	mv	a3,s1
100039b4:	dc2fd0ef          	jal	10000f76 <frame_fill>
        if (m->has_app) app_fill(tx_ir, m->app_seq);
100039b8:	57b2                	lw	a5,44(sp)
100039ba:	20002737          	lui	a4,0x20002
100039be:	10870513          	addi	a0,a4,264 # 20002108 <tx_ir>
100039c2:	c385                	beqz	a5,100039e2 <main+0xf2a>
    p[23] = APP_MARK;
100039c4:	fb500793          	li	a5,-75
100039c8:	44f405a3          	sb	a5,1099(s0)
    p[24] = (uint8_t)(seq >> 24);
100039cc:	5792                	lw	a5,36(sp)
100039ce:	83e1                	srli	a5,a5,0x18
100039d0:	44f40623          	sb	a5,1100(s0)
    p[25] = (uint8_t)(seq >> 16);
100039d4:	5792                	lw	a5,36(sp)
100039d6:	83c1                	srli	a5,a5,0x10
100039d8:	44f406a3          	sb	a5,1101(s0)
    p[26] = (uint8_t)(seq >> 8);
100039dc:	57d2                	lw	a5,52(sp)
100039de:	44f41723          	sh	a5,1102(s0)
        frame_send(tx_ir);
100039e2:	cb3fd0ef          	jal	10001694 <frame_send>
        resend_start(&rs_ir, 20);
100039e6:	200007b7          	lui	a5,0x20000
100039ea:	0c078613          	addi	a2,a5,192 # 200000c0 <floor_hold>
100039ee:	05460513          	addi	a0,a2,84
100039f2:	45d1                	li	a1,20
100039f4:	8f1fc0ef          	jal	100002e4 <resend_start>
        if (cfg.group != m->group) return;
100039f8:	02244783          	lbu	a5,34(s0)
100039fc:	4752                	lw	a4,20(sp)
100039fe:	200006b7          	lui	a3,0x20000
10003a02:	0c068613          	addi	a2,a3,192 # 200000c0 <floor_hold>
10003a06:	bee791e3          	bne	a5,a4,100035e8 <main+0xb30>
        if ((m->data >> 24) != CMD_APP)
10003a0a:	47c2                	lw	a5,16(sp)
10003a0c:	0187d713          	srli	a4,a5,0x18
10003a10:	05d00793          	li	a5,93
10003a14:	1ef70f63          	beq	a4,a5,10003c12 <main+0x115a>
    if ((code & 0xFFU) != 0x45U || locked) return;
10003a18:	47c2                	lw	a5,16(sp)
10003a1a:	04500693          	li	a3,69
10003a1e:	0ff7f793          	zext.b	a5,a5
10003a22:	bcd793e3          	bne	a5,a3,100035e8 <main+0xb30>
10003a26:	50544783          	lbu	a5,1285(s0)
10003a2a:	ba079fe3          	bnez	a5,100035e8 <main+0xb30>
    uint8_t key = (uint8_t)(code >> 16);
10003a2e:	47c2                	lw	a5,16(sp)
10003a30:	0107d493          	srli	s1,a5,0x10
    if (cmd == CMD_CUSTOM) {
10003a34:	05c00793          	li	a5,92
    uint8_t key = (uint8_t)(code >> 16);
10003a38:	0ff4f493          	zext.b	s1,s1
    if (cmd == CMD_CUSTOM) {
10003a3c:	16f71263          	bne	a4,a5,10003ba0 <main+0x10e8>
        if (sub == SUB_CLAIM) {                         /* press = 보낸 기기 ID */
10003a40:	468d                	li	a3,3
10003a42:	0ed49163          	bne	s1,a3,10003b24 <main+0x106c>
    if (!learning || pos == 0U) return;
10003a46:	41c44783          	lbu	a5,1052(s0)
10003a4a:	b8078fe3          	beqz	a5,100035e8 <main+0xb30>
        uint8_t sub = (uint8_t)(code >> 16), arg = (uint8_t)(code >> 8);
10003a4e:	47c2                	lw	a5,16(sp)
10003a50:	83a1                	srli	a5,a5,0x8
10003a52:	0ff7f793          	zext.b	a5,a5
10003a56:	b80789e3          	beqz	a5,100035e8 <main+0xb30>
    if (next_pos <= pos) next_pos = (uint8_t)(pos + 1U);
10003a5a:	00464703          	lbu	a4,4(a2)
10003a5e:	00e7e663          	bltu	a5,a4,10003a6a <main+0xfb2>
10003a62:	00178713          	addi	a4,a5,1
10003a66:	00e60223          	sb	a4,4(a2)
static uint8_t my_pos(void) { return cfg.flags & FL_POS; }
10003a6a:	01144703          	lbu	a4,17(s0)
    if (my_pos() == pos && group_my_id() > id) claim(next_pos); /* 번호 충돌 → ID 큰 쪽이 양보 */
10003a6e:	8b7d                	andi	a4,a4,31
10003a70:	b6e79ce3          	bne	a5,a4,100035e8 <main+0xb30>
10003a74:	88ffc0ef          	jal	10000302 <group_my_id>
10003a78:	5782                	lw	a5,32(sp)
10003a7a:	20000737          	lui	a4,0x20000
10003a7e:	0c070613          	addi	a2,a4,192 # 200000c0 <floor_hold>
10003a82:	b6a7f3e3          	bgeu	a5,a0,100035e8 <main+0xb30>
10003a86:	00464503          	lbu	a0,4(a2)
    if (pos > FL_POS) return;                   /* 최대 31 대 */
10003a8a:	47fd                	li	a5,31
10003a8c:	b4a7eee3          	bltu	a5,a0,100035e8 <main+0xb30>
10003a90:	d17fd0ef          	jal	100017a6 <claim.part.0>
10003a94:	be91                	j	100035e8 <main+0xb30>
    if (m->type == PKT_MOTION) GRP_COUNT(cnt_rx_motion);
10003a96:	47b2                	lw	a5,12(sp)
10003a98:	4732                	lw	a4,12(sp)
10003a9a:	66e7d783          	lhu	a5,1646(a5)
10003a9e:	0785                	addi	a5,a5,1
10003aa0:	66f71723          	sh	a5,1646(a4)
    if (m->type == PKT_MOTION && m->has_seq && m->group == cfg.group) link_count(m->seq);
10003aa4:	57c2                	lw	a5,48(sp)
10003aa6:	ea078ee3          	beqz	a5,10003962 <main+0xeaa>
10003aaa:	47d2                	lw	a5,20(sp)
10003aac:	eaf69be3          	bne	a3,a5,10003962 <main+0xeaa>
    if (!link_rx || step == 0U || step > 1000U) {       /* 처음이거나 상대 램프가 재부팅 */
10003ab0:	87ba                	mv	a5,a4
10003ab2:	67072703          	lw	a4,1648(a4)
10003ab6:	c30d                	beqz	a4,10003ad8 <main+0x1020>
    uint16_t step = (uint16_t)(seq - link_last);
10003ab8:	56a2                	lw	a3,40(sp)
10003aba:	6747d783          	lhu	a5,1652(a5)
10003abe:	40f687b3          	sub	a5,a3,a5
10003ac2:	07c2                	slli	a5,a5,0x10
10003ac4:	83c1                	srli	a5,a5,0x10
    if (!link_rx || step == 0U || step > 1000U) {       /* 처음이거나 상대 램프가 재부팅 */
10003ac6:	fff78613          	addi	a2,a5,-1
10003aca:	01061593          	slli	a1,a2,0x10
10003ace:	81c1                	srli	a1,a1,0x10
10003ad0:	3e700693          	li	a3,999
10003ad4:	02b6f963          	bgeu	a3,a1,10003b06 <main+0x104e>
        log_printf("[%d] LINK start seq:%d\n", NOW() / 1000U, seq);
10003ad8:	440c                	lw	a1,8(s0)
        link_rx = 1;
10003ada:	4785                	li	a5,1
10003adc:	66f42823          	sw	a5,1648(s0)
        log_printf("[%d] LINK start seq:%d\n", NOW() / 1000U, seq);
10003ae0:	3e800793          	li	a5,1000
10003ae4:	02f5d5b3          	divu	a1,a1,a5
10003ae8:	5622                	lw	a2,40(sp)
10003aea:	10007537          	lui	a0,0x10007
10003aee:	99c50513          	addi	a0,a0,-1636 # 1000699c <sens.7+0x44c>
        link_miss = link_run = 0;
10003af2:	66042c23          	sw	zero,1656(s0)
10003af6:	66042e23          	sw	zero,1660(s0)
        log_printf("[%d] LINK start seq:%d\n", NOW() / 1000U, seq);
10003afa:	f49fd0ef          	jal	10001a42 <log_printf>
    link_last = seq;
10003afe:	57a2                	lw	a5,40(sp)
10003b00:	66f41a23          	sh	a5,1652(s0)
}
10003b04:	bdb9                	j	10003962 <main+0xeaa>
        link_rx++;
10003b06:	46b2                	lw	a3,12(sp)
10003b08:	0705                	addi	a4,a4,1
10003b0a:	60068693          	addi	a3,a3,1536
10003b0e:	dab8                	sw	a4,112(a3)
        link_miss += step - 1U;
10003b10:	5ef8                	lw	a4,124(a3)
10003b12:	177d                	addi	a4,a4,-1
10003b14:	97ba                	add	a5,a5,a4
10003b16:	defc                	sw	a5,124(a3)
        if (step - 1U > link_run) link_run = step - 1U;
10003b18:	5ebc                	lw	a5,120(a3)
10003b1a:	fec7f2e3          	bgeu	a5,a2,10003afe <main+0x1046>
10003b1e:	66c42c23          	sw	a2,1656(s0)
10003b22:	bff1                	j	10003afe <main+0x1046>
        if (sub == SUB_BR_UP || sub == SUB_BR_DN) {
10003b24:	ffc48793          	addi	a5,s1,-4
10003b28:	c83e                	sw	a5,16(sp)
10003b2a:	01014703          	lbu	a4,16(sp)
10003b2e:	4785                	li	a5,1
10003b30:	02e7ee63          	bltu	a5,a4,10003b6c <main+0x10b4>
            if (is_own_echo(sub == SUB_BR_UP ? 0x03 : 0x07, PRESS_SHORT)) return;
10003b34:	4791                	li	a5,4
10003b36:	451d                	li	a0,7
10003b38:	00f49363          	bne	s1,a5,10003b3e <main+0x1086>
10003b3c:	8536                	mv	a0,a3
10003b3e:	4585                	li	a1,1
10003b40:	e74fc0ef          	jal	100001b4 <is_own_echo>
10003b44:	aa0512e3          	bnez	a0,100035e8 <main+0xb30>
lamp_state_t lamp_state(void) { return state; }
10003b48:	4004                	lw	s1,0(s0)
    sync_tx.active = 0;
10003b4a:	2c040e23          	sb	zero,732(s0)
    return s == LAMP_SEQ ? LAMP_STANDBY : s;
10003b4e:	4791                	li	a5,4
10003b50:	00f49363          	bne	s1,a5,10003b56 <main+0x109e>
10003b54:	448d                	li	s1,3
            lamp_seq_abort();
10003b56:	da6fc0ef          	jal	100000fc <lamp_seq_abort>
            brightness_step(sub == SUB_BR_UP);
10003b5a:	47c2                	lw	a5,16(sp)
10003b5c:	0017b513          	seqz	a0,a5
10003b60:	945fd0ef          	jal	100014a4 <brightness_step>
            lamp_restore(prev);
10003b64:	8526                	mv	a0,s1
        lamp_restore(prev);                             /* 밝기 키 : 표시 없이 */
10003b66:	ddbfc0ef          	jal	10000940 <lamp_restore>
10003b6a:	bcbd                	j	100035e8 <main+0xb30>
        } else if (sub == SUB_LEARN || sub == SUB_OFF) {
10003b6c:	fff48713          	addi	a4,s1,-1
10003b70:	0ff77713          	zext.b	a4,a4
10003b74:	a6e7eae3          	bltu	a5,a4,100035e8 <main+0xb30>
            if (is_own_echo(sub == SUB_LEARN ? 0x03 : 0x07, PRESS_LONG)) return;
10003b78:	451d                	li	a0,7
10003b7a:	00f49363          	bne	s1,a5,10003b80 <main+0x10c8>
10003b7e:	8536                	mv	a0,a3
10003b80:	4589                	li	a1,2
10003b82:	e32fc0ef          	jal	100001b4 <is_own_echo>
10003b86:	a60511e3          	bnez	a0,100035e8 <main+0xb30>
10003b8a:	2c040e23          	sb	zero,732(s0)
            if (sub == SUB_LEARN) chase_learn_begin();
10003b8e:	4785                	li	a5,1
10003b90:	00f49563          	bne	s1,a5,10003b9a <main+0x10e2>
10003b94:	95bfd0ef          	jal	100014ee <chase_learn_begin>
10003b98:	bc81                	j	100035e8 <main+0xb30>
            else                  chase_disable();
10003b9a:	99bfd0ef          	jal	10001534 <chase_disable>
10003b9e:	b4a9                	j	100035e8 <main+0xb30>
    if (cmd != (uint8_t)~key || key > 0x1FU) return;
10003ba0:	fff4c793          	not	a5,s1
10003ba4:	0ff7f793          	zext.b	a5,a5
10003ba8:	a4f710e3          	bne	a4,a5,100035e8 <main+0xb30>
10003bac:	47fd                	li	a5,31
10003bae:	a297ede3          	bltu	a5,s1,100035e8 <main+0xb30>
    if (is_own_echo(key, press)) return;
10003bb2:	5582                	lw	a1,32(sp)
10003bb4:	8526                	mv	a0,s1
10003bb6:	dfefc0ef          	jal	100001b4 <is_own_echo>
10003bba:	a20517e3          	bnez	a0,100035e8 <main+0xb30>
10003bbe:	4014                	lw	a3,0(s0)
10003bc0:	2c040e23          	sb	zero,732(s0)
    return s == LAMP_SEQ ? LAMP_STANDBY : s;
10003bc4:	4791                	li	a5,4
10003bc6:	00f69363          	bne	a3,a5,10003bcc <main+0x1114>
10003bca:	468d                	li	a3,3
10003bcc:	c836                	sw	a3,16(sp)
    lamp_seq_abort();
10003bce:	d2efc0ef          	jal	100000fc <lamp_seq_abort>
    key_apply(key, press);
10003bd2:	5582                	lw	a1,32(sp)
10003bd4:	8526                	mv	a0,s1
10003bd6:	a66fe0ef          	jal	10001e3c <key_apply>
void lamp_led_remote(void) { ir_flag = 1;  ir_t = NOW(); }
10003bda:	4785                	li	a5,1
10003bdc:	50f40623          	sb	a5,1292(s0)
10003be0:	441c                	lw	a5,8(s0)
    if (press != PRESS_LONG && (is_brightness_key(key) || (key >= 0x18U && key <= 0x1DU)))
10003be2:	5702                	lw	a4,32(sp)
10003be4:	50f42823          	sw	a5,1296(s0)
10003be8:	4789                	li	a5,2
10003bea:	00f70f63          	beq	a4,a5,10003c08 <main+0x1150>
10003bee:	01a4f713          	andi	a4,s1,26
10003bf2:	46c2                	lw	a3,16(sp)
10003bf4:	00f70863          	beq	a4,a5,10003c04 <main+0x114c>
10003bf8:	14a1                	addi	s1,s1,-24
10003bfa:	0ff4f493          	zext.b	s1,s1
10003bfe:	4795                	li	a5,5
10003c00:	0097e463          	bltu	a5,s1,10003c08 <main+0x1150>
        lamp_restore(prev);                             /* 밝기 키 : 표시 없이 */
10003c04:	8536                	mv	a0,a3
10003c06:	b785                	j	10003b66 <main+0x10ae>
        lamp_seq_start(SEQ_ACK, 0);
10003c08:	4581                	li	a1,0
10003c0a:	4509                	li	a0,2
10003c0c:	b0efd0ef          	jal	10000f1a <lamp_seq_start>
10003c10:	bae1                	j	100035e8 <main+0xb30>
        else if (m->has_app)
10003c12:	57b2                	lw	a5,44(sp)
10003c14:	9c078ae3          	beqz	a5,100035e8 <main+0xb30>
    uint8_t  op = (uint8_t)(code >> 16);
10003c18:	47c2                	lw	a5,16(sp)
    if (op < OP_SENS || op > OP_FADE || !value_ok(op, v)) return;
10003c1a:	4695                	li	a3,5
    uint8_t  op = (uint8_t)(code >> 16);
10003c1c:	0107d493          	srli	s1,a5,0x10
10003c20:	0ff4f793          	zext.b	a5,s1
    if (op < OP_SENS || op > OP_FADE || !value_ok(op, v)) return;
10003c24:	ffe78713          	addi	a4,a5,-2
10003c28:	0ff77713          	zext.b	a4,a4
10003c2c:	9ae6eee3          	bltu	a3,a4,100035e8 <main+0xb30>
    uint32_t v = code & 0xFFFFU;
10003c30:	01015703          	lhu	a4,16(sp)
    if (op < OP_SENS || op > OP_FADE || !value_ok(op, v)) return;
10003c34:	853e                	mv	a0,a5
10003c36:	ca3e                	sw	a5,20(sp)
10003c38:	85ba                	mv	a1,a4
    uint32_t v = code & 0xFFFFU;
10003c3a:	c83a                	sw	a4,16(sp)
    if (op < OP_SENS || op > OP_FADE || !value_ok(op, v)) return;
10003c3c:	fb6fc0ef          	jal	100003f2 <value_ok>
10003c40:	9a0504e3          	beqz	a0,100035e8 <main+0xb30>
    if (seq == applied_seq) return;                 /* 폰에게서 직접 받아 이미 적용함 */
10003c44:	4b442703          	lw	a4,1204(s0)
10003c48:	5792                	lw	a5,36(sp)
10003c4a:	98f70fe3          	beq	a4,a5,100035e8 <main+0xb30>
    setting_apply(op, v);
10003c4e:	47d2                	lw	a5,20(sp)
10003c50:	45c2                	lw	a1,16(sp)
    sync_tx.active = 0;
10003c52:	2c040e23          	sb	zero,732(s0)
10003c56:	853e                	mv	a0,a5
10003c58:	90dfd0ef          	jal	10001564 <setting_apply>
    applied_seq = seq;
10003c5c:	5792                	lw	a5,36(sp)
    log_printf("[%d] BLE GRP op:%x val:%d seq:%x\n", NOW() / 1000U, op, v, seq);
10003c5e:	440c                	lw	a1,8(s0)
10003c60:	46c2                	lw	a3,16(sp)
    applied_seq = seq;
10003c62:	4af42a23          	sw	a5,1204(s0)
    log_printf("[%d] BLE GRP op:%x val:%d seq:%x\n", NOW() / 1000U, op, v, seq);
10003c66:	873e                	mv	a4,a5
10003c68:	3e800793          	li	a5,1000
10003c6c:	02f5d5b3          	divu	a1,a1,a5
10003c70:	10007537          	lui	a0,0x10007
10003c74:	0ff4f613          	zext.b	a2,s1
10003c78:	a0450513          	addi	a0,a0,-1532 # 10006a04 <sens.7+0x4b4>
10003c7c:	dc7fd0ef          	jal	10001a42 <log_printf>
10003c80:	b2a5                	j	100035e8 <main+0xb30>
    frame_fill(tx_motion, m->group, m->id, m->type, m->data, 0);
10003c82:	4742                	lw	a4,16(sp)
10003c84:	4672                	lw	a2,28(sp)
10003c86:	45d2                	lw	a1,20(sp)
10003c88:	4c840513          	addi	a0,s0,1224
10003c8c:	4781                	li	a5,0
10003c8e:	86a6                	mv	a3,s1
10003c90:	ae6fd0ef          	jal	10000f76 <frame_fill>
    frame_send(tx_motion);
10003c94:	200027b7          	lui	a5,0x20002
10003c98:	19c78513          	addi	a0,a5,412 # 2000219c <tx_motion>
    tx_motion[24] = 0;                              /* 중계 프레임에는 순번 표시를 남기지 않음 */
10003c9c:	4e040023          	sb	zero,1248(s0)
    frame_send(tx_motion);
10003ca0:	9f5fd0ef          	jal	10001694 <frame_send>
    if (m->type == 0) return;
10003ca4:	940482e3          	beqz	s1,100035e8 <main+0xb30>
    resend_start(&rs_motion, 40);
10003ca8:	200007b7          	lui	a5,0x20000
10003cac:	0c078793          	addi	a5,a5,192 # 200000c0 <floor_hold>
10003cb0:	05c78513          	addi	a0,a5,92
10003cb4:	02800593          	li	a1,40
10003cb8:	ce3e                	sw	a5,28(sp)
10003cba:	e2afc0ef          	jal	100002e4 <resend_start>
    if (cfg.group != m->group) return;
10003cbe:	02244783          	lbu	a5,34(s0)
10003cc2:	4752                	lw	a4,20(sp)
10003cc4:	92e792e3          	bne	a5,a4,100035e8 <main+0xb30>
    if (m->type == PKT_MOTION)
10003cc8:	4789                	li	a5,2
10003cca:	08f49863          	bne	s1,a5,10003d5a <main+0x12a2>
}

void chase_motion_from_group(uint32_t data)
{
    uint32_t mark = data >> 24, org = (data >> 16) & 0xFFU, chk = (org ^ 0x3CU) & 0xFFU;
10003cce:	47c2                	lw	a5,16(sp)

    if (mark == WAVE_MARK && (data & 0xFFFFU) == ((chk << 8) | chk) && active() && org != 0U) {
10003cd0:	0c500713          	li	a4,197
    uint32_t mark = data >> 24, org = (data >> 16) & 0xFFU, chk = (org ^ 0x3CU) & 0xFFU;
10003cd4:	83e1                	srli	a5,a5,0x18
    if (mark == WAVE_MARK && (data & 0xFFFFU) == ((chk << 8) | chk) && active() && org != 0U) {
10003cd6:	06e79763          	bne	a5,a4,10003d44 <main+0x128c>
    uint32_t mark = data >> 24, org = (data >> 16) & 0xFFU, chk = (org ^ 0x3CU) & 0xFFU;
10003cda:	47c2                	lw	a5,16(sp)
    if (mark == WAVE_MARK && (data & 0xFFFFU) == ((chk << 8) | chk) && active() && org != 0U) {
10003cdc:	10100613          	li	a2,257
10003ce0:	01015683          	lhu	a3,16(sp)
    uint32_t mark = data >> 24, org = (data >> 16) & 0xFFU, chk = (org ^ 0x3CU) & 0xFFU;
10003ce4:	83c1                	srli	a5,a5,0x10
10003ce6:	0ff7f793          	zext.b	a5,a5
10003cea:	03c7c713          	xori	a4,a5,60
    if (mark == WAVE_MARK && (data & 0xFFFFU) == ((chk << 8) | chk) && active() && org != 0U) {
10003cee:	02c70733          	mul	a4,a4,a2
10003cf2:	04e69963          	bne	a3,a4,10003d44 <main+0x128c>
static uint8_t active(void) { return (cfg.flags & FL_CHASE) && my_pos() != 0; }
10003cf6:	01144703          	lbu	a4,17(s0)
10003cfa:	02077693          	andi	a3,a4,32
10003cfe:	c2b9                	beqz	a3,10003d44 <main+0x128c>
static uint8_t my_pos(void) { return cfg.flags & FL_POS; }
10003d00:	8b7d                	andi	a4,a4,31
static uint8_t active(void) { return (cfg.flags & FL_CHASE) && my_pos() != 0; }
10003d02:	c329                	beqz	a4,10003d44 <main+0x128c>
    if (mark == WAVE_MARK && (data & 0xFFFFU) == ((chk << 8) | chk) && active() && org != 0U) {
10003d04:	c3a1                	beqz	a5,10003d44 <main+0x128c>
        uint32_t me = my_pos();
        uint32_t steps = org > me ? org - me : me - org;
10003d06:	40e786b3          	sub	a3,a5,a4
10003d0a:	00f76663          	bltu	a4,a5,10003d16 <main+0x125e>
10003d0e:	40f706b3          	sub	a3,a4,a5
        if (steps) {
10003d12:	02f70963          	beq	a4,a5,10003d44 <main+0x128c>
            uint32_t due = NOW() + MS2US(steps * CHASE_STEP_MS);
10003d16:	000497b7          	lui	a5,0x49
10003d1a:	3e078793          	addi	a5,a5,992 # 493e0 <__ROM_SIZE+0x93e0>
10003d1e:	02f687b3          	mul	a5,a3,a5
10003d22:	4418                	lw	a4,8(s0)
10003d24:	97ba                	add	a5,a5,a4
            if (!on_pending || (int32_t)(due - on_due) < 0) {
10003d26:	42544703          	lbu	a4,1061(s0)
10003d2a:	c719                	beqz	a4,10003d38 <main+0x1280>
10003d2c:	68042703          	lw	a4,1664(s0)
10003d30:	40e78733          	sub	a4,a5,a4
10003d34:	8a075ae3          	bgez	a4,100035e8 <main+0xb30>
                on_due = due;
10003d38:	68f42023          	sw	a5,1664(s0)
                on_pending = 1;
10003d3c:	4785                	li	a5,1
10003d3e:	42f402a3          	sb	a5,1061(s0)
10003d42:	b05d                	j	100035e8 <main+0xb30>
            }
            return;
        }
    }
    if (lamp_motion_allowed()) lamp_on_by_motion();     /* 순차 꺼짐 / 번호 없음 → 바로 */
10003d44:	b80fc0ef          	jal	100000c4 <lamp_motion_allowed>
10003d48:	8a0500e3          	beqz	a0,100035e8 <main+0xb30>
void dev_radar_floor_speed(uint32_t n) { floor_hold = n; }
10003d4c:	4772                	lw	a4,28(sp)
10003d4e:	47a1                	li	a5,8
10003d50:	c31c                	sw	a5,0(a4)
    go_on();
10003d52:	b61fc0ef          	jal	100008b2 <go_on>
}
10003d56:	893ff06f          	j	100035e8 <main+0xb30>
    else if (m->type == PKT_SYNC && !sync_tx.active)    /* 내가 동기화 중이면 이전 값에 덮이지 않게 무시 */
10003d5a:	4715                	li	a4,5
10003d5c:	88e496e3          	bne	s1,a4,100035e8 <main+0xb30>
10003d60:	2dc44703          	lbu	a4,732(s0)
10003d64:	880712e3          	bnez	a4,100035e8 <main+0xb30>
    cfg.hold_ms     = value_of(k_hold_code, COUNT(k_hold_code), d >> 28, cfg.hold_ms);
10003d68:	47c2                	lw	a5,16(sp)
10003d6a:	10006737          	lui	a4,0x10006
10003d6e:	4c14                	lw	a3,24(s0)
10003d70:	14c70493          	addi	s1,a4,332 # 1000614c <hold.8>
10003d74:	01c7d613          	srli	a2,a5,0x1c
10003d78:	45a5                	li	a1,9
10003d7a:	2bc48513          	addi	a0,s1,700
10003d7e:	dc6fc0ef          	jal	10000344 <value_of>
    cfg.on_pct      = (uint8_t)value_of(k_on_code, COUNT(k_on_code), (d >> 24) & 0xFU, cfg.on_pct);
10003d82:	47c2                	lw	a5,16(sp)
10003d84:	01244683          	lbu	a3,18(s0)
    cfg.hold_ms     = value_of(k_hold_code, COUNT(k_hold_code), d >> 28, cfg.hold_ms);
10003d88:	cc08                	sw	a0,24(s0)
    cfg.on_pct      = (uint8_t)value_of(k_on_code, COUNT(k_on_code), (d >> 24) & 0xFU, cfg.on_pct);
10003d8a:	0187d613          	srli	a2,a5,0x18
10003d8e:	4789                	li	a5,2
10003d90:	85be                	mv	a1,a5
10003d92:	8a3d                	andi	a2,a2,15
10003d94:	30448513          	addi	a0,s1,772
10003d98:	dacfc0ef          	jal	10000344 <value_of>
    cfg.standby_pct = (uint8_t)value_of(k_stby_code, COUNT(k_stby_code), (d >> 20) & 0xFU, cfg.standby_pct);
10003d9c:	47c2                	lw	a5,16(sp)
10003d9e:	01344683          	lbu	a3,19(s0)
    cfg.on_pct      = (uint8_t)value_of(k_on_code, COUNT(k_on_code), (d >> 24) & 0xFU, cfg.on_pct);
10003da2:	00a40923          	sb	a0,18(s0)
    cfg.standby_pct = (uint8_t)value_of(k_stby_code, COUNT(k_stby_code), (d >> 20) & 0xFU, cfg.standby_pct);
10003da6:	0147d613          	srli	a2,a5,0x14
10003daa:	8a3d                	andi	a2,a2,15
10003dac:	4591                	li	a1,4
10003dae:	31448513          	addi	a0,s1,788
10003db2:	d92fc0ef          	jal	10000344 <value_of>
    cfg.sens        = value_of(k_sens_code, COUNT(k_sens_code), (d >> 16) & 0xFU, cfg.sens);
10003db6:	47c2                	lw	a5,16(sp)
10003db8:	4854                	lw	a3,20(s0)
    cfg.standby_pct = (uint8_t)value_of(k_stby_code, COUNT(k_stby_code), (d >> 20) & 0xFU, cfg.standby_pct);
10003dba:	00a409a3          	sb	a0,19(s0)
    cfg.sens        = value_of(k_sens_code, COUNT(k_sens_code), (d >> 16) & 0xFU, cfg.sens);
10003dbe:	0107d613          	srli	a2,a5,0x10
10003dc2:	8a3d                	andi	a2,a2,15
10003dc4:	459d                	li	a1,7
10003dc6:	33448513          	addi	a0,s1,820
10003dca:	d7afc0ef          	jal	10000344 <value_of>
    cfg.lux_mv      = (uint16_t)value_of(k_lux_code, COUNT(k_lux_code), (d >> 12) & 0xFU, cfg.lux_mv);
10003dce:	47c2                	lw	a5,16(sp)
10003dd0:	02045683          	lhu	a3,32(s0)
    cfg.sens        = value_of(k_sens_code, COUNT(k_sens_code), (d >> 16) & 0xFU, cfg.sens);
10003dd4:	c848                	sw	a0,20(s0)
    cfg.lux_mv      = (uint16_t)value_of(k_lux_code, COUNT(k_lux_code), (d >> 12) & 0xFU, cfg.lux_mv);
10003dd6:	00c7d613          	srli	a2,a5,0xc
10003dda:	8a3d                	andi	a2,a2,15
10003ddc:	4591                	li	a1,4
10003dde:	36c48513          	addi	a0,s1,876
10003de2:	d62fc0ef          	jal	10000344 <value_of>
10003de6:	02a41023          	sh	a0,32(s0)
    settings_save();                                /* 바뀐 것이 있을 때 한 번만 */
10003dea:	e32fd0ef          	jal	1000141c <settings_save>
}
10003dee:	ffaff06f          	j	100035e8 <main+0xb30>
    if (ELAPSED(sync_tx.t0, SYNC_PERIOD_US)) {      /* 새 묶음 : 지금 설정을 새 ID 로 */
10003df2:	2e042783          	lw	a5,736(s0)
10003df6:	4418                	lw	a4,8(s0)
10003df8:	8f1d                	sub	a4,a4,a5
10003dfa:	009897b7          	lui	a5,0x989
10003dfe:	67f78793          	addi	a5,a5,1663 # 98967f <__ROM_SIZE+0x94967f>
10003e02:	0ae7fc63          	bgeu	a5,a4,10003eba <main+0x1402>
        frame_fill(tx_sync, cfg.group, new_id(PKT_SYNC), PKT_SYNC, sync_pack(), 0);
10003e06:	4515                	li	a0,5
10003e08:	ce1a                	sw	t1,28(sp)
10003e0a:	ca0fc0ef          	jal	100002aa <new_id>
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
10003e0e:	100067b7          	lui	a5,0x10006
10003e12:	4c10                	lw	a2,24(s0)
10003e14:	14c78493          	addi	s1,a5,332 # 1000614c <hold.8>
        frame_fill(tx_sync, cfg.group, new_id(PKT_SYNC), PKT_SYNC, sync_pack(), 0);
10003e18:	c82a                	sw	a0,16(sp)
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
10003e1a:	45a5                	li	a1,9
10003e1c:	2bc48513          	addi	a0,s1,700
10003e20:	d0afc0ef          	jal	1000032a <code_of>
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
10003e24:	01244603          	lbu	a2,18(s0)
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
10003e28:	ca2a                	sw	a0,20(sp)
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
10003e2a:	4589                	li	a1,2
10003e2c:	30448513          	addi	a0,s1,772
10003e30:	cfafc0ef          	jal	1000032a <code_of>
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
10003e34:	47d2                	lw	a5,20(sp)
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
10003e36:	01344603          	lbu	a2,19(s0)
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
10003e3a:	0562                	slli	a0,a0,0x18
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
10003e3c:	07f2                	slli	a5,a5,0x1c
10003e3e:	8fc9                	or	a5,a5,a0
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
10003e40:	4591                	li	a1,4
10003e42:	31448513          	addi	a0,s1,788
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
10003e46:	ca3e                	sw	a5,20(sp)
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
10003e48:	ce2fc0ef          	jal	1000032a <code_of>
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
10003e4c:	47d2                	lw	a5,20(sp)
           (code_of(k_sens_code, COUNT(k_sens_code), cfg.sens)        << 16) |
10003e4e:	4850                	lw	a2,20(s0)
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
10003e50:	0552                	slli	a0,a0,0x14
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
10003e52:	8fc9                	or	a5,a5,a0
           (code_of(k_sens_code, COUNT(k_sens_code), cfg.sens)        << 16) |
10003e54:	459d                	li	a1,7
10003e56:	33448513          	addi	a0,s1,820
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
10003e5a:	ca3e                	sw	a5,20(sp)
           (code_of(k_sens_code, COUNT(k_sens_code), cfg.sens)        << 16) |
10003e5c:	ccefc0ef          	jal	1000032a <code_of>
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
10003e60:	47d2                	lw	a5,20(sp)
           (code_of(k_lux_code,  COUNT(k_lux_code),  cfg.lux_mv)      << 12);
10003e62:	02045603          	lhu	a2,32(s0)
           (code_of(k_sens_code, COUNT(k_sens_code), cfg.sens)        << 16) |
10003e66:	01051693          	slli	a3,a0,0x10
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
10003e6a:	8edd                	or	a3,a3,a5
           (code_of(k_lux_code,  COUNT(k_lux_code),  cfg.lux_mv)      << 12);
10003e6c:	4591                	li	a1,4
10003e6e:	36c48513          	addi	a0,s1,876
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
10003e72:	ca36                	sw	a3,20(sp)
           (code_of(k_lux_code,  COUNT(k_lux_code),  cfg.lux_mv)      << 12);
10003e74:	cb6fc0ef          	jal	1000032a <code_of>
        frame_fill(tx_sync, cfg.group, new_id(PKT_SYNC), PKT_SYNC, sync_pack(), 0);
10003e78:	46d2                	lw	a3,20(sp)
10003e7a:	4372                	lw	t1,28(sp)
10003e7c:	4642                	lw	a2,16(sp)
           (code_of(k_lux_code,  COUNT(k_lux_code),  cfg.lux_mv)      << 12);
10003e7e:	00c51713          	slli	a4,a0,0xc
        frame_fill(tx_sync, cfg.group, new_id(PKT_SYNC), PKT_SYNC, sync_pack(), 0);
10003e82:	8f55                	or	a4,a4,a3
10003e84:	68840513          	addi	a0,s0,1672
10003e88:	4781                	li	a5,0
10003e8a:	4695                	li	a3,5
10003e8c:	859a                	mv	a1,t1
10003e8e:	8e8fd0ef          	jal	10000f76 <frame_fill>
        frame_send(tx_sync);
10003e92:	200027b7          	lui	a5,0x20002
10003e96:	35c78513          	addi	a0,a5,860 # 2000235c <tx_sync>
10003e9a:	ffafd0ef          	jal	10001694 <frame_send>
        sync_tx.t0 = NOW();
10003e9e:	441c                	lw	a5,8(s0)
        if (++sync_tx.count >= SYNC_COUNT) {
10003ea0:	03b00713          	li	a4,59
        sync_tx.t0 = NOW();
10003ea4:	2ef42023          	sw	a5,736(s0)
        if (++sync_tx.count >= SYNC_COUNT) {
10003ea8:	2dd44783          	lbu	a5,733(s0)
10003eac:	0785                	addi	a5,a5,1
10003eae:	0ff7f793          	zext.b	a5,a5
10003eb2:	04f76063          	bltu	a4,a5,10003ef2 <main+0x143a>
10003eb6:	2cf40ea3          	sb	a5,733(s0)
    if (sync_tx.count % 10U && ELAPSED(sync_tx.fast_t0, SYNC_FAST_US)) {    /* 묶음 안 반복 */
10003eba:	2dd44783          	lbu	a5,733(s0)
10003ebe:	4729                	li	a4,10
10003ec0:	02e7f733          	remu	a4,a5,a4
10003ec4:	f6070b63          	beqz	a4,1000363a <main+0xb82>
10003ec8:	4410                	lw	a2,8(s0)
10003eca:	2e442683          	lw	a3,740(s0)
10003ece:	6715                	lui	a4,0x5
10003ed0:	e1f70713          	addi	a4,a4,-481 # 4e1f <__RAM_SIZE+0xe1f>
10003ed4:	40d606b3          	sub	a3,a2,a3
10003ed8:	f6d77163          	bgeu	a4,a3,1000363a <main+0xb82>
        sync_tx.count++;
10003edc:	0785                	addi	a5,a5,1
        frame_send(tx_sync);
10003ede:	68840513          	addi	a0,s0,1672
        sync_tx.count++;
10003ee2:	2cf40ea3          	sb	a5,733(s0)
        sync_tx.fast_t0 = NOW();
10003ee6:	2ec42223          	sw	a2,740(s0)
        frame_send(tx_sync);
10003eea:	faafd0ef          	jal	10001694 <frame_send>
10003eee:	f4cff06f          	j	1000363a <main+0xb82>
            sync_tx.active = 0;
10003ef2:	2c041e23          	sh	zero,732(s0)
10003ef6:	b7d1                	j	10003eba <main+0x1402>
    if (have_bad && memcmp(m, seen_bad, MSG_LEN) == 0) return;
10003ef8:	50444783          	lbu	a5,1284(s0)
10003efc:	cb89                	beqz	a5,10003f0e <main+0x1456>
10003efe:	4661                	li	a2,24
10003f00:	52040593          	addi	a1,s0,1312
10003f04:	0088                	addi	a0,sp,64
10003f06:	104020ef          	jal	1000600a <memcmp>
10003f0a:	f6050463          	beqz	a0,10003672 <main+0xbba>
    if (m[0] == TYPE_CMD) command(m);
10003f0e:	04014703          	lbu	a4,64(sp)
10003f12:	47c1                	li	a5,16
10003f14:	0088                	addi	a0,sp,64
10003f16:	00f71663          	bne	a4,a5,10003f22 <main+0x146a>
10003f1a:	be0fe0ef          	jal	100022fa <command>
10003f1e:	f54ff06f          	j	10003672 <main+0xbba>
    else                  registration(m);
10003f22:	e58fe0ef          	jal	1000257a <registration>
10003f26:	f4cff06f          	j	10003672 <main+0xbba>
    if (tx_now && !ELAPSED(tx_t, (uint32_t)BLE_STATUS_MIN_MS * 1000U)) return;
10003f2a:	00031737          	lui	a4,0x31
10003f2e:	d3f70713          	addi	a4,a4,-705 # 30d3f <hal_clock.c.a748d34d+0x15107>
10003f32:	09d0006f          	j	100047ce <main+0x1d16>
    while (p < (const volatile uint32_t *)__StackTop && *p == PAINT) p++;
10003f36:	0611                	addi	a2,a2,4
10003f38:	fe4ff06f          	j	1000371c <main+0xc64>
    if (!started || ELAPSED(t0, (grp_busy ? BUSY_PERIOD_US : PERIOD_MIN_US) + jitter)) {
10003f3c:	000317b7          	lui	a5,0x31
10003f40:	d4078793          	addi	a5,a5,-704 # 30d40 <hal_clock.c.a748d34d+0x15108>
10003f44:	b219                	j	1000384a <main+0xd92>
    return ELAPSED(t0, WINDOW_US) ? group_channel : BLE_RF_CH37;
10003f46:	67a9                	lui	a5,0xa
10003f48:	c3f78793          	addi	a5,a5,-961 # 9c3f <chase.c.4ec13a54+0x4c9>
10003f4c:	92e7f1e3          	bgeu	a5,a4,1000386e <main+0xdb6>
    rf_private2g4_rx_start(ble_rx_channel(rf_cfg.channel));    /* ★ 수신 다시 켜기 */
10003f50:	75b010ef          	jal	10005eaa <rf_private2g4_rx_start>
    if (frames != rf_rx_frames) {
10003f54:	6d042783          	lw	a5,1744(s0)
10003f58:	6d442703          	lw	a4,1748(s0)
10003f5c:	00f70963          	beq	a4,a5,10003f6e <main+0x14b6>
        frames = rf_rx_frames;
10003f60:	68040793          	addi	a5,s0,1664
10003f64:	4bb8                	lw	a4,80(a5)
10003f66:	cbf8                	sw	a4,84(a5)
        rf_alive_t = NOW();
10003f68:	441c                	lw	a5,8(s0)
10003f6a:	42f42823          	sw	a5,1072(s0)
    if (!rf_2g4_txrx_is_idle() || ELAPSED(sample_t, 20000U))
10003f6e:	76b010ef          	jal	10005ed8 <rf_2g4_txrx_is_idle>
10003f72:	441c                	lw	a5,8(s0)
10003f74:	c911                	beqz	a0,10003f88 <main+0x14d0>
10003f76:	6d842683          	lw	a3,1752(s0)
10003f7a:	6715                	lui	a4,0x5
10003f7c:	e1f70713          	addi	a4,a4,-481 # 4e1f <__RAM_SIZE+0xe1f>
10003f80:	40d786b3          	sub	a3,a5,a3
10003f84:	00d77463          	bgeu	a4,a3,10003f8c <main+0x14d4>
        idle_t = NOW();
10003f88:	6cf42e23          	sw	a5,1756(s0)
    if (ELAPSED(idle_t, MS2US(RF_WD_IDLE_MS)) && ELAPSED(kick_t, MS2US(RF_WD_MIN_MS))) {
10003f8c:	6dc42683          	lw	a3,1756(s0)
10003f90:	6761                	lui	a4,0x18
    sample_t = NOW();
10003f92:	6cf42c23          	sw	a5,1752(s0)
    if (ELAPSED(idle_t, MS2US(RF_WD_IDLE_MS)) && ELAPSED(kick_t, MS2US(RF_WD_MIN_MS))) {
10003f96:	40d786b3          	sub	a3,a5,a3
10003f9a:	69f70713          	addi	a4,a4,1695 # 1869f <driver_uart.c.5022cec2+0x173a>
10003f9e:	4cd77c63          	bgeu	a4,a3,10004476 <main+0x19be>
10003fa2:	6e042683          	lw	a3,1760(s0)
10003fa6:	0007a737          	lui	a4,0x7a
10003faa:	11f70713          	addi	a4,a4,287 # 7a11f <__ROM_SIZE+0x3a11f>
10003fae:	40d786b3          	sub	a3,a5,a3
10003fb2:	4cd77263          	bgeu	a4,a3,10004476 <main+0x19be>
        kick_t = idle_t = NOW();
10003fb6:	68040713          	addi	a4,s0,1664
        wd_idle_n++;
10003fba:	5370                	lw	a2,100(a4)
        kick_t = idle_t = NOW();
10003fbc:	cf7c                	sw	a5,92(a4)
10003fbe:	d33c                	sw	a5,96(a4)
        wd_idle_n++;
10003fc0:	0605                	addi	a2,a2,1
10003fc2:	d370                	sw	a2,100(a4)
        if (wd_idle_n <= 20U || wd_idle_n % 50U == 0U)
10003fc4:	4751                	li	a4,20
10003fc6:	00c77763          	bgeu	a4,a2,10003fd4 <main+0x151c>
10003fca:	03200713          	li	a4,50
10003fce:	02e67733          	remu	a4,a2,a4
10003fd2:	ef09                	bnez	a4,10003fec <main+0x1534>
            log_printf("[%d] RF KICK idle n:%d rx:%d\n", NOW() / 1000U, wd_idle_n, frames);
10003fd4:	3e800593          	li	a1,1000
10003fd8:	02b7d5b3          	divu	a1,a5,a1
10003fdc:	6d442683          	lw	a3,1748(s0)
10003fe0:	10007537          	lui	a0,0x10007
10003fe4:	af850513          	addi	a0,a0,-1288 # 10006af8 <sens.7+0x5a8>
10003fe8:	a5bfd0ef          	jal	10001a42 <log_printf>
        rf_kick();
10003fec:	801fd0ef          	jal	100017ec <rf_kick>
10003ff0:	4404                	lw	s1,8(s0)
        if (ELAPSED(sum_t, 60000000U)) {
10003ff2:	6ec42703          	lw	a4,1772(s0)
10003ff6:	039387b7          	lui	a5,0x3938
10003ffa:	6ff78793          	addi	a5,a5,1791 # 39386ff <__ROM_SIZE+0x38f86ff>
10003ffe:	40e48733          	sub	a4,s1,a4
10004002:	02e7f263          	bgeu	a5,a4,10004026 <main+0x156e>
            log_printf("[%d] RFWD idle:%d quiet:%d rx:%d\n", NOW() / 1000U, wd_idle_n, wd_quiet_n, frames);
10004006:	3e800593          	li	a1,1000
1000400a:	02b4d5b3          	divu	a1,s1,a1
            sum_t = NOW();
1000400e:	68040793          	addi	a5,s0,1664
            log_printf("[%d] RFWD idle:%d quiet:%d rx:%d\n", NOW() / 1000U, wd_idle_n, wd_quiet_n, frames);
10004012:	4bf8                	lw	a4,84(a5)
10004014:	57b4                	lw	a3,104(a5)
10004016:	53f0                	lw	a2,100(a5)
10004018:	10007537          	lui	a0,0x10007
1000401c:	b1850513          	addi	a0,a0,-1256 # 10006b18 <sens.7+0x5c8>
            sum_t = NOW();
10004020:	d7e4                	sw	s1,108(a5)
            log_printf("[%d] RFWD idle:%d quiet:%d rx:%d\n", NOW() / 1000U, wd_idle_n, wd_quiet_n, frames);
10004022:	a21fd0ef          	jal	10001a42 <log_printf>
    while (hist_cnt && ELAPSED(hist[hist_head].t, HISTORY_TTL_US)) hist_pop();
10004026:	04f44783          	lbu	a5,79(s0)
1000402a:	cf91                	beqz	a5,10004046 <main+0x158e>
1000402c:	05044783          	lbu	a5,80(s0)
10004030:	078e                	slli	a5,a5,0x3
10004032:	97a2                	add	a5,a5,s0
10004034:	4bf8                	lw	a4,84(a5)
10004036:	002dc7b7          	lui	a5,0x2dc
1000403a:	6bf78793          	addi	a5,a5,1727 # 2dc6bf <__ROM_SIZE+0x29c6bf>
1000403e:	40e48733          	sub	a4,s1,a4
10004042:	44e7e963          	bltu	a5,a4,10004494 <main+0x19dc>
}

void chase_task(void)
{
    if (on_pending && (int32_t)(NOW() - on_due) >= 0) {
10004046:	42544783          	lbu	a5,1061(s0)
1000404a:	c38d                	beqz	a5,1000406c <main+0x15b4>
1000404c:	68042783          	lw	a5,1664(s0)
10004050:	40f487b3          	sub	a5,s1,a5
10004054:	0007cc63          	bltz	a5,1000406c <main+0x15b4>
        on_pending = 0;
10004058:	420402a3          	sb	zero,1061(s0)
        if (lamp_motion_allowed()) lamp_on_by_motion();
1000405c:	868fc0ef          	jal	100000c4 <lamp_motion_allowed>
10004060:	c511                	beqz	a0,1000406c <main+0x15b4>
10004062:	4742                	lw	a4,16(sp)
10004064:	47a1                	li	a5,8
10004066:	c31c                	sw	a5,0(a4)
    go_on();
10004068:	84bfc0ef          	jal	100008b2 <go_on>
    }
    if (learning) {
1000406c:	41c44783          	lbu	a5,1052(s0)
10004070:	cf81                	beqz	a5,10004088 <main+0x15d0>
        uint8_t det;
        if (ELAPSED(learn_t0, MS2US(CHASE_LEARN_MS))) { learning = 0; return; }
10004072:	42042783          	lw	a5,1056(s0)
10004076:	8c9d                	sub	s1,s1,a5
10004078:	072717b7          	lui	a5,0x7271
1000407c:	dff78793          	addi	a5,a5,-513 # 7270dff <__ROM_SIZE+0x7230dff>
10004080:	4097fd63          	bgeu	a5,s1,1000449a <main+0x19e2>
10004084:	40040e23          	sb	zero,1052(s0)
    }
}

void lamp_task(void)
{
    if (blank && ELAPSED(blank_t0, BLANK_US)) blank = 0;
10004088:	02444783          	lbu	a5,36(s0)
1000408c:	cf89                	beqz	a5,100040a6 <main+0x15ee>
1000408e:	3a842783          	lw	a5,936(s0)
10004092:	4418                	lw	a4,8(s0)
10004094:	8f1d                	sub	a4,a4,a5
10004096:	001e87b7          	lui	a5,0x1e8
1000409a:	47f78793          	addi	a5,a5,1151 # 1e847f <__ROM_SIZE+0x1a847f>
1000409e:	00e7f463          	bgeu	a5,a4,100040a6 <main+0x15ee>
100040a2:	02040223          	sb	zero,36(s0)

    switch (state) {
100040a6:	4018                	lw	a4,0(s0)
100040a8:	478d                	li	a5,3
100040aa:	4cf70463          	beq	a4,a5,10004572 <main+0x1aba>
100040ae:	4791                	li	a5,4
100040b0:	40f70f63          	beq	a4,a5,100044ce <main+0x1a16>
100040b4:	4789                	li	a5,2
100040b6:	4af70163          	beq	a4,a5,10004558 <main+0x1aa0>
    if (!fading || !ELAPSED(fade_t, FADE_TICK_US)) return;
100040ba:	39944783          	lbu	a5,921(s0)
100040be:	c3a5                	beqz	a5,1000411e <main+0x1666>
100040c0:	4414                	lw	a3,8(s0)
100040c2:	3a442703          	lw	a4,932(s0)
100040c6:	6789                	lui	a5,0x2
100040c8:	70f78793          	addi	a5,a5,1807 # 270f <__STACK_SIZE+0x230f>
100040cc:	40e68733          	sub	a4,a3,a4
100040d0:	04e7f763          	bgeu	a5,a4,1000411e <main+0x1666>
    fade_t = NOW();
100040d4:	3ad42223          	sw	a3,932(s0)
    if (cur_duty < tgt_duty)
100040d8:	39c42703          	lw	a4,924(s0)
100040dc:	3a042683          	lw	a3,928(s0)
100040e0:	4ae6fb63          	bgeu	a3,a4,10004596 <main+0x1ade>
        cur_duty = (tgt_duty - cur_duty > FADE_UP_STEP) ? cur_duty + FADE_UP_STEP : tgt_duty;
100040e4:	40d707b3          	sub	a5,a4,a3
100040e8:	03c00613          	li	a2,60
100040ec:	84ba                	mv	s1,a4
100040ee:	00f67463          	bgeu	a2,a5,100040f6 <main+0x163e>
100040f2:	00c684b3          	add	s1,a3,a2
    if (duty > LIGHT_FULL) duty = LIGHT_FULL;
100040f6:	6785                	lui	a5,0x1
100040f8:	3a942023          	sw	s1,928(s0)
100040fc:	bb878793          	addi	a5,a5,-1096 # bb8 <__STACK_SIZE+0x7b8>
10004100:	85a6                	mv	a1,s1
10004102:	0097f363          	bgeu	a5,s1,10004108 <main+0x1650>
10004106:	85be                	mv	a1,a5
    pwm_duty_set(light_pwm.pwm_CH, (uint16_t)duty);
10004108:	05c2                	slli	a1,a1,0x10
1000410a:	81c1                	srli	a1,a1,0x10
1000410c:	4511                	li	a0,4
1000410e:	ca3a                	sw	a4,20(sp)
10004110:	ea4fc0ef          	jal	100007b4 <pwm_duty_set>
    if (cur_duty == tgt_duty) fading = 0;
10004114:	4752                	lw	a4,20(sp)
10004116:	00e49463          	bne	s1,a4,1000411e <main+0x1666>
1000411a:	38040ca3          	sb	zero,921(s0)
    if (det_flag && ELAPSED(det_t, 1000000U)) det_flag = 0;
1000411e:	03044783          	lbu	a5,48(s0)
10004122:	cf81                	beqz	a5,1000413a <main+0x1682>
10004124:	585c                	lw	a5,52(s0)
10004126:	4418                	lw	a4,8(s0)
10004128:	8f1d                	sub	a4,a4,a5
1000412a:	000f47b7          	lui	a5,0xf4
1000412e:	23f78793          	addi	a5,a5,575 # f423f <__ROM_SIZE+0xb423f>
10004132:	00e7f463          	bgeu	a5,a4,1000413a <main+0x1682>
10004136:	02040823          	sb	zero,48(s0)
    if (ir_flag && ELAPSED(ir_t, MS2US(LED_IR_MS))) ir_flag = 0;
1000413a:	50c44483          	lbu	s1,1292(s0)
1000413e:	cc89                	beqz	s1,10004158 <main+0x16a0>
10004140:	51042783          	lw	a5,1296(s0)
10004144:	4418                	lw	a4,8(s0)
10004146:	8f1d                	sub	a4,a4,a5
10004148:	000317b7          	lui	a5,0x31
1000414c:	d3f78793          	addi	a5,a5,-705 # 30d3f <hal_clock.c.a748d34d+0x15107>
10004150:	00e7f563          	bgeu	a5,a4,1000415a <main+0x16a2>
10004154:	50040623          	sb	zero,1292(s0)
        cur_duty = (cur_duty - tgt_duty > FADE_DOWN_STEP) ? cur_duty - FADE_DOWN_STEP : tgt_duty;
10004158:	4481                	li	s1,0
    uint8_t on = lamp_motion_recent(LED_DET_HOLD_MS) || ir_flag;
1000415a:	12c00513          	li	a0,300
1000415e:	fb7fb0ef          	jal	10000114 <lamp_motion_recent>
10004162:	8cc9                	or	s1,s1,a0
    if (on != led_on) {
10004164:	6f044703          	lbu	a4,1776(s0)
10004168:	0ff4f493          	zext.b	s1,s1
    uint8_t on = lamp_motion_recent(LED_DET_HOLD_MS) || ir_flag;
1000416c:	009037b3          	snez	a5,s1
    if (on != led_on) {
10004170:	00f70d63          	beq	a4,a5,1000418a <main+0x16d2>
        led_on = on;
10004174:	40010737          	lui	a4,0x40010
10004178:	6ef40823          	sb	a5,1776(s0)
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | gpio_bits) : (GPIO_INOUT->GPIO_O & ~gpio_bits);
1000417c:	433c                	lw	a5,64(a4)
1000417e:	0741                	addi	a4,a4,16 # 40010010 <__StackTop+0x2000c010>
10004180:	42049563          	bnez	s1,100045aa <main+0x1af2>
10004184:	0807e793          	ori	a5,a5,128
10004188:	db1c                	sw	a5,48(a4)
    detect_filt_window(cur, energy, noise_floor);
}

void dev_radar_process(void)
{
    if (pause_req) {
1000418a:	39844783          	lbu	a5,920(s0)
1000418e:	42078163          	beqz	a5,100045b0 <main+0x1af8>
        pause_req = 0;
        running = 0;
        pause_t = NOW();
10004192:	441c                	lw	a5,8(s0)
        pause_req = 0;
10004194:	38040c23          	sb	zero,920(s0)
        running = 0;
10004198:	56040223          	sb	zero,1380(s0)
        pause_t = NOW();
1000419c:	6ef42a23          	sw	a5,1780(s0)
    if (!running && ELAPSED(pause_t, PAUSE_US)) {
        running = 1;
        timer_enable(TIMER1);
    }

    if (fifo_rd == fifo_wr) return;
100041a0:	6f844703          	lbu	a4,1784(s0)
100041a4:	6f944783          	lbu	a5,1785(s0)
100041a8:	200024b7          	lui	s1,0x20002
}
#endif

void detect_task(void)
{
    if (settling && ELAPSED(settle_t, MS2US(DETECT_BOOT_SETTLE_MS))) settling = 0;
100041ac:	56544283          	lbu	t0,1381(s0)
100041b0:	cd448493          	addi	s1,s1,-812 # 20001cd4 <state>
100041b4:	4ef70463          	beq	a4,a5,1000469c <main+0x1be4>
    {
        int32_t  x = fifo[fifo_rd];
100041b8:	6f844783          	lbu	a5,1784(s0)
        uint32_t y;
        fifo_rd = (uint8_t)((fifo_rd + 1U) % FIFO_NUM);

        y = (uint32_t)biquad(k_bq2, bq2_state, biquad(k_bq1, bq1_state, x));
100041bc:	71c40593          	addi	a1,s0,1820
100041c0:	ca16                	sw	t0,20(sp)
        int32_t  x = fifo[fifo_rd];
100041c2:	0786                	slli	a5,a5,0x1
100041c4:	97a2                	add	a5,a5,s0
100041c6:	6fc7d603          	lhu	a2,1788(a5)
        fifo_rd = (uint8_t)((fifo_rd + 1U) % FIFO_NUM);
100041ca:	6f844783          	lbu	a5,1784(s0)
100041ce:	0785                	addi	a5,a5,1
100041d0:	8bbd                	andi	a5,a5,15
100041d2:	6ef40c23          	sb	a5,1784(s0)
        y = (uint32_t)biquad(k_bq2, bq2_state, biquad(k_bq1, bq1_state, x));
100041d6:	100067b7          	lui	a5,0x10006
100041da:	14c78793          	addi	a5,a5,332 # 1000614c <hold.8>
100041de:	38c78513          	addi	a0,a5,908
100041e2:	aa8fc0ef          	jal	1000048a <biquad>
100041e6:	100067b7          	lui	a5,0x10006
100041ea:	14c78793          	addi	a5,a5,332 # 1000614c <hold.8>
100041ee:	862a                	mv	a2,a0
100041f0:	74c40593          	addi	a1,s0,1868
100041f4:	3c878513          	addi	a0,a5,968
100041f8:	a92fc0ef          	jal	1000048a <biquad>
        sum_y += y;
100041fc:	56042783          	lw	a5,1376(s0)
        win_acc += (baseline < y) ? y - baseline : baseline - y;
10004200:	55c42583          	lw	a1,1372(s0)
10004204:	42d2                	lw	t0,20(sp)
        sum_y += y;
10004206:	97aa                	add	a5,a5,a0
10004208:	56f42023          	sw	a5,1376(s0)
        win_acc += (baseline < y) ? y - baseline : baseline - y;
1000420c:	40a58633          	sub	a2,a1,a0
10004210:	00a5f463          	bgeu	a1,a0,10004218 <main+0x1760>
10004214:	40b50633          	sub	a2,a0,a1
10004218:	70048713          	addi	a4,s1,1792
1000421c:	5f74                	lw	a3,124(a4)

        if (++win_n >= WINDOW_NUM) window_end();
1000421e:	07f00513          	li	a0,127
        win_acc += (baseline < y) ? y - baseline : baseline - y;
10004222:	9636                	add	a2,a2,a3
10004224:	df70                	sw	a2,124(a4)
        if (++win_n >= WINDOW_NUM) window_end();
10004226:	78048713          	addi	a4,s1,1920
1000422a:	4314                	lw	a3,0(a4)
1000422c:	0685                	addi	a3,a3,1
1000422e:	c314                	sw	a3,0(a4)
10004230:	44d57d63          	bgeu	a0,a3,1000468a <main+0x1bd2>
    baseline = ((sum_y >> 7) + baseline) >> 1;
10004234:	839d                	srli	a5,a5,0x7
10004236:	97ae                	add	a5,a5,a1
10004238:	8385                	srli	a5,a5,0x1
1000423a:	54f4ae23          	sw	a5,1372(s1)
    if (noise_floor == NF_INIT) {
1000423e:	47c2                	lw	a5,16(sp)
    uint32_t cur = win_acc, e3 = win_e2, energy;
10004240:	4354                	lw	a3,4(a4)
    energy = win_e3 + win_e2 + win_e1 + cur;        /* 4 창 합 */
10004242:	470c                	lw	a1,8(a4)
10004244:	4758                	lw	a4,12(a4)
    if (noise_floor == NF_INIT) {
10004246:	53fc                	lw	a5,100(a5)
10004248:	01e85537          	lui	a0,0x1e85
    energy = win_e3 + win_e2 + win_e1 + cur;        /* 4 창 합 */
1000424c:	9736                	add	a4,a4,a3
1000424e:	972e                	add	a4,a4,a1
    if (noise_floor == NF_INIT) {
10004250:	80050513          	addi	a0,a0,-2048 # 1e84800 <__ROM_SIZE+0x1e44800>
    energy = win_e3 + win_e2 + win_e1 + cur;        /* 4 창 합 */
10004254:	00c70433          	add	s0,a4,a2
    if (noise_floor == NF_INIT) {
10004258:	00a79e63          	bne	a5,a0,10004274 <main+0x17bc>
        noise_floor = energy + 3000;
1000425c:	6785                	lui	a5,0x1
1000425e:	bb878793          	addi	a5,a5,-1096 # bb8 <__STACK_SIZE+0x7b8>
        if (noise_floor > NF_FIRST_LIMIT) noise_floor = NF_FIRST_CLAMP;
10004262:	00025537          	lui	a0,0x25
        noise_floor = energy + 3000;
10004266:	97a2                	add	a5,a5,s0
        if (noise_floor > NF_FIRST_LIMIT) noise_floor = NF_FIRST_CLAMP;
10004268:	9f050513          	addi	a0,a0,-1552 # 249f0 <hal_clock.c.a748d34d+0x8db8>
1000426c:	36f56a63          	bltu	a0,a5,100045e0 <main+0x1b28>
10004270:	4742                	lw	a4,16(sp)
10004272:	d37c                	sw	a5,100(a4)
    win_e3 = e3;
10004274:	78048513          	addi	a0,s1,1920
10004278:	c554                	sw	a3,12(a0)
    win_e2 = win_e1;
1000427a:	c14c                	sw	a1,4(a0)
    win_e1 = cur;
1000427c:	c510                	sw	a2,8(a0)
    if (stab_cnt == 0) {
1000427e:	4908                	lw	a0,16(a0)
    win_n = 0;
10004280:	7804a023          	sw	zero,1920(s1)
    sum_y = 0;
10004284:	5604a023          	sw	zero,1376(s1)
    win_acc = 0;
10004288:	7604ae23          	sw	zero,1916(s1)
    if (stab_cnt == 0) {
1000428c:	e511                	bnez	a0,10004298 <main+0x17e0>
        stab_tol = 1;
1000428e:	4685                	li	a3,1
10004290:	78d4aa23          	sw	a3,1940(s1)
        stab_ref = energy;
10004294:	7884ac23          	sw	s0,1944(s1)
    if (!(stab_ref < energy + stab_tol && energy < stab_tol + stab_ref)) {
10004298:	7944a683          	lw	a3,1940(s1)
1000429c:	7984a583          	lw	a1,1944(s1)
100042a0:	00d40333          	add	t1,s0,a3
100042a4:	0065f563          	bgeu	a1,t1,100042ae <main+0x17f6>
100042a8:	96ae                	add	a3,a3,a1
100042aa:	32d46f63          	bltu	s0,a3,100045e8 <main+0x1b30>
    stab_cnt = 0;
100042ae:	7804a823          	sw	zero,1936(s1)
    stab_sum = 0;
100042b2:	7804ae23          	sw	zero,1948(s1)
    if (settling) return;
100042b6:	3e029563          	bnez	t0,100046a0 <main+0x1be8>
    win_thr = (noise_floor + (VERIFY_FILT_X16 >= 16 ? cfg.sens : (cfg.sens >> 4) * VERIFY_FILT_X16)) / 4U;
100042ba:	48d4                	lw	a3,20(s1)
100042bc:	45a9                	li	a1,10
100042be:	8291                	srli	a3,a3,0x4
100042c0:	02b686b3          	mul	a3,a3,a1
100042c4:	96be                	add	a3,a3,a5
100042c6:	8289                	srli	a3,a3,0x2
100042c8:	7ad4a023          	sw	a3,1952(s1)
    if (window_energy > win_thr) filt_mark();
100042cc:	00c6f663          	bgeu	a3,a2,100042d8 <main+0x1820>
100042d0:	c83e                	sw	a5,16(sp)
100042d2:	8a8fc0ef          	jal	1000037a <filt_mark>
100042d6:	47c2                	lw	a5,16(sp)
    diag_thr = noise_floor + cfg.sens;
100042d8:	48d4                	lw	a3,20(s1)
    diag_energy = energy4;
100042da:	48048613          	addi	a2,s1,1152
100042de:	c220                	sw	s0,64(a2)
    diag_thr = noise_floor + cfg.sens;
100042e0:	96be                	add	a3,a3,a5
100042e2:	c274                	sw	a3,68(a2)
    diag_floor = noise_floor;
100042e4:	78048613          	addi	a2,s1,1920
100042e8:	d25c                	sw	a5,36(a2)
    if (energy4 > diag_max) diag_max = energy4;
100042ea:	561c                	lw	a5,40(a2)
100042ec:	0087f463          	bgeu	a5,s0,100042f4 <main+0x183c>
100042f0:	7a84a423          	sw	s0,1960(s1)
    if (!(noise_floor + cfg.sens < energy4)) return;       /* V1.2 판정 */
100042f4:	0086f463          	bgeu	a3,s0,100042fc <main+0x1844>
    filt_mark();
100042f8:	882fc0ef          	jal	1000037a <filt_mark>
    if (filt_hit && ELAPSED(filt_hit_t, FILT_KEEP_US)) filt_hit = 0;
100042fc:	2e84c783          	lbu	a5,744(s1)
10004300:	cf89                	beqz	a5,1000431a <main+0x1862>
10004302:	2ec4a783          	lw	a5,748(s1)
10004306:	4498                	lw	a4,8(s1)
10004308:	8f1d                	sub	a4,a4,a5
1000430a:	000f47b7          	lui	a5,0xf4
1000430e:	23f78793          	addi	a5,a5,575 # f423f <__ROM_SIZE+0xb423f>
10004312:	00e7f463          	bgeu	a5,a4,1000431a <main+0x1862>
10004316:	2e048423          	sb	zero,744(s1)
    if (cfg.sens == sens_applied) return;
1000431a:	48c8                	lw	a0,20(s1)
1000431c:	5684a783          	lw	a5,1384(s1)
10004320:	04f50e63          	beq	a0,a5,1000437c <main+0x18c4>
    if (retry_pending && !ELAPSED(retry_t, 5000000U)) return;
10004324:	7ac4c783          	lbu	a5,1964(s1)
10004328:	cb99                	beqz	a5,1000433e <main+0x1886>
1000432a:	7b04a783          	lw	a5,1968(s1)
1000432e:	4498                	lw	a4,8(s1)
10004330:	8f1d                	sub	a4,a4,a5
10004332:	004c57b7          	lui	a5,0x4c5
10004336:	b3f78793          	addi	a5,a5,-1217 # 4c4b3f <__ROM_SIZE+0x484b3f>
1000433a:	04e7f163          	bgeu	a5,a4,1000437c <main+0x18c4>
1000433e:	400007b7          	lui	a5,0x40000
10004342:	5721                	li	a4,-24
10004344:	10e78023          	sb	a4,256(a5) # 40000100 <__StackTop+0x1fffc100>
    fail = at10_set_threshold(cfg.sens);
10004348:	d42fe0ef          	jal	1000288a <at10_set_threshold>
1000434c:	c82a                	sw	a0,16(sp)
    at10_soft_reset();
1000434e:	d8cfe0ef          	jal	100028da <at10_soft_reset>
    hal_clock_time_run();
10004352:	eaefc0ef          	jal	10000a00 <hal_clock_time_run>
10004356:	449c                	lw	a5,8(s1)
    if (fail) {
10004358:	45c2                	lw	a1,16(sp)
    ignore = 1;
1000435a:	4705                	li	a4,1
1000435c:	56e48623          	sb	a4,1388(s1)
    ignore_t = NOW();
10004360:	56f4a823          	sw	a5,1392(s1)
    if (fail) {
10004364:	34058163          	beqz	a1,100046a6 <main+0x1bee>
        log_printf("AT10 thr fail:%x\n", fail);
10004368:	10007537          	lui	a0,0x10007
1000436c:	b3c50513          	addi	a0,a0,-1220 # 10006b3c <sens.7+0x5ec>
        retry_pending = 1;
10004370:	7ae48623          	sb	a4,1964(s1)
        retry_t = NOW();
10004374:	7af4a823          	sw	a5,1968(s1)
        log_printf("AT10 thr fail:%x\n", fail);
10004378:	ecafd0ef          	jal	10001a42 <log_printf>
	uint32_t read_gpio_val = GPIO_INOUT->GPIO_I;
1000437c:	400107b7          	lui	a5,0x40010
10004380:	5398                	lw	a4,32(a5)

    sens_task();

    raw = gpio_read_bits(1UL << AT10_OUT_GPIO) ? 1 : 0;
    if (!AT10_ACTIVE_HIGH) raw ^= 1;
    if (ignore) {
10004382:	56c4c783          	lbu	a5,1388(s1)
10004386:	4480                	lw	s0,8(s1)
10004388:	cf91                	beqz	a5,100043a4 <main+0x18ec>
        if (ELAPSED(ignore_t, MS2US(AT10_IGNORE_AFTER_RESET_MS))) ignore = 0;
1000438a:	5704a603          	lw	a2,1392(s1)
1000438e:	000926b7          	lui	a3,0x92
10004392:	7bf68693          	addi	a3,a3,1983 # 927bf <__ROM_SIZE+0x527bf>
10004396:	40c40633          	sub	a2,s0,a2
        else raw = 0;                                   /* 리셋 직후 자체검사 High 무시 */
1000439a:	4781                	li	a5,0
        if (ELAPSED(ignore_t, MS2US(AT10_IGNORE_AFTER_RESET_MS))) ignore = 0;
1000439c:	00c6f763          	bgeu	a3,a2,100043aa <main+0x18f2>
100043a0:	56048623          	sb	zero,1388(s1)
	if(gpio_bits&read_gpio_val)
100043a4:	01275793          	srli	a5,a4,0x12
100043a8:	8b85                	andi	a5,a5,1
    }

    if (raw != raw_prev) {
100043aa:	7b44c703          	lbu	a4,1972(s1)
100043ae:	30f70263          	beq	a4,a5,100046b2 <main+0x1bfa>
        raw_prev = raw;
100043b2:	7af48a23          	sb	a5,1972(s1)
        raw_t = NOW();
        edge_seen = 1;
#if (DIAG_LOG)
        diag_edges++;
100043b6:	7bc4a783          	lw	a5,1980(s1)
        raw_t = NOW();
100043ba:	7a84ac23          	sw	s0,1976(s1)
        diag_edges++;
100043be:	0785                	addi	a5,a5,1 # 40010001 <__StackTop+0x2000c001>
100043c0:	7af4ae23          	sw	a5,1980(s1)
#endif
    } else if (raw != at10_active && ELAPSED(raw_t, MS2US(AT10_DEB_MS))) {
        at10_active = raw;
    }
    if (at10_active) {
100043c4:	7c04c303          	lbu	t1,1984(s1)
100043c8:	30030563          	beqz	t1,100046d2 <main+0x1c1a>
        hi_valid = 1;
100043cc:	4785                	li	a5,1
100043ce:	7cf480a3          	sb	a5,1985(s1)
        last_hi = NOW();
100043d2:	7c84a223          	sw	s0,1988(s1)
void lamp_led_motion(void) { det_flag = 1; det_t = NOW(); }
100043d6:	02f48823          	sb	a5,48(s1)
100043da:	d8c0                	sw	s0,52(s1)
    } else if (hi_valid && ELAPSED(last_hi, FILT_KEEP_US)) {
        hi_valid = 0;
    }

#if (DIAG_LOG)
    if (at10_active != diag_at10_prev) {
100043dc:	7c84c783          	lbu	a5,1992(s1)
100043e0:	02678163          	beq	a5,t1,10004402 <main+0x194a>
        diag_at10_prev = at10_active;
        log_printf("[%d] AT10 OUT=%d\n", NOW() / 1000U, at10_active);
100043e4:	3e800593          	li	a1,1000
100043e8:	02b455b3          	divu	a1,s0,a1
100043ec:	10007537          	lui	a0,0x10007
100043f0:	861a                	mv	a2,t1
100043f2:	b5050513          	addi	a0,a0,-1200 # 10006b50 <sens.7+0x600>
        diag_at10_prev = at10_active;
100043f6:	7c648423          	sb	t1,1992(s1)
        log_printf("[%d] AT10 OUT=%d\n", NOW() / 1000U, at10_active);
100043fa:	c81a                	sw	t1,16(sp)
100043fc:	e46fd0ef          	jal	10001a42 <log_printf>
10004400:	4342                	lw	t1,16(sp)
    }
    if (ELAPSED(diag_t, 2000000U)) {        /* 2 s 마다 : max = 그 사이 최대 에너지, edges = AT10 변화 누적 */
10004402:	5744a703          	lw	a4,1396(s1)
10004406:	001e87b7          	lui	a5,0x1e8
1000440a:	47f78793          	addi	a5,a5,1151 # 1e847f <__ROM_SIZE+0x1a847f>
1000440e:	40e40733          	sub	a4,s0,a4
10004412:	04e7f763          	bgeu	a5,a4,10004460 <main+0x19a8>
        diag_t = NOW();
        log_printf("[%d] ST max:%d floor:%d sens:%d edges:%d fb:%d", NOW() / 1000U, diag_max,
10004416:	3e800593          	li	a1,1000
1000441a:	02b455b3          	divu	a1,s0,a1
        diag_t = NOW();
1000441e:	5684aa23          	sw	s0,1396(s1)
        log_printf("[%d] ST max:%d floor:%d sens:%d edges:%d fb:%d", NOW() / 1000U, diag_max,
10004422:	c002                	sw	zero,0(sp)
10004424:	78048613          	addi	a2,s1,1920
10004428:	5e5c                	lw	a5,60(a2)
1000442a:	5254                	lw	a3,36(a2)
1000442c:	48d8                	lw	a4,20(s1)
1000442e:	5610                	lw	a2,40(a2)
10004430:	10007537          	lui	a0,0x10007
10004434:	b6450513          	addi	a0,a0,-1180 # 10006b64 <sens.7+0x614>
10004438:	c81a                	sw	t1,16(sp)
1000443a:	e08fd0ef          	jal	10001a42 <log_printf>
                   diag_floor, cfg.sens, diag_edges, fallback);
        /* at10 = 임계 레지스터, lux = 광센서 mV, th = 조도 기준 mV (lux < th 이면 주간) */
        log_printf(" at10:%d lux:%d th:%d\n", at10_threshold_reg(cfg.sens), dev_ls_mv(), cfg.lux_mv);
1000443e:	48c8                	lw	a0,20(s1)
10004440:	8f4fc0ef          	jal	10000534 <at10_threshold_reg>
10004444:	0204d683          	lhu	a3,32(s1)
10004448:	4844a603          	lw	a2,1156(s1)
1000444c:	85aa                	mv	a1,a0
1000444e:	10007537          	lui	a0,0x10007
10004452:	b9450513          	addi	a0,a0,-1132 # 10006b94 <sens.7+0x644>
10004456:	decfd0ef          	jal	10001a42 <log_printf>
        diag_max = 0;
1000445a:	4342                	lw	t1,16(sp)
1000445c:	7a04a423          	sw	zero,1960(s1)
    if (!at10_active) {
10004460:	28031a63          	bnez	t1,100046f4 <main+0x1c3c>
        v_state = V_IDLE;
10004464:	7c0484a3          	sb	zero,1993(s1)
10004468:	400007b7          	lui	a5,0x40000
1000446c:	5721                	li	a4,-24
1000446e:	10e78023          	sb	a4,256(a5) # 40000100 <__StackTop+0x1fffc100>
}
10004472:	ea9fe06f          	j	1000331a <main+0x862>
    } else if (ELAPSED(rf_alive_t, MS2US(RF_WD_QUIET_MS))) {
10004476:	43042703          	lw	a4,1072(s0)
1000447a:	8f99                	sub	a5,a5,a4
1000447c:	00989737          	lui	a4,0x989
10004480:	67f70713          	addi	a4,a4,1663 # 98967f <__ROM_SIZE+0x94967f>
10004484:	b6f776e3          	bgeu	a4,a5,10003ff0 <main+0x1538>
        wd_quiet_n++;
10004488:	6e842783          	lw	a5,1768(s0)
1000448c:	0785                	addi	a5,a5,1
1000448e:	6ef42423          	sw	a5,1768(s0)
10004492:	bea9                	j	10003fec <main+0x1534>
    while (hist_cnt && ELAPSED(hist[hist_head].t, HISTORY_TTL_US)) hist_pop();
10004494:	d61fb0ef          	jal	100001f4 <hist_pop>
10004498:	b679                	j	10004026 <main+0x156e>
        det = lamp_motion_recent(1000);
1000449a:	3e800513          	li	a0,1000
1000449e:	c77fb0ef          	jal	10000114 <lamp_motion_recent>
100044a2:	84aa                	mv	s1,a0
        if (det && !prev_det && my_pos() == 0 && !lamp_seq_running()) claim(next_pos);
100044a4:	c115                	beqz	a0,100044c8 <main+0x1a10>
static uint8_t my_pos(void) { return cfg.flags & FL_POS; }
100044a6:	01144783          	lbu	a5,17(s0)
        if (det && !prev_det && my_pos() == 0 && !lamp_seq_running()) claim(next_pos);
100044aa:	42444703          	lbu	a4,1060(s0)
static uint8_t my_pos(void) { return cfg.flags & FL_POS; }
100044ae:	8bfd                	andi	a5,a5,31
        if (det && !prev_det && my_pos() == 0 && !lamp_seq_running()) claim(next_pos);
100044b0:	8fd9                	or	a5,a5,a4
100044b2:	eb99                	bnez	a5,100044c8 <main+0x1a10>
100044b4:	545c                	lw	a5,44(s0)
100044b6:	eb89                	bnez	a5,100044c8 <main+0x1a10>
100044b8:	47c2                	lw	a5,16(sp)
100044ba:	0047c503          	lbu	a0,4(a5)
    if (pos > FL_POS) return;                   /* 최대 31 대 */
100044be:	47fd                	li	a5,31
100044c0:	00a7e463          	bltu	a5,a0,100044c8 <main+0x1a10>
100044c4:	ae2fd0ef          	jal	100017a6 <claim.part.0>
        prev_det = det;
100044c8:	42940223          	sb	s1,1060(s0)
100044cc:	be75                	j	10004088 <main+0x15d0>
    case LAMP_SEQ:
        if (seq_kind != SEQ_NONE) seq_task();
100044ce:	5454                	lw	a3,44(s0)
100044d0:	be0685e3          	beqz	a3,100040ba <main+0x1602>
    if (seq_kind == SEQ_BOOT) { *len = sizeof(k_boot) / sizeof(k_boot[0]); return k_boot; }
100044d4:	100067b7          	lui	a5,0x10006
100044d8:	4605                	li	a2,1
100044da:	14c78793          	addi	a5,a5,332 # 1000614c <hold.8>
100044de:	04c69963          	bne	a3,a2,10004530 <main+0x1a78>
100044e2:	86ba                	mv	a3,a4
100044e4:	22c78793          	addi	a5,a5,556
    if (!ELAPSED(seq_t, MS2US(tab[seq_step].ms))) return;
100044e8:	3dc42603          	lw	a2,988(s0)
100044ec:	3e044703          	lbu	a4,992(s0)
100044f0:	4408                	lw	a0,8(s0)
100044f2:	4599                	li	a1,6
100044f4:	3e800293          	li	t0,1000
100044f8:	8d11                	sub	a0,a0,a2
100044fa:	02b70633          	mul	a2,a4,a1
100044fe:	963e                	add	a2,a2,a5
10004500:	00265603          	lhu	a2,2(a2)
10004504:	02560633          	mul	a2,a2,t0
10004508:	bac569e3          	bltu	a0,a2,100040ba <main+0x1602>
    if (++seq_step >= len) {
1000450c:	0705                	addi	a4,a4,1
1000450e:	0ff77713          	zext.b	a4,a4
10004512:	3ee40023          	sb	a4,992(s0)
10004516:	02d76763          	bltu	a4,a3,10004544 <main+0x1a8c>
        boot_done = 1;
1000451a:	4785                	li	a5,1
1000451c:	00f40623          	sb	a5,12(s0)
    if (cfg.mode == MODE_MANUAL)   go_manual();
10004520:	01044783          	lbu	a5,16(s0)
        seq_kind = SEQ_NONE;
10004524:	02042623          	sw	zero,44(s0)
    if (cfg.mode == MODE_MANUAL)   go_manual();
10004528:	eb81                	bnez	a5,10004538 <main+0x1a80>
1000452a:	b62fc0ef          	jal	1000088c <go_manual>
1000452e:	b671                	j	100040ba <main+0x1602>
    *len = sizeof(k_ack) / sizeof(k_ack[0]);
10004530:	4695                	li	a3,5
    return k_ack;
10004532:	24478793          	addi	a5,a5,580
10004536:	bf4d                	j	100044e8 <main+0x1a30>
    else if (cfg.mode == MODE_OFF) go_off();
10004538:	4709                	li	a4,2
1000453a:	02e79963          	bne	a5,a4,1000456c <main+0x1ab4>
            go_standby_after_motion();
        break;
    case LAMP_STANDBY:
        if (cfg.standby_ms != STANDBY_FOREVER && ELAPSED(state_t0, MS2US(cfg.standby_ms))) {
            dev_radar_floor_speed(32);
            go_off();
1000453e:	b9afc0ef          	jal	100008d8 <go_off>
10004542:	bea5                	j	100040ba <main+0x1602>
    seq_apply(&tab[seq_step]);
10004544:	02b70733          	mul	a4,a4,a1
10004548:	97ba                	add	a5,a5,a4
1000454a:	0047c583          	lbu	a1,4(a5)
1000454e:	0007d503          	lhu	a0,0(a5)
10004552:	98bfc0ef          	jal	10000edc <seq_apply.isra.0>
10004556:	b695                	j	100040ba <main+0x1602>
        if (ELAPSED(state_t0, MS2US(cfg.hold_ms)))
10004558:	405c                	lw	a5,4(s0)
1000455a:	4418                	lw	a4,8(s0)
1000455c:	3e800693          	li	a3,1000
10004560:	8f1d                	sub	a4,a4,a5
10004562:	4c1c                	lw	a5,24(s0)
10004564:	02d787b3          	mul	a5,a5,a3
10004568:	b4f769e3          	bltu	a4,a5,100040ba <main+0x1602>
    else                           go_standby_after_motion();
1000456c:	b94fc0ef          	jal	10000900 <go_standby_after_motion>
10004570:	b6a9                	j	100040ba <main+0x1602>
        if (cfg.standby_ms != STANDBY_FOREVER && ELAPSED(state_t0, MS2US(cfg.standby_ms))) {
10004572:	4c5c                	lw	a5,28(s0)
10004574:	577d                	li	a4,-1
10004576:	b4e782e3          	beq	a5,a4,100040ba <main+0x1602>
1000457a:	4054                	lw	a3,4(s0)
1000457c:	4418                	lw	a4,8(s0)
1000457e:	8f15                	sub	a4,a4,a3
10004580:	3e800693          	li	a3,1000
10004584:	02d787b3          	mul	a5,a5,a3
10004588:	b2f769e3          	bltu	a4,a5,100040ba <main+0x1602>
void dev_radar_floor_speed(uint32_t n) { floor_hold = n; }
1000458c:	4742                	lw	a4,16(sp)
1000458e:	02000793          	li	a5,32
10004592:	c31c                	sw	a5,0(a4)
10004594:	b76d                	j	1000453e <main+0x1a86>
        cur_duty = (cur_duty - tgt_duty > FADE_DOWN_STEP) ? cur_duty - FADE_DOWN_STEP : tgt_duty;
10004596:	40e687b3          	sub	a5,a3,a4
1000459a:	02a00613          	li	a2,42
1000459e:	84ba                	mv	s1,a4
100045a0:	b4f67be3          	bgeu	a2,a5,100040f6 <main+0x163e>
100045a4:	fd668493          	addi	s1,a3,-42
100045a8:	b6b9                	j	100040f6 <main+0x163e>
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | gpio_bits) : (GPIO_INOUT->GPIO_O & ~gpio_bits);
100045aa:	f7f7f793          	andi	a5,a5,-129
100045ae:	bee9                	j	10004188 <main+0x16d0>
    if (!running && ELAPSED(pause_t, PAUSE_US)) {
100045b0:	56444783          	lbu	a5,1380(s0)
100045b4:	be0796e3          	bnez	a5,100041a0 <main+0x16e8>
100045b8:	6f442783          	lw	a5,1780(s0)
100045bc:	4418                	lw	a4,8(s0)
100045be:	8f1d                	sub	a4,a4,a5
100045c0:	000317b7          	lui	a5,0x31
100045c4:	d3f78793          	addi	a5,a5,-705 # 30d3f <hal_clock.c.a748d34d+0x15107>
100045c8:	bce7fce3          	bgeu	a5,a4,100041a0 <main+0x16e8>
        running = 1;
100045cc:	4785                	li	a5,1
100045ce:	56f40223          	sb	a5,1380(s0)
100045d2:	410087b7          	lui	a5,0x41008
100045d6:	4fd8                	lw	a4,28(a5)
100045d8:	00176713          	ori	a4,a4,1
100045dc:	cfd8                	sw	a4,28(a5)
}
100045de:	b6c9                	j	100041a0 <main+0x16e8>
        if (noise_floor > NF_FIRST_LIMIT) noise_floor = NF_FIRST_CLAMP;
100045e0:	6789                	lui	a5,0x2
100045e2:	71078793          	addi	a5,a5,1808 # 2710 <__STACK_SIZE+0x2310>
100045e6:	b169                	j	10004270 <main+0x17b8>
    stab_cnt++;
100045e8:	78048593          	addi	a1,s1,1920
    stab_sum += energy;
100045ec:	01c5a303          	lw	t1,28(a1)
    stab_cnt++;
100045f0:	0505                	addi	a0,a0,1
100045f2:	c988                	sw	a0,16(a1)
    stab_sum += energy;
100045f4:	9322                	add	t1,t1,s0
    stab_ref = stab_sum / stab_cnt;
100045f6:	02a356b3          	divu	a3,t1,a0
    stab_sum += energy;
100045fa:	0065ae23          	sw	t1,28(a1)
    if (stab_tol < 1000) stab_tol = 1000;
100045fe:	3e800313          	li	t1,1000
    stab_ref = stab_sum / stab_cnt;
10004602:	cd94                	sw	a3,24(a1)
    stab_tol = stab_ref >> 3;
10004604:	0036d593          	srli	a1,a3,0x3
    if (stab_tol < 1000) stab_tol = 1000;
10004608:	0065f363          	bgeu	a1,t1,1000460e <main+0x1b56>
1000460c:	859a                	mv	a1,t1
    if (stab_tol > 4000) stab_tol = 4000;
1000460e:	6305                	lui	t1,0x1
10004610:	fa030313          	addi	t1,t1,-96 # fa0 <__STACK_SIZE+0xba0>
10004614:	00b37363          	bgeu	t1,a1,1000461a <main+0x1b62>
10004618:	859a                	mv	a1,t1
    stab_tol = stab_ref >> 3;
1000461a:	78b4aa23          	sw	a1,1940(s1)
    if (stab_ref < noise_floor) {                   /* 더 조용해짐 → 내림 */
1000461e:	04f6f663          	bgeu	a3,a5,1000466a <main+0x1bb2>
        uint32_t need = (noise_floor - stab_ref > 80000U) ? 5U : 6U;
10004622:	6351                	lui	t1,0x14
10004624:	40d785b3          	sub	a1,a5,a3
10004628:	88030313          	addi	t1,t1,-1920 # 13880 <driver_sys.c.b0aacb6c+0x9a9>
1000462c:	00b335b3          	sltu	a1,t1,a1
10004630:	0015b593          	seqz	a1,a1
10004634:	0595                	addi	a1,a1,5
        if (stab_cnt >= need) {
10004636:	c8b560e3          	bltu	a0,a1,100042b6 <main+0x17fe>
            if (floor_hold > 16) {
1000463a:	4742                	lw	a4,16(sp)
1000463c:	4541                	li	a0,16
1000463e:	00072303          	lw	t1,0(a4)
10004642:	c66576e3          	bgeu	a0,t1,100042ae <main+0x17f6>
                if (need == 5)                          noise_floor = stab_ref;
10004646:	4515                	li	a0,5
10004648:	00a59563          	bne	a1,a0,10004652 <main+0x1b9a>
1000464c:	d374                	sw	a3,100(a4)
1000464e:	87b6                	mv	a5,a3
10004650:	b9b9                	j	100042ae <main+0x17f6>
                else if (stab_ref + 4000 < noise_floor) noise_floor = (noise_floor + stab_ref) >> 1;
10004652:	6585                	lui	a1,0x1
10004654:	fa058593          	addi	a1,a1,-96 # fa0 <__STACK_SIZE+0xba0>
10004658:	95b6                	add	a1,a1,a3
1000465a:	c4f5fae3          	bgeu	a1,a5,100042ae <main+0x17f6>
1000465e:	4742                	lw	a4,16(sp)
10004660:	96be                	add	a3,a3,a5
10004662:	0016d793          	srli	a5,a3,0x1
        if (stab_ref - noise_floor < 1500000U) noise_floor = (noise_floor + stab_ref) >> 1;
10004666:	d37c                	sw	a5,100(a4)
10004668:	b199                	j	100042ae <main+0x17f6>
    } else if (stab_cnt >= floor_hold) {            /* 더 시끄러움 → 올림 */
1000466a:	4742                	lw	a4,16(sp)
1000466c:	430c                	lw	a1,0(a4)
1000466e:	c4b564e3          	bltu	a0,a1,100042b6 <main+0x17fe>
        if (stab_ref - noise_floor < 1500000U) noise_floor = (noise_floor + stab_ref) >> 1;
10004672:	0016e5b7          	lui	a1,0x16e
10004676:	40f68533          	sub	a0,a3,a5
1000467a:	35f58593          	addi	a1,a1,863 # 16e35f <__ROM_SIZE+0x12e35f>
1000467e:	c2a5e8e3          	bltu	a1,a0,100042ae <main+0x17f6>
10004682:	96be                	add	a3,a3,a5
10004684:	0016d793          	srli	a5,a3,0x1
10004688:	bff9                	j	10004666 <main+0x1bae>
    if (!settling && win_thr && window_acc > win_thr) filt_mark();
1000468a:	00029b63          	bnez	t0,100046a0 <main+0x1be8>
1000468e:	7a04a783          	lw	a5,1952(s1)
10004692:	c60785e3          	beqz	a5,100042fc <main+0x1844>
10004696:	c6c7f3e3          	bgeu	a5,a2,100042fc <main+0x1844>
1000469a:	b9b9                	j	100042f8 <main+0x1840>
    if (settling && ELAPSED(settle_t, MS2US(DETECT_BOOT_SETTLE_MS))) settling = 0;
1000469c:	c60280e3          	beqz	t0,100042fc <main+0x1844>
100046a0:	560482a3          	sb	zero,1381(s1)
100046a4:	b9a1                	j	100042fc <main+0x1844>
        sens_applied = cfg.sens;
100046a6:	48dc                	lw	a5,20(s1)
        retry_pending = 0;
100046a8:	7a048623          	sb	zero,1964(s1)
        sens_applied = cfg.sens;
100046ac:	56f4a423          	sw	a5,1384(s1)
100046b0:	b1f1                	j	1000437c <main+0x18c4>
    } else if (raw != at10_active && ELAPSED(raw_t, MS2US(AT10_DEB_MS))) {
100046b2:	7c04c703          	lbu	a4,1984(s1)
100046b6:	d0f707e3          	beq	a4,a5,100043c4 <main+0x190c>
100046ba:	7b84a683          	lw	a3,1976(s1)
100046be:	6711                	lui	a4,0x4
100046c0:	a9770713          	addi	a4,a4,-1385 # 3a97 <__STACK_SIZE+0x3697>
100046c4:	40d406b3          	sub	a3,s0,a3
100046c8:	ced77ee3          	bgeu	a4,a3,100043c4 <main+0x190c>
        at10_active = raw;
100046cc:	7cf48023          	sb	a5,1984(s1)
100046d0:	b9d5                	j	100043c4 <main+0x190c>
    } else if (hi_valid && ELAPSED(last_hi, FILT_KEEP_US)) {
100046d2:	7c14c783          	lbu	a5,1985(s1)
100046d6:	d00783e3          	beqz	a5,100043dc <main+0x1924>
100046da:	7c44a703          	lw	a4,1988(s1)
100046de:	000f47b7          	lui	a5,0xf4
100046e2:	23f78793          	addi	a5,a5,575 # f423f <__ROM_SIZE+0xb423f>
100046e6:	40e40733          	sub	a4,s0,a4
100046ea:	cee7f9e3          	bgeu	a5,a4,100043dc <main+0x1924>
        hi_valid = 0;
100046ee:	7c0480a3          	sb	zero,1985(s1)
100046f2:	b1ed                	j	100043dc <main+0x1924>
    if (v_state == V_IDLE) {
100046f4:	7c94c683          	lbu	a3,1993(s1)
100046f8:	4785                	li	a5,1
100046fa:	e6a1                	bnez	a3,10004742 <main+0x1c8a>
        v_state = V_CHECKING;
100046fc:	7cf484a3          	sb	a5,1993(s1)
        v_t0 = NOW();
10004700:	7c84a623          	sw	s0,1996(s1)
10004704:	86be                	mv	a3,a5
        if (filt_hit && !ELAPSED(filt_hit_t, MS2US(VERIFY_WIN_MS))) {
10004706:	2e84c783          	lbu	a5,744(s1)
1000470a:	cba1                	beqz	a5,1000475a <main+0x1ca2>
1000470c:	2ec4a703          	lw	a4,748(s1)
10004710:	000497b7          	lui	a5,0x49
10004714:	3df78793          	addi	a5,a5,991 # 493df <__ROM_SIZE+0x93df>
10004718:	40e40733          	sub	a4,s0,a4
1000471c:	02e7ef63          	bltu	a5,a4,1000475a <main+0x1ca2>
            v_state = V_OK;
10004720:	4789                	li	a5,2
10004722:	7cf484a3          	sb	a5,1993(s1)
#endif

    if (source_is(SRC_VERIFY)) verify_task(&v_ok);

    if ((((source_is(SRC_AT10) || source_is(SRC_OR)) && at10_active) || v_ok) &&
        ELAPSED(last_post, MS2US(AT10_REPOST_MS))) {
10004726:	7d44a703          	lw	a4,2004(s1)
    if ((((source_is(SRC_AT10) || source_is(SRC_OR)) && at10_active) || v_ok) &&
1000472a:	67fd                	lui	a5,0x1f
1000472c:	3ff78793          	addi	a5,a5,1023 # 1f3ff <hal_clock.c.a748d34d+0x37c7>
        ELAPSED(last_post, MS2US(AT10_REPOST_MS))) {
10004730:	40e40733          	sub	a4,s0,a4
    if ((((source_is(SRC_AT10) || source_is(SRC_OR)) && at10_active) || v_ok) &&
10004734:	d2e7fae3          	bgeu	a5,a4,10004468 <main+0x19b0>
        last_post = NOW();
10004738:	7c84aa23          	sw	s0,2004(s1)
        motion();
1000473c:	d70fd0ef          	jal	10001cac <motion>
10004740:	b325                	j	10004468 <main+0x19b0>
    if (v_state == V_CHECKING || v_state == V_REJECTED) {
10004742:	0fd6f713          	andi	a4,a3,253
10004746:	fcf700e3          	beq	a4,a5,10004706 <main+0x1c4e>
    *ok = (v_state == V_OK) || v_bypass;
1000474a:	4789                	li	a5,2
1000474c:	fcf68de3          	beq	a3,a5,10004726 <main+0x1c6e>
10004750:	7d14c783          	lbu	a5,2001(s1)
10004754:	d0078ae3          	beqz	a5,10004468 <main+0x19b0>
10004758:	b7f9                	j	10004726 <main+0x1c6e>
        } else if (v_state == V_CHECKING && ELAPSED(v_t0, MS2US(VERIFY_WIN_MS))) {
1000475a:	4785                	li	a5,1
1000475c:	fef69ae3          	bne	a3,a5,10004750 <main+0x1c98>
10004760:	7cc4a703          	lw	a4,1996(s1)
10004764:	000497b7          	lui	a5,0x49
10004768:	3df78793          	addi	a5,a5,991 # 493df <__ROM_SIZE+0x93df>
1000476c:	40e40733          	sub	a4,s0,a4
10004770:	fee7f0e3          	bgeu	a5,a4,10004750 <main+0x1c98>
            v_state = V_REJECTED;
10004774:	478d                	li	a5,3
10004776:	7cf484a3          	sb	a5,1993(s1)
            if (v_rejects < 255) v_rejects++;
1000477a:	7d04c783          	lbu	a5,2000(s1)
1000477e:	0ff00713          	li	a4,255
10004782:	00e78a63          	beq	a5,a4,10004796 <main+0x1cde>
10004786:	0785                	addi	a5,a5,1
10004788:	0ff7f793          	zext.b	a5,a5
1000478c:	7cf48823          	sb	a5,2000(s1)
            if (VERIFY_AUTO_BYPASS && !filt_ever && v_rejects >= 3 && !v_bypass) {
10004790:	4709                	li	a4,2
10004792:	faf77fe3          	bgeu	a4,a5,10004750 <main+0x1c98>
10004796:	7d14c783          	lbu	a5,2001(s1)
1000479a:	2f04c703          	lbu	a4,752(s1)
1000479e:	8fd9                	or	a5,a5,a4
100047a0:	fbc5                	bnez	a5,10004750 <main+0x1c98>
                log_printf("FILT silent -> AT10 only\n");
100047a2:	10007537          	lui	a0,0x10007
                v_bypass = 1;
100047a6:	4785                	li	a5,1
                log_printf("FILT silent -> AT10 only\n");
100047a8:	bac50513          	addi	a0,a0,-1108 # 10006bac <sens.7+0x65c>
                v_bypass = 1;
100047ac:	7cf488a3          	sb	a5,2001(s1)
                log_printf("FILT silent -> AT10 only\n");
100047b0:	a92fd0ef          	jal	10001a42 <log_printf>
100047b4:	bf8d                	j	10004726 <main+0x1c6e>
    if (!tx_now && !ELAPSED(tx_t, (uint32_t)BLE_STATUS_MS * 1000U)) return;
100047b6:	6b042783          	lw	a5,1712(s0)
100047ba:	4fc44703          	lbu	a4,1276(s0)
100047be:	40f487b3          	sub	a5,s1,a5
100047c2:	f6071463          	bnez	a4,10003f2a <main+0x1472>
100047c6:	000f4737          	lui	a4,0xf4
100047ca:	23f70713          	addi	a4,a4,575 # f423f <__ROM_SIZE+0xb423f>
    if (tx_now && !ELAPSED(tx_t, (uint32_t)BLE_STATUS_MIN_MS * 1000U)) return;
100047ce:	00f76463          	bltu	a4,a5,100047d6 <main+0x1d1e>
100047d2:	f19fe06f          	j	100036ea <main+0xc32>
    tx_now = 0;
100047d6:	4e040e23          	sb	zero,1276(s0)
    tx_t = NOW();
100047da:	6a942823          	sw	s1,1712(s0)
    status_send();
100047de:	83efd0ef          	jal	1000181c <status_send>
100047e2:	f09fe06f          	j	100036ea <main+0xc32>

100047e6 <Default_Handler>:
100047e6:	400007b7          	lui	a5,0x40000
100047ea:	0f800713          	li	a4,248
100047ee:	10e7a023          	sw	a4,256(a5) # 40000100 <__StackTop+0x1fffc100>
100047f2:	a001                	j	100047f2 <Default_Handler+0xc>

100047f4 <clic_init>:
100047f4:	e0800737          	lui	a4,0xe0800
100047f8:	435c                	lw	a5,4(a4)
100047fa:	83d1                	srli	a5,a5,0x14
100047fc:	8bf9                	andi	a5,a5,30
100047fe:	00f70023          	sb	a5,0(a4) # e0800000 <__StackTop+0xc07fc000>
10004802:	4701                	li	a4,0
10004804:	e0800537          	lui	a0,0xe0800
10004808:	6585                	lui	a1,0x1
1000480a:	4685                	li	a3,1
1000480c:	03000613          	li	a2,48
10004810:	00271793          	slli	a5,a4,0x2
10004814:	97aa                	add	a5,a5,a0
10004816:	97ae                	add	a5,a5,a1
10004818:	00d78023          	sb	a3,0(a5)
1000481c:	000780a3          	sb	zero,1(a5)
10004820:	00d78123          	sb	a3,2(a5)
10004824:	0705                	addi	a4,a4,1
10004826:	fec715e3          	bne	a4,a2,10004810 <clic_init+0x1c>
1000482a:	8082                	ret

1000482c <t1100_rom_init>:
1000482c:	8082                	ret

1000482e <ram_init>:
1000482e:	1171                	addi	sp,sp,-4
10004830:	c006                	sw	ra,0(sp)
10004832:	10007737          	lui	a4,0x10007
10004836:	be470713          	addi	a4,a4,-1052 # 10006be4 <__exidx_end>
1000483a:	100077b7          	lui	a5,0x10007
1000483e:	bf078793          	addi	a5,a5,-1040 # 10006bf0 <__copy_table_end__>
10004842:	86ba                	mv	a3,a4
10004844:	853e                	mv	a0,a5
10004846:	04f76563          	bltu	a4,a5,10004890 <ram_init+0x62>
1000484a:	10007737          	lui	a4,0x10007
1000484e:	bf070713          	addi	a4,a4,-1040 # 10006bf0 <__copy_table_end__>
10004852:	100077b7          	lui	a5,0x10007
10004856:	bf878793          	addi	a5,a5,-1032 # 10006bf8 <__etext>
1000485a:	06f77063          	bgeu	a4,a5,100048ba <ram_init+0x8c>
1000485e:	86ba                	mv	a3,a4
10004860:	100075b7          	lui	a1,0x10007
10004864:	bf758593          	addi	a1,a1,-1033 # 10006bf7 <__copy_table_end__+0x7>
10004868:	8d99                	sub	a1,a1,a4
1000486a:	99e1                	andi	a1,a1,-8
1000486c:	05a1                	addi	a1,a1,8
1000486e:	95ba                	add	a1,a1,a4
10004870:	a089                	j	100048b2 <ram_init+0x84>
10004872:	00279613          	slli	a2,a5,0x2
10004876:	4298                	lw	a4,0(a3)
10004878:	9732                	add	a4,a4,a2
1000487a:	430c                	lw	a1,0(a4)
1000487c:	42d8                	lw	a4,4(a3)
1000487e:	9732                	add	a4,a4,a2
10004880:	c30c                	sw	a1,0(a4)
10004882:	0785                	addi	a5,a5,1
10004884:	4698                	lw	a4,8(a3)
10004886:	fee7e6e3          	bltu	a5,a4,10004872 <ram_init+0x44>
1000488a:	06b1                	addi	a3,a3,12
1000488c:	faa6ffe3          	bgeu	a3,a0,1000484a <ram_init+0x1c>
10004890:	4698                	lw	a4,8(a3)
10004892:	4781                	li	a5,0
10004894:	ff79                	bnez	a4,10004872 <ram_init+0x44>
10004896:	bfd5                	j	1000488a <ram_init+0x5c>
10004898:	4298                	lw	a4,0(a3)
1000489a:	00279613          	slli	a2,a5,0x2
1000489e:	9732                	add	a4,a4,a2
100048a0:	00072023          	sw	zero,0(a4)
100048a4:	0785                	addi	a5,a5,1
100048a6:	42d8                	lw	a4,4(a3)
100048a8:	fee7e8e3          	bltu	a5,a4,10004898 <ram_init+0x6a>
100048ac:	06a1                	addi	a3,a3,8
100048ae:	00b68663          	beq	a3,a1,100048ba <ram_init+0x8c>
100048b2:	42d8                	lw	a4,4(a3)
100048b4:	4781                	li	a5,0
100048b6:	f36d                	bnez	a4,10004898 <ram_init+0x6a>
100048b8:	bfd5                	j	100048ac <ram_init+0x7e>
100048ba:	3f8d                	jal	1000482c <t1100_rom_init>
100048bc:	4082                	lw	ra,0(sp)
100048be:	0111                	addi	sp,sp,4
100048c0:	8082                	ret

100048c2 <sys_entry>:
100048c2:	400007b7          	lui	a5,0x40000
100048c6:	4398                	lw	a4,0(a5)
100048c8:	6785                	lui	a5,0x1
100048ca:	10178793          	addi	a5,a5,257 # 1101 <__STACK_SIZE+0xd01>
100048ce:	00f70363          	beq	a4,a5,100048d4 <sys_entry+0x12>
100048d2:	8082                	ret
100048d4:	1141                	addi	sp,sp,-16
100048d6:	c606                	sw	ra,12(sp)
100048d8:	c422                	sw	s0,8(sp)
100048da:	c226                	sw	s1,4(sp)
100048dc:	3f89                	jal	1000482e <ram_init>
100048de:	3f19                	jal	100047f4 <clic_init>
100048e0:	40080437          	lui	s0,0x40080
100048e4:	4785                	li	a5,1
100048e6:	c83c                	sw	a5,80(s0)
100048e8:	42000737          	lui	a4,0x42000
100048ec:	6785                	lui	a5,0x1
100048ee:	70178793          	addi	a5,a5,1793 # 1701 <__STACK_SIZE+0x1301>
100048f2:	10f72023          	sw	a5,256(a4) # 42000100 <__StackTop+0x21ffc100>
100048f6:	2059                	jal	1000497c <otp_load_cfg>
100048f8:	2195                	jal	10004d5c <otp_apply_cfg>
100048fa:	52d000ef          	jal	10005626 <PMU_OnChip_Init>
100048fe:	400004b7          	lui	s1,0x40000
10004902:	50dc                	lw	a5,36(s1)
10004904:	001007b7          	lui	a5,0x100
10004908:	40078793          	addi	a5,a5,1024 # 100400 <__ROM_SIZE+0xc0400>
1000490c:	d0dc                	sw	a5,36(s1)
1000490e:	42002737          	lui	a4,0x42002
10004912:	431c                	lw	a5,0(a4)
10004914:	9bf5                	andi	a5,a5,-3
10004916:	c31c                	sw	a5,0(a4)
10004918:	11042783          	lw	a5,272(s0) # 40080110 <__StackTop+0x2007c110>
1000491c:	6721                	lui	a4,0x8
1000491e:	80070713          	addi	a4,a4,-2048 # 7800 <settings.c.c40151c8+0x30f>
10004922:	8fd9                	or	a5,a5,a4
10004924:	10f42823          	sw	a5,272(s0)
10004928:	00fcd537          	lui	a0,0xfcd
1000492c:	bff50513          	addi	a0,a0,-1025 # fccbff <__ROM_SIZE+0xf8cbff>
10004930:	0fffc097          	auipc	ra,0xfffc
10004934:	6fc080e7          	jalr	1788(ra) # 2000102c <poweron_unused_gpio_mask_parse_and_set>
10004938:	12044783          	lbu	a5,288(s0)
1000493c:	0047e793          	ori	a5,a5,4
10004940:	12f40023          	sb	a5,288(s0)
10004944:	40000793          	li	a5,1024
10004948:	c49c                	sw	a5,8(s1)
1000494a:	c002                	sw	zero,0(sp)
1000494c:	4702                	lw	a4,0(sp)
1000494e:	47a5                	li	a5,9
10004950:	00e7c963          	blt	a5,a4,10004962 <sys_entry+0xa0>
10004954:	873e                	mv	a4,a5
10004956:	4782                	lw	a5,0(sp)
10004958:	0785                	addi	a5,a5,1
1000495a:	c03e                	sw	a5,0(sp)
1000495c:	4782                	lw	a5,0(sp)
1000495e:	fef75ce3          	bge	a4,a5,10004956 <sys_entry+0x94>
10004962:	400007b7          	lui	a5,0x40000
10004966:	0007a423          	sw	zero,8(a5) # 40000008 <__StackTop+0x1fffc008>
1000496a:	300467f3          	csrrsi	a5,mstatus,8
1000496e:	94afe0ef          	jal	10002ab8 <main>
10004972:	40b2                	lw	ra,12(sp)
10004974:	4422                	lw	s0,8(sp)
10004976:	4492                	lw	s1,4(sp)
10004978:	0141                	addi	sp,sp,16
1000497a:	8082                	ret

1000497c <otp_load_cfg>:
1000497c:	1f8046b7          	lui	a3,0x1f804
10004980:	f3068713          	addi	a4,a3,-208 # 1f803f30 <__etext+0xf7fd338>
10004984:	200027b7          	lui	a5,0x20002
10004988:	4b078793          	addi	a5,a5,1200 # 200024b0 <g_otp_cfg>
1000498c:	f7868693          	addi	a3,a3,-136
10004990:	00072383          	lw	t2,0(a4)
10004994:	00472283          	lw	t0,4(a4)
10004998:	00872303          	lw	t1,8(a4)
1000499c:	4748                	lw	a0,12(a4)
1000499e:	4b0c                	lw	a1,16(a4)
100049a0:	4b50                	lw	a2,20(a4)
100049a2:	0077a023          	sw	t2,0(a5)
100049a6:	0057a223          	sw	t0,4(a5)
100049aa:	0067a423          	sw	t1,8(a5)
100049ae:	c7c8                	sw	a0,12(a5)
100049b0:	cb8c                	sw	a1,16(a5)
100049b2:	cbd0                	sw	a2,20(a5)
100049b4:	0761                	addi	a4,a4,24
100049b6:	07e1                	addi	a5,a5,24
100049b8:	fcd71ce3          	bne	a4,a3,10004990 <otp_load_cfg+0x14>
100049bc:	200027b7          	lui	a5,0x20002
100049c0:	4b07c703          	lbu	a4,1200(a5) # 200024b0 <g_otp_cfg>
100049c4:	0ff00793          	li	a5,255
100049c8:	00f71d63          	bne	a4,a5,100049e2 <otp_load_cfg+0x66>
100049cc:	20002737          	lui	a4,0x20002
100049d0:	4b070713          	addi	a4,a4,1200 # 200024b0 <g_otp_cfg>
100049d4:	00074783          	lbu	a5,0(a4)
100049d8:	9bc1                	andi	a5,a5,-16
100049da:	00a7e793          	ori	a5,a5,10
100049de:	00f70023          	sb	a5,0(a4)
100049e2:	200027b7          	lui	a5,0x20002
100049e6:	4b27c703          	lbu	a4,1202(a5) # 200024b2 <g_otp_cfg+0x2>
100049ea:	0ff00793          	li	a5,255
100049ee:	10f70f63          	beq	a4,a5,10004b0c <otp_load_cfg+0x190>
100049f2:	200027b7          	lui	a5,0x20002
100049f6:	4b47d703          	lhu	a4,1204(a5) # 200024b4 <g_otp_cfg+0x4>
100049fa:	67c1                	lui	a5,0x10
100049fc:	17fd                	addi	a5,a5,-1 # ffff <driver_flash.c.9fa8c04f+0xc2e>
100049fe:	12f70363          	beq	a4,a5,10004b24 <otp_load_cfg+0x1a8>
10004a02:	200027b7          	lui	a5,0x20002
10004a06:	4b67d703          	lhu	a4,1206(a5) # 200024b6 <g_otp_cfg+0x6>
10004a0a:	67c1                	lui	a5,0x10
10004a0c:	17fd                	addi	a5,a5,-1 # ffff <driver_flash.c.9fa8c04f+0xc2e>
10004a0e:	12f70263          	beq	a4,a5,10004b32 <otp_load_cfg+0x1b6>
10004a12:	200027b7          	lui	a5,0x20002
10004a16:	4b87d703          	lhu	a4,1208(a5) # 200024b8 <g_otp_cfg+0x8>
10004a1a:	67c1                	lui	a5,0x10
10004a1c:	17fd                	addi	a5,a5,-1 # ffff <driver_flash.c.9fa8c04f+0xc2e>
10004a1e:	12f70163          	beq	a4,a5,10004b40 <otp_load_cfg+0x1c4>
10004a22:	200027b7          	lui	a5,0x20002
10004a26:	4bc7a703          	lw	a4,1212(a5) # 200024bc <g_otp_cfg+0xc>
10004a2a:	57fd                	li	a5,-1
10004a2c:	12f70763          	beq	a4,a5,10004b5a <otp_load_cfg+0x1de>
10004a30:	200027b7          	lui	a5,0x20002
10004a34:	4c07a703          	lw	a4,1216(a5) # 200024c0 <g_otp_cfg+0x10>
10004a38:	57fd                	li	a5,-1
10004a3a:	14f70263          	beq	a4,a5,10004b7e <otp_load_cfg+0x202>
10004a3e:	200027b7          	lui	a5,0x20002
10004a42:	4c47a703          	lw	a4,1220(a5) # 200024c4 <g_otp_cfg+0x14>
10004a46:	57fd                	li	a5,-1
10004a48:	14f70d63          	beq	a4,a5,10004ba2 <otp_load_cfg+0x226>
10004a4c:	200027b7          	lui	a5,0x20002
10004a50:	4c87a703          	lw	a4,1224(a5) # 200024c8 <g_otp_cfg+0x18>
10004a54:	57fd                	li	a5,-1
10004a56:	16f70863          	beq	a4,a5,10004bc6 <otp_load_cfg+0x24a>
10004a5a:	200027b7          	lui	a5,0x20002
10004a5e:	4cc7a703          	lw	a4,1228(a5) # 200024cc <g_otp_cfg+0x1c>
10004a62:	57fd                	li	a5,-1
10004a64:	18f70363          	beq	a4,a5,10004bea <otp_load_cfg+0x26e>
10004a68:	200027b7          	lui	a5,0x20002
10004a6c:	4d07a703          	lw	a4,1232(a5) # 200024d0 <g_otp_cfg+0x20>
10004a70:	57fd                	li	a5,-1
10004a72:	18f70e63          	beq	a4,a5,10004c0e <otp_load_cfg+0x292>
10004a76:	200027b7          	lui	a5,0x20002
10004a7a:	4d47a703          	lw	a4,1236(a5) # 200024d4 <g_otp_cfg+0x24>
10004a7e:	57fd                	li	a5,-1
10004a80:	1af70963          	beq	a4,a5,10004c32 <otp_load_cfg+0x2b6>
10004a84:	200027b7          	lui	a5,0x20002
10004a88:	4d87a703          	lw	a4,1240(a5) # 200024d8 <g_otp_cfg+0x28>
10004a8c:	57fd                	li	a5,-1
10004a8e:	1cf70663          	beq	a4,a5,10004c5a <otp_load_cfg+0x2de>
10004a92:	200027b7          	lui	a5,0x20002
10004a96:	4dc7d703          	lhu	a4,1244(a5) # 200024dc <g_otp_cfg+0x2c>
10004a9a:	67c1                	lui	a5,0x10
10004a9c:	17fd                	addi	a5,a5,-1 # ffff <driver_flash.c.9fa8c04f+0xc2e>
10004a9e:	1ef70063          	beq	a4,a5,10004c7e <otp_load_cfg+0x302>
10004aa2:	200027b7          	lui	a5,0x20002
10004aa6:	4e07d703          	lhu	a4,1248(a5) # 200024e0 <g_otp_cfg+0x30>
10004aaa:	67c1                	lui	a5,0x10
10004aac:	17fd                	addi	a5,a5,-1 # ffff <driver_flash.c.9fa8c04f+0xc2e>
10004aae:	1ef70363          	beq	a4,a5,10004c94 <otp_load_cfg+0x318>
10004ab2:	200027b7          	lui	a5,0x20002
10004ab6:	4e27d703          	lhu	a4,1250(a5) # 200024e2 <g_otp_cfg+0x32>
10004aba:	67c1                	lui	a5,0x10
10004abc:	17fd                	addi	a5,a5,-1 # ffff <driver_flash.c.9fa8c04f+0xc2e>
10004abe:	1ef70663          	beq	a4,a5,10004caa <otp_load_cfg+0x32e>
10004ac2:	200027b7          	lui	a5,0x20002
10004ac6:	4e47d703          	lhu	a4,1252(a5) # 200024e4 <g_otp_cfg+0x34>
10004aca:	67c1                	lui	a5,0x10
10004acc:	17fd                	addi	a5,a5,-1 # ffff <driver_flash.c.9fa8c04f+0xc2e>
10004ace:	1ef70963          	beq	a4,a5,10004cc0 <otp_load_cfg+0x344>
10004ad2:	200027b7          	lui	a5,0x20002
10004ad6:	4e87a703          	lw	a4,1256(a5) # 200024e8 <g_otp_cfg+0x38>
10004ada:	57fd                	li	a5,-1
10004adc:	1ef70f63          	beq	a4,a5,10004cda <otp_load_cfg+0x35e>
10004ae0:	200027b7          	lui	a5,0x20002
10004ae4:	4ec7a703          	lw	a4,1260(a5) # 200024ec <g_otp_cfg+0x3c>
10004ae8:	57fd                	li	a5,-1
10004aea:	20f70463          	beq	a4,a5,10004cf2 <otp_load_cfg+0x376>
10004aee:	200027b7          	lui	a5,0x20002
10004af2:	4f07a703          	lw	a4,1264(a5) # 200024f0 <g_otp_cfg+0x40>
10004af6:	57fd                	li	a5,-1
10004af8:	20f70c63          	beq	a4,a5,10004d10 <otp_load_cfg+0x394>
10004afc:	200027b7          	lui	a5,0x20002
10004b00:	4f47a703          	lw	a4,1268(a5) # 200024f4 <g_otp_cfg+0x44>
10004b04:	57fd                	li	a5,-1
10004b06:	22f70963          	beq	a4,a5,10004d38 <otp_load_cfg+0x3bc>
10004b0a:	8082                	ret
10004b0c:	20002737          	lui	a4,0x20002
10004b10:	4b070713          	addi	a4,a4,1200 # 200024b0 <g_otp_cfg>
10004b14:	00274783          	lbu	a5,2(a4)
10004b18:	9bc1                	andi	a5,a5,-16
10004b1a:	0037e793          	ori	a5,a5,3
10004b1e:	00f70123          	sb	a5,2(a4)
10004b22:	bdc1                	j	100049f2 <otp_load_cfg+0x76>
10004b24:	200027b7          	lui	a5,0x20002
10004b28:	f8d00713          	li	a4,-115
10004b2c:	4ae78a23          	sb	a4,1204(a5) # 200024b4 <g_otp_cfg+0x4>
10004b30:	bdc9                	j	10004a02 <otp_load_cfg+0x86>
10004b32:	200027b7          	lui	a5,0x20002
10004b36:	fb700713          	li	a4,-73
10004b3a:	4ae78b23          	sb	a4,1206(a5) # 200024b6 <g_otp_cfg+0x6>
10004b3e:	bdd1                	j	10004a12 <otp_load_cfg+0x96>
10004b40:	20002737          	lui	a4,0x20002
10004b44:	4b070713          	addi	a4,a4,1200 # 200024b0 <g_otp_cfg>
10004b48:	00875783          	lhu	a5,8(a4)
10004b4c:	c007f793          	andi	a5,a5,-1024
10004b50:	1407e793          	ori	a5,a5,320
10004b54:	00f71423          	sh	a5,8(a4)
10004b58:	b5e9                	j	10004a22 <otp_load_cfg+0xa6>
10004b5a:	20002737          	lui	a4,0x20002
10004b5e:	4b070713          	addi	a4,a4,1200 # 200024b0 <g_otp_cfg>
10004b62:	475c                	lw	a5,12(a4)
10004b64:	76fd                	lui	a3,0xfffff
10004b66:	8ff5                	and	a5,a5,a3
10004b68:	2587e793          	ori	a5,a5,600
10004b6c:	fc0106b7          	lui	a3,0xfc010
10004b70:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10004b72:	8ff5                	and	a5,a5,a3
10004b74:	02ab06b7          	lui	a3,0x2ab0
10004b78:	8fd5                	or	a5,a5,a3
10004b7a:	c75c                	sw	a5,12(a4)
10004b7c:	bd55                	j	10004a30 <otp_load_cfg+0xb4>
10004b7e:	20002737          	lui	a4,0x20002
10004b82:	4b070713          	addi	a4,a4,1200 # 200024b0 <g_otp_cfg>
10004b86:	4b1c                	lw	a5,16(a4)
10004b88:	76fd                	lui	a3,0xfffff
10004b8a:	8ff5                	and	a5,a5,a3
10004b8c:	0c87e793          	ori	a5,a5,200
10004b90:	fc0106b7          	lui	a3,0xfc010
10004b94:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10004b96:	8ff5                	and	a5,a5,a3
10004b98:	00e406b7          	lui	a3,0xe40
10004b9c:	8fd5                	or	a5,a5,a3
10004b9e:	cb1c                	sw	a5,16(a4)
10004ba0:	bd79                	j	10004a3e <otp_load_cfg+0xc2>
10004ba2:	20002737          	lui	a4,0x20002
10004ba6:	4b070713          	addi	a4,a4,1200 # 200024b0 <g_otp_cfg>
10004baa:	4b5c                	lw	a5,20(a4)
10004bac:	76fd                	lui	a3,0xfffff
10004bae:	8ff5                	and	a5,a5,a3
10004bb0:	4b07e793          	ori	a5,a5,1200
10004bb4:	fc0106b7          	lui	a3,0xfc010
10004bb8:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10004bba:	8ff5                	and	a5,a5,a3
10004bbc:	02ab06b7          	lui	a3,0x2ab0
10004bc0:	8fd5                	or	a5,a5,a3
10004bc2:	cb5c                	sw	a5,20(a4)
10004bc4:	b561                	j	10004a4c <otp_load_cfg+0xd0>
10004bc6:	20002737          	lui	a4,0x20002
10004bca:	4b070713          	addi	a4,a4,1200 # 200024b0 <g_otp_cfg>
10004bce:	4f1c                	lw	a5,24(a4)
10004bd0:	76fd                	lui	a3,0xfffff
10004bd2:	8ff5                	and	a5,a5,a3
10004bd4:	1907e793          	ori	a5,a5,400
10004bd8:	fc0106b7          	lui	a3,0xfc010
10004bdc:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10004bde:	8ff5                	and	a5,a5,a3
10004be0:	00e406b7          	lui	a3,0xe40
10004be4:	8fd5                	or	a5,a5,a3
10004be6:	cf1c                	sw	a5,24(a4)
10004be8:	bd8d                	j	10004a5a <otp_load_cfg+0xde>
10004bea:	20002737          	lui	a4,0x20002
10004bee:	4b070713          	addi	a4,a4,1200 # 200024b0 <g_otp_cfg>
10004bf2:	4f5c                	lw	a5,28(a4)
10004bf4:	76fd                	lui	a3,0xfffff
10004bf6:	8ff5                	and	a5,a5,a3
10004bf8:	7087e793          	ori	a5,a5,1800
10004bfc:	fc0106b7          	lui	a3,0xfc010
10004c00:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10004c02:	8ff5                	and	a5,a5,a3
10004c04:	02ab06b7          	lui	a3,0x2ab0
10004c08:	8fd5                	or	a5,a5,a3
10004c0a:	cf5c                	sw	a5,28(a4)
10004c0c:	bdb1                	j	10004a68 <otp_load_cfg+0xec>
10004c0e:	20002737          	lui	a4,0x20002
10004c12:	4b070713          	addi	a4,a4,1200 # 200024b0 <g_otp_cfg>
10004c16:	531c                	lw	a5,32(a4)
10004c18:	76fd                	lui	a3,0xfffff
10004c1a:	8ff5                	and	a5,a5,a3
10004c1c:	2587e793          	ori	a5,a5,600
10004c20:	fc0106b7          	lui	a3,0xfc010
10004c24:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10004c26:	8ff5                	and	a5,a5,a3
10004c28:	00e406b7          	lui	a3,0xe40
10004c2c:	8fd5                	or	a5,a5,a3
10004c2e:	d31c                	sw	a5,32(a4)
10004c30:	b599                	j	10004a76 <otp_load_cfg+0xfa>
10004c32:	20002737          	lui	a4,0x20002
10004c36:	4b070713          	addi	a4,a4,1200 # 200024b0 <g_otp_cfg>
10004c3a:	535c                	lw	a5,36(a4)
10004c3c:	76fd                	lui	a3,0xfffff
10004c3e:	8ff5                	and	a5,a5,a3
10004c40:	6685                	lui	a3,0x1
10004c42:	96068693          	addi	a3,a3,-1696 # 960 <__STACK_SIZE+0x560>
10004c46:	8fd5                	or	a5,a5,a3
10004c48:	fc0106b7          	lui	a3,0xfc010
10004c4c:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10004c4e:	8ff5                	and	a5,a5,a3
10004c50:	02ab06b7          	lui	a3,0x2ab0
10004c54:	8fd5                	or	a5,a5,a3
10004c56:	d35c                	sw	a5,36(a4)
10004c58:	b535                	j	10004a84 <otp_load_cfg+0x108>
10004c5a:	20002737          	lui	a4,0x20002
10004c5e:	4b070713          	addi	a4,a4,1200 # 200024b0 <g_otp_cfg>
10004c62:	571c                	lw	a5,40(a4)
10004c64:	76fd                	lui	a3,0xfffff
10004c66:	8ff5                	and	a5,a5,a3
10004c68:	3207e793          	ori	a5,a5,800
10004c6c:	fc0106b7          	lui	a3,0xfc010
10004c70:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10004c72:	8ff5                	and	a5,a5,a3
10004c74:	00e406b7          	lui	a3,0xe40
10004c78:	8fd5                	or	a5,a5,a3
10004c7a:	d71c                	sw	a5,40(a4)
10004c7c:	bd19                	j	10004a92 <otp_load_cfg+0x116>
10004c7e:	200027b7          	lui	a5,0x20002
10004c82:	4b078793          	addi	a5,a5,1200 # 200024b0 <g_otp_cfg>
10004c86:	02c7d703          	lhu	a4,44(a5)
10004c8a:	3ff76713          	ori	a4,a4,1023
10004c8e:	02e79623          	sh	a4,44(a5)
10004c92:	bd01                	j	10004aa2 <otp_load_cfg+0x126>
10004c94:	200027b7          	lui	a5,0x20002
10004c98:	4b078793          	addi	a5,a5,1200 # 200024b0 <g_otp_cfg>
10004c9c:	0307d703          	lhu	a4,48(a5)
10004ca0:	76fd                	lui	a3,0xfffff
10004ca2:	8f75                	and	a4,a4,a3
10004ca4:	02e79823          	sh	a4,48(a5)
10004ca8:	b529                	j	10004ab2 <otp_load_cfg+0x136>
10004caa:	200027b7          	lui	a5,0x20002
10004cae:	4b078793          	addi	a5,a5,1200 # 200024b0 <g_otp_cfg>
10004cb2:	0327d703          	lhu	a4,50(a5)
10004cb6:	76fd                	lui	a3,0xfffff
10004cb8:	8f75                	and	a4,a4,a3
10004cba:	02e79923          	sh	a4,50(a5)
10004cbe:	b511                	j	10004ac2 <otp_load_cfg+0x146>
10004cc0:	20002737          	lui	a4,0x20002
10004cc4:	4b070713          	addi	a4,a4,1200 # 200024b0 <g_otp_cfg>
10004cc8:	03475783          	lhu	a5,52(a4)
10004ccc:	76fd                	lui	a3,0xfffff
10004cce:	8ff5                	and	a5,a5,a3
10004cd0:	40c7e793          	ori	a5,a5,1036
10004cd4:	02f71a23          	sh	a5,52(a4)
10004cd8:	bbed                	j	10004ad2 <otp_load_cfg+0x156>
10004cda:	20002737          	lui	a4,0x20002
10004cde:	4b070713          	addi	a4,a4,1200 # 200024b0 <g_otp_cfg>
10004ce2:	5f1c                	lw	a5,56(a4)
10004ce4:	800006b7          	lui	a3,0x80000
10004ce8:	8ff5                	and	a5,a5,a3
10004cea:	0357e793          	ori	a5,a5,53
10004cee:	df1c                	sw	a5,56(a4)
10004cf0:	bbc5                	j	10004ae0 <otp_load_cfg+0x164>
10004cf2:	20002737          	lui	a4,0x20002
10004cf6:	4b070713          	addi	a4,a4,1200 # 200024b0 <g_otp_cfg>
10004cfa:	5f5c                	lw	a5,60(a4)
10004cfc:	800006b7          	lui	a3,0x80000
10004d00:	8ff5                	and	a5,a5,a3
10004d02:	0003b6b7          	lui	a3,0x3b
10004d06:	98068693          	addi	a3,a3,-1664 # 3a980 <hal_clock.c.a748d34d+0x1ed48>
10004d0a:	8fd5                	or	a5,a5,a3
10004d0c:	df5c                	sw	a5,60(a4)
10004d0e:	b3c5                	j	10004aee <otp_load_cfg+0x172>
10004d10:	20002737          	lui	a4,0x20002
10004d14:	4b070713          	addi	a4,a4,1200 # 200024b0 <g_otp_cfg>
10004d18:	433c                	lw	a5,64(a4)
10004d1a:	76fd                	lui	a3,0xfffff
10004d1c:	8ff5                	and	a5,a5,a3
10004d1e:	6685                	lui	a3,0x1
10004d20:	bb868693          	addi	a3,a3,-1096 # bb8 <__STACK_SIZE+0x7b8>
10004d24:	8fd5                	or	a5,a5,a3
10004d26:	fc0106b7          	lui	a3,0xfc010
10004d2a:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10004d2c:	8ff5                	and	a5,a5,a3
10004d2e:	035506b7          	lui	a3,0x3550
10004d32:	8fd5                	or	a5,a5,a3
10004d34:	c33c                	sw	a5,64(a4)
10004d36:	b3d9                	j	10004afc <otp_load_cfg+0x180>
10004d38:	20002737          	lui	a4,0x20002
10004d3c:	4b070713          	addi	a4,a4,1200 # 200024b0 <g_otp_cfg>
10004d40:	437c                	lw	a5,68(a4)
10004d42:	76fd                	lui	a3,0xfffff
10004d44:	8ff5                	and	a5,a5,a3
10004d46:	7d07e793          	ori	a5,a5,2000
10004d4a:	fc0106b7          	lui	a3,0xfc010
10004d4e:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10004d50:	8ff5                	and	a5,a5,a3
10004d52:	023906b7          	lui	a3,0x2390
10004d56:	8fd5                	or	a5,a5,a3
10004d58:	c37c                	sw	a5,68(a4)
10004d5a:	8082                	ret

10004d5c <otp_apply_cfg>:
10004d5c:	400807b7          	lui	a5,0x40080
10004d60:	1047a603          	lw	a2,260(a5) # 40080104 <__StackTop+0x2007c104>
10004d64:	fffc4737          	lui	a4,0xfffc4
10004d68:	177d                	addi	a4,a4,-1 # fffc3fff <__StackTop+0xdffbffff>
10004d6a:	8e79                	and	a2,a2,a4
10004d6c:	20002737          	lui	a4,0x20002
10004d70:	4b070713          	addi	a4,a4,1200 # 200024b0 <g_otp_cfg>
10004d74:	00275683          	lhu	a3,2(a4)
10004d78:	8abd                	andi	a3,a3,15
10004d7a:	06ba                	slli	a3,a3,0xe
10004d7c:	8ed1                	or	a3,a3,a2
10004d7e:	10d7a223          	sw	a3,260(a5)
10004d82:	1087a603          	lw	a2,264(a5)
10004d86:	76c1                	lui	a3,0xffff0
10004d88:	0ff68693          	addi	a3,a3,255 # ffff00ff <__StackTop+0xdffec0ff>
10004d8c:	8e75                	and	a2,a2,a3
10004d8e:	00474683          	lbu	a3,4(a4)
10004d92:	06a2                	slli	a3,a3,0x8
10004d94:	8ed1                	or	a3,a3,a2
10004d96:	10d7a423          	sw	a3,264(a5)
10004d9a:	10c7a603          	lw	a2,268(a5)
10004d9e:	76e1                	lui	a3,0xffff8
10004da0:	07f68693          	addi	a3,a3,127 # ffff807f <__StackTop+0xdfff407f>
10004da4:	8e75                	and	a2,a2,a3
10004da6:	00674683          	lbu	a3,6(a4)
10004daa:	069e                	slli	a3,a3,0x7
10004dac:	8ed1                	or	a3,a3,a2
10004dae:	10d7a623          	sw	a3,268(a5)
10004db2:	1107a603          	lw	a2,272(a5)
10004db6:	ff0406b7          	lui	a3,0xff040
10004dba:	16fd                	addi	a3,a3,-1 # ff03ffff <__StackTop+0xdf03bfff>
10004dbc:	8e75                	and	a2,a2,a3
10004dbe:	5f14                	lw	a3,56(a4)
10004dc0:	06ca                	slli	a3,a3,0x12
10004dc2:	8ed1                	or	a3,a3,a2
10004dc4:	10d7a823          	sw	a3,272(a5)
10004dc8:	42002637          	lui	a2,0x42002
10004dcc:	4614                	lw	a3,8(a2)
10004dce:	880007b7          	lui	a5,0x88000
10004dd2:	17fd                	addi	a5,a5,-1 # 87ffffff <__StackTop+0x67ffbfff>
10004dd4:	8efd                	and	a3,a3,a5
10004dd6:	431c                	lw	a5,0(a4)
10004dd8:	8bbd                	andi	a5,a5,15
10004dda:	07ee                	slli	a5,a5,0x1b
10004ddc:	8fd5                	or	a5,a5,a3
10004dde:	c61c                	sw	a5,8(a2)
10004de0:	8082                	ret

10004de2 <cal_autolen_pkt_desc_offset>:
10004de2:	200027b7          	lui	a5,0x20002
10004de6:	4e078c23          	sb	zero,1272(a5) # 200024f8 <autolen_pkt_desc_offset>
10004dea:	200027b7          	lui	a5,0x20002
10004dee:	51c7c783          	lbu	a5,1308(a5) # 2000251c <rf_2g4_mgr+0x1c>
10004df2:	cf9d                	beqz	a5,10004e30 <cal_autolen_pkt_desc_offset+0x4e>
10004df4:	200027b7          	lui	a5,0x20002
10004df8:	51d7c783          	lbu	a5,1309(a5) # 2000251d <rf_2g4_mgr+0x1d>
10004dfc:	c791                	beqz	a5,10004e08 <cal_autolen_pkt_desc_offset+0x26>
10004dfe:	200027b7          	lui	a5,0x20002
10004e02:	4705                	li	a4,1
10004e04:	4ee78c23          	sb	a4,1272(a5) # 200024f8 <autolen_pkt_desc_offset>
10004e08:	200027b7          	lui	a5,0x20002
10004e0c:	4f878793          	addi	a5,a5,1272 # 200024f8 <autolen_pkt_desc_offset>
10004e10:	0007c703          	lbu	a4,0(a5)
10004e14:	00170693          	addi	a3,a4,1
10004e18:	00d78023          	sb	a3,0(a5)
10004e1c:	200027b7          	lui	a5,0x20002
10004e20:	51f7c783          	lbu	a5,1311(a5) # 2000251f <rf_2g4_mgr+0x1f>
10004e24:	c791                	beqz	a5,10004e30 <cal_autolen_pkt_desc_offset+0x4e>
10004e26:	0709                	addi	a4,a4,2
10004e28:	200027b7          	lui	a5,0x20002
10004e2c:	4ee78c23          	sb	a4,1272(a5) # 200024f8 <autolen_pkt_desc_offset>
10004e30:	8082                	ret

10004e32 <RF_2G4_DescInit_Mode>:
10004e32:	200027b7          	lui	a5,0x20002
10004e36:	58e7c703          	lbu	a4,1422(a5) # 2000258e <rf_2g4_thld+0x2>
10004e3a:	200027b7          	lui	a5,0x20002
10004e3e:	5e478793          	addi	a5,a5,1508 # 200025e4 <rf_common_desc_modem_rx>
10004e42:	08f50c63          	beq	a0,a5,10004eda <RF_2G4_DescInit_Mode+0xa8>
10004e46:	420026b7          	lui	a3,0x42002
10004e4a:	0c06a783          	lw	a5,192(a3) # 420020c0 <__StackTop+0x21ffe0c0>
10004e4e:	07f7f793          	andi	a5,a5,127
10004e52:	0cf6a023          	sw	a5,192(a3)
10004e56:	200027b7          	lui	a5,0x20002
10004e5a:	5027c783          	lbu	a5,1282(a5) # 20002502 <rf_2g4_mgr+0x2>
10004e5e:	46c5                	li	a3,17
10004e60:	cf95                	beqz	a5,10004e9c <RF_2G4_DescInit_Mode+0x6a>
10004e62:	4605                	li	a2,1
10004e64:	04c78463          	beq	a5,a2,10004eac <RF_2G4_DescInit_Mode+0x7a>
10004e68:	08000793          	li	a5,128
10004e6c:	42001637          	lui	a2,0x42001
10004e70:	00460593          	addi	a1,a2,4 # 42001004 <__StackTop+0x21ffd004>
10004e74:	c10c                	sw	a1,0(a0)
10004e76:	06c2                	slli	a3,a3,0x10
10004e78:	6589                	lui	a1,0x2
10004e7a:	8ecd                	or	a3,a3,a1
10004e7c:	c154                	sw	a3,4(a0)
10004e7e:	08c60693          	addi	a3,a2,140
10004e82:	c514                	sw	a3,8(a0)
10004e84:	0742                	slli	a4,a4,0x10
10004e86:	8f4d                	or	a4,a4,a1
10004e88:	c558                	sw	a4,12(a0)
10004e8a:	05060613          	addi	a2,a2,80
10004e8e:	c910                	sw	a2,16(a0)
10004e90:	07c2                	slli	a5,a5,0x10
10004e92:	8fcd                	or	a5,a5,a1
10004e94:	0087e793          	ori	a5,a5,8
10004e98:	c95c                	sw	a5,20(a0)
10004e9a:	8082                	ret
10004e9c:	46c5                	li	a3,17
10004e9e:	200027b7          	lui	a5,0x20002
10004ea2:	58c7c703          	lbu	a4,1420(a5) # 2000258c <rf_2g4_thld>
10004ea6:	08000793          	li	a5,128
10004eaa:	b7c9                	j	10004e6c <RF_2G4_DescInit_Mode+0x3a>
10004eac:	420026b7          	lui	a3,0x42002
10004eb0:	0c06a703          	lw	a4,192(a3) # 420020c0 <__StackTop+0x21ffe0c0>
10004eb4:	08076713          	ori	a4,a4,128
10004eb8:	0ce6a023          	sw	a4,192(a3)
10004ebc:	20002737          	lui	a4,0x20002
10004ec0:	5e470713          	addi	a4,a4,1508 # 200025e4 <rf_common_desc_modem_rx>
10004ec4:	468d                	li	a3,3
10004ec6:	00e50363          	beq	a0,a4,10004ecc <RF_2G4_DescInit_Mode+0x9a>
10004eca:	86be                	mv	a3,a5
10004ecc:	200027b7          	lui	a5,0x20002
10004ed0:	58d7c703          	lbu	a4,1421(a5) # 2000258d <rf_2g4_thld+0x1>
10004ed4:	08400793          	li	a5,132
10004ed8:	bf51                	j	10004e6c <RF_2G4_DescInit_Mode+0x3a>
10004eda:	420026b7          	lui	a3,0x42002
10004ede:	0c06a783          	lw	a5,192(a3) # 420020c0 <__StackTop+0x21ffe0c0>
10004ee2:	07f7f793          	andi	a5,a5,127
10004ee6:	0cf6a023          	sw	a5,192(a3)
10004eea:	200027b7          	lui	a5,0x20002
10004eee:	5027c783          	lbu	a5,1282(a5) # 20002502 <rf_2g4_mgr+0x2>
10004ef2:	4685                	li	a3,1
10004ef4:	f7bd                	bnez	a5,10004e62 <RF_2G4_DescInit_Mode+0x30>
10004ef6:	4685                	li	a3,1
10004ef8:	b75d                	j	10004e9e <RF_2G4_DescInit_Mode+0x6c>

10004efa <RF_2G4_UpdateDesc_TxCommon>:
10004efa:	20002537          	lui	a0,0x20002
10004efe:	59450513          	addi	a0,a0,1428 # 20002594 <rf_2g4_tx_pkt_desc>
10004f02:	200027b7          	lui	a5,0x20002
10004f06:	53c78793          	addi	a5,a5,1340 # 2000253c <rf_2g4_preamble>
10004f0a:	c11c                	sw	a5,0(a0)
10004f0c:	200026b7          	lui	a3,0x20002
10004f10:	50068693          	addi	a3,a3,1280 # 20002500 <rf_2g4_mgr>
10004f14:	0036c703          	lbu	a4,3(a3)
10004f18:	070e                	slli	a4,a4,0x3
10004f1a:	177d                	addi	a4,a4,-1
10004f1c:	0742                	slli	a4,a4,0x10
10004f1e:	6605                	lui	a2,0x1
10004f20:	8f51                	or	a4,a4,a2
10004f22:	c158                	sw	a4,4(a0)
10004f24:	00468793          	addi	a5,a3,4
10004f28:	c51c                	sw	a5,8(a0)
10004f2a:	00c6c783          	lbu	a5,12(a3)
10004f2e:	078e                	slli	a5,a5,0x3
10004f30:	17fd                	addi	a5,a5,-1
10004f32:	07c2                	slli	a5,a5,0x10
10004f34:	8fd1                	or	a5,a5,a2
10004f36:	c55c                	sw	a5,12(a0)
10004f38:	0521                	addi	a0,a0,8
10004f3a:	8082                	ret

10004f3c <RF_2G4_UpdateDesc_TxPkt>:
10004f3c:	1131                	addi	sp,sp,-20
10004f3e:	c806                	sw	ra,16(sp)
10004f40:	c622                	sw	s0,12(sp)
10004f42:	c426                	sw	s1,8(sp)
10004f44:	20002437          	lui	s0,0x20002
10004f48:	50040413          	addi	s0,s0,1280 # 20002500 <rf_2g4_mgr>
10004f4c:	00f44783          	lbu	a5,15(s0)
10004f50:	079a                	slli	a5,a5,0x6
10004f52:	0407f793          	andi	a5,a5,64
10004f56:	c03e                	sw	a5,0(sp)
10004f58:	01244783          	lbu	a5,18(s0)
10004f5c:	0792                	slli	a5,a5,0x4
10004f5e:	8bc1                	andi	a5,a5,16
10004f60:	c23e                	sw	a5,4(sp)
10004f62:	00179493          	slli	s1,a5,0x1
10004f66:	3f51                	jal	10004efa <RF_2G4_UpdateDesc_TxCommon>
10004f68:	00850713          	addi	a4,a0,8
10004f6c:	505c                	lw	a5,36(s0)
10004f6e:	0087d693          	srli	a3,a5,0x8
10004f72:	02344603          	lbu	a2,35(s0)
10004f76:	0ff7f793          	zext.b	a5,a5
10004f7a:	07a2                	slli	a5,a5,0x8
10004f7c:	8fd1                	or	a5,a5,a2
10004f7e:	40f687b3          	sub	a5,a3,a5
10004f82:	200026b7          	lui	a3,0x20002
10004f86:	58f69823          	sh	a5,1424(a3) # 20002590 <rf_2g4_trans_len>
10004f8a:	01c44783          	lbu	a5,28(s0)
10004f8e:	c7b5                	beqz	a5,10004ffa <RF_2G4_UpdateDesc_TxPkt+0xbe>
10004f90:	200027b7          	lui	a5,0x20002
10004f94:	51d7c783          	lbu	a5,1309(a5) # 2000251d <rf_2g4_mgr+0x1d>
10004f98:	c79d                	beqz	a5,10004fc6 <RF_2G4_UpdateDesc_TxPkt+0x8a>
10004f9a:	20002737          	lui	a4,0x20002
10004f9e:	50070713          	addi	a4,a4,1280 # 20002500 <rf_2g4_mgr>
10004fa2:	01e70793          	addi	a5,a4,30
10004fa6:	c51c                	sw	a5,8(a0)
10004fa8:	01d74783          	lbu	a5,29(a4)
10004fac:	17fd                	addi	a5,a5,-1
10004fae:	07c2                	slli	a5,a5,0x10
10004fb0:	01174703          	lbu	a4,17(a4)
10004fb4:	8f45                	or	a4,a4,s1
10004fb6:	8fd9                	or	a5,a5,a4
10004fb8:	4702                	lw	a4,0(sp)
10004fba:	8fd9                	or	a5,a5,a4
10004fbc:	6705                	lui	a4,0x1
10004fbe:	8fd9                	or	a5,a5,a4
10004fc0:	c55c                	sw	a5,12(a0)
10004fc2:	01050713          	addi	a4,a0,16
10004fc6:	200027b7          	lui	a5,0x20002
10004fca:	59078793          	addi	a5,a5,1424 # 20002590 <rf_2g4_trans_len>
10004fce:	c31c                	sw	a5,0(a4)
10004fd0:	200026b7          	lui	a3,0x20002
10004fd4:	50068693          	addi	a3,a3,1280 # 20002500 <rf_2g4_mgr>
10004fd8:	01c6c783          	lbu	a5,28(a3)
10004fdc:	17fd                	addi	a5,a5,-1
10004fde:	07c2                	slli	a5,a5,0x10
10004fe0:	0116c603          	lbu	a2,17(a3)
10004fe4:	8e45                	or	a2,a2,s1
10004fe6:	8fd1                	or	a5,a5,a2
10004fe8:	4602                	lw	a2,0(sp)
10004fea:	8fd1                	or	a5,a5,a2
10004fec:	6605                	lui	a2,0x1
10004fee:	8fd1                	or	a5,a5,a2
10004ff0:	c35c                	sw	a5,4(a4)
10004ff2:	01f6c783          	lbu	a5,31(a3)
10004ff6:	ebb9                	bnez	a5,1000504c <RF_2G4_UpdateDesc_TxPkt+0x110>
10004ff8:	0721                	addi	a4,a4,8 # 1008 <__STACK_SIZE+0xc08>
10004ffa:	200026b7          	lui	a3,0x20002
10004ffe:	50068693          	addi	a3,a3,1280 # 20002500 <rf_2g4_mgr>
10005002:	0236c603          	lbu	a2,35(a3)
10005006:	0246c783          	lbu	a5,36(a3)
1000500a:	07a2                	slli	a5,a5,0x8
1000500c:	8fd1                	or	a5,a5,a2
1000500e:	20002637          	lui	a2,0x20002
10005012:	4fc62603          	lw	a2,1276(a2) # 200024fc <rf_2g4_fifo>
10005016:	97b2                	add	a5,a5,a2
10005018:	c31c                	sw	a5,0(a4)
1000501a:	200027b7          	lui	a5,0x20002
1000501e:	5907d783          	lhu	a5,1424(a5) # 20002590 <rf_2g4_trans_len>
10005022:	078e                	slli	a5,a5,0x3
10005024:	17fd                	addi	a5,a5,-1
10005026:	07c2                	slli	a5,a5,0x10
10005028:	0116c683          	lbu	a3,17(a3)
1000502c:	8cd5                	or	s1,s1,a3
1000502e:	8fc5                	or	a5,a5,s1
10005030:	4692                	lw	a3,4(sp)
10005032:	8fd5                	or	a5,a5,a3
10005034:	4682                	lw	a3,0(sp)
10005036:	8fd5                	or	a5,a5,a3
10005038:	6685                	lui	a3,0x1
1000503a:	8fd5                	or	a5,a5,a3
1000503c:	0087e793          	ori	a5,a5,8
10005040:	c35c                	sw	a5,4(a4)
10005042:	40c2                	lw	ra,16(sp)
10005044:	4432                	lw	s0,12(sp)
10005046:	44a2                	lw	s1,8(sp)
10005048:	0151                	addi	sp,sp,20
1000504a:	8082                	ret
1000504c:	200026b7          	lui	a3,0x20002
10005050:	50068693          	addi	a3,a3,1280 # 20002500 <rf_2g4_mgr>
10005054:	02068793          	addi	a5,a3,32
10005058:	c71c                	sw	a5,8(a4)
1000505a:	01f6c783          	lbu	a5,31(a3)
1000505e:	17fd                	addi	a5,a5,-1
10005060:	07c2                	slli	a5,a5,0x10
10005062:	0116c683          	lbu	a3,17(a3)
10005066:	8ec5                	or	a3,a3,s1
10005068:	8fd5                	or	a5,a5,a3
1000506a:	4682                	lw	a3,0(sp)
1000506c:	8fd5                	or	a5,a5,a3
1000506e:	6685                	lui	a3,0x1
10005070:	8fd5                	or	a5,a5,a3
10005072:	c75c                	sw	a5,12(a4)
10005074:	0741                	addi	a4,a4,16
10005076:	b751                	j	10004ffa <RF_2G4_UpdateDesc_TxPkt+0xbe>

10005078 <reverse8>:
10005078:	00151793          	slli	a5,a0,0x1
1000507c:	8505                	srai	a0,a0,0x1
1000507e:	05557713          	andi	a4,a0,85
10005082:	0aa7f513          	andi	a0,a5,170
10005086:	8d59                	or	a0,a0,a4
10005088:	00251793          	slli	a5,a0,0x2
1000508c:	8509                	srai	a0,a0,0x2
1000508e:	03357513          	andi	a0,a0,51
10005092:	0cc7f793          	andi	a5,a5,204
10005096:	8d5d                	or	a0,a0,a5
10005098:	00451793          	slli	a5,a0,0x4
1000509c:	8111                	srli	a0,a0,0x4
1000509e:	8d5d                	or	a0,a0,a5
100050a0:	0ff57513          	zext.b	a0,a0
100050a4:	8082                	ret

100050a6 <omw_svc_2g4_set_phy_divisor>:
100050a6:	87aa                	mv	a5,a0
100050a8:	e111                	bnez	a0,100050ac <omw_svc_2g4_set_phy_divisor+0x6>
100050aa:	4785                	li	a5,1
100050ac:	0ff7f793          	zext.b	a5,a5
100050b0:	20002737          	lui	a4,0x20002
100050b4:	50274683          	lbu	a3,1282(a4) # 20002502 <rf_2g4_mgr+0x2>
100050b8:	4705                	li	a4,1
100050ba:	04d77163          	bgeu	a4,a3,100050fc <omw_svc_2g4_set_phy_divisor+0x56>
100050be:	00279713          	slli	a4,a5,0x2
100050c2:	973e                	add	a4,a4,a5
100050c4:	0746                	slli	a4,a4,0x11
100050c6:	6695                	lui	a3,0x5
100050c8:	06a1                	addi	a3,a3,8 # 5008 <__RAM_SIZE+0x1008>
100050ca:	8f55                	or	a4,a4,a3
100050cc:	200006b7          	lui	a3,0x20000
100050d0:	3ae6aa23          	sw	a4,948(a3) # 200003b4 <rf_common_desc_tx_end_delay+0x4>
100050d4:	4705                	li	a4,1
100050d6:	02a77b63          	bgeu	a4,a0,1000510c <omw_svc_2g4_set_phy_divisor+0x66>
100050da:	0ff78693          	addi	a3,a5,255
100050de:	42001737          	lui	a4,0x42001
100050e2:	06d71823          	sh	a3,112(a4) # 42001070 <__StackTop+0x21ffd070>
100050e6:	42000737          	lui	a4,0x42000
100050ea:	4685                	li	a3,1
100050ec:	0cd707a3          	sb	a3,207(a4) # 420000cf <__StackTop+0x21ffc0cf>
100050f0:	6741                	lui	a4,0x10
100050f2:	97ba                	add	a5,a5,a4
100050f4:	42000737          	lui	a4,0x42000
100050f8:	cf7c                	sw	a5,92(a4)
100050fa:	8082                	ret
100050fc:	00279713          	slli	a4,a5,0x2
10005100:	973e                	add	a4,a4,a5
10005102:	0742                	slli	a4,a4,0x10
10005104:	6695                	lui	a3,0x5
10005106:	06a1                	addi	a3,a3,8 # 5008 <__RAM_SIZE+0x1008>
10005108:	8f55                	or	a4,a4,a3
1000510a:	b7c9                	j	100050cc <omw_svc_2g4_set_phy_divisor+0x26>
1000510c:	42001737          	lui	a4,0x42001
10005110:	06071823          	sh	zero,112(a4) # 42001070 <__StackTop+0x21ffd070>
10005114:	42000737          	lui	a4,0x42000
10005118:	0c0707a3          	sb	zero,207(a4) # 420000cf <__StackTop+0x21ffc0cf>
1000511c:	bfd1                	j	100050f0 <omw_svc_2g4_set_phy_divisor+0x4a>

1000511e <RF_2G4_PrepareStart>:
1000511e:	1151                	addi	sp,sp,-12
10005120:	c406                	sw	ra,8(sp)
10005122:	c222                	sw	s0,4(sp)
10005124:	c026                	sw	s1,0(sp)
10005126:	20002437          	lui	s0,0x20002
1000512a:	50040413          	addi	s0,s0,1280 # 20002500 <rf_2g4_mgr>
1000512e:	00244703          	lbu	a4,2(s0)
10005132:	100077b7          	lui	a5,0x10007
10005136:	bcc78793          	addi	a5,a5,-1076 # 10006bcc <freq_ratios>
1000513a:	97ba                	add	a5,a5,a4
1000513c:	0007c503          	lbu	a0,0(a5)
10005140:	379d                	jal	100050a6 <omw_svc_2g4_set_phy_divisor>
10005142:	4048                	lw	a0,4(s0)
10005144:	0fffc097          	auipc	ra,0xfffc
10005148:	f96080e7          	jalr	-106(ra) # 200010da <omw_svc_2g4_set_access_word>
1000514c:	01344783          	lbu	a5,19(s0)
10005150:	420004b7          	lui	s1,0x42000
10005154:	ccdc                	sw	a5,28(s1)
10005156:	485c                	lw	a5,20(s0)
10005158:	d09c                	sw	a5,32(s1)
1000515a:	4c1c                	lw	a5,24(s0)
1000515c:	d0dc                	sw	a5,36(s1)
1000515e:	01c44783          	lbu	a5,28(s0)
10005162:	04f48a23          	sb	a5,84(s1) # 42000054 <__StackTop+0x21ffc054>
10005166:	20002537          	lui	a0,0x20002
1000516a:	5fc50513          	addi	a0,a0,1532 # 200025fc <rf_common_desc_modem_tx>
1000516e:	31d1                	jal	10004e32 <RF_2G4_DescInit_Mode>
10005170:	20002537          	lui	a0,0x20002
10005174:	5e450513          	addi	a0,a0,1508 # 200025e4 <rf_common_desc_modem_rx>
10005178:	396d                	jal	10004e32 <RF_2G4_DescInit_Mode>
1000517a:	01044783          	lbu	a5,16(s0)
1000517e:	00f49a23          	sh	a5,20(s1)
10005182:	00045583          	lhu	a1,0(s0)
10005186:	20000537          	lui	a0,0x20000
1000518a:	54c50513          	addi	a0,a0,1356 # 2000054c <rf_common_desc_tx_setfreq>
1000518e:	0fffc097          	auipc	ra,0xfffc
10005192:	4ae080e7          	jalr	1198(ra) # 2000163c <RADIO_CommonDescInit_SetFreq>
10005196:	00045583          	lhu	a1,0(s0)
1000519a:	20000537          	lui	a0,0x20000
1000519e:	4bc50513          	addi	a0,a0,1212 # 200004bc <rf_common_desc_rx_setfreq>
100051a2:	0fffc097          	auipc	ra,0xfffc
100051a6:	49a080e7          	jalr	1178(ra) # 2000163c <RADIO_CommonDescInit_SetFreq>
100051aa:	200007b7          	lui	a5,0x20000
100051ae:	26078793          	addi	a5,a5,608 # 20000260 <rf_2g4_common_desc_pll_delay>
100051b2:	0047d703          	lhu	a4,4(a5)
100051b6:	001e06b7          	lui	a3,0x1e0
100051ba:	8f55                	or	a4,a4,a3
100051bc:	c3d8                	sw	a4,4(a5)
100051be:	20000737          	lui	a4,0x20000
100051c2:	200027b7          	lui	a5,0x20002
100051c6:	59478793          	addi	a5,a5,1428 # 20002594 <rf_2g4_tx_pkt_desc>
100051ca:	2ef72823          	sw	a5,752(a4) # 200002f0 <rf_call_desc_list_tx_process+0x38>
100051ce:	20000737          	lui	a4,0x20000
100051d2:	200027b7          	lui	a5,0x20002
100051d6:	54c78793          	addi	a5,a5,1356 # 2000254c <rf_2g4_rx_pkt_desc>
100051da:	28f72c23          	sw	a5,664(a4) # 20000298 <rf_call_desc_list_rx_process+0x30>
100051de:	4cbc                	lw	a5,88(s1)
100051e0:	83a1                	srli	a5,a5,0x8
100051e2:	8b85                	andi	a5,a5,1
100051e4:	00444703          	lbu	a4,4(s0)
100051e8:	8b05                	andi	a4,a4,1
100051ea:	05500693          	li	a3,85
100051ee:	02e78f63          	beq	a5,a4,1000522c <RF_2G4_PrepareStart+0x10e>
100051f2:	200027b7          	lui	a5,0x20002
100051f6:	5037c703          	lbu	a4,1283(a5) # 20002503 <rf_2g4_mgr+0x3>
100051fa:	cb19                	beqz	a4,10005210 <RF_2G4_PrepareStart+0xf2>
100051fc:	200027b7          	lui	a5,0x20002
10005200:	53c78793          	addi	a5,a5,1340 # 2000253c <rf_2g4_preamble>
10005204:	973e                	add	a4,a4,a5
10005206:	00d78023          	sb	a3,0(a5)
1000520a:	0785                	addi	a5,a5,1
1000520c:	fee79de3          	bne	a5,a4,10005206 <RF_2G4_PrepareStart+0xe8>
10005210:	200027b7          	lui	a5,0x20002
10005214:	50078793          	addi	a5,a5,1280 # 20002500 <rf_2g4_mgr>
10005218:	4705                	li	a4,1
1000521a:	02e787a3          	sb	a4,47(a5)
1000521e:	02078823          	sb	zero,48(a5)
10005222:	40a2                	lw	ra,8(sp)
10005224:	4412                	lw	s0,4(sp)
10005226:	4482                	lw	s1,0(sp)
10005228:	0131                	addi	sp,sp,12
1000522a:	8082                	ret
1000522c:	0aa00693          	li	a3,170
10005230:	b7c9                	j	100051f2 <RF_2G4_PrepareStart+0xd4>

10005232 <RF_2G4_UpdateDesc_RxPkt>:
10005232:	1131                	addi	sp,sp,-20
10005234:	c806                	sw	ra,16(sp)
10005236:	c622                	sw	s0,12(sp)
10005238:	c426                	sw	s1,8(sp)
1000523a:	200024b7          	lui	s1,0x20002
1000523e:	50048493          	addi	s1,s1,1280 # 20002500 <rf_2g4_mgr>
10005242:	00f4c783          	lbu	a5,15(s1)
10005246:	079a                	slli	a5,a5,0x6
10005248:	0407f793          	andi	a5,a5,64
1000524c:	c03e                	sw	a5,0(sp)
1000524e:	0124c403          	lbu	s0,18(s1)
10005252:	0412                	slli	s0,s0,0x4
10005254:	8841                	andi	s0,s0,16
10005256:	00141713          	slli	a4,s0,0x1
1000525a:	c23a                	sw	a4,4(sp)
1000525c:	44c8                	lw	a0,12(s1)
1000525e:	8121                	srli	a0,a0,0x8
10005260:	0542                	slli	a0,a0,0x10
10005262:	8141                	srli	a0,a0,0x10
10005264:	0fffc097          	auipc	ra,0xfffc
10005268:	e60080e7          	jalr	-416(ra) # 200010c4 <omw_svc_2g4_update_rx_to>
1000526c:	200027b7          	lui	a5,0x20002
10005270:	6711                	lui	a4,0x4
10005272:	54e7ac23          	sw	a4,1368(a5) # 20002558 <rf_2g4_rx_pkt_desc+0xc>
10005276:	01c4c683          	lbu	a3,28(s1)
1000527a:	c2e1                	beqz	a3,1000533a <RF_2G4_UpdateDesc_RxPkt+0x108>
1000527c:	200027b7          	lui	a5,0x20002
10005280:	51d7c703          	lbu	a4,1309(a5) # 2000251d <rf_2g4_mgr+0x1d>
10005284:	cb05                	beqz	a4,100052b4 <RF_2G4_UpdateDesc_RxPkt+0x82>
10005286:	200027b7          	lui	a5,0x20002
1000528a:	54c78793          	addi	a5,a5,1356 # 2000254c <rf_2g4_rx_pkt_desc>
1000528e:	20002637          	lui	a2,0x20002
10005292:	50060613          	addi	a2,a2,1280 # 20002500 <rf_2g4_mgr>
10005296:	01e60593          	addi	a1,a2,30
1000529a:	cb8c                	sw	a1,16(a5)
1000529c:	177d                	addi	a4,a4,-1 # 3fff <__STACK_SIZE+0x3bff>
1000529e:	0742                	slli	a4,a4,0x10
100052a0:	01164603          	lbu	a2,17(a2)
100052a4:	8f51                	or	a4,a4,a2
100052a6:	4602                	lw	a2,0(sp)
100052a8:	8f51                	or	a4,a4,a2
100052aa:	4612                	lw	a2,4(sp)
100052ac:	8f51                	or	a4,a4,a2
100052ae:	cbd8                	sw	a4,20(a5)
100052b0:	07e1                	addi	a5,a5,24
100052b2:	a029                	j	100052bc <RF_2G4_UpdateDesc_RxPkt+0x8a>
100052b4:	200027b7          	lui	a5,0x20002
100052b8:	55c78793          	addi	a5,a5,1372 # 2000255c <rf_2g4_rx_pkt_desc+0x10>
100052bc:	20002737          	lui	a4,0x20002
100052c0:	50070713          	addi	a4,a4,1280 # 20002500 <rf_2g4_mgr>
100052c4:	02570613          	addi	a2,a4,37
100052c8:	c390                	sw	a2,0(a5)
100052ca:	01174603          	lbu	a2,17(a4)
100052ce:	4582                	lw	a1,0(sp)
100052d0:	8dd1                	or	a1,a1,a2
100052d2:	4512                	lw	a0,4(sp)
100052d4:	8dc9                	or	a1,a1,a0
100052d6:	16fd                	addi	a3,a3,-1 # 1dffff <__ROM_SIZE+0x19ffff>
100052d8:	06c2                	slli	a3,a3,0x10
100052da:	8ecd                	or	a3,a3,a1
100052dc:	1006e693          	ori	a3,a3,256
100052e0:	c3d4                	sw	a3,4(a5)
100052e2:	01f74703          	lbu	a4,31(a4)
100052e6:	ef1d                	bnez	a4,10005324 <RF_2G4_UpdateDesc_RxPkt+0xf2>
100052e8:	07a1                	addi	a5,a5,8
100052ea:	20002737          	lui	a4,0x20002
100052ee:	4fc72703          	lw	a4,1276(a4) # 200024fc <rf_2g4_fifo>
100052f2:	c398                	sw	a4,0(a5)
100052f4:	20002737          	lui	a4,0x20002
100052f8:	52072703          	lw	a4,1312(a4) # 20002520 <rf_2g4_mgr+0x20>
100052fc:	8321                	srli	a4,a4,0x8
100052fe:	0742                	slli	a4,a4,0x10
10005300:	4692                	lw	a3,4(sp)
10005302:	8e55                	or	a2,a2,a3
10005304:	8f51                	or	a4,a4,a2
10005306:	4682                	lw	a3,0(sp)
10005308:	8f55                	or	a4,a4,a3
1000530a:	8c59                	or	s0,s0,a4
1000530c:	20046413          	ori	s0,s0,512
10005310:	c3c0                	sw	s0,4(a5)
10005312:	43d8                	lw	a4,4(a5)
10005314:	00876713          	ori	a4,a4,8
10005318:	c3d8                	sw	a4,4(a5)
1000531a:	40c2                	lw	ra,16(sp)
1000531c:	4432                	lw	s0,12(sp)
1000531e:	44a2                	lw	s1,8(sp)
10005320:	0151                	addi	sp,sp,20
10005322:	8082                	ret
10005324:	200026b7          	lui	a3,0x20002
10005328:	52068693          	addi	a3,a3,1312 # 20002520 <rf_2g4_mgr+0x20>
1000532c:	c794                	sw	a3,8(a5)
1000532e:	177d                	addi	a4,a4,-1
10005330:	0742                	slli	a4,a4,0x10
10005332:	8dd9                	or	a1,a1,a4
10005334:	c7cc                	sw	a1,12(a5)
10005336:	07c1                	addi	a5,a5,16
10005338:	bf4d                	j	100052ea <RF_2G4_UpdateDesc_RxPkt+0xb8>
1000533a:	200027b7          	lui	a5,0x20002
1000533e:	54c78793          	addi	a5,a5,1356 # 2000254c <rf_2g4_rx_pkt_desc>
10005342:	20002737          	lui	a4,0x20002
10005346:	4fc72703          	lw	a4,1276(a4) # 200024fc <rf_2g4_fifo>
1000534a:	cb98                	sw	a4,16(a5)
1000534c:	200026b7          	lui	a3,0x20002
10005350:	50068693          	addi	a3,a3,1280 # 20002500 <rf_2g4_mgr>
10005354:	52d8                	lw	a4,36(a3)
10005356:	8321                	srli	a4,a4,0x8
10005358:	0742                	slli	a4,a4,0x10
1000535a:	8341                	srli	a4,a4,0x10
1000535c:	070e                	slli	a4,a4,0x3
1000535e:	177d                	addi	a4,a4,-1
10005360:	0742                	slli	a4,a4,0x10
10005362:	0116c683          	lbu	a3,17(a3)
10005366:	8f55                	or	a4,a4,a3
10005368:	8c59                	or	s0,s0,a4
1000536a:	4702                	lw	a4,0(sp)
1000536c:	8c59                	or	s0,s0,a4
1000536e:	4712                	lw	a4,4(sp)
10005370:	8c59                	or	s0,s0,a4
10005372:	cbc0                	sw	s0,20(a5)
10005374:	07c1                	addi	a5,a5,16
10005376:	bf71                	j	10005312 <RF_2G4_UpdateDesc_RxPkt+0xe0>

10005378 <omw_svc_2g4_init>:
10005378:	1151                	addi	sp,sp,-12
1000537a:	c406                	sw	ra,8(sp)
1000537c:	85aa                	mv	a1,a0
1000537e:	200027b7          	lui	a5,0x20002
10005382:	58c78793          	addi	a5,a5,1420 # 2000258c <rf_2g4_thld>
10005386:	4709                	li	a4,2
10005388:	00e78023          	sb	a4,0(a5)
1000538c:	00e780a3          	sb	a4,1(a5)
10005390:	00e78123          	sb	a4,2(a5)
10005394:	00e781a3          	sb	a4,3(a5)
10005398:	03b00613          	li	a2,59
1000539c:	20002537          	lui	a0,0x20002
100053a0:	50050513          	addi	a0,a0,1280 # 20002500 <rf_2g4_mgr>
100053a4:	43d000ef          	jal	10005fe0 <memcpy>
100053a8:	3c2d                	jal	10004de2 <cal_autolen_pkt_desc_offset>
100053aa:	40a2                	lw	ra,8(sp)
100053ac:	0131                	addi	sp,sp,12
100053ae:	8082                	ret

100053b0 <omw_rf_init>:
100053b0:	1151                	addi	sp,sp,-12
100053b2:	c406                	sw	ra,8(sp)
100053b4:	420006b7          	lui	a3,0x42000
100053b8:	6605                	lui	a2,0x1
100053ba:	70160793          	addi	a5,a2,1793 # 1701 <__STACK_SIZE+0x1301>
100053be:	10f69023          	sh	a5,256(a3) # 42000100 <__StackTop+0x21ffc100>
100053c2:	478d                	li	a5,3
100053c4:	06f68023          	sb	a5,96(a3)
100053c8:	e08007b7          	lui	a5,0xe0800
100053cc:	43d8                	lw	a4,4(a5)
100053ce:	8355                	srli	a4,a4,0x15
100053d0:	00f77793          	andi	a5,a4,15
100053d4:	4721                	li	a4,8
100053d6:	8f1d                	sub	a4,a4,a5
100053d8:	e08015b7          	lui	a1,0xe0801
100053dc:	04b5c783          	lbu	a5,75(a1) # e080104b <__StackTop+0xc07fd04b>
100053e0:	0ff7f513          	zext.b	a0,a5
100053e4:	0ff00793          	li	a5,255
100053e8:	00e797b3          	sll	a5,a5,a4
100053ec:	fff7c793          	not	a5,a5
100053f0:	8fe9                	and	a5,a5,a0
100053f2:	4511                	li	a0,4
100053f4:	00e51733          	sll	a4,a0,a4
100053f8:	8fd9                	or	a5,a5,a4
100053fa:	0ff7f793          	zext.b	a5,a5
100053fe:	04f585a3          	sb	a5,75(a1)
10005402:	0495c783          	lbu	a5,73(a1)
10005406:	0ff7f793          	zext.b	a5,a5
1000540a:	0017e793          	ori	a5,a5,1
1000540e:	04f584a3          	sb	a5,73(a1)
10005412:	02f00713          	li	a4,47
10005416:	0ce6a623          	sw	a4,204(a3)
1000541a:	77fd                	lui	a5,0xfffff
1000541c:	70078793          	addi	a5,a5,1792 # fffff700 <__StackTop+0xdfffb700>
10005420:	00f69423          	sh	a5,8(a3)
10005424:	420017b7          	lui	a5,0x42001
10005428:	a0160613          	addi	a2,a2,-1535
1000542c:	db90                	sw	a2,48(a5)
1000542e:	0ca68723          	sb	a0,206(a3)
10005432:	02c00713          	li	a4,44
10005436:	10e79023          	sh	a4,256(a5) # 42001100 <__StackTop+0x21ffd100>
1000543a:	24ad                	jal	100056a4 <RF_OnChip_Init>
1000543c:	40a2                	lw	ra,8(sp)
1000543e:	0131                	addi	sp,sp,12
10005440:	8082                	ret

10005442 <rf_get_ad_pll_counter>:
10005442:	1131                	addi	sp,sp,-20
10005444:	c806                	sw	ra,16(sp)
10005446:	c622                	sw	s0,12(sp)
10005448:	c426                	sw	s1,8(sp)
1000544a:	c02a                	sw	a0,0(sp)
1000544c:	c22e                	sw	a1,4(sp)
1000544e:	4415                	li	s0,5
10005450:	4481                	li	s1,0
10005452:	400006b7          	lui	a3,0x40000
10005456:	1846a783          	lw	a5,388(a3) # 40000184 <__StackTop+0x1fffc184>
1000545a:	7741                	lui	a4,0xffff0
1000545c:	8ff9                	and	a5,a5,a4
1000545e:	4712                	lw	a4,4(sp)
10005460:	8fd9                	or	a5,a5,a4
10005462:	18f6a223          	sw	a5,388(a3)
10005466:	4502                	lw	a0,0(sp)
10005468:	0fffc097          	auipc	ra,0xfffc
1000546c:	318080e7          	jalr	792(ra) # 20001780 <_rf_kvco_read_y>
10005470:	94aa                	add	s1,s1,a0
10005472:	147d                	addi	s0,s0,-1
10005474:	fc79                	bnez	s0,10005452 <rf_get_ad_pll_counter+0x10>
10005476:	4515                	li	a0,5
10005478:	02a4d533          	divu	a0,s1,a0
1000547c:	40c2                	lw	ra,16(sp)
1000547e:	4432                	lw	s0,12(sp)
10005480:	44a2                	lw	s1,8(sp)
10005482:	0151                	addi	sp,sp,20
10005484:	8082                	ret

10005486 <omw_set_gpadc_busy>:
10005486:	c141                	beqz	a0,10005506 <omw_set_gpadc_busy+0x80>
10005488:	400806b7          	lui	a3,0x40080
1000548c:	1046a703          	lw	a4,260(a3) # 40080104 <__StackTop+0x2007c104>
10005490:	200027b7          	lui	a5,0x20002
10005494:	60e7ae23          	sw	a4,1564(a5) # 2000261c <bk_0x40080104>
10005498:	42002737          	lui	a4,0x42002
1000549c:	4350                	lw	a2,4(a4)
1000549e:	200027b7          	lui	a5,0x20002
100054a2:	62c7a023          	sw	a2,1568(a5) # 20002620 <bk_0x42002004>
100054a6:	4710                	lw	a2,8(a4)
100054a8:	200027b7          	lui	a5,0x20002
100054ac:	62c7a223          	sw	a2,1572(a5) # 20002624 <bk_0x42002008>
100054b0:	471c                	lw	a5,8(a4)
100054b2:	880005b7          	lui	a1,0x88000
100054b6:	15fd                	addi	a1,a1,-1 # 87ffffff <__StackTop+0x67ffbfff>
100054b8:	8dfd                	and	a1,a1,a5
100054ba:	20002637          	lui	a2,0x20002
100054be:	4b060613          	addi	a2,a2,1200 # 200024b0 <g_otp_cfg>
100054c2:	421c                	lw	a5,0(a2)
100054c4:	8bbd                	andi	a5,a5,15
100054c6:	07ee                	slli	a5,a5,0x1b
100054c8:	8fcd                	or	a5,a5,a1
100054ca:	c71c                	sw	a5,8(a4)
100054cc:	1046a783          	lw	a5,260(a3)
100054d0:	fffc45b7          	lui	a1,0xfffc4
100054d4:	15fd                	addi	a1,a1,-1 # fffc3fff <__StackTop+0xdffbffff>
100054d6:	8dfd                	and	a1,a1,a5
100054d8:	00265783          	lhu	a5,2(a2)
100054dc:	8bbd                	andi	a5,a5,15
100054de:	07ba                	slli	a5,a5,0xe
100054e0:	8fcd                	or	a5,a5,a1
100054e2:	10f6a223          	sw	a5,260(a3)
100054e6:	1046a783          	lw	a5,260(a3)
100054ea:	7679                	lui	a2,0xffffe
100054ec:	0ff60613          	addi	a2,a2,255 # ffffe0ff <__StackTop+0xdfffa0ff>
100054f0:	8ff1                	and	a5,a5,a2
100054f2:	6007e793          	ori	a5,a5,1536
100054f6:	10f6a223          	sw	a5,260(a3)
100054fa:	435c                	lw	a5,4(a4)
100054fc:	3017e793          	ori	a5,a5,769
10005500:	c35c                	sw	a5,4(a4)
10005502:	4505                	li	a0,1
10005504:	8082                	ret
10005506:	200027b7          	lui	a5,0x20002
1000550a:	6247a703          	lw	a4,1572(a5) # 20002624 <bk_0x42002008>
1000550e:	420027b7          	lui	a5,0x42002
10005512:	c798                	sw	a4,8(a5)
10005514:	20002737          	lui	a4,0x20002
10005518:	62072703          	lw	a4,1568(a4) # 20002620 <bk_0x42002004>
1000551c:	c3d8                	sw	a4,4(a5)
1000551e:	200027b7          	lui	a5,0x20002
10005522:	61c7a703          	lw	a4,1564(a5) # 2000261c <bk_0x40080104>
10005526:	400807b7          	lui	a5,0x40080
1000552a:	10e7a223          	sw	a4,260(a5) # 40080104 <__StackTop+0x2007c104>
1000552e:	bfd1                	j	10005502 <omw_set_gpadc_busy+0x7c>

10005530 <omw_rf_set_tx_pwr_lvl>:
10005530:	200027b7          	lui	a5,0x20002
10005534:	64978783          	lb	a5,1609(a5) # 20002649 <g_rf_cfg+0x9>
10005538:	953e                	add	a0,a0,a5
1000553a:	57a5                	li	a5,-23
1000553c:	00f55363          	bge	a0,a5,10005542 <omw_rf_set_tx_pwr_lvl+0x12>
10005540:	5525                	li	a0,-23
10005542:	47b5                	li	a5,13
10005544:	00a7d363          	bge	a5,a0,1000554a <omw_rf_set_tx_pwr_lvl+0x1a>
10005548:	4535                	li	a0,13
1000554a:	01750793          	addi	a5,a0,23
1000554e:	0ff7f793          	zext.b	a5,a5
10005552:	20002737          	lui	a4,0x20002
10005556:	64274683          	lbu	a3,1602(a4) # 20002642 <g_rf_cfg+0x2>
1000555a:	01968593          	addi	a1,a3,25
1000555e:	0ff5f593          	zext.b	a1,a1
10005562:	02100713          	li	a4,33
10005566:	4601                	li	a2,0
10005568:	00f77d63          	bgeu	a4,a5,10005582 <omw_rf_set_tx_pwr_lvl+0x52>
1000556c:	fde78713          	addi	a4,a5,-34
10005570:	00171613          	slli	a2,a4,0x1
10005574:	20000737          	lui	a4,0x20000
10005578:	63070713          	addi	a4,a4,1584 # 20000630 <rf_pwr_lvl_map_1>
1000557c:	9732                	add	a4,a4,a2
1000557e:	00075603          	lhu	a2,0(a4)
10005582:	00561713          	slli	a4,a2,0x5
10005586:	80077713          	andi	a4,a4,-2048
1000558a:	03f67613          	andi	a2,a2,63
1000558e:	8e59                	or	a2,a2,a4
10005590:	00168713          	addi	a4,a3,1
10005594:	072e                	slli	a4,a4,0xb
10005596:	06be                	slli	a3,a3,0xf
10005598:	8ecd                	or	a3,a3,a1
1000559a:	8ed9                	or	a3,a3,a4
1000559c:	00c68733          	add	a4,a3,a2
100055a0:	00179693          	slli	a3,a5,0x1
100055a4:	200007b7          	lui	a5,0x20000
100055a8:	5e478793          	addi	a5,a5,1508 # 200005e4 <rf_pwr_lvl_map_0>
100055ac:	97b6                	add	a5,a5,a3
100055ae:	0007d783          	lhu	a5,0(a5)
100055b2:	420026b7          	lui	a3,0x42002
100055b6:	08c6a583          	lw	a1,140(a3) # 4200208c <__StackTop+0x21ffe08c>
100055ba:	03f7f613          	andi	a2,a5,63
100055be:	fffc0537          	lui	a0,0xfffc0
100055c2:	7c050513          	addi	a0,a0,1984 # fffc07c0 <__StackTop+0xdffbc7c0>
100055c6:	8de9                	and	a1,a1,a0
100055c8:	8e4d                	or	a2,a2,a1
100055ca:	0796                	slli	a5,a5,0x5
100055cc:	8007f793          	andi	a5,a5,-2048
100055d0:	8fd1                	or	a5,a5,a2
100055d2:	08f6a623          	sw	a5,140(a3)
100055d6:	469c                	lw	a5,8(a3)
100055d8:	fff80637          	lui	a2,0xfff80
100055dc:	7c060613          	addi	a2,a2,1984 # fff807c0 <__StackTop+0xdff7c7c0>
100055e0:	8ff1                	and	a5,a5,a2
100055e2:	8fd9                	or	a5,a5,a4
100055e4:	c69c                	sw	a5,8(a3)
100055e6:	200007b7          	lui	a5,0x20000
100055ea:	54c78793          	addi	a5,a5,1356 # 2000054c <rf_common_desc_tx_setfreq>
100055ee:	00b75693          	srli	a3,a4,0xb
100055f2:	8abd                	andi	a3,a3,15
100055f4:	06ce                	slli	a3,a3,0x13
100055f6:	5bcc                	lw	a1,52(a5)
100055f8:	ff010637          	lui	a2,0xff010
100055fc:	167d                	addi	a2,a2,-1 # ff00ffff <__StackTop+0xdf00bfff>
100055fe:	8df1                	and	a1,a1,a2
10005600:	8ecd                	or	a3,a3,a1
10005602:	dbd4                	sw	a3,52(a5)
10005604:	00f75693          	srli	a3,a4,0xf
10005608:	8a85                	andi	a3,a3,1
1000560a:	06de                	slli	a3,a3,0x17
1000560c:	5fcc                	lw	a1,60(a5)
1000560e:	8df1                	and	a1,a1,a2
10005610:	8ecd                	or	a3,a3,a1
10005612:	dfd4                	sw	a3,60(a5)
10005614:	000706b7          	lui	a3,0x70
10005618:	8f75                	and	a4,a4,a3
1000561a:	43f4                	lw	a3,68(a5)
1000561c:	8e75                	and	a2,a2,a3
1000561e:	8f51                	or	a4,a4,a2
10005620:	c3f8                	sw	a4,68(a5)
10005622:	4501                	li	a0,0
10005624:	8082                	ret

10005626 <PMU_OnChip_Init>:
10005626:	1151                	addi	sp,sp,-12
10005628:	c406                	sw	ra,8(sp)
1000562a:	21a5                	jal	10005a92 <omw_rf_cal>
1000562c:	400807b7          	lui	a5,0x40080
10005630:	1107a703          	lw	a4,272(a5) # 40080110 <__StackTop+0x2007c110>
10005634:	00776713          	ori	a4,a4,7
10005638:	10e7a823          	sw	a4,272(a5)
1000563c:	6725                	lui	a4,0x9
1000563e:	64270713          	addi	a4,a4,1602 # 9642 <group.c.b4e4c2f4+0xe84>
10005642:	d3b8                	sw	a4,96(a5)
10005644:	6719                	lui	a4,0x6
10005646:	bab70713          	addi	a4,a4,-1109 # 5bab <__RAM_SIZE+0x1bab>
1000564a:	10e7a623          	sw	a4,268(a5)
1000564e:	21290737          	lui	a4,0x21290
10005652:	177d                	addi	a4,a4,-1 # 2128ffff <__StackTop+0x128bfff>
10005654:	c798                	sw	a4,8(a5)
10005656:	1107a703          	lw	a4,272(a5)
1000565a:	ff0386b7          	lui	a3,0xff038
1000565e:	7ff68693          	addi	a3,a3,2047 # ff0387ff <__StackTop+0xdf0347ff>
10005662:	8f75                	and	a4,a4,a3
10005664:	00d046b7          	lui	a3,0xd04
10005668:	8f55                	or	a4,a4,a3
1000566a:	10e7a823          	sw	a4,272(a5)
1000566e:	40a2                	lw	ra,8(sp)
10005670:	0131                	addi	sp,sp,12
10005672:	8082                	ret

10005674 <Radio_OnChip_Set_Freq_Sw>:
10005674:	0505                	addi	a0,a0,1
10005676:	4719                	li	a4,6
10005678:	02e547b3          	div	a5,a0,a4
1000567c:	0c878793          	addi	a5,a5,200
10005680:	07d2                	slli	a5,a5,0x14
10005682:	02e56533          	rem	a0,a0,a4
10005686:	0002b737          	lui	a4,0x2b
1000568a:	aaa70713          	addi	a4,a4,-1366 # 2aaaa <hal_clock.c.a748d34d+0xee72>
1000568e:	02e50533          	mul	a0,a0,a4
10005692:	8fc9                	or	a5,a5,a0
10005694:	8385                	srli	a5,a5,0x1
10005696:	80000737          	lui	a4,0x80000
1000569a:	8fd9                	or	a5,a5,a4
1000569c:	42001737          	lui	a4,0x42001
100056a0:	d35c                	sw	a5,36(a4)
100056a2:	8082                	ret

100056a4 <RF_OnChip_Init>:
100056a4:	fcc10113          	addi	sp,sp,-52
100056a8:	d806                	sw	ra,48(sp)
100056aa:	d622                	sw	s0,44(sp)
100056ac:	d426                	sw	s1,40(sp)
100056ae:	0fffc097          	auipc	ra,0xfffc
100056b2:	42e080e7          	jalr	1070(ra) # 20001adc <RF_OnChip_Base_Init>
100056b6:	200025b7          	lui	a1,0x20002
100056ba:	64058593          	addi	a1,a1,1600 # 20002640 <g_rf_cfg>
100056be:	0025c703          	lbu	a4,2(a1)
100056c2:	20000537          	lui	a0,0x20000
100056c6:	4ac50513          	addi	a0,a0,1196 # 200004ac <rf_common_desc_rftx_on>
100056ca:	4154                	lw	a3,4(a0)
100056cc:	ff0107b7          	lui	a5,0xff010
100056d0:	17fd                	addi	a5,a5,-1 # ff00ffff <__StackTop+0xdf00bfff>
100056d2:	8efd                	and	a3,a3,a5
100056d4:	01970613          	addi	a2,a4,25 # 42001019 <__StackTop+0x21ffd019>
100056d8:	0ff67613          	zext.b	a2,a2
100056dc:	0642                	slli	a2,a2,0x10
100056de:	8ed1                	or	a3,a3,a2
100056e0:	c154                	sw	a3,4(a0)
100056e2:	20000637          	lui	a2,0x20000
100056e6:	49c60613          	addi	a2,a2,1180 # 2000049c <rf_common_desc_rftx_off>
100056ea:	4254                	lw	a3,4(a2)
100056ec:	8efd                	and	a3,a3,a5
100056ee:	0055c503          	lbu	a0,5(a1)
100056f2:	0542                	slli	a0,a0,0x10
100056f4:	8ec9                	or	a3,a3,a0
100056f6:	c254                	sw	a3,4(a2)
100056f8:	20000537          	lui	a0,0x20000
100056fc:	54c50613          	addi	a2,a0,1356 # 2000054c <rf_common_desc_tx_setfreq>
10005700:	4674                	lw	a3,76(a2)
10005702:	8efd                	and	a3,a3,a5
10005704:	0065c303          	lbu	t1,6(a1)
10005708:	0342                	slli	t1,t1,0x10
1000570a:	0066e6b3          	or	a3,a3,t1
1000570e:	c674                	sw	a3,76(a2)
10005710:	00170393          	addi	t2,a4,1
10005714:	0ff3f693          	zext.b	a3,t2
10005718:	03462303          	lw	t1,52(a2)
1000571c:	00f37333          	and	t1,t1,a5
10005720:	00168293          	addi	t0,a3,1 # d04001 <__ROM_SIZE+0xcc4001>
10005724:	02ce                	slli	t0,t0,0x13
10005726:	00536333          	or	t1,t1,t0
1000572a:	02662a23          	sw	t1,52(a2)
1000572e:	03c62283          	lw	t0,60(a2)
10005732:	00f2f2b3          	and	t0,t0,a5
10005736:	01769413          	slli	s0,a3,0x17
1000573a:	00ff0337          	lui	t1,0xff0
1000573e:	00647433          	and	s0,s0,t1
10005742:	0082e2b3          	or	t0,t0,s0
10005746:	02562e23          	sw	t0,60(a2)
1000574a:	04462283          	lw	t0,68(a2)
1000574e:	00f2f2b3          	and	t0,t0,a5
10005752:	8285                	srli	a3,a3,0x1
10005754:	06c2                	slli	a3,a3,0x10
10005756:	00d2e6b3          	or	a3,t0,a3
1000575a:	c274                	sw	a3,68(a2)
1000575c:	200006b7          	lui	a3,0x20000
10005760:	4bc68693          	addi	a3,a3,1212 # 200004bc <rf_common_desc_rx_setfreq>
10005764:	0346a283          	lw	t0,52(a3)
10005768:	00f2f2b3          	and	t0,t0,a5
1000576c:	03ce                	slli	t2,t2,0x13
1000576e:	0072e2b3          	or	t0,t0,t2
10005772:	0256aa23          	sw	t0,52(a3)
10005776:	03c6a283          	lw	t0,60(a3)
1000577a:	00f2f2b3          	and	t0,t0,a5
1000577e:	01771393          	slli	t2,a4,0x17
10005782:	0063f3b3          	and	t2,t2,t1
10005786:	0072e2b3          	or	t0,t0,t2
1000578a:	0256ae23          	sw	t0,60(a3)
1000578e:	0446a283          	lw	t0,68(a3)
10005792:	00f2f2b3          	and	t0,t0,a5
10005796:	00175393          	srli	t2,a4,0x1
1000579a:	03c2                	slli	t2,t2,0x10
1000579c:	0072e2b3          	or	t0,t0,t2
100057a0:	0456a223          	sw	t0,68(a3)
100057a4:	1779                	addi	a4,a4,-2
100057a6:	0ff77713          	zext.b	a4,a4
100057aa:	200006b7          	lui	a3,0x20000
100057ae:	47c68693          	addi	a3,a3,1148 # 2000047c <rf_common_desc_rfrx_on>
100057b2:	00c6a283          	lw	t0,12(a3)
100057b6:	00f2f2b3          	and	t0,t0,a5
100057ba:	01771393          	slli	t2,a4,0x17
100057be:	0063f3b3          	and	t2,t2,t1
100057c2:	0072e2b3          	or	t0,t0,t2
100057c6:	0056a623          	sw	t0,12(a3)
100057ca:	0146a283          	lw	t0,20(a3)
100057ce:	00f2f2b3          	and	t0,t0,a5
100057d2:	8305                	srli	a4,a4,0x1
100057d4:	0742                	slli	a4,a4,0x10
100057d6:	00e2e733          	or	a4,t0,a4
100057da:	cad8                	sw	a4,20(a3)
100057dc:	0035c703          	lbu	a4,3(a1)
100057e0:	200006b7          	lui	a3,0x20000
100057e4:	45c68693          	addi	a3,a3,1116 # 2000045c <rf_common_desc_rfrx_off>
100057e8:	42cc                	lw	a1,4(a3)
100057ea:	8dfd                	and	a1,a1,a5
100057ec:	01771293          	slli	t0,a4,0x17
100057f0:	0062f333          	and	t1,t0,t1
100057f4:	0065e333          	or	t1,a1,t1
100057f8:	0066a223          	sw	t1,4(a3)
100057fc:	46cc                	lw	a1,12(a3)
100057fe:	8fed                	and	a5,a5,a1
10005800:	8305                	srli	a4,a4,0x1
10005802:	0742                	slli	a4,a4,0x10
10005804:	8f5d                	or	a4,a4,a5
10005806:	c6d8                	sw	a4,12(a3)
10005808:	42001737          	lui	a4,0x42001
1000580c:	4b3c                	lw	a5,80(a4)
1000580e:	0207e793          	ori	a5,a5,32
10005812:	cb3c                	sw	a5,80(a4)
10005814:	6785                	lui	a5,0x1
10005816:	40778793          	addi	a5,a5,1031 # 1407 <__STACK_SIZE+0x1007>
1000581a:	02f11223          	sh	a5,36(sp)
1000581e:	02100793          	li	a5,33
10005822:	02f10323          	sb	a5,38(sp)
10005826:	420027b7          	lui	a5,0x42002
1000582a:	60600713          	li	a4,1542
1000582e:	cbd8                	sw	a4,20(a5)
10005830:	400006b7          	lui	a3,0x40000
10005834:	1846a783          	lw	a5,388(a3) # 40000184 <__StackTop+0x1fffc184>
10005838:	7701                	lui	a4,0xfffe0
1000583a:	8ff9                	and	a5,a5,a4
1000583c:	6741                	lui	a4,0x10
1000583e:	20070713          	addi	a4,a4,512 # 10200 <driver_gpadc.c.071dc308+0x4e>
10005842:	8fd9                	or	a5,a5,a4
10005844:	18f6a223          	sw	a5,388(a3)
10005848:	8660b7b7          	lui	a5,0x8660b
1000584c:	53878793          	addi	a5,a5,1336 # 8660b538 <__StackTop+0x66607538>
10005850:	c21c                	sw	a5,0(a2)
10005852:	54c50513          	addi	a0,a0,1356
10005856:	0fffc097          	auipc	ra,0xfffc
1000585a:	fc6080e7          	jalr	-58(ra) # 2000181c <start_await_dma>
1000585e:	200027b7          	lui	a5,0x20002
10005862:	62c78793          	addi	a5,a5,1580 # 2000262c <g_hp>
10005866:	cc3e                	sw	a5,24(sp)
10005868:	105c                	addi	a5,sp,36
1000586a:	ce3e                	sw	a5,28(sp)
1000586c:	6785                	lui	a5,0x1
1000586e:	80078793          	addi	a5,a5,-2048 # 800 <__STACK_SIZE+0x400>
10005872:	d03e                	sw	a5,32(sp)
10005874:	a29d                	j	100059da <RF_OnChip_Init+0x336>
10005876:	4789                	li	a5,2
10005878:	4702                	lw	a4,0(sp)
1000587a:	12e7c463          	blt	a5,a4,100059a2 <RF_OnChip_Init+0x2fe>
1000587e:	47f2                	lw	a5,28(sp)
10005880:	0007c503          	lbu	a0,0(a5)
10005884:	3bc5                	jal	10005674 <Radio_OnChip_Set_Freq_Sw>
10005886:	42002437          	lui	s0,0x42002
1000588a:	00042c23          	sw	zero,24(s0) # 42002018 <__StackTop+0x21ffe018>
1000588e:	4785                	li	a5,1
10005890:	cc1c                	sw	a5,24(s0)
10005892:	470d                	li	a4,3
10005894:	cc18                	sw	a4,24(s0)
10005896:	cc1c                	sw	a5,24(s0)
10005898:	0c800513          	li	a0,200
1000589c:	0fffb097          	auipc	ra,0xfffb
100058a0:	7f4080e7          	jalr	2036(ra) # 20001090 <delay_us>
100058a4:	4c5c                	lw	a5,28(s0)
100058a6:	0002c737          	lui	a4,0x2c
100058aa:	8fd9                	or	a5,a5,a4
100058ac:	cc5c                	sw	a5,28(s0)
100058ae:	67a5                	lui	a5,0x9
100058b0:	80278793          	addi	a5,a5,-2046 # 8802 <group.c.b4e4c2f4+0x44>
100058b4:	0cf42a23          	sw	a5,212(s0)
100058b8:	4c5c                	lw	a5,28(s0)
100058ba:	83b9                	srli	a5,a5,0xe
100058bc:	8b8d                	andi	a5,a5,3
100058be:	5702                	lw	a4,32(sp)
100058c0:	00f714b3          	sll	s1,a4,a5
100058c4:	01049713          	slli	a4,s1,0x10
100058c8:	8341                	srli	a4,a4,0x10
100058ca:	19c00593          	li	a1,412
100058ce:	c23a                	sw	a4,4(sp)
100058d0:	853a                	mv	a0,a4
100058d2:	3e85                	jal	10005442 <rf_get_ad_pll_counter>
100058d4:	c42a                	sw	a0,8(sp)
100058d6:	26400593          	li	a1,612
100058da:	4512                	lw	a0,4(sp)
100058dc:	369d                	jal	10005442 <rf_get_ad_pll_counter>
100058de:	4c5c                	lw	a5,28(s0)
100058e0:	7701                	lui	a4,0xfffe0
100058e2:	177d                	addi	a4,a4,-1 # fffdffff <__StackTop+0xdffdbfff>
100058e4:	8ff9                	and	a5,a5,a4
100058e6:	cc5c                	sw	a5,28(s0)
100058e8:	67a5                	lui	a5,0x9
100058ea:	81978793          	addi	a5,a5,-2023 # 8819 <group.c.b4e4c2f4+0x5b>
100058ee:	0cf42a23          	sw	a5,212(s0)
100058f2:	47a2                	lw	a5,8(sp)
100058f4:	8d1d                	sub	a0,a0,a5
100058f6:	00151793          	slli	a5,a0,0x1
100058fa:	953e                	add	a0,a0,a5
100058fc:	050a                	slli	a0,a0,0x2
100058fe:	00549713          	slli	a4,s1,0x5
10005902:	8f05                	sub	a4,a4,s1
10005904:	070a                	slli	a4,a4,0x2
10005906:	9726                	add	a4,a4,s1
10005908:	02a75733          	divu	a4,a4,a0
1000590c:	4329                	li	t1,10
1000590e:	026777b3          	remu	a5,a4,t1
10005912:	0057b793          	sltiu	a5,a5,5
10005916:	0017c793          	xori	a5,a5,1
1000591a:	02675733          	divu	a4,a4,t1
1000591e:	973e                	add	a4,a4,a5
10005920:	0ff77713          	zext.b	a4,a4
10005924:	4462                	lw	s0,24(sp)
10005926:	85a2                	mv	a1,s0
10005928:	00e40123          	sb	a4,2(s0)
1000592c:	0fa00793          	li	a5,250
10005930:	02f487b3          	mul	a5,s1,a5
10005934:	02a7d7b3          	divu	a5,a5,a0
10005938:	0267f6b3          	remu	a3,a5,t1
1000593c:	0056b693          	sltiu	a3,a3,5
10005940:	0016c693          	xori	a3,a3,1
10005944:	0267d7b3          	divu	a5,a5,t1
10005948:	97b6                	add	a5,a5,a3
1000594a:	0ff7f693          	zext.b	a3,a5
1000594e:	00d40023          	sb	a3,0(s0)
10005952:	1f400793          	li	a5,500
10005956:	02f487b3          	mul	a5,s1,a5
1000595a:	02a7d7b3          	divu	a5,a5,a0
1000595e:	0267f633          	remu	a2,a5,t1
10005962:	00563613          	sltiu	a2,a2,5
10005966:	00164613          	xori	a2,a2,1
1000596a:	0267d7b3          	divu	a5,a5,t1
1000596e:	97b2                	add	a5,a5,a2
10005970:	0ff7f793          	zext.b	a5,a5
10005974:	00f400a3          	sb	a5,1(s0)
10005978:	fc068613          	addi	a2,a3,-64
1000597c:	0ff67613          	zext.b	a2,a2
10005980:	03f00513          	li	a0,63
10005984:	eec569e3          	bltu	a0,a2,10005876 <RF_OnChip_Init+0x1d2>
10005988:	4632                	lw	a2,12(sp)
1000598a:	96b2                	add	a3,a3,a2
1000598c:	c636                	sw	a3,12(sp)
1000598e:	46c2                	lw	a3,16(sp)
10005990:	97b6                	add	a5,a5,a3
10005992:	c83e                	sw	a5,16(sp)
10005994:	47d2                	lw	a5,20(sp)
10005996:	97ba                	add	a5,a5,a4
10005998:	ca3e                	sw	a5,20(sp)
1000599a:	4782                	lw	a5,0(sp)
1000599c:	0785                	addi	a5,a5,1
1000599e:	c03e                	sw	a5,0(sp)
100059a0:	bdd9                	j	10005876 <RF_OnChip_Init+0x1d2>
100059a2:	478d                	li	a5,3
100059a4:	4732                	lw	a4,12(sp)
100059a6:	02f75733          	divu	a4,a4,a5
100059aa:	00e58023          	sb	a4,0(a1)
100059ae:	4742                	lw	a4,16(sp)
100059b0:	02f75733          	divu	a4,a4,a5
100059b4:	00e580a3          	sb	a4,1(a1)
100059b8:	4752                	lw	a4,20(sp)
100059ba:	02f757b3          	divu	a5,a4,a5
100059be:	00f58123          	sb	a5,2(a1)
100059c2:	47e2                	lw	a5,24(sp)
100059c4:	078d                	addi	a5,a5,3
100059c6:	cc3e                	sw	a5,24(sp)
100059c8:	4772                	lw	a4,28(sp)
100059ca:	0705                	addi	a4,a4,1
100059cc:	ce3a                	sw	a4,28(sp)
100059ce:	20002737          	lui	a4,0x20002
100059d2:	63570713          	addi	a4,a4,1589 # 20002635 <g_hp+0x9>
100059d6:	00e78763          	beq	a5,a4,100059e4 <RF_OnChip_Init+0x340>
100059da:	c002                	sw	zero,0(sp)
100059dc:	ca02                	sw	zero,20(sp)
100059de:	c802                	sw	zero,16(sp)
100059e0:	c602                	sw	zero,12(sp)
100059e2:	bd71                	j	1000587e <RF_OnChip_Init+0x1da>
100059e4:	20000537          	lui	a0,0x20000
100059e8:	49c50513          	addi	a0,a0,1180 # 2000049c <rf_common_desc_rftx_off>
100059ec:	0fffc097          	auipc	ra,0xfffc
100059f0:	e30080e7          	jalr	-464(ra) # 2000181c <start_await_dma>
100059f4:	40000737          	lui	a4,0x40000
100059f8:	18472783          	lw	a5,388(a4) # 40000184 <__StackTop+0x1fffc184>
100059fc:	7681                	lui	a3,0xfffe0
100059fe:	8ff5                	and	a5,a5,a3
10005a00:	2007e793          	ori	a5,a5,512
10005a04:	18f72223          	sw	a5,388(a4)
10005a08:	420027b7          	lui	a5,0x42002
10005a0c:	471d                	li	a4,7
10005a0e:	cbd8                	sw	a4,20(a5)
10005a10:	0fffc097          	auipc	ra,0xfffc
10005a14:	dc0080e7          	jalr	-576(ra) # 200017d0 <trigger_gpadc_temp_sampling>
10005a18:	4529                	li	a0,10
10005a1a:	0fffb097          	auipc	ra,0xfffb
10005a1e:	676080e7          	jalr	1654(ra) # 20001090 <delay_us>
10005a22:	400407b7          	lui	a5,0x40040
10005a26:	57f8                	lw	a4,108(a5)
10005a28:	200027b7          	lui	a5,0x20002
10005a2c:	64e78423          	sb	a4,1608(a5) # 20002648 <g_rf_cfg+0x8>
10005a30:	2829                	jal	10005a4a <disable_gpadc>
10005a32:	0fffc097          	auipc	ra,0xfffc
10005a36:	164080e7          	jalr	356(ra) # 20001b96 <RF_OnChip_Cali_Cfg>
10005a3a:	4501                	li	a0,0
10005a3c:	3cd5                	jal	10005530 <omw_rf_set_tx_pwr_lvl>
10005a3e:	50c2                	lw	ra,48(sp)
10005a40:	5432                	lw	s0,44(sp)
10005a42:	54a2                	lw	s1,40(sp)
10005a44:	03410113          	addi	sp,sp,52
10005a48:	8082                	ret

10005a4a <disable_gpadc>:
10005a4a:	420027b7          	lui	a5,0x42002
10005a4e:	0e87a703          	lw	a4,232(a5) # 420020e8 <__StackTop+0x21ffe0e8>
10005a52:	9b79                	andi	a4,a4,-2
10005a54:	0ee7a423          	sw	a4,232(a5)
10005a58:	40040737          	lui	a4,0x40040
10005a5c:	00072023          	sw	zero,0(a4) # 40040000 <__StackTop+0x2003c000>
10005a60:	43d8                	lw	a4,4(a5)
10005a62:	9b79                	andi	a4,a4,-2
10005a64:	c3d8                	sw	a4,4(a5)
10005a66:	8082                	ret

10005a68 <get_vtrim>:
10005a68:	c609                	beqz	a2,10005a72 <get_vtrim+0xa>
10005a6a:	479d                	li	a5,7
10005a6c:	00a7d363          	bge	a5,a0,10005a72 <get_vtrim+0xa>
10005a70:	1541                	addi	a0,a0,-16
10005a72:	952e                	add	a0,a0,a1
10005a74:	00c54663          	blt	a0,a2,10005a80 <get_vtrim+0x18>
10005a78:	063d                	addi	a2,a2,15
10005a7a:	00c55363          	bge	a0,a2,10005a80 <get_vtrim+0x18>
10005a7e:	862a                	mv	a2,a0
10005a80:	0641                	addi	a2,a2,16
10005a82:	41f65513          	srai	a0,a2,0x1f
10005a86:	8171                	srli	a0,a0,0x1c
10005a88:	962a                	add	a2,a2,a0
10005a8a:	8a3d                	andi	a2,a2,15
10005a8c:	40a60533          	sub	a0,a2,a0
10005a90:	8082                	ret

10005a92 <omw_rf_cal>:
10005a92:	1131                	addi	sp,sp,-20
10005a94:	c806                	sw	ra,16(sp)
10005a96:	c622                	sw	s0,12(sp)
10005a98:	c426                	sw	s1,8(sp)
10005a9a:	200027b7          	lui	a5,0x20002
10005a9e:	4df7c703          	lbu	a4,1247(a5) # 200024df <g_otp_cfg+0x2f>
10005aa2:	8b3d                	andi	a4,a4,15
10005aa4:	479d                	li	a5,7
10005aa6:	0ee7fb63          	bgeu	a5,a4,10005b9c <omw_rf_cal+0x10a>
10005aaa:	ff070793          	addi	a5,a4,-16
10005aae:	0ff7f693          	zext.b	a3,a5
10005ab2:	200025b7          	lui	a1,0x20002
10005ab6:	64058593          	addi	a1,a1,1600 # 20002640 <g_rf_cfg>
10005aba:	00f585a3          	sb	a5,11(a1)
10005abe:	1755                	addi	a4,a4,-11
10005ac0:	0ff77613          	zext.b	a2,a4
10005ac4:	00c581a3          	sb	a2,3(a1)
10005ac8:	0f000713          	li	a4,240
10005acc:	0ec77463          	bgeu	a4,a2,10005bb4 <omw_rf_cal+0x122>
10005ad0:	4701                	li	a4,0
10005ad2:	20002637          	lui	a2,0x20002
10005ad6:	64e60123          	sb	a4,1602(a2) # 20002642 <g_rf_cfg+0x2>
10005ada:	00378713          	addi	a4,a5,3
10005ade:	0706                	slli	a4,a4,0x1
10005ae0:	0ff77713          	zext.b	a4,a4
10005ae4:	0f000613          	li	a2,240
10005ae8:	4581                	li	a1,0
10005aea:	00e66963          	bltu	a2,a4,10005afc <omw_rf_cal+0x6a>
10005aee:	85ba                	mv	a1,a4
10005af0:	467d                	li	a2,31
10005af2:	00e67363          	bgeu	a2,a4,10005af8 <omw_rf_cal+0x66>
10005af6:	45fd                	li	a1,31
10005af8:	0ff5f593          	zext.b	a1,a1
10005afc:	20002637          	lui	a2,0x20002
10005b00:	64060613          	addi	a2,a2,1600 # 20002640 <g_rf_cfg>
10005b04:	00b60223          	sb	a1,4(a2)
10005b08:	00169713          	slli	a4,a3,0x1
10005b0c:	0ff77713          	zext.b	a4,a4
10005b10:	00770693          	addi	a3,a4,7
10005b14:	00d602a3          	sb	a3,5(a2)
10005b18:	07b1                	addi	a5,a5,12
10005b1a:	0786                	slli	a5,a5,0x1
10005b1c:	00f60323          	sb	a5,6(a2)
10005b20:	0715                	addi	a4,a4,5
10005b22:	00e603a3          	sb	a4,7(a2)
10005b26:	200027b7          	lui	a5,0x20002
10005b2a:	4dc7a783          	lw	a5,1244(a5) # 200024dc <g_otp_cfg+0x2c>
10005b2e:	83d1                	srli	a5,a5,0x14
10005b30:	8bbd                	andi	a5,a5,15
10005b32:	471d                	li	a4,7
10005b34:	08f77863          	bgeu	a4,a5,10005bc4 <omw_rf_cal+0x132>
10005b38:	17c1                	addi	a5,a5,-16
10005b3a:	01879493          	slli	s1,a5,0x18
10005b3e:	84e1                	srai	s1,s1,0x18
10005b40:	20002437          	lui	s0,0x20002
10005b44:	64040413          	addi	s0,s0,1600 # 20002640 <g_rf_cfg>
10005b48:	00940523          	sb	s1,10(s0)
10005b4c:	200027b7          	lui	a5,0x20002
10005b50:	4b078793          	addi	a5,a5,1200 # 200024b0 <g_otp_cfg>
10005b54:	c03e                	sw	a5,0(sp)
10005b56:	4398                	lw	a4,0(a5)
10005b58:	4601                	li	a2,0
10005b5a:	85a6                	mv	a1,s1
10005b5c:	c23a                	sw	a4,4(sp)
10005b5e:	00f77513          	andi	a0,a4,15
10005b62:	3719                	jal	10005a68 <get_vtrim>
10005b64:	00a40023          	sb	a0,0(s0)
10005b68:	4712                	lw	a4,4(sp)
10005b6a:	01075513          	srli	a0,a4,0x10
10005b6e:	5661                	li	a2,-8
10005b70:	85a6                	mv	a1,s1
10005b72:	893d                	andi	a0,a0,15
10005b74:	3dd5                	jal	10005a68 <get_vtrim>
10005b76:	00a400a3          	sb	a0,1(s0)
10005b7a:	478d                	li	a5,3
10005b7c:	00f404a3          	sb	a5,9(s0)
10005b80:	4782                	lw	a5,0(sp)
10005b82:	5bd0                	lw	a2,52(a5)
10005b84:	0652                	slli	a2,a2,0x14
10005b86:	8251                	srli	a2,a2,0x14
10005b88:	100077b7          	lui	a5,0x10007
10005b8c:	bd878793          	addi	a5,a5,-1064 # 10006bd8 <rssi_thresholds>
10005b90:	00c78593          	addi	a1,a5,12
10005b94:	4501                	li	a0,0
10005b96:	470d                	li	a4,3
10005b98:	4305                	li	t1,1
10005b9a:	a825                	j	10005bd2 <omw_rf_cal+0x140>
10005b9c:	200025b7          	lui	a1,0x20002
10005ba0:	64058593          	addi	a1,a1,1600 # 20002640 <g_rf_cfg>
10005ba4:	00e585a3          	sb	a4,11(a1)
10005ba8:	87ba                	mv	a5,a4
10005baa:	86ba                	mv	a3,a4
10005bac:	00570613          	addi	a2,a4,5
10005bb0:	00c581a3          	sb	a2,3(a1)
10005bb4:	8732                	mv	a4,a2
10005bb6:	45bd                	li	a1,15
10005bb8:	00c5f363          	bgeu	a1,a2,10005bbe <omw_rf_cal+0x12c>
10005bbc:	473d                	li	a4,15
10005bbe:	0ff77713          	zext.b	a4,a4
10005bc2:	bf01                	j	10005ad2 <omw_rf_cal+0x40>
10005bc4:	01879493          	slli	s1,a5,0x18
10005bc8:	84e1                	srai	s1,s1,0x18
10005bca:	bf9d                	j	10005b40 <omw_rf_cal+0xae>
10005bcc:	0789                	addi	a5,a5,2
10005bce:	00b78b63          	beq	a5,a1,10005be4 <omw_rf_cal+0x152>
10005bd2:	0007d683          	lhu	a3,0(a5)
10005bd6:	fed64be3          	blt	a2,a3,10005bcc <omw_rf_cal+0x13a>
10005bda:	177d                	addi	a4,a4,-1
10005bdc:	0762                	slli	a4,a4,0x18
10005bde:	8761                	srai	a4,a4,0x18
10005be0:	851a                	mv	a0,t1
10005be2:	b7ed                	j	10005bcc <omw_rf_cal+0x13a>
10005be4:	c509                	beqz	a0,10005bee <omw_rf_cal+0x15c>
10005be6:	200027b7          	lui	a5,0x20002
10005bea:	64e784a3          	sb	a4,1609(a5) # 20002649 <g_rf_cfg+0x9>
10005bee:	40c2                	lw	ra,16(sp)
10005bf0:	4432                	lw	s0,12(sp)
10005bf2:	44a2                	lw	s1,8(sp)
10005bf4:	0151                	addi	sp,sp,20
10005bf6:	8082                	ret

10005bf8 <rf_private_2g4_channel_width>:
10005bf8:	87aa                	mv	a5,a0
10005bfa:	4709                	li	a4,2
10005bfc:	00e50d63          	beq	a0,a4,10005c16 <rf_private_2g4_channel_width+0x1e>
10005c00:	470d                	li	a4,3
10005c02:	4505                	li	a0,1
10005c04:	00e78663          	beq	a5,a4,10005c10 <rf_private_2g4_channel_width+0x18>
10005c08:	4705                	li	a4,1
10005c0a:	4501                	li	a0,0
10005c0c:	00e78363          	beq	a5,a4,10005c12 <rf_private_2g4_channel_width+0x1a>
10005c10:	8082                	ret
10005c12:	4551                	li	a0,20
10005c14:	8082                	ret
10005c16:	4515                	li	a0,5
10005c18:	bfe5                	j	10005c10 <rf_private_2g4_channel_width+0x18>

10005c1a <rf_private_2g4_white_init>:
10005c1a:	4789                	li	a5,2
10005c1c:	08f50563          	beq	a0,a5,10005ca6 <rf_private_2g4_white_init+0x8c>
10005c20:	02a7e663          	bltu	a5,a0,10005c4c <rf_private_2g4_white_init+0x32>
10005c24:	04050d63          	beqz	a0,10005c7e <rf_private_2g4_white_init+0x64>
10005c28:	47cd                	li	a5,19
10005c2a:	02500513          	li	a0,37
10005c2e:	04f58563          	beq	a1,a5,10005c78 <rf_private_2g4_white_init+0x5e>
10005c32:	47fd                	li	a5,31
10005c34:	02600513          	li	a0,38
10005c38:	04f58063          	beq	a1,a5,10005c78 <rf_private_2g4_white_init+0x5e>
10005c3c:	03a00793          	li	a5,58
10005c40:	02700513          	li	a0,39
10005c44:	02f58a63          	beq	a1,a5,10005c78 <rf_private_2g4_white_init+0x5e>
10005c48:	852e                	mv	a0,a1
10005c4a:	8082                	ret
10005c4c:	478d                	li	a5,3
10005c4e:	02f51663          	bne	a0,a5,10005c7a <rf_private_2g4_white_init+0x60>
10005c52:	17c00793          	li	a5,380
10005c56:	02500513          	li	a0,37
10005c5a:	00f58f63          	beq	a1,a5,10005c78 <rf_private_2g4_white_init+0x5e>
10005c5e:	26c00793          	li	a5,620
10005c62:	02600513          	li	a0,38
10005c66:	00f58963          	beq	a1,a5,10005c78 <rf_private_2g4_white_init+0x5e>
10005c6a:	48800793          	li	a5,1160
10005c6e:	02700513          	li	a0,39
10005c72:	00f58363          	beq	a1,a5,10005c78 <rf_private_2g4_white_init+0x5e>
10005c76:	852e                	mv	a0,a1
10005c78:	8082                	ret
10005c7a:	4501                	li	a0,0
10005c7c:	8082                	ret
10005c7e:	02600793          	li	a5,38
10005c82:	02500513          	li	a0,37
10005c86:	fef589e3          	beq	a1,a5,10005c78 <rf_private_2g4_white_init+0x5e>
10005c8a:	03e00793          	li	a5,62
10005c8e:	02600513          	li	a0,38
10005c92:	fef583e3          	beq	a1,a5,10005c78 <rf_private_2g4_white_init+0x5e>
10005c96:	07400793          	li	a5,116
10005c9a:	02700513          	li	a0,39
10005c9e:	fcf58de3          	beq	a1,a5,10005c78 <rf_private_2g4_white_init+0x5e>
10005ca2:	852e                	mv	a0,a1
10005ca4:	8082                	ret
10005ca6:	04c00793          	li	a5,76
10005caa:	02500513          	li	a0,37
10005cae:	fcf585e3          	beq	a1,a5,10005c78 <rf_private_2g4_white_init+0x5e>
10005cb2:	07c00793          	li	a5,124
10005cb6:	02600513          	li	a0,38
10005cba:	faf58fe3          	beq	a1,a5,10005c78 <rf_private_2g4_white_init+0x5e>
10005cbe:	0e800793          	li	a5,232
10005cc2:	02700513          	li	a0,39
10005cc6:	faf589e3          	beq	a1,a5,10005c78 <rf_private_2g4_white_init+0x5e>
10005cca:	852e                	mv	a0,a1
10005ccc:	8082                	ret

10005cce <rf_private_2g4_tx_data>:
10005cce:	1121                	addi	sp,sp,-24
10005cd0:	ca06                	sw	ra,20(sp)
10005cd2:	c822                	sw	s0,16(sp)
10005cd4:	c626                	sw	s1,12(sp)
10005cd6:	c22a                	sw	a0,4(sp)
10005cd8:	c42e                	sw	a1,8(sp)
10005cda:	84b2                	mv	s1,a2
10005cdc:	200027b7          	lui	a5,0x20002
10005ce0:	6687a783          	lw	a5,1640(a5) # 20002668 <rf_2g4_para>
10005ce4:	0027c403          	lbu	s0,2(a5)
10005ce8:	8522                	mv	a0,s0
10005cea:	3739                	jal	10005bf8 <rf_private_2g4_channel_width>
10005cec:	052e                	slli	a0,a0,0xb
10005cee:	8d45                	or	a0,a0,s1
10005cf0:	01051793          	slli	a5,a0,0x10
10005cf4:	83c1                	srli	a5,a5,0x10
10005cf6:	c03e                	sw	a5,0(sp)
10005cf8:	85a6                	mv	a1,s1
10005cfa:	8522                	mv	a0,s0
10005cfc:	3f39                	jal	10005c1a <rf_private_2g4_white_init>
10005cfe:	842a                	mv	s0,a0
10005d00:	200027b7          	lui	a5,0x20002
10005d04:	6617c783          	lbu	a5,1633(a5) # 20002661 <current_tx_rx_switch_flag>
10005d08:	0ff7f793          	zext.b	a5,a5
10005d0c:	c7a5                	beqz	a5,10005d74 <rf_private_2g4_tx_data+0xa6>
10005d0e:	20002737          	lui	a4,0x20002
10005d12:	4785                	li	a5,1
10005d14:	66f700a3          	sb	a5,1633(a4) # 20002661 <current_tx_rx_switch_flag>
10005d18:	20002737          	lui	a4,0x20002
10005d1c:	68070c23          	sb	zero,1688(a4) # 20002698 <rx_restart_flag>
10005d20:	20002737          	lui	a4,0x20002
10005d24:	68f70ca3          	sb	a5,1689(a4) # 20002699 <tx_restart_flag>
10005d28:	200027b7          	lui	a5,0x20002
10005d2c:	69a7c783          	lbu	a5,1690(a5) # 2000269a <tx_rx_cfg_mode>
10005d30:	0ff7f793          	zext.b	a5,a5
10005d34:	eba9                	bnez	a5,10005d86 <rf_private_2g4_tx_data+0xb8>
10005d36:	4512                	lw	a0,4(sp)
10005d38:	00054703          	lbu	a4,0(a0)
10005d3c:	200027b7          	lui	a5,0x20002
10005d40:	50e78f23          	sb	a4,1310(a5) # 2000251e <rf_2g4_mgr+0x1e>
10005d44:	47a2                	lw	a5,8(sp)
10005d46:	ffe78593          	addi	a1,a5,-2
10005d4a:	0ff47693          	zext.b	a3,s0
10005d4e:	4602                	lw	a2,0(sp)
10005d50:	05c2                	slli	a1,a1,0x10
10005d52:	81c1                	srli	a1,a1,0x10
10005d54:	0509                	addi	a0,a0,2
10005d56:	0fffb097          	auipc	ra,0xfffb
10005d5a:	6ec080e7          	jalr	1772(ra) # 20001442 <omw_svc_2g4_tx_data>
10005d5e:	1f400513          	li	a0,500
10005d62:	0fffb097          	auipc	ra,0xfffb
10005d66:	32e080e7          	jalr	814(ra) # 20001090 <delay_us>
10005d6a:	40d2                	lw	ra,20(sp)
10005d6c:	4442                	lw	s0,16(sp)
10005d6e:	44b2                	lw	s1,12(sp)
10005d70:	0161                	addi	sp,sp,24
10005d72:	8082                	ret
10005d74:	0fffb097          	auipc	ra,0xfffb
10005d78:	76a080e7          	jalr	1898(ra) # 200014de <omw_svc_2g4_set_idle>
10005d7c:	200027b7          	lui	a5,0x20002
10005d80:	68078ca3          	sb	zero,1689(a5) # 20002699 <tx_restart_flag>
10005d84:	b769                	j	10005d0e <rf_private_2g4_tx_data+0x40>
10005d86:	0ff47693          	zext.b	a3,s0
10005d8a:	4602                	lw	a2,0(sp)
10005d8c:	45a2                	lw	a1,8(sp)
10005d8e:	4512                	lw	a0,4(sp)
10005d90:	0fffb097          	auipc	ra,0xfffb
10005d94:	6b2080e7          	jalr	1714(ra) # 20001442 <omw_svc_2g4_tx_data>
10005d98:	b7d9                	j	10005d5e <rf_private_2g4_tx_data+0x90>

10005d9a <rf_2g4_set_idle>:
10005d9a:	1151                	addi	sp,sp,-12
10005d9c:	c406                	sw	ra,8(sp)
10005d9e:	30047073          	csrci	mstatus,8
10005da2:	0fffb097          	auipc	ra,0xfffb
10005da6:	73c080e7          	jalr	1852(ra) # 200014de <omw_svc_2g4_set_idle>
10005daa:	30046073          	csrsi	mstatus,8
10005dae:	40a2                	lw	ra,8(sp)
10005db0:	0131                	addi	sp,sp,12
10005db2:	8082                	ret

10005db4 <rf_private_2g4_rx_data>:
10005db4:	1131                	addi	sp,sp,-20
10005db6:	c806                	sw	ra,16(sp)
10005db8:	c622                	sw	s0,12(sp)
10005dba:	c426                	sw	s1,8(sp)
10005dbc:	c22a                	sw	a0,4(sp)
10005dbe:	c02e                	sw	a1,0(sp)
10005dc0:	8432                	mv	s0,a2
10005dc2:	200027b7          	lui	a5,0x20002
10005dc6:	6687a783          	lw	a5,1640(a5) # 20002668 <rf_2g4_para>
10005dca:	0027c483          	lbu	s1,2(a5)
10005dce:	200027b7          	lui	a5,0x20002
10005dd2:	68078ca3          	sb	zero,1689(a5) # 20002699 <tx_restart_flag>
10005dd6:	200027b7          	lui	a5,0x20002
10005dda:	6617c783          	lbu	a5,1633(a5) # 20002661 <current_tx_rx_switch_flag>
10005dde:	0ff7f793          	zext.b	a5,a5
10005de2:	4705                	li	a4,1
10005de4:	08e78e63          	beq	a5,a4,10005e80 <rf_private_2g4_rx_data+0xcc>
10005de8:	0ff47793          	zext.b	a5,s0
10005dec:	20002737          	lui	a4,0x20002
10005df0:	66f70023          	sb	a5,1632(a4) # 20002660 <current_2g_4chl>
10005df4:	200007b7          	lui	a5,0x20000
10005df8:	4702                	lw	a4,0(sp)
10005dfa:	62e79c23          	sh	a4,1592(a5) # 20000638 <rf_2g4_rx_data_length>
10005dfe:	200027b7          	lui	a5,0x20002
10005e02:	660780a3          	sb	zero,1633(a5) # 20002661 <current_tx_rx_switch_flag>
10005e06:	200027b7          	lui	a5,0x20002
10005e0a:	6987c783          	lbu	a5,1688(a5) # 20002698 <rx_restart_flag>
10005e0e:	0ff7f793          	zext.b	a5,a5
10005e12:	e3b5                	bnez	a5,10005e76 <rf_private_2g4_rx_data+0xc2>
10005e14:	8526                	mv	a0,s1
10005e16:	33cd                	jal	10005bf8 <rf_private_2g4_channel_width>
10005e18:	052e                	slli	a0,a0,0xb
10005e1a:	8d41                	or	a0,a0,s0
10005e1c:	01051793          	slli	a5,a0,0x10
10005e20:	83c1                	srli	a5,a5,0x10
10005e22:	c03e                	sw	a5,0(sp)
10005e24:	85a2                	mv	a1,s0
10005e26:	8526                	mv	a0,s1
10005e28:	3bcd                	jal	10005c1a <rf_private_2g4_white_init>
10005e2a:	200027b7          	lui	a5,0x20002
10005e2e:	4712                	lw	a4,4(sp)
10005e30:	66e7a223          	sw	a4,1636(a5) # 20002664 <ptr_rx_data>
10005e34:	200027b7          	lui	a5,0x20002
10005e38:	69a7c783          	lbu	a5,1690(a5) # 2000269a <tx_rx_cfg_mode>
10005e3c:	0ff7f793          	zext.b	a5,a5
10005e40:	e7b1                	bnez	a5,10005e8c <rf_private_2g4_rx_data+0xd8>
10005e42:	200007b7          	lui	a5,0x20000
10005e46:	6387d583          	lhu	a1,1592(a5) # 20000638 <rf_2g4_rx_data_length>
10005e4a:	0ff57693          	zext.b	a3,a0
10005e4e:	4602                	lw	a2,0(sp)
10005e50:	05c2                	slli	a1,a1,0x10
10005e52:	81c1                	srli	a1,a1,0x10
10005e54:	00270513          	addi	a0,a4,2
10005e58:	0fffb097          	auipc	ra,0xfffb
10005e5c:	558080e7          	jalr	1368(ra) # 200013b0 <omw_svc_2g4_rx_data>
10005e60:	200027b7          	lui	a5,0x20002
10005e64:	4705                	li	a4,1
10005e66:	50078793          	addi	a5,a5,1280 # 20002500 <rf_2g4_mgr>
10005e6a:	02e78fa3          	sb	a4,63(a5)
10005e6e:	200027b7          	lui	a5,0x20002
10005e72:	68e78c23          	sb	a4,1688(a5) # 20002698 <rx_restart_flag>
10005e76:	40c2                	lw	ra,16(sp)
10005e78:	4432                	lw	s0,12(sp)
10005e7a:	44a2                	lw	s1,8(sp)
10005e7c:	0151                	addi	sp,sp,20
10005e7e:	8082                	ret
10005e80:	3f29                	jal	10005d9a <rf_2g4_set_idle>
10005e82:	200027b7          	lui	a5,0x20002
10005e86:	68078c23          	sb	zero,1688(a5) # 20002698 <rx_restart_flag>
10005e8a:	bfb9                	j	10005de8 <rf_private_2g4_rx_data+0x34>
10005e8c:	200007b7          	lui	a5,0x20000
10005e90:	6387d583          	lhu	a1,1592(a5) # 20000638 <rf_2g4_rx_data_length>
10005e94:	0ff57693          	zext.b	a3,a0
10005e98:	4602                	lw	a2,0(sp)
10005e9a:	05c2                	slli	a1,a1,0x10
10005e9c:	81c1                	srli	a1,a1,0x10
10005e9e:	4512                	lw	a0,4(sp)
10005ea0:	0fffb097          	auipc	ra,0xfffb
10005ea4:	510080e7          	jalr	1296(ra) # 200013b0 <omw_svc_2g4_rx_data>
10005ea8:	bf65                	j	10005e60 <rf_private_2g4_rx_data+0xac>

10005eaa <rf_private2g4_rx_start>:
10005eaa:	200027b7          	lui	a5,0x20002
10005eae:	6647a783          	lw	a5,1636(a5) # 20002664 <ptr_rx_data>
10005eb2:	e391                	bnez	a5,10005eb6 <rf_private2g4_rx_start+0xc>
10005eb4:	8082                	ret
10005eb6:	1151                	addi	sp,sp,-12
10005eb8:	c406                	sw	ra,8(sp)
10005eba:	862a                	mv	a2,a0
10005ebc:	200027b7          	lui	a5,0x20002
10005ec0:	6647a503          	lw	a0,1636(a5) # 20002664 <ptr_rx_data>
10005ec4:	200007b7          	lui	a5,0x20000
10005ec8:	6387d583          	lhu	a1,1592(a5) # 20000638 <rf_2g4_rx_data_length>
10005ecc:	05c2                	slli	a1,a1,0x10
10005ece:	81c1                	srli	a1,a1,0x10
10005ed0:	35d5                	jal	10005db4 <rf_private_2g4_rx_data>
10005ed2:	40a2                	lw	ra,8(sp)
10005ed4:	0131                	addi	sp,sp,12
10005ed6:	8082                	ret

10005ed8 <rf_2g4_txrx_is_idle>:
10005ed8:	1151                	addi	sp,sp,-12
10005eda:	c406                	sw	ra,8(sp)
10005edc:	0fffb097          	auipc	ra,0xfffb
10005ee0:	2be080e7          	jalr	702(ra) # 2000119a <omw_svc_24g_is_txrx_idle>
10005ee4:	40a2                	lw	ra,8(sp)
10005ee6:	0131                	addi	sp,sp,12
10005ee8:	8082                	ret

10005eea <rf_2g4_set_tx_power>:
10005eea:	01950713          	addi	a4,a0,25
10005eee:	02500793          	li	a5,37
10005ef2:	00e7f363          	bgeu	a5,a4,10005ef8 <rf_2g4_set_tx_power+0xe>
10005ef6:	8082                	ret
10005ef8:	1151                	addi	sp,sp,-12
10005efa:	c406                	sw	ra,8(sp)
10005efc:	c222                	sw	s0,4(sp)
10005efe:	842a                	mv	s0,a0
10005f00:	e30ff0ef          	jal	10005530 <omw_rf_set_tx_pwr_lvl>
10005f04:	200027b7          	lui	a5,0x20002
10005f08:	6887aa23          	sw	s0,1684(a5) # 20002694 <rf_current_power>
10005f0c:	40a2                	lw	ra,8(sp)
10005f0e:	4412                	lw	s0,4(sp)
10005f10:	0131                	addi	sp,sp,12
10005f12:	8082                	ret

10005f14 <is_gpadc_ilde>:
10005f14:	1151                	addi	sp,sp,-12
10005f16:	c406                	sw	ra,8(sp)
10005f18:	4505                	li	a0,1
10005f1a:	d6cff0ef          	jal	10005486 <omw_set_gpadc_busy>
10005f1e:	40a2                	lw	ra,8(sp)
10005f20:	0131                	addi	sp,sp,12
10005f22:	8082                	ret

10005f24 <set_gpadc_idle>:
10005f24:	1151                	addi	sp,sp,-12
10005f26:	c406                	sw	ra,8(sp)
10005f28:	4501                	li	a0,0
10005f2a:	d5cff0ef          	jal	10005486 <omw_set_gpadc_busy>
10005f2e:	40a2                	lw	ra,8(sp)
10005f30:	0131                	addi	sp,sp,12
10005f32:	8082                	ret

10005f34 <omw_svc_2g4_en_whiten_tx>:
10005f34:	8082                	ret

10005f36 <omw_svc_2g4_en_whiten_rx>:
10005f36:	8082                	ret

10005f38 <rf_private_2g4_init>:
10005f38:	1151                	addi	sp,sp,-12
10005f3a:	c406                	sw	ra,8(sp)
10005f3c:	c222                	sw	s0,4(sp)
10005f3e:	842a                	mv	s0,a0
10005f40:	30047073          	csrci	mstatus,8
10005f44:	c6cff0ef          	jal	100053b0 <omw_rf_init>
10005f48:	20002737          	lui	a4,0x20002
10005f4c:	200027b7          	lui	a5,0x20002
10005f50:	66c78793          	addi	a5,a5,1644 # 2000266c <rf_2g4_rx_data_buf>
10005f54:	4ef72e23          	sw	a5,1276(a4) # 200024fc <rf_2g4_fifo>
10005f58:	20002737          	lui	a4,0x20002
10005f5c:	200027b7          	lui	a5,0x20002
10005f60:	50078793          	addi	a5,a5,1280 # 20002500 <rf_2g4_mgr>
10005f64:	66f72423          	sw	a5,1640(a4) # 20002668 <rf_2g4_para>
10005f68:	8522                	mv	a0,s0
10005f6a:	c0eff0ef          	jal	10005378 <omw_svc_2g4_init>
10005f6e:	4501                	li	a0,0
10005f70:	dc0ff0ef          	jal	10005530 <omw_rf_set_tx_pwr_lvl>
10005f74:	9aaff0ef          	jal	1000511e <RF_2G4_PrepareStart>
10005f78:	fc5fe0ef          	jal	10004f3c <RF_2G4_UpdateDesc_TxPkt>
10005f7c:	ab6ff0ef          	jal	10005232 <RF_2G4_UpdateDesc_RxPkt>
10005f80:	400807b7          	lui	a5,0x40080
10005f84:	07a00713          	li	a4,122
10005f88:	c398                	sw	a4,0(a5)
10005f8a:	00f44503          	lbu	a0,15(s0)
10005f8e:	3765                	jal	10005f36 <omw_svc_2g4_en_whiten_rx>
10005f90:	00f44503          	lbu	a0,15(s0)
10005f94:	3745                	jal	10005f34 <omw_svc_2g4_en_whiten_tx>
10005f96:	01c44783          	lbu	a5,28(s0)
10005f9a:	cf8d                	beqz	a5,10005fd4 <rf_private_2g4_init+0x9c>
10005f9c:	200027b7          	lui	a5,0x20002
10005fa0:	68078d23          	sb	zero,1690(a5) # 2000269a <tx_rx_cfg_mode>
10005fa4:	200027b7          	lui	a5,0x20002
10005fa8:	50078793          	addi	a5,a5,1280 # 20002500 <rf_2g4_mgr>
10005fac:	02078fa3          	sb	zero,63(a5)
10005fb0:	200027b7          	lui	a5,0x20002
10005fb4:	660780a3          	sb	zero,1633(a5) # 20002661 <current_tx_rx_switch_flag>
10005fb8:	200027b7          	lui	a5,0x20002
10005fbc:	68078c23          	sb	zero,1688(a5) # 20002698 <rx_restart_flag>
10005fc0:	200027b7          	lui	a5,0x20002
10005fc4:	68078ca3          	sb	zero,1689(a5) # 20002699 <tx_restart_flag>
10005fc8:	30046073          	csrsi	mstatus,8
10005fcc:	40a2                	lw	ra,8(sp)
10005fce:	4412                	lw	s0,4(sp)
10005fd0:	0131                	addi	sp,sp,12
10005fd2:	8082                	ret
10005fd4:	200027b7          	lui	a5,0x20002
10005fd8:	4705                	li	a4,1
10005fda:	68e78d23          	sb	a4,1690(a5) # 2000269a <tx_rx_cfg_mode>
10005fde:	b7d9                	j	10005fa4 <rf_private_2g4_init+0x6c>

10005fe0 <memcpy>:
10005fe0:	832a                	mv	t1,a0
10005fe2:	ca09                	beqz	a2,10005ff4 <memcpy+0x14>
10005fe4:	0005c383          	lbu	t2,0(a1)
10005fe8:	00730023          	sb	t2,0(t1) # ff0000 <__ROM_SIZE+0xfb0000>
10005fec:	167d                	addi	a2,a2,-1
10005fee:	0305                	addi	t1,t1,1
10005ff0:	0585                	addi	a1,a1,1
10005ff2:	fa6d                	bnez	a2,10005fe4 <memcpy+0x4>
10005ff4:	8082                	ret
	...

10005ff8 <memset>:
10005ff8:	832a                	mv	t1,a0
10005ffa:	c611                	beqz	a2,10006006 <memset+0xe>
10005ffc:	00b30023          	sb	a1,0(t1)
10006000:	167d                	addi	a2,a2,-1
10006002:	0305                	addi	t1,t1,1
10006004:	fe65                	bnez	a2,10005ffc <memset+0x4>
10006006:	8082                	ret
	...

1000600a <memcmp>:
1000600a:	4701                	li	a4,0
1000600c:	00e61463          	bne	a2,a4,10006014 <memcmp+0xa>
10006010:	4501                	li	a0,0
10006012:	8082                	ret
10006014:	00e507b3          	add	a5,a0,a4
10006018:	0705                	addi	a4,a4,1
1000601a:	00e586b3          	add	a3,a1,a4
1000601e:	0007c783          	lbu	a5,0(a5)
10006022:	fff6c683          	lbu	a3,-1(a3) # fffdffff <__StackTop+0xdffdbfff>
10006026:	fed783e3          	beq	a5,a3,1000600c <memcmp+0x2>
1000602a:	40d78533          	sub	a0,a5,a3
1000602e:	8082                	ret
10006030:	040a                	slli	s0,s0,0x2
10006032:	1000                	addi	s0,sp,32
10006034:	0434                	addi	a3,sp,520
10006036:	1000                	addi	s0,sp,32
10006038:	0410                	addi	a2,sp,512
1000603a:	1000                	addi	s0,sp,32
1000603c:	041a                	slli	s0,s0,0x6
1000603e:	1000                	addi	s0,sp,32
10006040:	0438                	addi	a4,sp,520
10006042:	1000                	addi	s0,sp,32
10006044:	0454                	addi	a3,sp,516
10006046:	1000                	addi	s0,sp,32
10006048:	046e                	slli	s0,s0,0x1b
1000604a:	1000                	addi	s0,sp,32
1000604c:	0474                	addi	a3,sp,524
1000604e:	1000                	addi	s0,sp,32
10006050:	047a                	slli	s0,s0,0x1e
10006052:	1000                	addi	s0,sp,32
10006054:	1594                	addi	a3,sp,736
10006056:	1000                	addi	s0,sp,32
10006058:	15c6                	slli	a1,a1,0x31
1000605a:	1000                	addi	s0,sp,32
1000605c:	15d2                	slli	a1,a1,0x34
1000605e:	1000                	addi	s0,sp,32
10006060:	15d8                	addi	a4,sp,740
10006062:	1000                	addi	s0,sp,32
10006064:	15de                	slli	a1,a1,0x37
10006066:	1000                	addi	s0,sp,32
10006068:	15f4                	addi	a3,sp,748
1000606a:	1000                	addi	s0,sp,32
1000606c:	1b94                	addi	a3,sp,496
1000606e:	1000                	addi	s0,sp,32
10006070:	1bac                	addi	a1,sp,504
10006072:	1000                	addi	s0,sp,32
10006074:	1c9e                	slli	s9,s9,0x27
10006076:	1000                	addi	s0,sp,32
10006078:	1c9e                	slli	s9,s9,0x27
1000607a:	1000                	addi	s0,sp,32
1000607c:	1c9e                	slli	s9,s9,0x27
1000607e:	1000                	addi	s0,sp,32
10006080:	1c9e                	slli	s9,s9,0x27
10006082:	1000                	addi	s0,sp,32
10006084:	1c9e                	slli	s9,s9,0x27
10006086:	1000                	addi	s0,sp,32
10006088:	1c9e                	slli	s9,s9,0x27
1000608a:	1000                	addi	s0,sp,32
1000608c:	1c9e                	slli	s9,s9,0x27
1000608e:	1000                	addi	s0,sp,32
10006090:	1b90                	addi	a2,sp,496
10006092:	1000                	addi	s0,sp,32
10006094:	1c9e                	slli	s9,s9,0x27
10006096:	1000                	addi	s0,sp,32
10006098:	1c9e                	slli	s9,s9,0x27
1000609a:	1000                	addi	s0,sp,32
1000609c:	1c9e                	slli	s9,s9,0x27
1000609e:	1000                	addi	s0,sp,32
100060a0:	1c10                	addi	a2,sp,560
100060a2:	1000                	addi	s0,sp,32
100060a4:	1c9e                	slli	s9,s9,0x27
100060a6:	1000                	addi	s0,sp,32
100060a8:	1c9e                	slli	s9,s9,0x27
100060aa:	1000                	addi	s0,sp,32
100060ac:	1bc0                	addi	s0,sp,500
100060ae:	1000                	addi	s0,sp,32
100060b0:	1c9e                	slli	s9,s9,0x27
100060b2:	1000                	addi	s0,sp,32
100060b4:	1c06                	slli	s8,s8,0x21
100060b6:	1000                	addi	s0,sp,32
100060b8:	1c9e                	slli	s9,s9,0x27
100060ba:	1000                	addi	s0,sp,32
100060bc:	1c9e                	slli	s9,s9,0x27
100060be:	1000                	addi	s0,sp,32
100060c0:	1c10                	addi	a2,sp,560
100060c2:	1000                	addi	s0,sp,32
100060c4:	1c9e                	slli	s9,s9,0x27
100060c6:	1000                	addi	s0,sp,32
100060c8:	1bac                	addi	a1,sp,504
100060ca:	1000                	addi	s0,sp,32
100060cc:	1e58                	addi	a4,sp,820
100060ce:	1000                	addi	s0,sp,32
100060d0:	1e6e                	slli	t3,t3,0x3b
100060d2:	1000                	addi	s0,sp,32
100060d4:	1e86                	slli	t4,t4,0x21
100060d6:	1000                	addi	s0,sp,32
100060d8:	2064                	.insn	2, 0x2064
100060da:	1000                	addi	s0,sp,32
100060dc:	1e76                	slli	t3,t3,0x3d
100060de:	1000                	addi	s0,sp,32
100060e0:	1e7e                	slli	t3,t3,0x3f
100060e2:	1000                	addi	s0,sp,32
100060e4:	1eac                	addi	a1,sp,888
100060e6:	1000                	addi	s0,sp,32
100060e8:	2064                	.insn	2, 0x2064
100060ea:	1000                	addi	s0,sp,32
100060ec:	1ecc                	addi	a1,sp,884
100060ee:	1000                	addi	s0,sp,32
100060f0:	1edc                	addi	a5,sp,884
100060f2:	1000                	addi	s0,sp,32
100060f4:	1f0e                	slli	t5,t5,0x23
100060f6:	1000                	addi	s0,sp,32
100060f8:	1f18                	addi	a4,sp,944
100060fa:	1000                	addi	s0,sp,32
100060fc:	1ee8                	addi	a0,sp,892
100060fe:	1000                	addi	s0,sp,32
10006100:	1ef4                	addi	a3,sp,892
10006102:	1000                	addi	s0,sp,32
10006104:	1f24                	addi	s1,sp,952
10006106:	1000                	addi	s0,sp,32
10006108:	1f2c                	addi	a1,sp,952
1000610a:	1000                	addi	s0,sp,32
1000610c:	1f34                	addi	a3,sp,952
1000610e:	1000                	addi	s0,sp,32
10006110:	1f5e                	slli	t5,t5,0x37
10006112:	1000                	addi	s0,sp,32
10006114:	1fd0                	addi	a2,sp,1012
10006116:	1000                	addi	s0,sp,32
10006118:	1fe0                	addi	s0,sp,1020
1000611a:	1000                	addi	s0,sp,32
1000611c:	1f84                	addi	s1,sp,1008
1000611e:	1000                	addi	s0,sp,32
10006120:	1faa                	slli	t6,t6,0x2a
10006122:	1000                	addi	s0,sp,32
10006124:	1fec                	addi	a1,sp,1020
10006126:	1000                	addi	s0,sp,32
10006128:	1ff8                	addi	a4,sp,1020
1000612a:	1000                	addi	s0,sp,32
1000612c:	2064                	.insn	2, 0x2064
1000612e:	1000                	addi	s0,sp,32
10006130:	2064                	.insn	2, 0x2064
10006132:	1000                	addi	s0,sp,32
10006134:	2064                	.insn	2, 0x2064
10006136:	1000                	addi	s0,sp,32
10006138:	2064                	.insn	2, 0x2064
1000613a:	1000                	addi	s0,sp,32
1000613c:	2002                	.insn	2, 0x2002
1000613e:	1000                	addi	s0,sp,32
10006140:	2018                	.insn	2, 0x2018
10006142:	1000                	addi	s0,sp,32
10006144:	202c                	.insn	2, 0x202c
10006146:	1000                	addi	s0,sp,32
10006148:	207e                	.insn	2, 0x207e
1000614a:	1000                	addi	s0,sp,32

1000614c <hold.8>:
1000614c:	0002 000a 000f 0014 001e 003c 00b4 012c     ..........<...,.
1000615c:	0258 0000                                   X...

10006160 <x100.1>:
10006160:	0fa0 0000 0dac 0000 0bb8 0000 09c4 0000     ................
10006170:	07d0 0000 0640 0000                         ....@...

10006178 <gpadc_batvoltoffset>:
10006178:	01f7 0504 0807 0608 0406 0002 feff 00fd     ................

10006188 <gpadc_voltoffset>:
10006188:	fcf9 fffd ffff 0000 0101 0101 0001 f2ff     ................
10006198:	f9f6 fefc feff 00ff 0100 0201 0202 f8f2     ................
100061a8:	fcf9 fefd 00ff 0000 0001 0100 f201 faf7     ................
100061b8:	fdfc fefe ffff 0100 0101 0000 f7f3 fcf9     ................
100061c8:	fefd 00ff 0000 0100 0101 f501 fbf9 fefc     ................
100061d8:	fffe ffff 00ff 0000 0000 faf7 fefc fffe     ................
100061e8:	fffe 00ff ffff 00ff fb00 fdfc fefd feff     ................
100061f8:	fffe ff00 ffff 0000 0001 00ff 0000 0000     ................
10006208:	0100 0000 0100 0601 0405 0302 0202 0301     ................
10006218:	0203 0102 0201 0807 0507 0204 0102 0202     ................
10006228:	0102 0001 0301 0a0a 0508 0304 0202 0202     ................
10006238:	0102 0100 0600 0909 0609 0304 0202 0102     ................
10006248:	0101 ff01 0704 0a0a 0708 0404 0303 0101     ................
10006258:	0100 03fc 0806 0a0a 0708 0405 0203 0102     ................
10006268:	fc02 0401 0a07 0b0a 0709 0406 0304 0202     ................
10006278:	fbf1 02ff 0607 0909 0607 0404 0304 ef01     ................
10006288:	fbf7 0300 0504 0807 0507 0303 0102 f5ee     ................
10006298:	fefb 0300 0504 0707 0407 0202 ee02 f6f2     ................
100062a8:	fffb 00fe 0302 0504 0204 0001 f2ee f9f5     ................
100062b8:	fefc ffff 0200 0303 0203 ee00 f5f2 faf6     ................
100062c8:	fffe 00ff 0102 0303 0002 f2ee f6f5 f9f7     ................
100062d8:	fcfb fefc fffe 0000 ee00 f5f2 f7f6 faf8     ................
100062e8:	fbfb fefe fffe 0000 f2ee f6f5 f8f7 faf8     ................
100062f8:	fbfa fdfd fefe eefe f5f2 f7f6 f8f8 fdfc     ................
10006308:	00ff 0202 0202 f2ee f6f5 f8f7 fcf8 0100     ................
10006318:	0100 0402 ee03 f5f2 f7f6 f8f8 00fc 0100     ................
10006328:	0301 0204 f2ee f6f5 f8f7 fcf8 0000 0000     ................
10006338:	0302 ee02 f5f2 f7f6 f8f8 00fc 0000 0201     ................
10006348:	0202 f2ee f6f5 f8f7 fcf8 0000 0100 0202     ................
10006358:	ee02 f5f2 f7f6 f8f8 00fc 0000 0201 0203     ................
10006368:	f2ee f6f5 f8f7 fcf8 0000 0100 0302 0003     ................

10006378 <k_boot>:
10006378:	ffff 03e8 0001 0384 02bc 0001 ffff 03e8     ................
10006388:	0001 0000 07d0 0001                         ........

10006390 <k_ack>:
10006390:	0000 00c8 0000 0bb8 00c8 0000 0000 00c8     ................
100063a0:	0000 0bb8 00c8 0000 0000 00c8 0000 0000     ................

100063b0 <h_init>:
100063b0:	e667 6a09 ae85 bb67 f372 3c6e f53a a54f     g..j..g.r.n<:.O.
100063c0:	527f 510e 688c 9b05 d9ab 1f83 cd19 5be0     .R.Q.h.........[

100063d0 <k_lux>:
100063d0:	0000 09f6 0ba4 0c30 2108 2000 219c 2000     ......0..!. .!. 
100063e0:	235c 2000 2130 2000 0000 2542 0102 1b06     \#. 0!. ..B%....
100063f0:	0003 0001                                   ....

100063f4 <k.0>:
100063f4:	643c 003d 2c46 0147 0048 0049 0145 e852     <d=.F,G.H.I.E.R.
10006404:	0353 0000                                   S...

10006408 <k_hold_code>:
10006408:	0001 0000 07d0 0000 0002 0000 2710 0000     .............'..
10006418:	0003 0000 4e20 0000 0004 0000 7530 0000     .... N......0u..
10006428:	0005 0000 ea60 0000 0006 0000 bf20 0002     ....`....... ...
10006438:	0007 0000 93e0 0004 0008 0000 27c0 0009     .............'..
10006448:	0009 0000 3a98 0000                         .....:..

10006450 <k_on_code>:
10006450:	0001 0000 0032 0000 0002 0000 0064 0000     ....2.......d...

10006460 <k_stby_code>:
10006460:	0001 0000 0000 0000 0002 0000 000a 0000     ................
10006470:	0003 0000 0014 0000 0004 0000 001e 0000     ................

10006480 <k_sens_code>:
10006480:	0001 0000 3880 0001 0002 0000 ea60 0000     .....8......`...
10006490:	0003 0000 88b8 0000 0004 0000 61a8 0000     .............a..
100064a0:	0005 0000 4e20 0000 0006 0000 afc8 0000     .... N..........
100064b0:	0008 0000 7530 0000                         ....0u..

100064b8 <k_lux_code>:
100064b8:	0001 0000 0ba4 0000 0002 0000 09f6 0000     ................
100064c8:	0003 0000 0c30 0000 0004 0000 0000 0000     ....0...........

100064d8 <k_bq1>:
100064d8:	38a9 0000 aede ffff 38a9 0000 5a6d 0000     .8.......8..mZ..
100064e8:	c09d ffff 38b2 0000 abd9 ffff 38b2 0000     .....8.......8..
100064f8:	5f44 0000 c094 ffff 4e45 0000 8dd4 ffff     D_......EN......
10006508:	4e45 0000 5a81 0000 c3f0 ffff               EN...Z......

10006514 <k_bq2>:
10006514:	3f40 0000 a36c ffff 3f40 0000 5e5e 0000     @?..l...@?..^^..
10006524:	c252 ffff 226a 0000 d6e3 ffff 226a 0000     R...j"......j"..
10006534:	533d 0000 d10f ffff 0e85 0000 0e85 0000     =S..............
10006544:	0000 0000 208b 0000 0000 0000               ..... ......

10006550 <sens.7>:
10006550:	3880 0001 ea60 0000 88b8 0000 7530 0000     .8..`.......0u..
10006560:	61a8 0000 4e20 0000 0020 0000 3130 3332     .a.. N.. ...0123
10006570:	3534 3736 3938 6261 6463 6665 0000 0000     456789abcdef....
10006580:	3130 3332 3534 3736 3938 4241 4443 4645     0123456789ABCDEF
10006590:	0000 0000 5245 4f52 0052 0000 255b 5d64     ....ERROR...[%d]
100065a0:	4420 5445 6520 253a 2064 6874 3a72 6425      DET e:%d thr:%d
100065b0:	7320 6e65 3a73 6425 7420 3a78 6425 7320      sens:%d tx:%d s
100065c0:	6e65 3a64 6425 000a 255b 5d64 4220 454c     end:%d..[%d] BLE
100065d0:	7320 6174 7574 2073 7874 6f20 0a6e 0000      status tx on...
100065e0:	255b 5d64 4220 454c 5220 4745 7720 6e69     [%d] BLE REG win
100065f0:	6f64 2077 706f 6e65 2520 2064 0a73 0000     dow open %d s...
10006600:	255b 5d64 5220 3a46 6e20 206f 7267 756f     [%d] RF: no grou
10006610:	2c70 6b20 7965 6e20 746f 7320 6e65 0a74     p, key not sent.
10006620:	0000 0000 255b 5d64 5220 2046 5854 6b20     ....[%d] RF TX k
10006630:	7965 253a 2078 7267 756f 3a70 6425 6920     ey:%x group:%d i
10006640:	3a64 6425 000a 0000 255b 5d64 4b20 5945     d:%d....[%d] KEY
10006650:	2520 2078 7270 7365 3a73 6425 6720 6f72      %x press:%d gro
10006660:	7075 253a 2064 6977 3a6e 6425 000a 0000     up:%d win:%d....
10006670:	255b 5d64 4220 454c 7220 6a65 6365 3a74     [%d] BLE reject:
10006680:	7325 000a 6f6e 6b20 7965 0000 6973 6574     %s..no key..site
10006690:	0000 0000 7561 6874 0000 0000 6176 756c     ....auth....valu
100066a0:	0065 0000 255b 5d64 4220 454c 6f20 646c     e...[%d] BLE old
100066b0:	7320 7165 253a 2078 616c 7473 253a 0a78      seq:%x last:%x.
100066c0:	0000 0000 255b 5d64 4220 454c 4320 444d     ....[%d] BLE CMD
100066d0:	6f20 3a70 7825 7620 6c61 253a 2078 7267      op:%x val:%x gr
100066e0:	756f 3a70 6425 7320 7165 253a 2078 6d28     oup:%d seq:%x (m
100066f0:	2079 7267 756f 3a70 6425 0a29 0000 0000     y group:%d).....
10006700:	255b 5d64 4220 454c 7220 6765 6420 7461     [%d] BLE reg dat
10006710:	2061 6769 6f6e 6572 3a64 7720 6e69 6f64     a ignored: windo
10006720:	2077 6c63 736f 6465 000a 0000 6572 2067     w closed....reg 
10006730:	6863 6365 006b 0000 255b 5d64 4220 454c     check...[%d] BLE
10006740:	5220 4745 6f20 206b 6973 6574 253a 0a78      REG ok site:%x.
10006750:	0000 0000 3031 324e 2d30 4552 0047 0000     ....10N20-REG...
10006760:	5f72 7277 7469 5f65 6461 7264 775f 665f     r_write_addr_w_f
10006770:	6961 0a6c 0000 0000 5f72 7277 7469 5f65     ail.....r_write_
10006780:	6572 5f67 6461 7264 665f 6961 0a6c 0000     reg_addr_fail...
10006790:	5f72 7277 7469 5f65 6461 7264 725f 665f     r_write_addr_r_f
100067a0:	6961 0a6c 0000 0000 7277 7469 5f65 6461     ail.....write_ad
100067b0:	7264 775f 665f 6961 0a6c 0000 7277 7469     dr_w_fail...writ
100067c0:	5f65 6572 5f67 6461 7264 665f 6961 0a6c     e_reg_addr_fail.
100067d0:	0000 0000 7277 7469 5f65 6164 6174 665f     ....write_data_f
100067e0:	6961 0a6c 0000 0000 6c66 7361 2068 7830     ail.....flash 0x
100067f0:	6633 3030 0030 0000 6c66 7361 2068 4955     3f000...flash UI
10006800:	0044 0000 6966 6578 0064 0000 6f4e 2076     D...fixed...Nov 
10006810:	3033 3220 3230 0036 3031 324e 2030 3156     30 2026.10N20 V1
10006820:	372e 302e 4220 454c 415f 5050 253a 2064     .7.0 BLE_APP:%d 
10006830:	5542 5953 253a 2f64 6425 5220 5f46 4457     BUSY:%d/%d RF_WD
10006840:	253a 2064 2528 2073 7325 0a29 0000 0000     :%d (%s %s).....
10006850:	3731 343a 3a38 3330 0000 0000 4453 5f4b     17:48:03....SDK_
10006860:	4556 5352 4f49 3a4e 7825 5320 4b44 445f     VERSION:%x SDK_D
10006870:	5441 3a45 7825 000a 4552 4553 2054 6572     ATE:%x..RESET re
10006880:	6f63 6472 253a 0a78 0000 0000 4449 6120     cord:%x.....ID a
10006890:	6464 3a72 7825 2520 2078 7825 2520 2078     ddr:%x %x %x %x 
100068a0:	7825 2520 2078 6469 253a 2064 7266 6d6f     %x %x id:%d from
100068b0:	2520 0a73 0000 0000 5249 5220 6365 6965      %s.....IR Recei
100068c0:	6576 2072 6e49 7469 000a 0000 4c42 2045     ver Init....BLE 
100068d0:	656b 3a79 6425 7320 7469 3a65 7825 7320     key:%d site:%x s
100068e0:	7165 253a 0a78 0000 6564 5f76 696c 6867     eq:%x...dev_ligh
100068f0:	5f74 6e69 7469 000a 5441 3031 6920 696e     t_init..AT10 ini
10006900:	2074 6166 6c69 253a 0a64 0000 6564 5f76     t fail:%d...dev_
10006910:	6172 6164 5f72 6e69 7469 000a 6564 6574     radar_init..dete
10006920:	7463 7320 756f 6372 3a65 6425 6120 7475     ct source:%d aut
10006930:	5f6f 6166 6c6c 6162 6b63 253a 0a64 0000     o_fallback:%d...
10006940:	6564 5f76 6477 5f74 6e69 7469 000a 0000     dev_wdt_init....
10006950:	7267 756f 3a70 6425 7320 6e65 3a73 6425     group:%d sens:%d
10006960:	7320 6174 646e 7962 253a 2064 6e6f 253a      standby:%d on:%
10006970:	2064 6f68 646c 6d5f 3a73 6425 000a 0000     d hold_ms:%d....
10006980:	6164 6174 3a31 6425 000a 0000 5249 6920     data1:%d....IR i
10006990:	6e67 726f 3a65 7825 000a 0000 255b 5d64     gnore:%x....[%d]
100069a0:	4c20 4e49 204b 7473 7261 2074 6573 3a71      LINK start seq:
100069b0:	6425 000a 255b 5d64 5220 2046 5852 7420     %d..[%d] RF RX t
100069c0:	7079 3a65 6425 6720 6f72 7075 253a 2064     ype:%d group:%d 
100069d0:	6469 253a 2064 6d28 2079 7267 756f 3a70     id:%d (my group:
100069e0:	6425 2029 6164 6174 253a 0078 6120 6c6c     %d) data:%x. all
100069f0:	776f 253a 2064 756c 3a78 6425 7420 3a68     ow:%d lux:%d th:
10006a00:	6425 000a 255b 5d64 4220 454c 4720 5052     %d..[%d] BLE GRP
10006a10:	6f20 3a70 7825 7620 6c61 253a 2064 6573      op:%x val:%d se
10006a20:	3a71 7825 000a 0000 255b 5d64 4220 454c     q:%x....[%d] BLE
10006a30:	5220 4745 7720 6e69 6f64 2077 6c63 736f      REG window clos
10006a40:	6465 000a 255b 5d64 4220 454c 7320 6174     ed..[%d] BLE sta
10006a50:	7574 2073 7874 6f20 6666 000a 255b 5d64     tus tx off..[%d]
10006a60:	5320 4154 4b43 6d20 7861 253a 2064 666f      STACK max:%d of
10006a70:	253a 0a64 0000 0000 255b 5d64 4220 454c     :%d.....[%d] BLE
10006a80:	6120 7664 3733 6120 796e 253a 2064 7061      adv37 any:%d ap
10006a90:	3a70 6425 000a 0000 255b 5d64 4720 5052     p:%d....[%d] GRP
10006aa0:	7420 2078 6f6d 6974 6e6f 253a 2064 656b      tx motion:%d ke
10006ab0:	3a79 6425 2f20 7220 2078 6f6d 6974 6e6f     y:%d / rx motion
10006ac0:	253a 2064 656b 3a79 6425 000a 255b 5d64     :%d key:%d..[%d]
10006ad0:	4c20 4e49 204b 7872 253a 2064 696d 7373      LINK rx:%d miss
10006ae0:	253a 2064 616d 7278 6e75 253a 2064 616c     :%d maxrun:%d la
10006af0:	7473 253a 0a64 0000 255b 5d64 5220 2046     st:%d...[%d] RF 
10006b00:	494b 4b43 6920 6c64 2065 3a6e 6425 7220     KICK idle n:%d r
10006b10:	3a78 6425 000a 0000 255b 5d64 5220 5746     x:%d....[%d] RFW
10006b20:	2044 6469 656c 253a 2064 7571 6569 3a74     D idle:%d quiet:
10006b30:	6425 7220 3a78 6425 000a 0000 5441 3031     %d rx:%d....AT10
10006b40:	7420 7268 6620 6961 3a6c 7825 000a 0000      thr fail:%x....
10006b50:	255b 5d64 4120 3154 2030 554f 3d54 6425     [%d] AT10 OUT=%d
10006b60:	000a 0000 255b 5d64 5320 2054 616d 3a78     ....[%d] ST max:
10006b70:	6425 6620 6f6c 726f 253a 2064 6573 736e     %d floor:%d sens
10006b80:	253a 2064 6465 6567 3a73 6425 6620 3a62     :%d edges:%d fb:
10006b90:	6425 0000 6120 3174 3a30 6425 6c20 7875     %d.. at10:%d lux
10006ba0:	253a 2064 6874 253a 0a64 0000 4946 544c     :%d th:%d...FILT
10006bb0:	7320 6c69 6e65 2074 3e2d 4120 3154 2030      silent -> AT10 
10006bc0:	6e6f 796c 000a 0000 000a 0000               only........

10006bcc <freq_ratios>:
10006bcc:	0101 0101 0402 1408 6428 00fa               ........(d..

10006bd8 <rssi_thresholds>:
10006bd8:	0309 0368 03d2 0449 04cf 0566               ..h...I...f.

Disassembly of section .data:

20000000 <__VECTOR_TABLE>:
	...
2000000c:	47e6 1000 0000 0000 0000 0000 0000 0000     .G..............
2000001c:	47e6 1000 0000 0000 0000 0000 0000 0000     .G..............
2000002c:	47e6 1000 0000 0000 0000 0000 0000 0000     .G..............
2000003c:	0000 0000 2a62 1000 47e6 1000 0e4c 2000     ....b*...G..L.. 
2000004c:	47e6 1000 47e6 1000 47e6 1000 47e6 1000     .G...G...G...G..
2000005c:	47e6 1000 47e6 1000 2a5e 1000 47e6 1000     .G...G..^*...G..
2000006c:	47e6 1000 47e6 1000 47e6 1000 47e6 1000     .G...G...G...G..
2000007c:	47e6 1000 0e82 2000 47e6 1000 47e6 1000     .G..... .G...G..
2000008c:	47e6 1000 47e6 1000 47e6 1000 47e6 1000     .G...G...G...G..
2000009c:	47e6 1000 2a08 1000 28ee 1000 2a1c 1000     .G...*...(...*..
200000ac:	2a66 1000 2a6a 1000 2a6e 1000 2a72 1000     f*..j*..n*..r*..
200000bc:	2a76 1000                                   v*..

200000c0 <floor_hold>:
200000c0:	0004 0000                                   ....

200000c4 <next_pos>:
200000c4:	0001 0000                                   ....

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
2000022c:	2508 2000                                   .%. 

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
20000278:	0328 2000 6000 0000 25e4 2000 6000 0000     (.. .`...%. .`..
20000288:	0360 2000 6000 0000 0340 2000 6000 0000     `.. .`..@.. .`..
20000298:	0000 0000 6000 0000 0338 2000 6000 0000     .....`..8.. .`..
200002a8:	0358 2000 6000 0000 045c 2000 6008 0000     X.. .`..\.. .`..

200002b8 <rf_call_desc_list_tx_process>:
200002b8:	0350 2000 6000 0000 04ac 2000 6000 0000     P.. .`..... .`..
200002c8:	25fc 2000 6000 0000 0378 2000 6000 0000     .%. .`..x.. .`..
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
200003a8:	2614 2000 1008 0007                         .&. ....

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
20000662:	2f47a703          	lw	a4,756(a5)
{
20000666:	1161                	addi	sp,sp,-8
20000668:	c222                	sw	s0,4(sp)
    rx_any++;
2000066a:	0705                	addi	a4,a4,1
{
2000066c:	c026                	sw	s1,0(sp)
    rx_any++;
2000066e:	2ee7aa23          	sw	a4,756(a5)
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
200006d4:	2f87a683          	lw	a3,760(a5)
200006d8:	96a6                	add	a3,a3,s1
200006da:	2ed7ac23          	sw	a3,760(a5)
            if (!mail_full) {
200006de:	2fc7c683          	lbu	a3,764(a5)
200006e2:	e295                	bnez	a3,20000706 <ble_rx+0xca>
                for (uint32_t k = 0; k < MSG_LEN; k++) mail[k] = d[i + 4U + k];
200006e4:	30078313          	addi	t1,a5,768
200006e8:	4661                	li	a2,24
200006ea:	00d705b3          	add	a1,a4,a3
200006ee:	0005c503          	lbu	a0,0(a1)
200006f2:	00d305b3          	add	a1,t1,a3
200006f6:	0685                	addi	a3,a3,1
200006f8:	00a58023          	sb	a0,0(a1)
200006fc:	fec697e3          	bne	a3,a2,200006ea <ble_rx+0xae>
                mail_full = 1;
20000700:	4705                	li	a4,1
20000702:	2ee78e23          	sb	a4,764(a5)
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
20000748:	a4568693          	addi	a3,a3,-1467 # ba45 <dev_radar.c.f5b2f45a+0x6ec>
2000074c:	cd478793          	addi	a5,a5,-812 # 20001cd4 <__data_end__>
20000750:	00d61563          	bne	a2,a3,2000075a <frame_done+0x34>
20000754:	46fd                	li	a3,31
20000756:	00e6f863          	bgeu	a3,a4,20000766 <frame_done+0x40>
        foreign = 1;
2000075a:	4705                	li	a4,1
2000075c:	32e78a23          	sb	a4,820(a5)
        rejected = code;
20000760:	32a7ac23          	sw	a0,824(a5)
        return;
20000764:	8082                	ret
    foreign = 0;
20000766:	32078a23          	sb	zero,820(a5)
    nx = (uint8_t)((press_wr + 1U) % PRESS_Q);
2000076a:	33c7c703          	lbu	a4,828(a5)
    if (nx == press_rd) return;
2000076e:	33d7c683          	lbu	a3,829(a5)
    nx = (uint8_t)((press_wr + 1U) % PRESS_Q);
20000772:	0705                	addi	a4,a4,1
20000774:	8b0d                	andi	a4,a4,3
    if (nx == press_rd) return;
20000776:	02e68063          	beq	a3,a4,20000796 <frame_done+0x70>
    press_q[press_wr].code = code;
2000077a:	33c7c683          	lbu	a3,828(a5)
2000077e:	068e                	slli	a3,a3,0x3
20000780:	96be                	add	a3,a3,a5
20000782:	34a6a023          	sw	a0,832(a3)
    press_q[press_wr].t0 = now;
20000786:	33c7c683          	lbu	a3,828(a5)
    press_wr = nx;
2000078a:	32e78e23          	sb	a4,828(a5)
    press_q[press_wr].t0 = now;
2000078e:	068e                	slli	a3,a3,0x3
20000790:	96be                	add	a3,a3,a5
20000792:	34b6a223          	sw	a1,836(a3)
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
200007a6:	3607a703          	lw	a4,864(a5)
    if (!receiving) {
200007aa:	3647c683          	lbu	a3,868(a5)
    last_edge = now;
200007ae:	36a7a023          	sw	a0,864(a5)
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
200007d6:	36e78223          	sb	a4,868(a5)
            bits = 0;
200007da:	360782a3          	sb	zero,869(a5)
            data = 0;
200007de:	3607a423          	sw	zero,872(a5)
        if (gap_cb) gap_cb();
200007e2:	36c7a783          	lw	a5,876(a5)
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
200007fc:	3657c683          	lbu	a3,869(a5)
20000800:	4705                	li	a4,1
20000802:	00d71733          	sll	a4,a4,a3
20000806:	3687a683          	lw	a3,872(a5)
2000080a:	8f55                	or	a4,a4,a3
2000080c:	36e7a423          	sw	a4,872(a5)
    if (++bits >= 32) {
20000810:	3657c703          	lbu	a4,869(a5)
20000814:	46fd                	li	a3,31
20000816:	0705                	addi	a4,a4,1
20000818:	0ff77713          	zext.b	a4,a4
2000081c:	36e782a3          	sb	a4,869(a5)
20000820:	02e6f163          	bgeu	a3,a4,20000842 <ir_isr+0xaa>
        receiving = 0;
20000824:	36078223          	sb	zero,868(a5)
}
20000828:	4082                	lw	ra,0(sp)
        frame_done(data, now);
2000082a:	3687a503          	lw	a0,872(a5)
}
2000082e:	0111                	addi	sp,sp,4
        frame_done(data, now);
20000830:	bddd                	j	20000726 <frame_done>
    } else if (!(gap >= NEC_LOGIC0_MIN && gap <= NEC_LOGIC0_MAX)) {
20000832:	c7c70713          	addi	a4,a4,-900
20000836:	25800693          	li	a3,600
2000083a:	fce6fbe3          	bgeu	a3,a4,20000810 <ir_isr+0x78>
        receiving = 0;
2000083e:	36078223          	sb	zero,868(a5)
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
20000880:	0007a023          	sw	zero,0(a5) # 1f000000 <__etext+0xeff9408>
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
200008d2:	0007a023          	sw	zero,0(a5) # 1f000000 <__etext+0xeff9408>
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
2000091a:	06c1                	addi	a3,a3,16 # 1f000010 <__etext+0xeff9418>
2000091c:	4288                	lw	a0,0(a3)
2000091e:	00279713          	slli	a4,a5,0x2
20000922:	972e                	add	a4,a4,a1
20000924:	c308                	sw	a0,0(a4)
    for(i=0;i<len_word;i++)
20000926:	0785                	addi	a5,a5,1 # 1f000001 <__etext+0xeff9409>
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
20000936:	04440413          	addi	s0,s0,68 # 20002044 <wdalignbuf>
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
20000980:	00072023          	sw	zero,0(a4) # 1f000000 <__etext+0xeff9408>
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
200009de:	04458593          	addi	a1,a1,68 # 20002044 <wdalignbuf>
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
200009f6:	04470593          	addi	a1,a4,68 # 20002044 <wdalignbuf>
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
20000a34:	0007a423          	sw	zero,8(a5) # 1f000008 <__etext+0xeff9410>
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
20000a58:	c80080e7          	jalr	-896(ra) # 100006d4 <timer_disable>
    pause_req = 1;
20000a5c:	200027b7          	lui	a5,0x20002
20000a60:	cd478793          	addi	a5,a5,-812 # 20001cd4 <__data_end__>
20000a64:	4705                	li	a4,1
20000a66:	38e78c23          	sb	a4,920(a5)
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
20000a86:	fa860613          	addi	a2,a2,-88 # 20001fa8 <lamp_addr>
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
20000afa:	f0005097          	auipc	ra,0xf0005
20000afe:	4e6080e7          	jalr	1254(ra) # 10005fe0 <memcpy>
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
20000d1e:	04468693          	addi	a3,a3,68 # 20002044 <wdalignbuf>
20000d22:	8536                	mv	a0,a3
20000d24:	c816                	sw	t0,16(sp)
20000d26:	c61a                	sw	t1,12(sp)
20000d28:	c432                	sw	a2,8(sp)
20000d2a:	f0005097          	auipc	ra,0xf0005
20000d2e:	2b6080e7          	jalr	694(ra) # 10005fe0 <memcpy>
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
20000dee:	04458593          	addi	a1,a1,68 # 20002044 <wdalignbuf>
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
20000e1e:	f0005097          	auipc	ra,0xf0005
20000e22:	1c2080e7          	jalr	450(ra) # 10005fe0 <memcpy>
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
20000ede:	6847c603          	lbu	a2,1668(a5)
    rf_rx_frames++;
20000ee2:	6d07a703          	lw	a4,1744(a5)
    uint8_t nx = (uint8_t)((rxq_wr + 1U) % RXQ_NUM);
20000ee6:	0ff67613          	zext.b	a2,a2
    rf_rx_frames++;
20000eea:	0705                	addi	a4,a4,1
20000eec:	6ce7a823          	sw	a4,1744(a5)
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
20000f20:	5787c703          	lbu	a4,1400(a5)
20000f24:	10c70363          	beq	a4,a2,2000102a <rf_2g4_rx_handler+0x154>
    rxq[rxq_wr].group = d[15];
20000f28:	6847c683          	lbu	a3,1668(a5)
20000f2c:	4751                	li	a4,20
20000f2e:	00f54583          	lbu	a1,15(a0)
20000f32:	02e686b3          	mul	a3,a3,a4
20000f36:	96be                	add	a3,a3,a5
20000f38:	56b68e23          	sb	a1,1404(a3)
    rxq[rxq_wr].id    = d[16];
20000f3c:	6847c683          	lbu	a3,1668(a5)
20000f40:	01054583          	lbu	a1,16(a0)
20000f44:	02e686b3          	mul	a3,a3,a4
20000f48:	96be                	add	a3,a3,a5
20000f4a:	56b68ea3          	sb	a1,1405(a3)
    rxq[rxq_wr].type  = d[17];
20000f4e:	6847c683          	lbu	a3,1668(a5)
20000f52:	01154583          	lbu	a1,17(a0)
20000f56:	02e686b3          	mul	a3,a3,a4
20000f5a:	96be                	add	a3,a3,a5
20000f5c:	56b68f23          	sb	a1,1406(a3)
    rxq[rxq_wr].data  = ((uint32_t)d[18] << 24) | ((uint32_t)d[19] << 16) |
20000f60:	6847c583          	lbu	a1,1668(a5)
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
20000f8c:	58d5a023          	sw	a3,1408(a1)
    rxq[rxq_wr].press = d[22];
20000f90:	6847c683          	lbu	a3,1668(a5)
20000f94:	01654583          	lbu	a1,22(a0)
20000f98:	02e686b3          	mul	a3,a3,a4
20000f9c:	96be                	add	a3,a3,a5
20000f9e:	56b68fa3          	sb	a1,1407(a3)
    rxq[rxq_wr].has_app = (uint8_t)(d[23] == APP_MARK);
20000fa2:	6847c683          	lbu	a3,1668(a5)
20000fa6:	01754583          	lbu	a1,23(a0)
20000faa:	02e686b3          	mul	a3,a3,a4
20000fae:	f4b58593          	addi	a1,a1,-181
20000fb2:	0015b593          	seqz	a1,a1
20000fb6:	96be                	add	a3,a3,a5
20000fb8:	58b68423          	sb	a1,1416(a3)
    rxq[rxq_wr].app_seq = ((uint32_t)d[24] << 24) | ((uint32_t)d[25] << 16) |
20000fbc:	6847c583          	lbu	a1,1668(a5)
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
20000fe8:	58d5a223          	sw	a3,1412(a1)
    rxq[rxq_wr].has_seq = (uint8_t)(d[24] == SEQ_MARK);
20000fec:	6847c683          	lbu	a3,1668(a5)
20000ff0:	01854583          	lbu	a1,24(a0)
20000ff4:	02e686b3          	mul	a3,a3,a4
20000ff8:	f5b58593          	addi	a1,a1,-165
20000ffc:	0015b593          	seqz	a1,a1
20001000:	96be                	add	a3,a3,a5
20001002:	58b68623          	sb	a1,1420(a3)
    rxq[rxq_wr].seq = (uint16_t)(((uint16_t)d[25] << 8) | d[26]);
20001006:	6847c683          	lbu	a3,1668(a5)
2000100a:	01954583          	lbu	a1,25(a0)
2000100e:	02e686b3          	mul	a3,a3,a4
20001012:	01a54703          	lbu	a4,26(a0)
    rxq_wr = nx;
20001016:	68c78223          	sb	a2,1668(a5)
    rxq[rxq_wr].seq = (uint16_t)(((uint16_t)d[25] << 8) | d[26]);
2000101a:	0722                	slli	a4,a4,0x8
2000101c:	8dd9                	or	a1,a1,a4
2000101e:	05a2                	slli	a1,a1,0x8
20001020:	8321                	srli	a4,a4,0x8
20001022:	8f4d                	or	a4,a4,a1
20001024:	96be                	add	a3,a3,a5
20001026:	58e69523          	sh	a4,1418(a3)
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
200010c8:	54c78793          	addi	a5,a5,1356 # 2000254c <rf_2g4_rx_pkt_desc>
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
200010e6:	50a7a223          	sw	a0,1284(a5) # 20002504 <rf_2g4_mgr+0x4>
200010ea:	420007b7          	lui	a5,0x42000
200010ee:	4fbc                	lw	a5,88(a5)
200010f0:	83a1                	srli	a5,a5,0x8
200010f2:	8b85                	andi	a5,a5,1
200010f4:	c7d1                	beqz	a5,20001180 <omw_svc_2g4_set_access_word+0xa6>
200010f6:	4401                	li	s0,0
200010f8:	200004b7          	lui	s1,0x20000
200010fc:	200027b7          	lui	a5,0x20002
20001100:	50078793          	addi	a5,a5,1280 # 20002500 <rf_2g4_mgr>
20001104:	c23e                	sw	a5,4(sp)
20001106:	22c4a783          	lw	a5,556(s1) # 2000022c <reversed_access>
2000110a:	97a2                	add	a5,a5,s0
2000110c:	c03e                	sw	a5,0(sp)
2000110e:	4712                	lw	a4,4(sp)
20001110:	008707b3          	add	a5,a4,s0
20001114:	0047c503          	lbu	a0,4(a5)
20001118:	f0004097          	auipc	ra,0xf0004
2000111c:	f60080e7          	jalr	-160(ra) # 10005078 <reverse8>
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
20001144:	5047c783          	lbu	a5,1284(a5) # 20002504 <rf_2g4_mgr+0x4>
20001148:	8b85                	andi	a5,a5,1
2000114a:	40f007b3          	neg	a5,a5
2000114e:	fab7f793          	andi	a5,a5,-85
20001152:	0aa78793          	addi	a5,a5,170
20001156:	200026b7          	lui	a3,0x20002
2000115a:	53c68693          	addi	a3,a3,1340 # 2000253c <rf_2g4_preamble>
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
200011de:	4f97c783          	lbu	a5,1273(a5) # 200024f9 <is_sync>
200011e2:	0ff7f793          	zext.b	a5,a5
200011e6:	ebc5                	bnez	a5,20001296 <RF_2G4_RADIO_Handler+0xec>
200011e8:	04049a63          	bnez	s1,2000123c <RF_2G4_RADIO_Handler+0x92>
200011ec:	200027b7          	lui	a5,0x20002
200011f0:	5c07ac23          	sw	zero,1496(a5) # 200025d8 <rf_stop_desc>
200011f4:	42001737          	lui	a4,0x42001
200011f8:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
200011fc:	0ff7f793          	zext.b	a5,a5
20001200:	20002637          	lui	a2,0x20002
20001204:	5cf62e23          	sw	a5,1500(a2) # 200025dc <rssi>
20001208:	1ec74783          	lbu	a5,492(a4)
2000120c:	0ff7f793          	zext.b	a5,a5
20001210:	200026b7          	lui	a3,0x20002
20001214:	5ef6a023          	sw	a5,1504(a3) # 200025e0 <rx_gain>
20001218:	00070023          	sb	zero,0(a4)
2000121c:	420007b7          	lui	a5,0x42000
20001220:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
20001224:	200027b7          	lui	a5,0x20002
20001228:	5d47c783          	lbu	a5,1492(a5) # 200025d4 <rf_2g4_wait_ack>
2000122c:	4705                	li	a4,1
2000122e:	0ae79763          	bne	a5,a4,200012dc <RF_2G4_RADIO_Handler+0x132>
20001232:	200027b7          	lui	a5,0x20002
20001236:	5c078a23          	sb	zero,1492(a5) # 200025d4 <rf_2g4_wait_ack>
2000123a:	a8e9                	j	20001314 <RF_2G4_RADIO_Handler+0x16a>
2000123c:	37b5                	jal	200011a8 <omw_svc_24g_sync_end>
2000123e:	200027b7          	lui	a5,0x20002
20001242:	4705                	li	a4,1
20001244:	4ee78ca3          	sb	a4,1273(a5) # 200024f9 <is_sync>
20001248:	4782                	lw	a5,0(sp)
2000124a:	8b89                	andi	a5,a5,2
2000124c:	cbfd                	beqz	a5,20001342 <RF_2G4_RADIO_Handler+0x198>
2000124e:	200027b7          	lui	a5,0x20002
20001252:	5c07ac23          	sw	zero,1496(a5) # 200025d8 <rf_stop_desc>
20001256:	42001737          	lui	a4,0x42001
2000125a:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
2000125e:	0ff7f793          	zext.b	a5,a5
20001262:	20002637          	lui	a2,0x20002
20001266:	5cf62e23          	sw	a5,1500(a2) # 200025dc <rssi>
2000126a:	1ec74783          	lbu	a5,492(a4)
2000126e:	0ff7f793          	zext.b	a5,a5
20001272:	200026b7          	lui	a3,0x20002
20001276:	5ef6a023          	sw	a5,1504(a3) # 200025e0 <rx_gain>
2000127a:	00070023          	sb	zero,0(a4)
2000127e:	420007b7          	lui	a5,0x42000
20001282:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
20001286:	200027b7          	lui	a5,0x20002
2000128a:	5d47c783          	lbu	a5,1492(a5) # 200025d4 <rf_2g4_wait_ack>
2000128e:	4705                	li	a4,1
20001290:	04e79663          	bne	a5,a4,200012dc <RF_2G4_RADIO_Handler+0x132>
20001294:	a0ad                	j	200012fe <RF_2G4_RADIO_Handler+0x154>
20001296:	200027b7          	lui	a5,0x20002
2000129a:	5c07ac23          	sw	zero,1496(a5) # 200025d8 <rf_stop_desc>
2000129e:	42001737          	lui	a4,0x42001
200012a2:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
200012a6:	0ff7f793          	zext.b	a5,a5
200012aa:	20002637          	lui	a2,0x20002
200012ae:	5cf62e23          	sw	a5,1500(a2) # 200025dc <rssi>
200012b2:	1ec74783          	lbu	a5,492(a4)
200012b6:	0ff7f793          	zext.b	a5,a5
200012ba:	200026b7          	lui	a3,0x20002
200012be:	5ef6a023          	sw	a5,1504(a3) # 200025e0 <rx_gain>
200012c2:	00070023          	sb	zero,0(a4)
200012c6:	420007b7          	lui	a5,0x42000
200012ca:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
200012ce:	200027b7          	lui	a5,0x20002
200012d2:	5d47c783          	lbu	a5,1492(a5) # 200025d4 <rf_2g4_wait_ack>
200012d6:	4705                	li	a4,1
200012d8:	02e78263          	beq	a5,a4,200012fc <RF_2G4_RADIO_Handler+0x152>
200012dc:	4709                	li	a4,2
200012de:	06e78763          	beq	a5,a4,2000134c <RF_2G4_RADIO_Handler+0x1a2>
200012e2:	470d                	li	a4,3
200012e4:	08e78263          	beq	a5,a4,20001368 <RF_2G4_RADIO_Handler+0x1be>
200012e8:	200027b7          	lui	a5,0x20002
200012ec:	5127c783          	lbu	a5,1298(a5) # 20002512 <rf_2g4_mgr+0x12>
200012f0:	c3d5                	beqz	a5,20001394 <RF_2G4_RADIO_Handler+0x1ea>
200012f2:	0a048963          	beqz	s1,200013a4 <RF_2G4_RADIO_Handler+0x1fa>
200012f6:	0a041763          	bnez	s0,200013a4 <RF_2G4_RADIO_Handler+0x1fa>
200012fa:	a871                	j	20001396 <RF_2G4_RADIO_Handler+0x1ec>
200012fc:	d89d                	beqz	s1,20001232 <RF_2G4_RADIO_Handler+0x88>
200012fe:	200027b7          	lui	a5,0x20002
20001302:	5c078a23          	sb	zero,1492(a5) # 200025d4 <rf_2g4_wait_ack>
20001306:	200027b7          	lui	a5,0x20002
2000130a:	50078793          	addi	a5,a5,1280 # 20002500 <rf_2g4_mgr>
2000130e:	4705                	li	a4,1
20001310:	02e78823          	sb	a4,48(a5)
20001314:	200027b7          	lui	a5,0x20002
20001318:	50078793          	addi	a5,a5,1280 # 20002500 <rf_2g4_mgr>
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
20001350:	5127c783          	lbu	a5,1298(a5) # 20002512 <rf_2g4_mgr+0x12>
20001354:	c395                	beqz	a5,20001378 <RF_2G4_RADIO_Handler+0x1ce>
20001356:	00048463          	beqz	s1,2000135e <RF_2G4_RADIO_Handler+0x1b4>
2000135a:	02040063          	beqz	s0,2000137a <RF_2G4_RADIO_Handler+0x1d0>
2000135e:	200027b7          	lui	a5,0x20002
20001362:	5c078a23          	sb	zero,1492(a5) # 200025d4 <rf_2g4_wait_ack>
20001366:	b77d                	j	20001314 <RF_2G4_RADIO_Handler+0x16a>
20001368:	200027b7          	lui	a5,0x20002
2000136c:	5c078a23          	sb	zero,1492(a5) # 200025d4 <rf_2g4_wait_ack>
20001370:	b755                	j	20001314 <RF_2G4_RADIO_Handler+0x16a>
20001372:	0b5000ef          	jal	20001c26 <omw_svc_24g_tx_end>
20001376:	b7f1                	j	20001342 <RF_2G4_RADIO_Handler+0x198>
20001378:	d0fd                	beqz	s1,2000135e <RF_2G4_RADIO_Handler+0x1b4>
2000137a:	200027b7          	lui	a5,0x20002
2000137e:	470d                	li	a4,3
20001380:	5ce78a23          	sb	a4,1492(a5) # 200025d4 <rf_2g4_wait_ack>
20001384:	200027b7          	lui	a5,0x20002
20001388:	50078793          	addi	a5,a5,1280 # 20002500 <rf_2g4_mgr>
2000138c:	4705                	li	a4,1
2000138e:	02e78823          	sb	a4,48(a5)
20001392:	b779                	j	20001320 <RF_2G4_RADIO_Handler+0x176>
20001394:	c881                	beqz	s1,200013a4 <RF_2G4_RADIO_Handler+0x1fa>
20001396:	200027b7          	lui	a5,0x20002
2000139a:	50078793          	addi	a5,a5,1280 # 20002500 <rf_2g4_mgr>
2000139e:	4705                	li	a4,1
200013a0:	02e78823          	sb	a4,48(a5)
200013a4:	200027b7          	lui	a5,0x20002
200013a8:	5d47c783          	lbu	a5,1492(a5) # 200025d4 <rf_2g4_wait_ack>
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
200013c0:	50070713          	addi	a4,a4,1280 # 20002500 <rf_2g4_mgr>
200013c4:	028707a3          	sb	s0,47(a4)
200013c8:	20000737          	lui	a4,0x20000
200013cc:	22870423          	sb	s0,552(a4) # 20000228 <is_rx>
200013d0:	20002737          	lui	a4,0x20002
200013d4:	4e070ca3          	sb	zero,1273(a4) # 200024f9 <is_sync>
200013d8:	20002737          	lui	a4,0x20002
200013dc:	4f874703          	lbu	a4,1272(a4) # 200024f8 <autolen_pkt_desc_offset>
200013e0:	0709                	addi	a4,a4,2
200013e2:	0ff77713          	zext.b	a4,a4
200013e6:	00371593          	slli	a1,a4,0x3
200013ea:	20002737          	lui	a4,0x20002
200013ee:	54c70713          	addi	a4,a4,1356 # 2000254c <rf_2g4_rx_pkt_desc>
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
20001428:	5cf72c23          	sw	a5,1496(a4) # 200025d8 <rf_stop_desc>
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
20001452:	50070713          	addi	a4,a4,1280 # 20002500 <rf_2g4_mgr>
20001456:	029707a3          	sb	s1,47(a4)
2000145a:	20000737          	lui	a4,0x20000
2000145e:	22070423          	sb	zero,552(a4) # 20000228 <is_rx>
20001462:	20002737          	lui	a4,0x20002
20001466:	4f874703          	lbu	a4,1272(a4) # 200024f8 <autolen_pkt_desc_offset>
2000146a:	0709                	addi	a4,a4,2
2000146c:	0ff77713          	zext.b	a4,a4
20001470:	200026b7          	lui	a3,0x20002
20001474:	58b69823          	sh	a1,1424(a3) # 20002590 <rf_2g4_trans_len>
20001478:	00371693          	slli	a3,a4,0x3
2000147c:	20002737          	lui	a4,0x20002
20001480:	59470713          	addi	a4,a4,1428 # 20002594 <rf_2g4_tx_pkt_desc>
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
200014b0:	5cf72c23          	sw	a5,1496(a4) # 200025d8 <rf_stop_desc>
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
200014ea:	5d87a503          	lw	a0,1496(a5) # 200025d8 <rf_stop_desc>
200014ee:	cd19                	beqz	a0,2000150c <omw_svc_2g4_set_idle+0x2e>
200014f0:	1151                	addi	sp,sp,-12
200014f2:	c406                	sw	ra,8(sp)
200014f4:	2625                	jal	2000181c <start_await_dma>
200014f6:	200027b7          	lui	a5,0x20002
200014fa:	50078793          	addi	a5,a5,1280 # 20002500 <rf_2g4_mgr>
200014fe:	020787a3          	sb	zero,47(a5)
20001502:	02078823          	sb	zero,48(a5)
20001506:	40a2                	lw	ra,8(sp)
20001508:	0131                	addi	sp,sp,12
2000150a:	8082                	ret
2000150c:	200027b7          	lui	a5,0x20002
20001510:	50078793          	addi	a5,a5,1280 # 20002500 <rf_2g4_mgr>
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
20001562:	55578793          	addi	a5,a5,1365 # 15555 <driver_timer.c.911e16a0+0x502>
20001566:	02f585b3          	mul	a1,a1,a5
2000156a:	3e800793          	li	a5,1000
2000156e:	02f5c7b3          	div	a5,a1,a5
20001572:	c03e                	sw	a5,0(sp)
20001574:	200007b7          	lui	a5,0x20000
20001578:	4bc78793          	addi	a5,a5,1212 # 200004bc <rf_common_desc_rx_setfreq>
2000157c:	04f48463          	beq	s1,a5,200015c4 <RADIO_DescInit_Freq+0xa6>
20001580:	200027b7          	lui	a5,0x20002
20001584:	5027c783          	lbu	a5,1282(a5) # 20002502 <rf_2g4_mgr+0x2>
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
200015c8:	5027c703          	lbu	a4,1282(a5) # 20002502 <rf_2g4_mgr+0x2>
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
200015f6:	5027c703          	lbu	a4,1282(a5) # 20002502 <rf_2g4_mgr+0x2>
200015fa:	4785                	li	a5,1
200015fc:	02f70963          	beq	a4,a5,2000162e <RADIO_DescInit_Freq+0x110>
20001600:	800006b7          	lui	a3,0x80000
20001604:	67d5                	lui	a5,0x15
20001606:	55578713          	addi	a4,a5,1365 # 15555 <driver_timer.c.911e16a0+0x502>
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
20001636:	aab70713          	addi	a4,a4,-1365 # 2aaab <hal_clock.c.a748d34d+0xee73>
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
2000164e:	63d7c783          	lbu	a5,1597(a5) # 2000263d <is_high_perf>
20001652:	0ff7f793          	zext.b	a5,a5
20001656:	c7c5                	beqz	a5,200016fe <omw_rf_set_high_perf_apply+0xb4>
20001658:	200027b7          	lui	a5,0x20002
2000165c:	63c7c783          	lbu	a5,1596(a5) # 2000263c <is_add_rf_aon_adda_vc>
20001660:	ef99                	bnez	a5,2000167e <omw_rf_set_high_perf_apply+0x34>
20001662:	200027b7          	lui	a5,0x20002
20001666:	64078793          	addi	a5,a5,1600 # 20002640 <g_rf_cfg>
2000166a:	0057c703          	lbu	a4,5(a5)
2000166e:	0709                	addi	a4,a4,2
20001670:	00e782a3          	sb	a4,5(a5)
20001674:	200027b7          	lui	a5,0x20002
20001678:	4705                	li	a4,1
2000167a:	62e78e23          	sb	a4,1596(a5) # 2000263c <is_add_rf_aon_adda_vc>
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
2000184c:	6187a783          	lw	a5,1560(a5) # 20002618 <aon_tick.0>
20001850:	cb99                	beqz	a5,20001866 <calc_hp_offset_at_curr_temp+0x1e>
20001852:	40000737          	lui	a4,0x40000
20001856:	0b072703          	lw	a4,176(a4) # 400000b0 <__StackTop+0x1fffc0b0>
2000185a:	8f1d                	sub	a4,a4,a5
2000185c:	000287b7          	lui	a5,0x28
20001860:	17ed                	addi	a5,a5,-5 # 27ffb <hal_clock.c.a748d34d+0xc3c3>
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
200018c0:	64874703          	lbu	a4,1608(a4) # 20002648 <g_rf_cfg+0x8>
200018c4:	8f99                	sub	a5,a5,a4
200018c6:	0791                	addi	a5,a5,4 # 40080004 <__StackTop+0x2007c004>
200018c8:	4037d713          	srai	a4,a5,0x3
200018cc:	200027b7          	lui	a5,0x20002
200018d0:	4dc7a783          	lw	a5,1244(a5) # 200024dc <g_otp_cfg+0x2c>
200018d4:	83bd                	srli	a5,a5,0xf
200018d6:	8bfd                	andi	a5,a5,31
200018d8:	02e787b3          	mul	a5,a5,a4
200018dc:	0795                	addi	a5,a5,5
200018de:	4729                	li	a4,10
200018e0:	02e7c7b3          	div	a5,a5,a4
200018e4:	20002737          	lui	a4,0x20002
200018e8:	62f72c23          	sw	a5,1592(a4) # 20002638 <g_hp_offset>
200018ec:	400006b7          	lui	a3,0x40000
200018f0:	0b06a703          	lw	a4,176(a3) # 400000b0 <__StackTop+0x1fffc0b0>
200018f4:	200027b7          	lui	a5,0x20002
200018f8:	60e7ac23          	sw	a4,1560(a5) # 20002618 <aon_tick.0>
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
2000197a:	62c58593          	addi	a1,a1,1580 # 2000262c <g_hp>
2000197e:	95be                	add	a1,a1,a5
20001980:	959a                	add	a1,a1,t1
20001982:	0005c703          	lbu	a4,0(a1)
20001986:	200027b7          	lui	a5,0x20002
2000198a:	6387a683          	lw	a3,1592(a5) # 20002638 <g_hp_offset>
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
20001a70:	62c58593          	addi	a1,a1,1580 # 2000262c <g_hp>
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
20001a90:	62c58593          	addi	a1,a1,1580 # 2000262c <g_hp>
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
20001aba:	6287c783          	lbu	a5,1576(a5) # 20002628 <cur_bw>
20001abe:	00a78663          	beq	a5,a0,20001aca <RF_OnChip_DCOC_Cal_Bw_Cfg+0x14>
20001ac2:	200027b7          	lui	a5,0x20002
20001ac6:	62a78423          	sb	a0,1576(a5) # 20002628 <cur_bw>
20001aca:	8082                	ret

20001acc <RF_OnChip_DCOC_Cal_Cfg>:
20001acc:	200027b7          	lui	a5,0x20002
20001ad0:	577d                	li	a4,-1
20001ad2:	62e78423          	sb	a4,1576(a5) # 20002628 <cur_bw>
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
20001bb0:	64070713          	addi	a4,a4,1600 # 20002640 <g_rf_cfg>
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
20001c2a:	68078ca3          	sb	zero,1689(a5) # 20002699 <tx_restart_flag>
20001c2e:	200027b7          	lui	a5,0x20002
20001c32:	4705                	li	a4,1
20001c34:	66e780a3          	sb	a4,1633(a5) # 20002661 <current_tx_rx_switch_flag>
20001c38:	8082                	ret

20001c3a <omw_svc_24g_rx_end>:
20001c3a:	200027b7          	lui	a5,0x20002
20001c3e:	50078793          	addi	a5,a5,1280 # 20002500 <rf_2g4_mgr>
20001c42:	02078fa3          	sb	zero,63(a5)
20001c46:	200027b7          	lui	a5,0x20002
20001c4a:	68078c23          	sb	zero,1688(a5) # 20002698 <rx_restart_flag>
20001c4e:	e151                	bnez	a0,20001cd2 <omw_svc_24g_rx_end+0x98>
20001c50:	200027b7          	lui	a5,0x20002
20001c54:	6647a783          	lw	a5,1636(a5) # 20002664 <ptr_rx_data>
20001c58:	cfad                	beqz	a5,20001cd2 <omw_svc_24g_rx_end+0x98>
20001c5a:	1151                	addi	sp,sp,-12
20001c5c:	c406                	sw	ra,8(sp)
20001c5e:	c222                	sw	s0,4(sp)
20001c60:	200027b7          	lui	a5,0x20002
20001c64:	69a7c783          	lbu	a5,1690(a5) # 2000269a <tx_rx_cfg_mode>
20001c68:	0ff7f793          	zext.b	a5,a5
20001c6c:	e7b1                	bnez	a5,20001cb8 <omw_svc_24g_rx_end+0x7e>
20001c6e:	200027b7          	lui	a5,0x20002
20001c72:	66478793          	addi	a5,a5,1636 # 20002664 <ptr_rx_data>
20001c76:	4398                	lw	a4,0(a5)
20001c78:	20002437          	lui	s0,0x20002
20001c7c:	50040413          	addi	s0,s0,1280 # 20002500 <rf_2g4_mgr>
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
20001cbc:	6647a503          	lw	a0,1636(a5) # 20002664 <ptr_rx_data>
20001cc0:	200007b7          	lui	a5,0x20000
20001cc4:	6387d583          	lhu	a1,1592(a5) # 20000638 <rf_2g4_rx_data_length>
20001cc8:	0ff5f593          	zext.b	a1,a1
20001ccc:	a0aff0ef          	jal	20000ed6 <rf_2g4_rx_handler>
20001cd0:	b7c5                	j	20001cb0 <omw_svc_24g_rx_end+0x76>
20001cd2:	8082                	ret
