/* SPDX-License-Identifier: GPL-2.0-or-later WITH Linux-syscall-note */

#ifndef __SUNXI_NNA_H
#define __SUNXI_NNA_H

#include <linux/ioctl.h>

#define NNA_CMD_IRQ_WAIT		_IOW('A', 0x0, unsigned int)

#define NNA_CMD_GET_FREQ		_IO('A', 0x10)
#define NNA_CMD_RESET_NNA		_IO('A', 0x11)
#define NNA_CMD_GET_LOCK		_IO('A', 0x12)
#define NNA_CMD_RELEASE_LOCK	_IO('A', 0x13)

#define NNA_CMD_MAP_DMA_FD		_IOWR('A', 0x20, struct nna_dma_buf_param)
#define NNA_CMD_UNMAP_DMA_FD	_IOW('A', 0x21, struct nna_dma_buf_param)
#define NNA_CMD_DMA_SYNC		_IOW('A', 0x22, struct nna_dma_sync_param)
#define NNA_CMD_READL			_IOW('A', 0x23, unsigned int)
#define NNA_CMD_WRITEL			_IOW('A', 0x24, struct nna_dma_writel)

struct nna_dma_buf_param {
	int fd;
	unsigned long phy_addr;
};

struct nna_dma_writel {
	unsigned int reg;
	unsigned int val;
};

struct nna_dma_sync_param {
	unsigned long phy_addr;
	unsigned int size;
	unsigned int dir;	/* 0: dev->cpu, 1: cpu->dev */
};

unsigned long nna_clk_get_freq(void);

int nna_clk_set_freq(unsigned long reg);

#endif /* __SUNXI_NNA_H */
