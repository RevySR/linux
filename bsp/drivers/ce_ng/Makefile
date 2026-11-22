# SPDX-License-Identifier: GPL-2.0
#
# Makefile for the ce drivers.
#

obj-$(CONFIG_AW_CE_NG) += sunxi_ce_main.o sunxi_ce_hw.o sunxi_ce_common.o

ifdef CONFIG_AW_CE_NG_SOCKET
obj-$(CONFIG_AW_CE_NG) += socket/sunxi_ce_socket.o
endif

ifdef CONFIG_AW_CE_NG_CDEV
obj-$(CONFIG_AW_CE_NG) += cdev/sunxi_ce_cdev.o
endif

# ifndef CONFIG_AW_CE_NG_SOCKET
# ifndef CONFIG_AW_CE_NG_CDEV
#     $(error Neither CONFIG_AW_CE_NG_SOCKET nor CONFIG_AW_CE_NG_CDEV is enabled)
# endif

#ccflags-y += -DDEBUG
