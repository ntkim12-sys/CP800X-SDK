/*************************************************************************************************
 * @file       ble_auth.c
 * @brief      SHA-256 / HMAC-SHA256 (짧은 입력 전용, 스택을 줄이려고 메시지 일정은 16 워드만 사용)
 *
 *  인터럽트에서 부르지 않음.
 ************************************************************************************************/
#include <string.h>
#include "ble_auth.h"

/* 계산 함수와 상수표는 RAM 에 둠 : 플래시에서 실행하면 상태 인증 한 번이 실기에서 25 ms 였음 */
#ifdef __riscv
#include "mcu.h"
#define AUTH_RAM_DATA       __attribute__((section(".data.sha_k"), used))
#else                       /* PC 대조 시험 */
#define __RAM_CODE_SECTION
#define AUTH_RAM_DATA
#endif

static uint32_t k_const[64] AUTH_RAM_DATA = {
    0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
    0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
    0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
    0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
    0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
    0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
    0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
    0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
};

static const uint32_t h_init[8] = {
    0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a, 0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19,
};

#define ROR(x, n)   (((x) >> (n)) | ((x) << (32 - (n))))

__RAM_CODE_SECTION static void compress(uint32_t h[8], const uint8_t block[64])
{
    uint32_t w[16], v[8], i;

    for (i = 0; i < 16U; i++)
        w[i] = ((uint32_t)block[4U * i] << 24) | ((uint32_t)block[4U * i + 1U] << 16) |
               ((uint32_t)block[4U * i + 2U] << 8) | (uint32_t)block[4U * i + 3U];
    memcpy(v, h, sizeof(v));

    for (i = 0; i < 64U; i++) {
        uint32_t t1, t2, s0, s1, a = v[0], e = v[4];
        if (i >= 16U) {
            s0 = w[(i + 1U) & 15U];
            s1 = w[(i + 14U) & 15U];
            w[i & 15U] += (ROR(s0, 7) ^ ROR(s0, 18) ^ (s0 >> 3)) + w[(i + 9U) & 15U] +
                          (ROR(s1, 17) ^ ROR(s1, 19) ^ (s1 >> 10));
        }
        t1 = v[7] + (ROR(e, 6) ^ ROR(e, 11) ^ ROR(e, 25)) + ((e & v[5]) ^ (~e & v[6])) +
             k_const[i] + w[i & 15U];
        t2 = (ROR(a, 2) ^ ROR(a, 13) ^ ROR(a, 22)) + ((a & v[1]) ^ (a & v[2]) ^ (v[1] & v[2]));
        v[7] = v[6];  v[6] = v[5];  v[5] = v[4];  v[4] = v[3] + t1;
        v[3] = v[2];  v[2] = v[1];  v[1] = v[0];  v[0] = t1 + t2;
    }
    for (i = 0; i < 8U; i++) h[i] += v[i];
}

static void put_state(const uint32_t h[8], uint8_t out[32])
{
    for (uint32_t i = 0; i < 32U; i++)
        out[i] = (uint8_t)(h[i >> 2] >> (24U - 8U * (i & 3U)));
}

/* block 에 n 바이트가 들어 있을 때 마지막 블록의 채움. total = 전체 메시지 길이(B) */
static void last_block(uint32_t h[8], uint8_t block[64], uint32_t n, uint32_t total)
{
    block[n] = 0x80U;
    memset(&block[n + 1U], 0, 63U - n);
    block[62] = (uint8_t)((total * 8U) >> 8);
    block[63] = (uint8_t)(total * 8U);
    compress(h, block);
}

int ble_sha256_short(const uint8_t *msg, uint32_t n, uint8_t out[32])
{
    uint32_t h[8];
    uint8_t  block[64];

    if (n > AUTH_MSG_MAX) return 0;
    memcpy(h, h_init, sizeof(h));
    memcpy(block, msg, n);
    last_block(h, block, n, n);
    put_state(h, out);
    return 1;
}

static void key_block(uint32_t h[8], uint8_t block[64], const uint8_t *key, uint8_t pad)
{
    memcpy(h, h_init, sizeof(h_init));
    memset(block, pad, 64);
    for (uint32_t i = 0; i < AUTH_KEY_LEN; i++) block[i] ^= key[i];
    compress(h, block);
}

int ble_hmac(const uint8_t key[AUTH_KEY_LEN], uint8_t domain, const uint8_t *a, uint32_t na,
             const uint8_t *b, uint32_t nb, uint8_t out[32])
{
    uint32_t h[8];
    uint8_t  block[64];
    uint32_t n = 1U + na + nb;

    if (na > AUTH_MSG_MAX || nb > AUTH_MSG_MAX || n > AUTH_MSG_MAX) return 0;

    key_block(h, block, key, 0x36U);                /* 안쪽 */
    block[0] = domain;
    memcpy(&block[1], a, na);
    if (nb) memcpy(&block[1U + na], b, nb);
    last_block(h, block, n, 64U + n);
    put_state(h, out);                              /* 안쪽 결과를 잠시 out 에 */

    key_block(h, block, key, 0x5cU);                /* 바깥쪽 */
    memcpy(block, out, 32);
    last_block(h, block, 32U, 64U + 32U);
    put_state(h, out);
    return 1;
}

int ble_auth_equal(const uint8_t *x, const uint8_t *y, uint32_t n)
{
    uint8_t d = 0;
    for (uint32_t i = 0; i < n; i++) d |= (uint8_t)(x[i] ^ y[i]);
    return d == 0;
}
