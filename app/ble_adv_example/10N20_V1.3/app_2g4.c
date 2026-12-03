#include "app_2g4.h"

#define MAX_HISTORY_NUM    48    // 최근 데이터 ID 최대 48개 저장 (V1.2 와 같음)
#define DATA_TTL_MS        3000  // 데이터 유효 시간 3초 (초과하면 자동 삭제)
#define DEDUP_BIT(ev)      ((uint8_t)(1u << ((ev) & 0x07)))   // 프레임 종류 0~7 → bit0~7

static inline uint8_t queue_is_full(void);
static inline void queue_pop_oldest(void);
static inline void queue_push(history_item_t item);

// 중복 방지 큐
history_item_t data_history[MAX_HISTORY_NUM];
uint8_t q_head = 0;
uint8_t q_tail = 0;
uint8_t q_cnt  = 0;

// ID 해시 매핑: id 0~255, 비트마다 프레임 종류 하나, O(1) 중복 검사
uint8_t id_map[256] = {0};

// BLE 광고 데이터 버퍼 정의
uint8_t adv_tx_data_buf[MAX_RF_LENGTH] = {
    // BLE 광고 헤더 (ADV Header)
	0x00,0x00,0x42, 0x25,                              // 0x42: ADV 타입 식별자; 0x25: 예약 필드, TX/RX 주소 식별, 길이=6(장치 주소)+페이로드 길이
    
    // 송신 장치 주소 (Advertising Device Address)
    0x11, 0x22, 0x33, 0x44, 0x55, 0x66,      // 장치 MAC 주소, 리틀 엔디언 (최하위 바이트가 앞)
    
    // 광고 데이터 페이로드 (Advertising Data Payload)
    0x02, 0x01, 0x06,                        // 0x02: 길이; 0x01: 플래그 타입; 0x06: LE 일반 검색 가능 모드, BR/EDR 미지원

    // 사용자 정의 데이터
    0x1B, 0x03, 0x00, 0x01       // 0x1B: 길이; 0x03: 사용자 정의 데이터 타입; 뒤 바이트는 사용자 정의 데이터 내용
};

// bugger 광고 데이터 버퍼 정의
uint8_t adv_tx_bugger_buf[MAX_RF_LENGTH] = {
    // BLE 광고 헤더 (ADV Header)
	0x00,0x00,0x42, 0x25,                              // 0x42: ADV 타입 식별자; 0x25: 예약 필드, TX/RX 주소 식별, 길이=6(장치 주소)+페이로드 길이
    
    // 송신 장치 주소 (Advertising Device Address)
    0x11, 0x22, 0x33, 0x44, 0x55, 0x66,      // 장치 MAC 주소, 리틀 엔디언 (최하위 바이트가 앞)
    
    // 광고 데이터 페이로드 (Advertising Data Payload)
    0x02, 0x01, 0x06,                        // 0x02: 길이; 0x01: 플래그 타입; 0x06: LE 일반 검색 가능 모드, BR/EDR 미지원

    // 사용자 정의 데이터
    0x1B, 0x03, 0x00, 0x01       // 0x1B: 길이; 0x03: 사용자 정의 데이터 타입; 뒤 바이트는 사용자 정의 데이터 내용
};

// 리모컨 중계 전용 / 설정 동기화 전용 송신 버퍼. 감지 패킷 버퍼(adv_tx_data_buf)와 나눠야
// 리모컨 명령을 재송신하는 동안 감지가 와도 내용이 덮어써지지 않음
uint8_t adv_tx_buf_ir[MAX_RF_LENGTH] = {
	0x00,0x00,0x42, 0x25,                     // BLE 광고 헤더
	0x11, 0x22, 0x33, 0x44, 0x55, 0x66,       // 장치 MAC 주소
	0x02, 0x01, 0x06,                         // 광고 데이터 페이로드
	0x1B, 0x03, 0x00, 0x01                    // 사용자 정의 데이터 ([15..22] 는 송신 전에 채움)
};
uint8_t adv_tx_sync_buf[MAX_RF_LENGTH] = {
	0x00,0x00,0x42, 0x25,
	0x11, 0x22, 0x33, 0x44, 0x55, 0x66,
	0x02, 0x01, 0x06,
	0x1B, 0x03, 0x00, 0x01
};

