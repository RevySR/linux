/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * A V4L2 driver for cv2003 cameras.
 *
 * Copyright (c) 2019 by Allwinnertech Co., Ltd.  http://www.allwinnertech.com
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

MODULE_AUTHOR("cvsens martin.shao@cvsens.com 20231108");
MODULE_DESCRIPTION("cvsens CV2003 sensor driver linear mode.");
MODULE_LICENSE("GPL");
MODULE_VERSION("1.0.2");

#if IS_ENABLED(CONFIG_SENSOR_CV2003_ONE_LANE_MIPI) /* one lane */
#define CV2003_1LANE_1920X1080_10FPS 1
#define CV2003_1LANE_1920X1080_12FPS 1 // act 12.5 fps
#define CV2003_1LANE_1920X1080_15FPS 1
#define CV2003_1LANE_1920X1080_20FPS 1
#endif

#define MCLK              (24000000)	/*(24*1000*1000)*/
#define V4L2_IDENT_SENSOR  0x2004

/*
 * Our nominal (default) frame rate.
 */
#define SENSOR_FRAME_RATE 30

/*
 * The CV2003 i2c address
 */
#define I2C_ADDR 0x6A

#define SENSOR_NUM 0x3
#define SENSOR_NAME "cv2003_mipi"
#define SENSOR_NAME_2 "cv2003_mipi_2"
#define SENSOR_NAME_3 "cv2003_mipi_3"

#define FRAME_LENGTH_30FPS 5000 //1250*4

/* ----------------------------------------------------------------------- */
static struct cci_driver cci_drv[] = {
	{
		.name = SENSOR_NAME,
		.addr_width = CCI_BITS_16,
		.data_width = CCI_BITS_8,
	},
	{
		.name = SENSOR_NAME_2,
		.addr_width = CCI_BITS_16,
		.data_width = CCI_BITS_8,
	},
	{
		.name = SENSOR_NAME_3,
		.addr_width = CCI_BITS_16,
		.data_width = CCI_BITS_8,
	}};

//#define CVSENS_DEBUG  //comment out this define when debug is finished!!

/*
 * The default register settings
 */

static struct regval_list sensor_default_regs[] = {
};


