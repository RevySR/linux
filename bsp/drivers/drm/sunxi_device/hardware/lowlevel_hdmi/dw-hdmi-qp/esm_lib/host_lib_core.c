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
#include "HostLib.h"
#include "HostLib_package_version.h"
#include "elliptic_platform_specific_system_type.h"

/**
 * \details
 * This function loads the firmware image and boots the eCPU.
 * If the parameter \ref isFwTest is HL_TRUE, this function skips the part of
 * getting the configuration and setting the external base address. This parameter was introduced
 * here due the TCM testing firmware.
 *
 * \param [in] hlInst           Pointer to the session instance.
 * \param [in] Image            Pointer to the ESM firmware image.
 * \param [in] ImageSize        Size of the firmware image in bytes.
 * \param [in] isFwTest         Set HL_TRUE if the firmware to be loaded is for testing.
 * Set HL_FALSE otherwise.
 *
 * \return
 * <pre>    #HL_SUCCESS                          Operation succeeded.
 *     #HL_FAILED_TO_LOAD_CODE              \ref HL_Driver failed to load the firmware image.
 *     #HL_FAILED_TO_SET_CODE_ADDR          Failed to set the code address.
 *     #HL_FAILED_TO_SET_DATA_ADDR          Failed to set the data address.
 *     #HL_FAILED_TO_SET_VLD_BIT            Failed to set the hardware valid bit.
 *     #HL_GET_CONFIGURATION_FAILED         Failed to get configuration message from BOOT message.
 *     #HL_SET_EXT_BASE_ADDRESS_FAILED      Failed to set external base address.
 * </pre>
 */
ELP_STATUS hostlib_init_mem(hl_instance_t *hlInst, uint8_t *Image, uint32_t ImageSize,
							ELP_BOOL isFwTest);
ELP_STATUS hostlib_get_configuration(hl_instance_t *hlInst);
ELP_STATUS hostlib_get_config_offset(hl_instance_t *hlInst);
ELP_STATUS hostlib_set_external_base_address(hl_instance_t *hlInst);
ELP_STATUS hostlib_check_oob_status(hl_instance_t *hlInst, uint32_t *oob_reg);
ELP_STATUS hostlib_send_command(hl_instance_t *hlInst, uint32_t waitOnUserInterrupt,
								uint32_t waitOnUserException, hl_blocking_data_t *blockingData);

static uint8_t ARC_HEADER[16] = {0x00, 0x11, 0x22, 0x33, 0x44, 0x55, 0x66, 0x77, 0x88, 0x99,
								 0xaa, 0xbb, 0xcc, 0xdd, 0xee, 0xff};

#define TROOT_ARC_VERSION_SIZE_BYTE 8

static uint8_t RESERVE_BYTES[24] = {0};

static uint8_t ARC_FOOTER[16] = {0xff, 0xee, 0xdd, 0xcc, 0xbb, 0xaa, 0x99, 0x88, 0x77, 0x66,
								 0x55, 0x44, 0x33, 0x22, 0x11, 0x00};
//
// This function returns the Host Lib Version
//
uint16_t HLC_Version(void)
{
	return (uint16_t)((HL_VERSION_MAJOR << 8) | HL_VERSION_MINOR);
}

//
// Initialize the Firmware
//
ELP_STATUS HLC_Initialize(hl_instance_t *hlInst, void *Log, uint8_t *Image, uint32_t ImageSize,
						  hl_driver_t *HostDriver, hl_polling_info_t *pollingData)
{
	ELP_STATUS err;
	ELP_REG_TYPE reg;

	if ((hlInst == 0) || (HostDriver == 0))
		return HL_NO_INSTANCE;

	ELP_MEMSET(hlInst, 0, sizeof(hl_instance_t));
	hlInst->log = Log;
	hlInst->driver = HostDriver;
	hlInst->cfg.cfg_start_offset = 0;
	hlInst->ctrl_flag = 0;
	err = HL_SUCCESS;

	HL_GET_POLL_INSTANCE(hlInst) = pollingData;

	ELP_MEMSET(&hlInst->mb.cmd, 0, sizeof(hl_command_t));

	//// Initialize the Mutex
	ELP_MUTEX_INIT(&hlInst->notify_mutex, 1); /* a '1' indicates that interrupt locking is enabled */

	if (!Image || !ImageSize)
		return HL_INVALID_PARAMETERS;

	// Read the VERSION_0 register
	err = hlInst->driver->hpi_read(hlInst->driver->instance,
				HL_HPI_VERSION_0_REG, &reg);
	if ((err) != HL_DRIVER_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err)
		return HL_DRIVER_HPI_READ_FAILED;
	}

	if (((reg & TROOT_REG_HPI_VERSION_0_MAJOR_MASK) >> TROOT_REG_HPI_VERSION_0_MAJOR_BIT) >= 3)
		hlInst->fpga = HL_FPGA_ARC;
	else
		hlInst->fpga = HL_FPGA_ENSILICA;

	err = hostlib_Verify_Firmware(hlInst, Image, ImageSize);
	if ((err) != HL_SUCCESS) {
		esm_log("HL_Verify_Firmware failed \n");
		return err;
	}

	// Load the firmware image and size and wait for BOOT
	err = hostlib_init_mem(hlInst, Image, ImageSize, HL_FALSE);
	if (err != HL_SUCCESS) {
		esm_log("hostlib_init_mem failed");
		return err;
	}

	// Get configuration data
	return hostlib_get_configuration(hlInst);
}

//
// Test the Tightly Coupled Memory (TCM). GRIF-855
//
ELP_STATUS HLC_Load_Test_TCM(hl_instance_t *hlInst, void *Log, uint8_t *TCMTestFirmware,
							 uint32_t TCMTestFirmwareSize, hl_driver_t *HostDriver,
							 hl_polling_info_t *pollingData)
{
	ELP_STATUS err;
	uint32_t reg, fw_status, debugInfo;
	int32_t hl_timeout;
	reg = 0;
	err = 0;

	if ((hlInst == 0) || (HostDriver == 0))

		return HL_NO_INSTANCE;

	if (!TCMTestFirmware || !TCMTestFirmwareSize)
		return HL_INVALID_PARAMETERS;

	ELP_MEMSET(hlInst, 0, sizeof(hl_instance_t));
	hlInst->log = Log;
	hlInst->driver = HostDriver;
	hlInst->cfg.cfg_start_offset = 0;
	hlInst->ctrl_flag = 0;
	err = HL_SUCCESS;

	HL_GET_POLL_INSTANCE(hlInst) = pollingData;
	ELP_MUTEX_INIT(&hlInst->notify_mutex, 1); /* a '1' indicates that interrupt locking is enabled */

	// Load the firmware image and size and boot eCPU
	err = hostlib_init_mem(hlInst, TCMTestFirmware, TCMTestFirmwareSize, HL_TRUE);
	if (err != HL_SUCCESS) {
		esm_log("hostlib_init_mem failed");
		return err;
	}

	// Poll mailbox registers to know memory test status
	fw_status = 0;
	hl_timeout = HL_GET_TIMEOUT(hlInst);
	while (hl_timeout && (((fw_status & 0x3) != 0x2) && ((fw_status & 0x3) != 0x3))) {
		if (HL_READ_HPI_REG(HL_HPI_ERR_STAT_REG, &reg) != HL_DRIVER_SUCCESS) {
			HL_ERROR_DESCRIPTION(hlInst, hlInst->status);
			return HL_DRIVER_HPI_READ_FAILED;
		}

		if (reg != fw_status) {
			fw_status = reg;
			if (HL_READ_HPI_REG(HL_HPI_OOB_STAT_REG, &debugInfo) != HL_DRIVER_SUCCESS) {
				HL_ERROR_DESCRIPTION(hlInst, hlInst->status);
				return HL_DRIVER_HPI_READ_FAILED;
			}

			reg = (reg >> 2) & 0x7;
			switch (reg) {
			case 0:
				switch ((fw_status >> 5) & 0x7) {
				case 6:
					esm_log("TCM Size: 32KB");
					break;
				case 7:
					esm_log("TCM Size: 48KB");
					break;
				default:
					esm_log("TCM Size code: %d", (fw_status >> 5) & 0x7);
					break;
				}
				break;
			case 1:
				esm_log(
					"Data Bus Wiring Tested: \t\t\tERR_STAT: 0x%08x\tOOB_STAT: 0x%08x", fw_status,
					debugInfo);
				break;
			case 2:
				esm_log(
					"Address Bus Wiring Tested: \t\t\tERR_STAT: 0x%08x\tOOB_STAT: 0x%08x",
					fw_status, debugInfo);
				break;
			case 3:
				esm_log(
					"Nibbles 32-bit Tested: \t\t\tERR_STAT: 0x%08x\tOOB_STAT: 0x%08x", fw_status,
					debugInfo);
				break;
			case 4:
				esm_log(
					"Device Memory (all positions) Tested: \tERR_STAT: 0x%08x\tOOB_STAT: 0x%08x",
					fw_status, debugInfo);
				break;
			default:
				esm_log("Unknown Memory Test: \tERR_STAT: 0x%08x\tOOB_STAT: 0x%08x",
					   fw_status, debugInfo);
				break;
			}
		}
		ELP_MSLEEP((HL_GET_SLEEP(hlInst)));
		hl_timeout -= HL_GET_SLEEP(hlInst);
	}

	reg = fw_status & 0x3;
	if (reg == 0x2) {
		esm_log("TEST PASSED!\tERR_STAT: 0x%08x\tOOB_STAT: 0x%08x", fw_status,
			   debugInfo);
		return HL_SUCCESS;
	} else if (reg == 0x3) {
		esm_log("TEST FAILED!\tERR_STAT: 0x%08x\tOOB_STAT: 0x%08x", fw_status,
			   debugInfo);
	} else if (!hl_timeout) {
		if (HL_READ_HPI_REG(HL_HPI_ERR_STAT_REG, &fw_status) != HL_DRIVER_SUCCESS) {
			HL_ERROR_DESCRIPTION(hlInst, hlInst->status);
			return HL_DRIVER_HPI_READ_FAILED;
		}
		if (HL_READ_HPI_REG(HL_HPI_OOB_STAT_REG, &debugInfo) != HL_DRIVER_SUCCESS) {
			HL_ERROR_DESCRIPTION(hlInst, hlInst->status);
			return HL_DRIVER_HPI_READ_FAILED;
		}
		esm_log("TEST FAILED!\tERR_STAT: 0x%08x\tOOB_STAT: 0x%08x", fw_status,
			   debugInfo);
		return HL_COMMAND_TIMEOUT;
	}
	return HL_TCMTEST_FAILED;
}

