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

#include <linux/delay.h>

#include "dwqp_dev.h"
#include "dwqp_mc.h"
#include "dwqp_scdc.h"
#include "dwqp_i2cm.h"

#define DWQP_I2CM_TIMEOUT 		500

static inline u32 _dwqp_i2cm_wdata_reg(int i)
{
	return (u32)(I2CM_INTERFACE_WRDATA0 + (4 * (i / 4)));
}

static inline u32 _dwqp_i2cm_rdata_reg(int i)
{
	return (u32)(I2CM_INTERFACE_RDDATA0 + (4 * (i / 4)));
}

static void _dwqp_i2cm_clear_state(void)
{
	dwqp_irq_clear_bit(eDWQP_MU_INT1, MU_INT1_I2CM_DONE_MASK);
	dwqp_irq_clear_bit(eDWQP_MU_INT1, MU_INT1_I2CM_NACK_RCVD_MASK);
	dwqp_irq_clear_bit(eDWQP_MU_INT1, MU_INT1_I2CM_ARB_LOST_MASK);
}

static u32 _dwqp_i2cm_state(void)
{
	u32 mask = 0x0;

	mask |= MU_INT1_I2CM_DONE_MASK;
	mask |= MU_INT1_I2CM_NACK_RCVD_MASK;
	mask |= MU_INT1_I2CM_ARB_LOST_MASK;
	smp_rmb(); 
	return dwqp_irq_state_read(eDWQP_MU_INT1) & mask;
}

int dwqp_i2cm_write(u8 slave, u8 offset, u8 nbytes, u8 *buff)
{
	int i;
	u32 status = 0;
	u32 data_mask[] = {
		I2CM_INTERFACE_WRDATA0_0_MASK,
		I2CM_INTERFACE_WRDATA0_1_MASK,
		I2CM_INTERFACE_WRDATA0_2_MASK,
		I2CM_INTERFACE_WRDATA0_3_MASK};

	_dwqp_i2cm_clear_state();

	for (i = 0; i < nbytes; i++)
		dwqp_mask_writel(_dwqp_i2cm_wdata_reg(i), data_mask[i % 4], buff[i]);

	dwqp_mask_writel(I2CM_INTERFACE_CONTROL0, I2CM_INTERFACE_CONTROL0_NBYTES_MASK, (nbytes - 1));
	dwqp_mask_writel(I2CM_INTERFACE_CONTROL0, I2CM_INTERFACE_CONTROL0_ADDRESS_MASK, offset);
	dwqp_mask_writel(I2CM_INTERFACE_CONTROL0, I2CM_INTERFACE_CONTROL0_SLAVE_ADDR_MASK, slave);
	dwqp_mask_writel(I2CM_INTERFACE_CONTROL0, I2CM_INTERFACE_CONTROL0_READ_MASK, 0);
	dwqp_mask_writel(I2CM_INTERFACE_CONTROL0, I2CM_INTERFACE_CONTROL0_WRITE_MASK, 0x1);

	for (i = 0; i < DWQP_I2CM_TIMEOUT; i++) {
		msleep(10);
		status = _dwqp_i2cm_state();
		if (status)
			break;
		if (i >= (DWQP_I2CM_TIMEOUT - 1)) {
			hdmi_err("dwqp i2cm write wait state timeout\n");
			return -2;
		}
	}
	_dwqp_i2cm_clear_state();

	if (status & MU_INT1_I2CM_ARB_LOST_MASK) {
		hdmi_err("dwqp i2cm status is arb lost!\n");
		return -1;
	}

	if (status & MU_INT1_I2CM_NACK_RCVD_MASK) {
		hdmi_err("dwqp i2cm status is not ack!\n");
		return -1;
	}

	hdmi_trace("dwqp i2cm write done\n");
	return 0;
}

