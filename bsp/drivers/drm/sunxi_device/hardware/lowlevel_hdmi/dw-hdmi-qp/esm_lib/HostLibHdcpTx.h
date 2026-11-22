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

#ifndef _HOSTLIB_HDCPTX_H_
#define _HOSTLIB_HDCPTX_H_

#include "HostLib.h"

/**
 * \file HostLibHdcpTx.h
 * \ingroup HDCP_TX_CMD HDCP_RxConverter
 */

/**
 * \defgroup HDCP_TX_CMD HDCP Tx and RpTx
 * \ingroup HDCP_Common
 * \brief Firmware Command functions for the Transmitter (Tx) and Repeater-Transmitter (RpTx).
 * @{
 */

/**
 * \details
 * The HLC_HDCPTX_LoadSRM command function loads the System Renewability Message (SRM) data to the
 * system.
 *
 * This command function will fail with #HL_FAILED_INVALID_EXCEPTION_VAL for the following scenarios:
 * - NO SRM is configured ([SRM_VERSION] == 65535).
 * - Transmitter is not in the reset or authenticate stop state.
 * - Transmitter is not configured or operating.
 * - Invalid SRM version is detected.
 * - SRM version is too old.
 *
 * Configuration parameter in <I>troot_hdcpmgr.cfg</I> for SRM version:\n
 * <pre><b>[SRM_VERSION]</b>   SRM version (65535 for NO SRM)
 * </pre>
 *
 * Example reset to update the SRM data:
 * \code
 hl_auid auid = 0;  // AUID of the transmitter to update the SRM.
 if (HLC_Reset(hlInst, auid, blockingData) == HL_SUCCESS)
 {
	return HLC_HDCPTX_LoadSRM(hlInst, srmData, srmSize, blockingData);
 }
 * \endcode
 *
 * \param [in] hlInst       Pointer to the host library instance
 * \param [in] srmData      Pointer to the SRM buffer
 * \param [in] srmSize      Size of the SRM buffer, to a maximum size of 5K
 * \param [in] blockingData Reference to the hl_blocking_data_t information. See \ref HL_BLOCK.
 *
 * \return
 * \copydetails HL_CMD_Error
 * <pre>   #HL_BAD_AUID                        AUID not found on the firmware.
 *  #HL_INVALID_COMMAND                 Port is not a Tx or RpTx.
 * </pre>
 */
ELP_STATUS HLC_HDCPTX_LoadSRM(hl_instance_t *hlInst, uint8_t *srmData, uint32_t srmSize,
							  hl_blocking_data_t *blockingData);

/**
 * \details
 * The HLC_HDCPTX_Monitor monitors the firmware for Transmitter or Repeater-Transmitter notifications.
 *
 * It is used to monitor the authentication process and identify errors occuring on the Tx or RpTx.\n
 * There are different types of responses identified from this monitor process:\n
 * <b>[Success]</b> Successful Authentication with an upstream device.\n
 * <b>[Notify]</b>  Identifies an event occured on the firmware.
 *                  These events are informational to allow additional operations to occur base on
 *                  these events.\n
 * <b>[Error]</b>   An error was detected by the host library.\n
 *
 * \param [in] hlInst       Pointer to the Host Library instance.
 * \param [in] auid         The Application ID corresponding to the Tx or Rp-Tx port.
 * \param [in] timeout      Timeout checking if a new exception has been generated.
 * \param [in] blockingData Reference to the hl_blocking_data_t information. See \ref HL_BLOCK.
 *
 * \return
 * <pre>    #HL_HDCP_NOTIFY_COMPLETED            <b>[Success]</b> Authentication completed successfully.
 *     #HL_COMMAND_TIMEOUT                  <b>[Notify]</b>  Polling function timedout. No exception
 *                                                           generated.
 *     #HL_HDCP_WAITING_FOR_CSM_COMMAND     <b>[Notify]</b>  Waiting for CSM command. Call
 *                                                           #HLC_HDCPTX_LoadCSM to set CSM to complete
 *                                                           authentication.
 *     #HL_HDCP_RECEIVER_ID_LIST_UPDATED    <b>[Notify]</b>  Notification the Tx recieved the Receiver Id List.
 *     #HL_NO_INSTANCE                      <b>[Error]</b>   Host Library session not initialized
 *                                                           correctly (hInst = 0).
 *     #HL_BAD_AUID                         <b>[Error]</b>   AUID does not exist in the firmware.
 *     #HL_HDCP_NOTIFY_COMPLETED_W_ERRORS   <b>[Error]</b>   Authentication completed with errors.
 *     #HL_HDCP_LINK_INTEGRITY_DETECTED     <b>[Error]</b>   Link integrity detected.
 *     #HL_TROOT_HDCP_SYSEXCEPT_HPD_LOW     <b>[Error]</b>   Host Port Proceed when low.
 *     #HL_EXCEPTION_TYPE_FAILED            <b>[Error]</b>   Unknown error. Review #HL_GET_EXFLAG,
 *                                                           #HL_GET_EXAUID, #HL_GET_EXTYPE, and
 *                                                           #HL_GET_EXDATA.
 *     #HL_HDCP_TX_LVC_EXPIRED              <b>[Error]</b>   Low Value Content timer expired.
 *     #HL_HDCP_TX_CAPABILITY_TIMER_EXPIRED <b>[Error]</b>   Capability timer expired.
 *     #HL_FAILED                           <b>[Error]</b>   Unable to retrieve the exeception table
 *                                                           from the firmware.
 * </pre>
 */
ELP_STATUS HLC_HDCPTX_Monitor(hl_instance_t *hlInst, hl_auid auid, uint16_t timeout,
							  hl_blocking_data_t *blockingData);
/**
 * @}
 */

/**
 * \defgroup HDCP_TX_PAIRING HDCP Tx Pairing
 * \ingroup HDCP_TX_CMD
 * \brief Functions for the Pairing Feature.
 * \details
 *
 * The Transmitter Pairing Command Functions controls the pairing information on the firmware.
 *
 * Configuration parameter in <I>troot_hdcpmgr.cfg</I> for pairing:
 * - <b>[PAIRING_ENABLED]</b>
 *      - Enable or disable pairing on initialization.
 * - <b>[MAX_PAIRING_DEVICES]</b>
 *      - Number of paired devices to save.
 *
 * @{
 */

/** Create pairing data file, keep existing pairing data. */
#define HL_ENABLE_PAIRING_NO_WIPE_DATA 0
/** Create pairing data file, delete previous pairing data. */
#define HL_ENABLE_PAIRING_WIPE_DATA 1

