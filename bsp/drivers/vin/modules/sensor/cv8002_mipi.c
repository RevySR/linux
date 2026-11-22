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

MODULE_AUTHOR("myf");
MODULE_DESCRIPTION("A low-level driver for CV8002 sensors");
MODULE_LICENSE("GPL");

#define MCLK              (24000000)	/*(24*1000*1000)*/
#define V4L2_IDENT_SENSOR  0x8002

#define CV8002_2LANE_3840X2160_20FPS 0
#define CV8002_2LANE_3840X2160_15FPS 1

/*
 * Our nominal (default) frame rate.
 */
#define SENSOR_FRAME_RATE 15

/*
 * The CV8002 i2c address
 */
#define I2C_ADDR 0x6A

#define SENSOR_NUM 0x2
#define SENSOR_NAME "cv8002_mipi"
#define SENSOR_NAME_2 "cv8002_mipi_2"

/*
 * The default register settings
 */
static struct regval_list sensor_default_regs[] = {
};

#if CV8002_2LANE_3840X2160_20FPS
static struct regval_list sensor_2lane10bit_3840x2160p20_regs[] = {
	{0x301E, 0x00},
	{0x3020, 0x20}, // [15:0]  LINE_LENGTH         = 0220(dec:544)
	{0x3021, 0x02},
	{0x3014, 0x00},
	{0x3030, 0x00},
	{0x3034, 0x08}, // [11:0]  Y_DCROP_STA         = 008(dec:8)
	{0x3035, 0x00},
	{0x3036, 0x70}, // [11:0]  Y_DCROP_WIDTH       = 870(dec:2160)
	{0x3037, 0x08},
	{0x3038, 0x08}, // [11:0]  X_CROP_STA          = 008(dec:8)
	{0x3039, 0x00},
	{0x303A, 0x00}, // [11:0]  X_CROP_WIDTH        = F00(dec:3840)
	{0x303B, 0x0F},
	{0x305F, 0x02}, // [1:0]   MDPCK_DIV_MODE      = 2(dec:2)
	{0x3138, 0x00}, // [3:0]   ABLC_VSTA           = 0(dec:0)
	{0x3139, 0x07}, // [3:0]   ABLC_VWID           = 7(dec:7)
	{0x3150, 0x00}, // [3:0]   DBLC_VSTA           = 0(dec:0)
	{0x3151, 0x07}, // [3:0]   DBLC_VWID           = 7(dec:7)
	{0x327D, 0x00}, // [7:0]   ROI_DTCT_X_STA      = 00(dec:0)
	{0x327E, 0x00}, // [7:0]   ROI_DTCT_Y_STA      = 00(dec:0)
	{0x3280, 0x00}, // [10:0]  ROI_DTCT_X_UNIT_SIZE = 500(dec:1280)
	{0x3281, 0x05},
	{0x3282, 0xD0}, // [9:0]   ROI_DTCT_Y_UNIT_SIZE = 2D0(dec:720)
	{0x3283, 0x02},
	{0x3401, 0x01}, // [2:0]   MIPI_LANE_NUM       = 1(dec:1)
	{0x3418, 0xA7}, // [9:0]   TCLKPOST            = 0A7(dec:167)
	{0x3419, 0x00},
	{0x341A, 0x5F}, // [9:0]   TCLKPREPARE         = 05F(dec:95)
	{0x341B, 0x00},
	{0x341C, 0x5F}, // [9:0]   TCLKTRAIL           = 05F(dec:95)
	{0x341D, 0x00},
	{0x341E, 0x97}, // [9:0]   TCLKZERO            = 197(dec:407)
	{0x341F, 0x01},
	{0x3420, 0x5F}, // [9:0]   THSPREPARE          = 05F(dec:95)
	{0x3421, 0x00},
	{0x3422, 0xAF}, // [9:0]   THSZERO             = 0AF(dec:175)
	{0x3423, 0x00},
	{0x3424, 0x5F}, // [9:0]   THSTRAIL            = 05F(dec:95)
	{0x3425, 0x00},
	{0x3426, 0x9F}, // [9:0]   THSEXIT             = 09F(dec:159)
	{0x3427, 0x00},
	{0x3428, 0x4F}, // [9:0]   TLPX                = 04F(dec:79)
	{0x3429, 0x00},
	{0x3808, 0x6C}, // [7:0]   PLL_MUL_NUM_POST    = 78(dec:120)
	{0x3430, 0x03}, //Datalane0
	{0x3431, 0x02}, //Datalane0
	{0x3434, 0x05}, //Datalane1
	{0x3435, 0x04}, //Datalane1
	{0x342E, 0x07}, //Datalane2
	{0x342F, 0x06}, //Datalane2
	{0x3020, 0x58},//1AD width change
	{0x301C, 0x6a},//Vmax change   ----  vts 6250
	{0x301D, 0x18},
	{0x38A0, 0x66},//SH address change
	{0x38A1, 0x0A},//RD Box setting
	{0x38A2, 0x03},
	{0x38A3, 0x05},
	{0x38A8, 0xFF},
	{0x38A9, 0x00},
	{0x38AA, 0x00},
	{0x385A, 0x00},//VPI_TX set to2.45V, or improve shading
	{0x3031, 0x00}, //OB not output
	{0x3478, 0x00}, //EBD not output
	{0x3204, 0x40}, //black level 64
	{0x3109, 0x01},
	{0x3000, 0x00},
};
#endif

