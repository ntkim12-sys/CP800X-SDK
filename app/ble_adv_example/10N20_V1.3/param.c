#include "param.h"

params app_param;
uint32_t magic_word;

void param_default(void)
{
	app_param.mode = PARAM_SENSOR_MODE;
	app_param.radar_enable = 1;
	app_param.light_threshold = LUX_FIRST_BOOT;
	app_param.radar_sensitivity = PARAM_DETECTION_RANGE_SENSOR;
	app_param.delay = PARAM_ON_TIMER_15S;						// V1.2 첫 부팅 유지시간 (HOLD_FIRST_BOOT)
	app_param.dim_delay = (STANDBY_TIME_S < 0) ? 0xFFFFFFFF : (uint32_t)STANDBY_TIME_S * 1000;
	app_param.duty = ON_FIRST_BOOT_PCT;
	app_param.dim_duty = STANDBY_FIRST_BOOT_PCT;
	app_param.group = 0xff;
	app_param.on_duty = ON_FIRST_BOOT_PCT;
	app_param.fx_fade = FADE_DEFAULT_ON;
	app_param.fx_chase = 0;
	app_param.fx_pos = 0;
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
	flash_read(FLASH_ADDR_BASE + sizeof(magic_word), (uint8_t *)&app_param, PARAMS_SIZE);                  // Flash 에서 버퍼로 데이터 읽기
	// V1.3 이전(V1.2/V1.9) 펌웨어가 저장한 설정에는 확장 필드가 없음(0xFF) → 기본값
	if (app_param.fx_fade > 1)  app_param.fx_fade = FADE_DEFAULT_ON;
	if (app_param.fx_chase > 1) app_param.fx_chase = 0;
	if (app_param.fx_pos > 31)  app_param.fx_pos = 0;
	//params_printf();
}

void param_save(void)
{
	flash_sector_erase(FLASH_ADDR_BASE);                                			// Flash 섹터 지우기
	flash_write(FLASH_ADDR_BASE, (uint8_t *)&magic_word, sizeof(magic_word));
	flash_write(FLASH_ADDR_BASE + sizeof(magic_word), (uint8_t *)&app_param, PARAMS_SIZE);                // 테스트 데이터를 Flash 에 쓰기
}

// ===================== Set 설정 함수 =====================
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

void param_set_fx(uint8_t fade, uint8_t chase, uint8_t pos, uint8_t auto_save)
{
    app_param.fx_fade = fade ? 1 : 0;
    app_param.fx_chase = chase ? 1 : 0;
    app_param.fx_pos = (pos > 31) ? 0 : pos;
    if(auto_save) param_save();
}

// ===================== 추가한 Get 조회 함수 =====================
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

uint8_t param_get_fx_fade(void)
{
	return app_param.fx_fade;
}

uint8_t param_get_fx_chase(void)
{
	return app_param.fx_chase;
}

uint8_t param_get_fx_pos(void)
{
	return app_param.fx_pos;
}
