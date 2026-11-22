/* SPDX-License-Identifier: GPL-2.0-or-later WITH Linux-syscall-note */
/* Copyright(c) 2020 - 2026 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 *
 * Copyright (c) 2021-2028 Allwinnertech Co., Ltd.
 * This software is licensed under the terms of the GNU General Public
 * License version 2, as published by the Free Software Foundation, and
 * may be copied, distributed, and modified under those terms.
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 */

#ifndef __UAPI_TCP8852_H__
#define __UAPI_TCP8852_H__

#if defined(__KERNEL__)
#include <linux/types.h>
#else
#include <stdint.h>
#endif

/* Channel Flags */
#define CH_NONE 0
#define CH1 (1 << 0)
#define CH2 (1 << 1)
#define CH3 (1 << 2)
#define CH4 (1 << 3)
#define CH12 0b0011
#define CH34 0b1100

/* Check if channel is in combination */
#define CH_CONTAINS(combined, ch) ((combined) & (ch))

/* Microstep Divisions */
#define MSTEP_DIVIDE_64 0b000 // 1/64 microstep
#define MSTEP_DIVIDE_128 0b001 // 1/128 microstep
#define MSTEP_DIVIDE_256 0b010 // 1/256 microstep

/* Motor Operating Modes */
#define DIRECT_OUT 0b000 // Direct Output Control Mode
#define BLDC 0b001 // Brushed DC Motor Drive
#define PHASE_1_2 0b010 // 1-2 Phase Excitation Mode
#define PHASE_2_2 0b011 // 2-2 Phase Excitation Mode
#define ABSOLUTE_POSITION 0b101 // Absolute Position Mode
#define AUTO 0b110 // Auto Control Mode
#define RELATIVE_POSITION 0b111 // Relative Position Mode

/* Motor Motion Control */
#define OPEN_CIRCUIT 0 // Open Circuit
#define FOREWARD 1 // Forward
#define INVERSION 2 // Reverse
#define BRAKE 3 // Brake

/* Clock Pre-divider Values */
#define CLOCK_PRE_DIVIDE_1 0b000 // 1x division (no division)
#define CLOCK_PRE_DIVIDE_2 0b001 // 2x division
#define CLOCK_PRE_DIVIDE_4 0b010 // 4x division
#define CLOCK_PRE_DIVIDE_8 0b011 // 8x division
#define CLOCK_PRE_DIVIDE_16 0b100 // 16x division
#define CLOCK_PRE_DIVIDE_32 0b101 // 32x division
#define CLOCK_PRE_DIVIDE_64 0b110 // 64x division
#define CLOCK_PRE_DIVIDE_128 0b111 // 128x division

/* Clock Divider Values */
#define CLOCK_DIVIDE_1   0b00000  // 1x division (no division)
#define CLOCK_DIVIDE_2   0b00001  // 2x division
#define CLOCK_DIVIDE_3   0b00010  // 3x division
#define CLOCK_DIVIDE_4   0b00011  // 4x division
#define CLOCK_DIVIDE_5   0b00100  // 5x division
#define CLOCK_DIVIDE_6   0b00101  // 6x division
#define CLOCK_DIVIDE_7   0b00110  // 7x division
#define CLOCK_DIVIDE_8   0b00111  // 8x division
#define CLOCK_DIVIDE_9   0b01000  // 9x division
#define CLOCK_DIVIDE_10  0b01001  // 10x division
#define CLOCK_DIVIDE_11  0b01010  // 11x division
#define CLOCK_DIVIDE_12  0b01011  // 12x division
#define CLOCK_DIVIDE_13  0b01100  // 13x division
#define CLOCK_DIVIDE_14  0b01101  // 14x division
#define CLOCK_DIVIDE_15  0b01110  // 15x division
#define CLOCK_DIVIDE_16  0b01111  // 16x division
#define CLOCK_DIVIDE_17  0b10000  // 17x division
#define CLOCK_DIVIDE_18  0b10001  // 18x division
#define CLOCK_DIVIDE_19  0b10010  // 19x division
#define CLOCK_DIVIDE_20  0b10011  // 20x division
#define CLOCK_DIVIDE_21  0b10100  // 21x division
#define CLOCK_DIVIDE_22  0b10101  // 22x division
#define CLOCK_DIVIDE_23  0b10110  // 23x division
#define CLOCK_DIVIDE_24  0b10111  // 24x division
#define CLOCK_DIVIDE_25  0b11000  // 25x division
#define CLOCK_DIVIDE_26  0b11001  // 26x division
#define CLOCK_DIVIDE_27  0b11010  // 27x division
#define CLOCK_DIVIDE_28  0b11011  // 28x division
#define CLOCK_DIVIDE_29  0b11100  // 29x division
#define CLOCK_DIVIDE_30  0b11101  // 30x division
#define CLOCK_DIVIDE_31  0b11110  // 31x division
#define CLOCK_DIVIDE_32  0b11111  // 32x division

