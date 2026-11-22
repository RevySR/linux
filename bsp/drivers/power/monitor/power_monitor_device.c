/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2023 - 2025 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner USB Power Monitor Device Driver.
 *
 * Copyright (C) 2025 Allwinner Technology, Inc.
 *	fanqinghua <fanqinghua@allwinnertech.com>
 *
 * Supplied USB Power Monitor Device Driver.
 * Used for Allwinner Power Monitor Tools.
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License version 2 as
 * published by the Free Software Foundation.
 */

#include <linux/module.h>
#include <linux/kernel.h>
#include <linux/slab.h>
#include <linux/usb/composite.h>
#include <linux/usb/ch9.h>
#include <linux/workqueue.h>
#include <linux/fs.h>
#include <linux/delay.h>
#include <linux/configfs.h>
#include <linux/prandom.h>
#include <linux/atomic.h>
#include <linux/kthread.h>
#include <linux/wait.h>
#include <linux/completion.h>
#include "power_monitor_usb.h"

#define DRIVER_VERSION		"1.0.1"

/* USB endpoint configuration */
#define POWER_MONITOR_BULK_IN_EP	0x81
#define POWER_MONITOR_BULK_OUT_EP	0x02

/* Thread configuration */
#define THREAD_SLEEP_MS			50  /* Thread sleep interval in milliseconds */
#define THREAD_STOP_TIMEOUT_MS		5000

/* Kthread management states */
enum kthread_state {
	KTHREAD_STATE_STOPPED = 0,
	KTHREAD_STATE_STARTING,
	KTHREAD_STATE_RUNNING,
	KTHREAD_STATE_STOPPING,
	KTHREAD_STATE_SUSPENDED
};

/* Thread control structure for enhanced kthread management */
struct power_thread_control {
	atomic_t state;
	atomic_t should_stop;
	atomic_t suspend_request;
	struct completion started;
	struct completion stopped;
	struct completion suspend_ack;
	wait_queue_head_t state_wait;
	spinlock_t state_lock;
};

/* Data queue entry for USB transmission */
struct power_data_queue_entry {
	struct power_data_packet	packet;
	unsigned long			timestamp;
};

/* Data queue structure for buffering power data */
#define POWER_DATA_QUEUE_SIZE		128
struct power_data_queue {
	struct power_data_queue_entry	buffer[POWER_DATA_QUEUE_SIZE];
	int				head;
	int				tail;
	int				count;
	spinlock_t			lock;
	wait_queue_head_t		wait_queue;
};

/* Per-channel thread structure with enhanced kthread management */
struct power_channel_thread {
	struct task_struct	*thread;
	int			channel_id;
	struct power_monitor_device	*pm_dev;
	struct power_thread_control	control;
	wait_queue_head_t	wait_queue;
	atomic_t		data_ready;
	bool			active;
	unsigned long		last_activity;
};

struct power_monitor_device {
	struct usb_function	f;
	struct usb_ep		*bulk_in_ep;
	struct usb_ep		*bulk_out_ep;
	struct usb_request	*in_req;
	struct usb_request	*out_req;

	/* Power monitoring data */
	struct hwmon_sensor_map	sensor_map[MAX_POWER_CHANNELS * 2];
	struct power_channel_data	power_data[MAX_POWER_CHANNELS];
	int			num_sensors;

	/* Direct channel sensor index table for O(1) access optimization */
	int			channel_voltage_index[MAX_POWER_CHANNELS];
	int			channel_current_index[MAX_POWER_CHANNELS];

	/* Work queue for thread stopping in non-atomic context */
	struct workqueue_struct		*wq;
	struct work_struct		stop_threads_work;
	struct work_struct		create_send_thread_work;

	/* Per-channel threads for real-time processing */
	struct power_channel_thread	channel_threads[MAX_POWER_CHANNELS];
	atomic_t			threads_active;

	/* Data queue system for USB transmission with enhanced kthread management */
	struct power_data_queue		data_queue;
	struct task_struct		*send_thread;
	struct power_thread_control	send_thread_control;
	unsigned long			send_thread_last_activity;

	/* Device state */
	atomic_t		connected;
	spinlock_t		data_lock;      /* Protects power_data array */
	struct mutex		usb_mutex;      /* Protects USB transfer resources */
	struct mutex		thread_mutex;   /* Protects thread pointers */
	spinlock_t		stats_lock;     /* Protects statistics */

	/* USB transfer status */
	bool			usb_transfer_busy;
	int			pending_channel;

	/* Statistics */
	struct power_monitor_stats	stats;
};

static struct power_monitor_device *g_pm_dev;

static int dbg_enable;
module_param_named(dbg_level, dbg_enable, int, 0644);

#define DEV_DBG(args...) \
	do { \
		if (dbg_enable) { \
			pr_debug(args); \
		} \
	} while (0)

/* Function instance structure */
struct f_power_monitor {
	struct usb_function_instance func_inst;
	struct power_monitor_device *pm_dev;
};

static inline struct f_power_monitor *to_f_power_monitor(struct usb_function_instance *fi)
{
	return container_of(fi, struct f_power_monitor, func_inst);
}

static inline struct power_monitor_device *func_to_pm_dev(struct usb_function *f)
{
	return container_of(f, struct power_monitor_device, f);
}

/* Interface Descriptor */
static struct usb_interface_descriptor power_monitor_intf_desc = {
	.bLength		= USB_DT_INTERFACE_SIZE,
	.bDescriptorType	= USB_DT_INTERFACE,
	.bInterfaceNumber	= 0, /* Will be set by composite framework */
	.bAlternateSetting	= 0,
	.bNumEndpoints		= 2,
	.bInterfaceClass	= USB_CLASS_VENDOR_SPEC,
	.bInterfaceSubClass	= 0,
	.bInterfaceProtocol	= 0,
	/* iInterface will be set dynamically */
};

/* Endpoint Descriptors */
static struct usb_endpoint_descriptor power_monitor_bulk_in_desc = {
	.bLength		= USB_DT_ENDPOINT_SIZE,
	.bDescriptorType	= USB_DT_ENDPOINT,
	.bEndpointAddress	= POWER_MONITOR_BULK_IN_EP,
	.bmAttributes		= USB_ENDPOINT_XFER_BULK,
	.wMaxPacketSize		= cpu_to_le16(512),
	.bInterval		= 0,
};

static struct usb_endpoint_descriptor power_monitor_bulk_out_desc = {
	.bLength		= USB_DT_ENDPOINT_SIZE,
	.bDescriptorType	= USB_DT_ENDPOINT,
	.bEndpointAddress	= POWER_MONITOR_BULK_OUT_EP,
	.bmAttributes		= USB_ENDPOINT_XFER_BULK,
	.wMaxPacketSize		= cpu_to_le16(512),
	.bInterval		= 0,
};

/* Descriptor array for function framework */
static struct usb_descriptor_header *power_monitor_fs_descs[] = {
	(struct usb_descriptor_header *) &power_monitor_intf_desc,
	(struct usb_descriptor_header *) &power_monitor_bulk_in_desc,
	(struct usb_descriptor_header *) &power_monitor_bulk_out_desc,
	NULL,
};

static struct usb_descriptor_header *power_monitor_hs_descs[] = {
	(struct usb_descriptor_header *) &power_monitor_intf_desc,
	(struct usb_descriptor_header *) &power_monitor_bulk_in_desc,
	(struct usb_descriptor_header *) &power_monitor_bulk_out_desc,
	NULL,
};

/* String descriptors */
static struct usb_string power_monitor_strings[] = {
	[0] = { .s = "Power Monitor Interface" },
	{ } /* end of list */
};

static struct usb_gadget_strings power_monitor_stringtab = {
	.language = 0x0409, /* en-us */
	.strings = power_monitor_strings,
};

static struct usb_gadget_strings *power_monitor_stringtabs[] = {
	&power_monitor_stringtab,
	NULL,
};

/* Helper function to read sysfs file */
static int read_sysfs_value(const char *path, s32 *value)
{
	struct file *file;
	char buf[32];
	loff_t pos = 0;
	int ret;

	file = filp_open(path, O_RDONLY, 0);
	if (IS_ERR(file)) {
		pm_debug("Failed to open %s: %ld\n", path, PTR_ERR(file));
		return PTR_ERR(file);
	}

	memset(buf, 0, sizeof(buf));
	ret = kernel_read(file, buf, sizeof(buf) - 1, &pos);
	filp_close(file, NULL);

	if (ret < 0) {
		pm_debug("Failed to read %s: %d\n", path, ret);
		return ret;
	}

	ret = kstrtos32(buf, 10, value);
	if (ret) {
		pm_debug("Failed to parse value from %s: %d\n", path, ret);
		return ret;
	}

	return 0;
}

