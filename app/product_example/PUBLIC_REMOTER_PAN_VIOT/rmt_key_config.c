/****************************************************************************
 * @FILENAME:  rmt_key_config.c
 * @FUNCTION:  按键功能配置表（使用VIOT协议）- 精简版
 * @AUTHOR:
 * @DATE:      2025.11.06
 ****************************************************************************/
#include "rmt_key_config.h"
#include "key_process.h"
#include "app_viot_handler.h"

/* 精简的按键配置表 - 长按释放复用普通释放处理 */
#if(PRODUCT_SELECTION == RMT_PAN_77KEY)
const str_key_fun keys_func_table[] =
{
    {PAD_KEY1,   key_short_handler, {SOFT_KEY1}, key_release_handler, {SOFT_KEY1}, key_long_handler, {SOFT_KEY1}},
    {PAD_KEY2,   key_short_handler, {SOFT_KEY2}, key_release_handler, {SOFT_KEY2}, key_long_handler, {SOFT_KEY2}},
    {PAD_KEY3,   key_short_handler, {SOFT_KEY3}, key_release_handler, {SOFT_KEY3}, key_long_handler, {SOFT_KEY3}},
    {PAD_KEY4,   key_short_handler, {SOFT_KEY4}, key_release_handler, {SOFT_KEY4}, key_long_handler, {SOFT_KEY4}},
    {PAD_KEY5,   key_short_handler, {SOFT_KEY5}, key_release_handler, {SOFT_KEY5}, key_long_handler, {SOFT_KEY5}},
    {PAD_KEY6,   key_short_handler, {SOFT_KEY6}, key_release_handler, {SOFT_KEY6}, key_long_handler, {SOFT_KEY6}},
    {PAD_KEY7,   key_short_handler, {SOFT_KEY7}, key_release_handler, {SOFT_KEY7}, key_long_handler, {SOFT_KEY7}},
    {PAD_KEY8,   key_short_handler, {SOFT_KEY8}, key_release_handler, {SOFT_KEY8}, key_long_handler, {SOFT_KEY8}},
    {PAD_KEY9,   key_short_handler, {SOFT_KEY9}, key_release_handler, {SOFT_KEY9}, key_long_handler, {SOFT_KEY9}},
    {PAD_KEY10,  key_short_handler, {SOFT_KEY10}, key_release_handler, {SOFT_KEY10}, key_long_handler, {SOFT_KEY10}},
    {PAD_KEY11,  key_short_handler, {SOFT_KEY11}, key_release_handler, {SOFT_KEY11}, key_long_handler, {SOFT_KEY11}},
    {PAD_KEY12,  key_short_handler, {SOFT_KEY12}, key_release_handler, {SOFT_KEY12}, key_long_handler, {SOFT_KEY12}},
    {PAD_KEY13,  key_short_handler, {SOFT_KEY13}, key_release_handler, {SOFT_KEY13}, key_long_handler, {SOFT_KEY13}},
    {PAD_KEY14,  key_short_handler, {SOFT_KEY14}, key_release_handler, {SOFT_KEY14}, key_long_handler, {SOFT_KEY14}},
    {PAD_KEY15,  key_short_handler, {SOFT_KEY15}, key_release_handler, {SOFT_KEY15}, key_long_handler, {SOFT_KEY15}},
    {PAD_KEY16,  key_short_handler, {SOFT_KEY16}, key_release_handler, {SOFT_KEY16}, key_long_handler, {SOFT_KEY16}},
    {PAD_KEY17,  key_short_handler, {SOFT_KEY17}, key_release_handler, {SOFT_KEY17}, key_long_handler, {SOFT_KEY17}},
    {PAD_KEY18,  key_short_handler, {SOFT_KEY18}, key_release_handler, {SOFT_KEY18}, key_long_handler, {SOFT_KEY18}},
    {PAD_KEY19,  key_short_handler, {SOFT_KEY19}, key_release_handler, {SOFT_KEY19}, key_long_handler, {SOFT_KEY19}},
    {PAD_KEY20,  key_short_handler, {SOFT_KEY20}, key_release_handler, {SOFT_KEY20}, key_long_handler, {SOFT_KEY20}},
    {PAD_KEY21,  key_short_handler, {SOFT_KEY21}, key_release_handler, {SOFT_KEY21}, key_long_handler, {SOFT_KEY21}},
    {PAD_KEY22,  key_short_handler, {SOFT_KEY22}, key_release_handler, {SOFT_KEY22}, key_long_handler, {SOFT_KEY22}},
    {PAD_KEY23,  key_short_handler, {SOFT_KEY23}, key_release_handler, {SOFT_KEY23}, key_long_handler, {SOFT_KEY23}},
    {PAD_KEY24,  key_short_handler, {SOFT_KEY24}, key_release_handler, {SOFT_KEY24}, key_long_handler, {SOFT_KEY24}},
    {PAD_KEY25,  key_short_handler, {SOFT_KEY25}, key_release_handler, {SOFT_KEY25}, key_long_handler, {SOFT_KEY25}},
    {PAD_KEY26,  key_short_handler, {SOFT_KEY26}, key_release_handler, {SOFT_KEY26}, key_long_handler, {SOFT_KEY26}},
    {PAD_KEY27,  key_short_handler, {SOFT_KEY27}, key_release_handler, {SOFT_KEY27}, key_long_handler, {SOFT_KEY27}},
    {PAD_KEY28,  key_short_handler, {SOFT_KEY28}, key_release_handler, {SOFT_KEY28}, key_long_handler, {SOFT_KEY28}},
    {PAD_KEY29,  key_short_handler, {SOFT_KEY29}, key_release_handler, {SOFT_KEY29}, key_long_handler, {SOFT_KEY29}},
    {PAD_KEY30,  key_short_handler, {SOFT_KEY30}, key_release_handler, {SOFT_KEY30}, key_long_handler, {SOFT_KEY30}},
    {PAD_KEY31,  key_short_handler, {SOFT_KEY31}, key_release_handler, {SOFT_KEY31}, key_long_handler, {SOFT_KEY31}},
    {PAD_KEY32,  key_short_handler, {SOFT_KEY32}, key_release_handler, {SOFT_KEY32}, key_long_handler, {SOFT_KEY32}},
    {PAD_KEY33,  key_short_handler, {SOFT_KEY33}, key_release_handler, {SOFT_KEY33}, key_long_handler, {SOFT_KEY33}},
    {PAD_KEY34,  key_short_handler, {SOFT_KEY34}, key_release_handler, {SOFT_KEY34}, key_long_handler, {SOFT_KEY34}},
    {PAD_KEY35,  key_short_handler, {SOFT_KEY35}, key_release_handler, {SOFT_KEY35}, key_long_handler, {SOFT_KEY35}},
    {PAD_KEY36,  key_short_handler, {SOFT_KEY36}, key_release_handler, {SOFT_KEY36}, key_long_handler, {SOFT_KEY36}},
    {PAD_KEY37,  key_short_handler, {SOFT_KEY37}, key_release_handler, {SOFT_KEY37}, key_long_handler, {SOFT_KEY37}},
    {PAD_KEY38,  key_short_handler, {SOFT_KEY38}, key_release_handler, {SOFT_KEY38}, key_long_handler, {SOFT_KEY38}},
    {PAD_KEY39,  key_short_handler, {SOFT_KEY39}, key_release_handler, {SOFT_KEY39}, key_long_handler, {SOFT_KEY39}},
    {PAD_KEY40,  key_short_handler, {SOFT_KEY40}, key_release_handler, {SOFT_KEY40}, key_long_handler, {SOFT_KEY40}},
    {PAD_KEY41,  key_short_handler, {SOFT_KEY41}, key_release_handler, {SOFT_KEY41}, key_long_handler, {SOFT_KEY41}},
    {PAD_KEY42,  key_short_handler, {SOFT_KEY42}, key_release_handler, {SOFT_KEY42}, key_long_handler, {SOFT_KEY42}},
    {PAD_KEY43,  key_short_handler, {SOFT_KEY43}, key_release_handler, {SOFT_KEY43}, key_long_handler, {SOFT_KEY43}},
    {PAD_KEY44,  key_short_handler, {SOFT_KEY44}, key_release_handler, {SOFT_KEY44}, key_long_handler, {SOFT_KEY44}},
    {PAD_KEY45,  key_short_handler, {SOFT_KEY45}, key_release_handler, {SOFT_KEY45}, key_long_handler, {SOFT_KEY45}},
    {PAD_KEY46,  key_short_handler, {SOFT_KEY46}, key_release_handler, {SOFT_KEY46}, key_long_handler, {SOFT_KEY46}},
    {PAD_KEY47,  key_short_handler, {SOFT_KEY47}, key_release_handler, {SOFT_KEY47}, key_long_handler, {SOFT_KEY47}},
    {PAD_KEY48,  key_short_handler, {SOFT_KEY48}, key_release_handler, {SOFT_KEY48}, key_long_handler, {SOFT_KEY48}},
    {PAD_KEY49,  key_short_handler, {SOFT_KEY49}, key_release_handler, {SOFT_KEY49}, key_long_handler, {SOFT_KEY49}},
    {PAD_KEY50,  key_short_handler, {SOFT_KEY50}, key_release_handler, {SOFT_KEY50}, key_long_handler, {SOFT_KEY50}},
    {PAD_KEY51,  key_short_handler, {SOFT_KEY51}, key_release_handler, {SOFT_KEY51}, key_long_handler, {SOFT_KEY51}},
    {PAD_KEY52,  key_short_handler, {SOFT_KEY52}, key_release_handler, {SOFT_KEY52}, key_long_handler, {SOFT_KEY52}},
    {PAD_KEY53,  key_short_handler, {SOFT_KEY53}, key_release_handler, {SOFT_KEY53}, key_long_handler, {SOFT_KEY53}},
    {PAD_KEY54,  key_short_handler, {SOFT_KEY54}, key_release_handler, {SOFT_KEY54}, key_long_handler, {SOFT_KEY54}},
    {PAD_KEY55,  key_short_handler, {SOFT_KEY55}, key_release_handler, {SOFT_KEY55}, key_long_handler, {SOFT_KEY55}},
    {PAD_KEY56,  key_short_handler, {SOFT_KEY56}, key_release_handler, {SOFT_KEY56}, key_long_handler, {SOFT_KEY56}},
    {PAD_KEY57,  key_short_handler, {SOFT_KEY57}, key_release_handler, {SOFT_KEY57}, key_long_handler, {SOFT_KEY57}},
    {PAD_KEY58,  key_short_handler, {SOFT_KEY58}, key_release_handler, {SOFT_KEY58}, key_long_handler, {SOFT_KEY58}},
    {PAD_KEY59,  key_short_handler, {SOFT_KEY59}, key_release_handler, {SOFT_KEY59}, key_long_handler, {SOFT_KEY59}},
    {PAD_KEY60,  key_short_handler, {SOFT_KEY60}, key_release_handler, {SOFT_KEY60}, key_long_handler, {SOFT_KEY60}},
    {PAD_KEY61,  key_short_handler, {SOFT_KEY61}, key_release_handler, {SOFT_KEY61}, key_long_handler, {SOFT_KEY61}},
    {PAD_KEY62,  key_short_handler, {SOFT_KEY62}, key_release_handler, {SOFT_KEY62}, key_long_handler, {SOFT_KEY62}},
    {PAD_KEY63,  key_short_handler, {SOFT_KEY63}, key_release_handler, {SOFT_KEY63}, key_long_handler, {SOFT_KEY63}},
    {PAD_KEY64,  key_short_handler, {SOFT_KEY64}, key_release_handler, {SOFT_KEY64}, key_long_handler, {SOFT_KEY64}},
    {PAD_KEY65,  key_short_handler, {SOFT_KEY65}, key_release_handler, {SOFT_KEY65}, key_long_handler, {SOFT_KEY65}},
    {PAD_KEY66,  key_short_handler, {SOFT_KEY66}, key_release_handler, {SOFT_KEY66}, key_long_handler, {SOFT_KEY66}},
    {PAD_KEY67,  key_short_handler, {SOFT_KEY67}, key_release_handler, {SOFT_KEY67}, key_long_handler, {SOFT_KEY67}},
    {PAD_KEY68,  key_short_handler, {SOFT_KEY68}, key_release_handler, {SOFT_KEY68}, key_long_handler, {SOFT_KEY68}},
    {PAD_KEY69,  key_short_handler, {SOFT_KEY69}, key_release_handler, {SOFT_KEY69}, key_long_handler, {SOFT_KEY69}},
    {PAD_KEY70,  key_short_handler, {SOFT_KEY70}, key_release_handler, {SOFT_KEY70}, key_long_handler, {SOFT_KEY70}},
    {PAD_KEY71,  key_short_handler, {SOFT_KEY71}, key_release_handler, {SOFT_KEY71}, key_long_handler, {SOFT_KEY71}},
    {PAD_KEY72,  key_short_handler, {SOFT_KEY72}, key_release_handler, {SOFT_KEY72}, key_long_handler, {SOFT_KEY72}},
    {PAD_KEY73,  key_short_handler, {SOFT_KEY73}, key_release_handler, {SOFT_KEY73}, key_long_handler, {SOFT_KEY73}},
    {PAD_KEY74,  key_short_handler, {SOFT_KEY74}, key_release_handler, {SOFT_KEY74}, key_long_handler, {SOFT_KEY74}},
    {PAD_KEY75,  key_short_handler, {SOFT_KEY75}, key_release_handler, {SOFT_KEY75}, key_long_handler, {SOFT_KEY75}},
    {PAD_KEY76,  key_short_handler, {SOFT_KEY76}, key_release_handler, {SOFT_KEY76}, key_long_handler, {SOFT_KEY76}},
    {PAD_KEY77,  key_short_handler, {SOFT_KEY77}, key_release_handler, {SOFT_KEY77}, key_long_handler, {SOFT_KEY77}},
};
#elif(PRODUCT_SELECTION == RMT_PAN_44KEY)
const str_key_fun keys_func_table[] =
{
    //第1行
    {PAD_KEY35,  key_short_handler, {0x29}, key_release_handler, {0x29}, key_long_handler, {0x29}},
    {PAD_KEY36,  key_short_handler, {0x24}, key_release_handler, {0x24}, key_long_handler, {0x24}},
    {PAD_KEY37,  key_short_handler, {0x1E}, key_release_handler, {0x1E}, key_long_handler, {0x1E}},
    {PAD_KEY38,  key_short_handler, {0x17}, key_release_handler, {0x17}, key_long_handler, {0x17}},

    //第2行
    {PAD_KEY29,  key_short_handler, {0x2A}, key_release_handler, {0x2A}, key_long_handler, {0x2A}},
    {PAD_KEY30,  key_short_handler, {0x25}, key_release_handler, {0x25}, key_long_handler, {0x25}},
    {PAD_KEY31,  key_short_handler, {0x1F}, key_release_handler, {0x1F}, key_long_handler, {0x1F}},
    {PAD_KEY32,  key_short_handler, {0x18}, key_release_handler, {0x18}, key_long_handler, {0x18}},

    //第3行
    {PAD_KEY22,  key_short_handler, {0x2B}, key_release_handler, {0x2B}, key_long_handler, {0x2B}},
    {PAD_KEY23,  key_short_handler, {0x26}, key_release_handler, {0x26}, key_long_handler, {0x26}},
    {PAD_KEY24,  key_short_handler, {0x20}, key_release_handler, {0x20}, key_long_handler, {0x20}},
    {PAD_KEY25,  key_short_handler, {0x19}, key_release_handler, {0x19}, key_long_handler, {0x19}},

    //第4行
    {PAD_KEY45,  key_short_handler, {0x2C}, key_release_handler, {0x2C}, key_long_handler, {0x2C}},
    {PAD_KEY49,  key_short_handler, {0x27}, key_release_handler, {0x27}, key_long_handler, {0x27}},
    {PAD_KEY52,  key_short_handler, {0x21}, key_release_handler, {0x21}, key_long_handler, {0x21}},
    {PAD_KEY54,  key_short_handler, {0x1A}, key_release_handler, {0x1A}, key_long_handler, {0x1A}},

    //第5行
    {PAD_KEY34,  key_short_handler, {0x33}, key_release_handler, {0x33}, key_long_handler, {0x33}},
    {PAD_KEY27,  key_short_handler, {0x35}, key_release_handler, {0x35}, key_long_handler, {0x35}},
    {PAD_KEY40,  key_short_handler, {0x30}, key_release_handler, {0x30}, key_long_handler, {0x30}},
    {PAD_KEY28,  key_short_handler, {0x2E}, key_release_handler, {0x2E}, key_long_handler, {0x2E}},

    //第6行
    {PAD_KEY42,  key_short_handler, {0x1D}, key_release_handler, {0x1D}, key_long_handler, {0x1D}},
    {PAD_KEY41,  key_short_handler, {0x23}, key_release_handler, {0x23}, key_long_handler, {0x23}},
    {PAD_KEY21,  key_short_handler, {0x2F}, key_release_handler, {0x2F}, key_long_handler, {0x2F}},
    {PAD_KEY20,  key_short_handler, {0x32}, key_release_handler, {0x32}, key_long_handler, {0x32}},

    //第7行
    {PAD_KEY46,  key_short_handler, {0x1C}, key_release_handler, {0x1C}, key_long_handler, {0x1C}},
    {PAD_KEY50,  key_short_handler, {0x14}, key_release_handler, {0x14}, key_long_handler, {0x14}},
    {PAD_KEY43,  key_short_handler, {0x16}, key_release_handler, {0x16}, key_long_handler, {0x16}},
    {PAD_KEY47,  key_short_handler, {0x15}, key_release_handler, {0x15}, key_long_handler, {0x15}},

    //第8行
    {PAD_KEY5,   key_short_handler, {0x2D}, key_release_handler, {0x2D}, key_long_handler, {0x2D}},
    {PAD_KEY6,   key_short_handler, {0x28}, key_release_handler, {0x28}, key_long_handler, {0x28}},
    {PAD_KEY7,   key_short_handler, {0x22}, key_release_handler, {0x22}, key_long_handler, {0x22}},
    {PAD_KEY8,   key_short_handler, {0x1B}, key_release_handler, {0x1B}, key_long_handler, {0x1B}},

    //第9行
    {PAD_KEY4,   key_short_handler, {0x31}, key_release_handler, {0x31}, key_long_handler, {0x31}},
    {PAD_KEY2,   key_short_handler, {0x36}, key_release_handler, {0x36}, key_long_handler, {0x36}},
    {PAD_KEY3,   key_short_handler, {0x34}, key_release_handler, {0x34}, key_long_handler, {0x34}},
    {PAD_KEY10,  key_short_handler, {0x37}, key_release_handler, {0x37}, key_long_handler, {0x37}},

    //第10行
    {PAD_KEY71,  key_short_handler, {0x49}, key_release_handler, {0x49}, key_long_handler, {0x49}},
    {PAD_KEY73,  key_short_handler, {0x47}, key_release_handler, {0x47}, key_long_handler, {0x47}},
    {PAD_KEY72,  key_short_handler, {0x48}, key_release_handler, {0x48}, key_long_handler, {0x48}},
    {PAD_KEY70,  key_short_handler, {0x4A}, key_release_handler, {0x4A}, key_long_handler, {0x4A}},

    //第11行
    {PAD_KEY74,  key_short_handler, {0x46}, key_release_handler, {0x46}, key_long_handler, {0x46}},
    {PAD_KEY69,  key_short_handler, {0x4B}, key_release_handler, {0x4B}, key_long_handler, {0x4B}},
    {PAD_KEY77,  key_short_handler, {0x4C}, key_release_handler, {0x4C}, key_long_handler, {0x4C}},
    {PAD_KEY67,  key_short_handler, {0x4D}, key_release_handler, {0x4D}, key_long_handler, {0x4D}},
};
#endif

/* 自动计算实际配置的按键数量 */
const uint8_t KEYS_FUNCTION_NUM = sizeof(keys_func_table) / sizeof(str_key_fun);
