// SPDX-License-Identifier: GPL-2.0+
/*
 * Generic RGB panel driver
 *
 * Copyright (C) 2023 Allwinner.
 *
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
#include <linux/of.h>

#include <drm/drm_crtc.h>
#include <drm/drm_panel.h>
#include <drm/drm_print.h>

#include <video/display_timing.h>
#include <video/of_display_timing.h>
#include "panel-rgb.h"


static void protocol_set_cs(struct panel_rgb *rgb, unsigned char val)
{
	if (rgb->cs_gpio)
		gpiod_set_value_cansleep(rgb->cs_gpio, val);
}

static void protocol_set_clk(struct panel_rgb *rgb, unsigned char val)
{
	if (rgb->clk_gpio)
		gpiod_set_value_cansleep(rgb->clk_gpio, val);
}

static void protocol_set_data(struct panel_rgb *rgb, unsigned char val)
{
	if (rgb->data_gpio)
		gpiod_set_value_cansleep(rgb->data_gpio, val);
}

static void panel_rgb_sleep(unsigned int msec)
{
	if (msec > 20)
		msleep(msec);
	else
		usleep_range(msec * 1000, (msec + 1) * 1000);
}

/**
 * spi_16bit_3wire_mode - Write 16-bit value using 3-wire SPI protocol
 * @rgb: Pointer to panel_rgb structure
 * @value: 16-bit value to write
 */
static void spi_16bit_3wire_mode(struct panel_rgb *rgb, u16 value)
{
	u32 i;

	protocol_set_cs(rgb, 1);
	protocol_set_data(rgb, 1);
	protocol_set_clk(rgb, 1);
	usleep_range(5, 10);
	protocol_set_cs(rgb, 0);
	usleep_range(5, 10);
	for (i = 0; i < 16; i++) {
		usleep_range(5, 10);
		protocol_set_clk(rgb, 0);
		if (value & 0x8000)
			protocol_set_data(rgb, 1);
		else
			protocol_set_data(rgb, 0);
		value <<= 1;
		usleep_range(5, 10);
		protocol_set_clk(rgb, 1);
	}
	usleep_range(5, 10);
	protocol_set_data(rgb, 1);
	protocol_set_cs(rgb, 1);
}

/**
 * spi_9bit_3wire_mode - Write 9-bit value using 3-wire SPI protocol
 * @rgb: Pointer to panel_rgb structure
 * @byte: 8-bit value to write
 * @is_data: Whether this is a command (false) or data (true)
 *
 * For 9-bit SPI, the first bit (MSB) is the command/data indicator (D/CX):
 * - 0: Command
 * - 1: Data
 * The remaining 8 bits are the actual value.
 */
static void spi_9bit_3wire_mode(struct panel_rgb *rgb, u8 byte, bool is_data)
{
	u32 i;
	u16 value = (is_data << 8) | byte;

	protocol_set_cs(rgb, 1);
	protocol_set_data(rgb, 1);
	protocol_set_clk(rgb, 1);
	usleep_range(5, 10);
	protocol_set_cs(rgb, 0);
	usleep_range(5, 10);
	for (i = 0; i < 9; i++) {
		usleep_range(5, 10);
		protocol_set_clk(rgb, 0);
		if (value & 0x100)
			protocol_set_data(rgb, 1);
		else
			protocol_set_data(rgb, 0);
		value <<= 1;
		usleep_range(5, 10);
		protocol_set_clk(rgb, 1);
	}
	usleep_range(5, 10);
	protocol_set_data(rgb, 1);
	protocol_set_cs(rgb, 1);
}

/**
 * spi_9bit_write - Write command and data using 9-bit SPI protocol
 * @rgb: Pointer to panel_rgb structure
 * @cmd: Command byte to write
 * @data: Pointer to data bytes (NULL if no data)
 * @data_len: Number of data bytes to write
 *
 * Writes a command byte followed by optional data bytes using 9-bit SPI protocol.
 * The command byte has the 9th bit set to 0, data bytes have the 9th bit set to 1.
 */
static void spi_9bit_write(struct panel_rgb *rgb, u8 cmd, const u8 *data, u32 data_len)
{
	u32 i;
	/* Write command byte with is_data=false (D/CX=0) */
	spi_9bit_3wire_mode(rgb, cmd, false);

	/* Write data bytes with is_data=true (D/CX=1) */
	for (i = 0; i < data_len; i++)
		spi_9bit_3wire_mode(rgb, data[i], true);
}

