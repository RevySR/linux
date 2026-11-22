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

/* Host Library dependencies. */
#include "HostLibHdcp.h"
#include "HostLibHdcpTx.h"

/* TROOT dependencies. */
#include "troot_gaid.h"
#include "tr_hdcp_cmd.h"
#include "tr_hdcp_exceptions.h"

/* Host Library dependencies. */
#include "host_lib_hdcp.h"

#define HL_RXMGR_TOPO_DATA_SZ (TROOT_HDCP_TOPO_HEADER_SIZE + TROOT_HDCP_HL_RXINFO_SIZE + \
			TROOT_HDCP_TOPO_INTEGRITY_SIZE)

#define HLC_HDCPTX_Test_CP_IRQ_TIMEOUT 65000
#define HLC_HDCPTX_Test_CP_IRQ_MAX_FW_TIMEOUT 60000

extern ELP_STATUS hostlib_HDCPMGR_find_db_entry(hl_instance_t *hlInst, hl_hdcpmgr_instance *hlMgr,
												uint8_t uid);

ELP_STATUS HLC_HDCPTX_SetCapability(hl_instance_t *hlInst, hl_auid auid,
									hl_blocking_data_t *blockingData)
{
	hl_sysinfo_entry *app;
	ELP_STATUS err;

	if (hlInst == 0) {
		return HL_NO_INSTANCE;
	}

	err = HL_SUCCESS;

	/* Search for app data. */
	app = hostlib_find_auid(hlInst, auid);
	if (app == 0) {
		esm_log("AUID does not exist");
		return HL_BAD_AUID;
	}

	/* Set the app uid for the command. */
	hlInst->mb.cmd.id = app->app_uid;
	/* Default number of parameters. */
	hlInst->mb.cmd.num_req_parms = TROOT_HDCP_CMD_AKE_SET_CAPABILITY_PARAM;

	switch (app->app_global_id) {
	case TROOT_GAID_HDCP_TX:
		hlInst->mb.cmd.event = TROOT_HDCP_CMD_AKE_SET_CAPABILITY_REQ;
		break;

	default:
		esm_log("AUID does not support HLC_HDCPTX_SetCapability");
		return HL_INVALID_COMMAND;
		break;
	}

	err = hostlib_send_command(hlInst, app->hpiint_map_mask, TROOT_HDCP_SYSEXCEPT_HDCP2_CAP_NOTIFY,
									blockingData);
	if ((err) != HL_SUCCESS) {
		esm_log("HLC_HDCPTX_SetCapability failed [%d]", err);

		if (blockingData != HL_NONBLOCK) {
			esm_log("Returned Exception [0x%x/%d/%d]",
				   HL_GET_EXFLAG(&blockingData->exStatus), HL_GET_EXAUID(&blockingData->exStatus),
				   HL_GET_EXDATA(&blockingData->exStatus));
		}
	}

	return err;
}

ELP_STATUS HLC_HDCPTX_DP_EnforceReadChecks(hl_instance_t *hlInst, hl_auid auid,
										   uint32_t onOff, hl_blocking_data_t *blockingData)
{
	hl_sysinfo_entry *app;
	ELP_STATUS err;

	if (hlInst == 0) {
		return HL_NO_INSTANCE;
	}

	/* Search for app data. */
	app = hostlib_find_auid(hlInst, auid);
	if ((app) == 0) {
		return HL_BAD_AUID;
	}

	err = HL_SUCCESS;

	switch (app->app_global_id) {
	case TROOT_GAID_HDCP_TX:
		break;
	default:
		esm_log("AUID does not support HLC_HDCPTX_DP_EnforceReadChecks");
		return HL_INVALID_COMMAND;
		break;
	}

	/* Set the command. */
	hlInst->mb.cmd.id = auid;
	hlInst->mb.cmd.num_req_parms = TROOT_HDCP_CMD_DP_TX_ENFORCE_READ_CHECK_PARAM;
	hlInst->mb.cmd.req[0] = onOff;
	hlInst->mb.cmd.event = TROOT_HDCP_CMD_DP_TX_ENFORCE_READ_CHECK_REQ;

	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS) {
		esm_log("HLC_HDCPTX_DP_EnforceReadChecks failed [%d]", err);

		if (blockingData != HL_NONBLOCK) {
			esm_log("Returned Exception [0x%x/%d/%d]",
				   HL_GET_EXFLAG(&blockingData->exStatus), HL_GET_EXAUID(&blockingData->exStatus),
				   HL_GET_EXDATA(&blockingData->exStatus));
		}
	}

	return err;
}

ELP_STATUS HLC_HDCPTX_SetAuxReadMode(hl_instance_t *hlInst, hl_auid auid,
									 uint32_t mode, uint32_t wait_time, hl_blocking_data_t *blockingData)
{
	hl_sysinfo_entry *app;
	ELP_STATUS err;

	if (hlInst == 0) {
		return HL_NO_INSTANCE;
	}

	/* Search for app data. */
	app = hostlib_find_auid(hlInst, auid);
	if ((app) == 0) {
		return HL_BAD_AUID;
	}

	err = HL_SUCCESS;

	switch (app->app_global_id) {
	case TROOT_GAID_HDCP_TX:
		break;
	default:
		esm_log("AUID does not support HLC_HDCPTX_SetAuxReadMode");
		return HL_INVALID_COMMAND;
		break;
	}

	/* Set the command. */
	hlInst->mb.cmd.id = auid;
	hlInst->mb.cmd.num_req_parms = TROOT_HDCP_CMD_AUX_TX_MODE_PARAM;
	hlInst->mb.cmd.req[0] = ((mode & 0xFF) << 8) | (wait_time & 0xFF);
	hlInst->mb.cmd.event = TROOT_HDCP_CMD_AUX_TX_MODE_REQ;

	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS) {
		esm_log("HLC_HDCPTX_SetAuxReadMode failed [%d]", err);

		if (blockingData != HL_NONBLOCK) {
			esm_log("Returned Exception [0x%x/%d/%d]",
				   HL_GET_EXFLAG(&blockingData->exStatus), HL_GET_EXAUID(&blockingData->exStatus),
				   HL_GET_EXDATA(&blockingData->exStatus));
		}
	}

	return err;
}
ELP_STATUS HLC_HDCPTX_SetI2CShortRead(hl_instance_t *hlInst, hl_auid auid,
									  uint32_t on_off, hl_blocking_data_t *blockingData)
{
	hl_sysinfo_entry *app;
	ELP_STATUS err;

	if (hlInst == 0) {
		return HL_NO_INSTANCE;
	}

	/* Search for app data. */
	app = hostlib_find_auid(hlInst, auid);
	if ((app) == 0) {
		return HL_BAD_AUID;
	}

	err = HL_SUCCESS;

	switch (app->app_global_id) {
	case TROOT_GAID_HDCP_TX:
		break;
	default:
		esm_log("AUID does not support HDCP_SetI2CShortRead");
		return HL_INVALID_COMMAND;
		break;
	}

	/* Set the command. */
	hlInst->mb.cmd.id = auid;
	hlInst->mb.cmd.num_req_parms = TROOT_HDCP_CMD_I2C_SHORTREAD_PARAM;
	hlInst->mb.cmd.req[0] = on_off;
	hlInst->mb.cmd.event = TROOT_HDCP_CMD_I2C_SHORTREAD_REQ;

	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS) {
		esm_log("HLC_HDCPTX_SetI2CShortRead failed [%d]", err);

		if (blockingData != HL_NONBLOCK) {
			esm_log("Returned Exception [0x%x/%d/%d]",
				   HL_GET_EXFLAG(&blockingData->exStatus), HL_GET_EXAUID(&blockingData->exStatus),
				   HL_GET_EXDATA(&blockingData->exStatus));
		}
	}

	return err;
}

