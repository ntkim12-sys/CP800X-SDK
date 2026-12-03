#include "dev_radar.h"

#define RADAR_ADC_LIST_LEN_MAX 16

uint32_t radar_adc_list[RADAR_ADC_LIST_LEN_MAX] = {0};
static uint8_t radar_fifo_wr_idx = 0;  // 쓰기 포인터
static uint8_t radar_fifo_rd_idx = 0;  // 읽기 포인터

static uint8_t radar_adc_fifo_is_full(void);
static uint8_t radar_adc_fifo_is_empty(void);
static uint8_t radar_adc_fifo_get_cnt(void);
uint8_t radar_adc_fifo_enqueue(uint32_t adc_val);
uint8_t radar_adc_fifo_dequeue(uint32_t *p_val);
void radar_adc_fifo_reset(void);

static uint8_t radar_timer_status = 0;
static uint32_t radar_timer_stop_tick = 0;

static uint8_t radar_ready_flag = 1;
uint16_t radar_adc_buf[8] = {0};
uint32_t radar_adc_out = 0;
uint32_t radar_adc_out_sum20 = 0;
uint32_t radar_adc_out_sum21 = 0;
uint32_t radar_adc_out_sum22 = 0;

uint32_t radar_adc_average = 0;
uint32_t radar_adc_out_sum = 0;
uint32_t radar_adc_out_sum0 = 0;
uint32_t radar_adc_out_sum1 = 0;

uint16_t if_adc12b = 0;
//-----------------------------------------------
uint32_t sum1_counter = 0, sum1_num = 24, sum0_num = 8;
uint32_t max_delta;
uint32_t sum10 = 0, all_sum1 = 0;

uint16_t time = 0;
//-------------------------------------------------------
df1_inst_t    df1_inst090;           	//090Hz
df1_inst_t    df1_inst050;           	//050Hz
df1_inst_t    df1_inst018;           	//018Hz
long input,output;
//-------------------------------------------------------

uint32_t   th_iir;			    					//트리거 임계
uint32_t   th_iir_old;			    				//트리거 임계

////----------------------------------------------------------------------------
////  IIR 디지털 필터 알고리즘 처리 프로그램:
////----------------------------------------------------------------------------

//#define NUMSTAGES090 	          3   //90hz 저역통과 필터 -- 3섹션 5차 저역통과 필터
//#define NUMSTAGES050 	          2   //50Hz 대역저지 필터 -- 2섹션 3차 50hz 대역저지 필터
//#define NUMSTAGES018 	          2   //18Hz 대역저지 필터 -- 2섹션 3차 18hz 대역저지 필터

//---------------------------------------------------------------//---------------------------------------------------------------//18Hz 대역저지 필터
long  coeffs018[NUMSTAGES018 * 5] = 
//{ 16232, -32263, 16232, 32203, -16057, 16232, -32263, 16232, 32320, -16107 }; // 18Hz 대역저지 필터 계수
//{ 15402,	-28275,	15402,	29886,	-16244,	15402,	-28346,	15402,	30088,	-16249 }; // 64Hz 대역저지 필터 계수
{ 16103,	-29966,	16103,	29735,	-15803,	16103,	-29966,	16103,	30189,	-15851 }; //60Hz 대역저지 필터 계수 2023.6.26
//{14808,-26058,14808,28631,-16255,14808,-26462,14808,29249,-16264,19384,-34384,19384,28306,-15531};//3차 대역저지 필터 파라미터
long  state018[NUMSTAGES018 * 4] = {0};

//---------------------------------------------------------------//50HZ
long  coeffs050[NUMSTAGES050 * 5] = 
//{ 16047, -30533, 16047, 30280, -15675, 16047, -30533, 16047, 30773, -15759 }; // 50Hz 대역저지 필터 계수
#if (MAINS_HZ == 60)
/* 60 Hz 계통: 2차 고조파 120 Hz 노치 (patch/biquad60.py 결과, V1.2 패치 BQ1 과 같은 값) */
{14505, -20770, 14505, 23149, -16227, 14514, -21543, 14514, 24388, -16236, 20037, -29228, 20037, 23169, -15376};
#else
{14510, -23208, 14510, 25936, -16227, 14510, -23751, 14510, 26825, -16236, 20052, -32456, 20052, 25702, -15376};
#endif