/* Scan hwmon devices and build sensor mapping (MAPPING-001) */
static int build_sensor_mapping(struct power_monitor_device *pm_dev)
{
	char hwmon_path[64];
	char channel_id_path[80];
	u32 channel_id;
	int hwmon_idx, sensor_idx = 0;
	int ret;

	pm_info("Building sensor mapping (MAPPING-001)...\n");
	memset(pm_dev->sensor_map, 0, sizeof(pm_dev->sensor_map));

	/* Scan hwmon devices according to MAPPING-001 */
	for (hwmon_idx = 0; hwmon_idx < 32; hwmon_idx++) {
		/* Check boundary before processing */
		if (sensor_idx >= ARRAY_SIZE(pm_dev->sensor_map)) {
			DEV_DBG("Sensor map full, stopping scan at hwmon%d\n", hwmon_idx);
			break;
		}

		snprintf(hwmon_path, sizeof(hwmon_path), "/sys/class/hwmon/hwmon%d", hwmon_idx);
		snprintf(channel_id_path, sizeof(channel_id_path), "%s/channel_id", hwmon_path);

		/* Check if channel_id exists and validate */
		ret = read_sysfs_value(channel_id_path, &channel_id);
		if (ret || !pm_validate_channel_id(channel_id))
			continue;

		/* Determine sensor type according to CALC-RULE-001 */
		if (channel_id % 2 == 0) {
			/* Even channel_id (including 0) -> current sensor */
			pm_dev->sensor_map[sensor_idx].is_current = true;
			pm_dev->sensor_map[sensor_idx].power_channel = channel_id / 2;
			DEV_DBG("Found current sensor: hwmon%d, channel_id=%u, power_channel=%u\n",
					hwmon_idx, channel_id, channel_id / 2);
		} else {
			/* Odd channel_id -> voltage sensor */
			pm_dev->sensor_map[sensor_idx].is_current = false;
			pm_dev->sensor_map[sensor_idx].power_channel = (channel_id - 1) / 2;
			DEV_DBG("Found voltage sensor: hwmon%d, channel_id=%u, power_channel=%u\n",
					hwmon_idx, channel_id, (channel_id - 1) / 2);
		}

		/* Store mapping information */
		strncpy(pm_dev->sensor_map[sensor_idx].hwmon_path, hwmon_path, 63);
		pm_dev->sensor_map[sensor_idx].hwmon_path[63] = '\0';
		pm_dev->sensor_map[sensor_idx].channel_id = channel_id;

		sensor_idx++;
	}

	pm_dev->num_sensors = sensor_idx;
	if (pm_dev->num_sensors == 0) {
		pm_err("No valid sensors found\n");
		return -ENODEV;
	}

	/* Initialize index tables for O(1) access optimization */
	memset(pm_dev->channel_voltage_index, -1, sizeof(pm_dev->channel_voltage_index));
	memset(pm_dev->channel_current_index, -1, sizeof(pm_dev->channel_current_index));

	/* Build direct index tables */
	for (sensor_idx = 0; sensor_idx < pm_dev->num_sensors; sensor_idx++) {
		int channel = pm_dev->sensor_map[sensor_idx].power_channel;
		if (channel >= 0 && channel < MAX_POWER_CHANNELS) {
			if (pm_dev->sensor_map[sensor_idx].is_current) {
				pm_dev->channel_current_index[channel] = sensor_idx;
			} else {
				pm_dev->channel_voltage_index[channel] = sensor_idx;
			}
		}
	}

	pm_info("Sensor mapping completed with %d sensors and index tables built\n", pm_dev->num_sensors);
	return 0;
}

/* Thread function forward declarations - Required for mutual calls */
static int power_send_thread_fn(void *data);
static void stop_channel_threads_work(struct work_struct *work);
static void create_send_thread_work_fn(struct work_struct *work);
static void stop_channel_threads(struct power_monitor_device *pm_dev);

/* Initialize data queue */
/* Enhanced kthread management helper functions */
static void init_thread_control(struct power_thread_control *control)
{
	if (!control) {
		pm_err("Invalid thread control pointer\n");
		return;
	}

	/* Initialize thread state to STARTING instead of STOPPED */
	atomic_set(&control->state, KTHREAD_STATE_STARTING);
	atomic_set(&control->should_stop, 0);
	atomic_set(&control->suspend_request, 0);
	init_completion(&control->started);
	init_completion(&control->stopped);
	init_completion(&control->suspend_ack);
	init_waitqueue_head(&control->state_wait);
	spin_lock_init(&control->state_lock);

	DEV_DBG("Thread control initialized\n");
}

static void set_thread_state(struct power_thread_control *control, enum kthread_state state)
{
	unsigned long flags;
	enum kthread_state old_state;

	if (!control)
		return;

	spin_lock_irqsave(&control->state_lock, flags);
	old_state = atomic_read(&control->state);
	atomic_set(&control->state, state);
	spin_unlock_irqrestore(&control->state_lock, flags);

	/* Signal state change completion */
	switch (state) {
	case KTHREAD_STATE_RUNNING:
		if (old_state == KTHREAD_STATE_STARTING)
			complete(&control->started);
		break;
	case KTHREAD_STATE_STOPPED:
		if (old_state != KTHREAD_STATE_STOPPED)
			complete(&control->stopped);
		break;
	case KTHREAD_STATE_SUSPENDED:
		if (atomic_read(&control->suspend_request))
			complete(&control->suspend_ack);
		break;
	default:
		break;
	}

	/* Wake up threads waiting for state changes */
	wake_up_all(&control->state_wait);

	DEV_DBG("Thread state changed: %d -> %d\n", old_state, state);
}

static enum kthread_state get_thread_state(struct power_thread_control *control)
{
	if (!control)
		return KTHREAD_STATE_STOPPED;

	return atomic_read(&control->state);
}

static bool should_thread_stop(struct power_thread_control *control)
{
	if (!control)
		return true;

	/* Always check stop signals first */
	if (atomic_read(&control->should_stop) || kthread_should_stop())
		return true;

	/* During thread startup, don't check USB connection status to avoid premature exit */
	if (atomic_read(&control->state) == KTHREAD_STATE_STARTING)
		return false;

	/* For running threads, only stop if explicitly requested, not due to USB disconnection */
	/* USB disconnection should pause data collection, not terminate threads */
	return false;
}

static bool is_suspend_requested(struct power_thread_control *control)
{
	if (!control)
		return false;

	return atomic_read(&control->suspend_request);
}

static void ack_thread_suspend(struct power_thread_control *control)
{
	if (!control)
		return;

	set_thread_state(control, KTHREAD_STATE_SUSPENDED);
	DEV_DBG("Thread suspend acknowledged\n");
}

/* Enqueue power data packet */
static int enqueue_power_data(struct power_data_queue *queue, const struct power_data_packet *packet)
{
	unsigned long flags;
	int ret = 0;

	if (!queue || !packet) {
		pm_err("Invalid queue or packet pointer\n");
		return -EINVAL;
	}

	spin_lock_irqsave(&queue->lock, flags);

	/* Check if queue is full */
	if (queue->count >= POWER_DATA_QUEUE_SIZE) {
		pm_warn("Data queue is full, dropping packet for channel %d\n", packet->channel_id);
		/* If queue is consistently full, clear oldest entries to prevent deadlock */
		if (queue->count >= POWER_DATA_QUEUE_SIZE) {
			/* Remove oldest entry to make space */
			queue->head = (queue->head + 1) % POWER_DATA_QUEUE_SIZE;
			queue->count--;
			DEV_DBG("Removed oldest entry to prevent queue deadlock\n");
		} else {
			ret = -ENOSPC;
			goto unlock;
		}
	}

	/* Add packet to queue */
	queue->buffer[queue->tail].packet = *packet;
	queue->buffer[queue->tail].timestamp = jiffies;
	queue->tail = (queue->tail + 1) % POWER_DATA_QUEUE_SIZE;
	queue->count++;

	DEV_DBG("Enqueued data for channel %d, queue count: %d\n", packet->channel_id, queue->count);

unlock:
	spin_unlock_irqrestore(&queue->lock, flags);

	/* Wake up send thread if data was enqueued successfully */
	if (ret == 0) {
		wake_up_interruptible(&queue->wait_queue);
	}

	return ret;
}

