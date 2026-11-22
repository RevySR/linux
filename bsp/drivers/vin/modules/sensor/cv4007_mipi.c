/*
 * A V4L2 driver for Raw cameras.
 *
 * Copyright (c) 2017 by Allwinnertech Co., Ltd.  http://www.allwinnertech.com
 *
 * Authors:  Gu Cheng <zhaowei@allwinnertech.com>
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
#include <linux/version.h>
#include <media/v4l2-device.h>
#include <media/v4l2-mediabus.h>
#include <linux/io.h>
#include <linux/limits.h>
#include <linux/ktime.h>
#include <linux/math64.h>

#include "camera.h"
#include "sensor_helper.h"

MODULE_AUTHOR("xw");
MODULE_DESCRIPTION("A low-level driver for cv4007 sensors");
MODULE_LICENSE("GPL");

#ifdef CONFIG_SENSOR_CV4007_PSRAM_SIZE
#define CV4007_PSRAM_SIZE_MB CONFIG_SENSOR_CV4007_PSRAM_SIZE
#else
#define CV4007_PSRAM_SIZE_MB 32 /* Default 32MB */
#endif

/* Calculate PSRAM size in bytes */
#define CV4007_PSRAM_SIZE_BYTES (CV4007_PSRAM_SIZE_MB * 1024 * 1024)

#define MCLK              (24 * 1000 * 1000)
#define V4L2_IDENT_SENSOR  0x3840

#define RAW12 	0
#define PREROLL_RAW8	1
#define USE_KERNEL_TIME 0
#define CONV_MULT 0x00026147  /* 2.38 in Q16 format */
/*
 * The cv4007 i2c address
 */
#define SENSOR_NAME "cv4007_mipi"
#define SENSOR_NAME_2 "cv4007_mipi_2"
#define SENSOR_NUM 0x2
#define I2C_ADDR 0x6A

// PSRAM Prerecord related registers
#define cv4007_PSRAM_WR_ADDR_MAX_L		0x34BC
#define cv4007_PSRAM_WR_ADDR_MAX_M		0x34BD
#define cv4007_PSRAM_WR_ADDR_MAX_H		0x34BE
#define cv4007_PSRAM_WR_ADDR_MAX_EH		0x34BF
#define CV4007_REG_PSRAM_MAX_FRAMES		0x3376
#define CV4007_REG_PSRAM_STATUS		0x3067

#define cv4007_PSRAM_RD_ADDR_STA_L  0x34C8
#define cv4007_PSRAM_RD_ADDR_STA_M  0x34C9
#define cv4007_PSRAM_RD_ADDR_STA_H  0x34CA
#define cv4007_PSRAM_RD_ADDR_STA_EH 0x34CB

#define cv4007_PSRAM_RD_ADDR_END_L  0x34CC
#define cv4007_PSRAM_RD_ADDR_END_M  0x34CD
#define cv4007_PSRAM_RD_ADDR_END_H  0x34CE
#define cv4007_PSRAM_RD_ADDR_END_EH 0x34CF

#define cv4007_PSRAM_FINAL_ADDR_L   0x34C0
#define cv4007_PSRAM_FINAL_ADDR_M   0x34C1
#define cv4007_PSRAM_FINAL_ADDR_H   0x34C2
#define cv4007_PSRAM_FINAL_ADDR_EH  0x34C3

//full exp&gain reg
#define EXP_HIGH_FULL		0x304A
#define EXP_MID_FULL		0x3049
#define EXP_LOW_FULL		0x3048
#define AGAIN_FULL			0x3118
#define DGAIN_HIGH_FULL		0x311D
#define DGAIN_LOW_FULL		0x311C

//prerecord exp&gain reg
#define EXP_HIGH_PRERECORD		0x39CA
#define EXP_MID_PRERECORD		0x39C9
#define EXP_LOW_PRERECORD		0x39C8
#define AGAIN_PRERECORD		0x39D6
#define DGAIN_HIGH_PRERECORD		0x39D5
#define DGAIN_LOW_PRERECORD		0x39D4

#define EXP_EN_WR_PRERECORD		0x3308
#define EXP_HIGH_WR_PRERECORD		0x330B
#define EXP_MID_WR_PRERECORD		0x330A
#define EXP_LOW_WR_PRERECORD		0x3309

#define ID_REG_HIGH		0x3003
#define ID_REG_LOW		0x3002
#define ID_VAL_HIGH		((V4L2_IDENT_SENSOR) >> 8)
#define ID_VAL_LOW		((V4L2_IDENT_SENSOR) & 0xff)

// AE calculation related defines
#define CV4007_AGAIN_MAX_REG 0xFC
#define CV4007_DGAIN_BASE_1X 0x40
#define CV4007_AE_GAIN_MAX_THRESHOLD 1000

#ifndef UINT32_MAX
#define UINT32_MAX (0xFFFFFFFFU)
#endif

// Define a struct to encapsulate PSRAM readback related state
struct psram_readback_state {
	ktime_t preroll_start_time;
	ktime_t preroll_end_time;
	uint32_t preroll_final_addr;
	bool is_preroll_active;
	bool is_get_finaladdr;
	bool is_overwritten;
	uint32_t cached_frame_cnt;
};

// For PSRAM readback timer logic
static struct psram_readback_state psram_state = {
	.preroll_start_time = {0},
	.preroll_end_time = {0},
	.preroll_final_addr = 0,
	.is_preroll_active = false,
	.is_get_finaladdr = false,
	.is_overwritten = false,
	.cached_frame_cnt = 0
};

#ifndef fix_point_div_32
static uint32_t fix_point_div_32(uint8_t q, uint32_t a, uint32_t b)
{
	if (b == 0)
		return 0;
	return (uint32_t)div_u64((uint64_t)a << q, b);
}
#endif

#ifndef fix_point_mult2_32
static uint32_t fix_point_mult2_32(uint8_t q, uint32_t a, uint32_t b)
{
	return ((uint64_t)a * b) >> q;
}
#endif

// Q16 fixed-point arithmetic macros
#define Q16_ONE              (1u << 16)
#define Q16_FROM_INT(x)      ((int32_t)((x) << 16))
#define Q16_TO_INT_RN(x_q16) ((int32_t)((((int64_t)(x_q16)) + (1<<15)) >> 16))  /* Round to integer */
/* For gain calculation, use this macro to ensure proper rounding */
#define Q16_TO_GAIN_INT(x_q16) ((uint32_t)((((uint64_t)(x_q16)) + (1<<15)) >> 16))
#define Q16_INT_PART(x)   ((uint32_t)(x) >> 16)
#define Q16_FRAC_PART(x)  (((uint64_t)((uint32_t)(x) & 0xFFFF) * 1000000) >> 16)  /* 6 decimal places */

#define Q16_DIV(a, b)  ((int32_t)fix_point_div_32(16, (uint32_t)(a), (uint32_t)(b)))
#define Q16_MULT(a, b)  ((int32_t)fix_point_mult2_32(16, (uint32_t)(a), (uint32_t)(b)))

/*
 * The default register settings
 */

static struct regval_list sensor_default_regs[] = {

};
#if PREROLL_RAW8
static struct regval_list cv4007iot_preroll_1280x720_5fps_write_opi_psram[] = {
	{0x3010, 0x01},
	{0x300D, 0x00},
	{0x30A8, 0x0C},
	{0x30B4, 0x06},
	{0x36A8, 0x04},
	{0x3750, 0x04},
	{0x366E, 0x02},
	{0x3826, 0x01},
	{0x3017, 0x32},

	{0x301C, 0xA7},  // [19:0]  FRAME_LENGTH     5fps
	{0x301D, 0x61},
	{0x301E, 0x00},
	{0x3020, 0xD0},  // [15:0]  LINE_LENGTH         = 02D0(dec:720)
	{0x3021, 0x02},
	{0x3808, 0x78},  // [7:0]   PLL_MUL_NUM_POST    = 78(dec:120)
	{0x380A, 0x01},  // [3:0]   PLL_DIV_NUM_POST    = 1(dec:1)
	{0x3814, 0x02},
	{0x3815, 0x00},
	{0x3826, 0x01},
	{0x3827, 0x00},
	{0x3953, 0x06},

	{0x30D1, 0x60},
	{0x30D2, 0x60},
	{0x30D4, 0x00},
	{0x30D5, 0x08},
	{0x312B, 0x20},
	{0x3814, 0x02},
	{0x3815, 0x00},
	{0x394A, 0x06},
	{0x394B, 0x00},

	{0x3030, 0x00},
	{0x3032, 0x01},
	{0x3040, 0x04},
	{0x3041, 0x00},
	{0x3042, 0xD0},
	{0x3043, 0x02},
	{0x3044, 0x04},
	{0x3045, 0x00},
	{0x3046, 0x00},
	{0x3047, 0x05},
	{0x32B6, 0x01},
	{0x32B8, 0x00},
	{0x32B9, 0x00},
	{0x32BA, 0x00},
	{0x32BB, 0x05},
	{0x32BC, 0x00},
	{0x32BD, 0x00},
	{0x32BE, 0xD0},
	{0x32BF, 0x02},
	{0x330C, 0x80},
	{0x330D, 0x00},
	{0x330E, 0x06},
	{0x330F, 0x04},
	{0x3310, 0x49},
	{0x3311, 0x00},
	{0x3312, 0x46},
	{0x3313, 0x02},

	{0x34B6, 0x00},  // [10:0]  PS_WR_ADDR_OFST     = 000(dec:0)
	{0x34B7, 0x00},
	{0x3514, 0x23},
	{0x3515, 0x00},
	{0x3516, 0x64},
	{0x3517, 0x00},
	{0x3511, 0x0E},
	{0x3779, 0x01},
	{0x312B, 0x1C},

	{0x34BC, 0xFF},  // [27:0]  PS_WR_ADDR_MAX  //64Mbit容量，存72frame(MAX9帧)
	{0x34BD, 0x3F},
	{0x34BE, 0xFA},
	{0x34BF, 0x01},

	{0x331E, 0xA0},//AE_TARGET
	{0x331F, 0x00},
	{0x3673, 0x00},
	{0x385a, 0x87},
	{0x366c, 0x14},
	{0x360C, 0x01},
	{0x360E, 0x01},

	{0x389C, 0xb6},
	{0x36C4, 0x25},
	{0x36C5, 0x05},
	{0x36C6, 0x05},
	{0x36C7, 0x05},
	{0x36C8, 0x05},
	{0x36C9, 0x05},
	{0x36CA, 0x05},
	{0x36CB, 0x03},
	//{0x3000,0x00},
};
#else
static struct regval_list cv4007iot_preroll_1280x720_5fps_write_opi_psram[] = {
	{0x3010, 0x01},
	{0x300D, 0x00},
	{0x30A8, 0x0C},
	{0x30B4, 0x06},
	{0x36A8, 0x04},
	{0x3750, 0x04},
	{0x366E, 0x02},
	{0x3826, 0x01},
	{0x3017, 0x32},

	{0x3029, 0x00},
	{0x302A, 0x00},
	{0x305C, 0x10},

	{0x301C, 0x9C},  // [19:0]  FRAME_LENGTH	5fps
	{0x301D, 0x54},
	{0x301E, 0x00},
	{0x3020, 0x3F},  // [15:0]  LINE_LENGTH		 = 033F(dec:831)
	{0x3021, 0x03},

	{0x3808, 0x96},  // [7:0]   PLL_MUL_NUM_POST	= 96(dec:150)
	{0x380A, 0x01},  // [3:0]   PLL_DIV_NUM_POST	= 1(dec:1)
	{0x3814, 0x02},
	{0x3815, 0x00},
	{0x3827, 0x00},
	{0x3953, 0x06},

	{0x30D1, 0x60},
	{0x30D2, 0x60},
	{0x30D4, 0x00},
	{0x30D5, 0x08},

	{0x3814, 0x02},
	{0x3815, 0x00},
	{0x394A, 0x06},
	{0x394B, 0x00},

	{0x3030, 0x00},
	{0x3032, 0x01},
	{0x3040, 0x04},
	{0x3041, 0x00},
	{0x3042, 0xD0},
	{0x3043, 0x02},
	{0x3044, 0x04},
	{0x3045, 0x00},
	{0x3046, 0x00},
	{0x3047, 0x05},
	{0x32B6, 0x01},
	{0x32B8, 0x00},
	{0x32B9, 0x00},
	{0x32BA, 0x00},
	{0x32BB, 0x05},
	{0x32BC, 0x00},
	{0x32BD, 0x00},
	{0x32BE, 0xD0},
	{0x32BF, 0x02},
	{0x330C, 0x80},
	{0x330D, 0x00},
	{0x330E, 0x06},
	{0x330F, 0x04},
	{0x3310, 0x49},
	{0x3311, 0x00},
	{0x3312, 0x46},
	{0x3313, 0x02},

	{0x34D7, 0x08},
	{0x34B6, 0x08},  // [10:0]  PS_WR_ADDR_OFST
	{0x34B7, 0x00},

	{0x34BC, 0xFF},  // [27:0]  PS_WR_ADDR_MAX  //256Mbit容量，存36frame(MAX36帧)
	{0x34BD, 0x3F},
	{0x34BE, 0xFA},
	{0x34BF, 0x01},

	{0x331E, 0xB0},//AE_TARGET
	{0x331F, 0x00},
	{0x3673, 0x00},
	{0x385a, 0x87},
	{0x366c, 0x14},
	{0x360C, 0x01},
	{0x360E, 0x01},
	{0x389C, 0xb6},
	//{0x3000, 0x00},
};
#endif

static struct regval_list cv4007iot_init_regs_1280X720_120fps_read_opi_psram_to_mipi[] = {
	{0x3010, 0x01},
	{0x3011, 0x01},
	{0x30A8, 0x0D},
	{0x3017, 0x32},

