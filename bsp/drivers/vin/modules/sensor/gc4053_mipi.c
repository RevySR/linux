/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2026 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * A V4L2 driver for GC4053 MIPI sensors.
 *
 * Copyright (c) 2017 by Allwinnertech Co., Ltd.  http://www.allwinnertech.com
 *
 * Authors: Auto-generated for GC4053 sensor
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License version 2 as
 * published by the Free Software Foundation.
 */
#include "../../utility/vin_log.h"
#include <linux/init.h>
#include <linux/module.h>
#include <linux/slab.h>
#include <linux/i2c.h>
#include <linux/delay.h>
#include <linux/videodev2.h>
#include <linux/clk.h>
#include <media/v4l2-device.h>
#include <media/v4l2-mediabus.h>
#include <linux/io.h>

#include "camera.h"
#include "sensor_helper.h"

MODULE_AUTHOR("Auto-generated");
MODULE_DESCRIPTION("A low-level driver for GC4053 MIPI sensors");
MODULE_LICENSE("GPL");

#define MCLK              (24*1000*1000)
#define V4L2_IDENT_SENSOR  0x4053

/*
 * Sensor register definitions
 */
#define ID_REG_HIGH		0x03f0
#define ID_REG_LOW		0x03f1
#define ID_VAL_HIGH		((V4L2_IDENT_SENSOR) >> 8)
#define ID_VAL_LOW		((V4L2_IDENT_SENSOR) & 0xff)
#define SENSOR_FRAME_RATE 30

/*
 * The GC4053 i2c address
 */
#define I2C_ADDR 0x62

#define SENSOR_NUM 0x2
#define SENSOR_NAME "gc4053_mipi"
#define SENSOR_NAME_2 "gc4053_mipi_2"

static int gc4053_sensor_vts;

static int shutter_delay = 1;
static int shutter_delay_cnt;
static int fps_change_flag;


static struct regval_list sensor_default_regs[] = {
};

static struct regval_list sensor_fmt_raw[] = {

};

/*
 * 2560x1440@30fps- 2 Lane MIPI
 * GC4053_MIPI_2L_raw10_2560*1440_30fps
 * Mclk=24 MHz, mipi_rate=648 Mbps/lane, Fvco=1296 Mbps
 * wpclk=162 MHz, rpclk=129.6 MHz, FL=1562, HB=864
 */