#if CV2003_1LANE_1920X1080_15FPS
#if IS_ENABLED(CONFIG_SENSOR_CV2003_SM_VSYNC_MODE)
static struct regval_list sensor_1920X1080p15_sm_vsync_regs[] = {
	{0x3020, 0xC0},
	{0x3021, 0x12},
	{0x3022, 0x00},
	{0x3024, 0x8A},
	{0x3025, 0x02},
	{0x3029, 0x00},
	{0x302A, 0x00},
	{0x3300, 0x03},
	{0x3401, 0x00},
	{0x3440, 0x01},
	{0x3442, 0x00},
	{0x3806, 0x00},
	{0x3908, 0x4E},
	{0x3909, 0x00},
	{0x3929, 0x01},
	{0x3158, 0x01},
	{0x3159, 0x01},
	{0x315A, 0x01},
	{0x315B, 0x01},
	{0x35B3, 0x10},
	{0x3148, 0x64},
	{0x3031, 0x00},
	{0x3118, 0x01},
	{0x3119, 0x06},
	{0x3670, 0x00},
	{0x3679, 0x02},
	{0x3330, 0x00},
	{0x334C, 0x00},
	{0x334E, 0x20},
	{0x301C, 0x00},
	{0x3030, 0x01},
	{0x3038, 0x04},
	{0x3039, 0x00},
	{0x303A, 0x80},
	{0x303B, 0x07},
	{0x3034, 0x04},
	{0x3035, 0x00},
	{0x3036, 0x38},
	{0x3037, 0x04},
	{0x320E, 0x02},
	{0x3804, 0x15},
	{0x35a1, 0x06},
	{0x35a8, 0x06},
	{0x35a9, 0x06},
	{0x35aa, 0x06},
	{0x35ab, 0x06},
	{0x35ac, 0x06},
	{0x35ad, 0x06},
	{0x35ae, 0x07},
	{0x35af, 0x07},
	{0x3141, 0x11},
};
#else
#if !IS_ENABLED(CONFIG_SENSOR_CV2003_ONE_LANE_RAW8_MIPI)
static struct regval_list sensor_1lane10bit_1080P15_regs[] = {
	{0x3020, 0xc0},
	{0x3021, 0x12},
	{0x3022, 0x00},
	{0x3024, 0x8A},
	{0x3025, 0x02},
	{0x3029, 0x00},
	{0x302A, 0x00},
	{0x3300, 0x03},
	{0x3401, 0x00},
	{0x3440, 0x01},
	{0x3442, 0x00},
	{0x3806, 0x00},
	{0x3908, 0x4E},
	{0x3909, 0x00},
	{0x3929, 0x01},
	{0x3158, 0x01},
	{0x3159, 0x01},
	{0x315A, 0x01},
	{0x315B, 0x01},
	{0x35B3, 0x10},
	{0x3148, 0x64},
	{0x3031, 0x00},
	{0x3118, 0x01},
	{0x3119, 0x06},
	{0x3670, 0x00},
	{0x3679, 0x02},
	{0x3330, 0x00},
	{0x334C, 0x00},
	{0x334E, 0x20},
	{0x301C, 0x00},
	{0x3030, 0x01},
	{0x3038, 0x04},
	{0x3039, 0x00},
	{0x303A, 0x80},
	{0x303B, 0x07},
	{0x3034, 0x04},
	{0x3035, 0x00},
	{0x3036, 0x38},
	{0x3037, 0x04},
	{0x320E, 0x02},
	{0x3804, 0x15},
	{0x35a1, 0x06},
	{0x35a8, 0x06},
	{0x35a9, 0x06},
	{0x35aa, 0x06},
	{0x35ab, 0x06},
	{0x35ac, 0x06},
	{0x35ad, 0x06},
	{0x35ae, 0x07},
	{0x35af, 0x07},
	{0x3141, 0x01},
	{0x3400, 0x11},
	/*{0x3420, 0x37},
	{0x3422, 0x9f},
	{0x3424, 0x47},
	{0x3426, 0x67},
	{0x3428, 0x37}*/
	//{0x3000, 0x00},
};
#endif
#endif
#endif
#if CV2003_1LANE_1920X1080_12FPS
#if IS_ENABLED(CONFIG_SENSOR_CV2003_SM_VSYNC_MODE)
static struct regval_list sensor_1920X1080p12_sm_vsync_regs[] = {
	{0x3020, 0x70},
	{0x3021, 0x17},
	{0x3022, 0x00},
	{0x3024, 0x8A},
	{0x3025, 0x02},
	{0x3029, 0x00},
	{0x302A, 0x00},
	{0x3300, 0x03},
	{0x3401, 0x00},
	{0x3440, 0x01},
	{0x3442, 0x00},
	{0x3806, 0x00},
	{0x3908, 0x4E},
	{0x3909, 0x00},
	{0x3929, 0x01},
	{0x3158, 0x01},
	{0x3159, 0x01},
	{0x315A, 0x01},
	{0x315B, 0x01},
	{0x35B3, 0x10},
	{0x3148, 0x64},
	{0x3031, 0x00},
	{0x3118, 0x01},
	{0x3119, 0x06},
	{0x3670, 0x00},
	{0x3679, 0x02},
	{0x3330, 0x00},
	{0x334C, 0x00},
	{0x334E, 0x20},
	{0x301C, 0x00},
	{0x3030, 0x01},
	{0x3038, 0x04},
	{0x3039, 0x00},
	{0x303A, 0x80},
	{0x303B, 0x07},
	{0x3034, 0x04},
	{0x3035, 0x00},
	{0x3036, 0x38},
	{0x3037, 0x04},
	{0x320E, 0x02},
	{0x3804, 0x15},
	{0x35a1, 0x06},
	{0x35a8, 0x06},
	{0x35a9, 0x06},
	{0x35aa, 0x06},
	{0x35ab, 0x06},
	{0x35ac, 0x06},
	{0x35ad, 0x06},
	{0x35ae, 0x07},
	{0x35af, 0x07},
	{0x3141, 0x11},
};
#else
static struct regval_list sensor_1lane10bit_1080P12_regs[] = {
	{0x3020, 0x80},
	{0x3021, 0x16},
	{0x3022, 0x00},
	{0x3024, 0x8A},
	{0x3025, 0x02},
	{0x3029, 0x00},
	{0x302A, 0x00},
	{0x3300, 0x03},
	{0x3401, 0x00},
	{0x3440, 0x01},
	{0x3442, 0x00},
	{0x3806, 0x00},
	{0x3908, 0x4E},
	{0x3909, 0x00},
	{0x3929, 0x01},
	{0x3158, 0x01},
	{0x3159, 0x01},
	{0x315A, 0x01},
	{0x315B, 0x01},
	{0x35B3, 0x10},
	{0x3148, 0x64},
	{0x3031, 0x00},
	{0x3118, 0x01},
	{0x3119, 0x06},
	{0x3670, 0x00},
	{0x3679, 0x02},
	{0x3330, 0x00},
	{0x334C, 0x00},
	{0x334E, 0x20},
	{0x301C, 0x00},
	{0x3030, 0x01},
	{0x3038, 0x04},
	{0x3039, 0x00},
	{0x303A, 0x80},
	{0x303B, 0x07},
	{0x3034, 0x04},
	{0x3035, 0x00},
	{0x3036, 0x38},
	{0x3037, 0x04},
	{0x320E, 0x02},
	{0x3804, 0x15},
	{0x35a1, 0x06},
	{0x35a8, 0x06},
	{0x35a9, 0x06},
	{0x35aa, 0x06},
	{0x35ab, 0x06},
	{0x35ac, 0x06},
	{0x35ad, 0x06},
	{0x35ae, 0x07},
	{0x35af, 0x07},
	{0x3141, 0x01},
	{0x3400, 0x11},
	/*{0x3420, 0x37},
	{0x3422, 0x9f},
	{0x3424, 0x47},
	{0x3426, 0x67},
	{0x3428, 0x37}*/
	//{0x3000, 0x00},
};
#endif
#endif
#if CV2003_1LANE_1920X1080_10FPS
#if IS_ENABLED(CONFIG_SENSOR_CV2003_SM_VSYNC_MODE)
static struct regval_list sensor_1920X1080p10_sm_vsync_regs[] = {
	{0x3020, 0x20},
	{0x3021, 0x1C},
	{0x3022, 0x00},
	{0x3024, 0x8A},
	{0x3025, 0x02},
	{0x3029, 0x00},
	{0x302A, 0x00},
	{0x3300, 0x03},
	{0x3401, 0x00},
	{0x3440, 0x01},
	{0x3442, 0x00},
	{0x3806, 0x00},
	{0x3908, 0x4E},
	{0x3909, 0x00},
	{0x3929, 0x01},
	{0x3158, 0x01},
	{0x3159, 0x01},
	{0x315A, 0x01},
	{0x315B, 0x01},
	{0x35B3, 0x10},
	{0x3148, 0x64},
	{0x3031, 0x00},
	{0x3118, 0x01},
	{0x3119, 0x06},
	{0x3670, 0x00},
	{0x3679, 0x02},
	{0x3330, 0x00},
	{0x334C, 0x00},
	{0x334E, 0x20},
	{0x301C, 0x00},
	{0x3030, 0x01},
	{0x3038, 0x04},
	{0x3039, 0x00},
	{0x303A, 0x80},
	{0x303B, 0x07},
	{0x3034, 0x04},
	{0x3035, 0x00},
	{0x3036, 0x38},
	{0x3037, 0x04},
	{0x320E, 0x02},
	{0x3804, 0x15},
	{0x35a1, 0x06},
	{0x35a8, 0x06},
	{0x35a9, 0x06},
	{0x35aa, 0x06},
	{0x35ab, 0x06},
	{0x35ac, 0x06},
	{0x35ad, 0x06},
	{0x35ae, 0x07},
	{0x35af, 0x07},
	{0x3141, 0x11},
};
#else
static struct regval_list sensor_1lane10bit_1080P10_regs[] = {
	{0x3020, 0x20},
	{0x3021, 0x1C},
	{0x3022, 0x00},
	{0x3024, 0x8A},
	{0x3025, 0x02},
	{0x3029, 0x00},
	{0x302A, 0x00},
	{0x3300, 0x03},
	{0x3401, 0x00},
	{0x3440, 0x01},
	{0x3442, 0x00},
	{0x3806, 0x00},
	{0x3908, 0x4E},
	{0x3909, 0x00},
	{0x3929, 0x01},
	{0x3158, 0x01},
	{0x3159, 0x01},
	{0x315A, 0x01},
	{0x315B, 0x01},
	{0x35B3, 0x10},
	{0x3148, 0x64},
	{0x3031, 0x00},
	{0x3118, 0x01},
	{0x3119, 0x06},
	{0x3670, 0x00},
	{0x3679, 0x02},
	{0x3330, 0x00},
	{0x334C, 0x00},
	{0x334E, 0x20},
	{0x301C, 0x00},
	{0x3030, 0x01},
	{0x3038, 0x04},
	{0x3039, 0x00},
	{0x303A, 0x80},
	{0x303B, 0x07},
	{0x3034, 0x04},
	{0x3035, 0x00},
	{0x3036, 0x38},
	{0x3037, 0x04},
	{0x320E, 0x02},
	{0x3804, 0x15},
	{0x35a1, 0x06},
	{0x35a8, 0x06},
	{0x35a9, 0x06},
	{0x35aa, 0x06},
	{0x35ab, 0x06},
	{0x35ac, 0x06},
	{0x35ad, 0x06},
	{0x35ae, 0x07},
	{0x35af, 0x07},
	{0x3141, 0x01},
	{0x3400, 0x11},
	/*{0x3420, 0x37},
	{0x3422, 0x9f},
	{0x3424, 0x47},
	{0x3426, 0x67},
	{0x3428, 0x37}*/
	//{0x3000, 0x00},
};
#endif
#endif
static struct regval_list sensor_1lane10bit_1080P20_regs[] = {
	{0x3020, 0xc0},
	{0x3021, 0x12},
	{0x3022, 0x00},
	{0x3024, 0x6A},
	{0x3025, 0x02},
	{0x3029, 0x00},
	{0x302A, 0x00},
	{0x3300, 0x03},
	{0x3401, 0x00},
	{0x3440, 0x01},
	{0x3442, 0x00},
	{0x3806, 0x00},
	{0x3908, 0x63},
	{0x3909, 0x00},
	{0x3929, 0x01},
	{0x3158, 0x01},
	{0x3159, 0x01},
	{0x315A, 0x01},
	{0x315B, 0x01},
	{0x35B3, 0x10},
	{0x3148, 0x64},
	{0x3031, 0x00},
	{0x3118, 0x01},
	{0x3119, 0x06},
	{0x3670, 0x00},
	{0x3679, 0x02},
	{0x3330, 0x00},
	{0x334C, 0x00},
	{0x334E, 0x20},
	{0x301C, 0x00},
	{0x3030, 0x01},
	{0x3038, 0x04},
	{0x3039, 0x00},
	{0x303A, 0x80},
	{0x303B, 0x07},
	{0x3034, 0x04},
	{0x3035, 0x00},
	{0x3036, 0x38},
	{0x3037, 0x04},
	{0x320E, 0x02},
	{0x3804, 0x15},
	{0x35a1, 0x06},
	{0x35a8, 0x06},
	{0x35a9, 0x06},
	{0x35aa, 0x06},
	{0x35ab, 0x06},
	{0x35ac, 0x06},
	{0x35ad, 0x06},
	{0x35ae, 0x07},
	{0x35af, 0x07},
	{0x3141, 0x01},
	{0x3400, 0x11},
	{0x3418, 0x97},
	{0x3419, 0x00},
	{0x341A, 0x4F},
	{0x341B, 0x00},
	{0x341C, 0x4F},
	{0x341D, 0x00},
	{0x341E, 0x4F},
	{0x341F, 0x01},
	{0x3420, 0x4F},
	{0x3421, 0x00},
	{0x3422, 0x97},
	{0x3423, 0x00},
	{0x3424, 0x4F},
	{0x3425, 0x00},
	{0x3426, 0x7F},
	{0x3427, 0x00},
	{0x3428, 0x3F},
	{0x3429, 0x00},
	{0x3460, 0x03},//mipi hs drv max
	{0x3440, 0x01},
	/*{0x3420, 0x37},
	{0x3422, 0x9f},
	{0x3424, 0x47},
	{0x3426, 0x67},
	{0x3428, 0x37}*/
	//{0x3000, 0x00},
};

