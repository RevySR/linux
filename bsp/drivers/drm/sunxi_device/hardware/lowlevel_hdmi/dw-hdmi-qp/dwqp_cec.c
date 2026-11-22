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

#include "dwqp_dev.h"
#include "dwqp_cec.h"

struct s_sunxi_prcm_s {
	unsigned char valid;
	unsigned long reg_addr;
	unsigned int  reg_size;
	int (*cb_cec_on)(void);
	int (*cb_cec_off)(void);
};

struct dwqp_cec_s {
	unsigned int plat_id;
	unsigned char assist_cec;
	uintptr_t cec_base;

	struct s_sunxi_prcm_s *prcm;
};

struct sunxi_cec_plat_s {
	unsigned int plat_id;
	struct {
		unsigned char valid;
		unsigned long addr;
		unsigned int  size;
		struct s_sunxi_prcm_s prcm;
	} assist;
};

int dwqp_prcm_cec_clk_on(void);

int dwqp_prcm_cec_clk_off(void);

struct sunxi_cec_plat_s sun55iw7_cec = {
	.plat_id = eHDMI_SUN55IW7P1,
	.assist.valid = SHDMI_ENABLE,
	.assist.addr  = 0x072C1000,
	.assist.size  = 0x200,

	.assist.prcm.valid = SHDMI_ENABLE,
	.assist.prcm.reg_addr = 0x07030000,
	.assist.prcm.reg_size = 0x200,
	.assist.prcm.cb_cec_on = dwqp_prcm_cec_clk_on,
	.assist.prcm.cb_cec_off = dwqp_prcm_cec_clk_off,
};

static struct sunxi_cec_plat_s *dwqp_cec_plat[] = {
	&sun55iw7_cec,
};

struct dwqp_cec_s dwqp_cec;

#define DWQP_CEC_DATA_SIZE		(16)

enum dwqp_cec_wait_bit_times_e {
	DWQP_CEC_WAIT_3BIT = 0,
	DWQP_CEC_WAIT_5BIT = 1,
	DWQP_CEC_WAIT_7BIT = 2,
	DWQP_CEC_WAIT_NULL = 3,
};

int dwqp_prcm_cec_clk_on(void)
{
	uintptr_t reg_addr = 0;

	if (dwqp_cec.prcm->valid == SHDMI_DISABLE)
		return 0;

	reg_addr = (uintptr_t __force)ioremap(dwqp_cec.prcm->reg_addr, dwqp_cec.prcm->reg_size);
	writel(0x00010000, (volatile void __iomem *)(reg_addr + 0x160));
	writel(0x83000000, (volatile void __iomem *)(reg_addr + 0x164));
	writel(0x81100000, (volatile void __iomem *)(reg_addr + 0x168));

	iounmap((volatile void __iomem *)reg_addr);
	return 0;
}

int dwqp_prcm_cec_clk_off(void)
{
	uintptr_t reg_addr = 0;

	if (dwqp_cec.prcm->valid == SHDMI_DISABLE)
		return 0;

	reg_addr = (uintptr_t __force)ioremap(dwqp_cec.prcm->reg_addr, dwqp_cec.prcm->reg_size);
	writel(0x00000000, (volatile void __iomem *)(reg_addr + 0x160));
	writel(0x00000000, (volatile void __iomem *)(reg_addr + 0x164));
	writel(0x00000000, (volatile void __iomem *)(reg_addr + 0x168));

	iounmap((volatile void __iomem *)reg_addr);
	return 0;
}

u32 dwqp_cec_read(u32 addr)
{
	return (u32)readl((volatile void __iomem *)(dwqp_cec.cec_base + addr));
}

void dwqp_cec_write(u32 addr, u32 data)
{
	writel(data, (volatile void __iomem *)(dwqp_cec.cec_base + addr));
}

u32 dwqp_cec_read_mask(u32 addr, u32 mask)
{
	return (dwqp_cec_read(addr) & mask) >> ((u32)ffs(mask) - 1);
}

void dwqp_cec_write_mask(u32 addr, u32 mask, u32 data)
{
	u32 temp = dwqp_cec_read(addr);

	temp &= ~(mask);
	temp |= (mask & (data << (ffs(mask) - 1)));
	dwqp_cec_write(addr, temp);
}

