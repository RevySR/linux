/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 * Allwinner SoCs hdmi2.1 cec driver.
 *
 * Copyright (C) 2025 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 ******************************************************************************/

#include "shdmi_base.h"
#include "shdmi_edid.h"

#if IS_ENABLED(CONFIG_AW_DRM_HDMI20)
#include "lowlevel_hdmi/dw-hdmi/dw_dev.h"

#endif

#if IS_ENABLED(CONFIG_AW_DRM_HDMI21)
#include "lowlevel_hdmi/dw-hdmi-qp/dwqp_dev.h"

#endif