//
// Validate a MB Command request
//
ELP_STATUS HLC_ValidateResponse(hl_instance_t *hlInst, uint8_t *errType, int32_t *errFW,
								hl_ex_status_t *exStatus)
{
	uint32_t reg_value;
	ELP_STATUS err;
	hl_ex_status_t ex_status;

	if (hlInst == 0 || errType == 0)
		return HL_INVALID_PARAMETERS;

	/// LOCK
	ELP_MUTEX_LOCK(hlInst->notify_mutex);

	reg_value = 0;
	(*errType) = HL_ERROR_TYPE_NOT_SET;
	(*errFW) = HL_FW_SUCCESS;
	err = HL_SUCCESS;

	/* zero out status register */
	ELP_MEMSET(&ex_status, 0, sizeof(hl_ex_status_t));

	// Set error if MB response returned an error from the FW
	if (HL_GET_NOTIFY_RETURNCODE(hlInst) == HL_NOTIFY_ERR_MB_STATUS_DETECTED) {
		(*errType) = HL_ERROR_TYPE_MB_RESPONSE;
		(*errFW) = HL_GET_MB_STATUS_P0(hlInst);
		err = HL_MB_FAILED;
		HL_ERROR_DESCRIPTION(hlInst, (*errFW));
		goto DONE_MB_ERR;
	}

	// Set error if no MB response was received but is expected
	if (((HL_GET_INTERRUPT_RECD(hlInst) & HL_HPI_HOST_IRQ_STAT_MB_MSG_BIT) ==
		 HL_HPI_HOST_IRQ_STAT_MB_MSG_BIT) &&
		(HL_NOTIFY_GET_MB_RECD(hlInst) == 0)) {
		(*errType) = HL_ERROR_TYPE_MB_NO_RESPONSE;
		err = HL_MB_FAILED;
		HL_ERROR_DESCRIPTION(hlInst, HL_NOTIFY_GET_MB_RECD(hlInst));
		goto DONE;
	}

	// Set error if the return code was not successful from the process notification function
	if (HL_GET_NOTIFY_RETURNCODE(hlInst) != HL_NOTIFY_OK) {
		(*errType) = HL_ERROR_TYPE_MBCMD_PROC_FAILED;
		err = HL_FAILED;
		HL_ERROR_DESCRIPTION(hlInst, HL_GET_NOTIFY_RETURNCODE(hlInst))
		goto DONE;
	}

	// If a MB response command was received, validate the response
	if (HL_NOTIFY_GET_MB_RECD(hlInst) == 1) {
		// Set error if unable to read the mb Ctrl register.
		if (HL_READ_HPI_REG(HL_HPI_CPU_MB_CTRL_REG, &reg_value) != HL_DRIVER_SUCCESS) {
			(*errType) = HL_ERROR_TYPE_UNKNOWN;
			err = HL_FAILED;
			HL_ERROR_DESCRIPTION(hlInst, HL_GET_NOTIFY_RETURNCODE(hlInst))
			goto DONE;
		}
		// Set error if the MB response event is not the same as the request
		if (HL_GET_CMD_EVENT(reg_value) != hlInst->mb.cmd.event) {
			(*errType) = HL_ERROR_TYPE_MBCMD_EVENT_MISMATCH;
			err = HL_REQ_RESP_MISMATCH;
			HL_ERROR_DESCRIPTION(hlInst, HL_GET_CMD_EVENT(reg_value))
			goto DONE;
		}
		// Set error if application ID of the sender does not match request
		if (HL_GET_CMD_AUID(reg_value) != (hlInst->mb.cmd.id & HL_CMD_AUID_MASK)) {
			(*errType) = HL_ERROR_TYPE_MBCMD_EVENT_MISMATCH;
			;
			err = HL_REQ_RESP_MISMATCH;
			HL_ERROR_DESCRIPTION(hlInst, HL_GET_CMD_AUID(reg_value))
			goto DONE;
		}
	}

DONE:
	if ((HL_GET_INTERRUPT_RECD(hlInst) & HL_IRQ_STATUS_BITS) == HL_IRQ_STATUS_BITS) {
		err = HLC_ReadStatusRegisters(hlInst, &ex_status);
		if (err != HL_SUCCESS) {
			HL_ERROR_DESCRIPTION(hlInst, err);
			err = HL_FAILED_RD_STATUS_REGISTER;
			goto END;
		}
	}

	if (HL_GET_USER_INTERRUPT(hlInst) != 0) {
		// esm_log("HL_GET_EXAUID(&ex_status) [0x%x]", HL_GET_EXAUID(&ex_status));
		// esm_log("(hlInst->mb.cmd.id & HL_CMD_AUID_MASK) [0x%x]",
		//           (hlInst->mb.cmd.id & HL_CMD_AUID_MASK))

		/* We are expecting the STATUS read */
		if (HL_GET_EXAUID(&ex_status) != (hlInst->mb.cmd.id & HL_CMD_AUID_MASK)) {
			err = HL_BAD_AUID;
		} else if (HL_GET_USER_EXCEPTIONFLAG_REG(hlInst) != HL_UNDEFINED_EXCEPTION_FLAG) {
			if (HL_GET_EXFLAG(&ex_status) != HL_GET_USER_EXCEPTIONFLAG_REG(hlInst))
				err = HL_FAILED_INVALID_EXCEPTION;
			else if (HL_GET_EXDATA(&ex_status) != HL_FW_SUCCESS)
				err = HL_FAILED_INVALID_EXCEPTION_VAL;
		}
	}

	// If an exception status buffer is supplied then copy into
	if (exStatus != 0)
		ELP_MEMCPY(exStatus, &ex_status, sizeof(hl_ex_status_t));

DONE_MB_ERR:
	// Clear HPI the interrupt status register
	// Clear the request masks
	HL_SET_INTERRUPT_REQ(hlInst, 0);
	HL_SET_INTERRUPT_RECD(hlInst, 0);
	HL_SET_USER_INTERRUPT(hlInst, 0);
	HL_SET_NOTIFY_RETURNCODE(hlInst, 0);
	HL_SET_USER_EXCEPTIONFLAG_REG(hlInst, HL_UNDEFINED_EXCEPTION_FLAG);
	HL_NOTIFY_CLR_MB_RECD(hlInst);

END:
	/// UNLOCK
	ELP_MUTEX_UNLOCK(hlInst->notify_mutex);
	return err;
}

