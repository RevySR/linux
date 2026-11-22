// SPDX-License-Identifier: GPL-2.0+
/*
 * CPU/i8080 interface panel driver
 *
 * Copyright (C) 2023 Allwinner.
 *
 * This driver supports MCU interface (i8080) panels with command mode
 * and TE (Tearing Effect) signal synchronization.
 */

#include <linux/backlight.h>
#include <linux/gpio/consumer.h>
#include <linux/module.h>
#include <linux/of_platform.h>
#include <linux/platform_device.h>
#include <linux/regulator/consumer.h>
#include <linux/slab.h>
#include <linux/delay.h>
#include <linux/version.h>

#include <drm/drm_crtc.h>
#include <drm/drm_panel.h>
#include <drm/drm_print.h>

#include <video/display_timing.h>
#include <video/of_display_timing.h>
#include "panel-cpu.h"

/**
 * panel_cpu_sleep - Delay for specified milliseconds
 * @msec: delay time in milliseconds
 *
 * Uses msleep for delays > 20ms, usleep_range for shorter delays
 * to avoid interaction with high-resolution timers.
 */
static void panel_cpu_sleep(unsigned int msec)
{
	if (msec == 0)
		return;

	if (msec > 20)
		msleep(msec);
	else
		usleep_range(msec * 1000, (msec + 1) * 1000);
}

static int panel_cpu_disable(struct drm_panel *panel)
{
	if (panel->backlight)
		backlight_disable(panel->backlight);

	return 0;
}

static int panel_cpu_unprepare(struct drm_panel *panel)
{
	struct panel_cpu *cpu = to_panel_cpu(panel);
	struct cpu_gpio_timing *timing;
	int i, items;

	if (cpu->softpwm_gpio)
		gpiod_set_value_cansleep(cpu->softpwm_gpio, 0);

	if (cpu->cs_gpio)
		gpiod_set_value_cansleep(cpu->cs_gpio, 1);
	for (i = GPIO_MAX; i > 0; i--) {
		if (cpu->enable_gpio[i - 1]) {
			gpiod_set_value_cansleep(cpu->enable_gpio[i - 1], 0);
			if (cpu->delay.enable)
				panel_cpu_sleep(cpu->delay.enable);
		}
	}
	if (cpu->reset_gpio) {
		items = cpu->rst_off_seq.items;
		timing = cpu->rst_off_seq.timing;
		for (i = 0; i < items; i++) {
			gpiod_set_value_cansleep(cpu->reset_gpio, timing[i].level);
			panel_cpu_sleep(timing[i].delay);
		}
	}

	for (i = POWER_MAX; i > 0; i--) {
		if (cpu->supply[i - 1]) {
			regulator_disable(cpu->supply[i - 1]);
			if (cpu->delay.power)
				panel_cpu_sleep(cpu->delay.power);
		}
	}

	return 0;
}

int panel_cpu_regulator_enable(struct drm_panel *panel)
{
	struct panel_cpu *cpu = to_panel_cpu(panel);
	int err, i;

#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 6, 0)
	panel->prepared = true;
#endif
	for (i = 0; i < POWER_MAX; i++) {
		if (cpu->supply[i]) {
			err = regulator_enable(cpu->supply[i]);
			if (err < 0) {
				dev_err(cpu->dev, "failed to enable supply%d: %d\n", i, err);
				return err;
			}
			if (cpu->delay.power)
				panel_cpu_sleep(cpu->delay.power);
		}
	}

	if (cpu->cs_gpio)
		gpiod_set_value_cansleep(cpu->cs_gpio, 0);

	if (cpu->softpwm_gpio) {
		if (cpu->delay.softpwm)
			panel_cpu_sleep(cpu->delay.softpwm);
		gpiod_set_value_cansleep(cpu->softpwm_gpio, 1);
	}

	return 0;
}
EXPORT_SYMBOL(panel_cpu_regulator_enable);

