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

#ifndef _HOSTLIB_DRIVER_H_
#define _HOSTLIB_DRIVER_H_

#include "elliptic_std_def.h"
#include "elliptic_system_types.h"

/**
 * \file
 * \ingroup HL_Driver
 * \brief Information about the Host Library Driver.
 */

/**
 * \addtogroup HL_Driver
 * @{
 */
/** Host Library Driver instructs kernel driver to create dynamic memory. */
#define HL_DRIVER_ALLOCATE_DYNAMIC_MEM 0xffffffff
/** @}
 */
/**
 * \defgroup HL_Driver Host Library Driver
 * \brief Information about the Host Library Driver.
 *
 * The Host Library Driver provides the following functions:
 *  - A memory location to load and execute the firmware.
 *  - Access to the hardware registers.
 *  - Access to the external memory allocated to the firmware.
 *
 * The Host Library Driver requires porting to operate in your environment correctly.
 *
 * @see \ref HL_Driver_Linux for sample code of the linux kernel host library driver.\n
 * @see \ref HL_Driver_Bare for sample code for a bare metal host library driver.
 *
 * @note The Host Library was tested with the \ref HL_Driver_Linux.
 *
 * @{
 */

/**
 * \brief Structure for Host Library Driver Instance.
 * \details
 *
 * The hl_driver_t structure contains the function pointers required for the firmware access.
 * It is the core structure for the Host Library Driver.
 */