#if IS_ENABLED(CONFIG_SENSOR_CV2003_ONE_LANE_RAW8_MIPI)
static struct regval_list sensor_1lane8bit_1080P15_regs[] = {
	{0x3020, 0xc0},
	{0x3021, 0x12},
	{0x3022, 0x00},
	{0x3024, 0x2C},
	{0x3025, 0x03},
	{0x3029, 0x00},
	{0x302A, 0x01},
	{0x3300, 0x02},
	{0x3401, 0x00},
	{0x3440, 0x01},
	{0x3442, 0x00},
	{0x3486, 0x2A},
	{0x3806, 0x00},
	{0x3908, 0x4E},
	{0x3909, 0x00},
	{0x3929, 0x01},
	{0x3158, 0x01},
	{0x3159, 0x01},
	{0x315A, 0x01},
	{0x315B, 0x01},
	{0x35B3, 0x10},
	{0x3148, 0x64},
	{0x3031, 0x00},
	{0x3118, 0x01},
	{0x3119, 0x06},
	{0x3670, 0x00},
	{0x3679, 0x02},
	{0x3330, 0x00},
	{0x334C, 0x00},
	{0x334E, 0x20},
	{0x301C, 0x00},
	{0x3030, 0x01},
	{0x3038, 0x04},
	{0x3039, 0x00},
	{0x303A, 0x80},
	{0x303B, 0x07},
	{0x3034, 0x04},
	{0x3035, 0x00},
	{0x3036, 0x38},
	{0x3037, 0x04},
	{0x320E, 0x02},
	{0x3804, 0x15},
	{0x35a1, 0x06},
	{0x35a8, 0x06},
	{0x35a9, 0x06},
	{0x35aa, 0x06},
	{0x35ab, 0x06},
	{0x35ac, 0x06},
	{0x35ad, 0x06},
	{0x35ae, 0x07},
	{0x35af, 0x07},
	{0x3141, 0x01},
	{0x3400, 0x11},
	/*{0x3420, 0x37},
	{0x3422, 0x9f},
	{0x3424, 0x47},
	{0x3426, 0x67},
	{0x3428, 0x37}*/
	//{0x3000, 0x00},
};
#endif

#if !IS_ENABLED(CONFIG_SENSOR_CV2003_ONE_LANE_MIPI)
//cv2003 2lane 10bit 1080P30 //shaokc this is 25fps. need change to 30fps.!!
static struct regval_list sensor_2lane10bit_1080P30_regs[] = {
	{0x3029, 0x00},
	{0x302A, 0x00},
	{0x3300, 0x01},
	{0x3401, 0x01},
	{0x3440, 0x03},
	{0x3442, 0x00},
	{0x3806, 0x01},

	{0x3158, 0x01},
	{0x3159, 0x01},
	{0x315A, 0x01},
	{0x315B, 0x01},

	{0x35B3, 0x10},
	{0x3148, 0x64},
	//{0x3031, 0x01},
	//{0x3118, 0x01},
	//{0x3119, 0x06},

	{0x3670, 0x00},
	{0x3679, 0x02},

	{0x3330, 0x00},
	{0x320e, 0x02},
	//0x334C,0x03,
	//0x334E,0x20,
	{0x3804, 0x15},

	//0x3228, 0x02,
	//0x320A, 0x01,
	//0x3210, 0x08,

	{0x35a1, 0x06},
	{0x35a8, 0x06},
	{0x35a9, 0x06},
	{0x35aa, 0x06},
	{0x35ab, 0x06},
	{0x35ac, 0x06},
	{0x35ad, 0x06},
	{0x35ae, 0x07},
	{0x3141, 0x01},//SPLIT_GAIN_EN
	//mode name: 2M25_30
	//resolution: 1920_1080
	{0x3030, 0x01},
	{0x3038, 0x04},
	{0x3039, 0x00},
	{0x303A, 0x80},
	{0x303B, 0x07},
	{0x3034, 0x04},
	{0x3035, 0x00},
	{0x3036, 0x38},
	{0x3037, 0x04},

	//HDR Related
	{0x305C, 0x2A},//HDR_RDS1
	{0x305D, 0x02},
	{0x3020, 0x88},//FRAME_LENGTH
	{0x3021, 0x13},
	{0x3048, 0x34},//SHUTTER0
	{0x3049, 0x02},
	{0x3024, 0x70},//LINE_LENGTH
	{0x3025, 0x02},
	{0x3908, 0x4E}, //PLL.
	{0x390A, 0x02}, //PLL.

	//{0x3000, 0x00},
};
#endif

