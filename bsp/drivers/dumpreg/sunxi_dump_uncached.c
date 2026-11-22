/* SPDX-License-Identifier: GPL-2.0 */
/* Copyright(c) 2025 - 2028 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Dump uncached memory sysfs driver of Allwinner SoC
 *
 * Copyright (c) 2025, maguojun <maguojun@allwinnertech.com>
 *
 */

#include <linux/delay.h>
#include <linux/dma-mapping.h>
#include <linux/dmaengine.h>
#include <linux/slab.h>
#include <linux/wait.h>
#include <linux/io.h>
#include <sunxi-log.h>
#include <sunxi-dump.h>

#define WORD_BYTE	4
#define XFER_TIMEOUT	3000 /* DMA transmission timeout time (milliseconds) */
#define MAX_DUMP_SIZE	256

struct dma_transfer_ctx {
	struct completion done;		/* transmission completion signal */
	bool success;			/* transmission status */
};

static void dma_callback(void *arg)
{
	struct dma_transfer_ctx *ctx = arg;

	ctx->success = true;
	complete(&ctx->done);

	sunxi_debug(NULL, "DMA interrupt trigger\n");
}

static void sunxi_print_data_dump(char *data_buf, unsigned long phys_addr, unsigned int len)
{
	size_t word_count;
	size_t i, j;
	char line_buf[MAX_DUMP_SIZE];
	int pos;
	size_t items_in_line;
	unsigned long line_addr;
	u32 *u32_ptr = (u32 *)data_buf;

	if (len > MAX_DUMP_SIZE) {
		sunxi_warn(NULL, "Truncating dump from %u to %u bytes\n", len, MAX_DUMP_SIZE);
		len = MAX_DUMP_SIZE;
	}

	word_count = len / sizeof(u32);

	for (i = 0; i < word_count; i += WORD_BYTE) {
		line_addr = phys_addr + i * sizeof(u32);

		items_in_line = (word_count - i > (size_t)WORD_BYTE) ? (size_t)WORD_BYTE : (word_count - i);

		pos = snprintf(line_buf, sizeof(line_buf), "0x%08lx:", line_addr);

		for (j = 0; j < items_in_line; j++) {
			pos += snprintf(line_buf + pos, sizeof(line_buf) - pos,
					" 0x%08x", u32_ptr[i + j]);
		}

		if (pos >= sizeof(line_buf) - 1)
			break;

		printk("%s\n", line_buf);
	}
}

static void sunxi_print_and_compare_data(void *cached_ptr, void *uncached_ptr,
					unsigned long paddr, size_t size)
{
	printk("cached:");
	sunxi_print_data_dump(cached_ptr, paddr, size);
	printk("uncached:");
	sunxi_print_data_dump(uncached_ptr, paddr, size);

	if (memcmp(cached_ptr, uncached_ptr, size) == 0)
		printk("Final result: [CONSISTENT]\n");
	else
		printk("Final result: [INCONSISTENT]\n");
}

static struct dma_chan *sunxi_request_dma_channel(void)
{
	struct dma_chan *chan = NULL;

	dma_cap_mask_t mask;
	dma_cap_zero(mask);
	dma_cap_set(DMA_MEMCPY, mask);

	chan = dma_request_channel(mask, NULL, NULL);

	/*
	 * For Xuantie RV platforms, this parameter is true by default,
	 * which will cause the requested memory attribute to be cache.
	 */
#if IS_ENABLED(CONFIG_RISCV)
	chan->dev->device.dma_coherent = false;
#endif

	return chan;
}

static void *sunxi_alloc_dma_buffer(struct dma_chan *chan, size_t size, dma_addr_t *dma_handle)
{
	return dma_alloc_coherent(chan->device->dev, size, dma_handle, GFP_KERNEL);
}

static int sunxi_prepare_and_submit_transfer(struct dma_chan *chan, dma_addr_t dst_dma,
			dma_addr_t src_phys, size_t len, struct dma_transfer_ctx *ctx)
{
	struct dma_async_tx_descriptor *tx;
	dma_cookie_t cookie;

	sunxi_debug(NULL, "Preparing DMA transfer: dst=0x%pad, src=0x%pad, len=%zu\n",
				&dst_dma, &src_phys, len);

	tx = chan->device->device_prep_dma_memcpy(chan, dst_dma, src_phys, len,
						DMA_CTRL_ACK | DMA_PREP_INTERRUPT);
	if (!tx) {
		sunxi_err(NULL, "%s(): Failed to prepare DMA memcpy\n", __func__);
		return -EIO;
	}

	tx->callback = dma_callback;
	tx->callback_param = ctx;
	cookie = tx->tx_submit(tx);

	if (dma_submit_error(cookie)) {
		sunxi_err(NULL, "%s(): Failed to submit DMA transfer\n", __func__);
		return -EIO;
	}

	dma_async_issue_pending(chan);
	return cookie;
}

static int sunxi_wait_for_dma_completion(struct dma_transfer_ctx *ctx)
{
	unsigned long timeout = msecs_to_jiffies(XFER_TIMEOUT);

	if (!wait_for_completion_timeout(&ctx->done, timeout)) {
		sunxi_err(NULL, "%s(): DMA transfer timed out\n", __func__);
		return -ETIMEDOUT;
	}

	if (!ctx->success) {
		sunxi_err(NULL, "%s(): DMA transfer failed\n", __func__);
		return -EIO;
	}

	return 0;
}

int sunxi_dump_uncached(dma_addr_t src_dma, size_t size)
{
	struct dma_chan *chan = NULL;
	char *dst_buf = NULL;
	dma_addr_t dst_dma;
	int ret = -1;
	dma_cookie_t cookie;
	struct dma_transfer_ctx ctx;
	char *virt_src_addr = NULL;

	init_completion(&ctx.done);
	ctx.success = false;

	chan = sunxi_request_dma_channel();
	if (!chan) {
		sunxi_err(NULL, "%s(): Failed to request DMA channel\n", __func__);
		return -ENODEV;
	}

	dst_buf = sunxi_alloc_dma_buffer(chan, size, &dst_dma);
	if (!dst_buf) {
		sunxi_err(NULL, "%s(): Failed to allocate DMA buffers\n", __func__);
		ret = -ENOMEM;
		goto release_chan;
	}

	cookie = sunxi_prepare_and_submit_transfer(chan, dst_dma, src_dma, size, &ctx);
	if (dma_submit_error(cookie)) {
		sunxi_err(NULL, "%s(): Failed to submit DMA transfer\n", __func__);
		ret = -EIO;
		goto free_dst;
	}

	ret = sunxi_wait_for_dma_completion(&ctx);
	if (ret)
		goto clean_dma;

	virt_src_addr = (char *)phys_to_virt(src_dma); /* FIXME: Only for linear space */
	sunxi_print_and_compare_data(virt_src_addr, dst_buf, src_dma, size);

	ret = 0;

clean_dma:
	dmaengine_terminate_sync(chan);
free_dst:
	if (dst_buf)
		dma_free_coherent(chan->device->dev, size, dst_buf, dst_dma);
release_chan:
	dma_release_channel(chan);

	return ret;
}
