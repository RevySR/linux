/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 * Copyright (C) 2015 Allwinnertech, z.q <zengqi@allwinnertech.com>
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License version 2 as
 * published by the Free Software Foundation.
 *
 */
#include <linux/delay.h>
#include <linux/bitops.h>
#include <linux/version.h>
#include <linux/kthread.h>
#include <linux/firmware.h>
#include <linux/component.h>
#include <linux/pm_runtime.h>
#include <linux/clk.h>
#include <linux/reset.h>
#include <linux/of_device.h>
#include <linux/of_address.h>
#include <linux/regulator/consumer.h>
#include <linux/pinctrl/consumer.h>
#include <linux/of_graph.h>
#include <linux/compat.h>

#include <drm/drm_print.h>
#include <drm/drm_of.h>
#include <drm/drm_connector.h>
#include <drm/drm_atomic_helper.h>
#include <drm/drm_simple_kms_helper.h>
#include <drm/drm_probe_helper.h>

#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 19, 0)
#include <drm/drm_scdc_helper.h>
#else
#include <drm/display/drm_scdc_helper.h>
#endif

#if IS_ENABLED(CONFIG_EXTCON)
#include <linux/extcon.h>
#include <linux/extcon-provider.h>
#include "../drivers/extcon/extcon.h"
#endif

#include <sunxi-gpio.h>

#include "sunxi_device/sunxi_tcon.h"
#include "sunxi_device/sunxi_tcon_top.h"
#include "sunxi_device/sunxi_tve.h"

#include "sunxi_drm_drv.h"
#include "sunxi_drm_intf.h"
#include "sunxi_drm_crtc.h"

#define SUNXI_TVE_POWER_CNT 1
#define SUNXI_TVE_POWER_NAME 40

/* priority sort by fomat == drm_display_mode */
static struct disp_video_timings video_timing[] = {
	{
		.vic = 0,
		.tv_mode = DISP_TV_MOD_NTSC,
		.pixel_clk = 216000000,
		.pixel_repeat = 0,
		.x_res = 720,
		.y_res = 480,
		.hor_total_time = 858,
		.hor_back_porch = 60,
		.hor_front_porch = 16,
		.hor_sync_time = 62,
		.ver_total_time = 525,
		.ver_back_porch = 30,
		.ver_front_porch = 9,
		.ver_sync_time = 6,
		.hor_sync_polarity = 0,/* 0: negative, 1: positive */
		.ver_sync_polarity = 0,/* 0: negative, 1: positive */
		.b_interlace = 0,
		.vactive_space = 0,
		.trd_mode = 0,

	},
	{
		.vic = 0,
		.tv_mode = DISP_TV_MOD_PAL,
		.pixel_clk = 216000000,
		.pixel_repeat = 0,
		.x_res = 720,
		.y_res = 576,
		.hor_total_time = 864,
		.hor_back_porch = 68,
		.hor_front_porch = 12,
		.hor_sync_time = 64,
		.ver_total_time = 625,
		.ver_back_porch = 39,
		.ver_front_porch = 5,
		.ver_sync_time = 5,
		.hor_sync_polarity = 0,/* 0: negative, 1: positive */
		.ver_sync_polarity = 0,/* 0: negative, 1: positive */
		.b_interlace = 0,
		.vactive_space = 0,
		.trd_mode = 0,
	},
};

/* priority sort by fomat */
static const struct drm_display_mode _sunxi_tve_default_modes[] = {
	/* PAL 720x576i @ 50Hz (BT.470-6 System B/G) */
	{ DRM_MODE("720x576", DRM_MODE_TYPE_DRIVER, 27000, 720, 732,
			 796, 864, 0, 576, 581, 586, 625, 0,
			DRM_MODE_FLAG_NHSYNC | DRM_MODE_FLAG_NVSYNC),
		.picture_aspect_ratio = HDMI_PICTURE_ASPECT_4_3, },
	/* NTSC 720x480i @ 59.94Hz (BT.470-6 System M) */
	{ DRM_MODE("720x480", DRM_MODE_TYPE_DRIVER, 27000, 720, 736,
			798, 858, 0, 480, 484, 490, 525, 0,
			DRM_MODE_FLAG_NHSYNC | DRM_MODE_FLAG_NVSYNC),
		.picture_aspect_ratio = HDMI_PICTURE_ASPECT_4_3, },
};

struct sunxi_tve_plat_s sun8i_tve = {
	.version  = eTVE_SUN8IW20P1,
	.tve_ver = SUNXI_TVE20,
};

struct sunxi_tve_plat_s sun50i_tve = {
	.version  = eTVE_SUN50IW9P1,
	.tve_ver = SUNXI_TVE20,
};

struct sunxi_tve_plat_s sun55iw3_tve = {
	.version  = eTVE_SUN55IW3P1,
	.tve_ver = SUNXI_TVE20,
};

struct sunxi_tve_plat_s sun60i_tve = {
	.version  = eTVE_SUN60IW2P1,
	.tve_ver = SUNXI_TVE20,
	.use_top_phy = 1,

	/* config sun60i res cal and register and bitmask */
	.need_res_cal					= SUNXI_TVE_ENABLE,
	.rescal_regs.rescal_ctrl_pa		= 0x03000160,
	.rescal_regs.bit_tve_res_sel	= (u32)BIT(12),
	.rescal_regs.bit_rescal_mode	= (u32)BIT(2),
	.rescal_regs.bit_cal_ana_en		= (u32)BIT(1),
	.rescal_regs.bit_cal_en			= (u32)BIT(0),
	.rescal_regs.res0_ctrl_pa		= 0x03000164,
	.rescal_regs.res0_ctrl_bitmask	= (u32)GENMASK(31, 24),
};

struct sunxi_tve_plat_s sun55iw7_tve = {
	.version	= eTVE_SUN55IW7P1,
	.tve_ver	= SUNXI_TVE21,
	.use_top_phy = 0,
	.pixel_mode  = 4,
	.support_vrr = 1,
};

static const struct of_device_id tve_plat_match[] = {
	{ .compatible = "arm,sun8iw20p1", .data = &sun8i_tve },
	{ .compatible = "arm,sun50iw9p1", .data = &sun50i_tve },
	{ .compatible = "arm,sun55iw3p1", .data = &sun55iw3_tve },
	{ .compatible = "arm64,sun55iw7p1", .data = &sun55iw7_tve },
	{ .compatible = "arm,sun60iw2p1", .data = &sun60i_tve },
	{},
};

#if IS_ENABLED(CONFIG_EXTCON)
static const unsigned int sunxi_tve_cable[] = {
	EXTCON_DISP_CVBS,
	EXTCON_NONE,
};
#endif

struct sunxi_tve_ctrl_s {
	int drm_enable;
	int drm_mode_set;
	int drm_hpd_force;

	int drv_clock;
	int drv_hpd_state[SCREEN_COUNT];
	int drv_boot_enable;
	int drv_sw_enable;
	int drv_res_enable;
	int drv_need_flush;

	/* dts control value */
	unsigned int drv_dts_clk_src;

	/* prop control value */
	u32 drv_pixel_format_cap;
	u32 drv_pixel_format;
	u32 drv_dynamic_range_cap;
	u32 drv_dynamic_range;
	u32 drv_prop_stand_cap;
	u32 drv_prop_stand;
	u32 drv_priority;
	u32 drv_best_crtc;

	enum disp_data_bits   drv_max_bits;

};

struct sunxi_tve_res_s {
	struct clk  *clk_bus_tve_top;
	struct clk  *clk_tve;
	struct clk  *clk_bus_tve;
	struct clk  *clk_parent;

	struct reset_control  *rst_bus_tve;
	struct reset_control  *rst_bus_tve_top;

	char  power_name[SUNXI_TVE_POWER_CNT][SUNXI_TVE_POWER_NAME];
	struct regulator  *tve_regu[SUNXI_TVE_POWER_CNT];

	u32			dac_num;
	u32		 enable;
	u32			dac_no[DAC_COUNT];
	u32			dac_type[DAC_COUNT];
	unsigned int tvout_type;
	unsigned int cali[4];
	int tv_resync_pixel_num;
	int tv_resync_line_num;
	int tv_fake_detect;
	int tv_tcon_color;
	int offset[4];
	enum  disp_tv_mode tvout_mode;
	struct mutex mlock;
};

struct sunxi_drm_tve {
	/* drm related members */
	struct device			*dev;
	struct sunxi_drm_device   sdrm;
	struct drm_display_mode   drm_mode;
	struct drm_display_mode   drm_mode_adjust;
	/* sysfs device */
	dev_t					 tve_devid;
	struct class			 *tve_class;
	struct device			*tve_dev;

	/* drm property */
	struct drm_property		*prop_pxfmt_cap; /* pixel format capality */
	struct drm_property		*prop_pxfmt;	 /* pixel format */
	struct drm_property		*prop_dr_cap;	/* dynamic range capality */
	struct drm_property		*prop_dr;		/* dynamic range */
	struct drm_property		*prop_std_cap;	/* dynamic range capality */
	struct drm_property		*prop_std;		/* dynamic range */
	struct drm_property		*prop_hw_id;	 /* hw_id */

	/* tve hpd work */
	struct task_struct *tve_hpd_task;
#if IS_ENABLED(CONFIG_EXTCON)
	struct extcon_dev *extcon_dev[SCREEN_COUNT];
	struct extcon_dev	*hpd_extcon;
	bool is_compatible_cvbs;
	int tve_hpd[SCREEN_COUNT];
#endif

	/* contrl resource and device */
	struct sunxi_tve_ctrl_s	   tve_ctrl;
	struct sunxi_tve_res_s		tve_res;
	struct disp_device_config	  disp_config;
	struct disp_video_timings	  disp_timing;

	/* suxni tve core */
	struct sunxi_tve_s			tve_core;
};

static int _sunxi_drv_tve_set_resource(struct sunxi_drm_tve *tve, u8 state);

/*******************************************************************************
 * @desc: sunxi tve driver user function
 ******************************************************************************/
#define sysfs_show_name(cmd) _sunxi_tve_sysfs_##cmd##_show
#define sysfs_show_func(cmd)						  \
	static ssize_t sysfs_show_name(cmd)(struct device *dev, \
			struct device_attribute *attr, char *buf)

#define sysfs_store_name(cmd) _sunxi_tve_sysfs_##cmd##_store
#define sysfs_store_func(cmd)					\
	static ssize_t sysfs_store_name(cmd)(struct device *dev,  \
			struct device_attribute *attr, const char *buf, size_t count)

#if IS_ENABLED(CONFIG_EXTCON)
sysfs_show_func(faketv) {
	struct sunxi_drm_tve  *tve = dev_get_drvdata(dev);
	struct sunxi_tve_res_s  *pres = &tve->tve_res;

	return sprintf(buf, "%d\n", pres->tv_fake_detect);
}