/**
 * \details
 * The HLC_HDCPTX_EnablePairing function enables or disables the pairing feature on the Tx port.
 *
 * This command function will fail if the Tx is in the process of authenticating.
 * It is recommended to change the pairing after initialization or after a reset of the Tx port.
 *
 * \param [in] hlInst       A pointer to the host library instance
 * \param [in] OnOff        1:Enable \n
 *                          0:Disable
 * \param [in] ctrl_flag    #HL_ENABLE_PAIRING_NO_WIPE_DATA   Do not clear pairing data
 *                          #HL_ENABLE_PAIRING_WIPE_DATA      Clear the pairing data stored in memory
 * \param [in] blockingData Reference to the hl_blocking_data_t information. See \ref HL_BLOCK.
 *
 * \return
 * \copydetails HL_CMD_Error
 * <pre>   #HL_INVALID_COMMAND                 Port is not a Tx or RpTx.
 * </pre>
 *
 */
ELP_STATUS HLC_HDCPTX_EnablePairing(hl_instance_t *hlInst, uint8_t OnOff, uint32_t ctrl_flag,
									hl_blocking_data_t *blockingData);

/**
 * \details
 * The HLC_HDCPTX_LoadPairing function loads pairing data to the external memory.
 *
 * It is recommended to load the pairing after initialization or after a reset of the Tx port.
 * Loading the pairing during authentication will cause errors during the authentication process.
 *
 * The pairing data is encrypted with the firmware unique device key for device data protection.\n
 * Only data retrieved by the #HLC_HDCPTX_SavePairing function should be loaded to the firmware.\n
 * Bad data will result in a decryption error and it will cause errors during the authentication process.
 *
 * \param [in] hlInst     A pointer to the host library instance
 * \param [in] PairData   Pointer to previously stored pairing data, or NULL to start new.
 * \param [in] BufferSize Size of the pairing databuffer.
 *
 * \return
 * <pre>   #HL_SUCCESS                     Operation succeeded.
 *    #HL_NO_INSTANCE                 Host Library Session not available (hlInst=0).
 *    #HL_INVALID_PARAMETERS          Invalid parameter(s) supplied.
 *    #HL_FAILED_TO_PARSE_CONFIG_DATA Failed to load configuration data.
 *    #HL_GET_CONFIGURATION_FAILED    Failed to process configuration data.
 *    #HL_DRIVER_DATA_READ_FAILED     Failed to read data from memory
 *    #HL_DRIVER_DATA_SET_FAILED      Failed to initialize memory
 *    #HL_DRIVER_DATA_WRITE_FAILED    Failed to write data to memory
 * </pre>
 */
ELP_STATUS HLC_HDCPTX_LoadPairing(hl_instance_t *hlInst, uint8_t *PairData, uint32_t BufferSize);

/**
 * \details
 * The HLC_HDCPTX_SavePairing command copies the pairing data to a buffer.
 *
 * This command will fail if pairing is disabled (error code: #HL_BAD_COOKIE).
 *
 * It is recommended to save the pairing data after the authentication is successful.
 * Copying the data during authentication may result in bad data.
 *
 * \param [in] hlInst     Pointer to the host library instance
 * \param [in] PairData   Pointer to a buffer to store the pairing data
 * \param [in] BufferSize Pointer to the buffer size in bytes. This function updates the buffer size
 *                        value with the size of the paired data copied to the buffer.
 *
 * \return
 * <pre>    #HL_SUCCESS                     Operation succeeded.
 *    #HL_NO_INSTANCE                 Host Library Session not available (hlInst=0).
 *    #HL_INVALID_PARAMETERS          Invalid parameter(s) supplied.
 *    #HL_BUFFER_TOO_SMALL            The pairing data is larger than the supplied buffer size.
 *    #HL_BAD_COOKIE                  Memory location invalid for pairing.
 *    #HL_FAILED_TO_PARSE_CONFIG_DATA Failed to parse configuration data.
 *    #HL_DRIVER_DATA_READ_FAILED     Failed to read data memory.
 * </pre>
 */
ELP_STATUS HLC_HDCPTX_SavePairing(hl_instance_t *hlInst, uint8_t *PairData, uint32_t *BufferSize);

/**
 * @}
 */

