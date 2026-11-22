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

#ifndef _HOSTLIB_HDCPRX_H_
#define _HOSTLIB_HDCPRX_H_

#include "HostLib.h"

/**
 * \file
 * \ingroup HDCP_RX_CMD
 */

/**
 * \defgroup HDCP_RX_CMD HDCP Rx and RpRx
 * \ingroup HDCP_Common
 * \brief Command Functions for the HDCP Receiver and Repeater-Receiver.
 *
 * HDCP Receiver (Rx) and Repeater-Receiver (RpRx) Command Functions are the command functions
 * for the Receiver and Repeater-Receiver firmware control.
 *
 * @{
 */

/**
 * \details
 * The HLC_HDCPRX_GetTopology command function instructs the firmware to write the receiver Id list
 * to external memory and it copies the information from external memory into a data structure.
 *
 * \param [in] hlInst     Pointer to the Host Library instance/session.
 * \param [in] auid       The Application ID corresponding to the Rx or Rp-Rx port.
 * \param [in] TopoData   Pointer to a buffer to store the topology data.
 * \param [in] BufferSize A pointer to the buffer size in bytes. Upon calling this function the value
 *                        must be the size of the TopoData buffer passed in. Upon return this function
 *                        updates the value to indicate the actual size of the topology data retrieved.
 *
 * \return
 * \copydetails HL_CMD_Error
 * <pre>   #HL_BAD_AUID                        AUID not found on the firmware.
 *    #HL_GET_CONFIGURATION_FAILED        Failure to load configuration.
 *    #HL_ERROR_NOT_FOUND                 Failure to retrieve application data.
 *    #HL_INVALID_EXTERN_MEMORY_REGION    External memory invalid - too small or not allocated.
 *    #HL_BAD_COOKIE                      CSM data in external memory is not valid.
 *    #HL_DRIVER_DATA_READ_FAILED         Host Library Driver failed to read from extern memory.
 *    #HL_MB_FAILED                       Failed to send HPI MB command.
 *    #HL_INVALID_MEM_DATA                Number of streams more than supported
 * </pre>
 */
ELP_STATUS HLC_HDCPRX_GetTopology(hl_instance_t *hlInst, hl_auid auid,
								  uint8_t *TopoData, uint32_t *BufferSize);

/**
 * \details
 * The HLC_HDCPRX_GetCSM function copies the Content Stream Management (CSM) data from external
 * memory into a data structure.
 *
 * \param [in]  hlInst       Pointer to the Host Library instance/session.
 * \param [in]  auid         The Application ID corresponding to the Rx or Rp-Rx port.
 * \param [out] buffer       Pointer to #hl_csm_info_t struct for storing the CSM data.
 * \param [out] numStreams   Returns the number of streams.
 * \param [in]  blockingData Reference to the hl_blocking_data_t information. See \ref HL_BLOCK.
 *
 * \return <pre>
 *     #HL_SUCCESS                      Operation succeeded.
 *     #HL_NO_INSTANCE                  Host Library session not initialized correctly (hInst = 0).
 *     #HL_INVALID_PARAMETERS           Invalid parameters was supplied.
 *     #HL_BAD_AUID                     AUID not found on the firmware.
 *     #HL_GET_CONFIGURATION_FAILED     Failure to load configuration.
 *     #HL_ERROR_NOT_FOUND              Failure to retrieve application data.
 *     #HL_INVALID_EXTERN_MEMORY_REGION External memory invalid - too small or not allocated.
 *     #HL_BAD_COOKIE                   CSM data in external memory is not valid.
 *     #HL_DRIVER_DATA_READ_FAILED      Host Library Driver failed to read from extern memory.
 *     #HL_MB_FAILED                    Failed to send HPI MB command.
 *     #HL_INVALID_MEM_DATA             Number of streams more than supported
 * </pre>
 */
ELP_STATUS HLC_HDCPRX_GetCSM(hl_instance_t *hlInst, hl_auid auid, hl_csm_info_t *buffer,
							 uint16_t *numStreams, hl_blocking_data_t *blockingData);

