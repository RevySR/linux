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

#ifndef _TROOT_SYSINFO_SHARED_H_
#define _TROOT_SYSINFO_SHARED_H_

#include "troot_base_shared.h"

typedef uint32_t tROOT_SYSINFO_COOKIE;
typedef uint16_t tROOT_SYSINFO_ENTRIES;
typedef uint8_t tROOT_SYSINFO_VERSION;

#define TROOT_SYSINFO_TABLE_ENTRY_EMPTY 0xffff
#define TROOT_SYSINFO_TABLE_RESERVE_SIZE 16
#define TROOT_SYSINFO_TABLE_VERSION 0x02 /* included source signature */
#define TROOT_SYSINFO_TABLE_HEADER_SIZE (sizeof(tROOT_SYSINFO_COOKIE) + sizeof(tROOT_TABLE_SIZE) + sizeof(tROOT_SYSINFO_ENTRIES) + sizeof(tROOT_SYSINFO_VERSION) + sizeof(uint8_t) + sizeof(uint8_t))
#define TROOT_SYSINFO_TABLE_ENTRY_SIZE (sizeof(tROOT_AUID) +                     \
										sizeof(tROOT_GAID) +                     \
										sizeof(uint32_t) +                       \
										sizeof(uint32_t) +                       \
										sizeof(uint16_t) +                       \
										(sizeof(uint32_t) * TROOT_GPI_REG_MAX) + \
										(sizeof(uint32_t) * TROOT_GPO_REG_MAX) + \
										TROOT_SYSINFO_TABLE_RESERVE_SIZE)

/*
  Apply the APP configuration
*/
typedef struct _troot_sysinfo_entry_ {
	/* AUID */
	tROOT_AUID app_uid;

	/* GAID */
	tROOT_GAID app_global_id;

	/* Offset Address to Application Configuration Data*/
	uint32_t config_offset;

	/* Offset Address to Application Data*/
	uint32_t data_offset;

	/* HPI INT bit position */
	uint16_t hpiint_map_mask;

	/* GPIO mask information */
	uint32_t gpi_mask[TROOT_GPI_REG_MAX];
	uint32_t gpo_mask[TROOT_GPO_REG_MAX];

	/* reserve information */
	/* (TROOT_SYSINFO_TABLE_RESERVE_SIZE)*/
} troot_sysinfo_entry;

/* System Information provided to Host Library */
ELP_STATUS troot_sysinfo_write(void *vtroot, tROOT_TABLE_SIZE hl_base_config_size);
ELP_STATUS troot_sysinfo_read_header_hl(uint8_t *sysinfo_mem, tROOT_TABLE_SIZE *table_size, tROOT_SYSINFO_ENTRIES *num_entries, tROOT_SYSINFO_VERSION *version);
ELP_STATUS troot_sysinfo_read_hl(uint8_t *sysinfo_mem, troot_sysinfo_entry *entry_table, tROOT_SYSINFO_ENTRIES num_entries, tROOT_SYSINFO_VERSION version);

/*****************************

   Exception Table Information

******************************/

#define TROOT_EXCEPTION_MAIN_MINIMUM_TABLE_COOKIE 4
#define TROOT_EXCEPTION_MAIN_MINIMUM_TABLE_NUMAPPS 2
#define TROOT_EXCEPTION_MAIN_MINIMUM_TABLE_EXCEPTMODE 1
#define TROOT_EXCEPTION_MAIN_MINIMUM_TABLE_RSRV0 3
#define TROOT_EXCEPTION_MAIN_MINIMUM_TABLE_SIZE 10 /* This includes the COOKIE(4) + Number of Applications(2) + Exception Mode(1) + reserved(3) */
#define TROOT_EXCEPTION_MAIN_APP_TABLE_SIZE 8	   /* This includes the AUID(1) + reserved(3) +  Application Offset(4) */
#define TROOT_EXCEPTION_APPL_GPO_EXCEPT_TABLE_COOKIE 4
#define TROOT_EXCEPTION_APPL_GPO_EXCEPT_TABLE_AUID 1
#define TROOT_EXCEPTION_APPL_GPO_EXCEPT_TABLE_RSRV0 1
#define TROOT_EXCEPTION_APPL_GPO_EXCEPT_TABLE_GPO 1
#define TROOT_EXCEPTION_APPL_GPO_EXCEPT_TABLE_EXC 1
#define TROOT_EXCEPTION_APPL_GPO_EXCEPT_TABLE_EXCEPT_ID 4
#define TROOT_EXCEPTION_APPL_GPO_EXCEPT_TABLE_ERR_STAT 4
#define TROOT_EXCEPTION_APPL_GPO_EXCEPT_TABLE_OOB_STAT 4
#define TROOT_EXCEPTION_APPL_GPO_EXCEPT_TABLE_SIZE 20 /* This includes the COOKIE(4) + AUID(1) + reserved(1) + GPIO(1) + EXCEPT(1) + EXCEPT_ID(4) + ERR_STAT(4) + OOB_STAT(4) */

typedef struct _troot_exception_table_info_hl_ {
	uint8_t auid;						  /* AUID doing the reporting */
	uint8_t gpo_ind;					  /* GPO indicator */
	uint8_t except_ind;					  /* Exception Indicator */
	uint32_t exception_id;				  /* Exception ID used in the table */
	uint32_t ERR_STAT;					  /* ERR_STAT reported from AUID */
	uint32_t OOB_STAT;					  /* OOB_STAT reported from AUID */
	uint32_t gpo_mask[TROOT_GPO_REG_MAX]; /* GPO signals reported */
} troot_exception_table_info_hl;

/* exception structure (40 Bytes)*/
#define TROOT_SYSTEM_EXCEPT_MAXFILE_NAME 16
#define TROOT_EXCEPTION_VECTOR_ID 4
#define TROOT_EXCEPTION_VECTOR_ERRSTAT 4
#define TROOT_EXCEPTION_VECTOR_OOBSTAT 4
#define TROOT_EXCEPTION_VECTOR_SIZE (TROOT_EXCEPTION_VECTOR_ID +      \
									 TROOT_EXCEPTION_VECTOR_ERRSTAT + \
									 TROOT_EXCEPTION_VECTOR_OOBSTAT + \
									 TROOT_SYSTEM_EXCEPT_MAXFILE_NAME)

typedef struct _troot_exception_history_hl_ {
	uint32_t exception_id;							/* Exception ID used in the table */
	uint32_t ERR_STAT;								/* ERR_STAT reported from AUID */
	uint32_t OOB_STAT;								/* OOB_STAT reported from AUID */
	uint8_t file[TROOT_SYSTEM_EXCEPT_MAXFILE_NAME]; /* File Name */
} troot_exception_history_hl;

/* Exception Table API */
ELP_STATUS troot_except_table_read_hl(uint8_t *exception_table,
									  uint8_t *gpo_table,
									  troot_sysinfo_entry *entry_table,
									  tROOT_SYSINFO_ENTRIES num_entries,
									  uint8_t auid,
									  troot_exception_table_info_hl *info,
									  troot_exception_history_hl *ehistory,
									  uint32_t ehistory_size,
									  uint32_t *ehistory_cnt);

#endif /* _TROOT_SYSINFO_SHARED_H_ */
