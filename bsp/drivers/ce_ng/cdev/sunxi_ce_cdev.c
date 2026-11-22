/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2025 Allwinner Technology Co.,Ltd. All rights reserved. */

#include <linux/fs.h>
#include <linux/dma-mapping.h>
#include <linux/dmapool.h>
#include "sunxi_ce_cdev.h"
#include "sunxi_ce_hw.h"

static atomic_t sunxi_ce_cdev_opened;
DEFINE_MUTEX(ce_lock);

static int sunxi_ce_channel_request(void)
{
	int i;
	unsigned long flags;

	spin_lock_irqsave(&sunxi_ce_chip->lock, flags);
	for (i = 0; i < SUNXI_CE_CHAN_NUM; i++) {
		if (sunxi_ce_chip->channel[i].used == SUNXI_CE_FLOW_AVAILABLE) {
			sunxi_ce_chip->channel[i].used = SUNXI_CE_FLOW_UNAVAILABLE;
			init_completion(&sunxi_ce_chip->channel[i].done);
			sunxi_debug(NULL, "The channel-%d is used.\n", i);
			break;
		}
	}
	sunxi_ce_chip->flag = 1;
	spin_unlock_irqrestore(&sunxi_ce_chip->lock, flags);

	if (i == SUNXI_CE_CHAN_NUM) {
		sunxi_err(NULL, "Failed to get an used flow.\n");
		return -1;
	}

	return i;
}

static void sunxi_ce_channel_free(int id)
{
	unsigned long flags;

	if (id >= 0 && id < SUNXI_CE_CHAN_NUM) {
		spin_lock_irqsave(&sunxi_ce_chip->lock, flags);
		sunxi_ce_chip->channel[id].used = SUNXI_CE_FLOW_AVAILABLE;
		sunxi_ce_chip->channel[id].buf_pendding = 0;
		sunxi_ce_chip->flag = 0;
		sunxi_debug(NULL, "The flow %d is free.\n", id);
		spin_unlock_irqrestore(&sunxi_ce_chip->lock, flags);
	}
}

static int sunxi_ce_symm_ctx_check(struct sunxi_ce_symm_usr_ctx *ctx)
{
	if (!ctx->src_buffer || !ctx->dst_buffer || !ctx->key_buffer) {
		sunxi_err(NULL, "Invalid para: src = 0x%px, dst = 0x%px key = 0x%p\n",
				ctx->src_buffer, ctx->dst_buffer, ctx->key_buffer);
		return -EINVAL;
	}

	if (ctx->iv_length) {
		if (!ctx->iv_buffer) {
			sunxi_err(NULL, "Invalid para: iv_buffer = 0x%px\n", ctx->iv_buffer);
			return -EINVAL;
		}
	}

	sunxi_debug(NULL, "key_length = %d\n", ctx->key_length);
	if (ctx->key_length > AES_MAX_KEY_SIZE) {
		sunxi_err(NULL, "Invalid para: key_length = %d\n", ctx->key_length);
		return -EINVAL;
	} else if (ctx->key_length < AES_MIN_KEY_SIZE) {
		sunxi_err(NULL, "Invalid para: key_length = %d\n", ctx->key_length);
		return -EINVAL;
	}

	return 0;
}

static struct sunxi_ce_task *sunxi_ce_task_alloc(void)
{
	dma_addr_t task_phy_addr;
	struct sunxi_ce_task *task;

	task = dma_pool_zalloc(sunxi_ce_chip->task_pool, GFP_KERNEL, &task_phy_addr);
	if (!task) {
		sunxi_err(NULL, "Failed to alloc for task\n");
		return NULL;
	}

	task->next_virt = NULL;
	task->task_phy_addr = task_phy_addr;
	sunxi_debug(NULL, "task = 0x%px, task_phy = 0x%px\n", task, (void *)task_phy_addr);

	return task;
}

static void sunxi_ce_task_free(struct sunxi_ce_task *task)
{
	sunxi_debug(NULL, "task = 0x%px, task_phy = 0x%px\n",
		    task, (void *)task->task_phy_addr);
	dma_pool_free(sunxi_ce_chip->task_pool, task, task->task_phy_addr);
}

static int sunxi_ce_task_set_from_symm_ctx(struct sunxi_ce_symm *symm)
{
	struct sunxi_ce_symm_usr_ctx *ctx = symm->usr_ctx;

	sunxi_ce_symm_mode_set(symm);
	sunxi_ce_symm_key_set(symm);

	switch (ctx->aes_mode) {
	case CE_SYMM_MODE_CTS:
		sunxi_ce_cts_set_last_package_flag(symm->task);
		break;
	case CE_SYMM_MODE_CFB:
		sunxi_ce_cfb_bitwidth_set(symm->task, ctx->bit_width);
		break;
	case CE_SYMM_MODE_CTR:
		sunxi_ce_ctr_bitwidth_set(symm->task, ctx->bit_width);
		break;
	default:
		break; /* Other modes do not require set */
	}

	sunxi_ce_symm_data_len_set(symm);

	return 0;
}

static int sunxi_ce_symm_data_addr_set(struct sunxi_ce_symm *symm)
{
	struct sunxi_ce_task *task = symm->task;

	sunxi_ce_pa_to_dma_addr(symm->key_phy, task->key_addr);
	if (symm->iv_phy)
		sunxi_ce_pa_to_dma_addr(symm->iv_phy, task->iv_addr);
	sunxi_ce_pa_to_dma_addr(symm->src_phy, task->ce_sg[0].src_addr);
	sunxi_ce_pa_to_dma_addr(symm->dst_phy, task->ce_sg[0].dst_addr);

	return 0;
}

static int sunxi_ce_symm_asym_execute(struct sunxi_ce_task *task, int channel_id, int method, int mode)
{
	int err = 0;

	/* Clear pending status and enable interrupt */
	sunxi_ce_irq_clear(channel_id);
	sunxi_ce_irq_enable(channel_id);

	/* Initialize completion */
	init_completion(&sunxi_ce_chip->channel[channel_id].done);

	/* Submit task to hardware */
	sunxi_ce_ctrl_start(task, method, mode);

	/* Wait for completion */
	err = wait_for_completion_timeout(&sunxi_ce_chip->channel[channel_id].done,
		   msecs_to_jiffies(CE_TIMEOUT_MS));
	if (!err) {
		sunxi_err(NULL, "Crypto operation timeout\n");
		sunxi_ce_dump_reg();
		sunxi_ce_dump_task(task);
		sunxi_ce_reset();
		return -ETIMEDOUT;
	}

	if (sunxi_ce_error_status(channel_id)) {
		sunxi_err(NULL, "Returned error %d\n", sunxi_ce_error_status(channel_id));
		sunxi_ce_reset();
		return -EINVAL;
	}

	return 0;
}