/* Dequeue power data packet */
static int dequeue_power_data(struct power_data_queue *queue, struct power_data_packet *packet)
{
	unsigned long flags;
	int ret = 0;

	if (!queue || !packet) {
		pm_err("Invalid queue or packet pointer\n");
		return -EINVAL;
	}

	spin_lock_irqsave(&queue->lock, flags);

	/* Check if queue is empty */
	if (queue->count == 0) {
		ret = -ENODATA;
		goto unlock;
	}

	/* Get packet from queue */
	*packet = queue->buffer[queue->head].packet;
	queue->head = (queue->head + 1) % POWER_DATA_QUEUE_SIZE;
	queue->count--;

	DEV_DBG("Dequeued data for channel %d, queue count: %d\n", packet->channel_id, queue->count);

unlock:
	spin_unlock_irqrestore(&queue->lock, flags);
	return ret;
}

/* Clear all data from queue */
static void clear_data_queue(struct power_data_queue *queue)
{
	unsigned long flags;

	if (!queue) {
		pm_err("Invalid queue pointer\n");
		return;
	}

	spin_lock_irqsave(&queue->lock, flags);
	queue->head = 0;
	queue->tail = 0;
	queue->count = 0;
	spin_unlock_irqrestore(&queue->lock, flags);

	/* Wake up all threads waiting on this queue */
	wake_up_all(&queue->wait_queue);

	pm_info("Data queue cleared and waiters notified\n");
}

static int read_channel_sensor_data(struct power_monitor_device *pm_dev, int channel,
				    s32 *voltage_mv, s32 *current_ma,
				    bool *voltage_valid, bool *current_valid)
{
	char sensor_path[80];
	s32 value;
	int ret;
	int voltage_idx, current_idx;
	struct hwmon_sensor_map *map;

	*voltage_valid = false;
	*current_valid = false;
	*voltage_mv = 0;
	*current_ma = 0;

	/* Validate channel range */
	if (channel < 0 || channel >= MAX_POWER_CHANNELS)
		return -EINVAL;

	/* Use direct index access for O(1) performance */
	voltage_idx = pm_dev->channel_voltage_index[channel];
	current_idx = pm_dev->channel_current_index[channel];

	/* Read voltage sensor if available */
	if (voltage_idx >= 0 && voltage_idx < pm_dev->num_sensors) {
		map = &pm_dev->sensor_map[voltage_idx];
		snprintf(sensor_path, sizeof(sensor_path), "%s/in1_input", map->hwmon_path);
		ret = read_sysfs_value(sensor_path, &value);
		if (ret == 0) {
			*voltage_mv = value;
			*voltage_valid = true;
		}
	}
	msleep(2);
	/* Read current sensor if available */
	if (current_idx >= 0 && current_idx < pm_dev->num_sensors) {
		map = &pm_dev->sensor_map[current_idx];
		snprintf(sensor_path, sizeof(sensor_path), "%s/curr1_input", map->hwmon_path);
		ret = read_sysfs_value(sensor_path, &value);
		if (ret == 0) {
			*current_ma = value;
			*current_valid = true;
		}
	}

	msleep(2);
	return (*voltage_valid && *current_valid) ? 0 : -ENODATA;
}

/* Send power data via USB */
/* Dedicated send thread function */
static int power_send_thread_fn(void *data)
{
	struct power_monitor_device *pm_dev = (struct power_monitor_device *)data;
	struct power_data_packet packet;
	unsigned long flags;
	int ret;
	int queue_empty_count = 0;

	DEV_DBG("Send thread started\n");

	/* Set thread state to running */
	set_thread_state(&pm_dev->send_thread_control, KTHREAD_STATE_RUNNING);
	pm_dev->send_thread_last_activity = jiffies;

	while (!should_thread_stop(&pm_dev->send_thread_control)) {
		/* Handle suspend request */
		if (is_suspend_requested(&pm_dev->send_thread_control)) {
			set_thread_state(&pm_dev->send_thread_control, KTHREAD_STATE_SUSPENDED);
			ack_thread_suspend(&pm_dev->send_thread_control);

			/* Non-blocking check for resume or stop */
			while (get_thread_state(&pm_dev->send_thread_control) == KTHREAD_STATE_SUSPENDED &&
			       !should_thread_stop(&pm_dev->send_thread_control)) {
				msleep(1); /* 1ms delay */
			}

			if (should_thread_stop(&pm_dev->send_thread_control))
				break;

			set_thread_state(&pm_dev->send_thread_control, KTHREAD_STATE_RUNNING);
		}

		/* Update activity timestamp */
		pm_dev->send_thread_last_activity = jiffies;

		/* Check for kthread_stop signal */
		if (kthread_should_stop()) {
			DEV_DBG("Send thread received kthread_stop signal\n");
			break;
		}
		/* Non-blocking check for data in queue or stop signal */
		if (pm_dev->data_queue.count == 0 && !should_thread_stop(&pm_dev->send_thread_control)) {
			msleep(10); /* 10ms delay */
			continue;
		}
		ret = 0; /* Simulate successful condition check */

		/* Check stop conditions first */
		if (should_thread_stop(&pm_dev->send_thread_control)) {
			DEV_DBG("Send thread received stop signal\n");
			break;
		}

		/* Handle signal interruption */
		if (ret == -ERESTARTSYS) {
			DEV_DBG("Send thread interrupted by signal\n");
			continue;
		}

		/* Check if queue is empty */
		if (pm_dev->data_queue.count == 0) {
			queue_empty_count++;
			if (queue_empty_count % 50 == 0) {
				DEV_DBG("Send thread: queue empty for %d cycles\n", queue_empty_count);
			}
			continue;
		}

		queue_empty_count = 0;

		/* Check if device is connected */
		if (!atomic_read(&pm_dev->connected)) {
			DEV_DBG("Send thread: USB disconnected, waiting for connection\n");
			/* Wait for USB connection instead of clearing queue */
			msleep(100); /* 100ms delay */
			continue;
		}

		/* Process all available data in queue */
		while (dequeue_power_data(&pm_dev->data_queue, &packet) == 0) {
			/* Check stop conditions during processing */
			if (should_thread_stop(&pm_dev->send_thread_control)) {
				DEV_DBG("Send thread: stop signal during processing\n");
				goto thread_exit;
			}

			if (!atomic_read(&pm_dev->connected)) {
				DEV_DBG("Send thread: USB disconnected, skipping packet\n");
				break;
			}

			/* Prepare USB request */
			mutex_lock(&pm_dev->usb_mutex);
			if (pm_dev->in_req && pm_dev->in_req->buf &&
			    pm_dev->bulk_in_ep && pm_dev->bulk_in_ep->enabled) {
				/* Validate packet data before sending */
				if (sizeof(packet) != POWER_DATA_PACKET_SIZE) {
					pm_err("Packet size mismatch: %zu != %d\n", sizeof(packet), POWER_DATA_PACKET_SIZE);
					mutex_unlock(&pm_dev->usb_mutex);
					continue;
				}

				/* Clear buffer first to ensure clean state */
				memset(pm_dev->in_req->buf, 0, POWER_DATA_PACKET_SIZE);

				/* Copy packet data */
			memcpy(pm_dev->in_req->buf, &packet, sizeof(packet));
			pm_dev->in_req->length = sizeof(packet);
			pm_dev->in_req->actual = 0;
			pm_dev->in_req->status = -EINPROGRESS;
			pm_dev->in_req->zero = 0;

				/* Debug: Log detailed packet content for troubleshooting */
				DEV_DBG("Sending packet: ch=%d, power=%d (0x%08x), reserved=[0x%02x,0x%02x,0x%02x], size=%zu\n",
						packet.channel_id, le32_to_cpu(packet.power_mw), packet.power_mw,
						packet.reserved[0], packet.reserved[1], packet.reserved[2], sizeof(packet));

				/* Send the packet via USB */
				ret = usb_ep_queue(pm_dev->bulk_in_ep, pm_dev->in_req, GFP_KERNEL);
				if (ret < 0) {
					pm_err("Failed to queue USB request: %d\n", ret);
					/* Don't break on USB errors, continue processing */
				} else {
					DEV_DBG("USB request queued successfully, length=%d\n", pm_dev->in_req->length);
				}
			} else {
				DEV_DBG("Send thread: USB endpoints not available\n");
			}
			mutex_unlock(&pm_dev->usb_mutex);

			/* Update statistics */
			spin_lock_irqsave(&pm_dev->stats_lock, flags);
			pm_dev->stats.total_packets_sent++;
			pm_dev->stats.last_packet_time = jiffies;
			spin_unlock_irqrestore(&pm_dev->stats_lock, flags);

			/* Yield CPU to allow other threads to run */
			cond_resched();
		}
	}

thread_exit:
	DEV_DBG("Send thread exiting\n");

	/* Set final state and signal completion */
	set_thread_state(&pm_dev->send_thread_control, KTHREAD_STATE_STOPPED);
	complete(&pm_dev->send_thread_control.stopped);
	return 0;
}