sysfs_store_func(faketv) {
	struct sunxi_drm_tve  *tve = dev_get_drvdata(dev);
	struct sunxi_tve_res_s  *pres = &tve->tve_res;
	int err;
	unsigned long val = 0;

	/* strict_strtoul */
	err = kstrtoul(buf, 10, &val);
	if (err) {
		DRM_ERROR("[TVE] Invalid size error!\n");
		return err;
	}

	if (val) {
		pres->tv_fake_detect = 1;
		DRM_INFO("[TVE] fake enable tv_out\n");
	} else {
		pres->tv_fake_detect = 0;
		DRM_INFO("[TVE] fake tv_out disable\n");
	}
	return count;
}
#else
sysfs_show_func(faketv) {
	return 0;
}

sysfs_store_func(faketv) {
	return count;
}
#endif

sysfs_show_func(pattern) {
	struct sunxi_drm_tve  *tve = dev_get_drvdata(dev);
	struct sunxi_tve_res_s  *pres = &tve->tve_res;

	return sprintf(buf, "%d\n", pres->tv_tcon_color);
}

sysfs_store_func(pattern) {
	struct sunxi_drm_tve  *tve = dev_get_drvdata(dev);
	struct sunxi_tve_res_s  *pres = &tve->tve_res;
	int err, sel = 0;
	unsigned long val = 0;

	err = kstrtoul(buf, 10, &val);
	if (err) {
		DRM_ERROR("[TVE] Invalid size error!\n");
		return err;
	}

	tve_show_pattern(sel, val);
	sunxi_tcon_show_pattern(tve->sdrm.tcon_dev, 0x0);

	switch (val) {
	case 1:
		pres->tv_tcon_color = 0x01;
		sunxi_tcon_show_pattern(tve->sdrm.tcon_dev, 0x1);
		break;
	case 2:
		pres->tv_tcon_color = 0x02;
		break;
	default:
		pres->tv_tcon_color = 0x00;
		break;
	}

	return count;
}

sysfs_show_func(resync_pixel) {
	return 0;
}

sysfs_store_func(resync_pixel) {
	struct sunxi_drm_tve  *tve = dev_get_drvdata(dev);
	struct sunxi_tve_res_s  *pres = &tve->tve_res;
	int err;
	long val;

	err = kstrtol(buf, 10, &val);  /* strict_strtoul */
	if (err) {
		DRM_ERROR("[TVE] Invalid size\n");
		return err;
	}
	pres->tv_resync_pixel_num = val;

	return count;
}

sysfs_show_func(resync_line) {
	return 0;
}

sysfs_store_func(resync_line) {
	struct sunxi_drm_tve  *tve = dev_get_drvdata(dev);
	struct sunxi_tve_res_s  *pres = &tve->tve_res;

	int err;
	long val;

	err = kstrtol(buf, 10, &val);  /* strict_strtoul */
	if (err) {
		DRM_ERROR("[TVE] Invalid size\n");
		return err;
	}
	pres->tv_resync_line_num = val;

	return count;
}

#define sysfs_attr(cmd) DEVICE_ATTR(cmd, 0660, sysfs_show_name(cmd), sysfs_store_name(cmd))
static sysfs_attr(faketv);
static sysfs_attr(pattern);
static sysfs_attr(resync_pixel);
static sysfs_attr(resync_line);
static struct attribute *_sunxi_tve_attrs[] = {
	&dev_attr_faketv.attr,
	&dev_attr_pattern.attr,
	&dev_attr_resync_pixel.attr,
	&dev_attr_resync_line.attr,
	NULL
};
static struct attribute_group _sunxi_tve_group = {
	.name = "attr",
	.attrs = _sunxi_tve_attrs,
};

/*******************************************************************************
 * drm sunxi tve encoder and connector container_of
 ******************************************************************************/
static inline struct sunxi_drm_tve *
drm_connector_to_tve(struct drm_connector *connector)
{
	struct sunxi_drm_device *sdrm =
			container_of(connector, struct sunxi_drm_device, connector);

	return container_of(sdrm, struct sunxi_drm_tve, sdrm);
}

static inline struct sunxi_drm_tve *
drm_encoder_to_tve(struct drm_encoder *encoder)
{
	struct sunxi_drm_device *sdrm =
			container_of(encoder, struct sunxi_drm_device, encoder);

	return container_of(sdrm, struct sunxi_drm_tve, sdrm);
}

static inline bool _stve_is_match(int a, int b)
{
	return (a == b) ? true : false;
}

static inline bool _stve_only_set(u32 data, u32 bit)
{
	return ((data & bit) == data) ? true : false;
}

static inline u32 _stve_color_mode_blend(u32 format, u32 bits)
{
	return format + (bits * 4);
}

s32 disp_delay_ms(u32 ms)
{
	msleep(ms);

	return 0;
}

/*******************************************************************************
 * @desc: sunxi tve driver hpd function
 ******************************************************************************/

#if IS_ENABLED(CONFIG_EXTCON)
static int _sunxi_drv_tve_hpd_get(struct sunxi_drm_tve *tve)
{
	int sel = 0;

	if (IS_ERR_OR_NULL(tve)) {
		DRM_ERROR("[TVE] the point tve is null!\n");
		return 0;
	}

	return tve->tve_ctrl.drv_hpd_state[sel] ? 0x1 : 0x0;
}

/**
 * @return: 0 - normal
 *		  1 - hpd force mode
 *		  2 - hpd bypass mode
 */
static int _sunxi_tve_report_hpd_work(u32 sel, u32 hpd, struct sunxi_drm_tve *tve)
{
	if (IS_ERR_OR_NULL(tve->tve_hpd)) {
		DRM_ERROR("[TVE] tve_hpd device is invalid!\n");
		return -EINVAL;
	}
	if (sel < 0 || sel >= SCREEN_COUNT) {
		DRM_ERROR("[TVE] device num is invalid!\n");
		return -EINVAL;
	}
	if (tve->tve_hpd[sel] == hpd)
		return -1;
	if (IS_ERR_OR_NULL(tve->extcon_dev[sel]) ||
		IS_ERR_OR_NULL(tve->hpd_extcon)) {
		DRM_ERROR("[TVE] init notify alloc extcon node failed!!!\n");
		return -EINVAL;
	}
	if (IS_ERR_OR_NULL(tve->extcon_dev[sel]->name)) {
		DRM_ERROR("[TVE] extcon device name is invalid\n");
		return -EINVAL;
	}
	if (strlen(tve->extcon_dev[sel]->name) == 0 ||
		strlen(tve->extcon_dev[sel]->name) >= 20) {
		DRM_ERROR("[TVE] extcon device name length invalid\n");
		return -EINVAL;
	}

	switch (hpd) {
	case STATUE_CLOSE:
		extcon_set_state_sync(tve->extcon_dev[sel], EXTCON_DISP_CVBS
						, STATUE_CLOSE);
		if (tve->is_compatible_cvbs)
			extcon_set_state_sync(tve->hpd_extcon, EXTCON_DISP_CVBS
						, STATUE_CLOSE);
		break;

	case STATUE_OPEN:
		extcon_set_state_sync(tve->extcon_dev[sel], EXTCON_DISP_CVBS
						, STATUE_OPEN);
		if (tve->is_compatible_cvbs)
			extcon_set_state_sync(tve->hpd_extcon, EXTCON_DISP_CVBS
						, STATUE_OPEN);
		break;

	default:
		extcon_set_state_sync(tve->extcon_dev[sel], EXTCON_DISP_CVBS
						, STATUE_CLOSE);
		break;
	}

	if (!IS_ERR_OR_NULL(tve->sdrm.drm_dev))
		drm_helper_hpd_irq_event(tve->sdrm.drm_dev);

	tve->tve_hpd[sel] = hpd;
	return 0;
}

static int _sunxi_tve_detect_thread(void *parg)
{
	int i = 0;
	int temp_hpd[SCREEN_COUNT];
	struct sunxi_drm_tve *tve = (struct sunxi_drm_tve *)parg;
	struct sunxi_tve_res_s  *pres = &tve->tve_res;
	struct sunxi_tve_ctrl_s *pctl = &tve->tve_ctrl;

	if (IS_ERR_OR_NULL(tve)) {
		DRM_ERROR("[TVE] check point tve is err or null\n");
		return -1;
	}

	while (1) {
		/* run hp detect thread when unsuspend */
		if (kthread_should_stop()) {
			DRM_ERROR("[TVE] drv hpd thread is stop!!!\n");
			break;
		}

		if (tve->tve_ctrl.drv_res_enable) {
			for (i = 0; i < SCREEN_COUNT; i++) {
				temp_hpd[i] = 0;
				if (pres->tv_fake_detect)
					temp_hpd[i] = 1;
				else
					temp_hpd[i] = tve_low_get_dac_status(i);
				pctl->drv_hpd_state[i] = temp_hpd[i];

				/* return uenvent events for extcon */
				if (temp_hpd[i] != tve->tve_hpd[i]) {
					DRM_INFO("[TVE] hpd[%d] status = %d\n", i, temp_hpd[i]);
					_sunxi_tve_report_hpd_work(i, temp_hpd[i], tve);
				}
			}
		}

		set_current_state(TASK_INTERRUPTIBLE);
		schedule_timeout(40);
	}

	return 0;
}

s32 tve_hpdetect_enable(u32 sel, struct sunxi_drm_tve *tve)
{
	tve_low_dac_autocheck_enable(sel);

	/* only one thread to detect hot pluging detect */
	tve->tve_hpd_task = kthread_create(_sunxi_tve_detect_thread, (void *)tve, "tve_hpd");
	if (IS_ERR_OR_NULL(tve->tve_hpd_task)) {
		DRM_ERROR("[TVE] init thread handle hpd is failed!!!\n");
		tve->tve_hpd_task = NULL;
		return -1;
	}
	/* wake up for hpd */
	wake_up_process(tve->tve_hpd_task);
	DRM_INFO("[TVE] init thread handle and start hpd is ok!");
	return 0;
}

s32 tve_hpdetect_disable(u32 sel, struct sunxi_drm_tve *tve)
{
	if (tve->tve_hpd_task) {
		kthread_stop(tve->tve_hpd_task);
		tve->tve_hpd_task = NULL;
		tve_low_dac_autocheck_disable(sel);
	}
	return 0;
}
#else
static int _sunxi_drv_tve_hpd_get(struct sunxi_drm_tve *tve)
{
	return 1;
}

s32 tve_hpdetect_enable(u32 sel, struct sunxi_drm_tve *tve)
{
	DRM_INFO("[TVE] there is null %s, you need support the extcon class!", __func__);
	return -1;
}

s32 tve_hpdetect_disable(u32 sel, struct sunxi_drm_tve *tve)
{
	DRM_INFO("[TVE] there is null %s, you need support the extcon class!", __func__);
	return -1;
}
#endif

/*******************************************************************************
 * @desc: sunxi tve driver power function
 ******************************************************************************/
