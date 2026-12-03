/*************************************************************************************************
 * @file       ir_receiver.c
 * @author     chip-pump
 * @brief      적외선 리모컨 디코딩
 * @version    1.0.0
 * @date       2025-07-30
 * 
 * @copyright Copyright (c) 2025
 * 
 ************************************************************************************************/
#include "include.h"
#include "ir_receiver.h"
#include "log_dbg.h"
#include "driver_gpio.h"

pressStatus myPressStatus;

/*************************************************************************************************
 * @전역 변수:
 * ir_data        - 해석한 적외선 데이터 저장
 * ir_bits        - 수신한 데이터 비트 수
 * ir_state       - 현재 디코딩 상태
 * ir_last_time   - 직전 레벨 변화 시각
 * ir_last_cmd    - 마지막으로 디코딩에 성공한 명령, 리피트 코드에 사용
 * ir_valid_cmd   - 유효한 직전 명령이 있는지 표시
 ************************************************************************************************/
volatile uint32_t ir_data = 0;       // 수신한 적외선 데이터 저장
volatile uint8_t ir_bits = 0;        // 수신한 비트 수
volatile uint8_t ir_state = 0;       // 상태 머신: 0=대기, 1=수신 중
volatile uint32_t ir_last_time = 0;  // 직전 엣지 인터럽트 시각
volatile uint8_t ir_last_cmd = 0;    // 마지막으로 디코딩에 성공한 명령
volatile uint8_t ir_valid_cmd = 0;   // 유효한 직전 명령이 있는지 표시
static volatile uint8_t ir_foreign = 0;     // 마지막으로 해석한 프레임이 타사 리모컨
static volatile uint32_t ir_rejected = 0;   // 버린 코드 (메인 루프에서 UART 로 한 번 출력)

// 콜백 함수 포인터, 온전한 유효 데이터를 수신했을 때 처리에 사용
//typedef void (*ir_callback_t)(uint8_t cmd,uint8_t repeat_flag);
volatile ir_callback_t ir_data_callback = NULL;
void (*ir_lead_callback)(void) = NULL;

volatile uint8_t ir_rx_end_flag = 0x00;
volatile uint8_t ir_rx_cmd = 0x00;
volatile uint8_t ir_repeat_flag = 0x00;

static volatile uint8_t ir_app_pending_cmd = 0x00;
static volatile uint8_t ir_app_pending_repeat_flag = 0x00;
static volatile uint32_t ir_app_event_seq = 0x00000000u;
static volatile uint32_t ir_app_consumed_seq = 0x00000000u;

static void ir_refresh_app_event_flag(void)
{
	uint32_t event_seq;

	do {
		event_seq = ir_app_event_seq;
		if(event_seq & 0x01u) {
			continue;
		}

		ir_rx_end_flag = (event_seq != ir_app_consumed_seq) ? 0x01 : 0x00;
	} while(event_seq != ir_app_event_seq);
}

static void ir_publish_app_event(uint8_t cmd, uint8_t repeat_flag)
{
	uint32_t event_seq = ir_app_event_seq;

	ir_app_event_seq = event_seq + 1u;
	ir_app_pending_cmd = cmd;
	ir_app_pending_repeat_flag = repeat_flag;
	ir_app_event_seq = event_seq + 2u;
	ir_refresh_app_event_flag();
}

static uint8_t ir_take_pending_app_event(uint8_t *cmd, uint8_t *repeat_flag)
{
	uint32_t event_seq;
	uint8_t pending_cmd;
	uint8_t pending_repeat_flag;

	while(1) {
		event_seq = ir_app_event_seq;
		if(event_seq & 0x01u) {
			continue;
		}

		if(event_seq == ir_app_consumed_seq) {
			ir_refresh_app_event_flag();
			return 0x00;
		}

		pending_cmd = ir_app_pending_cmd;
		pending_repeat_flag = ir_app_pending_repeat_flag;
		if(event_seq != ir_app_event_seq) {
			continue;
		}

		*cmd = pending_cmd;
		*repeat_flag = pending_repeat_flag;
		ir_app_consumed_seq = event_seq;
		ir_refresh_app_event_flag();
		return 0x01;
	}
}

/**
 * 함수 설명:
 *       적외선 리모컨 명령 처리 콜백 함수
 * 파라미터 설명:
 *       @param addr: 수신한 적외선 주소 코드 (커스텀 코드)
 *       @param cmd: 수신한 적외선 명령 코드 (데이터 코드)
 */
void ir_command_handler(uint8_t cmd,uint8_t repeat_flag)
{
	ir_rx_cmd = cmd;
	ir_repeat_flag = repeat_flag;

	if(!repeat_flag)
	{
		ir_publish_app_event(cmd, repeat_flag);
	}
	else
	{
		ir_refresh_app_event_flag();
	}
}


