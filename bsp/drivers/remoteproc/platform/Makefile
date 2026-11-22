# SPDX-License-Identifier: GPL-2.0
#
# Makefile for the remoteproc platform drivers.
#

mkfile_path := $(abspath $(lastword $(MAKEFILE_LIST)))
mkfile_dir := $(dir $(mkfile_path))

ccflags-y += -I $(mkfile_dir)/../

# E906
obj-$(CONFIG_AW_REMOTEPROC_E906_BOOT) += sunxi_rproc_e906_boot.o

# C906
obj-$(CONFIG_AW_REMOTEPROC_C906_BOOT) += sunxi_rproc_c906_boot.o

# E907
obj-$(CONFIG_AW_REMOTEPROC_E907_BOOT) += sunxi_remoteproc_e907_boot.o
sunxi_remoteproc_e907_boot-y += sunxi_rproc_e907_boot.o
sunxi_remoteproc_e907_boot-$(CONFIG_ARCH_SUN55IW6) += rproc_e907/rproc_e907-sun55iw6.o
sunxi_remoteproc_e907_boot-$(CONFIG_ARCH_SUN8IW21) += rproc_e907/rproc_e907-sun8iw21.o
sunxi_remoteproc_e907_boot-$(CONFIG_ARCH_SUN300IW1) += rproc_e907/rproc_e907-sun300iw1.o
sunxi_remoteproc_e907_boot-$(CONFIG_ARCH_SUN252IW1) += rproc_e907/rproc_e907-sun252i.o
sunxi_remoteproc_e907_boot-$(CONFIG_ARCH_SUN8IW22) += rproc_e907/rproc_e907-sun8iw22.o

# HIFI4
obj-$(CONFIG_AW_REMOTEPROC_HIFI4_BOOT) += sunxi_rproc_hifi4_boot.o

# ARM
obj-$(CONFIG_AW_REMOTEPROC_ARM_BOOT) += sunxi_rproc_arm_boot.o
