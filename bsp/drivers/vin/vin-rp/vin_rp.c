/* SPDX-License-Identifier: GPL-2.0 */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 *
 *
 * Copyright (c) 2007-2021 Allwinnertech Co., Ltd.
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
#include "../utility/vin_log.h"
#include <linux/kernel.h>
#include <linux/module.h>

#include "vin_rp.h"
#include "../vin-isp/sunxi_isp.h"
#include "../platform/platform_cfg.h"

extern struct isp_dev *glb_isp[VIN_MAX_ISP];

/*isp rpbuf*/
static void isp_rpbuf_available_cb(struct rpbuf_buffer *buffer, void *priv)
{
}

static int isp_rpbuf_rx_cb(struct rpbuf_buffer *buffer,
				    void *data, int data_len, void *priv)
{
	struct isp_dev *isp = priv;
	void *buf_va = rpbuf_buffer_va(buffer);
	__maybe_unused unsigned long flags;
	__maybe_unused unsigned char aiisp_flags = 0, left_id = 0;

#if defined ISP_610
	if (data_len > ISP_LOAD_DRAM_SIZE + ISP_AHB_REG_SIZE) {
		vin_err("user ask for 0x%x data, it more than isp load_data 0x%x\n", data_len, ISP_LOAD_DRAM_SIZE + ISP_AHB_REG_SIZE);
		return -EINVAL;
	}

	if (data_len == ISP_SAVE_LOAD_STATISTIC_SIZE) {
		memcpy(isp->isp_save_load.vir_addr + ISP_SAVE_LOAD_REG_SIZE, buf_va, data_len);
		vin_log(VIN_LOG_RP, "isp%d receive save_load buffer from melis\n", isp->id);
		return 0;
	}

	memcpy(&isp->update_table_flag, buf_va, sizeof(unsigned int));
	//Used load_addr to set other parameters. bit[0]-[7]:aiisp_flags
	memcpy(&aiisp_flags, buf_va + 4, sizeof(unsigned char));

	if (isp->id % 2)
		left_id = isp->id - 1;
	else
		left_id = isp->id;

	mutex_lock(&isp->load_lock);
	if (isp->large_image == 3 && glb_isp[left_id]) {
		if (isp->id == left_id) {
			//ae stat region
			memcpy(&isp->ae_stat_save[0], buf_va + ISP_AHB_REG_SIZE + ISP_AE_REG_OFS, ISP_AE_REG_SIZE);
			//af stat region
			memcpy(&isp->af_stat_save[0], buf_va + ISP_AHB_REG_SIZE + ISP_AF_REG_OFS, ISP_AF_REG_SIZE);
			//awb stat region
			memcpy(&isp->awb_stat_save[0], buf_va + ISP_AHB_REG_SIZE + ISP_AWB_REG_OFS, ISP_AWB_REG_SIZE);
			//hist stat region
			memcpy(&isp->hist_stat_save[0], buf_va + ISP_AHB_REG_SIZE + ISP_HIST_REG_OFS, ISP_HIST_REG_SIZE);
			//block d2d
			memcpy(&isp->block_nr_d2d_save[0], buf_va + ISP_AHB_REG_SIZE + ISP_LOAD_REG_SIZE + ISP_FE_TBL_SIZE + ISP_D2D_EB_DNR_TBL_OFS, ISP_D2D_EB_DNR_TBL_SIZE);
			//block d3d
			memcpy(&isp->block_nr_d3d_save[0], buf_va + ISP_AHB_REG_SIZE + ISP_LOAD_REG_SIZE + ISP_FE_TBL_SIZE + ISP_D3D_EB_DNR_TBL_OFS, ISP_D3D_EB_DNR_TBL_SIZE);
			//block gca
			memcpy(&isp->gca_hv_offset_save[0], buf_va + ISP_AHB_REG_SIZE + ISP_LOAD_REG_SIZE + ISP_FE_TBL_SIZE + ISP_GCA_HV_OFFSET_TBL_OFS, ISP_GCA_HV_OFFSET_TBL_SIZE);
			isp->stat_save_flag = 1;
			if (!isp->init_done_flag) {
				isp->load_save = 1;
				return 0;
			}
		} else {
			if (isp->load_not_effect) {
				isp->load_not_effect = 0;
				if (aiisp_flags)
					isp->load_aiisp_flag = 1;
				else
					isp->load_flag = 1;
				isp->load_save = 1;
				return 0;
			}
			spin_lock_irqsave(&glb_isp[left_id]->slock, flags);
			isp->load_buf_busy = 1;
			spin_unlock_irqrestore(&glb_isp[left_id]->slock, flags);
			if (aiisp_flags) {
				memcpy(&isp->load_aiisp_shadow[0], buf_va + ISP_AHB_REG_SIZE, data_len - ISP_AHB_REG_SIZE);
				if (glb_isp[left_id]->use_isp && glb_isp[left_id]->stat_save_flag) {
					memcpy(&glb_isp[left_id]->load_aiisp_shadow[0], &isp->load_aiisp_shadow[0], ISP_LOAD_DRAM_SIZE);
					//lsc table copy to msc table
					memcpy(&glb_isp[left_id]->load_aiisp_shadow[ISP_LOAD_REG_SIZE + ISP_FE_TBL_SIZE + ISP_RSC_TBL_SIZE],
							&isp->load_aiisp_shadow[ISP_LOAD_REG_SIZE + ISP_FE_TBL_SIZE], ISP_RSC_TBL_SIZE);
					//d2d&d3d EB table
					memcpy(&glb_isp[left_id]->load_aiisp_shadow[ISP_LOAD_REG_SIZE + ISP_FE_TBL_SIZE + ISP_D2D_EB_DNR_TBL_OFS], &glb_isp[left_id]->block_nr_d2d_save[0], ISP_D2D_EB_DNR_TBL_SIZE);
					memcpy(&glb_isp[left_id]->load_aiisp_shadow[ISP_LOAD_REG_SIZE + ISP_FE_TBL_SIZE + ISP_D3D_EB_DNR_TBL_OFS], &glb_isp[left_id]->block_nr_d3d_save[0], ISP_D3D_EB_DNR_TBL_SIZE);
					//gca table
					memcpy(&glb_isp[left_id]->load_aiisp_shadow[ISP_LOAD_REG_SIZE + ISP_FE_TBL_SIZE + ISP_GCA_HV_OFFSET_TBL_OFS], &glb_isp[left_id]->gca_hv_offset_save[0], ISP_GCA_HV_OFFSET_TBL_SIZE);
					//ae stat region
					memcpy(&glb_isp[left_id]->load_aiisp_shadow[ISP_AE_REG_OFS], &glb_isp[left_id]->ae_stat_save[0], ISP_AE_REG_SIZE);
					//af stat region
					memcpy(&glb_isp[left_id]->load_aiisp_shadow[ISP_AF_REG_OFS], &glb_isp[left_id]->af_stat_save[0], ISP_AF_REG_SIZE);
					//awb stat region
					memcpy(&glb_isp[left_id]->load_aiisp_shadow[ISP_AWB_REG_OFS], &glb_isp[left_id]->awb_stat_save[0], ISP_AWB_REG_SIZE);
					//hist stat region
					memcpy(&glb_isp[left_id]->load_aiisp_shadow[ISP_HIST_REG_OFS], &glb_isp[left_id]->hist_stat_save[0], ISP_HIST_REG_SIZE);
					if (!glb_isp[left_id]->init_done_flag) {
						glb_isp[left_id]->load_aiisp_flag = 1;
						glb_isp[left_id]->init_done_flag = 1;
					}
				} else {
					vin_err("isp merge mode, but isp%d is not used\n", left_id);
				}
			} else {
				memcpy(&isp->load_shadow[0], buf_va + ISP_AHB_REG_SIZE, data_len - ISP_AHB_REG_SIZE);
				if (glb_isp[left_id]->use_isp && glb_isp[left_id]->stat_save_flag) {
					memcpy(&glb_isp[left_id]->load_shadow[0], &isp->load_shadow[0], ISP_LOAD_DRAM_SIZE);
					//lsc table copy to msc table
					memcpy(&glb_isp[left_id]->load_shadow[ISP_LOAD_REG_SIZE + ISP_FE_TBL_SIZE + ISP_RSC_TBL_SIZE],
							&isp->load_shadow[ISP_LOAD_REG_SIZE + ISP_FE_TBL_SIZE], ISP_RSC_TBL_SIZE);
					//d2d&d3d EB table
					memcpy(&glb_isp[left_id]->load_shadow[ISP_LOAD_REG_SIZE + ISP_FE_TBL_SIZE + ISP_D2D_EB_DNR_TBL_OFS], &glb_isp[left_id]->block_nr_d2d_save[0], ISP_D2D_EB_DNR_TBL_SIZE);
					memcpy(&glb_isp[left_id]->load_shadow[ISP_LOAD_REG_SIZE + ISP_FE_TBL_SIZE + ISP_D3D_EB_DNR_TBL_OFS], &glb_isp[left_id]->block_nr_d3d_save[0], ISP_D3D_EB_DNR_TBL_SIZE);
					//gca table
					memcpy(&glb_isp[left_id]->load_shadow[ISP_LOAD_REG_SIZE + ISP_FE_TBL_SIZE + ISP_GCA_HV_OFFSET_TBL_OFS], &glb_isp[left_id]->gca_hv_offset_save[0], ISP_GCA_HV_OFFSET_TBL_SIZE);
					//ae stat region
					memcpy(&glb_isp[left_id]->load_shadow[ISP_AE_REG_OFS], &glb_isp[left_id]->ae_stat_save[0], ISP_AE_REG_SIZE);
					//af stat region
					memcpy(&glb_isp[left_id]->load_shadow[ISP_AF_REG_OFS], &glb_isp[left_id]->af_stat_save[0], ISP_AF_REG_SIZE);
					//awb stat region
					memcpy(&glb_isp[left_id]->load_shadow[ISP_AWB_REG_OFS], &glb_isp[left_id]->awb_stat_save[0], ISP_AWB_REG_SIZE);
					//hist stat region
					memcpy(&glb_isp[left_id]->load_shadow[ISP_HIST_REG_OFS], &glb_isp[left_id]->hist_stat_save[0], ISP_HIST_REG_SIZE);
					if (!glb_isp[left_id]->init_done_flag) {
						glb_isp[left_id]->load_flag = 1;
						glb_isp[left_id]->init_done_flag = 1;
					}
				} else {
					vin_err("isp merge mode, but isp%d is not used\n", left_id);
				}
			}
			isp->load_buf_busy = 0;
		}
	} else {
		if (aiisp_flags)
			memcpy(&isp->load_aiisp_shadow[0], buf_va + ISP_AHB_REG_SIZE, data_len - ISP_AHB_REG_SIZE);
		else
			memcpy(&isp->load_shadow[0], buf_va + ISP_AHB_REG_SIZE, data_len - ISP_AHB_REG_SIZE);
	}

	if (aiisp_flags)
		isp->load_aiisp_flag = 1;
	else
		isp->load_flag = 1;
	isp->load_save = 1;

	mutex_unlock(&isp->load_lock);
#elif defined ISP_600
	if (data_len > ISP_LOAD_DRAM_SIZE) {
		vin_err("melis ask for 0x%x data, it more than isp load_data 0x%x\n", data_len, ISP_LOAD_DRAM_SIZE);
		return -EINVAL;
	}

	if (data_len == ISP_SAVE_LOAD_STATISTIC_SIZE) {
		memcpy(isp->isp_save_load.vir_addr + ISP_SAVE_LOAD_REG_SIZE, buf_va, data_len);
		vin_log(VIN_LOG_RP, "isp%d receive save_load buffer from melis\n", isp->id);
		return 0;
	}

	if (isp->id % 2)
		left_id = isp->id - 1;
	else
		left_id = isp->id;

	if (isp->large_image == 3 && glb_isp[left_id]) {
		if (isp->id == left_id) {
			//ae stat region
			memcpy(&isp->ae_stat_save[0], buf_va + ISP_AE_REG_OFS, ISP_AE_REG_SIZE);
			//af stat region
			memcpy(&isp->af_stat_save[0], buf_va + ISP_AF_REG_OFS, ISP_AF_REG_SIZE);
			//awb stat region
			memcpy(&isp->awb_stat_save[0], buf_va + ISP_AWB_REG_OFS, ISP_AWB_REG_SIZE);
			//hist stat region
			memcpy(&isp->hist_stat_save[0], buf_va + ISP_HIST_REG_OFS, ISP_HIST_REG_SIZE);
			//nr msc table
			memcpy(&isp->nr_msc_load_save[0], buf_va + ISP_LOAD_REG_SIZE + ISP_FE_TBL_SIZE + ISP_RSC_TBL_SIZE + ISP_RSC_TBL_SIZE, ISP_MSC_NR_TBL_SIZE);
			//return ret;
			if (!isp->init_done_flag) {
				isp->load_save = 1;
				return 0;
			}
		} else {
			spin_lock_irqsave(&glb_isp[left_id]->slock, flags);
			isp->load_buf_busy = 1;
			spin_unlock_irqrestore(&glb_isp[left_id]->slock, flags);
			memcpy(&isp->load_shadow[0], buf_va, data_len);
			if (glb_isp[left_id]->use_isp) {
				memcpy(&glb_isp[left_id]->load_shadow[0], &isp->load_shadow[0], ISP_LOAD_DRAM_SIZE);
				//AHB Registers
				memcpy(&glb_isp[left_id]->load_shadow[ISP_AHB0_MEM_OFS], &isp->load_shadow[ISP_AHB1_MEM_OFS], ISP_AHB_MEM_SIZE);
				//lsc table copy to msc table
				memcpy(&glb_isp[left_id]->load_shadow[ISP_LOAD_REG_SIZE + ISP_FE_TBL_SIZE + ISP_RSC_TBL_SIZE],
						&isp->load_shadow[ISP_LOAD_REG_SIZE + ISP_FE_TBL_SIZE], ISP_RSC_TBL_SIZE);
				//nr msc copy
				memcpy(&glb_isp[left_id]->load_shadow[ISP_LOAD_REG_SIZE + ISP_FE_TBL_SIZE + ISP_RSC_TBL_SIZE + ISP_RSC_TBL_SIZE],
						&glb_isp[left_id]->nr_msc_load_save[0], ISP_MSC_NR_TBL_SIZE);
				//ae stat region
				memcpy(&glb_isp[left_id]->load_shadow[ISP_AE_REG_OFS], &glb_isp[left_id]->ae_stat_save[0], ISP_AE_REG_SIZE);
				//af stat region
				memcpy(&glb_isp[left_id]->load_shadow[ISP_AF_REG_OFS], &glb_isp[left_id]->af_stat_save[0], ISP_AF_REG_SIZE);
				//awb stat region
				memcpy(&glb_isp[left_id]->load_shadow[ISP_AWB_REG_OFS], &glb_isp[left_id]->awb_stat_save[0], ISP_AWB_REG_SIZE);
				//hist stat region
				memcpy(&glb_isp[left_id]->load_shadow[ISP_HIST_REG_OFS], &glb_isp[left_id]->hist_stat_save[0], ISP_HIST_REG_SIZE);
				if (!glb_isp[left_id]->init_done_flag) {
					glb_isp[left_id]->load_flag = 1;
					glb_isp[left_id]->init_done_flag = 1;
				}
			} else {
				vin_err("isp merge mode, but isp%d is not used\n", left_id);
			}
			isp->load_buf_busy = 0;
		}
	} else {
		memcpy(&isp->load_shadow[0], buf_va, data_len);
	}

	isp->load_flag = 1;
	isp->load_save = 1;
#else //not ISP_610/ISP_600
	if (data_len > ISP_LOAD_DRAM_SIZE) {
		vin_err("melis ask for 0x%x data, it more than isp load_data 0x%x\n", data_len, ISP_LOAD_DRAM_SIZE);
		return -EINVAL;
	}

	memcpy(&isp->load_shadow[0], buf_va, data_len);
	isp->load_flag = 1;
	isp->load_save = 1;
#endif

	vin_log(VIN_LOG_RP, "isp%d frame number %d: receive load buffer from melis\n", isp->id, isp->isp_frame_number);

	return 0;
}

