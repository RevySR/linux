# SPDX-License-Identifier: GPL-2.0
#
# Makefile for the remoteproc drivers.
#
ccflags-y += -I $(srctree)/drivers/remoteproc
ccflags-y += -I $(srctree)/drivers/remoteproc/subdev
ccflags-y += -I $(srctree)/drivers/remoteproc/platform

# RPROC BOIT Platform
obj-y += platform/

# RPROC
obj-$(CONFIG_AW_REMOTEPROC)		+= sunxi_remoteproc.o
sunxi_remoteproc-y			+= sunxi_rproc.o
sunxi_remoteproc-y			+= sunxi_rproc_boot.o
sunxi_remoteproc-y			+= sunxi_rproc_standby.o
sunxi_remoteproc-y			+= sunxi_rproc_common_boot.o
sunxi_remoteproc-y			+= sunxi_rproc_firmware.o
sunxi_remoteproc-y			+= sunxi_rproc_load_partition.o

# Components
obj-$(CONFIG_AW_RPROC_ENHANCED_TRACE) += sunxi_rproc_trace.o
obj-$(CONFIG_SUNXI_RPROC_SHARE_IRQ)	+= sunxi_share_interrupt/sunxi_share_interrupt.o
obj-$(CONFIG_AW_RPROC_SUBDEV_WDT)	+= subdev/sunxi_rproc_wdt.o
obj-$(CONFIG_AW_RPROC_SUBDEV_WDT)	+= subdev/sunxi_rproc_wdt_dev.o
obj-$(CONFIG_AW_RPROC_SUBDEV_RSC_HELPER) += subdev/sunxi_rproc_rsc_helper.o
obj-$(CONFIG_AW_RPROC_SUBDEV_STANDBY) += subdev/sunxi_rproc_standby_mgr.o
obj-$(CONFIG_AW_RPROC_SUBDEV_ECC) += subdev/sunxi_rproc_ecc_dev.o
obj-$(CONFIG_AW_RPROC_USER_RESOURCE)	+= subdev/sunxi_rproc_user_resource.o
obj-$(CONFIG_AW_RPROC_SUBDEV_PERI_RST)	+= subdev/sunxi_rproc_peri_reset.o
obj-$(CONFIG_AW_RPROC_SUBDEV_BOOT_REASON) += subdev/sunxi_boot_reason.o
obj-$(CONFIG_AW_RPROC_SUBDEV_BOOT_REASON) += subdev/sunxi_rproc_boot_reason_dev.o
obj-$(CONFIG_AW_RPROC_SUBDEV)	+= sunxi_rproc_subdev.o
obj-$(CONFIG_AW_RPROC_TRACE_EVENT_PARSER) += trace_event/