int dwqp_cec_receive_msg(u8 *buf, u8 buf_size)
{
	u8 ret = 0x0, i = 0x0;

	ret = (u8)dwqp_cec_read_mask(HWCEC_RECEIVE_LENGTH, HWCEC_RECEIVE_LEN_MASK);
	ret = (ret > buf_size) ? buf_size : ret;
	if (ret > DWQP_CEC_DATA_SIZE)
		return -1;

	for (i = 0; i < ret; i++)
		*buf++ = (u8)dwqp_cec_read(HWCEC_RECEIVE_DATA_INDEX(i));

	/* clear buffer lock */
	dwqp_cec_write_mask(HWCEC_LOCK, HWCEC_LOCK_MASK, 0x0);
	return ret;
}

int dwqp_cec_send_msg(u8 *buf, u8 len, u8 times)
{
	int i = 0;
	u8 type = DWQP_CEC_WAIT_3BIT;

	if (len > DWQP_CEC_DATA_SIZE)
		return -1;

	switch (times) {
	case SUNXI_CEC_WAIT_3BIT:
		type = DWQP_CEC_WAIT_3BIT;
		break;
	case SUNXI_CEC_WAIT_5BIT:
		type = DWQP_CEC_WAIT_5BIT;
		break;
	case SUNXI_CEC_WAIT_7BIT:
		type = DWQP_CEC_WAIT_7BIT;
		break;
	default:
		type = DWQP_CEC_WAIT_NULL;
		break;
	}

	for (i = 0; i < len; i++)
		dwqp_cec_write(HWCEC_SEND_DATA_INDEX(i), (u32)(*buf++));

	dwqp_cec_write_mask(HWCEC_SEND_LENGTH, HWCEC_SEND_LEN_MASK, len);

	dwqp_cec_write_mask(HWCEC_CTRL, HWCEC_FRAMETYPE_MASK, type);

	dwqp_cec_write_mask(HWCEC_CTRL, HWCEC_SEND_MASK, 0x1);

	return len;
}

void dwqp_cec_set_logical_addr(u16 addr)
{
	dwqp_cec_write(HWCEC_ADDR_H, ((addr >> 8) & 0xFF));
	dwqp_cec_write(HWCEC_ADDR_L, ((addr >> 0) & 0xFF));
}

u16 dwqp_cec_get_logical_addr(void)
{
	unsigned int reg, addr = 16, i;

	reg = dwqp_cec_read(HWCEC_ADDR_H);
	reg = (reg << 8) | dwqp_cec_read(HWCEC_ADDR_L);

	for (i = 0; i < 16; i++) {
		if ((reg >> i) & 0x01)
			addr = i;
	}

	return addr;
}

u32 dwqp_cec_get_irq(void)
{
	u32 hw_state = dwqp_cec_read(HWCEC_INT_STS);
	u32 state = 0;

	if (hw_state == 0)
		goto exit;

	dwqp_cec_write(HWCEC_INT_STS, hw_state);

	if (_shdmi_state_match(hw_state, HWCEC_SEND_DONE_INT_STS_MASK))
		state |= SUNXI_CEC_IRQ_DONE;
	if (_shdmi_state_match(hw_state, HWCEC_RCV_DONE_INT_STS_MASK))
		state |= SUNXI_CEC_IRQ_EOM;
	if (_shdmi_state_match(hw_state, HWCEC_NACK_INT_STS_MASK))
		state |= SUNXI_CEC_IRQ_NACK;
	if (_shdmi_state_match(hw_state, HWCEC_ARBLST_INT_STS_MASK))
		state |= SUNXI_CEC_IRQ_ARB;
	if (_shdmi_state_match(hw_state, HWCEC_SEND_ERR_INT_STS_MASK))
		state |= SUNXI_CEC_IRQ_ERR_INITIATOR;
	if (_shdmi_state_match(hw_state, HWCEC_RCV_ERR_INT_STS_MASK))
		state |= SUNXI_CEC_IRQ_ERR_FOLLOW;
	if (_shdmi_state_match(hw_state, HWCEC_WAKEUP_INT_STS_MASK))
		state |= SUNXI_CEC_IRQ_WAKEUP;
exit:
	return state;
}