/**
 * \defgroup HDCP_TX_CAPABILITY HDCP Tx Capability and HDCP 1.x Tx Converter
 * \ingroup HDCP_TX_CMD
 * \brief Command functions for Capability and HDCP 1.x Tx Converter control.
 *
 * The HDCP Tx Capability and HDCP 1.x Tx Converter section explains the capability process
 * and the process required for communication with HDCP 1.x downstream devices.\n
 * To communicate with HDCP 1.x upstream devices, see \ref HDCP_RxConverter.
 *
 * HDCP 1.x Tx Converter with Downstream Devices
 * ---------------------------------------------
 * The Transmitter or Repeater-Transmitters communicate with 2.x HDCP downstream devices.\n
 * To determine if the downstream device is 2.x, your system must initiate the capability
 * check by calling the #HLC_HDCPTX_SetCapability function.
 *
 * If the #HLC_HDCPTX_SetCapability function is successful, the downstream device is
 * HDCP 2.x capable and your system can initiate the authentication by calling the \ref HDCP_AUTH.
 *
 * If the #HLC_HDCPTX_SetCapability function fails, the downstream device is probably HDCP 1.x
 * capable.  Your system will need to execute the authentication process with a HDCP 1.x downstream
 * devices.
 *
 * For the Repeater, the Repeater-Receiver (RpRx) requires the downstream receiver ID list to communicate
 * with upstream HDCP 2.x devices. The external converter functionality allows the HDCP 1.x Receiver
 * ID list to be populated into the Repeater-Transmitter (RpTx) for upstream propagation.
 *
 * @note The HDCP 1.x receiver ID list has a maximum of 128 devices whereas the HDCP 2.x has a maximum
 * of 32 devices.\n
 * Your implementation is required to determine the Receiver ID list information to be populated for
 * a HDCP 1.x Tx External Converter.\n
 * The #HLC_HDCPTX_AssembleTopology will indicate exceeded topology if the number of devices is greater
 * than 32 or if the depth is greater than 4.\n
 * A topology with exceeded values will cause the RpRx to fail authentication with the upstream Transmiter.
 *
 * The Repeater-Transmitter (RpTx) can operate as a HDCP 2.x authentication device or an HDCP 1.x
 * external converter.\n
 * It can not operate both at the same time.
 *
 * The process for the external converter is as follows:
 * 1. Determine capability using the #HLC_HDCPTX_SetCapability function.
 * 2. If HDCP 1.x device, get downstream information.
 * 3. Set the external capability using #HLC_HDCPTX_SetExternalDeviceCapable function.
 * 4. Assemble the topology information using #HLC_HDCPTX_AssembleTopology function.
 * 5. Sign the topology information for integrity.
 * 6. Load the topology information using the #HLC_HDCPTX_LoadTopology function.
 * 7. Notify firmware topology is available using the #HLC_HDCPTX_ExternalReceiverIdListState function.
 *
 * Steps 2-7 can be executed at anytime. If Receiver Id list update is missed during the RpRx
 * authentication process, the RpRx will send an updated Receiver Id list to the upstream device when
 * it detects the update.
 *
 * The following is example code for the External Converter process.
 * \code
 hl_auid  auid = 0;        \\ port number of the transmitter device
 uint32_t topo_prefix = 0; \\ topology prefix used the external converter process
 uint8_t device_count = 0;
 uint8_t depth        = 0;
 uint8_t rx_list[155];     \\ 155 = HDCP_DEVICE_ID_SIZE (5) * HDCP_MAX_DEVICE_COUNT (31)
 uint8_t topo_data[167];   \\ 167 = HDCP_DEVICE_ID_SIZE (5) * HDCP_MAX_DEVICE_COUNT (31) +
						   \\ Receiver ID List Header Size (12)
 uint32_t topo_size  = 0;
 if (HLC_HDCPTX_SetCapability(hlInst, auid, blockingData) != HL_SUCCESS)
 {
	< Authenticate HDCP 1.x process and confirm HDCP 1.x downstream device >

	< Get Receiver ID list - store information into rx_list >
	< device_count = downstream device count >
	< depth = downstream device depth >

	// If HDCP 1.x downstream device, set transmitter to HDCP 1.x
	if (HLC_HDCPTX_SetExternalDeviceCapable(hlInst, auid, TROOT_HDCP_DS_CAP_1_X, &topo_prefix,
											blockingData) != HL_SUCCESS)
	{
	   return ERROR;
	}

	// Assemble the topology for the firmware.
	if (HLC_HDCPTX_AssembleTopology(hlInst, device_count, depth, rx_list, topo_prefix, topo_data,
									&topo_size) != HL_SUCCESS)
	{
	   return ERROR;
	}

	< sign the topo_data with hmac sha256 using configuration integrity key - [EXTERN_TOPO_INTEGRITY_KEY] >

	// Load the topology information for the firmware.
	if (HLC_HDCPTX_LoadTopology(hlInst, auid, topo_data, topo_size) != HL_SUCCESS)
	{
	   return ERROR;
	}

	// Notify firmware topology information is available.
	if (HLC_HDCPTX_ExternalReceiverIdListState(hlInst, auid, TROOT_HDCP_TX_RXIDLIST_VALID,
											   blockingData) != HL_SUCCESS)
	{
	   return ERROR;
	}
 }
 else
 {
	// Authenticate process.....
	// HLC_HDCP_Authenticate(hlInst, auid, HL_HDCP_START_AUTHENTICATION, blockingData)
 }
 * \endcode
 *
 * To disable the integrity check for the topology information, modify the configuration parameters
 * in the <I>troot_hdcpmgr.cfg</I> file.
 *
 * Configuration parameters for the topology integrity check:\n
 * <b>[EXTERN_TOPO_INTEGRITY]</b>      - Enable (1) / disable (0) the topology integrity.\n
 * <b>[EXTERN_TOPO_INTEGRITY_KEY]</b>  - Topology integrity key used for signing the topology.
 * \defgroup HDCP_External_2 HDCP Tx External 2.3
 * @ingroup HDCP_TX_CMD
 * \brief Command functions for External HDCP 2.3 Tx control.
 * HDCP 2.3 External Tx with Downstream Devices
 * ---------------------------------------------
 * The system supports repeater mode with external ports. The external ports must be mapped in
 * the configuration as Virtual Tx ports and it will have an AUID, just as a normal port would.
 * When working with one of the Virtual Tx ports, the system accepts any capable devide is treated as HDCP2.3 device.
 *
 * The repeater mode with external ports still requires downstream topology information to propagate upstream.
 * Your implementation must set this topology information for repeater to use.
 *
 * To set external 2.3 capability with Virtual Tx Ports, the process is as follows:
 * 1. Set the external capability using #HLC_HDCPTX_SetExternalDeviceCapable function.
 * 2. Assemble the topology information using #HLC_HDCPTX_AssembleTopology function.
 * 3. Load the topology information using the #HLC_HDCPTX_LoadTopology Function.
 * 4. Notify firmware topology is available using the #HLC_HDCPTX_ExternalReceiverIdListState function.
 *
 * The following is example code for the External HDCP 2.3 Tx device.
 *
 * \code
 hl_auid  auid = 0;        \\ port number of the virtual transmitter device
 uint32_t topo_prefix = 0; \\ topology prefix used by external transmitter process
 uint8_t device_count = 0;
 uint8_t depth        = 0;
 uint8_t rx_list[155];     \\ 155 = HDCP_DEVICE_ID_SIZE (5) * HDCP_MAX_DEVICE_COUNT (31)
 uint8_t topo_data[167];   \\ 167 = HDCP_DEVICE_ID_SIZE (5) * HDCP_MAX_DEVICE_COUNT (31) +
						   \\ Receiver ID List Header Size (12)
 uint32_t topo_size  = 0;
 uint8_t hdcp1_device_downstream = 0; //HDCP 1.x device flag. Set to one if an HDCP 1.x device should be present in the topology information.
 uint8_t hdcp2_0_repeater_downstream = 0; //HDCP 2.0 device flag. Set to one if an HDCP 2.0 device should be present in the topology information.

	// If HDCP 2.2 of higher downstream device, set downstream capability to HDCP 2.3
	if (HLC_HDCPTX_SetExternalDeviceCapable(hlInst, auid, TROOT_HDCP_DS_CAP_2_3, &topo_prefix,
											blockingData) != HL_SUCCESS)
	{
	   return ERROR;
	}

	// Assemble the topology for the firmware.
	if (HLC_HDCP_AssembleTopology(hlInst, device_count, depth, rx_list, topo_prefix, topo_data,
								   &topo_size, hdcp1_device_downstream, hdcp2_0_repeater_downstream) != HL_SUCCESS)
	{
	   return ERROR;
	}

	// Load the topology information for the firmware.
	if (HLC_HDCPTX_LoadTopology(hlInst, auid, topo_data, topo_size) != HL_SUCCESS)
	{
	   return ERROR;
	}

	// Notify firmware topology information is available.
	if (HLC_HDCPTX_ExternalReceiverIdListState(hlInst, auid, TROOT_HDCP_TX_RXIDLIST_VALID,
											   blockingData) != HL_SUCCESS)
	{
	   return ERROR;
	}
 }

 * \endcode
 */

