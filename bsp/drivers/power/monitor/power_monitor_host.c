/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner USB Power Monitor Host Driver.
 *
 * Copyright (C) 2019 Allwinner Technology, Inc.
 *	fanqinghua <fanqinghua@allwinnertech.com>
 *
 * Supplied USB Power Monitor Host Driver.
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License version 2 as
 * published by the Free Software Foundation.
 */

#include <linux/module.h>
#include <linux/kernel.h>
#include <linux/init.h>
#include <linux/slab.h>
#include <linux/usb.h>
#include <linux/mutex.h>
#include "power_monitor_usb.h"

#define CREATE_TRACE_POINTS
#include "power_monitor_trace.h"

#define DRIVER_NAME		"power_monitor_host"
#define DRIVER_VERSION		"1.0.2"
#define DRIVER_DESC		"USB Power Monitor Host Driver"

static int dbg_enable;
module_param_named(dbg_level, dbg_enable, int, 0644);

#define HOST_DBG(args...) \
	do { \
		if (dbg_enable) { \
			pr_debug(args); \
		} \
	} while (0)

/* USB device table */
static const struct usb_device_id power_monitor_table[] = {
	{ USB_DEVICE(POWER_MONITOR_VENDOR_ID, POWER_MONITOR_PRODUCT_ID) },
	{ }
};
MODULE_DEVICE_TABLE(usb, power_monitor_table);

/* Power monitor host device structure */
struct power_monitor_host {
	struct usb_device	*udev;
	struct usb_interface	*interface;
	struct usb_endpoint_descriptor *bulk_in_endp;

	/* USB transfer */
	struct urb		*bulk_in_urb;
	unsigned char		*bulk_in_buffer;
	size_t			bulk_in_size;

	/* Device status */
	bool			connected;
	struct mutex		io_mutex;

	/* Statistics */
	struct {
		u64		total_packets_received;
		u64		total_trace_events;
		u64		error_count;
		u64		successful_transfers;
		u64		failed_transfers;
		unsigned long	last_packet_time;
		unsigned long	start_time;
		unsigned long	init_time;
	} stats;
};

/* Process received power data and output to trace events (TRACE-EVENT-001) */
static void process_power_data(struct power_monitor_host *pm_host,
			       struct power_data_packet *packet)
{
	u8 channel_id = packet->channel_id;
	s32 power_mw = (s32)le32_to_cpu(packet->power_mw);
	const char *channel_name;

	HOST_DBG("Processing power data packet for channel %d (TRACE-EVENT-001)\n",
		      channel_id);

	/* Validate channel ID before trace output */
	if (channel_id >= MAX_POWER_CHANNELS) {
		HOST_DBG("Invalid channel ID %d, skipping trace output\n", channel_id);
		return;
	}

	channel_name = power_channel_names[channel_id];

	if (power_mw == power_channel_datas[channel_id])
		return;
	total_power += (power_mw - power_channel_datas[channel_id]);
	power_channel_datas[channel_id] = power_mw;

	/* Output to kernel trace event subsystem (TRACE-EVENT-001) */
	/* This enables real-time power analysis as required */
	trace_power_monitor_data(channel_id, channel_name, power_mw, total_power);
	pm_host->stats.total_trace_events++;

	HOST_DBG("Channel %d (%s): P=%umW -> trace event output\n",
		      channel_id, channel_name, power_mw);
}