//
// Called by a Customer Handler to determine if the monitored interrupts have triggered
//
ELP_BOOL HLC_ProcessNotification(hl_instance_t *hlInst)
{
	uint32_t iMask;
	uint32_t unhandled_bit_mask;
	ELP_BOOL err;

	err = HL_FALSE;
	iMask = 0;
	unhandled_bit_mask = -1;
	HL_SET_NOTIFY_RETURNCODE(hlInst, HL_NOTIFY_OK);

	/// LOCK
	ELP_MUTEX_LOCK(hlInst->notify_mutex);

	// Read the interrupt status register
	if (HL_READ_HPI_REG(HL_HPI_HOST_IRQ_STAT_REG, &HL_GET_INTERRUPT_REG(hlInst)) != HL_DRIVER_SUCCESS) {
		HL_SET_NOTIFY_RETURNCODE(hlInst, HL_NOTIFY_ERR_READ_INTERRUPT_STATUS);
		err = HL_TRUE;
		goto DONE;
	}

	// Get the interrupts that triggered within the requested bit mask
	iMask = HL_GET_INTERRUPT_REG(hlInst) & HL_GET_INTERRUPT_REQ(hlInst);
	// Keep a record of the total expected interrupts that occur
	HL_SET_INTERRUPT_RECD(hlInst, (HL_GET_INTERRUPT_RECD(hlInst) | iMask));

	// esm_log("iMask [0x%x]", iMask)

	// Clear any requested interrupts that came in
	if (iMask > 0) {
		// Set notification ret code then DONE processing
		if (hlInst->driver->hpi_write(hlInst->driver->instance, HL_HPI_HOST_IRQ_STAT_REG,
									  iMask) != HL_DRIVER_SUCCESS) {
			HL_SET_NOTIFY_RETURNCODE(hlInst, HL_NOTIFY_ERR_CLEAR_USR_INTERRUPT);
			err = HL_TRUE;
			goto DONE;
		}
	}

	// If MB interrupt detected, get the msg data parameters and set the MB OWN
	// if this is an unexpected interrupt an error will be set at DONE, the OWNship is still set
	if ((HL_GET_INTERRUPT_REG(hlInst) & HL_HPI_HOST_IRQ_STAT_MB_MSG_BIT) ==
		HL_HPI_HOST_IRQ_STAT_MB_MSG_BIT) {
		if ((iMask & HL_HPI_HOST_IRQ_STAT_MB_MSG_BIT) == HL_HPI_HOST_IRQ_STAT_MB_MSG_BIT) {
			HL_NOTIFY_SET_MB_RECD(hlInst);
		} else {
			HL_NOTIFY_CLR_MB_RECD(hlInst);
		}

		// Set notification ret code then DONE processing if unable to set OWN
		if (hlInst->driver->hpi_write(hlInst->driver->instance,
									  HL_HPI_CPU_MB_OWN_REG, 1) != HL_DRIVER_SUCCESS) {
			HL_SET_NOTIFY_RETURNCODE(hlInst, HL_NOTIFY_ERR_SETTING_MB_OWNERSHIP);
			err = HL_TRUE;
			goto DONE;
		}

		// Set notification ret code then DONE processing if unable to read the MB status P0
		if (HL_READ_HPI_REG(HL_HPI_CPU_MB_P0_REG, &hlInst->mb.resp[0]) != HL_DRIVER_SUCCESS) {
			HL_SET_NOTIFY_RETURNCODE(hlInst, HL_NOTIFY_ERR_READING_MB_P0);
			err = HL_TRUE;
			goto DONE;
		}

		// Set notification ret code then DONE processing if the MB status contains a tRoot error
		if (HL_READ_HPI_REG(HL_HPI_CPU_MB_P1_REG, &hlInst->mb.resp[1]) != HL_DRIVER_SUCCESS) {
			HL_SET_NOTIFY_RETURNCODE(hlInst, HL_NOTIFY_ERR_READING_MB_P1);
			err = HL_TRUE;
			goto DONE;
		}

		// Set notification ret code then DONE processing if unable to read MB P1
		if (hlInst->mb.resp[0] != HL_FW_SUCCESS) {
			HL_SET_NOTIFY_RETURNCODE(hlInst, HL_NOTIFY_ERR_MB_STATUS_DETECTED);
			err = HL_TRUE;
			goto DONE;
		}
	}

	// Check if any base user interrupts occurred and clear the bits
	// Set notification ret code then DONE processing ONLY if unable to write to register
	unhandled_bit_mask = (HL_GET_INTERRUPT_REG(hlInst) & HL_IRQ_BASEUSR_BITS) &
						 (~(iMask & HL_IRQ_BASEUSR_BITS));

	// esm_log("unhandled_bit_mask [0x%x]", unhandled_bit_mask)
	// esm_log("HL_IRQ_BASEUSR_BITS [0x%x]", HL_IRQ_BASEUSR_BITS)
	// esm_log("~(iMask & HL_IRQ_BASEUSR_BITS) [0x%x]", ~(iMask & HL_IRQ_BASEUSR_BITS))

	if (unhandled_bit_mask != 0) {
		if (hlInst->driver->hpi_write(hlInst->driver->instance,
									  HL_HPI_HOST_IRQ_STAT_REG, unhandled_bit_mask) != HL_DRIVER_SUCCESS) {
			HL_SET_NOTIFY_RETURNCODE(hlInst, HL_NOTIFY_ERR_CLEAR_BASE_INTERRUPT);
			err = HL_TRUE;
			goto DONE;
		}
	}

	// If all requested interrupts detected, we are DONE processing
	if (HL_GET_INTERRUPT_REQ(hlInst) == HL_GET_INTERRUPT_RECD(hlInst)) {
		err = HL_TRUE;
	}

DONE:
	// esm_log("HL_GET_INTERRUPT_REG [0x%x]", HL_GET_INTERRUPT_REG(hlInst))
	// esm_log("HL_GET_INTERRUPT_REQ [0x%x]", HL_GET_INTERRUPT_REQ(hlInst))
	// esm_log("HL_GET_INTERRUPT_RECD [0x%x]", HL_GET_INTERRUPT_RECD(hlInst))

	//// UNLOCK
	ELP_MUTEX_UNLOCK(hlInst->notify_mutex);

	return err;
}

//
// Read status registers
//
ELP_STATUS HLC_ReadStatusRegisters(hl_instance_t *hlInst, hl_ex_status_t *exStatus)
{
	uint32_t reg;

	if (hlInst == 0 || exStatus == 0) {
		return HL_INVALID_PARAMETERS;
	}

	// Read the ERR Status register
	if (HL_READ_HPI_REG(HL_HPI_ERR_STAT_REG, &reg) != HL_DRIVER_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, hlInst->status)
		return HL_DRIVER_HPI_READ_FAILED;
	}

	// Translate register
	HL_SET_EXREGV(exStatus, reg);
	HL_SET_EXFLAG(exStatus, HL_EXCEPTION_GET_EFLAG(reg));
	HL_SET_EXAUID(exStatus, HL_EXCEPTION_GET_AUID(reg));
	HL_SET_EXTYPE(exStatus, HL_EXCEPTION_GET_TYPE(reg));

	reg = 0;
	// Read the OOB Status register
	if (HL_READ_HPI_REG(HL_HPI_OOB_STAT_REG, &reg) != HL_DRIVER_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, hlInst->status)
		return HL_DRIVER_HPI_READ_FAILED;
	}

	HL_GET_EXDATA(exStatus) = reg;

	// Clear the bits if they are set
	if (hlInst->driver->hpi_write(hlInst->driver->instance, HL_HPI_HOST_IRQ_STAT_REG,
								  (HL_HPI_HOST_IRQ_STAT_ERR_BIT | HL_HPI_HOST_IRQ_STAT_OOB_BIT)) !=
		HL_DRIVER_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, (HL_HPI_HOST_IRQ_STAT_ERR_BIT | HL_HPI_HOST_IRQ_STAT_OOB_BIT))
		return HL_DRIVER_HPI_WRITE_FAILED;
	}

	return HL_SUCCESS;
}

//
// Copies into buffer all memory sections.
//
ELP_STATUS HLC_MemDump(hl_instance_t *hlInst, uint8_t *Buffer, uint32_t *BufferSize)
{
	uint32_t totalmem = 0;

	if (hlInst == 0 || Buffer == 0 || BufferSize == 0 || *BufferSize == 0) {
		return HL_INVALID_PARAMETERS;
	}

	totalmem = hlInst->mem_cfg.config_memory_size +
			   hlInst->mem_cfg.mb_memory_size +
			   hlInst->mem_cfg.gpio_memory_size +
			   hlInst->mem_cfg.except_memory_size +
			   hlInst->mem_cfg.log_memory_size +
			   hlInst->mem_cfg.sysinfo_memory_size;

	if (*BufferSize >= totalmem) {
		(*BufferSize) = totalmem;
	} else {
		return HL_BUFFER_TOO_SMALL;
	}

	return hostlib_access_data_memory(hlInst, Buffer, hlInst->mem_cfg.config_memory_offset, (*BufferSize), 0);
}

//
// Copies in a buffer the current logs.
//
ELP_STATUS HLC_LogDump(hl_instance_t *hlInst, uint8_t *Buffer, uint32_t *BufferSize)
{
	if (hlInst == 0 || Buffer == 0 || BufferSize == 0 || *BufferSize == 0) {
		return HL_INVALID_PARAMETERS;
	}

	if (*BufferSize >= hlInst->mem_cfg.log_memory_size) {
		(*BufferSize) = hlInst->mem_cfg.log_memory_size;
	} else {
		return HL_BUFFER_TOO_SMALL;
	}

	return hostlib_access_data_memory(hlInst, Buffer, hlInst->mem_cfg.log_memory_offset, (*BufferSize), 0);
}

//
// Interrupt enable/disable functions
//
ELP_STATUS HLC_EnableDisableInterrupts(hl_instance_t *hlInst, uint32_t mask, uint8_t operationFlag)
{
	uint32_t irq_bit_mask = 0;
#ifdef IRQ_SUPPORT
	uint8_t i;
#else
	(void)mask;
	(void)operationFlag;
#endif

	if (hlInst == 0) {
		return HL_NO_INSTANCE;
	}

#ifdef IRQ_SUPPORT
	for (i = 0; i < hlInst->cfg.num_apps; i++) {
		irq_bit_mask |= hlInst->cfg.entries[i].hpiint_map_mask;
	}
	irq_bit_mask |= HL_IRQ_STATUS_BITS | HL_IRQ_MBCMD_BITS;

	switch (operationFlag) {
	case HL_IRQ_ENABLE_ALL:
		irq_bit_mask |= HL_HPI_IRQ_GLB_EN_BIT;
		break;
	case HL_IRQ_DISABLE_ALL:
		irq_bit_mask = 0;
		break;

	case HL_IRQ_ENABLE_MASK:
		irq_bit_mask = (((~irq_bit_mask) | mask) & irq_bit_mask) | HL_HPI_IRQ_GLB_EN_BIT;
		break;

	case HL_IRQ_DISABLE_MASK:
		irq_bit_mask = (~mask) | irq_bit_mask | HL_HPI_IRQ_GLB_EN_BIT;
		break;

	default:
		return HL_INVALID_PARAMETERS;
		break;
	}
#endif

	if (hlInst->driver->hpi_write(hlInst->driver->instance, HL_HP_IRQ_EN,
								  irq_bit_mask) != HL_DRIVER_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, irq_bit_mask)
		return HL_DRIVER_HPI_WRITE_FAILED;
	}

	return HL_SUCCESS;
}

