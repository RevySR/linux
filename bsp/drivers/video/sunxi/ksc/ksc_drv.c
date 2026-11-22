// SPDX-License-Identifier: GPL-2.0
/*
 * ksc/ksc_drv/ksc_drv.c
 *
 * Copyright (c) 2007-2024 Allwinnertech Co., Ltd.
 * Author: zhengxiaobin <zhengxiaobin@allwinnertech.com>
 *
 *
 * This software is licensed under the terms of the GNU General Public
 * License version 2, as published by the Free Software Foundation, and
 * may be copied, distributed, and modified under those terms.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 */
#include <linux/module.h>
#include <linux/kernel.h>
#include <linux/version.h>
#include <linux/dma-mapping.h>
#include <linux/pm_runtime.h>
#include <linux/pm_domain.h>
#include <linux/fs.h>
#include <linux/types.h>
#include <linux/err.h>
#include <linux/cdev.h>
#include <linux/compat.h>
#include <linux/platform_device.h>
#include <video/sunxi_ksc.h>
#include "ksc.h"
#include "ksc_mem.h"

int ksc_online_enable(bool enable, enum ksc_pix_fmt in_fmt, int w, int h,
				int bit_depth, int fps, int clk_freq);

static int parse_dts_param(struct sunxi_ksc_para *para);

struct ksc_drv_info {
	bool inited;
	struct cdev *p_cdev;
	dev_t dev_id;
	struct class *p_class;
	struct device *p_device;
	struct platform_driver *p_ksc_driver;
	const struct file_operations *p_ksc_fops;
	atomic_t driver_ref_count;
	struct platform_device *p_plat_dev;
	struct ksc_device *p_ksc_device;
};

static struct ksc_drv_info g_drv_info;

static const struct ksc_drv_data ksc110_data = {
	.version = 0x110,
	.support_offline_ksc = false,
	.support_yuv444_dns_fmt = false,
	.support_offline_up_scaler = false,
	.support_offline_arbitrary_angel_rotation = true,
	.support_offline_img_crop = false,
	.support_offline_img_flip = false,
};

static const struct ksc_drv_data ksc111_data = {
	.version = 0x111,
	.support_yuv444_dns_fmt = true,
	.support_offline_arbitrary_angel_rotation = true,
};

static const struct ksc_drv_data ksc100_data = {
	.version = 0x100,
	.support_offline_ksc = true,
	.support_offline_up_scaler = true,
	.support_yuv444_dns_fmt = true,
	.support_offline_arbitrary_angel_rotation = false,
	.support_offline_img_crop = true,
	.support_offline_img_flip = true,
};

static const struct of_device_id sunxi_ksc_match[] = {
	{
		.compatible = "allwinner,ksc110", .data = &ksc110_data,
	},
	{
		.compatible = "allwinner,ksc111", .data = &ksc111_data,
	},
	{
		.compatible = "allwinner,ksc100", .data = &ksc100_data,
	},
	{},
};

static u64 dmamask = DMA_BIT_MASK(32);
static int ksc_probe(struct platform_device *pdev)
{
	pdev->dev.dma_mask = &dmamask;

	if (g_drv_info.p_device) {
		g_drv_info.p_device->parent = &pdev->dev;
	}

	atomic_set(&g_drv_info.driver_ref_count, 0);

	g_drv_info.p_ksc_device = ksc_dev_init(g_drv_info.p_device);

	if (!g_drv_info.p_ksc_device) {
		dev_err(&pdev->dev, "ksc_dev_init fail!\n");
		return -1;
	}

	parse_dts_param(&g_drv_info.p_ksc_device->ksc_para.para);

	/*pm_runtime_enable(&pdev->dev);*/

	return 0;
}

static int ksc_remove(struct platform_device *pdev)
{
	return 0;
}

static void ksc_shutdown(struct platform_device *pdev)
{
}

int ksc_open(struct inode *inode, struct file *file)
{
	if (g_drv_info.p_ksc_device && g_drv_info.p_ksc_device->enable) {
		atomic_inc(&g_drv_info.driver_ref_count);
		return  g_drv_info.p_ksc_device->enable(g_drv_info.p_ksc_device, true);
	} else
		return -ENOENT;
}

int ksc_release(struct inode *inode, struct file *file)
{
	if (g_drv_info.p_ksc_device && g_drv_info.p_ksc_device->enable) {
		if (!atomic_dec_and_test(&g_drv_info.driver_ref_count))
			return 0;
		return  g_drv_info.p_ksc_device->enable(g_drv_info.p_ksc_device, false);
	} else
		return -ENOENT;
}

