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

#ifndef _HOSTLIB_POWER_UPDATE_H_
#define _HOSTLIB_POWER_UPDATE_H_

#include "HostLibTypes.h"
#include "host_lib_internal.h"

/**
 * \file
 * \ingroup HostLib
 * \brief Host Library Power Update Functions
 */

/**
 * \defgroup HLC_Power_Update Host LIbrary Firmware Power Update
 * \ingroup HostLib
 * \brief Functions to provide power updates to Firmware.
 * \details
 * @{
 * The Power Update sends a command to the firmware indicating the power status.
 *
 */

#define HL_PWR_NOP 0  ///< Request firmware Power Invalid Request
#define HL_PWR_DOWN 1 ///< Request firmware Power Down
#define HL_PWR_UP 2	  ///< Request firmware Power Up

/** \details
 * The #HLC_Power_Update function sends request to the firmware to process a system power update.
 *
 * This command initiates the system power update. The command returns with a successful
 * result when all troot apps have processed the power update message.
 *
 * \param [in] hlInst       Pointer to the Host Library instance/session.
 * \param [in] auid         Must be HL_BASE_SYSTEM_AUID.
 * \param [in] flag         #HL_PWR_DOWN      Power Down
 *                          #HL_PWR_UP        Power Up
 * \param [in] blockingData Reference to the hl_blocking_data_t information. See \ref HL_BLOCK.
 *
 * \return
 * \copydetails HL_CMD_Error
 */
ELP_STATUS HLC_Power_Update(hl_instance_t *hlInst,
							hl_auid auid,
							uint8_t flag,
							hl_blocking_data_t *blockingData);
/**
 * @}
 */

#endif //_HOSTLIB_POWER_UPDATE_H_
