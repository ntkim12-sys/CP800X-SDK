#ifndef __MAIN_H__
#define __MAIN_H__

#include "include.h"
#include "driver_sys.h"
#include "hal_clock.h"
#include "api_rf_2g4.h"
#include "log_dbg.h"
#include "dev_iic.h"
#include "event.h"
#include "logic.h"
#include "dev_ls.h"
#include "dev_radar.h"
#include "ir_receiver.h"
#include "app_2g4.h"
#include "dev_wdt.h"
#include "param.h"

/******************** 雷达相关宏定义 ********************/
#define	 TH_DEF_IIR		  80000//40000 自激//30000 自激// 60000距离较远
#define  PARA_TRG_OFF_SIL_MS	2000

#define  LIGHT_TH0_IIR 	   LUX_10
#define  LUX_10 	  	198    //10LUX  2.568V -- 240  //10G16单模块10 lux
#define  DELAY_NUM0_IIR 	 118     //亮灯延时时间,默认 - 256 x 118= 307208  30S




#endif
