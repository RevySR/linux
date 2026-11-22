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

#ifndef _HOSTLIB_SECURE_AUTH_H_
#define _HOSTLIB_SECURE_AUTH_H_

#include "HostLibTypes.h"
#include "troot_secure_auth_cmd.h"
#include "troot_secure_auth_exceptions.h"

/**
 * \file
 * \ingroup App_Comp
 * \brief Host Library Secure Authentication Functions
 */

/**
 * \defgroup HLC_Secure_Auth Host Library Secure Authentication Functions
 * \ingroup App_Comp
 * \brief Functions to operate the Secure Authentication Feature.
 * \details
 * The secure authentication protocol will verify a 2048 bit RSA signature using the public key.
 * The 2048 bit RSA protocol used to generate this signature is RSASSA-PKCS1-v1.5 defined by PKCS #1 v2.1.
 * Cryptography Standard SHA-256 is the underlying hash function.
 *
 * See \ref SecureAuthSample for example usage for the Secure Authentication functions.
 * @{
 */

/**
* \details
*  The #HLC_Secure_Auth_Init function prepares the internal state of the firmware to support the secure authentication
*  process.
*
* \param [in] hlInst       Pointer to the Host Library instance/session.
* \param [in] Index        Must be -1
* \param [in] Key          The address value for the key
* \param [in] app_id       The Application ID corresponding to the Secure Authentication Feature.  See the AUID.txt file.
* \param [in] blockingData Reference to the hl_blocking_data_t information.  See \ref HL_BLOCK.
*
* \return
* \copydetails HL_CMD_Error
*/
ELP_STATUS HLC_Secure_Auth_Init(hl_instance_t *hlInst, uint32_t Index, uint32_t Key, uint32_t app_id, hl_blocking_data_t *blockingData);

/**
* \details
* The #HLC_Secure_Auth_Load loads the data to be verified in chunks to the firmware and computes an accumulative SHA256 hash.
* The Note, the data chunks must be loaded in the same order as was used to create the original signature.
*
* \param [in] hlInst       Pointer to the Host Library instance/session.
* \param [in] DataSize     The size of the data chunk in bytes
* \param [in] Data         The address value for the data.
* \param [in] app_id       The Application ID corresponding to the Secure Authentication Feature.  See the AUID.txt file.
* \param [in] blockingData Reference to the hl_blocking_data_t information.  See \ref HL_BLOCK.
*
* \return
* \copydetails HL_CMD_Error
*/
ELP_STATUS HLC_Secure_Auth_Load(hl_instance_t *hlInst, uint32_t DataSize, uint32_t Data, uint32_t app_id, hl_blocking_data_t *blockingData);

/**
* \details
* The #HLC_Secure_Auth_Verify performs the 2048 bit RSA verify against the collected message data.
* If the date is verified correctly, the Host Library returns HL_SUCCESS.
*
* \param [in] hlInst       Pointer to the Host Library instance/session.
* \param [in] SigSize      The size of the signature in bytes
* \param [in] Sig          The address value for the signature.
* \param [in] app_id       The Application ID corresponding to the Secure Authentication Feature.  See the AUID.txt file.
* \param [in] blockingData Reference to the hl_blocking_data_t information.  See \ref HL_BLOCK.
*
* \return
* \copydetails HL_CMD_Error
*
*/
ELP_STATUS HLC_Secure_Auth_Verify(hl_instance_t *hlInst, uint32_t SigSize, uint32_t Sig, uint32_t app_id, hl_blocking_data_t *blockingData);

/**
 * @}
 */

#endif //_HOSTLIB_SECURE_AUTH_H_