static struct regval_list sensor_2560x1440p30_regs[] = {
	{0x03fe, 0xff},
	{0x03fe, 0x00},
	{0x03fe, 0x10},
	{0x03b0, 0x06},
	{0x0b4d, 0x02},
	{0x0d40, 0x01},
	{0x031c, 0x17},
	{0x03be, 0xff},
	{0x0d12, 0x05},
	{0x0d15, 0x03},
	{0x0d17, 0xa2},
	{0x0d18, 0x24},
	{0x0d19, 0x48},
	{0x03bb, 0xff},
	{0x0d10, 0x06},
	{0x0d10, 0x07},
	{0x0d38, 0x37},
	{0x0d39, 0x06},
	{0x0b4e, 0x77},
	{0x0e0b, 0xe0},
	{0x0e4d, 0x6f},
	{0x0e4c, 0x73},
	{0x0e0c, 0x00},
	{0x0e0f, 0x00},
	{0x0b40, 0x68},
	{0x0b43, 0xff},
	{0x0b41, 0x11},
	{0x0d31, 0x05},
	{0x0e34, 0x03},
	{0x0e35, 0xce},
	{0x0e38, 0x04},
	{0x0b42, 0x01},
	{0x0e49, 0x0c},
	{0x0e50, 0x70},
	{0x0e15, 0x20},
	{0x0e3f, 0x26},
	{0x0e1a, 0x12},
	{0x0e4e, 0x5a},
	{0x0e4f, 0x52},
	{0x0e51, 0x21},
	{0x0e52, 0x21},
	{0x0e53, 0x21},
	{0x0e54, 0x21},
	{0x0e40, 0x1c},
	{0x03bf, 0x08},
	{0x0d30, 0x38},
	{0x0d2f, 0x05},
	{0x0e3d, 0x1f},
	{0x0e55, 0x16},
	{0x0e56, 0xc9},
	{0x0c23, 0x40},
	{0x0e1d, 0x1d},
	{0x0e1f, 0x01},
	{0x0e19, 0x0f},
	{0x0e23, 0x0f},
	{0x0e3b, 0x1c},
	{0x0e3e, 0x1c},
	{0x0485, 0x5a},
	{0x0e37, 0xc0},
	{0x0e39, 0x00},
	{0x0b47, 0x01},
	{0x0e72, 0x0e},
	{0x0e73, 0x12},
	{0x0e74, 0x0e},
	{0x0e33, 0x0a},
	{0x0e2f, 0x0b},
	{0x0b45, 0x06},
	{0x03bd, 0x47},
	{0x0151, 0x0a},
	{0x03bf, 0x00},
	{0x0121, 0x01},
	{0x0219, 0xc2},
	{0x0217, 0x82},
	{0x0259, 0x05},
	{0x025a, 0xbc},
	{0x0340, 0x06},
	{0x0341, 0x1a},
	{0x0342, 0x03},
	{0x0343, 0x60},
	{0x0212, 0x1c},
	{0x0213, 0x04},
	{0x0350, 0x1e},
	{0x0346, 0x00},
	{0x0347, 0x00},
	{0x0348, 0x0a},
	{0x0349, 0x08},
	{0x034e, 0x0a},
	{0x034f, 0x28},
	{0x0b0c, 0x00},
	{0x0b0d, 0x03},
	{0x0c14, 0x03},
	{0x0b0e, 0x05},
	{0x0b0f, 0x05},
	{0x0094, 0x0a},
	{0x0095, 0x00},
	{0x0099, 0x04},
	{0x009b, 0x04},
	{0x0002, 0xd0},
	{0x0004, 0x0f},
	{0x0080, 0x02},
	{0x05be, 0x01},
	{0x0038, 0x00},
	{0x0039, 0x00},
	{0x003a, 0x00},
	{0x003b, 0x00},
	{0x0070, 0x40},
	{0x0d04, 0x00},
	{0x0d05, 0x02},
	{0x0202, 0x00},
	{0x0203, 0x10},
	{0x0800, 0x01},
	{0x0810, 0x01},
	{0x0810, 0x00},
	{0x0801, 0xdd},
	{0x0803, 0xc0},
	{0x080b, 0x9a},
	{0x0880, 0x00},
	{0x0881, 0x00},
	{0x0885, 0x00},
	{0x0886, 0x40},
	{0x0885, 0x00},
	{0x0886, 0x59},
	{0x0885, 0x00},
	{0x0886, 0x80},
	{0x0885, 0x00},
	{0x0886, 0xb3},
	{0x0885, 0x01},
	{0x0886, 0x00},
	{0x0885, 0x01},
	{0x0886, 0x66},
	{0x0885, 0x01},
	{0x0886, 0xf4},
	{0x0885, 0x02},
	{0x0886, 0xc8},
	{0x0885, 0x03},
	{0x0886, 0xdf},
	{0x0885, 0x05},
	{0x0886, 0x7a},
	{0x0885, 0x07},
	{0x0886, 0xaa},
	{0x0885, 0x0a},
	{0x0886, 0xd7},
	{0x0885, 0x0e},
	{0x0886, 0xe0},
	{0x0880, 0x00},
	{0x0881, 0x0d},
	{0x0885, 0x0d},
	{0x0886, 0x04},
	{0x0885, 0x0d},
	{0x0886, 0x05},
	{0x0885, 0x0e},
	{0x0886, 0x3b},
	{0x0885, 0x0e},
	{0x0886, 0x3e},
	{0x0885, 0x04},
	{0x0886, 0x36},
	{0x0885, 0x00},
	{0x0886, 0x70},
	{0x0885, 0x00},
	{0x0886, 0x53},
	{0x0885, 0x00},
	{0x0886, 0x52},
	{0x0885, 0x0e},
	{0x0886, 0x0c},
	{0x0885, 0x00},
	{0x0886, 0x52},
	{0x0880, 0x00},
	{0x0881, 0x17},
	{0x0885, 0x02},
	{0x0886, 0x00},
	{0x0885, 0x1c},
	{0x0886, 0x1c},
	{0x0885, 0x40},
	{0x0886, 0x20},
	{0x0885, 0x00},
	{0x0886, 0x50},
	{0x0885, 0x00},
	{0x0886, 0x00},
	{0x0880, 0x00},
	{0x0881, 0x1c},
	{0x0885, 0x03},
	{0x0886, 0x00},
	{0x0885, 0x1d},
	{0x0886, 0x1d},
	{0x0885, 0x40},
	{0x0886, 0x20},
	{0x0885, 0x00},
	{0x0886, 0x50},
	{0x0885, 0x00},
	{0x0886, 0x00},
	{0x0880, 0x00},
	{0x0881, 0x21},
	{0x0885, 0x04},
	{0x0886, 0x00},
	{0x0885, 0x1e},
	{0x0886, 0x1e},
	{0x0885, 0x40},
	{0x0886, 0x20},
	{0x0885, 0x00},
	{0x0886, 0x40},
	{0x0885, 0x00},
	{0x0886, 0x00},
	{0x0880, 0x00},
	{0x0881, 0x26},
	{0x0885, 0x05},
	{0x0886, 0x00},
	{0x0885, 0x1f},
	{0x0886, 0x1f},
	{0x0885, 0x40},
	{0x0886, 0x20},
	{0x0885, 0x00},
	{0x0886, 0x64},
	{0x0885, 0x00},
	{0x0886, 0x80},
	{0x0880, 0x00},
	{0x0881, 0x2b},
	{0x0885, 0x06},
	{0x0886, 0x00},
	{0x0885, 0x20},
	{0x0886, 0x20},
	{0x0885, 0x40},
	{0x0886, 0x20},
	{0x0885, 0x00},
	{0x0886, 0x64},
	{0x0885, 0x00},
	{0x0886, 0x80},
	{0x0880, 0x00},
	{0x0881, 0x30},
	{0x0885, 0x07},
	{0x0886, 0x00},
	{0x0885, 0x20},
	{0x0886, 0x20},
	{0x0885, 0x40},
	{0x0886, 0x20},
	{0x0885, 0x00},
	{0x0886, 0x59},
	{0x0885, 0x00},
	{0x0886, 0x80},
	{0x0880, 0x00},
	{0x0881, 0x35},
	{0x0885, 0x97},
	{0x0886, 0x04},
	{0x0885, 0x21},
	{0x0886, 0x21},
	{0x0885, 0x40},
	{0x0886, 0x20},
	{0x0885, 0x00},
	{0x0886, 0x6b},
	{0x0885, 0x00},
	{0x0886, 0x80},
	{0x0880, 0x00},
	{0x0881, 0x3a},
	{0x0885, 0x07},
	{0x0886, 0x08},
	{0x0885, 0x22},
	{0x0886, 0x22},
	{0x0885, 0x40},
	{0x0886, 0x20},
	{0x0885, 0x00},
	{0x0886, 0x43},
	{0x0885, 0x00},
	{0x0886, 0x80},
	{0x0880, 0x00},
	{0x0881, 0x3f},
	{0x0885, 0x4f},
	{0x0886, 0x0a},
	{0x0885, 0x22},
	{0x0886, 0x22},
	{0x0885, 0x40},
	{0x0886, 0x20},
	{0x0885, 0x00},
	{0x0886, 0x44},
	{0x0885, 0x00},
	{0x0886, 0x80},
	{0x0880, 0x00},
	{0x0881, 0x44},
	{0x0885, 0x07},
	{0x0886, 0x0c},
	{0x0885, 0x23},
	{0x0886, 0x23},
	{0x0885, 0x40},
	{0x0886, 0x30},
	{0x0885, 0x00},
	{0x0886, 0x48},
	{0x0885, 0x00},
	{0x0886, 0x80},
	{0x0880, 0x00},
	{0x0881, 0x49},
	{0x0885, 0x2f},
	{0x0886, 0x0d},
	{0x0885, 0x24},
	{0x0886, 0x24},
	{0x0885, 0x3f},
	{0x0886, 0x30},
	{0x0885, 0x00},
	{0x0886, 0x4a},
	{0x0885, 0x00},
	{0x0886, 0x80},
	{0x0880, 0x00},
	{0x0881, 0x4e},
	{0x0885, 0x07},
	{0x0886, 0x0e},
	{0x0885, 0x24},
	{0x0886, 0x24},
	{0x0885, 0x3f},
	{0x0886, 0x40},
	{0x0885, 0x00},
	{0x0886, 0x30},
	{0x0885, 0x00},
	{0x0886, 0x80},
	{0x0880, 0x00},
	{0x0881, 0x53},
	{0x0885, 0x97},
	{0x0886, 0x0e},
	{0x0885, 0x24},
	{0x0886, 0x24},
	{0x0885, 0x3e},
	{0x0886, 0x60},
	{0x0885, 0x10},
	{0x0886, 0x30},
	{0x0885, 0x10},
	{0x0886, 0x80},
	{0x080c, 0x41},
	{0x0803, 0xc1},
	{0x0807, 0x00},
	{0x0808, 0x40},
	{0x021a, 0x10},
	{0x0476, 0x01},
	{0x0438, 0x3c},
	{0x0439, 0x3c},
	{0x044c, 0x7c},
	{0x044d, 0x7c},
	{0x044e, 0x7c},
	{0x044f, 0x7c},
	{0x0443, 0x02},
	{0x0448, 0x04},
	{0x0449, 0x04},
	{0x044a, 0x04},
	{0x044b, 0x04},
	{0x0436, 0x70},
	{0x043a, 0x03},
	{0x043b, 0x03},
	{0x0434, 0x40},
	{0x0437, 0x03},
	{0x0431, 0xa0},
	{0x045c, 0x08},
	{0x0004, 0x0f},
	{0x0052, 0x00},
	{0x0053, 0x50},
	{0x0055, 0x24},
	{0x0040, 0x24},
	{0x0043, 0x76},
	{0x0044, 0x69},
	{0x0045, 0x58},
	{0x0046, 0x57},
	{0x0047, 0x36},
	{0x0049, 0xc1},
	{0x0072, 0x89},
	{0x0073, 0x85},
	{0x0c20, 0x05},
	{0x0c1d, 0x02},
	{0x0c1e, 0xa5},
	{0x0c1f, 0xb4},
	{0x0c1b, 0x00},
	{0x0c1c, 0x80},
	{0x0a67, 0x80},
	{0x0a58, 0x0c},
	{0x0a59, 0x0c},
	{0x0a53, 0x4e},
	{0x0a74, 0x0c},
	{0x0a68, 0x08},
	{0x0a6f, 0x08},
	{0x0a4e, 0x00},
	{0x0a4f, 0x00},
	{0x031c, 0x1f},
	{0x05be, 0x00},
	{0x05a9, 0x01},
	{0x002e, 0x00},
	{0x0a90, 0x83},
	{0x0aac, 0x00},
	{0x0aad, 0xe0},
	{0x0ac3, 0x02},
	{0x0028, 0x0a},
	{0x0029, 0x08},
	{0x002a, 0x05},
	{0x002b, 0xa8},
	{0x0a94, 0x80},
	{REG_DLY, 20},
	{0x05be, 0x01},
	{0x0080, 0x02},
	{0x0020, 0xc0},
	{0x0261, 0x13},
	{0x0100, 0x03},
	{0x010a, 0x01},
	{0x010b, 0x01},
	{0x010c, 0x2b},
	{0x010d, 0x0c},
	{0x010e, 0x80},
	{0x0102, 0x10},
	{0x0141, 0x06},
	{0x0142, 0x05},
	{0x0143, 0x16},
	{0x0144, 0x02},
	{0x0145, 0x1c},
	{0x0146, 0x08},
	{0x0147, 0x08},
	{0x0149, 0x06},
	{0x014a, 0x08},
	{0x014b, 0x07},
	{0x0320, 0x13},
	{0x0327, 0x46},
	{0x0336, 0x01},
	{0x0336, 0x00},
	{0x03fe, 0x00},
};

