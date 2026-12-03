
.//Obj/10N20_V14.elf:     file format elf32-littleriscv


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
10000048:	7ba030ef          	jal	10003802 <sys_entry>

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
100000b8:	7e078793          	addi	a5,a5,2016 # 200017e0 <state>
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
100000c8:	7e078793          	addi	a5,a5,2016 # 200017e0 <state>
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
10000100:	7e078793          	addi	a5,a5,2016 # 200017e0 <state>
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
10000146:	7e048493          	addi	s1,s1,2016 # 200017e0 <state>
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
10000182:	7e070713          	addi	a4,a4,2016 # 200017e0 <state>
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
100001c2:	7e078793          	addi	a5,a5,2016 # 200017e0 <state>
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
10000210:	7e040413          	addi	s0,s0,2016 # 200017e0 <state>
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
10000280:	9ac78793          	addi	a5,a5,-1620 # 200019ac <id_map>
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
100002b8:	7e078793          	addi	a5,a5,2016 # 200017e0 <state>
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
100002d0:	00174683          	lbu	a3,1(a4) # 1003f001 <__etext+0x398a9>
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
1000032a:	7e078793          	addi	a5,a5,2016 # 200017e0 <state>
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
10000344:	7e078793          	addi	a5,a5,2016 # 200017e0 <state>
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
100003ec:	fff38513          	addi	a0,t2,-1 # 7fff <detect.c.4cd80289+0xf9>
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
10000406:	88070713          	addi	a4,a4,-1920 # 13880 <driver_timer.c.81898d17+0x163d>
    for (uint32_t i = 0; i < 6U; i++)
1000040a:	4781                	li	a5,0
        if (filt[i] == sens) { lv = i; break; }
1000040c:	04e50163          	beq	a0,a4,1000044e <at10_threshold_reg+0x4a>
10000410:	673d                	lui	a4,0xf
10000412:	a6070713          	addi	a4,a4,-1440 # ea60 <driver_gpio.c.e013e4e2+0x6fa>
    for (uint32_t i = 0; i < 6U; i++)
10000416:	4785                	li	a5,1
        if (filt[i] == sens) { lv = i; break; }
10000418:	02e50b63          	beq	a0,a4,1000044e <at10_threshold_reg+0x4a>
1000041c:	6725                	lui	a4,0x9
1000041e:	8b870713          	addi	a4,a4,-1864 # 88b8 <dev_radar.c.b120970f+0x36f>
    for (uint32_t i = 0; i < 6U; i++)
10000422:	4789                	li	a5,2
        if (filt[i] == sens) { lv = i; break; }
10000424:	02e50563          	beq	a0,a4,1000044e <at10_threshold_reg+0x4a>
10000428:	671d                	lui	a4,0x7
1000042a:	53070713          	addi	a4,a4,1328 # 7530 <group.c.5ab8f13a+0x7b9>
    for (uint32_t i = 0; i < 6U; i++)
1000042e:	478d                	li	a5,3
        if (filt[i] == sens) { lv = i; break; }
10000430:	00e50f63          	beq	a0,a4,1000044e <at10_threshold_reg+0x4a>
10000434:	6719                	lui	a4,0x6
10000436:	1a870713          	addi	a4,a4,424 # 61a8 <lamp.c.d20582f1+0x34b>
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
10000452:	02c70713          	addi	a4,a4,44 # 1000502c <x100.1>
10000456:	078a                	slli	a5,a5,0x2
10000458:	97ba                	add	a5,a5,a4
1000045a:	439c                	lw	a5,0(a5)
    if (reg < 1U) reg = 1U;
1000045c:	06300713          	li	a4,99
10000460:	4505                	li	a0,1
    reg = (x100[lv] + 50U) / 100U;
10000462:	03278793          	addi	a5,a5,50 # 8032 <detect.c.4cd80289+0x12c>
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
10000482:	7e078793          	addi	a5,a5,2016 # 200017e0 <state>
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
10000516:	02c70713          	addi	a4,a4,44 # 1000502c <x100.1>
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
10000590:	b307a503          	lw	a0,-1232(a5) # 20001b30 <s_scl_mask>
10000594:	4581                	li	a1,0
10000596:	bf65                	j	1000054e <gpio_set_output>

10000598 <sda_output_low>:
}

/* -------- SDA 저수준 제어 (외부 풀업 없음) -------- */
static inline void sda_output_low(void)
{
	gpio_set_output(s_sda_mask,GPIO_LOW);
10000598:	200027b7          	lui	a5,0x20002
1000059c:	b347a503          	lw	a0,-1228(a5) # 20001b34 <s_sda_mask>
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
1000068e:	02c78793          	addi	a5,a5,44 # 1040202c <__etext+0x3fc8d4>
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
100006fa:	7e078793          	addi	a5,a5,2016 # 200017e0 <state>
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
10000724:	7e078793          	addi	a5,a5,2016 # 200017e0 <state>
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
10000760:	8037c783          	lbu	a5,-2045(a5) # 20001803 <cfg+0x13>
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
10000784:	7f27c783          	lbu	a5,2034(a5) # 200017f2 <cfg+0x2>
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
100007b4:	7e078793          	addi	a5,a5,2016 # 200017e0 <state>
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
100007d4:	7e040413          	addi	s0,s0,2016 # 200017e0 <state>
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
1000080c:	7e078793          	addi	a5,a5,2016 # 200017e0 <state>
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
100008a2:	7e078793          	addi	a5,a5,2016 # 200017e0 <state>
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
100008fa:	7e048493          	addi	s1,s1,2016 # 200017e0 <state>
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
10000928:	0789                	addi	a5,a5,2 # 7002 <group.c.5ab8f13a+0x28b>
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
10000a3c:	02c50513          	addi	a0,a0,44 # 1000502c <x100.1>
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
10000cc0:	b307a503          	lw	a0,-1232(a5) # 20001b30 <s_scl_mask>
10000cc4:	b7c1                	j	10000c84 <gpio_set_input.constprop.0>

10000cc6 <sda_release_high>:
}

static inline void sda_release_high(void)
{
    gpio_set_input(s_sda_mask, GPIO_MODE_IN_PULL_UP);
10000cc6:	200027b7          	lui	a5,0x20002
10000cca:	b347a503          	lw	a0,-1228(a5) # 20001b34 <s_sda_mask>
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
10000d42:	17fd                	addi	a5,a5,-1 # ffff <driver_gpio.c.e013e4e2+0x1c99>
10000d44:	7e040413          	addi	s0,s0,2016 # 200017e0 <state>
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
10000d7e:	7e078793          	addi	a5,a5,2016 # 200017e0 <state>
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
10000d9a:	02c48493          	addi	s1,s1,44 # 1000502c <x100.1>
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
10000ddc:	dc4080e7          	jalr	-572(ra) # 20000b9c <delay_us>
    scl_release_high();
10000de0:	3df1                	jal	10000cbc <scl_release_high>
    delay_us(2);
10000de2:	4509                	li	a0,2
10000de4:	10000097          	auipc	ra,0x10000
10000de8:	db8080e7          	jalr	-584(ra) # 20000b9c <delay_us>
    sda_output_low();          // SDA Low (SCL High 인 동안)
10000dec:	facff0ef          	jal	10000598 <sda_output_low>
    delay_us(2);
10000df0:	4509                	li	a0,2
10000df2:	10000097          	auipc	ra,0x10000
10000df6:	daa080e7          	jalr	-598(ra) # 20000b9c <delay_us>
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
10000e08:	d9830067          	jr	-616(t1) # 20000b9c <delay_us>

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
10000e1a:	d86080e7          	jalr	-634(ra) # 20000b9c <delay_us>
    scl_release_high();        // SCL High
10000e1e:	3d79                	jal	10000cbc <scl_release_high>
    delay_us(2);
10000e20:	4509                	li	a0,2
10000e22:	10000097          	auipc	ra,0x10000
10000e26:	d7a080e7          	jalr	-646(ra) # 20000b9c <delay_us>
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
10000e36:	d6a30067          	jr	-662(t1) # 20000b9c <delay_us>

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
10000e58:	d48080e7          	jalr	-696(ra) # 20000b9c <delay_us>
        scl_release_high();       // SCL High, 슬레이브가 샘플링
10000e5c:	3585                	jal	10000cbc <scl_release_high>
        delay_us(2);
10000e5e:	4509                	li	a0,2
10000e60:	10000097          	auipc	ra,0x10000
10000e64:	d3c080e7          	jalr	-708(ra) # 20000b9c <delay_us>
        scl_output_low();
10000e68:	f24ff0ef          	jal	1000058c <scl_output_low>
        delay_us(1);
10000e6c:	4505                	li	a0,1
10000e6e:	10000097          	auipc	ra,0x10000
10000e72:	d2e080e7          	jalr	-722(ra) # 20000b9c <delay_us>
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
10000e90:	d10080e7          	jalr	-752(ra) # 20000b9c <delay_us>
    scl_release_high();           // SCL 을 High 로 올려 ACK 읽기
10000e94:	3525                	jal	10000cbc <scl_release_high>
    delay_us(2);
10000e96:	4509                	li	a0,2
10000e98:	10000097          	auipc	ra,0x10000
10000e9c:	d04080e7          	jalr	-764(ra) # 20000b9c <delay_us>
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
10000eaa:	b347a783          	lw	a5,-1228(a5) # 20001b34 <s_sda_mask>
10000eae:	8c7d                	and	s0,s0,a5
    uint8_t ack = sda_read();
    scl_output_low();
10000eb0:	edcff0ef          	jal	1000058c <scl_output_low>
    delay_us(1);
10000eb4:	4505                	li	a0,1
10000eb6:	10000097          	auipc	ra,0x10000
10000eba:	ce6080e7          	jalr	-794(ra) # 20000b9c <delay_us>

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
10000f08:	7e040413          	addi	s0,s0,2016 # 200017e0 <state>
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
10000f32:	c6e080e7          	jalr	-914(ra) # 20000b9c <delay_us>
	REG_WRT(0x40000050,0x3);
10000f36:	460d                	li	a2,3
10000f38:	c8b0                	sw	a2,80(s1)
	delay_us(5); //Tpls 5us
10000f3a:	4515                	li	a0,5
10000f3c:	10000097          	auipc	ra,0x10000
10000f40:	c60080e7          	jalr	-928(ra) # 20000b9c <delay_us>
	REG_WRT(0x40000050,0x7);
10000f44:	469d                	li	a3,7
	delay_us(1); //Tpls 5us
10000f46:	4705                	li	a4,1
10000f48:	853a                	mv	a0,a4
	REG_WRT(0x40000050,0x7);
10000f4a:	c8b4                	sw	a3,80(s1)
	delay_us(1); //Tpls 5us
10000f4c:	10000097          	auipc	ra,0x10000
10000f50:	c50080e7          	jalr	-944(ra) # 20000b9c <delay_us>
	REG_WRT(0x40000050,0xF);
10000f54:	473d                	li	a4,15
10000f56:	c8b8                	sw	a4,80(s1)
	delay_us(6); //Tpls 5us
10000f58:	4519                	li	a0,6
10000f5a:	10000097          	auipc	ra,0x10000
10000f5e:	c42080e7          	jalr	-958(ra) # 20000b9c <delay_us>
    t = *(volatile int *)(0x1f803f30);
10000f62:	1f8047b7          	lui	a5,0x1f804
10000f66:	f307a783          	lw	a5,-208(a5) # 1f803f30 <__etext+0xf7fe7d8>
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
10000ffe:	f3c7a603          	lw	a2,-196(a5) # 1f803f3c <__etext+0xf7fe7e4>
10001002:	f407a683          	lw	a3,-192(a5)
10001006:	37c40513          	addi	a0,s0,892
1000100a:	31e5                	jal	10000cf2 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_div2_a, &g_gpadc_div2_b, GPADC_OTP_CALI_DIV2_HIGH, GPADC_OTP_CALI_DIV2_LOW, GPADC_CALI_DIV2_DELTA_HI, GPADC_CALI_DIV2_DELTA_LO);
1000100c:	1f8047b7          	lui	a5,0x1f804
10001010:	f447a603          	lw	a2,-188(a5) # 1f803f44 <__etext+0xf7fe7ec>
10001014:	f487a683          	lw	a3,-184(a5)
10001018:	38840593          	addi	a1,s0,904
1000101c:	38440513          	addi	a0,s0,900
10001020:	39c9                	jal	10000cf2 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_div3_a, &g_gpadc_div3_b, GPADC_OTP_CALI_DIV3_HIGH, GPADC_OTP_CALI_DIV3_LOW, GPADC_CALI_DIV3_DELTA_HI, GPADC_CALI_DIV3_DELTA_LO);
10001022:	1f8047b7          	lui	a5,0x1f804
10001026:	f4c7a603          	lw	a2,-180(a5) # 1f803f4c <__etext+0xf7fe7f4>
1000102a:	f507a683          	lw	a3,-176(a5)
1000102e:	39040593          	addi	a1,s0,912
10001032:	38c40513          	addi	a0,s0,908
10001036:	3975                	jal	10000cf2 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_div4_a, &g_gpadc_div4_b, GPADC_OTP_CALI_DIV4_HIGH, GPADC_OTP_CALI_DIV4_LOW, GPADC_CALI_DIV4_DELTA_HI, GPADC_CALI_DIV4_DELTA_LO);
10001038:	1f8047b7          	lui	a5,0x1f804
1000103c:	f547a603          	lw	a2,-172(a5) # 1f803f54 <__etext+0xf7fe7fc>
10001040:	f587a683          	lw	a3,-168(a5)
10001044:	39840593          	addi	a1,s0,920
10001048:	39440513          	addi	a0,s0,916
1000104c:	315d                	jal	10000cf2 <gpadc_InternalCalibrationOneRange.constprop.0.isra.0>
    stasus &= gpadc_InternalCalibrationOneRange(&g_gpadc_vbat_a, &g_gpadc_vbat_b, GPADC_OTP_CALI_VBAT_HIGH, GPADC_OTP_CALI_VBAT_LOW, GPADC_CALI_VBAT_DELTA_HI, GPADC_CALI_VBAT_DELTA_LO);
1000104e:	1f8047b7          	lui	a5,0x1f804
10001052:	f707a603          	lw	a2,-144(a5) # 1f803f70 <__etext+0xf7fe818>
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
1000107c:	88078793          	addi	a5,a5,-1920 # 6880 <remote.c.2cd97691+0x2e3>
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
100010f4:	7e048493          	addi	s1,s1,2016 # 200017e0 <state>
    uint32_t magic = SETTINGS_MAGIC;
100010f8:	c03e                	sw	a5,0(sp)
    if (saved_valid && memcmp(&saved, &cfg, sizeof(cfg)) == 0) return;
100010fa:	3a24c783          	lbu	a5,930(s1)
100010fe:	200015b7          	lui	a1,0x20001
10001102:	20002437          	lui	s0,0x20002
10001106:	7f058593          	addi	a1,a1,2032 # 200017f0 <cfg>
1000110a:	b8440413          	addi	s0,s0,-1148 # 20001b84 <saved>
1000110e:	cb91                	beqz	a5,10001122 <settings_save+0x42>
10001110:	4651                	li	a2,20
10001112:	8522                	mv	a0,s0
10001114:	613030ef          	jal	10004f26 <memcmp>
10001118:	200017b7          	lui	a5,0x20001
1000111c:	7f078593          	addi	a1,a5,2032 # 200017f0 <cfg>
10001120:	cd0d                	beqz	a0,1000115a <settings_save+0x7a>
    saved = cfg;
10001122:	4651                	li	a2,20
10001124:	8522                	mv	a0,s0
10001126:	5eb030ef          	jal	10004f10 <memcpy>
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
10001150:	0511                	addi	a0,a0,4 # 1003c004 <__etext+0x368ac>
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
1000116e:	7e040413          	addi	s0,s0,2016 # 200017e0 <state>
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
1000118e:	00f70023          	sb	a5,0(a4) # 7000 <group.c.5ab8f13a+0x289>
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
100011ec:	f4c78793          	addi	a5,a5,-180 # 10004f4c <memcmp+0x26>
100011f0:	050a                	slli	a0,a0,0x2
100011f2:	953e                	add	a0,a0,a5
100011f4:	411c                	lw	a5,0(a0)
100011f6:	8782                	jr	a5
    case 0x00: cfg.group = 1; relay = 0; break;
100011f8:	200027b7          	lui	a5,0x20002
100011fc:	4705                	li	a4,1
    case 0x01: cfg.group = 2; relay = 0; break;
100011fe:	80e78123          	sb	a4,-2046(a5) # 20001802 <cfg+0x12>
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
10001234:	7e078793          	addi	a5,a5,2016 # 200017e0 <state>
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
1000125a:	7e078793          	addi	a5,a5,2016 # 200017e0 <state>
1000125e:	00e78923          	sb	a4,18(a5)
        if (press == PRESS_LONG) cfg.flags &= (uint8_t)~FL_FADE;
10001262:	4709                	li	a4,2
10001264:	fee595e3          	bne	a1,a4,1000124e <key_apply+0x6c>
10001268:	0117c703          	lbu	a4,17(a5)
1000126c:	fbf77713          	andi	a4,a4,-65
10001270:	bfe9                	j	1000124a <key_apply+0x68>
    case 0x08: cfg.sens = SENS_KEY_08; break;
10001272:	67d1                	lui	a5,0x14
10001274:	20001737          	lui	a4,0x20001
10001278:	88078793          	addi	a5,a5,-1920 # 13880 <driver_timer.c.81898d17+0x163d>
    case 0x0D: cfg.sens = (press == PRESS_LONG) ? SENS_KEY_0D_LONG : SENS_KEY_0D; break;
1000127c:	7ef72a23          	sw	a5,2036(a4) # 200017f4 <cfg+0x4>
10001280:	b7f9                	j	1000124e <key_apply+0x6c>
    case 0x09: cfg.sens = SENS_KEY_09; break;
10001282:	67bd                	lui	a5,0xf
10001284:	20001737          	lui	a4,0x20001
10001288:	a6078793          	addi	a5,a5,-1440 # ea60 <driver_gpio.c.e013e4e2+0x6fa>
1000128c:	bfc5                	j	1000127c <key_apply+0x9a>
    case 0x0C: cfg.sens = SENS_KEY_0C; break;
1000128e:	679d                	lui	a5,0x7
10001290:	20001737          	lui	a4,0x20001
10001294:	53078793          	addi	a5,a5,1328 # 7530 <group.c.5ab8f13a+0x7b9>
10001298:	b7d5                	j	1000127c <key_apply+0x9a>
    case 0x0D: cfg.sens = (press == PRESS_LONG) ? SENS_KEY_0D_LONG : SENS_KEY_0D; break;
1000129a:	4789                	li	a5,2
1000129c:	00f59863          	bne	a1,a5,100012ac <key_apply+0xca>
100012a0:	6795                	lui	a5,0x5
100012a2:	e2078793          	addi	a5,a5,-480 # 4e20 <__RAM_SIZE+0xe20>
100012a6:	20001737          	lui	a4,0x20001
100012aa:	bfc9                	j	1000127c <key_apply+0x9a>
100012ac:	6799                	lui	a5,0x6
100012ae:	1a878793          	addi	a5,a5,424 # 61a8 <lamp.c.d20582f1+0x34b>
100012b2:	bfd5                	j	100012a6 <key_apply+0xc4>
    case 0x0A: cfg.standby_pct = STANDBY_PCT_KEY_0A; break;
100012b4:	200017b7          	lui	a5,0x20001
100012b8:	7e0789a3          	sb	zero,2035(a5) # 200017f3 <cfg+0x3>
100012bc:	bf49                	j	1000124e <key_apply+0x6c>
    case 0x0B: cfg.standby_pct = STANDBY_PCT_KEY_0B; break;
100012be:	200017b7          	lui	a5,0x20001
100012c2:	4729                	li	a4,10
    case 0x0F: cfg.standby_pct = STANDBY_PCT_KEY_0F; break;
100012c4:	7ee789a3          	sb	a4,2035(a5) # 200017f3 <cfg+0x3>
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
100012e2:	20001737          	lui	a4,0x20001
100012e6:	71078793          	addi	a5,a5,1808 # 2710 <__STACK_SIZE+0x2410>
    else if (press == PRESS_LONG) cfg.hold_ms = long_s * 1000U;
100012ea:	7ef72c23          	sw	a5,2040(a4) # 200017f8 <cfg+0x8>
100012ee:	b785                	j	1000124e <key_apply+0x6c>
100012f0:	4789                	li	a5,2
100012f2:	f4f59ee3          	bne	a1,a5,1000124e <key_apply+0x6c>
100012f6:	200017b7          	lui	a5,0x20001
100012fa:	7d000713          	li	a4,2000
100012fe:	7ee7ac23          	sw	a4,2040(a5) # 200017f8 <cfg+0x8>
10001302:	b7b1                	j	1000124e <key_apply+0x6c>
    if (press == PRESS_SHORT)     cfg.hold_ms = short_s * 1000U;
10001304:	4785                	li	a5,1
10001306:	00f59863          	bne	a1,a5,10001316 <key_apply+0x134>
1000130a:	6795                	lui	a5,0x5
1000130c:	20001737          	lui	a4,0x20001
10001310:	e2078793          	addi	a5,a5,-480 # 4e20 <__RAM_SIZE+0xe20>
10001314:	bfd9                	j	100012ea <key_apply+0x108>
    else if (press == PRESS_LONG) cfg.hold_ms = long_s * 1000U;
10001316:	4789                	li	a5,2
10001318:	f2f59be3          	bne	a1,a5,1000124e <key_apply+0x6c>
1000131c:	0002c7b7          	lui	a5,0x2c
10001320:	20001737          	lui	a4,0x20001
10001324:	f2078793          	addi	a5,a5,-224 # 2bf20 <hal_clock.c.3991232a+0x130f8>
10001328:	b7c9                	j	100012ea <key_apply+0x108>
    if (press == PRESS_SHORT)     cfg.hold_ms = short_s * 1000U;
1000132a:	4785                	li	a5,1
1000132c:	00f59863          	bne	a1,a5,1000133c <key_apply+0x15a>
10001330:	679d                	lui	a5,0x7
10001332:	20001737          	lui	a4,0x20001
10001336:	53078793          	addi	a5,a5,1328 # 7530 <group.c.5ab8f13a+0x7b9>
1000133a:	bf45                	j	100012ea <key_apply+0x108>
    else if (press == PRESS_LONG) cfg.hold_ms = long_s * 1000U;
1000133c:	4789                	li	a5,2
1000133e:	f0f598e3          	bne	a1,a5,1000124e <key_apply+0x6c>
10001342:	000497b7          	lui	a5,0x49
10001346:	20001737          	lui	a4,0x20001
1000134a:	3e078793          	addi	a5,a5,992 # 493e0 <__ROM_SIZE+0x93e0>
1000134e:	bf71                	j	100012ea <key_apply+0x108>
    if (press == PRESS_SHORT)     cfg.hold_ms = short_s * 1000U;
10001350:	4785                	li	a5,1
10001352:	00f59863          	bne	a1,a5,10001362 <key_apply+0x180>
10001356:	67bd                	lui	a5,0xf
10001358:	20001737          	lui	a4,0x20001
1000135c:	a6078793          	addi	a5,a5,-1440 # ea60 <driver_gpio.c.e013e4e2+0x6fa>
10001360:	b769                	j	100012ea <key_apply+0x108>
    else if (press == PRESS_LONG) cfg.hold_ms = long_s * 1000U;
10001362:	4789                	li	a5,2
10001364:	eef595e3          	bne	a1,a5,1000124e <key_apply+0x6c>
10001368:	000927b7          	lui	a5,0x92
1000136c:	20001737          	lui	a4,0x20001
10001370:	7c078793          	addi	a5,a5,1984 # 927c0 <__ROM_SIZE+0x527c0>
10001374:	bf9d                	j	100012ea <key_apply+0x108>
    case 0x12: cfg.lux_mv = LUX_KEY_12; break;
10001376:	6785                	lui	a5,0x1
10001378:	20002737          	lui	a4,0x20002
1000137c:	ba478793          	addi	a5,a5,-1116 # ba4 <__STACK_SIZE+0x8a4>
    case 0x16: cfg.lux_mv = LUX_KEY_16; break;
10001380:	80f71023          	sh	a5,-2048(a4) # 20001800 <cfg+0x10>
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
100013a2:	80079023          	sh	zero,-2048(a5) # 20001800 <cfg+0x10>
100013a6:	b565                	j	1000124e <key_apply+0x6c>
        cfg.mode = MODE_MANUAL;
100013a8:	200017b7          	lui	a5,0x20001
100013ac:	7e078793          	addi	a5,a5,2016 # 200017e0 <state>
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
100013c2:	7e078793          	addi	a5,a5,2016 # 200017e0 <state>
100013c6:	4709                	li	a4,2
100013c8:	00e78823          	sb	a4,16(a5)
        cfg.manual_pct = 0;
100013cc:	020781a3          	sb	zero,35(a5)
        break;
100013d0:	bd0d                	j	10001202 <key_apply+0x20>
        cfg.group = GROUP_NONE;
100013d2:	200017b7          	lui	a5,0x20001
100013d6:	7e078793          	addi	a5,a5,2016 # 200017e0 <state>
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
100013f4:	7e078793          	addi	a5,a5,2016 # 200017e0 <state>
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
1000141c:	8b870713          	addi	a4,a4,-1864 # 88b8 <dev_radar.c.b120970f+0x36f>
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
1000142e:	7e040413          	addi	s0,s0,2016 # 200017e0 <state>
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
10001476:	7e040413          	addi	s0,s0,2016 # 200017e0 <state>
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
    diag_tx_t = NOW();
1000149e:	200017b7          	lui	a5,0x20001
100014a2:	7e078793          	addi	a5,a5,2016 # 200017e0 <state>
100014a6:	4798                	lw	a4,8(a5)
100014a8:	38078793          	addi	a5,a5,896
    rf_private_2g4_tx_data(p, MAX_RF_LENGTH, rf_cfg.channel);
100014ac:	02700593          	li	a1,39
    diag_tx_t = NOW();
100014b0:	c7f8                	sw	a4,76(a5)
    diag_tx_n++;
100014b2:	4bb8                	lw	a4,80(a5)
100014b4:	0705                	addi	a4,a4,1
100014b6:	cbb8                	sw	a4,80(a5)
    rf_private_2g4_tx_data(p, MAX_RF_LENGTH, rf_cfg.channel);
100014b8:	200007b7          	lui	a5,0x20000
100014bc:	0c87d603          	lhu	a2,200(a5) # 200000c8 <rf_cfg>
100014c0:	74e0306f          	j	10004c0e <rf_private_2g4_tx_data>

100014c4 <resend_task>:
{
100014c4:	1141                	addi	sp,sp,-16
100014c6:	c422                	sw	s0,8(sp)
100014c8:	c606                	sw	ra,12(sp)
100014ca:	c226                	sw	s1,4(sp)
    if (!r->active || !ELAPSED(r->t0, MS2US(r->gap_ms))) return;
100014cc:	00054783          	lbu	a5,0(a0)
{
100014d0:	842a                	mv	s0,a0
    if (!r->active || !ELAPSED(r->t0, MS2US(r->gap_ms))) return;
100014d2:	c7a1                	beqz	a5,1000151a <resend_task+0x56>
    return _u32_tick;
100014d4:	200014b7          	lui	s1,0x20001
100014d8:	7e048493          	addi	s1,s1,2016 # 200017e0 <state>
100014dc:	415c                	lw	a5,4(a0)
100014de:	4498                	lw	a4,8(s1)
100014e0:	3e800693          	li	a3,1000
100014e4:	8f1d                	sub	a4,a4,a5
100014e6:	00354783          	lbu	a5,3(a0)
100014ea:	02d787b3          	mul	a5,a5,a3
100014ee:	02f76663          	bltu	a4,a5,1000151a <resend_task+0x56>
    if (r->count < r->total) {
100014f2:	00154783          	lbu	a5,1(a0)
100014f6:	00254703          	lbu	a4,2(a0)
100014fa:	02e7f563          	bgeu	a5,a4,10001524 <resend_task+0x60>
        r->count++;
100014fe:	0785                	addi	a5,a5,1
10001500:	00f400a3          	sb	a5,1(s0)
10001504:	852e                	mv	a0,a1
10001506:	c032                	sw	a2,0(sp)
        frame_send(buf);
10001508:	3f59                	jal	1000149e <frame_send>
1000150a:	449c                	lw	a5,8(s1)
static uint8_t resend_gap(uint32_t spread) { return (uint8_t)(NOW() % spread + 10U); }
1000150c:	4602                	lw	a2,0(sp)
        r->t0 = NOW();
1000150e:	c05c                	sw	a5,4(s0)
static uint8_t resend_gap(uint32_t spread) { return (uint8_t)(NOW() % spread + 10U); }
10001510:	02c7f7b3          	remu	a5,a5,a2
10001514:	07a9                	addi	a5,a5,10
        r->gap_ms = resend_gap(spread);
10001516:	00f401a3          	sb	a5,3(s0)
}
1000151a:	40b2                	lw	ra,12(sp)
1000151c:	4422                	lw	s0,8(sp)
1000151e:	4492                	lw	s1,4(sp)
10001520:	0141                	addi	sp,sp,16
10001522:	8082                	ret
        r->active = 0;
10001524:	00050023          	sb	zero,0(a0)
10001528:	bfcd                	j	1000151a <resend_task+0x56>

1000152a <group_send_custom.constprop.0>:
void group_send_custom(uint8_t sub, uint8_t arg, uint8_t resend)
1000152a:	1131                	addi	sp,sp,-20
1000152c:	c622                	sw	s0,12(sp)
    if (cfg.group == GROUP_NONE) return;
1000152e:	20001437          	lui	s0,0x20001
void group_send_custom(uint8_t sub, uint8_t arg, uint8_t resend)
10001532:	c806                	sw	ra,16(sp)
10001534:	c426                	sw	s1,8(sp)
    if (cfg.group == GROUP_NONE) return;
10001536:	7e040413          	addi	s0,s0,2016 # 200017e0 <state>
1000153a:	02244703          	lbu	a4,34(s0)
1000153e:	0ff00793          	li	a5,255
10001542:	c23a                	sw	a4,4(sp)
10001544:	06f70963          	beq	a4,a5,100015b6 <group_send_custom.constprop.0+0x8c>
    uint32_t code = ((uint32_t)CMD_CUSTOM << 24) | ((uint32_t)sub << 16) | ((uint32_t)arg << 8) | 0x45U;
10001548:	05a2                	slli	a1,a1,0x8
1000154a:	01051493          	slli	s1,a0,0x10
1000154e:	5c0007b7          	lui	a5,0x5c000
10001552:	8ccd                	or	s1,s1,a1
10001554:	04578793          	addi	a5,a5,69 # 5c000045 <__StackTop+0x3bffc045>
    frame_fill(tx_ir, cfg.group, new_id(PKT_IR), PKT_IR, code, group_my_id());
10001558:	4505                	li	a0,1
    uint32_t code = ((uint32_t)CMD_CUSTOM << 24) | ((uint32_t)sub << 16) | ((uint32_t)arg << 8) | 0x45U;
1000155a:	8cdd                	or	s1,s1,a5
    frame_fill(tx_ir, cfg.group, new_id(PKT_IR), PKT_IR, code, group_my_id());
1000155c:	d19fe0ef          	jal	10000274 <new_id>
10001560:	c02a                	sw	a0,0(sp)
10001562:	d6bfe0ef          	jal	100002cc <group_my_id>
    p[16] = id;
10001566:	4782                	lw	a5,0(sp)
    p[15] = group;
10001568:	4712                	lw	a4,4(sp)
    p[22] = press;
1000156a:	3ea40523          	sb	a0,1002(s0)
    p[16] = id;
1000156e:	3ef40223          	sb	a5,996(s0)
    p[17] = type;
10001572:	4785                	li	a5,1
10001574:	3ef402a3          	sb	a5,997(s0)
    p[18] = (uint8_t)(data >> 24);
10001578:	05c00793          	li	a5,92
1000157c:	3ef40323          	sb	a5,998(s0)
    p[19] = (uint8_t)(data >> 16);
10001580:	0104d793          	srli	a5,s1,0x10
10001584:	3ef403a3          	sb	a5,999(s0)
    frame_send(tx_ir);
10001588:	3d440513          	addi	a0,s0,980
    p[20] = (uint8_t)(data >> 8);
1000158c:	80a1                	srli	s1,s1,0x8
    p[21] = (uint8_t)data;
1000158e:	04500793          	li	a5,69
    p[20] = (uint8_t)(data >> 8);
10001592:	3e940423          	sb	s1,1000(s0)
    p[15] = group;
10001596:	3ee401a3          	sb	a4,995(s0)
    p[21] = (uint8_t)data;
1000159a:	3ef404a3          	sb	a5,1001(s0)
    frame_send(tx_ir);
1000159e:	3701                	jal	1000149e <frame_send>
}
100015a0:	4432                	lw	s0,12(sp)
100015a2:	40c2                	lw	ra,16(sp)
100015a4:	44a2                	lw	s1,8(sp)
    if (resend) resend_start(&rs_ir, 20);
100015a6:	20000537          	lui	a0,0x20000
100015aa:	45d1                	li	a1,20
100015ac:	11450513          	addi	a0,a0,276 # 20000114 <rs_ir>
}
100015b0:	0151                	addi	sp,sp,20
    if (resend) resend_start(&rs_ir, 20);
100015b2:	cfdfe06f          	j	100002ae <resend_start>
}
100015b6:	40c2                	lw	ra,16(sp)
100015b8:	4432                	lw	s0,12(sp)
100015ba:	44a2                	lw	s1,8(sp)
100015bc:	0151                	addi	sp,sp,20
100015be:	8082                	ret

100015c0 <claim.part.0>:
static void claim(uint8_t pos)
100015c0:	1161                	addi	sp,sp,-8
    cfg.flags = (uint8_t)((cfg.flags & ~FL_POS) | pos);
100015c2:	20001737          	lui	a4,0x20001
100015c6:	7e070713          	addi	a4,a4,2016 # 200017e0 <state>
static void claim(uint8_t pos)
100015ca:	c206                	sw	ra,4(sp)
    cfg.flags = (uint8_t)((cfg.flags & ~FL_POS) | pos);
100015cc:	01174783          	lbu	a5,17(a4)
100015d0:	c02a                	sw	a0,0(sp)
100015d2:	9b81                	andi	a5,a5,-32
100015d4:	8fc9                	or	a5,a5,a0
100015d6:	00f708a3          	sb	a5,17(a4)
    settings_save();
100015da:	3619                	jal	100010e0 <settings_save>
    if (next_pos <= pos) next_pos = (uint8_t)(pos + 1U);
100015dc:	200007b7          	lui	a5,0x20000
100015e0:	0c078793          	addi	a5,a5,192 # 200000c0 <floor_hold>
100015e4:	0047c703          	lbu	a4,4(a5)
100015e8:	4582                	lw	a1,0(sp)
100015ea:	00e5e663          	bltu	a1,a4,100015f6 <claim.part.0+0x36>
100015ee:	00158713          	addi	a4,a1,1
100015f2:	00e78223          	sb	a4,4(a5)
    group_send_custom(SUB_CLAIM, pos, 1);
100015f6:	450d                	li	a0,3
100015f8:	3f0d                	jal	1000152a <group_send_custom.constprop.0>
}
100015fa:	4092                	lw	ra,4(sp)
    lamp_seq_start(SEQ_ACK, 0);                 /* 번호를 받은 기기 표시 */
100015fc:	4581                	li	a1,0
100015fe:	4509                	li	a0,2
}
10001600:	0121                	addi	sp,sp,8
    lamp_seq_start(SEQ_ACK, 0);                 /* 번호를 받은 기기 표시 */
10001602:	f72ff06f          	j	10000d74 <lamp_seq_start>

10001606 <log_printf>:

    return 0;
}

void log_printf(const char *format, ...)
{
10001606:	eec10113          	addi	sp,sp,-276
1000160a:	c02a                	sw	a0,0(sp)
1000160c:	df86                	sw	ra,252(sp)
1000160e:	dda2                	sw	s0,248(sp)
10001610:	dba6                	sw	s1,244(sp)
10001612:	0948                	addi	a0,sp,148
10001614:	dd7c                	sw	a5,124(a0)
10001616:	d56c                	sw	a1,108(a0)
10001618:	d930                	sw	a2,112(a0)
1000161a:	d974                	sw	a3,116(a0)
1000161c:	dd38                	sw	a4,120(a0)
	va_list ap;

	va_start(ap, format);
1000161e:	021c                	addi	a5,sp,256
10001620:	ca3e                	sw	a5,20(sp)
    uint8_t uart_tx_local_ptr = 0;
10001622:	000109a3          	sb	zero,19(sp)
    char HexFormat = 0;
10001626:	c202                	sw	zero,4(sp)
    while(*format)
10001628:	4702                	lw	a4,0(sp)
1000162a:	00074703          	lbu	a4,0(a4)
1000162e:	e731                	bnez	a4,1000167a <log_printf+0x74>
    uart_send(LOG_UART, uart_tx_buff, uart_tx_local_ptr);
10001630:	01314583          	lbu	a1,19(sp)
10001634:	1068                	addi	a0,sp,44
10001636:	e9aff0ef          	jal	10000cd0 <uart_send.constprop.0>

    dbg_print_string_raw(format, ap);

    va_end(ap);
}
1000163a:	50fe                	lw	ra,252(sp)
1000163c:	546e                	lw	s0,248(sp)
1000163e:	54de                	lw	s1,244(sp)
10001640:	11410113          	addi	sp,sp,276
10001644:	8082                	ret
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
10001646:	0685                	addi	a3,a3,1
10001648:	4702                	lw	a4,0(sp)
1000164a:	00d70433          	add	s0,a4,a3
1000164e:	00044703          	lbu	a4,0(s0)
10001652:	1cc70863          	beq	a4,a2,10001822 <log_printf+0x21c>
10001656:	fb65                	bnez	a4,10001646 <log_printf+0x40>
        if(ulIdx>0)
10001658:	ce99                	beqz	a3,10001676 <log_printf+0x70>
            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format, ulIdx);
1000165a:	4602                	lw	a2,0(sp)
1000165c:	01310593          	addi	a1,sp,19
10001660:	1068                	addi	a0,sp,44
10001662:	c63e                	sw	a5,12(sp)
10001664:	c43a                	sw	a4,8(sp)
10001666:	9fcff0ef          	jal	10000862 <print_string_to_buf>
        if(*format == '%')
1000166a:	4722                	lw	a4,8(sp)
1000166c:	02500693          	li	a3,37
10001670:	47b2                	lw	a5,12(sp)
10001672:	1ad70a63          	beq	a4,a3,10001826 <log_printf+0x220>
        format += ulIdx;
10001676:	c022                	sw	s0,0(sp)
10001678:	bf45                	j	10001628 <log_printf+0x22>
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
1000167a:	4681                	li	a3,0
1000167c:	02500613          	li	a2,37
10001680:	b7e1                	j	10001648 <log_printf+0x42>
           switch(*format++)
10001682:	f9d70713          	addi	a4,a4,-99
10001686:	0ff77713          	zext.b	a4,a4
1000168a:	465d                	li	a2,23
1000168c:	1ce66b63          	bltu	a2,a4,10001862 <log_printf+0x25c>
10001690:	10005637          	lui	a2,0x10005
10001694:	070a                	slli	a4,a4,0x2
10001696:	fcc60613          	addi	a2,a2,-52 # 10004fcc <memcmp+0xa6>
1000169a:	9732                	add	a4,a4,a2
1000169c:	4318                	lw	a4,0(a4)
1000169e:	8702                	jr	a4
100016a0:	05800693          	li	a3,88
100016a4:	1ad71f63          	bne	a4,a3,10001862 <log_printf+0x25c>
                    ulValue = va_arg(vaArgP, unsigned long);
100016a8:	00478493          	addi	s1,a5,4
100016ac:	439c                	lw	a5,0(a5)
                     HexFormat='x';
100016ae:	c23a                	sw	a4,4(sp)
                    ulNeg = 0;
100016b0:	4601                	li	a2,0
                    ulBase = 16;
100016b2:	4741                	li	a4,16
                        ulValue = -(long)ulValue;
100016b4:	cc3e                	sw	a5,24(sp)
                    for(ulIdx = 1;
100016b6:	4585                	li	a1,1
                        (((ulIdx * ulBase) <= ulValue) &&
100016b8:	02e5b6b3          	mulhu	a3,a1,a4
100016bc:	02e58533          	mul	a0,a1,a4
100016c0:	00d036b3          	snez	a3,a3
100016c4:	00a7e463          	bltu	a5,a0,100016cc <log_printf+0xc6>
100016c8:	10068c63          	beqz	a3,100017e0 <log_printf+0x1da>
                    if(ulNeg)
100016cc:	4681                	li	a3,0
100016ce:	ce01                	beqz	a2,100016e6 <log_printf+0xe0>
                    if(ulNeg && (cFill == '0'))
100016d0:	03000513          	li	a0,48
                        ulCount--;
100016d4:	147d                	addi	s0,s0,-1
                    if(ulNeg && (cFill == '0'))
100016d6:	00a39863          	bne	t2,a0,100016e6 <log_printf+0xe0>
                        pcBuf[ulPos++] = '-';
100016da:	02d00693          	li	a3,45
100016de:	00d10e23          	sb	a3,28(sp)
100016e2:	86b2                	mv	a3,a2
                        ulNeg = 0;
100016e4:	4601                	li	a2,0
                    if((ulCount > 1) && (ulCount < 16))
100016e6:	ffe40513          	addi	a0,s0,-2
100016ea:	42b5                	li	t0,13
100016ec:	01c10313          	addi	t1,sp,28
100016f0:	00a2ee63          	bltu	t0,a0,1000170c <log_printf+0x106>
                        for(ulCount--; ulCount; ulCount--)
100016f4:	fff40513          	addi	a0,s0,-1
100016f8:	00d302b3          	add	t0,t1,a3
                            pcBuf[ulPos++] = cFill;
100016fc:	00728023          	sb	t2,0(t0)
                        for(ulCount--; ulCount; ulCount--)
10001700:	157d                	addi	a0,a0,-1
10001702:	0285                	addi	t0,t0,1
10001704:	fd65                	bnez	a0,100016fc <log_printf+0xf6>
10001706:	9436                	add	s0,s0,a3
10001708:	fff40693          	addi	a3,s0,-1
                    if(ulNeg)
1000170c:	ca11                	beqz	a2,10001720 <log_printf+0x11a>
                        pcBuf[ulPos++] = '-';
1000170e:	0e468613          	addi	a2,a3,228
10001712:	0808                	addi	a0,sp,16
10001714:	962a                	add	a2,a2,a0
10001716:	02d00513          	li	a0,45
1000171a:	f2a60423          	sb	a0,-216(a2)
1000171e:	0685                	addi	a3,a3,1
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
10001720:	10005637          	lui	a2,0x10005
10001724:	3fc60393          	addi	t2,a2,1020 # 100053fc <k_bq2+0x54>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
10001728:	10005637          	lui	a2,0x10005
1000172c:	07800413          	li	s0,120
10001730:	3e860613          	addi	a2,a2,1000 # 100053e8 <k_bq2+0x40>
                    for(; ulIdx; ulIdx /= ulBase)
10001734:	e9cd                	bnez	a1,100017e6 <log_printf+0x1e0>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcBuf, ulPos);
10001736:	861a                	mv	a2,t1
10001738:	a035                	j	10001764 <log_printf+0x15e>
                    if((format[-1] == '0') && (ulCount == 0))
1000173a:	03000613          	li	a2,48
1000173e:	00c71463          	bne	a4,a2,10001746 <log_printf+0x140>
10001742:	e011                	bnez	s0,10001746 <log_printf+0x140>
                        cFill = '0';
10001744:	83ba                	mv	t2,a4
                    ulCount *= 10;
10001746:	4629                	li	a2,10
10001748:	02c40633          	mul	a2,s0,a2
1000174c:	fd060613          	addi	a2,a2,-48
                    ulCount += format[-1] - '0';
10001750:	00c70433          	add	s0,a4,a2
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
10001754:	4602                	lw	a2,0(sp)
10001756:	a0cd                	j	10001838 <log_printf+0x232>
                    ulValue = va_arg(vaArgP, unsigned long);
10001758:	00478493          	addi	s1,a5,4
1000175c:	439c                	lw	a5,0(a5)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)&ulValue, 1);
1000175e:	4685                	li	a3,1
10001760:	0830                	addi	a2,sp,24
                    ulValue = va_arg(vaArgP, unsigned long);
10001762:	cc3e                	sw	a5,24(sp)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcBuf, ulPos);
10001764:	01310593          	addi	a1,sp,19
10001768:	1068                	addi	a0,sp,44
1000176a:	8f8ff0ef          	jal	10000862 <print_string_to_buf>
                    break;
1000176e:	a891                	j	100017c2 <log_printf+0x1bc>
                    ulValue = va_arg(vaArgP, unsigned long);
10001770:	00478493          	addi	s1,a5,4
10001774:	439c                	lw	a5,0(a5)
                    if((long)ulValue < 0)
10001776:	0407dd63          	bgez	a5,100017d0 <log_printf+0x1ca>
                        ulValue = -(long)ulValue;
1000177a:	40f007b3          	neg	a5,a5
                        ulNeg = 1;
1000177e:	4605                	li	a2,1
                    ulBase = 10;
10001780:	4729                	li	a4,10
10001782:	bf0d                	j	100016b4 <log_printf+0xae>
                    pcStr = va_arg(vaArgP, char *);
10001784:	4390                	lw	a2,0(a5)
10001786:	00478493          	addi	s1,a5,4
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
1000178a:	4681                	li	a3,0
1000178c:	00d607b3          	add	a5,a2,a3
10001790:	0007c783          	lbu	a5,0(a5)
10001794:	eb8d                	bnez	a5,100017c6 <log_printf+0x1c0>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcStr, ulIdx);
10001796:	01310593          	addi	a1,sp,19
1000179a:	1068                	addi	a0,sp,44
1000179c:	c436                	sw	a3,8(sp)
1000179e:	8c4ff0ef          	jal	10000862 <print_string_to_buf>
                    if(ulCount > ulIdx)
100017a2:	46a2                	lw	a3,8(sp)
100017a4:	0086ff63          	bgeu	a3,s0,100017c2 <log_printf+0x1bc>
                        ulCount -= ulIdx;
100017a8:	8c15                	sub	s0,s0,a3
                            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)" ", 1);
100017aa:	10005637          	lui	a2,0x10005
100017ae:	4685                	li	a3,1
100017b0:	3e460613          	addi	a2,a2,996 # 100053e4 <k_bq2+0x3c>
100017b4:	01310593          	addi	a1,sp,19
100017b8:	1068                	addi	a0,sp,44
100017ba:	147d                	addi	s0,s0,-1
100017bc:	8a6ff0ef          	jal	10000862 <print_string_to_buf>
                        while(ulCount--)
100017c0:	f46d                	bnez	s0,100017aa <log_printf+0x1a4>
                        pcBuf[ulPos++] = '-';
100017c2:	87a6                	mv	a5,s1
100017c4:	b595                	j	10001628 <log_printf+0x22>
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
100017c6:	0685                	addi	a3,a3,1
100017c8:	b7d1                	j	1000178c <log_printf+0x186>
                    ulValue = va_arg(vaArgP, unsigned long);
100017ca:	00478493          	addi	s1,a5,4
100017ce:	439c                	lw	a5,0(a5)
                        ulNeg = 0;
100017d0:	4601                	li	a2,0
100017d2:	b77d                	j	10001780 <log_printf+0x17a>
                    ulValue = va_arg(vaArgP, unsigned long);
100017d4:	00478493          	addi	s1,a5,4
                     HexFormat='x';
100017d8:	07800713          	li	a4,120
                    ulValue = va_arg(vaArgP, unsigned long);
100017dc:	439c                	lw	a5,0(a5)
                     HexFormat='x';
100017de:	bdc1                	j	100016ae <log_printf+0xa8>
                        ulIdx *= ulBase, ulCount--)
100017e0:	147d                	addi	s0,s0,-1
100017e2:	85aa                	mv	a1,a0
100017e4:	bdd1                	j	100016b8 <log_printf+0xb2>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
100017e6:	02b7d533          	divu	a0,a5,a1
100017ea:	4292                	lw	t0,4(sp)
100017ec:	02e57533          	remu	a0,a0,a4
100017f0:	00829d63          	bne	t0,s0,1000180a <log_printf+0x204>
100017f4:	9532                	add	a0,a0,a2
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
100017f6:	00054503          	lbu	a0,0(a0)
100017fa:	00d302b3          	add	t0,t1,a3
100017fe:	0685                	addi	a3,a3,1
10001800:	00a28023          	sb	a0,0(t0)
                    for(; ulIdx; ulIdx /= ulBase)
10001804:	02e5d5b3          	divu	a1,a1,a4
10001808:	b735                	j	10001734 <log_printf+0x12e>
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
1000180a:	951e                	add	a0,a0,t2
1000180c:	b7ed                	j	100017f6 <log_printf+0x1f0>
1000180e:	c43e                	sw	a5,8(sp)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format - 1, 1);
10001810:	4685                	li	a3,1
10001812:	01310593          	addi	a1,sp,19
10001816:	1068                	addi	a0,sp,44
10001818:	84aff0ef          	jal	10000862 <print_string_to_buf>
1000181c:	47a2                	lw	a5,8(sp)
                        pcBuf[ulPos++] = '-';
1000181e:	84be                	mv	s1,a5
10001820:	b74d                	j	100017c2 <log_printf+0x1bc>
        if(ulIdx>0)
10001822:	e2069ce3          	bnez	a3,1000165a <log_printf+0x54>
            format++;
10001826:	00140613          	addi	a2,s0,1
            cFill = ' ';
1000182a:	02000393          	li	t2,32
            ulCount = 0;
1000182e:	4401                	li	s0,0
           switch(*format++)
10001830:	07a00693          	li	a3,122
10001834:	06200593          	li	a1,98
10001838:	00160713          	addi	a4,a2,1
1000183c:	c03a                	sw	a4,0(sp)
1000183e:	00064703          	lbu	a4,0(a2)
10001842:	02e6e063          	bltu	a3,a4,10001862 <log_printf+0x25c>
10001846:	e2e5eee3          	bltu	a1,a4,10001682 <log_printf+0x7c>
1000184a:	03900513          	li	a0,57
1000184e:	e4e569e3          	bltu	a0,a4,100016a0 <log_printf+0x9a>
10001852:	02f00513          	li	a0,47
10001856:	eee562e3          	bltu	a0,a4,1000173a <log_printf+0x134>
1000185a:	02500693          	li	a3,37
1000185e:	fad708e3          	beq	a4,a3,1000180e <log_printf+0x208>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)"ERROR", 5);
10001862:	10005637          	lui	a2,0x10005
10001866:	c43e                	sw	a5,8(sp)
10001868:	4695                	li	a3,5
1000186a:	41060613          	addi	a2,a2,1040 # 10005410 <k_bq2+0x68>
1000186e:	b755                	j	10001812 <log_printf+0x20c>

10001870 <dispatch>:
        lamp_seq_start(SEQ_ACK, 0);
}

/* ═════════════════════════════════ 누름 판정 ═════════════════════════════════ */
static void dispatch(uint8_t press)
{
10001870:	fdc10113          	addi	sp,sp,-36
    pr.sent = 1;
10001874:	20001337          	lui	t1,0x20001
{
10001878:	ce22                	sw	s0,28(sp)
1000187a:	cc26                	sw	s1,24(sp)
1000187c:	d006                	sw	ra,32(sp)
    pr.sent = 1;
1000187e:	7e030493          	addi	s1,t1,2016 # 200017e0 <state>
10001882:	4785                	li	a5,1
10001884:	02f48aa3          	sb	a5,53(s1)
    if (press == PRESS_LONG) pr.long_sent = 1;
10001888:	4709                	li	a4,2
{
1000188a:	842a                	mv	s0,a0
    if (press == PRESS_LONG) pr.long_sent = 1;
1000188c:	00e51463          	bne	a0,a4,10001894 <dispatch+0x24>
10001890:	02f48c23          	sb	a5,56(s1)
    command_local(pr.code, pr.key, press);
10001894:	03c4d783          	lhu	a5,60(s1)
10001898:	0087d713          	srli	a4,a5,0x8
1000189c:	0ff7f793          	zext.b	a5,a5
100018a0:	07a2                	slli	a5,a5,0x8
100018a2:	8fd9                	or	a5,a5,a4
lamp_state_t lamp_state(void) { return state; }
100018a4:	4098                	lw	a4,0(s1)
100018a6:	c43e                	sw	a5,8(sp)
100018a8:	5cdc                	lw	a5,60(s1)
100018aa:	c23a                	sw	a4,4(sp)
    return s == LAMP_SEQ ? LAMP_STANDBY : s;
100018ac:	4692                	lw	a3,4(sp)
    command_local(pr.code, pr.key, press);
100018ae:	c03e                	sw	a5,0(sp)
    return s == LAMP_SEQ ? LAMP_STANDBY : s;
100018b0:	4711                	li	a4,4
    command_local(pr.code, pr.key, press);
100018b2:	03a4c783          	lbu	a5,58(s1)
    return s == LAMP_SEQ ? LAMP_STANDBY : s;
100018b6:	00e69463          	bne	a3,a4,100018be <dispatch+0x4e>
100018ba:	470d                	li	a4,3
100018bc:	c23a                	sw	a4,4(sp)
100018be:	4498                	lw	a4,8(s1)
    seq_apply(&tab[seq_step]);
}

/* ═════════════════════════════════ 상태 LED ═════════════════════════════════ */
void lamp_led_motion(void) { det_flag = 1; det_t = NOW(); }
void lamp_led_remote(void) { ir_flag = 1;  ir_t = NOW(); }
100018c0:	4685                	li	a3,1
    ext = grp_ext_match(key) && press == PRESS_SHORT;
100018c2:	853e                	mv	a0,a5
100018c4:	3ee4ae23          	sw	a4,1020(s1)
    echo_t = NOW();
100018c8:	40e4a023          	sw	a4,1024(s1)
100018cc:	ca3a                	sw	a4,20(sp)
100018ce:	3ed48da3          	sb	a3,1019(s1)
    echo_valid = 1;
100018d2:	04d48223          	sb	a3,68(s1)
    echo_key = key;
100018d6:	04f482a3          	sb	a5,69(s1)
    ext = grp_ext_match(key) && press == PRESS_SHORT;
100018da:	c63e                	sw	a5,12(sp)
    echo_press = press;
100018dc:	04848323          	sb	s0,70(s1)
    ext = grp_ext_match(key) && press == PRESS_SHORT;
100018e0:	85bfe0ef          	jal	1000013a <grp_ext_match>
        cfg.group = (uint8_t)(cfg.group + grp_ext_add(key));
100018e4:	47b2                	lw	a5,12(sp)
    ext = grp_ext_match(key) && press == PRESS_SHORT;
100018e6:	c82a                	sw	a0,16(sp)
        cfg.group = (uint8_t)(cfg.group + grp_ext_add(key));
100018e8:	853e                	mv	a0,a5
100018ea:	82bfe0ef          	jal	10000114 <grp_ext_add>
    ext = grp_ext_match(key) && press == PRESS_SHORT;
100018ee:	4642                	lw	a2,16(sp)
    grp_win = 0;                                        /* 다른 키가 오면 창은 닫힘 */
100018f0:	02048823          	sb	zero,48(s1)
    ext = grp_ext_match(key) && press == PRESS_SHORT;
100018f4:	47b2                	lw	a5,12(sp)
100018f6:	4752                	lw	a4,20(sp)
100018f8:	c639                	beqz	a2,10001946 <dispatch+0xd6>
100018fa:	4685                	li	a3,1
100018fc:	04d41563          	bne	s0,a3,10001946 <dispatch+0xd6>
        cfg.group = (uint8_t)(cfg.group + grp_ext_add(key));
10001900:	0224c783          	lbu	a5,34(s1)
10001904:	953e                	add	a0,a0,a5
10001906:	02a48123          	sb	a0,34(s1)
        settings_save();
1000190a:	fd6ff0ef          	jal	100010e0 <settings_save>
        lamp_seq_start(SEQ_BOOT, 0);                    /* 확장 완료 표시 */
1000190e:	4581                	li	a1,0
10001910:	8522                	mv	a0,s0

void group_sync_stop(void)
{
    sync_tx.active = 0;
10001912:	2c048623          	sb	zero,716(s1)
10001916:	c5eff0ef          	jal	10000d74 <lamp_seq_start>
#if (DIAG_LOG)
    /* 이 기기가 리모컨에서 직접 받은 키. press 1 = 짧게, 2 = 길게. win 1 = 그룹 5~16 선택 창 열림 */
    log_printf("[%d] KEY %x press:%d group:%d win:%d\n", NOW() / 1000U, pr.key, press, cfg.group, grp_win);
1000191a:	4488                	lw	a0,8(s1)
1000191c:	3e800593          	li	a1,1000
10001920:	86a2                	mv	a3,s0
10001922:	02b555b3          	divu	a1,a0,a1
#endif
}
10001926:	4472                	lw	s0,28(sp)
    log_printf("[%d] KEY %x press:%d group:%d win:%d\n", NOW() / 1000U, pr.key, press, cfg.group, grp_win);
10001928:	0304c783          	lbu	a5,48(s1)
1000192c:	0224c703          	lbu	a4,34(s1)
10001930:	03a4c603          	lbu	a2,58(s1)
}
10001934:	5082                	lw	ra,32(sp)
10001936:	44e2                	lw	s1,24(sp)
    log_printf("[%d] KEY %x press:%d group:%d win:%d\n", NOW() / 1000U, pr.key, press, cfg.group, grp_win);
10001938:	10005537          	lui	a0,0x10005
1000193c:	46050513          	addi	a0,a0,1120 # 10005460 <k_bq2+0xb8>
}
10001940:	02410113          	addi	sp,sp,36
    log_printf("[%d] KEY %x press:%d group:%d win:%d\n", NOW() / 1000U, pr.key, press, cfg.group, grp_win);
10001944:	b1c9                	j	10001606 <log_printf>
    if (grp_ext_add(key) == 4U && press == PRESS_LONG) {    /* 00 01 04 05 길게 : 그룹 1~4 + 창 열기 */
10001946:	4691                	li	a3,4
10001948:	00d51a63          	bne	a0,a3,1000195c <dispatch+0xec>
1000194c:	4689                	li	a3,2
1000194e:	00d41763          	bne	s0,a3,1000195c <dispatch+0xec>
        grp_win = 1;
10001952:	4685                	li	a3,1
10001954:	02d48823          	sb	a3,48(s1)
        grp_win_t = NOW();
10001958:	40e4a223          	sw	a4,1028(s1)
    if (key == 0x03U || key == 0x07U) {
1000195c:	0fb7f693          	andi	a3,a5,251
10001960:	460d                	li	a2,3
10001962:	06c69563          	bne	a3,a2,100019cc <dispatch+0x15c>
        if (press == PRESS_LONG) {                      /* 순차 점등 켬+학습 / 끔 (그룹 전체) */
10001966:	4709                	li	a4,2
10001968:	02e41863          	bne	s0,a4,10001998 <dispatch+0x128>
            if (cfg.group == GROUP_NONE) return;        /* 확인 표시만 */
1000196c:	0224c603          	lbu	a2,34(s1)
10001970:	0ff00713          	li	a4,255
10001974:	fae603e3          	beq	a2,a4,1000191a <dispatch+0xaa>
            pr.long_ack_done = 1;                       /* 부팅 표시가 길게 성공 표시를 대신함 */
10001978:	4505                	li	a0,1
1000197a:	02a48ca3          	sb	a0,57(s1)
            if (key == 0x03U) { chase_learn_begin(); group_send_custom(SUB_LEARN, 0, 1); }
1000197e:	00d79963          	bne	a5,a3,10001990 <dispatch+0x120>
10001982:	3455                	jal	10001426 <chase_learn_begin>
10001984:	4581                	li	a1,0
10001986:	4505                	li	a0,1
            else              { chase_disable();     group_send_custom(SUB_OFF, 0, 1); }
10001988:	364d                	jal	1000152a <group_send_custom.constprop.0>
            group_sync_start();
1000198a:	99dfe0ef          	jal	10000326 <group_sync_start>
            return;
1000198e:	b771                	j	1000191a <dispatch+0xaa>
            else              { chase_disable();     group_send_custom(SUB_OFF, 0, 1); }
10001990:	3cf1                	jal	1000146c <chase_disable>
10001992:	4581                	li	a1,0
10001994:	8522                	mv	a0,s0
10001996:	bfcd                	j	10001988 <dispatch+0x118>
        brightness_step(key == 0x03U);                  /* 짧게 : 밝기 ±5 % (그룹 전체) */
10001998:	17f5                	addi	a5,a5,-3
1000199a:	0017b513          	seqz	a0,a5
1000199e:	c03e                	sw	a5,0(sp)
100019a0:	fc4ff0ef          	jal	10001164 <brightness_step>
        group_send_custom((key == 0x03U) ? SUB_BR_UP : SUB_BR_DN, 0, 1);
100019a4:	4782                	lw	a5,0(sp)
100019a6:	4581                	li	a1,0
100019a8:	00f037b3          	snez	a5,a5
100019ac:	00478513          	addi	a0,a5,4
100019b0:	3ead                	jal	1000152a <group_send_custom.constprop.0>
            group_sync_start();
100019b2:	975fe0ef          	jal	10000326 <group_sync_start>
    if (pr.press_ack && lamp_seq_running()) return;
100019b6:	0374c783          	lbu	a5,55(s1)
100019ba:	c399                	beqz	a5,100019c0 <dispatch+0x150>
100019bc:	54dc                	lw	a5,44(s1)
100019be:	ffb1                	bnez	a5,1000191a <dispatch+0xaa>
    lamp_seq_abort();
100019c0:	f3cfe0ef          	jal	100000fc <lamp_seq_abort>
    lamp_restore(prev);
100019c4:	4512                	lw	a0,4(sp)
100019c6:	e43fe0ef          	jal	10000808 <lamp_restore>
100019ca:	bf81                	j	1000191a <dispatch+0xaa>
        if (key_apply(key, press)) {
100019cc:	853e                	mv	a0,a5
100019ce:	85a2                	mv	a1,s0
100019d0:	c83a                	sw	a4,16(sp)
100019d2:	c63e                	sw	a5,12(sp)
100019d4:	80fff0ef          	jal	100011e2 <key_apply>
100019d8:	47b2                	lw	a5,12(sp)
100019da:	4742                	lw	a4,16(sp)
100019dc:	c141                	beqz	a0,10001a5c <dispatch+0x1ec>
    if (cfg.group == GROUP_NONE) {
100019de:	0224c783          	lbu	a5,34(s1)
        log_printf("[%d] RF: no group, key not sent\n", NOW() / 1000U);
100019e2:	3e800693          	li	a3,1000
100019e6:	02d755b3          	divu	a1,a4,a3
    if (cfg.group == GROUP_NONE) {
100019ea:	0ff00713          	li	a4,255
100019ee:	00e79863          	bne	a5,a4,100019fe <dispatch+0x18e>
        log_printf("[%d] RF: no group, key not sent\n", NOW() / 1000U);
100019f2:	10005537          	lui	a0,0x10005
100019f6:	41850513          	addi	a0,a0,1048 # 10005418 <k_bq2+0x70>
100019fa:	3131                	jal	10001606 <log_printf>
        return;
100019fc:	bf5d                	j	100019b2 <dispatch+0x142>
    frame_fill(tx_ir, cfg.group, new_id(PKT_IR), PKT_IR, code, press);
100019fe:	4505                	li	a0,1
10001a00:	c83e                	sw	a5,16(sp)
10001a02:	c62e                	sw	a1,12(sp)
10001a04:	871fe0ef          	jal	10000274 <new_id>
    p[15] = group;
10001a08:	47c2                	lw	a5,16(sp)
    log_printf("[%d] RF TX key:%x group:%d id:%d\n", NOW() / 1000U, code, cfg.group, tx_ir[16]);
10001a0a:	45b2                	lw	a1,12(sp)
10001a0c:	0224c683          	lbu	a3,34(s1)
    p[15] = group;
10001a10:	3ef481a3          	sb	a5,995(s1)
    p[17] = type;
10001a14:	4785                	li	a5,1
10001a16:	3ef482a3          	sb	a5,997(s1)
    p[18] = (uint8_t)(data >> 24);
10001a1a:	4782                	lw	a5,0(sp)
    log_printf("[%d] RF TX key:%x group:%d id:%d\n", NOW() / 1000U, code, cfg.group, tx_ir[16]);
10001a1c:	4602                	lw	a2,0(sp)
    frame_fill(tx_ir, cfg.group, new_id(PKT_IR), PKT_IR, code, press);
10001a1e:	872a                	mv	a4,a0
    p[18] = (uint8_t)(data >> 24);
10001a20:	83e1                	srli	a5,a5,0x18
10001a22:	3ef48323          	sb	a5,998(s1)
    p[19] = (uint8_t)(data >> 16);
10001a26:	4782                	lw	a5,0(sp)
    p[16] = id;
10001a28:	3ea48223          	sb	a0,996(s1)
    log_printf("[%d] RF TX key:%x group:%d id:%d\n", NOW() / 1000U, code, cfg.group, tx_ir[16]);
10001a2c:	10005537          	lui	a0,0x10005
    p[19] = (uint8_t)(data >> 16);
10001a30:	83c1                	srli	a5,a5,0x10
10001a32:	3ef483a3          	sb	a5,999(s1)
    p[20] = (uint8_t)(data >> 8);
10001a36:	47a2                	lw	a5,8(sp)
    log_printf("[%d] RF TX key:%x group:%d id:%d\n", NOW() / 1000U, code, cfg.group, tx_ir[16]);
10001a38:	43c50513          	addi	a0,a0,1084 # 1000543c <k_bq2+0x94>
    p[22] = press;
10001a3c:	3e848523          	sb	s0,1002(s1)
    p[20] = (uint8_t)(data >> 8);
10001a40:	3ef49423          	sh	a5,1000(s1)
    log_printf("[%d] RF TX key:%x group:%d id:%d\n", NOW() / 1000U, code, cfg.group, tx_ir[16]);
10001a44:	36c9                	jal	10001606 <log_printf>
    frame_send(tx_ir);
10001a46:	3d448513          	addi	a0,s1,980
10001a4a:	3c91                	jal	1000149e <frame_send>
    resend_start(&rs_ir, 20);
10001a4c:	20000537          	lui	a0,0x20000
10001a50:	45d1                	li	a1,20
10001a52:	11450513          	addi	a0,a0,276 # 20000114 <rs_ir>
10001a56:	859fe0ef          	jal	100002ae <resend_start>
10001a5a:	bfa1                	j	100019b2 <dispatch+0x142>
        } else if (key <= 0x05U || key == 0x1EU) {
10001a5c:	4715                	li	a4,5
10001a5e:	00f77563          	bgeu	a4,a5,10001a68 <dispatch+0x1f8>
10001a62:	4779                	li	a4,30
10001a64:	f4e799e3          	bne	a5,a4,100019b6 <dispatch+0x146>
    sync_tx.active = 0;
10001a68:	2c048623          	sb	zero,716(s1)
}
10001a6c:	b7a9                	j	100019b6 <dispatch+0x146>

10001a6e <motion>:
{
10001a6e:	fdc10113          	addi	sp,sp,-36
10001a72:	ce22                	sw	s0,28(sp)
void lamp_led_motion(void) { det_flag = 1; det_t = NOW(); }
10001a74:	20001437          	lui	s0,0x20001
10001a78:	7e040413          	addi	s0,s0,2016 # 200017e0 <state>
10001a7c:	4408                	lw	a0,8(s0)
10001a7e:	d006                	sw	ra,32(sp)
10001a80:	cc26                	sw	s1,24(sp)
10001a82:	4785                	li	a5,1
10001a84:	40f40423          	sb	a5,1032(s0)
10001a88:	40040793          	addi	a5,s0,1024
    log_printf("[%d] DET e:%d thr:%d sens:%d tx:%d send:%d\n", NOW() / 1000U, diag_energy, diag_thr,
10001a8c:	4b90                	lw	a2,16(a5)
10001a8e:	4bd4                	lw	a3,20(a5)
10001a90:	c7c8                	sw	a0,12(a5)
uint32_t group_diag_ms_since_tx(void) { return diag_tx_n ? (uint32_t)(NOW() - diag_tx_t) / 1000U : 999999U; }
10001a92:	3d042783          	lw	a5,976(s0)
10001a96:	3e800313          	li	t1,1000
10001a9a:	026555b3          	divu	a1,a0,t1
10001a9e:	4858                	lw	a4,20(s0)
10001aa0:	c3f9                	beqz	a5,10001b66 <motion+0xf8>
10001aa2:	3cc42783          	lw	a5,972(s0)
10001aa6:	40f507b3          	sub	a5,a0,a5
10001aaa:	0267d7b3          	divu	a5,a5,t1
10001aae:	ca3e                	sw	a5,20(sp)
10001ab0:	c83a                	sw	a4,16(sp)
10001ab2:	c636                	sw	a3,12(sp)
10001ab4:	c432                	sw	a2,8(sp)
10001ab6:	c22e                	sw	a1,4(sp)
               cfg.sens, group_diag_ms_since_tx(), lamp_motion_allowed());
10001ab8:	e0cfe0ef          	jal	100000c4 <lamp_motion_allowed>
    log_printf("[%d] DET e:%d thr:%d sens:%d tx:%d send:%d\n", NOW() / 1000U, diag_energy, diag_thr,
10001abc:	47d2                	lw	a5,20(sp)
10001abe:	4742                	lw	a4,16(sp)
10001ac0:	46b2                	lw	a3,12(sp)
10001ac2:	4622                	lw	a2,8(sp)
10001ac4:	4592                	lw	a1,4(sp)
10001ac6:	c02a                	sw	a0,0(sp)
10001ac8:	10005537          	lui	a0,0x10005
10001acc:	48850513          	addi	a0,a0,1160 # 10005488 <k_bq2+0xe0>
10001ad0:	3e1d                	jal	10001606 <log_printf>
    if (!lamp_motion_allowed()) return;
10001ad2:	df2fe0ef          	jal	100000c4 <lamp_motion_allowed>
10001ad6:	cd49                	beqz	a0,10001b70 <motion+0x102>
static uint8_t active(void) { return (cfg.flags & FL_CHASE) && my_pos() != 0; }
10001ad8:	01144783          	lbu	a5,17(s0)
}

uint32_t chase_motion_payload(void)
{
    uint32_t pos, chk;
    if (!active()) return 0;
10001adc:	4481                	li	s1,0
static uint8_t active(void) { return (cfg.flags & FL_CHASE) && my_pos() != 0; }
10001ade:	0207f713          	andi	a4,a5,32
10001ae2:	cf01                	beqz	a4,10001afa <motion+0x8c>
static uint8_t my_pos(void) { return cfg.flags & FL_POS; }
10001ae4:	8bfd                	andi	a5,a5,31
static uint8_t active(void) { return (cfg.flags & FL_CHASE) && my_pos() != 0; }
10001ae6:	cb91                	beqz	a5,10001afa <motion+0x8c>
    pos = my_pos();
    chk = pos ^ 0x3CU;
10001ae8:	03c7c713          	xori	a4,a5,60
    return ((uint32_t)WAVE_MARK << 24) | (pos << 16) | (chk << 8) | chk;
10001aec:	07c2                	slli	a5,a5,0x10
10001aee:	8fd9                	or	a5,a5,a4
10001af0:	0722                	slli	a4,a4,0x8
10001af2:	8fd9                	or	a5,a5,a4
10001af4:	c50004b7          	lui	s1,0xc5000
10001af8:	8cdd                	or	s1,s1,a5
    frame_fill(tx_motion, cfg.group, new_id(PKT_MOTION), PKT_MOTION, payload, 0);
10001afa:	02244783          	lbu	a5,34(s0)
10001afe:	4509                	li	a0,2
10001b00:	c23e                	sw	a5,4(sp)
10001b02:	f72fe0ef          	jal	10000274 <new_id>
    p[15] = group;
10001b06:	4792                	lw	a5,4(sp)
    p[16] = id;
10001b08:	42a40423          	sb	a0,1064(s0)
    p[22] = press;
10001b0c:	42040723          	sb	zero,1070(s0)
    p[15] = group;
10001b10:	42f403a3          	sb	a5,1063(s0)
    p[17] = type;
10001b14:	4789                	li	a5,2
10001b16:	42f404a3          	sb	a5,1065(s0)
    p[18] = (uint8_t)(data >> 24);
10001b1a:	0184d793          	srli	a5,s1,0x18
10001b1e:	42f40523          	sb	a5,1066(s0)
    p[19] = (uint8_t)(data >> 16);
10001b22:	0104d793          	srli	a5,s1,0x10
10001b26:	42f405a3          	sb	a5,1067(s0)
    p[20] = (uint8_t)(data >> 8);
10001b2a:	01049793          	slli	a5,s1,0x10
10001b2e:	83c1                	srli	a5,a5,0x10
10001b30:	04a2                	slli	s1,s1,0x8
10001b32:	83a1                	srli	a5,a5,0x8
10001b34:	8fc5                	or	a5,a5,s1
10001b36:	42f41623          	sh	a5,1068(s0)
    frame_send(tx_motion);
10001b3a:	41840513          	addi	a0,s0,1048
    resend_start(&rs_motion, 40);
10001b3e:	20000437          	lui	s0,0x20000
    frame_send(tx_motion);
10001b42:	3ab1                	jal	1000149e <frame_send>
    resend_start(&rs_motion, 40);
10001b44:	0c040413          	addi	s0,s0,192 # 200000c0 <floor_hold>
10001b48:	05c40513          	addi	a0,s0,92
10001b4c:	02800593          	li	a1,40
10001b50:	f5efe0ef          	jal	100002ae <resend_start>
10001b54:	47a1                	li	a5,8
10001b56:	c01c                	sw	a5,0(s0)
}
10001b58:	4472                	lw	s0,28(sp)
10001b5a:	5082                	lw	ra,32(sp)
10001b5c:	44e2                	lw	s1,24(sp)
10001b5e:	02410113          	addi	sp,sp,36
    go_on();
10001b62:	c1ffe06f          	j	10000780 <go_on>
uint32_t group_diag_ms_since_tx(void) { return diag_tx_n ? (uint32_t)(NOW() - diag_tx_t) / 1000U : 999999U; }
10001b66:	000f47b7          	lui	a5,0xf4
10001b6a:	23f78793          	addi	a5,a5,575 # f423f <__ROM_SIZE+0xb423f>
10001b6e:	b781                	j	10001aae <motion+0x40>
10001b70:	5082                	lw	ra,32(sp)
10001b72:	4472                	lw	s0,28(sp)
10001b74:	44e2                	lw	s1,24(sp)
10001b76:	02410113          	addi	sp,sp,36
10001b7a:	8082                	ret

10001b7c <dev_sim_i2c_read_reg>:
    return true;
}

/* 레지스터 읽기 */
bool dev_sim_i2c_read_reg(uint8_t reg_addr, uint8_t *data)
{
10001b7c:	1131                	addi	sp,sp,-20
10001b7e:	c622                	sw	s0,12(sp)
10001b80:	c806                	sw	ra,16(sp)
10001b82:	c426                	sw	s1,8(sp)
10001b84:	842a                	mv	s0,a0
10001b86:	c22e                	sw	a1,4(sp)
    uint8_t addr_w = (IIC_DEVICE_ADDR << 1) | 0x00;
    uint8_t addr_r = (IIC_DEVICE_ADDR << 1) | 0x01;

    // Step1: 레지스터 주소 쓰기 (쓰기 방향)
    sim_i2c_start();
10001b88:	a48ff0ef          	jal	10000dd0 <sim_i2c_start>
    if (!sim_i2c_write_byte(addr_w)) {
10001b8c:	05000513          	li	a0,80
10001b90:	aaaff0ef          	jal	10000e3a <sim_i2c_write_byte>
10001b94:	ed19                	bnez	a0,10001bb2 <dev_sim_i2c_read_reg+0x36>
        sim_i2c_stop();
10001b96:	a76ff0ef          	jal	10000e0c <sim_i2c_stop>
		log_printf("r_write_addr_w_fail\n");
10001b9a:	10005537          	lui	a0,0x10005
10001b9e:	4b450513          	addi	a0,a0,1204 # 100054b4 <k_bq2+0x10c>
        return false;
    }
    if (!sim_i2c_write_byte(reg_addr)) {
        sim_i2c_stop();
		log_printf("r_write_reg_addr_fail\n");
10001ba2:	3495                	jal	10001606 <log_printf>
        return false;
10001ba4:	c002                	sw	zero,0(sp)
    // Step3: 데이터 읽기
	*data = sim_i2c_read_byte(0);  // 마지막 바이트는 NACK 송신

    sim_i2c_stop();
    return true;
}
10001ba6:	40c2                	lw	ra,16(sp)
10001ba8:	4432                	lw	s0,12(sp)
10001baa:	4502                	lw	a0,0(sp)
10001bac:	44a2                	lw	s1,8(sp)
10001bae:	0151                	addi	sp,sp,20
10001bb0:	8082                	ret
    if (!sim_i2c_write_byte(reg_addr)) {
10001bb2:	8522                	mv	a0,s0
10001bb4:	a86ff0ef          	jal	10000e3a <sim_i2c_write_byte>
10001bb8:	e901                	bnez	a0,10001bc8 <dev_sim_i2c_read_reg+0x4c>
        sim_i2c_stop();
10001bba:	a52ff0ef          	jal	10000e0c <sim_i2c_stop>
		log_printf("r_write_reg_addr_fail\n");
10001bbe:	10005537          	lui	a0,0x10005
10001bc2:	4cc50513          	addi	a0,a0,1228 # 100054cc <k_bq2+0x124>
10001bc6:	bff1                	j	10001ba2 <dev_sim_i2c_read_reg+0x26>
    sim_i2c_start();
10001bc8:	a08ff0ef          	jal	10000dd0 <sim_i2c_start>
    if (!sim_i2c_write_byte(addr_r)) {
10001bcc:	05100513          	li	a0,81
10001bd0:	a6aff0ef          	jal	10000e3a <sim_i2c_write_byte>
10001bd4:	c02a                	sw	a0,0(sp)
10001bd6:	e901                	bnez	a0,10001be6 <dev_sim_i2c_read_reg+0x6a>
        sim_i2c_stop();
10001bd8:	a34ff0ef          	jal	10000e0c <sim_i2c_stop>
		log_printf("r_write_addr_r_fail\n");
10001bdc:	10005537          	lui	a0,0x10005
10001be0:	4e450513          	addi	a0,a0,1252 # 100054e4 <k_bq2+0x13c>
10001be4:	bf7d                	j	10001ba2 <dev_sim_i2c_read_reg+0x26>
    sda_release_high();           // SDA 를 놓고 수신 준비
10001be6:	8e0ff0ef          	jal	10000cc6 <sda_release_high>
    delay_us(1);
10001bea:	4505                	li	a0,1
10001bec:	0ffff097          	auipc	ra,0xffff
10001bf0:	fb0080e7          	jalr	-80(ra) # 20000b9c <delay_us>
    for (bit = 0; bit < 8; bit++) {
10001bf4:	4401                	li	s0,0
    uint8_t byte = 0;
10001bf6:	4481                	li	s1,0
        scl_release_high();
10001bf8:	8c4ff0ef          	jal	10000cbc <scl_release_high>
        delay_us(2);
10001bfc:	4509                	li	a0,2
10001bfe:	0ffff097          	auipc	ra,0xffff
10001c02:	f9e080e7          	jalr	-98(ra) # 20000b9c <delay_us>
	uint32_t read_gpio_val = GPIO_INOUT->GPIO_I;
10001c06:	40010737          	lui	a4,0x40010
10001c0a:	5314                	lw	a3,32(a4)
    return gpio_read_bits(s_sda_mask);
10001c0c:	20002737          	lui	a4,0x20002
	if(gpio_bits&read_gpio_val)
10001c10:	b3472703          	lw	a4,-1228(a4) # 20001b34 <s_sda_mask>
10001c14:	8ef9                	and	a3,a3,a4
10001c16:	00149713          	slli	a4,s1,0x1
            byte <<= 1;
10001c1a:	0ff77493          	zext.b	s1,a4
10001c1e:	c689                	beqz	a3,10001c28 <dev_sim_i2c_read_reg+0xac>
            byte = (byte << 1) | 0x01;
10001c20:	00176713          	ori	a4,a4,1
10001c24:	0ff77493          	zext.b	s1,a4
        scl_output_low();
10001c28:	965fe0ef          	jal	1000058c <scl_output_low>
        delay_us(1);
10001c2c:	4505                	li	a0,1
10001c2e:	0ffff097          	auipc	ra,0xffff
10001c32:	f6e080e7          	jalr	-146(ra) # 20000b9c <delay_us>
    for (bit = 0; bit < 8; bit++) {
10001c36:	00140793          	addi	a5,s0,1
10001c3a:	0ff7f413          	zext.b	s0,a5
10001c3e:	4721                	li	a4,8
10001c40:	fae41ce3          	bne	s0,a4,10001bf8 <dev_sim_i2c_read_reg+0x7c>
        sda_release_high();       // NACK: SDA 놓음 (풀업으로 High)
10001c44:	882ff0ef          	jal	10000cc6 <sda_release_high>
    delay_us(1);
10001c48:	4505                	li	a0,1
10001c4a:	0ffff097          	auipc	ra,0xffff
10001c4e:	f52080e7          	jalr	-174(ra) # 20000b9c <delay_us>
    scl_release_high();
10001c52:	86aff0ef          	jal	10000cbc <scl_release_high>
    delay_us(2);
10001c56:	4509                	li	a0,2
10001c58:	0ffff097          	auipc	ra,0xffff
10001c5c:	f44080e7          	jalr	-188(ra) # 20000b9c <delay_us>
    scl_output_low();
10001c60:	92dfe0ef          	jal	1000058c <scl_output_low>
    delay_us(1);
10001c64:	4505                	li	a0,1
10001c66:	0ffff097          	auipc	ra,0xffff
10001c6a:	f36080e7          	jalr	-202(ra) # 20000b9c <delay_us>
    sda_release_high();           // SDA 놓음
10001c6e:	858ff0ef          	jal	10000cc6 <sda_release_high>
	*data = sim_i2c_read_byte(0);  // 마지막 바이트는 NACK 송신
10001c72:	4792                	lw	a5,4(sp)
10001c74:	00978023          	sb	s1,0(a5)
    sim_i2c_stop();
10001c78:	994ff0ef          	jal	10000e0c <sim_i2c_stop>
    return true;
10001c7c:	b72d                	j	10001ba6 <dev_sim_i2c_read_reg+0x2a>

10001c7e <dev_sim_i2c_write_reg.isra.0>:
bool dev_sim_i2c_write_reg(uint8_t reg_addr, uint8_t data)
10001c7e:	1151                	addi	sp,sp,-12
10001c80:	c222                	sw	s0,4(sp)
10001c82:	c026                	sw	s1,0(sp)
10001c84:	c406                	sw	ra,8(sp)
10001c86:	84aa                	mv	s1,a0
10001c88:	842e                	mv	s0,a1
    sim_i2c_start();
10001c8a:	946ff0ef          	jal	10000dd0 <sim_i2c_start>
    if (!sim_i2c_write_byte(addr_w)) {
10001c8e:	05000513          	li	a0,80
10001c92:	9a8ff0ef          	jal	10000e3a <sim_i2c_write_byte>
10001c96:	ed01                	bnez	a0,10001cae <dev_sim_i2c_write_reg.isra.0+0x30>
        sim_i2c_stop();
10001c98:	974ff0ef          	jal	10000e0c <sim_i2c_stop>
		log_printf("write_addr_w_fail\n");
10001c9c:	10005537          	lui	a0,0x10005
10001ca0:	4fc50513          	addi	a0,a0,1276 # 100054fc <k_bq2+0x154>
}
10001ca4:	4412                	lw	s0,4(sp)
10001ca6:	40a2                	lw	ra,8(sp)
10001ca8:	4482                	lw	s1,0(sp)
10001caa:	0131                	addi	sp,sp,12
		log_printf("write_reg_addr_fail\n");
10001cac:	baa9                	j	10001606 <log_printf>
    if (!sim_i2c_write_byte(reg_addr)) {
10001cae:	8526                	mv	a0,s1
10001cb0:	98aff0ef          	jal	10000e3a <sim_i2c_write_byte>
10001cb4:	e901                	bnez	a0,10001cc4 <dev_sim_i2c_write_reg.isra.0+0x46>
        sim_i2c_stop();
10001cb6:	956ff0ef          	jal	10000e0c <sim_i2c_stop>
		log_printf("write_reg_addr_fail\n");
10001cba:	10005537          	lui	a0,0x10005
10001cbe:	51050513          	addi	a0,a0,1296 # 10005510 <k_bq2+0x168>
10001cc2:	b7cd                	j	10001ca4 <dev_sim_i2c_write_reg.isra.0+0x26>
	if (!sim_i2c_write_byte(data)) {
10001cc4:	8522                	mv	a0,s0
10001cc6:	974ff0ef          	jal	10000e3a <sim_i2c_write_byte>
10001cca:	e901                	bnez	a0,10001cda <dev_sim_i2c_write_reg.isra.0+0x5c>
		sim_i2c_stop();
10001ccc:	940ff0ef          	jal	10000e0c <sim_i2c_stop>
		log_printf("write_data_fail\n");
10001cd0:	10005537          	lui	a0,0x10005
10001cd4:	52850513          	addi	a0,a0,1320 # 10005528 <k_bq2+0x180>
10001cd8:	b7f1                	j	10001ca4 <dev_sim_i2c_write_reg.isra.0+0x26>
}
10001cda:	4412                	lw	s0,4(sp)
10001cdc:	40a2                	lw	ra,8(sp)
10001cde:	4482                	lw	s1,0(sp)
10001ce0:	0131                	addi	sp,sp,12
    sim_i2c_stop();
10001ce2:	92aff06f          	j	10000e0c <sim_i2c_stop>

10001ce6 <wr_verify>:
{
10001ce6:	1131                	addi	sp,sp,-20
10001ce8:	c622                	sw	s0,12(sp)
10001cea:	c426                	sw	s1,8(sp)
10001cec:	c806                	sw	ra,16(sp)
10001cee:	c02a                	sw	a0,0(sp)
10001cf0:	84ae                	mv	s1,a1
    for (uint32_t n = 0; n < 5; n++) {
10001cf2:	4401                	li	s0,0
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10001cf4:	4502                	lw	a0,0(sp)
10001cf6:	85a6                	mv	a1,s1
        uint8_t rd = 0;
10001cf8:	000103a3          	sb	zero,7(sp)
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10001cfc:	3749                	jal	10001c7e <dev_sim_i2c_write_reg.isra.0>
        if (dev_sim_i2c_read_reg(reg, &rd) && rd == val) return 1;
10001cfe:	4502                	lw	a0,0(sp)
10001d00:	00710593          	addi	a1,sp,7
10001d04:	3da5                	jal	10001b7c <dev_sim_i2c_read_reg>
10001d06:	c919                	beqz	a0,10001d1c <wr_verify+0x36>
10001d08:	00714703          	lbu	a4,7(sp)
10001d0c:	00971863          	bne	a4,s1,10001d1c <wr_verify+0x36>
10001d10:	4505                	li	a0,1
}
10001d12:	40c2                	lw	ra,16(sp)
10001d14:	4432                	lw	s0,12(sp)
10001d16:	44a2                	lw	s1,8(sp)
10001d18:	0151                	addi	sp,sp,20
10001d1a:	8082                	ret
    for (uint32_t n = 0; n < 5; n++) {
10001d1c:	0405                	addi	s0,s0,1
10001d1e:	4715                	li	a4,5
10001d20:	fce41ae3          	bne	s0,a4,10001cf4 <wr_verify+0xe>
    return 0;
10001d24:	4501                	li	a0,0
10001d26:	b7f5                	j	10001d12 <wr_verify+0x2c>

10001d28 <at10_set_threshold>:
#else
uint32_t at10_threshold_reg(uint32_t sens) { (void)sens; return 0; }
#endif

uint32_t at10_set_threshold(uint32_t sens)
{
10001d28:	1151                	addi	sp,sp,-12
10001d2a:	c406                	sw	ra,8(sp)
10001d2c:	c222                	sw	s0,4(sp)
10001d2e:	c026                	sw	s1,0(sp)
    uint32_t fail = 0;
#if (DETECT_SOURCE != SRC_FILT)
    uint32_t thr = at10_threshold_reg(sens);
10001d30:	ed4fe0ef          	jal	10000404 <at10_threshold_reg>
10001d34:	84aa                	mv	s1,a0
    if (!wr_verify(0x6E, 0xA0 | 0x40))      fail |= 0x01;   /* 원본 0xA0 + bit6 (임계 레지스터 사용) */
10001d36:	0e000593          	li	a1,224
10001d3a:	06e00513          	li	a0,110
10001d3e:	3765                	jal	10001ce6 <wr_verify>
10001d40:	842a                	mv	s0,a0
    if (!wr_verify(0x0F, (uint8_t)thr))     fail |= 0x02;
10001d42:	0ff4f593          	zext.b	a1,s1
10001d46:	453d                	li	a0,15
10001d48:	3f79                	jal	10001ce6 <wr_verify>
10001d4a:	c505                	beqz	a0,10001d72 <at10_set_threshold+0x4a>
10001d4c:	00144413          	xori	s0,s0,1
    if (!wr_verify(0x10, (uint8_t)(thr >> 8))) fail |= 0x04;
10001d50:	0084d593          	srli	a1,s1,0x8
10001d54:	0ff5f593          	zext.b	a1,a1
10001d58:	4541                	li	a0,16
10001d5a:	0ff47413          	zext.b	s0,s0
10001d5e:	3761                	jal	10001ce6 <wr_verify>
10001d60:	e119                	bnez	a0,10001d66 <at10_set_threshold+0x3e>
10001d62:	00446413          	ori	s0,s0,4
#else
    (void)sens;
#endif
    return fail;
}
10001d66:	40a2                	lw	ra,8(sp)
10001d68:	8522                	mv	a0,s0
10001d6a:	4412                	lw	s0,4(sp)
10001d6c:	4482                	lw	s1,0(sp)
10001d6e:	0131                	addi	sp,sp,12
10001d70:	8082                	ret
    if (!wr_verify(0x0F, (uint8_t)thr))     fail |= 0x02;
10001d72:	00344413          	xori	s0,s0,3
10001d76:	bfe9                	j	10001d50 <at10_set_threshold+0x28>

10001d78 <at10_soft_reset>:
{
10001d78:	1171                	addi	sp,sp,-4
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10001d7a:	4581                	li	a1,0
10001d7c:	4501                	li	a0,0
{
10001d7e:	c006                	sw	ra,0(sp)
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10001d80:	3dfd                	jal	10001c7e <dev_sim_i2c_write_reg.isra.0>
}
10001d82:	4082                	lw	ra,0(sp)
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10001d84:	4585                	li	a1,1
10001d86:	4501                	li	a0,0
}
10001d88:	0111                	addi	sp,sp,4
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10001d8a:	bdd5                	j	10001c7e <dev_sim_i2c_write_reg.isra.0>

10001d8c <TIMER1_Handler>:
    }
}

/* 레이더 샘플 + 조도 */
ATTRIBUTE_ISR void TIMER1_Handler(void)
{
10001d8c:	fcc10113          	addi	sp,sp,-52
10001d90:	d022                	sw	s0,32(sp)
10001d92:	d806                	sw	ra,48(sp)
10001d94:	d616                	sw	t0,44(sp)
10001d96:	d41a                	sw	t1,40(sp)
10001d98:	d21e                	sw	t2,36(sp)
10001d9a:	ce26                	sw	s1,28(sp)
10001d9c:	cc2a                	sw	a0,24(sp)
10001d9e:	ca2e                	sw	a1,20(sp)
10001da0:	c832                	sw	a2,16(sp)
10001da2:	c636                	sw	a3,12(sp)
10001da4:	c43a                	sw	a4,8(sp)
10001da6:	c23e                	sw	a5,4(sp)
10001da8:	20001437          	lui	s0,0x20001
    if (!is_gpadc_ilde()) return 0;
10001dac:	096030ef          	jal	10004e42 <is_gpadc_ilde>
10001db0:	7e040413          	addi	s0,s0,2016 # 200017e0 <state>
10001db4:	c131                	beqz	a0,10001df8 <TIMER1_Handler+0x6c>
    *mv = gpadc_get_sample(RADAR_ADC_CHANNEL);
10001db6:	4505                	li	a0,1
10001db8:	b1ffe0ef          	jal	100008d6 <gpadc_get_sample>
10001dbc:	84aa                	mv	s1,a0
    set_gpadc_idle();
10001dbe:	094030ef          	jal	10004e52 <set_gpadc_idle>
    if (!adc_read(&mv) || mv == 0 || mv > RADAR_ADC_MAX_MV) return;
10001dc2:	fff48793          	addi	a5,s1,-1 # c4ffffff <__StackTop+0xa4ffbfff>
10001dc6:	07c2                	slli	a5,a5,0x10
10001dc8:	83c1                	srli	a5,a5,0x10
10001dca:	51300713          	li	a4,1299
10001dce:	02f76563          	bltu	a4,a5,10001df8 <TIMER1_Handler+0x6c>
    nx = (uint8_t)((fifo_wr + 1U) % FIFO_NUM);
10001dd2:	4f544783          	lbu	a5,1269(s0)
    if (nx == fifo_rd) return;                  /* 꽉 차면 버림 */
10001dd6:	4f444703          	lbu	a4,1268(s0)
    nx = (uint8_t)((fifo_wr + 1U) % FIFO_NUM);
10001dda:	0785                	addi	a5,a5,1
10001ddc:	8bbd                	andi	a5,a5,15
    if (nx == fifo_rd) return;                  /* 꽉 차면 버림 */
10001dde:	00e78d63          	beq	a5,a4,10001df8 <TIMER1_Handler+0x6c>
    fifo[fifo_wr] = (uint16_t)(mv << 3);
10001de2:	4f544703          	lbu	a4,1269(s0)
10001de6:	048e                	slli	s1,s1,0x3
10001de8:	04c2                	slli	s1,s1,0x10
10001dea:	0706                	slli	a4,a4,0x1
10001dec:	80c1                	srli	s1,s1,0x10
10001dee:	9722                	add	a4,a4,s0
10001df0:	4e971c23          	sh	s1,1272(a4)
    fifo_wr = nx;
10001df4:	4ef40aa3          	sb	a5,1269(s0)
    static uint8_t ls_div;

    dev_radar_sample_isr();
    if (++ls_div >= LS_EVERY) {
10001df8:	5dc44783          	lbu	a5,1500(s0)
10001dfc:	07c00713          	li	a4,124
10001e00:	0785                	addi	a5,a5,1
10001e02:	0ff7f793          	zext.b	a5,a5
10001e06:	02f76863          	bltu	a4,a5,10001e36 <TIMER1_Handler+0xaa>
10001e0a:	5cf40e23          	sb	a5,1500(s0)
        ls_div = 0;
        dev_ls_sample_isr(cfg.lux_mv);
    }
    timerx_int_clear(TIMER1);
}
10001e0e:	5402                	lw	s0,32(sp)
	*(volatile uint8_t*)(TIMER_BASE + 0x0C + (TIMERx * 0x14));
10001e10:	410087b7          	lui	a5,0x41008
10001e14:	0207c783          	lbu	a5,32(a5) # 41008020 <__StackTop+0x21004020>
10001e18:	50c2                	lw	ra,48(sp)
10001e1a:	52b2                	lw	t0,44(sp)
10001e1c:	5322                	lw	t1,40(sp)
10001e1e:	5392                	lw	t2,36(sp)
10001e20:	44f2                	lw	s1,28(sp)
10001e22:	4562                	lw	a0,24(sp)
10001e24:	45d2                	lw	a1,20(sp)
10001e26:	4642                	lw	a2,16(sp)
10001e28:	46b2                	lw	a3,12(sp)
10001e2a:	4722                	lw	a4,8(sp)
10001e2c:	4792                	lw	a5,4(sp)
10001e2e:	03410113          	addi	sp,sp,52
10001e32:	30200073          	mret
        dev_ls_sample_isr(cfg.lux_mv);
10001e36:	02045483          	lhu	s1,32(s0)
        ls_div = 0;
10001e3a:	5c040e23          	sb	zero,1500(s0)
    if (is_gpadc_ilde()) {
10001e3e:	004030ef          	jal	10004e42 <is_gpadc_ilde>
10001e42:	c929                	beqz	a0,10001e94 <TIMER1_Handler+0x108>
        uint32_t raw = gpadc_get_sample(LS_ADC_CHANNEL);
10001e44:	4511                	li	a0,4
10001e46:	a91fe0ef          	jal	100008d6 <gpadc_get_sample>
10001e4a:	c02a                	sw	a0,0(sp)
        set_gpadc_idle();
10001e4c:	006030ef          	jal	10004e52 <set_gpadc_idle>
        uint32_t diff = raw > avg ? raw - avg : avg - raw;
10001e50:	5c842783          	lw	a5,1480(s0)
10001e54:	4502                	lw	a0,0(sp)
10001e56:	40a786b3          	sub	a3,a5,a0
10001e5a:	00a7f463          	bgeu	a5,a0,10001e62 <TIMER1_Handler+0xd6>
10001e5e:	40f506b3          	sub	a3,a0,a5
        if (avg != 0 && diff > avg * 30U / 100U && ++rejects <= 3) {
10001e62:	cf9d                	beqz	a5,10001ea0 <TIMER1_Handler+0x114>
10001e64:	4779                	li	a4,30
10001e66:	02e78733          	mul	a4,a5,a4
10001e6a:	06400613          	li	a2,100
10001e6e:	02c75733          	divu	a4,a4,a2
10001e72:	02d77763          	bgeu	a4,a3,10001ea0 <TIMER1_Handler+0x114>
10001e76:	5dd44703          	lbu	a4,1501(s0)
10001e7a:	468d                	li	a3,3
10001e7c:	0705                	addi	a4,a4,1
10001e7e:	0ff77713          	zext.b	a4,a4
10001e82:	5ce40ea3          	sb	a4,1501(s0)
10001e86:	00e6ed63          	bltu	a3,a4,10001ea0 <TIMER1_Handler+0x114>
            avg = push(avg);
10001e8a:	853e                	mv	a0,a5
            avg = push(raw);
10001e8c:	df2fe0ef          	jal	1000047e <push>
10001e90:	5ca42423          	sw	a0,1480(s0)
    status = (avg < threshold_mv) ? LIGHT_SENSOR_BRIGHT : LIGHT_SENSOR_DARK;
10001e94:	5c842783          	lw	a5,1480(s0)
10001e98:	0097b4b3          	sltu	s1,a5,s1
10001e9c:	d404                	sw	s1,40(s0)
}
10001e9e:	bf85                	j	10001e0e <TIMER1_Handler+0x82>
            rejects = 0;
10001ea0:	5c040ea3          	sb	zero,1501(s0)
10001ea4:	b7e5                	j	10001e8c <TIMER1_Handler+0x100>

10001ea6 <TIMER0_Handler>:

ATTRIBUTE_ISR void TIMER0_Handler(void)
{
10001ea6:	1171                	addi	sp,sp,-4
10001ea8:	c03e                	sw	a5,0(sp)
10001eaa:	410087b7          	lui	a5,0x41008
10001eae:	00c7c783          	lbu	a5,12(a5) # 4100800c <__StackTop+0x2100400c>
    timerx_int_clear(TIMER0);
}
10001eb2:	4782                	lw	a5,0(sp)
10001eb4:	0111                	addi	sp,sp,4
10001eb6:	30200073          	mret

10001eba <TIMER2_Handler>:

ATTRIBUTE_ISR void TIMER2_Handler(void)
{
10001eba:	fd810113          	addi	sp,sp,-40
10001ebe:	ca2a                	sw	a0,20(sp)
    timer_disable(TIMER2);
10001ec0:	4509                	li	a0,2
{
10001ec2:	c03e                	sw	a5,0(sp)
10001ec4:	d206                	sw	ra,36(sp)
10001ec6:	d016                	sw	t0,32(sp)
10001ec8:	ce1a                	sw	t1,28(sp)
10001eca:	cc1e                	sw	t2,24(sp)
10001ecc:	c82e                	sw	a1,16(sp)
10001ece:	c632                	sw	a2,12(sp)
10001ed0:	c436                	sw	a3,8(sp)
10001ed2:	c23a                	sw	a4,4(sp)
    timer_disable(TIMER2);
10001ed4:	ed0fe0ef          	jal	100005a4 <timer_disable>
10001ed8:	410087b7          	lui	a5,0x41008
10001edc:	0347c783          	lbu	a5,52(a5) # 41008034 <__StackTop+0x21004034>
    timerx_int_clear(TIMER2);
}
10001ee0:	5092                	lw	ra,36(sp)
10001ee2:	5282                	lw	t0,32(sp)
10001ee4:	4372                	lw	t1,28(sp)
10001ee6:	43e2                	lw	t2,24(sp)
10001ee8:	4552                	lw	a0,20(sp)
10001eea:	45c2                	lw	a1,16(sp)
10001eec:	4632                	lw	a2,12(sp)
10001eee:	46a2                	lw	a3,8(sp)
10001ef0:	4712                	lw	a4,4(sp)
10001ef2:	4782                	lw	a5,0(sp)
10001ef4:	02810113          	addi	sp,sp,40
10001ef8:	30200073          	mret

10001efc <UART1_Handler>:

ATTRIBUTE_ISR void UART1_Handler(void) {}
10001efc:	30200073          	mret

10001f00 <WDT_Handler>:
ATTRIBUTE_ISR void GPADC_Handler(void) {}
ATTRIBUTE_ISR void WDT_Handler(void) {}
10001f00:	30200073          	mret

10001f04 <TIMER3_Handler>:
ATTRIBUTE_ISR void TIMER3_Handler(void) {}
10001f04:	30200073          	mret

10001f08 <TIMER4_Handler>:
ATTRIBUTE_ISR void TIMER4_Handler(void) {}
10001f08:	30200073          	mret

10001f0c <TIMER5_Handler>:
ATTRIBUTE_ISR void TIMER5_Handler(void) {}
10001f0c:	30200073          	mret

10001f10 <TIMER6_Handler>:
ATTRIBUTE_ISR void TIMER6_Handler(void) {}
10001f10:	30200073          	mret

10001f14 <TIMER7_Handler>:
ATTRIBUTE_ISR void TIMER7_Handler(void) {}
10001f14:	30200073          	mret

10001f18 <strlen>:
{
10001f18:	872a                	mv	a4,a0
    while(str[c++] != '\0');
10001f1a:	4781                	li	a5,0
10001f1c:	853e                	mv	a0,a5
10001f1e:	0785                	addi	a5,a5,1
10001f20:	00f706b3          	add	a3,a4,a5
10001f24:	fff6c683          	lbu	a3,-1(a3)
10001f28:	faf5                	bnez	a3,10001f1c <strlen+0x4>
}
10001f2a:	8082                	ret

10001f2c <puts>:
{
10001f2c:	1161                	addi	sp,sp,-8
10001f2e:	c206                	sw	ra,4(sp)
10001f30:	c022                	sw	s0,0(sp)
10001f32:	842a                	mv	s0,a0
    uart_send(LOG_UART, (void *)str, strlen(str));
10001f34:	37d5                	jal	10001f18 <strlen>
10001f36:	85aa                	mv	a1,a0
10001f38:	8522                	mv	a0,s0
10001f3a:	d97fe0ef          	jal	10000cd0 <uart_send.constprop.0>
    uart_send(LOG_UART, "\n", 1);
10001f3e:	10005537          	lui	a0,0x10005
10001f42:	72850513          	addi	a0,a0,1832 # 10005728 <k_bq2+0x380>
10001f46:	4585                	li	a1,1
10001f48:	d89fe0ef          	jal	10000cd0 <uart_send.constprop.0>
}
10001f4c:	4092                	lw	ra,4(sp)
10001f4e:	4402                	lw	s0,0(sp)
10001f50:	4501                	li	a0,0
10001f52:	0121                	addi	sp,sp,8
10001f54:	8082                	ret

10001f56 <main>:
    dev_wdt_feed();
    lamp_seq_start(SEQ_BOOT, 1);    /* → 30 % → 점등 → 소등 → 대기 */
}

int main(void)
{
10001f56:	fbc10113          	addi	sp,sp,-68
10001f5a:	c086                	sw	ra,64(sp)
10001f5c:	de22                	sw	s0,60(sp)
10001f5e:	dc26                	sw	s1,56(sp)
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
10001f60:	400107b7          	lui	a5,0x40010
10001f64:	02800713          	li	a4,40
10001f68:	20e78423          	sb	a4,520(a5) # 40010208 <__StackTop+0x2000c208>
10001f6c:	4725                	li	a4,9
10001f6e:	20e784a3          	sb	a4,521(a5)
    SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = 1;
10001f72:	400006b7          	lui	a3,0x40000
10001f76:	52dc                	lw	a5,36(a3)
10001f78:	767d                	lui	a2,0xfffff
10001f7a:	3ff60613          	addi	a2,a2,1023 # fffff3ff <__StackTop+0xdfffb3ff>
10001f7e:	8ff1                	and	a5,a5,a2
10001f80:	4007e793          	ori	a5,a5,1024
10001f84:	d2dc                	sw	a5,36(a3)
	RESET_UART(uart_id);
10001f86:	40000793          	li	a5,1024
10001f8a:	c69c                	sw	a5,8(a3)
10001f8c:	d202                	sw	zero,36(sp)
10001f8e:	5792                	lw	a5,36(sp)
10001f90:	7cf75163          	bge	a4,a5,10002752 <main+0x7fc>
10001f94:	400006b7          	lui	a3,0x40000
10001f98:	0006a423          	sw	zero,8(a3) # 40000008 <__StackTop+0x1fffc008>
    if( SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL == 2)
10001f9c:	52dc                	lw	a5,36(a3)
10001f9e:	4709                	li	a4,2
10001fa0:	83a9                	srli	a5,a5,0xa
10001fa2:	8b8d                	andi	a5,a5,3
10001fa4:	7ae79c63          	bne	a5,a4,1000275c <main+0x806>
        return 48000000;
10001fa8:	02dc7737          	lui	a4,0x2dc7
10001fac:	c0070713          	addi	a4,a4,-1024 # 2dc6c00 <__ROM_SIZE+0x2d86c00>
    if( SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL == 2)
10001fb0:	52dc                	lw	a5,36(a3)
    NVIC_SetPriority(irq_n, IRQ_HIGH_PRIORITY);
10001fb2:	4561                	li	a0,24
    UARTx->LCR_b.DLAB = 1;
10001fb4:	410017b7          	lui	a5,0x41001
10001fb8:	00c7c683          	lbu	a3,12(a5) # 4100100c <__StackTop+0x20ffd00c>
 *        - BIT2: Watchdog reset
 *        - BIT3: Software reset
 */
uint32_t get_reset_flag(void) 
{
    return AON_CTRL->CPU_RST_RCD;
10001fbc:	40080437          	lui	s0,0x40080
10001fc0:	f806e693          	ori	a3,a3,-128
10001fc4:	00d78623          	sb	a3,12(a5)
    int divisor = ((get_uart_clk() / baudrate) >> 4);
10001fc8:	66f1                	lui	a3,0x1c
10001fca:	20068693          	addi	a3,a3,512 # 1c200 <hal_clock.c.3991232a+0x33d8>
10001fce:	02d75733          	divu	a4,a4,a3
10001fd2:	8311                	srli	a4,a4,0x4
    UARTx->DLL = divisor & 0xff;
10001fd4:	0ff77713          	zext.b	a4,a4
10001fd8:	00e78023          	sb	a4,0(a5)
    UARTx->DLH = (divisor >> 8) & 0xff;
10001fdc:	00078223          	sb	zero,4(a5)
    UARTx->DLF = fract;
10001fe0:	0c078023          	sb	zero,192(a5)
    UARTx->LCR_b.DLAB = 0;
10001fe4:	00c7c703          	lbu	a4,12(a5)
10001fe8:	07f77713          	andi	a4,a4,127
10001fec:	00e78623          	sb	a4,12(a5)
    UARTx->LCR &= (~LCR_PARITY_ENABLE);
10001ff0:	00c7c703          	lbu	a4,12(a5)
10001ff4:	0f777713          	andi	a4,a4,247
10001ff8:	00e78623          	sb	a4,12(a5)
    UARTx->LCR |= LCR_WORD_SIZE_8;
10001ffc:	00c7c703          	lbu	a4,12(a5)
10002000:	00376713          	ori	a4,a4,3
10002004:	00e78623          	sb	a4,12(a5)
    UARTx->LCR &= LCR_STOP_BIT1;
10002008:	00c7c703          	lbu	a4,12(a5)
1000200c:	0fb77713          	andi	a4,a4,251
10002010:	00e78623          	sb	a4,12(a5)
    UARTx->IER_b.ERBFI = 0;
10002014:	0047c703          	lbu	a4,4(a5)
10002018:	9b79                	andi	a4,a4,-2
1000201a:	00e78223          	sb	a4,4(a5)
    UARTx->IER_b.ETBEI = 0;
1000201e:	0047c703          	lbu	a4,4(a5)
10002022:	9b75                	andi	a4,a4,-3
10002024:	00e78223          	sb	a4,4(a5)
    UARTx->FCR_b.FIFOE = 0x1;
10002028:	0087c703          	lbu	a4,8(a5)
1000202c:	00176713          	ori	a4,a4,1
10002030:	00e78423          	sb	a4,8(a5)
    UARTx->FCR_b.RT = 1;
10002034:	0087c703          	lbu	a4,8(a5)
10002038:	03f77713          	andi	a4,a4,63
1000203c:	04076713          	ori	a4,a4,64
10002040:	00e78423          	sb	a4,8(a5)
    NVIC_SetPriority(irq_n, IRQ_HIGH_PRIORITY);
10002044:	c07fe0ef          	jal	10000c4a <csi_vic_set_prio.constprop.0>
    CLIC->CLICINT[IRQn].IE |= CLIC_INTIE_IE_Msk;
10002048:	e0801737          	lui	a4,0xe0801
1000204c:	06174783          	lbu	a5,97(a4) # e0801061 <__StackTop+0xc07fd061>
#if (LOG_ENABLE)
    log_dbg_init();
    log_printf("10N20 V1.4 (%s %s)\n", __DATE__, __TIME__);
10002050:	10005637          	lui	a2,0x10005
10002054:	100055b7          	lui	a1,0x10005
10002058:	0017e793          	ori	a5,a5,1
1000205c:	10005537          	lui	a0,0x10005
10002060:	06f700a3          	sb	a5,97(a4)
10002064:	53c60613          	addi	a2,a2,1340 # 1000553c <k_bq2+0x194>
10002068:	54858593          	addi	a1,a1,1352 # 10005548 <k_bq2+0x1a0>
1000206c:	55450513          	addi	a0,a0,1364 # 10005554 <k_bq2+0x1ac>
10002070:	d96ff0ef          	jal	10001606 <log_printf>
    log_printf("SDK_VERSION:%x SDK_DATE:%x\n", SDK_VERSION, SDK_DATE);
10002074:	20260637          	lui	a2,0x20260
10002078:	65c1                	lui	a1,0x10
1000207a:	10005537          	lui	a0,0x10005
1000207e:	61760613          	addi	a2,a2,1559 # 20260617 <__StackTop+0x25c617>
10002082:	10158593          	addi	a1,a1,257 # 10101 <driver_sys.c.af1df280+0x3a>
10002086:	56850513          	addi	a0,a0,1384 # 10005568 <k_bq2+0x1c0>
1000208a:	d7cff0ef          	jal	10001606 <log_printf>
1000208e:	08045583          	lhu	a1,128(s0) # 40080080 <__StackTop+0x2007c080>
#endif
#if (DIAG_LOG)
    log_printf("RESET record:%x\n", get_reset_flag());  /* 지난 리셋의 원인 비트 */
10002092:	10005537          	lui	a0,0x10005
10002096:	58450513          	addi	a0,a0,1412 # 10005584 <k_bq2+0x1dc>
1000209a:	d6cff0ef          	jal	10001606 <log_printf>
 * 
 * @note Write 1 to corresponding bits to clear status
 */
void clear_reset_flag(uint32_t d) 
{
    AON_CTRL->CPU_RST_CLR = d;
1000209e:	3ff00793          	li	a5,1023
100020a2:	08f41223          	sh	a5,132(s0)
    clear_reset_flag(0x3ff);                            /* 지워 두어야 다음 리셋 원인만 남음 */
#endif
    flash_unlock();
100020a6:	0fffe097          	auipc	ra,0xfffe
100020aa:	5d6080e7          	jalr	1494(ra) # 2000067c <flash_unlock>

void group_init(void)
{
    static const uint8_t head[] = { 0x00, 0x00, 0x42, 0x25 };
    static const uint8_t tail[] = { 0x02, 0x01, 0x06, 0x1B, 0x03, 0x00, 0x01 };
    uint8_t *bufs[] = { tx_ir, tx_motion, tx_sync };
100020ae:	200027b7          	lui	a5,0x20002
100020b2:	bb478793          	addi	a5,a5,-1100 # 20001bb4 <tx_ir>
100020b6:	200012b7          	lui	t0,0x20001
100020ba:	d43e                	sw	a5,40(sp)
100020bc:	200027b7          	lui	a5,0x20002
100020c0:	bf878793          	addi	a5,a5,-1032 # 20001bf8 <tx_motion>
100020c4:	7e028493          	addi	s1,t0,2016 # 200017e0 <state>
100020c8:	d63e                	sw	a5,44(sp)
100020ca:	44048793          	addi	a5,s1,1088
100020ce:	d83e                	sw	a5,48(sp)

    for (uint32_t i = 0; i < COUNT(bufs); i++) {
100020d0:	103c                	addi	a5,sp,40
        memcpy(bufs[i], head, sizeof(head));
100020d2:	4398                	lw	a4,0(a5)
100020d4:	10005437          	lui	s0,0x10005
100020d8:	02c40413          	addi	s0,s0,44 # 1000502c <x100.1>
100020dc:	853a                	mv	a0,a4
100020de:	4611                	li	a2,4
100020e0:	25040593          	addi	a1,s0,592
100020e4:	c23a                	sw	a4,4(sp)
100020e6:	c43e                	sw	a5,8(sp)
100020e8:	629020ef          	jal	10004f10 <memcpy>
        memcpy(bufs[i] + 4, MAC_ADDR, 6);
100020ec:	4792                	lw	a5,4(sp)
100020ee:	4619                	li	a2,6
100020f0:	1003f5b7          	lui	a1,0x1003f
100020f4:	00478513          	addi	a0,a5,4
100020f8:	619020ef          	jal	10004f10 <memcpy>
        memcpy(bufs[i] + 10, tail, sizeof(tail));
100020fc:	4792                	lw	a5,4(sp)
100020fe:	461d                	li	a2,7
10002100:	25440593          	addi	a1,s0,596
10002104:	00a78513          	addi	a0,a5,10
10002108:	609020ef          	jal	10004f10 <memcpy>
    for (uint32_t i = 0; i < COUNT(bufs); i++) {
1000210c:	47a2                	lw	a5,8(sp)
1000210e:	1858                	addi	a4,sp,52
10002110:	0791                	addi	a5,a5,4
10002112:	fcf710e3          	bne	a4,a5,100020d2 <main+0x17c>
    }
    rf_private_2g4_init(&rf_cfg);
10002116:	200007b7          	lui	a5,0x20000
1000211a:	0c078793          	addi	a5,a5,192 # 200000c0 <floor_hold>
1000211e:	00878513          	addi	a0,a5,8
10002122:	c43e                	sw	a5,8(sp)
10002124:	543020ef          	jal	10004e66 <rf_private_2g4_init>
    rf_2g4_set_tx_power(RF_TX_DBM);
10002128:	4529                	li	a0,10
1000212a:	4ef020ef          	jal	10004e18 <rf_2g4_set_tx_power>
    rf_private_2g4_rx_data(rf_2g4_rx_data_buf, MAX_RF_LENGTH, rf_cfg.channel);
1000212e:	47a2                	lw	a5,8(sp)
10002130:	20002537          	lui	a0,0x20002
10002134:	02700593          	li	a1,39
10002138:	0087d603          	lhu	a2,8(a5)
1000213c:	f7c50513          	addi	a0,a0,-132 # 20001f7c <rf_2g4_rx_data_buf>
10002140:	3b5020ef          	jal	10004cf4 <rf_private_2g4_rx_data>
    s_scl_mask = (1UL << s_scl_pin);
10002144:	001007b7          	lui	a5,0x100
10002148:	34f4a823          	sw	a5,848(s1)
    s_sda_mask = (1UL << s_sda_pin);
1000214c:	000807b7          	lui	a5,0x80
10002150:	34f4aa23          	sw	a5,852(s1)
    scl_release_high();
10002154:	b69fe0ef          	jal	10000cbc <scl_release_high>
    sda_release_high();
10002158:	b6ffe0ef          	jal	10000cc6 <sda_release_high>
    delay_us(5);
1000215c:	4515                	li	a0,5
1000215e:	0ffff097          	auipc	ra,0xffff
10002162:	a3e080e7          	jalr	-1474(ra) # 20000b9c <delay_us>
    gpadc_channel_Init(LS_ADC_CHANNEL);
10002166:	4511                	li	a0,4
10002168:	d6bfe0ef          	jal	10000ed2 <gpadc_channel_Init>
    }
}

void ir_init(void (*gap_callback)(void))
{
    gap_cb = gap_callback;
1000216c:	200017b7          	lui	a5,0x20001
10002170:	80c78793          	addi	a5,a5,-2036 # 2000080c <dev_radar_pause>
    gpio_set_input(IR_RECEIVER_PIN, GPIO_MODE_IN_PULL_UP);
10002174:	4509                	li	a0,2
    gap_cb = gap_callback;
10002176:	32f4a623          	sw	a5,812(s1)
    gpio_set_input(IR_RECEIVER_PIN, GPIO_MODE_IN_PULL_UP);
1000217a:	b0bfe0ef          	jal	10000c84 <gpio_set_input.constprop.0>
}

void gpio_interrupt_config(uint32_t gpio_bits,GPIO_IT_TYPE_E int_type)
{

	GPIO_INTR->GPIO_IE |= gpio_bits;
1000217e:	400107b7          	lui	a5,0x40010
10002182:	14078793          	addi	a5,a5,320 # 40010140 <__StackTop+0x2000c140>
10002186:	4398                	lw	a4,0(a5)
	
	*(uint32_t*)(GPIO_INTR_BASE + int_type) |= gpio_bits;
	
	NVIC_SetPriority(GPIO_IRQn, IRQ_HIGH_PRIORITY);
10002188:	02000513          	li	a0,32
	GPIO_INTR->GPIO_IE |= gpio_bits;
1000218c:	00276713          	ori	a4,a4,2
10002190:	c398                	sw	a4,0(a5)
	*(uint32_t*)(GPIO_INTR_BASE + int_type) |= gpio_bits;
10002192:	400107b7          	lui	a5,0x40010
10002196:	1a078793          	addi	a5,a5,416 # 400101a0 <__StackTop+0x2000c1a0>
1000219a:	4398                	lw	a4,0(a5)
1000219c:	00276713          	ori	a4,a4,2
100021a0:	c398                	sw	a4,0(a5)
	NVIC_SetPriority(GPIO_IRQn, IRQ_HIGH_PRIORITY);
100021a2:	aa9fe0ef          	jal	10000c4a <csi_vic_set_prio.constprop.0>
100021a6:	e0801737          	lui	a4,0xe0801
100021aa:	08174783          	lbu	a5,129(a4) # e0801081 <__StackTop+0xc07fd081>
    gpio_interrupt_config(IR_RECEIVER_PIN, GPIO_IT_FALLING);
    log_printf("IR Receiver Init\n");
100021ae:	10005537          	lui	a0,0x10005
100021b2:	59850513          	addi	a0,a0,1432 # 10005598 <k_bq2+0x1f0>
100021b6:	0017e793          	ori	a5,a5,1
100021ba:	08f700a3          	sb	a5,129(a4)
100021be:	c48ff0ef          	jal	10001606 <log_printf>
    flash_read(SETTINGS_ADDR, (uint8_t *)&magic, sizeof(magic));
100021c2:	4611                	li	a2,4
100021c4:	102c                	addi	a1,sp,40
100021c6:	1003c537          	lui	a0,0x1003c
    uint32_t magic = 0;
100021ca:	d402                	sw	zero,40(sp)
    flash_read(SETTINGS_ADDR, (uint8_t *)&magic, sizeof(magic));
100021cc:	0ffff097          	auipc	ra,0xffff
100021d0:	850080e7          	jalr	-1968(ra) # 20000a1c <flash_read>
    if (magic == SETTINGS_MAGIC) {
100021d4:	5722                	lw	a4,40(sp)
100021d6:	a5a5a7b7          	lui	a5,0xa5a5a
100021da:	5a578793          	addi	a5,a5,1445 # a5a5a5a5 <__StackTop+0x85a565a5>
100021de:	58f71563          	bne	a4,a5,10002768 <main+0x812>
        flash_read(SETTINGS_ADDR + sizeof(magic), (uint8_t *)&cfg, sizeof(cfg));
100021e2:	1003c537          	lui	a0,0x1003c
100021e6:	01048593          	addi	a1,s1,16
100021ea:	4651                	li	a2,20
100021ec:	0511                	addi	a0,a0,4 # 1003c004 <__etext+0x368ac>
100021ee:	0ffff097          	auipc	ra,0xffff
100021f2:	82e080e7          	jalr	-2002(ra) # 20000a1c <flash_read>
        saved = cfg;
100021f6:	200017b7          	lui	a5,0x20001
100021fa:	7f078593          	addi	a1,a5,2032 # 200017f0 <cfg>
100021fe:	4651                	li	a2,20
10002200:	3a448513          	addi	a0,s1,932
10002204:	50d020ef          	jal	10004f10 <memcpy>
        saved_valid = 1;
10002208:	4785                	li	a5,1
1000220a:	3af48123          	sb	a5,930(s1)
    if (!(cfg.flags & FL_MARK))         /* V1.2 원본 */
1000220e:	01148783          	lb	a5,17(s1)
10002212:	0007c663          	bltz	a5,1000221e <main+0x2c8>
        cfg.flags = FL_MARK | (FADE_DEFAULT_ON ? FL_FADE : 0U);
10002216:	fc000793          	li	a5,-64
1000221a:	00f488a3          	sb	a5,17(s1)
    if (cfg.on_pct & 0x80U)             /* patched 의 ±5 % 저장 형식 (bit7 = 절대 %) */
1000221e:	0124c783          	lbu	a5,18(s1)
10002222:	01879713          	slli	a4,a5,0x18
10002226:	8761                	srai	a4,a4,0x18
10002228:	00075663          	bgez	a4,10002234 <main+0x2de>
        cfg.on_pct &= 0x7FU;
1000222c:	07f7f793          	andi	a5,a5,127
10002230:	00f48923          	sb	a5,18(s1)
    if (cfg.on_pct > 100U || cfg.on_pct == 0U) cfg.on_pct = ON_FIRST_BOOT_PCT;
10002234:	17fd                	addi	a5,a5,-1
10002236:	0ff7f793          	zext.b	a5,a5
1000223a:	06300713          	li	a4,99
1000223e:	00f77663          	bgeu	a4,a5,1000224a <main+0x2f4>
10002242:	06400793          	li	a5,100
10002246:	00f48923          	sb	a5,18(s1)
    if (cfg.standby_pct > 100U) cfg.standby_pct = FACTORY_STANDBY_PCT;
1000224a:	0134c703          	lbu	a4,19(s1)
1000224e:	06400793          	li	a5,100
10002252:	00e7f563          	bgeu	a5,a4,1000225c <main+0x306>
10002256:	47d1                	li	a5,20
10002258:	00f489a3          	sb	a5,19(s1)
    if (cfg.manual_pct > 100U)  cfg.manual_pct = 100U;
1000225c:	0234c703          	lbu	a4,35(s1)
10002260:	06400793          	li	a5,100
10002264:	00e7f463          	bgeu	a5,a4,1000226c <main+0x316>
10002268:	02f481a3          	sb	a5,35(s1)
    if (cfg.mode > MODE_OFF)    cfg.mode = MODE_SENSOR;
1000226c:	0104c703          	lbu	a4,16(s1)
10002270:	4789                	li	a5,2
10002272:	00e7f563          	bgeu	a5,a4,1000227c <main+0x326>
10002276:	4785                	li	a5,1
10002278:	00f48823          	sb	a5,16(s1)
    if (cfg.sens == 0U || cfg.sens > 1000000U) cfg.sens = SENS_FACTORY;
1000227c:	48d8                	lw	a4,20(s1)
1000227e:	000f47b7          	lui	a5,0xf4
10002282:	23f78793          	addi	a5,a5,575 # f423f <__ROM_SIZE+0xb423f>
10002286:	177d                	addi	a4,a4,-1
10002288:	00e7f663          	bgeu	a5,a4,10002294 <main+0x33e>
1000228c:	67a5                	lui	a5,0x9
1000228e:	8b878793          	addi	a5,a5,-1864 # 88b8 <dev_radar.c.b120970f+0x36f>
10002292:	c8dc                	sw	a5,20(s1)
    if (cfg.hold_ms < 1000U || cfg.hold_ms > 3600000U) cfg.hold_ms = FACTORY_HOLD_S * 1000U;
10002294:	4c98                	lw	a4,24(s1)
10002296:	0036f7b7          	lui	a5,0x36f
1000229a:	a9878793          	addi	a5,a5,-1384 # 36ea98 <__ROM_SIZE+0x32ea98>
1000229e:	c1870713          	addi	a4,a4,-1000
100022a2:	00e7f663          	bgeu	a5,a4,100022ae <main+0x358>
100022a6:	6791                	lui	a5,0x4
100022a8:	a9878793          	addi	a5,a5,-1384 # 3a98 <__STACK_SIZE+0x3798>
100022ac:	cc9c                	sw	a5,24(s1)
	pwm_init_struct.timer_loadcount = pwm_cfg->pwm_Cycle_CNT - pwm_cfg->pwm_Init_Duty_CNT -2;
100022ae:	6785                	lui	a5,0x1
100022b0:	bb678793          	addi	a5,a5,-1098 # bb6 <__STACK_SIZE+0x8b6>
100022b4:	d63e                	sw	a5,44(sp)
	pwm_init_struct.timer_pwm_en = TIMER_PWM_ENABLE;
100022b6:	47a1                	li	a5,8
100022b8:	02f11423          	sh	a5,40(sp)
	timer_disable(pwm_cfg->pwm_CH);
100022bc:	4511                	li	a0,4
	pwm_init_struct.timer_mode = TIMER_MODE_USER_DEFINED;
100022be:	4789                	li	a5,2
100022c0:	02f10523          	sb	a5,42(sp)
	pwm_init_struct.timer_clk_divide = TIMER_CLK_DIVIDE_2;
100022c4:	da02                	sw	zero,52(sp)
	pwm_init_struct.timer_clk = TIMER_CLK_SEL_XTAL24M;
100022c6:	02011823          	sh	zero,48(sp)
	timer_disable(pwm_cfg->pwm_CH);
100022ca:	adafe0ef          	jal	100005a4 <timer_disable>
	timer_param_init(pwm_cfg->pwm_CH,&pwm_init_struct);
100022ce:	102c                	addi	a1,sp,40
100022d0:	4511                	li	a0,4
100022d2:	ae8fe0ef          	jal	100005ba <timer_param_init>
	*(volatile uint8_t *)(GPIO_ATF_BASE + pin) = (func_code & 0xFF);
100022d6:	400107b7          	lui	a5,0x40010
100022da:	02600713          	li	a4,38
100022de:	20e78223          	sb	a4,516(a5) # 40010204 <__StackTop+0x2000c204>
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  |= (TIMER_INTR_DISABLE);
100022e2:	410087b7          	lui	a5,0x41008
100022e6:	4fb8                	lw	a4,88(a5)
100022e8:	00476713          	ori	a4,a4,4
100022ec:	cfb8                	sw	a4,88(a5)
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  |= ENABLE ;
100022ee:	4fb8                	lw	a4,88(a5)
100022f0:	00176713          	ori	a4,a4,1
100022f4:	cfb8                	sw	a4,88(a5)
	for(int i=0;i<300;i++)asm("nop");
100022f6:	4781                	li	a5,0
100022f8:	12c00713          	li	a4,300
100022fc:	0001                	nop
100022fe:	0785                	addi	a5,a5,1 # 41008001 <__StackTop+0x21004001>
10002300:	fee79ee3          	bne	a5,a4,100022fc <main+0x3a6>
	uint32_t tmpreg = *(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_cfg->pwm_CH)* 0x14);
10002304:	41008737          	lui	a4,0x41008
10002308:	4f3c                	lw	a5,88(a4)
    log_printf("dev_light_init\n");
1000230a:	10005537          	lui	a0,0x10005
1000230e:	5ac50513          	addi	a0,a0,1452 # 100055ac <k_bq2+0x204>
	tmpreg |= TIMER_PWM0N100_ENABLE;
10002312:	0107e793          	ori	a5,a5,16
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (pwm_cfg->pwm_CH)* 0x14) = tmpreg;
10002316:	cf3c                	sw	a5,88(a4)
10002318:	aeeff0ef          	jal	10001606 <log_printf>
/* ═════════════════════════════════ 초기화 / 주기 처리 ═════════════════════════════════ */
void lamp_init(void)
{
    dev_light_init();
#if LED_ENABLE
    gpio_set_output(1UL << LED_GPIO, LED_ACTIVE_LOW ? GPIO_HIGH : GPIO_LOW);   /* 꺼짐으로 시작 */
1000231c:	4585                	li	a1,1
1000231e:	08000513          	li	a0,128
10002322:	a2cfe0ef          	jal	1000054e <gpio_set_output>
#endif
    state = LAMP_SEQ;
10002326:	4791                	li	a5,4
10002328:	c09c                	sw	a5,0(s1)
    boot_done = 0;
1000232a:	00048623          	sb	zero,12(s1)
    hal_clock_time_run();
1000232e:	d68fe0ef          	jal	10000896 <hal_clock_time_run>
}

void lamp_boot_fade_in(uint32_t ms)
{
    uint32_t from = LIGHT_FULL * 10 / 100, to = lit_duty(cfg.on_pct);
10002332:	0124c783          	lbu	a5,18(s1)
static uint32_t lit_duty(uint8_t pct) { return pct ? (uint32_t)pct * (LIGHT_FULL / 100U) - 1U : 0U; }
10002336:	4701                	li	a4,0
10002338:	c791                	beqz	a5,10002344 <main+0x3ee>
1000233a:	4779                	li	a4,30
1000233c:	02e787b3          	mul	a5,a5,a4
10002340:	fff78713          	addi	a4,a5,-1
10002344:	12c00693          	li	a3,300
10002348:	ed470593          	addi	a1,a4,-300 # 41007ed4 <__StackTop+0x21003ed4>
1000234c:	8e99                	sub	a3,a3,a4
1000234e:	4781                	li	a5,0
10002350:	4601                	li	a2,0
    uint32_t steps = ms / 10U;
    for (uint32_t i = 0; i <= steps; i++) {
10002352:	4281                	li	t0,0
        uint32_t d = (to >= from) ? from + (to - from) * i / steps : from - (from - to) * i / steps;
10002354:	12b00313          	li	t1,299
10002358:	06400513          	li	a0,100
1000235c:	42e37c63          	bgeu	t1,a4,10002794 <main+0x83e>
10002360:	02a65533          	divu	a0,a2,a0
10002364:	12c50513          	addi	a0,a0,300
10002368:	ce32                	sw	a2,28(sp)
1000236a:	cc2e                	sw	a1,24(sp)
1000236c:	ca3e                	sw	a5,20(sp)
1000236e:	c836                	sw	a3,16(sp)
10002370:	c63a                	sw	a4,12(sp)
10002372:	c216                	sw	t0,4(sp)
        duty_now(d);
10002374:	b82fe0ef          	jal	100006f6 <duty_now>
        DELAY_MS(10);
10002378:	4529                	li	a0,10
1000237a:	938fe0ef          	jal	100004b2 <clkcal_delayms>
    for (uint32_t i = 0; i <= steps; i++) {
1000237e:	4292                	lw	t0,4(sp)
10002380:	45e2                	lw	a1,24(sp)
10002382:	4672                	lw	a2,28(sp)
10002384:	46c2                	lw	a3,16(sp)
10002386:	47d2                	lw	a5,20(sp)
10002388:	0285                	addi	t0,t0,1
1000238a:	06500513          	li	a0,101
1000238e:	4732                	lw	a4,12(sp)
10002390:	962e                	add	a2,a2,a1
10002392:	97b6                	add	a5,a5,a3
10002394:	fca290e3          	bne	t0,a0,10002354 <main+0x3fe>
    gpadc_channel_Init(RADAR_ADC_CHANNEL);
10002398:	4505                	li	a0,1
1000239a:	c816                	sw	t0,16(sp)
1000239c:	b37fe0ef          	jal	10000ed2 <gpadc_channel_Init>
    seed = gpadc_get_sample(RADAR_ADC_CHANNEL);     /* 설정 전 IF 전압 = AT10 주파수 난수 */
100023a0:	4505                	li	a0,1
100023a2:	d34fe0ef          	jal	100008d6 <gpadc_get_sample>
100023a6:	c62a                	sw	a0,12(sp)
    DELAY_MS(10);
100023a8:	4529                	li	a0,10
100023aa:	908fe0ef          	jal	100004b2 <clkcal_delayms>
    at10_chip_init(seed, cfg.sens);
100023ae:	48dc                	lw	a5,20(s1)
100023b0:	c23e                	sw	a5,4(sp)

void at10_chip_init(uint16_t seed, uint32_t sens)
{
    uint32_t f;

    at10_soft_reset();
100023b2:	32d9                	jal	10001d78 <at10_soft_reset>
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
100023b4:	03f00593          	li	a1,63
100023b8:	03700513          	li	a0,55
100023bc:	30c9                	jal	10001c7e <dev_sim_i2c_write_reg.isra.0>
100023be:	45d1                	li	a1,20
100023c0:	05500513          	li	a0,85
100023c4:	386d                	jal	10001c7e <dev_sim_i2c_write_reg.isra.0>
100023c6:	42c2                	lw	t0,16(sp)
100023c8:	06100513          	li	a0,97
100023cc:	8596                	mv	a1,t0
100023ce:	3845                	jal	10001c7e <dev_sim_i2c_write_reg.isra.0>
100023d0:	05500593          	li	a1,85
100023d4:	06800513          	li	a0,104
100023d8:	305d                	jal	10001c7e <dev_sim_i2c_write_reg.isra.0>
100023da:	03300593          	li	a1,51
100023de:	06000513          	li	a0,96
100023e2:	3871                	jal	10001c7e <dev_sim_i2c_write_reg.isra.0>
100023e4:	0bd00593          	li	a1,189
100023e8:	06900513          	li	a0,105
100023ec:	3849                	jal	10001c7e <dev_sim_i2c_write_reg.isra.0>
100023ee:	0d300593          	li	a1,211
100023f2:	06c00513          	li	a0,108
100023f6:	3061                	jal	10001c7e <dev_sim_i2c_write_reg.isra.0>
100023f8:	0ff00593          	li	a1,255
100023fc:	06d00513          	li	a0,109
10002400:	38bd                	jal	10001c7e <dev_sim_i2c_write_reg.isra.0>
10002402:	0a000593          	li	a1,160
10002406:	06e00513          	li	a0,110
1000240a:	3895                	jal	10001c7e <dev_sim_i2c_write_reg.isra.0>
1000240c:	02a00593          	li	a1,42
10002410:	06700513          	li	a0,103
10002414:	30ad                	jal	10001c7e <dev_sim_i2c_write_reg.isra.0>
10002416:	45a1                	li	a1,8
10002418:	06300513          	li	a0,99
1000241c:	308d                	jal	10001c7e <dev_sim_i2c_write_reg.isra.0>
1000241e:	04700593          	li	a1,71
10002422:	06400513          	li	a0,100
10002426:	38a1                	jal	10001c7e <dev_sim_i2c_write_reg.isra.0>
10002428:	09800593          	li	a1,152
1000242c:	06200513          	li	a0,98
10002430:	30b9                	jal	10001c7e <dev_sim_i2c_write_reg.isra.0>
    wr(0x6E, 0xA0);             /* burst */
    wr(0x67, 0x2A);             /* VCO 레지스터 제어 */
    wr(0x63, 0x08);
    wr(0x64, 0x47);
    wr(0x62, 0x98);
    DELAY_MS(10);
10002432:	4529                	li	a0,10
10002434:	87efe0ef          	jal	100004b2 <clkcal_delayms>
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10002438:	458d                	li	a1,3
1000243a:	4521                	li	a0,8
1000243c:	3089                	jal	10001c7e <dev_sim_i2c_write_reg.isra.0>
1000243e:	45f5                	li	a1,29
10002440:	4525                	li	a0,9
10002442:	83dff0ef          	jal	10001c7e <dev_sim_i2c_write_reg.isra.0>

    wr(0x08, 0x03);
    wr(0x09, 0x1D);
    at10_soft_reset();
10002446:	3a0d                	jal	10001d78 <at10_soft_reset>
    DELAY_MS(100);
10002448:	06400513          	li	a0,100
1000244c:	866fe0ef          	jal	100004b2 <clkcal_delayms>

    /* 기기마다 다른 중심 주파수 */
    f = seed;
10002450:	47b2                	lw	a5,12(sp)
10002452:	853e                	mv	a0,a5
    if (f < VCO_START) f = (f * 3) & 0xFF;
10002454:	04600793          	li	a5,70
10002458:	00a7e563          	bltu	a5,a0,10002462 <main+0x50c>
1000245c:	478d                	li	a5,3
1000245e:	02f50533          	mul	a0,a0,a5
    f = f % (VCO_END - VCO_START + 1) + VCO_START;
10002462:	05100793          	li	a5,81
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10002466:	02800593          	li	a1,40
    f = f % (VCO_END - VCO_START + 1) + VCO_START;
1000246a:	02f57533          	remu	a0,a0,a5
1000246e:	04750793          	addi	a5,a0,71
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10002472:	06700513          	li	a0,103
    f = f % (VCO_END - VCO_START + 1) + VCO_START;
10002476:	c63e                	sw	a5,12(sp)
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10002478:	807ff0ef          	jal	10001c7e <dev_sim_i2c_write_reg.isra.0>
    wr(0x67, 0x28);
    wr(0x63, (uint8_t)(((f >> 3) & 0x07) | ((f << 3) & 0x38) | 0x40));
1000247c:	47b2                	lw	a5,12(sp)
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
1000247e:	06300513          	li	a0,99
    wr(0x63, (uint8_t)(((f >> 3) & 0x07) | ((f << 3) & 0x38) | 0x40));
10002482:	0037d593          	srli	a1,a5,0x3
10002486:	00379713          	slli	a4,a5,0x3
1000248a:	03877713          	andi	a4,a4,56
1000248e:	899d                	andi	a1,a1,7
10002490:	8dd9                	or	a1,a1,a4
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
10002492:	0405e593          	ori	a1,a1,64
10002496:	fe8ff0ef          	jal	10001c7e <dev_sim_i2c_write_reg.isra.0>
    wr(0x64, (uint8_t)((f >> 6) | 0x9C));
1000249a:	47b2                	lw	a5,12(sp)
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
1000249c:	06400513          	li	a0,100
    wr(0x64, (uint8_t)((f >> 6) | 0x9C));
100024a0:	0067d593          	srli	a1,a5,0x6
static void wr(uint8_t reg, uint8_t val) { dev_sim_i2c_write_reg(reg, val); }
100024a4:	09c5e593          	ori	a1,a1,156
100024a8:	fd6ff0ef          	jal	10001c7e <dev_sim_i2c_write_reg.isra.0>
100024ac:	4581                	li	a1,0
100024ae:	4521                	li	a0,8
100024b0:	fceff0ef          	jal	10001c7e <dev_sim_i2c_write_reg.isra.0>
100024b4:	4591                	li	a1,4
100024b6:	4525                	li	a0,9
100024b8:	fc6ff0ef          	jal	10001c7e <dev_sim_i2c_write_reg.isra.0>
    for (uint32_t i = 0; i < sizeof(k) / sizeof(k[0]); i++) {
100024bc:	25c40793          	addi	a5,s0,604
    uint32_t fail = 0;
100024c0:	4401                	li	s0,0
 * @warning Must be called before counter underflow to prevent reset
 */
void wdt_feed(uint16_t ms)
{
    wdt_period = (32000 - ms) / 125;
    SYS_CTRL->WDT_SET = wdt_period;  ///< Write to WDT_SET register:
100024c2:	400006b7          	lui	a3,0x40000
100024c6:	5621                	li	a2,-24
100024c8:	10c68023          	sb	a2,256(a3) # 40000100 <__StackTop+0x1fffc100>
        if (!wr_verify(k[i][0], k[i][1])) fail++;
100024cc:	0017c583          	lbu	a1,1(a5)
100024d0:	0007c503          	lbu	a0,0(a5)
100024d4:	c63e                	sw	a5,12(sp)
100024d6:	811ff0ef          	jal	10001ce6 <wr_verify>
    for (uint32_t i = 0; i < sizeof(k) / sizeof(k[0]); i++) {
100024da:	47b2                	lw	a5,12(sp)
100024dc:	10005737          	lui	a4,0x10005
        if (!wr_verify(k[i][0], k[i][1])) fail++;
100024e0:	00153513          	seqz	a0,a0
    for (uint32_t i = 0; i < sizeof(k) / sizeof(k[0]); i++) {
100024e4:	0789                	addi	a5,a5,2
100024e6:	29a70713          	addi	a4,a4,666 # 1000529a <k.0+0x12>
        if (!wr_verify(k[i][0], k[i][1])) fail++;
100024ea:	942a                	add	s0,s0,a0
    for (uint32_t i = 0; i < sizeof(k) / sizeof(k[0]); i++) {
100024ec:	fcf71be3          	bne	a4,a5,100024c2 <main+0x56c>
    if (at10_set_threshold(sens)) fail++;
100024f0:	4512                	lw	a0,4(sp)
100024f2:	837ff0ef          	jal	10001d28 <at10_set_threshold>
100024f6:	00a03533          	snez	a0,a0
100024fa:	942a                	add	s0,s0,a0
    if (fail) log_printf("AT10 init fail:%d\n", fail);
100024fc:	c801                	beqz	s0,1000250c <main+0x5b6>
100024fe:	10005537          	lui	a0,0x10005
10002502:	85a2                	mv	a1,s0
10002504:	5bc50513          	addi	a0,a0,1468 # 100055bc <k_bq2+0x214>
10002508:	8feff0ef          	jal	10001606 <log_printf>
    wr(0x08, 0x00);
    wr(0x09, 0x04);

    output_config(sens);
    at10_soft_reset();
1000250c:	30b5                	jal	10001d78 <at10_soft_reset>
    floor_hold = 4;
1000250e:	4722                	lw	a4,8(sp)
10002510:	4791                	li	a5,4
    uint32_t sum = 0;
10002512:	4401                	li	s0,0
    floor_hold = 4;
10002514:	c31c                	sw	a5,0(a4)
    for (uint32_t n = 0; n < WINDOW_NUM; ) {
10002516:	4701                	li	a4,0
10002518:	08000793          	li	a5,128
1000251c:	28f71363          	bne	a4,a5,100027a2 <main+0x84c>
    baseline = sum >> 7;
10002520:	40048693          	addi	a3,s1,1024
10002524:	00745793          	srli	a5,s0,0x7
	NVIC_SetPriority(timer_irq, IRQ_HIGH_PRIORITY);
10002528:	02900513          	li	a0,41
1000252c:	d6bc                	sw	a5,104(a3)
    sum_y = sum;                                    /* V1.2 와 같게 첫 창 합에 남겨 둠 */
1000252e:	d6e0                	sw	s0,108(a3)
10002530:	f1afe0ef          	jal	10000c4a <csi_vic_set_prio.constprop.0>
10002534:	e0801737          	lui	a4,0xe0801
10002538:	0a574783          	lbu	a5,165(a4) # e08010a5 <__StackTop+0xc07fd0a5>
	timer_disable(timer_x);
1000253c:	4505                	li	a0,1
    running = 1;
1000253e:	4405                	li	s0,1
10002540:	0017e793          	ori	a5,a5,1
10002544:	0af702a3          	sb	a5,165(a4)
	timer_init_struct.timer_mode = TIMER_MODE_USER_DEFINED;  //Timer mode
10002548:	4789                	li	a5,2
1000254a:	02f10523          	sb	a5,42(sp)
	timer_struct->timer_loadcount = period_cnt;
1000254e:	6799                	lui	a5,0x6
10002550:	dc078793          	addi	a5,a5,-576 # 5dc0 <settings.c.40b7aa1a+0x30c>
10002554:	d63e                	sw	a5,44(sp)
	timer_struct->timer_clk_divide = TIMER_CLK_DIVIDE_2;
10002556:	da02                	sw	zero,52(sp)
	timer_struct->timer_pwm_en = TIMER_PWM_DISABLE;
10002558:	02011423          	sh	zero,40(sp)
	timer_struct->timer_clk = TIMER_CLK_SEL_XTAL24M;
1000255c:	02011823          	sh	zero,48(sp)
	timer_disable(timer_x);
10002560:	844fe0ef          	jal	100005a4 <timer_disable>
	timer_param_init(timer_x,&timer_init_struct);
10002564:	102c                	addi	a1,sp,40
10002566:	4505                	li	a0,1
10002568:	852fe0ef          	jal	100005ba <timer_param_init>
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  &= ~(TIMER_INTR_DISABLE);
1000256c:	410087b7          	lui	a5,0x41008
10002570:	4fd8                	lw	a4,28(a5)
    log_printf("dev_radar_init\n");
10002572:	10005537          	lui	a0,0x10005
10002576:	5d050513          	addi	a0,a0,1488 # 100055d0 <k_bq2+0x228>
1000257a:	9b6d                	andi	a4,a4,-5
1000257c:	cfd8                	sw	a4,28(a5)
	*(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  |= ENABLE ;
1000257e:	4fd8                	lw	a4,28(a5)
10002580:	00176713          	ori	a4,a4,1
10002584:	cfd8                	sw	a4,28(a5)
    running = 1;
10002586:	46848823          	sb	s0,1136(s1)
    log_printf("dev_radar_init\n");
1000258a:	87cff0ef          	jal	10001606 <log_printf>
    hal_clock_time_run();
1000258e:	b08fe0ef          	jal	10000896 <hal_clock_time_run>
void detect_init(void)
{
    settling = (DETECT_BOOT_SETTLE_MS > 0);
    settle_t = NOW();
#if USE_AT10
    gpio_set_input(1UL << AT10_OUT_GPIO, GPIO_MODE_IN_PULL_UP);
10002592:	00040537          	lui	a0,0x40
    settling = (DETECT_BOOT_SETTLE_MS > 0);
10002596:	460488a3          	sb	zero,1137(s1)
    gpio_set_input(1UL << AT10_OUT_GPIO, GPIO_MODE_IN_PULL_UP);
1000259a:	eeafe0ef          	jal	10000c84 <gpio_set_input.constprop.0>
    sens_applied = cfg.sens;            /* dev_radar_init 이 이미 씀 */
1000259e:	48dc                	lw	a5,20(s1)
100025a0:	20002737          	lui	a4,0x20002
100025a4:	be070693          	addi	a3,a4,-1056 # 20001be0 <echo_t>
100025a8:	dafc                	sw	a5,116(a3)
100025aa:	449c                	lw	a5,8(s1)
    ignore = 1;
    ignore_t = NOW();
#endif
#if (DIAG_LOG)
    diag_t = NOW();
    log_printf("detect source:%d auto_fallback:%d\n", DETECT_SOURCE, AT10_AUTO_FALLBACK);
100025ac:	10005537          	lui	a0,0x10005
100025b0:	4601                	li	a2,0
100025b2:	4591                	li	a1,4
100025b4:	5e050513          	addi	a0,a0,1504 # 100055e0 <k_bq2+0x238>
    ignore_t = NOW();
100025b8:	defc                	sw	a5,124(a3)
    diag_t = NOW();
100025ba:	48f4a023          	sw	a5,1152(s1)
    ignore = 1;
100025be:	46848c23          	sb	s0,1144(s1)
    log_printf("detect source:%d auto_fallback:%d\n", DETECT_SOURCE, AT10_AUTO_FALLBACK);
100025c2:	844ff0ef          	jal	10001606 <log_printf>
    wdt_feed(WDT_TIME_MS);
}

void dev_wdt_init(void)
{
	WDT_DIS();
100025c6:	400006b7          	lui	a3,0x40000
100025ca:	1006a223          	sw	zero,260(a3) # 40000104 <__StackTop+0x1fffc104>
void wdt_enble(FunctionalState state)
{
    if(state == ENABLE) {
        SYS_CTRL->WDT_CFG |= SYS_CTRL_WDT_CFG_WDT_EN_Msk;  ///< Enable WDT operation
    } else {
        SYS_CTRL->WDT_CFG &= ~SYS_CTRL_WDT_CFG_WDT_EN_Msk; ///< Stop WDT (safe mode)
100025ce:	1046c783          	lbu	a5,260(a3)
    SYS_CTRL->WDT_SET = wdt_period;  ///< Write to WDT_SET register:
100025d2:	5721                	li	a4,-24
		.mode = WDT_RESET_MODE,	//mode: WDT_INT_MODE 인터럽트 모드로 설정
		.period_ms = WDT_TIME_MS		//period_ms: 타임아웃 2000 ms
	};
    // 전달한 설정 파라미터로 워치독 초기화
    wdt_init(&cfg);
	log_printf("dev_wdt_init\n");
100025d4:	10005537          	lui	a0,0x10005
        SYS_CTRL->WDT_CFG &= ~SYS_CTRL_WDT_CFG_WDT_EN_Msk; ///< Stop WDT (safe mode)
100025d8:	0fe7f793          	andi	a5,a5,254
100025dc:	10f68223          	sb	a5,260(a3)
    SYS_CTRL->WDT_SET = wdt_period;  ///< Write to WDT_SET register:
100025e0:	10e68023          	sb	a4,256(a3)
 * - ISR must feed WDT to prevent eventual reset
 */
void wdt_set_mode(ENUM_WDT_MODE mode)
{
    if(mode == WDT_RESET_MODE) {
        SYS_CTRL->WDT_CFG &= ~SYS_CTRL_WDT_CFG_WDT_INT_EN_Msk;  ///< Direct reset on timeout
100025e4:	1046c783          	lbu	a5,260(a3)
100025e8:	60450513          	addi	a0,a0,1540 # 10005604 <k_bq2+0x25c>
100025ec:	0fd7f793          	andi	a5,a5,253
100025f0:	10f68223          	sb	a5,260(a3)
        SYS_CTRL->WDT_CFG |= SYS_CTRL_WDT_CFG_WDT_EN_Msk;  ///< Enable WDT operation
100025f4:	1046c783          	lbu	a5,260(a3)
100025f8:	8fc1                	or	a5,a5,s0
100025fa:	10f68223          	sb	a5,260(a3)
100025fe:	808ff0ef          	jal	10001606 <log_printf>
    SYS_CTRL->WDT_SET = wdt_period;  ///< Write to WDT_SET register:
10002602:	400006b7          	lui	a3,0x40000
10002606:	5721                	li	a4,-24
10002608:	10e68023          	sb	a4,256(a3) # 40000100 <__StackTop+0x1fffc100>
    lamp_seq_start(SEQ_BOOT, 1);    /* → 30 % → 점등 → 소등 → 대기 */
1000260c:	85a2                	mv	a1,s0
1000260e:	8522                	mv	a0,s0
10002610:	f64fe0ef          	jal	10000d74 <lamp_seq_start>
    app_init();
#if (DIAG_LOG)
    log_printf("group:%d sens:%d standby:%d on:%d hold_ms:%d\n",
10002614:	4c9c                	lw	a5,24(s1)
10002616:	0124c703          	lbu	a4,18(s1)
1000261a:	0134c683          	lbu	a3,19(s1)
1000261e:	48d0                	lw	a2,20(s1)
10002620:	0224c583          	lbu	a1,34(s1)
10002624:	10005537          	lui	a0,0x10005
10002628:	61450513          	addi	a0,a0,1556 # 10005614 <k_bq2+0x26c>
1000262c:	fdbfe0ef          	jal	10001606 <log_printf>
               cfg.group, cfg.sens, cfg.standby_pct, cfg.on_pct, cfg.hold_ms);
#endif

    uint8_t id = 0;
    dev_sim_i2c_read_reg(0x60, &id);
10002630:	102c                	addi	a1,sp,40
10002632:	06000513          	li	a0,96
    uint8_t id = 0;
10002636:	02010423          	sb	zero,40(sp)
    dev_sim_i2c_read_reg(0x60, &id);
1000263a:	d42ff0ef          	jal	10001b7c <dev_sim_i2c_read_reg>
    log_printf("data1:%d\n", id);   /* 정상이면 51 */
1000263e:	02814583          	lbu	a1,40(sp)
10002642:	10005537          	lui	a0,0x10005
10002646:	64450513          	addi	a0,a0,1604 # 10005644 <k_bq2+0x29c>
1000264a:	fbdfe0ef          	jal	10001606 <log_printf>

    while (1) {
        hal_clock_time_run();
1000264e:	a48fe0ef          	jal	10000896 <hal_clock_time_run>

void remote_task(void)
{
    ir_press_t ev;

    if (locked && ELAPSED(lock_t, MS2US(IR_LOCK_MS))) locked = 0;
10002652:	3b84c783          	lbu	a5,952(s1)
10002656:	cf89                	beqz	a5,10002670 <main+0x71a>
10002658:	3bc4a783          	lw	a5,956(s1)
1000265c:	4498                	lw	a4,8(s1)
1000265e:	8f1d                	sub	a4,a4,a5
10002660:	004c57b7          	lui	a5,0x4c5
10002664:	b3f78793          	addi	a5,a5,-1217 # 4c4b3f <__ROM_SIZE+0x484b3f>
10002668:	00e7f463          	bgeu	a5,a4,10002670 <main+0x71a>
1000266c:	3a048c23          	sb	zero,952(s1)
    if (grp_win && ELAPSED(grp_win_t, MS2US(GROUP_WINDOW_MS))) grp_win = 0;
10002670:	0304c783          	lbu	a5,48(s1)
10002674:	cf89                	beqz	a5,1000268e <main+0x738>
10002676:	4044a783          	lw	a5,1028(s1)
1000267a:	4498                	lw	a4,8(s1)
1000267c:	8f1d                	sub	a4,a4,a5
1000267e:	004c57b7          	lui	a5,0x4c5
10002682:	b3f78793          	addi	a5,a5,-1217 # 4c4b3f <__ROM_SIZE+0x484b3f>
10002686:	00e7f463          	bgeu	a5,a4,1000268e <main+0x738>
1000268a:	02048823          	sb	zero,48(s1)
    if (echo_valid && ELAPSED(echo_t, ECHO_US)) echo_valid = 0;
1000268e:	0444c783          	lbu	a5,68(s1)
10002692:	cf89                	beqz	a5,100026ac <main+0x756>
10002694:	4004a783          	lw	a5,1024(s1)
10002698:	4498                	lw	a4,8(s1)
1000269a:	8f1d                	sub	a4,a4,a5
1000269c:	000f47b7          	lui	a5,0xf4
100026a0:	23f78793          	addi	a5,a5,575 # f423f <__ROM_SIZE+0xb423f>
100026a4:	00e7f463          	bgeu	a5,a4,100026ac <main+0x756>
100026a8:	04048223          	sb	zero,68(s1)
}

uint8_t ir_take_press(ir_press_t *p)
{
    if (press_rd == press_wr) return 0;
100026ac:	2fd4c683          	lbu	a3,765(s1)
100026b0:	2fc4c783          	lbu	a5,764(s1)

    while (ir_take_press(&ev)) {                        /* 새 누름 */
        if (pr.active && !pr.sent) dispatch(PRESS_SHORT);       /* 이전 키는 0.8 s 전에 뗀 것 */
100026b4:	0344c703          	lbu	a4,52(s1)
100026b8:	10f68663          	beq	a3,a5,100027c4 <main+0x86e>
    *p = press_q[press_rd];
100026bc:	2fd4c783          	lbu	a5,765(s1)
100026c0:	078e                	slli	a5,a5,0x3
100026c2:	97a6                	add	a5,a5,s1
100026c4:	3007a403          	lw	s0,768(a5)
100026c8:	3047a683          	lw	a3,772(a5)
    press_rd = (uint8_t)((press_rd + 1U) % PRESS_Q);
100026cc:	2fd4c783          	lbu	a5,765(s1)
100026d0:	0785                	addi	a5,a5,1
100026d2:	8b8d                	andi	a5,a5,3
100026d4:	2ef48ea3          	sb	a5,765(s1)
100026d8:	cb09                	beqz	a4,100026ea <main+0x794>
100026da:	0354c783          	lbu	a5,53(s1)
100026de:	e791                	bnez	a5,100026ea <main+0x794>
100026e0:	4505                	li	a0,1
100026e2:	c236                	sw	a3,4(sp)
100026e4:	98cff0ef          	jal	10001870 <dispatch>
100026e8:	4692                	lw	a3,4(sp)
        pr.active = 0;
        if (locked) continue;                           /* 0x1E 뒤 5 s 는 누름 전체를 무시 */
100026ea:	3b84c783          	lbu	a5,952(s1)
        pr.active = 0;
100026ee:	02048a23          	sb	zero,52(s1)
        if (locked) continue;                           /* 0x1E 뒤 5 s 는 누름 전체를 무시 */
100026f2:	ffcd                	bnez	a5,100026ac <main+0x756>
        pr.active = 1;
        pr.sent = pr.long_sent = pr.long_ack_done = 0;
        pr.held = 1;
        pr.code = ev.code;
        pr.key = (uint8_t)(ev.code >> 16);
100026f4:	01045513          	srli	a0,s0,0x10
        pr.active = 1;
100026f8:	4705                	li	a4,1
        pr.key = (uint8_t)(ev.code >> 16);
100026fa:	0ff57513          	zext.b	a0,a0
        pr.active = 1;
100026fe:	02e49a23          	sh	a4,52(s1)
        pr.held = 1;
10002702:	02e48b23          	sb	a4,54(s1)
    if (key >= 0x18U && key <= 0x1DU) return 0;
10002706:	fe850713          	addi	a4,a0,-24
        pr.t0 = ev.t0;
1000270a:	c0b4                	sw	a3,64(s1)
        pr.sent = pr.long_sent = pr.long_ack_done = 0;
1000270c:	02049c23          	sh	zero,56(s1)
        pr.code = ev.code;
10002710:	dcc0                	sw	s0,60(s1)
        pr.key = (uint8_t)(ev.code >> 16);
10002712:	02a48d23          	sb	a0,58(s1)
    if (key >= 0x18U && key <= 0x1DU) return 0;
10002716:	0ff77713          	zext.b	a4,a4
1000271a:	4695                	li	a3,5
1000271c:	00e6fd63          	bgeu	a3,a4,10002736 <main+0x7e0>
    if (is_brightness_key(key)) return 0;
10002720:	01a57713          	andi	a4,a0,26
10002724:	4689                	li	a3,2
10002726:	00d70863          	beq	a4,a3,10002736 <main+0x7e0>
    if (grp_ext_match(key)) return 0;                   /* 결과(확장 / 길게)는 뗀 뒤에 알 수 있음 */
1000272a:	a11fd0ef          	jal	1000013a <grp_ext_match>
1000272e:	00154793          	xori	a5,a0,1
10002732:	0ff7f793          	zext.b	a5,a5
void lamp_led_remote(void) { ir_flag = 1;  ir_t = NOW(); }
10002736:	4705                	li	a4,1
10002738:	3ee48da3          	sb	a4,1019(s1)
1000273c:	4498                	lw	a4,8(s1)
        pr.press_ack = key_has_press_ack(pr.key);
1000273e:	02f48ba3          	sb	a5,55(s1)
10002742:	3ee4ae23          	sw	a4,1020(s1)
        lamp_led_remote();
        if (pr.press_ack) lamp_seq_start(SEQ_ACK, 0);   /* 입력 성공 표시 */
10002746:	d3bd                	beqz	a5,100026ac <main+0x756>
10002748:	4581                	li	a1,0
1000274a:	4509                	li	a0,2
1000274c:	e28fe0ef          	jal	10000d74 <lamp_seq_start>
10002750:	bfb1                	j	100026ac <main+0x756>
	RESET_UART(uart_id);
10002752:	5792                	lw	a5,36(sp)
10002754:	0785                	addi	a5,a5,1
10002756:	d23e                	sw	a5,36(sp)
10002758:	837ff06f          	j	10001f8e <main+0x38>
        return 24000000;
1000275c:	016e3737          	lui	a4,0x16e3
10002760:	60070713          	addi	a4,a4,1536 # 16e3600 <__ROM_SIZE+0x16a3600>
10002764:	84dff06f          	j	10001fb0 <main+0x5a>
    cfg.mode        = MODE_SENSOR;
10002768:	1464c7b7          	lui	a5,0x1464c
1000276c:	0785                	addi	a5,a5,1 # 1464c001 <__etext+0x46468a9>
1000276e:	c89c                	sw	a5,16(s1)
    cfg.sens        = SENS_FACTORY;
10002770:	67a5                	lui	a5,0x9
10002772:	8b878793          	addi	a5,a5,-1864 # 88b8 <dev_radar.c.b120970f+0x36f>
10002776:	c8dc                	sw	a5,20(s1)
    cfg.hold_ms     = FACTORY_HOLD_S * 1000U;
10002778:	6791                	lui	a5,0x4
1000277a:	a9878793          	addi	a5,a5,-1384 # 3a98 <__STACK_SIZE+0x3798>
1000277e:	cc9c                	sw	a5,24(s1)
    cfg.standby_ms  = (STANDBY_TIME_S < 0) ? STANDBY_FOREVER : (uint32_t)STANDBY_TIME_S * 1000U;
10002780:	57fd                	li	a5,-1
10002782:	ccdc                	sw	a5,28(s1)
    cfg.lux_mv      = LUX_FIRST_BOOT;
10002784:	64ff07b7          	lui	a5,0x64ff0
10002788:	d09c                	sw	a5,32(s1)
        saved_valid = 0;
1000278a:	3a048123          	sb	zero,930(s1)
        settings_save();
1000278e:	953fe0ef          	jal	100010e0 <settings_save>
10002792:	be31                	j	100022ae <main+0x358>
        uint32_t d = (to >= from) ? from + (to - from) * i / steps : from - (from - to) * i / steps;
10002794:	02a7d533          	divu	a0,a5,a0
10002798:	12c00313          	li	t1,300
1000279c:	40a30533          	sub	a0,t1,a0
100027a0:	b6e1                	j	10002368 <main+0x412>
100027a2:	c23a                	sw	a4,4(sp)
    if (!is_gpadc_ilde()) return 0;
100027a4:	69e020ef          	jal	10004e42 <is_gpadc_ilde>
100027a8:	4712                	lw	a4,4(sp)
100027aa:	dd65                	beqz	a0,100027a2 <main+0x84c>
    *mv = gpadc_get_sample(RADAR_ADC_CHANNEL);
100027ac:	4505                	li	a0,1
100027ae:	c63a                	sw	a4,12(sp)
100027b0:	926fe0ef          	jal	100008d6 <gpadc_get_sample>
100027b4:	c22a                	sw	a0,4(sp)
    set_gpadc_idle();
100027b6:	69c020ef          	jal	10004e52 <set_gpadc_idle>
        if (adc_read(&mv)) { sum += mv; n++; }
100027ba:	4512                	lw	a0,4(sp)
100027bc:	4732                	lw	a4,12(sp)
100027be:	942a                	add	s0,s0,a0
100027c0:	0705                	addi	a4,a4,1
100027c2:	bb99                	j	10002518 <main+0x5c2>
    }

    if (!pr.active) return;
100027c4:	20001337          	lui	t1,0x20001
100027c8:	7e030313          	addi	t1,t1,2016 # 200017e0 <state>
100027cc:	10070063          	beqz	a4,100028cc <main+0x976>

    if (pr.held) {
100027d0:	0364c783          	lbu	a5,54(s1)
100027d4:	cbd9                	beqz	a5,1000286a <main+0x914>
    return 1;
}

uint8_t ir_key_held(void)
{
    uint32_t edge = last_edge;          /* 타이머보다 먼저 읽어야 함 (사이에 인터럽트가 와도 음수가 안 됨) */
100027d6:	3204a403          	lw	s0,800(s1)
    return !foreign && (uint32_t)(ir_now() - edge) < IR_RELEASE_US;
100027da:	2f44c783          	lbu	a5,756(s1)
100027de:	46079163          	bnez	a5,10002c40 <main+0xcea>
100027e2:	0fffe097          	auipc	ra,0xfffe
100027e6:	d5a080e7          	jalr	-678(ra) # 2000053c <ir_now>
100027ea:	67f5                	lui	a5,0x1d
100027ec:	20001737          	lui	a4,0x20001
100027f0:	8d01                	sub	a0,a0,s0
100027f2:	4bf78793          	addi	a5,a5,1215 # 1d4bf <hal_clock.c.3991232a+0x4697>
100027f6:	7e070313          	addi	t1,a4,2016 # 200017e0 <state>
100027fa:	44a7e363          	bltu	a5,a0,10002c40 <main+0xcea>
        /* 시각 순서 : held(마지막 엣지)를 먼저 읽고 지금 시각을 읽음 */
        uint8_t  held = ir_key_held();
        uint32_t dur = (held ? ir_now() : ir_last_edge()) - pr.t0;
100027fe:	0fffe097          	auipc	ra,0xfffe
10002802:	d3e080e7          	jalr	-706(ra) # 2000053c <ir_now>
10002806:	40bc                	lw	a5,64(s1)
10002808:	20001737          	lui	a4,0x20001
1000280c:	842a                	mv	s0,a0
1000280e:	4685                	li	a3,1
10002810:	7e070313          	addi	t1,a4,2016 # 200017e0 <state>
        if (!held) pr.held = 0;
        /* 선택 창 5 s 는 길게 누른 키에서 손을 뗀 때부터 셈 */
        if (grp_win && pr.long_sent && grp_ext_add(pr.key) == 4U) grp_win_t = NOW();
10002814:	0304c703          	lbu	a4,48(s1)
10002818:	c715                	beqz	a4,10002844 <main+0x8ee>
1000281a:	0384c703          	lbu	a4,56(s1)
1000281e:	c31d                	beqz	a4,10002844 <main+0x8ee>
10002820:	03a4c503          	lbu	a0,58(s1)
10002824:	c636                	sw	a3,12(sp)
10002826:	c23e                	sw	a5,4(sp)
10002828:	8edfd0ef          	jal	10000114 <grp_ext_add>
1000282c:	20001637          	lui	a2,0x20001
10002830:	4711                	li	a4,4
10002832:	4792                	lw	a5,4(sp)
10002834:	46b2                	lw	a3,12(sp)
10002836:	7e060313          	addi	t1,a2,2016 # 200017e0 <state>
1000283a:	00e51563          	bne	a0,a4,10002844 <main+0x8ee>
1000283e:	4498                	lw	a4,8(s1)
10002840:	40e4a223          	sw	a4,1028(s1)
        if (!pr.sent) {
10002844:	0354c703          	lbu	a4,53(s1)
10002848:	e30d                	bnez	a4,1000286a <main+0x914>
        uint32_t dur = (held ? ir_now() : ir_last_edge()) - pr.t0;
1000284a:	8c1d                	sub	s0,s0,a5
            if (dur > MS2US(IR_LONG_MS))  dispatch(PRESS_LONG);     /* 누르는 중 0.8 s */
1000284c:	000c37b7          	lui	a5,0xc3
10002850:	50078793          	addi	a5,a5,1280 # c3500 <__ROM_SIZE+0x83500>
10002854:	4509                	li	a0,2
10002856:	0087e463          	bltu	a5,s0,1000285e <main+0x908>
            else if (!held)               dispatch(PRESS_SHORT);
1000285a:	ea81                	bnez	a3,1000286a <main+0x914>
1000285c:	4505                	li	a0,1
1000285e:	812ff0ef          	jal	10001870 <dispatch>
10002862:	200017b7          	lui	a5,0x20001
10002866:	7e078313          	addi	t1,a5,2016 # 200017e0 <state>
        }
    }

    /* 길게 성공 표시 : 누른 지 1.75 s (그 전에 뗐어도 길게였으면 앞 표시가 끝난 뒤) */
    if (!pr.long_ack_done && !lamp_seq_running() &&
1000286a:	0394c783          	lbu	a5,57(s1)
        (pr.held ? (uint32_t)(ir_now() - pr.t0) >= MS2US(LONG_ACK_MS) : pr.long_sent)) {
1000286e:	0364c403          	lbu	s0,54(s1)
    if (!pr.long_ack_done && !lamp_seq_running() &&
10002872:	e3a9                	bnez	a5,100028b4 <main+0x95e>
10002874:	54dc                	lw	a5,44(s1)
10002876:	ef9d                	bnez	a5,100028b4 <main+0x95e>
10002878:	3c040b63          	beqz	s0,10002c4e <main+0xcf8>
        (pr.held ? (uint32_t)(ir_now() - pr.t0) >= MS2US(LONG_ACK_MS) : pr.long_sent)) {
1000287c:	0fffe097          	auipc	ra,0xfffe
10002880:	cc0080e7          	jalr	-832(ra) # 2000053c <ir_now>
10002884:	40bc                	lw	a5,64(s1)
10002886:	8d1d                	sub	a0,a0,a5
    if (!pr.long_ack_done && !lamp_seq_running() &&
10002888:	001ab7b7          	lui	a5,0x1ab
1000288c:	3ef78793          	addi	a5,a5,1007 # 1ab3ef <__ROM_SIZE+0x16b3ef>
10002890:	00a7b533          	sltu	a0,a5,a0
10002894:	200017b7          	lui	a5,0x20001
10002898:	7e078313          	addi	t1,a5,2016 # 200017e0 <state>
1000289c:	cd01                	beqz	a0,100028b4 <main+0x95e>
        pr.long_ack_done = 1;
1000289e:	4785                	li	a5,1
        lamp_seq_start(SEQ_ACK, 0);
100028a0:	4581                	li	a1,0
100028a2:	4509                	li	a0,2
        pr.long_ack_done = 1;
100028a4:	02f30ca3          	sb	a5,57(t1)
        lamp_seq_start(SEQ_ACK, 0);
100028a8:	cccfe0ef          	jal	10000d74 <lamp_seq_start>
100028ac:	200017b7          	lui	a5,0x20001
100028b0:	7e078313          	addi	t1,a5,2016 # 200017e0 <state>
    }

    if (!pr.held && pr.sent && (pr.long_ack_done || !pr.long_sent))
100028b4:	ec01                	bnez	s0,100028cc <main+0x976>
100028b6:	0354c783          	lbu	a5,53(s1)
100028ba:	cb89                	beqz	a5,100028cc <main+0x976>
100028bc:	0394c783          	lbu	a5,57(s1)
100028c0:	e781                	bnez	a5,100028c8 <main+0x972>
100028c2:	0384c783          	lbu	a5,56(s1)
100028c6:	e399                	bnez	a5,100028cc <main+0x976>
        pr.active = 0;
100028c8:	02030a23          	sb	zero,52(t1)
}

void ir_log_task(void)
{
    uint32_t r = rejected;
100028cc:	2f84a583          	lw	a1,760(s1)
    if (r) {
100028d0:	c989                	beqz	a1,100028e2 <main+0x98c>
        rejected = 0;
        log_printf("IR ignore:%x\n", r);
100028d2:	10005537          	lui	a0,0x10005
100028d6:	65050513          	addi	a0,a0,1616 # 10005650 <k_bq2+0x2a8>
        rejected = 0;
100028da:	2e04ac23          	sw	zero,760(s1)
        log_printf("IR ignore:%x\n", r);
100028de:	d29fe0ef          	jal	10001606 <log_printf>
}

void group_task(void)
{
    while (rxq_rd != rxq_wr) {
100028e2:	4844c703          	lbu	a4,1156(s1)
100028e6:	4ec4c783          	lbu	a5,1260(s1)
100028ea:	36f71763          	bne	a4,a5,10002c58 <main+0xd02>
        rx_msg_t m = rxq[rxq_rd];
        rxq_rd = (uint8_t)((rxq_rd + 1U) % RXQ_NUM);
        rx_handle(&m);
    }
    resend_task(&rs_ir, tx_ir, 20);
100028ee:	200027b7          	lui	a5,0x20002
100028f2:	bb478593          	addi	a1,a5,-1100 # 20001bb4 <tx_ir>
100028f6:	47a2                	lw	a5,8(sp)
100028f8:	4651                	li	a2,20
100028fa:	05478513          	addi	a0,a5,84
100028fe:	bc7fe0ef          	jal	100014c4 <resend_task>
    if (!rs_ir.active)                              /* 감지 재전송은 리모컨 재전송이 끝난 뒤 */
10002902:	47a2                	lw	a5,8(sp)
10002904:	20001737          	lui	a4,0x20001
10002908:	7e070313          	addi	t1,a4,2016 # 200017e0 <state>
1000290c:	0547c783          	lbu	a5,84(a5)
10002910:	e385                	bnez	a5,10002930 <main+0x9da>
        resend_task(&rs_motion, tx_motion, 40);
10002912:	200027b7          	lui	a5,0x20002
10002916:	bf878593          	addi	a1,a5,-1032 # 20001bf8 <tx_motion>
1000291a:	47a2                	lw	a5,8(sp)
1000291c:	02800613          	li	a2,40
10002920:	05c78513          	addi	a0,a5,92
10002924:	ba1fe0ef          	jal	100014c4 <resend_task>
10002928:	200017b7          	lui	a5,0x20001
1000292c:	7e078313          	addi	t1,a5,2016 # 200017e0 <state>
    if (!sync_tx.active) return;
10002930:	2cc4c783          	lbu	a5,716(s1)
10002934:	cb89                	beqz	a5,10002946 <main+0x9f0>
    if (cfg.group == GROUP_NONE) { sync_tx.active = 0; return; }
10002936:	0224c703          	lbu	a4,34(s1)
1000293a:	0ff00793          	li	a5,255
1000293e:	72f71363          	bne	a4,a5,10003064 <main+0x110e>
10002942:	2c048623          	sb	zero,716(s1)
    sync_task();

    rf_private2g4_rx_start(rf_cfg.channel);         /* ★ 수신 다시 켜기 */
10002946:	47a2                	lw	a5,8(sp)
10002948:	0087d503          	lhu	a0,8(a5)
1000294c:	49e020ef          	jal	10004dea <rf_private2g4_rx_start>
    while (hist_cnt && ELAPSED(hist[hist_head].t, HISTORY_TTL_US)) hist_pop();
10002950:	200017b7          	lui	a5,0x20001
10002954:	7e078313          	addi	t1,a5,2016 # 200017e0 <state>
10002958:	04734783          	lbu	a5,71(t1)
1000295c:	cf99                	beqz	a5,1000297a <main+0xa24>
1000295e:	04834783          	lbu	a5,72(t1)
10002962:	00832703          	lw	a4,8(t1)
10002966:	078e                	slli	a5,a5,0x3
10002968:	979a                	add	a5,a5,t1
1000296a:	47fc                	lw	a5,76(a5)
1000296c:	8f1d                	sub	a4,a4,a5
1000296e:	002dc7b7          	lui	a5,0x2dc
10002972:	6bf78793          	addi	a5,a5,1727 # 2dc6bf <__ROM_SIZE+0x29c6bf>
10002976:	00e7ece3          	bltu	a5,a4,1000318e <main+0x1238>
    if (lamp_motion_allowed()) lamp_on_by_motion();     /* 순차 꺼짐 / 번호 없음 → 바로 */
}

void chase_task(void)
{
    if (on_pending && (int32_t)(NOW() - on_due) >= 0) {
1000297a:	3c934783          	lbu	a5,969(t1)
1000297e:	cf85                	beqz	a5,100029b6 <main+0xa60>
10002980:	00832783          	lw	a5,8(t1)
10002984:	4e832703          	lw	a4,1256(t1)
10002988:	8f99                	sub	a5,a5,a4
1000298a:	0207c663          	bltz	a5,100029b6 <main+0xa60>
        on_pending = 0;
1000298e:	3c0304a3          	sb	zero,969(t1)
        if (lamp_motion_allowed()) lamp_on_by_motion();
10002992:	f32fd0ef          	jal	100000c4 <lamp_motion_allowed>
10002996:	200017b7          	lui	a5,0x20001
1000299a:	7e078313          	addi	t1,a5,2016 # 200017e0 <state>
1000299e:	cd01                	beqz	a0,100029b6 <main+0xa60>
void dev_radar_floor_speed(uint32_t n) { floor_hold = n; }
100029a0:	200007b7          	lui	a5,0x20000
100029a4:	4721                	li	a4,8
100029a6:	0ce7a023          	sw	a4,192(a5) # 200000c0 <floor_hold>
    go_on();
100029aa:	dd7fd0ef          	jal	10000780 <go_on>
100029ae:	200017b7          	lui	a5,0x20001
100029b2:	7e078313          	addi	t1,a5,2016 # 200017e0 <state>
    }
    if (learning) {
100029b6:	3c034783          	lbu	a5,960(t1)
100029ba:	cf99                	beqz	a5,100029d8 <main+0xa82>
100029bc:	00832703          	lw	a4,8(t1)
        uint8_t det;
        if (ELAPSED(learn_t0, MS2US(CHASE_LEARN_MS))) { learning = 0; return; }
100029c0:	3c432683          	lw	a3,964(t1)
100029c4:	072717b7          	lui	a5,0x7271
100029c8:	dff78793          	addi	a5,a5,-513 # 7270dff <__ROM_SIZE+0x7230dff>
100029cc:	40d706b3          	sub	a3,a4,a3
100029d0:	7cd7f363          	bgeu	a5,a3,10003196 <main+0x1240>
100029d4:	3c030023          	sb	zero,960(t1)
    }
}

void lamp_task(void)
{
    if (blank && ELAPSED(blank_t0, BLANK_US)) blank = 0;
100029d8:	02434783          	lbu	a5,36(t1)
100029dc:	cf91                	beqz	a5,100029f8 <main+0xaa2>
100029de:	36832783          	lw	a5,872(t1)
100029e2:	00832703          	lw	a4,8(t1)
100029e6:	8f1d                	sub	a4,a4,a5
100029e8:	001e87b7          	lui	a5,0x1e8
100029ec:	47f78793          	addi	a5,a5,1151 # 1e847f <__ROM_SIZE+0x1a847f>
100029f0:	00e7f463          	bgeu	a5,a4,100029f8 <main+0xaa2>
100029f4:	02030223          	sb	zero,36(t1)

    switch (state) {
100029f8:	00032703          	lw	a4,0(t1)
100029fc:	478d                	li	a5,3
100029fe:	0af701e3          	beq	a4,a5,100032a0 <main+0x134a>
10002a02:	4791                	li	a5,4
10002a04:	7ef70263          	beq	a4,a5,100031e8 <main+0x1292>
10002a08:	4789                	li	a5,2
10002a0a:	06f70be3          	beq	a4,a5,10003280 <main+0x132a>
    if (!fading || !ELAPSED(fade_t, FADE_TICK_US)) return;
10002a0e:	35934783          	lbu	a5,857(t1)
10002a12:	c7ad                	beqz	a5,10002a7c <main+0xb26>
10002a14:	00832683          	lw	a3,8(t1)
10002a18:	36432703          	lw	a4,868(t1)
10002a1c:	6789                	lui	a5,0x2
10002a1e:	70f78793          	addi	a5,a5,1807 # 270f <__STACK_SIZE+0x240f>
10002a22:	40e68733          	sub	a4,a3,a4
10002a26:	04e7fb63          	bgeu	a5,a4,10002a7c <main+0xb26>
    if (cur_duty < tgt_duty)
10002a2a:	36032783          	lw	a5,864(t1)
10002a2e:	35c32603          	lw	a2,860(t1)
    fade_t = NOW();
10002a32:	36d32223          	sw	a3,868(t1)
    if (cur_duty < tgt_duty)
10002a36:	08c7fce3          	bgeu	a5,a2,100032ce <main+0x1378>
        cur_duty = (tgt_duty - cur_duty > FADE_UP_STEP) ? cur_duty + FADE_UP_STEP : tgt_duty;
10002a3a:	40f60733          	sub	a4,a2,a5
10002a3e:	03c00693          	li	a3,60
10002a42:	8432                	mv	s0,a2
10002a44:	00e6f463          	bgeu	a3,a4,10002a4c <main+0xaf6>
10002a48:	00d78433          	add	s0,a5,a3
    if (duty > LIGHT_FULL) duty = LIGHT_FULL;
10002a4c:	6785                	lui	a5,0x1
10002a4e:	36832023          	sw	s0,864(t1)
10002a52:	bb878793          	addi	a5,a5,-1096 # bb8 <__STACK_SIZE+0x8b8>
10002a56:	85a2                	mv	a1,s0
10002a58:	0087f363          	bgeu	a5,s0,10002a5e <main+0xb08>
10002a5c:	85be                	mv	a1,a5
    pwm_duty_set(light_pwm.pwm_CH, (uint16_t)duty);
10002a5e:	05c2                	slli	a1,a1,0x10
10002a60:	81c1                	srli	a1,a1,0x10
10002a62:	4511                	li	a0,4
10002a64:	c232                	sw	a2,4(sp)
10002a66:	c1ffd0ef          	jal	10000684 <pwm_duty_set>
    if (cur_duty == tgt_duty) fading = 0;
10002a6a:	4612                	lw	a2,4(sp)
10002a6c:	200017b7          	lui	a5,0x20001
10002a70:	7e078313          	addi	t1,a5,2016 # 200017e0 <state>
10002a74:	00861463          	bne	a2,s0,10002a7c <main+0xb26>
10002a78:	34030ca3          	sb	zero,857(t1)
    if (det_flag && ELAPSED(det_t, 1000000U)) det_flag = 0;
10002a7c:	40834783          	lbu	a5,1032(t1)
10002a80:	cf91                	beqz	a5,10002a9c <main+0xb46>
10002a82:	40c32703          	lw	a4,1036(t1)
10002a86:	00832683          	lw	a3,8(t1)
10002a8a:	8e99                	sub	a3,a3,a4
10002a8c:	000f4737          	lui	a4,0xf4
10002a90:	23f70713          	addi	a4,a4,575 # f423f <__ROM_SIZE+0xb423f>
10002a94:	00d77563          	bgeu	a4,a3,10002a9e <main+0xb48>
10002a98:	40030423          	sb	zero,1032(t1)
        cur_duty = (cur_duty - tgt_duty > FADE_DOWN_STEP) ? cur_duty - FADE_DOWN_STEP : tgt_duty;
10002a9c:	4781                	li	a5,0
    if (ir_flag && ELAPSED(ir_t, MS2US(LED_IR_MS))) ir_flag = 0;
10002a9e:	3fb34703          	lbu	a4,1019(t1)
10002aa2:	cf11                	beqz	a4,10002abe <main+0xb68>
10002aa4:	3fc32703          	lw	a4,1020(t1)
10002aa8:	00832683          	lw	a3,8(t1)
10002aac:	8e99                	sub	a3,a3,a4
10002aae:	00031737          	lui	a4,0x31
10002ab2:	d3f70713          	addi	a4,a4,-705 # 30d3f <hal_clock.c.3991232a+0x17f17>
10002ab6:	00d77463          	bgeu	a4,a3,10002abe <main+0xb68>
10002aba:	3e030da3          	sb	zero,1019(t1)
uint8_t lamp_motion_recent(uint32_t within_ms) { return det_flag && !ELAPSED(det_t, MS2US(within_ms)); }
10002abe:	cf89                	beqz	a5,10002ad8 <main+0xb82>
10002ac0:	40c32783          	lw	a5,1036(t1)
10002ac4:	00832683          	lw	a3,8(t1)
10002ac8:	00049737          	lui	a4,0x49
10002acc:	3df70713          	addi	a4,a4,991 # 493df <__ROM_SIZE+0x93df>
10002ad0:	8e9d                	sub	a3,a3,a5
    uint8_t on = lamp_motion_recent(LED_DET_HOLD_MS) || ir_flag;
10002ad2:	4785                	li	a5,1
uint8_t lamp_motion_recent(uint32_t within_ms) { return det_flag && !ELAPSED(det_t, MS2US(within_ms)); }
10002ad4:	00d77663          	bgeu	a4,a3,10002ae0 <main+0xb8a>
    uint8_t on = lamp_motion_recent(LED_DET_HOLD_MS) || ir_flag;
10002ad8:	3fb34783          	lbu	a5,1019(t1)
10002adc:	00f037b3          	snez	a5,a5
    if (on != led_on) {
10002ae0:	4ed34683          	lbu	a3,1261(t1)
    uint8_t on = lamp_motion_recent(LED_DET_HOLD_MS) || ir_flag;
10002ae4:	0ff7f713          	zext.b	a4,a5
    if (on != led_on) {
10002ae8:	00f68d63          	beq	a3,a5,10002b02 <main+0xbac>
        led_on = on;
10002aec:	4ee306a3          	sb	a4,1261(t1)
        gpio_write(1UL << LED_GPIO, (LED_ACTIVE_LOW ? !on : on) ? GPIO_HIGH : GPIO_LOW);
10002af0:	40010737          	lui	a4,0x40010
10002af4:	0741                	addi	a4,a4,16 # 40010010 <__StackTop+0x2000c010>
    GPIO_INOUT->GPIO_O = state ? (GPIO_INOUT->GPIO_O | gpio_bits) : (GPIO_INOUT->GPIO_O & ~gpio_bits);
10002af6:	7e079763          	bnez	a5,100032e4 <main+0x138e>
10002afa:	5b1c                	lw	a5,48(a4)
10002afc:	0807e793          	ori	a5,a5,128
10002b00:	db1c                	sw	a5,48(a4)
    detect_filt_window(cur, energy, noise_floor);
}

void dev_radar_process(void)
{
    if (pause_req) {
10002b02:	35834783          	lbu	a5,856(t1)
10002b06:	7e078463          	beqz	a5,100032ee <main+0x1398>
        pause_req = 0;
        running = 0;
        pause_t = NOW();
10002b0a:	00832783          	lw	a5,8(t1)
        pause_req = 0;
10002b0e:	34030c23          	sb	zero,856(t1)
        running = 0;
10002b12:	46030823          	sb	zero,1136(t1)
        pause_t = NOW();
10002b16:	4ef32823          	sw	a5,1264(t1)
    if (!running && ELAPSED(pause_t, PAUSE_US)) {
        running = 1;
        timer_enable(TIMER1);
    }

    if (fifo_rd == fifo_wr) return;
10002b1a:	4f434703          	lbu	a4,1268(t1)
10002b1e:	200016b7          	lui	a3,0x20001
10002b22:	4f534783          	lbu	a5,1269(t1)
10002b26:	7e068693          	addi	a3,a3,2016 # 200017e0 <state>
10002b2a:	c236                	sw	a3,4(sp)
}
#endif

void detect_task(void)
{
    if (settling && ELAPSED(settle_t, MS2US(DETECT_BOOT_SETTLE_MS))) settling = 0;
10002b2c:	47134383          	lbu	t2,1137(t1)
10002b30:	2cf706e3          	beq	a4,a5,100035fc <main+0x16a6>
    {
        int32_t  x = fifo[fifo_rd];
10002b34:	4f434783          	lbu	a5,1268(t1)
        uint32_t y;
        fifo_rd = (uint8_t)((fifo_rd + 1U) % FIFO_NUM);

        y = (uint32_t)biquad(k_bq2, bq2_state, biquad(k_bq1, bq1_state, x));
10002b38:	10005437          	lui	s0,0x10005
10002b3c:	02c40413          	addi	s0,s0,44 # 1000502c <x100.1>
        int32_t  x = fifo[fifo_rd];
10002b40:	0786                	slli	a5,a5,0x1
10002b42:	979a                	add	a5,a5,t1
10002b44:	4f87d603          	lhu	a2,1272(a5)
        fifo_rd = (uint8_t)((fifo_rd + 1U) % FIFO_NUM);
10002b48:	4f434783          	lbu	a5,1268(t1)
        y = (uint32_t)biquad(k_bq2, bq2_state, biquad(k_bq1, bq1_state, x));
10002b4c:	51830593          	addi	a1,t1,1304
10002b50:	34040513          	addi	a0,s0,832
        fifo_rd = (uint8_t)((fifo_rd + 1U) % FIFO_NUM);
10002b54:	0785                	addi	a5,a5,1
10002b56:	8bbd                	andi	a5,a5,15
10002b58:	c61e                	sw	t2,12(sp)
10002b5a:	4ef30a23          	sb	a5,1268(t1)
        y = (uint32_t)biquad(k_bq2, bq2_state, biquad(k_bq1, bq1_state, x));
10002b5e:	ffcfd0ef          	jal	1000035a <biquad>
10002b62:	200017b7          	lui	a5,0x20001
10002b66:	7e078313          	addi	t1,a5,2016 # 200017e0 <state>
10002b6a:	862a                	mv	a2,a0
10002b6c:	54830593          	addi	a1,t1,1352
10002b70:	37c40513          	addi	a0,s0,892
10002b74:	fe6fd0ef          	jal	1000035a <biquad>
        sum_y += y;
10002b78:	200017b7          	lui	a5,0x20001
10002b7c:	7e078313          	addi	t1,a5,2016 # 200017e0 <state>
10002b80:	46c32783          	lw	a5,1132(t1)
        win_acc += (baseline < y) ? y - baseline : baseline - y;
10002b84:	46832603          	lw	a2,1128(t1)
10002b88:	43b2                	lw	t2,12(sp)
        sum_y += y;
10002b8a:	97aa                	add	a5,a5,a0
10002b8c:	46f32623          	sw	a5,1132(t1)
        win_acc += (baseline < y) ? y - baseline : baseline - y;
10002b90:	40a606b3          	sub	a3,a2,a0
10002b94:	00a67463          	bgeu	a2,a0,10002b9c <main+0xc46>
10002b98:	40c506b3          	sub	a3,a0,a2
10002b9c:	50030593          	addi	a1,t1,1280
10002ba0:	5db8                	lw	a4,120(a1)
10002ba2:	96ba                	add	a3,a3,a4

        if (++win_n >= WINDOW_NUM) window_end();
10002ba4:	5df8                	lw	a4,124(a1)
        win_acc += (baseline < y) ? y - baseline : baseline - y;
10002ba6:	ddb4                	sw	a3,120(a1)
        if (++win_n >= WINDOW_NUM) window_end();
10002ba8:	0705                	addi	a4,a4,1
10002baa:	ddf8                	sw	a4,124(a1)
10002bac:	07f00593          	li	a1,127
10002bb0:	22e5fde3          	bgeu	a1,a4,100035ea <main+0x1694>
    baseline = ((sum_y >> 7) + baseline) >> 1;
10002bb4:	839d                	srli	a5,a5,0x7
10002bb6:	97b2                	add	a5,a5,a2
    uint32_t cur = win_acc, e3 = win_e2, energy;
10002bb8:	58030713          	addi	a4,t1,1408
    baseline = ((sum_y >> 7) + baseline) >> 1;
10002bbc:	8385                	srli	a5,a5,0x1
    uint32_t cur = win_acc, e3 = win_e2, energy;
10002bbe:	430c                	lw	a1,0(a4)
    baseline = ((sum_y >> 7) + baseline) >> 1;
10002bc0:	46f32423          	sw	a5,1128(t1)
    energy = win_e3 + win_e2 + win_e1 + cur;        /* 4 창 합 */
10002bc4:	471c                	lw	a5,8(a4)
10002bc6:	4350                	lw	a2,4(a4)
    if (noise_floor == NF_INIT) {
10002bc8:	20000737          	lui	a4,0x20000
    energy = win_e3 + win_e2 + win_e1 + cur;        /* 4 창 합 */
10002bcc:	97ae                	add	a5,a5,a1
    if (noise_floor == NF_INIT) {
10002bce:	0c070713          	addi	a4,a4,192 # 200000c0 <floor_hold>
    energy = win_e3 + win_e2 + win_e1 + cur;        /* 4 창 합 */
10002bd2:	97b2                	add	a5,a5,a2
    if (noise_floor == NF_INIT) {
10002bd4:	5360                	lw	s0,100(a4)
    energy = win_e3 + win_e2 + win_e1 + cur;        /* 4 창 합 */
10002bd6:	00d782b3          	add	t0,a5,a3
    if (noise_floor == NF_INIT) {
10002bda:	01e857b7          	lui	a5,0x1e85
10002bde:	80078793          	addi	a5,a5,-2048 # 1e84800 <__ROM_SIZE+0x1e44800>
10002be2:	00f41d63          	bne	s0,a5,10002bfc <main+0xca6>
        noise_floor = energy + 3000;
10002be6:	6405                	lui	s0,0x1
10002be8:	bb840413          	addi	s0,s0,-1096 # bb8 <__STACK_SIZE+0x8b8>
        if (noise_floor > NF_FIRST_LIMIT) noise_floor = NF_FIRST_CLAMP;
10002bec:	000257b7          	lui	a5,0x25
        noise_floor = energy + 3000;
10002bf0:	9416                	add	s0,s0,t0
        if (noise_floor > NF_FIRST_LIMIT) noise_floor = NF_FIRST_CLAMP;
10002bf2:	9f078793          	addi	a5,a5,-1552 # 249f0 <hal_clock.c.3991232a+0xbbc8>
10002bf6:	7287e663          	bltu	a5,s0,10003322 <main+0x13cc>
10002bfa:	d360                	sw	s0,100(a4)
    win_e3 = e3;
10002bfc:	58030793          	addi	a5,t1,1408
10002c00:	c78c                	sw	a1,8(a5)
    if (stab_cnt == 0) {
10002c02:	47cc                	lw	a1,12(a5)
    win_e2 = win_e1;
10002c04:	c390                	sw	a2,0(a5)
    win_e1 = cur;
10002c06:	c3d4                	sw	a3,4(a5)
    win_n = 0;
10002c08:	56032e23          	sw	zero,1404(t1)
    sum_y = 0;
10002c0c:	46032623          	sw	zero,1132(t1)
    win_acc = 0;
10002c10:	56032c23          	sw	zero,1400(t1)
    if (stab_cnt == 0) {
10002c14:	e591                	bnez	a1,10002c20 <main+0xcca>
        stab_tol = 1;
10002c16:	4785                	li	a5,1
10002c18:	58f32823          	sw	a5,1424(t1)
        stab_ref = energy;
10002c1c:	58532a23          	sw	t0,1428(t1)
    if (!(stab_ref < energy + stab_tol && energy < stab_tol + stab_ref)) {
10002c20:	59032783          	lw	a5,1424(t1)
10002c24:	59432603          	lw	a2,1428(t1)
10002c28:	00f28533          	add	a0,t0,a5
10002c2c:	00a67563          	bgeu	a2,a0,10002c36 <main+0xce0>
10002c30:	97b2                	add	a5,a5,a2
10002c32:	6ef2ec63          	bltu	t0,a5,1000332a <main+0x13d4>
    stab_cnt = 0;
10002c36:	58032623          	sw	zero,1420(t1)
    stab_sum = 0;
10002c3a:	58032c23          	sw	zero,1432(t1)
}
10002c3e:	af99                	j	10003394 <main+0x143e>
uint32_t ir_last_edge(void) { return last_edge; }
10002c40:	3204a403          	lw	s0,800(s1)
        uint32_t dur = (held ? ir_now() : ir_last_edge()) - pr.t0;
10002c44:	40bc                	lw	a5,64(s1)
        if (!held) pr.held = 0;
10002c46:	02048b23          	sb	zero,54(s1)
10002c4a:	4681                	li	a3,0
10002c4c:	b6e1                	j	10002814 <main+0x8be>
    if (!pr.long_ack_done && !lamp_seq_running() &&
10002c4e:	0384c503          	lbu	a0,56(s1)
10002c52:	00a03533          	snez	a0,a0
10002c56:	b199                	j	1000289c <main+0x946>
        rx_msg_t m = rxq[rxq_rd];
10002c58:	4844c783          	lbu	a5,1156(s1)
10002c5c:	078e                	slli	a5,a5,0x3
10002c5e:	97a6                	add	a5,a5,s1
10002c60:	4887c703          	lbu	a4,1160(a5)
10002c64:	48a7c403          	lbu	s0,1162(a5)
10002c68:	c63a                	sw	a4,12(sp)
10002c6a:	4897c703          	lbu	a4,1161(a5)
10002c6e:	c83a                	sw	a4,16(sp)
10002c70:	48b7c703          	lbu	a4,1163(a5)
10002c74:	ca3a                	sw	a4,20(sp)
10002c76:	48c7d703          	lhu	a4,1164(a5)
10002c7a:	48c7a783          	lw	a5,1164(a5)
10002c7e:	00875693          	srli	a3,a4,0x8
10002c82:	c23e                	sw	a5,4(sp)
        rxq_rd = (uint8_t)((rxq_rd + 1U) % RXQ_NUM);
10002c84:	4844c783          	lbu	a5,1156(s1)
10002c88:	0ff77713          	zext.b	a4,a4
10002c8c:	0722                	slli	a4,a4,0x8
10002c8e:	00d762b3          	or	t0,a4,a3
10002c92:	0785                	addi	a5,a5,1
10002c94:	4731                	li	a4,12
10002c96:	02e7f7b3          	remu	a5,a5,a4
    if (m->group == GROUP_NONE || hist_has(m->type, m->id)) return;
10002c9a:	4732                	lw	a4,12(sp)
10002c9c:	d016                	sw	t0,32(sp)
        rxq_rd = (uint8_t)((rxq_rd + 1U) % RXQ_NUM);
10002c9e:	48f48223          	sb	a5,1156(s1)
    if (m->group == GROUP_NONE || hist_has(m->type, m->id)) return;
10002ca2:	0ff00793          	li	a5,255
10002ca6:	c2f70ee3          	beq	a4,a5,100028e2 <main+0x98c>
static uint8_t hist_has(uint8_t type, uint8_t id) { return (id_map[id] & TYPE_BIT(type)) != 0; }
10002caa:	4742                	lw	a4,16(sp)
10002cac:	00747793          	andi	a5,s0,7
10002cb0:	4385                	li	t2,1
10002cb2:	9726                	add	a4,a4,s1
10002cb4:	1cc74703          	lbu	a4,460(a4)
10002cb8:	00f397b3          	sll	a5,t2,a5
    if (m->group == GROUP_NONE || hist_has(m->type, m->id)) return;
10002cbc:	8ff9                	and	a5,a5,a4
10002cbe:	c20792e3          	bnez	a5,100028e2 <main+0x98c>
    hist_add(m->type, m->id);
10002cc2:	45c2                	lw	a1,16(sp)
10002cc4:	8522                	mv	a0,s0
10002cc6:	d3efd0ef          	jal	10000204 <hist_add>
    log_printf("[%d] RF RX type:%d group:%d id:%d (my group:%d) data:%x\n",
10002cca:	4488                	lw	a0,8(s1)
10002ccc:	3e800593          	li	a1,1000
10002cd0:	4792                	lw	a5,4(sp)
10002cd2:	02b555b3          	divu	a1,a0,a1
10002cd6:	4742                	lw	a4,16(sp)
10002cd8:	46b2                	lw	a3,12(sp)
10002cda:	c03e                	sw	a5,0(sp)
10002cdc:	0224c783          	lbu	a5,34(s1)
10002ce0:	10005537          	lui	a0,0x10005
10002ce4:	8622                	mv	a2,s0
10002ce6:	66050513          	addi	a0,a0,1632 # 10005660 <k_bq2+0x2b8>
10002cea:	91dfe0ef          	jal	10001606 <log_printf>
    p[18] = (uint8_t)(data >> 24);
10002cee:	4792                	lw	a5,4(sp)
    p[20] = (uint8_t)(data >> 8);
10002cf0:	4712                	lw	a4,4(sp)
    if (m->type == PKT_IR) {
10002cf2:	4385                	li	t2,1
    p[18] = (uint8_t)(data >> 24);
10002cf4:	83e1                	srli	a5,a5,0x18
10002cf6:	cc3e                	sw	a5,24(sp)
10002cf8:	4792                	lw	a5,4(sp)
    p[20] = (uint8_t)(data >> 8);
10002cfa:	8321                	srli	a4,a4,0x8
    if (m->type == PKT_IR) {
10002cfc:	5282                	lw	t0,32(sp)
    p[18] = (uint8_t)(data >> 24);
10002cfe:	0187d693          	srli	a3,a5,0x18
    p[19] = (uint8_t)(data >> 16);
10002d02:	83c1                	srli	a5,a5,0x10
10002d04:	ce3e                	sw	a5,28(sp)
10002d06:	01c14783          	lbu	a5,28(sp)
    p[20] = (uint8_t)(data >> 8);
10002d0a:	0ff77713          	zext.b	a4,a4
    if (m->type == PKT_IR) {
10002d0e:	1e741063          	bne	s0,t2,10002eee <main+0xf98>
10002d12:	d03a                	sw	a4,32(sp)
    p[15] = group;
10002d14:	4732                	lw	a4,12(sp)
    p[19] = (uint8_t)(data >> 16);
10002d16:	3ef483a3          	sb	a5,999(s1)
        frame_send(tx_ir);
10002d1a:	3d448513          	addi	a0,s1,980
    p[15] = group;
10002d1e:	3ee481a3          	sb	a4,995(s1)
    p[16] = id;
10002d22:	4742                	lw	a4,16(sp)
    p[19] = (uint8_t)(data >> 16);
10002d24:	c83e                	sw	a5,16(sp)
    p[22] = press;
10002d26:	47d2                	lw	a5,20(sp)
    p[16] = id;
10002d28:	3ee48223          	sb	a4,996(s1)
    p[18] = (uint8_t)(data >> 24);
10002d2c:	3ed48323          	sb	a3,998(s1)
10002d30:	ce36                	sw	a3,28(sp)
    p[20] = (uint8_t)(data >> 8);
10002d32:	3e549423          	sh	t0,1000(s1)
    p[22] = press;
10002d36:	3ef48523          	sb	a5,1002(s1)
    p[17] = type;
10002d3a:	3e8482a3          	sb	s0,997(s1)
        frame_send(tx_ir);
10002d3e:	f60fe0ef          	jal	1000149e <frame_send>
        resend_start(&rs_ir, 20);
10002d42:	47a2                	lw	a5,8(sp)
10002d44:	45d1                	li	a1,20
10002d46:	05478513          	addi	a0,a5,84
10002d4a:	d64fd0ef          	jal	100002ae <resend_start>
        if (cfg.group == m->group)
10002d4e:	0224c583          	lbu	a1,34(s1)
10002d52:	4632                	lw	a2,12(sp)
10002d54:	20001537          	lui	a0,0x20001
10002d58:	47c2                	lw	a5,16(sp)
10002d5a:	46f2                	lw	a3,28(sp)
10002d5c:	5702                	lw	a4,32(sp)
10002d5e:	7e050313          	addi	t1,a0,2016 # 200017e0 <state>
10002d62:	b8c590e3          	bne	a1,a2,100028e2 <main+0x98c>
    if ((code & 0xFFU) != 0x45U || locked) return;
10002d66:	4612                	lw	a2,4(sp)
10002d68:	04500593          	li	a1,69
10002d6c:	0ff67513          	zext.b	a0,a2
10002d70:	b6b519e3          	bne	a0,a1,100028e2 <main+0x98c>
10002d74:	3b84c583          	lbu	a1,952(s1)
10002d78:	b60595e3          	bnez	a1,100028e2 <main+0x98c>
    if (cmd == CMD_CUSTOM) {
10002d7c:	4662                	lw	a2,24(sp)
10002d7e:	05c00593          	li	a1,92
10002d82:	0eb61263          	bne	a2,a1,10002e66 <main+0xf10>
        if (sub == SUB_CLAIM) {                         /* press = 보낸 기기 ID */
10002d86:	468d                	li	a3,3
10002d88:	04d79663          	bne	a5,a3,10002dd4 <main+0xe7e>
    if (!learning || pos == 0U) return;
10002d8c:	3c04c783          	lbu	a5,960(s1)
10002d90:	b40789e3          	beqz	a5,100028e2 <main+0x98c>
10002d94:	b40707e3          	beqz	a4,100028e2 <main+0x98c>
    if (next_pos <= pos) next_pos = (uint8_t)(pos + 1U);
10002d98:	20000437          	lui	s0,0x20000
10002d9c:	0c040413          	addi	s0,s0,192 # 200000c0 <floor_hold>
10002da0:	00444783          	lbu	a5,4(s0)
10002da4:	00f76663          	bltu	a4,a5,10002db0 <main+0xe5a>
10002da8:	00170793          	addi	a5,a4,1
10002dac:	00f40223          	sb	a5,4(s0)
static uint8_t my_pos(void) { return cfg.flags & FL_POS; }
10002db0:	01134783          	lbu	a5,17(t1)
    if (my_pos() == pos && group_my_id() > id) claim(next_pos); /* 번호 충돌 → ID 큰 쪽이 양보 */
10002db4:	8bfd                	andi	a5,a5,31
10002db6:	b2e796e3          	bne	a5,a4,100028e2 <main+0x98c>
10002dba:	d12fd0ef          	jal	100002cc <group_my_id>
10002dbe:	47d2                	lw	a5,20(sp)
10002dc0:	b2a7f1e3          	bgeu	a5,a0,100028e2 <main+0x98c>
10002dc4:	00444503          	lbu	a0,4(s0)
    if (pos > FL_POS) return;                   /* 최대 31 대 */
10002dc8:	47fd                	li	a5,31
10002dca:	b0a7ece3          	bltu	a5,a0,100028e2 <main+0x98c>
10002dce:	ff2fe0ef          	jal	100015c0 <claim.part.0>
10002dd2:	be01                	j	100028e2 <main+0x98c>
        if (sub == SUB_BR_UP || sub == SUB_BR_DN) {
10002dd4:	ffc78713          	addi	a4,a5,-4
10002dd8:	c23a                	sw	a4,4(sp)
10002dda:	00414703          	lbu	a4,4(sp)
10002dde:	04e46363          	bltu	s0,a4,10002e24 <main+0xece>
            if (is_own_echo(sub == SUB_BR_UP ? 0x03 : 0x07, PRESS_SHORT)) return;
10002de2:	4711                	li	a4,4
10002de4:	451d                	li	a0,7
10002de6:	00e79363          	bne	a5,a4,10002dec <main+0xe96>
10002dea:	450d                	li	a0,3
10002dec:	4585                	li	a1,1
10002dee:	b90fd0ef          	jal	1000017e <is_own_echo>
10002df2:	200017b7          	lui	a5,0x20001
10002df6:	7e078313          	addi	t1,a5,2016 # 200017e0 <state>
10002dfa:	ae0514e3          	bnez	a0,100028e2 <main+0x98c>
lamp_state_t lamp_state(void) { return state; }
10002dfe:	00032403          	lw	s0,0(t1)
    sync_tx.active = 0;
10002e02:	2c030623          	sb	zero,716(t1)
    return s == LAMP_SEQ ? LAMP_STANDBY : s;
10002e06:	4791                	li	a5,4
10002e08:	00f41363          	bne	s0,a5,10002e0e <main+0xeb8>
10002e0c:	440d                	li	s0,3
            lamp_seq_abort();
10002e0e:	aeefd0ef          	jal	100000fc <lamp_seq_abort>
            brightness_step(sub == SUB_BR_UP);
10002e12:	4792                	lw	a5,4(sp)
10002e14:	0017b513          	seqz	a0,a5
10002e18:	b4cfe0ef          	jal	10001164 <brightness_step>
        lamp_restore(prev);                             /* 밝기 키 : 표시 없이 */
10002e1c:	8522                	mv	a0,s0
10002e1e:	9ebfd0ef          	jal	10000808 <lamp_restore>
10002e22:	b4c1                	j	100028e2 <main+0x98c>
        } else if (sub == SUB_LEARN || sub == SUB_OFF) {
10002e24:	fff78713          	addi	a4,a5,-1
10002e28:	0ff77713          	zext.b	a4,a4
10002e2c:	4685                	li	a3,1
10002e2e:	aae6eae3          	bltu	a3,a4,100028e2 <main+0x98c>
            if (is_own_echo(sub == SUB_LEARN ? 0x03 : 0x07, PRESS_LONG)) return;
10002e32:	451d                	li	a0,7
10002e34:	00d79363          	bne	a5,a3,10002e3a <main+0xee4>
10002e38:	450d                	li	a0,3
10002e3a:	4589                	li	a1,2
10002e3c:	c23e                	sw	a5,4(sp)
10002e3e:	b40fd0ef          	jal	1000017e <is_own_echo>
10002e42:	20001737          	lui	a4,0x20001
10002e46:	4792                	lw	a5,4(sp)
10002e48:	7e070313          	addi	t1,a4,2016 # 200017e0 <state>
10002e4c:	a8051be3          	bnez	a0,100028e2 <main+0x98c>
10002e50:	2c030623          	sb	zero,716(t1)
            if (sub == SUB_LEARN) chase_learn_begin();
10002e54:	4705                	li	a4,1
10002e56:	00e79563          	bne	a5,a4,10002e60 <main+0xf0a>
10002e5a:	dccfe0ef          	jal	10001426 <chase_learn_begin>
10002e5e:	b451                	j	100028e2 <main+0x98c>
            else                  chase_disable();
10002e60:	e0cfe0ef          	jal	1000146c <chase_disable>
10002e64:	bcbd                	j	100028e2 <main+0x98c>
    if (cmd != (uint8_t)~key || key > 0x1FU) return;
10002e66:	fff7c713          	not	a4,a5
10002e6a:	0ff77713          	zext.b	a4,a4
10002e6e:	a6d71ae3          	bne	a4,a3,100028e2 <main+0x98c>
10002e72:	477d                	li	a4,31
10002e74:	a6f767e3          	bltu	a4,a5,100028e2 <main+0x98c>
    if (is_own_echo(key, press)) return;
10002e78:	45d2                	lw	a1,20(sp)
10002e7a:	853e                	mv	a0,a5
10002e7c:	c23e                	sw	a5,4(sp)
10002e7e:	b00fd0ef          	jal	1000017e <is_own_echo>
10002e82:	200017b7          	lui	a5,0x20001
10002e86:	7e078313          	addi	t1,a5,2016 # 200017e0 <state>
10002e8a:	a4051ce3          	bnez	a0,100028e2 <main+0x98c>
10002e8e:	00032403          	lw	s0,0(t1)
10002e92:	2c030623          	sb	zero,716(t1)
    return s == LAMP_SEQ ? LAMP_STANDBY : s;
10002e96:	4711                	li	a4,4
10002e98:	4792                	lw	a5,4(sp)
10002e9a:	00e41363          	bne	s0,a4,10002ea0 <main+0xf4a>
10002e9e:	440d                	li	s0,3
10002ea0:	c23e                	sw	a5,4(sp)
    lamp_seq_abort();
10002ea2:	a5afd0ef          	jal	100000fc <lamp_seq_abort>
    key_apply(key, press);
10002ea6:	4792                	lw	a5,4(sp)
10002ea8:	45d2                	lw	a1,20(sp)
10002eaa:	853e                	mv	a0,a5
10002eac:	b36fe0ef          	jal	100011e2 <key_apply>
void lamp_led_remote(void) { ir_flag = 1;  ir_t = NOW(); }
10002eb0:	200017b7          	lui	a5,0x20001
10002eb4:	7e078313          	addi	t1,a5,2016 # 200017e0 <state>
10002eb8:	4705                	li	a4,1
10002eba:	3ee30da3          	sb	a4,1019(t1)
10002ebe:	00832703          	lw	a4,8(t1)
    if (press != PRESS_LONG && (is_brightness_key(key) || (key >= 0x18U && key <= 0x1DU)))
10002ec2:	47d2                	lw	a5,20(sp)
10002ec4:	3ee32e23          	sw	a4,1020(t1)
10002ec8:	4709                	li	a4,2
10002eca:	00e78d63          	beq	a5,a4,10002ee4 <main+0xf8e>
10002ece:	4792                	lw	a5,4(sp)
10002ed0:	01a7f693          	andi	a3,a5,26
10002ed4:	f4e684e3          	beq	a3,a4,10002e1c <main+0xec6>
10002ed8:	17a1                	addi	a5,a5,-24
10002eda:	0ff7f793          	zext.b	a5,a5
10002ede:	4715                	li	a4,5
10002ee0:	f2f77ee3          	bgeu	a4,a5,10002e1c <main+0xec6>
        lamp_seq_start(SEQ_ACK, 0);
10002ee4:	4581                	li	a1,0
10002ee6:	4509                	li	a0,2
10002ee8:	e8dfd0ef          	jal	10000d74 <lamp_seq_start>
10002eec:	badd                	j	100028e2 <main+0x98c>
    p[15] = group;
10002eee:	4732                	lw	a4,12(sp)
    frame_send(tx_motion);
10002ef0:	41848513          	addi	a0,s1,1048
    p[17] = type;
10002ef4:	428484a3          	sb	s0,1065(s1)
    p[15] = group;
10002ef8:	42e483a3          	sb	a4,1063(s1)
    p[16] = id;
10002efc:	4742                	lw	a4,16(sp)
    p[18] = (uint8_t)(data >> 24);
10002efe:	42d48523          	sb	a3,1066(s1)
    p[19] = (uint8_t)(data >> 16);
10002f02:	42f485a3          	sb	a5,1067(s1)
    p[16] = id;
10002f06:	42e48423          	sb	a4,1064(s1)
    p[20] = (uint8_t)(data >> 8);
10002f0a:	42549623          	sh	t0,1068(s1)
    p[22] = press;
10002f0e:	42048723          	sb	zero,1070(s1)
    frame_send(tx_motion);
10002f12:	d8cfe0ef          	jal	1000149e <frame_send>
    if (m->type == 0) return;
10002f16:	9c0406e3          	beqz	s0,100028e2 <main+0x98c>
    resend_start(&rs_motion, 40);
10002f1a:	200007b7          	lui	a5,0x20000
10002f1e:	0c078793          	addi	a5,a5,192 # 200000c0 <floor_hold>
10002f22:	05c78513          	addi	a0,a5,92
10002f26:	02800593          	li	a1,40
10002f2a:	c83e                	sw	a5,16(sp)
10002f2c:	b82fd0ef          	jal	100002ae <resend_start>
    if (cfg.group != m->group) return;
10002f30:	0224c783          	lbu	a5,34(s1)
10002f34:	4732                	lw	a4,12(sp)
10002f36:	200016b7          	lui	a3,0x20001
10002f3a:	7e068313          	addi	t1,a3,2016 # 200017e0 <state>
10002f3e:	9ae792e3          	bne	a5,a4,100028e2 <main+0x98c>
    if (m->type == PKT_MOTION)
10002f42:	4789                	li	a5,2
10002f44:	08f41663          	bne	s0,a5,10002fd0 <main+0x107a>
    if (mark == WAVE_MARK && (data & 0xFFFFU) == ((chk << 8) | chk) && active() && org != 0U) {
10002f48:	4762                	lw	a4,24(sp)
10002f4a:	0c500793          	li	a5,197
10002f4e:	06f71763          	bne	a4,a5,10002fbc <main+0x1066>
    uint32_t mark = data >> 24, org = (data >> 16) & 0xFFU, chk = (org ^ 0x3CU) & 0xFFU;
10002f52:	47f2                	lw	a5,28(sp)
    if (mark == WAVE_MARK && (data & 0xFFFFU) == ((chk << 8) | chk) && active() && org != 0U) {
10002f54:	10100693          	li	a3,257
10002f58:	00415703          	lhu	a4,4(sp)
    uint32_t mark = data >> 24, org = (data >> 16) & 0xFFU, chk = (org ^ 0x3CU) & 0xFFU;
10002f5c:	0ff7f413          	zext.b	s0,a5
10002f60:	03c44793          	xori	a5,s0,60
    if (mark == WAVE_MARK && (data & 0xFFFFU) == ((chk << 8) | chk) && active() && org != 0U) {
10002f64:	02d787b3          	mul	a5,a5,a3
10002f68:	04f71a63          	bne	a4,a5,10002fbc <main+0x1066>
static uint8_t active(void) { return (cfg.flags & FL_CHASE) && my_pos() != 0; }
10002f6c:	0114c783          	lbu	a5,17(s1)
10002f70:	0207f713          	andi	a4,a5,32
10002f74:	c721                	beqz	a4,10002fbc <main+0x1066>
static uint8_t my_pos(void) { return cfg.flags & FL_POS; }
10002f76:	8bfd                	andi	a5,a5,31
static uint8_t active(void) { return (cfg.flags & FL_CHASE) && my_pos() != 0; }
10002f78:	c3b1                	beqz	a5,10002fbc <main+0x1066>
    if (mark == WAVE_MARK && (data & 0xFFFFU) == ((chk << 8) | chk) && active() && org != 0U) {
10002f7a:	c029                	beqz	s0,10002fbc <main+0x1066>
        uint32_t steps = org > me ? org - me : me - org;
10002f7c:	40f40733          	sub	a4,s0,a5
10002f80:	0087e663          	bltu	a5,s0,10002f8c <main+0x1036>
10002f84:	40878733          	sub	a4,a5,s0
        if (steps) {
10002f88:	02878a63          	beq	a5,s0,10002fbc <main+0x1066>
            uint32_t due = NOW() + MS2US(steps * CHASE_STEP_MS);
10002f8c:	000497b7          	lui	a5,0x49
10002f90:	3e078793          	addi	a5,a5,992 # 493e0 <__ROM_SIZE+0x93e0>
10002f94:	02f707b3          	mul	a5,a4,a5
10002f98:	00832703          	lw	a4,8(t1)
10002f9c:	97ba                	add	a5,a5,a4
            if (!on_pending || (int32_t)(due - on_due) < 0) {
10002f9e:	3c934703          	lbu	a4,969(t1)
10002fa2:	c719                	beqz	a4,10002fb0 <main+0x105a>
10002fa4:	4e832703          	lw	a4,1256(t1)
10002fa8:	40e78733          	sub	a4,a5,a4
10002fac:	92075be3          	bgez	a4,100028e2 <main+0x98c>
                on_due = due;
10002fb0:	4ef32423          	sw	a5,1256(t1)
                on_pending = 1;
10002fb4:	4785                	li	a5,1
10002fb6:	3cf304a3          	sb	a5,969(t1)
10002fba:	b225                	j	100028e2 <main+0x98c>
    if (lamp_motion_allowed()) lamp_on_by_motion();     /* 순차 꺼짐 / 번호 없음 → 바로 */
10002fbc:	908fd0ef          	jal	100000c4 <lamp_motion_allowed>
10002fc0:	920501e3          	beqz	a0,100028e2 <main+0x98c>
void dev_radar_floor_speed(uint32_t n) { floor_hold = n; }
10002fc4:	4742                	lw	a4,16(sp)
10002fc6:	47a1                	li	a5,8
10002fc8:	c31c                	sw	a5,0(a4)
    go_on();
10002fca:	fb6fd0ef          	jal	10000780 <go_on>
}
10002fce:	ba11                	j	100028e2 <main+0x98c>
    else if (m->type == PKT_SYNC && !sync_tx.active)    /* 내가 동기화 중이면 이전 값에 덮이지 않게 무시 */
10002fd0:	4715                	li	a4,5
10002fd2:	90e418e3          	bne	s0,a4,100028e2 <main+0x98c>
10002fd6:	2cc4c703          	lbu	a4,716(s1)
10002fda:	900714e3          	bnez	a4,100028e2 <main+0x98c>
    cfg.hold_ms     = value_of(k_hold_code, COUNT(k_hold_code), d >> 28, cfg.hold_ms);
10002fde:	4792                	lw	a5,4(sp)
10002fe0:	10005737          	lui	a4,0x10005
10002fe4:	4c94                	lw	a3,24(s1)
10002fe6:	02c70413          	addi	s0,a4,44 # 1000502c <x100.1>
10002fea:	01c7d613          	srli	a2,a5,0x1c
10002fee:	45a5                	li	a1,9
10002ff0:	27040513          	addi	a0,s0,624
10002ff4:	b16fd0ef          	jal	1000030a <value_of>
    cfg.on_pct      = (uint8_t)value_of(k_on_code, COUNT(k_on_code), (d >> 24) & 0xFU, cfg.on_pct);
10002ff8:	47e2                	lw	a5,24(sp)
10002ffa:	0124c683          	lbu	a3,18(s1)
    cfg.hold_ms     = value_of(k_hold_code, COUNT(k_hold_code), d >> 28, cfg.hold_ms);
10002ffe:	cc88                	sw	a0,24(s1)
    cfg.on_pct      = (uint8_t)value_of(k_on_code, COUNT(k_on_code), (d >> 24) & 0xFU, cfg.on_pct);
10003000:	00f7f613          	andi	a2,a5,15
10003004:	4789                	li	a5,2
10003006:	85be                	mv	a1,a5
10003008:	2b840513          	addi	a0,s0,696
1000300c:	afefd0ef          	jal	1000030a <value_of>
    cfg.standby_pct = (uint8_t)value_of(k_stby_code, COUNT(k_stby_code), (d >> 20) & 0xFU, cfg.standby_pct);
10003010:	4792                	lw	a5,4(sp)
10003012:	0134c683          	lbu	a3,19(s1)
    cfg.on_pct      = (uint8_t)value_of(k_on_code, COUNT(k_on_code), (d >> 24) & 0xFU, cfg.on_pct);
10003016:	00a48923          	sb	a0,18(s1)
    cfg.standby_pct = (uint8_t)value_of(k_stby_code, COUNT(k_stby_code), (d >> 20) & 0xFU, cfg.standby_pct);
1000301a:	0147d613          	srli	a2,a5,0x14
1000301e:	8a3d                	andi	a2,a2,15
10003020:	4591                	li	a1,4
10003022:	2c840513          	addi	a0,s0,712
10003026:	ae4fd0ef          	jal	1000030a <value_of>
    cfg.sens        = value_of(k_sens_code, COUNT(k_sens_code), (d >> 16) & 0xFU, cfg.sens);
1000302a:	47f2                	lw	a5,28(sp)
1000302c:	48d4                	lw	a3,20(s1)
    cfg.standby_pct = (uint8_t)value_of(k_stby_code, COUNT(k_stby_code), (d >> 20) & 0xFU, cfg.standby_pct);
1000302e:	00a489a3          	sb	a0,19(s1)
    cfg.sens        = value_of(k_sens_code, COUNT(k_sens_code), (d >> 16) & 0xFU, cfg.sens);
10003032:	00f7f613          	andi	a2,a5,15
10003036:	459d                	li	a1,7
10003038:	2e840513          	addi	a0,s0,744
1000303c:	acefd0ef          	jal	1000030a <value_of>
    cfg.lux_mv      = (uint16_t)value_of(k_lux_code, COUNT(k_lux_code), (d >> 12) & 0xFU, cfg.lux_mv);
10003040:	4792                	lw	a5,4(sp)
10003042:	0204d683          	lhu	a3,32(s1)
    cfg.sens        = value_of(k_sens_code, COUNT(k_sens_code), (d >> 16) & 0xFU, cfg.sens);
10003046:	c8c8                	sw	a0,20(s1)
    cfg.lux_mv      = (uint16_t)value_of(k_lux_code, COUNT(k_lux_code), (d >> 12) & 0xFU, cfg.lux_mv);
10003048:	00c7d613          	srli	a2,a5,0xc
1000304c:	8a3d                	andi	a2,a2,15
1000304e:	4591                	li	a1,4
10003050:	32040513          	addi	a0,s0,800
10003054:	ab6fd0ef          	jal	1000030a <value_of>
10003058:	02a49023          	sh	a0,32(s1)
    settings_save();                                /* 바뀐 것이 있을 때 한 번만 */
1000305c:	884fe0ef          	jal	100010e0 <settings_save>
}
10003060:	883ff06f          	j	100028e2 <main+0x98c>
    if (ELAPSED(sync_tx.t0, SYNC_PERIOD_US)) {      /* 새 묶음 : 지금 설정을 새 ID 로 */
10003064:	2d04a783          	lw	a5,720(s1)
10003068:	4494                	lw	a3,8(s1)
1000306a:	8e9d                	sub	a3,a3,a5
1000306c:	009897b7          	lui	a5,0x989
10003070:	67f78793          	addi	a5,a5,1663 # 98967f <__ROM_SIZE+0x94967f>
10003074:	0cd7fd63          	bgeu	a5,a3,1000314e <main+0x11f8>
        frame_fill(tx_sync, cfg.group, new_id(PKT_SYNC), PKT_SYNC, sync_pack(), 0);
10003078:	4515                	li	a0,5
1000307a:	c83a                	sw	a4,16(sp)
1000307c:	9f8fd0ef          	jal	10000274 <new_id>
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
10003080:	4c90                	lw	a2,24(s1)
10003082:	10005437          	lui	s0,0x10005
10003086:	02c40413          	addi	s0,s0,44 # 1000502c <x100.1>
        frame_fill(tx_sync, cfg.group, new_id(PKT_SYNC), PKT_SYNC, sync_pack(), 0);
1000308a:	c62a                	sw	a0,12(sp)
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
1000308c:	45a5                	li	a1,9
1000308e:	27040513          	addi	a0,s0,624
10003092:	a5efd0ef          	jal	100002f0 <code_of>
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
10003096:	0124c603          	lbu	a2,18(s1)
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
1000309a:	c22a                	sw	a0,4(sp)
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
1000309c:	4589                	li	a1,2
1000309e:	2b840513          	addi	a0,s0,696
100030a2:	a4efd0ef          	jal	100002f0 <code_of>
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
100030a6:	4792                	lw	a5,4(sp)
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
100030a8:	0134c603          	lbu	a2,19(s1)
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
100030ac:	0562                	slli	a0,a0,0x18
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
100030ae:	07f2                	slli	a5,a5,0x1c
100030b0:	8fc9                	or	a5,a5,a0
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
100030b2:	4591                	li	a1,4
100030b4:	2c840513          	addi	a0,s0,712
    return (code_of(k_hold_code, COUNT(k_hold_code), cfg.hold_ms)     << 28) |
100030b8:	c23e                	sw	a5,4(sp)
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
100030ba:	a36fd0ef          	jal	100002f0 <code_of>
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
100030be:	4792                	lw	a5,4(sp)
           (code_of(k_sens_code, COUNT(k_sens_code), cfg.sens)        << 16) |
100030c0:	48d0                	lw	a2,20(s1)
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
100030c2:	0552                	slli	a0,a0,0x14
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
100030c4:	8fc9                	or	a5,a5,a0
           (code_of(k_sens_code, COUNT(k_sens_code), cfg.sens)        << 16) |
100030c6:	459d                	li	a1,7
100030c8:	2e840513          	addi	a0,s0,744
           (code_of(k_on_code,   COUNT(k_on_code),   cfg.on_pct)      << 24) |
100030cc:	c23e                	sw	a5,4(sp)
           (code_of(k_sens_code, COUNT(k_sens_code), cfg.sens)        << 16) |
100030ce:	a22fd0ef          	jal	100002f0 <code_of>
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
100030d2:	4792                	lw	a5,4(sp)
           (code_of(k_lux_code,  COUNT(k_lux_code),  cfg.lux_mv)      << 12);
100030d4:	0204d603          	lhu	a2,32(s1)
           (code_of(k_sens_code, COUNT(k_sens_code), cfg.sens)        << 16) |
100030d8:	01051693          	slli	a3,a0,0x10
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
100030dc:	8edd                	or	a3,a3,a5
           (code_of(k_lux_code,  COUNT(k_lux_code),  cfg.lux_mv)      << 12);
100030de:	4591                	li	a1,4
100030e0:	32040513          	addi	a0,s0,800
           (code_of(k_stby_code, COUNT(k_stby_code), cfg.standby_pct) << 20) |
100030e4:	c236                	sw	a3,4(sp)
           (code_of(k_lux_code,  COUNT(k_lux_code),  cfg.lux_mv)      << 12);
100030e6:	a0afd0ef          	jal	100002f0 <code_of>
           (code_of(k_sens_code, COUNT(k_sens_code), cfg.sens)        << 16) |
100030ea:	4692                	lw	a3,4(sp)
    p[15] = group;
100030ec:	4742                	lw	a4,16(sp)
           (code_of(k_lux_code,  COUNT(k_lux_code),  cfg.lux_mv)      << 12);
100030ee:	00c51793          	slli	a5,a0,0xc
           (code_of(k_sens_code, COUNT(k_sens_code), cfg.sens)        << 16) |
100030f2:	8fd5                	or	a5,a5,a3
    p[16] = id;
100030f4:	42b2                	lw	t0,12(sp)
    p[15] = group;
100030f6:	44e487a3          	sb	a4,1103(s1)
    p[17] = type;
100030fa:	4715                	li	a4,5
100030fc:	44e488a3          	sb	a4,1105(s1)
    p[18] = (uint8_t)(data >> 24);
10003100:	0187d713          	srli	a4,a5,0x18
10003104:	44e48923          	sb	a4,1106(s1)
        frame_send(tx_sync);
10003108:	44048513          	addi	a0,s1,1088
    p[19] = (uint8_t)(data >> 16);
1000310c:	0107d713          	srli	a4,a5,0x10
    p[20] = (uint8_t)(data >> 8);
10003110:	83a1                	srli	a5,a5,0x8
    p[19] = (uint8_t)(data >> 16);
10003112:	44e489a3          	sb	a4,1107(s1)
    p[20] = (uint8_t)(data >> 8);
10003116:	44f48a23          	sb	a5,1108(s1)
    p[16] = id;
1000311a:	44548823          	sb	t0,1104(s1)
    p[21] = (uint8_t)data;
1000311e:	44048aa3          	sb	zero,1109(s1)
    p[22] = press;
10003122:	44048b23          	sb	zero,1110(s1)
        frame_send(tx_sync);
10003126:	b78fe0ef          	jal	1000149e <frame_send>
        sync_tx.t0 = NOW();
1000312a:	449c                	lw	a5,8(s1)
        if (++sync_tx.count >= SYNC_COUNT) {
1000312c:	200016b7          	lui	a3,0x20001
10003130:	03b00713          	li	a4,59
        sync_tx.t0 = NOW();
10003134:	2cf4a823          	sw	a5,720(s1)
        if (++sync_tx.count >= SYNC_COUNT) {
10003138:	2cd4c783          	lbu	a5,717(s1)
1000313c:	7e068313          	addi	t1,a3,2016 # 200017e0 <state>
10003140:	0785                	addi	a5,a5,1
10003142:	0ff7f793          	zext.b	a5,a5
10003146:	04f76163          	bltu	a4,a5,10003188 <main+0x1232>
1000314a:	2cf486a3          	sb	a5,717(s1)
    if (sync_tx.count % 10U && ELAPSED(sync_tx.fast_t0, SYNC_FAST_US)) {    /* 묶음 안 반복 */
1000314e:	2cd34783          	lbu	a5,717(t1)
10003152:	4729                	li	a4,10
10003154:	02e7f733          	remu	a4,a5,a4
10003158:	fe070763          	beqz	a4,10002946 <main+0x9f0>
1000315c:	00832603          	lw	a2,8(t1)
10003160:	2d432683          	lw	a3,724(t1)
10003164:	6715                	lui	a4,0x5
10003166:	e1f70713          	addi	a4,a4,-481 # 4e1f <__RAM_SIZE+0xe1f>
1000316a:	40d606b3          	sub	a3,a2,a3
1000316e:	fcd77c63          	bgeu	a4,a3,10002946 <main+0x9f0>
        sync_tx.count++;
10003172:	0785                	addi	a5,a5,1
        frame_send(tx_sync);
10003174:	44030513          	addi	a0,t1,1088
        sync_tx.count++;
10003178:	2cf306a3          	sb	a5,717(t1)
        sync_tx.fast_t0 = NOW();
1000317c:	2cc32a23          	sw	a2,724(t1)
        frame_send(tx_sync);
10003180:	b1efe0ef          	jal	1000149e <frame_send>
10003184:	fc2ff06f          	j	10002946 <main+0x9f0>
            sync_tx.active = 0;
10003188:	2c049623          	sh	zero,716(s1)
1000318c:	b7c9                	j	1000314e <main+0x11f8>
    while (hist_cnt && ELAPSED(hist[hist_head].t, HISTORY_TTL_US)) hist_pop();
1000318e:	830fd0ef          	jal	100001be <hist_pop>
10003192:	fbeff06f          	j	10002950 <main+0x9fa>
uint8_t lamp_motion_recent(uint32_t within_ms) { return det_flag && !ELAPSED(det_t, MS2US(within_ms)); }
10003196:	40834783          	lbu	a5,1032(t1)
1000319a:	c3b9                	beqz	a5,100031e0 <main+0x128a>
1000319c:	40c32783          	lw	a5,1036(t1)
100031a0:	000f46b7          	lui	a3,0xf4
100031a4:	23f68693          	addi	a3,a3,575 # f423f <__ROM_SIZE+0xb423f>
100031a8:	8f1d                	sub	a4,a4,a5
100031aa:	4781                	li	a5,0
100031ac:	02e6ea63          	bltu	a3,a4,100031e0 <main+0x128a>
static uint8_t my_pos(void) { return cfg.flags & FL_POS; }
100031b0:	01134783          	lbu	a5,17(t1)
        det = lamp_motion_recent(1000);
        if (det && !prev_det && my_pos() == 0 && !lamp_seq_running()) claim(next_pos);
100031b4:	3c834703          	lbu	a4,968(t1)
static uint8_t my_pos(void) { return cfg.flags & FL_POS; }
100031b8:	8bfd                	andi	a5,a5,31
        if (det && !prev_det && my_pos() == 0 && !lamp_seq_running()) claim(next_pos);
100031ba:	8fd9                	or	a5,a5,a4
100031bc:	e38d                	bnez	a5,100031de <main+0x1288>
100031be:	02c32783          	lw	a5,44(t1)
100031c2:	ef91                	bnez	a5,100031de <main+0x1288>
100031c4:	200007b7          	lui	a5,0x20000
100031c8:	0c47c503          	lbu	a0,196(a5) # 200000c4 <next_pos>
    if (pos > FL_POS) return;                   /* 최대 31 대 */
100031cc:	47fd                	li	a5,31
100031ce:	00a7e863          	bltu	a5,a0,100031de <main+0x1288>
100031d2:	beefe0ef          	jal	100015c0 <claim.part.0>
100031d6:	200017b7          	lui	a5,0x20001
100031da:	7e078313          	addi	t1,a5,2016 # 200017e0 <state>
100031de:	4785                	li	a5,1
        prev_det = det;
100031e0:	3cf30423          	sb	a5,968(t1)
100031e4:	ff4ff06f          	j	100029d8 <main+0xa82>
    case LAMP_SEQ:
        if (seq_kind != SEQ_NONE) seq_task();
100031e8:	02c32683          	lw	a3,44(t1)
100031ec:	820681e3          	beqz	a3,10002a0e <main+0xab8>
    if (seq_kind == SEQ_BOOT) { *len = sizeof(k_boot) / sizeof(k_boot[0]); return k_boot; }
100031f0:	100057b7          	lui	a5,0x10005
100031f4:	4605                	li	a2,1
100031f6:	02c78793          	addi	a5,a5,44 # 1000502c <x100.1>
100031fa:	04c69f63          	bne	a3,a2,10003258 <main+0x1302>
100031fe:	86ba                	mv	a3,a4
10003200:	21878793          	addi	a5,a5,536
    if (!ELAPSED(seq_t, MS2US(tab[seq_step].ms))) return;
10003204:	39c32603          	lw	a2,924(t1)
10003208:	3a034703          	lbu	a4,928(t1)
1000320c:	00832503          	lw	a0,8(t1)
10003210:	4599                	li	a1,6
10003212:	3e800393          	li	t2,1000
10003216:	8d11                	sub	a0,a0,a2
10003218:	02b70633          	mul	a2,a4,a1
1000321c:	963e                	add	a2,a2,a5
1000321e:	00265603          	lhu	a2,2(a2)
10003222:	02760633          	mul	a2,a2,t2
10003226:	fec56463          	bltu	a0,a2,10002a0e <main+0xab8>
    if (++seq_step >= len) {
1000322a:	0705                	addi	a4,a4,1
1000322c:	0ff77713          	zext.b	a4,a4
10003230:	3ae30023          	sb	a4,928(t1)
10003234:	02d76c63          	bltu	a4,a3,1000326c <main+0x1316>
        boot_done = 1;
10003238:	4785                	li	a5,1
1000323a:	00f30623          	sb	a5,12(t1)
    if (cfg.mode == MODE_MANUAL)   go_manual();
1000323e:	01034783          	lbu	a5,16(t1)
        seq_kind = SEQ_NONE;
10003242:	02032623          	sw	zero,44(t1)
    if (cfg.mode == MODE_MANUAL)   go_manual();
10003246:	ef89                	bnez	a5,10003260 <main+0x130a>
10003248:	d14fd0ef          	jal	1000075c <go_manual>
            go_standby_after_motion();
        break;
    case LAMP_STANDBY:
        if (cfg.standby_ms != STANDBY_FOREVER && ELAPSED(state_t0, MS2US(cfg.standby_ms))) {
            dev_radar_floor_speed(32);
            go_off();
1000324c:	200017b7          	lui	a5,0x20001
10003250:	7e078313          	addi	t1,a5,2016 # 200017e0 <state>
10003254:	fbaff06f          	j	10002a0e <main+0xab8>
    *len = sizeof(k_ack) / sizeof(k_ack[0]);
10003258:	4695                	li	a3,5
    return k_ack;
1000325a:	23078793          	addi	a5,a5,560
1000325e:	b75d                	j	10003204 <main+0x12ae>
    else if (cfg.mode == MODE_OFF) go_off();
10003260:	4709                	li	a4,2
10003262:	02e79c63          	bne	a5,a4,1000329a <main+0x1344>
            go_off();
10003266:	d3efd0ef          	jal	100007a4 <go_off>
1000326a:	b7cd                	j	1000324c <main+0x12f6>
    seq_apply(&tab[seq_step]);
1000326c:	02b70733          	mul	a4,a4,a1
10003270:	97ba                	add	a5,a5,a4
10003272:	0047c583          	lbu	a1,4(a5)
10003276:	0007d503          	lhu	a0,0(a5)
1000327a:	abdfd0ef          	jal	10000d36 <seq_apply.isra.0>
1000327e:	b7f9                	j	1000324c <main+0x12f6>
        if (ELAPSED(state_t0, MS2US(cfg.hold_ms)))
10003280:	00432783          	lw	a5,4(t1)
10003284:	00832703          	lw	a4,8(t1)
10003288:	3e800693          	li	a3,1000
1000328c:	8f1d                	sub	a4,a4,a5
1000328e:	01832783          	lw	a5,24(t1)
10003292:	02d787b3          	mul	a5,a5,a3
10003296:	f6f76c63          	bltu	a4,a5,10002a0e <main+0xab8>
    else                           go_standby_after_motion();
1000329a:	d30fd0ef          	jal	100007ca <go_standby_after_motion>
1000329e:	b77d                	j	1000324c <main+0x12f6>
        if (cfg.standby_ms != STANDBY_FOREVER && ELAPSED(state_t0, MS2US(cfg.standby_ms))) {
100032a0:	01c32783          	lw	a5,28(t1)
100032a4:	577d                	li	a4,-1
100032a6:	f6e78463          	beq	a5,a4,10002a0e <main+0xab8>
100032aa:	00432683          	lw	a3,4(t1)
100032ae:	00832703          	lw	a4,8(t1)
100032b2:	8f15                	sub	a4,a4,a3
100032b4:	3e800693          	li	a3,1000
100032b8:	02d787b3          	mul	a5,a5,a3
100032bc:	f4f76963          	bltu	a4,a5,10002a0e <main+0xab8>
100032c0:	200007b7          	lui	a5,0x20000
100032c4:	02000713          	li	a4,32
100032c8:	0ce7a023          	sw	a4,192(a5) # 200000c0 <floor_hold>
100032cc:	bf69                	j	10003266 <main+0x1310>
        cur_duty = (cur_duty - tgt_duty > FADE_DOWN_STEP) ? cur_duty - FADE_DOWN_STEP : tgt_duty;
100032ce:	40c78733          	sub	a4,a5,a2
100032d2:	02a00693          	li	a3,42
100032d6:	8432                	mv	s0,a2
100032d8:	f6e6fa63          	bgeu	a3,a4,10002a4c <main+0xaf6>
100032dc:	fd678413          	addi	s0,a5,-42
100032e0:	f6cff06f          	j	10002a4c <main+0xaf6>
100032e4:	5b1c                	lw	a5,48(a4)
100032e6:	f7f7f793          	andi	a5,a5,-129
100032ea:	817ff06f          	j	10002b00 <main+0xbaa>
    if (!running && ELAPSED(pause_t, PAUSE_US)) {
100032ee:	47034783          	lbu	a5,1136(t1)
100032f2:	820794e3          	bnez	a5,10002b1a <main+0xbc4>
100032f6:	4f032783          	lw	a5,1264(t1)
100032fa:	00832703          	lw	a4,8(t1)
100032fe:	8f1d                	sub	a4,a4,a5
10003300:	000317b7          	lui	a5,0x31
10003304:	d3f78793          	addi	a5,a5,-705 # 30d3f <hal_clock.c.3991232a+0x17f17>
10003308:	80e7f9e3          	bgeu	a5,a4,10002b1a <main+0xbc4>
        running = 1;
1000330c:	4785                	li	a5,1
1000330e:	46f30823          	sb	a5,1136(t1)
10003312:	410087b7          	lui	a5,0x41008
10003316:	4fd8                	lw	a4,28(a5)
10003318:	00176713          	ori	a4,a4,1
1000331c:	cfd8                	sw	a4,28(a5)
}
1000331e:	ffcff06f          	j	10002b1a <main+0xbc4>
        if (noise_floor > NF_FIRST_LIMIT) noise_floor = NF_FIRST_CLAMP;
10003322:	6409                	lui	s0,0x2
10003324:	71040413          	addi	s0,s0,1808 # 2710 <__STACK_SIZE+0x2410>
10003328:	b8c9                	j	10002bfa <main+0xca4>
    stab_cnt++;
1000332a:	58030613          	addi	a2,t1,1408
    stab_sum += energy;
1000332e:	4e08                	lw	a0,24(a2)
    stab_cnt++;
10003330:	0585                	addi	a1,a1,1 # 1003f001 <__etext+0x398a9>
10003332:	c64c                	sw	a1,12(a2)
    stab_sum += energy;
10003334:	9516                	add	a0,a0,t0
    stab_ref = stab_sum / stab_cnt;
10003336:	02b557b3          	divu	a5,a0,a1
    stab_sum += energy;
1000333a:	ce08                	sw	a0,24(a2)
    if (stab_tol < 1000) stab_tol = 1000;
1000333c:	3e800513          	li	a0,1000
    stab_ref = stab_sum / stab_cnt;
10003340:	ca5c                	sw	a5,20(a2)
    stab_tol = stab_ref >> 3;
10003342:	0037d613          	srli	a2,a5,0x3
    if (stab_tol < 1000) stab_tol = 1000;
10003346:	00a67363          	bgeu	a2,a0,1000334c <main+0x13f6>
1000334a:	862a                	mv	a2,a0
    if (stab_tol > 4000) stab_tol = 4000;
1000334c:	6505                	lui	a0,0x1
1000334e:	fa050513          	addi	a0,a0,-96 # fa0 <__STACK_SIZE+0xca0>
10003352:	00c57363          	bgeu	a0,a2,10003358 <main+0x1402>
10003356:	862a                	mv	a2,a0
    stab_tol = stab_ref >> 3;
10003358:	58c32823          	sw	a2,1424(t1)
    if (stab_ref < noise_floor) {                   /* 더 조용해짐 → 내림 */
1000335c:	2687f663          	bgeu	a5,s0,100035c8 <main+0x1672>
        uint32_t need = (noise_floor - stab_ref > 80000U) ? 5U : 6U;
10003360:	6551                	lui	a0,0x14
10003362:	40f40633          	sub	a2,s0,a5
10003366:	88050513          	addi	a0,a0,-1920 # 13880 <driver_timer.c.81898d17+0x163d>
1000336a:	00c53633          	sltu	a2,a0,a2
1000336e:	00163613          	seqz	a2,a2
10003372:	0615                	addi	a2,a2,5
        if (stab_cnt >= need) {
10003374:	02c5e063          	bltu	a1,a2,10003394 <main+0x143e>
            if (floor_hold > 16) {
10003378:	4308                	lw	a0,0(a4)
1000337a:	45c1                	li	a1,16
1000337c:	00a5f763          	bgeu	a1,a0,1000338a <main+0x1434>
                if (need == 5)                          noise_floor = stab_ref;
10003380:	4595                	li	a1,5
10003382:	22b61963          	bne	a2,a1,100035b4 <main+0x165e>
10003386:	d37c                	sw	a5,100(a4)
10003388:	843e                	mv	s0,a5
    stab_cnt = 0;
1000338a:	4792                	lw	a5,4(sp)
1000338c:	5807a623          	sw	zero,1420(a5) # 4100858c <__StackTop+0x2100458c>
    stab_sum = 0;
10003390:	5807ac23          	sw	zero,1432(a5)
    if (settling) return;
10003394:	26039663          	bnez	t2,10003600 <main+0x16aa>
    win_thr = (noise_floor + (VERIFY_FILT_X16 >= 16 ? cfg.sens : (cfg.sens >> 4) * VERIFY_FILT_X16)) / 4U;
10003398:	01432783          	lw	a5,20(t1)
1000339c:	4729                	li	a4,10
1000339e:	8391                	srli	a5,a5,0x4
100033a0:	02e787b3          	mul	a5,a5,a4
100033a4:	97a2                	add	a5,a5,s0
100033a6:	8389                	srli	a5,a5,0x2
100033a8:	58f32e23          	sw	a5,1436(t1)
    if (window_energy > win_thr) filt_mark();
100033ac:	00d7fa63          	bgeu	a5,a3,100033c0 <main+0x146a>
100033b0:	c616                	sw	t0,12(sp)
100033b2:	f8ffc0ef          	jal	10000340 <filt_mark>
100033b6:	42b2                	lw	t0,12(sp)
100033b8:	200017b7          	lui	a5,0x20001
100033bc:	7e078313          	addi	t1,a5,2016 # 200017e0 <state>
    diag_thr = noise_floor + cfg.sens;
100033c0:	01432783          	lw	a5,20(t1)
    diag_energy = energy4;
100033c4:	40030713          	addi	a4,t1,1024
100033c8:	00572823          	sw	t0,16(a4)
    diag_thr = noise_floor + cfg.sens;
100033cc:	97a2                	add	a5,a5,s0
100033ce:	cb5c                	sw	a5,20(a4)
    diag_floor = noise_floor;
100033d0:	58030713          	addi	a4,t1,1408
100033d4:	d300                	sw	s0,32(a4)
    if (energy4 > diag_max) diag_max = energy4;
100033d6:	5358                	lw	a4,36(a4)
100033d8:	00577463          	bgeu	a4,t0,100033e0 <main+0x148a>
100033dc:	5a532223          	sw	t0,1444(t1)
    if (!(noise_floor + cfg.sens < energy4)) return;       /* V1.2 판정 */
100033e0:	0057f863          	bgeu	a5,t0,100033f0 <main+0x149a>
    filt_mark();
100033e4:	f5dfc0ef          	jal	10000340 <filt_mark>
    else if (source_is(SRC_AND)) {
100033e8:	200017b7          	lui	a5,0x20001
100033ec:	7e078313          	addi	t1,a5,2016 # 200017e0 <state>
    if (filt_hit && ELAPSED(filt_hit_t, FILT_KEEP_US)) filt_hit = 0;
100033f0:	2d834783          	lbu	a5,728(t1)
100033f4:	cf91                	beqz	a5,10003410 <main+0x14ba>
100033f6:	2dc32783          	lw	a5,732(t1)
100033fa:	00832703          	lw	a4,8(t1)
100033fe:	8f1d                	sub	a4,a4,a5
10003400:	000f47b7          	lui	a5,0xf4
10003404:	23f78793          	addi	a5,a5,575 # f423f <__ROM_SIZE+0xb423f>
10003408:	00e7f463          	bgeu	a5,a4,10003410 <main+0x14ba>
1000340c:	2c030c23          	sb	zero,728(t1)
    if (cfg.sens == sens_applied) return;
10003410:	01432503          	lw	a0,20(t1)
10003414:	47432783          	lw	a5,1140(t1)
10003418:	06f50863          	beq	a0,a5,10003488 <main+0x1532>
    if (retry_pending && !ELAPSED(retry_t, 5000000U)) return;
1000341c:	5a834783          	lbu	a5,1448(t1)
10003420:	cf81                	beqz	a5,10003438 <main+0x14e2>
10003422:	5ac32783          	lw	a5,1452(t1)
10003426:	00832703          	lw	a4,8(t1)
1000342a:	8f1d                	sub	a4,a4,a5
1000342c:	004c57b7          	lui	a5,0x4c5
10003430:	b3f78793          	addi	a5,a5,-1217 # 4c4b3f <__ROM_SIZE+0x484b3f>
10003434:	04e7fa63          	bgeu	a5,a4,10003488 <main+0x1532>
10003438:	400007b7          	lui	a5,0x40000
1000343c:	5721                	li	a4,-24
1000343e:	10e78023          	sb	a4,256(a5) # 40000100 <__StackTop+0x1fffc100>
    fail = at10_set_threshold(cfg.sens);
10003442:	8e7fe0ef          	jal	10001d28 <at10_set_threshold>
10003446:	c62a                	sw	a0,12(sp)
    at10_soft_reset();
10003448:	931fe0ef          	jal	10001d78 <at10_soft_reset>
    hal_clock_time_run();
1000344c:	c4afd0ef          	jal	10000896 <hal_clock_time_run>
    ignore = 1;
10003450:	200017b7          	lui	a5,0x20001
10003454:	7e078313          	addi	t1,a5,2016 # 200017e0 <state>
10003458:	00832783          	lw	a5,8(t1)
    if (fail) {
1000345c:	45b2                	lw	a1,12(sp)
    ignore = 1;
1000345e:	4705                	li	a4,1
10003460:	46e30c23          	sb	a4,1144(t1)
    ignore_t = NOW();
10003464:	46f32e23          	sw	a5,1148(t1)
    if (fail) {
10003468:	18058f63          	beqz	a1,10003606 <main+0x16b0>
        log_printf("AT10 thr fail:%x\n", fail);
1000346c:	10005537          	lui	a0,0x10005
10003470:	69c50513          	addi	a0,a0,1692 # 1000569c <k_bq2+0x2f4>
        retry_t = NOW();
10003474:	5af32623          	sw	a5,1452(t1)
        retry_pending = 1;
10003478:	5ae30423          	sb	a4,1448(t1)
        log_printf("AT10 thr fail:%x\n", fail);
1000347c:	98afe0ef          	jal	10001606 <log_printf>
10003480:	200017b7          	lui	a5,0x20001
10003484:	7e078313          	addi	t1,a5,2016 # 200017e0 <state>
	uint32_t read_gpio_val = GPIO_INOUT->GPIO_I;
10003488:	400107b7          	lui	a5,0x40010
1000348c:	5398                	lw	a4,32(a5)

    sens_task();

    raw = gpio_read_bits(1UL << AT10_OUT_GPIO) ? 1 : 0;
    if (!AT10_ACTIVE_HIGH) raw ^= 1;
    if (ignore) {
1000348e:	47834783          	lbu	a5,1144(t1)
10003492:	00832403          	lw	s0,8(t1)
10003496:	cf91                	beqz	a5,100034b2 <main+0x155c>
        if (ELAPSED(ignore_t, MS2US(AT10_IGNORE_AFTER_RESET_MS))) ignore = 0;
10003498:	47c32603          	lw	a2,1148(t1)
1000349c:	000926b7          	lui	a3,0x92
100034a0:	7bf68693          	addi	a3,a3,1983 # 927bf <__ROM_SIZE+0x527bf>
100034a4:	40c40633          	sub	a2,s0,a2
        else raw = 0;                                   /* 리셋 직후 자체검사 High 무시 */
100034a8:	4781                	li	a5,0
        if (ELAPSED(ignore_t, MS2US(AT10_IGNORE_AFTER_RESET_MS))) ignore = 0;
100034aa:	00c6f763          	bgeu	a3,a2,100034b8 <main+0x1562>
100034ae:	46030c23          	sb	zero,1144(t1)
	if(gpio_bits&read_gpio_val)
100034b2:	01275793          	srli	a5,a4,0x12
100034b6:	8b85                	andi	a5,a5,1
    }

    if (raw != raw_prev) {
100034b8:	5b034703          	lbu	a4,1456(t1)
100034bc:	14f70c63          	beq	a4,a5,10003614 <main+0x16be>
        raw_prev = raw;
100034c0:	5af30823          	sb	a5,1456(t1)
        raw_t = NOW();
        edge_seen = 1;
#if (DIAG_LOG)
        diag_edges++;
100034c4:	5b832783          	lw	a5,1464(t1)
        raw_t = NOW();
100034c8:	5a832a23          	sw	s0,1460(t1)
        diag_edges++;
100034cc:	0785                	addi	a5,a5,1 # 40010001 <__StackTop+0x2000c001>
100034ce:	5af32c23          	sw	a5,1464(t1)
#endif
    } else if (raw != at10_active && ELAPSED(raw_t, MS2US(AT10_DEB_MS))) {
        at10_active = raw;
    }
    if (at10_active) {
100034d2:	5bc34283          	lbu	t0,1468(t1)
100034d6:	14028f63          	beqz	t0,10003634 <main+0x16de>
        hi_valid = 1;
100034da:	4785                	li	a5,1
100034dc:	5af30ea3          	sb	a5,1469(t1)
        last_hi = NOW();
100034e0:	5c832023          	sw	s0,1472(t1)
void lamp_led_motion(void) { det_flag = 1; det_t = NOW(); }
100034e4:	40f30423          	sb	a5,1032(t1)
100034e8:	40832623          	sw	s0,1036(t1)
    } else if (hi_valid && ELAPSED(last_hi, FILT_KEEP_US)) {
        hi_valid = 0;
    }

#if (DIAG_LOG)
    if (at10_active != diag_at10_prev) {
100034ec:	5c434783          	lbu	a5,1476(t1)
100034f0:	02578563          	beq	a5,t0,1000351a <main+0x15c4>
        diag_at10_prev = at10_active;
        log_printf("[%d] AT10 OUT=%d\n", NOW() / 1000U, at10_active);
100034f4:	3e800593          	li	a1,1000
100034f8:	02b455b3          	divu	a1,s0,a1
100034fc:	10005537          	lui	a0,0x10005
10003500:	8616                	mv	a2,t0
10003502:	6b050513          	addi	a0,a0,1712 # 100056b0 <k_bq2+0x308>
        diag_at10_prev = at10_active;
10003506:	5c530223          	sb	t0,1476(t1)
        log_printf("[%d] AT10 OUT=%d\n", NOW() / 1000U, at10_active);
1000350a:	c616                	sw	t0,12(sp)
1000350c:	8fafe0ef          	jal	10001606 <log_printf>
10003510:	42b2                	lw	t0,12(sp)
10003512:	200017b7          	lui	a5,0x20001
10003516:	7e078313          	addi	t1,a5,2016 # 200017e0 <state>
    }
    if (ELAPSED(diag_t, 2000000U)) {        /* 2 s 마다 : max = 그 사이 최대 에너지, edges = AT10 변화 누적 */
1000351a:	48032703          	lw	a4,1152(t1)
1000351e:	001e87b7          	lui	a5,0x1e8
10003522:	47f78793          	addi	a5,a5,1151 # 1e847f <__ROM_SIZE+0x1a847f>
10003526:	40e40733          	sub	a4,s0,a4
1000352a:	06e7fa63          	bgeu	a5,a4,1000359e <main+0x1648>
        diag_t = NOW();
        log_printf("[%d] ST max:%d floor:%d sens:%d edges:%d fb:%d", NOW() / 1000U, diag_max,
1000352e:	3e800593          	li	a1,1000
10003532:	02b455b3          	divu	a1,s0,a1
        diag_t = NOW();
10003536:	48832023          	sw	s0,1152(t1)
        log_printf("[%d] ST max:%d floor:%d sens:%d edges:%d fb:%d", NOW() / 1000U, diag_max,
1000353a:	c002                	sw	zero,0(sp)
1000353c:	01432703          	lw	a4,20(t1)
10003540:	5a032683          	lw	a3,1440(t1)
10003544:	5a432603          	lw	a2,1444(t1)
10003548:	5b832783          	lw	a5,1464(t1)
1000354c:	10005537          	lui	a0,0x10005
10003550:	6c450513          	addi	a0,a0,1732 # 100056c4 <k_bq2+0x31c>
10003554:	c616                	sw	t0,12(sp)
10003556:	8b0fe0ef          	jal	10001606 <log_printf>
                   diag_floor, cfg.sens, diag_edges, fallback);
        /* at10 = 임계 레지스터, lux = 광센서 mV, th = 조도 기준 mV (lux < th 이면 주간) */
        log_printf(" at10:%d lux:%d th:%d\n", at10_threshold_reg(cfg.sens), dev_ls_mv(), cfg.lux_mv);
1000355a:	200017b7          	lui	a5,0x20001
1000355e:	7e078313          	addi	t1,a5,2016 # 200017e0 <state>
10003562:	01432503          	lw	a0,20(t1)
10003566:	e9ffc0ef          	jal	10000404 <at10_threshold_reg>
1000356a:	200017b7          	lui	a5,0x20001
1000356e:	20002737          	lui	a4,0x20002
10003572:	7e078313          	addi	t1,a5,2016 # 200017e0 <state>
10003576:	d6070393          	addi	t2,a4,-672 # 20001d60 <win_e2>
1000357a:	02035683          	lhu	a3,32(t1)
1000357e:	0483a603          	lw	a2,72(t2)
10003582:	85aa                	mv	a1,a0
10003584:	10005537          	lui	a0,0x10005
10003588:	6f450513          	addi	a0,a0,1780 # 100056f4 <k_bq2+0x34c>
1000358c:	87afe0ef          	jal	10001606 <log_printf>
        diag_max = 0;
10003590:	200017b7          	lui	a5,0x20001
10003594:	42b2                	lw	t0,12(sp)
10003596:	7e078313          	addi	t1,a5,2016 # 200017e0 <state>
1000359a:	5a032223          	sw	zero,1444(t1)
    if (!at10_active) {
1000359e:	0a029c63          	bnez	t0,10003656 <main+0x1700>
        v_state = V_IDLE;
100035a2:	5c030623          	sb	zero,1484(t1)
100035a6:	400007b7          	lui	a5,0x40000
100035aa:	5721                	li	a4,-24
100035ac:	10e78023          	sb	a4,256(a5) # 40000100 <__StackTop+0x1fffc100>
}
100035b0:	89eff06f          	j	1000264e <main+0x6f8>
                else if (stab_ref + 4000 < noise_floor) noise_floor = (noise_floor + stab_ref) >> 1;
100035b4:	6605                	lui	a2,0x1
100035b6:	fa060613          	addi	a2,a2,-96 # fa0 <__STACK_SIZE+0xca0>
100035ba:	963e                	add	a2,a2,a5
100035bc:	dc8677e3          	bgeu	a2,s0,1000338a <main+0x1434>
100035c0:	943e                	add	s0,s0,a5
100035c2:	8005                	srli	s0,s0,0x1
100035c4:	d360                	sw	s0,100(a4)
100035c6:	b3d1                	j	1000338a <main+0x1434>
    } else if (stab_cnt >= floor_hold) {            /* 더 시끄러움 → 올림 */
100035c8:	4310                	lw	a2,0(a4)
100035ca:	dcc5e5e3          	bltu	a1,a2,10003394 <main+0x143e>
        if (stab_ref - noise_floor < 1500000U) noise_floor = (noise_floor + stab_ref) >> 1;
100035ce:	0016e637          	lui	a2,0x16e
100035d2:	408785b3          	sub	a1,a5,s0
100035d6:	35f60613          	addi	a2,a2,863 # 16e35f <__ROM_SIZE+0x12e35f>
100035da:	e4b66e63          	bltu	a2,a1,10002c36 <main+0xce0>
100035de:	97a2                	add	a5,a5,s0
100035e0:	0017d413          	srli	s0,a5,0x1
100035e4:	d360                	sw	s0,100(a4)
100035e6:	e50ff06f          	j	10002c36 <main+0xce0>
    if (!settling && win_thr && window_acc > win_thr) filt_mark();
100035ea:	00039b63          	bnez	t2,10003600 <main+0x16aa>
100035ee:	59c32783          	lw	a5,1436(t1)
100035f2:	de078fe3          	beqz	a5,100033f0 <main+0x149a>
100035f6:	ded7fde3          	bgeu	a5,a3,100033f0 <main+0x149a>
100035fa:	b3ed                	j	100033e4 <main+0x148e>
    if (settling && ELAPSED(settle_t, MS2US(DETECT_BOOT_SETTLE_MS))) settling = 0;
100035fc:	de038ae3          	beqz	t2,100033f0 <main+0x149a>
10003600:	460308a3          	sb	zero,1137(t1)
10003604:	b3f5                	j	100033f0 <main+0x149a>
        sens_applied = cfg.sens;
10003606:	01432783          	lw	a5,20(t1)
        retry_pending = 0;
1000360a:	5a030423          	sb	zero,1448(t1)
        sens_applied = cfg.sens;
1000360e:	46f32a23          	sw	a5,1140(t1)
10003612:	bd9d                	j	10003488 <main+0x1532>
    } else if (raw != at10_active && ELAPSED(raw_t, MS2US(AT10_DEB_MS))) {
10003614:	5bc34703          	lbu	a4,1468(t1)
10003618:	eaf70de3          	beq	a4,a5,100034d2 <main+0x157c>
1000361c:	5b432683          	lw	a3,1460(t1)
10003620:	6711                	lui	a4,0x4
10003622:	a9770713          	addi	a4,a4,-1385 # 3a97 <__STACK_SIZE+0x3797>
10003626:	40d406b3          	sub	a3,s0,a3
1000362a:	ead774e3          	bgeu	a4,a3,100034d2 <main+0x157c>
        at10_active = raw;
1000362e:	5af30e23          	sb	a5,1468(t1)
10003632:	b545                	j	100034d2 <main+0x157c>
    } else if (hi_valid && ELAPSED(last_hi, FILT_KEEP_US)) {
10003634:	5bd34783          	lbu	a5,1469(t1)
10003638:	ea078ae3          	beqz	a5,100034ec <main+0x1596>
1000363c:	5c032703          	lw	a4,1472(t1)
10003640:	000f47b7          	lui	a5,0xf4
10003644:	23f78793          	addi	a5,a5,575 # f423f <__ROM_SIZE+0xb423f>
10003648:	40e40733          	sub	a4,s0,a4
1000364c:	eae7f0e3          	bgeu	a5,a4,100034ec <main+0x1596>
        hi_valid = 0;
10003650:	5a030ea3          	sb	zero,1469(t1)
10003654:	bd61                	j	100034ec <main+0x1596>
    if (v_state == V_IDLE) {
10003656:	5cc34783          	lbu	a5,1484(t1)
1000365a:	4705                	li	a4,1
1000365c:	e7a1                	bnez	a5,100036a4 <main+0x174e>
        v_state = V_CHECKING;
1000365e:	5ce30623          	sb	a4,1484(t1)
        v_t0 = NOW();
10003662:	5c832823          	sw	s0,1488(t1)
10003666:	87ba                	mv	a5,a4
        if (filt_hit && !ELAPSED(filt_hit_t, MS2US(VERIFY_WIN_MS))) {
10003668:	2d834703          	lbu	a4,728(t1)
1000366c:	cb21                	beqz	a4,100036bc <main+0x1766>
1000366e:	2dc32683          	lw	a3,732(t1)
10003672:	00049737          	lui	a4,0x49
10003676:	3df70713          	addi	a4,a4,991 # 493df <__ROM_SIZE+0x93df>
1000367a:	40d406b3          	sub	a3,s0,a3
1000367e:	02d76f63          	bltu	a4,a3,100036bc <main+0x1766>
            v_state = V_OK;
10003682:	4789                	li	a5,2
10003684:	5cf30623          	sb	a5,1484(t1)
#endif

    if (source_is(SRC_VERIFY)) verify_task(&v_ok);

    if ((((source_is(SRC_AT10) || source_is(SRC_OR)) && at10_active) || v_ok) &&
        ELAPSED(last_post, MS2US(AT10_REPOST_MS))) {
10003688:	5d832703          	lw	a4,1496(t1)
    if ((((source_is(SRC_AT10) || source_is(SRC_OR)) && at10_active) || v_ok) &&
1000368c:	67fd                	lui	a5,0x1f
1000368e:	3ff78793          	addi	a5,a5,1023 # 1f3ff <hal_clock.c.3991232a+0x65d7>
        ELAPSED(last_post, MS2US(AT10_REPOST_MS))) {
10003692:	40e40733          	sub	a4,s0,a4
    if ((((source_is(SRC_AT10) || source_is(SRC_OR)) && at10_active) || v_ok) &&
10003696:	f0e7f8e3          	bgeu	a5,a4,100035a6 <main+0x1650>
        last_post = NOW();
1000369a:	5c832c23          	sw	s0,1496(t1)
        motion();
1000369e:	bd0fe0ef          	jal	10001a6e <motion>
100036a2:	b711                	j	100035a6 <main+0x1650>
    if (v_state == V_CHECKING || v_state == V_REJECTED) {
100036a4:	0fd7f693          	andi	a3,a5,253
100036a8:	fce680e3          	beq	a3,a4,10003668 <main+0x1712>
    *ok = (v_state == V_OK) || v_bypass;
100036ac:	4709                	li	a4,2
100036ae:	fce78de3          	beq	a5,a4,10003688 <main+0x1732>
100036b2:	5d534783          	lbu	a5,1493(t1)
100036b6:	ee0788e3          	beqz	a5,100035a6 <main+0x1650>
100036ba:	b7f9                	j	10003688 <main+0x1732>
        } else if (v_state == V_CHECKING && ELAPSED(v_t0, MS2US(VERIFY_WIN_MS))) {
100036bc:	4705                	li	a4,1
100036be:	fee79ae3          	bne	a5,a4,100036b2 <main+0x175c>
100036c2:	5d032703          	lw	a4,1488(t1)
100036c6:	000497b7          	lui	a5,0x49
100036ca:	3df78793          	addi	a5,a5,991 # 493df <__ROM_SIZE+0x93df>
100036ce:	40e40733          	sub	a4,s0,a4
100036d2:	fee7f0e3          	bgeu	a5,a4,100036b2 <main+0x175c>
            v_state = V_REJECTED;
100036d6:	478d                	li	a5,3
100036d8:	5cf30623          	sb	a5,1484(t1)
            if (v_rejects < 255) v_rejects++;
100036dc:	5d434783          	lbu	a5,1492(t1)
100036e0:	0ff00713          	li	a4,255
100036e4:	00e78a63          	beq	a5,a4,100036f8 <main+0x17a2>
100036e8:	0785                	addi	a5,a5,1
100036ea:	0ff7f793          	zext.b	a5,a5
100036ee:	5cf30a23          	sb	a5,1492(t1)
            if (VERIFY_AUTO_BYPASS && !filt_ever && v_rejects >= 3 && !v_bypass) {
100036f2:	4709                	li	a4,2
100036f4:	faf77fe3          	bgeu	a4,a5,100036b2 <main+0x175c>
100036f8:	4792                	lw	a5,4(sp)
100036fa:	4712                	lw	a4,4(sp)
100036fc:	2e07c783          	lbu	a5,736(a5)
10003700:	5d574703          	lbu	a4,1493(a4)
10003704:	8fd9                	or	a5,a5,a4
10003706:	f7d5                	bnez	a5,100036b2 <main+0x175c>
                v_bypass = 1;
10003708:	4712                	lw	a4,4(sp)
                log_printf("FILT silent -> AT10 only\n");
1000370a:	10005537          	lui	a0,0x10005
                v_bypass = 1;
1000370e:	4785                	li	a5,1
                log_printf("FILT silent -> AT10 only\n");
10003710:	70c50513          	addi	a0,a0,1804 # 1000570c <k_bq2+0x364>
                v_bypass = 1;
10003714:	5cf70aa3          	sb	a5,1493(a4)
                log_printf("FILT silent -> AT10 only\n");
10003718:	eeffd0ef          	jal	10001606 <log_printf>
1000371c:	200017b7          	lui	a5,0x20001
10003720:	7e078313          	addi	t1,a5,2016 # 200017e0 <state>
10003724:	b795                	j	10003688 <main+0x1732>

10003726 <Default_Handler>:
10003726:	400007b7          	lui	a5,0x40000
1000372a:	0f800713          	li	a4,248
1000372e:	10e7a023          	sw	a4,256(a5) # 40000100 <__StackTop+0x1fffc100>
10003732:	a001                	j	10003732 <Default_Handler+0xc>

10003734 <clic_init>:
10003734:	e0800737          	lui	a4,0xe0800
10003738:	435c                	lw	a5,4(a4)
1000373a:	83d1                	srli	a5,a5,0x14
1000373c:	8bf9                	andi	a5,a5,30
1000373e:	00f70023          	sb	a5,0(a4) # e0800000 <__StackTop+0xc07fc000>
10003742:	4701                	li	a4,0
10003744:	e0800537          	lui	a0,0xe0800
10003748:	6585                	lui	a1,0x1
1000374a:	4685                	li	a3,1
1000374c:	03000613          	li	a2,48
10003750:	00271793          	slli	a5,a4,0x2
10003754:	97aa                	add	a5,a5,a0
10003756:	97ae                	add	a5,a5,a1
10003758:	00d78023          	sb	a3,0(a5)
1000375c:	000780a3          	sb	zero,1(a5)
10003760:	00d78123          	sb	a3,2(a5)
10003764:	0705                	addi	a4,a4,1
10003766:	fec715e3          	bne	a4,a2,10003750 <clic_init+0x1c>
1000376a:	8082                	ret

1000376c <t1100_rom_init>:
1000376c:	8082                	ret

1000376e <ram_init>:
1000376e:	1171                	addi	sp,sp,-4
10003770:	c006                	sw	ra,0(sp)
10003772:	10005737          	lui	a4,0x10005
10003776:	74470713          	addi	a4,a4,1860 # 10005744 <__exidx_end>
1000377a:	100057b7          	lui	a5,0x10005
1000377e:	75078793          	addi	a5,a5,1872 # 10005750 <__copy_table_end__>
10003782:	86ba                	mv	a3,a4
10003784:	853e                	mv	a0,a5
10003786:	04f76563          	bltu	a4,a5,100037d0 <ram_init+0x62>
1000378a:	10005737          	lui	a4,0x10005
1000378e:	75070713          	addi	a4,a4,1872 # 10005750 <__copy_table_end__>
10003792:	100057b7          	lui	a5,0x10005
10003796:	75878793          	addi	a5,a5,1880 # 10005758 <__etext>
1000379a:	06f77063          	bgeu	a4,a5,100037fa <ram_init+0x8c>
1000379e:	86ba                	mv	a3,a4
100037a0:	100055b7          	lui	a1,0x10005
100037a4:	75758593          	addi	a1,a1,1879 # 10005757 <__copy_table_end__+0x7>
100037a8:	8d99                	sub	a1,a1,a4
100037aa:	99e1                	andi	a1,a1,-8
100037ac:	05a1                	addi	a1,a1,8
100037ae:	95ba                	add	a1,a1,a4
100037b0:	a089                	j	100037f2 <ram_init+0x84>
100037b2:	00279613          	slli	a2,a5,0x2
100037b6:	4298                	lw	a4,0(a3)
100037b8:	9732                	add	a4,a4,a2
100037ba:	430c                	lw	a1,0(a4)
100037bc:	42d8                	lw	a4,4(a3)
100037be:	9732                	add	a4,a4,a2
100037c0:	c30c                	sw	a1,0(a4)
100037c2:	0785                	addi	a5,a5,1
100037c4:	4698                	lw	a4,8(a3)
100037c6:	fee7e6e3          	bltu	a5,a4,100037b2 <ram_init+0x44>
100037ca:	06b1                	addi	a3,a3,12
100037cc:	faa6ffe3          	bgeu	a3,a0,1000378a <ram_init+0x1c>
100037d0:	4698                	lw	a4,8(a3)
100037d2:	4781                	li	a5,0
100037d4:	ff79                	bnez	a4,100037b2 <ram_init+0x44>
100037d6:	bfd5                	j	100037ca <ram_init+0x5c>
100037d8:	4298                	lw	a4,0(a3)
100037da:	00279613          	slli	a2,a5,0x2
100037de:	9732                	add	a4,a4,a2
100037e0:	00072023          	sw	zero,0(a4)
100037e4:	0785                	addi	a5,a5,1
100037e6:	42d8                	lw	a4,4(a3)
100037e8:	fee7e8e3          	bltu	a5,a4,100037d8 <ram_init+0x6a>
100037ec:	06a1                	addi	a3,a3,8
100037ee:	00b68663          	beq	a3,a1,100037fa <ram_init+0x8c>
100037f2:	42d8                	lw	a4,4(a3)
100037f4:	4781                	li	a5,0
100037f6:	f36d                	bnez	a4,100037d8 <ram_init+0x6a>
100037f8:	bfd5                	j	100037ec <ram_init+0x7e>
100037fa:	3f8d                	jal	1000376c <t1100_rom_init>
100037fc:	4082                	lw	ra,0(sp)
100037fe:	0111                	addi	sp,sp,4
10003800:	8082                	ret

10003802 <sys_entry>:
10003802:	400007b7          	lui	a5,0x40000
10003806:	4398                	lw	a4,0(a5)
10003808:	6785                	lui	a5,0x1
1000380a:	10178793          	addi	a5,a5,257 # 1101 <__STACK_SIZE+0xe01>
1000380e:	00f70363          	beq	a4,a5,10003814 <sys_entry+0x12>
10003812:	8082                	ret
10003814:	1141                	addi	sp,sp,-16
10003816:	c606                	sw	ra,12(sp)
10003818:	c422                	sw	s0,8(sp)
1000381a:	c226                	sw	s1,4(sp)
1000381c:	3f89                	jal	1000376e <ram_init>
1000381e:	3f19                	jal	10003734 <clic_init>
10003820:	40080437          	lui	s0,0x40080
10003824:	4785                	li	a5,1
10003826:	c83c                	sw	a5,80(s0)
10003828:	42000737          	lui	a4,0x42000
1000382c:	6785                	lui	a5,0x1
1000382e:	70178793          	addi	a5,a5,1793 # 1701 <__STACK_SIZE+0x1401>
10003832:	10f72023          	sw	a5,256(a4) # 42000100 <__StackTop+0x21ffc100>
10003836:	2059                	jal	100038bc <otp_load_cfg>
10003838:	2195                	jal	10003c9c <otp_apply_cfg>
1000383a:	52d000ef          	jal	10004566 <PMU_OnChip_Init>
1000383e:	400004b7          	lui	s1,0x40000
10003842:	50dc                	lw	a5,36(s1)
10003844:	001007b7          	lui	a5,0x100
10003848:	40078793          	addi	a5,a5,1024 # 100400 <__ROM_SIZE+0xc0400>
1000384c:	d0dc                	sw	a5,36(s1)
1000384e:	42002737          	lui	a4,0x42002
10003852:	431c                	lw	a5,0(a4)
10003854:	9bf5                	andi	a5,a5,-3
10003856:	c31c                	sw	a5,0(a4)
10003858:	11042783          	lw	a5,272(s0) # 40080110 <__StackTop+0x2007c110>
1000385c:	6721                	lui	a4,0x8
1000385e:	80070713          	addi	a4,a4,-2048 # 7800 <group.c.5ab8f13a+0xa89>
10003862:	8fd9                	or	a5,a5,a4
10003864:	10f42823          	sw	a5,272(s0)
10003868:	00fcd537          	lui	a0,0xfcd
1000386c:	bff50513          	addi	a0,a0,-1025 # fccbff <__ROM_SIZE+0xf8cbff>
10003870:	0fffd097          	auipc	ra,0xfffd
10003874:	2c8080e7          	jalr	712(ra) # 20000b38 <poweron_unused_gpio_mask_parse_and_set>
10003878:	12044783          	lbu	a5,288(s0)
1000387c:	0047e793          	ori	a5,a5,4
10003880:	12f40023          	sb	a5,288(s0)
10003884:	40000793          	li	a5,1024
10003888:	c49c                	sw	a5,8(s1)
1000388a:	c002                	sw	zero,0(sp)
1000388c:	4702                	lw	a4,0(sp)
1000388e:	47a5                	li	a5,9
10003890:	00e7c963          	blt	a5,a4,100038a2 <sys_entry+0xa0>
10003894:	873e                	mv	a4,a5
10003896:	4782                	lw	a5,0(sp)
10003898:	0785                	addi	a5,a5,1
1000389a:	c03e                	sw	a5,0(sp)
1000389c:	4782                	lw	a5,0(sp)
1000389e:	fef75ce3          	bge	a4,a5,10003896 <sys_entry+0x94>
100038a2:	400007b7          	lui	a5,0x40000
100038a6:	0007a423          	sw	zero,8(a5) # 40000008 <__StackTop+0x1fffc008>
100038aa:	300467f3          	csrrsi	a5,mstatus,8
100038ae:	ea8fe0ef          	jal	10001f56 <main>
100038b2:	40b2                	lw	ra,12(sp)
100038b4:	4422                	lw	s0,8(sp)
100038b6:	4492                	lw	s1,4(sp)
100038b8:	0141                	addi	sp,sp,16
100038ba:	8082                	ret

100038bc <otp_load_cfg>:
100038bc:	1f8046b7          	lui	a3,0x1f804
100038c0:	f3068713          	addi	a4,a3,-208 # 1f803f30 <__etext+0xf7fe7d8>
100038c4:	200027b7          	lui	a5,0x20002
100038c8:	dc078793          	addi	a5,a5,-576 # 20001dc0 <g_otp_cfg>
100038cc:	f7868693          	addi	a3,a3,-136
100038d0:	00072383          	lw	t2,0(a4)
100038d4:	00472283          	lw	t0,4(a4)
100038d8:	00872303          	lw	t1,8(a4)
100038dc:	4748                	lw	a0,12(a4)
100038de:	4b0c                	lw	a1,16(a4)
100038e0:	4b50                	lw	a2,20(a4)
100038e2:	0077a023          	sw	t2,0(a5)
100038e6:	0057a223          	sw	t0,4(a5)
100038ea:	0067a423          	sw	t1,8(a5)
100038ee:	c7c8                	sw	a0,12(a5)
100038f0:	cb8c                	sw	a1,16(a5)
100038f2:	cbd0                	sw	a2,20(a5)
100038f4:	0761                	addi	a4,a4,24
100038f6:	07e1                	addi	a5,a5,24
100038f8:	fcd71ce3          	bne	a4,a3,100038d0 <otp_load_cfg+0x14>
100038fc:	200027b7          	lui	a5,0x20002
10003900:	dc07c703          	lbu	a4,-576(a5) # 20001dc0 <g_otp_cfg>
10003904:	0ff00793          	li	a5,255
10003908:	00f71d63          	bne	a4,a5,10003922 <otp_load_cfg+0x66>
1000390c:	20002737          	lui	a4,0x20002
10003910:	dc070713          	addi	a4,a4,-576 # 20001dc0 <g_otp_cfg>
10003914:	00074783          	lbu	a5,0(a4)
10003918:	9bc1                	andi	a5,a5,-16
1000391a:	00a7e793          	ori	a5,a5,10
1000391e:	00f70023          	sb	a5,0(a4)
10003922:	200027b7          	lui	a5,0x20002
10003926:	dc27c703          	lbu	a4,-574(a5) # 20001dc2 <g_otp_cfg+0x2>
1000392a:	0ff00793          	li	a5,255
1000392e:	10f70f63          	beq	a4,a5,10003a4c <otp_load_cfg+0x190>
10003932:	200027b7          	lui	a5,0x20002
10003936:	dc47d703          	lhu	a4,-572(a5) # 20001dc4 <g_otp_cfg+0x4>
1000393a:	67c1                	lui	a5,0x10
1000393c:	17fd                	addi	a5,a5,-1 # ffff <driver_gpio.c.e013e4e2+0x1c99>
1000393e:	12f70363          	beq	a4,a5,10003a64 <otp_load_cfg+0x1a8>
10003942:	200027b7          	lui	a5,0x20002
10003946:	dc67d703          	lhu	a4,-570(a5) # 20001dc6 <g_otp_cfg+0x6>
1000394a:	67c1                	lui	a5,0x10
1000394c:	17fd                	addi	a5,a5,-1 # ffff <driver_gpio.c.e013e4e2+0x1c99>
1000394e:	12f70263          	beq	a4,a5,10003a72 <otp_load_cfg+0x1b6>
10003952:	200027b7          	lui	a5,0x20002
10003956:	dc87d703          	lhu	a4,-568(a5) # 20001dc8 <g_otp_cfg+0x8>
1000395a:	67c1                	lui	a5,0x10
1000395c:	17fd                	addi	a5,a5,-1 # ffff <driver_gpio.c.e013e4e2+0x1c99>
1000395e:	12f70163          	beq	a4,a5,10003a80 <otp_load_cfg+0x1c4>
10003962:	200027b7          	lui	a5,0x20002
10003966:	dcc7a703          	lw	a4,-564(a5) # 20001dcc <g_otp_cfg+0xc>
1000396a:	57fd                	li	a5,-1
1000396c:	12f70763          	beq	a4,a5,10003a9a <otp_load_cfg+0x1de>
10003970:	200027b7          	lui	a5,0x20002
10003974:	dd07a703          	lw	a4,-560(a5) # 20001dd0 <g_otp_cfg+0x10>
10003978:	57fd                	li	a5,-1
1000397a:	14f70263          	beq	a4,a5,10003abe <otp_load_cfg+0x202>
1000397e:	200027b7          	lui	a5,0x20002
10003982:	dd47a703          	lw	a4,-556(a5) # 20001dd4 <g_otp_cfg+0x14>
10003986:	57fd                	li	a5,-1
10003988:	14f70d63          	beq	a4,a5,10003ae2 <otp_load_cfg+0x226>
1000398c:	200027b7          	lui	a5,0x20002
10003990:	dd87a703          	lw	a4,-552(a5) # 20001dd8 <g_otp_cfg+0x18>
10003994:	57fd                	li	a5,-1
10003996:	16f70863          	beq	a4,a5,10003b06 <otp_load_cfg+0x24a>
1000399a:	200027b7          	lui	a5,0x20002
1000399e:	ddc7a703          	lw	a4,-548(a5) # 20001ddc <g_otp_cfg+0x1c>
100039a2:	57fd                	li	a5,-1
100039a4:	18f70363          	beq	a4,a5,10003b2a <otp_load_cfg+0x26e>
100039a8:	200027b7          	lui	a5,0x20002
100039ac:	de07a703          	lw	a4,-544(a5) # 20001de0 <g_otp_cfg+0x20>
100039b0:	57fd                	li	a5,-1
100039b2:	18f70e63          	beq	a4,a5,10003b4e <otp_load_cfg+0x292>
100039b6:	200027b7          	lui	a5,0x20002
100039ba:	de47a703          	lw	a4,-540(a5) # 20001de4 <g_otp_cfg+0x24>
100039be:	57fd                	li	a5,-1
100039c0:	1af70963          	beq	a4,a5,10003b72 <otp_load_cfg+0x2b6>
100039c4:	200027b7          	lui	a5,0x20002
100039c8:	de87a703          	lw	a4,-536(a5) # 20001de8 <g_otp_cfg+0x28>
100039cc:	57fd                	li	a5,-1
100039ce:	1cf70663          	beq	a4,a5,10003b9a <otp_load_cfg+0x2de>
100039d2:	200027b7          	lui	a5,0x20002
100039d6:	dec7d703          	lhu	a4,-532(a5) # 20001dec <g_otp_cfg+0x2c>
100039da:	67c1                	lui	a5,0x10
100039dc:	17fd                	addi	a5,a5,-1 # ffff <driver_gpio.c.e013e4e2+0x1c99>
100039de:	1ef70063          	beq	a4,a5,10003bbe <otp_load_cfg+0x302>
100039e2:	200027b7          	lui	a5,0x20002
100039e6:	df07d703          	lhu	a4,-528(a5) # 20001df0 <g_otp_cfg+0x30>
100039ea:	67c1                	lui	a5,0x10
100039ec:	17fd                	addi	a5,a5,-1 # ffff <driver_gpio.c.e013e4e2+0x1c99>
100039ee:	1ef70363          	beq	a4,a5,10003bd4 <otp_load_cfg+0x318>
100039f2:	200027b7          	lui	a5,0x20002
100039f6:	df27d703          	lhu	a4,-526(a5) # 20001df2 <g_otp_cfg+0x32>
100039fa:	67c1                	lui	a5,0x10
100039fc:	17fd                	addi	a5,a5,-1 # ffff <driver_gpio.c.e013e4e2+0x1c99>
100039fe:	1ef70663          	beq	a4,a5,10003bea <otp_load_cfg+0x32e>
10003a02:	200027b7          	lui	a5,0x20002
10003a06:	df47d703          	lhu	a4,-524(a5) # 20001df4 <g_otp_cfg+0x34>
10003a0a:	67c1                	lui	a5,0x10
10003a0c:	17fd                	addi	a5,a5,-1 # ffff <driver_gpio.c.e013e4e2+0x1c99>
10003a0e:	1ef70963          	beq	a4,a5,10003c00 <otp_load_cfg+0x344>
10003a12:	200027b7          	lui	a5,0x20002
10003a16:	df87a703          	lw	a4,-520(a5) # 20001df8 <g_otp_cfg+0x38>
10003a1a:	57fd                	li	a5,-1
10003a1c:	1ef70f63          	beq	a4,a5,10003c1a <otp_load_cfg+0x35e>
10003a20:	200027b7          	lui	a5,0x20002
10003a24:	dfc7a703          	lw	a4,-516(a5) # 20001dfc <g_otp_cfg+0x3c>
10003a28:	57fd                	li	a5,-1
10003a2a:	20f70463          	beq	a4,a5,10003c32 <otp_load_cfg+0x376>
10003a2e:	200027b7          	lui	a5,0x20002
10003a32:	e007a703          	lw	a4,-512(a5) # 20001e00 <g_otp_cfg+0x40>
10003a36:	57fd                	li	a5,-1
10003a38:	20f70c63          	beq	a4,a5,10003c50 <otp_load_cfg+0x394>
10003a3c:	200027b7          	lui	a5,0x20002
10003a40:	e047a703          	lw	a4,-508(a5) # 20001e04 <g_otp_cfg+0x44>
10003a44:	57fd                	li	a5,-1
10003a46:	22f70963          	beq	a4,a5,10003c78 <otp_load_cfg+0x3bc>
10003a4a:	8082                	ret
10003a4c:	20002737          	lui	a4,0x20002
10003a50:	dc070713          	addi	a4,a4,-576 # 20001dc0 <g_otp_cfg>
10003a54:	00274783          	lbu	a5,2(a4)
10003a58:	9bc1                	andi	a5,a5,-16
10003a5a:	0037e793          	ori	a5,a5,3
10003a5e:	00f70123          	sb	a5,2(a4)
10003a62:	bdc1                	j	10003932 <otp_load_cfg+0x76>
10003a64:	200027b7          	lui	a5,0x20002
10003a68:	f8d00713          	li	a4,-115
10003a6c:	dce78223          	sb	a4,-572(a5) # 20001dc4 <g_otp_cfg+0x4>
10003a70:	bdc9                	j	10003942 <otp_load_cfg+0x86>
10003a72:	200027b7          	lui	a5,0x20002
10003a76:	fb700713          	li	a4,-73
10003a7a:	dce78323          	sb	a4,-570(a5) # 20001dc6 <g_otp_cfg+0x6>
10003a7e:	bdd1                	j	10003952 <otp_load_cfg+0x96>
10003a80:	20002737          	lui	a4,0x20002
10003a84:	dc070713          	addi	a4,a4,-576 # 20001dc0 <g_otp_cfg>
10003a88:	00875783          	lhu	a5,8(a4)
10003a8c:	c007f793          	andi	a5,a5,-1024
10003a90:	1407e793          	ori	a5,a5,320
10003a94:	00f71423          	sh	a5,8(a4)
10003a98:	b5e9                	j	10003962 <otp_load_cfg+0xa6>
10003a9a:	20002737          	lui	a4,0x20002
10003a9e:	dc070713          	addi	a4,a4,-576 # 20001dc0 <g_otp_cfg>
10003aa2:	475c                	lw	a5,12(a4)
10003aa4:	76fd                	lui	a3,0xfffff
10003aa6:	8ff5                	and	a5,a5,a3
10003aa8:	2587e793          	ori	a5,a5,600
10003aac:	fc0106b7          	lui	a3,0xfc010
10003ab0:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003ab2:	8ff5                	and	a5,a5,a3
10003ab4:	02ab06b7          	lui	a3,0x2ab0
10003ab8:	8fd5                	or	a5,a5,a3
10003aba:	c75c                	sw	a5,12(a4)
10003abc:	bd55                	j	10003970 <otp_load_cfg+0xb4>
10003abe:	20002737          	lui	a4,0x20002
10003ac2:	dc070713          	addi	a4,a4,-576 # 20001dc0 <g_otp_cfg>
10003ac6:	4b1c                	lw	a5,16(a4)
10003ac8:	76fd                	lui	a3,0xfffff
10003aca:	8ff5                	and	a5,a5,a3
10003acc:	0c87e793          	ori	a5,a5,200
10003ad0:	fc0106b7          	lui	a3,0xfc010
10003ad4:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003ad6:	8ff5                	and	a5,a5,a3
10003ad8:	00e406b7          	lui	a3,0xe40
10003adc:	8fd5                	or	a5,a5,a3
10003ade:	cb1c                	sw	a5,16(a4)
10003ae0:	bd79                	j	1000397e <otp_load_cfg+0xc2>
10003ae2:	20002737          	lui	a4,0x20002
10003ae6:	dc070713          	addi	a4,a4,-576 # 20001dc0 <g_otp_cfg>
10003aea:	4b5c                	lw	a5,20(a4)
10003aec:	76fd                	lui	a3,0xfffff
10003aee:	8ff5                	and	a5,a5,a3
10003af0:	4b07e793          	ori	a5,a5,1200
10003af4:	fc0106b7          	lui	a3,0xfc010
10003af8:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003afa:	8ff5                	and	a5,a5,a3
10003afc:	02ab06b7          	lui	a3,0x2ab0
10003b00:	8fd5                	or	a5,a5,a3
10003b02:	cb5c                	sw	a5,20(a4)
10003b04:	b561                	j	1000398c <otp_load_cfg+0xd0>
10003b06:	20002737          	lui	a4,0x20002
10003b0a:	dc070713          	addi	a4,a4,-576 # 20001dc0 <g_otp_cfg>
10003b0e:	4f1c                	lw	a5,24(a4)
10003b10:	76fd                	lui	a3,0xfffff
10003b12:	8ff5                	and	a5,a5,a3
10003b14:	1907e793          	ori	a5,a5,400
10003b18:	fc0106b7          	lui	a3,0xfc010
10003b1c:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003b1e:	8ff5                	and	a5,a5,a3
10003b20:	00e406b7          	lui	a3,0xe40
10003b24:	8fd5                	or	a5,a5,a3
10003b26:	cf1c                	sw	a5,24(a4)
10003b28:	bd8d                	j	1000399a <otp_load_cfg+0xde>
10003b2a:	20002737          	lui	a4,0x20002
10003b2e:	dc070713          	addi	a4,a4,-576 # 20001dc0 <g_otp_cfg>
10003b32:	4f5c                	lw	a5,28(a4)
10003b34:	76fd                	lui	a3,0xfffff
10003b36:	8ff5                	and	a5,a5,a3
10003b38:	7087e793          	ori	a5,a5,1800
10003b3c:	fc0106b7          	lui	a3,0xfc010
10003b40:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003b42:	8ff5                	and	a5,a5,a3
10003b44:	02ab06b7          	lui	a3,0x2ab0
10003b48:	8fd5                	or	a5,a5,a3
10003b4a:	cf5c                	sw	a5,28(a4)
10003b4c:	bdb1                	j	100039a8 <otp_load_cfg+0xec>
10003b4e:	20002737          	lui	a4,0x20002
10003b52:	dc070713          	addi	a4,a4,-576 # 20001dc0 <g_otp_cfg>
10003b56:	531c                	lw	a5,32(a4)
10003b58:	76fd                	lui	a3,0xfffff
10003b5a:	8ff5                	and	a5,a5,a3
10003b5c:	2587e793          	ori	a5,a5,600
10003b60:	fc0106b7          	lui	a3,0xfc010
10003b64:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003b66:	8ff5                	and	a5,a5,a3
10003b68:	00e406b7          	lui	a3,0xe40
10003b6c:	8fd5                	or	a5,a5,a3
10003b6e:	d31c                	sw	a5,32(a4)
10003b70:	b599                	j	100039b6 <otp_load_cfg+0xfa>
10003b72:	20002737          	lui	a4,0x20002
10003b76:	dc070713          	addi	a4,a4,-576 # 20001dc0 <g_otp_cfg>
10003b7a:	535c                	lw	a5,36(a4)
10003b7c:	76fd                	lui	a3,0xfffff
10003b7e:	8ff5                	and	a5,a5,a3
10003b80:	6685                	lui	a3,0x1
10003b82:	96068693          	addi	a3,a3,-1696 # 960 <__STACK_SIZE+0x660>
10003b86:	8fd5                	or	a5,a5,a3
10003b88:	fc0106b7          	lui	a3,0xfc010
10003b8c:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003b8e:	8ff5                	and	a5,a5,a3
10003b90:	02ab06b7          	lui	a3,0x2ab0
10003b94:	8fd5                	or	a5,a5,a3
10003b96:	d35c                	sw	a5,36(a4)
10003b98:	b535                	j	100039c4 <otp_load_cfg+0x108>
10003b9a:	20002737          	lui	a4,0x20002
10003b9e:	dc070713          	addi	a4,a4,-576 # 20001dc0 <g_otp_cfg>
10003ba2:	571c                	lw	a5,40(a4)
10003ba4:	76fd                	lui	a3,0xfffff
10003ba6:	8ff5                	and	a5,a5,a3
10003ba8:	3207e793          	ori	a5,a5,800
10003bac:	fc0106b7          	lui	a3,0xfc010
10003bb0:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003bb2:	8ff5                	and	a5,a5,a3
10003bb4:	00e406b7          	lui	a3,0xe40
10003bb8:	8fd5                	or	a5,a5,a3
10003bba:	d71c                	sw	a5,40(a4)
10003bbc:	bd19                	j	100039d2 <otp_load_cfg+0x116>
10003bbe:	200027b7          	lui	a5,0x20002
10003bc2:	dc078793          	addi	a5,a5,-576 # 20001dc0 <g_otp_cfg>
10003bc6:	02c7d703          	lhu	a4,44(a5)
10003bca:	3ff76713          	ori	a4,a4,1023
10003bce:	02e79623          	sh	a4,44(a5)
10003bd2:	bd01                	j	100039e2 <otp_load_cfg+0x126>
10003bd4:	200027b7          	lui	a5,0x20002
10003bd8:	dc078793          	addi	a5,a5,-576 # 20001dc0 <g_otp_cfg>
10003bdc:	0307d703          	lhu	a4,48(a5)
10003be0:	76fd                	lui	a3,0xfffff
10003be2:	8f75                	and	a4,a4,a3
10003be4:	02e79823          	sh	a4,48(a5)
10003be8:	b529                	j	100039f2 <otp_load_cfg+0x136>
10003bea:	200027b7          	lui	a5,0x20002
10003bee:	dc078793          	addi	a5,a5,-576 # 20001dc0 <g_otp_cfg>
10003bf2:	0327d703          	lhu	a4,50(a5)
10003bf6:	76fd                	lui	a3,0xfffff
10003bf8:	8f75                	and	a4,a4,a3
10003bfa:	02e79923          	sh	a4,50(a5)
10003bfe:	b511                	j	10003a02 <otp_load_cfg+0x146>
10003c00:	20002737          	lui	a4,0x20002
10003c04:	dc070713          	addi	a4,a4,-576 # 20001dc0 <g_otp_cfg>
10003c08:	03475783          	lhu	a5,52(a4)
10003c0c:	76fd                	lui	a3,0xfffff
10003c0e:	8ff5                	and	a5,a5,a3
10003c10:	40c7e793          	ori	a5,a5,1036
10003c14:	02f71a23          	sh	a5,52(a4)
10003c18:	bbed                	j	10003a12 <otp_load_cfg+0x156>
10003c1a:	20002737          	lui	a4,0x20002
10003c1e:	dc070713          	addi	a4,a4,-576 # 20001dc0 <g_otp_cfg>
10003c22:	5f1c                	lw	a5,56(a4)
10003c24:	800006b7          	lui	a3,0x80000
10003c28:	8ff5                	and	a5,a5,a3
10003c2a:	0357e793          	ori	a5,a5,53
10003c2e:	df1c                	sw	a5,56(a4)
10003c30:	bbc5                	j	10003a20 <otp_load_cfg+0x164>
10003c32:	20002737          	lui	a4,0x20002
10003c36:	dc070713          	addi	a4,a4,-576 # 20001dc0 <g_otp_cfg>
10003c3a:	5f5c                	lw	a5,60(a4)
10003c3c:	800006b7          	lui	a3,0x80000
10003c40:	8ff5                	and	a5,a5,a3
10003c42:	0003b6b7          	lui	a3,0x3b
10003c46:	98068693          	addi	a3,a3,-1664 # 3a980 <hal_clock.c.3991232a+0x21b58>
10003c4a:	8fd5                	or	a5,a5,a3
10003c4c:	df5c                	sw	a5,60(a4)
10003c4e:	b3c5                	j	10003a2e <otp_load_cfg+0x172>
10003c50:	20002737          	lui	a4,0x20002
10003c54:	dc070713          	addi	a4,a4,-576 # 20001dc0 <g_otp_cfg>
10003c58:	433c                	lw	a5,64(a4)
10003c5a:	76fd                	lui	a3,0xfffff
10003c5c:	8ff5                	and	a5,a5,a3
10003c5e:	6685                	lui	a3,0x1
10003c60:	bb868693          	addi	a3,a3,-1096 # bb8 <__STACK_SIZE+0x8b8>
10003c64:	8fd5                	or	a5,a5,a3
10003c66:	fc0106b7          	lui	a3,0xfc010
10003c6a:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003c6c:	8ff5                	and	a5,a5,a3
10003c6e:	035506b7          	lui	a3,0x3550
10003c72:	8fd5                	or	a5,a5,a3
10003c74:	c33c                	sw	a5,64(a4)
10003c76:	b3d9                	j	10003a3c <otp_load_cfg+0x180>
10003c78:	20002737          	lui	a4,0x20002
10003c7c:	dc070713          	addi	a4,a4,-576 # 20001dc0 <g_otp_cfg>
10003c80:	437c                	lw	a5,68(a4)
10003c82:	76fd                	lui	a3,0xfffff
10003c84:	8ff5                	and	a5,a5,a3
10003c86:	7d07e793          	ori	a5,a5,2000
10003c8a:	fc0106b7          	lui	a3,0xfc010
10003c8e:	16fd                	addi	a3,a3,-1 # fc00ffff <__StackTop+0xdc00bfff>
10003c90:	8ff5                	and	a5,a5,a3
10003c92:	023906b7          	lui	a3,0x2390
10003c96:	8fd5                	or	a5,a5,a3
10003c98:	c37c                	sw	a5,68(a4)
10003c9a:	8082                	ret

10003c9c <otp_apply_cfg>:
10003c9c:	400807b7          	lui	a5,0x40080
10003ca0:	1047a603          	lw	a2,260(a5) # 40080104 <__StackTop+0x2007c104>
10003ca4:	fffc4737          	lui	a4,0xfffc4
10003ca8:	177d                	addi	a4,a4,-1 # fffc3fff <__StackTop+0xdffbffff>
10003caa:	8e79                	and	a2,a2,a4
10003cac:	20002737          	lui	a4,0x20002
10003cb0:	dc070713          	addi	a4,a4,-576 # 20001dc0 <g_otp_cfg>
10003cb4:	00275683          	lhu	a3,2(a4)
10003cb8:	8abd                	andi	a3,a3,15
10003cba:	06ba                	slli	a3,a3,0xe
10003cbc:	8ed1                	or	a3,a3,a2
10003cbe:	10d7a223          	sw	a3,260(a5)
10003cc2:	1087a603          	lw	a2,264(a5)
10003cc6:	76c1                	lui	a3,0xffff0
10003cc8:	0ff68693          	addi	a3,a3,255 # ffff00ff <__StackTop+0xdffec0ff>
10003ccc:	8e75                	and	a2,a2,a3
10003cce:	00474683          	lbu	a3,4(a4)
10003cd2:	06a2                	slli	a3,a3,0x8
10003cd4:	8ed1                	or	a3,a3,a2
10003cd6:	10d7a423          	sw	a3,264(a5)
10003cda:	10c7a603          	lw	a2,268(a5)
10003cde:	76e1                	lui	a3,0xffff8
10003ce0:	07f68693          	addi	a3,a3,127 # ffff807f <__StackTop+0xdfff407f>
10003ce4:	8e75                	and	a2,a2,a3
10003ce6:	00674683          	lbu	a3,6(a4)
10003cea:	069e                	slli	a3,a3,0x7
10003cec:	8ed1                	or	a3,a3,a2
10003cee:	10d7a623          	sw	a3,268(a5)
10003cf2:	1107a603          	lw	a2,272(a5)
10003cf6:	ff0406b7          	lui	a3,0xff040
10003cfa:	16fd                	addi	a3,a3,-1 # ff03ffff <__StackTop+0xdf03bfff>
10003cfc:	8e75                	and	a2,a2,a3
10003cfe:	5f14                	lw	a3,56(a4)
10003d00:	06ca                	slli	a3,a3,0x12
10003d02:	8ed1                	or	a3,a3,a2
10003d04:	10d7a823          	sw	a3,272(a5)
10003d08:	42002637          	lui	a2,0x42002
10003d0c:	4614                	lw	a3,8(a2)
10003d0e:	880007b7          	lui	a5,0x88000
10003d12:	17fd                	addi	a5,a5,-1 # 87ffffff <__StackTop+0x67ffbfff>
10003d14:	8efd                	and	a3,a3,a5
10003d16:	431c                	lw	a5,0(a4)
10003d18:	8bbd                	andi	a5,a5,15
10003d1a:	07ee                	slli	a5,a5,0x1b
10003d1c:	8fd5                	or	a5,a5,a3
10003d1e:	c61c                	sw	a5,8(a2)
10003d20:	8082                	ret

10003d22 <cal_autolen_pkt_desc_offset>:
10003d22:	200027b7          	lui	a5,0x20002
10003d26:	e0078423          	sb	zero,-504(a5) # 20001e08 <autolen_pkt_desc_offset>
10003d2a:	200027b7          	lui	a5,0x20002
10003d2e:	e2c7c783          	lbu	a5,-468(a5) # 20001e2c <rf_2g4_mgr+0x1c>
10003d32:	cf9d                	beqz	a5,10003d70 <cal_autolen_pkt_desc_offset+0x4e>
10003d34:	200027b7          	lui	a5,0x20002
10003d38:	e2d7c783          	lbu	a5,-467(a5) # 20001e2d <rf_2g4_mgr+0x1d>
10003d3c:	c791                	beqz	a5,10003d48 <cal_autolen_pkt_desc_offset+0x26>
10003d3e:	200027b7          	lui	a5,0x20002
10003d42:	4705                	li	a4,1
10003d44:	e0e78423          	sb	a4,-504(a5) # 20001e08 <autolen_pkt_desc_offset>
10003d48:	200027b7          	lui	a5,0x20002
10003d4c:	e0878793          	addi	a5,a5,-504 # 20001e08 <autolen_pkt_desc_offset>
10003d50:	0007c703          	lbu	a4,0(a5)
10003d54:	00170693          	addi	a3,a4,1
10003d58:	00d78023          	sb	a3,0(a5)
10003d5c:	200027b7          	lui	a5,0x20002
10003d60:	e2f7c783          	lbu	a5,-465(a5) # 20001e2f <rf_2g4_mgr+0x1f>
10003d64:	c791                	beqz	a5,10003d70 <cal_autolen_pkt_desc_offset+0x4e>
10003d66:	0709                	addi	a4,a4,2
10003d68:	200027b7          	lui	a5,0x20002
10003d6c:	e0e78423          	sb	a4,-504(a5) # 20001e08 <autolen_pkt_desc_offset>
10003d70:	8082                	ret

10003d72 <RF_2G4_DescInit_Mode>:
10003d72:	200027b7          	lui	a5,0x20002
10003d76:	e9e7c703          	lbu	a4,-354(a5) # 20001e9e <rf_2g4_thld+0x2>
10003d7a:	200027b7          	lui	a5,0x20002
10003d7e:	ef478793          	addi	a5,a5,-268 # 20001ef4 <rf_common_desc_modem_rx>
10003d82:	08f50c63          	beq	a0,a5,10003e1a <RF_2G4_DescInit_Mode+0xa8>
10003d86:	420026b7          	lui	a3,0x42002
10003d8a:	0c06a783          	lw	a5,192(a3) # 420020c0 <__StackTop+0x21ffe0c0>
10003d8e:	07f7f793          	andi	a5,a5,127
10003d92:	0cf6a023          	sw	a5,192(a3)
10003d96:	200027b7          	lui	a5,0x20002
10003d9a:	e127c783          	lbu	a5,-494(a5) # 20001e12 <rf_2g4_mgr+0x2>
10003d9e:	46c5                	li	a3,17
10003da0:	cf95                	beqz	a5,10003ddc <RF_2G4_DescInit_Mode+0x6a>
10003da2:	4605                	li	a2,1
10003da4:	04c78463          	beq	a5,a2,10003dec <RF_2G4_DescInit_Mode+0x7a>
10003da8:	08000793          	li	a5,128
10003dac:	42001637          	lui	a2,0x42001
10003db0:	00460593          	addi	a1,a2,4 # 42001004 <__StackTop+0x21ffd004>
10003db4:	c10c                	sw	a1,0(a0)
10003db6:	06c2                	slli	a3,a3,0x10
10003db8:	6589                	lui	a1,0x2
10003dba:	8ecd                	or	a3,a3,a1
10003dbc:	c154                	sw	a3,4(a0)
10003dbe:	08c60693          	addi	a3,a2,140
10003dc2:	c514                	sw	a3,8(a0)
10003dc4:	0742                	slli	a4,a4,0x10
10003dc6:	8f4d                	or	a4,a4,a1
10003dc8:	c558                	sw	a4,12(a0)
10003dca:	05060613          	addi	a2,a2,80
10003dce:	c910                	sw	a2,16(a0)
10003dd0:	07c2                	slli	a5,a5,0x10
10003dd2:	8fcd                	or	a5,a5,a1
10003dd4:	0087e793          	ori	a5,a5,8
10003dd8:	c95c                	sw	a5,20(a0)
10003dda:	8082                	ret
10003ddc:	46c5                	li	a3,17
10003dde:	200027b7          	lui	a5,0x20002
10003de2:	e9c7c703          	lbu	a4,-356(a5) # 20001e9c <rf_2g4_thld>
10003de6:	08000793          	li	a5,128
10003dea:	b7c9                	j	10003dac <RF_2G4_DescInit_Mode+0x3a>
10003dec:	420026b7          	lui	a3,0x42002
10003df0:	0c06a703          	lw	a4,192(a3) # 420020c0 <__StackTop+0x21ffe0c0>
10003df4:	08076713          	ori	a4,a4,128
10003df8:	0ce6a023          	sw	a4,192(a3)
10003dfc:	20002737          	lui	a4,0x20002
10003e00:	ef470713          	addi	a4,a4,-268 # 20001ef4 <rf_common_desc_modem_rx>
10003e04:	468d                	li	a3,3
10003e06:	00e50363          	beq	a0,a4,10003e0c <RF_2G4_DescInit_Mode+0x9a>
10003e0a:	86be                	mv	a3,a5
10003e0c:	200027b7          	lui	a5,0x20002
10003e10:	e9d7c703          	lbu	a4,-355(a5) # 20001e9d <rf_2g4_thld+0x1>
10003e14:	08400793          	li	a5,132
10003e18:	bf51                	j	10003dac <RF_2G4_DescInit_Mode+0x3a>
10003e1a:	420026b7          	lui	a3,0x42002
10003e1e:	0c06a783          	lw	a5,192(a3) # 420020c0 <__StackTop+0x21ffe0c0>
10003e22:	07f7f793          	andi	a5,a5,127
10003e26:	0cf6a023          	sw	a5,192(a3)
10003e2a:	200027b7          	lui	a5,0x20002
10003e2e:	e127c783          	lbu	a5,-494(a5) # 20001e12 <rf_2g4_mgr+0x2>
10003e32:	4685                	li	a3,1
10003e34:	f7bd                	bnez	a5,10003da2 <RF_2G4_DescInit_Mode+0x30>
10003e36:	4685                	li	a3,1
10003e38:	b75d                	j	10003dde <RF_2G4_DescInit_Mode+0x6c>

10003e3a <RF_2G4_UpdateDesc_TxCommon>:
10003e3a:	20002537          	lui	a0,0x20002
10003e3e:	ea450513          	addi	a0,a0,-348 # 20001ea4 <rf_2g4_tx_pkt_desc>
10003e42:	200027b7          	lui	a5,0x20002
10003e46:	e4c78793          	addi	a5,a5,-436 # 20001e4c <rf_2g4_preamble>
10003e4a:	c11c                	sw	a5,0(a0)
10003e4c:	200026b7          	lui	a3,0x20002
10003e50:	e1068693          	addi	a3,a3,-496 # 20001e10 <rf_2g4_mgr>
10003e54:	0036c703          	lbu	a4,3(a3)
10003e58:	070e                	slli	a4,a4,0x3
10003e5a:	177d                	addi	a4,a4,-1
10003e5c:	0742                	slli	a4,a4,0x10
10003e5e:	6605                	lui	a2,0x1
10003e60:	8f51                	or	a4,a4,a2
10003e62:	c158                	sw	a4,4(a0)
10003e64:	00468793          	addi	a5,a3,4
10003e68:	c51c                	sw	a5,8(a0)
10003e6a:	00c6c783          	lbu	a5,12(a3)
10003e6e:	078e                	slli	a5,a5,0x3
10003e70:	17fd                	addi	a5,a5,-1
10003e72:	07c2                	slli	a5,a5,0x10
10003e74:	8fd1                	or	a5,a5,a2
10003e76:	c55c                	sw	a5,12(a0)
10003e78:	0521                	addi	a0,a0,8
10003e7a:	8082                	ret

10003e7c <RF_2G4_UpdateDesc_TxPkt>:
10003e7c:	1131                	addi	sp,sp,-20
10003e7e:	c806                	sw	ra,16(sp)
10003e80:	c622                	sw	s0,12(sp)
10003e82:	c426                	sw	s1,8(sp)
10003e84:	20002437          	lui	s0,0x20002
10003e88:	e1040413          	addi	s0,s0,-496 # 20001e10 <rf_2g4_mgr>
10003e8c:	00f44783          	lbu	a5,15(s0)
10003e90:	079a                	slli	a5,a5,0x6
10003e92:	0407f793          	andi	a5,a5,64
10003e96:	c03e                	sw	a5,0(sp)
10003e98:	01244783          	lbu	a5,18(s0)
10003e9c:	0792                	slli	a5,a5,0x4
10003e9e:	8bc1                	andi	a5,a5,16
10003ea0:	c23e                	sw	a5,4(sp)
10003ea2:	00179493          	slli	s1,a5,0x1
10003ea6:	3f51                	jal	10003e3a <RF_2G4_UpdateDesc_TxCommon>
10003ea8:	00850713          	addi	a4,a0,8
10003eac:	505c                	lw	a5,36(s0)
10003eae:	0087d693          	srli	a3,a5,0x8
10003eb2:	02344603          	lbu	a2,35(s0)
10003eb6:	0ff7f793          	zext.b	a5,a5
10003eba:	07a2                	slli	a5,a5,0x8
10003ebc:	8fd1                	or	a5,a5,a2
10003ebe:	40f687b3          	sub	a5,a3,a5
10003ec2:	200026b7          	lui	a3,0x20002
10003ec6:	eaf69023          	sh	a5,-352(a3) # 20001ea0 <rf_2g4_trans_len>
10003eca:	01c44783          	lbu	a5,28(s0)
10003ece:	c7b5                	beqz	a5,10003f3a <RF_2G4_UpdateDesc_TxPkt+0xbe>
10003ed0:	200027b7          	lui	a5,0x20002
10003ed4:	e2d7c783          	lbu	a5,-467(a5) # 20001e2d <rf_2g4_mgr+0x1d>
10003ed8:	c79d                	beqz	a5,10003f06 <RF_2G4_UpdateDesc_TxPkt+0x8a>
10003eda:	20002737          	lui	a4,0x20002
10003ede:	e1070713          	addi	a4,a4,-496 # 20001e10 <rf_2g4_mgr>
10003ee2:	01e70793          	addi	a5,a4,30
10003ee6:	c51c                	sw	a5,8(a0)
10003ee8:	01d74783          	lbu	a5,29(a4)
10003eec:	17fd                	addi	a5,a5,-1
10003eee:	07c2                	slli	a5,a5,0x10
10003ef0:	01174703          	lbu	a4,17(a4)
10003ef4:	8f45                	or	a4,a4,s1
10003ef6:	8fd9                	or	a5,a5,a4
10003ef8:	4702                	lw	a4,0(sp)
10003efa:	8fd9                	or	a5,a5,a4
10003efc:	6705                	lui	a4,0x1
10003efe:	8fd9                	or	a5,a5,a4
10003f00:	c55c                	sw	a5,12(a0)
10003f02:	01050713          	addi	a4,a0,16
10003f06:	200027b7          	lui	a5,0x20002
10003f0a:	ea078793          	addi	a5,a5,-352 # 20001ea0 <rf_2g4_trans_len>
10003f0e:	c31c                	sw	a5,0(a4)
10003f10:	200026b7          	lui	a3,0x20002
10003f14:	e1068693          	addi	a3,a3,-496 # 20001e10 <rf_2g4_mgr>
10003f18:	01c6c783          	lbu	a5,28(a3)
10003f1c:	17fd                	addi	a5,a5,-1
10003f1e:	07c2                	slli	a5,a5,0x10
10003f20:	0116c603          	lbu	a2,17(a3)
10003f24:	8e45                	or	a2,a2,s1
10003f26:	8fd1                	or	a5,a5,a2
10003f28:	4602                	lw	a2,0(sp)
10003f2a:	8fd1                	or	a5,a5,a2
10003f2c:	6605                	lui	a2,0x1
10003f2e:	8fd1                	or	a5,a5,a2
10003f30:	c35c                	sw	a5,4(a4)
10003f32:	01f6c783          	lbu	a5,31(a3)
10003f36:	ebb9                	bnez	a5,10003f8c <RF_2G4_UpdateDesc_TxPkt+0x110>
10003f38:	0721                	addi	a4,a4,8 # 1008 <__STACK_SIZE+0xd08>
10003f3a:	200026b7          	lui	a3,0x20002
10003f3e:	e1068693          	addi	a3,a3,-496 # 20001e10 <rf_2g4_mgr>
10003f42:	0236c603          	lbu	a2,35(a3)
10003f46:	0246c783          	lbu	a5,36(a3)
10003f4a:	07a2                	slli	a5,a5,0x8
10003f4c:	8fd1                	or	a5,a5,a2
10003f4e:	20002637          	lui	a2,0x20002
10003f52:	e0c62603          	lw	a2,-500(a2) # 20001e0c <rf_2g4_fifo>
10003f56:	97b2                	add	a5,a5,a2
10003f58:	c31c                	sw	a5,0(a4)
10003f5a:	200027b7          	lui	a5,0x20002
10003f5e:	ea07d783          	lhu	a5,-352(a5) # 20001ea0 <rf_2g4_trans_len>
10003f62:	078e                	slli	a5,a5,0x3
10003f64:	17fd                	addi	a5,a5,-1
10003f66:	07c2                	slli	a5,a5,0x10
10003f68:	0116c683          	lbu	a3,17(a3)
10003f6c:	8cd5                	or	s1,s1,a3
10003f6e:	8fc5                	or	a5,a5,s1
10003f70:	4692                	lw	a3,4(sp)
10003f72:	8fd5                	or	a5,a5,a3
10003f74:	4682                	lw	a3,0(sp)
10003f76:	8fd5                	or	a5,a5,a3
10003f78:	6685                	lui	a3,0x1
10003f7a:	8fd5                	or	a5,a5,a3
10003f7c:	0087e793          	ori	a5,a5,8
10003f80:	c35c                	sw	a5,4(a4)
10003f82:	40c2                	lw	ra,16(sp)
10003f84:	4432                	lw	s0,12(sp)
10003f86:	44a2                	lw	s1,8(sp)
10003f88:	0151                	addi	sp,sp,20
10003f8a:	8082                	ret
10003f8c:	200026b7          	lui	a3,0x20002
10003f90:	e1068693          	addi	a3,a3,-496 # 20001e10 <rf_2g4_mgr>
10003f94:	02068793          	addi	a5,a3,32
10003f98:	c71c                	sw	a5,8(a4)
10003f9a:	01f6c783          	lbu	a5,31(a3)
10003f9e:	17fd                	addi	a5,a5,-1
10003fa0:	07c2                	slli	a5,a5,0x10
10003fa2:	0116c683          	lbu	a3,17(a3)
10003fa6:	8ec5                	or	a3,a3,s1
10003fa8:	8fd5                	or	a5,a5,a3
10003faa:	4682                	lw	a3,0(sp)
10003fac:	8fd5                	or	a5,a5,a3
10003fae:	6685                	lui	a3,0x1
10003fb0:	8fd5                	or	a5,a5,a3
10003fb2:	c75c                	sw	a5,12(a4)
10003fb4:	0741                	addi	a4,a4,16
10003fb6:	b751                	j	10003f3a <RF_2G4_UpdateDesc_TxPkt+0xbe>

10003fb8 <reverse8>:
10003fb8:	00151793          	slli	a5,a0,0x1
10003fbc:	8505                	srai	a0,a0,0x1
10003fbe:	05557713          	andi	a4,a0,85
10003fc2:	0aa7f513          	andi	a0,a5,170
10003fc6:	8d59                	or	a0,a0,a4
10003fc8:	00251793          	slli	a5,a0,0x2
10003fcc:	8509                	srai	a0,a0,0x2
10003fce:	03357513          	andi	a0,a0,51
10003fd2:	0cc7f793          	andi	a5,a5,204
10003fd6:	8d5d                	or	a0,a0,a5
10003fd8:	00451793          	slli	a5,a0,0x4
10003fdc:	8111                	srli	a0,a0,0x4
10003fde:	8d5d                	or	a0,a0,a5
10003fe0:	0ff57513          	zext.b	a0,a0
10003fe4:	8082                	ret

10003fe6 <omw_svc_2g4_set_phy_divisor>:
10003fe6:	87aa                	mv	a5,a0
10003fe8:	e111                	bnez	a0,10003fec <omw_svc_2g4_set_phy_divisor+0x6>
10003fea:	4785                	li	a5,1
10003fec:	0ff7f793          	zext.b	a5,a5
10003ff0:	20002737          	lui	a4,0x20002
10003ff4:	e1274683          	lbu	a3,-494(a4) # 20001e12 <rf_2g4_mgr+0x2>
10003ff8:	4705                	li	a4,1
10003ffa:	04d77163          	bgeu	a4,a3,1000403c <omw_svc_2g4_set_phy_divisor+0x56>
10003ffe:	00279713          	slli	a4,a5,0x2
10004002:	973e                	add	a4,a4,a5
10004004:	0746                	slli	a4,a4,0x11
10004006:	6695                	lui	a3,0x5
10004008:	06a1                	addi	a3,a3,8 # 5008 <__RAM_SIZE+0x1008>
1000400a:	8f55                	or	a4,a4,a3
1000400c:	200006b7          	lui	a3,0x20000
10004010:	2ae6aa23          	sw	a4,692(a3) # 200002b4 <rf_common_desc_tx_end_delay+0x4>
10004014:	4705                	li	a4,1
10004016:	02a77b63          	bgeu	a4,a0,1000404c <omw_svc_2g4_set_phy_divisor+0x66>
1000401a:	0ff78693          	addi	a3,a5,255
1000401e:	42001737          	lui	a4,0x42001
10004022:	06d71823          	sh	a3,112(a4) # 42001070 <__StackTop+0x21ffd070>
10004026:	42000737          	lui	a4,0x42000
1000402a:	4685                	li	a3,1
1000402c:	0cd707a3          	sb	a3,207(a4) # 420000cf <__StackTop+0x21ffc0cf>
10004030:	6741                	lui	a4,0x10
10004032:	97ba                	add	a5,a5,a4
10004034:	42000737          	lui	a4,0x42000
10004038:	cf7c                	sw	a5,92(a4)
1000403a:	8082                	ret
1000403c:	00279713          	slli	a4,a5,0x2
10004040:	973e                	add	a4,a4,a5
10004042:	0742                	slli	a4,a4,0x10
10004044:	6695                	lui	a3,0x5
10004046:	06a1                	addi	a3,a3,8 # 5008 <__RAM_SIZE+0x1008>
10004048:	8f55                	or	a4,a4,a3
1000404a:	b7c9                	j	1000400c <omw_svc_2g4_set_phy_divisor+0x26>
1000404c:	42001737          	lui	a4,0x42001
10004050:	06071823          	sh	zero,112(a4) # 42001070 <__StackTop+0x21ffd070>
10004054:	42000737          	lui	a4,0x42000
10004058:	0c0707a3          	sb	zero,207(a4) # 420000cf <__StackTop+0x21ffc0cf>
1000405c:	bfd1                	j	10004030 <omw_svc_2g4_set_phy_divisor+0x4a>

1000405e <RF_2G4_PrepareStart>:
1000405e:	1151                	addi	sp,sp,-12
10004060:	c406                	sw	ra,8(sp)
10004062:	c222                	sw	s0,4(sp)
10004064:	c026                	sw	s1,0(sp)
10004066:	20002437          	lui	s0,0x20002
1000406a:	e1040413          	addi	s0,s0,-496 # 20001e10 <rf_2g4_mgr>
1000406e:	00244703          	lbu	a4,2(s0)
10004072:	100057b7          	lui	a5,0x10005
10004076:	72c78793          	addi	a5,a5,1836 # 1000572c <freq_ratios>
1000407a:	97ba                	add	a5,a5,a4
1000407c:	0007c503          	lbu	a0,0(a5)
10004080:	379d                	jal	10003fe6 <omw_svc_2g4_set_phy_divisor>
10004082:	4048                	lw	a0,4(s0)
10004084:	0fffd097          	auipc	ra,0xfffd
10004088:	b62080e7          	jalr	-1182(ra) # 20000be6 <omw_svc_2g4_set_access_word>
1000408c:	01344783          	lbu	a5,19(s0)
10004090:	420004b7          	lui	s1,0x42000
10004094:	ccdc                	sw	a5,28(s1)
10004096:	485c                	lw	a5,20(s0)
10004098:	d09c                	sw	a5,32(s1)
1000409a:	4c1c                	lw	a5,24(s0)
1000409c:	d0dc                	sw	a5,36(s1)
1000409e:	01c44783          	lbu	a5,28(s0)
100040a2:	04f48a23          	sb	a5,84(s1) # 42000054 <__StackTop+0x21ffc054>
100040a6:	20002537          	lui	a0,0x20002
100040aa:	f0c50513          	addi	a0,a0,-244 # 20001f0c <rf_common_desc_modem_tx>
100040ae:	31d1                	jal	10003d72 <RF_2G4_DescInit_Mode>
100040b0:	20002537          	lui	a0,0x20002
100040b4:	ef450513          	addi	a0,a0,-268 # 20001ef4 <rf_common_desc_modem_rx>
100040b8:	396d                	jal	10003d72 <RF_2G4_DescInit_Mode>
100040ba:	01044783          	lbu	a5,16(s0)
100040be:	00f49a23          	sh	a5,20(s1)
100040c2:	00045583          	lhu	a1,0(s0)
100040c6:	20000537          	lui	a0,0x20000
100040ca:	44c50513          	addi	a0,a0,1100 # 2000044c <rf_common_desc_tx_setfreq>
100040ce:	0fffd097          	auipc	ra,0xfffd
100040d2:	07a080e7          	jalr	122(ra) # 20001148 <RADIO_CommonDescInit_SetFreq>
100040d6:	00045583          	lhu	a1,0(s0)
100040da:	20000537          	lui	a0,0x20000
100040de:	3bc50513          	addi	a0,a0,956 # 200003bc <rf_common_desc_rx_setfreq>
100040e2:	0fffd097          	auipc	ra,0xfffd
100040e6:	066080e7          	jalr	102(ra) # 20001148 <RADIO_CommonDescInit_SetFreq>
100040ea:	200007b7          	lui	a5,0x20000
100040ee:	16078793          	addi	a5,a5,352 # 20000160 <rf_2g4_common_desc_pll_delay>
100040f2:	0047d703          	lhu	a4,4(a5)
100040f6:	001e06b7          	lui	a3,0x1e0
100040fa:	8f55                	or	a4,a4,a3
100040fc:	c3d8                	sw	a4,4(a5)
100040fe:	20000737          	lui	a4,0x20000
10004102:	200027b7          	lui	a5,0x20002
10004106:	ea478793          	addi	a5,a5,-348 # 20001ea4 <rf_2g4_tx_pkt_desc>
1000410a:	1ef72823          	sw	a5,496(a4) # 200001f0 <rf_call_desc_list_tx_process+0x38>
1000410e:	20000737          	lui	a4,0x20000
10004112:	200027b7          	lui	a5,0x20002
10004116:	e5c78793          	addi	a5,a5,-420 # 20001e5c <rf_2g4_rx_pkt_desc>
1000411a:	18f72c23          	sw	a5,408(a4) # 20000198 <rf_call_desc_list_rx_process+0x30>
1000411e:	4cbc                	lw	a5,88(s1)
10004120:	83a1                	srli	a5,a5,0x8
10004122:	8b85                	andi	a5,a5,1
10004124:	00444703          	lbu	a4,4(s0)
10004128:	8b05                	andi	a4,a4,1
1000412a:	05500693          	li	a3,85
1000412e:	02e78f63          	beq	a5,a4,1000416c <RF_2G4_PrepareStart+0x10e>
10004132:	200027b7          	lui	a5,0x20002
10004136:	e137c703          	lbu	a4,-493(a5) # 20001e13 <rf_2g4_mgr+0x3>
1000413a:	cb19                	beqz	a4,10004150 <RF_2G4_PrepareStart+0xf2>
1000413c:	200027b7          	lui	a5,0x20002
10004140:	e4c78793          	addi	a5,a5,-436 # 20001e4c <rf_2g4_preamble>
10004144:	973e                	add	a4,a4,a5
10004146:	00d78023          	sb	a3,0(a5)
1000414a:	0785                	addi	a5,a5,1
1000414c:	fee79de3          	bne	a5,a4,10004146 <RF_2G4_PrepareStart+0xe8>
10004150:	200027b7          	lui	a5,0x20002
10004154:	e1078793          	addi	a5,a5,-496 # 20001e10 <rf_2g4_mgr>
10004158:	4705                	li	a4,1
1000415a:	02e787a3          	sb	a4,47(a5)
1000415e:	02078823          	sb	zero,48(a5)
10004162:	40a2                	lw	ra,8(sp)
10004164:	4412                	lw	s0,4(sp)
10004166:	4482                	lw	s1,0(sp)
10004168:	0131                	addi	sp,sp,12
1000416a:	8082                	ret
1000416c:	0aa00693          	li	a3,170
10004170:	b7c9                	j	10004132 <RF_2G4_PrepareStart+0xd4>

10004172 <RF_2G4_UpdateDesc_RxPkt>:
10004172:	1131                	addi	sp,sp,-20
10004174:	c806                	sw	ra,16(sp)
10004176:	c622                	sw	s0,12(sp)
10004178:	c426                	sw	s1,8(sp)
1000417a:	200024b7          	lui	s1,0x20002
1000417e:	e1048493          	addi	s1,s1,-496 # 20001e10 <rf_2g4_mgr>
10004182:	00f4c783          	lbu	a5,15(s1)
10004186:	079a                	slli	a5,a5,0x6
10004188:	0407f793          	andi	a5,a5,64
1000418c:	c03e                	sw	a5,0(sp)
1000418e:	0124c403          	lbu	s0,18(s1)
10004192:	0412                	slli	s0,s0,0x4
10004194:	8841                	andi	s0,s0,16
10004196:	00141713          	slli	a4,s0,0x1
1000419a:	c23a                	sw	a4,4(sp)
1000419c:	44c8                	lw	a0,12(s1)
1000419e:	8121                	srli	a0,a0,0x8
100041a0:	0542                	slli	a0,a0,0x10
100041a2:	8141                	srli	a0,a0,0x10
100041a4:	0fffd097          	auipc	ra,0xfffd
100041a8:	a2c080e7          	jalr	-1492(ra) # 20000bd0 <omw_svc_2g4_update_rx_to>
100041ac:	200027b7          	lui	a5,0x20002
100041b0:	6711                	lui	a4,0x4
100041b2:	e6e7a423          	sw	a4,-408(a5) # 20001e68 <rf_2g4_rx_pkt_desc+0xc>
100041b6:	01c4c683          	lbu	a3,28(s1)
100041ba:	c2e1                	beqz	a3,1000427a <RF_2G4_UpdateDesc_RxPkt+0x108>
100041bc:	200027b7          	lui	a5,0x20002
100041c0:	e2d7c703          	lbu	a4,-467(a5) # 20001e2d <rf_2g4_mgr+0x1d>
100041c4:	cb05                	beqz	a4,100041f4 <RF_2G4_UpdateDesc_RxPkt+0x82>
100041c6:	200027b7          	lui	a5,0x20002
100041ca:	e5c78793          	addi	a5,a5,-420 # 20001e5c <rf_2g4_rx_pkt_desc>
100041ce:	20002637          	lui	a2,0x20002
100041d2:	e1060613          	addi	a2,a2,-496 # 20001e10 <rf_2g4_mgr>
100041d6:	01e60593          	addi	a1,a2,30
100041da:	cb8c                	sw	a1,16(a5)
100041dc:	177d                	addi	a4,a4,-1 # 3fff <__STACK_SIZE+0x3cff>
100041de:	0742                	slli	a4,a4,0x10
100041e0:	01164603          	lbu	a2,17(a2)
100041e4:	8f51                	or	a4,a4,a2
100041e6:	4602                	lw	a2,0(sp)
100041e8:	8f51                	or	a4,a4,a2
100041ea:	4612                	lw	a2,4(sp)
100041ec:	8f51                	or	a4,a4,a2
100041ee:	cbd8                	sw	a4,20(a5)
100041f0:	07e1                	addi	a5,a5,24
100041f2:	a029                	j	100041fc <RF_2G4_UpdateDesc_RxPkt+0x8a>
100041f4:	200027b7          	lui	a5,0x20002
100041f8:	e6c78793          	addi	a5,a5,-404 # 20001e6c <rf_2g4_rx_pkt_desc+0x10>
100041fc:	20002737          	lui	a4,0x20002
10004200:	e1070713          	addi	a4,a4,-496 # 20001e10 <rf_2g4_mgr>
10004204:	02570613          	addi	a2,a4,37
10004208:	c390                	sw	a2,0(a5)
1000420a:	01174603          	lbu	a2,17(a4)
1000420e:	4582                	lw	a1,0(sp)
10004210:	8dd1                	or	a1,a1,a2
10004212:	4512                	lw	a0,4(sp)
10004214:	8dc9                	or	a1,a1,a0
10004216:	16fd                	addi	a3,a3,-1 # 1dffff <__ROM_SIZE+0x19ffff>
10004218:	06c2                	slli	a3,a3,0x10
1000421a:	8ecd                	or	a3,a3,a1
1000421c:	1006e693          	ori	a3,a3,256
10004220:	c3d4                	sw	a3,4(a5)
10004222:	01f74703          	lbu	a4,31(a4)
10004226:	ef1d                	bnez	a4,10004264 <RF_2G4_UpdateDesc_RxPkt+0xf2>
10004228:	07a1                	addi	a5,a5,8
1000422a:	20002737          	lui	a4,0x20002
1000422e:	e0c72703          	lw	a4,-500(a4) # 20001e0c <rf_2g4_fifo>
10004232:	c398                	sw	a4,0(a5)
10004234:	20002737          	lui	a4,0x20002
10004238:	e3072703          	lw	a4,-464(a4) # 20001e30 <rf_2g4_mgr+0x20>
1000423c:	8321                	srli	a4,a4,0x8
1000423e:	0742                	slli	a4,a4,0x10
10004240:	4692                	lw	a3,4(sp)
10004242:	8e55                	or	a2,a2,a3
10004244:	8f51                	or	a4,a4,a2
10004246:	4682                	lw	a3,0(sp)
10004248:	8f55                	or	a4,a4,a3
1000424a:	8c59                	or	s0,s0,a4
1000424c:	20046413          	ori	s0,s0,512
10004250:	c3c0                	sw	s0,4(a5)
10004252:	43d8                	lw	a4,4(a5)
10004254:	00876713          	ori	a4,a4,8
10004258:	c3d8                	sw	a4,4(a5)
1000425a:	40c2                	lw	ra,16(sp)
1000425c:	4432                	lw	s0,12(sp)
1000425e:	44a2                	lw	s1,8(sp)
10004260:	0151                	addi	sp,sp,20
10004262:	8082                	ret
10004264:	200026b7          	lui	a3,0x20002
10004268:	e3068693          	addi	a3,a3,-464 # 20001e30 <rf_2g4_mgr+0x20>
1000426c:	c794                	sw	a3,8(a5)
1000426e:	177d                	addi	a4,a4,-1
10004270:	0742                	slli	a4,a4,0x10
10004272:	8dd9                	or	a1,a1,a4
10004274:	c7cc                	sw	a1,12(a5)
10004276:	07c1                	addi	a5,a5,16
10004278:	bf4d                	j	1000422a <RF_2G4_UpdateDesc_RxPkt+0xb8>
1000427a:	200027b7          	lui	a5,0x20002
1000427e:	e5c78793          	addi	a5,a5,-420 # 20001e5c <rf_2g4_rx_pkt_desc>
10004282:	20002737          	lui	a4,0x20002
10004286:	e0c72703          	lw	a4,-500(a4) # 20001e0c <rf_2g4_fifo>
1000428a:	cb98                	sw	a4,16(a5)
1000428c:	200026b7          	lui	a3,0x20002
10004290:	e1068693          	addi	a3,a3,-496 # 20001e10 <rf_2g4_mgr>
10004294:	52d8                	lw	a4,36(a3)
10004296:	8321                	srli	a4,a4,0x8
10004298:	0742                	slli	a4,a4,0x10
1000429a:	8341                	srli	a4,a4,0x10
1000429c:	070e                	slli	a4,a4,0x3
1000429e:	177d                	addi	a4,a4,-1
100042a0:	0742                	slli	a4,a4,0x10
100042a2:	0116c683          	lbu	a3,17(a3)
100042a6:	8f55                	or	a4,a4,a3
100042a8:	8c59                	or	s0,s0,a4
100042aa:	4702                	lw	a4,0(sp)
100042ac:	8c59                	or	s0,s0,a4
100042ae:	4712                	lw	a4,4(sp)
100042b0:	8c59                	or	s0,s0,a4
100042b2:	cbc0                	sw	s0,20(a5)
100042b4:	07c1                	addi	a5,a5,16
100042b6:	bf71                	j	10004252 <RF_2G4_UpdateDesc_RxPkt+0xe0>

100042b8 <omw_svc_2g4_init>:
100042b8:	1151                	addi	sp,sp,-12
100042ba:	c406                	sw	ra,8(sp)
100042bc:	85aa                	mv	a1,a0
100042be:	200027b7          	lui	a5,0x20002
100042c2:	e9c78793          	addi	a5,a5,-356 # 20001e9c <rf_2g4_thld>
100042c6:	4709                	li	a4,2
100042c8:	00e78023          	sb	a4,0(a5)
100042cc:	00e780a3          	sb	a4,1(a5)
100042d0:	00e78123          	sb	a4,2(a5)
100042d4:	00e781a3          	sb	a4,3(a5)
100042d8:	03b00613          	li	a2,59
100042dc:	20002537          	lui	a0,0x20002
100042e0:	e1050513          	addi	a0,a0,-496 # 20001e10 <rf_2g4_mgr>
100042e4:	42d000ef          	jal	10004f10 <memcpy>
100042e8:	3c2d                	jal	10003d22 <cal_autolen_pkt_desc_offset>
100042ea:	40a2                	lw	ra,8(sp)
100042ec:	0131                	addi	sp,sp,12
100042ee:	8082                	ret

100042f0 <omw_rf_init>:
100042f0:	1151                	addi	sp,sp,-12
100042f2:	c406                	sw	ra,8(sp)
100042f4:	420006b7          	lui	a3,0x42000
100042f8:	6605                	lui	a2,0x1
100042fa:	70160793          	addi	a5,a2,1793 # 1701 <__STACK_SIZE+0x1401>
100042fe:	10f69023          	sh	a5,256(a3) # 42000100 <__StackTop+0x21ffc100>
10004302:	478d                	li	a5,3
10004304:	06f68023          	sb	a5,96(a3)
10004308:	e08007b7          	lui	a5,0xe0800
1000430c:	43d8                	lw	a4,4(a5)
1000430e:	8355                	srli	a4,a4,0x15
10004310:	00f77793          	andi	a5,a4,15
10004314:	4721                	li	a4,8
10004316:	8f1d                	sub	a4,a4,a5
10004318:	e08015b7          	lui	a1,0xe0801
1000431c:	04b5c783          	lbu	a5,75(a1) # e080104b <__StackTop+0xc07fd04b>
10004320:	0ff7f513          	zext.b	a0,a5
10004324:	0ff00793          	li	a5,255
10004328:	00e797b3          	sll	a5,a5,a4
1000432c:	fff7c793          	not	a5,a5
10004330:	8fe9                	and	a5,a5,a0
10004332:	4511                	li	a0,4
10004334:	00e51733          	sll	a4,a0,a4
10004338:	8fd9                	or	a5,a5,a4
1000433a:	0ff7f793          	zext.b	a5,a5
1000433e:	04f585a3          	sb	a5,75(a1)
10004342:	0495c783          	lbu	a5,73(a1)
10004346:	0ff7f793          	zext.b	a5,a5
1000434a:	0017e793          	ori	a5,a5,1
1000434e:	04f584a3          	sb	a5,73(a1)
10004352:	02f00713          	li	a4,47
10004356:	0ce6a623          	sw	a4,204(a3)
1000435a:	77fd                	lui	a5,0xfffff
1000435c:	70078793          	addi	a5,a5,1792 # fffff700 <__StackTop+0xdfffb700>
10004360:	00f69423          	sh	a5,8(a3)
10004364:	420017b7          	lui	a5,0x42001
10004368:	a0160613          	addi	a2,a2,-1535
1000436c:	db90                	sw	a2,48(a5)
1000436e:	0ca68723          	sb	a0,206(a3)
10004372:	02c00713          	li	a4,44
10004376:	10e79023          	sh	a4,256(a5) # 42001100 <__StackTop+0x21ffd100>
1000437a:	24ad                	jal	100045e4 <RF_OnChip_Init>
1000437c:	40a2                	lw	ra,8(sp)
1000437e:	0131                	addi	sp,sp,12
10004380:	8082                	ret

10004382 <rf_get_ad_pll_counter>:
10004382:	1131                	addi	sp,sp,-20
10004384:	c806                	sw	ra,16(sp)
10004386:	c622                	sw	s0,12(sp)
10004388:	c426                	sw	s1,8(sp)
1000438a:	c02a                	sw	a0,0(sp)
1000438c:	c22e                	sw	a1,4(sp)
1000438e:	4415                	li	s0,5
10004390:	4481                	li	s1,0
10004392:	400006b7          	lui	a3,0x40000
10004396:	1846a783          	lw	a5,388(a3) # 40000184 <__StackTop+0x1fffc184>
1000439a:	7741                	lui	a4,0xffff0
1000439c:	8ff9                	and	a5,a5,a4
1000439e:	4712                	lw	a4,4(sp)
100043a0:	8fd9                	or	a5,a5,a4
100043a2:	18f6a223          	sw	a5,388(a3)
100043a6:	4502                	lw	a0,0(sp)
100043a8:	0fffd097          	auipc	ra,0xfffd
100043ac:	ee4080e7          	jalr	-284(ra) # 2000128c <_rf_kvco_read_y>
100043b0:	94aa                	add	s1,s1,a0
100043b2:	147d                	addi	s0,s0,-1
100043b4:	fc79                	bnez	s0,10004392 <rf_get_ad_pll_counter+0x10>
100043b6:	4515                	li	a0,5
100043b8:	02a4d533          	divu	a0,s1,a0
100043bc:	40c2                	lw	ra,16(sp)
100043be:	4432                	lw	s0,12(sp)
100043c0:	44a2                	lw	s1,8(sp)
100043c2:	0151                	addi	sp,sp,20
100043c4:	8082                	ret

100043c6 <omw_set_gpadc_busy>:
100043c6:	c141                	beqz	a0,10004446 <omw_set_gpadc_busy+0x80>
100043c8:	400806b7          	lui	a3,0x40080
100043cc:	1046a703          	lw	a4,260(a3) # 40080104 <__StackTop+0x2007c104>
100043d0:	200027b7          	lui	a5,0x20002
100043d4:	f2e7a623          	sw	a4,-212(a5) # 20001f2c <bk_0x40080104>
100043d8:	42002737          	lui	a4,0x42002
100043dc:	4350                	lw	a2,4(a4)
100043de:	200027b7          	lui	a5,0x20002
100043e2:	f2c7a823          	sw	a2,-208(a5) # 20001f30 <bk_0x42002004>
100043e6:	4710                	lw	a2,8(a4)
100043e8:	200027b7          	lui	a5,0x20002
100043ec:	f2c7aa23          	sw	a2,-204(a5) # 20001f34 <bk_0x42002008>
100043f0:	471c                	lw	a5,8(a4)
100043f2:	880005b7          	lui	a1,0x88000
100043f6:	15fd                	addi	a1,a1,-1 # 87ffffff <__StackTop+0x67ffbfff>
100043f8:	8dfd                	and	a1,a1,a5
100043fa:	20002637          	lui	a2,0x20002
100043fe:	dc060613          	addi	a2,a2,-576 # 20001dc0 <g_otp_cfg>
10004402:	421c                	lw	a5,0(a2)
10004404:	8bbd                	andi	a5,a5,15
10004406:	07ee                	slli	a5,a5,0x1b
10004408:	8fcd                	or	a5,a5,a1
1000440a:	c71c                	sw	a5,8(a4)
1000440c:	1046a783          	lw	a5,260(a3)
10004410:	fffc45b7          	lui	a1,0xfffc4
10004414:	15fd                	addi	a1,a1,-1 # fffc3fff <__StackTop+0xdffbffff>
10004416:	8dfd                	and	a1,a1,a5
10004418:	00265783          	lhu	a5,2(a2)
1000441c:	8bbd                	andi	a5,a5,15
1000441e:	07ba                	slli	a5,a5,0xe
10004420:	8fcd                	or	a5,a5,a1
10004422:	10f6a223          	sw	a5,260(a3)
10004426:	1046a783          	lw	a5,260(a3)
1000442a:	7679                	lui	a2,0xffffe
1000442c:	0ff60613          	addi	a2,a2,255 # ffffe0ff <__StackTop+0xdfffa0ff>
10004430:	8ff1                	and	a5,a5,a2
10004432:	6007e793          	ori	a5,a5,1536
10004436:	10f6a223          	sw	a5,260(a3)
1000443a:	435c                	lw	a5,4(a4)
1000443c:	3017e793          	ori	a5,a5,769
10004440:	c35c                	sw	a5,4(a4)
10004442:	4505                	li	a0,1
10004444:	8082                	ret
10004446:	200027b7          	lui	a5,0x20002
1000444a:	f347a703          	lw	a4,-204(a5) # 20001f34 <bk_0x42002008>
1000444e:	420027b7          	lui	a5,0x42002
10004452:	c798                	sw	a4,8(a5)
10004454:	20002737          	lui	a4,0x20002
10004458:	f3072703          	lw	a4,-208(a4) # 20001f30 <bk_0x42002004>
1000445c:	c3d8                	sw	a4,4(a5)
1000445e:	200027b7          	lui	a5,0x20002
10004462:	f2c7a703          	lw	a4,-212(a5) # 20001f2c <bk_0x40080104>
10004466:	400807b7          	lui	a5,0x40080
1000446a:	10e7a223          	sw	a4,260(a5) # 40080104 <__StackTop+0x2007c104>
1000446e:	bfd1                	j	10004442 <omw_set_gpadc_busy+0x7c>

10004470 <omw_rf_set_tx_pwr_lvl>:
10004470:	200027b7          	lui	a5,0x20002
10004474:	f5978783          	lb	a5,-167(a5) # 20001f59 <g_rf_cfg+0x9>
10004478:	953e                	add	a0,a0,a5
1000447a:	57a5                	li	a5,-23
1000447c:	00f55363          	bge	a0,a5,10004482 <omw_rf_set_tx_pwr_lvl+0x12>
10004480:	5525                	li	a0,-23
10004482:	47b5                	li	a5,13
10004484:	00a7d363          	bge	a5,a0,1000448a <omw_rf_set_tx_pwr_lvl+0x1a>
10004488:	4535                	li	a0,13
1000448a:	01750793          	addi	a5,a0,23
1000448e:	0ff7f793          	zext.b	a5,a5
10004492:	20002737          	lui	a4,0x20002
10004496:	f5274683          	lbu	a3,-174(a4) # 20001f52 <g_rf_cfg+0x2>
1000449a:	01968593          	addi	a1,a3,25
1000449e:	0ff5f593          	zext.b	a1,a1
100044a2:	02100713          	li	a4,33
100044a6:	4601                	li	a2,0
100044a8:	00f77d63          	bgeu	a4,a5,100044c2 <omw_rf_set_tx_pwr_lvl+0x52>
100044ac:	fde78713          	addi	a4,a5,-34
100044b0:	00171613          	slli	a2,a4,0x1
100044b4:	20000737          	lui	a4,0x20000
100044b8:	53070713          	addi	a4,a4,1328 # 20000530 <rf_pwr_lvl_map_1>
100044bc:	9732                	add	a4,a4,a2
100044be:	00075603          	lhu	a2,0(a4)
100044c2:	00561713          	slli	a4,a2,0x5
100044c6:	80077713          	andi	a4,a4,-2048
100044ca:	03f67613          	andi	a2,a2,63
100044ce:	8e59                	or	a2,a2,a4
100044d0:	00168713          	addi	a4,a3,1
100044d4:	072e                	slli	a4,a4,0xb
100044d6:	06be                	slli	a3,a3,0xf
100044d8:	8ecd                	or	a3,a3,a1
100044da:	8ed9                	or	a3,a3,a4
100044dc:	00c68733          	add	a4,a3,a2
100044e0:	00179693          	slli	a3,a5,0x1
100044e4:	200007b7          	lui	a5,0x20000
100044e8:	4e478793          	addi	a5,a5,1252 # 200004e4 <rf_pwr_lvl_map_0>
100044ec:	97b6                	add	a5,a5,a3
100044ee:	0007d783          	lhu	a5,0(a5)
100044f2:	420026b7          	lui	a3,0x42002
100044f6:	08c6a583          	lw	a1,140(a3) # 4200208c <__StackTop+0x21ffe08c>
100044fa:	03f7f613          	andi	a2,a5,63
100044fe:	fffc0537          	lui	a0,0xfffc0
10004502:	7c050513          	addi	a0,a0,1984 # fffc07c0 <__StackTop+0xdffbc7c0>
10004506:	8de9                	and	a1,a1,a0
10004508:	8e4d                	or	a2,a2,a1
1000450a:	0796                	slli	a5,a5,0x5
1000450c:	8007f793          	andi	a5,a5,-2048
10004510:	8fd1                	or	a5,a5,a2
10004512:	08f6a623          	sw	a5,140(a3)
10004516:	469c                	lw	a5,8(a3)
10004518:	fff80637          	lui	a2,0xfff80
1000451c:	7c060613          	addi	a2,a2,1984 # fff807c0 <__StackTop+0xdff7c7c0>
10004520:	8ff1                	and	a5,a5,a2
10004522:	8fd9                	or	a5,a5,a4
10004524:	c69c                	sw	a5,8(a3)
10004526:	200007b7          	lui	a5,0x20000
1000452a:	44c78793          	addi	a5,a5,1100 # 2000044c <rf_common_desc_tx_setfreq>
1000452e:	00b75693          	srli	a3,a4,0xb
10004532:	8abd                	andi	a3,a3,15
10004534:	06ce                	slli	a3,a3,0x13
10004536:	5bcc                	lw	a1,52(a5)
10004538:	ff010637          	lui	a2,0xff010
1000453c:	167d                	addi	a2,a2,-1 # ff00ffff <__StackTop+0xdf00bfff>
1000453e:	8df1                	and	a1,a1,a2
10004540:	8ecd                	or	a3,a3,a1
10004542:	dbd4                	sw	a3,52(a5)
10004544:	00f75693          	srli	a3,a4,0xf
10004548:	8a85                	andi	a3,a3,1
1000454a:	06de                	slli	a3,a3,0x17
1000454c:	5fcc                	lw	a1,60(a5)
1000454e:	8df1                	and	a1,a1,a2
10004550:	8ecd                	or	a3,a3,a1
10004552:	dfd4                	sw	a3,60(a5)
10004554:	000706b7          	lui	a3,0x70
10004558:	8f75                	and	a4,a4,a3
1000455a:	43f4                	lw	a3,68(a5)
1000455c:	8e75                	and	a2,a2,a3
1000455e:	8f51                	or	a4,a4,a2
10004560:	c3f8                	sw	a4,68(a5)
10004562:	4501                	li	a0,0
10004564:	8082                	ret

10004566 <PMU_OnChip_Init>:
10004566:	1151                	addi	sp,sp,-12
10004568:	c406                	sw	ra,8(sp)
1000456a:	21a5                	jal	100049d2 <omw_rf_cal>
1000456c:	400807b7          	lui	a5,0x40080
10004570:	1107a703          	lw	a4,272(a5) # 40080110 <__StackTop+0x2007c110>
10004574:	00776713          	ori	a4,a4,7
10004578:	10e7a823          	sw	a4,272(a5)
1000457c:	6725                	lui	a4,0x9
1000457e:	64270713          	addi	a4,a4,1602 # 9642 <dev_light.c.85bcf8c2+0x1f2>
10004582:	d3b8                	sw	a4,96(a5)
10004584:	6719                	lui	a4,0x6
10004586:	bab70713          	addi	a4,a4,-1109 # 5bab <settings.c.40b7aa1a+0xf7>
1000458a:	10e7a623          	sw	a4,268(a5)
1000458e:	21290737          	lui	a4,0x21290
10004592:	177d                	addi	a4,a4,-1 # 2128ffff <__StackTop+0x128bfff>
10004594:	c798                	sw	a4,8(a5)
10004596:	1107a703          	lw	a4,272(a5)
1000459a:	ff0386b7          	lui	a3,0xff038
1000459e:	7ff68693          	addi	a3,a3,2047 # ff0387ff <__StackTop+0xdf0347ff>
100045a2:	8f75                	and	a4,a4,a3
100045a4:	00d046b7          	lui	a3,0xd04
100045a8:	8f55                	or	a4,a4,a3
100045aa:	10e7a823          	sw	a4,272(a5)
100045ae:	40a2                	lw	ra,8(sp)
100045b0:	0131                	addi	sp,sp,12
100045b2:	8082                	ret

100045b4 <Radio_OnChip_Set_Freq_Sw>:
100045b4:	0505                	addi	a0,a0,1
100045b6:	4719                	li	a4,6
100045b8:	02e547b3          	div	a5,a0,a4
100045bc:	0c878793          	addi	a5,a5,200
100045c0:	07d2                	slli	a5,a5,0x14
100045c2:	02e56533          	rem	a0,a0,a4
100045c6:	0002b737          	lui	a4,0x2b
100045ca:	aaa70713          	addi	a4,a4,-1366 # 2aaaa <hal_clock.c.3991232a+0x11c82>
100045ce:	02e50533          	mul	a0,a0,a4
100045d2:	8fc9                	or	a5,a5,a0
100045d4:	8385                	srli	a5,a5,0x1
100045d6:	80000737          	lui	a4,0x80000
100045da:	8fd9                	or	a5,a5,a4
100045dc:	42001737          	lui	a4,0x42001
100045e0:	d35c                	sw	a5,36(a4)
100045e2:	8082                	ret

100045e4 <RF_OnChip_Init>:
100045e4:	fcc10113          	addi	sp,sp,-52
100045e8:	d806                	sw	ra,48(sp)
100045ea:	d622                	sw	s0,44(sp)
100045ec:	d426                	sw	s1,40(sp)
100045ee:	0fffd097          	auipc	ra,0xfffd
100045f2:	ffa080e7          	jalr	-6(ra) # 200015e8 <RF_OnChip_Base_Init>
100045f6:	200025b7          	lui	a1,0x20002
100045fa:	f5058593          	addi	a1,a1,-176 # 20001f50 <g_rf_cfg>
100045fe:	0025c703          	lbu	a4,2(a1)
10004602:	20000537          	lui	a0,0x20000
10004606:	3ac50513          	addi	a0,a0,940 # 200003ac <rf_common_desc_rftx_on>
1000460a:	4154                	lw	a3,4(a0)
1000460c:	ff0107b7          	lui	a5,0xff010
10004610:	17fd                	addi	a5,a5,-1 # ff00ffff <__StackTop+0xdf00bfff>
10004612:	8efd                	and	a3,a3,a5
10004614:	01970613          	addi	a2,a4,25 # 42001019 <__StackTop+0x21ffd019>
10004618:	0ff67613          	zext.b	a2,a2
1000461c:	0642                	slli	a2,a2,0x10
1000461e:	8ed1                	or	a3,a3,a2
10004620:	c154                	sw	a3,4(a0)
10004622:	20000637          	lui	a2,0x20000
10004626:	39c60613          	addi	a2,a2,924 # 2000039c <rf_common_desc_rftx_off>
1000462a:	4254                	lw	a3,4(a2)
1000462c:	8efd                	and	a3,a3,a5
1000462e:	0055c503          	lbu	a0,5(a1)
10004632:	0542                	slli	a0,a0,0x10
10004634:	8ec9                	or	a3,a3,a0
10004636:	c254                	sw	a3,4(a2)
10004638:	20000537          	lui	a0,0x20000
1000463c:	44c50613          	addi	a2,a0,1100 # 2000044c <rf_common_desc_tx_setfreq>
10004640:	4674                	lw	a3,76(a2)
10004642:	8efd                	and	a3,a3,a5
10004644:	0065c303          	lbu	t1,6(a1)
10004648:	0342                	slli	t1,t1,0x10
1000464a:	0066e6b3          	or	a3,a3,t1
1000464e:	c674                	sw	a3,76(a2)
10004650:	00170393          	addi	t2,a4,1
10004654:	0ff3f693          	zext.b	a3,t2
10004658:	03462303          	lw	t1,52(a2)
1000465c:	00f37333          	and	t1,t1,a5
10004660:	00168293          	addi	t0,a3,1 # d04001 <__ROM_SIZE+0xcc4001>
10004664:	02ce                	slli	t0,t0,0x13
10004666:	00536333          	or	t1,t1,t0
1000466a:	02662a23          	sw	t1,52(a2)
1000466e:	03c62283          	lw	t0,60(a2)
10004672:	00f2f2b3          	and	t0,t0,a5
10004676:	01769413          	slli	s0,a3,0x17
1000467a:	00ff0337          	lui	t1,0xff0
1000467e:	00647433          	and	s0,s0,t1
10004682:	0082e2b3          	or	t0,t0,s0
10004686:	02562e23          	sw	t0,60(a2)
1000468a:	04462283          	lw	t0,68(a2)
1000468e:	00f2f2b3          	and	t0,t0,a5
10004692:	8285                	srli	a3,a3,0x1
10004694:	06c2                	slli	a3,a3,0x10
10004696:	00d2e6b3          	or	a3,t0,a3
1000469a:	c274                	sw	a3,68(a2)
1000469c:	200006b7          	lui	a3,0x20000
100046a0:	3bc68693          	addi	a3,a3,956 # 200003bc <rf_common_desc_rx_setfreq>
100046a4:	0346a283          	lw	t0,52(a3)
100046a8:	00f2f2b3          	and	t0,t0,a5
100046ac:	03ce                	slli	t2,t2,0x13
100046ae:	0072e2b3          	or	t0,t0,t2
100046b2:	0256aa23          	sw	t0,52(a3)
100046b6:	03c6a283          	lw	t0,60(a3)
100046ba:	00f2f2b3          	and	t0,t0,a5
100046be:	01771393          	slli	t2,a4,0x17
100046c2:	0063f3b3          	and	t2,t2,t1
100046c6:	0072e2b3          	or	t0,t0,t2
100046ca:	0256ae23          	sw	t0,60(a3)
100046ce:	0446a283          	lw	t0,68(a3)
100046d2:	00f2f2b3          	and	t0,t0,a5
100046d6:	00175393          	srli	t2,a4,0x1
100046da:	03c2                	slli	t2,t2,0x10
100046dc:	0072e2b3          	or	t0,t0,t2
100046e0:	0456a223          	sw	t0,68(a3)
100046e4:	1779                	addi	a4,a4,-2
100046e6:	0ff77713          	zext.b	a4,a4
100046ea:	200006b7          	lui	a3,0x20000
100046ee:	37c68693          	addi	a3,a3,892 # 2000037c <rf_common_desc_rfrx_on>
100046f2:	00c6a283          	lw	t0,12(a3)
100046f6:	00f2f2b3          	and	t0,t0,a5
100046fa:	01771393          	slli	t2,a4,0x17
100046fe:	0063f3b3          	and	t2,t2,t1
10004702:	0072e2b3          	or	t0,t0,t2
10004706:	0056a623          	sw	t0,12(a3)
1000470a:	0146a283          	lw	t0,20(a3)
1000470e:	00f2f2b3          	and	t0,t0,a5
10004712:	8305                	srli	a4,a4,0x1
10004714:	0742                	slli	a4,a4,0x10
10004716:	00e2e733          	or	a4,t0,a4
1000471a:	cad8                	sw	a4,20(a3)
1000471c:	0035c703          	lbu	a4,3(a1)
10004720:	200006b7          	lui	a3,0x20000
10004724:	35c68693          	addi	a3,a3,860 # 2000035c <rf_common_desc_rfrx_off>
10004728:	42cc                	lw	a1,4(a3)
1000472a:	8dfd                	and	a1,a1,a5
1000472c:	01771293          	slli	t0,a4,0x17
10004730:	0062f333          	and	t1,t0,t1
10004734:	0065e333          	or	t1,a1,t1
10004738:	0066a223          	sw	t1,4(a3)
1000473c:	46cc                	lw	a1,12(a3)
1000473e:	8fed                	and	a5,a5,a1
10004740:	8305                	srli	a4,a4,0x1
10004742:	0742                	slli	a4,a4,0x10
10004744:	8f5d                	or	a4,a4,a5
10004746:	c6d8                	sw	a4,12(a3)
10004748:	42001737          	lui	a4,0x42001
1000474c:	4b3c                	lw	a5,80(a4)
1000474e:	0207e793          	ori	a5,a5,32
10004752:	cb3c                	sw	a5,80(a4)
10004754:	6785                	lui	a5,0x1
10004756:	40778793          	addi	a5,a5,1031 # 1407 <__STACK_SIZE+0x1107>
1000475a:	02f11223          	sh	a5,36(sp)
1000475e:	02100793          	li	a5,33
10004762:	02f10323          	sb	a5,38(sp)
10004766:	420027b7          	lui	a5,0x42002
1000476a:	60600713          	li	a4,1542
1000476e:	cbd8                	sw	a4,20(a5)
10004770:	400006b7          	lui	a3,0x40000
10004774:	1846a783          	lw	a5,388(a3) # 40000184 <__StackTop+0x1fffc184>
10004778:	7701                	lui	a4,0xfffe0
1000477a:	8ff9                	and	a5,a5,a4
1000477c:	6741                	lui	a4,0x10
1000477e:	20070713          	addi	a4,a4,512 # 10200 <driver_sys.c.af1df280+0x139>
10004782:	8fd9                	or	a5,a5,a4
10004784:	18f6a223          	sw	a5,388(a3)
10004788:	8660b7b7          	lui	a5,0x8660b
1000478c:	53878793          	addi	a5,a5,1336 # 8660b538 <__StackTop+0x66607538>
10004790:	c21c                	sw	a5,0(a2)
10004792:	44c50513          	addi	a0,a0,1100
10004796:	0fffd097          	auipc	ra,0xfffd
1000479a:	b92080e7          	jalr	-1134(ra) # 20001328 <start_await_dma>
1000479e:	200027b7          	lui	a5,0x20002
100047a2:	f3c78793          	addi	a5,a5,-196 # 20001f3c <g_hp>
100047a6:	cc3e                	sw	a5,24(sp)
100047a8:	105c                	addi	a5,sp,36
100047aa:	ce3e                	sw	a5,28(sp)
100047ac:	6785                	lui	a5,0x1
100047ae:	80078793          	addi	a5,a5,-2048 # 800 <__STACK_SIZE+0x500>
100047b2:	d03e                	sw	a5,32(sp)
100047b4:	a29d                	j	1000491a <RF_OnChip_Init+0x336>
100047b6:	4789                	li	a5,2
100047b8:	4702                	lw	a4,0(sp)
100047ba:	12e7c463          	blt	a5,a4,100048e2 <RF_OnChip_Init+0x2fe>
100047be:	47f2                	lw	a5,28(sp)
100047c0:	0007c503          	lbu	a0,0(a5)
100047c4:	3bc5                	jal	100045b4 <Radio_OnChip_Set_Freq_Sw>
100047c6:	42002437          	lui	s0,0x42002
100047ca:	00042c23          	sw	zero,24(s0) # 42002018 <__StackTop+0x21ffe018>
100047ce:	4785                	li	a5,1
100047d0:	cc1c                	sw	a5,24(s0)
100047d2:	470d                	li	a4,3
100047d4:	cc18                	sw	a4,24(s0)
100047d6:	cc1c                	sw	a5,24(s0)
100047d8:	0c800513          	li	a0,200
100047dc:	0fffc097          	auipc	ra,0xfffc
100047e0:	3c0080e7          	jalr	960(ra) # 20000b9c <delay_us>
100047e4:	4c5c                	lw	a5,28(s0)
100047e6:	0002c737          	lui	a4,0x2c
100047ea:	8fd9                	or	a5,a5,a4
100047ec:	cc5c                	sw	a5,28(s0)
100047ee:	67a5                	lui	a5,0x9
100047f0:	80278793          	addi	a5,a5,-2046 # 8802 <dev_radar.c.b120970f+0x2b9>
100047f4:	0cf42a23          	sw	a5,212(s0)
100047f8:	4c5c                	lw	a5,28(s0)
100047fa:	83b9                	srli	a5,a5,0xe
100047fc:	8b8d                	andi	a5,a5,3
100047fe:	5702                	lw	a4,32(sp)
10004800:	00f714b3          	sll	s1,a4,a5
10004804:	01049713          	slli	a4,s1,0x10
10004808:	8341                	srli	a4,a4,0x10
1000480a:	19c00593          	li	a1,412
1000480e:	c23a                	sw	a4,4(sp)
10004810:	853a                	mv	a0,a4
10004812:	3e85                	jal	10004382 <rf_get_ad_pll_counter>
10004814:	c42a                	sw	a0,8(sp)
10004816:	26400593          	li	a1,612
1000481a:	4512                	lw	a0,4(sp)
1000481c:	369d                	jal	10004382 <rf_get_ad_pll_counter>
1000481e:	4c5c                	lw	a5,28(s0)
10004820:	7701                	lui	a4,0xfffe0
10004822:	177d                	addi	a4,a4,-1 # fffdffff <__StackTop+0xdffdbfff>
10004824:	8ff9                	and	a5,a5,a4
10004826:	cc5c                	sw	a5,28(s0)
10004828:	67a5                	lui	a5,0x9
1000482a:	81978793          	addi	a5,a5,-2023 # 8819 <dev_radar.c.b120970f+0x2d0>
1000482e:	0cf42a23          	sw	a5,212(s0)
10004832:	47a2                	lw	a5,8(sp)
10004834:	8d1d                	sub	a0,a0,a5
10004836:	00151793          	slli	a5,a0,0x1
1000483a:	953e                	add	a0,a0,a5
1000483c:	050a                	slli	a0,a0,0x2
1000483e:	00549713          	slli	a4,s1,0x5
10004842:	8f05                	sub	a4,a4,s1
10004844:	070a                	slli	a4,a4,0x2
10004846:	9726                	add	a4,a4,s1
10004848:	02a75733          	divu	a4,a4,a0
1000484c:	4329                	li	t1,10
1000484e:	026777b3          	remu	a5,a4,t1
10004852:	0057b793          	sltiu	a5,a5,5
10004856:	0017c793          	xori	a5,a5,1
1000485a:	02675733          	divu	a4,a4,t1
1000485e:	973e                	add	a4,a4,a5
10004860:	0ff77713          	zext.b	a4,a4
10004864:	4462                	lw	s0,24(sp)
10004866:	85a2                	mv	a1,s0
10004868:	00e40123          	sb	a4,2(s0)
1000486c:	0fa00793          	li	a5,250
10004870:	02f487b3          	mul	a5,s1,a5
10004874:	02a7d7b3          	divu	a5,a5,a0
10004878:	0267f6b3          	remu	a3,a5,t1
1000487c:	0056b693          	sltiu	a3,a3,5
10004880:	0016c693          	xori	a3,a3,1
10004884:	0267d7b3          	divu	a5,a5,t1
10004888:	97b6                	add	a5,a5,a3
1000488a:	0ff7f693          	zext.b	a3,a5
1000488e:	00d40023          	sb	a3,0(s0)
10004892:	1f400793          	li	a5,500
10004896:	02f487b3          	mul	a5,s1,a5
1000489a:	02a7d7b3          	divu	a5,a5,a0
1000489e:	0267f633          	remu	a2,a5,t1
100048a2:	00563613          	sltiu	a2,a2,5
100048a6:	00164613          	xori	a2,a2,1
100048aa:	0267d7b3          	divu	a5,a5,t1
100048ae:	97b2                	add	a5,a5,a2
100048b0:	0ff7f793          	zext.b	a5,a5
100048b4:	00f400a3          	sb	a5,1(s0)
100048b8:	fc068613          	addi	a2,a3,-64
100048bc:	0ff67613          	zext.b	a2,a2
100048c0:	03f00513          	li	a0,63
100048c4:	eec569e3          	bltu	a0,a2,100047b6 <RF_OnChip_Init+0x1d2>
100048c8:	4632                	lw	a2,12(sp)
100048ca:	96b2                	add	a3,a3,a2
100048cc:	c636                	sw	a3,12(sp)
100048ce:	46c2                	lw	a3,16(sp)
100048d0:	97b6                	add	a5,a5,a3
100048d2:	c83e                	sw	a5,16(sp)
100048d4:	47d2                	lw	a5,20(sp)
100048d6:	97ba                	add	a5,a5,a4
100048d8:	ca3e                	sw	a5,20(sp)
100048da:	4782                	lw	a5,0(sp)
100048dc:	0785                	addi	a5,a5,1
100048de:	c03e                	sw	a5,0(sp)
100048e0:	bdd9                	j	100047b6 <RF_OnChip_Init+0x1d2>
100048e2:	478d                	li	a5,3
100048e4:	4732                	lw	a4,12(sp)
100048e6:	02f75733          	divu	a4,a4,a5
100048ea:	00e58023          	sb	a4,0(a1)
100048ee:	4742                	lw	a4,16(sp)
100048f0:	02f75733          	divu	a4,a4,a5
100048f4:	00e580a3          	sb	a4,1(a1)
100048f8:	4752                	lw	a4,20(sp)
100048fa:	02f757b3          	divu	a5,a4,a5
100048fe:	00f58123          	sb	a5,2(a1)
10004902:	47e2                	lw	a5,24(sp)
10004904:	078d                	addi	a5,a5,3
10004906:	cc3e                	sw	a5,24(sp)
10004908:	4772                	lw	a4,28(sp)
1000490a:	0705                	addi	a4,a4,1
1000490c:	ce3a                	sw	a4,28(sp)
1000490e:	20002737          	lui	a4,0x20002
10004912:	f4570713          	addi	a4,a4,-187 # 20001f45 <g_hp+0x9>
10004916:	00e78763          	beq	a5,a4,10004924 <RF_OnChip_Init+0x340>
1000491a:	c002                	sw	zero,0(sp)
1000491c:	ca02                	sw	zero,20(sp)
1000491e:	c802                	sw	zero,16(sp)
10004920:	c602                	sw	zero,12(sp)
10004922:	bd71                	j	100047be <RF_OnChip_Init+0x1da>
10004924:	20000537          	lui	a0,0x20000
10004928:	39c50513          	addi	a0,a0,924 # 2000039c <rf_common_desc_rftx_off>
1000492c:	0fffd097          	auipc	ra,0xfffd
10004930:	9fc080e7          	jalr	-1540(ra) # 20001328 <start_await_dma>
10004934:	40000737          	lui	a4,0x40000
10004938:	18472783          	lw	a5,388(a4) # 40000184 <__StackTop+0x1fffc184>
1000493c:	7681                	lui	a3,0xfffe0
1000493e:	8ff5                	and	a5,a5,a3
10004940:	2007e793          	ori	a5,a5,512
10004944:	18f72223          	sw	a5,388(a4)
10004948:	420027b7          	lui	a5,0x42002
1000494c:	471d                	li	a4,7
1000494e:	cbd8                	sw	a4,20(a5)
10004950:	0fffd097          	auipc	ra,0xfffd
10004954:	98c080e7          	jalr	-1652(ra) # 200012dc <trigger_gpadc_temp_sampling>
10004958:	4529                	li	a0,10
1000495a:	0fffc097          	auipc	ra,0xfffc
1000495e:	242080e7          	jalr	578(ra) # 20000b9c <delay_us>
10004962:	400407b7          	lui	a5,0x40040
10004966:	57f8                	lw	a4,108(a5)
10004968:	200027b7          	lui	a5,0x20002
1000496c:	f4e78c23          	sb	a4,-168(a5) # 20001f58 <g_rf_cfg+0x8>
10004970:	2829                	jal	1000498a <disable_gpadc>
10004972:	0fffd097          	auipc	ra,0xfffd
10004976:	d30080e7          	jalr	-720(ra) # 200016a2 <RF_OnChip_Cali_Cfg>
1000497a:	4501                	li	a0,0
1000497c:	3cd5                	jal	10004470 <omw_rf_set_tx_pwr_lvl>
1000497e:	50c2                	lw	ra,48(sp)
10004980:	5432                	lw	s0,44(sp)
10004982:	54a2                	lw	s1,40(sp)
10004984:	03410113          	addi	sp,sp,52
10004988:	8082                	ret

1000498a <disable_gpadc>:
1000498a:	420027b7          	lui	a5,0x42002
1000498e:	0e87a703          	lw	a4,232(a5) # 420020e8 <__StackTop+0x21ffe0e8>
10004992:	9b79                	andi	a4,a4,-2
10004994:	0ee7a423          	sw	a4,232(a5)
10004998:	40040737          	lui	a4,0x40040
1000499c:	00072023          	sw	zero,0(a4) # 40040000 <__StackTop+0x2003c000>
100049a0:	43d8                	lw	a4,4(a5)
100049a2:	9b79                	andi	a4,a4,-2
100049a4:	c3d8                	sw	a4,4(a5)
100049a6:	8082                	ret

100049a8 <get_vtrim>:
100049a8:	c609                	beqz	a2,100049b2 <get_vtrim+0xa>
100049aa:	479d                	li	a5,7
100049ac:	00a7d363          	bge	a5,a0,100049b2 <get_vtrim+0xa>
100049b0:	1541                	addi	a0,a0,-16
100049b2:	952e                	add	a0,a0,a1
100049b4:	00c54663          	blt	a0,a2,100049c0 <get_vtrim+0x18>
100049b8:	063d                	addi	a2,a2,15
100049ba:	00c55363          	bge	a0,a2,100049c0 <get_vtrim+0x18>
100049be:	862a                	mv	a2,a0
100049c0:	0641                	addi	a2,a2,16
100049c2:	41f65513          	srai	a0,a2,0x1f
100049c6:	8171                	srli	a0,a0,0x1c
100049c8:	962a                	add	a2,a2,a0
100049ca:	8a3d                	andi	a2,a2,15
100049cc:	40a60533          	sub	a0,a2,a0
100049d0:	8082                	ret

100049d2 <omw_rf_cal>:
100049d2:	1131                	addi	sp,sp,-20
100049d4:	c806                	sw	ra,16(sp)
100049d6:	c622                	sw	s0,12(sp)
100049d8:	c426                	sw	s1,8(sp)
100049da:	200027b7          	lui	a5,0x20002
100049de:	def7c703          	lbu	a4,-529(a5) # 20001def <g_otp_cfg+0x2f>
100049e2:	8b3d                	andi	a4,a4,15
100049e4:	479d                	li	a5,7
100049e6:	0ee7fb63          	bgeu	a5,a4,10004adc <omw_rf_cal+0x10a>
100049ea:	ff070793          	addi	a5,a4,-16
100049ee:	0ff7f693          	zext.b	a3,a5
100049f2:	200025b7          	lui	a1,0x20002
100049f6:	f5058593          	addi	a1,a1,-176 # 20001f50 <g_rf_cfg>
100049fa:	00f585a3          	sb	a5,11(a1)
100049fe:	1755                	addi	a4,a4,-11
10004a00:	0ff77613          	zext.b	a2,a4
10004a04:	00c581a3          	sb	a2,3(a1)
10004a08:	0f000713          	li	a4,240
10004a0c:	0ec77463          	bgeu	a4,a2,10004af4 <omw_rf_cal+0x122>
10004a10:	4701                	li	a4,0
10004a12:	20002637          	lui	a2,0x20002
10004a16:	f4e60923          	sb	a4,-174(a2) # 20001f52 <g_rf_cfg+0x2>
10004a1a:	00378713          	addi	a4,a5,3
10004a1e:	0706                	slli	a4,a4,0x1
10004a20:	0ff77713          	zext.b	a4,a4
10004a24:	0f000613          	li	a2,240
10004a28:	4581                	li	a1,0
10004a2a:	00e66963          	bltu	a2,a4,10004a3c <omw_rf_cal+0x6a>
10004a2e:	85ba                	mv	a1,a4
10004a30:	467d                	li	a2,31
10004a32:	00e67363          	bgeu	a2,a4,10004a38 <omw_rf_cal+0x66>
10004a36:	45fd                	li	a1,31
10004a38:	0ff5f593          	zext.b	a1,a1
10004a3c:	20002637          	lui	a2,0x20002
10004a40:	f5060613          	addi	a2,a2,-176 # 20001f50 <g_rf_cfg>
10004a44:	00b60223          	sb	a1,4(a2)
10004a48:	00169713          	slli	a4,a3,0x1
10004a4c:	0ff77713          	zext.b	a4,a4
10004a50:	00770693          	addi	a3,a4,7
10004a54:	00d602a3          	sb	a3,5(a2)
10004a58:	07b1                	addi	a5,a5,12
10004a5a:	0786                	slli	a5,a5,0x1
10004a5c:	00f60323          	sb	a5,6(a2)
10004a60:	0715                	addi	a4,a4,5
10004a62:	00e603a3          	sb	a4,7(a2)
10004a66:	200027b7          	lui	a5,0x20002
10004a6a:	dec7a783          	lw	a5,-532(a5) # 20001dec <g_otp_cfg+0x2c>
10004a6e:	83d1                	srli	a5,a5,0x14
10004a70:	8bbd                	andi	a5,a5,15
10004a72:	471d                	li	a4,7
10004a74:	08f77863          	bgeu	a4,a5,10004b04 <omw_rf_cal+0x132>
10004a78:	17c1                	addi	a5,a5,-16
10004a7a:	01879493          	slli	s1,a5,0x18
10004a7e:	84e1                	srai	s1,s1,0x18
10004a80:	20002437          	lui	s0,0x20002
10004a84:	f5040413          	addi	s0,s0,-176 # 20001f50 <g_rf_cfg>
10004a88:	00940523          	sb	s1,10(s0)
10004a8c:	200027b7          	lui	a5,0x20002
10004a90:	dc078793          	addi	a5,a5,-576 # 20001dc0 <g_otp_cfg>
10004a94:	c03e                	sw	a5,0(sp)
10004a96:	4398                	lw	a4,0(a5)
10004a98:	4601                	li	a2,0
10004a9a:	85a6                	mv	a1,s1
10004a9c:	c23a                	sw	a4,4(sp)
10004a9e:	00f77513          	andi	a0,a4,15
10004aa2:	3719                	jal	100049a8 <get_vtrim>
10004aa4:	00a40023          	sb	a0,0(s0)
10004aa8:	4712                	lw	a4,4(sp)
10004aaa:	01075513          	srli	a0,a4,0x10
10004aae:	5661                	li	a2,-8
10004ab0:	85a6                	mv	a1,s1
10004ab2:	893d                	andi	a0,a0,15
10004ab4:	3dd5                	jal	100049a8 <get_vtrim>
10004ab6:	00a400a3          	sb	a0,1(s0)
10004aba:	478d                	li	a5,3
10004abc:	00f404a3          	sb	a5,9(s0)
10004ac0:	4782                	lw	a5,0(sp)
10004ac2:	5bd0                	lw	a2,52(a5)
10004ac4:	0652                	slli	a2,a2,0x14
10004ac6:	8251                	srli	a2,a2,0x14
10004ac8:	100057b7          	lui	a5,0x10005
10004acc:	73878793          	addi	a5,a5,1848 # 10005738 <rssi_thresholds>
10004ad0:	00c78593          	addi	a1,a5,12
10004ad4:	4501                	li	a0,0
10004ad6:	470d                	li	a4,3
10004ad8:	4305                	li	t1,1
10004ada:	a825                	j	10004b12 <omw_rf_cal+0x140>
10004adc:	200025b7          	lui	a1,0x20002
10004ae0:	f5058593          	addi	a1,a1,-176 # 20001f50 <g_rf_cfg>
10004ae4:	00e585a3          	sb	a4,11(a1)
10004ae8:	87ba                	mv	a5,a4
10004aea:	86ba                	mv	a3,a4
10004aec:	00570613          	addi	a2,a4,5
10004af0:	00c581a3          	sb	a2,3(a1)
10004af4:	8732                	mv	a4,a2
10004af6:	45bd                	li	a1,15
10004af8:	00c5f363          	bgeu	a1,a2,10004afe <omw_rf_cal+0x12c>
10004afc:	473d                	li	a4,15
10004afe:	0ff77713          	zext.b	a4,a4
10004b02:	bf01                	j	10004a12 <omw_rf_cal+0x40>
10004b04:	01879493          	slli	s1,a5,0x18
10004b08:	84e1                	srai	s1,s1,0x18
10004b0a:	bf9d                	j	10004a80 <omw_rf_cal+0xae>
10004b0c:	0789                	addi	a5,a5,2
10004b0e:	00b78b63          	beq	a5,a1,10004b24 <omw_rf_cal+0x152>
10004b12:	0007d683          	lhu	a3,0(a5)
10004b16:	fed64be3          	blt	a2,a3,10004b0c <omw_rf_cal+0x13a>
10004b1a:	177d                	addi	a4,a4,-1
10004b1c:	0762                	slli	a4,a4,0x18
10004b1e:	8761                	srai	a4,a4,0x18
10004b20:	851a                	mv	a0,t1
10004b22:	b7ed                	j	10004b0c <omw_rf_cal+0x13a>
10004b24:	c509                	beqz	a0,10004b2e <omw_rf_cal+0x15c>
10004b26:	200027b7          	lui	a5,0x20002
10004b2a:	f4e78ca3          	sb	a4,-167(a5) # 20001f59 <g_rf_cfg+0x9>
10004b2e:	40c2                	lw	ra,16(sp)
10004b30:	4432                	lw	s0,12(sp)
10004b32:	44a2                	lw	s1,8(sp)
10004b34:	0151                	addi	sp,sp,20
10004b36:	8082                	ret

10004b38 <rf_private_2g4_channel_width>:
10004b38:	87aa                	mv	a5,a0
10004b3a:	4709                	li	a4,2
10004b3c:	00e50d63          	beq	a0,a4,10004b56 <rf_private_2g4_channel_width+0x1e>
10004b40:	470d                	li	a4,3
10004b42:	4505                	li	a0,1
10004b44:	00e78663          	beq	a5,a4,10004b50 <rf_private_2g4_channel_width+0x18>
10004b48:	4705                	li	a4,1
10004b4a:	4501                	li	a0,0
10004b4c:	00e78363          	beq	a5,a4,10004b52 <rf_private_2g4_channel_width+0x1a>
10004b50:	8082                	ret
10004b52:	4551                	li	a0,20
10004b54:	8082                	ret
10004b56:	4515                	li	a0,5
10004b58:	bfe5                	j	10004b50 <rf_private_2g4_channel_width+0x18>

10004b5a <rf_private_2g4_white_init>:
10004b5a:	4789                	li	a5,2
10004b5c:	08f50563          	beq	a0,a5,10004be6 <rf_private_2g4_white_init+0x8c>
10004b60:	02a7e663          	bltu	a5,a0,10004b8c <rf_private_2g4_white_init+0x32>
10004b64:	04050d63          	beqz	a0,10004bbe <rf_private_2g4_white_init+0x64>
10004b68:	47cd                	li	a5,19
10004b6a:	02500513          	li	a0,37
10004b6e:	04f58563          	beq	a1,a5,10004bb8 <rf_private_2g4_white_init+0x5e>
10004b72:	47fd                	li	a5,31
10004b74:	02600513          	li	a0,38
10004b78:	04f58063          	beq	a1,a5,10004bb8 <rf_private_2g4_white_init+0x5e>
10004b7c:	03a00793          	li	a5,58
10004b80:	02700513          	li	a0,39
10004b84:	02f58a63          	beq	a1,a5,10004bb8 <rf_private_2g4_white_init+0x5e>
10004b88:	852e                	mv	a0,a1
10004b8a:	8082                	ret
10004b8c:	478d                	li	a5,3
10004b8e:	02f51663          	bne	a0,a5,10004bba <rf_private_2g4_white_init+0x60>
10004b92:	17c00793          	li	a5,380
10004b96:	02500513          	li	a0,37
10004b9a:	00f58f63          	beq	a1,a5,10004bb8 <rf_private_2g4_white_init+0x5e>
10004b9e:	26c00793          	li	a5,620
10004ba2:	02600513          	li	a0,38
10004ba6:	00f58963          	beq	a1,a5,10004bb8 <rf_private_2g4_white_init+0x5e>
10004baa:	48800793          	li	a5,1160
10004bae:	02700513          	li	a0,39
10004bb2:	00f58363          	beq	a1,a5,10004bb8 <rf_private_2g4_white_init+0x5e>
10004bb6:	852e                	mv	a0,a1
10004bb8:	8082                	ret
10004bba:	4501                	li	a0,0
10004bbc:	8082                	ret
10004bbe:	02600793          	li	a5,38
10004bc2:	02500513          	li	a0,37
10004bc6:	fef589e3          	beq	a1,a5,10004bb8 <rf_private_2g4_white_init+0x5e>
10004bca:	03e00793          	li	a5,62
10004bce:	02600513          	li	a0,38
10004bd2:	fef583e3          	beq	a1,a5,10004bb8 <rf_private_2g4_white_init+0x5e>
10004bd6:	07400793          	li	a5,116
10004bda:	02700513          	li	a0,39
10004bde:	fcf58de3          	beq	a1,a5,10004bb8 <rf_private_2g4_white_init+0x5e>
10004be2:	852e                	mv	a0,a1
10004be4:	8082                	ret
10004be6:	04c00793          	li	a5,76
10004bea:	02500513          	li	a0,37
10004bee:	fcf585e3          	beq	a1,a5,10004bb8 <rf_private_2g4_white_init+0x5e>
10004bf2:	07c00793          	li	a5,124
10004bf6:	02600513          	li	a0,38
10004bfa:	faf58fe3          	beq	a1,a5,10004bb8 <rf_private_2g4_white_init+0x5e>
10004bfe:	0e800793          	li	a5,232
10004c02:	02700513          	li	a0,39
10004c06:	faf589e3          	beq	a1,a5,10004bb8 <rf_private_2g4_white_init+0x5e>
10004c0a:	852e                	mv	a0,a1
10004c0c:	8082                	ret

10004c0e <rf_private_2g4_tx_data>:
10004c0e:	1121                	addi	sp,sp,-24
10004c10:	ca06                	sw	ra,20(sp)
10004c12:	c822                	sw	s0,16(sp)
10004c14:	c626                	sw	s1,12(sp)
10004c16:	c22a                	sw	a0,4(sp)
10004c18:	c42e                	sw	a1,8(sp)
10004c1a:	84b2                	mv	s1,a2
10004c1c:	200027b7          	lui	a5,0x20002
10004c20:	f787a783          	lw	a5,-136(a5) # 20001f78 <rf_2g4_para>
10004c24:	0027c403          	lbu	s0,2(a5)
10004c28:	8522                	mv	a0,s0
10004c2a:	3739                	jal	10004b38 <rf_private_2g4_channel_width>
10004c2c:	052e                	slli	a0,a0,0xb
10004c2e:	8d45                	or	a0,a0,s1
10004c30:	01051793          	slli	a5,a0,0x10
10004c34:	83c1                	srli	a5,a5,0x10
10004c36:	c03e                	sw	a5,0(sp)
10004c38:	85a6                	mv	a1,s1
10004c3a:	8522                	mv	a0,s0
10004c3c:	3f39                	jal	10004b5a <rf_private_2g4_white_init>
10004c3e:	842a                	mv	s0,a0
10004c40:	200027b7          	lui	a5,0x20002
10004c44:	f717c783          	lbu	a5,-143(a5) # 20001f71 <current_tx_rx_switch_flag>
10004c48:	0ff7f793          	zext.b	a5,a5
10004c4c:	c7a5                	beqz	a5,10004cb4 <rf_private_2g4_tx_data+0xa6>
10004c4e:	20002737          	lui	a4,0x20002
10004c52:	4785                	li	a5,1
10004c54:	f6f708a3          	sb	a5,-143(a4) # 20001f71 <current_tx_rx_switch_flag>
10004c58:	20002737          	lui	a4,0x20002
10004c5c:	fa070423          	sb	zero,-88(a4) # 20001fa8 <rx_restart_flag>
10004c60:	20002737          	lui	a4,0x20002
10004c64:	faf704a3          	sb	a5,-87(a4) # 20001fa9 <tx_restart_flag>
10004c68:	200027b7          	lui	a5,0x20002
10004c6c:	faa7c783          	lbu	a5,-86(a5) # 20001faa <tx_rx_cfg_mode>
10004c70:	0ff7f793          	zext.b	a5,a5
10004c74:	eba9                	bnez	a5,10004cc6 <rf_private_2g4_tx_data+0xb8>
10004c76:	4512                	lw	a0,4(sp)
10004c78:	00054703          	lbu	a4,0(a0)
10004c7c:	200027b7          	lui	a5,0x20002
10004c80:	e2e78723          	sb	a4,-466(a5) # 20001e2e <rf_2g4_mgr+0x1e>
10004c84:	47a2                	lw	a5,8(sp)
10004c86:	ffe78593          	addi	a1,a5,-2
10004c8a:	0ff47693          	zext.b	a3,s0
10004c8e:	4602                	lw	a2,0(sp)
10004c90:	05c2                	slli	a1,a1,0x10
10004c92:	81c1                	srli	a1,a1,0x10
10004c94:	0509                	addi	a0,a0,2
10004c96:	0fffc097          	auipc	ra,0xfffc
10004c9a:	2b8080e7          	jalr	696(ra) # 20000f4e <omw_svc_2g4_tx_data>
10004c9e:	1f400513          	li	a0,500
10004ca2:	0fffc097          	auipc	ra,0xfffc
10004ca6:	efa080e7          	jalr	-262(ra) # 20000b9c <delay_us>
10004caa:	40d2                	lw	ra,20(sp)
10004cac:	4442                	lw	s0,16(sp)
10004cae:	44b2                	lw	s1,12(sp)
10004cb0:	0161                	addi	sp,sp,24
10004cb2:	8082                	ret
10004cb4:	0fffc097          	auipc	ra,0xfffc
10004cb8:	336080e7          	jalr	822(ra) # 20000fea <omw_svc_2g4_set_idle>
10004cbc:	200027b7          	lui	a5,0x20002
10004cc0:	fa0784a3          	sb	zero,-87(a5) # 20001fa9 <tx_restart_flag>
10004cc4:	b769                	j	10004c4e <rf_private_2g4_tx_data+0x40>
10004cc6:	0ff47693          	zext.b	a3,s0
10004cca:	4602                	lw	a2,0(sp)
10004ccc:	45a2                	lw	a1,8(sp)
10004cce:	4512                	lw	a0,4(sp)
10004cd0:	0fffc097          	auipc	ra,0xfffc
10004cd4:	27e080e7          	jalr	638(ra) # 20000f4e <omw_svc_2g4_tx_data>
10004cd8:	b7d9                	j	10004c9e <rf_private_2g4_tx_data+0x90>

10004cda <rf_2g4_set_idle>:
10004cda:	1151                	addi	sp,sp,-12
10004cdc:	c406                	sw	ra,8(sp)
10004cde:	30047073          	csrci	mstatus,8
10004ce2:	0fffc097          	auipc	ra,0xfffc
10004ce6:	308080e7          	jalr	776(ra) # 20000fea <omw_svc_2g4_set_idle>
10004cea:	30046073          	csrsi	mstatus,8
10004cee:	40a2                	lw	ra,8(sp)
10004cf0:	0131                	addi	sp,sp,12
10004cf2:	8082                	ret

10004cf4 <rf_private_2g4_rx_data>:
10004cf4:	1131                	addi	sp,sp,-20
10004cf6:	c806                	sw	ra,16(sp)
10004cf8:	c622                	sw	s0,12(sp)
10004cfa:	c426                	sw	s1,8(sp)
10004cfc:	c22a                	sw	a0,4(sp)
10004cfe:	c02e                	sw	a1,0(sp)
10004d00:	8432                	mv	s0,a2
10004d02:	200027b7          	lui	a5,0x20002
10004d06:	f787a783          	lw	a5,-136(a5) # 20001f78 <rf_2g4_para>
10004d0a:	0027c483          	lbu	s1,2(a5)
10004d0e:	200027b7          	lui	a5,0x20002
10004d12:	fa0784a3          	sb	zero,-87(a5) # 20001fa9 <tx_restart_flag>
10004d16:	200027b7          	lui	a5,0x20002
10004d1a:	f717c783          	lbu	a5,-143(a5) # 20001f71 <current_tx_rx_switch_flag>
10004d1e:	0ff7f793          	zext.b	a5,a5
10004d22:	4705                	li	a4,1
10004d24:	08e78e63          	beq	a5,a4,10004dc0 <rf_private_2g4_rx_data+0xcc>
10004d28:	0ff47793          	zext.b	a5,s0
10004d2c:	20002737          	lui	a4,0x20002
10004d30:	f6f70823          	sb	a5,-144(a4) # 20001f70 <current_2g_4chl>
10004d34:	200007b7          	lui	a5,0x20000
10004d38:	4702                	lw	a4,0(sp)
10004d3a:	52e79c23          	sh	a4,1336(a5) # 20000538 <rf_2g4_rx_data_length>
10004d3e:	200027b7          	lui	a5,0x20002
10004d42:	f60788a3          	sb	zero,-143(a5) # 20001f71 <current_tx_rx_switch_flag>
10004d46:	200027b7          	lui	a5,0x20002
10004d4a:	fa87c783          	lbu	a5,-88(a5) # 20001fa8 <rx_restart_flag>
10004d4e:	0ff7f793          	zext.b	a5,a5
10004d52:	e3b5                	bnez	a5,10004db6 <rf_private_2g4_rx_data+0xc2>
10004d54:	8526                	mv	a0,s1
10004d56:	33cd                	jal	10004b38 <rf_private_2g4_channel_width>
10004d58:	052e                	slli	a0,a0,0xb
10004d5a:	8d41                	or	a0,a0,s0
10004d5c:	01051793          	slli	a5,a0,0x10
10004d60:	83c1                	srli	a5,a5,0x10
10004d62:	c03e                	sw	a5,0(sp)
10004d64:	85a2                	mv	a1,s0
10004d66:	8526                	mv	a0,s1
10004d68:	3bcd                	jal	10004b5a <rf_private_2g4_white_init>
10004d6a:	200027b7          	lui	a5,0x20002
10004d6e:	4712                	lw	a4,4(sp)
10004d70:	f6e7aa23          	sw	a4,-140(a5) # 20001f74 <ptr_rx_data>
10004d74:	200027b7          	lui	a5,0x20002
10004d78:	faa7c783          	lbu	a5,-86(a5) # 20001faa <tx_rx_cfg_mode>
10004d7c:	0ff7f793          	zext.b	a5,a5
10004d80:	e7b1                	bnez	a5,10004dcc <rf_private_2g4_rx_data+0xd8>
10004d82:	200007b7          	lui	a5,0x20000
10004d86:	5387d583          	lhu	a1,1336(a5) # 20000538 <rf_2g4_rx_data_length>
10004d8a:	0ff57693          	zext.b	a3,a0
10004d8e:	4602                	lw	a2,0(sp)
10004d90:	05c2                	slli	a1,a1,0x10
10004d92:	81c1                	srli	a1,a1,0x10
10004d94:	00270513          	addi	a0,a4,2
10004d98:	0fffc097          	auipc	ra,0xfffc
10004d9c:	124080e7          	jalr	292(ra) # 20000ebc <omw_svc_2g4_rx_data>
10004da0:	200027b7          	lui	a5,0x20002
10004da4:	4705                	li	a4,1
10004da6:	e1078793          	addi	a5,a5,-496 # 20001e10 <rf_2g4_mgr>
10004daa:	02e78fa3          	sb	a4,63(a5)
10004dae:	200027b7          	lui	a5,0x20002
10004db2:	fae78423          	sb	a4,-88(a5) # 20001fa8 <rx_restart_flag>
10004db6:	40c2                	lw	ra,16(sp)
10004db8:	4432                	lw	s0,12(sp)
10004dba:	44a2                	lw	s1,8(sp)
10004dbc:	0151                	addi	sp,sp,20
10004dbe:	8082                	ret
10004dc0:	3f29                	jal	10004cda <rf_2g4_set_idle>
10004dc2:	200027b7          	lui	a5,0x20002
10004dc6:	fa078423          	sb	zero,-88(a5) # 20001fa8 <rx_restart_flag>
10004dca:	bfb9                	j	10004d28 <rf_private_2g4_rx_data+0x34>
10004dcc:	200007b7          	lui	a5,0x20000
10004dd0:	5387d583          	lhu	a1,1336(a5) # 20000538 <rf_2g4_rx_data_length>
10004dd4:	0ff57693          	zext.b	a3,a0
10004dd8:	4602                	lw	a2,0(sp)
10004dda:	05c2                	slli	a1,a1,0x10
10004ddc:	81c1                	srli	a1,a1,0x10
10004dde:	4512                	lw	a0,4(sp)
10004de0:	0fffc097          	auipc	ra,0xfffc
10004de4:	0dc080e7          	jalr	220(ra) # 20000ebc <omw_svc_2g4_rx_data>
10004de8:	bf65                	j	10004da0 <rf_private_2g4_rx_data+0xac>

10004dea <rf_private2g4_rx_start>:
10004dea:	200027b7          	lui	a5,0x20002
10004dee:	f747a783          	lw	a5,-140(a5) # 20001f74 <ptr_rx_data>
10004df2:	e391                	bnez	a5,10004df6 <rf_private2g4_rx_start+0xc>
10004df4:	8082                	ret
10004df6:	1151                	addi	sp,sp,-12
10004df8:	c406                	sw	ra,8(sp)
10004dfa:	862a                	mv	a2,a0
10004dfc:	200027b7          	lui	a5,0x20002
10004e00:	f747a503          	lw	a0,-140(a5) # 20001f74 <ptr_rx_data>
10004e04:	200007b7          	lui	a5,0x20000
10004e08:	5387d583          	lhu	a1,1336(a5) # 20000538 <rf_2g4_rx_data_length>
10004e0c:	05c2                	slli	a1,a1,0x10
10004e0e:	81c1                	srli	a1,a1,0x10
10004e10:	35d5                	jal	10004cf4 <rf_private_2g4_rx_data>
10004e12:	40a2                	lw	ra,8(sp)
10004e14:	0131                	addi	sp,sp,12
10004e16:	8082                	ret

10004e18 <rf_2g4_set_tx_power>:
10004e18:	01950713          	addi	a4,a0,25
10004e1c:	02500793          	li	a5,37
10004e20:	00e7f363          	bgeu	a5,a4,10004e26 <rf_2g4_set_tx_power+0xe>
10004e24:	8082                	ret
10004e26:	1151                	addi	sp,sp,-12
10004e28:	c406                	sw	ra,8(sp)
10004e2a:	c222                	sw	s0,4(sp)
10004e2c:	842a                	mv	s0,a0
10004e2e:	e42ff0ef          	jal	10004470 <omw_rf_set_tx_pwr_lvl>
10004e32:	200027b7          	lui	a5,0x20002
10004e36:	fa87a223          	sw	s0,-92(a5) # 20001fa4 <rf_current_power>
10004e3a:	40a2                	lw	ra,8(sp)
10004e3c:	4412                	lw	s0,4(sp)
10004e3e:	0131                	addi	sp,sp,12
10004e40:	8082                	ret

10004e42 <is_gpadc_ilde>:
10004e42:	1151                	addi	sp,sp,-12
10004e44:	c406                	sw	ra,8(sp)
10004e46:	4505                	li	a0,1
10004e48:	d7eff0ef          	jal	100043c6 <omw_set_gpadc_busy>
10004e4c:	40a2                	lw	ra,8(sp)
10004e4e:	0131                	addi	sp,sp,12
10004e50:	8082                	ret

10004e52 <set_gpadc_idle>:
10004e52:	1151                	addi	sp,sp,-12
10004e54:	c406                	sw	ra,8(sp)
10004e56:	4501                	li	a0,0
10004e58:	d6eff0ef          	jal	100043c6 <omw_set_gpadc_busy>
10004e5c:	40a2                	lw	ra,8(sp)
10004e5e:	0131                	addi	sp,sp,12
10004e60:	8082                	ret

10004e62 <omw_svc_2g4_en_whiten_tx>:
10004e62:	8082                	ret

10004e64 <omw_svc_2g4_en_whiten_rx>:
10004e64:	8082                	ret

10004e66 <rf_private_2g4_init>:
10004e66:	1151                	addi	sp,sp,-12
10004e68:	c406                	sw	ra,8(sp)
10004e6a:	c222                	sw	s0,4(sp)
10004e6c:	842a                	mv	s0,a0
10004e6e:	30047073          	csrci	mstatus,8
10004e72:	c7eff0ef          	jal	100042f0 <omw_rf_init>
10004e76:	20002737          	lui	a4,0x20002
10004e7a:	200027b7          	lui	a5,0x20002
10004e7e:	f7c78793          	addi	a5,a5,-132 # 20001f7c <rf_2g4_rx_data_buf>
10004e82:	e0f72623          	sw	a5,-500(a4) # 20001e0c <rf_2g4_fifo>
10004e86:	20002737          	lui	a4,0x20002
10004e8a:	200027b7          	lui	a5,0x20002
10004e8e:	e1078793          	addi	a5,a5,-496 # 20001e10 <rf_2g4_mgr>
10004e92:	f6f72c23          	sw	a5,-136(a4) # 20001f78 <rf_2g4_para>
10004e96:	8522                	mv	a0,s0
10004e98:	c20ff0ef          	jal	100042b8 <omw_svc_2g4_init>
10004e9c:	4501                	li	a0,0
10004e9e:	dd2ff0ef          	jal	10004470 <omw_rf_set_tx_pwr_lvl>
10004ea2:	9bcff0ef          	jal	1000405e <RF_2G4_PrepareStart>
10004ea6:	fd7fe0ef          	jal	10003e7c <RF_2G4_UpdateDesc_TxPkt>
10004eaa:	ac8ff0ef          	jal	10004172 <RF_2G4_UpdateDesc_RxPkt>
10004eae:	400807b7          	lui	a5,0x40080
10004eb2:	07a00713          	li	a4,122
10004eb6:	c398                	sw	a4,0(a5)
10004eb8:	00f44503          	lbu	a0,15(s0)
10004ebc:	3765                	jal	10004e64 <omw_svc_2g4_en_whiten_rx>
10004ebe:	00f44503          	lbu	a0,15(s0)
10004ec2:	3745                	jal	10004e62 <omw_svc_2g4_en_whiten_tx>
10004ec4:	01c44783          	lbu	a5,28(s0)
10004ec8:	cf8d                	beqz	a5,10004f02 <rf_private_2g4_init+0x9c>
10004eca:	200027b7          	lui	a5,0x20002
10004ece:	fa078523          	sb	zero,-86(a5) # 20001faa <tx_rx_cfg_mode>
10004ed2:	200027b7          	lui	a5,0x20002
10004ed6:	e1078793          	addi	a5,a5,-496 # 20001e10 <rf_2g4_mgr>
10004eda:	02078fa3          	sb	zero,63(a5)
10004ede:	200027b7          	lui	a5,0x20002
10004ee2:	f60788a3          	sb	zero,-143(a5) # 20001f71 <current_tx_rx_switch_flag>
10004ee6:	200027b7          	lui	a5,0x20002
10004eea:	fa078423          	sb	zero,-88(a5) # 20001fa8 <rx_restart_flag>
10004eee:	200027b7          	lui	a5,0x20002
10004ef2:	fa0784a3          	sb	zero,-87(a5) # 20001fa9 <tx_restart_flag>
10004ef6:	30046073          	csrsi	mstatus,8
10004efa:	40a2                	lw	ra,8(sp)
10004efc:	4412                	lw	s0,4(sp)
10004efe:	0131                	addi	sp,sp,12
10004f00:	8082                	ret
10004f02:	200027b7          	lui	a5,0x20002
10004f06:	4705                	li	a4,1
10004f08:	fae78523          	sb	a4,-86(a5) # 20001faa <tx_rx_cfg_mode>
10004f0c:	b7d9                	j	10004ed2 <rf_private_2g4_init+0x6c>
	...

10004f10 <memcpy>:
10004f10:	832a                	mv	t1,a0
10004f12:	ca09                	beqz	a2,10004f24 <memcpy+0x14>
10004f14:	0005c383          	lbu	t2,0(a1)
10004f18:	00730023          	sb	t2,0(t1) # ff0000 <__ROM_SIZE+0xfb0000>
10004f1c:	167d                	addi	a2,a2,-1
10004f1e:	0305                	addi	t1,t1,1
10004f20:	0585                	addi	a1,a1,1
10004f22:	fa6d                	bnez	a2,10004f14 <memcpy+0x4>
10004f24:	8082                	ret

10004f26 <memcmp>:
10004f26:	4701                	li	a4,0
10004f28:	00e61463          	bne	a2,a4,10004f30 <memcmp+0xa>
10004f2c:	4501                	li	a0,0
10004f2e:	8082                	ret
10004f30:	00e507b3          	add	a5,a0,a4
10004f34:	0705                	addi	a4,a4,1
10004f36:	00e586b3          	add	a3,a1,a4
10004f3a:	0007c783          	lbu	a5,0(a5)
10004f3e:	fff6c683          	lbu	a3,-1(a3) # fffdffff <__StackTop+0xdffdbfff>
10004f42:	fed783e3          	beq	a5,a3,10004f28 <memcmp+0x2>
10004f46:	40d78533          	sub	a0,a5,a3
10004f4a:	8082                	ret
10004f4c:	11f8                	addi	a4,sp,236
10004f4e:	1000                	addi	s0,sp,32
10004f50:	1214                	addi	a3,sp,288
10004f52:	1000                	addi	s0,sp,32
10004f54:	122c                	addi	a1,sp,296
10004f56:	1000                	addi	s0,sp,32
10004f58:	1422                	slli	s0,s0,0x28
10004f5a:	1000                	addi	s0,sp,32
10004f5c:	121c                	addi	a5,sp,288
10004f5e:	1000                	addi	s0,sp,32
10004f60:	1224                	addi	s1,sp,296
10004f62:	1000                	addi	s0,sp,32
10004f64:	1252                	slli	tp,tp,0x34
10004f66:	1000                	addi	s0,sp,32
10004f68:	1422                	slli	s0,s0,0x28
10004f6a:	1000                	addi	s0,sp,32
10004f6c:	1272                	slli	tp,tp,0x3c
10004f6e:	1000                	addi	s0,sp,32
10004f70:	1282                	slli	t0,t0,0x20
10004f72:	1000                	addi	s0,sp,32
10004f74:	12b4                	addi	a3,sp,360
10004f76:	1000                	addi	s0,sp,32
10004f78:	12be                	slli	t0,t0,0x2f
10004f7a:	1000                	addi	s0,sp,32
10004f7c:	128e                	slli	t0,t0,0x23
10004f7e:	1000                	addi	s0,sp,32
10004f80:	129a                	slli	t0,t0,0x26
10004f82:	1000                	addi	s0,sp,32
10004f84:	12ca                	slli	t0,t0,0x32
10004f86:	1000                	addi	s0,sp,32
10004f88:	12d2                	slli	t0,t0,0x34
10004f8a:	1000                	addi	s0,sp,32
10004f8c:	12da                	slli	t0,t0,0x36
10004f8e:	1000                	addi	s0,sp,32
10004f90:	1304                	addi	s1,sp,416
10004f92:	1000                	addi	s0,sp,32
10004f94:	1376                	slli	t1,t1,0x3d
10004f96:	1000                	addi	s0,sp,32
10004f98:	1386                	slli	t2,t2,0x21
10004f9a:	1000                	addi	s0,sp,32
10004f9c:	132a                	slli	t1,t1,0x2a
10004f9e:	1000                	addi	s0,sp,32
10004fa0:	1350                	addi	a2,sp,420
10004fa2:	1000                	addi	s0,sp,32
10004fa4:	1392                	slli	t2,t2,0x24
10004fa6:	1000                	addi	s0,sp,32
10004fa8:	139e                	slli	t2,t2,0x27
10004faa:	1000                	addi	s0,sp,32
10004fac:	1422                	slli	s0,s0,0x28
10004fae:	1000                	addi	s0,sp,32
10004fb0:	1422                	slli	s0,s0,0x28
10004fb2:	1000                	addi	s0,sp,32
10004fb4:	1422                	slli	s0,s0,0x28
10004fb6:	1000                	addi	s0,sp,32
10004fb8:	1422                	slli	s0,s0,0x28
10004fba:	1000                	addi	s0,sp,32
10004fbc:	13a8                	addi	a0,sp,488
10004fbe:	1000                	addi	s0,sp,32
10004fc0:	13be                	slli	t2,t2,0x2f
10004fc2:	1000                	addi	s0,sp,32
10004fc4:	13d2                	slli	t2,t2,0x34
10004fc6:	1000                	addi	s0,sp,32
10004fc8:	13ee                	slli	t2,t2,0x3b
10004fca:	1000                	addi	s0,sp,32
10004fcc:	1758                	addi	a4,sp,932
10004fce:	1000                	addi	s0,sp,32
10004fd0:	1770                	addi	a2,sp,940
10004fd2:	1000                	addi	s0,sp,32
10004fd4:	1862                	slli	a6,a6,0x38
10004fd6:	1000                	addi	s0,sp,32
10004fd8:	1862                	slli	a6,a6,0x38
10004fda:	1000                	addi	s0,sp,32
10004fdc:	1862                	slli	a6,a6,0x38
10004fde:	1000                	addi	s0,sp,32
10004fe0:	1862                	slli	a6,a6,0x38
10004fe2:	1000                	addi	s0,sp,32
10004fe4:	1862                	slli	a6,a6,0x38
10004fe6:	1000                	addi	s0,sp,32
10004fe8:	1862                	slli	a6,a6,0x38
10004fea:	1000                	addi	s0,sp,32
10004fec:	1862                	slli	a6,a6,0x38
10004fee:	1000                	addi	s0,sp,32
10004ff0:	1754                	addi	a3,sp,932
10004ff2:	1000                	addi	s0,sp,32
10004ff4:	1862                	slli	a6,a6,0x38
10004ff6:	1000                	addi	s0,sp,32
10004ff8:	1862                	slli	a6,a6,0x38
10004ffa:	1000                	addi	s0,sp,32
10004ffc:	1862                	slli	a6,a6,0x38
10004ffe:	1000                	addi	s0,sp,32
10005000:	17d4                	addi	a3,sp,996
10005002:	1000                	addi	s0,sp,32
10005004:	1862                	slli	a6,a6,0x38
10005006:	1000                	addi	s0,sp,32
10005008:	1862                	slli	a6,a6,0x38
1000500a:	1000                	addi	s0,sp,32
1000500c:	1784                	addi	s1,sp,992
1000500e:	1000                	addi	s0,sp,32
10005010:	1862                	slli	a6,a6,0x38
10005012:	1000                	addi	s0,sp,32
10005014:	17ca                	slli	a5,a5,0x32
10005016:	1000                	addi	s0,sp,32
10005018:	1862                	slli	a6,a6,0x38
1000501a:	1000                	addi	s0,sp,32
1000501c:	1862                	slli	a6,a6,0x38
1000501e:	1000                	addi	s0,sp,32
10005020:	17d4                	addi	a3,sp,996
10005022:	1000                	addi	s0,sp,32
10005024:	1862                	slli	a6,a6,0x38
10005026:	1000                	addi	s0,sp,32
10005028:	1770                	addi	a2,sp,940
1000502a:	1000                	addi	s0,sp,32

1000502c <x100.1>:
1000502c:	0fa0 0000 0dac 0000 0bb8 0000 09c4 0000     ................
1000503c:	07d0 0000 0640 0000                         ....@...

10005044 <gpadc_batvoltoffset>:
10005044:	01f7 0504 0807 0608 0406 0002 feff 00fd     ................

10005054 <gpadc_voltoffset>:
10005054:	fcf9 fffd ffff 0000 0101 0101 0001 f2ff     ................
10005064:	f9f6 fefc feff 00ff 0100 0201 0202 f8f2     ................
10005074:	fcf9 fefd 00ff 0000 0001 0100 f201 faf7     ................
10005084:	fdfc fefe ffff 0100 0101 0000 f7f3 fcf9     ................
10005094:	fefd 00ff 0000 0100 0101 f501 fbf9 fefc     ................
100050a4:	fffe ffff 00ff 0000 0000 faf7 fefc fffe     ................
100050b4:	fffe 00ff ffff 00ff fb00 fdfc fefd feff     ................
100050c4:	fffe ff00 ffff 0000 0001 00ff 0000 0000     ................
100050d4:	0100 0000 0100 0601 0405 0302 0202 0301     ................
100050e4:	0203 0102 0201 0807 0507 0204 0102 0202     ................
100050f4:	0102 0001 0301 0a0a 0508 0304 0202 0202     ................
10005104:	0102 0100 0600 0909 0609 0304 0202 0102     ................
10005114:	0101 ff01 0704 0a0a 0708 0404 0303 0101     ................
10005124:	0100 03fc 0806 0a0a 0708 0405 0203 0102     ................
10005134:	fc02 0401 0a07 0b0a 0709 0406 0304 0202     ................
10005144:	fbf1 02ff 0607 0909 0607 0404 0304 ef01     ................
10005154:	fbf7 0300 0504 0807 0507 0303 0102 f5ee     ................
10005164:	fefb 0300 0504 0707 0407 0202 ee02 f6f2     ................
10005174:	fffb 00fe 0302 0504 0204 0001 f2ee f9f5     ................
10005184:	fefc ffff 0200 0303 0203 ee00 f5f2 faf6     ................
10005194:	fffe 00ff 0102 0303 0002 f2ee f6f5 f9f7     ................
100051a4:	fcfb fefc fffe 0000 ee00 f5f2 f7f6 faf8     ................
100051b4:	fbfb fefe fffe 0000 f2ee f6f5 f8f7 faf8     ................
100051c4:	fbfa fdfd fefe eefe f5f2 f7f6 f8f8 fdfc     ................
100051d4:	00ff 0202 0202 f2ee f6f5 f8f7 fcf8 0100     ................
100051e4:	0100 0402 ee03 f5f2 f7f6 f8f8 00fc 0100     ................
100051f4:	0301 0204 f2ee f6f5 f8f7 fcf8 0000 0000     ................
10005204:	0302 ee02 f5f2 f7f6 f8f8 00fc 0000 0201     ................
10005214:	0202 f2ee f6f5 f8f7 fcf8 0000 0100 0202     ................
10005224:	ee02 f5f2 f7f6 f8f8 00fc 0000 0201 0203     ................
10005234:	f2ee f6f5 f8f7 fcf8 0000 0100 0302 0003     ................

10005244 <k_boot>:
10005244:	ffff 03e8 0001 0384 02bc 0001 ffff 03e8     ................
10005254:	0001 0000 07d0 0001                         ........

1000525c <k_ack>:
1000525c:	0000 00c8 0000 0bb8 00c8 0000 0000 00c8     ................
1000526c:	0000 0bb8 00c8 0000 0000 00c8 0000 0000     ................
1000527c:	0000 2542 0102 1b06 0003 0001               ..B%........

10005288 <k.0>:
10005288:	643c 003d 2c46 0147 0048 0049 0145 e852     <d=.F,G.H.I.E.R.
10005298:	0353 0000                                   S...

1000529c <k_hold_code>:
1000529c:	0001 0000 07d0 0000 0002 0000 2710 0000     .............'..
100052ac:	0003 0000 4e20 0000 0004 0000 7530 0000     .... N......0u..
100052bc:	0005 0000 ea60 0000 0006 0000 bf20 0002     ....`....... ...
100052cc:	0007 0000 93e0 0004 0008 0000 27c0 0009     .............'..
100052dc:	0009 0000 3a98 0000                         .....:..

100052e4 <k_on_code>:
100052e4:	0001 0000 0032 0000 0002 0000 0064 0000     ....2.......d...

100052f4 <k_stby_code>:
100052f4:	0001 0000 0000 0000 0002 0000 000a 0000     ................
10005304:	0003 0000 0014 0000 0004 0000 001e 0000     ................

10005314 <k_sens_code>:
10005314:	0001 0000 3880 0001 0002 0000 ea60 0000     .....8......`...
10005324:	0003 0000 88b8 0000 0004 0000 61a8 0000     .............a..
10005334:	0005 0000 4e20 0000 0006 0000 afc8 0000     .... N..........
10005344:	0008 0000 7530 0000                         ....0u..

1000534c <k_lux_code>:
1000534c:	0001 0000 0ba4 0000 0002 0000 09f6 0000     ................
1000535c:	0003 0000 0c30 0000 0004 0000 0000 0000     ....0...........

1000536c <k_bq1>:
1000536c:	38a9 0000 aede ffff 38a9 0000 5a6d 0000     .8.......8..mZ..
1000537c:	c09d ffff 38b2 0000 abd9 ffff 38b2 0000     .....8.......8..
1000538c:	5f44 0000 c094 ffff 4e45 0000 8dd4 ffff     D_......EN......
1000539c:	4e45 0000 5a81 0000 c3f0 ffff               EN...Z......

100053a8 <k_bq2>:
100053a8:	3f40 0000 a36c ffff 3f40 0000 5e5e 0000     @?..l...@?..^^..
100053b8:	c252 ffff 226a 0000 d6e3 ffff 226a 0000     R...j"......j"..
100053c8:	533d 0000 d10f ffff 0e85 0000 0e85 0000     =S..............
100053d8:	0000 0000 208b 0000 0000 0000 0020 0000     ..... ...... ...
100053e8:	3130 3332 3534 3736 3938 6261 6463 6665     0123456789abcdef
100053f8:	0000 0000 3130 3332 3534 3736 3938 4241     ....0123456789AB
10005408:	4443 4645 0000 0000 5245 4f52 0052 0000     CDEF....ERROR...
10005418:	255b 5d64 5220 3a46 6e20 206f 7267 756f     [%d] RF: no grou
10005428:	2c70 6b20 7965 6e20 746f 7320 6e65 0a74     p, key not sent.
10005438:	0000 0000 255b 5d64 5220 2046 5854 6b20     ....[%d] RF TX k
10005448:	7965 253a 2078 7267 756f 3a70 6425 6920     ey:%x group:%d i
10005458:	3a64 6425 000a 0000 255b 5d64 4b20 5945     d:%d....[%d] KEY
10005468:	2520 2078 7270 7365 3a73 6425 6720 6f72      %x press:%d gro
10005478:	7075 253a 2064 6977 3a6e 6425 000a 0000     up:%d win:%d....
10005488:	255b 5d64 4420 5445 6520 253a 2064 6874     [%d] DET e:%d th
10005498:	3a72 6425 7320 6e65 3a73 6425 7420 3a78     r:%d sens:%d tx:
100054a8:	6425 7320 6e65 3a64 6425 000a 5f72 7277     %d send:%d..r_wr
100054b8:	7469 5f65 6461 7264 775f 665f 6961 0a6c     ite_addr_w_fail.
100054c8:	0000 0000 5f72 7277 7469 5f65 6572 5f67     ....r_write_reg_
100054d8:	6461 7264 665f 6961 0a6c 0000 5f72 7277     addr_fail...r_wr
100054e8:	7469 5f65 6461 7264 725f 665f 6961 0a6c     ite_addr_r_fail.
100054f8:	0000 0000 7277 7469 5f65 6461 7264 775f     ....write_addr_w
10005508:	665f 6961 0a6c 0000 7277 7469 5f65 6572     _fail...write_re
10005518:	5f67 6461 7264 665f 6961 0a6c 0000 0000     g_addr_fail.....
10005528:	7277 7469 5f65 6164 6174 665f 6961 0a6c     write_data_fail.
10005538:	0000 0000 3231 323a 3a32 3131 0000 0000     ....12:22:11....
10005548:	6f4e 2076 3632 3220 3230 0036 3031 324e     Nov 26 2026.10N2
10005558:	2030 3156 342e 2820 7325 2520 2973 000a     0 V1.4 (%s %s)..
10005568:	4453 5f4b 4556 5352 4f49 3a4e 7825 5320     SDK_VERSION:%x S
10005578:	4b44 445f 5441 3a45 7825 000a 4552 4553     DK_DATE:%x..RESE
10005588:	2054 6572 6f63 6472 253a 0a78 0000 0000     T record:%x.....
10005598:	5249 5220 6365 6965 6576 2072 6e49 7469     IR Receiver Init
100055a8:	000a 0000 6564 5f76 696c 6867 5f74 6e69     ....dev_light_in
100055b8:	7469 000a 5441 3031 6920 696e 2074 6166     it..AT10 init fa
100055c8:	6c69 253a 0a64 0000 6564 5f76 6172 6164     il:%d...dev_rada
100055d8:	5f72 6e69 7469 000a 6564 6574 7463 7320     r_init..detect s
100055e8:	756f 6372 3a65 6425 6120 7475 5f6f 6166     ource:%d auto_fa
100055f8:	6c6c 6162 6b63 253a 0a64 0000 6564 5f76     llback:%d...dev_
10005608:	6477 5f74 6e69 7469 000a 0000 7267 756f     wdt_init....grou
10005618:	3a70 6425 7320 6e65 3a73 6425 7320 6174     p:%d sens:%d sta
10005628:	646e 7962 253a 2064 6e6f 253a 2064 6f68     ndby:%d on:%d ho
10005638:	646c 6d5f 3a73 6425 000a 0000 6164 6174     ld_ms:%d....data
10005648:	3a31 6425 000a 0000 5249 6920 6e67 726f     1:%d....IR ignor
10005658:	3a65 7825 000a 0000 255b 5d64 5220 2046     e:%x....[%d] RF 
10005668:	5852 7420 7079 3a65 6425 6720 6f72 7075     RX type:%d group
10005678:	253a 2064 6469 253a 2064 6d28 2079 7267     :%d id:%d (my gr
10005688:	756f 3a70 6425 2029 6164 6174 253a 0a78     oup:%d) data:%x.
10005698:	0000 0000 5441 3031 7420 7268 6620 6961     ....AT10 thr fai
100056a8:	3a6c 7825 000a 0000 255b 5d64 4120 3154     l:%x....[%d] AT1
100056b8:	2030 554f 3d54 6425 000a 0000 255b 5d64     0 OUT=%d....[%d]
100056c8:	5320 2054 616d 3a78 6425 6620 6f6c 726f      ST max:%d floor
100056d8:	253a 2064 6573 736e 253a 2064 6465 6567     :%d sens:%d edge
100056e8:	3a73 6425 6620 3a62 6425 0000 6120 3174     s:%d fb:%d.. at1
100056f8:	3a30 6425 6c20 7875 253a 2064 6874 253a     0:%d lux:%d th:%
10005708:	0a64 0000 4946 544c 7320 6c69 6e65 2074     d...FILT silent 
10005718:	3e2d 4120 3154 2030 6e6f 796c 000a 0000     -> AT10 only....
10005728:	000a 0000                                   ....

1000572c <freq_ratios>:
1000572c:	0101 0101 0402 1408 6428 00fa               ........(d..

10005738 <rssi_thresholds>:
10005738:	0309 0368 03d2 0449 04cf 0566               ..h...I...f.

Disassembly of section .data:

20000000 <__VECTOR_TABLE>:
	...
2000000c:	3726 1000 0000 0000 0000 0000 0000 0000     &7..............
2000001c:	3726 1000 0000 0000 0000 0000 0000 0000     &7..............
2000002c:	3726 1000 0000 0000 0000 0000 0000 0000     &7..............
2000003c:	0000 0000 1f00 1000 3726 1000 0a24 2000     ........&7..$.. 
2000004c:	3726 1000 3726 1000 3726 1000 3726 1000     &7..&7..&7..&7..
2000005c:	3726 1000 3726 1000 1efc 1000 3726 1000     &7..&7......&7..
2000006c:	3726 1000 3726 1000 3726 1000 3726 1000     &7..&7..&7..&7..
2000007c:	3726 1000 0a5a 2000 3726 1000 3726 1000     &7..Z.. &7..&7..
2000008c:	3726 1000 3726 1000 3726 1000 3726 1000     &7..&7..&7..&7..
2000009c:	3726 1000 1ea6 1000 1d8c 1000 1eba 1000     &7..............
200000ac:	1f04 1000 1f08 1000 1f0c 1000 1f10 1000     ................
200000bc:	1f14 1000                                   ....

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
2000012c:	1e18 2000                                   ... 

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
20000178:	0228 2000 6000 0000 1ef4 2000 6000 0000     (.. .`..... .`..
20000188:	0260 2000 6000 0000 0240 2000 6000 0000     `.. .`..@.. .`..
20000198:	0000 0000 6000 0000 0238 2000 6000 0000     .....`..8.. .`..
200001a8:	0258 2000 6000 0000 035c 2000 6008 0000     X.. .`..\.. .`..

200001b8 <rf_call_desc_list_tx_process>:
200001b8:	0250 2000 6000 0000 03ac 2000 6000 0000     P.. .`..... .`..
200001c8:	1f0c 2000 6000 0000 0278 2000 6000 0000     ... .`..x.. .`..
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
200002a8:	1f24 2000 1008 0007                         $.. ....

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
20000568:	a4568693          	addi	a3,a3,-1467 # ba45 <driver_clkcal.c.7c238d9b+0x169f>
2000056c:	7e078793          	addi	a5,a5,2016 # 200017e0 <__data_end__>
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
200005c2:	7e078793          	addi	a5,a5,2016 # 200017e0 <__data_end__>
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
200006a0:	0007a023          	sw	zero,0(a5) # 1f000000 <__etext+0xeffa8a8>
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
20000704:	06c1                	addi	a3,a3,16 # 1f000010 <__etext+0xeffa8b8>
20000706:	4288                	lw	a0,0(a3)
20000708:	00279713          	slli	a4,a5,0x2
2000070c:	972e                	add	a4,a4,a1
2000070e:	c308                	sw	a0,0(a4)
    for(i=0;i<len_word;i++)
20000710:	0785                	addi	a5,a5,1 # 1f000001 <__etext+0xeffa8a9>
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
20000720:	b1040413          	addi	s0,s0,-1264 # 20001b10 <wdalignbuf>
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
2000076a:	00072023          	sw	zero,0(a4) # 1f000000 <__etext+0xeffa8a8>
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
200007c8:	b1058593          	addi	a1,a1,-1264 # 20001b10 <wdalignbuf>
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
200007e0:	b1070593          	addi	a1,a4,-1264 # 20001b10 <wdalignbuf>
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
2000081e:	7e078793          	addi	a5,a5,2016 # 200017e0 <__data_end__>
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
2000083a:	0007a023          	sw	zero,0(a5) # 1f000000 <__etext+0xeffa8a8>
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
200008f6:	b1068693          	addi	a3,a3,-1264 # 20001b10 <wdalignbuf>
200008fa:	8536                	mv	a0,a3
200008fc:	c816                	sw	t0,16(sp)
200008fe:	c61a                	sw	t1,12(sp)
20000900:	c432                	sw	a2,8(sp)
20000902:	f0004097          	auipc	ra,0xf0004
20000906:	60e080e7          	jalr	1550(ra) # 10004f10 <memcpy>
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
200009c6:	b1058593          	addi	a1,a1,-1264 # 20001b10 <wdalignbuf>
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
200009fa:	51a080e7          	jalr	1306(ra) # 10004f10 <memcpy>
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
20000a3c:	2cad                	jal	20000cb6 <RF_2G4_RADIO_Handler>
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
20000ab2:	7e078793          	addi	a5,a5,2016 # 200017e0 <__data_end__>
20000ab6:	4ec7c683          	lbu	a3,1260(a5)
20000aba:	4731                	li	a4,12
20000abc:	0685                	addi	a3,a3,1
20000abe:	02e6f6b3          	remu	a3,a3,a4
    if (nx == rxq_rd) return;                       /* 꽉 참 */
20000ac2:	4847c703          	lbu	a4,1156(a5)
20000ac6:	06d70863          	beq	a4,a3,20000b36 <rf_2g4_rx_handler+0x88>
    rxq[rxq_wr].group = d[15];
20000aca:	4ec7c703          	lbu	a4,1260(a5)
20000ace:	00f54603          	lbu	a2,15(a0)
20000ad2:	070e                	slli	a4,a4,0x3
20000ad4:	973e                	add	a4,a4,a5
20000ad6:	48c70423          	sb	a2,1160(a4)
    rxq[rxq_wr].id    = d[16];
20000ada:	4ec7c703          	lbu	a4,1260(a5)
20000ade:	01054603          	lbu	a2,16(a0)
20000ae2:	070e                	slli	a4,a4,0x3
20000ae4:	973e                	add	a4,a4,a5
20000ae6:	48c704a3          	sb	a2,1161(a4)
    rxq[rxq_wr].type  = d[17];
20000aea:	4ec7c703          	lbu	a4,1260(a5)
20000aee:	01154603          	lbu	a2,17(a0)
20000af2:	070e                	slli	a4,a4,0x3
20000af4:	973e                	add	a4,a4,a5
20000af6:	48c70523          	sb	a2,1162(a4)
    rxq[rxq_wr].data  = ((uint32_t)d[18] << 24) | ((uint32_t)d[19] << 16) |
20000afa:	01254703          	lbu	a4,18(a0)
20000afe:	01354583          	lbu	a1,19(a0)
20000b02:	4ec7c603          	lbu	a2,1260(a5)
20000b06:	0762                	slli	a4,a4,0x18
20000b08:	05c2                	slli	a1,a1,0x10
20000b0a:	8f4d                	or	a4,a4,a1
                        ((uint32_t)d[20] << 8)  |  (uint32_t)d[21];
20000b0c:	01554583          	lbu	a1,21(a0)
    rxq[rxq_wr].data  = ((uint32_t)d[18] << 24) | ((uint32_t)d[19] << 16) |
20000b10:	060e                	slli	a2,a2,0x3
20000b12:	963e                	add	a2,a2,a5
                        ((uint32_t)d[20] << 8)  |  (uint32_t)d[21];
20000b14:	8f4d                	or	a4,a4,a1
20000b16:	01454583          	lbu	a1,20(a0)
20000b1a:	05a2                	slli	a1,a1,0x8
20000b1c:	8f4d                	or	a4,a4,a1
    rxq[rxq_wr].data  = ((uint32_t)d[18] << 24) | ((uint32_t)d[19] << 16) |
20000b1e:	48e62623          	sw	a4,1164(a2)
    rxq[rxq_wr].press = d[22];
20000b22:	4ec7c703          	lbu	a4,1260(a5)
20000b26:	01654603          	lbu	a2,22(a0)
    rxq_wr = nx;
20000b2a:	4ed78623          	sb	a3,1260(a5)
    rxq[rxq_wr].press = d[22];
20000b2e:	070e                	slli	a4,a4,0x3
20000b30:	973e                	add	a4,a4,a5
20000b32:	48c705a3          	sb	a2,1163(a4)
}
20000b36:	8082                	ret

20000b38 <poweron_unused_gpio_mask_parse_and_set>:
20000b38:	1171                	addi	sp,sp,-4
20000b3a:	c022                	sw	s0,0(sp)
20000b3c:	40010337          	lui	t1,0x40010
20000b40:	03032703          	lw	a4,48(t1) # 40010030 <__StackTop+0x2000c030>
20000b44:	fff54793          	not	a5,a0
20000b48:	8ff9                	and	a5,a5,a4
20000b4a:	02f32823          	sw	a5,48(t1)
20000b4e:	20030313          	addi	t1,t1,512
20000b52:	4291                	li	t0,4
20000b54:	40010437          	lui	s0,0x40010
20000b58:	21840413          	addi	s0,s0,536 # 40010218 <__StackTop+0x2000c218>
20000b5c:	a025                	j	20000b84 <poweron_unused_gpio_mask_parse_and_set+0x4c>
20000b5e:	8105                	srli	a0,a0,0x1
20000b60:	0722                	slli	a4,a4,0x8
20000b62:	06a2                	slli	a3,a3,0x8
20000b64:	0785                	addi	a5,a5,1
20000b66:	00578a63          	beq	a5,t0,20000b7a <poweron_unused_gpio_mask_parse_and_set+0x42>
20000b6a:	00157593          	andi	a1,a0,1
20000b6e:	d9e5                	beqz	a1,20000b5e <poweron_unused_gpio_mask_parse_and_set+0x26>
20000b70:	fff74593          	not	a1,a4
20000b74:	8e6d                	and	a2,a2,a1
20000b76:	8e55                	or	a2,a2,a3
20000b78:	b7dd                	j	20000b5e <poweron_unused_gpio_mask_parse_and_set+0x26>
20000b7a:	00c3a023          	sw	a2,0(t2)
20000b7e:	0311                	addi	t1,t1,4
20000b80:	00830b63          	beq	t1,s0,20000b96 <poweron_unused_gpio_mask_parse_and_set+0x5e>
20000b84:	839a                	mv	t2,t1
20000b86:	00032603          	lw	a2,0(t1)
20000b8a:	0a000693          	li	a3,160
20000b8e:	0ff00713          	li	a4,255
20000b92:	4781                	li	a5,0
20000b94:	bfd9                	j	20000b6a <poweron_unused_gpio_mask_parse_and_set+0x32>
20000b96:	4402                	lw	s0,0(sp)
20000b98:	0111                	addi	sp,sp,4
20000b9a:	8082                	ret

20000b9c <delay_us>:
20000b9c:	1171                	addi	sp,sp,-4
20000b9e:	420007b7          	lui	a5,0x42000
20000ba2:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
20000ba6:	c03e                	sw	a5,0(sp)
20000ba8:	420006b7          	lui	a3,0x42000
20000bac:	1046a783          	lw	a5,260(a3) # 42000104 <__StackTop+0x21ffc104>
20000bb0:	4702                	lw	a4,0(sp)
20000bb2:	8f99                	sub	a5,a5,a4
20000bb4:	fea7ece3          	bltu	a5,a0,20000bac <delay_us+0x10>
20000bb8:	0111                	addi	sp,sp,4
20000bba:	8082                	ret

20000bbc <delay_ms>:
20000bbc:	1171                	addi	sp,sp,-4
20000bbe:	c006                	sw	ra,0(sp)
20000bc0:	3e800793          	li	a5,1000
20000bc4:	02f50533          	mul	a0,a0,a5
20000bc8:	3fd1                	jal	20000b9c <delay_us>
20000bca:	4082                	lw	ra,0(sp)
20000bcc:	0111                	addi	sp,sp,4
20000bce:	8082                	ret

20000bd0 <omw_svc_2g4_update_rx_to>:
20000bd0:	200027b7          	lui	a5,0x20002
20000bd4:	e5c78793          	addi	a5,a5,-420 # 20001e5c <rf_2g4_rx_pkt_desc>
20000bd8:	0007a023          	sw	zero,0(a5)
20000bdc:	0542                	slli	a0,a0,0x10
20000bde:	09056513          	ori	a0,a0,144
20000be2:	c3c8                	sw	a0,4(a5)
20000be4:	8082                	ret

20000be6 <omw_svc_2g4_set_access_word>:
20000be6:	1131                	addi	sp,sp,-20
20000be8:	c806                	sw	ra,16(sp)
20000bea:	c622                	sw	s0,12(sp)
20000bec:	c426                	sw	s1,8(sp)
20000bee:	200027b7          	lui	a5,0x20002
20000bf2:	e0a7aa23          	sw	a0,-492(a5) # 20001e14 <rf_2g4_mgr+0x4>
20000bf6:	420007b7          	lui	a5,0x42000
20000bfa:	4fbc                	lw	a5,88(a5)
20000bfc:	83a1                	srli	a5,a5,0x8
20000bfe:	8b85                	andi	a5,a5,1
20000c00:	c7d1                	beqz	a5,20000c8c <omw_svc_2g4_set_access_word+0xa6>
20000c02:	4401                	li	s0,0
20000c04:	200004b7          	lui	s1,0x20000
20000c08:	200027b7          	lui	a5,0x20002
20000c0c:	e1078793          	addi	a5,a5,-496 # 20001e10 <rf_2g4_mgr>
20000c10:	c23e                	sw	a5,4(sp)
20000c12:	12c4a783          	lw	a5,300(s1) # 2000012c <reversed_access>
20000c16:	97a2                	add	a5,a5,s0
20000c18:	c03e                	sw	a5,0(sp)
20000c1a:	4712                	lw	a4,4(sp)
20000c1c:	008707b3          	add	a5,a4,s0
20000c20:	0047c503          	lbu	a0,4(a5)
20000c24:	f0003097          	auipc	ra,0xf0003
20000c28:	394080e7          	jalr	916(ra) # 10003fb8 <reverse8>
20000c2c:	4782                	lw	a5,0(sp)
20000c2e:	00a78023          	sb	a0,0(a5)
20000c32:	0405                	addi	s0,s0,1
20000c34:	4791                	li	a5,4
20000c36:	fcf41ee3          	bne	s0,a5,20000c12 <omw_svc_2g4_set_access_word+0x2c>
20000c3a:	200007b7          	lui	a5,0x20000
20000c3e:	12c7a783          	lw	a5,300(a5) # 2000012c <reversed_access>
20000c42:	4398                	lw	a4,0(a5)
20000c44:	420007b7          	lui	a5,0x42000
20000c48:	08e7a023          	sw	a4,128(a5) # 42000080 <__StackTop+0x21ffc080>
20000c4c:	200027b7          	lui	a5,0x20002
20000c50:	e147c783          	lbu	a5,-492(a5) # 20001e14 <rf_2g4_mgr+0x4>
20000c54:	8b85                	andi	a5,a5,1
20000c56:	40f007b3          	neg	a5,a5
20000c5a:	fab7f793          	andi	a5,a5,-85
20000c5e:	0aa78793          	addi	a5,a5,170
20000c62:	200026b7          	lui	a3,0x20002
20000c66:	e4c68693          	addi	a3,a3,-436 # 20001e4c <rf_2g4_preamble>
20000c6a:	0ff7f793          	zext.b	a5,a5
20000c6e:	00879713          	slli	a4,a5,0x8
20000c72:	97ba                	add	a5,a5,a4
20000c74:	01079713          	slli	a4,a5,0x10
20000c78:	97ba                	add	a5,a5,a4
20000c7a:	c29c                	sw	a5,0(a3)
20000c7c:	c2dc                	sw	a5,4(a3)
20000c7e:	c69c                	sw	a5,8(a3)
20000c80:	c6dc                	sw	a5,12(a3)
20000c82:	40c2                	lw	ra,16(sp)
20000c84:	4432                	lw	s0,12(sp)
20000c86:	44a2                	lw	s1,8(sp)
20000c88:	0151                	addi	sp,sp,20
20000c8a:	8082                	ret
20000c8c:	420007b7          	lui	a5,0x42000
20000c90:	08a7a023          	sw	a0,128(a5) # 42000080 <__StackTop+0x21ffc080>
20000c94:	bf65                	j	20000c4c <omw_svc_2g4_set_access_word+0x66>

20000c96 <omw_svc_2g4_get_sync_time>:
20000c96:	420007b7          	lui	a5,0x42000
20000c9a:	5fc8                	lw	a0,60(a5)
20000c9c:	8082                	ret

20000c9e <omw_svc_2g4_get_pend_time>:
20000c9e:	420007b7          	lui	a5,0x42000
20000ca2:	43a8                	lw	a0,64(a5)
20000ca4:	8082                	ret

20000ca6 <omw_svc_24g_is_txrx_idle>:
20000ca6:	420007b7          	lui	a5,0x42000
20000caa:	43c8                	lw	a0,4(a5)
20000cac:	8909                	andi	a0,a0,2
20000cae:	8082                	ret
20000cb0:	8082                	ret
20000cb2:	8082                	ret

20000cb4 <omw_svc_24g_sync_end>:
20000cb4:	8082                	ret

20000cb6 <RF_2G4_RADIO_Handler>:
20000cb6:	1141                	addi	sp,sp,-16
20000cb8:	c606                	sw	ra,12(sp)
20000cba:	c422                	sw	s0,8(sp)
20000cbc:	c226                	sw	s1,4(sp)
20000cbe:	420007b7          	lui	a5,0x42000
20000cc2:	4705                	li	a4,1
20000cc4:	06e78223          	sb	a4,100(a5) # 42000064 <__StackTop+0x21ffc064>
20000cc8:	43c0                	lw	s0,4(a5)
20000cca:	01041793          	slli	a5,s0,0x10
20000cce:	83c1                	srli	a5,a5,0x10
20000cd0:	c03e                	sw	a5,0(sp)
20000cd2:	00847493          	andi	s1,s0,8
20000cd6:	8811                	andi	s0,s0,4
20000cd8:	200007b7          	lui	a5,0x20000
20000cdc:	1287c783          	lbu	a5,296(a5) # 20000128 <is_rx>
20000ce0:	0ff7f793          	zext.b	a5,a5
20000ce4:	cfdd                	beqz	a5,20000da2 <RF_2G4_RADIO_Handler+0xec>
20000ce6:	200027b7          	lui	a5,0x20002
20000cea:	e097c783          	lbu	a5,-503(a5) # 20001e09 <is_sync>
20000cee:	0ff7f793          	zext.b	a5,a5
20000cf2:	ebc5                	bnez	a5,20000da2 <RF_2G4_RADIO_Handler+0xec>
20000cf4:	04049a63          	bnez	s1,20000d48 <RF_2G4_RADIO_Handler+0x92>
20000cf8:	200027b7          	lui	a5,0x20002
20000cfc:	ee07a423          	sw	zero,-280(a5) # 20001ee8 <rf_stop_desc>
20000d00:	42001737          	lui	a4,0x42001
20000d04:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
20000d08:	0ff7f793          	zext.b	a5,a5
20000d0c:	20002637          	lui	a2,0x20002
20000d10:	eef62623          	sw	a5,-276(a2) # 20001eec <rssi>
20000d14:	1ec74783          	lbu	a5,492(a4)
20000d18:	0ff7f793          	zext.b	a5,a5
20000d1c:	200026b7          	lui	a3,0x20002
20000d20:	eef6a823          	sw	a5,-272(a3) # 20001ef0 <rx_gain>
20000d24:	00070023          	sb	zero,0(a4)
20000d28:	420007b7          	lui	a5,0x42000
20000d2c:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
20000d30:	200027b7          	lui	a5,0x20002
20000d34:	ee47c783          	lbu	a5,-284(a5) # 20001ee4 <rf_2g4_wait_ack>
20000d38:	4705                	li	a4,1
20000d3a:	0ae79763          	bne	a5,a4,20000de8 <RF_2G4_RADIO_Handler+0x132>
20000d3e:	200027b7          	lui	a5,0x20002
20000d42:	ee078223          	sb	zero,-284(a5) # 20001ee4 <rf_2g4_wait_ack>
20000d46:	a8e9                	j	20000e20 <RF_2G4_RADIO_Handler+0x16a>
20000d48:	37b5                	jal	20000cb4 <omw_svc_24g_sync_end>
20000d4a:	200027b7          	lui	a5,0x20002
20000d4e:	4705                	li	a4,1
20000d50:	e0e784a3          	sb	a4,-503(a5) # 20001e09 <is_sync>
20000d54:	4782                	lw	a5,0(sp)
20000d56:	8b89                	andi	a5,a5,2
20000d58:	cbfd                	beqz	a5,20000e4e <RF_2G4_RADIO_Handler+0x198>
20000d5a:	200027b7          	lui	a5,0x20002
20000d5e:	ee07a423          	sw	zero,-280(a5) # 20001ee8 <rf_stop_desc>
20000d62:	42001737          	lui	a4,0x42001
20000d66:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
20000d6a:	0ff7f793          	zext.b	a5,a5
20000d6e:	20002637          	lui	a2,0x20002
20000d72:	eef62623          	sw	a5,-276(a2) # 20001eec <rssi>
20000d76:	1ec74783          	lbu	a5,492(a4)
20000d7a:	0ff7f793          	zext.b	a5,a5
20000d7e:	200026b7          	lui	a3,0x20002
20000d82:	eef6a823          	sw	a5,-272(a3) # 20001ef0 <rx_gain>
20000d86:	00070023          	sb	zero,0(a4)
20000d8a:	420007b7          	lui	a5,0x42000
20000d8e:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
20000d92:	200027b7          	lui	a5,0x20002
20000d96:	ee47c783          	lbu	a5,-284(a5) # 20001ee4 <rf_2g4_wait_ack>
20000d9a:	4705                	li	a4,1
20000d9c:	04e79663          	bne	a5,a4,20000de8 <RF_2G4_RADIO_Handler+0x132>
20000da0:	a0ad                	j	20000e0a <RF_2G4_RADIO_Handler+0x154>
20000da2:	200027b7          	lui	a5,0x20002
20000da6:	ee07a423          	sw	zero,-280(a5) # 20001ee8 <rf_stop_desc>
20000daa:	42001737          	lui	a4,0x42001
20000dae:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
20000db2:	0ff7f793          	zext.b	a5,a5
20000db6:	20002637          	lui	a2,0x20002
20000dba:	eef62623          	sw	a5,-276(a2) # 20001eec <rssi>
20000dbe:	1ec74783          	lbu	a5,492(a4)
20000dc2:	0ff7f793          	zext.b	a5,a5
20000dc6:	200026b7          	lui	a3,0x20002
20000dca:	eef6a823          	sw	a5,-272(a3) # 20001ef0 <rx_gain>
20000dce:	00070023          	sb	zero,0(a4)
20000dd2:	420007b7          	lui	a5,0x42000
20000dd6:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
20000dda:	200027b7          	lui	a5,0x20002
20000dde:	ee47c783          	lbu	a5,-284(a5) # 20001ee4 <rf_2g4_wait_ack>
20000de2:	4705                	li	a4,1
20000de4:	02e78263          	beq	a5,a4,20000e08 <RF_2G4_RADIO_Handler+0x152>
20000de8:	4709                	li	a4,2
20000dea:	06e78763          	beq	a5,a4,20000e58 <RF_2G4_RADIO_Handler+0x1a2>
20000dee:	470d                	li	a4,3
20000df0:	08e78263          	beq	a5,a4,20000e74 <RF_2G4_RADIO_Handler+0x1be>
20000df4:	200027b7          	lui	a5,0x20002
20000df8:	e227c783          	lbu	a5,-478(a5) # 20001e22 <rf_2g4_mgr+0x12>
20000dfc:	c3d5                	beqz	a5,20000ea0 <RF_2G4_RADIO_Handler+0x1ea>
20000dfe:	0a048963          	beqz	s1,20000eb0 <RF_2G4_RADIO_Handler+0x1fa>
20000e02:	0a041763          	bnez	s0,20000eb0 <RF_2G4_RADIO_Handler+0x1fa>
20000e06:	a871                	j	20000ea2 <RF_2G4_RADIO_Handler+0x1ec>
20000e08:	d89d                	beqz	s1,20000d3e <RF_2G4_RADIO_Handler+0x88>
20000e0a:	200027b7          	lui	a5,0x20002
20000e0e:	ee078223          	sb	zero,-284(a5) # 20001ee4 <rf_2g4_wait_ack>
20000e12:	200027b7          	lui	a5,0x20002
20000e16:	e1078793          	addi	a5,a5,-496 # 20001e10 <rf_2g4_mgr>
20000e1a:	4705                	li	a4,1
20000e1c:	02e78823          	sb	a4,48(a5)
20000e20:	200027b7          	lui	a5,0x20002
20000e24:	e1078793          	addi	a5,a5,-496 # 20001e10 <rf_2g4_mgr>
20000e28:	020787a3          	sb	zero,47(a5)
20000e2c:	200007b7          	lui	a5,0x20000
20000e30:	1287c783          	lbu	a5,296(a5) # 20000128 <is_rx>
20000e34:	0ff7f793          	zext.b	a5,a5
20000e38:	c3b9                	beqz	a5,20000e7e <RF_2G4_RADIO_Handler+0x1c8>
20000e3a:	200007b7          	lui	a5,0x20000
20000e3e:	12078423          	sb	zero,296(a5) # 20000128 <is_rx>
20000e42:	4505                	li	a0,1
20000e44:	c099                	beqz	s1,20000e4a <RF_2G4_RADIO_Handler+0x194>
20000e46:	00803533          	snez	a0,s0
20000e4a:	0fd000ef          	jal	20001746 <omw_svc_24g_rx_end>
20000e4e:	40b2                	lw	ra,12(sp)
20000e50:	4422                	lw	s0,8(sp)
20000e52:	4492                	lw	s1,4(sp)
20000e54:	0141                	addi	sp,sp,16
20000e56:	8082                	ret
20000e58:	200027b7          	lui	a5,0x20002
20000e5c:	e227c783          	lbu	a5,-478(a5) # 20001e22 <rf_2g4_mgr+0x12>
20000e60:	c395                	beqz	a5,20000e84 <RF_2G4_RADIO_Handler+0x1ce>
20000e62:	00048463          	beqz	s1,20000e6a <RF_2G4_RADIO_Handler+0x1b4>
20000e66:	02040063          	beqz	s0,20000e86 <RF_2G4_RADIO_Handler+0x1d0>
20000e6a:	200027b7          	lui	a5,0x20002
20000e6e:	ee078223          	sb	zero,-284(a5) # 20001ee4 <rf_2g4_wait_ack>
20000e72:	b77d                	j	20000e20 <RF_2G4_RADIO_Handler+0x16a>
20000e74:	200027b7          	lui	a5,0x20002
20000e78:	ee078223          	sb	zero,-284(a5) # 20001ee4 <rf_2g4_wait_ack>
20000e7c:	b755                	j	20000e20 <RF_2G4_RADIO_Handler+0x16a>
20000e7e:	0b5000ef          	jal	20001732 <omw_svc_24g_tx_end>
20000e82:	b7f1                	j	20000e4e <RF_2G4_RADIO_Handler+0x198>
20000e84:	d0fd                	beqz	s1,20000e6a <RF_2G4_RADIO_Handler+0x1b4>
20000e86:	200027b7          	lui	a5,0x20002
20000e8a:	470d                	li	a4,3
20000e8c:	eee78223          	sb	a4,-284(a5) # 20001ee4 <rf_2g4_wait_ack>
20000e90:	200027b7          	lui	a5,0x20002
20000e94:	e1078793          	addi	a5,a5,-496 # 20001e10 <rf_2g4_mgr>
20000e98:	4705                	li	a4,1
20000e9a:	02e78823          	sb	a4,48(a5)
20000e9e:	b779                	j	20000e2c <RF_2G4_RADIO_Handler+0x176>
20000ea0:	c881                	beqz	s1,20000eb0 <RF_2G4_RADIO_Handler+0x1fa>
20000ea2:	200027b7          	lui	a5,0x20002
20000ea6:	e1078793          	addi	a5,a5,-496 # 20001e10 <rf_2g4_mgr>
20000eaa:	4705                	li	a4,1
20000eac:	02e78823          	sb	a4,48(a5)
20000eb0:	200027b7          	lui	a5,0x20002
20000eb4:	ee47c783          	lbu	a5,-284(a5) # 20001ee4 <rf_2g4_wait_ack>
20000eb8:	fbb5                	bnez	a5,20000e2c <RF_2G4_RADIO_Handler+0x176>
20000eba:	b79d                	j	20000e20 <RF_2G4_RADIO_Handler+0x16a>

20000ebc <omw_svc_2g4_rx_data>:
20000ebc:	1151                	addi	sp,sp,-12
20000ebe:	c406                	sw	ra,8(sp)
20000ec0:	c222                	sw	s0,4(sp)
20000ec2:	c026                	sw	s1,0(sp)
20000ec4:	87ae                	mv	a5,a1
20000ec6:	4405                	li	s0,1
20000ec8:	20002737          	lui	a4,0x20002
20000ecc:	e1070713          	addi	a4,a4,-496 # 20001e10 <rf_2g4_mgr>
20000ed0:	028707a3          	sb	s0,47(a4)
20000ed4:	20000737          	lui	a4,0x20000
20000ed8:	12870423          	sb	s0,296(a4) # 20000128 <is_rx>
20000edc:	20002737          	lui	a4,0x20002
20000ee0:	e00704a3          	sb	zero,-503(a4) # 20001e09 <is_sync>
20000ee4:	20002737          	lui	a4,0x20002
20000ee8:	e0874703          	lbu	a4,-504(a4) # 20001e08 <autolen_pkt_desc_offset>
20000eec:	0709                	addi	a4,a4,2
20000eee:	0ff77713          	zext.b	a4,a4
20000ef2:	00371593          	slli	a1,a4,0x3
20000ef6:	20002737          	lui	a4,0x20002
20000efa:	e5c70713          	addi	a4,a4,-420 # 20001e5c <rf_2g4_rx_pkt_desc>
20000efe:	972e                	add	a4,a4,a1
20000f00:	c308                	sw	a0,0(a4)
20000f02:	078e                	slli	a5,a5,0x3
20000f04:	17fd                	addi	a5,a5,-1
20000f06:	07c2                	slli	a5,a5,0x10
20000f08:	00475583          	lhu	a1,4(a4)
20000f0c:	8fcd                	or	a5,a5,a1
20000f0e:	c35c                	sw	a5,4(a4)
20000f10:	06c2                	slli	a3,a3,0x10
20000f12:	82c1                	srli	a3,a3,0x10
20000f14:	420004b7          	lui	s1,0x42000
20000f18:	00d49a23          	sh	a3,20(s1) # 42000014 <__StackTop+0x21ffc014>
20000f1c:	85b2                	mv	a1,a2
20000f1e:	20000537          	lui	a0,0x20000
20000f22:	3bc50513          	addi	a0,a0,956 # 200003bc <rf_common_desc_rx_setfreq>
20000f26:	240d                	jal	20001148 <RADIO_CommonDescInit_SetFreq>
20000f28:	20002737          	lui	a4,0x20002
20000f2c:	200007b7          	lui	a5,0x20000
20000f30:	1a078793          	addi	a5,a5,416 # 200001a0 <rf_call_desc_list_rx_process+0x38>
20000f34:	eef72423          	sw	a5,-280(a4) # 20001ee8 <rf_stop_desc>
20000f38:	200007b7          	lui	a5,0x20000
20000f3c:	13078793          	addi	a5,a5,304 # 20000130 <rf_2g4_call_desc_list_rx>
20000f40:	c4dc                	sw	a5,12(s1)
20000f42:	c080                	sw	s0,0(s1)
20000f44:	40a2                	lw	ra,8(sp)
20000f46:	4412                	lw	s0,4(sp)
20000f48:	4482                	lw	s1,0(sp)
20000f4a:	0131                	addi	sp,sp,12
20000f4c:	8082                	ret

20000f4e <omw_svc_2g4_tx_data>:
20000f4e:	1151                	addi	sp,sp,-12
20000f50:	c406                	sw	ra,8(sp)
20000f52:	c222                	sw	s0,4(sp)
20000f54:	c026                	sw	s1,0(sp)
20000f56:	8436                	mv	s0,a3
20000f58:	4485                	li	s1,1
20000f5a:	20002737          	lui	a4,0x20002
20000f5e:	e1070713          	addi	a4,a4,-496 # 20001e10 <rf_2g4_mgr>
20000f62:	029707a3          	sb	s1,47(a4)
20000f66:	20000737          	lui	a4,0x20000
20000f6a:	12070423          	sb	zero,296(a4) # 20000128 <is_rx>
20000f6e:	20002737          	lui	a4,0x20002
20000f72:	e0874703          	lbu	a4,-504(a4) # 20001e08 <autolen_pkt_desc_offset>
20000f76:	0709                	addi	a4,a4,2
20000f78:	0ff77713          	zext.b	a4,a4
20000f7c:	200026b7          	lui	a3,0x20002
20000f80:	eab69023          	sh	a1,-352(a3) # 20001ea0 <rf_2g4_trans_len>
20000f84:	00371693          	slli	a3,a4,0x3
20000f88:	20002737          	lui	a4,0x20002
20000f8c:	ea470713          	addi	a4,a4,-348 # 20001ea4 <rf_2g4_tx_pkt_desc>
20000f90:	9736                	add	a4,a4,a3
20000f92:	c308                	sw	a0,0(a4)
20000f94:	00359793          	slli	a5,a1,0x3
20000f98:	17fd                	addi	a5,a5,-1
20000f9a:	07c2                	slli	a5,a5,0x10
20000f9c:	00475683          	lhu	a3,4(a4)
20000fa0:	8fd5                	or	a5,a5,a3
20000fa2:	c35c                	sw	a5,4(a4)
20000fa4:	85b2                	mv	a1,a2
20000fa6:	20000537          	lui	a0,0x20000
20000faa:	44c50513          	addi	a0,a0,1100 # 2000044c <rf_common_desc_tx_setfreq>
20000fae:	2a69                	jal	20001148 <RADIO_CommonDescInit_SetFreq>
20000fb0:	20002737          	lui	a4,0x20002
20000fb4:	200007b7          	lui	a5,0x20000
20000fb8:	20078793          	addi	a5,a5,512 # 20000200 <rf_call_desc_list_tx_process+0x48>
20000fbc:	eef72423          	sw	a5,-280(a4) # 20001ee8 <rf_stop_desc>
20000fc0:	0442                	slli	s0,s0,0x10
20000fc2:	8041                	srli	s0,s0,0x10
20000fc4:	420007b7          	lui	a5,0x42000
20000fc8:	00879a23          	sh	s0,20(a5) # 42000014 <__StackTop+0x21ffc014>
20000fcc:	20000737          	lui	a4,0x20000
20000fd0:	14870713          	addi	a4,a4,328 # 20000148 <rf_2g4_call_desc_list_tx>
20000fd4:	c7d8                	sw	a4,12(a5)
20000fd6:	30047773          	csrrci	a4,mstatus,8
20000fda:	c384                	sw	s1,0(a5)
20000fdc:	30071073          	csrw	mstatus,a4
20000fe0:	40a2                	lw	ra,8(sp)
20000fe2:	4412                	lw	s0,4(sp)
20000fe4:	4482                	lw	s1,0(sp)
20000fe6:	0131                	addi	sp,sp,12
20000fe8:	8082                	ret

20000fea <omw_svc_2g4_set_idle>:
20000fea:	420007b7          	lui	a5,0x42000
20000fee:	4709                	li	a4,2
20000ff0:	c398                	sw	a4,0(a5)
20000ff2:	200027b7          	lui	a5,0x20002
20000ff6:	ee87a503          	lw	a0,-280(a5) # 20001ee8 <rf_stop_desc>
20000ffa:	cd19                	beqz	a0,20001018 <omw_svc_2g4_set_idle+0x2e>
20000ffc:	1151                	addi	sp,sp,-12
20000ffe:	c406                	sw	ra,8(sp)
20001000:	2625                	jal	20001328 <start_await_dma>
20001002:	200027b7          	lui	a5,0x20002
20001006:	e1078793          	addi	a5,a5,-496 # 20001e10 <rf_2g4_mgr>
2000100a:	020787a3          	sb	zero,47(a5)
2000100e:	02078823          	sb	zero,48(a5)
20001012:	40a2                	lw	ra,8(sp)
20001014:	0131                	addi	sp,sp,12
20001016:	8082                	ret
20001018:	200027b7          	lui	a5,0x20002
2000101c:	e1078793          	addi	a5,a5,-496 # 20001e10 <rf_2g4_mgr>
20001020:	020787a3          	sb	zero,47(a5)
20001024:	02078823          	sb	zero,48(a5)
20001028:	8082                	ret

2000102a <RADIO_DescInit_Freq>:
2000102a:	1141                	addi	sp,sp,-16
2000102c:	c606                	sw	ra,12(sp)
2000102e:	c422                	sw	s0,8(sp)
20001030:	c226                	sw	s1,4(sp)
20001032:	84aa                	mv	s1,a0
20001034:	00b5d713          	srli	a4,a1,0xb
20001038:	06400793          	li	a5,100
2000103c:	02f707b3          	mul	a5,a4,a5
20001040:	e399                	bnez	a5,20001046 <RADIO_DescInit_Freq+0x1c>
20001042:	3e800793          	li	a5,1000
20001046:	7ff5f593          	andi	a1,a1,2047
2000104a:	02f58533          	mul	a0,a1,a5
2000104e:	670d                	lui	a4,0x3
20001050:	ee070713          	addi	a4,a4,-288 # 2ee0 <__STACK_SIZE+0x2be0>
20001054:	02e54433          	div	s0,a0,a4
20001058:	0c540413          	addi	s0,s0,197
2000105c:	0442                	slli	s0,s0,0x10
2000105e:	8041                	srli	s0,s0,0x10
20001060:	02f74733          	div	a4,a4,a5
20001064:	02e5e5b3          	rem	a1,a1,a4
20001068:	02f585b3          	mul	a1,a1,a5
2000106c:	67d5                	lui	a5,0x15
2000106e:	55578793          	addi	a5,a5,1365 # 15555 <driver_uart.c.106fd04a+0x1400>
20001072:	02f585b3          	mul	a1,a1,a5
20001076:	3e800793          	li	a5,1000
2000107a:	02f5c7b3          	div	a5,a1,a5
2000107e:	c03e                	sw	a5,0(sp)
20001080:	200007b7          	lui	a5,0x20000
20001084:	3bc78793          	addi	a5,a5,956 # 200003bc <rf_common_desc_rx_setfreq>
20001088:	04f48463          	beq	s1,a5,200010d0 <RADIO_DescInit_Freq+0xa6>
2000108c:	200027b7          	lui	a5,0x20002
20001090:	e127c783          	lbu	a5,-494(a5) # 20001e12 <rf_2g4_mgr+0x2>
20001094:	85be                	mv	a1,a5
20001096:	4709                	li	a4,2
20001098:	00f77363          	bgeu	a4,a5,2000109e <RADIO_DescInit_Freq+0x74>
2000109c:	4589                	li	a1,2
2000109e:	7d000793          	li	a5,2000
200010a2:	02f54533          	div	a0,a0,a5
200010a6:	0ff5f593          	zext.b	a1,a1
200010aa:	0ff57513          	zext.b	a0,a0
200010ae:	2e51                	jal	20001442 <RF_OnChip_Cfg_KVCO_Cal_val>
200010b0:	4681                	li	a3,0
200010b2:	4701                	li	a4,0
200010b4:	01441793          	slli	a5,s0,0x14
200010b8:	4602                	lw	a2,0(sp)
200010ba:	8fd1                	or	a5,a5,a2
200010bc:	8f99                	sub	a5,a5,a4
200010be:	8385                	srli	a5,a5,0x1
200010c0:	8fd5                	or	a5,a5,a3
200010c2:	c09c                	sw	a5,0(s1)
200010c4:	8526                	mv	a0,s1
200010c6:	40b2                	lw	ra,12(sp)
200010c8:	4422                	lw	s0,8(sp)
200010ca:	4492                	lw	s1,4(sp)
200010cc:	0141                	addi	sp,sp,16
200010ce:	8082                	ret
200010d0:	200027b7          	lui	a5,0x20002
200010d4:	e127c703          	lbu	a4,-494(a5) # 20001e12 <rf_2g4_mgr+0x2>
200010d8:	4785                	li	a5,1
200010da:	02f70f63          	beq	a4,a5,20001118 <RADIO_DescInit_Freq+0xee>
200010de:	420026b7          	lui	a3,0x42002
200010e2:	0cc6a783          	lw	a5,204(a3) # 420020cc <__StackTop+0x21ffe0cc>
200010e6:	ffd00737          	lui	a4,0xffd00
200010ea:	cff70713          	addi	a4,a4,-769 # ffcffcff <__StackTop+0xdfcfbcff>
200010ee:	8ff9                	and	a5,a5,a4
200010f0:	00300737          	lui	a4,0x300
200010f4:	30070713          	addi	a4,a4,768 # 300300 <__ROM_SIZE+0x2c0300>
200010f8:	8fd9                	or	a5,a5,a4
200010fa:	0cf6a623          	sw	a5,204(a3)
200010fe:	200027b7          	lui	a5,0x20002
20001102:	e127c703          	lbu	a4,-494(a5) # 20001e12 <rf_2g4_mgr+0x2>
20001106:	4785                	li	a5,1
20001108:	02f70963          	beq	a4,a5,2000113a <RADIO_DescInit_Freq+0x110>
2000110c:	800006b7          	lui	a3,0x80000
20001110:	67d5                	lui	a5,0x15
20001112:	55578713          	addi	a4,a5,1365 # 15555 <driver_uart.c.106fd04a+0x1400>
20001116:	bf79                	j	200010b4 <RADIO_DescInit_Freq+0x8a>
20001118:	420026b7          	lui	a3,0x42002
2000111c:	0cc6a783          	lw	a5,204(a3) # 420020cc <__StackTop+0x21ffe0cc>
20001120:	ffd00737          	lui	a4,0xffd00
20001124:	cff70713          	addi	a4,a4,-769 # ffcffcff <__StackTop+0xdfcfbcff>
20001128:	8ff9                	and	a5,a5,a4
2000112a:	00300737          	lui	a4,0x300
2000112e:	30070713          	addi	a4,a4,768 # 300300 <__ROM_SIZE+0x2c0300>
20001132:	8fd9                	or	a5,a5,a4
20001134:	0cf6a623          	sw	a5,204(a3)
20001138:	b7d9                	j	200010fe <RADIO_DescInit_Freq+0xd4>
2000113a:	800006b7          	lui	a3,0x80000
2000113e:	0002b737          	lui	a4,0x2b
20001142:	aab70713          	addi	a4,a4,-1365 # 2aaab <hal_clock.c.3991232a+0x11c83>
20001146:	b7bd                	j	200010b4 <RADIO_DescInit_Freq+0x8a>

20001148 <RADIO_CommonDescInit_SetFreq>:
20001148:	1151                	addi	sp,sp,-12
2000114a:	c406                	sw	ra,8(sp)
2000114c:	4601                	li	a2,0
2000114e:	3df1                	jal	2000102a <RADIO_DescInit_Freq>
20001150:	40a2                	lw	ra,8(sp)
20001152:	0131                	addi	sp,sp,12
20001154:	8082                	ret

20001156 <omw_rf_set_high_perf_apply>:
20001156:	200027b7          	lui	a5,0x20002
2000115a:	f4d7c783          	lbu	a5,-179(a5) # 20001f4d <is_high_perf>
2000115e:	0ff7f793          	zext.b	a5,a5
20001162:	c7c5                	beqz	a5,2000120a <omw_rf_set_high_perf_apply+0xb4>
20001164:	200027b7          	lui	a5,0x20002
20001168:	f4c7c783          	lbu	a5,-180(a5) # 20001f4c <is_add_rf_aon_adda_vc>
2000116c:	ef99                	bnez	a5,2000118a <omw_rf_set_high_perf_apply+0x34>
2000116e:	200027b7          	lui	a5,0x20002
20001172:	f5078793          	addi	a5,a5,-176 # 20001f50 <g_rf_cfg>
20001176:	0057c703          	lbu	a4,5(a5)
2000117a:	0709                	addi	a4,a4,2
2000117c:	00e782a3          	sb	a4,5(a5)
20001180:	200027b7          	lui	a5,0x20002
20001184:	4705                	li	a4,1
20001186:	f4e78623          	sb	a4,-180(a5) # 20001f4c <is_add_rf_aon_adda_vc>
2000118a:	420027b7          	lui	a5,0x42002
2000118e:	57b8                	lw	a4,104(a5)
20001190:	9b41                	andi	a4,a4,-16
20001192:	00476713          	ori	a4,a4,4
20001196:	d7b8                	sw	a4,104(a5)
20001198:	57f8                	lw	a4,108(a5)
2000119a:	9b41                	andi	a4,a4,-16
2000119c:	00776713          	ori	a4,a4,7
200011a0:	d7f8                	sw	a4,108(a5)
200011a2:	5bb8                	lw	a4,112(a5)
200011a4:	9b41                	andi	a4,a4,-16
200011a6:	00776713          	ori	a4,a4,7
200011aa:	dbb8                	sw	a4,112(a5)
200011ac:	5bf8                	lw	a4,116(a5)
200011ae:	9b41                	andi	a4,a4,-16
200011b0:	00776713          	ori	a4,a4,7
200011b4:	dbf8                	sw	a4,116(a5)
200011b6:	5fb8                	lw	a4,120(a5)
200011b8:	9b41                	andi	a4,a4,-16
200011ba:	00776713          	ori	a4,a4,7
200011be:	dfb8                	sw	a4,120(a5)
200011c0:	5ff0                	lw	a2,124(a5)
200011c2:	76fd                	lui	a3,0xfffff
200011c4:	0ff68693          	addi	a3,a3,255 # fffff0ff <__StackTop+0xdfffb0ff>
200011c8:	8e75                	and	a2,a2,a3
200011ca:	6705                	lui	a4,0x1
200011cc:	80070713          	addi	a4,a4,-2048 # 800 <__STACK_SIZE+0x500>
200011d0:	8e59                	or	a2,a2,a4
200011d2:	dff0                	sw	a2,124(a5)
200011d4:	0807a603          	lw	a2,128(a5) # 42002080 <__StackTop+0x21ffe080>
200011d8:	8e75                	and	a2,a2,a3
200011da:	8e59                	or	a2,a2,a4
200011dc:	08c7a023          	sw	a2,128(a5)
200011e0:	0847a603          	lw	a2,132(a5)
200011e4:	8e75                	and	a2,a2,a3
200011e6:	8e59                	or	a2,a2,a4
200011e8:	08c7a223          	sw	a2,132(a5)
200011ec:	0887a603          	lw	a2,136(a5)
200011f0:	8ef1                	and	a3,a3,a2
200011f2:	8f55                	or	a4,a4,a3
200011f4:	08e7a423          	sw	a4,136(a5)
200011f8:	0c87a703          	lw	a4,200(a5)
200011fc:	8ff77713          	andi	a4,a4,-1793
20001200:	20076713          	ori	a4,a4,512
20001204:	0ce7a423          	sw	a4,200(a5)
20001208:	8082                	ret
2000120a:	420027b7          	lui	a5,0x42002
2000120e:	57b8                	lw	a4,104(a5)
20001210:	9b41                	andi	a4,a4,-16
20001212:	00476713          	ori	a4,a4,4
20001216:	d7b8                	sw	a4,104(a5)
20001218:	57f8                	lw	a4,108(a5)
2000121a:	9b41                	andi	a4,a4,-16
2000121c:	00776713          	ori	a4,a4,7
20001220:	d7f8                	sw	a4,108(a5)
20001222:	5bb8                	lw	a4,112(a5)
20001224:	9b41                	andi	a4,a4,-16
20001226:	00776713          	ori	a4,a4,7
2000122a:	dbb8                	sw	a4,112(a5)
2000122c:	5bf8                	lw	a4,116(a5)
2000122e:	9b41                	andi	a4,a4,-16
20001230:	00776713          	ori	a4,a4,7
20001234:	dbf8                	sw	a4,116(a5)
20001236:	5fb8                	lw	a4,120(a5)
20001238:	9b41                	andi	a4,a4,-16
2000123a:	00776713          	ori	a4,a4,7
2000123e:	dfb8                	sw	a4,120(a5)
20001240:	5ff4                	lw	a3,124(a5)
20001242:	777d                	lui	a4,0xfffff
20001244:	0ff70713          	addi	a4,a4,255 # fffff0ff <__StackTop+0xdfffb0ff>
20001248:	8ef9                	and	a3,a3,a4
2000124a:	2006e693          	ori	a3,a3,512
2000124e:	dff4                	sw	a3,124(a5)
20001250:	0807a683          	lw	a3,128(a5) # 42002080 <__StackTop+0x21ffe080>
20001254:	8ef9                	and	a3,a3,a4
20001256:	2006e693          	ori	a3,a3,512
2000125a:	08d7a023          	sw	a3,128(a5)
2000125e:	0847a683          	lw	a3,132(a5)
20001262:	8ef9                	and	a3,a3,a4
20001264:	2006e693          	ori	a3,a3,512
20001268:	08d7a223          	sw	a3,132(a5)
2000126c:	0887a683          	lw	a3,136(a5)
20001270:	8f75                	and	a4,a4,a3
20001272:	20076713          	ori	a4,a4,512
20001276:	08e7a423          	sw	a4,136(a5)
2000127a:	0c87a703          	lw	a4,200(a5)
2000127e:	8ff77713          	andi	a4,a4,-1793
20001282:	20076713          	ori	a4,a4,512
20001286:	0ce7a423          	sw	a4,200(a5)
2000128a:	8082                	ret

2000128c <_rf_kvco_read_y>:
2000128c:	1151                	addi	sp,sp,-12
2000128e:	c406                	sw	ra,8(sp)
20001290:	c222                	sw	s0,4(sp)
20001292:	42002437          	lui	s0,0x42002
20001296:	0cc42783          	lw	a5,204(s0) # 420020cc <__StackTop+0x21ffe0cc>
2000129a:	10000737          	lui	a4,0x10000
2000129e:	8fd9                	or	a5,a5,a4
200012a0:	0cf42623          	sw	a5,204(s0)
200012a4:	0cc42783          	lw	a5,204(s0)
200012a8:	f0000737          	lui	a4,0xf0000
200012ac:	177d                	addi	a4,a4,-1 # efffffff <__StackTop+0xcfffbfff>
200012ae:	8ff9                	and	a5,a5,a4
200012b0:	0cf42623          	sw	a5,204(s0)
200012b4:	4785                	li	a5,1
200012b6:	cc1c                	sw	a5,24(s0)
200012b8:	4795                	li	a5,5
200012ba:	cc1c                	sw	a5,24(s0)
200012bc:	03000793          	li	a5,48
200012c0:	02f55533          	divu	a0,a0,a5
200012c4:	0515                	addi	a0,a0,5
200012c6:	0542                	slli	a0,a0,0x10
200012c8:	8141                	srli	a0,a0,0x10
200012ca:	38c9                	jal	20000b9c <delay_us>
200012cc:	0f042503          	lw	a0,240(s0)
200012d0:	052e                	slli	a0,a0,0xb
200012d2:	812d                	srli	a0,a0,0xb
200012d4:	40a2                	lw	ra,8(sp)
200012d6:	4412                	lw	s0,4(sp)
200012d8:	0131                	addi	sp,sp,12
200012da:	8082                	ret

200012dc <trigger_gpadc_temp_sampling>:
200012dc:	1151                	addi	sp,sp,-12
200012de:	c406                	sw	ra,8(sp)
200012e0:	c222                	sw	s0,4(sp)
200012e2:	420027b7          	lui	a5,0x42002
200012e6:	43d8                	lw	a4,4(a5)
200012e8:	00176713          	ori	a4,a4,1
200012ec:	c3d8                	sw	a4,4(a5)
200012ee:	40040437          	lui	s0,0x40040
200012f2:	4709                	li	a4,2
200012f4:	c018                	sw	a4,0(s0)
200012f6:	0e87a703          	lw	a4,232(a5) # 420020e8 <__StackTop+0x21ffe0e8>
200012fa:	00176713          	ori	a4,a4,1
200012fe:	0ee7a423          	sw	a4,232(a5)
20001302:	08800793          	li	a5,136
20001306:	c05c                	sw	a5,4(s0)
20001308:	6791                	lui	a5,0x4
2000130a:	0789                	addi	a5,a5,2 # 4002 <__RAM_SIZE+0x2>
2000130c:	d03c                	sw	a5,96(s0)
2000130e:	30f00793          	li	a5,783
20001312:	d83c                	sw	a5,112(s0)
20001314:	4511                	li	a0,4
20001316:	3059                	jal	20000b9c <delay_us>
20001318:	800047b7          	lui	a5,0x80004
2000131c:	0789                	addi	a5,a5,2 # 80004002 <__StackTop+0x60000002>
2000131e:	d03c                	sw	a5,96(s0)
20001320:	40a2                	lw	ra,8(sp)
20001322:	4412                	lw	s0,4(sp)
20001324:	0131                	addi	sp,sp,12
20001326:	8082                	ret

20001328 <start_await_dma>:
20001328:	420007b7          	lui	a5,0x42000
2000132c:	06078023          	sb	zero,96(a5) # 42000060 <__StackTop+0x21ffc060>
20001330:	c7c8                	sw	a0,12(a5)
20001332:	4705                	li	a4,1
20001334:	c398                	sw	a4,0(a5)
20001336:	42000737          	lui	a4,0x42000
2000133a:	06474783          	lbu	a5,100(a4) # 42000064 <__StackTop+0x21ffc064>
2000133e:	0ff7f793          	zext.b	a5,a5
20001342:	dfe5                	beqz	a5,2000133a <start_await_dma+0x12>
20001344:	420007b7          	lui	a5,0x42000
20001348:	4705                	li	a4,1
2000134a:	06e78223          	sb	a4,100(a5) # 42000064 <__StackTop+0x21ffc064>
2000134e:	06e78023          	sb	a4,96(a5)
20001352:	8082                	ret

20001354 <calc_hp_offset_at_curr_temp>:
20001354:	200027b7          	lui	a5,0x20002
20001358:	f287a783          	lw	a5,-216(a5) # 20001f28 <aon_tick.0>
2000135c:	cb99                	beqz	a5,20001372 <calc_hp_offset_at_curr_temp+0x1e>
2000135e:	40000737          	lui	a4,0x40000
20001362:	0b072703          	lw	a4,176(a4) # 400000b0 <__StackTop+0x1fffc0b0>
20001366:	8f1d                	sub	a4,a4,a5
20001368:	000287b7          	lui	a5,0x28
2000136c:	17ed                	addi	a5,a5,-5 # 27ffb <hal_clock.c.3991232a+0xf1d3>
2000136e:	0ce7f963          	bgeu	a5,a4,20001440 <calc_hp_offset_at_curr_temp+0xec>
20001372:	1101                	addi	sp,sp,-32
20001374:	ce06                	sw	ra,28(sp)
20001376:	cc22                	sw	s0,24(sp)
20001378:	ca26                	sw	s1,20(sp)
2000137a:	400807b7          	lui	a5,0x40080
2000137e:	47d4                	lw	a3,12(a5)
20001380:	40040437          	lui	s0,0x40040
20001384:	4018                	lw	a4,0(s0)
20001386:	c03a                	sw	a4,0(sp)
20001388:	4050                	lw	a2,4(s0)
2000138a:	c232                	sw	a2,4(sp)
2000138c:	502c                	lw	a1,96(s0)
2000138e:	c42e                	sw	a1,8(sp)
20001390:	47d8                	lw	a4,12(a5)
20001392:	00876713          	ori	a4,a4,8
20001396:	c7d8                	sw	a4,12(a5)
20001398:	5828                	lw	a0,112(s0)
2000139a:	c62a                	sw	a0,12(sp)
2000139c:	40000637          	lui	a2,0x40000
200013a0:	560c                	lw	a1,40(a2)
200013a2:	5838                	lw	a4,112(s0)
200013a4:	00176713          	ori	a4,a4,1
200013a8:	d838                	sw	a4,112(s0)
200013aa:	420024b7          	lui	s1,0x42002
200013ae:	3ff00713          	li	a4,1023
200013b2:	c0d8                	sw	a4,4(s1)
200013b4:	6721                	lui	a4,0x8
200013b6:	c82e                	sw	a1,16(sp)
200013b8:	8f4d                	or	a4,a4,a1
200013ba:	d618                	sw	a4,40(a2)
200013bc:	c7d4                	sw	a3,12(a5)
200013be:	3f39                	jal	200012dc <trigger_gpadc_temp_sampling>
200013c0:	4521                	li	a0,8
200013c2:	fdaff0ef          	jal	20000b9c <delay_us>
200013c6:	547c                	lw	a5,108(s0)
200013c8:	20002737          	lui	a4,0x20002
200013cc:	f5874703          	lbu	a4,-168(a4) # 20001f58 <g_rf_cfg+0x8>
200013d0:	8f99                	sub	a5,a5,a4
200013d2:	0791                	addi	a5,a5,4 # 40080004 <__StackTop+0x2007c004>
200013d4:	4037d713          	srai	a4,a5,0x3
200013d8:	200027b7          	lui	a5,0x20002
200013dc:	dec7a783          	lw	a5,-532(a5) # 20001dec <g_otp_cfg+0x2c>
200013e0:	83bd                	srli	a5,a5,0xf
200013e2:	8bfd                	andi	a5,a5,31
200013e4:	02e787b3          	mul	a5,a5,a4
200013e8:	0795                	addi	a5,a5,5
200013ea:	4729                	li	a4,10
200013ec:	02e7c7b3          	div	a5,a5,a4
200013f0:	20002737          	lui	a4,0x20002
200013f4:	f4f72423          	sw	a5,-184(a4) # 20001f48 <g_hp_offset>
200013f8:	400006b7          	lui	a3,0x40000
200013fc:	0b06a703          	lw	a4,176(a3) # 400000b0 <__StackTop+0x1fffc0b0>
20001400:	200027b7          	lui	a5,0x20002
20001404:	f2e7a423          	sw	a4,-216(a5) # 20001f28 <aon_tick.0>
20001408:	0e84a783          	lw	a5,232(s1) # 420020e8 <__StackTop+0x21ffe0e8>
2000140c:	9bf9                	andi	a5,a5,-2
2000140e:	0ef4a423          	sw	a5,232(s1)
20001412:	06042023          	sw	zero,96(s0) # 40040060 <__StackTop+0x2003c060>
20001416:	06042823          	sw	zero,112(s0)
2000141a:	40dc                	lw	a5,4(s1)
2000141c:	9bf9                	andi	a5,a5,-2
2000141e:	c0dc                	sw	a5,4(s1)
20001420:	4702                	lw	a4,0(sp)
20001422:	c018                	sw	a4,0(s0)
20001424:	4612                	lw	a2,4(sp)
20001426:	c050                	sw	a2,4(s0)
20001428:	47a2                	lw	a5,8(sp)
2000142a:	d03c                	sw	a5,96(s0)
2000142c:	4532                	lw	a0,12(sp)
2000142e:	d828                	sw	a0,112(s0)
20001430:	45c2                	lw	a1,16(sp)
20001432:	d68c                	sw	a1,40(a3)
20001434:	547c                	lw	a5,108(s0)
20001436:	40f2                	lw	ra,28(sp)
20001438:	4462                	lw	s0,24(sp)
2000143a:	44d2                	lw	s1,20(sp)
2000143c:	6105                	addi	sp,sp,32
2000143e:	8082                	ret
20001440:	8082                	ret

20001442 <RF_OnChip_Cfg_KVCO_Cal_val>:
20001442:	1171                	addi	sp,sp,-4
20001444:	6785                	lui	a5,0x1
20001446:	80478793          	addi	a5,a5,-2044 # 804 <__STACK_SIZE+0x504>
2000144a:	00f11023          	sh	a5,0(sp)
2000144e:	4789                	li	a5,2
20001450:	00f10123          	sb	a5,2(sp)
20001454:	832e                	mv	t1,a1
20001456:	005c                	addi	a5,sp,4
20001458:	97ae                	add	a5,a5,a1
2000145a:	ffc78603          	lb	a2,-4(a5)
2000145e:	47c9                	li	a5,18
20001460:	06a7e263          	bltu	a5,a0,200014c4 <RF_OnChip_Cfg_KVCO_Cal_val+0x82>
20001464:	47a1                	li	a5,8
20001466:	00a7e763          	bltu	a5,a0,20001474 <RF_OnChip_Cfg_KVCO_Cal_val+0x32>
2000146a:	00161713          	slli	a4,a2,0x1
2000146e:	01871613          	slli	a2,a4,0x18
20001472:	8661                	srai	a2,a2,0x18
20001474:	4785                	li	a5,1
20001476:	10f58d63          	beq	a1,a5,20001590 <RF_OnChip_Cfg_KVCO_Cal_val+0x14e>
2000147a:	4581                	li	a1,0
2000147c:	00159793          	slli	a5,a1,0x1
20001480:	97ae                	add	a5,a5,a1
20001482:	200025b7          	lui	a1,0x20002
20001486:	f3c58593          	addi	a1,a1,-196 # 20001f3c <g_hp>
2000148a:	95be                	add	a1,a1,a5
2000148c:	959a                	add	a1,a1,t1
2000148e:	0005c703          	lbu	a4,0(a1)
20001492:	200027b7          	lui	a5,0x20002
20001496:	f487a683          	lw	a3,-184(a5) # 20001f48 <g_hp_offset>
2000149a:	96ba                	add	a3,a3,a4
2000149c:	420015b7          	lui	a1,0x42001
200014a0:	5188                	lw	a0,32(a1)
200014a2:	77c1                	lui	a5,0xffff0
200014a4:	8d7d                	and	a0,a0,a5
200014a6:	20000737          	lui	a4,0x20000
200014aa:	2b870713          	addi	a4,a4,696 # 200002b8 <g_lp>
200014ae:	971a                	add	a4,a4,t1
200014b0:	00074783          	lbu	a5,0(a4)
200014b4:	07a2                	slli	a5,a5,0x8
200014b6:	00d60733          	add	a4,a2,a3
200014ba:	8fd9                	or	a5,a5,a4
200014bc:	8fc9                	or	a5,a5,a0
200014be:	d19c                	sw	a5,32(a1)
200014c0:	0111                	addi	sp,sp,4
200014c2:	8082                	ret
200014c4:	03a00793          	li	a5,58
200014c8:	02a7f563          	bgeu	a5,a0,200014f2 <RF_OnChip_Cfg_KVCO_Cal_val+0xb0>
200014cc:	04400793          	li	a5,68
200014d0:	00a7f763          	bgeu	a5,a0,200014de <RF_OnChip_Cfg_KVCO_Cal_val+0x9c>
200014d4:	00161713          	slli	a4,a2,0x1
200014d8:	01871613          	slli	a2,a4,0x18
200014dc:	8661                	srai	a2,a2,0x18
200014de:	40c00733          	neg	a4,a2
200014e2:	01871613          	slli	a2,a4,0x18
200014e6:	8661                	srai	a2,a2,0x18
200014e8:	4785                	li	a5,1
200014ea:	04f58963          	beq	a1,a5,2000153c <RF_OnChip_Cfg_KVCO_Cal_val+0xfa>
200014ee:	4589                	li	a1,2
200014f0:	b771                	j	2000147c <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
200014f2:	fed50793          	addi	a5,a0,-19
200014f6:	0ff7f793          	zext.b	a5,a5
200014fa:	4735                	li	a4,13
200014fc:	00f77b63          	bgeu	a4,a5,20001512 <RF_OnChip_Cfg_KVCO_Cal_val+0xd0>
20001500:	4769                	li	a4,26
20001502:	0af76463          	bltu	a4,a5,200015aa <RF_OnChip_Cfg_KVCO_Cal_val+0x168>
20001506:	4705                	li	a4,1
20001508:	00e58f63          	beq	a1,a4,20001526 <RF_OnChip_Cfg_KVCO_Cal_val+0xe4>
2000150c:	4601                	li	a2,0
2000150e:	4585                	li	a1,1
20001510:	b7b5                	j	2000147c <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
20001512:	4705                	li	a4,1
20001514:	00e58563          	beq	a1,a4,2000151e <RF_OnChip_Cfg_KVCO_Cal_val+0xdc>
20001518:	4601                	li	a2,0
2000151a:	4581                	li	a1,0
2000151c:	b785                	j	2000147c <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
2000151e:	4711                	li	a4,4
20001520:	06f77563          	bgeu	a4,a5,2000158a <RF_OnChip_Cfg_KVCO_Cal_val+0x148>
20001524:	4581                	li	a1,0
20001526:	fdf50513          	addi	a0,a0,-33
2000152a:	0ff57513          	zext.b	a0,a0
2000152e:	470d                	li	a4,3
20001530:	4601                	li	a2,0
20001532:	06a77063          	bgeu	a4,a0,20001592 <RF_OnChip_Cfg_KVCO_Cal_val+0x150>
20001536:	a031                	j	20001542 <RF_OnChip_Cfg_KVCO_Cal_val+0x100>
20001538:	4589                	li	a1,2
2000153a:	b7f5                	j	20001526 <RF_OnChip_Cfg_KVCO_Cal_val+0xe4>
2000153c:	02800793          	li	a5,40
20001540:	4589                	li	a1,2
20001542:	fe578713          	addi	a4,a5,-27 # fffeffe5 <__StackTop+0xdffebfe5>
20001546:	0ff77713          	zext.b	a4,a4
2000154a:	468d                	li	a3,3
2000154c:	04e6f363          	bgeu	a3,a4,20001592 <RF_OnChip_Cfg_KVCO_Cal_val+0x150>
20001550:	ff678713          	addi	a4,a5,-10
20001554:	0ff77713          	zext.b	a4,a4
20001558:	468d                	li	a3,3
2000155a:	00e6fc63          	bgeu	a3,a4,20001572 <RF_OnChip_Cfg_KVCO_Cal_val+0x130>
2000155e:	fe978713          	addi	a4,a5,-23
20001562:	0ff77713          	zext.b	a4,a4
20001566:	00e6f663          	bgeu	a3,a4,20001572 <RF_OnChip_Cfg_KVCO_Cal_val+0x130>
2000156a:	02300713          	li	a4,35
2000156e:	f0f777e3          	bgeu	a4,a5,2000147c <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>
20001572:	00159793          	slli	a5,a1,0x1
20001576:	97ae                	add	a5,a5,a1
20001578:	200025b7          	lui	a1,0x20002
2000157c:	f3c58593          	addi	a1,a1,-196 # 20001f3c <g_hp>
20001580:	95be                	add	a1,a1,a5
20001582:	0015c703          	lbu	a4,1(a1)
20001586:	1779                	addi	a4,a4,-2
20001588:	b729                	j	20001492 <RF_OnChip_Cfg_KVCO_Cal_val+0x50>
2000158a:	4601                	li	a2,0
2000158c:	4581                	li	a1,0
2000158e:	a011                	j	20001592 <RF_OnChip_Cfg_KVCO_Cal_val+0x150>
20001590:	4581                	li	a1,0
20001592:	00159793          	slli	a5,a1,0x1
20001596:	97ae                	add	a5,a5,a1
20001598:	200025b7          	lui	a1,0x20002
2000159c:	f3c58593          	addi	a1,a1,-196 # 20001f3c <g_hp>
200015a0:	95be                	add	a1,a1,a5
200015a2:	0015c703          	lbu	a4,1(a1)
200015a6:	0709                	addi	a4,a4,2
200015a8:	b5ed                	j	20001492 <RF_OnChip_Cfg_KVCO_Cal_val+0x50>
200015aa:	4705                	li	a4,1
200015ac:	f8e586e3          	beq	a1,a4,20001538 <RF_OnChip_Cfg_KVCO_Cal_val+0xf6>
200015b0:	4601                	li	a2,0
200015b2:	4589                	li	a1,2
200015b4:	b5e1                	j	2000147c <RF_OnChip_Cfg_KVCO_Cal_val+0x3a>

200015b6 <RF_OnChip_Corner_Cal_Cfg>:
200015b6:	1151                	addi	sp,sp,-12
200015b8:	c406                	sw	ra,8(sp)
200015ba:	28dd                	jal	200016b0 <omw_rf_cal_apply_core>
200015bc:	40a2                	lw	ra,8(sp)
200015be:	0131                	addi	sp,sp,12
200015c0:	8082                	ret

200015c2 <RF_OnChip_DCOC_Cal_Bw_Cfg>:
200015c2:	200027b7          	lui	a5,0x20002
200015c6:	f387c783          	lbu	a5,-200(a5) # 20001f38 <cur_bw>
200015ca:	00a78663          	beq	a5,a0,200015d6 <RF_OnChip_DCOC_Cal_Bw_Cfg+0x14>
200015ce:	200027b7          	lui	a5,0x20002
200015d2:	f2a78c23          	sb	a0,-200(a5) # 20001f38 <cur_bw>
200015d6:	8082                	ret

200015d8 <RF_OnChip_DCOC_Cal_Cfg>:
200015d8:	200027b7          	lui	a5,0x20002
200015dc:	577d                	li	a4,-1
200015de:	f2e78c23          	sb	a4,-200(a5) # 20001f38 <cur_bw>
200015e2:	8082                	ret

200015e4 <RF_OnChip_RC_Cal_Cfg>:
200015e4:	8082                	ret

200015e6 <RF_OnChip_KVCO_Cal_Cfg>:
200015e6:	8082                	ret

200015e8 <RF_OnChip_Base_Init>:
200015e8:	1151                	addi	sp,sp,-12
200015ea:	c406                	sw	ra,8(sp)
200015ec:	c222                	sw	s0,4(sp)
200015ee:	c026                	sw	s1,0(sp)
200015f0:	42002437          	lui	s0,0x42002
200015f4:	441c                	lw	a5,8(s0)
200015f6:	fc07f793          	andi	a5,a5,-64
200015fa:	01e7e793          	ori	a5,a5,30
200015fe:	c41c                	sw	a5,8(s0)
20001600:	479d                	li	a5,7
20001602:	c85c                	sw	a5,20(s0)
20001604:	4c5c                	lw	a5,28(s0)
20001606:	7771                	lui	a4,0xffffc
20001608:	0741                	addi	a4,a4,16 # ffffc010 <__StackTop+0xdfff8010>
2000160a:	8ff9                	and	a5,a5,a4
2000160c:	6711                	lui	a4,0x4
2000160e:	f8870713          	addi	a4,a4,-120 # 3f88 <__STACK_SIZE+0x3c88>
20001612:	8fd9                	or	a5,a5,a4
20001614:	cc5c                	sw	a5,28(s0)
20001616:	420014b7          	lui	s1,0x42001
2000161a:	509c                	lw	a5,32(s1)
2000161c:	ff010737          	lui	a4,0xff010
20001620:	177d                	addi	a4,a4,-1 # ff00ffff <__StackTop+0xdf00bfff>
20001622:	8ff9                	and	a5,a5,a4
20001624:	00140737          	lui	a4,0x140
20001628:	8fd9                	or	a5,a5,a4
2000162a:	d09c                	sw	a5,32(s1)
2000162c:	47b1                	li	a5,12
2000162e:	14f4a823          	sw	a5,336(s1) # 42001150 <__StackTop+0x21ffd150>
20001632:	405c                	lw	a5,4(s0)
20001634:	2007e793          	ori	a5,a5,512
20001638:	c05c                	sw	a5,4(s0)
2000163a:	400007b7          	lui	a5,0x40000
2000163e:	470d                	li	a4,3
20001640:	30e7a023          	sw	a4,768(a5) # 40000300 <__StackTop+0x1fffc300>
20001644:	0e042783          	lw	a5,224(s0) # 420020e0 <__StackTop+0x21ffe0e0>
20001648:	e3f7f793          	andi	a5,a5,-449
2000164c:	0c07e793          	ori	a5,a5,192
20001650:	0ef42023          	sw	a5,224(s0)
20001654:	0e442783          	lw	a5,228(s0)
20001658:	e1f7f793          	andi	a5,a5,-481
2000165c:	1607e793          	ori	a5,a5,352
20001660:	0ef42223          	sw	a5,228(s0)
20001664:	0d442783          	lw	a5,212(s0)
20001668:	6705                	lui	a4,0x1
2000166a:	80070713          	addi	a4,a4,-2048 # 800 <__STACK_SIZE+0x500>
2000166e:	8fd9                	or	a5,a5,a4
20001670:	0cf42a23          	sw	a5,212(s0)
20001674:	34cd                	jal	20001156 <omw_rf_set_high_perf_apply>
20001676:	0ac42783          	lw	a5,172(s0)
2000167a:	eff7f793          	andi	a5,a5,-257
2000167e:	0af42623          	sw	a5,172(s0)
20001682:	200007b7          	lui	a5,0x20000
20001686:	5367c783          	lbu	a5,1334(a5) # 20000536 <rf_wb_sat_th>
2000168a:	10f4ac23          	sw	a5,280(s1)
2000168e:	6711                	lui	a4,0x4
20001690:	fff70793          	addi	a5,a4,-1 # 3fff <__STACK_SIZE+0x3cff>
20001694:	12f4a823          	sw	a5,304(s1)
20001698:	40a2                	lw	ra,8(sp)
2000169a:	4412                	lw	s0,4(sp)
2000169c:	4482                	lw	s1,0(sp)
2000169e:	0131                	addi	sp,sp,12
200016a0:	8082                	ret

200016a2 <RF_OnChip_Cali_Cfg>:
200016a2:	1151                	addi	sp,sp,-12
200016a4:	c406                	sw	ra,8(sp)
200016a6:	3f01                	jal	200015b6 <RF_OnChip_Corner_Cal_Cfg>
200016a8:	3f05                	jal	200015d8 <RF_OnChip_DCOC_Cal_Cfg>
200016aa:	40a2                	lw	ra,8(sp)
200016ac:	0131                	addi	sp,sp,12
200016ae:	8082                	ret

200016b0 <omw_rf_cal_apply_core>:
200016b0:	400806b7          	lui	a3,0x40080
200016b4:	1046a603          	lw	a2,260(a3) # 40080104 <__StackTop+0x2007c104>
200016b8:	20002737          	lui	a4,0x20002
200016bc:	f5070713          	addi	a4,a4,-176 # 20001f50 <g_rf_cfg>
200016c0:	00474783          	lbu	a5,4(a4)
200016c4:	078e                	slli	a5,a5,0x3
200016c6:	00574583          	lbu	a1,5(a4)
200016ca:	05a2                	slli	a1,a1,0x8
200016cc:	8fcd                	or	a5,a5,a1
200016ce:	00174583          	lbu	a1,1(a4)
200016d2:	05ba                	slli	a1,a1,0xe
200016d4:	8fcd                	or	a5,a5,a1
200016d6:	fffc05b7          	lui	a1,0xfffc0
200016da:	8e6d                	and	a2,a2,a1
200016dc:	8fd1                	or	a5,a5,a2
200016de:	6609                	lui	a2,0x2
200016e0:	0609                	addi	a2,a2,2 # 2002 <__STACK_SIZE+0x1d02>
200016e2:	8fd1                	or	a5,a5,a2
200016e4:	10f6a223          	sw	a5,260(a3)
200016e8:	1106a783          	lw	a5,272(a3)
200016ec:	87f7f613          	andi	a2,a5,-1921
200016f0:	00774783          	lbu	a5,7(a4)
200016f4:	17f9                	addi	a5,a5,-2
200016f6:	079e                	slli	a5,a5,0x7
200016f8:	8fd1                	or	a5,a5,a2
200016fa:	10f6a823          	sw	a5,272(a3)
200016fe:	42002637          	lui	a2,0x42002
20001702:	460c                	lw	a1,8(a2)
20001704:	800807b7          	lui	a5,0x80080
20001708:	87f78793          	addi	a5,a5,-1921 # 8007f87f <__StackTop+0x6007b87f>
2000170c:	8dfd                	and	a1,a1,a5
2000170e:	00274683          	lbu	a3,2(a4)
20001712:	0685                	addi	a3,a3,1
20001714:	00374783          	lbu	a5,3(a4)
20001718:	079e                	slli	a5,a5,0x7
2000171a:	00074703          	lbu	a4,0(a4)
2000171e:	076e                	slli	a4,a4,0x1b
20001720:	8fd9                	or	a5,a5,a4
20001722:	01369713          	slli	a4,a3,0x13
20001726:	8fd9                	or	a5,a5,a4
20001728:	06de                	slli	a3,a3,0x17
2000172a:	8fd5                	or	a5,a5,a3
2000172c:	8fcd                	or	a5,a5,a1
2000172e:	c61c                	sw	a5,8(a2)
20001730:	8082                	ret

20001732 <omw_svc_24g_tx_end>:
20001732:	200027b7          	lui	a5,0x20002
20001736:	fa0784a3          	sb	zero,-87(a5) # 20001fa9 <tx_restart_flag>
2000173a:	200027b7          	lui	a5,0x20002
2000173e:	4705                	li	a4,1
20001740:	f6e788a3          	sb	a4,-143(a5) # 20001f71 <current_tx_rx_switch_flag>
20001744:	8082                	ret

20001746 <omw_svc_24g_rx_end>:
20001746:	200027b7          	lui	a5,0x20002
2000174a:	e1078793          	addi	a5,a5,-496 # 20001e10 <rf_2g4_mgr>
2000174e:	02078fa3          	sb	zero,63(a5)
20001752:	200027b7          	lui	a5,0x20002
20001756:	fa078423          	sb	zero,-88(a5) # 20001fa8 <rx_restart_flag>
2000175a:	e151                	bnez	a0,200017de <omw_svc_24g_rx_end+0x98>
2000175c:	200027b7          	lui	a5,0x20002
20001760:	f747a783          	lw	a5,-140(a5) # 20001f74 <ptr_rx_data>
20001764:	cfad                	beqz	a5,200017de <omw_svc_24g_rx_end+0x98>
20001766:	1151                	addi	sp,sp,-12
20001768:	c406                	sw	ra,8(sp)
2000176a:	c222                	sw	s0,4(sp)
2000176c:	200027b7          	lui	a5,0x20002
20001770:	faa7c783          	lbu	a5,-86(a5) # 20001faa <tx_rx_cfg_mode>
20001774:	0ff7f793          	zext.b	a5,a5
20001778:	e7b1                	bnez	a5,200017c4 <omw_svc_24g_rx_end+0x7e>
2000177a:	200027b7          	lui	a5,0x20002
2000177e:	f7478793          	addi	a5,a5,-140 # 20001f74 <ptr_rx_data>
20001782:	4398                	lw	a4,0(a5)
20001784:	20002437          	lui	s0,0x20002
20001788:	e1040413          	addi	s0,s0,-496 # 20001e10 <rf_2g4_mgr>
2000178c:	01e44683          	lbu	a3,30(s0)
20001790:	00d70023          	sb	a3,0(a4)
20001794:	4398                	lw	a4,0(a5)
20001796:	02544683          	lbu	a3,37(s0)
2000179a:	00d700a3          	sb	a3,1(a4)
2000179e:	4388                	lw	a0,0(a5)
200017a0:	439c                	lw	a5,0(a5)
200017a2:	0017c583          	lbu	a1,1(a5)
200017a6:	0589                	addi	a1,a1,2 # fffc0002 <__StackTop+0xdffbc002>
200017a8:	0ff5f593          	zext.b	a1,a1
200017ac:	b02ff0ef          	jal	20000aae <rf_2g4_rx_handler>
200017b0:	00040f23          	sb	zero,30(s0)
200017b4:	020402a3          	sb	zero,37(s0)
200017b8:	02040323          	sb	zero,38(s0)
200017bc:	40a2                	lw	ra,8(sp)
200017be:	4412                	lw	s0,4(sp)
200017c0:	0131                	addi	sp,sp,12
200017c2:	8082                	ret
200017c4:	200027b7          	lui	a5,0x20002
200017c8:	f747a503          	lw	a0,-140(a5) # 20001f74 <ptr_rx_data>
200017cc:	200007b7          	lui	a5,0x20000
200017d0:	5387d583          	lhu	a1,1336(a5) # 20000538 <rf_2g4_rx_data_length>
200017d4:	0ff5f593          	zext.b	a1,a1
200017d8:	ad6ff0ef          	jal	20000aae <rf_2g4_rx_handler>
200017dc:	b7c5                	j	200017bc <omw_svc_24g_rx_end+0x76>
200017de:	8082                	ret
