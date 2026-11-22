// SPDX-License-Identifier: GPL-2.0-or-later
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Copyright (c) 2007-2018 Allwinnertech Co., Ltd.
 *
 * This software is licensed under the terms of the GNU General Public
 * License version 2, as published by the Free Software Foundation, and
 * may be copied, vepstributed, and movepfied under those terms.
 *
 * This program is vepstributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 * GNU General Public License for more details.
 */
#include "common/vep_debug.h"
#include <linux/kernel.h>
#include <linux/module.h>
#include <linux/interrupt.h>
#include <linux/platform_device.h>
#include <linux/fs.h>
#include <linux/cdev.h>
#include <linux/slab.h>
#include <linux/of.h>
#include <linux/clk.h>
#include <linux/reset.h>
#include <linux/of_irq.h>
#include <linux/of_address.h>
#include <linux/pm_runtime.h>
#include <linux/version.h>
#include <linux/delay.h>
#include <linux/types.h>
#include <linux/device.h>
#include <linux/mutex.h>
#include <linux/mm.h>
#include <linux/list.h>
#include "sunxi_vep.h"
#include "lowlevel_v100/vep100.h"
#include "vep_base.h"
#include "common/vep_utils.h"

#define VEP_MODULE_NAME "vep"
#define TAG "[vep]"

#define VEP_VERSION_MAJOR 1
#define VEP_VERSION_MINOR 0
#define VEP_VERSION_PATCHLEVEL 0

#define VEP_REG_TOP_BASE			(0x0)
#define VEP_REG_TOP_IRQ_STATUS		(VEP_REG_TOP_BASE + 0x30)

struct iomap_para {
	resource_size_t vep_reg_start;
	unsigned long reg_size;
};

struct vep_driver_data {
	dev_t devt;
	struct cdev pcdev;
	struct class *pclass;
	struct device *pdev;
	struct device *dev;

	void __iomem *reg_base;
	struct iomap_para iomap_addrs;
	u32  irq_no[2];
	struct clk *clk_source;
	struct clk *clk_bus;
	struct clk *iclk;
	int iclk_freq;  /* clk frequence */
	struct reset_control *rst_bus_vep;
	struct reset_control *rst_bus_video0;

	struct mutex mlock;
	struct list_head clients;
	int client_cnt;
	bool dev_enable;
	/* struct di_client *pre_client; */
	bool need_apply_fixed_para;

	spinlock_t queue_lock;
	u32 front;
	u32 task_cnt;  /* client task count in queue */
	int master_id;
	unsigned int irq_flag;  /* flag of tsc driver irq generated */
	wait_queue_head_t wait;

	struct list_head dma_mappings;
	struct mutex dma_mappings_lock;
} *vep_drvdata;

struct vep_mapped_buf *reg_memory;

/* DMA buffer mapping management */
struct vep_dma_mapping {
	struct list_head list;
	int fd;
	struct vep_dma_item *item;
	phys_addr_t phy_addr;
};

struct vep_info {
	/* each object will bind a new file handler */
	struct vep_driver_data *vep_devp;
};

/* extern const char *__clk_get_name(const struct clk *clk); */
static int vep_init_hw(struct vep_driver_data *drvdata, bool rcq_en);
static int vep_deinit_hw(void);

/* DMA buffer mapping management functions */
static int vep_add_dma_mapping(struct vep_driver_data *drvdata, int fd)
{
	struct vep_dma_mapping *mapping;
	struct vep_dma_item *item;
	phys_addr_t phy_addr;

	/* Call vep_dma_buf_self_map to get the dma_item */
	item = vep_dma_buf_self_map(fd, DMA_BIDIRECTIONAL);
	if (!item) {
		VEP_ERR("vep_dma_buf_self_map failed for fd %d\n", fd);
		return -EINVAL;
	}

	phy_addr = item->dma_addr;

	mutex_lock(&drvdata->dma_mappings_lock);

	/* Verify physical address consistency with existing mappings */
	list_for_each_entry(mapping, &drvdata->dma_mappings, list) {
		if (mapping->fd == fd) {
			if (mapping->phy_addr != phy_addr) {
				mutex_unlock(&drvdata->dma_mappings_lock);
				VEP_ERR("fd %d mapped to different phy_addr: old=0x%llx, new=0x%llx\n",
					fd, mapping->phy_addr, phy_addr);
				vep_dma_buf_self_unmap(item);
				return -EINVAL;
			}
			/* fd already exists with same phy_addr, this should not happen */
			mutex_unlock(&drvdata->dma_mappings_lock);
			VEP_ERR("fd %d already mapped to same phy_addr\n", fd);
			vep_dma_buf_self_unmap(item);
			return -EEXIST;
		}
	}

	/* Create new mapping entry */
	mapping = kzalloc(sizeof(*mapping), GFP_KERNEL);
	if (!mapping) {
		mutex_unlock(&drvdata->dma_mappings_lock);
		vep_dma_buf_self_unmap(item);
		return -ENOMEM;
	}

	mapping->fd = fd;
	mapping->item = item;
	mapping->phy_addr = phy_addr;
	list_add_tail(&mapping->list, &drvdata->dma_mappings);
	mutex_unlock(&drvdata->dma_mappings_lock);

	return 0;
}

static struct vep_dma_item *vep_find_dma_mapping(struct vep_driver_data *drvdata, int fd)
{
	struct vep_dma_mapping *mapping;
	struct vep_dma_item *item = NULL;

	mutex_lock(&drvdata->dma_mappings_lock);
	list_for_each_entry(mapping, &drvdata->dma_mappings, list) {
		if (mapping->fd == fd) {
			item = mapping->item;
			break;
		}
	}
	mutex_unlock(&drvdata->dma_mappings_lock);

	return item;
}