/**
 * \details
 * The HLC_HDCPRX_Monitor monitors the firmware for Receiver or Repeater-Receiver notifications.
 *
 * It is used to monitor the authentication process and identify errors occuring on the Rx or RpRx.
 * There are different types of responses identified from this monitor process:\n
 * <b>[Success]</b> Successful Authentication with an upstream device.\n
 * <b>[Notify]</b>  Identifies an event occured on the firmware.
 *                  These events are informational to allow additional operations to occur base on
 *                  these events.\n
 * <b>[Error]</b>   An error was detected by the host library.\n
 *
 * \param [in] hlInst       Pointer to the Host Library instance/session.
 * \param [in] auid         The Application ID corresponding to the Rx or Rp-Rx port.
 * \param [in] timeout      Timeout value for the blocking operation.
 * \param [in] blockingData Reference to the hl_blocking_data_t information.  See \ref HL_BLOCK.
 *
 * \return
 * <pre>    #HL_HDCP_NOTIFY_COMPLETED          <b>[Success]</b> Authentication completed successfully.
 *     #HL_COMMAND_TIMEOUT                <b>[Notify]</b>  Polling function timedout. No exception
 *                                                         generated.
 *     #HL_HDCP_CSM_UPDATED               <b>[Notify]</b>  Transmitter has sent CSM message (repeater
 *                                                         only).
 *     #HL_TROOT_HDCP_SYSEXCEPT_AKE_INIT  <b>[Notify]</b>  Received Ake_init from upstream device.
 *                                                         No action required.
 *     #HL_NO_INSTANCE                    <b>[Error]</b>   Host Library session not initialized
 *                                                         correctly (hInst = 0).
 *     #HL_BAD_AUID                       <b>[Error]</b>   AUID does not exist in the firmware.
 *     #HL_HDCP_NOTIFY_COMPLETED_W_ERRORS <b>[Error]</b>   Authentication completed with errors.
 *     #HL_HDCP_LINK_INTEGRITY_DETECTED   <b>[Error]</b>   Link integrity detected.
 *     #HL_TROOT_HDCP_SYSEXCEPT_HPD_LOW   <b>[Error]</b>   Host Port Proceed when low.
 *     #HL_EXCEPTION_TYPE_UNKNOWN         <b>[Error]</b>   Unknown error. Review #HL_GET_EXFLAG,
 *                                                         #HL_GET_EXAUID, #HL_GET_EXTYPE, and
 *                                                         #HL_GET_EXDATA.
 *     #HL_FAILED                         <b>[Error]</b>   Unable to retrieve the exeception table from
 *                                                         the firmware.
 * </pre>
 */
ELP_STATUS HLC_HDCPRX_Monitor(hl_instance_t *hlInst, hl_auid auid, uint16_t timeout,
							  hl_blocking_data_t *blockingData);

/**
 * \details
 * The HLC_HDCPRX_LoadRxDwb loads the Receiver key image data in the firmware at run time.\n
 * A Receiver key image is required by a Receiver or a Repeater Receiver to perform a successful AKE.\n
 * The firmware must be configured with the parameters <I>DCP_MODE</I> to allow the loading of
 * the receiver key image data at runtime. Otherwise the image data will be stored at build
 * time with the <I>KEYOVERLAY</I> tool and this command will be blocked at run time.
 * When given a pointer to the keydata and the size this API will copy the image to shared memory
 * and trigger the ESM.
 *
 * \param [in] hlInst       Pointer to the Host Library instance/session.
 * \param [in] buf          Pointer to RX key image data.
 * \param [in] size         Size of RX key image data.
 * \param [in] blockingData Reference to the hl_blocking_data_t information.  See \ref HL_BLOCK.
 *
 * \return
 * <pre>    #HL_SUCCESS                      Operation succeeded.
 *     #HL_NO_INSTANCE                  Host Library session not initialized correctly (hInst = 0).
 *     #HL_INVALID_PARAMETERS           Invalid parameters was supplied.
 *     #HL_INVALID_COMMAND              Mailbox memory is not available.
 *     #HL_DRIVER_DATA_WRITE_FAILED     Writing to mailbox memory failed.
 *     #HL_MB_FAILED                    Failed to send HPI MB command.
 * </pre>
 */
ELP_STATUS HLC_HDCPRX_LoadRxDwb(hl_instance_t *hlInst, uint8_t *buf, uint32_t size,
								hl_blocking_data_t *blockingData);

/**
 * \details
 * The HLC_HDCPRX_LoadRxExt loads the Receiver key image data in the firmware at run time.\n
 * A Receiver key image is required by a Receiver or a Repeater Receiver to perform a successful AKE.\n
 * The firmware must be configured with the parameters <I>DCP_MODE</I> to allow the loading of
 * the receiver key image data at runtime. Otherwise the image data will be stored at build
 * time with the <I>KEYOVERLAY</I> tool and this command will be blocked at run time.
 * When given an address to the keydata this API triggers the ESM to Read the key directly from that
 * address in external memory.
 * Note that the location of the key must be directly accessible by the ESM.
 *
 * \param [in] hlInst       Pointer to the Host Library instance/session.
 * \param [in] address      Pointer to RX key image data.
 * \param [in] blockingData Reference to the hl_blocking_data_t information.  See \ref HL_BLOCK.
 *
 * \return
 * <pre>    #HL_SUCCESS                      Operation succeeded.
 *     #HL_NO_INSTANCE                  Host Library session not initialized correctly (hInst = 0).
 *     #HL_INVALID_PARAMETERS           Invalid parameters was supplied.
 *     #HL_INVALID_COMMAND              Mailbox memory is not available.
 *     #HL_DRIVER_DATA_WRITE_FAILED     Writing to mailbox memory failed.
 *     #HL_MB_FAILED                    Failed to send HPI MB command.
 * </pre>
 */
