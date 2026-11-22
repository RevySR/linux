/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 * (C) Copyright 2010-2015
 * Allwinner Technology Co., Ltd. <www.allwinnertech.com>
 * csjamesdeng <csjamesdeng@allwinnertech.com>
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License as
 * published by the Free Software Foundation; either version 2 of
 * the License, or (at your option) any later version.
 *
 */
#include <linux/init.h>
#include <linux/ioctl.h>
#include <linux/fs.h>
#include <linux/err.h>
#include <linux/list.h>
#include <linux/device.h>
#include <linux/kernel.h>
#include <linux/dma-mapping.h>
#include <linux/dma-buf.h>
#include <linux/interrupt.h>
#include <linux/pinctrl/consumer.h>
#include <linux/clk.h>
#include <linux/cdev.h>
#include <linux/rmap.h>
#include <linux/poll.h>
#include <linux/module.h>
#include <asm-generic/gpio.h>
#include <asm/current.h>
#include <linux/platform_device.h>

#include <asm/io.h>
#include <linux/mm.h>
#include <linux/of.h>
#include <linux/of_address.h>
#include <linux/of_irq.h>
#include <linux/pinctrl/pinctrl.h>
#include <linux/pinctrl/consumer.h>
#include <linux/reset.h>

#include "dvb_drv_sunxi.h"
#include "tscdrv.h"
#include "tsc_reg.h"