	{0x34AE, 0x01},
	{0x34C5, 0x03},

	{0x3808, 0x78},  // [7:0]   PLL_MUL_NUM_POST    = 78(dec:120)
	{0x380A, 0x01},  // [3:0]   PLL_DIV_NUM_POST    = 1(dec:1)
	{0x3953, 0x06},

	{0x3826, 0x01},
	{0x3827, 0x00},

	{0x301C, 0xE8},  // [19:0]  FRAME_LENGTH     120fps
	{0x301D, 0x03},
	{0x301E, 0x00},
	{0x3020, 0xEE},  // [15:0]  LINE_LENGTH         = 02EE(dec:750)
	{0x3021, 0x02},

	{0x3030, 0x00},
	{0x3032, 0x01},
	{0x3040, 0x04},
	{0x3041, 0x00},
	{0x3042, 0xD0},
	{0x3043, 0x02},
	{0x3044, 0x04},
	{0x3045, 0x00},
	{0x3046, 0x00},
	{0x3047, 0x05},

	{0x34B6, 0x00},  // [10:0]  PS_WR_ADDR_OFST     = 000(dec:0)
	{0x34B7, 0x00},
	{0x34D0, 0xD0},
	{0x34D1, 0x02},
	{0x34D2, 0x00},
	{0x34D3, 0x05},

	{0x34BC, 0xFF},  // [27:0]  PS_WR_ADDR_MAX  //64Mbit容量，存72frame(MAX72帧)
	{0x34BD, 0x7F},
	{0x34BE, 0xF4},
	{0x34BF, 0x03},

	{0x34C8, 0x00},  // [27:0]  PS_RD_ADDR_STA
	{0x34C9, 0x00},
	{0x34CA, 0x00},
	{0x34CB, 0x00},
	{0x34CC, 0xFF},  // [27:0]  PS_RD_ADDR_END
	{0x34CD, 0x8F},
	{0x34CE, 0x8E},
	{0x34CF, 0x00},

	//{0x3000,0x00},

	//{0x3584,0x01},
	//{0x3669,0x01},
	//{0x3842,0x03},
	//{0x36CC,0x01},
	//{0x36CD,0x01},
};

static struct regval_list normal_prerecord_2560_1440_10_regs[] = {
	{0x3004, 0x01}, // reset.
	{0x3004, 0x00}, // reset.
	{0x3005, 0x01}, // reset.
	{0x3005, 0x00}, // reset.
	{0x3006, 0x01}, // MIPI _RST
	{0x3006, 0x00},
	{0x3403, 0x00}, // 帧中standby允许出现坏帧

	{0x300D, 0x01},
	{0x300E, 0x00},
	{0x30A8, 0x01},
	{0x330C, 0x00},  // [11:0]  AE_SAMPLE_STA_X	 = 100(dec:256)
	{0x330D, 0x01},
	{0x330E, 0x0C},  // [11:0]  AE_SAMPLE_WID_X	 = 80C(dec:2060)
	{0x330F, 0x08},
	{0x3310, 0x92},  // [10:0]  AE_SAMPLE_STA_Y	 = 092(dec:146)
	{0x3311, 0x00},
	{0x3312, 0x8C},  // [10:0]  AE_SAMPLE_WID_Y	 = 48C(dec:1164)
	{0x3313, 0x04},
	{0x337C, 0x08},  // [10:0]  BLK_STAX			= 008(dec:8)
	{0x337D, 0x00},
	{0x337E, 0x50},  // [7:0]   UNIT_SIZEX		  = 50(dec:80)
	{0x3380, 0x08},  // [11:0]  BLK_STAY			= 008(dec:8)
	{0x3381, 0x00},
	{0x3382, 0x50},  // [7:0]   UNIT_SIZEY		  = 50(dec:80)
	{0x301c, 0x80},
	{0x301d, 0x25},
	{0x301e, 0x00},//vts = 9600

	{0x385a, 0x87},//VPI
	{0x366c, 0x14},//VCP

	{0x3A01, 0x00},//清晰度优化配置
	{0x3ACE, 0x10},
	{0x3A6A, 0x03},
	{0x3AA0, 0x40},
	{0x3A96, 0x60},

	{0x389c, 0xb6},//优化低照度横纹
	{0x3BD6, 0x06},
	{0x38A8, 0x3F},
	{0x386D, 0x01},

	{0x359d, 0x0A}, //竖线配置更新，消2X左右的竖线
	{0x35a8, 0xAA},
	{0x35a9, 0x8A},
	{0x35af, 0x08},
	{0x35ab, 0x66},
	{0x3109, 0x01}, //split gain 增益使能
	//{0x3000, 0x00},
};

static struct regval_list normal_prerecord_2560_1440_30_regs[] = {
	{0x3004, 0x01}, // reset.
	{0x3004, 0x00}, // reset.
	{0x3005, 0x01}, // reset.
	{0x3005, 0x00}, // reset.
	{0x3006, 0x01}, // MIPI _RST
	{0x3006, 0x00},
	{0x3403, 0x00}, // 帧中standby允许出现坏帧

	{0x300D, 0x01},
	{0x300E, 0x00},
	{0x30A8, 0x01},
	{0x330C, 0x00},  // [11:0]  AE_SAMPLE_STA_X	 = 100(dec:256)
	{0x330D, 0x01},
	{0x330E, 0x0C},  // [11:0]  AE_SAMPLE_WID_X	 = 80C(dec:2060)
	{0x330F, 0x08},
	{0x3310, 0x92},  // [10:0]  AE_SAMPLE_STA_Y	 = 092(dec:146)
	{0x3311, 0x00},
	{0x3312, 0x8C},  // [10:0]  AE_SAMPLE_WID_Y	 = 48C(dec:1164)
	{0x3313, 0x04},
	{0x337C, 0x08},  // [10:0]  BLK_STAX			= 008(dec:8)
	{0x337D, 0x00},
	{0x337E, 0x50},  // [7:0]   UNIT_SIZEX		  = 50(dec:80)
	{0x3380, 0x08},  // [11:0]  BLK_STAY			= 008(dec:8)
	{0x3381, 0x00},
	{0x3382, 0x50},  // [7:0]   UNIT_SIZEY		  = 50(dec:80)

	{0x385a, 0x87},//VPI
	{0x366c, 0x14},//VCP

	{0x3A01, 0x00},//清晰度优化配置
	{0x3ACE, 0x10},
	{0x3A6A, 0x03},
	{0x3AA0, 0x40},
	{0x3A96, 0x60},

	{0x389c, 0xb6},//优化低照度横纹
	{0x3BD6, 0x06},
	{0x38A8, 0x3F},
	{0x386D, 0x01},

	{0x359d, 0x0A}, //竖线配置更新，消2X左右的竖线
	{0x35a8, 0xAA},
	{0x35a9, 0x8A},
	{0x35af, 0x08},
	{0x35ab, 0x66},
	{0x3109, 0x01}, //split gain 增益使能
	//{0x3000, 0x00},
};

static struct regval_list sensor_2560_1440_10_quad_bayer_regs[] = {
	{0x300D, 0x01},
	{0x300E, 0x00},
	{0x30A8, 0x01},
	{0x330C, 0x00},  // [11:0]  AE_SAMPLE_STA_X	 = 100(dec:256)
	{0x330D, 0x01},
	{0x330E, 0x0C},  // [11:0]  AE_SAMPLE_WID_X	 = 80C(dec:2060)
	{0x330F, 0x08},
	{0x3310, 0x92},  // [10:0]  AE_SAMPLE_STA_Y	 = 092(dec:146)
	{0x3311, 0x00},
	{0x3312, 0x8C},  // [10:0]  AE_SAMPLE_WID_Y	 = 48C(dec:1164)
	{0x3313, 0x04},
	{0x337C, 0x08},  // [10:0]  BLK_STAX			= 008(dec:8)
	{0x337D, 0x00},
	{0x337E, 0x50},  // [7:0]   UNIT_SIZEX		  = 50(dec:80)
	{0x3380, 0x08},  // [11:0]  BLK_STAY			= 008(dec:8)
	{0x3381, 0x00},
	{0x3382, 0x50},  // [7:0]   UNIT_SIZEY		  = 50(dec:80)
	{0x301c, 0x80},
	{0x301d, 0x25},
	{0x301e, 0x00},//vts = 9600

	{0x385a, 0x87},//VPI
	{0x366c, 0x14},//VCP

	{0x3A01, 0x00},//清晰度优化配置
	{0x3ACE, 0x10},
	{0x3A6A, 0x03},
	{0x3AA0, 0x40},
	{0x3A96, 0x60},

	{0x389c, 0xb6},//优化低照度横纹
	{0x3BD6, 0x06},
	{0x38A8, 0x3F},
	{0x386D, 0x01},

	{0x359d, 0x0A}, //竖线配置更新，消2X左右的竖线
	{0x35a8, 0xAA},
	{0x35a9, 0x8A},
	{0x35af, 0x08},
	{0x35ab, 0x66},
	{0x3109, 0x01}, //split gain 增益使能

	//{0x3000, 0x00},//stream_on

	//{0x35AF, 0x05},//ADR
	//{0x3114, 0x0A},//TGAIN0

	//{0x328D, 0x01},//ISP_POWER_EN
	//{0x3A00, 0x01},//RMSC_BYPASS
	//{0x3A6A, 0x00},//DPC_OFF
};

static struct regval_list sensor_2560_1440_30_quad_bayer_regs[] = {
	{0x300D, 0x01},
	{0x300E, 0x00},
	{0x30A8, 0x01},
	{0x330C, 0x00},  // [11:0]  AE_SAMPLE_STA_X	 = 100(dec:256)
	{0x330D, 0x01},
	{0x330E, 0x0C},  // [11:0]  AE_SAMPLE_WID_X	 = 80C(dec:2060)
	{0x330F, 0x08},
	{0x3310, 0x92},  // [10:0]  AE_SAMPLE_STA_Y	 = 092(dec:146)
	{0x3311, 0x00},
	{0x3312, 0x8C},  // [10:0]  AE_SAMPLE_WID_Y	 = 48C(dec:1164)
	{0x3313, 0x04},
	{0x337C, 0x08},  // [10:0]  BLK_STAX			= 008(dec:8)
	{0x337D, 0x00},
	{0x337E, 0x50},  // [7:0]   UNIT_SIZEX		  = 50(dec:80)
	{0x3380, 0x08},  // [11:0]  BLK_STAY			= 008(dec:8)
	{0x3381, 0x00},
	{0x3382, 0x50},  // [7:0]   UNIT_SIZEY		  = 50(dec:80)

	{0x385a, 0x87},//VPI
	{0x366c, 0x14},//VCP

	{0x3A01, 0x00},//清晰度优化配置
	{0x3ACE, 0x10},
	{0x3A6A, 0x03},
	{0x3AA0, 0x40},
	{0x3A96, 0x60},

	{0x389c, 0xb6},//优化低照度横纹
	{0x3BD6, 0x06},
	{0x38A8, 0x3F},
	{0x386D, 0x01},

	{0x359d, 0x0A}, //竖线配置更新，消2X左右的竖线
	{0x35a8, 0xAA},
	{0x35a9, 0x8A},
	{0x35af, 0x08},
	{0x35ab, 0x66},
	{0x3109, 0x01}, //split gain 增益使能

	//{0x3000, 0x00},//stream_on

	//{0x35AF, 0x05},//ADR
	//{0x3114, 0x0A},//TGAIN0

	//{0x328D, 0x01},//ISP_POWER_EN
	//{0x3A00, 0x01},//RMSC_BYPASS
	//{0x3A6A, 0x00},//DPC_OFF
};

/*
 * Here we'll try to encapsulate the changes for just the output
 * video format.
 *
 */
static struct regval_list sensor_fmt_raw[] = {
};

static struct regval_list cv4007iot_config_psram_set_final_addr[] = {
	// PSRAM addr max.1280 x 720 36frames
	{cv4007_PSRAM_WR_ADDR_MAX_L, 0xFF},  // [27:0]  PS_WR_ADDR_MAX  //32MB容量)
	{cv4007_PSRAM_WR_ADDR_MAX_M, 0x3F},  // size = 1280 x 720 x 72 - 1
	{cv4007_PSRAM_WR_ADDR_MAX_H, 0xFA},
	{cv4007_PSRAM_WR_ADDR_MAX_EH, 0x01},
};

static struct regval_list cv4007iot_config_psram_rd_start_addr[] = {
	{cv4007_PSRAM_RD_ADDR_STA_L, 0x00},
	{cv4007_PSRAM_RD_ADDR_STA_M, 0x00},
	{cv4007_PSRAM_RD_ADDR_STA_H, 0x00},
	{cv4007_PSRAM_RD_ADDR_STA_EH, 0x00},
};

static struct regval_list cv4007iot_config_psram_rd_end_addr[] = {
	{cv4007_PSRAM_RD_ADDR_END_L, 0x00},
	{cv4007_PSRAM_RD_ADDR_END_M, 0x00},
	{cv4007_PSRAM_RD_ADDR_END_H, 0x00},
	{cv4007_PSRAM_RD_ADDR_END_EH, 0x00},
};

static struct regval_list cv4007iot_config_regs_motion_detection[] =  {
	{0x335F, 0x01},
	{0x336D, 0x02},
};

static struct regval_list cv4007iot_psram_full_flag_seq[] = {
	{0x335F, 0x01},
	{0x3390, 0x00},
	{0x336D, 0x02},
	{0x33C4, 0x03},
	{0x33C8, 0x03},
	{0x33CC, 0x03},
	{0x33D0, 0x03},
	{0x33D4, 0x03},
	{0x33D8, 0x03},
	{0x33DC, 0x03},
	{0x33E0, 0x03},
	{0x33E4, 0x03},
	{CV4007_REG_PSRAM_MAX_FRAMES, 0x0}, //寄存器的值为预录多少帧
};