/* USB URB completion callback for power data reception */
static void bulk_in_callback(struct urb *urb)
{
	struct power_monitor_host *pm_host = urb->context;
	struct power_data_packet *packet;
	int ret;

	switch (urb->status) {
	case 0:
		/* Successful USB transfer - process power data */
		if (urb->actual_length == POWER_DATA_PACKET_SIZE) {
			packet = (struct power_data_packet *)pm_host->bulk_in_buffer;

			/* Validate packet before processing */
			if (packet->channel_id >= MAX_POWER_CHANNELS) {
				pm_err("Invalid packet: channel ID %d >= %d\n",
				       packet->channel_id, MAX_POWER_CHANNELS);
				pm_host->stats.error_count++;
				break;
			}

			/* Process power data and output to trace events */
			process_power_data(pm_host, packet);
			pm_host->stats.total_packets_received++;
			pm_host->stats.last_packet_time = jiffies;
		} else {
			HOST_DBG("Received partial packet: %d bytes (expected %d)\n",
				      urb->actual_length, POWER_DATA_PACKET_SIZE);
			pm_host->stats.error_count++;
		}
		break;

	case -ECONNRESET:
	case -ENOENT:
	case -ESHUTDOWN:
		/* URB was cancelled - normal during disconnect */
		HOST_DBG("URB unlinked during shutdown: %d\n", urb->status);
		return;

	default:
		/* USB transfer error - acceptable per RELIABILITY-001 */
		HOST_DBG("USB transfer error (loss tolerance): %d\n", urb->status);
		pm_host->stats.error_count++;
		break;
	}

	/* Resubmit URB for continuous data reception if device is still connected */
	/* Check connected flag without mutex to avoid deadlock during suspend */
	if (pm_host->connected && pm_host->bulk_in_urb) {
		ret = usb_submit_urb(urb, GFP_ATOMIC);
		if (ret) {
			pm_host->stats.failed_transfers++;

			/* Handle different error types appropriately */
			switch (ret) {
			case -ENODEV:
			case -ESHUTDOWN:
			case -ENOENT:
				/* Device disconnected or shutting down - stop trying */
				HOST_DBG("Device disconnected during URB resubmit: %d\n", ret);
				pm_host->connected = false;
				break;

			case -ENOMEM:
				/* Memory allocation failure - temporary, don't disconnect */
				pm_warn("URB resubmit failed due to memory shortage: %d\n", ret);
				break;

			case -EPIPE:
				/* Endpoint stalled - try to clear halt */
				pm_warn("Endpoint stalled, attempting to clear halt: %d\n", ret);
				if (pm_host->udev && pm_host->bulk_in_endp) {
					usb_clear_halt(pm_host->udev,
						usb_rcvbulkpipe(pm_host->udev, pm_host->bulk_in_endp->bEndpointAddress & USB_ENDPOINT_NUMBER_MASK));
				}
				break;

			default:
				/* Other errors - log but continue trying */
				pm_err("Failed to resubmit URB: %d (continuing)\n", ret);
				break;
			}
		} else {
			pm_host->stats.successful_transfers++;
		}
	} else {
		pm_debug_usb("Device disconnected or URB freed, not resubmitting URB\n");
	}
}

/* Start receiving data */
static int start_bulk_in(struct power_monitor_host *pm_host)
{
	int ret;

	HOST_DBG("Starting bulk IN transfers for power data reception\n");

	/* Reset statistics */
	pm_host->stats.total_packets_received = 0;
	pm_host->stats.total_trace_events = 0;
	pm_host->stats.error_count = 0;
	pm_host->stats.successful_transfers = 0;
	pm_host->stats.failed_transfers = 0;
	pm_host->stats.last_packet_time = 0;

	/* Fill URB */
	usb_fill_bulk_urb(pm_host->bulk_in_urb,
			  pm_host->udev,
			  usb_rcvbulkpipe(pm_host->udev, pm_host->bulk_in_endp->bEndpointAddress & USB_ENDPOINT_NUMBER_MASK),
			  pm_host->bulk_in_buffer,
			  pm_host->bulk_in_size,
			  bulk_in_callback,
			  pm_host);

	/* Submit URB */
	ret = usb_submit_urb(pm_host->bulk_in_urb, GFP_KERNEL);
	if (ret) {
		pm_err("Failed to submit bulk IN URB: %d\n", ret);
		return ret;
	}

	pm_host->connected = true;
	pm_info("Bulk IN transfers started - ready for power data reception (PROCESS-008)\n");
	return 0;
}