static int sensor_g_exp(struct v4l2_subdev *sd, __s32 *value)
{
	struct sensor_info *info = to_state(sd);
	*value = info->exp;
	sensor_dbg("sensor_get_exposure = %d\n", info->exp);
	return 0;
}

/*
 * GC4053 :
 * - 0x0202: exp_high [13:8] (6 bits, mask 0x3f)
 * - 0x0203: exp_low[7:0] (8 bits, mask 0xff)
 */
static int sensor_s_exp(struct v4l2_subdev *sd, unsigned int exp_val,
			unsigned int exp_short)
{
	data_type explow, exphigh;
	struct sensor_info *info = to_state(sd);
	unsigned int sensor_exp;
	sensor_exp = exp_val / 16;

	if (sensor_exp < 1)
		sensor_exp = 1;
	if (sensor_exp > (gc4053_sensor_vts - 24))
		sensor_exp = gc4053_sensor_vts - 24;

	exphigh = (unsigned char)((sensor_exp >> 8) & 0x3f);
	explow = (unsigned char)(sensor_exp & 0xff);

	if (info->isp_wdr_mode == ISP_DOL_WDR_MODE) {
		sensor_write(sd, 0x0202, exphigh);
		sensor_write(sd, 0x0203, explow);
		exphigh = (unsigned char)((exp_short >> 8) & 0x3f);
		explow = (unsigned char)(exp_short & 0xff);
		sensor_dbg("sensor_set_long_exp = %d line Done!\n", exp_val);
		sensor_dbg("sensor_set_short_exp = %d line Done!\n", exp_short);
	} else {
		sensor_write(sd, 0x0202, exphigh);
		sensor_write(sd, 0x0203, explow);

		sensor_dbg("sensor_set_exp = %d line Done!\n", exp_val);
	}

	info->exp = exp_val;
	return 0;
}

