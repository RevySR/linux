/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2024 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * A V4L2 driver for gc6613 Raw cameras.
 *
 * Copyright (c) 2024 by Allwinnertech Co., Ltd.  http://www.allwinnertech.com
 *
 * Authors:  Your Name <your_email@allwinnertech.com>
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

MODULE_AUTHOR("your_name");
MODULE_DESCRIPTION("A low-level driver for gc6613 sensors");
MODULE_LICENSE("GPL");

#define MCLK              24000000

#define V4L2_IDENT_SENSOR 0x5623

#define SENSOR_FRAME_RATE 30

#define I2C_ADDR          0x62

#define SENSOR_NUM        2
#define SENSOR_NAME       "gc6613_mipi"
#define SENSOR_NAME_2     "gc6613_mipi_2"

static int gc6613_sensor_vts;

static int shutter_delay = 1;
static int shutter_delay_cnt;
static int fps_change_flag;


static struct regval_list sensor_default_regs[] = {
};

static struct regval_list sensor_fmt_raw[] = {
};

//2688x2048@30fps GC6613 MIPI 2 Lane 24MHz RAW10
static struct regval_list sensor_2688x2048p30_regs[] = {
	{0x03fe, 0xf0},
	{0x03fe, 0x00},
	{0x03fe, 0x10},
	{0x0938, 0x01},
	{0x0360, 0xfd},
	{0x091b, 0x1a},
	{0x091c, 0x28},
	{0x091e, 0x00},
	{0x091d, 0x06},
	{0x091f, 0x81},
	{0x0920, 0xa1},
	{0x0922, 0x3a},
	{0x0923, 0x10},
	{0x0928, 0x00},
	{0x0934, 0xb7},
	{0x0935, 0x06},
	{0x0936, 0x00},
	{0x0937, 0x81},
	{0x031b, 0x00},
	{0x031c, 0x4f},
	{0x031e, 0x00},
	{0x03e0, 0x00},
	{0x0314, 0x10},
	{0x0219, 0x47},
	{0x022b, 0x10},
	{0x0259, 0x08},
	{0x025a, 0x44},
	{0x025b, 0x10},
	{0x0340, 0x08},
	{0x0341, 0x66},
	{0x0342, 0x02},
	{0x0343, 0x58},
	{0x0346, 0x00},
	{0x0347, 0x40},
	{0x0348, 0x0a},
	{0x0349, 0x90},
	{0x034a, 0x08},
	{0x034b, 0x20},
	{0x034e, 0x0a},
	{0x034f, 0xc0},
	{0x070c, 0x03},
	{0x070d, 0x00},
	{0x070e, 0x94},
	{0x070f, 0x0a},
	{0x0053, 0x05},
	{0x0099, 0x10},
	{0x009b, 0x08},
	{0x0094, 0x0a},
	{0x0095, 0x80},
	{0x0096, 0x08},
	{0x0097, 0x00},
	{0x0e4c, 0x3e},
	{0x0902, 0x0b},
	{0x0903, 0x15},
	{0x0904, 0x14},
	{0x0907, 0x14},
	{0x0908, 0x15},
	{0x090e, 0x26},
	{0x090f, 0x15},
	{0x0244, 0x75},
	{0x0724, 0x0c},
	{0x0727, 0x0c},
	{0x072a, 0x18},
	{0x072b, 0x19},
	{0x0709, 0x40},
	{0x0719, 0x40},
	{0x0912, 0x03},
	{0x0913, 0x00},
	{0x0e66, 0x10},
	{0x0e69, 0x80},
	{0x0e6a, 0xc0},
	{0x0e6b, 0x02},
	{0x0223, 0x00},
	{0x0e81, 0x02},
	{0x0e30, 0x00},
	{0x0e33, 0x80},
	{0x0242, 0x35},
	{0x0243, 0x08},
	{0x0361, 0xbc},
	{0x0362, 0x0f},
	{0x0e34, 0x04},
	{0x0e47, 0x55},
	{0x0e61, 0x0d},
	{0x0e62, 0x0d},
	{0x023a, 0xc0},
	{0x0e64, 0x0c},
	{0x0e20, 0x0c},
	{0x0e6e, 0x20},
	{0x0e6f, 0x22},
	{0x0e70, 0x14},
	{0x0e71, 0x28},
	{0x0e28, 0x78},
	{0x0e4d, 0x80},
	{0x0245, 0x08},
	{0x0240, 0x06},
	{0x0e63, 0x06},
	{0x0236, 0x02},
	{0x0261, 0x60},
	{0x0262, 0x28},
	{0x0072, 0x00},
	{0x0074, 0x01},
	{0x0087, 0x53},
	{0x0704, 0x07},
	{0x0705, 0x28},
	{0x0706, 0x02},
	{0x0715, 0x28},
	{0x0716, 0x02},
	{0x0708, 0xc0},
	{0x0718, 0xc0},
	{0x0076, 0x01},
	{0x021a, 0x10},
	{0x0052, 0x02},
	{0x0448, 0x06},
	{0x0449, 0x04},
	{0x044a, 0x04},
	{0x044b, 0x06},
	{0x044c, 0x78},
	{0x044d, 0x7a},
	{0x044e, 0x7a},
	{0x044f, 0x78},
	{0x0046, 0x30},
	{0x0002, 0xa9},
	{0x0005, 0x83},
	{0x0006, 0x83},
	{0x001a, 0x83},
	{0x0075, 0x65},
	{0x0202, 0x08},
	{0x0203, 0x46},
	{0x0914, 0x03},
	{0x0915, 0x00},
	{0x0225, 0x00},
	{0x0e67, 0x0d},
	{0x0e68, 0x0d},
	{0x0089, 0x03},
	{0x0144, 0x00},
	{0x0122, 0x08},
	{0x0123, 0x27},
	{0x0126, 0x0a},
	{0x0129, 0x08},
	{0x012a, 0x0d},
	{0x012b, 0x0a},
	{0x0180, 0x46},
	{0x0181, 0x30},
	{0x0185, 0x01},
	{0x0106, 0x38},
	{0x010d, 0x0d},
	{0x010e, 0x20},
	{0x0111, 0x2b},
	{0x0112, 0x0a},
	{0x0113, 0x0a},
	{0x0114, 0x01},
	{0x0100, 0x09},
	{0x0221, 0x05},
	{0x023b, 0x13},
	{0x0352, 0x70},
	{0x0357, 0x00},
	{0x0b00, 0x40},
	{0x08ef, 0x01},
	{0x03fe, 0x00},
	{0x031f, 0x01},
	{0x031f, 0x00},
	{0x0318, 0x0e},
	{0x0a67, 0x80},
	{0x0a50, 0x41},
	{0x0a51, 0x41},
	{0x0a52, 0x41},
	{0x0a54, 0x26},
	{0x0a55, 0x26},
	{0x0a4e, 0x0c},
	{0x0a4f, 0x0c},
	{0x0a65, 0x17},
	{0x0a53, 0x00},
	{0x0a98, 0x04},
	{0x05be, 0x00},
	{0x05a9, 0x01},
	{0x0a67, 0x80},
	{0x0023, 0x00},
	{0x0025, 0x00},
	{0x0028, 0x0a},
	{0x0029, 0x90},
	{0x002a, 0x08},
	{0x002b, 0x20},
	{0x0a8b, 0x0a},
	{0x0a8a, 0x90},
	{0x0a89, 0x08},
	{0x0a88, 0x20},
	{0x0a70, 0x07},
	{0x0a73, 0xe0},
	{0x0a80, 0x7b},
	{0x0a82, 0x00},
	{0x0a83, 0x80},
	{0x0a5a, 0x80},
	{REG_DLY, 0x14},          /* sleep 20ms */
	{0x05be, 0x01},
	{0x0a70, 0x00},
	{0x0080, 0x02},
	{0x0021, 0x40},
	{0x0a67, 0x00},
};

