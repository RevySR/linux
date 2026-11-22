/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 * (C) Copyright 2010-2016
 * Allwinner Technology Co., Ltd. <www.allwinnertech.com>
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License as
 * published by the Free Software Foundation; either version 2 of
 * the License, or (at your option) any later version.
 *
 */
#ifndef _DVB_DRV_SUNXI_H_
#define _DVB_DRV_SUNXI_H_
#include<linux/ioctl.h>
/*****************************************************************************/
/* define iocltl command */
#define PID_MAX             (1 << 16)
#define TSF_INTR_THRESHOLD  (1)     /* defines when to interrupt */

struct tsc_ionbuf_param {
	int fd;
	u32 ion_phyaddr;
};

struct ion_buffer_param {
	u32 size;
	u32 ion_phyaddr;
};

struct tsc_version {
	u32 version_major;
	u32 version_minor;
};

enum ts_mod {
	spi_mode = 0,
	ssi_mode
};

enum ts_source {
	tsg = 0,
	port
};

struct tsc_source {
	enum ts_source source;
	u32 tsf_num;
};

struct buffer_status {
	u32 chan_id;
	u32 write_addr;
	u32 read_addr;
};

struct buffer_range {
	u32 start;
	u32 end;
};

struct chan_param {
	u32 port_index;
	u32 chan_id;
	u32 chan_pid;
	u32 buf_phy;
	u32 buf_size;
	u32 dma_inter_en;
	u32 pes_en;
};

#define TSCDEV_IOC_MAGIC            't'
#define TSCDEV_ENABLE_INT           _IO(TSCDEV_IOC_MAGIC,   0)
#define TSCDEV_DISABLE_INT          _IO(TSCDEV_IOC_MAGIC,   1)
#define TSCDEV_GET_PHYSICS          _IO(TSCDEV_IOC_MAGIC,   2)
#define TSCDEV_RELEASE_SEM          _IO(TSCDEV_IOC_MAGIC,   3)
#define TSCDEV_WAIT_INT             _IOR(TSCDEV_IOC_MAGIC,  4,  unsigned long)
#define TSCDEV_ENABLE_CLK           _IOW(TSCDEV_IOC_MAGIC,  5,  unsigned long)
#define TSCDEV_DISABLE_CLK          _IOW(TSCDEV_IOC_MAGIC,  6,  unsigned long)
#define TSCDEV_PUT_CLK              _IOW(TSCDEV_IOC_MAGIC,  7,  unsigned long)
#define TSCDEV_SET_CLK_FREQ         _IOW(TSCDEV_IOC_MAGIC,  8,  unsigned long)
#define TSCDEV_GET_CLK              _IOWR(TSCDEV_IOC_MAGIC, 9,  unsigned long)
#define TSCDEV_GET_CLK_FREQ         _IOWR(TSCDEV_IOC_MAGIC, 10, unsigned long)
#define TSCDEV_SET_SRC_CLK_FREQ     _IOWR(TSCDEV_IOC_MAGIC, 11, unsigned long)
#define TSCDEV_FOR_TEST             _IO(TSCDEV_IOC_MAGIC,   12)
#define TSCDEV_GET_IONPHYADDR       _IOR(TSCDEV_IOC_MAGIC,  13, struct tsc_ionbuf_param)
#define TSCDEV_RELEASE_IONPHYADDR   _IOW(TSCDEV_IOC_MAGIC,  14, unsigned long)
#define TSCDEV_GET_IP_VERSION       _IOWR(TSCDEV_IOC_MAGIC, 15, struct tsc_version)
#define TSCDEV_SET_TS_MODE          _IOW(TSCDEV_IOC_MAGIC, 16, unsigned int)
#define TSCDEV_SET_INPUT_SOURCE     _IOW(TSCDEV_IOC_MAGIC, 17, struct tsc_source)
#define TSCDEV_START_TSG            _IO(TSCDEV_IOC_MAGIC, 18)
#define TSCDEV_SET_TSG_BUFFER       _IOWR(TSCDEV_IOC_MAGIC, 19, struct ion_buffer_param)
#define TSCDEV_RESET_TSF            _IO(TSCDEV_IOC_MAGIC, 20)
#define TSCDEV_SET_TSF_BUFFER       _IOWR(TSCDEV_IOC_MAGIC, 21, struct ion_buffer_param)
#define TSCDEV_GET_BUFFER_STATUS    _IOWR(TSCDEV_IOC_MAGIC, 22, struct buffer_status)
#define TSCDEV_SET_READ_PTR         _IOWR(TSCDEV_IOC_MAGIC, 23, struct buffer_status)
#define TSCDEV_SYNC_BUFFER          _IOWR(TSCDEV_IOC_MAGIC, 24, struct buffer_range)
#define TSCDEV_CONFIG_CHANNEL       _IOWR(TSCDEV_IOC_MAGIC, 25, struct chan_param)
#define TSCDEV_INIT_TSG            _IO(TSCDEV_IOC_MAGIC, 26)
#define TSCDEV_STOP_TSG            _IO(TSCDEV_IOC_MAGIC, 27)
#define TSCDEV_CLOSE_CHANNEL       _IOWR(TSCDEV_IOC_MAGIC, 28, struct chan_param)
#define TSCDEV_GETENDSTS_TSG       _IOR(TSCDEV_IOC_MAGIC, 29, unsigned int)
#define TSCDEV_IOC_MAXNR            (50)

#endif
