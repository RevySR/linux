/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner SoCs display driver.
 *
 * Copyright (C) 2022 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 */

#include <linux/fb.h>
#include <linux/dma-buf.h>
#include <linux/fs.h>
#include <linux/proc_fs.h>
#include <linux/slab.h>
#include <linux/vmalloc.h>
#include "sunxi_device/hardware/lowlevel_de/de_top.h"
#include "sunxi_fbdev.h"

/* double buffer */
#define FBIOGET_DMABUF         _IOR('F', 0x21, struct fb_dmabuf_export)

struct fb_dmabuf_export {
	int fd;
	__u32 flags;
};

struct fb_notify {
	struct work_struct fb_work;
	int blank;
};
struct fb_notify __fb_notify;
struct fb_info *__fb_info;
int fb_debug_val;
static struct fb_create_info create_info;

#if IS_ENABLED(CONFIG_PROC_FS)
struct sunxi_fb_proc_screenshot {
	void *buf;
	struct fb_screenshot shot;
};

struct sunxi_fb_proc_source {
	const char *name;
	enum de_rt_wb_pos pos;
};

static const struct sunxi_fb_proc_source sunxi_fb_proc_source_blender = {
	.name = "ARGB8888",
	.pos = FROM_BLENER,
};

static const struct sunxi_fb_proc_source sunxi_fb_proc_source_disp = {
	.name = "ARGB8888",
	.pos = FROM_DISP,
};

static bool sunxi_fb_procfs_created;
#endif

int fb_core_init(struct fb_create_info *create, struct display_channel_state *out_state);
int fb_core_exit(struct fb_create_info *create);

static int fb_config_init(struct drm_device *drm, struct fb_create_info *info, int de_id)
{
	struct sunxi_logo_info logo;
	unsigned int w, h;

	sunxi_drm_get_logo_info(drm, &logo, &w, &h, de_id);
	if (logo.phy_addr) {
		if (logo.bpp == 32)
			info->format = ARGB8888;
		else if (logo.bpp == 16)
			info->format = RGB565;
		else
			info->format = RGB888;
		info->width = logo.width;
		info->height = logo.height;
		info->logo_offset = logo.phy_addr;
		info->is_safebuf = logo.is_safebuf;
		info->offline_vaddr = logo.offline_vaddr;
		info->offline_paddr = logo.offline_paddr;
		info->buf_size = logo.buf_size;
	} else {
		if (CONFIG_FB_LOGO_FORMAT == 32)
			info->format = ARGB8888;
		else if (CONFIG_FB_LOGO_FORMAT == 16)
			info->format = RGB565;
		else
			info->format = RGB888;
		info->width = logo.width;
		info->height = logo.height;
		info->logo_offset = 0;
		info->is_safebuf = 0;
		info->offline_vaddr = NULL;
		info->offline_paddr = 0;
		info->buf_size = 0;
	}
	info->scn_width = w;
	info->scn_height = h;
	info->drm = drm;
	info->map.hw_display = de_id;
	/* use logo channel from FDT, or fallback to Kconfig default */
	if (logo.phy_addr)
		info->map.hw_channel = logo.plane_channel;
	else
		info->map.hw_channel = CONFIG_FB_HW_CHANNEL;
	info->mode = FULL_STRETCH;
	info->fb_output_cnt = 1;
	return 0;
}

int sunxi_fbdev_init(struct drm_device *drm, struct display_channel_state *out_state, int de_id)
{
	int ret;

	ret = fb_config_init(drm, &create_info, de_id);
	if (ret)
		goto OUT;
	ret = fb_core_init(&create_info, out_state);
OUT:
	return ret;
}

int sunxi_fbdev_exit(void)
{
	fb_core_exit(&create_info);
	return 0;
}

static int sunxi_fb_release(struct fb_info *info, int user)
{
	return 0;
}

static int sunxi_fb_open(struct fb_info *info, int user)
{
	return 0;
}

int sunxi_fb_pan_display(struct fb_var_screeninfo *var,
				struct fb_info *info)
{
	fb_debug_inf("fb %d pan display start update\n", info->node);
	platform_update_fb_output(info->par, var);
	fb_debug_inf("fb %d pan display update ok\n", info->node);

	if (var->reserved[0] == FB_ACTIVATE_FORCE)
		return 0;