static int sensor_g_gain(struct v4l2_subdev *sd, __s32 *value)
{
	struct sensor_info *info = to_state(sd);
	*value = info->gain;
	sensor_dbg("sensor_get_gain = %d\n", info->gain);
	return 0;
}

static int sensor_s_gain(struct v4l2_subdev *sd, int gain_val)
{
	struct sensor_info *info = to_state(sd);
	data_type gainlow = 0;
	data_type gainhigh = 0;
	unsigned int reg_val;

	if (gain_val < 16)
		gain_val = 16;
	if (gain_val > 4080)
		gain_val = 4080;

	reg_val = (unsigned int)(gain_val * 4);
	gainhigh = (data_type)((reg_val >> 8) & 0x3f);
	gainlow = (data_type)(reg_val & 0xff);

	if (info->isp_wdr_mode == ISP_DOL_WDR_MODE) {

	}


	sensor_write(sd, 0x0807, gainhigh);
	sensor_write(sd, 0x0808, gainlow);

	sensor_dbg("sensor_set_gain = %d (Q4), reg_val = %d, 0x0807 = 0x%02x, 0x0808 = 0x%02x Done!\n",
		   gain_val, reg_val, gainhigh, gainlow);
	info->gain = gain_val;

	return 0;
}

static int sensor_s_exp_gain(struct v4l2_subdev *sd,
			     struct sensor_exp_gain *exp_gain)
{
	struct sensor_info *info = to_state(sd);
	struct sensor_win_size *wsize = info->current_wins;
	int exp_val, exp_mid_val, gain_val;

	int shutter, frame_length;

	exp_val = exp_gain->exp_val;
	exp_mid_val = exp_gain->exp_mid_val;
	gain_val = exp_gain->gain_val;

	if (info->isp_wdr_mode == ISP_DOL_WDR_MODE) {
		if (exp_mid_val < wsize->intg_min) {
			sensor_err("exp_mid_val(%d) < (%d), please check!\n",
				   exp_mid_val, wsize->intg_min);
			return -1;
		}
	}

	if (gain_val < 16)
		gain_val = 16;


	if (!fps_change_flag) {
		shutter = exp_val >> 4;

		if (shutter > (gc4053_sensor_vts - 16)) {
			frame_length = shutter + 16;
		} else {
			frame_length = gc4053_sensor_vts;
		}
	sensor_write(sd, 0x0340, (frame_length >> 8) & 0x3F);  // [13:8]
	sensor_write(sd, 0x0341, frame_length & 0xFF);  //[7:0]

	}

	sensor_s_exp(sd, exp_val, exp_mid_val);
	sensor_s_gain(sd, gain_val);

	sensor_dbg("sensor_set_gain exp = %d, %d Done!\n", gain_val, exp_val);

	info->exp = exp_val;
	info->gain = gain_val;
	return 0;
}

static int sensor_g_fps(struct v4l2_subdev *sd, struct sensor_fps *fps)
{
	struct sensor_info *info = to_state(sd);
	struct sensor_win_size *wsize = info->current_wins;
	data_type frame_length = 0, act_vts = 0;

	sensor_read(sd, 0x0340, &frame_length);
	act_vts = frame_length << 8;
	sensor_read(sd, 0x0341, &frame_length);
	act_vts |= frame_length;

	fps->fps = wsize->pclk / (wsize->hts * act_vts);
	sensor_dbg("fps = %d\n", fps->fps);

	return 0;
}

static int sensor_s_fps(struct v4l2_subdev *sd, struct sensor_fps *fps)
{
	struct sensor_info *info = to_state(sd);
	struct sensor_win_size *wsize = info->current_wins;

	gc4053_sensor_vts = wsize->pclk / fps->fps / wsize->hts;
	fps_change_flag = 1;

	sensor_dbg("gc4053_sensor_vts: %d.\n", gc4053_sensor_vts);
	return 0;
}

static int sensor_get_fmt_mbus_core(struct v4l2_subdev *sd, int *code)
{
	struct sensor_info *info = to_state(sd);
	*code = info->fmt->mbus_code;
	return 0;
}

/*
 * GC4053 flip ctrl: 0x022c
 * - bit[0]: (hflip)
 * - bit[1]: (vflip)
 * - 00=Normal, 01=Hflip, 10=Vflip, 11=Both
 */
