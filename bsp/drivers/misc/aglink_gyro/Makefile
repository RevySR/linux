# SPDX-License-Identifier: GPL-2.0-only
CONFIG_MODULE_NAME_GYRO:=aglink_gyro

EXTRA_CFLAGS += -I$(srctree)/$(src)/include

aglink_gyro_drv-objs := \
	aglink_gyro_hwio.o \
	aglink_take_gyro.o \
	aglink_gyro.o \
	aglink_gyro_osintf.o \
	aglink_gyro_devfs_create.o

aglink_gyro_drv-$(CONFIG_AG_GYRO_DEBUG) += \
	aglink_gyro_debugfs_create.o

aglink_gyro_drv-$(CONFIG_GYRO_LSM6DSOX) += \
	lsm6dsox/lsm6dsox.o \
	lsm6dsox/lsm6dsox_reg.o

aglink_gyro_drv-$(CONFIG_GYRO_SC7U22) += \
	sc7u22/sc7u22.o \
	sc7u22/sc7u22_reg.o

aglink_gyro_drv-$(CONFIG_GYRO_ICM42607) += \
	icm42607/icm42607.o \
	icm42607/icm42607_driver.o \
	icm42607/icm42607_transport.o \
	icm42607/icm42607_ids.o

aglink_gyro_drv-$(CONFIG_GYRO_T3470) += \
	t3470/t3470.o \
	t3470/t3470_driver.o \
	t3470/t3470_transport.o

obj-$(CONFIG_AG_GYRO_USE) += aglink_gyro_drv.o