/**
 * spi_8bit_write_byte - Write a single byte using 8-bit SPI protocol
 * @rgb: Pointer to panel_rgb structure
 * @byte: Byte to write
 * @keep_cs_low: Whether to keep CS low after writing (true = keep low, false = release CS)
 * @mode: SPI mode (2 bits):
 *        - Bit 1 (0x2): CPOL (Clock Polarity)
 *        - Bit 0 (0x1): CPHA (Clock Phase)
 *        - Mode 0: CPOL=0, CPHA=0
 *        - Mode 1: CPOL=0, CPHA=1
 *        - Mode 2: CPOL=1, CPHA=0
 *        - Mode 3: CPOL=1, CPHA=1
 */
static void spi_8bit_write_byte(struct panel_rgb *rgb, u8 byte, bool keep_cs_low, u8 mode)
{
	u32 i;
	bool cpol = mode & 0x2;
	bool cpha = mode & 0x1;

	if (keep_cs_low) {
		protocol_set_cs(rgb, 0);
		usleep_range(5, 10);
	}

	protocol_set_clk(rgb, cpol);
	usleep_range(5, 10);

	for (i = 0; i < 8; i++) {
		bool bit = (byte & (0x80 >> i)) != 0;

		if (cpha) {
			usleep_range(5, 10);
			protocol_set_clk(rgb, !cpol);
			usleep_range(5, 10);
			protocol_set_data(rgb, bit);
			usleep_range(5, 10);
			protocol_set_clk(rgb, cpol);
		} else {
			protocol_set_data(rgb, bit);
			usleep_range(5, 10);
			protocol_set_clk(rgb, !cpol);
			usleep_range(5, 10);
			protocol_set_clk(rgb, cpol);
		}
		usleep_range(5, 10);
	}

	if (!keep_cs_low) {
		protocol_set_clk(rgb, cpol);
		usleep_range(5, 10);
		protocol_set_cs(rgb, 1);
		usleep_range(5, 10);
	}
}

/**
 * spi_8bit_write - Write command and data using 8-bit SPI protocol
 * @rgb: Pointer to panel_rgb structure
 * @cmd: Command byte to write
 * @data: Pointer to data bytes (NULL if no data)
 * @data_len: Number of data bytes to write
 * @mode: SPI mode (0-3, encoded as 2 bits: CPOL<<1 | CPHA)
 *
 * This function writes a command followed by optional data bytes
 * using the specified SPI mode. The CS line is kept low throughout
 * the entire transaction until the last byte is written.
 */
static void spi_8bit_write(struct panel_rgb *rgb, u8 cmd, const u8 *data, u32 data_len, u8 mode)
{
	u32 i;

	spi_8bit_write_byte(rgb, cmd, true, mode);

	for (i = 0; i < data_len; i++) {
		bool is_last = (i == data_len - 1);

		spi_8bit_write_byte(rgb, data[i], !is_last, mode);
	}
}

/**
 * protocol_write - Unified protocol write interface for different SPI modes
 * @rgb: Pointer to panel_rgb structure
 * @cmd: Command value (16-bit value for MODE_SPI_16BIT_3WIRE, 8-bit command for 8-bit modes)
 * @data: Pointer to data bytes (only used for 8-bit modes, NULL if no data)
 * @data_len: Number of data bytes (only used for 8-bit modes)
 *
 * This function provides a unified interface for writing commands and data
 * using different SPI protocols:
 * - MODE_SPI_16BIT_3WIRE (0): 16-bit 3-wire SPI mode
 * - MODE_SPI_8BIT_MODE0 (1): 8-bit SPI mode 0 (CPOL=0, CPHA=0)
 * - MODE_SPI_8BIT_MODE1 (2): 8-bit SPI mode 1 (CPOL=0, CPHA=1)
 * - MODE_SPI_8BIT_MODE2 (3): 8-bit SPI mode 2 (CPOL=1, CPHA=0)
 * - MODE_SPI_8BIT_MODE3 (4): 8-bit SPI mode 3 (CPOL=1, CPHA=1)
 * - MODE_SPI_9BIT_3WIRE (5): 9-bit 3-wire SPI mode
 *   (9th bit is command/data indicator, 0=cmd, 1=data)
 *
 * For 8-bit modes, the protocol_mode value is converted to SPI mode by subtracting 1,
 * resulting in modes 0-3 which encode CPOL and CPHA as 2 bits.
 */