long  state050[NUMSTAGES050 * 4] = {0};

//---------------------------------------------------------------//90HZ
long  coeffs090[NUMSTAGES090 * 5] = 
#if (MAINS_HZ == 60)
{ 16192, -23700, 16192, 24158, -15790, 8810, -10525, 8810, 21309, -12017, 3717, 3717, 0, 8331, 0 }; // 60Hz 계통용 (V1.2 패치 BQ2)
#else
{ 16179, -26245, 16179, 26531, -15790, 8902, -12713, 8902, 23312, -12017, 3717, 3717, 0, 8331, 0 }; // 90Hz 대역저지 필터 계수
#endif

long  state090[NUMSTAGES090 * 4] = {0};


	
//********************************************************************************************
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
//-----------------------------------------------------------------------------------------
//                                                                                   -----
//   df1_iir_init                                                                    ----
//                                                                                   ----
//---------------------------------------------------------------------------------------
void df1_iir_init(df1_inst_t * S, uint8_t numStages, long  * pCoeffs, long * pState, int8_t postShift)
{
    /* Assign filter stages */
    S->numStages = numStages;

    /* Assign postShift to be applied to the output */
    S->postShift = postShift;

    /* Assign coefficient pointer */
    S->pCoeffs = pCoeffs;

    /* Clear state buffer and size is always 4 * numStages */
    memset(pState, 0, (4U * (uint32_t) numStages) * sizeof(long));

    /* Assign state pointer */
    S->pState = pState;
}

//----------------------------------------------------------------------------------------
//----------------------------------------------------------------------------------------
/**
  @brief         Processing function for the Biquad cascade filter.
  @param[in]     S          points to an instance of the Biquad cascade structure
  @param[in]     pSrc       points to the block of input data
  @param[out]    pDst       points to the location where the output result is written
  @param[in]     blockSize  number of samples to process
  @return        none

  @par           Scaling and Overflow Behavior
                 The function is implemented using a 64-bit internal accumulator.
                 Both coefficients and state variables are represented in 1.15 format and multiplications yield a 2.30 result.
                 The 2.30 intermediate results are accumulated in a 64-bit accumulator in 34.30 format.
                 There is no risk of internal overflow with this approach and the full precision of intermediate multiplications is preserved.
                 The accumulator is then shifted by <code>postShift</code> bits to truncate the result to 1.15 format by discarding the low 16 bits.
                 Finally, the result is saturated to 1.15 format.
*/
//----------------------------------------------------------------------------------------
//----------------------------------------------------------------------------------------
void df1_iir_filter(df1_inst_t * S, long * pSrc, long * pDst)
{
    long *pIn = pSrc;                             /* Source pointer */
    long *pOut = pDst;                            /* Destination pointer */
    long b0, b1, b2, a1, a2;                      /* Filter coefficients */
    long Xn1, Xn2, Yn1, Yn2;                      /* Filter state variables */
    long Xn;                                      /* temporary input */
    int64_t acc;                                  /* Accumulator */
    int32_t shift = (15 - (int32_t)S->postShift); /* Post shift */
    long *pState = S->pState;                     /* State pointer */
    const long *pCoeffs = S->pCoeffs;             /* Coefficient pointer */
    uint32_t stage = (uint32_t)S->numStages;      /* Stage loop counter */
	
    do {
					  /* Reading the coefficients */
					  b0 = *pCoeffs++;
					  b1 = *pCoeffs++;
					  b2 = *pCoeffs++;
				  	a1 = *pCoeffs++;
					  a2 = *pCoeffs++;

					  /* Reading the state values */
					  Xn1 = pState[0];
					  Xn2 = pState[1];
					  Yn1 = pState[2];
					  Yn2 = pState[3];

					 /* The variables acc holds the output value that is computed:
					  *    acc =  b0 * x[n] + b1 * x[n-1] + b2 * x[n-2] + a1 * y[n-1] + a2 * y[n-2]
					  */
          
			      /* Read the input */
            Xn = *pIn++;

            /* acc =  b0 * x[n] + b1 * x[n-1] + b2 * x[n-2] + a1 * y[n-1] + a2 * y[n-2] */
            /* acc =  b0 * x[n] */
            acc = (int32_t) b0 *Xn;

            /* acc +=  b1 * x[n-1] */
            acc += (int32_t) b1 *Xn1;
            /* acc +=  b[2] * x[n-2] */
            acc += (int32_t) b2 *Xn2;
            /* acc +=  a1 * y[n-1] */
            acc += (int32_t) a1 *Yn1;
            /* acc +=  a2 * y[n-2] */
            acc += (int32_t) a2 *Yn2;

            /* The result is converted to 1.31  */
            acc = acc >> shift;
            acc = acc > MAX_SATURATION_NUM ? MAX_SATURATION_NUM : acc;

            /* Every time after the output is computed state should be updated. */
            /* The states should be updated as:  */
            /* Xn2 = Xn1 */
            /* Xn1 = Xn  */
            /* Yn2 = Yn1 */
            /* Yn1 = acc */
            Xn2 = Xn1;
            Xn1 = Xn;
            Yn2 = Yn1;
            Yn1 = (long)acc;

            /* Store the output in the destination buffer. */
            *pOut++ = (long)acc;

            /*  The first stage goes from the input buffer to the output buffer. */
            /*  Subsequent stages occur in-place in the output buffer */
            pIn = pDst;

            /* Reset to destination pointer */
            pOut = pDst;

            /*  Store the updated state variables back into the pState array */
            *pState++ = Xn1;
            *pState++ = Xn2;
            *pState++ = Yn1;
            *pState++ = Yn2;

       } while (--stage);
}