rf_2g4_param_t rf_cfg = {
   
	.channel = RF_2G4_CHANNEL,           // RF 채널 설정
	.phy_mode = RF_RATE_1M,              // PHY 모드를 1M 로 설정
	.preamble_len = 1,                   // 프리앰블 길이 설정
	.access_code = { 0xD6, 0xBE, 0x89, 0x8E },  // 동기 워드 설정
//		.access_code = { 0x11, 0x22, 0x33, 0x44 }, //테스트할 때는 동기 워드를 바꿀 수 있음
	.access_len = 4,                     // 동기 워드 길이 설정

	.white_en =1,                       // 화이트닝 끔
	.white_init = 0x53,                    // 화이트닝 초기값

	.crc_en = 1,                         // CRC 검사 끔
	.crc_len = 3,                        // CRC 길이 3바이트
	.crc_init = 0x555555,                // CRC 초기값
	.crc_poly = 0x100065b,               // CRC 다항식

	// 아래 설정은 사용자가 바꿀 필요가 거의 없음
	.rx_timeout = 20*1000,               // 수신 타임아웃을 20ms 로 설정
	.fifo_len   = MAX_RF_LENGTH,         // FIFO 길이를 최대 RF 길이로 설정
	
	// 사설 2.4g 프로토콜은 보통 고정 길이를 쓰므로 여기는 막음
	//.auto_len_size = 8,                  // 자동 길이 필드 크기
	//.auto_len_pre_size = 8,              // 자동 길이 프리픽스 크기
	//.auto_max_allow_rx_bits = MAX_RF_LENGTH * 8  // 수신 허용 최대 비트 수

};

uint8_t adv_tx_data_len =39;                // 광고 송신 데이터 길이
uint8_t adv_rx_data_buf[MAX_RF_LENGTH];     // 광고 수신 데이터 버퍼

/**
 * @brief 2.4G RF 수신 처리 함수
 * @param rx_data 수신 데이터 포인터
 * @param rx_len 수신 데이터 길이
 * @return 없음
 * @note __RAM_CODE_SECTION 은 함수를 RAM 코드 영역에서 실행해 실행 효율을 높인다
 */
__RAM_CODE_SECTION void rf_2g4_rx_handler(uint8_t *rx_data ,uint8_t rx_len)
{
#if 0
	log_printf("rf rx data recv: ");
	for(int i=0;i<39;i++)
	{
		log_printf("%x ",rx_data[i]);
	}
	log_printf("\n RSSI:%d \n",rf_get_rssi());
#endif
//	if (param_get_radar_sensitivity() == PARAM_DETECTION_RANGE_LEVEL1)
//	{
//		log_printf("rf rx data recv: ");
//		for(int i=0;i<39;i++)
//		{
//			log_printf("%x ",rx_data[i]);
//		}
//	}

	memcpy(adv_rx_data_buf,rx_data,39);
	event_send_ble(rx_data[15], rx_data[17], rx_data[16],
		((uint32_t)rx_data[18] << 24) | ((uint32_t)rx_data[19] << 16) |
		((uint32_t)rx_data[20] << 8)  |  (uint32_t)rx_data[21],
		rx_data[22]);
}

/**
 * @brief 2.4G 사설 프로토콜 수신 테스트 함수
 * @param 없음
 * @return 없음
 * @note RF 파라미터를 설정·초기화한 뒤 수신 루프에 들어간다
 */