ELP_STATUS HLC_HDCPTX_GetTopology(hl_instance_t *hlInst, hl_auid auid,
								  uint8_t *rxData, uint32_t *rxSize, hl_rxinfo_t *rxinfo)
{
	hl_sysinfo_entry *app;
	ELP_STATUS err;
	hl_hdcpmgr_instance hlMgr;
	uint32_t idx = 0;
	int8_t db_idx = -1;
	uint8_t cookie[TROOT_HDCPMGR_COOKIE_SIZE];
	uint8_t pbuf[TROOT_HDCP_TOPO_TOTAL_SIZE];
	uint8_t bufsize;

	if (hlInst == 0) {
		return HL_NO_INSTANCE;
	}

	if ((rxData == 0) || (rxSize == 0) || (rxinfo == 0)) {
		return HL_INVALID_PARAMETERS;
	}

	err = HL_SUCCESS;
	ELP_MEMSET(&hlMgr, 0, sizeof(hlMgr));
	ELP_MEMSET(cookie, 0, TROOT_HDCPMGR_COOKIE_SIZE);
	ELP_MEMSET(pbuf, 0, TROOT_HDCP_TOPO_TOTAL_SIZE);

	/* Check if App exists. */
	app = hostlib_find_auid(hlInst, auid);
	if ((app) == 0) {
		esm_log("AUID does not exist");
		return HL_BAD_AUID;
	}

	/* Get MGR. */
	err = hostlib_HDCPMGR_load_config(hlInst, &hlMgr);
	if ((err) != HL_SUCCESS) {
		esm_log("hostlib_HDCPMGR_load_config failed [%d]", err);
		return HL_FAILED;
	}

	/* Get App db from MGR. */
	db_idx = hostlib_HDCPMGR_find_db_entry(hlInst, &hlMgr, auid);
	if (((db_idx) < HL_SUCCESS) ||
		(db_idx >= TROOT_HDCPMGR_MAX_DB_ENTRIES)) {
		HL_ERROR_DESCRIPTION(hlInst, db_idx);
		return HL_ERROR_NOT_FOUND;
	}

	/* Get App topology slot. */
	idx = HL_GET_TOPO_SLOT(&hlMgr, db_idx);

	/* If the total topology size if less then the offset plus the data then there is a config error */
	if (hlMgr.cfg.topology_size < ((idx + 1) * TROOT_HDCP_TOPO_EXTMEM_SLOT_SIZE)) {
		return HL_FAILED_TO_PARSE_CONFIG_DATA;
	}

	idx = idx * TROOT_HDCP_TOPO_EXTMEM_SLOT_SIZE;

	/* Read topology slot cookie. */
	err = hlInst->driver->data_read(hlInst->driver->instance,
										 hlMgr.cfg.topology_address + idx, cookie,
										 TROOT_HDCPMGR_COOKIE_SIZE);
	if ((err) != HL_DRIVER_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err);
		return HL_DRIVER_DATA_READ_FAILED;
	}

	/* Validate the cookie. */
	if ((ELP_BYTE_GET(cookie, TROOT_HDCPMGR_COOKIE_SIZE) != TROOT_HDCPMGR_EXT_TOPO_COOKIE) &&
		(ELP_BYTE_GET(cookie, TROOT_HDCPMGR_COOKIE_SIZE) != TROOT_HDCPMGR_TOPO_COOKIE)) {
		esm_log("bad cookie:%x:%d",
			   ELP_BYTE_GET(cookie, TROOT_HDCPMGR_COOKIE_SIZE),
			   HL_GET_TOPO_SLOT(&hlMgr, db_idx));
		return HL_BAD_COOKIE;
	}

	/* Read Topology Info from the slot. */
	idx += TROOT_HDCPMGR_COOKIE_SIZE;
	err = hlInst->driver->data_read(hlInst->driver->instance,
										 hlMgr.cfg.topology_address + idx, pbuf,
										 TROOT_HDCP_TOPO_TOTAL_SIZE);
	if ((err) != HL_DRIVER_SUCCESS) {
		esm_log("Data READ Failed %d", err);
		return HL_DRIVER_DATA_READ_FAILED;
	} else {
		err = HL_SUCCESS;
		// populate the topology information
		HDCP_RXINFO_GET_DEPTHLEVEL(rxinfo->depth, pbuf[TROOT_HDCP_TOPO_HEADER_SIZE]);
		HDCP_RXINFO_GET_DEVICECNT(rxinfo->device_count, pbuf[TROOT_HDCP_TOPO_HEADER_SIZE],
								  pbuf[TROOT_HDCP_TOPO_HEADER_SIZE + 1]);
		HDCP_RXINFO_GET_DEVEXCEEDED(rxinfo->max_devices_exceeded, pbuf[TROOT_HDCP_TOPO_HEADER_SIZE + 1]);
		HDCP_RXINFO_GET_CASEXCEEDED(rxinfo->max_depth_exceeded, pbuf[TROOT_HDCP_TOPO_HEADER_SIZE + 1]);
		HDCP_RXINFO_GET_V20RPDOWN(rxinfo->downstream_2x_devices, pbuf[TROOT_HDCP_TOPO_HEADER_SIZE + 1]);
		HDCP_RXINFO_GET_V1XRPDOWN(rxinfo->downstream_1x_devices, pbuf[TROOT_HDCP_TOPO_HEADER_SIZE + 1]);

		bufsize = HDCP_DEVICE_ID_SIZE * rxinfo->device_count;
		if (bufsize <= *rxSize) {
			ELP_MEMCPY(rxData, &pbuf[TROOT_HDCP_TOPO_HEADER_SIZE + TROOT_HDCP_HL_RXINFO_SIZE], bufsize);
		} else {
			err = HL_INVALID_MEM_DATA;
		}

		*rxSize = HDCP_DEVICE_ID_SIZE * rxinfo->device_count;
	}

	return err;
}

ELP_STATUS HLC_HDCPTX_SetI2CFrequency(hl_instance_t *hlInst, hl_auid auid,
									  uint32_t freq, hl_blocking_data_t *blockingData)
{
	hl_sysinfo_entry *app;
	ELP_STATUS err;

	if (hlInst == 0) {
		return HL_NO_INSTANCE;
	}

	/* Search for app data. */
	app = hostlib_find_auid(hlInst, auid);
	if ((app) == 0) {
		return HL_BAD_AUID;
	}

	err = HL_SUCCESS;

	switch (app->app_global_id) {
	case TROOT_GAID_HDCP_TX:
		break;

	default:
		esm_log("AUID does not support HDCP_SetI2CFrequency");
		return HL_INVALID_COMMAND;
		break;
	}

	/* Set the command. */
	hlInst->mb.cmd.id = auid;
	hlInst->mb.cmd.num_req_parms = TROOT_HDCP_CMD_I2C_FREQ_PARAM;
	hlInst->mb.cmd.req[0] = freq;
	hlInst->mb.cmd.event = TROOT_HDCP_CMD_I2C_FREQ_REQ;

	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS) {
		esm_log("HLC_HDCPTX_SetI2CShortRead failed [%d]", err);

		if (blockingData != HL_NONBLOCK) {
			esm_log("Returned Exception [0x%x/%d/%d]",
				   HL_GET_EXFLAG(&blockingData->exStatus), HL_GET_EXAUID(&blockingData->exStatus),
				   HL_GET_EXDATA(&blockingData->exStatus));
		}
	}

	return err;
}

