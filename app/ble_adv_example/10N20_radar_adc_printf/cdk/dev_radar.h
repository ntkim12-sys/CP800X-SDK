#ifndef __DEV_RADAR__
#define __DEV_RADAR__

#include "include.h"
#include "driver_timer.h"
#include "driver_gpadc.h"
#include "event.h"
#include "dev_iic.h"
#include "param.h"
#include "hal_clock.h"

//AT10L4LDB 的 I2C 器件地址为 0x28（写地址： 0x50，读地址： 0x51）。
#define	DEV_ADDR				0x50  // IIC Device Address.  00 - 6f

#define VCO_START     	71   	//339 - 256 = 83    // 对应10.220 （ 5.75GHz  ）
#define VCO_END       	151  	//381 - 256 = 125   // 对应10.980 （ 5.848GHz ）
#define SKIP_ADC_CNT 		20   	//丢弃前15个ADC

#define FILTER_OUT_SEL 	1 		// 0: cic; 1: iir; other: adc

#define FUNC_RANDOM_VCO       //随机VCO调整

#define RADAR_COUNT		128
#define RADAR_CYCLE		RADAR_COUNT * 1000		//256ms一个周期，进行一次雷达判定
#define TIMER1_PERIOD	2000
#define RADAR_CHANNAL	GPADC_CHANNEL_GPIO6

//------------------------------------------------------------------------------
//  常量参数定义                   ---------------------------------------------
//------------------------------------------------------------------------------
#define  MAX_DELTA0_IIR 	1000      // 噪声min
#define  MAX_DELTA1_IIR 	4000    // 噪声max	//10000   //7500反映有问题 2023.7.3 改回1w
//----------------------------------------------------------------
#define  TH_LOW_IIR		    10000     // 门限最小
#define  TH_HIGH_IIR	    16000000  // 门限最大

#define	 TH_DEF_IIR		  	80000

//-----------------------------------------------------------------------
// 数字滤波算法部分应用                                             -----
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

#define NUMSTAGES090 	          3   //90hz 低通滤波器 -- 三节五阶低通滤波器
#define NUMSTAGES050 	          3   //50Hz 带阻滤波器 -- 两节三阶50hz带阻滤波器
#define NUMSTAGES018 	          2   //64Hz 带阻滤波器 -- 两节三阶64hz带阻滤波器

//---------------------------------------------------------------//18Hz 带阻滤波器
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