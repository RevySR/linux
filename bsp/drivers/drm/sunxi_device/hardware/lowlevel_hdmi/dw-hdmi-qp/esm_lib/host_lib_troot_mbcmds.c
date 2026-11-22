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

#include "HostLib.h"

// Base tRoot MB Command Wrapper Functions
ELP_STATUS HLC_Reseed(hl_instance_t *hlInst, hl_blocking_data_t *blockingData)
{
	ELP_STATUS err;

	if (hlInst == 0)
		return HL_NO_INSTANCE;

	// If the tRoot configuration is set to AUTO RESSED, then this is an invalid command
	if ((hlInst->cfg.ccfg.ctrl_flag1 & TROOT_CONFIG_CTRLFLAG1_AUTO_RESEED_MASK) > 0)
		return HL_INVALID_COMMAND;

	err = HL_SUCCESS;
	hlInst->mb.cmd.id = HL_BASE_SYSTEM_AUID;
	hlInst->mb.cmd.event = TROOT_CMD_SYSTEM_RESEED_REQ;
	hlInst->mb.cmd.num_req_parms = 0;

	err = hostlib_send_command(hlInst, HL_HPI_HOST_IRQ_RESEED_BIT, TROOT_SYSEXCEPT_RESEED_OPERATION,
									blockingData);
	if ((err) != HL_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err);
	}

	return err;
}

ELP_STATUS HLC_Reset(hl_instance_t *hlInst, uint32_t auid,
					 hl_blocking_data_t *blockingData)
{
	ELP_STATUS err;

	if (hlInst == 0)
		return HL_NO_INSTANCE;

	err = HL_SUCCESS;
	hlInst->mb.cmd.id = HL_BASE_SYSTEM_AUID;
	hlInst->mb.cmd.event = TROOT_CMD_SYSTEM_RESET_REQ;
	hlInst->mb.cmd.num_req_parms = 1;
	hlInst->mb.cmd.req[0] = auid;

	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err);
	}

	return err;
}

ELP_STATUS HLC_IsAlive(hl_instance_t *hlInst, hl_blocking_data_t *blockingData)
{
	ELP_STATUS err;
	uint32_t value0;
	uint32_t value1;

	err = HL_SUCCESS;
	value0 = 0xbabe2fab;
	value1 = 0xcabb4dad;

	if (hlInst == 0)
		return HL_NO_INSTANCE;

	hlInst->mb.cmd.id = HL_BASE_SYSTEM_AUID;
	hlInst->mb.cmd.event = TROOT_CMD_SYSTEM_IS_ALIVE_REQ;
	hlInst->mb.cmd.num_req_parms = 2;
	hlInst->mb.cmd.req[0] = value0;
	hlInst->mb.cmd.req[1] = value1;

	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) == HL_SUCCESS) {
		if ((value0 ^ value1) != HL_GET_MB_DATA_P1(hlInst)) {
			HL_ERROR_DESCRIPTION(hlInst, HL_REQ_RESP_MISMATCH);
			err = HL_REQ_RESP_MISMATCH;
		}
	} else {
		HL_ERROR_DESCRIPTION(hlInst, err);
	}

	return err;
}

ELP_STATUS HLC_MeasureAccessLatency(hl_instance_t *hlInst, hl_blocking_data_t *blockingData,
									int32_t n_iterations, uint32_t *data)
{
	ELP_STATUS err;
	uint32_t cookie = 0;

	err = HL_SUCCESS;

	if (hlInst == 0)
		return HL_NO_INSTANCE;

	hlInst->mb.cmd.id = HL_BASE_SYSTEM_AUID;
	hlInst->mb.cmd.event = TROOT_CMD_SYSTEM_MEASURE_LATENCY_REQ;
	hlInst->mb.cmd.num_req_parms = TROOT_CMD_SYSTEM_MEASURE_LATENCY_PARAM;
	if ((n_iterations <= 0) || (n_iterations > 128))
		return HL_INVALID_PARAMETERS;
	else
		hlInst->mb.cmd.req[0] = n_iterations;

	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) == HL_SUCCESS) {
		/* Read values from Shared Mailbox Memory */
		/* Get Cookie to validated next values */
		err = hostlib_access_data_memory(hlInst, (uint8_t *)&cookie,
											  hlInst->mem_cfg.mb_memory_offset, sizeof(cookie), 0);
		if ((err) == HL_SUCCESS) {
			if (cookie != TROOT_ACCESS_LATENCY_COOKIE) {
				return HL_BAD_COOKIE;
			} else {
				/* Valid cookie found! Read measurements results */
				err = hostlib_access_data_memory(hlInst, (uint8_t *)data,
													  hlInst->mem_cfg.mb_memory_offset + sizeof(cookie), 5 * sizeof(cookie), 0);
				if ((err) == HL_SUCCESS) {
					return HL_SUCCESS;
				}
			}
		}
	}

	return err;
}

//
// Enables or disables logging.
//
ELP_STATUS HLC_LogControl(hl_instance_t *hlInst, uint32_t Cmd, uint32_t Size,
						  hl_blocking_data_t *blockingData)
{
	ELP_STATUS err;

	if (hlInst == 0)
		return HL_NO_INSTANCE;

	err = HL_SUCCESS;
	hlInst->mb.cmd.id = HL_BASE_SYSTEM_AUID;
	hlInst->mb.cmd.event = TROOT_CMD_SYSTEM_LOGGING_REQ;
	hlInst->mb.cmd.num_req_parms = TROOT_CMD_SYSTEM_LOGGING_PARAM;
	hlInst->mb.cmd.req[0] = Cmd;
	hlInst->mb.cmd.req[1] = 0; /* force to zero (for now) */

	if (Cmd) {
		hlInst->mb.cmd.num_req_parms = 2;
		hlInst->mb.cmd.req[1] = Size;
	}

	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err);
	}

	return err;
}

