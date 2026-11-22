/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 * aw_license_auth_light.h
 *
 * Copyright (c) 2025
 * Allwinner Technology Co., Ltd. <www.allwinner.com>
 *
 * aw license auth for drivers
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License as
 * published by the Free Software Foundation; either version 2 of
 * the License, or (at your option) any later version.
 *
 */
#ifndef AW_LICENSE_AUTH_LIGHT_H
#define AW_LICENSE_AUTH_LIGHT_H

#include <linux/types.h>
#if IS_ENABLED(CONFIG_ARCH_SUN252IW1)
#include <uapi/rt-media/sun252iw1/uapi_rt_media.h>
#elif IS_ENABLED(CONFIG_ARCH_SUN300IW1)
#include <uapi/rt-media/sun300iw1/uapi_rt_media.h>
#else
#error arch is not supported by rt_media.
#endif

struct EXIFInfo;

typedef enum {
    AW_RESULT_TYPE_SUCCESS = 0,
    AW_RESULT_TYPE_ERROR = -1,
} AwResultType;

int aw_license_auth_gen_sign(const char *info, uint32_t info_length,
			     char *out_sign, size_t out_sign_buffer_size,
			     size_t *out_size);
int aw_creat_image_sign(EXIFInfo *exif);

#endif /* AW_LICENSE_AUTH_LIGHT_H */
