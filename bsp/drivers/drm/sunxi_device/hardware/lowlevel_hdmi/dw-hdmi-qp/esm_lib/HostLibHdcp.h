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

#ifndef _HOSTLIB_HDCP_H_
#define _HOSTLIB_HDCP_H_

#include "HostLib.h"
#include "host_lib_hdcp.h"
#include "HostLibHdcpError.h"
#include "tr_hdcp_hl_shared.h"

/**
 * \file
 * \ingroup HDCP_Common
 * \brief Common HDCP Structures and Functions.
 */

/**
 * \defgroup HDCPAPIDEFs HDCP Applications
 * \ingroup App_Comp
 * \brief HDCP Application Information.
 * \details
 * The HDCP Application contains the functionality for the Receiver, Transmitter, and Repeater.
 *
 * There are multiple configurations for the HDCP Applications. See the User Guide for more information.
 *
 * The HDCP Applications are configured and controlled by the port number.
 */

/**
 * \defgroup HDCP_Common HDCP Commands
 * \ingroup HDCPAPIDEFs
 * \brief Functions common to all HDCP Applications.
 * \details
 * The HDCP Command Functions include all the command functions relating to the
 * the HDCP applications.
 * @{
 */

/**
 * \brief Structure for a single Content Stream Management (CSM) Data.
 * \details
 * The _hl_csm_data_t structure contains the content ctream ID and content type for a single stream.
 */
typedef struct _hl_csm_data_t {
   uint8_t stream_id;           ///< The stream ID.
   uint8_t content_type;        ///< The content type.
} hl_csm_data_t;

/**
 * \brief Structure for Display Port Content Stream Management (CSM) data.
 * \details
 *
 * The hl_csm_info_t structure holds an array of #hl_csm_data_t which supports the maximum number of
 * streams (63 for Display Port).
 */
typedef struct _hl_csm_info_t {
   /// Array of elements containing information for each stream.
   hl_csm_data_t csmData[HL_MAX_CSM_STREAMS];
} hl_csm_info_t;

/**
 * \brief Command Function to get the HDCP port state.
 * \details
 * The HLC_HDCP_GetState function is a command function requesting the state of the port on the firmware.
 *
 * \param [in] hlInst       Pointer to the Host Library instance/session.
 * \param [in] auid         The Application ID corresponding to the port
 * \param [out] State       State information for the port.
 * \param [in] blockingData Reference to the hl_blocking_data_t information.  See \ref HL_BLOCK.
 *
 * \return
 * \copydetails HL_CMD_Error
 */
ELP_STATUS HLC_HDCP_GetState(hl_instance_t *hlInst, hl_auid auid, uint32_t *State, hl_blocking_data_t *blockingData);

/**
 * \brief Command function to get the last error.
 * \details
 * The HLC_HDCP_GetError function returns the last error on the port.
 *
 * \param [in] hlInst       Pointer to the Host Library instance/session.
 * \param [in] app_auid     The Application ID corresponding to the port
 * \param [out] ErrorCode   Pointer to internal Error code
 * \param [in] blockingData Reference to the hl_blocking_data_t information.  See \ref HL_BLOCK.
 *
 * \return
 * \copydetails HL_CMD_Error
 */
ELP_STATUS HLC_HDCP_GetError(hl_instance_t *hlInst, hl_auid app_auid, uint32_t *ErrorCode, hl_blocking_data_t *blockingData);

/**
 * @}
 */

/**
 * \defgroup HDCP_AUTH HDCP Authentication
 * \brief HDCP Authenticate Command information.
 * \ingroup HDCP_Common
 * \brief The HDCP Authentication enables the system to start or stop the authentication.
 *
 * All HDCP applications support the generic start and stop commands:\n
 * | Command | Meaning |
 * | :--- | :--- |
 * |#HL_HDCP_STOP_AUTHENTICATION | Stop the authentication.|
 * |#HL_HDCP_START_AUTHENTICATION | Start the authentication.|
 *
 * The Repeater-Receiver has the additional options:\n
 * | Option | Meaning |
 * | :--- | :--- |
 * |#HL_HDCP_START_AUTHENTICATION_WITH_REAUTH | Start authentication and set the re-auth bit in the RxStatus. Notifies when the AKE_Init message is received.|
 * |#HL_HDCP_START_AUTHENTICATION_WITH_SKE_WAIT | Start authentication with wait for host to issue #HL_HDCP_CONTINUE_AUTHENTICATION_FROM_SKE_WAIT after SKE complete. Notifies when SKE completes.|
 * |#HL_HDCP_START_AUTHENTICATION_WITH_SKE_WAIT_AND_REAUTH | Start authentication and set the re-auth bit in the RxStatus with wait for host to issue #HL_HDCP_CONTINUE_AUTHENTICATION_FROM_SKE_WAIT after SKE complete. Notifies when SKE completes.|
 * |#HL_HDCP_CONTINUE_AUTHENTICATION_FROM_SKE_WAIT | Continues authentication from a previous START SKE_WAIT command. Only valid after a previous START_WAIT command and before SKE_WAIT_TIME_OUT.|
 *
 * For a Transmitter or Repeater-Transmitter, if the downstream device is not 2.x capable, the
 * authentication command will fail.\n
 * For a Receiver or Repeater-Receiver, the start authentication indicates to the firmware to start
 * listening for the AKE_INIT message.\n
 * In all cases, the authenticate command will fail if there are no connected devices.
 *
 * @see HDCP_AUTH_CMD_OPTIONS
 * @{
 */