static int vep_remove_dma_mapping(struct vep_driver_data *drvdata, int fd)
{
	struct vep_dma_mapping *mapping;
	struct vep_dma_mapping *tmp;
	int found = 0;

	mutex_lock(&drvdata->dma_mappings_lock);
	list_for_each_entry_safe(mapping, tmp, &drvdata->dma_mappings, list) {
		if (mapping->fd == fd) {
			vep_dma_buf_self_unmap(mapping->item);
			list_del(&mapping->list);
			kfree(mapping);
			found = 1;
			break;
		}
	}
	mutex_unlock(&drvdata->dma_mappings_lock);

	return found ? 0 : -ENOENT;
}

static void vep_cleanup_dma_mappings(struct vep_driver_data *drvdata)
{
	struct vep_dma_mapping *mapping;
	struct vep_dma_mapping *tmp;
	int count = 0;

	mutex_lock(&drvdata->dma_mappings_lock);
	list_for_each_entry_safe(mapping, tmp, &drvdata->dma_mappings, list) {
		if (mapping->item)
			vep_dma_buf_self_unmap(mapping->item);

		list_del(&mapping->list);
		kfree(mapping);
		count++;
	}
	mutex_unlock(&drvdata->dma_mappings_lock);

	VEP_INFO("Cleanup %d DMA mappings\n", count);
}

int vep_drv_get_version(struct vep_version *version)
{
	if (version) {
		version->version_major = VEP_VERSION_MAJOR;
		version->version_minor = VEP_VERSION_MINOR;
		version->version_patchlevel = VEP_VERSION_PATCHLEVEL;
		/* version->ip_version = vep_dev_get_ip_version();
		vep_dev_debug_reg(); */
		return 0;
	}
	return -EINVAL;
}

static int vep_clk_enable(struct vep_driver_data *drvdata)
{
	long rate = 0;
	int ret = 0;

	VEP_INFO("vep_clk_enable");
	if (!IS_ERR_OR_NULL(drvdata->iclk) &&
		!IS_ERR_OR_NULL(drvdata->clk_bus) &&
		!IS_ERR_OR_NULL(drvdata->rst_bus_vep) &&
		!IS_ERR_OR_NULL(drvdata->rst_bus_video0)) {
		ret = reset_control_deassert(drvdata->rst_bus_video0);
		if (ret) {
			VEP_ERR("reset_control_deassert bus_video0 failed");
			return -1;
		}

		ret = reset_control_deassert(drvdata->rst_bus_vep);
		if (ret) {
			VEP_ERR("reset_control_deassert bus_vep failed");
			return -1;
		}

		rate = clk_round_rate(drvdata->iclk, drvdata->iclk_freq);
		if (clk_set_rate(drvdata->iclk, rate)) {
			VEP_ERR("clk_set_rate failed");
			return -1;
		}

		/**
		VEP_INFO("vep clk_freq=%u iclk(%s) clk_bus(%s)\n",
			(unsigned int)clk_get_rate(drvdata->iclk),
			__clk_get_name(drvdata->iclk),
			__clk_get_name(drvdata->clk_bus));
		*/

		ret = clk_prepare_enable(drvdata->clk_bus);
		if (ret) {
			VEP_ERR("clk_prepare_enable clk_bus failed");
			return -1;
		}

		ret = clk_prepare_enable(drvdata->iclk);
		if (ret) {
			VEP_ERR("clk_prepare_enable iclk failed!\n");
			return ret;
		}
	} else {
		VEP_ERR("vep clk handle is invalid for enable\n");
		return -1;
	}
	return 0;
}

static int vep_clk_disable(struct vep_driver_data *drvdata)
{
	int ret;

	VEP_INFO("%s\n", __func__);
	if (!IS_ERR_OR_NULL(drvdata->iclk) &&
		!IS_ERR_OR_NULL(drvdata->clk_bus) &&
		!IS_ERR_OR_NULL(drvdata->rst_bus_vep) &&
		!IS_ERR_OR_NULL(drvdata->rst_bus_video0)) {

		clk_disable_unprepare(drvdata->iclk);
		clk_disable_unprepare(drvdata->clk_bus);

		ret = reset_control_assert(drvdata->rst_bus_vep);
		if (ret) {
			VEP_ERR("reset_control_assert rst_bus_vep failed");
			return -1;
		}

		ret = reset_control_assert(drvdata->rst_bus_video0);
		if (ret) {
			VEP_ERR("reset_control_assert rst_bus_video0 failed");
			return -1;
		}
	} else {
		VEP_ERR("vep clk handle is invalid!");
		return -1;
	}

	return 0;
}

static int vep_check_enable_device_locked(struct vep_driver_data *drvdata)
{
	/* int ret = 0; */

	VEP_INFO("client_cnt=%d, dev_en=%d\n",
			drvdata->client_cnt, drvdata->dev_enable);

	if (drvdata->dev_enable == false) {
		vep_clk_enable(drvdata);
		drvdata->dev_enable = true;
	} else {
		vep_clk_disable(drvdata);
		drvdata->dev_enable = false;
	}

	return 0;
}

/* unload resources of vep device */
static void vep_unload_resource(struct vep_driver_data *drvdata)
{
	if (drvdata->reg_base)
		iounmap(drvdata->reg_base);

	if (drvdata->irq_no[0] != 0) {
		VEP_DEBUG(TAG "should ummap irq0[%d]...\n", drvdata->irq_no[0]);
		devm_free_irq(drvdata->dev, drvdata->irq_no[0], drvdata);
	}

	if (drvdata->irq_no[1] != 0) {
		VEP_DEBUG(TAG "should ummap irq1[%d]...\n", drvdata->irq_no[1]);
		devm_free_irq(drvdata->dev, drvdata->irq_no[1], drvdata);
	}
}

static int vep_check_irq_finish_status(struct vep_driver_data *drvdata, vep_domain_t domain)
{
	u32 *reg_irq_status = (u32 *)((char *)(drvdata->reg_base) +
			VEP_REG_TOP_IRQ_STATUS);
	u32 reg_val = readl(reg_irq_status);
	u32 status = reg_val;

	if (domain == DOMAIN_FE)
		reg_val &= VEP_IRQ_STATE_FE_FINISH;
	else
		reg_val &= VEP_IRQ_STATE_BE_FINISH;

	if (domain == DOMAIN_FE) {
		status = status & VEP_IRQ_STATE_FE_MASK;
		writel(status, reg_irq_status);
	} else {
		status = status & VEP_IRQ_STATE_BE_MASK;
		writel(status, reg_irq_status);
	}

	return reg_val;
}

