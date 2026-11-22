/* SPDX-License-Identifier: GPL-2.0 */
/*
 * Copyright (C) 2024 Allwinner Technology Co., Ltd.
 *
 * Author: <author@example.com>
 *
 * sunxi-license driver header file
 */

#ifndef __SUNXI_LICENSE_H__
#define __SUNXI_LICENSE_H__

#include <linux/ioctl.h>
#include <linux/types.h>

/* IOCTL commands */
#define SUNXI_LICENSE_IOC_MAGIC		'L'

/**
 * struct sunxi_license_check_args - Arguments for license check
 * @key_ptr: Pointer to license key buffer (user space)
 * @key_len: Length of license key in bytes
 */
struct sunxi_license_check_args {
	__u64 key_ptr;
	__u32 key_len;
};

/**
 * SUNXI_LICENSE_IOC_CHECK - Perform license check
 *
 * Returns: 0 on success, negative error code on failure
 */
#define SUNXI_LICENSE_IOC_CHECK		_IOWR(SUNXI_LICENSE_IOC_MAGIC, 0x01, struct sunxi_license_check_args)

/**
 * SUNXI_LICENSE_IOC_GET_STATUS - Get license status
 *
 * Returns: status value through ioctl return
 */
#define SUNXI_LICENSE_IOC_GET_STATUS	_IO(SUNXI_LICENSE_IOC_MAGIC, 0x02)

/* Algorithm IDs */
#define SUNXI_ALGO_ID_BASE			0x0
#define SUNXI_ALGO_ID_HASH			0x1
#define SUNXI_ALGO_ID_ENCRYPT			0x2
#define SUNXI_ALGO_ID_DECRYPT			0x3
#define SUNXI_ALGO_ID_VERIFY			0x4
#define SUNXI_ALGO_ID_CUSTOM_START		0x100
#define SUNXI_ALGO_ID_CUSTOM_EISCal				0x101
#define SUNXI_ALGO_ID_CUSTOM_EISCalMat2Vect		0x102

/**
 * struct sunxi_algo_exec_args - Arguments for algorithm execution
 * @algo_id: Algorithm ID (SUNXI_ALGO_ID_*)
 * @flags: Algorithm-specific flags
 * @input_ptr: Pointer to input data (user space)
 * @input_len: Input data length
 * @output_ptr: Pointer to output buffer (user space)
 * @output_len: Input: buffer size, Output: actual data length
 */
struct sunxi_algo_exec_args {
	__u32 algo_id;
	__u32 flags;
	__u64 input_ptr;
	__u32 input_len;
	__u64 output_ptr;
	__u32 output_len;
};

/**
 * struct sunxi_algo_info_args - Arguments for algorithm query
 * @algo_id: Algorithm ID to query
 * @max_input_len: Maximum input length supported
 * @max_output_len: Maximum output length supported
 * @flags: Algorithm flags
 */
struct sunxi_algo_info_args {
	__u32 algo_id;
	__u32 max_input_len;
	__u32 max_output_len;
	__u32 flags;
};

/**
 * SUNXI_LICENSE_IOC_ALGO_EXEC - Execute secure algorithm
 *
 * Returns: 0 on success, negative error code on failure
 */
#define SUNXI_LICENSE_IOC_ALGO_EXEC \
	_IOWR(SUNXI_LICENSE_IOC_MAGIC, 0x10, struct sunxi_algo_exec_args)

/**
 * SUNXI_LICENSE_IOC_ALGO_QUERY - Query algorithm capability
 *
 * Returns: 0 on success, negative error code on failure
 */
#define SUNXI_LICENSE_IOC_ALGO_QUERY \
	_IOWR(SUNXI_LICENSE_IOC_MAGIC, 0x11, struct sunxi_algo_info_args)

/* Kernel API for calling sbi algo exec directly from other kernel modules */
#ifdef __KERNEL__
int sbi_license_check(unsigned char *key, uint32_t key_len);
int sbi_algo_exec(uint32_t algo_id, void *input, uint32_t in_len,
	void *output, uint32_t *out_len, uint32_t flags);
#endif /* __KERNEL__ */

#endif /* __SUNXI_LICENSE_H__ */