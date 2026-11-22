/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * A V4L2 driver for imx351 Raw cameras.
 *
 * Copyright (c) 2017 by Allwinnertech Co., Ltd.  http://www.allwinnertech.com
 *
 * Authors:  Zhao Wei <zhaowei@allwinnertech.com>
 *    Liang WeiJie <liangweijie@allwinnertech.com>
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

MODULE_AUTHOR("lwj");
MODULE_DESCRIPTION("A low-level driver for IMX351 sensors");
MODULE_LICENSE("GPL");
MODULE_VERSION("1.0.0");

#define MCLK              (24*1000*1000)
#define V4L2_IDENT_SENSOR 0x0351

/*
 * Our nominal (default) frame rate.
 */

#define SENSOR_FRAME_RATE 30

/*
 * The imx351 i2c address
 */
#define I2C_ADDR 0x34

#define SENSOR_NUM 0x2
#define SENSOR_NAME "imx351_mipi"
#define SENSOR_NAME_2 "imx351_mipi_2"

/*
 * The default register settings
 */

static struct regval_list sensor_default_regs[] = {
/*	Stand-by OFF Sequence
	Power ON
	Input EXTCLK
	XCLR OFF
	External Clock Setting
	Address value*/
	{0x0136, 0x18},
	{0x0137, 0x00},
	{0x3C7D, 0x28},
	{0x3C7E, 0x03},
	{0x3C7F, 0x10}, //Global Setting
	{0x3140, 0x02},
	{0x3F7F, 0x01},
	{0x4430, 0x05},
	{0x4431, 0xDC},
	{0x4ED0, 0x01},
	{0x4ED1, 0x3E},
	{0x4EDE, 0x01},
	{0x4EDF, 0x45},
	{0x5222, 0x02},
	{0x5617, 0x0A},
	{0x562B, 0x0A},
	{0x562D, 0x0C},
	{0x56B7, 0x74},
	{0x6200, 0x95},
	{0x6201, 0xB9},
	{0x6202, 0x58},
	{0x6220, 0x05},
	{0x6222, 0x0C},
	{0x6225, 0x19},
	{0x6228, 0x32},
	{0x6229, 0x70},
	{0x622A, 0xC3},
	{0x622B, 0x64},
	{0x622C, 0x54},
	{0x622E, 0xB8},
	{0x622F, 0xA8},
	{0x6231, 0x73},
	{0x6233, 0x42},
	{0x6234, 0xEA},
	{0x6235, 0x8C},
	{0x6236, 0x35},
	{0x6237, 0xC5},
	{0x6239, 0x0C},
	{0x623A, 0x96},
	{0x623C, 0x19},
	{0x623F, 0x32},
	{0x6240, 0x59},
	{0x6241, 0x83},
	{0x6242, 0x64},
	{0x6243, 0x54},
	{0x6245, 0xA8},
	{0x6246, 0xA8},
	{0x6248, 0x53},
	{0x624A, 0x42},
	{0x624B, 0xA5},
	{0x624C, 0x98},
	{0x624D, 0x35},
	{0x6265, 0x45},
	{0x6267, 0x0C},
	{0x626A, 0x19},
	{0x626D, 0x32},
	{0x626E, 0x72},
	{0x626F, 0xC3},
	{0x6270, 0x64},
	{0x6271, 0x58},
	{0x6273, 0xC8},
	{0x6276, 0x91},
	{0x6279, 0x27},
	{0x627B, 0x36},
	{0x6282, 0x82},
	{0x6283, 0x80},
	{0x6286, 0x07},
	{0x6287, 0xC0},
	{0x6288, 0x08},
	{0x628A, 0x18},
	{0x628B, 0x80},
	{0x628C, 0x20},
	{0x628E, 0x32},
	{0x6290, 0x40},
	{0x6292, 0x0A},
	{0x6296, 0x50},
	{0x629A, 0xF8},
	{0x629B, 0x01},
	{0x629D, 0x03},
	{0x629F, 0x04},
	{0x62B1, 0x06},
	{0x62B5, 0x3C},
	{0x62B9, 0xC8},
	{0x62BC, 0x02},
	{0x62BD, 0x70},
	{0x62D0, 0x06},
	{0x62D4, 0x38},
	{0x62D8, 0xB8},
	{0x62DB, 0x02},
	{0x62DC, 0x40},
	{0x62DD, 0x03},
	{0x637A, 0x11},
	{0x637B, 0xD4},
	{0x6388, 0x22},
	{0x6389, 0x82},
	{0x638A, 0xC8},
	{0x7BA0, 0x01},
	{0x7BA9, 0x00},
	{0x7BAA, 0x01},
	{0x7BAD, 0x00},
	{0x886B, 0x00},
	{0x9002, 0x00},
	{0x9003, 0x00},
	{0x9004, 0x09},
	{0x9006, 0x01},
	{0x9200, 0x93},
	{0x9201, 0x85},
	{0x9202, 0x93},
	{0x9203, 0x87},
	{0x9204, 0x93},
	{0x9205, 0x8D},
	{0x9206, 0x93},
	{0x9207, 0x8F},
	{0x9208, 0x6A},
	{0x9209, 0x22},
	{0x920A, 0x6A},
	{0x920B, 0x23},
	{0x920C, 0x6A},
	{0x920D, 0x0F},
	{0x920E, 0x71},
	{0x920F, 0x03},
	{0x9210, 0x71},
	{0x9211, 0x0B},
	{0x935D, 0x01},
	{0x9389, 0x05},
	{0x938B, 0x05},
	{0x9391, 0x05},
	{0x9393, 0x05},
	{0x9395, 0x82},
	{0x9397, 0x78},
	{0x9399, 0x05},
	{0x939B, 0x05},
	{0xA91F, 0x04},
	{0xA921, 0x03},
	{0xA923, 0x02},
	{0xA93D, 0x05},
	{0xA93F, 0x03},
	{0xA941, 0x02},
	{0xA9AF, 0x04},
	{0xA9B1, 0x03},
	{0xA9B3, 0x02},
	{0xA9CD, 0x05},
	{0xA9CF, 0x03},
	{0xA9D1, 0x02},
	{0xAA3F, 0x04},
	{0xAA41, 0x03},
	{0xAA43, 0x02},
	{0xAA5D, 0x05},
	{0xAA5F, 0x03},
	{0xAA61, 0x02},
	{0xAACF, 0x04},
	{0xAAD1, 0x03},
	{0xAAD3, 0x02},
	{0xAAED, 0x05},
	{0xAAEF, 0x03},
	{0xAAF1, 0x02},
	{0xAB87, 0x04},
	{0xAB89, 0x03},
	{0xAB8B, 0x02},
	{0xABA5, 0x05},
	{0xABA7, 0x03},
	{0xABA9, 0x02},
	{0xABB7, 0x04},
	{0xABB9, 0x03},
	{0xABBB, 0x02},
	{0xABD5, 0x05},
	{0xABD7, 0x03},
	{0xABD9, 0x02},
	{0xB388, 0x28},
	{0xBC40, 0x03},
	{0xE0A5, 0x0B},
	{0xE0A6, 0x0B},
	{0x0350, 0x01},
	{0x0101, 0x00}, //mirror
};