ELP_STATUS HLC_HDCPTX_EnableLowValueContent(hl_instance_t *hlInst, hl_auid auid,
											hl_blocking_data_t *blockingData)
{
	hl_sysinfo_entry *app;
	ELP_STATUS err;

	if (hlInst == 0) {
		return HL_NO_INSTANCE;
	}

	/* Search for app data. */
	app = hostlib_find_auid(hlInst, auid);
	if ((app) == 0) {
		return HL_BAD_AUID;
	}

	err = HL_SUCCESS;

	switch (app->app_global_id) {
	case TROOT_GAID_HDCP_TX:
		break;

	default:
		esm_log(
			"AUID does not support HLC_HDCPTX_EnableLowValueContent");
		return HL_INVALID_COMMAND;
	}

	/* Set the command. */
	hlInst->mb.cmd.id = auid;
	hlInst->mb.cmd.num_req_parms = TROOT_HDCP_CMD_ENABLE_LOW_VALUE_CONTENT_PARAM;
	hlInst->mb.cmd.event = TROOT_HDCP_CMD_ENABLE_LOW_VALUE_CONTENT_REQ;

	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS) {
		esm_log("HLC_HDCPTX_SetI2CShortRead failed [%d]", err);

		if (blockingData != HL_NONBLOCK) {
			esm_log("Returned Exception [0x%x/%d/%d]",
				   HL_GET_EXFLAG(&blockingData->exStatus), HL_GET_EXAUID(&blockingData->exStatus),
				   HL_GET_EXDATA(&blockingData->exStatus));
		}
	}

	return err;
}

//
// Loads the SRM from external memory into the FW.
//
ELP_STATUS HLC_HDCPTX_SetExternalDeviceCapable(hl_instance_t *hlInst, uint8_t auid,
											   uint8_t capability, uint32_t *topo_prefix,
											   hl_blocking_data_t *blockingData)
{
	ELP_STATUS err;

	if (hlInst == 0) {
		return HL_NO_INSTANCE;
	}

	if (topo_prefix == 0 || capability > TROOT_HDCP_DS_CAP_1_X) {
		return HL_INVALID_PARAMETERS;
	}

	err = HL_SUCCESS;

	if (auid >= TROOT_HDCPMGR_MAX_HDCP_DEVS) {
		return HL_BAD_AUID;
	}

	/* This command is sent tp the manager */
	hlInst->mb.cmd.id = HL_MGR_AUID;
	hlInst->mb.cmd.event = TROOT_HDCP_CMD_DOWNSTREAM_CAPABLE_REQ;

	/* Expected number of parameters */
	hlInst->mb.cmd.num_req_parms = TROOT_HDCP_CMD_DOWNSTREAM_CAPABLE_PARAM;
	hlInst->mb.cmd.req[0] = auid;

	switch (capability) {
	case TROOT_HDCP_TX_EXTCAP_1_X:
		/* deprecated */
		/* fall-through */
	case TROOT_HDCP_DS_CAP_1_X:
		hlInst->mb.cmd.req[1] = TROOT_HDCP_DS_CAP_1_X;
		break;
	case TROOT_HDCP_DS_CAP_2_3:
		hlInst->mb.cmd.req[1] = TROOT_HDCP_DS_CAP_2_3;
		break;
	default:
		hlInst->mb.cmd.req[1] = TROOT_HDCP_DS_NOT_CAP;
		break;
	}

	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS) {
		esm_log(
			"HLC_HDCPTX_SetExternalDeviceCapable HL command failed [%d]", err);
	} else {
		*topo_prefix = hlInst->mb.resp[1];
	}

	return err;
}

ELP_STATUS HLC_HDCPTX_ExternalReceiverIdListState(hl_instance_t *hlInst, uint8_t auid, uint8_t state,
												  hl_blocking_data_t *blockingData)
{
	ELP_STATUS err;

	if (hlInst == 0) {
		return HL_NO_INSTANCE;
	}

	err = HL_SUCCESS;

	if (auid >= TROOT_HDCPMGR_MAX_HDCP_DEVS) {
		return HL_BAD_AUID;
	}

	/* This command is sent to the manager */
	hlInst->mb.cmd.id = HL_MGR_AUID;
	hlInst->mb.cmd.event = TROOT_HDCP_CMD_AKE_RECV_ID_LIST_READY_REQ;

	/* Expected number of parameters */
	hlInst->mb.cmd.num_req_parms = TROOT_HDCP_CMD_AKE_RECV_ID_LIST_READY_PARAM;

	hlInst->mb.cmd.req[0] = auid;
	hlInst->mb.cmd.req[1] = state;

	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS) {
		esm_log(
			"HLC_HDCPTX_ExternalReceiverIdListState HL command failed [%d]", err);
	}

	return err;
}

ELP_STATUS HLC_HDCPTX_AssembleTopology(hl_instance_t *hlInst, uint8_t device_count, uint8_t depth,
									   uint8_t *rx_list, uint32_t topo_prefix, uint8_t *topo_data,
									   uint32_t *topo_size)
{
	/* *
	 * HLC_HDCPTX_AssembleTopology is deprecated.
	 * HLC_HDCP_AssembleTopology should be used instead.
	 * */
	HLC_HDCP_AssembleTopology(hlInst, device_count, depth, rx_list,
							  topo_prefix, topo_data, topo_size, HDCP_DS_DEVICE_TYPE_1_X);
	return HL_SUCCESS;
}