static int isp_rpbuf_destroyed_cb(struct rpbuf_buffer *buffer, void *priv)
{
	return 0;
}

static const struct rpbuf_buffer_cbs isp_rpbuf_cbs = {
	.available_cb = isp_rpbuf_available_cb,
	.rx_cb = isp_rpbuf_rx_cb,
	.destroyed_cb = isp_rpbuf_destroyed_cb,
};

static int isp_ispbe_rpbuf_rx_cb(struct rpbuf_buffer *buffer,
				    void *data, int data_len, void *priv)
{
	struct isp_dev *isp = priv;
	void *buf_va = rpbuf_buffer_va(buffer);

	if (data_len > ISP_RPBUF_ISPBE_LEN) {
		vin_err("melis ask for 0x%x data, it more than isp ispbe_data  0x%x\n", data_len, ISP_RPBUF_ISPBE_LEN);
		return -EINVAL;
	}

	memcpy(&isp->encpp_ispbe_cfg, buf_va, data_len);

	return 0;
}

static const struct rpbuf_buffer_cbs isp_ispbe_rpbuf_cbs = {
	.available_cb = isp_rpbuf_available_cb,
	.rx_cb = isp_ispbe_rpbuf_rx_cb,
	.destroyed_cb = isp_rpbuf_destroyed_cb,
};

