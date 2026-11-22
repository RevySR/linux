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

#ifndef _HOSTLIB_H_
#define _HOSTLIB_H_

#include "esm_log.h"
#include "HostLibTypes.h"

/**
 * \file
 * \brief Host Library Core Component Functions
 */

/**
 * \defgroup HostLib Core Component
 *
 * The Core Component contains the common core Host Library functions.
 * @{
 */

/**

 * @}
 */

/**
 * \defgroup HostLibControl Initialization
 * \ingroup HostLib
 * \brief Functions to initialize the host library and firmware.
 * \details
 * There are 2 types of initialization:
 * 1. The #HLC_Initialize function loads the firmware image and initializes the host library.
 * 2. The #HLC_ReloadConfiguration initializes the host library only.
 *
 * The #HLC_Initialize is used after a hardware reset.  At this time, the firmware is not loaded and it
 * is not executing.\n
 * The firmware must be loaded and running for the host library functions to operate correctly.
 *
 * The #HLC_ReloadConfiguration is used after the firmware is loaded and running.\n
 * At times, your system may terminate the host library process but keep the firmware running.\n
 * This function re-initializes the host library to be able to operate the firmware control functions.
 *
 * To terminate the firmware or host library, see \ref HLC_Kill.
 * @{
 */

/**
 * \details
 * The HLC_Initialize function loads the firmware image and initializes the host library after a
 * hardware reset.
 * @warning The firmware image <b>must</b> be correctly encrypted with the license key matching the RTL
 * license key.
 * A mismatch in license keys will cause the firmware to fail initialization. See the User Guide for
 * more information.
 *
 * @note Use the #HLC_ReloadConfiguration API (i.e. a soft-start) to connect to the firmware after
 * initialization.
 *
 * \param [in] hlInst           Pointer to the session instance.
 * \param [in] Log              Logging handle, as described in \ref SystemLoggingAPI.
 * \param [in] Image            Pointer to the ESM firmware image.
 * \param [in] ImageSize        Size of the firmware image in bytes.
 * \param [in] HostDriver       Pointer to a #hl_driver_t type  (See HostLibTypes.h)
 * \param [in] pollingData      Pointer to a #hl_polling_info_t type (See HostLibTypes.h)

 * \return
 * <pre>    #HL_SUCCESS                          Operation succeeded.
 *     #HL_NO_INSTANCE                      No instance provided.
 *     #HL_INVALID_PARAMETERS               Incorrect parameter was supplied.
 *     #HL_FAILED_TO_LOAD_CODE              \ref HL_Driver failed to load the firmware image.
 *     #HL_FAILED_TO_SET_CODE_ADDR          Failed to set the code address.
 *     #HL_FAILED_TO_SET_DATA_ADDR          Failed to set the data address.
 *     #HL_FAILED_TO_SET_VLD_BIT            Failed to set the hardware valid bit.
 *     #HL_GET_CONFIGURATION_FAILED         Failed to get configuration message from BOOT message.
 *     #HL_SET_EXT_BASE_ADDRESS_FAILED      Failed to set external base address.
 *     #HL_FAILED_TO_RD_CONFIG_DATA         Failed to read configuration from data memory.
 *     #HL_FAILED_TO_PARSE_CONFIG_DATA      Failed to parse the configuration data.
 *     #HL_INVALID_BASE_CONFIG_START_OFFSET Invalid base configuration start offset.
 *     #HL_INVALID_BASE_CONFIGURATION Read  Invalid base configuration.
 *     #HL_INVALID_NUMBER_OF_CFG_ENTRIES    Invalid number of applications found in configuration.
 * </pre>
 */
ELP_STATUS HLC_Initialize(hl_instance_t *hlInst, void *Log, uint8_t *Image, uint32_t ImageSize,
						  hl_driver_t *HostDriver, hl_polling_info_t *pollingData);