static struct regval_list sensor_4656x3496p15_regs[] = {
/*	4Lane
	reg_1
	Full size
	H: 4656
	V: 3496
	MIPI output setting
	Address value*/
	{0x0112, 0x0A},
	{0x0113, 0x0A},
	{0x0114, 0x03}, //Line Length PCK Setting
	{0x0342, 0x17},
	{0x0343, 0x90}, //Frame Length Lines Setting
	{0x0340, 0x0D},
	{0x0341, 0xEC}, //ROI Setting
	{0x0344, 0x00},
	{0x0345, 0x00},
	{0x0346, 0x00},
	{0x0347, 0x00},
	{0x0348, 0x12},
	{0x0349, 0x2F},
	{0x034A, 0x0D},
	{0x034B, 0xA7}, //Mode Setting
	{0x0220, 0x00},
	{0x0221, 0x11},
	{0x0222, 0x01},
	{0x0381, 0x01},
	{0x0383, 0x01},
	{0x0385, 0x01},
	{0x0387, 0x01},
	{0x0900, 0x00},
	{0x0901, 0x11},
	{0x0902, 0x08},
	{0x3243, 0x00},
	{0x3F4C, 0x01},
	{0x3F4D, 0x01},
	{0x4254, 0x7F}, //Digital Crop & Scaling
	{0x0401, 0x00},
	{0x0404, 0x00},
	{0x0405, 0x10},
	{0x0408, 0x00},
	{0x0409, 0x00},
	{0x040A, 0x00},
	{0x040B, 0x00},
	{0x040C, 0x12},
	{0x040D, 0x30},
	{0x040E, 0x0D},
	{0x040F, 0xA8}, //Output Size Setting
	{0x034C, 0x12},
	{0x034D, 0x30},
	{0x034E, 0x0D},
	{0x034F, 0xA8}, //Clock Setting
	{0x0301, 0x05},
	{0x0303, 0x02},
	{0x0305, 0x04},
	{0x0306, 0x00},
	{0x0307, 0x86},
	{0x030B, 0x01},
	{0x030D, 0x06},
	{0x030E, 0x01},
	{0x030F, 0x49},
	{0x0310, 0x01},
	{0x0820, 0x14},
	{0x0821, 0x90},
	{0x0822, 0x00},
	{0x0823, 0x00},
	{0xBC41, 0x01}, //PDAF Setting
	{0x3E20, 0x01}, //enable
	{0x3E37, 0x01},
	{0x3E3B, 0x00},
	{0x0106, 0x00},
	{0x0B00, 0x00},
	{0x3230, 0x00},
	{0x3C00, 0x5B},
	{0x3C01, 0x54},
	{0x3C02, 0x77},
	{0x3C03, 0x66},
	{0x3C04, 0x00},
	{0x3C05, 0xC8},
	{0x3C06, 0x14},
	{0x3C07, 0x00},
	{0x3C08, 0x01},
	{0x3F14, 0x01},
	{0x3F17, 0x00},
	{0x3F3C, 0x01},
	{0x3F78, 0x00},
	{0x3F79, 0xB4},
	{0x3F7C, 0x00},
	{0x3F7D, 0x00},
	{0x97C1, 0x00},
	{0x97C5, 0x14}, //Integration Setting
	{0x0202, 0x0D},
	{0x0203, 0xD8},
	{0x0224, 0x01},
	{0x0225, 0xF4}, //Gain Setting
	{0x0204, 0x00},
	{0x0205, 0x00},
	{0x0216, 0x00},
	{0x0217, 0x00},
	{0x020E, 0x01},
	{0x020F, 0x00},
	{0x0218, 0x01},
	{0x0219, 0x00},
};