/* Thread function for each power channel */
static int power_channel_thread_fn(void *data)
{
	struct power_channel_thread *thread = (struct power_channel_thread *)data;
	struct power_monitor_device *pm_dev = thread->pm_dev;
	int channel = thread->channel_id;
	s32 voltage_mv, current_ma, power_mw, prev_power_mw;
	bool voltage_valid, current_valid;
	struct power_channel_data *ch_data;
	struct power_data_packet packet;
	unsigned long flags;
	int ret;
	int sleep_count = 0;

	DEV_DBG("Channel %d thread started\n", channel);

	/* Set thread state to running */
	set_thread_state(&thread->control, KTHREAD_STATE_RUNNING);
	thread->last_activity = jiffies;

	while (!should_thread_stop(&thread->control)) {
		/* Handle suspend request */
		if (is_suspend_requested(&thread->control)) {
			set_thread_state(&thread->control, KTHREAD_STATE_SUSPENDED);
			ack_thread_suspend(&thread->control);

			/* Non-blocking check for resume or stop */
			while (get_thread_state(&thread->control) == KTHREAD_STATE_SUSPENDED &&
			       !should_thread_stop(&thread->control)) {
				msleep(1); /* 1ms delay */
			}

			if (should_thread_stop(&thread->control))
				break;

			set_thread_state(&thread->control, KTHREAD_STATE_RUNNING);
		}

		/* Update activity timestamp */
		thread->last_activity = jiffies;

		/* Check for kthread_stop signal */
		if (kthread_should_stop()) {
			DEV_DBG("Channel %d thread received kthread_stop signal\n", channel);
			break;
		}
		/* Non-blocking check for thread activation or stop signal */
		if (!thread->active && !should_thread_stop(&thread->control)) {
			msleep(10); /* 10ms delay */
			continue;
		}
		ret = 0; /* Simulate successful condition check */

		/* Check stop signal first */
		if (should_thread_stop(&thread->control)) {
			DEV_DBG("Channel %d thread received stop signal\n", channel);
			break;
		}

		/* Handle signal interruption */
		if (ret == -ERESTARTSYS) {
			DEV_DBG("Channel %d thread interrupted by signal\n", channel);
			continue;
		}

		if (!thread->active) {
			/* Brief delay to avoid busy waiting */
			msleep(50); /* 50ms delay */
			continue;
		}

		/* Wait for USB connection if not connected */
		if (!atomic_read(&pm_dev->connected)) {
			DEV_DBG("Channel %d: USB disconnected, waiting for connection\n", channel);
			/* Longer delay when waiting for USB connection */
			msleep(500); /* 500ms delay when waiting for USB */
			if (should_thread_stop(&thread->control))
				goto thread_exit;
			continue;
		}

		/* Read sensor data for this channel */
		ret = read_channel_sensor_data(pm_dev, channel,
					       &voltage_mv, &current_ma,
					       &voltage_valid, &current_valid);

		if (ret == 0) {
			/* Calculate power */
			power_mw = (current_ma * voltage_mv) / 1000;

			/* Get previous power value before lock */
			ch_data = &pm_dev->power_data[channel];
			prev_power_mw = ch_data->last_power_mw;

			/* Only update if power changed to reduce lock contention */
			if (power_mw != prev_power_mw) {
				/* Update channel data with lock protection */
				spin_lock_irqsave(&pm_dev->data_lock, flags);
				ch_data->voltage_mv = voltage_mv;
				ch_data->current_ma = current_ma;
				ch_data->voltage_valid = voltage_valid;
				ch_data->current_valid = current_valid;
				ch_data->power_mw = power_mw;
				ch_data->power_changed = true;
				spin_unlock_irqrestore(&pm_dev->data_lock, flags);

				/* Prepare packet for queue */
				packet.channel_id = channel;
				memset(packet.reserved, 0, sizeof(packet.reserved));
				packet.power_mw = cpu_to_le32(power_mw);

				/* Only enqueue data if USB is still connected */
				if (atomic_read(&pm_dev->connected)) {
					/* Enqueue data for USB transmission */
					enqueue_power_data(&pm_dev->data_queue, &packet);
				} else {
					DEV_DBG("Channel %d: USB disconnected during processing, skipping enqueue\n", channel);
				}
			}
		} else {
			/* Log sensor read errors occasionally */
			if (++sleep_count % 100 == 0) {
				DEV_DBG("Channel %d sensor read error: %d\n", channel, ret);
			}
		}

		/* Brief delay between sensor readings */
		msleep(2);
		if (should_thread_stop(&thread->control))
			goto thread_exit;
	}

thread_exit:
	DEV_DBG("Channel %d thread exiting\n", channel);

	/* Set final state and signal completion */
	set_thread_state(&thread->control, KTHREAD_STATE_STOPPED);
	complete(&thread->control.stopped);
	return 0;
}

/* Create and start threads for all channels */
static int create_channel_threads(struct power_monitor_device *pm_dev)
{
	int i, ret;
	char thread_name[32];

	for (i = 0; i < MAX_POWER_CHANNELS; i++) {
		struct power_channel_thread *thread = &pm_dev->channel_threads[i];

		/* Initialize thread structure */
		thread->pm_dev = pm_dev;
		thread->channel_id = i;
		thread->active = true; /* CRITICAL: Activate thread for data collection */
		init_thread_control(&thread->control);
		init_waitqueue_head(&thread->wait_queue);
		atomic_set(&thread->data_ready, 0);
		thread->last_activity = jiffies;
		smp_mb(); /* Ensure thread initialization is visible to all cores */

		/* Create thread */
		snprintf(thread_name, sizeof(thread_name), "pm_ch%d", i);
		thread->thread = kthread_create(power_channel_thread_fn, thread, thread_name);
		if (IS_ERR(thread->thread)) {
			ret = PTR_ERR(thread->thread);
			pr_err("Failed to create thread for channel %d: %d\n", i, ret);
			thread->thread = NULL;
			thread->active = false;
			/* Clean up previously created threads */
			stop_channel_threads(pm_dev);
			return ret;
		}

		/* Start the thread immediately after creation */
		wake_up_process(thread->thread);
		pm_info("Channel %d thread created and started\n", i);
	}

	atomic_set(&pm_dev->threads_active, 1);
	return 0;
}

/* Start all channel threads */
static void start_channel_threads(struct power_monitor_device *pm_dev)
{
	int i;

	/* First create threads if they don't exist */
	if (!atomic_read(&pm_dev->threads_active)) {
		create_channel_threads(pm_dev);
		return;
	}

	/* If threads exist but are stopped, recreate them */
	for (i = 0; i < MAX_POWER_CHANNELS; i++) {
		struct power_channel_thread *thread = &pm_dev->channel_threads[i];

		if (!thread->thread || !thread->active) {
			/* Thread was stopped, recreate it */
			if (thread->thread) {
				kthread_stop(thread->thread);
				thread->thread = NULL;
			}

			/* Reset thread state */
			init_thread_control(&thread->control);
			atomic_set(&thread->data_ready, 0);
			thread->active = true; /* CRITICAL: Activate thread for data collection */
			thread->last_activity = jiffies;
			smp_mb(); /* Ensure thread state reset is visible to all cores */

			/* Create new thread */
			thread->thread = kthread_create(power_channel_thread_fn, thread,
							"power_ch%d", i);
			if (IS_ERR(thread->thread)) {
				pm_err("Failed to create channel %d thread\n", i);
				thread->thread = NULL;
				thread->active = false;
				continue;
			}

			/* Start the thread */
			wake_up_process(thread->thread);
			pm_info("Channel %d thread restarted and activated\n", i);
		} else {
			/* Thread exists, ensure it's activated and wake it up */
			thread->active = true; /* CRITICAL: Ensure thread is activated */
			smp_mb(); /* Memory barrier for thread activation */
			wake_up_interruptible(&thread->wait_queue);
			pm_info("Channel %d thread activated and woken up\n", i);
		}
	}
}