static int sunxi_ce_symm_do_task(struct sunxi_ce_symm *symm)
{
	struct sunxi_ce_job job;
	struct sunxi_ce_symm_usr_ctx *ctx = symm->usr_ctx;
	u32 chan_id = ctx->channel_id;
	int err = 0;

	sunxi_debug(NULL, "Symm method-%u start\n", ctx->method);
	err = sunxi_ce_symm_ctx_check(ctx);
	if (err)
		return err;

	job.type = SYMM_ALGO;
	job.ctx.symm = symm;

	/* Allocate task */
	symm->task = sunxi_ce_task_alloc();
	if (!symm->task)
		return -ENOMEM;
	sunxi_ce_task_set_from_symm_ctx(symm);

	/* Map buffers and flush */
	/* Cache flush should be done after task is allocated and data is ready */
	err = sunxi_ce_map_input_buffers(&job);
	if (err)
		goto err0;
	sunxi_ce_map_output_buffers(&job);

	sunxi_ce_symm_data_addr_set(symm);
	sunxi_ce_dump_task(symm->task);

	err = sunxi_ce_symm_asym_execute(symm->task, chan_id, ctx->method, ctx->aes_mode);
	if (err)
		goto err1;

err1:
	sunxi_ce_irq_disable(chan_id);

	sunxi_ce_unmap_output_buffers(&job);
	sunxi_ce_unmap_input_buffers(&job);

err0:
	sunxi_ce_task_free(symm->task);

	return err;
}

static int sunxi_ce_symm_ctx_setup(struct sunxi_ce_symm_usr_ctx *ctx)
{
	int err = 0;
	void *key_buffer = NULL;
	void *iv_buffer = NULL;
	void *src_buffer = NULL;
	void *dst_buffer = NULL;

	/* Copy key buffer from user space */
	key_buffer = kzalloc(ctx->key_length, GFP_KERNEL);
	if (!key_buffer) {
		sunxi_err(NULL, "Failed to allocate key buffer");
		return -ENOMEM;
	}

	if (copy_from_user(key_buffer, ctx->key_buffer, ctx->key_length)) {
		sunxi_err(NULL, "key_buffer copy_from_user failed");
		err = -EFAULT;
		goto err0;
	}

	ctx->key_buffer = key_buffer;
	key_buffer = NULL;

	/* Copy IV buffer from user space */
	iv_buffer = kzalloc(ctx->iv_length, GFP_KERNEL);
	if (!iv_buffer) {
		sunxi_err(NULL, "Failed to allocate IV buffer");
		err = -ENOMEM;
		goto err1;
	}

	if (copy_from_user(iv_buffer, ctx->iv_buffer, ctx->iv_length)) {
		sunxi_err(NULL, "iv_buffer copy_from_user failed");
		err = -EFAULT;
		goto err2;
	}

	ctx->iv_buffer = iv_buffer;
	iv_buffer = NULL;

	/* Copy source buffer from user space */
	src_buffer = kzalloc(ctx->src_length, GFP_KERNEL);
	if (!src_buffer) {
		sunxi_err(NULL, "Failed to allocate source buffer");
		err = -ENOMEM;
		goto err3;
	}

	if (copy_from_user(src_buffer, ctx->src_buffer, ctx->src_length)) {
		sunxi_err(NULL, "src_buffer copy_from_user failed");
		err = -EFAULT;
		goto err4;
	}

	ctx->src_buffer = src_buffer;
	src_buffer = NULL;

	/* Copy destination buffer from user space */
	dst_buffer = kzalloc(ctx->dst_length, GFP_KERNEL);
	if (!dst_buffer) {
		sunxi_err(NULL, "Failed to allocate destination buffer");
		err = -ENOMEM;
		goto err5;
	}

	if (copy_from_user(dst_buffer, ctx->dst_buffer, ctx->dst_length)) {
		sunxi_err(NULL, "dst_buffer copy_from_user failed");
		err = -EFAULT;
		goto err6;
	}

	ctx->dst_buffer = dst_buffer;
	dst_buffer = NULL;

	return 0;

err6:
	kfree(ctx->dst_buffer);
err5:
	if (ctx->src_buffer)
		ctx->src_buffer = NULL;
err4:
	kfree(ctx->src_buffer);
err3:
	if (ctx->iv_buffer)
		ctx->iv_buffer = NULL;
err2:
	kfree(ctx->iv_buffer);
err1:
	if (ctx->key_buffer)
		ctx->key_buffer = NULL;
err0:
	kfree(key_buffer);
	return err;
}

static void sunxi_ce_symm_ctx_destroy(struct sunxi_ce_symm_usr_ctx *ctx)
{
	/* Free destination buffer */
	if (ctx->dst_buffer) {
		kfree(ctx->dst_buffer);
		ctx->dst_buffer = NULL;
	}
	/* Free source buffer */
	if (ctx->src_buffer) {
		kfree(ctx->src_buffer);
		ctx->src_buffer = NULL;
	}
	/* Free IV buffer */
	if (ctx->iv_buffer) {
		kfree(ctx->iv_buffer);
		ctx->iv_buffer = NULL;
	}
	/* Free key buffer */
	if (ctx->key_buffer) {
		kfree(ctx->key_buffer);
		ctx->key_buffer = NULL;
	}
}

static int sunxi_ce_symm_crypto(unsigned long arg)
{
	struct sunxi_ce_symm *symm;
	struct sunxi_ce_symm_usr_ctx *ctx;
	dma_addr_t usr_dst_buffer;
	int err = 0;

	/* Lock CE device */
	// mutex_lock(&ce_lock);

	symm = kzalloc(sizeof(*symm), GFP_KERNEL);
	if (!symm) {
		sunxi_err(NULL, "Failed to allocate symm context\n");
		return -ENOMEM;
	}

	/* Allocate usr context */
	ctx = kzalloc(sizeof(*ctx), GFP_KERNEL);
	if (!ctx) {
		sunxi_err(NULL, "Failed to allocate context\n");
		goto err0;
	}
	symm->usr_ctx = ctx;

	/* Copy context from user space */
	err = copy_from_user(ctx, (struct sunxi_ce_symm_usr_ctx *)arg,
		   sizeof(*ctx));
	if (err) {
		sunxi_err(NULL, "Failed to copy_from_user\n");
		goto err1;
	}

	if (ctx->ion_flag) {
		sunxi_err(NULL, "Not support use ION\n");
		err = -EINVAL;
		goto err1;
	}

	/* Check parameters */
	if (ctx->channel_id < 0 || ctx->channel_id >= SUNXI_CE_CHAN_NUM) {
		sunxi_err(NULL, "Invalid channel_id\n");
		err = -EINVAL;
		goto err1;
	}

	/* Save user space addresses */
	usr_dst_buffer = (dma_addr_t)(uintptr_t)ctx->dst_buffer;
	sunxi_debug(NULL, "usr_dst_buffer = 0x%llx\n", (unsigned long long)usr_dst_buffer);

	err = sunxi_ce_symm_ctx_setup(ctx);
	if (err) {
		sunxi_err(NULL, "Failed to context setup\n");
		goto err1;
	}

	/* Do crypto operation */
	err = sunxi_ce_symm_do_task(symm);
	if (err) {
		sunxi_err(NULL, "Failed to crypto operation of symm\n");
		goto err2;
	}

	err = copy_to_user((u8 *)(uintptr_t)usr_dst_buffer, ctx->dst_buffer, ctx->dst_length);
	if (err)
		sunxi_err(NULL, "Failed to copy_to_user of dst_buffer\n");

err2:
	sunxi_ce_symm_ctx_destroy(ctx);
err1:
	kfree(ctx);
err0:
	kfree(symm);

	return err;
}