void rf_private_2g4_rx_test(void)
{
	uint64_t t_loop = 0;	
	rf_2g4_param_t tmp_rf_cfg = {
        
		.channel = RF_2G4_CHANNEL,           // RF 채널 설정
        .phy_mode = RF_RATE_1M,              // PHY 모드를 1M 로 설정
        .preamble_len = 1,                   // 프리앰블 길이 설정
        .access_code = { 0xD6, 0xBE, 0x89, 0x8E },  // 동기 워드 설정
//		.access_code = { 0x33, 0x33, 0x33, 0x33 }, //테스트할 때는 동기 워드를 바꿀 수 있음
        .access_len = 4,                     // 동기 워드 길이 설정

        .white_en = 1,                       // 화이트닝 끔
        .white_init = 37,                    // 화이트닝 초기값

        .crc_en = 1,                         // CRC 검사 사용
        .crc_len = 3,                        // CRC 길이 3바이트
        .crc_init = 0x555555,                // CRC 초기값
        .crc_poly = 0x100065b,               // CRC 다항식

        // 아래 설정은 사용자가 바꿀 필요가 거의 없음
		.rx_timeout = 20*1000,               // 수신 타임아웃을 20ms 로 설정
        .fifo_len   = MAX_RF_LENGTH,         // FIFO 길이를 최대 RF 길이로 설정
		
		// 사설 2.4g 프로토콜은 보통 고정 길이를 쓰므로 여기는 막음
		//.auto_len_size = 8,                  // 자동 길이 필드 크기
		//.auto_len_pre_size = 8,              // 자동 길이 프리픽스 크기
        //.auto_max_allow_rx_bits = MAX_RF_LENGTH * 8  // 수신 허용 최대 비트 수

    };
	uint16_t rf_channel = tmp_rf_cfg.channel;  // RF 채널 저장
	rf_private_2g4_init(&tmp_rf_cfg);          // 사설 2.4G 프로토콜 초기화

	rf_2g4_set_tx_power(0);                    // 송신 출력을 0db 로 설정
	
	rf_private_2g4_rx_data(rf_2g4_rx_data_buf,39,rf_channel);  // 수신 데이터 설정

	while(1)
	{
		WDT_FEED();                            // 워치독 갱신
		hal_clock_time_run();                  // 클럭 구동
		if (hal_clock_time_exceed(t_loop, 500 * 1000))  // 500ms 마다 실행
		{
			t_loop = hal_clock_get_system_tick();  // 타임스탬프 갱신
			log_printf("rx loop\n");            // 수신 루프 정보 출력
		}
		rf_private2g4_rx_start(rf_channel);    // 데이터 수신 시작


	}
	
}

void app_rf_2g4_init(void)
{
	uint8_t* MAC_ADDR = (uint8_t*)(MAC_ADDR_BASE);
    if(MAC_ADDR != NULL)
    {
        // memcpy 한 줄로 대입 6줄을 대신해 간결하게
        memcpy(&adv_tx_data_buf[4], MAC_ADDR, 6);
		memcpy(&adv_tx_bugger_buf[4], MAC_ADDR, 6);
		memcpy(&adv_tx_buf_ir[4], MAC_ADDR, 6);
		memcpy(&adv_tx_sync_buf[4], MAC_ADDR, 6);
    }
	rf_private_2g4_init(&rf_cfg);          // 사설 2.4G 프로토콜 초기화
	rf_2g4_set_tx_power(10);                   // 송신 출력을 10db 로 설정
	rf_private_2g4_rx_data(rf_2g4_rx_data_buf,39,rf_cfg.channel);  // 수신 데이터 설정
}

/**
 * @brief 2.4G 중계 큐의 새 데이터 생성 및 송신
 * @param 없음
 * @return 없음
 * @note 주로 자기 장치의 레이더가 트리거된 뒤 메시지를 중계할 때 사용
 */
void rf_2g4_creatAndSend_data(void)
{
	//static uint32_t create_time = 0;		// 직전에 메시지를 보낸 시각
	
	//if (hal_clock_time_exceed(create_time, CREATE_ID_SEPARATED_MS * 1000))		// 스스로 데이터를 보내는 간격이 CREATE_ID_SEPARATED_MS 보다 클 때
	//{
		//create_time = hal_clock_get_system_tick();
		uint8_t id = create_unique_id();
		add_data_id(EVENT_RADAR, id);
		
		adv_tx_data_buf[15] = param_get_group();
		adv_tx_data_buf[16] = id;
		adv_tx_data_buf[17] = EVENT_RADAR;
		feat_wave_fill(&adv_tx_data_buf[18]);		// V1.3: 순차 점등 순번 ([18..22])
		
//		hal_clock_time_run();
//		uint32_t c_tick1 = hal_clock_get_system_tick();
		rf_private_2g4_tx_data(adv_tx_data_buf,39, rf_cfg.channel);  // 데이터 송신
//		hal_clock_time_run();
//		uint32_t c_tick2 = hal_clock_get_system_tick();
//		log_printf("c_tick2 - c_tick1:%d\n", c_tick2 - c_tick1);
		//log_printf("create_id:%d\n", id);
	//}
}

