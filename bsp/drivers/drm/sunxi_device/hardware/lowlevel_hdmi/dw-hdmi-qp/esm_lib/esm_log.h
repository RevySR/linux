/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 * Allwinner SoCs hdmi2.1 driver.
 *
 * Copyright (C) 2025 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 ******************************************************************************/

#ifndef _ESM_LOG_H
#define _ESM_LOG_H

/**
 * @desc: control esm lib log print
 * if want to print log, you can change if (1)
 */
#ifdef esm_log
#undef esm_log
#endif
#define esm_log(fmt, args...)                          \
	do {                                               \
		if (0)                                         \
			printk("sunxi-hdmi: [esm]: "fmt, ##args);  \
	} while (0)

#endif /* _ESM_LOG_H */