/**
 * The supported Tx external capability values.
 * \ingroup HDCP_TX_CMD
 * @{
 * \deprecated deprecated in favor of TROOT_HDCP_DS_CAP_1_X
 * */
#define TROOT_HDCP_TX_EXTCAP_1_X 1
/**
 * @}
 * \ingroup HDCP_TX_CMD
 * @{
 */
#define TROOT_HDCP_DS_CAP_2_3 2
#define TROOT_HDCP_DS_CAP_1_X 3
/** @}
 * Type for valid Receiver ID list available */
#define TROOT_HDCP_TX_RXIDLIST_VALID 1

/**
 * \details
 * \ingroup HDCP_TX_CAPABILITY
 * @{
 * The HLC_HDCPTX_SetCapability command function initiates the HDCP capability check with the
 * downstream device.
 *
 * If this function returns #HL_SUCCESS, the downstream device is HDCP 2.x capable.\n
 * If capable and the port is configured to HDMI, low value content is permitted to pass for a
 * configurable amount of time.
 * @see \ref HDCP_TX_HDMI_Content for more information on content.
 *
 * This function will fail in the following scenarios:
 * - Downstream device is not HDCP 2.x capable.
 * - GPIO connected input for the port is deasserted.
 *
 * \param [in] hlInst       Pointer to the Host Library instance/session.
 * \param [in] auid         The Application ID corresponding to the Tx or Rp-Tx port.
 * \param [in] blockingData Reference to the hl_blocking_data_t information.  See \ref HL_BLOCK.
 *
 * \return
 * \copydetails HL_CMD_Error
 * <pre>   #HL_BAD_AUID                        AUID not found on the firmware.
 *    #HL_INVALID_COMMAND                 Port is not a Tx or RpTx.
 * </pre>
 * @}
 */
ELP_STATUS HLC_HDCPTX_SetCapability(hl_instance_t *hlInst, hl_auid auid, hl_blocking_data_t *blockingData);

/**
 * \details
 * \ingroup HDCP_TX_CMD
 * @{
 * The HLC_HDCPTX_SetExternalDeviceCapable function sets to port to HDCP 1.x capable.
 *
 * @note This function is only valid for a Repeater-Transmitter (RpTx).
 *
 * This function will fail if the port is connected to a HDCP 2.x downstream capable device.
 *
 * \param [in] hlInst          Pointer to the Host Library instance/session.
 * \param [in] auid            The Application ID corresponding to the Tx or Rp-Tx port.
 * \param [in] capability      0: Not capable, 1: HDCP 1.x capable, 2: HDCP 2.2 capable or higher
 * \param [out] topo_prefix    4 byte prefix used to assemble the topology list specific to this port.
 * \param [in] blockingData    Reference to the hl_blocking_data_t information.  See \ref HL_BLOCK.
 *
 * \return
 * \copydetails HL_CMD_Error
 * <pre>   #HL_BAD_AUID                        AUID not found on the firmware.
 *    #HL_INVALID_COMMAND                 Port is not a Tx or RpTx.
 * </pre>
 */
ELP_STATUS HLC_HDCPTX_SetExternalDeviceCapable(hl_instance_t *hlInst, uint8_t auid,
											   uint8_t capability, uint32_t *topo_prefix,
											   hl_blocking_data_t *blockingData);

/**
 * \details
 * \ingroup HDCP_TX_CMD
 * \deprecated HLC_HDCP_AssembleTopology should be used instead.
 *
 * The HLC_HDCPTX_AssembleTopology function assembles the topology data for the Tx or RpTx.
 *
 * \param [in] hlInst                       Pointer to the Host Library instance/session.
 * \param [in] device_count                 Number of downstream devices including this node (max 32).
 * \param [in] depth                        The depth count based on the definition of HDCP 2.3
 * \param [in] rx_list                      Array of device ids including this node.
 * \param [in] topo_prefix                  Value returned from #HLC_HDCPTX_SetExternalDeviceCapable API.
 * \param [in] topo_data                    Pointer to buffer for assembled data. Must be TROOT_HDCP_TOPO_TOTAL_SIZE bytes.
 * \param [in] topo_size                    Pointer to size of buffer (In:TROOT_HDCP_TOPO_TOTAL_SIZE, Out:assembled size)
 * \return
 * <pre>   #HL_SUCCESS          Operation succeeded.
 *    #HL_NO_INSTANCE           Host Library Session not available (hlInst=0).
 *    #HL_INVALID_PARAMETERS    Invalid parameters supplied.
 * </pre>
 */
ELP_STATUS HLC_HDCPTX_AssembleTopology(hl_instance_t *hlInst, uint8_t device_count, uint8_t depth,
									   uint8_t *rx_list, uint32_t topo_prefix, uint8_t *topo_data,
									   uint32_t *topo_size);

/**
 * \details
 * \ingroup HDCP_TX_CMD
 *
 * The HLC_HDCP_AssembleTopology function assembles the topology data for the Tx or RpTx.
 * The HLC_HDCP_AssembleTopology provides the same functionallity as the HLC_HDCPTX_AssembleTopology function, but adds two additional parameters.
 *
 * \param [in] hlInst                       Pointer to the Host Library instance/session.
 * \param [in] device_count                 Number of downstream devices including this node (max 32).
 * \param [in] depth                        The depth count based on the definition of HDCP 2.3
 * \param [in] rx_list                      Array of device ids including this node.
 * \param [in] topo_prefix                  Value returned from #HLC_HDCPTX_SetExternalDeviceCapable API.
 * \param [out] topo_data                   Pointer to buffer for assembled data. Must be TROOT_HDCP_TOPO_TOTAL_SIZE bytes.
 * \param [in] topo_size                    Pointer to size of buffer (In:TROOT_HDCP_TOPO_TOTAL_SIZE, Out:assembled size)
 * \param [in] hdcp_ds_device_type          HDCP downstream device flag.
 *                                           - Set to #HDCP_DS_DEVICE_TYPE_1_X if an HDCP 1.x device should be present in the topology information.
 *                                           - Set to #HDCP_DS_DEVICE_TYPE_2_0 if an HDCP 2.0 device should be present in the topology information.
 *                                           - Set to #HDCP_DS_DEVICE_TYPE_1_X_2_0 if an HDCP 1.x AND an HDCP 2.0 device should be present in the topology information.
 *                                           - Set to zero if there are no legacy devices downstream. (only HDCP 2.2 devices or higher)
 * \return
 * <pre>   #HL_SUCCESS               Operation succeeded.
 *    #HL_NO_INSTANCE           Host Library Session not available (hlInst=0).
 *    #HL_INVALID_PARAMETERS    Invalid parameters supplied.
 * </pre>
 */
