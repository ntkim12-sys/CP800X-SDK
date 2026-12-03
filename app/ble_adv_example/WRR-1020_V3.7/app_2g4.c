#include "app_2g4.h"

#define MAX_HISTORY_NUM    48    // 最多保存最近48条数据（原20条在多灯雷达刷新下不到3s就被挤掉）
#define DATA_TTL_MS        3000  // 数据存活时间 3 秒（超时自动删）
#define DEDUP_TYPE_BIT(ev) ((uint8_t)(1u << ((ev) & 0x07)))   // 事件类型0~7 -> bit0~bit7

// 防重队列
history_item_t data_history[MAX_HISTORY_NUM];
uint8_t q_head = 0;
uint8_t q_tail = 0;
uint8_t q_cnt  = 0;

// 去重映射：id 0~255，每个 bit 表示一种事件类型，O(1) 按 (事件类型, ID) 查重
uint8_t id_map[256] = {0};

// BLE广播数据缓冲区定义
uint8_t adv_tx_data_buf[MAX_RF_LENGTH] = {
    // BLE广播头部 (ADV Header)
	0x00,0x00,0x42, 0x25,                              // 0x42: ADV类型标识; 0x25: 保留字段、TX/RX地址标识、长度=6(设备地址)+载荷长度
    
    // 发送设备地址 (Advertising Device Address)
    0x11, 0x22, 0x33, 0x44, 0x55, 0x66,      // 设备MAC地址，小端格式（最低有效字节在前）
    
    // 广播数据载荷 (Advertising Data Payload)
    0x02, 0x01, 0x06,                        // 0x02: 长度; 0x01: 标志类型; 0x06: LE通用可发现模式和BR/EDR不支持

    // 自定义数据
    0x1B, 0x03, 0x00, 0x01       // 0x1B: 长度; 0x03: 自定义数据类型; 后续字节为自定义数据内容
};

// bugger广播数据缓冲区定义
uint8_t adv_tx_bugger_buf[MAX_RF_LENGTH] = {
    // BLE广播头部 (ADV Header)
	0x00,0x00,0x42, 0x25,                              // 0x42: ADV类型标识; 0x25: 保留字段、TX/RX地址标识、长度=6(设备地址)+载荷长度
    
    // 发送设备地址 (Advertising Device Address)
    0x11, 0x22, 0x33, 0x44, 0x55, 0x66,      // 设备MAC地址，小端格式（最低有效字节在前）
    
    // 广播数据载荷 (Advertising Data Payload)
    0x02, 0x01, 0x06,                        // 0x02: 长度; 0x01: 标志类型; 0x06: LE通用可发现模式和BR/EDR不支持

    // 自定义数据
    0x1B, 0x03, 0x00, 0x01       // 0x1B: 长度; 0x03: 自定义数据类型; 后续字节为自定义数据内容
};

uint8_t adv_tx_sync_data[MAX_RF_LENGTH] = {
    // BLE广播头部 (ADV Header)
	0x00,0x00,0x42, 0x25,                              // 0x42: ADV类型标识; 0x25: 保留字段、TX/RX地址标识、长度=6(设备地址)+载荷长度
    
    // 发送设备地址 (Advertising Device Address)
    0x11, 0x22, 0x33, 0x44, 0x55, 0x66,      // 设备MAC地址，小端格式（最低有效字节在前）
    
    // 广播数据载荷 (Advertising Data Payload)
    0x02, 0x01, 0x06,                        // 0x02: 长度; 0x01: 标志类型; 0x06: LE通用可发现模式和BR/EDR不支持

    // 自定义数据
    0x1B, 0x03, 0x00, 0x01       // 0x1B: 长度; 0x03: 自定义数据类型; 后续字节为自定义数据内容
};

// 红外转发专用发送缓冲：与雷达广播缓冲分开，避免雷达触发时互相覆盖
uint8_t adv_tx_buf_ir[MAX_RF_LENGTH] = {
	0x00,0x00,0x42, 0x25,                     // BLE广播头部 (ADV Header)
	0x11, 0x22, 0x33, 0x44, 0x55, 0x66,       // 设备MAC地址，小端格式
	0x02, 0x01, 0x06,                         // 广播数据载荷
	0x1B, 0x03, 0x00, 0x01                    // 自定义数据（15/16/17由发送前填充）
};