static const unsigned char gc6613_gain_reg_table[29][9] = {
	/* 0914, 0915, 0225, 0e67, 0e68, 0242, 031d, 0e28, 031d | CG | gain */
	{0x03, 0x00, 0x04, 0x0d, 0x0d, 0x35, 0x3e, 0x78, 0x38}, /* LCG | 1.000x */
	{0x03, 0x05, 0x04, 0x0d, 0x0d, 0x35, 0x3e, 0x78, 0x38}, /* LCG | 1.189x */
	{0x23, 0x09, 0x04, 0x0e, 0x0e, 0x35, 0x3e, 0x78, 0x38}, /* LCG | 1.393x */
	{0xb3, 0x0c, 0x04, 0x0f, 0x0f, 0x35, 0x3e, 0x78, 0x38}, /* LCG | 1.641x */
	{0x03, 0x00, 0x00, 0x0d, 0x0d, 0x35, 0x3e, 0x78, 0x38}, /* HCG | 2.013x */
	{0x03, 0x05, 0x00, 0x0d, 0x0d, 0x35, 0x3e, 0x78, 0x38}, /* HCG | 2.374x */
	{0x23, 0x09, 0x00, 0x0e, 0x0e, 0x35, 0x3e, 0x78, 0x38}, /* HCG | 2.814x */
	{0xb3, 0x0c, 0x00, 0x0f, 0x0f, 0x35, 0x3e, 0x78, 0x38}, /* HCG | 3.337x */
	{0x05, 0x00, 0x00, 0x0f, 0x0f, 0x35, 0x3e, 0x78, 0x38}, /* HCG | 4.049x */
	{0x05, 0x05, 0x00, 0x10, 0x10, 0x35, 0x3e, 0x78, 0x38}, /* HCG | 4.791x */
	{0x25, 0x09, 0x00, 0x11, 0x11, 0x35, 0x3e, 0x78, 0x38}, /* HCG | 5.624x */
	{0xb5, 0x0c, 0x00, 0x12, 0x12, 0x35, 0x3e, 0x78, 0x38}, /* HCG | 6.667x */
	{0x05, 0x10, 0x00, 0x13, 0x13, 0x35, 0x3e, 0x1e, 0x38}, /* HCG | 8.066x */
	{0x07, 0x05, 0x00, 0x14, 0x14, 0x35, 0x3e, 0x1e, 0x38}, /* HCG | 9.067x */
	{0x27, 0x09, 0x00, 0x12, 0x12, 0x45, 0x3e, 0x1e, 0x38}, /* HCG | 11.294x */
	{0xb7, 0x0c, 0x00, 0x13, 0x13, 0x45, 0x3e, 0x1e, 0x38}, /* HCG | 13.384x */
	{0x07, 0x10, 0x00, 0x14, 0x14, 0x45, 0x3e, 0x1e, 0x38}, /* HCG | 16.113x */
	{0x87, 0x12, 0x00, 0x13, 0x13, 0x55, 0x3e, 0x1e, 0x38}, /* HCG | 19.137x */
	{0x97, 0x14, 0x00, 0x14, 0x14, 0x55, 0x3e, 0x1e, 0x38}, /* HCG | 22.597x */
	{0x67, 0x16, 0x00, 0x14, 0x14, 0x65, 0x3e, 0x1e, 0x38}, /* HCG | 26.755x */
	{0x07, 0x18, 0x00, 0x15, 0x15, 0x65, 0x3e, 0x1e, 0x38}, /* HCG | 32.002x */
	{0x07, 0x05, 0x01, 0x15, 0x15, 0x65, 0x3e, 0x1e, 0x38}, /* HCG | 37.647x */
	{0x27, 0x09, 0x01, 0x16, 0x16, 0x65, 0x3e, 0x1e, 0x38}, /* HCG | 44.309x */
	{0xb7, 0x0c, 0x01, 0x15, 0x15, 0x75, 0x3e, 0x1e, 0x38}, /* HCG | 52.606x */
	{0x07, 0x10, 0x01, 0x17, 0x17, 0x75, 0x3e, 0x1e, 0x38}, /* HCG | 63.368x */
	{0x87, 0x12, 0x01, 0x16, 0x16, 0x85, 0x3e, 0x1e, 0x38}, /* HCG | 75.237x */
	{0x97, 0x14, 0x01, 0x18, 0x18, 0x85, 0x3e, 0x1e, 0x38}, /* HCG | 88.515x */
	{0x67, 0x16, 0x01, 0x19, 0x19, 0x85, 0x3e, 0x1e, 0x38}, /* HCG | 105.122x */
	{0x07, 0x18, 0x01, 0x1a, 0x1a, 0x85, 0x3e, 0x1e, 0x38}, /* HCG | 130.760x */
};

