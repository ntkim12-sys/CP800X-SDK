#include "logic.h"

uint32_t start_tick_time = 0;
uint8_t is_already = 0;			// 부팅 표시가 끝났는가 (feature.c 도 사용)
uint8_t send_flag_2g4 = 0;
uint8_t send_times_2g4 = 0;
static uint32_t trg_on_tick_time = 0;			//트리거 시각
static uint8_t light_dim_lock = 0;
static uint8_t light_off_lock = 0;
uint32_t tick_send_2g4 = 0;
uint8_t random_count = 0;

/* 리모컨 중계 재송신 (감지 재송신과 따로) */
static uint8_t send_flag_ir_2g4 = 0;
static uint8_t send_times_ir_2g4 = 0;
static uint32_t tick_send_ir_2g4 = 0;
static uint8_t random_count_ir = 0;

/* 설정 동기화: 자기 리모컨 명령 뒤 10 s 마다 6번, 한 번에 20 ms 간격 10프레임 (V1.2 와 같음) */
static uint8_t is_sync = 0;
static uint8_t sync_count = 0;
static uint32_t tick_sync = 0;

/* 자기 리모컨으로 방금 처리한 키 (같은 리모컨 신호를 받은 다른 램프의 중계를 거르는 데 씀) */
#define OWN_ECHO_US		1000000U
static uint32_t own_code = 0;
static uint32_t own_tick = 0;

static void ble_sync_handle(uint32_t message);
static void ble_sync_send(void);

/*************************************************************************************************
 * @함수: ir_handle
 * @기능: 적외선 이벤트 처리 함수
 * @파라미터: 적외선 코드값
 * @반환: 없음
 ************************************************************************************************/
void ir_handle(uint32_t data)
{
	//적외선 코드값 처리 로직
	switch (data) {
		default: break;
	}	
}

/*************************************************************************************************
 * @함수: radar_handle
 * @기능: 레이더 이벤트 처리 함수
 * @파라미터: 이벤트 데이터
 * @반환: 없음
 ************************************************************************************************/
void radar_handle(uint32_t data)
{
	//차단 시간 안인지 판단하고, 차단 시간이 아니면 점등
	if (light_off_lock == 0)
	{
		dev_set_light_on_trg();
	}
}

/*************************************************************************************************
 * @함수: ble_handle
 * @기능: 블루투스 이벤트 처리 함수
 * @파라미터: 블루투스 수신 데이터
 * @반환: 없음
 ************************************************************************************************/
void ble_handle(uint32_t data);

/*************************************************************************************************
 * @함수: light_sensor_handle
 * @기능: 광센서 이벤트 처리 함수
 * @파라미터: 광센서 판정 상태
 * @반환: 없음
 ************************************************************************************************/
void light_sensor_handle(uint32_t data);

/*************************************************************************************************
 * @함수: light_process
 * @기능: 램프 처리 함수
 * @파라미터: 없음
 * @반환: 없음
 ************************************************************************************************/
void light_process(void)
{
	uint32_t tick_time = hal_clock_get_system_tick();
	
	light_status_t light_status = dev_get_light_status();
	switch (light_status) {
		case LIGHT_STATUS_ON_FULL : 
			//log_printf("LIGHT_STATUS_ON_FULL\n");
			if (!is_already && (hal_clock_time_exceed(start_tick_time, 5000 * 1000)))
			{
				light_into_dim();
				is_already = 1;
			}
			break;
		case LIGHT_STATUS_ON_TRG :
			if (tick_time - trg_on_tick_time > app_param.delay * 1000)	//유지 시간이 지나면 소등
			{
				light_into_dim();
			}
			break;
		case LIGHT_STATUS_ON_DIM : 
			// 트리거 뒤 차단 시간 안인지 판단
			if ((light_dim_lock == 1) && (tick_time - trg_on_tick_time > PARA_TRG_OFF_SIL_MS * 1000))
			{
				// 차단 해제
				light_dim_lock = 0;
			}
			
			if ((app_param.dim_delay != 0xFFFFFFFF)  && (tick_time - trg_on_tick_time > app_param.dim_delay * 1000))
			{
				dev_set_radar_data_update(0);
				dev_set_light_off();
				//log_printf("LIGHT_STATUS_OFF\n");
				trg_on_tick_time = tick_time;
				light_off_lock = 1;
			}
			
			break;
		case LIGHT_STATUS_OFF : 
			// 트리거 뒤 차단 시간 안인지 판단
			if ((light_off_lock == 1) && (tick_time - trg_on_tick_time > PARA_TRG_OFF_SIL_MS * 1000))
			{
				// 차단 해제
				light_off_lock = 0;
			}
			//log_printf("LIGHT_STATUS_OFF\n");
			break;
		case LIGHT_STATUS_FILCK :
			if (tick_time - trg_on_tick_time > FLICKER_PERIODS_MS * 1000)	//트리거 시각 기록
			{
				dev_light_ficker_dim();
				is_already = 1;
			}
		default: 
			break;
	}
}