/**
 * @brief 2.4G 데이터 중계 (감지 / 설정 동기화 프레임)
 * @return 0 = 중계 안 함, 그 외 = 프레임 종류 (재송신 필요)
 * @note 다른 그룹의 프레임도 중계함. 적용할지는 호출 쪽이 그룹 번호로 판정
 */
uint8_t rf_2g4_reward_data(uint8_t group, uint8_t ev, uint8_t id, uint32_t payload)
{
	if (group == 0xff || is_data_id_exist(ev, id))
	{
		return 0;
	}
	add_data_id(ev, id);

	adv_tx_data_buf[15] = group;
	adv_tx_data_buf[16] = id;
	adv_tx_data_buf[17] = ev;
	adv_tx_data_buf[18] = (payload >> 24) & 0xFF;
	adv_tx_data_buf[19] = (payload >> 16) & 0xFF;
	adv_tx_data_buf[20] = (payload >> 8) & 0xFF;
	adv_tx_data_buf[21] = (payload) & 0xFF;
	adv_tx_data_buf[22] = 0;

	rf_2g4_send_data();
	return ev;
}

/**
 * @brief 2.4G 리모컨 프레임 중계 (전용 버퍼)
 * @return 1 = 새 프레임이라 중계함 (재송신 필요), 0 = 이미 받은 프레임
 */
uint8_t rf_2g4_reward_data_ir(uint8_t group, uint8_t id, uint32_t ircode, uint8_t press_status)
{
	if (group == 0xff || is_data_id_exist(EVENT_IR, id))
	{
		return 0;
	}
	add_data_id(EVENT_IR, id);

	adv_tx_buf_ir[15] = group;
	adv_tx_buf_ir[16] = id;
	adv_tx_buf_ir[17] = EVENT_IR;
	adv_tx_buf_ir[18] = (ircode >> 24) & 0xFF;
	adv_tx_buf_ir[19] = (ircode >> 16) & 0xFF;
	adv_tx_buf_ir[20] = (ircode >> 8) & 0xFF;
	adv_tx_buf_ir[21] = (ircode) & 0xFF;
	adv_tx_buf_ir[22] = press_status;

	rf_2g4_send_data_ir();
	return 1;
}

void rf_2g4_send_data_ir(void)
{
	rf_private_2g4_tx_data(adv_tx_buf_ir,39, rf_cfg.channel);
}

/* 설정 동기화: 새 ID 로 프레임을 만들어 보냄 / 같은 프레임을 다시 보냄 */
void rf_2g4_sync(void)
{
	rf_private_2g4_tx_data(adv_tx_sync_buf,39, rf_cfg.channel);
}

void rf_2g4_sync_init(uint32_t data)
{
	uint8_t id = create_unique_id();
	add_data_id(EVENT_BLE_SYNC, id);
	adv_tx_sync_buf[15] = param_get_group();
	adv_tx_sync_buf[16] = id;
	adv_tx_sync_buf[17] = EVENT_BLE_SYNC;
	adv_tx_sync_buf[18] = (data >> 24) & 0xFF;
	adv_tx_sync_buf[19] = (data >> 16) & 0xFF;
	adv_tx_sync_buf[20] = (data >> 8) & 0xFF;
	adv_tx_sync_buf[21] = (data) & 0xFF;
	adv_tx_sync_buf[22] = 0;
	rf_2g4_sync();
}

/**
 * @brief 2.4G 메시지 송신
 * @param 없음
 * @return 없음
 * @note 메시지 송신, 주로 수신한 데이터를 중계할 때 사용
 */
void rf_2g4_send_data(void)
{
	rf_private_2g4_tx_data(adv_tx_data_buf,39, rf_cfg.channel);  // 데이터 송신
}

/**
 * @brief 2.4G 더미 패킷 송신
 * @param 없음
 * @return 없음
 * @note 더미 패킷을 보내 블루투스를 깨워서, 블루투스 수신이 멈추는 문제를 해결
 */
void rf_2g4_send_bugger(void)
{
	adv_tx_bugger_buf[15] = 0xff;
	rf_private_2g4_tx_data(adv_tx_bugger_buf,39, rf_cfg.channel);  // 데이터 송신
}

/**
 * @brief 2g4 로 적외선 정보 송신
 * @param 없음
 * @return 없음
 * @note 메시지 송신, 주로 수신한 데이터를 중계할 때 사용
 */
