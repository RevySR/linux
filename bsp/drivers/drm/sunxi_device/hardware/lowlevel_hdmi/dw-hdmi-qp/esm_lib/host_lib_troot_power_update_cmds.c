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

#include "HostLibPowerUpdate.h"

ELP_STATUS HLC_Power_Update(hl_instance_t *hlInst,
							hl_auid auid,
							uint8_t flag,
							hl_blocking_data_t *blockingData)
{
	hl_sysinfo_entry *app;
	ELP_STATUS err;

	if (hlInst == NULL)
		return HL_NO_INSTANCE;

	if ((flag > HL_PWR_UP) || (flag == HL_PWR_NOP))
		return HL_INVALID_PARAMETERS;

	/* Search for auid. */
	app = hostlib_find_auid(hlInst, auid);
	if ((app) == NULL)
		return HL_BAD_AUID;

	err = HL_SUCCESS;
	hlInst->mb.cmd.id = HL_BASE_SYSTEM_AUID;
	hlInst->mb.cmd.event = TROOT_CMD_SYSTEM_PWR_UPDATE_REQ;
	hlInst->mb.cmd.num_req_parms = TROOT_CMD_SYSTEM_PWR_UPDATE_PARAM;
	hlInst->mb.cmd.req[0] = app->app_uid;
	hlInst->mb.cmd.req[1] = 0;

	// translate HPI cmd flags into firmware flags
	// using bitfield for scalability of this feature
	if ((flag & HL_PWR_DOWN) == HL_PWR_DOWN)
		hlInst->mb.cmd.req[1] |= TROOT_HL_CMDFLAG_PWR_DOWN;

	if ((flag & HL_PWR_UP) == HL_PWR_UP)
		hlInst->mb.cmd.req[1] |= TROOT_HL_CMDFLAG_PWR_UP;

	err = hostlib_send_command(hlInst, HL_HPI_HOST_IRQ_NOTIFY_BIT, TROOT_SYSEXCEPT_PWR_UPDATE_COMPLETE_NOTIFY,
									blockingData);
	if ((err) != HL_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err);
		if (blockingData != 0) {
			printk("Returned Exception %s [0x%x/%d/%d]", __func__,
				   HL_GET_EXFLAG(&blockingData->exStatus), HL_GET_EXAUID(&blockingData->exStatus),
				   HL_GET_EXDATA(&blockingData->exStatus));
		}
	}

	return err;
}