static struct sensor_win_size sensor_full_formats[] = {
	{
		.width = 2560,
		.height = 1440,
		.hts = 750,
		.vts = 9600,
		.fps_fixed = 10,
		.pclk = 72*1000*1000,
		.intg_min = 1 << 4,
		.intg_max = (9600 - 0) << 4,
		.gain_min = 1 << 4,
		.gain_max = 512 << 4,
		.regs	  = normal_prerecord_2560_1440_10_regs,
		.regs_size = ARRAY_SIZE(normal_prerecord_2560_1440_10_regs),
	},
};

static struct sensor_win_size sensor_preroll_formats[] = {
	{
		.width = 1280,
		.height = 720,
		.hts = 720,
		.vts = 24999,
		.fps_fixed = 5,
		.pclk = 89996400,
		.intg_min = 5 << 4,
		.intg_max = (24999 - 1) << 4,
		.gain_min = 1 << 4,
		.gain_max = 64 << 4,
		.regs	  = cv4007iot_preroll_1280x720_5fps_write_opi_psram,
		.regs_size = ARRAY_SIZE(cv4007iot_preroll_1280x720_5fps_write_opi_psram),
	},
};

/*
 * Store information about the video data format.
 */
static struct sensor_format_struct sensor_formats[] = {
	{
		.desc = "Raw RGB Bayer",
#if RAW12
		.mbus_code = MEDIA_BUS_FMT_SRGGB12_1X12,
#else
		.mbus_code = MEDIA_BUS_FMT_SRGGB10_1X10,
#endif
		.regs	  = sensor_fmt_raw,
		.regs_size = ARRAY_SIZE(sensor_fmt_raw),
		.bpp	= 1
	},
};
#define N_FMTS ARRAY_SIZE(sensor_formats)

/*
 * Then there is the issue of window sizes.  Try to capture the info here.
 */
static struct sensor_win_size sensor_win_sizes[] = {
	{
		.width = 2560,
		.height = 1440,
		.hoffset = 0,
		.voffset = 0,
		.hts = 750,
		.vts = 9600,
		.pclk = 72*1000*1000,
		.mipi_bps = 840 * 1000 * 1000,
		.fps_fixed = 10,
		.bin_factor = 1,
		.intg_min = 1 << 4,
		.intg_max = (9600 - 1) << 4,
		.gain_min = 1 << 4,
		.gain_max = 512 << 4,
		.regs = sensor_2560_1440_10_quad_bayer_regs,
		.regs_size = ARRAY_SIZE(sensor_2560_1440_10_quad_bayer_regs),
		.set_size = NULL,
	},
	{
		.width = 2560,
		.height = 1440,
		.hoffset = 0,
		.voffset = 0,
		.hts = 750,
		.vts = 3200,
		.pclk = 72*1000*1000,
		.mipi_bps = 840 * 1000 * 1000,
		.fps_fixed = 30,
		.bin_factor = 1,
		.intg_min = 1 << 4,
		.intg_max = (3200 - 1) << 4,
		.gain_min = 1 << 4,
		.gain_max = 512 << 4,
		.regs = sensor_2560_1440_30_quad_bayer_regs,
		.regs_size = ARRAY_SIZE(sensor_2560_1440_30_quad_bayer_regs),
		.set_size = NULL,
	},
	{
		.width = 1280,
		.height = 720,
		.hoffset = 0,
		.voffset = 0,
		.hts = 750,
		.vts = 1000,
		.pclk = 90000000,
		.mipi_bps = 90000000,
		.fps_fixed = 120,
		.bin_factor = 1,
		.intg_min = 1 << 4,
		.intg_max = (1000 - 1) << 4,
		.gain_min = 1 << 4,
		.gain_max = 64 << 4,
		.regs = cv4007iot_init_regs_1280X720_120fps_read_opi_psram_to_mipi,
		.regs_size = ARRAY_SIZE(cv4007iot_init_regs_1280X720_120fps_read_opi_psram_to_mipi),
		.set_size = NULL,
	 },
};

#define N_WIN_SIZES (ARRAY_SIZE(sensor_win_sizes))

/*
 * Code for dealing with controls.
 * fill with different sensor module
 * different sensor module has different settings here
 * if not support the follow function , retrun -EINVAL
 */

 static int cv4007_soft_reset(struct v4l2_subdev *sd)
{
	 int ret = 0;

	 ret = sensor_write(sd, 0x3004, 0x01); // reset
	 ret = sensor_write(sd, 0x3004, 0x00); // reset
	 ret = sensor_write(sd, 0x3005, 0x01); // reset
	 ret = sensor_write(sd, 0x3005, 0x00); // reset
	 ret = sensor_write(sd, 0x3006, 0x01); // MIPI_RST
	 ret = sensor_write(sd, 0x3006, 0x00);
	 return ret;
}

static int cv4007_reset(struct v4l2_subdev *sd)
{
	int ret = 0;

	sensor_print("reset cv4007\n");
	//ret = cv4007_soft_reset(sd);

	vin_gpio_set_status(sd, RESET, 1);
	vin_gpio_write(sd, RESET, CSI_GPIO_LOW);
	usleep_range(1000, 1200);
	vin_gpio_write(sd, RESET, CSI_GPIO_HIGH);
	usleep_range(1000, 1200);

	ret = cv4007_soft_reset(sd);

	return ret;
 }

static int cv4007_sensor_write_array(struct v4l2_subdev *sd, struct regval_list *regs, int array_size)
{
	struct cci_driver *cci_drv = v4l2_get_subdev_hostdata(sd);
	int ret = 0, i = 0, len = 1;
	unsigned char data[32] = {0};

	if (!regs)
		return -EINVAL;

	while (i < array_size) {
		len = 1;
		if (regs->addr == REG_DLY) {
			usleep_range(regs->data * 1000, regs->data * 1000 + 100);
		} else {
			ret = sensor_write(sd, regs->addr, regs->data);
			if (ret < 0) {
				sensor_err("sensor write array error, array_size %d!\n", array_size);
				return -1;
			}
		}
		i += len;
		regs += len;
	}
	return 0;
}

#define SET_SENSOR_ARRAY_VALUE_U32(array, val) do { \
	int __i;\
	uint32_t __val = (uint32_t)(val); \
	for (__i = 0; __i < (sizeof(array) / sizeof((array)[0])); __i++) { \
		((struct regval_list *)(array))[__i].data = (__val >> (__i * 8)) & 0xFF; \
	} \
} while (0)

static int cv4007_set_psram_final_addr(struct v4l2_subdev *sd, uint32_t final_addr)
{
	int ret = 0;

	SET_SENSOR_ARRAY_VALUE_U32(cv4007iot_config_psram_set_final_addr, final_addr);
	ret = cv4007_sensor_write_array(sd, cv4007iot_config_psram_set_final_addr,
			 ARRAY_SIZE(cv4007iot_config_psram_set_final_addr));

	return ret;
}

static int cv4007_set_preroll_max_frame(struct regval_list *seq, uint32_t frames, uint32_t array_size)
{
	int i = 0;
	for (;  i < array_size; i++) {
		if (seq->addr == CV4007_REG_PSRAM_MAX_FRAMES) {
			seq->data = (uint8_t)frames;
			return 0;
		}
		++seq;
	}
	sensor_err("[WRITE_PSRAM] (lin:%d) max_frame set err\n", __LINE__);
	return -1;
}

static int __attribute__((unused)) cv4007_read_psram_final_addr(struct v4l2_subdev *sd, uint32_t *final_addr)
{
	int ret = 0;
	data_type tmp[4];

	// get final write addr
	ret |= sensor_read(sd, cv4007_PSRAM_FINAL_ADDR_L, &tmp[0]);
	ret |= sensor_read(sd, cv4007_PSRAM_FINAL_ADDR_M, &tmp[1]);
	ret |= sensor_read(sd, cv4007_PSRAM_FINAL_ADDR_H, &tmp[2]);
	ret |= sensor_read(sd, cv4007_PSRAM_FINAL_ADDR_EH, &tmp[3]);
	if (ret < 0) {
		sensor_err("read psram final addr failed !\n");
		return ret;
	}

	*final_addr = (tmp[3] << 24) | (tmp[2] << 16) | (tmp[1] << 8) | tmp[0];

	sensor_print("final_addr value: 0x%08x\n", *final_addr);
	return ret;
}

// ae calculation result structure
struct ae_calculation_result {
	uint32_t save_expo_ns;
	uint32_t save_total_gain_q16;

	uint32_t target_exposure_lines;
	uint32_t target_gain_q16;
};

struct ae_calculation_result ae_result = {0};
static int ae_transition_handler(enum sensor_prerecord_mode_t from_mode,
									enum sensor_prerecord_mode_t to_mode,
									uint32_t target_fps,
									uint32_t target_vts,
									struct ae_calculation_result *ae_result)
{
	uint32_t target_one_line_ns, expo_ratio_q16, expo_ns, total_gain_q16, target_max_ns, target_ns, expo_compensation_q16;
	uint32_t target_interation_max;
	uint32_t pre_conv_exposure_q16, pre_conv_gain_q16;

	if (from_mode == to_mode) {
		sensor_print("[AE_TRANS] from_mode = to_mode, do non things");
		return 0;
	}
	/* Calculate target one line time in nanoseconds */
	target_one_line_ns = 1000000000 / (target_fps * target_vts);
	target_interation_max = target_vts - 5;/*here limit max */
	expo_ns = ae_result->save_expo_ns;
	total_gain_q16 = ae_result->save_total_gain_q16;
	target_max_ns = target_one_line_ns * target_interation_max;

	sensor_print("[AE_TRANS] transition: %d -> %d, fps=%d, vts=%d\n", from_mode, to_mode, target_fps, target_vts);
	sensor_print("[AE_TRANS] expo_ns:%d, total_gain_q16:0x%08x\n", expo_ns, total_gain_q16);
	sensor_print("[AE_TRANS] target_one_line_ns:%d, target_max_ns:%d\n", target_one_line_ns, target_max_ns);

	/* Calculate target_ns with Q16 precision to preserve decimal part */
	uint64_t target_ns_q16 = (uint64_t)expo_ns * total_gain_q16;
	uint64_t target_max_ns_q16 = (uint64_t)target_max_ns * Q16_ONE;

	if (target_ns_q16 > target_max_ns_q16) {
		target_ns = target_max_ns;
		expo_ratio_q16 = Q16_DIV(expo_ns, target_max_ns);
		expo_compensation_q16 = Q16_MULT(total_gain_q16, expo_ratio_q16);
		if (expo_compensation_q16 < 0x00010000)
			expo_compensation_q16 = 0x00010000;
		sensor_print("[AE_TRANS] expo_ns %u exceeds max %d, clamping\n", expo_ns, target_max_ns);
	} else {
		/* Convert Q16 to integer with rounding, preserving decimal precision */
		target_ns = Q16_TO_INT_RN(target_ns_q16);
		expo_ratio_q16 = 0x00010000;
		expo_compensation_q16 = 0x00010000;
	}

	sensor_print("[AE_TRANS] target_ns:%d, expo_ratio = 0x%08x(%u.%06lu)\n", target_ns, expo_ratio_q16,
		Q16_INT_PART(expo_ratio_q16), Q16_FRAC_PART(expo_ratio_q16));

	/* Calculate pre-conversion values */
	pre_conv_exposure_q16 = Q16_DIV(target_ns, target_one_line_ns);
	pre_conv_gain_q16 = expo_compensation_q16;

	sensor_print("[AE_TRANS] pre-conv: exposure_q16=0x%08x, gain_q16=0x%08x\n",
		pre_conv_exposure_q16, pre_conv_gain_q16);
	sensor_print("[AE_TRANS] target_interation_max=%d, CONV_MULT=0x%08x\n", target_interation_max, CONV_MULT);

	uint32_t max_exposure_q16 = Q16_FROM_INT(target_interation_max);
	uint32_t threshold_q16 = Q16_DIV(max_exposure_q16, CONV_MULT);
	/* Handle mode transitions */
	if (to_mode == SENSOR_NORMAL) {
	/* PLAYBACK_PRERECORD -> NORMAL (similar to PRERECORD -> NORMAL) */
		sensor_print("[AE_TRANS] PLAYBACK->NORMAL thresholds: max_exposure=0x%08x, threshold=0x%08x\n", max_exposure_q16, threshold_q16);

		if (pre_conv_exposure_q16 >= max_exposure_q16) {
			ae_result->target_exposure_lines = target_interation_max;
			ae_result->target_gain_q16 = Q16_MULT(expo_compensation_q16, CONV_MULT);
			sensor_print("[AE_TRANS] PLAYBACK->NORMAL case 1 result: exposure=%d, gain=0x%08x\n",
				ae_result->target_exposure_lines, ae_result->target_gain_q16);
		} else if (pre_conv_exposure_q16 < threshold_q16) {
			ae_result->target_exposure_lines = Q16_TO_INT_RN(Q16_MULT(pre_conv_exposure_q16, CONV_MULT));
			ae_result->target_gain_q16 = expo_compensation_q16;
			sensor_print("[AE_TRANS] PLAYBACK->NORMAL case 2 result: exposure=%d, gain=0x%08x\n",
				ae_result->target_exposure_lines, ae_result->target_gain_q16);
		} else {
			ae_result->target_exposure_lines = target_interation_max;
			ae_result->target_gain_q16 = Q16_MULT(Q16_MULT(expo_compensation_q16, CONV_MULT), Q16_MULT(pre_conv_exposure_q16, target_interation_max));
			sensor_print("[AE_TRANS] PLAYBACK->NORMAL case 3 result: exposure=%d, gain=0x%08x\n",
				ae_result->target_exposure_lines, ae_result->target_gain_q16);
		}
	} else if (to_mode == SENSOR_PRERECORD) {
		/* PLAYBACK_PRERECORD -> PRERECORD (similar to NORMAL -> PRERECORD) */
		sensor_print("[AE_TRANS] PLAYBACK->PRERECORD pre_conv_gain_q16=0x%08x, CONV_MULT=0x%08x\n", pre_conv_gain_q16, CONV_MULT);

		if (pre_conv_gain_q16 > CONV_MULT) {
			ae_result->target_exposure_lines = target_interation_max;
			ae_result->target_gain_q16 = Q16_MULT(expo_compensation_q16, CONV_MULT);
			sensor_print("[AE_TRANS] PLAYBACK->PRERECORD case 1 result: exposure=%d, gain=0x%08x\n",
				ae_result->target_exposure_lines, ae_result->target_gain_q16);
		} else if (pre_conv_gain_q16 <= 0x00010000) {
			ae_result->target_exposure_lines = Q16_TO_INT_RN(Q16_DIV(pre_conv_exposure_q16, CONV_MULT));
			if (ae_result->target_exposure_lines <= 0) {
				sensor_err("invalid target_exposure_lines 0, force set to 1\n");
				ae_result->target_exposure_lines = 1;
			}
			ae_result->target_gain_q16 = 0x00010000;
			sensor_print("[AE_TRANS] PLAYBACK->PRERECORD case 2 result: exposure=%d, gain=0x%08x\n",
				ae_result->target_exposure_lines, ae_result->target_gain_q16);
		} else {
			ae_result->target_exposure_lines = Q16_MULT(Q16_DIV(pre_conv_exposure_q16, CONV_MULT), pre_conv_gain_q16);
			ae_result->target_gain_q16 = 0x00010000;
			sensor_print("[AE_TRANS] PLAYBACK->PRERECORD case 3 result: exposure=%d, gain=0x%08x\n",
				ae_result->target_exposure_lines, ae_result->target_gain_q16);
		}
	}