static void protocol_write(struct panel_rgb *rgb, u32 cmd, const u8 *data, u32 data_len)
{
	switch (rgb->protocol_mode) {
	case MODE_SPI_16BIT_3WIRE:
		spi_16bit_3wire_mode(rgb, (u16)cmd);
		break;
	case MODE_SPI_8BIT_MODE0:
	case MODE_SPI_8BIT_MODE1:
	case MODE_SPI_8BIT_MODE2:
	case MODE_SPI_8BIT_MODE3:
		spi_8bit_write(rgb, (u8)cmd, data, data_len,
			rgb->protocol_mode - MODE_SPI_8BIT_MODE0);
		break;
	case MODE_SPI_9BIT_3WIRE:
		spi_9bit_write(rgb, (u8)cmd, data, data_len);
		break;
	default:
		DRM_WARN("Unknown protocol mode: %d\n", rgb->protocol_mode);
		break;
	}
}

/**
 * panel_simple_parse_cmd_seq - Parse DTS command sequence format
 * @dev: Device pointer
 * @data: DTS binary data
 * @length: Data length
 * @seq: Output panel command sequence
 *
 * DTS format: delay(1 byte) + payload_length(1 byte) + data(payload_length bytes)
 * Where data's first byte is the command, followed by arguments
 *
 * Returns 0 on success, negative error code on failure
 */
static int panel_simple_parse_cmd_seq(struct device *dev,
		const u8 *data, int length,
		struct panel_cmd_seq *seq,
		enum protocol_mode protocol_mode)
{
	struct panel_cmd_desc *desc;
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

	/* First pass: count number of commands */
	while (len >= 2) {
		/* DTS format: delay(1) + payload_length(1) + data(payload_length) */
		u8 payload_len = d[1];

		/* Check if we have enough data for this command */
			if (len < 2 + payload_len) {
				dev_err(dev, "panel-init-sequence: cmd#%u payload_length=%u exceeds remaining len=%u\n",
					cnt, payload_len, len);
				return -EINVAL;
			}

		d += 2 + payload_len;
		len -= 2 + payload_len;
		cnt++;
	}

	if (len) {
		dev_err(dev, "panel-init-sequence: remaining len=%u less than header size\n", len);
		return -EINVAL;
	}

	seq->cmd_cnt = cnt;
	seq->cmds = devm_kcalloc(dev, cnt, sizeof(*desc), GFP_KERNEL);
	if (!seq->cmds)
		return -ENOMEM;

	/* Second pass: parse commands into structure */
	d = buf;
	len = length;
	for (i = 0; i < cnt; i++) {
		/* DTS format: delay(1) + payload_length(1) + data(payload_length) */
		u8 delay = d[0];
		u8 payload_len = d[1];

		len -= 2;
		d += 2;

		desc = &seq->cmds[i];
		desc->header.delay = delay;
		desc->header.payload_length = payload_len;

		/* Allocate separate memory for payload to avoid dangling pointer */
		if (payload_len > 0) {
			desc->payload = devm_kmemdup(dev, d, payload_len, GFP_KERNEL);
			if (!desc->payload) {
				/* devm_* will auto-free previously allocated memory */
				return -ENOMEM;
			}
		} else {
			desc->payload = NULL;
		}

		/* Precompute 16-bit command only for MODE_SPI_16BIT_3WIRE */
		desc->precomputed_cmd = 0;
		if (protocol_mode == MODE_SPI_16BIT_3WIRE && payload_len > 0 && payload_len <= 2) {
			u16 cmd_value = 0;
			int j;

			for (j = 0; j < payload_len; j++)
				cmd_value |= (desc->payload[j] << (8 * (payload_len - 1 - j)));

			desc->precomputed_cmd = cmd_value;
		}

		d += payload_len;
		len -= payload_len;
	}

	return 0;
}

/**
 * execute_sequence - Execute panel initialization or exit sequence
 * @rgb: Pointer to panel_rgb structure
 * @is_init: True for initialization sequence, false for exit sequence
 *
 * This function executes either the initialization or exit sequence for the panel
 * based on the configured protocol mode:
 *
 * For 8-bit SPI modes (MODE_SPI_8BIT_MODE0 to MODE_SPI_8BIT_MODE3):
 * - Parses sequence data in format: delay_ms data_len cmd data0 data1 ...
 * - data_len = 1 + number_of_data_bytes (1 for cmd, rest for data)
 * - Executes command and data bytes immediately using protocol_write
 *
 * For 16-bit SPI mode (MODE_SPI_16BIT_3WIRE):
 * - Executes precomputed commands with appropriate delays
 *
 * Returns 0 on success, -EINVAL if sequence is invalid
 */