/* 두 램프가 같은 리모컨 신호를 직접 받으면 서로의 중계가 돌아온다. 이미 자기가 처리했거나 처리하려는
 * 키면 다시 실행하지 않음 (확인 표시가 처음부터 다시 시작되고 ±5 % 가 두 번 적용되는 것을 막음) */
static uint8_t is_own_echo(uint32_t code)
{
	uint8_t pending = (!myPressStatus.is_send && myPressStatus.ir_code != 0);
	uint8_t recent = (own_code != 0 && !hal_clock_time_exceed(own_tick, OWN_ECHO_US));
	if ((code >> 24) == CMD_CUSTOM)
	{
		uint32_t sub = (code >> 16) & 0xFFU, key;
		if (sub == SUB_LEARN || sub == SUB_BR_UP) key = 0x03U;
		else if (sub == SUB_OFF || sub == SUB_BR_DN) key = 0x07U;
		else return 0;
		return (pending && ((~(myPressStatus.ir_code >> 24)) & 0xFFU) == key) ||
		       (recent && ((~(own_code >> 24)) & 0xFFU) == key);
	}
	return (pending && myPressStatus.ir_code == code) || (recent && own_code == code);
}

/**
 * @brief 이벤트 처리
 * @param 없음
 * @return 없음
 * @note 이벤트를 처리
 */
void app_process_events(void)
{
	event_msg_t msg;
	uint8_t event = 0;
	
	while (event_available())
	{
		event_get(&msg);
		
		switch(msg.type)
		{
		case EVENT_IR:
		{
			uint8_t group = param_get_group();
			own_code = msg.data;
			own_tick = hal_clock_get_system_tick();
			// 그 키를 실제로 2.4G 로 중계한 경우에만 재송신을 시작함.
			// 그렇지 않으면 버퍼에 남은 직전 중계 키의 옛 프레임이 다시 송신되어,
			// 다른 조명이 3초(중복 제거 TTL) 뒤에 옛 키값을 잘못 처리해 깜빡임
			uint8_t relayed = ir_event_handle(msg.data, 1, 0);
			if (param_get_group() != group)
			{
				is_sync = 0;		// 그룹을 바꿨으면 새 그룹에 이전 설정을 밀어 넣지 않음
			}
			else if (relayed)
			{
				logic_start_resend();
				is_sync = 1;
				sync_count = 0;
				tick_sync = hal_clock_get_system_tick();
			}
			//log_printf("ir_code:%08X\n", msg.data);
			//log_printf("event_ir\n");
			break;
		}

			case EVENT_BLE:
				if (msg.ev == EVENT_IR)
				{
					if (rf_2g4_reward_data_ir(msg.group, msg.id, msg.data, msg.press))
					{
						logic_start_resend();
						if (msg.group == param_get_group() && !is_own_echo(msg.data))
						{
							if (!((msg.data >> 24) == CMD_CUSTOM && ((msg.data >> 16) & 0xFFU) == SUB_CLAIM))
								is_sync = 0;	// 더 새 명령이 다른 램프에서 옴 → 내 동기화는 중단
							ir_event_handle(msg.data, 0, msg.press);
						}
					}
				}
				else
				{
					event = rf_2g4_reward_data(msg.group, msg.ev, msg.id, msg.data);
					if (event)
					{
						send_flag_2g4 = 1;
						send_times_2g4 = 0;
						tick_send_2g4 = hal_clock_get_system_tick();
						random_count = 10 + (tick_send_2g4 % 40);

						if (msg.group == param_get_group())
						{
							if (event == EVENT_RADAR)	//점등 조건을 만족하는지
							{
								if (radar_event_condition())
								{
									if (!feat_chase_delay(msg.data))	// V1.3: 순차 점등이면 |순번 차이| x 간격 뒤에 점등
									{
										radar_light_on();
									}
								}
							}
							else if (event == EVENT_BLE_SYNC && !is_sync)	// 내가 동기화 중이면 남의 값은 안 받음
							{
								ble_sync_handle(msg.data);
							}
						}
					}
				}
				//log_printf("event_ble\n");
				break;

			case EVENT_RADAR:
				if (radar_event_condition())	//점등 조건을 만족하는지
				{
					// 데이터 중계
					rf_2g4_creatAndSend_data();
					send_flag_2g4 = 1;
					send_times_2g4 = 0;
					tick_send_2g4 = hal_clock_get_system_tick();
					random_count = 10 + (tick_send_2g4 % 40);
					radar_light_on();
					//log_printf("event_radar\n"); 
				}
				break;
				
			case EVENT_LIGHT_SENSOR:
				log_printf("event_light_sensor\n"); 
				break;
				
			case EVENT_NONE:
				log_printf("event_none\n"); 
				break;
			
			default:
				break;
		}
	}
}

