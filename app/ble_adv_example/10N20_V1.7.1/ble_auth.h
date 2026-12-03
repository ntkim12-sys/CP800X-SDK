/*************************************************************************************************
 * @file       ble_auth.h
 * @brief      BLE 규격 v1 인증 : SHA-256 / HMAC-SHA256 (짧은 입력 전용)
 *
 *  ble_app/PROTOCOL_v1_draft.md 의 입력은 모두 55 B 이하라서 블록 하나로 끝나는 경우만 구현.
 ************************************************************************************************/
#ifndef __BLE_AUTH_H__
#define __BLE_AUTH_H__

#include <stdint.h>

#define AUTH_KEY_LEN        16U
#define AUTH_MSG_MAX        55U
#define AUTH_DOMAIN_CMD     0x01U
#define AUTH_DOMAIN_STATUS  0x02U

/* SHA-256. n <= 55. 넘으면 0 을 돌려주고 out 은 바꾸지 않음 */
int ble_sha256_short(const uint8_t *msg, uint32_t n, uint8_t out[32]);

/* HMAC-SHA256(key, domain || a || b). 1 + na + nb <= 55. b 가 없으면 NULL, 0 */
int ble_hmac(const uint8_t key[AUTH_KEY_LEN], uint8_t domain, const uint8_t *a, uint32_t na,
             const uint8_t *b, uint32_t nb, uint8_t out[32]);

/* 걸리는 시간이 내용에 따라 달라지지 않는 비교. 같으면 1 */
int ble_auth_equal(const uint8_t *x, const uint8_t *y, uint32_t n);

#endif
