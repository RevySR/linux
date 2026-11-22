/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2024 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * A V4L2 driver for gc4683 Raw cameras.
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
MODULE_DESCRIPTION("A low-level driver for gc4683 sensors");
MODULE_LICENSE("GPL");

/* MCLK */
#define MCLK              24000000

/* Sensor ID */
#define V4L2_IDENT_SENSOR 0x4683

/* default fps */
#define SENSOR_FRAME_RATE 30

/* I2C  */
#define I2C_ADDR          0x62

/* Sensor name */
#define SENSOR_NUM        2
#define SENSOR_NAME       "gc4683_mipi"
#define SENSOR_NAME_2     "gc4683_mipi_2"

/* VTS  */
static int gc4683_sensor_vts;

static int shutter_delay = 1;
static int shutter_delay_cnt;
static int fps_change_flag;

static const unsigned int gc4683_gain_level_table[17] = {
	16, 22, 31, 42, 58, 82, 112, 171,
	233, 327, 451, 635, 867, 1189, 1676, 2334,
	0xffffffff
};

#define GAIN_TABLE_SIZE 16

static const unsigned char gc4683_gain_reg_table[16][9] = {
	{  0x00, 0x02, 0x00, 0x03, 0xe0, 0x23, 0x23, 0x01, 0x00}, /* 1.000x */
	{  0x00, 0x03, 0x00, 0x03, 0xe0, 0x24, 0x24, 0x01, 0x17}, /* 1.366x */
	{  0x00, 0x00, 0x01, 0x03, 0xe8, 0x29, 0x29, 0x01, 0x3b}, /* 1.923x */
	{  0x00, 0x00, 0x00, 0x00, 0xe0, 0x23, 0x23, 0x02, 0x29}, /* 2.650x */
	{  0x00, 0x01, 0x00, 0x00, 0xe0, 0x23, 0x23, 0x03, 0x27}, /* 3.619x */
	{  0x00, 0x02, 0x00, 0x00, 0xe0, 0x23, 0x23, 0x05, 0x06}, /* 5.095x */
	{  0x00, 0x03, 0x00, 0x00, 0xe0, 0x24, 0x24, 0x07, 0x01}, /* 7.016x */
	{  0x00, 0x00, 0x01, 0x00, 0xe8, 0x29, 0x29, 0x0a, 0x2c}, /* 10.694x */
	{  0x00, 0x01, 0x01, 0x00, 0xe8, 0x2a, 0x2a, 0x0e, 0x25}, /* 14.591x */
	{  0x00, 0x02, 0x01, 0x00, 0xe8, 0x2b, 0x2b, 0x14, 0x1c}, /* 20.445x */
	{  0x00, 0x03, 0x01, 0x00, 0xe8, 0x2c, 0x2c, 0x1c, 0x0c}, /* 28.192x */
	{  0x00, 0x04, 0x01, 0x00, 0xe8, 0x2e, 0x2e, 0x27, 0x2b}, /* 39.684x */
	{  0x00, 0x05, 0x01, 0x00, 0xe8, 0x30, 0x30, 0x36, 0x0d}, /* 54.218x */
	{  0x00, 0x06, 0x01, 0x00, 0xe8, 0x32, 0x32, 0x4a, 0x13}, /* 74.299x */
	{  0x04, 0xb6, 0x01, 0x00, 0xe8, 0x34, 0x34, 0x68, 0x31}, /* 104.775x */
	{  0x08, 0x06, 0x01, 0x00, 0xe8, 0x37, 0x37, 0x91, 0x36}  /* 145.853x */
};

static struct regval_list sensor_default_regs[] = {
};

static struct regval_list sensor_fmt_raw[] = {
};

/*
 * 2560x1440@30fps - 2 Lane MIPI
 */

