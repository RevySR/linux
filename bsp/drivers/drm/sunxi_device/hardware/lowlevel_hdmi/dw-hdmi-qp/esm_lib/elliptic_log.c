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

#include <linux/compat.h>

#include "elliptic_log.h"
#include "elliptic_platform_specific_system.h"

/* USER additional logging flags will be on the top 16 bytes */
#if 0
void elp_log_init(void **log, uint32_t mask, const uint8_t *name, void *log_param)
{
	log_info *vlog;
	(void)name;
	(void)log_param;

	*log = ELP_MALLOC(sizeof(log_info));
	vlog = (log_info *)*log;

	ELP_MEMSET(vlog, 0, sizeof(log_info));

	if (vlog != 0) {
		vlog->init = 1;
		vlog->tag = mask;
	}
}

void elp_log_end(void *log)
{
	log_info *vlog = (log_info *)log;

	vlog->init = 0;

	ELP_FREE(vlog);
}

void elp_log_write(uint32_t tag, void *log, uint8_t *file, uint32_t line, const char *format, ...)
{
	va_list args;
	log_info *vlog = (log_info *)log;

	va_start(args, format);

	if ((vlog->tag & tag) > 0) {
		/* tag is the log level to be output setup in the elp_log_init */
		switch (tag) {
		case LOG_EXTERNAL:
			printk("<TEE>   [%s:%d] ", file, line);
			break;
		case LOG_INFO:
			printk("<INFO>  [%s:%d] ", file, line);
			break;
		case LOG_TIME:
			printk("<TIME>  [%s:%d] ", file, line);
			break;
		case LOG_WARNING_ERR:
			printk("<WARN>  [%s:%d] ", file, line);
			break;
		default:
			printk("<ERROR> [%s:%d] ", file, line);
			break;
		}
		vprintf(format, args);
		putchar('\n');
	}

	va_end(args);
}

void elp_log_dump(void *log, uint8_t *string, uint8_t *table, uint32_t size)
{
	uint32_t i;
	log_info *vlog = (log_info *)log;

	if ((vlog->tag & LOG_DUMP) != LOG_DUMP)
		return;

	if (size == (uint32_t)(-1))
		return;

	if (table != 0) {
		printk("[%s]\n", string);

		for (i = 0; i < size; i++) {
			printk("%.2x ", table[i]);
			if ((i > 0) && (((i + 1) % 16) == 0))
				putchar('\n');
		}
		putchar('\n');
	}
}
#else
void elp_log_init(void **log, uint32_t mask, const uint8_t *name, void *log_param)
{
	return;
}

void elp_log_end(void *log)
{
	return;
}

void elp_log_write(uint32_t tag, void *log, uint8_t *file, uint32_t line, const char *format, ...)
{
	return;
}

void elp_log_dump(void *log, uint8_t *string, uint8_t *table, uint32_t size)
{
	return;
}
#endif