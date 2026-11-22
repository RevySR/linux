/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
* Allwinner AC300 EPHY driver.
*
* Copyright(c) 2022-2027 Allwinnertech Co., Ltd.
*
* This file is licensed under the terms of the GNU General Public
* License version 2.  This program is licensed "as is" without any
* warranty of any kind, whether express or implied.
*/

#include <linux/kernel.h>
#include <linux/module.h>
#include <linux/version.h>
#include <linux/bitfield.h>
#include <linux/err.h>
#include <linux/mii.h>
#include <linux/netdevice.h>
#include <linux/of.h>
#include <linux/of_mdio.h>
#include <linux/phy.h>
#include <linux/pwm.h>
#include <sunxi-sid.h>

#define AC300_EPHY_VERSION	"2.3.6"

/* AC300 register field */
#define AC300_MDIO_ADDR		(0x10)
#define AC300_SYS_CONTROL	(0x00)
	#define EPHY_CLK_SEL	GENMASK(7, 6)
	#define REG_CLK_GATING	GENMASK(5, 4)
	#define CLKIN_GAATING	BIT(2)
	#define EPHY_RESET	BIT(1)
	#define CHIP_RESET	BIT(0)
#define AC300_SYS_BIAS0		(0x01)
#define AC300_SYS_BIAS1		(0x02)
#define AC300_SYS_IO		(0x05)
	#define MDIO_DRV	GENMASK(15, 14)
	#define LED_DRV		GENMASK(13, 12)
	#define MII_DRV		GENMASK(11, 10)
	#define CLKIN_PAD_EN	BIT(4)
	#define DPX_LED_IO_EN	BIT(3)
	#define SPD_LED_IO_EN	BIT(2)
	#define LNK_LED_IO_EN	BIT(1)
	#define MII_IO_EN	BIT(0)
	#define ALL_IO_EN	GENMASK(4, 0)
#define AC300_EPHY_CFG		(0x06)
	#define BGS_EFUSE	GENMASK(15, 12)
	#define XMII_SEL	BIT(11)
	#define EPHY_MODE	GENMASK(10, 9)
	#define LED_POL		BIT(1)
	#define SHUTDOWN	BIT(0)
#define AC300_EPHY_BIST		(0x07)

/* EPHY register field */
#define AC300_EPHY_ID		0x00441400
#define MMD_CTL			13
	#define FUN		GENMASK(15, 14)
	#define DEVAD		GENMASK(4, 0)
#define MMD_ADDR_DATA		14
#define PHY_PAGE_SEL		31
	#define PAGE_SEL	GENMASK(12, 8)

enum ac300_ephy_clk_sel {
	EPHY_CLK_SEL_25M = 0,
	EPHY_CLK_SEL_27M = 1,
	EPHY_CLK_SEL_24M = 2,
};

/**
 * -V1- is the first version, most old platform using it, such as sun50iw9/sun300iw1 etc.
 * The efuse bias bitfied table shows below:
 * +--------+--------+----------+
 * | bit[5] | bit[4] | bit[3:0] |
 * +--------+--------+----------+
 * | level  | cali   | bgs[3:0] |
 * +--------+--------+----------+
 */
union ac300_efuse_bias_v1 {
	struct {
		u32 bgs:4;	/* bgs calibration value */
		u32 cali:1;	/* calibrate flag : 0-null, 1-cali */
		u32 level:1;	/* voltage level flag : 0-normal, 1-low */
	};
};

/**
 * -V2- is the second version, the new platform in the future will use it, such as sun8iw22/sun55iw7 etc.
 * The bitfied table shows below:
 * +---------+------------+------------------+-----------------+
 * | bit[14] | bit[13:10] | bit[9:5]         | bit[4:0]        |
 * +---------+------------+------------------+-----------------+
 * | cali    | bgs[3:0]   | txlevel_100[4:0] | txlevel_10[4:0] |
 * +---------+------------+------------------+-----------------+
 */
union ac300_efuse_bias_v2 {
	struct {
		u32 txlevel_10:5;	/* tx level calibration value for 10M */
		u32 txlevel_100:5;	/* tx level calibration value for 100M */
		u32 bgs:4;		/* bgs calibration value */
		u32 cali:1;		/* calibrate flag : 0-null, 1-cali */
	};
};

struct ac300_efuse_bias {
	int version;
	union {
		u32 value;
		union ac300_efuse_bias_v1 v1;
		union ac300_efuse_bias_v2 v2;
	};
};

struct sunxi_ac300 {
	struct pwm_device *pwm;
	struct ac300_efuse_bias bias;
	enum ac300_ephy_clk_sel ephy_clk_sel;
	bool leds_active_low;
	bool started;
};

struct phy_calibrate {
	u32 page;
	u32 reg;
	u32 mask;
	u32 set;
};

struct phy_reg {
	union {
		u16 page;
		u16 devad;
	};
	u16 regnum;
	u16 val;
};

struct ac300_ephy {
	struct device *dev;
	struct sunxi_ac300 ac300;
	struct phy_calibrate *cali;
	struct phy_reg reg_page;
	struct phy_reg reg_mmd;
	int cali_num;
	bool uaps;
	bool eee_intelligent;
	bool eee_802_3az;
};

#define ac300_modify(phydev, regnum, mask, set) \
	mdiobus_modify(phydev->mdio.bus, AC300_MDIO_ADDR, regnum, mask, set)

static u32 sunxi_ac300_read_sid(struct phy_device *phydev, const char *name)
{
	u32 val = 0;

	if (name) {
		if (sunxi_sid_sram_read32((char *)name, &val))
			phydev_warn(phydev, "read efuse %s failed\n", name);
	}

	phydev_dbg(phydev, "read efuse %s val %#x\n", name, val);

	return val;
}

