/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 * AXP333 Motor Driver
 *
 * Copyright (C) 2023 Allwinner
 */

#include <linux/module.h>
#include <linux/platform_device.h>
#include <linux/regmap.h>
#include <linux/sysfs.h>
#include <linux/math64.h>
#include <linux/device.h>
#include <linux/fs.h>
#include <linux/cdev.h>
#include <linux/uaccess.h>
#include <linux/miscdevice.h>
#include <linux/wait.h>
#include <linux/mutex.h>
#include <linux/delay.h>
#include "sunxi-power-mfd.h"
#include "axp2101.h"
#include "axp333-motor.h"

/* 8-direction definition table
 * Motor1 controls X-axis: forward is right, reverse is left
 * Motor2 controls Y-axis: forward is up, reverse is down
 */
static struct motor_direction_control direction_map[9] = {
	[0]		= { 0, 0 },     /* stop */
	[1]		= { 0, 1 },		/* up: motor2 forward */
	[2]		= { 0, 2 },		/* down: motor2 reverse */
	[3]		= { 1, 0 },		/* right: motor1 forward */
	[4]		= { 2, 0 },		/* left: motor1 reverse */
	[5]		= { 2, 1 }, 	/* up-left: motor1 reverse, motor2 forward */
	[6]		= { 1, 1 }, 	/* up-right: motor1 forward, motor2 forward */
	[7]		= { 2, 2 }, 	/* down-left: motor1 reverse, motor2 reverse */
	[8]		= { 1, 2 }, 	/* down-right: motor1 forward, motor2 reverse */
};

/* Global driver instance pointer (for HAL layer only) */
static struct axp333_motor *g_motor;

#ifdef MOTOR_SET_MODE
/**
 * axp333_motor_set_mode - Set motor mode (square wave or sine wave)
 * @motor: Motor device structure
 * @motor_num: Motor number (1 or 2)
 * @mode: Mode (0 for square wave, 1 for sine wave)
 *
 * Return: 0 on success, negative error code on failure
 */
static int axp333_motor_set_mode(struct axp333_motor *motor, int motor_num, u8 mode)
{
	int ret;

	/* Set global mode bits */
	if (mode == 1) {
		/* Sine wave mode */
		ret = regmap_update_bits(motor->regmap, AXP333_MOTOR_CTRL_REG,
					  AXP333_MOTOR_MODE_MASK | AXP333_MOTOR_SINE_FREQ_MASK,
					  AXP333_MOTOR_MODE_SINE | AXP333_MOTOR_SINE_FREQ_SET);
		if (ret)
			return ret;
	} else {
		/* Square wave mode */
		ret = regmap_update_bits(motor->regmap, AXP333_MOTOR_CTRL_REG,
					  AXP333_MOTOR_MODE_MASK,
					  AXP333_MOTOR_MODE_SQUARE);
		if (ret)
			return ret;
	}

	/* Store mode for specified motor */
	if (motor_num == 1)
		motor->motor1_cfg.mode = mode;
	else if (motor_num == 2)
		motor->motor2_cfg.mode = mode;

	return 0;
}
#endif

/**
 * axp333_motor_calc_freq_params - Calculate frequency division parameters
 * @motor: Motor device structure
 * @motor_num: Motor number (1 or 2)
 * @freq: Desired frequency in Hz
 *
 * Return: 0 on success, negative error code on failure
 */
static int axp333_motor_calc_freq_params(struct axp333_motor *motor, int motor_num, u32 freq)
{
	int div_value;
	int div1, div2;
	int ret;

	u8 mode = (motor_num == 1) ? motor->motor1_cfg.mode : motor->motor2_cfg.mode;

	/* Calculate division value based on mode and frequency */
	if (mode) {
		/* Sine wave mode formula: 16.78M / div1 / div2 / 256 / 512 */
		div_value = (u64)AXP333_MOTOR_BASE_FREQ / freq / 256 / 512;
	} else {
		/* Square wave mode formula: 16.78M / div1 / div2 / 2048 / 8 */
		div_value = (u64)AXP333_MOTOR_BASE_FREQ / freq / 2048 / 8;
	}

	/* Find suitable div1 and div2 values */
	div1 = 0;
	div2 = --div_value;

	if (div2 > 0x1f)
		div2 = 0x1f;
	else if (div2 < 0)
		div2 = 0;

	/* Write division values */
	ret = regmap_write(motor->regmap, AXP333_MOTOR_DIV1_REG, div1);
	if (ret)
		return ret;

	if (motor_num == 1) {
		ret = regmap_write(motor->regmap, AXP333_MOTOR_M1_DIV2_REG, div2);
		motor->motor1_cfg.div1 = div1;
		motor->motor1_cfg.div2 = div2;
	} else if (motor_num == 2) {
		ret = regmap_write(motor->regmap, AXP333_MOTOR_M2_DIV2_REG, div2);
		motor->motor2_cfg.div1 = div1;
		motor->motor2_cfg.div2 = div2;
	}

	return 0;
}

