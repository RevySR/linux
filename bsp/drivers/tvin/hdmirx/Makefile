# SPDX-License-Identifier: GPL-2.0-or-later
EXTRA_CFLAGS += -g
obj-$(CONFIG_AW_VIDEO_SUNXI_HDMIRX) += hdmirx.o
ccflags-y := -DDYNAMIC_DEBUG_MODULE

hdmirx-y := sunxi_hdmirx_drv.o
hdmirx-y += core/sunxi_hdmirx_core_display.o
hdmirx-y += core/sunxi_hdmirx_core_datapath.o
hdmirx-y += core/sunxi_hdmirx_core_port.o
hdmirx-y += core/sunxi_hdmirx_core_portctx.o
hdmirx-y += core/sunxi_hdmirx_core_event.o
hdmirx-y += core/sunxi_hdmirx_core_packet.o
hdmirx-y += hdcp14/sunxi_hdmirx_hdcp14.o
hdmirx-y += hardware/sunxi_hdmirx_hw.o
hdmirx-y += hardware/sunxi_hdmirx_hw_video.o
hdmirx-y += hardware/sunxi_hdmirx_hw_audio.o
hdmirx-y += sunxi_hdmirx_system.o

ifeq ($(CONFIG_AW_VIDEO_SUNXI_HDMIRX_ARM),y)
hdmirx-y += core/sunxi_hdmirx_core_edid.o
hdmirx-y += hardware/sunxi_hdmirx_hw_edid.o
endif

ifeq ($(CONFIG_AW_VIDEO_SUNXI_HDMIRX_CEC),y)
hdmirx-y += hardware/sunxi_hdmirx_hw_cec.o
endif

ifeq ($(CONFIG_AW_VIDEO_SUNXI_HDMIRX_HDCP22),y)
hdmirx-y += hdcp22/sunxi_hdmirx_hdcp22.o
hdmirx-y += hdcp22/sunxi_hdmirx_hdcp22_protocol.o
hdmirx-y += hdcp22/sunxi_hdmirx_hdcp22_crypto.o
hdmirx-y += hdcp22/sunxi_hdmirx_hdcp22_bigdigits.o
endif

ifeq ($(CONFIG_AW_VIDEO_SUNXI_HDMIRX_LOG_BUFFER),y)
hdmirx-y += sunxi_hdmirx_log.o
endif

