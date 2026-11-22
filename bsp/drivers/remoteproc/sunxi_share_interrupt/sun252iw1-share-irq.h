/* SPDX-License-Identifier: GPL-2.0 */
/*
 * sunxi's Remote Processor Share Interrupt Head File
 *
 * Copyright (C) 2025 Allwinnertech - All Rights Reserved
 *
 * Author: zhangyuanjing <zhangyuanjing@allwinnertech.com>
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License version 2 as
 * published by the Free Software Foundation.
 */

#include <dt-bindings/gpio/sun252iw1-share-irq-dt.h>
#include "sunxi_share_interrupt.h"

struct share_irq_res_table share_irq_table[] = {
	/* major  host coreq hwirq  remore core irq */
	/* table for e907 */
	{1,    C907_PA_IRQ_NUM},
	{3,    C907_PC_IRQ_NUM},
	{4,    C907_PD_IRQ_NUM},
	{5,    C907_PE_IRQ_NUM},
	{6,    C907_PF_IRQ_NUM},
	{7,    C907_PG_IRQ_NUM},
	{8,    C907_PH_IRQ_NUM},
	{9,    C907_PI_IRQ_NUM},
	{12,   C907_PL_IRQ_NUM},
};