/**
 * \details
 * The HLC_ReloadConfiguration function initializes only the host library.\n
 * It is used to reinitialize the host library after session was terminated
 * with the #HLC_Kill command with the #HL_END_SESSION control flag.\n
 * It will read the configuration from the ESM and initialize the library as required
 * to send commands.
 *
 * \param [in] hlInst           Pointer to the session instance
 * \param [in] Log              Logging handle, as described in \ref SystemLoggingAPI.
 * \param [in] HostDriver       Pointer to a #hl_driver_t type
 * \param [in] pollingData      Pointer to a #hl_polling_info_t type
 *
 * \return
 * <pre>    #HL_SUCCESS                          Operation succeeded.
 *     #HL_INVALID_PARAMETERS               Incorrect parameter was supplied.
 *     #HL_DRIVER_HPI_READ_FAILED           Failed to read from HPI register.
 *     #HL_DRIVER_HPI_WRITE_FAILED          Failed to write to HPI register.
 *     #HL_COMMAND_REQ_IN_PROGRESS          Command request in progress.
 *     #HL_MB_FAILED                        Error receiving mailbox from HPI.
 *     #HL_FAILED_RD_STATUS_REGISTER        Failed to read interrupt status on HPI.
 *     #HL_BAD_AUID                         Bad AUID in exception vector.
 *     #HL_FAILED_INVALID_EXCEPTION         Unexpected exception vector.
 *     #HL_FAILED_INVALID_EXCEPTION_VAL     Invalid exception value (not a SUCCESS).
 *     #HL_FAILED_TO_RD_CONFIG_DATA         Failed to read configuration from data memory.
 *     #HL_FAILED_TO_PARSE_CONFIG_DATA      Failed to parse the configuration data.
 *     #HL_INVALID_BASE_CONFIG_START_OFFSET Invalid base configuration start offset.
 *     #HL_INVALID_BASE_CONFIGURATION Read  Invalid base configuration.
 *     #HL_INVALID_NUMBER_OF_CFG_ENTRIES    Invalid number of applications found in configuration.
 * </pre>
 */
ELP_STATUS HLC_ReloadConfiguration(hl_instance_t *hlInst, void *Log, hl_driver_t *HostDriver,
								   hl_polling_info_t *pollingData);
/**
 * \details
 * The HLC_DynamicLoadAppCfg function sends the request to the firmware to
 * load the application configuration.
 *
 * \param [in] hlInst             Pointer to the session instance
 * \param [in] blockingData       Either "0" or a pointer to hl_blocking_data_t for non-blocking or
 *                                blocking operation.
 * \return
 * \copydetails HL_CMD_Error
 */
ELP_STATUS HLC_DynamicLoadAppCfg(hl_instance_t *hlInst, hl_blocking_data_t *blockingData);
/**
 * @}
 */

/**
 * \defgroup HostLibKill Termination
 * \ingroup HostLib
 * \brief Methods to terminate the host library session and also the firmware.
 * \details
 * The #HLC_Kill function ends the host library session and/or terminates the firmware.
 *
 * @warning The firmware <b>must</b> be terminated before the hardware reset in order to ensure no external access
 * or bus activity is occuring on the hardware.\n
 * Resetting the hardware while the firmware continues to
 * execute may cause the hardware to initialize in a corrupted state.
 *
 * Terminating the host library session ends the host library session and frees any of the memory allocations.
 * The firmware continues to execute normally with the host library disconnected.
 *
 * @{
 */
/**
 * \details
 *
 * The HLC_Kill function ends the host library session and/or terminates the firmware.
 *
 * \param [in] hlInst             Pointer to the session instance
 * \param [in] controlFlag        One of the following options:
 *                                - #HL_END_SESSION
 *                                - #HL_KILL_SESSION
 *
 * \return
 * <pre>    #HL_SUCCESS                        Operation succeeded.
 *     #HL_NO_INSTANCE                    Invalid instance.
 *     #HL_FAILED                         Failed to send the kill command to firmware.
 *     #HL_DRIVER_HPI_WRITE_FAILED        Unable to write the command request to a MB register.
 *     #HL_DRIVER_HPI_READ_FAILED         Failed to read status register.
 *     #HL_COMMAND_TIMEOUT                Failed to find expection flag.
 * </pre>
 */
ELP_STATUS HLC_Kill(hl_instance_t *hlInst, uint32_t controlFlag);

/**
 * @}
 */

/**
 * \defgroup HL_CTRL Control
 * \ingroup HostLib
 * \brief Base command functions to control the firmware.
 *
 * The Host Library Base Firmware Command Functions are the core commands to manage the firmware.
 * The firmware application functions may be afected by these operations.
 *
 * @note These functions send a command to the firmware for processing and waits for a response.
 * @see \ref HL_BLOCK for details on the command processing.
 *
 * @{
 */
/**
 * \details
 * The HLC_Version function returns the current version of the Host library
 *
 * \return
 *    - Integer version (e.g. 0x0201 is 2.1).
 */
uint16_t HLC_Version(void);

/**
 * \details
 * The HLC_SystemInfo function issues a system version information request to the firmware.
 * The information can then be access using HLC_MemDump() or HLC_LogDump() functions.
 *
 * \param [in] hlInst             Pointer to the session instance
 * \param [in] blockingData       Either "0" or a pointer to hl_blocking_data_t for non-blocking or
 *                                blocking operation.
 *
 * \return
 * \copydetails HL_CMD_Error
 */