static int sunxi_ce_hash_ctx_setup(struct sunxi_ce_hash_usr_ctx *ctx)
{
	int err = 0;
	void *key_buffer = NULL;
	void *src_buffer = NULL;
	void *dst_buffer = NULL;

	/* Hmac:only hmac need copy key buffer from user space */
	if (ctx->key_length) {
		key_buffer = kzalloc(ctx->key_length, GFP_KERNEL);
		if (!key_buffer) {
			sunxi_err(NULL, "Failed to allocate key buffer");
			return -ENOMEM;
		}

		if (copy_from_user(key_buffer, ctx->key_buffer, ctx->key_length)) {
			sunxi_err(NULL, "key_buffer copy_from_user failed");
			err = -EFAULT;
			goto err0;
		}

		ctx->key_buffer = key_buffer;
		key_buffer = NULL;
	}

	/* Copy source buffer */
	src_buffer = kzalloc(ctx->src_length, GFP_KERNEL);
	if (!src_buffer) {
		sunxi_err(NULL, "Failed to allocate source buffer");
		err = -ENOMEM;
		goto err1;
	}

	if (copy_from_user(src_buffer, ctx->src_buffer, ctx->src_length)) {
		sunxi_err(NULL, "src_buffer copy_from_user failed");
		err = -EFAULT;
		goto err2;
	}

	ctx->src_buffer = src_buffer;
	src_buffer = NULL;

	/* Copy destination buffer */
	dst_buffer = kzalloc(ctx->dst_length, GFP_KERNEL);
	if (!dst_buffer) {
		sunxi_err(NULL, "Failed to allocate destination buffer");
		err = -ENOMEM;
		goto err3;
	}

	if (copy_from_user(dst_buffer, ctx->dst_buffer, ctx->dst_length)) {
		sunxi_err(NULL, "dst_buffer copy_from_user failed");
		err = -EFAULT;
		goto err4;
	}

	ctx->dst_buffer = dst_buffer;
	dst_buffer = NULL;

	return 0;

err4:
	kfree(dst_buffer);
err3:
	if (ctx->src_buffer)
		ctx->src_buffer = NULL;
err2:
	kfree(src_buffer);
err1:
	if (ctx->key_buffer)
		ctx->key_buffer = NULL;
err0:
	kfree(key_buffer);

	return err;
}

static void sunxi_ce_hash_ctx_destroy(struct sunxi_ce_hash_usr_ctx *ctx)
{
	/* Free buffers */
	if (ctx->dst_buffer) {
		kfree(ctx->dst_buffer);
		ctx->dst_buffer = NULL;
	}
	if (ctx->src_buffer) {
		kfree(ctx->src_buffer);
		ctx->src_buffer = NULL;
	}
	if (ctx->key_buffer) {
		kfree(ctx->key_buffer);
		ctx->key_buffer = NULL;
	}
}

static int sunxi_ce_hash_ctx_check(struct sunxi_ce_hash_usr_ctx *ctx)
{
	if (!ctx->src_buffer || !ctx->dst_buffer) {
		sunxi_err(NULL, "Invalid para: src = 0x%px, dst = 0x%px\n",
				ctx->src_buffer, ctx->dst_buffer);
		return -EINVAL;
	}

	if (ctx->key_length) {
		if (!ctx->key_buffer) {
			sunxi_err(NULL, "Invalid para: key_buffer = 0x%px\n", ctx->key_buffer);
			return -EINVAL;
		}

		if (ctx->key_length != HASH_BLOCK_SIZE) {
			sunxi_err(NULL, "Invalid para: key_length = %d\n", ctx->key_length);
			return -EINVAL;
		}
	}

	return 0;
}

static struct sunxi_ce_hash_task *sunxi_ce_hash_rng_task_alloc(void)
{
	dma_addr_t task_phy_addr;
	struct sunxi_ce_hash_task *task;

	task = dma_pool_zalloc(sunxi_ce_chip->task_pool, GFP_KERNEL, &task_phy_addr);
	if (!task) {
		sunxi_err(NULL, "Failed to alloc for task\n");
		return NULL;
	}

	task->next_virt = NULL;
	task->task_phy_addr = task_phy_addr;
	sunxi_debug(NULL, "task = 0x%px, task_phy = 0x%px\n", task, (void *)task_phy_addr);

	return task;
}

static void sunxi_ce_hash_rng_task_free(struct sunxi_ce_hash_task *task)
{
	sunxi_debug(NULL, "task = 0x%px, task_phy = 0x%px\n",
			task, (void *)task->task_phy_addr);
	dma_pool_free(sunxi_ce_chip->task_pool, task, task->task_phy_addr);
}

static int sunxi_ce_task_set_from_hash_ctx(struct sunxi_ce_hash *hash)
{
	sunxi_ce_hash_mode_set(hash);
	sunxi_ce_hash_data_len_set(hash);

	return 0;
}

static int sunxi_ce_hash_data_addr_set(struct sunxi_ce_hash *hash)
{
	struct sunxi_ce_hash_task *task = hash->task;

	if (hash->key_phy)
		sunxi_ce_pa_to_dma_addr(hash->key_phy, task->key_addr);
	sunxi_ce_pa_to_dma_addr(hash->src_phy, task->ce_sg[0].src_addr);
	sunxi_ce_pa_to_dma_addr(hash->dst_phy, task->ce_sg[0].dst_addr);

	return 0;
}

