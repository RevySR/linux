/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Copyright (c) 2020-2031 Allwinnertech Co., Ltd.
 *
 * This software is licensed under the terms of the GNU General Public
 * License version 2, as published by the Free Software Foundation, and
 * may be copied, distributed, and modified under those terms.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 * GNU General Public License for more details.
 */
#ifndef _TSC_REG_H_
#define _TSC_REG_H_

#include <linux/types.h>

#ifndef __KERNEL__
typedef __u8 u8;
typedef __s32 s32;
typedef __u32 u32;
typedef __u64 u64;
#endif /* #ifdef __KERNEL__ */

union tsc_version_reg {
	u32 dwval;
	struct {
		u32 sub:16;
		u32 main:16;
	} bits;
};

union tsc_port_control {
	u32 dwval;
	struct {
		u32 pctlr:1;
		u32 reverve:31;
	} bits;
};

union tsc_port_param {
	u32 dwval;
	struct {
		u32 psync_polarity:1;
		u32 dvalid_polarity:1;
		u32 error_polarity:1;
		u32 clock_polarity:1;
		u32 ssi_polarity:1;
		u32 reverve:27;
	} bits;
};

union tsc_tsfmuxr {
	u32 dwval;
	struct {
		u32 tsf0:4;
		u32 tsf1:4;
		u32 reverve:24;
	} bits;
};

union tsc_int_status {
	u32 dwval;
	struct {
		u32 tsf0_int:1;
		u32 reverve:15;
		u32 tsg_int:1;
		u32 reverve0:15;
	} bits;
};

union tsc_keylader_writectrl {
	u32 dwval;
	struct {
		u32 keycfg_addrhigh:1;
		u32 reverve0:3;
		u32 keycfg_addrlow:3;
		u32 reverve1:1;
		u32 keymux_ctrl:3;
		u32 reverve3:21;
	} bits;
};

union tsg_ctrl {
	u32 dwval;
	struct {
		u32 start:1;
		u32 stop:1;
		u32 pause:1;
		u32 reserve2:5;
		u32 sync_enable:1;
		u32 mode:1;
		u32 reverve1:14;
		u32 status:2;
		u32 reserve0:6;
	} bits;
};

union tsg_param {
	u32 dwval;
	struct {
		u32 pkt_size:2;
		u32 reserve2:5;
		u32 sync_pos:1;
		u32 reserve1:8;
		u32 sync_byte:8;
		u32 reserve0:8;
	} bits;
};

union tsg_iesr {
	u32 dwval;
	struct {
		u32 tsg_errsts:1;
		u32 tsg_halfsts:1;
		u32 tsg_fullsts:1;
		u32 tsg_endsts:1;
		u32 reserve1:12;
		u32 error_int:1;
		u32 half_int:1;
		u32 full_int:1;
		u32 end_int:1;
		u32 reserve0:12;
	} bits;
};

union tsg_clk {
	u32 dwval;
	struct {
		u32 clk:16;
		u32 clk_rate:16;
	} bits;
};

union tsg_buffer_addr {
	u32 dwval;
	struct {
		u32 addr:32;
	} bits;
};

union tsg_buffer_size {
	u32 dwval;
	struct {
		u32 buffer_size:24;
		u32 reserve:8;
	} bits;
};

union tsg_buffer_poiont {
	u32 dwval;
	struct {
		u32 read_poiont:24;
		u32 reserve:8;
	} bits;
};

union tsf_control {
	u32 dwval;
	struct {
		u32 tsf_reset:1;
		u32 reserve2:1;
		u32 tsf_enable:1;
		u32 reserve1:5;
		u32 pid_change_request:1;
		u32 reserve0:23;
	} bits;
};

union tsf_param {
	u32 dwval;
	struct {
		u32 packet_size:2;
		u32 reserve0:6;
		u32 sync_mod:2;
		u32 reserve:6;
		u32 byte_sync_val:8;
		u32 packet_sync_thd:4;
		u32 lost_sync_thd:4;
	} bits;
};

union tsf_int_status {
	u32 dwval;
	struct {
		u32 channel_dma_int_status:1;
		u32 channel_overlap_int_status:1;
		u32 pcr_detect_int_status:1;
		u32 fifo_overrun_int_status:1;
		u32 reserve1:12;
		u32 channel_dma_int_en:1;
		u32 channel_overlap_int_en:1;
		u32 pcr_detect_int_en:1;
		u32 fifo_overrun_int_en:1;
		u32 reserve0:12;
	} bits;
};

