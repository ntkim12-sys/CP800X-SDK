/*************************************************************************************************
 * @file       ir_receiver.c
 * @brief      적외선 수신 (NEC)
 ************************************************************************************************/
#include "ir_receiver.h"

#define PRESS_Q     4

static void (*gap_cb)(void);

static volatile uint32_t last_edge;
static uint32_t data;
static uint8_t  bits, receiving;
static volatile uint8_t  foreign;       /* 마지막 프레임이 타사 리모컨 */
static volatile uint32_t rejected;

static ir_press_t       press_q[PRESS_Q];
static volatile uint8_t press_wr, press_rd;

__RAM_CODE_SECTION uint32_t ir_now(void) { return REG_RD(0x42000104); }

uint32_t ir_last_edge(void) { return last_edge; }

__RAM_CODE_SECTION static void frame_done(uint32_t code, uint32_t now)
{
    uint8_t cmd = (uint8_t)(code >> 16), inv = (uint8_t)(code >> 24), nx;

    if ((uint8_t)(cmd ^ inv) != 0xFF) return;
    if ((code & 0xFFFFU) != IR_ADDR_CODE || cmd > 0x1F) {   /* 타사 리모컨 : 버리고 누름 판정도 끝냄 */
        foreign = 1;
        rejected = code;
        return;
    }
    foreign = 0;
    nx = (uint8_t)((press_wr + 1U) % PRESS_Q);
    if (nx == press_rd) return;
    press_q[press_wr].code = code;
    press_q[press_wr].t0 = now;
    press_wr = nx;
}

/* 하강 엣지마다 */
__RAM_CODE_SECTION void ir_isr(void)
{
    uint32_t now = ir_now();
    uint32_t gap = now - last_edge;
    last_edge = now;

    if (!receiving) {
        if (gap >= NEC_REPEAT_MIN && gap <= NEC_REPEAT_MAX) return;     /* 리피트 */
        if (gap >= NEC_LEAD_MIN && gap <= NEC_LEAD_MAX) {
            receiving = 1;
            bits = 0;
            data = 0;
        }
        if (gap_cb) gap_cb();
        return;
    }
    if (gap >= NEC_LOGIC1_MIN && gap <= NEC_LOGIC1_MAX) {
        data |= 1UL << bits;                                            /* 하위 비트부터 */
    } else if (!(gap >= NEC_LOGIC0_MIN && gap <= NEC_LOGIC0_MAX)) {
        receiving = 0;
        return;
    }
    if (++bits >= 32) {
        receiving = 0;
        frame_done(data, now);
    }
}

void ir_init(void (*gap_callback)(void))
{
    gap_cb = gap_callback;
    gpio_set_input(IR_RECEIVER_PIN, GPIO_MODE_IN_PULL_UP);
    gpio_interrupt_config(IR_RECEIVER_PIN, GPIO_IT_FALLING);
    log_printf("IR Receiver Init\n");
}

uint8_t ir_take_press(ir_press_t *p)
{
    if (press_rd == press_wr) return 0;
    *p = press_q[press_rd];
    press_rd = (uint8_t)((press_rd + 1U) % PRESS_Q);
    return 1;
}

uint8_t ir_key_held(void)
{
    uint32_t edge = last_edge;          /* 타이머보다 먼저 읽어야 함 (사이에 인터럽트가 와도 음수가 안 됨) */
    return !foreign && (uint32_t)(ir_now() - edge) < IR_RELEASE_US;
}

void ir_log_task(void)
{
    uint32_t r = rejected;
    if (r) {
        rejected = 0;
        log_printf("IR ignore:%x\n", r);
    }
}