static int sunxi_ce_hash_rng_execute(struct sunxi_ce_hash_task *task, u32 chan_id)
{
	int err = 0;

	/* Clear pending status and enable interrupt */
	sunxi_ce_irq_clear(chan_id);
	sunxi_ce_irq_enable(chan_id);

	/* Initialize completion */
	init_completion(&sunxi_ce_chip->channel[chan_id].done);

	/* Submit task to hardware */
	sunxi_ce_hash_rng_ctrl_start(task);

	/* Wait for completion */
	err = wait_for_completion_timeout(&sunxi_ce_chip->channel[chan_id].done,
	   msecs_to_jiffies(CE_TIMEOUT_MS));
	if (!err) {
		sunxi_err(NULL, "operation timeout");
		sunxi_ce_dump_reg();
		sunxi_ce_dump_hash_rng_task(task);
		sunxi_ce_reset();
		return -ETIMEDOUT;
	}

	if (sunxi_ce_error_status(chan_id)) {
		sunxi_err(NULL, "returned error %d", sunxi_ce_error_status(chan_id));
		sunxi_ce_reset();
		return -EINVAL;
	}

	return 0;
}

static int sunxi_ce_hash_do_task(struct sunxi_ce_hash *hash)
{
	struct sunxi_ce_job job;
	struct sunxi_ce_hash_usr_ctx *ctx = hash->usr_ctx;
	u32 chan_id = ctx->channel_id;
	int err = 0;

	sunxi_debug(NULL, "Hash method-%u start\n", ctx->hash_mode);
	err = sunxi_ce_hash_ctx_check(ctx);
	if (err)
		return err;

	job.type = HASH_ALGO;
	job.ctx.hash = hash;

	/* Allocate task */
	hash->task = sunxi_ce_hash_rng_task_alloc();
	if (!hash->task)
		return -ENOMEM;
	sunxi_ce_task_set_from_hash_ctx(hash);

	/* Map buffers */
	err = sunxi_ce_map_input_buffers(&job);
	if (err)
		goto err0;
	sunxi_ce_map_output_buffers(&job);

	sunxi_ce_hash_data_addr_set(hash);
	sunxi_ce_dump_hash_rng_task(hash->task);

	err = sunxi_ce_hash_rng_execute(hash->task, chan_id);
	if (err)
		goto err1;

err1:
	sunxi_ce_irq_disable(chan_id);

	sunxi_ce_unmap_output_buffers(&job);
	sunxi_ce_unmap_input_buffers(&job);
err0:
	sunxi_ce_hash_rng_task_free(hash->task);

	return err;
}

static int sunxi_ce_hash_crypto(unsigned long arg)
{
	struct sunxi_ce_hash *hash;
	struct sunxi_ce_hash_usr_ctx *ctx;
	dma_addr_t usr_dst_addr;
	int err = 0;

	/* Allocate context */
	hash = kzalloc(sizeof(*hash), GFP_KERNEL);
	if (!hash) {
		sunxi_err(NULL, "Failed to allocate symm context\n");
		return -ENOMEM;
	}

	ctx = kzalloc(sizeof(*ctx), GFP_KERNEL);
	if (!ctx) {
		sunxi_err(NULL, "Failed to allocate context\n");
		goto err0;
	}
	hash->usr_ctx = ctx;

	/* Copy context from user space */
	err = copy_from_user(ctx, (struct sunxi_ce_hash_usr_ctx *)arg, sizeof(*ctx));
	if (err) {
		sunxi_err(NULL, "Failed to copy_from_user\n");
		goto err1;
	}

	if (ctx->ion_flag) {
		sunxi_err(NULL, "Not support use ION\n");
		err = -EINVAL;
		goto err1;
	}

	if (ctx->channel_id < 0 || ctx->channel_id >= SUNXI_CE_CHAN_NUM) {
		sunxi_err(NULL, "Invalid channel_id\n");
		err = -EINVAL;
		goto err1;
	}

	/* Save user space addresses */
	usr_dst_addr = (dma_addr_t)(uintptr_t)ctx->dst_buffer;
	sunxi_debug(NULL, "usr_dst_addr = 0x%llx\n", (unsigned long long)usr_dst_addr);

	err = sunxi_ce_hash_ctx_setup(ctx);
	if (err) {
		sunxi_err(NULL, "Failed to context setup\n");
		goto err1;
	}

	/* Do crypto operation */
	err = sunxi_ce_hash_do_task(hash);
	if (err) {
		sunxi_err(NULL, "Failed to crypto operation of hash\n");
		goto err2;
	}

	err = copy_to_user((u8 *)(uintptr_t)usr_dst_addr, ctx->dst_buffer, ctx->dst_length);
	if (err)
		sunxi_err(NULL, "Failed to copy_to_user of dst_buffer\n");

err2:
	sunxi_ce_hash_ctx_destroy(ctx);
err1:
	kfree(ctx);
err0:
	kfree(hash);

	return err;
}

static int sunxi_ce_rng_ctx_setup(struct sunxi_ce_rng_usr_ctx *ctx)
{
	int err = 0;
	void *key_buffer = NULL;
	void *dst_buffer = NULL;

	/* Copy key buffer from user space if needed */
	if (ctx->key_length) {
		key_buffer = kzalloc(ctx->key_length, GFP_KERNEL);
		if (!key_buffer) {
			sunxi_err(NULL, "Failed to allocate key buffer");
			return -ENOMEM;
		}

		if (copy_from_user(key_buffer, ctx->key_buffer, ctx->key_length)) {
			sunxi_err(NULL, "key_buffer copy_from_user failed");
			err = -EFAULT;
			goto err0;
		}

		ctx->key_buffer = key_buffer;
		key_buffer = NULL;
	}

	/* Copy destination buffer from user space */
	dst_buffer = kzalloc(ctx->dst_length, GFP_KERNEL);
	if (!dst_buffer) {
		sunxi_err(NULL, "Failed to allocate destination buffer");
		err = -ENOMEM;
		goto err1;
	}

	if (copy_from_user(dst_buffer, ctx->dst_buffer, ctx->dst_length)) {
		sunxi_err(NULL, "dst_buffer copy_from_user failed");
		err = -EFAULT;
		goto err2;
	}

	ctx->dst_buffer = dst_buffer;
	dst_buffer = NULL;

	return 0;

err2:
	kfree(dst_buffer);
err1:
	if (ctx->key_buffer)
		ctx->key_buffer = NULL;
err0:
	kfree(key_buffer);

	return err;
}

static void sunxi_ce_rng_ctx_destroy(struct sunxi_ce_rng_usr_ctx *ctx)
{
	/* Free buffers */
	if (ctx->dst_buffer) {
		kfree(ctx->dst_buffer);
		ctx->dst_buffer = NULL;
	}
	if (ctx->key_buffer) {
		kfree(ctx->key_buffer);
		ctx->key_buffer = NULL;
	}
}

