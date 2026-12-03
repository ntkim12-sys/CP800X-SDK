#ifndef __DEV_LS__
#define __DEV_LS__

#include "include.h"
#include "driver_gpadc.h"
#include "param.h"
#include "event.h"

// 광센서 결과 열거형
typedef enum {
    LIGHT_SENSOR_DARK,    // 밤
    LIGHT_SENSOR_BRIGHT   // 낮
} ls_status_t;

#define LS_FUNC
#define LS_CHANNEL	GPADC_CHANNEL_GPIO15

void dev_ls_init(void);
void dev_ls_detect(void);
ls_status_t dev_get_ls_status(void);

#endif