	platform_fb_pan_display_post_proc(info->par);
	fb_debug_inf("fb %d pan display ok\n", info->node);
	return 0;
}

int sunxi_fb_wait_for_vsync(struct fb_info *info)
{
	platform_fb_pan_display_post_proc(info->par);
	fb_debug_inf("fb %d pan display ok\n", info->node);
	return 0;
}

static int sunxi_fb_get_dmabuf(struct fb_info *info, int *fd)
{
	return platform_fb_get_dmabuf(info->par, fd);
}

static int sunxi_fb_get_screenshot(struct fb_info *info, struct fb_screenshot *shot)
{
	return platform_fb_screenshot(info->par, shot);
}

static int sunxi_fb_ioctl(struct fb_info *info, unsigned int cmd,
			  unsigned long arg)
{
	int ret = 0;
	void __user *argp = (void __user *)arg;
	switch (cmd) {
	case FBIO_WAITFORVSYNC:
		ret = sunxi_fb_wait_for_vsync(info);
		break;
	case FBIOGET_DMABUF:
	{
		struct fb_dmabuf_export k_ret = {-1, 0};

		ret = sunxi_fb_get_dmabuf(info, &k_ret.fd);
		if (ret < 0) {
			DRM_ERROR("fb export dmabuf ret %d fd %d\n", ret, k_ret.fd);
			break;
		}

		if (copy_to_user(argp, &k_ret, sizeof(struct fb_dmabuf_export))) {
			DRM_ERROR("fb copy to user err\n");
		}
		break;
	}
	case FBIOGET_SCREENSHOT:
	{
		struct fb_screenshot shot;

		if (copy_from_user(&shot, argp, sizeof(shot))) {
			DRM_ERROR("fb screenshot copy from user err\n");
			return -EFAULT;
		}

		ret = sunxi_fb_get_screenshot(info, &shot);
		if (copy_to_user(argp, &shot, sizeof(shot))) {
			DRM_ERROR("fb screenshot copy to user err\n");
			if (!ret)
				ret = -EFAULT;
		}
		break;
	}
	default:
		ret = -EINVAL;
		break;
	}
	return ret;
}

static int sunxi_fb_check_var(struct fb_var_screeninfo *var,
			      struct fb_info *info)
{
	return 0;
}

static int sunxi_fb_set_par(struct fb_info *info)
{
	return 0;
}

static int sunxi_fb_blank(int blank_mode, struct fb_info *info)
{
	if (!(blank_mode == FB_BLANK_POWERDOWN ||
		blank_mode == FB_BLANK_UNBLANK))
		return -1;
	return platform_fb_set_blank(info->par,
					blank_mode == FB_BLANK_POWERDOWN ?
						1 : 0);
}

static inline u32 convert_bitfield(int val, struct fb_bitfield *bf)
{
	u32 mask = ((1 << bf->length) - 1) << bf->offset;

	return (val << bf->offset) & mask;
}

static int sunxi_fb_setcolreg(unsigned int regno, unsigned int red, unsigned int green,
			      unsigned int blue, unsigned int transp,
			      struct fb_info *info)
{
	u32 val;
	u32 ret = 0;
	if (regno < 16) {
		val = convert_bitfield(transp, &info->var.transp) |
		convert_bitfield(red, &info->var.red) |
		convert_bitfield(green, &info->var.green) |
		convert_bitfield(blue, &info->var.blue);
		fb_debug_inf("regno=%2d,a=%2X,r=%2X,g=%2X,b=%2X,result=%08X\n",
				regno, transp, red, green, blue, val);
		((u32 *) info->pseudo_palette)[regno] = val;
	} else {
		ret = 1;
	}

	return ret;
}

static int sunxi_fb_mmap(struct fb_info *info, struct vm_area_struct *vma)
{
	return platform_fb_mmap(info->par, vma);
}

static struct fb_ops __fb_ops = {
	.owner = THIS_MODULE,
	.fb_open = sunxi_fb_open,
	.fb_release = sunxi_fb_release,
	.fb_pan_display = sunxi_fb_pan_display,
#if IS_ENABLED(CONFIG_COMPAT)
	.fb_compat_ioctl = sunxi_fb_ioctl,
#endif
	.fb_ioctl = sunxi_fb_ioctl,
	.fb_check_var = sunxi_fb_check_var,
	.fb_set_par = sunxi_fb_set_par,
	.fb_blank = sunxi_fb_blank,
	.fb_mmap = sunxi_fb_mmap,
#if IS_ENABLED(CONFIG_AW_FB_CONSOLE)
	.fb_fillrect = cfb_fillrect,
	.fb_copyarea = cfb_copyarea,
	.fb_imageblit = cfb_imageblit,
#endif
	.fb_setcolreg = sunxi_fb_setcolreg,
};