/* Stop all channel threads */
static void stop_channel_threads_work(struct work_struct *work)
{
	struct power_monitor_device *pm_dev = container_of(work, struct power_monitor_device, stop_threads_work);
	int i;

	/* Acquire thread mutex to prevent race conditions */
	mutex_lock(&pm_dev->thread_mutex);

	DEV_DBG("Starting thread stop sequence\n");

	/* Clear data queue first to unblock waiting threads */
	clear_data_queue(&pm_dev->data_queue);

	/* First phase: signal all threads to stop */
	for (i = 0; i < MAX_POWER_CHANNELS; i++) {
		struct power_channel_thread *thread = &pm_dev->channel_threads[i];

		if (thread->thread) {
			/* Mark thread as inactive and signal to stop */
			thread->active = false;
			set_thread_state(&thread->control, KTHREAD_STATE_STOPPING);
			/* Memory barrier to ensure stop signal is visible to other cores */
			smp_mb();
			wake_up_interruptible(&thread->wait_queue);
			DEV_DBG("Signaled channel thread %d to stop\n", i);
		}
	}

	/* Stop send thread if active */
	if (pm_dev->send_thread) {
		struct task_struct *thread = pm_dev->send_thread;
		/* Clear pointer first to prevent race conditions */
		pm_dev->send_thread = NULL;
		set_thread_state(&pm_dev->send_thread_control, KTHREAD_STATE_STOPPING);
		/* Memory barrier to ensure thread state changes are visible */
		smp_mb();

		/* Wake up send thread to ensure it gets the signal */
		wake_up_interruptible_all(&pm_dev->data_queue.wait_queue);

		/* Check if thread is still valid before stopping */
		if (!IS_ERR_OR_NULL(thread) && thread->__state != TASK_DEAD) {
			int ret;
			unsigned long timeout = msecs_to_jiffies(1000); /* 1 second timeout */

			/* Wait for send thread completion with timeout */
			if (!wait_for_completion_timeout(&pm_dev->send_thread_control.stopped, timeout)) {
				pm_warn("Send thread completion timeout after 1000ms\n");
			} else {
				DEV_DBG("Send thread completed gracefully\n");
			}

			ret = kthread_stop(thread);
			if (ret) {
				pm_warn("Send thread stop returned %d\n", ret);
			} else {
				DEV_DBG("Send thread stopped successfully\n");
			}
		} else {
			DEV_DBG("Send thread already dead or invalid\n");
		}
	}

	/* Second phase: wait for channel threads to exit gracefully */
	for (i = 0; i < MAX_POWER_CHANNELS; i++) {
		struct power_channel_thread *thread = &pm_dev->channel_threads[i];

		if (thread->thread) {
			struct task_struct *task = thread->thread;
			/* Clear pointer first to prevent race conditions */
			thread->thread = NULL;

			/* Check if thread is still valid before stopping */
			if (!IS_ERR_OR_NULL(task) && task->__state != TASK_DEAD) {
				int ret;
				unsigned long timeout = msecs_to_jiffies(1000); /* 1 second timeout */

				/* Wait for thread completion with timeout */
			if (!wait_for_completion_timeout(&thread->control.stopped, timeout)) {
				pm_warn("Channel thread %d completion timeout after 1000ms\n", i);
			} else {
				DEV_DBG("Channel thread %d completed gracefully\n", i);
			}

			ret = kthread_stop(task);
			if (ret) {
				pm_warn("Channel thread %d stop returned %d\n", i, ret);
			} else {
				DEV_DBG("Channel thread %d stopped successfully\n", i);
			}
		} else {
				DEV_DBG("Channel thread %d already dead or invalid\n", i);
			}
			/* Reset thread state with memory barrier */
			thread->active = false;
			init_thread_control(&thread->control);
			thread->last_activity = jiffies;
			smp_mb(); /* Ensure state reset is visible to all cores */
		}
	}

	/* Mark all threads as inactive */
	atomic_set(&pm_dev->threads_active, 0);

	DEV_DBG("Thread stop sequence completed\n");

	/* Release thread mutex */
	mutex_unlock(&pm_dev->thread_mutex);
}

/* Create dedicated send thread */
static int create_send_thread(struct power_monitor_device *pm_dev)
{
	if (!pm_dev) {
		pm_err("Invalid pm_dev\n");
		return -EINVAL;
	}

	/* Initialize send thread control */
	init_thread_control(&pm_dev->send_thread_control);
	pm_dev->send_thread_last_activity = jiffies;

	/* Create send thread */
	pm_dev->send_thread = kthread_create(power_send_thread_fn, pm_dev, "pm_send");
	if (IS_ERR(pm_dev->send_thread)) {
		int ret = PTR_ERR(pm_dev->send_thread);
		pm_err("Failed to create send thread: %d\n", ret);
		pm_dev->send_thread = NULL;
		return ret;
	}

	/* Start the send thread */
	wake_up_process(pm_dev->send_thread);
	DEV_DBG("Send thread created and started\n");

	return 0;
}

/* Stop dedicated send thread */
static void stop_send_thread(struct power_monitor_device *pm_dev)
{
	if (!pm_dev) {
		pm_err("Invalid pm_dev\n");
		return;
	}

	/* Signal thread to stop */
	set_thread_state(&pm_dev->send_thread_control, KTHREAD_STATE_STOPPING);

	/* Wake up thread if it's waiting */
	wake_up_interruptible(&pm_dev->data_queue.wait_queue);

	/* Note: Actual thread stopping will be handled by stop_threads_work
	 * to avoid scheduling while atomic in USB disconnect context */
}

/* Work function to create send thread in non-atomic context */
static void create_send_thread_work_fn(struct work_struct *work)
{
	struct power_monitor_device *pm_dev = container_of(work, struct power_monitor_device, create_send_thread_work);
	int ret;

	ret = create_send_thread(pm_dev);
	if (ret) {
		pm_err("Failed to create send thread in work function: %d\n", ret);
		return;
	}

	/* Start channel threads after send thread is ready */
	start_channel_threads(pm_dev);
}

static void stop_channel_threads(struct power_monitor_device *pm_dev)
{
	atomic_set(&pm_dev->threads_active, 0);

	/* Schedule thread stopping in non-atomic context to avoid scheduling while atomic */
	schedule_work(&pm_dev->stop_threads_work);
}

/* USB transfer completion callbacks */
static void bulk_in_complete(struct usb_ep *ep, struct usb_request *req)
{
	struct power_monitor_device *pm_dev = req->context;
	struct power_channel_data *ch_data;
	unsigned long flags;
	int pending_ch;
	if (!pm_dev) {
		return;
	}

	/* Debug: Check actual transfer length */
	if (req->actual == 0) {
		pm_err("USB transfer completed with 0 bytes (expected %u), status=%d\n",
		       req->length, req->status);
	} else if (req->actual != req->length) {
		pm_err("USB transfer partial: actual=%u, expected=%u, status=%d\n",
		       req->actual, req->length, req->status);
	}

	/* Get pending channel info and reset transfer status with data_lock */
	spin_lock_irqsave(&pm_dev->data_lock, flags);
	pending_ch = pm_dev->pending_channel;
	/* Reset transfer status */
	pm_dev->usb_transfer_busy = false;
	pm_dev->pending_channel = -1;
	spin_unlock_irqrestore(&pm_dev->data_lock, flags);

	if (req->status == 0) {
		/* Check if we actually sent the expected amount of data */
		if (req->actual == 0) {
			/* Zero-length packet sent - this is the problem! */
			pm_err("Zero-length packet sent for channel %d\n", pending_ch);
			/* Update error statistics */
			spin_lock_irqsave(&pm_dev->stats_lock, flags);
			pm_dev->stats.error_count++;
			spin_unlock_irqrestore(&pm_dev->stats_lock, flags);
			return;
		} else if (req->actual != sizeof(struct power_data_packet)) {
			/* Partial packet sent */
			pm_err("Partial packet sent: %u bytes (expected %zu)\n",
			       req->actual, sizeof(struct power_data_packet));
			/* Update error statistics */
			spin_lock_irqsave(&pm_dev->stats_lock, flags);
			pm_dev->stats.error_count++;
			spin_unlock_irqrestore(&pm_dev->stats_lock, flags);
			return;
		}

		/* Successful transfer - update data with data_lock */
		if (pending_ch >= 0 && pending_ch < MAX_POWER_CHANNELS) {
			spin_lock_irqsave(&pm_dev->data_lock, flags);
			ch_data = &pm_dev->power_data[pending_ch];
			ch_data->last_power_mw = ch_data->power_mw;
			ch_data->power_changed = false;  /* Reset change flag */
			spin_unlock_irqrestore(&pm_dev->data_lock, flags);
		}
		/* Update statistics with stats_lock */
		spin_lock_irqsave(&pm_dev->stats_lock, flags);
		pm_dev->stats.total_packets_sent++;
		pm_dev->stats.last_packet_time = jiffies;
		spin_unlock_irqrestore(&pm_dev->stats_lock, flags);
	} else {
		/* Transfer failed - update error count with stats_lock */
		pm_err("USB transfer failed: status=%d, actual=%u, length=%u\n",
		       req->status, req->actual, req->length);
		spin_lock_irqsave(&pm_dev->stats_lock, flags);
		pm_dev->stats.error_count++;
		spin_unlock_irqrestore(&pm_dev->stats_lock, flags);
	}

	/* Clear request state to ensure clean state for next transfer */
	req->actual = 0;
	req->status = -EINPROGRESS;
}