#define HDCP_DS_DEVICE_TYPE_1_X 1
#define HDCP_DS_DEVICE_TYPE_2_0 2
#define HDCP_DS_DEVICE_TYPE_1_X_2_0 3
ELP_STATUS HLC_HDCP_AssembleTopology(hl_instance_t *hlInst, uint8_t device_count, uint8_t depth,
									 uint8_t *rx_list, uint32_t topo_prefix, uint8_t *topo_data,
									 uint32_t *topo_size, uint8_t hdcp_ds_device_type);

/**
 * \details
 * The HLC_HDCPTX_LoadTopology loads the topology data assembled using the #HLC_HDCPTX_AssembleTopology.\n
 * This data includes a signature created by your process if integrity is enabled for external topologies.
 *
 * See \ref HDCP_TX_CAPABILITY for more information.
 *
 * \param [in] hlInst      Pointer to the Host Library instance/session.
 * \param [in] auid        The Application ID corresponding to the Tx or Rp-Tx port.
 * \param [in] topo_data   Pointer to previously saved topology data.
 * \param [in] topo_size   Size of the topology data to be copied.
 *
 * \return
 * <pre>    #HL_SUCCESS                       Operation succeeded.
 *     #HL_NO_INSTANCE                   Host Library Session not available (hlInst=0).
 *     #HL_INVALID_PARAMETERS            Invalid parameters supplied.
 *     #HL_FAILED                        Failed to load configuration data
 *     #HL_ERROR_NOT_FOUND               Failed to find auid entry in database.
 *     #HL_BAD_COOKIE                    External data memory corrupted or invalid.
 *     #HL_FAILED_TO_PARSE_CONFIG_DATA   Failed to parse the configuration data.
 *     #HL_DRIVER_DATA_READ_FAILED       Failed to read data entry.  Check \ref HL_Driver.
 *     #HL_DRIVER_DATA_SET_FAILED        Failed to set data entry.  Check \ref HL_Driver.
 *     #HL_DRIVER_DATA_WRITE_FAILED      Failed to write data entry.  Check \ref HL_Driver.
 * </pre>
 */
ELP_STATUS HLC_HDCPTX_LoadTopology(hl_instance_t *hlInst, uint8_t auid, uint8_t *topo_data,
								   uint32_t topo_size);

/**
 * \details
 * The HLC_HDCPTX_ExternalReceiverIdListState notifies the firmware the topology is loaded for
 * downstream HDCP 1.x devices.  This function should be called after the #HLC_HDCPTX_LoadTopology.
 *
 * \param [in] hlInst       Pointer to the Host Library instance/session.
 * \param [in] auid         The Application ID corresponding to the Tx or Rp-Tx port.
 * \param [in] state        The validity state of the receiver ID list of an external device.
 * \param [in] blockingData Reference to the hl_blocking_data_t information.  See \ref HL_BLOCK.
 *
 * \return
 * \copydetails HL_CMD_Error
 * <pre>   #HL_BAD_AUID                        AUID not found on the firmware.
 *    #HL_INVALID_COMMAND                 Port is not a Tx or RpTx.
 * </pre>
 */
ELP_STATUS HLC_HDCPTX_ExternalReceiverIdListState(hl_instance_t *hlInst, uint8_t auid,
												  uint8_t state, hl_blocking_data_t *blockingData);
/**
 * @}
 */

/**
 * \addtogroup HDCP_TX_CONTENT_TYPE
 * @{
 */

/**
 * \brief Structure for the Receiver Id list data.
 * \details
 * The hl_rxinfo_t structure contains the Receiver ID list information.
 */
typedef struct _hl_rxinfo_t {
	uint8_t depth;				   ///< Depth in the topology.
	uint8_t device_count;		   ///< Number of devices in the topology.
	uint8_t max_devices_exceeded;  ///< Maximum devices exceeded in the topology.
	uint8_t max_depth_exceeded;	   ///< Maximum depth exceeded in the topology.
	uint8_t downstream_2x_devices; ///< Downstream 2.0 device in the topology.
	uint8_t downstream_1x_devices; ///< Downstream 1.x device in the topology
} hl_rxinfo_t;

/**
 * \details
 * The HLC_HDCPTX_GetTopology retrieves the topology data and copies the information to a
 * data structure.
 *
 * \param [in] hlInst     Pointer to the Host Library instance/session.
 * \param [in] auid       The Application ID corresponding to the Tx or Rp-Tx port.
 * \param [out] rxData    Pointer to a buffer to store the receiver Id information.
 * \param [out] rxSize    Pointer to the buffer size in bytes. This function updates the buffer size
 *                        value with the size of the receiver ID information copied to the buffer.
 * \param [out] rxinfo    Pointer to hl_rxinfo_t structure to populate the topology information.
 *
 * \return
 * <pre>   #HL_SUCCESS                      Operation succeeded.
 *    #HL_INVALID_PARAMETERS           Invalid parameter(s) supplied.
 *    #HL_BAD_AUID                     AUID not found on the firmware.
 *    #HL_FAILED                       Failed to load configuration data
 *    #HL_ERROR_NOT_FOUND              Failed to find auid entry in database.
 *    #HL_BAD_COOKIE                   External data memory corrupted or invalid.
 *    #HL_FAILED_TO_PARSE_CONFIG_DATA  Failed to parse the configuration data.
 *    #HL_DRIVER_DATA_READ_FAILED      Failed to read data entry.  Check \ref HL_Driver.
 *    #HL_INVALID_MEM_DATA             rxSize is too small for the list of receiver Ids.
 * </pre>
 */
ELP_STATUS HLC_HDCPTX_GetTopology(hl_instance_t *hlInst, hl_auid auid, uint8_t *rxData,
								  uint32_t *rxSize, hl_rxinfo_t *rxinfo);
/**
 * @}
 * @}
 */

