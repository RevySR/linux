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

#ifndef _T3470_H_
#define _T3470_H_

#include "debug.h"
#include <linux/types.h>

#ifdef __cplusplus
extern "C" {
#endif

/** @defgroup IMU IMU
 *  @brief Describes IMU
 *  @{
 */

/** @file inv_imu.h */


/* Device ID */
#define T3470

/* Device description */
#define INV_IMU_STRING_ID            "T3470"
#define INV_IMU_WHOAMI               0xEC
#define INV_IMU_HIGH_FSR_SUPPORTED   0
#define INV_IMU_WEARABLE_SUPPORTED   1
#define INV_IMU_INT2_PIN_SUPPORTED   1
#define INV_IMU_BIG_ENDIAN_SUPPORTED 1

#define UINT32_MAX UINT_MAX
#define UINT16_MAX 0xffff

#ifdef __cplusplus
}
#endif

#endif /* #ifndef _T3470_H_ */

/** @} */