static irqreturn_t vep_irq_fe_handler(int irq, void *dev_id)
{
	struct vep_driver_data *drvdata = (struct vep_driver_data *)dev_id;
	unsigned long flags = 0;

	if (vep_check_irq_finish_status(drvdata, DOMAIN_FE)) {
		spin_lock_irqsave(&drvdata->queue_lock, flags);
		drvdata->irq_flag = 1;
		spin_unlock_irqrestore(&drvdata->queue_lock, flags);
		wake_up_interruptible(&drvdata->wait);
	}
	return IRQ_HANDLED;
}

static irqreturn_t vep_irq_be_handler(int irq, void *dev_id)
{
	struct vep_driver_data *drvdata = (struct vep_driver_data *)dev_id;
	unsigned long flags = 0;

	if (vep_check_irq_finish_status(drvdata, DOMAIN_BE)) {
		spin_lock_irqsave(&drvdata->queue_lock, flags);
		drvdata->irq_flag = 1;
		spin_unlock_irqrestore(&drvdata->queue_lock, flags);
		wake_up_interruptible(&drvdata->wait);
	}
	return IRQ_HANDLED;
}

/* parse and load resources of vep device */
static int vep_parse_dt(struct platform_device *pdev,
				struct vep_driver_data *drvdata)
{
	int ret = 0;
	struct resource res;
	struct device_node *node = pdev->dev.of_node;

	memset(&drvdata->iomap_addrs, 0, sizeof(drvdata->iomap_addrs));
	ret = of_address_to_resource(node, 0, &res);
	if (ret) {
		VEP_ERR("parse device node resource failed\n");
		return -1;
	}
	drvdata->iomap_addrs.vep_reg_start = res.start;
	drvdata->iomap_addrs.reg_size = resource_size(&res);
	VEP_ERR("reg size is 0x%lx", drvdata->iomap_addrs.reg_size);

	drvdata->iclk = of_clk_get(node, 0);
	if (IS_ERR_OR_NULL(drvdata->iclk)) {
		VEP_ERR("get vep clock failed!\n");
		ret = -1;
		if (IS_ERR(drvdata->iclk))
			ret = PTR_ERR(drvdata->iclk);
		goto err_out;
	}

	drvdata->clk_bus = of_clk_get(node, 1);
	if (IS_ERR_OR_NULL(drvdata->clk_bus)) {
		VEP_ERR("get clk bus clock failed!\n");
		ret = -1;
		if (IS_ERR(drvdata->clk_bus))
			ret = PTR_ERR(drvdata->clk_bus);
		goto err_out;
	}

	ret = of_property_read_u32(node, "clock-frequency", &drvdata->iclk_freq);
	if (ret) {
		VEP_ERR("Failed to get vep clock frequency\n");
		goto err_out;
	}

	/* reset control */
	drvdata->rst_bus_vep = devm_reset_control_get(&pdev->dev, "rst_bus_vep");
	if (IS_ERR(drvdata->rst_bus_vep)) {
		VEP_ERR("get vep bus reset control failed!\n");
		ret = -1;
		if (IS_ERR(drvdata->rst_bus_vep))
			ret = PTR_ERR(drvdata->rst_bus_vep);
		goto err_out;
	}

	drvdata->rst_bus_video0 = devm_reset_control_get(&pdev->dev, "rst_bus_video0");
	if (IS_ERR(drvdata->rst_bus_video0)) {
		VEP_ERR("get VideoOut0 Bus reset control failed!\n");
		ret = -1;
		if (IS_ERR(drvdata->rst_bus_video0))
			ret = PTR_ERR(drvdata->rst_bus_video0);
		goto err_out;
	}

	/* irq */
	drvdata->irq_no[0] = irq_of_parse_and_map(node, 0);
	if (drvdata->irq_no[0] == 0) {
		VEP_ERR("platform_get_irq 0 failed!\n");
		ret = -EINVAL;
		goto err_out;
	} else {
		ret = devm_request_irq(&pdev->dev, drvdata->irq_no[0],
					vep_irq_fe_handler, 0,
					dev_name(&pdev->dev), drvdata);
		if (ret) {
			VEP_ERR("devm_request_irq 0 failed\n");
			goto err_out;
		}
	}

	drvdata->irq_no[1] = irq_of_parse_and_map(node, 1);
	if (drvdata->irq_no[1] == 0) {
		VEP_ERR("platform_get_irq 1 failed!\n");
		ret = -EINVAL;
		goto err_out;
	} else {
		ret = devm_request_irq(&pdev->dev, drvdata->irq_no[1],
					vep_irq_be_handler, 0,
					dev_name(&pdev->dev), drvdata);
		if (ret) {
			VEP_ERR("devm_request_irq 1 failed\n");
			goto err_out;
		}
	}

	VEP_DEBUG(TAG "vep irq_no=%u %u\n", drvdata->irq_no[0], drvdata->irq_no[1]);

	/* reg */
	drvdata->reg_base = of_iomap(node, 0);
	if (!drvdata->reg_base) {
		VEP_ERR("of_iomap failed\n");
		ret =  -ENOMEM;
		goto err_out;
	}
	VEP_DEBUG(TAG "vep reg_base=0x%p\n", drvdata->reg_base);

err_out:
	return ret;
}

