# SPDX-License-Identifier: GPL-2.0-or-later

obj-$(CONFIG_AW_HRC) += hrc.o

ccflags-y += -DDYNAMIC_DEBUG_MODULE -I. -Wall -Werror
hrc-y := sunxi_hrc.o

ccflags-y += -I$(srctree)/$(obj)/hardware/
hrc-y += hardware/sunxi_hrc_hardware.o
hrc-y += hardware/sunxi_hrc_platform.o

ccflags-y += -I$(srctree)/$(obj)/hardware/hrc110/
hrc-y += hardware/hrc110/sunxi_hrc_hardware_v110.o
ccflags-y += -I$(srctree)/$(obj)/hardware/hrc120/
hrc-y += hardware/hrc120/sunxi_hrc_hardware_v120.o