void ir_process(void)
{
	//ir_app_run();
	ir_key_scan();
}

/**
 * @brief 레이더 트리거 점등
 * @param 없음
 * @return 없음
 * @note 레이더가 점등을 트리거할 때의 처리 로직
 */
void radar_light_on(void)
{
	dev_set_radar_data_update(1);
	dev_set_light_on_trg();			//	점등하고 트리거 상태로 설정
	//dev_set_radar_data_update(0);
	//log_printf("LIGHT_STATUS_ON_TRG\n");
	trg_on_tick_time = hal_clock_get_system_tick();	//트리거 시각 기록
}

/**
 * @brief 레이더 이벤트 처리 조건
 * @param 없음
 * @return 없음
 * @note 광센서와 램프 상태가 조건을 만족하는지 판단, 광센서는 소등 상태일 때만 판단하면 됨
 */
uint8_t radar_event_condition(void)
{
	//is_already 초기화		param_get_mode() == PARAM_SENSOR_MODE  센서 모드일 때만 트리거 모드로 들어감
	//light_off_lock == 0) && (light_dim_lock == 0 차단
	//(dev_get_ls_status() == LIGHT_SENSOR_DARK) || (dev_get_light_status() != LIGHT_STATUS_ON_DIM && dev_get_light_status() != LIGHT_STATUS_FILCK)  광센서 판정. LIGHT_STATUS_ON_FULL 상태에서는 광센서 판정이 필요 없고, LIGHT_STATUS_FILCK 상태에서는 들어갈 수 없음
	return (is_already && (param_get_mode() == PARAM_SENSOR_MODE) && (light_off_lock == 0) && (light_dim_lock == 0) && (((dev_get_ls_status() == LIGHT_SENSOR_DARK) || (dev_get_light_status() == LIGHT_STATUS_ON_FULL)) && (dev_get_light_status() != LIGHT_STATUS_FILCK) && (dev_get_light_status() != LIGHT_STATUS_SEQ)));
}