#if CV8002_2LANE_3840X2160_15FPS
static struct regval_list sensor_2lane10bit_3840x2160p15_regs[] = {
	// {0x300D, 0x01},	 // [0]     OSC_EXTCLK_SEL      = 1(dec:1)
	// {0x300E, 0x00},	 // [0]     AO_XSTB_DCO         = 0(dec:0)
	// {0x301E, 0x00},
	// {0x301C, 0xB8},	 // [19:0]  FRAME_LENGTH        = 024B8(dec:9400)
	// {0x301D, 0x24},
	{0x3020, 0xF4},	 // [15:0]  LINE_LENGTH         = 01F4(dec:500)
	{0x3021, 0x01},
	{0x3030, 0x01},	 // [0]     DCROP_MODE          = 1(dec:1)
	{0x3034, 0x04},	 // [11:0]  Y_DCROP_STA         = 004(dec:4)
	{0x3035, 0x00},
	{0x3036, 0x70},	 // [11:0]  Y_DCROP_WIDTH       = 870(dec:2160)
	{0x3037, 0x08},
	{0x3038, 0x04},	 // [11:0]  X_CROP_STA          = 004(dec:4)
	{0x3039, 0x00},
	{0x303A, 0x00},	 // [11:0]  X_CROP_WIDTH        = F00(dec:3840)
	{0x303B, 0x0F},
	{0x305F, 0x02},
	{0x3138, 0x00},
	{0x3139, 0x07},
	{0x3150, 0x00},
	{0x3151, 0x07},
	{0x327D, 0x00},
	{0x327E, 0x00},
	{0x3280, 0x80},
	{0x3281, 0x02},
	{0x3282, 0xD0},
	{0x3283, 0x02},
	{0x330C, 0x80},
	{0x330D, 0x01},
	{0x330E, 0x00},
	{0x330F, 0x0C},
	{0x3310, 0xD8},
	{0x3311, 0x00},
	{0x3312, 0xC6},
	{0x3313, 0x06},
	{0x337C, 0x80},
	{0x337D, 0x00},
	{0x337E, 0x70},
	{0x3380, 0x04},
	{0x3381, 0x00},
	{0x3382, 0x78},
	{0x3401, 0x01},
	{0x3418, 0xA7},
	{0x3419, 0x00},
	{0x341A, 0x5F},
	{0x341B, 0x00},
	{0x341C, 0x5F},
	{0x341D, 0x00},
	{0x341E, 0x97},
	{0x341F, 0x01},
	{0x3420, 0x5F},
	{0x3421, 0x00},
	{0x3422, 0xAF},
	{0x3423, 0x00},
	{0x3424, 0x5F},
	{0x3425, 0x00},
	{0x3426, 0x9F},
	{0x3427, 0x00},
	{0x3428, 0x4F},
	{0x3429, 0x00},
	{0x3440, 0x01},
	{0x3808, 0x78},	 // [7:0]   PLL_MUL_NUM_POST    = 78(dec:120)
	{0x3810, 0x2f},	 // [7:0]   PLL_MUL_NUM_PRE     = 2F(dec:47)
	{0x357F, 0x22},// Optimize
	{0x3034, 0x00},
	{0x31BC, 0x00},
	{0x31BD, 0x10},
	{0x31A0, 0x1C},
	{0x31A2, 0x18},
	{0x31A4, 0x10},
	{0x31A5, 0x11},
	{0x31A6, 0x12},
	{0x31A7, 0x11},
	{0x31A8, 0x14},
	{0x31A9, 0x11},
	{0x31AA, 0x16},
	{0x31AB, 0x11},
	{0x31AC, 0x1C},
	{0x31AE, 0x1E},
	{0x357A, 0x01},	 // 0~18dB// Optimize
	{0x357A, 0x03},	 // 18~30dB
	{0x385A, 0xF0},
	{0x385B, 0x02},
	{0x3608, 0x01},
	{0x3109, 0x01},
	{0x3118, 0x00},
	{0x311C, 0x40},
	{0x311D, 0x00},
	{0x3048, 0x36},
	{0x3049, 0x1F},
	{0x304a, 0x00},
	{0x3000, 0x00},	 // Streaming
};
#endif
/*
 * Here we'll try to encapsulate the changes for just the output
 * video format.
 *
 */
