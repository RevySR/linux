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
#include "troot_sysinfo_shared.h"

ELP_STATUS troot_sysinfo_read_header_hl(uint8_t *sysinfo_mem, tROOT_TABLE_SIZE *table_size, tROOT_SYSINFO_ENTRIES *num_entries, tROOT_SYSINFO_VERSION *version)
{
	tROOT_SYSINFO_COOKIE cookie;
	uint8_t *pc;

	pc = sysinfo_mem;

	TROOT_READ_CONFIG(pc, cookie, tROOT_SYSINFO_COOKIE);

	if (cookie != TROOT_SYSINFO_TABLE_COOKIE)
		return TROOT_ERR_CONFIG_BAD_COOKIE;

	TROOT_READ_CONFIG(pc, (*table_size), tROOT_TABLE_SIZE);
	TROOT_READ_CONFIG(pc, (*version), tROOT_SYSINFO_VERSION);
	TROOT_READ_CONFIG(pc, (*num_entries), tROOT_SYSINFO_ENTRIES);

	return TROOT_SUCCESS;
}

ELP_STATUS troot_sysinfo_read_hl(uint8_t *sysinfo_mem, troot_sysinfo_entry *entry_table, tROOT_SYSINFO_ENTRIES num_entries, tROOT_SYSINFO_VERSION version)
{
	tROOT_SYSINFO_COOKIE cookie;
	tROOT_SYSINFO_ENTRIES entries;
	uint8_t *pc;
	uint32_t i;
	uint32_t ik;
	tROOT_SYSINFO_VERSION ver;
	tROOT_TABLE_SIZE table_size;
	uint8_t gpi_max;
	uint8_t gpo_max;

	pc = sysinfo_mem;

	TROOT_READ_CONFIG(pc, cookie, tROOT_SYSINFO_COOKIE);

	if (cookie != TROOT_SYSINFO_TABLE_COOKIE)
		return TROOT_ERR_CONFIG_BAD_COOKIE;

	TROOT_READ_CONFIG(pc, table_size, tROOT_TABLE_SIZE);
	TROOT_READ_CONFIG(pc, ver, tROOT_SYSINFO_VERSION);

	if (version != ver)
		return TROOT_ERR_CONFIG_VERSION_NOT_SUPPORTED;

	TROOT_READ_CONFIG(pc, entries, tROOT_SYSINFO_ENTRIES);

	if (entries != num_entries)
		return TROOT_ERR_INVALID_SIZE;

	TROOT_READ_CONFIG(pc, gpi_max, uint8_t);
	TROOT_READ_CONFIG(pc, gpo_max, uint8_t);

	if ((gpi_max != TROOT_GPI_REG_MAX) || (gpo_max != TROOT_GPO_REG_MAX))
		return TROOT_ERR_BAD_CONFIG;

	for (i = 0; i < entries; i++) {
		TROOT_READ_CONFIG(pc, entry_table[i].app_uid, tROOT_AUID);
		TROOT_READ_CONFIG(pc, entry_table[i].app_global_id, tROOT_GAID);
		TROOT_READ_CONFIG(pc, entry_table[i].config_offset, uint32_t);
		TROOT_READ_CONFIG(pc, entry_table[i].data_offset, uint32_t);
		TROOT_READ_CONFIG(pc, entry_table[i].hpiint_map_mask, uint16_t);

		for (ik = 0; ik < TROOT_GPI_REG_MAX; ik++)
			TROOT_READ_CONFIG(pc, entry_table[i].gpi_mask[ik], uint32_t);

		for (ik = 0; ik < TROOT_GPO_REG_MAX; ik++)
			TROOT_READ_CONFIG(pc, entry_table[i].gpo_mask[ik], uint32_t);

		pc += TROOT_SYSINFO_TABLE_RESERVE_SIZE;
	}

	/* Skipped source signature and package version */

	return TROOT_SUCCESS;
}