/**
 * axp333_motor_set_direction - Set motor direction
 * @motor: Motor device structure
 * @motor_num: Motor number (1 or 2)
 * @direction: Direction (0: stop, 1: forward, 2: reverse)
 *
 * Return: 0 on success, negative error code on failure
 */
static int axp333_motor_set_direction(struct axp333_motor *motor, int motor_num, u8 direction)
{
	int ret;
	u8 dir_val;

	switch (direction) {
	case 0:
		dir_val = (motor_num == 1) ? AXP333_M1_DIR_STOP : AXP333_M2_DIR_STOP;
		break;
	case 1:
		dir_val = (motor_num == 1) ? AXP333_M1_DIR_FORWARD : AXP333_M2_DIR_FORWARD;
		break;
	case 2:
		dir_val = (motor_num == 1) ? AXP333_M1_DIR_REVERSE : AXP333_M2_DIR_REVERSE;
		break;
	default:
		return -EINVAL;
	}

	if (dir_val == 0) {
		if (motor_num == 1) {
			/* set M1 brake */
			ret = regmap_update_bits(motor->regmap, AXP333_MOTOR_M1_CTRL_REG,
				AXP333_M1_DIR_MASK, 0x3);
			/* set M1 stop */
			ret = regmap_update_bits(motor->regmap, AXP333_MOTOR_M1_CTRL_REG,
				AXP333_M1_DIR_MASK, 0);
			/* disable M1 */
			ret = regmap_update_bits(motor->regmap, AXP333_MOTOR_M1_CTRL_REG,
				AXP333_M1_START, 0);

			motor->tracker.motor1_dir = direction;
		} else if (motor_num == 2) {
			/* set M2 brake */
			ret = regmap_update_bits(motor->regmap, AXP333_MOTOR_M2_CTRL_REG,
				AXP333_M2_DIR_MASK, 0x3);
			/* set M2 stop */
			ret = regmap_update_bits(motor->regmap, AXP333_MOTOR_M2_CTRL_REG,
				AXP333_M2_DIR_MASK, 0);
			/* disable M2 */
			ret = regmap_update_bits(motor->regmap, AXP333_MOTOR_M2_CTRL_REG,
				AXP333_M2_START, 0);

			motor->tracker.motor2_dir = direction;
		} else {
			return -EINVAL;
		}

		if (!motor->tracker.motor1_dir && !motor->tracker.motor2_dir) {
			/* disable motor channel */
			ret = regmap_update_bits(motor->regmap, AXP333_MOTOR_CTRL_REG,
				AXP333_MOTOR_ENABLE, 0);
		}
	} else {
		if (motor_num == 1) {
			ret = regmap_update_bits(motor->regmap, AXP333_MOTOR_M1_CTRL_REG,
						AXP333_M1_DIR_MASK, dir_val);
			motor->tracker.motor1_dir = direction;
		} else if (motor_num == 2) {
			ret = regmap_update_bits(motor->regmap, AXP333_MOTOR_M2_CTRL_REG,
						AXP333_M2_DIR_MASK, dir_val);
			motor->tracker.motor2_dir = direction;
		} else {
			return -EINVAL;
		}
	}

	return ret;
}

/**
 * axp333_motor_get_direction - Get motor direction
 * @motor: Motor device structure
 * @motor_num: Motor number (1 or 2)
 * @direction: Direction (0: stop, 1: forward, 2: reverse)
 *
 * Return: 0 on success, negative error code on failure
 */
static int axp333_motor_get_direction(struct axp333_motor *motor, int motor_num, u8 *direction)
{
	int ret = 0;
	u32 dir_val;

	if (motor_num == 1) {
		regmap_read(motor->regmap, AXP333_MOTOR_M1_CTRL_REG, &dir_val);
		if (dir_val & AXP333_M1_START) {
			*direction = dir_val & 0x3;
		}
	} else {
		regmap_read(motor->regmap, AXP333_MOTOR_M2_CTRL_REG, &dir_val);
		if (dir_val & AXP333_M2_START) {
			*direction = dir_val & 0x3;
		}
	}

	return ret;
}

/**
 * axp333_motor_set_count - Set target count (electrical cycles)
 * @motor: Motor device structure
 * @motor_num: Motor number (1 or 2)
 * @count: Target count
 *
 * Return: 0 on success, negative error code on failure
 */
