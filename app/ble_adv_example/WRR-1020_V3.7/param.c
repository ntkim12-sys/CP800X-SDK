#include "param.h"

params app_param;
uint32_t magic_word;

void param_default(void)
{
	app_param.mode = PARAM_SENSOR_MODE;
	app_param.radar_enable = 1;
	app_param.light_threshold = PARAM_LUX_DAY;
	app_param.radar_sensitivity = PARAM_DETECTION_RANGE_SENSOR;
	app_param.delay = PARAM_ON_TIMER_15S;
	app_param.dim_delay = 0xFFFFFFFF;
	app_param.duty = PARAM_POWER_100;
	app_param.dim_duty = PARAM_DIMMING_LEVEL_30;
	app_param.group = 0xff;
	app_param.on_duty = PARAM_POWER_100;
	param_save();
}

void params_printf(void)
{
	log_printf("app_param.mode				:	%d", app_param.mode);
	log_printf("app_param.radar_enable		:	%d", app_param.radar_enable);
	log_printf("app_param.light_threshold	:	%d", app_param.light_threshold);
	log_printf("app_param.radar_sensitivity	:	%d", app_param.radar_sensitivity);
	log_printf("app_param.delay				:	%d", app_param.delay);
	log_printf("app_param.dim_delay			:	%d", app_param.dim_delay);
	log_printf("app_param.duty				:	%d", app_param.duty);
	log_printf("app_param.dim_duty			:	%d", app_param.dim_duty);
	log_printf("app_param.group				:	%d", app_param.group);
}

void param_init(void)
{
	flash_read(FLASH_ADDR_BASE, (uint8_t *)&magic_word, sizeof(magic_word));

	if (magic_word != PARAM_MAGIC_WORD)
	{
		magic_word = PARAM_MAGIC_WORD;
		param_default();
	}else {
		param_load();
	}
	//params_printf();
}

void param_load(void)
{
	flash_read(FLASH_ADDR_BASE + sizeof(magic_word), (uint8_t *)&app_param, PARAMS_SIZE);                  // 从Flash读取数据到缓冲区
	//params_printf();
}

void param_save(void)
{
	flash_sector_erase(FLASH_ADDR_BASE);                                			// 擦除Flash扇区
	flash_write(FLASH_ADDR_BASE, (uint8_t *)&magic_word, sizeof(magic_word));
	flash_write(FLASH_ADDR_BASE + sizeof(magic_word), (uint8_t *)&app_param, PARAMS_SIZE);                // 将测试数据写入Flash
}

// ===================== Set 设置函数 =====================
void param_set_mode(uint8_t val, uint8_t auto_save)
{
    app_param.mode = val;
    if(auto_save) param_save();
}

void param_set_radar_enable(uint8_t val, uint8_t auto_save)
{
    if(val > 1) return;
    app_param.radar_enable = val;
    if(auto_save) param_save();
}

void param_set_light_threshold(uint16_t val, uint8_t auto_save)
{
    app_param.light_threshold = val;
    if(auto_save) param_save();
}

void param_set_radar_sensitivity(uint32_t val, uint8_t auto_save)
{
    app_param.radar_sensitivity = val;
    if(auto_save) param_save();
}

void param_set_delay(uint32_t val, uint8_t auto_save)
{
    app_param.delay = val;
    if(auto_save) param_save();
}

void param_set_dim_delay(uint32_t val, uint8_t auto_save)
{
    app_param.dim_delay = val;
    if(auto_save) param_save();
}

void param_set_duty(uint8_t val, uint8_t auto_save)
{
    if(val > 100) return;
    app_param.duty = val;
    if(auto_save) param_save();
}

void param_set_dim_duty(uint8_t val, uint8_t auto_save)
{
    if(val > 100) return;
    app_param.dim_duty = val;
    if(auto_save) param_save();
}

void param_set_group(uint8_t val, uint8_t auto_save)
{
    app_param.group = val;
    if(auto_save) param_save();
}

void param_set_on_duty(uint8_t val, uint8_t auto_save)
{
    app_param.on_duty = val;
    if(auto_save) param_save();
}

// ===================== 新增 Get 获取函数 =====================
uint8_t param_get_mode(void)
{
    return app_param.mode;
}

uint8_t param_get_radar_enable(void)
{
    return app_param.radar_enable;
}

uint16_t param_get_light_threshold(void)
{
    return app_param.light_threshold;
}

uint32_t param_get_radar_sensitivity(void)
{
    return app_param.radar_sensitivity;
}

uint32_t param_get_delay(void)
{
    return app_param.delay;
}

uint32_t param_get_dim_delay(void)
{
    return app_param.dim_delay;
}

uint8_t param_get_duty(void)
{
    return app_param.duty;
}

uint8_t param_get_dim_duty(void)
{
    return app_param.dim_duty;
}

uint8_t param_get_group(void)
{
    return app_param.group;
}

uint8_t param_get_on_duty(void)
{
	return app_param.on_duty;
}