int dwqp_i2cm_read(u8 slave, u8 segment, u8 pointer, u8 offset, u8 nbytes, u8 *value)
{
	int i;
	u32 status = 0;
	u32 data_mask[] = {
		I2CM_INTERFACE_RDDATA0_0_MASK,
		I2CM_INTERFACE_RDDATA0_1_MASK,
		I2CM_INTERFACE_RDDATA0_2_MASK,
		I2CM_INTERFACE_RDDATA0_3_MASK};

	_dwqp_i2cm_clear_state();

	dwqp_mask_writel(I2CM_INTERFACE_CONTROL1, I2CM_INTERFACE_CONTROL1_SEG_PTR_MASK, pointer);
	dwqp_mask_writel(I2CM_INTERFACE_CONTROL1, I2CM_INTERFACE_CONTROL1_SEG_ADDR_MASK, segment);
	dwqp_mask_writel(I2CM_INTERFACE_CONTROL0, I2CM_INTERFACE_CONTROL0_NBYTES_MASK, (nbytes - 1));
	dwqp_mask_writel(I2CM_INTERFACE_CONTROL0, I2CM_INTERFACE_CONTROL0_ADDRESS_MASK, offset);
	dwqp_mask_writel(I2CM_INTERFACE_CONTROL0, I2CM_INTERFACE_CONTROL0_SLAVE_ADDR_MASK, slave);

	if (pointer)
		dwqp_mask_writel(I2CM_INTERFACE_CONTROL0, I2CM_INTERFACE_CONTROL0_EXTENDED_READ_MASK, 0x1);
	else
		dwqp_mask_writel(I2CM_INTERFACE_CONTROL0, I2CM_INTERFACE_CONTROL0_READ_MASK, 0x1);

	for (i = 0; i < DWQP_I2CM_TIMEOUT; i++) {
		msleep(10);
		status = _dwqp_i2cm_state();
		if (status)
			break;
		if (i >= (DWQP_I2CM_TIMEOUT - 1)) {
			hdmi_err("dwqp i2cm read wait state timeout\n");
			return -2;
		}
	}

	_dwqp_i2cm_clear_state();

	if (status & MU_INT1_I2CM_ARB_LOST_MASK) {
		hdmi_err("dwqp i2cm status is arb lost!\n");
		return -1;
	}

	if (status & MU_INT1_I2CM_NACK_RCVD_MASK) {
		hdmi_err("dwqp i2cm status is not ack!\n");
		return -1;
	}

	for (i = 0; i < nbytes; i++)
		value[i] = (u8)dwqp_mask_readl(_dwqp_i2cm_rdata_reg(i), data_mask[i % 4]);

	return 0;
}

int _dwqp_i2cm_xfer_read(unsigned char *buf, unsigned int length)
{
	struct dwqp_i2cm_s *i2cm = dwqp_get_i2cm();
	u8 state = 0x0, retry_cnt = 5, read_mode = 1;
	int i = 0;
	u32 data_mask[] = {
		I2CM_INTERFACE_RDDATA0_0_MASK,
		I2CM_INTERFACE_RDDATA0_1_MASK,
		I2CM_INTERFACE_RDDATA0_2_MASK,
		I2CM_INTERFACE_RDDATA0_3_MASK};

	if (IS_ERR_OR_NULL(buf)) {
		shdmi_err(buf);
		return -1;
	}

	if (!i2cm->is_regaddr) {
		i2cm->slave_reg = 0x0;
		i2cm->is_regaddr = true;
	}

	while (length) {
		read_mode = (length >= 8) ? 8 : 1;

		dwqp_mask_writel(I2CM_INTERFACE_CONTROL0,
				I2CM_INTERFACE_CONTROL0_ADDRESS_MASK, i2cm->slave_reg);

		dwqp_mask_writel(I2CM_INTERFACE_CONTROL0,
				I2CM_INTERFACE_CONTROL0_NBYTES_MASK, (read_mode - 1));
		dwqp_mask_writel(I2CM_INTERFACE_CONTROL0, i2cm->is_segment ?
				I2CM_INTERFACE_CONTROL0_EXTENDED_READ_MASK : I2CM_INTERFACE_CONTROL0_READ_MASK, 0x1);

		for (i = 0; i < DWQP_I2CM_TIMEOUT; i++) {
			msleep(1);
			state = _dwqp_i2cm_state();
			if (state)
				break;
			if (i >= (DWQP_I2CM_TIMEOUT - 1)) {
				hdmi_err("dwqp i2cm wait state timeout\n");
				return -2;
			}
		}

		_dwqp_i2cm_clear_state();

		if (state & (MU_INT1_I2CM_NACK_RCVD_MASK | MU_INT1_I2CM_ARB_LOST_MASK)) {
			if (retry_cnt) {
				hdmi_wrn("dwqp i2cm retry 1\n");
				retry_cnt--;
				continue;
			}
			return -1;
		}

		if (!(state & MU_INT1_I2CM_DONE_MASK)) {
			if (retry_cnt) {
				hdmi_wrn("dwqp i2cm retry 2\n");
				retry_cnt--;
				continue;
			}
			return -1;
		}

		for (i = 0; i < read_mode; i++)
			*buf++ = (u8)dwqp_mask_readl(_dwqp_i2cm_rdata_reg(i), data_mask[i % 4]);

		length -= read_mode;
		i2cm->slave_reg += read_mode;
	}

	i2cm->is_segment = false;
	return 0;
}