static int axp333_motor_set_count(struct axp333_motor *motor, int motor_num, u16 count)
{
	int ret;
	u8 reg_h = (count >> 8) & 0xFF;
	u8 reg_l = count & 0xFF;

	if (motor_num == 1) {
		/* Reset count */
		ret = regmap_write(motor->regmap, AXP333_MOTOR_M1_CUR_H_REG, 0xff);
		if (ret)
			return ret;
		ret = regmap_write(motor->regmap, AXP333_MOTOR_M1_CUR_L_REG, 0xff);
		if (ret)
			return ret;

		/* Write target count */
		ret = regmap_write(motor->regmap, AXP333_MOTOR_M1_CNT_H_REG, reg_h);
		if (ret)
			return ret;
		ret = regmap_write(motor->regmap, AXP333_MOTOR_M1_CNT_L_REG, reg_l);
		if (ret)
			return ret;
		motor->tracker.last_motor1_count = 0;
	} else if (motor_num == 2) {
		/* Reset count */
		ret = regmap_write(motor->regmap, AXP333_MOTOR_M2_CUR_H_REG, 0xff);
		if (ret)
			return ret;
		ret = regmap_write(motor->regmap, AXP333_MOTOR_M2_CUR_L_REG, 0xff);
		if (ret)
			return ret;

		/* Write target count */
		ret = regmap_write(motor->regmap, AXP333_MOTOR_M2_CNT_H_REG, reg_h);
		if (ret)
			return ret;
		ret = regmap_write(motor->regmap, AXP333_MOTOR_M2_CNT_L_REG, reg_l);
		if (ret)
			return ret;

		motor->tracker.last_motor2_count = 0;
	} else {
		return -EINVAL;
	}

	return 0;
}

/**
 * axp333_motor_get_current_count - Get current count (electrical cycles)
 * @motor: Motor device structure
 * @motor_num: Motor number (1 or 2)
 * @count: Pointer to store current count
 *
 * Return: 0 on success, negative error code on failure
 */
static int axp333_motor_get_current_count(struct axp333_motor *motor, int motor_num, u16 *count)
{
	int ret;
	unsigned int reg_h, reg_l;

	if (!count)
		return -EINVAL;

	if (motor_num == 1) {
		ret = regmap_read(motor->regmap, AXP333_MOTOR_M1_CUR_H_REG, &reg_h);
		if (ret)
			return ret;
		ret = regmap_read(motor->regmap, AXP333_MOTOR_M1_CUR_L_REG, &reg_l);
		if (ret)
			return ret;
	} else if (motor_num == 2) {
		ret = regmap_read(motor->regmap, AXP333_MOTOR_M2_CUR_H_REG, &reg_h);
		if (ret)
			return ret;
		ret = regmap_read(motor->regmap, AXP333_MOTOR_M2_CUR_L_REG, &reg_l);
		if (ret)
			return ret;
	} else {
		return -EINVAL;
	}

	*count = (reg_h << 8) | reg_l;
	return 0;
}

/**
 * axp333_motor_get_status - Get movement status
 * @motor: Motor device structure
 * @motor_num: Motor number (1 or 2)
 * @status: Pointer to store status
 *
 * Return: 0 on success, negative error code on failure
 */
static int axp333_motor_get_status(struct axp333_motor *motor, int motor_num, u8 *status)
{
	int ret;
	u16 set_count, cur_count;
	unsigned int reg_h, reg_l;

	if (!status)
		return -EINVAL;

	if (motor_num == 1) {
		ret = regmap_read(motor->regmap, AXP333_MOTOR_M1_CUR_H_REG, &reg_h);
		if (ret)
			return ret;
		ret = regmap_read(motor->regmap, AXP333_MOTOR_M1_CUR_L_REG, &reg_l);
		if (ret)
			return ret;
		cur_count = (reg_h << 8) | reg_l;

		ret = regmap_read(motor->regmap, AXP333_MOTOR_M1_CNT_H_REG, &reg_h);
		if (ret)
			return ret;
		ret = regmap_read(motor->regmap, AXP333_MOTOR_M1_CNT_L_REG, &reg_l);
		if (ret)
			return ret;
		set_count = (reg_h << 8) | reg_l;

	} else if (motor_num == 2) {
		ret = regmap_read(motor->regmap, AXP333_MOTOR_M2_CUR_H_REG, &reg_h);
		if (ret)
			return ret;
		ret = regmap_read(motor->regmap, AXP333_MOTOR_M2_CUR_L_REG, &reg_l);
		if (ret)
			return ret;
		cur_count = (reg_h << 8) | reg_l;

		ret = regmap_read(motor->regmap, AXP333_MOTOR_M2_CNT_H_REG, &reg_h);
		if (ret)
			return ret;
		ret = regmap_read(motor->regmap, AXP333_MOTOR_M2_CNT_L_REG, &reg_l);
		if (ret)
			return ret;
		set_count = (reg_h << 8) | reg_l;

	} else {
		return -EINVAL;
	}

	if (cur_count == set_count) {
		*status = 0;
	} else {
		*status = 1;
	}

	return 0;
}

