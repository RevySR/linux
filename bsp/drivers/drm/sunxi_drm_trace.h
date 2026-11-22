/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright (c) 2014-2017, The Linux Foundation. All rights reserved.
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License version 2 and
 * only version 2 as published by the Free Software Foundation.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 */

#if !defined(_SUNXI_DRM_TRACE_H_) || defined(TRACE_HEADER_MULTI_READ)
#define _SUNXI_DRM_TRACE_H_

#include <linux/stringify.h>
#include <linux/types.h>
#include <linux/tracepoint.h>
#include <linux/version.h>

#undef  TRACE_SYSTEM
#define TRACE_SYSTEM sde
#undef  TRACE_INCLUDE_FILE
#define TRACE_INCLUDE_FILE sunxi_drm_trace

TRACE_EVENT(tracing_mark_write,
	TP_PROTO(int pid, char type, const char *name, int value),
	TP_ARGS(pid, type, name, value),
	TP_STRUCT__entry(
		__field(char, trace_type)
		__field(int, pid)
		__string(trace_name, name)
		__field(int, value)
		),
	TP_fast_assign(
		__entry->trace_type = type;
		__entry->pid = pid;
#if (LINUX_VERSION_CODE < KERNEL_VERSION(6, 9, 0))
		__assign_str(trace_name, name);
#else
		__assign_str(trace_name);
#endif
		__entry->value = value;
		),

	TP_printk("%c|%d|%s|%d", __entry->trace_type,
		__entry->pid, __get_str(trace_name), __entry->value)
);

#define SUNXIDRM_TRACE_END(name)   trace_tracing_mark_write(current->tgid, 'E', name, 0)
#define SUNXIDRM_TRACE_BEGIN(name) trace_tracing_mark_write(current->tgid, 'B', name, 0)
#define SUNXIDRM_TRACE_FUNC()      SUNXIDRM_TRACE_BEGIN(__func__)

#define SUNXIDRM_TRACE_INT(name, value) \
	trace_tracing_mark_write(current->tgid, 'C', name, value)

/*
 * Using the api in the interrupt context ensures
 * that the systrace information is bound to the same process.
 */
#define __fake_pid__ (0x0624)
#define SUNXIDRM_TRACE_INT_F(name, value) \
	trace_tracing_mark_write(__fake_pid__, 'C', name, value)

#define SUNXIDRM_TRACE_INT2(name, value) \
	trace_tracing_mark_write(__fake_pid__, 'C', name, value)

#endif /* _SUNXI_DRM_TRACE_H_ */

/*
 * This part must be outside protection
 */
#undef  TRACE_INCLUDE_PATH
#define TRACE_INCLUDE_PATH .
#include <trace/define_trace.h>