static int sensor_s_vflip(struct v4l2_subdev *sd, int enable)
{
	data_type get_value;
	data_type set_value;
	int times_out = 5;
	int ret;

	if (!(enable == 0 || enable == 1)) {
		sensor_err("Invalid parameter!!!\n");
		return -EINVAL;
	}

	ret = sensor_read(sd, 0x022c, &get_value);
	if (ret != 0)
		return ret;

	if (enable)
		set_value = get_value | 0x02;
	else
		set_value = get_value & 0xfd;

	do {
		sensor_write(sd, 0x022c, set_value);
		ret = sensor_read(sd, 0x022c, &get_value);
		sensor_dbg("[V] ret:%d, get_value = 0x%x, times_out:%d\n",
			   ret, get_value, times_out);
		usleep_range(5000, 10000);
		times_out--;
	} while ((get_value != set_value) && (times_out >= 0));

	if ((times_out < 0) && (get_value != set_value)) {
		sensor_err("set vflip failed, please set more times!!!\n");
		return -EIO;
	}

	return 0;
}

/*
 * GC4053 hflip_ctrl: 0x022c
 * - bit[0]:  (hflip)
 */
static int sensor_s_hflip(struct v4l2_subdev *sd, int enable)
{
	data_type get_value;
	data_type set_value;
	int times_out = 5;
	int ret;

	if (!(enable == 0 || enable == 1)) {
		sensor_err("Invalid parameter!!!\n");
		return -EINVAL;
	}

	ret = sensor_read(sd, 0x022c, &get_value);
	if (ret != 0)
		return ret;

	if (enable)
		set_value = get_value | 0x01;
	else
		set_value = get_value & 0xfe;
	do {
		sensor_write(sd, 0x022c, set_value);
		ret = sensor_read(sd, 0x022c, &get_value);
		sensor_dbg("[H] ret:%d, get_value = 0x%x, times_out:%d\n",
			   ret, get_value, times_out);
		usleep_range(5000, 10000);
		times_out--;
	} while ((get_value != set_value) && (times_out >= 0));

	if ((times_out < 0) && (get_value != set_value)) {
		sensor_err("set hflip failed, please set more times!!!\n");
		return -EIO;
	}

	return 0;
}

static int sensor_s_sw_stby(struct v4l2_subdev *sd, int on_off)
{
	int ret;
	data_type rdval;

	ret = sensor_read(sd, 0x0100, &rdval);
	if (ret != 0)
		return ret;

	if (on_off == STBY_ON)
		ret = sensor_write(sd, 0x0100, 0x00);
	else
		ret = sensor_write(sd, 0x0100, 0x03);
	return ret;
}


static int sensor_power(struct v4l2_subdev *sd, int on)
{
	int ret = 0;

	switch (on) {
	case STBY_ON:
		sensor_dbg("STBY_ON!\n");
		cci_lock(sd);
		ret = sensor_s_sw_stby(sd, STBY_ON);
		if (ret < 0)
			sensor_err("soft stby failed!\n");
		usleep_range(10000, 16350);
		cci_unlock(sd);
		break;

	case STBY_OFF:
		sensor_dbg("STBY_OFF!\n");
		cci_lock(sd);
		usleep_range(10000, 16350);
		ret = sensor_s_sw_stby(sd, STBY_OFF);
		if (ret < 0)
			sensor_err("soft stby off failed!\n");
		cci_unlock(sd);
		break;

	case PWR_ON:
		sensor_dbg("PWR_ON!\n");
		cci_lock(sd);

		vin_gpio_set_status(sd, PWDN, 1);
		vin_gpio_set_status(sd, RESET, 1);

		vin_gpio_write(sd, RESET, CSI_GPIO_LOW);
		vin_gpio_write(sd, PWDN, CSI_GPIO_LOW);

		vin_set_pmu_channel(sd, IOVDD, ON);
		usleep_range(1000, 2000);
		vin_set_pmu_channel(sd, DVDD, ON);
		usleep_range(1000, 2000);
		vin_set_pmu_channel(sd, AVDD, ON);
		usleep_range(6000, 7000);

		vin_gpio_write(sd, RESET, CSI_GPIO_HIGH);
		vin_gpio_write(sd, PWDN, CSI_GPIO_HIGH);
		usleep_range(10000, 12000);

		vin_set_mclk(sd, ON);
		usleep_range(5000, 6000);
		vin_set_mclk_freq(sd, MCLK);

		cci_unlock(sd);
		break;

	case PWR_OFF:
		sensor_dbg("PWR_OFF!\n");
		cci_lock(sd);

		vin_gpio_write(sd, RESET, CSI_GPIO_LOW);
		vin_gpio_write(sd, PWDN, CSI_GPIO_LOW);

		vin_set_mclk(sd, OFF);

		vin_set_pmu_channel(sd, AVDD, OFF);
		usleep_range(1000, 2000);
		vin_set_pmu_channel(sd, DVDD, OFF);
		usleep_range(1000, 2000);
		vin_set_pmu_channel(sd, IOVDD, OFF);

		vin_gpio_set_status(sd, RESET, 0);
		vin_gpio_set_status(sd, PWDN, 0);

		cci_unlock(sd);
		break;

	default:
		return -EINVAL;
	}

	return 0;
}

static int sensor_reset(struct v4l2_subdev *sd, u32 val)
{
	switch (val) {
	case 0:
		vin_gpio_write(sd, RESET, CSI_GPIO_HIGH);
		usleep_range(1000, 1635);
		break;
	case 1:
		vin_gpio_write(sd, RESET, CSI_GPIO_LOW);
		usleep_range(1000, 1635);
		break;
	default:
		return -EINVAL;
	}
	return 0;
}