//
// Reload the configuration data from tRoot
//
ELP_STATUS HLC_ReloadConfiguration(hl_instance_t *hlInst, void *Log, hl_driver_t *HostDriver,
								   hl_polling_info_t *pollingData)
{
	ELP_STATUS err;
	uint32_t reg;

	if ((hlInst == 0) || (HostDriver == 0)) {
		return HL_NO_INSTANCE;
	}

	hlInst->log = Log;
	hlInst->driver = HostDriver;
	err = HL_SUCCESS;

	HL_GET_POLL_INSTANCE(hlInst) = pollingData;

	ELP_MEMSET(&hlInst->mb.cmd, 0, sizeof(hl_command_t));

	//// Initialize Mutex
	ELP_MUTEX_INIT(&hlInst->notify_mutex, 1); /* a '1' indicates that interrupt locking is enabled */

	// send BOOT REQ to get the config offset
	hlInst->mb.cmd.id = HL_BASE_SYSTEM_AUID;
	hlInst->mb.cmd.event = TROOT_CMD_SYSTEM_BOOT_REQ;
	hlInst->mb.cmd.num_req_parms = 0;

	// Initialize the values
	HL_SET_INTERRUPT_REQ(hlInst, 0);
	HL_SET_INTERRUPT_RECD(hlInst, 0);
	HL_SET_USER_INTERRUPT(hlInst, 0);
	HL_SET_USER_EXCEPTIONFLAG_REG(hlInst, HL_UNDEFINED_EXCEPTION_FLAG);
	HL_NOTIFY_CLR_MB_RECD(hlInst);
	HL_SET_NOTIFY_RETURNCODE(hlInst, HL_DRIVER_SUCCESS);

	err = hostlib_send_command(hlInst, 0, 0, 0);
	if (err != HL_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err);
		return err;
	}

	err = hostlib_get_config_offset(hlInst);

	if (err == HL_SUCCESS) {
		// Read the VERSION_0 register
		err = hlInst->driver->hpi_read(hlInst->driver->instance, HL_HPI_VERSION_0_REG, &reg);
		if (err != HL_DRIVER_SUCCESS) {
			HL_ERROR_DESCRIPTION(hlInst, err)
			return HL_DRIVER_HPI_READ_FAILED;
		}

		// Get configuration data
		if ((HL_MODEL_GET_EPN_MAJOR(reg) == HL_MODEL0_EPN_MAJOR) &&
			(HL_MODEL_GET_EPN_MINOR(reg) == HL_MODEL0_EPN_MINOR) &&
			(HL_MODEL_GET_MAJOR_MINOR(reg) == HL_MODEL0_MAJOR_MINOR)) {
			/* Supports TROOT MODEL0. */
			HL_CTRLFLAG_DISABLE_FLAG(hlInst->ctrl_flag, HL_CTRLFLAG_INTERNAL_REGISTER_DEFN);
		} else {
			HL_CTRLFLAG_ENABLE_FLAG(hlInst->ctrl_flag, HL_CTRLFLAG_INTERNAL_REGISTER_DEFN);
		}

		return hostlib_get_configuration(hlInst);
	}

	return err;
}

//
// Kill/Abort
//
ELP_STATUS HLC_Kill(hl_instance_t *hlInst, uint32_t controlFlag)
{
	int32_t data;
	// coverity error check for intialization
	uint32_t reg = 0;
	ELP_STATUS err;

	if (hlInst == 0) {
		return HL_NO_INSTANCE;
	}

	err = HL_SUCCESS;

	// Disable interrupts Here also
	HLC_EnableDisableInterrupts(hlInst, 0, HL_IRQ_DISABLE_ALL);

	if (controlFlag == HL_KILL_SESSION) {
		hlInst->mb.cmd.id = HL_BASE_SYSTEM_AUID;
		hlInst->mb.cmd.event = TROOT_CMD_SYSTEM_ON_EXIT_REQ;
		hlInst->mb.cmd.num_req_parms = 0;

		err = hostlib_send_command(hlInst, 0, 0, 0);
		if (err != HL_SUCCESS) {
			HL_ERROR_DESCRIPTION(hlInst, err)
			err = HL_FAILED;
			goto DONE;
		}

		// Poll for the expected status flag for a KILL command
		data = HL_GET_TIMEOUT(hlInst);
		while ((data > 0) &&
			   (HL_EXCEPTION_GET_EFLAG(reg) != TROOT_SYSEXCEPT_ON_EXIT) &&
			   err == HL_SUCCESS) {
			ELP_MSLEEP((HL_GET_SLEEP(hlInst)));
			data -= HL_GET_SLEEP(hlInst);

			// Read the Error Status Status register
			if (HL_READ_HPI_REG(HL_HPI_ERR_STAT_REG, &reg) != HL_DRIVER_SUCCESS) {
				HL_ERROR_DESCRIPTION(hlInst, HL_DRIVER_HPI_READ_FAILED)
				err = HL_DRIVER_HPI_READ_FAILED;
			}
		}

		// Read the interrupt status register
		if (HL_READ_HPI_REG(HL_HPI_HOST_IRQ_STAT_REG,
							&HL_GET_INTERRUPT_REG(hlInst)) != HL_DRIVER_SUCCESS) {
			HL_SET_NOTIFY_RETURNCODE(hlInst, HL_NOTIFY_ERR_READ_INTERRUPT_STATUS);
			err = HL_DRIVER_HPI_READ_FAILED;
			goto DONE;
		}

		// Set notification ret code then DONE processing
		if (hlInst->driver->hpi_write(hlInst->driver->instance, HL_HPI_HOST_IRQ_STAT_REG,
									  HL_GET_INTERRUPT_REG(hlInst)) != HL_DRIVER_SUCCESS) {
			HL_SET_NOTIFY_RETURNCODE(hlInst, HL_NOTIFY_ERR_CLEAR_USR_INTERRUPT);
			err = HL_DRIVER_HPI_WRITE_FAILED;
			goto DONE;
		}

		if (data == 0) {
			HL_ERROR_DESCRIPTION(hlInst, 0)
			err = HL_COMMAND_TIMEOUT;
		}
	}
DONE:
	/// Destroy the mutex
	ELP_MUTEX_DESTROY(hlInst->notify_mutex);

	return err;
}

ELP_STATUS HostLib_GetRawExceptionTable(hl_instance_t *hlInst, uint8_t *hl_exception_table,
										uint32_t *hl_exception_table_size)
{
	ELP_STATUS err;

	if ((hlInst == 0) ||
		(hl_exception_table == 0) ||
		(hl_exception_table_size == 0)) {
		return HL_NO_INSTANCE;
	}

	err = HL_SUCCESS;

	if ((*hl_exception_table_size) < hlInst->mem_cfg.except_memory_size) {
		return HL_INVALID_PARAMETERS;
	}
	err = hlInst->driver->data_read(hlInst->driver->instance,
										 hlInst->mem_cfg.except_memory_offset,
										 hl_exception_table,
										 hlInst->mem_cfg.except_memory_size);
	if (err != HL_DRIVER_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err)
		return HL_FAILED_TO_RD_EXCEPTION_TABLE;
	}

	return HL_SUCCESS;
}

ELP_STATUS HostLib_Read_ExceptionHistory(hl_instance_t *hlInst,
										 hl_auid auid,
										 hl_exception_history *hl_hist_table,
										 uint32_t hl_hist_table_size,
										 uint32_t *hl_hist_table_cnt)
{
	ELP_STATUS err;
	uint8_t exception_table[MAX_BASE_CONFIG * 2];
	uint32_t exception_table_size;
	hl_except_info info;

	if ((hlInst == 0) ||
		(hl_hist_table == 0) ||
		(hl_hist_table_cnt == 0) ||
		(hl_hist_table_size == 0)) {
		return HL_NO_INSTANCE;
	}

	err = HL_SUCCESS;
	exception_table_size = sizeof(exception_table);

	ELP_MEMSET(exception_table, 0, sizeof(exception_table));
	ELP_MEMSET(&info, 0, sizeof(hl_except_info));

	err = HostLib_GetRawExceptionTable(hlInst, exception_table,
											&exception_table_size);
	if (err != HL_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err)
		return HL_FAILED_TO_RD_EXCEPTION_TABLE;
	}

	// ELP_DUMP(hlInst->log, "exception_table", exception_table, hlInst->cfg.bcfg.except_memory_size);
	err = troot_except_table_read_hl(exception_table,
										  0,
										  &(hlInst->cfg.entries[0]),
										  hlInst->cfg.num_apps,
										  (uint8_t)auid,
										  &info,
										  hl_hist_table,
										  hl_hist_table_size,
										  hl_hist_table_cnt);
	if (err != TROOT_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err)
		err = HL_FAILED_TO_PARSE_EXCEPTION_TABLE;
	}

	return err;
}

