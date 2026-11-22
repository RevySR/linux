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
#include "troot_base_shared.h"
#include "troot_exceptions.h"
#include "troot_sysinfo_shared.h"

ELP_STATUS troot_except_table_read_hl(uint8_t *exception_table,
									  uint8_t *gpo_table,
									  troot_sysinfo_entry *entry_table,
									  tROOT_SYSINFO_ENTRIES num_entries,
									  uint8_t auid,
									  troot_exception_table_info_hl *info,
									  troot_exception_history_hl *ehistory,
									  uint32_t ehistory_size,
									  uint32_t *ehistory_cnt)
{
	uint8_t *epc;
	uint8_t *npc;
	uint32_t cookie;
	uint16_t num_applicatons;
	uint8_t exception_mode;
	uint32_t exception_id;
	uint32_t max_exception_id;
	uint32_t exception_table_size;
	uint32_t i, ik, z;
	uint32_t entry_idx;
	uint8_t tauid;
	uint32_t offset;

	/* system checks */
	if ((exception_table == 0) || (entry_table == 0) || (info == 0))
		return TROOT_ERR_BAD_PARAMETER;

	epc = exception_table;
	offset = 0;
	cookie = 0;
	tauid = TROOT_APP_SYSTEM_APPUID;
	num_applicatons = 0;
	entry_idx = 0;
	max_exception_id = 0;

	TROOT_READ_CONFIG(epc, cookie, uint32_t);

	if (cookie != TROOT_EXCEPTION_MAIN_HEADER_COOKIE)
		return TROOT_ERR_CONFIG_BAD_COOKIE;

	TROOT_READ_CONFIG(epc, num_applicatons, uint16_t);
	TROOT_READ_CONFIG(epc, exception_mode, uint8_t);

	if (num_applicatons == 0)
		return TROOT_ERR_CONFIG_INVALID_SIZE;

	/* skip the 3 byte reserved field */
	epc += TROOT_EXCEPTION_MAIN_MINIMUM_TABLE_RSRV0;

	for (i = 0; i < num_applicatons; i++) {
		TROOT_READ_CONFIG(epc, tauid, uint8_t);
		/* skip the 3 byte reserved field */
		epc += 3;
		TROOT_READ_CONFIG(epc, offset, uint32_t);
		if (tauid == auid) {
			/* leave the loop as we found the AUID */
			break;
		}
	}

	if (i == num_applicatons) {
		/* report back the AUID was not found */
		return TROOT_ERR_NOT_FOUND;
	}

	/* re-align the offset relative to the beginning of the exception table */
	epc = exception_table + offset;

	TROOT_READ_CONFIG(epc, cookie, uint32_t);

	if (cookie != TROOT_EXCEPTION_APPL_HEADER_COOKIE) {
		return TROOT_ERR_CONFIG_BAD_COOKIE2;
	}

	TROOT_READ_CONFIG(epc, info->auid, uint8_t);

	if (tauid != info->auid) {
		/* this does not make sense, we should have the correct AUID */
		return TROOT_ERR_NOT_FOUND;
	}

	/* skip 1 byte over the reserve field */
	epc += TROOT_EXCEPTION_APPL_GPO_EXCEPT_TABLE_RSRV0;

	/* collect the exception information */
	TROOT_READ_CONFIG(epc, info->gpo_ind, uint8_t);
	TROOT_READ_CONFIG(epc, info->except_ind, uint8_t);
	TROOT_READ_CONFIG(epc, info->exception_id, uint32_t);
	TROOT_READ_CONFIG(epc, info->ERR_STAT, uint32_t);
	TROOT_READ_CONFIG(epc, info->OOB_STAT, uint32_t);

	/* capture the exception history */
	if ((ehistory != 0) && (ehistory_cnt != 0) && (ehistory_size > 0)) {
		/* calculate the size of the exception table */
		exception_table_size = exception_mode;
		(*ehistory_cnt) = 0;
		npc = epc;
		z = 0;

		/* find the exception index */
		for (i = 0; i < exception_table_size; i++) {
			TROOT_READ_CONFIG(npc, exception_id, uint32_t);
			npc += (TROOT_EXCEPTION_VECTOR_SIZE - TROOT_EXCEPTION_VECTOR_ID);

			if ((i == 0) || (exception_id < max_exception_id)) {
				max_exception_id = exception_id;
				z = i;
			}
		}

		npc = epc;

		if (z > 0)
			npc += (z * TROOT_EXCEPTION_VECTOR_SIZE);

		for (ik = z; ik < exception_table_size; ik++) {
			TROOT_READ_CONFIG(npc, ehistory[(*ehistory_cnt)].exception_id, uint32_t);
			TROOT_READ_CONFIG(npc, ehistory[(*ehistory_cnt)].ERR_STAT, uint32_t);
			TROOT_READ_CONFIG(npc, ehistory[(*ehistory_cnt)].OOB_STAT, uint32_t);
			ELP_MEMCPY(ehistory[(*ehistory_cnt)].file, npc, sizeof(ehistory[(*ehistory_cnt)].file) - 1);
			npc += sizeof(ehistory[(*ehistory_cnt)].file);

			(*ehistory_cnt)++;

			if (((*ehistory_cnt) >= ehistory_size) || ((*ehistory_cnt) >= exception_table_size)) {
				break;
			}
		}

		if (z > 0) {
			npc = epc;

			for (ik = 0; ik < z; ik++) {
				TROOT_READ_CONFIG(epc, ehistory[(*ehistory_cnt)].exception_id, uint32_t);
				TROOT_READ_CONFIG(epc, ehistory[(*ehistory_cnt)].ERR_STAT, uint32_t);
				TROOT_READ_CONFIG(epc, ehistory[(*ehistory_cnt)].OOB_STAT, uint32_t);
				ELP_MEMCPY(ehistory[(*ehistory_cnt)].file, epc, sizeof(ehistory[(*ehistory_cnt)].file) - 1);
				epc += sizeof(ehistory[(*ehistory_cnt)].file);

				(*ehistory_cnt)++;

				if (((*ehistory_cnt) >= ehistory_size) ||
					((*ehistory_cnt) >= exception_table_size)) {
					break;
				}
			}
		}
	}

	/* capture the GPIO registers */
	if (gpo_table != 0) {
		epc = gpo_table;

		for (i = 0; i < TROOT_GPO_REG_MAX; i++)
			ELP_MEMCPY(&info->gpo_mask[i], epc, sizeof(uint32_t));

		/* find the entry with the correct AUID */
		for (entry_idx = 0; entry_idx < num_entries; entry_idx++) {
			if (entry_table[entry_idx].app_uid == info->auid) {
				break;
			}
		}

		if (entry_idx == num_entries)
			return TROOT_FAILED;

		for (i = 0; i < TROOT_GPO_REG_MAX; i++)
			info->gpo_mask[i] &= entry_table[entry_idx].gpo_mask[i];
	}

	return TROOT_SUCCESS;
}