static int sunxi_ac300_calibrate_bgs(struct phy_device *phydev)
{
	struct ac300_ephy *ephy = phydev->priv;
	struct sunxi_ac300 *ac300 = &ephy->ac300;
	struct ac300_efuse_bias *bias = &ac300->bias;
	bool cali;
	u8 bgs;

	switch (bias->version) {
	case 1:
		cali = bias->v1.cali;
		bgs = bias->v1.bgs;
		break;
	case 2:
		cali = bias->v2.cali;
		bgs = bias->v2.bgs;
		break;
	}

	if (cali && bgs)
		ac300_modify(phydev, AC300_EPHY_CFG, BGS_EFUSE, FIELD_PREP(BGS_EFUSE, bgs));

	return 0;
}

static int sunxi_ac300_enable(struct phy_device *phydev)
{
	struct ac300_ephy *ephy = phydev->priv;
	struct sunxi_ac300 *ac300 = &ephy->ac300;

	ac300_modify(phydev, AC300_SYS_CONTROL, EPHY_RESET | CHIP_RESET, 0); /* all reset assert */

	ac300_modify(phydev, AC300_SYS_CONTROL, EPHY_CLK_SEL, FIELD_PREP(EPHY_CLK_SEL, ac300->ephy_clk_sel)); /* clk select */
	phydev_dbg(phydev, "select clk %d\n", ac300->ephy_clk_sel);

	ac300_modify(phydev, AC300_SYS_CONTROL, 0, CHIP_RESET); /* chip reset de-assert */

	ac300_modify(phydev, AC300_EPHY_CFG, SHUTDOWN, 0); /* poweron */

	mdelay(10);

	ac300_modify(phydev, AC300_SYS_CONTROL, 0, REG_CLK_GATING | CLKIN_GAATING); /* clk gating */

	ac300_modify(phydev, AC300_SYS_IO, 0, ALL_IO_EN); /* io enable */

	ac300_modify(phydev, AC300_SYS_CONTROL, 0, EPHY_RESET); /* ephy reset de-assert */

	mdelay(20);

	sunxi_ac300_calibrate_bgs(phydev);

	switch (phydev->interface) {
	case PHY_INTERFACE_MODE_RMII:
		ac300_modify(phydev, AC300_EPHY_CFG, 0, XMII_SEL);
		phydev_dbg(phydev, "set interface : rmii\n");
		break;
	case PHY_INTERFACE_MODE_MII:
		ac300_modify(phydev, AC300_EPHY_CFG, XMII_SEL, 0);
		phydev_dbg(phydev, "set interface : mii\n");
		break;
	default:
		phydev_err(phydev, "set interface unsupport : %s\n", phy_modes(phydev->interface));
	}

	ac300_modify(phydev, AC300_EPHY_CFG, EPHY_MODE, FIELD_PREP(EPHY_MODE, 0)); /* normal mode */

	if (ac300->leds_active_low)
		ac300_modify(phydev, AC300_EPHY_CFG, 0, LED_POL);
	else
		ac300_modify(phydev, AC300_EPHY_CFG, LED_POL, 0);

	ac300_modify(phydev, AC300_EPHY_CFG, 0, SHUTDOWN); /* shutdown */
	mdelay(10);
	ac300_modify(phydev, AC300_EPHY_CFG, SHUTDOWN, 0); /* poweron */

	return 0;
}

static void sunxi_ac300_disable(struct phy_device *phydev)
{
	ac300_modify(phydev, AC300_SYS_IO, ALL_IO_EN, 0); /* io disable */
	ac300_modify(phydev, AC300_EPHY_CFG, 0, SHUTDOWN); /* shutdown */
	ac300_modify(phydev, AC300_SYS_CONTROL, EPHY_RESET | CHIP_RESET, 0); /* all reset assert */
}

static int sunxi_ac300_init(struct phy_device *phydev)
{
	struct ac300_ephy *ephy = phydev->priv;
	struct sunxi_ac300 *ac300 = &ephy->ac300;

	if (ac300->started)
		return 0;

	if (!IS_ERR_OR_NULL(ac300->pwm)) {
		struct pwm_state state;
		pwm_init_state(ac300->pwm, &state);
		if (state.period >= 0) {
			state.duty_cycle = state.period / 2;
			state.enabled = true;
			pwm_apply_state(ac300->pwm, &state);
		}
		pwm_enable(ac300->pwm);
		msleep(50);
	}

	sunxi_ac300_enable(phydev);

	ac300->started = true;

	return 0;
}

static void sunxi_ac300_deinit(struct phy_device *phydev)
{
	struct ac300_ephy *ephy = phydev->priv;
	struct sunxi_ac300 *ac300 = &ephy->ac300;

	if (!ac300->started)
		return ;

	ac300->started = false;

	sunxi_ac300_disable(phydev);

	if (!IS_ERR_OR_NULL(ac300->pwm))
		pwm_disable(ac300->pwm);
}

static int ac300_ephy_parse_str_by_chr(char *str, const char chr, u32 *array, int num)
{
	char *ptr = str;
	char *tstr = NULL;
	int index = 0;
	int ret;

	if (num <= 0)
		return -EINVAL;

	/**
	 * Skip the leading whitespace, find the true split symbol.
	 * And it must be 'address value'.
	 */
	tstr = strim(str);
	while ((ptr = strchr(tstr, chr)) != NULL) {
		/**
		 * Replaced split symbol with a %NUL-terminator temporary.
		 * Will be fixed at end.
		 */
		*ptr = '\0';
		ret = kstrtou32(tstr, 0, &array[index++]);
		if (ret || index >= num)
			goto out;

		tstr = skip_spaces(ptr + 1);
	}

	ret = kstrtou32(tstr, 0, &array[index++]);
	if (ret)
		goto out;

out:
	return index;
}

static int ac300_ephy_read_page(struct phy_device *phydev)
{
	u16 val = __phy_read(phydev, PHY_PAGE_SEL);
	return FIELD_GET(PAGE_SEL, val);
}