int isp_save_rpbuf_send(struct isp_dev *isp, void *vir_buf)
{
	int ret;
	const char *buf_name;
	void *buf_va;
	int buf_len, offset;
	int data_len = ISP_STAT_TOTAL_SIZE + ISP_SAVE_LOAD_STATISTIC_SIZE;

	if (!isp->save_buffer) {
		vin_err("save rpbuf is null\n");
		return -ENOENT;
	}

	buf_name = rpbuf_buffer_name(isp->save_buffer);
	buf_va = rpbuf_buffer_va(isp->save_buffer);
	buf_len = rpbuf_buffer_len(isp->save_buffer);

	if (buf_len > roundup(data_len, 0x1000)) {
		vin_err("%s: data size(0x%x) out of buffer length(0x%x)\n",
			buf_name, roundup(data_len, 0x1000), buf_len);
		return -EINVAL;
	}

	if (!rpbuf_buffer_is_available(isp->save_buffer)) {
		vin_err("%s not available\n", buf_name);
		return -EACCES;
	}

	memcpy(buf_va, vir_buf, ISP_STAT_TOTAL_SIZE);
	memcpy(buf_va + ISP_STAT_TOTAL_SIZE, isp->isp_save_load.vir_addr + ISP_SAVE_LOAD_REG_SIZE, ISP_SAVE_LOAD_STATISTIC_SIZE);

	offset = 0;
	if (!isp->pm_status) {
		ret = rpbuf_transmit_buffer(isp->save_buffer, offset, data_len);
		if (ret < 0) {
			vin_err("%s: rpbuf_transmit_buffer failed\n", buf_name);
			return ret;
		}
	}

	vin_log(VIN_LOG_RP, "isp%d send save buffer to melis\n", isp->id);

	return data_len;
}

int vin_isp_get_hist(struct isp_dev *isp, unsigned int *hist_buf)
{
	void *buf_va;
	const char *buf_name;
	int hist_len = ISP_STAT_HIST0_MEM_SIZE;
	int hist_offset = ISP_STAT_HIST0_MEM_OFS;
	struct isp_stat *stat = &isp->h3a_stat;

	if (!isp->save_buffer) {
		vin_err("save rpbuf is null\n");
		return -ENOENT;
	}

	buf_name = rpbuf_buffer_name(isp->save_buffer);
	buf_va = rpbuf_buffer_va(isp->save_buffer);

	if (!rpbuf_buffer_is_available(isp->save_buffer)) {
		vin_err("%s not available\n", buf_name);
		return -EACCES;
	}

	mutex_lock(&stat->ioctl_lock);
	memcpy(hist_buf, buf_va + hist_offset, hist_len);
	mutex_unlock(&stat->ioctl_lock);

	vin_log(VIN_LOG_RP, "isp%d save hist buffer to user\n", isp->id);

	return hist_len;
}

int isp_ldci_rpbuf_send(struct isp_dev *isp, void *vir_buf)
{
#if defined ISP_600
	int ret;
	const char *buf_name;
	void *buf_va;
	int buf_len, offset;
	int data_len = ISP_RPBUF_LDCI_LEN;

	if (!isp->ldci_buffer) {
		vin_err("ldci rpbuf is null\n");
		return -ENOENT;
	}

	buf_name = rpbuf_buffer_name(isp->ldci_buffer);
	buf_va = rpbuf_buffer_va(isp->ldci_buffer);
	buf_len = rpbuf_buffer_len(isp->ldci_buffer);

	if (buf_len > roundup(data_len, 0x1000)) {
		vin_err("%s: data size(0x%x) out of buffer length(0x%x)\n",
			buf_name, roundup(data_len, 0x1000), buf_len);
		return -EINVAL;
	}

	if (!rpbuf_buffer_is_available(isp->ldci_buffer)) {
		vin_err("%s not available\n", buf_name);
		return -EACCES;
	}

	memcpy(buf_va, vir_buf, ISP_RPBUF_LDCI_LEN);

	offset = 0;
	ret = rpbuf_transmit_buffer(isp->ldci_buffer, offset, data_len);
	if (ret < 0) {
		vin_err("%s: rpbuf_transmit_buffer failed\n", buf_name);
		return ret;
	}

	vin_log(VIN_LOG_RP, "isp%d send ldci buffer to melis\n", isp->id);

	return data_len;
#else
	return 0;
#endif
}