static int execute_sequence(struct panel_rgb *rgb, bool is_init)
{
	struct panel_cmd_seq *seq;
	int i;

	/* Get the appropriate sequence */
	seq = is_init ? rgb->init_cmd_seq : rgb->exit_cmd_seq;

	/* Defensive checks: return if sequence is invalid */
	if (!seq || !seq->cmds || seq->cmd_cnt == 0)
		return 0;

	/* Execute each command in the sequence */
	for (i = 0; i < seq->cmd_cnt; i++) {
		struct panel_cmd_desc *cmd = &seq->cmds[i];

		/* Write command and data based on protocol mode */
		if (cmd->header.payload_length > 0 && !cmd->payload) {
			dev_err(rgb->dev, "panel-init-sequence: cmd#%d payload_length=%d but payload is NULL, skip\n",
				i, cmd->header.payload_length);
			if (cmd->header.delay > 0)
				panel_rgb_sleep(cmd->header.delay);
			continue;
		}
		switch (rgb->protocol_mode) {
		case MODE_SPI_16BIT_3WIRE:
			/* 16-bit SPI mode: use precomputed 16-bit value */
			if (cmd->header.payload_length <= 2) {
				protocol_write(rgb, cmd->precomputed_cmd, NULL, 0);
			} else {
				dev_err(rgb->dev, "panel-init-sequence: cmd#%d payload_length=%d > 2 for 16-bit mode, skip\n",
					i, cmd->header.payload_length);
			}
			break;
		case MODE_SPI_8BIT_MODE0:
		case MODE_SPI_8BIT_MODE1:
		case MODE_SPI_8BIT_MODE2:
		case MODE_SPI_8BIT_MODE3:
		case MODE_SPI_9BIT_3WIRE:
			/* 8-bit and 9-bit SPI modes: write command and data */
			if (cmd->header.payload_length > 0) {
				u8 cmd_byte = cmd->payload[0];
				const u8 *data_ptr = NULL;
				u32 data_len = 0;

				if (cmd->header.payload_length > 1) {
					data_ptr = &cmd->payload[1];
					data_len = cmd->header.payload_length - 1;
				}

				protocol_write(rgb, cmd_byte, data_ptr, data_len);
			}
			break;
		default:
			DRM_WARN("Unknown protocol mode: %d\n", rgb->protocol_mode);
			break;
		}

		/* Delay after command execution */
		if (cmd->header.delay > 0)
			panel_rgb_sleep(cmd->header.delay);
	}

	return 0;
}

static int panel_rgb_disable(struct drm_panel *panel)
{
	struct panel_rgb *rgb_panel = to_panel_rgb(panel);

	if (rgb_panel->backlight)
		backlight_disable(rgb_panel->backlight);

	return 0;
}

static int panel_rgb_unprepare(struct drm_panel *panel)
{
	struct panel_rgb *rgb_panel = to_panel_rgb(panel);
	int i;

	/* Execute exit sequence */
	DRM_INFO("Executing panel exit sequence\n");
	execute_sequence(rgb_panel, false);

	for (i = GPIO_MAX; i > 0; i--) {
		if (rgb_panel->enable_gpio[i - 1]) {
			gpiod_set_value_cansleep(rgb_panel->enable_gpio[i - 1], 0);
			if (rgb_panel->delay.enable)
				panel_rgb_sleep(rgb_panel->delay.enable);
		}
	}

	if (rgb_panel->reset_gpio) {
		if (rgb_panel->rst_off_seq.items > 0 && rgb_panel->rst_off_seq.timing) {
			/* Execute reset-off-sequence */
			int j;

			for (j = 0; j < rgb_panel->rst_off_seq.items; j++) {
				struct gpio_timing *timing = &rgb_panel->rst_off_seq.timing[j];

				gpiod_set_value_cansleep(rgb_panel->reset_gpio, timing->level);
				panel_rgb_sleep(timing->delay);
			}
		}
	}

	for (i = POWER_MAX; i > 0; i--) {
		if (rgb_panel->supply[i - 1]) {
			regulator_disable(rgb_panel->supply[i - 1]);
			if (rgb_panel->delay.power)
				panel_rgb_sleep(rgb_panel->delay.power);
		}
	}

	return 0;
}
int panel_rgb_regulator_enable(struct drm_panel *panel)
{
	struct panel_rgb *rgb_panel = to_panel_rgb(panel);
	int err, i;

#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 6, 0)
	panel->prepared = true;
#endif
	for (i = 0; i < POWER_MAX; i++) {
		if (rgb_panel->supply[i]) {
			err = regulator_enable(rgb_panel->supply[i]);
			if (err < 0) {
				dev_err(rgb_panel->dev, "failed to enable supply%d: %d\n",
					i, err);
				return err;
			}
			if (rgb_panel->delay.power)
				panel_rgb_sleep(rgb_panel->delay.power);
		}
	}
	return 0;
}
EXPORT_SYMBOL(panel_rgb_regulator_enable);