static int ac300_ephy_write_page(struct phy_device *phydev, int page)
{
	u16 val = FIELD_PREP(PAGE_SEL, page);
	return __phy_write(phydev, PHY_PAGE_SEL, val);
}

static int ac300_ephy_read_mmd(struct phy_device *phydev, int devnum, u16 regnum)
{
	u16 ctl = FIELD_PREP(DEVAD, devnum);
	int oldpage, ret;

	oldpage = ac300_ephy_read_page(phydev);

	ac300_ephy_write_page(phydev, 0);
	__phy_write(phydev, MMD_CTL, ctl);
	__phy_write(phydev, MMD_ADDR_DATA, regnum);
	ctl |= FIELD_PREP(FUN, 0x1);
	__phy_write(phydev, MMD_CTL, ctl);
	ret = __phy_read(phydev, MMD_ADDR_DATA);

	ac300_ephy_write_page(phydev, oldpage);

	return ret;
}

static int ac300_ephy_write_mmd(struct phy_device *phydev, int devnum, u16 regnum, u16 val)
{
	u16 ctl = FIELD_PREP(DEVAD, devnum);
	int oldpage;

	oldpage = ac300_ephy_read_page(phydev);

	ac300_ephy_write_page(phydev, 0);
	__phy_write(phydev, MMD_CTL, ctl);
	__phy_write(phydev, MMD_ADDR_DATA, regnum);
	ctl |= FIELD_PREP(FUN, 0x1);
	__phy_write(phydev, MMD_CTL, ctl);
	__phy_write(phydev, MMD_ADDR_DATA, val);

	ac300_ephy_write_page(phydev, oldpage);

	return 0;
}

static void ac300_ephy_init_param_v1_low(struct phy_device *phydev)
{
	phy_write_paged(phydev, 1, 0x12, 0x4824); /* Page 1 - Disable APS */
	phy_write_paged(phydev, 2, 0x18, 0x0000); /* Page 2 - PHYAFE TRX optimization */
	phy_write_paged(phydev, 6, 0x14, 0x7809); /* Page 6 - PHYAFE TX optimization */
	phy_write_paged(phydev, 6, 0x13, 0xf000); /* Page 6 - PHYAFE RX optimization */
	phy_write_paged(phydev, 6, 0x10, 0x5523);
	phy_write_paged(phydev, 6, 0x15, 0x3533);
	phy_write_paged(phydev, 8, 0x1d, 0x0844); /* Page 8 - Disable auto offset */
	phy_write_paged(phydev, 8, 0x18, 0x00bc); /* Page 8 - PHYAFE TRX optimization */
}

static void ac300_ephy_init_param_v1_normal(struct phy_device *phydev)
{
	phy_write_paged(phydev, 1, 0x12, 0x4824); /* Page 1 - Disable APS */
	phy_write_paged(phydev, 2, 0x18, 0x0000); /* Page 2 - PHYAFE TRX optimization */
	phy_write_paged(phydev, 6, 0x14, 0x780b); /* Page 6 - PHYAFE TX optimization */
	phy_write_paged(phydev, 6, 0x13, 0xf000); /* Page 6 - PHYAFE RX optimization */
	phy_write_paged(phydev, 6, 0x15, 0x1530);
	phy_write_paged(phydev, 8, 0x18, 0x00bc); /* Page 8 - PHYAFE TRX optimization */
}

static void ac300_ephy_init_param_v1(struct phy_device *phydev)
{
	struct ac300_ephy *ephy = phydev->priv;
	struct sunxi_ac300 *ac300 = &ephy->ac300;
	struct ac300_efuse_bias *bias = &ac300->bias;

	if (bias->v1.cali && bias->v1.level) {
		phydev_dbg(phydev, "ephy init param v1 low\n");
		ac300_ephy_init_param_v1_low(phydev);
	} else {
		phydev_dbg(phydev, "ephy init param v1 normal\n");
		ac300_ephy_init_param_v1_normal(phydev);
	}
}

static void ac300_ephy_init_param_v2(struct phy_device *phydev)
{
	struct ac300_ephy *ephy = phydev->priv;
	struct sunxi_ac300 *ac300 = &ephy->ac300;
	struct ac300_efuse_bias *bias = &ac300->bias;
	u32 val = 0;

	val |= FIELD_PREP(GENMASK(12, 8), bias->v2.txlevel_100);
	val |= BIT(5);
	val |= FIELD_PREP(GENMASK(4, 0), bias->v2.txlevel_10);

	phy_write_paged(phydev, 1, 0x12, 0x4824); /* Page 1 - Disable APS */
	phy_write_paged(phydev, 2, 0x18, 0x0000); /* Page 2 - PHYAFE TRX optimization */
	phy_write_paged(phydev, 3, 0x11, 0x8130); /* Page 3 - Gain default=1, dsp reboot after linkdown */
	phy_write_paged(phydev, 6, 0x14, 0x780f); /* Page 6 - PHYAFE TX optimization */
	phy_write_paged(phydev, 6, 0x13, 0xf000); /* Page 6 - PHYAFE RX optimization */
	phy_write_paged(phydev, 6, 0x10, 0x5523); /* Page 6 - Enable txlevel to AMP, adc_gain=3 */
	phy_write_paged(phydev, 6, 0x15, val);	  /* Page 6 - TXLEVEL cal bit[12:8]|bit[4:0] */
	phy_write_paged(phydev, 8, 0x18, 0x00bc); /* Page 8 - PHYAFE TRX optimization */
	phy_write_paged(phydev, 8, 0x1d, 0x0844); /* Page 8 - Disable auto offset */
	phy_write_paged(phydev, 9, 0x10, 0x000c); /* Page 9 - Clear packet counter */
}