static void bulk_out_complete(struct usb_ep *ep, struct usb_request *req)
{
	/* Transfer completion handling */
}

/* USB Function Operations */
static int power_monitor_bind(struct usb_configuration *c, struct usb_function *f)
{
	struct power_monitor_device *pm_dev = func_to_pm_dev(f);
	struct usb_composite_dev *cdev = c->cdev;
	int ret;

	pm_info("Binding USB function\n");

	/* Allocate interface ID */
	ret = usb_interface_id(c, f);
	if (ret < 0) {
		pm_err("Failed to allocate interface ID: %d\n", ret);
		return ret;
	}
	power_monitor_intf_desc.bInterfaceNumber = ret;
	pm_info("Allocated interface ID: %d\n", ret);

	/* Assign string descriptor */
	ret = usb_string_id(cdev);
	if (ret < 0) {
		pm_err("Failed to allocate string ID: %d\n", ret);
		return ret;
	}
	power_monitor_strings[0].id = ret;
	power_monitor_intf_desc.iInterface = ret;
	pm_info("Allocated string ID: %d\n", ret);

	/* Find and configure endpoints */
	pm_dev->bulk_in_ep = usb_ep_autoconfig(cdev->gadget, &power_monitor_bulk_in_desc);
	if (!pm_dev->bulk_in_ep) {
		pm_err("Failed to find bulk IN endpoint\n");
		return -ENODEV;
	}
	pm_info("Configured bulk IN endpoint: %s\n", pm_dev->bulk_in_ep->name);

	pm_dev->bulk_out_ep = usb_ep_autoconfig(cdev->gadget, &power_monitor_bulk_out_desc);
	if (!pm_dev->bulk_out_ep) {
		pm_err("Failed to find bulk OUT endpoint\n");
		return -ENODEV;
	}
	pm_info("Configured bulk OUT endpoint: %s\n", pm_dev->bulk_out_ep->name);

	/* Allocate USB requests */
	pm_dev->in_req = usb_ep_alloc_request(pm_dev->bulk_in_ep, GFP_KERNEL);
	if (!pm_dev->in_req) {
		pm_err("Failed to allocate IN request\n");
		return -ENOMEM;
	}

	pm_dev->out_req = usb_ep_alloc_request(pm_dev->bulk_out_ep, GFP_KERNEL);
	if (!pm_dev->out_req) {
		pm_err("Failed to allocate OUT request\n");
		usb_ep_free_request(pm_dev->bulk_in_ep, pm_dev->in_req);
		return -ENOMEM;
	}

	/* Allocate buffers */
	pm_dev->in_req->buf = kmalloc(POWER_DATA_PACKET_SIZE, GFP_KERNEL);
	pm_dev->out_req->buf = kmalloc(512, GFP_KERNEL);

	if (!pm_dev->in_req->buf || !pm_dev->out_req->buf) {
		pm_err("Failed to allocate request buffers\n");
		ret = -ENOMEM;
		goto err_free_req;
	}

	/* Set up request callbacks */
	pm_dev->in_req->complete = bulk_in_complete;
	pm_dev->in_req->context = pm_dev;
	pm_dev->out_req->complete = bulk_out_complete;
	pm_dev->out_req->context = pm_dev;

	/* Copy descriptors */
	f->fs_descriptors = usb_copy_descriptors(power_monitor_fs_descs);
	if (!f->fs_descriptors) {
		ret = -ENOMEM;
		goto err_free_buf;
	}

	f->hs_descriptors = usb_copy_descriptors(power_monitor_hs_descs);
	if (!f->hs_descriptors) {
		ret = -ENOMEM;
		goto err_free_fs_descs;
	}

	pm_info("USB function bound successfully (INTEG-001)\n");
	pm_dev->stats.init_time = jiffies;
	return 0;

err_free_fs_descs:
	usb_free_descriptors(f->fs_descriptors);
err_free_buf:
	kfree(pm_dev->in_req->buf);
	kfree(pm_dev->out_req->buf);
err_free_req:
	usb_ep_free_request(pm_dev->bulk_in_ep, pm_dev->in_req);
	usb_ep_free_request(pm_dev->bulk_out_ep, pm_dev->out_req);
	return ret;
}

static void power_monitor_unbind(struct usb_configuration *c, struct usb_function *f)
{
	struct power_monitor_device *pm_dev = func_to_pm_dev(f);

	pm_info("Unbinding USB function\n");

	/* Print final statistics */
	if (pm_dev) {
		pm_info("Final stats: sent=%llu, errors=%llu, uptime=%u ms\n",
			pm_dev->stats.total_packets_sent,
			pm_dev->stats.error_count,
			jiffies_to_msecs(jiffies - pm_dev->stats.start_time));
	}

	/* Free descriptors */
	if (f->hs_descriptors)
		usb_free_descriptors(f->hs_descriptors);
	if (f->fs_descriptors)
		usb_free_descriptors(f->fs_descriptors);

	if (pm_dev->in_req) {
		kfree(pm_dev->in_req->buf);
		usb_ep_free_request(pm_dev->bulk_in_ep, pm_dev->in_req);
	}

	if (pm_dev->out_req) {
		kfree(pm_dev->out_req->buf);
		usb_ep_free_request(pm_dev->bulk_out_ep, pm_dev->out_req);
	}
}

static int power_monitor_set_alt(struct usb_function *f, unsigned intf, unsigned alt)
{
	struct power_monitor_device *pm_dev = func_to_pm_dev(f);
	struct usb_composite_dev *cdev = f->config->cdev;
	int ret;

	pm_info("Set alt interface %u alt %u\n", intf, alt);

	if (alt != 0)
		return -EINVAL;

	/* Enable endpoints */
	ret = config_ep_by_speed(cdev->gadget, f, pm_dev->bulk_in_ep);
	if (ret) {
		pm_err("Failed to config bulk in ep: %d\n", ret);
		return ret;
	}

	ret = usb_ep_enable(pm_dev->bulk_in_ep);
	if (ret) {
		pm_err("Failed to enable bulk in ep: %d\n", ret);
		return ret;
	}

	ret = config_ep_by_speed(cdev->gadget, f, pm_dev->bulk_out_ep);
	if (ret) {
		pm_err("Failed to config bulk out ep: %d\n", ret);
		goto err_disable_in;
	}

	ret = usb_ep_enable(pm_dev->bulk_out_ep);
	if (ret) {
		pm_err("Failed to enable bulk out ep: %d\n", ret);
		goto err_disable_in;
	}

	/* Submit OUT request for receiving data from host */
	if (pm_dev->out_req) {
		ret = usb_ep_queue(pm_dev->bulk_out_ep, pm_dev->out_req, GFP_ATOMIC);
		if (ret) {
			pm_err("Failed to queue OUT request: %d\n", ret);
			goto err_disable_out;
		}
		pm_info("OUT request queued successfully\n");
	}

	/* Mark as connected and start work queue */
	atomic_set(&pm_dev->connected, 1);
	/* Memory barrier to ensure connection state is visible to all cores */
	smp_mb();

	/* Clear data queue to start fresh on USB connection */
	clear_data_queue(&pm_dev->data_queue);

	/* Schedule send thread creation in work queue to avoid atomic context */
	queue_work(pm_dev->wq, &pm_dev->create_send_thread_work);

	pm_info("Power Monitor function enabled\n");
	return 0;

err_disable_out:
	usb_ep_disable(pm_dev->bulk_out_ep);
err_disable_in:
	usb_ep_disable(pm_dev->bulk_in_ep);
	return ret;
}

static void power_monitor_disable(struct usb_function *f)
{
	struct power_monitor_device *pm_dev = func_to_pm_dev(f);

	pm_info("Power Monitor function disabled\n");

	/* Mark as disconnected */
	atomic_set(&pm_dev->connected, 0);
	/* Memory barrier to ensure disconnection state is visible to all cores */
	smp_mb();

	/* Stop send thread */
	stop_send_thread(pm_dev);

	/* Stop channel threads */
	stop_channel_threads(pm_dev);

	/* Disable endpoints */
	if (pm_dev->bulk_in_ep && pm_dev->bulk_in_ep->enabled) {
		usb_ep_disable(pm_dev->bulk_in_ep);
	}
	if (pm_dev->bulk_out_ep && pm_dev->bulk_out_ep->enabled) {
		usb_ep_disable(pm_dev->bulk_out_ep);
	}

	pm_dev->stats.disconnect_count++;
	pm_info("Function disabled successfully\n");
}