/********************************************************************************************************
*********************************************************************************************************/

uint8_t is_gpadc_ilde(void);
void set_gpadc_idle(void);
void dev_radar_init(void)
{
	//AT10L4LDB_InItial();
	gpadc_channel_Init(RADAR_CHANNAL);
	if_adc12b = gpadc_get_sample(RADAR_CHANNAL);
	//log_printf("if_adc12b:%d\r\n", if_adc12b);
	DELAY_MS(10);
	AT10L4LDB_InItial();
	radar_adc_fifo_reset();
	
	//df1_iir_init(&df1_inst018, NUMSTAGES018, &coeffs018[0], &state018[0],1); //18HZ 대역저지--64HZ
	df1_iir_init(&df1_inst050, NUMSTAGES050, &coeffs050[0], &state050[0],1); //50HZ 대역저지
	df1_iir_init(&df1_inst090, NUMSTAGES090, &coeffs090[0], &state090[0],1); //90HZ 대역저지
	radar_adc_out_sum0 = 32000000;
	th_iir = app_param.radar_sensitivity;
	sum1_num = 4;
	
	radar_adc_out_sum = 0;
	for(uint8_t numx = 0; numx < 128;)
	{
		uint8_t gpadc_busy_flag = is_gpadc_ilde();
		if (gpadc_busy_flag)
		{
			if_adc12b = gpadc_get_sample(RADAR_CHANNAL);
			radar_adc_out_sum += if_adc12b;
			set_gpadc_idle();
			numx++;
		}
	}	  
	radar_adc_average = radar_adc_out_sum >> 7;	 									    //2^7=128
	
	timer_init(TIMER1,TIMER1_PERIOD); 				// 타이머1 초기화, 타이머 주기를 TIMER1_PERIOD 로 설정
	
	log_printf("dev_radar_init\n");
}

void dev_set_radar_sensitivity(uint32_t radar_sensitivity)
{
	th_iir = radar_sensitivity;
}

void dev_set_radar_data_update(uint32_t level)
{
	switch (level) {
		case 0:
			sum1_num = 32;
			break;
		case 1:
			sum1_num = 8;
			break;
		default:
			break;
	}
	log_printf("sum1_num:%d\n", sum1_num);
}

uint16_t adc_count = 0;
void set_radar_flag_true(void)
{
//	adc_count++;
//	uint8_t gpadc_busy_flag = is_gpadc_ilde();
//	radar_adc_fifo_enqueue(gpadc_get_sample(RADAR_CHANNAL) << 3);
//	radar_ready_flag = 1;
	uint16_t adc_t = 0;
	uint8_t t_adc_count = 0;
	while (!((adc_t >= 30) && (adc_t <= 2000)))
	{
		if (t_adc_count > 0)
		{
			return;
		}
		t_adc_count++;
		
		uint8_t gpadc_busy_flag = is_gpadc_ilde();
		if (gpadc_busy_flag)
		{
			gpadc_channel_Init(RADAR_CHANNAL);
			adc_t = gpadc_get_sample(RADAR_CHANNAL);
			set_gpadc_idle();
			if ((adc_t > 900) || (adc_t < 700))
				log_printf("radar_adc:%d\n", adc_t);
		}
	}
	adc_count++;
	radar_adc_fifo_enqueue(adc_t << 3);
	radar_ready_flag = 1;
}