ELP_STATUS HLC_HDCP_AssembleTopology(hl_instance_t *hlInst, uint8_t device_count, uint8_t depth,
									 uint8_t *rx_list, uint32_t topo_prefix, uint8_t *topo_data,
									 uint32_t *topo_size, uint8_t hdcp_ds_device_type)
{
	uint16_t rxinfo;
	uint8_t *ptr;
	uint8_t *rxlist;
	uint8_t i;

	if (hlInst == 0) {
		return HL_NO_INSTANCE;
	}

	/* Check device count. Check depth. Check topology data. */
	if ((device_count == 0) || (rx_list == 0) || (topo_data == 0) || (topo_size == 0) || (*topo_size == 0) || (hdcp_ds_device_type > HDCP_DS_DEVICE_TYPE_1_X_2_0)) {
		return HL_INVALID_PARAMETERS;
	}

	rxinfo = 0;
	ptr = 0;
	rxlist = 0;
	i = 0;

	/* Set RxInfo. */
	if (device_count > TROOT_HDCP_HL_MAX_DEVICE_COUNT) {
		TROOT_HDCP_HL_RXINFO_SET_MAX_DEV_EXCEEDED(rxinfo, 1);
		TROOT_HDCP_HL_RXINFO_SET_DEVICE_COUNT(rxinfo, TROOT_HDCP_HL_MAX_DEVICE_COUNT);
		device_count = TROOT_HDCP_HL_MAX_DEVICE_COUNT;
	} else {
		TROOT_HDCP_HL_RXINFO_SET_MAX_DEV_EXCEEDED(rxinfo, 0);
		TROOT_HDCP_HL_RXINFO_SET_DEVICE_COUNT(rxinfo, device_count);
	}

	if (depth > TROOT_HDCP_HL_MAX_DEPTH_LEVEL) {
		TROOT_HDCP_HL_RXINFO_SET_MAX_CAS_EXCEEDED(rxinfo, 1);
		TROOT_HDCP_HL_RXINFO_SET_DEPTH(rxinfo, TROOT_HDCP_HL_MAX_DEPTH_LEVEL);
	} else {
		TROOT_HDCP_HL_RXINFO_SET_MAX_CAS_EXCEEDED(rxinfo, 0);
		TROOT_HDCP_HL_RXINFO_SET_DEPTH(rxinfo, depth);
	}

	/* Check buffer size. */
	if ((*topo_size) < (uint32_t)(HL_RXMGR_TOPO_DATA_SZ + (TROOT_HDCP_TOPO_ID_ROW_SIZE * device_count))) {
		esm_log(
			"topology buffer %d size too small must be atleast %d bytes",
			*topo_size, HL_RXMGR_TOPO_DATA_SZ + TROOT_HDCP_TOPO_ID_ROW_SIZE * device_count);
		return HL_INVALID_PARAMETERS;
	}

	ELP_MEMSET(topo_data, 0, *topo_size);

	/* Get the topology data size to store in header */
	*topo_size = (HL_RXMGR_TOPO_DATA_SZ - TROOT_HDCP_TOPO_INTEGRITY_SIZE) +
				 TROOT_HDCP_TOPO_ID_ROW_SIZE * device_count;

	ptr = topo_data;
	TROOT_PUT_CONFIG(ptr, (*topo_size));
	TROOT_PUT_CONFIG(ptr, topo_prefix);

	TROOT_HDCP_HL_RXINFO_SET_HDCP20_RP_DS(rxinfo, (hdcp_ds_device_type & HDCP_DS_DEVICE_TYPE_2_0) > 0 ? 1 : 0);
	TROOT_HDCP_HL_RXINFO_SET_HDCP1X_DEVICE_DS(rxinfo, (hdcp_ds_device_type & HDCP_DS_DEVICE_TYPE_1_X) > 0 ? 1 : 0);
	topo_data[TROOT_HDCP_TOPO_HEADER_SIZE] = 0xff & (rxinfo >> 8);
	topo_data[TROOT_HDCP_TOPO_HEADER_SIZE + 1] = 0xff & rxinfo;

	/* Add RxIDList in ESM topology. */
	rxlist = topo_data + TROOT_HDCP_TOPO_HEADER_SIZE + TROOT_HDCP_HL_RXINFO_SIZE;
	ELP_MEMSET(rxlist, 0, (TROOT_HDCP_TOPO_ID_ROW_SIZE * HDCP_MAX_DEVICE_COUNT));

	for (i = 0; i < device_count; i++) {
		ELP_MEMCPY(&rxlist[i * TROOT_HDCP_TOPO_ID_ROW_SIZE], &rx_list[i * TROOT_HDCP_HL_DEVICE_ID_SIZE],
				   TROOT_HDCP_HL_DEVICE_ID_SIZE);
	}

	return HL_SUCCESS;
}

ELP_STATUS HLC_HDCPTX_LoadTopology(hl_instance_t *hlInst, uint8_t extern_uid, uint8_t *topo_data,
								   uint32_t topo_size)
{
	ELP_STATUS err;
	hl_hdcpmgr_instance hlmgr;
	uint32_t idx;
	int16_t db_idx;
	uint8_t cookie[TROOT_HDCPMGR_COOKIE_SIZE];
	uint32_t temp;
	hl_sysinfo_entry *app;

	if (hlInst == 0) {
		return HL_NO_INSTANCE;
	}

	err = HL_SUCCESS;
	idx = 0;
	db_idx = 0;
	temp = 0;

	ELP_MEMSET(&hlmgr, 0, sizeof(hl_hdcpmgr_instance));
	ELP_MEMSET(cookie, 0, TROOT_HDCPMGR_COOKIE_SIZE);

	if (topo_size > TROOT_HDCP_TOPO_TOTAL_SIZE) {
		esm_log("topology buffer size too big");
		return HL_INVALID_PARAMETERS;
	}

	err = hostlib_HDCPMGR_load_config(hlInst, &hlmgr);
	if ((err) != HL_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err);
		return HL_FAILED;
	}

	db_idx = hostlib_HDCPMGR_find_db_entry(hlInst, &hlmgr, extern_uid);
	if ((db_idx) < HL_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, db_idx);
		return HL_ERROR_NOT_FOUND;
	}

	idx = HL_GET_TOPO_SLOT(&hlmgr, db_idx);

	/* If the total topology size if less then the offset plus the data then there is a config error */
	if (hlmgr.cfg.topology_size < ((idx + 1) * TROOT_HDCP_TOPO_EXTMEM_SLOT_SIZE)) {
		return HL_FAILED_TO_PARSE_CONFIG_DATA;
	}

	idx = idx * TROOT_HDCP_TOPO_EXTMEM_SLOT_SIZE;

	/* Validate the cookie in extern memory then skip over it */
	err = hlInst->driver->data_read(hlInst->driver->instance,
										 hlmgr.cfg.topology_address + idx, cookie,
										 TROOT_HDCPMGR_COOKIE_SIZE);
	if ((err) != HL_DRIVER_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err);
		return HL_DRIVER_DATA_READ_FAILED;
	}

	/* Search for AUID APP data. */
	app = hostlib_find_auid(hlInst, extern_uid);
	if ((app) == NULL) {
		esm_log("%s: AUID does not exist", __func__);
		return HL_BAD_AUID;
	}

	temp = ELP_BYTE_GET(cookie, TROOT_HDCPMGR_COOKIE_SIZE);

	/* If virtual transmitter, then expect a 2.2+ topology cookie. */
	if (app->app_global_id == TROOT_GAID_HDCP_V_TX) {
		if (temp != TROOT_HDCPMGR_TOPO_COOKIE) {
			return HL_BAD_COOKIE;
		}
	} else if (temp != TROOT_HDCPMGR_EXT_TOPO_COOKIE) {
		return HL_BAD_COOKIE;
	}

	idx += TROOT_HDCPMGR_COOKIE_SIZE;

	err = hlInst->driver->data_set(hlInst->driver->instance,
										hlmgr.cfg.topology_address + idx,
										0,
										TROOT_HDCP_TOPO_TOTAL_SIZE);
	if ((err) != HL_DRIVER_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err);
		return HL_DRIVER_DATA_SET_FAILED;
	}

	if ((topo_data != 0) && (topo_size > 0)) {
		err = hlInst->driver->data_write(hlInst->driver->instance,
											  hlmgr.cfg.topology_address + idx,
											  topo_data,
											  topo_size);
		if ((err) != HL_DRIVER_SUCCESS) {
			HL_ERROR_DESCRIPTION(hlInst, err);
			return HL_DRIVER_DATA_WRITE_FAILED;
		}
	}

	return HL_SUCCESS;
}