int _dwqp_i2cm_xfer_write(unsigned char *buf, unsigned int length)
{
	struct dwqp_i2cm_s *i2cm = dwqp_get_i2cm();
	u8 state = 0x0, retry_cnt = 5;
	int i = 0;

	u32 data_mask[] = {
		I2CM_INTERFACE_WRDATA0_0_MASK,
		I2CM_INTERFACE_WRDATA0_1_MASK,
		I2CM_INTERFACE_WRDATA0_2_MASK,
		I2CM_INTERFACE_WRDATA0_3_MASK};

	if (!i2cm->is_regaddr) {
		i2cm->slave_reg = buf[0];
		length--;
		buf++;
		i2cm->is_regaddr = true;
	}

	while (length--) {
		dwqp_mask_writel(_dwqp_i2cm_wdata_reg(0), data_mask[0], *buf++);
		dwqp_mask_writel(I2CM_INTERFACE_CONTROL0,
				I2CM_INTERFACE_CONTROL0_ADDRESS_MASK, i2cm->slave_reg++);
		dwqp_mask_writel(I2CM_INTERFACE_CONTROL0,
				I2CM_INTERFACE_CONTROL0_READ_MASK, 0);
		dwqp_mask_writel(I2CM_INTERFACE_CONTROL0,
				I2CM_INTERFACE_CONTROL0_WRITE_MASK, 1);

		for (i = 0; i < DWQP_I2CM_TIMEOUT; i++) {
			msleep(1);
			state = _dwqp_i2cm_state();
			if (state)
				break;
			if (i >= (DWQP_I2CM_TIMEOUT - 1)) {
				hdmi_err("dwqp i2cm wait state timeout\n");
				return -2;
			}
		}

		_dwqp_i2cm_clear_state();

		if (state & (MU_INT1_I2CM_NACK_RCVD_MASK | MU_INT1_I2CM_ARB_LOST_MASK)) {
			hdmi_err("dwqp i2cm write error, retry count: %d\n", retry_cnt);
			if (retry_cnt) {
				length++;
				i2cm->slave_reg--;
				retry_cnt--;
				continue;
			}
			return -1;
		}
	}

	return 0;
}

int dwqp_i2cm_xfer(struct i2c_msg *msgs, int num)
{
	struct dwqp_i2cm_s *i2cm = dwqp_get_i2cm();
	int i = 0, ret = 0;
	u8 addr = msgs[0].addr;

	if (addr == SHDMI_DDC_CI_ADDR)
		return -EOPNOTSUPP;

	for (i = 0; i < num; i++) {
		if (msgs[i].len == 0) {
			hdmi_err("hdmi unsupported transfer %d/%d, no buff\n", i + 1, num);
			return -EOPNOTSUPP;
		}
	}

	if ((addr == SHDMI_DDC_SEGMENT_ADDR) && (msgs[0].len == 1))
		addr = SHDMI_DDC_ADDR;

	dwqp_mask_writel(I2CM_INTERFACE_CONTROL0,
		I2CM_INTERFACE_CONTROL0_SLAVE_ADDR_MASK, addr);
	i2cm->is_regaddr = false;
	i2cm->is_segment = false;

	for (i = 0; i < num; i++) {
		if (msgs[i].addr == SHDMI_DDC_SEGMENT_ADDR && msgs[i].len == 1) {
			i2cm->is_segment = true;
			dwqp_mask_writel(I2CM_INTERFACE_CONTROL1,
				I2CM_INTERFACE_CONTROL1_SEG_ADDR_MASK, SHDMI_DDC_SEGMENT_ADDR);
			dwqp_mask_writel(I2CM_INTERFACE_CONTROL1,
				I2CM_INTERFACE_CONTROL1_SEG_PTR_MASK, *msgs[i].buf);
		} else {
			if (msgs[i].flags & I2C_M_RD)
				ret = _dwqp_i2cm_xfer_read(msgs[i].buf, msgs[i].len);
			else
				ret = _dwqp_i2cm_xfer_write(msgs[i].buf, msgs[i].len);
		}
		if (ret < 0)
			break;
	}

	if (!ret)
		ret = num;

	return ret;
}

