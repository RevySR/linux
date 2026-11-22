/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2024 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner SoCs HRC Driver.
 *
 * Copyright (C) 2024 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 */
#ifndef _SUNXI_HRC_HARDWARE_V110_H_
#define _SUNXI_HRC_HARDWARE_V110_H_

#include "sunxi_hrc_define.h"

int hrc_hw_v110_enable(struct hrc_hw_handle *hrc_hdl);
int hrc_hw_v110_disable(struct hrc_hw_handle *hrc_hdl);
int hrc_hw_v110_reset(struct hrc_hw_handle *hrc_hdl);
int hrc_hw_v110_commit(struct hrc_hw_handle *hrc_hdl);
int hrc_hw_v110_get_irq_state(struct hrc_hw_handle *hrc_hdl, u32 *state);
int hrc_hw_v110_clr_irq_state(struct hrc_hw_handle *hrc_hdl, u32 state);
int hrc_hw_v110_config_csc(struct hrc_hw_handle *hrc_hdl,
			   enum hrc_color_space in_cs,
			   enum hrc_quantization in_quan,
			   enum hrc_color_space out_cs,
			   enum hrc_quantization out_quan);
int hrc_hw_v110_config_param(struct hrc_hw_handle *hrc_hdl,
			     struct hrc_input_param input,
			     struct hrc_output_param output);
int hrc_hw_v110_refresh_output_address(struct hrc_hw_handle *hrc_hdl,
				       struct hrc_output_param output);
int hrc_hw_v110_dump(struct hrc_hw_handle *hrc_hdl, char *buf, int n);
bool hrc_hw_v110_check_size(struct hrc_hw_handle *hrc_hdl, u32 input_width, u32 input_height,
			    u32 output_width, u32 output_height);

#endif  /* _SUNXI_HRC_HARDWARE_V110_H_ */
