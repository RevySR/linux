// SPDX-License-Identifier: GPL-2.0
/* Copyright(c) 2023 - 2025 Allwinner Technology Co.,Ltd. All rights reserved.
* Copyright (c) 2025 zhangyuanjing@allwinnertech.com
* TCP8852 Motor Driver Kernel Implementation
*/

#include <linux/module.h>
#include <linux/i2c.h>
#include <linux/miscdevice.h>
#include <linux/fs.h>
#include <linux/uaccess.h>
#include <linux/delay.h>
#include <linux/err.h>
#include <linux/mutex.h>
#include <linux/wait.h>
#include <linux/sched.h>
#include <linux/of.h>
#include <linux/of_gpio.h>
#include <linux/gpio/consumer.h>

#include <uapi/misc/uapi_tcp8852.h>

/* Debug macros */
#define TCP8852_DEBUG 0
#if TCP8852_DEBUG
#define TCP8852_LOG(fmt, ...) pr_info("allwinner,tcp8852: " fmt, ##__VA_ARGS__)
#else
#define TCP8852_LOG(fmt, ...) \
	do {                  \
	} while (0)
#endif

#define DRIVER_NAME ("tcp8852")
#define DRV_VERSION ("1.0")

/* I2C Device Address */
#define TCP8852_I2C_ADDR 0x56

/* Register Address Definitions */
#define CHIP_ID0 0x00 // Chip ID0, 0x81
#define CHIP_ID1 0x01 // Chip ID1, 0x6C
#define GLOBAL_CTRL 0x02 // Global Control Register
#define IO1_IO2_EXPANSION 0x03 // IO Expansion Register
#define GLOBAL_STATE 0x04 // Global Status Register
#define OVP_POT 0x05 // Overvoltage Protection Register
#define IRCUT_CTRL 0x10 // IRCUT Control Register
#define CH12_MODE_CTRL 0x20 // Channel 12 Mode Control Register
#define CH12_STATE 0x21 // Channel 12 Status Register
#define CH12_DIRECTION_CTRL 0x22 // Channel 12 Direction Control Register
#define CH12_CLOCK_CTRL 0x23 // Channel 12 System Clock Divider Register
#define CH12_SPEED_CTRL 0x24 // Channel 12 Speed Divider Register
#define CH12_SPEED_CNT 0x26 // Channel 12 Speed Count Register
#define CH12_PHASE_CNT 0x28 // Channel 12 Current Phase Count Register
#define CH12_CYCLE_CNT 0x2A // Channel 12 Current Cycle Count Register
#define CH12_PHASE_SET 0x2C // Channel 12 Phase Setting Register
#define CH12_CYCLE_SET 0x2E // Channel 12 Cycle Setting Register
#define CH1_PULSE_SET 0x30 // Channel 1 PWM Width Setting Register
#define CH2_PULSE_SET 0x32 // Channel 2 PWM Width Setting Register
#define CH34_MODE_CTRL 0x40 // Channel 34 Mode Control Register
#define CH34_STATE 0x41 // Channel 34 Status Register
#define CH34_DIRECTION_CTRL 0x42 // Channel 34 Direction Control Register
#define CH34_CLOCK_CTRL 0x43 // Channel 34 System Clock Divider Register
#define CH34_SPEED_CTRL 0x44 // Channel 34 Speed Divider Register
#define CH34_SPEED_CNT 0x46 // Channel 34 Speed Count Register
#define CH34_PHASE_CNT 0x48 // Channel 34 Current Phase Count Register
#define CH34_CYCLE_CNT 0x4A // Channel 34 Current Cycle Count Register
#define CH34_PHASE_SET 0x4C // Channel 34 Phase Setting Register
#define CH34_CYCLE_SET 0x4E // Channel 34 Cycle Setting Register
#define CH3_PULSE_SET 0x50 // Channel 3 PWM Width Setting Register
#define CH4_PULSE_SET 0x52 // Channel 4 PWM Width Setting Register

/* Channel Flags */
#define CH1 (1 << 0)
#define CH2 (1 << 1)
#define CH3 (1 << 2)
#define CH4 (1 << 3)

/* Check if channel is in combination */
#define CH_CONTAINS(combined, ch) ((combined) & (ch))

/* Driver Data Structure */
struct tcp8852_data {
	struct i2c_client *client; /* I2C client */
	struct device *dev; /* Device pointer */
	struct mutex lock; /* Mutex lock */
	uint16_t chip_id; /* Chip ID */
	struct gpio_desc *enable_gpio; /* Enable GPIO descriptor */

	/* Register cache */
	uint8_t global_ctrl; /* Global control register */
	uint8_t ircut_ctrl; /* IRCUT control register */