long vep_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
{
	/* struct cedar_dev *devp; */
	struct vep_info *info;
	struct vep_driver_data *drvdata;

	info = file->private_data;
	drvdata = info->vep_devp;

	switch (cmd) {
	case VEP_IOC_SET_PARAM: {
		struct init_para_vep para;
		struct vep_dma_item *dma_item[16] = {NULL};
		void *in_pic_cur_vaddr = NULL;
		void *tnr_vaddr = NULL;
		/* struct iosys_map map[2]; */
		int ret, i, buffer_num;
		u64 wait4finish = 0;

		if (copy_from_user(&para, (void __user *)arg, sizeof(para))) {
			VEP_DEBUG("VEP_IOC_SET_PARAM copy_from_user erro\n");
			return -EFAULT;
		}

		buffer_num = ARRAY_SIZE(dma_item);

		VEP_ERR("para src(%dx%d) feFormat=%d sizeof(%lu) be_en=%d\n"
			"dmafd in_pic_cur %d  in_pic_pre %d in_flag %d out_lcestat_buf %d\n"
			"out_frmstat_buf %d  out_pic_fe %d out_flag %d\n"
			"tnr_buf[0] %d tnr_buf[1] %d\n"
			"flag_buf[0] %d flag_buf[1] %d\n"
			"in_mv %d out_mv %d buffer_num %d\n"
			"out_pic_be %d in_snrldr %d out_snrldr %d in_snrgrad %d out_snrgrad %d\n"
			"lce_map %d rcq_en %d start_mode %d\n",
			para.src_w, para.src_h,
			para.feFormat, sizeof(para), para.be_en,
			para.in_pic_cur.dmafd, para.in_pic_pre.dmafd,
			para.in_flag.dmafd, para.out_lcestat_buf.dmafd,
			para.out_frmstat_buf.dmafd, para.out_pic_fe.dmafd, para.out_flag.dmafd,
			para.tnr_buf[0].dmafd, para.tnr_buf[1].dmafd,
			para.flag_buf[0].dmafd, para.flag_buf[1].dmafd,
			para.in_mv.dmafd, para.out_mv.dmafd, buffer_num,
			para.out_pic_be.dmafd, para.in_snrldr.dmafd, para.out_snrldr.dmafd,
			para.in_snrgrad.dmafd, para.out_snrgrad.dmafd,
			para.lce_map.dmafd, para.rcq_en, para.start_mode);

		ret = vep_init_hw(drvdata, para.rcq_en);
		if (ret) {
			VEP_ERR("vep_init_hw fail, exit process");
			return -EFAULT;
		}

		if (para.in_pic_cur.dmafd >= 0) {
			dma_item[0] = vep_dma_buf_self_map(para.in_pic_cur.dmafd, DMA_BIDIRECTIONAL);
			if (!dma_item[0]) {
				VEP_ERR("vep_dma_buf_self_map for in_pic_cur fail");
				return -EINVAL;
			}
			para.in_pic_cur.phy = dma_item[0]->dma_addr;

			/* ret = dma_buf_vmap(dma_item[0]->buf, &map[0]);
			in_pic_cur_vaddr = map[0].vaddr;
			if (ret) {
				VEP_ERR("dma_buf_vmap for in_pic_cur fail");
				return -EINVAL;
			} */
			VEP_ERR("in_pic_cur dma_addr=0x%llx vmap_addr=0x%p", dma_item[0]->dma_addr, in_pic_cur_vaddr);
		}

		if (para.in_pic_pre.dmafd >= 0) {
			dma_item[1] = vep_dma_buf_self_map(para.in_pic_pre.dmafd, DMA_BIDIRECTIONAL);
			if (!dma_item[1]) {
				VEP_ERR("vep_dma_buf_self_map for in_pic_pre fail\n");
				return -EINVAL;
			}
			para.in_pic_pre.phy = dma_item[1]->dma_addr;
			VEP_ERR("in_pic_pre dma_addr=0x%llx", para.in_pic_pre.phy);
		}

		if (para.in_flag.dmafd >= 0) {
			dma_item[2] = vep_dma_buf_self_map(para.in_flag.dmafd, DMA_BIDIRECTIONAL);
			if (!dma_item[2]) {
				VEP_ERR("vep_dma_buf_self_map for in_flag fail\n");
				return -EINVAL;
			}
			para.in_flag.phy = dma_item[2]->dma_addr;
			VEP_ERR("in_flag dma_addr=0x%llx", para.in_flag.phy);
		}

		if (para.out_lcestat_buf.dmafd >= 0) {
			dma_item[3] = vep_dma_buf_self_map(para.out_lcestat_buf.dmafd, DMA_BIDIRECTIONAL);
			if (!dma_item[3]) {
				VEP_ERR("vep_dma_buf_self_map for out_lcestat_buf fail\n");
				return -EINVAL;
			}
			para.out_lcestat_buf.phy = dma_item[3]->dma_addr;
			VEP_ERR("out_lcestat_buf dma_addr=0x%llx", para.out_lcestat_buf.phy);
		}

		if (para.out_frmstat_buf.dmafd >= 0) {
			dma_item[4] = vep_dma_buf_self_map(para.out_frmstat_buf.dmafd, DMA_BIDIRECTIONAL);
			if (!dma_item[4]) {
				VEP_ERR("vep_dma_buf_self_map for out_frmstat_buf fail\n");
				return -EINVAL;
			}
			para.out_frmstat_buf.phy = dma_item[4]->dma_addr;
			VEP_ERR("out_frmstat_buf dma_addr=0x%llx", para.out_frmstat_buf.phy);
		}

		if (para.out_pic_fe.dmafd >= 0) {
			dma_item[5] = vep_dma_buf_self_map(para.out_pic_fe.dmafd, DMA_BIDIRECTIONAL);
			if (!dma_item[5]) {
				VEP_ERR("vep_dma_buf_self_map for out_pic_fe fail\n");
				return -EINVAL;
			}
			para.out_pic_fe.phy = dma_item[5]->dma_addr;

			/* ret = dma_buf_vmap(dma_item[5]->buf, &map[2]);
			tnr_vaddr = map[2].vaddr;
			if (ret) {
				VEP_ERR("dma_buf_vmap for out_pic_fe fail\n");
				return -EINVAL;
			} */
			VEP_ERR("out_pic_fe dma_addr=0x%llx vmap_addr=0x%p", dma_item[5]->dma_addr, tnr_vaddr);
		}

		if (para.out_flag.dmafd >= 0) {
			dma_item[6] = vep_dma_buf_self_map(para.out_flag.dmafd, DMA_BIDIRECTIONAL);
			if (!dma_item[6]) {
				VEP_ERR("vep_dma_buf_self_map for out_flag fail\n");
				return -EINVAL;
			}
			para.out_flag.phy = dma_item[6]->dma_addr;
			VEP_ERR("out_flag dma_addr=0x%llx", para.out_flag.phy);
		}

		if (para.out_pic_be.dmafd >= 0) {
			dma_item[7] = vep_dma_buf_self_map(para.out_pic_be.dmafd, DMA_BIDIRECTIONAL);
			if (!dma_item[7]) {
				VEP_ERR("vep_dma_buf_self_map for out_pic_be fail\n");
				return -EINVAL;
			}
			para.out_pic_be.phy = dma_item[7]->dma_addr;
			VEP_ERR("out_pic_be dma_addr=0x%llx", para.out_pic_be.phy);
		}

		if (para.snrstat_buf.dmafd >= 0) {
			dma_item[8] = vep_dma_buf_self_map(para.snrstat_buf.dmafd, DMA_BIDIRECTIONAL);
			if (!dma_item[8]) {
				VEP_ERR("vep_dma_buf_self_map for snrstat_buf fail\n");
				return -EINVAL;
			}
			para.snrstat_buf.phy = dma_item[8]->dma_addr;
			VEP_ERR("snrstat_buf dma_addr=0x%llx", para.snrstat_buf.phy);
		}

		if (para.in_mv.dmafd >= 0) {
			dma_item[9] = vep_dma_buf_self_map(para.in_mv.dmafd, DMA_BIDIRECTIONAL);
			if (!dma_item[9]) {
				VEP_ERR("vep_dma_buf_self_map for in_mv fail\n");
				return -EINVAL;
			}
			para.in_mv.phy = dma_item[9]->dma_addr;
			VEP_ERR("in_mv dma_addr=0x%llx", para.in_mv.phy);
		}

		if (para.out_mv.dmafd >= 0) {
			dma_item[10] = vep_dma_buf_self_map(para.out_mv.dmafd, DMA_BIDIRECTIONAL);
			if (!dma_item[10]) {
				VEP_ERR("vep_dma_buf_self_map for out_mv fail\n");
				return -EINVAL;
			}
			para.out_mv.phy = dma_item[10]->dma_addr;
			VEP_ERR("out_mv dma_addr=0x%llx", para.out_mv.phy);
		}

		if (para.in_snrldr.dmafd >= 0) {
			dma_item[11] = vep_dma_buf_self_map(para.in_snrldr.dmafd, DMA_BIDIRECTIONAL);
			if (!dma_item[11]) {
				VEP_ERR("vep_dma_buf_self_map for in_snrldr fail\n");
				return -EINVAL;
			}
			para.in_snrldr.phy = dma_item[11]->dma_addr;
			VEP_ERR("in_snrldr dma_addr=0x%llx", para.in_snrldr.phy);
		}

		if (para.out_snrldr.dmafd >= 0) {
			dma_item[12] = vep_dma_buf_self_map(para.out_snrldr.dmafd, DMA_BIDIRECTIONAL);
			if (!dma_item[12]) {
				VEP_ERR("vep_dma_buf_self_map for out_snrldr fail\n");
				return -EINVAL;
			}
			para.out_snrldr.phy = dma_item[12]->dma_addr;
			VEP_ERR("out_snrldr dma_addr=0x%llx", para.out_snrldr.phy);
		}

		if (para.in_snrgrad.dmafd >= 0) {
			dma_item[13] = vep_dma_buf_self_map(para.in_snrgrad.dmafd, DMA_BIDIRECTIONAL);
			if (!dma_item[13]) {
				VEP_ERR("vep_dma_buf_self_map for in_snrgrad fail\n");
				return -EINVAL;
			}
			para.in_snrgrad.phy = dma_item[13]->dma_addr;
			VEP_ERR("in_snrgrad dma_addr=0x%llx", para.in_snrgrad.phy);
		}

		if (para.out_snrgrad.dmafd >= 0) {
			dma_item[14] = vep_dma_buf_self_map(para.out_snrgrad.dmafd, DMA_BIDIRECTIONAL);
			if (!dma_item[14]) {
				VEP_ERR("vep_dma_buf_self_map for out_snrgrad fail\n");
				return -EINVAL;
			}
			para.out_snrgrad.phy = dma_item[14]->dma_addr;
			VEP_ERR("out_snrgrad dma_addr=0x%llx", para.out_snrgrad.phy);
		}

		if (para.lce_map.dmafd >= 0) {
			dma_item[15] = vep_dma_buf_self_map(para.lce_map.dmafd, DMA_BIDIRECTIONAL);
			if (!dma_item[15]) {
				VEP_ERR("vep_dma_buf_self_map for lce_map fail\n");
				return -EINVAL;
			}
			para.lce_map.phy = dma_item[15]->dma_addr;
			VEP_ERR("lce_map dma_addr=0x%llx", para.lce_map.phy);
		}
		/* memcpy(tnr_vaddr, in_pic_cur_vaddr, para.src_h * para.src_w * 2); */

		if (!para.be_en) {
			struct vep_mem *flag_buf[2] = {NULL};
			struct vep_mem *mv_buf[2] =  {NULL};

			VEP_ERR("start to vep_dev_set_fb");
			vep_dev_set_fb(&para);
			vep_fe_set_statwb(para.out_frmstat_buf.phy);

			/* set Pitch and buffer of Flag and MV */
			flag_buf[0] = &para.in_flag;
			flag_buf[1] = &para.out_flag;
			mv_buf[0] = &para.in_mv;
			mv_buf[1] = &para.out_mv;
			vep_fe_setenv(flag_buf, mv_buf);

			VEP_ERR("start to vep_start_process");
			vep_start_process(false, para.rcq_en, para.start_mode, para.src_w, para.src_h);

			wait4finish = 5 * 1000000000UL;
			ret = wait_event_interruptible_hrtimeout(drvdata->wait,
									drvdata->irq_flag,
									ns_to_ktime(wait4finish));
			if (!ret && !drvdata->irq_flag) {
				VEP_ERR("VEP FE irq Timeout");
			} else {
				drvdata->irq_flag = 0;
				VEP_ERR("VEP FE irq Success");
			}
		} else {
			struct vep_mem *flag_buf = NULL;
			struct vep_mem *mv_buf = NULL;
			struct vep_mem *snrldr_buf[2] = {NULL};
			struct vep_mem *snrgrad_buf[2] =  {NULL};
			struct vep_mem *lcemap_buf = NULL;

			VEP_ERR("start to vep_dev_set_fb");
			vep_dev_set_fb(&para);

			/* set BE WB buffer */
		vep_be_set_statwb(para.snrstat_buf.phy);
		vep_fe_set_statwb(para.out_frmstat_buf.phy); /* soft alg need */

		/* set Pitch and buffer of Flag and MV */
			flag_buf = &para.in_flag;
			mv_buf = &para.in_mv;
			snrldr_buf[0] = &para.in_snrldr;
			snrldr_buf[1] = &para.out_snrldr;
			snrgrad_buf[0] = &para.in_snrgrad;
			snrgrad_buf[1] = &para.out_snrgrad;
			lcemap_buf = &para.lce_map;
			vep_be_setenv(flag_buf, mv_buf, snrldr_buf, snrgrad_buf, lcemap_buf);

			VEP_ERR("start to vep_start_process be");
			vep_start_process(true, para.rcq_en, para.start_mode, para.src_w, para.src_h);

			wait4finish = 10 * 1000000000UL;
			ret = wait_event_interruptible_hrtimeout(drvdata->wait,
									drvdata->irq_flag,
									ns_to_ktime(wait4finish));
			if (!ret && !drvdata->irq_flag) {
				VEP_ERR("VEP BE irq Timeout ret=%d irq=%d", ret, drvdata->irq_flag);
			} else {
				drvdata->irq_flag = 0;
				VEP_ERR("VEP BE irq Success");
			}
		}

		for (i = 0; i < buffer_num; i++)
			vep_dma_buf_self_unmap(dma_item[i]);

		vep_deinit_hw();

		VEP_ERR(TAG "VEP_IOC_SET_PARAM done");
		break;
	}
	case VEP_IOC_FE_PROCESS:
		VEP_ERR(TAG "VEP_IOC_FE_PROCESS");
		break;
	case VEP_IOC_MAP_DMA_BUF: {
		struct dma_buf_param parm;
		struct vep_dma_item *dma_item;
		int ret;

		if (copy_from_user(&parm, (void __user *)arg, sizeof(parm))) {
			VEP_ERR("VEP_IOC_MAP_DMA_BUF copy_from_user erro\n");
			return -EFAULT;
		}

		/* First check if mapping for this fd already exists */
		dma_item = vep_find_dma_mapping(drvdata, parm.fd);
		if (dma_item) {
			/* fd already has mapping, return physical address directly */
			VEP_INFO("fd %d already mapped, returning existing phy_addr\n", parm.fd);
		} else {
			/* fd has no mapping, call vep_add_dma_mapping to create it */
			ret = vep_add_dma_mapping(drvdata, parm.fd);
			if (ret < 0) {
				VEP_ERR("VEP_IOC_MAP_DMA_BUF add dma mapping fail\n");
				return ret;
			}
			/* Get the newly created mapping */
			dma_item = vep_find_dma_mapping(drvdata, parm.fd);
			if (!dma_item) {
				VEP_ERR("VEP_IOC_MAP_DMA_BUF failed to find newly created mapping\n");
				return -EFAULT;
			}
		}

		parm.phy_addr = dma_item->dma_addr;

		if (copy_to_user((void __user *)arg, &parm, sizeof(parm))) {
			VEP_ERR("VEP_IOC_MAP_DMA_BUF copy_to_user error\n");
			/* If copy_to_user fails, cleanup the newly created mapping */
			if (dma_item && vep_find_dma_mapping(drvdata, parm.fd)) {
				/* This was a new mapping, need to cleanup */
				vep_remove_dma_mapping(drvdata, parm.fd);
			}
			return -EFAULT;
		}

		VEP_INFO("VEP_IOC_MAPDMA_BUF: mapped fd=%d to phy_addr=0x%llx\n", parm.fd, (unsigned long long)parm.phy_addr);
		break;
	}
	case VEP_IOC_UNMAP_DMA_BUF: {
		struct dma_buf_param parm;
		struct vep_dma_item *dma_item;
		int ret;

		if (copy_from_user(&parm, (void __user *)arg, sizeof(parm))) {
			VEP_ERR("VEP_IOC_UNMAP_DMA_BUF copy_from_user error\n");
			return -EFAULT;
		}

		dma_item = vep_find_dma_mapping(drvdata, parm.fd);
		if (!dma_item) {
			VEP_ERR("VEP_IOC_UNMAP_DMA_BUF: fd=%d not found in mappings\n", parm.fd);
			return -EINVAL;
		}

		ret = vep_remove_dma_mapping(drvdata, parm.fd);
		if (ret) {
			VEP_ERR("VEP_IOC_UNMAP_DMA_BUF: failed to remove mapping for fd=%d\n", parm.fd);
			return ret;
		}

		VEP_INFO("VEP_IOC_UNMAP_DMA_BUF: successfully unmapped fd=%d\n", parm.fd);
		break;
	}
	case VEP_IOC_WAIT_IRQ: {
		int timeout_seconds = (int)arg;
		unsigned long flags = 0;
		int ret = 0;

		/* First quickly check if there's an interrupt flag */
		spin_lock_irqsave(&drvdata->queue_lock, flags);
		if (drvdata->irq_flag) {
			drvdata->irq_flag = 0;
			ret = 1;
			spin_unlock_irqrestore(&drvdata->queue_lock, flags);
			return ret;
		}
		spin_unlock_irqrestore(&drvdata->queue_lock, flags);

		/* Wait for interrupt flag to be set */
		ret = wait_event_interruptible_timeout(drvdata->wait,
				drvdata->irq_flag, timeout_seconds * HZ);

		/* Check wait result and clear flag */
		spin_lock_irqsave(&drvdata->queue_lock, flags);
		if (ret > 0 && drvdata->irq_flag) {
			drvdata->irq_flag = 0;
			ret = 1;
		} else {
			ret = 0;  /* Timeout or interrupted by signal */
		}
		spin_unlock_irqrestore(&drvdata->queue_lock, flags);

		return ret;
	}

	default:
		VEP_ERR(TAG "invalid cmd for ioctl");
		break;
	}

	return 0;
}

