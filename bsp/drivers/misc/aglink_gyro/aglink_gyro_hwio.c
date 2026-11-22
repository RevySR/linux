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

#include <linux/kernel.h>
#include <linux/module.h>
#include <linux/i2c.h>
#include <linux/slab.h>
#include <linux/of.h>
#include <linux/slab.h>
#include <linux/platform_device.h>
#include <linux/of_device.h>
#include <linux/module.h>
#include <linux/gpio.h>
#include <linux/of_gpio.h>
#include <uapi/aglink/ag_proto.h>
#include <linux/stddef.h>
#include "aglink_gyro.h"
#include "aglink_debugfs.h"
#include "debug.h"

#define AGLINK_GYRO_VERSION   "1.1.8"
#define OF_ATTRIBUTE_GET_U8(x) ((x) & 0xff)
#define OF_ATTRIBUTE_GET_U16(x) ((x) & 0xffff)

static struct aglink_gyro_data {
	struct gyro_config gyroconfig;
	struct i2c_adapter *twi_adapter;
	struct aglink_gyro_hwio_ops *gyro_hwio;
} *gyro_data;

extern void aglink_gyro_sample_stop(void);
extern void aglink_gyro_sample_stop_with_save(bool save_file);
extern int aglink_gyro_sample_kick_start(void);
extern void aglink_set_param(struct gyro_config gyroconfig);

#if IS_ENABLED(CONFIG_AG_LINK)
extern int aglink_video_subdirfs_init(void);
extern void aglink_video_subdirfs_deinit(void);
extern int aglink_gyro_fast_ipc_get_mode(void);

#else
extern int aglink_gyro_devfs_init(void);
extern int aglink_gyro_devfs_deinit(void);
#endif

static int aglink_gyro_twi_write(u16 addr, u8 reg, const u8 *bufp, u16 len)
{
	int ret = 0;
	u16 gyro_addr;
	u16 w_len = len + 1;
	u8 *buf = NULL;
	struct i2c_msg msg;

	if (!gyro_data || !gyro_data->twi_adapter) {
		ret = -1;
		goto fail0;
	}

	buf = kmalloc(sizeof(u8) * w_len, GFP_KERNEL);
	if (!buf) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "malloc failed\n");
		ret = -1;
		goto fail0;
	}

	buf[0] = reg;
	memcpy(buf + 1, bufp, len);

	gyro_addr = gyro_data->gyroconfig.addr;

	msg.addr = gyro_addr;
	msg.flags = 0;
	msg.len = w_len;
	msg.buf = buf;

	ret = i2c_transfer(gyro_data->twi_adapter, &msg, 1);
	if (ret < 0) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "write failed\n");
		goto fail1;
	}

	kfree(buf);
	return 0;
fail1:
	kfree(buf);
fail0:
	return ret;
}

static int aglink_gyro_twi_read(u16 addr, u8 reg, u8 *bufp, u16 len)
{
	int ret = 0;
	u16 gyro_addr;
	struct i2c_msg msg[2];

	gyro_addr = gyro_data->gyroconfig.addr;

	msg[0].addr = gyro_addr;
	msg[0].flags = 0;
	msg[0].len = 1;
	msg[0].buf = &reg;

	msg[1].addr = gyro_addr;
	msg[1].flags = I2C_M_RD;
	msg[1].len = len;
	msg[1].buf = bufp;

	if (!gyro_data || !gyro_data->twi_adapter) {
		return -1;
	}

	ret = i2c_transfer(gyro_data->twi_adapter, msg, 2);
	if (ret < 0) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "read failed\n");
		return ret;
	}
	return 0;
}

static struct aglink_gyro_hwio_ops  gyro_twi_hwio = {
	.write = aglink_gyro_twi_write,
	.read = aglink_gyro_twi_read,
};