/* USB gadget suspend callback */
static void power_monitor_suspend(struct usb_function *f)
{
	struct power_monitor_device *pm_dev = func_to_pm_dev(f);
	int i; /* Declare variable at function start for C90 compatibility */

	pm_info("Power monitor suspend\n");

	/* Mark as disconnected to stop data processing */
	atomic_set(&pm_dev->connected, 0);
	/* Add memory barrier to ensure visibility across cores */
	smp_mb();

	/* Clear data queue FIRST to prevent deadlock from full queue */
	clear_data_queue(&pm_dev->data_queue);
	wake_up_interruptible_all(&pm_dev->data_queue.wait_queue);

	/* Synchronously stop all threads to ensure proper cleanup */
	/* First phase: signal all threads to stop */
	for (i = 0; i < MAX_POWER_CHANNELS; i++) {
		struct power_channel_thread *thread = &pm_dev->channel_threads[i];

		if (thread->thread) {
			/* Mark thread as inactive and signal to stop */
			thread->active = false;
			set_thread_state(&thread->control, KTHREAD_STATE_STOPPING);
			/* Memory barrier to ensure stop signal is visible to other cores */
			smp_mb();
			wake_up_interruptible(&thread->wait_queue);
			pm_debug("Signaled channel thread %d to stop\n", i);
		}
	}

	/* Stop send thread if active */
	if (pm_dev->send_thread) {
		set_thread_state(&pm_dev->send_thread_control, KTHREAD_STATE_STOPPING);
		/* Memory barrier to ensure thread state changes are visible */
		smp_mb();
		/* Wake up send thread to ensure it gets the signal */
		wake_up_interruptible_all(&pm_dev->data_queue.wait_queue);
	}

	/* Second phase: Wait for threads to exit using polling mechanism */
	/* Wait for channel threads to complete */
	for (i = 0; i < MAX_POWER_CHANNELS; i++) {
		struct power_channel_thread *thread = &pm_dev->channel_threads[i];
		if (thread->thread) {
			unsigned long timeout = jiffies + msecs_to_jiffies(1000); /* 1 second timeout */
			bool thread_exited = false;

			/* Clear pointer to prevent race conditions */
			thread->thread = NULL;

			/* Poll for thread completion without sleeping */
			while (time_before(jiffies, timeout)) {
				if (get_thread_state(&thread->control) == KTHREAD_STATE_STOPPED) {
					thread_exited = true;
					break;
				}
				/* Brief delay using udelay instead of msleep */
				udelay(1000); /* 1ms delay */
				/* Memory barrier to ensure state visibility */
				smp_mb();
			}

			if (!thread_exited) {
				pm_warn("Channel thread %d did not exit within timeout\n", i);
				/* Cannot call kthread_stop in atomic context - force set state to stopped */
				set_thread_state(&thread->control, KTHREAD_STATE_STOPPED);
			} else {
				pm_debug("Channel thread %d exited successfully\n", i);
			}

			/* Reset thread state */
			thread->active = false;
			init_thread_control(&thread->control);
			thread->last_activity = jiffies;
		}
	}

	/* Wait for send thread to complete */
	if (pm_dev->send_thread) {
		unsigned long timeout = jiffies + msecs_to_jiffies(1000); /* 1 second timeout */
		bool thread_exited = false;

		/* Clear pointer to prevent race conditions */
		pm_dev->send_thread = NULL;

		/* Poll for send thread completion without sleeping */
		while (time_before(jiffies, timeout)) {
			if (get_thread_state(&pm_dev->send_thread_control) == KTHREAD_STATE_STOPPED) {
				thread_exited = true;
				break;
			}
			/* Brief delay using udelay instead of msleep */
			udelay(1000); /* 1ms delay */
			/* Memory barrier to ensure state visibility */
			smp_mb();
		}

		if (!thread_exited) {
			pm_warn("Send thread did not exit within timeout\n");
			/* Cannot call kthread_stop in atomic context - force set state to stopped */
			set_thread_state(&pm_dev->send_thread_control, KTHREAD_STATE_STOPPED);
		} else {
			pm_debug("Send thread exited successfully\n");
		}

		/* Reset send thread state */
		init_thread_control(&pm_dev->send_thread_control);
		pm_dev->send_thread_last_activity = jiffies;
	}

	/* Reset thread state atomically */
	atomic_set(&pm_dev->threads_active, 0);
	smp_mb(); /* Ensure thread state changes are visible */

	/* Clear data queue to prevent stale data after resume and wake up waiting threads */
	clear_data_queue(&pm_dev->data_queue);
	wake_up_interruptible_all(&pm_dev->data_queue.wait_queue);

	/* Cancel any pending USB requests before disabling endpoints */
	if (pm_dev->in_req && pm_dev->bulk_in_ep) {
		usb_ep_dequeue(pm_dev->bulk_in_ep, pm_dev->in_req);
		pm_info("Cancelled pending IN request\n");
	}
	if (pm_dev->out_req && pm_dev->bulk_out_ep) {
		usb_ep_dequeue(pm_dev->bulk_out_ep, pm_dev->out_req);
		pm_info("Cancelled pending OUT request\n");
	}

	/* Allow brief time for USB transfers to complete - use udelay for minimal delay */
	udelay(100); /* 100 microseconds - much shorter than mdelay(50) */

	/* Disable USB endpoints to prevent transfer errors */
	if (pm_dev->bulk_in_ep && pm_dev->bulk_in_ep->enabled) {
		usb_ep_disable(pm_dev->bulk_in_ep);
		pm_info("Bulk IN endpoint disabled\n");
	}
	if (pm_dev->bulk_out_ep && pm_dev->bulk_out_ep->enabled) {
		usb_ep_disable(pm_dev->bulk_out_ep);
		pm_info("Bulk OUT endpoint disabled\n");
	}

	/* Clear USB transfer busy state to ensure clean resume */
	pm_dev->usb_transfer_busy = false;
	pm_dev->pending_channel = -1;

	pm_info("Power monitor suspended successfully\n");
	pm_dev->stats.suspend_count++;
}

/* USB gadget resume callback */
static void power_monitor_resume(struct usb_function *f)
{
	struct power_monitor_device *pm_dev = func_to_pm_dev(f);
	struct usb_composite_dev *cdev = f->config->cdev;
	int ret;
	int i; /* Declare variable at function start for C90 compatibility */

	pm_info("Power monitor resume\n");

	/* Re-enable USB endpoints */
	if (pm_dev->bulk_in_ep && !pm_dev->bulk_in_ep->enabled) {
		ret = config_ep_by_speed(cdev->gadget, f, pm_dev->bulk_in_ep);
		if (ret) {
			pm_err("Failed to config bulk IN endpoint: %d\n", ret);
			return;
		}
		ret = usb_ep_enable(pm_dev->bulk_in_ep);
		if (ret) {
			pm_err("Failed to enable bulk IN endpoint: %d\n", ret);
			return;
		}
		pm_info("Bulk IN endpoint re-enabled\n");
	}

	if (pm_dev->bulk_out_ep && !pm_dev->bulk_out_ep->enabled) {
		ret = config_ep_by_speed(cdev->gadget, f, pm_dev->bulk_out_ep);
		if (ret) {
			pm_err("Failed to config bulk OUT endpoint: %d\n", ret);
			return;
		}
		ret = usb_ep_enable(pm_dev->bulk_out_ep);
		if (ret) {
			pm_err("Failed to enable bulk OUT endpoint: %d\n", ret);
			return;
		}
		pm_info("Bulk OUT endpoint re-enabled\n");
	}

	/* Re-initialize USB request buffers after resume */
	if (pm_dev->in_req && pm_dev->in_req->buf) {
		/* Clear the IN request buffer to ensure clean state */
		memset(pm_dev->in_req->buf, 0, POWER_DATA_PACKET_SIZE);
		pm_dev->in_req->length = 0;
		pm_dev->in_req->actual = 0;
		pm_dev->in_req->status = 0;
		pm_info("IN request buffer re-initialized\n");
	}

	if (pm_dev->out_req && pm_dev->out_req->buf) {
		/* Clear the OUT request buffer */
		memset(pm_dev->out_req->buf, 0, 512);
		pm_dev->out_req->length = 0;
		pm_dev->out_req->actual = 0;
		pm_dev->out_req->status = 0;
	}

	/* Re-submit USB requests for communication */
	if (pm_dev->out_req && pm_dev->bulk_out_ep && pm_dev->bulk_out_ep->enabled) {
		ret = usb_ep_queue(pm_dev->bulk_out_ep, pm_dev->out_req, GFP_ATOMIC);
		if (ret) {
			pm_warn("Failed to re-queue OUT request: %d\n", ret);
		} else {
			pm_info("OUT request re-queued successfully\n");
		}
	}

	/* Clear any transfer busy state */
	pm_dev->usb_transfer_busy = false;
	pm_dev->pending_channel = -1;

	/* Mark as connected to resume data processing */
	atomic_set(&pm_dev->connected, 1);

	/* Ensure all thread states are properly reset */
	atomic_set(&pm_dev->threads_active, 0);
	init_thread_control(&pm_dev->send_thread_control);
	pm_dev->send_thread_last_activity = jiffies;

	/* Reset channel thread states for proper resume */
	for (i = 0; i < MAX_POWER_CHANNELS; i++) {
		struct power_channel_thread *thread = &pm_dev->channel_threads[i];
		thread->active = false;
		init_thread_control(&thread->control);
		thread->last_activity = jiffies;
	}

	/* Restart send thread first with delay to ensure proper initialization */
	queue_work(pm_dev->wq, &pm_dev->create_send_thread_work);

	/* Restart channel threads to resume data collection */
	start_channel_threads(pm_dev);

	/* Clear data queue after threads are started to avoid data loss */
	/* Note: Keeping existing data in queue for continuity after resume */
	DEV_DBG("Resume: keeping %d packets in queue for continuity\n", pm_dev->data_queue.count);

	pm_info("Power monitor resumed successfully\n");
	pm_dev->stats.resume_count++;
}