static struct regval_list sensor_2328x1744p30_regs[] = {
	//PLL setting
	{0x0112, 0x0A},
	{0x0113, 0x0A},
	{0x0114, 0x03},
	{0x0342, 0x0C},
	{0x0343, 0x94},
	{0x0340, 0x0C},
	{0x0341, 0xE4},
	{0x0344, 0x00},
	{0x0345, 0x00},
	{0x0346, 0x00},
	{0x0347, 0x00},
	{0x0348, 0x12},
	{0x0349, 0x2F},
	{0x034A, 0x0D},
	{0x034B, 0x9F},
	{0x0220, 0x00},
	{0x0221, 0x11},
	{0x0222, 0x01},
	{0x0381, 0x01},
	{0x0383, 0x01},
	{0x0385, 0x01},
	{0x0387, 0x01},
	{0x0900, 0x01},
	{0x0901, 0x22},
	{0x0902, 0x0A},
	{0x3243, 0x00},
	{0x3F4C, 0x01},
	{0x3F4D, 0x01},
	{0x4254, 0x7F},
	{0x0401, 0x00},
	{0x0404, 0x00},
	{0x0405, 0x10},
	//Optionnal function setting
	{0x0408, 0x00},
	{0x0409, 0x00},
	{0x040A, 0x00},
	{0x040B, 0x00},
	{0x040C, 0x09},
	{0x040D, 0x18},

	//Size setting
	{0x040E, 0x06},
	{0x040F, 0xD0},
	{0x034C, 0x09},
	{0x034D, 0x18},
	{0x034E, 0x06},
	{0x034F, 0xD0},
	{0x0301, 0x05},
	{0x0303, 0x04},
	{0x0305, 0x02},
	{0x0306, 0x00},
	{0x0307, 0x85},
	{0x030B, 0x02},
	{0x030D, 0x02},
	{0x030E, 0x01},
	{0x030F, 0x5E},
	{0x0310, 0x00},
	{0x0820, 0x0C},
	{0x0821, 0x78},
	{0x0822, 0x00},
	{0x0823, 0x00},
	{0xBC41, 0x03},
	{0x3E20, 0x01},
	{0x3E37, 0x00},
	{0x3E3B, 0x00},
	{0x0106, 0x00},
	{0x0B00, 0x00},
	{0x3230, 0x00},
	{0x3C00, 0x5B},
	{0x3C01, 0x54},
	{0x3C02, 0x77},
	{0x3C03, 0x66},
	{0x3C04, 0x00},
	{0x3C05, 0x00},
	{0x3C06, 0x14},
	{0x3C07, 0x00},
	{0x3C08, 0x01},

	//global timing setting
	{0x3F14, 0x01},
	{0x3F17, 0x00},
	{0x3F3C, 0x01},
	{0x3F78, 0x03},
	{0x3F79, 0xBC},
	{0x3F7C, 0x00},
	{0x3F7D, 0x00},
	{0x97C1, 0x04},
	{0x97C5, 0x0C},
	{0x0202, 0x0C},
	{0x0203, 0xD0},
	{0x0224, 0x01},

	// integration time setting
	{0x0225, 0xF4},
	{0x0204, 0x00},
	//gain setting
	{0x0205, 0x00},
	{0x0216, 0x00},
	{0x0217, 0x00},
	{0x020E, 0x01},
	{0x020F, 0x00},
	{0x0218, 0x01},
	{0x0219, 0x00},
	{0x3614, 0x00},
	{0x3616, 0x0E},
	//HDRSetting
	//hdr setting
	{0x3617, 0x66},
	{0xB612, 0x2C},
	{0xB613, 0x2C},
	{0xB614, 0x1C},
	{0xB615, 0x1C},
	{0xB616, 0x06},
	{0xB617, 0x06},
	{0xB618, 0x20},
	{0xB619, 0x20},
	{0xB61A, 0x0C},
	{0xB61B, 0x0C},
	{0xB61C, 0x06},
	{0xB61D, 0x06},
	{0xB666, 0x39},
	{0xB667, 0x39},
	{0xB668, 0x39},
	{0xB669, 0x39},
	{0xB66A, 0x13},
	{0xB66B, 0x13},
	{0xB66C, 0x20},
	{0xB66D, 0x20},
	{0xB66E, 0x20},
	{0xB66F, 0x20},
	{0xB670, 0x10},

	{0xB671, 0x10},
	{0x3900, 0x00},

	{0x3901, 0x00},
	{0x3237, 0x00},
	{0x30AC, 0x00},
};