ELP_STATUS HostLib_CheckAppInterrupt(hl_instance_t *hlInst, hl_auid auid)
{
	hl_sysinfo_entry *app;
	uint32_t hpi_stat_reg;

	if (hlInst == NULL) {
		return HL_NO_INSTANCE;
	}

	hpi_stat_reg = 0;

	/* Search for app data. */
	app = hostlib_find_auid(hlInst, auid);
	if (app == NULL) {
		return HL_BAD_AUID;
	}

	// Read the interrupt status register
	if (HL_READ_HPI_REG(HL_HPI_HOST_IRQ_STAT_REG, &hpi_stat_reg) != HL_DRIVER_SUCCESS) {
		HL_SET_NOTIFY_RETURNCODE(hlInst, HL_NOTIFY_ERR_READ_INTERRUPT_STATUS);
		return HL_DRIVER_HPI_READ_FAILED;
	}

	// ELP_INFO3(hlInst->log, "Mon:0x%x 0x%x 0x%x", hpi_stat_reg, auid, app->hpiint_map_mask);

	// Only set the user request interrupt
	hpi_stat_reg &= app->hpiint_map_mask;

	if (hpi_stat_reg == 0) {
		// it means interrupt is not set
		return HL_CONTINUE;
	}

	if (hlInst->driver->hpi_write(hlInst->driver->instance, HL_HPI_HOST_IRQ_STAT_REG,
								  hpi_stat_reg) != HL_DRIVER_SUCCESS) {
		HL_SET_NOTIFY_RETURNCODE(hlInst, HL_NOTIFY_ERR_CLEAR_USR_INTERRUPT);
		return HL_DRIVER_HPI_WRITE_FAILED;
	}

	return HL_TRUE;
}

// Internal Functions
//
// Send Command to the Firmware
//
ELP_STATUS hostlib_send_command(hl_instance_t *hlInst, uint32_t waitOnUserInterrupt,
								uint32_t waitOnUserException, hl_blocking_data_t *blockingData)
{
	ELP_STATUS err = HL_SUCCESS;
	uint32_t hpiCmd = 0;

	if (hlInst == 0) {
		return HL_INVALID_PARAMETERS;
	}

	//// LOCK
	ELP_MUTEX_LOCK(hlInst->notify_mutex);

	// If interrupt request is not in progress
	if (HL_GET_INTERRUPT_RECD(hlInst) == 0) {
		// Clear the MB parameter values in the instance
		HL_GET_MB_STATUS_P0(hlInst) = 0;
		HL_GET_MB_DATA_P1(hlInst) = 0;
		HL_NOTIFY_CLR_MB_RECD(hlInst);

		// Set the user request interrupt
		waitOnUserInterrupt &= HL_API_HOST_IRQ_STAT_USER_DEFINED;
		HL_SET_USER_INTERRUPT(hlInst, waitOnUserInterrupt);
		HL_SET_USER_EXCEPTIONFLAG_REG(hlInst, waitOnUserException);

		// Add any other expected interrupts that should occur on successful completion
		if (waitOnUserInterrupt) {
			// we need to check the HL_IRQ_STATUS_BITS at the end of the command
			HL_SET_INTERRUPT_REQ(hlInst, (HL_IRQ_MBCMD_BITS | HL_IRQ_STATUS_BITS | waitOnUserInterrupt));
		} else {
			HL_SET_INTERRUPT_REQ(hlInst, (HL_IRQ_MBCMD_BITS));
		}
	} else {
		err = HL_COMMAND_REQ_IN_PROGRESS;
	}

	// clear the interrupts before starting
	if (hlInst->driver->hpi_write(hlInst->driver->instance, HL_HPI_HOST_IRQ_STAT_REG,
								  (HL_IRQ_MBCMD_BITS | HL_IRQ_STATUS_BITS |
								   waitOnUserInterrupt)) != HL_DRIVER_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, HL_DRIVER_HPI_WRITE_FAILED);
		err = HL_DRIVER_HPI_WRITE_FAILED;
	}

	/// UNLOCK
	ELP_MUTEX_UNLOCK(hlInst->notify_mutex);

	// Done if command in progress
	if (err != HL_SUCCESS) {
		return err;
	}

	// Set command information
	HL_SET_CMD_AUID(hpiCmd, hlInst->mb.cmd.id);
	HL_SET_CMD_PARAM(hpiCmd, hlInst->mb.cmd.num_req_parms);
	HL_SET_CMD_EVENT(hpiCmd, hlInst->mb.cmd.event);

	// Write MB par1.
	if (hlInst->mb.cmd.num_req_parms) {
		err = hlInst->driver->hpi_write(hlInst->driver->instance, HL_HPI_HOST_MB_P0_REG,
											 hlInst->mb.cmd.req[0]);
		if ((err) != HL_DRIVER_SUCCESS) {
			HL_ERROR_DESCRIPTION(hlInst, err)
			return HL_DRIVER_HPI_WRITE_FAILED;
		}
		if (hlInst->mb.cmd.num_req_parms > 1) {
			// Write MB par2.
			err = hlInst->driver->hpi_write(hlInst->driver->instance, HL_HPI_HOST_MB_P1_REG,
												 hlInst->mb.cmd.req[1]);
			if ((err) != HL_DRIVER_SUCCESS) {
				HL_ERROR_DESCRIPTION(hlInst, err)
				return HL_DRIVER_HPI_WRITE_FAILED;
			}
		}
	}

	// Write MB command.
	err = hlInst->driver->hpi_write(hlInst->driver->instance, HL_HPI_HOST_MB_CTRL_REG,
										 hpiCmd);
	if ((err) != HL_DRIVER_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err);
		return HL_DRIVER_HPI_WRITE_FAILED;
	}

	// If polling callback function supplied call it, and if the result is HL_SUCCESS, then return
	// the result of ValidateResponse
	if (blockingData != HL_NONBLOCK) {
		blockingData->errFW = HL_FW_SUCCESS;
		blockingData->errType = HL_ERROR_TYPE_NOT_SET;

		if (blockingData->HL_BLOCK_PFUNC != 0) {
			err = blockingData->HL_BLOCK_PFUNC(hlInst, HL_GET_TIMEOUT(hlInst));
			if (err == HL_SUCCESS) {
				return HLC_ValidateResponse(hlInst, &blockingData->errType, &blockingData->errFW,
											&blockingData->exStatus);
			} else {
				return err;
			}
		}
	}

	return HL_SUCCESS;
}

//
// Read/Write external memory
//
ELP_STATUS hostlib_access_data_memory(hl_instance_t *hlInst, uint8_t *memdata,
									  uint32_t memoffset, uint32_t datasz, uint8_t wrFlag)
{
	ELP_STATUS err;

	if (hlInst == 0 || memdata == 0 || datasz == 0) {
		return HL_INVALID_PARAMETERS;
	}
	// Write to data memory
	if (wrFlag == 1) {
		err = hlInst->driver->data_write(hlInst->driver->instance, memoffset, memdata,
											  datasz);
		if ((err) != HL_DRIVER_SUCCESS) {
			HL_ERROR_DESCRIPTION(hlInst, err)
			return HL_DRIVER_DATA_WRITE_FAILED;
		}
	}
	// Read from data memory
	else {
		err = hlInst->driver->data_read(hlInst->driver->instance, memoffset, memdata,
											 datasz);
		if ((err) != HL_DRIVER_SUCCESS) {
			HL_ERROR_DESCRIPTION(hlInst, err)
			return HL_DRIVER_DATA_READ_FAILED;
		}
	}
	return HL_SUCCESS;
}

/**
 * \details
 * This function loads the firmware image and boots the eCPU.
 * If the parameter \ref isFwTest is HL_TRUE, this function skips the part of
 * getting the configuration and setting the external base address. This parameter was introduced
 * here due the TCM testing firmware.
 *
 * \param [in] hlInst           Pointer to the session instance.
 * \param [in] Image            Pointer to the ESM firmware image.
 * \param [in] ImageSize        Size of the firmware image in bytes.
 * \param [in] isFwTest         Set HL_TRUE if the firmware to be loaded is for testing.
 * Set HL_FALSE otherwise.
 *
 * \return
 * <pre>    #HL_SUCCESS                          Operation succeeded.
 *     #HL_FAILED_TO_LOAD_CODE              \ref HL_Driver failed to load the firmware image.
 *     #HL_FAILED_TO_SET_CODE_ADDR          Failed to set the code address.
 *     #HL_FAILED_TO_SET_DATA_ADDR          Failed to set the data address.
 *     #HL_FAILED_TO_SET_VLD_BIT            Failed to set the hardware valid bit.
 *     #HL_GET_CONFIGURATION_FAILED         Failed to get configuration message from BOOT message.
 *     #HL_SET_EXT_BASE_ADDRESS_FAILED      Failed to set external base address.
 * </pre>
 */
