/*************************************************************************************************
 * @file       chase.c
 * @brief      순차 점등
 *
 *  학습 : CHASE_LEARN_MS 안에 한쪽 끝에서 반대쪽 끝까지 한 번 걸어가면 감지 순서대로 1, 2, 3 ...
 *  동작 : 감지한 기기에서 n 칸 떨어진 기기는 n × CHASE_STEP_MS 뒤에 켜진다.
 *  감지 프레임 데이터 : [0xC5, 원점 순번, 확인, 확인]   확인 = 순번 ^ 0x3C
 ************************************************************************************************/
#include "chase.h"
#include "settings.h"
#include "lamp.h"
#include "group.h"

#define WAVE_MARK   0xC5U

static uint8_t  learning, next_pos = 1, prev_det;
static uint32_t learn_t0;
static uint8_t  on_pending;
static uint32_t on_due;

static uint8_t my_pos(void) { return cfg.flags & FL_POS; }
static uint8_t active(void) { return (cfg.flags & FL_CHASE) && my_pos() != 0; }

static void claim(uint8_t pos)
{
    if (pos > FL_POS) return;                   /* 최대 31 대 */
    cfg.flags = (uint8_t)((cfg.flags & ~FL_POS) | pos);
    settings_save();
    if (next_pos <= pos) next_pos = (uint8_t)(pos + 1U);
    group_send_custom(SUB_CLAIM, pos, 1);
    lamp_seq_start(SEQ_ACK, 0);                 /* 번호를 받은 기기 표시 */
}

void chase_learn_begin(void)
{
    cfg.flags = (uint8_t)((cfg.flags | FL_CHASE) & ~FL_POS);     /* 전부 다시 학습 */
    settings_save();
    learning = 1;
    next_pos = 1;
    learn_t0 = NOW();
    prev_det = 1;                               /* 지금 감지 중이면 한 번 끊긴 뒤부터 */
    on_pending = 0;
    lamp_seq_start(SEQ_BOOT, 0);
}

void chase_disable(void)
{
    cfg.flags &= (uint8_t)~FL_CHASE;
    settings_save();
    learning = 0;
    on_pending = 0;
    lamp_seq_start(SEQ_BOOT, 0);
}

void chase_claim_from_group(uint8_t pos, uint8_t id)
{
    if (!learning || pos == 0U) return;
    if (next_pos <= pos) next_pos = (uint8_t)(pos + 1U);
    if (my_pos() == pos && group_my_id() > id) claim(next_pos); /* 번호 충돌 → ID 큰 쪽이 양보 */
}

uint32_t chase_motion_payload(void)
{
    uint32_t pos, chk;
    if (!active()) return 0;
    pos = my_pos();
    chk = pos ^ 0x3CU;
    return ((uint32_t)WAVE_MARK << 24) | (pos << 16) | (chk << 8) | chk;
}

void chase_motion_from_group(uint32_t data)
{
    uint32_t mark = data >> 24, org = (data >> 16) & 0xFFU, chk = (org ^ 0x3CU) & 0xFFU;

    if (mark == WAVE_MARK && (data & 0xFFFFU) == ((chk << 8) | chk) && active() && org != 0U) {
        uint32_t me = my_pos();
        uint32_t steps = org > me ? org - me : me - org;
        if (steps) {
            uint32_t due = NOW() + MS2US(steps * cfg_chase_ms);    /* V1.7.1 : 0x18/0x19/0x1A */
            if (!on_pending || (int32_t)(due - on_due) < 0) {
                on_due = due;
                on_pending = 1;
            }
            return;
        }
    }
    if (lamp_motion_allowed()) lamp_on_by_motion();     /* 순차 꺼짐 / 번호 없음 → 바로 */
}

void chase_task(void)
{
    if (on_pending && (int32_t)(NOW() - on_due) >= 0) {
        on_pending = 0;
        if (lamp_motion_allowed()) lamp_on_by_motion();
    }
    if (learning) {
        uint8_t det;
        if (ELAPSED(learn_t0, MS2US(CHASE_LEARN_MS))) { learning = 0; return; }
        det = lamp_motion_recent(1000);
        if (det && !prev_det && my_pos() == 0 && !lamp_seq_running()) claim(next_pos);
        prev_det = det;
    }
}