static void aglink_gyro_config_attribute(struct device_node *np, struct gyro_config *gyroconfig)
{
	u32 num = 0;
	const char *gyro_model_name = NULL;

	if (of_property_read_string(np, "gyro_mname", &gyro_model_name) == 0) {
		gyroconfig->mname = gyro_model_name;
		gyro_printk(AGLINK_GYRO_DBG_ALWY, "gyro_mname=%s\n", gyro_model_name);
	}

	if (of_property_read_u32(np, "gyro_take_xl", &num) == 0) {
		gyroconfig->xl_en = OF_ATTRIBUTE_GET_U8(num);
		gyro_printk(AGLINK_GYRO_DBG_ALWY, "gyro_take_xl=%d\n", gyroconfig->xl_en);
	}

	if (of_property_read_u32(np, "gyro_take_gy", &num) == 0) {
		gyroconfig->gy_en = OF_ATTRIBUTE_GET_U8(num);
		gyro_printk(AGLINK_GYRO_DBG_ALWY, "gyro_take_gy=%d\n", gyroconfig->gy_en);
	}

	if (gyroconfig->gy_en || gyroconfig->xl_en) {
		if (of_property_read_u32(np, "gyro_take_speed", &num) == 0) {
			gyroconfig->speed = OF_ATTRIBUTE_GET_U8(num);
			gyro_printk(AGLINK_GYRO_DBG_ALWY, "gyro_take_speed=%d\n", gyroconfig->speed);
		}
	}

	if (of_property_read_u32(np, "gyro_take_ts", &num) == 0) {
		gyroconfig->ts_en = OF_ATTRIBUTE_GET_U8(num);
		gyro_printk(AGLINK_GYRO_DBG_ALWY, "gyro_take_ts=%d\n", gyroconfig->ts_en);
	}

	if (of_property_read_u32(np, "gyro_int_sel", &num) == 0) {
		gyroconfig->int_sel = OF_ATTRIBUTE_GET_U8(num);
		gyro_printk(AGLINK_GYRO_DBG_ALWY, "gyro_int_sel=%d\n", gyroconfig->int_sel);
	}

	if (of_property_read_u32(np, "addr", &num) == 0) {
		gyroconfig->addr = OF_ATTRIBUTE_GET_U16(num);
		gyro_printk(AGLINK_GYRO_DBG_ALWY, "addr=%d\n", gyroconfig->addr);
	}

	if (of_property_read_u32(np, "gyro_fifo_deep", &gyroconfig->fifo_deep) == 0)
		gyro_printk(AGLINK_GYRO_DBG_ALWY, "gyro_fifo_deep=%d\n", gyroconfig->fifo_deep);

	if (gyroconfig->int_sel) {
		gyroconfig->gpio_num = of_get_named_gpio(np, "gpio", 0);
		if (gyroconfig->gpio_num < 0) {
			gyro_printk(AGLINK_GYRO_DBG_ERROR, "get gyro intio fail, take gyro by timer\n");
			gyroconfig->int_sel = 0;
		} else {
			gyroconfig->gpio_active = of_property_read_bool(np, "gpio-active-high");
			gyro_printk(AGLINK_GYRO_DBG_ALWY, "take gyro by gpio int: gpio_num=%d, gpio_active=%d\n",
						gyroconfig->gpio_num, gyroconfig->gpio_active);
		}
	}
}

int aglink_gyro_imu_init(void)
{
	int ret = 0;
	gyro_printk(AGLINK_GYRO_DBG_ALWY, "aglink gyro imu init\n");
	if (gyro_data) {
		ret = aglink_gpro_chip_probe(gyro_data->gyro_hwio, gyro_data->gyroconfig);
		if (ret) {
			gyro_printk(AGLINK_GYRO_DBG_ERROR, "aglink_gpro_chip_probe failed! ret = %d\n", ret);
			return -1;
		}
	}
	return 0;
}

void aglink_gyro_imu_deinit(void)
{
	gyro_printk(AGLINK_GYRO_DBG_ALWY, "aglink gyro imu deinit\n");
	if (gyro_data) {
		aglink_gpro_chip_remove(gyro_data->gyroconfig);
	}
}