static struct regval_list sensor_2560x1440p30_regs[] = {
	{0x03fe, 0xf0},
	{0x03fe, 0x00},
	{0x03fe, 0x10},
	{0x0a38, 0x00},
	{0x0a38, 0x05},
	{0x0331, 0x07},
	{0x0320, 0xf2},
	{0x0a22, 0x04},
	{0x0a27, 0x02},
	{0x0a20, 0x1a},
	{0x0a21, 0x1a},
	{0x032b, 0x54},
	{0x032a, 0x55},
	{0x0a22, 0x17},
	{0x0a23, 0x20},
	{0x0a24, 0x0c},
	{0x0a25, 0x50},
	{0x0a34, 0x00},
	{0x0a35, 0x64},
	{0x0a36, 0x0c},
	{0x0a37, 0xb8},
	{0x0a27, 0x0b},
	{0x0a28, 0x24},
	{0x0a29, 0x14},
	{0x0a2a, 0xb0},
	{0x031c, 0x46},
	{0x0213, 0x1c},
	{0x0219, 0xc7},
	{0x0261, 0x98},
	{0x0259, 0x06},
	{0x025a, 0x18},
	{0x0340, 0x0c},
	{0x0341, 0x80}, //vts=3200
	{0x0342, 0x02},
	{0x0343, 0x26},
	{0x0346, 0x00},
	{0x0347, 0x30},
	{0x0348, 0x0a},
	{0x0349, 0x08},
	{0x034a, 0x05},
	{0x034b, 0xa8},
	{0x034e, 0x0a},
	{0x034f, 0xb0},
	{0x0094, 0x0a},
	{0x0095, 0x00},
	{0x0096, 0x05},
	{0x0097, 0xa0},
	{0x0099, 0x04},
	{0x009b, 0x04},
	{0x070c, 0x00},
	{0x070d, 0x0a},
	{0x070e, 0x05},
	{0x070f, 0x0e},
	{0x0902, 0x0b},
	{0x0903, 0x03},
	{0x0904, 0x0a},
	{0x0907, 0x35},
	{0x0909, 0x07},
	{0x090d, 0x0c},
	{0x0276, 0x07},
	{0x0277, 0xa4},
	{0x0278, 0x3d},
	{0x0279, 0x57},
	{0x027b, 0x16},
	{0x072a, 0x38},
	{0x0724, 0x03},
	{0x0727, 0x03},
	{0x072a, 0x38},
	{0x072b, 0x19},
	{0x072f, 0x02},
	{0x0002, 0x80},
	{0x0004, 0x1f},
	{0x0060, 0x40},
	{0x0038, 0x40},
	{0x0039, 0x40},
	{0x003a, 0x40},
	{0x003b, 0x40},
	{0x02ac, 0x00},
	{0x0274, 0x0a},
	{0x02ad, 0x04},
	{0x02ae, 0x01},
	{0x0247, 0x00},
	{0x0248, 0xb0},
	{0x1466, 0x20},
	{0x1467, 0x24},
	{0x1468, 0x24},
	{0x1469, 0x02},
	{0x146a, 0x40},
	{0x146b, 0x00},
	{0x0707, 0x08},
	{0x0704, 0x00},
	{0x0719, 0x00},
	{0x071a, 0x40},
	{0x021b, 0xb0},
	{0x0006, 0x00},
	{0x0216, 0x01},
	{0x027c, 0x0f},
	{0x1430, 0x00},
	{0x1409, 0x03},
	{0x143a, 0x03},
	{0x1433, 0x80},
	{0x140f, 0x21},
	{0x1461, 0x20},
	{0x1462, 0x20},
	{0x146e, 0x45},
	{0x146f, 0x02},
	{0x1470, 0x3e},
	{0x1471, 0x02},
	{0x1474, 0x40},
	{0x1479, 0x12},
	{0x1485, 0x06},
	{0x1475, 0x12},
	{0x1476, 0xe0},
	{0x14a1, 0x0d},
	{0x14a8, 0x70},
	{0x14a6, 0x30},
	{0x1420, 0x14},
	{0x1464, 0x15},
	{0x146c, 0x08},
	{0x146d, 0x08},
	{0x1423, 0x08},
	{0x1428, 0x40},
	{0x0245, 0xd9},
	{0x023a, 0x08},
	{0x02cd, 0x42},
	{0x0243, 0x15},
	{0x029e, 0x3f},
	{0x029d, 0x2c},
	{0x0089, 0x03},
	{0x0040, 0xa3},
	{0x0075, 0x60},
	{0x0004, 0x1f},
	{0x0002, 0x82},
	{0x0053, 0x00},
	{0x0205, 0x0c},
	{0x0317, 0x02},
	{0x021a, 0x10},
	{0x0076, 0x01},
	{0x0054, 0x98},
	{0x0042, 0x60},
	{0x0052, 0x02},
	{0x0046, 0x60},
	{0x0448, 0x09},
	{0x0449, 0x09},
	{0x044a, 0x09},
	{0x044b, 0x09},
	{0x044c, 0x77},
	{0x044d, 0x77},
	{0x044e, 0x77},
	{0x044f, 0x77},
	{0x0468, 0x00},
	{0x0010, 0x08},
	{0x04b0, 0x30},
	{0x04b1, 0x10},
	{0x04c0, 0x20},
	{0x04c1, 0x20},
	{0x04d0, 0x20},
	{0x04d1, 0x3f},
	{0x04b2, 0x30},
	{0x04b3, 0x10},
	{0x04c2, 0x20},
	{0x04c3, 0x20},
	{0x04d2, 0x20},
	{0x04d3, 0x3f},
	{0x04b4, 0x30},
	{0x04b5, 0x10},
	{0x04c4, 0x20},
	{0x04c5, 0x20},
	{0x04d4, 0x20},
	{0x04d5, 0x3f},
	{0x04b6, 0x40},
	{0x04b7, 0x10},
	{0x04c6, 0x20},
	{0x04c7, 0x20},
	{0x04d6, 0x20},
	{0x04d7, 0x08},
	{0x04b8, 0x40},
	{0x04b9, 0x10},
	{0x04c8, 0x20},
	{0x04c9, 0x20},
	{0x04d8, 0x20},
	{0x04d9, 0x08},
	{0x04ba, 0x40},
	{0x04bb, 0x10},
	{0x04ca, 0x20},
	{0x04cb, 0x20},
	{0x04da, 0x20},
	{0x04db, 0x08},
	{0x04bc, 0x40},
	{0x04bd, 0x10},
	{0x04cc, 0x20},
	{0x04cd, 0x20},
	{0x04dc, 0x20},
	{0x04dd, 0x08},
	{0x04be, 0x50},
	{0x04bf, 0x10},
	{0x04ce, 0x20},
	{0x04cf, 0x20},
	{0x04de, 0x20},
	{0x04df, 0x08},
	{0x0704, 0x07},
	{0x0715, 0x04},
	{0x0716, 0xb0},
	{0x0718, 0xd0},
	{0x071b, 0x00},
	{0x071c, 0x40},
	{0x071d, 0x00},
	{0x071e, 0x40},
	{0x031f, 0x02},
	{0x031f, 0x00},
	{0x0a67, 0x80},
	{0x0a51, 0x41},
	{0x0a52, 0x41},
	{0x0a4e, 0x0c},
	{0x0a4f, 0x0c},
	{0x0a54, 0x36},
	{0x0a55, 0x36},
	{0x0a9f, 0x17},
	{0x0a9e, 0x10},
	{0x0aa1, 0x10},
	{0x0a53, 0x00},
	{0x05be, 0x00},
	{0x05a9, 0x01},
	{0x0028, 0x0a},
	{0x0029, 0x08},
	{0x002a, 0x05},
	{0x002b, 0xa8},
	{0x0022, 0x00},
	{0x0023, 0x00},
	{0x0024, 0x00},
	{0x0025, 0x00},
	{0x0a70, 0x03},
	{0x0a71, 0x02},
	{0x0a73, 0x60},
	{0x0a82, 0x01},
	{0x0a83, 0x10},
	{0x0a5a, 0x80},
	{0x0313, 0x80},
	{REG_DLY, 0x14},  /* sleep 20ms */
	{0x05be, 0x01},
	{0x0080, 0x02},
	{0x0021, 0x40},
	{0x0020, 0x8c},
	{0x0202, 0x01},
	{0x0203, 0x00},
	{0x02aa, 0x00},
	{0x02ab, 0x00},
	{0x0181, 0x30},
	{0x0185, 0x08},
	{0x0111, 0x2b},
	{0x0180, 0x46},
	{0x02ce, 0x45},
	{0x0100, 0x09},
	{0x0106, 0x38},
	{0x010d, 0x0c},
	{0x010e, 0x80},
	{0x0112, 0x01},
	{0x0114, 0x01},
	{0x0115, 0x10},
	{0x0125, 0x20},
	{0x0124, 0x02},
	{0x0122, 0x0c},
	{0x0123, 0x30},
	{0x0126, 0x0d},
	{0x0121, 0x18},
	{0x0129, 0x0c},
	{0x012a, 0x18},
	{0x012b, 0x0d},
	{0x03fe, 0x00},
};

