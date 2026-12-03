#include "logic.h"

uint32_t start_tick_time = 0;
uint8_t is_already = 0;
uint8_t send_flag_2g4 = 0;
uint8_t send_times_2g4 = 0;
static uint32_t trg_on_tick_time = 0;			//触发的时间节点
static uint8_t light_dim_lock = 0;
static uint8_t light_off_lock = 0;
uint32_t tick_send_2g4 = 0;
uint8_t random_count = 0;

/*************************************************************************************************
 * @函数: ir_handle
 * @功能: 红外事件处理函数
 * @参数: 红外码值
 * @返回: 无
 ************************************************************************************************/
void ir_handle(uint32_t data)
{
	//红外码值处理逻辑
	switch (data) {
		default: break;
	}	
}

/*************************************************************************************************
 * @函数: radar_handle
 * @功能: 雷达事件处理函数
 * @参数: 事件的数据
 * @返回: 无
 ************************************************************************************************/
void radar_handle(uint32_t data)
{
	//判断是否在闭锁时间内，不在闭锁时间内，则亮灯
	if (light_off_lock == 0)
	{
		dev_set_light_on_trg();
	}
}

/*************************************************************************************************
 * @函数: ble_handle
 * @功能: 蓝牙事件处理函数
 * @参数: 蓝牙接收的数据
 * @返回: 无
 ************************************************************************************************/
void ble_handle(uint32_t data);

/*************************************************************************************************
 * @函数: light_sensor_handle
 * @功能: 光敏事件处理函数
 * @参数: 光敏判断的状态
 * @返回: 无
 ************************************************************************************************/
void light_sensor_handle(uint32_t data);

/*************************************************************************************************
 * @函数: light_process
 * @功能: 灯处理函数
 * @参数: 无
 * @返回: 无
 ************************************************************************************************/
void light_process(void)
{
	uint32_t tick_time = hal_clock_get_system_tick();
	
	light_status_t light_status = dev_get_light_status();
	switch (light_status) {
		case LIGHT_STATUS_ON_FULL : 
			//log_printf("LIGHT_STATUS_ON_FULL\n");
			if (!is_already && (hal_clock_time_exceed(start_tick_time, 5000 * 1000)))
			{
				light_into_dim();
				is_already = 1;
			}
			break;
		case LIGHT_STATUS_ON_TRG :
			if (tick_time - trg_on_tick_time > app_param.delay * 1000)	//如果延时时间到，灭灯
			{
				light_into_dim();
			}
			break;
		case LIGHT_STATUS_ON_DIM : 
			// 触发之后，判断是否在闭锁时间内
			if ((light_dim_lock == 1) && (tick_time - trg_on_tick_time > PARA_TRG_OFF_SIL_MS * 1000))
			{
				// 解除闭锁
				light_dim_lock = 0;
			}
			
			if ((app_param.dim_delay != 0xFFFFFFFF)  && (tick_time - trg_on_tick_time > app_param.dim_delay * 1000))
			{
				dev_set_radar_data_update(0);
				dev_set_light_off();
				//log_printf("LIGHT_STATUS_OFF\n");
				trg_on_tick_time = tick_time;
				light_off_lock = 1;
			}
			
			break;
		case LIGHT_STATUS_OFF : 
			// 触发之后，判断是否在闭锁时间内
			if ((light_off_lock == 1) && (tick_time - trg_on_tick_time > PARA_TRG_OFF_SIL_MS * 1000))
			{
				// 解除闭锁
				light_off_lock = 0;
			}
			//log_printf("LIGHT_STATUS_OFF\n");
			break;
		case LIGHT_STATUS_FILCK :
			if (tick_time - trg_on_tick_time > FLICKER_PERIODS_MS * 1000)	//记录触发时间
			{
				dev_light_ficker_dim();
				is_already = 1;
			}
		default: 
			break;
	}
}

/**
 * @brief 事件处理
 * @param 无
 * @return 无
 * @note 处理事件
 */