static int aglink_gyro_hwio_init(struct device_node *np)
{
	struct device_node *hwio_node;
	struct i2c_adapter *adapter;
	s32 ret;

	gyro_data = aglink_gyro_zmalloc(sizeof(*gyro_data));
	if (!gyro_data) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "Failed to malloc gyro_data\n");
		return -1;
	}

	hwio_node = of_parse_phandle(np, "hwio", 0);
	if (!hwio_node) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "Missing hwio specification\n");
		ret = -1;
		goto failed;
	}

	if (!strncmp("twi", hwio_node->name, sizeof("twi")-1)) {
		adapter = of_find_i2c_adapter_by_node(hwio_node);
		of_node_put(hwio_node);
		if (!adapter) {
			gyro_printk(AGLINK_GYRO_DBG_ERROR, "Failed to find I2C adapter\n");
			ret = -1;
			goto failed;
		}
		gyro_data->twi_adapter = adapter;
		gyro_data->gyro_hwio = &gyro_twi_hwio;
	} else {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "The gyrocope device has no twi or spi node selected\n");
		ret = -1;
		goto failed;
	}
	gyro_printk(AGLINK_GYRO_DBG_ALWY, "The gyrocope device select %s\n", hwio_node->name);

	aglink_gyro_config_attribute(np, &gyro_data->gyroconfig);

	aglink_gyro_set_ops(gyro_data->gyroconfig.mname);

	ret = aglink_gyro_imu_init();
	if (ret) {
		goto failed;
	}

	return 0;
failed:
	aglink_gyro_free(gyro_data);
	gyro_data = NULL;
	return ret;
}

static int aglink_gyro_hwio_deinit(void)
{
	if (!gyro_data)
		goto out;
	aglink_gpro_chip_remove(gyro_data->gyroconfig);
	aglink_gyro_clear_ops();
	aglink_gyro_free(gyro_data);
	gyro_data = NULL;
out:
	return 0;
}

static int aglink_gyro_probe(struct platform_device *pdev)
{
	struct device *dev = &pdev->dev;
	struct device_node *np = dev->of_node;
	__maybe_unused int mode;
	int ret;

#if IS_ENABLED(CONFIG_AG_LINK)
	mode = aglink_gyro_fast_ipc_get_mode();
	if (mode != AG_MODE_VIDEO && mode != AG_MODE_PHOTO && mode != AG_MODE_AOV)
		return 0;
#endif

	gyro_printk(AGLINK_GYRO_DBG_ALWY, "aglink gyro version: %s\n", AGLINK_GYRO_VERSION);

	ret = aglink_gyro_hwio_init(np);
	if (ret) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "aglink gyro hwio init failed\n");
		return ret;
	}

#if IS_ENABLED(CONFIG_AG_LINK)
	aglink_set_param(gyro_data->gyroconfig);
	ret = aglink_gyro_sample_kick_start();
	if (ret) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "aglink gyro start sample failed\n");
		return ret;
	}

	aglink_video_subdirfs_init();
#else
	aglink_set_param(gyro_data->gyroconfig);
	ret = aglink_gyro_devfs_init();
	if (ret) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "aglink gyro devfs init failed\n");
		return ret;
	}
#endif

	ret = aglink_gyro_debugfs_create();
	if (ret) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "Failed to create gyro debugfs node\n");
		return ret;
	}

	return 0;
}

static void aglink_gyro_shutdown(struct platform_device *pdev)
{
	__maybe_unused int mode;

#if IS_ENABLED(CONFIG_AG_LINK)
	mode = aglink_gyro_fast_ipc_get_mode();
	if (mode != AG_MODE_VIDEO && mode != AG_MODE_PHOTO  && mode != AG_MODE_AOV)
		return;
#endif

	gyro_printk(AGLINK_GYRO_DBG_ALWY, "aglink gyro shutdown\n");
	aglink_gyro_sample_stop_with_save(false);
#if IS_ENABLED(CONFIG_AG_LINK)
	aglink_video_subdirfs_deinit();
#else
	aglink_gyro_devfs_deinit();
#endif
	aglink_gyro_debugfs_remove();
	aglink_gyro_hwio_deinit();
}

