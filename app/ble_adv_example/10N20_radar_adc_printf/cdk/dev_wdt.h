#ifndef __DEV_WDT_H__
#define __DEV_WDT_H__

#include "driver_wdt.h"
#include "include.h"

#define WDT_TIME_MS			3000

void dev_wdt_init(void);
void dev_wdt_feed(void);

#endif