/* Speed Pre-divider Values */
#define SPEED_PRE_DIVIDE_1 0b000 // 1x division (no division)
#define SPEED_PRE_DIVIDE_2 0b001 // 2x division
#define SPEED_PRE_DIVIDE_4 0b010 // 4x division
#define SPEED_PRE_DIVIDE_8 0b011 // 8x division
#define SPEED_PRE_DIVIDE_16 0b100 // 16x division
#define SPEED_PRE_DIVIDE_32 0b101 // 32x division
#define SPEED_PRE_DIVIDE_64 0b110 // 64x division
#define SPEED_PRE_DIVIDE_128 0b111 // 128x division

/* Speed Divider Values */
#define SPEED_DIVIDE_1   0b00000  // 1x division (no division)
#define SPEED_DIVIDE_2   0b00001  // 2x division
#define SPEED_DIVIDE_3   0b00010  // 3x division
#define SPEED_DIVIDE_4   0b00011  // 4x division
#define SPEED_DIVIDE_5   0b00100  // 5x division
#define SPEED_DIVIDE_6   0b00101  // 6x division
#define SPEED_DIVIDE_7   0b00110  // 7x division
#define SPEED_DIVIDE_8   0b00111  // 8x division
#define SPEED_DIVIDE_9   0b01000  // 9x division
#define SPEED_DIVIDE_10  0b01001  // 10x division
#define SPEED_DIVIDE_11  0b01010  // 11x division
#define SPEED_DIVIDE_12  0b01011  // 12x division
#define SPEED_DIVIDE_13  0b01100  // 13x division
#define SPEED_DIVIDE_14  0b01101  // 14x division
#define SPEED_DIVIDE_15  0b01110  // 15x division
#define SPEED_DIVIDE_16  0b01111  // 16x division
#define SPEED_DIVIDE_17  0b10000  // 17x division
#define SPEED_DIVIDE_18  0b10001  // 18x division
#define SPEED_DIVIDE_19  0b10010  // 19x division
#define SPEED_DIVIDE_20  0b10011  // 20x division
#define SPEED_DIVIDE_21  0b10100  // 21x division
#define SPEED_DIVIDE_22  0b10101  // 22x division
#define SPEED_DIVIDE_23  0b10110  // 23x division
#define SPEED_DIVIDE_24  0b10111  // 24x division
#define SPEED_DIVIDE_25  0b11000  // 25x division
#define SPEED_DIVIDE_26  0b11001  // 26x division
#define SPEED_DIVIDE_27  0b11010  // 27x division
#define SPEED_DIVIDE_28  0b11011  // 28x division
#define SPEED_DIVIDE_29  0b11100  // 29x division
#define SPEED_DIVIDE_30  0b11101  // 30x division
#define SPEED_DIVIDE_31  0b11110  // 31x division
#define SPEED_DIVIDE_32  0b11111  // 32x division

/* Low Power Modes */
#define NORMAL_MODE 0 // Normal Mode
#define SOFTWARE_LOW_POWER 1 // Software Low Power Mode
#define HARDWARE_LOW_POWER 2 // Hardware Low Power Mode

