/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 * AXP333 Motor Driver Header
 *
 * Copyright (C) 2023 Allwinner
 */

#ifndef __AXP333_MOTOR_H__
#define __AXP333_MOTOR_H__

#include <linux/types.h>
#include <linux/ioctl.h>

typedef struct sunxi_motor_device_status {
	int x;      /* X-coordinate step of the motor device */
	int y;      /* Y-coordinate step of the motor device */
	int dir;    /* Direction of movement of the motor device */
	int status; /* Motor device status */
} sunxi_motor_device_status_t;

typedef struct sunxi_motor_cmd {
	int dir;				/* Direction of rotation for the motor command */
	int ab_count;			/* Number of steps to move the motor in up and down dir */
	int ab_hz; 				/* Time duration for each microstep in up and down dir */
	int cd_count;			/* Number of steps to move the motor in left and right dir */
	int cd_hz;				/* Time duration for each microstep in left and right dir */
	int block;				/* block flag for motor commands */
} sunxi_motor_cmd_t;

/* Forward declaration */
struct axp333_motor;

#define MOTOR_DRV_MAGICNUM	'm'
#define MOTOR_DRV_SET_STOP	_IO(MOTOR_DRV_MAGICNUM, 0)
#define MOTOR_DRV_SET_STOP_AB	_IO(MOTOR_DRV_MAGICNUM, 1)
#define MOTOR_DRV_SET_STOP_CD	_IO(MOTOR_DRV_MAGICNUM, 2)
#define MOTOR_DRV_SET_START	_IO(MOTOR_DRV_MAGICNUM, 3)
#define MOTOR_DRV_SET_BLOCK	_IOW(MOTOR_DRV_MAGICNUM, 4, int)
#define MOTOR_DRV_SET_PARA	_IOW(MOTOR_DRV_MAGICNUM, 5, sunxi_motor_para_t)
#define MOTOR_DRV_SET_CMD	_IOW(MOTOR_DRV_MAGICNUM, 6, sunxi_motor_cmd_t)
#define MOTOR_DRV_GET_CMD	_IOR(MOTOR_DRV_MAGICNUM, 7, sunxi_motor_cmd_t)
#define MOTOR_DRV_GET_STATUS	_IOR(MOTOR_DRV_MAGICNUM, 8, sunxi_motor_device_status_t)
#define MOTOR_DRV_SET_STATUS	_IOR(MOTOR_DRV_MAGICNUM, 9, sunxi_motor_device_status_t)

#define DIR_NONE	0x00
#define DIR_UP		0x01
#define DIR_DOWN	0x02
#define DIR_AB_SHIFT	0x00
#define DIR_RIGHT	0x01
#define DIR_LEFT	0x02
#define DIR_CD_SHIFT	0x02

/* Motor control registers */
#define AXP333_MOTOR_CTRL_REG		0x30 /* GPIO0 control register for motor */
#define AXP333_MOTOR_DIV1_REG		0x31 /* First stage frequency division register */

#define AXP333_MOTOR_M1_CTRL_REG	0x34 /* Motor 1 control register */
#define AXP333_MOTOR_M1_DIV2_REG	0x35 /* Motor 1 second stage frequency division register */
#define AXP333_MOTOR_M1_CNT_H_REG	0x36 /* Motor 1 count high register */
#define AXP333_MOTOR_M1_CNT_L_REG	0x37 /* Motor 1 count low register */
#define AXP333_MOTOR_M1_CUR_H_REG	0x38 /* Motor 1 current count high register */
#define AXP333_MOTOR_M1_CUR_L_REG	0x39 /* Motor 1 current count low register */

#define AXP333_MOTOR_M2_CTRL_REG	0x44 /* Motor 2 control register */
#define AXP333_MOTOR_M2_DIV2_REG	0x45 /* Motor 2 second stage frequency division register */
#define AXP333_MOTOR_M2_CNT_H_REG	0x46 /* Motor 2 count high register */
#define AXP333_MOTOR_M2_CNT_L_REG	0x47 /* Motor 2 count low register */
#define AXP333_MOTOR_M2_CUR_H_REG	0x48 /* Motor 2 current count high register */
#define AXP333_MOTOR_M2_CUR_L_REG	0x49 /* Motor 2 current count low register */

/* Bit definitions */
#define AXP333_MOTOR_ENABLE		BIT(3)  /* Global motor enable bit in CTRL_REG */
#define AXP333_MOTOR_MODE_MASK		(BIT(1) | BIT(0)) /* Mode selection bits (00: square wave, 10: sine wave) */
#define AXP333_MOTOR_MODE_SQUARE	0x00    /* Square wave mode */
#define AXP333_MOTOR_MODE_SINE		0x02    /* Sine wave mode */
#define AXP333_MOTOR_SINE_FREQ_MASK	(BIT(5) | BIT(4)) /* Sine wave frequency setting bits */
#define AXP333_MOTOR_SINE_FREQ_SET	0x30    /* Sine wave frequency setting value (11) */