rf_2g4_param_t rf_cfg = {
   
	.channel = RF_2G4_CHANNEL,           // 设置RF通道
	.phy_mode = RF_RATE_1M,              // 设置PHY模式为1M
	.preamble_len = 1,                   // 设置前导码长度
	.access_code = { 0xD6, 0xBE, 0x89, 0x8E },  // 设置同步字
//		.access_code = { 0x11, 0x22, 0x33, 0x44 }, //用于测试时，可以修改同步字
	.access_len = 4,                     // 设置同步字长度

	.white_en =1,                       // 关闭白化处理
	.white_init = 0x53,                    // 白化初始值

	.crc_en = 1,                         // 关闭CRC校验
	.crc_len = 3,                        // CRC长度为3字节
	.crc_init = 0x555555,                // CRC初始值
	.crc_poly = 0x100065b,               // CRC多项式

	// 以下配置用户基本不用改动
	.rx_timeout = 20*1000,               // 接收超时时间设置为20ms
	.fifo_len   = MAX_RF_LENGTH,         // FIFO长度设置为最大RF长度
	
	// 私有2.4g协议一般采用固定长度，该处屏蔽
	//.auto_len_size = 8,                  // 自动长度字段大小
	//.auto_len_pre_size = 8,              // 自动长度前缀大小
	//.auto_max_allow_rx_bits = MAX_RF_LENGTH * 8  // 允许接收的最大比特数

};

uint8_t adv_tx_data_len =39;                // 广播发送数据长度
uint8_t adv_rx_data_buf[MAX_RF_LENGTH];     // 广播接收数据缓冲区

/**
 * @brief 2.4G射频接收处理函数
 * @param rx_data 接收到的数据指针
 * @param rx_len 接收到的数据长度
 * @return 无
 * @note __RAM_CODE_SECTION表示函数运行在RAM代码区，提高执行效率
 */
__RAM_CODE_SECTION void rf_2g4_rx_handler(uint8_t *rx_data ,uint8_t rx_len)
{
#if 0
	log_printf("rf rx data recv: ");
	for(int i=0;i<39;i++)
	{
		log_printf("%x ",rx_data[i]);
	}
	log_printf("\n RSSI:%d \n",rf_get_rssi());
#endif
//	if (param_get_radar_sensitivity() == PARAM_DETECTION_RANGE_LEVEL1)
//	{
//		log_printf("rf rx data recv: ");
//		for(int i=0;i<39;i++)
//		{
//			log_printf("%x ",rx_data[i]);
//		}
//	}

	memcpy(adv_rx_data_buf,rx_data,39);
	// 整帧关键字段随事件一起快照给主循环，主循环不再回读共享接收缓冲
	event_send_ble(rx_data[15], rx_data[17], rx_data[16],
	               ((uint32_t)rx_data[18] << 24) | ((uint32_t)rx_data[19] << 16) |
	               ((uint32_t)rx_data[20] << 8)  |  (uint32_t)rx_data[21],
	               rx_data[22]);
}

/**
 * @brief 2.4G私有协议接收测试函数
 * @param 无
 * @return 无
 * @note 此函数配置并初始化RF参数，然后进入接收循环
 */