/* IOCTL Command Definitions */
#define TCP8852_MAGIC 'T'

#define TCP8852_GET_CHIP_ID _IOR(TCP8852_MAGIC, 0x00, uint16_t)
#define TCP8852_SET_CHANNEL_MODE \
	_IOW(TCP8852_MAGIC, 0x01, struct tcp8852_channel_cmd)
#define TCP8852_SET_CHANNEL_ACTION \
	_IOW(TCP8852_MAGIC, 0x02, struct tcp8852_channel_cmd)
#define TCP8852_SET_CHANNEL_PWM \
	_IOW(TCP8852_MAGIC, 0x03, struct tcp8852_channel_cmd)
#define TCP8852_SET_CHANNEL_MICROSTEP \
	_IOW(TCP8852_MAGIC, 0x04, struct tcp8852_channel_cmd)
#define TCP8852_SET_CHANNEL_CLOCK \
	_IOW(TCP8852_MAGIC, 0x05, struct tcp8852_clock_cmd)
#define TCP8852_SET_CHANNEL_SPEED \
	_IOW(TCP8852_MAGIC, 0x06, struct tcp8852_speed_cmd)
#define TCP8852_SET_CHANNEL_SPEEDCNT \
	_IOW(TCP8852_MAGIC, 0x07, struct tcp8852_channel_cmd)
#define TCP8852_SET_CHANNEL_PHASE \
	_IOW(TCP8852_MAGIC, 0x08, struct tcp8852_channel_cmd)
#define TCP8852_SET_CHANNEL_CYCLE \
	_IOW(TCP8852_MAGIC, 0x09, struct tcp8852_channel_cmd)
#define TCP8852_SET_IR_CUT _IOW(TCP8852_MAGIC, 0x0A, struct tcp8852_ircut_cmd)
#define TCP8852_SET_LOW_POWER _IOW(TCP8852_MAGIC, 0x0B, int)
#define TCP8852_SET_GLOBAL_ENABLE _IOW(TCP8852_MAGIC, 0x0C, int)
#define TCP8852_SET_FREQUENCY_JITTER _IOW(TCP8852_MAGIC, 0x0D, int)
#define TCP8852_GET_CHANNEL_STATUS \
	_IOR(TCP8852_MAGIC, 0x0E, struct tcp8852_channel_status)
#define TCP8852_GET_DEVICE_STATUS \
	_IOR(TCP8852_MAGIC, 0x0F, struct tcp8852_device_status)
#define TCP8852_RESET_REGISTERS _IO(TCP8852_MAGIC, 0x10)

/* Channel Command Structure */
struct tcp8852_channel_cmd {
	uint8_t channel; // Channel number
	uint16_t value; // Parameter value
};

/* Clock Command Structure */
struct tcp8852_clock_cmd {
	uint8_t channel; // Channel number
	uint8_t pre_div; // Pre-divider
	uint8_t div; // Divider count
};

/* Speed Command Structure */
struct tcp8852_speed_cmd {
	uint8_t channel; // Channel number
	uint8_t pre_div; // Pre-divider
	uint8_t div; // Divider count
};

/* IRCUT Command Structure */
struct tcp8852_ircut_cmd {
	uint8_t enable; // Enable flag
	uint8_t action; // Action type
};

/* Channel Status Structure */
struct tcp8852_channel_status {
	uint8_t channel; // Channel number
	uint8_t mode; // Operating mode
	uint8_t action; // Motion state
	uint16_t pwm; // PWM value
	uint16_t phase_count; // Phase count
	uint16_t speed_count; // Speed count
	uint16_t cycle_count; // Cycle count
};

/* Device Status Structure */
struct tcp8852_device_status {
	uint16_t chip_id; // Chip ID
	uint8_t global_enable; // Global enable status
	uint8_t low_power_mode; // Low power mode
	uint8_t ircut_enable; // IRCUT enable status
	uint8_t ircut_action; // IRCUT action status
};

#endif /* __UAPI_TCP8852_H__ */