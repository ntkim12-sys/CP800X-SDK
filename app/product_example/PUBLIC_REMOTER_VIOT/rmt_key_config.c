/****************************************************************************
 * @FILENAME:  rmt_key_config.c
 * @FUNCTION:  按键功能配置表（使用VIOT协议）
 * @AUTHOR:    
 * @DATE:      2025.11.06
 ****************************************************************************/
#include "rmt_key_config.h"
#include "key_process.h"
#include "app_viot_handler.h"

/* 30键遥控器按键配置表 */
#if(PRODUCT_SELECTION == RMT_30KEY)
const str_key_fun keys_func_table[] = 
{
    //{键值, 	短按释放回调, 						短按释放参数, 						长按回调, 				长按参数, 	 					   长按释放回调, 	  长按释放参数}
    // 小夜灯
    {(PIN18|PIN15),    			lamp_bright_temperatue_set,         {10,0},            		unbinding_handler,                 {0x01},       	  null_handler,                        {0x00}},
    
    // 开关
    {(GNDB|PIN18),    	   		onoff_reverse_handler,              {0x03,0x00},         	null_handler,                   	{0x01},            null_handler,                        {0x00}},
    
    // 亮度+，短按固定档位增加到最大保持；长按连续增加
    {(PIN18|PIN8),    			lamp_bright_fixed_handler,          {0x00,0x00},            lamp_bright_long_inc_dec_handler,  {0x00},       	  lamp_bright_long_inc_dec_handler,    {0x02}},
    
    // 亮度-，短按固定档位减少到最小保持；长按连续减少
    {(PIN20|PIN8),    			lamp_bright_fixed_handler,          {0x01,0x00},            lamp_bright_long_inc_dec_handler,    {0x01},          lamp_bright_long_inc_dec_handler,    {0x02}},
    
    //色温+，短按固定档位增加到最大保持；长按连续增加
	{(GNDB|PIN19),    			lamp_temperatue_fixed_handler,      {0x00,0x00},            lamp_temperatue_long_inc_dec_handler,  {0x00},        lamp_temperatue_long_inc_dec_handler,  {0x02}},
    
    //色温-，短按固定档位减少到最小保持；长按连续减少
    {(PIN19|PIN15),    			lamp_temperatue_fixed_handler,      {0x01,0x00},            lamp_temperatue_long_inc_dec_handler,  {0x01},        lamp_temperatue_long_inc_dec_handler,  {0x02}},
    
    //RGB
    {(PIN19|PIN8),    			rgb_color_cycle_handler,            {0x00},                 null_handler,  						 {0x00},       	  null_handler,  					 {0x00}},
    
    //组1
    {(PIN20|PIN15),    			onoff_reverse_handler,    			{0x03,0x01},             binding_handler,                    {0x01},          null_handler,                      {0x00}},
    
    //组2
    {(GNDB|PIN20),    			onoff_reverse_handler,    			{0x03,0x02},             binding_handler,                    {0x02},       	  null_handler,                      {0x00}},
	
	//场景
    {(PIN21|PIN8),    			scene_cycle_handler,    			{0x00},                  null_handler,                       {0x00},          null_handler,                      {0x00}},
	
	//组3
    {(PIN21|PIN15),    			onoff_reverse_handler,         		{0x03,0x03},             binding_handler,                   {0x03},          null_handler,                      {0x00}},
	
	//组4 
    {(GNDB|PIN21),    			onoff_reverse_handler,         		{0x03,0x04},             binding_handler,                   {0x04},          null_handler,                      {0x00}},
	
	//组合按键（组1+亮度+，长按解绑组1）
    {(PIN20|PIN15|PIN18|PIN8),    null_handler,    {0x00},   				 unbinding_handler,    				{0x01},   		 null_handler,    {0x00}},
		
    //组合按键（组2+亮度+，长按解绑组2）
    {(GNDB|PIN20|PIN18|PIN8),    null_handler,    {0x00},    			unbinding_handler,    				{0x02},    		null_handler,    {0x00}},
    
    //组合按键（组3+亮度+，长按解绑组3）
    {(PIN21|PIN15|PIN18|PIN8),    null_handler,    {0x00},    			unbinding_handler,    				{0x03},   		 null_handler,    {0x00}},
    
    //组合按键（组4+亮度+，长按解绑组4）
    {(GNDB|PIN21|PIN18|PIN8),    null_handler,    {0x00},    			unbinding_handler,   				 {0x04},    	null_handler,    {0x00}},

};
#endif

/* 自动计算实际配置的按键数量 */
const uint8_t KEYS_FUNCTION_NUM = sizeof(keys_func_table) / sizeof(str_key_fun);
