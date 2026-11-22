/* SPDX-License-Identifier: GPL-2.0-or-later */
/*******************************************************************************
 * Allwinner SoCs Hdmi2.1 Driver.
 *
 * Copyright (C) 2025 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 ******************************************************************************/

#ifndef _DWQP_I2CM_H_
#define _DWQP_I2CM_H_

#include <linux/compat.h>
#include "dwqp_dev.h"

/**
 * @desc: Write data to I2C slave device
 * @param: slave - Slave device address
 * @param: offset - Register offset to write
 * @param: nbytes - Number of bytes to write
 * @param: buff - Pointer to data buffer
 * @return: 0 on success, negative value on failure
 */
int dwqp_i2cm_write(u8 slave, u8 offset, u8 nbytes, u8 *buff);

/**
 * @desc: Read data from I2C slave device
 * @param: slave - Slave device address
 * @param: segment - Segment address
 * @param: pointer - Pointer within segment
 * @param: offset - Register offset to read
 * @param: nbytes - Number of bytes to read
 * @param: value - Pointer to store read data
 * @return: 0 on success, negative value on failure
 */
int dwqp_i2cm_read(u8 slave, u8 segment, u8 pointer, u8 offset, u8 nbytes, u8 *value);

/**
 * @desc: Perform I2C transfer operations
 * @param: msgs - Array of I2C messages
 * @param: num - Number of messages in array
 * @return: Number of messages processed on success, negative value on failure
 */
int dwqp_i2cm_xfer(struct i2c_msg *msgs, int num);

/**
 * @desc: Configure I2C master controller
 * @param: i2c_dev - I2C device structure
 * @return: None
 */
void dwqp_i2cm_config(struct dwqp_i2cm_s *i2c_dev);

/**
 * @desc: Initialize I2C master controller
 * @return: 0 on success, negative value on failure
 */
int dwqp_i2cm_init(void);

/**
 * @desc: Write from extended addresses, E-DDC
 * @param: slave - I2C device address
 * @param: offset - Register offset
 * @param: len - Length of data to write
 * @param: buff - Pointer to data buffer
 * @return: 0 if ok, error in other cases
 */
int dwqp_ddc_write(u8 slave, u8 offset, u8 len, u8 *buff);

/**
 * @desc: Read from extended addresses, E-DDC
 * @param: slave - I2C device address
 * @param: segment - Segment to read from
 * @param: pointer - Pointer within segment
 * @param: offset - Register offset
 * @param: len - Length of data to read
 * @param: buff - Pointer to store read data
 * @return: 0 if ok, error in other cases
 */
int dwqp_ddc_read(u8 slave, u8 segment, u8 pointer, u8 offset, u8 len, u8 *buff);

/**
 * @desc: Read EDID data via I2C
 * @param: point - EDID block number
 * @param: offset - Register offset
 * @param: buff - Pointer to store read data
 * @return: 0 on success, negative value on failure
 */
int dwqp_i2cm_edid_read(u8 point, u8 offset, u8 *buff);

/**
 * @desc: Read HDCP data via I2C
 * @param: offset - Register offset
 * @param: len - Length of data to read
 * @param: buff - Pointer to store read data
 * @return: 0 on success, negative value on failure
 */
int dwqp_i2cm_hdcp_read(u8 offset, u8 len, u8 *buff);

u32 dwqp_i2cm_get_rate(void);

//I2C Master Standard Mode Configuraiton Register
#define I2CM_SM_SCL_CONFIG				0x000000E0
#define I2CM_SM_SCL_CONFIG_LOW_MASK			GENMASK(15, 0)
#define I2CM_SM_SCL_CONFIG_HIGH_MASK		GENMASK(31, 16)

//I2C Master Fast Mode Configuraiton Register
#define I2CM_FM_SCL_CONFIG				0x000000E4
#define I2CM_FM_SCL_CONFIG_LOW_MASK			GENMASK(15, 0)
#define I2CM_FM_SCL_CONFIG_HIGH_MASK		GENMASK(31, 16)

//I2C Master Configuration Register
#define I2CM_CONFIG					0x000000E8
#define I2CM_CONFIG_RXFILTER_PULSE_WIDTH_MASK	GENMASK(4, 0)
#define I2CM_CONFIG_SDA_HOLD_MASK			    GENMASK(18, 8)

//I2C Master Control Register
#define I2CM_CONTROL					0x000000EC
#define I2CM_CONTROL_BUS_CLEAR_MASK			    BIT(0)

//I2C Master Status Register
#define I2CM_STATUS					GENMASK(7, 4)
#define I2CM_STATUS_ARBITRATION_MASK			BIT(0)

//I2C Master Interface Control 0 Register
#define I2CM_INTERFACE_CONTROL0				0x000000F4
#define I2CM_INTERFACE_CONTROL0_FAST_MODE_MASK		BIT(0)
#define I2CM_INTERFACE_CONTROL0_WRITE_MASK		    BIT(1)
#define I2CM_INTERFACE_CONTROL0_READ_MASK		    BIT(2)
#define I2CM_INTERFACE_CONTROL0_SHORT_READ_MASK		BIT(3)
#define I2CM_INTERFACE_CONTROL0_EXTENDED_READ_MASK	BIT(4)
#define I2CM_INTERFACE_CONTROL0_SLAVE_ADDR_MASK		GENMASK(11, 5)
#define I2CM_INTERFACE_CONTROL0_ADDRESS_MASK		GENMASK(19, 12)
#define I2CM_INTERFACE_CONTROL0_NBYTES_MASK		    GENMASK(23, 20)

