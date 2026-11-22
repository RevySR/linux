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
#ifndef _ELLIPTIC_BYTE_PACKING_H_
#define _ELLIPTIC_BYTE_PACKING_H_

#include "elliptic_std_def.h"

/**
 * \details
 *
 * The elliptic_byte_put copies information to the pointer memory location.
 *
 * \param [in] image pointer to memory location to write information
 * \param [in] value_size  the size of the information to write to the memory location.
 *                         uint8_t, uint16_t, or uint32_t
 * \param [in] value The value to write to the memory location.
 *
 * \return uint32_t the value passed into the function.
 */
uint32_t elliptic_byte_put(uint8_t *image, uint32_t const value_size, uint32_t value);

/**
 * \details
 *
 * The elliptic_byte_get retrieves information from the pointer memory location.
 *
 * \param [in] image pointer to memory location to retrieve the information
 * \param [in] value_size  the size of the information to read from the memory location.
 *                         uint8_t, uint16_t, or uint32_t
 *
 * \return uint32_t the value retrieved from the pointer memory location.
 */
uint32_t qp_elliptic_byte_get(uint8_t *image, uint32_t const value_size);

#ifndef ELP_BYTE_PUT
/** \brief Macro for elliptic_byte_put */
#define ELP_BYTE_PUT(__x__, __y__, __z__) elliptic_byte_put((__x__), (__y__), (__z__))
#endif

#ifndef ELP_BYTE_GET
/** \brief Macro for elliptic_byte_get */
#define ELP_BYTE_GET(__x__, __y__) qp_elliptic_byte_get((__x__), (__y__))
#endif

/**
 * @{
 * \cond NOT_DEFINED_IN_DOXYGEN
 */
#define CAL_BYTE_READ(__pc__, __member__, __cast__) \
do { \
	__member__ = ((__cast__)qp_elliptic_byte_get((__pc__), sizeof((__member__)))); \
	(__pc__) += sizeof((__member__)); \
} while (0);


#define CAL_BYTE_WRITE(__pc__, __member__) \
do { \
	elliptic_byte_put((__pc__), sizeof((__member__)), (__member__)); \
	(__pc__) += sizeof(__member__); \
} while (0);


#endif /* _ELLIPTIC_BYTE_PACKING_H_ */