static void ac300_ephy_set_uaps(struct phy_device *phydev, bool enable)
{
	if (enable) {
		phy_modify_paged(phydev, 1, 0x13, 0, BIT(15));
		phydev_info(phydev, "Enable Ultra Auto-Power Saving Setting\n");
	}
}

static void ac300_ephy_set_intelligent_eee(struct phy_device *phydev, bool enable)
{
	if (enable) {
		phy_modify_paged(phydev, 1, 23, 0, BIT(3));
		phydev_info(phydev, "Enable Intelligent EEE Setting\n");
	} else {
		phy_modify_paged(phydev, 1, 23, BIT(3), 0);
	}
}

static void ac300_ephy_set_802_3az_eee(struct phy_device *phydev, bool enable)
{
	if (enable) {
		phy_modify_mmd(phydev, 0x7, 0x3c, 0, BIT(1));
		phy_write_paged(phydev, 2, 24, 0x1000);
		phydev_info(phydev, "Enable 802.3az EEE Setting\n");
	} else {
		phy_modify_mmd(phydev, 0x7, 0x3c, BIT(1), 0);
		phy_write_paged(phydev, 2, 24, 0x0000);
	}
}

static void ac300_ephy_calibrate_overwrite(struct phy_device *phydev)
{
	struct ac300_ephy *ephy = phydev->priv;
	int i;

	if (!ephy->cali || !ephy->cali_num)
		return ;

	for (i = 0; i < ephy->cali_num; i++) {
		struct phy_calibrate *cali = &ephy->cali[i];
		phy_modify_paged(phydev, cali->page, cali->reg, cali->mask, cali->set);
		phydev_dbg(phydev, "overwrite calibrate %d: page(%#x) reg(%#x) mask(%#x) set(%#x)\n",
					i, cali->page, cali->reg, cali->mask, cali->set);
	}
}

static int ac300_ephy_config_init(struct phy_device *phydev)
{
	struct ac300_ephy *ephy = phydev->priv;
	struct sunxi_ac300 *ac300 = &ephy->ac300;
	struct ac300_efuse_bias *bias = &ac300->bias;

	sunxi_ac300_init(phydev);

	switch (bias->version) {
	case 1:
		ac300_ephy_init_param_v1(phydev);
		break;
	case 2:
		ac300_ephy_init_param_v2(phydev);
		break;
	}

	ac300_ephy_set_uaps(phydev, ephy->uaps); /* Set Ultra Auto-Power Saving */
	ac300_ephy_set_intelligent_eee(phydev, ephy->eee_intelligent); /* Set Intelligent EEE */
	ac300_ephy_set_802_3az_eee(phydev, ephy->eee_802_3az); /* Set 802.3az EEE */
	ac300_ephy_calibrate_overwrite(phydev); /* phy register calibrate overwrite */

	return 0;
}

static int ac300_ephy_ack_interrupt(struct phy_device *phydev)
{
	int err;

	err = phy_write_paged(phydev, 0, 16, BIT(15));

	return (err < 0) ? err : 0;
}

static int ac300_ephy_config_intr(struct phy_device *phydev)
{
	int err;

	if (phydev->interrupts == PHY_INTERRUPT_ENABLED) {
		err = ac300_ephy_ack_interrupt(phydev);
		if (err)
			return err;
		err = phy_write_paged(phydev, 0, 17, BIT(15));
	} else {
		err = phy_write_paged(phydev, 0, 17, 0);
		if (err)
			return err;
		err = ac300_ephy_ack_interrupt(phydev);
	}

	return err;
}

#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 11, 0)
irqreturn_t ac300_ephy_handle_interrupt(struct phy_device *phydev)
{
	int irq_status;

	irq_status = phy_read_paged(phydev, 0, 17);
	if (irq_status < 0) {
		phy_error(phydev);
		return IRQ_NONE;
	}

	if (irq_status & BIT(15)) {
		phy_trigger_machine(phydev);
		return IRQ_HANDLED;
	}

	return IRQ_NONE;
}
#endif

static void ac300_ephy_get_wol(struct phy_device *phydev, struct ethtool_wolinfo *wol)
{
	int value;
	struct ac300_ephy *ephy = phydev->priv;
	struct sunxi_ac300 *ac300 = &ephy->ac300;

	if (!ac300->started)
		return;

	wol->supported = WAKE_PHY | WAKE_MAGIC | WAKE_MAGICSECURE | WAKE_UCAST | WAKE_BCAST;
	wol->wolopts = 0;

	value = phy_read_paged(phydev, 0, 0x13);
	if (value & BIT(10)) {
		if (phy_read_paged(phydev, 0, 0x11) & BIT(15))
			wol->wolopts |= WAKE_PHY;
		wol->wolopts |= (WAKE_UCAST | WAKE_MAGIC);
		if (value & BIT(8))
			wol->wolopts |= WAKE_BCAST;
		if (value & BIT(7))
			wol->wolopts |= WAKE_MAGICSECURE;
	}
}