/**
 * \defgroup HDCP_TX_CONTENT_TYPE HDCP Tx Content Stream
 * \ingroup HDCP_TX_CMD
 * \brief Command Functions for Content Stream control.
 *
 * \details
 *
 * The HDCP Tx Content Stream Command Functions defines the commands to retrieve the Receiver Id topology and load
 * content stream information to the Transmitter for content stream management.
 *
 * The following are valid content type values:
 *  - 0
 *  - 1
 *
 *  @note All other values for content type will be ignored.
 *
 *  For the DP protocol, up to 64 streams can be configured.\n
 *  For the HDMI protocol, only 1 stream can be configured.
 *
 *  Example code to retrieve the Topology and load new CSM information.
 *  \code
	// Get the Topology Information to determine if the CSM needs to be updated.
	error = HLC_HDCPTX_GetTopology(hl_inst, auid, rxIdList, &rxSize, &rxInfo);
	if (error != HL_SUCCESS)
	{
	   return EXIT_FAILURE;
	}

	// Parse the Receiver ID List Information and send appropriate CSM data to the downstream device.

	// Populate new csm data
	csm.csmData[0].stream_id = 0;
	csm.csmData[0].content_type = 0;

	// Load new CSM data to the transmitter.
	error = HLC_HDCPTX_LoadCSM(hl_inst, auid, &csm, 1, blockingData);
	if (error != HL_SUCCESS)
	{
	   return EXIT_FAILURE;
	}
 * \endcode
 *  @{
 */
/** Define for 0 content type.  */
#define HL_TX_CONTENT_TYPE_0 0

/**
 * Define for 1 content type.
 * @warning HDCP 1.x does not support content type 1.
 */
#define HL_TX_CONTENT_TYPE_1 1

/**
 * \details
 * The HLC_HDCPTX_LoadCSM command function loads the content stream management (CSM) data to external
 * memory and notifies the firmware the CSM information is valid for the authentication operation.
 *
 * This command can be called as follows:
 * 1. Prior to authentication start.
 * 2. During authentication when the #HL_HDCP_WAITING_FOR_CSM_COMMAND is received.
 * 3. After a successful authentication.
 *
 * During authentication with a downstream repeater and if a CSM has not already been provided,
 * the firmware will notify the host library with a #HL_HDCP_WAITING_FOR_CSM_COMMAND message.\n
 * If the #HLC_HDCPTX_LoadCSM is not executed within the [LOADCSM_TIMEOUT] time, the firmware will fail
 * authentication.
 *
 * Configuration parameter for waiting for the CSM information:
 * <b>[LOADCSM_TIMEOUT]</b>  - time to wait for a CSM update message.
 *
 * If the command is received after a successful authentication, the system will update the downstream
 * repeater if the CSM is updated.
 *
 * \param [in] hlInst       Pointer to the Host Library instance/session.
 * \param [in] auid         The Application ID corresponding to the Tx or Rp-Tx port.
 * \param [in] buf          CSM Info data pointer to hl_csm_info_t.
 * \param [in] numStreams   Number of streams.
 * \param [in] blockingData Reference to the hl_blocking_data_t information.  See \ref HL_BLOCK.
 *
 * \return
 * \copydetails HL_CMD_Error
 * <pre>   #HL_BAD_AUID                        AUID not found on the firmware.
 *    #HL_INVALID_COMMAND                 Port is not a Tx or RpTx.
 *    #HL_DRIVER_DATA_WRITE_FAILED        Driver failed to write to extern memory.
 *    #HL_BUFFER_TOO_SMALL                External memory size is too small.
 *    #HL_INVALID_MEM_DATA                Incorrect number of streams.
 * </pre>
 */
ELP_STATUS HLC_HDCPTX_LoadCSM(hl_instance_t *hlInst, uint8_t auid, hl_csm_info_t *buf,
							  uint16_t numStreams, hl_blocking_data_t *blockingData);

/**
 * \details
 * The HLC_HDCPTX_SetType command function configures the type that a single stream Display Port
 * Transmitter will send to a downstream Display Port Repeater or Receiver.\n
 * If this command is not called, the result is based on the [AUX_WAIT_FOR_TYPE] and
 * [AUX_DEFAULT_CONTENT_TYPE] configuration parameters:
 * - [AUX_WAIT_FOR_TYPE]:
 *      - 0:   The transmitter will send the default content type as set by
 *            the [AUX_DEFAULT_CONTENT_TYPE] parameter.
 *      - 1:   The transmitter will stop after SKE_Send_Eks has been completed, issue the
 *            #TROOT_HDCP_SYSEXCEPT_SKE_COMPLETE_NOTIFY notification, and set the
 *            <I>TROOT_HDCP_GPO_AKE_INIT_BIT_IDX</I> gpo bit.
 *
 * If [AUX_WAIT_FOR_TYPE] is 1 and the #TROOT_HDCP_SYSEXCEPT_SKE_COMPLETE_NOTIFY has been issued, the user
 * must call #HLC_HDCPTX_SetType at some point in the future to complete authentication.\n
 * The user may perform authentication of other ports between the notification and the command.
 *
 * This command can be called prior to authentication start or after #TROOT_HDCP_SYSEXCEPT_SKE_COMPLETE_NOTIFY.
 *
 * \param [in] hlInst       Pointer to the Host Library instance/session.
 * \param [in] auid         The Application ID corresponding to the Tx or Rp-Tx port.
 * \param [in] type         The content type [0/1].
 * \param [in] blockingData Reference to the hl_blocking_data_t information.  See \ref HL_BLOCK.
 *
 * \return
 * \copydetails HL_CMD_Error
 * <pre>   #HL_BAD_AUID                        AUID not found on the firmware.
 *    #HL_INVALID_COMMAND                 Port is not a Tx or RpTx.
 *    #HL_DRIVER_DATA_WRITE_FAILED        Driver failed to write to extern memory.
 *    #HL_BUFFER_TOO_SMALL                External memory size is too small.
 * </pre>
 */

ELP_STATUS HLC_HDCPTX_SetType(hl_instance_t *hlInst, uint8_t auid, uint8_t type,
							  hl_blocking_data_t *blockingData);

/**
 * @}
 */

/**
 * \defgroup HDCP_TX_I2C HDCP Tx I2C
 * \ingroup HDCP_TX_CMD
 * \brief Command Functions for I2C control.
 * The HDCP Tx I2C Command Functions are command functions to set the HDMI I2C operation parameters
 * during runtime execution.
 *
 * @warning These command functions are valid for the HDMI protocol.  They will fail for other protocols.
 * @{
 */

