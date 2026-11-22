/* SPDX-License-Identifier: GPL-2.0-or-later */
#ifndef _RT_MEDIA_H_
#define _RT_MEDIA_H_

typedef struct rt_ve_channel_setting_info {
	unsigned int   src_w;
	unsigned int   src_h;
} rt_ve_channel_setting_info;

#if defined CONFIG_RT_MEDIA_ENABLE_TDM_RAW
#define ENABLE_TDM_RAW 1
#else
#define ENABLE_TDM_RAW 0
#endif

#endif