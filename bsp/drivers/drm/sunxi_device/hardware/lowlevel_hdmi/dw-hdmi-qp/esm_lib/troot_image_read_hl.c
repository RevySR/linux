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

#include "troot_image_shared.h"
#include "troot_errors.h"

ELP_STATUS troot_image_read_hl(uint8_t *table, void *v_vcfg, void *v_bcfg, void *v_ccfg, uint16_t hl_support_num_segs, tROOT_TABLE_SIZE *base_config_size)
{
	uint8_t *pc;
	troot_config_version *vcfg;
	troot_config_base_memory_hl *bcfg;
	troot_config_base_ctrl *ccfg;
	tROOT_COOKIE cookie;
	uint32_t i;
	uint16_t num_segs;

	/* system checks */
	if ((table == 0) || (base_config_size == 0) || (hl_support_num_segs == 0))
		return TROOT_ERR_BAD_PARAMETER;

	vcfg = (troot_config_version *)v_vcfg;
	bcfg = (troot_config_base_memory_hl *)v_bcfg;
	ccfg = (troot_config_base_ctrl *)v_ccfg;
	pc = table;
	num_segs = hl_support_num_segs;

	TROOT_READ_CONFIG(pc, cookie, tROOT_COOKIE);

	if (cookie != TROOT_CFG_BASEMEM_COOKIE)
		return TROOT_ERR_CONFIG_BAD_COOKIE;

	TROOT_READ_CONFIG(pc, (*base_config_size), tROOT_TABLE_SIZE);

	if ((vcfg != 0) && (bcfg != 0) && (ccfg != 0)) {
		TROOT_READ_CONFIG(pc, vcfg->fw_version, uint32_t);
		TROOT_READ_CONFIG(pc, vcfg->hw_version0, uint32_t);
		TROOT_READ_CONFIG(pc, vcfg->hw_version1, uint32_t);
		TROOT_READ_CONFIG(pc, vcfg->hw_version2, uint32_t);

		TROOT_READ_CONFIG(pc, ccfg->ctrl_flag0, uint32_t);
		TROOT_READ_CONFIG(pc, ccfg->ctrl_flag1, uint32_t);
		pc += TROOT_CFG_BASEMEM_CFG_RESERVED;

		TROOT_READ_CONFIG(pc, bcfg->num_segs, uint16_t);
		TROOT_READ_CONFIG(pc, bcfg->total_memory_size, uint32_t);
		TROOT_READ_CONFIG(pc, bcfg->memory_start_offset, uint32_t);

		/* always pick the smallest number of segments */
		if (num_segs > bcfg->num_segs) {
			num_segs = bcfg->num_segs;
		}

		for (i = 0; i < num_segs; i++) {
			TROOT_READ_CONFIG(pc, bcfg->segs[i].cookie, tROOT_COOKIE);
			TROOT_READ_CONFIG(pc, bcfg->segs[i].memory_size, uint16_t);
			TROOT_READ_CONFIG(pc, bcfg->segs[i].memory_offset, uint32_t);
		}
	}

	return TROOT_SUCCESS;
}