	/* Channel 12 related registers */
	uint8_t ch12_mode_ctrl; /* Channel 12 mode control */
	uint8_t ch12_direction_ctrl; /* Channel 12 direction control */
	uint8_t ch12_clock_ctrl; /* Channel 12 clock control */
	uint8_t ch12_speed_ctrl; /* Channel 12 speed control */
	uint16_t ch12_speed_cnt; /* Channel 12 speed count */
	uint16_t ch12_phase_cnt; /* Channel 12 phase count */
	uint16_t ch12_cycle_cnt; /* Channel 12 cycle count */
	uint16_t ch12_phase_set; /* Channel 12 phase setting */
	uint16_t ch12_cycle_set; /* Channel 12 cycle setting */
	uint16_t ch1_pulse_set; /* Channel 1 pulse setting */
	uint16_t ch2_pulse_set; /* Channel 2 pulse setting */

	/* Channel 34 related registers */
	uint8_t ch34_mode_ctrl; /* Channel 34 mode control */
	uint8_t ch34_direction_ctrl; /* Channel 34 direction control */
	uint8_t ch34_clock_ctrl; /* Channel 34 clock control */
	uint8_t ch34_speed_ctrl; /* Channel 34 speed control */
	uint16_t ch34_speed_cnt; /* Channel 34 speed count */
	uint16_t ch34_phase_cnt; /* Channel 34 phase count */
	uint16_t ch34_cycle_cnt; /* Channel 34 cycle count */
	uint16_t ch34_phase_set; /* Channel 34 phase setting */
	uint16_t ch34_cycle_set; /* Channel 34 cycle setting */
	uint16_t ch3_pulse_set; /* Channel 3 pulse setting */
	uint16_t ch4_pulse_set; /* Channel 4 pulse setting */
};

/* Global Driver Data */
static struct tcp8852_data *tcp8852_dev;
static struct mutex tcp8852_lock;

/* I2C Write Byte */
static int tcp8852_write_byte(struct tcp8852_data *data, uint8_t reg,
			      uint8_t value)
{
	int ret;

	ret = i2c_smbus_write_byte_data(data->client, reg, value);
	if (ret < 0) {
		TCP8852_LOG("Failed to write byte to reg 0x%02x: %d\n", reg,
			    ret);
		return ret;
	}

	TCP8852_LOG("Write byte to reg 0x%02x: 0x%02x\n", reg, value);
	return 0;
}

/* I2C Read Byte */
static int tcp8852_read_byte(struct tcp8852_data *data, uint8_t reg,
			     uint8_t *value)
{
	int ret;

	ret = i2c_smbus_read_byte_data(data->client, reg);
	if (ret < 0) {
		TCP8852_LOG("Failed to read byte from reg 0x%02x: %d\n", reg,
			    ret);
		return ret;
	}

	*value = (uint8_t)ret;
	TCP8852_LOG("Read byte from reg 0x%02x: 0x%02x\n", reg, *value);
	return 0;
}

/* I2C Write Word (2 bytes) */
static int tcp8852_write_word(struct tcp8852_data *data, uint8_t reg,
			      uint16_t value)
{
	int ret;

	/* TCP8852 uses little-endian mode, lower byte first */
	ret = i2c_smbus_write_word_data(data->client, reg, value);
	if (ret < 0) {
		TCP8852_LOG("Failed to write word to reg 0x%02x: %d\n", reg,
			    ret);
		return ret;
	}

	TCP8852_LOG("Write word to reg 0x%02x: 0x%04x\n", reg, value);
	return 0;
}

/* I2C Read Word (2 bytes) */
static int tcp8852_read_word(struct tcp8852_data *data, uint8_t reg,
			     uint16_t *value)
{
	int ret;

	ret = i2c_smbus_read_word_data(data->client, reg);
	if (ret < 0) {
		TCP8852_LOG("Failed to read word from reg 0x%02x: %d\n", reg,
			    ret);
		return ret;
	}

	*value = (uint16_t)ret;
	TCP8852_LOG("Read word from reg 0x%02x: 0x%04x\n", reg, *value);
	return 0;
}

/* Reset Registers */
static int tcp8852_reset_registers(struct tcp8852_data *data)
{
	int ret;

	/* Reset all registers to default values */
	data->global_ctrl = 0x80;
	data->ircut_ctrl = 0x00;

	/* Channel 12 related registers */
	data->ch12_mode_ctrl = 0x17;
	data->ch12_direction_ctrl = 0x00;
	data->ch12_clock_ctrl = 0x07;
	data->ch12_speed_ctrl = 0x00;
	data->ch12_speed_cnt = 0x0000;
	data->ch12_phase_cnt = 0x0000;
	data->ch12_cycle_cnt = 0x0000;
	data->ch12_phase_set = 0x0000;
	data->ch12_cycle_set = 0x0000;
	data->ch1_pulse_set = 0x0000;
	data->ch2_pulse_set = 0x0000;

	/* Channel 34 related registers */
	data->ch34_mode_ctrl = 0x17;
	data->ch34_direction_ctrl = 0x00;
	data->ch34_clock_ctrl = 0x07;
	data->ch34_speed_ctrl = 0x00;
	data->ch34_speed_cnt = 0x0000;
	data->ch34_phase_cnt = 0x0000;
	data->ch34_cycle_cnt = 0x0000;
	data->ch34_phase_set = 0x0000;
	data->ch34_cycle_set = 0x0000;
	data->ch3_pulse_set = 0x0000;
	data->ch4_pulse_set = 0x0000;

	/* Write global control register */
	ret = tcp8852_write_byte(data, GLOBAL_CTRL, data->global_ctrl);
	if (ret < 0) {
		return ret;
	}

	return 0;
}