static struct regval_list sensor_fmt_raw[] = {

};

static int sensor_g_fps(struct v4l2_subdev *sd, struct sensor_fps *fps)
{
	struct sensor_info *info = to_state(sd);
	struct sensor_win_size *wsize = info->current_wins;
	data_type frame_length = 0, act_vts = 0;

	sensor_read(sd, 0x301D, &frame_length);
	act_vts = frame_length << 8;
	sensor_read(sd, 0x301C, &frame_length);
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
	return 0;
}

static int cv8002_sensor_vts;

static int sensor_s_exp(struct v4l2_subdev *sd, unsigned int exp_val, unsigned int exp_short)
{
	data_type shutter0_low, shutter0_mid, shutter0_high;
	int shutter0;
	struct sensor_info *info = to_state(sd);

	shutter0 = cv8002_sensor_vts - (exp_val >> 4);
	shutter0 = (shutter0 >> 1) << 1; //shutter0 need to be 2n.
	if (shutter0 < 8) {
	    shutter0 = 8;
	} else if (shutter0 > cv8002_sensor_vts - 4) {
	    shutter0 = cv8002_sensor_vts - 4;
	}

	shutter0_high = (unsigned char)((0x00f0000 & shutter0) >> 16);
	shutter0_mid =  (unsigned char)((0x000ff00 & shutter0) >> 8);
	shutter0_low =  (unsigned char)((0x00000ff & shutter0));
	sensor_write(sd, 0x3048, shutter0_low);
	sensor_write(sd, 0x3049, shutter0_mid);
	sensor_write(sd, 0x304a, shutter0_high);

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
	    1024, 0XFFFF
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
	int i;
	int Again;
	int dgain = 64;

	for (i = 0; i < 240; i++) {
		if ((Tab_SensorRegToGain[i] <= gain) && (Tab_SensorRegToGain[i+1] >= gain)) {
				break;
			}
		}

	Again = i;
	dgain = clip_xyd(gain>>4);
	sensor_write(sd, 0x3118, Again);      //set Again
	sensor_write(sd, 0x311C, dgain&0xff); //set Dgain
	sensor_write(sd, 0x311D, dgain>>8);   //set Dgain

	return 0;
}

static int sensor_s_gain(struct v4l2_subdev *sd, int gain_val)
{
	struct sensor_info *info = to_state(sd);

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

	exp_val = exp_gain->exp_val;
	short_exp_val = exp_gain->exp_mid_val;
	gain_val = exp_gain->gain_val;

	if (gain_val < (1 * 16)) {
		gain_val = 16;
	}

	if (exp_val > 0xfffff)
		exp_val = 0xfffff;

	sensor_s_exp(sd, exp_val, short_exp_val);
	sensor_s_gain(sd, gain_val);

	info->exp = exp_val;
	info->gain = gain_val;
	return 0;
}

static int sensor_get_fmt_mbus_core(struct v4l2_subdev *sd, int *code)
{
	struct sensor_info *info = to_state(sd);

	*code = info->fmt->mbus_code;

	return 0;
}

static int sensor_s_fps(struct v4l2_subdev *sd,
			struct sensor_fps *fps)
{
	struct sensor_info *info = to_state(sd);
	struct sensor_win_size *wsize = info->current_wins;
	int frame_length_high, frame_length_mid, frame_length_low;
	cv8002_sensor_vts = wsize->pclk/fps->fps/wsize->hts;
	cv8002_sensor_vts = (cv8002_sensor_vts <<1) >>1; //frame_length need to be 2n

	frame_length_high = (unsigned char)((0x00f0000 & cv8002_sensor_vts)) >> 16;
	frame_length_mid =  (unsigned char)((0x000ff00 & cv8002_sensor_vts)) >> 8;
	frame_length_low =  (unsigned char)((0x00000ff & cv8002_sensor_vts));
	sensor_write(sd, 0x3020, frame_length_low);
	sensor_write(sd, 0x3021, frame_length_mid);
	sensor_write(sd, 0x3022, frame_length_high);

	sensor_print("set_fps: cv8002_sensor_vts: %d, fps: %d.\n", cv8002_sensor_vts, fps->fps);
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
		sensor_print("PWR_ON!\n");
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
		sensor_print("PWR_OFF!\n");
		cci_lock(sd);
		vin_set_mclk(sd, OFF);
		vin_gpio_write(sd, POWER_EN, CSI_GPIO_LOW);
		/* vin_set_pmu_channel(sd, CMBCSI, OFF); */
		vin_set_pmu_channel(sd, AVDD, OFF);
		vin_set_pmu_channel(sd, DVDD, OFF);
		vin_set_pmu_channel(sd, IOVDD, OFF);
		usleep_range(10000, 12000);
		vin_gpio_write(sd, PWDN, CSI_GPIO_HIGH);
		vin_gpio_write(sd, RESET, CSI_GPIO_LOW);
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
#if !defined CONFIG_VIN_INIT_MELIS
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
#endif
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
	info->width = 3840;
	info->height = 2160;
	info->hflip = 0;
	info->vflip = 0;
	info->gain = 0;