/**
 * axp333_motor_enable - Enable or disable motor
 * @motor: Motor device structure
 * @motor_num: Motor number (1 or 2)
 * @enable: Enable flag
 *
 * Return: 0 on success, negative error code on failure
 */
static int axp333_motor_enable(struct axp333_motor *motor, int motor_num, bool enable)
{
	int ret;

	if (motor_num == 1) {
		if (enable) {
			/* Set OCP protection */
			ret = regmap_update_bits(motor->regmap, AXP333_MOTOR_M1_CTRL_REG,
						  AXP333_M1_OCP_PROTECT, AXP333_M1_OCP_PROTECT);
			if (ret)
				return ret;

			/* Set manual mode */
			ret = regmap_update_bits(motor->regmap, AXP333_MOTOR_M1_CTRL_REG,
						  AXP333_M1_CTRL_MODE, 0);
			if (ret)
				return ret;

			/* Start motor */
			ret = regmap_update_bits(motor->regmap, AXP333_MOTOR_M1_CTRL_REG,
						  AXP333_M1_START, AXP333_M1_START);
			if (ret)
				return ret;

			motor->tracker.motor1_enabled = 1;
		} else {
			/* Stop motor */
			ret = regmap_update_bits(motor->regmap, AXP333_MOTOR_M1_CTRL_REG,
						  AXP333_M1_START, 0);
			if (ret)
				return ret;

			/* Set direction to stop */
			ret = axp333_motor_set_direction(motor, 1, 0);
			if (ret)
				return ret;

			motor->tracker.motor1_enabled = 0;
		}
	} else if (motor_num == 2) {
		if (enable) {
			/* Set OCP protection */
			ret = regmap_update_bits(motor->regmap, AXP333_MOTOR_M2_CTRL_REG,
						  AXP333_M2_OCP_PROTECT, AXP333_M2_OCP_PROTECT);
			if (ret)
				return ret;

			/* Set manual mode */
			ret = regmap_update_bits(motor->regmap, AXP333_MOTOR_M2_CTRL_REG,
						  AXP333_M2_CTRL_MODE, 0);
			if (ret)
				return ret;

			/* Start motor */
			ret = regmap_update_bits(motor->regmap, AXP333_MOTOR_M2_CTRL_REG,
						  AXP333_M2_START, AXP333_M2_START);
			if (ret)
				return ret;

			motor->tracker.motor2_enabled = 1;
		} else {
			/* Stop motor */
			ret = regmap_update_bits(motor->regmap, AXP333_MOTOR_M2_CTRL_REG,
						  AXP333_M2_START, 0);
			if (ret)
				return ret;

			/* Set direction to stop */
			ret = axp333_motor_set_direction(motor, 2, 0);
			if (ret)
				return ret;

			motor->tracker.motor2_enabled = 0;
		}
	} else {
		return -EINVAL;
	}

	/* Enable global motor bit if either motor is enabled */
	if (motor->tracker.motor1_enabled || motor->tracker.motor2_enabled) {
		ret = regmap_update_bits(motor->regmap, AXP333_MOTOR_CTRL_REG,
					  AXP333_MOTOR_ENABLE, AXP333_MOTOR_ENABLE);
	} else {
		ret = regmap_update_bits(motor->regmap, AXP333_MOTOR_CTRL_REG,
					  AXP333_MOTOR_ENABLE, 0);

		motor->tracker.last_motor1_count = 0;
		motor->tracker.last_motor2_count = 0;
	}

	return ret;
}

/* HAL: Motor frequency configuration */
static int motor_hal_set_frequency(struct axp333_motor *motor, int motor_num, u32 freq_hz)
{
	if (!motor)
		return -ENODEV;
	return axp333_motor_calc_freq_params(motor, motor_num, freq_hz);
}

/* HAL: Motor set direction */
static int motor_hal_set_direction(struct axp333_motor *motor, int motor_num, u8 direction)
{
	if (!motor)
		return -ENODEV;
	return axp333_motor_set_direction(motor, motor_num, direction);
}

/* HAL: Motor get direction */
static int motor_hal_get_direction(struct axp333_motor *motor, int motor_num, u8 *direction)
{
	if (!motor)
		return -ENODEV;
	return axp333_motor_get_direction(motor, motor_num, direction);
}

/* HAL: Target step count configuration */
static int motor_hal_set_target_count(struct axp333_motor *motor, int motor_num, u16 count)
{
	if (!motor)
		return -ENODEV;
	return axp333_motor_set_count(motor, motor_num, count);
}

/* HAL: Current step count readback */
static int motor_hal_get_current_count(struct axp333_motor *motor, int motor_num, u16 *count)
{
	if (!motor)
		return -ENODEV;
	return axp333_motor_get_current_count(motor, motor_num, count);
}