/* Global Enable */
static int tcp8852_global_enable(struct tcp8852_data *data)
{
	int ret;

	data->global_ctrl = 0x8A; // Global enable + other default settings
	ret = tcp8852_write_byte(data, GLOBAL_CTRL, data->global_ctrl);
	if (ret < 0) {
		return ret;
	}

	return 0;
}

/* Global Disable */
static int tcp8852_global_disable(struct tcp8852_data *data)
{
	int ret;

	data->global_ctrl = 0x00; // Global disable
	ret = tcp8852_write_byte(data, GLOBAL_CTRL, data->global_ctrl);
	if (ret < 0) {
		return ret;
	}

	return 0;
}

/* Enable Frequency Jitter */
static int tcp8852_frequency_jitter_enable(struct tcp8852_data *data)
{
	int ret;

	data->global_ctrl |= 0x01; // Set frequency jitter bit
	ret = tcp8852_write_byte(data, GLOBAL_CTRL, data->global_ctrl);
	if (ret < 0) {
		return ret;
	}

	return 0;
}

/* Disable Frequency Jitter */
static int tcp8852_frequency_jitter_disable(struct tcp8852_data *data)
{
	int ret;

	data->global_ctrl &= ~0x01; // Clear frequency jitter bit
	ret = tcp8852_write_byte(data, GLOBAL_CTRL, data->global_ctrl);
	if (ret < 0) {
		return ret;
	}

	return 0;
}

/* Set Channel Mode and Enable */
static int tcp8852_set_channel_mode_and_enable(struct tcp8852_data *data,
					       uint8_t channel, uint8_t mode)
{
	int ret;

	if (CH_CONTAINS(channel, CH12)) {
		data->ch12_mode_ctrl = 0x80 |
				       mode; // Enable channel and set mode
		ret = tcp8852_write_byte(data, CH12_MODE_CTRL,
					 data->ch12_mode_ctrl);
		if (ret < 0) {
			return ret;
		}
	}

	if (CH_CONTAINS(channel, CH34)) {
		data->ch34_mode_ctrl = 0x80 |
				       mode; // Enable channel and set mode
		ret = tcp8852_write_byte(data, CH34_MODE_CTRL,
					 data->ch34_mode_ctrl);
		if (ret < 0) {
			return ret;
		}
	}

	return 0;
}

/* Set Microstep */
static int tcp8852_set_micro_step(struct tcp8852_data *data, uint8_t channel,
				  uint8_t micro_step)
{
	int ret;

	if (CH_CONTAINS(channel, CH12)) {
		data->ch12_direction_ctrl = (micro_step << 4) |
					    (data->ch12_direction_ctrl & 0x0F);
		ret = tcp8852_write_byte(data, CH12_DIRECTION_CTRL,
					 data->ch12_direction_ctrl);
		if (ret < 0) {
			return ret;
		}
	}

	if (CH_CONTAINS(channel, CH34)) {
		data->ch34_direction_ctrl = (micro_step << 4) |
					    (data->ch34_direction_ctrl & 0x0F);
		ret = tcp8852_write_byte(data, CH34_DIRECTION_CTRL,
					 data->ch34_direction_ctrl);
		if (ret < 0) {
			return ret;
		}
	}

	return 0;
}

/* Set Clock Divider */
static int tcp8852_set_clock_div(struct tcp8852_data *data, uint8_t channel,
				 uint8_t pre_div, uint8_t div)
{
	int ret;

	if (CH_CONTAINS(channel, CH12)) {
		data->ch12_clock_ctrl = (pre_div << 5) | (div & 0x1F);
		ret = tcp8852_write_byte(data, CH12_CLOCK_CTRL,
					 data->ch12_clock_ctrl);
		if (ret < 0) {
			return ret;
		}
	}

	if (CH_CONTAINS(channel, CH34)) {
		data->ch34_clock_ctrl = (pre_div << 5) | (div & 0x1F);
		ret = tcp8852_write_byte(data, CH34_CLOCK_CTRL,
					 data->ch34_clock_ctrl);
		if (ret < 0) {
			return ret;
		}
	}

	return 0;
}

/* Set Speed Divider */
static int tcp8852_set_speed_div(struct tcp8852_data *data, uint8_t channel,
				 uint8_t pre_div, uint8_t div)
{
	int ret;

	if (CH_CONTAINS(channel, CH12)) {
		data->ch12_speed_ctrl = (pre_div << 5) | (div & 0x1F);
		ret = tcp8852_write_byte(data, CH12_SPEED_CTRL,
					 data->ch12_speed_ctrl);
		if (ret < 0) {
			return ret;
		}
	}

	if (CH_CONTAINS(channel, CH34)) {
		data->ch34_speed_ctrl = (pre_div << 5) | (div & 0x1F);
		ret = tcp8852_write_byte(data, CH34_SPEED_CTRL,
					 data->ch34_speed_ctrl);
		if (ret < 0) {
			return ret;
		}
	}

	return 0;
}