void ir_receiver_driver_init(void)
{
	// GPIO 입력 모드 설정 (풀다운, 적외선 수신기 출력에 맞춤)
    gpio_set_input(IR_RECEIVER_PIN, GPIO_MODE_IN_PULL_UP);
    
    // 하강 엣지 인터럽트로 설정 (적외선 수신기는 보통 신호를 받으면 Low 출력)
    gpio_interrupt_config(IR_RECEIVER_PIN, GPIO_IT_FALLING);
}

/*************************************************************************************************
 * @함수: ir_receiver_init
 * @기능: 적외선 수신기 초기화
 * @파라미터: callback - 유효 데이터를 수신한 뒤의 콜백 함수
 * @반환: 없음
 ************************************************************************************************/
void ir_receiver_init(ir_callback_t callback, void (*lead_callback)(void))
{
    log_printf("IR Receiver Init\n");
	
	ir_receiver_driver_init();
    
    // 콜백 함수 저장
    ir_data_callback = callback;
	ir_lead_callback = lead_callback;
    
    // 상태 리셋
    ir_state = 0;
    ir_bits = 0;
    ir_data = 0;
    ir_last_time = 0;
    ir_last_cmd = 0;
    ir_valid_cmd = 0; // 유효 명령 표시 리셋
	ir_rx_end_flag = 0;
	ir_rx_cmd = 0;
	ir_repeat_flag = 0;
	ir_app_pending_cmd = 0;
	ir_app_pending_repeat_flag = 0;
	ir_app_event_seq = 0;
	ir_app_consumed_seq = 0;
}

/*************************************************************************************************
 * @함수: ir_get_elapsed_time
 * @기능: 직전 기록 시각부터 지난 마이크로초 얻기
 * @파라미터: 없음
 * @반환: 지난 마이크로초
 ************************************************************************************************/
static uint32_t ir_get_elapsed_time(void)
{
    uint32_t current_time =  REG_RD(0x42000104);
    uint32_t elapsed;
    
    if(current_time >= ir_last_time) {
        elapsed = current_time - ir_last_time;
    } else {
        // 카운터 오버플로 처리
        elapsed = (0xFFFFFFFF - ir_last_time) + current_time + 1;
    }
    
    ir_last_time = current_time;
    return elapsed;
}

/*************************************************************************************************
 * @함수: ir_decode_nec
 * @기능: NEC 형식 적외선 신호 디코딩
 * @파라미터: pulse_time - 펄스 지속 시간(us)
 * @반환: 없음
 ************************************************************************************************/
static void ir_decode_nec(uint64_t pulse_time)
{
    // 상태 0: 리더 코드 대기
    if(ir_state == 0) {
        // 리피트 코드인지 확인
        if(pulse_time >= NEC_REPEAT_MIN && pulse_time <= NEC_REPEAT_MAX) {
            // 리피트 코드 감지, 직전 명령을 그대로 사용
            if(ir_valid_cmd && ir_data_callback) {
                ir_data_callback(ir_last_cmd,0x01);
                //log_printf("적외선 리피트 코드, 키값=0x%02X\n", ir_last_cmd);
            }
            return;
        }
        else if(pulse_time >= NEC_LEAD_MIN && pulse_time <= NEC_LEAD_MAX) {
            // 리더 코드 감지, 데이터 수신 시작
            ir_state = 1;
            ir_bits = 0;
            ir_data = 0;
        }
		ir_lead_callback();
        return;
    }
	
    // 상태 1: 데이터 비트 수신
    if(ir_state == 1) {
        if(pulse_time >= NEC_LOGIC1_MIN && pulse_time <= NEC_LOGIC1_MAX) {
            // 논리 "1"
            ir_data = (ir_data << 1) | 1;
            ir_bits++;
        } else if(pulse_time >= NEC_LOGIC0_MIN && pulse_time <= NEC_LOGIC0_MAX) {
            // 논리 "0"
            ir_data = (ir_data << 1);
            ir_bits++;
        } else {
            // 잘못된 펄스, 상태 리셋
            ir_state = 0;
            return;
        }
		
        // 32비트를 모두 수신했는지 확인
        if(ir_bits >= 32) {
            
            uint32_t flipped_data = 0;
            for(int i = 0; i < 32; i++) {
                if(ir_data & (1 << i))
                    flipped_data |= (1 << (31 - i));
            }
            ir_data = flipped_data;
            
			// 커스텀 코드와 데이터 코드 해석
            //uint16_t addr = (ir_data<<8 & 0xFF00)|(ir_data>>8 & 0xFF);	// 사용 안 함
            uint8_t cmd = (ir_data >> 16) & 0xFF;
            uint8_t cmd_inv = (ir_data >> 24) & 0xFF;
            
			//log_printf("cmd=0x%02X,cmd_inv=0x%02X,addr=0x%02X\n", cmd, cmd_inv, addr);
            // 데이터 유효성 확인 (명령과 반전 코드는 서로 보수여야 함)
            if((cmd ^ cmd_inv) == 0xFF) {
                // 우리 리모컨 확인: 주소 2바이트 + 키 0x00~0x1F
                if((ir_data & 0xFFFFU) == IR_ADDR_CODE && cmd <= 0x1FU) {
                    ir_foreign = 0;
                    // 마지막 유효 명령 저장 (리피트 코드에 사용)
                    ir_last_cmd = cmd;
                    ir_valid_cmd = 1; // 유효 명령 있음 표시

                    // 콜백 함수가 있으면 호출
                    if(ir_data_callback) {
                        ir_data_callback(ir_data,0x00);
                    }
                } else {
                    // 타사 리모컨: 버림. 뒤따르는 리피트도 우리 키에 이어지지 않게 하고, 누름 판정도 끝냄
                    ir_foreign = 1;
                    ir_valid_cmd = 0;
                    ir_rejected = ir_data;
                }
            }

            // 상태를 리셋하고 다음 코드 수신 준비
            ir_state = 0;
        }
    }
}