/* HAL: Motor get movement status */
static int motor_hal_get_status(struct axp333_motor *motor, int motor_num, u8 *status)
{
	if (!motor)
		return -ENODEV;
	return axp333_motor_get_status(motor, motor_num, status);
}

/* HAL: Motor enable/disable control */
static int motor_hal_enable(struct axp333_motor *motor, int motor_num, bool enable)
{
	if (!motor)
		return -ENODEV;
	return axp333_motor_enable(motor, motor_num, enable);
}

/* HAL operations structure - singleton pattern */
static const struct motor_hal_ops axp333_motor_hal_ops = {
	.set_frequency = motor_hal_set_frequency,
	.set_direction = motor_hal_set_direction,
	.get_direction = motor_hal_get_direction,
	.set_target_count = motor_hal_set_target_count,
	.get_current_count = motor_hal_get_current_count,
	.get_status = motor_hal_get_status,
	.enable = motor_hal_enable,
};

/**
 * update_position_tracking - Update motor position tracking
 * @motor: Motor device structure containing tracker
 */
static void update_position_tracking(struct axp333_motor *motor)
{
	u16 current_m1_count = 0, current_m2_count = 0;
	int delta_m1 = 0, delta_m2 = 0;
	struct motor_position_tracker *tracker = &motor->tracker;

	/* Get current step count for motor1 */
	if (tracker->motor1_enabled) {
		motor->hal_ops->get_current_count(motor, 1, &current_m1_count);

		/* Calculate relative displacement, handle 16-bit counter overflow */
		if (current_m1_count >= tracker->last_motor1_count) {
			delta_m1 = current_m1_count - tracker->last_motor1_count;
	    } else {
			delta_m1 = 0xFFFF - tracker->last_motor1_count + current_m1_count;
	    }

		/* Update position based on direction and check for overflow */
		if (tracker->motor1_dir == 1) {  /* Forward */
			if (tracker->x_pos > INT_MAX - delta_m1) {
				/* Positive overflow protection, reset to near maximum */
				tracker->x_pos = INT_MAX - 1000000;
				pr_warn("[AXP333_MOTOR] x + overflow\n");
			} else {
				tracker->x_pos += delta_m1;
			}
		} else if (tracker->motor1_dir == 2) {  /* Reverse */
			if (tracker->x_pos < INT_MIN + delta_m1) {
				/* Negative overflow protection, reset to near minimum */
				tracker->x_pos = INT_MIN + 1000000;
				pr_warn("[AXP333_MOTOR] x - overflow\n");
			} else {
				tracker->x_pos -= delta_m1;
			}
	    }

	    tracker->last_motor1_count = current_m1_count;
	}

	if (tracker->motor2_enabled) {
	    motor->hal_ops->get_current_count(motor, 2, &current_m2_count);

	    /* Calculate relative displacement, handle 16-bit counter overflow */
	    if (current_m2_count >= tracker->last_motor2_count) {
			delta_m2 = current_m2_count - tracker->last_motor2_count;
	    } else {
			delta_m2 = 0xFFFF - tracker->last_motor2_count + current_m2_count;
	    }

	    /* Update position based on direction and check for overflow */
	    if (tracker->motor2_dir == 1) {  /* Forward */
			if (tracker->y_pos > INT_MAX - delta_m2) {
				/* Positive overflow protection */
				tracker->y_pos = INT_MAX - 1000000;
				pr_warn("[AXP333_MOTOR] y + overload\n");
			} else {
				tracker->y_pos += delta_m2;
			}
		} else if (tracker->motor2_dir == 2) {  /* Reverse */
			if (tracker->y_pos < INT_MIN + delta_m2) {
				/* Negative overflow protection */
				tracker->y_pos = INT_MIN + 1000000;
				pr_warn("[AXP333_MOTOR] y - overload\n");
			} else {
				tracker->y_pos -= delta_m2;
			}
	    }

	    tracker->last_motor2_count = current_m2_count;
	}
}

/**
 * set_motor_motion - Configure motor motion parameters
 * @motor: Motor device structure
 * @cmd: Motion command from user space
 *
 * Translates high-level motion commands to hardware operations
 * Returns: 0 on success, negative error code on failure
 */