	/* Final validation and overflow check */
	if (ae_result->target_exposure_lines > target_interation_max) {
		sensor_print("[AE_TRANS] target exposure %u exceeds max %d, clamping\n",
			ae_result->target_exposure_lines, target_interation_max);
		ae_result->target_exposure_lines = target_interation_max;
	}

	if (ae_result->target_gain_q16 > Q16_FROM_INT(CV4007_AE_GAIN_MAX_THRESHOLD)) {
		sensor_print("[AE_TRANS] final gain %u.%06lu exceeds threshold %d, clamping\n",
			Q16_INT_PART(ae_result->target_gain_q16),
			Q16_FRAC_PART(ae_result->target_gain_q16),
			CV4007_AE_GAIN_MAX_THRESHOLD);
		ae_result->target_gain_q16 = Q16_FROM_INT(CV4007_AE_GAIN_MAX_THRESHOLD);
	}

	sensor_print("[AE_TRANS] final target_exposure_lines=%u, target_gain_q16=0x%08x(%u.%06lu)\n",
		ae_result->target_exposure_lines,
		ae_result->target_gain_q16,
		Q16_INT_PART(ae_result->target_gain_q16),
		Q16_FRAC_PART(ae_result->target_gain_q16));

	return 0;
}

static int calculate_ae_info(struct v4l2_subdev *sd, struct sensor_win_size *tmp_wsize_full,
			struct sensor_win_size *tmp_wsize_preroll, struct ae_calculation_result *ae_result)
{
	struct sensor_info *info = to_state(sd);
	uint32_t again_q16, dgain_q16, total_gain_q16 = 0, expo_ns = 0;
	uint32_t raw_expo_reg, raw_dgain_reg;
	uint8_t raw_again_reg;
	uint32_t again_denominator;
	uint32_t target_fps, target_vts, target_one_line_ns, target_interation_max;
	uint32_t current_fps, current_vts, current_one_line_ns, current_integration_max, current_expo_lines;
	uint16_t exp_reg_h, exp_reg_m, exp_reg_l;
	uint16_t gain_reg_l, gain_reg_h, again_reg;
	uint16_t exp_high_reg, exp_mid_reg, exp_low_reg;
	uint16_t again_reg_addr, dgain_high_reg, dgain_low_reg;

	/* Get current state transition information */
	enum sensor_prerecord_mode_t from_mode = info->prerecord_mode_last;
	enum sensor_prerecord_mode_t to_mode = info->prerecord_mode;
	sensor_print("[CAL_EXPGAIN] State transition: %d -> %d\n", from_mode, to_mode);

	/* Select corresponding exposure registers based on different state transitions */
	switch (from_mode) {
	case SENSOR_NORMAL:
		/* Transition from full state, read fullexposure registers */
		exp_high_reg = EXP_HIGH_FULL;
		exp_mid_reg = EXP_MID_FULL;
		exp_low_reg = EXP_LOW_FULL;
		again_reg_addr = AGAIN_FULL;
		dgain_high_reg = DGAIN_HIGH_FULL;
		dgain_low_reg = DGAIN_LOW_FULL;
		current_integration_max = tmp_wsize_full->intg_max >> 4;
		current_fps = tmp_wsize_full->fps_fixed;
		current_vts = tmp_wsize_full->vts;
		sensor_print("[CAL_EXPGAIN] Transition from full state, read full exposure registers time_max:%d, fps:%d\n", current_integration_max, current_fps);
		break;
	case SENSOR_PRERECORD:
		/* Transition from prerecord state, read prerecord exposure registers */
		exp_high_reg = EXP_HIGH_PRERECORD;
		exp_mid_reg = EXP_MID_PRERECORD;
		exp_low_reg = EXP_LOW_PRERECORD;
		again_reg_addr = AGAIN_PRERECORD;
		dgain_high_reg = DGAIN_HIGH_PRERECORD;
		dgain_low_reg = DGAIN_LOW_PRERECORD;
		current_integration_max = tmp_wsize_preroll->intg_max >> 4;
		current_fps = tmp_wsize_preroll->fps_fixed;
		current_vts = tmp_wsize_preroll->vts;
		sensor_print("[CAL_EXPGAIN] Transition from prerecord state, read prerecord exposure registers time_max:%d, fps:%d\n", current_integration_max, current_fps);
		break;
	case SENSOR_PLAYBACK_PRERECORD:
		/* Transition from readback state, read prerecord exposure registers */
		sensor_print("[CAL_EXPGAIN] Transition from readback state, do non thing!\n");
		return 0;
		break;
	default:
		/* Default: read big picture exposure registers */
		exp_high_reg = EXP_HIGH_FULL;
		exp_mid_reg = EXP_MID_FULL;
		exp_low_reg = EXP_LOW_FULL;
		again_reg_addr = AGAIN_FULL;
		dgain_high_reg = DGAIN_HIGH_FULL;
		dgain_low_reg = DGAIN_LOW_FULL;
		current_integration_max = tmp_wsize_full->intg_max >> 4;
		current_fps = tmp_wsize_full->fps_fixed;
		current_vts = tmp_wsize_full->vts;
		sensor_print("[CAL_EXPGAIN] Transition from default state, default read full exposure registers\n");
		break;
	}
	switch (to_mode) {
	case SENSOR_NORMAL:
		target_fps = tmp_wsize_full->fps_fixed;
		target_vts = tmp_wsize_full->vts;
		target_one_line_ns = 1000000000 / (tmp_wsize_full->fps_fixed * tmp_wsize_full->vts);
		target_interation_max = tmp_wsize_full->vts - 5;/*here limit max */
		break;
	case SENSOR_PRERECORD:
		target_fps = tmp_wsize_preroll->fps_fixed;
		target_vts = tmp_wsize_preroll->vts;
		target_one_line_ns = 1000000000 / (tmp_wsize_preroll->fps_fixed * tmp_wsize_preroll->vts);
		target_interation_max = tmp_wsize_preroll->vts - 5;/*here limit max */
		break;
	case SENSOR_PLAYBACK_PRERECORD:
		target_one_line_ns = 0;
		target_interation_max = 0;
		break;
	default:
		sensor_err("[CAL_EXPGAIN] Invalid to_mode %d, default to full exposure time\n", to_mode);
		target_fps = tmp_wsize_full->fps_fixed;
		target_vts = tmp_wsize_full->vts;
		target_one_line_ns = 1000000000 / (tmp_wsize_full->fps_fixed * tmp_wsize_full->vts);
		target_interation_max = tmp_wsize_full->vts - 5;/*here limit max */
		break;
	}

	/*if (to_mode != SENSOR_PLAYBACK_PRERECORD) {
		uint16_t vts_reg_h, vts_reg_m, vts_reg_l;
		uint32_t vts_reg;

		sensor_read(sd, 0x301E, &vts_reg_h);
		sensor_read(sd, 0x301D, &vts_reg_m);
		sensor_read(sd, 0x301C, &vts_reg_l);
		vts_reg = ((uint32_t)vts_reg_h << 16) | ((uint32_t)vts_reg_m << 8) | ((uint32_t)vts_reg_l);
		if (vts_reg != 0) {
			current_vts = vts_reg;
			current_integration_max = current_vts - 1;
		}
		sensor_print("[CAL_EXPGAIN] current vts = %d, current_integration_max = %d\n", current_vts, current_integration_max);
	}*/

	current_one_line_ns = 1000000000 / (current_fps * current_vts);
	sensor_print("[CAL_EXPGAIN] current one line time = %u ns, target one line time = %u ns\n", current_one_line_ns, target_one_line_ns);

	/* Read exposure registers corresponding to the state */
	sensor_read(sd, exp_high_reg, &exp_reg_h);
	sensor_read(sd, exp_mid_reg, &exp_reg_m);
	sensor_read(sd, exp_low_reg, &exp_reg_l);

	/* Calculate current exposure value */
	raw_expo_reg = ((uint32_t)exp_reg_h << 16) |
					((uint32_t)exp_reg_m << 8) |
					((uint32_t)exp_reg_l);

	sensor_print("[CAL_EXPGAIN] expo_reg = 0x%06x (H:0x%02x M:0x%02x L:0x%02x)\n",
		raw_expo_reg, (uint8_t)exp_reg_h, (uint8_t)exp_reg_m, (uint8_t)exp_reg_l);

	/* Read gain registers corresponding to the state */
	sensor_read(sd, again_reg_addr, &again_reg);	/* Analog gain register */
	sensor_read(sd, dgain_low_reg, &gain_reg_l);	/* Digital gain low byte */
	sensor_read(sd, dgain_high_reg, &gain_reg_h);	/* Digital gain high byte */

	sensor_write(sd, 0x3952, 0x01);

	raw_dgain_reg = ((uint32_t)gain_reg_h << 8) | ((uint32_t)gain_reg_l);
	raw_again_reg = (uint8_t)again_reg;

	sensor_print("[CAL_EXPGAIN] gain_regs - dgain:0x%04x again:0x%02x\n", raw_dgain_reg, raw_again_reg);

	if (raw_again_reg > CV4007_AGAIN_MAX_REG) {
		sensor_print("[CAL_EXPGAIN] again reg 0x%02x > max, clamping to 0x%02x\n", raw_again_reg, CV4007_AGAIN_MAX_REG);
		raw_again_reg = CV4007_AGAIN_MAX_REG;
	}

	if (raw_dgain_reg < CV4007_DGAIN_BASE_1X) {
		sensor_print("[CAL_EXPGAIN] dgain reg 0x%04x < min, clamping to 0x%04x\n", raw_dgain_reg, CV4007_DGAIN_BASE_1X);
		raw_dgain_reg = CV4007_DGAIN_BASE_1X;
	}

	/* Convert exposure register to actual lines */
	if (raw_expo_reg > current_integration_max) {
		sensor_err("[CAL_EXPGAIN] invalid expo_reg %u > current_integration_max %u\n", raw_expo_reg, current_integration_max);
		// return -EINVAL;
		raw_expo_reg = current_integration_max;
	}

	if (from_mode == SENSOR_PRERECORD) {
		current_expo_lines = raw_expo_reg;
		sensor_print("[CAL_EXPGAIN] expo_lines = %u lines\n", current_expo_lines);
	} else {
		current_expo_lines = current_integration_max - raw_expo_reg;
		sensor_print("[CAL_EXPGAIN] expo_lines = %u - %u = %u lines\n", current_integration_max, raw_expo_reg, current_expo_lines);
	}

	if (current_expo_lines > UINT32_MAX / current_one_line_ns) {
		sensor_err("[CAL_EXPGAIN] overflow risk in expo_ns calculation\n");
		return -EINVAL;
	}

	expo_ns = current_expo_lines * current_one_line_ns;
	sensor_print("[CAL_EXPGAIN] expo_ns = %u lines * %u ns/line = %u ns\n", current_expo_lines, current_one_line_ns, expo_ns);

	/* Formula: again = 256 / (256 - again_reg) */
	if (raw_again_reg >= 256) {
		sensor_err("[CAL_EXPGAIN] invalid again_reg %u >= 256\n", raw_again_reg);
		return -EINVAL;
	}

	again_denominator = 256 - raw_again_reg;
	if (again_denominator == 0) {
		sensor_print("[CAL_EXPGAIN] again denominator is 0, using max gain\n");
		again_q16 = Q16_FROM_INT(256);
	} else {
		again_q16 = Q16_DIV(256, again_denominator);
	}

	sensor_print("[CAL_EXPGAIN] again_q16 = 0x%08x\n", again_q16);

	/* Formula: dgain = dgain_reg / 0x40 */
	if (raw_dgain_reg == 0) {
		sensor_err("invalid dgain_reg is 0\n");
		return -EINVAL;
	}

	dgain_q16 = Q16_DIV(raw_dgain_reg, 0x40);
	sensor_print("[CAL_EXPGAIN] dgain_q16 = 0x%08x\n", dgain_q16);