/* Stop receiving data */
static void stop_bulk_in(struct power_monitor_host *pm_host)
{
	HOST_DBG("Stopping bulk IN transfers\n");

	/* Set connected flag to false - caller should hold io_mutex */
	pm_host->connected = false;

	/* Kill URB and wait for completion */
	if (pm_host->bulk_in_urb) {
		usb_kill_urb(pm_host->bulk_in_urb);
		/* usb_kill_urb() already waits for URB completion */
	}

	/* Log final statistics */
	pm_info("Bulk IN transfers stopped\n");
	pm_info("Final statistics: %llu packets received, %llu trace events, %llu errors\n",
		pm_host->stats.total_packets_received, pm_host->stats.total_trace_events, pm_host->stats.error_count);
}

/* USB probe function */
static int power_monitor_probe(struct usb_interface *interface,
			       const struct usb_device_id *id)
{
	struct usb_device *udev = interface_to_usbdev(interface);
	struct power_monitor_host *pm_host;
	struct usb_host_interface *iface_desc;
	struct usb_endpoint_descriptor *endpoint;
	int i, ret;

	pm_info("Probing USB power monitor device (VID:PID = %04x:%04x)\n",
		le16_to_cpu(udev->descriptor.idVendor),
		le16_to_cpu(udev->descriptor.idProduct));
	HOST_DBG("USB device probe started (HOST-DRV-001)\n");

	/* Allocate device structure */
	pm_host = kzalloc(sizeof(*pm_host), GFP_KERNEL);
	if (!pm_host) {
		pm_err("Failed to allocate host device structure\n");
		return -ENOMEM;
	}

	pm_host->udev = usb_get_dev(udev);
	pm_host->interface = interface;
	mutex_init(&pm_host->io_mutex);

	/* Initialize statistics */
	memset(&pm_host->stats, 0, sizeof(pm_host->stats));
	pm_host->stats.start_time = jiffies;

	/* Setup endpoint information */
	iface_desc = interface->cur_altsetting;

	for (i = 0; i < iface_desc->desc.bNumEndpoints; i++) {
		endpoint = &iface_desc->endpoint[i].desc;

		if (usb_endpoint_is_bulk_in(endpoint)) {
			pm_host->bulk_in_endp = endpoint;
			pm_host->bulk_in_size = usb_endpoint_maxp(endpoint);
			break;
		}
	}

	if (!pm_host->bulk_in_endp) {
		ret = -ENODEV;
		goto error;
	}

	/* Allocate URB and buffer */
	pm_host->bulk_in_urb = usb_alloc_urb(0, GFP_KERNEL);
	if (!pm_host->bulk_in_urb) {
		ret = -ENOMEM;
		goto error;
	}

	pm_host->bulk_in_buffer = kmalloc(pm_host->bulk_in_size, GFP_KERNEL);
	if (!pm_host->bulk_in_buffer) {
		ret = -ENOMEM;
		goto error;
	}

	/* Save data pointer */
	usb_set_intfdata(interface, pm_host);

	/* Start receiving data with proper synchronization */
	mutex_lock(&pm_host->io_mutex);
	ret = start_bulk_in(pm_host);
	if (ret) {
		mutex_unlock(&pm_host->io_mutex);
		goto error;
	}
	mutex_unlock(&pm_host->io_mutex);

	pm_info("USB power monitor connected successfully\n");
	pm_host->stats.init_time = jiffies;
	return 0;

error:
	if (pm_host->bulk_in_buffer)
		kfree(pm_host->bulk_in_buffer);
	if (pm_host->bulk_in_urb)
		usb_free_urb(pm_host->bulk_in_urb);
	if (pm_host->udev)
		usb_put_dev(pm_host->udev);
	kfree(pm_host);
	return ret;
}