void eliminate_dithering_run(void)
{
	// 리모컨 중계가 우선: 따로 21번 재송신하고, 그동안 감지 재송신은 미룸
	if (send_flag_ir_2g4 && hal_clock_time_exceed(tick_send_ir_2g4, random_count_ir * 1000))
	{
		if (send_times_ir_2g4++ > 20)
		{
			send_flag_ir_2g4 = 0;
			send_times_ir_2g4 = 0;
		} else
		{
			rf_2g4_send_data_ir();
			tick_send_ir_2g4 = hal_clock_get_system_tick();
			random_count_ir = 10 + (tick_send_ir_2g4 % 20);
		}
	}

	if (is_sync)
	{
		static uint32_t tick_burst = 0;
		if (hal_clock_time_exceed(tick_sync, 10 * 1000 * 1000))
		{
			ble_sync_send();
			tick_sync = hal_clock_get_system_tick();
			tick_burst = tick_sync;
			if (++sync_count >= 60)
			{
				sync_count = 0;
				is_sync = 0;
			}
		}
		if ((sync_count % 10) && hal_clock_time_exceed(tick_burst, 20 * 1000))
		{
			tick_burst = hal_clock_get_system_tick();
			sync_count++;
			rf_2g4_sync();
		}
	}

	if ((send_flag_2g4 == 1) && !send_flag_ir_2g4 && hal_clock_time_exceed(tick_send_2g4, random_count * 1000))
	{
		if (send_times_2g4++ > 15)
		{
			send_flag_2g4 = 0;
			send_times_2g4 = 0;
		} else
		{
			rf_2g4_send_data();
			tick_send_2g4 = hal_clock_get_system_tick();
			random_count = 10 + (tick_send_2g4 % 40);
		}

	}
	
//	if (hal_clock_time_exceed(run_tick, 500 * 1000))
//	{
//		run_tick = hal_clock_get_system_tick();
//		rf_2g4_send_bugger();
//	}
	

}

/* V1.3: 방금 쓴 리모컨 프레임(adv_tx_buf_ir)을 재송신 루프(eliminate_dithering_run)에 등록 */
void logic_start_resend(void)
{
	send_flag_ir_2g4 = 1;
	send_times_ir_2g4 = 0;
	tick_send_ir_2g4 = hal_clock_get_system_tick();
	random_count_ir = 10 + (tick_send_ir_2g4 % 20);
}

/* ── 설정 동기화 프레임 ──────────────────────────────────────────────────────────
 * 4비트씩: [31:28] 유지시간, [27:24] 점등 밝기, [23:20] 대기 밝기, [19:16] 감도, [15:12] 조도.
 * 값은 표의 (번호 = 위치 + 1), 0 = 표에 없는 값이라 받는 쪽이 바꾸지 않음.
 * 번호 1~8 (감도 1~6) 은 V1.2 와 같고, 유지 9 (0x1F 의 15 s) 와 감도 7 (0x1F 길게) 은 추가 */
static const uint32_t k_sync_delay[] = { PARAM_ON_TIMER_2S, PARAM_ON_TIMER_10S, PARAM_ON_TIMER_20S, PARAM_ON_TIMER_30S,
	PARAM_ON_TIMER_60S, PARAM_ON_TIMER_3MIN, PARAM_ON_TIMER_5MIN, PARAM_ON_TIMER_10MIN, PARAM_ON_TIMER_1F };
static const uint32_t k_sync_duty[] = { PARAM_POWER_50, PARAM_POWER_100 };
static const uint32_t k_sync_dim[] = { PARAM_DIMMING_LEVEL_0, PARAM_DIMMING_LEVLE_10, PARAM_DIMMING_LEVEL_20, PARAM_DIMMING_LEVEL_30 };
static const uint32_t k_sync_sens[] = { PARAM_DETECTION_RANGE_LEVEL1, PARAM_DETECTION_RANGE_LEVEL2, PARAM_DETECTION_RANGE_LEVEL3,
	PARAM_DETECTION_RANGE_LEVEL4, PARAM_DETECTION_RANGE_LEVEL5, PARAM_DETECTION_RANGE_SENSOR, SENS_1F_LONG };
static const uint32_t k_sync_lux[] = { PARAM_LUX_LEVEL_1, PARAM_LUX_LEVEL_2, PARAM_LUX_NIGHT, PARAM_LUX_DAY };

#define COUNT_OF(a)		(sizeof(a) / sizeof((a)[0]))

static uint32_t sync_code(const uint32_t *t, uint32_t n, uint32_t v)
{
	for (uint32_t i = 0; i < n; i++)
		if (t[i] == v) return i + 1U;
	return 0;
}

static void ble_sync_send(void)
{
	if (param_get_group() == 0xFF) return;
	uint32_t msg = (sync_code(k_sync_delay, COUNT_OF(k_sync_delay), param_get_delay()) << 28)
		| (sync_code(k_sync_duty, COUNT_OF(k_sync_duty), param_get_duty()) << 24)
		| (sync_code(k_sync_dim, COUNT_OF(k_sync_dim), param_get_dim_duty()) << 20)
		| (sync_code(k_sync_sens, COUNT_OF(k_sync_sens), param_get_radar_sensitivity()) << 16)
		| (sync_code(k_sync_lux, COUNT_OF(k_sync_lux), param_get_light_threshold()) << 12);
	rf_2g4_sync_init(msg);
}