void dwqp_i2cm_config(struct dwqp_i2cm_s *i2c_dev)
{
	u32 scl_l, scl_h;

	dwqp_mc_swrst(eDWQP_SWRST_I2CM);

	scl_l = DIV_ROUND_UP((DWQP_REFCLK / i2c_dev->slow_speed), 2);
	scl_h = (DWQP_REFCLK / i2c_dev->slow_speed) / 2;
	dwqp_mask_writel(I2CM_SM_SCL_CONFIG, I2CM_SM_SCL_CONFIG_LOW_MASK, scl_l);
	dwqp_mask_writel(I2CM_SM_SCL_CONFIG, I2CM_SM_SCL_CONFIG_HIGH_MASK, scl_h);

	scl_l = DIV_ROUND_UP((DWQP_REFCLK / i2c_dev->fast_speed), 2);
	scl_h = (DWQP_REFCLK / i2c_dev->fast_speed) / 2;
	dwqp_mask_writel(I2CM_FM_SCL_CONFIG, I2CM_FM_SCL_CONFIG_LOW_MASK, scl_l);
	dwqp_mask_writel(I2CM_FM_SCL_CONFIG, I2CM_FM_SCL_CONFIG_HIGH_MASK, scl_h);

	dwqp_mask_writel(I2CM_INTERFACE_CONTROL0,
		I2CM_INTERFACE_CONTROL0_FAST_MODE_MASK, i2c_dev->i2cm_fast_mode);

	dwqp_scdc_hw_set_fast_mode(i2c_dev->scdc_fast_mode);

	dwqp_mask_writel(I2CM_CONTROL, I2CM_CONTROL_BUS_CLEAR_MASK, 0x1);
}

int dwqp_i2cm_init(void)
{
	struct dwqp_i2cm_s *i2cm = dwqp_get_i2cm();

	i2cm->slow_speed = 40000;
	i2cm->fast_speed = 100000;
	i2cm->i2cm_fast_mode = false;
	i2cm->scdc_fast_mode = false;
	i2cm->mode = false;
	dwqp_i2cm_config(i2cm);
	return 0;
}

int dwqp_ddc_write(u8 slave, u8 offset, u8 len, u8 *buff)
{
	int i, nbytes, tries, status = 0;

	for (i = 0; i < len;) {
		tries = 3;
		nbytes = ((len - i) >= 16) ? 16 : len - i;

		do {
			status = dwqp_i2cm_write(slave, offset, nbytes, &buff[i]);
		} while ((status != 0) && (tries--));
		if ((status != 0) || (tries <= 0))
			return -1;
		i += nbytes;
	}
	return 0;
}

int dwqp_ddc_read(u8 slave, u8 segment, u8 pointer, u8 offset, u8 len, u8 *buff)
{
	int i, nbytes, tries, status = 0;

	for (i = 0; i < len;) {
		tries = 3;
		nbytes = ((len - i) >= 16) ? 16 : len - i;

		do {
			status = dwqp_i2cm_read(slave, segment, pointer,
					offset + i, nbytes, &(buff[i]));
		} while (status && tries--);

		if ((status != 0) || (tries <= 0))
			return -1;

		i += nbytes;
	}
	return 0;
}

int dwqp_i2cm_edid_read(u8 point, u8 offset, u8 *buff)
{
	int ret = 0;

	ret = dwqp_ddc_read(DDC_EDID_SLAVE_ADDR, EDID_I2C_SEGMENT_ADDR,
			point, offset, EDID_LENGTH, buff);
	if (ret != 0) {
		hdmi_err("dwqp i2cm edid read point 0x%x failed\n", point);
		return -1;
	}
	return 0;
}

int dwqp_i2cm_hdcp_read(u8 offset, u8 len, u8 *buff)
{
	int ret = 0;

	ret = dwqp_ddc_read(DDC_HDCP_SLAVE_ADDR, 0, 0, offset, len, buff);
	if (ret != 0) {
		hdmi_err("dwqp i2cm hdcp read 0x%x failed\n", offset);
		return -1;
	}
	return 0;
}

u32 dwqp_i2cm_get_rate(void)
{
	u32 refclk = dwqp_mc_get_refclk() / 1000; /* conver to Khz */
	u32 scl_cnt = dwqp_mask_readl(I2CM_SM_SCL_CONFIG, I2CM_SM_SCL_CONFIG_LOW_MASK);

	return (refclk / (2 * scl_cnt));
}