uint16_t dev_get_radar_adc_count(void)
{
	uint16_t temp = adc_count;
	adc_count = 0;
	return temp;
}

void dev_radar_process(void)
{
	if (!dev_get_radar_timer_status())
	{
		dev_radar_timer_start();
	}
	
	if (!radar_adc_fifo_is_empty())	// 8번 수집할 때마다
	{
		radar_adc_fifo_dequeue(&radar_adc_out);
		//uint32_t temp = radar_adc_out;
		radar_ready_flag = 0;
		input = radar_adc_out;
		//df1_iir_filter(&df1_inst018, &input,&output); //18Hz 부근 신호 제거 (대역저지)
			
        //input=output;
		df1_iir_filter(&df1_inst050, &input, &output);//50Hz 부근 신호 제거
			
		input=output;               
		df1_iir_filter(&df1_inst090, &input,&output);	//90Hz 이상 신호 제거

		radar_adc_out = output;														    //필터 후 출력 데이터
		
		radar_adc_out_sum += radar_adc_out;
		
		time++;
		
		if (radar_adc_out > radar_adc_average)
		{
			radar_adc_out -= radar_adc_average;
		} else {
			radar_adc_out = radar_adc_average - radar_adc_out;
		}
		radar_adc_out_sum1 += radar_adc_out;
		feat_filt_partial(radar_adc_out_sum1, radar_adc_out_sum0, th_iir);	// V1.3: VERIFY 빠른 확인 (진행 중 창의 누적 에너지)
		
		if (time >= RADAR_COUNT)
		{
			uint32_t win_energy = radar_adc_out_sum1;	// V1.3: 이번 128샘플 창 하나의 에너지
			radar_adc_average += radar_adc_out_sum >> 7;
			radar_adc_average >>= 1;
			
			radar_adc_out_sum = radar_adc_out_sum1;
			radar_adc_out_sum1 += radar_adc_out_sum20;
			radar_adc_out_sum1 += radar_adc_out_sum21;
			radar_adc_out_sum1 += radar_adc_out_sum22;
			
			//log_printf("radar_adc_out_sum1:%d\n", radar_adc_out_sum1);
			
			if (radar_adc_out_sum0 == 32000000)
			{
				radar_adc_out_sum0 = radar_adc_out_sum1 + 3000;
				if (radar_adc_out_sum0 > 150000)
				{
					radar_adc_out_sum0 = 10000;
				}
			}
			
			radar_adc_out_sum20 = radar_adc_out_sum21;
			radar_adc_out_sum21 = radar_adc_out_sum22;
			radar_adc_out_sum22 = radar_adc_out_sum;
			
			time = 0;
			
			if (sum1_counter == 0)
			{
				sum10 = radar_adc_out_sum1;
				max_delta = 1;
			}
			
			//log_printf("radar_adc_out_sum1:%d sum10:%d max_delta:%d\n", radar_adc_out_sum1, sum10, max_delta);
			if ((sum10 < (radar_adc_out_sum1 + max_delta)) && (radar_adc_out_sum1 < (sum10 + max_delta)))		//새 IF 출력 radar_adc_out_sum1 을 이전 노이즈 sum10 과 비교해 노이즈 범위 안인지 판단하고, 범위 안이면 환경 노이즈 갱신 로직 수행
			{
				sum1_counter++;
				all_sum1 += radar_adc_out_sum1;
				sum10 = all_sum1 / sum1_counter;
				max_delta = sum10 >> 3;
				
				if (max_delta < MAX_DELTA0_IIR)
				{
					max_delta = MAX_DELTA0_IIR;
				}
				
				if (max_delta > MAX_DELTA1_IIR)
				{
					max_delta = MAX_DELTA1_IIR;
				}
				
				//log_printf("sum10:%d sum1_counter:%d\n", sum10, sum1_counter);
				if (radar_adc_out_sum0 > sum10)
				{
					//log_printf("radar_adc_out_sum0:%d sum10:%d\n", radar_adc_out_sum0, sum10);
					radar_adc_out_sum = radar_adc_out_sum0 - sum10;
					
					if ((radar_adc_out_sum > 80000))
					{
						sum0_num = 5;
					} else {
						sum0_num = 6;
					}
					
					if ((sum1_counter >= sum0_num))
					{
						if (sum1_num > 16)
						{
							if (sum0_num <= 5)
							{
								radar_adc_out_sum0 = sum10;
							} else if (radar_adc_out_sum0 > (sum10 + 4000)) {
								radar_adc_out_sum0 += sum10;
								radar_adc_out_sum0 /= 2;
							}
						}
						sum1_counter = 0;
						all_sum1 = 0;
					}
				}
				else if (sum1_counter >= sum1_num)
				{
					//log_printf("sum1_counter:%d sum1_num:%d\n", sum1_counter, sum1_num);
					radar_adc_out_sum = sum10 - radar_adc_out_sum0;
					if (radar_adc_out_sum < 1500000)
					{
						radar_adc_out_sum0 += sum10;
						radar_adc_out_sum0 /= 2;
					}
					sum1_counter = 0;
					all_sum1 = 0;
				}
			}
			else 
			{
				sum1_counter = 0;
				all_sum1 = 0;
			}
			
			//log_printf("radar_adc_out_sum1:%d sum0:%d th_iir:%d\n", radar_adc_out_sum1, radar_adc_out_sum0, th_iir);
			//log_printf("radar_adc_out:%d  radar_adc_average:%d radar_adc_out_sum1:%d sum0:%d th_iir:%d\n", radar_adc_out, radar_adc_average, radar_adc_out_sum1, radar_adc_out_sum0, th_iir);
			//log_printf("sum0:%d\n", radar_adc_out_sum0);
			// V1.3: 감지 판정은 feature.c (FILT/AT10/AND/OR/VERIFY). 원본: sum1 > sum0 + th_iir 이면 event_send(EVENT_RADAR, 0)
			feat_filt_window(win_energy, radar_adc_out_sum1, radar_adc_out_sum0, th_iir);
			radar_adc_out_sum = 0;
			radar_adc_out_sum1 = 0;
		}
	}
}