/* 받은 값 중 다른 것만 바꾸고, 바뀐 게 있을 때만 플래시에 한 번 저장 */
static void ble_sync_handle(uint32_t message)
{
	params before = app_param;
	uint32_t c;
	c = message >> 28;
	if (c >= 1U && c <= COUNT_OF(k_sync_delay)) param_set_delay(k_sync_delay[c - 1U], 0);
	c = (message >> 24) & 0xFU;
	if (c >= 1U && c <= COUNT_OF(k_sync_duty)) param_set_duty((uint8_t)k_sync_duty[c - 1U], 0);
	c = (message >> 20) & 0xFU;
	if (c >= 1U && c <= COUNT_OF(k_sync_dim)) param_set_dim_duty((uint8_t)k_sync_dim[c - 1U], 0);
	c = (message >> 16) & 0xFU;
	if (c >= 1U && c <= COUNT_OF(k_sync_sens)) param_set_radar_sensitivity(k_sync_sens[c - 1U], 0);
	c = (message >> 12) & 0xFU;
	if (c >= 1U && c <= COUNT_OF(k_sync_lux)) param_set_light_threshold((uint16_t)k_sync_lux[c - 1U], 0);

	uint8_t delay_ch = before.delay != app_param.delay;
	uint8_t duty_ch = before.duty != app_param.duty;
	uint8_t dim_ch = before.dim_duty != app_param.dim_duty;
	uint8_t sens_ch = before.radar_sensitivity != app_param.radar_sensitivity;
	uint8_t lux_ch = before.light_threshold != app_param.light_threshold;
	if (!(delay_ch || duty_ch || dim_ch || sens_ch || lux_ch)) return;

	param_save();
	if (sens_ch) dev_set_radar_th_iir();
	light_status_t st = dev_get_light_status();
	if (!feat_seq_active() && ((dim_ch && st == LIGHT_STATUS_ON_DIM) || (duty_ch && st == LIGHT_STATUS_ON_TRG)))
	{
		feat_set_remote(1);
		dev_light_reapply();
		feat_set_remote(0);
	}
}

/* V1.3: 현재 모드(수동/센서/끔)대로 램프 복귀 (표시가 끝났을 때, 강제 ON/OFF 키) */
void feat_apply_mode(void)
{
	switch (param_get_mode()) {
		case PARAM_LAMP_MODE:
			is_already = 1;
			dev_set_light_on_full();
			break;
		case PARAM_OFF_MODE:
			dev_set_light_off();
			break;
		default:
			light_into_dim();	// 센서 모드: 대기 진입 (2 s 감지 금지 포함)
			is_already = 1;
			break;
	}
}

/* V1.3: 밝기 ±BRIGHT_STEP_PCT % (이 기기만. 그룹에는 SUB_BR_UP/DN 명령으로 전달) */
void feat_bright_step(uint8_t up)
{
	uint32_t step = BRIGHT_STEP_PCT;
	uint8_t lamp = (param_get_mode() == PARAM_LAMP_MODE);
	uint32_t v = lamp ? param_get_on_duty() : param_get_duty();
	v = up ? (v + step > 100U ? 100U : v + step) : (v < BRIGHT_MIN_PCT + step ? BRIGHT_MIN_PCT : v - step);
	if (lamp) param_set_on_duty((uint8_t)v, 1); else param_set_duty((uint8_t)v, 1);
	light_status_t st = dev_get_light_status();
	if ((lamp && st == LIGHT_STATUS_ON_FULL) || (!lamp && st == LIGHT_STATUS_ON_TRG))
	{
		feat_set_remote(1);
		dev_light_reapply();
		feat_set_remote(0);
	}
}