static int ac300_ephy_set_wol(struct phy_device *phydev, struct ethtool_wolinfo *wol)
{
	struct net_device *ndev = phydev->attached_dev;
	struct ac300_ephy *ephy = phydev->priv;
	struct sunxi_ac300 *ac300 = &ephy->ac300;

	if (!ac300->started)
		return 0;

	if (wol->wolopts) {
		if (wol->wolopts & WAKE_PHY)
			phy_modify_paged(phydev, 0, 0x11, 0, BIT(15)); /* Link Status Change INT Enable */
		else
			phy_modify_paged(phydev, 0, 0x11, BIT(15), 0); /* Link Status Change INT Disable */

		if (wol->wolopts & WAKE_BCAST)
			phy_modify_paged(phydev, 0, 0x13, 0, BIT(8)); /* Receive Broadcase Pakcet Enable */
		else
			phy_modify_paged(phydev, 0, 0x13, BIT(8), 0); /* Receive Broadcase Pakcet Disable */

		if (wol->wolopts & WAKE_MAGIC) {
			phy_write_paged(phydev, 0, 0x16, (u16)((ndev->dev_addr[0] << 8) | ndev->dev_addr[1]));
			phy_write_paged(phydev, 0, 0x17, (u16)((ndev->dev_addr[2] << 8) | ndev->dev_addr[3]));
			phy_write_paged(phydev, 0, 0x18, (u16)((ndev->dev_addr[4] << 8) | ndev->dev_addr[5]));
			phy_modify_paged(phydev, 0, 0x11, 0, BIT(14)); /* Magic Packet Detect INT Enable */
		} else {
			phy_modify_paged(phydev, 0, 0x11, BIT(14), 0); /* Magic Packet Detect INT Disable */
		}

		if (wol->wolopts & WAKE_MAGICSECURE) {
			phy_write_paged(phydev, 0, 0x1a, (u16)((wol->sopass[0] << 8) | (wol->sopass[1])));
			phy_write_paged(phydev, 0, 0x1b, (u16)((wol->sopass[2] << 8) | (wol->sopass[3])));
			phy_write_paged(phydev, 0, 0x1c, (u16)((wol->sopass[4] << 8) | (wol->sopass[5])));
			phy_modify_paged(phydev, 0, 0x13, 0, BIT(7)); /* SecureOn Password Check Enable */
		} else {
			phy_modify_paged(phydev, 0, 0x13, BIT(7), 0); /* SecureOn Password Check Disable */
		}

		phy_modify_paged(phydev, 0, 0x10, BIT(14), 0); /* Clear WOL status */
		phy_modify_paged(phydev, 0, 0x13, 0, BIT(10)); /* Wake-On-Lan Enable */
		phydev_info(phydev, "Enable Wake-on-Lan Setting\n");
	} else {
		phy_modify_paged(phydev, 0, 0x13, BIT(10), 0); /* Wake-On-Lan Disable */
		phy_modify_paged(phydev, 0, 0x10, BIT(14), 0); /* Clear WOL status */
		phy_modify_paged(phydev, 0, 0x13, BIT(7), 0); /* SecureOn Password Check Disable */
		phy_modify_paged(phydev, 0, 0x11, BIT(14), 0); /* Magic Packet Detect INT Disable */
		phy_modify_paged(phydev, 0, 0x13, BIT(8), 0); /* Receive Broadcase Pakcet Disable */
		phy_modify_paged(phydev, 0, 0x11, BIT(15), 0); /* Link Status Change INT Disable */
		phydev_info(phydev, "Disable Wake-on-Lan Setting\n");
	}

	return 0;
}

static ssize_t ac300_ephy_page_show(struct device *dev,
		struct device_attribute *attr, char *buf)
{
	struct phy_device *phydev = to_phy_device(dev);
	struct ac300_ephy *ephy = phydev->priv;
	struct phy_reg *reg = &ephy->reg_page;

	return sprintf(buf,
			"page[0x%02x]:regnum[0x%02x] = 0x%04x\n",
			reg->page, reg->regnum, reg->val);
}

static ssize_t ac300_ephy_page_store(struct device *dev,
		struct device_attribute *attr, const char *buf, size_t count)
{
	struct phy_device *phydev = to_phy_device(dev);
	struct ac300_ephy *ephy = phydev->priv;
	struct phy_reg *reg = &ephy->reg_page;
	u32 array[3];
	int ret;

	/* read  : echo [page] [regnum] > page
	 * write : echo [page] [regnum] [val] > page
	 */
	ret = ac300_ephy_parse_str_by_chr((char *)buf, ' ', array, ARRAY_SIZE(array));
	if (ret == 2) {
		reg->page = array[0];
		reg->regnum = array[1];
		reg->val = phy_read_paged(phydev, reg->page, reg->regnum);
	} else if (ret == 3) {
		reg->page = array[0];
		reg->regnum = array[1];
		reg->val = array[2];
		phy_write_paged(phydev, reg->page, reg->regnum, reg->val);
	} else {
		return -EINVAL;
	}

	return count;
}

static ssize_t ac300_ephy_mmd_show(struct device *dev,
		struct device_attribute *attr, char *buf)
{
	struct phy_device *phydev = to_phy_device(dev);
	struct ac300_ephy *ephy = phydev->priv;
	struct phy_reg *reg = &ephy->reg_mmd;

	return sprintf(buf,
			"devad[0x%02x]:regnum[0x%02x] = 0x%04x\n",
			reg->devad, reg->regnum, reg->val);
}

static ssize_t ac300_ephy_mmd_store(struct device *dev,
		struct device_attribute *attr, const char *buf, size_t count)
{
	struct phy_device *phydev = to_phy_device(dev);
	struct ac300_ephy *ephy = phydev->priv;
	struct phy_reg *reg = &ephy->reg_mmd;
	u32 array[3];
	int ret;

	/* read  : echo [devad] [regnum] > mmd
	 * write : echo [devad] [regnum] [val] > mmd
	 */
	ret = ac300_ephy_parse_str_by_chr((char *)buf, ' ', array, ARRAY_SIZE(array));
	if (ret == 2) {
		reg->devad = array[0];
		reg->regnum = array[1];
		reg->val = phy_read_mmd(phydev, reg->devad, reg->regnum);
	} else if (ret == 3) {
		reg->devad = array[0];
		reg->regnum = array[1];
		reg->val = array[2];
		phy_write_mmd(phydev, reg->devad, reg->regnum, reg->val);
	} else {
		return -EINVAL;
	}

	return count;
}

static ssize_t ac300_ephy_packet_show(struct device *dev,
		struct device_attribute *attr, char *buf)
{
	struct phy_device *phydev = to_phy_device(dev);
	u32 tx_pkt_cnt, tx_byte_cnt;
	u32 rx_pkt_cnt, rx_byte_cnt, rx_crc_err_cnt;