ELP_STATUS HLC_SystemInfo(hl_instance_t *hlInst, hl_blocking_data_t *blockingData);

/**
 * \details
 * The HLC_IsAlive function determines if the firmware is booted and running.
 *
 * The #HL_SUCCESS is returned if the firmware is running and handling commands.\n
 * If the firmware has terminated, the HLC_IsAlive function will return the result from the polling
 * function.\n
 * If implemented similar to the \ref SampleApps, #HL_COMMAND_TIMEOUT will be returned.
 *
 * \param [in] hlInst             Pointer to the session instance
 * \param [in] blockingData       Either "0" or a pointer to hl_blocking_data_t for non-blocking or
 *                                blocking operation.
 *
 * \return
 * \copydetails HL_CMD_Error
 */
ELP_STATUS HLC_IsAlive(hl_instance_t *hlInst, hl_blocking_data_t *blockingData);



/**
 * \details
 * The HLC_Suspend function suspends the firmware. The firmware stops processing until the #HLC_Resume
 * command is received.\n
 * The firmware is running but it will not process any commands or functionality.
 *
 * \param [in] hlInst             Pointer to the session instance
 * \param [in] blockingData       Either "0" or a pointer to hl_blocking_data_t for non-blocking or
 *                                blocking operation.
 * \return
 * \copydetails HL_CMD_Error
 */
ELP_STATUS HLC_Suspend(hl_instance_t *hlInst, hl_blocking_data_t *blockingData);

/**
 * \details
 * The HLC_Resume function resumes the firmware. The firmware starts processing at the point the
 * #HLC_Suspend command was received.
 *
 * \param [in] hlInst             Pointer to the session instance
 * \param [in] blockingData       Either "0" or a pointer to hl_blocking_data_t for non-blocking or
 *                                 blocking operation.
 *
 * \return
 * \copydetails HL_CMD_Error
 */
ELP_STATUS HLC_Resume(hl_instance_t *hlInst, hl_blocking_data_t *blockingData);

/**
 * \details
 * The HLC_Reset function issues a software reset to the firmware. This function resets the firmware.
 *
 * @note There is no hardware reset with this function.
 *
 * The reset can be applied to the firmware system or an individual application:
 * - To reset the firmware system, invoke the HLC_Reset with the #HL_BASE_SYSTEM_AUID auid.
 * - To reset the application, invoke the HLC_Reset with the application auid.
 *
 * @see \ref SampleApps for the application auid.
 *
 * \param [in] hlInst             Pointer to the session instance
 * \param [in] auid               Application to be reset (enter application ID)
 *                                #HL_BASE_SYSTEM_AUID - Reset all apps and firmware.
 * \param [in] blockingData       Either "0" or a pointer to hl_blocking_data_t for non-blocking or
 *                                blocking operation.
 *
 * \return
 * \copydetails HL_CMD_Error
 */
ELP_STATUS HLC_Reset(hl_instance_t *hlInst, uint32_t auid, hl_blocking_data_t *blockingData);

/**
 * \details
 * The HLC_Reseed function sends a reseed request to the firmware in order to request a new random
 * number from the TRNG.
 *
 * @warning This will return #HL_INVALID_COMMAND if <I>[RESEED_AUTO_INTERVAL]</I> configuration item is greater
 * than zero in the <I>troot_base_config.cfg file</I>.\n
 * The <I>[RESEED_AUTO_INTERVAL]</I> must have a "0" value for this function to be valid.
 * @note The <I>[RESEED_AUTO_INTERVAL]</I> indicates a reseed interval
 * setting the automatic time period to obtain a new random number from the TRNG.
 *
 * \param [in] hlInst             Pointer to the session instance
 * \param [in] blockingData       Either "0" or a pointer to hl_blocking_data_t for non-blocking or
 *                                blocking operation.
 *
 * \return
 * \copydetails HL_CMD_Error
 */
ELP_STATUS HLC_Reseed(hl_instance_t *hlInst, hl_blocking_data_t *blockingData);

/**
 * \details
 * The HLC_get_device_num function retrieves the device number from firmware's identify
 * interface (if present).
 *
 * \param [in] hlInst             Pointer to the session instance
 * \param [in] blockingData       Either "0" or a pointer to hl_blocking_data_t for non-blocking or
 *                                blocking operation.
 *
 * \return
 * \copydetails HL_CMD_Error
 */