void AT10L4LDB_RANDOM_VCO_SET (void);


/*----------------------------------------------------------------------------------*/
/************************************************************************************
  * @brief  AT10L4LDB 초기화 설정                                                     *
  * @param  없음                                                                      *
  * @retval 없음                                                                      *
  *                 I2C_ADDR : 0x50 (쓰기)    0x51 (읽기)                                   *
*************************************************************************************/
void AT10L4LDB_InItial(void)
{
	  #if 1
	
	  dev_sim_i2c_write_reg(0x00,0x00);   //리셋
	  dev_sim_i2c_write_reg(0x00,0x01);   //
	  //---------------------------------------------------------------------
																							//부팅 자체검사 시간 (단위 ms), 기본값 0x0bb8 = 3000(ms)
//	  soft_iic_write_reg(0x3c,0xb8);   //자체검사 지연 하위 8비트 selfcheck[7:0]
//	  soft_iic_write_reg(0x3d,0x0b);   //자체검사 지연 상위 8비트 selfcheck[15:8]
																							//초기화 3s
	  //--------------------------------------------------------
																							//윈도 파라미터
//	  soft_iic_write_reg(0x0d,0x06);   //윈도 파라미터 - 기본 0x0A -- 윈도 길이 정의 0-255
//	  soft_iic_write_reg(0x30,0x04);   //윈도 파라미터 - 기본 0x04 -- 연속 관찰하는 윈도 총수 0-255
//	  soft_iic_write_reg(0x31,0x03);   //윈도 파라미터 - 기본 0x03 -- 트리거에 필요한 임계 초과 윈도 수 0-255
																							//기본 길이는 10, 실제 길이는 6, 4개 검사, 3개 유효
	  //--------------------------------------------------------
																							//임계 설정 범위  0-1023
	  //ARM_i2c_write_byte(DEV_ADDR,0x6e,0xD8);   //윈도 파라미터 - 기본 0x98 --bit6=1, 레지스터로 임계 설정; bit6=0, 외부 PIN 저항으로 임계 설정  //0XC8 을 0XD8 로 변경
//	  soft_iic_write_reg(0x0f,0x06);   //윈도 파라미터 - 기본 0x06 -- 임계 하위 8비트 thr[7:0] -> 0-255
//	  soft_iic_write_reg(0x10,0x00);   //윈도 파라미터 - 기본 0x00 -- 임계 상위 2비트 thr[9:8] -> 0-3
																							//
	  //--------------------------------------------------------
																							//감지 출력 High 지연 조정 (단위 ms) -- 0x000400 -> 1024ms
//	  soft_iic_write_reg(0x45,0x01);   //bit0=1, 지연을 레지스터로 제어
//	  soft_iic_write_reg(0x46,0x00);   //지연 delay[7:0]
//	  soft_iic_write_reg(0x47,0x04);   //지연 delay[15:8]
//	  soft_iic_write_reg(0x48,0x00);   //지연 delay[23:16]
//	  soft_iic_write_reg(0x49,0x00);   //지연 delay[31:24]
	  //--------------------------------------------------------
																							//소등 후 차단 시간 조정 (단위 ms) -- 0x05e8 -> 1512ms
//	  soft_iic_write_reg(0x52,0xe8);   //차단 지연 delay[7:0]
//	  soft_iic_write_reg(0x53,0x05);   //차단 지연 delay[15:8]
	  //--------------------------------------------------------
																							//광센서 감지 끄기/켜기   이 프로그램은 끔
	  //ARM_i2c_write_byte(DEV_ADDR,0x6c,0x13)	;   //bit4=1, 광센서 감지 끔; bit4=0, 광센서 감지 켬
	
																							//광센서 임계 변경
//	  soft_iic_write_reg(0x33,0x50);   //광센서 임계 LOW 하위 8비트  LOW[7:0]
//	  soft_iic_write_reg(0x34,0x80);   //광센서 임계 high 하위 8비트 HIGH[7:0]
//	  soft_iic_write_reg(0x35,0x0a);   //bit1-0, 광센서 임계 LOW 상위 2비트  LOW[9:8]
																							//bit3-2, 광센서 임계 HIGH 상위 2비트 HIGH[9:8]

																							//광센서 감지 반전
//	  soft_iic_write_reg(0x35,0x0a);   //bit4=1, 광센서 반전; bit4=0, 광센서 정방향
	  //--------------------------------------------------------
																							//RF 송신 출력 조정  기본값
	  dev_sim_i2c_write_reg(0x37,0x3f);   //bit5~0, 값이 클수록 송신 출력이 큼
	  //--------------------------------------------------------
																							//RF 와 아날로그 모듈을 끄고 저전력 진입
	  dev_sim_i2c_write_reg(0x55,0x14);   //bit7~0 = 0x0a, ADC 끔
	  dev_sim_i2c_write_reg(0x61,0x65);   //bit7~0 = 0x46, tia 출력 끔
	  dev_sim_i2c_write_reg(0x68,0x55);   //bit7~0 = 0xaa, 아날로그 회로 끔
	  //--------------------------------------------------------
																							//수신 이득 조정	기본값
																							//1단 증폭 이득 조정
		dev_sim_i2c_write_reg(0x60,0x33);   //bit7~4 = 0000 - 1101, 3db/step, 값이 클수록 이득이 작음
																							//2단 증폭 이득 조정
		dev_sim_i2c_write_reg(0x69,0xbd);   //bit2~0 = 000 - 101, 6db/step, 값이 클수록 이득이 큼
		//--------------------------------------------------------
																							//동작 모드 설정	(일반 전력 26mA, 초저전력 150uA 내외)
		dev_sim_i2c_write_reg(0x6c,0xD3);   //bit6 = 1, 동작 모드를 레지스터로 설정; bit6 = 0, 동작 모드를 burst_en pin 으로 설정;  광센서 레지스터 위치 중복
																							//bit7 = 0, 일반 전력; bit7 = 1, 초저전력; (bit6=1 일 때 유효)                  bit4=1
															 
		dev_sim_i2c_write_reg(0x6d,0xff);   //bit3 = 1, 파라미터를 레지스터로 조정; bit3 = 0, 파라미터 고정
																							//bit2 - 0 = 000 - 111, 값이 클수록 전력이 높음 (bit3=1 일 때 변경 유효)
		dev_sim_i2c_write_reg(0x6e,0xA0);   //bit5 = 1, 파라미터를 레지스터로 조정; bit5 = 0, 파라미터 고정
																							//bit4 - 3 = 00 - 11, burst 주파수 정의 (bit5=1 일 때 변경 유효)
																							//bit6=1 임계를 레지스터로 제어
																							//2023.6.7 소비전류를 기본값에서 1294μA 로 변경
		//--------------------------------------------------------
																							//RF 주파수 설정 (VCO) ->( 10220MHz ~ 10980MHz) -> 9bits 값으로 512개 주파수 점 생성
																							////0X2B 를 0x2A 로 바꿔 레지스터로 제어
		dev_sim_i2c_write_reg(0x67,0x2A);   //bit0 = 1, 주파수를 교정값으로 제어; bit0 = 0, 주파수를 레지스터로 제어;
		dev_sim_i2c_write_reg(0x63,0x08);   //0x63<3:0> = VCO<8:5> , 0x63<4> = VCO<1>
		dev_sim_i2c_write_reg(0x64,0x47);   //0x64<2:0> = VCO<4:2> 
		dev_sim_i2c_write_reg(0x62,0x98);   //0x63<7>   = VCO<0>
																							//200 (0X62,0X08) (0X63,0X46) (0X64,9A)
																							//208 (0X62,0X08) (0X63,0X46) (0X64,9c)
																							//216  (0X62,0X08) (0X63,0X46) (0X64,9e)
																							//224  (0X62,0X08) (0X63,0X47) (0X64,98)
	  //--------------------------------------------------------
	  //--------------------------------------------------------		
		DELAY_MS(10);
		
	  //--------------------------------------------------------		
		#ifdef FUNC_RANDOM_VCO						        // 랜덤 중심 주파수 사용
		AT10L4LDB_RANDOM_VCO_SET();          //이 함수는 10L4LDB soft Reset 을 실행함
    #endif                                    //   
	  //--------------------------------------------------------		

		feat_at10_init_tail();               // V1.3: AT10 출력 / 임계 설정 (USE_AT10 일 때만)

		dev_sim_i2c_write_reg(0x00,0x00);   //software reset
		dev_sim_i2c_write_reg(0x00,0x01);   //


//	  RD_BUF = stm32_i2c_read_1byte(DEV_ADDR,0x0d);
//	  RD_BUF = stm32_i2c_read_1byte(DEV_ADDR,0x30);
//	  RD_BUF = stm32_i2c_read_1byte(DEV_ADDR,0x31);
	  
		#endif
	
}

