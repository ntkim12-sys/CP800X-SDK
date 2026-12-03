
.//Obj/10N20_V141.elf:     file format elf32-littleriscv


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
10000048:	0e3030ef          	jal	1000392a <sys_entry>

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
100000b4:	200017b7          	lui	a5,0x20001
100000b8:	7ec78793          	addi	a5,a5,2028 # 200017ec <state>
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
100000c4:	200017b7          	lui	a5,0x20001
100000c8:	7ec78793          	addi	a5,a5,2028 # 200017ec <state>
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
100000fc:	200017b7          	lui	a5,0x20001
10000100:	7ec78793          	addi	a5,a5,2028 # 200017ec <state>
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

10000114 <grp_ext_add>:

/* ═══════════════════════════════════ 도우미 ═══════════════════════════════════ */
/* 그룹 확장 위치 키 : 00 01 04 05 → +4, 08 09 0C 0D → +8, 0A 0B 0E 0F → +12, 그 외 0 */
static uint8_t grp_ext_add(uint8_t key)
{
    uint8_t row = key >> 3, odd = (key >> 1) & 1U;
10000114:	00355713          	srli	a4,a0,0x3
10000118:	8105                	srli	a0,a0,0x1
1000011a:	00157793          	andi	a5,a0,1
    if (row == 0 && !odd) return 4;
1000011e:	e709                	bnez	a4,10000128 <grp_ext_add+0x14>
10000120:	078a                	slli	a5,a5,0x2
10000122:	0047c513          	xori	a0,a5,4
10000126:	8082                	ret
    if (row == 1) return odd ? 12 : 8;
10000128:	4685                	li	a3,1
    return 0;
1000012a:	4501                	li	a0,0
    if (row == 1) return odd ? 12 : 8;
1000012c:	00d71663          	bne	a4,a3,10000138 <grp_ext_add+0x24>
10000130:	17fd                	addi	a5,a5,-1
10000132:	ffc7f513          	andi	a0,a5,-4
10000136:	0531                	addi	a0,a0,12
}
10000138:	8082                	ret

1000013a <grp_ext_match>:

static uint8_t is_brightness_key(uint8_t key) { return (key & 0x1AU) == 0x02U; }            /* 02 03 06 07 */

/* 선택 창이 열려 있고, 이 키가 방금 지정한 그룹과 같은 위치인가 */
static uint8_t grp_ext_match(uint8_t key)
{
1000013a:	1151                	addi	sp,sp,-12
1000013c:	c026                	sw	s1,0(sp)
    return grp_win && grp_ext_add(key) && cfg.group == key_index(key) + 1U;
1000013e:	200014b7          	lui	s1,0x20001
{
10000142:	c406                	sw	ra,8(sp)
10000144:	c222                	sw	s0,4(sp)
    return grp_win && grp_ext_add(key) && cfg.group == key_index(key) + 1U;
10000146:	7ec48493          	addi	s1,s1,2028 # 200017ec <state>
1000014a:	0304c783          	lbu	a5,48(s1)
1000014e:	c795                	beqz	a5,1000017a <grp_ext_match+0x40>
10000150:	842a                	mv	s0,a0
10000152:	37c9                	jal	10000114 <grp_ext_add>
10000154:	4781                	li	a5,0
10000156:	cd01                	beqz	a0,1000016e <grp_ext_match+0x34>
static uint8_t key_index(uint8_t key) { return (uint8_t)((key & 1U) | ((key >> 1) & 2U)); } /* x0 x1 x4 x5 → 0..3 */
10000158:	00145713          	srli	a4,s0,0x1
    return grp_win && grp_ext_add(key) && cfg.group == key_index(key) + 1U;
1000015c:	0224c783          	lbu	a5,34(s1)
static uint8_t key_index(uint8_t key) { return (uint8_t)((key & 1U) | ((key >> 1) & 2U)); } /* x0 x1 x4 x5 → 0..3 */
10000160:	8b09                	andi	a4,a4,2
10000162:	8805                	andi	s0,s0,1
10000164:	8f41                	or	a4,a4,s0
    return grp_win && grp_ext_add(key) && cfg.group == key_index(key) + 1U;
10000166:	0705                	addi	a4,a4,1
10000168:	8f99                	sub	a5,a5,a4
1000016a:	0017b793          	seqz	a5,a5
}
1000016e:	40a2                	lw	ra,8(sp)
10000170:	4412                	lw	s0,4(sp)
10000172:	4482                	lw	s1,0(sp)
10000174:	853e                	mv	a0,a5
10000176:	0131                	addi	sp,sp,12
10000178:	8082                	ret
    return grp_win && grp_ext_add(key) && cfg.group == key_index(key) + 1U;
1000017a:	4781                	li	a5,0
1000017c:	bfcd                	j	1000016e <grp_ext_match+0x34>

1000017e <is_own_echo>:

/* ═══════════════════════════════ 그룹에서 온 명령 ═══════════════════════════════ */
/* 같은 리모컨을 나도 직접 받았는가 */
static uint8_t is_own_echo(uint8_t key, uint8_t press)
{
    if (pr.active && !pr.sent && pr.key == key) return 1;
1000017e:	20001737          	lui	a4,0x20001
10000182:	7ec70713          	addi	a4,a4,2028 # 200017ec <state>
10000186:	03474783          	lbu	a5,52(a4)
{
1000018a:	86aa                	mv	a3,a0
    if (pr.active && !pr.sent && pr.key == key) return 1;
1000018c:	cb89                	beqz	a5,1000019e <is_own_echo+0x20>
1000018e:	03574783          	lbu	a5,53(a4)
10000192:	e791                	bnez	a5,1000019e <is_own_echo+0x20>
10000194:	03a74783          	lbu	a5,58(a4)
10000198:	4505                	li	a0,1
1000019a:	02d78163          	beq	a5,a3,100001bc <is_own_echo+0x3e>
    return echo_valid && echo_key == key && echo_press == press;
1000019e:	04474603          	lbu	a2,68(a4)
100001a2:	4781                	li	a5,0
100001a4:	ca11                	beqz	a2,100001b8 <is_own_echo+0x3a>
100001a6:	04574603          	lbu	a2,69(a4)
100001aa:	00d61763          	bne	a2,a3,100001b8 <is_own_echo+0x3a>
100001ae:	04674503          	lbu	a0,70(a4)
100001b2:	8d0d                	sub	a0,a0,a1
100001b4:	00153793          	seqz	a5,a0
100001b8:	0ff7f513          	zext.b	a0,a5
}
100001bc:	8082                	ret

100001be <hist_pop>:

#define TYPE_BIT(t)     ((uint8_t)(1u << ((t) & 0x07)))

static void hist_pop(void)
{
    if (!hist_cnt) return;
100001be:	200017b7          	lui	a5,0x20001
100001c2:	7ec78793          	addi	a5,a5,2028 # 200017ec <state>
100001c6:	0477c603          	lbu	a2,71(a5)
100001ca:	ce05                	beqz	a2,10000202 <hist_pop+0x44>
    id_map[hist[hist_head].id] &= (uint8_t)~hist[hist_head].bit;
100001cc:	0487c703          	lbu	a4,72(a5)
    hist_head = (uint8_t)((hist_head + 1U) % HISTORY_NUM);
    hist_cnt--;
100001d0:	167d                	addi	a2,a2,-1
100001d2:	04c783a3          	sb	a2,71(a5)
    id_map[hist[hist_head].id] &= (uint8_t)~hist[hist_head].bit;
100001d6:	00371693          	slli	a3,a4,0x3
100001da:	96be                	add	a3,a3,a5
100001dc:	0506c583          	lbu	a1,80(a3)
100001e0:	0516c683          	lbu	a3,81(a3)
    hist_head = (uint8_t)((hist_head + 1U) % HISTORY_NUM);
100001e4:	0705                	addi	a4,a4,1
    id_map[hist[hist_head].id] &= (uint8_t)~hist[hist_head].bit;
100001e6:	95be                	add	a1,a1,a5
100001e8:	1cc5c503          	lbu	a0,460(a1)
100001ec:	fff6c693          	not	a3,a3
100001f0:	8ee9                	and	a3,a3,a0
100001f2:	1cd58623          	sb	a3,460(a1)
    hist_head = (uint8_t)((hist_head + 1U) % HISTORY_NUM);
100001f6:	03000693          	li	a3,48
100001fa:	02d77733          	remu	a4,a4,a3
100001fe:	04e78423          	sb	a4,72(a5)
}
10000202:	8082                	ret

10000204 <hist_add>:

static void hist_add(uint8_t type, uint8_t id)
{
10000204:	1141                	addi	sp,sp,-16
10000206:	c422                	sw	s0,8(sp)
    uint8_t i;
    if (hist_cnt >= HISTORY_NUM) hist_pop();
10000208:	20001437          	lui	s0,0x20001
{
1000020c:	c226                	sw	s1,4(sp)
1000020e:	c606                	sw	ra,12(sp)
    if (hist_cnt >= HISTORY_NUM) hist_pop();
10000210:	7ec40413          	addi	s0,s0,2028 # 200017ec <state>
10000214:	04744703          	lbu	a4,71(s0)
10000218:	02f00793          	li	a5,47
{
1000021c:	84ae                	mv	s1,a1
    if (hist_cnt >= HISTORY_NUM) hist_pop();
1000021e:	00e7f563          	bgeu	a5,a4,10000228 <hist_add+0x24>
10000222:	c02a                	sw	a0,0(sp)
10000224:	3f69                	jal	100001be <hist_pop>
10000226:	4502                	lw	a0,0(sp)
    i = (uint8_t)((hist_head + hist_cnt) % HISTORY_NUM);
10000228:	04744703          	lbu	a4,71(s0)
1000022c:	04844783          	lbu	a5,72(s0)
10000230:	03000693          	li	a3,48
10000234:	97ba                	add	a5,a5,a4
10000236:	02d7e7b3          	rem	a5,a5,a3
    hist[i].t = NOW();
1000023a:	4414                	lw	a3,8(s0)
    hist[i].id = id;
    hist[i].bit = TYPE_BIT(type);
    hist_cnt++;
1000023c:	0705                	addi	a4,a4,1
1000023e:	04e403a3          	sb	a4,71(s0)
    hist[i].t = NOW();
10000242:	078e                	slli	a5,a5,0x3
10000244:	97a2                	add	a5,a5,s0
10000246:	c7f4                	sw	a3,76(a5)
    hist[i].bit = TYPE_BIT(type);
10000248:	00757693          	andi	a3,a0,7
1000024c:	4505                	li	a0,1
1000024e:	00d51533          	sll	a0,a0,a3
    id_map[id] |= TYPE_BIT(type);
10000252:	9426                	add	s0,s0,s1
    hist[i].bit = TYPE_BIT(type);
10000254:	0ff57513          	zext.b	a0,a0
10000258:	04a788a3          	sb	a0,81(a5)
    hist[i].id = id;
1000025c:	04978823          	sb	s1,80(a5)
    id_map[id] |= TYPE_BIT(type);
10000260:	1cc44783          	lbu	a5,460(s0)
10000264:	8d5d                	or	a0,a0,a5
10000266:	1ca40623          	sb	a0,460(s0)
}
1000026a:	40b2                	lw	ra,12(sp)
1000026c:	4422                	lw	s0,8(sp)
1000026e:	4492                	lw	s1,4(sp)
10000270:	0141                	addi	sp,sp,16
10000272:	8082                	ret

10000274 <new_id>:

static uint8_t hist_has(uint8_t type, uint8_t id) { return (id_map[id] & TYPE_BIT(type)) != 0; }

static uint8_t new_id(uint8_t type)
{
10000274:	1161                	addi	sp,sp,-8
    uint8_t id = 0;
    for (uint32_t i = 1; i < 255; i++)
        if (id_map[i] == 0) { id = (uint8_t)i; break; }
10000276:	200027b7          	lui	a5,0x20002
{
1000027a:	c206                	sw	ra,4(sp)
1000027c:	c022                	sw	s0,0(sp)
    for (uint32_t i = 1; i < 255; i++)
1000027e:	4585                	li	a1,1
        if (id_map[i] == 0) { id = (uint8_t)i; break; }
10000280:	9b878793          	addi	a5,a5,-1608 # 200019b8 <id_map>
    for (uint32_t i = 1; i < 255; i++)
10000284:	0ff00713          	li	a4,255
        if (id_map[i] == 0) { id = (uint8_t)i; break; }
10000288:	00b786b3          	add	a3,a5,a1
1000028c:	0006c683          	lbu	a3,0(a3)
10000290:	ea91                	bnez	a3,100002a4 <new_id+0x30>
10000292:	0ff5f413          	zext.b	s0,a1
    hist_add(type, id);
10000296:	85a2                	mv	a1,s0
10000298:	37b5                	jal	10000204 <hist_add>
    return id;
}
1000029a:	4092                	lw	ra,4(sp)
1000029c:	8522                	mv	a0,s0
1000029e:	4402                	lw	s0,0(sp)
100002a0:	0121                	addi	sp,sp,8
100002a2:	8082                	ret
    for (uint32_t i = 1; i < 255; i++)
100002a4:	0585                	addi	a1,a1,1
100002a6:	fee591e3          	bne	a1,a4,10000288 <new_id+0x14>
    uint8_t id = 0;
100002aa:	4401                	li	s0,0
100002ac:	b7ed                	j	10000296 <new_id+0x22>

100002ae <resend_start>:

static uint8_t resend_gap(uint32_t spread) { return (uint8_t)(NOW() % spread + 10U); }

static void resend_start(resend_t *r, uint32_t spread)
{
    r->active = 1;
100002ae:	4785                	li	a5,1
100002b0:	00f51023          	sh	a5,0(a0)
uint32_t _u32_tick = 0;

/******************************************************************************************/
uint32_t hal_clock_get_system_tick(void)
{
    return _u32_tick;
100002b4:	200017b7          	lui	a5,0x20001
100002b8:	7ec78793          	addi	a5,a5,2028 # 200017ec <state>
100002bc:	479c                	lw	a5,8(a5)
    r->count = 0;
    r->t0 = NOW();
100002be:	c15c                	sw	a5,4(a0)
static uint8_t resend_gap(uint32_t spread) { return (uint8_t)(NOW() % spread + 10U); }
100002c0:	02b7f7b3          	remu	a5,a5,a1
100002c4:	07a9                	addi	a5,a5,10
    r->gap_ms = resend_gap(spread);
100002c6:	00f501a3          	sb	a5,3(a0)
}
100002ca:	8082                	ret

100002cc <group_my_id>:
}

uint8_t group_my_id(void)
{
    const uint8_t *m = MAC_ADDR;
    uint8_t id = (uint8_t)(m[0] ^ m[1] ^ m[2] ^ m[3]);
100002cc:	1003f737          	lui	a4,0x1003f
100002d0:	00174683          	lbu	a3,1(a4) # 1003f001 <__etext+0x396fd>
100002d4:	00074783          	lbu	a5,0(a4)
    return id ? id : 1U;
100002d8:	4505                	li	a0,1
    uint8_t id = (uint8_t)(m[0] ^ m[1] ^ m[2] ^ m[3]);
100002da:	8fb5                	xor	a5,a5,a3
100002dc:	00274683          	lbu	a3,2(a4)
100002e0:	00374703          	lbu	a4,3(a4)
100002e4:	8fb5                	xor	a5,a5,a3
    return id ? id : 1U;
100002e6:	00e78463          	beq	a5,a4,100002ee <group_my_id+0x22>
    uint8_t id = (uint8_t)(m[0] ^ m[1] ^ m[2] ^ m[3]);
100002ea:	00e7c533          	xor	a0,a5,a4
}
100002ee:	8082                	ret

100002f0 <code_of>:

#define COUNT(a)    (sizeof(a) / sizeof((a)[0]))

static uint32_t code_of(const code_t *t, uint32_t n, uint32_t value)
{
    for (uint32_t i = 0; i < n; i++)
100002f0:	058e                	slli	a1,a1,0x3
100002f2:	95aa                	add	a1,a1,a0
        if (t[i].value == value) return t[i].code;
100002f4:	415c                	lw	a5,4(a0)
100002f6:	00c79563          	bne	a5,a2,10000300 <code_of+0x10>
100002fa:	00054503          	lbu	a0,0(a0)
100002fe:	8082                	ret
    for (uint32_t i = 0; i < n; i++)
10000300:	0521                	addi	a0,a0,8
10000302:	feb519e3          	bne	a0,a1,100002f4 <code_of+0x4>
    return 0;
10000306:	4501                	li	a0,0
}
10000308:	8082                	ret

1000030a <value_of>:

static uint32_t value_of(const code_t *t, uint32_t n, uint32_t code, uint32_t keep)
{
1000030a:	87aa                	mv	a5,a0
1000030c:	058e                	slli	a1,a1,0x3
1000030e:	8536                	mv	a0,a3
10000310:	95be                	add	a1,a1,a5
    for (uint32_t i = 0; i < n; i++)
        if (t[i].code == code) return t[i].value;
10000312:	0007c703          	lbu	a4,0(a5)
10000316:	00c71463          	bne	a4,a2,1000031e <value_of+0x14>
1000031a:	43c8                	lw	a0,4(a5)
1000031c:	8082                	ret
    for (uint32_t i = 0; i < n; i++)
1000031e:	07a1                	addi	a5,a5,8
10000320:	feb799e3          	bne	a5,a1,10000312 <value_of+0x8>
    return keep;
}
10000324:	8082                	ret

10000326 <group_sync_start>:
    settings_save();                                /* 바뀐 것이 있을 때 한 번만 */
}

void group_sync_start(void)
{
    sync_tx.active = 1;
10000326:	200017b7          	lui	a5,0x20001
1000032a:	7ec78793          	addi	a5,a5,2028 # 200017ec <state>
1000032e:	4705                	li	a4,1
10000330:	2ce79623          	sh	a4,716(a5)
10000334:	4798                	lw	a4,8(a5)
    sync_tx.count = 0;
    sync_tx.t0 = sync_tx.fast_t0 = NOW();
10000336:	2ce7aa23          	sw	a4,724(a5)
1000033a:	2ce7a823          	sw	a4,720(a5)
}
1000033e:	8082                	ret

10000340 <filt_mark>:
    lamp_on_by_motion();
}

static void filt_mark(void)
{
    filt_hit = 1;
10000340:	200017b7          	lui	a5,0x20001
10000344:	7ec78793          	addi	a5,a5,2028 # 200017ec <state>
    filt_hit_t = NOW();
10000348:	4794                	lw	a3,8(a5)
    filt_hit = 1;
1000034a:	4705                	li	a4,1
1000034c:	2ce78c23          	sb	a4,728(a5)
    filt_hit_t = NOW();
10000350:	2cd7ae23          	sw	a3,732(a5)
    filt_ever = 1;
10000354:	2ee78023          	sb	a4,736(a5)
}
10000358:	8082                	ret

1000035a <biquad>:
static uint32_t noise_floor = NF_INIT;
static uint32_t stab_cnt, stab_ref, stab_tol, stab_sum;
static uint32_t floor_hold = 4;

static int32_t biquad(const int32_t *c, bq_state_t *s, int32_t x)
{
1000035a:	1161                	addi	sp,sp,-8
1000035c:	c222                	sw	s0,4(sp)
1000035e:	c026                	sw	s1,0(sp)
10000360:	86aa                	mv	a3,a0
    for (uint32_t i = 0; i < NSTAGE; i++, c += 5, s++) {
10000362:	03c50293          	addi	t0,a0,60
        int64_t acc = (int64_t)(int32_t)(c[0] * x)
                    + (int32_t)(c[1] * s->x1) + (int32_t)(c[2] * s->x2)
                    + (int32_t)(c[3] * s->y1) + (int32_t)(c[4] * s->y2);
        acc >>= 14;
        if (acc > OUT_MAX) acc = OUT_MAX;
10000366:	63a1                	lui	t2,0x8
        int64_t acc = (int64_t)(int32_t)(c[0] * x)
10000368:	429c                	lw	a5,0(a3)
                    + (int32_t)(c[1] * s->x1) + (int32_t)(c[2] * s->x2)
1000036a:	42c8                	lw	a0,4(a3)
1000036c:	4180                	lw	s0,0(a1)
        int64_t acc = (int64_t)(int32_t)(c[0] * x)
1000036e:	02f607b3          	mul	a5,a2,a5
                    + (int32_t)(c[3] * s->y1) + (int32_t)(c[4] * s->y2);
10000372:	0085a303          	lw	t1,8(a1)
                    + (int32_t)(c[1] * s->x1) + (int32_t)(c[2] * s->x2)
10000376:	02a40533          	mul	a0,s0,a0
        int64_t acc = (int64_t)(int32_t)(c[0] * x)
1000037a:	41f7d493          	srai	s1,a5,0x1f
                    + (int32_t)(c[1] * s->x1) + (int32_t)(c[2] * s->x2)
1000037e:	41f55713          	srai	a4,a0,0x1f
10000382:	953e                	add	a0,a0,a5
10000384:	00f537b3          	sltu	a5,a0,a5
10000388:	94ba                	add	s1,s1,a4
1000038a:	00978733          	add	a4,a5,s1
1000038e:	469c                	lw	a5,8(a3)
10000390:	41c4                	lw	s1,4(a1)
10000392:	029787b3          	mul	a5,a5,s1
10000396:	41f7d493          	srai	s1,a5,0x1f
1000039a:	97aa                	add	a5,a5,a0
1000039c:	9726                	add	a4,a4,s1
1000039e:	00a7b533          	sltu	a0,a5,a0
100003a2:	953a                	add	a0,a0,a4
                    + (int32_t)(c[3] * s->y1) + (int32_t)(c[4] * s->y2);
100003a4:	46d8                	lw	a4,12(a3)
100003a6:	02e30733          	mul	a4,t1,a4
100003aa:	41f75493          	srai	s1,a4,0x1f
100003ae:	973e                	add	a4,a4,a5
100003b0:	00f737b3          	sltu	a5,a4,a5
100003b4:	9526                	add	a0,a0,s1
100003b6:	00a784b3          	add	s1,a5,a0
100003ba:	4a9c                	lw	a5,16(a3)
100003bc:	45c8                	lw	a0,12(a1)
        s->x2 = s->x1;
        s->x1 = x;
100003be:	c190                	sw	a2,0(a1)
        s->x2 = s->x1;
100003c0:	c1c0                	sw	s0,4(a1)
                    + (int32_t)(c[3] * s->y1) + (int32_t)(c[4] * s->y2);
100003c2:	02a787b3          	mul	a5,a5,a0
        s->y2 = s->y1;
100003c6:	0065a623          	sw	t1,12(a1)
                    + (int32_t)(c[3] * s->y1) + (int32_t)(c[4] * s->y2);
100003ca:	41f7d513          	srai	a0,a5,0x1f
        int64_t acc = (int64_t)(int32_t)(c[0] * x)
100003ce:	97ba                	add	a5,a5,a4
100003d0:	94aa                	add	s1,s1,a0
100003d2:	00e7b733          	sltu	a4,a5,a4
100003d6:	9726                	add	a4,a4,s1
        acc >>= 14;
100003d8:	01271613          	slli	a2,a4,0x12
100003dc:	00e7d513          	srli	a0,a5,0xe
100003e0:	8739                	srai	a4,a4,0xe
100003e2:	8d51                	or	a0,a0,a2
        if (acc > OUT_MAX) acc = OUT_MAX;
100003e4:	e711                	bnez	a4,100003f0 <biquad+0x96>
100003e6:	67a1                	lui	a5,0x8
100003e8:	00f56463          	bltu	a0,a5,100003f0 <biquad+0x96>
100003ec:	fff38513          	addi	a0,t2,-1 # 7fff <chase.c.74f3f0e6+0x36a>
        s->y1 = (int32_t)acc;
100003f0:	c588                	sw	a0,8(a1)
    for (uint32_t i = 0; i < NSTAGE; i++, c += 5, s++) {
100003f2:	06d1                	addi	a3,a3,20
        s->y1 = (int32_t)acc;
100003f4:	862a                	mv	a2,a0
    for (uint32_t i = 0; i < NSTAGE; i++, c += 5, s++) {
100003f6:	05c1                	addi	a1,a1,16
100003f8:	f65698e3          	bne	a3,t0,10000368 <biquad+0xe>
        x = (int32_t)acc;
    }
    return x;
}
100003fc:	4412                	lw	s0,4(sp)
100003fe:	4482                	lw	s1,0(sp)
10000400:	0121                	addi	sp,sp,8
10000402:	8082                	ret

10000404 <at10_threshold_reg>:
{
    static const uint32_t filt[6] = { SENS_L1, SENS_L2, SENS_L3, SENS_L4, SENS_L5, SENS_L6 };
    static const uint32_t x100[6] = USER_SENS_TABLE;
    uint32_t lv = 2, reg;
    for (uint32_t i = 0; i < 6U; i++)
        if (filt[i] == sens) { lv = i; break; }
10000404:	6751                	lui	a4,0x14
10000406:	88070713          	addi	a4,a4,-1920 # 13880 <driver_timer.c.dcd8aa74+0x13c7>
    for (uint32_t i = 0; i < 6U; i++)
1000040a:	4781                	li	a5,0
        if (filt[i] == sens) { lv = i; break; }
1000040c:	04e50163          	beq	a0,a4,1000044e <at10_threshold_reg+0x4a>
10000410:	673d                	lui	a4,0xf
10000412:	a6070713          	addi	a4,a4,-1440 # ea60 <driver_gpio.c.c9fe5133+0x484>
    for (uint32_t i = 0; i < 6U; i++)
10000416:	4785                	li	a5,1
        if (filt[i] == sens) { lv = i; break; }
10000418:	02e50b63          	beq	a0,a4,1000044e <at10_threshold_reg+0x4a>
1000041c:	6725                	lui	a4,0x9
1000041e:	8b870713          	addi	a4,a4,-1864 # 88b8 <dev_radar.c.ba7620c5+0xf9>
    for (uint32_t i = 0; i < 6U; i++)
10000422:	4789                	li	a5,2
        if (filt[i] == sens) { lv = i; break; }
10000424:	02e50563          	beq	a0,a4,1000044e <at10_threshold_reg+0x4a>
10000428:	671d                	lui	a4,0x7
1000042a:	53070713          	addi	a4,a4,1328 # 7530 <group.c.04573ab5+0x5fa>
    for (uint32_t i = 0; i < 6U; i++)
1000042e:	478d                	li	a5,3
        if (filt[i] == sens) { lv = i; break; }
10000430:	00e50f63          	beq	a0,a4,1000044e <at10_threshold_reg+0x4a>
10000434:	6719                	lui	a4,0x6
10000436:	1a870713          	addi	a4,a4,424 # 61a8 <lamp.c.70859a18+0x18c>
    for (uint32_t i = 0; i < 6U; i++)
1000043a:	4791                	li	a5,4
        if (filt[i] == sens) { lv = i; break; }
1000043c:	00e50963          	beq	a0,a4,1000044e <at10_threshold_reg+0x4a>
10000440:	6715                	lui	a4,0x5
10000442:	e2070713          	addi	a4,a4,-480 # 4e20 <__RAM_SIZE+0xe20>
    uint32_t lv = 2, reg;
10000446:	4789                	li	a5,2
        if (filt[i] == sens) { lv = i; break; }
10000448:	00e51363          	bne	a0,a4,1000044e <at10_threshold_reg+0x4a>
1000044c:	4795                	li	a5,5
    reg = (x100[lv] + 50U) / 100U;
1000044e:	10005737          	lui	a4,0x10005
10000452:	16470713          	addi	a4,a4,356 # 10005164 <x100.1>
10000456:	078a                	slli	a5,a5,0x2
10000458:	97ba                	add	a5,a5,a4
1000045a:	439c                	lw	a5,0(a5)
    if (reg < 1U) reg = 1U;
1000045c:	06300713          	li	a4,99
10000460:	4505                	li	a0,1
    reg = (x100[lv] + 50U) / 100U;
10000462:	03278793          	addi	a5,a5,50 # 8032 <chase.c.74f3f0e6+0x39d>
    if (reg < 1U) reg = 1U;
10000466:	00f77663          	bgeu	a4,a5,10000472 <at10_threshold_reg+0x6e>
    reg = (x100[lv] + 50U) / 100U;
1000046a:	06400513          	li	a0,100
1000046e:	02a7d533          	divu	a0,a5,a0
    return reg > 1023U ? 1023U : reg;
10000472:	3ff00793          	li	a5,1023
10000476:	00a7f363          	bgeu	a5,a0,1000047c <at10_threshold_reg+0x78>
1000047a:	853e                	mv	a0,a5
}
1000047c:	8082                	ret

1000047e <push>:
    buf[idx] = v;
1000047e:	200017b7          	lui	a5,0x20001
10000482:	7ec78793          	addi	a5,a5,2028 # 200017ec <state>
10000486:	2e17c703          	lbu	a4,737(a5)
1000048a:	00271693          	slli	a3,a4,0x2
    idx = (uint8_t)((idx + 1U) & 3U);
1000048e:	0705                	addi	a4,a4,1
    buf[idx] = v;
10000490:	96be                	add	a3,a3,a5
    idx = (uint8_t)((idx + 1U) & 3U);
10000492:	8b0d                	andi	a4,a4,3
10000494:	2ee780a3          	sb	a4,737(a5)
    buf[idx] = v;
10000498:	2ea6a223          	sw	a0,740(a3)
    return (buf[0] + buf[1] + buf[2] + buf[3]) >> 2;
1000049c:	28078793          	addi	a5,a5,640
100004a0:	57b8                	lw	a4,104(a5)
100004a2:	53e8                	lw	a0,100(a5)
100004a4:	953a                	add	a0,a0,a4
100004a6:	57f8                	lw	a4,108(a5)
100004a8:	5bbc                	lw	a5,112(a5)
100004aa:	953a                	add	a0,a0,a4
100004ac:	953e                	add	a0,a0,a5
}
100004ae:	8109                	srli	a0,a0,0x2
100004b0:	8082                	ret

100004b2 <clkcal_delayms>:
{
    unsigned int ts, td, tl;
    tl = d*32;  // Convert ms to RTC ticks (32us units)
    if(tl < 2) tl = 2;
    
    ts = SYS_CTRL->AON_RTC;
100004b2:	400007b7          	lui	a5,0x40000
100004b6:	0b07a703          	lw	a4,176(a5) # 400000b0 <__StackTop+0x1fffc0b0>
    tl = d*32;  // Convert ms to RTC ticks (32us units)
100004ba:	0516                	slli	a0,a0,0x5
    td = ts + tl;
100004bc:	953a                	add	a0,a0,a4
    
    while(1) 
    {
        tl = SYS_CTRL->AON_RTC;
100004be:	0b07a703          	lw	a4,176(a5)
        if(tl >= td) break;
100004c2:	fea76ee3          	bltu	a4,a0,100004be <clkcal_delayms+0xc>
    }
}
100004c6:	8082                	ret

100004c8 <gpadc_WaitWorkDone>:
//    log_printf("  INFO AONBG readback: %d\n", t);
}
#define CUR_TIME_TICK_US()       (REG_RD(0x42000104))
void gpadc_WaitWorkDone(void)
{
    volatile uint32_t cur_tick = CUR_TIME_TICK_US();
100004c8:	420007b7          	lui	a5,0x42000
100004cc:	10478793          	addi	a5,a5,260 # 42000104 <__StackTop+0x21ffc104>
100004d0:	4398                	lw	a4,0(a5)
{
100004d2:	1171                	addi	sp,sp,-4
}

FlagStatus gpadc_get_status(uint8_t ADC_FLAG)
{
  FlagStatus bitstatus = RESET;
  if ((uint8_t)(GPADC_DIG->GPADC_INT_CTRL & ADC_FLAG) != (uint8_t)RESET)
100004d4:	400406b7          	lui	a3,0x40040
    volatile uint32_t cur_tick = CUR_TIME_TICK_US();
100004d8:	c03a                	sw	a4,0(sp)
  if ((uint8_t)(GPADC_DIG->GPADC_INT_CTRL & ADC_FLAG) != (uint8_t)RESET)
100004da:	06068693          	addi	a3,a3,96 # 40040060 <__StackTop+0x2003c060>
    while(gpadc_get_status(GPADC_FLAG_SAMP) == 0 && CUR_TIME_TICK_US() - cur_tick < 2000);
100004de:	7cf00613          	li	a2,1999
  if ((uint8_t)(GPADC_DIG->GPADC_INT_CTRL & ADC_FLAG) != (uint8_t)RESET)
100004e2:	4698                	lw	a4,8(a3)
100004e4:	8b09                	andi	a4,a4,2
100004e6:	e711                	bnez	a4,100004f2 <gpadc_WaitWorkDone+0x2a>
    while(gpadc_get_status(GPADC_FLAG_SAMP) == 0 && CUR_TIME_TICK_US() - cur_tick < 2000);
100004e8:	4398                	lw	a4,0(a5)
100004ea:	4582                	lw	a1,0(sp)
100004ec:	8f0d                	sub	a4,a4,a1
100004ee:	fee67ae3          	bgeu	a2,a4,100004e2 <gpadc_WaitWorkDone+0x1a>
}
100004f2:	0111                	addi	sp,sp,4
100004f4:	8082                	ret

100004f6 <gpadc_InternalSearchBATVoltageOffset>:
}

static int16_t gpadc_InternalSearchBATVoltageOffset(uint16_t vbat)
{
    int16_t offset;
    if(vbat < 1900){
100004f6:	76b00793          	li	a5,1899
100004fa:	04a7f863          	bgeu	a5,a0,1000054a <gpadc_InternalSearchBATVoltageOffset+0x54>
        offset = gpadc_batvoltoffset[0];
    }
    else if(vbat > 3250){
100004fe:	6705                	lui	a4,0x1
10000500:	cb270713          	addi	a4,a4,-846 # cb2 <__STACK_SIZE+0x9b2>
        offset = gpadc_batvoltoffset[14];
10000504:	57f5                	li	a5,-3
    else if(vbat > 3250){
10000506:	02a76963          	bltu	a4,a0,10000538 <gpadc_InternalSearchBATVoltageOffset+0x42>
    }
    else{
        int i = (vbat-1900)/100;
1000050a:	06400793          	li	a5,100
1000050e:	02f547b3          	div	a5,a0,a5
        if((abs(gpadc_batvoltoffset[i+1] - gpadc_batvoltoffset[i])) < 5){
10000512:	10005737          	lui	a4,0x10005
10000516:	16470713          	addi	a4,a4,356 # 10005164 <x100.1>
1000051a:	4621                	li	a2,8
1000051c:	973e                	add	a4,a4,a5
1000051e:	00670783          	lb	a5,6(a4)
10000522:	00570703          	lb	a4,5(a4)
10000526:	40e786b3          	sub	a3,a5,a4
1000052a:	0691                	addi	a3,a3,4
1000052c:	00d66a63          	bltu	a2,a3,10000540 <gpadc_InternalSearchBATVoltageOffset+0x4a>
            offset = (gpadc_batvoltoffset[i] + gpadc_batvoltoffset[i+1]) / 2;
10000530:	97ba                	add	a5,a5,a4
10000532:	4709                	li	a4,2
10000534:	02e7c7b3          	div	a5,a5,a4
        }
        else{
            offset = gpadc_batvoltoffset[i] + ((vbat-1900) >> 3);
        }
    }
    vbat = vbat + offset;
10000538:	953e                	add	a0,a0,a5
    return vbat;
}
1000053a:	0542                	slli	a0,a0,0x10
1000053c:	8541                	srai	a0,a0,0x10
1000053e:	8082                	ret
        int i = (vbat-1900)/100;
10000540:	89450793          	addi	a5,a0,-1900
            offset = gpadc_batvoltoffset[i] + ((vbat-1900) >> 3);
10000544:	878d                	srai	a5,a5,0x3
10000546:	97ba                	add	a5,a5,a4
10000548:	bfc5                	j	10000538 <gpadc_InternalSearchBATVoltageOffset+0x42>
        offset = gpadc_batvoltoffset[0];
1000054a:	57dd                	li	a5,-9
1000054c:	b7f5                	j	10000538 <gpadc_InternalSearchBATVoltageOffset+0x42>

1000054e <gpio_set_output>:
void gpio_set_func(ENUM_GPIO_PIN pin, uint8_t func_code)
{
    if(!VALID_PIN(pin)) return;

    /* Direct register access with boundary check */
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
1000054e:	40010737          	lui	a4,0x40010
 */
void gpio_set_output(uint32_t gpio_bits,uint8_t state)
{
    /* Set GPIO mode to floating input (base configuration) */
	uint32_t cfg_val =  GPIO_MODE_IN_FLOATING;
    for (int pin = 0; pin < GPIO_MAX; pin++)
10000552:	4781                	li	a5,0
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10000554:	20070713          	addi	a4,a4,512 # 40010200 <__StackTop+0x2000c200>
    for (int pin = 0; pin < GPIO_MAX; pin++)
10000558:	4661                	li	a2,24
    {
		if(gpio_bits & PIN_TO_MASK(pin))
1000055a:	00f556b3          	srl	a3,a0,a5
1000055e:	8a85                	andi	a3,a3,1
10000560:	c689                	beqz	a3,1000056a <gpio_set_output+0x1c>
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10000562:	00e786b3          	add	a3,a5,a4
10000566:	00068023          	sb	zero,0(a3)
    for (int pin = 0; pin < GPIO_MAX; pin++)
1000056a:	0785                	addi	a5,a5,1
1000056c:	fec797e3          	bne	a5,a2,1000055a <gpio_set_output+0xc>

        gpio_set_func(pin, cfg_val);
    }

    /* Update output registers */
    GPIO_INOUT->GPIO_OE |= gpio_bits;
10000570:	400107b7          	lui	a5,0x40010
10000574:	5b98                	lw	a4,48(a5)
10000576:	8f49                	or	a4,a4,a0
10000578:	db98                	sw	a4,48(a5)
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | gpio_bits) : (GPIO_INOUT->GPIO_O & ~gpio_bits);
1000057a:	43b8                	lw	a4,64(a5)
1000057c:	c581                	beqz	a1,10000584 <gpio_set_output+0x36>
1000057e:	8d59                	or	a0,a0,a4
10000580:	c3a8                	sw	a0,64(a5)
}
10000582:	8082                	ret
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | gpio_bits) : (GPIO_INOUT->GPIO_O & ~gpio_bits);
10000584:	fff54513          	not	a0,a0
10000588:	8d79                	and	a0,a0,a4
1000058a:	bfdd                	j	10000580 <gpio_set_output+0x32>

1000058c <scl_output_low>:
static uint32_t      s_sda_mask;

/* -------- SCL 저수준 제어 (외부 풀업 없음) -------- */
static inline void scl_output_low(void)
{
    gpio_set_output(s_scl_mask,GPIO_LOW);
1000058c:	200027b7          	lui	a5,0x20002
10000590:	b3c7a503          	lw	a0,-1220(a5) # 20001b3c <s_scl_mask>
10000594:	4581                	li	a1,0
10000596:	bf65                	j	1000054e <gpio_set_output>

10000598 <sda_output_low>:
}

/* -------- SDA 저수준 제어 (외부 풀업 없음) -------- */
static inline void sda_output_low(void)
{
	gpio_set_output(s_sda_mask,GPIO_LOW);
10000598:	200027b7          	lui	a5,0x20002
1000059c:	b407a503          	lw	a0,-1216(a5) # 20001b40 <s_sda_mask>
100005a0:	4581                	li	a1,0
100005a2:	b775                	j	1000054e <gpio_set_output>

100005a4 <timer_disable>:
 * @brief Disable timer peripheral
 * @param TIMERx Timer instance (TIMER0-TIMER7)
 */
void timer_disable(ENUM_TIMER TIMERx)
{
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  &= ~ENABLE;
100005a4:	47d1                	li	a5,20
100005a6:	02f50533          	mul	a0,a0,a5
100005aa:	410087b7          	lui	a5,0x41008
100005ae:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
100005b0:	953e                	add	a0,a0,a5
100005b2:	411c                	lw	a5,0(a0)
100005b4:	9bf9                	andi	a5,a5,-2
100005b6:	c11c                	sw	a5,0(a0)
}
100005b8:	8082                	ret

100005ba <timer_param_init>:
 * 2. Configure clock source and divider
 * 3. Set operation mode and load values
 * 4. Handle PLL clock special case
 */
void timer_param_init(ENUM_TIMER TIMERx,TIMER_InitTypeDef *timer_struct)
{
100005ba:	1151                	addi	sp,sp,-12
100005bc:	c222                	sw	s0,4(sp)
100005be:	c026                	sw	s1,0(sp)
100005c0:	842e                	mv	s0,a1
100005c2:	84aa                	mv	s1,a0
100005c4:	c406                	sw	ra,8(sp)
	timer_disable(TIMERx);
100005c6:	3ff9                	jal	100005a4 <timer_disable>
	uint16_t clk = *(volatile uint32_t*)(SYS_CTRL_BASE + 0x30) ;
100005c8:	400006b7          	lui	a3,0x40000
100005cc:	5a98                	lw	a4,48(a3)
	clk &= ~(0x3 << (TIMERx * 2));
100005ce:	00149613          	slli	a2,s1,0x1
100005d2:	478d                	li	a5,3
100005d4:	00c797b3          	sll	a5,a5,a2
100005d8:	fff7c793          	not	a5,a5
100005dc:	8ff9                	and	a5,a5,a4
	clk |= (timer_struct->timer_clk << (TIMERx * 2));
100005de:	00845703          	lhu	a4,8(s0)
100005e2:	00c71733          	sll	a4,a4,a2
100005e6:	8fd9                	or	a5,a5,a4
100005e8:	07c2                	slli	a5,a5,0x10
100005ea:	83c1                	srli	a5,a5,0x10
	*(volatile uint16_t*)(SYS_CTRL_BASE + 0x30) = clk;
100005ec:	02f69823          	sh	a5,48(a3) # 40000030 <__StackTop+0x1fffc030>

	if(timer_struct->timer_clk == TIMER_CLK_SEL_PLL48M)
100005f0:	00845703          	lhu	a4,8(s0)
100005f4:	4789                	li	a5,2
100005f6:	00f71a63          	bne	a4,a5,1000060a <timer_param_init+0x50>
	{
		*(volatile uint8_t*)(0x42002000) |= 2;
100005fa:	42002737          	lui	a4,0x42002
100005fe:	00074783          	lbu	a5,0(a4) # 42002000 <__StackTop+0x21ffe000>
10000602:	0027e793          	ori	a5,a5,2
10000606:	00f70023          	sb	a5,0(a4)
	}

	uint32_t divide = *(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) ;
1000060a:	40000637          	lui	a2,0x40000
1000060e:	5a58                	lw	a4,52(a2)
	divide &= ~(0xf << (TIMERx * 4));
10000610:	00249693          	slli	a3,s1,0x2
10000614:	47bd                	li	a5,15
10000616:	00d797b3          	sll	a5,a5,a3
1000061a:	fff7c793          	not	a5,a5
1000061e:	8ff9                	and	a5,a5,a4
	divide |= (timer_struct->timer_clk_divide << (TIMERx * 4));
10000620:	4458                	lw	a4,12(s0)
10000622:	00d71733          	sll	a4,a4,a3
10000626:	8fd9                	or	a5,a5,a4
	*(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) = divide;

	uint32_t tmpreg;
	tmpreg = timer_struct->timer_pwm_en | timer_struct->timer_pwm0n100_en | timer_struct->timer_mode;
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx)* 0x14) &= 0x05;
10000628:	4751                	li	a4,20
1000062a:	02e48733          	mul	a4,s1,a4
	*(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) = divide;
1000062e:	da5c                	sw	a5,52(a2)
	tmpreg = timer_struct->timer_pwm_en | timer_struct->timer_pwm0n100_en | timer_struct->timer_mode;
10000630:	00044583          	lbu	a1,0(s0)
10000634:	00144603          	lbu	a2,1(s0)
10000638:	00244783          	lbu	a5,2(s0)
1000063c:	8e4d                	or	a2,a2,a1
1000063e:	8e5d                	or	a2,a2,a5
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx)* 0x14) &= 0x05;
10000640:	410087b7          	lui	a5,0x41008
10000644:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
10000646:	97ba                	add	a5,a5,a4
10000648:	4388                	lw	a0,0(a5)
1000064a:	8915                	andi	a0,a0,5
1000064c:	c388                	sw	a0,0(a5)
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx)* 0x14) |= tmpreg;
1000064e:	4388                	lw	a0,0(a5)
10000650:	8e49                	or	a2,a2,a0
10000652:	c390                	sw	a2,0(a5)
	*(volatile uint16_t*)(TIMER_BASE + 0x00 + (TIMERx)* 0x14) = timer_struct->timer_loadcount;
10000654:	410087b7          	lui	a5,0x41008
10000658:	973e                	add	a4,a4,a5
1000065a:	00445783          	lhu	a5,4(s0)
1000065e:	00f71023          	sh	a5,0(a4)
	if(timer_struct->timer_pwm_en == TIMER_PWM_ENABLE)
10000662:	47a1                	li	a5,8
10000664:	00f59b63          	bne	a1,a5,1000067a <timer_param_init+0xc0>
	*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (TIMERx) * 0x4) = timer_struct->timer_loadcount2;
10000668:	410087b7          	lui	a5,0x41008
1000066c:	0b078793          	addi	a5,a5,176 # 410080b0 <__StackTop+0x210040b0>
10000670:	96be                	add	a3,a3,a5
10000672:	00645783          	lhu	a5,6(s0)
10000676:	00f69023          	sh	a5,0(a3)
}
1000067a:	40a2                	lw	ra,8(sp)
1000067c:	4412                	lw	s0,4(sp)
1000067e:	4482                	lw	s1,0(sp)
10000680:	0131                	addi	sp,sp,12
10000682:	8082                	ret

10000684 <pwm_duty_set>:
 * 
 * @note Maintains total period while updating active/inactive phases
 */
void pwm_duty_set(ENUM_PWM pwm_ch,uint16_t duty_cnt)
{
	uint16_t pwm_cycle = (*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) )+(*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4))+2;
10000684:	4651                	li	a2,20
10000686:	02c50633          	mul	a2,a0,a2
1000068a:	104027b7          	lui	a5,0x10402
1000068e:	02c78793          	addi	a5,a5,44 # 1040202c <__etext+0x3fc728>
10000692:	953e                	add	a0,a0,a5
10000694:	41008337          	lui	t1,0x41008
10000698:	00251693          	slli	a3,a0,0x2
1000069c:	9332                	add	t1,t1,a2
1000069e:	00035703          	lhu	a4,0(t1) # 41008000 <__StackTop+0x21004000>
100006a2:	0006d783          	lhu	a5,0(a3)
100006a6:	973e                	add	a4,a4,a5
	uint32_t tmpreg = *(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_ch)* 0x14);
100006a8:	410087b7          	lui	a5,0x41008
100006ac:	07a1                	addi	a5,a5,8 # 41008008 <__StackTop+0x21004008>
100006ae:	963e                	add	a2,a2,a5
100006b0:	4208                	lw	a0,0(a2)
	uint16_t pwm_cycle = (*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) )+(*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4))+2;
100006b2:	0742                	slli	a4,a4,0x10
100006b4:	8341                	srli	a4,a4,0x10
	
	uint16_t pwm_high_ouput_count = 0;
	uint16_t pwm_low_ouput_count = 0;
	if((duty_cnt == 0)||(duty_cnt == pwm_cycle))
100006b6:	e999                	bnez	a1,100006cc <pwm_duty_set+0x48>
	{
		tmpreg |= TIMER_PWM0N100_ENABLE;
		
		pwm_high_ouput_count = (duty_cnt)?(pwm_cycle -2):0;
		pwm_low_ouput_count =  (duty_cnt)?0:(pwm_cycle -2);
100006b8:	85ba                	mv	a1,a4
		tmpreg |= TIMER_PWM0N100_ENABLE;
100006ba:	01056513          	ori	a0,a0,16
		pwm_low_ouput_count =  (duty_cnt)?0:(pwm_cycle -2);
100006be:	4701                	li	a4,0
	{
		tmpreg &= ~TIMER_PWM0N100_ENABLE;
		pwm_high_ouput_count = duty_cnt -1;
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
	}
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_ch)* 0x14) = tmpreg;
100006c0:	c208                	sw	a0,0(a2)
	*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) = pwm_low_ouput_count;
100006c2:	00b31023          	sh	a1,0(t1)
	*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4) = pwm_high_ouput_count;
100006c6:	00e69023          	sh	a4,0(a3)
}
100006ca:	8082                	ret
	uint16_t pwm_cycle = (*(volatile uint16_t*)(TIMER_BASE + 0x00 + (pwm_ch)* 0x14) )+(*(volatile uint16_t*)(TIMER_BASE + 0xB0 + (pwm_ch) * 0x4))+2;
100006cc:	00270793          	addi	a5,a4,2
100006d0:	07c2                	slli	a5,a5,0x10
100006d2:	83c1                	srli	a5,a5,0x10
	if((duty_cnt == 0)||(duty_cnt == pwm_cycle))
100006d4:	00b79663          	bne	a5,a1,100006e0 <pwm_duty_set+0x5c>
		tmpreg |= TIMER_PWM0N100_ENABLE;
100006d8:	01056513          	ori	a0,a0,16
		pwm_low_ouput_count =  (duty_cnt)?0:(pwm_cycle -2);
100006dc:	4581                	li	a1,0
100006de:	b7cd                	j	100006c0 <pwm_duty_set+0x3c>
		pwm_high_ouput_count = duty_cnt -1;
100006e0:	fff58713          	addi	a4,a1,-1
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
100006e4:	40b785b3          	sub	a1,a5,a1
100006e8:	15fd                	addi	a1,a1,-1
		pwm_high_ouput_count = duty_cnt -1;
100006ea:	0742                	slli	a4,a4,0x10
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
100006ec:	05c2                	slli	a1,a1,0x10
		tmpreg &= ~TIMER_PWM0N100_ENABLE;
100006ee:	993d                	andi	a0,a0,-17
		pwm_high_ouput_count = duty_cnt -1;
100006f0:	8341                	srli	a4,a4,0x10
		pwm_low_ouput_count = pwm_cycle - duty_cnt -1;
100006f2:	81c1                	srli	a1,a1,0x10
100006f4:	b7f1                	j	100006c0 <pwm_duty_set+0x3c>

100006f6 <duty_now>:
    fading = 0;
100006f6:	200017b7          	lui	a5,0x20001
100006fa:	7ec78793          	addi	a5,a5,2028 # 200017ec <state>
100006fe:	34078ca3          	sb	zero,857(a5)
    cur_duty = tgt_duty = d;
10000702:	34a7ae23          	sw	a0,860(a5)
10000706:	36a7a023          	sw	a0,864(a5)
    log_printf("dev_light_init\n");
}

void dev_light_set(uint32_t duty)
{
    if (duty > LIGHT_FULL) duty = LIGHT_FULL;
1000070a:	6785                	lui	a5,0x1
1000070c:	bb878793          	addi	a5,a5,-1096 # bb8 <__STACK_SIZE+0x8b8>
{
10000710:	85aa                	mv	a1,a0
10000712:	00a7f363          	bgeu	a5,a0,10000718 <duty_now+0x22>
10000716:	85be                	mv	a1,a5
    pwm_duty_set(light_pwm.pwm_CH, (uint16_t)duty);
10000718:	05c2                	slli	a1,a1,0x10
1000071a:	81c1                	srli	a1,a1,0x10
1000071c:	4511                	li	a0,4
1000071e:	b79d                	j	10000684 <pwm_duty_set>

10000720 <duty_to>:
    if (!(cfg.flags & FL_FADE) || d == cur_duty) {
10000720:	200017b7          	lui	a5,0x20001
10000724:	7ec78793          	addi	a5,a5,2028 # 200017ec <state>
10000728:	0117c703          	lbu	a4,17(a5)
1000072c:	04077713          	andi	a4,a4,64
10000730:	c709                	beqz	a4,1000073a <duty_to+0x1a>
10000732:	3607a703          	lw	a4,864(a5)
10000736:	00a71363          	bne	a4,a0,1000073c <duty_to+0x1c>
        duty_now(d);
1000073a:	bf75                	j	100006f6 <duty_now>
    if (!fading) {
1000073c:	3597c703          	lbu	a4,857(a5)
    tgt_duty = d;
10000740:	34a7ae23          	sw	a0,860(a5)
    if (!fading) {
10000744:	eb19                	bnez	a4,1000075a <duty_to+0x3a>
        fading = 1;
10000746:	4705                	li	a4,1
10000748:	34e78ca3          	sb	a4,857(a5)
        fade_t = NOW() - FADE_TICK_US;
1000074c:	4798                	lw	a4,8(a5)
1000074e:	76f9                	lui	a3,0xffffe
10000750:	8f068693          	addi	a3,a3,-1808 # ffffd8f0 <__StackTop+0xdfff98f0>
10000754:	9736                	add	a4,a4,a3
10000756:	36e7a223          	sw	a4,868(a5)
}
1000075a:	8082                	ret

1000075c <go_manual>:
    duty_to(lit_duty(cfg.manual_pct));
1000075c:	200027b7          	lui	a5,0x20002
10000760:	80f7c783          	lbu	a5,-2033(a5) # 2000180f <cfg+0x13>
{
10000764:	1171                	addi	sp,sp,-4
10000766:	c006                	sw	ra,0(sp)
10000768:	4501                	li	a0,0
static uint32_t lit_duty(uint8_t pct) { return pct ? (uint32_t)pct * (LIGHT_FULL / 100U) - 1U : 0U; }
1000076a:	c791                	beqz	a5,10000776 <go_manual+0x1a>
1000076c:	4779                	li	a4,30
1000076e:	02e787b3          	mul	a5,a5,a4
10000772:	fff78513          	addi	a0,a5,-1
    duty_to(lit_duty(cfg.manual_pct));
10000776:	376d                	jal	10000720 <duty_to>
}
10000778:	4082                	lw	ra,0(sp)
    set_state(LAMP_MANUAL);
1000077a:	4505                	li	a0,1
}
1000077c:	0111                	addi	sp,sp,4
    set_state(LAMP_MANUAL);
1000077e:	ba1d                	j	100000b4 <set_state>

10000780 <go_on>:
    duty_to(lit_duty(cfg.on_pct));
10000780:	200017b7          	lui	a5,0x20001
10000784:	7fe7c783          	lbu	a5,2046(a5) # 200017fe <cfg+0x2>
{
10000788:	1171                	addi	sp,sp,-4
1000078a:	c006                	sw	ra,0(sp)
1000078c:	4501                	li	a0,0
static uint32_t lit_duty(uint8_t pct) { return pct ? (uint32_t)pct * (LIGHT_FULL / 100U) - 1U : 0U; }
1000078e:	c791                	beqz	a5,1000079a <go_on+0x1a>
10000790:	4779                	li	a4,30
10000792:	02e787b3          	mul	a5,a5,a4
10000796:	fff78513          	addi	a0,a5,-1
    duty_to(lit_duty(cfg.on_pct));
1000079a:	3759                	jal	10000720 <duty_to>
}
1000079c:	4082                	lw	ra,0(sp)
    set_state(LAMP_ON);
1000079e:	4509                	li	a0,2
}
100007a0:	0111                	addi	sp,sp,4
    set_state(LAMP_ON);
100007a2:	ba09                	j	100000b4 <set_state>

100007a4 <go_off>:
{
100007a4:	1171                	addi	sp,sp,-4
    duty_to(0);
100007a6:	4501                	li	a0,0
{
100007a8:	c006                	sw	ra,0(sp)
    duty_to(0);
100007aa:	3f9d                	jal	10000720 <duty_to>
    set_state(LAMP_OFF);
100007ac:	4501                	li	a0,0
100007ae:	3219                	jal	100000b4 <set_state>
    blank = 1;
100007b0:	200017b7          	lui	a5,0x20001
100007b4:	7ec78793          	addi	a5,a5,2028 # 200017ec <state>
100007b8:	4705                	li	a4,1
100007ba:	02e78223          	sb	a4,36(a5)
    blank_t0 = NOW();
100007be:	4798                	lw	a4,8(a5)
}
100007c0:	4082                	lw	ra,0(sp)
    blank_t0 = NOW();
100007c2:	36e7a423          	sw	a4,872(a5)
}
100007c6:	0111                	addi	sp,sp,4
100007c8:	8082                	ret

100007ca <go_standby_after_motion>:
{
100007ca:	1161                	addi	sp,sp,-8
100007cc:	c022                	sw	s0,0(sp)
static uint32_t standby_duty(void)    { return (uint32_t)cfg.standby_pct * (LIGHT_FULL / 100U); }
100007ce:	20001437          	lui	s0,0x20001
{
100007d2:	c206                	sw	ra,4(sp)
static uint32_t standby_duty(void)    { return (uint32_t)cfg.standby_pct * (LIGHT_FULL / 100U); }
100007d4:	7ec40413          	addi	s0,s0,2028 # 200017ec <state>
100007d8:	01344503          	lbu	a0,19(s0)
{
    timer_disable(TIMER1);
    pause_req = 1;
}

void dev_radar_floor_speed(uint32_t n) { floor_hold = n; }
100007dc:	02000713          	li	a4,32
100007e0:	200007b7          	lui	a5,0x20000
100007e4:	0ce7a023          	sw	a4,192(a5) # 200000c0 <floor_hold>
    duty_to(standby_duty());
100007e8:	47f9                	li	a5,30
100007ea:	02f50533          	mul	a0,a0,a5
100007ee:	3f0d                	jal	10000720 <duty_to>
    set_state(LAMP_STANDBY);
100007f0:	450d                	li	a0,3
100007f2:	30c9                	jal	100000b4 <set_state>
    blank = 1;
100007f4:	4785                	li	a5,1
100007f6:	02f40223          	sb	a5,36(s0)
    blank_t0 = NOW();
100007fa:	441c                	lw	a5,8(s0)
}
100007fc:	4092                	lw	ra,4(sp)
    blank_t0 = NOW();
100007fe:	36f42423          	sw	a5,872(s0)
}
10000802:	4402                	lw	s0,0(sp)
10000804:	0121                	addi	sp,sp,8
10000806:	8082                	ret

10000808 <lamp_restore>:
    if (cfg.mode == MODE_MANUAL) {
10000808:	200017b7          	lui	a5,0x20001
1000080c:	7ec78793          	addi	a5,a5,2028 # 200017ec <state>
10000810:	0107c683          	lbu	a3,16(a5)
10000814:	e291                	bnez	a3,10000818 <lamp_restore+0x10>
        go_manual();
10000816:	b799                	j	1000075c <go_manual>
    } else if (cfg.mode == MODE_OFF) {
10000818:	4709                	li	a4,2
1000081a:	00e69363          	bne	a3,a4,10000820 <lamp_restore+0x18>
        go_off();
1000081e:	b759                	j	100007a4 <go_off>
{
10000820:	1161                	addi	sp,sp,-8
10000822:	c022                	sw	s0,0(sp)
10000824:	c206                	sw	ra,4(sp)
10000826:	842a                	mv	s0,a0
    } else if (prev == LAMP_ON) {
10000828:	00e51663          	bne	a0,a4,10000834 <lamp_restore+0x2c>
}
1000082c:	4402                	lw	s0,0(sp)
1000082e:	4092                	lw	ra,4(sp)
10000830:	0121                	addi	sp,sp,8
        go_on();                                    /* 감지 점등 유지 (유지시간 다시 시작) */
10000832:	b7b9                	j	10000780 <go_on>
    } else if (prev == LAMP_STANDBY) {
10000834:	470d                	li	a4,3
10000836:	00e51e63          	bne	a0,a4,10000852 <lamp_restore+0x4a>
static uint32_t standby_duty(void)    { return (uint32_t)cfg.standby_pct * (LIGHT_FULL / 100U); }
1000083a:	0137c503          	lbu	a0,19(a5)
        duty_to(standby_duty());
1000083e:	47f9                	li	a5,30
10000840:	02f50533          	mul	a0,a0,a5
10000844:	3df1                	jal	10000720 <duty_to>
        set_state(LAMP_STANDBY);
10000846:	8522                	mv	a0,s0
}
10000848:	4402                	lw	s0,0(sp)
1000084a:	4092                	lw	ra,4(sp)
1000084c:	0121                	addi	sp,sp,8
        set_state(LAMP_OFF);
1000084e:	867ff06f          	j	100000b4 <set_state>
    } else if (prev == LAMP_OFF) {
10000852:	e501                	bnez	a0,1000085a <lamp_restore+0x52>
        duty_to(0);
10000854:	35f1                	jal	10000720 <duty_to>
        set_state(LAMP_OFF);
10000856:	4501                	li	a0,0
10000858:	bfc5                	j	10000848 <lamp_restore+0x40>
}
1000085a:	4402                	lw	s0,0(sp)
1000085c:	4092                	lw	ra,4(sp)
1000085e:	0121                	addi	sp,sp,8
        go_standby_after_motion();                  /* 수동 → 센서 모드 */
10000860:	b7ad                	j	100007ca <go_standby_after_motion>

10000862 <print_string_to_buf>:

#if(LOG_ENABLE)

static void print_string_to_buf(uint8_t* uartSndBuf, uint8_t* uartSndBufUseLen, uint8_t* buf, int len)
{
	for(uint8_t i = 0; i < len; i ++)
10000862:	4781                	li	a5,0
	{
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
10000864:	0c700313          	li	t1,199
	for(uint8_t i = 0; i < len; i ++)
10000868:	00d7c363          	blt	a5,a3,1000086e <print_string_to_buf+0xc>
		}
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];

		*uartSndBufUseLen = *uartSndBufUseLen+1;
	}
}
1000086c:	8082                	ret
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
1000086e:	0005c703          	lbu	a4,0(a1)
10000872:	fee36de3          	bltu	t1,a4,1000086c <print_string_to_buf+0xa>
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
10000876:	00f602b3          	add	t0,a2,a5
1000087a:	0002c283          	lbu	t0,0(t0)
1000087e:	972a                	add	a4,a4,a0
	for(uint8_t i = 0; i < len; i ++)
10000880:	0785                	addi	a5,a5,1
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
10000882:	00570023          	sb	t0,0(a4)
		*uartSndBufUseLen = *uartSndBufUseLen+1;
10000886:	0005c703          	lbu	a4,0(a1)
	for(uint8_t i = 0; i < len; i ++)
1000088a:	0ff7f793          	zext.b	a5,a5
		*uartSndBufUseLen = *uartSndBufUseLen+1;
1000088e:	0705                	addi	a4,a4,1
10000890:	00e58023          	sb	a4,0(a1)
	for(uint8_t i = 0; i < len; i ++)
10000894:	bfd1                	j	10000868 <print_string_to_buf+0x6>

10000896 <hal_clock_time_run>:

void hal_clock_time_run(void)
{
	static uint32_t pre_tick = 0;

	uint32_t cur_tick = REG_RD(0x42000104);// (SYS_CTRL->AON_RTC);
10000896:	420007b7          	lui	a5,0x42000
1000089a:	1047a683          	lw	a3,260(a5) # 42000104 <__StackTop+0x21ffc104>
	
	if(cur_tick >= pre_tick)
1000089e:	200017b7          	lui	a5,0x20001
100008a2:	7ec78793          	addi	a5,a5,2028 # 200017ec <state>
100008a6:	4798                	lw	a4,8(a5)
100008a8:	36c7a583          	lw	a1,876(a5)
100008ac:	9736                	add	a4,a4,a3
100008ae:	8f0d                	sub	a4,a4,a1
		_u32_tick += (cur_tick - pre_tick);
		pre_tick = cur_tick;
	}
	else
	{
		_u32_tick += ( 0xFFFFFFFF- pre_tick + cur_tick);
100008b0:	fff70613          	addi	a2,a4,-1
	if(cur_tick >= pre_tick)
100008b4:	00b6e363          	bltu	a3,a1,100008ba <hal_clock_time_run+0x24>
		_u32_tick += (cur_tick - pre_tick);
100008b8:	863a                	mv	a2,a4
100008ba:	c790                	sw	a2,8(a5)
		pre_tick = cur_tick;
100008bc:	36d7a623          	sw	a3,876(a5)
		pre_tick = cur_tick;
	}

}
100008c0:	8082                	ret

100008c2 <clkcal_delayus.constprop.0>:
    ts = SYS_CTRL->AON_RTC;
100008c2:	40000737          	lui	a4,0x40000
100008c6:	0b072783          	lw	a5,176(a4) # 400000b0 <__StackTop+0x1fffc0b0>
    td = ts + tl;
100008ca:	0789                	addi	a5,a5,2
        tl = SYS_CTRL->AON_RTC;
100008cc:	0b072683          	lw	a3,176(a4)
        if(tl >= td) break;
100008d0:	fef6eee3          	bltu	a3,a5,100008cc <clkcal_delayus.constprop.0+0xa>
}
100008d4:	8082                	ret

100008d6 <gpadc_get_sample>:
{
100008d6:	fcc10113          	addi	sp,sp,-52
100008da:	d622                	sw	s0,44(sp)
    gpadc_ctrl = GPADC_ANA->GPADC_CTRL;
100008dc:	40040437          	lui	s0,0x40040
100008e0:	00445783          	lhu	a5,4(s0) # 40040004 <__StackTop+0x2003c004>
{
100008e4:	d806                	sw	ra,48(sp)
100008e6:	d426                	sw	s1,40(sp)
    gpadc_ctrl = GPADC_ANA->GPADC_CTRL;
100008e8:	07c2                	slli	a5,a5,0x10
100008ea:	83c1                	srli	a5,a5,0x10
100008ec:	c43e                	sw	a5,8(sp)
    gpadc_clk_ctrl = GPADC_DIG->GPADC_CLK_CTRL;
100008ee:	583c                	lw	a5,112(s0)
    GPADC_ANA->GPADC_CTRL_b.RG_GPADC_VIP_SEL = channel;
100008f0:	893d                	andi	a0,a0,15
100008f2:	200014b7          	lui	s1,0x20001
    gpadc_clk_ctrl = GPADC_DIG->GPADC_CLK_CTRL;
100008f6:	c83e                	sw	a5,16(sp)
    gpadc_action = GPADC_DIG->GPADC_ACTION;
100008f8:	503c                	lw	a5,96(s0)
100008fa:	7ec48493          	addi	s1,s1,2028 # 200017ec <state>
100008fe:	ca3e                	sw	a5,20(sp)
    gpadc_cmd = GPADC_ANA->GPADC_EN;
10000900:	00044783          	lbu	a5,0(s0)
10000904:	0ff7f793          	zext.b	a5,a5
10000908:	c63e                	sw	a5,12(sp)
    GPADC_ANA->GPADC_CTRL_b.RG_GPADC_VIP_SEL = channel;
1000090a:	00445783          	lhu	a5,4(s0)
1000090e:	9bc1                	andi	a5,a5,-16
10000910:	8fc9                	or	a5,a5,a0
10000912:	00f41223          	sh	a5,4(s0)
    DELAY_US(2);
10000916:	3775                	jal	100008c2 <clkcal_delayus.constprop.0>
  GPADC_DIG->GPADC_INT_CTRL_BYTE[0] = ~ADC_FLAG;
10000918:	57f1                	li	a5,-4
1000091a:	06f40423          	sb	a5,104(s0)
    DELAY_US(2);
1000091e:	3755                	jal	100008c2 <clkcal_delayus.constprop.0>
    GPADC_DIG->GPADC_CLK_CTRL = 0x30E;
10000920:	30e00793          	li	a5,782
10000924:	d83c                	sw	a5,112(s0)
    GPADC_DIG->GPADC_ACTION = 0x7002;
10000926:	679d                	lui	a5,0x7
10000928:	0789                	addi	a5,a5,2 # 7002 <group.c.04573ab5+0xcc>
1000092a:	d03c                	sw	a5,96(s0)
    GPADC_ANA->GPADC_EN = 0x0002;
1000092c:	4789                	li	a5,2
1000092e:	00f40023          	sb	a5,0(s0)
    GPADC_DIG->GPADC_ACTION |= (uint32_t)(ENABLE << 31);
10000932:	503c                	lw	a5,96(s0)
10000934:	80000737          	lui	a4,0x80000
10000938:	8fd9                	or	a5,a5,a4
1000093a:	d03c                	sw	a5,96(s0)
    gpadc_WaitWorkDone();
1000093c:	3671                	jal	100004c8 <gpadc_WaitWorkDone>
    return GPADC_DIG->GPADC_SAMP;
1000093e:	5468                	lw	a0,108(s0)
    vip_sel = ((GPADC_ANA->GPADC_CTRL) >>  0) & 0x0f;
10000940:	00445783          	lhu	a5,4(s0)
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x3;
10000944:	00445403          	lhu	s0,4(s0)
    if (vip_sel == GPADC_CHANNEL_P_BAT)
10000948:	4725                	li	a4,9
1000094a:	8bbd                	andi	a5,a5,15
1000094c:	06e78f63          	beq	a5,a4,100009ca <gpadc_get_sample+0xf4>
10000950:	0442                	slli	s0,s0,0x10
10000952:	8041                	srli	s0,s0,0x10
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x3;
10000954:	8035                	srli	s0,s0,0xd
10000956:	880d                	andi	s0,s0,3
        for(int i=0; i<4; i++)
10000958:	c002                	sw	zero,0(sp)
    GPADC_DIG->GPADC_ACTION |= (uint32_t)(ENABLE << 31);
1000095a:	400407b7          	lui	a5,0x40040
1000095e:	53b8                	lw	a4,96(a5)
10000960:	800006b7          	lui	a3,0x80000
10000964:	8f55                	or	a4,a4,a3
10000966:	d3b8                	sw	a4,96(a5)
            gpadc_WaitWorkDone();
10000968:	3685                	jal	100004c8 <gpadc_WaitWorkDone>
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x03;
1000096a:	40040637          	lui	a2,0x40040
    return GPADC_DIG->GPADC_SAMP;
1000096e:	400407b7          	lui	a5,0x40040
10000972:	57f8                	lw	a4,108(a5)
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x03;
10000974:	00465683          	lhu	a3,4(a2) # 40040004 <__StackTop+0x2003c004>
    vip_sel = ((GPADC_ANA->GPADC_CTRL) >>  0) & 0x0f;
10000978:	00465783          	lhu	a5,4(a2)
    samp = gpadc_GetConversionValue();
1000097c:	0742                	slli	a4,a4,0x10
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x03;
1000097e:	82b5                	srli	a3,a3,0xd
10000980:	8bbd                	andi	a5,a5,15
10000982:	c23e                	sw	a5,4(sp)
    if (vip_sel == GPADC_CHANNEL_P_BAT){
10000984:	4612                	lw	a2,4(sp)
10000986:	47a5                	li	a5,9
    samp = gpadc_GetConversionValue();
10000988:	8341                	srli	a4,a4,0x10
    div_sel = ((GPADC_ANA->GPADC_CTRL) >> 13) & 0x03;
1000098a:	8a8d                	andi	a3,a3,3
    if (vip_sel == GPADC_CHANNEL_P_BAT){
1000098c:	08f61963          	bne	a2,a5,10000a1e <gpadc_get_sample+0x148>
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
10000990:	3704a503          	lw	a0,880(s1)
10000994:	3744a783          	lw	a5,884(s1)
10000998:	02a70533          	mul	a0,a4,a0
1000099c:	953e                	add	a0,a0,a5
1000099e:	6785                	lui	a5,0x1
100009a0:	02f54533          	div	a0,a0,a5
        volt = gpadc_InternalSearchBATVoltageOffset(volt);
100009a4:	0542                	slli	a0,a0,0x10
100009a6:	8141                	srli	a0,a0,0x10
100009a8:	36b9                	jal	100004f6 <gpadc_InternalSearchBATVoltageOffset>
        return volt;
100009aa:	01051793          	slli	a5,a0,0x10
    return (uint16_t)volt;
100009ae:	83c1                	srli	a5,a5,0x10
            volt = GPADC_GetConversionVoltage();
100009b0:	873e                	mv	a4,a5
            if(((div_sel == 0) && (volt >= GPADC_DIV1_VALID_MIN) && (volt <= GPADC_DIV1_VALID_MAX)) ||
100009b2:	1e041963          	bnez	s0,10000ba4 <gpadc_get_sample+0x2ce>
100009b6:	08c00693          	li	a3,140
100009ba:	02f6da63          	bge	a3,a5,100009ee <gpadc_get_sample+0x118>
            else if(volt <= GPADC_DIV2_VALID_MAX)   div_sel = 1;
100009be:	6a400713          	li	a4,1700
100009c2:	4405                	li	s0,1
100009c4:	20f75c63          	bge	a4,a5,10000bdc <gpadc_get_sample+0x306>
100009c8:	aacd                	j	10000bba <gpadc_get_sample+0x2e4>
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
100009ca:	3704a783          	lw	a5,880(s1)
    samp = gpadc_GetConversionValue();
100009ce:	0542                	slli	a0,a0,0x10
100009d0:	8141                	srli	a0,a0,0x10
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
100009d2:	02f50533          	mul	a0,a0,a5
100009d6:	3744a783          	lw	a5,884(s1)
100009da:	953e                	add	a0,a0,a5
100009dc:	6785                	lui	a5,0x1
100009de:	02f54533          	div	a0,a0,a5
        volt = gpadc_InternalSearchBATVoltageOffset(volt);
100009e2:	0542                	slli	a0,a0,0x10
100009e4:	8141                	srli	a0,a0,0x10
100009e6:	3e01                	jal	100004f6 <gpadc_InternalSearchBATVoltageOffset>
100009e8:	872a                	mv	a4,a0
        g_gpadc_vbat = volt;
100009ea:	36a49c23          	sh	a0,888(s1)
    GPADC_ANA->GPADC_CTRL = gpadc_ctrl;
100009ee:	46a2                	lw	a3,8(sp)
100009f0:	400407b7          	lui	a5,0x40040
    if(volt < 0) volt = 0;
100009f4:	fff74513          	not	a0,a4
    GPADC_ANA->GPADC_CTRL = gpadc_ctrl;
100009f8:	00d79223          	sh	a3,4(a5) # 40040004 <__StackTop+0x2003c004>
    GPADC_DIG->GPADC_CLK_CTRL = gpadc_clk_ctrl;
100009fc:	46c2                	lw	a3,16(sp)
}
100009fe:	50c2                	lw	ra,48(sp)
10000a00:	5432                	lw	s0,44(sp)
    GPADC_DIG->GPADC_CLK_CTRL = gpadc_clk_ctrl;
10000a02:	dbb4                	sw	a3,112(a5)
    GPADC_DIG->GPADC_ACTION = gpadc_action;
10000a04:	46d2                	lw	a3,20(sp)
    if(volt < 0) volt = 0;
10000a06:	857d                	srai	a0,a0,0x1f
10000a08:	8d79                	and	a0,a0,a4
    GPADC_DIG->GPADC_ACTION = gpadc_action;
10000a0a:	d3b4                	sw	a3,96(a5)
    GPADC_ANA->GPADC_EN = gpadc_cmd;
10000a0c:	46b2                	lw	a3,12(sp)
    return volt;
10000a0e:	0542                	slli	a0,a0,0x10
}
10000a10:	54a2                	lw	s1,40(sp)
    GPADC_ANA->GPADC_EN = gpadc_cmd;
10000a12:	00d78023          	sb	a3,0(a5)
    return volt;
10000a16:	8141                	srli	a0,a0,0x10
}
10000a18:	03410113          	addi	sp,sp,52
10000a1c:	8082                	ret
        if(div_sel == 0){
10000a1e:	10069563          	bnez	a3,10000b28 <gpadc_get_sample+0x252>
            a = g_gpadc_div1_a;
10000a22:	37c4a603          	lw	a2,892(s1)
            b = g_gpadc_div1_b;
10000a26:	3804a783          	lw	a5,896(s1)
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
10000a2a:	02c70733          	mul	a4,a4,a2
    if (g_gpadc_vbat < 1900){
10000a2e:	3784d583          	lhu	a1,888(s1)
10000a32:	6305                	lui	t1,0x1
10000a34:	10005537          	lui	a0,0x10005
10000a38:	d1530313          	addi	t1,t1,-747 # d15 <__STACK_SIZE+0xa15>
10000a3c:	16450513          	addi	a0,a0,356 # 10005164 <x100.1>
        volt = (samp*a + b)/GPADC_CALI_ZOOM;
10000a40:	973e                	add	a4,a4,a5
10000a42:	6785                	lui	a5,0x1
10000a44:	02f74733          	div	a4,a4,a5
    uint16_t div_max[] = {200, 1700, 2600, 3300};
10000a48:	06a407b7          	lui	a5,0x6a40
10000a4c:	0c878793          	addi	a5,a5,200 # 6a400c8 <__ROM_SIZE+0x6a000c8>
10000a50:	cc3e                	sw	a5,24(sp)
10000a52:	0ce417b7          	lui	a5,0xce41
10000a56:	a2878793          	addi	a5,a5,-1496 # ce40a28 <__ROM_SIZE+0xce00a28>
10000a5a:	ce3e                	sw	a5,28(sp)
    uint16_t div_min[] = {0,   120,  1600, 2500};
10000a5c:	007807b7          	lui	a5,0x780
10000a60:	d03e                	sw	a5,32(sp)
10000a62:	09c407b7          	lui	a5,0x9c40
10000a66:	64078793          	addi	a5,a5,1600 # 9c40640 <__ROM_SIZE+0x9c00640>
10000a6a:	d23e                	sw	a5,36(sp)
    if (g_gpadc_vbat < 1900){
10000a6c:	76b00793          	li	a5,1899
        volt = gpadc_InternalSearchVoltageOffset(volt, div_sel);
10000a70:	0742                	slli	a4,a4,0x10
10000a72:	8341                	srli	a4,a4,0x10
    if (g_gpadc_vbat < 1900){
10000a74:	1ab7ff63          	bgeu	a5,a1,10000c32 <gpadc_get_sample+0x35c>
    else if (1900 <= g_gpadc_vbat && g_gpadc_vbat < 3300){
10000a78:	89458793          	addi	a5,a1,-1900
10000a7c:	07c2                	slli	a5,a5,0x10
10000a7e:	83c1                	srli	a5,a5,0x10
10000a80:	57700613          	li	a2,1399
10000a84:	1af66d63          	bltu	a2,a5,10000c3e <gpadc_get_sample+0x368>
        vbat_column = (g_gpadc_vbat - 1900)/100;
10000a88:	06400613          	li	a2,100
10000a8c:	02c5c633          	div	a2,a1,a2
        voltage_line = 33;
10000a90:	02100793          	li	a5,33
        vbat_column = (g_gpadc_vbat - 1900)/100;
10000a94:	1635                	addi	a2,a2,-19
10000a96:	0642                	slli	a2,a2,0x10
10000a98:	8241                	srli	a2,a2,0x10
    if(voltage < 3350){
10000a9a:	04e36763          	bltu	t1,a4,10000ae8 <gpadc_get_sample+0x212>
        voltage_line = ((voltage + 50) / 100)-1;
10000a9e:	06400313          	li	t1,100
10000aa2:	03270793          	addi	a5,a4,50 # 80000032 <__StackTop+0x5fffc032>
10000aa6:	0267c7b3          	div	a5,a5,t1
        if((voltage+50) > div_max[div_sel]){
10000aaa:	00169313          	slli	t1,a3,0x1
10000aae:	01810293          	addi	t0,sp,24
10000ab2:	01030393          	addi	t2,t1,16
10000ab6:	9396                	add	t2,t2,t0
10000ab8:	ff03d383          	lhu	t2,-16(t2)
10000abc:	03170293          	addi	t0,a4,49
        voltage_line = ((voltage + 50) / 100)-1;
10000ac0:	07c2                	slli	a5,a5,0x10
10000ac2:	83c1                	srli	a5,a5,0x10
        if((voltage+50) > div_max[div_sel]){
10000ac4:	0872d763          	bge	t0,t2,10000b52 <gpadc_get_sample+0x27c>
        voltage_line = ((voltage + 50) / 100)-1;
10000ac8:	17fd                	addi	a5,a5,-1
        if((voltage-50) < div_min[div_sel]){
10000aca:	0341                	addi	t1,t1,16
10000acc:	01810393          	addi	t2,sp,24
10000ad0:	931e                	add	t1,t1,t2
10000ad2:	ff835303          	lhu	t1,-8(t1)
            voltage_line -= 1;
10000ad6:	07c2                	slli	a5,a5,0x10
        if((voltage-50) < div_min[div_sel]){
10000ad8:	fcf70293          	addi	t0,a4,-49
            voltage_line -= 1;
10000adc:	83c1                	srli	a5,a5,0x10
        if((voltage-50) < div_min[div_sel]){
10000ade:	00534563          	blt	t1,t0,10000ae8 <gpadc_get_sample+0x212>
            voltage_line += 1;
10000ae2:	0785                	addi	a5,a5,1
10000ae4:	07c2                	slli	a5,a5,0x10
10000ae6:	83c1                	srli	a5,a5,0x10
    if (g_gpadc_vbat <= 1900){
10000ae8:	76c00313          	li	t1,1900
10000aec:	06b36563          	bltu	t1,a1,10000b56 <gpadc_get_sample+0x280>
        offset = gpadc_voltoffset[voltage_line][0];
10000af0:	463d                	li	a2,15
10000af2:	02c787b3          	mul	a5,a5,a2
10000af6:	97aa                	add	a5,a5,a0
10000af8:	02878783          	lb	a5,40(a5)
    voltage = voltage + offset;
10000afc:	97ba                	add	a5,a5,a4
        volt = gpadc_InternalSearchVoltageOffset(volt, div_sel);
10000afe:	07c2                	slli	a5,a5,0x10
10000b00:	87c1                	srai	a5,a5,0x10
        if ((div_sel != 0) && (vip_sel == GPADC_CHANNEL_GPIO15)){
10000b02:	ce89                	beqz	a3,10000b1c <gpadc_get_sample+0x246>
10000b04:	4692                	lw	a3,4(sp)
10000b06:	4711                	li	a4,4
10000b08:	00e69a63          	bne	a3,a4,10000b1c <gpadc_get_sample+0x246>
            volt = volt*1000/995;
10000b0c:	3e800713          	li	a4,1000
10000b10:	02e787b3          	mul	a5,a5,a4
10000b14:	3e300713          	li	a4,995
10000b18:	02e7c7b3          	div	a5,a5,a4
    if(volt < 0) volt = 0;
10000b1c:	fff7c713          	not	a4,a5
10000b20:	877d                	srai	a4,a4,0x1f
10000b22:	8ff9                	and	a5,a5,a4
    return (uint16_t)volt;
10000b24:	07c2                	slli	a5,a5,0x10
10000b26:	b561                	j	100009ae <gpadc_get_sample+0xd8>
        } else if(div_sel == 1){
10000b28:	4785                	li	a5,1
10000b2a:	00f69763          	bne	a3,a5,10000b38 <gpadc_get_sample+0x262>
            a = g_gpadc_div2_a;
10000b2e:	3844a603          	lw	a2,900(s1)
            b = g_gpadc_div2_b;
10000b32:	3884a783          	lw	a5,904(s1)
10000b36:	bdd5                	j	10000a2a <gpadc_get_sample+0x154>
        } else if(div_sel == 2){
10000b38:	4789                	li	a5,2
10000b3a:	00f69763          	bne	a3,a5,10000b48 <gpadc_get_sample+0x272>
            a = g_gpadc_div3_a;
10000b3e:	38c4a603          	lw	a2,908(s1)
            b = g_gpadc_div3_b;
10000b42:	3904a783          	lw	a5,912(s1)
10000b46:	b5d5                	j	10000a2a <gpadc_get_sample+0x154>
            a = g_gpadc_div4_a;
10000b48:	3944a603          	lw	a2,916(s1)
            b = g_gpadc_div4_b;
10000b4c:	3984a783          	lw	a5,920(s1)
10000b50:	bde9                	j	10000a2a <gpadc_get_sample+0x154>
            voltage_line -= 1;
10000b52:	17f9                	addi	a5,a5,-2
10000b54:	bf9d                	j	10000aca <gpadc_get_sample+0x1f4>
    else if (g_gpadc_vbat >= 3250){
10000b56:	6305                	lui	t1,0x1
10000b58:	cb130313          	addi	t1,t1,-847 # cb1 <__STACK_SIZE+0x9b1>
10000b5c:	00b37963          	bgeu	t1,a1,10000b6e <gpadc_get_sample+0x298>
        offset = gpadc_voltoffset[voltage_line][14];
10000b60:	463d                	li	a2,15
10000b62:	02c787b3          	mul	a5,a5,a2
10000b66:	97aa                	add	a5,a5,a0
10000b68:	03678783          	lb	a5,54(a5)
10000b6c:	bf41                	j	10000afc <gpadc_get_sample+0x226>
        if ((abs(gpadc_voltoffset[voltage_line][vbat_column] - gpadc_voltoffset[voltage_line][vbat_column+1])) <= 4){
10000b6e:	433d                	li	t1,15
10000b70:	02678333          	mul	t1,a5,t1
10000b74:	932a                	add	t1,t1,a0
10000b76:	9332                	add	t1,t1,a2
10000b78:	02830603          	lb	a2,40(t1)
10000b7c:	02930783          	lb	a5,41(t1)
10000b80:	4321                	li	t1,8
10000b82:	40f60533          	sub	a0,a2,a5
10000b86:	0511                	addi	a0,a0,4
10000b88:	00a36763          	bltu	t1,a0,10000b96 <gpadc_get_sample+0x2c0>
            offset = (gpadc_voltoffset[voltage_line][vbat_column] + gpadc_voltoffset[voltage_line][vbat_column+1]) / 2;
10000b8c:	97b2                	add	a5,a5,a2
10000b8e:	4609                	li	a2,2
10000b90:	02c7c7b3          	div	a5,a5,a2
10000b94:	b7a5                	j	10000afc <gpadc_get_sample+0x226>
            offset = gpadc_voltoffset[voltage_line][vbat_column] + (remainder >> 4);
10000b96:	06400793          	li	a5,100
10000b9a:	02f5f7b3          	remu	a5,a1,a5
10000b9e:	8391                	srli	a5,a5,0x4
10000ba0:	97b2                	add	a5,a5,a2
10000ba2:	bfa9                	j	10000afc <gpadc_get_sample+0x226>
            if(((div_sel == 0) && (volt >= GPADC_DIV1_VALID_MIN) && (volt <= GPADC_DIV1_VALID_MAX)) ||
10000ba4:	4685                	li	a3,1
10000ba6:	06d41a63          	bne	s0,a3,10000c1a <gpadc_get_sample+0x344>
                ((div_sel == 1) && (volt >= GPADC_DIV2_VALID_MIN) && (volt <= GPADC_DIV2_VALID_MAX)) ||
10000baa:	07700693          	li	a3,119
10000bae:	06f6d263          	bge	a3,a5,10000c12 <gpadc_get_sample+0x33c>
10000bb2:	6a400693          	li	a3,1700
10000bb6:	e2f6dce3          	bge	a3,a5,100009ee <gpadc_get_sample+0x118>
            else if(volt <= GPADC_DIV3_VALID_MAX)   div_sel = 2;
10000bba:	6405                	lui	s0,0x1
10000bbc:	a2840413          	addi	s0,s0,-1496 # a28 <__STACK_SIZE+0x728>
            else                                    div_sel = 3;
10000bc0:	00f42433          	slt	s0,s0,a5
10000bc4:	0409                	addi	s0,s0,2
10000bc6:	a819                	j	10000bdc <gpadc_get_sample+0x306>
                ((div_sel == 2) && (volt >= GPADC_DIV3_VALID_MIN) && (volt <= GPADC_DIV3_VALID_MAX)) ||
10000bc8:	63f00693          	li	a3,1599
10000bcc:	02f6dd63          	bge	a3,a5,10000c06 <gpadc_get_sample+0x330>
10000bd0:	6685                	lui	a3,0x1
10000bd2:	a2868693          	addi	a3,a3,-1496 # a28 <__STACK_SIZE+0x728>
                ((div_sel == 3) && (volt >= GPADC_DIV4_VALID_MIN) && (volt <= GPADC_DIV4_VALID_MAX)))
10000bd6:	e0f6dce3          	bge	a3,a5,100009ee <gpadc_get_sample+0x118>
            else                                    div_sel = 3;
10000bda:	440d                	li	s0,3
            int t = GPADC_ANA->GPADC_CTRL;
10000bdc:	400406b7          	lui	a3,0x40040
10000be0:	0046d703          	lhu	a4,4(a3) # 40040004 <__StackTop+0x2003c004>
            t &= (~(3 << 13));
10000be4:	77e9                	lui	a5,0xffffa
10000be6:	17fd                	addi	a5,a5,-1 # ffff9fff <__StackTop+0xdfff5fff>
10000be8:	8f7d                	and	a4,a4,a5
            t |= (div_sel << 13);
10000bea:	00d41793          	slli	a5,s0,0xd
            GPADC_ANA->GPADC_CTRL = t;
10000bee:	8fd9                	or	a5,a5,a4
10000bf0:	00f69223          	sh	a5,4(a3)
            DELAY_US(2); // wait settle
10000bf4:	31f9                	jal	100008c2 <clkcal_delayus.constprop.0>
            if(i == 3) volt =0;//return 0xffff; // error value
10000bf6:	4702                	lw	a4,0(sp)
10000bf8:	478d                	li	a5,3
10000bfa:	00f70e63          	beq	a4,a5,10000c16 <gpadc_get_sample+0x340>
        for(int i=0; i<4; i++)
10000bfe:	00170793          	addi	a5,a4,1
10000c02:	c03e                	sw	a5,0(sp)
10000c04:	bb99                	j	1000095a <gpadc_get_sample+0x84>
            if(volt <= GPADC_DIV1_VALID_MAX)        div_sel = 0;
10000c06:	08c00713          	li	a4,140
10000c0a:	4401                	li	s0,0
10000c0c:	fcf758e3          	bge	a4,a5,10000bdc <gpadc_get_sample+0x306>
10000c10:	b37d                	j	100009be <gpadc_get_sample+0xe8>
10000c12:	4401                	li	s0,0
10000c14:	b7e1                	j	10000bdc <gpadc_get_sample+0x306>
            if(i == 3) volt =0;//return 0xffff; // error value
10000c16:	4701                	li	a4,0
10000c18:	bbd9                	j	100009ee <gpadc_get_sample+0x118>
                ((div_sel == 1) && (volt >= GPADC_DIV2_VALID_MIN) && (volt <= GPADC_DIV2_VALID_MAX)) ||
10000c1a:	4689                	li	a3,2
10000c1c:	fad406e3          	beq	s0,a3,10000bc8 <gpadc_get_sample+0x2f2>
                ((div_sel == 3) && (volt >= GPADC_DIV4_VALID_MIN) && (volt <= GPADC_DIV4_VALID_MAX)))
10000c20:	6685                	lui	a3,0x1
10000c22:	9c368693          	addi	a3,a3,-1597 # 9c3 <__STACK_SIZE+0x6c3>
10000c26:	fef6d0e3          	bge	a3,a5,10000c06 <gpadc_get_sample+0x330>
10000c2a:	6685                	lui	a3,0x1
10000c2c:	fa068693          	addi	a3,a3,-96 # fa0 <__STACK_SIZE+0xca0>
10000c30:	b75d                	j	10000bd6 <gpadc_get_sample+0x300>
        voltage_line = 33;
10000c32:	02100793          	li	a5,33
    if(voltage < 3350){
10000c36:	eae36de3          	bltu	t1,a4,10000af0 <gpadc_get_sample+0x21a>
        vbat_column = 0;
10000c3a:	4601                	li	a2,0
10000c3c:	b58d                	j	10000a9e <gpadc_get_sample+0x1c8>
        voltage_line = 33;
10000c3e:	02100793          	li	a5,33
    if(voltage < 3350){
10000c42:	f0e36fe3          	bltu	t1,a4,10000b60 <gpadc_get_sample+0x28a>
        vbat_column = 14;
10000c46:	4639                	li	a2,14
10000c48:	bd99                	j	10000a9e <gpadc_get_sample+0x1c8>

10000c4a <csi_vic_set_prio.constprop.0>:
  \param [in]      IRQn  Interrupt number.
  \param [in]  priority  Priority to set.
 */
__STATIC_INLINE void csi_vic_set_prio(int32_t IRQn, uint32_t priority)
{
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
10000c4a:	e0800737          	lui	a4,0xe0800
10000c4e:	435c                	lw	a5,4(a4)
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000c50:	46a1                	li	a3,8
10000c52:	050a                	slli	a0,a0,0x2
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
10000c54:	83d5                	srli	a5,a5,0x15
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000c56:	8bbd                	andi	a5,a5,15
10000c58:	8e9d                	sub	a3,a3,a5
10000c5a:	953a                	add	a0,a0,a4

    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10000c5c:	6785                	lui	a5,0x1
10000c5e:	953e                	add	a0,a0,a5
10000c60:	00354783          	lbu	a5,3(a0)
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000c64:	0ff00713          	li	a4,255
10000c68:	00d71733          	sll	a4,a4,a3
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10000c6c:	fff74713          	not	a4,a4
10000c70:	8ff9                	and	a5,a5,a4
10000c72:	470d                	li	a4,3
10000c74:	00d71733          	sll	a4,a4,a3
10000c78:	8fd9                	or	a5,a5,a4
10000c7a:	0ff7f793          	zext.b	a5,a5
10000c7e:	00f501a3          	sb	a5,3(a0)
}
10000c82:	8082                	ret

10000c84 <gpio_set_input.constprop.0>:
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10000c84:	40010737          	lui	a4,0x40010
 * @see ENUM_GPIO_MODE for available input modes
 */
void gpio_set_input(uint32_t gpio_bits,ENUM_GPIO_MODE mode)
{
	uint32_t cfg_val = (mode&0xE0)| 0x0;
    for (int i = 0; i < GPIO_MAX; i++)
10000c88:	4781                	li	a5,0
    {
		if(gpio_bits&(0x1<<i))
10000c8a:	4585                	li	a1,1
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10000c8c:	20070713          	addi	a4,a4,512 # 40010200 <__StackTop+0x2000c200>
10000c90:	02000313          	li	t1,32
    for (int i = 0; i < GPIO_MAX; i++)
10000c94:	4661                	li	a2,24
		if(gpio_bits&(0x1<<i))
10000c96:	00f596b3          	sll	a3,a1,a5
10000c9a:	8ee9                	and	a3,a3,a0
10000c9c:	c689                	beqz	a3,10000ca6 <gpio_set_input.constprop.0+0x22>
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10000c9e:	00e786b3          	add	a3,a5,a4
10000ca2:	00668023          	sb	t1,0(a3)
    for (int i = 0; i < GPIO_MAX; i++)
10000ca6:	0785                	addi	a5,a5,1 # 1001 <__STACK_SIZE+0xd01>
10000ca8:	fec797e3          	bne	a5,a2,10000c96 <gpio_set_input.constprop.0+0x12>

        gpio_set_func(i, cfg_val);
    }

	GPIO_INOUT->GPIO_OE &=~gpio_bits;
10000cac:	400107b7          	lui	a5,0x40010
10000cb0:	5b98                	lw	a4,48(a5)
10000cb2:	fff54513          	not	a0,a0
10000cb6:	8d79                	and	a0,a0,a4
10000cb8:	db88                	sw	a0,48(a5)
}
10000cba:	8082                	ret

10000cbc <scl_release_high>:
    gpio_set_input(s_scl_mask, GPIO_MODE_IN_PULL_UP);
10000cbc:	200027b7          	lui	a5,0x20002
10000cc0:	b3c7a503          	lw	a0,-1220(a5) # 20001b3c <s_scl_mask>
10000cc4:	b7c1                	j	10000c84 <gpio_set_input.constprop.0>

10000cc6 <sda_release_high>:
}

static inline void sda_release_high(void)
{
    gpio_set_input(s_sda_mask, GPIO_MODE_IN_PULL_UP);
10000cc6:	200027b7          	lui	a5,0x20002
10000cca:	b407a503          	lw	a0,-1216(a5) # 20001b40 <s_sda_mask>
10000cce:	bf5d                	j	10000c84 <gpio_set_input.constprop.0>

10000cd0 <uart_send.constprop.0>:
            return;
        }
    }
    UARTx->THR = c;
}
void uart_send(UART_Sel_e uartx, void * pdata, uint32_t len)
10000cd0:	95aa                	add	a1,a1,a0
    uint8_t  *ptmp = pdata;
    uint32_t pos = 0;

    while (pos < len)
    {
        while (!(UARTx->LSR& LSR_TRANS_EMPTY));
10000cd2:	41001737          	lui	a4,0x41001
    while (pos < len)
10000cd6:	00b51363          	bne	a0,a1,10000cdc <uart_send.constprop.0+0xc>

        UARTx->THR = ptmp[pos++];
    }
}
10000cda:	8082                	ret
        while (!(UARTx->LSR& LSR_TRANS_EMPTY));
10000cdc:	01475783          	lhu	a5,20(a4) # 41001014 <__StackTop+0x20ffd014>
10000ce0:	0207f793          	andi	a5,a5,32
10000ce4:	dfe5                	beqz	a5,10000cdc <uart_send.constprop.0+0xc>
        UARTx->THR = ptmp[pos++];
10000ce6:	00054783          	lbu	a5,0(a0)
10000cea:	0505                	addi	a0,a0,1
10000cec:	00f71023          	sh	a5,0(a4)
10000cf0:	b7dd                	j	10000cd6 <uart_send.constprop.0+0x6>

10000cf2 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>:
    if(cali_hi != 0xffffffff || cali_lo != 0xffffffff){
10000cf2:	00d67733          	and	a4,a2,a3
10000cf6:	57fd                	li	a5,-1
10000cf8:	02f70e63          	beq	a4,a5,10000d34 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0+0x42>
        volt_lo = ((cali_lo >>  0) & 0xfff)*GPADC_FIX_COEF;
10000cfc:	6785                	lui	a5,0x1
10000cfe:	17fd                	addi	a5,a5,-1 # fff <__STACK_SIZE+0xcff>
        samp_lo = ((cali_lo >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_lo;
10000d00:	4106d713          	srai	a4,a3,0x10
        volt_lo = ((cali_lo >>  0) & 0xfff)*GPADC_FIX_COEF;
10000d04:	8efd                	and	a3,a3,a5
        volt_hi = ((cali_hi >>  0) & 0xfff)*GPADC_FIX_COEF;
10000d06:	8ff1                	and	a5,a5,a2
        samp_hi = ((cali_hi >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_hi;
10000d08:	8641                	srai	a2,a2,0x10
        samp_lo = ((cali_lo >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_lo;
10000d0a:	3ff77713          	andi	a4,a4,1023
        samp_hi = ((cali_hi >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_hi;
10000d0e:	3ff67613          	andi	a2,a2,1023
        samp_lo = ((cali_lo >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_lo;
10000d12:	0722                	slli	a4,a4,0x8
        *a = (volt_hi - volt_lo)*GPADC_CALI_ZOOM/(samp_hi - samp_lo);
10000d14:	8f95                	sub	a5,a5,a3
        samp_hi = ((cali_hi >> 16) & 0x3ff)*GPADC_FIX_COEF + delta_hi;
10000d16:	0622                	slli	a2,a2,0x8
        *a = (volt_hi - volt_lo)*GPADC_CALI_ZOOM/(samp_hi - samp_lo);
10000d18:	8e19                	sub	a2,a2,a4
10000d1a:	07d2                	slli	a5,a5,0x14
10000d1c:	02c7c7b3          	div	a5,a5,a2
        *b = (volt_lo*GPADC_CALI_ZOOM - samp_lo*(*a))/GPADC_FIX_COEF;
10000d20:	06d2                	slli	a3,a3,0x14
10000d22:	02f70733          	mul	a4,a4,a5
        *a = (volt_hi - volt_lo)*GPADC_CALI_ZOOM/(samp_hi - samp_lo);
10000d26:	c11c                	sw	a5,0(a0)
        *b = (volt_lo*GPADC_CALI_ZOOM - samp_lo*(*a))/GPADC_FIX_COEF;
10000d28:	10000793          	li	a5,256
10000d2c:	8e99                	sub	a3,a3,a4
10000d2e:	02f6c6b3          	div	a3,a3,a5
10000d32:	c194                	sw	a3,0(a1)
}
10000d34:	8082                	ret

10000d36 <seq_apply.isra.0>:
static void seq_apply(const seq_step_t *s)
10000d36:	1161                	addi	sp,sp,-8
    uint32_t d = (s->duty == D_ON) ? lit_duty(cfg.on_pct) : s->duty;
10000d38:	67c1                	lui	a5,0x10
static void seq_apply(const seq_step_t *s)
10000d3a:	c022                	sw	s0,0(sp)
10000d3c:	c206                	sw	ra,4(sp)
10000d3e:	20001437          	lui	s0,0x20001
    uint32_t d = (s->duty == D_ON) ? lit_duty(cfg.on_pct) : s->duty;
10000d42:	17fd                	addi	a5,a5,-1 # ffff <driver_gpio.c.c9fe5133+0x1a23>
10000d44:	7ec40413          	addi	s0,s0,2028 # 200017ec <state>
10000d48:	00f51b63          	bne	a0,a5,10000d5e <seq_apply.isra.0+0x28>
10000d4c:	01244783          	lbu	a5,18(s0)
static uint32_t lit_duty(uint8_t pct) { return pct ? (uint32_t)pct * (LIGHT_FULL / 100U) - 1U : 0U; }
10000d50:	4501                	li	a0,0
10000d52:	c791                	beqz	a5,10000d5e <seq_apply.isra.0+0x28>
10000d54:	4779                	li	a4,30
10000d56:	02e787b3          	mul	a5,a5,a4
10000d5a:	fff78513          	addi	a0,a5,-1
    if (s->fade) duty_to(d);
10000d5e:	c989                	beqz	a1,10000d70 <seq_apply.isra.0+0x3a>
10000d60:	32c1                	jal	10000720 <duty_to>
    seq_t = NOW();
10000d62:	441c                	lw	a5,8(s0)
}
10000d64:	4092                	lw	ra,4(sp)
    seq_t = NOW();
10000d66:	38f42e23          	sw	a5,924(s0)
}
10000d6a:	4402                	lw	s0,0(sp)
10000d6c:	0121                	addi	sp,sp,8
10000d6e:	8082                	ret
    else         duty_now(d);
10000d70:	3259                	jal	100006f6 <duty_now>
10000d72:	bfc5                	j	10000d62 <seq_apply.isra.0+0x2c>

10000d74 <lamp_seq_start>:
{
10000d74:	1141                	addi	sp,sp,-16
    seq_kind = kind;
10000d76:	200017b7          	lui	a5,0x20001
{
10000d7a:	c422                	sw	s0,8(sp)
10000d7c:	c226                	sw	s1,4(sp)
    seq_kind = kind;
10000d7e:	7ec78793          	addi	a5,a5,2028 # 200017ec <state>
{
10000d82:	c606                	sw	ra,12(sp)
    seq_kind = kind;
10000d84:	d7c8                	sw	a0,44(a5)
10000d86:	c02a                	sw	a0,0(sp)
    set_state(LAMP_SEQ);
10000d88:	4511                	li	a0,4
    seq_step = first_step;
10000d8a:	3ab78023          	sb	a1,928(a5)
{
10000d8e:	842e                	mv	s0,a1
    set_state(LAMP_SEQ);
10000d90:	b24ff0ef          	jal	100000b4 <set_state>
    if (kind == SEQ_BOOT && first_step == 0) duty_now(LIGHT_FULL * 10 / 100);
10000d94:	4702                	lw	a4,0(sp)
10000d96:	100054b7          	lui	s1,0x10005
10000d9a:	16448493          	addi	s1,s1,356 # 10005164 <x100.1>
10000d9e:	4685                	li	a3,1
10000da0:	23048793          	addi	a5,s1,560
10000da4:	00d71563          	bne	a4,a3,10000dae <lamp_seq_start+0x3a>
10000da8:	c005                	beqz	s0,10000dc8 <lamp_seq_start+0x54>
    if (seq_kind == SEQ_BOOT) { *len = sizeof(k_boot) / sizeof(k_boot[0]); return k_boot; }
10000daa:	21848793          	addi	a5,s1,536
    seq_apply(&tab[first_step]);
10000dae:	40800433          	neg	s0,s0
10000db2:	8819                	andi	s0,s0,6
10000db4:	97a2                	add	a5,a5,s0
}
10000db6:	4422                	lw	s0,8(sp)
10000db8:	40b2                	lw	ra,12(sp)
10000dba:	4492                	lw	s1,4(sp)
    seq_apply(&tab[first_step]);
10000dbc:	0047c583          	lbu	a1,4(a5)
10000dc0:	0007d503          	lhu	a0,0(a5)
}
10000dc4:	0141                	addi	sp,sp,16
    seq_apply(&tab[first_step]);
10000dc6:	bf85                	j	10000d36 <seq_apply.isra.0>
    if (kind == SEQ_BOOT && first_step == 0) duty_now(LIGHT_FULL * 10 / 100);
10000dc8:	12c00513          	li	a0,300
10000dcc:	322d                	jal	100006f6 <duty_now>
    if (seq_kind == SEQ_BOOT) { *len = sizeof(k_boot) / sizeof(k_boot[0]); return k_boot; }
10000dce:	bff1                	j	10000daa <lamp_seq_start+0x36>

10000dd0 <sim_i2c_start>:
    delay_us(5);
}

/* 시작 조건 */
void sim_i2c_start(void)
{
10000dd0:	1171                	addi	sp,sp,-4
10000dd2:	c006                	sw	ra,0(sp)
    sda_release_high();
10000dd4:	3dcd                	jal	10000cc6 <sda_release_high>
    delay_us(1);
10000dd6:	4505                	li	a0,1
10000dd8:	10000097          	auipc	ra,0x10000
10000ddc:	dce080e7          	jalr	-562(ra) # 20000ba6 <delay_us>
    scl_release_high();
10000de0:	3df1                	jal	10000cbc <scl_release_high>
    delay_us(2);
10000de2:	4509                	li	a0,2
10000de4:	10000097          	auipc	ra,0x10000
10000de8:	dc2080e7          	jalr	-574(ra) # 20000ba6 <delay_us>
    sda_output_low();          // SDA Low (SCL High 인 동안)
10000dec:	facff0ef          	jal	10000598 <sda_output_low>
    delay_us(2);
10000df0:	4509                	li	a0,2
10000df2:	10000097          	auipc	ra,0x10000
10000df6:	db4080e7          	jalr	-588(ra) # 20000ba6 <delay_us>
    scl_output_low();          // SCL Low
10000dfa:	f92ff0ef          	jal	1000058c <scl_output_low>
    delay_us(1);
}
10000dfe:	4082                	lw	ra,0(sp)
    delay_us(1);
10000e00:	4505                	li	a0,1
}
10000e02:	0111                	addi	sp,sp,4
    delay_us(1);
10000e04:	10000317          	auipc	t1,0x10000
10000e08:	da230067          	jr	-606(t1) # 20000ba6 <delay_us>

10000e0c <sim_i2c_stop>:

/* 정지 조건 */
void sim_i2c_stop(void)
{
10000e0c:	1171                	addi	sp,sp,-4
10000e0e:	c006                	sw	ra,0(sp)
    sda_output_low();
10000e10:	f88ff0ef          	jal	10000598 <sda_output_low>
    delay_us(1);
10000e14:	4505                	li	a0,1
10000e16:	10000097          	auipc	ra,0x10000
10000e1a:	d90080e7          	jalr	-624(ra) # 20000ba6 <delay_us>
    scl_release_high();        // SCL High
10000e1e:	3d79                	jal	10000cbc <scl_release_high>
    delay_us(2);
10000e20:	4509                	li	a0,2
10000e22:	10000097          	auipc	ra,0x10000
10000e26:	d84080e7          	jalr	-636(ra) # 20000ba6 <delay_us>
    sda_release_high();        // SDA High (SCL High 인 동안)
10000e2a:	3d71                	jal	10000cc6 <sda_release_high>
    delay_us(2);
}
10000e2c:	4082                	lw	ra,0(sp)
    delay_us(2);
10000e2e:	4509                	li	a0,2
}
10000e30:	0111                	addi	sp,sp,4
    delay_us(2);
10000e32:	10000317          	auipc	t1,0x10000
10000e36:	d7430067          	jr	-652(t1) # 20000ba6 <delay_us>

10000e3a <sim_i2c_write_byte>:

/* 바이트 송신 */
bool sim_i2c_write_byte(uint8_t byte)
{
10000e3a:	1151                	addi	sp,sp,-12
10000e3c:	c222                	sw	s0,4(sp)
10000e3e:	c026                	sw	s1,0(sp)
10000e40:	c406                	sw	ra,8(sp)
10000e42:	842a                	mv	s0,a0
    uint8_t bit;
    for (bit = 0; bit < 8; bit++) {
10000e44:	4481                	li	s1,0
        if (byte & 0x80)
10000e46:	01841793          	slli	a5,s0,0x18
10000e4a:	87e1                	srai	a5,a5,0x18
10000e4c:	0807d063          	bgez	a5,10000ecc <sim_i2c_write_byte+0x92>
            sda_release_high();   // 내부 풀업으로 High
10000e50:	3d9d                	jal	10000cc6 <sda_release_high>
        else
            sda_output_low();
        byte <<= 1;
        delay_us(1);
10000e52:	4505                	li	a0,1
10000e54:	10000097          	auipc	ra,0x10000
10000e58:	d52080e7          	jalr	-686(ra) # 20000ba6 <delay_us>
        scl_release_high();       // SCL High, 슬레이브가 샘플링
10000e5c:	3585                	jal	10000cbc <scl_release_high>
        delay_us(2);
10000e5e:	4509                	li	a0,2
10000e60:	10000097          	auipc	ra,0x10000
10000e64:	d46080e7          	jalr	-698(ra) # 20000ba6 <delay_us>
        scl_output_low();
10000e68:	f24ff0ef          	jal	1000058c <scl_output_low>
        delay_us(1);
10000e6c:	4505                	li	a0,1
10000e6e:	10000097          	auipc	ra,0x10000
10000e72:	d38080e7          	jalr	-712(ra) # 20000ba6 <delay_us>
    for (bit = 0; bit < 8; bit++) {
10000e76:	0485                	addi	s1,s1,1
        byte <<= 1;
10000e78:	0406                	slli	s0,s0,0x1
    for (bit = 0; bit < 8; bit++) {
10000e7a:	0ff4f493          	zext.b	s1,s1
10000e7e:	47a1                	li	a5,8
        byte <<= 1;
10000e80:	0ff47413          	zext.b	s0,s0
    for (bit = 0; bit < 8; bit++) {
10000e84:	fcf491e3          	bne	s1,a5,10000e46 <sim_i2c_write_byte+0xc>
    }

    // SDA 를 놓고 ACK 읽기 준비
    sda_release_high();
10000e88:	3d3d                	jal	10000cc6 <sda_release_high>
    delay_us(1);
10000e8a:	4505                	li	a0,1
10000e8c:	10000097          	auipc	ra,0x10000
10000e90:	d1a080e7          	jalr	-742(ra) # 20000ba6 <delay_us>
    scl_release_high();           // SCL 을 High 로 올려 ACK 읽기
10000e94:	3525                	jal	10000cbc <scl_release_high>
    delay_us(2);
10000e96:	4509                	li	a0,2
10000e98:	10000097          	auipc	ra,0x10000
10000e9c:	d0e080e7          	jalr	-754(ra) # 20000ba6 <delay_us>
 *         - 0:
 */
uint8_t gpio_read_bits(uint32_t gpio_bits)
{
	uint8_t ret = 0;
	uint32_t read_gpio_val = GPIO_INOUT->GPIO_I;
10000ea0:	400107b7          	lui	a5,0x40010
10000ea4:	5380                	lw	s0,32(a5)
    return gpio_read_bits(s_sda_mask);
10000ea6:	200027b7          	lui	a5,0x20002
	if(gpio_bits&read_gpio_val)
10000eaa:	b407a783          	lw	a5,-1216(a5) # 20001b40 <s_sda_mask>
10000eae:	8c7d                	and	s0,s0,a5
    uint8_t ack = sda_read();
    scl_output_low();
10000eb0:	edcff0ef          	jal	1000058c <scl_output_low>
    delay_us(1);
10000eb4:	4505                	li	a0,1
10000eb6:	10000097          	auipc	ra,0x10000
10000eba:	cf0080e7          	jalr	-784(ra) # 20000ba6 <delay_us>

    return (ack == GPIO_LOW);     // ACK 는 Low
}
10000ebe:	40a2                	lw	ra,8(sp)
10000ec0:	00143513          	seqz	a0,s0
10000ec4:	4412                	lw	s0,4(sp)
10000ec6:	4482                	lw	s1,0(sp)
10000ec8:	0131                	addi	sp,sp,12
10000eca:	8082                	ret
            sda_output_low();
10000ecc:	eccff0ef          	jal	10000598 <sda_output_low>
10000ed0:	b749                	j	10000e52 <sim_i2c_write_byte+0x18>

10000ed2 <gpadc_channel_Init>:
 * 3. Apply hardware configuration
 * 4. Perform ADC calibration
 * 5. Enable ADC module
 */
void gpadc_channel_Init(GPADC_ChannelTypeDef channel)
{
10000ed2:	1131                	addi	sp,sp,-20
10000ed4:	c622                	sw	s0,12(sp)
10000ed6:	c806                	sw	ra,16(sp)
10000ed8:	c426                	sw	s1,8(sp)
10000eda:	c02a                	sw	a0,0(sp)
    REG_GPADC_LDO_EN |= 0x303; // ldo_en=1
10000edc:	420026b7          	lui	a3,0x42002
10000ee0:	0046c783          	lbu	a5,4(a3) # 42002004 <__StackTop+0x21ffe004>
    reg_val = REG_GPADC_LDO_VC;
10000ee4:	40080737          	lui	a4,0x40080
10000ee8:	10470713          	addi	a4,a4,260 # 40080104 <__StackTop+0x2007c104>
10000eec:	0037e793          	ori	a5,a5,3
    REG_GPADC_LDO_EN |= 0x303; // ldo_en=1
10000ef0:	00f68223          	sb	a5,4(a3)
    reg_val = REG_GPADC_LDO_VC;
10000ef4:	431c                	lw	a5,0(a4)
    reg_val &= ~(0x1f << 8);
10000ef6:	7679                	lui	a2,0xffffe
10000ef8:	0ff60613          	addi	a2,a2,255 # ffffe0ff <__StackTop+0xdfffa0ff>
10000efc:	8ff1                	and	a5,a5,a2
    reg_val |= (0x06 << 8);
10000efe:	6007e793          	ori	a5,a5,1536
	if(g_gpadc_stat)return;
10000f02:	20001437          	lui	s0,0x20001
	REG_GPADC_LDO_VC = reg_val; // adda vc 0.95V
10000f06:	c31c                	sw	a5,0(a4)
	if(g_gpadc_stat)return;
10000f08:	7ec40413          	addi	s0,s0,2028 # 200017ec <state>
10000f0c:	3a144783          	lbu	a5,929(s0)
10000f10:	14079d63          	bnez	a5,1000106a <gpadc_channel_Init+0x198>
	REG_WRT(0x4000006C,0x3);
10000f14:	400004b7          	lui	s1,0x40000
10000f18:	460d                	li	a2,3
10000f1a:	d4f0                	sw	a2,108(s1)
    REG_WRT_BITS(0x42002008, 5, 0, 0x1E);
10000f1c:	4698                	lw	a4,8(a3)
10000f1e:	fc077713          	andi	a4,a4,-64
10000f22:	01e76713          	ori	a4,a4,30
10000f26:	c698                	sw	a4,8(a3)
	REG_WRT(0x40000050,0x1);
10000f28:	4705                	li	a4,1
	delay_us(1); //Tpens 1us
10000f2a:	853a                	mv	a0,a4
	REG_WRT(0x40000050,0x1);
10000f2c:	c8b8                	sw	a4,80(s1)
	delay_us(1); //Tpens 1us
10000f2e:	10000097          	auipc	ra,0x10000
10000f32:	c78080e7          	jalr	-904(ra) # 20000ba6 <delay_us>
	REG_WRT(0x40000050,0x3);
10000f36:	460d                	li	a2,3
10000f38:	c8b0                	sw	a2,80(s1)
	delay_us(5); //Tpls 5us
10000f3a:	4515                	li	a0,5
10000f3c:	10000097          	auipc	ra,0x10000
10000f40:	c6a080e7          	jalr	-918(ra) # 20000ba6 <delay_us>
	REG_WRT(0x40000050,0x7);
10000f44:	469d                	li	a3,7
	delay_us(1); //Tpls 5us
10000f46:	4705                	li	a4,1
10000f48:	853a                	mv	a0,a4
	REG_WRT(0x40000050,0x7);
10000f4a:	c8b4                	sw	a3,80(s1)
	delay_us(1); //Tpls 5us
10000f4c:	10000097          	auipc	ra,0x10000
10000f50:	c5a080e7          	jalr	-934(ra) # 20000ba6 <delay_us>
	REG_WRT(0x40000050,0xF);
10000f54:	473d                	li	a4,15
10000f56:	c8b8                	sw	a4,80(s1)
	delay_us(6); //Tpls 5us
10000f58:	4519                	li	a0,6
10000f5a:	10000097          	auipc	ra,0x10000
10000f5e:	c4c080e7          	jalr	-948(ra) # 20000ba6 <delay_us>
    t = *(volatile int *)(0x1f803f30);
10000f62:	1f8047b7          	lui	a5,0x1f804
10000f66:	f307a783          	lw	a5,-208(a5) # 1f803f30 <__etext+0xf7fe62c>
    if(t == 0xffffffff)
10000f6a:	577d                	li	a4,-1
    t = *(volatile int *)(0x1f803f30);
10000f6c:	c23e                	sw	a5,4(sp)
    if(t == 0xffffffff)
10000f6e:	16e78663          	beq	a5,a4,100010da <gpadc_channel_Init+0x208>
    p = 0;
10000f72:	4601                	li	a2,0
        for(j=0; j<8; j++)
10000f74:	4701                	li	a4,0
            p ^= (((*(q+i))>>j) & 1);
10000f76:	0ff7f313          	zext.b	t1,a5
        for(j=0; j<8; j++)
10000f7a:	4521                	li	a0,8
            p ^= (((*(q+i))>>j) & 1);
10000f7c:	40e356b3          	sra	a3,t1,a4
10000f80:	8a85                	andi	a3,a3,1
        for(j=0; j<8; j++)
10000f82:	0705                	addi	a4,a4,1
10000f84:	85b2                	mv	a1,a2
            p ^= (((*(q+i))>>j) & 1);
10000f86:	8e35                	xor	a2,a2,a3
        for(j=0; j<8; j++)
10000f88:	fea71ae3          	bne	a4,a0,10000f7c <gpadc_channel_Init+0xaa>
            rfbg = 12;
10000f8c:	4731                	li	a4,12
        if(otp_check_parity((uint8_t *)(t1 + 0), 1))
10000f8e:	00d58463          	beq	a1,a3,10000f96 <gpadc_channel_Init+0xc4>
            rfbg = (t >> 0) & 0xf;
10000f92:	00f7f713          	andi	a4,a5,15
            p ^= (((*(q+i))>>j) & 1);
10000f96:	00614283          	lbu	t0,6(sp)
    p = 0;
10000f9a:	4581                	li	a1,0
        for(j=0; j<8; j++)
10000f9c:	4681                	li	a3,0
10000f9e:	4321                	li	t1,8
            p ^= (((*(q+i))>>j) & 1);
10000fa0:	40d2d633          	sra	a2,t0,a3
10000fa4:	8a05                	andi	a2,a2,1
        for(j=0; j<8; j++)
10000fa6:	0685                	addi	a3,a3,1
10000fa8:	852e                	mv	a0,a1
            p ^= (((*(q+i))>>j) & 1);
10000faa:	8db1                	xor	a1,a1,a2
        for(j=0; j<8; j++)
10000fac:	fe669ae3          	bne	a3,t1,10000fa0 <gpadc_channel_Init+0xce>
            aonbg = 0;
10000fb0:	4681                	li	a3,0
        if(otp_check_parity((uint8_t *)(t1 + 2), 1))
10000fb2:	00c50563          	beq	a0,a2,10000fbc <gpadc_channel_Init+0xea>
            aonbg = (t >> 16) & 0xf;
10000fb6:	87c1                	srai	a5,a5,0x10
10000fb8:	00f7f693          	andi	a3,a5,15
    t = *(volatile int*)(0x42002008);
10000fbc:	42002637          	lui	a2,0x42002
10000fc0:	461c                	lw	a5,8(a2)
    t &= (~(0xf<<27));
10000fc2:	880005b7          	lui	a1,0x88000
10000fc6:	15fd                	addi	a1,a1,-1 # 87ffffff <__StackTop+0x67ffbfff>
10000fc8:	8fed                	and	a5,a5,a1
    t |= (rfbg << 27);
10000fca:	076e                	slli	a4,a4,0x1b
10000fcc:	8fd9                	or	a5,a5,a4
10000fce:	c23e                	sw	a5,4(sp)
    *(volatile int*)(0x42002008) = t;
10000fd0:	c61c                	sw	a5,8(a2)
    t = *(volatile int*)(0x42002008);
10000fd2:	461c                	lw	a5,8(a2)
    t = *(volatile int*)(0x40080104);
10000fd4:	40080737          	lui	a4,0x40080
10000fd8:	10470713          	addi	a4,a4,260 # 40080104 <__StackTop+0x2007c104>
    t >>= 27;
10000fdc:	87ed                	srai	a5,a5,0x1b
    t &= 0xf;
10000fde:	8bbd                	andi	a5,a5,15
10000fe0:	c23e                	sw	a5,4(sp)
    t = *(volatile int*)(0x40080104);
10000fe2:	431c                	lw	a5,0(a4)
    t &= (~(0xf<<14));
10000fe4:	fffc4637          	lui	a2,0xfffc4
10000fe8:	167d                	addi	a2,a2,-1 # fffc3fff <__StackTop+0xdffbffff>
10000fea:	8ff1                	and	a5,a5,a2
    t |= (aonbg << 14);
10000fec:	06ba                	slli	a3,a3,0xe
10000fee:	8fd5                	or	a5,a5,a3
10000ff0:	c23e                	sw	a5,4(sp)
    *(volatile int*)(0x40080104) = t;
10000ff2:	c31c                	sw	a5,0(a4)
    t = *(volatile int*)(0x40080104);
10000ff4:	431c                	lw	a5,0(a4)
	stasus = gpadc_InternalCalibrationOneRange(&g_gpadc_div1_a, &g_gpadc_div1_b, GPADC_OTP_CALI_DIV1_HIGH, GPADC_OTP_CALI_DIV1_LOW, GPADC_CALI_DIV1_DELTA_HI, GPADC_CALI_DIV1_DELTA_LO);
10000ff6:	38040593          	addi	a1,s0,896
10000ffa:	1f8047b7          	lui	a5,0x1f804
10000ffe:	f3c7a603          	lw	a2,-196(a5) # 1f803f3c <__etext+0xf7fe638>
10001002:	f407a683          	lw	a3,-192(a5)
10001006:	37c40513          	addi	a0,s0,892
1000100a:	31e5                	jal	10000cf2 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_div2_a, &g_gpadc_div2_b, GPADC_OTP_CALI_DIV2_HIGH, GPADC_OTP_CALI_DIV2_LOW, GPADC_CALI_DIV2_DELTA_HI, GPADC_CALI_DIV2_DELTA_LO);
1000100c:	1f8047b7          	lui	a5,0x1f804
10001010:	f447a603          	lw	a2,-188(a5) # 1f803f44 <__etext+0xf7fe640>
10001014:	f487a683          	lw	a3,-184(a5)
10001018:	38840593          	addi	a1,s0,904
1000101c:	38440513          	addi	a0,s0,900
10001020:	39c9                	jal	10000cf2 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_div3_a, &g_gpadc_div3_b, GPADC_OTP_CALI_DIV3_HIGH, GPADC_OTP_CALI_DIV3_LOW, GPADC_CALI_DIV3_DELTA_HI, GPADC_CALI_DIV3_DELTA_LO);
10001022:	1f8047b7          	lui	a5,0x1f804
10001026:	f4c7a603          	lw	a2,-180(a5) # 1f803f4c <__etext+0xf7fe648>
1000102a:	f507a683          	lw	a3,-176(a5)
1000102e:	39040593          	addi	a1,s0,912
10001032:	38c40513          	addi	a0,s0,908
10001036:	3975                	jal	10000cf2 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_div4_a, &g_gpadc_div4_b, GPADC_OTP_CALI_DIV4_HIGH, GPADC_OTP_CALI_DIV4_LOW, GPADC_CALI_DIV4_DELTA_HI, GPADC_CALI_DIV4_DELTA_LO);
10001038:	1f8047b7          	lui	a5,0x1f804
1000103c:	f547a603          	lw	a2,-172(a5) # 1f803f54 <__etext+0xf7fe650>
10001040:	f587a683          	lw	a3,-168(a5)
10001044:	39840593          	addi	a1,s0,920
10001048:	39440513          	addi	a0,s0,916
1000104c:	315d                	jal	10000cf2 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_vbat_a, &g_gpadc_vbat_b, GPADC_OTP_CALI_VBAT_HIGH, GPADC_OTP_CALI_VBAT_LOW, GPADC_CALI_VBAT_DELTA_HI, GPADC_CALI_VBAT_DELTA_LO);
1000104e:	1f8047b7          	lui	a5,0x1f804
10001052:	f707a603          	lw	a2,-144(a5) # 1f803f70 <__etext+0xf7fe66c>
10001056:	f747a683          	lw	a3,-140(a5)
1000105a:	37440593          	addi	a1,s0,884
1000105e:	37040513          	addi	a0,s0,880
10001062:	3941                	jal	10000cf2 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    g_gpadc_stat = 1;
10001064:	4785                	li	a5,1
10001066:	3af400a3          	sb	a5,929(s0)
	*(volatile int *)(0x40000028) |= (1<<15);
1000106a:	40000737          	lui	a4,0x40000
1000106e:	571c                	lw	a5,40(a4)
10001070:	66a1                	lui	a3,0x8
    t &= (~(0x1f<<8));
10001072:	7679                	lui	a2,0xffffe
	*(volatile int *)(0x40000028) |= (1<<15);
10001074:	8fd5                	or	a5,a5,a3
10001076:	d71c                	sw	a5,40(a4)
                                    (GPADC_InitStruct->GPADC_NegativeInputChannel << 4) |
10001078:	4702                	lw	a4,0(sp)
1000107a:	679d                	lui	a5,0x7
1000107c:	88078793          	addi	a5,a5,-1920 # 6880 <remote.c.8b4f8094+0x124>
10001080:	00f764b3          	or	s1,a4,a5
10001084:	04c2                	slli	s1,s1,0x10
        GPADC_ANA->GPADC_CTRL =     (GPADC_InitStruct->GPADC_InputDivide << 13)         |
10001086:	400407b7          	lui	a5,0x40040
                                    (GPADC_InitStruct->GPADC_NegativeInputChannel << 4) |
1000108a:	80c1                	srli	s1,s1,0x10
        GPADC_ANA->GPADC_CTRL =     (GPADC_InitStruct->GPADC_InputDivide << 13)         |
1000108c:	00979223          	sh	s1,4(a5) # 40040004 <__StackTop+0x2003c004>
    GPADC_DIG->GPADC_ACTION =   (GPADC_InitStruct->GPADC_AverageWindow << 12)       |
10001090:	671d                	lui	a4,0x7
10001092:	d3b8                	sw	a4,96(a5)
    GPADC_DIG->GPADC_CLK_CTRL = (GPADC_InitStruct->GPADC_ClkDivide << 8)            |
10001094:	30e00713          	li	a4,782
10001098:	dbb8                	sw	a4,112(a5)
    *(volatile int *)(0x42002004) |= 0x301;
1000109a:	420026b7          	lui	a3,0x42002
1000109e:	42d8                	lw	a4,4(a3)
    t &= (~(0x1f<<8));
100010a0:	0ff60613          	addi	a2,a2,255 # ffffe0ff <__StackTop+0xdfffa0ff>
    GPADC_InitStruct.GPADC_AverageWindow = GPADC_AVG_NUM_128;
    GPADC_InitStruct.GPADC_ContinueMode = DISABLE;
	gpadc_start_calibration();
    gpadc_init(&GPADC_InitStruct);
    gpadc_cmd(ENABLE); // enable
}
100010a4:	40c2                	lw	ra,16(sp)
    *(volatile int *)(0x42002004) |= 0x301;
100010a6:	30176713          	ori	a4,a4,769
100010aa:	c2d8                	sw	a4,4(a3)
    t = *(volatile int*)(0x40080104);
100010ac:	400806b7          	lui	a3,0x40080
100010b0:	10468693          	addi	a3,a3,260 # 40080104 <__StackTop+0x2007c104>
100010b4:	4298                	lw	a4,0(a3)
}
100010b6:	4432                	lw	s0,12(sp)
100010b8:	44a2                	lw	s1,8(sp)
    t &= (~(0x1f<<8));
100010ba:	8f71                	and	a4,a4,a2
    t |= (6 << 8);
100010bc:	60076713          	ori	a4,a4,1536
    *(volatile int*)(0x40080104) = t;
100010c0:	c298                	sw	a4,0(a3)
        GPADC_ANA->GPADC_EN |= (uint32_t)(ENABLE << 1);
100010c2:	0007c703          	lbu	a4,0(a5)
100010c6:	00276713          	ori	a4,a4,2
100010ca:	00e78023          	sb	a4,0(a5)
        GPADC_DIG->GPADC_ACTION |= (uint32_t)(ENABLE << 1);
100010ce:	53b8                	lw	a4,96(a5)
100010d0:	00276713          	ori	a4,a4,2
100010d4:	d3b8                	sw	a4,96(a5)
}
100010d6:	0151                	addi	sp,sp,20
100010d8:	8082                	ret
        aonbg = 2;
100010da:	4689                	li	a3,2
        rfbg = 10;
100010dc:	4729                	li	a4,10
100010de:	bdf9                	j	10000fbc <gpadc_channel_Init+0xea>

100010e0 <settings_save>:
        settings_save();
    }
}

void settings_save(void)
{
100010e0:	1141                	addi	sp,sp,-16
100010e2:	c226                	sw	s1,4(sp)
    uint32_t magic = SETTINGS_MAGIC;
100010e4:	a5a5a7b7          	lui	a5,0xa5a5a
    /* 같은 내용이면 쓰지 않음 (섹터를 지우는 동안에는 인터럽트가 밀림) */
    if (saved_valid && memcmp(&saved, &cfg, sizeof(cfg)) == 0) return;
100010e8:	200014b7          	lui	s1,0x20001
{
100010ec:	c422                	sw	s0,8(sp)
    uint32_t magic = SETTINGS_MAGIC;
100010ee:	5a578793          	addi	a5,a5,1445 # a5a5a5a5 <__StackTop+0x85a565a5>
{
100010f2:	c606                	sw	ra,12(sp)
    if (saved_valid && memcmp(&saved, &cfg, sizeof(cfg)) == 0) return;
100010f4:	7ec48493          	addi	s1,s1,2028 # 200017ec <state>
    uint32_t magic = SETTINGS_MAGIC;
100010f8:	c03e                	sw	a5,0(sp)
    if (saved_valid && memcmp(&saved, &cfg, sizeof(cfg)) == 0) return;
100010fa:	3a24c783          	lbu	a5,930(s1)
100010fe:	200015b7          	lui	a1,0x20001
10001102:	20002437          	lui	s0,0x20002
10001106:	7fc58593          	addi	a1,a1,2044 # 200017fc <cfg>
1000110a:	b9040413          	addi	s0,s0,-1136 # 20001b90 <saved>
1000110e:	cb91                	beqz	a5,10001122 <settings_save+0x42>
10001110:	4651                	li	a2,20
10001112:	8522                	mv	a0,s0
10001114:	74b030ef          	jal	1000505e <memcmp>
10001118:	200017b7          	lui	a5,0x20001
1000111c:	7fc78593          	addi	a1,a5,2044 # 200017fc <cfg>
10001120:	cd0d                	beqz	a0,1000115a <settings_save+0x7a>
    saved = cfg;
10001122:	4651                	li	a2,20
10001124:	8522                	mv	a0,s0
10001126:	723030ef          	jal	10005048 <memcpy>
    saved_valid = 1;
1000112a:	4785                	li	a5,1
1000112c:	3af48123          	sb	a5,930(s1)
    flash_sector_erase(SETTINGS_ADDR);
10001130:	0ffff097          	auipc	ra,0xffff
10001134:	6fe080e7          	jalr	1790(ra) # 2000082e <flash_sector_erase.constprop.0>
    flash_write(SETTINGS_ADDR, (uint8_t *)&magic, sizeof(magic));
10001138:	4611                	li	a2,4
1000113a:	858a                	mv	a1,sp
1000113c:	1003c537          	lui	a0,0x1003c
10001140:	0ffff097          	auipc	ra,0xffff
10001144:	7f4080e7          	jalr	2036(ra) # 20000934 <flash_write>
    flash_write(SETTINGS_ADDR + sizeof(magic), (uint8_t *)&saved, sizeof(saved));
10001148:	1003c537          	lui	a0,0x1003c
1000114c:	4651                	li	a2,20
1000114e:	85a2                	mv	a1,s0
10001150:	0511                	addi	a0,a0,4 # 1003c004 <__etext+0x36700>
10001152:	0ffff097          	auipc	ra,0xffff
10001156:	7e2080e7          	jalr	2018(ra) # 20000934 <flash_write>
}
1000115a:	40b2                	lw	ra,12(sp)
1000115c:	4422                	lw	s0,8(sp)
1000115e:	4492                	lw	s1,4(sp)
10001160:	0141                	addi	sp,sp,16
10001162:	8082                	ret

10001164 <brightness_step>:
{
10001164:	1161                	addi	sp,sp,-8
10001166:	c022                	sw	s0,0(sp)
    uint8_t *p = (cfg.mode == MODE_MANUAL) ? &cfg.manual_pct : &cfg.on_pct;
10001168:	20001437          	lui	s0,0x20001
{
1000116c:	c206                	sw	ra,4(sp)
    uint8_t *p = (cfg.mode == MODE_MANUAL) ? &cfg.manual_pct : &cfg.on_pct;
1000116e:	7ec40413          	addi	s0,s0,2028 # 200017ec <state>
10001172:	01044783          	lbu	a5,16(s0)
10001176:	e3a9                	bnez	a5,100011b8 <brightness_step+0x54>
10001178:	02344783          	lbu	a5,35(s0)
1000117c:	02340713          	addi	a4,s0,35
    if (up) v = (v + BRIGHT_STEP_PCT > 100U) ? 100U : v + BRIGHT_STEP_PCT;
10001180:	c129                	beqz	a0,100011c2 <brightness_step+0x5e>
10001182:	0795                	addi	a5,a5,5
10001184:	06400693          	li	a3,100
10001188:	00f6f363          	bgeu	a3,a5,1000118e <brightness_step+0x2a>
1000118c:	87b6                	mv	a5,a3
    *p = (uint8_t)v;
1000118e:	00f70023          	sb	a5,0(a4) # 7000 <group.c.04573ab5+0xca>
    settings_save();
10001192:	37b9                	jal	100010e0 <settings_save>
    if (state == LAMP_MANUAL)  duty_to(lit_duty(cfg.manual_pct));
10001194:	401c                	lw	a5,0(s0)
10001196:	4705                	li	a4,1
10001198:	02e79b63          	bne	a5,a4,100011ce <brightness_step+0x6a>
1000119c:	02344783          	lbu	a5,35(s0)
static uint32_t lit_duty(uint8_t pct) { return pct ? (uint32_t)pct * (LIGHT_FULL / 100U) - 1U : 0U; }
100011a0:	4501                	li	a0,0
100011a2:	c791                	beqz	a5,100011ae <brightness_step+0x4a>
100011a4:	4779                	li	a4,30
100011a6:	02e787b3          	mul	a5,a5,a4
100011aa:	fff78513          	addi	a0,a5,-1
}
100011ae:	4402                	lw	s0,0(sp)
100011b0:	4092                	lw	ra,4(sp)
100011b2:	0121                	addi	sp,sp,8
    else if (state == LAMP_ON) duty_to(lit_duty(cfg.on_pct));
100011b4:	d6cff06f          	j	10000720 <duty_to>
    uint8_t *p = (cfg.mode == MODE_MANUAL) ? &cfg.manual_pct : &cfg.on_pct;
100011b8:	01244783          	lbu	a5,18(s0)
100011bc:	01240713          	addi	a4,s0,18
100011c0:	b7c1                	j	10001180 <brightness_step+0x1c>
    else    v = (v < BRIGHT_MIN_PCT + BRIGHT_STEP_PCT) ? BRIGHT_MIN_PCT : v - BRIGHT_STEP_PCT;
100011c2:	46bd                	li	a3,15
100011c4:	00d7f363          	bgeu	a5,a3,100011ca <brightness_step+0x66>
100011c8:	87b6                	mv	a5,a3
100011ca:	17ed                	addi	a5,a5,-5
100011cc:	b7c9                	j	1000118e <brightness_step+0x2a>
100011ce:	4709                	li	a4,2
100011d0:	00e79563          	bne	a5,a4,100011da <brightness_step+0x76>
100011d4:	01244783          	lbu	a5,18(s0)
100011d8:	b7e1                	j	100011a0 <brightness_step+0x3c>
}
100011da:	4092                	lw	ra,4(sp)
100011dc:	4402                	lw	s0,0(sp)
100011de:	0121                	addi	sp,sp,8
100011e0:	8082                	ret

100011e2 <key_apply>:
    switch (key) {
100011e2:	47fd                	li	a5,31
100011e4:	22a7ef63          	bltu	a5,a0,10001422 <key_apply+0x240>
100011e8:	100057b7          	lui	a5,0x10005
100011ec:	08478793          	addi	a5,a5,132 # 10005084 <memcmp+0x26>
100011f0:	050a                	slli	a0,a0,0x2
100011f2:	953e                	add	a0,a0,a5
100011f4:	411c                	lw	a5,0(a0)
100011f6:	8782                	jr	a5
    case 0x00: cfg.group = 1; relay = 0; break;
100011f8:	200027b7          	lui	a5,0x20002
100011fc:	4705                	li	a4,1
    case 0x01: cfg.group = 2; relay = 0; break;
100011fe:	80e78723          	sb	a4,-2034(a5) # 2000180e <cfg+0x12>
    case 0x00: cfg.group = 1; relay = 0; break;
10001202:	4501                	li	a0,0
{
10001204:	1161                	addi	sp,sp,-8
10001206:	c206                	sw	ra,4(sp)
10001208:	c02a                	sw	a0,0(sp)
    settings_save();
1000120a:	3dd9                	jal	100010e0 <settings_save>
}
1000120c:	4092                	lw	ra,4(sp)
    return relay;
1000120e:	4502                	lw	a0,0(sp)
}
10001210:	0121                	addi	sp,sp,8
10001212:	8082                	ret
    case 0x01: cfg.group = 2; relay = 0; break;
10001214:	200027b7          	lui	a5,0x20002
10001218:	4709                	li	a4,2
1000121a:	b7d5                	j	100011fe <key_apply+0x1c>
    case 0x04: cfg.group = 3; relay = 0; break;
1000121c:	200027b7          	lui	a5,0x20002
10001220:	470d                	li	a4,3
10001222:	bff1                	j	100011fe <key_apply+0x1c>
    case 0x05: cfg.group = 4; relay = 0; break;
10001224:	200027b7          	lui	a5,0x20002
10001228:	4711                	li	a4,4
1000122a:	bfd1                	j	100011fe <key_apply+0x1c>
        cfg.on_pct = ON_PCT_KEY_02;
1000122c:	200017b7          	lui	a5,0x20001
10001230:	06400713          	li	a4,100
10001234:	7ec78793          	addi	a5,a5,2028 # 200017ec <state>
10001238:	00e78923          	sb	a4,18(a5)
        if (press == PRESS_LONG) cfg.flags |= FL_FADE;
1000123c:	4709                	li	a4,2
1000123e:	00e59863          	bne	a1,a4,1000124e <key_apply+0x6c>
10001242:	0117c703          	lbu	a4,17(a5)
10001246:	04076713          	ori	a4,a4,64
1000124a:	00e788a3          	sb	a4,17(a5)
    uint8_t relay = 1;
1000124e:	4505                	li	a0,1
10001250:	bf55                	j	10001204 <key_apply+0x22>
        cfg.on_pct = ON_PCT_KEY_06;
10001252:	200017b7          	lui	a5,0x20001
10001256:	03200713          	li	a4,50
1000125a:	7ec78793          	addi	a5,a5,2028 # 200017ec <state>
1000125e:	00e78923          	sb	a4,18(a5)
        if (press == PRESS_LONG) cfg.flags &= (uint8_t)~FL_FADE;
10001262:	4709                	li	a4,2
10001264:	fee595e3          	bne	a1,a4,1000124e <key_apply+0x6c>
10001268:	0117c703          	lbu	a4,17(a5)
1000126c:	fbf77713          	andi	a4,a4,-65
10001270:	bfe9                	j	1000124a <key_apply+0x68>
    case 0x08: cfg.sens = SENS_KEY_08; break;
10001272:	67d1                	lui	a5,0x14
10001274:	20002737          	lui	a4,0x20002
10001278:	88078793          	addi	a5,a5,-1920 # 13880 <driver_timer.c.dcd8aa74+0x13c7>
    case 0x0D: cfg.sens = (press == PRESS_LONG) ? SENS_KEY_0D_LONG : SENS_KEY_0D; break;
1000127c:	80f72023          	sw	a5,-2048(a4) # 20001800 <cfg+0x4>
10001280:	b7f9                	j	1000124e <key_apply+0x6c>
    case 0x09: cfg.sens = SENS_KEY_09; break;
10001282:	67bd                	lui	a5,0xf
10001284:	20002737          	lui	a4,0x20002
10001288:	a6078793          	addi	a5,a5,-1440 # ea60 <driver_gpio.c.c9fe5133+0x484>
1000128c:	bfc5                	j	1000127c <key_apply+0x9a>
    case 0x0C: cfg.sens = SENS_KEY_0C; break;
1000128e:	679d                	lui	a5,0x7
10001290:	20002737          	lui	a4,0x20002
10001294:	53078793          	addi	a5,a5,1328 # 7530 <group.c.04573ab5+0x5fa>
10001298:	b7d5                	j	1000127c <key_apply+0x9a>
    case 0x0D: cfg.sens = (press == PRESS_LONG) ? SENS_KEY_0D_LONG : SENS_KEY_0D; break;
1000129a:	4789                	li	a5,2
1000129c:	00f59863          	bne	a1,a5,100012ac <key_apply+0xca>
100012a0:	6795                	lui	a5,0x5
100012a2:	e2078793          	addi	a5,a5,-480 # 4e20 <__RAM_SIZE+0xe20>
100012a6:	20002737          	lui	a4,0x20002
100012aa:	bfc9                	j	1000127c <key_apply+0x9a>
100012ac:	6799                	lui	a5,0x6
100012ae:	1a878793          	addi	a5,a5,424 # 61a8 <lamp.c.70859a18+0x18c>
100012b2:	bfd5                	j	100012a6 <key_apply+0xc4>
    case 0x0A: cfg.standby_pct = STANDBY_PCT_KEY_0A; break;
100012b4:	200017b7          	lui	a5,0x20001
100012b8:	7e078fa3          	sb	zero,2047(a5) # 200017ff <cfg+0x3>
100012bc:	bf49                	j	1000124e <key_apply+0x6c>
    case 0x0B: cfg.standby_pct = STANDBY_PCT_KEY_0B; break;
100012be:	200017b7          	lui	a5,0x20001
100012c2:	4729                	li	a4,10
    case 0x0F: cfg.standby_pct = STANDBY_PCT_KEY_0F; break;
100012c4:	7ee78fa3          	sb	a4,2047(a5) # 200017ff <cfg+0x3>
100012c8:	b759                	j	1000124e <key_apply+0x6c>
    case 0x0E: cfg.standby_pct = STANDBY_PCT_KEY_0E; break;
100012ca:	200017b7          	lui	a5,0x20001
100012ce:	4751                	li	a4,20
100012d0:	bfd5                	j	100012c4 <key_apply+0xe2>
    case 0x0F: cfg.standby_pct = STANDBY_PCT_KEY_0F; break;
100012d2:	200017b7          	lui	a5,0x20001
100012d6:	4779                	li	a4,30
100012d8:	b7f5                	j	100012c4 <key_apply+0xe2>
    if (press == PRESS_SHORT)     cfg.hold_ms = short_s * 1000U;
100012da:	4785                	li	a5,1
100012dc:	00f59a63          	bne	a1,a5,100012f0 <key_apply+0x10e>
100012e0:	6789                	lui	a5,0x2
100012e2:	20002737          	lui	a4,0x20002
100012e6:	71078793          	addi	a5,a5,1808 # 2710 <__STACK_SIZE+0x2410>
    else if (press == PRESS_LONG) cfg.hold_ms = long_s * 1000U;
100012ea:	80f72223          	sw	a5,-2044(a4) # 20001804 <cfg+0x8>
100012ee:	b785                	j	1000124e <key_apply+0x6c>
100012f0:	4789                	li	a5,2
100012f2:	f4f59ee3          	bne	a1,a5,1000124e <key_apply+0x6c>
100012f6:	200027b7          	lui	a5,0x20002
100012fa:	7d000713          	li	a4,2000
100012fe:	80e7a223          	sw	a4,-2044(a5) # 20001804 <cfg+0x8>
10001302:	b7b1                	j	1000124e <key_apply+0x6c>
    if (press == PRESS_SHORT)     cfg.hold_ms = short_s * 1000U;
10001304:	4785                	li	a5,1
10001306:	00f59863          	bne	a1,a5,10001316 <key_apply+0x134>
1000130a:	6795                	lui	a5,0x5
1000130c:	20002737          	lui	a4,0x20002
10001310:	e2078793          	addi	a5,a5,-480 # 4e20 <__RAM_SIZE+0xe20>
10001314:	bfd9                	j	100012ea <key_apply+0x108>
    else if (press == PRESS_LONG) cfg.hold_ms = long_s * 1000U;
10001316:	4789                	li	a5,2
10001318:	f2f59be3          	bne	a1,a5,1000124e <key_apply+0x6c>
1000131c:	0002c7b7          	lui	a5,0x2c
10001320:	20002737          	lui	a4,0x20002
10001324:	f2078793          	addi	a5,a5,-224 # 2bf20 <hal_clock.c.004ce809+0x12e82>
10001328:	b7c9                	j	100012ea <key_apply+0x108>
    if (press == PRESS_SHORT)     cfg.hold_ms = short_s * 1000U;
1000132a:	4785                	li	a5,1
1000132c:	00f59863          	bne	a1,a5,1000133c <key_apply+0x15a>
10001330:	679d                	lui	a5,0x7
10001332:	20002737          	lui	a4,0x20002
10001336:	53078793          	addi	a5,a5,1328 # 7530 <group.c.04573ab5+0x5fa>
1000133a:	bf45                	j	100012ea <key_apply+0x108>
    else if (press == PRESS_LONG) cfg.hold_ms = long_s * 1000U;
1000133c:	4789                	li	a5,2
1000133e:	f0f598e3          	bne	a1,a5,1000124e <key_apply+0x6c>
10001342:	000497b7          	lui	a5,0x49
10001346:	20002737          	lui	a4,0x20002
1000134a:	3e078793          	addi	a5,a5,992 # 493e0 <__ROM_SIZE+0x93e0>
1000134e:	bf71                	j	100012ea <key_apply+0x108>
    if (press == PRESS_SHORT)     cfg.hold_ms = short_s * 1000U;
10001350:	4785                	li	a5,1
10001352:	00f59863          	bne	a1,a5,10001362 <key_apply+0x180>
10001356:	67bd                	lui	a5,0xf
10001358:	20002737          	lui	a4,0x20002
1000135c:	a6078793          	addi	a5,a5,-1440 # ea60 <driver_gpio.c.c9fe5133+0x484>
10001360:	b769                	j	100012ea <key_apply+0x108>
    else if (press == PRESS_LONG) cfg.hold_ms = long_s * 1000U;
10001362:	4789                	li	a5,2
10001364:	eef595e3          	bne	a1,a5,1000124e <key_apply+0x6c>
10001368:	000927b7          	lui	a5,0x92
1000136c:	20002737          	lui	a4,0x20002
10001370:	7c078793          	addi	a5,a5,1984 # 927c0 <__ROM_SIZE+0x527c0>
10001374:	bf9d                	j	100012ea <key_apply+0x108>
    case 0x12: cfg.lux_mv = LUX_KEY_12; break;
10001376:	6785                	lui	a5,0x1
10001378:	20002737          	lui	a4,0x20002
1000137c:	ba478793          	addi	a5,a5,-1116 # ba4 <__STACK_SIZE+0x8a4>
    case 0x16: cfg.lux_mv = LUX_KEY_16; break;
10001380:	80f71623          	sh	a5,-2036(a4) # 2000180c <cfg+0x10>
10001384:	b5e9                	j	1000124e <key_apply+0x6c>
    case 0x13: cfg.lux_mv = LUX_KEY_13; break;
10001386:	6785                	lui	a5,0x1
10001388:	20002737          	lui	a4,0x20002
1000138c:	c3078793          	addi	a5,a5,-976 # c30 <__STACK_SIZE+0x930>
10001390:	bfc5                	j	10001380 <key_apply+0x19e>
    case 0x16: cfg.lux_mv = LUX_KEY_16; break;
10001392:	6785                	lui	a5,0x1
10001394:	20002737          	lui	a4,0x20002
10001398:	9f678793          	addi	a5,a5,-1546 # 9f6 <__STACK_SIZE+0x6f6>
1000139c:	b7d5                	j	10001380 <key_apply+0x19e>
    case 0x17: cfg.lux_mv = LUX_KEY_17; break;
1000139e:	200027b7          	lui	a5,0x20002
100013a2:	80079623          	sh	zero,-2036(a5) # 2000180c <cfg+0x10>
100013a6:	b565                	j	1000124e <key_apply+0x6c>
        cfg.mode = MODE_MANUAL;
100013a8:	200017b7          	lui	a5,0x20001
100013ac:	7ec78793          	addi	a5,a5,2028 # 200017ec <state>
        cfg.manual_pct = 100;
100013b0:	06400713          	li	a4,100
        cfg.mode = MODE_MANUAL;
100013b4:	00078823          	sb	zero,16(a5)
        cfg.manual_pct = 100;
100013b8:	02e781a3          	sb	a4,35(a5)
        break;
100013bc:	b599                	j	10001202 <key_apply+0x20>
        cfg.mode = MODE_OFF;
100013be:	200017b7          	lui	a5,0x20001
100013c2:	7ec78793          	addi	a5,a5,2028 # 200017ec <state>
100013c6:	4709                	li	a4,2
100013c8:	00e78823          	sb	a4,16(a5)
        cfg.manual_pct = 0;
100013cc:	020781a3          	sb	zero,35(a5)
        break;
100013d0:	bd0d                	j	10001202 <key_apply+0x20>
        cfg.group = GROUP_NONE;
100013d2:	200017b7          	lui	a5,0x20001
100013d6:	7ec78793          	addi	a5,a5,2028 # 200017ec <state>
100013da:	577d                	li	a4,-1
100013dc:	02e78123          	sb	a4,34(a5)
    locked = 1;
100013e0:	4705                	li	a4,1
100013e2:	3ae78c23          	sb	a4,952(a5)
    lock_t = NOW();
100013e6:	4798                	lw	a4,8(a5)
100013e8:	3ae7ae23          	sw	a4,956(a5)
}
100013ec:	bd19                	j	10001202 <key_apply+0x20>
        cfg.mode = MODE_SENSOR;
100013ee:	200017b7          	lui	a5,0x20001
100013f2:	4705                	li	a4,1
100013f4:	7ec78793          	addi	a5,a5,2028 # 200017ec <state>
100013f8:	00e78823          	sb	a4,16(a5)
        cfg.sens = (press == PRESS_LONG) ? SENS_1F_LONG : SENS_FACTORY;
100013fc:	4709                	li	a4,2
100013fe:	00e59e63          	bne	a1,a4,1000141a <key_apply+0x238>
10001402:	6715                	lui	a4,0x5
10001404:	e2070713          	addi	a4,a4,-480 # 4e20 <__RAM_SIZE+0xe20>
10001408:	cbd8                	sw	a4,20(a5)
        cfg.standby_pct = FACTORY_STANDBY_PCT;
1000140a:	4751                	li	a4,20
1000140c:	00e789a3          	sb	a4,19(a5)
        cfg.hold_ms = FACTORY_HOLD_S * 1000U;
10001410:	6711                	lui	a4,0x4
10001412:	a9870713          	addi	a4,a4,-1384 # 3a98 <__STACK_SIZE+0x3798>
10001416:	cf98                	sw	a4,24(a5)
        break;
10001418:	bd1d                	j	1000124e <key_apply+0x6c>
        cfg.sens = (press == PRESS_LONG) ? SENS_1F_LONG : SENS_FACTORY;
1000141a:	6725                	lui	a4,0x9
1000141c:	8b870713          	addi	a4,a4,-1864 # 88b8 <dev_radar.c.ba7620c5+0xf9>
10001420:	b7e5                	j	10001408 <key_apply+0x226>
    switch (key) {
10001422:	4501                	li	a0,0
}
10001424:	8082                	ret

10001426 <chase_learn_begin>:
    group_send_custom(SUB_CLAIM, pos, 1);
    lamp_seq_start(SEQ_ACK, 0);                 /* 번호를 받은 기기 표시 */
}

void chase_learn_begin(void)
{
10001426:	1161                	addi	sp,sp,-8
10001428:	c022                	sw	s0,0(sp)
    cfg.flags = (uint8_t)((cfg.flags | FL_CHASE) & ~FL_POS);     /* 전부 다시 학습 */
1000142a:	20001437          	lui	s0,0x20001
1000142e:	7ec40413          	addi	s0,s0,2028 # 200017ec <state>
{
10001432:	c206                	sw	ra,4(sp)
    cfg.flags = (uint8_t)((cfg.flags | FL_CHASE) & ~FL_POS);     /* 전부 다시 학습 */
10001434:	01144783          	lbu	a5,17(s0)
10001438:	fc07f793          	andi	a5,a5,-64
1000143c:	0207e793          	ori	a5,a5,32
10001440:	00f408a3          	sb	a5,17(s0)
    settings_save();
10001444:	3971                	jal	100010e0 <settings_save>
    learning = 1;
10001446:	4505                	li	a0,1
    next_pos = 1;
10001448:	200007b7          	lui	a5,0x20000
1000144c:	0ca78223          	sb	a0,196(a5) # 200000c4 <next_pos>
    learn_t0 = NOW();
10001450:	441c                	lw	a5,8(s0)
    learning = 1;
10001452:	3ca40023          	sb	a0,960(s0)
    prev_det = 1;                               /* 지금 감지 중이면 한 번 끊긴 뒤부터 */
10001456:	3ca40423          	sb	a0,968(s0)
    on_pending = 0;
1000145a:	3c0404a3          	sb	zero,969(s0)
    learn_t0 = NOW();
1000145e:	3cf42223          	sw	a5,964(s0)
    lamp_seq_start(SEQ_BOOT, 0);
}
10001462:	4402                	lw	s0,0(sp)
10001464:	4092                	lw	ra,4(sp)
    lamp_seq_start(SEQ_BOOT, 0);
10001466:	4581                	li	a1,0
}
10001468:	0121                	addi	sp,sp,8
    lamp_seq_start(SEQ_BOOT, 0);
1000146a:	b229                	j	10000d74 <lamp_seq_start>

1000146c <chase_disable>:

void chase_disable(void)
{
1000146c:	1161                	addi	sp,sp,-8
1000146e:	c022                	sw	s0,0(sp)
    cfg.flags &= (uint8_t)~FL_CHASE;
10001470:	20001437          	lui	s0,0x20001
{
10001474:	c206                	sw	ra,4(sp)
    cfg.flags &= (uint8_t)~FL_CHASE;
10001476:	7ec40413          	addi	s0,s0,2028 # 200017ec <state>
1000147a:	01144783          	lbu	a5,17(s0)
1000147e:	fdf7f793          	andi	a5,a5,-33
10001482:	00f408a3          	sb	a5,17(s0)
    settings_save();
10001486:	39a9                	jal	100010e0 <settings_save>
    learning = 0;
10001488:	3c040023          	sb	zero,960(s0)
    on_pending = 0;
1000148c:	3c0404a3          	sb	zero,969(s0)
    lamp_seq_start(SEQ_BOOT, 0);
}
10001490:	4402                	lw	s0,0(sp)
10001492:	4092                	lw	ra,4(sp)
    lamp_seq_start(SEQ_BOOT, 0);
10001494:	4581                	li	a1,0
10001496:	4505                	li	a0,1
}
10001498:	0121                	addi	sp,sp,8
    lamp_seq_start(SEQ_BOOT, 0);
1000149a:	8dbff06f          	j	10000d74 <lamp_seq_start>

1000149e <frame_send>:
    return _u32_tick;
1000149e:	200017b7          	lui	a5,0x20001
100014a2:	7ec78793          	addi	a5,a5,2028 # 200017ec <state>
100014a6:	4794                	lw	a3,8(a5)
    diag_tx_t = NOW();
100014a8:	38078793          	addi	a5,a5,896
    diag_tx_n++;
100014ac:	4bb8                	lw	a4,80(a5)
    diag_tx_t = NOW();
100014ae:	c7f4                	sw	a3,76(a5)
    rf_alive_t = NOW();
100014b0:	cbf4                	sw	a3,84(a5)
    diag_tx_n++;
100014b2:	0705                	addi	a4,a4,1
100014b4:	cbb8                	sw	a4,80(a5)
    rf_private_2g4_tx_data(p, MAX_RF_LENGTH, rf_cfg.channel);
100014b6:	200007b7          	lui	a5,0x20000
100014ba:	0c87d603          	lhu	a2,200(a5) # 200000c8 <rf_cfg>
100014be:	02700593          	li	a1,39
100014c2:	0750306f          	j	10004d36 <rf_private_2g4_tx_data>

100014c6 <resend_task>:
{
100014c6:	1141                	addi	sp,sp,-16
100014c8:	c422                	sw	s0,8(sp)
100014ca:	c606                	sw	ra,12(sp)
100014cc:	c226                	sw	s1,4(sp)
    if (!r->active || !ELAPSED(r->t0, MS2US(r->gap_ms))) return;
100014ce:	00054783          	lbu	a5,0(a0)
{
100014d2:	842a                	mv	s0,a0
    if (!r->active || !ELAPSED(r->t0, MS2US(r->gap_ms))) return;
100014d4:	c7a1                	beqz	a5,1000151c <resend_task+0x56>
100014d6:	200014b7          	lui	s1,0x20001
100014da:	7ec48493          	addi	s1,s1,2028 # 200017ec <state>
100014de:	415c                	lw	a5,4(a0)
100014e0:	4498                	lw	a4,8(s1)
100014e2:	3e800693          	li	a3,1000
100014e6:	8f1d                	sub	a4,a4,a5
100014e8:	00354783          	lbu	a5,3(a0)
100014ec:	02d787b3          	mul	a5,a5,a3
100014f0:	02f76663          	bltu	a4,a5,1000151c <resend_task+0x56>
    if (r->count < r->total) {
100014f4:	00154783          	lbu	a5,1(a0)
100014f8:	00254703          	lbu	a4,2(a0)
100014fc:	02e7f563          	bgeu	a5,a4,10001526 <resend_task+0x60>
        r->count++;
10001500:	0785                	addi	a5,a5,1
10001502:	00f400a3          	sb	a5,1(s0)
10001506:	852e                	mv	a0,a1
10001508:	c032                	sw	a2,0(sp)
        frame_send(buf);
1000150a:	3f51                	jal	1000149e <frame_send>
1000150c:	449c                	lw	a5,8(s1)
static uint8_t resend_gap(uint32_t spread) { return (uint8_t)(NOW() % spread + 10U); }
1000150e:	4602                	lw	a2,0(sp)
        r->t0 = NOW();
10001510:	c05c                	sw	a5,4(s0)
static uint8_t resend_gap(uint32_t spread) { return (uint8_t)(NOW() % spread + 10U); }
10001512:	02c7f7b3          	remu	a5,a5,a2
10001516:	07a9                	addi	a5,a5,10
        r->gap_ms = resend_gap(spread);
10001518:	00f401a3          	sb	a5,3(s0)
}
1000151c:	40b2                	lw	ra,12(sp)
1000151e:	4422                	lw	s0,8(sp)
10001520:	4492                	lw	s1,4(sp)
10001522:	0141                	addi	sp,sp,16
10001524:	8082                	ret
        r->active = 0;
10001526:	00050023          	sb	zero,0(a0)
1000152a:	bfcd                	j	1000151c <resend_task+0x56>

1000152c <group_send_custom.constprop.0>:
void group_send_custom(uint8_t sub, uint8_t arg, uint8_t resend)
1000152c:	1131                	addi	sp,sp,-20
1000152e:	c622                	sw	s0,12(sp)
    if (cfg.group == GROUP_NONE) return;
10001530:	20001437          	lui	s0,0x20001
void group_send_custom(uint8_t sub, uint8_t arg, uint8_t resend)
10001534:	c806                	sw	ra,16(sp)
10001536:	c426                	sw	s1,8(sp)
    if (cfg.group == GROUP_NONE) return;
10001538:	7ec40413          	addi	s0,s0,2028 # 200017ec <state>
1000153c:	02244703          	lbu	a4,34(s0)
10001540:	0ff00793          	li	a5,255
10001544:	c23a                	sw	a4,4(sp)
10001546:	06f70963          	beq	a4,a5,100015b8 <group_send_custom.constprop.0+0x8c>
    uint32_t code = ((uint32_t)CMD_CUSTOM << 24) | ((uint32_t)sub << 16) | ((uint32_t)arg << 8) | 0x45U;
1000154a:	05a2                	slli	a1,a1,0x8
1000154c:	01051493          	slli	s1,a0,0x10
10001550:	5c0007b7          	lui	a5,0x5c000
10001554:	8ccd                	or	s1,s1,a1
10001556:	04578793          	addi	a5,a5,69 # 5c000045 <__StackTop+0x3bffc045>
    frame_fill(tx_ir, cfg.group, new_id(PKT_IR), PKT_IR, code, group_my_id());
1000155a:	4505                	li	a0,1
    uint32_t code = ((uint32_t)CMD_CUSTOM << 24) | ((uint32_t)sub << 16) | ((uint32_t)arg << 8) | 0x45U;
1000155c:	8cdd                	or	s1,s1,a5
    frame_fill(tx_ir, cfg.group, new_id(PKT_IR), PKT_IR, code, group_my_id());
1000155e:	d17fe0ef          	jal	10000274 <new_id>
10001562:	c02a                	sw	a0,0(sp)
10001564:	d69fe0ef          	jal	100002cc <group_my_id>
    p[16] = id;
10001568:	4782                	lw	a5,0(sp)
    p[15] = group;
1000156a:	4712                	lw	a4,4(sp)
    p[22] = press;
1000156c:	3ea40723          	sb	a0,1006(s0)
    p[16] = id;
10001570:	3ef40423          	sb	a5,1000(s0)
    p[17] = type;
10001574:	4785                	li	a5,1
10001576:	3ef404a3          	sb	a5,1001(s0)
    p[18] = (uint8_t)(data >> 24);
1000157a:	05c00793          	li	a5,92
1000157e:	3ef40523          	sb	a5,1002(s0)
    p[19] = (uint8_t)(data >> 16);
10001582:	0104d793          	srli	a5,s1,0x10
10001586:	3ef405a3          	sb	a5,1003(s0)
    frame_send(tx_ir);
1000158a:	3d840513          	addi	a0,s0,984
    p[20] = (uint8_t)(data >> 8);
1000158e:	80a1                	srli	s1,s1,0x8
    p[21] = (uint8_t)data;
10001590:	04500793          	li	a5,69
    p[20] = (uint8_t)(data >> 8);
10001594:	3e940623          	sb	s1,1004(s0)
    p[15] = group;
10001598:	3ee403a3          	sb	a4,999(s0)
    p[21] = (uint8_t)data;
1000159c:	3ef406a3          	sb	a5,1005(s0)
    frame_send(tx_ir);
100015a0:	3dfd                	jal	1000149e <frame_send>
}
100015a2:	4432                	lw	s0,12(sp)
100015a4:	40c2                	lw	ra,16(sp)
100015a6:	44a2                	lw	s1,8(sp)
    if (resend) resend_start(&rs_ir, 20);
100015a8:	20000537          	lui	a0,0x20000
100015ac:	45d1                	li	a1,20
100015ae:	11450513          	addi	a0,a0,276 # 20000114 <rs_ir>
}
100015b2:	0151                	addi	sp,sp,20
    if (resend) resend_start(&rs_ir, 20);
100015b4:	cfbfe06f          	j	100002ae <resend_start>
}
100015b8:	40c2                	lw	ra,16(sp)
100015ba:	4432                	lw	s0,12(sp)
100015bc:	44a2                	lw	s1,8(sp)
100015be:	0151                	addi	sp,sp,20
100015c0:	8082                	ret

100015c2 <claim.part.0>:
static void claim(uint8_t pos)
100015c2:	1161                	addi	sp,sp,-8
    cfg.flags = (uint8_t)((cfg.flags & ~FL_POS) | pos);
100015c4:	20001737          	lui	a4,0x20001
100015c8:	7ec70713          	addi	a4,a4,2028 # 200017ec <state>
static void claim(uint8_t pos)
100015cc:	c206                	sw	ra,4(sp)
    cfg.flags = (uint8_t)((cfg.flags & ~FL_POS) | pos);
100015ce:	01174783          	lbu	a5,17(a4)
100015d2:	c02a                	sw	a0,0(sp)
100015d4:	9b81                	andi	a5,a5,-32
100015d6:	8fc9                	or	a5,a5,a0
100015d8:	00f708a3          	sb	a5,17(a4)
    settings_save();
100015dc:	3611                	jal	100010e0 <settings_save>
    if (next_pos <= pos) next_pos = (uint8_t)(pos + 1U);
100015de:	200007b7          	lui	a5,0x20000
100015e2:	0c078793          	addi	a5,a5,192 # 200000c0 <floor_hold>
100015e6:	0047c703          	lbu	a4,4(a5)
100015ea:	4582                	lw	a1,0(sp)
100015ec:	00e5e663          	bltu	a1,a4,100015f8 <claim.part.0+0x36>
100015f0:	00158713          	addi	a4,a1,1
100015f4:	00e78223          	sb	a4,4(a5)
    group_send_custom(SUB_CLAIM, pos, 1);
100015f8:	450d                	li	a0,3
100015fa:	3f0d                	jal	1000152c <group_send_custom.constprop.0>
}
100015fc:	4092                	lw	ra,4(sp)
    lamp_seq_start(SEQ_ACK, 0);                 /* 번호를 받은 기기 표시 */
100015fe:	4581                	li	a1,0
10001600:	4509                	li	a0,2
}
10001602:	0121                	addi	sp,sp,8
    lamp_seq_start(SEQ_ACK, 0);                 /* 번호를 받은 기기 표시 */
10001604:	f70ff06f          	j	10000d74 <lamp_seq_start>

10001608 <rf_kick>:
 *   quiet : RF_WD_QUIET_MS 동안 받은 것도 보낸 것도 없음 (idle 판정이 안 맞을 때를 위한 대비) */
#if (RF_WATCHDOG)
static uint32_t wd_idle_n, wd_quiet_n;

static void rf_kick(void)
{
10001608:	1161                	addi	sp,sp,-8
    rf_private_2g4_tx_data(tx_kick, MAX_RF_LENGTH, rf_cfg.channel);
1000160a:	200007b7          	lui	a5,0x20000
{
1000160e:	c022                	sw	s0,0(sp)
    rf_private_2g4_tx_data(tx_kick, MAX_RF_LENGTH, rf_cfg.channel);
10001610:	0c87d603          	lhu	a2,200(a5) # 200000c8 <rf_cfg>
10001614:	20001437          	lui	s0,0x20001
10001618:	7ec40413          	addi	s0,s0,2028 # 200017ec <state>
1000161c:	40040513          	addi	a0,s0,1024
10001620:	02700593          	li	a1,39
{
10001624:	c206                	sw	ra,4(sp)
    rf_private_2g4_tx_data(tx_kick, MAX_RF_LENGTH, rf_cfg.channel);
10001626:	710030ef          	jal	10004d36 <rf_private_2g4_tx_data>
    rf_alive_t = NOW();
1000162a:	441c                	lw	a5,8(s0)
}
1000162c:	4092                	lw	ra,4(sp)
    rf_alive_t = NOW();
1000162e:	3cf42a23          	sw	a5,980(s0)
}
10001632:	4402                	lw	s0,0(sp)
10001634:	0121                	addi	sp,sp,8
10001636:	8082                	ret

10001638 <log_printf>:

    return 0;
}

void log_printf(const char *format, ...)
{
10001638:	eec10113          	addi	sp,sp,-276
1000163c:	c02a                	sw	a0,0(sp)
1000163e:	df86                	sw	ra,252(sp)
10001640:	dda2                	sw	s0,248(sp)
10001642:	dba6                	sw	s1,244(sp)
10001644:	0948                	addi	a0,sp,148
10001646:	dd7c                	sw	a5,124(a0)
10001648:	d56c                	sw	a1,108(a0)
1000164a:	d930                	sw	a2,112(a0)
1000164c:	d974                	sw	a3,116(a0)
1000164e:	dd38                	sw	a4,120(a0)
	va_list ap;

	va_start(ap, format);
10001650:	021c                	addi	a5,sp,256
10001652:	ca3e                	sw	a5,20(sp)
    uint8_t uart_tx_local_ptr = 0;
10001654:	000109a3          	sb	zero,19(sp)
    char HexFormat = 0;
10001658:	c202                	sw	zero,4(sp)
    while(*format)
1000165a:	4702                	lw	a4,0(sp)
1000165c:	00074703          	lbu	a4,0(a4)
10001660:	e731                	bnez	a4,100016ac <log_printf+0x74>
    uart_send(LOG_UART, uart_tx_buff, uart_tx_local_ptr);
10001662:	01314583          	lbu	a1,19(sp)
10001666:	1068                	addi	a0,sp,44
10001668:	e68ff0ef          	jal	10000cd0 <uart_send.constprop.0>

    dbg_print_string_raw(format, ap);

    va_end(ap);
}
1000166c:	50fe                	lw	ra,252(sp)
1000166e:	546e                	lw	s0,248(sp)
10001670:	54de                	lw	s1,244(sp)
10001672:	11410113          	addi	sp,sp,276
10001676:	8082                	ret
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
10001678:	0685                	addi	a3,a3,1
1000167a:	4702                	lw	a4,0(sp)
1000167c:	00d70433          	add	s0,a4,a3
10001680:	00044703          	lbu	a4,0(s0)
10001684:	1cc70863          	beq	a4,a2,10001854 <log_printf+0x21c>
10001688:	fb65                	bnez	a4,10001678 <log_printf+0x40>
        if(ulIdx>0)
1000168a:	ce99                	beqz	a3,100016a8 <log_printf+0x70>
            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format, ulIdx);
1000168c:	4602                	lw	a2,0(sp)
1000168e:	01310593          	addi	a1,sp,19
10001692:	1068                	addi	a0,sp,44
10001694:	c63e                	sw	a5,12(sp)
10001696:	c43a                	sw	a4,8(sp)
10001698:	9caff0ef          	jal	10000862 <print_string_to_buf>
        if(*format == '%')
1000169c:	4722                	lw	a4,8(sp)
1000169e:	02500693          	li	a3,37
100016a2:	47b2                	lw	a5,12(sp)
100016a4:	1ad70a63          	beq	a4,a3,10001858 <log_printf+0x220>
        format += ulIdx;
100016a8:	c022                	sw	s0,0(sp)
100016aa:	bf45                	j	1000165a <log_printf+0x22>
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
100016ac:	4681                	li	a3,0
100016ae:	02500613          	li	a2,37
100016b2:	b7e1                	j	1000167a <log_printf+0x42>
           switch(*format++)
100016b4:	f9d70713          	addi	a4,a4,-99
100016b8:	0ff77713          	zext.b	a4,a4
100016bc:	465d                	li	a2,23
100016be:	1ce66b63          	bltu	a2,a4,10001894 <log_printf+0x25c>
100016c2:	10005637          	lui	a2,0x10005
100016c6:	070a                	slli	a4,a4,0x2
100016c8:	10460613          	addi	a2,a2,260 # 10005104 <memcmp+0xa6>
100016cc:	9732                	add	a4,a4,a2
100016ce:	4318                	lw	a4,0(a4)
100016d0:	8702                	jr	a4
100016d2:	05800693          	li	a3,88
100016d6:	1ad71f63          	bne	a4,a3,10001894 <log_printf+0x25c>
                    ulValue = va_arg(vaArgP, unsigned long);
100016da:	00478493          	addi	s1,a5,4
100016de:	439c                	lw	a5,0(a5)
                     HexFormat='x';
100016e0:	c23a                	sw	a4,4(sp)
                    ulNeg = 0;
100016e2:	4601                	li	a2,0
                    ulBase = 16;
100016e4:	4741                	li	a4,16
                        ulValue = -(long)ulValue;
100016e6:	cc3e                	sw	a5,24(sp)
                    for(ulIdx = 1;
100016e8:	4585                	li	a1,1
                        (((ulIdx * ulBase) <= ulValue) &&
100016ea:	02e5b6b3          	mulhu	a3,a1,a4
100016ee:	02e58533          	mul	a0,a1,a4
100016f2:	00d036b3          	snez	a3,a3
100016f6:	00a7e463          	bltu	a5,a0,100016fe <log_printf+0xc6>
100016fa:	10068c63          	beqz	a3,10001812 <log_printf+0x1da>
                    if(ulNeg)
100016fe:	4681                	li	a3,0
10001700:	ce01                	beqz	a2,10001718 <log_printf+0xe0>
                    if(ulNeg && (cFill == '0'))
10001702:	03000513          	li	a0,48
                        ulCount--;
10001706:	147d                	addi	s0,s0,-1
                    if(ulNeg && (cFill == '0'))
10001708:	00a39863          	bne	t2,a0,10001718 <log_printf+0xe0>
                        pcBuf[ulPos++] = '-';
1000170c:	02d00693          	li	a3,45
10001710:	00d10e23          	sb	a3,28(sp)
10001714:	86b2                	mv	a3,a2
                        ulNeg = 0;
10001716:	4601                	li	a2,0
                    if((ulCount > 1) && (ulCount < 16))
10001718:	ffe40513          	addi	a0,s0,-2
1000171c:	42b5                	li	t0,13
1000171e:	01c10313          	addi	t1,sp,28
10001722:	00a2ee63          	bltu	t0,a0,1000173e <log_printf+0x106>
                        for(ulCount--; ulCount; ulCount--)
10001726:	fff40513          	addi	a0,s0,-1
1000172a:	00d302b3          	add	t0,t1,a3
                            pcBuf[ulPos++] = cFill;
1000172e:	00728023          	sb	t2,0(t0)
                        for(ulCount--; ulCount; ulCount--)
10001732:	157d                	addi	a0,a0,-1
10001734:	0285                	addi	t0,t0,1
10001736:	fd65                	bnez	a0,1000172e <log_printf+0xf6>
10001738:	9436                	add	s0,s0,a3
1000173a:	fff40693          	addi	a3,s0,-1
                    if(ulNeg)
1000173e:	ca11                	beqz	a2,10001752 <log_printf+0x11a>
                        pcBuf[ulPos++] = '-';
10001740:	0e468613          	addi	a2,a3,228
10001744:	0808                	addi	a0,sp,16
10001746:	962a                	add	a2,a2,a0
10001748:	02d00513          	li	a0,45
1000174c:	f2a60423          	sb	a0,-216(a2)
10001750:	0685                	addi	a3,a3,1
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
10001752:	10005637          	lui	a2,0x10005
10001756:	54460393          	addi	t2,a2,1348 # 10005544 <k_bq2+0x54>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
1000175a:	10005637          	lui	a2,0x10005
1000175e:	07800413          	li	s0,120
10001762:	53060613          	addi	a2,a2,1328 # 10005530 <k_bq2+0x40>
                    for(; ulIdx; ulIdx /= ulBase)
10001766:	e9cd                	bnez	a1,10001818 <log_printf+0x1e0>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcBuf, ulPos);
10001768:	861a                	mv	a2,t1
1000176a:	a035                	j	10001796 <log_printf+0x15e>
                    if((format[-1] == '0') && (ulCount == 0))
1000176c:	03000613          	li	a2,48
10001770:	00c71463          	bne	a4,a2,10001778 <log_printf+0x140>
10001774:	e011                	bnez	s0,10001778 <log_printf+0x140>
                        cFill = '0';
10001776:	83ba                	mv	t2,a4
                    ulCount *= 10;
10001778:	4629                	li	a2,10
1000177a:	02c40633          	mul	a2,s0,a2
1000177e:	fd060613          	addi	a2,a2,-48
                    ulCount += format[-1] - '0';
10001782:	00c70433          	add	s0,a4,a2
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
10001786:	4602                	lw	a2,0(sp)
10001788:	a0cd                	j	1000186a <log_printf+0x232>
                    ulValue = va_arg(vaArgP, unsigned long);
1000178a:	00478493          	addi	s1,a5,4
1000178e:	439c                	lw	a5,0(a5)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)&ulValue, 1);
10001790:	4685                	li	a3,1
10001792:	0830                	addi	a2,sp,24
                    ulValue = va_arg(vaArgP, unsigned long);
10001794:	cc3e                	sw	a5,24(sp)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcBuf, ulPos);
10001796:	01310593          	addi	a1,sp,19
1000179a:	1068                	addi	a0,sp,44
1000179c:	8c6ff0ef          	jal	10000862 <print_string_to_buf>
                    break;
100017a0:	a891                	j	100017f4 <log_printf+0x1bc>
                    ulValue = va_arg(vaArgP, unsigned long);
100017a2:	00478493          	addi	s1,a5,4
100017a6:	439c                	lw	a5,0(a5)
                    if((long)ulValue < 0)
100017a8:	0407dd63          	bgez	a5,10001802 <log_printf+0x1ca>
                        ulValue = -(long)ulValue;
100017ac:	40f007b3          	neg	a5,a5
                        ulNeg = 1;
100017b0:	4605                	li	a2,1
                    ulBase = 10;
100017b2:	4729                	li	a4,10
100017b4:	bf0d                	j	100016e6 <log_printf+0xae>
                    pcStr = va_arg(vaArgP, char *);
100017b6:	4390                	lw	a2,0(a5)
100017b8:	00478493          	addi	s1,a5,4
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
100017bc:	4681                	li	a3,0
100017be:	00d607b3          	add	a5,a2,a3
100017c2:	0007c783          	lbu	a5,0(a5)
100017c6:	eb8d                	bnez	a5,100017f8 <log_printf+0x1c0>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcStr, ulIdx);
100017c8:	01310593          	addi	a1,sp,19
100017cc:	1068                	addi	a0,sp,44
100017ce:	c436                	sw	a3,8(sp)
100017d0:	892ff0ef          	jal	10000862 <print_string_to_buf>
                    if(ulCount > ulIdx)
100017d4:	46a2                	lw	a3,8(sp)
100017d6:	0086ff63          	bgeu	a3,s0,100017f4 <log_printf+0x1bc>
                        ulCount -= ulIdx;
100017da:	8c15                	sub	s0,s0,a3
                            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)" ", 1);
100017dc:	10005637          	lui	a2,0x10005
100017e0:	4685                	li	a3,1
100017e2:	52c60613          	addi	a2,a2,1324 # 1000552c <k_bq2+0x3c>
100017e6:	01310593          	addi	a1,sp,19
100017ea:	1068                	addi	a0,sp,44
100017ec:	147d                	addi	s0,s0,-1
100017ee:	874ff0ef          	jal	10000862 <print_string_to_buf>
                        while(ulCount--)
100017f2:	f46d                	bnez	s0,100017dc <log_printf+0x1a4>
                        pcBuf[ulPos++] = '-';
100017f4:	87a6                	mv	a5,s1
100017f6:	b595                	j	1000165a <log_printf+0x22>
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
100017f8:	0685                	addi	a3,a3,1
100017fa:	b7d1                	j	100017be <log_printf+0x186>
                    ulValue = va_arg(vaArgP, unsigned long);
100017fc:	00478493          	addi	s1,a5,4
10001800:	439c                	lw	a5,0(a5)
                        ulNeg = 0;
10001802:	4601                	li	a2,0
10001804:	b77d                	j	100017b2 <log_printf+0x17a>
                    ulValue = va_arg(vaArgP, unsigned long);
10001806:	00478493          	addi	s1,a5,4
                     HexFormat='x';
1000180a:	07800713          	li	a4,120
                    ulValue = va_arg(vaArgP, unsigned long);
1000180e:	439c                	lw	a5,0(a5)
                     HexFormat='x';
10001810:	bdc1                	j	100016e0 <log_printf+0xa8>
                        ulIdx *= ulBase, ulCount--)
10001812:	147d                	addi	s0,s0,-1
10001814:	85aa                	mv	a1,a0
10001816:	bdd1                	j	100016ea <log_printf+0xb2>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
10001818:	02b7d533          	divu	a0,a5,a1
1000181c:	4292                	lw	t0,4(sp)
1000181e:	02e57533          	remu	a0,a0,a4
10001822:	00829d63          	bne	t0,s0,1000183c <log_printf+0x204>
10001826:	9532                	add	a0,a0,a2
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
10001828:	00054503          	lbu	a0,0(a0)
1000182c:	00d302b3          	add	t0,t1,a3
10001830:	0685                	addi	a3,a3,1
10001832:	00a28023          	sb	a0,0(t0)
                    for(; ulIdx; ulIdx /= ulBase)
10001836:	02e5d5b3          	divu	a1,a1,a4
1000183a:	b735                	j	10001766 <log_printf+0x12e>
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
1000183c:	951e                	add	a0,a0,t2
1000183e:	b7ed                	j	10001828 <log_printf+0x1f0>
10001840:	c43e                	sw	a5,8(sp)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format - 1, 1);
10001842:	4685                	li	a3,1
10001844:	01310593          	addi	a1,sp,19
10001848:	1068                	addi	a0,sp,44
1000184a:	818ff0ef          	jal	10000862 <print_string_to_buf>
1000184e:	47a2                	lw	a5,8(sp)
                        pcBuf[ulPos++] = '-';
10001850:	84be                	mv	s1,a5
10001852:	b74d                	j	100017f4 <log_printf+0x1bc>
        if(ulIdx>0)
10001854:	e2069ce3          	bnez	a3,1000168c <log_printf+0x54>
            format++;
10001858:	00140613          	addi	a2,s0,1
            cFill = ' ';
1000185c:	02000393          	li	t2,32
            ulCount = 0;
10001860:	4401                	li	s0,0
           switch(*format++)
10001862:	07a00693          	li	a3,122
10001866:	06200593          	li	a1,98
1000186a:	00160713          	addi	a4,a2,1
1000186e:	c03a                	sw	a4,0(sp)
10001870:	00064703          	lbu	a4,0(a2)
10001874:	02e6e063          	bltu	a3,a4,10001894 <log_printf+0x25c>
10001878:	e2e5eee3          	bltu	a1,a4,100016b4 <log_printf+0x7c>
1000187c:	03900513          	li	a0,57
10001880:	e4e569e3          	bltu	a0,a4,100016d2 <log_printf+0x9a>
10001884:	02f00513          	li	a0,47
10001888:	eee562e3          	bltu	a0,a4,1000176c <log_printf+0x134>
1000188c:	02500693          	li	a3,37
10001890:	fad708e3          	beq	a4,a3,10001840 <log_printf+0x208>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)"ERROR", 5);
10001894:	10005637          	lui	a2,0x10005
10001898:	c43e                	sw	a5,8(sp)
1000189a:	4695                	li	a3,5
1000189c:	55860613          	addi	a2,a2,1368 # 10005558 <k_bq2+0x68>
100018a0:	b755                	j	10001844 <log_printf+0x20c>

100018a2 <dispatch>:
        lamp_seq_start(SEQ_ACK, 0);
}

/* ═════════════════════════════════ 누름 판정 ═════════════════════════════════ */
static void dispatch(uint8_t press)
{
100018a2:	fdc10113          	addi	sp,sp,-36
    pr.sent = 1;
100018a6:	20001337          	lui	t1,0x20001
{
100018aa:	ce22                	sw	s0,28(sp)
100018ac:	cc26                	sw	s1,24(sp)
100018ae:	d006                	sw	ra,32(sp)
    pr.sent = 1;
100018b0:	7ec30493          	addi	s1,t1,2028 # 200017ec <state>
100018b4:	4785                	li	a5,1
100018b6:	02f48aa3          	sb	a5,53(s1)
    if (press == PRESS_LONG) pr.long_sent = 1;
100018ba:	4709                	li	a4,2
{
100018bc:	842a                	mv	s0,a0
    if (press == PRESS_LONG) pr.long_sent = 1;
100018be:	00e51463          	bne	a0,a4,100018c6 <dispatch+0x24>
100018c2:	02f48c23          	sb	a5,56(s1)
    command_local(pr.code, pr.key, press);
100018c6:	03c4d783          	lhu	a5,60(s1)
100018ca:	0087d713          	srli	a4,a5,0x8
100018ce:	0ff7f793          	zext.b	a5,a5
100018d2:	07a2                	slli	a5,a5,0x8
100018d4:	8fd9                	or	a5,a5,a4
lamp_state_t lamp_state(void) { return state; }
100018d6:	4098                	lw	a4,0(s1)
100018d8:	c43e                	sw	a5,8(sp)
100018da:	5cdc                	lw	a5,60(s1)
100018dc:	c23a                	sw	a4,4(sp)
    return s == LAMP_SEQ ? LAMP_STANDBY : s;
100018de:	4692                	lw	a3,4(sp)
    command_local(pr.code, pr.key, press);
100018e0:	c03e                	sw	a5,0(sp)
    return s == LAMP_SEQ ? LAMP_STANDBY : s;
100018e2:	4711                	li	a4,4
    command_local(pr.code, pr.key, press);
100018e4:	03a4c783          	lbu	a5,58(s1)
    return s == LAMP_SEQ ? LAMP_STANDBY : s;
100018e8:	00e69463          	bne	a3,a4,100018f0 <dispatch+0x4e>
100018ec:	470d                	li	a4,3
100018ee:	c23a                	sw	a4,4(sp)
100018f0:	4498                	lw	a4,8(s1)
    seq_apply(&tab[seq_step]);
}

/* ═════════════════════════════════ 상태 LED ═════════════════════════════════ */
void lamp_led_motion(void) { det_flag = 1; det_t = NOW(); }
void lamp_led_remote(void) { ir_flag = 1;  ir_t = NOW(); }
100018f2:	4685                	li	a3,1
    ext = grp_ext_match(key) && press == PRESS_SHORT;
100018f4:	853e                	mv	a0,a5
100018f6:	42e4a423          	sw	a4,1064(s1)
    echo_t = NOW();
100018fa:	42e4a623          	sw	a4,1068(s1)
100018fe:	ca3a                	sw	a4,20(sp)
10001900:	42d483a3          	sb	a3,1063(s1)
    echo_valid = 1;
10001904:	04d48223          	sb	a3,68(s1)
    echo_key = key;
10001908:	04f482a3          	sb	a5,69(s1)
    ext = grp_ext_match(key) && press == PRESS_SHORT;
1000190c:	c63e                	sw	a5,12(sp)
    echo_press = press;
1000190e:	04848323          	sb	s0,70(s1)
    ext = grp_ext_match(key) && press == PRESS_SHORT;
10001912:	829fe0ef          	jal	1000013a <grp_ext_match>
        cfg.group = (uint8_t)(cfg.group + grp_ext_add(key));
10001916:	47b2                	lw	a5,12(sp)
    ext = grp_ext_match(key) && press == PRESS_SHORT;
10001918:	c82a                	sw	a0,16(sp)
        cfg.group = (uint8_t)(cfg.group + grp_ext_add(key));
1000191a:	853e                	mv	a0,a5
1000191c:	ff8fe0ef          	jal	10000114 <grp_ext_add>
    ext = grp_ext_match(key) && press == PRESS_SHORT;
10001920:	4642                	lw	a2,16(sp)
    grp_win = 0;                                        /* 다른 키가 오면 창은 닫힘 */
10001922:	02048823          	sb	zero,48(s1)
    ext = grp_ext_match(key) && press == PRESS_SHORT;
10001926:	47b2                	lw	a5,12(sp)
10001928:	4752                	lw	a4,20(sp)
1000192a:	c639                	beqz	a2,10001978 <dispatch+0xd6>
1000192c:	4685                	li	a3,1
1000192e:	04d41563          	bne	s0,a3,10001978 <dispatch+0xd6>
        cfg.group = (uint8_t)(cfg.group + grp_ext_add(key));
10001932:	0224c783          	lbu	a5,34(s1)
10001936:	953e                	add	a0,a0,a5
10001938:	02a48123          	sb	a0,34(s1)
        settings_save();
1000193c:	fa4ff0ef          	jal	100010e0 <settings_save>
        lamp_seq_start(SEQ_BOOT, 0);                    /* 확장 완료 표시 */
10001940:	4581                	li	a1,0
10001942:	8522                	mv	a0,s0
    sync_tx.active = 0;
10001944:	2c048623          	sb	zero,716(s1)
10001948:	c2cff0ef          	jal	10000d74 <lamp_seq_start>
#if (DIAG_LOG)
    /* 이 기기가 리모컨에서 직접 받은 키. press 1 = 짧게, 2 = 길게. win 1 = 그룹 5~16 선택 창 열림 */
    log_printf("[%d] KEY %x press:%d group:%d win:%d\n", NOW() / 1000U, pr.key, press, cfg.group, grp_win);
1000194c:	4488                	lw	a0,8(s1)
1000194e:	3e800593          	li	a1,1000
10001952:	86a2                	mv	a3,s0
10001954:	02b555b3          	divu	a1,a0,a1
#endif
}
10001958:	4472                	lw	s0,28(sp)
    log_printf("[%d] KEY %x press:%d group:%d win:%d\n", NOW() / 1000U, pr.key, press, cfg.group, grp_win);
1000195a:	0304c783          	lbu	a5,48(s1)
1000195e:	0224c703          	lbu	a4,34(s1)
10001962:	03a4c603          	lbu	a2,58(s1)
}
10001966:	5082                	lw	ra,32(sp)
10001968:	44e2                	lw	s1,24(sp)
    log_printf("[%d] KEY %x press:%d group:%d win:%d\n", NOW() / 1000U, pr.key, press, cfg.group, grp_win);
1000196a:	10005537          	lui	a0,0x10005
1000196e:	5a850513          	addi	a0,a0,1448 # 100055a8 <k_bq2+0xb8>
}
10001972:	02410113          	addi	sp,sp,36
    log_printf("[%d] KEY %x press:%d group:%d win:%d\n", NOW() / 1000U, pr.key, press, cfg.group, grp_win);
10001976:	b1c9                	j	10001638 <log_printf>
    if (grp_ext_add(key) == 4U && press == PRESS_LONG) {    /* 00 01 04 05 길게 : 그룹 1~4 + 창 열기 */
10001978:	4691                	li	a3,4
1000197a:	00d51a63          	bne	a0,a3,1000198e <dispatch+0xec>
1000197e:	4689                	li	a3,2
10001980:	00d41763          	bne	s0,a3,1000198e <dispatch+0xec>
        grp_win = 1;
10001984:	4685                	li	a3,1
10001986:	02d48823          	sb	a3,48(s1)
        grp_win_t = NOW();
1000198a:	42e4a823          	sw	a4,1072(s1)
    if (key == 0x03U || key == 0x07U) {
1000198e:	0fb7f693          	andi	a3,a5,251
10001992:	460d                	li	a2,3
10001994:	06c69563          	bne	a3,a2,100019fe <dispatch+0x15c>
        if (press == PRESS_LONG) {                      /* 순차 점등 켬+학습 / 끔 (그룹 전체) */
10001998:	4709                	li	a4,2
1000199a:	02e41863          	bne	s0,a4,100019ca <dispatch+0x128>
            if (cfg.group == GROUP_NONE) return;        /* 확인 표시만 */
1000199e:	0224c603          	lbu	a2,34(s1)
100019a2:	0ff00713          	li	a4,255
100019a6:	fae603e3          	beq	a2,a4,1000194c <dispatch+0xaa>
            pr.long_ack_done = 1;                       /* 부팅 표시가 길게 성공 표시를 대신함 */
100019aa:	4505                	li	a0,1
100019ac:	02a48ca3          	sb	a0,57(s1)
            if (key == 0x03U) { chase_learn_begin(); group_send_custom(SUB_LEARN, 0, 1); }
100019b0:	00d79963          	bne	a5,a3,100019c2 <dispatch+0x120>
100019b4:	3c8d                	jal	10001426 <chase_learn_begin>
100019b6:	4581                	li	a1,0
100019b8:	4505                	li	a0,1
            else              { chase_disable();     group_send_custom(SUB_OFF, 0, 1); }
100019ba:	3e8d                	jal	1000152c <group_send_custom.constprop.0>
            group_sync_start();
100019bc:	96bfe0ef          	jal	10000326 <group_sync_start>
            return;
100019c0:	b771                	j	1000194c <dispatch+0xaa>
            else              { chase_disable();     group_send_custom(SUB_OFF, 0, 1); }
100019c2:	346d                	jal	1000146c <chase_disable>
100019c4:	4581                	li	a1,0
100019c6:	8522                	mv	a0,s0
100019c8:	bfcd                	j	100019ba <dispatch+0x118>
        brightness_step(key == 0x03U);                  /* 짧게 : 밝기 ±5 % (그룹 전체) */
100019ca:	17f5                	addi	a5,a5,-3
100019cc:	0017b513          	seqz	a0,a5
100019d0:	c03e                	sw	a5,0(sp)
100019d2:	f92ff0ef          	jal	10001164 <brightness_step>
        group_send_custom((key == 0x03U) ? SUB_BR_UP : SUB_BR_DN, 0, 1);
100019d6:	4782                	lw	a5,0(sp)
100019d8:	4581                	li	a1,0
100019da:	00f037b3          	snez	a5,a5
100019de:	00478513          	addi	a0,a5,4
100019e2:	36a9                	jal	1000152c <group_send_custom.constprop.0>
            group_sync_start();
100019e4:	943fe0ef          	jal	10000326 <group_sync_start>
    if (pr.press_ack && lamp_seq_running()) return;
100019e8:	0374c783          	lbu	a5,55(s1)
100019ec:	c399                	beqz	a5,100019f2 <dispatch+0x150>
100019ee:	54dc                	lw	a5,44(s1)
100019f0:	ffb1                	bnez	a5,1000194c <dispatch+0xaa>
    lamp_seq_abort();
100019f2:	f0afe0ef          	jal	100000fc <lamp_seq_abort>
    lamp_restore(prev);
100019f6:	4512                	lw	a0,4(sp)
100019f8:	e11fe0ef          	jal	10000808 <lamp_restore>
100019fc:	bf81                	j	1000194c <dispatch+0xaa>
        if (key_apply(key, press)) {
100019fe:	853e                	mv	a0,a5
10001a00:	85a2                	mv	a1,s0
10001a02:	c83a                	sw	a4,16(sp)
10001a04:	c63e                	sw	a5,12(sp)
10001a06:	fdcff0ef          	jal	100011e2 <key_apply>
10001a0a:	47b2                	lw	a5,12(sp)
10001a0c:	4742                	lw	a4,16(sp)
10001a0e:	c141                	beqz	a0,10001a8e <dispatch+0x1ec>
    if (cfg.group == GROUP_NONE) {
10001a10:	0224c783          	lbu	a5,34(s1)
        log_printf("[%d] RF: no group, key not sent\n", NOW() / 1000U);
10001a14:	3e800693          	li	a3,1000
10001a18:	02d755b3          	divu	a1,a4,a3
    if (cfg.group == GROUP_NONE) {
10001a1c:	0ff00713          	li	a4,255
10001a20:	00e79863          	bne	a5,a4,10001a30 <dispatch+0x18e>
        log_printf("[%d] RF: no group, key not sent\n", NOW() / 1000U);
10001a24:	10005537          	lui	a0,0x10005
10001a28:	56050513          	addi	a0,a0,1376 # 10005560 <k_bq2+0x70>
10001a2c:	3131                	jal	10001638 <log_printf>
        return;
10001a2e:	bf5d                	j	100019e4 <dispatch+0x142>
    frame_fill(tx_ir, cfg.group, new_id(PKT_IR), PKT_IR, code, press);
10001a30:	4505                	li	a0,1
10001a32:	c83e                	sw	a5,16(sp)
10001a34:	c62e                	sw	a1,12(sp)
10001a36:	83ffe0ef          	jal	10000274 <new_id>
    p[15] = group;
10001a3a:	47c2                	lw	a5,16(sp)
    log_printf("[%d] RF TX key:%x group:%d id:%d\n", NOW() / 1000U, code, cfg.group, tx_ir[16]);
10001a3c:	45b2                	lw	a1,12(sp)
10001a3e:	0224c683          	lbu	a3,34(s1)
    p[15] = group;
10001a42:	3ef483a3          	sb	a5,999(s1)
    p[17] = type;
10001a46:	4785                	li	a5,1
10001a48:	3ef484a3          	sb	a5,1001(s1)
    p[18] = (uint8_t)(data >> 24);
10001a4c:	4782                	lw	a5,0(sp)
    log_printf("[%d] RF TX key:%x group:%d id:%d\n", NOW() / 1000U, code, cfg.group, tx_ir[16]);
10001a4e:	4602                	lw	a2,0(sp)
    frame_fill(tx_ir, cfg.group, new_id(PKT_IR), PKT_IR, code, press);
10001a50:	872a                	mv	a4,a0
    p[18] = (uint8_t)(data >> 24);
10001a52:	83e1                	srli	a5,a5,0x18
10001a54:	3ef48523          	sb	a5,1002(s1)
    p[19] = (uint8_t)(data >> 16);
10001a58:	4782                	lw	a5,0(sp)
    p[16] = id;
10001a5a:	3ea48423          	sb	a0,1000(s1)
    log_printf("[%d] RF TX key:%x group:%d id:%d\n", NOW() / 1000U, code, cfg.group, tx_ir[16]);
10001a5e:	10005537          	lui	a0,0x10005
    p[19] = (uint8_t)(data >> 16);
10001a62:	83c1                	srli	a5,a5,0x10
10001a64:	3ef485a3          	sb	a5,1003(s1)
    p[20] = (uint8_t)(data >> 8);
10001a68:	47a2                	lw	a5,8(sp)
    log_printf("[%d] RF TX key:%x group:%d id:%d\n", NOW() / 1000U, code, cfg.group, tx_ir[16]);
10001a6a:	58450513          	addi	a0,a0,1412 # 10005584 <k_bq2+0x94>
    p[22] = press;
10001a6e:	3e848723          	sb	s0,1006(s1)
    p[20] = (uint8_t)(data >> 8);
10001a72:	3ef49623          	sh	a5,1004(s1)
    log_printf("[%d] RF TX key:%x group:%d id:%d\n", NOW() / 1000U, code, cfg.group, tx_ir[16]);
10001a76:	36c9                	jal	10001638 <log_printf>
    frame_send(tx_ir);
10001a78:	3d848513          	addi	a0,s1,984
10001a7c:	340d                	jal	1000149e <frame_send>
    resend_start(&rs_ir, 20);
10001a7e:	20000537          	lui	a0,0x20000
10001a82:	45d1                	li	a1,20
10001a84:	11450513          	addi	a0,a0,276 # 20000114 <rs_ir>
10001a88:	827fe0ef          	jal	100002ae <resend_start>
10001a8c:	bfa1                	j	100019e4 <dispatch+0x142>
        } else if (key <= 0x05U || key == 0x1EU) {
10001a8e:	4715                	li	a4,5
10001a90:	00f77563          	bgeu	a4,a5,10001a9a <dispatch+0x1f8>
10001a94:	4779                	li	a4,30
10001a96:	f4e799e3          	bne	a5,a4,100019e8 <dispatch+0x146>
    sync_tx.active = 0;
10001a9a:	2c048623          	sb	zero,716(s1)
}
10001a9e:	b7a9                	j	100019e8 <dispatch+0x146>

10001aa0 <motion>:
{
10001aa0:	fdc10113          	addi	sp,sp,-36
10001aa4:	ce22                	sw	s0,28(sp)
void lamp_led_motion(void) { det_flag = 1; det_t = NOW(); }
10001aa6:	20001437          	lui	s0,0x20001
10001aaa:	7ec40413          	addi	s0,s0,2028 # 200017ec <state>
10001aae:	4408                	lw	a0,8(s0)
10001ab0:	d006                	sw	ra,32(sp)
10001ab2:	cc26                	sw	s1,24(sp)
10001ab4:	4785                	li	a5,1
10001ab6:	42f40a23          	sb	a5,1076(s0)
10001aba:	40040793          	addi	a5,s0,1024
    log_printf("[%d] DET e:%d thr:%d sens:%d tx:%d send:%d\n", NOW() / 1000U, diag_energy, diag_thr,
10001abe:	5fd0                	lw	a2,60(a5)
10001ac0:	43b4                	lw	a3,64(a5)
10001ac2:	df88                	sw	a0,56(a5)
uint32_t group_diag_ms_since_tx(void) { return diag_tx_n ? (uint32_t)(NOW() - diag_tx_t) / 1000U : 999999U; }
10001ac4:	3d042783          	lw	a5,976(s0)
10001ac8:	3e800313          	li	t1,1000
10001acc:	026555b3          	divu	a1,a0,t1
10001ad0:	4858                	lw	a4,20(s0)
10001ad2:	c3f9                	beqz	a5,10001b98 <motion+0xf8>
10001ad4:	3cc42783          	lw	a5,972(s0)
10001ad8:	40f507b3          	sub	a5,a0,a5
10001adc:	0267d7b3          	divu	a5,a5,t1
10001ae0:	ca3e                	sw	a5,20(sp)
10001ae2:	c83a                	sw	a4,16(sp)
10001ae4:	c636                	sw	a3,12(sp)
10001ae6:	c432                	sw	a2,8(sp)
10001ae8:	c22e                	sw	a1,4(sp)
               cfg.sens, group_diag_ms_since_tx(), lamp_motion_allowed());
10001aea:	ddafe0ef          	jal	100000c4 <lamp_motion_allowed>
    log_printf("[%d] DET e:%d thr:%d sens:%d tx:%d send:%d\n", NOW() / 1000U, diag_energy, diag_thr,
10001aee:	47d2                	lw	a5,20(sp)
10001af0:	4742                	lw	a4,16(sp)
10001af2:	46b2                	lw	a3,12(sp)
10001af4:	4622                	lw	a2,8(sp)
10001af6:	4592                	lw	a1,4(sp)
10001af8:	c02a                	sw	a0,0(sp)
10001afa:	10005537          	lui	a0,0x10005
10001afe:	5d050513          	addi	a0,a0,1488 # 100055d0 <k_bq2+0xe0>
10001b02:	3e1d                	jal	10001638 <log_printf>
    if (!lamp_motion_allowed()) return;
10001b04:	dc0fe0ef          	jal	100000c4 <lamp_motion_allowed>
10001b08:	cd49                	beqz	a0,10001ba2 <motion+0x102>
static uint8_t active(void) { return (cfg.flags & FL_CHASE) && my_pos() != 0; }
10001b0a:	01144783          	lbu	a5,17(s0)
}

uint32_t chase_motion_payload(void)
{
    uint32_t pos, chk;
    if (!active()) return 0;
10001b0e:	4481                	li	s1,0
static uint8_t active(void) { return (cfg.flags & FL_CHASE) && my_pos() != 0; }
10001b10:	0207f713          	andi	a4,a5,32
10001b14:	cf01                	beqz	a4,10001b2c <motion+0x8c>
static uint8_t my_pos(void) { return cfg.flags & FL_POS; }
10001b16:	8bfd                	andi	a5,a5,31
static uint8_t active(void) { return (cfg.flags & FL_CHASE) && my_pos() != 0; }
10001b18:	cb91                	beqz	a5,10001b2c <motion+0x8c>
    pos = my_pos();
    chk = pos ^ 0x3CU;
10001b1a:	03c7c713          	xori	a4,a5,60
    return ((uint32_t)WAVE_MARK << 24) | (pos << 16) | (chk << 8) | chk;
10001b1e:	07c2                	slli	a5,a5,0x10
10001b20:	8fd9                	or	a5,a5,a4
10001b22:	0722                	slli	a4,a4,0x8
10001b24:	8fd9                	or	a5,a5,a4
10001b26:	c50004b7          	lui	s1,0xc5000
10001b2a:	8cdd                	or	s1,s1,a5
    frame_fill(tx_motion, cfg.group, new_id(PKT_MOTION), PKT_MOTION, payload, 0);
10001b2c:	02244783          	lbu	a5,34(s0)
10001b30:	4509                	li	a0,2
10001b32:	c23e                	sw	a5,4(sp)
10001b34:	f40fe0ef          	jal	10000274 <new_id>
    p[15] = group;
10001b38:	4792                	lw	a5,4(sp)
    p[16] = id;
10001b3a:	44a40a23          	sb	a0,1108(s0)
    p[22] = press;
10001b3e:	44040d23          	sb	zero,1114(s0)
    p[15] = group;
10001b42:	44f409a3          	sb	a5,1107(s0)
    p[17] = type;
10001b46:	4789                	li	a5,2
10001b48:	44f40aa3          	sb	a5,1109(s0)
    p[18] = (uint8_t)(data >> 24);
10001b4c:	0184d793          	srli	a5,s1,0x18
10001b50:	44f40b23          	sb	a5,1110(s0)
    p[19] = (uint8_t)(data >> 16);
10001b54:	0104d793          	srli	a5,s1,0x10
10001b58:	44f40ba3          	sb	a5,1111(s0)
    p[20] = (uint8_t)(data >> 8);
10001b5c:	01049793          	slli	a5,s1,0x10
10001b60:	83c1                	srli	a5,a5,0x10
10001b62:	04a2                	slli	s1,s1,0x8
10001b64:	83a1                	srli	a5,a5,0x8
10001b66:	8fc5                	or	a5,a5,s1
10001b68:	44f41c23          	sh	a5,1112(s0)
    frame_send(tx_motion);
10001b6c:	44440513          	addi	a0,s0,1092
    resend_start(&rs_motion, 40);
10001b70:	20000437          	lui	s0,0x20000
    frame_send(tx_motion);
10001b74:	322d                	jal	1000149e <frame_send>
    resend_start(&rs_motion, 40);
10001b76:	0c040413          	addi	s0,s0,192 # 200000c0 <floor_hold>
10001b7a:	05c40513          	addi	a0,s0,92
10001b7e:	02800593          	li	a1,40
10001b82:	f2cfe0ef          	jal	100002ae <resend_start>
10001b86:	47a1                	li	a5,8
10001b88:	c01c                	sw	a5,0(s0)
}
10001b8a:	4472                	lw	s0,28(sp)
10001b8c:	5082                	lw	ra,32(sp)
10001b8e:	44e2                	lw	s1,24(sp)
10001b90:	02410113          	addi	sp,sp,36
    go_on();
10001b94:	bedfe06f          	j	10000780 <go_on>
uint32_t group_diag_ms_since_tx(void) { return diag_tx_n ? (uint32_t)(NOW() - diag_tx_t) / 1000U : 999999U; }
10001b98:	000f47b7          	lui	a5,0xf4
10001b9c:	23f78793          	addi	a5,a5,575 # f423f <__ROM_SIZE+0xb423f>
10001ba0:	b781                	j	10001ae0 <motion+0x40>
10001ba2:	5082                	lw	ra,32(sp)
10001ba4:	4472                	lw	s0,28(sp)
10001ba6:	44e2                	lw	s1,24(sp)
10001ba8:	02410113          	addi	sp,sp,36
10001bac:	8082                	ret

10001bae <dev_sim_i2c_read_reg>:
    return true;
}

/* 레지스터 읽기 */
bool dev_sim_i2c_read_reg(uint8_t reg_addr, uint8_t *data)
{
10001bae:	1131                	addi	sp,sp,-20
10001bb0:	c622                	sw	s0,12(sp)
10001bb2:	c806                	sw	ra,16(sp)
10001bb4:	c426                	sw	s1,8(sp)
10001bb6:	842a                	mv	s0,a0
10001bb8:	c22e                	sw	a1,4(sp)
    uint8_t addr_w = (IIC_DEVICE_ADDR << 1) | 0x00;
    uint8_t addr_r = (IIC_DEVICE_ADDR << 1) | 0x01;

    // Step1: 레지스터 주소 쓰기 (쓰기 방향)
    sim_i2c_start();
10001bba:	a16ff0ef          	jal	10000dd0 <sim_i2c_start>
    if (!sim_i2c_write_byte(addr_w)) {
10001bbe:	05000513          	li	a0,80
10001bc2:	a78ff0ef          	jal	10000e3a <sim_i2c_write_byte>
10001bc6:	ed19                	bnez	a0,10001be4 <dev_sim_i2c_read_reg+0x36>
        sim_i2c_stop();
10001bc8:	a44ff0ef          	jal	10000e0c <sim_i2c_stop>
		log_printf("r_write_addr_w_fail\n");
10001bcc:	10005537          	lui	a0,0x10005
10001bd0:	5fc50513          	addi	a0,a0,1532 # 100055fc <k_bq2+0x10c>
        return false;
    }
    if (!sim_i2c_write_byte(reg_addr)) {
        sim_i2c_stop();
		log_printf("r_write_reg_addr_fail\n");
10001bd4:	3495                	jal	10001638 <log_printf>
        return false;
10001bd6:	c002                	sw	zero,0(sp)
    // Step3: 데이터 읽기
	*data = sim_i2c_read_byte(0);  // 마지막 바이트는 NACK 송신

    sim_i2c_stop();
    return true;
}
10001bd8:	40c2                	lw	ra,16(sp)
10001bda:	4432                	lw	s0,12(sp)
10001bdc:	4502                	lw	a0,0(sp)
10001bde:	44a2                	lw	s1,8(sp)
10001be0:	0151                	addi	sp,sp,20
10001be2:	8082                	ret
    if (!sim_i2c_write_byte(reg_addr)) {
10001be4:	8522                	mv	a0,s0
10001be6:	a54ff0ef          	jal	10000e3a <sim_i2c_write_byte>
10001bea:	e901                	bnez	a0,10001bfa <dev_sim_i2c_read_reg+0x4c>
        sim_i2c_stop();
10001bec:	a20ff0ef          	jal	10000e0c <sim_i2c_stop>
		log_printf("r_write_reg_addr_fail\n");
10001bf0:	10005537          	lui	a0,0x10005
10001bf4:	61450513          	addi	a0,a0,1556 # 10005614 <k_bq2+0x124>
10001bf8:	bff1                	j	10001bd4 <dev_sim_i2c_read_reg+0x26>
    sim_i2c_start();
10001bfa:	9d6ff0ef          	jal	10000dd0 <sim_i2c_start>
    if (!sim_i2c_write_byte(addr_r)) {
10001bfe:	05100513          	li	a0,81
10001c02:	a38ff0ef          	jal	10000e3a <sim_i2c_write_byte>
10001c06:	c02a                	sw	a0,0(sp)
10001c08:	e901                	bnez	a0,10001c18 <dev_sim_i2c_read_reg+0x6a>
        sim_i2c_stop();
10001c0a:	a02ff0ef          	jal	10000e0c <sim_i2c_stop>
		log_printf("r_write_addr_r_fail\n");
10001c0e:	10005537          	lui	a0,0x10005
10001c12:	62c50513          	addi	a0,a0,1580 # 1000562c <k_bq2+0x13c>
10001c16:	bf7d                	j	10001bd4 <dev_sim_i2c_read_reg+0x26>
    sda_release_high();           // SDA 를 놓고 수신 준비
10001c18:	8aeff0ef          	jal	10000cc6 <sda_release_high>
    delay_us(1);
10001c1c:	4505                	li	a0,1
10001c1e:	0ffff097          	auipc	ra,0xffff
10001c22:	f88080e7          	jalr	-120(ra) # 20000ba6 <delay_us>
    for (bit = 0; bit < 8; bit++) {
10001c26:	4401                	li	s0,0
    uint8_t byte = 0;
10001c28:	4481                	li	s1,0
        scl_release_high();
10001c2a:	892ff0ef          	jal	10000cbc <scl_release_high>
        delay_us(2);
10001c2e:	4509                	li	a0,2
10001c30:	0ffff097          	auipc	ra,0xffff
10001c34:	f76080e7          	jalr	-138(ra) # 20000ba6 <delay_us>
	uint32_t read_gpio_val = GPIO_INOUT->GPIO_I;
10001c38:	40010737          	lui	a4,0x40010
10001c3c:	5314                	lw	a3,32(a4)
    return gpio_read_bits(s_sda_mask);
10001c3e:	20002737          	lui	a4,0x20002
	if(gpio_bits&read_gpio_val)
10001c42:	b4072703          	lw	a4,-1216(a4) # 20001b40 <s_sda_mask>
10001c46:	8ef9                	and	a3,a3,a4
10001c48:	00149713          	slli	a4,s1,0x1
            byte <<= 1;
10001c4c:	0ff77493          	zext.b	s1,a4
10001c50:	c689                	beqz	a3,10001c5a <dev_sim_i2c_read_reg+0xac>
            byte = (byte << 1) | 0x01;
10001c52:	00176713          	ori	a4,a4,1
10001c56:	0ff77493          	zext.b	s1,a4
        scl_output_low();
10001c5a:	933fe0ef          	jal	1000058c <scl_output_low>
        delay_us(1);
10001c5e:	4505                	li	a0,1
10001c60:	0ffff097          	auipc	ra,0xffff
10001c64:	f46080e7          	jalr	-186(ra) # 20000ba6 <delay_us>
    for (bit = 0; bit < 8; bit++) {
10001c68:	00140793          	addi	a5,s0,1
10001c6c:	0ff7f413          	zext.b	s0,a5
10001c70:	4721                	li	a4,8
10001c72:	fae41ce3          	bne	s0,a4,10001c2a <dev_sim_i2c_read_reg+0x7c>
        sda_release_high();       // NACK: SDA 놓음 (풀업으로 High)
10001c76:	850ff0ef          	jal	10000cc6 <sda_release_high>
    delay_us(1);
10001c7a:	4505                	li	a0,1
10001c7c:	0ffff097          	auipc	ra,0xffff
10001c80:	f2a080e7          	jalr	-214(ra) # 20000ba6 <delay_us>
    scl_release_high();
10001c84:	838ff0ef          	jal	10000cbc <scl_release_high>
    delay_us(2);
10001c88:	4509                	li	a0,2
10001c8a:	0ffff097          	auipc	ra,0xffff
10001c8e:	f1c080e7          	jalr	-228(ra) # 20000ba6 <delay_us>
    scl_output_low();
10001c92:	8fbfe0ef          	jal	1000058c <scl_output_low>
    delay_us(1);
10001c96:	4505                	li	a0,1
10001c98:	0ffff097          	auipc	ra,0xffff
10001c9c:	f0e080e7          	jalr	-242(ra) # 20000ba6 <delay_us>
    sda_release_high();           // SDA 놓음
10001ca0:	826ff0ef          	jal	10000cc6 <sda_release_high>
	*data = sim_i2c_read_byte(0);  // 마지막 바이트는 NACK 송신
10001ca4:	4792                	lw	a5,4(sp)
10001ca6:	00978023          	sb	s1,0(a5)
    sim_i2c_stop();
10001caa:	962ff0ef          	jal	10000e0c <sim_i2c_stop>
    return true;
10001cae:	b72d                	j	10001bd8 <dev_sim_i2c_read_reg+0x2a>

10001cb0 <dev_sim_i2c_write_reg.isra.0>:
bool dev_sim_i2c_write_reg(uint8_t reg_addr, uint8_t data)
10001cb0:	1151                	addi	sp,sp,-12
10001cb2:	c222                	sw	s0,4(sp)
10001cb4:	c026                	sw	s1,0(sp)
10001cb6:	c406                	sw	ra,8(sp)
10001cb8:	84aa                	mv	s1,a0
10001cba:	842e                	mv	s0,a1
    sim_i2c_start();
10001cbc:	914ff0ef          	jal	10000dd0 <sim_i2c_start>
    if (!sim_i2c_write_byte(addr_w)) {
10001cc0:	05000513          	li	a0,80
10001cc4:	976ff0ef          	jal	10000e3a <sim_i2c_write_byte>
10001cc8:	ed01                	bnez	a0,10001ce0 <dev_sim_i2c_write_reg.isra.0+0x30>
        sim_i2c_stop();
10001cca:	942ff0ef          	jal	10000e0c <sim_i2c_stop>
		log_printf("write_addr_w_fail\n");
10001cce:	10005537          	lui	a0,0x10005
10001cd2:	64450513          	addi	a0,a0,1604 # 10005644 <k_bq2+0x154>
}
10001cd6:	4412                	lw	s0,4(sp)
10001cd8:	40a2                	lw	ra,8(sp)
10001cda:	4482                	lw	s1,0(sp)
10001cdc:	0131                	addi	sp,sp,12
		log_printf("write_reg_addr_fail\n");
10001cde:	baa9                	j	10001638 <log_printf>
    if (!sim_i2c_write_byte(reg_addr)) {
10001ce0:	8526                	mv	a0,s1
10001ce2:	958ff0ef          	jal	10000e3a <sim_i2c_write_byte>
10001ce6:	e901                	bnez	a0,10001cf6 <dev_sim_i2c_write_reg.isra.0+0x46>
        sim_i2c_stop();
10001ce8:	924ff0ef          	jal	10000e0c <sim_i2c_stop>
		log_printf("write_reg_addr_fail\n");
10001cec:	10005537          	lui	a0,0x10005
10001cf0:	65850513          	addi	a0,a0,1624 # 10005658 <k_bq2+0x168>
10001cf4:	b7cd                	j	10001cd6 <dev_sim_i2c_write_reg.isra.0+0x26>
	if (!sim_i2c_write_byte(data)) {
10001cf6:	8522                	mv	a0,s0
10001cf8:	942ff0ef          	jal	10000e3a <sim_i2c_write_byte>
10001cfc:	e901                	bnez	a0,10001d0c <dev_sim_i2c_write_reg.isra.0+0x5c>
		sim_i2c_stop();
10001cfe:	90eff0ef          	jal	10000e0c <sim_i2c_stop>
		log_printf("write_data_fail\n");
10001d02:	10005537          	lui	a0,0x10005
10001d06:	67050513          	addi	a0,a0,1648 # 10005670 <k_bq2+0x180>
10001d0a:	b7f1                	j	10001cd6 <dev_sim_i2c_write_reg.isra.0+0x26>
}
10001d0c:	4412                	lw	s0,4(sp)
10001d0e:	40a2                	lw	ra,8(sp)
10001d10:	4482                	lw	s1,0(sp)
10001d12:	0131                	addi	sp,sp,12
    sim_i2c_stop();
10001d14:	8f8ff06f          	j	10000e0c <sim_i2c_stop>

10001d18 <wr_verify>:
{
10001d18:	1131                	addi	sp,sp,-20
10001d1a:	c622                	sw	s0,12(sp)
10001d1c:	c426                	sw	s1,8(sp)
10001d1e:	c806                	sw	ra,16(sp)
10001d20:	c02a                	sw	a0,0(sp)
10001d22:	84ae                	mv	s1,a1
    for (uint32_t n = 0; n < 5; n++) {
10001d24:	4401                	li	s0,0
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10001d26:	4502                	lw	a0,0(sp)
10001d28:	85a6                	mv	a1,s1
        uint8_t rd = 0;
10001d2a:	000103a3          	sb	zero,7(sp)
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10001d2e:	3749                	jal	10001cb0 <dev_sim_i2c_write_reg.isra.0>
        if (dev_sim_i2c_read_reg(reg, &rd) && rd == val) return 1;
10001d30:	4502                	lw	a0,0(sp)
10001d32:	00710593          	addi	a1,sp,7
10001d36:	3da5                	jal	10001bae <dev_sim_i2c_read_reg>
10001d38:	c919                	beqz	a0,10001d4e <wr_verify+0x36>
10001d3a:	00714703          	lbu	a4,7(sp)
10001d3e:	00971863          	bne	a4,s1,10001d4e <wr_verify+0x36>
10001d42:	4505                	li	a0,1
}
10001d44:	40c2                	lw	ra,16(sp)
10001d46:	4432                	lw	s0,12(sp)
10001d48:	44a2                	lw	s1,8(sp)
10001d4a:	0151                	addi	sp,sp,20
10001d4c:	8082                	ret
    for (uint32_t n = 0; n < 5; n++) {
10001d4e:	0405                	addi	s0,s0,1
10001d50:	4715                	li	a4,5
10001d52:	fce41ae3          	bne	s0,a4,10001d26 <wr_verify+0xe>
    return 0;
10001d56:	4501                	li	a0,0
10001d58:	b7f5                	j	10001d44 <wr_verify+0x2c>

10001d5a <at10_set_threshold>:
#else
uint32_t at10_threshold_reg(uint32_t sens) { (void)sens; return 0; }
#endif

uint32_t at10_set_threshold(uint32_t sens)
{
10001d5a:	1151                	addi	sp,sp,-12
10001d5c:	c406                	sw	ra,8(sp)
10001d5e:	c222                	sw	s0,4(sp)
10001d60:	c026                	sw	s1,0(sp)
    uint32_t fail = 0;
#if (DETECT_SOURCE != SRC_FILT)
    uint32_t thr = at10_threshold_reg(sens);
10001d62:	ea2fe0ef          	jal	10000404 <at10_threshold_reg>
10001d66:	84aa                	mv	s1,a0
    if (!wr_verify(0x6E, 0xA0 | 0x40))      fail |= 0x01;   /* 원본 0xA0 + bit6 (임계 레지스터 사용) */
10001d68:	0e000593          	li	a1,224
10001d6c:	06e00513          	li	a0,110
10001d70:	3765                	jal	10001d18 <wr_verify>
10001d72:	842a                	mv	s0,a0
    if (!wr_verify(0x0F, (uint8_t)thr))     fail |= 0x02;
10001d74:	0ff4f593          	zext.b	a1,s1
10001d78:	453d                	li	a0,15
10001d7a:	3f79                	jal	10001d18 <wr_verify>
10001d7c:	c505                	beqz	a0,10001da4 <at10_set_threshold+0x4a>
10001d7e:	00144413          	xori	s0,s0,1
    if (!wr_verify(0x10, (uint8_t)(thr >> 8))) fail |= 0x04;
10001d82:	0084d593          	srli	a1,s1,0x8
10001d86:	0ff5f593          	zext.b	a1,a1
10001d8a:	4541                	li	a0,16
10001d8c:	0ff47413          	zext.b	s0,s0
10001d90:	3761                	jal	10001d18 <wr_verify>
10001d92:	e119                	bnez	a0,10001d98 <at10_set_threshold+0x3e>
10001d94:	00446413          	ori	s0,s0,4
#else
    (void)sens;
#endif
    return fail;
}
10001d98:	40a2                	lw	ra,8(sp)
10001d9a:	8522                	mv	a0,s0
10001d9c:	4412                	lw	s0,4(sp)
10001d9e:	4482                	lw	s1,0(sp)
10001da0:	0131                	addi	sp,sp,12
10001da2:	8082                	ret
    if (!wr_verify(0x0F, (uint8_t)thr))     fail |= 0x02;
10001da4:	00344413          	xori	s0,s0,3
10001da8:	bfe9                	j	10001d82 <at10_set_threshold+0x28>

10001daa <at10_soft_reset>:
{
10001daa:	1171                	addi	sp,sp,-4
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10001dac:	4581                	li	a1,0
10001dae:	4501                	li	a0,0
{
10001db0:	c006                	sw	ra,0(sp)
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10001db2:	3dfd                	jal	10001cb0 <dev_sim_i2c_write_reg.isra.0>
}
10001db4:	4082                	lw	ra,0(sp)
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10001db6:	4585                	li	a1,1
10001db8:	4501                	li	a0,0
}
10001dba:	0111                	addi	sp,sp,4
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10001dbc:	bdd5                	j	10001cb0 <dev_sim_i2c_write_reg.isra.0>

10001dbe <TIMER1_Handler>:
    }
}

/* 레이더 샘플 + 조도 */
ATTRIBUTE_ISR void TIMER1_Handler(void)
{
10001dbe:	fcc10113          	addi	sp,sp,-52
10001dc2:	d022                	sw	s0,32(sp)
10001dc4:	d806                	sw	ra,48(sp)
10001dc6:	d616                	sw	t0,44(sp)
10001dc8:	d41a                	sw	t1,40(sp)
10001dca:	d21e                	sw	t2,36(sp)
10001dcc:	ce26                	sw	s1,28(sp)
10001dce:	cc2a                	sw	a0,24(sp)
10001dd0:	ca2e                	sw	a1,20(sp)
10001dd2:	c832                	sw	a2,16(sp)
10001dd4:	c636                	sw	a3,12(sp)
10001dd6:	c43a                	sw	a4,8(sp)
10001dd8:	c23e                	sw	a5,4(sp)
10001dda:	20001437          	lui	s0,0x20001
    if (!is_gpadc_ilde()) return 0;
10001dde:	19e030ef          	jal	10004f7c <is_gpadc_ilde>
10001de2:	7ec40413          	addi	s0,s0,2028 # 200017ec <state>
10001de6:	c131                	beqz	a0,10001e2a <TIMER1_Handler+0x6c>
    *mv = gpadc_get_sample(RADAR_ADC_CHANNEL);
10001de8:	4505                	li	a0,1
10001dea:	aedfe0ef          	jal	100008d6 <gpadc_get_sample>
10001dee:	84aa                	mv	s1,a0
    set_gpadc_idle();
10001df0:	19c030ef          	jal	10004f8c <set_gpadc_idle>
    if (!adc_read(&mv) || mv == 0 || mv > RADAR_ADC_MAX_MV) return;
10001df4:	fff48793          	addi	a5,s1,-1 # c4ffffff <__StackTop+0xa4ffbfff>
10001df8:	07c2                	slli	a5,a5,0x10
10001dfa:	83c1                	srli	a5,a5,0x10
10001dfc:	51300713          	li	a4,1299
10001e00:	02f76563          	bltu	a4,a5,10001e2a <TIMER1_Handler+0x6c>
    nx = (uint8_t)((fifo_wr + 1U) % FIFO_NUM);
10001e04:	54944783          	lbu	a5,1353(s0)
    if (nx == fifo_rd) return;                  /* 꽉 차면 버림 */
10001e08:	54844703          	lbu	a4,1352(s0)
    nx = (uint8_t)((fifo_wr + 1U) % FIFO_NUM);
10001e0c:	0785                	addi	a5,a5,1
10001e0e:	8bbd                	andi	a5,a5,15
    if (nx == fifo_rd) return;                  /* 꽉 차면 버림 */
10001e10:	00e78d63          	beq	a5,a4,10001e2a <TIMER1_Handler+0x6c>
    fifo[fifo_wr] = (uint16_t)(mv << 3);
10001e14:	54944703          	lbu	a4,1353(s0)
10001e18:	048e                	slli	s1,s1,0x3
10001e1a:	04c2                	slli	s1,s1,0x10
10001e1c:	0706                	slli	a4,a4,0x1
10001e1e:	80c1                	srli	s1,s1,0x10
10001e20:	9722                	add	a4,a4,s0
10001e22:	54971623          	sh	s1,1356(a4)
    fifo_wr = nx;
10001e26:	54f404a3          	sb	a5,1353(s0)
    static uint8_t ls_div;

    dev_radar_sample_isr();
    if (++ls_div >= LS_EVERY) {
10001e2a:	62844783          	lbu	a5,1576(s0)
10001e2e:	07c00713          	li	a4,124
10001e32:	0785                	addi	a5,a5,1
10001e34:	0ff7f793          	zext.b	a5,a5
10001e38:	02f76863          	bltu	a4,a5,10001e68 <TIMER1_Handler+0xaa>
10001e3c:	62f40423          	sb	a5,1576(s0)
        ls_div = 0;
        dev_ls_sample_isr(cfg.lux_mv);
    }
    timerx_int_clear(TIMER1);
}
10001e40:	5402                	lw	s0,32(sp)
	*(volatile uint8_t*)(TIMER_BASE + 0x0C + (TIMERx * 0x14));
10001e42:	410087b7          	lui	a5,0x41008
10001e46:	0207c783          	lbu	a5,32(a5) # 41008020 <__StackTop+0x21004020>
10001e4a:	50c2                	lw	ra,48(sp)
10001e4c:	52b2                	lw	t0,44(sp)
10001e4e:	5322                	lw	t1,40(sp)
10001e50:	5392                	lw	t2,36(sp)
10001e52:	44f2                	lw	s1,28(sp)
10001e54:	4562                	lw	a0,24(sp)
10001e56:	45d2                	lw	a1,20(sp)
10001e58:	4642                	lw	a2,16(sp)
10001e5a:	46b2                	lw	a3,12(sp)
10001e5c:	4722                	lw	a4,8(sp)
10001e5e:	4792                	lw	a5,4(sp)
10001e60:	03410113          	addi	sp,sp,52
10001e64:	30200073          	mret
        dev_ls_sample_isr(cfg.lux_mv);
10001e68:	02045483          	lhu	s1,32(s0)
        ls_div = 0;
10001e6c:	62040423          	sb	zero,1576(s0)
    if (is_gpadc_ilde()) {
10001e70:	10c030ef          	jal	10004f7c <is_gpadc_ilde>
10001e74:	c929                	beqz	a0,10001ec6 <TIMER1_Handler+0x108>
        uint32_t raw = gpadc_get_sample(LS_ADC_CHANNEL);
10001e76:	4511                	li	a0,4
10001e78:	a5ffe0ef          	jal	100008d6 <gpadc_get_sample>
10001e7c:	c02a                	sw	a0,0(sp)
        set_gpadc_idle();
10001e7e:	10e030ef          	jal	10004f8c <set_gpadc_idle>
        uint32_t diff = raw > avg ? raw - avg : avg - raw;
10001e82:	4ec42783          	lw	a5,1260(s0)
10001e86:	4502                	lw	a0,0(sp)
10001e88:	40a786b3          	sub	a3,a5,a0
10001e8c:	00a7f463          	bgeu	a5,a0,10001e94 <TIMER1_Handler+0xd6>
10001e90:	40f506b3          	sub	a3,a0,a5
        if (avg != 0 && diff > avg * 30U / 100U && ++rejects <= 3) {
10001e94:	cf9d                	beqz	a5,10001ed2 <TIMER1_Handler+0x114>
10001e96:	4779                	li	a4,30
10001e98:	02e78733          	mul	a4,a5,a4
10001e9c:	06400613          	li	a2,100
10001ea0:	02c75733          	divu	a4,a4,a2
10001ea4:	02d77763          	bgeu	a4,a3,10001ed2 <TIMER1_Handler+0x114>
10001ea8:	62944703          	lbu	a4,1577(s0)
10001eac:	468d                	li	a3,3
10001eae:	0705                	addi	a4,a4,1
10001eb0:	0ff77713          	zext.b	a4,a4
10001eb4:	62e404a3          	sb	a4,1577(s0)
10001eb8:	00e6ed63          	bltu	a3,a4,10001ed2 <TIMER1_Handler+0x114>
            avg = push(avg);
10001ebc:	853e                	mv	a0,a5
            avg = push(raw);
10001ebe:	dc0fe0ef          	jal	1000047e <push>
10001ec2:	4ea42623          	sw	a0,1260(s0)
    status = (avg < threshold_mv) ? LIGHT_SENSOR_BRIGHT : LIGHT_SENSOR_DARK;
10001ec6:	4ec42783          	lw	a5,1260(s0)
10001eca:	0097b4b3          	sltu	s1,a5,s1
10001ece:	d404                	sw	s1,40(s0)
}
10001ed0:	bf85                	j	10001e40 <TIMER1_Handler+0x82>
            rejects = 0;
10001ed2:	620404a3          	sb	zero,1577(s0)
10001ed6:	b7e5                	j	10001ebe <TIMER1_Handler+0x100>

10001ed8 <TIMER0_Handler>:

ATTRIBUTE_ISR void TIMER0_Handler(void)
{
10001ed8:	1171                	addi	sp,sp,-4
10001eda:	c03e                	sw	a5,0(sp)
10001edc:	410087b7          	lui	a5,0x41008
10001ee0:	00c7c783          	lbu	a5,12(a5) # 4100800c <__StackTop+0x2100400c>
    timerx_int_clear(TIMER0);
}
10001ee4:	4782                	lw	a5,0(sp)
10001ee6:	0111                	addi	sp,sp,4
10001ee8:	30200073          	mret

10001eec <TIMER2_Handler>:

ATTRIBUTE_ISR void TIMER2_Handler(void)
{
10001eec:	fd810113          	addi	sp,sp,-40
10001ef0:	ca2a                	sw	a0,20(sp)
    timer_disable(TIMER2);
10001ef2:	4509                	li	a0,2
{
10001ef4:	c03e                	sw	a5,0(sp)
10001ef6:	d206                	sw	ra,36(sp)
10001ef8:	d016                	sw	t0,32(sp)
10001efa:	ce1a                	sw	t1,28(sp)
10001efc:	cc1e                	sw	t2,24(sp)
10001efe:	c82e                	sw	a1,16(sp)
10001f00:	c632                	sw	a2,12(sp)
10001f02:	c436                	sw	a3,8(sp)
10001f04:	c23a                	sw	a4,4(sp)
    timer_disable(TIMER2);
10001f06:	e9efe0ef          	jal	100005a4 <timer_disable>
10001f0a:	410087b7          	lui	a5,0x41008
10001f0e:	0347c783          	lbu	a5,52(a5) # 41008034 <__StackTop+0x21004034>
    timerx_int_clear(TIMER2);
}
10001f12:	5092                	lw	ra,36(sp)
10001f14:	5282                	lw	t0,32(sp)
10001f16:	4372                	lw	t1,28(sp)
10001f18:	43e2                	lw	t2,24(sp)
10001f1a:	4552                	lw	a0,20(sp)
10001f1c:	45c2                	lw	a1,16(sp)
10001f1e:	4632                	lw	a2,12(sp)
10001f20:	46a2                	lw	a3,8(sp)
10001f22:	4712                	lw	a4,4(sp)
10001f24:	4782                	lw	a5,0(sp)
10001f26:	02810113          	addi	sp,sp,40
10001f2a:	30200073          	mret

10001f2e <UART1_Handler>:

ATTRIBUTE_ISR void UART1_Handler(void) {}
10001f2e:	30200073          	mret

10001f32 <WDT_Handler>:
ATTRIBUTE_ISR void GPADC_Handler(void) {}
ATTRIBUTE_ISR void WDT_Handler(void) {}
10001f32:	30200073          	mret

10001f36 <TIMER3_Handler>:
ATTRIBUTE_ISR void TIMER3_Handler(void) {}
10001f36:	30200073          	mret

10001f3a <TIMER4_Handler>:
ATTRIBUTE_ISR void TIMER4_Handler(void) {}
10001f3a:	30200073          	mret

10001f3e <TIMER5_Handler>:
ATTRIBUTE_ISR void TIMER5_Handler(void) {}
10001f3e:	30200073          	mret

10001f42 <TIMER6_Handler>:
ATTRIBUTE_ISR void TIMER6_Handler(void) {}
10001f42:	30200073          	mret

10001f46 <TIMER7_Handler>:
ATTRIBUTE_ISR void TIMER7_Handler(void) {}
10001f46:	30200073          	mret

10001f4a <strlen>:
{
10001f4a:	872a                	mv	a4,a0
    while(str[c++] != '\0');
10001f4c:	4781                	li	a5,0
10001f4e:	853e                	mv	a0,a5
10001f50:	0785                	addi	a5,a5,1
10001f52:	00f706b3          	add	a3,a4,a5
10001f56:	fff6c683          	lbu	a3,-1(a3)
10001f5a:	faf5                	bnez	a3,10001f4e <strlen+0x4>
}
10001f5c:	8082                	ret

10001f5e <puts>:
{
10001f5e:	1161                	addi	sp,sp,-8
10001f60:	c206                	sw	ra,4(sp)
10001f62:	c022                	sw	s0,0(sp)
10001f64:	842a                	mv	s0,a0
    uart_send(LOG_UART, (void *)str, strlen(str));
10001f66:	37d5                	jal	10001f4a <strlen>
10001f68:	85aa                	mv	a1,a0
10001f6a:	8522                	mv	a0,s0
10001f6c:	d65fe0ef          	jal	10000cd0 <uart_send.constprop.0>
    uart_send(LOG_UART, "\n", 1);
10001f70:	10006537          	lui	a0,0x10006
10001f74:	8d450513          	addi	a0,a0,-1836 # 100058d4 <k_bq2+0x3e4>
10001f78:	4585                	li	a1,1
10001f7a:	d57fe0ef          	jal	10000cd0 <uart_send.constprop.0>
}
10001f7e:	4092                	lw	ra,4(sp)
10001f80:	4402                	lw	s0,0(sp)
10001f82:	4501                	li	a0,0
10001f84:	0121                	addi	sp,sp,8
10001f86:	8082                	ret

10001f88 <main>:
    dev_wdt_feed();
    lamp_seq_start(SEQ_BOOT, 1);    /* → 30 % → 점등 → 소등 → 대기 */
}

int main(void)
{
10001f88:	fbc10113          	addi	sp,sp,-68
10001f8c:	c086                	sw	ra,64(sp)
10001f8e:	de22                	sw	s0,60(sp)
10001f90:	dc26                	sw	s1,56(sp)
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10001f92:	400107b7          	lui	a5,0x40010
10001f96:	02800713          	li	a4,40
10001f9a:	20e78423          	sb	a4,520(a5) # 40010208 <__StackTop+0x2000c208>
10001f9e:	4725                	li	a4,9
10001fa0:	20e784a3          	sb	a4,521(a5)
    SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = 1;
10001fa4:	400006b7          	lui	a3,0x40000
10001fa8:	52dc                	lw	a5,36(a3)
10001faa:	767d                	lui	a2,0xfffff
10001fac:	3ff60613          	addi	a2,a2,1023 # fffff3ff <__StackTop+0xdfffb3ff>
10001fb0:	8ff1                	and	a5,a5,a2
10001fb2:	4007e793          	ori	a5,a5,1024
10001fb6:	d2dc                	sw	a5,36(a3)
	RESET_UART(uart_id);
10001fb8:	40000793          	li	a5,1024
10001fbc:	c69c                	sw	a5,8(a3)
10001fbe:	d202                	sw	zero,36(sp)
10001fc0:	5792                	lw	a5,36(sp)
10001fc2:	7cf75363          	bge	a4,a5,10002788 <main+0x800>
10001fc6:	400006b7          	lui	a3,0x40000
10001fca:	0006a423          	sw	zero,8(a3) # 40000008 <__StackTop+0x1fffc008>
    if( SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL == 2)
10001fce:	52dc                	lw	a5,36(a3)
10001fd0:	4709                	li	a4,2
10001fd2:	83a9                	srli	a5,a5,0xa
10001fd4:	8b8d                	andi	a5,a5,3
10001fd6:	7ae79e63          	bne	a5,a4,10002792 <main+0x80a>
        return 48000000;
10001fda:	02dc7737          	lui	a4,0x2dc7
10001fde:	c0070713          	addi	a4,a4,-1024 # 2dc6c00 <__ROM_SIZE+0x2d86c00>
    if( SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL == 2)
10001fe2:	52dc                	lw	a5,36(a3)
    NVIC_SetPriority(irq_n, IRQ_HIGH_PRIORITY);
10001fe4:	4561                	li	a0,24
    UARTx->LCR_b.DLAB = 1;
10001fe6:	410017b7          	lui	a5,0x41001
10001fea:	00c7c683          	lbu	a3,12(a5) # 4100100c <__StackTop+0x20ffd00c>
 *        - BIT2: Watchdog reset
 *        - BIT3: Software reset
 */
uint32_t get_reset_flag(void) 
{
    return AON_CTRL->CPU_RST_RCD;
10001fee:	40080437          	lui	s0,0x40080
10001ff2:	f806e693          	ori	a3,a3,-128
10001ff6:	00d78623          	sb	a3,12(a5)
    int divisor = ((get_uart_clk() / baudrate) >> 4);
10001ffa:	66f1                	lui	a3,0x1c
10001ffc:	20068693          	addi	a3,a3,512 # 1c200 <hal_clock.c.004ce809+0x3162>
10002000:	02d75733          	divu	a4,a4,a3
10002004:	8311                	srli	a4,a4,0x4
    UARTx->DLL = divisor & 0xff;
10002006:	0ff77713          	zext.b	a4,a4
1000200a:	00e78023          	sb	a4,0(a5)
    UARTx->DLH = (divisor >> 8) & 0xff;
1000200e:	00078223          	sb	zero,4(a5)
    UARTx->DLF = fract;
10002012:	0c078023          	sb	zero,192(a5)
    UARTx->LCR_b.DLAB = 0;
10002016:	00c7c703          	lbu	a4,12(a5)
1000201a:	07f77713          	andi	a4,a4,127
1000201e:	00e78623          	sb	a4,12(a5)
    UARTx->LCR &= (~LCR_PARITY_ENABLE);
10002022:	00c7c703          	lbu	a4,12(a5)
10002026:	0f777713          	andi	a4,a4,247
1000202a:	00e78623          	sb	a4,12(a5)
    UARTx->LCR |= LCR_WORD_SIZE_8;
1000202e:	00c7c703          	lbu	a4,12(a5)
10002032:	00376713          	ori	a4,a4,3
10002036:	00e78623          	sb	a4,12(a5)
    UARTx->LCR &= LCR_STOP_BIT1;
1000203a:	00c7c703          	lbu	a4,12(a5)
1000203e:	0fb77713          	andi	a4,a4,251
10002042:	00e78623          	sb	a4,12(a5)
    UARTx->IER_b.ERBFI = 0;
10002046:	0047c703          	lbu	a4,4(a5)
1000204a:	9b79                	andi	a4,a4,-2
1000204c:	00e78223          	sb	a4,4(a5)
    UARTx->IER_b.ETBEI = 0;
10002050:	0047c703          	lbu	a4,4(a5)
10002054:	9b75                	andi	a4,a4,-3
10002056:	00e78223          	sb	a4,4(a5)
    UARTx->FCR_b.FIFOE = 0x1;
1000205a:	0087c703          	lbu	a4,8(a5)
1000205e:	00176713          	ori	a4,a4,1
10002062:	00e78423          	sb	a4,8(a5)
    UARTx->FCR_b.RT = 1;
10002066:	0087c703          	lbu	a4,8(a5)
1000206a:	03f77713          	andi	a4,a4,63
1000206e:	04076713          	ori	a4,a4,64
10002072:	00e78423          	sb	a4,8(a5)
    NVIC_SetPriority(irq_n, IRQ_HIGH_PRIORITY);
10002076:	bd5fe0ef          	jal	10000c4a <csi_vic_set_prio.constprop.0>
    CLIC->CLICINT[IRQn].IE |= CLIC_INTIE_IE_Msk;
1000207a:	e0801737          	lui	a4,0xe0801
1000207e:	06174783          	lbu	a5,97(a4) # e0801061 <__StackTop+0xc07fd061>
#if (LOG_ENABLE)
    log_dbg_init();
    log_printf("10N20 V1.4.1 RF_WD:%d (%s %s)\n", RF_WATCHDOG, __DATE__, __TIME__);
10002082:	100056b7          	lui	a3,0x10005
10002086:	10005637          	lui	a2,0x10005
1000208a:	0017e793          	ori	a5,a5,1
1000208e:	10005537          	lui	a0,0x10005
10002092:	06f700a3          	sb	a5,97(a4)
10002096:	68468693          	addi	a3,a3,1668 # 10005684 <k_bq2+0x194>
1000209a:	69060613          	addi	a2,a2,1680 # 10005690 <k_bq2+0x1a0>
1000209e:	4585                	li	a1,1
100020a0:	69c50513          	addi	a0,a0,1692 # 1000569c <k_bq2+0x1ac>
100020a4:	d94ff0ef          	jal	10001638 <log_printf>
    log_printf("SDK_VERSION:%x SDK_DATE:%x\n", SDK_VERSION, SDK_DATE);
100020a8:	20260637          	lui	a2,0x20260
100020ac:	65c1                	lui	a1,0x10
100020ae:	10005537          	lui	a0,0x10005
100020b2:	61760613          	addi	a2,a2,1559 # 20260617 <__StackTop+0x25c617>
100020b6:	10158593          	addi	a1,a1,257 # 10101 <driver_gpio.c.c9fe5133+0x1b25>
100020ba:	6bc50513          	addi	a0,a0,1724 # 100056bc <k_bq2+0x1cc>
100020be:	d7aff0ef          	jal	10001638 <log_printf>
100020c2:	08045583          	lhu	a1,128(s0) # 40080080 <__StackTop+0x2007c080>
#endif
#if (DIAG_LOG)
    log_printf("RESET record:%x\n", get_reset_flag());  /* 지난 리셋의 원인 비트 */
100020c6:	10005537          	lui	a0,0x10005
100020ca:	6d850513          	addi	a0,a0,1752 # 100056d8 <k_bq2+0x1e8>
100020ce:	d6aff0ef          	jal	10001638 <log_printf>
 * 
 * @note Write 1 to corresponding bits to clear status
 */
void clear_reset_flag(uint32_t d) 
{
    AON_CTRL->CPU_RST_CLR = d;
100020d2:	3ff00793          	li	a5,1023
100020d6:	08f41223          	sh	a5,132(s0)
void group_init(void)
{
    static const uint8_t head[] = { 0x00, 0x00, 0x42, 0x25 };
    static const uint8_t tail[] = { 0x02, 0x01, 0x06, 0x1B, 0x03, 0x00, 0x01 };
#if (RF_WATCHDOG)
    uint8_t *bufs[] = { tx_ir, tx_motion, tx_sync, tx_kick };
100020da:	10005437          	lui	s0,0x10005
    clear_reset_flag(0x3ff);                            /* 지워 두어야 다음 리셋 원인만 남음 */
#endif
    flash_unlock();
100020de:	0fffe097          	auipc	ra,0xfffe
100020e2:	59e080e7          	jalr	1438(ra) # 2000067c <flash_unlock>
100020e6:	16440413          	addi	s0,s0,356 # 10005164 <x100.1>
100020ea:	4641                	li	a2,16
100020ec:	25040593          	addi	a1,s0,592
100020f0:	1028                	addi	a0,sp,40
100020f2:	757020ef          	jal	10005048 <memcpy>
#else
    uint8_t *bufs[] = { tx_ir, tx_motion, tx_sync };
#endif

    for (uint32_t i = 0; i < COUNT(bufs); i++) {
100020f6:	103c                	addi	a5,sp,40
        memcpy(bufs[i], head, sizeof(head));
100020f8:	4384                	lw	s1,0(a5)
100020fa:	4611                	li	a2,4
100020fc:	26040593          	addi	a1,s0,608
10002100:	8526                	mv	a0,s1
10002102:	c23e                	sw	a5,4(sp)
10002104:	745020ef          	jal	10005048 <memcpy>
        memcpy(bufs[i] + 4, MAC_ADDR, 6);
10002108:	4619                	li	a2,6
1000210a:	1003f5b7          	lui	a1,0x1003f
1000210e:	00448513          	addi	a0,s1,4
10002112:	737020ef          	jal	10005048 <memcpy>
        memcpy(bufs[i] + 10, tail, sizeof(tail));
10002116:	461d                	li	a2,7
10002118:	26440593          	addi	a1,s0,612
1000211c:	00a48513          	addi	a0,s1,10
10002120:	729020ef          	jal	10005048 <memcpy>
    for (uint32_t i = 0; i < COUNT(bufs); i++) {
10002124:	4792                	lw	a5,4(sp)
10002126:	1838                	addi	a4,sp,56
10002128:	0791                	addi	a5,a5,4
1000212a:	fcf717e3          	bne	a4,a5,100020f8 <main+0x170>
    }
#if (RF_WATCHDOG)
    frame_fill(tx_kick, GROUP_NONE, 0, 0, 0, 0);
#endif
    rf_private_2g4_init(&rf_cfg);
1000212e:	200007b7          	lui	a5,0x20000
    p[15] = group;
10002132:	200012b7          	lui	t0,0x20001
    rf_private_2g4_init(&rf_cfg);
10002136:	0c078793          	addi	a5,a5,192 # 200000c0 <floor_hold>
    p[15] = group;
1000213a:	7ec28493          	addi	s1,t0,2028 # 200017ec <state>
1000213e:	56fd                	li	a3,-1
    rf_private_2g4_init(&rf_cfg);
10002140:	00878513          	addi	a0,a5,8
    p[15] = group;
10002144:	40d487a3          	sb	a3,1039(s1)
    rf_private_2g4_init(&rf_cfg);
10002148:	c43e                	sw	a5,8(sp)
    p[16] = id;
1000214a:	4004a823          	sw	zero,1040(s1)
    p[20] = (uint8_t)(data >> 8);
1000214e:	40049a23          	sh	zero,1044(s1)
    p[22] = press;
10002152:	40048b23          	sb	zero,1046(s1)
    rf_private_2g4_init(&rf_cfg);
10002156:	64b020ef          	jal	10004fa0 <rf_private_2g4_init>
    rf_2g4_set_tx_power(RF_TX_DBM);
1000215a:	4529                	li	a0,10
1000215c:	5f7020ef          	jal	10004f52 <rf_2g4_set_tx_power>
    rf_private_2g4_rx_data(rf_2g4_rx_data_buf, MAX_RF_LENGTH, rf_cfg.channel);
10002160:	47a2                	lw	a5,8(sp)
10002162:	20002537          	lui	a0,0x20002
10002166:	02700593          	li	a1,39
1000216a:	0087d603          	lhu	a2,8(a5)
1000216e:	fd450513          	addi	a0,a0,-44 # 20001fd4 <rf_2g4_rx_data_buf>
10002172:	4ab020ef          	jal	10004e1c <rf_private_2g4_rx_data>
    s_scl_mask = (1UL << s_scl_pin);
10002176:	001007b7          	lui	a5,0x100
1000217a:	34f4a823          	sw	a5,848(s1)
    s_sda_mask = (1UL << s_sda_pin);
1000217e:	000807b7          	lui	a5,0x80
10002182:	34f4aa23          	sw	a5,852(s1)
    scl_release_high();
10002186:	b37fe0ef          	jal	10000cbc <scl_release_high>
    sda_release_high();
1000218a:	b3dfe0ef          	jal	10000cc6 <sda_release_high>
    delay_us(5);
1000218e:	4515                	li	a0,5
10002190:	0ffff097          	auipc	ra,0xffff
10002194:	a16080e7          	jalr	-1514(ra) # 20000ba6 <delay_us>
    gpadc_channel_Init(LS_ADC_CHANNEL);
10002198:	4511                	li	a0,4
1000219a:	d39fe0ef          	jal	10000ed2 <gpadc_channel_Init>
    }
}

void ir_init(void (*gap_callback)(void))
{
    gap_cb = gap_callback;
1000219e:	200017b7          	lui	a5,0x20001
100021a2:	80c78793          	addi	a5,a5,-2036 # 2000080c <dev_radar_pause>
    gpio_set_input(IR_RECEIVER_PIN, GPIO_MODE_IN_PULL_UP);
100021a6:	4509                	li	a0,2
    gap_cb = gap_callback;
100021a8:	32f4a623          	sw	a5,812(s1)
    gpio_set_input(IR_RECEIVER_PIN, GPIO_MODE_IN_PULL_UP);
100021ac:	ad9fe0ef          	jal	10000c84 <gpio_set_input.constprop.0>
}

void gpio_interrupt_config(uint32_t gpio_bits,GPIO_IT_TYPE_E int_type)
{

	GPIO_INTR->GPIO_IE |= gpio_bits;
100021b0:	400107b7          	lui	a5,0x40010
100021b4:	14078793          	addi	a5,a5,320 # 40010140 <__StackTop+0x2000c140>
100021b8:	4398                	lw	a4,0(a5)
	
	*(uint32_t*)(GPIO_INTR_BASE + int_type) |= gpio_bits;
	
	NVIC_SetPriority(GPIO_IRQn, IRQ_HIGH_PRIORITY);
100021ba:	02000513          	li	a0,32
	GPIO_INTR->GPIO_IE |= gpio_bits;
100021be:	00276713          	ori	a4,a4,2
100021c2:	c398                	sw	a4,0(a5)
	*(uint32_t*)(GPIO_INTR_BASE + int_type) |= gpio_bits;
100021c4:	400107b7          	lui	a5,0x40010
100021c8:	1a078793          	addi	a5,a5,416 # 400101a0 <__StackTop+0x2000c1a0>
100021cc:	4398                	lw	a4,0(a5)
100021ce:	00276713          	ori	a4,a4,2
100021d2:	c398                	sw	a4,0(a5)
	NVIC_SetPriority(GPIO_IRQn, IRQ_HIGH_PRIORITY);
100021d4:	a77fe0ef          	jal	10000c4a <csi_vic_set_prio.constprop.0>
100021d8:	e0801737          	lui	a4,0xe0801
100021dc:	08174783          	lbu	a5,129(a4) # e0801081 <__StackTop+0xc07fd081>
    gpio_interrupt_config(IR_RECEIVER_PIN, GPIO_IT_FALLING);
    log_printf("IR Receiver Init\n");
100021e0:	10005537          	lui	a0,0x10005
100021e4:	6ec50513          	addi	a0,a0,1772 # 100056ec <k_bq2+0x1fc>
100021e8:	0017e793          	ori	a5,a5,1
100021ec:	08f700a3          	sb	a5,129(a4)
100021f0:	c48ff0ef          	jal	10001638 <log_printf>
    flash_read(SETTINGS_ADDR, (uint8_t *)&magic, sizeof(magic));
100021f4:	4611                	li	a2,4
100021f6:	102c                	addi	a1,sp,40
100021f8:	1003c537          	lui	a0,0x1003c
    uint32_t magic = 0;
100021fc:	d402                	sw	zero,40(sp)
    flash_read(SETTINGS_ADDR, (uint8_t *)&magic, sizeof(magic));
100021fe:	0ffff097          	auipc	ra,0xffff
10002202:	81e080e7          	jalr	-2018(ra) # 20000a1c <flash_read>
    if (magic == SETTINGS_MAGIC) {
10002206:	5722                	lw	a4,40(sp)
10002208:	a5a5a7b7          	lui	a5,0xa5a5a
1000220c:	5a578793          	addi	a5,a5,1445 # a5a5a5a5 <__StackTop+0x85a565a5>
10002210:	56fd                	li	a3,-1
10002212:	58f71663          	bne	a4,a5,1000279e <main+0x816>
        flash_read(SETTINGS_ADDR + sizeof(magic), (uint8_t *)&cfg, sizeof(cfg));
10002216:	1003c537          	lui	a0,0x1003c
1000221a:	01048593          	addi	a1,s1,16
1000221e:	4651                	li	a2,20
10002220:	0511                	addi	a0,a0,4 # 1003c004 <__etext+0x36700>
10002222:	0fffe097          	auipc	ra,0xfffe
10002226:	7fa080e7          	jalr	2042(ra) # 20000a1c <flash_read>
        saved = cfg;
1000222a:	200017b7          	lui	a5,0x20001
1000222e:	7fc78593          	addi	a1,a5,2044 # 200017fc <cfg>
10002232:	4651                	li	a2,20
10002234:	3a448513          	addi	a0,s1,932
10002238:	611020ef          	jal	10005048 <memcpy>
        saved_valid = 1;
1000223c:	4785                	li	a5,1
1000223e:	3af48123          	sb	a5,930(s1)
    if (!(cfg.flags & FL_MARK))         /* V1.2 원본 */
10002242:	01148783          	lb	a5,17(s1)
10002246:	0007c663          	bltz	a5,10002252 <main+0x2ca>
        cfg.flags = FL_MARK | (FADE_DEFAULT_ON ? FL_FADE : 0U);
1000224a:	fc000793          	li	a5,-64
1000224e:	00f488a3          	sb	a5,17(s1)
    if (cfg.on_pct & 0x80U)             /* patched 의 ±5 % 저장 형식 (bit7 = 절대 %) */
10002252:	0124c783          	lbu	a5,18(s1)
10002256:	01879713          	slli	a4,a5,0x18
1000225a:	8761                	srai	a4,a4,0x18
1000225c:	00075663          	bgez	a4,10002268 <main+0x2e0>
        cfg.on_pct &= 0x7FU;
10002260:	07f7f793          	andi	a5,a5,127
10002264:	00f48923          	sb	a5,18(s1)
    if (cfg.on_pct > 100U || cfg.on_pct == 0U) cfg.on_pct = ON_FIRST_BOOT_PCT;
10002268:	17fd                	addi	a5,a5,-1
1000226a:	0ff7f793          	zext.b	a5,a5
1000226e:	06300713          	li	a4,99
10002272:	00f77663          	bgeu	a4,a5,1000227e <main+0x2f6>
10002276:	06400793          	li	a5,100
1000227a:	00f48923          	sb	a5,18(s1)
    if (cfg.standby_pct > 100U) cfg.standby_pct = FACTORY_STANDBY_PCT;
1000227e:	0134c703          	lbu	a4,19(s1)
10002282:	06400793          	li	a5,100
10002286:	00e7f563          	bgeu	a5,a4,10002290 <main+0x308>
1000228a:	47d1                	li	a5,20
1000228c:	00f489a3          	sb	a5,19(s1)
    if (cfg.manual_pct > 100U)  cfg.manual_pct = 100U;
10002290:	0234c703          	lbu	a4,35(s1)
10002294:	06400793          	li	a5,100
10002298:	00e7f463          	bgeu	a5,a4,100022a0 <main+0x318>
1000229c:	02f481a3          	sb	a5,35(s1)
    if (cfg.mode > MODE_OFF)    cfg.mode = MODE_SENSOR;
100022a0:	0104c703          	lbu	a4,16(s1)
100022a4:	4789                	li	a5,2
100022a6:	00e7f563          	bgeu	a5,a4,100022b0 <main+0x328>
100022aa:	4785                	li	a5,1
100022ac:	00f48823          	sb	a5,16(s1)
    if (cfg.sens == 0U || cfg.sens > 1000000U) cfg.sens = SENS_FACTORY;
100022b0:	48d8                	lw	a4,20(s1)
100022b2:	000f47b7          	lui	a5,0xf4
100022b6:	23f78793          	addi	a5,a5,575 # f423f <__ROM_SIZE+0xb423f>
100022ba:	177d                	addi	a4,a4,-1
100022bc:	00e7f663          	bgeu	a5,a4,100022c8 <main+0x340>
100022c0:	67a5                	lui	a5,0x9
100022c2:	8b878793          	addi	a5,a5,-1864 # 88b8 <dev_radar.c.ba7620c5+0xf9>
100022c6:	c8dc                	sw	a5,20(s1)
    if (cfg.hold_ms < 1000U || cfg.hold_ms > 3600000U) cfg.hold_ms = FACTORY_HOLD_S * 1000U;
100022c8:	4c98                	lw	a4,24(s1)
100022ca:	0036f7b7          	lui	a5,0x36f
100022ce:	a9878793          	addi	a5,a5,-1384 # 36ea98 <__ROM_SIZE+0x32ea98>
100022d2:	c1870713          	addi	a4,a4,-1000
100022d6:	00e7f663          	bgeu	a5,a4,100022e2 <main+0x35a>
100022da:	6791                	lui	a5,0x4
100022dc:	a9878793          	addi	a5,a5,-1384 # 3a98 <__STACK_SIZE+0x3798>
100022e0:	cc9c                	sw	a5,24(s1)
	pwm_init_struct.timer_loadcount = pwm_cfg->pwm_Cycle_CNT - pwm_cfg->pwm_Init_Duty_CNT -2;
100022e2:	6785                	lui	a5,0x1
100022e4:	bb678793          	addi	a5,a5,-1098 # bb6 <__STACK_SIZE+0x8b6>
100022e8:	d63e                	sw	a5,44(sp)
	pwm_init_struct.timer_pwm_en = TIMER_PWM_ENABLE;
100022ea:	47a1                	li	a5,8
100022ec:	02f11423          	sh	a5,40(sp)
	timer_disable(pwm_cfg->pwm_CH);
100022f0:	4511                	li	a0,4
	pwm_init_struct.timer_mode = TIMER_MODE_USER_DEFINED;
100022f2:	4789                	li	a5,2
100022f4:	02f10523          	sb	a5,42(sp)
	pwm_init_struct.timer_clk_divide = TIMER_CLK_DIVIDE_2;
100022f8:	da02                	sw	zero,52(sp)
	pwm_init_struct.timer_clk = TIMER_CLK_SEL_XTAL24M;
100022fa:	02011823          	sh	zero,48(sp)
	timer_disable(pwm_cfg->pwm_CH);
100022fe:	aa6fe0ef          	jal	100005a4 <timer_disable>
	timer_param_init(pwm_cfg->pwm_CH,&pwm_init_struct);
10002302:	102c                	addi	a1,sp,40
10002304:	4511                	li	a0,4
10002306:	ab4fe0ef          	jal	100005ba <timer_param_init>
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
1000230a:	400107b7          	lui	a5,0x40010
1000230e:	02600713          	li	a4,38
10002312:	20e78223          	sb	a4,516(a5) # 40010204 <__StackTop+0x2000c204>
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  |= (TIMER_INTR_DISABLE);
10002316:	410087b7          	lui	a5,0x41008
1000231a:	4fb8                	lw	a4,88(a5)
1000231c:	00476713          	ori	a4,a4,4
10002320:	cfb8                	sw	a4,88(a5)
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  |= ENABLE ;
10002322:	4fb8                	lw	a4,88(a5)
10002324:	00176713          	ori	a4,a4,1
10002328:	cfb8                	sw	a4,88(a5)
	for(int i=0;i<300;i++)asm("nop");
1000232a:	4781                	li	a5,0
1000232c:	12c00713          	li	a4,300
10002330:	0001                	nop
10002332:	0785                	addi	a5,a5,1 # 41008001 <__StackTop+0x21004001>
10002334:	fee79ee3          	bne	a5,a4,10002330 <main+0x3a8>
	uint32_t tmpreg = *(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_cfg->pwm_CH)* 0x14);
10002338:	41008737          	lui	a4,0x41008
1000233c:	4f3c                	lw	a5,88(a4)
    log_printf("dev_light_init\n");
1000233e:	10005537          	lui	a0,0x10005
10002342:	70050513          	addi	a0,a0,1792 # 10005700 <k_bq2+0x210>
	tmpreg |= TIMER_PWM0N100_ENABLE;
10002346:	0107e793          	ori	a5,a5,16
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_cfg->pwm_CH)* 0x14) = tmpreg;
1000234a:	cf3c                	sw	a5,88(a4)
1000234c:	aecff0ef          	jal	10001638 <log_printf>
/* ═════════════════════════════════ 초기화 / 주기 처리 ═════════════════════════════════ */
void lamp_init(void)
{
    dev_light_init();
#if LED_ENABLE
    gpio_set_output(1UL << LED_GPIO, LED_ACTIVE_LOW ? GPIO_HIGH : GPIO_LOW);   /* 꺼짐으로 시작 */
10002350:	4585                	li	a1,1
10002352:	08000513          	li	a0,128
10002356:	9f8fe0ef          	jal	1000054e <gpio_set_output>
#endif
    state = LAMP_SEQ;
1000235a:	4791                	li	a5,4
1000235c:	c09c                	sw	a5,0(s1)
    boot_done = 0;
1000235e:	00048623          	sb	zero,12(s1)
    hal_clock_time_run();
10002362:	d34fe0ef          	jal	10000896 <hal_clock_time_run>
}

void lamp_boot_fade_in(uint32_t ms)
{
    uint32_t from = LIGHT_FULL * 10 / 100, to = lit_duty(cfg.on_pct);
10002366:	0124c783          	lbu	a5,18(s1)
static uint32_t lit_duty(uint8_t pct) { return pct ? (uint32_t)pct * (LIGHT_FULL / 100U) - 1U : 0U; }
1000236a:	4701                	li	a4,0
1000236c:	c791                	beqz	a5,10002378 <main+0x3f0>
1000236e:	4779                	li	a4,30
10002370:	02e787b3          	mul	a5,a5,a4
10002374:	fff78713          	addi	a4,a5,-1
10002378:	12c00693          	li	a3,300
1000237c:	ed470593          	addi	a1,a4,-300 # 41007ed4 <__StackTop+0x21003ed4>
10002380:	8e99                	sub	a3,a3,a4
10002382:	4781                	li	a5,0
10002384:	4601                	li	a2,0
    uint32_t steps = ms / 10U;
    for (uint32_t i = 0; i <= steps; i++) {
10002386:	4281                	li	t0,0
        uint32_t d = (to >= from) ? from + (to - from) * i / steps : from - (from - to) * i / steps;
10002388:	12b00313          	li	t1,299
1000238c:	06400513          	li	a0,100
10002390:	42e37c63          	bgeu	t1,a4,100027c8 <main+0x840>
10002394:	02a65533          	divu	a0,a2,a0
10002398:	12c50513          	addi	a0,a0,300
1000239c:	ce32                	sw	a2,28(sp)
1000239e:	cc2e                	sw	a1,24(sp)
100023a0:	ca3e                	sw	a5,20(sp)
100023a2:	c836                	sw	a3,16(sp)
100023a4:	c63a                	sw	a4,12(sp)
100023a6:	c216                	sw	t0,4(sp)
        duty_now(d);
100023a8:	b4efe0ef          	jal	100006f6 <duty_now>
        DELAY_MS(10);
100023ac:	4529                	li	a0,10
100023ae:	904fe0ef          	jal	100004b2 <clkcal_delayms>
    for (uint32_t i = 0; i <= steps; i++) {
100023b2:	4292                	lw	t0,4(sp)
100023b4:	45e2                	lw	a1,24(sp)
100023b6:	4672                	lw	a2,28(sp)
100023b8:	46c2                	lw	a3,16(sp)
100023ba:	47d2                	lw	a5,20(sp)
100023bc:	0285                	addi	t0,t0,1
100023be:	06500513          	li	a0,101
100023c2:	4732                	lw	a4,12(sp)
100023c4:	962e                	add	a2,a2,a1
100023c6:	97b6                	add	a5,a5,a3
100023c8:	fca290e3          	bne	t0,a0,10002388 <main+0x400>
    gpadc_channel_Init(RADAR_ADC_CHANNEL);
100023cc:	4505                	li	a0,1
100023ce:	c816                	sw	t0,16(sp)
100023d0:	b03fe0ef          	jal	10000ed2 <gpadc_channel_Init>
    seed = gpadc_get_sample(RADAR_ADC_CHANNEL);     /* 설정 전 IF 전압 = AT10 주파수 난수 */
100023d4:	4505                	li	a0,1
100023d6:	d00fe0ef          	jal	100008d6 <gpadc_get_sample>
100023da:	c62a                	sw	a0,12(sp)
    DELAY_MS(10);
100023dc:	4529                	li	a0,10
100023de:	8d4fe0ef          	jal	100004b2 <clkcal_delayms>
    at10_chip_init(seed, cfg.sens);
100023e2:	48dc                	lw	a5,20(s1)
100023e4:	c23e                	sw	a5,4(sp)

void at10_chip_init(uint16_t seed, uint32_t sens)
{
    uint32_t f;

    at10_soft_reset();
100023e6:	32d1                	jal	10001daa <at10_soft_reset>
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
100023e8:	03f00593          	li	a1,63
100023ec:	03700513          	li	a0,55
100023f0:	30c1                	jal	10001cb0 <dev_sim_i2c_write_reg.isra.0>
100023f2:	45d1                	li	a1,20
100023f4:	05500513          	li	a0,85
100023f8:	3865                	jal	10001cb0 <dev_sim_i2c_write_reg.isra.0>
100023fa:	42c2                	lw	t0,16(sp)
100023fc:	06100513          	li	a0,97
10002400:	8596                	mv	a1,t0
10002402:	307d                	jal	10001cb0 <dev_sim_i2c_write_reg.isra.0>
10002404:	05500593          	li	a1,85
10002408:	06800513          	li	a0,104
1000240c:	3055                	jal	10001cb0 <dev_sim_i2c_write_reg.isra.0>
1000240e:	03300593          	li	a1,51
10002412:	06000513          	li	a0,96
10002416:	3869                	jal	10001cb0 <dev_sim_i2c_write_reg.isra.0>
10002418:	0bd00593          	li	a1,189
1000241c:	06900513          	li	a0,105
10002420:	3841                	jal	10001cb0 <dev_sim_i2c_write_reg.isra.0>
10002422:	0d300593          	li	a1,211
10002426:	06c00513          	li	a0,108
1000242a:	3059                	jal	10001cb0 <dev_sim_i2c_write_reg.isra.0>
1000242c:	0ff00593          	li	a1,255
10002430:	06d00513          	li	a0,109
10002434:	38b5                	jal	10001cb0 <dev_sim_i2c_write_reg.isra.0>
10002436:	0a000593          	li	a1,160
1000243a:	06e00513          	li	a0,110
1000243e:	388d                	jal	10001cb0 <dev_sim_i2c_write_reg.isra.0>
10002440:	02a00593          	li	a1,42
10002444:	06700513          	li	a0,103
10002448:	30a5                	jal	10001cb0 <dev_sim_i2c_write_reg.isra.0>
1000244a:	45a1                	li	a1,8
1000244c:	06300513          	li	a0,99
10002450:	3085                	jal	10001cb0 <dev_sim_i2c_write_reg.isra.0>
10002452:	04700593          	li	a1,71
10002456:	06400513          	li	a0,100
1000245a:	3899                	jal	10001cb0 <dev_sim_i2c_write_reg.isra.0>
1000245c:	09800593          	li	a1,152
10002460:	06200513          	li	a0,98
10002464:	30b1                	jal	10001cb0 <dev_sim_i2c_write_reg.isra.0>
    wr(0x6E, 0xA0);             /* burst */
    wr(0x67, 0x2A);             /* VCO 레지스터 제어 */
    wr(0x63, 0x08);
    wr(0x64, 0x47);
    wr(0x62, 0x98);
    DELAY_MS(10);
10002466:	4529                	li	a0,10
10002468:	84afe0ef          	jal	100004b2 <clkcal_delayms>
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
1000246c:	458d                	li	a1,3
1000246e:	4521                	li	a0,8
10002470:	3081                	jal	10001cb0 <dev_sim_i2c_write_reg.isra.0>
10002472:	45f5                	li	a1,29
10002474:	4525                	li	a0,9
10002476:	83bff0ef          	jal	10001cb0 <dev_sim_i2c_write_reg.isra.0>

    wr(0x08, 0x03);
    wr(0x09, 0x1D);
    at10_soft_reset();
1000247a:	3a05                	jal	10001daa <at10_soft_reset>
    DELAY_MS(100);
1000247c:	06400513          	li	a0,100
10002480:	832fe0ef          	jal	100004b2 <clkcal_delayms>

    /* 기기마다 다른 중심 주파수 */
    f = seed;
10002484:	47b2                	lw	a5,12(sp)
10002486:	853e                	mv	a0,a5
    if (f < VCO_START) f = (f * 3) & 0xFF;
10002488:	04600793          	li	a5,70
1000248c:	00a7e563          	bltu	a5,a0,10002496 <main+0x50e>
10002490:	478d                	li	a5,3
10002492:	02f50533          	mul	a0,a0,a5
    f = f % (VCO_END - VCO_START + 1) + VCO_START;
10002496:	05100793          	li	a5,81
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
1000249a:	02800593          	li	a1,40
    f = f % (VCO_END - VCO_START + 1) + VCO_START;
1000249e:	02f57533          	remu	a0,a0,a5
100024a2:	04750793          	addi	a5,a0,71
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
100024a6:	06700513          	li	a0,103
    f = f % (VCO_END - VCO_START + 1) + VCO_START;
100024aa:	c63e                	sw	a5,12(sp)
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
100024ac:	805ff0ef          	jal	10001cb0 <dev_sim_i2c_write_reg.isra.0>
    wr(0x67, 0x28);
    wr(0x63, (uint8_t)(((f >> 3) & 0x07) | ((f << 3) & 0x38) | 0x40));
100024b0:	47b2                	lw	a5,12(sp)
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
100024b2:	06300513          	li	a0,99
    wr(0x63, (uint8_t)(((f >> 3) & 0x07) | ((f << 3) & 0x38) | 0x40));
100024b6:	0037d593          	srli	a1,a5,0x3
100024ba:	00379713          	slli	a4,a5,0x3
100024be:	03877713          	andi	a4,a4,56
100024c2:	899d                	andi	a1,a1,7
100024c4:	8dd9                	or	a1,a1,a4
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
100024c6:	0405e593          	ori	a1,a1,64
100024ca:	fe6ff0ef          	jal	10001cb0 <dev_sim_i2c_write_reg.isra.0>
    wr(0x64, (uint8_t)((f >> 6) | 0x9C));
100024ce:	47b2                	lw	a5,12(sp)
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
100024d0:	06400513          	li	a0,100
    wr(0x64, (uint8_t)((f >> 6) | 0x9C));
100024d4:	0067d593          	srli	a1,a5,0x6
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
100024d8:	09c5e593          	ori	a1,a1,156
100024dc:	fd4ff0ef          	jal	10001cb0 <dev_sim_i2c_write_reg.isra.0>
100024e0:	4581                	li	a1,0
100024e2:	4521                	li	a0,8
100024e4:	fccff0ef          	jal	10001cb0 <dev_sim_i2c_write_reg.isra.0>
100024e8:	4591                	li	a1,4
100024ea:	4525                	li	a0,9
100024ec:	fc4ff0ef          	jal	10001cb0 <dev_sim_i2c_write_reg.isra.0>
    for (uint32_t i = 0; i < sizeof(k) / sizeof(k[0]); i++) {
100024f0:	26c40793          	addi	a5,s0,620
    uint32_t fail = 0;
100024f4:	4401                	li	s0,0
 * @warning Must be called before counter underflow to prevent reset
 */
void wdt_feed(uint16_t ms)
{
    wdt_period = (32000 - ms) / 125;
    SYS_CTRL->WDT_SET = wdt_period;  ///< Write to WDT_SET register:
100024f6:	400006b7          	lui	a3,0x40000
100024fa:	5621                	li	a2,-24
100024fc:	10c68023          	sb	a2,256(a3) # 40000100 <__StackTop+0x1fffc100>
        if (!wr_verify(k[i][0], k[i][1])) fail++;
10002500:	0017c583          	lbu	a1,1(a5)
10002504:	0007c503          	lbu	a0,0(a5)
10002508:	c63e                	sw	a5,12(sp)
1000250a:	80fff0ef          	jal	10001d18 <wr_verify>
    for (uint32_t i = 0; i < sizeof(k) / sizeof(k[0]); i++) {
1000250e:	47b2                	lw	a5,12(sp)
10002510:	10005737          	lui	a4,0x10005
        if (!wr_verify(k[i][0], k[i][1])) fail++;
10002514:	00153513          	seqz	a0,a0
    for (uint32_t i = 0; i < sizeof(k) / sizeof(k[0]); i++) {
10002518:	0789                	addi	a5,a5,2
1000251a:	3e270713          	addi	a4,a4,994 # 100053e2 <k.0+0x12>
        if (!wr_verify(k[i][0], k[i][1])) fail++;
1000251e:	942a                	add	s0,s0,a0
    for (uint32_t i = 0; i < sizeof(k) / sizeof(k[0]); i++) {
10002520:	fcf71be3          	bne	a4,a5,100024f6 <main+0x56e>
    if (at10_set_threshold(sens)) fail++;
10002524:	4512                	lw	a0,4(sp)
10002526:	835ff0ef          	jal	10001d5a <at10_set_threshold>
1000252a:	00a03533          	snez	a0,a0
1000252e:	942a                	add	s0,s0,a0
    if (fail) log_printf("AT10 init fail:%d\n", fail);
10002530:	c801                	beqz	s0,10002540 <main+0x5b8>
10002532:	10005537          	lui	a0,0x10005
10002536:	85a2                	mv	a1,s0
10002538:	71050513          	addi	a0,a0,1808 # 10005710 <k_bq2+0x220>
1000253c:	8fcff0ef          	jal	10001638 <log_printf>
    wr(0x08, 0x00);
    wr(0x09, 0x04);

    output_config(sens);
    at10_soft_reset();
10002540:	30ad                	jal	10001daa <at10_soft_reset>
    floor_hold = 4;
10002542:	4722                	lw	a4,8(sp)
10002544:	4791                	li	a5,4
    uint32_t sum = 0;
10002546:	4401                	li	s0,0
    floor_hold = 4;
10002548:	c31c                	sw	a5,0(a4)
    for (uint32_t n = 0; n < WINDOW_NUM; ) {
1000254a:	4701                	li	a4,0
1000254c:	08000793          	li	a5,128
10002550:	28f71363          	bne	a4,a5,100027d6 <main+0x84e>
    baseline = sum >> 7;
10002554:	40048693          	addi	a3,s1,1024
10002558:	00745793          	srli	a5,s0,0x7
	NVIC_SetPriority(timer_irq, IRQ_HIGH_PRIORITY);
1000255c:	02900513          	li	a0,41
10002560:	d6fc                	sw	a5,108(a3)
    sum_y = sum;                                    /* V1.2 와 같게 첫 창 합에 남겨 둠 */
10002562:	daa0                	sw	s0,112(a3)
10002564:	ee6fe0ef          	jal	10000c4a <csi_vic_set_prio.constprop.0>
10002568:	e0801737          	lui	a4,0xe0801
1000256c:	0a574783          	lbu	a5,165(a4) # e08010a5 <__StackTop+0xc07fd0a5>
	timer_disable(timer_x);
10002570:	4505                	li	a0,1
    running = 1;
10002572:	4405                	li	s0,1
10002574:	0017e793          	ori	a5,a5,1
10002578:	0af702a3          	sb	a5,165(a4)
	timer_init_struct.timer_mode = TIMER_MODE_USER_DEFINED;  //Timer mode
1000257c:	4789                	li	a5,2
1000257e:	02f10523          	sb	a5,42(sp)
	timer_struct->timer_loadcount = period_cnt;
10002582:	6799                	lui	a5,0x6
10002584:	dc078793          	addi	a5,a5,-576 # 5dc0 <settings.c.e45de5f4+0x14d>
10002588:	d63e                	sw	a5,44(sp)
	timer_struct->timer_clk_divide = TIMER_CLK_DIVIDE_2;
1000258a:	da02                	sw	zero,52(sp)
	timer_struct->timer_pwm_en = TIMER_PWM_DISABLE;
1000258c:	02011423          	sh	zero,40(sp)
	timer_struct->timer_clk = TIMER_CLK_SEL_XTAL24M;
10002590:	02011823          	sh	zero,48(sp)
	timer_disable(timer_x);
10002594:	810fe0ef          	jal	100005a4 <timer_disable>
	timer_param_init(timer_x,&timer_init_struct);
10002598:	102c                	addi	a1,sp,40
1000259a:	4505                	li	a0,1
1000259c:	81efe0ef          	jal	100005ba <timer_param_init>
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  &= ~(TIMER_INTR_DISABLE);
100025a0:	410087b7          	lui	a5,0x41008
100025a4:	4fd8                	lw	a4,28(a5)
    log_printf("dev_radar_init\n");
100025a6:	10005537          	lui	a0,0x10005
100025aa:	72450513          	addi	a0,a0,1828 # 10005724 <k_bq2+0x234>
100025ae:	9b6d                	andi	a4,a4,-5
100025b0:	cfd8                	sw	a4,28(a5)
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  |= ENABLE ;
100025b2:	4fd8                	lw	a4,28(a5)
100025b4:	00176713          	ori	a4,a4,1
100025b8:	cfd8                	sw	a4,28(a5)
    running = 1;
100025ba:	46848a23          	sb	s0,1140(s1)
    log_printf("dev_radar_init\n");
100025be:	87aff0ef          	jal	10001638 <log_printf>
    hal_clock_time_run();
100025c2:	ad4fe0ef          	jal	10000896 <hal_clock_time_run>
void detect_init(void)
{
    settling = (DETECT_BOOT_SETTLE_MS > 0);
    settle_t = NOW();
#if USE_AT10
    gpio_set_input(1UL << AT10_OUT_GPIO, GPIO_MODE_IN_PULL_UP);
100025c6:	00040537          	lui	a0,0x40
    settling = (DETECT_BOOT_SETTLE_MS > 0);
100025ca:	46048aa3          	sb	zero,1141(s1)
    gpio_set_input(1UL << AT10_OUT_GPIO, GPIO_MODE_IN_PULL_UP);
100025ce:	eb6fe0ef          	jal	10000c84 <gpio_set_input.constprop.0>
    sens_applied = cfg.sens;            /* dev_radar_init 이 이미 씀 */
100025d2:	48dc                	lw	a5,20(s1)
100025d4:	20002737          	lui	a4,0x20002
100025d8:	bec70693          	addi	a3,a4,-1044 # 20001bec <tx_kick>
100025dc:	4498                	lw	a4,8(s1)
    ignore = 1;
    ignore_t = NOW();
#endif
#if (DIAG_LOG)
    diag_t = NOW();
    log_printf("detect source:%d auto_fallback:%d\n", DETECT_SOURCE, AT10_AUTO_FALLBACK);
100025de:	10005537          	lui	a0,0x10005
100025e2:	4601                	li	a2,0
    sens_applied = cfg.sens;            /* dev_radar_init 이 이미 씀 */
100025e4:	debc                	sw	a5,120(a3)
    log_printf("detect source:%d auto_fallback:%d\n", DETECT_SOURCE, AT10_AUTO_FALLBACK);
100025e6:	4591                	li	a1,4
    ignore_t = NOW();
100025e8:	48048793          	addi	a5,s1,1152
    log_printf("detect source:%d auto_fallback:%d\n", DETECT_SOURCE, AT10_AUTO_FALLBACK);
100025ec:	73450513          	addi	a0,a0,1844 # 10005734 <k_bq2+0x244>
    ignore_t = NOW();
100025f0:	c398                	sw	a4,0(a5)
    diag_t = NOW();
100025f2:	c3d8                	sw	a4,4(a5)
    ignore = 1;
100025f4:	46848e23          	sb	s0,1148(s1)
    log_printf("detect source:%d auto_fallback:%d\n", DETECT_SOURCE, AT10_AUTO_FALLBACK);
100025f8:	840ff0ef          	jal	10001638 <log_printf>
    wdt_feed(WDT_TIME_MS);
}

void dev_wdt_init(void)
{
	WDT_DIS();
100025fc:	400006b7          	lui	a3,0x40000
10002600:	1006a223          	sw	zero,260(a3) # 40000104 <__StackTop+0x1fffc104>
void wdt_enble(FunctionalState state)
{
    if(state == ENABLE) {
        SYS_CTRL->WDT_CFG |= SYS_CTRL_WDT_CFG_WDT_EN_Msk;  ///< Enable WDT operation
    } else {
        SYS_CTRL->WDT_CFG &= ~SYS_CTRL_WDT_CFG_WDT_EN_Msk; ///< Stop WDT (safe mode)
10002604:	1046c783          	lbu	a5,260(a3)
    SYS_CTRL->WDT_SET = wdt_period;  ///< Write to WDT_SET register:
10002608:	5721                	li	a4,-24
		.mode = WDT_RESET_MODE,	//mode: WDT_INT_MODE 인터럽트 모드로 설정
		.period_ms = WDT_TIME_MS		//period_ms: 타임아웃 2000 ms
	};
    // 전달한 설정 파라미터로 워치독 초기화
    wdt_init(&cfg);
	log_printf("dev_wdt_init\n");
1000260a:	10005537          	lui	a0,0x10005
        SYS_CTRL->WDT_CFG &= ~SYS_CTRL_WDT_CFG_WDT_EN_Msk; ///< Stop WDT (safe mode)
1000260e:	0fe7f793          	andi	a5,a5,254
10002612:	10f68223          	sb	a5,260(a3)
    SYS_CTRL->WDT_SET = wdt_period;  ///< Write to WDT_SET register:
10002616:	10e68023          	sb	a4,256(a3)
 * - ISR must feed WDT to prevent eventual reset
 */
void wdt_set_mode(ENUM_WDT_MODE mode)
{
    if(mode == WDT_RESET_MODE) {
        SYS_CTRL->WDT_CFG &= ~SYS_CTRL_WDT_CFG_WDT_INT_EN_Msk;  ///< Direct reset on timeout
1000261a:	1046c783          	lbu	a5,260(a3)
1000261e:	75850513          	addi	a0,a0,1880 # 10005758 <k_bq2+0x268>
10002622:	0fd7f793          	andi	a5,a5,253
10002626:	10f68223          	sb	a5,260(a3)
        SYS_CTRL->WDT_CFG |= SYS_CTRL_WDT_CFG_WDT_EN_Msk;  ///< Enable WDT operation
1000262a:	1046c783          	lbu	a5,260(a3)
1000262e:	8fc1                	or	a5,a5,s0
10002630:	10f68223          	sb	a5,260(a3)
10002634:	804ff0ef          	jal	10001638 <log_printf>
    SYS_CTRL->WDT_SET = wdt_period;  ///< Write to WDT_SET register:
10002638:	400006b7          	lui	a3,0x40000
1000263c:	5721                	li	a4,-24
1000263e:	10e68023          	sb	a4,256(a3) # 40000100 <__StackTop+0x1fffc100>
    lamp_seq_start(SEQ_BOOT, 1);    /* → 30 % → 점등 → 소등 → 대기 */
10002642:	85a2                	mv	a1,s0
10002644:	8522                	mv	a0,s0
10002646:	f2efe0ef          	jal	10000d74 <lamp_seq_start>
    app_init();
#if (DIAG_LOG)
    log_printf("group:%d sens:%d standby:%d on:%d hold_ms:%d\n",
1000264a:	4c9c                	lw	a5,24(s1)
1000264c:	0124c703          	lbu	a4,18(s1)
10002650:	0134c683          	lbu	a3,19(s1)
10002654:	48d0                	lw	a2,20(s1)
10002656:	0224c583          	lbu	a1,34(s1)
1000265a:	10005537          	lui	a0,0x10005
1000265e:	76850513          	addi	a0,a0,1896 # 10005768 <k_bq2+0x278>
10002662:	fd7fe0ef          	jal	10001638 <log_printf>
               cfg.group, cfg.sens, cfg.standby_pct, cfg.on_pct, cfg.hold_ms);
#endif

    uint8_t id = 0;
    dev_sim_i2c_read_reg(0x60, &id);
10002666:	102c                	addi	a1,sp,40
10002668:	06000513          	li	a0,96
    uint8_t id = 0;
1000266c:	02010423          	sb	zero,40(sp)
    dev_sim_i2c_read_reg(0x60, &id);
10002670:	d3eff0ef          	jal	10001bae <dev_sim_i2c_read_reg>
    log_printf("data1:%d\n", id);   /* 정상이면 51 */
10002674:	02814583          	lbu	a1,40(sp)
10002678:	10005537          	lui	a0,0x10005
1000267c:	79850513          	addi	a0,a0,1944 # 10005798 <k_bq2+0x2a8>
10002680:	fb9fe0ef          	jal	10001638 <log_printf>

    while (1) {
        hal_clock_time_run();
10002684:	a12fe0ef          	jal	10000896 <hal_clock_time_run>

void remote_task(void)
{
    ir_press_t ev;

    if (locked && ELAPSED(lock_t, MS2US(IR_LOCK_MS))) locked = 0;
10002688:	3b84c783          	lbu	a5,952(s1)
1000268c:	cf89                	beqz	a5,100026a6 <main+0x71e>
1000268e:	3bc4a783          	lw	a5,956(s1)
10002692:	4498                	lw	a4,8(s1)
10002694:	8f1d                	sub	a4,a4,a5
10002696:	004c57b7          	lui	a5,0x4c5
1000269a:	b3f78793          	addi	a5,a5,-1217 # 4c4b3f <__ROM_SIZE+0x484b3f>
1000269e:	00e7f463          	bgeu	a5,a4,100026a6 <main+0x71e>
100026a2:	3a048c23          	sb	zero,952(s1)
    if (grp_win && ELAPSED(grp_win_t, MS2US(GROUP_WINDOW_MS))) grp_win = 0;
100026a6:	0304c783          	lbu	a5,48(s1)
100026aa:	cf89                	beqz	a5,100026c4 <main+0x73c>
100026ac:	4304a783          	lw	a5,1072(s1)
100026b0:	4498                	lw	a4,8(s1)
100026b2:	8f1d                	sub	a4,a4,a5
100026b4:	004c57b7          	lui	a5,0x4c5
100026b8:	b3f78793          	addi	a5,a5,-1217 # 4c4b3f <__ROM_SIZE+0x484b3f>
100026bc:	00e7f463          	bgeu	a5,a4,100026c4 <main+0x73c>
100026c0:	02048823          	sb	zero,48(s1)
    if (echo_valid && ELAPSED(echo_t, ECHO_US)) echo_valid = 0;
100026c4:	0444c783          	lbu	a5,68(s1)
100026c8:	cf89                	beqz	a5,100026e2 <main+0x75a>
100026ca:	42c4a783          	lw	a5,1068(s1)
100026ce:	4498                	lw	a4,8(s1)
100026d0:	8f1d                	sub	a4,a4,a5
100026d2:	000f47b7          	lui	a5,0xf4
100026d6:	23f78793          	addi	a5,a5,575 # f423f <__ROM_SIZE+0xb423f>
100026da:	00e7f463          	bgeu	a5,a4,100026e2 <main+0x75a>
100026de:	04048223          	sb	zero,68(s1)
}

uint8_t ir_take_press(ir_press_t *p)
{
    if (press_rd == press_wr) return 0;
100026e2:	2fd4c683          	lbu	a3,765(s1)
100026e6:	2fc4c783          	lbu	a5,764(s1)

    while (ir_take_press(&ev)) {                        /* 새 누름 */
        if (pr.active && !pr.sent) dispatch(PRESS_SHORT);       /* 이전 키는 0.8 s 전에 뗀 것 */
100026ea:	0344c703          	lbu	a4,52(s1)
100026ee:	10f68563          	beq	a3,a5,100027f8 <main+0x870>
    *p = press_q[press_rd];
100026f2:	2fd4c783          	lbu	a5,765(s1)
100026f6:	078e                	slli	a5,a5,0x3
100026f8:	97a6                	add	a5,a5,s1
100026fa:	3007a403          	lw	s0,768(a5)
100026fe:	3047a683          	lw	a3,772(a5)
    press_rd = (uint8_t)((press_rd + 1U) % PRESS_Q);
10002702:	2fd4c783          	lbu	a5,765(s1)
10002706:	0785                	addi	a5,a5,1
10002708:	8b8d                	andi	a5,a5,3
1000270a:	2ef48ea3          	sb	a5,765(s1)
1000270e:	cb09                	beqz	a4,10002720 <main+0x798>
10002710:	0354c783          	lbu	a5,53(s1)
10002714:	e791                	bnez	a5,10002720 <main+0x798>
10002716:	4505                	li	a0,1
10002718:	c236                	sw	a3,4(sp)
1000271a:	988ff0ef          	jal	100018a2 <dispatch>
1000271e:	4692                	lw	a3,4(sp)
        pr.active = 0;
        if (locked) continue;                           /* 0x1E 뒤 5 s 는 누름 전체를 무시 */
10002720:	3b84c783          	lbu	a5,952(s1)
        pr.active = 0;
10002724:	02048a23          	sb	zero,52(s1)
        if (locked) continue;                           /* 0x1E 뒤 5 s 는 누름 전체를 무시 */
10002728:	ffcd                	bnez	a5,100026e2 <main+0x75a>
        pr.active = 1;
        pr.sent = pr.long_sent = pr.long_ack_done = 0;
        pr.held = 1;
        pr.code = ev.code;
        pr.key = (uint8_t)(ev.code >> 16);
1000272a:	01045513          	srli	a0,s0,0x10
        pr.active = 1;
1000272e:	4705                	li	a4,1
        pr.key = (uint8_t)(ev.code >> 16);
10002730:	0ff57513          	zext.b	a0,a0
        pr.active = 1;
10002734:	02e49a23          	sh	a4,52(s1)
        pr.held = 1;
10002738:	02e48b23          	sb	a4,54(s1)
    if (key >= 0x18U && key <= 0x1DU) return 0;
1000273c:	fe850713          	addi	a4,a0,-24
        pr.t0 = ev.t0;
10002740:	c0b4                	sw	a3,64(s1)
        pr.sent = pr.long_sent = pr.long_ack_done = 0;
10002742:	02049c23          	sh	zero,56(s1)
        pr.code = ev.code;
10002746:	dcc0                	sw	s0,60(s1)
        pr.key = (uint8_t)(ev.code >> 16);
10002748:	02a48d23          	sb	a0,58(s1)
    if (key >= 0x18U && key <= 0x1DU) return 0;
1000274c:	0ff77713          	zext.b	a4,a4
10002750:	4695                	li	a3,5
10002752:	00e6fd63          	bgeu	a3,a4,1000276c <main+0x7e4>
    if (is_brightness_key(key)) return 0;
10002756:	01a57713          	andi	a4,a0,26
1000275a:	4689                	li	a3,2
1000275c:	00d70863          	beq	a4,a3,1000276c <main+0x7e4>
    if (grp_ext_match(key)) return 0;                   /* 결과(확장 / 길게)는 뗀 뒤에 알 수 있음 */
10002760:	9dbfd0ef          	jal	1000013a <grp_ext_match>
10002764:	00154793          	xori	a5,a0,1
10002768:	0ff7f793          	zext.b	a5,a5
void lamp_led_remote(void) { ir_flag = 1;  ir_t = NOW(); }
1000276c:	4705                	li	a4,1
1000276e:	42e483a3          	sb	a4,1063(s1)
10002772:	4498                	lw	a4,8(s1)
        pr.press_ack = key_has_press_ack(pr.key);
10002774:	02f48ba3          	sb	a5,55(s1)
10002778:	42e4a423          	sw	a4,1064(s1)
        lamp_led_remote();
        if (pr.press_ack) lamp_seq_start(SEQ_ACK, 0);   /* 입력 성공 표시 */
1000277c:	d3bd                	beqz	a5,100026e2 <main+0x75a>
1000277e:	4581                	li	a1,0
10002780:	4509                	li	a0,2
10002782:	df2fe0ef          	jal	10000d74 <lamp_seq_start>
10002786:	bfb1                	j	100026e2 <main+0x75a>
	RESET_UART(uart_id);
10002788:	5792                	lw	a5,36(sp)
1000278a:	0785                	addi	a5,a5,1
1000278c:	d23e                	sw	a5,36(sp)
1000278e:	833ff06f          	j	10001fc0 <main+0x38>
        return 24000000;
10002792:	016e3737          	lui	a4,0x16e3
10002796:	60070713          	addi	a4,a4,1536 # 16e3600 <__ROM_SIZE+0x16a3600>
1000279a:	849ff06f          	j	10001fe2 <main+0x5a>
    cfg.mode        = MODE_SENSOR;
1000279e:	1464c7b7          	lui	a5,0x1464c
100027a2:	0785                	addi	a5,a5,1 # 1464c001 <__etext+0x46466fd>
100027a4:	c89c                	sw	a5,16(s1)
    cfg.sens        = SENS_FACTORY;
100027a6:	67a5                	lui	a5,0x9
100027a8:	8b878793          	addi	a5,a5,-1864 # 88b8 <dev_radar.c.ba7620c5+0xf9>
100027ac:	c8dc                	sw	a5,20(s1)
    cfg.hold_ms     = FACTORY_HOLD_S * 1000U;
100027ae:	6791                	lui	a5,0x4
100027b0:	a9878793          	addi	a5,a5,-1384 # 3a98 <__STACK_SIZE+0x3798>
100027b4:	cc9c                	sw	a5,24(s1)
    cfg.lux_mv      = LUX_FIRST_BOOT;
100027b6:	64ff07b7          	lui	a5,0x64ff0
    cfg.standby_ms  = (STANDBY_TIME_S < 0) ? STANDBY_FOREVER : (uint32_t)STANDBY_TIME_S * 1000U;
100027ba:	ccd4                	sw	a3,28(s1)
    cfg.lux_mv      = LUX_FIRST_BOOT;
100027bc:	d09c                	sw	a5,32(s1)
        saved_valid = 0;
100027be:	3a048123          	sb	zero,930(s1)
        settings_save();
100027c2:	91ffe0ef          	jal	100010e0 <settings_save>
100027c6:	be31                	j	100022e2 <main+0x35a>
        uint32_t d = (to >= from) ? from + (to - from) * i / steps : from - (from - to) * i / steps;
100027c8:	02a7d533          	divu	a0,a5,a0
100027cc:	12c00313          	li	t1,300
100027d0:	40a30533          	sub	a0,t1,a0
100027d4:	b6e1                	j	1000239c <main+0x414>
100027d6:	c23a                	sw	a4,4(sp)
    if (!is_gpadc_ilde()) return 0;
100027d8:	7a4020ef          	jal	10004f7c <is_gpadc_ilde>
100027dc:	4712                	lw	a4,4(sp)
100027de:	dd65                	beqz	a0,100027d6 <main+0x84e>
    *mv = gpadc_get_sample(RADAR_ADC_CHANNEL);
100027e0:	4505                	li	a0,1
100027e2:	c63a                	sw	a4,12(sp)
100027e4:	8f2fe0ef          	jal	100008d6 <gpadc_get_sample>
100027e8:	c22a                	sw	a0,4(sp)
    set_gpadc_idle();
100027ea:	7a2020ef          	jal	10004f8c <set_gpadc_idle>
        if (adc_read(&mv)) { sum += mv; n++; }
100027ee:	4512                	lw	a0,4(sp)
100027f0:	4732                	lw	a4,12(sp)
100027f2:	942a                	add	s0,s0,a0
100027f4:	0705                	addi	a4,a4,1
100027f6:	bb99                	j	1000254c <main+0x5c4>
    }

    if (!pr.active) return;
100027f8:	c779                	beqz	a4,100028c6 <main+0x93e>

    if (pr.held) {
100027fa:	0364c783          	lbu	a5,54(s1)
100027fe:	cbbd                	beqz	a5,10002874 <main+0x8ec>
    return 1;
}

uint8_t ir_key_held(void)
{
    uint32_t edge = last_edge;          /* 타이머보다 먼저 읽어야 함 (사이에 인터럽트가 와도 음수가 안 됨) */
10002800:	3204a403          	lw	s0,800(s1)
    return !foreign && (uint32_t)(ir_now() - edge) < IR_RELEASE_US;
10002804:	2f44c783          	lbu	a5,756(s1)
10002808:	72079063          	bnez	a5,10002f28 <main+0xfa0>
1000280c:	0fffe097          	auipc	ra,0xfffe
10002810:	d30080e7          	jalr	-720(ra) # 2000053c <ir_now>
10002814:	67f5                	lui	a5,0x1d
10002816:	8d01                	sub	a0,a0,s0
10002818:	4bf78793          	addi	a5,a5,1215 # 1d4bf <hal_clock.c.004ce809+0x4421>
1000281c:	70a7e663          	bltu	a5,a0,10002f28 <main+0xfa0>
        /* 시각 순서 : held(마지막 엣지)를 먼저 읽고 지금 시각을 읽음 */
        uint8_t  held = ir_key_held();
        uint32_t dur = (held ? ir_now() : ir_last_edge()) - pr.t0;
10002820:	0fffe097          	auipc	ra,0xfffe
10002824:	d1c080e7          	jalr	-740(ra) # 2000053c <ir_now>
10002828:	40bc                	lw	a5,64(s1)
1000282a:	842a                	mv	s0,a0
1000282c:	4685                	li	a3,1
        if (!held) pr.held = 0;
        /* 선택 창 5 s 는 길게 누른 키에서 손을 뗀 때부터 셈 */
        if (grp_win && pr.long_sent && grp_ext_add(pr.key) == 4U) grp_win_t = NOW();
1000282e:	0304c703          	lbu	a4,48(s1)
10002832:	c315                	beqz	a4,10002856 <main+0x8ce>
10002834:	0384c703          	lbu	a4,56(s1)
10002838:	cf19                	beqz	a4,10002856 <main+0x8ce>
1000283a:	03a4c503          	lbu	a0,58(s1)
1000283e:	c636                	sw	a3,12(sp)
10002840:	c23e                	sw	a5,4(sp)
10002842:	8d3fd0ef          	jal	10000114 <grp_ext_add>
10002846:	4711                	li	a4,4
10002848:	4792                	lw	a5,4(sp)
1000284a:	46b2                	lw	a3,12(sp)
1000284c:	00e51563          	bne	a0,a4,10002856 <main+0x8ce>
10002850:	4498                	lw	a4,8(s1)
10002852:	42e4a823          	sw	a4,1072(s1)
        if (!pr.sent) {
10002856:	0354c703          	lbu	a4,53(s1)
1000285a:	ef09                	bnez	a4,10002874 <main+0x8ec>
        uint32_t dur = (held ? ir_now() : ir_last_edge()) - pr.t0;
1000285c:	8c1d                	sub	s0,s0,a5
            if (dur > MS2US(IR_LONG_MS))  dispatch(PRESS_LONG);     /* 누르는 중 0.8 s */
1000285e:	000c37b7          	lui	a5,0xc3
10002862:	50078793          	addi	a5,a5,1280 # c3500 <__ROM_SIZE+0x83500>
10002866:	4509                	li	a0,2
10002868:	0087e463          	bltu	a5,s0,10002870 <main+0x8e8>
            else if (!held)               dispatch(PRESS_SHORT);
1000286c:	e681                	bnez	a3,10002874 <main+0x8ec>
1000286e:	4505                	li	a0,1
10002870:	832ff0ef          	jal	100018a2 <dispatch>
        }
    }

    /* 길게 성공 표시 : 누른 지 1.75 s (그 전에 뗐어도 길게였으면 앞 표시가 끝난 뒤) */
    if (!pr.long_ack_done && !lamp_seq_running() &&
10002874:	0394c783          	lbu	a5,57(s1)
        (pr.held ? (uint32_t)(ir_now() - pr.t0) >= MS2US(LONG_ACK_MS) : pr.long_sent)) {
10002878:	0364c403          	lbu	s0,54(s1)
    if (!pr.long_ack_done && !lamp_seq_running() &&
1000287c:	eb8d                	bnez	a5,100028ae <main+0x926>
1000287e:	54dc                	lw	a5,44(s1)
10002880:	e79d                	bnez	a5,100028ae <main+0x926>
10002882:	6a040a63          	beqz	s0,10002f36 <main+0xfae>
        (pr.held ? (uint32_t)(ir_now() - pr.t0) >= MS2US(LONG_ACK_MS) : pr.long_sent)) {
10002886:	0fffe097          	auipc	ra,0xfffe
1000288a:	cb6080e7          	jalr	-842(ra) # 2000053c <ir_now>
1000288e:	40bc                	lw	a5,64(s1)
10002890:	8d1d                	sub	a0,a0,a5
    if (!pr.long_ack_done && !lamp_seq_running() &&
10002892:	001ab7b7          	lui	a5,0x1ab
10002896:	3ef78793          	addi	a5,a5,1007 # 1ab3ef <__ROM_SIZE+0x16b3ef>
1000289a:	00a7b533          	sltu	a0,a5,a0
1000289e:	c901                	beqz	a0,100028ae <main+0x926>
        pr.long_ack_done = 1;
100028a0:	4785                	li	a5,1
        lamp_seq_start(SEQ_ACK, 0);
100028a2:	4581                	li	a1,0
100028a4:	4509                	li	a0,2
        pr.long_ack_done = 1;
100028a6:	02f48ca3          	sb	a5,57(s1)
        lamp_seq_start(SEQ_ACK, 0);
100028aa:	ccafe0ef          	jal	10000d74 <lamp_seq_start>
    }

    if (!pr.held && pr.sent && (pr.long_ack_done || !pr.long_sent))
100028ae:	ec01                	bnez	s0,100028c6 <main+0x93e>
100028b0:	0354c783          	lbu	a5,53(s1)
100028b4:	cb89                	beqz	a5,100028c6 <main+0x93e>
100028b6:	0394c783          	lbu	a5,57(s1)
100028ba:	e781                	bnez	a5,100028c2 <main+0x93a>
100028bc:	0384c783          	lbu	a5,56(s1)
100028c0:	e399                	bnez	a5,100028c6 <main+0x93e>
        pr.active = 0;
100028c2:	02048a23          	sb	zero,52(s1)
}

void ir_log_task(void)
{
    uint32_t r = rejected;
100028c6:	2f84a583          	lw	a1,760(s1)
    if (r) {
100028ca:	c989                	beqz	a1,100028dc <main+0x954>
        rejected = 0;
        log_printf("IR ignore:%x\n", r);
100028cc:	10005537          	lui	a0,0x10005
100028d0:	7a450513          	addi	a0,a0,1956 # 100057a4 <k_bq2+0x2b4>
        rejected = 0;
100028d4:	2e04ac23          	sw	zero,760(s1)
        log_printf("IR ignore:%x\n", r);
100028d8:	d61fe0ef          	jal	10001638 <log_printf>
}

void group_task(void)
{
    while (rxq_rd != rxq_wr) {
100028dc:	4884c703          	lbu	a4,1160(s1)
100028e0:	4f44c783          	lbu	a5,1268(s1)
100028e4:	64f71e63          	bne	a4,a5,10002f40 <main+0xfb8>
        rx_msg_t m = rxq[rxq_rd];
        rxq_rd = (uint8_t)((rxq_rd + 1U) % RXQ_NUM);
        rx_handle(&m);
    }
    resend_task(&rs_ir, tx_ir, 20);
100028e8:	47a2                	lw	a5,8(sp)
100028ea:	4651                	li	a2,20
100028ec:	3d848593          	addi	a1,s1,984
100028f0:	05478513          	addi	a0,a5,84
100028f4:	bd3fe0ef          	jal	100014c6 <resend_task>
    if (!rs_ir.active)                              /* 감지 재전송은 리모컨 재전송이 끝난 뒤 */
100028f8:	47a2                	lw	a5,8(sp)
100028fa:	20001737          	lui	a4,0x20001
100028fe:	7ec70313          	addi	t1,a4,2028 # 200017ec <state>
10002902:	0547c783          	lbu	a5,84(a5)
10002906:	ef91                	bnez	a5,10002922 <main+0x99a>
        resend_task(&rs_motion, tx_motion, 40);
10002908:	47a2                	lw	a5,8(sp)
1000290a:	02800613          	li	a2,40
1000290e:	44448593          	addi	a1,s1,1092
10002912:	05c78513          	addi	a0,a5,92
10002916:	bb1fe0ef          	jal	100014c6 <resend_task>
1000291a:	200017b7          	lui	a5,0x20001
1000291e:	7ec78313          	addi	t1,a5,2028 # 200017ec <state>
    if (!sync_tx.active) return;
10002922:	2cc4c783          	lbu	a5,716(s1)
10002926:	cb89                	beqz	a5,10002938 <main+0x9b0>
    if (cfg.group == GROUP_NONE) { sync_tx.active = 0; return; }
10002928:	0224c703          	lbu	a4,34(s1)
1000292c:	0ff00793          	li	a5,255
10002930:	24f713e3          	bne	a4,a5,10003376 <main+0x13ee>
10002934:	2c048623          	sb	zero,716(s1)
    sync_task();

    rf_private2g4_rx_start(rf_cfg.channel);         /* ★ 수신 다시 켜기 */
10002938:	47a2                	lw	a5,8(sp)
1000293a:	0087d503          	lhu	a0,8(a5)
1000293e:	5d4020ef          	jal	10004f12 <rf_private2g4_rx_start>
    if (frames != rf_rx_frames) {
10002942:	5204a783          	lw	a5,1312(s1)
10002946:	5244a703          	lw	a4,1316(s1)
1000294a:	00f70963          	beq	a4,a5,1000295c <main+0x9d4>
        frames = rf_rx_frames;
1000294e:	50048793          	addi	a5,s1,1280
10002952:	5398                	lw	a4,32(a5)
10002954:	d3d8                	sw	a4,36(a5)
        rf_alive_t = NOW();
10002956:	449c                	lw	a5,8(s1)
10002958:	3cf4aa23          	sw	a5,980(s1)
    if (!rf_2g4_txrx_is_idle() || ELAPSED(sample_t, 20000U))
1000295c:	5e4020ef          	jal	10004f40 <rf_2g4_txrx_is_idle>
10002960:	20001737          	lui	a4,0x20001
10002964:	449c                	lw	a5,8(s1)
10002966:	7ec70313          	addi	t1,a4,2028 # 200017ec <state>
1000296a:	c911                	beqz	a0,1000297e <main+0x9f6>
1000296c:	5284a683          	lw	a3,1320(s1)
10002970:	6715                	lui	a4,0x5
10002972:	e1f70713          	addi	a4,a4,-481 # 4e1f <__RAM_SIZE+0xe1f>
10002976:	40d786b3          	sub	a3,a5,a3
1000297a:	00d77463          	bgeu	a4,a3,10002982 <main+0x9fa>
        idle_t = NOW();
1000297e:	52f32623          	sw	a5,1324(t1)
    if (ELAPSED(idle_t, MS2US(RF_WD_IDLE_MS)) && ELAPSED(kick_t, MS2US(RF_WD_MIN_MS))) {
10002982:	52c32683          	lw	a3,1324(t1)
10002986:	6761                	lui	a4,0x18
    sample_t = NOW();
10002988:	52f32423          	sw	a5,1320(t1)
    if (ELAPSED(idle_t, MS2US(RF_WD_IDLE_MS)) && ELAPSED(kick_t, MS2US(RF_WD_MIN_MS))) {
1000298c:	40d786b3          	sub	a3,a5,a3
10002990:	69f70713          	addi	a4,a4,1695 # 1869f <log_dbg.c.ca1bd216+0x29c>
10002994:	30d776e3          	bgeu	a4,a3,100034a0 <main+0x1518>
10002998:	53032683          	lw	a3,1328(t1)
1000299c:	0007a737          	lui	a4,0x7a
100029a0:	11f70713          	addi	a4,a4,287 # 7a11f <__ROM_SIZE+0x3a11f>
100029a4:	40d786b3          	sub	a3,a5,a3
100029a8:	2ed77ce3          	bgeu	a4,a3,100034a0 <main+0x1518>
        kick_t = idle_t = NOW();
100029ac:	50030713          	addi	a4,t1,1280
        wd_idle_n++;
100029b0:	5b50                	lw	a2,52(a4)
        kick_t = idle_t = NOW();
100029b2:	d75c                	sw	a5,44(a4)
100029b4:	db1c                	sw	a5,48(a4)
        wd_idle_n++;
100029b6:	0605                	addi	a2,a2,1
100029b8:	db50                	sw	a2,52(a4)
        if (wd_idle_n <= 20U || wd_idle_n % 50U == 0U)
100029ba:	4751                	li	a4,20
100029bc:	00c77763          	bgeu	a4,a2,100029ca <main+0xa42>
100029c0:	03200713          	li	a4,50
100029c4:	02e67733          	remu	a4,a2,a4
100029c8:	ef09                	bnez	a4,100029e2 <main+0xa5a>
            log_printf("[%d] RF KICK idle n:%d rx:%d\n", NOW() / 1000U, wd_idle_n, frames);
100029ca:	3e800593          	li	a1,1000
100029ce:	02b7d5b3          	divu	a1,a5,a1
100029d2:	52432683          	lw	a3,1316(t1)
100029d6:	10006537          	lui	a0,0x10006
100029da:	80450513          	addi	a0,a0,-2044 # 10005804 <k_bq2+0x314>
100029de:	c5bfe0ef          	jal	10001638 <log_printf>
        rf_kick();
100029e2:	c27fe0ef          	jal	10001608 <rf_kick>
100029e6:	200017b7          	lui	a5,0x20001
100029ea:	7ec78313          	addi	t1,a5,2028 # 200017ec <state>
100029ee:	00832403          	lw	s0,8(t1)
        if (ELAPSED(sum_t, 60000000U)) {
100029f2:	53c32703          	lw	a4,1340(t1)
100029f6:	039387b7          	lui	a5,0x3938
100029fa:	6ff78793          	addi	a5,a5,1791 # 39386ff <__ROM_SIZE+0x38f86ff>
100029fe:	40e40733          	sub	a4,s0,a4
10002a02:	02e7f663          	bgeu	a5,a4,10002a2e <main+0xaa6>
            log_printf("[%d] RFWD idle:%d quiet:%d rx:%d\n", NOW() / 1000U, wd_idle_n, wd_quiet_n, frames);
10002a06:	3e800593          	li	a1,1000
10002a0a:	02b455b3          	divu	a1,s0,a1
            sum_t = NOW();
10002a0e:	50030793          	addi	a5,t1,1280
            log_printf("[%d] RFWD idle:%d quiet:%d rx:%d\n", NOW() / 1000U, wd_idle_n, wd_quiet_n, frames);
10002a12:	53d8                	lw	a4,36(a5)
10002a14:	5f94                	lw	a3,56(a5)
10002a16:	5bd0                	lw	a2,52(a5)
10002a18:	10006537          	lui	a0,0x10006
10002a1c:	82450513          	addi	a0,a0,-2012 # 10005824 <k_bq2+0x334>
            sum_t = NOW();
10002a20:	dfc0                	sw	s0,60(a5)
            log_printf("[%d] RFWD idle:%d quiet:%d rx:%d\n", NOW() / 1000U, wd_idle_n, wd_quiet_n, frames);
10002a22:	c17fe0ef          	jal	10001638 <log_printf>
    while (hist_cnt && ELAPSED(hist[hist_head].t, HISTORY_TTL_US)) hist_pop();
10002a26:	200017b7          	lui	a5,0x20001
10002a2a:	7ec78313          	addi	t1,a5,2028 # 200017ec <state>
10002a2e:	04734783          	lbu	a5,71(t1)
10002a32:	cf91                	beqz	a5,10002a4e <main+0xac6>
10002a34:	04834783          	lbu	a5,72(t1)
10002a38:	078e                	slli	a5,a5,0x3
10002a3a:	979a                	add	a5,a5,t1
10002a3c:	47f8                	lw	a4,76(a5)
10002a3e:	002dc7b7          	lui	a5,0x2dc
10002a42:	6bf78793          	addi	a5,a5,1727 # 2dc6bf <__ROM_SIZE+0x29c6bf>
10002a46:	40e40733          	sub	a4,s0,a4
10002a4a:	26e7ebe3          	bltu	a5,a4,100034c0 <main+0x1538>
    if (lamp_motion_allowed()) lamp_on_by_motion();     /* 순차 꺼짐 / 번호 없음 → 바로 */
}

void chase_task(void)
{
    if (on_pending && (int32_t)(NOW() - on_due) >= 0) {
10002a4e:	3c934783          	lbu	a5,969(t1)
10002a52:	cb9d                	beqz	a5,10002a88 <main+0xb00>
10002a54:	4f032783          	lw	a5,1264(t1)
10002a58:	40f407b3          	sub	a5,s0,a5
10002a5c:	0207c663          	bltz	a5,10002a88 <main+0xb00>
        on_pending = 0;
10002a60:	3c0304a3          	sb	zero,969(t1)
        if (lamp_motion_allowed()) lamp_on_by_motion();
10002a64:	e60fd0ef          	jal	100000c4 <lamp_motion_allowed>
10002a68:	200017b7          	lui	a5,0x20001
10002a6c:	7ec78313          	addi	t1,a5,2028 # 200017ec <state>
10002a70:	cd01                	beqz	a0,10002a88 <main+0xb00>
void dev_radar_floor_speed(uint32_t n) { floor_hold = n; }
10002a72:	200007b7          	lui	a5,0x20000
10002a76:	4721                	li	a4,8
10002a78:	0ce7a023          	sw	a4,192(a5) # 200000c0 <floor_hold>
    go_on();
10002a7c:	d05fd0ef          	jal	10000780 <go_on>
10002a80:	200017b7          	lui	a5,0x20001
10002a84:	7ec78313          	addi	t1,a5,2028 # 200017ec <state>
    }
    if (learning) {
10002a88:	3c034783          	lbu	a5,960(t1)
10002a8c:	cf89                	beqz	a5,10002aa6 <main+0xb1e>
        uint8_t det;
        if (ELAPSED(learn_t0, MS2US(CHASE_LEARN_MS))) { learning = 0; return; }
10002a8e:	3c432703          	lw	a4,964(t1)
10002a92:	072717b7          	lui	a5,0x7271
10002a96:	dff78793          	addi	a5,a5,-513 # 7270dff <__ROM_SIZE+0x7230dff>
10002a9a:	40e40733          	sub	a4,s0,a4
10002a9e:	22e7f5e3          	bgeu	a5,a4,100034c8 <main+0x1540>
10002aa2:	3c030023          	sb	zero,960(t1)
    }
}

void lamp_task(void)
{
    if (blank && ELAPSED(blank_t0, BLANK_US)) blank = 0;
10002aa6:	02434783          	lbu	a5,36(t1)
10002aaa:	cf91                	beqz	a5,10002ac6 <main+0xb3e>
10002aac:	36832783          	lw	a5,872(t1)
10002ab0:	00832703          	lw	a4,8(t1)
10002ab4:	8f1d                	sub	a4,a4,a5
10002ab6:	001e87b7          	lui	a5,0x1e8
10002aba:	47f78793          	addi	a5,a5,1151 # 1e847f <__ROM_SIZE+0x1a847f>
10002abe:	00e7f463          	bgeu	a5,a4,10002ac6 <main+0xb3e>
10002ac2:	02030223          	sb	zero,36(t1)

    switch (state) {
10002ac6:	00032703          	lw	a4,0(t1)
10002aca:	478d                	li	a5,3
10002acc:	30f704e3          	beq	a4,a5,100035d4 <main+0x164c>
10002ad0:	4791                	li	a5,4
10002ad2:	24f705e3          	beq	a4,a5,1000351c <main+0x1594>
10002ad6:	4789                	li	a5,2
10002ad8:	2cf70ee3          	beq	a4,a5,100035b4 <main+0x162c>
    if (!fading || !ELAPSED(fade_t, FADE_TICK_US)) return;
10002adc:	35934783          	lbu	a5,857(t1)
10002ae0:	c7ad                	beqz	a5,10002b4a <main+0xbc2>
10002ae2:	00832683          	lw	a3,8(t1)
10002ae6:	36432703          	lw	a4,868(t1)
10002aea:	6789                	lui	a5,0x2
10002aec:	70f78793          	addi	a5,a5,1807 # 270f <__STACK_SIZE+0x240f>
10002af0:	40e68733          	sub	a4,a3,a4
10002af4:	04e7fb63          	bgeu	a5,a4,10002b4a <main+0xbc2>
    if (cur_duty < tgt_duty)
10002af8:	36032783          	lw	a5,864(t1)
10002afc:	35c32603          	lw	a2,860(t1)
    fade_t = NOW();
10002b00:	36d32223          	sw	a3,868(t1)
    if (cur_duty < tgt_duty)
10002b04:	2ec7ffe3          	bgeu	a5,a2,10003602 <main+0x167a>
        cur_duty = (tgt_duty - cur_duty > FADE_UP_STEP) ? cur_duty + FADE_UP_STEP : tgt_duty;
10002b08:	40f60733          	sub	a4,a2,a5
10002b0c:	03c00693          	li	a3,60
10002b10:	8432                	mv	s0,a2
10002b12:	00e6f463          	bgeu	a3,a4,10002b1a <main+0xb92>
10002b16:	00d78433          	add	s0,a5,a3
    if (duty > LIGHT_FULL) duty = LIGHT_FULL;
10002b1a:	6785                	lui	a5,0x1
10002b1c:	36832023          	sw	s0,864(t1)
10002b20:	bb878793          	addi	a5,a5,-1096 # bb8 <__STACK_SIZE+0x8b8>
10002b24:	85a2                	mv	a1,s0
10002b26:	0087f363          	bgeu	a5,s0,10002b2c <main+0xba4>
10002b2a:	85be                	mv	a1,a5
    pwm_duty_set(light_pwm.pwm_CH, (uint16_t)duty);
10002b2c:	05c2                	slli	a1,a1,0x10
10002b2e:	81c1                	srli	a1,a1,0x10
10002b30:	4511                	li	a0,4
10002b32:	c232                	sw	a2,4(sp)
10002b34:	b51fd0ef          	jal	10000684 <pwm_duty_set>
    if (cur_duty == tgt_duty) fading = 0;
10002b38:	4612                	lw	a2,4(sp)
10002b3a:	200017b7          	lui	a5,0x20001
10002b3e:	7ec78313          	addi	t1,a5,2028 # 200017ec <state>
10002b42:	00c41463          	bne	s0,a2,10002b4a <main+0xbc2>
10002b46:	34030ca3          	sb	zero,857(t1)
    if (det_flag && ELAPSED(det_t, 1000000U)) det_flag = 0;
10002b4a:	43434783          	lbu	a5,1076(t1)
10002b4e:	cf91                	beqz	a5,10002b6a <main+0xbe2>
10002b50:	43832703          	lw	a4,1080(t1)
10002b54:	00832683          	lw	a3,8(t1)
10002b58:	8e99                	sub	a3,a3,a4
10002b5a:	000f4737          	lui	a4,0xf4
10002b5e:	23f70713          	addi	a4,a4,575 # f423f <__ROM_SIZE+0xb423f>
10002b62:	00d77563          	bgeu	a4,a3,10002b6c <main+0xbe4>
10002b66:	42030a23          	sb	zero,1076(t1)
        cur_duty = (cur_duty - tgt_duty > FADE_DOWN_STEP) ? cur_duty - FADE_DOWN_STEP : tgt_duty;
10002b6a:	4781                	li	a5,0
    if (ir_flag && ELAPSED(ir_t, MS2US(LED_IR_MS))) ir_flag = 0;
10002b6c:	42734703          	lbu	a4,1063(t1)
10002b70:	cf11                	beqz	a4,10002b8c <main+0xc04>
10002b72:	42832703          	lw	a4,1064(t1)
10002b76:	00832683          	lw	a3,8(t1)
10002b7a:	8e99                	sub	a3,a3,a4
10002b7c:	00031737          	lui	a4,0x31
10002b80:	d3f70713          	addi	a4,a4,-705 # 30d3f <hal_clock.c.004ce809+0x17ca1>
10002b84:	00d77463          	bgeu	a4,a3,10002b8c <main+0xc04>
10002b88:	420303a3          	sb	zero,1063(t1)
uint8_t lamp_motion_recent(uint32_t within_ms) { return det_flag && !ELAPSED(det_t, MS2US(within_ms)); }
10002b8c:	cf89                	beqz	a5,10002ba6 <main+0xc1e>
10002b8e:	43832783          	lw	a5,1080(t1)
10002b92:	00832683          	lw	a3,8(t1)
10002b96:	00049737          	lui	a4,0x49
10002b9a:	3df70713          	addi	a4,a4,991 # 493df <__ROM_SIZE+0x93df>
10002b9e:	8e9d                	sub	a3,a3,a5
    uint8_t on = lamp_motion_recent(LED_DET_HOLD_MS) || ir_flag;
10002ba0:	4785                	li	a5,1
uint8_t lamp_motion_recent(uint32_t within_ms) { return det_flag && !ELAPSED(det_t, MS2US(within_ms)); }
10002ba2:	00d77663          	bgeu	a4,a3,10002bae <main+0xc26>
    uint8_t on = lamp_motion_recent(LED_DET_HOLD_MS) || ir_flag;
10002ba6:	42734783          	lbu	a5,1063(t1)
10002baa:	00f037b3          	snez	a5,a5
    if (on != led_on) {
10002bae:	54034683          	lbu	a3,1344(t1)
    uint8_t on = lamp_motion_recent(LED_DET_HOLD_MS) || ir_flag;
10002bb2:	0ff7f713          	zext.b	a4,a5
    if (on != led_on) {
10002bb6:	00f68d63          	beq	a3,a5,10002bd0 <main+0xc48>
        led_on = on;
10002bba:	54e30023          	sb	a4,1344(t1)
        gpio_write(1UL << LED_GPIO, (LED_ACTIVE_LOW ? !on : on) ? GPIO_HIGH : GPIO_LOW);
10002bbe:	40010737          	lui	a4,0x40010
10002bc2:	0741                	addi	a4,a4,16 # 40010010 <__StackTop+0x2000c010>
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | gpio_bits) : (GPIO_INOUT->GPIO_O & ~gpio_bits);
10002bc4:	24079ae3          	bnez	a5,10003618 <main+0x1690>
10002bc8:	5b1c                	lw	a5,48(a4)
10002bca:	0807e793          	ori	a5,a5,128
10002bce:	db1c                	sw	a5,48(a4)
    detect_filt_window(cur, energy, noise_floor);
}

void dev_radar_process(void)
{
    if (pause_req) {
10002bd0:	35834783          	lbu	a5,856(t1)
10002bd4:	240787e3          	beqz	a5,10003622 <main+0x169a>
        pause_req = 0;
        running = 0;
        pause_t = NOW();
10002bd8:	00832783          	lw	a5,8(t1)
        pause_req = 0;
10002bdc:	34030c23          	sb	zero,856(t1)
        running = 0;
10002be0:	46030a23          	sb	zero,1140(t1)
        pause_t = NOW();
10002be4:	54f32223          	sw	a5,1348(t1)
    if (!running && ELAPSED(pause_t, PAUSE_US)) {
        running = 1;
        timer_enable(TIMER1);
    }

    if (fifo_rd == fifo_wr) return;
10002be8:	54834703          	lbu	a4,1352(t1)
10002bec:	200016b7          	lui	a3,0x20001
10002bf0:	54934783          	lbu	a5,1353(t1)
10002bf4:	7ec68693          	addi	a3,a3,2028 # 200017ec <state>
10002bf8:	c236                	sw	a3,4(sp)
}
#endif

void detect_task(void)
{
    if (settling && ELAPSED(settle_t, MS2US(DETECT_BOOT_SETTLE_MS))) settling = 0;
10002bfa:	47534383          	lbu	t2,1141(t1)
10002bfe:	30f70be3          	beq	a4,a5,10003714 <main+0x178c>
    {
        int32_t  x = fifo[fifo_rd];
10002c02:	54834783          	lbu	a5,1352(t1)
        uint32_t y;
        fifo_rd = (uint8_t)((fifo_rd + 1U) % FIFO_NUM);

        y = (uint32_t)biquad(k_bq2, bq2_state, biquad(k_bq1, bq1_state, x));
10002c06:	10005437          	lui	s0,0x10005
10002c0a:	16440413          	addi	s0,s0,356 # 10005164 <x100.1>
        int32_t  x = fifo[fifo_rd];
10002c0e:	0786                	slli	a5,a5,0x1
10002c10:	979a                	add	a5,a5,t1
10002c12:	54c7d603          	lhu	a2,1356(a5)
        fifo_rd = (uint8_t)((fifo_rd + 1U) % FIFO_NUM);
10002c16:	54834783          	lbu	a5,1352(t1)
        y = (uint32_t)biquad(k_bq2, bq2_state, biquad(k_bq1, bq1_state, x));
10002c1a:	56c30593          	addi	a1,t1,1388
10002c1e:	35040513          	addi	a0,s0,848
        fifo_rd = (uint8_t)((fifo_rd + 1U) % FIFO_NUM);
10002c22:	0785                	addi	a5,a5,1
10002c24:	8bbd                	andi	a5,a5,15
10002c26:	c61e                	sw	t2,12(sp)
10002c28:	54f30423          	sb	a5,1352(t1)
        y = (uint32_t)biquad(k_bq2, bq2_state, biquad(k_bq1, bq1_state, x));
10002c2c:	f2efd0ef          	jal	1000035a <biquad>
10002c30:	200017b7          	lui	a5,0x20001
10002c34:	7ec78313          	addi	t1,a5,2028 # 200017ec <state>
10002c38:	862a                	mv	a2,a0
10002c3a:	59c30593          	addi	a1,t1,1436
10002c3e:	38c40513          	addi	a0,s0,908
10002c42:	f18fd0ef          	jal	1000035a <biquad>
        sum_y += y;
10002c46:	200017b7          	lui	a5,0x20001
10002c4a:	7ec78313          	addi	t1,a5,2028 # 200017ec <state>
10002c4e:	47032783          	lw	a5,1136(t1)
        win_acc += (baseline < y) ? y - baseline : baseline - y;
10002c52:	46c32603          	lw	a2,1132(t1)
10002c56:	43b2                	lw	t2,12(sp)
        sum_y += y;
10002c58:	97aa                	add	a5,a5,a0
10002c5a:	46f32823          	sw	a5,1136(t1)
        win_acc += (baseline < y) ? y - baseline : baseline - y;
10002c5e:	40a606b3          	sub	a3,a2,a0
10002c62:	00a67463          	bgeu	a2,a0,10002c6a <main+0xce2>
10002c66:	40c506b3          	sub	a3,a0,a2
10002c6a:	58030713          	addi	a4,t1,1408
10002c6e:	476c                	lw	a1,76(a4)

        if (++win_n >= WINDOW_NUM) window_end();
10002c70:	07f00513          	li	a0,127
        win_acc += (baseline < y) ? y - baseline : baseline - y;
10002c74:	96ae                	add	a3,a3,a1
        if (++win_n >= WINDOW_NUM) window_end();
10002c76:	4b2c                	lw	a1,80(a4)
        win_acc += (baseline < y) ? y - baseline : baseline - y;
10002c78:	c774                	sw	a3,76(a4)
        if (++win_n >= WINDOW_NUM) window_end();
10002c7a:	0585                	addi	a1,a1,1 # 1003f001 <__etext+0x396fd>
10002c7c:	cb2c                	sw	a1,80(a4)
10002c7e:	28b571e3          	bgeu	a0,a1,10003700 <main+0x1778>
    baseline = ((sum_y >> 7) + baseline) >> 1;
10002c82:	839d                	srli	a5,a5,0x7
10002c84:	97b2                	add	a5,a5,a2
10002c86:	8385                	srli	a5,a5,0x1
    uint32_t cur = win_acc, e3 = win_e2, energy;
10002c88:	4b6c                	lw	a1,84(a4)
    baseline = ((sum_y >> 7) + baseline) >> 1;
10002c8a:	46f32623          	sw	a5,1132(t1)
    energy = win_e3 + win_e2 + win_e1 + cur;        /* 4 창 합 */
10002c8e:	4f7c                	lw	a5,92(a4)
10002c90:	4f30                	lw	a2,88(a4)
    if (noise_floor == NF_INIT) {
10002c92:	20000737          	lui	a4,0x20000
    energy = win_e3 + win_e2 + win_e1 + cur;        /* 4 창 합 */
10002c96:	97ae                	add	a5,a5,a1
    if (noise_floor == NF_INIT) {
10002c98:	0c070713          	addi	a4,a4,192 # 200000c0 <floor_hold>
    energy = win_e3 + win_e2 + win_e1 + cur;        /* 4 창 합 */
10002c9c:	97b2                	add	a5,a5,a2
    if (noise_floor == NF_INIT) {
10002c9e:	5360                	lw	s0,100(a4)
    energy = win_e3 + win_e2 + win_e1 + cur;        /* 4 창 합 */
10002ca0:	00d782b3          	add	t0,a5,a3
    if (noise_floor == NF_INIT) {
10002ca4:	01e857b7          	lui	a5,0x1e85
10002ca8:	80078793          	addi	a5,a5,-2048 # 1e84800 <__ROM_SIZE+0x1e44800>
10002cac:	00f41d63          	bne	s0,a5,10002cc6 <main+0xd3e>
        noise_floor = energy + 3000;
10002cb0:	6405                	lui	s0,0x1
10002cb2:	bb840413          	addi	s0,s0,-1096 # bb8 <__STACK_SIZE+0x8b8>
        if (noise_floor > NF_FIRST_LIMIT) noise_floor = NF_FIRST_CLAMP;
10002cb6:	000257b7          	lui	a5,0x25
        noise_floor = energy + 3000;
10002cba:	9416                	add	s0,s0,t0
        if (noise_floor > NF_FIRST_LIMIT) noise_floor = NF_FIRST_CLAMP;
10002cbc:	9f078793          	addi	a5,a5,-1552 # 249f0 <hal_clock.c.004ce809+0xb952>
10002cc0:	1887ebe3          	bltu	a5,s0,10003656 <main+0x16ce>
10002cc4:	d360                	sw	s0,100(a4)
    win_e3 = e3;
10002cc6:	58030793          	addi	a5,t1,1408
10002cca:	cfec                	sw	a1,92(a5)
    if (stab_cnt == 0) {
10002ccc:	53ac                	lw	a1,96(a5)
    win_e2 = win_e1;
10002cce:	cbf0                	sw	a2,84(a5)
    win_e1 = cur;
10002cd0:	cfb4                	sw	a3,88(a5)
    win_n = 0;
10002cd2:	5c032823          	sw	zero,1488(t1)
    sum_y = 0;
10002cd6:	46032823          	sw	zero,1136(t1)
    win_acc = 0;
10002cda:	5c032623          	sw	zero,1484(t1)
    if (stab_cnt == 0) {
10002cde:	e591                	bnez	a1,10002cea <main+0xd62>
        stab_tol = 1;
10002ce0:	4785                	li	a5,1
10002ce2:	5ef32223          	sw	a5,1508(t1)
        stab_ref = energy;
10002ce6:	5e532423          	sw	t0,1512(t1)
    if (!(stab_ref < energy + stab_tol && energy < stab_tol + stab_ref)) {
10002cea:	5e432783          	lw	a5,1508(t1)
10002cee:	5e832603          	lw	a2,1512(t1)
10002cf2:	00f28533          	add	a0,t0,a5
10002cf6:	00a67563          	bgeu	a2,a0,10002d00 <main+0xd78>
10002cfa:	97b2                	add	a5,a5,a2
10002cfc:	16f2e2e3          	bltu	t0,a5,10003660 <main+0x16d8>
    stab_cnt = 0;
10002d00:	5e032023          	sw	zero,1504(t1)
    stab_sum = 0;
10002d04:	5e032623          	sw	zero,1516(t1)
    if (settling) return;
10002d08:	200398e3          	bnez	t2,10003718 <main+0x1790>
    win_thr = (noise_floor + (VERIFY_FILT_X16 >= 16 ? cfg.sens : (cfg.sens >> 4) * VERIFY_FILT_X16)) / 4U;
10002d0c:	01432783          	lw	a5,20(t1)
10002d10:	4729                	li	a4,10
10002d12:	8391                	srli	a5,a5,0x4
10002d14:	02e787b3          	mul	a5,a5,a4
10002d18:	97a2                	add	a5,a5,s0
10002d1a:	8389                	srli	a5,a5,0x2
10002d1c:	5ef32823          	sw	a5,1520(t1)
    if (window_energy > win_thr) filt_mark();
10002d20:	00d7fa63          	bgeu	a5,a3,10002d34 <main+0xdac>
10002d24:	c616                	sw	t0,12(sp)
10002d26:	e1afd0ef          	jal	10000340 <filt_mark>
10002d2a:	42b2                	lw	t0,12(sp)
10002d2c:	200017b7          	lui	a5,0x20001
10002d30:	7ec78313          	addi	t1,a5,2028 # 200017ec <state>
    diag_thr = noise_floor + cfg.sens;
10002d34:	01432783          	lw	a5,20(t1)
    diag_energy = energy4;
10002d38:	40030713          	addi	a4,t1,1024
10002d3c:	02572e23          	sw	t0,60(a4)
    diag_thr = noise_floor + cfg.sens;
10002d40:	97a2                	add	a5,a5,s0
10002d42:	c33c                	sw	a5,64(a4)
    diag_floor = noise_floor;
10002d44:	58030713          	addi	a4,t1,1408
10002d48:	db60                	sw	s0,116(a4)
    if (energy4 > diag_max) diag_max = energy4;
10002d4a:	5f38                	lw	a4,120(a4)
10002d4c:	00577463          	bgeu	a4,t0,10002d54 <main+0xdcc>
10002d50:	5e532c23          	sw	t0,1528(t1)
    if (!(noise_floor + cfg.sens < energy4)) return;       /* V1.2 판정 */
10002d54:	0057f863          	bgeu	a5,t0,10002d64 <main+0xddc>
    filt_mark();
10002d58:	de8fd0ef          	jal	10000340 <filt_mark>
    else if (source_is(SRC_AND)) {
10002d5c:	200017b7          	lui	a5,0x20001
10002d60:	7ec78313          	addi	t1,a5,2028 # 200017ec <state>
    if (filt_hit && ELAPSED(filt_hit_t, FILT_KEEP_US)) filt_hit = 0;
10002d64:	2d834783          	lbu	a5,728(t1)
10002d68:	cf91                	beqz	a5,10002d84 <main+0xdfc>
10002d6a:	2dc32783          	lw	a5,732(t1)
10002d6e:	00832703          	lw	a4,8(t1)
10002d72:	8f1d                	sub	a4,a4,a5
10002d74:	000f47b7          	lui	a5,0xf4
10002d78:	23f78793          	addi	a5,a5,575 # f423f <__ROM_SIZE+0xb423f>
10002d7c:	00e7f463          	bgeu	a5,a4,10002d84 <main+0xdfc>
10002d80:	2c030c23          	sb	zero,728(t1)
    if (cfg.sens == sens_applied) return;
10002d84:	01432503          	lw	a0,20(t1)
10002d88:	47832783          	lw	a5,1144(t1)
10002d8c:	06f50863          	beq	a0,a5,10002dfc <main+0xe74>
    if (retry_pending && !ELAPSED(retry_t, 5000000U)) return;
10002d90:	5fc34783          	lbu	a5,1532(t1)
10002d94:	cf81                	beqz	a5,10002dac <main+0xe24>
10002d96:	60032783          	lw	a5,1536(t1)
10002d9a:	00832703          	lw	a4,8(t1)
10002d9e:	8f1d                	sub	a4,a4,a5
10002da0:	004c57b7          	lui	a5,0x4c5
10002da4:	b3f78793          	addi	a5,a5,-1217 # 4c4b3f <__ROM_SIZE+0x484b3f>
10002da8:	04e7fa63          	bgeu	a5,a4,10002dfc <main+0xe74>
10002dac:	400007b7          	lui	a5,0x40000
10002db0:	5721                	li	a4,-24
10002db2:	10e78023          	sb	a4,256(a5) # 40000100 <__StackTop+0x1fffc100>
    fail = at10_set_threshold(cfg.sens);
10002db6:	fa5fe0ef          	jal	10001d5a <at10_set_threshold>
10002dba:	c62a                	sw	a0,12(sp)
    at10_soft_reset();
10002dbc:	feffe0ef          	jal	10001daa <at10_soft_reset>
    hal_clock_time_run();
10002dc0:	ad7fd0ef          	jal	10000896 <hal_clock_time_run>
    ignore = 1;
10002dc4:	200017b7          	lui	a5,0x20001
10002dc8:	7ec78313          	addi	t1,a5,2028 # 200017ec <state>
10002dcc:	00832783          	lw	a5,8(t1)
    if (fail) {
10002dd0:	45b2                	lw	a1,12(sp)
    ignore = 1;
10002dd2:	4705                	li	a4,1
10002dd4:	46e30e23          	sb	a4,1148(t1)
    ignore_t = NOW();
10002dd8:	48f32023          	sw	a5,1152(t1)
    if (fail) {
10002ddc:	140582e3          	beqz	a1,10003720 <main+0x1798>
        log_printf("AT10 thr fail:%x\n", fail);
10002de0:	10006537          	lui	a0,0x10006
10002de4:	84850513          	addi	a0,a0,-1976 # 10005848 <k_bq2+0x358>
        retry_t = NOW();
10002de8:	60f32023          	sw	a5,1536(t1)
        retry_pending = 1;
10002dec:	5ee30e23          	sb	a4,1532(t1)
        log_printf("AT10 thr fail:%x\n", fail);
10002df0:	849fe0ef          	jal	10001638 <log_printf>
10002df4:	200017b7          	lui	a5,0x20001
10002df8:	7ec78313          	addi	t1,a5,2028 # 200017ec <state>
	uint32_t read_gpio_val = GPIO_INOUT->GPIO_I;
10002dfc:	400107b7          	lui	a5,0x40010
10002e00:	5398                	lw	a4,32(a5)

    sens_task();

    raw = gpio_read_bits(1UL << AT10_OUT_GPIO) ? 1 : 0;
    if (!AT10_ACTIVE_HIGH) raw ^= 1;
    if (ignore) {
10002e02:	47c34783          	lbu	a5,1148(t1)
10002e06:	00832403          	lw	s0,8(t1)
10002e0a:	cf91                	beqz	a5,10002e26 <main+0xe9e>
        if (ELAPSED(ignore_t, MS2US(AT10_IGNORE_AFTER_RESET_MS))) ignore = 0;
10002e0c:	48032603          	lw	a2,1152(t1)
10002e10:	000926b7          	lui	a3,0x92
10002e14:	7bf68693          	addi	a3,a3,1983 # 927bf <__ROM_SIZE+0x527bf>
10002e18:	40c40633          	sub	a2,s0,a2
        else raw = 0;                                   /* 리셋 직후 자체검사 High 무시 */
10002e1c:	4781                	li	a5,0
        if (ELAPSED(ignore_t, MS2US(AT10_IGNORE_AFTER_RESET_MS))) ignore = 0;
10002e1e:	00c6f763          	bgeu	a3,a2,10002e2c <main+0xea4>
10002e22:	46030e23          	sb	zero,1148(t1)
	if(gpio_bits&read_gpio_val)
10002e26:	01275793          	srli	a5,a4,0x12
10002e2a:	8b85                	andi	a5,a5,1
    }

    if (raw != raw_prev) {
10002e2c:	60434703          	lbu	a4,1540(t1)
10002e30:	10f700e3          	beq	a4,a5,10003730 <main+0x17a8>
        raw_prev = raw;
10002e34:	60f30223          	sb	a5,1540(t1)
        raw_t = NOW();
        edge_seen = 1;
#if (DIAG_LOG)
        diag_edges++;
10002e38:	60c32783          	lw	a5,1548(t1)
        raw_t = NOW();
10002e3c:	60832423          	sw	s0,1544(t1)
        diag_edges++;
10002e40:	0785                	addi	a5,a5,1 # 40010001 <__StackTop+0x2000c001>
10002e42:	60f32623          	sw	a5,1548(t1)
#endif
    } else if (raw != at10_active && ELAPSED(raw_t, MS2US(AT10_DEB_MS))) {
        at10_active = raw;
    }
    if (at10_active) {
10002e46:	61034283          	lbu	t0,1552(t1)
10002e4a:	100284e3          	beqz	t0,10003752 <main+0x17ca>
        hi_valid = 1;
10002e4e:	4785                	li	a5,1
10002e50:	60f308a3          	sb	a5,1553(t1)
        last_hi = NOW();
10002e54:	60832a23          	sw	s0,1556(t1)
void lamp_led_motion(void) { det_flag = 1; det_t = NOW(); }
10002e58:	42f30a23          	sb	a5,1076(t1)
10002e5c:	42832c23          	sw	s0,1080(t1)
    } else if (hi_valid && ELAPSED(last_hi, FILT_KEEP_US)) {
        hi_valid = 0;
    }

#if (DIAG_LOG)
    if (at10_active != diag_at10_prev) {
10002e60:	61834783          	lbu	a5,1560(t1)
10002e64:	02578563          	beq	a5,t0,10002e8e <main+0xf06>
        diag_at10_prev = at10_active;
        log_printf("[%d] AT10 OUT=%d\n", NOW() / 1000U, at10_active);
10002e68:	3e800593          	li	a1,1000
10002e6c:	02b455b3          	divu	a1,s0,a1
10002e70:	10006537          	lui	a0,0x10006
10002e74:	8616                	mv	a2,t0
10002e76:	85c50513          	addi	a0,a0,-1956 # 1000585c <k_bq2+0x36c>
        diag_at10_prev = at10_active;
10002e7a:	60530c23          	sb	t0,1560(t1)
        log_printf("[%d] AT10 OUT=%d\n", NOW() / 1000U, at10_active);
10002e7e:	c616                	sw	t0,12(sp)
10002e80:	fb8fe0ef          	jal	10001638 <log_printf>
10002e84:	42b2                	lw	t0,12(sp)
10002e86:	200017b7          	lui	a5,0x20001
10002e8a:	7ec78313          	addi	t1,a5,2028 # 200017ec <state>
    }
    if (ELAPSED(diag_t, 2000000U)) {        /* 2 s 마다 : max = 그 사이 최대 에너지, edges = AT10 변화 누적 */
10002e8e:	48432703          	lw	a4,1156(t1)
10002e92:	001e87b7          	lui	a5,0x1e8
10002e96:	47f78793          	addi	a5,a5,1151 # 1e847f <__ROM_SIZE+0x1a847f>
10002e9a:	40e40733          	sub	a4,s0,a4
10002e9e:	06e7fa63          	bgeu	a5,a4,10002f12 <main+0xf8a>
        diag_t = NOW();
        log_printf("[%d] ST max:%d floor:%d sens:%d edges:%d fb:%d", NOW() / 1000U, diag_max,
10002ea2:	3e800593          	li	a1,1000
10002ea6:	02b455b3          	divu	a1,s0,a1
        diag_t = NOW();
10002eaa:	48832223          	sw	s0,1156(t1)
        log_printf("[%d] ST max:%d floor:%d sens:%d edges:%d fb:%d", NOW() / 1000U, diag_max,
10002eae:	c002                	sw	zero,0(sp)
10002eb0:	58030613          	addi	a2,t1,1408
10002eb4:	01432703          	lw	a4,20(t1)
10002eb8:	5a74                	lw	a3,116(a2)
10002eba:	60c32783          	lw	a5,1548(t1)
10002ebe:	5e30                	lw	a2,120(a2)
10002ec0:	10006537          	lui	a0,0x10006
10002ec4:	87050513          	addi	a0,a0,-1936 # 10005870 <k_bq2+0x380>
10002ec8:	c616                	sw	t0,12(sp)
10002eca:	f6efe0ef          	jal	10001638 <log_printf>
                   diag_floor, cfg.sens, diag_edges, fallback);
        /* at10 = 임계 레지스터, lux = 광센서 mV, th = 조도 기준 mV (lux < th 이면 주간) */
        log_printf(" at10:%d lux:%d th:%d\n", at10_threshold_reg(cfg.sens), dev_ls_mv(), cfg.lux_mv);
10002ece:	200017b7          	lui	a5,0x20001
10002ed2:	7ec78313          	addi	t1,a5,2028 # 200017ec <state>
10002ed6:	01432503          	lw	a0,20(t1)
10002eda:	d2afd0ef          	jal	10000404 <at10_threshold_reg>
10002ede:	200017b7          	lui	a5,0x20001
10002ee2:	20002737          	lui	a4,0x20002
10002ee6:	7ec78313          	addi	t1,a5,2028 # 200017ec <state>
10002eea:	c6c70393          	addi	t2,a4,-916 # 20001c6c <ignore_t>
10002eee:	02035683          	lhu	a3,32(t1)
10002ef2:	06c3a603          	lw	a2,108(t2)
10002ef6:	85aa                	mv	a1,a0
10002ef8:	10006537          	lui	a0,0x10006
10002efc:	8a050513          	addi	a0,a0,-1888 # 100058a0 <k_bq2+0x3b0>
10002f00:	f38fe0ef          	jal	10001638 <log_printf>
        diag_max = 0;
10002f04:	200017b7          	lui	a5,0x20001
10002f08:	42b2                	lw	t0,12(sp)
10002f0a:	7ec78313          	addi	t1,a5,2028 # 200017ec <state>
10002f0e:	5e032c23          	sw	zero,1528(t1)
    if (!at10_active) {
10002f12:	060292e3          	bnez	t0,10003776 <main+0x17ee>
        v_state = V_IDLE;
10002f16:	60030ca3          	sb	zero,1561(t1)
10002f1a:	400007b7          	lui	a5,0x40000
10002f1e:	5721                	li	a4,-24
10002f20:	10e78023          	sb	a4,256(a5) # 40000100 <__StackTop+0x1fffc100>
}
10002f24:	f60ff06f          	j	10002684 <main+0x6fc>
uint32_t ir_last_edge(void) { return last_edge; }
10002f28:	3204a403          	lw	s0,800(s1)
        uint32_t dur = (held ? ir_now() : ir_last_edge()) - pr.t0;
10002f2c:	40bc                	lw	a5,64(s1)
        if (!held) pr.held = 0;
10002f2e:	02048b23          	sb	zero,54(s1)
10002f32:	4681                	li	a3,0
10002f34:	b8ed                	j	1000282e <main+0x8a6>
    if (!pr.long_ack_done && !lamp_seq_running() &&
10002f36:	0384c503          	lbu	a0,56(s1)
10002f3a:	00a03533          	snez	a0,a0
10002f3e:	b285                	j	1000289e <main+0x916>
        rx_msg_t m = rxq[rxq_rd];
10002f40:	4884c783          	lbu	a5,1160(s1)
10002f44:	078e                	slli	a5,a5,0x3
10002f46:	97a6                	add	a5,a5,s1
10002f48:	48c7c703          	lbu	a4,1164(a5)
10002f4c:	48f7c683          	lbu	a3,1167(a5)
10002f50:	48e7c403          	lbu	s0,1166(a5)
10002f54:	c63a                	sw	a4,12(sp)
10002f56:	c836                	sw	a3,16(sp)
10002f58:	48d7c703          	lbu	a4,1165(a5)
10002f5c:	4907d683          	lhu	a3,1168(a5)
10002f60:	4907a783          	lw	a5,1168(a5)
10002f64:	0086d613          	srli	a2,a3,0x8
10002f68:	c23e                	sw	a5,4(sp)
        rxq_rd = (uint8_t)((rxq_rd + 1U) % RXQ_NUM);
10002f6a:	4884c783          	lbu	a5,1160(s1)
10002f6e:	0ff6f693          	zext.b	a3,a3
10002f72:	06a2                	slli	a3,a3,0x8
10002f74:	00c6e2b3          	or	t0,a3,a2
10002f78:	0785                	addi	a5,a5,1
10002f7a:	46b1                	li	a3,12
10002f7c:	02d7f7b3          	remu	a5,a5,a3
    if (m->group == GROUP_NONE || hist_has(m->type, m->id)) return;
10002f80:	46b2                	lw	a3,12(sp)
10002f82:	d016                	sw	t0,32(sp)
        rxq_rd = (uint8_t)((rxq_rd + 1U) % RXQ_NUM);
10002f84:	48f48423          	sb	a5,1160(s1)
    if (m->group == GROUP_NONE || hist_has(m->type, m->id)) return;
10002f88:	0ff00793          	li	a5,255
10002f8c:	94f688e3          	beq	a3,a5,100028dc <main+0x954>
static uint8_t hist_has(uint8_t type, uint8_t id) { return (id_map[id] & TYPE_BIT(type)) != 0; }
10002f90:	00e486b3          	add	a3,s1,a4
10002f94:	1cc6c683          	lbu	a3,460(a3)
10002f98:	00747793          	andi	a5,s0,7
10002f9c:	4385                	li	t2,1
10002f9e:	00f397b3          	sll	a5,t2,a5
    if (m->group == GROUP_NONE || hist_has(m->type, m->id)) return;
10002fa2:	8ff5                	and	a5,a5,a3
10002fa4:	92079ce3          	bnez	a5,100028dc <main+0x954>
    hist_add(m->type, m->id);
10002fa8:	85ba                	mv	a1,a4
10002faa:	8522                	mv	a0,s0
10002fac:	ca3a                	sw	a4,20(sp)
10002fae:	a56fd0ef          	jal	10000204 <hist_add>
    log_printf("[%d] RF RX type:%d group:%d id:%d (my group:%d) data:%x",
10002fb2:	4488                	lw	a0,8(s1)
10002fb4:	3e800593          	li	a1,1000
10002fb8:	4792                	lw	a5,4(sp)
10002fba:	02b555b3          	divu	a1,a0,a1
10002fbe:	4752                	lw	a4,20(sp)
10002fc0:	c03e                	sw	a5,0(sp)
10002fc2:	0224c783          	lbu	a5,34(s1)
10002fc6:	46b2                	lw	a3,12(sp)
10002fc8:	10005537          	lui	a0,0x10005
10002fcc:	8622                	mv	a2,s0
10002fce:	7b450513          	addi	a0,a0,1972 # 100057b4 <k_bq2+0x2c4>
10002fd2:	ce3a                	sw	a4,28(sp)
10002fd4:	e64fe0ef          	jal	10001638 <log_printf>
    log_printf(" allow:%d lux:%d th:%d\n", lamp_motion_allowed(), dev_ls_mv(), cfg.lux_mv);
10002fd8:	8ecfd0ef          	jal	100000c4 <lamp_motion_allowed>
10002fdc:	0204d683          	lhu	a3,32(s1)
10002fe0:	4ec4a603          	lw	a2,1260(s1)
10002fe4:	85aa                	mv	a1,a0
10002fe6:	10005537          	lui	a0,0x10005
10002fea:	7ec50513          	addi	a0,a0,2028 # 100057ec <k_bq2+0x2fc>
10002fee:	e4afe0ef          	jal	10001638 <log_printf>
    p[18] = (uint8_t)(data >> 24);
10002ff2:	4792                	lw	a5,4(sp)
    p[20] = (uint8_t)(data >> 8);
10002ff4:	4712                	lw	a4,4(sp)
    if (m->type == PKT_IR) {
10002ff6:	4385                	li	t2,1
    p[18] = (uint8_t)(data >> 24);
10002ff8:	83e1                	srli	a5,a5,0x18
10002ffa:	ca3e                	sw	a5,20(sp)
10002ffc:	4792                	lw	a5,4(sp)
    p[20] = (uint8_t)(data >> 8);
10002ffe:	00875693          	srli	a3,a4,0x8
    if (m->type == PKT_IR) {
10003002:	5282                	lw	t0,32(sp)
    p[18] = (uint8_t)(data >> 24);
10003004:	0187d613          	srli	a2,a5,0x18
    p[19] = (uint8_t)(data >> 16);
10003008:	83c1                	srli	a5,a5,0x10
1000300a:	cc3e                	sw	a5,24(sp)
1000300c:	01814783          	lbu	a5,24(sp)
    if (m->type == PKT_IR) {
10003010:	4772                	lw	a4,28(sp)
    p[20] = (uint8_t)(data >> 8);
10003012:	0ff6f693          	zext.b	a3,a3
    if (m->type == PKT_IR) {
10003016:	1e741463          	bne	s0,t2,100031fe <main+0x1276>
1000301a:	d036                	sw	a3,32(sp)
    p[19] = (uint8_t)(data >> 16);
1000301c:	3ef485a3          	sb	a5,1003(s1)
    p[15] = group;
10003020:	46b2                	lw	a3,12(sp)
    p[19] = (uint8_t)(data >> 16);
10003022:	cc3e                	sw	a5,24(sp)
    p[22] = press;
10003024:	47c2                	lw	a5,16(sp)
        frame_send(tx_ir);
10003026:	3d848513          	addi	a0,s1,984
    p[15] = group;
1000302a:	3ed483a3          	sb	a3,999(s1)
    p[16] = id;
1000302e:	3ee48423          	sb	a4,1000(s1)
    p[18] = (uint8_t)(data >> 24);
10003032:	3ec48523          	sb	a2,1002(s1)
10003036:	ce32                	sw	a2,28(sp)
    p[20] = (uint8_t)(data >> 8);
10003038:	3e549623          	sh	t0,1004(s1)
    p[22] = press;
1000303c:	3ef48723          	sb	a5,1006(s1)
    p[17] = type;
10003040:	3e8484a3          	sb	s0,1001(s1)
        frame_send(tx_ir);
10003044:	c5afe0ef          	jal	1000149e <frame_send>
        resend_start(&rs_ir, 20);
10003048:	47a2                	lw	a5,8(sp)
1000304a:	45d1                	li	a1,20
1000304c:	05478513          	addi	a0,a5,84
10003050:	a5efd0ef          	jal	100002ae <resend_start>
        if (cfg.group == m->group)
10003054:	0224c703          	lbu	a4,34(s1)
10003058:	45b2                	lw	a1,12(sp)
1000305a:	20001537          	lui	a0,0x20001
1000305e:	47e2                	lw	a5,24(sp)
10003060:	4672                	lw	a2,28(sp)
10003062:	5682                	lw	a3,32(sp)
10003064:	7ec50313          	addi	t1,a0,2028 # 200017ec <state>
10003068:	86b71ae3          	bne	a4,a1,100028dc <main+0x954>
    if ((code & 0xFFU) != 0x45U || locked) return;
1000306c:	4712                	lw	a4,4(sp)
1000306e:	0ff77593          	zext.b	a1,a4
10003072:	04500713          	li	a4,69
10003076:	86e593e3          	bne	a1,a4,100028dc <main+0x954>
1000307a:	3b84c703          	lbu	a4,952(s1)
1000307e:	84071fe3          	bnez	a4,100028dc <main+0x954>
    if (cmd == CMD_CUSTOM) {
10003082:	45d2                	lw	a1,20(sp)
10003084:	05c00713          	li	a4,92
10003088:	0ee59663          	bne	a1,a4,10003174 <main+0x11ec>
        if (sub == SUB_CLAIM) {                         /* press = 보낸 기기 ID */
1000308c:	470d                	li	a4,3
1000308e:	04e79763          	bne	a5,a4,100030dc <main+0x1154>
    if (!learning || pos == 0U) return;
10003092:	3c04c783          	lbu	a5,960(s1)
10003096:	840783e3          	beqz	a5,100028dc <main+0x954>
1000309a:	840681e3          	beqz	a3,100028dc <main+0x954>
    if (next_pos <= pos) next_pos = (uint8_t)(pos + 1U);
1000309e:	20000437          	lui	s0,0x20000
100030a2:	0c040413          	addi	s0,s0,192 # 200000c0 <floor_hold>
100030a6:	00444783          	lbu	a5,4(s0)
100030aa:	00f6e663          	bltu	a3,a5,100030b6 <main+0x112e>
100030ae:	00168793          	addi	a5,a3,1
100030b2:	00f40223          	sb	a5,4(s0)
static uint8_t my_pos(void) { return cfg.flags & FL_POS; }
100030b6:	01134783          	lbu	a5,17(t1)
    if (my_pos() == pos && group_my_id() > id) claim(next_pos); /* 번호 충돌 → ID 큰 쪽이 양보 */
100030ba:	8bfd                	andi	a5,a5,31
100030bc:	82d790e3          	bne	a5,a3,100028dc <main+0x954>
100030c0:	a0cfd0ef          	jal	100002cc <group_my_id>
100030c4:	47c2                	lw	a5,16(sp)
100030c6:	80a7fbe3          	bgeu	a5,a0,100028dc <main+0x954>
100030ca:	00444503          	lbu	a0,4(s0)
    if (pos > FL_POS) return;                   /* 최대 31 대 */
100030ce:	47fd                	li	a5,31
100030d0:	80a7e6e3          	bltu	a5,a0,100028dc <main+0x954>
100030d4:	ceefe0ef          	jal	100015c2 <claim.part.0>
100030d8:	805ff06f          	j	100028dc <main+0x954>
        if (sub == SUB_BR_UP || sub == SUB_BR_DN) {
100030dc:	ffc78713          	addi	a4,a5,-4
100030e0:	c23a                	sw	a4,4(sp)
100030e2:	00414703          	lbu	a4,4(sp)
100030e6:	04e46463          	bltu	s0,a4,1000312e <main+0x11a6>
            if (is_own_echo(sub == SUB_BR_UP ? 0x03 : 0x07, PRESS_SHORT)) return;
100030ea:	4711                	li	a4,4
100030ec:	451d                	li	a0,7
100030ee:	00e79363          	bne	a5,a4,100030f4 <main+0x116c>
100030f2:	450d                	li	a0,3
100030f4:	4585                	li	a1,1
100030f6:	888fd0ef          	jal	1000017e <is_own_echo>
100030fa:	200017b7          	lui	a5,0x20001
100030fe:	7ec78313          	addi	t1,a5,2028 # 200017ec <state>
10003102:	fc051d63          	bnez	a0,100028dc <main+0x954>
lamp_state_t lamp_state(void) { return state; }
10003106:	00032403          	lw	s0,0(t1)
    sync_tx.active = 0;
1000310a:	2c030623          	sb	zero,716(t1)
    return s == LAMP_SEQ ? LAMP_STANDBY : s;
1000310e:	4791                	li	a5,4
10003110:	00f41363          	bne	s0,a5,10003116 <main+0x118e>
10003114:	440d                	li	s0,3
            lamp_seq_abort();
10003116:	fe7fc0ef          	jal	100000fc <lamp_seq_abort>
            brightness_step(sub == SUB_BR_UP);
1000311a:	4792                	lw	a5,4(sp)
1000311c:	0017b513          	seqz	a0,a5
10003120:	844fe0ef          	jal	10001164 <brightness_step>
        lamp_restore(prev);                             /* 밝기 키 : 표시 없이 */
10003124:	8522                	mv	a0,s0
10003126:	ee2fd0ef          	jal	10000808 <lamp_restore>
1000312a:	fb2ff06f          	j	100028dc <main+0x954>
        } else if (sub == SUB_LEARN || sub == SUB_OFF) {
1000312e:	fff78713          	addi	a4,a5,-1
10003132:	0ff77713          	zext.b	a4,a4
10003136:	4685                	li	a3,1
10003138:	fae6e263          	bltu	a3,a4,100028dc <main+0x954>
            if (is_own_echo(sub == SUB_LEARN ? 0x03 : 0x07, PRESS_LONG)) return;
1000313c:	451d                	li	a0,7
1000313e:	00d79363          	bne	a5,a3,10003144 <main+0x11bc>
10003142:	450d                	li	a0,3
10003144:	4589                	li	a1,2
10003146:	c23e                	sw	a5,4(sp)
10003148:	836fd0ef          	jal	1000017e <is_own_echo>
1000314c:	20001737          	lui	a4,0x20001
10003150:	4792                	lw	a5,4(sp)
10003152:	7ec70313          	addi	t1,a4,2028 # 200017ec <state>
10003156:	f8051363          	bnez	a0,100028dc <main+0x954>
1000315a:	2c030623          	sb	zero,716(t1)
            if (sub == SUB_LEARN) chase_learn_begin();
1000315e:	4705                	li	a4,1
10003160:	00e79663          	bne	a5,a4,1000316c <main+0x11e4>
10003164:	ac2fe0ef          	jal	10001426 <chase_learn_begin>
10003168:	f74ff06f          	j	100028dc <main+0x954>
            else                  chase_disable();
1000316c:	b00fe0ef          	jal	1000146c <chase_disable>
10003170:	f6cff06f          	j	100028dc <main+0x954>
    if (cmd != (uint8_t)~key || key > 0x1FU) return;
10003174:	fff7c713          	not	a4,a5
10003178:	0ff77713          	zext.b	a4,a4
1000317c:	f6e61063          	bne	a2,a4,100028dc <main+0x954>
10003180:	477d                	li	a4,31
10003182:	f4f76d63          	bltu	a4,a5,100028dc <main+0x954>
    if (is_own_echo(key, press)) return;
10003186:	45c2                	lw	a1,16(sp)
10003188:	853e                	mv	a0,a5
1000318a:	c23e                	sw	a5,4(sp)
1000318c:	ff3fc0ef          	jal	1000017e <is_own_echo>
10003190:	f4051663          	bnez	a0,100028dc <main+0x954>
10003194:	200017b7          	lui	a5,0x20001
10003198:	7ec78313          	addi	t1,a5,2028 # 200017ec <state>
1000319c:	00032403          	lw	s0,0(t1)
100031a0:	2c030623          	sb	zero,716(t1)
    return s == LAMP_SEQ ? LAMP_STANDBY : s;
100031a4:	4711                	li	a4,4
100031a6:	4792                	lw	a5,4(sp)
100031a8:	00e41363          	bne	s0,a4,100031ae <main+0x1226>
100031ac:	440d                	li	s0,3
100031ae:	c23e                	sw	a5,4(sp)
    lamp_seq_abort();
100031b0:	f4dfc0ef          	jal	100000fc <lamp_seq_abort>
    key_apply(key, press);
100031b4:	4792                	lw	a5,4(sp)
100031b6:	45c2                	lw	a1,16(sp)
100031b8:	853e                	mv	a0,a5
100031ba:	828fe0ef          	jal	100011e2 <key_apply>
void lamp_led_remote(void) { ir_flag = 1;  ir_t = NOW(); }
100031be:	200017b7          	lui	a5,0x20001
100031c2:	7ec78313          	addi	t1,a5,2028 # 200017ec <state>
100031c6:	4705                	li	a4,1
100031c8:	42e303a3          	sb	a4,1063(t1)
100031cc:	00832703          	lw	a4,8(t1)
    if (press != PRESS_LONG && (is_brightness_key(key) || (key >= 0x18U && key <= 0x1DU)))
100031d0:	47c2                	lw	a5,16(sp)
100031d2:	42e32423          	sw	a4,1064(t1)
100031d6:	4709                	li	a4,2
100031d8:	00e78d63          	beq	a5,a4,100031f2 <main+0x126a>
100031dc:	4792                	lw	a5,4(sp)
100031de:	01a7f693          	andi	a3,a5,26
100031e2:	f4e681e3          	beq	a3,a4,10003124 <main+0x119c>
100031e6:	17a1                	addi	a5,a5,-24
100031e8:	0ff7f793          	zext.b	a5,a5
100031ec:	4715                	li	a4,5
100031ee:	f2f77be3          	bgeu	a4,a5,10003124 <main+0x119c>
        lamp_seq_start(SEQ_ACK, 0);
100031f2:	4581                	li	a1,0
100031f4:	4509                	li	a0,2
100031f6:	b7ffd0ef          	jal	10000d74 <lamp_seq_start>
100031fa:	ee2ff06f          	j	100028dc <main+0x954>
    p[15] = group;
100031fe:	46b2                	lw	a3,12(sp)
    frame_send(tx_motion);
10003200:	44448513          	addi	a0,s1,1092
    p[16] = id;
10003204:	44e48a23          	sb	a4,1108(s1)
    p[15] = group;
10003208:	44d489a3          	sb	a3,1107(s1)
    p[17] = type;
1000320c:	44848aa3          	sb	s0,1109(s1)
    p[18] = (uint8_t)(data >> 24);
10003210:	44c48b23          	sb	a2,1110(s1)
    p[19] = (uint8_t)(data >> 16);
10003214:	44f48ba3          	sb	a5,1111(s1)
    p[20] = (uint8_t)(data >> 8);
10003218:	44549c23          	sh	t0,1112(s1)
    p[22] = press;
1000321c:	44048d23          	sb	zero,1114(s1)
    frame_send(tx_motion);
10003220:	a7efe0ef          	jal	1000149e <frame_send>
    if (m->type == 0) return;
10003224:	ea040c63          	beqz	s0,100028dc <main+0x954>
    resend_start(&rs_motion, 40);
10003228:	200007b7          	lui	a5,0x20000
1000322c:	0c078793          	addi	a5,a5,192 # 200000c0 <floor_hold>
10003230:	05c78513          	addi	a0,a5,92
10003234:	02800593          	li	a1,40
10003238:	c83e                	sw	a5,16(sp)
1000323a:	874fd0ef          	jal	100002ae <resend_start>
    if (cfg.group != m->group) return;
1000323e:	0224c783          	lbu	a5,34(s1)
10003242:	4732                	lw	a4,12(sp)
10003244:	e8e79c63          	bne	a5,a4,100028dc <main+0x954>
    if (m->type == PKT_MOTION)
10003248:	20001737          	lui	a4,0x20001
1000324c:	4789                	li	a5,2
1000324e:	7ec70313          	addi	t1,a4,2028 # 200017ec <state>
10003252:	08f41863          	bne	s0,a5,100032e2 <main+0x135a>
    if (mark == WAVE_MARK && (data & 0xFFFFU) == ((chk << 8) | chk) && active() && org != 0U) {
10003256:	4752                	lw	a4,20(sp)
10003258:	0c500793          	li	a5,197
1000325c:	06f71863          	bne	a4,a5,100032cc <main+0x1344>
    uint32_t mark = data >> 24, org = (data >> 16) & 0xFFU, chk = (org ^ 0x3CU) & 0xFFU;
10003260:	47e2                	lw	a5,24(sp)
    if (mark == WAVE_MARK && (data & 0xFFFFU) == ((chk << 8) | chk) && active() && org != 0U) {
10003262:	10100693          	li	a3,257
10003266:	00415703          	lhu	a4,4(sp)
    uint32_t mark = data >> 24, org = (data >> 16) & 0xFFU, chk = (org ^ 0x3CU) & 0xFFU;
1000326a:	0ff7f413          	zext.b	s0,a5
1000326e:	03c44793          	xori	a5,s0,60
    if (mark == WAVE_MARK && (data & 0xFFFFU) == ((chk << 8) | chk) && active() && org != 0U) {
10003272:	02d787b3          	mul	a5,a5,a3
10003276:	04f71b63          	bne	a4,a5,100032cc <main+0x1344>
static uint8_t active(void) { return (cfg.flags & FL_CHASE) && my_pos() != 0; }
1000327a:	0114c783          	lbu	a5,17(s1)
1000327e:	0207f713          	andi	a4,a5,32
10003282:	c729                	beqz	a4,100032cc <main+0x1344>
static uint8_t my_pos(void) { return cfg.flags & FL_POS; }
10003284:	8bfd                	andi	a5,a5,31
static uint8_t active(void) { return (cfg.flags & FL_CHASE) && my_pos() != 0; }
10003286:	c3b9                	beqz	a5,100032cc <main+0x1344>
    if (mark == WAVE_MARK && (data & 0xFFFFU) == ((chk << 8) | chk) && active() && org != 0U) {
10003288:	c031                	beqz	s0,100032cc <main+0x1344>
        uint32_t steps = org > me ? org - me : me - org;
1000328a:	40f40733          	sub	a4,s0,a5
1000328e:	0087e663          	bltu	a5,s0,1000329a <main+0x1312>
10003292:	40878733          	sub	a4,a5,s0
        if (steps) {
10003296:	02878b63          	beq	a5,s0,100032cc <main+0x1344>
            uint32_t due = NOW() + MS2US(steps * CHASE_STEP_MS);
1000329a:	000497b7          	lui	a5,0x49
1000329e:	3e078793          	addi	a5,a5,992 # 493e0 <__ROM_SIZE+0x93e0>
100032a2:	02f707b3          	mul	a5,a4,a5
100032a6:	00832703          	lw	a4,8(t1)
100032aa:	97ba                	add	a5,a5,a4
            if (!on_pending || (int32_t)(due - on_due) < 0) {
100032ac:	3c934703          	lbu	a4,969(t1)
100032b0:	c719                	beqz	a4,100032be <main+0x1336>
100032b2:	4f032703          	lw	a4,1264(t1)
100032b6:	40e78733          	sub	a4,a5,a4
100032ba:	e2075163          	bgez	a4,100028dc <main+0x954>
                on_due = due;
100032be:	4ef32823          	sw	a5,1264(t1)
                on_pending = 1;
100032c2:	4785                	li	a5,1
100032c4:	3cf304a3          	sb	a5,969(t1)
100032c8:	e14ff06f          	j	100028dc <main+0x954>
    if (lamp_motion_allowed()) lamp_on_by_motion();     /* 순차 꺼짐 / 번호 없음 → 바로 */
100032cc:	df9fc0ef          	jal	100000c4 <lamp_motion_allowed>
100032d0:	e0050663          	beqz	a0,100028dc <main+0x954>
void dev_radar_floor_speed(uint32_t n) { floor_hold = n; }
100032d4:	4742                	lw	a4,16(sp)
100032d6:	47a1                	li	a5,8
100032d8:	c31c                	sw	a5,0(a4)
    go_on();
100032da:	ca6fd0ef          	jal	10000780 <go_on>
}
100032de:	dfeff06f          	j	100028dc <main+0x954>
    else if (m->type == PKT_SYNC && !sync_tx.active)    /* 내가 동기화 중이면 이전 값에 덮이지 않게 무시 */
100032e2:	4715                	li	a4,5
100032e4:	dee41c63          	bne	s0,a4,100028dc <main+0x954>
100032e8:	2cc4c703          	lbu	a4,716(s1)
100032ec:	de071863          	bnez	a4,100028dc <main+0x954>
    cfg.hold_ms     = value_of(k_hold_code, COUNT(k_hold_code), d >> 28, cfg.hold_ms);
100032f0:	4792                	lw	a5,4(sp)
100032f2:	10005737          	lui	a4,0x10005
100032f6:	4c94                	lw	a3,24(s1)
100032f8:	16470413          	addi	s0,a4,356 # 10005164 <x100.1>
100032fc:	01c7d613          	srli	a2,a5,0x1c
10003300:	45a5                	li	a1,9
10003302:	28040513          	addi	a0,s0,640
10003306:	804fd0ef          	jal	1000030a <value_of>
    cfg.on_pct      = (uint8_t)value_of(k_on_code, COUNT(k_on_code), (d >> 24) & 0xFU, cfg.on_pct);
1000330a:	47d2                	lw	a5,20(sp)
1000330c:	0124c683          	lbu	a3,18(s1)
    cfg.hold_ms     = value_of(k_hold_code, COUNT(k_hold_code), d >> 28, cfg.hold_ms);
10003310:	cc88                	sw	a0,24(s1)
    cfg.on_pct      = (uint8_t)value_of(k_on_code, COUNT(k_on_code), (d >> 24) & 0xFU, cfg.on_pct);
10003312:	00f7f613          	andi	a2,a5,15
10003316:	4789                	li	a5,2
10003318:	85be                	mv	a1,a5
1000331a:	2c840513          	addi	a0,s0,712
1000331e:	fedfc0ef          	jal	1000030a <value_of>
    cfg.standby_pct = (uint8_t)value_of(k_stby_code, COUNT(k_stby_code), (d >> 20) & 0xFU, cfg.standby_pct);
10003322:	4792                	lw	a5,4(sp)
10003324:	0134c683          	lbu	a3,19(s1)
    cfg.on_pct      = (uint8_t)value_of(k_on_code, COUNT(k_on_code), (d >> 24) & 0xFU, cfg.on_pct);
10003328:	00a48923          	sb	a0,18(s1)
    cfg.standby_pct = (uint8_t)value_of(k_stby_code, COUNT(k_stby_code), (d >> 20) & 0xFU, cfg.standby_pct);
1000332c:	0147d613          	srli	a2,a5,0x14
10003330:	8a3d                	andi	a2,a2,15
10003332:	4591                	li	a1,4
10003334:	2d840513          	addi	a0,s0,728
10003338:	fd3fc0ef          	jal	1000030a <value_of>
    cfg.sens        = value_of(k_sens_code, COUNT(k_sens_code), (d >> 16) & 0xFU, cfg.sens);
1000333c:	47e2                	lw	a5,24(sp)
1000333e:	48d4                	lw	a3,20(s1)
    cfg.standby_pct = (uint8_t)value_of(k_stby_code, COUNT(k_stby_code), (d >> 20) & 0xFU, cfg.standby_pct);
10003340:	00a489a3          	sb	a0,19(s1)
    cfg.sens        = value_of(k_sens_code, COUNT(k_sens_code), (d >> 16) & 0xFU, cfg.sens);
10003344:	00f7f613          	andi	a2,a5,15
10003348:	459d                	li	a1,7
1000334a:	2f840513          	addi	a0,s0,760
1000334e:	fbdfc0ef          	jal	1000030a <value_of>
    cfg.lux_mv      = (uint16_t)value_of(k_lux_code, COUNT(k_lux_code), (d >> 12) & 0xFU, cfg.lux_mv);
10003352:	4792                	lw	a5,4(sp)
10003354:	0204d683          	lhu	a3,32(s1)
    cfg.sens        = value_of(k_sens_code, COUNT(k_sens_code), (d >> 16) & 0xFU, cfg.sens);
10003358:	c8c8                	sw	a0,20(s1)
    cfg.lux_mv      = (uint16_t)value_of(k_lux_code, COUNT(k_lux_code), (d >> 12) & 0xFU, cfg.lux_mv);
1000335a:	00c7d613          	srli	a2,a5,0xc
1000335e:	8a3d                	andi	a2,a2,15
10003360:	4591                	li	a1,4
10003362:	33040513          	addi	a0,s0,816
10003366:	fa5fc0ef          	jal	1000030a <value_of>
1000336a:	02a49023          	sh	a0,32(s1)
    settings_save();                                /* 바뀐 것이 있을 때 한 번만 */
1000336e:	d73fd0ef          	jal	100010e0 <settings_save>
}
10003372:	d6aff06f          	j	100028dc <main+0x954>
    if (ELAPSED(sync_tx.t0, SYNC_PERIOD_US)) {      /* 새 묶음 : 지금 설정을 새 ID 로 */
10003376:	2d04a783          	lw	a5,720(s1)
1000337a:	4494                	lw	a3,8(s1)
1000337c:	8e9d                	sub	a3,a3,a5
1000337e:	009897b7          	lui	a5,0x989
10003382:	67f78793          	addi	a5,a5,1663 # 98967f <__ROM_SIZE+0x94967f>
10003386:	0cd7fd63          	bgeu	a5,a3,10003460 <main+0x14d8>
        frame_fill(tx_sync, cfg.group, new_id(PKT_SYNC), PKT_SYNC, sync_pack(), 0);
1000338a:	4515                	li	a0,5
1000338c:	c83a                	sw	a4,16(sp)
1000338e:	ee7fc0ef          	jal	10000274 <new_id>
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
10003392:	4c90                	lw	a2,24(s1)
10003394:	10005437          	lui	s0,0x10005
10003398:	16440413          	addi	s0,s0,356 # 10005164 <x100.1>
        frame_fill(tx_sync, cfg.group, new_id(PKT_SYNC), PKT_SYNC, sync_pack(), 0);
1000339c:	c62a                	sw	a0,12(sp)
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
1000339e:	45a5                	li	a1,9
100033a0:	28040513          	addi	a0,s0,640
100033a4:	f4dfc0ef          	jal	100002f0 <code_of>
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
100033a8:	0124c603          	lbu	a2,18(s1)
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
100033ac:	c22a                	sw	a0,4(sp)
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
100033ae:	4589                	li	a1,2
100033b0:	2c840513          	addi	a0,s0,712
100033b4:	f3dfc0ef          	jal	100002f0 <code_of>
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
100033b8:	4792                	lw	a5,4(sp)
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
100033ba:	0134c603          	lbu	a2,19(s1)
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
100033be:	0562                	slli	a0,a0,0x18
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
100033c0:	07f2                	slli	a5,a5,0x1c
100033c2:	8fc9                	or	a5,a5,a0
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
100033c4:	4591                	li	a1,4
100033c6:	2d840513          	addi	a0,s0,728
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
100033ca:	c23e                	sw	a5,4(sp)
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
100033cc:	f25fc0ef          	jal	100002f0 <code_of>
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
100033d0:	4792                	lw	a5,4(sp)
           (code_of(k_sens_code, COUNT(k_sens_code), cfg.sens)        << 16) |
100033d2:	48d0                	lw	a2,20(s1)
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
100033d4:	0552                	slli	a0,a0,0x14
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
100033d6:	8fc9                	or	a5,a5,a0
           (code_of(k_sens_code, COUNT(k_sens_code), cfg.sens)        << 16) |
100033d8:	459d                	li	a1,7
100033da:	2f840513          	addi	a0,s0,760
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
100033de:	c23e                	sw	a5,4(sp)
           (code_of(k_sens_code, COUNT(k_sens_code), cfg.sens)        << 16) |
100033e0:	f11fc0ef          	jal	100002f0 <code_of>
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
100033e4:	4792                	lw	a5,4(sp)
           (code_of(k_lux_code,  COUNT(k_lux_code),  cfg.lux_mv)      << 12);
100033e6:	0204d603          	lhu	a2,32(s1)
           (code_of(k_sens_code, COUNT(k_sens_code), cfg.sens)        << 16) |
100033ea:	01051693          	slli	a3,a0,0x10
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
100033ee:	8edd                	or	a3,a3,a5
           (code_of(k_lux_code,  COUNT(k_lux_code),  cfg.lux_mv)      << 12);
100033f0:	4591                	li	a1,4
100033f2:	33040513          	addi	a0,s0,816
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
100033f6:	c236                	sw	a3,4(sp)
           (code_of(k_lux_code,  COUNT(k_lux_code),  cfg.lux_mv)      << 12);
100033f8:	ef9fc0ef          	jal	100002f0 <code_of>
           (code_of(k_sens_code, COUNT(k_sens_code), cfg.sens)        << 16) |
100033fc:	4692                	lw	a3,4(sp)
    p[15] = group;
100033fe:	4742                	lw	a4,16(sp)
           (code_of(k_lux_code,  COUNT(k_lux_code),  cfg.lux_mv)      << 12);
10003400:	00c51793          	slli	a5,a0,0xc
           (code_of(k_sens_code, COUNT(k_sens_code), cfg.sens)        << 16) |
10003404:	8fd5                	or	a5,a5,a3
    p[16] = id;
10003406:	42b2                	lw	t0,12(sp)
    p[15] = group;
10003408:	50e483a3          	sb	a4,1287(s1)
    p[17] = type;
1000340c:	4715                	li	a4,5
1000340e:	50e484a3          	sb	a4,1289(s1)
    p[18] = (uint8_t)(data >> 24);
10003412:	0187d713          	srli	a4,a5,0x18
10003416:	50e48523          	sb	a4,1290(s1)
        frame_send(tx_sync);
1000341a:	4f848513          	addi	a0,s1,1272
    p[19] = (uint8_t)(data >> 16);
1000341e:	0107d713          	srli	a4,a5,0x10
    p[20] = (uint8_t)(data >> 8);
10003422:	83a1                	srli	a5,a5,0x8
    p[19] = (uint8_t)(data >> 16);
10003424:	50e485a3          	sb	a4,1291(s1)
    p[20] = (uint8_t)(data >> 8);
10003428:	50f48623          	sb	a5,1292(s1)
    p[16] = id;
1000342c:	50548423          	sb	t0,1288(s1)
    p[21] = (uint8_t)data;
10003430:	500486a3          	sb	zero,1293(s1)
    p[22] = press;
10003434:	50048723          	sb	zero,1294(s1)
        frame_send(tx_sync);
10003438:	866fe0ef          	jal	1000149e <frame_send>
        sync_tx.t0 = NOW();
1000343c:	449c                	lw	a5,8(s1)
        if (++sync_tx.count >= SYNC_COUNT) {
1000343e:	200016b7          	lui	a3,0x20001
10003442:	03b00713          	li	a4,59
        sync_tx.t0 = NOW();
10003446:	2cf4a823          	sw	a5,720(s1)
        if (++sync_tx.count >= SYNC_COUNT) {
1000344a:	2cd4c783          	lbu	a5,717(s1)
1000344e:	7ec68313          	addi	t1,a3,2028 # 200017ec <state>
10003452:	0785                	addi	a5,a5,1
10003454:	0ff7f793          	zext.b	a5,a5
10003458:	04f76163          	bltu	a4,a5,1000349a <main+0x1512>
1000345c:	2cf486a3          	sb	a5,717(s1)
    if (sync_tx.count % 10U && ELAPSED(sync_tx.fast_t0, SYNC_FAST_US)) {    /* 묶음 안 반복 */
10003460:	2cd34783          	lbu	a5,717(t1)
10003464:	4729                	li	a4,10
10003466:	02e7f733          	remu	a4,a5,a4
1000346a:	cc070763          	beqz	a4,10002938 <main+0x9b0>
1000346e:	00832603          	lw	a2,8(t1)
10003472:	2d432683          	lw	a3,724(t1)
10003476:	6715                	lui	a4,0x5
10003478:	e1f70713          	addi	a4,a4,-481 # 4e1f <__RAM_SIZE+0xe1f>
1000347c:	40d606b3          	sub	a3,a2,a3
10003480:	cad77c63          	bgeu	a4,a3,10002938 <main+0x9b0>
        sync_tx.count++;
10003484:	0785                	addi	a5,a5,1
        frame_send(tx_sync);
10003486:	4f830513          	addi	a0,t1,1272
        sync_tx.count++;
1000348a:	2cf306a3          	sb	a5,717(t1)
        sync_tx.fast_t0 = NOW();
1000348e:	2cc32a23          	sw	a2,724(t1)
        frame_send(tx_sync);
10003492:	80cfe0ef          	jal	1000149e <frame_send>
10003496:	ca2ff06f          	j	10002938 <main+0x9b0>
            sync_tx.active = 0;
1000349a:	2c049623          	sh	zero,716(s1)
1000349e:	b7c9                	j	10003460 <main+0x14d8>
    } else if (ELAPSED(rf_alive_t, MS2US(RF_WD_QUIET_MS))) {
100034a0:	3d432703          	lw	a4,980(t1)
100034a4:	8f99                	sub	a5,a5,a4
100034a6:	00989737          	lui	a4,0x989
100034aa:	67f70713          	addi	a4,a4,1663 # 98967f <__ROM_SIZE+0x94967f>
100034ae:	d4f77063          	bgeu	a4,a5,100029ee <main+0xa66>
        wd_quiet_n++;
100034b2:	53832783          	lw	a5,1336(t1)
100034b6:	0785                	addi	a5,a5,1
100034b8:	52f32c23          	sw	a5,1336(t1)
100034bc:	d26ff06f          	j	100029e2 <main+0xa5a>
    while (hist_cnt && ELAPSED(hist[hist_head].t, HISTORY_TTL_US)) hist_pop();
100034c0:	cfffc0ef          	jal	100001be <hist_pop>
100034c4:	d62ff06f          	j	10002a26 <main+0xa9e>
uint8_t lamp_motion_recent(uint32_t within_ms) { return det_flag && !ELAPSED(det_t, MS2US(within_ms)); }
100034c8:	43434703          	lbu	a4,1076(t1)
100034cc:	c721                	beqz	a4,10003514 <main+0x158c>
100034ce:	43832783          	lw	a5,1080(t1)
100034d2:	000f46b7          	lui	a3,0xf4
100034d6:	23f68693          	addi	a3,a3,575 # f423f <__ROM_SIZE+0xb423f>
100034da:	40f407b3          	sub	a5,s0,a5
100034de:	4701                	li	a4,0
100034e0:	02f6ea63          	bltu	a3,a5,10003514 <main+0x158c>
static uint8_t my_pos(void) { return cfg.flags & FL_POS; }
100034e4:	01134783          	lbu	a5,17(t1)
        det = lamp_motion_recent(1000);
        if (det && !prev_det && my_pos() == 0 && !lamp_seq_running()) claim(next_pos);
100034e8:	3c834703          	lbu	a4,968(t1)
static uint8_t my_pos(void) { return cfg.flags & FL_POS; }
100034ec:	8bfd                	andi	a5,a5,31
        if (det && !prev_det && my_pos() == 0 && !lamp_seq_running()) claim(next_pos);
100034ee:	8fd9                	or	a5,a5,a4
100034f0:	e38d                	bnez	a5,10003512 <main+0x158a>
100034f2:	02c32783          	lw	a5,44(t1)
100034f6:	ef91                	bnez	a5,10003512 <main+0x158a>
100034f8:	200007b7          	lui	a5,0x20000
100034fc:	0c47c503          	lbu	a0,196(a5) # 200000c4 <next_pos>
    if (pos > FL_POS) return;                   /* 최대 31 대 */
10003500:	47fd                	li	a5,31
10003502:	00a7e863          	bltu	a5,a0,10003512 <main+0x158a>
10003506:	8bcfe0ef          	jal	100015c2 <claim.part.0>
1000350a:	200017b7          	lui	a5,0x20001
1000350e:	7ec78313          	addi	t1,a5,2028 # 200017ec <state>
10003512:	4705                	li	a4,1
        prev_det = det;
10003514:	3ce30423          	sb	a4,968(t1)
10003518:	d8eff06f          	j	10002aa6 <main+0xb1e>
    case LAMP_SEQ:
        if (seq_kind != SEQ_NONE) seq_task();
1000351c:	02c32683          	lw	a3,44(t1)
10003520:	da068e63          	beqz	a3,10002adc <main+0xb54>
    if (seq_kind == SEQ_BOOT) { *len = sizeof(k_boot) / sizeof(k_boot[0]); return k_boot; }
10003524:	100057b7          	lui	a5,0x10005
10003528:	4605                	li	a2,1
1000352a:	16478793          	addi	a5,a5,356 # 10005164 <x100.1>
1000352e:	04c69f63          	bne	a3,a2,1000358c <main+0x1604>
10003532:	86ba                	mv	a3,a4
10003534:	21878793          	addi	a5,a5,536
    if (!ELAPSED(seq_t, MS2US(tab[seq_step].ms))) return;
10003538:	39c32603          	lw	a2,924(t1)
1000353c:	3a034703          	lbu	a4,928(t1)
10003540:	00832503          	lw	a0,8(t1)
10003544:	4599                	li	a1,6
10003546:	3e800393          	li	t2,1000
1000354a:	8d11                	sub	a0,a0,a2
1000354c:	02b70633          	mul	a2,a4,a1
10003550:	963e                	add	a2,a2,a5
10003552:	00265603          	lhu	a2,2(a2)
10003556:	02760633          	mul	a2,a2,t2
1000355a:	d8c56163          	bltu	a0,a2,10002adc <main+0xb54>
    if (++seq_step >= len) {
1000355e:	0705                	addi	a4,a4,1
10003560:	0ff77713          	zext.b	a4,a4
10003564:	3ae30023          	sb	a4,928(t1)
10003568:	02d76c63          	bltu	a4,a3,100035a0 <main+0x1618>
        boot_done = 1;
1000356c:	4785                	li	a5,1
1000356e:	00f30623          	sb	a5,12(t1)
    if (cfg.mode == MODE_MANUAL)   go_manual();
10003572:	01034783          	lbu	a5,16(t1)
        seq_kind = SEQ_NONE;
10003576:	02032623          	sw	zero,44(t1)
    if (cfg.mode == MODE_MANUAL)   go_manual();
1000357a:	ef89                	bnez	a5,10003594 <main+0x160c>
1000357c:	9e0fd0ef          	jal	1000075c <go_manual>
            go_standby_after_motion();
        break;
    case LAMP_STANDBY:
        if (cfg.standby_ms != STANDBY_FOREVER && ELAPSED(state_t0, MS2US(cfg.standby_ms))) {
            dev_radar_floor_speed(32);
            go_off();
10003580:	200017b7          	lui	a5,0x20001
10003584:	7ec78313          	addi	t1,a5,2028 # 200017ec <state>
10003588:	d54ff06f          	j	10002adc <main+0xb54>
    *len = sizeof(k_ack) / sizeof(k_ack[0]);
1000358c:	4695                	li	a3,5
    return k_ack;
1000358e:	23078793          	addi	a5,a5,560
10003592:	b75d                	j	10003538 <main+0x15b0>
    else if (cfg.mode == MODE_OFF) go_off();
10003594:	4709                	li	a4,2
10003596:	02e79c63          	bne	a5,a4,100035ce <main+0x1646>
            go_off();
1000359a:	a0afd0ef          	jal	100007a4 <go_off>
1000359e:	b7cd                	j	10003580 <main+0x15f8>
    seq_apply(&tab[seq_step]);
100035a0:	02b70733          	mul	a4,a4,a1
100035a4:	97ba                	add	a5,a5,a4
100035a6:	0047c583          	lbu	a1,4(a5)
100035aa:	0007d503          	lhu	a0,0(a5)
100035ae:	f88fd0ef          	jal	10000d36 <seq_apply.isra.0>
100035b2:	b7f9                	j	10003580 <main+0x15f8>
        if (ELAPSED(state_t0, MS2US(cfg.hold_ms)))
100035b4:	00432783          	lw	a5,4(t1)
100035b8:	00832703          	lw	a4,8(t1)
100035bc:	3e800693          	li	a3,1000
100035c0:	8f1d                	sub	a4,a4,a5
100035c2:	01832783          	lw	a5,24(t1)
100035c6:	02d787b3          	mul	a5,a5,a3
100035ca:	d0f76963          	bltu	a4,a5,10002adc <main+0xb54>
    else                           go_standby_after_motion();
100035ce:	9fcfd0ef          	jal	100007ca <go_standby_after_motion>
100035d2:	b77d                	j	10003580 <main+0x15f8>
        if (cfg.standby_ms != STANDBY_FOREVER && ELAPSED(state_t0, MS2US(cfg.standby_ms))) {
100035d4:	01c32783          	lw	a5,28(t1)
100035d8:	577d                	li	a4,-1
100035da:	d0e78163          	beq	a5,a4,10002adc <main+0xb54>
100035de:	00432683          	lw	a3,4(t1)
100035e2:	00832703          	lw	a4,8(t1)
100035e6:	8f15                	sub	a4,a4,a3
100035e8:	3e800693          	li	a3,1000
100035ec:	02d787b3          	mul	a5,a5,a3
100035f0:	cef76663          	bltu	a4,a5,10002adc <main+0xb54>
100035f4:	200007b7          	lui	a5,0x20000
100035f8:	02000713          	li	a4,32
100035fc:	0ce7a023          	sw	a4,192(a5) # 200000c0 <floor_hold>
10003600:	bf69                	j	1000359a <main+0x1612>
        cur_duty = (cur_duty - tgt_duty > FADE_DOWN_STEP) ? cur_duty - FADE_DOWN_STEP : tgt_duty;
10003602:	40c78733          	sub	a4,a5,a2
10003606:	02a00693          	li	a3,42
1000360a:	8432                	mv	s0,a2
1000360c:	d0e6f763          	bgeu	a3,a4,10002b1a <main+0xb92>
10003610:	fd678413          	addi	s0,a5,-42
10003614:	d06ff06f          	j	10002b1a <main+0xb92>
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | gpio_bits) : (GPIO_INOUT->GPIO_O & ~gpio_bits);
10003618:	5b1c                	lw	a5,48(a4)
1000361a:	f7f7f793          	andi	a5,a5,-129
1000361e:	db0ff06f          	j	10002bce <main+0xc46>
    if (!running && ELAPSED(pause_t, PAUSE_US)) {
10003622:	47434783          	lbu	a5,1140(t1)
10003626:	dc079163          	bnez	a5,10002be8 <main+0xc60>
1000362a:	54432783          	lw	a5,1348(t1)
1000362e:	00832703          	lw	a4,8(t1)
10003632:	8f1d                	sub	a4,a4,a5
10003634:	000317b7          	lui	a5,0x31
10003638:	d3f78793          	addi	a5,a5,-705 # 30d3f <hal_clock.c.004ce809+0x17ca1>
1000363c:	dae7f663          	bgeu	a5,a4,10002be8 <main+0xc60>
        running = 1;
10003640:	4785                	li	a5,1
10003642:	46f30a23          	sb	a5,1140(t1)
10003646:	410087b7          	lui	a5,0x41008
1000364a:	4fd8                	lw	a4,28(a5)
1000364c:	00176713          	ori	a4,a4,1
10003650:	cfd8                	sw	a4,28(a5)
}
10003652:	d96ff06f          	j	10002be8 <main+0xc60>
        if (noise_floor > NF_FIRST_LIMIT) noise_floor = NF_FIRST_CLAMP;
10003656:	6409                	lui	s0,0x2
10003658:	71040413          	addi	s0,s0,1808 # 2710 <__STACK_SIZE+0x2410>
1000365c:	e68ff06f          	j	10002cc4 <main+0xd3c>
    stab_cnt++;
10003660:	58030613          	addi	a2,t1,1408
    stab_sum += energy;
10003664:	5668                	lw	a0,108(a2)
    stab_cnt++;
10003666:	0585                	addi	a1,a1,1
10003668:	d22c                	sw	a1,96(a2)
    stab_sum += energy;
1000366a:	9516                	add	a0,a0,t0
    stab_ref = stab_sum / stab_cnt;
1000366c:	02b557b3          	divu	a5,a0,a1
    stab_sum += energy;
10003670:	d668                	sw	a0,108(a2)
    if (stab_tol < 1000) stab_tol = 1000;
10003672:	3e800513          	li	a0,1000
    stab_ref = stab_sum / stab_cnt;
10003676:	d63c                	sw	a5,104(a2)
    stab_tol = stab_ref >> 3;
10003678:	0037d613          	srli	a2,a5,0x3
    if (stab_tol < 1000) stab_tol = 1000;
1000367c:	00a67363          	bgeu	a2,a0,10003682 <main+0x16fa>
10003680:	862a                	mv	a2,a0
    if (stab_tol > 4000) stab_tol = 4000;
10003682:	6505                	lui	a0,0x1
10003684:	fa050513          	addi	a0,a0,-96 # fa0 <__STACK_SIZE+0xca0>
10003688:	00c57363          	bgeu	a0,a2,1000368e <main+0x1706>
1000368c:	862a                	mv	a2,a0
    stab_tol = stab_ref >> 3;
1000368e:	5ec32223          	sw	a2,1508(t1)
    if (stab_ref < noise_floor) {                   /* 더 조용해짐 → 내림 */
10003692:	0487f863          	bgeu	a5,s0,100036e2 <main+0x175a>
        uint32_t need = (noise_floor - stab_ref > 80000U) ? 5U : 6U;
10003696:	6551                	lui	a0,0x14
10003698:	40f40633          	sub	a2,s0,a5
1000369c:	88050513          	addi	a0,a0,-1920 # 13880 <driver_timer.c.dcd8aa74+0x13c7>
100036a0:	00c53633          	sltu	a2,a0,a2
100036a4:	00163613          	seqz	a2,a2
100036a8:	0615                	addi	a2,a2,5
        if (stab_cnt >= need) {
100036aa:	e4c5ef63          	bltu	a1,a2,10002d08 <main+0xd80>
            if (floor_hold > 16) {
100036ae:	4308                	lw	a0,0(a4)
100036b0:	45c1                	li	a1,16
100036b2:	00a5f763          	bgeu	a1,a0,100036c0 <main+0x1738>
                if (need == 5)                          noise_floor = stab_ref;
100036b6:	4595                	li	a1,5
100036b8:	00b61b63          	bne	a2,a1,100036ce <main+0x1746>
100036bc:	d37c                	sw	a5,100(a4)
100036be:	843e                	mv	s0,a5
    stab_cnt = 0;
100036c0:	4792                	lw	a5,4(sp)
100036c2:	5e07a023          	sw	zero,1504(a5) # 410085e0 <__StackTop+0x210045e0>
    stab_sum = 0;
100036c6:	5e07a623          	sw	zero,1516(a5)
}
100036ca:	e3eff06f          	j	10002d08 <main+0xd80>
                else if (stab_ref + 4000 < noise_floor) noise_floor = (noise_floor + stab_ref) >> 1;
100036ce:	6605                	lui	a2,0x1
100036d0:	fa060613          	addi	a2,a2,-96 # fa0 <__STACK_SIZE+0xca0>
100036d4:	963e                	add	a2,a2,a5
100036d6:	fe8675e3          	bgeu	a2,s0,100036c0 <main+0x1738>
100036da:	943e                	add	s0,s0,a5
100036dc:	8005                	srli	s0,s0,0x1
        if (stab_ref - noise_floor < 1500000U) noise_floor = (noise_floor + stab_ref) >> 1;
100036de:	d360                	sw	s0,100(a4)
100036e0:	b7c5                	j	100036c0 <main+0x1738>
    } else if (stab_cnt >= floor_hold) {            /* 더 시끄러움 → 올림 */
100036e2:	4310                	lw	a2,0(a4)
100036e4:	e2c5e263          	bltu	a1,a2,10002d08 <main+0xd80>
        if (stab_ref - noise_floor < 1500000U) noise_floor = (noise_floor + stab_ref) >> 1;
100036e8:	0016e637          	lui	a2,0x16e
100036ec:	408785b3          	sub	a1,a5,s0
100036f0:	35f60613          	addi	a2,a2,863 # 16e35f <__ROM_SIZE+0x12e35f>
100036f4:	fcb666e3          	bltu	a2,a1,100036c0 <main+0x1738>
100036f8:	97a2                	add	a5,a5,s0
100036fa:	0017d413          	srli	s0,a5,0x1
100036fe:	b7c5                	j	100036de <main+0x1756>
    if (!settling && win_thr && window_acc > win_thr) filt_mark();
10003700:	00039c63          	bnez	t2,10003718 <main+0x1790>
10003704:	5f032783          	lw	a5,1520(t1)
10003708:	e4078e63          	beqz	a5,10002d64 <main+0xddc>
1000370c:	e4d7fc63          	bgeu	a5,a3,10002d64 <main+0xddc>
10003710:	e48ff06f          	j	10002d58 <main+0xdd0>
    if (settling && ELAPSED(settle_t, MS2US(DETECT_BOOT_SETTLE_MS))) settling = 0;
10003714:	e4038863          	beqz	t2,10002d64 <main+0xddc>
10003718:	46030aa3          	sb	zero,1141(t1)
1000371c:	e48ff06f          	j	10002d64 <main+0xddc>
        sens_applied = cfg.sens;
10003720:	01432783          	lw	a5,20(t1)
        retry_pending = 0;
10003724:	5e030e23          	sb	zero,1532(t1)
        sens_applied = cfg.sens;
10003728:	46f32c23          	sw	a5,1144(t1)
1000372c:	ed0ff06f          	j	10002dfc <main+0xe74>
    } else if (raw != at10_active && ELAPSED(raw_t, MS2US(AT10_DEB_MS))) {
10003730:	61034703          	lbu	a4,1552(t1)
10003734:	f0f70963          	beq	a4,a5,10002e46 <main+0xebe>
10003738:	60832683          	lw	a3,1544(t1)
1000373c:	6711                	lui	a4,0x4
1000373e:	a9770713          	addi	a4,a4,-1385 # 3a97 <__STACK_SIZE+0x3797>
10003742:	40d406b3          	sub	a3,s0,a3
10003746:	f0d77063          	bgeu	a4,a3,10002e46 <main+0xebe>
        at10_active = raw;
1000374a:	60f30823          	sb	a5,1552(t1)
1000374e:	ef8ff06f          	j	10002e46 <main+0xebe>
    } else if (hi_valid && ELAPSED(last_hi, FILT_KEEP_US)) {
10003752:	61134783          	lbu	a5,1553(t1)
10003756:	f0078563          	beqz	a5,10002e60 <main+0xed8>
1000375a:	61432703          	lw	a4,1556(t1)
1000375e:	000f47b7          	lui	a5,0xf4
10003762:	23f78793          	addi	a5,a5,575 # f423f <__ROM_SIZE+0xb423f>
10003766:	40e40733          	sub	a4,s0,a4
1000376a:	eee7fb63          	bgeu	a5,a4,10002e60 <main+0xed8>
        hi_valid = 0;
1000376e:	600308a3          	sb	zero,1553(t1)
10003772:	eeeff06f          	j	10002e60 <main+0xed8>
    if (v_state == V_IDLE) {
10003776:	61934783          	lbu	a5,1561(t1)
1000377a:	4705                	li	a4,1
1000377c:	e7a9                	bnez	a5,100037c6 <main+0x183e>
        v_state = V_CHECKING;
1000377e:	60e30ca3          	sb	a4,1561(t1)
        v_t0 = NOW();
10003782:	60832e23          	sw	s0,1564(t1)
10003786:	87ba                	mv	a5,a4
        if (filt_hit && !ELAPSED(filt_hit_t, MS2US(VERIFY_WIN_MS))) {
10003788:	2d834703          	lbu	a4,728(t1)
1000378c:	cb29                	beqz	a4,100037de <main+0x1856>
1000378e:	2dc32683          	lw	a3,732(t1)
10003792:	00049737          	lui	a4,0x49
10003796:	3df70713          	addi	a4,a4,991 # 493df <__ROM_SIZE+0x93df>
1000379a:	40d406b3          	sub	a3,s0,a3
1000379e:	04d76063          	bltu	a4,a3,100037de <main+0x1856>
            v_state = V_OK;
100037a2:	4789                	li	a5,2
100037a4:	60f30ca3          	sb	a5,1561(t1)
#endif

    if (source_is(SRC_VERIFY)) verify_task(&v_ok);

    if ((((source_is(SRC_AT10) || source_is(SRC_OR)) && at10_active) || v_ok) &&
        ELAPSED(last_post, MS2US(AT10_REPOST_MS))) {
100037a8:	62432703          	lw	a4,1572(t1)
    if ((((source_is(SRC_AT10) || source_is(SRC_OR)) && at10_active) || v_ok) &&
100037ac:	67fd                	lui	a5,0x1f
100037ae:	3ff78793          	addi	a5,a5,1023 # 1f3ff <hal_clock.c.004ce809+0x6361>
        ELAPSED(last_post, MS2US(AT10_REPOST_MS))) {
100037b2:	40e40733          	sub	a4,s0,a4
    if ((((source_is(SRC_AT10) || source_is(SRC_OR)) && at10_active) || v_ok) &&
100037b6:	f6e7f263          	bgeu	a5,a4,10002f1a <main+0xf92>
        last_post = NOW();
100037ba:	62832223          	sw	s0,1572(t1)
        motion();
100037be:	ae2fe0ef          	jal	10001aa0 <motion>
100037c2:	f58ff06f          	j	10002f1a <main+0xf92>
    if (v_state == V_CHECKING || v_state == V_REJECTED) {
100037c6:	0fd7f693          	andi	a3,a5,253
100037ca:	fae68fe3          	beq	a3,a4,10003788 <main+0x1800>
    *ok = (v_state == V_OK) || v_bypass;
100037ce:	4709                	li	a4,2
100037d0:	fce78ce3          	beq	a5,a4,100037a8 <main+0x1820>
100037d4:	62134783          	lbu	a5,1569(t1)
100037d8:	f4078163          	beqz	a5,10002f1a <main+0xf92>
100037dc:	b7f1                	j	100037a8 <main+0x1820>
        } else if (v_state == V_CHECKING && ELAPSED(v_t0, MS2US(VERIFY_WIN_MS))) {
100037de:	4705                	li	a4,1
100037e0:	fee79ae3          	bne	a5,a4,100037d4 <main+0x184c>
100037e4:	4792                	lw	a5,4(sp)
100037e6:	61c7a703          	lw	a4,1564(a5)
100037ea:	000497b7          	lui	a5,0x49
100037ee:	3df78793          	addi	a5,a5,991 # 493df <__ROM_SIZE+0x93df>
100037f2:	40e40733          	sub	a4,s0,a4
100037f6:	fce7ffe3          	bgeu	a5,a4,100037d4 <main+0x184c>
            v_state = V_REJECTED;
100037fa:	4712                	lw	a4,4(sp)
100037fc:	478d                	li	a5,3
100037fe:	60f70ca3          	sb	a5,1561(a4)
            if (v_rejects < 255) v_rejects++;
10003802:	62074783          	lbu	a5,1568(a4)
10003806:	0ff00713          	li	a4,255
1000380a:	00e78b63          	beq	a5,a4,10003820 <main+0x1898>
1000380e:	4712                	lw	a4,4(sp)
10003810:	0785                	addi	a5,a5,1
10003812:	0ff7f793          	zext.b	a5,a5
10003816:	62f70023          	sb	a5,1568(a4)
            if (VERIFY_AUTO_BYPASS && !filt_ever && v_rejects >= 3 && !v_bypass) {
1000381a:	4709                	li	a4,2
1000381c:	faf77ce3          	bgeu	a4,a5,100037d4 <main+0x184c>
10003820:	4792                	lw	a5,4(sp)
10003822:	4712                	lw	a4,4(sp)
10003824:	6217c783          	lbu	a5,1569(a5)
10003828:	2e074703          	lbu	a4,736(a4)
1000382c:	8fd9                	or	a5,a5,a4
1000382e:	f3dd                	bnez	a5,100037d4 <main+0x184c>
                v_bypass = 1;
10003830:	4712                	lw	a4,4(sp)
                log_printf("FILT silent -> AT10 only\n");
10003832:	10006537          	lui	a0,0x10006
                v_bypass = 1;
10003836:	4785                	li	a5,1
                log_printf("FILT silent -> AT10 only\n");
10003838:	8b850513          	addi	a0,a0,-1864 # 100058b8 <k_bq2+0x3c8>
                v_bypass = 1;
1000383c:	62f700a3          	sb	a5,1569(a4)
                log_printf("FILT silent -> AT10 only\n");
10003840:	df9fd0ef          	jal	10001638 <log_printf>
10003844:	200017b7          	lui	a5,0x20001
10003848:	7ec78313          	addi	t1,a5,2028 # 200017ec <state>
1000384c:	bfb1                	j	100037a8 <main+0x1820>

1000384e <Default_Handler>:
1000384e:	400007b7          	lui	a5,0x40000
10003852:	0f800713          	li	a4,248
10003856:	10e7a023          	sw	a4,256(a5) # 40000100 <__StackTop+0x1fffc100>
1000385a:	a001                	j	1000385a <Default_Handler+0xc>

1000385c <clic_init>:
1000385c:	e0800737          	lui	a4,0xe0800
10003860:	435c                	lw	a5,4(a4)
10003862:	83d1                	srli	a5,a5,0x14
10003864:	8bf9                	andi	a5,a5,30
10003866:	00f70023          	sb	a5,0(a4) # e0800000 <__StackTop+0xc07fc000>
1000386a:	4701                	li	a4,0
1000386c:	e0800537          	lui	a0,0xe0800
10003870:	6585                	lui	a1,0x1
10003872:	4685                	li	a3,1
10003874:	03000613          	li	a2,48
10003878:	00271793          	slli	a5,a4,0x2
1000387c:	97aa                	add	a5,a5,a0
1000387e:	97ae                	add	a5,a5,a1
10003880:	00d78023          	sb	a3,0(a5)
10003884:	000780a3          	sb	zero,1(a5)
10003888:	00d78123          	sb	a3,2(a5)
1000388c:	0705                	addi	a4,a4,1
1000388e:	fec715e3          	bne	a4,a2,10003878 <clic_init+0x1c>
10003892:	8082                	ret

10003894 <t1100_rom_init>:
10003894:	8082                	ret

10003896 <ram_init>:
10003896:	1171                	addi	sp,sp,-4
10003898:	c006                	sw	ra,0(sp)
1000389a:	10006737          	lui	a4,0x10006
1000389e:	8f070713          	addi	a4,a4,-1808 # 100058f0 <__exidx_end>
100038a2:	100067b7          	lui	a5,0x10006
100038a6:	8fc78793          	addi	a5,a5,-1796 # 100058fc <__copy_table_end__>
100038aa:	86ba                	mv	a3,a4
100038ac:	853e                	mv	a0,a5
100038ae:	04f76563          	bltu	a4,a5,100038f8 <ram_init+0x62>
100038b2:	10006737          	lui	a4,0x10006
100038b6:	8fc70713          	addi	a4,a4,-1796 # 100058fc <__copy_table_end__>
100038ba:	100067b7          	lui	a5,0x10006
100038be:	90478793          	addi	a5,a5,-1788 # 10005904 <__etext>
100038c2:	06f77063          	bgeu	a4,a5,10003922 <ram_init+0x8c>
100038c6:	86ba                	mv	a3,a4
100038c8:	100065b7          	lui	a1,0x10006
100038cc:	90358593          	addi	a1,a1,-1789 # 10005903 <__copy_table_end__+0x7>
100038d0:	8d99                	sub	a1,a1,a4
100038d2:	99e1                	andi	a1,a1,-8
100038d4:	05a1                	addi	a1,a1,8
100038d6:	95ba                	add	a1,a1,a4
100038d8:	a089                	j	1000391a <ram_init+0x84>
100038da:	00279613          	slli	a2,a5,0x2
100038de:	4298                	lw	a4,0(a3)
100038e0:	9732                	add	a4,a4,a2
100038e2:	430c                	lw	a1,0(a4)
100038e4:	42d8                	lw	a4,4(a3)
100038e6:	9732                	add	a4,a4,a2
100038e8:	c30c                	sw	a1,0(a4)
100038ea:	0785                	addi	a5,a5,1
100038ec:	4698                	lw	a4,8(a3)
100038ee:	fee7e6e3          	bltu	a5,a4,100038da <ram_init+0x44>
100038f2:	06b1                	addi	a3,a3,12
100038f4:	faa6ffe3          	bgeu	a3,a0,100038b2 <ram_init+0x1c>
100038f8:	4698                	lw	a4,8(a3)
100038fa:	4781                	li	a5,0
100038fc:	ff79                	bnez	a4,100038da <ram_init+0x44>
100038fe:	bfd5                	j	100038f2 <ram_init+0x5c>
10003900:	4298                	lw	a4,0(a3)
10003902:	00279613          	slli	a2,a5,0x2
10003906:	9732                	add	a4,a4,a2
10003908:	00072023          	sw	zero,0(a4)
1000390c:	0785                	addi	a5,a5,1
1000390e:	42d8                	lw	a4,4(a3)
10003910:	fee7e8e3          	bltu	a5,a4,10003900 <ram_init+0x6a>
10003914:	06a1                	addi	a3,a3,8
10003916:	00b68663          	beq	a3,a1,10003922 <ram_init+0x8c>
1000391a:	42d8                	lw	a4,4(a3)
1000391c:	4781                	li	a5,0
1000391e:	f36d                	bnez	a4,10003900 <ram_init+0x6a>
10003920:	bfd5                	j	10003914 <ram_init+0x7e>
10003922:	3f8d                	jal	10003894 <t1100_rom_init>
10003924:	4082                	lw	ra,0(sp)
10003926:	0111                	addi	sp,sp,4
10003928:	8082                	ret

1000392a <sys_entry>:
1000392a:	400007b7          	lui	a5,0x40000
1000392e:	4398                	lw	a4,0(a5)
10003930:	6785                	lui	a5,0x1
10003932:	10178793          	addi	a5,a5,257 # 1101 <__STACK_SIZE+0xe01>
10003936:	00f70363          	beq	a4,a5,1000393c <sys_entry+0x12>
1000393a:	8082                	ret
1000393c:	1141                	addi	sp,sp,-16
1000393e:	c606                	sw	ra,12(sp)
10003940:	c422                	sw	s0,8(sp)
10003942:	c226                	sw	s1,4(sp)
10003944:	3f89                	jal	10003896 <ram_init>
10003946:	3f19                	jal	1000385c <clic_init>
10003948:	40080437          	lui	s0,0x40080
1000394c:	4785                	li	a5,1
1000394e:	c83c                	sw	a5,80(s0)
10003950:	42000737          	lui	a4,0x42000
10003954:	6785                	lui	a5,0x1
10003956:	70178793          	addi	a5,a5,1793 # 1701 <__STACK_SIZE+0x1401>
1000395a:	10f72023          	sw	a5,256(a4) # 42000100 <__StackTop+0x21ffc100>
1000395e:	2059                	jal	100039e4 <otp_load_cfg>
10003960:	2195                	jal	10003dc4 <otp_apply_cfg>
10003962:	52d000ef          	jal	1000468e <PMU_OnChip_Init>
10003966:	400004b7          	lui	s1,0x40000
1000396a:	50dc                	lw	a5,36(s1)
1000396c:	001007b7          	lui	a5,0x100
10003970:	40078793          	addi	a5,a5,1024 # 100400 <__ROM_SIZE+0xc0400>
10003974:	d0dc                	sw	a5,36(s1)
10003976:	42002737          	lui	a4,0x42002
1000397a:	431c                	lw	a5,0(a4)
1000397c:	9bf5                	andi	a5,a5,-3
1000397e:	c31c                	sw	a5,0(a4)
10003980:	11042783          	lw	a5,272(s0) # 40080110 <__StackTop+0x2007c110>
10003984:	6721                	lui	a4,0x8
10003986:	80070713          	addi	a4,a4,-2048 # 7800 <group.c.04573ab5+0x8ca>
1000398a:	8fd9                	or	a5,a5,a4
1000398c:	10f42823          	sw	a5,272(s0)
10003990:	00fcd537          	lui	a0,0xfcd
10003994:	bff50513          	addi	a0,a0,-1025 # fccbff <__ROM_SIZE+0xf8cbff>
10003998:	0fffd097          	auipc	ra,0xfffd
1000399c:	1aa080e7          	jalr	426(ra) # 20000b42 <poweron_unused_gpio_mask_parse_and_set>
100039a0:	12044783          	lbu	a5,288(s0)
100039a4:	0047e793          	ori	a5,a5,4
100039a8:	12f40023          	sb	a5,288(s0)
100039ac:	40000793          	li	a5,1024
100039b0:	c49c                	sw	a5,8(s1)
100039b2:	c002                	sw	zero,0(sp)
100039b4:	4702                	lw	a4,0(sp)
100039b6:	47a5                	li	a5,9
100039b8:	00e7c963          	blt	a5,a4,100039ca <sys_entry+0xa0>
100039bc:	873e                	mv	a4,a5
100039be:	4782                	lw	a5,0(sp)
100039c0:	0785                	addi	a5,a5,1
100039c2:	c03e                	sw	a5,0(sp)
100039c4:	4782                	lw	a5,0(sp)
100039c6:	fef75ce3          	bge	a4,a5,100039be <sys_entry+0x94>
100039ca:	400007b7          	lui	a5,0x40000
100039ce:	0007a423          	sw	zero,8(a5) # 40000008 <__StackTop+0x1fffc008>
100039d2:	300467f3          	csrrsi	a5,mstatus,8
100039d6:	db2fe0ef          	jal	10001f88 <main>
100039da:	40b2                	lw	ra,12(sp)
100039dc:	4422                	lw	s0,8(sp)
100039de:	4492                	lw	s1,4(sp)
100039e0:	0141                	addi	sp,sp,16
100039e2:	8082                	ret

100039e4 <otp_load_cfg>:
100039e4:	1f8046b7          	lui	a3,0x1f804
100039e8:	f3068713          	addi	a4,a3,-208 # 1f803f30 <__etext+0xf7fe62c>
100039ec:	200027b7          	lui	a5,0x20002
100039f0:	e1878793          	addi	a5,a5,-488 # 20001e18 <g_otp_cfg>
100039f4:	f7868693          	addi	a3,a3,-136
100039f8:	00072383          	lw	t2,0(a4)
100039fc:	00472283          	lw	t0,4(a4)
10003a00:	00872303          	lw	t1,8(a4)
10003a04:	4748                	lw	a0,12(a4)
10003a06:	4b0c                	lw	a1,16(a4)
10003a08:	4b50                	lw	a2,20(a4)
10003a0a:	0077a023          	sw	t2,0(a5)
10003a0e:	0057a223          	sw	t0,4(a5)
10003a12:	0067a423          	sw	t1,8(a5)
10003a16:	c7c8                	sw	a0,12(a5)
10003a18:	cb8c                	sw	a1,16(a5)
10003a1a:	cbd0                	sw	a2,20(a5)
10003a1c:	0761                	addi	a4,a4,24
10003a1e:	07e1                	addi	a5,a5,24
10003a20:	fcd71ce3          	bne	a4,a3,100039f8 <otp_load_cfg+0x14>
10003a24:	200027b7          	lui	a5,0x20002
10003a28:	e187c703          	lbu	a4,-488(a5) # 20001e18 <g_otp_cfg>
10003a2c:	0ff00793          	li	a5,255
10003a30:	00f71d63          	bne	a4,a5,10003a4a <otp_load_cfg+0x66>
10003a34:	20002737          	lui	a4,0x20002
10003a38:	e1870713          	addi	a4,a4,-488 # 20001e18 <g_otp_cfg>
10003a3c:	00074783          	lbu	a5,0(a4)
10003a40:	9bc1                	andi	a5,a5,-16
10003a42:	00a7e793          	ori	a5,a5,10
10003a46:	00f70023          	sb	a5,0(a4)
10003a4a:	200027b7          	lui	a5,0x20002
10003a4e:	e1a7c703          	lbu	a4,-486(a5) # 20001e1a <g_otp_cfg+0x2>
10003a52:	0ff00793          	li	a5,255
10003a56:	10f70f63          	beq	a4,a5,10003b74 <otp_load_cfg+0x190>
10003a5a:	200027b7          	lui	a5,0x20002
10003a5e:	e1c7d703          	lhu	a4,-484(a5) # 20001e1c <g_otp_cfg+0x4>
10003a62:	67c1                	lui	a5,0x10
10003a64:	17fd                	addi	a5,a5,-1 # ffff <driver_gpio.c.c9fe5133+0x1a23>
10003a66:	12f70363          	beq	a4,a5,10003b8c <otp_load_cfg+0x1a8>
10003a6a:	200027b7          	lui	a5,0x20002
10003a6e:	e1e7d703          	lhu	a4,-482(a5) # 20001e1e <g_otp_cfg+0x6>
10003a72:	67c1                	lui	a5,0x10
10003a74:	17fd                	addi	a5,a5,-1 # ffff <driver_gpio.c.c9fe5133+0x1a23>
10003a76:	12f70263          	beq	a4,a5,10003b9a <otp_load_cfg+0x1b6>
10003a7a:	200027b7          	lui	a5,0x20002
10003a7e:	e207d703          	lhu	a4,-480(a5) # 20001e20 <g_otp_cfg+0x8>
10003a82:	67c1                	lui	a5,0x10
10003a84:	17fd                	addi	a5,a5,-1 # ffff <driver_gpio.c.c9fe5133+0x1a23>
10003a86:	12f70163          	beq	a4,a5,10003ba8 <otp_load_cfg+0x1c4>
10003a8a:	200027b7          	lui	a5,0x20002
10003a8e:	e247a703          	lw	a4,-476(a5) # 20001e24 <g_otp_cfg+0xc>
10003a92:	57fd                	li	a5,-1
10003a94:	12f70763          	beq	a4,a5,10003bc2 <otp_load_cfg+0x1de>
10003a98:	200027b7          	lui	a5,0x20002
10003a9c:	e287a703          	lw	a4,-472(a5) # 20001e28 <g_otp_cfg+0x10>
10003aa0:	57fd                	li	a5,-1
10003aa2:	14f70263          	beq	a4,a5,10003be6 <otp_load_cfg+0x202>
10003aa6:	200027b7          	lui	a5,0x20002
10003aaa:	e2c7a703          	lw	a4,-468(a5) # 20001e2c <g_otp_cfg+0x14>
10003aae:	57fd                	li	a5,-1
10003ab0:	14f70d63          	beq	a4,a5,10003c0a <otp_load_cfg+0x226>
10003ab4:	200027b7          	lui	a5,0x20002
10003ab8:	e307a703          	lw	a4,-464(a5) # 20001e30 <g_otp_cfg+0x18>
10003abc:	57fd                	li	a5,-1
10003abe:	16f70863          	beq	a4,a5,10003c2e <otp_load_cfg+0x24a>
10003ac2:	200027b7          	lui	a5,0x20002
10003ac6:	e347a703          	lw	a4,-460(a5) # 20001e34 <g_otp_cfg+0x1c>
10003aca:	57fd                	li	a5,-1
10003acc:	18f70363          	beq	a4,a5,10003c52 <otp_load_cfg+0x26e>
10003ad0:	200027b7          	lui	a5,0x20002
10003ad4:	e387a703          	lw	a4,-456(a5) # 20001e38 <g_otp_cfg+0x20>
10003ad8:	57fd                	li	a5,-1
10003ada:	18f70e63          	beq	a4,a5,10003c76 <otp_load_cfg+0x292>
10003ade:	200027b7          	lui	a5,0x20002
10003ae2:	e3c7a703          	lw	a4,-452(a5) # 20001e3c <g_otp_cfg+0x24>
10003ae6:	57fd                	li	a5,-1
10003ae8:	1af70963          	beq	a4,a5,10003c9a <otp_load_cfg+0x2b6>
10003aec:	200027b7          	lui	a5,0x20002
10003af0:	e407a703          	lw	a4,-448(a5) # 20001e40 <g_otp_cfg+0x28>
10003af4:	57fd                	li	a5,-1
10003af6:	1cf70663          	beq	a4,a5,10003cc2 <otp_load_cfg+0x2de>
10003afa:	200027b7          	lui	a5,0x20002
10003afe:	e447d703          	lhu	a4,-444(a5) # 20001e44 <g_otp_cfg+0x2c>
10003b02:	67c1                	lui	a5,0x10
10003b04:	17fd                	addi	a5,a5,-1 # ffff <driver_gpio.c.c9fe5133+0x1a23>
10003b06:	1ef70063          	beq	a4,a5,10003ce6 <otp_load_cfg+0x302>
10003b0a:	200027b7          	lui	a5,0x20002
10003b0e:	e487d703          	lhu	a4,-440(a5) # 20001e48 <g_otp_cfg+0x30>
10003b12:	67c1                	lui	a5,0x10
10003b14:	17fd                	addi	a5,a5,-1 # ffff <driver_gpio.c.c9fe5133+0x1a23>
10003b16:	1ef70363          	beq	a4,a5,10003cfc <otp_load_cfg+0x318>
10003b1a:	200027b7          	lui	a5,0x20002
10003b1e:	e4a7d703          	lhu	a4,-438(a5) # 20001e4a <g_otp_cfg+0x32>
10003b22:	67c1                	lui	a5,0x10
10003b24:	17fd                	addi	a5,a5,-1 # ffff <driver_gpio.c.c9fe5133+0x1a23>
10003b26:	1ef70663          	beq	a4,a5,10003d12 <otp_load_cfg+0x32e>
10003b2a:	200027b7          	lui	a5,0x20002
10003b2e:	e4c7d703          	lhu	a4,-436(a5) # 20001e4c <g_otp_cfg+0x34>
10003b32:	67c1                	lui	a5,0x10
10003b34:	17fd                	addi	a5,a5,-1 # ffff <driver_gpio.c.c9fe5133+0x1a23>
10003b36:	1ef70963          	beq	a4,a5,10003d28 <otp_load_cfg+0x344>
10003b3a:	200027b7          	lui	a5,0x20002
10003b3e:	e507a703          	lw	a4,-432(a5) # 20001e50 <g_otp_cfg+0x38>
10003b42:	57fd                	li	a5,-1
10003b44:	1ef70f63          	beq	a4,a5,10003d42 <otp_load_cfg+0x35e>
10003b48:	200027b7          	lui	a5,0x20002
10003b4c:	e547a703          	lw	a4,-428(a5) # 20001e54 <g_otp_cfg+0x3c>
10003b50:	57fd                	li	a5,-1
10003b52:	20f70463          	beq	a4,a5,10003d5a <otp_load_cfg+0x376>
10003b56:	200027b7          	lui	a5,0x20002
10003b5a:	e587a703          	lw	a4,-424(a5) # 20001e58 <g_otp_cfg+0x40>
10003b5e:	57fd                	li	a5,-1
10003b60:	20f70c63          	beq	a4,a5,10003d78 <otp_load_cfg+0x394>
10003b64:	200027b7          	lui	a5,0x20002
10003b68:	e5c7a703          	lw	a4,-420(a5) # 20001e5c <g_otp_cfg+0x44>
10003b6c:	57fd                	li	a5,-1
10003b6e:	22f70963          	beq	a4,a5,10003da0 <otp_load_cfg+0x3bc>
10003b72:	8082                	ret
10003b74:	20002737          	lui	a4,0x20002
10003b78:	e1870713          	addi	a4,a4,-488 # 20001e18 <g_otp_cfg>
10003b7c:	00274783          	lbu	a5,2(a4)
10003b80:	9bc1                	andi	a5,a5,-16
10003b82:	0037e793          	ori	a5,a5,3
10003b86:	00f70123          	sb	a5,2(a4)
10003b8a:	bdc1                	j	10003a5a <otp_load_cfg+0x76>
10003b8c:	200027b7          	lui	a5,0x20002
10003b90:	f8d00713          	li	a4,-115
10003b94:	e0e78e23          	sb	a4,-484(a5) # 20001e1c <g_otp_cfg+0x4>
10003b98:	bdc9                	j	10003a6a <otp_load_cfg+0x86>
10003b9a:	200027b7          	lui	a5,0x20002
10003b9e:	fb700713          	li	a4,-73
10003ba2:	e0e78f23          	sb	a4,-482(a5) # 20001e1e <g_otp_cfg+0x6>
10003ba6:	bdd1                	j	10003a7a <otp_load_cfg+0x96>
10003ba8:	20002737          	lui	a4,0x20002
10003bac:	e1870713          	addi	a4,a4,-488 # 20001e18 <g_otp_cfg>
10003bb0:	00875783          	lhu	a5,8(a4)
10003bb4:	c007f793          	andi	a5,a5,-1024
10003bb8:	1407e793          	ori	a5,a5,320
10003bbc:	00f71423          	sh	a5,8(a4)
10003bc0:	b5e9                	j	10003a8a <otp_load_cfg+0xa6>
10003bc2:	20002737          	lui	a4,0x20002
10003bc6:	e1870713          	addi	a4,a4,-488 # 20001e18 <g_otp_cfg>
10003bca:	475c                	lw	a5,12(a4)
10003bcc:	76fd                	lui	a3,0xfffff
10003bce:	8ff5                	and	a5,a5,a3
10003bd0:	2587e793          	ori	a5,a5,600
10003bd4:	fc0106b7          	lui	a3,0xfc010
10003bd8:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003bda:	8ff5                	and	a5,a5,a3
10003bdc:	02ab06b7          	lui	a3,0x2ab0
10003be0:	8fd5                	or	a5,a5,a3
10003be2:	c75c                	sw	a5,12(a4)
10003be4:	bd55                	j	10003a98 <otp_load_cfg+0xb4>
10003be6:	20002737          	lui	a4,0x20002
10003bea:	e1870713          	addi	a4,a4,-488 # 20001e18 <g_otp_cfg>
10003bee:	4b1c                	lw	a5,16(a4)
10003bf0:	76fd                	lui	a3,0xfffff
10003bf2:	8ff5                	and	a5,a5,a3
10003bf4:	0c87e793          	ori	a5,a5,200
10003bf8:	fc0106b7          	lui	a3,0xfc010
10003bfc:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003bfe:	8ff5                	and	a5,a5,a3
10003c00:	00e406b7          	lui	a3,0xe40
10003c04:	8fd5                	or	a5,a5,a3
10003c06:	cb1c                	sw	a5,16(a4)
10003c08:	bd79                	j	10003aa6 <otp_load_cfg+0xc2>
10003c0a:	20002737          	lui	a4,0x20002
10003c0e:	e1870713          	addi	a4,a4,-488 # 20001e18 <g_otp_cfg>
10003c12:	4b5c                	lw	a5,20(a4)
10003c14:	76fd                	lui	a3,0xfffff
10003c16:	8ff5                	and	a5,a5,a3
10003c18:	4b07e793          	ori	a5,a5,1200
10003c1c:	fc0106b7          	lui	a3,0xfc010
10003c20:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003c22:	8ff5                	and	a5,a5,a3
10003c24:	02ab06b7          	lui	a3,0x2ab0
10003c28:	8fd5                	or	a5,a5,a3
10003c2a:	cb5c                	sw	a5,20(a4)
10003c2c:	b561                	j	10003ab4 <otp_load_cfg+0xd0>
10003c2e:	20002737          	lui	a4,0x20002
10003c32:	e1870713          	addi	a4,a4,-488 # 20001e18 <g_otp_cfg>
10003c36:	4f1c                	lw	a5,24(a4)
10003c38:	76fd                	lui	a3,0xfffff
10003c3a:	8ff5                	and	a5,a5,a3
10003c3c:	1907e793          	ori	a5,a5,400
10003c40:	fc0106b7          	lui	a3,0xfc010
10003c44:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003c46:	8ff5                	and	a5,a5,a3
10003c48:	00e406b7          	lui	a3,0xe40
10003c4c:	8fd5                	or	a5,a5,a3
10003c4e:	cf1c                	sw	a5,24(a4)
10003c50:	bd8d                	j	10003ac2 <otp_load_cfg+0xde>
10003c52:	20002737          	lui	a4,0x20002
10003c56:	e1870713          	addi	a4,a4,-488 # 20001e18 <g_otp_cfg>
10003c5a:	4f5c                	lw	a5,28(a4)
10003c5c:	76fd                	lui	a3,0xfffff
10003c5e:	8ff5                	and	a5,a5,a3
10003c60:	7087e793          	ori	a5,a5,1800
10003c64:	fc0106b7          	lui	a3,0xfc010
10003c68:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003c6a:	8ff5                	and	a5,a5,a3
10003c6c:	02ab06b7          	lui	a3,0x2ab0
10003c70:	8fd5                	or	a5,a5,a3
10003c72:	cf5c                	sw	a5,28(a4)
10003c74:	bdb1                	j	10003ad0 <otp_load_cfg+0xec>
10003c76:	20002737          	lui	a4,0x20002
10003c7a:	e1870713          	addi	a4,a4,-488 # 20001e18 <g_otp_cfg>
10003c7e:	531c                	lw	a5,32(a4)
10003c80:	76fd                	lui	a3,0xfffff
10003c82:	8ff5                	and	a5,a5,a3
10003c84:	2587e793          	ori	a5,a5,600
10003c88:	fc0106b7          	lui	a3,0xfc010
10003c8c:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003c8e:	8ff5                	and	a5,a5,a3
10003c90:	00e406b7          	lui	a3,0xe40
10003c94:	8fd5                	or	a5,a5,a3
10003c96:	d31c                	sw	a5,32(a4)
10003c98:	b599                	j	10003ade <otp_load_cfg+0xfa>
10003c9a:	20002737          	lui	a4,0x20002
10003c9e:	e1870713          	addi	a4,a4,-488 # 20001e18 <g_otp_cfg>
10003ca2:	535c                	lw	a5,36(a4)
10003ca4:	76fd                	lui	a3,0xfffff
10003ca6:	8ff5                	and	a5,a5,a3
10003ca8:	6685                	lui	a3,0x1
10003caa:	96068693          	addi	a3,a3,-1696 # 960 <__STACK_SIZE+0x660>
10003cae:	8fd5                	or	a5,a5,a3
10003cb0:	fc0106b7          	lui	a3,0xfc010
10003cb4:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003cb6:	8ff5                	and	a5,a5,a3
10003cb8:	02ab06b7          	lui	a3,0x2ab0
10003cbc:	8fd5                	or	a5,a5,a3
10003cbe:	d35c                	sw	a5,36(a4)
10003cc0:	b535                	j	10003aec <otp_load_cfg+0x108>
10003cc2:	20002737          	lui	a4,0x20002
10003cc6:	e1870713          	addi	a4,a4,-488 # 20001e18 <g_otp_cfg>
10003cca:	571c                	lw	a5,40(a4)
10003ccc:	76fd                	lui	a3,0xfffff
10003cce:	8ff5                	and	a5,a5,a3
10003cd0:	3207e793          	ori	a5,a5,800
10003cd4:	fc0106b7          	lui	a3,0xfc010
10003cd8:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003cda:	8ff5                	and	a5,a5,a3
10003cdc:	00e406b7          	lui	a3,0xe40
10003ce0:	8fd5                	or	a5,a5,a3
10003ce2:	d71c                	sw	a5,40(a4)
10003ce4:	bd19                	j	10003afa <otp_load_cfg+0x116>
10003ce6:	200027b7          	lui	a5,0x20002
10003cea:	e1878793          	addi	a5,a5,-488 # 20001e18 <g_otp_cfg>
10003cee:	02c7d703          	lhu	a4,44(a5)
10003cf2:	3ff76713          	ori	a4,a4,1023
10003cf6:	02e79623          	sh	a4,44(a5)
10003cfa:	bd01                	j	10003b0a <otp_load_cfg+0x126>
10003cfc:	200027b7          	lui	a5,0x20002
10003d00:	e1878793          	addi	a5,a5,-488 # 20001e18 <g_otp_cfg>
10003d04:	0307d703          	lhu	a4,48(a5)
10003d08:	76fd                	lui	a3,0xfffff
10003d0a:	8f75                	and	a4,a4,a3
10003d0c:	02e79823          	sh	a4,48(a5)
10003d10:	b529                	j	10003b1a <otp_load_cfg+0x136>
10003d12:	200027b7          	lui	a5,0x20002
10003d16:	e1878793          	addi	a5,a5,-488 # 20001e18 <g_otp_cfg>
10003d1a:	0327d703          	lhu	a4,50(a5)
10003d1e:	76fd                	lui	a3,0xfffff
10003d20:	8f75                	and	a4,a4,a3
10003d22:	02e79923          	sh	a4,50(a5)
10003d26:	b511                	j	10003b2a <otp_load_cfg+0x146>
10003d28:	20002737          	lui	a4,0x20002
10003d2c:	e1870713          	addi	a4,a4,-488 # 20001e18 <g_otp_cfg>
10003d30:	03475783          	lhu	a5,52(a4)
10003d34:	76fd                	lui	a3,0xfffff
10003d36:	8ff5                	and	a5,a5,a3
10003d38:	40c7e793          	ori	a5,a5,1036
10003d3c:	02f71a23          	sh	a5,52(a4)
10003d40:	bbed                	j	10003b3a <otp_load_cfg+0x156>
10003d42:	20002737          	lui	a4,0x20002
10003d46:	e1870713          	addi	a4,a4,-488 # 20001e18 <g_otp_cfg>
10003d4a:	5f1c                	lw	a5,56(a4)
10003d4c:	800006b7          	lui	a3,0x80000
10003d50:	8ff5                	and	a5,a5,a3
10003d52:	0357e793          	ori	a5,a5,53
10003d56:	df1c                	sw	a5,56(a4)
10003d58:	bbc5                	j	10003b48 <otp_load_cfg+0x164>
10003d5a:	20002737          	lui	a4,0x20002
10003d5e:	e1870713          	addi	a4,a4,-488 # 20001e18 <g_otp_cfg>
10003d62:	5f5c                	lw	a5,60(a4)
10003d64:	800006b7          	lui	a3,0x80000
10003d68:	8ff5                	and	a5,a5,a3
10003d6a:	0003b6b7          	lui	a3,0x3b
10003d6e:	98068693          	addi	a3,a3,-1664 # 3a980 <hal_clock.c.004ce809+0x218e2>
10003d72:	8fd5                	or	a5,a5,a3
10003d74:	df5c                	sw	a5,60(a4)
10003d76:	b3c5                	j	10003b56 <otp_load_cfg+0x172>
10003d78:	20002737          	lui	a4,0x20002
10003d7c:	e1870713          	addi	a4,a4,-488 # 20001e18 <g_otp_cfg>
10003d80:	433c                	lw	a5,64(a4)
10003d82:	76fd                	lui	a3,0xfffff
10003d84:	8ff5                	and	a5,a5,a3
10003d86:	6685                	lui	a3,0x1
10003d88:	bb868693          	addi	a3,a3,-1096 # bb8 <__STACK_SIZE+0x8b8>
10003d8c:	8fd5                	or	a5,a5,a3
10003d8e:	fc0106b7          	lui	a3,0xfc010
10003d92:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003d94:	8ff5                	and	a5,a5,a3
10003d96:	035506b7          	lui	a3,0x3550
10003d9a:	8fd5                	or	a5,a5,a3
10003d9c:	c33c                	sw	a5,64(a4)
10003d9e:	b3d9                	j	10003b64 <otp_load_cfg+0x180>
10003da0:	20002737          	lui	a4,0x20002
10003da4:	e1870713          	addi	a4,a4,-488 # 20001e18 <g_otp_cfg>
10003da8:	437c                	lw	a5,68(a4)
10003daa:	76fd                	lui	a3,0xfffff
10003dac:	8ff5                	and	a5,a5,a3
10003dae:	7d07e793          	ori	a5,a5,2000
10003db2:	fc0106b7          	lui	a3,0xfc010
10003db6:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003db8:	8ff5                	and	a5,a5,a3
10003dba:	023906b7          	lui	a3,0x2390
10003dbe:	8fd5                	or	a5,a5,a3
10003dc0:	c37c                	sw	a5,68(a4)
10003dc2:	8082                	ret

10003dc4 <otp_apply_cfg>:
10003dc4:	400807b7          	lui	a5,0x40080
10003dc8:	1047a603          	lw	a2,260(a5) # 40080104 <__StackTop+0x2007c104>
10003dcc:	fffc4737          	lui	a4,0xfffc4
10003dd0:	177d                	addi	a4,a4,-1 # fffc3fff <__StackTop+0xdffbffff>
10003dd2:	8e79                	and	a2,a2,a4
10003dd4:	20002737          	lui	a4,0x20002
10003dd8:	e1870713          	addi	a4,a4,-488 # 20001e18 <g_otp_cfg>
10003ddc:	00275683          	lhu	a3,2(a4)
10003de0:	8abd                	andi	a3,a3,15
10003de2:	06ba                	slli	a3,a3,0xe
10003de4:	8ed1                	or	a3,a3,a2
10003de6:	10d7a223          	sw	a3,260(a5)
10003dea:	1087a603          	lw	a2,264(a5)
10003dee:	76c1                	lui	a3,0xffff0
10003df0:	0ff68693          	addi	a3,a3,255 # ffff00ff <__StackTop+0xdffec0ff>
10003df4:	8e75                	and	a2,a2,a3
10003df6:	00474683          	lbu	a3,4(a4)
10003dfa:	06a2                	slli	a3,a3,0x8
10003dfc:	8ed1                	or	a3,a3,a2
10003dfe:	10d7a423          	sw	a3,264(a5)
10003e02:	10c7a603          	lw	a2,268(a5)
10003e06:	76e1                	lui	a3,0xffff8
10003e08:	07f68693          	addi	a3,a3,127 # ffff807f <__StackTop+0xdfff407f>
10003e0c:	8e75                	and	a2,a2,a3
10003e0e:	00674683          	lbu	a3,6(a4)
10003e12:	069e                	slli	a3,a3,0x7
10003e14:	8ed1                	or	a3,a3,a2
10003e16:	10d7a623          	sw	a3,268(a5)
10003e1a:	1107a603          	lw	a2,272(a5)
10003e1e:	ff0406b7          	lui	a3,0xff040
10003e22:	16fd                	addi	a3,a3,-1 # ff03ffff <__StackTop+0xdf03bfff>
10003e24:	8e75                	and	a2,a2,a3
10003e26:	5f14                	lw	a3,56(a4)
10003e28:	06ca                	slli	a3,a3,0x12
10003e2a:	8ed1                	or	a3,a3,a2
10003e2c:	10d7a823          	sw	a3,272(a5)
10003e30:	42002637          	lui	a2,0x42002
10003e34:	4614                	lw	a3,8(a2)
10003e36:	880007b7          	lui	a5,0x88000
10003e3a:	17fd                	addi	a5,a5,-1 # 87ffffff <__StackTop+0x67ffbfff>
10003e3c:	8efd                	and	a3,a3,a5
10003e3e:	431c                	lw	a5,0(a4)
10003e40:	8bbd                	andi	a5,a5,15
10003e42:	07ee                	slli	a5,a5,0x1b
10003e44:	8fd5                	or	a5,a5,a3
10003e46:	c61c                	sw	a5,8(a2)
10003e48:	8082                	ret

10003e4a <cal_autolen_pkt_desc_offset>:
10003e4a:	200027b7          	lui	a5,0x20002
10003e4e:	e6078023          	sb	zero,-416(a5) # 20001e60 <autolen_pkt_desc_offset>
10003e52:	200027b7          	lui	a5,0x20002
10003e56:	e847c783          	lbu	a5,-380(a5) # 20001e84 <rf_2g4_mgr+0x1c>
10003e5a:	cf9d                	beqz	a5,10003e98 <cal_autolen_pkt_desc_offset+0x4e>
10003e5c:	200027b7          	lui	a5,0x20002
10003e60:	e857c783          	lbu	a5,-379(a5) # 20001e85 <rf_2g4_mgr+0x1d>
10003e64:	c791                	beqz	a5,10003e70 <cal_autolen_pkt_desc_offset+0x26>
10003e66:	200027b7          	lui	a5,0x20002
10003e6a:	4705                	li	a4,1
10003e6c:	e6e78023          	sb	a4,-416(a5) # 20001e60 <autolen_pkt_desc_offset>
10003e70:	200027b7          	lui	a5,0x20002
10003e74:	e6078793          	addi	a5,a5,-416 # 20001e60 <autolen_pkt_desc_offset>
10003e78:	0007c703          	lbu	a4,0(a5)
10003e7c:	00170693          	addi	a3,a4,1
10003e80:	00d78023          	sb	a3,0(a5)
10003e84:	200027b7          	lui	a5,0x20002
10003e88:	e877c783          	lbu	a5,-377(a5) # 20001e87 <rf_2g4_mgr+0x1f>
10003e8c:	c791                	beqz	a5,10003e98 <cal_autolen_pkt_desc_offset+0x4e>
10003e8e:	0709                	addi	a4,a4,2
10003e90:	200027b7          	lui	a5,0x20002
10003e94:	e6e78023          	sb	a4,-416(a5) # 20001e60 <autolen_pkt_desc_offset>
10003e98:	8082                	ret

10003e9a <RF_2G4_DescInit_Mode>:
10003e9a:	200027b7          	lui	a5,0x20002
10003e9e:	ef67c703          	lbu	a4,-266(a5) # 20001ef6 <rf_2g4_thld+0x2>
10003ea2:	200027b7          	lui	a5,0x20002
10003ea6:	f4c78793          	addi	a5,a5,-180 # 20001f4c <rf_common_desc_modem_rx>
10003eaa:	08f50c63          	beq	a0,a5,10003f42 <RF_2G4_DescInit_Mode+0xa8>
10003eae:	420026b7          	lui	a3,0x42002
10003eb2:	0c06a783          	lw	a5,192(a3) # 420020c0 <__StackTop+0x21ffe0c0>
10003eb6:	07f7f793          	andi	a5,a5,127
10003eba:	0cf6a023          	sw	a5,192(a3)
10003ebe:	200027b7          	lui	a5,0x20002
10003ec2:	e6a7c783          	lbu	a5,-406(a5) # 20001e6a <rf_2g4_mgr+0x2>
10003ec6:	46c5                	li	a3,17
10003ec8:	cf95                	beqz	a5,10003f04 <RF_2G4_DescInit_Mode+0x6a>
10003eca:	4605                	li	a2,1
10003ecc:	04c78463          	beq	a5,a2,10003f14 <RF_2G4_DescInit_Mode+0x7a>
10003ed0:	08000793          	li	a5,128
10003ed4:	42001637          	lui	a2,0x42001
10003ed8:	00460593          	addi	a1,a2,4 # 42001004 <__StackTop+0x21ffd004>
10003edc:	c10c                	sw	a1,0(a0)
10003ede:	06c2                	slli	a3,a3,0x10
10003ee0:	6589                	lui	a1,0x2
10003ee2:	8ecd                	or	a3,a3,a1
10003ee4:	c154                	sw	a3,4(a0)
10003ee6:	08c60693          	addi	a3,a2,140
10003eea:	c514                	sw	a3,8(a0)
10003eec:	0742                	slli	a4,a4,0x10
10003eee:	8f4d                	or	a4,a4,a1
10003ef0:	c558                	sw	a4,12(a0)
10003ef2:	05060613          	addi	a2,a2,80
10003ef6:	c910                	sw	a2,16(a0)
10003ef8:	07c2                	slli	a5,a5,0x10
10003efa:	8fcd                	or	a5,a5,a1
10003efc:	0087e793          	ori	a5,a5,8
10003f00:	c95c                	sw	a5,20(a0)
10003f02:	8082                	ret
10003f04:	46c5                	li	a3,17
10003f06:	200027b7          	lui	a5,0x20002
10003f0a:	ef47c703          	lbu	a4,-268(a5) # 20001ef4 <rf_2g4_thld>
10003f0e:	08000793          	li	a5,128
10003f12:	b7c9                	j	10003ed4 <RF_2G4_DescInit_Mode+0x3a>
10003f14:	420026b7          	lui	a3,0x42002
10003f18:	0c06a703          	lw	a4,192(a3) # 420020c0 <__StackTop+0x21ffe0c0>
10003f1c:	08076713          	ori	a4,a4,128
10003f20:	0ce6a023          	sw	a4,192(a3)
10003f24:	20002737          	lui	a4,0x20002
10003f28:	f4c70713          	addi	a4,a4,-180 # 20001f4c <rf_common_desc_modem_rx>
10003f2c:	468d                	li	a3,3
10003f2e:	00e50363          	beq	a0,a4,10003f34 <RF_2G4_DescInit_Mode+0x9a>
10003f32:	86be                	mv	a3,a5
10003f34:	200027b7          	lui	a5,0x20002
10003f38:	ef57c703          	lbu	a4,-267(a5) # 20001ef5 <rf_2g4_thld+0x1>
10003f3c:	08400793          	li	a5,132
10003f40:	bf51                	j	10003ed4 <RF_2G4_DescInit_Mode+0x3a>
10003f42:	420026b7          	lui	a3,0x42002
10003f46:	0c06a783          	lw	a5,192(a3) # 420020c0 <__StackTop+0x21ffe0c0>
10003f4a:	07f7f793          	andi	a5,a5,127
10003f4e:	0cf6a023          	sw	a5,192(a3)
10003f52:	200027b7          	lui	a5,0x20002
10003f56:	e6a7c783          	lbu	a5,-406(a5) # 20001e6a <rf_2g4_mgr+0x2>
10003f5a:	4685                	li	a3,1
10003f5c:	f7bd                	bnez	a5,10003eca <RF_2G4_DescInit_Mode+0x30>
10003f5e:	4685                	li	a3,1
10003f60:	b75d                	j	10003f06 <RF_2G4_DescInit_Mode+0x6c>

10003f62 <RF_2G4_UpdateDesc_TxCommon>:
10003f62:	20002537          	lui	a0,0x20002
10003f66:	efc50513          	addi	a0,a0,-260 # 20001efc <rf_2g4_tx_pkt_desc>
10003f6a:	200027b7          	lui	a5,0x20002
10003f6e:	ea478793          	addi	a5,a5,-348 # 20001ea4 <rf_2g4_preamble>
10003f72:	c11c                	sw	a5,0(a0)
10003f74:	200026b7          	lui	a3,0x20002
10003f78:	e6868693          	addi	a3,a3,-408 # 20001e68 <rf_2g4_mgr>
10003f7c:	0036c703          	lbu	a4,3(a3)
10003f80:	070e                	slli	a4,a4,0x3
10003f82:	177d                	addi	a4,a4,-1
10003f84:	0742                	slli	a4,a4,0x10
10003f86:	6605                	lui	a2,0x1
10003f88:	8f51                	or	a4,a4,a2
10003f8a:	c158                	sw	a4,4(a0)
10003f8c:	00468793          	addi	a5,a3,4
10003f90:	c51c                	sw	a5,8(a0)
10003f92:	00c6c783          	lbu	a5,12(a3)
10003f96:	078e                	slli	a5,a5,0x3
10003f98:	17fd                	addi	a5,a5,-1
10003f9a:	07c2                	slli	a5,a5,0x10
10003f9c:	8fd1                	or	a5,a5,a2
10003f9e:	c55c                	sw	a5,12(a0)
10003fa0:	0521                	addi	a0,a0,8
10003fa2:	8082                	ret

10003fa4 <RF_2G4_UpdateDesc_TxPkt>:
10003fa4:	1131                	addi	sp,sp,-20
10003fa6:	c806                	sw	ra,16(sp)
10003fa8:	c622                	sw	s0,12(sp)
10003faa:	c426                	sw	s1,8(sp)
10003fac:	20002437          	lui	s0,0x20002
10003fb0:	e6840413          	addi	s0,s0,-408 # 20001e68 <rf_2g4_mgr>
10003fb4:	00f44783          	lbu	a5,15(s0)
10003fb8:	079a                	slli	a5,a5,0x6
10003fba:	0407f793          	andi	a5,a5,64
10003fbe:	c03e                	sw	a5,0(sp)
10003fc0:	01244783          	lbu	a5,18(s0)
10003fc4:	0792                	slli	a5,a5,0x4
10003fc6:	8bc1                	andi	a5,a5,16
10003fc8:	c23e                	sw	a5,4(sp)
10003fca:	00179493          	slli	s1,a5,0x1
10003fce:	3f51                	jal	10003f62 <RF_2G4_UpdateDesc_TxCommon>
10003fd0:	00850713          	addi	a4,a0,8
10003fd4:	505c                	lw	a5,36(s0)
10003fd6:	0087d693          	srli	a3,a5,0x8
10003fda:	02344603          	lbu	a2,35(s0)
10003fde:	0ff7f793          	zext.b	a5,a5
10003fe2:	07a2                	slli	a5,a5,0x8
10003fe4:	8fd1                	or	a5,a5,a2
10003fe6:	40f687b3          	sub	a5,a3,a5
10003fea:	200026b7          	lui	a3,0x20002
10003fee:	eef69c23          	sh	a5,-264(a3) # 20001ef8 <rf_2g4_trans_len>
10003ff2:	01c44783          	lbu	a5,28(s0)
10003ff6:	c7b5                	beqz	a5,10004062 <RF_2G4_UpdateDesc_TxPkt+0xbe>
10003ff8:	200027b7          	lui	a5,0x20002
10003ffc:	e857c783          	lbu	a5,-379(a5) # 20001e85 <rf_2g4_mgr+0x1d>
10004000:	c79d                	beqz	a5,1000402e <RF_2G4_UpdateDesc_TxPkt+0x8a>
10004002:	20002737          	lui	a4,0x20002
10004006:	e6870713          	addi	a4,a4,-408 # 20001e68 <rf_2g4_mgr>
1000400a:	01e70793          	addi	a5,a4,30
1000400e:	c51c                	sw	a5,8(a0)
10004010:	01d74783          	lbu	a5,29(a4)
10004014:	17fd                	addi	a5,a5,-1
10004016:	07c2                	slli	a5,a5,0x10
10004018:	01174703          	lbu	a4,17(a4)
1000401c:	8f45                	or	a4,a4,s1
1000401e:	8fd9                	or	a5,a5,a4
10004020:	4702                	lw	a4,0(sp)
10004022:	8fd9                	or	a5,a5,a4
10004024:	6705                	lui	a4,0x1
10004026:	8fd9                	or	a5,a5,a4
10004028:	c55c                	sw	a5,12(a0)
1000402a:	01050713          	addi	a4,a0,16
1000402e:	200027b7          	lui	a5,0x20002
10004032:	ef878793          	addi	a5,a5,-264 # 20001ef8 <rf_2g4_trans_len>
10004036:	c31c                	sw	a5,0(a4)
10004038:	200026b7          	lui	a3,0x20002
1000403c:	e6868693          	addi	a3,a3,-408 # 20001e68 <rf_2g4_mgr>
10004040:	01c6c783          	lbu	a5,28(a3)
10004044:	17fd                	addi	a5,a5,-1
10004046:	07c2                	slli	a5,a5,0x10
10004048:	0116c603          	lbu	a2,17(a3)
1000404c:	8e45                	or	a2,a2,s1
1000404e:	8fd1                	or	a5,a5,a2
10004050:	4602                	lw	a2,0(sp)
10004052:	8fd1                	or	a5,a5,a2
10004054:	6605                	lui	a2,0x1
10004056:	8fd1                	or	a5,a5,a2
10004058:	c35c                	sw	a5,4(a4)
1000405a:	01f6c783          	lbu	a5,31(a3)
1000405e:	ebb9                	bnez	a5,100040b4 <RF_2G4_UpdateDesc_TxPkt+0x110>
10004060:	0721                	addi	a4,a4,8 # 1008 <__STACK_SIZE+0xd08>
10004062:	200026b7          	lui	a3,0x20002
10004066:	e6868693          	addi	a3,a3,-408 # 20001e68 <rf_2g4_mgr>
1000406a:	0236c603          	lbu	a2,35(a3)
1000406e:	0246c783          	lbu	a5,36(a3)
10004072:	07a2                	slli	a5,a5,0x8
10004074:	8fd1                	or	a5,a5,a2
10004076:	20002637          	lui	a2,0x20002
1000407a:	e6462603          	lw	a2,-412(a2) # 20001e64 <rf_2g4_fifo>
1000407e:	97b2                	add	a5,a5,a2
10004080:	c31c                	sw	a5,0(a4)
10004082:	200027b7          	lui	a5,0x20002
10004086:	ef87d783          	lhu	a5,-264(a5) # 20001ef8 <rf_2g4_trans_len>
1000408a:	078e                	slli	a5,a5,0x3
1000408c:	17fd                	addi	a5,a5,-1
1000408e:	07c2                	slli	a5,a5,0x10
10004090:	0116c683          	lbu	a3,17(a3)
10004094:	8cd5                	or	s1,s1,a3
10004096:	8fc5                	or	a5,a5,s1
10004098:	4692                	lw	a3,4(sp)
1000409a:	8fd5                	or	a5,a5,a3
1000409c:	4682                	lw	a3,0(sp)
1000409e:	8fd5                	or	a5,a5,a3
100040a0:	6685                	lui	a3,0x1
100040a2:	8fd5                	or	a5,a5,a3
100040a4:	0087e793          	ori	a5,a5,8
100040a8:	c35c                	sw	a5,4(a4)
100040aa:	40c2                	lw	ra,16(sp)
100040ac:	4432                	lw	s0,12(sp)
100040ae:	44a2                	lw	s1,8(sp)
100040b0:	0151                	addi	sp,sp,20
100040b2:	8082                	ret
100040b4:	200026b7          	lui	a3,0x20002
100040b8:	e6868693          	addi	a3,a3,-408 # 20001e68 <rf_2g4_mgr>
100040bc:	02068793          	addi	a5,a3,32
100040c0:	c71c                	sw	a5,8(a4)
100040c2:	01f6c783          	lbu	a5,31(a3)
100040c6:	17fd                	addi	a5,a5,-1
100040c8:	07c2                	slli	a5,a5,0x10
100040ca:	0116c683          	lbu	a3,17(a3)
100040ce:	8ec5                	or	a3,a3,s1
100040d0:	8fd5                	or	a5,a5,a3
100040d2:	4682                	lw	a3,0(sp)
100040d4:	8fd5                	or	a5,a5,a3
100040d6:	6685                	lui	a3,0x1
100040d8:	8fd5                	or	a5,a5,a3
100040da:	c75c                	sw	a5,12(a4)
100040dc:	0741                	addi	a4,a4,16
100040de:	b751                	j	10004062 <RF_2G4_UpdateDesc_TxPkt+0xbe>

100040e0 <reverse8>:
100040e0:	00151793          	slli	a5,a0,0x1
100040e4:	8505                	srai	a0,a0,0x1
100040e6:	05557713          	andi	a4,a0,85
100040ea:	0aa7f513          	andi	a0,a5,170
100040ee:	8d59                	or	a0,a0,a4
100040f0:	00251793          	slli	a5,a0,0x2
100040f4:	8509                	srai	a0,a0,0x2
100040f6:	03357513          	andi	a0,a0,51
100040fa:	0cc7f793          	andi	a5,a5,204
100040fe:	8d5d                	or	a0,a0,a5
10004100:	00451793          	slli	a5,a0,0x4
10004104:	8111                	srli	a0,a0,0x4
10004106:	8d5d                	or	a0,a0,a5
10004108:	0ff57513          	zext.b	a0,a0
1000410c:	8082                	ret

1000410e <omw_svc_2g4_set_phy_divisor>:
1000410e:	87aa                	mv	a5,a0
10004110:	e111                	bnez	a0,10004114 <omw_svc_2g4_set_phy_divisor+0x6>
10004112:	4785                	li	a5,1
10004114:	0ff7f793          	zext.b	a5,a5
10004118:	20002737          	lui	a4,0x20002
1000411c:	e6a74683          	lbu	a3,-406(a4) # 20001e6a <rf_2g4_mgr+0x2>
10004120:	4705                	li	a4,1
10004122:	04d77163          	bgeu	a4,a3,10004164 <omw_svc_2g4_set_phy_divisor+0x56>
10004126:	00279713          	slli	a4,a5,0x2
1000412a:	973e                	add	a4,a4,a5
1000412c:	0746                	slli	a4,a4,0x11
1000412e:	6695                	lui	a3,0x5
10004130:	06a1                	addi	a3,a3,8 # 5008 <__RAM_SIZE+0x1008>
10004132:	8f55                	or	a4,a4,a3
10004134:	200006b7          	lui	a3,0x20000
10004138:	2ae6aa23          	sw	a4,692(a3) # 200002b4 <rf_common_desc_tx_end_delay+0x4>
1000413c:	4705                	li	a4,1
1000413e:	02a77b63          	bgeu	a4,a0,10004174 <omw_svc_2g4_set_phy_divisor+0x66>
10004142:	0ff78693          	addi	a3,a5,255
10004146:	42001737          	lui	a4,0x42001
1000414a:	06d71823          	sh	a3,112(a4) # 42001070 <__StackTop+0x21ffd070>
1000414e:	42000737          	lui	a4,0x42000
10004152:	4685                	li	a3,1
10004154:	0cd707a3          	sb	a3,207(a4) # 420000cf <__StackTop+0x21ffc0cf>
10004158:	6741                	lui	a4,0x10
1000415a:	97ba                	add	a5,a5,a4
1000415c:	42000737          	lui	a4,0x42000
10004160:	cf7c                	sw	a5,92(a4)
10004162:	8082                	ret
10004164:	00279713          	slli	a4,a5,0x2
10004168:	973e                	add	a4,a4,a5
1000416a:	0742                	slli	a4,a4,0x10
1000416c:	6695                	lui	a3,0x5
1000416e:	06a1                	addi	a3,a3,8 # 5008 <__RAM_SIZE+0x1008>
10004170:	8f55                	or	a4,a4,a3
10004172:	b7c9                	j	10004134 <omw_svc_2g4_set_phy_divisor+0x26>
10004174:	42001737          	lui	a4,0x42001
10004178:	06071823          	sh	zero,112(a4) # 42001070 <__StackTop+0x21ffd070>
1000417c:	42000737          	lui	a4,0x42000
10004180:	0c0707a3          	sb	zero,207(a4) # 420000cf <__StackTop+0x21ffc0cf>
10004184:	bfd1                	j	10004158 <omw_svc_2g4_set_phy_divisor+0x4a>

10004186 <RF_2G4_PrepareStart>:
10004186:	1151                	addi	sp,sp,-12
10004188:	c406                	sw	ra,8(sp)
1000418a:	c222                	sw	s0,4(sp)
1000418c:	c026                	sw	s1,0(sp)
1000418e:	20002437          	lui	s0,0x20002
10004192:	e6840413          	addi	s0,s0,-408 # 20001e68 <rf_2g4_mgr>
10004196:	00244703          	lbu	a4,2(s0)
1000419a:	100067b7          	lui	a5,0x10006
1000419e:	8d878793          	addi	a5,a5,-1832 # 100058d8 <freq_ratios>
100041a2:	97ba                	add	a5,a5,a4
100041a4:	0007c503          	lbu	a0,0(a5)
100041a8:	379d                	jal	1000410e <omw_svc_2g4_set_phy_divisor>
100041aa:	4048                	lw	a0,4(s0)
100041ac:	0fffd097          	auipc	ra,0xfffd
100041b0:	a44080e7          	jalr	-1468(ra) # 20000bf0 <omw_svc_2g4_set_access_word>
100041b4:	01344783          	lbu	a5,19(s0)
100041b8:	420004b7          	lui	s1,0x42000
100041bc:	ccdc                	sw	a5,28(s1)
100041be:	485c                	lw	a5,20(s0)
100041c0:	d09c                	sw	a5,32(s1)
100041c2:	4c1c                	lw	a5,24(s0)
100041c4:	d0dc                	sw	a5,36(s1)
100041c6:	01c44783          	lbu	a5,28(s0)
100041ca:	04f48a23          	sb	a5,84(s1) # 42000054 <__StackTop+0x21ffc054>
100041ce:	20002537          	lui	a0,0x20002
100041d2:	f6450513          	addi	a0,a0,-156 # 20001f64 <rf_common_desc_modem_tx>
100041d6:	31d1                	jal	10003e9a <RF_2G4_DescInit_Mode>
100041d8:	20002537          	lui	a0,0x20002
100041dc:	f4c50513          	addi	a0,a0,-180 # 20001f4c <rf_common_desc_modem_rx>
100041e0:	396d                	jal	10003e9a <RF_2G4_DescInit_Mode>
100041e2:	01044783          	lbu	a5,16(s0)
100041e6:	00f49a23          	sh	a5,20(s1)
100041ea:	00045583          	lhu	a1,0(s0)
100041ee:	20000537          	lui	a0,0x20000
100041f2:	44c50513          	addi	a0,a0,1100 # 2000044c <rf_common_desc_tx_setfreq>
100041f6:	0fffd097          	auipc	ra,0xfffd
100041fa:	f5c080e7          	jalr	-164(ra) # 20001152 <RADIO_CommonDescInit_SetFreq>
100041fe:	00045583          	lhu	a1,0(s0)
10004202:	20000537          	lui	a0,0x20000
10004206:	3bc50513          	addi	a0,a0,956 # 200003bc <rf_common_desc_rx_setfreq>
1000420a:	0fffd097          	auipc	ra,0xfffd
1000420e:	f48080e7          	jalr	-184(ra) # 20001152 <RADIO_CommonDescInit_SetFreq>
10004212:	200007b7          	lui	a5,0x20000
10004216:	16078793          	addi	a5,a5,352 # 20000160 <rf_2g4_common_desc_pll_delay>
1000421a:	0047d703          	lhu	a4,4(a5)
1000421e:	001e06b7          	lui	a3,0x1e0
10004222:	8f55                	or	a4,a4,a3
10004224:	c3d8                	sw	a4,4(a5)
10004226:	20000737          	lui	a4,0x20000
1000422a:	200027b7          	lui	a5,0x20002
1000422e:	efc78793          	addi	a5,a5,-260 # 20001efc <rf_2g4_tx_pkt_desc>
10004232:	1ef72823          	sw	a5,496(a4) # 200001f0 <rf_call_desc_list_tx_process+0x38>
10004236:	20000737          	lui	a4,0x20000
1000423a:	200027b7          	lui	a5,0x20002
1000423e:	eb478793          	addi	a5,a5,-332 # 20001eb4 <rf_2g4_rx_pkt_desc>
10004242:	18f72c23          	sw	a5,408(a4) # 20000198 <rf_call_desc_list_rx_process+0x30>
10004246:	4cbc                	lw	a5,88(s1)
10004248:	83a1                	srli	a5,a5,0x8
1000424a:	8b85                	andi	a5,a5,1
1000424c:	00444703          	lbu	a4,4(s0)
10004250:	8b05                	andi	a4,a4,1
10004252:	05500693          	li	a3,85
10004256:	02e78f63          	beq	a5,a4,10004294 <RF_2G4_PrepareStart+0x10e>
1000425a:	200027b7          	lui	a5,0x20002
1000425e:	e6b7c703          	lbu	a4,-405(a5) # 20001e6b <rf_2g4_mgr+0x3>
10004262:	cb19                	beqz	a4,10004278 <RF_2G4_PrepareStart+0xf2>
10004264:	200027b7          	lui	a5,0x20002
10004268:	ea478793          	addi	a5,a5,-348 # 20001ea4 <rf_2g4_preamble>
1000426c:	973e                	add	a4,a4,a5
1000426e:	00d78023          	sb	a3,0(a5)
10004272:	0785                	addi	a5,a5,1
10004274:	fee79de3          	bne	a5,a4,1000426e <RF_2G4_PrepareStart+0xe8>
10004278:	200027b7          	lui	a5,0x20002
1000427c:	e6878793          	addi	a5,a5,-408 # 20001e68 <rf_2g4_mgr>
10004280:	4705                	li	a4,1
10004282:	02e787a3          	sb	a4,47(a5)
10004286:	02078823          	sb	zero,48(a5)
1000428a:	40a2                	lw	ra,8(sp)
1000428c:	4412                	lw	s0,4(sp)
1000428e:	4482                	lw	s1,0(sp)
10004290:	0131                	addi	sp,sp,12
10004292:	8082                	ret
10004294:	0aa00693          	li	a3,170
10004298:	b7c9                	j	1000425a <RF_2G4_PrepareStart+0xd4>

1000429a <RF_2G4_UpdateDesc_RxPkt>:
1000429a:	1131                	addi	sp,sp,-20
1000429c:	c806                	sw	ra,16(sp)
1000429e:	c622                	sw	s0,12(sp)
100042a0:	c426                	sw	s1,8(sp)
100042a2:	200024b7          	lui	s1,0x20002
100042a6:	e6848493          	addi	s1,s1,-408 # 20001e68 <rf_2g4_mgr>
100042aa:	00f4c783          	lbu	a5,15(s1)
100042ae:	079a                	slli	a5,a5,0x6
100042b0:	0407f793          	andi	a5,a5,64
100042b4:	c03e                	sw	a5,0(sp)
100042b6:	0124c403          	lbu	s0,18(s1)
100042ba:	0412                	slli	s0,s0,0x4
100042bc:	8841                	andi	s0,s0,16
100042be:	00141713          	slli	a4,s0,0x1
100042c2:	c23a                	sw	a4,4(sp)
100042c4:	44c8                	lw	a0,12(s1)
100042c6:	8121                	srli	a0,a0,0x8
100042c8:	0542                	slli	a0,a0,0x10
100042ca:	8141                	srli	a0,a0,0x10
100042cc:	0fffd097          	auipc	ra,0xfffd
100042d0:	90e080e7          	jalr	-1778(ra) # 20000bda <omw_svc_2g4_update_rx_to>
100042d4:	200027b7          	lui	a5,0x20002
100042d8:	6711                	lui	a4,0x4
100042da:	ece7a023          	sw	a4,-320(a5) # 20001ec0 <rf_2g4_rx_pkt_desc+0xc>
100042de:	01c4c683          	lbu	a3,28(s1)
100042e2:	c2e1                	beqz	a3,100043a2 <RF_2G4_UpdateDesc_RxPkt+0x108>
100042e4:	200027b7          	lui	a5,0x20002
100042e8:	e857c703          	lbu	a4,-379(a5) # 20001e85 <rf_2g4_mgr+0x1d>
100042ec:	cb05                	beqz	a4,1000431c <RF_2G4_UpdateDesc_RxPkt+0x82>
100042ee:	200027b7          	lui	a5,0x20002
100042f2:	eb478793          	addi	a5,a5,-332 # 20001eb4 <rf_2g4_rx_pkt_desc>
100042f6:	20002637          	lui	a2,0x20002
100042fa:	e6860613          	addi	a2,a2,-408 # 20001e68 <rf_2g4_mgr>
100042fe:	01e60593          	addi	a1,a2,30
10004302:	cb8c                	sw	a1,16(a5)
10004304:	177d                	addi	a4,a4,-1 # 3fff <__STACK_SIZE+0x3cff>
10004306:	0742                	slli	a4,a4,0x10
10004308:	01164603          	lbu	a2,17(a2)
1000430c:	8f51                	or	a4,a4,a2
1000430e:	4602                	lw	a2,0(sp)
10004310:	8f51                	or	a4,a4,a2
10004312:	4612                	lw	a2,4(sp)
10004314:	8f51                	or	a4,a4,a2
10004316:	cbd8                	sw	a4,20(a5)
10004318:	07e1                	addi	a5,a5,24
1000431a:	a029                	j	10004324 <RF_2G4_UpdateDesc_RxPkt+0x8a>
1000431c:	200027b7          	lui	a5,0x20002
10004320:	ec478793          	addi	a5,a5,-316 # 20001ec4 <rf_2g4_rx_pkt_desc+0x10>
10004324:	20002737          	lui	a4,0x20002
10004328:	e6870713          	addi	a4,a4,-408 # 20001e68 <rf_2g4_mgr>
1000432c:	02570613          	addi	a2,a4,37
10004330:	c390                	sw	a2,0(a5)
10004332:	01174603          	lbu	a2,17(a4)
10004336:	4582                	lw	a1,0(sp)
10004338:	8dd1                	or	a1,a1,a2
1000433a:	4512                	lw	a0,4(sp)
1000433c:	8dc9                	or	a1,a1,a0
1000433e:	16fd                	addi	a3,a3,-1 # 1dffff <__ROM_SIZE+0x19ffff>
10004340:	06c2                	slli	a3,a3,0x10
10004342:	8ecd                	or	a3,a3,a1
10004344:	1006e693          	ori	a3,a3,256
10004348:	c3d4                	sw	a3,4(a5)
1000434a:	01f74703          	lbu	a4,31(a4)
1000434e:	ef1d                	bnez	a4,1000438c <RF_2G4_UpdateDesc_RxPkt+0xf2>
10004350:	07a1                	addi	a5,a5,8
10004352:	20002737          	lui	a4,0x20002
10004356:	e6472703          	lw	a4,-412(a4) # 20001e64 <rf_2g4_fifo>
1000435a:	c398                	sw	a4,0(a5)
1000435c:	20002737          	lui	a4,0x20002
10004360:	e8872703          	lw	a4,-376(a4) # 20001e88 <rf_2g4_mgr+0x20>
10004364:	8321                	srli	a4,a4,0x8
10004366:	0742                	slli	a4,a4,0x10
10004368:	4692                	lw	a3,4(sp)
1000436a:	8e55                	or	a2,a2,a3
1000436c:	8f51                	or	a4,a4,a2
1000436e:	4682                	lw	a3,0(sp)
10004370:	8f55                	or	a4,a4,a3
10004372:	8c59                	or	s0,s0,a4
10004374:	20046413          	ori	s0,s0,512
10004378:	c3c0                	sw	s0,4(a5)
1000437a:	43d8                	lw	a4,4(a5)
1000437c:	00876713          	ori	a4,a4,8
10004380:	c3d8                	sw	a4,4(a5)
10004382:	40c2                	lw	ra,16(sp)
10004384:	4432                	lw	s0,12(sp)
10004386:	44a2                	lw	s1,8(sp)
10004388:	0151                	addi	sp,sp,20
1000438a:	8082                	ret
1000438c:	200026b7          	lui	a3,0x20002
10004390:	e8868693          	addi	a3,a3,-376 # 20001e88 <rf_2g4_mgr+0x20>
10004394:	c794                	sw	a3,8(a5)
10004396:	177d                	addi	a4,a4,-1
10004398:	0742                	slli	a4,a4,0x10
1000439a:	8dd9                	or	a1,a1,a4
1000439c:	c7cc                	sw	a1,12(a5)
1000439e:	07c1                	addi	a5,a5,16
100043a0:	bf4d                	j	10004352 <RF_2G4_UpdateDesc_RxPkt+0xb8>
100043a2:	200027b7          	lui	a5,0x20002
100043a6:	eb478793          	addi	a5,a5,-332 # 20001eb4 <rf_2g4_rx_pkt_desc>
100043aa:	20002737          	lui	a4,0x20002
100043ae:	e6472703          	lw	a4,-412(a4) # 20001e64 <rf_2g4_fifo>
100043b2:	cb98                	sw	a4,16(a5)
100043b4:	200026b7          	lui	a3,0x20002
100043b8:	e6868693          	addi	a3,a3,-408 # 20001e68 <rf_2g4_mgr>
100043bc:	52d8                	lw	a4,36(a3)
100043be:	8321                	srli	a4,a4,0x8
100043c0:	0742                	slli	a4,a4,0x10
100043c2:	8341                	srli	a4,a4,0x10
100043c4:	070e                	slli	a4,a4,0x3
100043c6:	177d                	addi	a4,a4,-1
100043c8:	0742                	slli	a4,a4,0x10
100043ca:	0116c683          	lbu	a3,17(a3)
100043ce:	8f55                	or	a4,a4,a3
100043d0:	8c59                	or	s0,s0,a4
100043d2:	4702                	lw	a4,0(sp)
100043d4:	8c59                	or	s0,s0,a4
100043d6:	4712                	lw	a4,4(sp)
100043d8:	8c59                	or	s0,s0,a4
100043da:	cbc0                	sw	s0,20(a5)
100043dc:	07c1                	addi	a5,a5,16
100043de:	bf71                	j	1000437a <RF_2G4_UpdateDesc_RxPkt+0xe0>

100043e0 <omw_svc_2g4_init>:
100043e0:	1151                	addi	sp,sp,-12
100043e2:	c406                	sw	ra,8(sp)
100043e4:	85aa                	mv	a1,a0
100043e6:	200027b7          	lui	a5,0x20002
100043ea:	ef478793          	addi	a5,a5,-268 # 20001ef4 <rf_2g4_thld>
100043ee:	4709                	li	a4,2
100043f0:	00e78023          	sb	a4,0(a5)
100043f4:	00e780a3          	sb	a4,1(a5)
100043f8:	00e78123          	sb	a4,2(a5)
100043fc:	00e781a3          	sb	a4,3(a5)
10004400:	03b00613          	li	a2,59
10004404:	20002537          	lui	a0,0x20002
10004408:	e6850513          	addi	a0,a0,-408 # 20001e68 <rf_2g4_mgr>
1000440c:	43d000ef          	jal	10005048 <memcpy>
10004410:	3c2d                	jal	10003e4a <cal_autolen_pkt_desc_offset>
10004412:	40a2                	lw	ra,8(sp)
10004414:	0131                	addi	sp,sp,12
10004416:	8082                	ret

10004418 <omw_rf_init>:
10004418:	1151                	addi	sp,sp,-12
1000441a:	c406                	sw	ra,8(sp)
1000441c:	420006b7          	lui	a3,0x42000
10004420:	6605                	lui	a2,0x1
10004422:	70160793          	addi	a5,a2,1793 # 1701 <__STACK_SIZE+0x1401>
10004426:	10f69023          	sh	a5,256(a3) # 42000100 <__StackTop+0x21ffc100>
1000442a:	478d                	li	a5,3
1000442c:	06f68023          	sb	a5,96(a3)
10004430:	e08007b7          	lui	a5,0xe0800
10004434:	43d8                	lw	a4,4(a5)
10004436:	8355                	srli	a4,a4,0x15
10004438:	00f77793          	andi	a5,a4,15
1000443c:	4721                	li	a4,8
1000443e:	8f1d                	sub	a4,a4,a5
10004440:	e08015b7          	lui	a1,0xe0801
10004444:	04b5c783          	lbu	a5,75(a1) # e080104b <__StackTop+0xc07fd04b>
10004448:	0ff7f513          	zext.b	a0,a5
1000444c:	0ff00793          	li	a5,255
10004450:	00e797b3          	sll	a5,a5,a4
10004454:	fff7c793          	not	a5,a5
10004458:	8fe9                	and	a5,a5,a0
1000445a:	4511                	li	a0,4
1000445c:	00e51733          	sll	a4,a0,a4
10004460:	8fd9                	or	a5,a5,a4
10004462:	0ff7f793          	zext.b	a5,a5
10004466:	04f585a3          	sb	a5,75(a1)
1000446a:	0495c783          	lbu	a5,73(a1)
1000446e:	0ff7f793          	zext.b	a5,a5
10004472:	0017e793          	ori	a5,a5,1
10004476:	04f584a3          	sb	a5,73(a1)
1000447a:	02f00713          	li	a4,47
1000447e:	0ce6a623          	sw	a4,204(a3)
10004482:	77fd                	lui	a5,0xfffff
10004484:	70078793          	addi	a5,a5,1792 # fffff700 <__StackTop+0xdfffb700>
10004488:	00f69423          	sh	a5,8(a3)
1000448c:	420017b7          	lui	a5,0x42001
10004490:	a0160613          	addi	a2,a2,-1535
10004494:	db90                	sw	a2,48(a5)
10004496:	0ca68723          	sb	a0,206(a3)
1000449a:	02c00713          	li	a4,44
1000449e:	10e79023          	sh	a4,256(a5) # 42001100 <__StackTop+0x21ffd100>
100044a2:	24ad                	jal	1000470c <RF_OnChip_Init>
100044a4:	40a2                	lw	ra,8(sp)
100044a6:	0131                	addi	sp,sp,12
100044a8:	8082                	ret

100044aa <rf_get_ad_pll_counter>:
100044aa:	1131                	addi	sp,sp,-20
100044ac:	c806                	sw	ra,16(sp)
100044ae:	c622                	sw	s0,12(sp)
100044b0:	c426                	sw	s1,8(sp)
100044b2:	c02a                	sw	a0,0(sp)
100044b4:	c22e                	sw	a1,4(sp)
100044b6:	4415                	li	s0,5
100044b8:	4481                	li	s1,0
100044ba:	400006b7          	lui	a3,0x40000
100044be:	1846a783          	lw	a5,388(a3) # 40000184 <__StackTop+0x1fffc184>
100044c2:	7741                	lui	a4,0xffff0
100044c4:	8ff9                	and	a5,a5,a4
100044c6:	4712                	lw	a4,4(sp)
100044c8:	8fd9                	or	a5,a5,a4
100044ca:	18f6a223          	sw	a5,388(a3)
100044ce:	4502                	lw	a0,0(sp)
100044d0:	0fffd097          	auipc	ra,0xfffd
100044d4:	dc6080e7          	jalr	-570(ra) # 20001296 <_rf_kvco_read_y>
100044d8:	94aa                	add	s1,s1,a0
100044da:	147d                	addi	s0,s0,-1
100044dc:	fc79                	bnez	s0,100044ba <rf_get_ad_pll_counter+0x10>
100044de:	4515                	li	a0,5
100044e0:	02a4d533          	divu	a0,s1,a0
100044e4:	40c2                	lw	ra,16(sp)
100044e6:	4432                	lw	s0,12(sp)
100044e8:	44a2                	lw	s1,8(sp)
100044ea:	0151                	addi	sp,sp,20
100044ec:	8082                	ret

100044ee <omw_set_gpadc_busy>:
100044ee:	c141                	beqz	a0,1000456e <omw_set_gpadc_busy+0x80>
100044f0:	400806b7          	lui	a3,0x40080
100044f4:	1046a703          	lw	a4,260(a3) # 40080104 <__StackTop+0x2007c104>
100044f8:	200027b7          	lui	a5,0x20002
100044fc:	f8e7a223          	sw	a4,-124(a5) # 20001f84 <bk_0x40080104>
10004500:	42002737          	lui	a4,0x42002
10004504:	4350                	lw	a2,4(a4)
10004506:	200027b7          	lui	a5,0x20002
1000450a:	f8c7a423          	sw	a2,-120(a5) # 20001f88 <bk_0x42002004>
1000450e:	4710                	lw	a2,8(a4)
10004510:	200027b7          	lui	a5,0x20002
10004514:	f8c7a623          	sw	a2,-116(a5) # 20001f8c <bk_0x42002008>
10004518:	471c                	lw	a5,8(a4)
1000451a:	880005b7          	lui	a1,0x88000
1000451e:	15fd                	addi	a1,a1,-1 # 87ffffff <__StackTop+0x67ffbfff>
10004520:	8dfd                	and	a1,a1,a5
10004522:	20002637          	lui	a2,0x20002
10004526:	e1860613          	addi	a2,a2,-488 # 20001e18 <g_otp_cfg>
1000452a:	421c                	lw	a5,0(a2)
1000452c:	8bbd                	andi	a5,a5,15
1000452e:	07ee                	slli	a5,a5,0x1b
10004530:	8fcd                	or	a5,a5,a1
10004532:	c71c                	sw	a5,8(a4)
10004534:	1046a783          	lw	a5,260(a3)
10004538:	fffc45b7          	lui	a1,0xfffc4
1000453c:	15fd                	addi	a1,a1,-1 # fffc3fff <__StackTop+0xdffbffff>
1000453e:	8dfd                	and	a1,a1,a5
10004540:	00265783          	lhu	a5,2(a2)
10004544:	8bbd                	andi	a5,a5,15
10004546:	07ba                	slli	a5,a5,0xe
10004548:	8fcd                	or	a5,a5,a1
1000454a:	10f6a223          	sw	a5,260(a3)
1000454e:	1046a783          	lw	a5,260(a3)
10004552:	7679                	lui	a2,0xffffe
10004554:	0ff60613          	addi	a2,a2,255 # ffffe0ff <__StackTop+0xdfffa0ff>
10004558:	8ff1                	and	a5,a5,a2
1000455a:	6007e793          	ori	a5,a5,1536
1000455e:	10f6a223          	sw	a5,260(a3)
10004562:	435c                	lw	a5,4(a4)
10004564:	3017e793          	ori	a5,a5,769
10004568:	c35c                	sw	a5,4(a4)
1000456a:	4505                	li	a0,1
1000456c:	8082                	ret
1000456e:	200027b7          	lui	a5,0x20002
10004572:	f8c7a703          	lw	a4,-116(a5) # 20001f8c <bk_0x42002008>
10004576:	420027b7          	lui	a5,0x42002
1000457a:	c798                	sw	a4,8(a5)
1000457c:	20002737          	lui	a4,0x20002
10004580:	f8872703          	lw	a4,-120(a4) # 20001f88 <bk_0x42002004>
10004584:	c3d8                	sw	a4,4(a5)
10004586:	200027b7          	lui	a5,0x20002
1000458a:	f847a703          	lw	a4,-124(a5) # 20001f84 <bk_0x40080104>
1000458e:	400807b7          	lui	a5,0x40080
10004592:	10e7a223          	sw	a4,260(a5) # 40080104 <__StackTop+0x2007c104>
10004596:	bfd1                	j	1000456a <omw_set_gpadc_busy+0x7c>

10004598 <omw_rf_set_tx_pwr_lvl>:
10004598:	200027b7          	lui	a5,0x20002
1000459c:	fb178783          	lb	a5,-79(a5) # 20001fb1 <g_rf_cfg+0x9>
100045a0:	953e                	add	a0,a0,a5
100045a2:	57a5                	li	a5,-23
100045a4:	00f55363          	bge	a0,a5,100045aa <omw_rf_set_tx_pwr_lvl+0x12>
100045a8:	5525                	li	a0,-23
100045aa:	47b5                	li	a5,13
100045ac:	00a7d363          	bge	a5,a0,100045b2 <omw_rf_set_tx_pwr_lvl+0x1a>
100045b0:	4535                	li	a0,13
100045b2:	01750793          	addi	a5,a0,23
100045b6:	0ff7f793          	zext.b	a5,a5
100045ba:	20002737          	lui	a4,0x20002
100045be:	faa74683          	lbu	a3,-86(a4) # 20001faa <g_rf_cfg+0x2>
100045c2:	01968593          	addi	a1,a3,25
100045c6:	0ff5f593          	zext.b	a1,a1
100045ca:	02100713          	li	a4,33
100045ce:	4601                	li	a2,0
100045d0:	00f77d63          	bgeu	a4,a5,100045ea <omw_rf_set_tx_pwr_lvl+0x52>
100045d4:	fde78713          	addi	a4,a5,-34
100045d8:	00171613          	slli	a2,a4,0x1
100045dc:	20000737          	lui	a4,0x20000
100045e0:	53070713          	addi	a4,a4,1328 # 20000530 <rf_pwr_lvl_map_1>
100045e4:	9732                	add	a4,a4,a2
100045e6:	00075603          	lhu	a2,0(a4)
100045ea:	00561713          	slli	a4,a2,0x5
100045ee:	80077713          	andi	a4,a4,-2048
100045f2:	03f67613          	andi	a2,a2,63
100045f6:	8e59                	or	a2,a2,a4
100045f8:	00168713          	addi	a4,a3,1
100045fc:	072e                	slli	a4,a4,0xb
100045fe:	06be                	slli	a3,a3,0xf
10004600:	8ecd                	or	a3,a3,a1
10004602:	8ed9                	or	a3,a3,a4
10004604:	00c68733          	add	a4,a3,a2
10004608:	00179693          	slli	a3,a5,0x1
1000460c:	200007b7          	lui	a5,0x20000
10004610:	4e478793          	addi	a5,a5,1252 # 200004e4 <rf_pwr_lvl_map_0>
10004614:	97b6                	add	a5,a5,a3
10004616:	0007d783          	lhu	a5,0(a5)
1000461a:	420026b7          	lui	a3,0x42002
1000461e:	08c6a583          	lw	a1,140(a3) # 4200208c <__StackTop+0x21ffe08c>
10004622:	03f7f613          	andi	a2,a5,63
10004626:	fffc0537          	lui	a0,0xfffc0
1000462a:	7c050513          	addi	a0,a0,1984 # fffc07c0 <__StackTop+0xdffbc7c0>
1000462e:	8de9                	and	a1,a1,a0
10004630:	8e4d                	or	a2,a2,a1
10004632:	0796                	slli	a5,a5,0x5
10004634:	8007f793          	andi	a5,a5,-2048
10004638:	8fd1                	or	a5,a5,a2
1000463a:	08f6a623          	sw	a5,140(a3)
1000463e:	469c                	lw	a5,8(a3)
10004640:	fff80637          	lui	a2,0xfff80
10004644:	7c060613          	addi	a2,a2,1984 # fff807c0 <__StackTop+0xdff7c7c0>
10004648:	8ff1                	and	a5,a5,a2
1000464a:	8fd9                	or	a5,a5,a4
1000464c:	c69c                	sw	a5,8(a3)
1000464e:	200007b7          	lui	a5,0x20000
10004652:	44c78793          	addi	a5,a5,1100 # 2000044c <rf_common_desc_tx_setfreq>
10004656:	00b75693          	srli	a3,a4,0xb
1000465a:	8abd                	andi	a3,a3,15
1000465c:	06ce                	slli	a3,a3,0x13
1000465e:	5bcc                	lw	a1,52(a5)
10004660:	ff010637          	lui	a2,0xff010
10004664:	167d                	addi	a2,a2,-1 # ff00ffff <__StackTop+0xdf00bfff>
10004666:	8df1                	and	a1,a1,a2
10004668:	8ecd                	or	a3,a3,a1
1000466a:	dbd4                	sw	a3,52(a5)
1000466c:	00f75693          	srli	a3,a4,0xf
10004670:	8a85                	andi	a3,a3,1
10004672:	06de                	slli	a3,a3,0x17
10004674:	5fcc                	lw	a1,60(a5)
10004676:	8df1                	and	a1,a1,a2
10004678:	8ecd                	or	a3,a3,a1
1000467a:	dfd4                	sw	a3,60(a5)
1000467c:	000706b7          	lui	a3,0x70
10004680:	8f75                	and	a4,a4,a3
10004682:	43f4                	lw	a3,68(a5)
10004684:	8e75                	and	a2,a2,a3
10004686:	8f51                	or	a4,a4,a2
10004688:	c3f8                	sw	a4,68(a5)
1000468a:	4501                	li	a0,0
1000468c:	8082                	ret

1000468e <PMU_OnChip_Init>:
1000468e:	1151                	addi	sp,sp,-12
10004690:	c406                	sw	ra,8(sp)
10004692:	21a5                	jal	10004afa <omw_rf_cal>
10004694:	400807b7          	lui	a5,0x40080
10004698:	1107a703          	lw	a4,272(a5) # 40080110 <__StackTop+0x2007c110>
1000469c:	00776713          	ori	a4,a4,7
100046a0:	10e7a823          	sw	a4,272(a5)
100046a4:	6725                	lui	a4,0x9
100046a6:	64270713          	addi	a4,a4,1602 # 9642 <dev_iic.c.a100b077+0x448>
100046aa:	d3b8                	sw	a4,96(a5)
100046ac:	6719                	lui	a4,0x6
100046ae:	bab70713          	addi	a4,a4,-1109 # 5bab <app_isr.c.9d9a2242+0x256>
100046b2:	10e7a623          	sw	a4,268(a5)
100046b6:	21290737          	lui	a4,0x21290
100046ba:	177d                	addi	a4,a4,-1 # 2128ffff <__StackTop+0x128bfff>
100046bc:	c798                	sw	a4,8(a5)
100046be:	1107a703          	lw	a4,272(a5)
100046c2:	ff0386b7          	lui	a3,0xff038
100046c6:	7ff68693          	addi	a3,a3,2047 # ff0387ff <__StackTop+0xdf0347ff>
100046ca:	8f75                	and	a4,a4,a3
100046cc:	00d046b7          	lui	a3,0xd04
100046d0:	8f55                	or	a4,a4,a3
100046d2:	10e7a823          	sw	a4,272(a5)
100046d6:	40a2                	lw	ra,8(sp)
100046d8:	0131                	addi	sp,sp,12
100046da:	8082                	ret

100046dc <Radio_OnChip_Set_Freq_Sw>:
100046dc:	0505                	addi	a0,a0,1
100046de:	4719                	li	a4,6
100046e0:	02e547b3          	div	a5,a0,a4
100046e4:	0c878793          	addi	a5,a5,200
100046e8:	07d2                	slli	a5,a5,0x14
100046ea:	02e56533          	rem	a0,a0,a4
100046ee:	0002b737          	lui	a4,0x2b
100046f2:	aaa70713          	addi	a4,a4,-1366 # 2aaaa <hal_clock.c.004ce809+0x11a0c>
100046f6:	02e50533          	mul	a0,a0,a4
100046fa:	8fc9                	or	a5,a5,a0
100046fc:	8385                	srli	a5,a5,0x1
100046fe:	80000737          	lui	a4,0x80000
10004702:	8fd9                	or	a5,a5,a4
10004704:	42001737          	lui	a4,0x42001
10004708:	d35c                	sw	a5,36(a4)
1000470a:	8082                	ret

1000470c <RF_OnChip_Init>:
1000470c:	fcc10113          	addi	sp,sp,-52
10004710:	d806                	sw	ra,48(sp)
10004712:	d622                	sw	s0,44(sp)
10004714:	d426                	sw	s1,40(sp)
10004716:	0fffd097          	auipc	ra,0xfffd
1000471a:	edc080e7          	jalr	-292(ra) # 200015f2 <RF_OnChip_Base_Init>
1000471e:	200025b7          	lui	a1,0x20002
10004722:	fa858593          	addi	a1,a1,-88 # 20001fa8 <g_rf_cfg>
10004726:	0025c703          	lbu	a4,2(a1)
1000472a:	20000537          	lui	a0,0x20000
1000472e:	3ac50513          	addi	a0,a0,940 # 200003ac <rf_common_desc_rftx_on>
10004732:	4154                	lw	a3,4(a0)
10004734:	ff0107b7          	lui	a5,0xff010
10004738:	17fd                	addi	a5,a5,-1 # ff00ffff <__StackTop+0xdf00bfff>
1000473a:	8efd                	and	a3,a3,a5
1000473c:	01970613          	addi	a2,a4,25 # 42001019 <__StackTop+0x21ffd019>
10004740:	0ff67613          	zext.b	a2,a2
10004744:	0642                	slli	a2,a2,0x10
10004746:	8ed1                	or	a3,a3,a2
10004748:	c154                	sw	a3,4(a0)
1000474a:	20000637          	lui	a2,0x20000
1000474e:	39c60613          	addi	a2,a2,924 # 2000039c <rf_common_desc_rftx_off>
10004752:	4254                	lw	a3,4(a2)
10004754:	8efd                	and	a3,a3,a5
10004756:	0055c503          	lbu	a0,5(a1)
1000475a:	0542                	slli	a0,a0,0x10
1000475c:	8ec9                	or	a3,a3,a0
1000475e:	c254                	sw	a3,4(a2)
10004760:	20000537          	lui	a0,0x20000
10004764:	44c50613          	addi	a2,a0,1100 # 2000044c <rf_common_desc_tx_setfreq>
10004768:	4674                	lw	a3,76(a2)
1000476a:	8efd                	and	a3,a3,a5
1000476c:	0065c303          	lbu	t1,6(a1)
10004770:	0342                	slli	t1,t1,0x10
10004772:	0066e6b3          	or	a3,a3,t1
10004776:	c674                	sw	a3,76(a2)
10004778:	00170393          	addi	t2,a4,1
1000477c:	0ff3f693          	zext.b	a3,t2
10004780:	03462303          	lw	t1,52(a2)
10004784:	00f37333          	and	t1,t1,a5
10004788:	00168293          	addi	t0,a3,1 # d04001 <__ROM_SIZE+0xcc4001>
1000478c:	02ce                	slli	t0,t0,0x13
1000478e:	00536333          	or	t1,t1,t0
10004792:	02662a23          	sw	t1,52(a2)
10004796:	03c62283          	lw	t0,60(a2)
1000479a:	00f2f2b3          	and	t0,t0,a5
1000479e:	01769413          	slli	s0,a3,0x17
100047a2:	00ff0337          	lui	t1,0xff0
100047a6:	00647433          	and	s0,s0,t1
100047aa:	0082e2b3          	or	t0,t0,s0
100047ae:	02562e23          	sw	t0,60(a2)
100047b2:	04462283          	lw	t0,68(a2)
100047b6:	00f2f2b3          	and	t0,t0,a5
100047ba:	8285                	srli	a3,a3,0x1
100047bc:	06c2                	slli	a3,a3,0x10
100047be:	00d2e6b3          	or	a3,t0,a3
100047c2:	c274                	sw	a3,68(a2)
100047c4:	200006b7          	lui	a3,0x20000
100047c8:	3bc68693          	addi	a3,a3,956 # 200003bc <rf_common_desc_rx_setfreq>
100047cc:	0346a283          	lw	t0,52(a3)
100047d0:	00f2f2b3          	and	t0,t0,a5
100047d4:	03ce                	slli	t2,t2,0x13
100047d6:	0072e2b3          	or	t0,t0,t2
100047da:	0256aa23          	sw	t0,52(a3)
100047de:	03c6a283          	lw	t0,60(a3)
100047e2:	00f2f2b3          	and	t0,t0,a5
100047e6:	01771393          	slli	t2,a4,0x17
100047ea:	0063f3b3          	and	t2,t2,t1
100047ee:	0072e2b3          	or	t0,t0,t2
100047f2:	0256ae23          	sw	t0,60(a3)
100047f6:	0446a283          	lw	t0,68(a3)
100047fa:	00f2f2b3          	and	t0,t0,a5
100047fe:	00175393          	srli	t2,a4,0x1
10004802:	03c2                	slli	t2,t2,0x10
10004804:	0072e2b3          	or	t0,t0,t2
10004808:	0456a223          	sw	t0,68(a3)
1000480c:	1779                	addi	a4,a4,-2
1000480e:	0ff77713          	zext.b	a4,a4
10004812:	200006b7          	lui	a3,0x20000
10004816:	37c68693          	addi	a3,a3,892 # 2000037c <rf_common_desc_rfrx_on>
1000481a:	00c6a283          	lw	t0,12(a3)
1000481e:	00f2f2b3          	and	t0,t0,a5
10004822:	01771393          	slli	t2,a4,0x17
10004826:	0063f3b3          	and	t2,t2,t1
1000482a:	0072e2b3          	or	t0,t0,t2
1000482e:	0056a623          	sw	t0,12(a3)
10004832:	0146a283          	lw	t0,20(a3)
10004836:	00f2f2b3          	and	t0,t0,a5
1000483a:	8305                	srli	a4,a4,0x1
1000483c:	0742                	slli	a4,a4,0x10
1000483e:	00e2e733          	or	a4,t0,a4
10004842:	cad8                	sw	a4,20(a3)
10004844:	0035c703          	lbu	a4,3(a1)
10004848:	200006b7          	lui	a3,0x20000
1000484c:	35c68693          	addi	a3,a3,860 # 2000035c <rf_common_desc_rfrx_off>
10004850:	42cc                	lw	a1,4(a3)
10004852:	8dfd                	and	a1,a1,a5
10004854:	01771293          	slli	t0,a4,0x17
10004858:	0062f333          	and	t1,t0,t1
1000485c:	0065e333          	or	t1,a1,t1
10004860:	0066a223          	sw	t1,4(a3)
10004864:	46cc                	lw	a1,12(a3)
10004866:	8fed                	and	a5,a5,a1
10004868:	8305                	srli	a4,a4,0x1
1000486a:	0742                	slli	a4,a4,0x10
1000486c:	8f5d                	or	a4,a4,a5
1000486e:	c6d8                	sw	a4,12(a3)
10004870:	42001737          	lui	a4,0x42001
10004874:	4b3c                	lw	a5,80(a4)
10004876:	0207e793          	ori	a5,a5,32
1000487a:	cb3c                	sw	a5,80(a4)
1000487c:	6785                	lui	a5,0x1
1000487e:	40778793          	addi	a5,a5,1031 # 1407 <__STACK_SIZE+0x1107>
10004882:	02f11223          	sh	a5,36(sp)
10004886:	02100793          	li	a5,33
1000488a:	02f10323          	sb	a5,38(sp)
1000488e:	420027b7          	lui	a5,0x42002
10004892:	60600713          	li	a4,1542
10004896:	cbd8                	sw	a4,20(a5)
10004898:	400006b7          	lui	a3,0x40000
1000489c:	1846a783          	lw	a5,388(a3) # 40000184 <__StackTop+0x1fffc184>
100048a0:	7701                	lui	a4,0xfffe0
100048a2:	8ff9                	and	a5,a5,a4
100048a4:	6741                	lui	a4,0x10
100048a6:	20070713          	addi	a4,a4,512 # 10200 <driver_gpio.c.c9fe5133+0x1c24>
100048aa:	8fd9                	or	a5,a5,a4
100048ac:	18f6a223          	sw	a5,388(a3)
100048b0:	8660b7b7          	lui	a5,0x8660b
100048b4:	53878793          	addi	a5,a5,1336 # 8660b538 <__StackTop+0x66607538>
100048b8:	c21c                	sw	a5,0(a2)
100048ba:	44c50513          	addi	a0,a0,1100
100048be:	0fffd097          	auipc	ra,0xfffd
100048c2:	a74080e7          	jalr	-1420(ra) # 20001332 <start_await_dma>
100048c6:	200027b7          	lui	a5,0x20002
100048ca:	f9478793          	addi	a5,a5,-108 # 20001f94 <g_hp>
100048ce:	cc3e                	sw	a5,24(sp)
100048d0:	105c                	addi	a5,sp,36
100048d2:	ce3e                	sw	a5,28(sp)
100048d4:	6785                	lui	a5,0x1
100048d6:	80078793          	addi	a5,a5,-2048 # 800 <__STACK_SIZE+0x500>
100048da:	d03e                	sw	a5,32(sp)
100048dc:	a29d                	j	10004a42 <RF_OnChip_Init+0x336>
100048de:	4789                	li	a5,2
100048e0:	4702                	lw	a4,0(sp)
100048e2:	12e7c463          	blt	a5,a4,10004a0a <RF_OnChip_Init+0x2fe>
100048e6:	47f2                	lw	a5,28(sp)
100048e8:	0007c503          	lbu	a0,0(a5)
100048ec:	3bc5                	jal	100046dc <Radio_OnChip_Set_Freq_Sw>
100048ee:	42002437          	lui	s0,0x42002
100048f2:	00042c23          	sw	zero,24(s0) # 42002018 <__StackTop+0x21ffe018>
100048f6:	4785                	li	a5,1
100048f8:	cc1c                	sw	a5,24(s0)
100048fa:	470d                	li	a4,3
100048fc:	cc18                	sw	a4,24(s0)
100048fe:	cc1c                	sw	a5,24(s0)
10004900:	0c800513          	li	a0,200
10004904:	0fffc097          	auipc	ra,0xfffc
10004908:	2a2080e7          	jalr	674(ra) # 20000ba6 <delay_us>
1000490c:	4c5c                	lw	a5,28(s0)
1000490e:	0002c737          	lui	a4,0x2c
10004912:	8fd9                	or	a5,a5,a4
10004914:	cc5c                	sw	a5,28(s0)
10004916:	67a5                	lui	a5,0x9
10004918:	80278793          	addi	a5,a5,-2046 # 8802 <dev_radar.c.ba7620c5+0x43>
1000491c:	0cf42a23          	sw	a5,212(s0)
10004920:	4c5c                	lw	a5,28(s0)
10004922:	83b9                	srli	a5,a5,0xe
10004924:	8b8d                	andi	a5,a5,3
10004926:	5702                	lw	a4,32(sp)
10004928:	00f714b3          	sll	s1,a4,a5
1000492c:	01049713          	slli	a4,s1,0x10
10004930:	8341                	srli	a4,a4,0x10
10004932:	19c00593          	li	a1,412
10004936:	c23a                	sw	a4,4(sp)
10004938:	853a                	mv	a0,a4
1000493a:	3e85                	jal	100044aa <rf_get_ad_pll_counter>
1000493c:	c42a                	sw	a0,8(sp)
1000493e:	26400593          	li	a1,612
10004942:	4512                	lw	a0,4(sp)
10004944:	369d                	jal	100044aa <rf_get_ad_pll_counter>
10004946:	4c5c                	lw	a5,28(s0)
10004948:	7701                	lui	a4,0xfffe0
1000494a:	177d                	addi	a4,a4,-1 # fffdffff <__StackTop+0xdffdbfff>
1000494c:	8ff9                	and	a5,a5,a4
1000494e:	cc5c                	sw	a5,28(s0)
10004950:	67a5                	lui	a5,0x9
10004952:	81978793          	addi	a5,a5,-2023 # 8819 <dev_radar.c.ba7620c5+0x5a>
10004956:	0cf42a23          	sw	a5,212(s0)
1000495a:	47a2                	lw	a5,8(sp)
1000495c:	8d1d                	sub	a0,a0,a5
1000495e:	00151793          	slli	a5,a0,0x1
10004962:	953e                	add	a0,a0,a5
10004964:	050a                	slli	a0,a0,0x2
10004966:	00549713          	slli	a4,s1,0x5
1000496a:	8f05                	sub	a4,a4,s1
1000496c:	070a                	slli	a4,a4,0x2
1000496e:	9726                	add	a4,a4,s1
10004970:	02a75733          	divu	a4,a4,a0
10004974:	4329                	li	t1,10
10004976:	026777b3          	remu	a5,a4,t1
1000497a:	0057b793          	sltiu	a5,a5,5
1000497e:	0017c793          	xori	a5,a5,1
10004982:	02675733          	divu	a4,a4,t1
10004986:	973e                	add	a4,a4,a5
10004988:	0ff77713          	zext.b	a4,a4
1000498c:	4462                	lw	s0,24(sp)
1000498e:	85a2                	mv	a1,s0
10004990:	00e40123          	sb	a4,2(s0)
10004994:	0fa00793          	li	a5,250
10004998:	02f487b3          	mul	a5,s1,a5
1000499c:	02a7d7b3          	divu	a5,a5,a0
100049a0:	0267f6b3          	remu	a3,a5,t1
100049a4:	0056b693          	sltiu	a3,a3,5
100049a8:	0016c693          	xori	a3,a3,1
100049ac:	0267d7b3          	divu	a5,a5,t1
100049b0:	97b6                	add	a5,a5,a3
100049b2:	0ff7f693          	zext.b	a3,a5
100049b6:	00d40023          	sb	a3,0(s0)
100049ba:	1f400793          	li	a5,500
100049be:	02f487b3          	mul	a5,s1,a5
100049c2:	02a7d7b3          	divu	a5,a5,a0
100049c6:	0267f633          	remu	a2,a5,t1
100049ca:	00563613          	sltiu	a2,a2,5
100049ce:	00164613          	xori	a2,a2,1
100049d2:	0267d7b3          	divu	a5,a5,t1
100049d6:	97b2                	add	a5,a5,a2
100049d8:	0ff7f793          	zext.b	a5,a5
100049dc:	00f400a3          	sb	a5,1(s0)
100049e0:	fc068613          	addi	a2,a3,-64
100049e4:	0ff67613          	zext.b	a2,a2
100049e8:	03f00513          	li	a0,63
100049ec:	eec569e3          	bltu	a0,a2,100048de <RF_OnChip_Init+0x1d2>
100049f0:	4632                	lw	a2,12(sp)
100049f2:	96b2                	add	a3,a3,a2
100049f4:	c636                	sw	a3,12(sp)
100049f6:	46c2                	lw	a3,16(sp)
100049f8:	97b6                	add	a5,a5,a3
100049fa:	c83e                	sw	a5,16(sp)
100049fc:	47d2                	lw	a5,20(sp)
100049fe:	97ba                	add	a5,a5,a4
10004a00:	ca3e                	sw	a5,20(sp)
10004a02:	4782                	lw	a5,0(sp)
10004a04:	0785                	addi	a5,a5,1
10004a06:	c03e                	sw	a5,0(sp)
10004a08:	bdd9                	j	100048de <RF_OnChip_Init+0x1d2>
10004a0a:	478d                	li	a5,3
10004a0c:	4732                	lw	a4,12(sp)
10004a0e:	02f75733          	divu	a4,a4,a5
10004a12:	00e58023          	sb	a4,0(a1)
10004a16:	4742                	lw	a4,16(sp)
10004a18:	02f75733          	divu	a4,a4,a5
10004a1c:	00e580a3          	sb	a4,1(a1)
10004a20:	4752                	lw	a4,20(sp)
10004a22:	02f757b3          	divu	a5,a4,a5
10004a26:	00f58123          	sb	a5,2(a1)
10004a2a:	47e2                	lw	a5,24(sp)
10004a2c:	078d                	addi	a5,a5,3
10004a2e:	cc3e                	sw	a5,24(sp)
10004a30:	4772                	lw	a4,28(sp)
10004a32:	0705                	addi	a4,a4,1
10004a34:	ce3a                	sw	a4,28(sp)
10004a36:	20002737          	lui	a4,0x20002
10004a3a:	f9d70713          	addi	a4,a4,-99 # 20001f9d <g_hp+0x9>
10004a3e:	00e78763          	beq	a5,a4,10004a4c <RF_OnChip_Init+0x340>
10004a42:	c002                	sw	zero,0(sp)
10004a44:	ca02                	sw	zero,20(sp)
10004a46:	c802                	sw	zero,16(sp)
10004a48:	c602                	sw	zero,12(sp)
10004a4a:	bd71                	j	100048e6 <RF_OnChip_Init+0x1da>
10004a4c:	20000537          	lui	a0,0x20000
10004a50:	39c50513          	addi	a0,a0,924 # 2000039c <rf_common_desc_rftx_off>
10004a54:	0fffd097          	auipc	ra,0xfffd
10004a58:	8de080e7          	jalr	-1826(ra) # 20001332 <start_await_dma>
10004a5c:	40000737          	lui	a4,0x40000
10004a60:	18472783          	lw	a5,388(a4) # 40000184 <__StackTop+0x1fffc184>
10004a64:	7681                	lui	a3,0xfffe0
10004a66:	8ff5                	and	a5,a5,a3
10004a68:	2007e793          	ori	a5,a5,512
10004a6c:	18f72223          	sw	a5,388(a4)
10004a70:	420027b7          	lui	a5,0x42002
10004a74:	471d                	li	a4,7
10004a76:	cbd8                	sw	a4,20(a5)
10004a78:	0fffd097          	auipc	ra,0xfffd
10004a7c:	86e080e7          	jalr	-1938(ra) # 200012e6 <trigger_gpadc_temp_sampling>
10004a80:	4529                	li	a0,10
10004a82:	0fffc097          	auipc	ra,0xfffc
10004a86:	124080e7          	jalr	292(ra) # 20000ba6 <delay_us>
10004a8a:	400407b7          	lui	a5,0x40040
10004a8e:	57f8                	lw	a4,108(a5)
10004a90:	200027b7          	lui	a5,0x20002
10004a94:	fae78823          	sb	a4,-80(a5) # 20001fb0 <g_rf_cfg+0x8>
10004a98:	2829                	jal	10004ab2 <disable_gpadc>
10004a9a:	0fffd097          	auipc	ra,0xfffd
10004a9e:	c12080e7          	jalr	-1006(ra) # 200016ac <RF_OnChip_Cali_Cfg>
10004aa2:	4501                	li	a0,0
10004aa4:	3cd5                	jal	10004598 <omw_rf_set_tx_pwr_lvl>
10004aa6:	50c2                	lw	ra,48(sp)
10004aa8:	5432                	lw	s0,44(sp)
10004aaa:	54a2                	lw	s1,40(sp)
10004aac:	03410113          	addi	sp,sp,52
10004ab0:	8082                	ret

10004ab2 <disable_gpadc>:
10004ab2:	420027b7          	lui	a5,0x42002
10004ab6:	0e87a703          	lw	a4,232(a5) # 420020e8 <__StackTop+0x21ffe0e8>
10004aba:	9b79                	andi	a4,a4,-2
10004abc:	0ee7a423          	sw	a4,232(a5)
10004ac0:	40040737          	lui	a4,0x40040
10004ac4:	00072023          	sw	zero,0(a4) # 40040000 <__StackTop+0x2003c000>
10004ac8:	43d8                	lw	a4,4(a5)
10004aca:	9b79                	andi	a4,a4,-2
10004acc:	c3d8                	sw	a4,4(a5)
10004ace:	8082                	ret

10004ad0 <get_vtrim>:
10004ad0:	c609                	beqz	a2,10004ada <get_vtrim+0xa>
10004ad2:	479d                	li	a5,7
10004ad4:	00a7d363          	bge	a5,a0,10004ada <get_vtrim+0xa>
10004ad8:	1541                	addi	a0,a0,-16
10004ada:	952e                	add	a0,a0,a1
10004adc:	00c54663          	blt	a0,a2,10004ae8 <get_vtrim+0x18>
10004ae0:	063d                	addi	a2,a2,15
10004ae2:	00c55363          	bge	a0,a2,10004ae8 <get_vtrim+0x18>
10004ae6:	862a                	mv	a2,a0
10004ae8:	0641                	addi	a2,a2,16
10004aea:	41f65513          	srai	a0,a2,0x1f
10004aee:	8171                	srli	a0,a0,0x1c
10004af0:	962a                	add	a2,a2,a0
10004af2:	8a3d                	andi	a2,a2,15
10004af4:	40a60533          	sub	a0,a2,a0
10004af8:	8082                	ret

10004afa <omw_rf_cal>:
10004afa:	1131                	addi	sp,sp,-20
10004afc:	c806                	sw	ra,16(sp)
10004afe:	c622                	sw	s0,12(sp)
10004b00:	c426                	sw	s1,8(sp)
10004b02:	200027b7          	lui	a5,0x20002
10004b06:	e477c703          	lbu	a4,-441(a5) # 20001e47 <g_otp_cfg+0x2f>
10004b0a:	8b3d                	andi	a4,a4,15
10004b0c:	479d                	li	a5,7
10004b0e:	0ee7fb63          	bgeu	a5,a4,10004c04 <omw_rf_cal+0x10a>
10004b12:	ff070793          	addi	a5,a4,-16
10004b16:	0ff7f693          	zext.b	a3,a5
10004b1a:	200025b7          	lui	a1,0x20002
10004b1e:	fa858593          	addi	a1,a1,-88 # 20001fa8 <g_rf_cfg>
10004b22:	00f585a3          	sb	a5,11(a1)
10004b26:	1755                	addi	a4,a4,-11
10004b28:	0ff77613          	zext.b	a2,a4
10004b2c:	00c581a3          	sb	a2,3(a1)
10004b30:	0f000713          	li	a4,240
10004b34:	0ec77463          	bgeu	a4,a2,10004c1c <omw_rf_cal+0x122>
10004b38:	4701                	li	a4,0
10004b3a:	20002637          	lui	a2,0x20002
10004b3e:	fae60523          	sb	a4,-86(a2) # 20001faa <g_rf_cfg+0x2>
10004b42:	00378713          	addi	a4,a5,3
10004b46:	0706                	slli	a4,a4,0x1
10004b48:	0ff77713          	zext.b	a4,a4
10004b4c:	0f000613          	li	a2,240
10004b50:	4581                	li	a1,0
10004b52:	00e66963          	bltu	a2,a4,10004b64 <omw_rf_cal+0x6a>
10004b56:	85ba                	mv	a1,a4
10004b58:	467d                	li	a2,31
10004b5a:	00e67363          	bgeu	a2,a4,10004b60 <omw_rf_cal+0x66>
10004b5e:	45fd                	li	a1,31
10004b60:	0ff5f593          	zext.b	a1,a1
10004b64:	20002637          	lui	a2,0x20002
10004b68:	fa860613          	addi	a2,a2,-88 # 20001fa8 <g_rf_cfg>
10004b6c:	00b60223          	sb	a1,4(a2)
10004b70:	00169713          	slli	a4,a3,0x1
10004b74:	0ff77713          	zext.b	a4,a4
10004b78:	00770693          	addi	a3,a4,7
10004b7c:	00d602a3          	sb	a3,5(a2)
10004b80:	07b1                	addi	a5,a5,12
10004b82:	0786                	slli	a5,a5,0x1
10004b84:	00f60323          	sb	a5,6(a2)
10004b88:	0715                	addi	a4,a4,5
10004b8a:	00e603a3          	sb	a4,7(a2)
10004b8e:	200027b7          	lui	a5,0x20002
10004b92:	e447a783          	lw	a5,-444(a5) # 20001e44 <g_otp_cfg+0x2c>
10004b96:	83d1                	srli	a5,a5,0x14
10004b98:	8bbd                	andi	a5,a5,15
10004b9a:	471d                	li	a4,7
10004b9c:	08f77863          	bgeu	a4,a5,10004c2c <omw_rf_cal+0x132>
10004ba0:	17c1                	addi	a5,a5,-16
10004ba2:	01879493          	slli	s1,a5,0x18
10004ba6:	84e1                	srai	s1,s1,0x18
10004ba8:	20002437          	lui	s0,0x20002
10004bac:	fa840413          	addi	s0,s0,-88 # 20001fa8 <g_rf_cfg>
10004bb0:	00940523          	sb	s1,10(s0)
10004bb4:	200027b7          	lui	a5,0x20002
10004bb8:	e1878793          	addi	a5,a5,-488 # 20001e18 <g_otp_cfg>
10004bbc:	c03e                	sw	a5,0(sp)
10004bbe:	4398                	lw	a4,0(a5)
10004bc0:	4601                	li	a2,0
10004bc2:	85a6                	mv	a1,s1
10004bc4:	c23a                	sw	a4,4(sp)
10004bc6:	00f77513          	andi	a0,a4,15
10004bca:	3719                	jal	10004ad0 <get_vtrim>
10004bcc:	00a40023          	sb	a0,0(s0)
10004bd0:	4712                	lw	a4,4(sp)
10004bd2:	01075513          	srli	a0,a4,0x10
10004bd6:	5661                	li	a2,-8
10004bd8:	85a6                	mv	a1,s1
10004bda:	893d                	andi	a0,a0,15
10004bdc:	3dd5                	jal	10004ad0 <get_vtrim>
10004bde:	00a400a3          	sb	a0,1(s0)
10004be2:	478d                	li	a5,3
10004be4:	00f404a3          	sb	a5,9(s0)
10004be8:	4782                	lw	a5,0(sp)
10004bea:	5bd0                	lw	a2,52(a5)
10004bec:	0652                	slli	a2,a2,0x14
10004bee:	8251                	srli	a2,a2,0x14
10004bf0:	100067b7          	lui	a5,0x10006
10004bf4:	8e478793          	addi	a5,a5,-1820 # 100058e4 <rssi_thresholds>
10004bf8:	00c78593          	addi	a1,a5,12
10004bfc:	4501                	li	a0,0
10004bfe:	470d                	li	a4,3
10004c00:	4305                	li	t1,1
10004c02:	a825                	j	10004c3a <omw_rf_cal+0x140>
10004c04:	200025b7          	lui	a1,0x20002
10004c08:	fa858593          	addi	a1,a1,-88 # 20001fa8 <g_rf_cfg>
10004c0c:	00e585a3          	sb	a4,11(a1)
10004c10:	87ba                	mv	a5,a4
10004c12:	86ba                	mv	a3,a4
10004c14:	00570613          	addi	a2,a4,5
10004c18:	00c581a3          	sb	a2,3(a1)
10004c1c:	8732                	mv	a4,a2
10004c1e:	45bd                	li	a1,15
10004c20:	00c5f363          	bgeu	a1,a2,10004c26 <omw_rf_cal+0x12c>
10004c24:	473d                	li	a4,15
10004c26:	0ff77713          	zext.b	a4,a4
10004c2a:	bf01                	j	10004b3a <omw_rf_cal+0x40>
10004c2c:	01879493          	slli	s1,a5,0x18
10004c30:	84e1                	srai	s1,s1,0x18
10004c32:	bf9d                	j	10004ba8 <omw_rf_cal+0xae>
10004c34:	0789                	addi	a5,a5,2
10004c36:	00b78b63          	beq	a5,a1,10004c4c <omw_rf_cal+0x152>
10004c3a:	0007d683          	lhu	a3,0(a5)
10004c3e:	fed64be3          	blt	a2,a3,10004c34 <omw_rf_cal+0x13a>
10004c42:	177d                	addi	a4,a4,-1
10004c44:	0762                	slli	a4,a4,0x18
10004c46:	8761                	srai	a4,a4,0x18
10004c48:	851a                	mv	a0,t1
10004c4a:	b7ed                	j	10004c34 <omw_rf_cal+0x13a>
10004c4c:	c509                	beqz	a0,10004c56 <omw_rf_cal+0x15c>
10004c4e:	200027b7          	lui	a5,0x20002
10004c52:	fae788a3          	sb	a4,-79(a5) # 20001fb1 <g_rf_cfg+0x9>
10004c56:	40c2                	lw	ra,16(sp)
10004c58:	4432                	lw	s0,12(sp)
10004c5a:	44a2                	lw	s1,8(sp)
10004c5c:	0151                	addi	sp,sp,20
10004c5e:	8082                	ret

10004c60 <rf_private_2g4_channel_width>:
10004c60:	87aa                	mv	a5,a0
10004c62:	4709                	li	a4,2
10004c64:	00e50d63          	beq	a0,a4,10004c7e <rf_private_2g4_channel_width+0x1e>
10004c68:	470d                	li	a4,3
10004c6a:	4505                	li	a0,1
10004c6c:	00e78663          	beq	a5,a4,10004c78 <rf_private_2g4_channel_width+0x18>
10004c70:	4705                	li	a4,1
10004c72:	4501                	li	a0,0
10004c74:	00e78363          	beq	a5,a4,10004c7a <rf_private_2g4_channel_width+0x1a>
10004c78:	8082                	ret
10004c7a:	4551                	li	a0,20
10004c7c:	8082                	ret
10004c7e:	4515                	li	a0,5
10004c80:	bfe5                	j	10004c78 <rf_private_2g4_channel_width+0x18>

10004c82 <rf_private_2g4_white_init>:
10004c82:	4789                	li	a5,2
10004c84:	08f50563          	beq	a0,a5,10004d0e <rf_private_2g4_white_init+0x8c>
10004c88:	02a7e663          	bltu	a5,a0,10004cb4 <rf_private_2g4_white_init+0x32>
10004c8c:	04050d63          	beqz	a0,10004ce6 <rf_private_2g4_white_init+0x64>
10004c90:	47cd                	li	a5,19
10004c92:	02500513          	li	a0,37
10004c96:	04f58563          	beq	a1,a5,10004ce0 <rf_private_2g4_white_init+0x5e>
10004c9a:	47fd                	li	a5,31
10004c9c:	02600513          	li	a0,38
10004ca0:	04f58063          	beq	a1,a5,10004ce0 <rf_private_2g4_white_init+0x5e>
10004ca4:	03a00793          	li	a5,58
10004ca8:	02700513          	li	a0,39
10004cac:	02f58a63          	beq	a1,a5,10004ce0 <rf_private_2g4_white_init+0x5e>
10004cb0:	852e                	mv	a0,a1
10004cb2:	8082                	ret
10004cb4:	478d                	li	a5,3
10004cb6:	02f51663          	bne	a0,a5,10004ce2 <rf_private_2g4_white_init+0x60>
10004cba:	17c00793          	li	a5,380
10004cbe:	02500513          	li	a0,37
10004cc2:	00f58f63          	beq	a1,a5,10004ce0 <rf_private_2g4_white_init+0x5e>
10004cc6:	26c00793          	li	a5,620
10004cca:	02600513          	li	a0,38
10004cce:	00f58963          	beq	a1,a5,10004ce0 <rf_private_2g4_white_init+0x5e>
10004cd2:	48800793          	li	a5,1160
10004cd6:	02700513          	li	a0,39
10004cda:	00f58363          	beq	a1,a5,10004ce0 <rf_private_2g4_white_init+0x5e>
10004cde:	852e                	mv	a0,a1
10004ce0:	8082                	ret
10004ce2:	4501                	li	a0,0
10004ce4:	8082                	ret
10004ce6:	02600793          	li	a5,38
10004cea:	02500513          	li	a0,37
10004cee:	fef589e3          	beq	a1,a5,10004ce0 <rf_private_2g4_white_init+0x5e>
10004cf2:	03e00793          	li	a5,62
10004cf6:	02600513          	li	a0,38
10004cfa:	fef583e3          	beq	a1,a5,10004ce0 <rf_private_2g4_white_init+0x5e>
10004cfe:	07400793          	li	a5,116
10004d02:	02700513          	li	a0,39
10004d06:	fcf58de3          	beq	a1,a5,10004ce0 <rf_private_2g4_white_init+0x5e>
10004d0a:	852e                	mv	a0,a1
10004d0c:	8082                	ret
10004d0e:	04c00793          	li	a5,76
10004d12:	02500513          	li	a0,37
10004d16:	fcf585e3          	beq	a1,a5,10004ce0 <rf_private_2g4_white_init+0x5e>
10004d1a:	07c00793          	li	a5,124
10004d1e:	02600513          	li	a0,38
10004d22:	faf58fe3          	beq	a1,a5,10004ce0 <rf_private_2g4_white_init+0x5e>
10004d26:	0e800793          	li	a5,232
10004d2a:	02700513          	li	a0,39
10004d2e:	faf589e3          	beq	a1,a5,10004ce0 <rf_private_2g4_white_init+0x5e>
10004d32:	852e                	mv	a0,a1
10004d34:	8082                	ret

10004d36 <rf_private_2g4_tx_data>:
10004d36:	1121                	addi	sp,sp,-24
10004d38:	ca06                	sw	ra,20(sp)
10004d3a:	c822                	sw	s0,16(sp)
10004d3c:	c626                	sw	s1,12(sp)
10004d3e:	c22a                	sw	a0,4(sp)
10004d40:	c42e                	sw	a1,8(sp)
10004d42:	84b2                	mv	s1,a2
10004d44:	200027b7          	lui	a5,0x20002
10004d48:	fd07a783          	lw	a5,-48(a5) # 20001fd0 <rf_2g4_para>
10004d4c:	0027c403          	lbu	s0,2(a5)
10004d50:	8522                	mv	a0,s0
10004d52:	3739                	jal	10004c60 <rf_private_2g4_channel_width>
10004d54:	052e                	slli	a0,a0,0xb
10004d56:	8d45                	or	a0,a0,s1
10004d58:	01051793          	slli	a5,a0,0x10
10004d5c:	83c1                	srli	a5,a5,0x10
10004d5e:	c03e                	sw	a5,0(sp)
10004d60:	85a6                	mv	a1,s1
10004d62:	8522                	mv	a0,s0
10004d64:	3f39                	jal	10004c82 <rf_private_2g4_white_init>
10004d66:	842a                	mv	s0,a0
10004d68:	200027b7          	lui	a5,0x20002
10004d6c:	fc97c783          	lbu	a5,-55(a5) # 20001fc9 <current_tx_rx_switch_flag>
10004d70:	0ff7f793          	zext.b	a5,a5
10004d74:	c7a5                	beqz	a5,10004ddc <rf_private_2g4_tx_data+0xa6>
10004d76:	20002737          	lui	a4,0x20002
10004d7a:	4785                	li	a5,1
10004d7c:	fcf704a3          	sb	a5,-55(a4) # 20001fc9 <current_tx_rx_switch_flag>
10004d80:	20002737          	lui	a4,0x20002
10004d84:	00070023          	sb	zero,0(a4) # 20002000 <rx_restart_flag>
10004d88:	20002737          	lui	a4,0x20002
10004d8c:	00f700a3          	sb	a5,1(a4) # 20002001 <tx_restart_flag>
10004d90:	200027b7          	lui	a5,0x20002
10004d94:	0027c783          	lbu	a5,2(a5) # 20002002 <tx_rx_cfg_mode>
10004d98:	0ff7f793          	zext.b	a5,a5
10004d9c:	eba9                	bnez	a5,10004dee <rf_private_2g4_tx_data+0xb8>
10004d9e:	4512                	lw	a0,4(sp)
10004da0:	00054703          	lbu	a4,0(a0)
10004da4:	200027b7          	lui	a5,0x20002
10004da8:	e8e78323          	sb	a4,-378(a5) # 20001e86 <rf_2g4_mgr+0x1e>
10004dac:	47a2                	lw	a5,8(sp)
10004dae:	ffe78593          	addi	a1,a5,-2
10004db2:	0ff47693          	zext.b	a3,s0
10004db6:	4602                	lw	a2,0(sp)
10004db8:	05c2                	slli	a1,a1,0x10
10004dba:	81c1                	srli	a1,a1,0x10
10004dbc:	0509                	addi	a0,a0,2
10004dbe:	0fffc097          	auipc	ra,0xfffc
10004dc2:	19a080e7          	jalr	410(ra) # 20000f58 <omw_svc_2g4_tx_data>
10004dc6:	1f400513          	li	a0,500
10004dca:	0fffc097          	auipc	ra,0xfffc
10004dce:	ddc080e7          	jalr	-548(ra) # 20000ba6 <delay_us>
10004dd2:	40d2                	lw	ra,20(sp)
10004dd4:	4442                	lw	s0,16(sp)
10004dd6:	44b2                	lw	s1,12(sp)
10004dd8:	0161                	addi	sp,sp,24
10004dda:	8082                	ret
10004ddc:	0fffc097          	auipc	ra,0xfffc
10004de0:	218080e7          	jalr	536(ra) # 20000ff4 <omw_svc_2g4_set_idle>
10004de4:	200027b7          	lui	a5,0x20002
10004de8:	000780a3          	sb	zero,1(a5) # 20002001 <tx_restart_flag>
10004dec:	b769                	j	10004d76 <rf_private_2g4_tx_data+0x40>
10004dee:	0ff47693          	zext.b	a3,s0
10004df2:	4602                	lw	a2,0(sp)
10004df4:	45a2                	lw	a1,8(sp)
10004df6:	4512                	lw	a0,4(sp)
10004df8:	0fffc097          	auipc	ra,0xfffc
10004dfc:	160080e7          	jalr	352(ra) # 20000f58 <omw_svc_2g4_tx_data>
10004e00:	b7d9                	j	10004dc6 <rf_private_2g4_tx_data+0x90>

10004e02 <rf_2g4_set_idle>:
10004e02:	1151                	addi	sp,sp,-12
10004e04:	c406                	sw	ra,8(sp)
10004e06:	30047073          	csrci	mstatus,8
10004e0a:	0fffc097          	auipc	ra,0xfffc
10004e0e:	1ea080e7          	jalr	490(ra) # 20000ff4 <omw_svc_2g4_set_idle>
10004e12:	30046073          	csrsi	mstatus,8
10004e16:	40a2                	lw	ra,8(sp)
10004e18:	0131                	addi	sp,sp,12
10004e1a:	8082                	ret

10004e1c <rf_private_2g4_rx_data>:
10004e1c:	1131                	addi	sp,sp,-20
10004e1e:	c806                	sw	ra,16(sp)
10004e20:	c622                	sw	s0,12(sp)
10004e22:	c426                	sw	s1,8(sp)
10004e24:	c22a                	sw	a0,4(sp)
10004e26:	c02e                	sw	a1,0(sp)
10004e28:	8432                	mv	s0,a2
10004e2a:	200027b7          	lui	a5,0x20002
10004e2e:	fd07a783          	lw	a5,-48(a5) # 20001fd0 <rf_2g4_para>
10004e32:	0027c483          	lbu	s1,2(a5)
10004e36:	200027b7          	lui	a5,0x20002
10004e3a:	000780a3          	sb	zero,1(a5) # 20002001 <tx_restart_flag>
10004e3e:	200027b7          	lui	a5,0x20002
10004e42:	fc97c783          	lbu	a5,-55(a5) # 20001fc9 <current_tx_rx_switch_flag>
10004e46:	0ff7f793          	zext.b	a5,a5
10004e4a:	4705                	li	a4,1
10004e4c:	08e78e63          	beq	a5,a4,10004ee8 <rf_private_2g4_rx_data+0xcc>
10004e50:	0ff47793          	zext.b	a5,s0
10004e54:	20002737          	lui	a4,0x20002
10004e58:	fcf70423          	sb	a5,-56(a4) # 20001fc8 <current_2g_4chl>
10004e5c:	200007b7          	lui	a5,0x20000
10004e60:	4702                	lw	a4,0(sp)
10004e62:	52e79c23          	sh	a4,1336(a5) # 20000538 <rf_2g4_rx_data_length>
10004e66:	200027b7          	lui	a5,0x20002
10004e6a:	fc0784a3          	sb	zero,-55(a5) # 20001fc9 <current_tx_rx_switch_flag>
10004e6e:	200027b7          	lui	a5,0x20002
10004e72:	0007c783          	lbu	a5,0(a5) # 20002000 <rx_restart_flag>
10004e76:	0ff7f793          	zext.b	a5,a5
10004e7a:	e3b5                	bnez	a5,10004ede <rf_private_2g4_rx_data+0xc2>
10004e7c:	8526                	mv	a0,s1
10004e7e:	33cd                	jal	10004c60 <rf_private_2g4_channel_width>
10004e80:	052e                	slli	a0,a0,0xb
10004e82:	8d41                	or	a0,a0,s0
10004e84:	01051793          	slli	a5,a0,0x10
10004e88:	83c1                	srli	a5,a5,0x10
10004e8a:	c03e                	sw	a5,0(sp)
10004e8c:	85a2                	mv	a1,s0
10004e8e:	8526                	mv	a0,s1
10004e90:	3bcd                	jal	10004c82 <rf_private_2g4_white_init>
10004e92:	200027b7          	lui	a5,0x20002
10004e96:	4712                	lw	a4,4(sp)
10004e98:	fce7a623          	sw	a4,-52(a5) # 20001fcc <ptr_rx_data>
10004e9c:	200027b7          	lui	a5,0x20002
10004ea0:	0027c783          	lbu	a5,2(a5) # 20002002 <tx_rx_cfg_mode>
10004ea4:	0ff7f793          	zext.b	a5,a5
10004ea8:	e7b1                	bnez	a5,10004ef4 <rf_private_2g4_rx_data+0xd8>
10004eaa:	200007b7          	lui	a5,0x20000
10004eae:	5387d583          	lhu	a1,1336(a5) # 20000538 <rf_2g4_rx_data_length>
10004eb2:	0ff57693          	zext.b	a3,a0
10004eb6:	4602                	lw	a2,0(sp)
10004eb8:	05c2                	slli	a1,a1,0x10
10004eba:	81c1                	srli	a1,a1,0x10
10004ebc:	00270513          	addi	a0,a4,2
10004ec0:	0fffc097          	auipc	ra,0xfffc
10004ec4:	006080e7          	jalr	6(ra) # 20000ec6 <omw_svc_2g4_rx_data>
10004ec8:	200027b7          	lui	a5,0x20002
10004ecc:	4705                	li	a4,1
10004ece:	e6878793          	addi	a5,a5,-408 # 20001e68 <rf_2g4_mgr>
10004ed2:	02e78fa3          	sb	a4,63(a5)
10004ed6:	200027b7          	lui	a5,0x20002
10004eda:	00e78023          	sb	a4,0(a5) # 20002000 <rx_restart_flag>
10004ede:	40c2                	lw	ra,16(sp)
10004ee0:	4432                	lw	s0,12(sp)
10004ee2:	44a2                	lw	s1,8(sp)
10004ee4:	0151                	addi	sp,sp,20
10004ee6:	8082                	ret
10004ee8:	3f29                	jal	10004e02 <rf_2g4_set_idle>
10004eea:	200027b7          	lui	a5,0x20002
10004eee:	00078023          	sb	zero,0(a5) # 20002000 <rx_restart_flag>
10004ef2:	bfb9                	j	10004e50 <rf_private_2g4_rx_data+0x34>
10004ef4:	200007b7          	lui	a5,0x20000
10004ef8:	5387d583          	lhu	a1,1336(a5) # 20000538 <rf_2g4_rx_data_length>
10004efc:	0ff57693          	zext.b	a3,a0
10004f00:	4602                	lw	a2,0(sp)
10004f02:	05c2                	slli	a1,a1,0x10
10004f04:	81c1                	srli	a1,a1,0x10
10004f06:	4512                	lw	a0,4(sp)
10004f08:	0fffc097          	auipc	ra,0xfffc
10004f0c:	fbe080e7          	jalr	-66(ra) # 20000ec6 <omw_svc_2g4_rx_data>
10004f10:	bf65                	j	10004ec8 <rf_private_2g4_rx_data+0xac>

10004f12 <rf_private2g4_rx_start>:
10004f12:	200027b7          	lui	a5,0x20002
10004f16:	fcc7a783          	lw	a5,-52(a5) # 20001fcc <ptr_rx_data>
10004f1a:	e391                	bnez	a5,10004f1e <rf_private2g4_rx_start+0xc>
10004f1c:	8082                	ret
10004f1e:	1151                	addi	sp,sp,-12
10004f20:	c406                	sw	ra,8(sp)
10004f22:	862a                	mv	a2,a0
10004f24:	200027b7          	lui	a5,0x20002
10004f28:	fcc7a503          	lw	a0,-52(a5) # 20001fcc <ptr_rx_data>
10004f2c:	200007b7          	lui	a5,0x20000
10004f30:	5387d583          	lhu	a1,1336(a5) # 20000538 <rf_2g4_rx_data_length>
10004f34:	05c2                	slli	a1,a1,0x10
10004f36:	81c1                	srli	a1,a1,0x10
10004f38:	35d5                	jal	10004e1c <rf_private_2g4_rx_data>
10004f3a:	40a2                	lw	ra,8(sp)
10004f3c:	0131                	addi	sp,sp,12
10004f3e:	8082                	ret

10004f40 <rf_2g4_txrx_is_idle>:
10004f40:	1151                	addi	sp,sp,-12
10004f42:	c406                	sw	ra,8(sp)
10004f44:	0fffc097          	auipc	ra,0xfffc
10004f48:	d6c080e7          	jalr	-660(ra) # 20000cb0 <omw_svc_24g_is_txrx_idle>
10004f4c:	40a2                	lw	ra,8(sp)
10004f4e:	0131                	addi	sp,sp,12
10004f50:	8082                	ret

10004f52 <rf_2g4_set_tx_power>:
10004f52:	01950713          	addi	a4,a0,25
10004f56:	02500793          	li	a5,37
10004f5a:	00e7f363          	bgeu	a5,a4,10004f60 <rf_2g4_set_tx_power+0xe>
10004f5e:	8082                	ret
10004f60:	1151                	addi	sp,sp,-12
10004f62:	c406                	sw	ra,8(sp)
10004f64:	c222                	sw	s0,4(sp)
10004f66:	842a                	mv	s0,a0
10004f68:	e30ff0ef          	jal	10004598 <omw_rf_set_tx_pwr_lvl>
10004f6c:	200027b7          	lui	a5,0x20002
10004f70:	fe87ae23          	sw	s0,-4(a5) # 20001ffc <rf_current_power>
10004f74:	40a2                	lw	ra,8(sp)
10004f76:	4412                	lw	s0,4(sp)
10004f78:	0131                	addi	sp,sp,12
10004f7a:	8082                	ret

10004f7c <is_gpadc_ilde>:
10004f7c:	1151                	addi	sp,sp,-12
10004f7e:	c406                	sw	ra,8(sp)
10004f80:	4505                	li	a0,1
10004f82:	d6cff0ef          	jal	100044ee <omw_set_gpadc_busy>
10004f86:	40a2                	lw	ra,8(sp)
10004f88:	0131                	addi	sp,sp,12
10004f8a:	8082                	ret

10004f8c <set_gpadc_idle>:
10004f8c:	1151                	addi	sp,sp,-12
10004f8e:	c406                	sw	ra,8(sp)
10004f90:	4501                	li	a0,0
10004f92:	d5cff0ef          	jal	100044ee <omw_set_gpadc_busy>
10004f96:	40a2                	lw	ra,8(sp)
10004f98:	0131                	addi	sp,sp,12
10004f9a:	8082                	ret

10004f9c <omw_svc_2g4_en_whiten_tx>:
10004f9c:	8082                	ret

10004f9e <omw_svc_2g4_en_whiten_rx>:
10004f9e:	8082                	ret

10004fa0 <rf_private_2g4_init>:
10004fa0:	1151                	addi	sp,sp,-12
10004fa2:	c406                	sw	ra,8(sp)
10004fa4:	c222                	sw	s0,4(sp)
10004fa6:	842a                	mv	s0,a0
10004fa8:	30047073          	csrci	mstatus,8
10004fac:	c6cff0ef          	jal	10004418 <omw_rf_init>
10004fb0:	20002737          	lui	a4,0x20002
10004fb4:	200027b7          	lui	a5,0x20002
10004fb8:	fd478793          	addi	a5,a5,-44 # 20001fd4 <rf_2g4_rx_data_buf>
10004fbc:	e6f72223          	sw	a5,-412(a4) # 20001e64 <rf_2g4_fifo>
10004fc0:	20002737          	lui	a4,0x20002
10004fc4:	200027b7          	lui	a5,0x20002
10004fc8:	e6878793          	addi	a5,a5,-408 # 20001e68 <rf_2g4_mgr>
10004fcc:	fcf72823          	sw	a5,-48(a4) # 20001fd0 <rf_2g4_para>
10004fd0:	8522                	mv	a0,s0
10004fd2:	c0eff0ef          	jal	100043e0 <omw_svc_2g4_init>
10004fd6:	4501                	li	a0,0
10004fd8:	dc0ff0ef          	jal	10004598 <omw_rf_set_tx_pwr_lvl>
10004fdc:	9aaff0ef          	jal	10004186 <RF_2G4_PrepareStart>
10004fe0:	fc5fe0ef          	jal	10003fa4 <RF_2G4_UpdateDesc_TxPkt>
10004fe4:	ab6ff0ef          	jal	1000429a <RF_2G4_UpdateDesc_RxPkt>
10004fe8:	400807b7          	lui	a5,0x40080
10004fec:	07a00713          	li	a4,122
10004ff0:	c398                	sw	a4,0(a5)
10004ff2:	00f44503          	lbu	a0,15(s0)
10004ff6:	3765                	jal	10004f9e <omw_svc_2g4_en_whiten_rx>
10004ff8:	00f44503          	lbu	a0,15(s0)
10004ffc:	3745                	jal	10004f9c <omw_svc_2g4_en_whiten_tx>
10004ffe:	01c44783          	lbu	a5,28(s0)
10005002:	cf8d                	beqz	a5,1000503c <rf_private_2g4_init+0x9c>
10005004:	200027b7          	lui	a5,0x20002
10005008:	00078123          	sb	zero,2(a5) # 20002002 <tx_rx_cfg_mode>
1000500c:	200027b7          	lui	a5,0x20002
10005010:	e6878793          	addi	a5,a5,-408 # 20001e68 <rf_2g4_mgr>
10005014:	02078fa3          	sb	zero,63(a5)
10005018:	200027b7          	lui	a5,0x20002
1000501c:	fc0784a3          	sb	zero,-55(a5) # 20001fc9 <current_tx_rx_switch_flag>
10005020:	200027b7          	lui	a5,0x20002
10005024:	00078023          	sb	zero,0(a5) # 20002000 <rx_restart_flag>
10005028:	200027b7          	lui	a5,0x20002
1000502c:	000780a3          	sb	zero,1(a5) # 20002001 <tx_restart_flag>
10005030:	30046073          	csrsi	mstatus,8
10005034:	40a2                	lw	ra,8(sp)
10005036:	4412                	lw	s0,4(sp)
10005038:	0131                	addi	sp,sp,12
1000503a:	8082                	ret
1000503c:	200027b7          	lui	a5,0x20002
10005040:	4705                	li	a4,1
10005042:	00e78123          	sb	a4,2(a5) # 20002002 <tx_rx_cfg_mode>
10005046:	b7d9                	j	1000500c <rf_private_2g4_init+0x6c>

10005048 <memcpy>:
10005048:	832a                	mv	t1,a0
1000504a:	ca09                	beqz	a2,1000505c <memcpy+0x14>
1000504c:	0005c383          	lbu	t2,0(a1)
10005050:	00730023          	sb	t2,0(t1) # ff0000 <__ROM_SIZE+0xfb0000>
10005054:	167d                	addi	a2,a2,-1
10005056:	0305                	addi	t1,t1,1
10005058:	0585                	addi	a1,a1,1
1000505a:	fa6d                	bnez	a2,1000504c <memcpy+0x4>
1000505c:	8082                	ret

1000505e <memcmp>:
1000505e:	4701                	li	a4,0
10005060:	00e61463          	bne	a2,a4,10005068 <memcmp+0xa>
10005064:	4501                	li	a0,0
10005066:	8082                	ret
10005068:	00e507b3          	add	a5,a0,a4
1000506c:	0705                	addi	a4,a4,1
1000506e:	00e586b3          	add	a3,a1,a4
10005072:	0007c783          	lbu	a5,0(a5)
10005076:	fff6c683          	lbu	a3,-1(a3) # fffdffff <__StackTop+0xdffdbfff>
1000507a:	fed783e3          	beq	a5,a3,10005060 <memcmp+0x2>
1000507e:	40d78533          	sub	a0,a5,a3
10005082:	8082                	ret
10005084:	11f8                	addi	a4,sp,236
10005086:	1000                	addi	s0,sp,32
10005088:	1214                	addi	a3,sp,288
1000508a:	1000                	addi	s0,sp,32
1000508c:	122c                	addi	a1,sp,296
1000508e:	1000                	addi	s0,sp,32
10005090:	1422                	slli	s0,s0,0x28
10005092:	1000                	addi	s0,sp,32
10005094:	121c                	addi	a5,sp,288
10005096:	1000                	addi	s0,sp,32
10005098:	1224                	addi	s1,sp,296
1000509a:	1000                	addi	s0,sp,32
1000509c:	1252                	slli	tp,tp,0x34
1000509e:	1000                	addi	s0,sp,32
100050a0:	1422                	slli	s0,s0,0x28
100050a2:	1000                	addi	s0,sp,32
100050a4:	1272                	slli	tp,tp,0x3c
100050a6:	1000                	addi	s0,sp,32
100050a8:	1282                	slli	t0,t0,0x20
100050aa:	1000                	addi	s0,sp,32
100050ac:	12b4                	addi	a3,sp,360
100050ae:	1000                	addi	s0,sp,32
100050b0:	12be                	slli	t0,t0,0x2f
100050b2:	1000                	addi	s0,sp,32
100050b4:	128e                	slli	t0,t0,0x23
100050b6:	1000                	addi	s0,sp,32
100050b8:	129a                	slli	t0,t0,0x26
100050ba:	1000                	addi	s0,sp,32
100050bc:	12ca                	slli	t0,t0,0x32
100050be:	1000                	addi	s0,sp,32
100050c0:	12d2                	slli	t0,t0,0x34
100050c2:	1000                	addi	s0,sp,32
100050c4:	12da                	slli	t0,t0,0x36
100050c6:	1000                	addi	s0,sp,32
100050c8:	1304                	addi	s1,sp,416
100050ca:	1000                	addi	s0,sp,32
100050cc:	1376                	slli	t1,t1,0x3d
100050ce:	1000                	addi	s0,sp,32
100050d0:	1386                	slli	t2,t2,0x21
100050d2:	1000                	addi	s0,sp,32
100050d4:	132a                	slli	t1,t1,0x2a
100050d6:	1000                	addi	s0,sp,32
100050d8:	1350                	addi	a2,sp,420
100050da:	1000                	addi	s0,sp,32
100050dc:	1392                	slli	t2,t2,0x24
100050de:	1000                	addi	s0,sp,32
100050e0:	139e                	slli	t2,t2,0x27
100050e2:	1000                	addi	s0,sp,32
100050e4:	1422                	slli	s0,s0,0x28
100050e6:	1000                	addi	s0,sp,32
100050e8:	1422                	slli	s0,s0,0x28
100050ea:	1000                	addi	s0,sp,32
100050ec:	1422                	slli	s0,s0,0x28
100050ee:	1000                	addi	s0,sp,32
100050f0:	1422                	slli	s0,s0,0x28
100050f2:	1000                	addi	s0,sp,32
100050f4:	13a8                	addi	a0,sp,488
100050f6:	1000                	addi	s0,sp,32
100050f8:	13be                	slli	t2,t2,0x2f
100050fa:	1000                	addi	s0,sp,32
100050fc:	13d2                	slli	t2,t2,0x34
100050fe:	1000                	addi	s0,sp,32
10005100:	13ee                	slli	t2,t2,0x3b
10005102:	1000                	addi	s0,sp,32
10005104:	178a                	slli	a5,a5,0x22
10005106:	1000                	addi	s0,sp,32
10005108:	17a2                	slli	a5,a5,0x28
1000510a:	1000                	addi	s0,sp,32
1000510c:	1894                	addi	a3,sp,112
1000510e:	1000                	addi	s0,sp,32
10005110:	1894                	addi	a3,sp,112
10005112:	1000                	addi	s0,sp,32
10005114:	1894                	addi	a3,sp,112
10005116:	1000                	addi	s0,sp,32
10005118:	1894                	addi	a3,sp,112
1000511a:	1000                	addi	s0,sp,32
1000511c:	1894                	addi	a3,sp,112
1000511e:	1000                	addi	s0,sp,32
10005120:	1894                	addi	a3,sp,112
10005122:	1000                	addi	s0,sp,32
10005124:	1894                	addi	a3,sp,112
10005126:	1000                	addi	s0,sp,32
10005128:	1786                	slli	a5,a5,0x21
1000512a:	1000                	addi	s0,sp,32
1000512c:	1894                	addi	a3,sp,112
1000512e:	1000                	addi	s0,sp,32
10005130:	1894                	addi	a3,sp,112
10005132:	1000                	addi	s0,sp,32
10005134:	1894                	addi	a3,sp,112
10005136:	1000                	addi	s0,sp,32
10005138:	1806                	slli	a6,a6,0x21
1000513a:	1000                	addi	s0,sp,32
1000513c:	1894                	addi	a3,sp,112
1000513e:	1000                	addi	s0,sp,32
10005140:	1894                	addi	a3,sp,112
10005142:	1000                	addi	s0,sp,32
10005144:	17b6                	slli	a5,a5,0x2d
10005146:	1000                	addi	s0,sp,32
10005148:	1894                	addi	a3,sp,112
1000514a:	1000                	addi	s0,sp,32
1000514c:	17fc                	addi	a5,sp,1004
1000514e:	1000                	addi	s0,sp,32
10005150:	1894                	addi	a3,sp,112
10005152:	1000                	addi	s0,sp,32
10005154:	1894                	addi	a3,sp,112
10005156:	1000                	addi	s0,sp,32
10005158:	1806                	slli	a6,a6,0x21
1000515a:	1000                	addi	s0,sp,32
1000515c:	1894                	addi	a3,sp,112
1000515e:	1000                	addi	s0,sp,32
10005160:	17a2                	slli	a5,a5,0x28
10005162:	1000                	addi	s0,sp,32

10005164 <x100.1>:
10005164:	0fa0 0000 0dac 0000 0bb8 0000 09c4 0000     ................
10005174:	07d0 0000 0640 0000                         ....@...

1000517c <gpadc_batvoltoffset>:
1000517c:	01f7 0504 0807 0608 0406 0002 feff 00fd     ................

1000518c <gpadc_voltoffset>:
1000518c:	fcf9 fffd ffff 0000 0101 0101 0001 f2ff     ................
1000519c:	f9f6 fefc feff 00ff 0100 0201 0202 f8f2     ................
100051ac:	fcf9 fefd 00ff 0000 0001 0100 f201 faf7     ................
100051bc:	fdfc fefe ffff 0100 0101 0000 f7f3 fcf9     ................
100051cc:	fefd 00ff 0000 0100 0101 f501 fbf9 fefc     ................
100051dc:	fffe ffff 00ff 0000 0000 faf7 fefc fffe     ................
100051ec:	fffe 00ff ffff 00ff fb00 fdfc fefd feff     ................
100051fc:	fffe ff00 ffff 0000 0001 00ff 0000 0000     ................
1000520c:	0100 0000 0100 0601 0405 0302 0202 0301     ................
1000521c:	0203 0102 0201 0807 0507 0204 0102 0202     ................
1000522c:	0102 0001 0301 0a0a 0508 0304 0202 0202     ................
1000523c:	0102 0100 0600 0909 0609 0304 0202 0102     ................
1000524c:	0101 ff01 0704 0a0a 0708 0404 0303 0101     ................
1000525c:	0100 03fc 0806 0a0a 0708 0405 0203 0102     ................
1000526c:	fc02 0401 0a07 0b0a 0709 0406 0304 0202     ................
1000527c:	fbf1 02ff 0607 0909 0607 0404 0304 ef01     ................
1000528c:	fbf7 0300 0504 0807 0507 0303 0102 f5ee     ................
1000529c:	fefb 0300 0504 0707 0407 0202 ee02 f6f2     ................
100052ac:	fffb 00fe 0302 0504 0204 0001 f2ee f9f5     ................
100052bc:	fefc ffff 0200 0303 0203 ee00 f5f2 faf6     ................
100052cc:	fffe 00ff 0102 0303 0002 f2ee f6f5 f9f7     ................
100052dc:	fcfb fefc fffe 0000 ee00 f5f2 f7f6 faf8     ................
100052ec:	fbfb fefe fffe 0000 f2ee f6f5 f8f7 faf8     ................
100052fc:	fbfa fdfd fefe eefe f5f2 f7f6 f8f8 fdfc     ................
1000530c:	00ff 0202 0202 f2ee f6f5 f8f7 fcf8 0100     ................
1000531c:	0100 0402 ee03 f5f2 f7f6 f8f8 00fc 0100     ................
1000532c:	0301 0204 f2ee f6f5 f8f7 fcf8 0000 0000     ................
1000533c:	0302 ee02 f5f2 f7f6 f8f8 00fc 0000 0201     ................
1000534c:	0202 f2ee f6f5 f8f7 fcf8 0000 0100 0202     ................
1000535c:	ee02 f5f2 f7f6 f8f8 00fc 0000 0201 0203     ................
1000536c:	f2ee f6f5 f8f7 fcf8 0000 0100 0302 0003     ................

1000537c <k_boot>:
1000537c:	ffff 03e8 0001 0384 02bc 0001 ffff 03e8     ................
1000538c:	0001 0000 07d0 0001                         ........

10005394 <k_ack>:
10005394:	0000 00c8 0000 0bb8 00c8 0000 0000 00c8     ................
100053a4:	0000 0bb8 00c8 0000 0000 00c8 0000 0000     ................
100053b4:	1bc4 2000 1c30 2000 1ce4 2000 1bec 2000     ... 0.. ... ... 
100053c4:	0000 2542 0102 1b06 0003 0001               ..B%........

100053d0 <k.0>:
100053d0:	643c 003d 2c46 0147 0048 0049 0145 e852     <d=.F,G.H.I.E.R.
100053e0:	0353 0000                                   S...

100053e4 <k_hold_code>:
100053e4:	0001 0000 07d0 0000 0002 0000 2710 0000     .............'..
100053f4:	0003 0000 4e20 0000 0004 0000 7530 0000     .... N......0u..
10005404:	0005 0000 ea60 0000 0006 0000 bf20 0002     ....`....... ...
10005414:	0007 0000 93e0 0004 0008 0000 27c0 0009     .............'..
10005424:	0009 0000 3a98 0000                         .....:..

1000542c <k_on_code>:
1000542c:	0001 0000 0032 0000 0002 0000 0064 0000     ....2.......d...

1000543c <k_stby_code>:
1000543c:	0001 0000 0000 0000 0002 0000 000a 0000     ................
1000544c:	0003 0000 0014 0000 0004 0000 001e 0000     ................

1000545c <k_sens_code>:
1000545c:	0001 0000 3880 0001 0002 0000 ea60 0000     .....8......`...
1000546c:	0003 0000 88b8 0000 0004 0000 61a8 0000     .............a..
1000547c:	0005 0000 4e20 0000 0006 0000 afc8 0000     .... N..........
1000548c:	0008 0000 7530 0000                         ....0u..

10005494 <k_lux_code>:
10005494:	0001 0000 0ba4 0000 0002 0000 09f6 0000     ................
100054a4:	0003 0000 0c30 0000 0004 0000 0000 0000     ....0...........

100054b4 <k_bq1>:
100054b4:	38a9 0000 aede ffff 38a9 0000 5a6d 0000     .8.......8..mZ..
100054c4:	c09d ffff 38b2 0000 abd9 ffff 38b2 0000     .....8.......8..
100054d4:	5f44 0000 c094 ffff 4e45 0000 8dd4 ffff     D_......EN......
100054e4:	4e45 0000 5a81 0000 c3f0 ffff               EN...Z......

100054f0 <k_bq2>:
100054f0:	3f40 0000 a36c ffff 3f40 0000 5e5e 0000     @?..l...@?..^^..
10005500:	c252 ffff 226a 0000 d6e3 ffff 226a 0000     R...j"......j"..
10005510:	533d 0000 d10f ffff 0e85 0000 0e85 0000     =S..............
10005520:	0000 0000 208b 0000 0000 0000 0020 0000     ..... ...... ...
10005530:	3130 3332 3534 3736 3938 6261 6463 6665     0123456789abcdef
10005540:	0000 0000 3130 3332 3534 3736 3938 4241     ....0123456789AB
10005550:	4443 4645 0000 0000 5245 4f52 0052 0000     CDEF....ERROR...
10005560:	255b 5d64 5220 3a46 6e20 206f 7267 756f     [%d] RF: no grou
10005570:	2c70 6b20 7965 6e20 746f 7320 6e65 0a74     p, key not sent.
10005580:	0000 0000 255b 5d64 5220 2046 5854 6b20     ....[%d] RF TX k
10005590:	7965 253a 2078 7267 756f 3a70 6425 6920     ey:%x group:%d i
100055a0:	3a64 6425 000a 0000 255b 5d64 4b20 5945     d:%d....[%d] KEY
100055b0:	2520 2078 7270 7365 3a73 6425 6720 6f72      %x press:%d gro
100055c0:	7075 253a 2064 6977 3a6e 6425 000a 0000     up:%d win:%d....
100055d0:	255b 5d64 4420 5445 6520 253a 2064 6874     [%d] DET e:%d th
100055e0:	3a72 6425 7320 6e65 3a73 6425 7420 3a78     r:%d sens:%d tx:
100055f0:	6425 7320 6e65 3a64 6425 000a 5f72 7277     %d send:%d..r_wr
10005600:	7469 5f65 6461 7264 775f 665f 6961 0a6c     ite_addr_w_fail.
10005610:	0000 0000 5f72 7277 7469 5f65 6572 5f67     ....r_write_reg_
10005620:	6461 7264 665f 6961 0a6c 0000 5f72 7277     addr_fail...r_wr
10005630:	7469 5f65 6461 7264 725f 665f 6961 0a6c     ite_addr_r_fail.
10005640:	0000 0000 7277 7469 5f65 6461 7264 775f     ....write_addr_w
10005650:	665f 6961 0a6c 0000 7277 7469 5f65 6572     _fail...write_re
10005660:	5f67 6461 7264 665f 6961 0a6c 0000 0000     g_addr_fail.....
10005670:	7277 7469 5f65 6164 6174 665f 6961 0a6c     write_data_fail.
10005680:	0000 0000 3930 353a 3a32 3834 0000 0000     ....09:52:48....
10005690:	6f4e 2076 3732 3220 3230 0036 3031 324e     Nov 27 2026.10N2
100056a0:	2030 3156 342e 312e 5220 5f46 4457 253a     0 V1.4.1 RF_WD:%
100056b0:	2064 2528 2073 7325 0a29 0000 4453 5f4b     d (%s %s)...SDK_
100056c0:	4556 5352 4f49 3a4e 7825 5320 4b44 445f     VERSION:%x SDK_D
100056d0:	5441 3a45 7825 000a 4552 4553 2054 6572     ATE:%x..RESET re
100056e0:	6f63 6472 253a 0a78 0000 0000 5249 5220     cord:%x.....IR R
100056f0:	6365 6965 6576 2072 6e49 7469 000a 0000     eceiver Init....
10005700:	6564 5f76 696c 6867 5f74 6e69 7469 000a     dev_light_init..
10005710:	5441 3031 6920 696e 2074 6166 6c69 253a     AT10 init fail:%
10005720:	0a64 0000 6564 5f76 6172 6164 5f72 6e69     d...dev_radar_in
10005730:	7469 000a 6564 6574 7463 7320 756f 6372     it..detect sourc
10005740:	3a65 6425 6120 7475 5f6f 6166 6c6c 6162     e:%d auto_fallba
10005750:	6b63 253a 0a64 0000 6564 5f76 6477 5f74     ck:%d...dev_wdt_
10005760:	6e69 7469 000a 0000 7267 756f 3a70 6425     init....group:%d
10005770:	7320 6e65 3a73 6425 7320 6174 646e 7962      sens:%d standby
10005780:	253a 2064 6e6f 253a 2064 6f68 646c 6d5f     :%d on:%d hold_m
10005790:	3a73 6425 000a 0000 6164 6174 3a31 6425     s:%d....data1:%d
100057a0:	000a 0000 5249 6920 6e67 726f 3a65 7825     ....IR ignore:%x
100057b0:	000a 0000 255b 5d64 5220 2046 5852 7420     ....[%d] RF RX t
100057c0:	7079 3a65 6425 6720 6f72 7075 253a 2064     ype:%d group:%d 
100057d0:	6469 253a 2064 6d28 2079 7267 756f 3a70     id:%d (my group:
100057e0:	6425 2029 6164 6174 253a 0078 6120 6c6c     %d) data:%x. all
100057f0:	776f 253a 2064 756c 3a78 6425 7420 3a68     ow:%d lux:%d th:
10005800:	6425 000a 255b 5d64 5220 2046 494b 4b43     %d..[%d] RF KICK
10005810:	6920 6c64 2065 3a6e 6425 7220 3a78 6425      idle n:%d rx:%d
10005820:	000a 0000 255b 5d64 5220 5746 2044 6469     ....[%d] RFWD id
10005830:	656c 253a 2064 7571 6569 3a74 6425 7220     le:%d quiet:%d r
10005840:	3a78 6425 000a 0000 5441 3031 7420 7268     x:%d....AT10 thr
10005850:	6620 6961 3a6c 7825 000a 0000 255b 5d64      fail:%x....[%d]
10005860:	4120 3154 2030 554f 3d54 6425 000a 0000      AT10 OUT=%d....
10005870:	255b 5d64 5320 2054 616d 3a78 6425 6620     [%d] ST max:%d f
10005880:	6f6c 726f 253a 2064 6573 736e 253a 2064     loor:%d sens:%d 
10005890:	6465 6567 3a73 6425 6620 3a62 6425 0000     edges:%d fb:%d..
100058a0:	6120 3174 3a30 6425 6c20 7875 253a 2064      at10:%d lux:%d 
100058b0:	6874 253a 0a64 0000 4946 544c 7320 6c69     th:%d...FILT sil
100058c0:	6e65 2074 3e2d 4120 3154 2030 6e6f 796c     ent -> AT10 only
100058d0:	000a 0000 000a 0000                         ........

100058d8 <freq_ratios>:
100058d8:	0101 0101 0402 1408 6428 00fa               ........(d..

100058e4 <rssi_thresholds>:
100058e4:	0309 0368 03d2 0449 04cf 0566               ..h...I...f.

Disassembly of section .data:

20000000 <__VECTOR_TABLE>:
	...
2000000c:	384e 1000 0000 0000 0000 0000 0000 0000     N8..............
2000001c:	384e 1000 0000 0000 0000 0000 0000 0000     N8..............
2000002c:	384e 1000 0000 0000 0000 0000 0000 0000     N8..............
2000003c:	0000 0000 1f32 1000 384e 1000 0a24 2000     ....2...N8..$.. 
2000004c:	384e 1000 384e 1000 384e 1000 384e 1000     N8..N8..N8..N8..
2000005c:	384e 1000 384e 1000 1f2e 1000 384e 1000     N8..N8......N8..
2000006c:	384e 1000 384e 1000 384e 1000 384e 1000     N8..N8..N8..N8..
2000007c:	384e 1000 0a5a 2000 384e 1000 384e 1000     N8..Z.. N8..N8..
2000008c:	384e 1000 384e 1000 384e 1000 384e 1000     N8..N8..N8..N8..
2000009c:	384e 1000 1ed8 1000 1dbe 1000 1eec 1000     N8..............
200000ac:	1f36 1000 1f3a 1000 1f3e 1000 1f42 1000     6...:...>...B...
200000bc:	1f46 1000                                   F...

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

20000128 <is_rx>:
20000128:	0001 0000                                   ....

2000012c <reversed_access>:
2000012c:	1e70 2000                                   p.. 

20000130 <rf_2g4_call_desc_list_rx>:
20000130:	03bc 2000 6000 0000 0160 2000 6000 0000     ... .`..`.. .`..
20000140:	0168 2000 6008 0000                         h.. .`..

20000148 <rf_2g4_call_desc_list_tx>:
20000148:	044c 2000 6000 0000 0160 2000 6000 0000     L.. .`..`.. .`..
20000158:	01b8 2000 6008 0000                         ... .`..

20000160 <rf_2g4_common_desc_pll_delay>:
20000160:	0000 0000 5008 001e                         .....P..

20000168 <rf_call_desc_list_rx_process>:
20000168:	0250 2000 6000 0000 037c 2000 6000 0000     P.. .`..|.. .`..
20000178:	0228 2000 6000 0000 1f4c 2000 6000 0000     (.. .`..L.. .`..
20000188:	0260 2000 6000 0000 0240 2000 6000 0000     `.. .`..@.. .`..
20000198:	0000 0000 6000 0000 0238 2000 6000 0000     .....`..8.. .`..
200001a8:	0258 2000 6000 0000 035c 2000 6008 0000     X.. .`..\.. .`..

200001b8 <rf_call_desc_list_tx_process>:
200001b8:	0250 2000 6000 0000 03ac 2000 6000 0000     P.. .`..... .`..
200001c8:	1f64 2000 6000 0000 0278 2000 6000 0000     d.. .`..x.. .`..
200001d8:	0288 2000 6000 0000 02a8 2000 6000 0000     ... .`..... .`..
200001e8:	02bc 2000 6000 0000 0000 0000 6000 0000     ... .`.......`..
200001f8:	02b0 2000 6000 0000 0280 2000 6000 0000     ... .`..... .`..
20000208:	0248 2000 6000 0000 0268 2000 6000 0000     H.. .`..h.. .`..
20000218:	0238 2000 6000 0000 039c 2000 6008 0000     8.. .`..... .`..

20000228 <rf_common_desc_coded_recal>:
20000228:	0000 0000 5008 0001 0000 0000 0000 0000     .....P..........

20000238 <rf_common_desc_mdm_off>:
20000238:	1000 4200 2008 0000                         ...B. ..

20000240 <rf_common_desc_mdm_rxon>:
20000240:	1000 4200 2008 000c                         ...B. ..

20000248 <rf_common_desc_mdm_txoff>:
20000248:	1000 4200 2008 0001                         ...B. ..

20000250 <rf_common_desc_resetmdm>:
20000250:	0000 4200 2008 0006                         ...B. ..

20000258 <rf_common_desc_rf_off>:
20000258:	0084 4200 2008 0000                         ...B. ..

20000260 <rf_common_desc_rf_rxon>:
20000260:	0084 4200 2008 0001                         ...B. ..

20000268 <rf_common_desc_rf_tx_dac_off>:
20000268:	2015 4200 3040 0200 0084 4200 3048 0200     . .B@0.....BH0..

20000278 <rf_common_desc_rf_tx_dac_on>:
20000278:	0084 4200 3048 0202                         ...BH0..

20000280 <rf_common_desc_rf_tx_pa_off>:
20000280:	2015 4200 3048 0500                         . .BH0..

20000288 <rf_common_desc_rf_tx_pa_on>:
20000288:	2015 4200 3048 0101                         . .BH0..

20000290 <rf_common_desc_setfreq>:
20000290:	1000 4200 2000 0000 0000 4200 2000 0006     ...B. .....B. ..
200002a0:	0000 0000 5008 0001                         .....P..

200002a8 <rf_common_desc_tx_carrier>:
200002a8:	1f7c 2000 1008 0007                         |.. ....

200002b0 <rf_common_desc_tx_end_delay>:
200002b0:	0000 0000 5008 0005                         .....P..

200002b8 <g_lp>:
200002b8:	2b15 000b                                   .+..

200002bc <rf_common_desc_mdm_txon_ext>:
200002bc:	1000 4200 2000 0003 0000 0000 5080 0002     ...B. .......P..
200002cc:	1027 4200 3048 8000                         '..BH0..

200002d4 <rf_common_desc_pll_on_3>:
200002d4:	200c 4200 2080 00ff 0000 0000 5000 000a     . .B. .......P..
200002e4:	2004 4200 3040 0400 200c 4200 3040 0100     . .B@0... .B@0..
200002f4:	2018 4200 3040 0100 2018 4200 3040 0101     . .B@0... .B@0..
20000304:	2018 4200 3040 0200 2018 4200 3040 0202     . .B@0... .B@0..
20000314:	2018 4200 3040 0200 0290 2000 6008 0000     . .B@0..... .`..

20000324 <rf_common_desc_rfpll_off>:
20000324:	2018 4200 3040 0100 2000 4200 3040 0100     . .B@0... .B@0..
20000334:	200c 4200 2080 0000 2004 4200 3040 0100     . .B. ... .B@0..
20000344:	2004 4200 3040 0200 2004 4200 3040 fc00     . .B@0... .B@0..
20000354:	2005 4200 3048 0100                         . .BH0..

2000035c <rf_common_desc_rfrx_off>:
2000035c:	2008 4200 3040 8080 2009 4200 3040 0702     . .B@0... .B@0..
2000036c:	2010 4200 2080 0000 0324 2000 6008 0000     . .B. ..$.. .`..

2000037c <rf_common_desc_rfrx_on>:
2000037c:	20d2 4200 3040 0f0f 2008 4200 3040 8080     . .B@0... .B@0..
2000038c:	2009 4200 3040 0701 2010 4200 2088 01ff     . .B@0... .B. ..

2000039c <rf_common_desc_rftx_off>:
2000039c:	0105 4008 3040 1f05 0324 2000 6008 0000     ...@@0..$.. .`..

200003ac <rf_common_desc_rftx_on>:
200003ac:	2008 4200 3040 3f1e 20d2 4200 3048 0f03     . .B@0.?. .BH0..

200003bc <rf_common_desc_rx_setfreq>:
200003bc:	0000 0000 2020 1024 20dc 4200 3040 c080     ....  $.. .B@0..
200003cc:	20dd 4200 3040 0701 20dc 4200 3040 3c3c     . .B@0... .B@0<<
200003dc:	20e4 4200 3040 1c0c 20de 4200 3040 0404     . .B@0... .B@0..
200003ec:	2009 4200 3040 7820 2009 4200 3040 8000     . .B@0 x. .B@0..
200003fc:	200a 4200 3040 0702 20dd 4200 3040 0800     . .B@0... .B@0..
2000040c:	20e2 4200 3040 8000 20e3 4200 3040 0300     . .B@0... .B@0..
2000041c:	2000 4200 3040 0101 2004 4200 3040 0101     . .B@0... .B@0..
2000042c:	2004 4200 3040 fcfc 2005 4200 3040 0101     . .B@0... .B@0..
2000043c:	201c 4200 3040 1000 02d4 2000 6008 0000     . .B@0..... .`..

2000044c <rf_common_desc_tx_setfreq>:
2000044c:	0000 0000 2020 1024 20dc 4200 3040 c000     ....  $.. .B@0..
2000045c:	20dd 4200 3040 0700 20dc 4200 3040 3c3c     . .B@0... .B@0<<
2000046c:	20e4 4200 3040 1c08 20de 4200 3040 0404     . .B@0... .B@0..
2000047c:	2009 4200 3040 7830 2009 4200 3040 8080     . .B@00x. .B@0..
2000048c:	200a 4200 3040 0702 0105 4008 3040 1f10     . .B@0.....@@0..
2000049c:	20dd 4200 3040 0808 20e2 4200 3040 8080     . .B@0... .B@0..
200004ac:	20e3 4200 3040 0303 2000 4200 3040 0101     . .B@0... .B@0..
200004bc:	2004 4200 2080 03ff 2015 4200 3040 0606     . .B. ... .B@0..
200004cc:	201c 4200 3040 1010 1027 4200 3040 8080     . .B@0..'..B@0..
200004dc:	02d4 2000 6008 0000                         ... .`..

200004e4 <rf_pwr_lvl_map_0>:
200004e4:	100e 101a 101d 1029 102b 102d 1039 103a     ......).+.-.9.:.
200004f4:	103b 103d 184d 1888 1889 188a 188b 188c     ;.=.M...........
20000504:	188d 18ca 18cb 18cc 18ce 190c 190d 194c     ..............L.
20000514:	194d 198d 19cd 1a0d 1a4d 1a8d 1acd 1b4d     M.......M.....M.
20000524:	1bcd 1ccd 1e4d 1fce 1fce 0000               ....M.......

20000530 <rf_pwr_lvl_map_1>:
20000530:	0080 0082 008a                              ......

20000536 <rf_wb_sat_th>:
20000536:	0070                                        p.

20000538 <rf_2g4_rx_data_length>:
20000538:	0027 0000                                   '...

2000053c <ir_now>:
__RAM_CODE_SECTION uint32_t ir_now(void) { return REG_RD(0x42000104); }
2000053c:	420007b7          	lui	a5,0x42000
20000540:	1047a503          	lw	a0,260(a5) # 42000104 <__StackTop+0x21ffc104>
20000544:	8082                	ret

20000546 <frame_done>:
    uint8_t cmd = (uint8_t)(code >> 16), inv = (uint8_t)(code >> 24), nx;
20000546:	01055713          	srli	a4,a0,0x10
2000054a:	0ff77713          	zext.b	a4,a4
2000054e:	01855793          	srli	a5,a0,0x18
    if ((uint8_t)(cmd ^ inv) != 0xFF) return;
20000552:	8fb9                	xor	a5,a5,a4
20000554:	0ff00693          	li	a3,255
20000558:	04d79f63          	bne	a5,a3,200005b6 <frame_done+0x70>
    if ((code & 0xFFFFU) != IR_ADDR_CODE || cmd > 0x1F) {   /* 타사 리모컨 : 버리고 누름 판정도 끝냄 */
2000055c:	01051613          	slli	a2,a0,0x10
20000560:	66b1                	lui	a3,0xc
20000562:	200017b7          	lui	a5,0x20001
20000566:	8241                	srli	a2,a2,0x10
20000568:	a4568693          	addi	a3,a3,-1467 # ba45 <driver_clkcal.c.0389440d+0x1429>
2000056c:	7ec78793          	addi	a5,a5,2028 # 200017ec <__data_end__>
20000570:	00d61563          	bne	a2,a3,2000057a <frame_done+0x34>
20000574:	46fd                	li	a3,31
20000576:	00e6f863          	bgeu	a3,a4,20000586 <frame_done+0x40>
        foreign = 1;
2000057a:	4705                	li	a4,1
2000057c:	2ee78a23          	sb	a4,756(a5)
        rejected = code;
20000580:	2ea7ac23          	sw	a0,760(a5)
        return;
20000584:	8082                	ret
    foreign = 0;
20000586:	2e078a23          	sb	zero,756(a5)
    nx = (uint8_t)((press_wr + 1U) % PRESS_Q);
2000058a:	2fc7c703          	lbu	a4,764(a5)
    if (nx == press_rd) return;
2000058e:	2fd7c683          	lbu	a3,765(a5)
    nx = (uint8_t)((press_wr + 1U) % PRESS_Q);
20000592:	0705                	addi	a4,a4,1
20000594:	8b0d                	andi	a4,a4,3
    if (nx == press_rd) return;
20000596:	02e68063          	beq	a3,a4,200005b6 <frame_done+0x70>
    press_q[press_wr].code = code;
2000059a:	2fc7c683          	lbu	a3,764(a5)
2000059e:	068e                	slli	a3,a3,0x3
200005a0:	96be                	add	a3,a3,a5
200005a2:	30a6a023          	sw	a0,768(a3)
    press_q[press_wr].t0 = now;
200005a6:	2fc7c683          	lbu	a3,764(a5)
    press_wr = nx;
200005aa:	2ee78e23          	sb	a4,764(a5)
    press_q[press_wr].t0 = now;
200005ae:	068e                	slli	a3,a3,0x3
200005b0:	96be                	add	a3,a3,a5
200005b2:	30b6a223          	sw	a1,772(a3)
}
200005b6:	8082                	ret

200005b8 <ir_isr>:
{
200005b8:	1171                	addi	sp,sp,-4
200005ba:	c006                	sw	ra,0(sp)
    uint32_t now = ir_now();
200005bc:	3741                	jal	2000053c <ir_now>
    uint32_t gap = now - last_edge;
200005be:	200017b7          	lui	a5,0x20001
200005c2:	7ec78793          	addi	a5,a5,2028 # 200017ec <__data_end__>
200005c6:	3207a703          	lw	a4,800(a5)
    if (!receiving) {
200005ca:	3247c683          	lbu	a3,804(a5)
    last_edge = now;
200005ce:	32a7a023          	sw	a0,800(a5)
    uint32_t gap = now - last_edge;
200005d2:	40e50733          	sub	a4,a0,a4
    if (!receiving) {
200005d6:	ee85                	bnez	a3,2000060e <ir_isr+0x56>
        if (gap >= NEC_REPEAT_MIN && gap <= NEC_REPEAT_MAX) return;     /* 리피트 */
200005d8:	76f9                	lui	a3,0xffffe
200005da:	0c068693          	addi	a3,a3,192 # ffffe0c0 <__StackTop+0xdfffa0c0>
200005de:	9736                	add	a4,a4,a3
200005e0:	6685                	lui	a3,0x1
200005e2:	fa068693          	addi	a3,a3,-96 # fa0 <__STACK_SIZE+0xca0>
200005e6:	06e6fe63          	bgeu	a3,a4,20000662 <ir_isr+0xaa>
        if (gap >= NEC_LEAD_MIN && gap <= NEC_LEAD_MAX) {
200005ea:	6689                	lui	a3,0x2
200005ec:	1b168693          	addi	a3,a3,433 # 21b1 <__STACK_SIZE+0x1eb1>
200005f0:	00e6e963          	bltu	a3,a4,20000602 <ir_isr+0x4a>
            receiving = 1;
200005f4:	4705                	li	a4,1
200005f6:	32e78223          	sb	a4,804(a5)
            bits = 0;
200005fa:	320782a3          	sb	zero,805(a5)
            data = 0;
200005fe:	3207a423          	sw	zero,808(a5)
        if (gap_cb) gap_cb();
20000602:	32c7a783          	lw	a5,812(a5)
20000606:	cfb1                	beqz	a5,20000662 <ir_isr+0xaa>
}
20000608:	4082                	lw	ra,0(sp)
2000060a:	0111                	addi	sp,sp,4
        if (gap_cb) gap_cb();
2000060c:	8782                	jr	a5
    if (gap >= NEC_LOGIC1_MIN && gap <= NEC_LOGIC1_MAX) {
2000060e:	8f870693          	addi	a3,a4,-1800
20000612:	2ee00613          	li	a2,750
20000616:	85aa                	mv	a1,a0
20000618:	02d66d63          	bltu	a2,a3,20000652 <ir_isr+0x9a>
        data |= 1UL << bits;                                            /* 하위 비트부터 */
2000061c:	3257c683          	lbu	a3,805(a5)
20000620:	4705                	li	a4,1
20000622:	00d71733          	sll	a4,a4,a3
20000626:	3287a683          	lw	a3,808(a5)
2000062a:	8f55                	or	a4,a4,a3
2000062c:	32e7a423          	sw	a4,808(a5)
    if (++bits >= 32) {
20000630:	3257c703          	lbu	a4,805(a5)
20000634:	46fd                	li	a3,31
20000636:	0705                	addi	a4,a4,1
20000638:	0ff77713          	zext.b	a4,a4
2000063c:	32e782a3          	sb	a4,805(a5)
20000640:	02e6f163          	bgeu	a3,a4,20000662 <ir_isr+0xaa>
        receiving = 0;
20000644:	32078223          	sb	zero,804(a5)
}
20000648:	4082                	lw	ra,0(sp)
        frame_done(data, now);
2000064a:	3287a503          	lw	a0,808(a5)
}
2000064e:	0111                	addi	sp,sp,4
        frame_done(data, now);
20000650:	bddd                	j	20000546 <frame_done>
    } else if (!(gap >= NEC_LOGIC0_MIN && gap <= NEC_LOGIC0_MAX)) {
20000652:	c7c70713          	addi	a4,a4,-900
20000656:	25800693          	li	a3,600
2000065a:	fce6fbe3          	bgeu	a3,a4,20000630 <ir_isr+0x78>
        receiving = 0;
2000065e:	32078223          	sb	zero,804(a5)
}
20000662:	4082                	lw	ra,0(sp)
20000664:	0111                	addi	sp,sp,4
20000666:	8082                	ret

20000668 <flash_read_status>:
}

__FLASH_RAM_CODE_SECTION int flash_read_status(void)
{
    int status;
    *(reg32_t*)(REG_CMD_TYPE) = CMD_READ;
20000668:	1f0007b7          	lui	a5,0x1f000
2000066c:	4705                	li	a4,1
2000066e:	c398                	sw	a4,0(a5)
    *(reg32_t*)(REG_CMD_CODE) = 5;
20000670:	4695                	li	a3,5
20000672:	c3d4                	sw	a3,4(a5)
    *(reg32_t*)(REG_CMD_LEN ) = 1;
20000674:	c7d8                	sw	a4,12(a5)
    *(reg32_t*)(REG_CMD_REQ ) = 1;
20000676:	cfd8                	sw	a4,28(a5)

    status = *(reg32_t*)(REG_CMD_REQ);
20000678:	4fc8                	lw	a0,28(a5)
    return status;
}
2000067a:	8082                	ret

2000067c <flash_unlock>:
	//WP IO config LOW,Hardware Protected
	flash_wp_set(FLASH_WP_PIN,0);
}

__RAM_CODE_SECTION void flash_unlock(void)
{
2000067c:	1171                	addi	sp,sp,-4
	*(volatile uint8_t *)(GPIO_ATF_BASE + wp_pin) = 0;
2000067e:	400107b7          	lui	a5,0x40010
{
20000682:	c006                	sw	ra,0(sp)
	*(volatile uint8_t *)(GPIO_ATF_BASE + wp_pin) = 0;
20000684:	20078b23          	sb	zero,534(a5) # 40010216 <__StackTop+0x2000c216>
    GPIO_INOUT->GPIO_OE |= 1<<wp_pin;
20000688:	5b98                	lw	a4,48(a5)
2000068a:	004006b7          	lui	a3,0x400
2000068e:	8f55                	or	a4,a4,a3
20000690:	db98                	sw	a4,48(a5)
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | (1<<wp_pin)) : (GPIO_INOUT->GPIO_O & ~(1<<wp_pin));
20000692:	43b8                	lw	a4,64(a5)
20000694:	8f55                	or	a4,a4,a3
20000696:	c3b8                	sw	a4,64(a5)
	//WP IO config HIGH,Hardware Unprotected

	flash_wp_set(FLASH_WP_PIN,1);
	ATOMIC_SECTION_BEGIN();
20000698:	300477f3          	csrrci	a5,mstatus,8
    *(reg32_t*)(REG_CMD_TYPE) = CMD_ONLY;
2000069c:	1f0007b7          	lui	a5,0x1f000
200006a0:	0007a023          	sw	zero,0(a5) # 1f000000 <__etext+0xeffa6fc>
    *(reg32_t*)(REG_CMD_CODE) = 6;
200006a4:	4719                	li	a4,6
200006a6:	c3d8                	sw	a4,4(a5)
    *(reg32_t*)(REG_CMD_REQ ) = 1;
200006a8:	4705                	li	a4,1
200006aa:	cfd8                	sw	a4,28(a5)

    flash_write_enable();

    *(reg32_t*)(REG_CMD_TYPE) = CMD_WRITE;
200006ac:	4689                	li	a3,2
200006ae:	c394                	sw	a3,0(a5)
    *(reg32_t*)(REG_CMD_CODE) = 0x01;//write status register
200006b0:	c3d8                	sw	a4,4(a5)
	*(reg32_t*)(REG_CMD_LEN ) = 1; // byte
200006b2:	c7d8                	sw	a4,12(a5)
	*(reg32_t*)(REG_CMD_DATA) = 0x02;
200006b4:	cb94                	sw	a3,16(a5)
	*(reg32_t*)(REG_CMD_REQ ) = 1;
200006b6:	cfd8                	sw	a4,28(a5)

	while(1 == (0x1 & flash_read_status()));
200006b8:	3f45                	jal	20000668 <flash_read_status>
200006ba:	8905                	andi	a0,a0,1
200006bc:	fd75                	bnez	a0,200006b8 <flash_unlock+0x3c>
	ATOMIC_SECTION_END();
200006be:	300467f3          	csrrsi	a5,mstatus,8
	*(volatile uint8_t *)(GPIO_ATF_BASE + wp_pin) = 0;
200006c2:	400107b7          	lui	a5,0x40010
200006c6:	20078b23          	sb	zero,534(a5) # 40010216 <__StackTop+0x2000c216>
    GPIO_INOUT->GPIO_OE |= 1<<wp_pin;
200006ca:	5b98                	lw	a4,48(a5)
200006cc:	004006b7          	lui	a3,0x400
	
	flash_wp_set(FLASH_WP_PIN,0);
}
200006d0:	4082                	lw	ra,0(sp)
    GPIO_INOUT->GPIO_OE |= 1<<wp_pin;
200006d2:	8f55                	or	a4,a4,a3
200006d4:	db98                	sw	a4,48(a5)
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | (1<<wp_pin)) : (GPIO_INOUT->GPIO_O & ~(1<<wp_pin));
200006d6:	43b8                	lw	a4,64(a5)
200006d8:	ffc006b7          	lui	a3,0xffc00
200006dc:	16fd                	addi	a3,a3,-1 # ffbfffff <__StackTop+0xdfbfbfff>
200006de:	8f75                	and	a4,a4,a3
200006e0:	c3b8                	sw	a4,64(a5)
}
200006e2:	0111                	addi	sp,sp,4
200006e4:	8082                	ret

200006e6 <flash_page_read>:
static void flash_page_read(int addr, int * data, int len)
{
    int len_word;
    int i;

    *(reg32_t*)(REG_CMD_TYPE) = rd_cmd;
200006e6:	1f0007b7          	lui	a5,0x1f000
200006ea:	4719                	li	a4,6
200006ec:	c398                	sw	a4,0(a5)
    *(reg32_t*)(REG_CMD_CODE) = rd_code;
200006ee:	03b00713          	li	a4,59
200006f2:	c3d8                	sw	a4,4(a5)

    *(reg32_t*)(REG_CMD_ADDR) = addr;
200006f4:	c788                	sw	a0,8(a5)
    *(reg32_t*)(REG_CMD_LEN ) = len; // byte
200006f6:	c7d0                	sw	a2,12(a5)

    *(reg32_t*)(REG_CMD_REQ ) = 1;
200006f8:	4705                	li	a4,1

    len_word = (len >> 2);

    for(i=0;i<len_word;i++)
    {
        data[i] = *(reg32_t*)(REG_CMD_DATA);
200006fa:	1f0006b7          	lui	a3,0x1f000
    *(reg32_t*)(REG_CMD_REQ ) = 1;
200006fe:	cfd8                	sw	a4,28(a5)
    len_word = (len >> 2);
20000700:	8609                	srai	a2,a2,0x2
    for(i=0;i<len_word;i++)
20000702:	4781                	li	a5,0
        data[i] = *(reg32_t*)(REG_CMD_DATA);
20000704:	06c1                	addi	a3,a3,16 # 1f000010 <__etext+0xeffa70c>
20000706:	4288                	lw	a0,0(a3)
20000708:	00279713          	slli	a4,a5,0x2
2000070c:	972e                	add	a4,a4,a1
2000070e:	c308                	sw	a0,0(a4)
    for(i=0;i<len_word;i++)
20000710:	0785                	addi	a5,a5,1 # 1f000001 <__etext+0xeffa6fd>
20000712:	fef61ae3          	bne	a2,a5,20000706 <flash_page_read+0x20>
    }
}
20000716:	8082                	ret

20000718 <flash_read_less_one_word>:

__RAM_CODE_SECTION
static void flash_read_less_one_word(int addr, int off, char * pbuf, int len)
{
20000718:	1131                	addi	sp,sp,-20
2000071a:	c622                	sw	s0,12(sp)
	char * ptmp = (char *)wdalignbuf;
	flash_page_read(addr, wdalignbuf, 4);
2000071c:	20002437          	lui	s0,0x20002
20000720:	b1c40413          	addi	s0,s0,-1252 # 20001b1c <wdalignbuf>
{
20000724:	c22e                	sw	a1,4(sp)
20000726:	c032                	sw	a2,0(sp)
	flash_page_read(addr, wdalignbuf, 4);
20000728:	85a2                	mv	a1,s0
2000072a:	4611                	li	a2,4
{
2000072c:	c426                	sw	s1,8(sp)
2000072e:	c806                	sw	ra,16(sp)
20000730:	84b6                	mv	s1,a3
	flash_page_read(addr, wdalignbuf, 4);
20000732:	3f55                	jal	200006e6 <flash_page_read>
	for (int i = 0; i < len; i++)
20000734:	4302                	lw	t1,0(sp)
20000736:	4712                	lw	a4,4(sp)
20000738:	4781                	li	a5,0
2000073a:	0097c763          	blt	a5,s1,20000748 <flash_read_less_one_word+0x30>
	{
		pbuf[i] = ptmp[off + i];
	}
}
2000073e:	40c2                	lw	ra,16(sp)
20000740:	4432                	lw	s0,12(sp)
20000742:	44a2                	lw	s1,8(sp)
20000744:	0151                	addi	sp,sp,20
20000746:	8082                	ret
		pbuf[i] = ptmp[off + i];
20000748:	00f706b3          	add	a3,a4,a5
2000074c:	96a2                	add	a3,a3,s0
2000074e:	0006c603          	lbu	a2,0(a3)
20000752:	00f306b3          	add	a3,t1,a5
	for (int i = 0; i < len; i++)
20000756:	0785                	addi	a5,a5,1
		pbuf[i] = ptmp[off + i];
20000758:	00c68023          	sb	a2,0(a3)
	for (int i = 0; i < len; i++)
2000075c:	bff9                	j	2000073a <flash_read_less_one_word+0x22>

2000075e <flash_page_program>:
 * 3. Write data to flash buffer
 * 4. Wait for completion
 */
__FLASH_RAM_CODE_SECTION
void flash_page_program(int addr, int * data, int len)
{
2000075e:	1171                	addi	sp,sp,-4
20000760:	c006                	sw	ra,0(sp)
    int len_word;
    int i;

	ATOMIC_SECTION_BEGIN();
20000762:	300477f3          	csrrci	a5,mstatus,8
    *(reg32_t*)(REG_CMD_TYPE) = CMD_ONLY;
20000766:	1f000737          	lui	a4,0x1f000
2000076a:	00072023          	sw	zero,0(a4) # 1f000000 <__etext+0xeffa6fc>
    *(reg32_t*)(REG_CMD_CODE) = 6;
2000076e:	4799                	li	a5,6
20000770:	c35c                	sw	a5,4(a4)
    *(reg32_t*)(REG_CMD_REQ ) = 1;
20000772:	4785                	li	a5,1
20000774:	cf5c                	sw	a5,28(a4)

    flash_write_enable();

    *(reg32_t*)(REG_CMD_TYPE) = wt_cmd;
20000776:	4795                	li	a5,5
20000778:	c31c                	sw	a5,0(a4)
    *(reg32_t*)(REG_CMD_CODE) = wt_code;
2000077a:	4789                	li	a5,2
2000077c:	c35c                	sw	a5,4(a4)

    *(reg32_t*)(REG_CMD_ADDR) = addr;
    *(reg32_t*)(REG_CMD_LEN ) = len; // byte

    len_word = (len >> 2);
2000077e:	ffc60793          	addi	a5,a2,-4
20000782:	00f037b3          	snez	a5,a5
20000786:	40f007b3          	neg	a5,a5
    *(reg32_t*)(REG_CMD_ADDR) = addr;
2000078a:	c708                	sw	a0,8(a4)
    len_word = (len >> 2);
2000078c:	8b9d                	andi	a5,a5,7
    *(reg32_t*)(REG_CMD_LEN ) = len; // byte
2000078e:	c750                	sw	a2,12(a4)
    len_word = (len >> 2);
20000790:	0785                	addi	a5,a5,1

    for(i=0;i<len_word;i++)
20000792:	4681                	li	a3,0
    {
        *(volatile reg32_t*)(REG_CMD_DATA) = data[i];
20000794:	01070613          	addi	a2,a4,16
20000798:	00269513          	slli	a0,a3,0x2
2000079c:	952e                	add	a0,a0,a1
2000079e:	4108                	lw	a0,0(a0)
    for(i=0;i<len_word;i++)
200007a0:	0685                	addi	a3,a3,1
        *(volatile reg32_t*)(REG_CMD_DATA) = data[i];
200007a2:	c208                	sw	a0,0(a2)
    for(i=0;i<len_word;i++)
200007a4:	fed79ae3          	bne	a5,a3,20000798 <flash_page_program+0x3a>
    }

    *(reg32_t*)(REG_CMD_REQ) = 1;
200007a8:	4785                	li	a5,1
200007aa:	cf5c                	sw	a5,28(a4)

    while(1 == (0x1 & flash_read_status())){}
200007ac:	3d75                	jal	20000668 <flash_read_status>
200007ae:	8905                	andi	a0,a0,1
200007b0:	fd75                	bnez	a0,200007ac <flash_page_program+0x4e>

	ATOMIC_SECTION_END();
200007b2:	300467f3          	csrrsi	a5,mstatus,8
	
}
200007b6:	4082                	lw	ra,0(sp)
200007b8:	0111                	addi	sp,sp,4
200007ba:	8082                	ret

200007bc <flash_write_less_one_word>:

__RAM_CODE_SECTION
static void flash_write_less_one_word(int addr, int off, char * pdata, int len)
{
200007bc:	1131                	addi	sp,sp,-20
200007be:	c622                	sw	s0,12(sp)
200007c0:	842e                	mv	s0,a1
	char * ptmp = (char *)wdalignbuf;
	flash_page_read(addr, wdalignbuf, 4);
200007c2:	200025b7          	lui	a1,0x20002
{
200007c6:	c232                	sw	a2,4(sp)
	flash_page_read(addr, wdalignbuf, 4);
200007c8:	b1c58593          	addi	a1,a1,-1252 # 20001b1c <wdalignbuf>
200007cc:	4611                	li	a2,4
{
200007ce:	c426                	sw	s1,8(sp)
200007d0:	c806                	sw	ra,16(sp)
200007d2:	c02a                	sw	a0,0(sp)
200007d4:	84b6                	mv	s1,a3
	flash_page_read(addr, wdalignbuf, 4);
200007d6:	3f01                	jal	200006e6 <flash_page_read>

	for (int i = 0; i < len; i++)
200007d8:	4312                	lw	t1,4(sp)
200007da:	20002737          	lui	a4,0x20002
200007de:	4781                	li	a5,0
200007e0:	b1c70593          	addi	a1,a4,-1252 # 20001b1c <wdalignbuf>
200007e4:	0097c963          	blt	a5,s1,200007f6 <flash_write_less_one_word+0x3a>
	{
		ptmp[off + i] = pdata[i];
	}

	flash_page_program(addr, wdalignbuf, 4);
}
200007e8:	4432                	lw	s0,12(sp)
	flash_page_program(addr, wdalignbuf, 4);
200007ea:	4502                	lw	a0,0(sp)
}
200007ec:	40c2                	lw	ra,16(sp)
200007ee:	44a2                	lw	s1,8(sp)
	flash_page_program(addr, wdalignbuf, 4);
200007f0:	4611                	li	a2,4
}
200007f2:	0151                	addi	sp,sp,20
	flash_page_program(addr, wdalignbuf, 4);
200007f4:	b7ad                	j	2000075e <flash_page_program>
		ptmp[off + i] = pdata[i];
200007f6:	00f306b3          	add	a3,t1,a5
200007fa:	0006c603          	lbu	a2,0(a3)
200007fe:	00f406b3          	add	a3,s0,a5
20000802:	96ae                	add	a3,a3,a1
20000804:	00c68023          	sb	a2,0(a3)
	for (int i = 0; i < len; i++)
20000808:	0785                	addi	a5,a5,1
2000080a:	bfe9                	j	200007e4 <flash_write_less_one_word+0x28>

2000080c <dev_radar_pause>:
{
2000080c:	1171                	addi	sp,sp,-4
    timer_disable(TIMER1);
2000080e:	4505                	li	a0,1
{
20000810:	c006                	sw	ra,0(sp)
    timer_disable(TIMER1);
20000812:	f0000097          	auipc	ra,0xf0000
20000816:	d92080e7          	jalr	-622(ra) # 100005a4 <timer_disable>
    pause_req = 1;
2000081a:	200017b7          	lui	a5,0x20001
2000081e:	7ec78793          	addi	a5,a5,2028 # 200017ec <__data_end__>
20000822:	4705                	li	a4,1
20000824:	34e78c23          	sb	a4,856(a5)
}
20000828:	4082                	lw	ra,0(sp)
2000082a:	0111                	addi	sp,sp,4
2000082c:	8082                	ret

2000082e <flash_sector_erase.constprop.0>:
void flash_sector_erase(int addr)
2000082e:	1171                	addi	sp,sp,-4
20000830:	c006                	sw	ra,0(sp)
	ATOMIC_SECTION_BEGIN();
20000832:	300477f3          	csrrci	a5,mstatus,8
    *(reg32_t*)(REG_CMD_TYPE) = CMD_ONLY;
20000836:	1f0007b7          	lui	a5,0x1f000
2000083a:	0007a023          	sw	zero,0(a5) # 1f000000 <__etext+0xeffa6fc>
    *(reg32_t*)(REG_CMD_CODE) = 6;
2000083e:	4719                	li	a4,6
20000840:	c3d8                	sw	a4,4(a5)
    *(reg32_t*)(REG_CMD_REQ ) = 1;
20000842:	4705                	li	a4,1
20000844:	cfd8                	sw	a4,28(a5)
    *(reg32_t*)(REG_CMD_TYPE) = CMD_ADDR;
20000846:	468d                	li	a3,3
20000848:	c394                	sw	a3,0(a5)
    *(reg32_t*)(REG_CMD_CODE) = 0x20;
2000084a:	02000693          	li	a3,32
2000084e:	c3d4                	sw	a3,4(a5)
    *(reg32_t*)(REG_CMD_ADDR) = addr;
20000850:	1003c6b7          	lui	a3,0x1003c
20000854:	c794                	sw	a3,8(a5)
    *(reg32_t*)(REG_CMD_REQ ) = 1;
20000856:	cfd8                	sw	a4,28(a5)
    while(1 == (0x1 & flash_read_status())){}
20000858:	3d01                	jal	20000668 <flash_read_status>
2000085a:	8905                	andi	a0,a0,1
2000085c:	fd75                	bnez	a0,20000858 <flash_sector_erase.constprop.0+0x2a>
	ATOMIC_SECTION_END();
2000085e:	300467f3          	csrrsi	a5,mstatus,8
}
20000862:	4082                	lw	ra,0(sp)
20000864:	0111                	addi	sp,sp,4
20000866:	8082                	ret

20000868 <flashProgram.isra.0>:

__RAM_CODE_SECTION
static int flashProgram(char* dst, char *src, int length)
20000868:	1101                	addi	sp,sp,-32
2000086a:	cc22                	sw	s0,24(sp)
2000086c:	ca26                	sw	s1,20(sp)
2000086e:	872e                	mv	a4,a1
	int dst_addr, src_addr, ua_off, ua_len;

	cur_len_bits = 5;
	rm_len = length;
	dst_addr = (int)dst;
	src_addr = (int)src;
20000870:	842e                	mv	s0,a1
static int flashProgram(char* dst, char *src, int length)
20000872:	ce06                	sw	ra,28(sp)
	ua_off = dst_addr & 0x3;
20000874:	00357593          	andi	a1,a0,3
static int flashProgram(char* dst, char *src, int length)
20000878:	84b2                	mv	s1,a2
2000087a:	832a                	mv	t1,a0
	ua_len = 4 - ua_off;
	ua_len = (ua_len > rm_len) ? rm_len:ua_len;

	if (ua_off > 0)
2000087c:	c19d                	beqz	a1,200008a2 <flashProgram.isra.0+0x3a>
	ua_len = 4 - ua_off;
2000087e:	4791                	li	a5,4
20000880:	40b78433          	sub	s0,a5,a1
	ua_len = (ua_len > rm_len) ? rm_len:ua_len;
20000884:	00865363          	bge	a2,s0,2000088a <flashProgram.isra.0+0x22>
20000888:	8432                	mv	s0,a2
	{
		dst_addr = dst_addr & (~0x3);
2000088a:	9971                	andi	a0,a0,-4
		flash_write_less_one_word(dst_addr, ua_off, src, ua_len);
2000088c:	86a2                	mv	a3,s0
2000088e:	863a                	mv	a2,a4
20000890:	c23a                	sw	a4,4(sp)
20000892:	c02a                	sw	a0,0(sp)
20000894:	3725                	jal	200007bc <flash_write_less_one_word>
		rm_len -= ua_len;
		dst_addr += 4; //word aligned
20000896:	4502                	lw	a0,0(sp)
		src_addr += ua_len;
20000898:	4712                	lw	a4,4(sp)
		rm_len -= ua_len;
2000089a:	8c81                	sub	s1,s1,s0
		dst_addr += 4; //word aligned
2000089c:	00450313          	addi	t1,a0,4
		src_addr += ua_len;
200008a0:	943a                	add	s0,s0,a4
	}

	while(rm_len >= 4)
	{
		int cur_tms = (rm_len >> cur_len_bits);
		for (int i = 0; i < cur_tms; i++)
200008a2:	c002                	sw	zero,0(sp)
200008a4:	4615                	li	a2,5
	while(rm_len >= 4)
200008a6:	468d                	li	a3,3
200008a8:	0296d663          	bge	a3,s1,200008d4 <flashProgram.isra.0+0x6c>
		int cur_tms = (rm_len >> cur_len_bits);
200008ac:	40c4d7b3          	sra	a5,s1,a2
		{
			int cur_src = src_addr;
			if (0 != (cur_src & 0x3))
			{//not word aligned
				memcpy(wdalignbuf, (void *)src_addr, (1 << cur_len_bits));
200008b0:	4685                	li	a3,1
		int cur_tms = (rm_len >> cur_len_bits);
200008b2:	c23e                	sw	a5,4(sp)
				memcpy(wdalignbuf, (void *)src_addr, (1 << cur_len_bits));
200008b4:	00c69633          	sll	a2,a3,a2
		for (int i = 0; i < cur_tms; i++)
200008b8:	4281                	li	t0,0
200008ba:	4792                	lw	a5,4(sp)
200008bc:	02579763          	bne	a5,t0,200008ea <flashProgram.isra.0+0x82>
200008c0:	4782                	lw	a5,0(sp)
			flash_page_program(dst_addr, (int *)cur_src, (1 << cur_len_bits));

			src_addr += (1 << cur_len_bits);
			dst_addr += (1 << cur_len_bits);
		}
	    rm_len = (rm_len & ((1 << cur_len_bits) - 1));
200008c2:	167d                	addi	a2,a2,-1
200008c4:	8cf1                	and	s1,s1,a2
200008c6:	00178693          	addi	a3,a5,1
200008ca:	4785                	li	a5,1
		if (5 == cur_len_bits)
		{
			cur_len_bits = 2;
200008cc:	4609                	li	a2,2
200008ce:	c03e                	sw	a5,0(sp)
		if (5 == cur_len_bits)
200008d0:	fcc69be3          	bne	a3,a2,200008a6 <flashProgram.isra.0+0x3e>
		{
			break;
		}
	}

	if (rm_len > 0)
200008d4:	04905b63          	blez	s1,2000092a <flashProgram.isra.0+0xc2>
	{
		flash_write_less_one_word(dst_addr, 0, (char *)src_addr, rm_len);
200008d8:	8622                	mv	a2,s0
	}

	return 0;
}
200008da:	4462                	lw	s0,24(sp)
200008dc:	40f2                	lw	ra,28(sp)
		flash_write_less_one_word(dst_addr, 0, (char *)src_addr, rm_len);
200008de:	86a6                	mv	a3,s1
}
200008e0:	44d2                	lw	s1,20(sp)
		flash_write_less_one_word(dst_addr, 0, (char *)src_addr, rm_len);
200008e2:	4581                	li	a1,0
200008e4:	851a                	mv	a0,t1
}
200008e6:	6105                	addi	sp,sp,32
		flash_write_less_one_word(dst_addr, 0, (char *)src_addr, rm_len);
200008e8:	bdd1                	j	200007bc <flash_write_less_one_word>
			if (0 != (cur_src & 0x3))
200008ea:	00347693          	andi	a3,s0,3
			int cur_src = src_addr;
200008ee:	85a2                	mv	a1,s0
			if (0 != (cur_src & 0x3))
200008f0:	c28d                	beqz	a3,20000912 <flashProgram.isra.0+0xaa>
				memcpy(wdalignbuf, (void *)src_addr, (1 << cur_len_bits));
200008f2:	200026b7          	lui	a3,0x20002
200008f6:	b1c68693          	addi	a3,a3,-1252 # 20001b1c <wdalignbuf>
200008fa:	8536                	mv	a0,a3
200008fc:	c816                	sw	t0,16(sp)
200008fe:	c61a                	sw	t1,12(sp)
20000900:	c432                	sw	a2,8(sp)
20000902:	f0004097          	auipc	ra,0xf0004
20000906:	746080e7          	jalr	1862(ra) # 10005048 <memcpy>
				cur_src = (int)wdalignbuf;
2000090a:	42c2                	lw	t0,16(sp)
2000090c:	4332                	lw	t1,12(sp)
2000090e:	4622                	lw	a2,8(sp)
20000910:	85aa                	mv	a1,a0
			flash_page_program(dst_addr, (int *)cur_src, (1 << cur_len_bits));
20000912:	851a                	mv	a0,t1
20000914:	c816                	sw	t0,16(sp)
20000916:	c632                	sw	a2,12(sp)
20000918:	c41a                	sw	t1,8(sp)
2000091a:	3591                	jal	2000075e <flash_page_program>
			src_addr += (1 << cur_len_bits);
2000091c:	4632                	lw	a2,12(sp)
			dst_addr += (1 << cur_len_bits);
2000091e:	4322                	lw	t1,8(sp)
		for (int i = 0; i < cur_tms; i++)
20000920:	42c2                	lw	t0,16(sp)
			src_addr += (1 << cur_len_bits);
20000922:	9432                	add	s0,s0,a2
			dst_addr += (1 << cur_len_bits);
20000924:	9332                	add	t1,t1,a2
		for (int i = 0; i < cur_tms; i++)
20000926:	0285                	addi	t0,t0,1
20000928:	bf49                	j	200008ba <flashProgram.isra.0+0x52>
}
2000092a:	40f2                	lw	ra,28(sp)
2000092c:	4462                	lw	s0,24(sp)
2000092e:	44d2                	lw	s1,20(sp)
20000930:	6105                	addi	sp,sp,32
20000932:	8082                	ret

20000934 <flash_write>:

__RAM_CODE_SECTION
void flash_write(uint32_t addr, uint8_t * buf, uint32_t len)
{
	#ifndef FAKE_FLASH
	flashProgram((char *)addr, (char *)buf,  len);
20000934:	bf15                	j	20000868 <flashProgram.isra.0>

20000936 <flashRead.isra.0>:
static int flashRead(char* dst, char *src, int length){
20000936:	fdc10113          	addi	sp,sp,-36
2000093a:	ce22                	sw	s0,28(sp)
2000093c:	cc26                	sw	s1,24(sp)
2000093e:	832e                	mv	t1,a1
	src_addr = (int)src;
20000940:	84ae                	mv	s1,a1
static int flashRead(char* dst, char *src, int length){
20000942:	d006                	sw	ra,32(sp)
	ua_off = src_addr & 0x3;
20000944:	898d                	andi	a1,a1,3
static int flashRead(char* dst, char *src, int length){
20000946:	87b2                	mv	a5,a2
20000948:	842a                	mv	s0,a0
	if (ua_off > 0)
2000094a:	c585                	beqz	a1,20000972 <flashRead.isra.0+0x3c>
	ua_len = 4 - ua_off;
2000094c:	4411                	li	s0,4
2000094e:	8c0d                	sub	s0,s0,a1
20000950:	82aa                	mv	t0,a0
	ua_len = (ua_len > rm_len) ? rm_len:ua_len;
20000952:	00865363          	bge	a2,s0,20000958 <flashRead.isra.0+0x22>
20000956:	8432                	mv	s0,a2
		src_addr = src_addr & (~0x3);
20000958:	ffc37493          	andi	s1,t1,-4
		flash_read_less_one_word(src_addr, ua_off, dst, ua_len);
2000095c:	86a2                	mv	a3,s0
2000095e:	8616                	mv	a2,t0
20000960:	8526                	mv	a0,s1
20000962:	c23e                	sw	a5,4(sp)
20000964:	c016                	sw	t0,0(sp)
20000966:	3b4d                	jal	20000718 <flash_read_less_one_word>
		rm_len -= ua_len;
20000968:	4792                	lw	a5,4(sp)
		dst_addr += ua_len;
2000096a:	4282                	lw	t0,0(sp)
		src_addr += 4;  //word aligned
2000096c:	0491                	addi	s1,s1,4
		rm_len -= ua_len;
2000096e:	8f81                	sub	a5,a5,s0
		dst_addr += ua_len;
20000970:	9416                	add	s0,s0,t0
			cur_len_bits = 2;
20000972:	4695                	li	a3,5
	while(rm_len >= 4)
20000974:	460d                	li	a2,3
20000976:	00f64e63          	blt	a2,a5,20000992 <flashRead.isra.0+0x5c>
	if (rm_len > 0)
2000097a:	08f05b63          	blez	a5,20000a10 <flashRead.isra.0+0xda>
		flash_read_less_one_word(src_addr, 0, (char *)dst_addr, rm_len);
2000097e:	8622                	mv	a2,s0
}
20000980:	4472                	lw	s0,28(sp)
20000982:	5082                	lw	ra,32(sp)
		flash_read_less_one_word(src_addr, 0, (char *)dst_addr, rm_len);
20000984:	8526                	mv	a0,s1
}
20000986:	44e2                	lw	s1,24(sp)
		flash_read_less_one_word(src_addr, 0, (char *)dst_addr, rm_len);
20000988:	86be                	mv	a3,a5
2000098a:	4581                	li	a1,0
}
2000098c:	02410113          	addi	sp,sp,36
		flash_read_less_one_word(src_addr, 0, (char *)dst_addr, rm_len);
20000990:	b361                	j	20000718 <flash_read_less_one_word>
		int cur_tms = (rm_len >> cur_len_bits);
20000992:	40d7d733          	sra	a4,a5,a3
20000996:	c03a                	sw	a4,0(sp)
		for (int i = 0; i < cur_tms; i++)
20000998:	4301                	li	t1,0
2000099a:	4702                	lw	a4,0(sp)
2000099c:	4605                	li	a2,1
2000099e:	00671e63          	bne	a4,t1,200009ba <flashRead.isra.0+0x84>
	    rm_len = (rm_len & ((1 << cur_len_bits) - 1));
200009a2:	00d61633          	sll	a2,a2,a3
200009a6:	167d                	addi	a2,a2,-1
		if (5 == cur_len_bits)
200009a8:	4595                	li	a1,5
	    rm_len = (rm_len & ((1 << cur_len_bits) - 1));
200009aa:	8ff1                	and	a5,a5,a2
200009ac:	4611                	li	a2,4
		if (5 == cur_len_bits)
200009ae:	04b68f63          	beq	a3,a1,20000a0c <flashRead.isra.0+0xd6>
		else if (4 == cur_len_bits)
200009b2:	fcc694e3          	bne	a3,a2,2000097a <flashRead.isra.0+0x44>
			cur_len_bits = 2;
200009b6:	4689                	li	a3,2
200009b8:	bf75                	j	20000974 <flashRead.isra.0+0x3e>
			if (0 != (cur_dst & 0x3))
200009ba:	00347513          	andi	a0,s0,3
			int cur_dst = dst_addr;
200009be:	85a2                	mv	a1,s0
			if (0 != (cur_dst & 0x3))
200009c0:	c509                	beqz	a0,200009ca <flashRead.isra.0+0x94>
				cur_dst = (int)wdalignbuf;
200009c2:	200025b7          	lui	a1,0x20002
200009c6:	b1c58593          	addi	a1,a1,-1252 # 20001b1c <wdalignbuf>
			flash_page_read(src_addr, (int *)cur_dst, (1 << cur_len_bits));
200009ca:	00d61633          	sll	a2,a2,a3
200009ce:	8526                	mv	a0,s1
200009d0:	ca3e                	sw	a5,20(sp)
200009d2:	c81a                	sw	t1,16(sp)
200009d4:	c636                	sw	a3,12(sp)
200009d6:	c432                	sw	a2,8(sp)
200009d8:	c22e                	sw	a1,4(sp)
200009da:	3331                	jal	200006e6 <flash_page_read>
			src_addr += (1 << cur_len_bits);
200009dc:	4622                	lw	a2,8(sp)
			if (cur_dst != dst_addr)
200009de:	4592                	lw	a1,4(sp)
200009e0:	46b2                	lw	a3,12(sp)
200009e2:	4342                	lw	t1,16(sp)
200009e4:	47d2                	lw	a5,20(sp)
			src_addr += (1 << cur_len_bits);
200009e6:	94b2                	add	s1,s1,a2
			if (cur_dst != dst_addr)
200009e8:	00b40f63          	beq	s0,a1,20000a06 <flashRead.isra.0+0xd0>
				memcpy((void *)dst_addr, (void *)cur_dst, (1 << cur_len_bits));
200009ec:	8522                	mv	a0,s0
200009ee:	c83e                	sw	a5,16(sp)
200009f0:	c61a                	sw	t1,12(sp)
200009f2:	c436                	sw	a3,8(sp)
200009f4:	c232                	sw	a2,4(sp)
200009f6:	f0004097          	auipc	ra,0xf0004
200009fa:	652080e7          	jalr	1618(ra) # 10005048 <memcpy>
200009fe:	47c2                	lw	a5,16(sp)
20000a00:	4332                	lw	t1,12(sp)
20000a02:	46a2                	lw	a3,8(sp)
20000a04:	4612                	lw	a2,4(sp)
			dst_addr += (1 << cur_len_bits);
20000a06:	9432                	add	s0,s0,a2
		for (int i = 0; i < cur_tms; i++)
20000a08:	0305                	addi	t1,t1,1
20000a0a:	bf41                	j	2000099a <flashRead.isra.0+0x64>
			cur_len_bits = 4;
20000a0c:	86b2                	mv	a3,a2
20000a0e:	b79d                	j	20000974 <flashRead.isra.0+0x3e>
}
20000a10:	5082                	lw	ra,32(sp)
20000a12:	4472                	lw	s0,28(sp)
20000a14:	44e2                	lw	s1,24(sp)
20000a16:	02410113          	addi	sp,sp,36
20000a1a:	8082                	ret

20000a1c <flash_read>:
{
20000a1c:	87ae                	mv	a5,a1
	flashRead((char *)buf, (char *)addr, len);
20000a1e:	85aa                	mv	a1,a0
20000a20:	853e                	mv	a0,a5
20000a22:	bf11                	j	20000936 <flashRead.isra.0>

20000a24 <RADIO_DMA_Handler>:
{
20000a24:	fd810113          	addi	sp,sp,-40
20000a28:	d206                	sw	ra,36(sp)
20000a2a:	d016                	sw	t0,32(sp)
20000a2c:	ce1a                	sw	t1,28(sp)
20000a2e:	cc1e                	sw	t2,24(sp)
20000a30:	ca2a                	sw	a0,20(sp)
20000a32:	c82e                	sw	a1,16(sp)
20000a34:	c632                	sw	a2,12(sp)
20000a36:	c436                	sw	a3,8(sp)
20000a38:	c23a                	sw	a4,4(sp)
20000a3a:	c03e                	sw	a5,0(sp)
    RF_2G4_RADIO_Handler();
20000a3c:	2451                	jal	20000cc0 <RF_2G4_RADIO_Handler>
}
20000a3e:	5092                	lw	ra,36(sp)
20000a40:	5282                	lw	t0,32(sp)
20000a42:	4372                	lw	t1,28(sp)
20000a44:	43e2                	lw	t2,24(sp)
20000a46:	4552                	lw	a0,20(sp)
20000a48:	45c2                	lw	a1,16(sp)
20000a4a:	4632                	lw	a2,12(sp)
20000a4c:	46a2                	lw	a3,8(sp)
20000a4e:	4712                	lw	a4,4(sp)
20000a50:	4782                	lw	a5,0(sp)
20000a52:	02810113          	addi	sp,sp,40
20000a56:	30200073          	mret

20000a5a <GPIO_Handler>:
{
20000a5a:	fd810113          	addi	sp,sp,-40
20000a5e:	c03e                	sw	a5,0(sp)
	NVIC_EnableIRQ(GPIO_IRQn);

}
uint32_t gpio_get_int_status(void)
{
	return GPIO_INTR->GPIO_MIS;
20000a60:	400107b7          	lui	a5,0x40010
20000a64:	14078793          	addi	a5,a5,320 # 40010140 <__StackTop+0x2000c140>
20000a68:	c23a                	sw	a4,4(sp)
20000a6a:	5398                	lw	a4,32(a5)
20000a6c:	d206                	sw	ra,36(sp)
20000a6e:	d016                	sw	t0,32(sp)
20000a70:	ce1a                	sw	t1,28(sp)
20000a72:	cc1e                	sw	t2,24(sp)
20000a74:	ca2a                	sw	a0,20(sp)
20000a76:	c82e                	sw	a1,16(sp)
20000a78:	c632                	sw	a2,12(sp)
20000a7a:	c436                	sw	a3,8(sp)
    if (status & IR_RECEIVER_PIN) {
20000a7c:	8b09                	andi	a4,a4,2
20000a7e:	cb11                	beqz	a4,20000a92 <GPIO_Handler+0x38>
}
void gpio_int_clear(uint32_t gpio_bits)
{
	GPIO_INTR->GPIO_MIS |= gpio_bits;;
20000a80:	5398                	lw	a4,32(a5)
20000a82:	00276713          	ori	a4,a4,2
20000a86:	d398                	sw	a4,32(a5)
	GPIO_INTR->GPIO_IS |= gpio_bits;
20000a88:	4b98                	lw	a4,16(a5)
20000a8a:	00276713          	ori	a4,a4,2
20000a8e:	cb98                	sw	a4,16(a5)
        ir_isr();
20000a90:	3625                	jal	200005b8 <ir_isr>
}
20000a92:	5092                	lw	ra,36(sp)
20000a94:	5282                	lw	t0,32(sp)
20000a96:	4372                	lw	t1,28(sp)
20000a98:	43e2                	lw	t2,24(sp)
20000a9a:	4552                	lw	a0,20(sp)
20000a9c:	45c2                	lw	a1,16(sp)
20000a9e:	4632                	lw	a2,12(sp)
20000aa0:	46a2                	lw	a3,8(sp)
20000aa2:	4712                	lw	a4,4(sp)
20000aa4:	4782                	lw	a5,0(sp)
20000aa6:	02810113          	addi	sp,sp,40
20000aaa:	30200073          	mret

20000aae <rf_2g4_rx_handler>:
    uint8_t nx = (uint8_t)((rxq_wr + 1U) % RXQ_NUM);
20000aae:	200017b7          	lui	a5,0x20001
20000ab2:	7ec78793          	addi	a5,a5,2028 # 200017ec <__data_end__>
20000ab6:	4f47c683          	lbu	a3,1268(a5)
20000aba:	4731                	li	a4,12
20000abc:	0685                	addi	a3,a3,1
20000abe:	02e6f6b3          	remu	a3,a3,a4
    rf_rx_frames++;
20000ac2:	5207a703          	lw	a4,1312(a5)
20000ac6:	0705                	addi	a4,a4,1
20000ac8:	52e7a023          	sw	a4,1312(a5)
    if (nx == rxq_rd) return;                       /* 꽉 참 */
20000acc:	4887c703          	lbu	a4,1160(a5)
20000ad0:	06d70863          	beq	a4,a3,20000b40 <rf_2g4_rx_handler+0x92>
    rxq[rxq_wr].group = d[15];
20000ad4:	4f47c703          	lbu	a4,1268(a5)
20000ad8:	00f54603          	lbu	a2,15(a0)
20000adc:	070e                	slli	a4,a4,0x3
20000ade:	973e                	add	a4,a4,a5
20000ae0:	48c70623          	sb	a2,1164(a4)
    rxq[rxq_wr].id    = d[16];
20000ae4:	4f47c703          	lbu	a4,1268(a5)
20000ae8:	01054603          	lbu	a2,16(a0)
20000aec:	070e                	slli	a4,a4,0x3
20000aee:	973e                	add	a4,a4,a5
20000af0:	48c706a3          	sb	a2,1165(a4)
    rxq[rxq_wr].type  = d[17];
20000af4:	4f47c703          	lbu	a4,1268(a5)
20000af8:	01154603          	lbu	a2,17(a0)
20000afc:	070e                	slli	a4,a4,0x3
20000afe:	973e                	add	a4,a4,a5
20000b00:	48c70723          	sb	a2,1166(a4)
    rxq[rxq_wr].data  = ((uint32_t)d[18] << 24) | ((uint32_t)d[19] << 16) |
20000b04:	01254703          	lbu	a4,18(a0)
20000b08:	01354583          	lbu	a1,19(a0)
20000b0c:	4f47c603          	lbu	a2,1268(a5)
20000b10:	0762                	slli	a4,a4,0x18
20000b12:	05c2                	slli	a1,a1,0x10
20000b14:	8f4d                	or	a4,a4,a1
                        ((uint32_t)d[20] << 8)  |  (uint32_t)d[21];
20000b16:	01554583          	lbu	a1,21(a0)
    rxq[rxq_wr].data  = ((uint32_t)d[18] << 24) | ((uint32_t)d[19] << 16) |
20000b1a:	060e                	slli	a2,a2,0x3
20000b1c:	963e                	add	a2,a2,a5
                        ((uint32_t)d[20] << 8)  |  (uint32_t)d[21];
20000b1e:	8f4d                	or	a4,a4,a1
20000b20:	01454583          	lbu	a1,20(a0)
20000b24:	05a2                	slli	a1,a1,0x8
20000b26:	8f4d                	or	a4,a4,a1
    rxq[rxq_wr].data  = ((uint32_t)d[18] << 24) | ((uint32_t)d[19] << 16) |
20000b28:	48e62823          	sw	a4,1168(a2)
    rxq[rxq_wr].press = d[22];
20000b2c:	4f47c703          	lbu	a4,1268(a5)
20000b30:	01654603          	lbu	a2,22(a0)
    rxq_wr = nx;
20000b34:	4ed78a23          	sb	a3,1268(a5)
    rxq[rxq_wr].press = d[22];
20000b38:	070e                	slli	a4,a4,0x3
20000b3a:	973e                	add	a4,a4,a5
20000b3c:	48c707a3          	sb	a2,1167(a4)
}
20000b40:	8082                	ret

20000b42 <poweron_unused_gpio_mask_parse_and_set>:
20000b42:	1171                	addi	sp,sp,-4
20000b44:	c022                	sw	s0,0(sp)
20000b46:	40010337          	lui	t1,0x40010
20000b4a:	03032703          	lw	a4,48(t1) # 40010030 <__StackTop+0x2000c030>
20000b4e:	fff54793          	not	a5,a0
20000b52:	8ff9                	and	a5,a5,a4
20000b54:	02f32823          	sw	a5,48(t1)
20000b58:	20030313          	addi	t1,t1,512
20000b5c:	4291                	li	t0,4
20000b5e:	40010437          	lui	s0,0x40010
20000b62:	21840413          	addi	s0,s0,536 # 40010218 <__StackTop+0x2000c218>
20000b66:	a025                	j	20000b8e <poweron_unused_gpio_mask_parse_and_set+0x4c>
20000b68:	8105                	srli	a0,a0,0x1
20000b6a:	0722                	slli	a4,a4,0x8
20000b6c:	06a2                	slli	a3,a3,0x8
20000b6e:	0785                	addi	a5,a5,1
20000b70:	00578a63          	beq	a5,t0,20000b84 <poweron_unused_gpio_mask_parse_and_set+0x42>
20000b74:	00157593          	andi	a1,a0,1
20000b78:	d9e5                	beqz	a1,20000b68 <poweron_unused_gpio_mask_parse_and_set+0x26>
20000b7a:	fff74593          	not	a1,a4
20000b7e:	8e6d                	and	a2,a2,a1
20000b80:	8e55                	or	a2,a2,a3
20000b82:	b7dd                	j	20000b68 <poweron_unused_gpio_mask_parse_and_set+0x26>
20000b84:	00c3a023          	sw	a2,0(t2)
20000b88:	0311                	addi	t1,t1,4
20000b8a:	00830b63          	beq	t1,s0,20000ba0 <poweron_unused_gpio_mask_parse_and_set+0x5e>
20000b8e:	839a                	mv	t2,t1
20000b90:	00032603          	lw	a2,0(t1)
20000b94:	0a000693          	li	a3,160
20000b98:	0ff00713          	li	a4,255
20000b9c:	4781                	li	a5,0
20000b9e:	bfd9                	j	20000b74 <poweron_unused_gpio_mask_parse_and_set+0x32>
20000ba0:	4402                	lw	s0,0(sp)
20000ba2:	0111                	addi	sp,sp,4
20000ba4:	8082                	ret

20000ba6 <delay_us>:
20000ba6:	1171                	addi	sp,sp,-4
20000ba8:	420007b7          	lui	a5,0x42000
20000bac:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
20000bb0:	c03e                	sw	a5,0(sp)
20000bb2:	420006b7          	lui	a3,0x42000
20000bb6:	1046a783          	lw	a5,260(a3) # 42000104 <__StackTop+0x21ffc104>
20000bba:	4702                	lw	a4,0(sp)
20000bbc:	8f99                	sub	a5,a5,a4
20000bbe:	fea7ece3          	bltu	a5,a0,20000bb6 <delay_us+0x10>
20000bc2:	0111                	addi	sp,sp,4
20000bc4:	8082                	ret

20000bc6 <delay_ms>:
20000bc6:	1171                	addi	sp,sp,-4
20000bc8:	c006                	sw	ra,0(sp)
20000bca:	3e800793          	li	a5,1000
20000bce:	02f50533          	mul	a0,a0,a5
20000bd2:	3fd1                	jal	20000ba6 <delay_us>
20000bd4:	4082                	lw	ra,0(sp)
20000bd6:	0111                	addi	sp,sp,4
20000bd8:	8082                	ret

20000bda <omw_svc_2g4_update_rx_to>:
20000bda:	200027b7          	lui	a5,0x20002
20000bde:	eb478793          	addi	a5,a5,-332 # 20001eb4 <rf_2g4_rx_pkt_desc>
20000be2:	0007a023          	sw	zero,0(a5)
20000be6:	0542                	slli	a0,a0,0x10
20000be8:	09056513          	ori	a0,a0,144
20000bec:	c3c8                	sw	a0,4(a5)
20000bee:	8082                	ret

20000bf0 <omw_svc_2g4_set_access_word>:
20000bf0:	1131                	addi	sp,sp,-20
20000bf2:	c806                	sw	ra,16(sp)
20000bf4:	c622                	sw	s0,12(sp)
20000bf6:	c426                	sw	s1,8(sp)
20000bf8:	200027b7          	lui	a5,0x20002
20000bfc:	e6a7a623          	sw	a0,-404(a5) # 20001e6c <rf_2g4_mgr+0x4>
20000c00:	420007b7          	lui	a5,0x42000
20000c04:	4fbc                	lw	a5,88(a5)
20000c06:	83a1                	srli	a5,a5,0x8
20000c08:	8b85                	andi	a5,a5,1
20000c0a:	c7d1                	beqz	a5,20000c96 <omw_svc_2g4_set_access_word+0xa6>
20000c0c:	4401                	li	s0,0
20000c0e:	200004b7          	lui	s1,0x20000
20000c12:	200027b7          	lui	a5,0x20002
20000c16:	e6878793          	addi	a5,a5,-408 # 20001e68 <rf_2g4_mgr>
20000c1a:	c23e                	sw	a5,4(sp)
20000c1c:	12c4a783          	lw	a5,300(s1) # 2000012c <reversed_access>
20000c20:	97a2                	add	a5,a5,s0
20000c22:	c03e                	sw	a5,0(sp)
20000c24:	4712                	lw	a4,4(sp)
20000c26:	008707b3          	add	a5,a4,s0
20000c2a:	0047c503          	lbu	a0,4(a5)
20000c2e:	f0003097          	auipc	ra,0xf0003
20000c32:	4b2080e7          	jalr	1202(ra) # 100040e0 <reverse8>
20000c36:	4782                	lw	a5,0(sp)
20000c38:	00a78023          	sb	a0,0(a5)
20000c3c:	0405                	addi	s0,s0,1
20000c3e:	4791                	li	a5,4
20000c40:	fcf41ee3          	bne	s0,a5,20000c1c <omw_svc_2g4_set_access_word+0x2c>
20000c44:	200007b7          	lui	a5,0x20000
20000c48:	12c7a783          	lw	a5,300(a5) # 2000012c <reversed_access>
20000c4c:	4398                	lw	a4,0(a5)
20000c4e:	420007b7          	lui	a5,0x42000
20000c52:	08e7a023          	sw	a4,128(a5) # 42000080 <__StackTop+0x21ffc080>
20000c56:	200027b7          	lui	a5,0x20002
20000c5a:	e6c7c783          	lbu	a5,-404(a5) # 20001e6c <rf_2g4_mgr+0x4>
20000c5e:	8b85                	andi	a5,a5,1
20000c60:	40f007b3          	neg	a5,a5
20000c64:	fab7f793          	andi	a5,a5,-85
20000c68:	0aa78793          	addi	a5,a5,170
20000c6c:	200026b7          	lui	a3,0x20002
20000c70:	ea468693          	addi	a3,a3,-348 # 20001ea4 <rf_2g4_preamble>
20000c74:	0ff7f793          	zext.b	a5,a5
20000c78:	00879713          	slli	a4,a5,0x8
20000c7c:	97ba                	add	a5,a5,a4
20000c7e:	01079713          	slli	a4,a5,0x10
20000c82:	97ba                	add	a5,a5,a4
20000c84:	c29c                	sw	a5,0(a3)
20000c86:	c2dc                	sw	a5,4(a3)
20000c88:	c69c                	sw	a5,8(a3)
20000c8a:	c6dc                	sw	a5,12(a3)
20000c8c:	40c2                	lw	ra,16(sp)
20000c8e:	4432                	lw	s0,12(sp)
20000c90:	44a2                	lw	s1,8(sp)
20000c92:	0151                	addi	sp,sp,20
20000c94:	8082                	ret
20000c96:	420007b7          	lui	a5,0x42000
20000c9a:	08a7a023          	sw	a0,128(a5) # 42000080 <__StackTop+0x21ffc080>
20000c9e:	bf65                	j	20000c56 <omw_svc_2g4_set_access_word+0x66>

20000ca0 <omw_svc_2g4_get_sync_time>:
20000ca0:	420007b7          	lui	a5,0x42000
20000ca4:	5fc8                	lw	a0,60(a5)
20000ca6:	8082                	ret

20000ca8 <omw_svc_2g4_get_pend_time>:
20000ca8:	420007b7          	lui	a5,0x42000
20000cac:	43a8                	lw	a0,64(a5)
20000cae:	8082                	ret

20000cb0 <omw_svc_24g_is_txrx_idle>:
20000cb0:	420007b7          	lui	a5,0x42000
20000cb4:	43c8                	lw	a0,4(a5)
20000cb6:	8909                	andi	a0,a0,2
20000cb8:	8082                	ret
20000cba:	8082                	ret
20000cbc:	8082                	ret

20000cbe <omw_svc_24g_sync_end>:
20000cbe:	8082                	ret

20000cc0 <RF_2G4_RADIO_Handler>:
20000cc0:	1141                	addi	sp,sp,-16
20000cc2:	c606                	sw	ra,12(sp)
20000cc4:	c422                	sw	s0,8(sp)
20000cc6:	c226                	sw	s1,4(sp)
20000cc8:	420007b7          	lui	a5,0x42000
20000ccc:	4705                	li	a4,1
20000cce:	06e78223          	sb	a4,100(a5) # 42000064 <__StackTop+0x21ffc064>
20000cd2:	43c0                	lw	s0,4(a5)
20000cd4:	01041793          	slli	a5,s0,0x10
20000cd8:	83c1                	srli	a5,a5,0x10
20000cda:	c03e                	sw	a5,0(sp)
20000cdc:	00847493          	andi	s1,s0,8
20000ce0:	8811                	andi	s0,s0,4
20000ce2:	200007b7          	lui	a5,0x20000
20000ce6:	1287c783          	lbu	a5,296(a5) # 20000128 <is_rx>
20000cea:	0ff7f793          	zext.b	a5,a5
20000cee:	cfdd                	beqz	a5,20000dac <RF_2G4_RADIO_Handler+0xec>
20000cf0:	200027b7          	lui	a5,0x20002
20000cf4:	e617c783          	lbu	a5,-415(a5) # 20001e61 <is_sync>
20000cf8:	0ff7f793          	zext.b	a5,a5
20000cfc:	ebc5                	bnez	a5,20000dac <RF_2G4_RADIO_Handler+0xec>
20000cfe:	04049a63          	bnez	s1,20000d52 <RF_2G4_RADIO_Handler+0x92>
20000d02:	200027b7          	lui	a5,0x20002
20000d06:	f407a023          	sw	zero,-192(a5) # 20001f40 <rf_stop_desc>
20000d0a:	42001737          	lui	a4,0x42001
20000d0e:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
20000d12:	0ff7f793          	zext.b	a5,a5
20000d16:	20002637          	lui	a2,0x20002
20000d1a:	f4f62223          	sw	a5,-188(a2) # 20001f44 <rssi>
20000d1e:	1ec74783          	lbu	a5,492(a4)
20000d22:	0ff7f793          	zext.b	a5,a5
20000d26:	200026b7          	lui	a3,0x20002
20000d2a:	f4f6a423          	sw	a5,-184(a3) # 20001f48 <rx_gain>
20000d2e:	00070023          	sb	zero,0(a4)
20000d32:	420007b7          	lui	a5,0x42000
20000d36:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
20000d3a:	200027b7          	lui	a5,0x20002
20000d3e:	f3c7c783          	lbu	a5,-196(a5) # 20001f3c <rf_2g4_wait_ack>
20000d42:	4705                	li	a4,1
20000d44:	0ae79763          	bne	a5,a4,20000df2 <RF_2G4_RADIO_Handler+0x132>
20000d48:	200027b7          	lui	a5,0x20002
20000d4c:	f2078e23          	sb	zero,-196(a5) # 20001f3c <rf_2g4_wait_ack>
20000d50:	a8e9                	j	20000e2a <RF_2G4_RADIO_Handler+0x16a>
20000d52:	37b5                	jal	20000cbe <omw_svc_24g_sync_end>
20000d54:	200027b7          	lui	a5,0x20002
20000d58:	4705                	li	a4,1
20000d5a:	e6e780a3          	sb	a4,-415(a5) # 20001e61 <is_sync>
20000d5e:	4782                	lw	a5,0(sp)
20000d60:	8b89                	andi	a5,a5,2
20000d62:	cbfd                	beqz	a5,20000e58 <RF_2G4_RADIO_Handler+0x198>
20000d64:	200027b7          	lui	a5,0x20002
20000d68:	f407a023          	sw	zero,-192(a5) # 20001f40 <rf_stop_desc>
20000d6c:	42001737          	lui	a4,0x42001
20000d70:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
20000d74:	0ff7f793          	zext.b	a5,a5
20000d78:	20002637          	lui	a2,0x20002
20000d7c:	f4f62223          	sw	a5,-188(a2) # 20001f44 <rssi>
20000d80:	1ec74783          	lbu	a5,492(a4)
20000d84:	0ff7f793          	zext.b	a5,a5
20000d88:	200026b7          	lui	a3,0x20002
20000d8c:	f4f6a423          	sw	a5,-184(a3) # 20001f48 <rx_gain>
20000d90:	00070023          	sb	zero,0(a4)
20000d94:	420007b7          	lui	a5,0x42000
20000d98:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
20000d9c:	200027b7          	lui	a5,0x20002
20000da0:	f3c7c783          	lbu	a5,-196(a5) # 20001f3c <rf_2g4_wait_ack>
20000da4:	4705                	li	a4,1
20000da6:	04e79663          	bne	a5,a4,20000df2 <RF_2G4_RADIO_Handler+0x132>
20000daa:	a0ad                	j	20000e14 <RF_2G4_RADIO_Handler+0x154>
20000dac:	200027b7          	lui	a5,0x20002
20000db0:	f407a023          	sw	zero,-192(a5) # 20001f40 <rf_stop_desc>
20000db4:	42001737          	lui	a4,0x42001
20000db8:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
20000dbc:	0ff7f793          	zext.b	a5,a5
20000dc0:	20002637          	lui	a2,0x20002
20000dc4:	f4f62223          	sw	a5,-188(a2) # 20001f44 <rssi>
20000dc8:	1ec74783          	lbu	a5,492(a4)
20000dcc:	0ff7f793          	zext.b	a5,a5
20000dd0:	200026b7          	lui	a3,0x20002
20000dd4:	f4f6a423          	sw	a5,-184(a3) # 20001f48 <rx_gain>
20000dd8:	00070023          	sb	zero,0(a4)
20000ddc:	420007b7          	lui	a5,0x42000
20000de0:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
20000de4:	200027b7          	lui	a5,0x20002
20000de8:	f3c7c783          	lbu	a5,-196(a5) # 20001f3c <rf_2g4_wait_ack>
20000dec:	4705                	li	a4,1
20000dee:	02e78263          	beq	a5,a4,20000e12 <RF_2G4_RADIO_Handler+0x152>
20000df2:	4709                	li	a4,2
20000df4:	06e78763          	beq	a5,a4,20000e62 <RF_2G4_RADIO_Handler+0x1a2>
20000df8:	470d                	li	a4,3
20000dfa:	08e78263          	beq	a5,a4,20000e7e <RF_2G4_RADIO_Handler+0x1be>
20000dfe:	200027b7          	lui	a5,0x20002
20000e02:	e7a7c783          	lbu	a5,-390(a5) # 20001e7a <rf_2g4_mgr+0x12>
20000e06:	c3d5                	beqz	a5,20000eaa <RF_2G4_RADIO_Handler+0x1ea>
20000e08:	0a048963          	beqz	s1,20000eba <RF_2G4_RADIO_Handler+0x1fa>
20000e0c:	0a041763          	bnez	s0,20000eba <RF_2G4_RADIO_Handler+0x1fa>
20000e10:	a871                	j	20000eac <RF_2G4_RADIO_Handler+0x1ec>
20000e12:	d89d                	beqz	s1,20000d48 <RF_2G4_RADIO_Handler+0x88>
20000e14:	200027b7          	lui	a5,0x20002
20000e18:	f2078e23          	sb	zero,-196(a5) # 20001f3c <rf_2g4_wait_ack>
20000e1c:	200027b7          	lui	a5,0x20002
20000e20:	e6878793          	addi	a5,a5,-408 # 20001e68 <rf_2g4_mgr>
20000e24:	4705                	li	a4,1
20000e26:	02e78823          	sb	a4,48(a5)
20000e2a:	200027b7          	lui	a5,0x20002
20000e2e:	e6878793          	addi	a5,a5,-408 # 20001e68 <rf_2g4_mgr>
20000e32:	020787a3          	sb	zero,47(a5)
20000e36:	200007b7          	lui	a5,0x20000
20000e3a:	1287c783          	lbu	a5,296(a5) # 20000128 <is_rx>
20000e3e:	0ff7f793          	zext.b	a5,a5
20000e42:	c3b9                	beqz	a5,20000e88 <RF_2G4_RADIO_Handler+0x1c8>
20000e44:	200007b7          	lui	a5,0x20000
20000e48:	12078423          	sb	zero,296(a5) # 20000128 <is_rx>
20000e4c:	4505                	li	a0,1
20000e4e:	c099                	beqz	s1,20000e54 <RF_2G4_RADIO_Handler+0x194>
20000e50:	00803533          	snez	a0,s0
20000e54:	0fd000ef          	jal	20001750 <omw_svc_24g_rx_end>
20000e58:	40b2                	lw	ra,12(sp)
20000e5a:	4422                	lw	s0,8(sp)
20000e5c:	4492                	lw	s1,4(sp)
20000e5e:	0141                	addi	sp,sp,16
20000e60:	8082                	ret
20000e62:	200027b7          	lui	a5,0x20002
20000e66:	e7a7c783          	lbu	a5,-390(a5) # 20001e7a <rf_2g4_mgr+0x12>
20000e6a:	c395                	beqz	a5,20000e8e <RF_2G4_RADIO_Handler+0x1ce>
20000e6c:	00048463          	beqz	s1,20000e74 <RF_2G4_RADIO_Handler+0x1b4>
20000e70:	02040063          	beqz	s0,20000e90 <RF_2G4_RADIO_Handler+0x1d0>
20000e74:	200027b7          	lui	a5,0x20002
20000e78:	f2078e23          	sb	zero,-196(a5) # 20001f3c <rf_2g4_wait_ack>
20000e7c:	b77d                	j	20000e2a <RF_2G4_RADIO_Handler+0x16a>
20000e7e:	200027b7          	lui	a5,0x20002
20000e82:	f2078e23          	sb	zero,-196(a5) # 20001f3c <rf_2g4_wait_ack>
20000e86:	b755                	j	20000e2a <RF_2G4_RADIO_Handler+0x16a>
20000e88:	0b5000ef          	jal	2000173c <omw_svc_24g_tx_end>
20000e8c:	b7f1                	j	20000e58 <RF_2G4_RADIO_Handler+0x198>
20000e8e:	d0fd                	beqz	s1,20000e74 <RF_2G4_RADIO_Handler+0x1b4>
20000e90:	200027b7          	lui	a5,0x20002
20000e94:	470d                	li	a4,3
20000e96:	f2e78e23          	sb	a4,-196(a5) # 20001f3c <rf_2g4_wait_ack>
20000e9a:	200027b7          	lui	a5,0x20002
20000e9e:	e6878793          	addi	a5,a5,-408 # 20001e68 <rf_2g4_mgr>
20000ea2:	4705                	li	a4,1
20000ea4:	02e78823          	sb	a4,48(a5)
20000ea8:	b779                	j	20000e36 <RF_2G4_RADIO_Handler+0x176>
20000eaa:	c881                	beqz	s1,20000eba <RF_2G4_RADIO_Handler+0x1fa>
20000eac:	200027b7          	lui	a5,0x20002
20000eb0:	e6878793          	addi	a5,a5,-408 # 20001e68 <rf_2g4_mgr>
20000eb4:	4705                	li	a4,1
20000eb6:	02e78823          	sb	a4,48(a5)
20000eba:	200027b7          	lui	a5,0x20002
20000ebe:	f3c7c783          	lbu	a5,-196(a5) # 20001f3c <rf_2g4_wait_ack>
20000ec2:	fbb5                	bnez	a5,20000e36 <RF_2G4_RADIO_Handler+0x176>
20000ec4:	b79d                	j	20000e2a <RF_2G4_RADIO_Handler+0x16a>

20000ec6 <omw_svc_2g4_rx_data>:
20000ec6:	1151                	addi	sp,sp,-12
20000ec8:	c406                	sw	ra,8(sp)
20000eca:	c222                	sw	s0,4(sp)
20000ecc:	c026                	sw	s1,0(sp)
20000ece:	87ae                	mv	a5,a1
20000ed0:	4405                	li	s0,1
20000ed2:	20002737          	lui	a4,0x20002
20000ed6:	e6870713          	addi	a4,a4,-408 # 20001e68 <rf_2g4_mgr>
20000eda:	028707a3          	sb	s0,47(a4)
20000ede:	20000737          	lui	a4,0x20000
20000ee2:	12870423          	sb	s0,296(a4) # 20000128 <is_rx>
20000ee6:	20002737          	lui	a4,0x20002
20000eea:	e60700a3          	sb	zero,-415(a4) # 20001e61 <is_sync>
20000eee:	20002737          	lui	a4,0x20002
20000ef2:	e6074703          	lbu	a4,-416(a4) # 20001e60 <autolen_pkt_desc_offset>
20000ef6:	0709                	addi	a4,a4,2
20000ef8:	0ff77713          	zext.b	a4,a4
20000efc:	00371593          	slli	a1,a4,0x3
20000f00:	20002737          	lui	a4,0x20002
20000f04:	eb470713          	addi	a4,a4,-332 # 20001eb4 <rf_2g4_rx_pkt_desc>
20000f08:	972e                	add	a4,a4,a1
20000f0a:	c308                	sw	a0,0(a4)
20000f0c:	078e                	slli	a5,a5,0x3
20000f0e:	17fd                	addi	a5,a5,-1
20000f10:	07c2                	slli	a5,a5,0x10
20000f12:	00475583          	lhu	a1,4(a4)
20000f16:	8fcd                	or	a5,a5,a1
20000f18:	c35c                	sw	a5,4(a4)
20000f1a:	06c2                	slli	a3,a3,0x10
20000f1c:	82c1                	srli	a3,a3,0x10
20000f1e:	420004b7          	lui	s1,0x42000
20000f22:	00d49a23          	sh	a3,20(s1) # 42000014 <__StackTop+0x21ffc014>
20000f26:	85b2                	mv	a1,a2
20000f28:	20000537          	lui	a0,0x20000
20000f2c:	3bc50513          	addi	a0,a0,956 # 200003bc <rf_common_desc_rx_setfreq>
20000f30:	240d                	jal	20001152 <RADIO_CommonDescInit_SetFreq>
20000f32:	20002737          	lui	a4,0x20002
20000f36:	200007b7          	lui	a5,0x20000
20000f3a:	1a078793          	addi	a5,a5,416 # 200001a0 <rf_call_desc_list_rx_process+0x38>
20000f3e:	f4f72023          	sw	a5,-192(a4) # 20001f40 <rf_stop_desc>
20000f42:	200007b7          	lui	a5,0x20000
20000f46:	13078793          	addi	a5,a5,304 # 20000130 <rf_2g4_call_desc_list_rx>
20000f4a:	c4dc                	sw	a5,12(s1)
20000f4c:	c080                	sw	s0,0(s1)
20000f4e:	40a2                	lw	ra,8(sp)
20000f50:	4412                	lw	s0,4(sp)
20000f52:	4482                	lw	s1,0(sp)
20000f54:	0131                	addi	sp,sp,12
20000f56:	8082                	ret

20000f58 <omw_svc_2g4_tx_data>:
20000f58:	1151                	addi	sp,sp,-12
20000f5a:	c406                	sw	ra,8(sp)
20000f5c:	c222                	sw	s0,4(sp)
20000f5e:	c026                	sw	s1,0(sp)
20000f60:	8436                	mv	s0,a3
20000f62:	4485                	li	s1,1
20000f64:	20002737          	lui	a4,0x20002
20000f68:	e6870713          	addi	a4,a4,-408 # 20001e68 <rf_2g4_mgr>
20000f6c:	029707a3          	sb	s1,47(a4)
20000f70:	20000737          	lui	a4,0x20000
20000f74:	12070423          	sb	zero,296(a4) # 20000128 <is_rx>
20000f78:	20002737          	lui	a4,0x20002
20000f7c:	e6074703          	lbu	a4,-416(a4) # 20001e60 <autolen_pkt_desc_offset>
20000f80:	0709                	addi	a4,a4,2
20000f82:	0ff77713          	zext.b	a4,a4
20000f86:	200026b7          	lui	a3,0x20002
20000f8a:	eeb69c23          	sh	a1,-264(a3) # 20001ef8 <rf_2g4_trans_len>
20000f8e:	00371693          	slli	a3,a4,0x3
20000f92:	20002737          	lui	a4,0x20002
20000f96:	efc70713          	addi	a4,a4,-260 # 20001efc <rf_2g4_tx_pkt_desc>
20000f9a:	9736                	add	a4,a4,a3
20000f9c:	c308                	sw	a0,0(a4)
20000f9e:	00359793          	slli	a5,a1,0x3
20000fa2:	17fd                	addi	a5,a5,-1
20000fa4:	07c2                	slli	a5,a5,0x10
20000fa6:	00475683          	lhu	a3,4(a4)
20000faa:	8fd5                	or	a5,a5,a3
20000fac:	c35c                	sw	a5,4(a4)
20000fae:	85b2                	mv	a1,a2
20000fb0:	20000537          	lui	a0,0x20000
20000fb4:	44c50513          	addi	a0,a0,1100 # 2000044c <rf_common_desc_tx_setfreq>
20000fb8:	2a69                	jal	20001152 <RADIO_CommonDescInit_SetFreq>
20000fba:	20002737          	lui	a4,0x20002
20000fbe:	200007b7          	lui	a5,0x20000
20000fc2:	20078793          	addi	a5,a5,512 # 20000200 <rf_call_desc_list_tx_process+0x48>
20000fc6:	f4f72023          	sw	a5,-192(a4) # 20001f40 <rf_stop_desc>
20000fca:	0442                	slli	s0,s0,0x10
20000fcc:	8041                	srli	s0,s0,0x10
20000fce:	420007b7          	lui	a5,0x42000
20000fd2:	00879a23          	sh	s0,20(a5) # 42000014 <__StackTop+0x21ffc014>
20000fd6:	20000737          	lui	a4,0x20000
20000fda:	14870713          	addi	a4,a4,328 # 20000148 <rf_2g4_call_desc_list_tx>
20000fde:	c7d8                	sw	a4,12(a5)
20000fe0:	30047773          	csrrci	a4,mstatus,8
20000fe4:	c384                	sw	s1,0(a5)
20000fe6:	30071073          	csrw	mstatus,a4
20000fea:	40a2                	lw	ra,8(sp)
20000fec:	4412                	lw	s0,4(sp)
20000fee:	4482                	lw	s1,0(sp)
20000ff0:	0131                	addi	sp,sp,12
20000ff2:	8082                	ret

20000ff4 <omw_svc_2g4_set_idle>:
20000ff4:	420007b7          	lui	a5,0x42000
20000ff8:	4709                	li	a4,2
20000ffa:	c398                	sw	a4,0(a5)
20000ffc:	200027b7          	lui	a5,0x20002
20001000:	f407a503          	lw	a0,-192(a5) # 20001f40 <rf_stop_desc>
20001004:	cd19                	beqz	a0,20001022 <omw_svc_2g4_set_idle+0x2e>
20001006:	1151                	addi	sp,sp,-12
20001008:	c406                	sw	ra,8(sp)
2000100a:	2625                	jal	20001332 <start_await_dma>
2000100c:	200027b7          	lui	a5,0x20002
20001010:	e6878793          	addi	a5,a5,-408 # 20001e68 <rf_2g4_mgr>
20001014:	020787a3          	sb	zero,47(a5)
20001018:	02078823          	sb	zero,48(a5)
2000101c:	40a2                	lw	ra,8(sp)
2000101e:	0131                	addi	sp,sp,12
20001020:	8082                	ret
20001022:	200027b7          	lui	a5,0x20002
20001026:	e6878793          	addi	a5,a5,-408 # 20001e68 <rf_2g4_mgr>
2000102a:	020787a3          	sb	zero,47(a5)
2000102e:	02078823          	sb	zero,48(a5)
20001032:	8082                	ret

20001034 <RADIO_DescInit_Freq>:
20001034:	1141                	addi	sp,sp,-16
20001036:	c606                	sw	ra,12(sp)
20001038:	c422                	sw	s0,8(sp)
2000103a:	c226                	sw	s1,4(sp)
2000103c:	84aa                	mv	s1,a0
2000103e:	00b5d713          	srli	a4,a1,0xb
20001042:	06400793          	li	a5,100
20001046:	02f707b3          	mul	a5,a4,a5
2000104a:	e399                	bnez	a5,20001050 <RADIO_DescInit_Freq+0x1c>
2000104c:	3e800793          	li	a5,1000
20001050:	7ff5f593          	andi	a1,a1,2047
20001054:	02f58533          	mul	a0,a1,a5
20001058:	670d                	lui	a4,0x3
2000105a:	ee070713          	addi	a4,a4,-288 # 2ee0 <__STACK_SIZE+0x2be0>
2000105e:	02e54433          	div	s0,a0,a4
20001062:	0c540413          	addi	s0,s0,197
20001066:	0442                	slli	s0,s0,0x10
20001068:	8041                	srli	s0,s0,0x10
2000106a:	02f74733          	div	a4,a4,a5
2000106e:	02e5e5b3          	rem	a1,a1,a4
20001072:	02f585b3          	mul	a1,a1,a5
20001076:	67d5                	lui	a5,0x15
20001078:	55578793          	addi	a5,a5,1365 # 15555 <driver_uart.c.d2ce8cf9+0x118a>
2000107c:	02f585b3          	mul	a1,a1,a5
20001080:	3e800793          	li	a5,1000
20001084:	02f5c7b3          	div	a5,a1,a5
20001088:	c03e                	sw	a5,0(sp)
2000108a:	200007b7          	lui	a5,0x20000
2000108e:	3bc78793          	addi	a5,a5,956 # 200003bc <rf_common_desc_rx_setfreq>
20001092:	04f48463          	beq	s1,a5,200010da <RADIO_DescInit_Freq+0xa6>
20001096:	200027b7          	lui	a5,0x20002
2000109a:	e6a7c783          	lbu	a5,-406(a5) # 20001e6a <rf_2g4_mgr+0x2>
2000109e:	85be                	mv	a1,a5
200010a0:	4709                	li	a4,2
200010a2:	00f77363          	bgeu	a4,a5,200010a8 <RADIO_DescInit_Freq+0x74>
200010a6:	4589                	li	a1,2
200010a8:	7d000793          	li	a5,2000
200010ac:	02f54533          	div	a0,a0,a5
200010b0:	0ff5f593          	zext.b	a1,a1
200010b4:	0ff57513          	zext.b	a0,a0
200010b8:	2e51                	jal	2000144c <RF_OnChip_Cfg_KVCO_Cal_val>
200010ba:	4681                	li	a3,0
200010bc:	4701                	li	a4,0
200010be:	01441793          	slli	a5,s0,0x14
200010c2:	4602                	lw	a2,0(sp)
200010c4:	8fd1                	or	a5,a5,a2
200010c6:	8f99                	sub	a5,a5,a4
200010c8:	8385                	srli	a5,a5,0x1
200010ca:	8fd5                	or	a5,a5,a3
200010cc:	c09c                	sw	a5,0(s1)
200010ce:	8526                	mv	a0,s1
200010d0:	40b2                	lw	ra,12(sp)
200010d2:	4422                	lw	s0,8(sp)
200010d4:	4492                	lw	s1,4(sp)
200010d6:	0141                	addi	sp,sp,16
200010d8:	8082                	ret
200010da:	200027b7          	lui	a5,0x20002
200010de:	e6a7c703          	lbu	a4,-406(a5) # 20001e6a <rf_2g4_mgr+0x2>
200010e2:	4785                	li	a5,1
200010e4:	02f70f63          	beq	a4,a5,20001122 <RADIO_DescInit_Freq+0xee>
200010e8:	420026b7          	lui	a3,0x42002
200010ec:	0cc6a783          	lw	a5,204(a3) # 420020cc <__StackTop+0x21ffe0cc>
200010f0:	ffd00737          	lui	a4,0xffd00
200010f4:	cff70713          	addi	a4,a4,-769 # ffcffcff <__StackTop+0xdfcfbcff>
200010f8:	8ff9                	and	a5,a5,a4
200010fa:	00300737          	lui	a4,0x300
200010fe:	30070713          	addi	a4,a4,768 # 300300 <__ROM_SIZE+0x2c0300>
20001102:	8fd9                	or	a5,a5,a4
20001104:	0cf6a623          	sw	a5,204(a3)
20001108:	200027b7          	lui	a5,0x20002
2000110c:	e6a7c703          	lbu	a4,-406(a5) # 20001e6a <rf_2g4_mgr+0x2>
20001110:	4785                	li	a5,1
20001112:	02f70963          	beq	a4,a5,20001144 <RADIO_DescInit_Freq+0x110>
20001116:	800006b7          	lui	a3,0x80000
2000111a:	67d5                	lui	a5,0x15
2000111c:	55578713          	addi	a4,a5,1365 # 15555 <driver_uart.c.d2ce8cf9+0x118a>
20001120:	bf79                	j	200010be <RADIO_DescInit_Freq+0x8a>
20001122:	420026b7          	lui	a3,0x42002
20001126:	0cc6a783          	lw	a5,204(a3) # 420020cc <__StackTop+0x21ffe0cc>
2000112a:	ffd00737          	lui	a4,0xffd00
2000112e:	cff70713          	addi	a4,a4,-769 # ffcffcff <__StackTop+0xdfcfbcff>
20001132:	8ff9                	and	a5,a5,a4
20001134:	00300737          	lui	a4,0x300
20001138:	30070713          	addi	a4,a4,768 # 300300 <__ROM_SIZE+0x2c0300>
2000113c:	8fd9                	or	a5,a5,a4
2000113e:	0cf6a623          	sw	a5,204(a3)
20001142:	b7d9                	j	20001108 <RADIO_DescInit_Freq+0xd4>
20001144:	800006b7          	lui	a3,0x80000
20001148:	0002b737          	lui	a4,0x2b
2000114c:	aab70713          	addi	a4,a4,-1365 # 2aaab <hal_clock.c.004ce809+0x11a0d>
20001150:	b7bd                	j	200010be <RADIO_DescInit_Freq+0x8a>

20001152 <RADIO_CommonDescInit_SetFreq>:
20001152:	1151                	addi	sp,sp,-12
20001154:	c406                	sw	ra,8(sp)
20001156:	4601                	li	a2,0
20001158:	3df1                	jal	20001034 <RADIO_DescInit_Freq>
2000115a:	40a2                	lw	ra,8(sp)
2000115c:	0131                	addi	sp,sp,12
2000115e:	8082                	ret

20001160 <omw_rf_set_high_perf_apply>:
20001160:	200027b7          	lui	a5,0x20002
20001164:	fa57c783          	lbu	a5,-91(a5) # 20001fa5 <is_high_perf>
20001168:	0ff7f793          	zext.b	a5,a5
2000116c:	c7c5                	beqz	a5,20001214 <omw_rf_set_high_perf_apply+0xb4>
2000116e:	200027b7          	lui	a5,0x20002
20001172:	fa47c783          	lbu	a5,-92(a5) # 20001fa4 <is_add_rf_aon_adda_vc>
20001176:	ef99                	bnez	a5,20001194 <omw_rf_set_high_perf_apply+0x34>
20001178:	200027b7          	lui	a5,0x20002
2000117c:	fa878793          	addi	a5,a5,-88 # 20001fa8 <g_rf_cfg>
20001180:	0057c703          	lbu	a4,5(a5)
20001184:	0709                	addi	a4,a4,2
20001186:	00e782a3          	sb	a4,5(a5)
2000118a:	200027b7          	lui	a5,0x20002
2000118e:	4705                	li	a4,1
20001190:	fae78223          	sb	a4,-92(a5) # 20001fa4 <is_add_rf_aon_adda_vc>
20001194:	420027b7          	lui	a5,0x42002
20001198:	57b8                	lw	a4,104(a5)
2000119a:	9b41                	andi	a4,a4,-16
2000119c:	00476713          	ori	a4,a4,4
200011a0:	d7b8                	sw	a4,104(a5)
200011a2:	57f8                	lw	a4,108(a5)
200011a4:	9b41                	andi	a4,a4,-16
200011a6:	00776713          	ori	a4,a4,7
200011aa:	d7f8                	sw	a4,108(a5)
200011ac:	5bb8                	lw	a4,112(a5)
200011ae:	9b41                	andi	a4,a4,-16
200011b0:	00776713          	ori	a4,a4,7
200011b4:	dbb8                	sw	a4,112(a5)
200011b6:	5bf8                	lw	a4,116(a5)
200011b8:	9b41                	andi	a4,a4,-16
200011ba:	00776713          	ori	a4,a4,7
200011be:	dbf8                	sw	a4,116(a5)
200011c0:	5fb8                	lw	a4,120(a5)
200011c2:	9b41                	andi	a4,a4,-16
200011c4:	00776713          	ori	a4,a4,7
200011c8:	dfb8                	sw	a4,120(a5)
200011ca:	5ff0                	lw	a2,124(a5)
200011cc:	76fd                	lui	a3,0xfffff
200011ce:	0ff68693          	addi	a3,a3,255 # fffff0ff <__StackTop+0xdfffb0ff>
200011d2:	8e75                	and	a2,a2,a3
200011d4:	6705                	lui	a4,0x1
200011d6:	80070713          	addi	a4,a4,-2048 # 800 <__STACK_SIZE+0x500>
200011da:	8e59                	or	a2,a2,a4
200011dc:	dff0                	sw	a2,124(a5)
200011de:	0807a603          	lw	a2,128(a5) # 42002080 <__StackTop+0x21ffe080>
200011e2:	8e75                	and	a2,a2,a3
200011e4:	8e59                	or	a2,a2,a4
200011e6:	08c7a023          	sw	a2,128(a5)
200011ea:	0847a603          	lw	a2,132(a5)
200011ee:	8e75                	and	a2,a2,a3
200011f0:	8e59                	or	a2,a2,a4
200011f2:	08c7a223          	sw	a2,132(a5)
200011f6:	0887a603          	lw	a2,136(a5)
200011fa:	8ef1                	and	a3,a3,a2
200011fc:	8f55                	or	a4,a4,a3
200011fe:	08e7a423          	sw	a4,136(a5)
20001202:	0c87a703          	lw	a4,200(a5)
20001206:	8ff77713          	andi	a4,a4,-1793
2000120a:	20076713          	ori	a4,a4,512
2000120e:	0ce7a423          	sw	a4,200(a5)
20001212:	8082                	ret
20001214:	420027b7          	lui	a5,0x42002
20001218:	57b8                	lw	a4,104(a5)
2000121a:	9b41                	andi	a4,a4,-16
2000121c:	00476713          	ori	a4,a4,4
20001220:	d7b8                	sw	a4,104(a5)
20001222:	57f8                	lw	a4,108(a5)
20001224:	9b41                	andi	a4,a4,-16
20001226:	00776713          	ori	a4,a4,7
2000122a:	d7f8                	sw	a4,108(a5)
2000122c:	5bb8                	lw	a4,112(a5)
2000122e:	9b41                	andi	a4,a4,-16
20001230:	00776713          	ori	a4,a4,7
20001234:	dbb8                	sw	a4,112(a5)
20001236:	5bf8                	lw	a4,116(a5)
20001238:	9b41                	andi	a4,a4,-16
2000123a:	00776713          	ori	a4,a4,7
2000123e:	dbf8                	sw	a4,116(a5)
20001240:	5fb8                	lw	a4,120(a5)
20001242:	9b41                	andi	a4,a4,-16
20001244:	00776713          	ori	a4,a4,7
20001248:	dfb8                	sw	a4,120(a5)
2000124a:	5ff4                	lw	a3,124(a5)
2000124c:	777d                	lui	a4,0xfffff
2000124e:	0ff70713          	addi	a4,a4,255 # fffff0ff <__StackTop+0xdfffb0ff>
20001252:	8ef9                	and	a3,a3,a4
20001254:	2006e693          	ori	a3,a3,512
20001258:	dff4                	sw	a3,124(a5)
2000125a:	0807a683          	lw	a3,128(a5) # 42002080 <__StackTop+0x21ffe080>
2000125e:	8ef9                	and	a3,a3,a4
20001260:	2006e693          	ori	a3,a3,512
20001264:	08d7a023          	sw	a3,128(a5)
20001268:	0847a683          	lw	a3,132(a5)
2000126c:	8ef9                	and	a3,a3,a4
2000126e:	2006e693          	ori	a3,a3,512
20001272:	08d7a223          	sw	a3,132(a5)
20001276:	0887a683          	lw	a3,136(a5)
2000127a:	8f75                	and	a4,a4,a3
2000127c:	20076713          	ori	a4,a4,512
20001280:	08e7a423          	sw	a4,136(a5)
20001284:	0c87a703          	lw	a4,200(a5)
20001288:	8ff77713          	andi	a4,a4,-1793
2000128c:	20076713          	ori	a4,a4,512
20001290:	0ce7a423          	sw	a4,200(a5)
20001294:	8082                	ret

20001296 <_rf_kvco_read_y>:
20001296:	1151                	addi	sp,sp,-12
20001298:	c406                	sw	ra,8(sp)
2000129a:	c222                	sw	s0,4(sp)
2000129c:	42002437          	lui	s0,0x42002
200012a0:	0cc42783          	lw	a5,204(s0) # 420020cc <__StackTop+0x21ffe0cc>
200012a4:	10000737          	lui	a4,0x10000
200012a8:	8fd9                	or	a5,a5,a4
200012aa:	0cf42623          	sw	a5,204(s0)
200012ae:	0cc42783          	lw	a5,204(s0)
200012b2:	f0000737          	lui	a4,0xf0000
200012b6:	177d                	addi	a4,a4,-1 # efffffff <__StackTop+0xcfffbfff>
200012b8:	8ff9                	and	a5,a5,a4
200012ba:	0cf42623          	sw	a5,204(s0)
200012be:	4785                	li	a5,1
200012c0:	cc1c                	sw	a5,24(s0)
200012c2:	4795                	li	a5,5
200012c4:	cc1c                	sw	a5,24(s0)
200012c6:	03000793          	li	a5,48
200012ca:	02f55533          	divu	a0,a0,a5
200012ce:	0515                	addi	a0,a0,5
200012d0:	0542                	slli	a0,a0,0x10
200012d2:	8141                	srli	a0,a0,0x10
200012d4:	38c9                	jal	20000ba6 <delay_us>
200012d6:	0f042503          	lw	a0,240(s0)
200012da:	052e                	slli	a0,a0,0xb
200012dc:	812d                	srli	a0,a0,0xb
200012de:	40a2                	lw	ra,8(sp)
200012e0:	4412                	lw	s0,4(sp)
200012e2:	0131                	addi	sp,sp,12
200012e4:	8082                	ret

200012e6 <trigger_gpadc_temp_sampling>:
200012e6:	1151                	addi	sp,sp,-12
200012e8:	c406                	sw	ra,8(sp)
200012ea:	c222                	sw	s0,4(sp)
200012ec:	420027b7          	lui	a5,0x42002
200012f0:	43d8                	lw	a4,4(a5)
200012f2:	00176713          	ori	a4,a4,1
200012f6:	c3d8                	sw	a4,4(a5)
200012f8:	40040437          	lui	s0,0x40040
200012fc:	4709                	li	a4,2
200012fe:	c018                	sw	a4,0(s0)
20001300:	0e87a703          	lw	a4,232(a5) # 420020e8 <__StackTop+0x21ffe0e8>
20001304:	00176713          	ori	a4,a4,1
20001308:	0ee7a423          	sw	a4,232(a5)
2000130c:	08800793          	li	a5,136
20001310:	c05c                	sw	a5,4(s0)
20001312:	6791                	lui	a5,0x4
20001314:	0789                	addi	a5,a5,2 # 4002 <__RAM_SIZE+0x2>
20001316:	d03c                	sw	a5,96(s0)
20001318:	30f00793          	li	a5,783
2000131c:	d83c                	sw	a5,112(s0)
2000131e:	4511                	li	a0,4
20001320:	3059                	jal	20000ba6 <delay_us>
20001322:	800047b7          	lui	a5,0x80004
20001326:	0789                	addi	a5,a5,2 # 80004002 <__StackTop+0x60000002>
20001328:	d03c                	sw	a5,96(s0)
2000132a:	40a2                	lw	ra,8(sp)
2000132c:	4412                	lw	s0,4(sp)
2000132e:	0131                	addi	sp,sp,12
20001330:	8082                	ret

20001332 <start_await_dma>:
20001332:	420007b7          	lui	a5,0x42000
20001336:	06078023          	sb	zero,96(a5) # 42000060 <__StackTop+0x21ffc060>
2000133a:	c7c8                	sw	a0,12(a5)
2000133c:	4705                	li	a4,1
2000133e:	c398                	sw	a4,0(a5)
20001340:	42000737          	lui	a4,0x42000
20001344:	06474783          	lbu	a5,100(a4) # 42000064 <__StackTop+0x21ffc064>
20001348:	0ff7f793          	zext.b	a5,a5
2000134c:	dfe5                	beqz	a5,20001344 <start_await_dma+0x12>
2000134e:	420007b7          	lui	a5,0x42000
20001352:	4705                	li	a4,1
20001354:	06e78223          	sb	a4,100(a5) # 42000064 <__StackTop+0x21ffc064>
20001358:	06e78023          	sb	a4,96(a5)
2000135c:	8082                	ret

2000135e <calc_hp_offset_at_curr_temp>:
2000135e:	200027b7          	lui	a5,0x20002
20001362:	f807a783          	lw	a5,-128(a5) # 20001f80 <aon_tick.0>
20001366:	cb99                	beqz	a5,2000137c <calc_hp_offset_at_curr_temp+0x1e>
20001368:	40000737          	lui	a4,0x40000
2000136c:	0b072703          	lw	a4,176(a4) # 400000b0 <__StackTop+0x1fffc0b0>
20001370:	8f1d                	sub	a4,a4,a5
20001372:	000287b7          	lui	a5,0x28
20001376:	17ed                	addi	a5,a5,-5 # 27ffb <hal_clock.c.004ce809+0xef5d>
20001378:	0ce7f963          	bgeu	a5,a4,2000144a <calc_hp_offset_at_curr_temp+0xec>
2000137c:	1101                	addi	sp,sp,-32
2000137e:	ce06                	sw	ra,28(sp)
20001380:	cc22                	sw	s0,24(sp)
20001382:	ca26                	sw	s1,20(sp)
20001384:	400807b7          	lui	a5,0x40080
20001388:	47d4                	lw	a3,12(a5)
2000138a:	40040437          	lui	s0,0x40040
2000138e:	4018                	lw	a4,0(s0)
20001390:	c03a                	sw	a4,0(sp)
20001392:	4050                	lw	a2,4(s0)
20001394:	c232                	sw	a2,4(sp)
20001396:	502c                	lw	a1,96(s0)
20001398:	c42e                	sw	a1,8(sp)
2000139a:	47d8                	lw	a4,12(a5)
2000139c:	00876713          	ori	a4,a4,8
200013a0:	c7d8                	sw	a4,12(a5)
200013a2:	5828                	lw	a0,112(s0)
200013a4:	c62a                	sw	a0,12(sp)
200013a6:	40000637          	lui	a2,0x40000
200013aa:	560c                	lw	a1,40(a2)
200013ac:	5838                	lw	a4,112(s0)
200013ae:	00176713          	ori	a4,a4,1
200013b2:	d838                	sw	a4,112(s0)
200013b4:	420024b7          	lui	s1,0x42002
200013b8:	3ff00713          	li	a4,1023
200013bc:	c0d8                	sw	a4,4(s1)
200013be:	6721                	lui	a4,0x8
200013c0:	c82e                	sw	a1,16(sp)
200013c2:	8f4d                	or	a4,a4,a1
200013c4:	d618                	sw	a4,40(a2)
200013c6:	c7d4                	sw	a3,12(a5)
200013c8:	3f39                	jal	200012e6 <trigger_gpadc_temp_sampling>
200013ca:	4521                	li	a0,8
200013cc:	fdaff0ef          	jal	20000ba6 <delay_us>
200013d0:	547c                	lw	a5,108(s0)
200013d2:	20002737          	lui	a4,0x20002
200013d6:	fb074703          	lbu	a4,-80(a4) # 20001fb0 <g_rf_cfg+0x8>
200013da:	8f99                	sub	a5,a5,a4
200013dc:	0791                	addi	a5,a5,4 # 40080004 <__StackTop+0x2007c004>
200013de:	4037d713          	srai	a4,a5,0x3
200013e2:	200027b7          	lui	a5,0x20002
200013e6:	e447a783          	lw	a5,-444(a5) # 20001e44 <g_otp_cfg+0x2c>
200013ea:	83bd                	srli	a5,a5,0xf
200013ec:	8bfd                	andi	a5,a5,31
200013ee:	02e787b3          	mul	a5,a5,a4
200013f2:	0795                	addi	a5,a5,5
200013f4:	4729                	li	a4,10
200013f6:	02e7c7b3          	div	a5,a5,a4
200013fa:	20002737          	lui	a4,0x20002
200013fe:	faf72023          	sw	a5,-96(a4) # 20001fa0 <g_hp_offset>
20001402:	400006b7          	lui	a3,0x40000
20001406:	0b06a703          	lw	a4,176(a3) # 400000b0 <__StackTop+0x1fffc0b0>
2000140a:	200027b7          	lui	a5,0x20002
2000140e:	f8e7a023          	sw	a4,-128(a5) # 20001f80 <aon_tick.0>
20001412:	0e84a783          	lw	a5,232(s1) # 420020e8 <__StackTop+0x21ffe0e8>
20001416:	9bf9                	andi	a5,a5,-2
20001418:	0ef4a423          	sw	a5,232(s1)
2000141c:	06042023          	sw	zero,96(s0) # 40040060 <__StackTop+0x2003c060>
20001420:	06042823          	sw	zero,112(s0)
20001424:	40dc                	lw	a5,4(s1)
20001426:	9bf9                	andi	a5,a5,-2
20001428:	c0dc                	sw	a5,4(s1)
2000142a:	4702                	lw	a4,0(sp)
2000142c:	c018                	sw	a4,0(s0)
2000142e:	4612                	lw	a2,4(sp)
20001430:	c050                	sw	a2,4(s0)
20001432:	47a2                	lw	a5,8(sp)
20001434:	d03c                	sw	a5,96(s0)
20001436:	4532                	lw	a0,12(sp)
20001438:	d828                	sw	a0,112(s0)
2000143a:	45c2                	lw	a1,16(sp)
2000143c:	d68c                	sw	a1,40(a3)
2000143e:	547c                	lw	a5,108(s0)
20001440:	40f2                	lw	ra,28(sp)
20001442:	4462                	lw	s0,24(sp)
20001444:	44d2                	lw	s1,20(sp)
20001446:	6105                	addi	sp,sp,32
20001448:	8082                	ret
2000144a:	8082                	ret

2000144c <RF_OnChip_Cfg_KVCO_Cal_val>:
2000144c:	1171                	addi	sp,sp,-4
2000144e:	6785                	lui	a5,0x1
20001450:	80478793          	addi	a5,a5,-2044 # 804 <__STACK_SIZE+0x504>
20001454:	00f11023          	sh	a5,0(sp)
20001458:	4789                	li	a5,2
2000145a:	00f10123          	sb	a5,2(sp)
2000145e:	832e                	mv	t1,a1
20001460:	005c                	addi	a5,sp,4
20001462:	97ae                	add	a5,a5,a1
20001464:	ffc78603          	lb	a2,-4(a5)
20001468:	47c9                	li	a5,18
2000146a:	06a7e263          	bltu	a5,a0,200014ce <RF_OnChip_Cfg_KVCO_Cal_val+0x82>
2000146e:	47a1                	li	a5,8
20001470:	00a7e763          	bltu	a5,a0,2000147e <RF_OnChip_Cfg_KVCO_Cal_val+0x32>
20001474:	00161713          	slli	a4,a2,0x1
20001478:	01871613          	slli	a2,a4,0x18
2000147c:	8661                	srai	a2,a2,0x18
2000147e:	4785                	li	a5,1
20001480:	10f58d63          	beq	a1,a5,2000159a <RF_OnChip_Cfg_KVCO_Cal_val+0x14e>
20001484:	4581                	li	a1,0
20001486:	00159793          	slli	a5,a1,0x1
2000148a:	97ae                	add	a5,a5,a1
2000148c:	200025b7          	lui	a1,0x20002
20001490:	f9458593          	addi	a1,a1,-108 # 20001f94 <g_hp>
20001494:	95be                	add	a1,a1,a5
20001496:	959a                	add	a1,a1,t1
20001498:	0005c703          	lbu	a4,0(a1)
2000149c:	200027b7          	lui	a5,0x20002
200014a0:	fa07a683          	lw	a3,-96(a5) # 20001fa0 <g_hp_offset>
200014a4:	96ba                	add	a3,a3,a4
200014a6:	420015b7          	lui	a1,0x42001
200014aa:	5188                	lw	a0,32(a1)
200014ac:	77c1                	lui	a5,0xffff0
200014ae:	8d7d                	and	a0,a0,a5
200014b0:	20000737          	lui	a4,0x20000
200014b4:	2b870713          	addi	a4,a4,696 # 200002b8 <g_lp>
200014b8:	971a                	add	a4,a4,t1
200014ba:	00074783          	lbu	a5,0(a4)
200014be:	07a2                	slli	a5,a5,0x8
200014c0:	00d60733          	add	a4,a2,a3
200014c4:	8fd9                	or	a5,a5,a4
200014c6:	8fc9                	or	a5,a5,a0
200014c8:	d19c                	sw	a5,32(a1)
200014ca:	0111                	addi	sp,sp,4
200014cc:	8082                	ret
200014ce:	03a00793          	li	a5,58
200014d2:	02a7f563          	bgeu	a5,a0,200014fc <RF_OnChip_Cfg_KVCO_Cal_val+0xb0>
200014d6:	04400793          	li	a5,68
200014da:	00a7f763          	bgeu	a5,a0,200014e8 <RF_OnChip_Cfg_KVCO_Cal_val+0x9c>
200014de:	00161713          	slli	a4,a2,0x1
200014e2:	01871613          	slli	a2,a4,0x18
200014e6:	8661                	srai	a2,a2,0x18
200014e8:	40c00733          	neg	a4,a2
200014ec:	01871613          	slli	a2,a4,0x18
200014f0:	8661                	srai	a2,a2,0x18
200014f2:	4785                	li	a5,1
200014f4:	04f58963          	beq	a1,a5,20001546 <RF_OnChip_Cfg_KVCO_Cal_val+0xfa>
200014f8:	4589                	li	a1,2
200014fa:	b771                	j	20001486 <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
200014fc:	fed50793          	addi	a5,a0,-19
20001500:	0ff7f793          	zext.b	a5,a5
20001504:	4735                	li	a4,13
20001506:	00f77b63          	bgeu	a4,a5,2000151c <RF_OnChip_Cfg_KVCO_Cal_val+0xd0>
2000150a:	4769                	li	a4,26
2000150c:	0af76463          	bltu	a4,a5,200015b4 <RF_OnChip_Cfg_KVCO_Cal_val+0x168>
20001510:	4705                	li	a4,1
20001512:	00e58f63          	beq	a1,a4,20001530 <RF_OnChip_Cfg_KVCO_Cal_val+0xe4>
20001516:	4601                	li	a2,0
20001518:	4585                	li	a1,1
2000151a:	b7b5                	j	20001486 <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
2000151c:	4705                	li	a4,1
2000151e:	00e58563          	beq	a1,a4,20001528 <RF_OnChip_Cfg_KVCO_Cal_val+0xdc>
20001522:	4601                	li	a2,0
20001524:	4581                	li	a1,0
20001526:	b785                	j	20001486 <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
20001528:	4711                	li	a4,4
2000152a:	06f77563          	bgeu	a4,a5,20001594 <RF_OnChip_Cfg_KVCO_Cal_val+0x148>
2000152e:	4581                	li	a1,0
20001530:	fdf50513          	addi	a0,a0,-33
20001534:	0ff57513          	zext.b	a0,a0
20001538:	470d                	li	a4,3
2000153a:	4601                	li	a2,0
2000153c:	06a77063          	bgeu	a4,a0,2000159c <RF_OnChip_Cfg_KVCO_Cal_val+0x150>
20001540:	a031                	j	2000154c <RF_OnChip_Cfg_KVCO_Cal_val+0x100>
20001542:	4589                	li	a1,2
20001544:	b7f5                	j	20001530 <RF_OnChip_Cfg_KVCO_Cal_val+0xe4>
20001546:	02800793          	li	a5,40
2000154a:	4589                	li	a1,2
2000154c:	fe578713          	addi	a4,a5,-27 # fffeffe5 <__StackTop+0xdffebfe5>
20001550:	0ff77713          	zext.b	a4,a4
20001554:	468d                	li	a3,3
20001556:	04e6f363          	bgeu	a3,a4,2000159c <RF_OnChip_Cfg_KVCO_Cal_val+0x150>
2000155a:	ff678713          	addi	a4,a5,-10
2000155e:	0ff77713          	zext.b	a4,a4
20001562:	468d                	li	a3,3
20001564:	00e6fc63          	bgeu	a3,a4,2000157c <RF_OnChip_Cfg_KVCO_Cal_val+0x130>
20001568:	fe978713          	addi	a4,a5,-23
2000156c:	0ff77713          	zext.b	a4,a4
20001570:	00e6f663          	bgeu	a3,a4,2000157c <RF_OnChip_Cfg_KVCO_Cal_val+0x130>
20001574:	02300713          	li	a4,35
20001578:	f0f777e3          	bgeu	a4,a5,20001486 <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
2000157c:	00159793          	slli	a5,a1,0x1
20001580:	97ae                	add	a5,a5,a1
20001582:	200025b7          	lui	a1,0x20002
20001586:	f9458593          	addi	a1,a1,-108 # 20001f94 <g_hp>
2000158a:	95be                	add	a1,a1,a5
2000158c:	0015c703          	lbu	a4,1(a1)
20001590:	1779                	addi	a4,a4,-2
20001592:	b729                	j	2000149c <RF_OnChip_Cfg_KVCO_Cal_val+0x50>
20001594:	4601                	li	a2,0
20001596:	4581                	li	a1,0
20001598:	a011                	j	2000159c <RF_OnChip_Cfg_KVCO_Cal_val+0x150>
2000159a:	4581                	li	a1,0
2000159c:	00159793          	slli	a5,a1,0x1
200015a0:	97ae                	add	a5,a5,a1
200015a2:	200025b7          	lui	a1,0x20002
200015a6:	f9458593          	addi	a1,a1,-108 # 20001f94 <g_hp>
200015aa:	95be                	add	a1,a1,a5
200015ac:	0015c703          	lbu	a4,1(a1)
200015b0:	0709                	addi	a4,a4,2
200015b2:	b5ed                	j	2000149c <RF_OnChip_Cfg_KVCO_Cal_val+0x50>
200015b4:	4705                	li	a4,1
200015b6:	f8e586e3          	beq	a1,a4,20001542 <RF_OnChip_Cfg_KVCO_Cal_val+0xf6>
200015ba:	4601                	li	a2,0
200015bc:	4589                	li	a1,2
200015be:	b5e1                	j	20001486 <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>

200015c0 <RF_OnChip_Corner_Cal_Cfg>:
200015c0:	1151                	addi	sp,sp,-12
200015c2:	c406                	sw	ra,8(sp)
200015c4:	28dd                	jal	200016ba <omw_rf_cal_apply_core>
200015c6:	40a2                	lw	ra,8(sp)
200015c8:	0131                	addi	sp,sp,12
200015ca:	8082                	ret

200015cc <RF_OnChip_DCOC_Cal_Bw_Cfg>:
200015cc:	200027b7          	lui	a5,0x20002
200015d0:	f907c783          	lbu	a5,-112(a5) # 20001f90 <cur_bw>
200015d4:	00a78663          	beq	a5,a0,200015e0 <RF_OnChip_DCOC_Cal_Bw_Cfg+0x14>
200015d8:	200027b7          	lui	a5,0x20002
200015dc:	f8a78823          	sb	a0,-112(a5) # 20001f90 <cur_bw>
200015e0:	8082                	ret

200015e2 <RF_OnChip_DCOC_Cal_Cfg>:
200015e2:	200027b7          	lui	a5,0x20002
200015e6:	577d                	li	a4,-1
200015e8:	f8e78823          	sb	a4,-112(a5) # 20001f90 <cur_bw>
200015ec:	8082                	ret

200015ee <RF_OnChip_RC_Cal_Cfg>:
200015ee:	8082                	ret

200015f0 <RF_OnChip_KVCO_Cal_Cfg>:
200015f0:	8082                	ret

200015f2 <RF_OnChip_Base_Init>:
200015f2:	1151                	addi	sp,sp,-12
200015f4:	c406                	sw	ra,8(sp)
200015f6:	c222                	sw	s0,4(sp)
200015f8:	c026                	sw	s1,0(sp)
200015fa:	42002437          	lui	s0,0x42002
200015fe:	441c                	lw	a5,8(s0)
20001600:	fc07f793          	andi	a5,a5,-64
20001604:	01e7e793          	ori	a5,a5,30
20001608:	c41c                	sw	a5,8(s0)
2000160a:	479d                	li	a5,7
2000160c:	c85c                	sw	a5,20(s0)
2000160e:	4c5c                	lw	a5,28(s0)
20001610:	7771                	lui	a4,0xffffc
20001612:	0741                	addi	a4,a4,16 # ffffc010 <__StackTop+0xdfff8010>
20001614:	8ff9                	and	a5,a5,a4
20001616:	6711                	lui	a4,0x4
20001618:	f8870713          	addi	a4,a4,-120 # 3f88 <__STACK_SIZE+0x3c88>
2000161c:	8fd9                	or	a5,a5,a4
2000161e:	cc5c                	sw	a5,28(s0)
20001620:	420014b7          	lui	s1,0x42001
20001624:	509c                	lw	a5,32(s1)
20001626:	ff010737          	lui	a4,0xff010
2000162a:	177d                	addi	a4,a4,-1 # ff00ffff <__StackTop+0xdf00bfff>
2000162c:	8ff9                	and	a5,a5,a4
2000162e:	00140737          	lui	a4,0x140
20001632:	8fd9                	or	a5,a5,a4
20001634:	d09c                	sw	a5,32(s1)
20001636:	47b1                	li	a5,12
20001638:	14f4a823          	sw	a5,336(s1) # 42001150 <__StackTop+0x21ffd150>
2000163c:	405c                	lw	a5,4(s0)
2000163e:	2007e793          	ori	a5,a5,512
20001642:	c05c                	sw	a5,4(s0)
20001644:	400007b7          	lui	a5,0x40000
20001648:	470d                	li	a4,3
2000164a:	30e7a023          	sw	a4,768(a5) # 40000300 <__StackTop+0x1fffc300>
2000164e:	0e042783          	lw	a5,224(s0) # 420020e0 <__StackTop+0x21ffe0e0>
20001652:	e3f7f793          	andi	a5,a5,-449
20001656:	0c07e793          	ori	a5,a5,192
2000165a:	0ef42023          	sw	a5,224(s0)
2000165e:	0e442783          	lw	a5,228(s0)
20001662:	e1f7f793          	andi	a5,a5,-481
20001666:	1607e793          	ori	a5,a5,352
2000166a:	0ef42223          	sw	a5,228(s0)
2000166e:	0d442783          	lw	a5,212(s0)
20001672:	6705                	lui	a4,0x1
20001674:	80070713          	addi	a4,a4,-2048 # 800 <__STACK_SIZE+0x500>
20001678:	8fd9                	or	a5,a5,a4
2000167a:	0cf42a23          	sw	a5,212(s0)
2000167e:	34cd                	jal	20001160 <omw_rf_set_high_perf_apply>
20001680:	0ac42783          	lw	a5,172(s0)
20001684:	eff7f793          	andi	a5,a5,-257
20001688:	0af42623          	sw	a5,172(s0)
2000168c:	200007b7          	lui	a5,0x20000
20001690:	5367c783          	lbu	a5,1334(a5) # 20000536 <rf_wb_sat_th>
20001694:	10f4ac23          	sw	a5,280(s1)
20001698:	6711                	lui	a4,0x4
2000169a:	fff70793          	addi	a5,a4,-1 # 3fff <__STACK_SIZE+0x3cff>
2000169e:	12f4a823          	sw	a5,304(s1)
200016a2:	40a2                	lw	ra,8(sp)
200016a4:	4412                	lw	s0,4(sp)
200016a6:	4482                	lw	s1,0(sp)
200016a8:	0131                	addi	sp,sp,12
200016aa:	8082                	ret

200016ac <RF_OnChip_Cali_Cfg>:
200016ac:	1151                	addi	sp,sp,-12
200016ae:	c406                	sw	ra,8(sp)
200016b0:	3f01                	jal	200015c0 <RF_OnChip_Corner_Cal_Cfg>
200016b2:	3f05                	jal	200015e2 <RF_OnChip_DCOC_Cal_Cfg>
200016b4:	40a2                	lw	ra,8(sp)
200016b6:	0131                	addi	sp,sp,12
200016b8:	8082                	ret

200016ba <omw_rf_cal_apply_core>:
200016ba:	400806b7          	lui	a3,0x40080
200016be:	1046a603          	lw	a2,260(a3) # 40080104 <__StackTop+0x2007c104>
200016c2:	20002737          	lui	a4,0x20002
200016c6:	fa870713          	addi	a4,a4,-88 # 20001fa8 <g_rf_cfg>
200016ca:	00474783          	lbu	a5,4(a4)
200016ce:	078e                	slli	a5,a5,0x3
200016d0:	00574583          	lbu	a1,5(a4)
200016d4:	05a2                	slli	a1,a1,0x8
200016d6:	8fcd                	or	a5,a5,a1
200016d8:	00174583          	lbu	a1,1(a4)
200016dc:	05ba                	slli	a1,a1,0xe
200016de:	8fcd                	or	a5,a5,a1
200016e0:	fffc05b7          	lui	a1,0xfffc0
200016e4:	8e6d                	and	a2,a2,a1
200016e6:	8fd1                	or	a5,a5,a2
200016e8:	6609                	lui	a2,0x2
200016ea:	0609                	addi	a2,a2,2 # 2002 <__STACK_SIZE+0x1d02>
200016ec:	8fd1                	or	a5,a5,a2
200016ee:	10f6a223          	sw	a5,260(a3)
200016f2:	1106a783          	lw	a5,272(a3)
200016f6:	87f7f613          	andi	a2,a5,-1921
200016fa:	00774783          	lbu	a5,7(a4)
200016fe:	17f9                	addi	a5,a5,-2
20001700:	079e                	slli	a5,a5,0x7
20001702:	8fd1                	or	a5,a5,a2
20001704:	10f6a823          	sw	a5,272(a3)
20001708:	42002637          	lui	a2,0x42002
2000170c:	460c                	lw	a1,8(a2)
2000170e:	800807b7          	lui	a5,0x80080
20001712:	87f78793          	addi	a5,a5,-1921 # 8007f87f <__StackTop+0x6007b87f>
20001716:	8dfd                	and	a1,a1,a5
20001718:	00274683          	lbu	a3,2(a4)
2000171c:	0685                	addi	a3,a3,1
2000171e:	00374783          	lbu	a5,3(a4)
20001722:	079e                	slli	a5,a5,0x7
20001724:	00074703          	lbu	a4,0(a4)
20001728:	076e                	slli	a4,a4,0x1b
2000172a:	8fd9                	or	a5,a5,a4
2000172c:	01369713          	slli	a4,a3,0x13
20001730:	8fd9                	or	a5,a5,a4
20001732:	06de                	slli	a3,a3,0x17
20001734:	8fd5                	or	a5,a5,a3
20001736:	8fcd                	or	a5,a5,a1
20001738:	c61c                	sw	a5,8(a2)
2000173a:	8082                	ret

2000173c <omw_svc_24g_tx_end>:
2000173c:	200027b7          	lui	a5,0x20002
20001740:	000780a3          	sb	zero,1(a5) # 20002001 <tx_restart_flag>
20001744:	200027b7          	lui	a5,0x20002
20001748:	4705                	li	a4,1
2000174a:	fce784a3          	sb	a4,-55(a5) # 20001fc9 <current_tx_rx_switch_flag>
2000174e:	8082                	ret

20001750 <omw_svc_24g_rx_end>:
20001750:	200027b7          	lui	a5,0x20002
20001754:	e6878793          	addi	a5,a5,-408 # 20001e68 <rf_2g4_mgr>
20001758:	02078fa3          	sb	zero,63(a5)
2000175c:	200027b7          	lui	a5,0x20002
20001760:	00078023          	sb	zero,0(a5) # 20002000 <rx_restart_flag>
20001764:	e151                	bnez	a0,200017e8 <omw_svc_24g_rx_end+0x98>
20001766:	200027b7          	lui	a5,0x20002
2000176a:	fcc7a783          	lw	a5,-52(a5) # 20001fcc <ptr_rx_data>
2000176e:	cfad                	beqz	a5,200017e8 <omw_svc_24g_rx_end+0x98>
20001770:	1151                	addi	sp,sp,-12
20001772:	c406                	sw	ra,8(sp)
20001774:	c222                	sw	s0,4(sp)
20001776:	200027b7          	lui	a5,0x20002
2000177a:	0027c783          	lbu	a5,2(a5) # 20002002 <tx_rx_cfg_mode>
2000177e:	0ff7f793          	zext.b	a5,a5
20001782:	e7b1                	bnez	a5,200017ce <omw_svc_24g_rx_end+0x7e>
20001784:	200027b7          	lui	a5,0x20002
20001788:	fcc78793          	addi	a5,a5,-52 # 20001fcc <ptr_rx_data>
2000178c:	4398                	lw	a4,0(a5)
2000178e:	20002437          	lui	s0,0x20002
20001792:	e6840413          	addi	s0,s0,-408 # 20001e68 <rf_2g4_mgr>
20001796:	01e44683          	lbu	a3,30(s0)
2000179a:	00d70023          	sb	a3,0(a4)
2000179e:	4398                	lw	a4,0(a5)
200017a0:	02544683          	lbu	a3,37(s0)
200017a4:	00d700a3          	sb	a3,1(a4)
200017a8:	4388                	lw	a0,0(a5)
200017aa:	439c                	lw	a5,0(a5)
200017ac:	0017c583          	lbu	a1,1(a5)
200017b0:	0589                	addi	a1,a1,2 # fffc0002 <__StackTop+0xdffbc002>
200017b2:	0ff5f593          	zext.b	a1,a1
200017b6:	af8ff0ef          	jal	20000aae <rf_2g4_rx_handler>
200017ba:	00040f23          	sb	zero,30(s0)
200017be:	020402a3          	sb	zero,37(s0)
200017c2:	02040323          	sb	zero,38(s0)
200017c6:	40a2                	lw	ra,8(sp)
200017c8:	4412                	lw	s0,4(sp)
200017ca:	0131                	addi	sp,sp,12
200017cc:	8082                	ret
200017ce:	200027b7          	lui	a5,0x20002
200017d2:	fcc7a503          	lw	a0,-52(a5) # 20001fcc <ptr_rx_data>
200017d6:	200007b7          	lui	a5,0x20000
200017da:	5387d583          	lhu	a1,1336(a5) # 20000538 <rf_2g4_rx_data_length>
200017de:	0ff5f593          	zext.b	a1,a1
200017e2:	accff0ef          	jal	20000aae <rf_2g4_rx_handler>
200017e6:	b7c5                	j	200017c6 <omw_svc_24g_rx_end+0x76>
200017e8:	8082                	ret
	...
