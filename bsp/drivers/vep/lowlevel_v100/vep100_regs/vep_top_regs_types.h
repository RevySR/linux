// SPDX-License-Identifier: GPL-2.0-or-later
#pragma once

#ifndef __VEP_TOP_REGS_TYPES_H_
#define __VEP_TOP_REGS_TYPES_H_

union VEP_IP_VERSION {
	__u32 dwval;
	struct {
		__u32 ip_sub_version : 16;
		__u32 ip_version : 16;
	} bits;
};

union VEP_FUNC_VERSION {
	__u32 dwval;
	struct {
		__u32 res : 10;
		__u32 fmt : 2;
		__u32 dither : 2;
		__u32 lce : 2;
		__u32 sharp : 2;
		__u32 ftd : 2;
		__u32 asu : 2;
		__u32 snr : 2;
		__u32 tnr : 2;
		__u32 fmd : 2;
		__u32 mcdi : 2;
		__u32 madi : 2;
	} bits;
};

union VEP_MCLK_CTRL {
	__u32 dwval;
	struct {
		__u32 mbus_clk_en : 1;
		__u32 res1 : 3;
		__u32 mbus_reset : 1;
		__u32 res2 : 27;
	} bits;
};

union VEP_FE_CLK_CTRL {
	__u32 dwval;
	struct {
		__u32 fe_clk_en : 1;
		__u32 res1 : 3;
		__u32 fe_reset : 1;
		__u32 res2 : 3;
		__u32 fe_M : 4;
		__u32 fe_N : 4;
		__u32 res3 : 16;
	} bits;
};

union VEP_BE_CLK_CTRL {
	__u32 dwval;
	struct {
		__u32 be_clk_en : 1;
		__u32 res1 : 3;
		__u32 be_reset : 1;
		__u32 res2 : 3;
		__u32 be_M : 4;
		__u32 be_N : 4;
		__u32 res3 : 16;
	} bits;
};

union VEP_START {
	__u32 dwval;
	struct {
		__u32 be_start : 1;
		__u32 res1 : 15;
		__u32 fe_start : 1;
		__u32 res2 : 15;
	} bits;
};

union VEP_MODE_CTRL {
	__u32 dwval;
	struct {
		__u32 start_mode : 1;
		__u32 res1 : 15;
		/* __u32 be_stat_access_mode : 1;
		__u32 res2 : 3;
		__u32 fe_stat_access_mode : 1;
		__u32 res3 : 7; */
		__u32 oneline_mode : 1;
		__u32 res4 : 15;
	} bits;
};

union VEP_IRQ_STATUS {
	__u32 dwval;
	struct {
		__u32 be_finished_irq : 1;
		__u32 res1 : 3;
		__u32 be_rcq_accept_irq : 1;
		__u32 res2 : 11;
		__u32 fe_finished_irq : 1;
		__u32 res3 : 3;
		__u32 fe_rcq_accept_irq : 1;
		__u32 res4 : 11;
	} bits;
};

union VEP_IRQ_CTRL {
	__u32 dwval;
	struct {
		__u32 be_finish_irq_en : 1;
		__u32 res1 : 3;
		__u32 be_rcq_accept_irq_en : 1;
		__u32 res2 : 11;
		__u32 fe_finish_irq_en : 1;
		__u32 res3 : 3;
		__u32 fe_rcq_accept_irq_en : 1;
		__u32 res4 : 11;
	} bits;
};

union VEP_FE_STATUS {
	__u32 dwval;
	struct {
		__u32 cur_state : 4;
		__u32 res1 : 4;
		__u32 fe_cur_slice_cnt : 8;
		__u32 fe_cur_line_cnt : 16;
	} bits;
};

union VEP_BE_STATUS {
	__u32 dwval;
	struct {
		__u32 cur_state : 4;
		__u32 res1 : 4;
		__u32 be_cur_slice_cnt : 8;
		__u32 be_cur_line_cnt : 16;
	} bits;
};


union TOP_LADDR_REG {
	__u32 dwval;
	struct {
		__u32 addr : 32;
	} bits;
};

union TOP_HADDR_REG {
	__u32 dwval;
	struct {
		__u32 addr : 8;
		__u32 res : 24;
	} bits;
};

union VEP_RCQ_CTRL {
	__u32 dwval;
	struct {
		__u32 rcq_update : 1;
		__u32 res1 : 31;
	} bits;
};

union VEP_RCQ_HEADER_LEN {
	__u32 dwval;
	struct {
		__u32 rcq_header_len : 16;
		__u32 res1 : 16;
	} bits;
};

union VEP_ADDR_EXT3 {
	__u32 dwval;
	struct {
		__u32 addr0 : 8;
		__u32 addr1 : 8;
		__u32 addr2 : 8;
		__u32 res : 8;
	} bits;
};

union VEP_BE_MV_ADDR_EXT {
	__u32 dwval;
	struct {
		__u32 addr0 : 8;
		__u32 res : 24;
	} bits;
};

#endif