static struct regval_list sensor_2560x1440p25_regs[] = {
	{0x03fe, 0xf0},
	{0x03fe, 0x00},
	{0x03fe, 0x10},
	{0x0a38, 0x00},
	{0x0a38, 0x05},
	{0x0331, 0x07},
	{0x0320, 0xf2},
	{0x0a22, 0x04},
	{0x0a27, 0x02},
	{0x0a20, 0x1a},
	{0x0a21, 0x1a},
	{0x032b, 0x54},
	{0x032a, 0x55},
	{0x0a22, 0x17},
	{0x0a23, 0x20},
	{0x0a24, 0x0c},
	{0x0a25, 0x50},
	{0x0a34, 0x00},
	{0x0a35, 0x64},
	{0x0a36, 0x0c},
	{0x0a37, 0xb8},
	{0x0a27, 0x0b},
	{0x0a28, 0x24},
	{0x0a29, 0x14},
	{0x0a2a, 0xb0},
	{0x031c, 0x46},
	{0x0213, 0x1c},
	{0x0219, 0xc7},
	{0x0261, 0x98},
	{0x0259, 0x06},
	{0x025a, 0x18},
	{0x0340, 0x0f},
	{0x0341, 0x00}, //vts=3840
	{0x0342, 0x02},
	{0x0343, 0x26},
	{0x0346, 0x00},
	{0x0347, 0x30},
	{0x0348, 0x0a},
	{0x0349, 0x08},
	{0x034a, 0x05},
	{0x034b, 0xa8},
	{0x034e, 0x0a},
	{0x034f, 0xb0},
	{0x0094, 0x0a},
	{0x0095, 0x00},
	{0x0096, 0x05},
	{0x0097, 0xa0},
	{0x0099, 0x04},
	{0x009b, 0x04},
	{0x070c, 0x00},
	{0x070d, 0x0a},
	{0x070e, 0x05},
	{0x070f, 0x0e},
	{0x0902, 0x0b},
	{0x0903, 0x03},
	{0x0904, 0x0a},
	{0x0907, 0x35},
	{0x0909, 0x07},
	{0x090d, 0x0c},
	{0x0276, 0x07},
	{0x0277, 0xa4},
	{0x0278, 0x3d},
	{0x0279, 0x57},
	{0x027b, 0x16},
	{0x072a, 0x38},
	{0x0724, 0x03},
	{0x0727, 0x03},
	{0x072a, 0x38},
	{0x072b, 0x19},
	{0x072f, 0x02},
	{0x0002, 0x80},
	{0x0004, 0x1f},
	{0x0060, 0x40},
	{0x0038, 0x40},
	{0x0039, 0x40},
	{0x003a, 0x40},
	{0x003b, 0x40},
	{0x02ac, 0x00},
	{0x0274, 0x0a},
	{0x02ad, 0x04},
	{0x02ae, 0x01},
	{0x0247, 0x00},
	{0x0248, 0xb0},
	{0x1466, 0x20},
	{0x1467, 0x24},
	{0x1468, 0x24},
	{0x1469, 0x02},
	{0x146a, 0x40},
	{0x146b, 0x00},
	{0x0707, 0x08},
	{0x0704, 0x00},
	{0x0719, 0x00},
	{0x071a, 0x40},
	{0x021b, 0xb0},
	{0x0006, 0x00},
	{0x0216, 0x01},
	{0x027c, 0x0f},
	{0x1430, 0x00},
	{0x1409, 0x03},
	{0x143a, 0x03},
	{0x1433, 0x80},
	{0x140f, 0x21},
	{0x1461, 0x20},
	{0x1462, 0x20},
	{0x146e, 0x45},
	{0x146f, 0x02},
	{0x1470, 0x3e},
	{0x1471, 0x02},
	{0x1474, 0x40},
	{0x1479, 0x12},
	{0x1485, 0x06},
	{0x1475, 0x12},
	{0x1476, 0xe0},
	{0x14a1, 0x0d},
	{0x14a8, 0x70},
	{0x14a6, 0x30},
	{0x1420, 0x14},
	{0x1464, 0x15},
	{0x146c, 0x08},
	{0x146d, 0x08},
	{0x1423, 0x08},
	{0x1428, 0x40},
	{0x0245, 0xd9},
	{0x023a, 0x08},
	{0x02cd, 0x42},
	{0x0243, 0x15},
	{0x029e, 0x3f},
	{0x029d, 0x2c},
	{0x0089, 0x03},
	{0x0040, 0xa3},
	{0x0075, 0x60},
	{0x0004, 0x1f},
	{0x0002, 0x82},
	{0x0053, 0x00},
	{0x0205, 0x0c},
	{0x0317, 0x02},
	{0x021a, 0x10},
	{0x0076, 0x01},
	{0x0054, 0x98},
	{0x0042, 0x60},
	{0x0052, 0x02},
	{0x0046, 0x60},
	{0x0448, 0x09},
	{0x0449, 0x09},
	{0x044a, 0x09},
	{0x044b, 0x09},
	{0x044c, 0x77},
	{0x044d, 0x77},
	{0x044e, 0x77},
	{0x044f, 0x77},
	{0x0468, 0x00},
	{0x0010, 0x08},
	{0x04b0, 0x30},
	{0x04b1, 0x10},
	{0x04c0, 0x20},
	{0x04c1, 0x20},
	{0x04d0, 0x20},
	{0x04d1, 0x3f},
	{0x04b2, 0x30},
	{0x04b3, 0x10},
	{0x04c2, 0x20},
	{0x04c3, 0x20},
	{0x04d2, 0x20},
	{0x04d3, 0x3f},
	{0x04b4, 0x30},
	{0x04b5, 0x10},
	{0x04c4, 0x20},
	{0x04c5, 0x20},
	{0x04d4, 0x20},
	{0x04d5, 0x3f},
	{0x04b6, 0x40},
	{0x04b7, 0x10},
	{0x04c6, 0x20},
	{0x04c7, 0x20},
	{0x04d6, 0x20},
	{0x04d7, 0x08},
	{0x04b8, 0x40},
	{0x04b9, 0x10},
	{0x04c8, 0x20},
	{0x04c9, 0x20},
	{0x04d8, 0x20},
	{0x04d9, 0x08},
	{0x04ba, 0x40},
	{0x04bb, 0x10},
	{0x04ca, 0x20},
	{0x04cb, 0x20},
	{0x04da, 0x20},
	{0x04db, 0x08},
	{0x04bc, 0x40},
	{0x04bd, 0x10},
	{0x04cc, 0x20},
	{0x04cd, 0x20},
	{0x04dc, 0x20},
	{0x04dd, 0x08},
	{0x04be, 0x50},
	{0x04bf, 0x10},
	{0x04ce, 0x20},
	{0x04cf, 0x20},
	{0x04de, 0x20},
	{0x04df, 0x08},
	{0x0704, 0x07},
	{0x0715, 0x04},
	{0x0716, 0xb0},
	{0x0718, 0xd0},
	{0x071b, 0x00},
	{0x071c, 0x40},
	{0x071d, 0x00},
	{0x071e, 0x40},
	{0x031f, 0x02},
	{0x031f, 0x00},
	{0x0a67, 0x80},
	{0x0a51, 0x41},
	{0x0a52, 0x41},
	{0x0a4e, 0x0c},
	{0x0a4f, 0x0c},
	{0x0a54, 0x36},
	{0x0a55, 0x36},
	{0x0a9f, 0x17},
	{0x0a9e, 0x10},
	{0x0aa1, 0x10},
	{0x0a53, 0x00},
	{0x05be, 0x00},
	{0x05a9, 0x01},
	{0x0028, 0x0a},
	{0x0029, 0x08},
	{0x002a, 0x05},
	{0x002b, 0xa8},
	{0x0022, 0x00},
	{0x0023, 0x00},
	{0x0024, 0x00},
	{0x0025, 0x00},
	{0x0a70, 0x03},
	{0x0a71, 0x02},
	{0x0a73, 0x60},
	{0x0a82, 0x01},
	{0x0a83, 0x10},
	{0x0a5a, 0x80},
	{0x0313, 0x80},
	{REG_DLY, 0x14},  /* sleep 20ms */
	{0x05be, 0x01},
	{0x0080, 0x02},
	{0x0021, 0x40},
	{0x0020, 0x8c},
	{0x0202, 0x01},
	{0x0203, 0x00},
	{0x02aa, 0x00},
	{0x02ab, 0x00},
	{0x0181, 0x30},
	{0x0185, 0x08},
	{0x0111, 0x2b},
	{0x0180, 0x46},
	{0x02ce, 0x45},
	{0x0100, 0x09},
	{0x0106, 0x38},
	{0x010d, 0x0c},
	{0x010e, 0x80},
	{0x0112, 0x01},
	{0x0114, 0x01},
	{0x0115, 0x10},
	{0x0125, 0x20},
	{0x0124, 0x02},
	{0x0122, 0x0c},
	{0x0123, 0x30},
	{0x0126, 0x0d},
	{0x0121, 0x18},
	{0x0129, 0x0c},
	{0x012a, 0x18},
	{0x012b, 0x0d},
	{0x03fe, 0x00},
};

