/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 * USB Power Monitor Driver
 */

#ifndef __POWER_MONITOR_USB_H__
#define __POWER_MONITOR_USB_H__

#include <linux/types.h>
#include <linux/usb.h>

/* USB Device ID */
#define POWER_MONITOR_VENDOR_ID		0x1f3a
#define POWER_MONITOR_PRODUCT_ID	0x5678

/* Power channel definitions */
#define MAX_POWER_CHANNELS		9
#define MAX_CHANNEL_ID			17

/* Power channel names according to POWER-DEF-001 */
static const char * const power_channel_names[MAX_POWER_CHANNELS] = {
	"cpul", "cpum", "cpub", "cpumem", "dsu",
	"sys", "gpu", "ve", "npu"
};

/*match power_channel_names[]*/
static s32 power_channel_datas[MAX_POWER_CHANNELS] = {0};
static s32 total_power;

/* Statistics structure for monitoring */
struct power_monitor_stats {
	u64	total_packets_sent;
	u64	total_packets_received;
	u64	total_trace_events;
	u64	error_count;
	u64	disconnect_count;
	u64	suspend_count;
	u64	resume_count;
	unsigned long	last_packet_time;
	unsigned long	init_time;
	unsigned long	start_time;
};

/* USB protocol definitions */
#define POWER_DATA_PACKET_SIZE		8
#define POWER_COLLECTION_INTERVAL_MS	2

/* Power data packet structure */
struct power_data_packet {
	u8 channel_id;		/* Power channel ID (0-8) */
	u8 reserved[3];		/* Reserved fields */
	s32 power_mw;		/* Power value (mW) - supports negative values */
} __packed;

/* hwmon sensor mapping structure */
struct hwmon_sensor_map {
	char hwmon_path[64];	/* hwmon device path */
	u32 channel_id;		/* channel ID from sysfs */
	bool is_current;		/* true for current sensor, false for voltage */
	u32 power_channel;		/* power channel index (0-8) */
};

/* Power channel data structure */
struct power_channel_data {
	s32 voltage_mv;		/* Voltage in millivolts - supports negative values */
	s32 current_ma;		/* Current in milliamperes - supports negative values */
	s32 power_mw;		/* Calculated power in milliwatts - supports negative values */
	s32 last_power_mw;		/* Previous power value for change detection */
	bool voltage_valid;		/* Voltage data validity flag */
	bool current_valid;		/* Current data validity flag */
	bool power_changed;		/* Power change detection flag for PROCESS-005 */
};

/* Debug macros for power monitor */
#define pm_debug(fmt, args...) pr_debug("power_monitor: " fmt, ##args)
#define pm_info(fmt, args...)  pr_info("power_monitor: " fmt, ##args)
#define pm_warn(fmt, args...)  pr_warn("power_monitor: " fmt, ##args)
#define pm_err(fmt, args...)   pr_err("power_monitor: " fmt, ##args)

/* Device-specific debug macros */
#define pm_debug_device(fmt, args...) pr_debug("power_monitor_device: " fmt, ##args)
#define pm_debug_host(fmt, args...)   pr_debug("power_monitor_host: " fmt, ##args)
#define pm_debug_usb(fmt, args...)    pr_debug("power_monitor_usb: " fmt, ##args)

/* Validation functions */
static inline bool pm_validate_power_channel(u8 channel_id)
{
	return channel_id < MAX_POWER_CHANNELS;
}

static inline bool pm_validate_channel_id(u32 channel_id)
{
	return channel_id <= MAX_CHANNEL_ID;
}

static inline const char *pm_get_channel_name(u8 channel_id)
{
	if (channel_id >= MAX_POWER_CHANNELS)
		return "unknown";
	return power_channel_names[channel_id];
}

#endif /* __POWER_MONITOR_USB_H__ */