/** @defgroup HDCP_AUTH_CMD_OPTIONS Authentication - Options
 *  @ingroup HDCP_AUTH
 *  Authentication commands plus several options
 * @{
 */
// command functions are a bit field, essentially:
// [ x x x [ignore_lif] [wait_ske] [continue] [reauth] [start_auth] ]
#define _HL_HDCP_BITFLAG_START               0x01
#define _HL_HDCP_BITFLAG_REAUTH              0x02
#define _HL_HDCP_BITFLAG_CONTINUE            0x04
#define _HL_HDCP_BITFLAG_WAIT_SKE            0x08
#define _HL_HDCP_BITFLAG_IGNORE_LIF_INPUT    0x10

/** Stop authentication and exit the authenticated state. */
#define HL_HDCP_STOP_AUTHENTICATION                            0x00

/** Start authentication. */
#define HL_HDCP_START_AUTHENTICATION                           (_HL_HDCP_BITFLAG_START)

/**
 * Start authentication and set Reauth request in RxStatus message. */
#define HL_HDCP_START_AUTHENTICATION_WITH_REAUTH  \
		(_HL_HDCP_BITFLAG_START + _HL_HDCP_BITFLAG_REAUTH)

/** Start authentication with wait for host to issue HL_HDCP_CONTINUE_AUTHENTICATION_FROM_SKE_WAIT after SKE complete
 * AKE_INIT gpo will be asserted at SKE complete
 * @note Only valid for the Repeater-Receiver (RpRx).  */
#define HL_HDCP_START_AUTHENTICATION_WITH_SKE_WAIT \
		(_HL_HDCP_BITFLAG_START + _HL_HDCP_BITFLAG_WAIT_SKE)

/** Start authentication with wait for host to issue HL_HDCP_CONTINUE_AUTHENTICATION_FROM_SKE_WAIT after SKE complete
 * AKE_INIT gpo will be asserted at SKE complete
 * @note Only valid for the Repeater-Receiver (RpRx).  */
#define HL_HDCP_START_AUTHENTICATION_WITH_SKE_WAIT_AND_REAUTH  \
		(_HL_HDCP_BITFLAG_START + _HL_HDCP_BITFLAG_WAIT_SKE + _HL_HDCP_BITFLAG_REAUTH)

/** Continue authentication from previous START_AUTHENTICATION_WITH_SKE_WAIT
 * SKE must have completed otherwise will fail in bad state
 * @note Only valid for the Repeater-Receiver (RpRx).  */
#define HL_HDCP_CONTINUE_AUTHENTICATION_FROM_SKE_WAIT \
		(_HL_HDCP_BITFLAG_CONTINUE + _HL_HDCP_BITFLAG_WAIT_SKE)

/** @} */

/**
 * \details
 * The HLC_HDCP_Authenticate function is a command function to start or stop the authentication
 * process.
 * This command initiates the ability to start authentication. The command returns with a successful
 * result if the start process is successful. Use the #HLC_HDCPTX_Monitor or #HLC_HDCPRX_Monitor
 * command functions to determine the result of the authentication process.
 *
 * \param [in] hlInst       Pointer to the Host Library instance/session.
 * \param [in] auid         The Application ID corresponding to the port for this command
 * \param [in] flag         \ref HDCP_AUTH_CMD_OPTIONS
 * \param [in] blockingData Reference to the hl_blocking_data_t information. See \ref HL_BLOCK.
 *
 * \return
 * \copydetails HL_CMD_Error
 * <pre>   #HL_BAD_AUID                        AUID not found on the firmware.
 *    #HL_INVALID_COMMAND                 Command not valid for the AUID application type.
 * </pre>
 */
ELP_STATUS HLC_HDCP_Authenticate(hl_instance_t *hlInst, hl_auid auid, uint8_t flag, hl_blocking_data_t *blockingData);

