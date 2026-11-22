// SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note
/*
 *
 * (C) COPYRIGHT 2020-2021 ARM Limited. All rights reserved.
 *
 * This program is free software and is provided to you under the terms of the
 * GNU General Public License version 2 as published by the Free Software
 * Foundation, and any use by you of this program is subject to the terms
 * of such GNU license.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program; if not, you can access it online at
 * http://www.gnu.org/licenses/gpl-2.0.html.
 *
 */

/* Create the trace point if not configured in kernel */
#include <linux/trace_events.h>
#include <linux/kthread.h>
#include <linux/delay.h>
#include <linux/clk.h>
#include "mali_kbase.h"
#include "backend/gpu/mali_kbase_clk_rate_trace_mgr.h"

#ifndef CONFIG_TRACE_POWER_GPU_FREQUENCY
#define CREATE_TRACE_POINTS
#include "mali_power_gpu_frequency_trace.h"
#endif

#define MAX_EVENT_SIZE (16)

typedef struct mali_gpu_freq_event_data {
	u32	gpu_freq_khz;
	u32	gpu_id;
} mali_gpu_freq_event;

typedef struct {
	/* The actual data and refer to gpu frequency metric here. */
	mali_gpu_freq_event			s_event[MAX_EVENT_SIZE];
	/* The index suggests the next read position. */
	u32					read_index;
	/* The index suggests the next write position. */
	u32					write_index;
	/* Safe to use for multiple threads. */
	spinlock_t				buffer_lock;
} mali_gpu_freq_event_queue;

typedef struct mali_gpu_freq {
	atomic_t				trace_enabled;
	bool					gpu_idle;
	mali_gpu_freq_event_queue		freq_event_queue;
	struct	task_struct			*frequency_thread;
	struct kbase_device			*kbdev;
} mali_gpu_freq_data;

static	mali_gpu_freq_data	gpu_freq_priv_data;

void gpu_freq_set_kbdev(struct kbase_device *kbdev)
{
	gpu_freq_priv_data.kbdev = kbdev;
}

static int gpu_freq_event_queue_init(mali_gpu_freq_event_queue *queue)
{
	if (!queue) {
		goto err_out;
	}

	queue->read_index = 0;
	queue->write_index = 0;

	spin_lock_init(&queue->buffer_lock);
	return 0;
err_out:
	return -ENOMEM;
}

static void gpu_event_queue_deinit(mali_gpu_freq_event_queue *queue)
{
	if (!queue) {
		return;
	}

	queue->read_index = 0;
	queue->write_index = 0;
}

static int gpu_freq_event_add_queue(mali_gpu_freq_event_queue *queue,
		mali_gpu_freq_event *event)
{
	int error = -ENOMEM;
	u32 next_write_index;
	unsigned long flags;
	mali_gpu_freq_data *gpu_freq_data = &gpu_freq_priv_data;
	struct kbase_device *kbdev = gpu_freq_data->kbdev;

	if (!queue || !event) {
		goto err_out;
	}

	spin_lock_irqsave(&queue->buffer_lock, flags);

	next_write_index = (queue->write_index + 1) % MAX_EVENT_SIZE;

	/* Check if the buffer is full. */
	if (next_write_index == queue->read_index) {
		dev_err(kbdev->dev, "%s: The buffer is full.", __func__);
		goto err_release_lock;
	}

	queue->s_event[queue->write_index].gpu_id =
		event->gpu_id;
	queue->s_event[queue->write_index].gpu_freq_khz =
		event->gpu_freq_khz;
	queue->write_index = next_write_index;

	error = 0;

err_release_lock:
	spin_unlock_irqrestore(&queue->buffer_lock, flags);
err_out:
	return error;
}

static int get_gpu_freq_event(mali_gpu_freq_event_queue *queue,
				mali_gpu_freq_event *ps_event)
{
	int error = -ENOMEM;
	unsigned long flags;
	mali_gpu_freq_data *gpu_freq_data = &gpu_freq_priv_data;
	struct kbase_device *kbdev = gpu_freq_data->kbdev;

	if (!queue) {
		goto err_out;
	}

	spin_lock_irqsave(&queue->buffer_lock, flags);

	/* Check if the buffer is empty. */
	if (queue->read_index == queue->write_index) {
		dev_err(kbdev->dev,
			"%s: The buffer is empty (write_index=%u, read_index=%u, size=%u).",
			__func__, queue->write_index, queue->read_index, MAX_EVENT_SIZE);
		goto err_release_lock;
	}

	ps_event->gpu_id =
		queue->s_event[queue->read_index].gpu_id;
	ps_event->gpu_freq_khz =
		queue->s_event[queue->read_index].gpu_freq_khz;

	queue->read_index = (queue->read_index + 1) % MAX_EVENT_SIZE;

	error = 0;

err_release_lock:
	spin_unlock_irqrestore(&queue->buffer_lock, flags);
err_out:
	return error;
}