/*************************************************************************************************
 * @함수 역할: GPIO 인터럽트 서비스 함수
 * @기능 설명: 적외선 수신기의 인터럽트 신호 처리
 * @입력 파라미터: 없음
 ************************************************************************************************/
void ir_Intr_Handler(void)
{
	// 직전 인터럽트부터의 시간 측정
	uint32_t elapsed = ir_get_elapsed_time();
	
	//log_printf("elapsed:%d\n", elapsed);
	// NEC 형식 신호 디코딩
	ir_decode_nec(elapsed);
}


void ir_app_run(void)
{
	uint8_t rx_cmd;
	uint8_t repeat_flag;

	if(ir_take_pending_app_event(&rx_cmd, &repeat_flag))
	{
		//log_printf("적외선 키값=0x%02X,리피트: %x\n", rx_cmd,repeat_flag);
	}
}

/*************************************************************************************************
 * @함수: ir_callback
 * @기능: 이벤트 큐에 이벤트 보고
 * @파라미터: 없음
 * @반환: 없음
 ************************************************************************************************/
static void ir_callback(uint32_t cmd,uint8_t repeat_flag)
{
	if (repeat_flag) return;		// 누르는 중인지는 수신 엣지 시각으로 판정 (ir_key_held)
	if ((myPressStatus.is_send == 0) && myPressStatus.ir_code != 0)
	{
		// 직전 키를 아직 못 보냄 = 0.8 s 전에 뗌
		myPressStatus.press_statu = IR_KEY_SHORT;
		event_send(EVENT_IR, myPressStatus.ir_code);
		myPressStatus.is_send = 1;
	}
	myPressStatus.ir_cmd_tick = IR_TIMER_US();
	myPressStatus.ir_code = cmd;
	myPressStatus.is_send = 0;
	feat_ir_press_isr(cmd);		// V1.3: 누르는 순간 확인 표시 (처리는 메인 루프 feat_task)
}

/* 수신 엣지마다 ir_get_elapsed_time 이 ir_last_time 을 갱신한다. 프레임 해석에 실패해도(플래시 지우기 중
 * 인터럽트가 밀린 경우 등) 신호가 들어오는 동안은 누르는 중으로 본다 */
uint8_t ir_key_held(void)
{
	uint32_t edge = ir_last_time;		// 타이머보다 먼저 읽어야 함 (그 사이에 인터럽트가 와도 음수가 되지 않게)
	return !ir_foreign && (uint32_t)(IR_TIMER_US() - edge) < IR_RELEASE_US;
}

void ir_init(void(*callback)(void))
{
	ir_receiver_init(ir_callback, callback);
}

/*************************************************************************************************
 * @함수: ir_key_scan
 * @기능: 키 하나를 뗐는지 폴링으로 판정, 떼었으면 이벤트 송신
 * @파라미터: 없음
 * @반환: 없음
 ************************************************************************************************/
void ir_key_scan(void)
{
	uint32_t rej = ir_rejected;
	if (rej)
	{
		ir_rejected = 0;
		log_printf("IR ignore:%08x\n", rej);
	}
	if (myPressStatus.is_send || myPressStatus.ir_code == 0) return;

	uint8_t held = ir_key_held();
	uint32_t dur = (held ? IR_TIMER_US() : ir_last_time) - myPressStatus.ir_cmd_tick;
	if (held && dur <= IR_LONG_US) return;		// 아직 누르는 중
	// 누르는 중 0.8 s 를 넘으면 바로 길게, 그 전에 떼면 짧게
	myPressStatus.press_statu = (dur > IR_LONG_US) ? IR_KEY_LONG : IR_KEY_SHORT;
	event_send(EVENT_IR, myPressStatus.ir_code);
	myPressStatus.is_send = 1;
}

uint8_t get_ir_key_statu(void)
{
	return myPressStatus.press_statu;
}
