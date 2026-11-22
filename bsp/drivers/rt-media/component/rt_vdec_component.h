/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
#ifndef _RT_VDEC_COMPONENT_H_
#define _RT_VDEC_COMPONENT_H_

#include <linux/module.h>
#include <linux/types.h>
#include <linux/mutex.h>

#include "rt_common.h"
#if IS_ENABLED(CONFIG_ARCH_SUN252IW1)
#include <uapi/rt-media/sun252iw1/uapi_rt_media.h>
#elif IS_ENABLED(CONFIG_ARCH_SUN300IW1)
#include <uapi/rt-media/sun300iw1/uapi_rt_media.h>
#else
#error arch is not supported by rt_media.
#endif
#include "vdecoder_fast.h"

typedef struct dec_reg_config {
	unsigned int len;
	void __user *reg_conf_data;
} dec_reg_config;

typedef struct vdec_comp_base_config {
	unsigned int src_width;
	unsigned int src_height;
    unsigned int nInputFrameRegBufSize;
    unsigned int nOutputFrameRegBufSize;
} vdec_comp_base_config;

error_type vdec_comp_component_init(PARAM_IN comp_handle component, const rt_media_config_s *pmedia_config);

#endif