static int fb_format_to_var(enum fb_format format, struct fb_var_screeninfo *var)
{
	switch (format) {
	case RGB565:
		var->bits_per_pixel = 16;
		var->red.length = 5;
		var->green.length = 6;
		var->blue.length = 5;
		var->blue.offset = 0;
		var->green.offset = var->blue.offset + var->blue.length;
		var->red.offset = var->green.offset + var->green.length;
		var->transp.length = 0;
		var->transp.offset = 0;
		break;
	case RGB888:
		var->bits_per_pixel = 24;
		var->red.length = 8;
		var->green.length = 8;
		var->blue.length = 8;
		var->blue.offset = 0;
		var->green.offset = var->blue.offset + var->blue.length;
		var->red.offset = var->green.offset + var->green.length;
		var->transp.length = 0;
		var->transp.offset = 0;
		break;
	default:
	case ARGB8888:
		var->bits_per_pixel = 32;
		var->transp.length = 8;
		var->red.length = 8;
		var->green.length = 8;
		var->blue.length = 8;
		var->blue.offset = 0;
		var->green.offset = var->blue.offset + var->blue.length;
		var->red.offset = var->green.offset + var->green.length;
		var->transp.offset = var->red.offset + var->red.length;
		break;
	}
	return 0;
}

static int fb_init_var(void *hw_info, struct fb_var_screeninfo *var, enum fb_format format, u32 fb_width, u32 fb_height)
{
	var->nonstd = 0;
	var->xoffset = 0;
	var->yoffset = 0;
	var->xres = fb_width;
	var->yres = fb_height;
	var->xres_virtual = fb_width;
	var->yres_virtual = fb_height * FB_BUFFER_CNT;
	var->activate = FB_ACTIVATE_FORCE;
	var->pixclock = 0;
	var->left_margin = var->right_margin = 0;
	var->upper_margin = var->lower_margin = 0;
	var->hsync_len = var->vsync_len = 0;
	fb_format_to_var(format, var);
	return 0;
}

static int fb_init_fix(struct fb_fix_screeninfo *fix, unsigned long device_addr, int buffer_width, int buffer_height)
{
	fix->line_length = buffer_width;
	fix->smem_len = buffer_width * buffer_height;
	fix->smem_start = device_addr;
	fix->type_aux = 0;
	fix->xpanstep = 1;
	fix->ypanstep = 1;
	fix->ywrapstep = 0;
	fix->mmio_start = 0;
	fix->mmio_len = 0;
	fix->accel = FB_ACCEL_NONE;
	fix->type = FB_TYPE_PACKED_PIXELS;
	fix->visual = FB_VISUAL_TRUECOLOR;
	return 0;
}
static void sunxi_fb_notify_tp_work(struct work_struct *work)
{
	struct fb_event event;
	struct fb_notify *tmp_work = container_of(work, struct fb_notify, fb_work);

	if (!__fb_info)
		return;
	event.info = __fb_info;
	event.data = &tmp_work->blank;
	fb_notifier_call_chain(FB_EVENT_BLANK, &event);
}
void sunxi_fb_notify_call_chain(int cmd, int is_async)
{
	struct fb_event event;

	if (is_async) {
		if (!__fb_info)
			return;
		event.info = __fb_info;
		event.data = &cmd;
		fb_notifier_call_chain(FB_EVENT_BLANK, &event);
	} else {
		__fb_notify.blank = cmd;
		schedule_work(&__fb_notify.fb_work);
	}
}

struct fb_info *sunxi_get_fb_info(int fb_id)
{
	return __fb_info;
}

#if IS_ENABLED(CONFIG_PROC_FS)
static const struct sunxi_fb_proc_source *sunxi_fb_proc_get_source(const struct inode *inode)
{
#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 0)
	return pde_data(inode);
#else
	return PDE_DATA(inode);
#endif
}