#if DISPLAY_WRR
/* WRR-1020 과 같은 표시 순서 (feature.c 참고). 키 처리 뒤 램프를 어떻게 돌려놓나 */
static void key_display(uint32_t key, uint8_t lng, uint8_t is_ir, uint8_t shown)
{
	if (key > 0x1FU) return;
	if (lng && LONG_ACK && !feat_long_ack_done() && !is_ir)
	{
		feat_seq_start(SEQ_ACK, 0);		// 그룹에서 받은 길게 명령. 자기 리모컨은 feature.c press_task 가 1.75 s / 뗀 뒤에 표시
		feat_long_ack_mark();
	}
	else if (feat_seq_active() && shown)
	{
		// 누르는 중 시작한 확인 표시가 아직 진행 중 → 끝나면 seq_end 가 바뀐 모드대로 복귀
	}
	else if (key == 0x1CU || key == 0x1DU)	// 강제 ON / OFF: 표시 없이 페이드로
	{
		feat_set_remote(1);
		feat_apply_mode();
		feat_set_remote(0);
	}
	else if ((key & 0x1AU) == 0x02U || key - 0x18U < 4U)	// 02 03 06 07, 18~1B: 밝기 키는 표시 없음
	{
		feat_set_remote(1);
		dev_light_reapply();
		feat_set_remote(0);
	}
	else if (shown)				// 확인 표시는 누르는 중 이미 끝남
	{
		feat_set_remote(1);
		feat_apply_mode();
		feat_set_remote(0);
	}
	else
	{
		feat_seq_start(SEQ_ACK, 0);	// 설정 키: 꺼짐-켜짐-꺼짐-켜짐 → 꺼짐 → 대기
	}
}
#endif