int dwqp_cec_on(void)
{
	u32 mask = 0;

	/* cec top config */
	dwqp_cec_write_mask(CECTOP_CONTROL, CECTOP_SW_RSTN_MASK, 0x1);
	dwqp_cec_write_mask(CECTOP_CONTROL, CECTOP_RSTN_MASK, 0x1);
	dwqp_cec_write_mask(CECTOP_CONTROL, CECTOP_SW_MASK, 0x0);
	dwqp_cec_write_mask(CECTOP_CONTROL, CECTOP_EN_MASK, 0x1);

	/* hw cec config */
	dwqp_cec_write(HWCEC_INT_STS, 0xFF);
	dwqp_cec_write(HWCEC_CTRL, 0x00);
	dwqp_cec_write_mask(HWCEC_LOCK, HWCEC_LOCK_MASK, 0x0);
	dwqp_cec_set_logical_addr(0x0);

	mask |= HWCEC_RCV_ERR_INT_EN_MASK;
	mask |= HWCEC_SEND_ERR_INT_EN_MASK;
	mask |= HWCEC_ARBLST_INT_EN_MASK;
	mask |= HWCEC_NACK_INT_EN_MASK;
	mask |= HWCEC_RCV_DONE_INT_EN_MASK;
	mask |= HWCEC_SEND_DONE_INT_EN_MASK;
	dwqp_cec_write(HWCEC_INT_EN, mask);

	dwqp_cec_write(HWCEC_INT_MASK, HWCEC_WAKEUP_INT_MASK);
	return 0;
}

int dwqp_cec_off(void)
{
	u32 mask = 0;

	mask |= HWCEC_RCV_ERR_INT_EN_MASK;
	mask |= HWCEC_SEND_ERR_INT_EN_MASK;
	mask |= HWCEC_ARBLST_INT_EN_MASK;
	mask |= HWCEC_NACK_INT_EN_MASK;
	mask |= HWCEC_RCV_DONE_INT_EN_MASK;
	mask |= HWCEC_SEND_DONE_INT_EN_MASK;
	dwqp_cec_write(HWCEC_INT_EN, dwqp_cec_read(HWCEC_INT_EN) & ~mask);
	dwqp_cec_set_logical_addr(0x0);
	dwqp_cec_write(HWCEC_INT_STS, 0x00);

	/* cec top config */
	dwqp_cec_write_mask(CECTOP_CONTROL, CECTOP_RSTN_MASK, 0x0);
	dwqp_cec_write_mask(CECTOP_CONTROL, CECTOP_EN_MASK, 0x0);
	return 0;
}

ssize_t dwqp_cec_dump(char *buf)
{
	ssize_t n = 0;

	return n;
}

int dwqp_cec_exit(void)
{
	if (dwqp_cec.prcm->cb_cec_off)
		dwqp_cec.prcm->cb_cec_off();

	if (dwqp_cec.cec_base && dwqp_cec.assist_cec == SHDMI_ENABLE) {
		iounmap((void __iomem *)(dwqp_cec.cec_base));
		dwqp_cec.cec_base = 0;
	}
	return 0;
}

int dwqp_cec_init(void)
{
	struct dwqp_hdmi_s *hdmi = dwqp_get_hdmi();
	int i = 0;

	if (IS_ERR_OR_NULL(hdmi)) {
		shdmi_err(hdmi);
		return -1;
	}

	for (i = 0; i < ARRAY_SIZE(dwqp_cec_plat); i++) {
		if (hdmi->plat_id == dwqp_cec_plat[i]->plat_id) {
			dwqp_cec.plat_id = hdmi->plat_id;
			if (dwqp_cec_plat[i]->assist.valid == SHDMI_DISABLE) {
				dwqp_cec.cec_base = hdmi->ctrl_addr;
				hdmi_inf("dwqp cec init done and integrated in control\n");
				return 0;
			}
			dwqp_cec.assist_cec = SHDMI_ENABLE;
			dwqp_cec.cec_base = (uintptr_t __force)ioremap(dwqp_cec_plat[i]->assist.addr,
											dwqp_cec_plat[i]->assist.size);
			if (!dwqp_cec.cec_base) {
				hdmi_err("dwqp cec init remap addr 0x%lx failed!\n",
						dwqp_cec_plat[i]->assist.addr);
				return -1;
			}

			dwqp_cec.prcm = &dwqp_cec_plat[i]->assist.prcm;

			if (dwqp_cec.prcm->cb_cec_on)
				dwqp_cec.prcm->cb_cec_on();
			hdmi_inf("dwqp cec init done!\n");
			return 0;
		}
	}

	hdmi_err("dwqp cec not find plat id [%d] data!\n", hdmi->plat_id);
	return -1;
}