#ifdef CONFIG_PM_TVE_SLEEP
static int _sunxi_drv_tve_suspend(struct device *dev)
{
	int ret = 0;
	u32 sel = 0;
	struct sunxi_drm_tve  *tve = dev_get_drvdata(dev);
	struct device *tcon_dev = NULL;

	if (IS_ERR_OR_NULL(tve)) {
		DRM_ERROR("[TVE] the point tve is null or error!\n");
		return 0;
	}
	DRM_INFO("[TVE] %s start\n", __func__);

	if (tve->tve_ctrl.drv_res_enable) {
		tve_hpdetect_disable(sel, tve);
		_sunxi_drv_tve_set_resource(tve, SUNXI_TVE_DISABLE);
	}

	tcon_dev = tve->sdrm.tcon_dev;
	if (IS_ERR_OR_NULL(tcon_dev)) {
		DRM_ERROR("[TVE] check point dev is err or null\n");
		return 0;
	}
	ret = sunxi_tcon_mode_exit(tcon_dev);
	if (ret != 0) {
		DRM_ERROR("[TVE] tcon mode exit failed\n");
		return 0;
	}

	return 0;
}

static int _sunxi_drv_tve_resume(struct device *dev)
{
	struct sunxi_drm_tve  *tve = dev_get_drvdata(dev);
	struct sunxi_tve_res_s  *pres = &tve->tve_res;
	u32 sel  = 0;

	if (IS_ERR_OR_NULL(tve)) {
		DRM_ERROR("[TVE] the point tve is null or error!\n");
		return 0;
	}
	DRM_INFO("[TVE] %s start\n", __func__);

	if (!tve->tve_ctrl.drv_res_enable) {
		mutex_lock(&pres->mlock);
		_sunxi_drv_tve_set_resource(tve, SUNXI_TVE_ENABLE);
		tve_low_init(sel, &pres->dac_no[0],
				pres->cali, pres->offset, pres->dac_type, pres->dac_num);
		tve_hpdetect_enable(sel, tve);
		mutex_unlock(&pres->mlock);
	}

	return 0;
}

static const struct dev_pm_ops sunxi_tve_pm_ops = {
	SET_SYSTEM_SLEEP_PM_OPS(_sunxi_drv_tve_suspend, _sunxi_drv_tve_resume)
};
#endif

/*******************************************************************************
 * drm sunxi tve encoder helper functions
 ******************************************************************************/

/* tve_enable correlation */
s32 tv_get_list_num(void)
{
	return sizeof(video_timing)/sizeof(struct disp_video_timings);
}

static int __pin_config(char *name)
{
	int ret = 0;
	char type_name[10] = {0};
	struct device_node *node;
	struct platform_device *pdev;
	struct pinctrl *pctl;
	struct pinctrl_state *state;

	snprintf(type_name, sizeof(type_name), "tv1");

	node = of_find_compatible_node(NULL, type_name, "allwinner,sunxi-tv");
	if (!node) {
		DRM_ERROR("[TVE] of_find_tv_node %s fail\n", type_name);
		ret = -EINVAL;
		goto exit;
	}

	pdev = of_find_device_by_node(node);
	if (!pdev) {
		DRM_ERROR("[TVE] of_find_device_by_node for %s fail\n", type_name);
		ret = -EINVAL;
		goto exit;
	}

	pctl = pinctrl_get(&pdev->dev);
	if (IS_ERR(pctl)) {
		DRM_ERROR("[TVE] pinctrl_get for %s fail\n", type_name);
		ret = PTR_ERR(pctl);
		goto exit;
	}

	state = pinctrl_lookup_state(pctl, name);
	if (IS_ERR(state)) {
		DRM_ERROR("[TVE] pinctrl_lookup_state for %s fail\n", type_name);
		ret = PTR_ERR(state);
		goto exit;
	}

	ret = pinctrl_select_state(pctl, state);
	if (ret < 0) {
		DRM_ERROR("[TVE] pinctrl_select_state(%s)fail\n", type_name);
		goto exit;
	}

exit:
	return ret;
}

/* return pixel clock (rate) accorrding tv mode */
static s32 tve_get_pixclk(unsigned long *p_rate, const u32 *p_tv_mode)
{
	int i = 0, list_num = 0, ret = -1;
	bool find = false;
	struct disp_video_timings *info = video_timing;

	if (!p_rate || !p_tv_mode)
		goto OUT;

	list_num = tv_get_list_num();
	for (i = 0; i < list_num; i++) {
		if (info->tv_mode == *p_tv_mode) {
			find = true;
			break;
		}
		info++;
	}

	if (!find) {
		DRM_ERROR("[TVE] tve have no mode(%d)!\n", *p_tv_mode);
		goto OUT;
	} else {
		*p_rate = info->pixel_clk;
		ret = 0;
	}

OUT:
	return ret;
}

static void tve_clk_config(u32 tv_mode, struct clk  *p_clk_tve, struct clk  *p_clk_parent)
{
	int ret = 0;
	unsigned long rate = 0, prate = 0;
	unsigned long round = 0, parent_round_rate = 0;
	signed long rate_diff = 0, prate_diff = 0, accuracy = 1000000;
	unsigned int div = 1;

	ret = tve_get_pixclk(&rate, &tv_mode);
	if (ret)
		DRM_ERROR("[TVE] %s:tve_get_pixclk fail!\n", __func__);

	if (!p_clk_parent) {
		DRM_ERROR("[TVE] screen1 or tve clk_parent is NULL\n");
		return;
	}
	/* clk_set_rate(p_clk_parent, 2 * rate); */

	if (!p_clk_tve) {
		DRM_ERROR("[TVE] screen1 or tve clk is NULL\n");
		return;
	}
	round = clk_round_rate(p_clk_tve, rate);

	rate_diff = (long)(round - rate);
	if ((rate_diff > accuracy) || (rate_diff < -accuracy)) {
		for (accuracy = 1000000; accuracy <= 5000000;
			 accuracy += 1000000) {
			for (div = 1; (rate * div) <= 984000000; div++) {
				prate = rate * div;
				parent_round_rate = clk_round_rate(p_clk_parent, prate);
				prate_diff = (long)(parent_round_rate - prate);
				if ((prate_diff < accuracy) &&
					(prate_diff > -accuracy)) {
					ret = clk_set_rate(p_clk_parent, prate);
					ret += clk_set_rate(p_clk_tve, rate);
					if (ret)
						DRM_ERROR("[TVE] fail to set rate(%ld)!\n", rate);
					else
						break;
				}
			}
			if (rate * div > 984000000) {
				DRM_ERROR("[TVE] fail to set tve clk at %ld accuracy\n", accuracy);
				continue;
			}
			break;
		}
	} else {
		prate = clk_get_rate(p_clk_parent);
		ret = clk_set_rate(p_clk_tve, rate);
		if (ret)
			DRM_ERROR("[TVE] fail to set clk rate(%ld)!\n", rate);
	}

	DRM_INFO("[TVE] parent prate=%lu(%lu), rate=%lu(%lu), tv_mode=%d\n",
		clk_get_rate(p_clk_parent), prate,
		clk_get_rate(p_clk_tve), rate, tv_mode);
}

/* tve_disable correlation */

/* tve_check correlation */
static bool _stve_cb_check_status(void *data)
{
	struct sunxi_drm_tve *tve = (struct sunxi_drm_tve *)data;

	return sunxi_tcon_check_fifo_status(tve->sdrm.tcon_dev);
}

static void _stve_cb_enable_vblank(bool enable, void *data)
{
	struct sunxi_drm_tve *tve = (struct sunxi_drm_tve *)data;

	sunxi_tcon_enable_vblank(tve->sdrm.tcon_dev, enable);
}

static bool  _stve_cb_sync_time_enough(void *data)
{
	struct sunxi_drm_tve *tve = (struct sunxi_drm_tve *)data;

	return sunxi_tcon_is_sync_time_enough(tve->sdrm.tcon_dev);
}

static int _stve_cb_get_cur_line(void *data)
{
	struct sunxi_drm_tve *tve = (struct sunxi_drm_tve *)data;

	return sunxi_tcon_get_current_line(tve->sdrm.tcon_dev);
}

static void _stve_cb_atomic_flush(void *data)
{
	struct sunxi_drm_tve *tve = (struct sunxi_drm_tve *)data;
	struct sunxi_tve_res_s  *pres = &tve->tve_res;
	int ret = 0, sel = 0;

	if (IS_ERR_OR_NULL(tve)) {
		DRM_ERROR("[TVE] check point tve is err or null\n");
		return;
	}

	if (tve->tve_ctrl.drv_need_flush != 0x1)
		return;

	/* flush mode */
	tve_clk_config(tve->disp_config.mode, pres->clk_tve, pres->clk_parent);
	ret = tve_low_set_tv_mode(sel, tve->disp_config.mode, tve->tve_res.cali);
	tv_set_enhance_mode(sel, tve->disp_config.mode);
	tve_low_dac_enable(sel);
	tve_adjust_resync(sel, pres->tv_resync_pixel_num, pres->tv_resync_line_num);
	tve_low_open(sel);
	if (ret != 0) {
		DRM_ERROR("[TVE] drv flush set disp info failed\n");
		return;
	}

	tve->tve_ctrl.drv_need_flush = false;
	DRM_INFO("[TVE] CVBS parameters flushed\n");
}

static u32 __sunxi_drv_tve_disp_is_change(struct disp_device_config *old_info,
		struct disp_device_config *new_info)
{
	unsigned long update = 0;

	if (!_stve_is_match(old_info->format, new_info->format))
		test_and_set_bit(SUNXI_TVE_UPDATE_FAORMAT, &update);

	if (!_stve_is_match(old_info->mode, new_info->mode))
		test_and_set_bit(SUNXI_TVE_UPDATE_MODE, &update);

	if (!_stve_is_match(old_info->aspect_ratio, new_info->aspect_ratio))
		test_and_set_bit(SUNXI_TVE_UPDATE_RATIO, &update);

	return (u32)update;
}

static int _sunxi_drv_tve_select_output(struct sunxi_drm_tve *tve)
{
	struct disp_device_config *info = &tve->disp_config;
	struct drm_display_mode *mode = &tve->drm_mode_adjust;

	DRM_INFO("[TVE] %s start\n", __func__);

	/* reset */
	info->eotf = DISP_EOTF_BT709;
	info->cs = DISP_BT709;
	info->format = DISP_CSC_TYPE_YUV444;
	info->bits = DISP_DATA_8BITS;

	if (mode->hdisplay == 720) {
		if (mode->vdisplay == 480)
			info->mode = DISP_TV_MOD_NTSC;
		else
			info->mode = DISP_TV_MOD_PAL;
	}

	info->range = (info->format == DISP_CSC_TYPE_RGB) ?
				DISP_COLOR_RANGE_0_255 : DISP_COLOR_RANGE_16_235;
	info->scan = DISP_SCANINFO_NO_DATA;
	info->aspect_ratio = HDMI_ACTIVE_ASPECT_4_3;

	return 0;
}

/**
 * @desc: check current config display info need change or flush.
 * @return: -1 - check failed
 *		   0 - not change
 *		   1 - need flush
 *		   2 - need mode change
 */
