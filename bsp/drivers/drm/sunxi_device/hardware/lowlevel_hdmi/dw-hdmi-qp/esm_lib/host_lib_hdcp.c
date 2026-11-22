/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 * Allwinner SoCs hdmi2.1 driver.
 *
 * Copyright (C) 2025 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 ******************************************************************************/

#include "HostLibHdcp.h"
#include "tr_hdcp_cmd.h"
#include "tr_hdcp_exceptions.h"
#include "tr_hdcpmgr_sysinfo_shared.h"
#include "troot_gaid.h"

ELP_STATUS HLC_HDCP_Authenticate(hl_instance_t *hlInst, hl_auid auid, uint8_t flag,
								 hl_blocking_data_t *blockingData)
{
	hl_sysinfo_entry *app;
	ELP_STATUS err;
	uint8_t start_flag = flag & HL_HDCP_START_AUTHENTICATION;
	uint8_t continue_flag = flag & _HL_HDCP_BITFLAG_CONTINUE;

	if (hlInst == NULL)
		return HL_NO_INSTANCE;

	if (flag > (HL_HDCP_CONTINUE_AUTHENTICATION_FROM_SKE_WAIT + _HL_HDCP_BITFLAG_IGNORE_LIF_INPUT))
		return HL_INVALID_PARAMETERS;

	/* Search for auid. */
	app = hostlib_find_auid(hlInst, auid);
	if ((app) == NULL)
		return HL_BAD_AUID;

	err = HL_SUCCESS;

	/* Set the auid for the command. */
	hlInst->mb.cmd.id = app->app_uid;

	/* Default number of parameters. */
	hlInst->mb.cmd.num_req_parms = 0;

	/* Request to start authentication. */
	if (start_flag) {
		switch (app->app_global_id) {
		case TROOT_GAID_HDCP_TX:
			hlInst->mb.cmd.event = TROOT_HDCP_CMD_AKE_TX_START_REQ;
			hlInst->mb.cmd.num_req_parms = TROOT_HDCP_CMD_AKE_TX_START_PARAM;
			break;

		case TROOT_GAID_HDCP_RX:
			hlInst->mb.cmd.event = TROOT_HDCP_CMD_AKE_RX_START_REQ;
			hlInst->mb.cmd.num_req_parms = TROOT_HDCP_CMD_AKE_RX_START_PARAM;
			hlInst->mb.cmd.req[0] = 0;
			if ((flag & HL_HDCP_START_AUTHENTICATION_WITH_REAUTH) ==
						HL_HDCP_START_AUTHENTICATION_WITH_REAUTH) {
				hlInst->mb.cmd.req[0] |= TROOT_HDCPRX_HL_CMDFLAG_START_SET_REAUTH;
			}
			if ((flag & HL_HDCP_START_AUTHENTICATION_WITH_SKE_WAIT) ==
				HL_HDCP_START_AUTHENTICATION_WITH_SKE_WAIT) {
				hlInst->mb.cmd.req[0] |= TROOT_HDCPRX_HL_CMDFLAG_START_WITH_SKE_WAIT;
			}
			if ((flag & HL_HDCP_START_AUTHENTICATION_WITH_SKE_WAIT_AND_REAUTH) ==
				HL_HDCP_START_AUTHENTICATION_WITH_SKE_WAIT_AND_REAUTH) {
				hlInst->mb.cmd.req[0] |= TROOT_HDCPRX_HL_CMDFLAG_START_START_WITH_SKE_WAIT_AND_REAUTH;
			}
			if ((flag & _HL_HDCP_BITFLAG_IGNORE_LIF_INPUT) ==
				_HL_HDCP_BITFLAG_IGNORE_LIF_INPUT) {
				hlInst->mb.cmd.req[0] |= TROOT_HDCPRX_HL_CMDFLAG_IGNORE_LIF_INPUT;
			}
			break;

		default:
			esm_log("AUID %x %x does not support start %x %s",
				   auid, app->app_global_id, start_flag, __func__);
			return HL_INVALID_COMMAND;
			break;
		}

		/* Clear the user hpi notify */
		if (hlInst->driver->hpi_write(hlInst->driver->instance, HL_HPI_HOST_IRQ_STAT_REG,
									  app->hpiint_map_mask) != HL_DRIVER_SUCCESS) {
			HL_ERROR_DESCRIPTION(hlInst, HL_DRIVER_HPI_WRITE_FAILED);
			return HL_DRIVER_HPI_WRITE_FAILED;
		}
	} else if (continue_flag) {
		switch (app->app_global_id) {
		case TROOT_GAID_HDCP_TX:
			break;
		case TROOT_GAID_HDCP_RX:
			hlInst->mb.cmd.event = TROOT_HDCP_CMD_AKE_RX_CONT_REQ;
			hlInst->mb.cmd.num_req_parms = TROOT_HDCP_CMD_AKE_RX_CONT_PARAM;
			hlInst->mb.cmd.req[0] = 0;
			if ((flag & HL_HDCP_CONTINUE_AUTHENTICATION_FROM_SKE_WAIT) ==
				HL_HDCP_CONTINUE_AUTHENTICATION_FROM_SKE_WAIT) {
				hlInst->mb.cmd.req[0] |= TROOT_HDCPRX_HL_CMDFLAG_CONTINUE_FROM_SKE_WAIT;
			}
			break;
		default:
			esm_log("AUID %x %x does not support continue %x %s",
				   auid, app->app_global_id, start_flag, __func__);
			return HL_INVALID_COMMAND;
			break;
		}
	} else {
		switch (app->app_global_id) {
		case TROOT_GAID_HDCP_TX:
		case TROOT_GAID_HDCP_RX:
			hlInst->mb.cmd.event = TROOT_HDCP_CMD_AKE_STOP_REQ;
			break;
		default:
			esm_log("AUID %x %x does not support start %x %s",
				   auid, app->app_global_id, start_flag, __func__);
			return HL_BAD_AUID;
			break;
		}
	}

	/* Send request. */
	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS) {
		esm_log("HL command %s failed [%d]", __func__, err);

		if (blockingData != 0) {
			esm_log("Returned Exception %s [0x%x/%d/%d]", __func__,
				   HL_GET_EXFLAG(&blockingData->exStatus), HL_GET_EXAUID(&blockingData->exStatus),
				   HL_GET_EXDATA(&blockingData->exStatus));
		}
	}

	return err;
}

