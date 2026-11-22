/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 * USB Power Monitor Trace Events
 */

#undef TRACE_SYSTEM
#define TRACE_SYSTEM power_monitor

#if !defined(_POWER_MONITOR_TRACE_H) || defined(TRACE_HEADER_MULTI_READ)
#define _POWER_MONITOR_TRACE_H

#include <linux/tracepoint.h>

TRACE_EVENT(power_monitor_data,
	TP_PROTO(u8 channel_id, const char *channel_name, s32 power_mw, s32 total_power),
	TP_ARGS(channel_id, channel_name, power_mw, total_power),
	TP_STRUCT__entry(
		__field(u8, channel_id)
		__string(channel_name, channel_name)
		__field(s32, power_mw)
		__field(s32, total_power)
	),
	TP_fast_assign(
		__entry->channel_id = channel_id;
		__assign_str(channel_name, channel_name);
		__entry->power_mw = power_mw;
		__entry->total_power = total_power;
	),
	TP_printk("channel=%u name=%s power=%d total_power=%d mW",
		__entry->channel_id, __get_str(channel_name), __entry->power_mw, __entry->total_power)
);

#endif /* _POWER_MONITOR_TRACE_H */

/* This part must be outside protection */
#undef TRACE_INCLUDE_PATH
#define TRACE_INCLUDE_PATH .
#undef TRACE_INCLUDE_FILE
#define TRACE_INCLUDE_FILE power_monitor_trace
#include <trace/define_trace.h>