static struct regval_list sensor_1280x720p90_regs[] = {
	/*4Lane
	reg_3
	720p@90fps
	H: 1280
	V: 720
	MIPI output setting
	Address value*/
	{0x0112, 0x0A},
	{0x0113, 0x0A},
	{0x0114, 0x03}, //Line Length PCK Setting
	{0x0342, 0x11},
	{0x0343, 0x9C}, //Frame Length Lines Setting
	{0x0340, 0x07},
	{0x0341, 0x18}, //ROI Setting
	{0x0344, 0x00},
	{0x0345, 0x00},
	{0x0346, 0x00},
	{0x0347, 0x00},
	{0x0348, 0x12},
	{0x0349, 0x2F},
	{0x034A, 0x0D},
	{0x034B, 0x9F}, //Mode Setting
	{0x0220, 0x00},
	{0x0221, 0x11},
	{0x0222, 0x01},
	{0x0381, 0x01},
	{0x0383, 0x01},
	{0x0385, 0x01},
	{0x0387, 0x01},
	{0x0900, 0x01},
	{0x0901, 0x22},
	{0x0902, 0x08},
	{0x3243, 0x00},
	{0x3F4C, 0x01},
	{0x3F4D, 0x01},
	{0x4254, 0x7F}, //Digital Crop & Scaling
	{0x0401, 0x02},
	{0x0404, 0x00},
	{0x0405, 0x1D},
	{0x0408, 0x00},
	{0x0409, 0x04},
	{0x040A, 0x00},
	{0x040B, 0xDA},
	{0x040C, 0x09},
	{0x040D, 0x10},
	{0x040E, 0x05},
	{0x040F, 0x1A}, //Output Size Setting
	{0x034C, 0x05},
	{0x034D, 0x00},
	{0x034E, 0x02},
	{0x034F, 0xD0}, //Clock Setting
	{0x0301, 0x05},
	{0x0303, 0x02},
	{0x0305, 0x04},
	{0x0306, 0x01},
	{0x0307, 0x34},
	{0x030B, 0x02},
	{0x030D, 0x06},
	{0x030E, 0x01},
	{0x030F, 0x7B},
	{0x0310, 0x01},
	{0x0820, 0x0B},
	{0x0821, 0xD8},
	{0x0822, 0x00},
	{0x0823, 0x00},
	{0xBC41, 0x01}, //PDAF Setting
	{0x3E20, 0x01},
	{0x3E37, 0x00},
	{0x3E3B, 0x00}, //Other Setting
	{0x0106, 0x00},
	{0x0B00, 0x00},
	{0x3230, 0x00},
	{0x3C00, 0x5B},
	{0x3C01, 0x54},
	{0x3C02, 0x77},
	{0x3C03, 0x66},
	{0x3C04, 0x00},
	{0x3C05, 0x9A},
	{0x3C06, 0x14},
	{0x3C07, 0x00},
	{0x3C08, 0x01},
	{0x3F14, 0x01},
	{0x3F17, 0x00},
	{0x3F3C, 0x01},
	{0x3F78, 0x02},
	{0x3F79, 0xAC},
	{0x3F7C, 0x00},
	{0x3F7D, 0x00},
	{0x97C1, 0x04},
	{0x97C5, 0x0C}, //Integration Setting
	{0x0202, 0x07},
	{0x0203, 0x04},
	{0x0224, 0x01},
	{0x0225, 0xF4}, //Gain Setting
	{0x0204, 0x00},
	{0x0205, 0x00},
	{0x0216, 0x00},
	{0x0217, 0x00},
	{0x020E, 0x01},
	{0x020F, 0x00},
	{0x0218, 0x01},
	{0x0219, 0x00},
};

/*
 * Here we'll try to encapsulate the changes for just the output
 * video format.
 *
 */

static struct regval_list sensor_fmt_raw[] = {

};

/*
 * Code for dealing with controls.
 * fill with different sensor module
 * different sensor module has different settings here
 * if not support the follow function ,retrun -EINVAL
 */

static int sensor_g_exp(struct v4l2_subdev *sd, __s32 *value)
{
	struct sensor_info *info = to_state(sd);
	*value = info->exp;
	sensor_dbg("sensor_get_exposure = %d\n", info->exp);
	return 0;
}

static int imx351_sensor_vts;
static int imx351_sensor_hts;

static int sensor_s_exp(struct v4l2_subdev *sd, unsigned int exp_val)
{
	data_type explow, exphigh;
	struct sensor_info *info = to_state(sd);

	exp_val = (exp_val+8)>>4;

	exphigh = (unsigned char) ((0xff00&exp_val)>>8);
	explow	= (unsigned char) ((0x00ff&exp_val));

	sensor_write(sd, 0x0203, explow);
	sensor_write(sd, 0x0202, exphigh);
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
	long gaindigi = 0;
	int gainana = 0;

	if (gain_val < 16) {
		gainana = 0;
		gaindigi = 256;
	} else if (gain_val <= 256) {
		gainana = 512 - 8192/gain_val;
		gaindigi = 256;
	} else {
		gainana = 480;
		gaindigi = gain_val;
	}

	gainlow = (unsigned char)(gainana&0xff);
	gainhigh = (unsigned char)((gainana>>8)&0xff);

	sensor_write(sd, 0x0205, gainlow);
	sensor_write(sd, 0x0204, gainhigh);

	sensor_write(sd, 0x020F, (unsigned char)(gaindigi&0xff));
	sensor_write(sd, 0x020E, (unsigned char)(gaindigi>>8));

	info->gain = gain_val;
	return 0;
}

static int sensor_s_exp_gain(struct v4l2_subdev *sd,
			     struct sensor_exp_gain *exp_gain)
{
	int shutter, frame_length;
	static int exp_val, gain_val;
	struct sensor_info *info = to_state(sd);

