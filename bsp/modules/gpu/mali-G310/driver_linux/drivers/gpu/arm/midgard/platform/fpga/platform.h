// SPDX-License-Identifier: GPL-2.0-or-later
/*
 * Copyright (C) 2019 Allwinner Technology Limited. All rights reserved.
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License version 2 as
 * published by the Free Software Foundation.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 * GNU General Public License for more details.
 *
 * Author: Albert Yu <yuxyun@allwinnertech.com>
 */

#ifndef _PLATFORM_H_
#define _PLATFORM_H_

struct reg {
	unsigned long phys;
	void __iomem *ioaddr;
};

struct fpga_regs {
	struct reg clk_pll_gpu;
	struct reg clk_gpu;
	struct reg clk_gpu_gate_reset;

	struct reg drm;
};

struct fpga_data {
	struct fpga_regs regs;
};

#endif /* _PLATFORM_H_ */