int isp_rpbuf_create(struct isp_dev *isp)
{
	const char *load_name, *save_name;
	__maybe_unused const char *ldci_name, *ispbe_name;
	int load_len, save_len;
	__maybe_unused int ldci_len, ispbe_len;

	if (isp->controller == NULL) {
		vin_err("isp%d:rpbuf controller is NULL, can not to create rpbuf\n", isp->id);
		return -ENOENT;
	}

	if (isp->id == 0) {
		load_name = ISP0_RPBUF_LOAD_NAME;
		save_name = ISP0_RPBUF_SAVE_NAME;
		ldci_name = ISP0_RPBUF_LDCI_NAME;
		ispbe_name = ISP0_RPBUF_ISPBE_NAME;
	} else if (isp->id == 1) {
		load_name = ISP1_RPBUF_LOAD_NAME;
		save_name = ISP1_RPBUF_SAVE_NAME;
		ldci_name = ISP1_RPBUF_LDCI_NAME;
		ispbe_name = ISP1_RPBUF_ISPBE_NAME;
	} else if (isp->id == 2) {
		load_name = ISP2_RPBUF_LOAD_NAME;
		save_name = ISP2_RPBUF_SAVE_NAME;
		ldci_name = ISP2_RPBUF_LDCI_NAME;
		ispbe_name = ISP2_RPBUF_ISPBE_NAME;
	} else if (isp->id == 3) {
		load_name = ISP3_RPBUF_LOAD_NAME;
		save_name = ISP3_RPBUF_SAVE_NAME;
		ldci_name = ISP3_RPBUF_LDCI_NAME;
		ispbe_name = ISP3_RPBUF_ISPBE_NAME;
	} else {
		vin_err("isp%d not support rpbuf\n", isp->id);
		return -ENOENT;
	}

	if (rpbuf_wait_controller_ready(isp->controller, 1000)) {
		vin_err("rpbuf controller wait ready timeout.\n");
		return -ENOENT;
	}

	load_len = roundup(ISP_RPBUF_LOAD_LEN, 0x1000);
	isp->load_buffer = rpbuf_alloc_buffer(isp->controller, load_name, load_len,
						NULL, &isp_rpbuf_cbs, (void *)isp);
	if (!isp->load_buffer) {
		vin_err("rpbuf_alloc_buffer load failed\n");
		return -ENOENT;
	}
	rpbuf_buffer_set_sync(isp->load_buffer, true);

	save_len = roundup(ISP_RPBUF_SAVE_LEN, 0x1000);
	isp->save_buffer = rpbuf_alloc_buffer(isp->controller, save_name, save_len,
						NULL, NULL, (void *)isp);
	if (!isp->save_buffer) {
		vin_err("rpbuf_alloc_buffer save failed\n");
		return -ENOENT;
	}
	rpbuf_buffer_set_sync(isp->save_buffer, true);

#if defined ISP_600
	ldci_len = roundup(ISP_RPBUF_LDCI_LEN, 0x1000);
	isp->ldci_buffer = rpbuf_alloc_buffer(isp->controller, ldci_name, ldci_len,
						NULL, NULL, (void *)isp);
	if (!isp->ldci_buffer) {
		vin_err("rpbuf_alloc_buffer ldci failed\n");
		return -ENOENT;
	}
	rpbuf_buffer_set_sync(isp->ldci_buffer, true);
#endif

#if defined ISP_610
	ispbe_len = roundup(ISP_RPBUF_ISPBE_LEN, 0x1000);
	isp->ispbe_buffer = rpbuf_alloc_buffer(isp->controller, ispbe_name, ispbe_len,
						NULL, &isp_ispbe_rpbuf_cbs, (void *)isp);
	if (!isp->ispbe_buffer) {
		vin_err("rpbuf_alloc_buffer ispbe failed\n");
		return -ENOENT;
	}
	rpbuf_buffer_set_sync(isp->ispbe_buffer, true);
#endif

	return 0;
}

int isp_rpbuf_destroy(struct isp_dev *isp)
{
	int ret;

	ret = rpbuf_free_buffer(isp->load_buffer);
	if (ret < 0) {
		vin_err("rpbuf_free_buffer load failed\n");
		return ret;
	}

	ret = rpbuf_free_buffer(isp->save_buffer);
	if (ret < 0) {
		vin_err("rpbuf_free_buffer save failed\n");
		return ret;
	}

#if defined ISP_600
	ret = rpbuf_free_buffer(isp->ldci_buffer);
	if (ret < 0) {
		vin_err("rpbuf_free_buffer ldci failed\n");
		return ret;
	}
#endif

#if defined ISP_610
	ret = rpbuf_free_buffer(isp->ispbe_buffer);
	if (ret < 0) {
		vin_err("rpbuf_free_buffer ispbe failed\n");
		return ret;
	}
#endif

	isp->load_buffer = NULL;
	isp->save_buffer = NULL;
	isp->ldci_buffer = NULL;
	isp->ispbe_buffer = NULL;

	return 0;
}