void rf_private_2g4_rx_test(void)
{
	uint64_t t_loop = 0;	
	rf_2g4_param_t tmp_rf_cfg = {
        
		.channel = RF_2G4_CHANNEL,           // 设置RF通道
        .phy_mode = RF_RATE_1M,              // 设置PHY模式为1M
        .preamble_len = 1,                   // 设置前导码长度
        .access_code = { 0xD6, 0xBE, 0x89, 0x8E },  // 设置同步字
//		.access_code = { 0x33, 0x33, 0x33, 0x33 }, //用于测试时，可以修改同步字
        .access_len = 4,                     // 设置同步字长度

        .white_en = 1,                       // 关闭白化处理
        .white_init = 37,                    // 白化初始值

        .crc_en = 1,                         // 启用CRC校验
        .crc_len = 3,                        // CRC长度为3字节
        .crc_init = 0x555555,                // CRC初始值
        .crc_poly = 0x100065b,               // CRC多项式

        // 以下配置用户基本不用改动
		.rx_timeout = 20*1000,               // 接收超时时间设置为20ms
        .fifo_len   = MAX_RF_LENGTH,         // FIFO长度设置为最大RF长度
		
		// 私有2.4g协议一般采用固定长度，该处屏蔽
		//.auto_len_size = 8,                  // 自动长度字段大小
		//.auto_len_pre_size = 8,              // 自动长度前缀大小
        //.auto_max_allow_rx_bits = MAX_RF_LENGTH * 8  // 允许接收的最大比特数

    };
	uint16_t rf_channel = tmp_rf_cfg.channel;  // 保存RF通道
	rf_private_2g4_init(&tmp_rf_cfg);          // 初始化私有2.4G协议

	rf_2g4_set_tx_power(0);                    // 设置发射功率为0db
	
	rf_private_2g4_rx_data(rf_2g4_rx_data_buf,39,rf_channel);  // 配置接收数据

	while(1)
	{
		WDT_FEED();                            // 喂看门狗
		hal_clock_time_run();                  // 运行时钟
		if (hal_clock_time_exceed(t_loop, 500 * 1000))  // 每500ms执行一次
		{
			t_loop = hal_clock_get_system_tick();  // 更新时间戳
			log_printf("rx loop\n");            // 打印接收循环信息
		}
		rf_private2g4_rx_start(rf_channel);    // 开始接收数据


	}
	
}

void app_rf_2g4_init(void)
{
	uint8_t* MAC_ADDR = (uint8_t*)(MAC_ADDR_BASE);
    if(MAC_ADDR != NULL)
    {
        // 一行memcpy替代6行赋值，简洁
        memcpy(&adv_tx_data_buf[4], MAC_ADDR, 6);
		memcpy(&adv_tx_bugger_buf[4], MAC_ADDR, 6);
		memcpy(&adv_tx_buf_ir[4], MAC_ADDR, 6);
    }
	rf_private_2g4_init(&rf_cfg);          // 初始化私有2.4G协议
	rf_2g4_set_tx_power(10);                   // 设置发射功率为10db
	rf_private_2g4_rx_data(rf_2g4_rx_data_buf,39,rf_cfg.channel);  // 配置接收数据
}

/**
 * @brief 2.4G转发队列新数据创建和发送
 * @param 无
 * @return 无
 * @note 主要在自身设备雷达触发之后，转发消息使用
 */
void rf_2g4_creatAndSend_data(void)
{
	//static uint32_t create_time = 0;		// 纪律上一次发送消息的时间节点
	
	//if (hal_clock_time_exceed(create_time, CREATE_ID_SEPARATED_MS * 1000))		// 每次主动发送数据的时间间隔大于CREATE_ID_SEPARATED_MS
	//{
		//create_time = hal_clock_get_system_tick();
		uint8_t id = create_unique_id();
		add_data_id(EVENT_RADAR, id);
		
		adv_tx_data_buf[15] = param_get_group();
		adv_tx_data_buf[16] = id;
		adv_tx_data_buf[17] = EVENT_RADAR;
		
//		hal_clock_time_run();
//		uint32_t c_tick1 = hal_clock_get_system_tick();
		rf_private_2g4_tx_data(adv_tx_data_buf,39, rf_cfg.channel);  // 发送数据
//		hal_clock_time_run();
//		uint32_t c_tick2 = hal_clock_get_system_tick();
//		log_printf("c_tick2 - c_tick1:%d\n", c_tick2 - c_tick1);
		//log_printf("create_id:%d\n", id);
	//}
}

/**
 * @brief 2.4G转发数据（雷达帧/同步帧，使用雷达发送缓冲）
 * @param group 组号
 * @param ev 帧内事件类型
 * @param id 数据ID
 * @param payload 载荷
 * @return uint8_t 非0 已转发（值为帧类型，需要重发）  0 不转发
 * @note 帧内容由事件快照传入，不再回读共享接收缓冲
 */
uint8_t rf_2g4_reward_data(uint8_t group, uint8_t ev, uint8_t id, uint32_t payload)
{
	if (group == 0xff)// 废包，不转发
	{
		return 0;
	}

	if (is_data_id_exist(ev, id))		//查询 (事件类型,ID) 是否存在，是否需要转发
	{
		return 0;
	}
	add_data_id(ev, id);

	adv_tx_data_buf[15] = group;
	adv_tx_data_buf[16] = id;
	adv_tx_data_buf[17] = ev;
	adv_tx_data_buf[18] = (payload >> 24) & 0xFF;
	adv_tx_data_buf[19] = (payload >> 16) & 0xFF;
	adv_tx_data_buf[20] = (payload >> 8) & 0xFF;
	adv_tx_data_buf[21] = (payload) & 0xFF;
	adv_tx_data_buf[22] = 0;

	rf_2g4_send_data();
	return ev;
}