static int panel_cpu_prepare(struct drm_panel *panel)
{
	struct panel_cpu *cpu = to_panel_cpu(panel);
	struct cpu_gpio_timing *timing;
	int i, items;

	panel_cpu_regulator_enable(panel);
	for (i = 0; i < GPIO_MAX; i++) {
		if (cpu->enable_gpio[i]) {
			gpiod_set_value_cansleep(cpu->enable_gpio[i], 1);

			if (cpu->delay.enable)
				panel_cpu_sleep(cpu->delay.enable);
		}
	}

	if (cpu->reset_gpio) {
		items = cpu->rst_on_seq.items;
		timing = cpu->rst_on_seq.timing;
		for (i = 0; i < items; i++) {
			gpiod_set_value_cansleep(cpu->reset_gpio, timing[i].level);
			panel_cpu_sleep(timing[i].delay);
		}
	}

	return 0;
}

bool panel_cpu_is_support_backlight(struct drm_panel *panel)
{
	return panel->backlight;
}
EXPORT_SYMBOL(panel_cpu_is_support_backlight);

int panel_cpu_get_backlight_value(struct drm_panel *panel)
{
	if (panel->backlight)
		return backlight_get_brightness(panel->backlight);

	return 0;
}
EXPORT_SYMBOL(panel_cpu_get_backlight_value);

void panel_cpu_set_backlight_value(struct drm_panel *panel, int brightness)
{
	if (!panel->backlight || backlight_is_blank(panel->backlight) || brightness <= 0)
		return;

	// TODO: support backlight mapping
	panel->backlight->props.brightness = brightness;
	backlight_update_status(panel->backlight);
}
EXPORT_SYMBOL(panel_cpu_set_backlight_value);

static int panel_cpu_enable(struct drm_panel *panel)
{
	struct panel_cpu *cpu = to_panel_cpu(panel);

	if (panel->backlight) {
		if (cpu->delay.backlight)
			msleep(cpu->delay.backlight);
		backlight_enable(panel->backlight);
	}

	return 0;
}

static int panel_cpu_get_modes(struct drm_panel *panel, struct drm_connector *connector)
{
	struct panel_cpu *cpu = to_panel_cpu(panel);
	struct drm_display_mode *mode;

	mode = drm_mode_create(connector->dev);
	if (!mode)
		return 0;

	drm_display_mode_from_videomode(&cpu->video_mode, mode);
	mode->type |= DRM_MODE_TYPE_DRIVER | DRM_MODE_TYPE_PREFERRED;
	drm_mode_probed_add(connector, mode);

	/* Set display physical dimensions if available */
	if (cpu->width && cpu->height) {
		connector->display_info.width_mm = cpu->width;
		connector->display_info.height_mm = cpu->height;
	}

	/* Set bus format if specified */
	if (cpu->bus_format)
		drm_display_info_set_bus_formats(&connector->display_info,
						 &cpu->bus_format, 1);

	/* Set bus flags for data order */
	if (cpu->data_mirror)
		connector->display_info.bus_flags |= DRM_BUS_FLAG_DATA_LSB_TO_MSB;
	else
		connector->display_info.bus_flags |= DRM_BUS_FLAG_DATA_MSB_TO_LSB;

	drm_connector_set_panel_orientation(connector, cpu->orientation);

	return 1;
}

static const struct drm_panel_funcs panel_cpu_funcs = {
	.disable = panel_cpu_disable,
	.unprepare = panel_cpu_unprepare,
	.prepare = panel_cpu_prepare,
	.enable = panel_cpu_enable,
	.get_modes = panel_cpu_get_modes,
};

static int panel_simple_parse_cmd_seq(struct device *dev, const u8 *data, int length,
				      struct cpu_cmd_seq *seq)
{
	struct cpu_cmd_header *header;
	struct cpu_cmd_desc *desc;
	char *buf, *d;
	unsigned int i, cnt, len;

	if (!seq)
		return -EINVAL;