/* Loads the SRM from external memory into the FW. */
ELP_STATUS HLC_HDCPTX_LoadSRM(hl_instance_t *hlInst, uint8_t *buf,
							  uint32_t size, hl_blocking_data_t *blockingData)
{
	uint8_t cookie_or_size[4];
	ELP_STATUS err;

	if (hlInst == 0) {
		return HL_NO_INSTANCE;
	}

	if (buf == 0 || size == 0) {
		hlInst->status = HL_INVALID_PARAMETERS;
		return HL_INVALID_PARAMETERS;
	}

	err = HL_SUCCESS;

	ELP_MEMSET(cookie_or_size, 0, sizeof(cookie_or_size));

	/* Configuration must support MB external memory location. */
	if (hlInst->mem_cfg.mb_memory_offset == 0) {
		return HL_INVALID_COMMAND;
	}

	/* First 4 bytes is the SRM cookie. */
	ELP_BYTE_PUT(cookie_or_size, TROOT_HDCPMGR_COOKIE_SIZE, TROOT_HDCPMGR_SRM_COOKIE);
	err = hostlib_access_data_memory(hlInst, cookie_or_size, hlInst->mem_cfg.mb_memory_offset,
										  TROOT_HDCPMGR_COOKIE_SIZE, HL_WRITE_DATA);
	if ((err) != HL_SUCCESS) {
		return HL_DRIVER_DATA_WRITE_FAILED;
	}

	/* Next 4 bytes is the SRM size. */
	ELP_BYTE_PUT(cookie_or_size, TROOT_HDCPMGR_DATA_SIZE, size);
	err = hostlib_access_data_memory(hlInst, cookie_or_size,
										  hlInst->mem_cfg.mb_memory_offset + TROOT_HDCPMGR_COOKIE_SIZE,
										  TROOT_HDCPMGR_DATA_SIZE, HL_WRITE_DATA);
	if ((err) != HL_SUCCESS) {
		return HL_DRIVER_DATA_WRITE_FAILED;
	}

	/* Now write the SRM data */
	err = hostlib_access_data_memory(hlInst, buf,
										  hlInst->mem_cfg.mb_memory_offset + TROOT_HDCPMGR_COOKIE_SIZE +
											  TROOT_HDCPMGR_DATA_SIZE,
										  size, HL_WRITE_DATA);
	if ((err) != HL_SUCCESS) {
		return HL_DRIVER_DATA_WRITE_FAILED;
	}

	ELP_MSLEEP(HL_GET_SLEEP(hlInst));

	/* Set MGR request parameters. */
	hlInst->mb.cmd.id = HL_MGR_AUID;
	hlInst->mb.cmd.event = TROOT_HDCP_CMD_LOAD_SRM_REQ;
	hlInst->mb.cmd.num_req_parms = TROOT_HDCP_CMD_LOAD_SRM_PARAM;
	/* Req 0 data is address of written external memory. */
	hlInst->mb.cmd.req[0] = hlInst->mem_cfg.mb_memory_offset;

	/* Send request. */
	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS) {
		esm_log("HLC_HDCPTX_LoadSRM failed [%d]", err);

		if (blockingData != HL_NONBLOCK) {
			esm_log("Returned Exception [0x%x/%d/%d]",
				   HL_GET_EXFLAG(&blockingData->exStatus), HL_GET_EXAUID(&blockingData->exStatus),
				   HL_GET_EXDATA(&blockingData->exStatus));
		}
	}

	return err;
}

ELP_STATUS HLC_HDCPTX_EnablePairing(hl_instance_t *hlInst, uint8_t OnOff,
									uint32_t ctrl_flag, hl_blocking_data_t *blockingData)
{
	ELP_STATUS err;

	if (hlInst == 0) {
		return HL_NO_INSTANCE;
	}

	err = HL_SUCCESS;

	/* Set MGR request parameters. */
	hlInst->mb.cmd.id = HL_MGR_AUID;
	hlInst->mb.cmd.event = TROOT_HDCP_CMD_AKE_PAIRING_REQ;
	hlInst->mb.cmd.num_req_parms = TROOT_HDCP_CMD_AKE_PAIRING_PARAM;

	if (ctrl_flag == HL_ENABLE_PAIRING_WIPE_DATA) {
		hlInst->mb.cmd.req[0] = TROOT_HDCP_CMD_AKE_PAIRING_WIPE_DATA;
	} else {
		hlInst->mb.cmd.req[0] = OnOff;
	}

	/* Send request. */
	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS) {
		esm_log("%s command failed [%d]", __func__, err);
	}

	return err;
}

ELP_STATUS HLC_HDCPTX_LoadPairing(hl_instance_t *hlInst, uint8_t *buf, uint32_t size)
{
	hl_hdcpmgr_instance hlmgr;
	uint8_t cookie[TROOT_HDCPMGR_COOKIE_SIZE];
	ELP_STATUS err;

	ELP_MEMSET(&hlmgr, 0, sizeof(hl_hdcpmgr_instance));
	ELP_MEMSET(cookie, 0, sizeof(cookie));

	if (hlInst == 0) {
		return HL_NO_INSTANCE;
	}

	err = HL_SUCCESS;

	ELP_MEMSET(&hlmgr, 0, sizeof(hl_hdcpmgr_instance));
	ELP_MEMSET(cookie, 0, sizeof(cookie));

	hlInst->status = hostlib_HDCPMGR_load_config(hlInst, &hlmgr);
	if ((hlInst->status) != HL_SUCCESS) {
		esm_log("hostlib_HDCPMGR_load_config failed");
		return HL_FAILED_TO_PARSE_CONFIG_DATA;
	}

	if (size > (hlmgr.cfg.pairing_size - TROOT_HDCPMGR_COOKIE_SIZE)) {
		esm_log("invalid pairing_size");
		return HL_GET_CONFIGURATION_FAILED;
	}

	/* Validate the cookie in extern memory then skip over it */
	err = hlInst->driver->data_read(hlInst->driver->instance,
										 hlmgr.cfg.pairing_address, cookie,
										 TROOT_HDCPMGR_COOKIE_SIZE);
	if ((err) != HL_DRIVER_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err);
		return HL_DRIVER_DATA_READ_FAILED;
	}

	if (ELP_BYTE_GET(cookie, TROOT_HDCPMGR_COOKIE_SIZE) != TROOT_HDCPMGR_PAIR_COOKIE) {
		return HL_BAD_COOKIE;
	}

	err = hlInst->driver->data_set(hlInst->driver->instance,
										hlmgr.cfg.pairing_address + TROOT_HDCPMGR_COOKIE_SIZE,
										0,
										hlmgr.cfg.pairing_size -
											TROOT_HDCPMGR_COOKIE_SIZE);
	if ((err) != HL_DRIVER_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err);
		return HL_DRIVER_DATA_SET_FAILED;
	}

	if ((buf != 0) && (size > 0)) {
		err = hlInst->driver->data_write(hlInst->driver->instance,
											  hlmgr.cfg.pairing_address +
												  TROOT_HDCPMGR_COOKIE_SIZE,
											  buf, size);
		if ((err) != HL_DRIVER_SUCCESS) {
			HL_ERROR_DESCRIPTION(hlInst, err);
			return HL_DRIVER_DATA_WRITE_FAILED;
		}
	}

	return HL_SUCCESS;
}

ELP_STATUS HLC_HDCPTX_SavePairing(hl_instance_t *hlInst,
								  uint8_t *buf, uint32_t *size)
{
	hl_hdcpmgr_instance hlmgr;
	uint8_t cookie[TROOT_HDCPMGR_COOKIE_SIZE];
	ELP_STATUS err;

	if (hlInst == 0) {
		return HL_NO_INSTANCE;
	}

	err = HL_SUCCESS;

	ELP_MEMSET(&hlmgr, 0, sizeof(hl_hdcpmgr_instance));
	ELP_MEMSET(cookie, 0, sizeof(cookie));

	// make sure the pointers are not null
	if (!(buf && size)) {
		return HL_INVALID_PARAMETERS;
	}

	err = hostlib_HDCPMGR_load_config(hlInst, &hlmgr);
	if ((err) != HL_SUCCESS) {
		esm_log("hostlib_HDCPMGR_load_config failed [%d]", err);
		return HL_FAILED_TO_PARSE_CONFIG_DATA;
	}

	if ((*size) < (hlmgr.cfg.pairing_size - TROOT_HDCPMGR_COOKIE_SIZE)) {
		return HL_BUFFER_TOO_SMALL;
	}

	(*size) = hlmgr.cfg.pairing_size - TROOT_HDCPMGR_COOKIE_SIZE;

	/* Validate the cookie in extern memory then skip over it */
	err = hlInst->driver->data_read(hlInst->driver->instance,
										 hlmgr.cfg.pairing_address, cookie,
										 TROOT_HDCPMGR_COOKIE_SIZE);
	if ((err) != HL_DRIVER_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err);
		return HL_DRIVER_DATA_READ_FAILED;
	}

	if (ELP_BYTE_GET(cookie, TROOT_HDCPMGR_COOKIE_SIZE) != TROOT_HDCPMGR_PAIR_COOKIE) {
		return HL_BAD_COOKIE;
	}
	err = hlInst->driver->data_read(hlInst->driver->instance,
										 hlmgr.cfg.pairing_address +
											 TROOT_HDCPMGR_COOKIE_SIZE,
										 buf,
										 hlmgr.cfg.pairing_size -
											 TROOT_HDCPMGR_COOKIE_SIZE);
	if ((err) != HL_DRIVER_SUCCESS) {
		esm_log("Data READ Failed %d", err);
		return HL_DRIVER_DATA_READ_FAILED;
	}

	return HL_SUCCESS;
}