static struct platform_driver ksc_driver = {
	.probe    = ksc_probe,
	.remove   = ksc_remove,
	.shutdown = ksc_shutdown,
	.driver   = {
		  .name           = "ksc",
		  .owner          = THIS_MODULE,
		  /*.pm             = &ksc_runtime_pm_ops,*/
		  .of_match_table = sunxi_ksc_match,
	},
};

static long ksc_ioctl(struct file *file, unsigned int cmd,
			      unsigned long arg)
{
	uint64_t karg[4];
	uint64_t ubuffer[4];
	int ret = 0;
	ret = copy_from_user((void *)karg, (void __user *)arg,
			4 * sizeof(uint64_t));
	if (ret) {
		dev_err(g_drv_info.p_device, "copy from user fail!\n");
		goto OUT;
	}
	ubuffer[0] = *(uint64_t *)karg;
	ubuffer[1] = *(uint64_t *)(karg + 1);
	ubuffer[2] = *(uint64_t *)(karg + 2);
	ubuffer[3] = *(uint64_t *)(karg + 3);

	switch (cmd) {
	case KSC_SET_PARA: {
		struct sunxi_ksc_para para;
		if (copy_from_user(&para, u64_to_user_ptr(ubuffer[0]),
				   sizeof(struct sunxi_ksc_para))) {
			dev_err(g_drv_info.p_device, "copy_from_user fail\n");
			ret = -EFAULT;
		} else
			ret = g_drv_info.p_ksc_device->set_ksc_para(g_drv_info.p_ksc_device, &para);
		break;
	}
	case KSC_GET_PARA: {
		struct sunxi_ksc_para *para = NULL;
		para = g_drv_info.p_ksc_device->get_ksc_para(g_drv_info.p_ksc_device);
		if (para) {
			if (copy_to_user(u64_to_user_ptr(ubuffer[0]), para,
					 sizeof(struct sunxi_ksc_para))) {
				dev_err(g_drv_info.p_device, "copy_to_user fail\n");
				ret = -EFAULT;
			}
		}
		break;
	}
	case KSC_ONLINE_ENABLE: {
		struct sunxi_ksc_online_para para;
		if (copy_from_user(&para, u64_to_user_ptr(ubuffer[0]),
				   sizeof(struct sunxi_ksc_online_para))) {
			dev_err(g_drv_info.p_device, "copy_from_user fail\n");
			ret = -EFAULT;
		} else {
			ret = ksc_online_enable(para.enable, para.in_fmt, para.w, para.h,
							para.bit_depth, para.fps, para.clk_freq);
		}
		break;
	}


	default:
		dev_err(g_drv_info.p_device, "Unkown cmd :0x%x\n", cmd);
		break;
	}
OUT:
	return ret;
}


int ksc_mmap(struct file *file, struct vm_area_struct *vma)
{
	struct ksc_buffers *buf = g_drv_info.p_ksc_device->get_ksc_buffers(g_drv_info.p_ksc_device);
	unsigned long size = (unsigned long)(vma->vm_end - vma->vm_start);
	unsigned long aligned_length = (buf->mem_size + PAGE_SIZE - 1) & ~(PAGE_SIZE - 1);

	if (size == aligned_length && buf->mem0_virt && buf->mem_size) {
		return ksc_mem_mmap(g_drv_info.p_device, buf->mem0_virt,
				    buf->mem0_phy_addr, buf->mem_size, vma);
	}


	if (buf->lut_virt && buf->lut_phy_addr && buf->lut_size) {
		return ksc_mem_mmap(g_drv_info.p_device, buf->lut_virt,
				    buf->lut_phy_addr, buf->lut_size, vma);
	}

	return -ENOMEM;
}

static const struct file_operations ksc_fops = {
	.owner          = THIS_MODULE,
	.open           = ksc_open,
	.release        = ksc_release,
	.unlocked_ioctl = ksc_ioctl,
#if IS_ENABLED(CONFIG_COMPAT)
	.compat_ioctl   = ksc_ioctl,
#endif
	.mmap           = ksc_mmap,
};