/* Set Channel Action */
static int tcp8852_set_channel_action(struct tcp8852_data *data,
				      uint8_t channel, uint8_t action)
{
	int ret;

	if (CH_CONTAINS(channel, CH12)) {
		uint8_t mode = data->ch12_mode_ctrl & 0x07;

		if (mode == DIRECT_OUT || mode == BLDC) {
			uint8_t action_data = 0;
			if (CH_CONTAINS(channel, CH1)) {
				action_data |= action;
			}
			if (CH_CONTAINS(channel, CH2)) {
				action_data |= (action << 2);
			}
			data->ch12_direction_ctrl =
				(data->ch12_direction_ctrl & 0xF0) |
				action_data;
		} else {
			data->ch12_direction_ctrl =
				(data->ch12_direction_ctrl & 0xF0) | action;
		}

		ret = tcp8852_write_byte(data, CH12_DIRECTION_CTRL,
					 data->ch12_direction_ctrl);
		if (ret < 0) {
			return ret;
		}
	}

	if (CH_CONTAINS(channel, CH34)) {
		uint8_t mode = data->ch34_mode_ctrl & 0x07;

		if (mode == DIRECT_OUT || mode == BLDC) {
			uint8_t action_data = 0;
			if (CH_CONTAINS(channel, CH3)) {
				action_data |= action;
			}
			if (CH_CONTAINS(channel, CH4)) {
				action_data |= (action << 2);
			}
			data->ch34_direction_ctrl =
				(data->ch34_direction_ctrl & 0xF0) |
				action_data;
		} else {
			data->ch34_direction_ctrl =
				(data->ch34_direction_ctrl & 0xF0) | action;
		}

		ret = tcp8852_write_byte(data, CH34_DIRECTION_CTRL,
					 data->ch34_direction_ctrl);
		if (ret < 0) {
			return ret;
		}
	}

	return 0;
}

/* Set Speed Count */
static int tcp8852_set_speed_count(struct tcp8852_data *data, uint8_t channel,
				   uint16_t speed_count)
{
	int ret;

	if (CH_CONTAINS(channel, CH12)) {
		data->ch12_speed_cnt = speed_count;
		ret = tcp8852_write_word(data, CH12_SPEED_CNT, speed_count);
		if (ret < 0) {
			return ret;
		}
	}

	if (CH_CONTAINS(channel, CH34)) {
		data->ch34_speed_cnt = speed_count;
		ret = tcp8852_write_word(data, CH34_SPEED_CNT, speed_count);
		if (ret < 0) {
			return ret;
		}
	}

	return 0;
}

/* Set Phase Count */
static __maybe_unused int tcp8852_set_phase_count(struct tcp8852_data *data,
						  uint8_t channel,
						  uint16_t phase_count)
{
	int ret;

	/* Phase count max is 0x3FF */
	if (phase_count > 0x3FF) {
		phase_count = 0x3FF;
	}

	if (CH_CONTAINS(channel, CH12)) {
		data->ch12_phase_cnt = phase_count;
		ret = tcp8852_write_word(data, CH12_PHASE_CNT, phase_count);
		if (ret < 0) {
			return ret;
		}
	}

	if (CH_CONTAINS(channel, CH34)) {
		data->ch34_phase_cnt = phase_count;
		ret = tcp8852_write_word(data, CH34_PHASE_CNT, phase_count);
		if (ret < 0) {
			return ret;
		}
	}

	return 0;
}

/* Set Cycle Count */
static __maybe_unused int tcp8852_set_cycle_count(struct tcp8852_data *data,
						  uint8_t channel,
						  uint16_t cycle_count)
{
	int ret;

	if (CH_CONTAINS(channel, CH12)) {
		data->ch12_cycle_cnt = cycle_count;
		ret = tcp8852_write_word(data, CH12_CYCLE_CNT, cycle_count);
		if (ret < 0) {
			return ret;
		}
	}

	if (CH_CONTAINS(channel, CH34)) {
		data->ch34_cycle_cnt = cycle_count;
		ret = tcp8852_write_word(data, CH34_CYCLE_CNT, cycle_count);
		if (ret < 0) {
			return ret;
		}
	}

	return 0;
}

/* Set Phase */
static int tcp8852_set_phase(struct tcp8852_data *data, uint8_t channel,
			     uint16_t phase)
{
	int ret;

	/* Phase max is 0x3FF */
	if (phase > 0x3FF) {
		phase = 0x3FF;
	}

	if (CH_CONTAINS(channel, CH12)) {
		data->ch12_phase_set = phase;
		ret = tcp8852_write_word(data, CH12_PHASE_SET, phase);
		if (ret < 0) {
			return ret;
		}
	}

	if (CH_CONTAINS(channel, CH34)) {
		data->ch34_phase_set = phase;
		ret = tcp8852_write_word(data, CH34_PHASE_SET, phase);
		if (ret < 0) {
			return ret;
		}
	}

	return 0;
}