static int set_motor_motion(struct axp333_motor *motor, struct sunxi_motor_cmd *cmd)
{
	struct motor_direction_control *dir_ctrl;
	int frequency;
	const struct motor_hal_ops *hal = motor->hal_ops;

	switch (cmd->dir) {
	case DIR_UP << DIR_AB_SHIFT:
		dir_ctrl = &direction_map[1];
		break;

	case DIR_DOWN << DIR_AB_SHIFT:
		dir_ctrl = &direction_map[2];
		break;

	case DIR_RIGHT << DIR_CD_SHIFT:
		dir_ctrl = &direction_map[3];
		break;

	case DIR_LEFT << DIR_CD_SHIFT:
		dir_ctrl = &direction_map[4];
		break;

	case ((DIR_LEFT << DIR_CD_SHIFT) | (DIR_UP << DIR_AB_SHIFT)):
		dir_ctrl = &direction_map[5];
		break;

	case ((DIR_RIGHT << DIR_CD_SHIFT) | (DIR_UP << DIR_AB_SHIFT)):
		dir_ctrl = &direction_map[6];
		break;

	case ((DIR_LEFT << DIR_CD_SHIFT) | (DIR_DOWN << DIR_AB_SHIFT)):
		dir_ctrl = &direction_map[7];
		break;

	case ((DIR_RIGHT << DIR_CD_SHIFT) | (DIR_DOWN << DIR_AB_SHIFT)):
		dir_ctrl = &direction_map[8];
		break;

	default:
		dir_ctrl = &direction_map[0];
		break;
	}

	/* Set motor1 parameters */
	if (cmd->ab_hz > 0)
	    frequency = 1000 / cmd->ab_hz; /* Convert us to Hz */
	else
	    frequency = AXP333_MOTOR_BASE_FREQ / 2048 / 8 / 10; /* Default frequency */

	if (dir_ctrl->motor1_dir != 0) {
	    /* Record direction for position calculation */
	    motor->tracker.motor1_dir = dir_ctrl->motor1_dir;

	    hal->set_frequency(motor, 1, frequency);
	    hal->set_direction(motor, 1, dir_ctrl->motor1_dir);
	    hal->set_target_count(motor, 1, cmd->ab_count);
	    hal->enable(motor, 1, true);
	    motor->tracker.motor1_enabled = 1;
	} else {
	    motor->tracker.motor1_dir = 0;

		hal->set_direction(motor, 1, dir_ctrl->motor1_dir);
		hal->set_target_count(motor, 1, 0);
		hal->enable(motor, 1, false);
		motor->tracker.motor1_enabled = 0;
	}

	/* Set motor2 parameters */
	if (dir_ctrl->motor2_dir != 0) {
	    /* Record direction for position calculation */
	    motor->tracker.motor2_dir = dir_ctrl->motor2_dir;

	    hal->set_frequency(motor, 2, frequency);
	    hal->set_direction(motor, 2, dir_ctrl->motor2_dir);
	    hal->set_target_count(motor, 2, cmd->cd_count);
	    hal->enable(motor, 2, true);
	    motor->tracker.motor2_enabled = 1;
	} else {
	    motor->tracker.motor2_dir = 0;

		hal->set_direction(motor, 2, dir_ctrl->motor2_dir);
		hal->set_target_count(motor, 2, 0);
		hal->enable(motor, 2, false);
		motor->tracker.motor2_enabled = 0;
	}

	return 0;
}

static ssize_t axp333_motor_write(struct file *file, const char __user *buf,
								size_t count, loff_t *ppos)
{
	struct sunxi_motor_cmd cmd;
	struct axp333_motor *motor = file->private_data;
	int ret;

	if (count != sizeof(cmd)) {
	    pr_err("[AXP333_MOTOR] Invalid write size: %zu, expected %zu\n",
			count, sizeof(cmd));
	    return -EINVAL;
	}

	if (copy_from_user(&cmd, buf, sizeof(struct sunxi_motor_cmd))) {
	    pr_err("[AXP333_MOTOR] Failed to copy command from user\n");
	    return -EFAULT;
	}

	mutex_lock(&motor->lock);

	motor->cmd_dir = cmd.dir;
	update_position_tracking(motor);
	ret = set_motor_motion(motor, &cmd);

	mutex_unlock(&motor->lock);

	if (ret)
	    return ret;

	return sizeof(cmd);
}

static ssize_t axp333_motor_read(struct file *file, char __user *buf,
								size_t count, loff_t *ppos)
{
	struct sunxi_motor_device_status status;
	struct axp333_motor *motor = file->private_data;
	u8 dir_val, status_val;

	if (count != sizeof(status)) {
	    pr_err("[AXP333_MOTOR] Invalid read size: %zu, expected %zu\n",
				count, sizeof(status));
	    return -EINVAL;
	}

	mutex_lock(&motor->lock);

	update_position_tracking(motor);

	status.x = motor->tracker.x_pos;
	status.y = motor->tracker.y_pos;

	status.status = 0;
	/* get motor1 status */
	motor->hal_ops->get_status(motor, 1, &status_val);
	status.status |= status_val;
	/* get motor2 status */
	motor->hal_ops->get_status(motor, 2, &status_val);
	status.status |= (status_val << 1);

	status.dir = 0;
	/* get motor1 dir */
	motor->hal_ops->get_direction(motor, 1, &dir_val);
	status.dir |= dir_val;
	/* get motor2 dir */
	motor->hal_ops->get_direction(motor, 2, &dir_val);
	status.dir |= (dir_val << 2);

	mutex_unlock(&motor->lock);

	if (copy_to_user(buf, &status, sizeof(status))) {
	    pr_err("[AXP333_MOTOR] Failed to copy status to user\n");
	    return -EFAULT;
	}

	return sizeof(status);
}