/************************************************************************************
  * @brief  AT10L4LDB 랜덤 VCO 설정                                                     *
  * @param  없음                                                                      *
  * @retval 없음                                                                      *
  *                 I2C_ADDR : 0x50 (쓰기)    0x51 (읽기)                                   *
*************************************************************************************/
void AT10L4LDB_RANDOM_VCO_SET (void)
{
		unsigned char VCO = 0;
		unsigned char R0b = 0, R0c = 0;

		//config adc for random f0
		dev_sim_i2c_write_reg(0x08, 0x03); // adc out, filter_en_dr=1, filter_en_reg=1
		dev_sim_i2c_write_reg(0x09, 0x1d); // fifo_format=1(fifo_empty), fifo_auto_clr=0, fifo_en = 1
	
		//soft Reset
		dev_sim_i2c_write_reg(0x00, 0x00);
		dev_sim_i2c_write_reg(0x00, 0x01);	
		DELAY_MS(100);    //delayms(1000);//delay 100ms
	
		VCO = 0;
#if 0
		do 
		{		//delay and read ADC
				HAL_Delay(20);     //delayms(200);//delay 20ms
				R0b = ARM_i2c_read_1byte(DEV_ADDR,0x0b);//0x0c, adc high byte [7:1] -> [14:8]
				if ((R0b != 0) && ((R0b & 0x01) == 0)) 
				{
						R0c = ARM_i2c_read_1byte(DEV_ADDR,0x0c);//0x0d, adc low byte  [7:0] -> [7:0]
						VCO++;
						if (VCO < SKIP_ADC_CNT) 
						{
								R0b = 0; R0c = 0;
						}
				}
		}   while (VCO < SKIP_ADC_CNT);
	
	  if (R0b < 0x80) 
		{
				VCO = ((R0b+0x80)>>1) & 0xFF;
		} 
		else 
		{
				VCO = ((R0b-0x80)>>1) & 0xFF;
		}
		
		VCO = (VCO << 8) | (R0c & 0xFF);
#else
		VCO = (unsigned char )(if_adc12b);
		if(VCO < VCO_START)  VCO *= 3;
#endif
		
		//printf ("\r\nRANDOM_VCO:%hd\r\n", VCO);		
		VCO = VCO_START + (VCO % (VCO_END - VCO_START + 1));
	
		R0b = 0x9C | (VCO >> 6);
		R0c = 0x40 | ((VCO >> 3) & 0x07);	//주파수를 5870/10.980 이하로 제한
		R0c |= ((VCO & 0x07) << 3);
	
//		printf ("\r\nRANDOM_VCO:%hd\r\n", VCO + 256);
	
		//reconfig freq
		dev_sim_i2c_write_reg(0x67,0x28);	//주파수를 레지스터로 설정
		dev_sim_i2c_write_reg(0x63, R0c);
		dev_sim_i2c_write_reg(0x64, R0b);	
	
		//reconfig adc
		dev_sim_i2c_write_reg(0x08, 0x00); // IIR out,  filter_en_dr=1, filter_en_reg=1
		dev_sim_i2c_write_reg(0x09, 0x04); // fifo_format=1(fifo_empty), fifo_auto_clr=0, fifo_en = 1
	
	  //soft Reset
	  //AT5815_WriteOneByte(0x00,0x00);
	  //AT5815_WriteOneByte(0x00,0x01);
}