ELP_STATUS HLC_HDCPRX_LoadRxExt(hl_instance_t *hlInst, uint32_t address,
								hl_blocking_data_t *blockingData);

/**
 * \details
 * The HLC_HDCPRX_DP_RP_Set_Default_Type sets the default type for a DP RpRx SST to use upon initial authentication.\n
 * Since the cypher engine is programmed after SKE, a DP SST RpRx must assume which type will be sent.  The default is type 0.\n
 * This API should be used when a host detects an upstream Tx that begins sending type 1 content directly after SKE
 * and before sending a CSM to assign the RpRx a known type.
 *
 * \param [in] hlInst       Pointer to the Host Library instance/session.
 * \param [in] auid         The Application ID corresponding to the port
 * \param [in] type         The type value that the RpRx will use for initial encryption after SKE but before CSM
 * \param [in] blockingData Reference to the hl_blocking_data_t information.  See \ref HL_BLOCK.
 *
 * \return
 * <pre>    #HL_SUCCESS                      Operation succeeded.
 *     #HL_NO_INSTANCE                  Host Library session not initialized correctly (hInst = 0).
 *     #HL_INVALID_PARAMETERS           Invalid parameters was supplied.
 *     #HL_INVALID_COMMAND              Command not valid for the AUID application type.
 * </pre>
 */
ELP_STATUS HLC_HDCPRX_DP_RP_Set_Default_Type(hl_instance_t *hlInst, hl_auid auid,
											 uint8_t type, hl_blocking_data_t *blockingData);

/**
 * \details
 * The HLC_HDCPRX_Test_CP_IRQ command function allows to test CP_IRQ
 * functionality without running the HDCP stack.\n
 * It basically asserts a CP_IRQ that must be recognized by the Tx.
 *
 * \param [in] hlInst       Pointer to the Host Library instance/session.
 * \param [in] auid         The Application ID corresponding to the Rx port.
 * \param [in] blockingData Reference to the hl_blocking_data_t information.  See \ref HL_BLOCK.
 *
 * \return
 * \copydetails HL_CMD_Error
 * <pre>   #HL_BAD_AUID                   AUID not found on the firmware.
 * </pre>
 */
ELP_STATUS HLC_HDCPRX_Test_CP_IRQ(hl_instance_t *hlInst, hl_auid auid, hl_blocking_data_t *blockingData);

/**
 * \details
 * The HLC_HDCPRX_DP_QSES_SSS command function is the API that handles the Stream State Signature (SSS)
 * QSES message with HDCP 2.3. \n
 * ESM will compute the SSS using the input parameters given in this API and will return it to an output
 * buffer.
 *
 * Number of bytes of the input parameters passed through HPI Mailbox to compute the final SSS (L') value.
 * | Parameter | Stream-Status | Qid | Sid | Link S |
 * | :---: | :---: | :---: | :---: | :---: |
 * | Number of bytes | 2 | 7 | 1 | 20 |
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
 * \param [out] sss                Pointer to the buffer where the computed SSS will be stored.
 *                                 This buffer must have allocated at least
 *                                 \ref HDCP_SSS_HDCP_22_SIZE bytes.
 * \return
 * \copydetails HL_CMD_Error
 * <pre>   #HL_SUCCESS                             Operation succeeded.
 *     #HL_NO_INSTANCE                             Host Library session not initialized correctly (hInst = 0).
 *     #HL_INVALID_PARAMETERS                      Invalid parameters supplied.
 *     #HL_BAD_AUID                                AUID not found on the firmware.
 *     #HL_DRIVER_DATA_WRITE_FAILED                Writing to mailbox memory failed.
 *     #HL_DRIVER_DATA_READ_FAILED                 Host Library Driver failed to read from extern memory.
 *     #HL_INVALID_COMMAND                         Configuration not supported (must be Tx or Rx).
 *     #HL_FAILED                                  Validation failed - values do not match.
 *     #HL_HDCP_DP_QSES_SSS_COMPUTATION_FAILED     SSS computation failed.
 *     #HL_HDCP_NOT_AUTHENTICATED                  ESM cannot compute the SSS without being authenticated.
 * </pre>
 */
ELP_STATUS HLC_HDCPRX_DP_QSES_SSS(hl_instance_t *hlInst, hl_auid auid, hl_blocking_data_t *blockingData,
								  uint8_t *stream_status, uint8_t *q_id, uint8_t *s_id,
								  uint8_t *link_s, uint8_t *sss);

/**
 * @}
 */

#endif
