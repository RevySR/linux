/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 * aglink/app.c
 *
 * Copyright (c) 2025
 * Allwinner Technology Co., Ltd. <www.allwinnertech.com>
 * laumy <liumingyuan@allwinnertech.com>
 *
 * usrer protocol flow implementation for drivers
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License as
 * published by the Free Software Foundation; either version 2 of
 * the License, or (at your option) any later version.
 *
 */
#include <linux/types.h>
#include <sunxi-rtc.h>
#include "os_dep/os_intf.h"
#include "ag_txrx.h"
#include <uapi/aglink/ag_proto.h>
#include "up_user.h"
#include "debug.h"
#include <linux/fs.h>
#include <linux/sysfs.h>
#include <linux/kobject.h>
#include "ag_led.h"
#include "ag_take_photo.h"

#define AGLINK_VIDEO_INPUT_CHANNEL_NUM 2

static DECLARE_COMPLETION(rt_media_done);
static DECLARE_COMPLETION(ag_time_done);
int aglink_app_return_mode(void);

struct app_priv {
	int mode;
	int dev_id;
	int time_flag;
	ag_led_ctrl_cb led_ctrl_cb;
	struct ag_time m_time;
};

static struct app_priv app_data = {
	.mode = -1,
	.time_flag = 0,
	.m_time = {
		.mode = AG_MODE_PHOTO,
		.timestamp = 1736996400,
		.timeout = 0,
		.width = 0,
		.height = 0,
		.main_w = 0,
		.main_h = 0,
		.fps = 0,
		.encodetype = 0,
	},
};

void aglink_app_sync(void)
{
	struct ag_sync sync = {
		.mode = AG_MODE_IDLE,
		.str = "K_OK",
	};

	app_data.dev_id = aglink_get_device_id(app_data.dev_id);

	aglink_printk(AGLINK_DBG_ALWY, "get dev id:%d\n", app_data.dev_id);

	if (app_data.dev_id < 0)
		return ;
	aglink_tx_data(app_data.dev_id, AG_VD_SYNC_1, (u8 *)&sync, sizeof(struct ag_sync));
}

void aglink_app_generic_rsp(u8 mode, u8 code)
{
	struct ag_generic_rsp rsp;

	rsp.mode = mode;
	rsp.code = code;

	aglink_tx_data(app_data.dev_id, AG_VD_GENERIC_RESPONSE,
			(u8 *)&rsp, sizeof(struct ag_generic_rsp));

	if ((mode == AG_MODE_PHOTO) && code)
		aglink_up_user_push(app_data.dev_id, AG_AD_SAVE_SYS_LOG, NULL, 0); //To user
}

static void aglink_app_send_thumb(uint16_t width, uint16_t height)
{

	struct sk_buff *skb = NULL;

	enum TAKE_PHOTO_CODE code;

	code = aglink_take_photo(width, height, 5, &skb, 0, 1, 0);

	switch (code) {
	case TP_SUCCESS:
		if (skb) {
			aglink_tx_data(app_data.dev_id, AG_VD_THUMB, ((struct wrapper_buff *)skb)->data[0], ((struct wrapper_buff *)skb)->len[0]);
#ifdef CONFIG_AG_SAVE_THUMBNAIL
			aglink_take_photo_cache(skb);
#else
			aglink_free_wrapeer_buff(skb, __func__);
#endif
			aglink_tx_data(app_data.dev_id, AG_VD_THUMB_END, NULL, 0);
		}
		break;
	case TP_NO_MEM:
		aglink_app_generic_rsp(AG_MODE_PHOTO, AG_FAILED_NOMEMORY);
		break;
	case TP_NO_READY:
	case TP_TIME_OUT:
	case TP_FAILED:
		aglink_app_generic_rsp(AG_MODE_PHOTO, AG_FAILED_PROCESS);
		break;
	}

	if (app_data.mode == AG_MODE_AI)
		aglink_tx_data(app_data.dev_id, AG_VD_POWER_OFF, NULL, 0);
}

