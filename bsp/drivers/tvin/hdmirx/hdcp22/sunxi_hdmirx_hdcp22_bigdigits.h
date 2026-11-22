// SPDX-License-Identifier: GPL-2.0
// Id: bigdigits.c

/***** BEGIN LICENSE BLOCK *****
 *
 * This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/.
 *
 * Copyright (c) 2001-15 David Ireland, D.I. Management Services Pty Limited
 * <http://www.di-mgt.com.au/bigdigits.html>. All rights reserved.
 *
 ***** END LICENSE BLOCK *****/
/*
 * Last updated:
 * Date: 2015-10-22 10:23:00 $
 * Revision: 2.5.0
 * Author: dai
 */

/* Core code for BigDigits library "mp" functions */

/* Some part of Code for BigDigits is modified according to Xilinx standards */

#include <linux/types.h>

int mp_mod_exp(unsigned int y[], const unsigned int x[], const unsigned int n[],
	       unsigned int d[], size_t ndigits);
size_t mp_conv_to_octets(const unsigned int a[], size_t ndigits, unsigned char *c,
			 size_t nbytes);
size_t mp_conv_from_octets(unsigned int a[], size_t ndigits, const unsigned char *c,
			   size_t nbytes);
u32 mp_subtract(u32 w[], const u32 u[], const u32 v[], size_t ndigits);
unsigned int mp_add(unsigned int w[], const unsigned int u[], const unsigned int v[],
		    size_t ndigits);
unsigned int mp_shift_left(unsigned int a[], const unsigned int *b, size_t shift, size_t ndigits);
int mp_multiply(unsigned int w[], const unsigned int u[], const unsigned int v[], size_t ndigits);
int mp_mod_mult(u32 a[], const u32 x[], const u32 y[], u32 m[], size_t ndigits);
int mp_modulo(u32 r[], const u32 u[], size_t udigits, u32 v[], size_t vdigits);
int mp_mod_inv(u32 inv[], const u32 u[], const u32 v[], size_t ndigits);
int mp_equal(const u32 a[], const u32 b[], size_t ndigits);
int mp_get_bit(u32 a[], size_t ndigits, size_t ibit);
int mp_short_cmp(const u32 a[], u32 d, size_t ndigits);
int mp_divide(unsigned int q[], unsigned int r[], const unsigned int u[],
	      size_t udigits, unsigned int v[], size_t vdigits);
int mp_compare(const unsigned int a[], const unsigned int b[],
		      size_t ndigits);