	total_gain_q16 = Q16_MULT(again_q16, dgain_q16);
	sensor_print("[CAL_EXPGAIN] total_gain_q16 = 0x%08x\n", total_gain_q16);

	//save result
	ae_result->save_expo_ns = expo_ns;
	ae_result->save_total_gain_q16 = total_gain_q16;

	if (target_one_line_ns == 0) {
		sensor_print("[CAL_EXPGAIN] save_expo_ns: %u, save_total_gain_q16: 0x%08x\n",
			ae_result->save_expo_ns, ae_result->save_total_gain_q16);
		return 0;
	}

	/* Check for overflow in multiplication */
	if (target_interation_max > UINT32_MAX / target_one_line_ns) {
		sensor_err("[CAL_EXPGAIN] overflow risk in target_max_ns calculation\n");
		return -EINVAL;
	}

	ae_transition_handler(from_mode, to_mode, target_fps, target_vts, ae_result);

	return 0;
}

static int cv4007_write_exposure_gain(struct v4l2_subdev *sd, struct sensor_win_size *tmp_wsize_full,
			struct sensor_win_size *tmp_wsize_preroll, struct ae_calculation_result *ae_result)
{
	struct sensor_info *info = to_state(sd);
	uint16_t exp_en_wr_reg;
	uint16_t exp_high_reg, exp_mid_reg, exp_low_reg;
	uint16_t again_reg_addr, dgain_high_reg, dgain_low_reg;
	uint16_t target_vts, target_fps;
	uint16_t wr_en = 0;

	enum sensor_prerecord_mode_t from_mode = info->prerecord_mode_last;
	enum sensor_prerecord_mode_t to_mode = info->prerecord_mode;

	sensor_print("[SET_EXPGAIN] State transition %d -> %d\n", from_mode, to_mode);
	switch (to_mode) {
	case SENSOR_NORMAL:
		/* Write to full mode gain registers */
		wr_en = 0x1;
		exp_high_reg = EXP_HIGH_FULL;
		exp_mid_reg = EXP_MID_FULL;
		exp_low_reg = EXP_LOW_FULL;
		again_reg_addr = AGAIN_FULL;
		dgain_high_reg = DGAIN_HIGH_FULL;
		dgain_low_reg = DGAIN_LOW_FULL;
		target_vts = tmp_wsize_full->vts;
		target_fps = tmp_wsize_full->fps_fixed;
		if (from_mode == SENSOR_PLAYBACK_PRERECORD) {
			/* Use the extracted function to handle playback transition */
			ae_transition_handler(from_mode, to_mode, target_fps, target_vts, ae_result);
			sensor_print("[SET_EXPGAIN] Playback transition to NORMAL handled by extracted function\n");
		}
		sensor_print("[SET_EXPGAIN] Write to full mode exp&gain val, (%d,%d.%lu)\n",
				 ae_result->target_exposure_lines, Q16_INT_PART(ae_result->target_gain_q16), Q16_FRAC_PART(ae_result->target_gain_q16));
		break;
	case SENSOR_PRERECORD:
		/* Write to prerecord mode gain registers */
		wr_en = 0x1;
		exp_en_wr_reg = EXP_EN_WR_PRERECORD;
		exp_high_reg = EXP_HIGH_WR_PRERECORD;
		exp_mid_reg = EXP_MID_WR_PRERECORD;
		exp_low_reg = EXP_LOW_WR_PRERECORD;
		again_reg_addr = AGAIN_PRERECORD;
		dgain_high_reg = DGAIN_HIGH_PRERECORD;
		dgain_low_reg = DGAIN_LOW_PRERECORD;
		target_vts = tmp_wsize_preroll->vts;
		target_fps = tmp_wsize_preroll->fps_fixed;
		if (from_mode == SENSOR_PLAYBACK_PRERECORD) {
			ae_transition_handler(from_mode, to_mode, target_fps, target_vts, ae_result);
		}
		sensor_print("[SET_EXPGAIN] Write to prerecord mode exp&gain val, (%d,%d.%lu)\n",
				ae_result->target_exposure_lines, Q16_INT_PART(ae_result->target_gain_q16), Q16_FRAC_PART(ae_result->target_gain_q16));
		break;
	case SENSOR_PLAYBACK_PRERECORD:
		/* Readback mode, write to playback mode gain registers */
		sensor_print("[SET_EXPGAIN] SENSOR_PLAYBACK_PRERECORD do not set ae\n");
		return 0;
		break;
	default:
		/* Default: write to full mode gain registers */
		wr_en = 0x1;
		exp_high_reg = EXP_HIGH_FULL;
		exp_mid_reg = EXP_MID_FULL;
		exp_low_reg = EXP_LOW_FULL;
		again_reg_addr = AGAIN_FULL;
		dgain_high_reg = DGAIN_HIGH_FULL;
		dgain_low_reg = DGAIN_LOW_FULL;
		target_vts = tmp_wsize_full->vts;
		sensor_print("[SET_EXPGAIN] Write to default mode gain registers\n");
		break;
	}

	uint32_t exposure_lines = ae_result->target_exposure_lines;
	uint32_t expo_reg = target_vts - exposure_lines;
	sensor_print("[SET_EXPGAIN] Exposure calc: exposure_lines=%u, expo_reg=%u, vts=%u\n",
		exposure_lines, expo_reg, target_vts);

	if (wr_en)
		sensor_write(sd, exp_en_wr_reg, (uint16_t)wr_en);

	sensor_write(sd, exp_low_reg, (uint16_t)(expo_reg & 0xff));
	sensor_write(sd, exp_mid_reg, (uint16_t)((expo_reg >> 8) & 0xff));
	sensor_write(sd, exp_high_reg, (uint16_t)((expo_reg >> 16) & 0xff));

	sensor_print("[SET_EXPGAIN] Exposure registers written: H=0x%02x M=0x%02x L=0x%02x\n",
		(uint8_t)((expo_reg >> 16) & 0xff), (uint8_t)((expo_reg >> 8) & 0xff), (uint8_t)(expo_reg & 0xff));

	// Calculate gain register values
	uint32_t gain_tmp = Q16_TO_GAIN_INT(ae_result->target_gain_q16);
	sensor_print("[SET_EXPGAIN] Gain calc: gain_q16=0x%08x -> gain_tmp=%u\n",
		ae_result->target_gain_q16, gain_tmp);

	uint8_t again_reg;
	uint16_t dgain_reg;

	if (gain_tmp <= 64) {
		// Pure analog gain
		if (gain_tmp <= 1)
			gain_tmp = 1;
		again_reg = 256 - (256 / gain_tmp);
		dgain_reg = 64;
		sensor_print("[SET_EXPGAIN] Using analog gain: gain_tmp=%u, again_reg=%u, dgain_reg=%u\n",
			gain_tmp, again_reg, dgain_reg);
	} else {
		again_reg = 252;
		dgain_reg = gain_tmp;
		sensor_print("[SET_EXPGAIN] Using digital gain: again_reg=%u (max), dgain_reg=%u\n",
			again_reg, dgain_reg);
	}

	sensor_write(sd, again_reg_addr, again_reg);
	sensor_write(sd, dgain_low_reg, dgain_reg & 0xff);
	sensor_write(sd, dgain_high_reg, (dgain_reg >> 8) & 0xff);

	sensor_print("[SET_EXPGAIN] Gain registers written: AGAIN=0x%02x DGAIN_H=0x%02x DGAIN_L=0x%02x\n",
		again_reg, (uint8_t)((dgain_reg >> 8) & 0xff), (uint8_t)(dgain_reg & 0xff));

	return 0;
}

static int detect_is_preroll_active(struct v4l2_subdev *sd)
{
	int ret = 0;
	uint16_t reg_30d0, reg_34c5;

	ret = sensor_read(sd, 0x30D0, &reg_30d0);
	if (ret < 0) {
		sensor_err("Failed to read register 0x30D0, ret=%d\n", ret);
		return 0;
	}

	ret = sensor_read(sd, 0x34C5, &reg_34c5);
	if (ret < 0) {
		sensor_err("Failed to read register 0x34C5, ret=%d\n", ret);
		return 0;
	}

	if (reg_30d0 == 0x01 && reg_34c5 == 0x02) {
		sensor_print("Sensor is in preroll state: 0x30D0=0x%02x, 0x34C5=0x%02x\n", reg_30d0, reg_34c5);
		return 1;
	} else {
		sensor_print("Sensor is not in preroll state: 0x30D0=0x%02x, 0x34C5=0x%02x\n", reg_30d0, reg_34c5);
		return 0;
	}
}

static int detect_is_psram_active(struct v4l2_subdev *sd)
{
	int ret = 0;
	uint16_t reg = 0x0;

	ret = sensor_write(sd, 0x34DC, 0x1);
	if (ret < 0) {
		sensor_err("Failed to write register 0x34DC, ret=%d\n", ret);
		return ret;
	}

	ret = sensor_read(sd, 0x34e4, &reg);
	if (ret < 0) {
		sensor_err("Failed to read register 0x34C5, ret=%d\n", ret);
		return ret;
	}

	if (reg == 0x08) {
		return 0;
	} else {
		return -1;
	}
}

static int preroll_normal_full(struct v4l2_subdev *sd, struct sensor_preroll_cfg *preroll_cfg)
{
	int ret = 0;
	struct sensor_info *info = to_state(sd);
	struct sensor_win_size *tmp_wsize_preroll, *tmp_wsize_full;
	uint32_t preroll_boot_index;
	struct sensor_preroll_cfg *user_cfg = preroll_cfg;

	if (0 == info->prerecord_mode_last) {
		return 0;
	}

	preroll_boot_index = user_cfg->resolution_idx;
	if (preroll_boot_index >= ARRAY_SIZE(sensor_preroll_formats) || preroll_boot_index >= ARRAY_SIZE(sensor_full_formats)) {
		preroll_boot_index = 0;
		sensor_err("[NORMAL] Invalid resolution_idx: %d, using default 0\n", user_cfg->resolution_idx);
	}
	tmp_wsize_preroll = &sensor_preroll_formats[preroll_boot_index];
	tmp_wsize_full = &sensor_full_formats[preroll_boot_index];

	/* ============== AE INFO CALCULATION ============== */
	ret = calculate_ae_info(sd, tmp_wsize_full, tmp_wsize_preroll, &ae_result);
	if (ret < 0) {
		sensor_err("[NORMAL] AE calculation failed, ret=%d\n", ret);
		return ret;
	}

	// read PSRAM final address if needed
	if (!psram_state.is_get_finaladdr && (psram_state.cached_frame_cnt <= 0 || psram_state.is_preroll_active)) {
		cv4007_read_psram_final_addr(sd, &psram_state.preroll_final_addr);
		psram_state.is_get_finaladdr = true;
	} else {
		sensor_print("[NORMAL] not get final_addr: is_get_finaladdr:%d, cached_frame_cnt:%d, is_preroll_active:%d\n",
					  psram_state.is_get_finaladdr, psram_state.cached_frame_cnt, psram_state.is_preroll_active);
	}

#if USE_KERNEL_TIME
	if (psram_state.is_preroll_active) {
		psram_state.is_preroll_active = false;
		psram_state.preroll_end_time = ktime_get();
	}
#endif

	if (info->prerecord_mode_last == SENSOR_PRERECORD) {
		sensor_write(sd, 0x3000, 0x01);
		usleep_range(30000, 31000);
	}

	ret = cv4007_reset(sd);
	ret = cv4007_sensor_write_array(sd, normal_prerecord_2560_1440_10_regs,
			ARRAY_SIZE(normal_prerecord_2560_1440_10_regs));

	if (ret < 0) {
		sensor_err("write normal_regs error\n");
		return ret;
	} else {
		sensor_print("normal_regs success\n");
	}

	/* ============== SET EXPOSURE GAIN ============== */
	ret = cv4007_write_exposure_gain(sd, tmp_wsize_full, tmp_wsize_preroll, &ae_result);
	if (ret < 0) {
		sensor_err("[NORMAL] Failed to write exposure and gain registers, ret=%d\n", ret);
		return ret;
	}

	sensor_write(sd, 0x3000, 0x00);  // stream on
	return ret;
}

static int cv4007_set_fps_psram_write(struct v4l2_subdev *sd, int set_fps, struct sensor_win_size *tmp_wsize_preroll)
{
	int ret = 0;
	unsigned char  rdval_h, rdval_m, rdval_l;
	uint32_t cv4007_frame_length;

	cv4007_frame_length = tmp_wsize_preroll->pclk/set_fps/tmp_wsize_preroll->hts;

	rdval_h = (unsigned char)((0x0f0000 & cv4007_frame_length) >> 16);
	rdval_m = (unsigned char)((0x00ff00 & cv4007_frame_length) >> 8);
	rdval_l = (unsigned char)((0x0000ff & cv4007_frame_length));

	ret |= sensor_write(sd, 0x301E, rdval_h);
	ret |= sensor_write(sd, 0x301D, rdval_m);
	ret |= sensor_write(sd, 0x301C, rdval_l);

	sensor_print("[WRITE_PSRAM] cv4007_frame_length: %d(h:0x%02x,m:0x%02x,l:0x%02x), set psram fps: %d", cv4007_frame_length, rdval_h, rdval_m, rdval_l, set_fps);
	return ret;
}