/* Set Cycle */
static int tcp8852_set_cycle(struct tcp8852_data *data, uint8_t channel,
			     uint16_t cycle)
{
	int ret;

	if (CH_CONTAINS(channel, CH12)) {
		data->ch12_cycle_set = cycle;
		ret = tcp8852_write_word(data, CH12_CYCLE_SET, cycle);
		if (ret < 0) {
			return ret;
		}
	}

	if (CH_CONTAINS(channel, CH34)) {
		data->ch34_cycle_set = cycle;
		ret = tcp8852_write_word(data, CH34_CYCLE_SET, cycle);
		if (ret < 0) {
			return ret;
		}
	}

	return 0;
}

/* Set PWM */
static int tcp8852_set_pwm(struct tcp8852_data *data, uint8_t channel,
			   uint16_t pwm)
{
	int ret;

	/* PWM max is 0x100 */
	if (pwm > 0x100) {
		pwm = 0x100;
	}

	if (CH_CONTAINS(channel, CH1)) {
		data->ch1_pulse_set = pwm;
		ret = tcp8852_write_word(data, CH1_PULSE_SET, pwm);
		if (ret < 0) {
			return ret;
		}
	}

	if (CH_CONTAINS(channel, CH2)) {
		data->ch2_pulse_set = pwm;
		ret = tcp8852_write_word(data, CH2_PULSE_SET, pwm);
		if (ret < 0) {
			return ret;
		}
	}

	if (CH_CONTAINS(channel, CH3)) {
		data->ch3_pulse_set = pwm;
		ret = tcp8852_write_word(data, CH3_PULSE_SET, pwm);
		if (ret < 0) {
			return ret;
		}
	}

	if (CH_CONTAINS(channel, CH4)) {
		data->ch4_pulse_set = pwm;
		ret = tcp8852_write_word(data, CH4_PULSE_SET, pwm);
		if (ret < 0) {
			return ret;
		}
	}

	return 0;
}

/* Set IRCUT and Enable */
static int tcp8852_set_ircut_and_enable(struct tcp8852_data *data,
					uint8_t action)
{
	int ret;
	uint8_t action_flag = 0;

	switch (action) {
	case OPEN_CIRCUIT:
		action_flag = 0b0000;
		break;
	case FOREWARD:
		action_flag = 0b0101;
		break;
	case INVERSION:
		action_flag = 0b1010;
		break;
	case BRAKE:
		action_flag = 0b1111;
		break;
	default:
		return -EINVAL;
	}

	data->ircut_ctrl = action_flag | 0b10000000; // Enable IRCUT
	ret = tcp8852_write_byte(data, IRCUT_CTRL, data->ircut_ctrl);
	if (ret < 0) {
		return ret;
	}

	return 0;
}

/* Disable IRCUT */
static int tcp8852_set_ircut_disable(struct tcp8852_data *data)
{
	int ret;

	data->ircut_ctrl &= 0b01111111; // Clear enable bit
	ret = tcp8852_write_byte(data, IRCUT_CTRL, data->ircut_ctrl);
	if (ret < 0) {
		return ret;
	}

	return 0;
}

/* Set Software Low Power Mode */
static int tcp8852_set_software_low_power(struct tcp8852_data *data)
{
	int ret;

	data->global_ctrl = 0b01000000; // Software low power mode
	ret = tcp8852_write_byte(data, GLOBAL_CTRL, data->global_ctrl);
	if (ret < 0) {
		return ret;
	}

	return 0;
}

/* Exit Software Low Power Mode */
static int tcp8852_exit_software_low_power(struct tcp8852_data *data)
{
	int ret;

	data->global_ctrl = 0b10001010; // Normal mode
	ret = tcp8852_write_byte(data, GLOBAL_CTRL, data->global_ctrl);
	if (ret < 0) {
		return ret;
	}

	return 0;
}

/* Set Hardware Low Power Mode */
static int tcp8852_set_hardware_low_power(struct tcp8852_data *data)
{
	int ret;

	data->global_ctrl = 0b10000000; // Hardware low power mode
	ret = tcp8852_write_byte(data, GLOBAL_CTRL, data->global_ctrl);
	if (ret < 0) {
		return ret;
	}

	return 0;
}

/* Open Device File */
static int tcp8852_open(struct inode *inode, struct file *file)
{
	TCP8852_LOG("Device opened\n");
	return 0;
}

/* Close Device File */
static int tcp8852_release(struct inode *inode, struct file *file)
{
	TCP8852_LOG("Device closed\n");
	return 0;
}

