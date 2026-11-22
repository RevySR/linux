/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 * remoteproc/sunxi_remoteproc.h
 *
 * Copyright(c) 2023 Allwinnertech Co., Ltd.
 *         http://www.allwinnertech.com
 *
 * allwinner sunxi remoteproc manager.
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
 */

#ifndef __SUNXI_REMOTEPROC_H__
#define __SUNXI_REMOTEPROC_H__
#include <linux/version.h>

#if IS_ENABLED(CONFIG_SUNXI_RPROC_SHARE_IRQ)
/**
 * sunxi_arch_interrupt_save - Save interrupt state for remote processor
 * @name: Remote processor name, used to identify different remote processors
 *
 * This function saves the interrupt state of a remote processor for later restoration.
 *
 * Return: 0 on success, negative error code on failure
 */
int sunxi_arch_interrupt_save(const char *name);

/**
 * sunxi_arch_interrupt_restore - Restore interrupt state for remote processor
 * @name: Remote processor name, used to identify different remote processors
 *
 * This function restores the previously saved interrupt state of a remote processor.
 *
 * Return: 0 on success, negative error code on failure
 */
int sunxi_arch_interrupt_restore(const char *name);

/**
 * sunxi_arch_create_debug_dir - Create debug directory for remote processor
 * @dir: Parent directory dentry pointer
 * @name: Remote processor name, used to name the debug directory
 *
 * This function creates a debug directory for a remote processor under the specified parent directory,
 * which is used to export debug information.
 *
 * Return: 0 on success, negative error code on failure
 */
int sunxi_arch_create_debug_dir(struct dentry *dir, const char *name);

/**
 * sunxi_rproc_get_gpio_mask_by_hwirq - Get GPIO mask by hardware interrupt number
 * @hwirq: Hardware interrupt number
 *
 * This function retrieves the corresponding GPIO mask based on the hardware interrupt number for interrupt handling.
 *
 * Return: GPIO mask on success, 0 on failure
 */
uint32_t sunxi_rproc_get_gpio_mask_by_hwirq(int hwirq);
#endif

/**
 * sunxi_rproc_get_trace_mem - Get trace buffer information for all remote processors
 * @trace_mem_va: Output parameter, array to store trace buffer virtual addresses
 * @trace_mem_len: Output parameter, array to store each trace buffer's length
 * @num_traces: Input/output parameter, input as max array length, output as actual number of trace buffers
 *
 * This function retrieves trace buffer information for all remote processors in the system,
 * including each buffer's virtual address and length. The caller must ensure the provided arrays
 * have sufficient space to store information for all trace buffers.
 *
 * Return: 0 on success, negative error code on failure
 */
int sunxi_rproc_get_trace_mem(void **trace_mem_va, u32 *trace_mem_len, int *num_traces);

#if IS_ENABLED(CONFIG_AW_RPROC_ENHANCED_TRACE)
/**
 * sunxi_rproc_trace_dump - Dump remote processor trace buffer content
 * @trace_mem: Trace buffer virtual address
 * @trace_mem_len: Trace buffer length
 *
 * This function dumps the content of a specified remote processor trace buffer, helping to debug and analyze
 * the remote processor's runtime status.
 *
 * Return: 0 on success, negative error code on failure
 */
int sunxi_rproc_trace_dump(void *trace_mem, int trace_mem_len);
#endif /* CONFIG_AW_RPROC_ENHANCED_TRACE */

#endif
