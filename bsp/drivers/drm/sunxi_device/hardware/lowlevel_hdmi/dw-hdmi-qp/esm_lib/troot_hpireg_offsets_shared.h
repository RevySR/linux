/* SPDX-License-Identifier: GPL-2.0-or-later
 *
 * Allwinner SoCs hdmi2.1 driver.
 *
 * Copyright (C) 2025 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 ******************************************************************************/

#ifndef _TROOT_HPIREG_OFFSETS_SH_H_
#define _TROOT_HPIREG_OFFSETS_SH_H_

#include "troot_base_shared.h"

/* HPI registers. */
#define TROOT_REG_HPI_FW_INFO0(__hpi__)          ((__hpi__) + 0x08)
#define TROOT_REG_HPI_FW_INFO0_SIZE              4
#define TROOT_REG_HPI_FW_INFO1(__hpi__)          ((__hpi__) + 0x0C)
#define TROOT_REG_HPI_FW_INFO1_SIZE              4
#define TROOT_REG_HPI_CPU_IRQ_STAT(__hpi__)      ((__hpi__) + 0x14)
#define TROOT_REG_HPI_CPU_IRQ_STAT_SIZE          4
#define TROOT_REG_HPI_FW_ADDR(__hpi__)           ((__hpi__) + 0x20)
#define TROOT_REG_HPI_DATA_ADDR_NRM(__hpi__)     ((__hpi__) + 0x24)
#define TROOT_REG_HPI_DATA_ADDR_SEC(__hpi__)     ((__hpi__) + 0x28)
#define TROOT_REG_HPI_HOST_CTRL(__hpi__)         ((__hpi__) + 0x2C)
#define TROOT_REG_HPI_HOST_MB_P0(__hpi__)        ((__hpi__) + 0x30)
#define TROOT_REG_HPI_HOST_MB_P0_SIZE            4
#define TROOT_REG_HPI_HOST_MB_P1(__hpi__)        ((__hpi__) + 0x34)
#define TROOT_REG_HPI_HOST_MB_P1_SIZE            4
#define TROOT_REG_HPI_HOST_MB_CTRL(__hpi__)      ((__hpi__) + 0x38)
#define TROOT_REG_HPI_HOST_MB_CTRL_SIZE          4
#define TROOT_REG_HPI_HOST_MB_OWN(__hpi__)       ((__hpi__) + 0x3C)
#define TROOT_REG_HPI_HOST_MB_OWN_SIZE           4
#define TROOT_REG_HPI_CPU_MB_P0(__hpi__)         ((__hpi__) + 0x40)
#define TROOT_REG_HPI_CPU_MB_P0_SIZE             4
#define TROOT_REG_HPI_CPU_MB_P1(__hpi__)         ((__hpi__) + 0x44)
#define TROOT_REG_HPI_CPU_MB_P1_SIZE             4
#define TROOT_REG_HPI_CPU_MB_CTRL(__hpi__)       ((__hpi__) + 0x48)
#define TROOT_REG_HPI_CPU_MB_CTRL_SIZE           4
#define TROOT_REG_HPI_CPU_MB_OWN(__hpi__)        ((__hpi__) + 0x4C)
#define TROOT_REG_HPI_CPU_MB_OWN_SIZE            4
#define TROOT_REG_HPI_SPDU_SEMA(__hpi__)         ((__hpi__) + 0x50)
#define TROOT_REG_HPI_OOB_STAT(__hpi__)          ((__hpi__) + 0x5C)
#define TROOT_REG_HPI_OOB_STAT_SIZE              4
#define TROOT_REG_HPI_ERR_STAT(__hpi__)          ((__hpi__) + 0x60)
#define TROOT_REG_HPI_ERR_STAT_SIZE              4
#define TROOT_REG_HPI_USER_NOTIFY(__hpi__)       ((__hpi__) + 0x64)
#define TROOT_REG_HPI_USER_NOTIFY_SIZE           4
#define TROOT_REG_HPI_USER_POP(__hpi__)          ((__hpi__) + 0x68)
#define TROOT_REG_HPI_USER_STAT(__hpi__)         ((__hpi__) + 0x6C)
#define TROOT_REG_HPI_VERSION_0(__hpi__)         ((__hpi__) + 0x70)
#define TROOT_REG_HPI_VERSION_0_SIZE             4
#define TROOT_REG_HPI_VERSION_0_REL_MASK         0x000000ff
#define TROOT_REG_HPI_VERSION_0_MINOR_BIT        0
#define TROOT_REG_HPI_VERSION_0_MINOR_SIZE       4
#define TROOT_REG_HPI_VERSION_0_MINOR_MASK       0x0000000f
#define TROOT_REG_HPI_VERSION_0_MAJOR_BIT        4
#define TROOT_REG_HPI_VERSION_0_MAJOR_SIZE       4
#define TROOT_REG_HPI_VERSION_0_MAJOR_MASK       0x000000f0
#define TROOT_REG_HPI_VERSION_0_DMA_BIT          12
#define TROOT_REG_HPI_VERSION_0_DMA_SIZE         1
#define TROOT_REG_HPI_VERSION_0_DMA_MASK         0x00001000
#define TROOT_REG_HPI_VERSION_0_EPN_BIT          16
#define TROOT_REG_HPI_VERSION_0_EPN_SIZE         16
#define TROOT_REG_HPI_VERSION_0_EPN_MASK         0xffff0000
#define TROOT_REG_HPI_VERSION_1(__hpi__)         ((__hpi__) + 0x74)
#define TROOT_REG_HPI_VERSION_1_SIZE             4
#define TROOT_REG_HPI_VERSION_2(__hpi__)         ((__hpi__) + 0x78)
#define TROOT_REG_HPI_VERSION_2_SIZE             4
#define TROOT_REG_HPI_VERSION_3(__hpi__)         ((__hpi__) + 0x7C)

/* OFF_TARGET registers (used to reset the COMM socket). */
#define TROOT_REG_LINUX_OFF_TARGET_DRIVER        0x01
#define TROOT_REG_LINUX_OFF_TARGET_SOCKET_DRIVER 0x08

#endif