static int sunxi_fb_proc_screenshot_open(struct inode *inode, struct file *file)
{
	const struct sunxi_fb_proc_source *source = sunxi_fb_proc_get_source(inode);
	struct sunxi_fb_proc_screenshot *ctx;
	int ret;

	if (!__fb_info)
		return -ENODEV;
	if (!source)
		return -EINVAL;

	ctx = kzalloc(sizeof(*ctx), GFP_KERNEL);
	if (!ctx)
		return -ENOMEM;

	ret = platform_fb_screenshot_info_with_pos(__fb_info->par, &ctx->shot,
						   source->pos);
	if (ret)
		goto err_ctx;

	ctx->buf = vzalloc(ctx->shot.size);
	if (!ctx->buf) {
		ret = -ENOMEM;
		goto err_ctx;
	}

	ret = platform_fb_screenshot_to_kernel_with_pos(__fb_info->par, ctx->buf,
							&ctx->shot, source->pos);
	if (ret)
		goto err_buf;

	file->private_data = ctx;
	return 0;

err_buf:
	vfree(ctx->buf);
err_ctx:
	kfree(ctx);
	return ret;
}

static ssize_t sunxi_fb_proc_screenshot_read(struct file *file, char __user *buf,
					     size_t count, loff_t *ppos)
{
	struct sunxi_fb_proc_screenshot *ctx = file->private_data;

	if (!ctx || !ctx->buf)
		return -ENODEV;

	return simple_read_from_buffer(buf, count, ppos, ctx->buf, ctx->shot.size);
}

static int sunxi_fb_proc_screenshot_release(struct inode *inode, struct file *file)
{
	struct sunxi_fb_proc_screenshot *ctx = file->private_data;

	if (ctx) {
		vfree(ctx->buf);
		kfree(ctx);
	}

	return 0;
}

static ssize_t sunxi_fb_proc_screenshot_info_read(struct file *file, char __user *buf,
						  size_t count, loff_t *ppos)
{
	const struct sunxi_fb_proc_source *source = sunxi_fb_proc_get_source(file_inode(file));
	struct fb_screenshot shot = {0};
	char tmp[128];
	int ret;
	int len;

	if (!__fb_info)
		return -ENODEV;
	if (!source)
		return -EINVAL;

	ret = platform_fb_screenshot_info_with_pos(__fb_info->par, &shot, source->pos);
	if (ret)
		return ret;

	len = scnprintf(tmp, sizeof(tmp),
			"width=%u\nheight=%u\npitch=%u\nsize=%u\nformat=%s\nsource=%s\n",
			shot.width, shot.height, shot.pitch, shot.size,
			source->name,
			source->pos == FROM_DISP ? "FROM_DISP" : "FROM_BLENER");

	return simple_read_from_buffer(buf, count, ppos, tmp, len);
}

static const struct proc_ops sunxi_fb_proc_screenshot_ops = {
	.proc_open = sunxi_fb_proc_screenshot_open,
	.proc_read = sunxi_fb_proc_screenshot_read,
	.proc_release = sunxi_fb_proc_screenshot_release,
};

static const struct proc_ops sunxi_fb_proc_screenshot_info_ops = {
	.proc_read = sunxi_fb_proc_screenshot_info_read,
};