/* IOCTL Handler Function */
static long tcp8852_ioctl(struct file *file, unsigned int cmd,
			  unsigned long arg)
{
	int ret = 0;
	uint16_t chip_id = 0;
	struct tcp8852_channel_cmd ch_cmd;
	struct tcp8852_clock_cmd clock_cmd;
	struct tcp8852_speed_cmd speed_cmd;
	struct tcp8852_ircut_cmd ir_cmd;
	struct tcp8852_channel_status ch_status;
	struct tcp8852_device_status dev_status;
	int value;
	uint8_t id0, id1;

	if (!tcp8852_dev) {
		TCP8852_LOG("Device not initialized\n");
		return -ENODEV;
	}

	mutex_lock(&tcp8852_lock);

	switch (cmd) {
	case TCP8852_GET_CHIP_ID:
		ret = tcp8852_read_byte(tcp8852_dev, CHIP_ID0, &id0);
		if (ret < 0) {
			break;
		}

		ret = tcp8852_read_byte(tcp8852_dev, CHIP_ID1, &id1);
		if (ret < 0) {
			break;
		}

		chip_id = (id1 << 8) | id0;
		if (copy_to_user((uint16_t __user *)arg, &chip_id,
				 sizeof(chip_id))) {
			ret = -EFAULT;
		}
		break;

	case TCP8852_SET_CHANNEL_MODE:
		if (copy_from_user(&ch_cmd, (void __user *)arg,
				   sizeof(ch_cmd))) {
			ret = -EFAULT;
			break;
		}

		ret = tcp8852_set_channel_mode_and_enable(
			tcp8852_dev, ch_cmd.channel, ch_cmd.value);
		break;

	case TCP8852_SET_CHANNEL_ACTION:
		if (copy_from_user(&ch_cmd, (void __user *)arg,
				   sizeof(ch_cmd))) {
			ret = -EFAULT;
			break;
		}

		ret = tcp8852_set_channel_action(tcp8852_dev, ch_cmd.channel,
						 ch_cmd.value);
		break;

	case TCP8852_SET_CHANNEL_PWM:
		if (copy_from_user(&ch_cmd, (void __user *)arg,
				   sizeof(ch_cmd))) {
			ret = -EFAULT;
			break;
		}

		ret = tcp8852_set_pwm(tcp8852_dev, ch_cmd.channel,
				      ch_cmd.value);
		break;

	case TCP8852_SET_CHANNEL_MICROSTEP:
		if (copy_from_user(&ch_cmd, (void __user *)arg,
				   sizeof(ch_cmd))) {
			ret = -EFAULT;
			break;
		}

		ret = tcp8852_set_micro_step(tcp8852_dev, ch_cmd.channel,
					     ch_cmd.value);
		break;

	case TCP8852_SET_CHANNEL_CLOCK:
		if (copy_from_user(&clock_cmd, (void __user *)arg,
				   sizeof(clock_cmd))) {
			ret = -EFAULT;
			break;
		}

		ret = tcp8852_set_clock_div(tcp8852_dev, clock_cmd.channel,
					    clock_cmd.pre_div, clock_cmd.div);
		break;

	case TCP8852_SET_CHANNEL_SPEED:
		if (copy_from_user(&speed_cmd, (void __user *)arg,
				   sizeof(speed_cmd))) {
			ret = -EFAULT;
			break;
		}

		ret = tcp8852_set_speed_div(tcp8852_dev, speed_cmd.channel,
					    speed_cmd.pre_div, speed_cmd.div);
		break;

	case TCP8852_SET_CHANNEL_SPEEDCNT:
		if (copy_from_user(&ch_cmd, (void __user *)arg,
				   sizeof(ch_cmd))) {
			ret = -EFAULT;
			break;
		}

		ret = tcp8852_set_speed_count(tcp8852_dev, ch_cmd.channel,
					      ch_cmd.value);
		break;

	case TCP8852_SET_CHANNEL_PHASE:
		if (copy_from_user(&ch_cmd, (void __user *)arg,
				   sizeof(ch_cmd))) {
			ret = -EFAULT;
			break;
		}

		ret = tcp8852_set_phase(tcp8852_dev, ch_cmd.channel,
					ch_cmd.value);
		break;

	case TCP8852_SET_CHANNEL_CYCLE:
		if (copy_from_user(&ch_cmd, (void __user *)arg,
				   sizeof(ch_cmd))) {
			ret = -EFAULT;
			break;
		}

		ret = tcp8852_set_cycle(tcp8852_dev, ch_cmd.channel,
					ch_cmd.value);
		break;

	case TCP8852_SET_IR_CUT:
		if (copy_from_user(&ir_cmd, (void __user *)arg,
				   sizeof(ir_cmd))) {
			ret = -EFAULT;
			break;
		}

		if (ir_cmd.enable) {
			ret = tcp8852_set_ircut_and_enable(tcp8852_dev,
							   ir_cmd.action);
		} else {
			ret = tcp8852_set_ircut_disable(tcp8852_dev);
		}
		break;

	case TCP8852_SET_LOW_POWER:
		if (copy_from_user(&value, (int __user *)arg, sizeof(value))) {
			ret = -EFAULT;
			break;
		}

		switch (value) {
		case NORMAL_MODE:
			ret = tcp8852_exit_software_low_power(tcp8852_dev);
			break;
		case SOFTWARE_LOW_POWER:
			ret = tcp8852_set_software_low_power(tcp8852_dev);
			break;
		case HARDWARE_LOW_POWER:
			ret = tcp8852_set_hardware_low_power(tcp8852_dev);
			break;
		default:
			ret = -EINVAL;
			break;
		}
		break;

	case TCP8852_SET_GLOBAL_ENABLE:
		if (copy_from_user(&value, (int __user *)arg, sizeof(value))) {
			ret = -EFAULT;
			break;
		}

		if (value) {
			ret = tcp8852_global_enable(tcp8852_dev);
		} else {
			ret = tcp8852_global_disable(tcp8852_dev);
		}
		break;

	case TCP8852_SET_FREQUENCY_JITTER:
		if (copy_from_user(&value, (int __user *)arg, sizeof(value))) {
			ret = -EFAULT;
			break;
		}

		if (value) {
			ret = tcp8852_frequency_jitter_enable(tcp8852_dev);
		} else {
			ret = tcp8852_frequency_jitter_disable(tcp8852_dev);
		}
		break;

	case TCP8852_GET_CHANNEL_STATUS:
		if (copy_from_user(&ch_status, (void __user *)arg,
				   sizeof(ch_status))) {
			ret = -EFAULT;
			break;
		}

		/* Get channel status */
		if (ch_status.channel & CH1) {
			ch_status.mode = tcp8852_dev->ch12_mode_ctrl & 0x07;
			ch_status.action = tcp8852_dev->ch12_direction_ctrl &
					   0x03;
			ch_status.pwm = tcp8852_dev->ch1_pulse_set;

			/* Read count registers */
			tcp8852_read_word(tcp8852_dev, CH12_PHASE_CNT,
					  &ch_status.phase_count);
			tcp8852_read_word(tcp8852_dev, CH12_SPEED_CNT,
					  &ch_status.speed_count);
			tcp8852_read_word(tcp8852_dev, CH12_CYCLE_CNT,
					  &ch_status.cycle_count);
		}

		if (ch_status.channel & CH2) {
			ch_status.mode = tcp8852_dev->ch12_mode_ctrl & 0x07;
			ch_status.action =
				(tcp8852_dev->ch12_direction_ctrl >> 2) & 0x03;
			ch_status.pwm = tcp8852_dev->ch2_pulse_set;
		}

		if (ch_status.channel & CH3) {
			ch_status.mode = tcp8852_dev->ch34_mode_ctrl & 0x07;
			ch_status.action = tcp8852_dev->ch34_direction_ctrl &
					   0x03;
			ch_status.pwm = tcp8852_dev->ch3_pulse_set;

			// Read count registers
			tcp8852_read_word(tcp8852_dev, CH34_PHASE_CNT,
					  &ch_status.phase_count);
			tcp8852_read_word(tcp8852_dev, CH34_SPEED_CNT,
					  &ch_status.speed_count);
			tcp8852_read_word(tcp8852_dev, CH34_CYCLE_CNT,
					  &ch_status.cycle_count);
		}

		if (ch_status.channel & CH4) {
			ch_status.mode = tcp8852_dev->ch34_mode_ctrl & 0x07;
			ch_status.action =
				(tcp8852_dev->ch34_direction_ctrl >> 2) & 0x03;
			ch_status.pwm = tcp8852_dev->ch4_pulse_set;
		}

		if (copy_to_user((void __user *)arg, &ch_status,
				 sizeof(ch_status))) {
			ret = -EFAULT;
		}
		break;

	case TCP8852_GET_DEVICE_STATUS:
		/* Get chip ID */
		tcp8852_read_byte(tcp8852_dev, CHIP_ID0, &id0);
		tcp8852_read_byte(tcp8852_dev, CHIP_ID1, &id1);

		dev_status.chip_id = (id1 << 8) | id0;
		dev_status.global_enable = (tcp8852_dev->global_ctrl & 0x80) >>
					   7;
		dev_status.low_power_mode = (tcp8852_dev->global_ctrl & 0xC0) >>
					    6;
		dev_status.ircut_enable = (tcp8852_dev->ircut_ctrl & 0x80) >> 7;
		dev_status.ircut_action = tcp8852_dev->ircut_ctrl & 0x0F;

		if (copy_to_user((void __user *)arg, &dev_status,
				 sizeof(dev_status))) {
			ret = -EFAULT;
		}
		break;

	case TCP8852_RESET_REGISTERS:
		ret = tcp8852_reset_registers(tcp8852_dev);
		break;

	default:
		ret = -ENOTTY;
		break;
	}

	mutex_unlock(&tcp8852_lock);
	return ret;
}

