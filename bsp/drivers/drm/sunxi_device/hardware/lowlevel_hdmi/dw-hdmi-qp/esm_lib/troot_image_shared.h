/* SPDX-License-Identifier: GPL-2.0-or-later
 *
 * Allwinner SoCs hdmi2.1 driver.
 *
 * Copyright (C) 2025 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 ******************************************************************************/

#ifndef _TROOT_IMAGE_SHARED_H_
#define _TROOT_IMAGE_SHARED_H_

#include "troot_base_shared.h"

#define TROOT_CONFIG_IMAGE_HL_HEADER_SIZE (sizeof(tROOT_COOKIE) + sizeof(tROOT_TABLE_SIZE))

ELP_STATUS troot_image_read_config_sizes(uint8_t *table, tROOT_TABLE_SIZE *total_cfg_size,
										 tROOT_TABLE_SIZE *base_config_size);
ELP_STATUS troot_image_write_total_config_size(uint8_t *table, tROOT_TABLE_SIZE total_config_size);
ELP_STATUS troot_image_write_base_config_size(uint8_t *table, tROOT_TABLE_SIZE base_config_size);
ELP_STATUS troot_image_write_base_gpio_hpi_offset(uint8_t *table, uint16_t gpio_hpi_offset);
ELP_STATUS troot_image_write_app_info(uint8_t *table,
									  tROOT_GAID gaid,
									  tROOT_AUID auid,
									  uint32_t *gpi_mask,
									  uint32_t *gpo_mask,
									  uint16_t hpi_int_mask,
									  uint16_t hostlib_config_size,
									  uint16_t run_time_memory_size,
									  uint32_t *offset);
ELP_STATUS troot_image_read_app_info(void *vtroot,
									 uint8_t *table,
									 void *vapp,
									 uint32_t *accum_config_size,
									 uint32_t *offset);
ELP_STATUS troot_image_read(uint8_t *table, void *v_cfg, uint32_t fw_version,
							uint32_t *offset);
ELP_STATUS troot_image_write(uint8_t *table,
							 uint32_t table_size,
							 void *v_cfg,
							 uint32_t fw_version,
							 uint32_t hw_version0,
							 uint32_t hw_version1,
							 uint32_t hw_version2,
							 uint32_t *offset);
ELP_STATUS troot_image_write_hl(uint8_t *table, void *v_vcfg, void *v_bcfg, void *v_ccfg, void *v_mem,
								tROOT_TABLE_SIZE *offset);
ELP_STATUS troot_image_read_hl(uint8_t *table, void *v_vcfg, void *v_bcfg, void *v_ccfg, uint16_t hl_support_num_segs,
							   tROOT_TABLE_SIZE *base_config_size);

#endif