void app_process_events(void)
{
	event_msg_t msg;
	uint8_t event = 0;
	
	while (event_available())
	{
		event_get(&msg);
		
		switch(msg.type)
		{
		case EVENT_IR:
			// 只有该键真正通过2.4G转发了，才启动重发；
			// 否则会把adv_tx_data_buf里上一个转发键的旧帧重播出去，
			// 导致其他灯在>3s(去重TTL)后误处理旧键值而闪烁
			if (ir_event_handle(msg.data, 1, 0))
			{
				send_flag_2g4 = 1;
				send_times_2g4 = 0;
				tick_send_2g4 = hal_clock_get_system_tick();
				random_count = 10 + (tick_send_2g4 % 40);
			}
			//log_printf("ir_code:%08X\n", msg.data);
			//log_printf("event_ir\n"); 
			break;
			
			case EVENT_BLE:
				event = rf_2g4_reward_data();
				if (event)
				{
					send_flag_2g4 = 1;
					send_times_2g4 = 0;
					tick_send_2g4 = hal_clock_get_system_tick();
					random_count = 10 + (tick_send_2g4 % 40);
					
					if (event == EVENT_RADAR)	//是否满足亮灯条件
					{
						if (radar_event_condition())
						{
							radar_light_on();
						}
					} else if (event == EVENT_IR){
						ir_event_handle(msg.data, 0, adv_rx_data_buf[22]);
					}
				}
				//log_printf("event_ble\n"); 
				break;
			
			case EVENT_RADAR:
				if (radar_event_condition())	//是否满足亮灯条件
				{
					// 转发数据
					rf_2g4_creatAndSend_data();
					send_flag_2g4 = 1;
					send_times_2g4 = 0;
					tick_send_2g4 = hal_clock_get_system_tick();
					random_count = 10 + (tick_send_2g4 % 40);
					radar_light_on();
					//log_printf("event_radar\n"); 
				}
				break;
				
			case EVENT_LIGHT_SENSOR:
				log_printf("event_light_sensor\n"); 
				break;
				
			case EVENT_NONE:
				log_printf("event_none\n"); 
				break;
			
			default:
				break;
		}
	}
}

void ir_process(void)
{
	//ir_app_run();
	ir_key_scan();
}

/**
 * @brief 雷达触发亮灯
 * @param 无
 * @return 无
 * @note 雷达触发亮灯时的相关逻辑处理
 */
void radar_light_on(void)
{
	dev_set_radar_data_update(1);
	dev_set_light_on_trg();			//	亮灯设置触发状态
	//dev_set_radar_data_update(0);
	//log_printf("LIGHT_STATUS_ON_TRG\n");
	trg_on_tick_time = hal_clock_get_system_tick();	//记录触发时间
}

/**
 * @brief 雷达事件处理条件
 * @param 无
 * @return 无
 * @note 判断光敏、灯的状态是否满足，在灭灯时才需要判断光敏
 */
uint8_t radar_event_condition(void)
{
	//is_already 初始化		param_get_mode() == PARAM_SENSOR_MODE  感应模式下才需要进入触发模式
	//light_off_lock == 0) && (light_dim_lock == 0 闭锁
	//(dev_get_ls_status() == LIGHT_SENSOR_DARK) || (dev_get_light_status() != LIGHT_STATUS_ON_DIM && dev_get_light_status() != LIGHT_STATUS_FILCK)  光敏判断以及在LIGHT_STATUS_ON_FULL状态不需要判断光敏同时在LIGHT_STATUS_FILCK状态也不能进入
	return (is_already && (param_get_mode() == PARAM_SENSOR_MODE) && (light_off_lock == 0) && (light_dim_lock == 0) && (((dev_get_ls_status() == LIGHT_SENSOR_DARK) || (dev_get_light_status() == LIGHT_STATUS_ON_FULL)) && (dev_get_light_status() != LIGHT_STATUS_FILCK)));
}