ELP_STATUS hostlib_init_mem(hl_instance_t *hlInst, uint8_t *Image, uint32_t ImageSize,
							ELP_BOOL isFwTest)
{
	uint32_t reg;
	uint32_t addr;
	ELP_STATUS err;

	reg = 0;
	addr = 0;
	err = 0;

	// Reset the mb command information
	ELP_MEMSET(&hlInst->mb.cmd, 0, sizeof(hl_command_t));

	esm_log("hlInst->driver->instance [%p]", hlInst->driver->instance);
	esm_log("hlInst->driver [%p:%d]", hlInst->driver, ImageSize);

	// Load the firmware
	err = hlInst->driver->load_code(hlInst->driver->instance, Image,
										 ImageSize);
	if ((err) != HL_DRIVER_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err)
		return HL_FAILED_TO_LOAD_CODE;
	}

	// Get the memory configuration from the driver
	hlInst->driver->get_code_phys_addr(hlInst->driver->instance, &hlInst->code_mem_phys_addr);
	hlInst->driver->get_data_phys_addr(hlInst->driver->instance, &hlInst->data_mem_phys_addr);
	hlInst->driver->get_data_size(hlInst->driver->instance, &hlInst->data_mem_size);

	esm_log("hlInst->code_mem_phys_addr = %x", hlInst->code_mem_phys_addr);
	esm_log("hlInst->data_mem_phys_addr = %x", hlInst->data_mem_phys_addr);
	esm_log("ImageSize = %d", ImageSize);

	// CODE: Write the physical address of the code memory to the tRoot
	err = hlInst->driver->hpi_write(hlInst->driver->instance, HL_HPI_FW_ADDR_REG,
										 hlInst->code_mem_phys_addr);
	if ((err) != HL_DRIVER_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err)
		return HL_FAILED_TO_SET_CODE_ADDR;
	}

	// CODE: Read the physical address of the code memory back from the tRoot
	err = hlInst->driver->hpi_read(hlInst->driver->instance, HL_HPI_FW_ADDR_REG,
										&addr);
	if ((err) != HL_DRIVER_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err)
		return HL_FAILED_TO_SET_CODE_ADDR;
	}

	// CODE: Check for an address mismatch
	if (addr != hlInst->code_mem_phys_addr) {
		HL_ERROR_DESCRIPTION(hlInst, HL_FAILED_TO_SET_CODE_ADDR)
		return HL_FAILED_TO_SET_CODE_ADDR;
	}

	// Read the VERSION_0 register and determine if this is Model 0 and Model 1
	err = hlInst->driver->hpi_read(hlInst->driver->instance, HL_HPI_VERSION_0_REG,
										&reg);
	if ((err) != HL_DRIVER_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err)
		return HL_FAILED_TO_SET_DATA_ADDR;
	}

	esm_log("tRoot VERSION_0_REG = 0x%.8x", reg);

	esm_log("tRoot HL_MODEL_GET_EPN_MAJOR(reg) = 0x%.8x / 0x%.8x",
		   HL_MODEL_GET_EPN_MAJOR(reg), HL_MODEL0_EPN_MAJOR);
	esm_log("tRoot HL_MODEL_GET_EPN_MINOR(reg) = 0x%.8x / 0x%.8x",
		   HL_MODEL_GET_EPN_MINOR(reg), HL_MODEL0_EPN_MINOR);
	esm_log("tRoot HL_MODEL_GET_MAJOR_MINOR(reg) = 0x%.8x / 0x%.8x",
		   HL_MODEL_GET_MAJOR_MINOR(reg), HL_MODEL0_MAJOR_MINOR);

	/* TROOT MODEL0. */
	if ((HL_MODEL_GET_EPN_MAJOR(reg) == HL_MODEL0_EPN_MAJOR) &&
		(HL_MODEL_GET_EPN_MINOR(reg) == HL_MODEL0_EPN_MINOR) &&
		(HL_MODEL_GET_MAJOR_MINOR(reg) == HL_MODEL0_MAJOR_MINOR)) {
		// DATA: Write the physical address of the data memory to the tRoot
		err = hlInst->driver->hpi_write(hlInst->driver->instance,
											 HL_HPI_DATA_ADDR_NRM_REG,
											 hlInst->data_mem_phys_addr);
		if ((err) != HL_DRIVER_SUCCESS) {
			HL_ERROR_DESCRIPTION(hlInst, err)
			return HL_FAILED_TO_SET_DATA_ADDR;
		}

		// DATA: Read the physical address of the data memory back from the tRoot
		err = hlInst->driver->hpi_read(hlInst->driver->instance,
											HL_HPI_DATA_ADDR_NRM_REG, &addr);
		if ((err) != HL_DRIVER_SUCCESS) {
			HL_ERROR_DESCRIPTION(hlInst, err)
			return HL_FAILED_TO_SET_DATA_ADDR;
		}

		// DATA: Check for an address mismatch
		if (addr != hlInst->data_mem_phys_addr) {
			HL_ERROR_DESCRIPTION(hlInst, HL_FAILED_TO_SET_DATA_ADDR)
			return HL_FAILED_TO_SET_DATA_ADDR;
		}

		HL_CTRLFLAG_DISABLE_FLAG(hlInst->ctrl_flag, HL_CTRLFLAG_INTERNAL_REGISTER_DEFN);
	} else {
		HL_CTRLFLAG_ENABLE_FLAG(hlInst->ctrl_flag, HL_CTRLFLAG_INTERNAL_REGISTER_DEFN);
	}

	// Set Harware valid bit
	err = hlInst->driver->hpi_write(hlInst->driver->instance,
										 HL_HPI_HOST_CTRL_REG, 0x1);
	if ((err) != HL_DRIVER_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err)
		return HL_FAILED_TO_SET_VLD_BIT;
	}

	// We do not need a lock here since we are not booted yet
	HL_SET_INTERRUPT_REQ(hlInst, HL_IRQ_MBCMD_BITS);
	HL_SET_INTERRUPT_RECD(hlInst, 0);
	HL_SET_NOTIFY_RETURNCODE(hlInst, HL_DRIVER_SUCCESS);

	// If the firmware loaded is to test the TCM, there is no need to do the rest of this function.
	if (isFwTest == HL_TRUE)
		return HL_SUCCESS;

	// Get the configuration offset from the BOOT MB message response
	err = hostlib_get_config_offset(hlInst);
	if (err != HL_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err);
		return HL_GET_CONFIGURATION_FAILED;
	}

	if (HL_CTRLFLAG_GET_FLAG(hlInst->ctrl_flag, HL_CTRLFLAG_INTERNAL_REGISTER_DEFN) == 0x01) {
		// Get the configuration offset from the BOOT MB message response
		err = hostlib_set_external_base_address(hlInst);
		if ((err) != HL_SUCCESS) {
			HL_ERROR_DESCRIPTION(hlInst, err);
			return HL_SET_EXT_BASE_ADDRESS_FAILED;
		}
	}

	return HL_SUCCESS;
}

//
// Retrieves the offset where the configuration is stored in memory
//
ELP_STATUS hostlib_get_config_offset(hl_instance_t *hlInst)
{
	int32_t tmo;

	tmo = HL_GET_TIMEOUT(hlInst);

	// Poll for the BOOT response message
	while (tmo && (HL_GET_NOTIFY_RETURNCODE(hlInst) == HL_DRIVER_SUCCESS)) {
		if ((HLC_ProcessNotification(hlInst)) == HL_DONE) {
			break;
		}
		ELP_MSLEEP((HL_GET_SLEEP(hlInst)));
		tmo -= HL_GET_SLEEP(hlInst);
	}

	// Check the status response we expect it to be HL_NOTIFY_MB_STATUS_ERR in this case
	if ((tmo == 0) ||
		(HL_GET_NOTIFY_RETURNCODE(hlInst) != HL_NOTIFY_ERR_MB_STATUS_DETECTED)) {
		HL_ERROR_DESCRIPTION(hlInst, HL_GET_NOTIFY_RETURNCODE(hlInst))
		return HL_COMMAND_TIMEOUT;
	}

	esm_log("tRoot FW VERSION    = 0x%.8x", (HL_GET_MB_STATUS_P0(hlInst)));
	esm_log("tRoot FW_CFG_OFFSET = %d", HL_GET_MB_DATA_P1(hlInst));

	// The config offset is sent back in MB param P1
	hlInst->cfg.cfg_start_offset = HL_GET_MB_DATA_P1(hlInst);

	// We are starting up here no LOCK required; clear the RECD make for notificaiton processing
	HL_SET_INTERRUPT_RECD(hlInst, 0);
	HL_SET_INTERRUPT_REQ(hlInst, 0);
	HL_SET_USER_INTERRUPT(hlInst, 0);
	HL_SET_USER_EXCEPTIONFLAG_REG(hlInst, 0);
	HL_NOTIFY_CLR_MB_RECD(hlInst);
	HL_SET_NOTIFY_RETURNCODE(hlInst, 0);

	return HL_SUCCESS;
}