#if IS_ENABLED(CONFIG_SENSOR_CV2003_SM_VSYNC_MODE)
static struct regval_list sensor_master_1080p_mode_regs[] = {
	//Vsync->Sensor1&2 Vsync
	{0x306C, 0x00},//
	{0x3c54, 0x87},
	{0x3c56, 0x87},
	//{0x3780,0xfe},//delay
	//{0x3C58,0x08},
#if !IS_ENABLED(CONFIG_SENSOR_CV2003_STREAMON_TOGETHER)
	{0x3000, 0x00},
#endif
};

static struct regval_list sensor_slave_1080p_mode_regs[] = {
	{0x3001, 0x01},
	{0x306D, 0x03},//VSYNC In
	{0x3078, 0x00},//H-active
	{0x3780, 0x85},
	{0x3C58, 0x85},
#if !IS_ENABLED(CONFIG_SENSOR_CV2003_STREAMON_TOGETHER)
	{0x3000, 0x00},
#endif
};

static struct regval_list sensor_slave2_1080p_mode_regs[] = {
	{0x3001, 0x01},
	{0x306D, 0x03},//VSYNC In
	{0x3078, 0x00},//H-active
	{0x3780, 0xfe},
	{0x3C58, 0xfe},
#if !IS_ENABLED(CONFIG_SENSOR_CV2003_STREAMON_TOGETHER)
	{0x3000, 0x00},
#endif
};
#endif

/*
 * Here we'll try to encapsulate the changes for just the output
 * video format.
 *
 */
static struct regval_list sensor_fmt_raw[] = {


};

#if IS_ENABLED(CONFIG_SENSOR_CV2003_VSYNC_MODE)
static struct regval_list sensor_master_mode_regs[] = {
	//{0x306c, 0x00},
	//{0x3c54, 0x87},
	//{0x3c56, 0x87},
	//{0x3780, 0x80},
};

static struct regval_list sensor_slave_mode_regs[] = {
	{0x3001, 0x01},
	{0x306d, 0x03},
	{0x3078, 0x04},
};
#endif


static data_type sensor_flip_status;
static int sensor_s_hflip(struct v4l2_subdev *sd, int enable)
{
	data_type get_value;
	data_type set_value;

	if (!(enable == 0 || enable == 1))
		return -1;

	sensor_read(sd, 0x3028, &get_value);
	sensor_print("0x3028 = 0x%x\n", get_value);
	if (enable)
		set_value = get_value | 0x01;
	else
		set_value = get_value & 0xfe;

	sensor_write(sd, 0x3028, set_value);
	sensor_flip_status = set_value;

	return 0;
}

static int sensor_s_vflip(struct v4l2_subdev *sd, int enable)
{
	data_type get_value;
	data_type set_value;

	if (!(enable == 0 || enable == 1))
		return -1;

	sensor_read(sd, 0x3028, &get_value);
	sensor_print(" 0x3028 = 0x%x\n", get_value);
	if (enable)
		set_value = get_value | 0x02;
	else
		set_value = get_value & 0xfd;

	sensor_write(sd, 0x3028, set_value);
	sensor_flip_status = set_value;

	return 0;

}

static int sensor_g_flip(struct v4l2_subdev *sd, struct sensor_flip *flip)
{
#ifdef CONFIG_ENABLE_SENSOR_FLIP_OPTION
	if (sensor_flip_status & 0x01)
		flip->hflip = 1;
	else
		flip->hflip = 0;

	if (sensor_flip_status & 0x02)
		flip->vflip = 1;
	else
		flip->vflip = 0;
#else
	flip->hflip = 0;
	flip->vflip = 0;
#endif
	return 0;
}


static int sensor_g_fps(struct v4l2_subdev *sd, struct sensor_fps *fps)
{
	struct sensor_info *info = to_state(sd);
	struct sensor_win_size *wsize = info->current_wins;
	data_type frame_length = 0, act_vts = 0;

	sensor_read(sd, 0x3021, &frame_length);
	act_vts = frame_length << 8;
	sensor_read(sd, 0x3020, &frame_length);
	act_vts |= frame_length;
	fps->fps = wsize->pclk / (wsize->hts * act_vts);
	sensor_dbg("fps = %d\n", fps->fps);

	return 0;
}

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
	sensor_print("shaokc sensor_get_exposure = %d\n", info->exp);
	return 0;
}

static int frame_length;
//static int shutter_delay = 1;
//static int shutter_delay_cnt;
//static int fps_change_flag;