ELP_STATUS HLC_get_device_num(hl_instance_t *hlInst, hl_blocking_data_t *blockingData);

/**
 * @}
 */

/**
 * \defgroup HL_Process Notification
 * \ingroup HL_BLOCK
 * The Host Library Notification Functions Functions respond to interrupts and validates the response
 * information.
 * @{
 */

/**
 * \details
 * The HLC_ProcessNotification function reads the interrupt status register, clears the interrupts and
 * sends an ack message to the firmware.\n
 * It can be called by an interrupt handler or a polling function.
 *
 * \param [in] hlInst             Pointer to the session instance
 *
 * \return
 *    - #HL_TRUE  Interrupts were processed and cleared.
 *    - #HL_FALSE No interrupts received or cleared.
 */
ELP_BOOL HLC_ProcessNotification(hl_instance_t *hlInst);

/**
 * \details
 * The HostLib_CheckAppInterrupt function checks the application interrupt for a specific AUID.
 *
 * The function return #HL_SUCCESS if the interrupt was received and cleared.\n
 * A #HL_CONTINUE return result indicates no interrupt was received for the specified AUID.
 *
 *
 * \param [in]  hlInst             Pointer to the session instance
 * \param [in]  auid               AUID to the application
 *
 * \return
 * <pre>    #HL_SUCCESS                  Operation succeeded.
 *     #HL_NO_INSTANCE              Host Library session not initialized correctly (hlInst=0).
 *     #HL_BAD_AUID                 AUID is incorrect.
 *     #HL_DRIVER_HPI_READ_FAILED   Failed to read register.
 *     #HL_DRIVER_HPI_WRITE_FAILED  Failed to write to register.
 *     #HL_CONTINUE                 Interrupt not received.
 * </pre>
 */
ELP_STATUS HostLib_CheckAppInterrupt(hl_instance_t *hlInst, hl_auid auid);

/**
 * @}
 */
/**
 * \defgroup HL_Response Response
 * \ingroup HL_BLOCK
 * The Host Library Response Functions read the status registers and validate the response information.
 * Checking the response ensures the successful operation of the firmware command.
 * @note The command information is stored in the #hl_instance_t structure. If another command was
 * invoked prior to the validation, then the response may not align with the command and produces an error.
 *
 \code
 uint8_t errType = 0;
 int32_t errFW   = 0;
 hl_ex_status_t exStatus;

 ELP_MEMSET(&exStatus, 0, sizeof(exStatus);

 if (err = HLC_ReadStatusRegisters(hlInst, exStatus) == HL_SUCCESS)
 {
	return HLC_ValidateResponse(hlInst, &errType, &errFW , &exStatus);
 }
 \endcode
 * @{
 */

/**
 * \details
 * The HLC_ReadStatusRegisters function reads the status registers to retrieve the firmware information
 * or notification.\n
 * Both errors and notifications are updated in these status registers during firmware execution.\n
 * @note This function should be called after the #HLC_ProcessNotification. The #HLC_ProcessNotification
 * determines if data is available and the #HLC_ReadStatusRegisters reads the data.
 *
 * The following macros are available to interpret the returned status:
 * - HL_GET_EXFLAG(exStatus)
 *      - get return value from the function, eg #HL_DRIVER_HPI_READ_FAILED, or relevant return value
 * - HL_GET_EXAUID(exStatus)
 *      - get the application ID (see \ref SampleApps)
 * - HL_GET_EXTYPE(exStatus)
 *      - determine the exception was a notify (system continues) or abort (system halts)
 * - HL_GET_EXDATA(exStatus)
 *      - gets the raw status register contents.
 *
 * An interrupt is also available to indicate that this status has been updated.
 *
 * \param [in] hlInst             Pointer to the session instance
 * \param [out] exStatus          Pointer to a hl_ex_status_t structure
 *                                These elements can then be accessed using the HL_GET_EXxxxx macros
 *                                (see HostLibTypes.h).
 *
 * \return
 * <pre>    #HL_SUCCESS                   Operation succeeded.
 *     #HL_INVALID_PARAMETERS        Incorrect parameter was supplied.
 *     #HL_DRIVER_HPI_READ_FAILED    Attempt to read register failed.
 *     #HL_DRIVER_HPI_WRITE_FAILED   Failed to write to HPI registers.
 * </pre>
 */
ELP_STATUS HLC_ReadStatusRegisters(hl_instance_t *hlInst, hl_ex_status_t *exStatus);