static int __init ksc_module_init(void)
{
	int err;

	alloc_chrdev_region(&g_drv_info.dev_id, 0, 1, "ksc");

	if (g_drv_info.p_cdev)
		cdev_del(g_drv_info.p_cdev);
	g_drv_info.p_cdev = cdev_alloc();
	if (!g_drv_info.p_cdev) {
		pr_err("cdev_alloc err\n");
		return -1;
	}
	g_drv_info.p_ksc_fops = &ksc_fops;
	cdev_init(g_drv_info.p_cdev, &ksc_fops);
	g_drv_info.p_cdev->owner = THIS_MODULE;
	err = cdev_add(g_drv_info.p_cdev, g_drv_info.dev_id, 1);
	if (err) {
		pr_err("cdev_add fail\n");
		goto OUT;
	}

#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 0)
	g_drv_info.p_class = class_create("ksc");
#elif LINUX_VERSION_CODE < KERNEL_VERSION(6, 1, 0)
	g_drv_info.p_class = class_create(THIS_MODULE, "ksc");
#endif
	if (IS_ERR_OR_NULL(g_drv_info.p_class)) {
		pr_err("class_create fail\n");
		goto OUT;
	}

	g_drv_info.p_device = device_create(g_drv_info.p_class, NULL, g_drv_info.dev_id, NULL, "ksc");
	if (IS_ERR_OR_NULL(g_drv_info.p_device)) {
		pr_err("device_create fail\n");
		goto OUT;
	}

	g_drv_info.p_ksc_driver = &ksc_driver;
	pr_err("%s finish\n", __func__);
	return platform_driver_register(g_drv_info.p_ksc_driver);

OUT:
	if (g_drv_info.p_cdev)
		cdev_del(g_drv_info.p_cdev);

	if (!IS_ERR_OR_NULL(g_drv_info.p_class))
		class_destroy(g_drv_info.p_class);
	return -1;

}

static void __exit ksc_module_exit(void)
{

}

static int parse_dts_param(struct sunxi_ksc_para *para)
{
	int ret = 0;
	struct ksc_device *p_ksc = g_drv_info.p_ksc_device;
	struct device *dev = g_drv_info.p_ksc_device->p_device;
	unsigned int flip_h, flip_v, value;

	if (of_property_read_u32(dev->of_node, "flip_h", &flip_h)) {
			dev_err(dev, "Get %s property failed\n", "flip_h");
			ret = -1;
			flip_h = 0;
	}

	if (of_property_read_u32(dev->of_node, "flip_v", &flip_v)) {
			dev_err(dev, "Get %s property failed\n", "flip_v");
			ret = -1;
			flip_v = 0;
	}

	if (of_property_read_u32(dev->of_node, "pix_fmt", &value)) {
			ret = -1;
			value = 0;
	}

	para->pix_fmt = (value == 0) ? YUV422SP : YUV444P;

	if (of_property_read_u32(dev->of_node, "dst_w", &value) == 0) {
		para->dst_w = value;
	}

	if (of_property_read_u32(dev->of_node, "dst_h", &value) == 0) {
		para->dst_h = value;
	}

	if (of_property_read_u32(dev->of_node, "bit_depth", &value) == 0) {
		para->bit_depth = value;
	}

	ret = of_property_read_u32(dev->of_node, "antialias_str", &value);
	value = (ret == 0 && value <= 128) ? value : 64;
	para->pq_para.antialias_str = value;

	ret = of_property_read_u32(dev->of_node, "bod_pix_num", &value);
	value = (ret == 0 && value <= 15) ? value : 4;
	para->pq_para.bod_pix_num_h0 = value;
	para->pq_para.bod_pix_num_h1 = value;
	para->pq_para.bod_pix_num_v0 = value;
	para->pq_para.bod_pix_num_v1 = value;

	ret = of_property_read_u32(dev->of_node, "bod_pix_dif", &value);
	value = (ret == 0 && value <= 31) ? value : 24;
	para->pq_para.bod_pix_dif_h0 = value;
	para->pq_para.bod_pix_dif_h1 = value;
	para->pq_para.bod_pix_dif_v0 = value;
	para->pq_para.bod_pix_dif_v1 = value;

	ret = of_property_read_u32(dev->of_node, "sharpen_level", &value);
	value = (ret == 0 && value <= 4) ? value : 1;
	p_ksc->ksc_para.ksc_pq_sharpen_level = value;


	para->flip_h = flip_h;
	para->flip_v = flip_v;
	dev_info(dev, "flip_h = %d, flip_v = %d", para->flip_h, para->flip_v);

	if (of_property_read_u32(dev->of_node, "bw_ctrl_en",
		(unsigned int *)&(p_ksc->ksc_para.bw.bw_ctrl_en))) {
			dev_warn(dev, "Get %s property failed\n", "bw_ctrl_en");
			ret = -1;
			p_ksc->ksc_para.bw.bw_ctrl_en = 0;
	}

	if (of_property_read_u32(dev->of_node, "bw_ctrl_num",
				 (unsigned int *)&(p_ksc->ksc_para.bw.bw_ctrl_num))) {
		dev_warn(dev, "Get %s property failed\n", "bw_ctrl_num");
	}

	return ret;
}