/**
 * \details
 *
 * The HLC_HDCPTX_SetI2CShortRead function enables or disables the
 * I2C Short Reads and it overrides the configured value.
 *
 * @warning HDMI ONLY.
 *
 * \param [in] hlInst       Pointer to the Host Library instance/session.
 * \param [in] auid         The Application ID corresponding to the Tx or Rp-Tx port.
 * \param [in] on_off       1: Enable short read, 0: Disable
 * \param [in] blockingData Reference to the hl_blocking_data_t information.  See \ref HL_BLOCK.
 *
 * \return
 * \copydetails HL_CMD_Error
 * <pre>   #HL_BAD_AUID                        AUID not found on the firmware.
 *    #HL_INVALID_COMMAND                 Port is not a Tx or RpTx.
 * </pre>
 */
ELP_STATUS HLC_HDCPTX_SetI2CShortRead(hl_instance_t *hlInst, hl_auid auid, uint32_t on_off,
									  hl_blocking_data_t *blockingData);

/**
 * \details
 *
 * This function enables/disables the message read timeouts added in the
 * DisplayPort V3 errata. As of this version a transmitter is required to
 * complete the read of a message once it has started within
 * fixed time frames defined in the update. By default the ESM will timeout
 * with the time defined in COMM_TIMEOUT configuration. Enable to
 * use the new errata values instead.
 *
 * @warning DisplayPort ONLY.
 *
 * \param [in] hlInst       Pointer to the Host Library instance/session.
 * \param [in] auid         The Application ID corresponding to the Tx or Rp-Tx port.
 * \param [in] onOff        1:Enable \n
 *                          0:Disable (default)
 * \param [in] blockingData Reference to the hl_blocking_data_t information.  See \ref HL_BLOCK.
 *
 * \return
 * \copydetails HL_CMD_Error
 * <pre>
 *    #HL_BAD_AUID                        AUID not found on the firmware.
 *    #HL_INVALID_COMMAND                 Port is not a Tx or RpTx.
 * </pre>
 */
ELP_STATUS HLC_HDCPTX_DP_EnforceReadChecks(hl_instance_t *hlInst, hl_auid auid,
										   uint32_t onOff, hl_blocking_data_t *blockingData);

/**
 * \details
 *
 * The HLC_HDCPTX_SetAuxReadMode function controls the mode for reading the AUX messages. As of the V3 errata, a source
 * now has the option of reading the sink in advance of the timeout period (in the case of reading the response to the
 * AKE_Init message) or read without waiting for the CP_IRQ. By default the ESM uses the method
 * defined in the original version of the specification. When enabling the \ref HDCP_AUX_TX_MODE_READ_IMMEDIATE and specifying an
 * initial delay to when the read is initiated as it is unlikely the sink is able to respond without DEFERing immediately after
 * the message is sent. The ESM will continue to request reads for the message until it is received within the allotted time
 * or the message read exceeds what is allowed by the specification.
 *
 * @warning DisplayPort ONLY.
 *
 * \param [in] hlInst       Pointer to the Host Library instance/session.
 * \param [in] auid         The Application ID corresponding to the Tx or Rp-Tx port.
 * \param [in] mode         \ref HDCP_AUX_TX_MODE_READ_DEFAULT or \ref HDCP_AUX_TX_MODE_READ_IMMEDIATE
 * \param [in] wait_time    Wait time before starting the read for all messages using \ref HDCP_TX_AUX_READ_IMMEDIATE mode (Exception: LC_INIT), value must be in the range [5�100]ms.
 * \param [in] blockingData Reference to the hl_blocking_data_t information.  See \ref HL_BLOCK.
 *
 * \return
 * \copydetails HL_CMD_Error
 * <pre>
 *    #HL_BAD_AUID                        AUID not found on the firmware.
 *    #HL_INVALID_COMMAND                 Port is not a Tx or RpTx.
 * </pre>
 */
ELP_STATUS HLC_HDCPTX_SetAuxReadMode(hl_instance_t *hlInst, hl_auid auid,
									 uint32_t mode, uint32_t wait_time, hl_blocking_data_t *blockingData);
/**
 * \details
 *
 *  The HLC_HDCPTX_SetI2CFrequency function configures the I2C frequency
 *  and it overrides the configured value.
 *
 * @warning HDMI ONLY.
 *
 * \param [in] hlInst       Pointer to the Host Library instance/session.
 * \param [in] auid         The Application ID corresponding to the Tx or Rp-Tx port.
 * \param [in] freq         I2C frequency  (expected to be between 50-385KHz, default 100KHz)
 * \param [in] blockingData Reference to the hl_blocking_data_t information.  See \ref HL_BLOCK.
 *
 *
 * \return
 *    - #HL_SUCCESS         Operation succeeded.
 *    - #HL_NO_INSTANCE     Host Library instance is NULL
 *    - #HL_BAD_AUID        No instance of the application ID found
 *    - #HL_INVALID_COMMAND Command not supported for the provided application ID.
 *    - #HL_MB_FAILED       Command Failed
 */
ELP_STATUS HLC_HDCPTX_SetI2CFrequency(hl_instance_t *hlInst, hl_auid auid, uint32_t freq,
									  hl_blocking_data_t *blockingData);
/**
 * @}
 */

/**
 * \defgroup HDCP_TX_HDMI_Content HDCP Tx and RpTx HDMI Content
 * \ingroup HDCP_TX_CMD
 * \brief HDMI Content Process on the Tx and RpTx.
 *
 * The HDMI Content Process defines the content access to be passed through the port.
 *
 * The Tx and RpTx have 3 states for content:
 * 1. Idle
 * 2. Pre-authentication
 * 3. Post-authentication
 *
 * Idle
 * ----
 * The idle state occurs in the following scenarios:
 * - initialization or reset
 * - authentication failure or stop
 *
 * During this state, the port outputs a fixed pattern known as the Blue Screen Of Death (BSOD).
 *
 * Pre-authentication
 * ------------------
 * The pre-authentication occurs in the following scenarios:
 * - #HLC_HDCPTX_SetCapability command function results in a HDCP 2.x downstream device.
 * - #HLC_HDCPTX_EnableLowValueContent command function activates the low value content.
 *
 * In both these cases, a timer is activated for the low value content to be passed through the port.
 * When the timer expires and authentication is not passed, the system returns to the Idle state.
 *
 * <b>Timeouts\n</b>
 * Configuration timeout values in the troot_hdcptx_portx.cfg file for the pre-authentication state
 * are as follows:
 * <pre>
 * <b>[CAPABLE_BYPASS_TIME]</b> - Timer started after a successful #HLC_HDCPTX_SetCapability command
 * function.
 * <b>[LVC_TIMEOUT]</b>         - Timer started after the #HLC_HDCPTX_EnableLowValueContent command
 * function.
 * </pre>
 * The [LVC_TIMEOUT] timer will be terminated when the #HLC_HDCPTX_SetCapability command function is
 * successful and the [CAPABLE_BYPASS_TIME] timer is started.
 *
 * These timers are disabled when a successful authentication occurs or if they expire.
 *
 * Post-authentication
 * -------------------
 * The post-authentication occurs when the system is successfully authenticated with a HDCP 2.x
 * downstream device.
 *
 * Content passes through the port until the authentication is stopped or the port is reset.
 *
 * @{
 */

