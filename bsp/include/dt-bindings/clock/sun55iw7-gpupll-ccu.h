/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2025 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Copyright (C) 2025 geyoupeng@allwinnertech.com
 */

#ifndef _DT_BINDINGS_CLK_SUN55IW7_GPUPLL_H_
#define _DT_BINDINGS_CLK_SUN55IW7_GPUPLL_H_

#define CLK_PLL_GPU		0
#define CLK_PLL_GPU_ECHO	1
#define CLK_GPU			2
#define CLK_BUS_GPU_AHB		3
#define CLK_BUS_GPU_AXIMON	4

#define CLK_GPUPLL_MAX_NO		(CLK_BUS_GPU_AXIMON + 1)

#endif /* _DT_BINDINGS_CLK_SUN55IW7_GPUPLL_H_ */
