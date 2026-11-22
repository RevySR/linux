/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2025 Allwinner Technology Co.,Ltd. All rights reserved. */

#include "sunxi_ce_common.h"
#include "sunxi_ce_hw.h"

int sunxi_ce_map_input_buffers(struct sunxi_ce_job *job)
{
	if (!job) {
		sunxi_err(NULL, "%s(): usr_ctx is NULL\n", __func__);
		return -1;
	}

	switch (job->type) {
	case SYMM_ALGO:
		if (!job->ctx.symm->usr_ctx) {
			sunxi_err(NULL, "%s(): symm ctx is NULL\n", __func__);
			return -1;
		}

		job->ctx.symm->key_phy = dma_map_single(sunxi_ce_chip->dev,
				job->ctx.symm->usr_ctx->key_buffer, job->ctx.symm->usr_ctx->key_length, DMA_TO_DEVICE);

		if (job->ctx.symm->usr_ctx->iv_buffer && (job->ctx.symm->usr_ctx->iv_length > 0)) {
			job->ctx.symm->iv_phy = dma_map_single(sunxi_ce_chip->dev,
					job->ctx.symm->usr_ctx->iv_buffer, job->ctx.symm->usr_ctx->iv_length, DMA_TO_DEVICE);
		}

		job->ctx.symm->src_phy = dma_map_single(sunxi_ce_chip->dev,
				job->ctx.symm->usr_ctx->src_buffer, job->ctx.symm->usr_ctx->src_length, DMA_TO_DEVICE);
		break;
	case HASH_ALGO:
		if (!job->ctx.hash->usr_ctx) {
			sunxi_err(NULL, "%s(): hash ctx is NULL\n", __func__);
			return -1;
		}

		if (job->ctx.hash->usr_ctx->key_buffer && (job->ctx.hash->usr_ctx->key_length > 0)) {
			job->ctx.hash->key_phy = dma_map_single(sunxi_ce_chip->dev,
					job->ctx.hash->usr_ctx->key_buffer, job->ctx.hash->usr_ctx->key_length, DMA_TO_DEVICE);
		}

		job->ctx.hash->src_phy = dma_map_single(sunxi_ce_chip->dev,
				job->ctx.hash->usr_ctx->src_buffer, job->ctx.hash->usr_ctx->src_length, DMA_TO_DEVICE);
		break;
	case RSA_ALGO:
		if (!job->ctx.rsa->usr_ctx) {
			sunxi_err(NULL, "%s(): rsa ctx is NULL\n", __func__);
			return -1;
		}

		job->ctx.rsa->pkey_phy = dma_map_single(sunxi_ce_chip->dev,
				job->ctx.rsa->usr_ctx->pkey_buffer, job->ctx.rsa->usr_ctx->pkey_length, DMA_TO_DEVICE);
		job->ctx.rsa->sign_phy = dma_map_single(sunxi_ce_chip->dev,
				job->ctx.rsa->usr_ctx->sign_buffer, job->ctx.rsa->usr_ctx->sign_length, DMA_TO_DEVICE);
		break;
	case ECC_ALGO:
		if (!job->ctx.ecc->usr_ctx) {
			sunxi_err(NULL, "%s(): ecc ctx is NULL\n", __func__);
			return -1;
		}

		job->ctx.ecc->pkey_phy = dma_map_single(sunxi_ce_chip->dev,
				job->ctx.ecc->usr_ctx->pkey_buffer, job->ctx.ecc->usr_ctx->pkey_length, DMA_TO_DEVICE);
		job->ctx.ecc->sign_phy = dma_map_single(sunxi_ce_chip->dev,
				job->ctx.ecc->usr_ctx->sign_buffer, job->ctx.ecc->usr_ctx->sign_length, DMA_TO_DEVICE);
		job->ctx.ecc->iv_phy = dma_map_single(sunxi_ce_chip->dev,
				job->ctx.ecc->usr_ctx->iv_buffer, job->ctx.ecc->usr_ctx->iv_length, DMA_TO_DEVICE);
		break;
	case RNG_ALGO:
		if (!job->ctx.rng->usr_ctx) {
			sunxi_err(NULL, "%s(): rng ctx is NULL\n", __func__);
			return -1;
		}

		if (!job->ctx.rng->usr_ctx->trng) {
			job->ctx.rng->key_phy = dma_map_single(sunxi_ce_chip->dev,
					job->ctx.rng->usr_ctx->key_buffer, job->ctx.rng->usr_ctx->key_length, DMA_TO_DEVICE);
		}
		break;
	default:
		sunxi_err(NULL, "%s(): Unknown algo %d\n", __func__, job->type);
		return -1;
	}

	return 0;
}