void dev_radar_timer_stop(void)
{
	radar_timer_status = 0;
	radar_timer_stop_tick = hal_clock_get_system_tick();
	timer_disable(TIMER1);
}

void dev_radar_timer_start(void)
{
	if (hal_clock_time_exceed(radar_timer_stop_tick, 200 * 1000))
	{
		//log_printf("start\n");
		radar_timer_status = 1;
		timer_enable(TIMER1);
	}
}

uint8_t dev_get_radar_timer_status(void)
{
	return radar_timer_status;
}

static uint8_t radar_adc_fifo_is_full(void)
{
    return ((radar_fifo_wr_idx + 1) % RADAR_ADC_LIST_LEN_MAX) == radar_fifo_rd_idx;
}

static uint8_t radar_adc_fifo_is_empty(void)
{
    return (radar_fifo_wr_idx == radar_fifo_rd_idx);
}

__attribute__((unused)) static uint8_t radar_adc_fifo_get_cnt(void)
{
    if(radar_fifo_wr_idx >= radar_fifo_rd_idx)
    {
        return radar_fifo_wr_idx - radar_fifo_rd_idx;
    }
    else
    {
        return RADAR_ADC_LIST_LEN_MAX - (radar_fifo_rd_idx - radar_fifo_wr_idx);
    }
}

uint8_t radar_adc_fifo_enqueue(uint32_t adc_val)
{
    if(radar_adc_fifo_is_full())
    {
        return 1;
    }

    radar_adc_list[radar_fifo_wr_idx] = adc_val;
    radar_fifo_wr_idx = (radar_fifo_wr_idx + 1) % RADAR_ADC_LIST_LEN_MAX;
    return 0;
}

uint8_t radar_adc_fifo_dequeue(uint32_t *p_val)
{
    if(radar_adc_fifo_is_empty())
    {
        return 1;
    }

    *p_val = radar_adc_list[radar_fifo_rd_idx];
    radar_fifo_rd_idx = (radar_fifo_rd_idx + 1) % RADAR_ADC_LIST_LEN_MAX;
    return 0;
}

void radar_adc_fifo_reset(void)
{
    radar_fifo_wr_idx = 0;
    radar_fifo_rd_idx = 0;
    memset(radar_adc_list, 0, sizeof(radar_adc_list));
}

void dev_set_radar_th_iir(void)
{
	th_iir = param_get_radar_sensitivity();
}