static void aglink_app_take_photo_handle(int encode_type)
{
	struct sk_buff *skb = NULL;
	enum TAKE_PHOTO_CODE code;
	int width = 0, height = 0;
	int channel, count;
	int n_frames = 1;
	int split_enable = 0;

	for (channel = 0; channel < AGLINK_VIDEO_INPUT_CHANNEL_NUM; channel++) {
		if (aglink_get_rt_media_jpg_resolution(channel, &width, &height) == 0)
			break;
	}
	if (channel >= AGLINK_VIDEO_INPUT_CHANNEL_NUM) {
		aglink_app_generic_rsp(AG_MODE_PHOTO, AG_FAILED_PROCESS);
		return;
	}

	if (encode_type == AG_MULTI_FRAME_FUSION) {
		split_enable = 1;
		n_frames = 6;
	} else if (encode_type == AG_LOW_MEM_PHOTO) {
		split_enable = 1;
		n_frames = 1;
	} else {
		split_enable = 0;
		n_frames = 1;
	}

	for (count = 0; count < (split_enable?n_frames:1); count++) {
		code = aglink_take_photo(width, height, channel, &skb, split_enable, n_frames, count);

		switch (code) {
		case TP_SUCCESS:
			if (skb) {
				aglink_tx_data(app_data.dev_id, AG_VD_SG_PHOTO_END, NULL, 0);
				aglink_take_photo_cache(skb);
			}
			break;
		case TP_NO_MEM:
			aglink_app_generic_rsp(AG_MODE_PHOTO, AG_FAILED_NOMEMORY);
			break;
		case TP_NO_READY:
		case TP_TIME_OUT:
		case TP_FAILED:
			aglink_app_generic_rsp(AG_MODE_PHOTO, AG_FAILED_PROCESS);
			break;
		}
	}
}

static void aglink_app_take_photo_save_finish_cb(char *data, int len)
{
	aglink_printk(AGLINK_DBG_ALWY, "notify user save log\n");
	app_data.dev_id = aglink_get_device_id(app_data.dev_id);
#if IS_ENABLED(CONFIG_ARCH_SUN252IW1)
#if IS_ENABLED(CONFIG_AG_GYRO_USE)
	extern void aglink_gyro_sample_stop(void);
	aglink_gyro_sample_stop();
#endif
	aglink_tx_data(app_data.dev_id, AG_VD_POWER_OFF,
		NULL, 0);
#elif IS_ENABLED(CONFIG_ARCH_SUN300IW1)
	aglink_up_user_push(app_data.dev_id, AG_AD_SAVE_SYS_LOG, NULL, 0); //To user
#endif //CONFIG_ARCH_SUN252IW1
}

static void aglink_app_save_ad_time(int dev_id, u8 *buff, u16 len)
{
	struct ag_time *at = (struct ag_time *)buff;

	memcpy(&app_data.m_time, at, sizeof(struct ag_time));
	app_data.mode = at->mode;
	complete_all(&ag_time_done);

	aglink_printk(AGLINK_DBG_ALWY, "boot mode:%s\n", aglink_mode_to_string(app_data.mode));

	if (at->timeout) {
		aglink_flow_ctl_timeout_set(app_data.dev_id, at->timeout);
	}
}

static void aglink_update_sys_time(uint64_t timestamp)
{
	struct timespec64 new_time;
	struct tm time_tm;

	new_time.tv_sec = timestamp;
	new_time.tv_nsec = 0;

	aglink_printk(AGLINK_DBG_ALWY, "time second: %lld\n", new_time.tv_sec);

	time64_to_tm(new_time.tv_sec, 8 * 3600, &time_tm);

	aglink_printk(AGLINK_DBG_ALWY, "New time: %04ld-%02d-%02d %02d:%02d:%02d\n",
			time_tm.tm_year + 1900, time_tm.tm_mon + 1, time_tm.tm_mday, time_tm.tm_hour, time_tm.tm_min, time_tm.tm_sec);

	if (do_settimeofday64(&new_time)) {
		aglink_printk(AGLINK_DBG_ALWY, "set new time failed\n");
	}
}

void aglink_rt_media_complete(void)
{
	complete_all(&rt_media_done);
}
EXPORT_SYMBOL(aglink_rt_media_complete);