static struct regval_list sensor_2560x1440p20_regs[] = {
	{0x03fe, 0xf0},
	{0x03fe, 0x00},
	{0x03fe, 0x10},
	{0x0a38, 0x00},
	{0x0a38, 0x05},
	{0x0331, 0x07},
	{0x0320, 0xf2},
	{0x0a22, 0x04},
	{0x0a27, 0x02},
	{0x0a20, 0x1a},
	{0x0a21, 0x1a},
	{0x032b, 0x54},
	{0x032a, 0x55},
	{0x0a22, 0x17},
	{0x0a23, 0x20},
	{0x0a24, 0x0c},
	{0x0a25, 0x50},
	{0x0a34, 0x00},
	{0x0a35, 0x64},
	{0x0a36, 0x0c},
	{0x0a37, 0xb8},
	{0x0a27, 0x0b},
	{0x0a28, 0x24},
	{0x0a29, 0x14},
	{0x0a2a, 0xb0},
	{0x031c, 0x46},
	{0x0213, 0x1c},
	{0x0219, 0xc7},
	{0x0261, 0x98},
	{0x0259, 0x06},
	{0x025a, 0x18},
	{0x0340, 0x12},
	{0x0341, 0xc0}, //vts=4800
	{0x0342, 0x02},
	{0x0343, 0x26},
	{0x0346, 0x00},
	{0x0347, 0x30},
	{0x0348, 0x0a},
	{0x0349, 0x08},
	{0x034a, 0x05},
	{0x034b, 0xa8},
	{0x034e, 0x0a},
	{0x034f, 0xb0},
	{0x0094, 0x0a},
	{0x0095, 0x00},
	{0x0096, 0x05},
	{0x0097, 0xa0},
	{0x0099, 0x04},
	{0x009b, 0x04},
	{0x070c, 0x00},
	{0x070d, 0x0a},
	{0x070e, 0x05},
	{0x070f, 0x0e},
	{0x0902, 0x0b},
	{0x0903, 0x03},
	{0x0904, 0x0a},
	{0x0907, 0x35},
	{0x0909, 0x07},
	{0x090d, 0x0c},
	{0x0276, 0x07},
	{0x0277, 0xa4},
	{0x0278, 0x3d},
	{0x0279, 0x57},
	{0x027b, 0x16},
	{0x072a, 0x38},
	{0x0724, 0x03},
	{0x0727, 0x03},
	{0x072a, 0x38},
	{0x072b, 0x19},
	{0x072f, 0x02},
	{0x0002, 0x80},
	{0x0004, 0x1f},
	{0x0060, 0x40},
	{0x0038, 0x40},
	{0x0039, 0x40},
	{0x003a, 0x40},
	{0x003b, 0x40},
	{0x02ac, 0x00},
	{0x0274, 0x0a},
	{0x02ad, 0x04},
	{0x02ae, 0x01},
	{0x0247, 0x00},
	{0x0248, 0xb0},
	{0x1466, 0x20},
	{0x1467, 0x24},
	{0x1468, 0x24},
	{0x1469, 0x02},
	{0x146a, 0x40},
	{0x146b, 0x00},
	{0x0707, 0x08},
	{0x0704, 0x00},
	{0x0719, 0x00},
	{0x071a, 0x40},
	{0x021b, 0xb0},
	{0x0006, 0x00},
	{0x0216, 0x01},
	{0x027c, 0x0f},
	{0x1430, 0x00},
	{0x1409, 0x03},
	{0x143a, 0x03},
	{0x1433, 0x80},
	{0x140f, 0x21},
	{0x1461, 0x20},
	{0x1462, 0x20},
	{0x146e, 0x45},
	{0x146f, 0x02},
	{0x1470, 0x3e},
	{0x1471, 0x02},
	{0x1474, 0x40},
	{0x1479, 0x12},
	{0x1485, 0x06},
	{0x1475, 0x12},
	{0x1476, 0xe0},
	{0x14a1, 0x0d},
	{0x14a8, 0x70},
	{0x14a6, 0x30},
	{0x1420, 0x14},
	{0x1464, 0x15},
	{0x146c, 0x08},
	{0x146d, 0x08},
	{0x1423, 0x08},
	{0x1428, 0x40},
	{0x0245, 0xd9},
	{0x023a, 0x08},
	{0x02cd, 0x42},
	{0x0243, 0x15},
	{0x029e, 0x3f},
	{0x029d, 0x2c},
	{0x0089, 0x03},
	{0x0040, 0xa3},
	{0x0075, 0x60},
	{0x0004, 0x1f},
	{0x0002, 0x82},
	{0x0053, 0x00},
	{0x0205, 0x0c},
	{0x0317, 0x02},
	{0x021a, 0x10},
	{0x0076, 0x01},
	{0x0054, 0x98},
	{0x0042, 0x60},
	{0x0052, 0x02},
	{0x0046, 0x60},
	{0x0448, 0x09},
	{0x0449, 0x09},
	{0x044a, 0x09},
	{0x044b, 0x09},
	{0x044c, 0x77},
	{0x044d, 0x77},
	{0x044e, 0x77},
	{0x044f, 0x77},
	{0x0468, 0x00},
	{0x0010, 0x08},
	{0x04b0, 0x30},
	{0x04b1, 0x10},
	{0x04c0, 0x20},
	{0x04c1, 0x20},
	{0x04d0, 0x20},
	{0x04d1, 0x3f},
	{0x04b2, 0x30},
	{0x04b3, 0x10},
	{0x04c2, 0x20},
	{0x04c3, 0x20},
	{0x04d2, 0x20},
	{0x04d3, 0x3f},
	{0x04b4, 0x30},
	{0x04b5, 0x10},
	{0x04c4, 0x20},
	{0x04c5, 0x20},
	{0x04d4, 0x20},
	{0x04d5, 0x3f},
	{0x04b6, 0x40},
	{0x04b7, 0x10},
	{0x04c6, 0x20},
	{0x04c7, 0x20},
	{0x04d6, 0x20},
	{0x04d7, 0x08},
	{0x04b8, 0x40},
	{0x04b9, 0x10},
	{0x04c8, 0x20},
	{0x04c9, 0x20},
	{0x04d8, 0x20},
	{0x04d9, 0x08},
	{0x04ba, 0x40},
	{0x04bb, 0x10},
	{0x04ca, 0x20},
	{0x04cb, 0x20},
	{0x04da, 0x20},
	{0x04db, 0x08},
	{0x04bc, 0x40},
	{0x04bd, 0x10},
	{0x04cc, 0x20},
	{0x04cd, 0x20},
	{0x04dc, 0x20},
	{0x04dd, 0x08},
	{0x04be, 0x50},
	{0x04bf, 0x10},
	{0x04ce, 0x20},
	{0x04cf, 0x20},
	{0x04de, 0x20},
	{0x04df, 0x08},
	{0x0704, 0x07},
	{0x0715, 0x04},
	{0x0716, 0xb0},
	{0x0718, 0xd0},
	{0x071b, 0x00},
	{0x071c, 0x40},
	{0x071d, 0x00},
	{0x071e, 0x40},
	{0x031f, 0x02},
	{0x031f, 0x00},
	{0x0a67, 0x80},
	{0x0a51, 0x41},
	{0x0a52, 0x41},
	{0x0a4e, 0x0c},
	{0x0a4f, 0x0c},
	{0x0a54, 0x36},
	{0x0a55, 0x36},
	{0x0a9f, 0x17},
	{0x0a9e, 0x10},
	{0x0aa1, 0x10},
	{0x0a53, 0x00},
	{0x05be, 0x00},
	{0x05a9, 0x01},
	{0x0028, 0x0a},
	{0x0029, 0x08},
	{0x002a, 0x05},
	{0x002b, 0xa8},
	{0x0022, 0x00},
	{0x0023, 0x00},
	{0x0024, 0x00},
	{0x0025, 0x00},
	{0x0a70, 0x03},
	{0x0a71, 0x02},
	{0x0a73, 0x60},
	{0x0a82, 0x01},
	{0x0a83, 0x10},
	{0x0a5a, 0x80},
	{0x0313, 0x80},
	{REG_DLY, 0x14},  /* sleep 20ms */
	{0x05be, 0x01},
	{0x0080, 0x02},
	{0x0021, 0x40},
	{0x0020, 0x8c},
	{0x0202, 0x01},
	{0x0203, 0x00},
	{0x02aa, 0x00},
	{0x02ab, 0x00},
	{0x0181, 0x30},
	{0x0185, 0x08},
	{0x0111, 0x2b},
	{0x0180, 0x46},
	{0x02ce, 0x45},
	{0x0100, 0x09},
	{0x0106, 0x38},
	{0x010d, 0x0c},
	{0x010e, 0x80},
	{0x0112, 0x01},
	{0x0114, 0x01},
	{0x0115, 0x10},
	{0x0125, 0x20},
	{0x0124, 0x02},
	{0x0122, 0x0c},
	{0x0123, 0x30},
	{0x0126, 0x0d},
	{0x0121, 0x18},
	{0x0129, 0x0c},
	{0x012a, 0x18},
	{0x012b, 0x0d},
	{0x03fe, 0x00},
};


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
	data_type explow, exphigh;
	struct sensor_info *info = to_state(sd);
	int tmp_exp_val = exp_val / 16;

	if (tmp_exp_val < 1)
		tmp_exp_val = 1;

	exphigh = (unsigned char)((tmp_exp_val >> 8) & 0x3f);
	explow = (unsigned char)(tmp_exp_val & 0xff);

	sensor_write(sd, 0x0202, exphigh);
	sensor_write(sd, 0x0203, explow);
	sensor_dbg("sensor_set_exp = %d (ISP) -> %d (Sensor) line Done!\n", exp_val, tmp_exp_val);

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
	if (gain_val > 2334)
		gain_val = 2334;


	for (i = 0; i < GAIN_TABLE_SIZE; i++) {
		if ((gc4683_gain_level_table[i] <= gain_val) &&
		    (gain_val < gc4683_gain_level_table[i + 1]))
			break;
	}
	if (i >= GAIN_TABLE_SIZE)
		i = GAIN_TABLE_SIZE - 1;

	tol_dig_gain = ((unsigned int)gain_val * 1024) / gc4683_gain_level_table[i];
	if (tol_dig_gain > 0x3fff)
		tol_dig_gain = 0x3fff;

	sensor_write(sd, 0x02aa, gc4683_gain_reg_table[i][0]);
	sensor_write(sd, 0x02ab, gc4683_gain_reg_table[i][1]);
	sensor_write(sd, 0x02a9, gc4683_gain_reg_table[i][2]);

	sensor_write(sd, 0x14ac, gc4683_gain_reg_table[i][3]);
	sensor_write(sd, 0x1476, gc4683_gain_reg_table[i][4]);
	sensor_write(sd, 0x1467, gc4683_gain_reg_table[i][5]);
	sensor_write(sd, 0x1468, gc4683_gain_reg_table[i][6]);
	sensor_write(sd, 0x00a8, gc4683_gain_reg_table[i][7]);
	sensor_write(sd, 0x00a9, gc4683_gain_reg_table[i][8]);

	sensor_write(sd, 0x0064, (tol_dig_gain >> 8) & 0x3f);
	sensor_write(sd, 0x0065, tol_dig_gain & 0xff);

	sensor_dbg("sensor_set_gain = %d, level = %d, dig_gain = 0x%x\n",
		   gain_val, i, tol_dig_gain);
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

	if (gain_val < 16)
		gain_val = 16;
	if (exp_val > 0xfffff)
		exp_val = 0xfffff;
	if (!fps_change_flag) {
		shutter = exp_val >> 4;
		if (shutter > (gc4683_sensor_vts - 8)) {
			frame_length = shutter + 8;
		} else {
			frame_length = gc4683_sensor_vts;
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

	gc4683_sensor_vts = wsize->pclk / fps->fps / wsize->hts;
	fps_change_flag = 1;

	sensor_dbg("gc4683_sensor_vts: %d.\n", gc4683_sensor_vts);
	return 0;
}


static int sensor_get_fmt_mbus_core(struct v4l2_subdev *sd, int *code)
{
	struct sensor_info *info = to_state(sd);
	*code = info->fmt->mbus_code;
	return 0;
}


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

	if (enable) {
		set_value = (get_value & 0xfc) | 0x02;
	} else {
		set_value = get_value & 0xfd;
	}

	sensor_write(sd, 0x022c, set_value);

	do {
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

	if (enable) {

		set_value = (get_value & 0xfc) | 0x01;
	} else {

		set_value = get_value & 0xfe;
	}

	sensor_write(sd, 0x022c, set_value);

	do {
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

		vin_gpio_write(sd, RESET, CSI_GPIO_LOW);
		vin_gpio_write(sd, PWDN, CSI_GPIO_LOW);

		vin_set_pmu_channel(sd, IOVDD, ON);
		usleep_range(1000, 2000);
		vin_set_pmu_channel(sd, DVDD, ON);
		usleep_range(1000, 2000);
		vin_set_pmu_channel(sd, AVDD, ON);
		usleep_range(5000, 10000);

		vin_set_mclk(sd, ON);
		vin_set_mclk_freq(sd, MCLK);
		usleep_range(10000, 20000);

		vin_gpio_write(sd, RESET, CSI_GPIO_HIGH);
		usleep_range(5000, 10000);

		vin_gpio_write(sd, PWDN, CSI_GPIO_HIGH);
		usleep_range(5000, 10000);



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
		.hts = 3110,  //hb=550,hts=2560+550
		.vts = 3200,
		.pclk = 298560000,
		.mipi_bps = 2944000000,
		.fps_fixed = 30,
		.bin_factor = 1,
		.intg_min = 1 << 4,
		.intg_max = (3200 - 8) << 4,
		.gain_min = 1 << 4,
		.gain_max = 2334,
		.regs = sensor_2560x1440p30_regs,
		.regs_size = ARRAY_SIZE(sensor_2560x1440p30_regs),
		.set_size = NULL,
	},
	{
		.width = 2560,
		.height = 1440,
		.hoffset = 0,
		.voffset = 0,
		.hts = 3110,  //hb=550,hts=2560+550
		.vts = 3840,
		.pclk = 298560000,
		.mipi_bps = 2944000000,
		.fps_fixed = 30,
		.bin_factor = 1,
		.intg_min = 1 << 4,
		.intg_max = (3840 - 8) << 4,
		.gain_min = 1 << 4,
		.gain_max = 2334,
		.regs = sensor_2560x1440p25_regs,
		.regs_size = ARRAY_SIZE(sensor_2560x1440p25_regs),
		.set_size = NULL,
	},

	{
		.width = 2560,
		.height = 1440,
		.hoffset = 0,
		.voffset = 0,
		.hts = 3110,  //hb=550,hts=2560+550
		.vts = 4800,
		.pclk = 298560000,
		.mipi_bps = 2944000000,
		.fps_fixed = 20,
		.bin_factor = 1,
		.intg_min = 1 << 4,
		.intg_max = (4800 - 8) << 4,
		.gain_min = 1 << 4,
		.gain_max = 2334,
		.regs = sensor_2560x1440p20_regs,
		.regs_size = ARRAY_SIZE(sensor_2560x1440p20_regs),
		.set_size = NULL,
	},

};

#define N_FMTS ARRAY_SIZE(sensor_formats)
#define N_WIN_SIZES (ARRAY_SIZE(sensor_win_sizes))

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
	gc4683_sensor_vts = wsize->vts;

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
				 16, 2334, 1, 16);
	if (ctrl != NULL)
		ctrl->flags |= V4L2_CTRL_FLAG_VOLATILE;

	ctrl = v4l2_ctrl_new_std(handler, ops, V4L2_CID_EXPOSURE,
				 16, 524272, 1, 3200);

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