	tx_byte_cnt = (phy_read_paged(phydev, 9, 0x15) << 16) | phy_read_paged(phydev, 9, 0x16);
	tx_pkt_cnt = (phy_read_paged(phydev, 9, 0x17) << 16) | phy_read_paged(phydev, 9, 0x18);
	rx_byte_cnt = (phy_read_paged(phydev, 9, 0x19) << 16) | phy_read_paged(phydev, 9, 0x1a);
	rx_pkt_cnt = (phy_read_paged(phydev, 9, 0x1b) << 16) | phy_read_paged(phydev, 9, 0x1c);
	rx_crc_err_cnt = (phy_read_paged(phydev, 9, 0x1d) << 16) | phy_read_paged(phydev, 9, 0x1e);

	return sprintf(buf,
		"TX transmitted packet number : %d\n"
		"TX transmitted byte number : %d\n"
		"RX received packet number : %d\n"
		"RX received byte number : %d\n"
		"RX received CRC error packet number : %d\n",
		tx_pkt_cnt, tx_byte_cnt,
		rx_pkt_cnt, rx_byte_cnt, rx_crc_err_cnt);
}

static ssize_t ac300_ephy_packet_store(struct device *dev,
		struct device_attribute *attr, const char *buf, size_t count)
{
	struct phy_device *phydev = to_phy_device(dev);

	if (!strncmp(buf, "clear", 5)) {
		phy_modify_paged(phydev, 9, 0x10, 0, BIT(2) | BIT(3));
		phydev_info(phydev, "clear tx/rx statistic number\n");
	}

	return count;
}

static struct device_attribute ac300_ephy_debug_attr[] = {
	__ATTR(page, 0644, ac300_ephy_page_show, ac300_ephy_page_store),
	__ATTR(mmd, 0644, ac300_ephy_mmd_show, ac300_ephy_mmd_store),
};

static struct device_attribute ac300_ephy_statistics_attr[] = {
	__ATTR(packet, 0644, ac300_ephy_packet_show, ac300_ephy_packet_store),
};

static __maybe_unused int sunxi_ac300_efuse_bias_resource_v1(struct phy_device *phydev)
{
	struct ac300_ephy *ephy = phydev->priv;
	struct sunxi_ac300 *ac300 = &ephy->ac300;
	struct ac300_efuse_bias *bias = &ac300->bias;
	const char *name;
	u32 val;
	int ret;

	ret = of_property_read_string(ephy->dev->of_node, "efuse-name", &name);
	if (ret)
		return ret;

	val = sunxi_ac300_read_sid(phydev, name);
	bias->value = val;

	if (!bias->v1.cali)
		bias->v1.bgs = 5; /* if bias not cali, use this value as default */

	phydev_dbg(phydev, "efuse bias resource v1, level:%d cali:%d bgs:%d\n",
		bias->v1.level, bias->v1.cali, bias->v1.bgs);

	return 0;
}

static __maybe_unused int sunxi_ac300_efuse_bias_resource_v2(struct phy_device *phydev)
{
	struct ac300_ephy *ephy = phydev->priv;
	struct sunxi_ac300 *ac300 = &ephy->ac300;
	struct ac300_efuse_bias *bias = &ac300->bias;
	const char *name;
	u32 val;
	int ret;

	ret = of_property_read_string(ephy->dev->of_node, "efuse-name", &name);
	if (ret)
		return ret;

	val = sunxi_ac300_read_sid(phydev, name);
	bias->value = val;

	if (!bias->v2.cali) {
		/* if bias not cali, use these value as default */
		bias->v2.bgs = 0;
		bias->v2.txlevel_100 = 0x10;
		bias->v2.txlevel_10 = 0x10;
	}

	phydev_dbg(phydev, "efuse bias resource v2, cali:%d bgs:%d txlevel_100:%d txlevel_10:%d\n",
		bias->v2.cali, bias->v2.bgs, bias->v2.txlevel_100, bias->v2.txlevel_10);

	return 0;
}