int aglink_app_return_mode(void)
{
	u32 val = 0;
	int tmp_mode;

	tmp_mode = app_data.mode;
	if (tmp_mode == -1) {
#if IS_ENABLED(CONFIG_ARCH_SUN300IW1)
		sunxi_rtc_get_gpr_val(CONFIG_AG_MODE_RTC_IDX, &val);
#elif IS_ENABLED(CONFIG_ARCH_SUN252IW1)
#define RTC_DATA_REGS(n)		(0x07090000 + 0x100 + (n) * 4)
		void __iomem *vaddr = ioremap(RTC_DATA_REGS(CONFIG_AG_MODE_RTC_IDX), 4);
		val = readl(vaddr);
		iounmap(vaddr);
#else
#error "This platform does not support"
#endif
		val >>= CONFIG_AG_MODE_RTC_OFS;
		val &= ((1 << CONFIG_AG_MODE_RTC_WIDTH) - 1);
		tmp_mode = val;
	}

	aglink_printk(AGLINK_DBG_ALWY, "get mode:%s\n", aglink_mode_to_string(app_data.mode));
	return tmp_mode;
}

EXPORT_SYMBOL(aglink_app_return_mode);

int aglink_get_info(struct ag_time *ag_info)
{
	if (IS_ERR_OR_NULL(ag_info)) {
		aglink_printk(AGLINK_DBG_ERROR, "parameter error\n");
		return -1;
	}
	if (app_data.mode == -1) {

		wait_for_completion_timeout(&ag_time_done, msecs_to_jiffies(500));

		if (app_data.mode == -1) {
			aglink_printk(AGLINK_DBG_ERROR, "get ag_info timeout\n");
			return -1;
		}
	}
	memcpy(ag_info, &app_data.m_time, sizeof(struct ag_time));
	if (ag_info->main_w == 0 || ag_info->main_h == 0) {
		if (ag_info->mode == 0 || ag_info->mode == 4) {
#if IS_ENABLED(CONFIG_ARCH_SUN252IW1)
			ag_info->main_w = 5184;
			ag_info->main_h = 3880;
		} else {
			ag_info->main_w = 2560;
			ag_info->main_h = 1920;
			ag_info->fps = 30;
		}
#elif IS_ENABLED(CONFIG_ARCH_SUN300IW1)
			ag_info->main_w = 3280;
			ag_info->main_h = 2464;
		} else {
			ag_info->main_w = 1600;
			ag_info->main_h = 1200;
			ag_info->fps = 30;
		}
#endif
	}

	return 0;
}

EXPORT_SYMBOL(aglink_get_info);

static void aglink_app_response_test_data(int dev_id, u8 *buff, u16 len)
{
	aglink_tx_data(app_data.dev_id, AG_VD_TEST, buff, len);
}

void aglink_app_state_handle(int dev_id, u8 type, u8 *buff, u16 len)
{

	aglink_printk(AGLINK_DBG_ALWY, "type: %s\n", aglink_ad_type_to_string(type));

	switch (type) {
	case AG_AD_TEST:
		aglink_app_response_test_data(app_data.dev_id, buff, len);
		break;
	case AG_AD_TIME:

		if (app_data.time_flag) {
			aglink_printk(AGLINK_DBG_ERROR, "AD_TIME is received only once\n");
			break;
		}
		app_data.time_flag = 1;
		aglink_app_save_ad_time(app_data.dev_id, buff, len);

		wait_for_completion_timeout(&rt_media_done, msecs_to_jiffies(500));

		aglink_update_sys_time(app_data.m_time.timestamp);

		if (app_data.mode == AG_MODE_PHOTO) {
			aglink_app_take_photo_handle(app_data.m_time.encodetype);
			if (((struct ag_time *)buff)->width && ((struct ag_time *)buff)->height)
				aglink_app_send_thumb(((struct ag_time *)buff)->width, ((struct ag_time *)buff)->height);
			else
				aglink_printk(AGLINK_DBG_ALWY, "thume width&height has no set, donot send thumb\n");
		}

		if (app_data.mode == AG_MODE_AI) {
			if (((struct ag_time *)buff)->width && ((struct ag_time *)buff)->height)
				aglink_app_send_thumb(((struct ag_time *)buff)->width, ((struct ag_time *)buff)->height);
			else
				aglink_app_send_thumb(640, 360);
		}

		break;
	case AG_AD_TAKE_SG_PHOTO:
			if (!IS_ERR_OR_NULL(app_data.led_ctrl_cb))
				app_data.led_ctrl_cb(AG_LED_SHORT_ON);
			aglink_app_take_photo_handle(app_data.m_time.encodetype);
		break;
	}
}