static int panel_rgb_prepare(struct drm_panel *panel)
{
	struct panel_rgb *rgb_panel = to_panel_rgb(panel);
	int i;

	panel_rgb_regulator_enable(panel);
	for (i = 0; i < GPIO_MAX; i++) {
		if (rgb_panel->enable_gpio[i]) {
			gpiod_set_value_cansleep(rgb_panel->enable_gpio[i], 1);

			if (rgb_panel->delay.enable)
				panel_rgb_sleep(rgb_panel->delay.enable);
		}
	}

	if (rgb_panel->reset_gpio) {
		if (rgb_panel->rst_on_seq.items > 0 && rgb_panel->rst_on_seq.timing) {
			/* Execute reset-on-sequence */
			int j;

			for (j = 0; j < rgb_panel->rst_on_seq.items; j++) {
				struct gpio_timing *timing = &rgb_panel->rst_on_seq.timing[j];

				gpiod_set_value_cansleep(rgb_panel->reset_gpio, timing->level);
				panel_rgb_sleep(timing->delay);
			}
		}
	}


	/* Use new initialization sequence system */
	DRM_INFO("Executing panel initialization sequence\n");
	execute_sequence(rgb_panel, true);

	return 0;
}

bool panel_rgb_is_support_backlight(struct drm_panel *panel)
{
	return panel->backlight;
}
EXPORT_SYMBOL(panel_rgb_is_support_backlight);

int panel_rgb_get_backlight_value(struct drm_panel *panel)
{
	if (panel->backlight)
		return backlight_get_brightness(panel->backlight);

	return 0;
}
EXPORT_SYMBOL(panel_rgb_get_backlight_value);

void panel_rgb_set_backlight_value(struct drm_panel *panel, int brightness)
{
	if (!panel->backlight || backlight_is_blank(panel->backlight) || brightness <= 0)
	return;

	panel->backlight->props.brightness = brightness;
	backlight_update_status(panel->backlight);
}
EXPORT_SYMBOL(panel_rgb_set_backlight_value);

static int panel_rgb_enable(struct drm_panel *panel)
{
	struct panel_rgb *rgb_panel = to_panel_rgb(panel);

	if (panel->backlight) {
		if (rgb_panel->delay.backlight)
			msleep(rgb_panel->delay.backlight);
		backlight_enable(panel->backlight);
	}

	return 0;
}

static int panel_rgb_get_modes(struct drm_panel *panel,
			struct drm_connector *connector)
{
	struct panel_rgb *rgb_panel = to_panel_rgb(panel);
	struct drm_display_mode *mode;

	mode = drm_mode_create(connector->dev);
	if (!mode)
		return 0;

	drm_display_mode_from_videomode(&rgb_panel->video_mode, mode);
	mode->type |= DRM_MODE_TYPE_DRIVER | DRM_MODE_TYPE_PREFERRED;
	drm_mode_probed_add(connector, mode);
	drm_display_info_set_bus_formats(&connector->display_info,
			&rgb_panel->bus_format, 1);
/*
	connector->display_info.width_mm = rgb_panel->width;
	connector->display_info.height_mm = rgb_panel->height;
	connector->display_info.bus_flags = rgb_panel->data_mirror
					? DRM_BUS_FLAG_DATA_LSB_TO_MSB
					: DRM_BUS_FLAG_DATA_MSB_TO_LSB;
*/
	drm_connector_set_panel_orientation(connector, rgb_panel->orientation);

	return 1;
}

static const struct drm_panel_funcs panel_rgb_funcs = {
	.disable = panel_rgb_disable,
	.unprepare = panel_rgb_unprepare,
	.prepare = panel_rgb_prepare,
	.enable = panel_rgb_enable,
	.get_modes = panel_rgb_get_modes,
};