	exp_val = exp_gain->exp_val;
	gain_val = exp_gain->gain_val;

	shutter = exp_val>>4;
	if (shutter  > imx351_sensor_vts - 4)
		frame_length = shutter + 4;
	else
		frame_length = imx351_sensor_vts;

	sensor_dbg("frame_length = %d, vts = %d\n", frame_length, imx351_sensor_vts);
	sensor_write(sd, 0x0341, frame_length & 0xff);
	sensor_write(sd, 0x0340, frame_length >> 8);

	sensor_write(sd, 0x0104, 0x01);
	sensor_s_exp(sd, exp_val);
	sensor_s_gain(sd, gain_val);
	sensor_write(sd, 0x0104, 0x00);

	info->exp = exp_val;
	info->gain = gain_val;
	return 0;
}

/*
 *set && get sensor flip
 */

static int sensor_get_fmt_mbus_core(struct v4l2_subdev *sd, int *code)
{
	struct sensor_info *info = to_state(sd);
	data_type get_value;

	sensor_read(sd, 0x0101, &get_value);
	switch (get_value) {
	case 0x00:
		*code = MEDIA_BUS_FMT_SRGGB10_1X10;
		break;
	case 0x01:
		*code = MEDIA_BUS_FMT_SRGGB10_1X10;
		break;
	case 0x02:
		*code = MEDIA_BUS_FMT_SGBRG10_1X10;
		break;
	case 0x03:
		*code = MEDIA_BUS_FMT_SBGGR10_1X10;
		break;
	default:
		*code = info->fmt->mbus_code;
	}
	return 0;
}

static int sensor_s_hflip(struct v4l2_subdev *sd, int enable)
{
	data_type get_value;
	data_type set_value;

	sensor_dbg("into set sensor hfilp the value:%d \n", enable);
	if (!(enable == 0 || enable == 1))
		return -1;

	sensor_read(sd, 0x0101, &get_value);
	if (enable)
		set_value = get_value | 0x01;
	else
		set_value = get_value & 0xfe;

	sensor_write(sd, 0x0101, set_value);
	return 0;
}

static int sensor_s_vflip(struct v4l2_subdev *sd, int enable)
{
	data_type get_value;
	data_type set_value;

	sensor_dbg("into set sensor hfilp the value:%d \n", enable);
	if (!(enable == 0 || enable == 1))
		return -1;

	sensor_read(sd, 0x0101, &get_value);
	if (enable)
		set_value = get_value | 0x02;
	else
		set_value = get_value & 0xfd;

	sensor_write(sd, 0x0101, set_value);
	return 0;

}

/* long exp mode eg:
 *
 *   coarse_int_time = 60290; frame_length= 65535;
 *   times =8; VTPXCLK = 480Mhz; imx351_hts = 4976
 *
 *	EXP time = 60290 * 8 * 4976 / (120[Mhz] * 4 ) = 5 s
 */
static int fps_change_flag;

static int sensor_s_fps(struct v4l2_subdev *sd,
			struct sensor_fps *fps)
{
	unsigned int coarse_int_time, frame_length;
	struct sensor_info *info = to_state(sd);
	struct sensor_win_size *wsize = info->current_wins;
	unsigned int times_reg, times, imx351_hts, FRM_LINES;

	sensor_dbg("------start set fps = %d--------!!!!\n", fps->fps);
	if (fps->fps == 0)
		fps->fps = 30;

	/****************************/
	/* Early enter long exp mode; in case of quit before */
	if (fps->fps < 0) {
		times = 2;
		times_reg = 0x1;
		imx351_hts = wsize->hts;

		/* test : when fps = 10  && delay 150ms, will not quit before */
		coarse_int_time = wsize->pclk/imx351_hts/times/10;
		FRM_LINES = coarse_int_time;
		coarse_int_time -= 10;

		sensor_write(sd, 0x0100, 0x00);
		sensor_write(sd, 0x0104, 0x01);

		sensor_write(sd, 0x3004, times_reg);

		sensor_write(sd, 0x0202, (coarse_int_time >> 8));
		sensor_write(sd, 0x0203, (coarse_int_time & 0xff));

		sensor_write(sd, 0x0340, (FRM_LINES >> 8));
		sensor_write(sd, 0x0341, (FRM_LINES & 0xff));

		sensor_write(sd, 0x0342, (imx351_hts >> 8));
		sensor_write(sd, 0x0343, (imx351_hts & 0xff));

		sensor_write(sd, 0x0100, 0x01);
		sensor_write(sd, 0x0104, 0x00);

		usleep_range(150000, 200000);
	}

	/****************************/