/**
 * @brief 2.4G红外转发数据（独立发送缓冲，与雷达广播隔离）
 * @param group 组号
 * @param id 数据ID
 * @param ircode 红外码值
 * @param press_status 按键状态
 * @return uint8_t 1 已转发需要重发  0 重复帧不转发
 * @note 使用 adv_tx_buf_ir，雷达触发不会覆盖该帧
 */
uint8_t rf_2g4_reward_data_ir(uint8_t group, uint8_t id, uint32_t ircode, uint8_t press_status)
{
	if (group == 0xff)// 废包，不转发
	{
		return 0;
	}

	if (is_data_id_exist(EVENT_IR, id))		//查询 (事件类型,ID) 是否存在，是否需要转发
	{
		return 0;
	}
	add_data_id(EVENT_IR, id);

	adv_tx_buf_ir[15] = group;
	adv_tx_buf_ir[16] = id;
	adv_tx_buf_ir[17] = EVENT_IR;
	adv_tx_buf_ir[18] = (ircode >> 24) & 0xFF;
	adv_tx_buf_ir[19] = (ircode >> 16) & 0xFF;
	adv_tx_buf_ir[20] = (ircode >> 8) & 0xFF;
	adv_tx_buf_ir[21] = (ircode) & 0xFF;
	adv_tx_buf_ir[22] = press_status;

	rf_2g4_send_data_ir();
	return 1;
}

/**
 * @brief 2.4G消息发送
 * @param 无
 * @return 无
 * @note 发送消息，主要用于转发接收到的数据
 */
void rf_2g4_send_data(void)
{
	rf_private_2g4_tx_data(adv_tx_data_buf,39, rf_cfg.channel);  // 发送数据
}

/**
 * @brief 2.4G红外帧发送（独立缓冲）
 * @param 无
 * @return 无
 * @note 发送 adv_tx_buf_ir 中的红外转发帧
 */
void rf_2g4_send_data_ir(void)
{
	rf_private_2g4_tx_data(adv_tx_buf_ir,39, rf_cfg.channel);  // 发送数据
}

/**
 * @brief 2.4G消息发送废包
 * @param 无
 * @return 无
 * @note 发送废包用于激活蓝牙，解决蓝牙接收会死的问题
 */
void rf_2g4_send_bugger(void)
{
	adv_tx_bugger_buf[15] = 0xff;
	rf_private_2g4_tx_data(adv_tx_bugger_buf,39, rf_cfg.channel);  // 发送数据
}

/**
 * @brief 2g4发送红外信息
 * @param 无
 * @return 无
 * @note 发送消息，主要用于转发接收到的数据
 */
void rf_2g4_send_ir(uint32_t ir_code, uint8_t press_status)
{
	uint8_t id = create_unique_id();
	add_data_id(EVENT_IR, id);
	adv_tx_buf_ir[15] = param_get_group();
	adv_tx_buf_ir[16] = id;
	adv_tx_buf_ir[17] = EVENT_IR;
	adv_tx_buf_ir[18] = (ir_code >> 24) & 0xFF;
	adv_tx_buf_ir[19] = (ir_code >> 16) & 0xFF;
	adv_tx_buf_ir[20] = (ir_code >> 8) & 0xFF;
	adv_tx_buf_ir[21] = (ir_code) & 0xFF;
	adv_tx_buf_ir[22] = press_status;
	rf_private_2g4_tx_data(adv_tx_buf_ir,39, rf_cfg.channel);  // 发送数据
}

/**
 * @brief 2.4G消息接收
 * @param 无
 * @return 无
 * @note 接收数据
 */
void rf_2g4_recv_data(void)
{
	rf_private2g4_rx_start(rf_cfg.channel);
}

/**
 * @brief 2.4G主函数调用接口
 * @param 无
 * @return 无
 * @note 循环接收数据以及清理超时数据
 */
void rf_2g4_process(void)
{
	rf_2g4_recv_data();
	clean_expired_data_id();
}