static const unsigned int gc6613_gain_level_table[30] = {
	16, 19, 22, 26, 32, 37, 45, 53, 64, 76,
	89, 106, 129, 145, 180, 214, 257, 306, 361, 428,
	512, 602, 708, 841, 1013, 1203, 1416, 1681, 2092,
	0xffffffff
};

#define GAIN_TABLE_SIZE 29

static int sensor_g_exp(struct v4l2_subdev *sd, __s32 *value)
{
	struct sensor_info *info = to_state(sd);
	*value = info->exp;
	sensor_dbg("sensor_get_exposure = %d\n", info->exp);
	return 0;
}


static int sensor_s_exp(struct v4l2_subdev *sd, unsigned int exp_val,
				unsigned int exp_short)
{
	struct sensor_info *info = to_state(sd);
	unsigned char exp_high, exp_low;
	unsigned int sensor_exp;

	sensor_exp = exp_val >> 4;

	if (sensor_exp < 1)
		sensor_exp = 1;
	if (sensor_exp > (gc6613_sensor_vts - 8))
		sensor_exp = gc6613_sensor_vts - 8;

	exp_high = (unsigned char)((sensor_exp >> 8) & 0x3F);
	exp_low = (unsigned char)(sensor_exp & 0xff);

	sensor_write(sd, 0x0202, exp_high);
	sensor_write(sd, 0x0203, exp_low);

	sensor_dbg("sensor_set_exp = %d (Q4) -> %d (lines)",
       exp_val, sensor_exp);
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
	int i;
	unsigned int tol_dig_gain;

	if (gain_val < 16)
		gain_val = 16;
	if (gain_val > 2092)
		gain_val = 2092;

	for (i = 0; i < GAIN_TABLE_SIZE; i++) {
		if ((gc6613_gain_level_table[i] <= gain_val) &&
		    (gain_val < gc6613_gain_level_table[i + 1]))
			break;
	}

	if (i >= GAIN_TABLE_SIZE)
		i = GAIN_TABLE_SIZE - 1;

	/* tol_dig_gain = (gain_val * 1024) / gainLevelTable[i] */
	tol_dig_gain = (gain_val * 1024) / gc6613_gain_level_table[i];


	sensor_write(sd, 0x0914, gc6613_gain_reg_table[i][0]);
	sensor_write(sd, 0x0915, gc6613_gain_reg_table[i][1]);
	sensor_write(sd, 0x0225, gc6613_gain_reg_table[i][2]);
	sensor_write(sd, 0x0e67, gc6613_gain_reg_table[i][3]);
	sensor_write(sd, 0x0e68, gc6613_gain_reg_table[i][4]);
	sensor_write(sd, 0x0242, gc6613_gain_reg_table[i][5]);
	sensor_write(sd, 0x031d, gc6613_gain_reg_table[i][6]);
	sensor_write(sd, 0x0e28, gc6613_gain_reg_table[i][7]);
	sensor_write(sd, 0x031d, gc6613_gain_reg_table[i][8]);

	sensor_write(sd, 0x0064, (tol_dig_gain >> 8) & 0xff);
	sensor_write(sd, 0x0065, tol_dig_gain & 0xff);

	sensor_dbg("sensor_set_gain = %d (Q4), table_idx = %d, dig_gain = %d\n",
			   gain_val, i, tol_dig_gain);

	info->gain = gain_val;
	return 0;
}

