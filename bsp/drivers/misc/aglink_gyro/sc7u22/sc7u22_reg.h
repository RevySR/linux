/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 *
 * Copyright (c) [2018] by InvenSense, Inc.
 *
 * Permission to use, copy, modify, and/or distribute this software for any
 * purpose with or without fee is hereby granted.
 *
 * THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES
 * WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF
 * MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR ANY
 * SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES
 * WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN ACTION
 * OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF OR IN
 * CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.
 *
 */

#ifndef SC7U22_REGS_H
#define SC7U22_REGS_H

#include "aglink_gyro.h"
#include <linux/math64.h>

//Sensor debug print function enable flag
#define SL_SENSOR_ALGO_RELEASE_ENABLE  0x01

/***Please configure according to actual wiring before using the driver******/
/**SC7U22 SDO pin grounded:  0****************/
/**SC7U22 SDO pin connected to power:  1****************/
#define SL_SC7U22_SDO_VDD_GND            1
/*****************************************/
/***Please configure according to actual IIC settings before using the driver***/
/**SC7U22 IIC interface address type 7bits:  0****/
/**SC7U22 IIC interface address type 8bits:  1****/
#define SL_SC7U22_IIC_7BITS_8BITS        0
/*****************************************/
#if SL_SC7U22_SDO_VDD_GND == 0
#define SL_SC7U22_IIC_7BITS_ADDR        0x18
#define SL_SC7U22_IIC_8BITS_WRITE_ADDR  0x30
#define SL_SC7U22_IIC_8BITS_READ_ADDR   0x31
#else
#define SL_SC7U22_IIC_7BITS_ADDR        0x19
#define SL_SC7U22_IIC_8BITS_WRITE_ADDR  0x32
#define SL_SC7U22_IIC_8BITS_READ_ADDR   0x33
#endif
#if SL_SC7U22_IIC_7BITS_8BITS == 0
#define SL_SC7U22_IIC_ADDRESS        SL_SC7U22_IIC_7BITS_ADDR
#else
#define SL_SC7U22_IIC_WRITE_ADDRESS  SL_SC7U22_IIC_8BITS_WRITE_ADDR
#define SL_SC7U22_IIC_READ_ADDRESS   SL_SC7U22_IIC_8BITS_READ_ADDR
#endif

void sl_sc7u22_get_hwio_ops(struct aglink_gyro_hwio_ops *gyro_hwio);

/*************Driver initialization function*******************/
unsigned char sl_sc7u22_config(struct gyro_config config);
/*************Return data status*****************/
/**return : 1    IIC communication normal, IC online*************/
/**return : 0;   IIC communication abnormal or IC offline*********/

/*************SC7U22 Sensor Time**************/
u64 sl_sc7u22_timestamp_read(void);
/*************Return data status*****************/
/**return : Internal Sensor Time***************/

/******Read FIFO data from data register periodically******/
struct gyro_pkt *sl_sc7u22_fifo_read(s16 *dat_cnt);

/*********Enter sensor power down mode*************/
unsigned char sl_sc7u22_power_down(void);
/**0: Enter mode failed***********************/
/**1: Enter mode succeeded***********************/

/*********SC7U22 RESET***************/
unsigned char sl_sc7u22_soft_reset(void);
/**0: OK*****************************/
/**1: ERROR**************************/

/*************GSensor and GyroSensor enable/disable function*********/
unsigned char sl_sc7u22_open_close_set(unsigned char acc_enable, unsigned char gyro_enable);
/**acc_enable:  0=disable ACC Sensor; 1=enable ACC Sensor*********/
/**gyro_enable: 0=disable GYRO Sensor; 1=enable GYRO Sensor*******/
/**return: 0=operation failed; 1=operation succeeded**************************/

/*********Enter sleep mode and enable interrupt function*************/
unsigned char sl_sc7u22_in_sleep_set(unsigned char acc_odr, unsigned char vth, unsigned char tth, unsigned char int_io);
/**acc_odr:  12/25/50**************************************/
/**vth:  Motion detection, amplitude threshold setting****************************/
/**tth:  Motion detection, minimum duration after meeting amplitude threshold**********/
/**int_io:  1=INT1; 2=INT2*********************************/
/**return: 0=operation failed; 1=operation succeeded**************************/

/*********Enter working mode, configure sensor, disable interrupt function***********/
unsigned char sl_sc7u22_wakeup_set(unsigned char odr_mode, unsigned char acc_range, unsigned char acc_hp_en, unsigned short gyro_range, unsigned char gyro_hp_en);
/**odr_mode:  25HZ/50Hz/100Hz/200Hz ACC+GYRO***************/
/**acc_range: (+-)2G/(+-)4G/(+-)8G/(+-)16G*****************************/
/**acc_hp_en: 0=disable high performance mode;1=enable*****/
/**gyro_range: (+-)125dps/(+-)250dps/(+-)500dps/(+-)1000dps/(+-)2000dps***/
/**gyro_hp_en: 0=disable hp mode;1=enable hp mode; ********/
/**return: 0=operation failed; 1=operation succeeded**************************/

/**reg map*******************************/
#define SC7U22_WHO_AM_I         0x01

#endif