	buf = devm_kmemdup(dev, data, length, GFP_KERNEL);
	if (!buf)
		return -ENOMEM;

	d = buf;
	len = length;
	cnt = 0;
	while (len > sizeof(*header)) {
		header = (struct cpu_cmd_header *)d;

		d += sizeof(*header);
		len -= sizeof(*header);

		if (header->payload_length > len) {
			dev_err(dev, "panel-init-sequence: cmd#%u payload_length=%u exceeds remaining buf len=%u\n",
				cnt, header->payload_length, len);
			return -EINVAL;
		}

		d += header->payload_length;
		len -= header->payload_length;
		cnt++;
	}

	if (len) {
		dev_err(dev, "panel-init-sequence: remaining len=%u after parsing %u commands (less than header size)\n",
			len, cnt);
		return -EINVAL;
	}

	seq->cmd_cnt = cnt;
	seq->cmds = devm_kcalloc(dev, cnt, sizeof(*desc), GFP_KERNEL);
	if (!seq->cmds)
		return -ENOMEM;

	d = buf;
	len = length;
	for (i = 0; i < cnt; i++) {
		header = (struct cpu_cmd_header *)d;
		len -= sizeof(*header);
		d += sizeof(*header);

		desc = &seq->cmds[i];
		desc->header = *header;
		desc->payload = d;

		d += header->payload_length;
		len -= header->payload_length;
	}

	return 0;
}

/**
 * of_parse_reset_seq - Parse reset sequence from device tree
 * @cpu: panel_cpu structure
 * @np: device node to parse from
 *
 * Parse reset-on-sequence and reset-off-sequence properties.
 * Each sequence item contains level (0/1) and delay (ms) pairs.
 *
 * Return: 0 on success, negative error code on failure
 */
static int of_parse_reset_seq(struct panel_cpu *cpu, struct device_node *np)
{
	struct property *prop;
	int bytes, rc;
	u32 *p_on = NULL, *p_off = NULL;

	prop = of_find_property(np, "reset-on-sequence", &bytes);
	if (!prop) {
		DRM_INFO("reset-on-sequence property not found\n");
		return -EINVAL;
	}

	p_on = kzalloc(bytes, GFP_KERNEL);
	if (!p_on)
		return -ENOMEM;

	rc = of_property_read_u32_array(np, "reset-on-sequence", p_on, bytes / 4);
	if (rc) {
		DRM_ERROR("parse reset-on-sequence failed\n");
		kfree(p_on);
		return rc;
	}

	cpu->rst_on_seq.items = bytes / 8;
	cpu->rst_on_seq.timing = (struct cpu_gpio_timing *)p_on;

	prop = of_find_property(np, "reset-off-sequence", &bytes);
	if (!prop) {
		DRM_ERROR("reset-off-sequence property not found\n");
		kfree(p_on);
		cpu->rst_on_seq.timing = NULL;
		cpu->rst_on_seq.items = 0;
		return -EINVAL;
	}

	p_off = kzalloc(bytes, GFP_KERNEL);
	if (!p_off) {
		kfree(p_on);
		cpu->rst_on_seq.timing = NULL;
		cpu->rst_on_seq.items = 0;
		return -ENOMEM;
	}

	rc = of_property_read_u32_array(np, "reset-off-sequence", p_off, bytes / 4);
	if (rc) {
		DRM_ERROR("parse reset-off-sequence failed\n");
		kfree(p_on);
		kfree(p_off);
		cpu->rst_on_seq.timing = NULL;
		cpu->rst_on_seq.items = 0;
		return rc;
	}

	cpu->rst_off_seq.items = bytes / 8;
	cpu->rst_off_seq.timing = (struct cpu_gpio_timing *)p_off;

	return 0;
}

