#ifndef _TRACE_POWER_GPU_FREQUENCY_MALI
#define _TRACE_POWER_GPU_FREQUENCY_MALI
void gpu_freq_set_kbdev(struct kbase_device *kbdev);
void gpu_freq_set_gpu_idle_state(bool gpu_idle);
void gpu_freq_add_event(u32 gpu_id, u32 gpu_freq_khz);
#endif

#undef TRACE_SYSTEM
#define TRACE_SYSTEM power
#undef TRACE_INCLUDE_FILE
#define TRACE_INCLUDE_FILE mali_power_gpu_frequency_trace
#undef TRACE_INCLUDE_PATH
#define TRACE_INCLUDE_PATH .

#if !defined(_TRACE_POWER_GPU_FREQUENCY_H) || defined(TRACE_HEADER_MULTI_READ)
#define _TRACE_POWER_GPU_FREQUENCY_H

#include <linux/tracepoint.h>
#include <linux/version.h>

#if (LINUX_VERSION_CODE >= KERNEL_VERSION(4, 10, 0))
int mali_gpu_trace_enable_freq_callback(void);
#else
void mali_gpu_trace_enable_freq_callback(void);
#endif
void mali_gpu_trace_disable_freq_callback(void);

/*
 * gpu_frequency - Reports the GPU frequency in GPU clock domains.
 *
 * @gpu_freq_khz : New frequency (in KHz)
 * @gpu_id: Id for each GPU clock domain
 */
TRACE_EVENT_FN(gpu_frequency,

	TP_PROTO(u32 state, u32 gpu_id),

	TP_ARGS(state, gpu_id),

	TP_STRUCT__entry(__field(u32, state) __field(u32, gpu_id)),

	TP_fast_assign(__entry->state = state; __entry->gpu_id = gpu_id;),

	TP_printk("state=%u gpu_id=%u", (u32)__entry->state,
			(u32)__entry->gpu_id),

	mali_gpu_trace_enable_freq_callback,
	mali_gpu_trace_disable_freq_callback);


#endif /* _TRACE_POWER_GPU_FREQUENCY_H */

/* This part must be outside protection */
#include <trace/define_trace.h>
