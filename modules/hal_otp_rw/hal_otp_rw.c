/********************************************************************************************************
 * @file     hal_otp_rw.c
 *
 * @brief    This is the header file for BLE SDK
 *
 * @author	 BLE GROUP
 * @date                   10,2022
 *
 * @par     Copyright (c) 2022, CHIP PUMP Microelectronics.
                 All rights reserved.
 *******************************************************************************************************/
#include "hal_otp_rw.h"
#include "driver_otp.h"

str_otp_addr_node hal_otp_addr;
str_otp_data_node hal_otp_data;


/*********************************************************************
 * 함수 이름: hal_otp_rw_init
 * 역할: OTP 읽기/쓰기 초기화, main 함수 초기화에서 호출
 * 파라미터:
 * 반환:
 *********************************************************************/
void hal_otp_rw_init(void)
{
	uint32_t otp_val_tmp=0;
	hal_otp_data.curr_node_data = 0xFFFFFFFF;
	
	for(uint8_t i=0;i<OTP_USER_MAX_NUM;i++)
	{
		otp_val_tmp = otp_read_word(OTP_USER_START_ADDR + i*4);
		log_printf("addr:%x, otp val:%x \r\n",OTP_USER_START_ADDR + i*4,otp_val_tmp);
		
		hal_otp_data.last_node_data = hal_otp_data.curr_node_data;
		hal_otp_data.curr_node_data = otp_val_tmp;
		
		if(otp_val_tmp == 0xffffffff)
		{
			if(i > 0)
			{
				hal_otp_addr.last_node_addr = OTP_USER_START_ADDR + (i-1)*4;
				hal_otp_addr.curr_node_addr = OTP_USER_START_ADDR + i*4;
			}
			else //처음 사용할 때는 첫 주소의 데이터가 0xFFFFFFFF 라서 특별 처리 필요
			{
				hal_otp_addr.last_node_addr = OTP_USER_START_ADDR;
				hal_otp_addr.curr_node_addr = OTP_USER_START_ADDR;
			}
			
			break;
		}
	}
}


/*********************************************************************
 * 함수 이름: hal_otp_read_banding_data
 * 역할: OTP 에서 현재 저장된 바인딩 정보 읽기
 * 파라미터:
 * 반환:
 *********************************************************************/
uint32_t hal_otp_read_banding_data(void)
{
	uint32_t otp_val_tmp=0;
	otp_val_tmp = otp_read_word(hal_otp_addr.last_node_addr);
	hal_otp_data.last_node_data = otp_val_tmp;
	
	return otp_val_tmp;
}


/*********************************************************************
 * 함수 이름: hal_otp_write_banding_data
 * 역할: OTP 에 새 바인딩 정보 쓰기
 * 파라미터: 저장할 32비트 데이터
 * 반환:
 *********************************************************************/
uint8_t hal_otp_write_banding_data(uint32_t val)
{
	uint32_t otp_val_tmp=val;

	//저장할 값이 직전에 저장한 값과 같으면 다시 저장하지 않아 지우기/쓰기 횟수를 아낌
	if(hal_otp_data.last_node_data != otp_val_tmp && hal_otp_addr.curr_node_addr <= (0x1fffc000-4))
	{
		otp_prg_word(hal_otp_addr.curr_node_addr, otp_val_tmp);
	}
	return 0;
}