static int sensor_s_exp(struct v4l2_subdev *sd, unsigned int exp_val, unsigned int exp_short)
{
	// real_exposure_line * 2 = sensor_internal_exposure_line
	//exp_val = (real_exposure_line * 64) =  (sensor_internal_exposure_line * 32) = (frame_length - shutter0) * 32
	data_type shutter0_low, shutter0_mid, shutter0_high;
	int shutter0;
	struct sensor_info *info = to_state(sd);
	//return 0;

	shutter0 = frame_length - (exp_val >> 4);
	shutter0 = (shutter0 >> 1) << 1; //shutter0 need to be 2n.
	if (shutter0 < 8) {
	    shutter0 = 8;
	} else if (shutter0 > frame_length - 4) {
	    shutter0 = frame_length - 4;
	}

	shutter0_high = (unsigned char)((0x00f0000 & shutter0) >> 16);
	shutter0_mid =  (unsigned char)((0x000ff00 & shutter0) >> 8);
	shutter0_low =  (unsigned char)((0x00000ff & shutter0));
	sensor_write(sd, 0x3048, shutter0_low);
	sensor_write(sd, 0x3049, shutter0_mid);
	sensor_write(sd, 0x304a, shutter0_high);
#ifdef CVSENS_DEBUG
	sensor_print("shaokc sensor_set_exp = %d;wantted exposure line is : %d,    shutter0 reg is %d (hex is 0x%x)!\n", exp_val, exp_val >>4, shutter0, shutter0);
#endif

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

unsigned int Tab_SensorRegToGain[250] = {
	    64, 64, 64, 64, 65,
		65, 65, 65, 66, 66,
		66, 66, 67, 67, 67,
		67, 68, 68, 68, 69,
	    69, 69, 70, 70, 70,
	    70, 71, 71, 71, 72,
	    72, 72, 73, 73, 73,
	    74, 74, 74, 75, 75,
	    75, 76, 76, 76, 77,
	    77, 78, 78, 78, 79,
	    79, 79, 80, 80, 81,
	    81, 81, 82, 82, 83,
	    83, 84, 84, 84, 85,
	    85, 86, 86, 87, 87,
	    88, 88, 89, 89, 90,
	    90, 91, 91, 92, 92,
	    93, 93, 94, 94, 95,
	    95, 96, 96, 97, 98,
	    98, 99, 99, 100, 101,
	    101, 102, 103, 103, 104,
	    105, 105, 106, 107, 107,
	    108, 109, 109, 110, 111,
	    112, 113, 113, 114, 115,
	    116, 117, 117, 118, 119,
	    120, 121, 122, 123, 124,
	    125, 126, 126, 128, 129,
	    130, 131, 132, 133, 134,
	    135, 136, 137, 138, 140,
	    141, 142, 143, 144, 146,
	    147, 148, 150, 151, 153,
	    154, 156, 157, 159, 160,
	    162, 163, 165, 167, 168,
	    170, 172, 174, 176, 178,
	    180, 182, 184, 186, 188,
	    190, 192, 195, 197, 199,
	    202, 204, 207, 210, 212,
	    215, 218, 221, 224, 227,
	    230, 234, 237, 240, 244,
	    248, 252, 256, 260, 264,
	    268, 273, 277, 282, 287,
	    292, 297, 303, 309, 315,
	    321, 327, 334, 341, 348,
	    356, 364, 372, 380, 390,
	    399, 409, 420, 431, 442,
	    455, 468, 481, 496, 512,
	    528, 546, 564, 585, 606,
	    630, 655, 682, 712, 744,
	    780, 819, 862, 910, 963,
	    1024, 1092, 1170, 1260,
	    1365, 1489, 1638, 1820, 2048,
	    0XFFFF
};

static int clip_xyd(int gain)
{
	int ret_gain = 0;

	if  (gain < 64) {
		ret_gain = 64;
	} else if (gain > 1024) {
		ret_gain = 1024;
	} else {
		ret_gain = gain;
	}
	return ret_gain;
}

static int setSensorGain(struct v4l2_subdev *sd, int gain)
{

    // function parameter "gain" = sensor real gain * 64
    //
    //struct sensor_info *info = to_state(sd);
    int i;
    int Again;
    int dgain = 64;
    // m_gain =gain;
    for (i = 0; i < 250; i++) {
		if ((Tab_SensorRegToGain[i] <= gain) && (Tab_SensorRegToGain[i+1] >= gain)) {
				break;
			}
		}
    Again = i;
    //Dgain
    dgain = clip_xyd(gain>>5);
	//(Linear mode): Gain
    sensor_write(sd, 0x3154, Again);      //set Again
    sensor_write(sd, 0x314C, dgain&0xff); //set Dgain
    sensor_write(sd, 0x314D, dgain>>8);   //set Dgain

#ifdef CVSENS_DEBUG
    sensor_print("shaokc wanted gain: %d, Again: %d (hex is: 0x%x). Dgain: %d (hex is: 0x%x)\n", gain, Again, Again, dgain, dgain);
#endif

     return 0;
}

static int sensor_s_gain(struct v4l2_subdev *sd, int gain_val)
{
	struct sensor_info *info = to_state(sd);

	if (gain_val == info->gain) {
		return 0;
	}

	sensor_dbg("gain_val:%d\n", gain_val);
	setSensorGain(sd, gain_val * 4);

	info->gain = gain_val;

	return 0;
}

static int sensor_s_exp_gain(struct v4l2_subdev *sd,
			     struct sensor_exp_gain *exp_gain)
{
	int exp_val, gain_val, short_exp_val;
	struct sensor_info *info = to_state(sd);
	//int shutter = 0, frame_length = 0;

	exp_val = exp_gain->exp_val;
	short_exp_val = exp_gain->exp_mid_val;
	gain_val = exp_gain->gain_val;

	if (gain_val < (1 * 16)) {
		gain_val = 16;
	}

	if (exp_val > 0xfffff)
		exp_val = 0xfffff;

#if IS_ENABLED(CONFIG_SET_EXP_GAIN_DLAY)
	mutex_lock(&info->lock);
	info->exp_save = exp_val;
	info->gain_save = gain_val;
	info->short_exp_save = short_exp_val;
	info->set_expgain_flags = true;
	mutex_unlock(&info->lock);
#else
	if (info->exp != exp_val)
		sensor_s_exp(sd, exp_val, short_exp_val);
	if (info->gain != gain_val)
		sensor_s_gain(sd, gain_val);

	info->exp = exp_val;
	info->gain = gain_val;
#endif
	return 0;
}

static int sensor_s_exp_gain_delay(struct v4l2_subdev *sd)
{
#if IS_ENABLED(CONFIG_SET_EXP_GAIN_DLAY)
	struct sensor_info *info = to_state(sd);
	int exp_val, gain_val, short_exp_val;
	mutex_lock(&info->lock);
	if (info->set_expgain_flags) {
		info->set_expgain_flags = false;
	} else {
		mutex_unlock(&info->lock);
		return 0;
	}
	exp_val = info->exp_save;
	gain_val = info->gain_save;
	short_exp_val = info->short_exp_save;
	mutex_unlock(&info->lock);

	if (info->exp != exp_val)
		sensor_s_exp(sd, exp_val, short_exp_val);
	if (info->gain != gain_val)
		sensor_s_gain(sd, gain_val);

	info->exp = exp_val;
	info->gain = gain_val;
#endif
	return 0;
}

static int sensor_s_fps(struct v4l2_subdev *sd,
			struct sensor_fps *fps)
{
	struct sensor_info *info = to_state(sd);
	struct sensor_win_size *wsize = info->current_wins;
	int frame_length_high, frame_length_mid, frame_length_low;
	frame_length = wsize->pclk/fps->fps/wsize->hts;
	frame_length = (frame_length <<1) >>1; //frame_length need to be 2n

	frame_length_high = (unsigned char)((0x00f0000 & frame_length)) >> 16;
	frame_length_mid =  (unsigned char)((0x000ff00 & frame_length)) >> 8;
	frame_length_low =  (unsigned char)((0x00000ff & frame_length));
/*	sensor_write(sd, 0x3020, frame_length_low);
	sensor_write(sd, 0x3021, frame_length_mid);
	sensor_write(sd, 0x3022, frame_length_high);*/

	sensor_print("set_fps: frame_length: %d, fps: %d.\n", frame_length, fps->fps);
	return 0;
}

static int sensor_s_sw_stby(struct v4l2_subdev *sd, int on_off)
{
	int ret;
	data_type rdval;

	ret = sensor_read(sd, 0x3000, &rdval);
	if (ret != 0)
		return ret;

	if (on_off == STBY_ON)
		ret = sensor_write(sd, 0x3000, rdval & 0xfe);
	else
		ret = sensor_write(sd, 0x3000, rdval | 0x01);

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
		vin_gpio_set_status(sd, PWDN, 1);
		vin_gpio_set_status(sd, RESET, 1);
		vin_gpio_set_status(sd, POWER_EN, 1);
		vin_gpio_write(sd, RESET, CSI_GPIO_LOW);
		vin_gpio_write(sd, PWDN, CSI_GPIO_LOW);
		vin_gpio_write(sd, POWER_EN, CSI_GPIO_HIGH);
		vin_set_pmu_channel(sd, IOVDD, ON);
		usleep_range(10000, 12200);
		vin_set_pmu_channel(sd, DVDD, ON);
		vin_set_pmu_channel(sd, AVDD, ON);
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
//	if (strcmp(sd->name, cci_drv[0].name)) {//only v838 board
		vin_gpio_set_status(sd, PWDN, 1);
		vin_gpio_set_status(sd, RESET, 1);
		vin_gpio_write(sd, RESET, CSI_GPIO_LOW);
		vin_gpio_write(sd, PWDN, CSI_GPIO_LOW);
		vin_set_mclk(sd, OFF);
		vin_set_pmu_channel(sd, AVDD, OFF);
		vin_set_pmu_channel(sd, IOVDD, OFF);
		vin_set_pmu_channel(sd, DVDD, OFF);
		vin_gpio_write(sd, POWER_EN, CSI_GPIO_LOW);
		vin_gpio_set_status(sd, RESET, 0);
		vin_gpio_set_status(sd, PWDN, 0);
		vin_gpio_set_status(sd, POWER_EN, 0);
//	}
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
	unsigned int SENSOR_ID = 0;
	data_type rdval;
	int cnt = 0;

	sensor_read(sd, 0x3003, &rdval);
	SENSOR_ID |= (rdval << 8);
	sensor_read(sd, 0x3002, &rdval);
	SENSOR_ID |= (rdval);
	sensor_print("%s V4L2_IDENT_SENSOR = 0x%x\n", sd->name, SENSOR_ID);

	while ((SENSOR_ID != V4L2_IDENT_SENSOR) && (cnt < 5)) {
		sensor_read(sd, 0x3003, &rdval);
		SENSOR_ID |= (rdval << 8);
		sensor_read(sd, 0x3002, &rdval);
		SENSOR_ID |= (rdval);
		sensor_print("retry = %d, V4L2_IDENT_SENSOR = %x\n",
			cnt, SENSOR_ID);
		cnt++;
		}
	if (SENSOR_ID != V4L2_IDENT_SENSOR)
		return -ENODEV;

	return 0;
}

static int sensor_get_fmt_mbus_core(struct v4l2_subdev *sd, int *code)
{
	data_type value_0015;

	sensor_read(sd, 0x3028, &value_0015);
	switch (value_0015) {
	case 0x00:
		*code = MEDIA_BUS_FMT_SRGGB10_1X10;
		break;
	case 0x01:
		*code = MEDIA_BUS_FMT_SGRBG10_1X10;
		break;
	case 0x02:
		*code = MEDIA_BUS_FMT_SGBRG10_1X10;
		break;
	case 0x03:
		*code = MEDIA_BUS_FMT_SBGGR10_1X10;
		break;
	default:
		*code = MEDIA_BUS_FMT_SRGGB10_1X10;
		break;
	}

	return 0;
}

static int sensor_init(struct v4l2_subdev *sd, u32 val)
{
	int ret;
	struct sensor_info *info = to_state(sd);

	sensor_dbg("sensor_init\n");

	/*Make sure it is a target sensor */
	ret = sensor_detect(sd);
	if (ret) {
		sensor_err("chip found is not an target chip.\n");
		return ret;
	}

	info->focus_status = 0;
	info->low_speed = 0;
	info->width = HD1080_WIDTH;
	info->height = HD1080_HEIGHT;
	info->hflip = 0;
	info->vflip = 0;
	info->gain = 0;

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
				sizeof(struct sensor_win_size));
			ret = 0;
		} else {
			sensor_err("empty wins!\n");
			ret = -1;
		}
		break;
	case GET_COMBO_WDR_CFG:
		//sensor_g_combo_wdr_cfg(sd, (struct combo_wdr_cfg *)arg);
		break;
	case VIDIOC_VIN_SENSOR_GET_FPS:
		ret = sensor_g_fps(sd, (struct sensor_fps *)arg);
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
	case VIDIOC_VIN_SENSOR_GET_FLIP:
		sensor_g_flip(sd, (struct sensor_flip *)arg);
		break;
	case VIDIOC_VIN_GET_SENSOR_CODE:
		sensor_get_fmt_mbus_core(sd, (int *)arg);
		break;
	case SET_SENSOR_EXP_GAIN_DELAY:
		sensor_s_exp_gain_delay(sd);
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
#if IS_ENABLED(CONFIG_SENSOR_CV2003_ONE_LANE_RAW8_MIPI)
		.mbus_code = MEDIA_BUS_FMT_SRGGB8_1X8,
