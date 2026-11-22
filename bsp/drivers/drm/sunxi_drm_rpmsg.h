/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 * Copyright (c) 2007-2025 Allwinnertech Co., Ltd.
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License version 2 as
 * published by the Free Software Foundation.
*/

#ifndef __SUNXI_DRM_RPMSG_H__
#define __SUNXI_DRM_RPMSG_H__

#include <drm/drm_device.h>

#if IS_ENABLED(CONFIG_AW_DRM_RPMSG)

void rpmsg_drm_init(struct drm_device *drm);
void rpmsg_drm_exit(void);
int rpmsg_drm_start_ack(void);
int rpmsg_drm_stop_ack(void);

#else

inline void rpmsg_drm_init(struct drm_device *drm) {};
inline void rpmsg_drm_exit(void) {};
inline int rpmsg_drm_start_ack(void) { return 0; };
inline int rpmsg_drm_stop_ack(void) { return 0; };

#endif /* IS_ENABLED(CONFIG_AW_DRM_RPMSG) */

#endif /* __SUNXI_DRM_RPMSG_H__ */