ELP_STATUS HLC_Suspend(hl_instance_t *hlInst, hl_blocking_data_t *blockingData)
{
	ELP_STATUS err;

	if (hlInst == 0)
		return HL_NO_INSTANCE;

	err = HL_SUCCESS;
	hlInst->mb.cmd.id = HL_BASE_SYSTEM_AUID;
	hlInst->mb.cmd.event = TROOT_CMD_SYSTEM_SUSPEND_REQ;
	hlInst->mb.cmd.num_req_parms = TROOT_CMD_SYSTEM_SUSPEND_PARAM;

	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err);
	}
	return err;
}

ELP_STATUS HLC_Resume(hl_instance_t *hlInst, hl_blocking_data_t *blockingData)
{
	ELP_STATUS err;

	if (hlInst == 0)
		return HL_NO_INSTANCE;

	err = HL_SUCCESS;
	hlInst->mb.cmd.id = HL_BASE_SYSTEM_AUID;
	hlInst->mb.cmd.event = TROOT_CMD_SYSTEM_RESUME_REQ;
	hlInst->mb.cmd.num_req_parms = TROOT_CMD_SYSTEM_RESUME_PARAM;

	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err);
	}

	return err;
}

ELP_STATUS HLC_get_device_num(hl_instance_t *hlInst, hl_blocking_data_t *blockingData)
{
	ELP_STATUS err;

	if (hlInst == 0)
		return HL_NO_INSTANCE;

	err = HL_SUCCESS;
	hlInst->mb.cmd.id = HL_BASE_SYSTEM_AUID;
	hlInst->mb.cmd.event = TROOT_CMD_SYSTEM_GET_DEVICE_NUMBER_REQ;
	hlInst->mb.cmd.num_req_parms = TROOT_CMD_SYSTEM_GET_DEVICE_NUMBER_PARAM;
	hlInst->mb.cmd.req[0] = 0;
	hlInst->mb.cmd.req[1] = 0;

	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err);
	}
	return err;
}

ELP_STATUS HLC_SystemInfo(hl_instance_t *hlInst, hl_blocking_data_t *blockingData)
{
	ELP_STATUS err;

	if (hlInst == 0)
		return HL_NO_INSTANCE;

	err = HL_SUCCESS;
	hlInst->mb.cmd.id = HL_BASE_SYSTEM_AUID;
	hlInst->mb.cmd.event = TROOT_CMD_SYSTEM_GET_INFO_REQ;
	hlInst->mb.cmd.num_req_parms = TROOT_CMD_SYSTEM_GET_INFO_PARAM;
	hlInst->mb.cmd.req[0] = HL_BASE_SYSTEM_AUID;
	hlInst->mb.cmd.req[1] = 0;

	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err);
	}
	return err;
}

//
// Internal Functions
//
ELP_STATUS hostlib_update_config_ctrl(hl_instance_t *hlInst, uint8_t enable_disable, uint32_t flag)
{
	ELP_STATUS err;

	if (hlInst == 0)
		return HL_NO_INSTANCE;

	err = HL_SUCCESS;
	hlInst->mb.cmd.id = HL_BASE_SYSTEM_AUID;
	hlInst->mb.cmd.event = TROOT_CMD_SYSTEM_UPDATE_CTRL_REQ;
	hlInst->mb.cmd.num_req_parms = TROOT_CMD_SYSTEM_UPDATE_CTRL_PARAM;
	hlInst->mb.cmd.req[0] = (uint32_t)enable_disable;
	hlInst->mb.cmd.req[1] = flag;

	err = hostlib_send_command(hlInst, 0, 0, 0);
	if ((err) != HL_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err);
	}
	return err;
}

ELP_STATUS hostlib_get_info(hl_instance_t *hlInst, uint32_t app_uid, uint32_t Info_type,
							struct _hl_blocking_data_t *blockingData)
{
	ELP_STATUS err;

	if (hlInst == 0)
		return HL_NO_INSTANCE;

	err = HL_SUCCESS;
	hlInst->mb.cmd.id = HL_BASE_SYSTEM_AUID;
	hlInst->mb.cmd.event = TROOT_CMD_SYSTEM_GET_INFO_REQ;
	hlInst->mb.cmd.num_req_parms = TROOT_CMD_SYSTEM_GET_INFO_PARAM;
	hlInst->mb.cmd.req[0] = app_uid;
	hlInst->mb.cmd.req[1] = Info_type;

	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err);
	}
	return err;
}

ELP_STATUS HLC_DynamicLoadAppCfg(hl_instance_t *hlInst, hl_blocking_data_t *blockingData)
{
	ELP_STATUS err;

	if (hlInst == 0)
		return HL_NO_INSTANCE;

	err = HL_SUCCESS;
	hlInst->mb.cmd.id = HL_BASE_SYSTEM_AUID;
	hlInst->mb.cmd.event = TROOT_CMD_SYSTEM_LOAD_DYNAMIC_CFG_REQ;
	hlInst->mb.cmd.num_req_parms = TROOT_CMD_SYSTEM_LOAD_DYNAMIC_CFG_PARAM;

	err = hostlib_send_command(hlInst, 0, 0, blockingData);
	if ((err) != HL_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err);
	}
	return err;
}