/**
 * \details
 * The HLC_ValidateResponse function validates the results of the requested command.\n
 * It is called after #HLC_ReadStatusRegisters returns #HL_SUCCESS to validate response information.
 *
 * \param [in] hlInst             Pointer to the session instance
 * \param [out] errType           Pointer to the error type, indicates what type of error is returned by
 *                                this function.\n
 *                                - #HL_ERROR_TYPE_NOT_SET
 *                                - #HL_ERROR_TYPE_MB_RESPONSE
 *                                - #HL_ERROR_TYPE_MB_NO_RESPONSE
 *                                - #HL_ERROR_TYPE_MBCMD_PROC_FAILED
 *                                - #HL_ERROR_TYPE_MBCMD_EVENT_MISMATCH
 *                                - #HL_ERROR_TYPE_MBCMD_AUID_MISMATCH
 *                                - #HL_ERROR_TYPE_UNKNOWN
 * \param [out] errFW             Response information from the firmware.
 * \param [out] exStatus          Pointer to a hl_ex_status_t structure (if 0 will not read the error)
 *                                The elements can be accessed using the HL_GET_EXxxxx macros
 *                                (see HostLibTypes.h).
 *
 * \return
 * <pre>    #HL_SUCCESS                         Operation succeeded.
 *     #HL_INVALID_PARAMETERS              Invalid parameters.
 *     #HL_MB_FAILED                       Firmware response not received.
 *     #HL_FAILED                          Firmware failed the command.
 *     #HL_REQ_RESP_MISMATCH               Response does not match the command or AUID responding is
 *                                         incorrect.
 *     #HL_FAILED_RD_STATUS_REGISTER       Failed to read the firmware status register.
 *     #HL_FAILED_INVALID_EXCEPTION        Response type was not expected.
 *     #HL_FAILED_INVALID_EXCEPTION_VAL    Firmware failed the command.
 * </pre>
 */
ELP_STATUS HLC_ValidateResponse(hl_instance_t *hlInst, uint8_t *errType, int32_t *errFW,
								hl_ex_status_t *exStatus);

/**
 * @}
 */

/**
 * \addtogroup HL_INTERRUPT
 * @{
 */

/**
 * \details
 * The HLC_EnableDisableInterrupts function enables or disables interrupts setup in the HPI interrupt
 configuration
 * (troot_hpi_interrupt_mapping.cfg) file.  This function is valid for Interrupt operation.
 *
 * @note This function helps you to control the interrupt functionality. The commands setup the interrupts
 * as required.
 * This function is valid with the following compile option set in the <I>Makefile.rules.common</I>:
 \code
 * CFLAGS += -DIRQ_SUPPORT=1
 \endcode
 *
 * Example to enable all interrupts:
 *\code
 * HLC_EnableDisableInterrupts(hlInst, 0, HL_IRQ_ENABLE_ALL)
 *\endcode
 *
 * Example to disable interrupts configured for the first 2 bits:
 \code
 HLC_EnableDisableInterrupts(hlInst, 0x03, HL_IRQ_ENABLE_MASK)
 \endcode
 *
 * The interrupt bits are set in the HPI interrupt config file set by the factory.
 *
 * \param [in] hlInst          Pointer to the session instance
 * \param [in] mask            Mask of bit indexes for interrupt when operationFlag is
 *                             #HL_IRQ_ENABLE_MASK or #HL_IRQ_DISABLE_MASK.\n
 *                             Mask ignored when operationFlag is #HL_IRQ_ENABLE_ALL or
 *                             #HL_IRQ_DISABLE_ALL.
 * \param [in] operationFlag   One of the following:\n
 *                             #HL_IRQ_ENABLE_MASK    - Enables interrupts set by the mask \n
 *                             #HL_IRQ_DISABLE_MASK   - Disables interrupts set by the mask \n
 *                             #HL_IRQ_ENABLE_ALL     - Enables all interrupts\n
 *                             #HL_IRQ_DISABLE_ALL    - Disables all interrupts\n
 *
 * \return
 * <pre>      #HL_SUCCESS                 Operation succeeded.
 *     #HL_NO_INSTANCE             Host library session not initialized correctly (hlInst = 0).
 *     #HL_INVALID_PARAMETERS      Invalid operation flag.
 *     #HL_DRIVER_HPI_WRITE_FAILED Failed to write to HPI IRQ enable register.
 * </pre>
 */
ELP_STATUS HLC_EnableDisableInterrupts(hl_instance_t *hlInst, uint32_t mask, uint8_t operationFlag);

/**
 * @}
 */

/**
 * \defgroup HL_LOG Logging
 * \ingroup HostLib
 * \brief Functions to retrieve logs and exceptions.
 * @{
 */