static long axp333_motor_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
{
	struct sunxi_motor_cmd motor_cmd;
	struct axp333_motor *motor = file->private_data;
	int ret = 0;

	mutex_lock(&motor->lock);

	update_position_tracking(motor);

	switch (cmd) {
	case MOTOR_DRV_SET_CMD:
	    if (copy_from_user(&motor_cmd, (void __user *)arg, sizeof(motor_cmd))) {
			pr_err("[AXP333_MOTOR] Failed to copy motor command from user\n");
			ret = -EFAULT;
			break;
		}

		motor->cmd_dir = motor_cmd.dir;
	    ret = set_motor_motion(motor, &motor_cmd);
	    break;

	case MOTOR_DRV_SET_STOP:
		/* Stop all motors */
		motor->hal_ops->enable(motor, 1, false);
		motor->hal_ops->enable(motor, 2, false);
		motor->tracker.motor1_enabled = 0;
		motor->tracker.motor2_enabled = 0;
		break;

	default:
	    pr_err("[AXP333_MOTOR] Invalid ioctl command: 0x%x\n", cmd);
	    ret = -EINVAL;
		break;
	}

	mutex_unlock(&motor->lock);

	return ret;
}

static int axp333_motor_open(struct inode *inode, struct file *file)
{
	struct miscdevice *miscdev = file->private_data;
	struct device *dev = miscdev->parent;
	struct axp333_motor *motor = dev_get_drvdata(dev);

	if (!motor)
	    return -ENODEV;

	file->private_data = motor;
	return 0;
}

static struct miscdevice axp333_motor_miscdev = {
	.minor = MISC_DYNAMIC_MINOR,
	.name = "sunxi_axp333_motor",
	.fops = &(struct file_operations) {
	    .owner = THIS_MODULE,
	    .open = axp333_motor_open,
	    .write = axp333_motor_write,
	    .read = axp333_motor_read,
	    .unlocked_ioctl = axp333_motor_ioctl,
	    .compat_ioctl = axp333_motor_ioctl,
	},
};

static int axp333_motor_reg_init(struct axp333_motor *motor)
{
	int ret;

	if (!motor)
		return -ENOMEM;

	struct reg_sequence init_seq[] = {
		{AXP333_MOTOR_M1_CTRL_REG,  0x00},
		{AXP333_MOTOR_M1_CNT_H_REG, 0x00},
		{AXP333_MOTOR_M1_CNT_L_REG, 0x00},
		{AXP333_MOTOR_M1_CUR_H_REG, 0xff},
		{AXP333_MOTOR_M1_CUR_L_REG, 0xff},

		{AXP333_MOTOR_M2_CTRL_REG,  0x00},
		{AXP333_MOTOR_M2_CNT_H_REG, 0x00},
		{AXP333_MOTOR_M2_CNT_L_REG, 0x00},
		{AXP333_MOTOR_M2_CUR_H_REG, 0xff},
		{AXP333_MOTOR_M2_CUR_L_REG, 0xff},
	};
	ret = regmap_multi_reg_write(motor->regmap, init_seq, ARRAY_SIZE(init_seq));
	if (ret)
	    return ret;

	/* Initialize motor to default state */
	motor->motor1_cfg.mode = 0;
	motor->motor1_cfg.div1 = AXP333_MOTOR_DEFAULT_DIV1;
	motor->motor1_cfg.div2 = AXP333_MOTOR_DEFAULT_DIV2;

	motor->motor2_cfg.mode = 0;
	motor->motor2_cfg.div1 = AXP333_MOTOR_DEFAULT_DIV1;
	motor->motor2_cfg.div2 = AXP333_MOTOR_DEFAULT_DIV2;

	/* Set default mode (sine wave) */
	ret = regmap_update_bits(motor->regmap, AXP333_MOTOR_CTRL_REG,
				  AXP333_MOTOR_MODE_MASK,
				  AXP333_MOTOR_MODE_SQUARE);
	if (ret)
		return ret;

	/* Set default division values */
	ret = regmap_write(motor->regmap, AXP333_MOTOR_DIV1_REG, AXP333_MOTOR_DEFAULT_DIV1);
	if (ret)
		return ret;

	ret = regmap_write(motor->regmap, AXP333_MOTOR_M1_DIV2_REG, AXP333_MOTOR_DEFAULT_DIV2);
	if (ret)
		return ret;

	ret = regmap_write(motor->regmap, AXP333_MOTOR_M2_DIV2_REG, AXP333_MOTOR_DEFAULT_DIV2);
	if (ret)
		return ret;

	/* Disable global motor bit initially */
	ret = regmap_update_bits(motor->regmap, AXP333_MOTOR_CTRL_REG,
				  AXP333_MOTOR_ENABLE, AXP333_MOTOR_ENABLE);
	if (ret)
		return ret;

	return 0;
}