typedef struct {
   /**
	* \details
	* The instance is the pointer reference to Host Library Driver instance.\n
	* All the Host Library driver functions reference this pointer in the function signature
	* as an [in] parameter.
	*
	* The instance contains references to the Host Library driver required structures.\n
	* For example, memory, physical addresses, and interrupts are instantiated
	* during the initialization process.\n
	* These items may need referencing in the Host Library Driver.
	* The instance pointer provides the reference to a structure with the initialized values.
	*
	* @note This instance is for your internal access only.\n
	* It is only referenced to call the Host Library Driver interface functions.
	*/
   void *instance;

   /**
	* \details
	* The load_code function loads the firmware image to the memory location specified by the Host
	* Library driver.\n
	* It is called by the #HLC_Initialize function to load the firmware image.\n
	* @note If you are running in a virtual memory environment, the memory for the firmware must be
	* physically contiguous and non-swappable.\n
	* The firmware requires the code image to be loaded on a 4K aligned memory block otherwise
	* it will fail to boot when started.
	*
	* \param [in] instance   Instance of host library driver.
	* \param [in] code       Firmware image.
	* \param [in] code_size  Size of the firmware image in bytes.
	*
	* \return
	* <pre>   #HL_SUCCESS     The firmware image successfully copied to memory and booted.
	*    #HL_FAILED      Failed to copy the code.
	* </pre>
	*/
   ELP_STATUS (*load_code)(void *instance, uint8_t *code, uint32_t code_size);

   /**
	* \details
	* The get_code_phys_addr function returns the physical memory address for the firmware code.\n
	* It is called by the host library to retrieve the physical memory address to configure
	* the firmware during the boot process.
	*
	* \param [in]  instance    Instance of host library driver.
	* \param [out] addr        Physical address where the code was loaded.
	*
	* \return
	* <pre>   #HL_SUCCESS    The physical address successfully retrieved and returned.
	*    #HL_FAILED     Failed to retrieve the physical address.  No memory or failed to load.
	* </pre>
	*/
   ELP_STATUS (*get_code_phys_addr)(void *instance, uint32_t *addr);

   /**
	* \details
	* The get_data_phys_addr function returns the physical address for the read/write data memory.\n
	* The Host Library references this memory as the external memory required for the firmware.\n
	* This memory is used by the firmware to store and retrieve data for the firmware operations.
	* @note It should be physically contiguous, on-swappable and 4K byte aligned. Typically, the size
	* allocated is 16-24K.
	*
	* \param [in]  instance   Instance of host library driver.
	* \param [out] addr       Physical address for the data R/W area.
	*
	* \return
	* <pre>   #HL_SUCCESS   The physical address has been returned.
	*    #HL_FAILED    No data memory allocated.
	* </pre>
	*/
   ELP_STATUS (*get_data_phys_addr)(void *instance, uint32_t *addr);

   /**
	* \details
	* The get_data_size returns the size of the R/W memory available for the firmware.
	*
	* \param [in]   instance   Instance of host library driver.
	* \param [out]  data_size  R/W memory size in bytes.
	*
	* \return
	* <pre>   #HL_SUCCESS   The size successfully retrieved and returned.
	*    #HL_FAILED    No data memory allocated.
	* </pre>
	*/
   ELP_STATUS (*get_data_size)(void *instance, uint32_t *data_size);

   /**
	* \details
	* The hpi_read function reads data from the Host Port Interface (HPI) hardware registers.\n
	* All HPI reads are 32 bit accesses.\n
	* The Host Library sets the offset.\n
	* @note The implementation of this function must add the base register address to the offset.\n
	* The base register address is defined by the hardware implementation in your system.
	*
	* \param [in]  instance   Instance of host library driver.
	* \param [in]  offset     Offset in bytes of the register to read. The Host Library sets the
	*                         required offset.
	* \param [out] data       The data read from the hardware register.
	*
	* \return
	* <pre>   #HL_SUCCESS   Read successful and the data is set.
	*    #HL_FAILED    Read failed.
	* </pre>
	*
	*/
   ELP_STATUS (*hpi_read)(void *instance, uint32_t offset, uint32_t *data);

   /**
	* \details
	* The hpi_write function writes data to the Host Port Interface (HPI) hardware registers.\n
	* All HPI reads are 32 bit accesses.\n
	* The Host Library sets the offset.\n
	* @note The implementation of this function must add the base register address to the offset.\n
	* The base register address is defined by the hardware implementation in your system.
	*
	* \param [in] instance   Instance of host library driver.
	* \param [in] offset     Offset in bytes of the register to write.
	* \param [in] data       The data to write.
	*
	* \return
	* <pre>   #HL_SUCCESS   Write successful.
	*    #HL_FAILED    Write failed.
	* </pre>
	*
	*/
   ELP_STATUS (*hpi_write)(void *instance, uint32_t offset, uint32_t data);

   /**
	* \details
	* The data_read reads data from the read/write memory assigned to the firmware.\n
	* The read/write memory is known as the external memory in the host library.
	*
	* \param [in] instance   Instance of host library driver.
	* \param [in] offset     Offset in bytes from the beginning of the R/W buffer.
	* \param [out] dest_buf  Destination buffer.
	* \param [in] nbytes     Number of bytes to read.
	*
	* \return
	* <pre>   #HL_SUCCESS   Data read successful.
	*    #HL_FAILED    Data read failed.
	* </pre>
	*
	*/
   ELP_STATUS (*data_read)(void *instance, uint32_t offset, uint8_t *dest_buf, uint32_t nbytes);

   /**
	* \details
	* The data_write writes data to the read/write memory assigned to the firmware.\n
	* The read/write memory is known as the external memory in the host library.
	*
	* \param [in] instance  Instance of host library driver.
	* \param [in] offset    Offset in bytes from the beginning of the R/W buffer.
	* \param [in] src_buf   Source buffer.
	* \param [in] nbytes    Number of bytes to write.
	*
	* \return
	* <pre>   #HL_SUCCESS   Data write successful.
	*    #HL_FAILED    Data write failed.
	* </pre>
	*
	*/
   ELP_STATUS (*data_write)(void *instance, uint32_t offset, uint8_t *src_buf, uint32_t nbytes);

   /**
	* \details
	* The data_set function sets a portion of data to the read/write memory assigned for the firmware.\n
	* When the host library needs to fill a portion of the R/W memory assigned to the ESM this function
	* is called.
	*
	* \param [in] instance  Instance of host library driver.
	* \param [in] offset    Offset in bytes from the beginning of the R/W buffer.
	* \param [in] data      The value to set the area to.
	* \param [in] nbytes    Number of bytes to write.
	*
	* \return
	* <pre>   #HL_SUCCESS   Data set successful.
	*    #HL_FAILED    Data set failed.
	* </pre>
	*
	*/
   ELP_STATUS (*data_set)(void *instance, uint32_t offset, uint8_t data, uint32_t nbytes);

   /**
	* \details
	* The idle function forces the host library driver to an idle state.\n
	* This function is for internal host library driver. It is not called by the host library.
	*
	* \param [in] instance  Instance of host library driver.
	*
	*/
   void (*idle)(void *instance);
} hl_driver_t;

/**
 * \details
 * The host_lib_driver_open initializes the host library driver for the host library session.\n
 * The driver instance is populated with the driver information.
 *
 * \param [in] driver       Instance of host library driver.
 * \param [in] device_name  Device name for the host library driver.
 * \param [in] hpi_base     Hardware base register for the Host Port Interface (HPI).
 * \param [in] code_base    Firmware code.
 * \param [in] code_size    Firmware code size.
 * \param [in] data_base    Read/write data memory base address.
 * \param [in] data_size    Read/write data memory size.
 *
 * \return
 * <pre>   #HL_DRIVER_SUCCESS       Driver opened successfully.
 *    #HL_DRIVER_NO_MEMORY     Unable to allocate memory for the driver.
 *    #HL_DRIVER_NO_ACCESS     Unable to access the host library driver.
 * </pre>
 */
ELP_STATUS host_lib_driver_open(hl_driver_t *driver, const char *device_name, uint32_t hpi_base,
								uint32_t code_base, uint32_t code_size, uint32_t data_base,
								uint32_t data_size);

/**
* \details
* The host_lib_driver_close closes the host library driver instance.
*
* \param [in] driver       Instance of host library driver.
*/
void host_lib_driver_close(hl_driver_t *driver);

/**
 * @}
 */

#endif