/**
 * \details
 * The HostLib_GetRawExceptionTable function retrieves the exception table from the firmware.
 *
 * Example code to store the log data to a file.
 * \code
 int  log_file  = 0;
 char *lbuf     = vmalloc(MAX_LOG_BUFFER);
 int  lsz       = MAX_LOG_BUFFER;
 int  append    = O_RDWR | O_CREAT;

 ELP_MEMSET(lbuf,0,MAX_LOG_BUFFER);

 if((log_file=open("./Firmware_ExceptionDump.txt", append, 0666)) < 0)
 {
	fprintf(stderr, "failed to open log file.\n");
	exit 1;
 }

 if ((err=HostLib_GetRawExceptionTable(hlInst, lbuf,&lsz)) == HL_SUCCESS)
 {
	write(log_file,lbuf,lsz);
	esm_log("Dumped %d bytes in file\n", lsz);
 }

 close(log_file);
 free(lbuf);
 * \endcode
 *
 * To read the log data, use the <I>log_viewer</I> tool.
 * \code
 exception_viewer -i Firmware_ExceptionDump.txt
 * \endcode
 *
 * \param [in]  hlInst                  Pointer to the session instance
 * \param [out] hl_exception_table      Pointer to an exception table buffer
 * \param [out] hl_exception_table_size Size of exception table
 *
 * \return
 * <pre>      #HL_SUCCESS                       Operation succeeded.
 *     #HL_NO_INSTANCE                   Host library not initialized correctly (hlInst = 0).
 *     #HL_INVALID_PARAMETERS            Exception table size is less than the memory size allocated
 *                                       in configuration.
 *     #HL_FAILED_TO_RD_EXCEPTION_TABLE  Failed to read exception table.
 * </pre>
 */
ELP_STATUS HostLib_GetRawExceptionTable(hl_instance_t *hlInst, uint8_t *hl_exception_table,
										uint32_t *hl_exception_table_size);

/**
 * \details
 * The HostLib_Read_ExceptionHistory function retrieves the exception history for the application
 * (AUID) specified.
 *
 * Example to dump the Exception History:
 * \code
 uint32_t auid           = 0;  // AUID to retrieve the history.
 uint32_t hist_cnt       = 0;
 uint32_t ik;
 int32_t  last_oob_stat  = 0;
 uint32_t last_exception = 0;
 hl_exception_history hist_table[256];

 if ((err = HostLib_Read_ExceptionHistory(hlInst, auid, hist_table, sizeof(hist_table),
										  &hist_cnt)) == HL_SUCCESS)
 {
	esm_log("hist_cnt = %d\n", hist_cnt);

	for(ik = 0; ik < hist_cnt; ik++)
	{
	   esm_log("hist_table[%d].exception_id = %d\n", ik, hist_table[ik].exception_id);
	   esm_log("hist_table[%d].ERR_STAT = %.8x [%d/%d/%d/%d/%d]\n",
			  ik,
			  hist_table[ik].ERR_STAT,
			  HL_EXCEPTION_GET_EFLAG(hist_table[ik].ERR_STAT),
			  HL_EXCEPTION_GET_AUID(hist_table[ik].ERR_STAT),
			  HL_EXCEPTION_GET_LINENO(hist_table[ik].ERR_STAT),
			  HL_EXCEPTION_GET_FILEID(hist_table[ik].ERR_STAT),
			  HL_EXCEPTION_GET_TYPE(hist_table[ik].ERR_STAT));
	   esm_log("hist_table[%d].OOB_STAT = %.8x\n", ik, hist_table[ik].OOB_STAT);
	   esm_log("hist_table[%d].file = %s\n", ik, hist_table[ik].file);

	   if (HL_EXCEPTION_GET_EFLAG(hist_table[ik].ERR_STAT) != 0)
	   {
		  last_exception = HL_EXCEPTION_GET_EFLAG(hist_table[ik].ERR_STAT);
		  last_oob_stat = hist_table[ik].OOB_STAT;
	   }
	}

	esm_log("Last Exception: %d %d\n", last_exception, last_oob_stat);
 }
 else
 {
	esm_log("Failed to read exception table %d\n", err);
 }
 * \endcode
 *
 * \param [in]  hlInst             Pointer to the session instance
 * \param [in]  auid               AUID to the application
 * \param [out] hl_hist_table      Exception table information
 * \param [out] hl_hist_table_size Exception table size
 * \param [out] hl_hist_table_cnt  Number of entries in the exception table
 *
 * \return
 * <pre>      #HL_SUCCESS                         Operation succeeded.
 *     #HL_NO_INSTANCE                     Invalid parameter instance supplied.
 *     #HL_FAILED_TO_RD_EXCEPTION_TABLE    Failed to read exception table in read/write memory.
 *     #HL_FAILED_TO_PARSE_EXCEPTION_TABLE Failed to parse exception table.
 * </pre>
 */