/* USB disconnect function */
static void power_monitor_disconnect(struct usb_interface *interface)
{
	struct power_monitor_host *pm_host;

	pm_host = usb_get_intfdata(interface);
	if (!pm_host)
		return;

	pm_info("Disconnecting power monitor host\n");

	/* Clear interface data first to prevent new operations */
	usb_set_intfdata(interface, NULL);

	/* Print final statistics */
	pm_info("Final stats: received=%llu, trace_events=%llu, errors=%llu, successful_urb=%llu, failed_urb=%llu, uptime=%u ms\n",
		pm_host->stats.total_packets_received,
		pm_host->stats.total_trace_events,
		pm_host->stats.error_count,
		pm_host->stats.successful_transfers,
		pm_host->stats.failed_transfers,
		jiffies_to_msecs(jiffies - pm_host->stats.start_time));

	/* Stop bulk transfers with proper synchronization */
	stop_bulk_in(pm_host);

	/* Additional URB cleanup with error handling */
	if (pm_host->bulk_in_urb) {
		/* Double-check URB is killed and wait for completion */
		usb_kill_urb(pm_host->bulk_in_urb);
		/* usb_kill_urb() already waits for URB completion */
		usb_free_urb(pm_host->bulk_in_urb);
		pm_host->bulk_in_urb = NULL;
	}

	/* Free buffer with null check */
	if (pm_host->bulk_in_buffer) {
		kfree(pm_host->bulk_in_buffer);
		pm_host->bulk_in_buffer = NULL;
	}

	/* Release USB device reference */
	if (pm_host->udev) {
		usb_put_dev(pm_host->udev);
		pm_host->udev = NULL;
	}

	/* Destroy mutex before freeing structure */
	mutex_destroy(&pm_host->io_mutex);

	/* Free device structure */
	kfree(pm_host);

	pm_info("Power monitor host disconnected\n");
}

/* USB suspend function */
static int power_monitor_suspend(struct usb_interface *interface, pm_message_t message)
{
	struct power_monitor_host *pm_host = usb_get_intfdata(interface);

	if (!pm_host)
		return -ENODEV;

	pm_info("Suspending power monitor host\n");

	/* Stop bulk transfers with proper synchronization */
	mutex_lock(&pm_host->io_mutex);
	stop_bulk_in(pm_host);
	mutex_unlock(&pm_host->io_mutex);

	pm_info("Power monitor host suspended\n");
	return 0;
}

/* USB resume function */
static int power_monitor_resume(struct usb_interface *interface)
{
	struct power_monitor_host *pm_host = usb_get_intfdata(interface);
	int ret;

	if (!pm_host)
		return -ENODEV;

	pm_info("Resuming power monitor host\n");

	/* Restart bulk transfers with proper synchronization */
	mutex_lock(&pm_host->io_mutex);
	ret = start_bulk_in(pm_host);
	if (ret) {
		pm_err("Failed to restart bulk transfers after resume: %d\n", ret);
	} else {
		pm_info("Power monitor host resumed successfully\n");
	}
	mutex_unlock(&pm_host->io_mutex);

	return ret;
}

/* USB driver structure */
static struct usb_driver power_monitor_driver = {
	.name		= DRIVER_NAME,
	.probe		= power_monitor_probe,
	.disconnect	= power_monitor_disconnect,
	.suspend	= power_monitor_suspend,
	.resume		= power_monitor_resume,
	.id_table	= power_monitor_table,
	.supports_autosuspend = 1,
};

/* Module initialization */
static int __init power_monitor_host_init(void)
{
	int ret;

	ret = usb_register(&power_monitor_driver);
	if (ret)
		pm_err("Failed to register usb host driver: %d\n", ret);
	return ret;
}

static void __exit power_monitor_host_exit(void)
{
	usb_deregister(&power_monitor_driver);
}

module_init(power_monitor_host_init);
module_exit(power_monitor_host_exit);

MODULE_AUTHOR("fanqinghua <fanqinghua@allwinnertech.com>");
MODULE_DESCRIPTION(DRIVER_DESC);
MODULE_VERSION(DRIVER_VERSION);
MODULE_LICENSE("GPL v2");
MODULE_ALIAS("usb:v1234p5678d*dc*dsc*dp*ic*isc*ip*in*");  /* USB device alias for auto-loading */