static int sunxi_ce_rng_ctx_check(struct sunxi_ce_rng_usr_ctx *ctx)
{
	if (!ctx->dst_buffer) {
		sunxi_err(NULL, "Invalid para: dst_buffer = 0x%px\n", ctx->dst_buffer);
		return -EINVAL;
	}

	if (ctx->key_length > 0) {
		if (!ctx->key_buffer) {
			sunxi_err(NULL, "Invalid para: PRNG mode but key_buffer = 0x%px\n", ctx->key_buffer);
			return -EINVAL;
		}
	}

	return 0;
}

static int sunxi_ce_task_set_from_rng_ctx(struct sunxi_ce_rng *rng)
{
	struct sunxi_ce_rng_usr_ctx *ctx = rng->usr_ctx;

	sunxi_ce_rng_mode_set(rng);

	if (!ctx->trng)
		ctx->key_length = 5 * sizeof(int);

	sunxi_ce_rng_data_len_set(rng);

	return 0;
}

static int sunxi_ce_rng_data_addr_set(struct sunxi_ce_rng *rng)
{
	struct sunxi_ce_hash_task *task = rng->task;

	if (rng->key_phy)
		sunxi_ce_pa_to_dma_addr(rng->key_phy, task->key_addr);
	sunxi_ce_pa_to_dma_addr(rng->dst_phy, task->ce_sg[0].dst_addr);

	return 0;
}

static int sunxi_ce_rng_do_task(struct sunxi_ce_rng *rng)
{
	struct sunxi_ce_job job;
	struct sunxi_ce_rng_usr_ctx *ctx = rng->usr_ctx;
	u32 chan_id = ctx->channel_id;
	int err = 0;

	sunxi_debug(NULL, "RNG method-%s start\n", ctx->trng ? "TRNG" : "PRNG");
	err = sunxi_ce_rng_ctx_check(ctx);
	if (err)
		return err;

	job.type = RNG_ALGO;
	job.ctx.rng = rng;

	/* Allocate task */
	rng->task = sunxi_ce_hash_rng_task_alloc();
	if (!rng->task)
		return -ENOMEM;
	sunxi_ce_task_set_from_rng_ctx(rng);

	/* Map buffers */
	err = sunxi_ce_map_input_buffers(&job);
	if (err)
		goto err0;
	sunxi_ce_map_output_buffers(&job);

	sunxi_ce_rng_data_addr_set(rng);
	sunxi_ce_dump_hash_rng_task(rng->task);

	err = sunxi_ce_hash_rng_execute(rng->task, chan_id);
	if (err)
		goto err1;

err1:
	sunxi_ce_irq_disable(chan_id);

	sunxi_ce_unmap_output_buffers(&job);
	sunxi_ce_unmap_input_buffers(&job);
err0:
	sunxi_ce_hash_rng_task_free(rng->task);

	return err;
}

static int sunxi_ce_rng_crypto(unsigned long arg)
{
	struct sunxi_ce_rng *rng;
	struct sunxi_ce_rng_usr_ctx *ctx;
	dma_addr_t usr_dst_addr;
	int err = 0;

	/* Allocate context */
	rng = kzalloc(sizeof(*rng), GFP_KERNEL);
	if (!rng) {
		sunxi_err(NULL, "Failed to allocate rng context");
		return -ENOMEM;
	}

	ctx = kzalloc(sizeof(*ctx), GFP_KERNEL);
	if (!ctx) {
		sunxi_err(NULL, "Failed to allocate context\n");
		goto err0;
	}
	rng->usr_ctx = ctx;

	/* Copy context from user space */
	err = copy_from_user(ctx, (struct sunxi_ce_rng_usr_ctx *)arg, sizeof(*ctx));
	if (err) {
		sunxi_err(NULL, "Failed to copy_from_user\n");
		goto err1;
	}

	if (ctx->channel_id < 0 || ctx->channel_id >= SUNXI_CE_CHAN_NUM) {
		sunxi_err(NULL, "Invalid channel_id");
		err = -EINVAL;
		goto err1;
	}

	/* Save user space destination address */
	usr_dst_addr = (dma_addr_t)(uintptr_t)ctx->dst_buffer;
	sunxi_debug(NULL, "RNG usr_dst_addr = 0x%llx\n", (unsigned long long)usr_dst_addr);

	/* Setup context - copy buffers from user space */
	err = sunxi_ce_rng_ctx_setup(ctx);
	if (err) {
		sunxi_err(NULL, "Failed to context setup\n");
		goto err1;
	}

	/* Do RNG crypto operation using unified task execution */
	err = sunxi_ce_rng_do_task(rng);
	if (err) {
		sunxi_err(NULL, "Failed to crypto operation of rng\n");
		goto err2;
	}

	err = copy_to_user((u8 *)(uintptr_t)usr_dst_addr, ctx->dst_buffer, ctx->dst_length);
	if (err)
		sunxi_err(NULL, "Failed to copy_to_user of dst_buffer\n");

err2:
	sunxi_ce_rng_ctx_destroy(ctx);
err1:
	kfree(ctx);
err0:
	kfree(rng);

	return err;
}

static int sunxi_ce_rsa_ctx_check(struct sunxi_ce_rsa_usr_ctx *ctx)
{
	if (!ctx->sign_buffer || !ctx->dst_buffer || !ctx->pkey_buffer) {
		sunxi_err(NULL, "Invalid para: sign(src) = 0x%px, dst = 0x%px key = 0x%p\n",
				ctx->sign_buffer, ctx->dst_buffer, ctx->pkey_buffer);
		return -EINVAL;
	}

	if ((!ctx->sign_length) || (!ctx->pkey_length)) {
		sunxi_err(NULL, "Invalid len: sign = 0x%x, pkey = 0x%x\n",
			ctx->sign_length, ctx->pkey_length);
		return -EINVAL;
	}

	if (ctx->dir == CE_AYSM_DIR_SIGN) {
		sunxi_err(NULL, "Rsa not support sign\n");
		return -EINVAL;
	}

	return 0;
}

static int sunxi_ce_task_set_from_rsa_ctx(struct sunxi_ce_rsa *rsa)
{
	struct sunxi_ce_rsa_usr_ctx *ctx = rsa->usr_ctx;

	sunxi_ce_rsa_mode_set(rsa);
	sunxi_ce_asym_width_set(rsa->task, ctx->rsa_width);

	sunxi_ce_rsa_data_len_set(rsa);

	return 0;
}

static int sunxi_ce_rsa_data_addr_set(struct sunxi_ce_rsa *rsa)
{
	struct sunxi_ce_task *task = rsa->task;

	sunxi_ce_pa_to_dma_addr(rsa->pkey_phy, task->ce_sg[0].src_addr);
	sunxi_ce_pa_to_dma_addr(rsa->sign_phy, task->ce_sg[1].src_addr);
	sunxi_ce_pa_to_dma_addr(rsa->dst_phy, task->ce_sg[0].dst_addr);

	return 0;
}

