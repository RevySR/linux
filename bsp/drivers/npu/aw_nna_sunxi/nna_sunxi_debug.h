/* SPDX-License-Identifier: GPL-2.0-or-later */

#ifndef __NNA_SUNXI_DEBUG_H
#define __NNA_SUNXI_DEBUG_H

#ifndef NNA_NULL
#define NNA_NULL 0
#endif
#include <sunxi-log.h>
#define NNA_ERR(fmt, arg...)	\
	sunxi_err(NULL,   "%d %s(): "fmt, __LINE__, __func__, ##arg)

typedef enum _nna_status {
    /*!< \brief Indicates the network is canceld */
    NNA_ERROR_CANCELED              = -15,
    /*!< \brief Indicates the hardware is recovery done after hang */
    NNA_ERROR_RECOVERY              = -14,
    /*!< \brief Indicates the hardware is stoed */
    NNA_ERROR_POWER_STOP            = -13,
    /*!< \brief Indicates the hardware is in power off status */
    NNA_ERROR_POWER_OFF             = -12,
    /*!< \brief Indicates the failure */
    NNA_ERROR_FAILURE               = -11,
    /*!< \brief Indicates the binary is not compatible with the current runtime hardware */
    NNA_ERROR_NETWORK_INCOMPATIBLE  = -10,
    /*!< \brief Indicates the network is not prepared so current function call can't go through */
    NNA_ERROR_NETWORK_NOT_PREPARED  = -9,
    /*!< \brief Indicates the network misses either input or output when running the network */
    NNA_ERROR_MISSING_INPUT_OUTPUT  = -8,
    /*!< \brief Indicates the network binary is invalid */
    NNA_ERROR_INVALID_NETWORK       = -7,
    /*!< \brief Indicates driver is running out of memory of system */
    NNA_ERROR_OUT_OF_MEMORY         = -6,
    /*!< \brief Indicates there is no enough resource */
    NNA_ERROR_OUT_OF_RESOURCE       = -5,
    /*!< \brief Indicates it's supported by driver implementation */
    NNA_ERROR_NOT_SUPPORTED         = -4,
    /*!< \brief Indicates some arguments are not valid */
    NNA_ERROR_INVALID_ARGUMENTS     = -3,
    /*!< \brief Indicates there are some IO related error */
    NNA_ERROR_IO                    = -2,
    /*!< \brief Indicates NNA timeout, could be NNA stuck somewhere */
    NNA_ERROR_TIMEOUT               = -1,
    /*!< \brief Indicates the execution is successfuly */
    NNA_SUCCESS                     =  0,
} nna_status_e;

/*
@brief Creat debugfs profile dir and file
*/
nna_status_e  nna_debug_create_fs(void);

/*
@brief Destroy debugfs profile dir and file
*/
nna_status_e  nna_debug_destroy_fs(void);

#endif