static int _sunxi_drv_tve_disp_info_check(struct sunxi_drm_tve *tve)
{
	struct disp_device_config *old_info = &tve->tve_core.disp_info;
	struct disp_device_config *new_info = &tve->disp_config;
	u32 old_state, new_state, change_bit, mask_bit;
	bool flush_flag = false;

	DRM_INFO("[TVE] %s start\n", __func__);

	change_bit = __sunxi_drv_tve_disp_is_change(old_info, new_info);
	if (change_bit == 0)
		goto not_change;

	/* if change bit include ,we will set mode change */
	mask_bit  = SUNXI_TVE_UPDATE_FAORMAT;
	mask_bit |= SUNXI_TVE_UPDATE_BITS;
	mask_bit |= SUNXI_TVE_UPDATE_MODE;
	if (!_stve_only_set((u32)change_bit, mask_bit))
		goto need_change;

	old_state = _stve_color_mode_blend(old_info->format, old_info->bits);
	new_state = _stve_color_mode_blend(new_info->format, new_info->bits);
	/* if flush bit include ,we will set flush */
	if (change_bit & SUNXI_TVE_UPDATE_RATIO) {
		DRM_INFO("[TVE] drv adjust aspect ratio\n");
		flush_flag = true;
	}

	if (flush_flag) {
		DRM_INFO("[TVE] drv check use flush when old[%d] - new[%d]\n",
				old_state, new_state);
		tve->tve_ctrl.drv_need_flush = 0x1;
		goto need_flush;
	}

need_change:
	return 2;
need_flush:
	return 1;
not_change:
	return 0;
}

static int _sunxi_drv_tve_filling_scrtc(struct sunxi_drm_tve *tve,
		struct sunxi_crtc_state *scrtc)
{
	struct disp_device_config *info = NULL;

	DRM_INFO("[TVE] %s start!\n", __func__);
	if (IS_ERR_OR_NULL(tve)) {
		DRM_ERROR("[TVE] check point tve is err or null\n");
		return -1;
	}

	if (IS_ERR_OR_NULL(scrtc)) {
		DRM_ERROR("[TVE] check point scrtc is err or null\n");
		return -1;
	}

	info = &tve->disp_config;

	/* convert disp format to de format */
	if (info->format == DISP_CSC_TYPE_YUV444) {
		scrtc->px_fmt_space = DE_FORMAT_SPACE_YUV;
		scrtc->yuv_sampling = DE_YUV444;
	} else if (info->format == DISP_CSC_TYPE_YUV422) {
		scrtc->px_fmt_space = DE_FORMAT_SPACE_YUV;
		scrtc->yuv_sampling = DE_YUV422;
	} else if (info->format == DISP_CSC_TYPE_YUV420) {
		scrtc->px_fmt_space = DE_FORMAT_SPACE_YUV;
		scrtc->yuv_sampling = DE_YUV420;
	} else {
		scrtc->px_fmt_space = DE_FORMAT_SPACE_RGB;
		scrtc->yuv_sampling = DE_YUV444;
	}

	/* convert disp bits to de bits */
	if (info->bits == DISP_DATA_10BITS)
		scrtc->data_bits = DE_DATA_10BITS;
	else if (info->bits == DISP_DATA_12BITS)
		scrtc->data_bits = DE_DATA_12BITS;
	else if (info->bits == DISP_DATA_16BITS)
		scrtc->data_bits = DE_DATA_16BITS;
	else
		scrtc->data_bits = DE_DATA_8BITS;

	/* convert disp eotf to de eotf */
	if (info->eotf == DISP_EOTF_SMPTE2084)
		scrtc->eotf = DE_EOTF_SMPTE2084;
	else if (info->eotf == DISP_EOTF_ARIB_STD_B67)
		scrtc->eotf = DE_EOTF_ARIB_STD_B67;
	else if (info->eotf == DISP_EOTF_BT709)
		scrtc->eotf = DE_EOTF_BT709;
	else
		scrtc->eotf = DE_EOTF_GAMMA22;

	/* convert disp sapce to de sapce */
	if (info->cs == DISP_BT709)
		scrtc->color_space = DE_COLOR_SPACE_BT709;
	else if (info->cs == DISP_BT2020NC)
		scrtc->color_space = DE_COLOR_SPACE_BT2020NC;
	else
		scrtc->color_space = DE_COLOR_SPACE_BT601;

	/* convert disp range to de range */
	if (info->range == DISP_COLOR_RANGE_0_255)
		scrtc->color_range = DE_COLOR_RANGE_0_255;
	else if (info->range == DISP_COLOR_RANGE_16_235)
		scrtc->color_range = DE_COLOR_RANGE_16_235;
	else
		scrtc->color_range = DE_COLOR_RANGE_DEFAULT;

	scrtc->tcon_id			 = tve->sdrm.tcon_id;
	scrtc->sw_enable		   = tve->tve_ctrl.drv_sw_enable;
	scrtc->output_dev_data	 = tve;
	scrtc->check_status		= _stve_cb_check_status;
	scrtc->enable_vblank	   = _stve_cb_enable_vblank;
	scrtc->is_sync_time_enough = _stve_cb_sync_time_enough;
	scrtc->get_cur_line		= _stve_cb_get_cur_line;
	scrtc->atomic_flush		= _stve_cb_atomic_flush;

	return 0;
}

/*  encoder helper functions    */
static void _sunxi_drm_tve_atomic_enable(struct drm_encoder *encoder,
		struct drm_atomic_state *state)
{
	/* tv_enable and  tv_resume */
	struct sunxi_drm_tve *tve = drm_encoder_to_tve(encoder);
	struct sunxi_tve_res_s  *pres = &tve->tve_res;
	struct drm_crtc *crtc = encoder->crtc;
	struct sunxi_crtc_state *scrtc_state = to_sunxi_crtc_state(crtc->state);
	struct disp_output_config disp_cfg;
	struct device *tcon_dev = NULL;
	int ret = 0;
	u32 sel = 0;

	DRM_INFO("[TVE] %s start\n", __func__);

	if (IS_ERR_OR_NULL(tve)) {
		DRM_ERROR("[TVE] check point tve is err or null\n");
		return;
	}
	tcon_dev = tve->sdrm.tcon_dev;
	if (IS_ERR_OR_NULL(tcon_dev)) {
		DRM_ERROR("[TVE] check point tcon_dev is err or null\n");
		return;
	}

	/* enable power and clock resource == tv_resume */
	if (!tve->tve_ctrl.drv_res_enable) {
		mutex_lock(&pres->mlock);
		tve_hpdetect_enable(sel, tve);
		mutex_unlock(&pres->mlock);
	}

	if (is_vga_mode(tve->disp_config.mode))
		__pin_config("active");

	tve_adjust_resync(sel, pres->tv_resync_pixel_num, pres->tv_resync_line_num);
	_sunxi_drv_tve_set_resource(tve, SUNXI_TVE_ENABLE);

	/* save disp_config */
	memcpy(&tve->tve_core.disp_info, &tve->disp_config, sizeof(struct disp_device_config));
	/* set mode , enable DAC , adjust resync == tv_enable */
	if (!tve->tve_ctrl.drv_sw_enable) {
		/* tve_low_init(sel, &pres->dac_no[0],
		*		pres->cali, pres->offset, pres->dac_type, pres->dac_num); */
		tve_low_set_tv_mode(sel, tve->disp_config.mode, pres->cali);
	}
	if (!pres->enable) {
		/* tve_clk_config(tve->disp_config.mode, pres->clk_tve, pres->clk_parent);	*/
		/* tv_set_enhance_mode(sel, tve->disp_config.mode);	*/
		tve_low_dac_enable(sel);
		tve_low_open(sel);
		mutex_lock(&pres->mlock);
		pres->enable = 1;
		mutex_unlock(&pres->mlock);
	}

	/* enable tcon_tv and set tve clock */
	memset(&disp_cfg, 0x0, sizeof(disp_cfg));
	memcpy(&disp_cfg.timing, &tve->disp_timing, sizeof(struct disp_video_timings));
	disp_cfg.type		= INTERFACE_TVE;
	disp_cfg.de_id	   = sunxi_drm_crtc_get_hw_id(crtc);
	disp_cfg.format	  = tve->disp_config.format;
	disp_cfg.irq_handler = sunxi_crtc_event_proc;
	disp_cfg.irq_data	= scrtc_state->base.crtc;
	disp_cfg.sw_enable   = tve->tve_ctrl.drv_sw_enable;
	disp_cfg.pixel_mode  = tve->tve_core.plat_data->pixel_mode;
	ret = sunxi_tcon_mode_init(tcon_dev, &disp_cfg);
	if (ret != 0) {
		DRM_ERROR("[TVE] sunxi tcon tve mode init failed\n");
		return;
	}

	DRM_INFO("[TVE] %s finish!\n", __func__);
}

static void _sunxi_drm_tve_atomic_disable(struct drm_encoder *encoder,
		struct drm_atomic_state *state)
{
	/* tv_disable and tv_suspend */
	int ret = 0;
	u32 sel = 0;
	struct device *dev = NULL;
	struct sunxi_drm_tve *tve = drm_encoder_to_tve(encoder);
	struct sunxi_tve_res_s  *pres = &tve->tve_res;

	DRM_INFO("[TVE] %s start\n", __func__);

	if (IS_ERR_OR_NULL(tve)) {
		DRM_ERROR("[TVE] check point tve is err or null\n");
		return;
	}

	/* disable tcon-tv */
	dev = tve->sdrm.tcon_dev;
	if (IS_ERR_OR_NULL(dev)) {
		DRM_ERROR("[TVE] check point dev is err or null\n");
		return;
	}
	ret = sunxi_tcon_mode_exit(dev);
	if (ret != 0) {
		DRM_ERROR("[TVE] tcon mode exit failed\n");
		return;
	}

	mutex_lock(&pres->mlock);
	/* disable hpd, power, and clock == tv_suspend */
	/*	if (tve->tve_ctrl.drv_res_enable)
	*	tve_hpdetect_disable(sel, tve);	*/

	/* disable tve resourse == tv_disable */
	if (pres->enable) {
		tve_low_close(sel);
		tve_low_dac_autocheck_disable(sel);
		pres->enable = 0;
	}
	mutex_unlock(&pres->mlock);

	if (is_vga_mode(pres->tvout_mode))
		__pin_config("sleep");

	disp_delay_ms(1000);
	DRM_INFO("[TVE] drm tve atomic disable done >>>>>>>>>>>>>>>>\n");
}

static int _sunxi_drm_tve_atomic_check(struct drm_encoder *encoder,
			struct drm_crtc_state *crtc_state,
			struct drm_connector_state *conn_state)
{
	struct sunxi_crtc_state *scrtc_state = to_sunxi_crtc_state(crtc_state);
	struct sunxi_drm_tve *tve = drm_encoder_to_tve(encoder);
	int ret = 0, sw_enable = 0;
#if IS_ENABLED(CONFIG_EXTCON)
	int sel = 0;
#endif

	DRM_INFO("[TVE] %s start\n", __func__);

	if (IS_ERR_OR_NULL(scrtc_state)) {
		DRM_ERROR("[TVE] check point scrtc_state is err or null\n");
		return -1;
	}
	if (IS_ERR_OR_NULL(tve)) {
		DRM_ERROR("[TVE] check point tve is err or null\n");
		return -1;
	}

