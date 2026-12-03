#ifndef __DEV_RADAR__
#define __DEV_RADAR__

#include "include.h"
#include "driver_timer.h"
#include "driver_gpadc.h"
#include "event.h"
#include "dev_iic.h"
#include "param.h"
#include "hal_clock.h"
#include "user_config.h"
#include "feature.h"

//AT10L4LDB 의 I2C 장치 주소는 0x28 (쓰기 주소: 0x50, 읽기 주소: 0x51).
#define	DEV_ADDR				0x50  // IIC Device Address.  00 - 6f

#define VCO_START     	71   	//339 - 256 = 83    // 339 - 256 = 83    // 10.220 에 대응 ( 5.75GHz  )
#define VCO_END       	151  	//381 - 256 = 125   // 381 - 256 = 125   // 10.980 에 대응 ( 5.848GHz )
#define SKIP_ADC_CNT 		20   	//처음 ADC 15개 버림

#define FILTER_OUT_SEL 	1 		// 0: cic; 1: iir; other: adc

#define FUNC_RANDOM_VCO       //랜덤 VCO 조정

#define RADAR_COUNT		128
#define RADAR_CYCLE		RADAR_COUNT * 1000		//256ms 가 한 주기, 레이더 판정 1회 수행
#define TIMER1_PERIOD	2000
#define RADAR_CHANNAL	GPADC_CHANNEL_GPIO6

//------------------------------------------------------------------------------
//    상수 파라미터 정의                   ---------------------------------------------
//------------------------------------------------------------------------------
#define  MAX_DELTA0_IIR 	1000      // 노이즈 min
#define  MAX_DELTA1_IIR 	4000    // 노이즈 max	//10000   //7500 은 문제 보고 있음 2023.7.3 다시 1w 로
//----------------------------------------------------------------
#define  TH_LOW_IIR		    10000     // 임계 최소
#define  TH_HIGH_IIR	    16000000  // 임계 최대

#define	 TH_DEF_IIR		  	80000

//-----------------------------------------------------------------------
//  디지털 필터 알고리즘 적용부                                      -----
//-----------------------------------------------------------------------
#define MAX_SATURATION_NUM     (32767)
//---------------------------------------------------------------
typedef struct
{
    char  numStages;    /**< number of 2nd order stages in the filter.  Overall order is 2*numStages. */
    long  *pState;      /**< Points to the array of state coefficients.  The array is of length 4*numStages. */
    long  *pCoeffs;    	/**< Points to the array of coefficients.  The array is of length 5*numStages. */
    char  postShift;    /**< Additional shift, in bits, applied to each output sample. */
}df1_inst_t;
//---------------------------------------------------------------

#define NUMSTAGES090 	          3   //90hz 저역통과 필터 -- 3섹션 5차 저역통과 필터
#define NUMSTAGES050 	          3   //50Hz 대역저지 필터 -- 2섹션 3차 50hz 대역저지 필터
#define NUMSTAGES018 	          2   //64Hz 대역저지 필터 -- 2섹션 3차 64hz 대역저지 필터

//---------------------------------------------------------------//---------------------------------------------------------------//18Hz 대역저지 필터
extern long  coeffs018[NUMSTAGES018 * 5]; 
extern long  state018[NUMSTAGES018 * 4];

//---------------------------------------------------------------//50HZ
extern long  coeffs050[NUMSTAGES050 * 5]; 
extern long  state050[NUMSTAGES050 * 4];

//---------------------------------------------------------------//90HZ
extern long  coeffs090[NUMSTAGES090 * 5]; 
extern long  state090[NUMSTAGES090 * 4];

//---------------------------------------------------------------
void df1_iir_init(df1_inst_t * S, uint8_t numStages, long  * pCoeffs, long * pState, int8_t postShift);
void df1_iir_filter(df1_inst_t * S, long * pSrc, long * pDst);

void dev_radar_init(void);
void dev_radar_process(void);
void AT10L4LDB_InItial(void);
void dev_set_radar_data_update(uint32_t level);
void set_radar_flag_true(void);
uint16_t dev_get_radar_adc_count(void);
void dev_radar_timer_stop(void);
void dev_radar_timer_start(void);
uint8_t dev_get_radar_timer_status(void);
void dev_set_radar_th_iir(void);

#endif