/* File Operations Structure */
static const struct file_operations tcp8852_fops = {
	.owner = THIS_MODULE,
	.open = tcp8852_open,
	.release = tcp8852_release,
	.unlocked_ioctl = tcp8852_ioctl,
};

/* MISC Device Structure */
static struct miscdevice tcp8852_miscdev = {
	.minor = MISC_DYNAMIC_MINOR,
	.name = "tcp8852",
	.fops = &tcp8852_fops,
};

/* Driver Probe Function */
static int tcp8852_probe(struct i2c_client *client)
{
	struct tcp8852_data *data;
	int ret;
	uint8_t chip_id0, chip_id1;
	struct device_node *np = client->dev.of_node;

	TCP8852_LOG("Probing TCP8852 device...\n");

	/* Check I2C Adapter Functionality */
	if (!i2c_check_functionality(client->adapter,
				     I2C_FUNC_SMBUS_BYTE_DATA |
					     I2C_FUNC_SMBUS_WORD_DATA)) {
		dev_err(&client->dev,
			"I2C adapter doesn't support required functionality\n");
		return -ENODEV;
	}

	/* Allocate Driver Data Structure */
	data = devm_kzalloc(&client->dev, sizeof(*data), GFP_KERNEL);
	if (!data) {
		return -ENOMEM;
	}

	/* Initialize Data Structure */
	data->client = client;
	data->dev = &client->dev;
	mutex_init(&data->lock);

	/* Parse device tree properties */
	if (np) {
		/* Get enable GPIO */
		data->enable_gpio = devm_gpiod_get_optional(
			&client->dev, "enable", GPIOD_OUT_LOW);
		if (IS_ERR(data->enable_gpio)) {
			ret = PTR_ERR(data->enable_gpio);
			dev_err(&client->dev, "Failed to get enable GPIO: %d\n",
				ret);
			return ret;
		}
	}

	/* Enable the device if enable GPIO is available */
	if (data->enable_gpio) {
		gpiod_set_value(data->enable_gpio, 1);
		usleep_range(10000, 15000); /* Wait for device to stabilize */
	}

	/* Set Client Private Data */
	i2c_set_clientdata(client, data);

	/* Save Global Driver Data Pointer */
	tcp8852_dev = data;

	/* Read Chip ID for Verification */
	ret = tcp8852_read_byte(data, CHIP_ID0, &chip_id0);
	if (ret < 0) {
		dev_err(&client->dev, "Failed to read CHIP_ID0: %d\n", ret);
		return ret;
	}

	ret = tcp8852_read_byte(data, CHIP_ID1, &chip_id1);
	if (ret < 0) {
		dev_err(&client->dev, "Failed to read CHIP_ID1: %d\n", ret);
		return ret;
	}

	data->chip_id = (chip_id1 << 8) | chip_id0;
	dev_info(&client->dev, "TCP8852 found, CHIP_ID: 0x%04x\n",
		 data->chip_id);

	/* Reset Registers */
	ret = tcp8852_reset_registers(data);
	if (ret < 0) {
		dev_err(&client->dev, "Failed to reset registers: %d\n", ret);
		return ret;
	}

	/* Global Enable */
	ret = tcp8852_global_enable(data);
	if (ret < 0) {
		dev_err(&client->dev, "Failed to enable device: %d\n", ret);
		return ret;
	}

	/* Disable Frequency Jitter */
	ret = tcp8852_frequency_jitter_disable(data);
	if (ret < 0) {
		dev_err(&client->dev,
			"Failed to disable frequency jitter: %d\n", ret);
		return ret;
	}

	/* Register MISC Device */
	ret = misc_register(&tcp8852_miscdev);
	if (ret < 0) {
		dev_err(&client->dev, "Failed to register misc device: %d\n",
			ret);
		return ret;
	}

	dev_info(&client->dev, "TCP8852 motor driver probed successfully\n");
	return 0;
}