//
// Sets the external base address
//
ELP_STATUS hostlib_set_external_base_address(hl_instance_t *hlInst)
{
	int32_t tmo;
	ELP_STATUS err;
	uint8_t errType;
	int32_t errFW;

	if (hlInst == 0) {
		return HL_NO_INSTANCE;
	}

	err = HL_SUCCESS;
	errType = HL_ERROR_TYPE_NOT_SET;
	errFW = HL_FW_SUCCESS;

	ELP_MEMSET(&hlInst->mb.cmd, 0, sizeof(hl_command_t));

	// send BOOT REQ to get the config offset
	hlInst->mb.cmd.id = HL_BASE_SYSTEM_AUID;
	hlInst->mb.cmd.event = TROOT_CMD_SYSTEM_SET_EXT_BASE_ADDR_REQ;
	hlInst->mb.cmd.num_req_parms = TROOT_CMD_SYSTEM_SET_EXT_BASE_ADDR_PARAM;
	hlInst->mb.cmd.req[0] = hlInst->data_mem_phys_addr;
	hlInst->mb.cmd.req[1] = 0;

	// Initialize the values
	HL_SET_INTERRUPT_REQ(hlInst, 0);
	HL_SET_INTERRUPT_RECD(hlInst, 0);
	HL_SET_USER_INTERRUPT(hlInst, 0);
	HL_SET_USER_EXCEPTIONFLAG_REG(hlInst, 0);
	HL_SET_NOTIFY_RETURNCODE(hlInst, HL_DRIVER_SUCCESS);
	HL_NOTIFY_CLR_MB_RECD(hlInst);

	err = hostlib_send_command(hlInst, 0, 0, 0);
	if (err != HL_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err)
		return err;
	}

	tmo = HL_GET_TIMEOUT(hlInst);

	// Poll for the BOOT response message
	while (tmo && (HL_GET_NOTIFY_RETURNCODE(hlInst) == HL_DRIVER_SUCCESS)) {
		if ((HLC_ProcessNotification(hlInst)) == HL_DONE) {
			break;
		}
		ELP_MSLEEP((HL_GET_SLEEP(hlInst)));
		tmo -= HL_GET_SLEEP(hlInst);
	}

	// Check the status response we expect it to be HL_NOTIFY_MB_STATUS_ERR in this case
	if ((tmo == 0) || (HL_GET_MB_STATUS_P0(hlInst) != 0)) {
		if ((HL_GET_MB_STATUS_P0(hlInst) != (uint32_t)TROOT_ERR_EXT_BASE_ADDR_IN_CONFIG)) {
			HL_ERROR_DESCRIPTION(hlInst, HL_GET_MB_STATUS_P0(hlInst))
			return HL_COMMAND_TIMEOUT;
		}
	}

	return HLC_ValidateResponse(hlInst, &errType, &errFW, 0);
}

//
// Retrieves the configuration from the data memory
//
ELP_STATUS hostlib_get_configuration(hl_instance_t *hlInst)
{
	ELP_STATUS err;
	uint8_t config[MAX_BASE_CONFIG];
	uint32_t i;
	tROOT_TABLE_SIZE base_cfg_size;
	tROOT_TABLE_SIZE sysinfo_table_size;
	tROOT_SYSINFO_ENTRIES num_entries;
	tROOT_SYSINFO_VERSION version;
	uint32_t cfg_base_set_vector;

	i = 0;
	base_cfg_size = 0;
	sysinfo_table_size = 0;
	num_entries = 0;
	version = 0;
	cfg_base_set_vector = 0;

	// Read the first 2 bytes which represent the configuration size
	err = hlInst->driver->data_read(hlInst->driver->instance, hlInst->cfg.cfg_start_offset,
										 config, HL_CONFIG_HEADER_SIZE);
	if ((err) != HL_DRIVER_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err)
		return HL_FAILED_TO_RD_CONFIG_DATA;
	}

	// Get the base configuration
	err = troot_image_read_hl(config, 0, 0, 0, TROOT_CFG_BASEMEM_SEGMENTS,
								   &base_cfg_size);
	if ((err) != TROOT_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err)
		return HL_FAILED_TO_RD_CONFIG_DATA;
	}

	if ((base_cfg_size == 0) || (MAX_BASE_CONFIG < base_cfg_size)) {
		HL_ERROR_DESCRIPTION(hlInst, HL_FAILED_TO_PARSE_CONFIG_DATA)
		return HL_FAILED_TO_PARSE_CONFIG_DATA;
	}
	err = hlInst->driver->data_read(hlInst->driver->instance, hlInst->cfg.cfg_start_offset,
										 config, base_cfg_size);
	if ((err) != HL_DRIVER_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err)
		return HL_FAILED_TO_RD_CONFIG_DATA;
	}
	err = troot_image_read_hl(config, &hlInst->cfg.vcfg, &hlInst->cfg.bcfg, &hlInst->cfg.ccfg,
								   TROOT_CFG_BASEMEM_SEGMENTS, &base_cfg_size);
	if ((err) != TROOT_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err)
		return HL_FAILED_TO_PARSE_CONFIG_DATA;
	}

	ELP_MEMSET(&hlInst->mem_cfg, 0, sizeof(hl_memory_cfg));

	esm_log("Base Configuration Settings [%d]", base_cfg_size);
	esm_log("--------------------------- ");
	esm_log("HostLib_pkg_version               0x%x", HOSTLIB_PACKAGE_VERSION);
	esm_log("HostLib_version                   0x%x", HLC_Version());
	esm_log("fw_version                        0x%x", hlInst->cfg.vcfg.fw_version);
	esm_log("hw_version0                       0x%x", hlInst->cfg.vcfg.hw_version0);
	esm_log("hw_version1                       0x%x", hlInst->cfg.vcfg.hw_version1);
	esm_log("hw_version2                       0x%x", hlInst->cfg.vcfg.hw_version2);
	esm_log("NUM SEGMENTS                      [%d] [%d]", hlInst->cfg.bcfg.num_segs,
		   TROOT_CFG_BASEMEM_SEGMENTS);
	esm_log("total_memory_size                 %d", hlInst->cfg.bcfg.total_memory_size);
	esm_log("memory_start_offset               [%d] [%d]",
		   hlInst->cfg.bcfg.memory_start_offset, hlInst->cfg.cfg_start_offset);
	esm_log("ctrl_flag0                        0x%x", hlInst->cfg.ccfg.ctrl_flag0);
	esm_log("ctrl_flag1                        0x%x", hlInst->cfg.ccfg.ctrl_flag1);

	if (hlInst->cfg.cfg_start_offset != hlInst->cfg.bcfg.memory_start_offset) {
		return HL_INVALID_BASE_CONFIG_START_OFFSET;
	}

	for (i = 0; i < TROOT_CFG_BASEMEM_SEGMENTS; i++) {
		switch (hlInst->cfg.bcfg.segs[i].cookie) {
		case HL_CFG_BASEMEM_CFG_COOKIE:
			cfg_base_set_vector = cfg_base_set_vector | (1ul << HL_CFG_BASEMEM_CFG_BITPOS);
			hlInst->mem_cfg.config_memory_set = 1;
			hlInst->mem_cfg.config_memory_size = hlInst->cfg.bcfg.segs[i].memory_size;
			hlInst->mem_cfg.config_memory_offset = hlInst->cfg.bcfg.segs[i].memory_offset;
			esm_log("config_memory_size                %d",
				   hlInst->mem_cfg.config_memory_size);
			esm_log("config_memory_offset              %d",
				   hlInst->mem_cfg.config_memory_offset);
			break;
		case HL_CFG_BASEMEM_MB_COOKIE:
			cfg_base_set_vector = cfg_base_set_vector | (1ul << HL_CFG_BASEMEM_MB_BITPOS);
			hlInst->mem_cfg.mb_memory_set = 1;
			hlInst->mem_cfg.mb_memory_size = hlInst->cfg.bcfg.segs[i].memory_size;
			hlInst->mem_cfg.mb_memory_offset = hlInst->cfg.bcfg.segs[i].memory_offset;
			esm_log("mb_memory_size                    %d",
				   hlInst->mem_cfg.mb_memory_size);
			esm_log("mb_memory_offset                  %d",
				   hlInst->mem_cfg.mb_memory_offset);
			break;
		case HL_CFG_BASEMEM_GPIO_COOKIE:
			cfg_base_set_vector = cfg_base_set_vector | (1ul << HL_CFG_BASEMEM_GPIO_BITPOS);
			hlInst->mem_cfg.gpio_memory_set = 1;
			hlInst->mem_cfg.gpio_memory_size = hlInst->cfg.bcfg.segs[i].memory_size;
			hlInst->mem_cfg.gpio_memory_offset = hlInst->cfg.bcfg.segs[i].memory_offset;
			esm_log("gpio_memory_size                  %d",
				   hlInst->mem_cfg.gpio_memory_size);
			esm_log("gpio_memory_offset                %d",
				   hlInst->mem_cfg.gpio_memory_offset);
			break;
		case HL_CFG_BASEMEM_EXPT_COOKIE:
			cfg_base_set_vector = cfg_base_set_vector | (1ul << HL_CFG_BASEMEM_EXPT_BITPOS);
			hlInst->mem_cfg.except_memory_set = 1;
			hlInst->mem_cfg.except_memory_size = hlInst->cfg.bcfg.segs[i].memory_size;
			hlInst->mem_cfg.except_memory_offset = hlInst->cfg.bcfg.segs[i].memory_offset;
			esm_log("except_memory_size                %d",
				   hlInst->mem_cfg.except_memory_size);
			esm_log("except_memory_offset              %d",
				   hlInst->mem_cfg.except_memory_offset);
			break;
		case HL_CFG_BASEMEM_LOG_COOKIE:
			cfg_base_set_vector = cfg_base_set_vector |
								  (1ul << HL_CFG_BASEMEM_LOG_BITPOS);
			hlInst->mem_cfg.log_memory_set = 1;
			hlInst->mem_cfg.log_memory_size = hlInst->cfg.bcfg.segs[i].memory_size -
											  HL_LOG_HEADER_SIZE;
			hlInst->mem_cfg.log_memory_header_offset = hlInst->cfg.bcfg.segs[i].memory_offset;
			hlInst->mem_cfg.log_memory_offset = hlInst->cfg.bcfg.segs[i].memory_offset +
												HL_LOG_HEADER_SIZE;
			esm_log("log_memory_size                   %d",
				   hlInst->mem_cfg.log_memory_size);
			esm_log("log_memory_header_offset          %d",
				   hlInst->mem_cfg.log_memory_header_offset);
			esm_log("log_memory_offset                 %d",
				   hlInst->mem_cfg.log_memory_offset);
			break;
		case HL_CFG_BASEMEM_SYS_COOKIE:
			cfg_base_set_vector = cfg_base_set_vector |
								  (1ul << HL_CFG_BASEMEM_SYS_BITPOS);
			hlInst->mem_cfg.sysinfo_memory_set = 1;
			hlInst->mem_cfg.sysinfo_memory_size = hlInst->cfg.bcfg.segs[i].memory_size;
			hlInst->mem_cfg.sysinfo_memory_offset = hlInst->cfg.bcfg.segs[i].memory_offset;
			esm_log("sysinfo_memory_size               %d",
				   hlInst->mem_cfg.sysinfo_memory_size);
			esm_log("sysinfo_memory_offset             %d",
				   hlInst->mem_cfg.sysinfo_memory_offset);
			break;
		default:
			break;
		}
	}

	if ((hlInst->mem_cfg.config_memory_set == 0) ||
		(hlInst->mem_cfg.mb_memory_set == 0) ||
		(hlInst->mem_cfg.gpio_memory_set == 0) ||
		(hlInst->mem_cfg.except_memory_set == 0) ||
		(hlInst->mem_cfg.log_memory_set == 0) ||
		(hlInst->mem_cfg.sysinfo_memory_set == 0)) {
		HL_ERROR_DESCRIPTION(hlInst, cfg_base_set_vector);
		return HL_INVALID_BASE_CONFIGURATION;
	}

	// Get the rest of the configurations and display the information
	err = hlInst->driver->data_read(hlInst->driver->instance, hlInst->mem_cfg.sysinfo_memory_offset,
										 config, TROOT_SYSINFO_TABLE_HEADER_SIZE);
	if ((err) != HL_DRIVER_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err)
		return HL_FAILED_TO_RD_CONFIG_DATA;
	}

	// ELP_DUMP(hlInst->log, "config", config, TROOT_SYSINFO_TABLE_HEADER_SIZE);
	err = troot_sysinfo_read_header_hl(config, &sysinfo_table_size, &num_entries,
											&version);
	if ((err) != TROOT_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err)
		return HL_FAILED_TO_RD_CONFIG_DATA;
	}

	esm_log("sysinfo_table_size %d", sysinfo_table_size);
	esm_log("num_entries %d", num_entries);
	esm_log("version     %x", version);

	if (num_entries > HL_MAX_APPLICATION_ENTRIES) {
		HL_ERROR_DESCRIPTION(hlInst, HL_INVALID_NUMBER_OF_CFG_ENTRIES)
		return HL_INVALID_NUMBER_OF_CFG_ENTRIES;
	}
	err = hlInst->driver->data_read(hlInst->driver->instance,
										 hlInst->mem_cfg.sysinfo_memory_offset,
										 config,
										 (HL_SYSINFO_TABLE_HEADER_SIZE +
										  (num_entries *
										   HL_SYSINFO_TABLE_ENTRY_SIZE)));
	if ((err) != HL_DRIVER_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err)
		return HL_FAILED_TO_RD_CONFIG_DATA;
	}
	err = troot_sysinfo_read_hl(config, &(hlInst->cfg.entries[0]), num_entries,
									 version);
	if ((err) != TROOT_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err)
		return HL_FAILED_TO_PARSE_CONFIG_DATA;
	}

	hlInst->cfg.num_apps = num_entries;

	for (i = 0; i < num_entries; i++) {
		esm_log("[%d] AUID %d", i, hlInst->cfg.entries[i].app_uid);
		esm_log("[%d] GAID %d", i, hlInst->cfg.entries[i].app_global_id);
		esm_log("[%d] CFG OFFSET %d", i, hlInst->cfg.entries[i].config_offset);
		esm_log("[%d] DATA OFFSET %d", i, hlInst->cfg.entries[i].data_offset);
		esm_log("[%d] HPI  0x%x", i, hlInst->cfg.entries[i].hpiint_map_mask);
	}

	return HL_SUCCESS;
}