static int sensor_detect(struct v4l2_subdev *sd)
{
#if !IS_ENABLED(CONFIG_VIN_INIT_MELIS)
	unsigned int SENSOR_ID = 0;
	data_type rdval;
	int cnt = 0;

	sensor_read(sd, 0x03f0, &rdval);
	SENSOR_ID |= (rdval << 8);
	sensor_read(sd, 0x03f1, &rdval);
	SENSOR_ID |= (rdval);
	sensor_print("V4L2_IDENT_SENSOR = 0x%x\n", SENSOR_ID);

	while ((SENSOR_ID != V4L2_IDENT_SENSOR) && (cnt < 5)) {
		SENSOR_ID = 0;
		sensor_read(sd, 0x03f0, &rdval);
		SENSOR_ID |= (rdval << 8);
		sensor_read(sd, 0x03f1, &rdval);
		SENSOR_ID |= (rdval);
		sensor_print("retry = %d, V4L2_IDENT_SENSOR = 0x%x\n", cnt, SENSOR_ID);
		cnt++;
	}

	if (SENSOR_ID != V4L2_IDENT_SENSOR)
		return -ENODEV;
#endif
	return 0;
}

static int sensor_init(struct v4l2_subdev *sd, u32 val)
{
	int ret;
	struct sensor_info *info = to_state(sd);

	sensor_dbg("sensor_init\n");

	ret = sensor_detect(sd);
	if (ret) {
		sensor_err("chip found is not an target chip.\n");
		return ret;
	}

	info->focus_status = 0;
	info->low_speed = 0;
	info->width = 2560;
	info->height = 1440;
	info->hflip = 0;
	info->vflip = 0;
	info->gain = 0;
	info->exp = 0;

	info->tpf.numerator = 1;
	info->tpf.denominator = 30;

	return 0;
}


static long sensor_ioctl(struct v4l2_subdev *sd, unsigned int cmd, void *arg)
{
	int ret = 0;
	struct sensor_info *info = to_state(sd);

	switch (cmd) {
	case GET_CURRENT_WIN_CFG:
		if (info->current_wins != NULL) {
			memcpy(arg, info->current_wins,
			       sizeof(struct sensor_win_size));
			ret = 0;
		} else {
			sensor_err("empty wins!\n");
			ret = -1;
		}
		break;
	case SET_FPS:
		ret = 0;
		break;
	case VIDIOC_VIN_SENSOR_EXP_GAIN:
		ret = sensor_s_exp_gain(sd, (struct sensor_exp_gain *)arg);
		break;
	case VIDIOC_VIN_SENSOR_SET_FPS:
		ret = sensor_s_fps(sd, (struct sensor_fps *)arg);
		break;
	case VIDIOC_VIN_SENSOR_GET_FPS:
		ret = sensor_g_fps(sd, (struct sensor_fps *)arg);
		break;
	case VIDIOC_VIN_SENSOR_CFG_REQ:
		sensor_cfg_req(sd, (struct sensor_config *)arg);
		break;
	case VIDIOC_VIN_GET_SENSOR_CODE:
		sensor_get_fmt_mbus_core(sd, (int *)arg);
		break;
	default:
		return -EINVAL;
	}
	return ret;
}

#if IS_ENABLED(CONFIG_COMPAT)
static long sensor_compat_ioctl32(struct v4l2_subdev *sd,
	unsigned int cmd, unsigned long arg)
{
	void __user *ptr = (void __user *)arg;
	long ret = 0;

	switch (cmd) {
	case VIDIOC_VIN_SENSOR_EXP_GAIN: {
		struct sensor_exp_gain exp_gain;
		if (copy_from_user(&exp_gain, ptr, sizeof(exp_gain)))
			return -EFAULT;
		ret = sensor_s_exp_gain(sd, &exp_gain);
		break;
	}
	case VIDIOC_VIN_SENSOR_SET_FPS: {
		struct sensor_fps fps;
		if (copy_from_user(&fps, ptr, sizeof(fps)))
			return -EFAULT;
		ret = sensor_s_fps(sd, &fps);
		break;
	}
	case VIDIOC_VIN_SENSOR_GET_FPS: {
		struct sensor_fps fps;
		ret = sensor_g_fps(sd, &fps);
		if (copy_to_user(ptr, &fps, sizeof(fps)))
			return -EFAULT;
		break;
	}
	case VIDIOC_VIN_SENSOR_CFG_REQ: {
		struct sensor_config config;
		if (copy_from_user(&config, ptr, sizeof(config)))
			return -EFAULT;
		sensor_cfg_req(sd, &config);
		break;
	}
	default:
		ret = -ENOTTY;
		break;
	}
	return ret;
}
#endif

/*
 * GC4053: RAW10, Bayer order = GrRBGb (GRBG)
 */
static struct sensor_format_struct sensor_formats[] = {
	{
		.desc = "Raw RGB Bayer 10bit",
		.mbus_code = MEDIA_BUS_FMT_SGRBG10_1X10,
		.regs = sensor_fmt_raw,
		.regs_size = ARRAY_SIZE(sensor_fmt_raw),
		.bpp = 1
	},
};

static struct sensor_win_size sensor_win_sizes[] = {
	{
		.width = 2560,
		.height = 1440,
		.hoffset = 0,
		.voffset = 0,
		.hts = 3424, //Hb=864,hts=w+HB=3424
		.vts = 1562,
		.pclk = 160448640,
		.mipi_bps = 1296000000,
		.fps_fixed = 30,
		.bin_factor = 1,
		.intg_min = 1 << 4,
		.intg_max = (1562 - 8) << 4,
		.gain_min = 1 << 4,
		.gain_max = 255 << 4,
		.regs = sensor_2560x1440p30_regs,
		.regs_size = ARRAY_SIZE(sensor_2560x1440p30_regs),
		.set_size = NULL,
	},
};

#define N_FMTS ARRAY_SIZE(sensor_formats)
#define N_WIN_SIZES (ARRAY_SIZE(sensor_win_sizes))


/*
 * GC4053: 2 Lane MIPI
 */
#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 0)
static int sensor_g_mbus_config(struct v4l2_subdev *sd, unsigned int pad,
				struct v4l2_mbus_config *cfg)
{
	struct sensor_info *info = to_state(sd);