ELP_STATUS HostLib_Read_ExceptionHistory(hl_instance_t *hlInst, hl_auid auid,
										 hl_exception_history *hl_hist_table,
										 uint32_t hl_hist_table_size, uint32_t *hl_hist_table_cnt);

/**
 * \details
 * The HLC_MemDump function is called to retrieve all firmware memory sections data
 *
 * Example code to store the memory data to a file.
 * \code
 int  mem_file   = 0;
 char *mbuf      = vmalloc(MAX_MEM_BUFFER);
 int  msz        = MAX_MEM_BUFFER;
 int  append     = O_RDWR | O_CREAT;

 ELP_MEMSET(mbuf, 0, MAX_MEM_BUFFER);

 if((mem_file=open("./Firmware_MemDump.txt", append, 0666)) < 0)
 {
	fprintf(stderr, "failed to open memory file.\n");
	exit 1;
 }

 if ((err=HLC_MemDump(hlInst, mbuf, &msz)) == HL_SUCCESS)
 {
	write(mem_file, mbuf, msz);
	esm_log("Dumped %d bytes in file\n", msz);
 }
 close(mem_file);
 free(mbuf);
 * \endcode
 *
 * To read the log data, use the python log_viewer tool.
 * \code
 log_viewer.py -i Firmware_MemDump.txt -c all -d -v
 * \endcode
 *
 * \param [in] hlInst             Pointer to the session instance
 * \param [in] Buffer             Pointer to place the memory data.
 * \param [out] BufferSize        Pointer to the Buffer size. When calling is the size of the buffer,
 *                                on return is the amount of log data copied into the buffer.
 *
 * \return
 * <pre>      #HL_SUCCESS                    Operation succeeded.
 *     #HL_INVALID_PARAMETERS         Invalid parameter instance supplied.
 *     #HL_BUFFER_TOO_SMALL           Input buffer is to small.
 *     #HL_DRIVER_DATA_READ_FAILED    Failed to read data.
 * </pre>
 */
ELP_STATUS HLC_MemDump(hl_instance_t *hlInst, uint8_t *Buffer, uint32_t *BufferSize);

/**
 * \details
 * The HLC_LogDump function is called to retrieve the firmware log data.
 *
 * Example code to store the log data to a file.
 * \code
 int  log_file   = 0;
 char *lbuf      = vmalloc(MAX_LOG_BUFFER);
 int  lsz        = MAX_LOG_BUFFER;
 int  append     = O_RDWR | O_CREAT;

 ELP_MEMSET(lbuf,0,MAX_LOG_BUFFER);

 if((log_file=open("./Firmware_LogDump.txt", append, 0666)) < 0)
 {
	fprintf(stderr, "failed to open log file.\n");
	exit 1;
 }

 if ((err=HLC_LogDump(hlInst, lbuf, &lsz)) == HL_SUCCESS)
 {
	write(log_file,lbuf,lsz);
	esm_log("Dumped %d bytes in file\n", lsz);
 }
 close(log_file);
 free(lbuf);
 * \endcode
 *
 * To read the log data, use the <I>log_viewer</I> tool.
 * \code
 log_viewer -i Firmware_LogDump.txt
 * \endcode
 *
 * \param [in] hlInst             Pointer to the session instance
 * \param [in] Buffer             Pointer to place the log data.
 * \param [out] BufferSize        Pointer to the Buffer size.
 *                                When calling, it is the size of the buffer.
 *                                On return it is the amount of log data copied into the buffer.
 *
 * \return
 * <pre>      #HL_SUCCESS                    Operation succeeded.
 *     #HL_INVALID_PARAMETERS         Invalid parameter instance supplied.
 *     #HL_BUFFER_TOO_SMALL           Input buffer is to small.
 *     #HL_DRIVER_DATA_READ_FAILED    Failed to read data.
 * </pre>
 */
ELP_STATUS HLC_LogDump(hl_instance_t *hlInst, uint8_t *Buffer, uint32_t *BufferSize);