#else
		.mbus_code = MEDIA_BUS_FMT_SRGGB10_1X10,
#endif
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
#if IS_ENABLED(CONFIG_SENSOR_CV2003_ONE_LANE_MIPI)
#if IS_ENABLED(CONFIG_SENSOR_CV2003_SM_VSYNC_MODE)
#if CV2003_1LANE_1920X1080_15FPS
	{
	.width      = 1920,
	.height     = 1080,
	.hoffset    = 0,
	.voffset    = 0,
	.hts        = 650,
	.vts        = 4800,
	.pclk       = 46800000,
	.mipi_bps   = 864 * 1000 * 1000,
	.fps_fixed  = 15,
	.bin_factor = 1,
	.intg_min   = 2 << 4,
	.intg_max   = (4800 - 4) << 4,
	.gain_min   = 1 << 4,
	.gain_max   = 256 << 4,
	.regs       = sensor_1920X1080p15_sm_vsync_regs,
	.regs_size  = ARRAY_SIZE(sensor_1920X1080p15_sm_vsync_regs),
	.set_size   = NULL,
	},
#endif
#if CV2003_1LANE_1920X1080_12FPS
	{
	.width      = 1920,
	.height     = 1080,
	.hoffset    = 0,
	.voffset    = 0,
	.hts        = 650,
	.vts        = 6000, //4800
	.pclk       = 46800000,
	.mipi_bps   = 864 * 1000 * 1000,
	.fps_fixed  = 12,
	.bin_factor = 1,
	.intg_min   = 2 << 4,
	.intg_max   = (6000 - 4) << 4,
	.gain_min   = 1 << 4,
	.gain_max   = 256 << 4,
	.regs       = sensor_1920X1080p12_sm_vsync_regs,
	.regs_size  = ARRAY_SIZE(sensor_1920X1080p12_sm_vsync_regs),
	.set_size   = NULL,
	},
#endif
#if CV2003_1LANE_1920X1080_10FPS
	{
	.width      = 1920,
	.height     = 1080,
	.hoffset    = 0,
	.voffset    = 0,
	.hts        = 650,
	.vts        = 7200, //4800
	.pclk       = 46800000,
	.mipi_bps   = 864 * 1000 * 1000,
	.fps_fixed  = 10,
	.bin_factor = 1,
	.intg_min   = 2 << 4,
	.intg_max   = (7200 - 4) << 4,
	.gain_min   = 1 << 4,
	.gain_max   = 256 << 4,
	.regs       = sensor_1920X1080p10_sm_vsync_regs,
	.regs_size  = ARRAY_SIZE(sensor_1920X1080p10_sm_vsync_regs),
	.set_size   = NULL,
	},
#endif
#else
	/*1080P->72P@30fps_1lane linear*/
	{
	 .width = 1280,
	 .height = 720,
	 .hoffset = 0,
	 .voffset = 0,
	 .hts = 650,
	 .vts = 4800,
	 .pclk = 46800000,
	 .mipi_bps = 93600000,
	 .fps_fixed = 15,
	 .bin_factor = 1,
	 .intg_min = 1 << 4,
	 .intg_max = (4800 - 4) << 4,
	 .gain_min = 1 << 4,
	 .gain_max = 256 << 4,
#if IS_ENABLED(CONFIG_SENSOR_CV2003_ONE_LANE_RAW8_MIPI)
	 .regs = sensor_1lane8bit_1080P15_regs,
	 .regs_size = ARRAY_SIZE(sensor_1lane8bit_1080P15_regs),
#else
	.regs = sensor_1lane10bit_1080P15_regs,
	.regs_size = ARRAY_SIZE(sensor_1lane10bit_1080P15_regs),
#endif
	 .set_size = NULL,
	 },
