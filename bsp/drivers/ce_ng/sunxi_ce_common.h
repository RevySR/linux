/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2025 Allwinner Technology Co.,Ltd. All rights reserved. */

#ifndef _SUNXI_CE_COMMON_H_
#define _SUNXI_CE_COMMON_H_

#include <sunxi-log.h>
#include <linux/cdev.h>
#include <linux/scatterlist.h>
#include <linux/platform_device.h>
#include <linux/of.h>
#include <linux/of_irq.h>
#include <linux/of_address.h>
#include <linux/interrupt.h>
#include <linux/errno.h>
#include <linux/reset.h>
#include <linux/clk.h>
#include <crypto/aes.h>
#include <linux/dma-mapping.h>
#include <linux/miscdevice.h>
#include <uapi/security/sunxi-ce-ng.h>

extern struct sunxi_ce_chip *sunxi_ce_chip;

#define SUNXI_CE_NG_DEV_NAME		"ce"

#define SUNXI_CE_CHAN_PENDING			0x3
#define SUNXI_CE_FLOW_AVAILABLE			0
#define SUNXI_CE_FLOW_UNAVAILABLE		1

/* channel */
#define SUNXI_CE_CHAN_NUM			4

#define HASH_BLOCK_SIZE			64

enum sunxi_algo_type {
	SYMM_ALGO,
	HASH_ALGO,
	RSA_ALGO,
	ECC_ALGO,
	RNG_ALGO,
};

struct sunxi_ce_symm {
	struct sunxi_ce_symm_usr_ctx *usr_ctx;
	dma_addr_t src_phy;
	dma_addr_t dst_phy;
	dma_addr_t iv_phy;
	dma_addr_t key_phy;
	struct sunxi_ce_task *task;
};

struct sunxi_ce_rsa {
	struct sunxi_ce_rsa_usr_ctx *usr_ctx;
	dma_addr_t sign_phy;
	dma_addr_t dst_phy;
	dma_addr_t pkey_phy;
	struct sunxi_ce_task *task;
};

struct sunxi_ce_ecc {
	struct sunxi_ce_ecc_usr_ctx *usr_ctx;
	dma_addr_t sign_phy;
	dma_addr_t dst_phy;
	dma_addr_t pkey_phy;
	dma_addr_t iv_phy;
	struct sunxi_ce_task *task;
};

struct sunxi_ce_hash {
	struct sunxi_ce_hash_usr_ctx *usr_ctx;
	dma_addr_t src_phy;
	dma_addr_t dst_phy;
	dma_addr_t key_phy;
	struct sunxi_ce_hash_task *task;
};

struct sunxi_ce_rng {
	struct sunxi_ce_rng_usr_ctx *usr_ctx;
	dma_addr_t dst_phy;
	dma_addr_t key_phy;
	struct sunxi_ce_hash_task *task;
};

struct sunxi_ce_job {
	enum sunxi_algo_type type;
	union {
		struct sunxi_ce_symm *symm;
		struct sunxi_ce_rsa  *rsa;
		struct sunxi_ce_ecc  *ecc;
		struct sunxi_ce_hash *hash;
		struct sunxi_ce_rng  *rng;
	} ctx;
};

struct sunxi_ce_channel{
	struct completion done;
	u32 used;
	u32 buf_pendding;
};

struct sunxi_ce_hw_data {
	u32 huk_bak_mask;
	u32 lpc_reg_offset;
	u32 low_power_mask;
	u32 xts_mode_offset;
};

struct sunxi_ce_chip {
	struct platform_device *pdev;
	struct device *dev;
	void __iomem *base_addr;

	struct sunxi_ce_hw_data *data;

	struct clk *mod_clk;
	struct clk *sys_clk;
	struct clk *src_clk;
	struct clk *bus_clk;
	struct clk *mbus_clk;
	struct reset_control *reset;

	struct sunxi_ce_channel channel[SUNXI_CE_CHAN_NUM];
	spinlock_t lock;
	u32 irq;

	u32 flag;  /* usage status of the device */

	struct dma_pool	*task_pool;

	struct miscdevice miscdev;

	bool low_power_mode;
};

int  sunxi_ce_map_input_buffers(struct sunxi_ce_job *job);
void sunxi_ce_unmap_input_buffers(struct sunxi_ce_job *job);
void sunxi_ce_map_output_buffers(struct sunxi_ce_job *job);
void sunxi_ce_unmap_output_buffers(struct sunxi_ce_job *job);

irqreturn_t sunxi_ce_irq_handler(int irq, void *dev_id);

#endif /* _SUNXI_CE_COMMON_H_ */