static int sunxi_fb_proc_screenshot_bmp_open(struct inode *inode, struct file *file)
{
	const struct sunxi_fb_proc_source *source = sunxi_fb_proc_get_source(inode);
	struct sunxi_fb_proc_screenshot *ctx;
	int ret;
	uint32_t hdr_size = 54;
	uint32_t raw_size, file_size;

	if (!__fb_info || !source)
		return -ENODEV;

	ctx = kzalloc(sizeof(*ctx), GFP_KERNEL);
	if (!ctx)
		return -ENOMEM;

	/* Step 1: get screenshot info (width, height, size, etc.) */
	ret = platform_fb_screenshot_info_with_pos(__fb_info->par, &ctx->shot,
						   source->pos);
	if (ret)
		goto err_ctx;

	/* Step 2: allocate buffer for raw pixel data */
	ctx->buf = vzalloc(ctx->shot.size);
	if (!ctx->buf) {
		ret = -ENOMEM;
		goto err_ctx;
	}

	/* Step 3: capture raw screenshot data */
	ret = platform_fb_screenshot_to_kernel_with_pos(__fb_info->par, ctx->buf,
							&ctx->shot, source->pos);
	if (ret)
		goto err_buf;

	/* Step 4: build BMP32 (54-byte header + raw BGRA pixel data) */
	raw_size = ctx->shot.size;
	file_size = hdr_size + raw_size;
	{
		void *bmp_buf = vmalloc(file_size);
		uint8_t *p = bmp_buf;
		uint32_t tmp32;
		uint16_t tmp16;

		if (!bmp_buf) {
			ret = -ENOMEM;
			goto err_buf;
		}

		/* BITMAPFILEHEADER (14 bytes) */
		p[0] = 'B'; p[1] = 'M';
		tmp32 = file_size;
		p[2] = tmp32 & 0xff; p[3] = (tmp32 >> 8) & 0xff;
		p[4] = (tmp32 >> 16) & 0xff; p[5] = (tmp32 >> 24) & 0xff;
		p[6] = 0; p[7] = 0;		/* bfReserved1 */
		p[8] = 0; p[9] = 0;		/* bfReserved2 */
		tmp32 = hdr_size;
		p[10] = tmp32 & 0xff; p[11] = (tmp32 >> 8) & 0xff;
		p[12] = (tmp32 >> 16) & 0xff; p[13] = (tmp32 >> 24) & 0xff;

		/* BITMAPINFOHEADER (40 bytes, at offset 14) */
		tmp32 = 40;
		p[14] = tmp32 & 0xff; p[15] = (tmp32 >> 8) & 0xff;
		p[16] = (tmp32 >> 16) & 0xff; p[17] = (tmp32 >> 24) & 0xff;
		/* biWidth */
		tmp32 = ctx->shot.width;
		p[18] = tmp32 & 0xff; p[19] = (tmp32 >> 8) & 0xff;
		p[20] = (tmp32 >> 16) & 0xff; p[21] = (tmp32 >> 24) & 0xff;
		/* biHeight: negative = top-down (matches our data) */
		{
			int32_t neg_h = -(int32_t)ctx->shot.height;
			p[22] = neg_h & 0xff; p[23] = (neg_h >> 8) & 0xff;
			p[24] = (neg_h >> 16) & 0xff; p[25] = (neg_h >> 24) & 0xff;
		}
		/* biPlanes = 1 */
		tmp16 = 1;
		p[26] = tmp16 & 0xff; p[27] = (tmp16 >> 8) & 0xff;
		/* biBitCount = 32 */
		tmp16 = 32;
		p[28] = tmp16 & 0xff; p[29] = (tmp16 >> 8) & 0xff;
		/* biCompression = BI_RGB (0) */
		p[30] = 0; p[31] = 0; p[32] = 0; p[33] = 0;
		/* biSizeImage = raw pixel data size */
		tmp32 = raw_size;
		p[34] = tmp32 & 0xff; p[35] = (tmp32 >> 8) & 0xff;
		p[36] = (tmp32 >> 16) & 0xff; p[37] = (tmp32 >> 24) & 0xff;
		/* biXPelsPerMeter */
		p[38] = 0; p[39] = 0; p[40] = 0; p[41] = 0;
		/* biYPelsPerMeter */
		p[42] = 0; p[43] = 0; p[44] = 0; p[45] = 0;
		/* biClrUsed */
		p[46] = 0; p[47] = 0; p[48] = 0; p[49] = 0;
		/* biClrImportant */
		p[50] = 0; p[51] = 0; p[52] = 0; p[53] = 0;

		/* Copy pixel data after header */
		memcpy(p + hdr_size, ctx->buf, raw_size);

		vfree(ctx->buf);
		ctx->buf = bmp_buf;
	}

	/* Update total file size to include BMP header */
	ctx->shot.size = file_size;

	file->private_data = ctx;
	return 0;

err_buf:
	vfree(ctx->buf);
err_ctx:
	kfree(ctx);
	return ret;
}

static const struct proc_ops sunxi_fb_proc_screenshot_bmp_ops = {
	.proc_open    = sunxi_fb_proc_screenshot_bmp_open,
	.proc_read    = sunxi_fb_proc_screenshot_read,
	.proc_release = sunxi_fb_proc_screenshot_release,
};