static int sunxi_ce_rsa_ctx_setup(struct sunxi_ce_rsa_usr_ctx *ctx)
{
	int err = 0;
	void *pkey_buffer = NULL;
	void *sign_buffer = NULL;
	void *dst_buffer = NULL;

	/* Copy key buffer from user space */
	pkey_buffer = kzalloc(ctx->pkey_length, GFP_KERNEL);
	if (!pkey_buffer) {
		sunxi_err(NULL, "Failed to allocate key buffer\n");
		return -ENOMEM;
	}

	if (copy_from_user(pkey_buffer, ctx->pkey_buffer, ctx->pkey_length)) {
		sunxi_err(NULL, "key_buffer copy_from_user failed\n");
		err = -EFAULT;
		goto err0;
	}

	ctx->pkey_buffer = pkey_buffer;
	pkey_buffer = NULL;

	/* Copy source buffer from user space */
	sign_buffer = kzalloc(ctx->sign_length, GFP_KERNEL);
	if (!sign_buffer) {
		sunxi_err(NULL, "Failed to allocate source buffer\n");
		err = -ENOMEM;
		goto err1;
	}

	if (copy_from_user(sign_buffer, ctx->sign_buffer, ctx->sign_length)) {
		sunxi_err(NULL, "src_buffer copy_from_user failed\n");
		err = -EFAULT;
		goto err2;
	}

	ctx->sign_buffer = sign_buffer;
	sign_buffer = NULL;

	/* Copy destination buffer from user space */
	dst_buffer = kzalloc(ctx->dst_length, GFP_KERNEL);
	if (!dst_buffer) {
		sunxi_err(NULL, "Failed to allocate destination buffer\n");
		err = -ENOMEM;
		goto err3;
	}

	if (copy_from_user(dst_buffer, ctx->dst_buffer, ctx->dst_length)) {
		sunxi_err(NULL, "dst_buffer copy_from_user failed\n");
		err = -EFAULT;
		goto err4;
	}

	ctx->dst_buffer = dst_buffer;
	dst_buffer = NULL;

	return 0;

err4:
	kfree(dst_buffer);
err3:
	if (ctx->sign_buffer)
		ctx->sign_buffer = NULL;
err2:
	kfree(sign_buffer);
err1:
	if (ctx->pkey_buffer)
		ctx->pkey_buffer = NULL;
err0:
	kfree(pkey_buffer);

	return err;
}

static void sunxi_ce_rsa_ctx_destroy(struct sunxi_ce_rsa_usr_ctx *ctx)
{
	/* Free buffers */
	if (ctx->dst_buffer) {
		kfree(ctx->dst_buffer);
		ctx->dst_buffer = NULL;
	}
	if (ctx->sign_buffer) {
		kfree(ctx->sign_buffer);
		ctx->sign_buffer = NULL;
	}
	if (ctx->pkey_buffer) {
		kfree(ctx->pkey_buffer);
		ctx->pkey_buffer = NULL;
	}
}

static int sunxi_ce_rsa_do_task(struct sunxi_ce_rsa *rsa)
{
	struct sunxi_ce_job job;
	struct sunxi_ce_rsa_usr_ctx *ctx = rsa->usr_ctx;
	u32 chan_id = ctx->channel_id;
	int err = 0;

	sunxi_debug(NULL, "Rsa method start\n");
	err = sunxi_ce_rsa_ctx_check(ctx);
	if (err)
		return err;

	job.type = RSA_ALGO;
	job.ctx.rsa = rsa;

	/* Allocate task */
	rsa->task = sunxi_ce_task_alloc();
	if (!rsa->task)
		return -ENOMEM;
	sunxi_ce_task_set_from_rsa_ctx(rsa);

	/* Map buffers and flush */
	/* Cache flush should be done after task is allocated and data is ready */
	err = sunxi_ce_map_input_buffers(&job);
	if (err)
		goto err0;
	sunxi_ce_map_output_buffers(&job);

	sunxi_ce_rsa_data_addr_set(rsa);
	sunxi_ce_dump_task(rsa->task);

	err = sunxi_ce_symm_asym_execute(rsa->task, chan_id, CE_AYSM_METHOD_RSA, 0);
	if (err)
		goto err1;

err1:
	sunxi_ce_irq_disable(chan_id);

	sunxi_ce_unmap_output_buffers(&job);
	sunxi_ce_unmap_input_buffers(&job);

err0:
	sunxi_ce_task_free(rsa->task);

	return err;
}

static int sunxi_ce_rsa_crypto(unsigned long arg)
{
	struct sunxi_ce_rsa *rsa;
	struct sunxi_ce_rsa_usr_ctx *ctx;
	dma_addr_t usr_dst_addr;
	int err = 0;

	/* Allocate context */
	rsa = kzalloc(sizeof(*rsa), GFP_KERNEL);
	if (!rsa) {
		sunxi_err(NULL, "Failed to allocate RSA context\n");
		return -ENOMEM;
	}

	ctx = kzalloc(sizeof(*ctx), GFP_KERNEL);
	if (!ctx) {
		sunxi_err(NULL, "Failed to allocate RSA usr context\n");
		goto err0;
	}
	rsa->usr_ctx = ctx;

	/* Copy context from user space */
	err = copy_from_user(ctx, (struct sunxi_ce_rsa_usr_ctx *)arg,
			     sizeof(*ctx));
	if (err) {
		sunxi_err(NULL, "RSA: Failed to copy_from_user\n");
		goto err1;
	}

	/* Check parameters */
	if (ctx->channel_id < 0 || ctx->channel_id >= SUNXI_CE_CHAN_NUM) {
		sunxi_err(NULL, "RSA: Invalid channel_id\n");
		err = -EINVAL;
		goto err1;
	}

	/* Save user space destination address */
	usr_dst_addr = (dma_addr_t)(uintptr_t)ctx->dst_buffer;
	sunxi_debug(NULL, "RSA usr_dst_addr = 0x%llx\n", (unsigned long long)usr_dst_addr);

	/* Setup RSA context */
	err = sunxi_ce_rsa_ctx_setup(ctx);
	if (err) {
		sunxi_err(NULL, "RSA: Failed to context setup\n");
		goto err1;
	}

	/* Do RSA crypto operation */
	err = sunxi_ce_rsa_do_task(rsa);
	if (err) {
		sunxi_err(NULL, "Failed to crypto operation of RSA\n");
		goto err2;
	}

	/* Copy result back to user space */
	err = copy_to_user((u8 *)(uintptr_t)usr_dst_addr, ctx->dst_buffer, ctx->dst_length);
	if (err)
		sunxi_err(NULL, "RSA: Failed to copy_to_user of dst_buffer\n");

err2:
	sunxi_ce_rsa_ctx_destroy(ctx);
err1:
	kfree(ctx);
err0:
	kfree(rsa);

	return err;
};