static int cv4007_calculate_fps_psram_readback(struct v4l2_subdev *sd, int set_fps, struct sensor_win_size *tmp_wsize_preroll, uint32_t *frame_length)
{
	int final_fps = set_fps;
	struct sensor_win_size *target_wsize = NULL;
	int i;

	for (i = 0; i < ARRAY_SIZE(sensor_win_sizes); i++) {
		if (sensor_win_sizes[i].width == tmp_wsize_preroll->width &&
			sensor_win_sizes[i].height == tmp_wsize_preroll->height) {
			target_wsize = &sensor_win_sizes[i];
			sensor_print("[READBACK_PSRAM] found matching sensor_win_size: pclk=%d, hts=%d\n", target_wsize->pclk, target_wsize->hts);
			break;
		}
	}

	if (!target_wsize) {
		sensor_err("[READBACK_PSRAM] failed to find matching sensor_win_size by resolution (w=%d, h=%d), skip fps setting\n",
			tmp_wsize_preroll->width, tmp_wsize_preroll->height);
		return -EINVAL;
	}

	if (final_fps <= 0) {
		final_fps = target_wsize->fps_fixed;
		sensor_print("[READBACK_PSRAM] Invalid set_fps: %d, using default fps_fixed: %d\n", set_fps, final_fps);
	}

	*frame_length = target_wsize->pclk/final_fps/target_wsize->hts;

	return 0;
}

static int cv4007_set_fps_psram_readback(struct v4l2_subdev *sd, uint32_t frame_length, int final_fps)
{
	int ret = 0;
	unsigned char rdval_h, rdval_m, rdval_l;

	rdval_h = (unsigned char)((0x0f0000 & frame_length) >> 16);
	rdval_m = (unsigned char)((0x00ff00 & frame_length) >> 8);
	rdval_l = (unsigned char)((0x0000ff & frame_length));

	ret |= sensor_write(sd, 0x301E, rdval_h);
	ret |= sensor_write(sd, 0x301D, rdval_m);
	ret |= sensor_write(sd, 0x301C, rdval_l);

	sensor_print("[READBACK_PSRAM] cv4007_frame_length:%d(h:0x%02x,m:0x%02x,l:0x%02x), set psram fps: %d\n", frame_length, rdval_h, rdval_m, rdval_l, final_fps);
	return ret;
}

static int preroll_psram_write(struct v4l2_subdev *sd, struct sensor_preroll_cfg *preroll_cfg)
{
	int ret = 0;
	struct sensor_info *info = to_state(sd);
	uint32_t psram_final_addr = 0;
	struct sensor_win_size *tmp_wsize_preroll, *tmp_wsize_full;
	uint32_t preroll_boot_index;
	struct sensor_preroll_cfg *user_cfg = preroll_cfg;

	preroll_boot_index = user_cfg->resolution_idx;
	if (preroll_boot_index >= ARRAY_SIZE(sensor_preroll_formats) || preroll_boot_index >= ARRAY_SIZE(sensor_full_formats)) {
		preroll_boot_index = 0;
		sensor_err("[WRITE_PSRAM] Invalid resolution_idx: %d, using default 0\n", user_cfg->resolution_idx);
	}
	tmp_wsize_preroll = &sensor_preroll_formats[preroll_boot_index];
	tmp_wsize_full = &sensor_full_formats[preroll_boot_index];
	sensor_print("[WRITE_PSRAM] preroll_boot_index:%d\n", preroll_boot_index);

	if (user_cfg->frame_cnt <= 1) {
		user_cfg->frame_cnt = 1;
		sensor_err("[WRITE_PSRAM] user set invalid frame_cnt 0, modify it to 1!!!\n");
	}
	if (user_cfg->preroll_fps == 0) {
		user_cfg->preroll_fps = 5;
		sensor_err("[WRITE_PSRAM] preroll_fps is 0, default to 5 fps!!!\n");
	}

	psram_state.cached_frame_cnt = user_cfg->frame_cnt;
	tmp_wsize_preroll->fps_fixed = user_cfg->preroll_fps;
	tmp_wsize_preroll->vts = tmp_wsize_preroll->pclk/user_cfg->preroll_fps/tmp_wsize_preroll->hts;
	tmp_wsize_preroll->intg_max = (tmp_wsize_preroll->vts - 5) << 4;

	psram_final_addr = CV4007_PSRAM_SIZE_BYTES;

	// check if calculated address exceeds PSRAM capacity
	if (psram_final_addr > CV4007_PSRAM_SIZE_BYTES) {
		uint32_t max_frames;
#if PREROLL_RAW8
		max_frames = CV4007_PSRAM_SIZE_BYTES / (tmp_wsize_preroll->width * tmp_wsize_preroll->height * 1);
#else
		max_frames = CV4007_PSRAM_SIZE_BYTES / (tmp_wsize_preroll->width * tmp_wsize_preroll->height * 10 / 8);
#endif

		if (max_frames == 0) {
			max_frames = 1;
		}

		user_cfg->frame_cnt = max_frames;
		psram_state.cached_frame_cnt = max_frames;

		sensor_err("[WRITE_PSRAM] requested frames exceed PSRAM capacity. adjusted to %d frames (PSRAM size: %d MB)\n",
					max_frames, CV4007_PSRAM_SIZE_MB);
	}

	psram_final_addr -= 1;
	sensor_print("[WRITE_PSRAM] psram_final_addr:%d, fnt:%d, w:%d, h:%d, PSRAM_SIZE:%dMB\n",
		psram_final_addr, user_cfg->frame_cnt, tmp_wsize_preroll->width, tmp_wsize_preroll->height, CV4007_PSRAM_SIZE_MB);

	/* ============== AE INFO CALCULATION ============== */
	ret = calculate_ae_info(sd, tmp_wsize_full, tmp_wsize_preroll, &ae_result);
	if (ret < 0) {
		sensor_err("[WRITE_PSRAM] AE calculation failed, ret=%d\n", ret);
		return ret;
	}

	if (info->prerecord_mode_last == SENSOR_PRERECORD) {
		sensor_write(sd, 0x3000, 0x01);
		usleep_range(30000, 31000);
	}

	/* ====================== PSRAM WRITE ====================== */
	ret = cv4007_reset(sd);

	ret = cv4007_sensor_write_array(sd, cv4007iot_preroll_1280x720_5fps_write_opi_psram,
			 ARRAY_SIZE(cv4007iot_preroll_1280x720_5fps_write_opi_psram));
	if (ret < 0) {
		sensor_err("[WRITE_PSRAM] write prerecord_regs error\n");
		return ret;
	} else {
		sensor_print("[WRITE_PSRAM] write prerecord_regs success\n");
	}

	cv4007_set_fps_psram_write(sd, user_cfg->preroll_fps, tmp_wsize_preroll);

	cv4007_set_psram_final_addr(sd, psram_final_addr);

	cv4007_set_preroll_max_frame(cv4007iot_psram_full_flag_seq, user_cfg->frame_cnt, ARRAY_SIZE(cv4007iot_psram_full_flag_seq));

	ret = cv4007_sensor_write_array(sd, cv4007iot_psram_full_flag_seq,
		 ARRAY_SIZE(cv4007iot_psram_full_flag_seq));

	/* ============== MOTION DETECTION ============== */
	if (!user_cfg || user_cfg->md_enable) {
		ret = cv4007_sensor_write_array(sd, cv4007iot_config_regs_motion_detection,
		 ARRAY_SIZE(cv4007iot_config_regs_motion_detection));
		sensor_print("[WRITE_PSRAM] Motion detection sequence completed\n");
	}

	/* ============== SET EXPOSURE GAIN ============== */
	// ret = cv4007_write_exposure_gain(sd, tmp_wsize_full, tmp_wsize_preroll, &ae_result);
	// if (ret < 0) {
	// 	sensor_err("[WRITE_PSRAM] Failed to write exposure and gain registers, ret=%d\n", ret);
	// 	return ret;
	// }

	sensor_write(sd, 0x3000, 0x00);  // stream on

	// set preroll active flag and record start time
	psram_state.is_preroll_active = true;
	psram_state.is_get_finaladdr = false;
#if USE_KERNEL_TIME
	psram_state.preroll_start_time = ktime_get();
	psram_state.preroll_end_time = psram_state.preroll_start_time;
#endif

	ret = sensor_write(sd, 0x3068, 0x45);/* interrupt config psram full from vsync*/

	return ret;
}

static bool is_psram_overwritten_by_time(struct sensor_win_size *tmp_wsize_preroll, uint16_t usr_frame_cnt, s64 preroll_cost_time)
{
	bool result = false;
	uint16_t max_frame_time = usr_frame_cnt * 1000 / tmp_wsize_preroll->fps_fixed;

	if (preroll_cost_time > max_frame_time)
		result = true;

	return result;
}

static bool is_psram_overwritten_by_size(struct sensor_win_size *tmp_wsize_preroll, uint32_t final_addr)
{
	bool result = true;
	uint32_t frame_size;

#if PREROLL_RAW8
	frame_size = tmp_wsize_preroll->width * tmp_wsize_preroll->height * 1; // RAW8 8bit
#else
	frame_size = tmp_wsize_preroll->width * tmp_wsize_preroll->height * 10 / 8; // RAW10 10bit
#endif

	sensor_print("[READBACK_PSRAM] checking if psram overwritten: final_addr=0x%x, frame_size=0x%x\n", final_addr, frame_size);
	if ((final_addr + 1) % frame_size == 0 || final_addr == 0)
		result = false;

	return result;
}

static int cv4007_set_psram_final_addr_with_region(struct v4l2_subdev *sd, bool is_overwritten, uint32_t usr_frame_addr, uint32_t final_addr)
{

	int ret = 0;
	uint32_t start_addr, end_addr;
	uint32_t last_addr = psram_state.preroll_final_addr;

	if (is_overwritten) {
		end_addr = last_addr;
		if (usr_frame_addr > last_addr)
			start_addr = final_addr - usr_frame_addr + last_addr + 1;
		else
			start_addr = last_addr - usr_frame_addr;
	} else {
		start_addr = 0;
		final_addr = last_addr;
		if (usr_frame_addr >= final_addr)
			end_addr = final_addr;
		else
			end_addr = usr_frame_addr;
	}

	sensor_print("[READBACK_PSRAM] start_addr:0x%08x, end_addr:0x%08x, last_addr:0x%08x, usr_addr:0x%08x, final_addr:0x%08x!!!\n", start_addr, end_addr, last_addr, usr_frame_addr, final_addr);

	SET_SENSOR_ARRAY_VALUE_U32(cv4007iot_config_psram_rd_start_addr, start_addr);
	SET_SENSOR_ARRAY_VALUE_U32(cv4007iot_config_psram_rd_end_addr, end_addr);

	cv4007_set_psram_final_addr(sd, final_addr);

	ret = cv4007_sensor_write_array(sd, cv4007iot_config_psram_rd_start_addr,
			 ARRAY_SIZE(cv4007iot_config_psram_rd_start_addr));

	ret = cv4007_sensor_write_array(sd, cv4007iot_config_psram_rd_end_addr,
			 ARRAY_SIZE(cv4007iot_config_psram_rd_end_addr));

	return ret;
}