static int aglink_app_rx_dispath(int dev_id, u8 type, u8 *buff, u16 len)
{
	int ret = 0;

	if (!buff)
		return -EFAULT;

	if (type >= AG_AD_DIS_LINE || type == AG_AD_TEST ||
			type == AG_AD_TIME || type == AG_AD_TAKE_SG_PHOTO) {

		aglink_app_state_handle(app_data.dev_id, type, buff, len); //To kernel
	} else {
		if (app_data.led_ctrl_cb && (type == AG_AD_VIDEO_STOP ||
							type == AG_AD_RECORD_AUDIO_STOP ||
							type == AG_AD_RT_MEDIA_STOP)) {
			app_data.led_ctrl_cb(AG_LED_OFF);
		} else if (app_data.led_ctrl_cb && type == AG_AD_TAKE_SG_PHOTO) {
			app_data.led_ctrl_cb(AG_LED_SHORT_ON);
		}
		aglink_up_user_push(app_data.dev_id, type, buff, len); //To user
	}
	return ret;
}

static ssize_t driver_mode_show(struct kobject *kobj, struct kobj_attribute *attr, char *buf)
{
	int mode = 0;

	mode = aglink_app_return_mode();
	return snprintf(buf, PAGE_SIZE, "%d\n", mode);
}

static struct kobj_attribute driver_mode_attr =
    __ATTR(aglink_mode, 0444, driver_mode_show, NULL);


static int aglink_modefs_init(void)
{
	int ret = 0;

	ret = sysfs_create_file(kernel_kobj, &driver_mode_attr.attr);
	if (ret) {
		aglink_printk(AGLINK_DBG_ERROR, "Failed to create sysfs file: %d\n", ret);
		return ret;
	}
	return 0;
}

void aglinnk_register_led_ctrl(ag_led_ctrl_cb cb)
{
	app_data.led_ctrl_cb = cb;
}
EXPORT_SYMBOL(aglinnk_register_led_ctrl);

void aglinnk_unregister_led_ctrl(void)
{
	app_data.led_ctrl_cb = NULL;
}
EXPORT_SYMBOL(aglinnk_unregister_led_ctrl);

static void aglink_modefs_deinit(void)
{
	sysfs_remove_file(kernel_kobj, &driver_mode_attr.attr);
}

int aglink_app_init(void)
{
	int s_mode;

	aglink_register_rx_cb(aglink_app_rx_dispath);
	//aglink_app_sync();

	s_mode = aglink_app_return_mode();

#ifdef CONFIG_AG_SAVE_THUMBNAIL
	if (s_mode == AG_MODE_PHOTO || s_mode == AG_MODE_AI || s_mode == AG_MODE_LIVESTREAM)
#else
	if (s_mode == AG_MODE_PHOTO || s_mode == AG_MODE_LIVESTREAM)
#endif
		aglink_take_photo_save_init(aglink_app_take_photo_save_finish_cb);
	if (s_mode == AG_MODE_DOWNLOAD || s_mode == AG_MODE_OTA || s_mode == AG_MODE_NORMAL || s_mode == AG_MODE_RECORD_AUDIO) {
		extern void release_reserved_mem_by_name(const char *node_name);
		release_reserved_mem_by_name("isp_dram");
	}

	aglink_modefs_init();
	return 0;
}

void aglink_app_deinit(void)
{
	aglink_modefs_deinit();
#ifdef CONFIG_AG_SAVE_THUMBNAIL
	if (app_data.mode == AG_MODE_PHOTO || app_data.mode == AG_MODE_AI || app_data.mode == AG_MODE_LIVESTREAM)
#else
	if (app_data.mode == AG_MODE_PHOTO || app_data.mode == AG_MODE_LIVESTREAM)
#endif
		aglink_take_photo_save_deinit();

	aglink_printk(AGLINK_DBG_ALWY, "app deinit\n");
}