	if (fps->fps < 0) {
	sensor_dbg("------enter long exp--------!!!!\n");
		fps->fps = -fps->fps;

		if (fps->fps >= 1 && fps->fps <= 5) {
			times = 8;
			times_reg = 0x3;
			imx351_hts = wsize->hts;
		} else if (fps->fps <= 10) {
			times = 16;
			times_reg = 0x4;
			imx351_hts = wsize->hts;
		} else if (fps->fps <= 20) {
			times = 16;
			times_reg = 0x4;
			imx351_hts = wsize->hts * 2;
		} else {
			times = 16;
			times_reg = 0x4;
			imx351_hts = wsize->hts * 4;
		}

		coarse_int_time = wsize->pclk/imx351_hts/times * fps->fps;
		FRM_LINES = coarse_int_time;
		/* 0 <=  coarse_int_time  <= FRM_LINES - 10 */
		coarse_int_time -= 20;
		fps_change_flag = 1;
	} else {
		sensor_dbg("------enter normal exp--------!!!!\n");
		coarse_int_time = wsize->pclk/wsize->hts/fps->fps;
		if (coarse_int_time	> imx351_sensor_vts - 4)
			frame_length = coarse_int_time + 4;
		else
			frame_length = imx351_sensor_vts;
		fps_change_flag = 0;
	}

	/* sensor reg standby */
	sensor_write(sd, 0x0100, 0x00);
	/* grouped hold function */
	sensor_write(sd, 0x0104, 0x01);

	if (fps_change_flag == 1) {
		/* open long exp mode */
		sensor_write(sd, 0x3004, times_reg);

		sensor_write(sd, 0x0202, (coarse_int_time >> 8));
		sensor_write(sd, 0x0203, (coarse_int_time & 0xff));

		sensor_write(sd, 0x0340, (FRM_LINES >> 8));
		sensor_write(sd, 0x0341, (FRM_LINES & 0xff));

		sensor_write(sd, 0x0342, (imx351_hts >> 8));
		sensor_write(sd, 0x0343, (imx351_hts & 0xff));
	} else {
		/* close long exp mode */
		sensor_write(sd, 0x3004, 0x00);

		sensor_write(sd, 0x0340, (frame_length >> 8));
		sensor_write(sd, 0x0341, (frame_length & 0xff));

		sensor_write(sd, 0x0202, (coarse_int_time >> 8));
		sensor_write(sd, 0x0203, (coarse_int_time & 0xff));

		sensor_write(sd, 0x0342, (wsize->hts >> 8));
		sensor_write(sd, 0x0343, (wsize->hts & 0xff));
	}
	/* must release */
	sensor_write(sd, 0x0104, 0x00);
	sensor_write(sd, 0x0100, 0x01);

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
		ret = sensor_write(sd, 0x0100, rdval&0xfe);
	else
		ret = sensor_write(sd, 0x0100, rdval|0x01);
	return ret;
}

/*
 * Stuff that knows about the sensor.
 */
static int sensor_power(struct v4l2_subdev *sd, int on)
{
	int ret = 0;

	switch (on) {
	case STBY_ON:
		sensor_dbg("STBY_ON!\n");
		cci_lock(sd);
		ret = sensor_s_sw_stby(sd, STBY_ON);
		if (ret < 0)
			sensor_err("soft stby falied!\n");
		usleep_range(1000, 1200);
		cci_unlock(sd);
		break;
	case STBY_OFF:
		sensor_dbg("STBY_OFF!\n");
		cci_lock(sd);
		usleep_range(1000, 1200);
		ret = sensor_s_sw_stby(sd, STBY_OFF);
		if (ret < 0)
			sensor_err("soft stby off falied!\n");
		cci_unlock(sd);
		break;
	case PWR_ON:
		sensor_dbg("PWR_ON!\n");
		cci_lock(sd);
		vin_set_pmu_channel(sd, CAMERAVDD, ON);

		vin_gpio_set_status(sd, PWDN, 1);
		vin_gpio_set_status(sd, RESET, 1);
		vin_gpio_set_status(sd, POWER_EN, 1);
		vin_gpio_write(sd, RESET, CSI_GPIO_LOW);
		vin_gpio_write(sd, PWDN, CSI_GPIO_LOW);
		vin_gpio_write(sd, POWER_EN, CSI_GPIO_HIGH);
		vin_set_pmu_channel(sd, IOVDD, ON);
		vin_set_pmu_channel(sd, AVDD, ON);
		vin_set_pmu_channel(sd, DVDD, ON);
		vin_set_pmu_channel(sd, AFVDD, ON);
		usleep_range(1000, 1200);
		vin_gpio_write(sd, RESET, CSI_GPIO_HIGH);
		vin_gpio_write(sd, PWDN, CSI_GPIO_HIGH);
		usleep_range(1000, 1200);
		vin_set_mclk(sd, ON);
		usleep_range(1000, 1200);
		vin_set_mclk_freq(sd, MCLK);
		usleep_range(3000, 3200);
		cci_unlock(sd);
		break;
	case PWR_OFF:
		sensor_dbg("PWR_OFF!\n");
		cci_lock(sd);
		vin_gpio_set_status(sd, PWDN, 1);
		vin_gpio_set_status(sd, RESET, 1);
		vin_gpio_write(sd, RESET, CSI_GPIO_LOW);
		vin_gpio_write(sd, PWDN, CSI_GPIO_LOW);
		vin_set_mclk(sd, OFF);
		vin_set_pmu_channel(sd, CAMERAVDD, OFF);
		vin_set_pmu_channel(sd, AFVDD, OFF);
		vin_set_pmu_channel(sd, AVDD, OFF);
		vin_set_pmu_channel(sd, IOVDD, OFF);
		vin_set_pmu_channel(sd, DVDD, OFF);
		vin_gpio_write(sd, POWER_EN, CSI_GPIO_LOW);
		vin_gpio_set_status(sd, RESET, 0);
		vin_gpio_set_status(sd, PWDN, 0);
		vin_gpio_set_status(sd, POWER_EN, 0);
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
		usleep_range(100, 120);
		break;
	case 1:
		vin_gpio_write(sd, RESET, CSI_GPIO_LOW);
		usleep_range(100, 120);
		break;
	default:
		return -EINVAL;
	}
	return 0;
}

