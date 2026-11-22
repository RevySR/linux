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

#include "elliptic_byte_packing.h"

uint32_t
elliptic_byte_put(uint8_t *image, uint32_t const value_size, uint32_t value)
{
	uint32_t i;

	for (i = 0; i < value_size; i++)
		image[i] = (uint8_t)(0xff & (value >> ((value_size - i - 1)*8)));

	return value;
}

uint32_t qp_elliptic_byte_get(uint8_t *image, uint32_t const value_size)
{
	uint32_t i;
	uint32_t value = 0;

	for (i = 0; i < value_size; i++) {
		value = value << 8;
		value += (0xff & image[i]);
	}

	return value;
}