static struct vep_info *_vep_open(struct vep_driver_data *vep_devp)
{
	struct vep_info *info;

	info = kmalloc(sizeof(*info), GFP_KERNEL);
	if (!info)
		return NULL;

	return info;
}

int vep_open(struct inode *inode, struct file *file)
{
	struct vep_info *info = NULL;
	struct vep_driver_data *vep_devp = container_of(inode->i_cdev, struct vep_driver_data, pcdev);

	info = _vep_open(vep_devp);
	if (!info) {
		VEP_ERR("_vep_open failed\n");
		return -1;
	}
	info->vep_devp = vep_devp;

	file->private_data = info;
	nonseekable_open(inode, file);

	return 0;
}

int vep_release(struct inode *inode, struct file *file)
{
	struct vep_info *info = (struct vep_info *)(file->private_data);

	kfree(info);
	file->private_data = NULL;

	return 0;
}

int vep_mmap(struct file *file, struct vm_area_struct *vma)
{
	struct vep_info *info = file->private_data;
	struct vep_driver_data *vep_devp = info->vep_devp;
	unsigned long temp_pfn;

	if (vma->vm_end - vma->vm_start == 0) {
		VEP_ERR("vma->vm_end is equal vma->vm_start : %lx\n", vma->vm_start);
		return -1;
	} else if (vma->vm_end - vma->vm_start > vep_devp->iomap_addrs.reg_size) {
		VEP_ERR("vm: end_start size of overflow: 0x%lx\n", vma->vm_end - vma->vm_start);
		return -1;
	}
	VEP_ERR("%s need to map 0x%lx - 0x%lx", __func__, vma->vm_end, vma->vm_start);

	if (vma->vm_pgoff > (~0UL >> PAGE_SHIFT)) {
		VEP_ERR("the vma->vm_pgoff is %lx,it is large than the largest page number\n",
			vma->vm_pgoff);
		return -EINVAL;
	}

	temp_pfn = vep_devp->iomap_addrs.vep_reg_start >> PAGE_SHIFT;

	/* Set reserved and I/O flag for the area. */
#if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 25))
	vm_flags_set(vma, VM_IO);
#else
	vma->vm_flags |= /* VM_RESERVED | */VM_IO;
#endif
	/* Select uncached access. */
	vma->vm_page_prot = pgprot_noncached(vma->vm_page_prot);

	if (io_remap_pfn_range(vma, vma->vm_start, temp_pfn,
				vma->vm_end - vma->vm_start, vma->vm_page_prot)) {
		VEP_ERR("remap_pfn_range fail");
		return -EAGAIN;
	}

	return 0;
}

