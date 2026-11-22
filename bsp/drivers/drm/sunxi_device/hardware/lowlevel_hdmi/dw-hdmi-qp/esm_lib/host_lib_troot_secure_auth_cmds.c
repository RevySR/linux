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
#include "esm_log.h"
#include "HostLibSecureAuth.h"

ELP_STATUS HLC_Secure_Auth_Init(hl_instance_t *hlInst, uint32_t Index, uint32_t Key, uint32_t app_id, hl_blocking_data_t *blockingData)
{
	ELP_STATUS err;

	// surpress unused variables
	(void)Index;

	if (hlInst == 0)
		return HL_NO_INSTANCE;

	if (Key == 0)
		return HL_INVALID_PARAMETERS;

	err = HL_SUCCESS;
	hlInst->mb.cmd.id = app_id;
	hlInst->mb.cmd.event = TROOT_SECURE_AUTH_CMD_LOAD_KEY_REQ;
	hlInst->mb.cmd.num_req_parms = TROOT_CMD_SECURE_AUTH_LOAD_KEY_PARAM;
	hlInst->mb.cmd.req[0] = Key;

	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err);
	}

	return err;
}

ELP_STATUS HLC_Secure_Auth_Load(hl_instance_t *hlInst, uint32_t DataSize, uint32_t Data, uint32_t app_id, hl_blocking_data_t *blockingData)
{

	ELP_STATUS err;
	hl_sysinfo_entry *app;

	if (hlInst == 0)
		return HL_NO_INSTANCE;

	if ((Data == 0) || (DataSize == 0))
		return HL_INVALID_PARAMETERS;

	app = hostlib_find_auid(hlInst, app_id);
	if ((app) == NULL) {
		esm_log("AUID does not exist");
		return HL_BAD_AUID;
	}

	err = HL_SUCCESS;
	hlInst->mb.cmd.id = app_id;
	hlInst->mb.cmd.event = TROOT_SECURE_AUTH_CMD_LOAD_MSG_REQ;
	hlInst->mb.cmd.num_req_parms = TROOT_CMD_SECURE_AUTH_LOAD_MSG_PARAM;
	hlInst->mb.cmd.req[0] = DataSize;
	hlInst->mb.cmd.req[1] = Data;

	err = hostlib_send_command(hlInst, app->hpiint_map_mask, TROOT_SECURE_AUTH_SYSEXCEPT_DATA_READ, blockingData);
	if ((err) != HL_SUCCESS) {
		esm_log("HLC_Secure_Auth_Load failed [%d]", err);

		if (blockingData != HL_NONBLOCK) {
			esm_log("Returned Exception [0x%x/%d/%d]",
				   HL_GET_EXFLAG(&blockingData->exStatus), HL_GET_EXAUID(&blockingData->exStatus),
				   HL_GET_EXDATA(&blockingData->exStatus));
		}

		HL_ERROR_DESCRIPTION(hlInst, err);
	}

	return err;
}

ELP_STATUS HLC_Secure_Auth_Verify(hl_instance_t *hlInst, uint32_t SigSize, uint32_t Sig, uint32_t app_id, hl_blocking_data_t *blockingData)
{

	ELP_STATUS err;

	if (hlInst == 0)
		return HL_NO_INSTANCE;

	if ((Sig == 0) || (SigSize == 0))
		return HL_INVALID_PARAMETERS;

	err = HL_SUCCESS;
	hlInst->mb.cmd.id = app_id;
	hlInst->mb.cmd.event = TROOT_SECURE_AUTH_CMD_VERIFY_MSG_REQ;
	hlInst->mb.cmd.num_req_parms = TROOT_CMD_SECURE_AUTH_VERIFY_MSG_PARAM;
	hlInst->mb.cmd.req[0] = SigSize;
	hlInst->mb.cmd.req[1] = Sig;

	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err);
	}

	return err;
}