	/* Whether smooth display */
	crtc_state->mode_changed = false;
	if (conn_state->crtc) {
		sw_enable = sunxi_drm_check_if_need_sw_enable(conn_state->connector);
		tve->tve_ctrl.drv_sw_enable = sw_enable;
		scrtc_state->sw_enable = sw_enable;
	}
	if (tve->tve_ctrl.drv_sw_enable) {
		DRM_INFO("[TVE] drm tve check sw enable.\n");
		goto exit_fill;
	}

#if IS_ENABLED(CONFIG_EXTCON)
	if (!tve->tve_ctrl.drv_hpd_state[sel]) {
		DRM_INFO("[TVE] drm tve not check when plugout.\n");
		goto exit;
	}
#endif

	memcpy(&tve->drm_mode_adjust, &crtc_state->mode, sizeof(struct drm_display_mode));

	/* reset drm info display */
	ret = _sunxi_drv_tve_select_output(tve);
	if (ret != 0) {
		DRM_ERROR("[TVE] drm tve set not change when select output failed\n");
		return -EINVAL;
	}

	/* check and decision whether flush */
	ret = _sunxi_drv_tve_disp_info_check(tve);
	if (ret == 2)
		crtc_state->mode_changed = true;

exit_fill:
	ret = _sunxi_drv_tve_filling_scrtc(tve, scrtc_state);
	if (ret != 0) {
		DRM_INFO("[TVE] drm tve filling scrtc failed\n");
		goto exit;
	}

exit:
	DRM_INFO("[TVE] drm tve check mode: %s >>>>>>>>>>>>>>>>\n",
		crtc_state->mode_changed ? "change" : "unchange");
	return 0;
}

static void _sunxi_drm_tve_mode_set(struct drm_encoder *encoder,
		struct drm_display_mode *mode,
		struct drm_display_mode *adjust_mode)
{
	/* tv_set_mode and tv_set_enhance_mode */
	int ret = 0;
	struct sunxi_drm_tve *tve = drm_encoder_to_tve(encoder);
	struct sunxi_crtc_state *scrtc_state = to_sunxi_crtc_state(encoder->crtc->state);
	struct sunxi_tve_res_s  *pres = &tve->tve_res;

	DRM_INFO("[TVE] %s start\n", __func__);

	if (!tve) {
		DRM_ERROR("[TVE] %s param tve is null!!!\n", __func__);
		return;
	}

	/* copy set_disp_info */
	mutex_lock(&pres->mlock);
	memcpy(&tve->drm_mode, adjust_mode, sizeof(struct drm_display_mode));
	mutex_unlock(&pres->mlock);
	if (ret != 0) {
		DRM_ERROR("[TVE] drv flush set disp info failed\n");
		return;
	}
	ret = drm_mode_to_sunxi_video_timings(&tve->drm_mode, &tve->disp_timing);
	if (ret != 0) {
		DRM_INFO("[TVE] drm mode disp_timing %d*%d convert disp disp_timing failed\n",
			tve->drm_mode.hdisplay, tve->drm_mode.vdisplay);
		return;
	}

	/* reset mode */
	if (tve->drm_mode.vdisplay == 576)
		tve->disp_config.mode = DISP_TV_MOD_PAL;
	else
		tve->disp_config.mode = DISP_TV_MOD_NTSC;

	scrtc_state->pixel_mode = 0;
	tve->tve_ctrl.drm_mode_set = 0x1;
	DRM_INFO("[TVE] drm tve mode set: %d*%d >>>>>>>>>>>>>>>>\n",
			 adjust_mode->hdisplay, adjust_mode->vdisplay);

	/* wait mode set finish*/
	disp_delay_ms(200);
}

/*******************************************************************************
 * drm sunxi tve connect helper functions
 ******************************************************************************/
static int _sunxi_drm_tve_get_modes(struct drm_connector *connector)
{
	/* tv_get_mode and tv_get_video_timing_info */
	struct sunxi_drm_tve   *tve = drm_connector_to_tve(connector);
	struct drm_display_mode *mode = NULL;
	struct drm_display_info *info = &connector->display_info;
	int ret = 0, i = 0;

	DRM_INFO("[TVE] %s start\n", __func__);

	if (IS_ERR_OR_NULL(tve)) {
		DRM_ERROR("[TVE] check point tve is err or null\n");
		return -1;
	}

	for (i = 0; i < ARRAY_SIZE(_sunxi_tve_default_modes); i++) {
		const struct drm_display_mode *temp_mode = &_sunxi_tve_default_modes[i];

		mode = drm_mode_duplicate(connector->dev, temp_mode);
		if (mode) {
			if (i == 0) {
				mode->type = DRM_MODE_TYPE_PREFERRED;
				mode->picture_aspect_ratio = HDMI_PICTURE_ASPECT_4_3;
			}
			drm_mode_probed_add(connector, mode);
			/* mode num index */
			ret++;
		}
	}

	info->color_formats = 0;

	return ret;
}

static enum drm_mode_status _sunxi_drm_tve_mode_valid(
		struct drm_connector *connector, struct drm_display_mode *mode)
{
	/* tv_mode_support */
	int rate = drm_mode_vrefresh(mode);

	DRM_INFO("[TVE] %s start\n", __func__);

	/* check low i-timing */
	if ((mode->flags & DRM_MODE_FLAG_INTERLACE) && (mode->vdisplay < 480)) {
		DRM_INFO("[TVE] drm tve unsupport mode %dx%di@%dHz\n",
				mode->hdisplay, mode->vdisplay, rate);
		return MODE_BAD;
	}

	/* check frame rate support */
	if (rate > 65)
		return MODE_BAD;

	return MODE_OK;
}

/*******************************************************************************
 * drm sunxi tve connect functions
 ******************************************************************************/
static enum drm_connector_status
_sunxi_drm_tve_detect(struct drm_connector *connector, bool force)
{
	/* tv_hot_plugging_detect */
	struct sunxi_drm_tve *tve =  drm_connector_to_tve(connector);
	int ret = connector_status_unknown;

	DRM_INFO("[TVE] %s start\n", __func__);
	if (IS_ERR_OR_NULL(tve)) {
		DRM_ERROR("[TVE] check point tve is err or null\n");
		return ret;
	}

	ret = _sunxi_drv_tve_hpd_get(tve);

	DRM_INFO("[TVE] drm tve detect: %s\n", ret ? "connect" : "disconnect");
	return ret == 1 ? connector_status_connected : connector_status_disconnected;
}

static void _sunxi_drm_tve_force(struct drm_connector *connector)
{
	struct sunxi_drm_tve *tve = drm_connector_to_tve(connector);
	char *force_string[] = {"detect", "off", "on", "dvi-on"};

	DRM_INFO("[TVE] %s start\n", __func__);

	if (IS_ERR_OR_NULL(tve)) {
		DRM_ERROR("[TVE] check point tve is err or null\n");
		return;
	}

	/* hpd flage and contrl */
	tve->tve_ctrl.drm_hpd_force = (int)connector->force;

	DRM_INFO("[TVE] drm tve set force hpd: %s\n", force_string[connector->force]);
}

static int _sunxi_drm_tve_get_property(struct drm_connector *connector,
		const struct drm_connector_state *state,
		struct drm_property *property, uint64_t *val)
{
	struct sunxi_drm_tve *tve = drm_connector_to_tve(connector);
	struct disp_device_config *info = &tve->disp_config;

	if (IS_ERR_OR_NULL(tve)) {
		DRM_ERROR("[TVE] check point tve is err or null\n");
		return -1;
	}
	if (IS_ERR_OR_NULL(info)) {
		DRM_ERROR("[TVE] check point info is err or null\n");
		return -1;
	}

	DRM_INFO("[TVE] drm tve unsupport get property: %s\n", property->name);
	return -1;
}

static int _sunxi_drm_tve_set_property(
		struct drm_connector *connector, struct drm_connector_state *state,
		struct drm_property *property, uint64_t val)
{
	struct sunxi_drm_tve *tve = drm_connector_to_tve(connector);
	int ret = 0;

	DRM_INFO("[TVE] %s start\n", __func__);

	if (IS_ERR_OR_NULL(tve)) {
		DRM_ERROR("[TVE] check point tve is err or null\n");
		return -1;
	}

	DRM_INFO("[TVE] drm tve unsupport set property: %s\n", property->name);
	return -1;

	DRM_INFO("[TVE] drm tve set property %s: 0x%x %s\n",
		property->name, (u32)val, (ret == 0) ? "success" : "failed");
	return 0;
}

/*******************************************************************************
 * drm sunxi tve encoder and connector function
 ******************************************************************************/
static const struct drm_connector_funcs
sunxi_tve_connector_funcs = {
	.detect				 = _sunxi_drm_tve_detect,
	.force				  = _sunxi_drm_tve_force,
	.atomic_get_property	= _sunxi_drm_tve_get_property,
	.atomic_set_property	= _sunxi_drm_tve_set_property,
	.fill_modes				= drm_helper_probe_single_connector_modes,
	.destroy				= drm_connector_cleanup,
	.reset					= drm_atomic_helper_connector_reset,
	.atomic_duplicate_state	= drm_atomic_helper_connector_duplicate_state,
	.atomic_destroy_state	= drm_atomic_helper_connector_destroy_state,
};

static const struct drm_connector_helper_funcs
sunxi_tve_connector_helper_funcs = {
	.get_modes	= _sunxi_drm_tve_get_modes,
	.mode_valid = _sunxi_drm_tve_mode_valid,
};

static const struct drm_encoder_helper_funcs
sunxi_tve_encoder_helper_funcs = {
	.atomic_enable		= _sunxi_drm_tve_atomic_enable,
	.atomic_disable		= _sunxi_drm_tve_atomic_disable,
	.atomic_check		= _sunxi_drm_tve_atomic_check,
	.mode_set		   = _sunxi_drm_tve_mode_set,
};

/*******************************************************************************
 *  sunxi tve initialization function
 ******************************************************************************/
static int _sunxi_drv_tve_regulator_on(struct sunxi_drm_tve *tve)
{
	int ret = 0, loop = 0;

	if (IS_ERR_OR_NULL(tve->tve_res.tve_regu[loop])) {
		DRM_ERROR("[TVE] check point regulator is err or null\n");
		return -1;
	}

	/* power regulator enable */
	ret = regulator_enable(tve->tve_res.tve_regu[loop]);
	DRM_INFO("[TVE] tve drv enable regulator %s %s\n",
			tve->tve_res.power_name[loop], ret != 0 ? "failed" : "success");

	return 0;
}

static int _sunxi_drv_tve_regulator_off(struct sunxi_drm_tve *tve)
{
	int ret = 0, loop = 0;

	if (!tve->tve_res.tve_regu[loop]) {
		DRM_ERROR("[TVE] check point regulator is err or null\n");
		return -1;
	}

	ret = regulator_disable(tve->tve_res.tve_regu[loop]);
	DRM_INFO("[TVE] tve drv disable regulator %s %s\n",
			tve->tve_res.power_name[loop], ret != 0 ? "failed" : "success");
	regulator_put(tve->tve_res.tve_regu[loop]);
	tve->tve_res.tve_regu[loop] = NULL;

	return 0;
}