static int panel_rgb_parse_dt(struct panel_rgb *rgb_panel)
{
	struct device_node *np = rgb_panel->dev->of_node;
	struct display_timings *disp = NULL;
	struct display_timing *timing = NULL;
	struct property *prop_on = NULL;
	struct property *prop_off = NULL;
	char *power_name = NULL;
	char *gpio_name = NULL;
//	const char *mapping;
	int ret, i;
	int bytes_on = 0;
	int bytes_off = 0;
	u32 val, len;
	u32 *p_on = NULL;
	u32 *p_off = NULL;
	const u8 *init_seq, *exit_seq;

	/* Initialize protocol mode and sequences */
	rgb_panel->protocol_mode = MODE_SPI_16BIT_3WIRE;
	rgb_panel->init_cmd_seq = NULL;
	rgb_panel->exit_cmd_seq = NULL;
	rgb_panel->rst_on_seq.items = 0;
	rgb_panel->rst_on_seq.timing = NULL;
	rgb_panel->rst_off_seq.items = 0;
	rgb_panel->rst_off_seq.timing = NULL;

	ret = of_drm_get_panel_orientation(np, &rgb_panel->orientation);
	if (ret < 0)
		rgb_panel->orientation = DRM_MODE_PANEL_ORIENTATION_NORMAL;

	disp = of_get_display_timings(np);
	if (!disp) {
		dev_err(rgb_panel->dev, "%pOF: problems parsing panel-timin\n",
			np);
		return -ENODEV;
	}
	timing = display_timings_get(disp, disp->native_mode);
	if (!timing) {
		dev_err(rgb_panel->dev, "%pOF: problems parsing panel-timin\n",
			np);
		return -ENODEV;
	}
	videomode_from_timing(timing, &rgb_panel->video_mode);

	/* Parse protocol mode */
	if (!of_property_read_u32(np, "protocol-mode", &val))
		rgb_panel->protocol_mode = (enum protocol_mode)val;

	/* Parse initialization sequence using panel_cmd_seq format */
	rgb_panel->init_cmd_seq = devm_kzalloc(rgb_panel->dev,
			sizeof(*rgb_panel->init_cmd_seq), GFP_KERNEL);
	if (!rgb_panel->init_cmd_seq)
		return -ENOMEM;

	init_seq = of_get_property(np, "panel-init-sequence", &len);
	if (init_seq && len > 0) {
		ret = panel_simple_parse_cmd_seq(rgb_panel->dev, init_seq, len,
			rgb_panel->init_cmd_seq, rgb_panel->protocol_mode);
		if (ret) {
			dev_err(rgb_panel->dev, "parse panel-init-sequence failed: %d\n", ret);
			/* Continue execution even if parsing fails */
		} else {
			DRM_INFO("Parsed init_cmd_seq, cmds: %d\n",
				rgb_panel->init_cmd_seq->cmd_cnt);
		}
	}

	/* Parse exit sequence using panel_cmd_seq format */
	rgb_panel->exit_cmd_seq = devm_kzalloc(rgb_panel->dev,
			sizeof(*rgb_panel->exit_cmd_seq), GFP_KERNEL);
	if (!rgb_panel->exit_cmd_seq)
		return -ENOMEM;

	exit_seq = of_get_property(np, "panel-exit-sequence", &len);
	if (exit_seq && len > 0) {
		ret = panel_simple_parse_cmd_seq(rgb_panel->dev, exit_seq, len,
			rgb_panel->exit_cmd_seq, rgb_panel->protocol_mode);
		if (ret) {
			dev_err(rgb_panel->dev, "parse panel-exit-sequence failed: %d\n", ret);
			/* Continue execution even if parsing fails */
		} else {
			DRM_INFO("Parsed exit_cmd_seq, cmds: %d\n",
				rgb_panel->exit_cmd_seq->cmd_cnt);
		}
	}

	for (i = 0; i < POWER_MAX; i++) {
		power_name = kasprintf(GFP_KERNEL, "power%d", i);
		rgb_panel->supply[i] = devm_regulator_get_optional(rgb_panel->dev, power_name);
		if (IS_ERR(rgb_panel->supply[i])) {
			ret = PTR_ERR(rgb_panel->supply[i]);

			if (ret != -ENODEV) {
				if (ret != -EPROBE_DEFER)
					dev_err(rgb_panel->dev,
						"failed to request regulator(%s): %d\n",
						power_name, ret);
				return ret;
			}

			rgb_panel->supply[i] = NULL;
		}
	}

	/* Get GPIOs and backlight controller. */
	for (i = 0; i < GPIO_MAX; i++) {
		gpio_name = kasprintf(GFP_KERNEL, "enable%d", i);
		rgb_panel->enable_gpio[i] =
			devm_gpiod_get_optional(rgb_panel->dev, gpio_name, GPIOD_OUT_HIGH);
		if (IS_ERR(rgb_panel->enable_gpio[i])) {
			ret = PTR_ERR(rgb_panel->enable_gpio[i]);
			dev_err(rgb_panel->dev, "failed to request %s GPIO: %d\n", gpio_name,
				ret);
			return ret;
		}
	}

	rgb_panel->clk_gpio = devm_gpiod_get_optional(rgb_panel->dev, "clk", GPIOD_OUT_HIGH);
	if (IS_ERR(rgb_panel->clk_gpio)) {
		ret = PTR_ERR(rgb_panel->clk_gpio);
		dev_err(rgb_panel->dev, "failed to request clk GPIO: %d\n", ret);
		return ret;
	}

	rgb_panel->data_gpio = devm_gpiod_get_optional(rgb_panel->dev, "data", GPIOD_OUT_HIGH);
	if (IS_ERR(rgb_panel->data_gpio)) {
		ret = PTR_ERR(rgb_panel->data_gpio);
		dev_err(rgb_panel->dev, "failed to request data GPIO: %d\n", ret);
		return ret;
	}

	rgb_panel->cs_gpio = devm_gpiod_get_optional(rgb_panel->dev, "cs", GPIOD_OUT_HIGH);
	if (IS_ERR(rgb_panel->cs_gpio)) {
		ret = PTR_ERR(rgb_panel->cs_gpio);
		dev_err(rgb_panel->dev, "failed to request cs GPIO: %d\n", ret);
		return ret;
	}

	rgb_panel->reset_gpio =
		devm_gpiod_get_optional(rgb_panel->dev, "reset", GPIOD_OUT_HIGH);
	if (IS_ERR(rgb_panel->reset_gpio)) {
		ret = PTR_ERR(rgb_panel->reset_gpio);
		dev_err(rgb_panel->dev, "failed to request %s GPIO: %d\n", "reset",
			ret);
		return ret;
	}
	of_property_read_u32(np, "power-delay-ms", &rgb_panel->delay.power);
	of_property_read_u32(np, "enable-delay-ms", &rgb_panel->delay.enable);
	of_property_read_u32(np, "reset-delay-ms", &rgb_panel->delay.reset);
	of_property_read_u32(np, "backlight-delay-ms", &rgb_panel->delay.backlight);
	of_property_read_u32(np, "bus-format", &rgb_panel->bus_format);

	prop_on = of_find_property(np, "reset-on-sequence", &bytes_on);
	if (prop_on) {
		p_on = devm_kzalloc(rgb_panel->dev, bytes_on, GFP_KERNEL);
		if (!p_on)
			return -ENOMEM;
		ret = of_property_read_u32_array(np, "reset-on-sequence", p_on, bytes_on / 4);
		if (ret) {
			dev_err(rgb_panel->dev, "parse reset-on-sequence failed: %d\n", ret);
			return ret;
		}
		rgb_panel->rst_on_seq.items = bytes_on / 8;
		rgb_panel->rst_on_seq.timing = (struct gpio_timing *)p_on;
		dev_info(rgb_panel->dev, "Loaded reset-on-sequence, items: %d\n",
			rgb_panel->rst_on_seq.items);
	} else {
		rgb_panel->rst_on_seq.items = 0;
		rgb_panel->rst_on_seq.timing = NULL;
		dev_info(rgb_panel->dev, "reset-on-sequence property not found\n");
	}

	prop_off = of_find_property(np, "reset-off-sequence", &bytes_off);
	if (prop_off) {
		p_off = devm_kzalloc(rgb_panel->dev, bytes_off, GFP_KERNEL);
		if (!p_off)
			return -ENOMEM;
		ret = of_property_read_u32_array(np, "reset-off-sequence", p_off, bytes_off / 4);
		if (ret) {
			dev_err(rgb_panel->dev, "parse reset-off-sequence failed: %d\n", ret);
			return ret;
		}
		rgb_panel->rst_off_seq.items = bytes_off / 8;
		rgb_panel->rst_off_seq.timing = (struct gpio_timing *)p_off;
		dev_info(rgb_panel->dev, "Loaded reset-off-sequence, items: %d\n",
			rgb_panel->rst_off_seq.items);
	} else {
		rgb_panel->rst_off_seq.items = 0;
		rgb_panel->rst_off_seq.timing = NULL;
		dev_info(rgb_panel->dev, "reset-off-sequence property not found\n");
	}

/*
	ret = of_property_read_u32(np, "width-mm", &rgb->width);
	if (ret < 0) {
		dev_err(rgb->dev, "%pOF: invalid or missing %s DT property\n",
			np, "width-mm");
		return -ENODEV;
	}
	ret = of_property_read_u32(np, "height-mm", &rgb->height);
	if (ret < 0) {
		dev_err(rgb->dev, "%pOF: invalid or missing %s DT property\n",
			np, "height-mm");
		return -ENODEV;
	}

	of_property_read_string(np, "label", &rgb->label);

	ret = of_property_read_string(np, "data-mapping", &mapping);
	if (ret < 0) {
		dev_err(rgb->dev, "%pOF: invalid or missing %s DT property\n",
			np, "data-mapping");
		return -ENODEV;
	}

	if (!strcmp(mapping, "jeida-18")) {
		rgb->bus_format = MEDIA_BUS_FMT_RGB666_1X7X3_SPWG;
	} else if (!strcmp(mapping, "jeida-24")) {
		rgb->bus_format = MEDIA_BUS_FMT_RGB888_1X7X4_JEIDA;
	} else if (!strcmp(mapping, "vesa-24")) {
		rgb->bus_format = MEDIA_BUS_FMT_RGB888_1X7X4_SPWG;
	} else {
		dev_err(rgb->dev, "%pOF: invalid or missing %s DT property\n",
			np, "data-mapping");
		return -EINVAL;
	}

	rgb->data_mirror = of_property_read_bool(np, "data-mirror");
*/
	return 0;
}