static int aglink_gyro_remove(struct platform_device *pdev)
{
	__maybe_unused int mode;

#if IS_ENABLED(CONFIG_AG_LINK)
	mode = aglink_gyro_fast_ipc_get_mode();
	if (mode != AG_MODE_VIDEO && mode != AG_MODE_PHOTO  && mode != AG_MODE_AOV)
		return 0;
#endif

	aglink_gyro_sample_stop();
#if IS_ENABLED(CONFIG_AG_LINK)
	aglink_video_subdirfs_deinit();
#else
	aglink_gyro_devfs_deinit();
#endif
	aglink_gyro_debugfs_remove();
	return aglink_gyro_hwio_deinit();
}
#ifdef CONFIG_PM
static int aglink_gyro_suspend(struct device *dev)
{
	__maybe_unused int mode;

#if IS_ENABLED(CONFIG_AG_LINK)
	mode = aglink_gyro_fast_ipc_get_mode();
	if (mode != AG_MODE_VIDEO && mode != AG_MODE_PHOTO  && mode != AG_MODE_AOV)
		return 0;
#endif

	gyro_printk(AGLINK_GYRO_DBG_ALWY, "aglink gyro suspend\n");
	aglink_gyro_set_low_power(AGLINK_GYRO_POWER_MODE_SLEEP);
	aglink_gyro_sample_stop();
	gyro_printk(AGLINK_GYRO_DBG_ALWY, "aglink gyro suspend success\n");
	return 0;
}

static int aglink_gyro_resume(struct device *dev)
{
	int ret;
	int retry_count = 0;
	const int max_retries = 3;
	__maybe_unused int mode;

#if IS_ENABLED(CONFIG_AG_LINK)
	mode = aglink_gyro_fast_ipc_get_mode();
	if (mode != AG_MODE_VIDEO && mode != AG_MODE_PHOTO  && mode != AG_MODE_AOV)
		return 0;
#endif

	gyro_printk(AGLINK_GYRO_DBG_ALWY, "aglink gyro resume\n");

	if (!gyro_data) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "gyro_data is NULL\n");
		return -1;
	}

	if (ret) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "aglink gyro hwio init failed during resume after %d retries\n", max_retries);
		return ret;
	}

	aglink_set_param(gyro_data->gyroconfig);
	aglink_gyro_set_low_power(AGLINK_GYRO_POWER_MODE_ACTIVE);

	for (retry_count = 0; retry_count < max_retries; retry_count++) {
		ret = aglink_gyro_sample_kick_start();
		if (ret == 0)
			break;

		gyro_printk(AGLINK_GYRO_DBG_ERROR, "aglink gyro start sample failed during resume, retry %d/%d\n",
				retry_count + 1, max_retries);
		msleep(20);
	}

	if (ret) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "aglink gyro start sample failed during resume after %d retries\n", max_retries);
		aglink_gyro_imu_deinit();
		return ret;
	}

	gyro_printk(AGLINK_GYRO_DBG_ALWY, "aglink gyro resume success\n");
	return 0;
}

static const struct dev_pm_ops gyro_pm_ops = {
    .suspend = aglink_gyro_suspend,
    .resume = aglink_gyro_resume,
};
#endif

static const struct of_device_id aglink_gyro_of_match[] = {
	{
		.compatible = "allwinner,gyro-aglink",
	},
	{ }
};

MODULE_DEVICE_TABLE(of, aglink_gyro_of_match);

static struct platform_driver aglink_gyro_driver = {
	.driver = {
		.name = "aglink_gyro",
		.of_match_table = aglink_gyro_of_match,
#ifdef CONFIG_PM
		.pm = &gyro_pm_ops,
#endif
	},
	.probe = aglink_gyro_probe,
	.remove = aglink_gyro_remove,
	.shutdown = aglink_gyro_shutdown,
};

int __init aglink_gyro_init(void)
{
	return platform_driver_register(&aglink_gyro_driver);
}

void __exit aglink_gyro_exit(void)
{
	platform_driver_unregister(&aglink_gyro_driver);
}

#if IS_ENABLED(CONFIG_AG_LINK)
arch_initcall(aglink_gyro_init);
#else
late_initcall(aglink_gyro_init);
#endif
//postcore_initcall(aglink_gyro_init);
module_exit(aglink_gyro_exit);

MODULE_AUTHOR("Allwinner");
MODULE_DESCRIPTION("Allwinner AGLINK gyro driver");
MODULE_LICENSE("GPL");
MODULE_VERSION(AGLINK_GYRO_VERSION);
MODULE_ALIAS("aglink gyro");