void eliminate_dithering_run(void)
{
	static uint32_t run_tick = 0;
	if ((send_flag_2g4 == 1) && hal_clock_time_exceed(tick_send_2g4, random_count * 1000))
	{
		if (send_times_2g4++ > 15)
		{
			send_flag_2g4 = 0;
			send_times_2g4 = 0;
		} else
		{
			rf_2g4_send_data();
			tick_send_2g4 = hal_clock_get_system_tick();
			random_count = 10 + (tick_send_2g4 % 40);
		}

	}
	
//	if (hal_clock_time_exceed(run_tick, 500 * 1000))
//	{
//		run_tick = hal_clock_get_system_tick();
//		rf_2g4_send_bugger();
//	}
	

}

uint8_t ir_event_handle(uint32_t ircode, uint8_t is_ir, uint8_t press_sta)
{
	uint8_t light_last_status = LIGHT_STATUS_ON_TRG;
	uint8_t press_statu = 0;
	if (is_ir)
	{
		press_statu = get_ir_key_statu();
	} else {
		press_statu = press_sta;
	}
	uint8_t is_flicker = 0;
	uint8_t is_ir_send = 1;
	if (param_get_mode() == PARAM_SENSOR_MODE)
	{
		is_flicker = 1;
	}
	//log_printf("press_statu:%d\n", press_statu);
	if ((uint8_t)ircode == 0x45)	//用户码
	{
		switch (ircode >> 24) {
			case LAMP_MODE:
				is_flicker = 1;
				param_set_mode(PARAM_LAMP_MODE, 0);
				param_set_on_duty(100, 1);
				light_last_status = LIGHT_STATUS_ON_FULL;
				is_ir_send = 0;
				break;
			case OFF:
				is_flicker = 1;
				param_set_mode(PARAM_OFF_MODE, 1);
				param_set_on_duty(0, 1);
				light_last_status = LIGHT_STATUS_OFF;
				is_ir_send = 0;
				break;
			case GROUP_CLEAR:
				param_set_group(0xff, 1);
				is_ir_send = 0;
				break;
			case SENSOR_MODE:
				is_flicker = 1;
				param_set_radar_sensitivity(PARAM_DETECTION_RANGE_SENSOR, 0);
				dev_set_radar_th_iir();
				param_set_mode(PARAM_SENSOR_MODE, 1);
				break;
			case GROUP1:
				param_set_group(1, 1);
				is_ir_send = 0;
				break;
			case GROUP2:
				param_set_group(2, 1);
				is_ir_send = 0;
				break;
			case GROUP3:
				param_set_group(3, 1);
				is_ir_send = 0;
				break;
			case GROUP4:
				param_set_group(4, 1);
				is_ir_send = 0;
				break; 
			case POWER_100:
				param_set_duty(100, 1);
				break;
			case POWER_50:
				param_set_duty(50, 1);
				break;
			case POWER_UP:
				if (param_get_mode() == PARAM_LAMP_MODE || param_get_mode() == PARAM_OFF_MODE)
				{
					is_flicker = 1;
					param_set_mode(PARAM_LAMP_MODE, 0);
					light_last_status = LIGHT_STATUS_ON_FULL;
					param_set_on_duty((param_get_on_duty() + 10 <= 100) ? param_get_on_duty() + 10 : 100, 1);
				}else {
					is_flicker = 0;
				}
				is_ir_send = 0;
				break;
			case POWER_DOWN:
				if (param_get_mode() == PARAM_LAMP_MODE)
				{
					is_flicker = 1;
					light_last_status = LIGHT_STATUS_ON_FULL;
					param_set_on_duty((param_get_on_duty() - 10 >= 10) ? param_get_on_duty() - 10 : 10, 1);
				} else {
					is_flicker = 0;
				}
				is_ir_send = 0;
				break;
			case DETECTION_LEVEL1:
				param_set_radar_sensitivity(PARAM_DETECTION_RANGE_LEVEL1, 1);
				log_printf("th_iir:%d\n", param_get_radar_sensitivity());
				dev_set_radar_th_iir();
				break;
			case DETECTION_LEVEL2:
				param_set_radar_sensitivity(PARAM_DETECTION_RANGE_LEVEL2, 1);
				log_printf("th_iir:%d\n", param_get_radar_sensitivity());
				dev_set_radar_th_iir();
				break;
			case DETECTION_LEVEL3:
				param_set_radar_sensitivity(PARAM_DETECTION_RANGE_LEVEL3, 1);
				log_printf("th_iir:%d\n", param_get_radar_sensitivity());
				dev_set_radar_th_iir();
				break;
			case DETECTION_LEVEL4:
				if (press_statu == IR_KEY_SHORT)
				{
					param_set_radar_sensitivity(PARAM_DETECTION_RANGE_LEVEL4, 1);
					log_printf("th_iir:%d\n", param_get_radar_sensitivity());
				} else if (press_statu == IR_KEY_LONG)
				{
					param_set_radar_sensitivity(PARAM_DETECTION_RANGE_LEVEL5, 1);
					
				}
				dev_set_radar_th_iir();
				break;
			case DIMMING_LEVEL_0:
				param_set_dim_duty(0, 1);
				break;
			case DIMMING_LEVEL_10:
				param_set_dim_duty(10, 1);
				break;
			case DIMMING_LEVEL_20:
				param_set_dim_duty(20, 1);
				break;
			case DIMMING_LEVEL_30:
				param_set_dim_duty(30, 1);
				break;
			case ON_TIME_10S:
				if (press_statu == IR_KEY_SHORT)
				{
					param_set_delay(PARAM_ON_TIMER_10S, 1);
				} else if (press_statu == IR_KEY_LONG)
				{
					param_set_delay(PARAM_ON_TIMER_2S, 1);
				}
				break;
			case ON_TIME_20S:
				if (press_statu == IR_KEY_SHORT)
				{
					param_set_delay(PARAM_ON_TIMER_20S, 1);
				} else if (press_statu == IR_KEY_LONG)
				{
					param_set_delay(PARAM_ON_TIMER_3MIN, 1);
				}
				break;
			case ON_TIME_30S:
				if (press_statu == IR_KEY_SHORT)
				{
					param_set_delay(PARAM_ON_TIMER_30S, 1);
				} else if (press_statu == IR_KEY_LONG)
				{
					param_set_delay(PARAM_ON_TIMER_5MIN, 1);
				}
				break;
			case ON_TIME_60S:
				if (press_statu == IR_KEY_SHORT)
				{
					param_set_delay(PARAM_ON_TIMER_60S, 1);
				} else if (press_statu == IR_KEY_LONG)
				{
					param_set_delay(PARAM_ON_TIMER_10MIN, 1);
				}
				break;
			case LUX_LEVEL_1:
				param_set_light_threshold(PARAM_LUX_LEVEL_1, 1);
				break;
			case LUX_LEVEL_2:
				param_set_light_threshold(PARAM_LUX_LEVEL_2, 1);
				break;
			case NIGHT:
				param_set_light_threshold(PARAM_LUX_NIGHT, 1);
				break;
			case DAY:
				param_set_light_threshold(PARAM_LUX_DAY, 1);
				break;
			default:
				break;
		}
		if (is_ir_send && is_ir)
		{
			rf_2g4_send_ir(ircode, press_statu);
		}
		
		if (is_flicker)
		{
			dev_light_ficker_start(100, 1, light_last_status);
			trg_on_tick_time = hal_clock_get_system_tick();	//记录触发时间
		}
		
		return is_ir_send;	// 返回该键是否已转发，供调用方决定是否启动2.4G重发
	}
	return 0;
}

void record_start_time(void)
{
	dev_set_light_on_full();
	hal_clock_time_run();
	start_tick_time = hal_clock_get_system_tick();
}

void light_into_dim(void)
{
	uint32_t tick_time = hal_clock_get_system_tick();
	dev_set_radar_data_update(0);
	dev_set_light_on_dim();
	trg_on_tick_time = tick_time;
	light_dim_lock = 1;
}