/* Driver Remove Function */
static void tcp8852_remove(struct i2c_client *client)
{
	struct tcp8852_data *data = i2c_get_clientdata(client);

	TCP8852_LOG("Removing TCP8852 device...\n");

	/* Disable Device */
	tcp8852_set_software_low_power(data);

	/* Deregister MISC Device */
	misc_deregister(&tcp8852_miscdev);

	/* Clear Global Driver Data Pointer */
	tcp8852_dev = NULL;

	dev_info(&client->dev, "TCP8852 motor driver removed\n");
}

/* I2C Device ID Table */
static const struct i2c_device_id tcp8852_id[] = { { "tcp8852", 0 }, {} };
MODULE_DEVICE_TABLE(i2c, tcp8852_id);

/* Device Tree Match Table */
static const struct of_device_id tcp8852_of_match[] = {
	{
		.compatible = "allwinner,tcp8852",
	},
	{}
};
MODULE_DEVICE_TABLE(of, tcp8852_of_match);

/* I2C Driver Structure */
static struct i2c_driver tcp8852_driver = {
	.driver = {
		.name = DRIVER_NAME,
		.owner = THIS_MODULE,
		.of_match_table = tcp8852_of_match,
	},
	.probe = tcp8852_probe,
	.remove = tcp8852_remove,
	.id_table = tcp8852_id,
};

/* Module Initialization and Cleanup */
module_i2c_driver(tcp8852_driver);

MODULE_AUTHOR("zhangyuanjing<zhangyuanjing@allwinnertech.com>");
MODULE_DESCRIPTION("TCP8852 Motor Driver");
MODULE_LICENSE("GPL");
MODULE_VERSION("1.0");
MODULE_ALIAS("i2c:tcp8852");