static int sensor_s_exp_gain(struct v4l2_subdev *sd,
				     struct sensor_exp_gain *exp_gain)
{
	struct sensor_info *info = to_state(sd);
	int exp_val, exp_mid_val, gain_val;
	int shutter, frame_length;
	exp_val = exp_gain->exp_val;
	exp_mid_val = exp_gain->exp_mid_val;
	gain_val = exp_gain->gain_val;

	if (gain_val < 16)
		gain_val = 16;

	if (!fps_change_flag) {
		shutter = exp_val >> 4;

		if (shutter > (gc6613_sensor_vts - 8)) {
			frame_length = shutter + 8;
		} else {
			frame_length = gc6613_sensor_vts;
		}
	sensor_write(sd, 0x0340, (frame_length >> 8) & 0x3F);  // [13:8]
	sensor_write(sd, 0x0341, frame_length & 0xFF);  //[7:0]

	}
	sensor_s_exp(sd, exp_val, exp_mid_val);
	sensor_s_gain(sd, gain_val);

	sensor_dbg("sensor_set_exp_gain exp = %d, gain = %d\n", exp_val, gain_val);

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

	/* fps = pclk / (hts * vts) */
	fps->fps = wsize->pclk / (wsize->hts * act_vts);
	sensor_dbg("fps = %d\n", fps->fps);