union tsf_channle_control {
	u32 dwval;
	struct {
		u32 channle_en:32;
	} bits;
};

union tsf_pcr_control {
	u32 dwval;
	struct {
		u32 pcr_lsb_mode:1;
		u32 reserve2:7;
		u32 channle_for_detect:5;
		u32 reserve1:3;
		u32 pcr_detect_en:1;
		u32 reserve0:15;
	} bits;
};

union tsf_pid_mask {
	u32 dwval;
	struct {
		u32 pid_value:16;
		u32 pid_mask:16;
	} bits;
};

union tsf_channle_index {
	u32 dwval;
	struct {
		u32 channle_index:5;
		u32 reserver:26;
		u32 pes_descram_en:1;
	} bits;
};

union tsf_ctrl_work_index {
	u32 dwval;
	struct {
		u32 channle_index:3;
		u32 reserver:29;
	} bits;
};

union tsf_channle_buffer_status {
	u32 dwval;
	struct {
		u32 buffer_size:21;
		u32 reserve1:3;
		u32 buffer_size_for_int:2;
		u32 reserve0:6;
	} bits;
};

struct tsf_ctrl {
	union tsf_control control;                                  /* 0x100 */
	union tsf_param param;                                      /* 0x104 */
	union tsf_int_status interrupt_status;                      /* 0x108 */
	u32 reserve0;                                               /* 0x10c */
	union tsf_channle_control channle_dma_int_en;               /* 0x110 */
	union tsf_channle_control channle_overlay_int_en;           /* 0x114 */
	union tsf_channle_control channle_dma_int_status;           /* 0x118 */
	union tsf_channle_control channle_overlay_int_status;       /* 0x11c */
	union tsf_pcr_control pcr_control;                          /* 0x120 */
	union tsf_channle_control pcr_data;                         /* 0x124 */
	u32 reserve1[2];                                            /* 0x12c */
	union tsf_channle_control channel_en;                       /* 0x130 */
	union tsf_channle_control pes_en;                           /* 0x134 */
	union tsf_channle_control decramble_en;                     /* 0x138 */
	union tsf_channle_index channle_index;                      /* 0x13c */
	u32 reserve2[2];                                            /* 0x140 */
	union tsf_ctrl_work_index decramble_work_index;             /* 0x148 */
	union tsf_pid_mask pid_mask;                                /* 0x14c */
	union tsf_channle_control buffer_addr;                      /* 0x150 */
	union tsf_channle_buffer_status buffer_status;              /* 0x154 */
	u32 buffer_write_ptr;                                       /* 0x158 */
	u32 buffer_read_ptr;                                        /* 0x15c */
};

struct tsc_reg {
	/* TSC Module */
	u32 reserve0;
	union tsc_version_reg version;		/* 0x004 */
	u32 reserve1;
	u32 reserve2;
	union tsc_port_control port_ctl;	/* 0x010 */
	union tsc_port_param port_param;	/* 0x014 */
	u32 reserve3;
	u32 reserve4;
	union tsc_tsfmuxr tsfmuxer;		    /* 0x020 */
	u32 reserve5;
	union tsc_keylader_writectrl tsckey_ctl;/* 0x028 */
	u32 reserve7;
	union tsc_int_status int_status;	/* 0x030 */
	u32 reserve8;
	u32 reserve9;
	u32 reserve10;

	/* TSG Module */
	union tsg_ctrl tsg_ctl;			/* 0x040 */
	union tsg_param tsg_param;              /* 0x044 */
	union tsg_iesr tsg_iser;                /* 0x048 */
	union tsg_clk  tsg_clk;                 /* 0x04c */
	union tsg_buffer_addr tsg_buffer;       /* 0x050 */
	union tsg_buffer_size tsg_buffer_size;  /* 0x054 */
	union tsg_buffer_poiont tsg_read_poiont;/* 0x058 */
	u32 reverve11[41];

	/* TSF Module */
	struct tsf_ctrl tsf0;
	/* TODO add TSD TSF1 TSD1 soon */
};

#endif