	info->tpf.numerator = 1;
	info->tpf.denominator = 15;	/* 30fps */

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
	case VIDIOC_VIN_GET_SENSOR_CODE:
		sensor_get_fmt_mbus_core(sd, (int *)arg);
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
#if CV8002_2LANE_3840X2160_20FPS
	{
		.width = 3840,
		.height = 2160,
		.hoffset = 0,
		.voffset = 0,
		.hts = 544,
		.vts = 6250,
		.pclk = 68 * 1000 * 1000,
		.mipi_bps = 1296 * 1000 * 1000,
		.fps_fixed = 20,
		.bin_factor = 1,
		.intg_min = 1 << 4,
		.intg_max = (6250 - 4) << 4,
		.gain_min = 1 << 4,
		.gain_max = 256 << 4,
		.regs = sensor_2lane10bit_3840x2160p20_regs,
		.regs_size = ARRAY_SIZE(sensor_2lane10bit_3840x2160p20_regs),
		.set_size = NULL,
	},
#endif

#if CV8002_2LANE_3840X2160_15FPS
	{
		.width = 2560,
		.height = 1440,
		.hoffset = 0,
		.voffset = 0,
		.hts = 500,
		.vts = 9400,
		.pclk = 70500000,
		.mipi_bps = 1296 * 1000 * 1000,
		.fps_fixed = 15,
		.bin_factor = 1,
		.intg_min = 1 << 4,
		.intg_max = (9400 - 4) << 4,
		.gain_min = 1 << 4,
		.gain_max = 256 << 4,
		.regs = sensor_2lane10bit_3840x2160p15_regs,
		.regs_size = ARRAY_SIZE(sensor_2lane10bit_3840x2160p15_regs),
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
	}
	return -EINVAL;
}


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

#if defined CONFIG_VIN_INIT_MELIS
	if (info->preview_first_flag) {
		info->preview_first_flag = 0;
		sensor_print("preview_first_flag %d \n",info->preview_first_flag);
	} else {
		if (wsize->regs) {
			sensor_write(sd, 0x300D, 0x01);// [0]     OSC_EXTCLK_SEL      = 1(dec:1)
			sensor_write(sd, 0x300E, 0x00);// [0]     AO_XSTB_DCO         = 0(dec:0)
			sensor_write(sd, 0x301E, 0x00);
			sensor_write(sd, 0x301C, 0xB8);// [19:0]  FRAME_LENGTH        = 024B8(dec:9400)
			sensor_write(sd, 0x301D, 0x24);
			sensor_print("ready to write array\n");
			sensor_write_array(sd, wsize->regs, wsize->regs_size);
		}
	}
#else

	if (wsize->regs) {
		sensor_write(sd, 0x300D, 0x01);// [0]     OSC_EXTCLK_SEL      = 1(dec:1)
		sensor_write(sd, 0x300E, 0x00);// [0]     AO_XSTB_DCO         = 0(dec:0)
		sensor_write(sd, 0x301E, 0x00);
		sensor_write(sd, 0x301C, 0xB8);// [19:0]  FRAME_LENGTH        = 024B8(dec:9400)
		sensor_write(sd, 0x301D, 0x24);
		sensor_print("ready to write array\n");
		sensor_write_array(sd, wsize->regs, wsize->regs_size);
	}
#endif
	if (wsize->set_size)
		wsize->set_size(sd);

	info->width = wsize->width;
	info->height = wsize->height;
	cv8002_sensor_vts = wsize->vts;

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
};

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
	sensor_print("sensor_probe\n");
	info->fmt = &sensor_formats[0];
	info->fmt_pt = &sensor_formats[0];
	info->win_pt = &sensor_win_sizes[0];
	info->fmt_num = N_FMTS;
	info->win_size_num = N_WIN_SIZES;
	info->sensor_field = V4L2_FIELD_NONE;
	info->combo_mode = CMB_TERMINAL_RES | CMB_PHYA_OFFSET3 | MIPI_NORMAL_MODE;
	info->stream_seq = MIPI_BEFORE_SENSOR;
	info->af_first_flag = 1;
	info->exp = 0;
	info->gain = 0;
	info->preview_first_flag = 1;
	info->wdr_time_hs = 0x18;
	info->first_power_flag = 1;
	info->ir_state = IDLE_STATE;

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