#if IS_ENABLED(CONFIG_ARCH_SUN50IW15P1)
static int sunxi_ac300_efuse_bias_resource_sun50iw15p1(struct phy_device *phydev)
{
	struct ac300_ephy *ephy = phydev->priv;
	struct sunxi_ac300 *ac300 = &ephy->ac300;
	struct ac300_efuse_bias *bias = &ac300->bias;
	u32 val_18, val_2c, val_30;

	/**
	 * Between V1 and V2, there also has a specicail middle version for iteration.
	 * The bitfied table for sun50iw15 shows below:
	 * +-------+----------+----------+------------+------------------+------------------+-----------------+
	 * | bit   | bit[12]  | bit[11]  | bit[10:9]  | bit[8:7]         | bit[6:4]         | bit[3:0]        |
	 * +-------+----------+----------+------------+------------------+------------------+-----------------+
	 * | efuse | 0x30[15] | 0x18[11] | 0x18[10:9] | 0x30[14:13]      | 0x2c[31:29]      | 0x18[15:12]     |
	 * +-------+----------+----------+------------+------------------+------------------+-----------------+
	 * | field | cali     | bgs[3:2] | bgs[1:0]   | txlevel_100[4:3] | txlevel_100[2:0] | txlevel_10[4:1] |
	 * +-------+----------+----------+------------+------------------+------------------+-----------------+
	 */
	sunxi_get_module_param_from_sid(&val_18, 0x18, 4);
	sunxi_get_module_param_from_sid(&val_2c, 0x2c, 4);
	sunxi_get_module_param_from_sid(&val_30, 0x30, 4);
	phydev_dbg(phydev, "read efuse 0x18:%#x 0x2c:%#x 0x30:%#x\n", val_18, val_2c, val_30);

	if (!(val_30 & BIT(15))) {
		/* if v2 cali is not set, rollback to v1 */
		bias->version = 1;
		return sunxi_ac300_efuse_bias_resource_v1(phydev);
	}

	bias->version = 2;
	bias->v2.cali = FIELD_GET(BIT(15), val_30);
	if (val_18 & BIT(11))
		bias->v2.bgs = GENMASK(3, 2); /* b'1100 */
	else
		bias->v2.bgs = 0x0; /* b'0000 */
	bias->v2.bgs |= FIELD_GET(GENMASK(10, 9), val_18);
	bias->v2.txlevel_100 = FIELD_PREP(GENMASK(4, 3), FIELD_GET(GENMASK(14, 13), val_30));
	bias->v2.txlevel_100 |= FIELD_PREP(GENMASK(2, 0), FIELD_GET(GENMASK(31, 29), val_2c));
	bias->v2.txlevel_10 = FIELD_PREP(GENMASK(4, 1), FIELD_GET(GENMASK(15, 12), val_18));

	phydev_dbg(phydev, "efuse bias resource sun50iw15p1, cali:%d bgs:%d txlevel_100:%d txlevel_10:%d\n",
		bias->v2.cali, bias->v2.bgs, bias->v2.txlevel_100, bias->v2.txlevel_10);

	return 0;
}
#elif IS_ENABLED(CONFIG_ARCH_SUN252IW1P1)
static int sunxi_ac300_efuse_bias_resource_sun252iw1p1(struct phy_device *phydev)
{
	struct ac300_ephy *ephy = phydev->priv;
	struct sunxi_ac300 *ac300 = &ephy->ac300;
	struct ac300_efuse_bias *bias = &ac300->bias;
	u32 val_24, val_28;

	sunxi_get_module_param_from_sid(&val_24, 0x24, 4);
	sunxi_get_module_param_from_sid(&val_28, 0x28, 4);
	phydev_dbg(phydev, "read efuse 0x24:%#x 0x28:%#x \n", val_24, val_28);

	/**
	 * Between V1 and V2, there also has a specicail middle version for iteration.
	 * The bitfied table for sun50iw15 shows below:
	 * +-------+----------+-----------+------------------+------------------+-----------------+
	 * | bit   | bit[14]  | bit[13:0] |  bit[9:7]        | bit[6:5]         | bit[4:0]        |
	 * +-------+----------+-----------+----------------- +------------------+-----------------+
	 * | efuse | 0x28[7]  | 0x28[6:3] |  0x28[2:0]       | 0x24[31:30]      | 0x24[29:25]     |
	 * +-------+----------+-----------+------------------+------------------+-----------------+
	 * | field | cali     | bgs[3:0]  | txlevel_100[4:2] | txlevel_100[1:0] | txlevel_10[4:0] |
	 * +-------+----------+-----------+------------------+------------------+-----------------+
	 */
	if (!(val_28 & BIT(7))) {
		/* if v2 cali is not set, rollback to v1 */
		bias->version = 1;
		return sunxi_ac300_efuse_bias_resource_v1(phydev);
	}

	bias->version = 2;
	bias->v2.cali = FIELD_GET(BIT(7), val_28);
	bias->v2.bgs = FIELD_PREP(GENMASK(3, 0), FIELD_GET(GENMASK(6, 3), val_28));
	bias->v2.txlevel_100 = FIELD_PREP(GENMASK(4, 2), FIELD_GET(GENMASK(2, 0), val_28));
	bias->v2.txlevel_100 |= FIELD_PREP(GENMASK(1, 0), FIELD_GET(GENMASK(31, 30), val_24));
	bias->v2.txlevel_10 = FIELD_PREP(GENMASK(4, 0), FIELD_GET(GENMASK(29, 25), val_24));

	phydev_dbg(phydev, "efuse bias resource sun252iw1p1, cali:%d bgs:%d txlevel_100:%d txlevel_10:%d\n",
		bias->v2.cali, bias->v2.bgs, bias->v2.txlevel_100, bias->v2.txlevel_10);

	return 0;
}
#endif

static int sunxi_ac300_efuse_bias_resource(struct phy_device *phydev)
{
	struct ac300_ephy *ephy = phydev->priv;
	struct sunxi_ac300 *ac300 = &ephy->ac300;
	struct ac300_efuse_bias *bias = &ac300->bias;
	int version, ret;

	ret = of_property_read_u32(ephy->dev->of_node, "bias-version", &version);
	if (ret || version > 2 || version < 1) {
		phydev_warn(phydev, "failed get bias version, use default 1\n");
		version = 1;
	}

#if IS_ENABLED(CONFIG_ARCH_SUN50IW15P1)
	ret = sunxi_ac300_efuse_bias_resource_sun50iw15p1(phydev);
#elif IS_ENABLED(CONFIG_ARCH_SUN252IW1P1)
	ret = sunxi_ac300_efuse_bias_resource_sun252iw1p1(phydev);
#else
	bias->version = version;
	switch (version) {
	case 2:
		ret = sunxi_ac300_efuse_bias_resource_v2(phydev);
		break;
	case 1:
		ret = sunxi_ac300_efuse_bias_resource_v1(phydev);
		break;
	}
#endif
	phydev_info(phydev, "efuse bias version:%d valude:%#x\n", bias->version, bias->value);

	return ret;
}

