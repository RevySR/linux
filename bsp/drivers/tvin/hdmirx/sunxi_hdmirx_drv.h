/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2024 - 2024 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner SoCs hdmirx driver.
 *
 * Copyright (C) 2024 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 */
#ifndef __INCLUDES_H__
#define __INCLUDES_H__
#include <linux/version.h>
#include <linux/of_gpio.h>
#include <media/cec-notifier.h>
#include "core/sunxi_hdmirx_core_port.h"
#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_ARM)
#include "core/sunxi_hdmirx_core_edid.h"
#endif
#include "core/sunxi_hdmirx_core_datapath.h"
#include "core/sunxi_hdmirx_core_display.h"
#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_CEC)
#include "hardware/sunxi_hdmirx_hw_cec.h"
#endif

#define DRIVER_NAME "hdmirxmap"
//#define rst_bus_hdmi
#define HDMIRX_IOC_MAGIC 'H'
#define AW_IOCTL_HDMIRX_NULL _IO(HDMIRX_IOC_MAGIC, 0x0)
#define AW_IOCTL_HDMIRX_SET_SOURCE _IOW(HDMIRX_IOC_MAGIC, 0x01, unsigned int)
#define AW_IOCTL_HDMIRX_SET_HPDTIMEINTERVAL _IOW(HDMIRX_IOC_MAGIC, 0x02, unsigned int)
#define AW_IOCTL_HDMIRX_SET_PORTMAP _IOW(HDMIRX_IOC_MAGIC, 0x03, unsigned int)
#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_ARM)
#define AW_IOCTL_HDMIRX_SET_UPDATEEDID _IOW(HDMIRX_IOC_MAGIC, 0x04, unsigned int)
#endif
#define AW_IOCTL_HDMIRX_SET_ARCENABLE _IOW(HDMIRX_IOC_MAGIC, 0x05, unsigned int)
#define AW_IOCTL_HDMIRX_SET_ARCTXPATH _IOW(HDMIRX_IOC_MAGIC, 0x06, unsigned int)
#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_ARM)
#define AW_IOCTL_HDMIRX_SET_EDIDVERSION _IOW(HDMIRX_IOC_MAGIC, 0x07, unsigned int)
#define AW_IOCTL_HDMIRX_SET_PULLHOTPLUG _IOW(HDMIRX_IOC_MAGIC, 0x08, unsigned int)
#endif
#define AW_IOCTL_HDMIRX_GET_HDMINUM _IOR(HDMIRX_IOC_MAGIC, 0x09, unsigned int)
#define AW_IOCTL_HDMIRX_GET_5V _IOR(HDMIRX_IOC_MAGIC, 0x0a, unsigned int)
#define AW_IOCTL_HDMIRX_HDCP14_RELOADKEY _IOW(HDMIRX_IOC_MAGIC, 0x0b, unsigned int)
#define AW_IOCTL_HDMIRX_GET_TIMING _IOW(HDMIRX_IOC_MAGIC, 0x0c, unsigned int)

enum hpd_status {
	STATUE_CLOSE = 0,
	STATUE_OPEN  = 1,
};

struct hdmirx_reg_t {
	const char *name;
	int start;
	int end;
};
struct file_ops {
	int ioctl_cmd;
};

struct sunxi_hdmirx_mutex_s {
	struct mutex lock_ctrl;
};

struct sunxi_hdmirx_clock_s {
	struct clk  *clk_hdmi_rx_dtl;
	struct clk *clk_bus_tv_msi_lite_ahb;
	struct clk *clk_bus_tvin_sys_ahb;
	struct clk  *clk_hdmi_rx_cb;
	struct clk  *clk_hdmi_cec_clk32k;
	struct clk  *clk_cec_peri_gate;
	struct clk  *clk_hdmi_cec;
	struct clk  *clk_bus_hdmi_rx;
	struct reset_control  *rst_bus_hdmi_rx;
	struct reset_control *rst_bus_tv_msi_lite;
	struct reset_control *rst_bus_tvin;
};