#if CV2003_1LANE_1920X1080_15FPS
	 {
	 .width = 1920,
	 .height = 1080,
	 .hoffset = 0,
	 .voffset = 0,
	 .hts = 650,
	 .vts = 4800,
	 .pclk = 46800000,
	 .mipi_bps = 93600000,
	 .fps_fixed = 15,
	 .bin_factor = 1,
	 .intg_min = 1 << 4,
	 .intg_max = (4800 - 4) << 4,
	 .gain_min = 1 << 4,
	 .gain_max = 256 << 4,
#if IS_ENABLED(CONFIG_SENSOR_CV2003_ONE_LANE_RAW8_MIPI)
	 .regs = sensor_1lane8bit_1080P15_regs,
	 .regs_size = ARRAY_SIZE(sensor_1lane8bit_1080P15_regs),
#else
	.regs = sensor_1lane10bit_1080P15_regs,
	.regs_size = ARRAY_SIZE(sensor_1lane10bit_1080P15_regs),
#endif
	 .set_size = NULL,
	 },
#endif
#if CV2003_1LANE_1920X1080_12FPS
	 {
	 .width = 1920,
	 .height = 1080,
	 .hoffset = 0,
	 .voffset = 0,
	 .hts = 650,
	 .vts = 5760,
	 .pclk = 46800000,
	 .mipi_bps = 93600000,
	 .fps_fixed = 12, // act 12.5fps
	 .bin_factor = 1,
	 .intg_min = 1 << 4,
	 .intg_max = (5760 - 4) << 4,
	 .gain_min = 1 << 4,
	 .gain_max = 256 << 4,
	.regs = sensor_1lane10bit_1080P12_regs,
	.regs_size = ARRAY_SIZE(sensor_1lane10bit_1080P12_regs),
	 .set_size = NULL,
	 },
#endif
#if CV2003_1LANE_1920X1080_10FPS
	 {
	 .width = 1920,
	 .height = 1080,
	 .hoffset = 0,
	 .voffset = 0,
	 .hts = 650,
	 .vts = 7200,
	 .pclk = 46800000,
	 .mipi_bps = 93600000,
	 .fps_fixed = 10,
	 .bin_factor = 1,
	 .intg_min = 1 << 4,
	 .intg_max = (7200 - 4) << 4,
	 .gain_min = 1 << 4,
	 .gain_max = 256 << 4,
	.regs = sensor_1lane10bit_1080P10_regs,
	.regs_size = ARRAY_SIZE(sensor_1lane10bit_1080P10_regs),
	 .set_size = NULL,
	 },
#endif
#endif
	 {
	 .width = 1920,
	 .height = 1080,
	 .hoffset = 0,
	 .voffset = 0,
	 .hts = 618,
	 .vts = 4800,
	 .pclk = 46800000,
	 .mipi_bps = 118000000,
	 .fps_fixed = 20,
	 .bin_factor = 1,
	 .intg_min = 1 << 4,
	 .intg_max = (4800 - 4) << 4,
	 .gain_min = 1 << 4,
	 .gain_max = 256 << 4,
	.regs = sensor_1lane10bit_1080P20_regs,
	.regs_size = ARRAY_SIZE(sensor_1lane10bit_1080P20_regs),
	},
#else
	/*1080P@30fps_2lane linear*/
	{
	 .width = 1920,
	 .height = 1080,
	 .hoffset = 0,
	 .voffset = 0,
	 .hts = 624,
	 .vts = FRAME_LENGTH_30FPS,
	 .pclk = 24/2*78*1000000/10,
	 .mipi_bps = 24/2*78 * 1000 * 1000,
	 .fps_fixed = 30,
	 .bin_factor = 1,
	 .intg_min = 1 << 4,
	 .intg_max = (FRAME_LENGTH_30FPS - 4) << 4,
	 .gain_min = 1 << 4,
	 .gain_max = 256 << 4,
	 .regs = sensor_2lane10bit_1080P30_regs,
	 .regs_size = ARRAY_SIZE(sensor_2lane10bit_1080P30_regs),
	 .set_size = NULL,
	 },
#endif
};

#define N_WIN_SIZES (ARRAY_SIZE(sensor_win_sizes))

#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 0)
static int sensor_g_mbus_config(struct v4l2_subdev *sd, unsigned int pad,
				struct v4l2_mbus_config *cfg)
{
	struct sensor_info *info = to_state(sd);

	cfg->type = V4L2_MBUS_CSI2_DPHY;

#if IS_ENABLED(CONFIG_SENSOR_CV2003_ONE_LANE_MIPI)
#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 0)

	if (info->isp_wdr_mode == ISP_DOL_WDR_MODE)
		cfg->bus.mipi_csi2.num_data_lanes = 0 | V4L2_MBUS_CSI2_1_LANE | V4L2_MBUS_CSI2_CHANNEL_0 | V4L2_MBUS_CSI2_CHANNEL_1;
	else
		cfg->bus.mipi_csi2.num_data_lanes = 0 | V4L2_MBUS_CSI2_1_LANE | V4L2_MBUS_CSI2_CHANNEL_0;

#else
	if (info->isp_wdr_mode == ISP_DOL_WDR_MODE)
		cfg->flags = 0 | V4L2_MBUS_CSI2_1_LANE | V4L2_MBUS_CSI2_CHANNEL_0 | V4L2_MBUS_CSI2_CHANNEL_1;
	else
		cfg->flags = 0 | V4L2_MBUS_CSI2_1_LANE | V4L2_MBUS_CSI2_CHANNEL_0;
#endif
#else
#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 0)

	if (info->isp_wdr_mode == ISP_DOL_WDR_MODE)
		cfg->bus.mipi_csi2.num_data_lanes = 0 | V4L2_MBUS_CSI2_2_LANE | V4L2_MBUS_CSI2_CHANNEL_0 | V4L2_MBUS_CSI2_CHANNEL_1;
	else
		cfg->bus.mipi_csi2.num_data_lanes = 0 | V4L2_MBUS_CSI2_2_LANE | V4L2_MBUS_CSI2_CHANNEL_0;

#else
	if (info->isp_wdr_mode == ISP_DOL_WDR_MODE)
		cfg->flags = 0 | V4L2_MBUS_CSI2_2_LANE | V4L2_MBUS_CSI2_CHANNEL_0 | V4L2_MBUS_CSI2_CHANNEL_1;
	else
		cfg->flags = 0 | V4L2_MBUS_CSI2_2_LANE | V4L2_MBUS_CSI2_CHANNEL_0;
#endif
#endif
	return 0;
}
#elif LINUX_VERSION_CODE >= KERNEL_VERSION(5, 10, 0)
static int sensor_g_mbus_config(struct v4l2_subdev *sd, unsigned int pad,
				struct v4l2_mbus_config *cfg)
{
	struct sensor_info *info = to_state(sd);

	cfg->type  = V4L2_MBUS_CSI2_DPHY;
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

