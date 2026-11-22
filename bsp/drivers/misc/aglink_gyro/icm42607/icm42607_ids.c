/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 *
 * Copyright (c) [2018] by InvenSense, Inc.
 *
 * Permission to use, copy, modify, and/or distribute this software for any
 * purpose with or without fee is hereby granted.
 *
 * THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES
 * WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF
 * MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR ANY
 * SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES
 * WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN ACTION
 * OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF OR IN
 * CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.
 *
 */
#include "icm42607.h"

#define INV_IMU_STRING_ID_C         "ICM42607C"
#define INV_IMU_STRING_ID_P         "ICM42607P"
#define INV_IMU_STRING_ID_L         "ICM42607L"

#define INFO(_name, _whoami) \
	.name = _name, \
	.ids = _whoami,

const struct icm_info icm42607_ids[] = {
	{INFO(INV_IMU_STRING_ID_C, 0x61)},
	{INFO(INV_IMU_STRING_ID_P, 0x67)},
	{INFO(INV_IMU_STRING_ID_L, 0x63)},
	{INFO(INV_IMU_STRING_ID_L, 0x60)},
};

const size_t icm42607_ids_arrsize = ARRAY_SIZE(icm42607_ids);
