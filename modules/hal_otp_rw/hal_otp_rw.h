/********************************************************************************************************
 * @file     hal_otp_rw.h
 *
 * @brief    This is the header file for BLE SDK
 *
 * @author	 BLE GROUP
 * @date                   10,2022
 *
 * @par     Copyright (c) 2022, CHIP PUMP Microelectronics.
                 All rights reserved.
 *******************************************************************************************************/
 
 
#ifndef _HAL_OTP_RW_H
#define _HAL_OTP_RW_H

#include "include.h"



/*********************************************************************
 * 주의하세요!!!
 * otp 사용 범위: 0x1f800000~0x1f803E80, 총 16000바이트
 * OTP 읽기/쓰기 최소 단위는 1word(4bytes), OTP 주소는 쓸 때마다 4bytes 씩 옮겨야 함
 * 사용자가 쓸 수 있는 OTP 주소: 0x1f800000 + 프로젝트 코드 영역(text+data) 뒤의 공간
 * 예: 현재 프로젝트 코드 영역이 15K(0x3C00)이면 사용자 OTP 시작 주소는 최소 0x1f803C00(0x1fff8100+0x3C00)
 *********************************************************************/
#define OTP_USER_START_ADDR			(0x1f803C00)       //사용자가 쓰는 OTP 영역의 시작 주소 (반드시 4의 정수배)
#define OTP_USER_MAX_NUM			(0x1f803E80-OTP_USER_START_ADDR)/4	//바인딩(쓰기) 가능 횟수

typedef struct
{
	uint32_t last_node_addr; 	//이전 노드 주소
	uint32_t curr_node_addr;	//현재 노드 주소
}str_otp_addr_node;

typedef struct
{
	uint32_t last_node_data; 	//이전 노드 주소
	uint32_t curr_node_data;	//현재 노드 주소
}str_otp_data_node;


void 	hal_otp_rw_init(void);
uint32_t 	hal_otp_read_banding_data(void);
uint8_t 	hal_otp_write_banding_data(uint32_t val);


#endif /* HAL_CLOCK_H */