ELP_STATUS HLC_HDCP_SetProtocol(hl_instance_t *hlInst, hl_auid auid,
								uint8_t protocol, hl_blocking_data_t *blockingData)
{
	hl_sysinfo_entry *app;
	ELP_STATUS err;

	if (hlInst == 0)
		return HL_NO_INSTANCE;


	if ((protocol != HL_HDCP_PROTOCOL_HDMI) && (protocol != HL_HDCP_PROTOCOL_DP))
		return HL_INVALID_PARAMETERS;

	err = HL_SUCCESS;

	/* Search for app data */
	app = hostlib_find_auid(hlInst, auid);
	if ((app) == NULL) {
		esm_log("%s: AUID does not exist", __func__);
		return HL_BAD_AUID;
	}

	/* Set the app uid for the command */
	hlInst->mb.cmd.id = app->app_uid;

	/* Default number of parameters */
	hlInst->mb.cmd.num_req_parms = TROOT_HDCP_CMD_SET_PROTOCOL_PARAM;
	hlInst->mb.cmd.req[0] = protocol;

	switch (app->app_global_id) {
	case TROOT_GAID_HDCP_TX:
	case TROOT_GAID_HDCP_RP_TX:
	case TROOT_GAID_HDCP_RX:
	case TROOT_GAID_HDCP_RP_RX:
		hlInst->mb.cmd.event = TROOT_HDCP_CMD_SET_PROTOCOL_REQ;
		break;
	default:
		esm_log("AUID does not support %s", __func__);
		return HL_INVALID_COMMAND;
		break;
	}

	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS)
		esm_log("HL command %s failed [%d]", __func__, err);

	return err;
}

ELP_STATUS HLC_HDCP_GetState(hl_instance_t *hlInst, hl_auid auid, uint32_t *State,
							 hl_blocking_data_t *blockingData)
{
	ELP_STATUS err;

	if (hlInst == 0)
		return HL_NO_INSTANCE;

	err = HL_SUCCESS;

	if (State == 0)
		return HL_INVALID_PARAMETERS;

	(*State) = 0;

	err = hostlib_get_info(hlInst, auid, TROOT_CMD_SYSTEM_GET_STATUS,
								blockingData);
	if ((err) != HL_SUCCESS) {
		esm_log("HL get info state failed [%d]", err);
	} else {
		(*State) = HL_GET_MB_DATA_P1(hlInst);
	}

	return err;
}

ELP_STATUS HLC_HDCP_GetError(hl_instance_t *hlInst, hl_auid auid, uint32_t *ErrorCode,
							 hl_blocking_data_t *blockingData)
{
	ELP_STATUS err;

	if (hlInst == 0)
		return HL_NO_INSTANCE;

	err = HL_SUCCESS;

	if (ErrorCode == 0)
		return HL_INVALID_PARAMETERS;

	(*ErrorCode) = 0;

	err = hostlib_get_info(hlInst, auid, TROOT_CMD_SYSTEM_GET_INFO_ERROR,
								blockingData);
	if ((err) != HL_SUCCESS) {
		esm_log("HL get info error failed [%d]", err);
	} else {
		(*ErrorCode) = HL_GET_MB_DATA_P1(hlInst);
	}

	return err;
}