static int axp333_motor_probe(struct platform_device *pdev)
{
	struct axp333_motor *motor;
	int ret;

	motor = devm_kzalloc(&pdev->dev, sizeof(*motor), GFP_KERNEL);
	if (!motor) {
	    return -ENOMEM;
	}

	motor->axp333 = dev_get_drvdata(pdev->dev.parent);
	motor->regmap = motor->axp333->regmap;
	motor->dev = &pdev->dev;
	platform_set_drvdata(pdev, motor);

	/* Initialize mutex for concurrent access protection */
	mutex_init(&motor->lock);

	/* Bind HAL operations */
	motor->hal_ops = &axp333_motor_hal_ops;

	/* Initialize hardware registers */
	ret = axp333_motor_reg_init(motor);
	if (ret) {
		return ret;
	}

	/* Initialize position tracker */
	memset(&motor->tracker, 0, sizeof(motor->tracker));

	/* Set global pointer for backward compatibility */
	g_motor = motor;

	/* Register misc device */
	axp333_motor_miscdev.parent = &pdev->dev;
	ret = misc_register(&axp333_motor_miscdev);
	if (ret) {
	    dev_err(&pdev->dev, "Failed to register misc device: %d\n", ret);
	    return ret;
	}

	dev_info(&pdev->dev, "AXP333 motor driver initialized\n");
	return 0;
}

static int axp333_motor_remove(struct platform_device *pdev)
{
	struct axp333_motor *motor = platform_get_drvdata(pdev);

	/* Deregister misc device */
	misc_deregister(&axp333_motor_miscdev);

	mutex_lock(&motor->lock);

	/* Stop all motors */
	update_position_tracking(motor);
	motor->hal_ops->enable(motor, 1, false);
	motor->hal_ops->enable(motor, 2, false);
	motor->tracker.motor1_enabled = 0;
	motor->tracker.motor2_enabled = 0;

	mutex_unlock(&motor->lock);

	/* Clear global pointer */
	g_motor = NULL;

	return 0;
}

static int axp333_motor_suspend(struct device *dev)
{
	struct axp333_motor *motor = dev_get_drvdata(dev);

	mutex_lock(&motor->lock);

	/* Disable motors during suspend */
	motor->hal_ops->set_direction(motor, 1, 0);
	motor->hal_ops->set_direction(motor, 2, 0);
	motor->hal_ops->enable(motor, 1, false);
	motor->hal_ops->enable(motor, 2, false);

	motor->tracker.motor1_dir = 0;
	motor->tracker.motor2_dir = 0;
	motor->tracker.motor1_enabled = 0;
	motor->tracker.motor2_enabled = 0;

	mutex_unlock(&motor->lock);

	return 0;
}

static int axp333_motor_resume(struct device *dev)
{
	return 0;
}

static SIMPLE_DEV_PM_OPS(axp333_motor_pm_ops, axp333_motor_suspend, axp333_motor_resume);

static const struct of_device_id axp333_motor_match_table[] = {
	{ .compatible = "x-powers,axp333-motor" },
	{ },
};
MODULE_DEVICE_TABLE(of, axp333_motor_match_table);

 static const struct platform_device_id axp333_motor_id[] = {
	{ "axp333-motor", 0 },
	{ },
 };
 MODULE_DEVICE_TABLE(platform, axp333_motor_id);

static struct platform_driver axp333_motor_driver = {
	.driver = {
		.name = "axp333-motor",
		.of_match_table = of_match_ptr(axp333_motor_match_table),
	},
	.probe = axp333_motor_probe,
	.remove = axp333_motor_remove,
	.id_table = axp333_motor_id,
};

static int __init axp333_motor_init(void)
{
	int ret;

	ret = platform_driver_register(&axp333_motor_driver);
	if (ret) {
		pr_err("Failed to register platform driver: %d\n", ret);
	}

	return ret;
}

static void __exit axp333_motor_exit(void)
{
	platform_driver_unregister(&axp333_motor_driver);
}

module_init(axp333_motor_init);
module_exit(axp333_motor_exit);

MODULE_DESCRIPTION("AXP333 Motor Driver");
MODULE_AUTHOR("liuzhenghao <liuzhenghao@allwinner.com>");
MODULE_LICENSE("GPL");
MODULE_VERSION("2.1.0");