static int preroll_psram_readback(struct v4l2_subdev *sd, struct sensor_preroll_cfg *preroll_cfg)
{
	int ret = 0;
	struct sensor_info *info = to_state(sd);
	struct sensor_win_size *tmp_wsize_preroll, *tmp_wsize_full;
	uint32_t usr_frame_addr = 0, final_addr = 0;
	uint32_t preroll_boot_index;
	struct sensor_preroll_cfg *user_cfg = preroll_cfg;

	if (info->prerecord_mode_last == 0 && psram_state.is_get_finaladdr == false) {
		if (detect_is_preroll_active(sd)) {
			psram_state.is_preroll_active = true;
		} else {
			sensor_err("preroll not active!!!, maybe first power-on, never entered preroll, readback fail!\n");
			return -1;
		}
	}

	preroll_boot_index = user_cfg->resolution_idx;
	if (preroll_boot_index >= ARRAY_SIZE(sensor_preroll_formats) || preroll_boot_index >= ARRAY_SIZE(sensor_full_formats)) {
		preroll_boot_index = 0;
		sensor_err("[READBACK_PSRAM] invalid resolution_idx: %d, using default 0\n", user_cfg->resolution_idx);
	}

	tmp_wsize_preroll = &sensor_preroll_formats[preroll_boot_index];
	tmp_wsize_full = &sensor_full_formats[preroll_boot_index];
	final_addr = CV4007_PSRAM_SIZE_BYTES;

	/* ============== FPS CALCULATION ============== */
	int final_fps = user_cfg->readback_fps;
	uint32_t cv4007_frame_length = 0;
	ret = cv4007_calculate_fps_psram_readback(sd, user_cfg->readback_fps, tmp_wsize_preroll, &cv4007_frame_length);
	if (ret < 0) {
		sensor_err("[READBACK_PSRAM] fps calculation failed, ret=%d\n", ret);
		return ret;
	}

	/* ============== AE INFO CALCULATION ============== */
	ret = calculate_ae_info(sd, tmp_wsize_full, tmp_wsize_preroll, &ae_result);
	if (ret < 0) {
		sensor_err("[WRITE_PSRAM] ae calculation failed, ret=%d\n", ret);
		return ret;
	}

	if (psram_state.cached_frame_cnt > 0) {
		if (user_cfg->frame_cnt > psram_state.cached_frame_cnt) {
			sensor_err("[READBACK_PSRAM] requested frame count %d exceeds cached frame count %d, adjusting to %d\n",
				user_cfg->frame_cnt, psram_state.cached_frame_cnt, psram_state.cached_frame_cnt);
			user_cfg->frame_cnt = psram_state.cached_frame_cnt;
		}
		if (!psram_state.is_get_finaladdr && psram_state.is_preroll_active) {
				cv4007_read_psram_final_addr(sd, &psram_state.preroll_final_addr);
				psram_state.is_get_finaladdr = true;
		}
	} else {
		if (psram_state.is_get_finaladdr) {
			psram_state.is_overwritten = is_psram_overwritten_by_size(tmp_wsize_preroll, psram_state.preroll_final_addr);
			if (!psram_state.is_overwritten) {
#if PREROLL_RAW8
				psram_state.cached_frame_cnt = (uint32_t)((psram_state.preroll_final_addr + 1) / (tmp_wsize_preroll->width * tmp_wsize_preroll->height * 1));
#else
				psram_state.cached_frame_cnt = (uint32_t)(psram_state.preroll_final_addr + 1) / (tmp_wsize_preroll->width * tmp_wsize_preroll->height * 10 / 8);
#endif
				sensor_print("[READBACK_PSRAM] cal cached_frame_cnt %d\n", psram_state.cached_frame_cnt);
			} else {
				psram_state.cached_frame_cnt = user_cfg->frame_cnt;
				sensor_print("[READBACK_PSRAM] setting cached frame count to %d (user_cfg->frame_cnt: %d) - possible power-off reboot scenario\n", psram_state.cached_frame_cnt, user_cfg->frame_cnt);
			}
		} else {
				psram_state.cached_frame_cnt = user_cfg->frame_cnt;
				sensor_print("[READBACK_PSRAM] setting cached frame count to %d (user_cfg->frame_cnt: %d) - possible power-off reboot scenario\n", psram_state.cached_frame_cnt, user_cfg->frame_cnt);
		}
		if (!psram_state.is_get_finaladdr  && psram_state.is_preroll_active) {
				cv4007_read_psram_final_addr(sd, &psram_state.preroll_final_addr);
				psram_state.is_get_finaladdr = true;
		}
	}

#if PREROLL_RAW8
	usr_frame_addr = user_cfg->frame_cnt * tmp_wsize_preroll->width * tmp_wsize_preroll->height * 1 ; //RAW8 8bit
#else
	usr_frame_addr = user_cfg->frame_cnt * tmp_wsize_preroll->width * tmp_wsize_preroll->height * 10 / 8 ; //RAW10 10bit
#endif

	if (usr_frame_addr == 0 || final_addr == 0) {
		sensor_err("[READBACK_PSRAM] addr error, usr_frame_addr:0x%08x, final_addr:0x%08x\n", usr_frame_addr, final_addr);
		return -1;
	}
	usr_frame_addr -= 1;
	final_addr -= 1;

	sensor_print("[READBACK_PSRAM] usr_frame_addr:0x%08x, final_addr:0x%08x, cached_fnt:%d, usr_fnt:%d, w:%d, h:%d", usr_frame_addr, final_addr, psram_state.cached_frame_cnt, user_cfg->frame_cnt, tmp_wsize_preroll->width, tmp_wsize_preroll->height);

#if USE_KERNEL_TIME
	if (psram_state.is_preroll_active) {
		psram_state.is_preroll_active = false;
		psram_state.preroll_end_time = ktime_get();
	}
#endif

	/* ============== PSRAM READBACK ============== */
	ret = cv4007_reset(sd);

#if USE_KERNEL_TIME
	if (psram_state.preroll_end_time.tv64 <= psram_state.preroll_start_time.tv64) {
		sensor_err("[READBACK_PSRAM] invalid preroll time range: end_time (%lld ns) <= start_time (%lld ns)\n",
				ktime_to_ns(psram_state.preroll_end_time), ktime_to_ns(psram_state.preroll_start_time));
		psram_state.preroll_end_time = ktime_add_ns(psram_state.preroll_start_time, 1);
	}

	psram_state.is_overwritten = is_psram_overwritten_by_time(tmp_wsize_preroll, user_cfg->frame_cnt,
		ktime_ms_delta(psram_state.preroll_end_time, psram_state.preroll_start_time));
	sensor_print("[READBACK_PSRAM] is_overwritten = %d, judge by time\n", psram_state.is_overwritten);
#else
	psram_state.is_overwritten = is_psram_overwritten_by_size(tmp_wsize_preroll, psram_state.preroll_final_addr);
	sensor_print("[READBACK_PSRAM] is_overwritten = %d, judge by size\n", psram_state.is_overwritten);
#endif

	ret = cv4007_sensor_write_array(sd, cv4007iot_init_regs_1280X720_120fps_read_opi_psram_to_mipi,
			 ARRAY_SIZE(cv4007iot_init_regs_1280X720_120fps_read_opi_psram_to_mipi));
	if (ret < 0) {
		sensor_err("[READBACK_PSRAM] write playback prerecord_regs error\n");
		return ret;
	} else {
		sensor_print("[READBACK_PSRAM] write playback prerecord_regs sucess\n");
	}

	if (cv4007_frame_length != 0)
		cv4007_set_fps_psram_readback(sd, cv4007_frame_length, final_fps);

	ret = cv4007_set_psram_final_addr_with_region(sd, psram_state.is_overwritten, usr_frame_addr, final_addr);

	ret = sensor_write(sd, 0x3000, 0x00);
	return ret;
}

static int sensor_s_prerecord(struct v4l2_subdev *sd, struct sensor_preroll_cfg *preroll_cfg)
{
	int ret;
	struct sensor_info *info = to_state(sd);

	switch (preroll_cfg->preroll_mode) {
	case SENSOR_NORMAL:
		sensor_print("normal mode\n");
		info->prerecord_mode = SENSOR_NORMAL;
		ret = preroll_normal_full(sd, preroll_cfg);
		if (ret < 0) {
			sensor_err("preroll_normal_full failed, ret=%d\n", ret);
		}
		info->prerecord_mode_last = SENSOR_NORMAL;
		break;
	case SENSOR_PRERECORD:
		sensor_print("prerecord mode\n");
		info->prerecord_mode = SENSOR_PRERECORD;
		ret = preroll_psram_write(sd, preroll_cfg);
		if (ret < 0) {
			sensor_err("preroll_psram_write failed, ret=%d\n", ret);
		}
		info->prerecord_mode_last = SENSOR_PRERECORD;
		break;
	case SENSOR_PLAYBACK_PRERECORD:
		sensor_print("playback prerecord mode\n");
		info->prerecord_mode = SENSOR_PLAYBACK_PRERECORD;
		ret = preroll_psram_readback(sd, preroll_cfg);
		if (ret < 0) {
			sensor_err("preroll_psram_readback failed, ret=%d\n", ret);
		}
		info->prerecord_mode_last = SENSOR_PLAYBACK_PRERECORD;
		break;
	}

	return ret;
};

static int sensor_g_is_preroll_active(struct v4l2_subdev *sd, bool *is_preroll_active)
{
	if (psram_state.is_preroll_active || detect_is_preroll_active(sd)) {
		*is_preroll_active = true;
	} else {
		*is_preroll_active = false;
	}
	sensor_print("[GET_ACTIVE] get is_preroll_active is %d\n", *is_preroll_active);

	return 0;
}

static int sensor_s_preroll_final_addr(struct v4l2_subdev *sd, unsigned int *preroll_final_addr)
{
	struct sensor_win_size *tmp_wsize_preroll;

	if (*preroll_final_addr == 0 || *preroll_final_addr >= CV4007_PSRAM_SIZE_BYTES) {
		sensor_err("[SET_FINAL_ADDR] bad final_adder : 0x%08x\n", *preroll_final_addr);
		return -1;
	}

	psram_state.preroll_final_addr = *preroll_final_addr;
	psram_state.is_preroll_active = true;
	psram_state.is_get_finaladdr = true;
	tmp_wsize_preroll = &sensor_preroll_formats[0];

	psram_state.is_overwritten = is_psram_overwritten_by_size(tmp_wsize_preroll, psram_state.preroll_final_addr);
	sensor_print("[SET_FINAL_ADDR] set preroll final addr sucess\n");
	sensor_print("[SET_FINAL_ADDR] is_overwritten = %d, judge by size\n", psram_state.is_overwritten);
	return 0;
}

static int sensor_g_fps(struct v4l2_subdev *sd, struct sensor_fps *fps)
{
	struct sensor_info *info = to_state(sd);
	struct sensor_win_size *wsize = info->current_wins;
	data_type frame_length = 0;
	unsigned int act_vts = 0;

	sensor_read(sd, 0x301E, &frame_length);
	act_vts = frame_length << 16;
	sensor_read(sd, 0x301D, &frame_length);
	act_vts |= frame_length << 8;
	sensor_read(sd, 0x301C, &frame_length);
	act_vts |= frame_length;

	fps->fps = wsize->pclk / (wsize->hts * act_vts);
	sensor_dbg("fps = %d\n", fps->fps);

	return 0;
}

static int sensor_g_exp(struct v4l2_subdev *sd, __s32 *value)
{
	struct sensor_info *info = to_state(sd);
	*value = info->exp;
	sensor_dbg("sensor_get_exposure = %d\n", info->exp);
	return 0;
}

static int sensor_s_exp(struct v4l2_subdev *sd, unsigned int exp_val)
{
	struct sensor_info *info = to_state(sd);
	unsigned int frame_length = 0;
	data_type frame_length_tmp = 0;

	unsigned int shutter0 = 0;
	unsigned int shutter0_high = 0, shutter0_mid = 0, shutter0_low = 0;

	sensor_read(sd, 0x301E, &frame_length_tmp);
	frame_length = frame_length_tmp << 16;
	sensor_read(sd, 0x301D, &frame_length_tmp);
	frame_length |= frame_length_tmp << 8;
	sensor_read(sd, 0x301C, &frame_length_tmp);
	frame_length |= frame_length_tmp;

	shutter0 = frame_length - (exp_val >> 4) ;

	if (shutter0 <= 5)
		shutter0 = 5;

	shutter0_low =  (unsigned char)((0x0000ff & shutter0));
	shutter0_mid =  (unsigned char)((0x00ff00 & shutter0) >> 8);
	shutter0_high = (unsigned char)((0x0f0000 & shutter0) >> 16);

	sensor_write(sd, EXP_LOW_FULL, shutter0_low);
	sensor_write(sd, EXP_MID_FULL, shutter0_mid);
	sensor_write(sd, EXP_HIGH_FULL, shutter0_high);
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
	1024, 1092, 1170, 1260, 1365,
	1489, 1638, 1820, 2048, 0XFFFF
};

static int clip_xyd(int gain)
{
	int ret_gain = 0;

	if (gain < 64) {
		ret_gain = 64;
	} else if (gain > 64 * 16) {
		ret_gain = 64 * 16;
	} else {
		ret_gain = gain;
	}
	return ret_gain;
}