ELP_STATUS HLC_HDCP_SetStreamTransport(hl_instance_t *hlInst, uint8_t auid, uint8_t st,
									   hl_blocking_data_t *blockingData)
{
	hl_sysinfo_entry *app;
	ELP_STATUS err;

	if (hlInst == 0)
		return HL_NO_INSTANCE;

	if ((st != HL_HDCP_ST_SST) && (st != HL_HDCP_ST_MST))
		return HL_INVALID_PARAMETERS;

	err = HL_SUCCESS;

	/* Search for AUID APP data. */
	app = hostlib_find_auid(hlInst, auid);
	if ((app) == NULL) {
		esm_log("%s: AUID does not exist", __func__);
		return HL_BAD_AUID;
	}

	if ((app->app_global_id != TROOT_GAID_HDCP_TX) &&
		(app->app_global_id != TROOT_GAID_HDCP_RP_TX) &&
		(app->app_global_id != TROOT_GAID_HDCP_RX) &&
		(app->app_global_id != TROOT_GAID_HDCP_RP_RX)) {
		esm_log("AUID does not support %s", __func__);
		return HL_INVALID_COMMAND;
	}

	/* Set request parameters. */
	hlInst->mb.cmd.id = app->app_uid;
	hlInst->mb.cmd.event = TROOT_HDCP_CMD_SET_ST_REQ;
	hlInst->mb.cmd.num_req_parms = TROOT_HDCP_CMD_SET_ST_PARAM;
	/* Req data is 1 bit Stream Transport. */
	hlInst->mb.cmd.req[0] = st & 0x01;

	/* Send request. */
	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS) {
		esm_log("%s command failed [%d]", __func__, err);
	}

	return err;
}

/* ------------------------ Private Functions -------------------------------------------*/
ELP_STATUS hostlib_HDCPMGR_find_db_entry(hl_instance_t *hlInst, hl_hdcpmgr_instance *hlMgr, uint8_t uid)
{
	uint16_t i;
	uint16_t numdbs;

	(void)hlInst;

	numdbs = hlMgr->cfg.num_rx_auids + hlMgr->cfg.num_rprx_auids +
			 hlMgr->cfg.num_tx_auids + hlMgr->cfg.num_rptx_auids;
	i = 0;

	for (i = 0; i < numdbs; i++) {
		if (hlMgr->cfg.entry_id[i].dev_uid == uid)
			return i;
	}

	return HL_FAILED;
}

ELP_STATUS hostlib_HDCPMGR_load_config(hl_instance_t *hlInst, hl_hdcpmgr_instance *hlMgr)
{
	hl_sysinfo_entry *entry;
	ELP_STATUS err;
	uint8_t config_table[TROOT_HDCPMGR_CONFIG_TABLE_SIZE];
	uint32_t hdcpmgr_sys_info_offset;
	tROOT_TABLE_SIZE cfg_size;
	tROOT_SYSINFO_VERSION version;

	if ((hlInst == 0) || (hlMgr == 0))
		return HL_NO_INSTANCE;

	err = HL_SUCCESS;
	cfg_size = 0;
	hdcpmgr_sys_info_offset = 0;
	cfg_size = 0;
	entry = hostlib_find_auid(hlInst, HL_MGR_AUID);

	ELP_MEMSET(config_table, 0, sizeof(config_table));

	if (entry != 0) {
		hdcpmgr_sys_info_offset = hlInst->cfg.cfg_start_offset + entry->config_offset;

		err = hlInst->driver->data_read(hlInst->driver->instance, hdcpmgr_sys_info_offset,
											 config_table, sizeof(config_table));
		if ((err) != HL_DRIVER_SUCCESS) {
			HL_ERROR_DESCRIPTION(hlInst, err);
			return HL_FAILED_TO_RD_CONFIG_DATA;
		}

		tr_hdcpmgr_sysinfo_read_config_size_hl(config_table, &cfg_size);
		if (cfg_size > TROOT_HDCPMGR_CONFIG_ENTRY_SIZE) {
			return HL_BUFFER_TOO_SMALL;
		}

		err = tr_hdcpmgr_sysinfo_read_hl(config_table, &hlMgr->cfg, TROOT_HDCPMGR_MAX_DB_ENTRIES, &version);
		if ((err) != TROOT_SUCCESS) {
			HL_ERROR_DESCRIPTION(hlInst, err);
			return HL_FAILED_TO_PARSE_CONFIG_DATA;
		}

		if (version != TROOT_HDCPMGR_CONFIG_ENTRY_VERSION) {
			return HL_CFG_VERSION_FAILED;
		}
	} else {
		return HL_FAILED;
	}

	return HL_SUCCESS;
}