static int _sunxi_drv_tve_clock_on(struct sunxi_drm_tve *tve)
{
	struct sunxi_tve_res_s  *pclk = &tve->tve_res;
	struct sunxi_tve_ctrl_s *pctl = &tve->tve_ctrl;

	if (pctl->drv_clock) {
		DRM_INFO("[TVE]  tve drv clock has been enable\n");
		return 0;
	}

	/* enable clock */
#if defined(TVE_TOP_SUPPORT)
	if (!IS_ERR_OR_NULL(pclk->clk_bus_tve_top))
		clk_prepare_enable(pclk->clk_bus_tve_top);
#endif
	if (!IS_ERR_OR_NULL(pclk->clk_tve))
		clk_prepare_enable(pclk->clk_tve);
	if (!IS_ERR_OR_NULL(pclk->clk_bus_tve))
		clk_prepare_enable(pclk->clk_bus_tve);

	/* enable reset */
#if defined(TVE_TOP_SUPPORT)
	if (!IS_ERR_OR_NULL(pclk->rst_bus_tve_top))
		reset_control_deassert(pclk->rst_bus_tve_top);
#endif
	if (!IS_ERR_OR_NULL(pclk->rst_bus_tve))
		reset_control_deassert(pclk->rst_bus_tve);

	pctl->drv_clock = 0x1;
	return 0;
}

static int _sunxi_drv_tve_clock_off(struct sunxi_drm_tve *tve)
{
	struct sunxi_tve_res_s  *pclk = &tve->tve_res;
	struct sunxi_tve_ctrl_s *pctl = &tve->tve_ctrl;

	if (!pctl->drv_clock) {
		DRM_INFO("[TVE]  tve drv clock has been disable\n");
		return 0;
	}

	/* disable clock */
#if defined(TVE_TOP_SUPPORT)
	if (!IS_ERR_OR_NULL(pclk->clk_bus_tve_top))
		clk_disable_unprepare(pclk->clk_bus_tve_top);
#endif
	if (!IS_ERR_OR_NULL(pclk->clk_tve))
		clk_disable_unprepare(pclk->clk_tve);
	if (!IS_ERR_OR_NULL(pclk->clk_bus_tve))
		clk_disable_unprepare(pclk->clk_bus_tve);

#if defined(TVE_TOP_SUPPORT)
	if (!IS_ERR_OR_NULL(pclk->rst_bus_tve_top))
		reset_control_assert(pclk->rst_bus_tve_top);
#endif
	if (!IS_ERR_OR_NULL(pclk->rst_bus_tve))
		reset_control_assert(pclk->rst_bus_tve);

	pctl->drv_clock = 0x0;
	return 0;
}

static s32 __get_offset(struct device_node *node, int i)
{
	char sub_key[20] = {0};
	s32 value = 0;
	int ret = 0;

	snprintf(sub_key, sizeof(sub_key), "dac_offset%d", i);
	ret = of_property_read_u32(node, sub_key, (u32 *)&value);
	if (ret < 0) {
		DRM_INFO("[TVE] there is no tve dac(%d) offset value.\n", i);
	} else {
		if ((value > 400) || (value < 0))
			DRM_ERROR("[TVE] dac offset is out of range.\n");
		else
			return value - 200;
	}

	return 0;
}

/* driver resouce init first */
static int __sunxi_tve_init_dts(struct sunxi_drm_tve *tve)
{
	u32 value = 0;
	int ret = 0;
	struct device *dev = tve->dev;
	struct device_node	*node = dev->of_node;
	struct sunxi_tve_res_s *pclk = &tve->tve_res;

	if (IS_ERR_OR_NULL(node)) {
		DRM_ERROR("[TVE] check point node is err or null\n");
		return -1;
	}

	/* mapping TOP base_addr of register in tve:@ ports */
	tve->tve_core.top_base_addr = of_iomap(node, 0);
	tve->tve_core.top_reg_base = (uintptr_t __force)tve->tve_core.top_base_addr;
	if (tve->tve_core.top_reg_base == 0) {
		DRM_ERROR("[TVE] unable to map tve registers");
		goto err_top_iomap;
	}

	/* mapping base_addr of register in tve:@ ports */
	tve->tve_core.base_addr = of_iomap(node, 1);
	tve->tve_core.reg_base = (uintptr_t __force)tve->tve_core.base_addr;
	if (tve->tve_core.reg_base == 0) {
		DRM_ERROR("[TVE] unable to map tve registers");
		goto err_iomap;
	}

	ret = of_property_read_u32(node, "tve_clock_source", &value);
	tve->tve_ctrl.drv_dts_clk_src = (ret != 0x0) ? 0x0 : value;

	/* Parse the tve clock from device tree */
#if defined(TVE_TOP_SUPPORT)
	pclk->clk_bus_tve_top = devm_clk_get(dev, "clk_bus_tve_top");
	if (IS_ERR_OR_NULL(pclk->clk_bus_tve_top))
		pclk->clk_bus_tve_top = NULL;
#endif
	pclk->clk_tve = devm_clk_get(dev, "clk_tve");
	if (IS_ERR_OR_NULL(pclk->clk_tve))
		pclk->clk_tve = NULL;
	pclk->clk_bus_tve = devm_clk_get(dev, "clk_bus_tve");
	if (IS_ERR_OR_NULL(pclk->clk_bus_tve))
		pclk->clk_bus_tve = NULL;

	/* Parse the tve reset control */
#if defined(TVE_TOP_SUPPORT)
	pclk->rst_bus_tve_top = devm_reset_control_get(dev, "rst_bus_tve_top");
	if (IS_ERR_OR_NULL(pclk->rst_bus_tve_top))
		pclk->rst_bus_tve_top = NULL;
#endif
	pclk->rst_bus_tve = devm_reset_control_get(dev, "rst_bus_tve");
	if (IS_ERR_OR_NULL(pclk->rst_bus_tve))
		pclk->rst_bus_tve = NULL;

	tve_low_set_top_reg_base(tve->tve_core.top_base_addr);

	return 0;

err_top_iomap:
	if (tve->tve_core.top_base_addr)
		iounmap((char __iomem *)tve->tve_core.top_base_addr);
	return -EINVAL;
err_iomap:
	if (tve->tve_core.top_base_addr)
		iounmap((char __iomem *)tve->tve_core.top_base_addr);

	if (tve->tve_core.base_addr)
		iounmap((char __iomem *)tve->tve_core.base_addr);
	return -EINVAL;
}

static int _sunxi_drv_tve_set_resource(struct sunxi_drm_tve *tve, u8 state)
{
	struct device *tcon_dev = NULL;

	DRM_INFO("[TVE] %s start\n", __func__);

	if (IS_ERR_OR_NULL(tve)) {
		DRM_ERROR("[TVE] check point tve is err or null\n");
		return -1;
	}

	if (tve->tve_ctrl.drv_res_enable == state) {
		DRM_INFO("[TVE] drv resource has been %s\n", state ? "enable" : "disable");
		return 0;
	}

	tcon_dev = tve->sdrm.tcon_dev;
	if (IS_ERR_OR_NULL(tcon_dev)) {
		DRM_ERROR("[TVE] check tcon_dev tve is err or null\n");
		return -1;
	}

	if (state == SUNXI_TVE_ENABLE) {
		sunxi_tcon_tve_open(tcon_dev);
		_sunxi_drv_tve_regulator_on(tve);
		_sunxi_drv_tve_clock_on(tve);
	} else {
		_sunxi_drv_tve_clock_off(tve);
		_sunxi_drv_tve_regulator_off(tve);
		sunxi_tcon_tve_close(tcon_dev);
	}

	tve->tve_ctrl.drv_res_enable = state;
	return 0;
}

static int __sunxi_tve_init_resource(struct sunxi_drm_tve *tve)
{
	int ret = 0, loop = 0;
	unsigned int interface = 0;
	const char *power_string;
	char power_name[SUNXI_TVE_POWER_NAME];
	struct regulator *regu = NULL;
	struct device *dev = tve->dev;
	struct sunxi_tve_res_s *pres = &tve->tve_res;
#if IS_ENABLED(CONFIG_EXTCON)
	u32 sel = 0;
	char extcon_name[20];
#endif
	pres->tv_resync_pixel_num = -1;
	pres->tv_resync_line_num = -1;
	pres->tv_fake_detect = 0;
	pres->tv_tcon_color = 0x0;

	if (IS_ERR_OR_NULL(dev)) {
		DRM_ERROR("check point dev is err or null\n");
		return -1;
	}

	/* get power regulator */
	sprintf(power_name, "tv_power");
	ret = of_property_read_string(dev->of_node, power_name, &power_string);
	if (ret != 0) {
		DRM_ERROR("[TVE] dts not set: tv_power%d!\n", loop);
	} else {
		memcpy((void *)pres->power_name[loop], power_string, strlen(power_string) + 1);
		regu = regulator_get(dev, pres->power_name[loop]);
		if (IS_ERR_OR_NULL(regu))
			DRM_INFO("[TVE] get %s regulator is failed\n", pres->power_name[loop]);
		else
			pres->tve_regu[loop] = regu;
	}

	/* get interface type */
	ret = of_property_read_u32(dev->of_node, "interface", &interface);
	if (ret < 0)
		DRM_ERROR("[TVE] get tv interface failed!\n");
#if IS_ENABLED(CONFIG_EXTCON)
	/* register hpd on-off for cvbs */
	if (interface == DISP_TV_CVBS && sel == 0) {
		tve->hpd_extcon = devm_extcon_dev_allocate(dev, sunxi_tve_cable);
		if (IS_ERR_OR_NULL(tve->hpd_extcon)) {
			DRM_ERROR("[TVE] init notify alloc extcon node failed!!!\n");
			return -1;
		}

		ret = devm_extcon_dev_register(dev, tve->hpd_extcon);
		if (ret != 0) {
			DRM_ERROR("[TVE] init notify register extcon node failed!!!\n");
			return -1;
		}
		tve->hpd_extcon->name = "drm-cvbs";
		tve->is_compatible_cvbs = true;
	}
	/* register extcon device with interface */
	tve->extcon_dev[sel] = devm_extcon_dev_allocate(dev, sunxi_tve_cable);
	if (IS_ERR_OR_NULL(tve->extcon_dev[sel])) {
		DRM_ERROR("[TVE] init notify alloc extcon node failed!!!\n");
		return -1;
	}
	switch (interface) {
	case DISP_TV_CVBS:
		snprintf(extcon_name, sizeof(extcon_name), "tve%d_cvbs", sel);
		break;
	case DISP_TV_YPBPR:
		snprintf(extcon_name, sizeof(extcon_name), "tve%d_ypbpr", sel);
		break;
	case DISP_TV_SVIDEO:
		snprintf(extcon_name, sizeof(extcon_name), "tve%d_svideo", sel);
		break;
	case DISP_VGA:
		snprintf(extcon_name, sizeof(extcon_name), "tve%d_vga", sel);
		break;
	default:
		break;
	}
	ret = devm_extcon_dev_register(dev, tve->extcon_dev[sel]);
	if (ret != 0) {
		DRM_ERROR("[TVE] init notify register extcon node failed!!!\n");
		return -1;
	}
	tve->extcon_dev[sel]->name = devm_kstrdup(dev, extcon_name, GFP_KERNEL);
#else
	DRM_INFO("[TVE]  [warn] not set tve notify node!\n");
#endif

	/* enable power regulator and tcon clock of resource  */
	_sunxi_drv_tve_set_resource(tve, SUNXI_TVE_ENABLE);

	return 0;
}

