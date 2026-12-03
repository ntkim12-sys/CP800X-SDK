#include "dev_radar.h"

#define RADAR_ADC_LIST_LEN_MAX 16

uint32_t radar_adc_list[RADAR_ADC_LIST_LEN_MAX] = {0};
static uint8_t radar_fifo_wr_idx = 0;  // 写指针
static uint8_t radar_fifo_rd_idx = 0;  // 读指针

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

uint32_t   th_iir;			    					//触发门限
uint32_t   th_iir_old;			    				//触发门限

////----------------------------------------------------------------------------
//// IIR数字滤波算法处理程序：
////----------------------------------------------------------------------------

//#define NUMSTAGES090 	          3   //90hz 低通滤波器 -- 三节五阶低通滤波器
//#define NUMSTAGES050 	          2   //50Hz 带阻滤波器 -- 两节三阶50hz带阻滤波器
//#define NUMSTAGES018 	          2   //18Hz 带阻滤波器 -- 两节三阶18hz带阻滤波器

//---------------------------------------------------------------//18Hz 带阻滤波器
long  coeffs018[NUMSTAGES018 * 5] = 
//{ 16232, -32263, 16232, 32203, -16057, 16232, -32263, 16232, 32320, -16107 }; // 18Hz带阻滤波器系数
//{ 15402,	-28275,	15402,	29886,	-16244,	15402,	-28346,	15402,	30088,	-16249 }; // 64Hz带阻滤波器系数
{ 16103,	-29966,	16103,	29735,	-15803,	16103,	-29966,	16103,	30189,	-15851 }; //60Hz带阻滤波器系数 2023.6.26
//{14808,-26058,14808,28631,-16255,14808,-26462,14808,29249,-16264,19384,-34384,19384,28306,-15531};//三阶带阻滤波参数
long  state018[NUMSTAGES018 * 4] = {0};

//---------------------------------------------------------------//50HZ
long  coeffs050[NUMSTAGES050 * 5] = 
//{ 16047, -30533, 16047, 30280, -15675, 16047, -30533, 16047, 30773, -15759 }; // 50Hz带阻滤波器系数
{14510, -23208, 14510, 25936, -16227, 14510, -23751, 14510, 26825, -16236, 20052, -32456, 20052, 25702, -15376};

long  state050[NUMSTAGES050 * 4] = {0};

//---------------------------------------------------------------//90HZ
long  coeffs090[NUMSTAGES090 * 5] = 
{ 16179, -26245, 16179, 26531, -15790, 8902, -12713, 8902, 23312, -12017, 3717, 3717, 0, 8331, 0 }; // 90Hz带阻滤波器系数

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
	
	//df1_iir_init(&df1_inst018, NUMSTAGES018, &coeffs018[0], &state018[0],1); //18HZ带阻--64HZ
	df1_iir_init(&df1_inst050, NUMSTAGES050, &coeffs050[0], &state050[0],1); //50HZ带阻
	df1_iir_init(&df1_inst090, NUMSTAGES090, &coeffs090[0], &state090[0],1); //90HZ带阻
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
	
	timer_init(TIMER1,TIMER1_PERIOD); 				// 初始化定时器1，设置定时周期为TIMER1_PERIOD
	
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
	
	if (!radar_adc_fifo_is_empty())	// 每采集8次
	{
		radar_adc_fifo_dequeue(&radar_adc_out);
		uint32_t temp = radar_adc_out;
		radar_ready_flag = 0;
		input = radar_adc_out;
		//df1_iir_filter(&df1_inst018, &input,&output); //滤除18Hz左右信号（带阻）
			
        //input=output;
		df1_iir_filter(&df1_inst050, &input, &output);//滤除50Hz左右信号		
			
		input=output;               
		df1_iir_filter(&df1_inst090, &input,&output);	//滤除90Hz以上信号

		radar_adc_out = output;														    //滤波后输出数据
		
		radar_adc_out_sum += radar_adc_out;
		
		time++;
		
		if (radar_adc_out > radar_adc_average)
		{
			radar_adc_out -= radar_adc_average;
		} else {
			radar_adc_out = radar_adc_average - radar_adc_out;
		}
		radar_adc_out_sum1 += radar_adc_out;
		
		if (time >= RADAR_COUNT)
		{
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
			if ((sum10 < (radar_adc_out_sum1 + max_delta)) && (radar_adc_out_sum1 < (sum10 + max_delta)))		//新一轮的中频输出radar_adc_out_sum1与之前的噪声sum10相比，是否在噪声范围内，如果在范围内，则进行环境噪声更新逻辑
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
			if (radar_adc_out_sum1 > (radar_adc_out_sum0 + th_iir))
			{
				//发送触发事件
				event_send(EVENT_RADAR, 0);
			}
			radar_adc_out_sum = 0;
			radar_adc_out_sum1 = 0;
		}
	}
}