//I2C Master Interface Control 1 Register
#define I2CM_INTERFACE_CONTROL1				0x000000F8
#define I2CM_INTERFACE_CONTROL1_SEG_ADDR_MASK		GENMASK(6, 0)
#define I2CM_INTERFACE_CONTROL1_SEG_PTR_MASK		GENMASK(14, 7)
#define I2CM_INTERFACE_CONTROL1_SEG_ALL_MASK        GENMASK(14, 0)

//I2C Master Interface Write Data 0 (0-3) Register
#define I2CM_INTERFACE_WRDATA0				0x000000FC
#define I2CM_INTERFACE_WRDATA0_0_MASK			GENMASK(7, 0)
#define I2CM_INTERFACE_WRDATA0_1_MASK			GENMASK(15, 8)
#define I2CM_INTERFACE_WRDATA0_2_MASK			GENMASK(23, 16)
#define I2CM_INTERFACE_WRDATA0_3_MASK			GENMASK(31, 24)

//I2C Master Interface Write Data 1 (4-7) Register
#define I2CM_INTERFACE_WRDATA1				BIT(8)
#define I2CM_INTERFACE_WRDATA1_4_MASK			GENMASK(7, 0)
#define I2CM_INTERFACE_WRDATA1_5_MASK			GENMASK(15, 8)
#define I2CM_INTERFACE_WRDATA1_6_MASK			GENMASK(23, 16)
#define I2CM_INTERFACE_WRDATA1_7_MASK			GENMASK(31, 24)

//I2C Master Interface Write Data 2 (8-11) Register
#define I2CM_INTERFACE_WRDATA2				0x00000104
#define I2CM_INTERFACE_WRDATA2_8_MASK			GENMASK(7, 0)
#define I2CM_INTERFACE_WRDATA2_9_MASK			GENMASK(15, 8)
#define I2CM_INTERFACE_WRDATA2_10_MASK			GENMASK(23, 16)
#define I2CM_INTERFACE_WRDATA2_11_MASK			GENMASK(31, 24)

//I2C Master Interface Write Data 3 (12-15) Register
#define I2CM_INTERFACE_WRDATA3				0x00000108
#define I2CM_INTERFACE_WRDATA3_12_MASK			GENMASK(7, 0)
#define I2CM_INTERFACE_WRDATA3_13_MASK			GENMASK(15, 8)
#define I2CM_INTERFACE_WRDATA3_14_MASK			GENMASK(23, 16)
#define I2CM_INTERFACE_WRDATA3_15_MASK			GENMASK(31, 24)

//I2C Master Interface Read Data 0 (0-3) Register
#define I2CM_INTERFACE_RDDATA0				0x0000010C
#define I2CM_INTERFACE_RDDATA0_0_MASK			GENMASK(7, 0)
#define I2CM_INTERFACE_RDDATA0_1_MASK			GENMASK(15, 8)
#define I2CM_INTERFACE_RDDATA0_2_MASK			GENMASK(23, 16)
#define I2CM_INTERFACE_RDDATA0_3_MASK			GENMASK(31, 24)

//I2C Master Interface Read Data 1 (4-7) Register
#define I2CM_INTERFACE_RDDATA1				0x00000110
#define I2CM_INTERFACE_RDDATA1_4_MASK			GENMASK(7, 0)
#define I2CM_INTERFACE_RDDATA1_5_MASK			GENMASK(15, 8)
#define I2CM_INTERFACE_RDDATA1_6_MASK			GENMASK(23, 16)
#define I2CM_INTERFACE_RDDATA1_7_MASK			GENMASK(31, 24)

//I2C Master Interface Read Data 2 (8-11) Register
#define I2CM_INTERFACE_RDDATA2				0x00000114
#define I2CM_INTERFACE_RDDATA2_8_MASK			GENMASK(7, 0)
#define I2CM_INTERFACE_RDDATA2_9_MASK			GENMASK(15, 8)
#define I2CM_INTERFACE_RDDATA2_10_MASK			GENMASK(23, 16)
#define I2CM_INTERFACE_RDDATA2_11_MASK			GENMASK(31, 24)

//I2C Master Interface Read Data 3 (12-15) Register
#define I2CM_INTERFACE_RDDATA3				0x00000118
#define I2CM_INTERFACE_RDDATA3_12_MASK			GENMASK(7, 0)
#define I2CM_INTERFACE_RDDATA3_13_MASK			GENMASK(15, 8)
#define I2CM_INTERFACE_RDDATA3_14_MASK			GENMASK(23, 16)
#define I2CM_INTERFACE_RDDATA3_15_MASK			GENMASK(31, 24)

#endif /* _DWQP_I2CM_H_ */