	cfg->type  = V4L2_MBUS_CSI2_DPHY;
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
		////return sensor_s_exp(sd, ctrl->val);
		return sensor_s_exp(sd, ctrl->val, ctrl->val/16);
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
	__maybe_unused struct v4l2_subdev *sd_temp;
	__maybe_unused struct sensor_info *info_temp;
	__maybe_unused unsigned int stream_count_sd_temp;
	__maybe_unused unsigned int stream_count_sd;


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
	frame_length = wsize->vts;

#if IS_ENABLED(CONFIG_SENSOR_CV2003_VSYNC_MODE)
		if (!strcmp(sd->name, cci_drv[0].name)) {
			sensor_print("%s work master \n", sd->name);
			sensor_write_array(sd, sensor_master_mode_regs, ARRAY_SIZE(sensor_master_mode_regs));
		} else if (!strcmp(sd->name, cci_drv[1].name)) {
			sensor_print("%s work slave \n", sd->name);
			sensor_write_array(sd, sensor_slave_mode_regs,  ARRAY_SIZE(sensor_slave_mode_regs));
		} else if (!strcmp(sd->name, cci_drv[2].name)) {
			sensor_print("%s work slave  \n", sd->name);
			sensor_write_array(sd, sensor_slave_mode_regs,  ARRAY_SIZE(sensor_slave_mode_regs));
		}
#endif

#if IS_ENABLED(CONFIG_SENSOR_CV2003_SM_VSYNC_MODE)
	if (!strcmp(sd->name, cci_drv[0].name) || !strcmp(sd->name, cci_drv[2].name)) {
		if (!strcmp(sd->name, cci_drv[0].name))
				sd_temp = cci_drv[2].sd;
		else if (!strcmp(sd->name, cci_drv[2].name))
				sd_temp = cci_drv[0].sd;

		info_temp = to_state(sd_temp);
		stream_count_sd = info->stream_count;
		stream_count_sd_temp = info_temp->stream_count;
		if (stream_count_sd_temp == 0 && stream_count_sd != 0) {
			sensor_print("%s  master  mode reg init. \n", sd->name);
			sensor_write_array(sd, sensor_master_1080p_mode_regs,  ARRAY_SIZE(sensor_master_1080p_mode_regs));
		} else if (stream_count_sd != 0) {
			sensor_print("%s  slave  mode2 reg init \n", sd->name);
			sensor_write_array(sd, sensor_slave2_1080p_mode_regs,  ARRAY_SIZE(sensor_slave2_1080p_mode_regs));
#if IS_ENABLED(CONFIG_SENSOR_CV2003_STREAMON_TOGETHER)
			sensor_write(sd, 0x3000, 0x00);
			sensor_print("%s slave  mode2 do_streamon_together\n", sd->name);
			if (cci_drv[1].sd != NULL) {
				sd_temp = cci_drv[1].sd;
				sensor_write(sd_temp, 0x3000, 0x00);
				sensor_print("%s slave mode do_streamon_together\n", sd_temp->name);
			}
			if (cci_drv[0].sd != NULL) {
				sd_temp = cci_drv[0].sd;
				sensor_write(sd_temp, 0x3000, 0x00);
				sensor_print("%s master mode do_streamon_together\n", sd_temp->name);
			}
#endif
		}
	} else {
		sensor_print("%s  slave  mode reg init.. \n", sd->name);
		sensor_write_array(sd, sensor_slave_1080p_mode_regs,  ARRAY_SIZE(sensor_slave_1080p_mode_regs));
	}
#else
		sensor_print("%s  normal reg init. \n", sd->name);
		data_type rdval;
		sensor_read(sd, 0x3460, &rdval);
		sensor_print("%s 0x3460 0x%x\n", sd->name, rdval);
		sensor_read(sd, 0x3440, &rdval);
		sensor_print("%s 0x3440 0x%x\n", sd->name, rdval);

		usleep_range(2000, 2100);
		sensor_write(sd, 0x3000, 0X0);
#endif

	sensor_print("s_fmt set width = %d, height = %d\n", wsize->width,
		     wsize->height);

	return 0;
}

static int sensor_s_stream(struct v4l2_subdev *sd, int enable)
{
	struct sensor_info *info = to_state(sd);

	sensor_print("%s on = %d, %d*%d %x\n", __func__, enable,
		     info->current_wins->width,
		     info->current_wins->height, info->fmt->mbus_code);

	if (!enable)
		return 0;

	return sensor_reg_init(info);
}

/* ----------------------------------------------------------------------- */
static const struct v4l2_ctrl_ops sensor_ctrl_ops = {
	.g_volatile_ctrl = sensor_g_ctrl,
	.s_ctrl = sensor_s_ctrl,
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


static int sensor_dev_id;
static int sensor_init_controls(struct v4l2_subdev *sd, const struct v4l2_ctrl_ops *ops)
{
	struct sensor_info *info = to_state(sd);
	struct v4l2_ctrl_handler *handler = &info->handler;
	struct v4l2_ctrl *ctrl;
	int ret = 0;

	v4l2_ctrl_handler_init(handler, 4);

	ctrl = v4l2_ctrl_new_std(handler, ops, V4L2_CID_GAIN, 1 * 1600,
				  256 * 1600, 1, 1 * 1600);

	if (ctrl != NULL)
		ctrl->flags |= V4L2_CTRL_FLAG_VOLATILE;

	ctrl = v4l2_ctrl_new_std(handler, ops, V4L2_CID_EXPOSURE, 1,
				  65536 * 16, 1, 1);
	if (ctrl != NULL)
		ctrl->flags |= V4L2_CTRL_FLAG_VOLATILE;

	v4l2_ctrl_new_std(handler, ops, V4L2_CID_HFLIP, 0, 1, 1, 0);
	v4l2_ctrl_new_std(handler, ops, V4L2_CID_VFLIP, 0, 1, 1, 0);

	if (handler->error) {
		ret = handler->error;
		v4l2_ctrl_handler_free(handler);
	}

	sd->ctrl_handler = handler;

	return ret;
}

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
	info->win_pt = &sensor_win_sizes[0]; //cv2003 1080P 1lane 30fps.
	info->fmt_num = N_FMTS;
	info->win_size_num = N_WIN_SIZES;
	info->sensor_field = V4L2_FIELD_NONE;
	info->combo_mode = CMB_TERMINAL_RES | CMB_PHYA_OFFSET3 | MIPI_NORMAL_MODE;
//	info->combo_mode = MIPI_NORMAL_MODE;
	//info->stream_seq = MIPI_BEFORE_SENSOR; //add@20230823.for mipi clock continue mode.
	info->stream_seq = MIPI_BEFORE_SENSOR; //add@20230823.for mipi clock continue mode.
	info->af_first_flag = 1;
	info->exp = 0;
	info->gain = 0;
	info->deskew = 3;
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

static const struct i2c_device_id sensor_id_3[] = {
	{SENSOR_NAME_3, 0},
	{}
};

MODULE_DEVICE_TABLE(i2c, sensor_id);
MODULE_DEVICE_TABLE(i2c, sensor_id_2);
MODULE_DEVICE_TABLE(i2c, sensor_id_3);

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
	}, {
		.driver = {
			   .owner = THIS_MODULE,
			   .name = SENSOR_NAME_3,
			   },
		.probe = sensor_probe,
		.remove = sensor_remove,
		.id_table = sensor_id_3,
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