const struct file_operations vep_fops = {
	.owner = THIS_MODULE,
	.open = vep_open,
	.release = vep_release,
	.unlocked_ioctl = vep_ioctl,
#if IS_ENABLED(CONFIG_COMPAT)
	.compat_ioctl = vep_ioctl,
#endif
	.mmap = vep_mmap,
};

static int vep_init_hw(struct vep_driver_data *drvdata, bool rcq_en)
{
	if (rcq_en && !reg_memory) {
		reg_memory = vep_dma_buf_alloc_map(sizeof(*reg_memory));
		if (!reg_memory) {
			VEP_ERR("vep_dma_buf_alloc_map for reg_memory fail");
			return -1;
		}
	}

	vep_dev_set_reg_base(drvdata->reg_base, reg_memory, rcq_en);

	return 0;
}

static int vep_deinit_hw(void)
{
	if (reg_memory) {
		vep_dma_buf_unmap_free(reg_memory);
		reg_memory = NULL;
	}

	vep_dev_exit();

	return 0;
}

int vep_probe(struct platform_device *pdev)
{
	int ret = 0;
	struct device_node *node = pdev->dev.of_node;
	struct vep_driver_data *drvdata = NULL;
	struct vep_version version;

	VEP_INFO("vep probe");

	if (!of_device_is_available(node)) {
		VEP_ERR("DEINTERLACE device is not configed\n");
		return -ENODEV;
	}

	drvdata = kzalloc(sizeof(*drvdata), GFP_KERNEL);
	if (!drvdata) {
		VEP_ERR("kzalloc for drvdata failed\n");
		return -ENOMEM;
	}

	ret = vep_parse_dt(pdev, drvdata);
	if (ret)
		goto probe_done;

	vep_utils_set_dma_dev(&pdev->dev);

	mutex_init(&drvdata->mlock);
	INIT_LIST_HEAD(&drvdata->clients);
	spin_lock_init(&drvdata->queue_lock);

	INIT_LIST_HEAD(&drvdata->dma_mappings);
	mutex_init(&drvdata->dma_mappings_lock);

	alloc_chrdev_region(&drvdata->devt, 0, 1, VEP_MODULE_NAME);
	/* drvdata->pcdev = cdev_alloc(); */
	cdev_init(&drvdata->pcdev, &vep_fops);
	drvdata->pcdev.owner = THIS_MODULE;
	ret = cdev_add(&drvdata->pcdev, drvdata->devt, 1);
	if (ret) {
		VEP_ERR("cdev add major(%d).\n", MAJOR(drvdata->devt));
		goto probe_done;
	}

#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 6, 0)
	drvdata->pclass = class_create(VEP_MODULE_NAME);
#else
	drvdata->pclass = class_create(THIS_MODULE, VEP_MODULE_NAME);
#endif
	if (IS_ERR(drvdata->pclass)) {
		VEP_ERR("create class error\n");
		ret = PTR_ERR(drvdata->pclass);
		goto probe_done;
	}

	drvdata->pdev = device_create_with_groups(drvdata->pclass,
							NULL, drvdata->devt,
							NULL, NULL,
							VEP_MODULE_NAME);
	if (IS_ERR(drvdata->pdev)) {
		VEP_ERR("device_create error\n");
		ret = PTR_ERR(drvdata->pdev);
		goto probe_done;
	}

	drvdata->dev = &pdev->dev;
	vep_drvdata = drvdata;
	init_waitqueue_head(&drvdata->wait);
	platform_set_drvdata(pdev, (void *)drvdata);
	drvdata->dev_enable = false;
	vep_check_enable_device_locked(drvdata);
	drvdata->irq_flag = 0;

	vep_drv_get_version(&version);
	VEP_ERR("VEP version is 0x%x wzp", version.ip_version);

	return 0;

probe_done:
	if (ret) {
		/* vep_dev_exit(); */
		vep_unload_resource(drvdata);
		kfree(drvdata);
		dev_err(&pdev->dev, "probe failed, errno %d!\n", ret);
	}

	return ret;
}