static int panel_cpu_parse_dt(struct panel_cpu *cpu)
{
	struct device_node *np = cpu->dev->of_node;
	struct display_timings *disp = NULL;
	struct display_timing *timing = NULL;
	char *power_name = NULL;
	char *gpio_name = NULL;
	int ret, i;
	const void *data;
	int len, err;

	ret = of_drm_get_panel_orientation(np, &cpu->orientation);
	if (ret < 0)
		cpu->orientation = DRM_MODE_PANEL_ORIENTATION_NORMAL;

	disp = of_get_display_timings(np);
	if (!disp) {
		dev_err(cpu->dev, "%pOF: problems parsing panel-timing\n", np);
		return -ENODEV;
	}
	timing = display_timings_get(disp, disp->native_mode);
	if (!timing) {
		dev_err(cpu->dev, "%pOF: problems parsing panel-timing\n", np);
		return -ENODEV;
	}
	videomode_from_timing(timing, &cpu->video_mode);

	/* Parse power supplies */
	for (i = 0; i < POWER_MAX; i++) {
		power_name = kasprintf(GFP_KERNEL, "power%d", i);
		if (!power_name)
			return -ENOMEM;

		cpu->supply[i] = devm_regulator_get_optional(cpu->dev, power_name);
		kfree(power_name);

		if (IS_ERR(cpu->supply[i])) {
			ret = PTR_ERR(cpu->supply[i]);

			if (ret != -ENODEV) {
				if (ret != -EPROBE_DEFER)
					dev_err(cpu->dev,
						"failed to request regulator power%d: %d\n",
						i, ret);
				return ret;
			}

			cpu->supply[i] = NULL;
		}
	}

	/* Get GPIOs and backlight controller. */
	for (i = 0; i < GPIO_MAX; i++) {
		gpio_name = kasprintf(GFP_KERNEL, "enable%d", i);
		if (!gpio_name)
			return -ENOMEM;

		cpu->enable_gpio[i] = devm_gpiod_get_optional(cpu->dev, gpio_name, GPIOD_OUT_HIGH);
		kfree(gpio_name);

		if (IS_ERR(cpu->enable_gpio[i])) {
			ret = PTR_ERR(cpu->enable_gpio[i]);
			dev_err(cpu->dev, "failed to request enable%d GPIO: %d\n", i, ret);
			return ret;
		}
	}

	cpu->reset_gpio = devm_gpiod_get_optional(cpu->dev, "reset", GPIOD_OUT_HIGH);
	if (IS_ERR(cpu->reset_gpio)) {
		ret = PTR_ERR(cpu->reset_gpio);
		dev_err(cpu->dev, "failed to request reset GPIO: %d\n", ret);
		return ret;
	}

	cpu->cs_gpio = devm_gpiod_get_optional(cpu->dev, "cs", GPIOD_OUT_HIGH);
	if (IS_ERR(cpu->cs_gpio)) {
		ret = PTR_ERR(cpu->cs_gpio);
		dev_err(cpu->dev, "failed to request cs GPIO: %d\n", ret);
		return ret;
	}

	cpu->softpwm_gpio = devm_gpiod_get_optional(cpu->dev, "softpwm", GPIOD_OUT_HIGH);
	if (IS_ERR(cpu->softpwm_gpio)) {
		ret = PTR_ERR(cpu->softpwm_gpio);
		dev_err(cpu->dev, "failed to request softpwm GPIO: %d\n", ret);
		return ret;
	}

	/* Parse panel command sequences */
	data = of_get_property(np, "panel-init-sequence", &len);
	if (data) {
		cpu->init_seq = devm_kzalloc(cpu->dev, sizeof(*cpu->init_seq), GFP_KERNEL);
		if (!cpu->init_seq)
			return -ENOMEM;

		err = panel_simple_parse_cmd_seq(cpu->dev, data, len, cpu->init_seq);
		if (err) {
			dev_err(cpu->dev, "failed to parse init sequence\n");
			return err;
		}
	}

	data = of_get_property(np, "panel-exit-sequence", &len);
	if (data) {
		cpu->exit_seq = devm_kzalloc(cpu->dev, sizeof(*cpu->exit_seq), GFP_KERNEL);
		if (!cpu->exit_seq)
			return -ENOMEM;

		err = panel_simple_parse_cmd_seq(cpu->dev, data, len, cpu->exit_seq);
		if (err) {
			dev_err(cpu->dev, "failed to parse exit sequence\n");
			return err;
		}
	}

	data = of_get_property(np, "panel-vsync-sequence", &len);
	if (data) {
		cpu->vsync_seq = devm_kzalloc(cpu->dev, sizeof(*cpu->vsync_seq), GFP_KERNEL);
		if (!cpu->vsync_seq)
			return -ENOMEM;

		err = panel_simple_parse_cmd_seq(cpu->dev, data, len, cpu->vsync_seq);
		if (err) {
			dev_err(cpu->dev, "failed to parse vsync sequence\n");
			return err;
		}
	}

	/* Parse timing delays */
	of_property_read_u32(np, "power-delay-ms", &cpu->delay.power);
	of_property_read_u32(np, "enable-delay-ms", &cpu->delay.enable);
	of_property_read_u32(np, "reset-delay-ms", &cpu->delay.reset);
	of_property_read_u32(np, "backlight-delay-ms", &cpu->delay.backlight);
	of_property_read_u32(np, "softpwm-delay-ms", &cpu->delay.softpwm);

	/* Parse display dimensions (optional) */
	of_property_read_u32(np, "width-mm", &cpu->width);
	of_property_read_u32(np, "height-mm", &cpu->height);

	/* Parse bus format (optional, defaults to RGB888) */
	of_property_read_u32(np, "bus-format", &cpu->bus_format);

	/* Parse data mirror flag (optional) */
	cpu->data_mirror = of_property_read_bool(np, "data-mirror");

	/* Parse reset sequences (optional) */
	of_parse_reset_seq(cpu, np);

	return 0;
}