/**
 * \details
 * The HLC_LogControl function enables or disables the logging on the firmware.\n
 * The following logging levels can be set:
 *                     - #HL_LOG_OFF - disables logging
 *                     - #HL_LOG_ON -  enables logs and set the log level as defined in the original configuration
 *                     - #HL_LOG_ON_NORMAL - set the normal log level
 *                     - #HL_LOG_ON_VERBOSE - set the verbose log level
 *                     - #HL_LOG_ON_DEBUG - set the debug log level
 * This function is a command function. @see \ref HL_BLOCK.
 *
 * \param [in] hlInst             Pointer to the session instance
 * \param [in] Cmd                Logging options:
 *                                - #HL_LOG_OFF
 *                                - #HL_LOG_ON
 *                                - #HL_LOG_ON_NORMAL
 *                                - #HL_LOG_ON_VERBOSE
 *                                - #HL_LOG_ON_DEBUG
 * \param [in] Size               Set to 0.
 * \param [in] blockingData       Either "0" or a pointer to hl_blocking_data_t for non-blocking or
 *                                blocking operation.
 *
 * \return
 * \copydetails HL_CMD_Error
 */
ELP_STATUS HLC_LogControl(hl_instance_t *hlInst, uint32_t Cmd, uint32_t Size,
						  hl_blocking_data_t *blockingData);
/**
 * @}
 */

/**
 * \defgroup SystemTests System tests
 * \ingroup HostLib
 * \brief Functions to perform global system tests.
 * @{
 */

/**
 * \details
 * The HLC_Load_Test_TCM function loads the <I>tcmtest</I> firmware image and verifies if the
 * Tightly Coupled Memory (TCM) test has passed or failed.
 *
 * \param [in] hlInst              Pointer to the session instance.
 * \param [in] Log                 Logging handle, as described in \ref SystemLoggingAPI.
 * \param [in] TCMTestFirmware     Pointer to the ESM firmware image.
 * \param [in] TCMTestFirmwareSize Size of the firmware image in bytes.
 * \param [in] HostDriver          Pointer to a #hl_driver_t type  (See HostLibTypes.h)
 * \param [in] pollingData         Pointer to a #hl_polling_info_t type (See HostLibTypes.h)

 * \return
 * <pre>    #HL_SUCCESS                          Operation succeeded including the memory test.
 *     #HL_NO_INSTANCE                      No instance provided.
 *     #HL_INVALID_PARAMETERS               Incorrect parameter was supplied.
 *     #HL_FAILED_TO_LOAD_CODE              \ref HL_Driver failed to load the firmware image.
 *     #HL_FAILED_TO_SET_CODE_ADDR          Failed to set the code address.
 *     #HL_FAILED_TO_SET_DATA_ADDR          Failed to set the data address.
 *     #HL_FAILED_TO_SET_VLD_BIT            Failed to set the hardware valid bit.
 *     #HL_DRIVER_HPI_READ_FAILED           Failed to read HPI register (mailbox P0 or P1).
 *     #HL_TCMTEST_FAILED                   Firmware reported that the memory test has failed.
 *     #HL_COMMAND_TIMEOUT                  Firmware did not report a final result before timeout.
 * </pre>
 */
ELP_STATUS HLC_Load_Test_TCM(hl_instance_t *hlInst, void *Log, uint8_t *TCMTestFirmware,
							 uint32_t TCMTestFirmwareSize, hl_driver_t *HostDriver,
							 hl_polling_info_t *pollingData);

/**
 * \details
 * The HLC_MeasureAccessLatency function is intended to measure ESM's access latency.
 *
 * The #HL_SUCCESS is returned if the measurement was correctly done and the result values are valid.\n
 * In this case, the buffer contains the following values:
 * - data[0] = Number of iterations
 * - data[1] = Total measurement delay in milliseconds
 * - data[2] = Minimum Latency in nanoseconds
 * - data[3] = Average Latency in nanoseconds
 * - data[4] = Maximum Latency in nanoseconds
 *
 * \param[in] hlInst             Pointer to the session instance
 * \param[in] blockingData       Either "0" or a pointer to hl_blocking_data_t for non-blocking or
 *                               blocking operation.
 * \param[in] n_iterations       Number of test iterations to be executed. It must be higher than 0 and
 * less than 128, otherwise #HL_INVALID_PARAMETERS is returned.
 * \param[in] data                Pointer to the data array, in which measurement results will be stored.
 * This array size must be greater or equal than 5, otherwise, something can go wrong.
 *
 * \return
 * \copydetails HL_CMD_Error
 */
ELP_STATUS HLC_MeasureAccessLatency(hl_instance_t *hlInst, hl_blocking_data_t *blockingData,
									int32_t n_iterations, uint32_t *data);
/**
 * @}
 */

#endif