#if IS_ENABLED(CONFIG_ISP_SERVER_MELIS)
int isp_tunning_rpbuf_send(struct isp_dev *isp, char *path, int cfg_id)
{
	int ret;
	const char *buf_name;
	void *buf_va, *src, *data;
	char *char_ptr = NULL;
#if defined ISP_600
	enum isp_triger_type *triger_src = NULL;
#else
	unsigned char *triger_src = NULL;
#endif
	int buf_len;
	int i, src_ofs, data_offset = 30, triger[30], special[2];
	int data_len_max = ISP_RPBUF_TUNNING_LEN - data_offset - 1;
	int *id = NULL, *offset = NULL, *len = NULL, *done = NULL, *write = NULL;
	char *sub_cmd = NULL;
	char fdstr[128], tmp;
	struct file *file_fd = NULL;
#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 15, 0)
	mm_segment_t old_fs;
#endif
	loff_t pos = 0;

	if (!isp->tunning_buffer) {
		vin_err("tunning rpbuf is null\n");
		return -ENOENT;
	}

	buf_name = rpbuf_buffer_name(isp->tunning_buffer);
	buf_va = rpbuf_buffer_va(isp->tunning_buffer);
	buf_len = rpbuf_buffer_len(isp->tunning_buffer);

	if (buf_len > roundup(ISP_RPBUF_TUNNING_LEN, 0x1000)) {
		vin_err("%s: data size(0x%x) out of buffer length(0x%x)\n",
			buf_name, roundup(ISP_RPBUF_TUNNING_LEN, 0x1000), buf_len);
		return -EINVAL;
	}

	if (!rpbuf_buffer_is_available(isp->tunning_buffer)) {
		vin_err("%s not available\n", buf_name);
		return -EACCES;
	}

	id = (int *)buf_va;
	offset = (int *)(buf_va + 4);
	len = (int *)(buf_va + 8);
	done = (int *)(buf_va + 12);
	write = (int *)(buf_va + 16);
	sub_cmd = (char *)(buf_va + 20);
	data = buf_va + data_offset;
	if (cfg_id == ISP_CTRL_SET_ISP_PARAM) {
		if (!isp->isp_param) {
			vin_err("isp->isp_param is NULL.\n");
			return -EINVAL;
		}
		//read cfg
		sprintf(fdstr, "%s/cfg", path);
		file_fd = filp_open(fdstr, O_RDONLY, 0);
		if (IS_ERR(file_fd)) {
			vin_err("open %s failed.\n", fdstr);
			return -EACCES;
		} else {
			pos = 0;
#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 15, 0)
			old_fs = get_fs();
			set_fs(KERNEL_DS);
			ret = vfs_read(file_fd, (char *)isp->isp_param, sizeof(struct isp_param_config), &pos);
			set_fs(old_fs);
#else
			ret = kernel_read(file_fd, (char *)isp->isp_param, sizeof(struct isp_param_config), &pos);
#endif
			if (ret < 0) {
				vin_err("read %s failed: %zd\n", fdstr, ret);
				return -EACCES;
		    }
			filp_close(file_fd, NULL);
			file_fd = NULL;
		}
		//read ir
		sprintf(fdstr, "%s/ir", path);
		file_fd = filp_open(fdstr, O_RDONLY, 0);
		if (IS_ERR(file_fd)) {
			vin_err("open %s failed.\n", fdstr);
			return -EACCES;
		} else {
			pos = 0;
#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 15, 0)
			old_fs = get_fs();
			set_fs(KERNEL_DS);
			ret = vfs_read(file_fd, &tmp, sizeof(char), &pos);
			set_fs(old_fs);
#else
			ret = kernel_read(file_fd, &tmp, sizeof(char), &pos);
#endif
			if (ret < 0) {
				vin_err("read %s failed: %zd\n", fdstr, ret);
				return -EACCES;
		    }
			special[0] = tmp - '0';
			if (special[0] > 1) {
				vin_err("ir = %d value is error.\n", special[0]);
				special[0] = 0;
			}
			filp_close(file_fd, NULL);
			file_fd = NULL;
		}
		//read colorspace
		sprintf(fdstr, "%s/colorspace", path);
		file_fd = filp_open(fdstr, O_RDONLY, 0);
		if (IS_ERR(file_fd)) {
			vin_err("open %s failed.\n", fdstr);
			return -EACCES;
		} else {
			pos = 0;
#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 15, 0)
			old_fs = get_fs();
			set_fs(KERNEL_DS);
			ret = vfs_read(file_fd, &tmp, sizeof(char), &pos);
			set_fs(old_fs);
#else
			ret = kernel_read(file_fd, &tmp, sizeof(char), &pos);
#endif
			if (ret < 0) {
				vin_err("read %s failed: %zd\n", fdstr, ret);
				return -EACCES;
		    }
			special[1] = tmp - '0';
			if (special[1] > 5) {
				vin_err("colorspace = %d value is error.\n", special[1]);
				special[1] = 0;
			}
			filp_close(file_fd, NULL);
			file_fd = NULL;
		}
		//isp_test_settings
		src_ofs = 0;
		src = &isp->isp_param->isp_test_settings;
		while (src_ofs < sizeof(struct isp_test_param)) {
			*id = ISP_CTRL_GET_ISP_PARAM;
			sprintf(sub_cmd, "test");
			*offset = src_ofs;
			if (sizeof(struct isp_test_param) - src_ofs > data_len_max) {
				*len = data_len_max;
			} else {
				*len = sizeof(struct isp_test_param) - src_ofs;
			}
			*done = 0;
			*write = 0;
			memcpy(data, src + src_ofs, *len);
			ret = rpbuf_transmit_buffer(isp->tunning_buffer, 0, ISP_RPBUF_TUNNING_LEN);
			if (ret < 0) {
				vin_err("%s: rpbuf_transmit_buffer failed\n", buf_name);
				return -EINVAL;
			}
			//usleep_range(10000, 10500);
			src_ofs += *len;
		}
		//isp_3a_settings
		src_ofs = 0;
		src = &isp->isp_param->isp_3a_settings;
		while (src_ofs < sizeof(struct isp_3a_param)) {
			*id = ISP_CTRL_GET_ISP_PARAM;
			sprintf(sub_cmd, "3a");
			*offset = src_ofs;
			if (sizeof(struct isp_3a_param) - src_ofs > data_len_max) {
				*len = data_len_max;
			} else {
				*len = sizeof(struct isp_3a_param) - src_ofs;
			}
			*done = 0;
			*write = 0;
			memcpy(data, src + src_ofs, *len);
			ret = rpbuf_transmit_buffer(isp->tunning_buffer, 0, ISP_RPBUF_TUNNING_LEN);
			if (ret < 0) {
				vin_err("%s: rpbuf_transmit_buffer failed\n", buf_name);
				return -EINVAL;
			}
			//usleep_range(10000, 10500);
			src_ofs += *len;
		}
		//isp_tunning_settings
		src_ofs = 0;
		src = &isp->isp_param->isp_tunning_settings;
		while (src_ofs < sizeof(struct isp_tunning_param)) {
			*id = ISP_CTRL_GET_ISP_PARAM;
			sprintf(sub_cmd, "tunn");
			*offset = src_ofs;
			if (sizeof(struct isp_tunning_param) - src_ofs > data_len_max) {
				*len = data_len_max;
			} else {
				*len = sizeof(struct isp_tunning_param) - src_ofs;
			}
			*done = 0;
			*write = 0;
			memcpy(data, src + src_ofs, *len);
			ret = rpbuf_transmit_buffer(isp->tunning_buffer, 0, ISP_RPBUF_TUNNING_LEN);
			if (ret < 0) {
				vin_err("%s: rpbuf_transmit_buffer failed\n", buf_name);
				return -EINVAL;
			}
			//usleep_range(10000, 10500);
			src_ofs += *len;
		}
		//isp_iso_settings
		src_ofs = 0;
#if defined ISP_600
		triger_src = (enum isp_triger_type *)&isp->isp_param->isp_iso_settings.triger;
		for (i = 0; i < sizeof(isp_dynamic_triger_t) / sizeof(enum isp_triger_type); i++) {
			triger[i] = *triger_src;
			triger_src++;
			src_ofs += sizeof(int);
		}
		memcpy(data, triger, (sizeof(isp_dynamic_triger_t) / sizeof(enum isp_triger_type)) * sizeof(int));
		char_ptr = (char *)(data + (sizeof(isp_dynamic_triger_t) / sizeof(enum isp_triger_type)) * sizeof(int));
#else //ISP_610
		triger_src = (unsigned char *)&isp->isp_param->isp_iso_settings.triger;
		for (i = 0; i < sizeof(isp_dynamic_triger_t) / sizeof(unsigned char); i++) {
			triger[i] = *triger_src;
			triger_src++;
			src_ofs += sizeof(int);
		}
		memcpy(data, triger, (sizeof(isp_dynamic_triger_t) / sizeof(unsigned char)) * sizeof(int));
		char_ptr = (char *)(data + (sizeof(isp_dynamic_triger_t) / sizeof(unsigned char)) * sizeof(int));
#endif
		memcpy(char_ptr, &isp->isp_param->isp_iso_settings.isp_lum_mapping_point[0], 14 * sizeof(HW_S32));
		char_ptr += 14 * sizeof(HW_S32);
		src_ofs += 14 * sizeof(HW_S32);
		memcpy(char_ptr, &isp->isp_param->isp_iso_settings.isp_gain_mapping_point[0], 14 * sizeof(HW_S32));
		char_ptr += 14 * sizeof(HW_S32);
		src_ofs += 14 * sizeof(HW_S32);
		*id = ISP_CTRL_GET_ISP_PARAM;
		*offset = 0;
		*len = src_ofs;
		*done = 0;
		*write = 0;
		sprintf(sub_cmd, "trig");
		ret = rpbuf_transmit_buffer(isp->tunning_buffer, 0, ISP_RPBUF_TUNNING_LEN);
		if (ret < 0) {
			vin_err("%s: rpbuf_transmit_buffer failed\n", buf_name);
			return -EINVAL;
		}
		//usleep_range(10000, 10500);
		src_ofs = 0;
		src = &isp->isp_param->isp_iso_settings.isp_dynamic_cfg[0];
		while (src_ofs < (14 * sizeof(struct isp_dynamic_config))) {
			*id = ISP_CTRL_GET_ISP_PARAM;
			sprintf(sub_cmd, "dyna");
			*offset = src_ofs;
			if ((14 * sizeof(struct isp_dynamic_config)) - src_ofs > data_len_max) {
				*len = data_len_max;
				*write = 0;
			} else {
				*len = (14 * sizeof(struct isp_dynamic_config)) - src_ofs;
				*write = 1;
			}
			*done = 0;
			memcpy(data, src + src_ofs, *len);
			ret = rpbuf_transmit_buffer(isp->tunning_buffer, 0, ISP_RPBUF_TUNNING_LEN);
			if (ret < 0) {
				vin_err("%s: rpbuf_transmit_buffer failed\n", buf_name);
				return -EINVAL;
			}
			//usleep_range(10000, 10500);
			src_ofs += *len;
		}
		//special_ctrl
		*id = ISP_CTRL_GET_ISP_PARAM;
		memcpy(data, &special[0], sizeof(special));
		*offset = 0;
		*len = sizeof(special);
		*done = 1;
		*write = 1;
		sprintf(sub_cmd, "spec");
		ret = rpbuf_transmit_buffer(isp->tunning_buffer, 0, ISP_RPBUF_TUNNING_LEN);
		if (ret < 0) {
			vin_err("%s: rpbuf_transmit_buffer failed\n", buf_name);
			return -EINVAL;
		}
	} else {
		vin_err("Unknown ctrl. %d\n", cfg_id);
		return -EINVAL;
	}
	vin_log(VIN_LOG_RP, "isp%d send tunning buffer to melis\n", isp->id);

	return 0;
}