/* USB setup function for control requests */
static int power_monitor_setup(struct usb_function *f, const struct usb_ctrlrequest *ctrl)
{
	struct usb_composite_dev *cdev = f->config->cdev;
	struct usb_request *req = cdev->req;
	u16 w_index = le16_to_cpu(ctrl->wIndex);
	u16 w_value = le16_to_cpu(ctrl->wValue);
	u16 w_length = le16_to_cpu(ctrl->wLength);
	int ret = -EOPNOTSUPP;

	pm_info("Setup request: bRequestType=0x%02x, bRequest=0x%02x, wValue=0x%04x, wIndex=0x%04x, wLength=%u\n",
			ctrl->bRequestType, ctrl->bRequest, w_value, w_index, w_length);

	/* Handle standard interface requests */
	switch (ctrl->bRequestType & USB_TYPE_MASK) {
	case USB_TYPE_STANDARD:
		switch (ctrl->bRequest) {
		case USB_REQ_GET_INTERFACE:
			if (w_length != 1)
				break;
			*(u8 *)req->buf = 0;
			req->length = 1;
			ret = usb_ep_queue(cdev->gadget->ep0, req, GFP_ATOMIC);
			if (ret < 0)
				pm_err("Failed to queue GET_INTERFACE response: %d\n", ret);
			else
				ret = 0;
			break;
		case USB_REQ_SET_INTERFACE:
			if (w_value != 0 || w_index != power_monitor_intf_desc.bInterfaceNumber)
				break;
			ret = 0;
			break;
		}
		break;
	case USB_TYPE_VENDOR:
		/* Handle vendor-specific requests if needed */
		pm_info("Vendor request not implemented\n");
		break;
	}

	if (ret < 0)
		pm_info("Setup request not handled: %d\n", ret);

	return ret;
}

static void power_monitor_free_func(struct usb_function *f)
{
	struct power_monitor_device *pm_dev = func_to_pm_dev(f);

	pm_info("Power Monitor: free_func called\n");

	/* Stop and cleanup channel threads */
	stop_channel_threads(pm_dev);

	/* Destroy workqueue */
	if (pm_dev->wq) {
		destroy_workqueue(pm_dev->wq);
		pm_dev->wq = NULL;
	}

	/* Clear global reference */
	if (g_pm_dev == pm_dev)
		g_pm_dev = NULL;

	/* Free the device structure */
	kfree(pm_dev);
}

/* USB Function operations */
static struct usb_function *power_monitor_alloc_func(struct usb_function_instance *fi)
{
	struct f_power_monitor *f_pm = to_f_power_monitor(fi);
	struct power_monitor_device *pm_dev;
	int ret;

	pm_info("Power Monitor: power_monitor_alloc_func called\n");

	pm_dev = kzalloc(sizeof(*pm_dev), GFP_KERNEL);
	if (!pm_dev)
		return ERR_PTR(-ENOMEM);

	/* Initialize work queue */
	INIT_WORK(&pm_dev->stop_threads_work, stop_channel_threads_work);
	INIT_WORK(&pm_dev->create_send_thread_work, create_send_thread_work_fn);
	spin_lock_init(&pm_dev->data_lock);     /* Protects power_data array */
	mutex_init(&pm_dev->usb_mutex);         /* Protects USB transfer resources */
	mutex_init(&pm_dev->thread_mutex);      /* Protects thread pointer access */
	spin_lock_init(&pm_dev->stats_lock);     /* Protects statistics data */
	atomic_set(&pm_dev->connected, 0);
	atomic_set(&pm_dev->threads_active, 0);

	/* Initialize data queue - CRITICAL: This was missing and caused NULL pointer dereference */
	memset(&pm_dev->data_queue, 0, sizeof(pm_dev->data_queue));
	pm_dev->data_queue.head = 0;
	pm_dev->data_queue.tail = 0;
	pm_dev->data_queue.count = 0;
	spin_lock_init(&pm_dev->data_queue.lock);
	init_waitqueue_head(&pm_dev->data_queue.wait_queue);

	/* Initialize send thread control */
	init_thread_control(&pm_dev->send_thread_control);
	pm_dev->send_thread_last_activity = jiffies;

	/* Create workqueue */
	pm_dev->wq = alloc_workqueue("power_monitor_wq", WQ_MEM_RECLAIM, 0);
	if (!pm_dev->wq) {
		kfree(pm_dev);
		return ERR_PTR(-ENOMEM);
	}

	/* Initialize sensor mapping */
	ret = build_sensor_mapping(pm_dev);
	if (ret) {
		pr_err("Power Monitor: failed to build sensor mapping\n");
		destroy_workqueue(pm_dev->wq);
		kfree(pm_dev);
		return ERR_PTR(ret);
	}

	f_pm->pm_dev = pm_dev;
	g_pm_dev = pm_dev;

	/* Create channel threads */
	ret = create_channel_threads(pm_dev);
	if (ret) {
		pr_err("Failed to create channel threads: %d\n", ret);
		destroy_workqueue(pm_dev->wq);
		kfree(pm_dev);
		return ERR_PTR(ret);
	}

	/* Setup function structure */
	pm_dev->f.name = "power_monitor";
	pm_dev->f.strings = power_monitor_stringtabs;
	pm_dev->f.bind = power_monitor_bind;
	pm_dev->f.unbind = power_monitor_unbind;
	pm_dev->f.set_alt = power_monitor_set_alt;
	pm_dev->f.disable = power_monitor_disable;
	pm_dev->f.suspend = power_monitor_suspend;
	pm_dev->f.resume = power_monitor_resume;
	pm_dev->f.setup = power_monitor_setup;
	pm_dev->f.free_func = power_monitor_free_func;

	/* Descriptor arrays will be set in bind function */
	return &pm_dev->f;
}

static void power_monitor_free_inst(struct usb_function_instance *fi)
{
	struct f_power_monitor *f_pm = to_f_power_monitor(fi);

	pm_info("Power Monitor: power_monitor_free_inst called\n");

	kfree(f_pm);
}

static void power_monitor_release(struct config_item *item)
{
	struct usb_function_instance *fi = container_of(to_config_group(item),
							struct usb_function_instance, group);
	power_monitor_free_inst(fi);
}

/* ConfigFS support structures */
static struct configfs_item_operations power_monitor_item_ops = {
	.release = power_monitor_release,
};

static struct config_item_type power_monitor_func_type = {
	.ct_item_ops = &power_monitor_item_ops,
	.ct_owner = THIS_MODULE,
};

static struct usb_function_instance *power_monitor_alloc_inst(void)
{
	struct f_power_monitor *f_pm;

	pm_info("Power Monitor: power_monitor_alloc_inst called\n");

	f_pm = kzalloc(sizeof(*f_pm), GFP_KERNEL);
	if (!f_pm)
		return ERR_PTR(-ENOMEM);

	/* Initialize configfs support */
	config_group_init_type_name(&f_pm->func_inst.group, "", &power_monitor_func_type);

	f_pm->func_inst.free_func_inst = power_monitor_free_inst;

	return &f_pm->func_inst;
}

DECLARE_USB_FUNCTION_INIT(power_monitor, power_monitor_alloc_inst, power_monitor_alloc_func);

MODULE_AUTHOR("fanqinghua <fanqinghua@allwinnertech.com>");
MODULE_DESCRIPTION("USB Power Monitor Device Driver");
MODULE_VERSION(DRIVER_VERSION);
MODULE_LICENSE("GPL v2");
MODULE_IMPORT_NS(VFS_internal_I_am_really_a_filesystem_and_am_NOT_a_driver);