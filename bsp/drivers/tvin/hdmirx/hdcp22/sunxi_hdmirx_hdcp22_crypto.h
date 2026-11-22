/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2024 - 2024 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner SoCs hdmirx driver.
 *
 * Copyright (C) 2024 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 */

void hexdump(const void *data, size_t size);
int crypt_xor(const uint8_t *s1, const uint8_t *s2, uint8_t *d, int len);
int Decrypt_EKpubKm_kPrivRx(const uint8_t *KprivRx, uint8_t *km, const uint8_t *EKpubKm);
int Compute_Kd(const uint8_t *rRx, const uint8_t *km, const uint8_t *rn, const uint8_t *rtx, uint8_t *Kd);
int Compute_Kh(const uint8_t *Kpriv_rx, int Kprivrx_len, uint8_t *Kh);
int Compute_EKhKm(const uint8_t *Kh, const uint8_t *Km, const uint8_t *m, uint8_t *eKhKm);
int Compute_Eks(const uint8_t *Ks, const uint8_t *dKey2, const uint8_t *rRx, uint8_t *Edkey_Ks);
int Compute_dKey(const uint8_t *rRx, const uint8_t *Km, const uint8_t *rn, const uint8_t *rtx, const uint8_t *Ctr, uint8_t *dKey, int dKeySize);
int Compute_Hprime(const uint8_t *Kd, const uint8_t *rtx, const uint8_t Repeater, uint8_t *Hprime, const uint8_t *pInfo);
int Compute_Lprime(const uint8_t *Kd, const uint8_t *rRx, const uint8_t *rn, uint8_t *L, uint8_t preComputL);
int Decrypt_EKhKm(const uint8_t *Kh, const uint8_t *eKhKm, int eKhKmSize, uint8_t *Km, const uint8_t *m);