/**
 * \details
 * The HLC_HDCPTX_EnableLowValueContent command function is enables low value content to be passed
 * through the port.
 *
 * This function is valid for HDMI only.  It will fail for other protocols.
 *
 * This function willl be processed a maximum number of times to prevent a hacker from continuously
 * issuing this command and enabling content without protection. After the maximum value is reached,
 * the firmware will abort and halt. The port will return to the idle state preventing content from
 * passing through all the configured ports.
 * A hardware reset is required to restart the firmware.
 *
 * Configuration parameter in the troot_hdcptx_portx.cfg file:
 * <b>[LVC_EXPIRED_CNT]</b> - Maximum number of times the #HLC_HDCPTX_EnableLowValueContent command
 * is processed.
 *
 * \param [in] hlInst       Pointer to the Host Library instance/session.
 * \param [in] auid         The Application ID corresponding to the Tx or Rp-Tx port.
 * \param [in] blockingData Reference to the hl_blocking_data_t information.  See \ref HL_BLOCK.
 *
 * \return
 * \copydetails HL_CMD_Error
 * <pre>   #HL_BAD_AUID                        AUID not found on the firmware.
 *    #HL_INVALID_COMMAND                 Port is not a Tx or RpTx.
 * </pre>
 */
ELP_STATUS HLC_HDCPTX_EnableLowValueContent(hl_instance_t *hlInst, hl_auid auid,
											hl_blocking_data_t *blockingData);

/**
 * \details
 * The HLC_HDCPTX_Test_CP_IRQ command function allows to test CP_IRQ
 * functionality without running the HDCP stack.
 *
 * You may only call this function when the Tx is idle otherwise an error is returned.
 * In this case, firmware enters in a waiting state to detect a CP_IRQ during the
 * timeout_ms value passed as argument. In case it receives a CP_IRQ, it returns
 * immediately with a notification. Otherwise, a timeout notification is sent when
 * timer expires.
 *
 * \param [in] hlInst       Pointer to the Host Library instance/session.
 * \param [in] auid         The Application ID corresponding to the Tx port.
 * \param [in] blockingData Reference to the hl_blocking_data_t information.  See \ref HL_BLOCK.
 * \param [in] timeout_ms   Timeout value in milliseconds for the firmware to detect a CP_IRQ.
 *
 * \return
 * \copydetails HL_CMD_Error
 * <pre>
 *    #HL_BAD_AUID                        AUID not found on the firmware.
 *    #HL_HDCP_TEST_CP_IRQ_DETECTED       CP_IRQ was detected before timeout.
 *    #HL_HDCP_TEST_CP_IRQ_TIMER_EXPIRED  CP_IRQ was not detected before timeout.
 * </pre>
 */
ELP_STATUS HLC_HDCPTX_Test_CP_IRQ(hl_instance_t *hlInst, hl_auid auid,
								  hl_blocking_data_t *blockingData, uint16_t timeout_ms);

/**
 * \details
 * The HLC_HDCPTX_DP_QSES_SSS command function is the API that handles the Stream State Signature (SSS)
 * QSES message with HDCP 2.3. \n
 * ESM will compute the SSS using the input parameters given in this API, and will compare it with the
 * expected SSS value - also given as input.
 *
 * Number of bytes of the input parameters passed through HPI Mailbox to compute the final SSS value.
 * | Parameter | Stream-Status | Qid | Sid | Link S | SSS |
 * | :---: | :---: | :---: | :---: | :---: | :---: |
 * | Number of bytes: | 2 | 7 | 1 | 20 | 32 |
 *
 * \param [in]  hlInst             Pointer to the Host Library instance/session.
 * \param [in]  auid               The Application ID corresponding to the Rx/Tx port.
 * \param [in]  blockingData       Reference to the hl_blocking_data_t information. See \ref HL_BLOCK.
 * \param [in]  stream_status      Pointer to the buffer containing the stream status input parameter.
 *                                 Only first \ref HDCP_SSS_HDCP_22_STREAM_STATUS_SIZE bytes will be read out.
 * \param [in]  q_id               Pointer to the buffer containing the Q_id input parameter.
 *                                 Only first \ref HDCP_SSS_HDCP_22_QID_SIZE bytes will be read out.
 * \param [in]  s_id               Pointer to the buffer containing the S_id input parameter.
 *                                 Only first \ref HDCP_SSS_HDCP_22_SID_SIZE bytes will be read out.
 * \param [in]  link_s             Pointer to the buffer containing the Link_S input parameter.
 *                                 Only first \ref HDCP_SSS_HDCP_22_LINK_S_SIZE bytes will be read out.
 * \param [in]  sss                Pointer to the buffer containing the expected SSS value that will be
 *                                 compared with the one that the ESM will compute using the other input
 *                                 parameters.
 *                                 This buffer must have exactly \ref HDCP_SSS_HDCP_22_SIZE bytes.
 * \return
 * \copydetails HL_CMD_Error
 * <pre>   #HL_SUCCESS                             Operation succeeded.
 *     #HL_NO_INSTANCE                             Host Library session not initialized correctly (hInst = 0).
 *     #HL_INVALID_PARAMETERS                      Invalid parameters supplied.
 *     #HL_BAD_AUID                                AUID not found on the firmware.
 *     #HL_DRIVER_DATA_WRITE_FAILED                Writing to mailbox memory failed.
 *     #HL_INVALID_COMMAND                         Configuration not supported (must be Tx or Rx).
 *     #HL_FAILED                                  Validation failed - values do not match.
 *     #HL_HDCP_DP_QSES_SSS_COMPUTATION_FAILED     SSS computation failed.
 *     #HL_HDCP_DP_QSES_SSS_VERIFICATION_MISMATCH  SSS and SSS prime do not match.
 *     #HL_HDCP_NOT_AUTHENTICATED                  ESM cannot compute the SSS without being authenticated.
 * </pre>
 */
ELP_STATUS HLC_HDCPTX_DP_QSES_SSS(hl_instance_t *hlInst, hl_auid auid, hl_blocking_data_t *blockingData,
								  uint8_t *stream_status, uint8_t *q_id, uint8_t *s_id,
								  uint8_t *link_s, uint8_t *sss);

/**
 * @}
 */
#endif
