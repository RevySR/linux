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

#include "troot_errors.h"
#include "tr_hdcpmgr_sysinfo_shared.h"

ELP_STATUS tr_hdcpmgr_sysinfo_read_config_size_hl(uint8_t *table, tROOT_TABLE_SIZE *tsize)
{
	TROOT_READ_CONFIG(table, *tsize, tROOT_TABLE_SIZE);
	return TROOT_SUCCESS;
}

ELP_STATUS tr_hdcpmgr_sysinfo_read_hl(uint8_t *table, troot_hdcpmgr_cfg_sysinfo *entry,
									  uint32_t max_entries,
									  tROOT_SYSINFO_VERSION *version)
{
	tROOT_COOKIE cookie;
	tROOT_TABLE_SIZE entry_size;
	uint8_t *base;
	uint32_t i;
	uint32_t total_auids;

	/* Parameter checks. */
	if ((table == 0) || (entry == 0))
		return TROOT_ERR_BAD_PARAMETER;

	ELP_MEMSET(entry, 0, sizeof(troot_hdcpmgr_cfg_sysinfo));

	base = table;

	TROOT_READ_CONFIG(table, entry_size, tROOT_TABLE_SIZE);
	TROOT_READ_CONFIG(table, cookie, tROOT_COOKIE);
	TROOT_READ_CONFIG(table, *version, tROOT_SYSINFO_VERSION);

	if (cookie != TROOT_HDCPMGR_CONFIG_ENTRY_COOKIE)
		return TROOT_ERR_CONFIG_BAD_COOKIE;

	TROOT_READ_CONFIG(table, entry->num_tx_auids, uint8_t);
	TROOT_READ_CONFIG(table, entry->num_rptx_auids, uint8_t);
	TROOT_READ_CONFIG(table, entry->num_rx_auids, uint8_t);
	TROOT_READ_CONFIG(table, entry->num_rprx_auids, uint8_t);

	if ((entry->num_tx_auids + entry->num_rptx_auids + entry->num_rprx_auids) > 0) {
		TROOT_READ_CONFIG(table, entry->topology_address, uint32_t);
		TROOT_READ_CONFIG(table, entry->topology_size, uint16_t);
	}

	if ((entry->num_tx_auids + entry->num_rptx_auids) > 0) {
		TROOT_READ_CONFIG(table, entry->pairing_address, uint32_t);
		TROOT_READ_CONFIG(table, entry->pairing_size, uint16_t);
	}

	if (entry->num_rprx_auids > 0) {
		TROOT_READ_CONFIG(table, entry->csm_address, uint32_t);
		TROOT_READ_CONFIG(table, entry->csm_size, uint16_t);
	}

	total_auids = entry->num_tx_auids + entry->num_rptx_auids + entry->num_rx_auids + entry->num_rprx_auids;

	if (max_entries < total_auids) {
		return TROOT_ERR_INVALID_SIZE;
	}

	for (i = 0; i < total_auids; i++) {
		TROOT_READ_CONFIG(table, entry->entry_id[i].dev_uid, uint8_t);
		TROOT_READ_CONFIG(table, entry->entry_id[i].dev_type, uint8_t);
		TROOT_READ_CONFIG(table, entry->entry_id[i].dev_index_ctrl, uint16_t);
	}

	if (entry_size != (table - base)) {
		return TROOT_ERR_CONFIG_INVALID_SIZE;
	}

	return TROOT_SUCCESS;
}
