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

#ifndef _TROOT_HDCPMGR_SYSINFO_H_
#define _TROOT_HDCPMGR_SYSINFO_H_

#include "troot_sysinfo_shared.h"
#include "tr_hdcp_hl_shared.h"

#define TROOT_HDCPMGR_CONFIG_ENTRY_VERSION 0x00000001
#define TROOT_HDCPMGR_CONFIG_TABLE_SIZE (sizeof(tROOT_COOKIE) +          \
										 sizeof(tROOT_TABLE_SIZE) +      \
										 sizeof(tROOT_SYSINFO_VERSION) + \
										 sizeof(troot_hdcpmgr_cfg_sysinfo))
#define TROOT_HDCPMGR_CONFIG_ENTRY_SIZE (sizeof(tROOT_COOKIE) +          \
										 sizeof(tROOT_SYSINFO_VERSION) + \
										 sizeof(troot_hdcpmgr_cfg_sysinfo))

#define TROOT_HDCPMGR_DATA_ENTRY_SIZE 0

/* CAPABILITY states */
#define TROOT_HDCP_DS_CAP_UNKNOWN 0
#define TROOT_HDCP_DS_NOT_CAP 1
#define TROOT_HDCP_DS_CAP_2_3 2
#define TROOT_HDCP_DS_CAP_1_X 3

#define TROOT_HDCPMGR_COOKIE_SIZE sizeof(uint32_t)
#define TROOT_HDCPMGR_DATA_SIZE sizeof(uint32_t)
#define TROOT_HDCPMGR_EXTMEM_SRMHDR_SZ (TROOT_HDCPMGR_COOKIE_SIZE + TROOT_HDCPMGR_DATA_SIZE)
#define TROOT_HDCPMGR_EXTMEM_SRM_SZ (TROOT_HDCPMGR_EXTMEM_SRMHDR_SZ + TROOT_HDCPMGR_KEYS_SRM_SIZE)

typedef struct {
	uint8_t dev_type;
	uint8_t dev_uid;
	uint16_t dev_index_ctrl;
	uint8_t dev_fsm_msgidx;
} troot_hdcpmgr_devid;

typedef struct {
	uint32_t pairing_address;	 /* Base pairing address. */
	uint16_t pairing_size;		 /* Base pairing size. */
	uint32_t topology_address;	 /* Base topology address. */
	uint16_t topology_size;		 /* Base topology size. */
	uint32_t csm_address;		 /* Base CSM address. */
	uint16_t csm_size;			 /* Base CSM size. */
	uint8_t num_tx_auids;		 /* Number of TX DBs. */
	uint8_t num_rx_auids;		 /* Number of RX DBs. */
	uint8_t num_rprx_auids;		 /* Number of RPRX DBs. */
	uint8_t num_rptx_auids;		 /* Number of RPTX DBs. */
	uint8_t extern_integrity_en; /* Extern topo integrity enabled. */
	troot_hdcpmgr_devid entry_id[TROOT_HDCPMGR_MAX_DB_ENTRIES];
} troot_hdcpmgr_cfg_sysinfo;

typedef struct {
	/**/
} troot_hdcpmgr_data_sysinfo;

ELP_STATUS tr_hdcpmgr_sysinfo_write(void *vappinfo);
ELP_STATUS tr_hdcpmgr_sysinfo_read_config_size_hl(uint8_t *table, tROOT_TABLE_SIZE *tsize);
ELP_STATUS tr_hdcpmgr_sysinfo_read_hl(uint8_t *table, troot_hdcpmgr_cfg_sysinfo *entry,
									  uint32_t max_entries,
									  tROOT_SYSINFO_VERSION *version);
#endif
