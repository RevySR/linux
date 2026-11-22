// SPDX-License-Identifier: GPL-2.0-or-later
#ifndef __MD_REGS_TYPES_H
#define __MD_REGS_TYPES_H

/* MD */
union MD_PARA_REG {
	unsigned int dwval;
	struct {
		unsigned int minlumath : 8;
		unsigned int maxlumath : 8;
		unsigned int avglumashifter : 4;
		unsigned int pix_static_th : 2;
		unsigned int res0 : 2;
		unsigned int th_shift : 4;
		unsigned int mov_fac_nonedge : 2;
		//__u32 md_version : 1;
		unsigned int res1 : 1;
		unsigned int md_en : 1;
	} bits;
};

union MD_CONFIDENCE_PARA0_REG {
	unsigned int dwval;
	struct {
		unsigned int confidence_xth1 : 8;
		unsigned int confidence_xth2 : 8;
		unsigned int confidence_xth3 : 8;
		unsigned int confidence_xth4 : 8;
	} bits;
};

union MD_CONFIDENCE_PARA1_REG {
	unsigned int dwval;
	struct {
		unsigned int confidence_yth1 : 8;
		unsigned int confidence_yth2 : 8;
		unsigned int confidence_yth3 : 8;
		unsigned int confidence_yth4 : 8;

	} bits;
};

/*
union MD_CONFIDENCE_PARA2_REG {
	unsigned int dwval;
	struct {
		unsigned int confidence_slp1 : 8;
		unsigned int confidence_slp2 : 8;
		unsigned int confidence_slp3 : 8;
		unsigned int res0 : 8;
	} bits;
};
*/

union MD_CONFIDENCE_PARA2_REG {
	__u32 dwval;
	struct {
		__u32 confidence_slp1 : 15;
		__u32 res0 : 1;
		__u32 confidence_slp2 : 15;
		__u32 res1 : 1;
	} bits;
};

union MD_CONFIDENCE_PARA3_REG {
	__u32 dwval;
	struct {
		__u32 confidence_slp : 15;
		__u32 res0 : 17;
	} bits;
};

union MD_CNT_REG {
	unsigned int dwval;
	struct {
		unsigned int cnt : 27;
		unsigned int res : 5;
	} bits;
};

union CHROMA_MD_PARA_REG {
	unsigned int dwval;
	struct {
		unsigned int chroma_font_protect_en : 1;
		unsigned int res0 : 7;
		unsigned int chroma_font_protect_th : 8;
		unsigned int chroma_diff_th : 8;
		unsigned int chroma_font_protect_factor : 5;
		unsigned int res1 : 3;
	} bits;
};

#endif