static int setSensorGain(struct v4l2_subdev *sd, int gain)
{
	// 1x gain = 64
	//
	//struct sensor_info *info = to_state(sd);
	int i;
	int again;
	int dgain = 64;

	// m_gain =gain;
	for (i = 0; i < 248; i++) {
		if ((Tab_SensorRegToGain[i] <= gain) && (Tab_SensorRegToGain[i + 1] >= gain))
			break;
	}
	again = i;

	// Dgain
	dgain = clip_xyd(gain >> 5);

	//(Linear mode): Gain
	sensor_write(sd, 0x3118, again);			//set again
	sensor_write(sd, 0x311c, dgain & 0xff);		//set Dgain
	sensor_write(sd, 0x311d, dgain >> 8);		//set Dgain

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

static int cv4007_sensor_vts;
static int sensor_s_exp_gain(struct v4l2_subdev *sd,
				 struct sensor_exp_gain *exp_gain)
{
	if (psram_state.is_preroll_active) {
		return 0;
	}
	int exp_val, gain_val;
	int shutter = 0, frame_length = 0;
	struct sensor_info *info = to_state(sd);

	exp_val = exp_gain->exp_val;
	gain_val = exp_gain->gain_val;

	if (gain_val < (1 * 16)) {
		gain_val = 16;
	}

	if (exp_val < 16) {
		exp_val = 16;
	}

	if (exp_val > 0xfffff)
		exp_val = 0xfffff;

	shutter = exp_val >> 4;
	if (shutter > cv4007_sensor_vts - 10)
		frame_length = shutter + 10;
	else
		frame_length = cv4007_sensor_vts;
	sensor_dbg("frame_length = %d\n", frame_length);
	sensor_write(sd, 0x301C, frame_length & 0xff);
	sensor_write(sd, 0x301D, frame_length >> 8);

	sensor_s_exp(sd, exp_val);
	sensor_s_gain(sd, gain_val);
	info->exp = exp_val;
	info->gain = gain_val;

	 return 0;
}

static data_type sensor_flip_status;
static int sensor_s_vflip(struct v4l2_subdev *sd, int enable)
{
	data_type get_value;
	data_type set_value;

	if (!(enable == 0 || enable == 1))
		return -1;

	sensor_read(sd, 0x3028, &get_value);
	sensor_dbg("ready to vflip, regs_data = 0x%x\n", get_value);

	if (enable) {
		set_value = get_value | 0x02;
	} else {
		set_value = get_value & 0x01;
	}
	sensor_write(sd, 0x3028, set_value);
	sensor_flip_status = set_value;

	return 0;
}

static int sensor_s_hflip(struct v4l2_subdev *sd, int enable)
{
	data_type get_value;
	data_type set_value;

	if (!(enable == 0 || enable == 1))
		return -1;

	sensor_read(sd, 0x3028, &get_value);
	sensor_dbg("ready to hflip, regs_data = 0x%x\n", get_value);

	if (enable) {
		set_value = get_value | 0x01;
	} else {
		set_value = get_value & 0x00;
	}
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

static int sensor_get_fmt_mbus_core(struct v4l2_subdev *sd, int *code)
{
	struct sensor_info *info = to_state(sd);

	data_type get_value = 0, check_value = 0;

	sensor_read(sd, 0x3028, &get_value);
	check_value = get_value & 0x03;
	check_value = sensor_flip_status & 0x3;
	sensor_print("0x3028 = 0x%x, check_value = 0x%x\n", get_value, check_value);
	switch (check_value) {
	case 0x00:
			sensor_dbg("RGGB\n");
			*code = MEDIA_BUS_FMT_SRGGB10_1X10;
			break;
	case 0x01:
			sensor_dbg("GRBG\n");
			*code = MEDIA_BUS_FMT_SGRBG10_1X10;
			break;
	case 0x02:
			sensor_dbg("GBRG\n");
			*code = MEDIA_BUS_FMT_SGBRG10_1X10;
			break;
	case 0x03:
			sensor_dbg("BGGR\n");
			*code = MEDIA_BUS_FMT_SBGGR10_1X10;
			break;
	default:
			*code = info->fmt->mbus_code;
	}

	return 0;
}

/*
 * Stuff that knows about the sensor.
 */
static int sensor_power(struct v4l2_subdev *sd, int on)
{
	//int ret = 0;
	struct sensor_info *info = to_state(sd);

	switch (on) {
	case STBY_ON:
		sensor_dbg("STBY_ON!\n");
		cci_lock(sd);
		cci_unlock(sd);
		break;
	case STBY_OFF:
		sensor_dbg("STBY_OFF!\n");
		cci_lock(sd);
		cci_unlock(sd);
		break;
	case PWR_ON:
		if (info->prerecord_mode == SENSOR_NORMAL || info->prerecord_mode == SENSOR_PRERECORD) {
			sensor_print("preroll, prerecord_mode=%d!\n", info->prerecord_mode);
			break;
		}
		sensor_print("PWR_ON!\n");
	//	cci_lock(sd);
#if 1
		vin_gpio_set_status(sd, PWDN, 1);
		vin_gpio_set_status(sd, RESET, 1);
		vin_gpio_write(sd, PWDN, CSI_GPIO_LOW);
		vin_gpio_write(sd, RESET, CSI_GPIO_LOW);
		usleep_range(1000, 1200);
		vin_set_pmu_channel(sd, IOVDD, ON);
		usleep_range(100, 120);
		vin_set_pmu_channel(sd, DVDD, ON);
		usleep_range(1000, 1200);
		vin_set_pmu_channel(sd, AVDD, ON);
		vin_set_mclk(sd, ON);
		usleep_range(1000, 1200);
		vin_set_mclk_freq(sd, MCLK);
		usleep_range(10000, 12000);
		vin_gpio_write(sd, PWDN, CSI_GPIO_HIGH);
		usleep_range(10000, 12000);
		vin_gpio_write(sd, RESET, CSI_GPIO_HIGH);
		usleep_range(30000, 31000);
#else
		vin_gpio_set_status(sd, RESET, 1);
		vin_gpio_write(sd, RESET, CSI_GPIO_HIGH);
		usleep_range(30000, 31000);
		vin_gpio_write(sd, RESET, CSI_GPIO_LOW);
		usleep_range(2, 10);
		vin_set_mclk(sd, ON);
		vin_set_mclk_freq(sd, MCLK);
		usleep_range(20, 30);
#endif
	//	cci_unlock(sd);
		break;
	case PWR_OFF:
	#if 0
		sensor_print("PWR_OFF!\n");
		cci_lock(sd);
		vin_set_mclk(sd, OFF);

		vin_gpio_set_status(sd, RESET, 1);
		vin_gpio_write(sd, RESET, CSI_GPIO_LOW);
		vin_set_pmu_channel(sd, AVDD, OFF);
		vin_set_pmu_channel(sd, IOVDD, OFF);
		vin_set_pmu_channel(sd, DVDD, OFF);
		vin_gpio_set_status(sd, RESET, 0);
		cci_unlock(sd);
	#endif
		break;
	default:
		return -EINVAL;
	}

	return 0;
}

static int sensor_reset(struct v4l2_subdev *sd, u32 val)
{
	sensor_dbg("%s: val=%d\n", __func__, val);
	switch (val) {
	case 0:
		vin_gpio_write(sd, RESET, CSI_GPIO_HIGH);
		usleep_range(10000, 12000);
		break;

	case 1:
		vin_gpio_write(sd, RESET, CSI_GPIO_LOW);
		usleep_range(10000, 12000);
		break;

	default:
		return -EINVAL;
	}

	return 0;
}

static int sensor_detect(struct v4l2_subdev *sd)
{
#if !defined CONFIG_VIN_INIT_MELIS
#if 0
	data_type rdval;
	int eRet;
	int times_out = 3;
	do {
		eRet = sensor_read(sd, ID_REG_HIGH, &rdval);
		sensor_print("eRet:%d, ID_VAL_HIGH:0x%x, times_out:%d\n", eRet, rdval, times_out);
		usleep_range(200, 220);
		times_out--;
	} while (eRet < 0 && times_out > 0);

	sensor_read(sd, ID_REG_HIGH, &rdval);
	sensor_print("ID_VAL_HIGH = 0x%2x, Done!\n", rdval);
	if (rdval != ID_VAL_HIGH)
		return -ENODEV;

	sensor_read(sd, ID_REG_LOW, &rdval);
	sensor_print("ID_VAL_LOW = 0x%2x, Done!\n", rdval);
	if (rdval != ID_VAL_LOW)
		return -ENODEV;

	sensor_print("Done!\n");
#else
	unsigned int SENSOR_ID = 0;
	data_type rdval;
	int cnt = 0;
	__maybe_unused int ret;

	sensor_read(sd, ID_REG_HIGH, &rdval);
	SENSOR_ID |= (rdval << 8);
	sensor_read(sd, ID_REG_LOW, &rdval);
	SENSOR_ID |= (rdval);
	sensor_print("cv4007 V4L2_IDENT_SENSOR = 0x%x\n", SENSOR_ID);

	while ((SENSOR_ID != V4L2_IDENT_SENSOR) && (cnt < 5)) {
		sensor_read(sd, ID_REG_HIGH, &rdval);
		SENSOR_ID |= (rdval << 8);
		sensor_read(sd, ID_REG_LOW, &rdval);
		SENSOR_ID |= (rdval);
		sensor_print("retry = %d, V4L2_IDENT_SENSOR = %x\n",
			cnt, SENSOR_ID);
		cnt++;
	}
	if (SENSOR_ID != V4L2_IDENT_SENSOR)
		return -ENODEV;
	sensor_print("Done!\n");
#endif

#endif
	return 0;
}

static int sensor_init(struct v4l2_subdev *sd, u32 val)
{
	int ret;
	struct sensor_info *info = to_state(sd);

	sensor_print("sensor_init\n");

	/*Make sure it is a target sensor */
	sensor_print("sensor_init prerecord_mode=%d\n", info->prerecord_mode);
	ret = sensor_detect(sd);
	if (ret) {
		sensor_err("chip found is not an target chip.\n");
		return ret;
	}
	if (info->prerecord_mode == SENSOR_PRERECORD || info->prerecord_mode == SENSOR_NORMAL) {
		info->width		= 1280;
		info->height	= 720;
	} else {
		info->width		= 2560;
		info->height	= 1440;
	}
	info->focus_status = 0;
	info->low_speed	= 0;
	info->hflip		= 0;
	info->vflip		= 0;
	info->gain		= 0;
	info->exp		= 0;

	info->tpf.numerator	  = 1;
	info->tpf.denominator	= 30;	/* 15fps */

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
		sensor_s_exp_gain(sd, (struct sensor_exp_gain *)arg);
		break;
//	case VIDIOC_VIN_SENSOR_SET_FPS:
//		ret = sensor_s_fps(sd, (struct sensor_fps *)arg);
//		break;
	case VIDIOC_VIN_SENSOR_GET_FPS:
		ret = sensor_g_fps(sd, (struct sensor_fps *)arg);
		break;
	case VIDIOC_VIN_SENSOR_CFG_REQ:
		sensor_cfg_req(sd, (struct sensor_config *)arg);
		break;
	case VIDIOC_VIN_GET_SENSOR_CODE:
		sensor_get_fmt_mbus_core(sd, (int *)arg);
		break;
	case VIDIOC_VIN_SET_IR:
		sensor_set_ir(sd, (struct ir_switch *)arg);
		break;
	case VIDIOC_VIN_SENSOR_GET_FLIP:
		sensor_g_flip(sd, (struct sensor_flip *)arg);
		break;
	case VIDIOC_VIN_SENSOR_SET_PREROLL:
		ret = sensor_s_prerecord(sd, (struct sensor_preroll_cfg *)arg);
		break;
	case VIDIOC_VIN_SENSOR_SET_PREROLL_FINAL_ADDR:
		sensor_s_preroll_final_addr(sd, (unsigned int *)arg);
		break;
	case VIDIOC_VIN_SENSOR_GET_IS_PREROLL_ACTIVE:
		sensor_g_is_preroll_active(sd, (bool *)arg);
		break;
	default:
		return -EINVAL;
	}
	return ret;
}

#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 0)
static int sensor_g_mbus_config(struct v4l2_subdev *sd, unsigned int pad,
				struct v4l2_mbus_config *cfg)
{
	struct sensor_info *info = to_state(sd);

	cfg->type = V4L2_MBUS_CSI2_DPHY;
	cfg->bus.mipi_csi2.num_data_lanes = 0 | V4L2_MBUS_CSI2_2_LANE | V4L2_MBUS_CSI2_CHANNEL_0 ;

	return 0;
}
#elif LINUX_VERSION_CODE >= KERNEL_VERSION(5, 10, 0)
static int sensor_g_mbus_config(struct v4l2_subdev *sd, unsigned int pad,
				struct v4l2_mbus_config *cfg)
{
	cfg->type  = V4L2_MBUS_CSI2_DPHY;
	cfg->flags = 0 | V4L2_MBUS_CSI2_2_LANE | V4L2_MBUS_CSI2_CHANNEL_0;

	return 0;
}
#else
static int sensor_g_mbus_config(struct v4l2_subdev *sd,
				struct v4l2_mbus_config *cfg)
{
	cfg->type  = V4L2_MBUS_CSI2_DPHY;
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
	__maybe_unused struct sensor_exp_gain exp_gain;


	ret = cv4007_sensor_write_array(sd, sensor_default_regs,
				 ARRAY_SIZE(sensor_default_regs));
	if (ret < 0) {
		sensor_err("write sensor_default_regs error\n");
		return ret;
	} else {
		sensor_print("sensor_default_regs_init success\n");
	}

	if (info->prerecord_mode == SENSOR_PRERECORD
		|| info->prerecord_mode == SENSOR_NORMAL
		|| info->prerecord_mode == SENSOR_PLAYBACK_PRERECORD) {
		cv4007_reset(sd);
	} else {
		cv4007_sensor_write_array(sd, sensor_fmt->regs, sensor_fmt->regs_size);
		sensor_write(sd, 0x3000, 0x00);  // stream on
	}
#if defined CONFIG_VIN_INIT_MELIS
	if (info->preview_first_flag) {
		sensor_print("conf vin already init melis, not conf again!\n");
		info->preview_first_flag = 0;
	} else {
		if (wsize->regs) {
			sensor_print("write regs w:%d h:%d fps:%d\n", wsize->width, wsize->height, wsize->fps_fixed);
			cv4007_sensor_write_array(sd, wsize->regs, wsize->regs_size);
		}
		if (info->exp && info->gain) {
			exp_gain.exp_val = info->exp;
			exp_gain.gain_val = info->gain;
		} else {
			if (wsize->wdr_mode == ISP_DOL_WDR_MODE) {
				exp_gain.exp_val = 30720;
				exp_gain.gain_val = 16;
			} else {
				exp_gain.exp_val = 15408;
				exp_gain.gain_val = 32;
			}
		}
		sensor_s_exp_gain(sd, &exp_gain);
	}
#else
	if (wsize->regs) {
		sensor_print("write regs w:%d h:%d fps:%d\n", wsize->width, wsize->height, wsize->fps_fixed);
		cv4007_sensor_write_array(sd, wsize->regs, wsize->regs_size);
	}
#endif
	if (wsize->set_size)
		wsize->set_size(sd);

	info->width = wsize->width;
	info->height = wsize->height;
	cv4007_sensor_vts = wsize->vts;

	sensor_read(sd, 0x3028, &sensor_flip_status);
	sensor_print("sensor_flip_status = %d\n", sensor_flip_status);
	sensor_dbg("s_fmt set width = %d, height = %d, vts = \n", wsize->width, wsize->height, cv4007_sensor_vts);

	return 0;
}

static int sensor_s_stream(struct v4l2_subdev *sd, int enable)
{
	struct sensor_info *info = to_state(sd);

	sensor_dbg("%s on = %d, %d*%d fps: %d code: %x\n", __func__, enable,
			 info->current_wins->width, info->current_wins->height,
			 info->current_wins->fps_fixed, info->fmt->mbus_code);
	printk("%s on = %d, %d*%d fps: %d code: %x\n", __func__, enable,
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
};

static const struct v4l2_subdev_core_ops sensor_core_ops = {
	.reset = sensor_reset,
	.init = sensor_init,
	.s_power = sensor_power,
	.ioctl = sensor_ioctl,
#ifdef CONFIG_COMPAT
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

	ctrl = v4l2_ctrl_new_std(handler, ops, V4L2_CID_GAIN, 1 * 1600,
				  256 * 1600, 1, 1 * 1600);

	if (ctrl != NULL)
		ctrl->flags |= V4L2_CTRL_FLAG_VOLATILE;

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

	info->fmt = &sensor_formats[0];
	info->fmt_pt = &sensor_formats[0];
	info->win_pt = &sensor_win_sizes[0];
	info->fmt_num = N_FMTS;
	info->win_size_num = N_WIN_SIZES;
	info->sensor_field = V4L2_FIELD_NONE;
	info->combo_mode = CMB_TERMINAL_RES | CMB_PHYA_OFFSET3 | MIPI_NORMAL_MODE;
	//info->combo_mode = CMB_PHYA_OFFSET2 | MIPI_NORMAL_MODE;
	info->stream_seq = MIPI_BEFORE_SENSOR;
	info->af_first_flag = 1;
	info->preview_first_flag = 1;
	info->exp = 0;
	info->gain = 0;
	info->first_power_flag = 1;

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