uint8_t ir_event_handle(uint32_t ircode, uint8_t is_ir, uint8_t press_sta)
{
	uint8_t light_last_status = LIGHT_STATUS_ON_TRG;
	uint8_t press_statu = 0;
	if (is_ir)
	{
		press_statu = get_ir_key_statu();
	} else {
		press_statu = press_sta;
	}
	uint8_t is_flicker = 0;
	uint8_t is_ir_send = 1;
	if (param_get_mode() == PARAM_SENSOR_MODE)
	{
		is_flicker = 1;
	}
	//log_printf("press_statu:%d\n", press_statu);
	if ((uint8_t)ircode == 0x45)	//커스텀 코드
	{
		uint32_t cmd = ircode >> 24;
		uint32_t key = (~cmd) & 0xFFU;
		uint8_t lng = (press_statu == IR_KEY_LONG);

		// V1.3: 그룹 노드가 보낸 패치 전용 명령 (순차 점등 / 밝기 ±5 %). 중계는 rf_2g4_reward_data 가 이미 함
		if (cmd == CMD_CUSTOM)
		{
			if (!is_ir) feat_custom_rx((ircode >> 16) & 0xFFU, (ircode >> 8) & 0xFFU, press_sta);
			return 0;
		}

		uint8_t shown = 0;
#if DISPLAY_WRR
		if (is_ir) feat_ir_seen();
		if (is_ir && lng) feat_long_seen();	// 1.75 s 전에 손을 떼도 길게 성공 표시가 나오게
		shown = is_ir && feat_press_ack_shown();	// 누르는 순간 확인 표시를 이미 시작함
		if (!shown) feat_seq_abort();
#endif

#if GROUP_EXT
		// 그룹 ID 확장 (자기 리모컨만): 그룹 키 뒤 GROUP_WINDOW_MS 안에 같은 위치 키 → +4 / +8 / +12
		if (is_ir && key <= 0x1FU)
		{
			uint32_t add = feat_grp_ext_add(key);
			uint8_t win = feat_grp_win_open();
			feat_grp_win_set(0);
			if (add && win && !lng && param_get_group() == feat_key_idx(key) + 1U)
			{
				param_set_group((uint8_t)(param_get_group() + add), 1);
				feat_seq_start(SEQ_BOOT, 0);		// WRR-1020: 그룹 확장 완료 = 부팅 표시
				return 0;
			}
			if (add == 4U && !lng) feat_grp_win_set(1);
		}
#endif

		// 0x03 / 0x07: 길게 = 순차 점등 켬(+순번 학습) / 끔, 짧게 = 밝기 ±5 % (그룹 전체)
		if ((key == 0x03U || key == 0x07U) && ((lng && CHASE_FEATURE) || BRIGHT_STEP_WRR))
		{
			if (!is_ir) return 0;
			if (lng && CHASE_FEATURE)
			{
				if (param_get_group() == 0xFFU)	// 그룹 없음 → 확인 표시만
				{
					if (!shown) feat_seq_start(SEQ_ACK, 0);
					feat_long_ack_mark();
					return 0;
				}
				feat_long_ack_mark();			// 셀프테스트 표시가 길게 성공 표시를 대신함
				if (key == 0x03U) { feat_learn_begin(); feat_bcast_custom(SUB_LEARN, 0); }
				else              { feat_chase_disable_local(); feat_bcast_custom(SUB_OFF, 0); }
				return 0;
			}
			feat_bright_step(key == 0x03U);
			feat_bcast_custom(key == 0x03U ? SUB_BR_UP : SUB_BR_DN, 0);
			return 0;
		}

		switch (cmd) {
			case LAMP_MODE:
				is_flicker = 1;
				param_set_mode(PARAM_LAMP_MODE, 0);
				param_set_on_duty(100, 1);
				light_last_status = LIGHT_STATUS_ON_FULL;
				is_ir_send = 0;
				break;
			case OFF:
				is_flicker = 1;
				param_set_mode(PARAM_OFF_MODE, 1);
				param_set_on_duty(0, 1);
				light_last_status = LIGHT_STATUS_OFF;
				is_ir_send = 0;
				break;
			case GROUP_CLEAR:
				param_set_group(0xff, 1);
				is_ir_send = 0;
				break;
			case SENSOR_MODE:
				is_flicker = 1;
				// 0x1F 짧게 = 기본 설정 (감도 중간, 대기 20 %, 유지 15 s), 길게 = 같은 기본 설정 + 감도 최대
				param_set_radar_sensitivity(lng ? SENS_1F_LONG : PARAM_DETECTION_RANGE_SENSOR, 0);
				param_set_dim_duty(STANDBY_PCT_KEY_1F, 0);
				param_set_delay(PARAM_ON_TIMER_1F, 0);
				dev_set_radar_th_iir();
				param_set_mode(PARAM_SENSOR_MODE, 1);
				break;
			case GROUP1:
				param_set_group(1, 1);
				is_ir_send = 0;
				break;
			case GROUP2:
				param_set_group(2, 1);
				is_ir_send = 0;
				break;
			case GROUP3:
				param_set_group(3, 1);
				is_ir_send = 0;
				break;
			case GROUP4:
				param_set_group(4, 1);
				is_ir_send = 0;
				break;
			case POWER_100:
				param_set_duty(PARAM_POWER_100, 1);
				if (param_get_mode() == PARAM_LAMP_MODE) param_set_on_duty(PARAM_POWER_100, 1);	// 강제 ON 중이면 지금 밝기도
				if (lng && FADE_FEATURE) feat_fade_set(1);	// 0x02 길게 = 페이드 켬 (짧게 동작도 같이 실행)
				break;
			case POWER_50:
				param_set_duty(PARAM_POWER_50, 1);
				if (param_get_mode() == PARAM_LAMP_MODE) param_set_on_duty(PARAM_POWER_50, 1);
				if (lng && FADE_FEATURE) feat_fade_set(0);	// 0x06 길게 = 페이드 끔
				break;
			case POWER_UP:		// BRIGHT_STEP_WRR = 0 일 때만 (원본 ±10 %)
				if (param_get_mode() == PARAM_LAMP_MODE || param_get_mode() == PARAM_OFF_MODE)
				{
					is_flicker = 1;
					param_set_mode(PARAM_LAMP_MODE, 0);
					light_last_status = LIGHT_STATUS_ON_FULL;
					param_set_on_duty((param_get_on_duty() + 10 <= 100) ? param_get_on_duty() + 10 : 100, 1);
				}else {
					is_flicker = 0;
				}
				is_ir_send = 0;
				break;
			case POWER_DOWN:
				if (param_get_mode() == PARAM_LAMP_MODE)
				{
					is_flicker = 1;
					light_last_status = LIGHT_STATUS_ON_FULL;
					param_set_on_duty((param_get_on_duty() - 10 >= 10) ? param_get_on_duty() - 10 : 10, 1);
				} else {
					is_flicker = 0;
				}
				is_ir_send = 0;
				break;
			case DETECTION_LEVEL1:
				param_set_radar_sensitivity(PARAM_DETECTION_RANGE_LEVEL1, 1);
				dev_set_radar_th_iir();
				break;
			case DETECTION_LEVEL2:
				param_set_radar_sensitivity(PARAM_DETECTION_RANGE_LEVEL2, 1);
				dev_set_radar_th_iir();
				break;
			case DETECTION_LEVEL3:
				param_set_radar_sensitivity(PARAM_DETECTION_RANGE_LEVEL3, 1);
				dev_set_radar_th_iir();
				break;
			case DETECTION_LEVEL4:
				if (press_statu == IR_KEY_SHORT)
				{
					param_set_radar_sensitivity(PARAM_DETECTION_RANGE_LEVEL4, 1);
				} else if (press_statu == IR_KEY_LONG)
				{
					param_set_radar_sensitivity(PARAM_DETECTION_RANGE_LEVEL5, 1);
				}
				dev_set_radar_th_iir();
				break;
			case DIMMING_LEVEL_0:
				param_set_dim_duty(PARAM_DIMMING_LEVEL_0, 1);
				break;
			case DIMMING_LEVEL_10:
				param_set_dim_duty(PARAM_DIMMING_LEVLE_10, 1);
				break;
			case DIMMING_LEVEL_20:
				param_set_dim_duty(PARAM_DIMMING_LEVEL_20, 1);
				break;
			case DIMMING_LEVEL_30:
				param_set_dim_duty(PARAM_DIMMING_LEVEL_30, 1);
				break;
			case ON_TIME_10S:
				if (press_statu == IR_KEY_SHORT)
				{
					param_set_delay(PARAM_ON_TIMER_10S, 1);
				} else if (press_statu == IR_KEY_LONG)
				{
					param_set_delay(PARAM_ON_TIMER_2S, 1);
				}
				break;
			case ON_TIME_20S:
				if (press_statu == IR_KEY_SHORT)
				{
					param_set_delay(PARAM_ON_TIMER_20S, 1);
				} else if (press_statu == IR_KEY_LONG)
				{
					param_set_delay(PARAM_ON_TIMER_3MIN, 1);
				}
				break;
			case ON_TIME_30S:
				if (press_statu == IR_KEY_SHORT)
				{
					param_set_delay(PARAM_ON_TIMER_30S, 1);
				} else if (press_statu == IR_KEY_LONG)
				{
					param_set_delay(PARAM_ON_TIMER_5MIN, 1);
				}
				break;
			case ON_TIME_60S:
				if (press_statu == IR_KEY_SHORT)
				{
					param_set_delay(PARAM_ON_TIMER_60S, 1);
				} else if (press_statu == IR_KEY_LONG)
				{
					param_set_delay(PARAM_ON_TIMER_10MIN, 1);
				}
				break;
			case LUX_LEVEL_1:
				param_set_light_threshold(PARAM_LUX_LEVEL_1, 1);
				break;
			case LUX_LEVEL_2:
				param_set_light_threshold(PARAM_LUX_LEVEL_2, 1);
				break;
			case NIGHT:
				param_set_light_threshold(PARAM_LUX_NIGHT, 1);
				break;
			case DAY:
				param_set_light_threshold(PARAM_LUX_DAY, 1);
				break;
			default:
				break;
		}
		if (is_ir_send && is_ir)
		{
			rf_2g4_send_ir(ircode, press_statu);
		}

#if DISPLAY_WRR
		(void)is_flicker; (void)light_last_status;
		key_display(key, lng, is_ir, shown);
#else
		if (is_flicker)
		{
			dev_light_ficker_start(100, 1, light_last_status);
			trg_on_tick_time = hal_clock_get_system_tick();	//트리거 시각 기록
		}
#endif

		return is_ir_send;	// 이 키를 이미 중계했는지 반환, 호출 쪽이 2.4G 재송신을 시작할지 판단
	}
	return 0;
}

void record_start_time(void)
{
	dev_set_light_on_full();
	hal_clock_time_run();
	start_tick_time = hal_clock_get_system_tick();
}

void light_into_dim(void)
{
	uint32_t tick_time = hal_clock_get_system_tick();
	dev_set_radar_data_update(0);
	dev_set_light_on_dim();
	trg_on_tick_time = tick_time;
	light_dim_lock = 1;
}
