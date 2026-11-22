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

#ifndef _ELLIPTIC_SYSTEM_TYPES_H_
#define _ELLIPTIC_SYSTEM_TYPES_H_

#include "elliptic_std_def.h"

#define ELP_STATUS                      int16_t
#define ELP_SYSTEM_INFO                 int16_t
#define ELP_SYSTEM_BIG_ENDIAN           0
#define ELP_SYSTEM_LITLLE_ENDIAN        1

#define PRINT_FUNC       printf_ptr
#define PRINT_FUNC_DECL  int32_t (*PRINT_FUNC)(const void *str, ...)
#define PRNG_FUNC        prng
#define PRNG_FUNC2       prng2
#define PRNG_FUNC_DECL   uint8_t (*PRNG_FUNC)  (void *, void *, uint8_t)
#define PRNG_FUNC2_DECL  uint32_t (*PRNG_FUNC2)(void *, void *, uint32_t)

typedef struct {
	void *prng_inst;
	PRNG_FUNC_DECL;
} elp_std_prng_info;

typedef struct {
	void *prng_inst;
	PRNG_FUNC2_DECL;
} elp_std_prng_info2;

#define ELP_STD_PRNG_INFO  elp_std_prng_info
#define ELP_STD_PRNG_INFO2 elp_std_prng_info2


typedef void         elp_pthread_mutex;
typedef void         elp_semaphore;
typedef void         elp_timespec;
typedef uint32_t     elp_mode_t;
#endif /* _ELLIPTIC_SYSTEM_TYPES_H_ */