static int panel_cpu_probe(struct platform_device *pdev)
{
	struct panel_cpu *cpu;
	int ret;

	DRM_INFO("[CPU-PANEL] %s start\n", __func__);
	cpu = devm_kzalloc(&pdev->dev, sizeof(*cpu), GFP_KERNEL);
	if (!cpu)
		return -ENOMEM;

	cpu->dev = &pdev->dev;

	ret = panel_cpu_parse_dt(cpu);
	if (ret < 0)
		return ret;

	drm_panel_init(&cpu->panel, cpu->dev, &panel_cpu_funcs, DRM_MODE_CONNECTOR_DPI);

	ret = drm_panel_of_backlight(&cpu->panel);
	if (ret)
		return ret;

	drm_panel_add(&cpu->panel);
	dev_set_drvdata(cpu->dev, cpu);
	DRM_INFO("[CPU-PANEL] %s finish\n", __func__);
	return 0;
}

static int panel_cpu_remove(struct platform_device *pdev)
{
	struct panel_cpu *cpu = dev_get_drvdata(&pdev->dev);

	drm_panel_remove(&cpu->panel);

	panel_cpu_disable(&cpu->panel);
	panel_cpu_unprepare(&cpu->panel);

	return 0;
}

static const struct of_device_id panel_cpu_of_table[] = {
	{ .compatible = "sunxi-cpu", },
	{ /* Sentinel */ },
};

MODULE_DEVICE_TABLE(of, panel_cpu_of_table);

static struct platform_driver panel_cpu_driver = {
	.probe = panel_cpu_probe,
	.remove = panel_cpu_remove,
	.driver = {
		.name = "sunxi-cpu",
		.of_match_table = panel_cpu_of_table,
	},
};

module_platform_driver(panel_cpu_driver);

MODULE_AUTHOR("xiaozhineng <xiaozhineng@allwinnertech.com>");
MODULE_AUTHOR("hongjiasen <hongjiasen@allwinnertech.com>");
MODULE_DESCRIPTION("CPU Panel Driver");
MODULE_VERSION("1.0.0");
MODULE_LICENSE("GPL");
