/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2025 Allwinner Technology Co.,Ltd. All rights reserved. */

#ifndef _SUNXI_CE_SOCKET_H_
#define _SUNXI_CE_SOCKET_H_

#include <crypto/internal/skcipher.h>
#include <crypto/internal/akcipher.h>
#include <crypto/hash.h>
#include <crypto/md5.h>
#include <crypto/des.h>
#include <crypto/internal/aead.h>
#include <crypto/internal/hash.h>
#include <crypto/internal/rng.h>

int  sunxi_ce_socket_register(void);
void sunxi_ce_socket_unregister(void);

#endif  /* _SUNXI_CE_SOCKET_H_ */