static int sensor_detect(struct v4l2_subdev *sd)
{
	data_type rdval = 0;
	sensor_read(sd, 0x0016, &rdval);
	sensor_print("%s read value is 0x%x\n", __func__, rdval);
	if (rdval != 0x3) {
		sensor_dbg("read 0x0016: 0x%04x!=0x3\n", rdval);
		return -ENODEV;
	}

	sensor_read(sd, 0x0017, &rdval);
	sensor_print("%s read value is 0x%x\n", __func__, rdval);
	if (rdval != 0x51) {
		sensor_dbg("read 0x0017: 0x%04x!=0x51\n", rdval);
		return -ENODEV;
	}

	return 0;
}

static int sensor_init(struct v4l2_subdev *sd, u32 val)
{
	int ret;
	struct sensor_info *info = to_state(sd);

	sensor_print("sensor_init\n");

	/* Make sure it is a target sensor */
	ret = sensor_detect(sd);
	if (ret) {
		sensor_err("chip found is not an target chip.\n");
		return ret;
	}

	info->focus_status = 0;
	info->low_speed = 0;
	info->width = 4000;
	info->height = 3000;
	info->hflip = 0;
	info->vflip = 0;

	info->tpf.numerator = 1;
	info->tpf.denominator = 30;	/* 30fps */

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
				sizeof(*info->current_wins));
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
	case VIDIOC_VIN_SENSOR_CFG_REQ:
		sensor_cfg_req(sd, (struct sensor_config *)arg);
		break;
	case VIDIOC_VIN_GET_SENSOR_CODE:
		sensor_get_fmt_mbus_core(sd, (int *)arg);
		break;
	case VIDIOC_VIN_ACT_INIT:
		ret = actuator_init(sd, (struct actuator_para *)arg);
		break;
	case VIDIOC_VIN_ACT_SET_CODE:
		ret = actuator_set_code(sd, (struct actuator_ctrl *)arg);
		break;
	default:
		return -EINVAL;
	}
	return ret;
}

/*
 * Store information about the video data format.
 */
static struct sensor_format_struct sensor_formats[] = {
	{
		.desc = "Raw RGB Bayer",
		.mbus_code = MEDIA_BUS_FMT_SRGGB10_1X10,
		.regs = sensor_fmt_raw,
		.regs_size = ARRAY_SIZE(sensor_fmt_raw),
		.bpp = 1
	},
};
#define N_FMTS ARRAY_SIZE(sensor_formats)

/*
 * Then there is the issue of window sizes.  Try to capture the info here.
 */

static struct sensor_win_size sensor_win_sizes[] = {
	{
	.width         = 4656,
	.height        = 3496,
	.hoffset       = 0,
	.voffset       = 0,
	.hts           = 6032,
	.vts           = 3564,
	.pclk          = 322470720,
	.mipi_bps      = 1316*1000*1000,
	.fps_fixed     = 15,
	.bin_factor    = 1,
	.intg_min      = 16,
	.intg_max      = (3564-4)<<4,
	.gain_min      = 16,
	.gain_max      = (128<<4),
	.regs          = sensor_4656x3496p15_regs,
	.regs_size     = ARRAY_SIZE(sensor_4656x3496p15_regs),
	.set_size      = NULL,
	},

	{
	.width         = 2320,
	.height        = 1744,
	.hoffset       = 0,
	.voffset       = 0,
	.hts           = 3220,
	.vts           = 3300,
	.pclk          = 318780000,
	.mipi_bps      = 798*1000*1000,
	.fps_fixed     = 30,
	.bin_factor    = 1,
	.intg_min      = 16,
	.intg_max      = (3300-4)<<4,
	.gain_min      = 16,
	.gain_max      = (128<<4),
	.regs          = sensor_2328x1744p30_regs,
	.regs_size     = ARRAY_SIZE(sensor_2328x1744p30_regs),
	.set_size      = NULL,
	},

	{
	.width         = 1280,
	.height        = 720,
	.hoffset       = 0,
	.voffset       = 0,
	.hts           = 4508,
	.vts           = 1816,
	.pclk          = 736787520,
	.mipi_bps      = 760*1000*1000,
	.fps_fixed     = 90,
	.bin_factor    = 1,
	.intg_min      = 16,
	.intg_max      = (1816-4)<<4,
	.gain_min      = 16,
	.gain_max      = (128<<4),
	.regs          = sensor_1280x720p90_regs,
	.regs_size     = ARRAY_SIZE(sensor_1280x720p90_regs),
	.set_size      = NULL,
	},
};

#define N_WIN_SIZES (ARRAY_SIZE(sensor_win_sizes))

#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 0)
static int sensor_g_mbus_config(struct v4l2_subdev *sd, unsigned int pad,
				struct v4l2_mbus_config *cfg)
{
	cfg->type = V4L2_MBUS_CSI2_DPHY;
	cfg->bus.mipi_csi2.num_data_lanes = 0 | V4L2_MBUS_CSI2_4_LANE | V4L2_MBUS_CSI2_CHANNEL_0;