static int isp_tunning_rpbuf_rx_cb(struct rpbuf_buffer *buffer,
				    void *data, int data_len, void *priv)
{
	struct isp_dev *isp = priv;
	void *dst, *buf_va = rpbuf_buffer_va(buffer);
	int i, ret, triger[30], version, special[2], data_offset = 30;
	char *char_ptr = NULL;
	int *id = NULL, *offset = NULL, *len = NULL, *done = NULL, *write_flag = NULL;
#if defined ISP_600
	enum isp_triger_type *triger_dst = NULL;
#else
	unsigned char *triger_dst = NULL;
#endif
	char sub_cmd[5], tmp[5], fdstr[128];
#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 15, 0)
	mm_segment_t old_fs;
#endif
	struct file *file_fd = NULL;
	loff_t pos = 0;

	if (data_len > ISP_RPBUF_TUNNING_LEN) {
		vin_err("melis ask for 0x%x data, it more than isp tunning_data  0x%lx\n", data_len, (long unsigned int)ISP_RPBUF_TUNNING_LEN);
		return -EINVAL;
	}

	id = (int *)buf_va;
	offset = (int *)(buf_va + 4);
	len = (int *)(buf_va + 8);
	done = (int *)(buf_va + 12);
	write_flag = (int *)(buf_va + 16);
	memcpy(sub_cmd, buf_va + 20, sizeof(sub_cmd));
	data = buf_va + data_offset;
	//vin_print("id = %d, offset = %d, len = %d, done = %d, write_flag = %d, sub_cmd = %s.\n", *id, *offset, *len, *done, *write_flag, sub_cmd);

	if (*id == ISP_CTRL_GET_ISP_PARAM) {
		if (!isp->isp_param) {
			vin_err("isp->isp_param is NULL.\n");
			return -EINVAL;
		}
		if (!strcmp(sub_cmd, "test")) {
			//isp_test_settings
			dst = &isp->isp_param->isp_test_settings;
			memcpy(dst + *offset, data, *len);
		} else if (!strcmp(sub_cmd, "3a")) {
			//isp_3a_settings
			dst = &isp->isp_param->isp_3a_settings;
			memcpy(dst + *offset, data, *len);
		} else if (!strcmp(sub_cmd, "tunn")) {
			//isp_tunning_settings
			dst = &isp->isp_param->isp_tunning_settings;
			memcpy(dst + *offset, data, *len);
		} else if (!strcmp(sub_cmd, "trig")) {
			//isp_iso_settings --- triger
#if defined ISP_600
			memcpy(triger, data, (sizeof(isp_dynamic_triger_t) / sizeof(enum isp_triger_type)) * sizeof(int));
			triger_dst = (enum isp_triger_type *)&isp->isp_param->isp_iso_settings.triger;
			for (i = 0; i < sizeof(isp_dynamic_triger_t) / sizeof(enum isp_triger_type); i++) {
				*triger_dst = triger[i];
				triger_dst++;
			}
			char_ptr = (char *)(data + (sizeof(isp_dynamic_triger_t) / sizeof(enum isp_triger_type)) * sizeof(int));
#else //ISP_610
			memcpy(triger, data, (sizeof(isp_dynamic_triger_t) / sizeof(unsigned char)) * sizeof(int));
			triger_dst = (unsigned char *)&isp->isp_param->isp_iso_settings.triger;
			for (i = 0; i < sizeof(isp_dynamic_triger_t) / sizeof(unsigned char); i++) {
				*triger_dst = triger[i];
				triger_dst++;
			}
			char_ptr = (char *)(data + (sizeof(isp_dynamic_triger_t) / sizeof(unsigned char)) * sizeof(int));
#endif
			memcpy(isp->isp_param->isp_iso_settings.isp_lum_mapping_point, char_ptr, 14 * sizeof(HW_S32));
			char_ptr += 14 * sizeof(HW_S32);
			memcpy(isp->isp_param->isp_iso_settings.isp_gain_mapping_point, char_ptr, 14 * sizeof(HW_S32));
			char_ptr += 14 * sizeof(HW_S32);
		} else if (!strcmp(sub_cmd, "dyna")) {
			//isp_iso_settings --- dynamic_cfg
			dst = &isp->isp_param->isp_iso_settings.isp_dynamic_cfg[0];
			memcpy(dst + *offset, data, *len);
			if (*write_flag == 1) {
				sprintf(fdstr, "%s/cfg", isp->isp_tunning_path);
				file_fd = filp_open(fdstr, O_RDWR | O_CREAT, 0644);
				if (IS_ERR(file_fd)) {
					vin_err("open %s failed.\n", fdstr);
					return -EINVAL;
				} else {
#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 15, 0)
					old_fs = get_fs();
					set_fs(KERNEL_DS);
					pos = 0;
					ret = vfs_write(file_fd, (char *)isp->isp_param, sizeof(struct isp_param_config), &pos);
					if (ret < 0) {
						vin_err("write %s failed: %zd.\n", fdstr, ret);
					}
					set_fs(old_fs);
#else
					pos = 0;
					ret = kernel_write(file_fd, (char *)isp->isp_param, sizeof(struct isp_param_config), &pos);
					if (ret < 0) {
						vin_err("write %s failed: %zd.\n", fdstr, ret);
					} else {
						vfs_fsync(file_fd, 0);
					}
#endif
					filp_close(file_fd, NULL);
					file_fd = NULL;
				}
			}
		} else if (!strcmp(sub_cmd, "ver")) {
			//version
			memcpy(&version, data, sizeof(version));
			if (*write_flag == 1) {
				sprintf(tmp, "%d", version);
				sprintf(fdstr, "%s/version", isp->isp_tunning_path);
				file_fd = filp_open(fdstr, O_RDWR | O_CREAT, 0644);
				if (IS_ERR(file_fd)) {
					vin_err("open %s failed.\n", fdstr);
					return -EINVAL;
				} else {
#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 15, 0)
					old_fs = get_fs();
					set_fs(KERNEL_DS);
					pos = 0;
					ret = vfs_write(file_fd, tmp, strlen(tmp), &pos);
					if (ret < 0) {
						vin_err("write %s failed: %zd.\n", fdstr, ret);
					}
					set_fs(old_fs);
#else
					pos = 0;
					ret = kernel_write(file_fd, tmp, strlen(tmp), &pos);
					if (ret < 0) {
						vin_err("write %s failed: %zd.\n", fdstr, ret);
					} else {
						vfs_fsync(file_fd, 0);
					}
#endif
					filp_close(file_fd, NULL);
					file_fd = NULL;
				}
			}
		} else if (!strcmp(sub_cmd, "spec")) {
			//ir,colorspace
			memcpy(&special[0], data, sizeof(special));
			if (*write_flag == 1) {
				sprintf(tmp, "%d", special[0]);
				sprintf(fdstr, "%s/ir", isp->isp_tunning_path);
				file_fd = filp_open(fdstr, O_RDWR | O_CREAT, 0644);
				if (IS_ERR(file_fd)) {
					vin_err("open %s failed.\n", fdstr);
					return -EINVAL;
				} else {
#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 15, 0)
					old_fs = get_fs();
					set_fs(KERNEL_DS);
					pos = 0;
					ret = vfs_write(file_fd, tmp, strlen(tmp), &pos);
					if (ret < 0) {
						vin_err("write %s failed: %zd.\n", fdstr, ret);
					}
					set_fs(old_fs);
#else
					pos = 0;
					ret = kernel_write(file_fd, tmp, strlen(tmp), &pos);
					if (ret < 0) {
						vin_err("write %s failed: %zd.\n", fdstr, ret);
					} else {
						vfs_fsync(file_fd, 0);
					}
#endif
					filp_close(file_fd, NULL);
					file_fd = NULL;
				}

				sprintf(tmp, "%d", special[1]);
				sprintf(fdstr, "%s/colorspace", isp->isp_tunning_path);
				file_fd = filp_open(fdstr, O_RDWR | O_CREAT, 0644);
				if (IS_ERR(file_fd)) {
					vin_err("open %s failed.\n", fdstr);
					return -EINVAL;
				} else {
#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 15, 0)
					old_fs = get_fs();
					set_fs(KERNEL_DS);
					pos = 0;
					ret = vfs_write(file_fd, tmp, strlen(tmp), &pos);
					if (ret < 0) {
						vin_err("write %s failed: %zd.\n", fdstr, ret);
					}
					set_fs(old_fs);
#else
					pos = 0;
					ret = kernel_write(file_fd, tmp, strlen(tmp), &pos);
					if (ret < 0) {
						vin_err("write %s failed: %zd.\n", fdstr, ret);
					} else {
						vfs_fsync(file_fd, 0);
					}
#endif
					filp_close(file_fd, NULL);
					file_fd = NULL;
				}
			}
		}
		if (*done == 1)
			isp->isp_tunning_update = 1;
	} else if (*id == ISP_CTRL_GET_LOG) {
		if (!strcmp(sub_cmd, "log")) {
			if (*write_flag == 1) {
				sprintf(fdstr, "%s/LOG/Info", isp->isp_tunning_path);
				file_fd = filp_open(fdstr, O_RDWR | O_CREAT, 0644);
				if (IS_ERR(file_fd)) {
					vin_err("open %s failed.\n", fdstr);
					return -EINVAL;
				} else {
#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 15, 0)
					old_fs = get_fs();
					set_fs(KERNEL_DS);
					pos = 0;
					ret = vfs_write(file_fd, data, *len, &pos);
					if (ret < 0) {
						vin_err("write %s failed: %zd.\n", fdstr, ret);
					}
					set_fs(old_fs);
#else
					pos = 0;
					ret = kernel_write(file_fd, data, *len, &pos);
					if (ret < 0) {
						vin_err("write %s failed: %zd.\n", fdstr, ret);
					} else {
						vfs_fsync(file_fd, 0);
					}
#endif
					filp_close(file_fd, NULL);
					file_fd = NULL;
				}
			}
		}
		if (*done == 1)
			isp->isp_tunning_update = 1;
	} else if (*id == ISP_CTRL_GET_3A_STAT) {
		if (!strcmp(sub_cmd, "ae")) {
			sprintf(fdstr, "%s/3a_stat/ae", isp->isp_tunning_path);
		} else if (!strcmp(sub_cmd, "awb")) {
			sprintf(fdstr, "%s/3a_stat/awb", isp->isp_tunning_path);
		} else if (!strcmp(sub_cmd, "d3d")) {
			sprintf(fdstr, "%s/3a_stat/d3d_k", isp->isp_tunning_path);
		} else if (!strcmp(sub_cmd, "m_t")) {
			sprintf(fdstr, "%s/3a_stat/mot_tex", isp->isp_tunning_path);
		}
		file_fd = filp_open(fdstr, O_RDWR | O_CREAT, 0644);
		if (IS_ERR(file_fd)) {
			vin_err("open %s failed.\n", fdstr);
			return -EINVAL;
		} else {
#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 15, 0)
			old_fs = get_fs();
			set_fs(KERNEL_DS);
			pos = *offset;
			ret = vfs_write(file_fd, data, *len, &pos);
			if (ret < 0) {
				vin_err("write %s failed: %zd.\n", fdstr, ret);
			}
			set_fs(old_fs);
#else
			pos = *offset;
			ret = kernel_write(file_fd, data, *len, &pos);
			if (ret < 0) {
				vin_err("write %s failed: %zd.\n", fdstr, ret);
			} else {
				vfs_fsync(file_fd, 0);
			}
#endif
			filp_close(file_fd, NULL);
			file_fd = NULL;
		}
		if (*done == 1)
			isp->isp_tunning_update = 1;
	}

	return 0;
}

