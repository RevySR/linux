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

#ifndef _TROOT_HW_PROFILE_H_
#define _TROOT_HW_PROFILE_H_

#include "troot_hpireg_offsets_shared.h"

#define TROOT_REG_HPI_VERSION_0_EPN_MAJOR_BIT  8
#define TROOT_REG_HPI_VERSION_0_EPN_MINOR_MASK 0x00ff

/* Model 0 versions. */
#define TROOT_MODEL0_EPN_MAJOR   0x26
#define TROOT_MODEL0_EPN_MINOR   0x00
#define TROOT_MODEL0_MAJOR_MINOR 0x14

/* Model 1 versions. */
#define TROOT_MODEL1_EPN_MAJOR   0x29
#define TROOT_MODEL1_EPN_MINOR   0x00
#define TROOT_MODEL1_MAJOR_MINOR 0x15

/* Model 2 versions. */
#define TROOT_MODEL2_EPN_MAJOR   0x29
#define TROOT_MODEL2_EPN_MINOR   0x00
#define TROOT_MODEL2_MAJOR_MINOR 0x20

#define TROOT_MODEL_GET_EPN_MAJOR(__reg__)           (((__reg__) & (TROOT_REG_HPI_VERSION_0_EPN_MASK)) >> (TROOT_REG_HPI_VERSION_0_EPN_SIZE + TROOT_REG_HPI_VERSION_0_EPN_MAJOR_BIT))
#define TROOT_MODEL_GET_EPN_MINOR(__reg__)           ((((__reg__) & (TROOT_REG_HPI_VERSION_0_EPN_MASK)) >> TROOT_REG_HPI_VERSION_0_EPN_SIZE) & TROOT_REG_HPI_VERSION_0_EPN_MINOR_MASK)
#define TROOT_MODEL_GET_MAJOR_MINOR_VERSION(__reg__) ((__reg__) & (TROOT_REG_HPI_VERSION_0_MAJOR_MASK | TROOT_REG_HPI_VERSION_0_MINOR_MASK))

#endif