static int __sunxi_tve_init_value(struct sunxi_drm_tve *tve)
{
	struct disp_device_config *info = &tve->disp_config;
	struct sunxi_tve_res_s *pres = &tve->tve_res;

	info->mode		   = pres->tvout_mode;
	info->format	   = DISP_CSC_TYPE_YUV444;	/* only yuv444 for cvbs */
	info->bits		 = DISP_DATA_8BITS;
	info->eotf		 = DISP_EOTF_BT709;
	info->cs		   = DISP_BT709;
	info->range		= (info->format == DISP_CSC_TYPE_RGB) ?
				DISP_COLOR_RANGE_0_255 : DISP_COLOR_RANGE_16_235;
	info->scan		 = DISP_SCANINFO_NO_DATA;
	info->aspect_ratio = HDMI_ACTIVE_ASPECT_4_3;

	/*  ==set info->format and info->bits  STVE_YUV420_8BITS  */
	tve->tve_ctrl.drv_pixel_format_cap  = BIT(STVE_RGB888_8BITS);
	tve->tve_ctrl.drv_pixel_format	  = BIT(STVE_RGB888_8BITS);
	tve->tve_ctrl.drv_dynamic_range_cap = BIT(STVE_SDR);
	tve->tve_ctrl.drv_dynamic_range	 = BIT(STVE_SDR);           /* == set info->eotf */
	tve->tve_ctrl.drv_prop_stand_cap	= BIT(STVE_STD_PAL);
	tve->tve_ctrl.drv_prop_stand		= BIT(STVE_STD_PAL);    /* == set info->mode */
	tve->tve_ctrl.drv_max_bits   = DISP_DATA_8BITS;
	return 0;
}

static int __sunxi_tve_init_adapter(struct sunxi_drm_tve *tve)
{
	/* init DAC adapter and hpd */
	u32 cali_value = 0, sel = 0;
	s32 i = 0, ret = 0;
	unsigned long rate = 0;
	unsigned int interface = 0;
	unsigned int boot_value, output_type, output_mode;
	char prop_name[32] = {0};
	char type_name[32] = {0};
	struct device *dev = tve->dev;
	struct sunxi_tve_res_s *pres = &tve->tve_res;
	static int offset[4] = {0, 0, 0, 0};

#if defined(CONFIG_ARCH_SUN8IW7)
	static unsigned int cali[4] = {512, 512, 512, 512};
#elif defined(CONFIG_ARCH_SUN50IW9) || defined(CONFIG_ARCH_SUN55IW7)
	static unsigned int cali[4] = {315, 315, 315, 315};
#else
	static unsigned int cali[4] = {625, 625, 625, 625};
#endif

#if defined(CONFIG_ARCH_SUN8IW7)
	s32 sid_turn = 0;
#endif

	/* get interface type */
	ret = of_property_read_u32(dev->of_node, "interface", &interface);
	if (ret < 0)
		DRM_ERROR("[TVE] get tv interface failed!\n");

	/* get all dac src and type */
	for (i = 0; i < DAC_COUNT; i++) {
		u32 value;
		u32 dac_no;

		/* parse dac_src index and save */
		snprintf(prop_name, sizeof(prop_name), "dac_src%d", i);
		ret = of_property_read_u32(dev->of_node, prop_name, &value);
		if (ret < 0) {
			DRM_INFO("[TVE] tve have no dac %d, prop_name:%s\n", i, prop_name);
			continue;
		}

		dac_no = value;
		pres->dac_no[i] = value;
		pres->dac_num++;

#if IS_ENABLED(CONFIG_AW_SID)
		/* parse offset value and save */
		cali_value = tve_low_get_sid(dac_no);
#endif

		if (cali_value) {
			if (interface == DISP_VGA)
				cali[dac_no] =	(cali_value >> 16) & 0xffff;
			else {
#if defined(CONFIG_ARCH_SUN8IW7)
				if (cali_value & (1 << 9))
					sid_turn = 0 + (cali_value & 0x1ff);
				else
					sid_turn = 0 - (cali_value & 0x1ff);

				sid_turn += 91;

				if (sid_turn >= 0)
					sid_turn = (1 << 9) | sid_turn;
				else
					sid_turn = 0 - sid_turn;

				cali_value = (u32)sid_turn;
#endif
				cali[dac_no] = cali_value & 0xffff;
			}
		}

		/* parse dac offset */
		offset[dac_no] = __get_offset(dev->of_node, i);

		/* parse dac type */
		snprintf(type_name, sizeof(type_name), "dac_type%d", i);
		ret = of_property_read_u32(dev->of_node, type_name, &value);
		if (ret < 0) {
			DRM_INFO("[TVE] tve have no type%d type_name:%s\n", i, type_name);
			pres->dac_type[i] = 7;
		} else {
			pres->dac_type[i] = value;
		}
	}

	for (i = 0; i < 4; i++) {
		pres->cali[i] = cali[i];
		pres->offset[i] = offset[i];
	}

	/* set default type and mode */
	pres->tvout_mode = DISP_TV_MOD_PAL;
	pres->tvout_type = DISP_OUTPUT_TYPE_TV;
	/* get type and mode according uboot */
	if (of_property_read_u32(dev->of_node, "boot_disp", &boot_value) < 0)
		DRM_INFO("[TVE] of_property_read disp.boot_disp fail\n");
	else {
		output_type = (boot_value >> (sel * 16) >>  8) & 0xff;
		output_mode = (boot_value) >> (sel * 16) & 0xff;
#if TVE_DEVICE_NUM == 1
		/*
		 * On the platform that only support 1 channel tvout,
		 * We need to check if tvout be enabled at bootloader
		 * through all paths. So here we check the disp1 part.
		 */
		if (output_type != DISP_OUTPUT_TYPE_TV) {
			output_type = (boot_value >> (1 * 16) >>  8) & 0xff;
			output_mode = (boot_value) >> (1 * 16) & 0xff;
		}
#endif
		pres->tvout_type = output_type;
		pres->tvout_mode = output_mode;
	}

	if ((pres->tvout_type == DISP_OUTPUT_TYPE_TV)
		|| (pres->tvout_type == DISP_OUTPUT_TYPE_VGA)) {
		tve_clk_config(pres->tvout_mode, pres->clk_tve, pres->clk_parent);
	} else {
		ret = tve_get_pixclk(&rate, &pres->tvout_mode);
		if (ret)
			DRM_ERROR("[TVE] %s:tve_get_pixclk fail!\n", __func__);
		ret = clk_set_rate(pres->clk_tve, rate);
		if (ret)
			DRM_ERROR("[TVE] fail to set rate(%ld) fo tve's clock!\n", rate);
	}

	mutex_init(&pres->mlock);
	tve_low_set_reg_base(sel, tve->tve_core.base_addr);

	return 0;
}

int _sunxi_tve_init(struct sunxi_tve_s *tve, struct sunxi_tve_res_s *pres)
{
	int ret = 0, sel = 0;
	struct device_node *root_node = NULL;
	const struct of_device_id *match = NULL;

	root_node = of_find_node_by_path("/");
	if (IS_ERR_OR_NULL(root_node)) {
		DRM_ERROR("[TVE] check point root_node is err or null\n");
		return -1;
	}

	match = of_match_node(tve_plat_match, root_node);
	if (IS_ERR_OR_NULL(match)) {
		DRM_ERROR("[TVE] check point match is err or null\n");
		return -1;
	}

	tve->plat_data = (struct sunxi_tve_plat_s *)match->data;
	if (IS_ERR_OR_NULL(tve->plat_data)) {
		DRM_ERROR("[TVE] check point plat_data is err or null\n");
		return -1;
	}

	if (!tve->smooth_boot) {
		DRM_INFO("[TVE] tve not smooth_boot\n");
		tve_low_init(sel, &pres->dac_no[0],
				pres->cali, pres->offset, pres->dac_type, pres->dac_num);
	} else {
		tve_low_sw_init(sel, &pres->dac_no[0],
				pres->dac_type, pres->dac_num);
	}

	return ret;
}

/* initial first tcon */
static int _sunxi_tve_init_get_tcon(struct device *dev)
{
	struct device_node *tcon_tv_node  = NULL;
	struct device_node *tve_endpoint = NULL;
	struct platform_device *tcon_pdev = NULL;
	struct sunxi_drm_tve  *tve = dev_get_drvdata(dev);
	struct sunxi_drm_device *sdrm = &tve->sdrm;

	if (IS_ERR_OR_NULL(tve)) {
		DRM_ERROR("[TVE]  [error] invalid tve");
		return -1;
	}

	/* find tve ports and save endpoint attr */
	tve_endpoint = of_graph_get_endpoint_by_regs(dev->of_node, 0, 0);
	if (IS_ERR_OR_NULL(tve_endpoint)) {
		DRM_ERROR("[TVE]  [error] invalid tve_endpoint");
		return -1;
	}

	/* find tve endpoint parent tv1 and save attr */
	tcon_tv_node = of_graph_get_remote_port_parent(tve_endpoint);
	if (IS_ERR_OR_NULL(tcon_tv_node)) {
		DRM_ERROR("[TVE]  [error] invalid tcon_tv_node");
		goto put_endpoint;
	}

	/* find to platform_device according TCON endpoint  */
	tcon_pdev = of_find_device_by_node(tcon_tv_node);
	if (IS_ERR_OR_NULL(tcon_pdev)) {
		DRM_ERROR("[TVE]  [error] invalid tcon_pdev");
		goto put_tcon;
	}

	/* save and release tcon-tv1 */
	sdrm->tcon_dev = &tcon_pdev->dev;
	sdrm->tcon_id = sunxi_tcon_of_get_id(sdrm->tcon_dev);

	return 0;
put_tcon:
	DRM_ERROR("tve init get tcon dev failed\n");
	of_node_put(tcon_tv_node);
put_endpoint:
	DRM_ERROR("tve init get end-point failed\n");
	of_node_put(tve_endpoint);
	return -1;
}