int sunxi_fbdev_procfs_init(void)
{
	struct proc_dir_entry *proc_entry = sunxi_drm_get_procfs_dir();

	if (sunxi_fb_procfs_created)
		return 0;

	if (!proc_entry || !__fb_info)
		return 0;

	if (!proc_create_data("screenshot", 0444, proc_entry,
			      &sunxi_fb_proc_screenshot_ops,
			      (void *)&sunxi_fb_proc_source_blender))
		goto err;
	if (!proc_create_data("screenshot_info", 0444, proc_entry,
			      &sunxi_fb_proc_screenshot_info_ops,
			      (void *)&sunxi_fb_proc_source_blender))
		goto err;
	if (!proc_create_data("screenshot_disp", 0444, proc_entry,
			      &sunxi_fb_proc_screenshot_ops,
			      (void *)&sunxi_fb_proc_source_disp))
		goto err;
	if (!proc_create_data("screenshot_disp_info", 0444, proc_entry,
			      &sunxi_fb_proc_screenshot_info_ops,
			      (void *)&sunxi_fb_proc_source_disp))
		goto err;
	if (!proc_create_data("screenshot_bmp", 0444, proc_entry,
			      &sunxi_fb_proc_screenshot_bmp_ops,
			      (void *)&sunxi_fb_proc_source_blender))
		goto err;
	if (!proc_create_data("screenshot_disp_bmp", 0444, proc_entry,
			      &sunxi_fb_proc_screenshot_bmp_ops,
			      (void *)&sunxi_fb_proc_source_disp))
		goto err;

	sunxi_fb_procfs_created = true;

	return 0;

err:
	sunxi_fb_procfs_created = true;
	sunxi_fbdev_procfs_term();
	return -ENOMEM;
}

void sunxi_fbdev_procfs_term(void)
{
	struct proc_dir_entry *parent;

	if (!sunxi_fb_procfs_created)
		return;

	parent = sunxi_drm_get_procfs_dir();
	if (parent) {
		remove_proc_entry("screenshot_disp_bmp", parent);
		remove_proc_entry("screenshot_bmp", parent);
		remove_proc_entry("screenshot_disp_info", parent);
		remove_proc_entry("screenshot_disp", parent);
		remove_proc_entry("screenshot_info", parent);
		remove_proc_entry("screenshot", parent);
	}

	sunxi_fb_procfs_created = false;
}
#else
int sunxi_fbdev_procfs_init(void)
{
	return 0;
}

void sunxi_fbdev_procfs_term(void)
{
}
#endif

int fb_core_init(struct fb_create_info *create, struct display_channel_state *out_state)
{
	int ret;
	void *virtual_addr;
	struct fb_info *info;
	unsigned long device_addr;
	unsigned int height = create->height;
	unsigned int width = create->width;

	INIT_WORK(&__fb_notify.fb_work, sunxi_fb_notify_tp_work);
	info = framebuffer_alloc(platform_get_private_size(), create->drm->dev);
	if (!info) {
		fb_debug_inf("framebuffer_alloc fail\n");
		return -ENOMEM;
	}
	ret = platform_fb_init(create, info->par, &info->pseudo_palette);
	if (ret < 0) {
		fb_debug_inf("platform_fb_init fail\n");
		goto free_fb;
	}
	ret = platform_fb_memory_alloc(info->par, &virtual_addr, &device_addr, width,
						height * FB_BUFFER_CNT, create->format);
	if (ret < 0) {
		fb_debug_inf("platform_fb_memory_alloc fail\n");
		goto exit_fb;
	}

	fb_init_var(info->par, &info->var, create->format, width, height);
	fb_init_fix(&info->fix, device_addr, width * info->var.bits_per_pixel / 8, height * FB_BUFFER_CNT);
	info->screen_base = virtual_addr;
	info->fbops = &__fb_ops;
	info->flags = 0;

	register_framebuffer(info);
	platform_fb_init_finish(info->par, &info->var, out_state);
	__fb_info = info;
	sunxi_fbdev_procfs_init();
	fb_debug_inf("fb vir 0x%p phy 0x%8lx\n", virtual_addr, device_addr);
	return 0;

exit_fb:
	platform_fb_exit(create, info->par);
free_fb:
	framebuffer_release(info);
	return ret;
}

int fb_core_exit(struct fb_create_info *create)
{
	unregister_framebuffer(__fb_info);
	platform_fb_exit(create, __fb_info->par);
	platform_fb_memory_free(__fb_info->par);
	framebuffer_release(__fb_info);
	sunxi_fbdev_procfs_term();
	__fb_info = NULL;
	return 0;
}