/**
 * @brief 消息队列数据是否存在判定函数
 * @param ev 帧内事件类型（去重键第一维）
 * @param id 数据ID（去重键第二维）
 * @return uint8_t 1已存在(不转发)	0不存在(需转发)
 * @note 按 (事件类型, ID) 去重：雷达帧和遥控帧即使ID相同也不会互相误判
 */
uint8_t is_data_id_exist(uint8_t ev, uint8_t id)
{
    return (id_map[id] & DEDUP_TYPE_BIT(ev)) ? 1 : 0;
}

/**
 * @brief 添加数据
 * @param ev 帧内事件类型（去重键第一维）
 * @param id 数据ID（去重键第二维）
 * @return 无
 * @note 在队列中的空余地加入数据；淘汰最旧条目时同步清掉它的去重位
 */
void add_data_id(uint8_t ev, uint8_t id)
{
    if(queue_is_full())
    {
        queue_pop_oldest();         // 淘汰最旧ID，queue_pop_oldest 内部已清对应去重位
    }
    history_item_t new_item = {
        .data_id = id,
        .ev = ev,
        .timestamp = hal_clock_get_system_tick(),
        .valid = 1
    };
    queue_push(new_item);
    id_map[id] |= DEDUP_TYPE_BIT(ev);   // 标记 (事件类型,ID) 已存在
}

/**
 * @brief 清除超时数据
 * @param 无
 * @return 无
 * @note 队列按入队顺序，时间戳单调递增，超时条目一定在队头，从队头逐个弹出即可
 */
void clean_expired_data_id(void)
{
    uint32_t now = hal_clock_get_system_tick();

    while (q_cnt > 0)
    {
        if ((now - data_history[q_head].timestamp) > DATA_TTL_MS * 1000)
        {
            queue_pop_oldest();     // 内部会清掉该条目的去重位
        }
        else
        {
            break;
        }
    }
}

/**
 * @brief 获取一个未使用的id
 * @param 无
 * @return 无
 * @note 遍历数组以得到一个未使用的id
 */
uint8_t create_unique_id(void)
{
    // 从 1~255 遍历，找一个不在队列里的ID
    for (uint8_t id = 1; id < 255; id++) {
        if (id_map[id] == 0) { 
            return id;  // 找到 → 直接用
        }
    }

    // 满了 → 返回 0（表示满了，你可以选择丢弃或覆盖最旧）
    return 0;
}

static inline uint8_t queue_is_full(void)
{
    return q_cnt >= MAX_HISTORY_NUM;
}

static inline void queue_pop_oldest(void)
{
    // 弹出最旧一条（队头），同时清掉它的去重位
    if (q_cnt == 0)
    {
        return;
    }
    id_map[data_history[q_head].data_id] &= (uint8_t)~DEDUP_TYPE_BIT(data_history[q_head].ev);
    data_history[q_head].valid = 0;
    q_head = (q_head + 1) % MAX_HISTORY_NUM;
    q_cnt--;
}

static inline void queue_push(history_item_t item)
{
    // 满则先淘汰最旧
    if(queue_is_full())
    {
        queue_pop_oldest();
    }
    data_history[q_tail] = item;
    data_history[q_tail].valid = 1;
    q_tail = (q_tail + 1) % MAX_HISTORY_NUM;
    q_cnt++;
}

void rf_2g4_sync(void)
{
	rf_private_2g4_tx_data(adv_tx_sync_data, 39, rf_cfg.channel);  // 发送数据
}

void rf_2g4_sync_init(uint32_t data)
{
	uint8_t id = create_unique_id();
	add_data_id(EVENT_BLE_SYNC, id);
	adv_tx_sync_data[15] = param_get_group();
	adv_tx_sync_data[16] = id;
	adv_tx_sync_data[17] = EVENT_BLE_SYNC;
	adv_tx_sync_data[18] = (data >> 24) & 0xFF;
	adv_tx_sync_data[19] = (data >> 16) & 0xFF;
	adv_tx_sync_data[20] = (data >> 8) & 0xFF;
	adv_tx_sync_data[21] = (data) & 0xFF;
	rf_private_2g4_tx_data(adv_tx_sync_data, 39, rf_cfg.channel);  // 发送数据
}

uint8_t rf_2g4_get_group(void)
{
	return adv_rx_data_buf[15];
}