struct sunxi_hdmirx_dts_s {
	int irq_vs;
	int irq_cec;
	int hdmi_num;
};

/**
 * @desc: allwinner hdmirx driver main struct
 */
struct sunxi_hdmirx_driver {
	/* hdmirx devices */
	dev_t          hdmirx_devid;
	struct cdev   *hdmirx_cdev;
	struct class  *hdmirx_class;
	struct device *hdmirx_device;

	struct platform_device  *pdev;
	struct device           *parent_dev;
	struct list_head         devlist;

	/* HDMI RX Controller */
	uintptr_t          reg_base_vs;
#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_ARM)
	/* EDID_TOP */
	uintptr_t          reg_edid_top;
#endif
	/* HDMIRX_TOP */
	uintptr_t          reg_hdmirx_top;

	u8 hdmirx_eanble;

	struct sunxi_hdmirx_dts_s    sunxi_dts;
	struct sunxi_hdmirx_clock_s  sunxi_clock;
	struct sunxi_hdmirx_mutex_s  sunxi_mutex;

	struct task_struct	 *hdmirx_statemachine_task;
	struct task_struct	 *hdmirx_hdcp_task;
	struct task_struct	 *hdmirx_scan_task;

	// HDMI
	struct THDMIRx_Port *pActivePort;
	struct THDMIRx_Port *pPortArray[HDMI_PORT_NUM];
	struct THDMIRx_DataPath *pDataPath;

	// Display
	struct THDMIRx_DisplayModuleCtx *pDisplayModuleCtx;

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_CEC)
	struct platform_device *cec;
	struct cec_notifier    *cec_notifier;
	struct cec_adapter     *adap;
#endif
};

struct sunxi_iomap_driver {
	dev_t devno;
	struct cdev my_cdev;
	struct class *my_class;
	void __iomem *reg_base;
	struct resource reg_res;
};

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_CEC)
struct sunxi_hdmirx_cec {
	struct device *dev;
	struct cec_adapter *adap;
	struct cec_notifier *notify;

	struct cec_msg rx_msg;
	unsigned int tx_status;
	bool tx_done;
	bool rx_done;
	u32 logical_addr;
};

ssize_t _sunxi_hdmirx_cec_dump_info(char *buf);
void _sunxi_hdmirx_cec_msg_debug(int tx_rx, unsigned char *msg, int len);
#if IS_ENABLED(CONFIG_PM_SLEEP)
int aw_hdmirx_cec_suspend(struct device *dev);
int aw_hdmirx_cec_resume(struct device *dev);
#endif

enum {
	AW_HDMI_CEC_STAT_WAKEUP 	= BIT(0),
	AW_HDMI_CEC_STAT_DONE		= BIT(1),
	AW_HDMI_CEC_STAT_EOM		= BIT(2),
	AW_HDMI_CEC_STAT_NACK		= BIT(3),
	AW_HDMI_CEC_STAT_ARBLOST	= BIT(4),
	AW_HDMI_CEC_STAT_ERROR_INIT	= BIT(5),
	AW_HDMI_CEC_STAT_ERROR_FOLL	= BIT(6),
};

enum {
	AW_HDMI_CEC_FRAME_TYPE_RETRY    = 0,
	AW_HDMI_CEC_FRAME_TYPE_NORMAL   = 1,
	AW_HDMI_CEC_FRAME_TYPE_IMMED    = 2,
};
#endif

int sunxi_hdmirx_dts_parse_clk(struct platform_device *pdev);
int sunxi_hdmirx_dts_parse_basic_info(struct platform_device *pdev);
void sunxi_hdmirx_drv_clock_disable(void);
void sunxi_hdmirx_drv_hpd_notify(u32 status);
void _sunxi_hdmirx_drv_write(uintptr_t addr, u32 data);
u32 _sunxi_hdmirx_drv_read(uintptr_t addr);

#endif