int vep_remove(struct platform_device *pdev)
{
	struct vep_driver_data *drvdata;

	dev_info(&pdev->dev, "%s\n", __func__);

	drvdata = platform_get_drvdata(pdev);
	if (drvdata) {
		/* vep_check_enable_device_locked(drvdata); */
		platform_set_drvdata(pdev, NULL);
		vep_drvdata = NULL;

		if (drvdata->client_cnt > 0)
			VEP_ERR("still has client_cnt=%d\n",
				drvdata->client_cnt);

		vep_cleanup_dma_mappings(drvdata);

		device_destroy(drvdata->pclass, drvdata->devt);
		class_destroy(drvdata->pclass);
		cdev_del(&drvdata->pcdev);
		unregister_chrdev_region(drvdata->devt, 1);

		/* vep_dev_exit(); */
		vep_unload_resource(drvdata);

		/* iounmap(drvdata->iomap_addrs.vep_reg_start); */
		kfree(drvdata);
	}

	return 0;
}

/* static int vep_suspend(struct device *dev)
{
	struct vep_driver_data *drvdata = dev_get_drvdata(dev);
	int ret;

	if (drvdata != NULL) {
		if (drvdata->state == vep_DRV_STATE_BUSY)
			VEP_INFO(TAG "drv busy on suspend !\n");

		mutex_lock(&drvdata->mlock);
		drvdata->pm_state = vep_PM_STATE_SUSPEND;
		if (drvdata->dev_enable == true) {
			if (drvdata->pre_client)
				vep_dev_save_spot(drvdata->pre_client);
			vep_dev_enable_irq(vep_IRQ_FLAG_PROC_FINISH, 0);
			ret = pm_runtime_put_sync(dev);
			if (ret) {
				pm_runtime_get_noresume(dev);
				mutex_unlock(&drvdata->mlock);
				return ret;
			}

			drvdata->dev_enable = false;
		}
		mutex_unlock(&drvdata->mlock);
	}

	return 0;
}

static int vep_resume(struct device *dev)
{
	struct vep_driver_data *drvdata = dev_get_drvdata(dev);
	int ret;

	if (drvdata != NULL) {
		mutex_lock(&drvdata->mlock);
		if (drvdata->client_cnt > 0) {
			ret = pm_runtime_get_sync(dev);
			if (ret < 0) {
				pm_runtime_put_noidle(dev);
				mutex_unlock(&drvdata->mlock);
				return ret;
			}
			drvdata->dev_enable = true;
			vep_dev_enable_irq(vep_IRQ_FLAG_PROC_FINISH, 1);
			if (drvdata->pre_client) {
				vep_dev_restore_spot(drvdata->pre_client);
				drvdata->pre_client->apply_fixed_para = true;
			}
		}
		drvdata->pm_state = vep_PM_STATE_RESUME;
		mutex_unlock(&drvdata->mlock);
	}

	return 0;
}

static int vep_runtime_suspend(struct device *dev)
{
	struct vep_driver_data *drvdata = dev_get_drvdata(dev);
	int ret = 0;

	if (drvdata != NULL) {
		ret = vep_clk_vepsable(drvdata);
	} else {
		ret = -EFAULT;
		VEP_ERR("drvdata is NULL!");
	}

	return ret;
}

static int vep_runtime_resume(struct device *dev)
{
	struct vep_driver_data *drvdata = dev_get_drvdata(dev);
	int ret = 0;

	if (drvdata != NULL) {
		ret = vep_clk_enable(drvdata);
	} else {
		ret = -EFAULT;
		VEP_ERR("drvdata is NULL!");
	}

	return ret;
}

static const struct dev_pm_ops vep_pm_ops = {
	SET_SYSTEM_SLEEP_PM_OPS(vep_suspend, vep_resume)
	SET_RUNTIME_PM_OPS(vep_runtime_suspend, vep_runtime_resume, NULL)
}; */

static const struct of_device_id vep_dt_match[] = {
	{.compatible = "allwinner,sunxi-vep"},
	{},
};

static struct platform_driver vep_driver = {
	.probe = vep_probe,
	.remove = vep_remove,
	.driver = {
		.name = VEP_MODULE_NAME,
		/* .pm = &vep_pm_ops, */
		.of_match_table = vep_dt_match,
	},
};

module_platform_driver(vep_driver);

int vep_debug_mask = DEBUG_LEVEL_ERR;
module_param_named(vep_debug_mask, vep_debug_mask, int, 0644);

MODULE_DEVICE_TABLE(of, vep_dt_match);
MODULE_LICENSE("GPL");
MODULE_AUTHOR("wuzepeng@allwinnertech.com");
MODULE_DESCRIPTION("Sunxi Video Enhance Processor");
MODULE_VERSION("1.0.2");
#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 0)
MODULE_IMPORT_NS(DMA_BUF);
#endif