static const struct rpbuf_buffer_cbs isp_tunning_rpbuf_cbs = {
	.available_cb = isp_rpbuf_available_cb,
	.rx_cb = isp_tunning_rpbuf_rx_cb,
	.destroyed_cb = isp_rpbuf_destroyed_cb,
};

int isp_tunning_rpbuf_create(struct isp_dev *isp)
{
	const char *tunning_name;
	int tunning_len;

	if (isp->tunning_buffer) {
		vin_err("rpbuf_alloc_buffer tunning repeated\n");
		return 0;
	}

	if (isp->controller == NULL) {
		vin_err("isp%d:rpbuf controller is NULL, can not to create rpbuf\n", isp->id);
		return -ENOENT;
	}

	if (isp->id == 0) {
		tunning_name = ISP0_RPBUF_TUNNING_NAME;
	} else if (isp->id == 1) {
		tunning_name = ISP1_RPBUF_TUNNING_NAME;
	} else if (isp->id == 2) {
		tunning_name = ISP2_RPBUF_TUNNING_NAME;
	} else if (isp->id == 3) {
		tunning_name = ISP3_RPBUF_TUNNING_NAME;
	} else {
		vin_err("isp%d not support rpbuf\n", isp->id);
		return -ENOENT;
	}

	if (rpbuf_wait_controller_ready(isp->controller, 1000)) {
		vin_err("rpbuf controller wait ready timeout.\n");
		return -ENOENT;
	}

	tunning_len = roundup(ISP_RPBUF_TUNNING_LEN, 0x1000);
	isp->tunning_buffer = rpbuf_alloc_buffer(isp->controller, tunning_name, tunning_len,
						NULL, &isp_tunning_rpbuf_cbs, (void *)isp);
	if (!isp->tunning_buffer) {
		vin_err("rpbuf_alloc_buffer tunning failed\n");
		return -ENOENT;
	}
	rpbuf_buffer_set_sync(isp->tunning_buffer, true);
	return 0;
}