ELP_STATUS HLC_HDCPTX_LoadCSM(hl_instance_t *hlInst, uint8_t auid, hl_csm_info_t *buf, uint16_t numStreams,
							  hl_blocking_data_t *blockingData)
{
	hl_sysinfo_entry *app;
	uint8_t i;
	uint8_t j;
	uint8_t tempbuff[HL_MAX_CSM_STREAMS * HDCP_STREAMID_TYPE_SIZE + HDCP_STREAMID_TYPE_K_SIZE];
	uint32_t total_size;
	ELP_STATUS err;

	if (hlInst == 0) {
		return HL_NO_INSTANCE;
	}

	if (buf == 0) {
		return HL_INVALID_PARAMETERS;
	}

	/* Search for app data. */
	app = hostlib_find_auid(hlInst, auid);
	if ((app) == 0) {
		esm_log("AUID does not exist");
		return HL_BAD_AUID;
	}

	total_size = 0;
	i = 0;
	j = 0;
	total_size = 0;
	err = HL_SUCCESS;

	ELP_MEMSET(tempbuff, 0, sizeof(tempbuff));

	/* Check if Mailbox external memory is supported. */
	if (hlInst->mem_cfg.mb_memory_offset == 0) {
		return HL_INVALID_COMMAND;
	}

	/* Validate the number of streams */
	if ((numStreams == 0) || (numStreams > HL_MAX_CSM_STREAMS)) {
		return HL_INVALID_MEM_DATA;
	}

	/* Check memory size limits */
	total_size = numStreams * HDCP_STREAMID_TYPE_SIZE + HDCP_STREAMID_TYPE_K_SIZE;

	if (hlInst->mem_cfg.mb_memory_size < (total_size + TROOT_HDCPMGR_COOKIE_SIZE)) {
		return HL_BUFFER_TOO_SMALL;
	}

	/* Set to invalid stream. */
	ELP_MEMSET(tempbuff, 0, HL_MAX_CSM_STREAMS * HDCP_STREAMID_TYPE_SIZE + HDCP_STREAMID_TYPE_K_SIZE);

	/* Write CSM Info cookie. */
	ELP_BYTE_PUT(tempbuff, TROOT_HDCPMGR_COOKIE_SIZE, TROOT_HDCPMGR_CSM_COOKIE);
	/* copy to extern mailbox memory      */
	err = hostlib_access_data_memory(hlInst, tempbuff, hlInst->mem_cfg.mb_memory_offset,
										  TROOT_HDCPMGR_COOKIE_SIZE, HL_WRITE_DATA);
	if ((err) != HL_SUCCESS) {
		return HL_DRIVER_DATA_WRITE_FAILED;
	}

	ELP_MEMSET(tempbuff, 0, HL_MAX_CSM_STREAMS * HDCP_STREAMID_TYPE_SIZE + HDCP_STREAMID_TYPE_K_SIZE);

	/* Write number of streams */
	ELP_BYTE_PUT(tempbuff, HDCP_STREAMID_TYPE_K_SIZE, numStreams);

	/* Write the CSM info for each stream */
	j = HDCP_STREAMID_TYPE_K_SIZE;
	for (i = 0; i < numStreams; i++) {
		/* Stream ID */
		tempbuff[j] = buf->csmData[i].stream_id;
		j++;
		/* Content Type */
		tempbuff[j] = buf->csmData[i].content_type;
		j++;
	}

	/* copy to extern mailbox memory      */
	if ((hostlib_access_data_memory(hlInst,
										  tempbuff,
										  hlInst->mem_cfg.mb_memory_offset + TROOT_HDCPMGR_COOKIE_SIZE,
										  numStreams * HDCP_STREAMID_TYPE_SIZE + HDCP_STREAMID_TYPE_K_SIZE,
										  HL_WRITE_DATA)) != HL_SUCCESS) {
		return HL_DRIVER_DATA_WRITE_FAILED;
	}

	ELP_MSLEEP(HL_GET_SLEEP(hlInst));

	/* Set the app uid for the command. */
	hlInst->mb.cmd.id = auid;
	hlInst->mb.cmd.event = TROOT_HDCP_CMD_LOAD_CSM_REQ;
	hlInst->mb.cmd.num_req_parms = TROOT_HDCP_CMD_LOAD_CSM_PARAM;

	/* Req 0 data is address of written MEM_DUMP external memory. */
	hlInst->mb.cmd.req[0] = numStreams;
	/* Req 1 data is CSM flag
	 *    0 = default type request
	 *    1 = CSM
	 * */
	hlInst->mb.cmd.req[1] = 1;

	/* Send request. */
	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS) {
		esm_log("%s command failed [%d]", __func__, err);
	}

	return err;
}

ELP_STATUS HLC_HDCPTX_SetType(hl_instance_t *hlInst, uint8_t auid, uint8_t type,
							  hl_blocking_data_t *blockingData)
{
	hl_sysinfo_entry *app;
	uint8_t j;
	uint8_t tempbuff[HDCP_STREAMID_TYPE_SIZE + HDCP_STREAMID_TYPE_K_SIZE];
	hl_csm_info_t buff;
	ELP_STATUS err;

	if (hlInst == 0) {
		return HL_NO_INSTANCE;
	}

	buff.csmData[0].stream_id = 0;
	buff.csmData[0].content_type = type;

	/* Search for app data. */
	app = hostlib_find_auid(hlInst, auid);
	if ((app) == 0) {
		esm_log("AUID does not exist");
		return HL_BAD_AUID;
	}

	j = 0;
	err = HL_SUCCESS;

	ELP_MEMSET(tempbuff, 0, sizeof(tempbuff));

	/* Check if Mailbox external memory is supported. */
	if (hlInst->mem_cfg.mb_memory_offset == 0) {
		return HL_INVALID_COMMAND;
	}

	/* Check memory size limits */
	if (hlInst->mem_cfg.mb_memory_size < (HDCP_STREAMID_TYPE_SIZE + HDCP_STREAMID_TYPE_K_SIZE + TROOT_HDCPMGR_COOKIE_SIZE)) {
		return HL_BUFFER_TOO_SMALL;
	}

	/* Set to invalid stream. */
	ELP_MEMSET(tempbuff, 0, HDCP_STREAMID_TYPE_SIZE + HDCP_STREAMID_TYPE_K_SIZE);

	/* Write CSM Info cookie. */
	ELP_BYTE_PUT(tempbuff, TROOT_HDCPMGR_COOKIE_SIZE, TROOT_HDCPMGR_CSM_COOKIE);
	/* copy to extern mailbox memory      */
	err = hostlib_access_data_memory(hlInst, tempbuff, hlInst->mem_cfg.mb_memory_offset,
										  TROOT_HDCPMGR_COOKIE_SIZE, HL_WRITE_DATA);
	if ((err) != HL_SUCCESS) {
		return HL_DRIVER_DATA_WRITE_FAILED;
	}

	ELP_MEMSET(tempbuff, 0, HDCP_STREAMID_TYPE_SIZE + HDCP_STREAMID_TYPE_K_SIZE);

	/* Write number of streams */
	ELP_BYTE_PUT(tempbuff, HDCP_STREAMID_TYPE_K_SIZE, 1);

	/* Write the CSM info for each stream */
	j = HDCP_STREAMID_TYPE_K_SIZE;

	/* Stream ID */
	tempbuff[j] = buff.csmData[0].stream_id;
	j++;
	/* Content Type */
	tempbuff[j] = buff.csmData[0].content_type;
	j++;

	/* copy to extern mailbox memory      */
	err = hostlib_access_data_memory(hlInst,
										  tempbuff,
										  hlInst->mem_cfg.mb_memory_offset + TROOT_HDCPMGR_COOKIE_SIZE,
										  HDCP_STREAMID_TYPE_SIZE + HDCP_STREAMID_TYPE_K_SIZE,
										  HL_WRITE_DATA);
	if ((err) != HL_SUCCESS) {
		return HL_DRIVER_DATA_WRITE_FAILED;
	}

	ELP_MSLEEP(HL_GET_SLEEP(hlInst));

	/* Set the app uid for the command. */
	hlInst->mb.cmd.id = auid;
	hlInst->mb.cmd.event = TROOT_HDCP_CMD_LOAD_CSM_REQ;
	hlInst->mb.cmd.num_req_parms = TROOT_HDCP_CMD_LOAD_CSM_PARAM;

	/* Req 0 data is number of streams. */
	hlInst->mb.cmd.req[0] = 1;
	/* Req 1 data is CSM flag
	 *    0 = default type request
	 *    1 = CSM
	 * */
	hlInst->mb.cmd.req[1] = 0;

	/* Send request. */
	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS) {
		esm_log("%s command failed [%d]", __func__, err);
	}

	return err;
}