static int sunxi_ce_ecc_ctx_setup(struct sunxi_ce_ecc_usr_ctx *ctx)
{
	int err = 0;
	void *pkey_buffer = NULL;
	void *iv_buffer = NULL;
	void *sign_buffer = NULL;
	void *dst_buffer = NULL;

	/* Copy key buffer from user space */
	pkey_buffer = kzalloc(ctx->pkey_length, GFP_KERNEL);
	if (!pkey_buffer) {
		sunxi_err(NULL, "Failed to allocate key buffer");
		return -ENOMEM;
	}

	if (copy_from_user(pkey_buffer, ctx->pkey_buffer, ctx->pkey_length)) {
		sunxi_err(NULL, "pkey_buffer copy_from_user failed");
		err = -EFAULT;
		goto err0;
	}

	ctx->pkey_buffer = pkey_buffer;
	pkey_buffer = NULL;

	/* Copy IV buffer from user space */
	iv_buffer = kzalloc(ctx->iv_length, GFP_KERNEL);
	if (!iv_buffer) {
		sunxi_err(NULL, "Failed to allocate IV buffer");
		err = -ENOMEM;
		goto err1;
	}

	if (copy_from_user(iv_buffer, ctx->iv_buffer, ctx->iv_length)) {
		sunxi_err(NULL, "iv_buffer copy_from_user failed");
		err = -EFAULT;
		goto err2;
	}

	ctx->iv_buffer = iv_buffer;
	iv_buffer = NULL;

	/* Copy source buffer from user space */
	sign_buffer = kzalloc(ctx->sign_length, GFP_KERNEL);
	if (!sign_buffer) {
		sunxi_err(NULL, "Failed to allocate source buffer");
		err = -ENOMEM;
		goto err3;
	}

	if (copy_from_user(sign_buffer, ctx->sign_buffer, ctx->sign_length)) {
		sunxi_err(NULL, "src_buffer copy_from_user failed");
		err = -EFAULT;
		goto err4;
	}

	ctx->sign_buffer = sign_buffer;
	sign_buffer = NULL;

	/* Copy destination buffer from user space */
	dst_buffer = kzalloc(ctx->dst_length, GFP_KERNEL);
	if (!dst_buffer) {
		sunxi_err(NULL, "Failed to allocate destination buffer");
		err = -ENOMEM;
		goto err5;
	}

	if (copy_from_user(dst_buffer, ctx->dst_buffer, ctx->dst_length)) {
		sunxi_err(NULL, "dst_buffer copy_from_user failed");
		err = -EFAULT;
		goto err6;
	}

	ctx->dst_buffer = dst_buffer;
	dst_buffer = NULL;

	return 0;

err6:
	kfree(ctx->dst_buffer);
err5:
	if (ctx->sign_buffer)
		ctx->sign_buffer = NULL;
err4:
	kfree(ctx->sign_buffer);
err3:
	if (ctx->iv_buffer)
		ctx->iv_buffer = NULL;
err2:
	kfree(ctx->iv_buffer);
err1:
	if (ctx->pkey_buffer)
		ctx->pkey_buffer = NULL;
err0:
	kfree(pkey_buffer);
	return err;
}

static void sunxi_ce_ecc_ctx_destroy(struct sunxi_ce_ecc_usr_ctx *ctx)
{
	/* Free destination buffer */
	if (ctx->dst_buffer) {
		kfree(ctx->dst_buffer);
		ctx->dst_buffer = NULL;
	}
	/* Free source buffer */
	if (ctx->sign_buffer) {
		kfree(ctx->sign_buffer);
		ctx->sign_buffer = NULL;
	}
	/* Free IV buffer */
	if (ctx->iv_buffer) {
		kfree(ctx->iv_buffer);
		ctx->iv_buffer = NULL;
	}
	/* Free key buffer */
	if (ctx->pkey_buffer) {
		kfree(ctx->pkey_buffer);
		ctx->pkey_buffer = NULL;
	}
}

static int sunxi_ce_ecc_ctx_check(struct sunxi_ce_ecc_usr_ctx *ctx)
{
	if (!ctx->sign_buffer || !ctx->dst_buffer || !ctx->pkey_buffer) {
		sunxi_err(NULL, "Invalid para: sign(src) = 0x%px, dst = 0x%px key = 0x%p\n",
				ctx->sign_buffer, ctx->dst_buffer, ctx->pkey_buffer);
		return -EINVAL;
	}

	if ((!ctx->sign_length) || (!ctx->pkey_length)) {
		sunxi_err(NULL, "Invalid len: sign = 0x%x, pkey = 0x%x\n",
			ctx->sign_length, ctx->pkey_length);
		return -EINVAL;
	}

	if (ctx->dir == CE_AYSM_DIR_SIGN) {
		sunxi_err(NULL, "ECC not support sign\n");
		return -EINVAL;
	}

	return 0;
}

static int sunxi_ce_task_set_from_ecc_ctx(struct sunxi_ce_ecc *ecc)
{
	u32 ecc_byte_width;

	ecc_byte_width = (ecc->usr_ctx->ecc_width) / 8;
	sunxi_ce_ecc_mode_set(ecc);
	sunxi_ce_asym_width_set(ecc->task, ecc_byte_width);

	sunxi_ce_ecc_data_len_set(ecc);

	return 0;
}

static int sunxi_ce_ecc_data_addr_set(struct sunxi_ce_ecc *ecc)
{
	struct sunxi_ce_task *task = ecc->task;

	sunxi_ce_pa_to_dma_addr(ecc->sign_phy, task->ce_sg[0].src_addr);
	sunxi_ce_pa_to_dma_addr(ecc->dst_phy, task->ce_sg[0].dst_addr);

	return 0;
}

