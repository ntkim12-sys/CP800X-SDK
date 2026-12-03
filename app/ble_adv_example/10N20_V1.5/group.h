/*************************************************************************************************
 * @file       group.h
 * @brief      2.4G 그룹 통신 : 송수신, 중계, 재전송, 설정 동기화
 *
 *  프레임 (39 B, V1.2 원본 / patched 와 같음)
 *    [0..3] 00 00 42 25   [4..9] MAC   [10..12] 02 01 06   [13..14] 1B 03
 *    [15] 그룹   [16] ID   [17] 종류   [18..21] 데이터 (상위 바이트부터)   [22] 누름/부가 값
 ************************************************************************************************/
#ifndef __GROUP_H__
#define __GROUP_H__

#include "app.h"

#define PKT_IR          1       /* 리모컨 명령 중계 */
#define PKT_MOTION      2       /* 감지 */
#define PKT_SYNC        5       /* 설정 동기화 */

#define CMD_CUSTOM      0x5CU   /* PKT_IR 데이터 최상위 바이트 : 패치 전용 명령 */
#define SUB_LEARN       1U
#define SUB_OFF         2U
#define SUB_CLAIM       3U
#define SUB_BR_UP       4U
#define SUB_BR_DN       5U

void    group_init(void);
void    group_task(void);               /* 메인 루프에서 매번 호출 (수신을 다시 켠다) */

void    group_send_motion(uint32_t payload);
void    group_send_command(uint32_t code, uint8_t press);
void    group_send_custom(uint8_t sub, uint8_t arg, uint8_t resend);
uint8_t group_my_id(void);
const uint8_t *group_lamp_addr(void);      /* 6 B, 램프마다 다른 주소 */

void    group_sync_start(void);         /* 내 리모컨으로 설정을 바꾼 뒤 : 10 s 마다 6 번 */
void    group_sync_stop(void);

#if (DIAG_LOG)
uint32_t group_diag_ms_since_tx(void);  /* 마지막 2.4G 송신 뒤 지난 시간 (ms) */
#endif

#endif