/**
 * \defgroup HDCP_PROTOCOL HDCP Protocol
 * \ingroup HDCP_Common
 * \brief Command Functions to control the HDCP Protocol.
 * \details
 *
 * HDCP Protocol Command Functions configure the HDCP devices for one of the protocols:
 *   - Display Port (DP)
 *   - High Definition Multimedia Interface (HDMI)
 *
 * @note The #HLC_Reset function must be called prior to changing protocols.
 *
 * The following is an example to set the protocol:
 * \code
 hl_auid auid = 0;  // AUID of the device to change protocols.
 if (HLC_Reset(hlInst, auid, blockingData) == HL_SUCCESS)
 {
    return HLC_HDCP_SetProtocol(hlInst, auid, HL_HDCP_PROTOCOL_HDMI, blockingData);
 }
 * \endcode
 *
 * @note The #HLC_HDCP_SetProtocol will fail if the protocol is not supported on the firmware.
 *
 * @{
 */

/** Type for HDMI HDCP protocol. */
#define HL_HDCP_PROTOCOL_HDMI TROOT_HDCP_CFG_DEFN_HDMI_INTF
/** Type for Display Port (DP) HDCP protocol. */
#define HL_HDCP_PROTOCOL_DP   TROOT_HDCP_CFG_DEFN_DP_INTF

/**
 * \details
 * The HLC_HDCP_SetProtocol function changes the protocol functionality of the port to be of the
 * type specified.
 *
 * \param [in] hlInst       Pointer to the Host Library instance/session.
 * \param [in] auid         The Application ID corresponding to the port
 * \param [in] protocol     The HDCP protocol to set:\n
 *                          #HL_HDCP_PROTOCOL_HDMI:   HDMI\n
 *                          #HL_HDCP_PROTOCOL_DP:     Display Port
 * \param [in] blockingData Reference to the hl_blocking_data_t information.  See \ref HL_BLOCK.
 *
 * \return
 * \copydetails HL_CMD_Error
 * <pre>   #HL_BAD_AUID                        AUID not found on the firmware.
 *    #HL_INVALID_COMMAND                 Command not valid for the AUID application type.
 * </pre>
 */
ELP_STATUS HLC_HDCP_SetProtocol(hl_instance_t *hlInst, hl_auid auid, uint8_t protocol, hl_blocking_data_t *blockingData);
/**
 * @}
 */

/**
 * \defgroup HDCP_Stream_Transport HDCP Stream Transport
 * \ingroup HDCP_Common
 * \brief Functions to control the HDCP Stream Transport Types.
 *
 * The HDCP Stream Transport configures the stream transport type for the device.
 * The HDCP Stream Transport command is available for the Display Port configuration. The
 * Display Port protocol must be set before changing the stream types.
 *
 * There are 2 types of stream transports:
 *  - Single Stream Transport (SST)
 *  - Multiple Stream Transport (MST)
 *
 * The availability for MST or SST depends on the hardware configuration.
 *
 * If the hardware is configured for MST, either MST or SST types can be configured.
 *
 * If the hardware is configured for SST, only SST can be configured. The command will fail for MST.
 *
 * @note The #HLC_Reset function must be called prior to changing stream transport types.
 *
 * The following is an example to set the stream transport functionality:
 * \code
 hl_auid auid = 0;  // AUID of the device to change protocols.
 if (HLC_Reset(hlInst, auid, blockingData) == HL_SUCCESS)
 {
    if (HLC_HDCP_SetProtocol(hlInst, auid, HL_HDCP_PROTOCOL_DP, blockingData) == HL_SUCCES)
    {
       return HLC_HDCP_SetStreamTransport(hlInst, auid, HL_HDCP_ST_SST, blockingData);
    }
 }
\endcode
 *
 * @{
 */
/** Single Stream Transport (SST) mode. */
#define HL_HDCP_ST_SST 0
/** Multiple Stream Transport (MST) mode. */
#define HL_HDCP_ST_MST 1

/**
 * \details
 * The HLC_HDCP_SetStreamTransport command function is the command function to set the stream
 * transport types.
 *
 * \param [in] hlInst       Pointer to the Host Library instance/session.
 * \param [in] auid         The Application ID corresponding to the port
 * \param [in] st           Stream Transport to set:
 *                          #HL_HDCP_ST_SST     Single Stream Transport mode.
 *                          #HL_HDCP_ST_MST     Multiple Stream Transport mode.
 * \param [in] blockingData Reference to the hl_blocking_data_t information.  See \ref HL_BLOCK.
 *
 * \return
 * \copydetails HL_CMD_Error
 * <pre>   #HL_BAD_AUID                        AUID not found on the firmware.
 *    #HL_INVALID_COMMAND                 Command not valid for the AUID application type.
 * </pre>
 */
ELP_STATUS HLC_HDCP_SetStreamTransport(hl_instance_t *hlInst, uint8_t auid, uint8_t st, hl_blocking_data_t *blockingData);

/**
 * @}
 */

#endif