int ksc_online_enable(bool enable, enum ksc_pix_fmt in_fmt, int w, int h,
				int bit_depth, int fps, int clk_freq)
{
	int ret = -1;
	struct sunxi_ksc_para *para = NULL;
	struct device *dev = NULL;
	struct ksc_para *kpara = NULL;
	unsigned int bw_num = 0;

	if (g_drv_info.p_ksc_device) {
		kpara = &g_drv_info.p_ksc_device->ksc_para;
		kpara->bw.fps = fps;
		kpara->bw.clk_freq = clk_freq;
		dev = g_drv_info.p_ksc_device->p_device;
		ret = g_drv_info.p_ksc_device->enable(g_drv_info.p_ksc_device, enable);
		if (ret) {
			dev_err(dev, "Enable %d ksc module fail:%d\n", enable, ret);
			goto OUT;
		}
		if (enable == true) {
			atomic_inc(&g_drv_info.driver_ref_count);
			para = g_drv_info.p_ksc_device->get_ksc_para(g_drv_info.p_ksc_device);

			if (!para) {
				dev_err(dev, "get_ksc_para fail!\n");
				goto OUT;
			}



			para->ksc_en = false;
			para->scaler_en = false;
			para->src_w = w;
			para->src_h = h;
			para->dns_w = w;
			para->dns_h = h;
			para->dst_w = (para->dst_w) ? para->dst_w : w;
			para->dst_h = (para->dst_h) ? para->dst_h : h;
			para->mode = ONLINE_MODE;

			para->bit_depth =
			    (para->bit_depth > 0) ? para->bit_depth : bit_depth;

			if (para->bit_depth == 8) {
				para->pq_para.def_val_ch0 = 0;
				para->pq_para.def_val_ch1 = 128;
				para->pq_para.def_val_ch2 = 128;
				para->pq_para.def_val_ch3 = 0;
			} else if (para->bit_depth == 10) {
				para->pq_para.def_val_ch0 = 0;
				para->pq_para.def_val_ch1 = 512;
				para->pq_para.def_val_ch2 = 512;
				para->pq_para.def_val_ch3 = 0;
			} else {
				dev_err(dev, "Only 8 or 10 bit depth are supported!");
				para->pq_para.def_val_ch0 = 0;
				para->pq_para.def_val_ch1 = 128;
				para->pq_para.def_val_ch2 = 128;
				para->pq_para.def_val_ch3 = 0;
				para->bit_depth = 8;
			}

			if (kpara->bw.bw_ctrl_en) {
				if (kpara->bw.fps && kpara->bw.clk_freq) {
					bw_num = DIV_ROUND_CLOSEST_ULL((u64)((u64)para->src_w *
									     (u64)para->src_h *
									     (u64)kpara->bw.fps * 32),
								       (u64)kpara->bw.clk_freq) + 2;
				} else
					dev_err(dev, "invalid fps and clk_freq value!!!\n");

				kpara->bw.bw_ctrl_num =
					(!kpara->bw.bw_ctrl_num)
					? bw_num
					: kpara->bw.bw_ctrl_num;

				dev_info(dev, "bw_ctrl_en = %d, bw_ctrl_num =  %d\n",
					 kpara->bw.bw_ctrl_en, kpara->bw.bw_ctrl_num);
			}

			para->lut.roi_x_max_non_ali = w - 1;
			para->lut.roi_y_max_non_ali = h - 1;
			if (g_drv_info.p_ksc_device->drv_data->version <=
			    0x111) {
				if (!IsRGB888(in_fmt) && !IsYUV444(in_fmt)) {
					dev_err(dev, "ksc111 online mode only "
						     "support RGB888/YUV444:%u\n", in_fmt);
					in_fmt = RGB888;
				}
			}
			para->file_fmt = in_fmt;
			para->wb_fmt = in_fmt;
			dev_info(dev, "input size:[%u x %u] bpp:%u infmt:%u pixfmt:%u wbfmt:%u\n",
				 para->src_w, para->src_h, para->bit_depth,
				 para->file_fmt, para->pix_fmt, para->wb_fmt);

			ret = g_drv_info.p_ksc_device->ksc_set_pq_para(g_drv_info.p_ksc_device, para);
			if (ret < 0) {
				dev_err(dev, "ksc set pq para fail!:%d\n", ret);
			}

			ret = g_drv_info.p_ksc_device->set_ksc_para(g_drv_info.p_ksc_device, para);
			if (ret) {
				dev_err(dev, "ksc set_ksc_para fail!:%d\n", ret);
			}
		} else {
			if (atomic_read(&g_drv_info.driver_ref_count) == 0)
			    atomic_dec(&g_drv_info.driver_ref_count);
		}
	} else {
		pr_err("KSC module not probe yet!\n");
	}

OUT:
	return ret;
}

EXPORT_SYMBOL_GPL(ksc_online_enable);

module_init(ksc_module_init);
module_exit(ksc_module_exit);

MODULE_AUTHOR("AllWinner");
MODULE_IMPORT_NS(DMA_BUF);
MODULE_DESCRIPTION("KSC driver");
MODULE_VERSION("1.0.2");
MODULE_LICENSE("GPL");
MODULE_ALIAS("platform:ksc");


//End of File
