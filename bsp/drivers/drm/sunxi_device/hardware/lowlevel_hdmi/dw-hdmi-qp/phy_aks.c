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

#include <linux/i2c.h>
#include <linux/module.h>
#include <linux/regmap.h>

#include "dwqp_dev.h"
#include "phy_aks.h"

/* FPGA Code Control */
#define IS_FPGA_AKS_PHY    (0)

#define _FPGA_PHY_I2C_IDX      (0)
#define _FPGA_PHY_I2C_NAME     "i2c-aks_phy"
#define _FPGA_PHY_I2C_ADDR     (0x5A)

struct aks_phy_s {
	struct device *dev;
	struct regmap      *regmap;
	struct i2c_client  *client;
	struct i2c_adapter *adapter;
};

static struct aks_phy_s *aks_phy;

#if IS_FPGA_AKS_PHY
static const struct regmap_config _fpga_aks_phy_regmap_cfg = {
	.reg_bits = 8,
	.val_bits = 8,
	.max_register = 0xFF,
};

static const struct i2c_device_id _fpga_aks_phy_id[] = {
	{ _FPGA_PHY_I2C_NAME, 0 },
	{ }
};

static int _fpga_phy_i2c_probe(struct i2c_client *client)
{
	aks_phy->regmap = devm_regmap_init_i2c(client, &_fpga_aks_phy_regmap_cfg);
	if (!aks_phy->regmap) {
		hdmi_err("aks phy init i2c regmap failed!\n");
		return -1;
	}

	return 0;
}

static void _fpga_phy_i2c_remove(struct i2c_client *client)
{

}

static struct i2c_driver _fpga_aks_phy_i2c = {
	.driver = {
		.name  = _FPGA_PHY_I2C_NAME,
		.owner = THIS_MODULE,
	},
	.probe  = _fpga_phy_i2c_probe,
	.remove = _fpga_phy_i2c_remove,
	.id_table = _fpga_aks_phy_id,
};

int _fpga_aks_phy_init(void)
{
	struct i2c_board_info info = {
		.type = _FPGA_PHY_I2C_NAME,
		.addr = _FPGA_PHY_I2C_ADDR,
	};

	aks_phy->adapter = i2c_get_adapter(_FPGA_PHY_I2C_IDX);
	if (!aks_phy->adapter)
		goto exit;

	aks_phy->client = i2c_new_client_device(aks_phy->adapter, &info);
	if (!aks_phy->client)
		goto exit_client;

	if (i2c_add_driver(&_fpga_aks_phy_i2c) != 0)
		goto exit_driver;

	return 0;

exit_driver:
	i2c_unregister_device(aks_phy->client);
exit_client:
	i2c_put_adapter(aks_phy->adapter);
exit:
	hdmi_err("%s failed!\n", __func__);
	return -1;
}
#endif

int aks_phy_write(u8 addr, void *data)
{
	unsigned int *value = (unsigned int *)data;

	if (aks_phy && aks_phy->regmap)
		regmap_write(aks_phy->regmap, (unsigned int)addr, *value);

	return 0;
}

int aks_phy_read(u8 addr, void *data)
{
	unsigned int *value = (unsigned int *)data;

	if (aks_phy && aks_phy->regmap)
		regmap_read(aks_phy->regmap, addr, value);

	return 0;
}

int aks_phy_config(void)
{
	/* add aks phy config flow */
	return 0;
}

int aks_phy_disconfig(void)
{
	/* add aks phy disconfig flow */
	return 0;
}

int aks_phy_init(void)
{
	int ret = 0;
	struct dwqp_hdmi_s *hdmi = dwqp_get_hdmi();

	if (aks_phy != NULL) {
		kfree(aks_phy);
		aks_phy = NULL;
	}

	aks_phy = devm_kzalloc(hdmi->dev, sizeof(struct aks_phy_s), GFP_KERNEL);
	if (IS_ERR_OR_NULL(aks_phy)) {
		return -1;
	}
	aks_phy->dev = hdmi->dev;

#if IS_FPGA_AKS_PHY
	ret = _fpga_aks_phy_init();
#endif
	if (ret != 0)
		goto exit;

	return ret;
exit:
	hdmi_err("%s failed!\n", __func__);
	return -1;
}