static bool gpu_freq_is_queue_empty(void)
{
	mali_gpu_freq_data *gpu_freq_data = &gpu_freq_priv_data;
	mali_gpu_freq_event_queue *queue = &gpu_freq_data->freq_event_queue;

	return queue->read_index == queue->write_index;
}

void gpu_freq_set_gpu_idle_state(bool gpu_idle)
{
	mali_gpu_freq_data *gpu_freq_data = &gpu_freq_priv_data;
	gpu_freq_data->gpu_idle = gpu_idle;
}

void gpu_freq_add_event(u32 gpu_id, u32 gpu_freq_khz)
{
	mali_gpu_freq_event sEvent = {gpu_freq_khz, gpu_id};
	mali_gpu_freq_data *gpu_freq_data = &gpu_freq_priv_data;

	if (atomic_read(&gpu_freq_data->trace_enabled) == false) {
		return;
	}
	gpu_freq_event_add_queue(&gpu_freq_data->freq_event_queue, &sEvent);
	return;
}

/* Thread function for acquiring events and performing tracing */
static int event_emitter(void *data)
{
	mali_gpu_freq_data *gpu_freq_data = &gpu_freq_priv_data;
	struct kbase_device *kbdev = gpu_freq_data->kbdev;

	mali_gpu_freq_event freq_event;
	int error;
	mali_gpu_freq_event_queue *queue = &gpu_freq_data->freq_event_queue;

	while (!kthread_should_stop()) {
		if (!atomic_read(&gpu_freq_data->trace_enabled)) {
			dev_err(kbdev->dev, "trace is not enabled,  break");
			break;
		}

		error = get_gpu_freq_event(queue, &freq_event);
		if (error) {
			dev_err(kbdev->dev, "get_gpu_freq_event error, break\n");
			break;
		}

		dev_dbg(kbdev->dev, "trace_gpu_frequency freq-gpuid=(%u-%u)\n", freq_event.gpu_freq_khz, freq_event.gpu_id);
		trace_gpu_frequency(freq_event.gpu_freq_khz,
				freq_event.gpu_id);

		/* Check if the event queue is empty. add current freq to event queue*/
		if (gpu_freq_is_queue_empty()) {
			if (gpu_freq_event_add_queue(queue, &freq_event) != 0) {
				dev_err(kbdev->dev, "gpu_freq_event_add_queu error! break\n");
				break;
			}
		}
		msleep(10);
	}
	return 0;
}

#if (LINUX_VERSION_CODE >= KERNEL_VERSION(4, 10, 0))
int mali_gpu_trace_enable_freq_callback(void)
#else
void mali_gpu_trace_enable_freq_callback(void)
#endif
{
	mali_gpu_freq_data *gpu_freq_data = &gpu_freq_priv_data;
	struct kbase_device *kbdev = gpu_freq_data->kbdev;
	int error;

	if (!kbdev || !kbdev->dev) {
		goto err_out;
	}

	atomic_set(&gpu_freq_data->trace_enabled, false);

	error = gpu_freq_event_queue_init(&gpu_freq_data->freq_event_queue);
	if (error) {
		dev_err(kbdev->dev, "%s: The buffer is empty.", __func__);
		goto err_out;
	}

	gpu_freq_data->frequency_thread =
			kthread_create(event_emitter, NULL, "mali_gpu_freq");
	if (IS_ERR(gpu_freq_data->frequency_thread)) {
		dev_err(kbdev->dev, "%s: Failed to create thread.", __func__);
		goto err_deinit_queue;
	}

	atomic_set(&gpu_freq_data->trace_enabled, true);

	if (gpu_freq_is_queue_empty()) {
		unsigned long current_freq = gpu_freq_data->gpu_idle ? 0 : kbdev->current_freqs[0];
		gpu_freq_add_event(0, current_freq/1000);
	}
	wake_up_process(gpu_freq_data->frequency_thread);

#if (LINUX_VERSION_CODE >= KERNEL_VERSION(4, 10, 0))
	return 0;
#else
	return;
#endif

err_deinit_queue:
	gpu_event_queue_deinit(&gpu_freq_data->freq_event_queue);
err_out:
#if (LINUX_VERSION_CODE >= KERNEL_VERSION(4, 10, 0))
	return -ENOMEM;
#else
	return;
#endif
}

void mali_gpu_trace_disable_freq_callback(void)
{
	mali_gpu_freq_data *gpu_freq_data = &gpu_freq_priv_data;

	atomic_set(&gpu_freq_data->trace_enabled, false);

	if (gpu_freq_data->frequency_thread) {
		kthread_stop(gpu_freq_data->frequency_thread);
		gpu_freq_data->frequency_thread = NULL;
	}

	gpu_event_queue_deinit(&gpu_freq_data->freq_event_queue);
}