ELP_STATUS HLC_HDCPTX_Monitor(hl_instance_t *hlInst, hl_auid auid, uint16_t timeout,
							  hl_blocking_data_t *blockingData)
{
	ELP_STATUS err;
	hl_sysinfo_entry *app;
	hl_except_info einfo;
	hl_ex_status_t exStatus;

	if (hlInst == 0) {
		return HL_NO_INSTANCE;
	}
	err = HL_SUCCESS;

	ELP_MEMSET(&einfo, 0, sizeof(hl_except_info));
	ELP_MEMSET(&exStatus, 0, sizeof(hl_ex_status_t));

	/* Search for app data. */
	app = hostlib_find_auid(hlInst, auid);
	if ((app) == 0) {
		return HL_BAD_AUID;
	}

	if (blockingData != 0) {
		blockingData->errType = HL_ERROR_TYPE_NOT_SET;
		blockingData->errFW = HL_FW_SUCCESS;
	}

	if ((blockingData != 0) && (blockingData->HL_BLOCK_MON_PFUNC != 0)) {
		err = blockingData->HL_BLOCK_MON_PFUNC(hlInst, auid, timeout);
		if ((err) != HL_SUCCESS) {
			return HL_FAILED_BLOCK_FUNC;
		}
	}

	err = hostlib_read_exception_table(hlInst, auid, &einfo);
	if ((err) == HL_SUCCESS) {
		HL_GET_EXREGV(&exStatus) = einfo.ERR_STAT;
		HL_GET_EXFLAG(&exStatus) = HL_EXCEPTION_GET_EFLAG(einfo.ERR_STAT);
		HL_GET_EXAUID(&exStatus) = HL_EXCEPTION_GET_AUID(einfo.ERR_STAT);
		HL_GET_EXTYPE(&exStatus) = HL_EXCEPTION_GET_TYPE(einfo.ERR_STAT);
		HL_GET_EXDATA(&exStatus) = einfo.OOB_STAT;

		esm_log("Exception Flag = %x", HL_GET_EXFLAG(&exStatus));
		esm_log("AUID = %x", HL_GET_EXAUID(&exStatus));
		esm_log("TYPE = %x", HL_GET_EXTYPE(&exStatus));
		esm_log("DATA = %x", HL_GET_EXDATA(&exStatus));

		switch (HL_GET_EXFLAG(&exStatus)) {
		case TROOT_HDCP_SYSEXCEPT_LINK_INTEGRITY_FAILED:
			err = HL_HDCP_LINK_INTEGRITY_DETECTED;
			break;
		case TROOT_HDCP_SYSEXCEPT_HPD_LOW:
			err = HL_TROOT_HDCP_SYSEXCEPT_HPD_LOW;
			break;
		case TROOT_HDCP_SYSEXCEPT_HDCP_AKE_COMPLETE_NOTIFY:
			if (HL_GET_EXDATA(&exStatus) != HL_FW_SUCCESS)
				err = HL_HDCP_NOTIFY_COMPLETED_W_ERRORS;
			else
				err = HL_HDCP_NOTIFY_COMPLETED;
			break;
		case TROOT_HDCP_SYSEXCEPT_LVC_EXPIRED_NOTIFY:
			err = HL_HDCP_TX_LVC_EXPIRED;
			break;
		case TROOT_HDCP_SYSEXCEPT_CAP_TIMER_EXPIRED:
			err = HL_HDCP_TX_CAPABILITY_TIMER_EXPIRED;
			break;
		case TROOT_HDCP_SYSEXCEPT_CSM_NOTIFY:
			err = HL_HDCP_WAITING_FOR_CSM_COMMAND;
			break;
		case TROOT_HDCP_SYSEXCEPT_RVLIST_COMPLETE_NOTIFY:
			err = HL_HDCP_RECEIVER_ID_LIST_UPDATED;
			break;
		case TROOT_HDCP_SYSEXCEPT_TEST_CP_IRQ_DETECTED:
			err = HL_HDCP_TEST_CP_IRQ_DETECTED;
			break;
		case TROOT_HDCP_SYSEXCEPT_TEST_CP_IRQ_TIMER_EXPIRED:
			err = HL_HDCP_TEST_CP_IRQ_TIMER_EXPIRED;
			break;
		case TROOT_HDCP_SYSEXCEPT_SKE_COMPLETE_NOTIFY:
			err = HL_HDCP_WAITING_FOR_TYPE;
			break;
		default:
			err = HL_EXCEPTION_TYPE_FAILED;
			break;
		};

		if (blockingData != 0) {
			ELP_MEMCPY(&blockingData->exStatus, &exStatus, sizeof(hl_ex_status_t));
		}
	} else {
		esm_log("Read Exception Failed = %x", err);
		HL_ERROR_DESCRIPTION(hlInst, err)
		return HL_FAILED;
	}

	return err;
}