static int sunxi_ce_ecc_do_task(struct sunxi_ce_ecc *ecc)
{
	struct sunxi_ce_job job;
	struct sunxi_ce_ecc_usr_ctx *ctx = ecc->usr_ctx;
	u32 chan_id = ctx->channel_id;
	int err = 0;

	sunxi_debug(NULL, "Ecc method start\n");
	err = sunxi_ce_ecc_ctx_check(ctx);
	if (err)
		return err;

	job.type = ECC_ALGO;
	job.ctx.ecc = ecc;

	/* Allocate task */
	ecc->task = sunxi_ce_task_alloc();
	if (!ecc->task)
		return -ENOMEM;
	sunxi_ce_task_set_from_ecc_ctx(ecc);

	/* Map buffers and flush */
	/* Cache flush should be done after task is allocated and data is ready */
	err = sunxi_ce_map_input_buffers(&job);
	if (err)
		goto err0;
	sunxi_ce_map_output_buffers(&job);

	sunxi_ce_ecc_data_addr_set(ecc);
	sunxi_ce_dump_task(ecc->task);

	err = sunxi_ce_symm_asym_execute(ecc->task, chan_id, CE_AYSM_METHOD_ECC, 0);
	if (err)
		goto err1;

err1:
	sunxi_ce_irq_disable(chan_id);

	sunxi_ce_unmap_output_buffers(&job);
	sunxi_ce_unmap_input_buffers(&job);

err0:
	sunxi_ce_task_free(ecc->task);

	return err;
}

static int sunxi_ce_ecc_crypto(unsigned long arg)
{
	struct sunxi_ce_ecc *ecc;
	struct sunxi_ce_ecc_usr_ctx *ctx;
	dma_addr_t usr_dst_addr;
	int err = 0;

	/* Allocate context */
	ecc = kzalloc(sizeof(*ecc), GFP_KERNEL);
	if (!ecc) {
		sunxi_err(NULL, "ECC: Failed to allocate ECC context\n");
		err = -ENOMEM;
	}

	ctx = kzalloc(sizeof(*ctx), GFP_KERNEL);
	if (!ctx) {
		sunxi_err(NULL, "Failed to allocate usr context\n");
		goto err0;
	}
	ecc->usr_ctx = ctx;

	/* Copy context from user space */
	err = copy_from_user(ctx, (struct sunxi_ce_ecc_usr_ctx *)arg, sizeof(*ctx));
	if (err) {
		sunxi_err(NULL, "ECC: copy_from_user failed\n");
		goto err1;
	}

	/* Check parameters */
	if (ctx->channel_id < 0 || ctx->channel_id >= SUNXI_CE_CHAN_NUM) {
		sunxi_err(NULL, "Invalid ECC channel_id");
		err = -EINVAL;
		goto err1;
	}

	/* Save user space destination address */
	usr_dst_addr = (dma_addr_t)(uintptr_t)ctx->dst_buffer;
	sunxi_debug(NULL, "ECC usr_dst_addr = 0x%llx\n", (unsigned long long)usr_dst_addr);

	err = sunxi_ce_ecc_ctx_setup(ctx);
	if (err) {
		sunxi_err(NULL, "Failed to context setup\n");
		goto err1;
	}

	/* Do ECC crypto operation */
	err = sunxi_ce_ecc_do_task(ecc);
	if (err) {
		sunxi_err(NULL, "ECC crypto operation failed");
		goto err2;
	}

	/* If not using ION, copy result back to user space */
	err = copy_to_user((u8 *)(uintptr_t)usr_dst_addr, ctx->dst_buffer, ctx->dst_length);
	if (err)
		sunxi_err(NULL, "ECC dst_buffer copy_to_user failed");

err2:
	sunxi_ce_ecc_ctx_destroy(ctx);
err1:
	kfree(ctx);
err0:
	kfree(ecc);

	return err;
};

static long sunxi_ce_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
{
	int channel_id;
	int err = 0;

	switch (cmd) {
	case CE_IOC_REQUEST:
		channel_id = sunxi_ce_channel_request();
		if (channel_id < 0) {
			sunxi_err(NULL, "Failed to sunxi_ce_channel_request\n");
			return -EAGAIN;
		}
		sunxi_info(NULL, "channel_id = %d\n", channel_id);
		err = put_user(channel_id, (int *)arg);
		if (err < 0) {
			sunxi_err(NULL, "Failed to put_user\n");
			return err;
		}
		break;

	case CE_IOC_FREE:
		err = get_user(channel_id, (int *)arg);
		if (err < 0) {
			sunxi_err(NULL, "Failed to get_user\n");
			return err;
		}
		sunxi_ce_channel_free(channel_id);
		break;

	case CE_IOC_SYMM_CRYPTO:
		err = sunxi_ce_symm_crypto(arg);
		if (err < 0) {
			sunxi_err(NULL, "aes crypto failed\n");
			return err;
		}
		break;

	case CE_IOC_HASH_CRYPTO:
		err = sunxi_ce_hash_crypto(arg);
		if (err < 0) {
			sunxi_err(NULL, "hash crypto failed\n");
			return err;
		}
		break;

	case CE_IOC_RSA_CRYPTO:
		err = sunxi_ce_rsa_crypto(arg);
		if (err < 0) {
			sunxi_err(NULL, "rsa crypto failed\n");
			return err;
		}
		break;

	case CE_IOC_ECC_CRYPTO:
		err = sunxi_ce_ecc_crypto(arg);
		if (err < 0) {
			sunxi_err(NULL, "ecc crypto failed\n");
			return err;
		}
		break;

	case CE_IOC_RNG_CRYPTO:
		err = sunxi_ce_rng_crypto(arg);
		if (err < 0) {
			sunxi_err(NULL, "rng crypto failed\n");
			return err;
		}
		break;

	default:
		sunxi_err(NULL, "Please enter the correct ioctl command\n");
		err = -EINVAL;
		break;
	}
	return err;
}

static int sunxi_ce_open(struct inode *inode, struct file *file)
{
	int err = 0;

	/* Only allow one instance */
	err = atomic_cmpxchg(&sunxi_ce_cdev_opened, 0, 1);
	if (err)
		return -EBUSY;

	file->private_data = sunxi_ce_chip;
	return 0;
}

static int sunxi_ce_close(struct inode *inode, struct file *file)
{
	atomic_set(&sunxi_ce_cdev_opened, 0);
	file->private_data = NULL;
	return 0;
}

static const struct file_operations sunxi_ce_ops = {
	.owner          = THIS_MODULE,
	.open           = sunxi_ce_open,
	.release        = sunxi_ce_close,
	.unlocked_ioctl = sunxi_ce_ioctl,
};

static struct miscdevice sunxi_ce_device = {
	.minor = MISC_DYNAMIC_MINOR,
	.name = SUNXI_CE_NG_DEV_NAME,
	.fops = &sunxi_ce_ops
};

int sunxi_ce_cdev_register(void)
{
	int err;

	err = misc_register(&sunxi_ce_device);
	if (err) {
		sunxi_err(NULL, "misc_register failed! return %d\n", err);
		return err;
	}
	sunxi_ce_chip->miscdev = sunxi_ce_device;

	return err;
}

void sunxi_ce_cdev_unregister(void)
{
	misc_deregister(&sunxi_ce_device);
}