	return 0;
}
#elif LINUX_VERSION_CODE >= KERNEL_VERSION(5, 10, 0)
static int sensor_g_mbus_config(struct v4l2_subdev *sd, unsigned int pad,
				struct v4l2_mbus_config *cfg)
{
	cfg->type  = V4L2_MBUS_CSI2_DPHY;
	cfg->flags = 0 | V4L2_MBUS_CSI2_4_LANE | V4L2_MBUS_CSI2_CHANNEL_0;

	return 0;
}
#else
static int sensor_g_mbus_config(struct v4l2_subdev *sd,
				struct v4l2_mbus_config *cfg)
{
	cfg->type  = V4L2_MBUS_CSI2_DPHY;
	cfg->flags = 0 | V4L2_MBUS_CSI2_4_LANE | V4L2_MBUS_CSI2_CHANNEL_0;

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
		return sensor_s_exp(sd, ctrl->val);
	case V4L2_CID_HFLIP:
		return sensor_s_hflip(sd, ctrl->val);
	case V4L2_CID_VFLIP:
		return sensor_s_vflip(sd, ctrl->val);

	}
	return -EINVAL;
}

static int sensor_reg_init(struct sensor_info *info)
{
	int ret;
	struct v4l2_subdev *sd = &info->sd;
	struct sensor_format_struct *sensor_fmt = info->fmt;
	struct sensor_win_size *wsize = info->current_wins;
	// struct sensor_exp_gain exp_gain;

	ret = sensor_write_array(sd, sensor_default_regs,
				 ARRAY_SIZE(sensor_default_regs));
	if (ret < 0) {
		sensor_err("write sensor_default_regs error\n");
		return ret;
	}

	sensor_dbg("sensor_reg_init\n");

	sensor_write_array(sd, sensor_fmt->regs, sensor_fmt->regs_size);

	sensor_write(sd, 0x0100, 0x00); /* sensor reg standby */

	if (wsize->regs)
		sensor_write_array(sd, wsize->regs, wsize->regs_size);

	if (wsize->set_size)
		wsize->set_size(sd);

	info->width = wsize->width;
	info->height = wsize->height;
	imx351_sensor_vts = wsize->vts;
	imx351_sensor_hts = wsize->hts;

	// /* To revert the gain and exp to last time */
	// if (info->exp && info->gain) {
	// 	if ((info->exp > imx351_sensor_vts * 16) || (info->gain > 16)) {
	// 		exp_gain.exp_val = (imx351_sensor_vts - 16) * 16;
	// 		exp_gain.gain_val = info->gain * info->exp / exp_gain.exp_val;
	// 	} else {
	// 		exp_gain.exp_val = info->exp;
	// 		exp_gain.gain_val = info->gain;
	// 	}
	// } else {
	// 	exp_gain.exp_val = 500 * 16;
	// 	exp_gain.gain_val = 32;
	// }
	// sensor_s_exp_gain(sd, &exp_gain);

	// exp_gain.exp_val = 30000;
	// exp_gain.gain_val = 80;
	//  sensor_s_exp_gain(sd, &exp_gain);

	sensor_write(sd, 0x0100, 0x01); /* sensor stream on */

	return 0;
}

static int sensor_s_stream(struct v4l2_subdev *sd, int enable)
{
	struct sensor_info *info = to_state(sd);

	sensor_print("%s on = %d, %d*%d fps: %d code: %x\n", __func__, enable,
		     info->current_wins->width, info->current_wins->height,
		     info->current_wins->fps_fixed, info->fmt->mbus_code);

	if (!enable)
		return 0;

	return sensor_reg_init(info);
}

/* ----------------------------------------------------------------------- */

static const struct v4l2_ctrl_ops sensor_ctrl_ops = {
	.g_volatile_ctrl = sensor_g_ctrl,
	.s_ctrl = sensor_s_ctrl,
	.try_ctrl = sensor_try_ctrl,
};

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

/* ----------------------------------------------------------------------- */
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

	v4l2_ctrl_new_std(handler, ops, V4L2_CID_GAIN, 1 * 16,
			      2816 * 16, 1, 1 * 16);
	ctrl = v4l2_ctrl_new_std(handler, ops, V4L2_CID_EXPOSURE, 1,
			      65536 * 16, 1, 1);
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

	info = kzalloc(sizeof(*info), GFP_KERNEL);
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
#if IS_ENABLED(CONFIG_SAME_I2C)
	info->sensor_i2c_addr = I2C_ADDR >> 1;
#endif
	info->fmt = &sensor_formats[0];
	info->fmt_pt = &sensor_formats[0];
	info->win_pt = &sensor_win_sizes[0];
	info->fmt_num = N_FMTS;
	info->win_size_num = N_WIN_SIZES;
	info->sensor_field = V4L2_FIELD_NONE;
	info->stream_seq = MIPI_BEFORE_SENSOR;
	info->combo_mode = CMB_PHYA_OFFSET2 | MIPI_NORMAL_MODE;
	info->af_first_flag = 1;
	//info->time_hs = 0x20;
	info->exp = 500 * 16;
	info->gain = 1024;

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