int isp_tunning_rpbuf_destroy(struct isp_dev *isp)
{
	int ret;

	if (!isp->tunning_buffer) {
		vin_err("rpbuf_free_buffer tunning repeated\n");
		return 0;
	}

	ret = rpbuf_free_buffer(isp->tunning_buffer);
	if (ret < 0) {
		vin_err("rpbuf_free_buffer tunning failed\n");
		return ret;
	}

	isp->tunning_buffer = NULL;
	return 0;
}
#endif

/* isp rpmsg */
int isp_rpmsg_send(struct isp_dev *isp, void *data, int len)
{
	int ret = 0;

	if (!isp->rpmsg)
		return -1;

	vin_log(VIN_LOG_RP, "isp%d rpmsg_send, cmd is %d\n", isp->id, *((unsigned int *)data + 0));

	ret = rpmsg_send(isp->rpmsg->ept, data, len);
	if (ret) {
		vin_err("rpmsg_send failed, cmd is %d\n", *((unsigned int *)data + 0));
	}

	return ret;
}

int isp_rpmsg_trysend(struct isp_dev *isp, void *data, int len)
{
	int ret = 0;

	if (!isp->rpmsg)
		return -1;

	vin_log(VIN_LOG_RP, "isp%d rpmsg_send, cmd is %d\n", isp->id, *((unsigned int *)data + 0));

	ret = rpmsg_trysend(isp->rpmsg->ept, data, len);
	if (ret) {
		vin_err("rpmsg_send failed, cmd is %d\n", *((unsigned int *)data + 0));
	}

	return ret;
}

static int isp_rpmsg_cb(struct rpmsg_device *rpdev, void *data, int len,
						void *priv, u32 src)
{
	struct isp_dev *isp = priv;
	unsigned int *p = data;
	vin_log(VIN_LOG_RP, "isp%d_rpmsg_cb, cmd is %d\n", isp->id, p[0]);

	switch (p[0]) {
	case ISP_REQUEST_SENSOR_INFO:
		isp_config_sensor_info(isp);
		break;
	case ISP_SET_SENSOR_EXP_GAIN:
		isp_sensor_set_exp_gain(isp, data);
		break;
	case ISP_SET_STAT_EN:
		isp_stat_enable(&isp->h3a_stat, p[1]);
		break;
	case ISP_SET_SAVE_AE:
		isp_save_ae(isp, p + 1);
		break;
	case ISP_SET_ENCPP_DATA:
		isp_set_encpp_cfg(isp, data);
		break;
	case ISP_SET_IR_STATUS:
		isp_set_ir_cfg(isp, data);
		break;
	case ISP_SET_ATTR_IOCTL:
		isp_update_isp_attr_cfg(isp, data);
		break;
	case ISP_SYNC_INFO_TO_VIN:
		vin_sync_isp_info_node(isp, &p[1]);
		break;
	case ISP_REQUEST_SENSOR_STATE:
		isp_get_sensor_state(isp);
		break;
	case ISP_SET_GTM_TPYE:
		isp->gtm_type = p[1];
		vin_print("gtm type is %d\n", p[1]);
		break;
	case ISP_SET_SYS_RESET:
		isp->isp_server_reset = 1;
		vin_print("melis system reset, isp_server set reset\n");
		break;
	case ISP_SET_MIPI_SWITCH:
		isp_sensor_set_mipi_switch(isp, data);
		break;
	case ISP_DQ_TDM_BUFFER:
		isp_tdm_dqbuffer(isp, data);
		break;
	case ISP_SEND_HDR_EXIF:
		isp_update_isp_hdr_exif_cfg(isp, data);
		break;
	case ISP_SET_PREROLL_FINAL_ADDR:
		isp_sensor_set_preroll_final_addr(isp, p[1]);
		vin_print("preroll final addr is 0x%08x\n", p[1]);
		break;
	}

	return 0;
}

static int isp_rpmsg_probe(struct rpmsg_device *rpdev)
{
	int isp_id;

	/* wo need to announce the new ept to remote */
	rpdev->announce = rpdev->src != RPMSG_ADDR_ANY;
	if (!strcmp(rpdev->id.name, ISP0_RPMSG_NAME)) {
		isp_id = 0;
		if (VIN_MAX_ISP <= isp_id) {
			vin_err("these is no isp%d, cannot to probe rpmsg\n", isp_id);
			return -1;
		}
	} else if (!strcmp(rpdev->id.name, ISP1_RPMSG_NAME)) {
		isp_id = 1;
		if (VIN_MAX_ISP <= isp_id) {
			vin_err("these is no isp%d, cannot to probe rpmsg\n", isp_id);
			return -1;
		}
	} else if (!strcmp(rpdev->id.name, ISP2_RPMSG_NAME)) {
		isp_id = 2;
		if (VIN_MAX_ISP <= isp_id) {
			vin_err("these is no isp%d, cannot to probe rpmsg\n", isp_id);
			return -1;
		}
	} else if (!strcmp(rpdev->id.name, ISP3_RPMSG_NAME)) {
		isp_id = 3;
		if (VIN_MAX_ISP <= isp_id) {
			vin_err("these is no isp%d, cannot to probe rpmsg\n", isp_id);
			return -1;
		}
	} else
		vin_err("isp rpmsg probe err!");

	if (glb_isp[isp_id] != NULL) {
		glb_isp[isp_id]->rpmsg = rpdev;
		rpdev->ept->priv = glb_isp[isp_id];
		vin_log(VIN_LOG_RP, "isp%d rpmsg probe!\n", isp_id);
	} else {
		vin_err("isp%d rpmsg glb_isp is NULL!\n", isp_id);
	}

	return 0;
}

static void isp_rpmsg_remove(struct rpmsg_device *rpdev)
{
	glb_isp[0]->rpmsg = NULL;
}

static struct rpmsg_device_id rpmsg_driver_sample_id_table[] = {
	{ .name	= ISP0_RPMSG_NAME },
	{ .name	= ISP1_RPMSG_NAME },
	{ .name	= ISP2_RPMSG_NAME },
	{ .name	= ISP3_RPMSG_NAME },
	{ },
};
MODULE_DEVICE_TABLE(rpmsg, rpmsg_driver_sample_id_table);

struct rpmsg_driver rpmsg_vin_client = {
	.drv.name	= KBUILD_MODNAME,
	.id_table	= rpmsg_driver_sample_id_table,
	.probe		= isp_rpmsg_probe,
	.callback	= isp_rpmsg_cb,
	.remove 	= isp_rpmsg_remove,
};
EXPORT_SYMBOL(rpmsg_vin_client);
MODULE_AUTHOR("zhengzequn");