void sunxi_ce_unmap_input_buffers(struct sunxi_ce_job *job)
{
	switch (job->type) {
	case SYMM_ALGO:
		if (job->ctx.symm->key_phy) {
			dma_unmap_single(sunxi_ce_chip->dev, job->ctx.symm->key_phy,
							 job->ctx.symm->usr_ctx->key_length, DMA_TO_DEVICE);
			job->ctx.symm->key_phy = 0;
		}
		if (job->ctx.symm->iv_phy) {
			dma_unmap_single(sunxi_ce_chip->dev, job->ctx.symm->iv_phy,
							 job->ctx.symm->usr_ctx->iv_length, DMA_TO_DEVICE);
			job->ctx.symm->iv_phy = 0;
		}
		if (job->ctx.symm->src_phy) {
			dma_unmap_single(sunxi_ce_chip->dev, job->ctx.symm->src_phy,
							 job->ctx.symm->usr_ctx->src_length, DMA_TO_DEVICE);
			job->ctx.symm->src_phy = 0;
		}
		break;
	case HASH_ALGO:
		if (job->ctx.hash->key_phy) {
			dma_unmap_single(sunxi_ce_chip->dev, job->ctx.hash->key_phy,
							 job->ctx.hash->usr_ctx->key_length, DMA_TO_DEVICE);
			job->ctx.hash->key_phy = 0;
		}
		if (job->ctx.hash->src_phy) {
			dma_unmap_single(sunxi_ce_chip->dev, job->ctx.hash->src_phy,
							 job->ctx.hash->usr_ctx->src_length, DMA_TO_DEVICE);
			job->ctx.hash->src_phy = 0;
		}
		break;
	case RSA_ALGO:
		if (job->ctx.rsa->pkey_phy) {
			dma_unmap_single(sunxi_ce_chip->dev, job->ctx.rsa->pkey_phy,
							 job->ctx.rsa->usr_ctx->pkey_length, DMA_TO_DEVICE);
			job->ctx.rsa->pkey_phy = 0;
		}
		if (job->ctx.rsa->sign_phy) {
			dma_unmap_single(sunxi_ce_chip->dev, job->ctx.rsa->sign_phy,
							 job->ctx.rsa->usr_ctx->sign_length, DMA_TO_DEVICE);
			job->ctx.rsa->sign_phy = 0;
		}
		break;
	case ECC_ALGO:
		if (job->ctx.ecc->pkey_phy) {
			dma_unmap_single(sunxi_ce_chip->dev, job->ctx.ecc->pkey_phy,
							 job->ctx.ecc->usr_ctx->pkey_length, DMA_TO_DEVICE);
			job->ctx.ecc->pkey_phy = 0;
		}
		if (job->ctx.ecc->sign_phy) {
			dma_unmap_single(sunxi_ce_chip->dev, job->ctx.ecc->sign_phy,
							 job->ctx.ecc->usr_ctx->sign_length, DMA_TO_DEVICE);
			job->ctx.ecc->sign_phy = 0;
		}
		if (job->ctx.ecc->iv_phy) {
			dma_unmap_single(sunxi_ce_chip->dev, job->ctx.ecc->iv_phy,
							 job->ctx.ecc->usr_ctx->iv_length, DMA_TO_DEVICE);
			job->ctx.ecc->iv_phy = 0;
		}
		break;
	case RNG_ALGO:
		if (job->ctx.rng->key_phy) {
			dma_unmap_single(sunxi_ce_chip->dev, job->ctx.rng->key_phy,
							 job->ctx.rng->usr_ctx->key_length, DMA_TO_DEVICE);
			job->ctx.rng->key_phy = 0;
		}
		break;
	default:
		sunxi_err(NULL, "%s(): Unknown algo %d\n", __func__, job->type);
		break;
	}
}