void rf_2g4_send_ir(uint32_t ir_code, uint8_t press_status)
{
	uint8_t id = create_unique_id();
	add_data_id(EVENT_IR, id);
	adv_tx_buf_ir[15] = param_get_group();
	adv_tx_buf_ir[16] = id;
	adv_tx_buf_ir[17] = EVENT_IR;
	adv_tx_buf_ir[18] = (ir_code >> 24) & 0xFF;
	adv_tx_buf_ir[19] = (ir_code >> 16) & 0xFF;
	adv_tx_buf_ir[20] = (ir_code >> 8) & 0xFF;
	adv_tx_buf_ir[21] = (ir_code) & 0xFF;
	adv_tx_buf_ir[22] = press_status;
	rf_private_2g4_tx_data(adv_tx_buf_ir,39, rf_cfg.channel);  // 데이터 송신
}

/**
 * @brief 2.4G 메시지 수신
 * @param 없음
 * @return 없음
 * @note 데이터 수신
 */
void rf_2g4_recv_data(void)
{
	rf_private2g4_rx_start(rf_cfg.channel);
}

/**
 * @brief 2.4G 메인 함수 호출 인터페이스
 * @param 없음
 * @return 없음
 * @note 데이터를 반복 수신하고 시간이 지난 데이터를 정리
 */
void rf_2g4_process(void)
{
	rf_2g4_recv_data();
	clean_expired_data_id();
}

/**
 * @brief (프레임 종류, ID) 가 이미 있는지 판정
 * @return 1 있음 (중계 안 함), 0 없음
 * @note 감지 프레임과 리모컨 프레임의 ID 가 같아도 서로 버리지 않음
 */
uint8_t is_data_id_exist(uint8_t ev, uint8_t id)
{
    return (id_map[id] & DEDUP_BIT(ev)) ? 1 : 0;
}

/**
 * @brief 데이터 추가
 * @note 가득 차면 가장 오래된 항목을 버리면서 그 중복 표시도 지움
 */
void add_data_id(uint8_t ev, uint8_t id)
{
    if(queue_is_full())
    {
        queue_pop_oldest();
    }
    history_item_t new_item = {
        .data_id = id,
        .ev = ev,
        .timestamp = hal_clock_get_system_tick(),
        .valid = 1
    };
    queue_push(new_item);
    id_map[id] |= DEDUP_BIT(ev);
}

/**
 * @brief 시간 초과 데이터 삭제
 * @note 넣은 순서대로라 시간이 지난 항목은 항상 큐 앞에 있음
 */
void clean_expired_data_id(void)
{
    uint32_t now = hal_clock_get_system_tick();

    while (q_cnt > 0 && (now - data_history[q_head].timestamp) > DATA_TTL_MS * 1000)
    {
        queue_pop_oldest();
    }
}

/**
 * @brief 사용하지 않는 id 하나 얻기
 * @param 없음
 * @return 없음
 * @note 배열을 돌며 사용하지 않는 id 를 얻음
 */
uint8_t create_unique_id(void)
{
    // 1~255 를 돌며 큐에 없는 ID 를 찾음
    for (uint8_t id = 1; id < 255; id++) {
        if (id_map[id] == 0) { 
            return id;  // 찾으면 → 바로 사용
        }
    }

    // 가득 참 → 0 반환 (가득 찼다는 뜻, 버리거나 가장 오래된 것을 덮어쓸 수 있음)
    return 0;
}

static inline uint8_t queue_is_full(void)
{
    return q_cnt >= MAX_HISTORY_NUM;
}

static inline void queue_pop_oldest(void)
{
    // 가장 오래된 것 하나를 꺼냄 (큐 앞) + 중복 표시 해제
    if (q_cnt == 0) return;
    id_map[data_history[q_head].data_id] &= (uint8_t)~DEDUP_BIT(data_history[q_head].ev);
    data_history[q_head].valid = 0;
    q_head = (q_head + 1) % MAX_HISTORY_NUM;
    q_cnt--;
}

static inline void queue_push(history_item_t item)
{
    // 가득 차면 가장 오래된 것부터 버림
    if(queue_is_full())
    {
        queue_pop_oldest();
    }
    data_history[q_tail] = item;
    data_history[q_tail].valid = 1;
    q_tail = (q_tail + 1) % MAX_HISTORY_NUM;
    q_cnt++;
}
