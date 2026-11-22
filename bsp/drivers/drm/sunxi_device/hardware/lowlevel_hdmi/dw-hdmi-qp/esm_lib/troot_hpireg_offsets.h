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

#define TROOT_HPI_CPU_IRQ_STAT_OFFSET             (0x14)
#define TROOT_HPI_FW_ADDR_OFFSET                  (0x20)
#define TROOT_HPI_DATA_ADDR_NRM_OFFSET            (0x24)
#define TROOT_HPI_HOST_CTRL_OFFEST                (0x2C)
#define TROOT_HPI_HOST_MB_CTRL_OFFSET             (0x38)
#define TROOT_HPI_HOST_MB_P1_OFFSET               (0x34)
#define TROOT_HPI_HOST_MB_P0_OFFSET               (0x30)
#define TROOT_HPI_ERR_STAT_OFFSET                 (0x60)
#define TROOT_HPI_OOB_STAT_OFFSET                 (0x5C)
#define TROOT_HPI_CPU_MB_P0_OFFSET                (0x40)
#define TROOT_HPI_CPU_MB_P1_OFFSET                (0x44)
#define TROOT_HPI_CPU_MB_OWN_OFFSET               (0x4C)
#define TROOT_HPI_CPU_MB_CTRL_OFFSET              (0x48)

#endif