void sunxi_ce_map_output_buffers(struct sunxi_ce_job *job)
{
	switch (job->type) {
	case SYMM_ALGO:
		job->ctx.symm->dst_phy = dma_map_single(sunxi_ce_chip->dev,
				job->ctx.symm->usr_ctx->dst_buffer, job->ctx.symm->usr_ctx->dst_length, DMA_FROM_DEVICE);
		break;
	case HASH_ALGO:
		job->ctx.hash->dst_phy = dma_map_single(sunxi_ce_chip->dev,
				job->ctx.hash->usr_ctx->dst_buffer, job->ctx.hash->usr_ctx->dst_length, DMA_FROM_DEVICE);
		break;
	case RSA_ALGO:
		job->ctx.rsa->dst_phy = dma_map_single(sunxi_ce_chip->dev,
				job->ctx.rsa->usr_ctx->dst_buffer, job->ctx.rsa->usr_ctx->dst_length, DMA_FROM_DEVICE);
		break;
	case ECC_ALGO:
		job->ctx.ecc->dst_phy = dma_map_single(sunxi_ce_chip->dev,
				job->ctx.ecc->usr_ctx->dst_buffer, job->ctx.ecc->usr_ctx->dst_length, DMA_FROM_DEVICE);
		break;
	case RNG_ALGO:
		job->ctx.rng->dst_phy = dma_map_single(sunxi_ce_chip->dev,
				job->ctx.rng->usr_ctx->dst_buffer, job->ctx.rng->usr_ctx->dst_length, DMA_FROM_DEVICE);
		break;
	default:
		sunxi_err(NULL, "%s(): Unknown algo %d\n", __func__, job->type);
		break;
	}
}

void sunxi_ce_unmap_output_buffers(struct sunxi_ce_job *job)
{
	switch (job->type) {
	case SYMM_ALGO:
		if (job->ctx.symm->dst_phy) {
			dma_unmap_single(sunxi_ce_chip->dev, job->ctx.symm->dst_phy,
							 job->ctx.symm->usr_ctx->dst_length, DMA_FROM_DEVICE);
			job->ctx.symm->dst_phy = 0;
		}
		break;
	case HASH_ALGO:
		if (job->ctx.hash->dst_phy) {
			dma_unmap_single(sunxi_ce_chip->dev, job->ctx.hash->dst_phy,
							 job->ctx.hash->usr_ctx->dst_length, DMA_FROM_DEVICE);
			job->ctx.hash->dst_phy = 0;
		}
		break;
	case RSA_ALGO:
		if (job->ctx.rsa->dst_phy) {
			dma_unmap_single(sunxi_ce_chip->dev, job->ctx.rsa->dst_phy,
							 job->ctx.rsa->usr_ctx->dst_length, DMA_FROM_DEVICE);
			job->ctx.rsa->dst_phy = 0;
		}
		break;
	case ECC_ALGO:
		if (job->ctx.ecc->dst_phy) {
			dma_unmap_single(sunxi_ce_chip->dev, job->ctx.ecc->dst_phy,
							 job->ctx.ecc->usr_ctx->dst_length, DMA_FROM_DEVICE);
			job->ctx.ecc->dst_phy = 0;
		}
		break;
	case RNG_ALGO:
		if (job->ctx.rng->dst_phy) {
			dma_unmap_single(sunxi_ce_chip->dev, job->ctx.rng->dst_phy,
							 job->ctx.rng->usr_ctx->dst_length, DMA_FROM_DEVICE);
			job->ctx.rng->dst_phy = 0;
		}
		break;
	default:
		sunxi_err(NULL, "%s(): Unknown algo %d\n", __func__, job->type);
		break;
	}
}

irqreturn_t sunxi_ce_irq_handler(int irq, void *dev_id)
{
	int i;
	int pending = 0;
	struct sunxi_ce_chip *ce_dev = (struct sunxi_ce_chip *)dev_id;

	pending = sunxi_ce_irq_get();
	sunxi_debug(ce_dev->dev, "pending: %x\n", pending);
	for (i = 0; i < SUNXI_CE_CHAN_NUM; i++) {
		if (pending & (SUNXI_CE_CHAN_PENDING << (2 * i))) {
			sunxi_debug(ce_dev->dev, "Chan %d completed. pending: %x\n", i, pending);
			sunxi_ce_irq_clear(i);
			complete(&ce_dev->channel[i].done);
		}
	}

	return IRQ_HANDLED;
}