static int ac300_ephy_calibrate_resource(struct phy_device *phydev)
{
	struct device *dev = &phydev->mdio.dev;
	struct ac300_ephy *ephy = phydev->priv;
	struct phy_calibrate *cali;
	int elems, align;

	/* ephy calibrate : <[page] [reg] [mask] [set]> */
	align = sizeof(*cali) / sizeof(u32);
	elems = of_property_count_elems_of_size(dev->of_node, "allwinner,ephy-calibrate", sizeof(*cali));
	if (elems > 0) {
		cali = devm_kcalloc(dev, elems, sizeof(*cali), GFP_KERNEL);
		of_property_read_u32_array(dev->of_node, "allwinner,ephy-calibrate", (u32 *)cali, elems * align);
		ephy->cali = cali;
		ephy->cali_num = elems;
	} else {
		phydev_warn(phydev, "phy calibrate elems not aligned to %d\n", align);
	}

	return 0;
}

static int ac300_ephy_probe(struct phy_device *phydev)
{
	struct device *dev = &phydev->mdio.dev;
	struct sunxi_ac300 *ac300;
	struct ac300_ephy *ephy;
	int i, ret;

	ephy = devm_kzalloc(dev, sizeof(*ephy), GFP_KERNEL);
	if (!ephy) {
		phydev_err(phydev, "failed alloc priv data\n");
		return -ENOMEM;
	}
	ephy->dev = dev;
	phydev->priv = ephy;
	ac300 = &ephy->ac300;

	ac300->leds_active_low = of_property_read_bool(dev->of_node, "allwinner,leds-active-low");

	ret = of_property_read_u32(dev->of_node, "allwinner,ephy-clk-sel", &ac300->ephy_clk_sel);
	if (ret) {
		ac300->ephy_clk_sel = EPHY_CLK_SEL_24M;
		phydev_warn(phydev, "failed get clk_sel, use 24M as default\n");
	}

	ac300->pwm = devm_pwm_get(dev, NULL);
	if (!IS_ERR_OR_NULL(ac300->pwm))
		phydev_info(phydev, "get pwm-%d %s\n", ac300->pwm->pwm, ac300->pwm->label);

	ret = sunxi_ac300_efuse_bias_resource(phydev);
	if (ret) {
		phydev_err(phydev, "failed get efuse bias resource, %d\n", ret);
		return ret;
	}

	ephy->uaps = of_property_read_bool(dev->of_node, "allwinner,ephy-uaps");
	ephy->eee_intelligent = of_property_read_bool(dev->of_node, "allwinner,ephy-intelligent-eee");
	ephy->eee_802_3az = of_property_read_bool(dev->of_node, "allwinner,ephy-802.3az-eee");
	if (ephy->eee_802_3az && ephy->eee_intelligent) {
		ephy->eee_intelligent = false;
		phydev_warn(phydev, "intelligent EEE conflict with 802.3az EEE\n");
	}

	ac300_ephy_calibrate_resource(phydev);

	for (i = 0; i < ARRAY_SIZE(ac300_ephy_debug_attr); i++)
		device_create_file(dev, &ac300_ephy_debug_attr[i]);
	for (i = 0; i < ARRAY_SIZE(ac300_ephy_statistics_attr); i++)
		sysfs_add_file_to_group(&dev->kobj, &ac300_ephy_statistics_attr[i].attr, "statistics");

	phydev_info(phydev, "probe success (version %s)\n", AC300_EPHY_VERSION);

	return 0;
}

static void ac300_ephy_remove(struct phy_device *phydev)
{
	struct device *dev = &phydev->mdio.dev;
	int i;

	for (i = 0; i < ARRAY_SIZE(ac300_ephy_statistics_attr); i++)
		sysfs_remove_file_from_group(&dev->kobj, &ac300_ephy_statistics_attr[i].attr, "statistics");
	for (i = 0; i < ARRAY_SIZE(ac300_ephy_debug_attr); i++)
		device_remove_file(dev, &ac300_ephy_debug_attr[i]);

	sunxi_ac300_deinit(phydev);
}

static int ac300_ephy_suspend(struct phy_device *phydev)
{
	int ret;

	ret = genphy_suspend(phydev);
	sunxi_ac300_deinit(phydev);
	phydev_dbg(phydev, "suspend finished\n");

	return ret;
}

static int ac300_ephy_resume(struct phy_device *phydev)
{
	int ret;

	sunxi_ac300_init(phydev);
	ret = genphy_resume(phydev);
	phydev_dbg(phydev, "resume finished\n");

	return ret;
}

static struct phy_driver ac300_ephy_driver[] = {
{
	PHY_ID_MATCH_EXACT(AC300_EPHY_ID),
	.name		= "Allwinner Ethernet AC300 EPHY",
	.features	= PHY_BASIC_FEATURES,
	.probe		= ac300_ephy_probe,
	.remove		= ac300_ephy_remove,
	.suspend	= ac300_ephy_suspend,
	.resume		= ac300_ephy_resume,
	.read_page	= ac300_ephy_read_page,
	.write_page	= ac300_ephy_write_page,
	.read_mmd	= ac300_ephy_read_mmd,
	.write_mmd	= ac300_ephy_write_mmd,
	.config_init	= ac300_ephy_config_init,
	.config_intr	= ac300_ephy_config_intr,
#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 11, 0)
	.handle_interrupt = ac300_ephy_handle_interrupt,
#else
	.ack_interrupt	= ac300_ephy_ack_interrupt,
#endif
	.get_wol	= ac300_ephy_get_wol,
	.set_wol	= ac300_ephy_set_wol,
	.config_aneg	= genphy_config_aneg,
	.read_status	= genphy_read_status,
},
};
module_phy_driver(ac300_ephy_driver);

static struct mdio_device_id __maybe_unused ac300_ephy_tbl[] = {
	{ PHY_ID_MATCH_EXACT(AC300_EPHY_ID) },
	{ }
};
MODULE_DEVICE_TABLE(mdio, ac300_ephy_tbl);

MODULE_DESCRIPTION("Allwinner Ethernet AC300 EPHY Driver");
MODULE_AUTHOR("jingyanliang <jingyanliang@allwinnertech.com>");
MODULE_VERSION(AC300_EPHY_VERSION);
MODULE_LICENSE("GPL");