	return 0;
}

static int sensor_s_fps(struct v4l2_subdev *sd, struct sensor_fps *fps)
{
	struct sensor_info *info = to_state(sd);
	struct sensor_win_size *wsize = info->current_wins;

	gc6613_sensor_vts = wsize->pclk / fps->fps / wsize->hts;
	fps_change_flag = 1;

	sensor_dbg("gc6613_sensor_vts: %d.\n", gc6613_sensor_vts);
	return 0;
}

static int sensor_get_fmt_mbus_core(struct v4l2_subdev *sd, int *code)
{
	struct sensor_info *info = to_state(sd);
	*code = info->fmt->mbus_code;
	return 0;
}


static void gc6613_set_flip(struct v4l2_subdev *sd, int hflip, int vflip)
{
	unsigned char reg_0063, reg_022c, reg_0722;

	if (hflip && vflip) {
		reg_0063 = 0x03;
		reg_022c = 0x03;
		reg_0722 = 0x02;
	} else if (hflip) {
		reg_0063 = 0x01;
		reg_022c = 0x01;
		reg_0722 = 0x02;
	} else if (vflip) {
		reg_0063 = 0x02;
		reg_022c = 0x02;
		reg_0722 = 0x00;
	} else {
		reg_0063 = 0x00;
		reg_022c = 0x00;
		reg_0722 = 0x00;
	}

	sensor_write(sd, 0x0063, reg_0063);
	sensor_write(sd, 0x022c, reg_022c);
	sensor_write(sd, 0x0722, reg_0722);
}

static int sensor_s_vflip(struct v4l2_subdev *sd, int enable)
{
	struct sensor_info *info = to_state(sd);

	if (!(enable == 0 || enable == 1)) {
		sensor_err("Invalid parameter!!!\n");
		return -EINVAL;
	}

	info->vflip = enable;
	gc6613_set_flip(sd, info->hflip, info->vflip);

	sensor_dbg("set vflip = %d, hflip=%d\n", enable, info->hflip);
	return 0;
}