static int panel_rgb_probe(struct platform_device *pdev)
{
	struct panel_rgb *rgb_panel;
	int ret;

	DRM_WARN("[RGB-PANEL] %s start\n", __func__);
	rgb_panel = devm_kzalloc(&pdev->dev, sizeof(*rgb_panel), GFP_KERNEL);
	if (!rgb_panel)
		return -ENOMEM;

	rgb_panel->funcs = devm_kzalloc(&pdev->dev, sizeof(*rgb_panel->funcs), GFP_KERNEL);
	if (!rgb_panel->funcs)
		return -ENOMEM;

	rgb_panel->dev = &pdev->dev;

	ret = panel_rgb_parse_dt(rgb_panel);
	if (ret < 0)
		return ret;


	drm_panel_init(&rgb_panel->panel, rgb_panel->dev, &panel_rgb_funcs,
					DRM_MODE_CONNECTOR_DPI);

	ret = drm_panel_of_backlight(&rgb_panel->panel);
	if (ret)
		return ret;

	drm_panel_add(&rgb_panel->panel);

	dev_set_drvdata(rgb_panel->dev, rgb_panel);
	DRM_WARN("[RGB-PANEL] %s finish\n", __func__);
	return 0;
}

static int panel_rgb_remove(struct platform_device *pdev)
{
	struct panel_rgb *rgb_panel = dev_get_drvdata(&pdev->dev);

	drm_panel_remove(&rgb_panel->panel);

				panel_rgb_disable(&rgb_panel->panel);
				panel_rgb_unprepare(&rgb_panel->panel);

	return 0;
}

static const struct of_device_id panel_rgb_of_table[] = {
	{ .compatible = "sunxi-rgb", },
	{ /* Sentinel */ },
};

MODULE_DEVICE_TABLE(of, panel_rgb_of_table);

static struct platform_driver panel_rgb_driver = {
	.probe = panel_rgb_probe,
	.remove = panel_rgb_remove,
	.driver = {
		.name = "sunxi-rgb",
		.of_match_table = panel_rgb_of_table,
	},
};

module_platform_driver(panel_rgb_driver);

MODULE_AUTHOR("xiaozhineng <xiaozhineng@allwinnertech.com>");
MODULE_AUTHOR("hongjiasen <hongjiasen@allwinnertech.com>");
MODULE_DESCRIPTION("RGB Panel Driver");
MODULE_VERSION("1.0.5");
MODULE_LICENSE("GPL");