	cfg->type = V4L2_MBUS_CSI2_DPHY;
	if (info->isp_wdr_mode == ISP_DOL_WDR_MODE)
		cfg->bus.mipi_csi2.num_data_lanes = 0 | V4L2_MBUS_CSI2_2_LANE | V4L2_MBUS_CSI2_CHANNEL_0 | V4L2_MBUS_CSI2_CHANNEL_1;
	else
		cfg->bus.mipi_csi2.num_data_lanes = 0 | V4L2_MBUS_CSI2_2_LANE | V4L2_MBUS_CSI2_CHANNEL_0;

	return 0;
}
#elif LINUX_VERSION_CODE >= KERNEL_VERSION(5, 10, 0)
static int sensor_g_mbus_config(struct v4l2_subdev *sd, unsigned int pad,
				struct v4l2_mbus_config *cfg)
{
	struct sensor_info *info = to_state(sd);

	cfg->type = V4L2_MBUS_CSI2_DPHY;
	if (info->isp_wdr_mode == ISP_DOL_WDR_MODE)
		cfg->flags = 0 | V4L2_MBUS_CSI2_2_LANE | V4L2_MBUS_CSI2_CHANNEL_0 | V4L2_MBUS_CSI2_CHANNEL_1;
	else
		cfg->flags = 0 | V4L2_MBUS_CSI2_2_LANE | V4L2_MBUS_CSI2_CHANNEL_0;

	return 0;
}
#else
static int sensor_g_mbus_config(struct v4l2_subdev *sd,
				struct v4l2_mbus_config *cfg)
{
	struct sensor_info *info = to_state(sd);

	cfg->type = V4L2_MBUS_CSI2_DPHY;
	if (info->isp_wdr_mode == ISP_DOL_WDR_MODE)
		cfg->flags = 0 | V4L2_MBUS_CSI2_2_LANE | V4L2_MBUS_CSI2_CHANNEL_0 | V4L2_MBUS_CSI2_CHANNEL_1;
	else
		cfg->flags = 0 | V4L2_MBUS_CSI2_2_LANE | V4L2_MBUS_CSI2_CHANNEL_0;

	return 0;
}
#endif

static int sensor_g_ctrl(struct v4l2_ctrl *ctrl)
{
	struct sensor_info *info =
		container_of(ctrl->handler, struct sensor_info, handler);
	struct v4l2_subdev *sd = &info->sd;

	switch (ctrl->id) {
	case V4L2_CID_GAIN:
		return sensor_g_gain(sd, &ctrl->val);
	case V4L2_CID_EXPOSURE:
		return sensor_g_exp(sd, &ctrl->val);
	}
	return -EINVAL;
}

static int sensor_s_ctrl(struct v4l2_ctrl *ctrl)
{
	struct sensor_info *info =
		container_of(ctrl->handler, struct sensor_info, handler);
	struct v4l2_subdev *sd = &info->sd;

	switch (ctrl->id) {
	case V4L2_CID_GAIN:
		return sensor_s_gain(sd, ctrl->val);
	case V4L2_CID_EXPOSURE:
		return sensor_s_exp(sd, ctrl->val, ctrl->val / 16);
	case V4L2_CID_HFLIP:
		return sensor_s_hflip(sd, ctrl->val);
	case V4L2_CID_VFLIP:
		return sensor_s_vflip(sd, ctrl->val);
	}
	return -EINVAL;
}

static const struct v4l2_ctrl_ops sensor_ctrl_ops = {
	.g_volatile_ctrl = sensor_g_ctrl,
	.s_ctrl = sensor_s_ctrl,
	.try_ctrl = sensor_try_ctrl,
};

static int sensor_reg_init(struct sensor_info *info)
{
	int ret;
	struct v4l2_subdev *sd = &info->sd;
	struct sensor_format_struct *sensor_fmt = info->fmt;
	struct sensor_win_size *wsize = info->current_wins;

	ret = sensor_write_array(sd, sensor_default_regs,
			 ARRAY_SIZE(sensor_default_regs));
	if (ret < 0) {
		sensor_err("write sensor_default_regs error\n");
		return ret;
	}

	sensor_dbg("sensor_reg_init\n");

	sensor_write_array(sd, sensor_fmt->regs, sensor_fmt->regs_size);

	if (wsize->regs)
		sensor_write_array(sd, wsize->regs, wsize->regs_size);

	if (wsize->set_size)
		wsize->set_size(sd);

	info->width = wsize->width;
	info->height = wsize->height;
	gc4053_sensor_vts = wsize->vts;

	sensor_dbg("s_fmt set width = %d, height = %d\n", wsize->width,
		   wsize->height);

	return 0;
}

static int sensor_s_stream(struct v4l2_subdev *sd, int enable)
{
	struct sensor_info *info = to_state(sd);

	sensor_dbg("%s on = %d, %d*%d fps: %d code: %x\n", __func__, enable,
		   info->current_wins->width, info->current_wins->height,
		   info->current_wins->fps_fixed, info->fmt->mbus_code);

	if (!enable)
		return 0;

	return sensor_reg_init(info);
}

static const struct v4l2_subdev_core_ops sensor_core_ops = {
	.reset = sensor_reset,
	.init = sensor_init,
	.s_power = sensor_power,
	.ioctl = sensor_ioctl,
#if IS_ENABLED(CONFIG_COMPAT)
	.compat_ioctl32 = sensor_compat_ioctl32,
#endif
};

static const struct v4l2_subdev_video_ops sensor_video_ops = {
	.s_stream = sensor_s_stream,
#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 10, 0)
	.g_mbus_config = sensor_g_mbus_config,
#endif
};