ELP_STATUS HLC_HDCPTX_Test_CP_IRQ(hl_instance_t *hlInst, hl_auid auid,
								  hl_blocking_data_t *blockingData, uint16_t timeout_ms)
{
	hl_sysinfo_entry *app;
	ELP_STATUS err;

	if (hlInst == 0) {
		return HL_NO_INSTANCE;
	}

	err = HL_SUCCESS;

	/* Search for app data. */
	app = hostlib_find_auid(hlInst, auid);
	if ((app) == 0) {
		esm_log("AUID does not exist");
		return HL_BAD_AUID;
	}

	hlInst->mb.cmd.id = app->app_uid;
	hlInst->mb.cmd.num_req_parms = TROOT_HDCP_CMD_TEST_CP_IRQ_PARAM;
	// Timeout as the cmd parameter value. This is to sync both timers (Host lib side and FW side)
	if (timeout_ms > HLC_HDCPTX_Test_CP_IRQ_MAX_FW_TIMEOUT) {
		hlInst->mb.cmd.req[0] = HLC_HDCPTX_Test_CP_IRQ_MAX_FW_TIMEOUT;
	} else {
		hlInst->mb.cmd.req[0] = timeout_ms;
	}

	switch (app->app_global_id) {
	case TROOT_GAID_HDCP_TX:
		hlInst->mb.cmd.event = TROOT_HDCP_CMD_TEST_CP_IRQ_REQ;
		break;

	default:
		esm_log("AUID does not support HLC_HDCPTX_Test_CP_IRQ");
		return HL_INVALID_COMMAND;
	}

	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if (err == HL_SUCCESS) {
		esm_log("Waiting for a CP_IRQ notification!");

		err = HLC_HDCPTX_Monitor(hlInst, auid, HLC_HDCPTX_Test_CP_IRQ_TIMEOUT, blockingData);
		if (err != HL_SUCCESS) {
			if (err == HL_COMMAND_TIMEOUT) {
				/* Read status to see if message came in. */
				if (HLC_ReadStatusRegisters(hlInst, &blockingData->exStatus) != HL_SUCCESS) {
					esm_log("Failed to get Status Registers\n");
					return err;
				}
			}

			esm_log("HLC_HDCPTX_Monitor() = %d:%d", err, blockingData->errType);
			esm_log("statusinfo flag = %d:%d", HL_GET_EXFLAG(&blockingData->exStatus), TROOT_HDCP_SYSEXCEPT_TEST_CP_IRQ_DETECTED);
			esm_log("statusinfo auid = %d:%d", HL_GET_EXAUID(&blockingData->exStatus), auid);
			esm_log("statusinfo error = %d:%d", err, HL_GET_EXDATA(&blockingData->exStatus));

			if (HL_GET_EXFLAG(&blockingData->exStatus) == TROOT_HDCP_SYSEXCEPT_TEST_CP_IRQ_DETECTED)
				esm_log("HL_HDCP_TEST_CP_IRQ_DETECTED");
			else
				esm_log("Exception does not match [0x%x/0x%x]",
					   HL_GET_EXFLAG(&blockingData->exStatus), HL_HDCP_TEST_CP_IRQ_DETECTED);
		}
	} else {
		esm_log("HLC_HDCPTX_Test_CP_IRQ failed [%d]", err);
		if (blockingData != HL_NONBLOCK) {
			esm_log("Returned Exception [0x%x/%d/%d]",
				   HL_GET_EXFLAG(&blockingData->exStatus), HL_GET_EXAUID(&blockingData->exStatus),
				   HL_GET_EXDATA(&blockingData->exStatus));
		}
	}

	return err;
}

ELP_STATUS HLC_HDCPTX_DP_QSES_SSS(hl_instance_t *hlInst, hl_auid auid, hl_blocking_data_t *blockingData,
								  uint8_t *stream_status, uint8_t *q_id, uint8_t *s_id,
								  uint8_t *link_s, uint8_t *sss)
{
	hl_sysinfo_entry *app;
	ELP_STATUS err = HL_FAILED, fw_err;
	uint32_t mb_mem_offset;

	if (hlInst == 0) {
		return HL_NO_INSTANCE;
	}
	/* Check Input Parameters */
	if ((stream_status == 0) || (q_id == 0) || (s_id == 0) || (link_s == 0) || (sss == 0)) {
		return HL_INVALID_PARAMETERS;
	}
	/* Search for MGR APP data. */
	app = hostlib_find_auid(hlInst, auid);
	if ((app) == 0) {
		return HL_BAD_AUID;
	}

	if (app->app_global_id != TROOT_GAID_HDCP_TX) {
		esm_log("AUID does not support HLC_HDCPTX_DP_QSES_SSS");
		return HL_INVALID_COMMAND;
	}
	/* Configuration must support MB external memory location. */
	if (hlInst->mem_cfg.mb_memory_offset == 0) {
		return HL_INVALID_COMMAND;
	}

	/* Write the INPUT parameters for the SSS computation into the HPI Mailbox memory */
	mb_mem_offset = hlInst->mem_cfg.mb_memory_offset;
	err = hostlib_access_data_memory(hlInst, stream_status, mb_mem_offset,
										  HDCP_SSS_HDCP_22_STREAM_STATUS_SIZE, HL_WRITE_DATA);
	if ((err) != HL_SUCCESS) {
		return HL_DRIVER_DATA_WRITE_FAILED;
	}
	mb_mem_offset += HDCP_SSS_HDCP_22_STREAM_STATUS_SIZE;
	err = hostlib_access_data_memory(hlInst, q_id, mb_mem_offset,
										  HDCP_SSS_HDCP_22_QID_SIZE, HL_WRITE_DATA);
	if ((err) != HL_SUCCESS) {
		return HL_DRIVER_DATA_WRITE_FAILED;
	}
	mb_mem_offset += HDCP_SSS_HDCP_22_QID_SIZE;
	err = hostlib_access_data_memory(hlInst, s_id, mb_mem_offset,
										  HDCP_SSS_HDCP_22_SID_SIZE, HL_WRITE_DATA);
	if ((err) != HL_SUCCESS) {
		return HL_DRIVER_DATA_WRITE_FAILED;
	}
	mb_mem_offset += HDCP_SSS_HDCP_22_SID_SIZE;
	err = hostlib_access_data_memory(hlInst, link_s, mb_mem_offset,
										  HDCP_SSS_HDCP_22_LINK_S_SIZE, HL_WRITE_DATA);
	if ((err) != HL_SUCCESS) {
		return HL_DRIVER_DATA_WRITE_FAILED;
	}
	mb_mem_offset += HDCP_SSS_HDCP_22_LINK_S_SIZE;

	/* Write the SSS value to be compared with the computed one. */
	err = hostlib_access_data_memory(hlInst, sss, mb_mem_offset,
										  HDCP_SSS_HDCP_22_SIZE, HL_WRITE_DATA);
	if ((err) != HL_SUCCESS) {
		return HL_DRIVER_DATA_WRITE_FAILED;
	}

	/* Set command request parameters. */
	hlInst->mb.cmd.id = app->app_uid;
	hlInst->mb.cmd.event = TROOT_HDCP_CMD_DP_QSES_SSS_REQ;
	hlInst->mb.cmd.num_req_parms = TROOT_HDCP_CMD_DP_QSES_SSS_PARAM;

	/* Send command request. */
	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS) {
		esm_log("HLC_HDCPTX_DP_QSES_SSS failed [%d]", err);
		fw_err = (int16_t)HL_GET_MB_STATUS_P0(hlInst);
		if (blockingData != HL_NONBLOCK) {
			esm_log("Returned Exception [0x%x/%d/%d]",
				   HL_GET_EXFLAG(&blockingData->exStatus),
				   HL_GET_EXAUID(&blockingData->exStatus),
				   HL_GET_EXDATA(&blockingData->exStatus));

			if (TROOT_HDCP_NOT_AUTHENTICATED == fw_err)
				return HL_HDCP_NOT_AUTHENTICATED;
			if (TROOT_HDCP_DP_QSES_SSS_COMPUTATION_FAILED == fw_err)
				return HL_HDCP_DP_QSES_SSS_COMPUTATION_FAILED;
			if (TROOT_HDCP_DP_QSES_SSS_VERIFICATION_MISMATCH == fw_err)
				return HL_HDCP_DP_QSES_SSS_VERIFICATION_MISMATCH;
		}
	}
	return err;
}