#define TSC_MSG(fmt, arg...) \
	pr_warn("[ tsc]: "fmt, ##arg)
#define TSC_DBG(fmt, arg...) \
	pr_debug("[ tsc]: %s()%d - "fmt, __func__, __LINE__, ##arg)
#define TSC_ERR(fmt, arg...) \
	pr_warn("[ tsc]: %s()%d - "fmt, __func__, __LINE__, ##arg)
#define TSC_INFO(fmt, arg...) \
	pr_warn("[ tsc]: %s()%d - "fmt, __func__, __LINE__, ##arg)

static struct tsc_dev *tsc_devp;
static struct of_device_id sunxi_tsc_match[] = {
	{ .compatible = "allwinner,sun8i-tsc",},
	{ .compatible = "allwinner,sun50i-tsc",},
	{ .compatible = "allwinner,sun55iw7-tsc",},
	{}
};

#define TSC_MODULE_CLK_RATE 120000000
#define PRINTK_IOMMU_ADDR   0
MODULE_DEVICE_TABLE(of, sunxi_tsc_match);
static DECLARE_WAIT_QUEUE_HEAD(wait_proc);
struct tsc_kernel_mm {
	struct aw_mem_list_head		i_list;
	size_t				size;
	unsigned long			iommu_addr;
	struct dma_buf			*dma_buf;
	struct dma_buf_attachment	*attachment;
	struct sg_table			*sgt;
	int				fd;
};

/*
 * Insert a new entry between two known consecutive entries.
 *
 * This is only for internal list manipulation where we know
 * the aw_prev/aw_next entries already!
 */
static void __aw_list_add(struct aw_mem_list_head *newList,
				  struct aw_mem_list_head *aw_prev,
				  struct aw_mem_list_head *aw_next)
{
	aw_next->aw_prev = newList;
	newList->aw_next = aw_next;
	newList->aw_prev = aw_prev;
	aw_prev->aw_next = newList;
}

/**
 * list_add - add a new entry
 * @new: new entry to be added
 * @head: list head to add it after
 *
 * Insert a new entry after the specified head.
 * This is good for implementing stacks.
 */
static inline void aw_mem_list_add(struct aw_mem_list_head *newList,
				    struct aw_mem_list_head *head)
{
	__aw_list_add(newList, head, head->aw_next);
}

/**
 * aw_mem_list_add_tail - add a new entry
 * @new: new entry to be added
 * @head: list head to add it before
 *
 * Insert a new entry before the specified head.
 * This is useful for implementing queues.
 */
static inline void aw_mem_list_add_tail(struct aw_mem_list_head *newList,
					 struct aw_mem_list_head *head)
{
	__aw_list_add(newList, head->aw_prev, head);
}

static inline void __aw_mem_list_del(struct aw_mem_list_head *aw_prev,
		struct aw_mem_list_head *aw_next)
{
	aw_next->aw_prev = aw_prev;
	aw_prev->aw_next = aw_next;
}

static void aw_mem_list_del(struct aw_mem_list_head *entry)
{
	__aw_mem_list_del(entry->aw_prev, entry->aw_next);
	entry->aw_next = AW_LIST_LOCATION1;
	entry->aw_prev = AW_LIST_LOCATION2;
}

int sunxi_tsc_enable_hw_clk(void)
{
	unsigned long flags, rate;
	int ret = 0;

	if (!IS_ERR_OR_NULL(tsc_devp->mclk)) {
		spin_lock_irqsave(&tsc_devp->lock, flags);
		rate = clk_round_rate(tsc_devp->mclk, tsc_devp->iclk_freq);
		if (clk_set_rate(tsc_devp->mclk, rate)) {
			TSC_MSG("clk_set_rate failed");
			ret = -EFAULT;
		}

		if (clk_prepare_enable(tsc_devp->mclk)) {
			TSC_MSG("enable mclk failed.\n");
			ret = -EFAULT;
		}
		spin_unlock_irqrestore(&tsc_devp->lock, flags);
		TSC_MSG("iclk_freq=%d rate=%lu clk_freq=%u",
			tsc_devp->iclk_freq, rate,
			(unsigned int)clk_get_rate(tsc_devp->mclk));
	}
	return ret;
}

int sunxi_tsc_disable_hw_clk(void)
{
	unsigned long flags;
	int ret = 0;

	spin_lock_irqsave(&tsc_devp->lock, flags);
	if (!tsc_devp->mclk || (IS_ERR(tsc_devp->mclk))) {
		TSC_MSG("mclk is invalid!\n");
		ret = -EFAULT;
	} else {
		clk_disable_unprepare(tsc_devp->mclk);
		TSC_MSG("sunxi_tsc_disable_hw_clk");
	}
	spin_unlock_irqrestore(&tsc_devp->lock, flags);
	return ret;
}

static void sunxi_tsc_close_all_filters(struct tsc_dev *devp)
{
	int i;
	unsigned int value = 0;
	struct iomap_para addrs = tsc_devp->iomap_addrs;
	/* close tsf0 */
	iowrite32(0, (void *)(addrs.regs_macc + 0x80 + 0x10));
	iowrite32(0, (void *)(addrs.regs_macc + 0x80 + 0x30));
	for (i = 0; i < 32; i++) {
		iowrite32(i, (void *)(addrs.regs_macc + 0x80 + 0x3c));
		value = (0 << 16 | 0x1fff);
		iowrite32(value, (void *)(addrs.regs_macc + 0x80 + 0x4c));
	}
}

static int sunxi_tsc_select_gpio_state(struct pinctrl *pctrl, char *name)
{
	int ret = 0;
	struct pinctrl_state *pctrl_state = NULL;

	pctrl_state = pinctrl_lookup_state(pctrl, name);
	if (IS_ERR(pctrl_state)) {
		TSC_MSG("pinctrl lookup state(%s) failed!\n", name);
		return -1;
	}
	ret = pinctrl_select_state(pctrl, pctrl_state);
	if (ret < 0)
		TSC_MSG("pintrcl select state(%s) failed\n", name);
	return ret;
}

static int sunxi_tsc_request_gpio(struct platform_device *pdev)
{
	int ret = 0;
#if IS_ENABLED(CONFIG_ARCH_SUN50IW2)
	if ((tsc_devp->port_config.port0config &&
		tsc_devp->port_config.port1config) ||
		(tsc_devp->port_config.port2config &&
		tsc_devp->port_config.port3config)) {
		TSC_MSG("port config error!\n");
		return -EINVAL;
	}
#endif
	if (tsc_devp->port_config.port0config ||
	    tsc_devp->port_config.port1config ||
	    tsc_devp->port_config.port2config ||
	    tsc_devp->port_config.port3config) {
		if (!tsc_devp->pinctrl) {
			tsc_devp->pinctrl = devm_pinctrl_get(&pdev->dev);
			if (IS_ERR_OR_NULL(tsc_devp->pinctrl)) {
				TSC_MSG("request pinctrl handle  failed!\n");
				return -EINVAL;
			}
		}
	}
	if (tsc_devp->port_config.port0config) {
		ret = sunxi_tsc_select_gpio_state(tsc_devp->pinctrl,
						  "ts0-default");
		if (ret)
			TSC_MSG("set gpio default err!\n");
	}
	if (tsc_devp->port_config.port1config) {
		ret = sunxi_tsc_select_gpio_state(tsc_devp->pinctrl,
						  "ts1-default");
		if (ret)
			TSC_MSG("set gpio default err!\n");
	}
	if (tsc_devp->port_config.port2config) {
		ret = sunxi_tsc_select_gpio_state(tsc_devp->pinctrl,
						  "ts2-default");
		if (ret)
			TSC_MSG("set gpio default err!\n");
	}
	if (tsc_devp->port_config.port3config) {
		ret = sunxi_tsc_select_gpio_state(tsc_devp->pinctrl,
						  "ts3-default");
		if (ret)
			TSC_MSG("set gpio default err!\n");
	}
	return ret;
}

static void sunxi_tsc_release_gpio(void)
{
	devm_pinctrl_put(tsc_devp->pinctrl);
	tsc_devp->pinctrl = NULL;
}

static int sunxi_tsc_disable_gpio(void)
{
	int ret = 0;

	if (tsc_devp->port_config.port0config) {
		ret = sunxi_tsc_select_gpio_state(tsc_devp->pinctrl,
						  "ts0-sleep");
		if (ret) {
			TSC_ERR("select sleep state failed!\n");
			return ret;
		}
	}
	if (tsc_devp->port_config.port1config) {
		ret = sunxi_tsc_select_gpio_state(tsc_devp->pinctrl,
						  "ts1-sleep");
		if (ret) {
			TSC_ERR("select sleep state failed!\n");
			return ret;
		}
	}
	if (tsc_devp->port_config.port2config) {
		ret = sunxi_tsc_select_gpio_state(tsc_devp->pinctrl,
						  "ts2-sleep");
		if (ret) {
			TSC_ERR("select sleep state failed!\n");
			return ret;
		}
	}
	if (tsc_devp->port_config.port3config) {
		ret = sunxi_tsc_select_gpio_state(tsc_devp->pinctrl,
						  "ts3-sleep");
		if (ret) {
			TSC_ERR("select sleep state failed!\n");
			return ret;
		}
	}
	return ret;
}

static int sunxi_tsc_hw_clk_init(struct platform_device *pdev)
{
	struct device_node *node;
	int ret = 0;

	node = pdev->dev.of_node;
	tsc_devp->mclk = of_clk_get(node, 0);
	if (!tsc_devp->mclk || IS_ERR(tsc_devp->mclk)) {
		TSC_MSG("get mclk failed.\n");
		ret = -EINVAL;
		return ret;
	}

	/* TODO need to get clk_bus_tsdm and rst_bus_tsdm */

	ret = of_property_read_u32(pdev->dev.of_node, "clock-frequency",
				   &tsc_devp->iclk_freq);
	if (ret) {
		TSC_MSG("don't set clock-frequency by dts and use default");
		tsc_devp->iclk_freq = TSC_MODULE_CLK_RATE;
		ret = -EINVAL;
	}

	return ret;
}

static int sunxi_tsc_get_port_config(struct platform_device *pdev)
{
	int ret = 0;
	unsigned int temp_val = 0;
	struct device_node *node;

	node = pdev->dev.of_node;
	ret = of_property_read_u32(node, "ts0config", &temp_val);
	if (ret < 0) {
		TSC_MSG("ts0config missing or invalid.\n");
		tsc_devp->port_config.port0config = 0;
	} else {
		tsc_devp->port_config.port0config = temp_val;
	}
	ret = of_property_read_u32(node, "ts1config", &temp_val);
	if (ret < 0) {
		TSC_MSG("ts1config missing or invalid.\n");
		tsc_devp->port_config.port1config = 0;
	} else {
		tsc_devp->port_config.port1config = temp_val;
	}
	ret = of_property_read_u32(node, "ts2config", &temp_val);
	if (ret < 0) {
		TSC_MSG("ts2config missing or invalid.\n");
		tsc_devp->port_config.port2config = 0;
	} else {
		tsc_devp->port_config.port2config = temp_val;
	}
	ret = of_property_read_u32(node, "ts3config", &temp_val);
	if (ret < 0) {
		TSC_MSG("ts3config missing or invalid.\n");
		tsc_devp->port_config.port3config = 0;
	} else {
		tsc_devp->port_config.port3config = temp_val;
	}
	if (tsc_devp->port_config.port0config ||
	    tsc_devp->port_config.port1config ||
	    tsc_devp->port_config.port2config ||
	    tsc_devp->port_config.port3config)
		return 0;
	else
		return -EINVAL;
}

static int sunxi_tsc_map_ionphys(struct tsc_ionbuf_param *user_ion_param)
{
	struct tsc_kernel_mm *pIommuBuf = NULL;

	pIommuBuf = kmalloc(sizeof(*pIommuBuf), GFP_KERNEL);
	if (!pIommuBuf) {
		TSC_MSG("kmalloc pIommuBuf error");
		return -1;
	}
	memset(pIommuBuf, 0, sizeof(*pIommuBuf));
	pIommuBuf->fd = user_ion_param->fd;
	pIommuBuf->dma_buf = dma_buf_get(pIommuBuf->fd);
	if (pIommuBuf->dma_buf < 0) {
		TSC_MSG("Get dma_buf error");
		goto exit;
	}
	pIommuBuf->attachment = dma_buf_attach(pIommuBuf->dma_buf,
						get_device(tsc_devp->platform_dev));
	if (IS_ERR(pIommuBuf->attachment)) {
		TSC_MSG("dma_buf_attach failed\n");
		goto err_buf_put;
	}
	pIommuBuf->sgt = dma_buf_map_attachment(pIommuBuf->attachment, DMA_BIDIRECTIONAL);
	if (IS_ERR_OR_NULL(pIommuBuf->sgt)) {
		TSC_MSG("dma_buf_map_attachment failed\n");
		goto err_buf_detach;
	}
	pIommuBuf->iommu_addr = sg_dma_address(pIommuBuf->sgt->sgl);
	user_ion_param->ion_phyaddr = (unsigned int)(pIommuBuf->iommu_addr & 0xffffffff);
#if PRINTK_IOMMU_ADDR
	TSC_MSG("malloc: fd:%d, buf_info:%p, iommu_addr:0x%lx, "
		"attachment:%p, sgt:%p dma_buf:%p, size:%u\n",
	pIommuBuf->fd,
	pIommuBuf,
	pIommuBuf->iommu_addr,
	pIommuBuf->attachment,
	pIommuBuf->sgt,
	pIommuBuf->dma_buf,
	pIommuBuf->size);
#endif
	mutex_lock(&tsc_devp->lock_mem);
	aw_mem_list_add_tail(&pIommuBuf->i_list, &tsc_devp->list);
	mutex_unlock(&tsc_devp->lock_mem);
	return 0;
err_buf_detach:
	dma_buf_detach(pIommuBuf->dma_buf, pIommuBuf->attachment);
err_buf_put:
	dma_buf_put(pIommuBuf->dma_buf);
exit:
	kfree(pIommuBuf);
	return -1;
}

static int sunxi_tsc_unmap_ionphys(struct tsc_ionbuf_param *user_ion_param, int unmap_all)
{
	struct tsc_kernel_mm *pIommuBuf = NULL;
	struct aw_mem_list_head *pos;
	struct aw_mem_list_head *next;
	int tmp_fd;
	unsigned int tmp_addr;

	mutex_lock(&tsc_devp->lock_mem);
	aw_mem_list_for_each_safe(pos, next, &tsc_devp->list) {
		pIommuBuf = (struct tsc_kernel_mm *)pos;
		if (unmap_all) {
			tmp_fd = pIommuBuf->fd;
			tmp_addr = pIommuBuf->iommu_addr;
		} else {
			tmp_fd = user_ion_param->fd;
			tmp_addr = user_ion_param->ion_phyaddr;
		}
		if (pIommuBuf->fd == tmp_fd && pIommuBuf->iommu_addr == tmp_addr) {
#if PRINTK_IOMMU_ADDR
			TSC_MSG("free: fd:%d, buf_info:%p , iommu_addr:0x%lx "
				"attachment:%p, sgt:%p dma_buf:%p, size:%u\n",
			pIommuBuf->fd,
			pIommuBuf,
			pIommuBuf->iommu_addr,
			pIommuBuf->attachment,
			pIommuBuf->sgt,
			pIommuBuf->dma_buf,
			pIommuBuf->size);
#endif
			if (pIommuBuf->dma_buf > 0) {
				if (pIommuBuf->attachment > 0) {
					if (pIommuBuf->sgt > 0) {
						dma_buf_unmap_attachment(pIommuBuf->attachment,
									 pIommuBuf->sgt,
									 DMA_BIDIRECTIONAL);
					}
					dma_buf_detach(pIommuBuf->dma_buf, pIommuBuf->attachment);
				}
				dma_buf_put(pIommuBuf->dma_buf);
			}
			aw_mem_list_del(&pIommuBuf->i_list);
			kfree(pIommuBuf);
			if (unmap_all == 0)
				break;
		}
	}
	mutex_unlock(&tsc_devp->lock_mem);
	return 0;
}

/*
 * interrupt service routine
 * To wake up wait queue
 */
static irqreturn_t sunxi_tsc_irq_handle(int irq, void *dev_id)
{
	volatile struct tsc_reg *tsc = tsc_devp->tsc_base;
	unsigned int value = 0, value2 = 0;

	tsc_devp->irq_flag = 1;

	/* TODO use tsg for debug */
	tsc->tsg_iser.bits.tsg_fullsts = 1;
	tsc->tsg_iser.bits.tsg_endsts = 1;
	tsc->tsg_iser.bits.tsg_errsts = 1;
	tsc->tsg_iser.bits.tsg_halfsts = 1;

	value = tsc->tsf0.interrupt_status.dwval;
	value2 = value;
	tsc_devp->inter_status = value;
	tsc_devp->ovl_inter_status = tsc->tsf0.channle_overlay_int_status.dwval;
	tsc_devp->dma_inter_status = tsc->tsf0.channle_dma_int_status.dwval;

	/* if (tsc->tsf0.interrupt_status.bits.fifo_overrun_int_status)
		tsc->tsf0.interrupt_status.bits.fifo_overrun_int_status = 1; */

	/* clear DMA and Overlap interrupt status */
	tsc->tsf0.channle_overlay_int_status.dwval = 0xffffffff;
	tsc->tsf0.channle_dma_int_status.dwval = 0xffffffff;

	/* clear interrupt status */
	value &= value >> 16;
	tsc->tsf0.interrupt_status.dwval = (value2 & 0xffff0000) | (value & 0x0000ffff);

	wake_up_interruptible(&wait_proc);
	return IRQ_HANDLED;
}

/*
 * ioctl function
 */
long tscdev_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
{
	long ret;

	ret = 0;
	if (_IOC_TYPE(cmd) != TSCDEV_IOC_MAGIC)
		return -EINVAL;
	if (_IOC_NR(cmd) > TSCDEV_IOC_MAXNR)
		return -EINVAL;

	switch (cmd) {
	case TSCDEV_GET_BUFFER_STATUS:
	{
		struct buffer_status status;
		volatile struct tsc_reg *tsc = tsc_devp->tsc_base;

		if (copy_from_user(&status, (void __user *)arg, sizeof(status))) {
			TSC_MSG("TSCDEV_GET_BUFFER_STATUS copy_from_user erro\n");
			return -EFAULT;
		}

		tsc->tsf0.channle_index.bits.channle_index = status.chan_id;

		status.write_addr = tsc->tsf0.buffer_write_ptr;
		status.read_addr = tsc->tsf0.buffer_read_ptr;
		TSC_MSG("[chanid=%d] GET_BUFFER_STATUS buffer w 0x%08x r 0x%08x",
			status.chan_id, tsc->tsf0.buffer_write_ptr, tsc->tsf0.buffer_read_ptr);

		/* copy status data to user. */
		if (copy_to_user((struct buffer_status *)arg, &status, sizeof(status))) {
			return -EFAULT;
		}
		break;
	}
	case TSCDEV_WAIT_INT:
	{
		struct buffer_status status;
		volatile struct tsc_reg *tsc = tsc_devp->tsc_base;

		if (copy_from_user(&status, (void __user *)arg, sizeof(status))) {
			TSC_MSG("TSCDEV_GET_IONPHYADDR copy_from_user erro\n");
			return -EFAULT;
		}

		ret = wait_event_interruptible_timeout(wait_proc,
							tsc_devp->irq_flag, HZ * 1);
		if (!ret && !tsc_devp->irq_flag) {
			/* case: wait timeout. */
			TSC_MSG("wait interrupt timeout.\n");
		} else {
			/* case: interrupt occured. */
			tsc_devp->irq_flag = 0;
		}

		tsc->tsf0.channle_index.bits.channle_index = status.chan_id;

		status.write_addr = tsc->tsf0.buffer_write_ptr;
		status.read_addr = tsc->tsf0.buffer_read_ptr;
		TSC_MSG("[chanid=%d] WAIT_INT buffer w 0x%08x r 0x%08x inter=0x%08x \
			ovl=0x%08x dma=0x%08x\n",
			status.chan_id, tsc->tsf0.buffer_write_ptr, tsc->tsf0.buffer_read_ptr,
			tsc_devp->inter_status, tsc_devp->ovl_inter_status, tsc_devp->dma_inter_status);
		tsc_devp->inter_status = 0;
		tsc_devp->ovl_inter_status = 0;
		tsc_devp->dma_inter_status = 0;

		/* copy status data to user. */
		if (copy_to_user((struct buffer_status *)arg,
				 &status,
				 sizeof(status))) {
			return -EFAULT;
		}
		break;
	}
	case TSCDEV_GET_PHYSICS:
		return 0;
	case TSCDEV_ENABLE_INT:
		TSC_MSG("enable IRQ");
		break;
	case TSCDEV_DISABLE_INT:
		tsc_devp->irq_flag = 1;
		wake_up_interruptible(&wait_proc);
		break;
	case TSCDEV_RELEASE_SEM:
		tsc_devp->irq_flag = 1;
		wake_up_interruptible(&wait_proc);
		break;
	case TSCDEV_GET_CLK:
		if (!tsc_devp->mclk || IS_ERR(tsc_devp->mclk)) {
			TSC_MSG("get tsc clk failed.\n");
			ret = -EINVAL;
		}
		break;
	case TSCDEV_PUT_CLK:
		clk_put(tsc_devp->mclk);
		break;
	case TSCDEV_ENABLE_CLK:
		ret = sunxi_tsc_enable_hw_clk();
		if (ret < 0) {
			TSC_ERR("tsc clk enable failed!\n");
			return -EFAULT;
		}
		break;
	case TSCDEV_DISABLE_CLK:
		/* clk_disable_unprepare(tsc_devp->mclk); */
		ret = sunxi_tsc_disable_hw_clk();
		if (ret < 0)
			TSC_ERR("tsc clk disable failed!\n");
		break;
	case TSCDEV_GET_CLK_FREQ:
		ret = clk_get_rate(tsc_devp->mclk);
		break;
	case TSCDEV_SET_SRC_CLK_FREQ:
		writel(0x1, tsc_devp->iomap_addrs.regs_macc);
		break;
	case TSCDEV_SET_CLK_FREQ:
		ret = clk_get_rate(tsc_devp->mclk);
		break;
	case TSCDEV_GET_IONPHYADDR:
	{
		struct tsc_ionbuf_param user_ion_param;

		if (copy_from_user(&user_ion_param, (void __user *)arg, sizeof(user_ion_param))) {
			TSC_MSG("TSCDEV_GET_IONPHYADDR copy_from_user erro\n");
			return -EFAULT;
		}
		ret = sunxi_tsc_map_ionphys(&user_ion_param);
		if (ret) {
			TSC_MSG("TSCDEV_GET_IONPHYADDR map_ionphys error\n");
			return -EINVAL;
		}
		if (copy_to_user((void __user *)arg, &user_ion_param, sizeof(user_ion_param))) {
			TSC_MSG("TSCDEV_GET_IONPHYADDR  copy_to_user error\n");
			sunxi_tsc_unmap_ionphys(&user_ion_param, 0);
			return -EFAULT;
		}
		break;
	}
	case TSCDEV_RELEASE_IONPHYADDR:
	{
		struct tsc_ionbuf_param user_ion_param;

		if (copy_from_user(&user_ion_param, (void __user *)arg, sizeof(user_ion_param))) {
			TSC_MSG("TSCDEV_RELEASE_IONPHYADDR copy_from_user error\n");
			return -EFAULT;
		}
		ret = sunxi_tsc_unmap_ionphys(&user_ion_param, 0);
		if (ret) {
			TSC_MSG("TSCDEV_RELEASE_IONPHYADDR unmap_ionphys error\n");
			return -EINVAL;
		}
		TSC_MSG("TSCDEV_RELEASE_IONPHYADDR free success fd=%d\n", user_ion_param.fd);
		break;
	}
	case TSCDEV_GET_IP_VERSION:
	{
		struct tsc_version version;
		volatile struct tsc_reg *tsc = tsc_devp->tsc_base;

		version.version_major = tsc->version.bits.main;
		version.version_minor = tsc->version.bits.sub;

		if (copy_to_user((struct tsc_version *)arg, &(version), sizeof(version))) {
			return -EFAULT;
		}
		TSC_MSG("Get IP version [%u] [%u]",
			 version.version_major, version.version_minor);
		break;
	}
	case TSCDEV_SET_TS_MODE:
	{
		u32 mode = (u32)arg;
		volatile struct tsc_reg *tsc = tsc_devp->tsc_base;

		TSC_MSG("Set mode %s\n", mode == 0 ? "SPI" : "SSI");
		tsc->port_ctl.bits.pctlr = mode;
		tsc->port_param.bits.psync_polarity = 1;
		break;
	}
	case TSCDEV_SET_INPUT_SOURCE:
	{
		struct tsc_source source;
		volatile struct tsc_reg *tsc = tsc_devp->tsc_base;

		if (copy_from_user(&source, (void __user *)arg, sizeof(source))) {
			TSC_MSG("TSCDEV_SET_INPUT_SOURCE copy_from_user error\n");
			return -EFAULT;
		}
		TSC_MSG("set ts source %s", source.source == tsg ? "tsg" : "port");
		if (source.tsf_num == 0)
			tsc->tsfmuxer.bits.tsf0 = source.source;
		else
			tsc->tsfmuxer.bits.tsf0 = source.source;
		break;
	}
	case TSCDEV_SET_TSG_BUFFER:
	{
		struct ion_buffer_param buffer_param;
		volatile struct tsc_reg *tsc = tsc_devp->tsc_base;

		if (copy_from_user(&buffer_param, (void __user *)arg, sizeof(buffer_param))) {
			TSC_MSG("TSCDEV_SET_TSG_BUFFER copy_from_user error\n");
			return -EFAULT;
		}

		TSC_MSG("Set TSG Buffer point %x size %x",
			buffer_param.ion_phyaddr, buffer_param.size);

		tsc->tsg_buffer.bits.addr = buffer_param.ion_phyaddr;
		TSC_MSG("after set addr %x", tsc->tsg_buffer.bits.addr);
		tsc->tsg_buffer_size.bits.buffer_size = buffer_param.size;
		TSC_MSG("after set buffer size %x", tsc->tsg_buffer_size.bits.buffer_size);
		break;
	}
	case TSCDEV_SET_TSF_BUFFER:
	{
		struct ion_buffer_param buffer_param;
		volatile struct tsc_reg *tsc = tsc_devp->tsc_base;

		if (copy_from_user(&buffer_param, (void __user *)arg, sizeof(buffer_param))) {
			TSC_MSG("TSCDEV_SET_TSG_BUFFER copy_from_user error\n");
			return -EFAULT;
		}

		TSC_MSG("Set TSF Buffer point %x", buffer_param.ion_phyaddr);
		tsc->tsf0.buffer_addr.dwval = buffer_param.ion_phyaddr;
		TSC_MSG("after set addr %x", tsc->tsg_buffer.bits.addr);
		break;
	}
	case TSCDEV_INIT_TSG:
	{
		volatile struct tsc_reg *tsc = tsc_devp->tsc_base;

		TSC_MSG("start tsg init and tsg status=%d\n", tsc->tsg_ctl.bits.status);

		tsc->tsg_ctl.bits.stop = 1;
		tsc->tsg_ctl.bits.mode = 0; /* loop mode */
		tsc->tsf0.control.bits.tsf_enable = 1;
		tsc->tsf0.control.bits.tsf_reset = 1;
		tsc->tsf0.param.bits.sync_mod = 1;

		/* disable pcr */
		tsc->tsf0.pcr_control.bits.pcr_detect_en = 0;

		tsc->tsg_param.bits.pkt_size = 0;/* package size:188Byte */
		tsc->tsg_param.bits.sync_pos = 0;/* he 1st byte position */
		tsc->tsg_param.bits.sync_byte = 0x47;/* sync byte value:0x47 */

		/* clear interrupt status */
		tsc->tsg_iser.bits.tsg_endsts = 1;
		tsc->tsg_iser.bits.tsg_errsts = 1;
		tsc->tsg_iser.bits.tsg_fullsts = 1;
		tsc->tsg_iser.bits.tsg_halfsts = 1;

		tsc->tsg_clk.bits.clk = 0;
		tsc->tsg_clk.bits.clk_rate = 0;
		break;
	}
	case TSCDEV_START_TSG:
	{
		/* TODO now is use tsg for debug */
		volatile struct tsc_reg *tsc = tsc_devp->tsc_base;

		TSC_MSG("start tsg and tsg status=%d\n", tsc->tsg_ctl.bits.status);

		/* enable TSG interrupt */
		tsc->tsg_iser.bits.end_int = 1;
		tsc->tsg_iser.bits.full_int = 1;
		tsc->tsg_iser.bits.error_int = 1;
		tsc->tsg_iser.bits.half_int = 1;

		tsc->tsg_ctl.bits.start = 1;
		break;
	}
	case TSCDEV_STOP_TSG:
	{
		/* TODO now is use tsg for debug */
		volatile struct tsc_reg *tsc = tsc_devp->tsc_base;

		TSC_MSG("stop tsg and tsg status=%d\n", tsc->tsg_ctl.bits.status);

		tsc->tsg_ctl.bits.stop = 1;
		tsc->tsg_ctl.bits.mode = 0;
		break;
	}
	case TSCDEV_GETENDSTS_TSG:
	{
		volatile struct tsc_reg *tsc = tsc_devp->tsc_base;
		unsigned int tsg_end = 0;

		tsg_end = tsc->tsg_iser.bits.tsg_endsts;
		if (copy_to_user((struct tsc_version *)arg,
				  &(tsg_end), sizeof(tsg_end))) {
			return -EFAULT;
		}
		TSC_MSG("Get tsg end statu[%u]", tsg_end);

		break;
	}
	case TSCDEV_RESET_TSF:
	{
		volatile struct tsc_reg *tsc = tsc_devp->tsc_base;

		TSC_MSG("reset tsf");
		tsc->tsf0.control.bits.tsf_reset = 1;

		tsc->tsf0.control.bits.tsf_enable = 1;
		tsc->tsf0.control.bits.tsf_reset = 1;
		tsc->tsf0.param.bits.sync_mod = 1;

		tsc->tsf0.buffer_addr.dwval = 0x00;
		tsc->tsf0.buffer_read_ptr = 0x00;
		tsc->tsf0.buffer_write_ptr = 0x00;
		tsc->tsf0.buffer_status.dwval = 0x00;
		tsc->tsf0.buffer_status.bits.buffer_size = 0x40000;
		tsc->tsf0.decramble_work_index.dwval = 0x00;
		tsc->tsf0.pid_mask.dwval = 0x00;
		tsc->tsf0.channel_en.dwval = 0x0;
		tsc->tsf0.interrupt_status.bits.pcr_detect_int_en = 1;
		tsc->tsf0.interrupt_status.bits.channel_dma_int_en = 1;
		tsc->tsf0.interrupt_status.bits.fifo_overrun_int_en = 1;
		tsc->tsf0.interrupt_status.bits.channel_overlap_int_en = 1;
		tsc->tsf0.channle_dma_int_en.dwval = 0x0;
		tsc->tsf0.channle_overlay_int_en.dwval = 0x0;
		break;
	}
	case TSCDEV_SET_READ_PTR:
	{
		struct buffer_status status;
		volatile struct tsc_reg *tsc = tsc_devp->tsc_base;

		if (copy_from_user(&status, (void __user *)arg, sizeof(status))) {
			TSC_MSG("TSCDEV_SET_READ_PTR copy_from_user erro\n");
			return -EFAULT;
		}
		TSC_MSG("update readptr [%d] 0x%08x", status.chan_id, status.read_addr);

		tsc->tsf0.channle_index.bits.channle_index = status.chan_id;
		tsc->tsf0.buffer_read_ptr = status.read_addr;
		break;
	}
	case TSCDEV_SYNC_BUFFER:
	{
		break;
	}
	case TSCDEV_CONFIG_CHANNEL:
	{
		volatile struct tsc_reg *tsc = tsc_devp->tsc_base;
		struct chan_param param;

		if (copy_from_user(&param, (void __user *)arg, sizeof(param))) {
			TSC_MSG("TSCDEV_SET_TSG_BUFFER copy_from_user error\n");
			return -EFAULT;
		}

		TSC_MSG("enable input source \n");
		tsc->tsf0.control.bits.tsf_enable = 1;
		tsc->tsf0.param.bits.sync_mod = 1;

		/* select which tsf channel to config */
		tsc->tsf0.channle_index.bits.channle_index = param.chan_id;

		tsc->tsf0.buffer_addr.dwval = 0x00;
		tsc->tsf0.buffer_read_ptr = 0x00;
		tsc->tsf0.buffer_write_ptr = 0x00;
		tsc->tsf0.buffer_status.dwval = 0x00;

		tsc->tsf0.buffer_addr.dwval = param.buf_phy;
		/* 1/4 data buffer packet size trigger DMA interrupt */
		tsc->tsf0.buffer_status.bits.buffer_size_for_int = TSF_INTR_THRESHOLD;
		/* The actual length will be 0x10 more than the length of the write register */
		tsc->tsf0.buffer_status.bits.buffer_size = param.buf_size - 0x10;
		tsc->tsf0.channel_en.dwval |= (1 << param.chan_id);

		if (param.chan_pid == PID_MAX) {
			tsc->tsf0.pid_mask.dwval = 0x00;
		} else {
			tsc->tsf0.pid_mask.bits.pid_value = param.chan_pid;
			tsc->tsf0.pid_mask.bits.pid_mask = 0x1fff;
		}

		if (param.pes_en)
			tsc->tsf0.pes_en.dwval |= (1 << param.chan_id);
		else
			tsc->tsf0.pes_en.dwval &= ~(1 << param.chan_id);

		tsc->tsf0.interrupt_status.bits.pcr_detect_int_en = 1;
		tsc->tsf0.interrupt_status.bits.channel_dma_int_en = 1;
		tsc->tsf0.interrupt_status.bits.fifo_overrun_int_en = 1;
		tsc->tsf0.interrupt_status.bits.channel_overlap_int_en = 1;

		if (param.dma_inter_en)
			tsc->tsf0.channle_dma_int_en.dwval |= (1 << param.chan_id);
		else
			tsc->tsf0.channle_dma_int_en.dwval &= ~(1 << param.chan_id);

		tsc->tsf0.channle_overlay_int_en.dwval |= (1 << param.chan_id);
		break;
	}
	case TSCDEV_CLOSE_CHANNEL:
	{
		volatile struct tsc_reg *tsc = tsc_devp->tsc_base;
		struct chan_param param;

		if (copy_from_user(&param, (void __user *)arg, sizeof(param))) {
			TSC_MSG("TSCDEV_SET_TSG_BUFFER copy_from_user error\n");
			return -EFAULT;
		}
		TSC_MSG("close tsf channel");
		/* select which tsf channel to config */
		tsc->tsf0.channle_index.bits.channle_index = param.chan_id;
		tsc->tsf0.channle_dma_int_en.dwval &= ~(1 << param.chan_id);
		tsc->tsf0.channel_en.dwval &= ~(1 << param.chan_id);
		tsc->tsf0.control.bits.tsf_reset = 1;
		break;
	}
	default:
		TSC_MSG("invalid cmd!\n");
		ret = -EINVAL;
		break;
	}
	return ret;
}

/*
 * poll operateion for wait for TS irq
 */
unsigned int tscdev_poll(struct file *filp, struct poll_table_struct *wait)
{
	int mask = 0;

	poll_wait(filp, &tsc_devp->wq, wait);
	if (tsc_devp->irq_flag == 1)
		mask |= POLLIN | POLLRDNORM;
	return mask;
}

static int tscdev_open(struct inode *inode, struct file *filp)
{
	/* unsigned long clk_rate; */
	if (down_interruptible(&tsc_devp->sem)) {
		TSC_MSG("down interruptible failed!\n");
		return -ERESTARTSYS;
	}
	/* init other resource here */
	tsc_devp->irq_flag = 0;
	up(&tsc_devp->sem);
	nonseekable_open(inode, filp);
	TSC_INFO("Open tsc successfully");
	return 0;
}

static int tscdev_release(struct inode *inode, struct file *filp)
{
	if (down_interruptible(&tsc_devp->sem))
		return -ERESTARTSYS;
	sunxi_tsc_close_all_filters(tsc_devp);
	/* release other resource here */
	tsc_devp->irq_flag = 1;
	sunxi_tsc_unmap_ionphys(NULL, 1);
	up(&tsc_devp->sem);
	return 0;
}

void tscdev_vma_open(struct vm_area_struct *vma)
{
	TSC_INFO();
}

void tscdev_vma_close(struct vm_area_struct *vma)
{
	TSC_INFO();
}

static struct file_operations tscdev_fops = {
	.owner          = THIS_MODULE,
	.poll           = tscdev_poll,
	.open           = tscdev_open,
	.release        = tscdev_release,
	.llseek         = no_llseek,
	.unlocked_ioctl = tscdev_ioctl,
};

static int tscdev_init(struct platform_device *pdev)
{
	int ret = 0;
	int devno;
	struct device_node *node;
	struct resource *mem_res;
	dev_t dev;

	dev = 0;
	node = pdev->dev.of_node;
	if (!tsc_devp) {
		tsc_devp = kmalloc(sizeof(*tsc_devp), GFP_KERNEL);
		if (!tsc_devp) {
			TSC_MSG("malloc mem for tsc device err\n");
			ret = -ENOMEM;
			goto error0;
		}
	}

	memset(tsc_devp, 0, sizeof(*tsc_devp));
	tsc_devp->platform_dev = &pdev->dev;
	/* register or alloc the device number. */
	tsc_devp->major = TSCDEV_MAJOR;
	tsc_devp->minor = TSCDEV_MINOR;
	if (tsc_devp->major) {
		dev = MKDEV(tsc_devp->major, tsc_devp->minor);
		ret = register_chrdev_region(dev, 1, "ts0");
	} else {
		ret = alloc_chrdev_region(&dev, tsc_devp->minor, 1, "ts0");
		tsc_devp->major = MAJOR(dev);
		tsc_devp->minor = MINOR(dev);
	}
	if (ret < 0) {
		TSC_MSG("ts0: can't get major: %d.\n", tsc_devp->major);
		ret = -EINVAL;
		goto error0;
	}
	spin_lock_init(&tsc_devp->lock);
	mutex_init(&tsc_devp->lock_mem);
	AW_MEM_INIT_LIST_HEAD(&tsc_devp->list);

	/* get physical address */
	mem_res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
	if (!mem_res) {
		TSC_MSG("get memory resource failed\n");
		ret = -ENOMEM;
		goto error0;
	}
	tsc_devp->mapbase = mem_res->start;
	tsc_devp->irq = irq_of_parse_and_map(node, 0);
	if (tsc_devp->irq <= 0) {
		TSC_MSG("can not parse irq.\n");
		ret = -EINVAL;
		goto error0;
	}

	sema_init(&tsc_devp->sem, 1);
	init_waitqueue_head(&tsc_devp->wq);
	memset(&tsc_devp->iomap_addrs, 0, sizeof(tsc_devp->iomap_addrs));
	ret = devm_request_irq(&pdev->dev, tsc_devp->irq, sunxi_tsc_irq_handle, 0, "ts0", NULL);
	if (ret < 0) {
		TSC_MSG("request irq err\n");
		ret = -EINVAL;
		goto error0;
	}
	/* map for macc io space */
	tsc_devp->iomap_addrs.regs_macc = of_iomap(node, 0);
	tsc_devp->tsc_base = (struct tsc_reg *)tsc_devp->iomap_addrs.regs_macc;
	if (!tsc_devp->iomap_addrs.regs_macc) {
		TSC_MSG("tsc can't map registers.\n");
		ret = -EINVAL;
		goto error0;
	}
	/* init tsc hw clk */
	sunxi_tsc_hw_clk_init(pdev);
	/* Create char device */
	devno = MKDEV(tsc_devp->major, tsc_devp->minor);
	cdev_init(&tsc_devp->cdev, &tscdev_fops);
	tsc_devp->cdev.owner = THIS_MODULE;
	ret = cdev_add(&tsc_devp->cdev, devno, 1);
	if (ret) {
		TSC_MSG("err:%d add tscdev.", ret);
		ret = -EINVAL;
		goto error0;
	}
	tsc_devp->tsc_class = class_create(THIS_MODULE, "ts0");
	tsc_devp->dev = device_create(tsc_devp->tsc_class, NULL, devno, NULL, "ts0");
	if (sunxi_tsc_get_port_config(pdev) < 0) {
		TSC_ERR("get tsc port config failed!\n");
		ret = -EINVAL;
		goto error0;
	}
	if (sunxi_tsc_request_gpio(pdev)) {
		TSC_ERR("request tsc pio failed!\n");
		ret = -EINVAL;
		goto error0;
	}

	TSC_MSG("init succussful\n");
	return 0;

error0:
	kfree(tsc_devp);
	tsc_devp = NULL;
	return ret;
}

static void tscdev_exit(void)
{
	dev_t dev;

	if (tsc_devp->irq != 0) {
		TSC_MSG("should ummap irq[%d]...\n", tsc_devp->irq);
		devm_free_irq(tsc_devp->platform_dev, tsc_devp->irq, NULL);
	}

	iounmap(tsc_devp->iomap_addrs.regs_macc);

	/* Destroy char device */
	dev = MKDEV(tsc_devp->major, tsc_devp->minor);
	if (tsc_devp) {
		cdev_del(&tsc_devp->cdev);
		device_destroy(tsc_devp->tsc_class, dev);
		class_destroy(tsc_devp->tsc_class);
	}

	if ((!tsc_devp->mclk) || IS_ERR(tsc_devp->mclk)) {
		TSC_MSG("mclk handle is invalid.\n");
	} else {
		/* clk_disable_unprepare(tsc_devp->mclk); */
		/* ret = sunxi_tsc_disable_hw_clk();
		if (ret < 0) {
			TSC_ERR("tsc clk disable failed.\n");
		} */
		clk_put(tsc_devp->mclk);
		tsc_devp->mclk = NULL;
	}
	/* if (NULL == tsc_devp->pclk || IS_ERR(tsc_devp->pclk)) {
		TSC_MSG("parent pll clk handle is invalid.\n");
	} else {
		clk_put(tsc_devp->pclk);
	} */
	/* release ts pin */
	sunxi_tsc_disable_gpio();
	sunxi_tsc_release_gpio();
	unregister_chrdev_region(dev, 1);
	kfree(tsc_devp);
	tsc_devp = NULL;
}

#if IS_ENABLED(CONFIG_PM)
static int sw_tsc_suspend(struct platform_device *pdev, pm_message_t state)
{
	int ret = 0;

	ret = sunxi_tsc_disable_gpio();
	if (ret < 0) {
		TSC_MSG("tsc release gpio failed!\n");
		return -EFAULT;
	}
	ret = sunxi_tsc_disable_hw_clk();
	if (ret < 0) {
		TSC_ERR("tsc clk disable failed!\n");
		return -EFAULT;
	}
	TSC_MSG("standby suspend succeed!\n");
	return 0;
}

static int sw_tsc_resume(struct platform_device *pdev)
{
	int ret = 0;
	ret = sunxi_tsc_enable_hw_clk();
	if (ret < 0) {
		TSC_ERR("tsc clk enable failed!\n");
		return -EFAULT;
	}
	ret = sunxi_tsc_request_gpio(pdev);
	if (ret < 0) {
		TSC_ERR("request tsc pio failed!\n");
		return -EFAULT;
	}
	TSC_MSG("standby resume succeed!\n");
	return 0;
}
#endif

static int sunxi_tsc_remove(struct platform_device *pdev)
{
	tscdev_exit();
	return 0;
}

static int sunxi_tsc_probe(struct platform_device *pdev)
{
	TSC_MSG("%s()", __func__);
	tscdev_init(pdev);
	return 0;
}

static struct platform_driver sunxi_tsc_driver = {
	.probe = sunxi_tsc_probe,
	.remove = sunxi_tsc_remove,
#if IS_ENABLED(CONFIG_PM)
	.suspend = sw_tsc_suspend,
	.resume  = sw_tsc_resume,
#endif
	.driver  = {
		.name = "ts0",
		.owner = THIS_MODULE,
		.of_match_table = sunxi_tsc_match,
	},
};

static int __init sunxi_tsc_init(void)
{
	int ret;
	ret = platform_driver_register(&sunxi_tsc_driver);
	return ret;
}

static void __exit sunxi_tsc_exit(void)
{
	platform_driver_unregister(&sunxi_tsc_driver);
}

module_init(sunxi_tsc_init);
module_exit(sunxi_tsc_exit);
MODULE_AUTHOR("Allwinner MPD Group");
MODULE_DESCRIPTION("User mode tsc device interface");
MODULE_LICENSE("GPL");
MODULE_VERSION("0.0.1");
MODULE_ALIAS("platform:tsc-sunxi");