static const struct v4l2_subdev_pad_ops sensor_pad_ops = {
	.enum_mbus_code = sensor_enum_mbus_code,
	.enum_frame_size = sensor_enum_frame_size,
	.enum_frame_interval = sensor_enum_frame_interval,
	.get_fmt = sensor_get_fmt,
	.set_fmt = sensor_set_fmt,
#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 10, 0)
	.get_mbus_config = sensor_g_mbus_config,
#endif
};

static const struct v4l2_subdev_ops sensor_ops = {
	.core = &sensor_core_ops,
	.video = &sensor_video_ops,
	.pad = &sensor_pad_ops,
};


static struct cci_driver cci_drv[] = {
	{
		.name = SENSOR_NAME,
		.addr_width = CCI_BITS_16,
		.data_width = CCI_BITS_8,
	}, {
		.name = SENSOR_NAME_2,
		.addr_width = CCI_BITS_16,
		.data_width = CCI_BITS_8,
	}
};

static int sensor_init_controls(struct v4l2_subdev *sd, const struct v4l2_ctrl_ops *ops)
{
	struct sensor_info *info = to_state(sd);
	struct v4l2_ctrl_handler *handler = &info->handler;
	struct v4l2_ctrl *ctrl;
	int ret = 0;

	v4l2_ctrl_handler_init(handler, 4);
	ctrl = v4l2_ctrl_new_std(handler, ops, V4L2_CID_GAIN,
			 16, 4080, 1, 16);
	if (ctrl != NULL)
		ctrl->flags |= V4L2_CTRL_FLAG_VOLATILE;

	ctrl = v4l2_ctrl_new_std(handler, ops, V4L2_CID_EXPOSURE,
			 16, (1562 - 8) << 4, 1, 1546 << 4);
	v4l2_ctrl_new_std(handler, ops, V4L2_CID_HFLIP, 0, 1, 1, 0);
	v4l2_ctrl_new_std(handler, ops, V4L2_CID_VFLIP, 0, 1, 1, 0);

	if (ctrl != NULL)
		ctrl->flags |= V4L2_CTRL_FLAG_VOLATILE;

	if (handler->error) {
		ret = handler->error;
		v4l2_ctrl_handler_free(handler);
	}

	sd->ctrl_handler = handler;

	return ret;
}

static int sensor_dev_id;

#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 6, 0)
static int sensor_probe(struct i2c_client *client)
#else
static int sensor_probe(struct i2c_client *client,
			const struct i2c_device_id *id)
#endif
{
	struct v4l2_subdev *sd;
	struct sensor_info *info;
	int i;

	info = kzalloc(sizeof(struct sensor_info), GFP_KERNEL);
	if (info == NULL)
		return -ENOMEM;

	sd = &info->sd;

	if (client) {
		for (i = 0; i < SENSOR_NUM; i++) {
			if (!strcmp(cci_drv[i].name, client->name))
				break;
		}
		cci_dev_probe_helper(sd, client, &sensor_ops, &cci_drv[i]);
	} else {
		cci_dev_probe_helper(sd, client, &sensor_ops, &cci_drv[sensor_dev_id++]);
	}

	sensor_init_controls(sd, &sensor_ctrl_ops);

	mutex_init(&info->lock);

	info->fmt = &sensor_formats[0];
	info->fmt_pt = &sensor_formats[0];
	info->win_pt = &sensor_win_sizes[0];
	info->fmt_num = N_FMTS;
	info->win_size_num = N_WIN_SIZES;
	info->sensor_field = V4L2_FIELD_NONE;
	info->combo_mode = CMB_TERMINAL_RES | CMB_PHYA_OFFSET2 | MIPI_NORMAL_MODE;
	info->stream_seq = MIPI_BEFORE_SENSOR;
	info->af_first_flag = 1;
	info->exp = 0;
	info->gain = 0;

	return 0;
}

#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 1, 0)
static int sensor_remove(struct i2c_client *client)
#else
static void sensor_remove(struct i2c_client *client)
#endif
{
	struct v4l2_subdev *sd;
	int i;

	if (client) {
		for (i = 0; i < SENSOR_NUM; i++) {
			if (!strcmp(cci_drv[i].name, client->name))
				break;
		}
		sd = cci_dev_remove_helper(client, &cci_drv[i]);
	} else {
		sd = cci_dev_remove_helper(client, &cci_drv[sensor_dev_id++]);
	}

	kfree(to_state(sd));

#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 1, 0)
	return 0;
#endif
}

static const struct i2c_device_id sensor_id[] = {
	{SENSOR_NAME, 0},
	{}
};

static const struct i2c_device_id sensor_id_2[] = {
	{SENSOR_NAME_2, 0},
	{}
};

MODULE_DEVICE_TABLE(i2c, sensor_id);
MODULE_DEVICE_TABLE(i2c, sensor_id_2);

static struct i2c_driver sensor_driver[] = {
	{
		.driver = {
			.owner = THIS_MODULE,
			.name = SENSOR_NAME,
		},
		.probe = sensor_probe,
		.remove = sensor_remove,
		.id_table = sensor_id,
	}, {
		.driver = {
			.owner = THIS_MODULE,
			.name = SENSOR_NAME_2,
		},
		.probe = sensor_probe,
		.remove = sensor_remove,
		.id_table = sensor_id_2,
	},
};

static __init int init_sensor(void)
{
	int i, ret = 0;

	sensor_dev_id = 0;

	for (i = 0; i < SENSOR_NUM; i++)
		ret = cci_dev_init_helper(&sensor_driver[i]);

	return ret;
}

static __exit void exit_sensor(void)
{
	int i;

	sensor_dev_id = 0;

	for (i = 0; i < SENSOR_NUM; i++)
		cci_dev_exit_helper(&sensor_driver[i]);
}

VIN_INIT_DRIVERS(init_sensor);
module_exit(exit_sensor);