void AT10L4LDB_RANDOM_VCO_SET (void);


/*----------------------------------------------------------------------------------*/
/************************************************************************************
  * @brief  AT10L4LDB初始化配置                                                     *
  * @param  无                                                                      *
  * @retval 无                                                                      *
  *         I2C_ADDR : 0x50 (写数)    0x51 (读数)                                   *
*************************************************************************************/
void AT10L4LDB_InItial(void)
{
	  #if 1
	
	  dev_sim_i2c_write_reg(0x00,0x00);   //复位
	  dev_sim_i2c_write_reg(0x00,0x01);   //
	  //---------------------------------------------------------------------
																							//开机自检时间（单位ms）,默认为0x0bb8 = 3000(ms) 
//	  soft_iic_write_reg(0x3c,0xb8);   //自检延时低8位 selfcheck[7:0]
//	  soft_iic_write_reg(0x3d,0x0b);   //自检延时高8位 selfcheck[15:8]
																							//初始化3s
	  //--------------------------------------------------------
																							//窗口参数 
//	  soft_iic_write_reg(0x0d,0x06);   //窗口参数-默认 0x0A--定义窗口长度 0-255
//	  soft_iic_write_reg(0x30,0x04);   //窗口参数-默认 0x04 --连续观察的窗口总数 0-255
//	  soft_iic_write_reg(0x31,0x03);   //窗口参数-默认 0x03 --触发需要超过阈值的窗口数 0-255
																							//默認長度為10，實際長度為6，檢測4個，有效3個
	  //--------------------------------------------------------
																							//阈值设置范围  0-1023 
	  //ARM_i2c_write_byte(DEV_ADDR,0x6e,0xD8);   //窗口参数-默认 0x98 --bit6=1,寄存器设置阈值；bit6=0,外部PIN脚电阻设置阈值  //0XC8改0XD8
//	  soft_iic_write_reg(0x0f,0x06);   //窗口参数-默认 0x06 --阈值的低8位 thr[7:0] -> 0-255    
//	  soft_iic_write_reg(0x10,0x00);   //窗口参数-默认 0x00 --阈值的高2位 thr[9:8] -> 0-3
																							//
	  //--------------------------------------------------------
																							//感应输出高电平延时调整（单位ms）-- 0x000400 -> 1024ms   
//	  soft_iic_write_reg(0x45,0x01);   //bit0=1,延时由寄存器控制
//	  soft_iic_write_reg(0x46,0x00);   //延时 delay[7:0]
//	  soft_iic_write_reg(0x47,0x04);   //延时 delay[15:8]
//	  soft_iic_write_reg(0x48,0x00);   //延时 delay[23:16]
//	  soft_iic_write_reg(0x49,0x00);   //延时 delay[31:24]
	  //--------------------------------------------------------
																							//关灯封锁时间调整（单位ms）-- 0x05e8 -> 1512ms   
//	  soft_iic_write_reg(0x52,0xe8);   //封锁延时 delay[7:0]
//	  soft_iic_write_reg(0x53,0x05);   //封锁延时 delay[15:8]
	  //--------------------------------------------------------
																							//关闭/开启光敏检测   此程序关
	  //ARM_i2c_write_byte(DEV_ADDR,0x6c,0x13)	;   //bit4=1,关闭光敏检测；bit4=0,开启光敏检测；
	
																							//修改光敏阈值
//	  soft_iic_write_reg(0x33,0x50);   //光敏阈值LOW低8位  LOW[7:0]
//	  soft_iic_write_reg(0x34,0x80);   //光敏阈值high低8位 HIGH[7:0]
//	  soft_iic_write_reg(0x35,0x0a);   //bit1-0,光敏阈值LOW高2位  LOW[9:8]
																							//bit3-2,光敏阈值HIGH高2位 HIGH[9:8]

																							//光敏检测反向   
//	  soft_iic_write_reg(0x35,0x0a);   //bit4=1,光敏反向；bit4=0,光敏正向；
	  //--------------------------------------------------------
																							//RF发射功率调整  默认值
	  dev_sim_i2c_write_reg(0x37,0x3f);   //bit5~0,值越大发射功率越大
	  //--------------------------------------------------------
																							//关闭射频及模拟模块,进入低功耗 	
	  dev_sim_i2c_write_reg(0x55,0x14);   //bit7~0 = 0x0a，关闭ADC
	  dev_sim_i2c_write_reg(0x61,0x65);   //bit7~0 = 0x46, 关闭tia输出
	  dev_sim_i2c_write_reg(0x68,0x55);   //bit7~0 = 0xaa，关闭模拟电路
	  //--------------------------------------------------------
																							//接收增益调整	默认值
																							//第一级放大增益调整       
		dev_sim_i2c_write_reg(0x60,0x33);   //bit7~4 = 0000 - 1101，3db/step,值越大增益越小
																							//第二级放大增益调整  
		dev_sim_i2c_write_reg(0x69,0xbd);   //bit2~0 = 000 - 101, 6db/step,值越大增益越大
		//--------------------------------------------------------
																							//工作模式配置	（常规功耗26mA, 超低功耗150uA上下）
		dev_sim_i2c_write_reg(0x6c,0xD3);   //bit6 = 1,工作模式由寄存器配置；bit6 = 0,工作模式由burst_en pin配置；  光敏寄存器位置重复  
																							//bit7 = 0,常规功耗；bit7 = 1,超低功耗；(bit6=1时有效)                  bit4=1
															 
		dev_sim_i2c_write_reg(0x6d,0xff);   //bit3 = 1,参数由寄存器调整；bit3 = 0,参数固定；
																							//bit2 - 0 = 000 - 111,值越大功耗越高（bit3=1时修改有效） 
		dev_sim_i2c_write_reg(0x6e,0xA0);   //bit5 = 1,参数由寄存器调整；bit5 = 0,参数固定；
																							//bit4 - 3 = 00 - 11, 定义burst频率（bit5=1时修改有效） 
																							//bit6=1 阈值由寄存器控制
																							//2023.6.7 功耗由默认改为1294μA
		//--------------------------------------------------------
																							//RF频率配置（VCO）->( 10220MHz ~ 10980MHz) -> 9bits数产生512个频率点
																							////0X2B改为0x2A由寄存器控制
		dev_sim_i2c_write_reg(0x67,0x2A);   //bit0 = 1,频率由校准值控制；bit0 = 0,频率由寄存器控制； 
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
		#ifdef FUNC_RANDOM_VCO						        // 使能随机中心频率
		AT10L4LDB_RANDOM_VCO_SET();          //该函数会执行10L4LDB soft Reset
    #endif                                    //   
	  //--------------------------------------------------------		

		dev_sim_i2c_write_reg(0x00,0x00);   //software reset
		dev_sim_i2c_write_reg(0x00,0x01);   //
		
		
//	  RD_BUF = stm32_i2c_read_1byte(DEV_ADDR,0x0d);
//	  RD_BUF = stm32_i2c_read_1byte(DEV_ADDR,0x30);
//	  RD_BUF = stm32_i2c_read_1byte(DEV_ADDR,0x31);
	  
		#endif
	
}

/************************************************************************************
  * @brief  AT10L4LDB随机VCO配置                                                     *
  * @param  无                                                                      *
  * @retval 无                                                                      *
  *         I2C_ADDR : 0x50 (写数)    0x51 (读数)                                   *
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
		R0c = 0x40 | ((VCO >> 3) & 0x07);	//频率控制在5870/10.980以下
		R0c |= ((VCO & 0x07) << 3);
	
//		printf ("\r\nRANDOM_VCO:%hd\r\n", VCO + 256);
	
		//reconfig freq
		dev_sim_i2c_write_reg(0x67,0x28);	//频率由寄存器配置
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

static uint8_t radar_adc_fifo_get_cnt(void)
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
