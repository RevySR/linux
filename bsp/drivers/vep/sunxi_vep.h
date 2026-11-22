// SPDX-License-Identifier: GPL-2.0-or-later
#ifndef __SUNXI_VEP_H
#define __SUNXI_VEP_H

#include <linux/types.h>

enum vep_pixel_format {
	VEP_FORMAT_YUV420_YV12 = 0,
	VEP_FORMAT_YUV420_YU12 = 1,
	VEP_FORMAT_YUV422_YV16 = 2,
	VEP_FORMAT_YUV422_YU16 = 3,
	VEP_FORMAT_YUV420SP_NV21 = 4, /* UV UV UV */
	VEP_FORMAT_YUV420SP_NV12 = 5, /* VU VU VU */
	VEP_FORMAT_YUV422SP_NV61 = 6, /* UV UV UV */
	VEP_FORMAT_YUV422SP_NV16 = 7, /* VU VU VU */
	VEP_FORMAT_YUV444 = 8,
	VEP_FORMAT_YUV420SP_NV21_10BIT = 9,
	VEP_FORMAT_YUV420SP_NV12_10BIT = 10,
	VEP_FORMAT_YUV422SP_NV61_10BIT = 11,
	VEP_FORMAT_YUV422SP_NV16_10BIT = 12,
	VEP_FORMAT_AYUV10 = 13,

	VEP_FORMAT_MAXNUM,
};

enum vep_fe_format {
	VEP_FE_FORMAT_YUV420_YV12 = VEP_FORMAT_YUV420_YV12,
	VEP_FE_FORMAT_YUV420_YU12 = VEP_FORMAT_YUV420_YU12,
	VEP_FE_FORMAT_YUV420_NV21 = VEP_FORMAT_YUV420SP_NV21, /* UV UV UV */
	VEP_FE_FORMAT_YUV420_NV12 = VEP_FORMAT_YUV420SP_NV12, /* VU VU VU */
	VEP_FE_FORMAT_YUV422_YV16 = VEP_FORMAT_YUV422_YV16,
	VEP_FE_FORMAT_YUV422_YU16 = VEP_FORMAT_YUV422_YU16,
	VEP_FE_FORMAT_YUV422_NV61 = VEP_FORMAT_YUV422SP_NV61, /* UV UV UV */
	VEP_FE_FORMAT_YUV422_NV16 = VEP_FORMAT_YUV422SP_NV16, /* VU VU VU */
};

enum vep_be_format {
	VEP_BE_FORMAT_YUV420_NV21 = VEP_FORMAT_YUV420SP_NV21, /* UV UV UV */
	VEP_BE_FORMAT_YUV420_NV12 = VEP_FORMAT_YUV420SP_NV12, /* VU VU VU */
	VEP_BE_FORMAT_YUV422_NV61 = VEP_FORMAT_YUV422SP_NV61, /* UV UV UV */
	VEP_BE_FORMAT_YUV422_NV16 = VEP_FORMAT_YUV422SP_NV16, /* VU VU VU */
	VEP_BE_FORMAT_YUV444      = VEP_FORMAT_YUV444,
	VEP_BE_FORMAT_YUV420_NV21_10BIT = VEP_FORMAT_YUV420SP_NV21_10BIT,
	VEP_BE_FORMAT_YUV420_NV12_10BIT = VEP_FORMAT_YUV420SP_NV12_10BIT,
	VEP_BE_FORMAT_YUV422_NV16_10BIT = VEP_FORMAT_YUV422SP_NV16_10BIT,
	VEP_BE_FORMAT_YUV422_NV61_10BIT = VEP_FORMAT_YUV422SP_NV61_10BIT,
	VEP_BE_FORMAT_AYUV10 = VEP_FORMAT_AYUV10,
};

enum vep_work_mode_type {
	VEP_MODE_FEONLY = 0,    /* FE test case */
	VEP_MODE_BEONLY,        /* BE test case */
	VEP_MODE_OFFLINE_P,
	VEP_MODE_OFFLINE_I,
	VEP_MODE_FE_BE_ONLINE,  /* FE to BE online mode */
	VEP_MODE_BE_ONLY_ONLINE,/* FE to BE single frame online mode */
	VEP_MODE_NUM,
};

enum vep_start_mode_type {
	VEP_START_MODE_NORMAL = 0,
	VEP_START_MODE_SELFSTART = 1,
};

typedef enum {
	DOMAIN_FE = 0,
	DOMAIN_BE,
} vep_domain_t;

struct vep_rect {
	u32 left;
	u32 top;
	u32 right;
	u32 bottom;
};

struct vep_mem {
	u64 phy;     /* physical address */
	unsigned char *virt;  /* virtual address */
	u32 size;   /* ion buffer size */
	int dmafd;            /* ion dmabuf fd */
	int handle;           /* ion handle */
};

struct vep_version {
	u32 version_major;
	u32 version_minor;
	u32 version_patchlevel;

	u32 ip_version;
};

struct dma_buf_param {
	int fd;       /* [in] */
	u32 phy_addr; /* [out] */
};

struct init_para_vep {
	u32 src_w;
	u32 src_h;
	u32 dst_w;
	u32 dst_h;
	struct vep_rect democrop;

	/* FE Input Buffer */
	struct vep_mem in_pic_cur;
	struct vep_mem in_pic_pre;
	struct vep_mem in_flag;
	struct vep_mem in_mv;

	/* FE Output Buffer */
	struct vep_mem out_lcestat_buf;
	struct vep_mem out_frmstat_buf;
	struct vep_mem out_mv;

	/* FE Input/Output Buffer loop */
	struct vep_mem out_pic_fe;
	struct vep_mem out_flag;

	/* Buffer Pool */
	struct vep_mem tnr_buf[4];
	struct vep_mem flag_buf[4];
	struct vep_mem mv_buf[4];

	/* BE SNR Buffer */
	struct vep_mem snrldr_buf[2];
	struct vep_mem snrgrad_buf[2];
	struct vep_mem snrstat_buf;
	struct vep_mem out_pic_be;
	struct vep_mem in_snrldr;
	struct vep_mem out_snrldr;
	struct vep_mem in_snrgrad;
	struct vep_mem out_snrgrad;
	struct vep_mem lce_map;

	enum vep_fe_format feFormat;
	enum vep_be_format beFormat;

	bool be_en;
	bool rcq_en;
	bool start_mode;

	u32 ystride_fe;
	u32 cstride_fe;
	u32 ystride_be;
	u32 cstride_be;
};

#define VEP_IOC_MAGIC 'V'
#define VEP_IO(nr)			_IO(VEP_IOC_MAGIC, nr)
#define VEP_IOR(nr, size)		_IOR(VEP_IOC_MAGIC, nr, size)
#define VEP_IOW(nr, size)		_IOW(VEP_IOC_MAGIC, nr, size)
#define VEP_IOWR(nr, size)		_IOWR(VEP_IOC_MAGIC, nr, size)
#define VEP_IOCTL_NR(n)		_IOC_NR(n)

#define VEP_IOC_SET_PARAM		VEP_IOW(0x0, struct init_para_vep)
#define VEP_IOC_FE_PROCESS		VEP_IO(0x1)
#define VEP_IOC_MAP_DMA_BUF		VEP_IOWR(0x2, struct dma_buf_param)
#define VEP_IOC_UNMAP_DMA_BUF	VEP_IOWR(0x3, struct dma_buf_param)
#define VEP_IOC_WAIT_IRQ		VEP_IOWR(0x4, int)

#endif
