/*************************************************************************************************
 * @file       ir_receiver.h
 * @author     사용자
 * @brief      적외선 수신기 NEC 형식 디코딩 기능 헤더 파일
 * @version    1.0.0
 * @date       2025-07-30
 * 
 * @copyright Copyright (c) 2025
 * 
 ************************************************************************************************/
#ifndef __IR_RECEIVER_H__
#define __IR_RECEIVER_H__
#include "include.h"
#include "event.h"
#include "hal_clock.h"
#include "feature.h"
/*************************************************************************************************
 * @NEC 프로토콜 타이밍 파라미터:
 * NEC 프로토콜은 38kHz 반송파를 사용하며 표준 타이밍은 다음과 같음:
 * - 리더 코드: 9ms High + 4.5ms Low
 * - 데이터 0: 0.56ms High + 0.56ms Low
 * - 데이터 1: 0.56ms High + 1.69ms Low
 * - 종료 비트: 0.56ms High
 * - 리피트 코드: 9ms High + 2.25ms Low + 0.56ms High
 ************************************************************************************************/
#define NEC_LEAD_MIN           8000    // 리더 코드 최소 시간 (us)
#define NEC_LEAD_MAX           16625   // 리더 코드 최대 시간 (us)
#define NEC_LOGIC1_MIN         1800    // 논리 1 최소 시간 (us)
#define NEC_LOGIC1_MAX         2550    // 논리 1 최대 시간 (us)
#define NEC_LOGIC0_MIN         900     // 논리 0 최소 시간 (us)
#define NEC_LOGIC0_MAX         1500    // 논리 0 최대 시간 (us)
#define NEC_REPEAT_MIN         8000    // 리피트 코드 최소 시간 (us)
#define NEC_REPEAT_MAX         12000   // 리피트 코드 최대 시간 (us)

/*************************************************************************************************
 * @매크로 정의 설명:
 * IR_RECEIVER_PIN - 적외선 수신 핀 정의
 * IR_USER_CODE   - 적외선 리모컨 커스텀 코드 (주소 코드)
 * IR_DATA_CODE_* - 적외선 리모컨 각 기능 키의 데이터 코드
 ************************************************************************************************/
#define IR_RECEIVER_PIN        (1<<GPIO_PIN1)  // 적외선 수신기가 연결된 GPIO 핀

// NEC 프로토콜의 커스텀 코드 (실제 리모컨에 맞게 변경 가능)
#define IR_USER_CODE           0x007E  // 예시 커스텀 코드

/* 누름 판정 (10N20 패치 cave_loop 와 같음). 시각은 IR 타이머(1 us) 하나만 씀 */
#define IR_TIMER_US()          ((uint32_t)REG_RD(0x42000104))
#define IR_RELEASE_US          120000U  // 이 시간 동안 수신 엣지가 없으면 손 뗌 (리피트 108 ms 마다, 엣지 사이 최대 약 97 ms)
#define IR_LONG_US             800000U  // 누르는 중 이 시간을 넘으면 길게

typedef struct
{
	uint32_t ir_cmd_tick;		// 첫 프레임을 받은 시각 (IR_TIMER_US)
	uint32_t ir_code;
	uint8_t press_statu;
	uint8_t is_send;
} pressStatus;

typedef enum
{
    IR_KEY_NULL = 0,    // 키 없음
    IR_KEY_SHORT,       // 짧게 누름
    IR_KEY_LONG         // 길게 누름
} IR_KEY_TYPE;

extern volatile uint8_t ir_state; 
extern pressStatus myPressStatus;

void ir_command_handler(uint8_t cmd,uint8_t repeat_flag);

// 콜백 함수 타입 정의
typedef void (*ir_callback_t)(uint32_t cmd,uint8_t repeat_flag);

void ir_receiver_driver_init(void);

/*************************************************************************************************
 * @함수: ir_receiver_init
 * @기능: 적외선 수신기 초기화
 * @파라미터: callback - 유효 데이터를 수신한 뒤의 콜백 함수
 * @반환: 없음
 ************************************************************************************************/
void ir_receiver_init(ir_callback_t callback, void (*lead_callback)(void));

void ir_app_run(void);

void ir_init(void(*callback)(void));

void ir_Intr_Handler(void);

uint8_t get_ir_key_statu(void);

void ir_key_scan(void);

uint8_t ir_key_held(void);		// 우리 리모컨 키를 누르고 있는가

#endif /* __IR_RECEIVER_H__ */ 