static int _sunxi_tve_init_sysfs(struct sunxi_drm_tve *tve)
{
	int ret = 0;
	dev_t dev_id = 0;
	struct class *clas = NULL;
	struct device *dev = NULL;

	if (IS_ERR_OR_NULL(tve)) {
		DRM_ERROR("[TVE] check point tve is err or null\n");
		return -1;
	}

	/* apply number for TVE device */
	ret = alloc_chrdev_region(&dev_id, 0, 1, "tve");
	if (ret != 0) {
		DRM_ERROR("[TVE] init dev failed when alloc dev id\n");
		goto err_region;
	}
	tve->tve_devid = dev_id;

	/* creat tve device class */
#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 3, 0)
	clas = class_create(THIS_MODULE, "tve");
#else
	clas = class_create("tve");
#endif
	if (IS_ERR_OR_NULL(clas)) {
		DRM_ERROR("[TVE] check point class is err or null\n");
		goto err_class;
	}
	tve->tve_class = clas;

	/* creat tve device */
	dev = device_create(clas, NULL, dev_id, NULL, "tve");
	if (IS_ERR_OR_NULL(dev)) {
		DRM_ERROR("[TVE] check point dev is err or null\n");
		goto err_device;
	}
	tve->tve_dev = dev;

	/* creat tve attr group */
	ret = sysfs_create_group(&dev->kobj, &_sunxi_tve_group);
	if (ret != 0) {
		DRM_ERROR("[TVE] init dev failed when creat sysfs group\n");
		goto err_group;
	}

	dev_set_drvdata(dev, tve);
	return 0;

err_group:
	device_destroy(clas, dev_id);
err_device:
	class_destroy(clas);
err_class:
	unregister_chrdev_region(dev_id, 1);
err_region:
	return -1;
}

static int _sunxi_tve_init_drv(struct sunxi_drm_tve *tve)
{
	int ret = -1, sel = 0;
	struct sunxi_tve_res_s *pres = &tve->tve_res;

	DRM_INFO("[TVE] %s start\n", __func__);
	/* parse device tree , gain clock and reset */
	ret = __sunxi_tve_init_dts(tve);
	if (ret != 0) {
		DRM_ERROR("[TVE] init dts failed!!!\n");
		return -1;
	}

	/* initial all clock (power tcon tve) */
	ret = __sunxi_tve_init_resource(tve);
	if (ret != 0) {
		DRM_ERROR("[TVE] init resource failed!!!\n");
		return -1;
	}

	/* tve_clk_init(0) */
	if (!pres->clk_tve)
		DRM_ERROR("[TVE] tve clk is NULL, sel0\n");
	else
		pres->clk_parent = clk_get_parent(pres->clk_tve);

	/* tve init DAC register adapter */
	ret = __sunxi_tve_init_adapter(tve);
	if (ret != 0) {
		DRM_ERROR("[TVE]  init  dac adapter failed\n");
		return -1;
	}

	/* tve config value init */
	ret = __sunxi_tve_init_value(tve);
	if (ret != 0)
		DRM_ERROR("[TVE] init config value failed\n");

	/* tve_core init */
	tve->tve_core.dev	= tve->dev;
	tve->tve_core.connect	= &tve->sdrm.connector;
	tve->tve_core.smooth_boot = tve->tve_ctrl.drv_boot_enable;
	ret = _sunxi_tve_init(&tve->tve_core, pres);
	if (ret != 0) {
		DRM_ERROR("[TVE] init core failed!!!\n");
		return -1;
	}

	/* hpd thread creat and enable */
	tve_hpdetect_enable(sel, tve);

	return 0;
}

/*  encoder and connector functions register    */
static int _sunxi_tve_init_drm(struct sunxi_drm_tve *tve)
{
	int ret = 0;
	struct sunxi_drm_device   *sdrm = &tve->sdrm;
	struct drm_device		 *drm  = sdrm->drm_dev;
	struct device_node	  *node = sdrm->tcon_dev->of_node;
	struct drm_encoder	*encoder  = &sdrm->encoder;
	struct drm_connector  *connect  = &sdrm->connector;

	if (IS_ERR_OR_NULL(node)) {
		DRM_ERROR("[TVE] check point node is err or null\n");
		return -1;
	}

	DRM_INFO("[TVE] %s start\n", __func__);
	/* drm encoder register */
	drm_encoder_helper_add(encoder, &sunxi_tve_encoder_helper_funcs);
	ret = drm_simple_encoder_init(drm, encoder, DRM_MODE_ENCODER_TVDAC);
	if (ret != 0) {
		DRM_ERROR("[TVE] drm tve register encoder failed\n");
		return -1;
	}
	encoder->possible_crtcs = drm_of_find_possible_crtcs(drm, node);
	encoder->possible_clones = drm_encoder_mask(encoder);

	/* drm connector register */
	connect->polled			= DRM_CONNECTOR_POLL_HPD;
	connect->connector_type	= DRM_MODE_CONNECTOR_Composite;
	connect->interlace_allowed = true;
	drm_connector_helper_add(connect, &sunxi_tve_connector_helper_funcs);
	ret = drm_connector_init(drm, connect,
			&sunxi_tve_connector_funcs, DRM_MODE_CONNECTOR_Composite);
	if (ret != 0) {
		drm_encoder_cleanup(encoder);
		DRM_ERROR("[TVE] drm tve register connector failed\n");
		return -1;
	}

	drm_connector_attach_encoder(connect, encoder);

	return 0;
}

static int sunxi_drm_tve_bind(struct device *dev, struct device *master, void *data)
{
	int ret = 0;
	bool boot_state = 0;
	struct drm_device *drm = NULL;
	struct sunxi_drm_tve  *tve = NULL;

	/* Detect whether it exists */
	DRM_INFO("[TVE] >>>>>>>>> %s start\n", __func__);
	if (IS_ERR_OR_NULL(dev)) {
		DRM_INFO("[TVE]  [error] invalid device");
		goto bind_ng;
	}

	if (IS_ERR_OR_NULL(master)) {
		DRM_INFO("[TVE]  [error] invalid master");
		goto bind_ng;
	}

	if (IS_ERR_OR_NULL(data)) {
		DRM_INFO("[TVE]  [error] invalid data");
		goto bind_ng;
	}

	/* construct tve and drm device */
	tve = devm_kzalloc(dev, sizeof(struct sunxi_drm_tve), GFP_KERNEL);
	if (IS_ERR_OR_NULL(tve)) {
		DRM_INFO("[TVE]  [error] invalid tve");
		goto bind_ng;
	}
	dev_set_drvdata(dev, tve);

	drm = (struct drm_device *)data;
	tve->dev = dev;
	tve->sdrm.drm_dev = drm;
	tve->sdrm.hw_id   = 0;

	/* get tcon-tv and tve */
	ret = _sunxi_tve_init_get_tcon(dev);
	if (ret != 0) {
		DRM_ERROR("[TVE] init get tcon_dev failed\n");
		goto bind_ng;
	}

	/* check tve enable or not in boot pharse */
	boot_state = sunxi_drm_check_device_boot_enabled(drm,
			DRM_MODE_CONNECTOR_Composite,
			tve->sdrm.hw_id);
	tve->tve_ctrl.drv_boot_enable = boot_state;

	/* init tve device sysfs */
	ret = _sunxi_tve_init_sysfs(tve);
	if (ret != 0) {
		DRM_ERROR("[TVE] init sysfs fail\n");
		goto bind_ng;
	}

	/* init tve driver hardware */
	ret = _sunxi_tve_init_drv(tve);
	if (ret != 0) {
		DRM_ERROR("[TVE] init drv fail\n");
		goto bind_ng;
	}

	/* init tve drm propertiy */
	ret = _sunxi_tve_init_drm(tve);
	if (ret != 0) {
		DRM_ERROR("[TVE]  init creat connect failed\n");
		goto bind_ng;
	}

	/* wake up for hpd */
#if IS_ENABLED(CONFIG_EXTCON)
	if (IS_ERR_OR_NULL(tve->tve_hpd_task))
		goto bind_ng;
#endif

	DRM_INFO("[TVE] tve devices bind done and ok <<<<<<<<<<\n\n");
	return 0;

bind_ng:
	DRM_ERROR("[TVE] tve devices bind failed!!!!!\n");
	return -1;
}

/*******************************************************************************
 *  sunxi tve deinitialization function
 ******************************************************************************/
static int _sunxi_tve_deinit_sysfs(struct device *dev)
{
	dev_t dev_id;
	struct kobject *kobj = NULL;
	struct class   *clas = NULL;
	struct sunxi_drm_tve *tve = dev_get_drvdata(dev);

	if (IS_ERR_OR_NULL(tve)) {
		DRM_ERROR("[TVE] cann't destory, check point tve is err or null\n");
		goto ret_err;
	}

	dev_id = tve->tve_devid;
	kobj = &tve->tve_dev->kobj;
	clas = tve->tve_class;

	if (IS_ERR_OR_NULL(kobj)) {
		DRM_ERROR("[TVE] cann't destory, check point kobj is err or null\n");
		goto ret_err;
	}

	if (IS_ERR_OR_NULL(clas)) {
		DRM_ERROR("[TVE] cann't destory, check point class is err or null\n");
		goto ret_err;
	}

	sysfs_remove_group(kobj, &_sunxi_tve_group);

	device_destroy(clas, dev_id);

	class_destroy(clas);

	unregister_chrdev_region(dev_id, 1);

	return 0;
ret_err:
	return -1;
}

static int _sunxi_tve_deinit_drv(struct device *dev)
{
	struct sunxi_drm_tve *tve = dev_get_drvdata(dev);

	if (IS_ERR_OR_NULL(tve)) {
		DRM_ERROR("[TVE] check point tve is err or null\n");
		return -1;
	}

	/* destory tve hpd thread */
#if IS_ENABLED(CONFIG_EXTCON)
	if (tve->tve_hpd_task) {
		kthread_stop(tve->tve_hpd_task);
		tve->tve_hpd_task = NULL;
	}
#endif

	_sunxi_drv_tve_regulator_off(tve);

	tve = NULL;
	return 0;
}

static void sunxi_drm_tve_unbind(struct device *dev, struct device *master, void *data)
{
	int ret = 0;

	ret = _sunxi_tve_deinit_sysfs(dev);
	if (ret != 0)
		DRM_INFO("[TVE]  [warn] tve dev exit failed\n\n");

	ret = _sunxi_tve_deinit_drv(dev);
	if (ret != 0)
		DRM_INFO("[TVE]  [warn] tve drv exit failed\n");

	DRM_INFO("[TVE] tve drv unbind done\n");
}

/* initialization function input */
static const struct of_device_id sunxi_tve_match[] = {
	{ .compatible =	"allwinner,sunxi-tv" },
	{},
};

static const struct component_ops sunxi_tve_compoent_ops = {
	.bind   = sunxi_drm_tve_bind,
	.unbind = sunxi_drm_tve_unbind,
};

static int sunxi_tve_probe(struct platform_device *pdev)
{
	DRM_INFO("[TVE] %s start\n", __func__);

	return component_add(&pdev->dev, &sunxi_tve_compoent_ops);
}

static int sunxi_tve_remove(struct platform_device *pdev)
{
	component_del(&pdev->dev, &sunxi_tve_compoent_ops);

	return 0;
}

struct platform_driver sunxi_tve_platform_driver = {
	.probe  = sunxi_tve_probe,
	.remove = sunxi_tve_remove,
	.driver = {
		   .name = "allwinner,sunxi-tv",
		   .owner = THIS_MODULE,
		   .of_match_table = sunxi_tve_match,
		   #ifdef CONFIG_PM_TVE_SLEEP
		   .pm = &sunxi_tve_pm_ops,
		   #endif
	},
};