hl_sysinfo_entry *hostlib_find_auid(hl_instance_t *hlInst, hl_auid auid)
{
	uint8_t i;

	for (i = 0; i < hlInst->cfg.num_apps; i++) {
		if (hlInst->cfg.entries[i].app_uid == auid) {
			return &hlInst->cfg.entries[i];
		}
	}

	return 0;
}

ELP_STATUS hostlib_check_oob_status(hl_instance_t *hlInst, uint32_t *oob_reg)
{
	// Read the OOB Status register if interrupt triggered
	if (((HL_GET_INTERRUPT_RECD(hlInst) & HL_IRQ_STATUS_BITS) == HL_IRQ_STATUS_BITS) ||
		(HL_GET_NOTIFY_RETURNCODE(hlInst) == HL_NOTIFY_ERR_UNEXPECTED_INTERRUPT)) {
		if (HL_READ_HPI_REG(HL_HPI_OOB_STAT_REG, oob_reg) != HL_DRIVER_SUCCESS) {
			return HL_DRIVER_HPI_READ_FAILED;
		}
	} else {
		return HL_FAILED_TO_DETECT_INT_STATUS_BIT;
	}

	return HL_SUCCESS;
}

ELP_STATUS hostlib_read_exception_table(hl_instance_t *hlInst,
										hl_auid auid,
										hl_except_info *info)
{
	ELP_STATUS err;
	uint8_t exception_table[MAX_BASE_CONFIG * 2];
	uint32_t exception_table_size;
	uint8_t gpio_table[MAX_BASE_CONFIG * 2];

	exception_table_size = sizeof(exception_table);

	if ((hlInst == 0) || (info == 0)) {
		return HL_NO_INSTANCE;
	}

	if (hlInst->mem_cfg.gpio_memory_size > sizeof(gpio_table)) {
		return HL_INVALID_PARAMETERS;
	}
	err = HostLib_GetRawExceptionTable(hlInst, exception_table,
											&exception_table_size);
	if ((err) != HL_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err)
		return HL_FAILED_TO_RD_EXCEPTION_TABLE;
	}
	err = hlInst->driver->data_read(hlInst->driver->instance, hlInst->mem_cfg.gpio_memory_offset,
										 gpio_table,
										 hlInst->mem_cfg.gpio_memory_size);
	if ((err) != HL_DRIVER_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err)
		return HL_FAILED_TO_RD_GPIO_TABLE;
	}

	// ELP_DUMP(hlInst->log, "exception_table", exception_table, hlInst->cfg.bcfg.except_memory_size);
	// ELP_DUMP(hlInst->log, "gpio_table", gpio_table, hlInst->cfg.bcfg.gpio_memory_size);
	err = troot_except_table_read_hl(exception_table,
										  gpio_table,
										  &(hlInst->cfg.entries[0]),
										  hlInst->cfg.num_apps,
										  (uint8_t)auid,
										  info,
										  0,
										  0,
										  0);
	if ((err) != TROOT_SUCCESS) {
		HL_ERROR_DESCRIPTION(hlInst, err)
		return HL_FAILED_TO_PARSE_EXCEPTION_TABLE;
	}

	return HL_SUCCESS;
}

//
// Check the firmware signature and verify it matches FPGA
//
ELP_STATUS hostlib_Verify_Firmware(hl_instance_t *hlInst, uint8_t *Image, uint32_t ImageSize)
{
	uint8_t err = 0;

	if (ELP_MEMCMP(ARC_HEADER, &Image[ImageSize - (sizeof(ARC_HEADER) + TROOT_ARC_VERSION_SIZE_BYTE + sizeof(RESERVE_BYTES) + sizeof(ARC_FOOTER))], sizeof(ARC_HEADER))) {
		esm_log("ARC_HEADER MISMATCH!\n");
		err = 1;
	}

	if (ELP_MEMCMP(RESERVE_BYTES, &Image[ImageSize - (sizeof(RESERVE_BYTES) + sizeof(ARC_FOOTER))], sizeof(RESERVE_BYTES))) {
		esm_log("ARC Reserve Byte  MISMATCH!\n");
		err = 1;
	}

	if (ELP_MEMCMP(ARC_FOOTER, &Image[ImageSize - sizeof(ARC_FOOTER)], sizeof(ARC_FOOTER))) {
		esm_log(" ARC_FOOTER  MISMATCH!\n");
		err = 1;
	}

	if (hlInst->fpga == HL_FPGA_ARC && err == 1) {
		esm_log("firmware mismatch arc!\n");
		return HL_FW_MISMATCH_ARCH_A;
	}

	if (hlInst->fpga == HL_FPGA_ENSILICA && err == 0) {
		esm_log("firmware mismatch ensilica!\n");
		return HL_FW_MISMATCH_ARCH_E;
	}

	return HL_SUCCESS;
}