/* Motor 1 control bits */
#define AXP333_M1_START			BIT(7)  /* Motor 1 start bit */
#define AXP333_M1_DIR_MASK		(BIT(1) | BIT(0)) /* Motor 1 direction bits (01: forward, 10: reverse) */
#define AXP333_M1_DIR_FORWARD		0x01    /* Motor 1 forward direction */
#define AXP333_M1_DIR_REVERSE		0x02    /* Motor 1 reverse direction */
#define AXP333_M1_DIR_STOP		0x00    /* Motor 1 stop */
#define AXP333_M1_OCP_PROTECT		BIT(4)  /* Motor 1 OCP protection bit */
#define AXP333_M1_CTRL_MODE		BIT(5)  /* Motor 1 control mode (0: manual, 1: auto) */

/* Motor 2 control bits */
#define AXP333_M2_START			BIT(7)  /* Motor 2 start bit */
#define AXP333_M2_DIR_MASK		(BIT(1) | BIT(0)) /* Motor 2 direction bits (01: forward, 10: reverse) */
#define AXP333_M2_DIR_FORWARD		0x01    /* Motor 2 forward direction */
#define AXP333_M2_DIR_REVERSE		0x02    /* Motor 2 reverse direction */
#define AXP333_M2_DIR_STOP		0x00    /* Motor 2 stop */
#define AXP333_M2_OCP_PROTECT		BIT(4)  /* Motor 2 OCP protection bit */
#define AXP333_M2_CTRL_MODE		BIT(5)  /* Motor 2 control mode (0: manual, 1: auto) */

#define AXP333_MOTOR_BASE_FREQ		16780000 /* 16.78 MHz base frequency */
#define AXP333_MOTOR_MAX_SPEED		15      /* Maximum speed level */
#define AXP333_MOTOR_DEFAULT_DIV1	0       /* Default first stage division */
#define AXP333_MOTOR_DEFAULT_DIV2	3       /* Default second stage division */

/* Motor hardware abstraction layer operations */
struct motor_hal_ops {
	int (*set_frequency)(struct axp333_motor *motor, int motor_num, u32 freq_hz);
	int (*set_direction)(struct axp333_motor *motor, int motor_num, u8 direction);
	int (*get_direction)(struct axp333_motor *motor, int motor_num, u8 *direction);
	int (*set_target_count)(struct axp333_motor *motor, int motor_num, u16 count);
	int (*get_current_count)(struct axp333_motor *motor, int motor_num, u16 *count);
	int (*get_status)(struct axp333_motor *motor, int motor_num, u8 *status);
	int (*enable)(struct axp333_motor *motor, int motor_num, bool enable);
};

/* Position tracking context */
struct motor_position_tracker {
	int x_pos;                /* X-axis cumulative position (motor1) */
	int y_pos;                /* Y-axis cumulative position (motor2) */
	u16 last_motor1_count;    /* Last recorded motor1 step count */
	u16 last_motor2_count;    /* Last recorded motor2 step count */
	bool motor1_enabled;      /* Motor1 enable status */
	bool motor2_enabled;      /* Motor2 enable status */
	u8 motor1_dir;            /* Motor1 direction: 0 stop, 1 forward, 2 reverse */
	u8 motor2_dir;            /* Motor2 direction: 0 stop, 1 forward, 2 reverse */
};

/* Motor device structure - high cohesion design */
struct axp333_motor {
	/* Hardware access layer */
	struct sunxi_power_dev *axp333;
	struct regmap *regmap;
	struct device *dev;
	struct device *class_dev;

	/* Motor hardware parameters */
	struct {
		u8 mode;   /* 0: square wave, 1: sine wave */
		u8 div1;   /* First stage division */
		u8 div2;   /* Second stage division */
	} motor1_cfg, motor2_cfg;

	/* Position tracking subsystem */
	struct motor_position_tracker tracker;

	/* Hardware abstraction layer */
	const struct motor_hal_ops *hal_ops;

	/* Runtime state */
	u8 cmd_dir;
	struct mutex lock;  /* Protect concurrent access */
};

/* Motor direction control mapping */
struct motor_direction_control {
	int motor1_dir;  /* motor1 direction: 0 stop, 1 forward, 2 reverse */
	int motor2_dir;  /* motor2 direction: 0 stop, 1 forward, 2 reverse */
};

#endif /* __AXP333_MOTOR_H__ */
