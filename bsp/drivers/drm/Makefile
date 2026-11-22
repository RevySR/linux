# SPDX-License-Identifier: GPL-2.0-only
ccflags-y += -I$(srctree)/$(obj)/sunxi_device/hardware/
ccflags-y += -I$(srctree)/$(obj)/sunxi_device/hardware/hdcp/dptx/
ccflags-y += -I$(srctree)/$(obj)/sunxi_device/hardware/lowlevel_lcd/
ccflags-y += -I$(srctree)/$(obj)/sunxi_device/hardware/lowlevel_tcon/
ccflags-y += -I$(srctree)/$(obj)/phy/

# base
sunxidrm-y += sunxi_drm_drv.o sunxi_drm_crtc.o sunxi_drm_intf.o sunxi_drm_notify.o
sunxidrm-y += sunxi_drm_gem.o
sunxidrm-y += sunxi_drm_debug.o
sunxidrm-$(CONFIG_AW_DRM_PANIC_PRINTF) += kernel_panic_printf.o

#fbdev
ifdef CONFIG_FB
sunxidrm-y += sunxi_fbdev_core.o
else
sunxidrm-y += sunxi_drmfb_core.o
endif
sunxidrm-y += sunxi_fbdev_platform.o

# de
include $(srctree)/$(obj)/sunxi_device/hardware/lowlevel_de/Makefile
sunxidrm-$(CONFIG_AW_DRM_DE) += $(de_obj) $(de_obj-y)

# tcon
include $(srctree)/$(obj)/sunxi_device/hardware/lowlevel_tcon/Makefile
sunxidrm-$(CONFIG_AW_DRM_TCON) += $(tcon_obj) \
				  sunxi_device/sunxi_tcon.o \
				  sunxi_device/hardware/lowlevel_lcd/tcon_lcd.o
sunxidrm-$(CONFIG_AW_DRM_TCON_TV) += $(tcon_dir)/tcon_tv_reg.o
sunxidrm-$(CONFIG_AW_DRM_TCON_TV_110) += $(tcon_dir)/tcon_tv110_reg.o
sunxidrm-$(CONFIG_AW_DRM_TCON_TV_200) += $(tcon_dir)/tcon_tv200_reg.o

# tcon_top
sunxidrm-$(CONFIG_AW_DRM_TCON_TOP) += sunxi_device/sunxi_tcon_top.o

# dsi
sunxidrm-$(CONFIG_AW_DRM_DSI) += sunxi_drm_dsi.o \
				 sunxi_device/hardware/lowlevel_lcd/dsi_v1.o

# lvds
sunxidrm-$(CONFIG_AW_DRM_LVDS) += sunxi_drm_lvds.o

# rgb
sunxidrm-$(CONFIG_AW_DRM_RGB) += sunxi_drm_rgb.o

# HDMI
sunxidrm-$(CONFIG_AW_DRM_HDMI_TX) += sunxi_drm_hdmi.o
sunxidrm-$(CONFIG_AW_DRM_HDMI_TX) += sunxi_device/sunxi_hdmi.o
sunxidrm-$(CONFIG_AW_DRM_HDMI_TX) += sunxi_device/hardware/lowlevel_hdmi/shdmi_edid.o
## dw-hdmi
include $(srctree)/$(obj)/sunxi_device/hardware/lowlevel_hdmi/dw-hdmi/Makefile
ccflags-$(CONFIG_AW_DRM_HDMI20) += -I$(src)/sunxi_device/hardware/lowlevel_hdmi/dw-hdmi
sunxidrm-$(CONFIG_AW_DRM_HDMI20) += $(obj_dw_hdmi)
## dw-hdmi-qp
include $(srctree)/$(obj)/sunxi_device/hardware/lowlevel_hdmi/dw-hdmi-qp/Makefile
ccflags-$(CONFIG_AW_DRM_HDMI21) += -I$(src)/sunxi_device/hardware/lowlevel_hdmi/dw-hdmi-qp
sunxidrm-$(CONFIG_AW_DRM_HDMI21) += $(obj_dw_hdmi_qp)

# edp
sunxidrm-$(CONFIG_AW_DRM_EDP) += sunxi_drm_edp.o
sunxidrm-$(CONFIG_AW_DRM_EDP) += sunxi_device/sunxi_edp.o
sunxidrm-$(CONFIG_AW_DRM_DP_HDCP) += sunxi_device/hdcp/dptx/sunxi_dptx_hdcp.o
sunxidrm-$(CONFIG_AW_DRM_DP_HDCP) += sunxi_device/hdcp/dptx/sunxi_dptx_hdcp_bigdigits.o
sunxidrm-$(CONFIG_AW_DRM_DP_HDCP) += sunxi_device/hdcp/dptx/sunxi_dptx_hdcp2x_crypt.o
sunxidrm-$(CONFIG_AW_DRM_INNO_EDP13) += sunxi_device/hardware/lowlevel_edp/inno_edp13/inno_edp13.o
sunxidrm-$(CONFIG_AW_DRM_TRILINEAR_EDP14) += sunxi_device/hardware/lowlevel_edp/trilinear_dp14/trilinear_dp14.o

#tve
sunxidrm-$(CONFIG_AW_DRM_TVE) += sunxi_drm_tve.o
sunxidrm-$(CONFIG_AW_DRM_TVE) += sunxi_device/hardware/lowlevel_tv/tve_base.o

# bridge
sunxidrm-$(CONFIG_AW_DRM_BRIDGE) += bridge/sunxi_bridge.o
sunxidrm-$(CONFIG_AW_DRM_BRIDGE_LT8711) += bridge/lt8711.o
sunxidrm-$(CONFIG_AW_DRM_BRIDGE_GM7123) += bridge/gm7123.o
sunxidrm-$(CONFIG_SUNXI_SIMPLE_DRM_BRIDGE) += bridge/sunxi_simple_drm_bridge.o

# phy
obj-$(CONFIG_AW_DRM_PHY) += phy/

# panel
obj-y += panel/

# tracepoints
# define_trace.h needs to know how to find our header
CFLAGS_sunxi_drm_trace.o := -I$(src)
sunxidrm-y += sunxi_drm_trace.o

# rpmsg
sunxidrm-$(CONFIG_AW_DRM_RPMSG) += sunxi_drm_rpmsg.o

obj-$(CONFIG_AW_DRM)        += sunxidrm.o
