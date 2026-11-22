// SPDX-License-Identifier: GPL-2.0-or-later
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner SoCs VEP driver.
 *
 * Copyright (C) 2023 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 */
#ifndef _VEP_BASE_H_
#define _VEP_BASE_H_

enum vep_update_mode {
	AHB_MODE,
	RCQ_MODE,
};

union rcq_hd_dw0 {
	u32 dwval;
	struct {
		u32 len:24;
		u32 high_addr:8;
	} bits;
};

union rcq_hd_dirty {
	u32 dwval;
	struct {
		u32 dirty:1;
		u32 res0:31;
	} bits;
};

struct vep_rcq_head {
	u32 low_addr; /* 32 bytes align */
	union rcq_hd_dw0 dw0;
	union rcq_hd_dirty dirty;
	u32 reg_offset; /* offset_addr based on de_reg_base */
};

struct vep_reg_block {
	u8 __iomem *phy_addr;
	u8 *vir_addr;
	u32 size;
	u8 __iomem *reg_addr;
	u32 dirty;
	struct de_rcq_head *rcq_hd;
};

#endif