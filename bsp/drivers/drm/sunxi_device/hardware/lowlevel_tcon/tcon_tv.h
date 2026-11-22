/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner SoCs display driver.
 *
 * Copyright (C) 2016 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 */

#ifndef __TCON_TV_H_
#define __TCON_TV_H_

struct sunxi_tcon_tv {
	int tcon_index;
	volatile struct tcon_tv_reg *reg;
	struct sunxi_tcon_tv_ops *tcontv_ops;
	/*	add new register layput as follow if need	*/
	/*	struct tcon_tv_reg_version2 *reg2	*/
};

struct sunxi_tcon_tv_ops {
	s32 (*init)(struct sunxi_tcon_tv *tcon);
	s32 (*exit)(struct sunxi_tcon_tv *tcon);
	s32 (*irq_enable)(struct sunxi_tcon_tv *tcon, enum __lcd_irq_id_t id);
	s32 (*irq_disable)(struct sunxi_tcon_tv *tcon, enum __lcd_irq_id_t id);
	u32 (*irq_query)(struct sunxi_tcon_tv *tcon, enum __lcd_irq_id_t id);
	u32 (*get_start_delay)(struct sunxi_tcon_tv *tcon);
	s32 (*get_status)(struct sunxi_tcon_tv *tcon);
	u32 (*get_cur_line)(struct sunxi_tcon_tv *tcon);

	s32 (*open)(struct sunxi_tcon_tv *tcon);
	s32 (*close)(struct sunxi_tcon_tv *tcon);
	s32 (*set_reg_base)(struct sunxi_tcon_tv *tcon, uintptr_t base);
	s32 (*src_select)(struct sunxi_tcon_tv *tcon, enum __lcd_src_t src, unsigned int de_no);
	s32 (*src_get)(struct sunxi_tcon_tv *tcon);
	s32 (*set_timming)(struct sunxi_tcon_tv *tcon, struct disp_video_timings *timming);
	s32 (*set_ipi_format)(struct sunxi_tcon_tv *tcon, unsigned int ipi_format);
	s32 (*set_pixel_mode)(struct sunxi_tcon_tv *tcon, unsigned int pixel_mode);
	s32 (*cfg)(struct sunxi_tcon_tv *tcon, struct disp_video_timings *timing);
	s32 (*hdmi_color_remap)(struct sunxi_tcon_tv *tcon, u32 onoff);
	s32 (*black_src)(struct sunxi_tcon_tv *tcon, u32 on_off, u32 color);
	s32 (*volume_force)(struct sunxi_tcon_tv *tcon, u32 value);
	void (*show_builtin_patten)(struct sunxi_tcon_tv *tcon, u32 patten);
	void (*enable_vblank)(struct sunxi_tcon_tv *tcon, bool enable);
	s32 (*set_ceu)(struct sunxi_tcon_tv *tcon, u32 mode, s32 b, s32 c, s32 s, s32 h);

	/* tcon tv vrr ops */
	void (*vrr_vfp_jump)(struct sunxi_tcon_tv *tcon);
	u32 (*vrr_get_last_vfront)(struct sunxi_tcon_tv *tcon);
	void (*vrr_get_vtt)(struct sunxi_tcon_tv *tcon, u32 *min, u32 *max);
	void (*vrr_set_vtt)(struct sunxi_tcon_tv *tcon, u32 min, u32 max);
	void (*vrr_get_vfp)(struct sunxi_tcon_tv *tcon, u32 *min, u32 *max);
	void (*vrr_set_time_for_de)(struct sunxi_tcon_tv *tcon, u8 times);
	u8 (*vrr_get_enable)(struct sunxi_tcon_tv *tcon);
	void (*vrr_set_enable)(struct sunxi_tcon_tv *tcon);
	void (*vrr_set_disable)(struct sunxi_tcon_tv *tcon);
};

struct sunxi_tcon_tv_driver {
	struct list_head list;
	int version;
	const char *name;
	struct sunxi_tcon_tv_ops *ops;
	int (*probe)(struct sunxi_tcon_tv *tcon);
	void (*remove)(struct sunxi_tcon_tv *tcon);
};

int tcon_tv_default_init(void);
int tcon_tv_110_init(void);
int tcon_tv_200_init(void);

int sunxi_tcon_tv_register_driver(struct sunxi_tcon_tv_driver *driver);
void sunxi_tcon_tv_unregister_driver(struct sunxi_tcon_tv_driver *driver);
struct sunxi_tcon_tv_ops *sunxi_tcon_tv_get_ops(int version);

#endif
