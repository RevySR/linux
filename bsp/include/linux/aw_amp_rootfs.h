// SPDX-License-Identifier: GPL-2.0-only
/*
 * Copyright(c) 2023 - 2025 Allwinner Technology Co.,Ltd. All rights reserved.
 * Copyright (c) 2025 zhangyuanjing@allwinnertech.com
 */

/**
 * @file aw_amp_rootfs.h
 * @brief Allwinner AMP Rootfs Driver Header File
 *
 * This header file provides function declarations for the Allwinner AMP (Asymmetric
 * Multi-Processing) rootfs driver. The driver is responsible for handling cpio format
 * rootfs images and loading file contents into the page cache for faster access in
 * AMP scenarios where a secondary processor needs access to a lightweight root filesystem.
 */

#ifndef _LINUX_AW_AMP_ROOTFS_H
#define _LINUX_AW_AMP_ROOTFS_H

/**
 * @brief Set up the AMP rootfs
 *
 * This function initializes the AMP rootfs by reserving memory for the initial ramdisk
 * and setting up necessary pointers. It's marked with __init and should be called early
 * in the boot process.
 *
 * @note This function checks if the initrd is valid and within memory bounds before
 *       setting up the rootfs.
 */
extern void __init reserve_amp_rootfs_mem(void);

/**
 * @brief Parse and load the content of the AMP rootfs
 *
 * This function parses the cpio format rootfs image, extracts individual files,
 * and loads their contents into the page cache for faster access. It processes
 * the rootfs content that was set up by setup_amp_rootfs().
 *
 * @note This function should be called after setup_amp_rootfs() has successfully
 *       initialized the rootfs.
 */
extern void sunxi_amp_rootfs_parse_content(void);

#endif /* _LINUX_AW_AMP_ROOTFS_H */