static int sensor_s_hflip(struct v4l2_subdev *sd, int enable)
{
	struct sensor_info *info = to_state(sd);

	if (!(enable == 0 || enable == 1)) {
		sensor_err("Invalid parameter!!!\n");
		return -EINVAL;
	}

	info->hflip = enable;
	gc6613_set_flip(sd, info->hflip, info->vflip);

	sensor_dbg("set hflip = %d, vflip=%d\n", enable, info->vflip);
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
		ret = sensor_write(sd, 0x0100, rdval & 0xfe);
	else
		ret = sensor_write(sd, 0x0100, rdval | 0x01);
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

		vin_set_pmu_channel(sd, IOVDD, ON);
		usleep_range(1000, 2000);
		vin_set_pmu_channel(sd, DVDD, ON);
		usleep_range(1000, 2000);
		vin_set_pmu_channel(sd, AVDD, ON);
		usleep_range(5000, 10000);

		vin_gpio_write(sd, RESET, CSI_GPIO_HIGH);
		usleep_range(5000, 10000);

		vin_gpio_write(sd, PWDN, CSI_GPIO_HIGH);
		usleep_range(5000, 10000);

		vin_set_mclk(sd, ON);
		vin_set_mclk_freq(sd, MCLK);
		usleep_range(10000, 20000);

		cci_unlock(sd);
		break;

	case PWR_OFF:
		sensor_dbg("PWR_OFF!\n");
		cci_lock(sd);

		vin_gpio_write(sd, RESET, CSI_GPIO_LOW);
		vin_gpio_write(sd, PWDN, CSI_GPIO_LOW);

		vin_set_mclk(sd, OFF);

		vin_set_pmu_channel(sd, DVDD, OFF);
		vin_set_pmu_channel(sd, AVDD, OFF);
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

	sensor_read(sd, 0x03f2, &rdval);
	SENSOR_ID |= (rdval << 8);
	sensor_read(sd, 0x03f3, &rdval);
	SENSOR_ID |= (rdval);
	sensor_print("V4L2_IDENT_SENSOR = 0x%x\n", SENSOR_ID);

	while ((SENSOR_ID != V4L2_IDENT_SENSOR) && (cnt < 5)) {
		SENSOR_ID = 0;
		sensor_read(sd, 0x03f2, &rdval);
		SENSOR_ID |= (rdval << 8);
		sensor_read(sd, 0x03f3, &rdval);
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
	info->width = 2688;
	info->height = 2048;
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



/* GC6613: RAW10, Bayer RGGB */
static struct sensor_format_struct sensor_formats[] = {
	{
		.desc = "Raw RGB Bayer 10bit",
		.mbus_code = MEDIA_BUS_FMT_SRGGB10_1X10,
		.regs = sensor_fmt_raw,
		.regs_size = ARRAY_SIZE(sensor_fmt_raw),
		.bpp = 1
	},
};

static struct sensor_win_size sensor_win_sizes[] = {
	{
		.width = 2688,
		.height = 2048,
		.hoffset = 0,
		.voffset = 0,
		.hts = 3288,  //hb=600 hts=w+hb
		.vts = 2150,
		.pclk = 212076000,
		.mipi_bps = 1032000000,
		.fps_fixed = 30,
		.bin_factor = 1,
		.intg_min = 1 << 4,
		.intg_max = (2150 - 8) << 4,
		.gain_min = 16,
		.gain_max = 2092,
		.regs = sensor_2688x2048p30_regs,
		.regs_size = ARRAY_SIZE(sensor_2688x2048p30_regs),
		.set_size = NULL,
	},
};

#define N_FMTS ARRAY_SIZE(sensor_formats)
#define N_WIN_SIZES (ARRAY_SIZE(sensor_win_sizes))



/* GC6613: 2 Lane MIPI */
#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 0)
static int sensor_g_mbus_config(struct v4l2_subdev *sd, unsigned int pad,
					struct v4l2_mbus_config *cfg)
{
	cfg->type = V4L2_MBUS_CSI2_DPHY;
	cfg->bus.mipi_csi2.num_data_lanes = 0 | V4L2_MBUS_CSI2_2_LANE | V4L2_MBUS_CSI2_CHANNEL_0;

	return 0;
}
#elif LINUX_VERSION_CODE >= KERNEL_VERSION(5, 10, 0)
static int sensor_g_mbus_config(struct v4l2_subdev *sd, unsigned int pad,
					struct v4l2_mbus_config *cfg)
{
	cfg->type = V4L2_MBUS_CSI2_DPHY;
	cfg->flags = 0 | V4L2_MBUS_CSI2_2_LANE | V4L2_MBUS_CSI2_CHANNEL_0;

	return 0;
}
#else
static int sensor_g_mbus_config(struct v4l2_subdev *sd,
					struct v4l2_mbus_config *cfg)
{
	cfg->type = V4L2_MBUS_CSI2_DPHY;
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
	gc6613_sensor_vts = wsize->vts;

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
				 16, 2092, 1, 16);
	if (ctrl != NULL)
		ctrl->flags |= V4L2_CTRL_FLAG_VOLATILE;

	ctrl = v4l2_ctrl_new_std(handler, ops, V4L2_CID_EXPOSURE,
				 16, 34272, 1, 512);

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