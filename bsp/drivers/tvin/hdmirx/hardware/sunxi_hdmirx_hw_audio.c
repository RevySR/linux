/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2024 - 2024 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner SoCs hdmirx driver.
 *
 * Copyright (C) 2024 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 */
#include "sunxi_hdmirx_hw.h"
#include "sunxi_hdmirx_ip_reg.h"
#include "../sunxi_hdmirx_define.h"
#include "../sunxi_hdmirx_system.h"
#include "../core/sunxi_hdmirx_core_event.h"
#include "../core/sunxi_hdmirx_core_portctx.h"

void hdmirx_audio_hw_set_regbase(uintptr_t reg_base)
{
	vs_base = reg_base;
	link_base = reg_base + 0x40000;
	phy_base = reg_base + 0x800;
	audio_pll_base = reg_base + 0x80000;
	//audio_info("vs_base = %p, link_base = %p, phy_base = %p, audio_pll_base = %p\n", (void *)vs_base, (void *)link_base, (void *)phy_base, (void *)audio_pll_base);
}

void hdmirx_audio_hw_power_down_apll(void)
{
	u32 tmp = 0;
	/* Power down PLL */
	tmp = HDMI_CTS_CLK | PLL_HDMI_AUDIO_SRC_EN | PLL_HDMI_AUDIO_BLOCK_EN | PLL_HDMI_AUDIO_PD;

	set_regu8_by_regu32(audio_pll_base, PLL_HDMI_AUDIO_CON2_CTL_0, tmp);

	audio_info("HdmiRxAudioPllPowerDown success!\n");
}

void hdmirx_audio_hw_power_up_apll(void)
{
	// set audio PLL active
	write_regmask_u8(audio_pll_base + PLL_HDMI_AUDIO_CON2_CTL_0, PLL_HDMI_AUDIO_PD, 0);

	// set clk_hdmi_audio enable,
	// select clk_hdmi_audio from PLL
	write_regmask_u8(audio_pll_base + CLK_HDMI_AUDIO_CTL_0, EN_CLK_HDMI_AUDIO | SEL_CLK_HDMI_AUDIO, EN_CLK_HDMI_AUDIO | SEL_PLL);

	audio_info("HdmiRxAudioPllPowerUp success!\n");
}

bool hdmirx_audio_hw_calculate_divider_settings(void *pAudioCtx, void *pSTRetParams)
{
#if 1
	/*
	 *
	 *     my %pDivLookup = (
	 *     32 => 0x8,
	 *     16 => 0x11,
	 *     8  => 0xb,
	 *     4  => 0x2,
	 *     );
	 */
	ThdmiRxAudioContext *pParams = (ThdmiRxAudioContext *)pAudioCtx;
	ThdmiRxAudioPllDividerParams *pstRetParams = (ThdmiRxAudioPllDividerParams *)pSTRetParams;
	u32 ui32CalcTMDSClk = 0x00;
	u32 ui32TempLoopCount = 0;
	u32 ui32InputFrequency = 0x00;
	u32 ui32OutputFrequency = 0x00;
	bool bXdivCalcSuccess = false;
	bool bPdivCalcSuccess = false;
	u32 aui32PcalcTable[] = {32, 16, 8, 4};
	u32 aui32PDivFactorTable[] = {0x08, 0x11, 0x0B, 0x02};
	u32 ui32ScratchPad1 = 0x00;
	u32 ui32MFactInteger;
	u32 ui32MFactRemainder = 0x00;
	u32 fMDiv;
	u32 fMFract;
	//float fMDiv;
	//float fMFract;

	// # Calculate TMDS Frequency
	// my $tmds = ( 128 * $args{fs} * $args{CTS} ) / $args{N};

	ui32OutputFrequency = 128 * pParams->fs;

	ui32CalcTMDSClk = (u32)(ui32OutputFrequency * ((u32)pParams->CTS / pParams->N));

	audio_info(" AUDIO PLL CALC: Stage 0 TMDS=%x OutputFs=%x InterRslt=%x \n", ui32CalcTMDSClk, ui32OutputFrequency,
		((ui32OutputFrequency)*pParams->CTS));

	/*
	 *
	 * # Calculate xDiv
	 * foreach my $index ( 11 .. 14 ) {
	 *
	 * my $x = ( $tmds / $args{CTS} ) * ( 2 ** $index );
		*
	 * if( $x > 2800000 ) {
	 *     $xDiv = $index - 11;
	 *     last;
	 *     }
	 * }
	 *
	 */

	for (ui32TempLoopCount = 11; ui32TempLoopCount <= 14; ++ui32TempLoopCount) {
		ui32InputFrequency = (u32)((((u32)ui32CalcTMDSClk / pParams->CTS)) * (BASE2POW(ui32TempLoopCount)));
		if (ui32InputFrequency > 2800000) {
			pstRetParams->xDiv = ui32TempLoopCount - 11;
			audio_info(" AUDIO PLL CALC: Stage 1 XDiv =%x SPad=%d LCount=%x Cond Pass !!!\n", pstRetParams->xDiv, ui32InputFrequency,
				ui32TempLoopCount);
			bXdivCalcSuccess = true;
			break;
		} else {
			audio_info(" AUDIO PLL CALC: Stage 1 SPad=%x LCount=%x Cond Fail !!!\n", ui32InputFrequency, ui32TempLoopCount);
		}
	}

	/*
	 *     # Calculate Input & Output Frequencies
	 *    my $f_in  = ( $tmds / $args{CTS} ) * ( 2 ** ( $xDiv + 11 ) );
	 * my $f_out = $args{fs} * 128;
	 */

	if (bXdivCalcSuccess == false) {
		// DBG_ASSERT( bXdivCalcSuccess == true );
		hdmirx_wrn("AUDIO PLL CALC: bXdivCalc Failed !!!\n");
		return false;
	}

	audio_info("AUDIO PLL CALC: Stage 2 Fin=%d Fout=%d\n", ui32InputFrequency, ui32OutputFrequency);

	/*
	 *     # Calculate pDiv & mDiv
	 * foreach my $p ( 32, 16, 8, 4 ) {
	 *         my $m = ( $f_out * $p ) / $f_in;
	 *         if( ( $m >= 27 ) && ( $m <= 92 ) ) {
	 *             $mDiv = $m;
	 *             $pDiv = $pDivLookup{$p};
	 *             last;
	 *     }
	 * }
	 */

	for (ui32TempLoopCount = 0; ui32TempLoopCount < 4; ++ui32TempLoopCount) {
		ui32ScratchPad1 = (u32)(ui32OutputFrequency * ((u32)aui32PcalcTable[ui32TempLoopCount] / ui32InputFrequency));

		/*
			* CRPR ID: bl33#5585 - select HDMI Format 1080p60@ 12 bit in Astro Generator
			* select AC3 with sampling freq=32khz externally from Audio precision Connecting
			* to Astro Generator, No audio is heard
			* In Above sequence Received N and CTS values are [N:6272][CTS:113696] but expected values are
			* [N:4096][CTS:74250] as per the standard. In the Calculation of mDiv and pDiv factors,
			* Resultant value of mDiv based on above N and CTS, is falling beyod lower assumed range of
			* ( 27 < mDiv < 92 ). Range is Modified to ( 24 < mDiv < 92 ) and PLL is configured
			* with this modified range, able to hear the audio under reported sequence.
		*/
		// if ( ui32ScratchPad1 >= 27 &&  ui32ScratchPad1 <= 92 )
		if (ui32ScratchPad1 >= 24 && ui32ScratchPad1 <= 92) {
			pstRetParams->mDiv = ui32ScratchPad1;
			pstRetParams->pDiv = aui32PDivFactorTable[ui32TempLoopCount];

			bPdivCalcSuccess = true;

			audio_info(" AUDIO PLL CALC: Stage 3 mDiv=%d pDiv=%d LoopCnt=%d Calc Pass !!!\n", pstRetParams->mDiv, pstRetParams->pDiv,
				ui32TempLoopCount);

			break;

		} else {
			audio_info(" AUDIO PLL CALC: Stage 3 LoopCnt=%d Scpad=%u Calc Prog !!!\n", ui32TempLoopCount, ui32ScratchPad1);
		}
	}

	if (bPdivCalcSuccess == false) {
		// DBG_ASSERT( bPdivCalcSuccess == true );
		hdmirx_wrn("AUDIO PLL CALC: bPdivCalc Failed !!!\n");
		return false;
	}

	if (ui32TempLoopCount > 3) {
		hdmirx_wrn("hdmirx_audio_hw_calculate_divider_settings error\n");
		return false;
	}

	fMDiv = ((u32)ui32OutputFrequency * aui32PcalcTable[ui32TempLoopCount]) / ui32InputFrequency;
	ui32MFactInteger = (u32)fMDiv;
	fMFract = fMDiv - ui32MFactInteger;
	audio_info(" AUDIO PLL CALC: Stage 4 MDiv=%d MFract=%d MInt=%d\n", fMDiv, fMFract, ui32MFactInteger);

	for (ui32TempLoopCount = 1; ui32TempLoopCount < 15; ++ui32TempLoopCount) {
		if (fMFract >= (1.0 / BASE2POW(ui32TempLoopCount))) {
			ui32MFactRemainder |= BASE2POW(15 - ui32TempLoopCount);
			fMFract -= (1.0 / BASE2POW(ui32TempLoopCount));

			audio_info(" AUDIO PLL CALC: Stage 5 MFract=%d Mrem=%d aftr Corr LoopCnt=%d !!!\n", fMFract, ui32MFactRemainder, ui32TempLoopCount);
		} else {
			audio_info(" AUDIO PLL CALC: Stage 5 LoopCnt=%d No Corr \n", ui32TempLoopCount);
		}
	}

	/*
		*
		# Create Results Hash
			my %results = (
				xDiv  => $xDiv,
				pDiv  => $pDiv,
				mDiv  => $mDiv,
				mInt  => $mInt,
				mFrac => $mFrac,
			);
	*
	*/

	// pstRetParams->xDiv  = pParams->xDiv;
	// pstRetParams->pDiv  = pParams->pDiv;
	// pstRetParams->mDiv  = pParams->mDiv;
	pstRetParams->mInt = ui32MFactInteger;
	pstRetParams->mFrac = ui32MFactRemainder;

	audio_info(" AUDIO PLL CALC DBG :: Stage 6 xDiv=%d pDiv=%d mDiv=%d mInt=%d mRem=%d \n", pstRetParams->xDiv, pstRetParams->pDiv,
		pstRetParams->mDiv, pstRetParams->mInt, pstRetParams->mFrac);
#endif
	return true;
}

bool hdmirx_audio_hw_init_apll(void *pAudioContex)
{
	// TODO, please implement this function according to rmhdmirx_Cfg_InitAudioPll
	struct HDMIRx_AudioContext *pCtx = (struct HDMIRx_AudioContext *)pAudioContex;
	ThdmiRxAudioPllDividerParams stAudioPLLDivFact = {0, 0, 0, 0, 0};
	u32 tmp = 0;
	// stAudioPLLDivFact.mDiv = 0;  // avoid no use variable

	if (!hdmirx_audio_hw_calculate_divider_settings(&pCtx->ctx, &stAudioPLLDivFact)) {
		audio_info("%s: HdmiRxAudio_InitAPLL HdmiRxAudio_CalculateDividerSettings Failed\n", __func__);
		return false;
	}
	/* Power down PLL */
	hdmirx_audio_hw_power_down_apll();
	set_regu8_by_regu32(audio_pll_base, PLL_HDMI_AUDIO_CON1_CTL_0, AUDIO_PLL_CON1_CTL_VALUE);
	/* write P-divider */
	tmp = get_regu32_by_regu8(audio_pll_base, PLL_HDMI_AUDIO_CON2_CTL_0);
	tmp |= PLL_HDMI_AUDIO_DIRECTI;     // set bypass
	tmp &= ~PLL_HDMI_AUDIO_PDEC_MASK;  // clear pDiv part
	tmp |= (((u32)stAudioPLLDivFact.pDiv) << 9);
	set_regu8_by_regu32(audio_pll_base, PLL_HDMI_AUDIO_CON2_CTL_0, tmp);
	/* Power up PLL */
	hdmirx_audio_hw_power_up_apll();

	/* wait for ~300us */
	do {
		tmp = get_regu32_by_regu8(audio_pll_base, PLL_HDMI_AUDIO_STA_CTL_0);
	} while (tmp & PLL_HDMI_AUDIO_BLOCKED);

	tmp = get_regu32_by_regu8(audio_pll_base, PLL_HDMI_AUDIO_CON2_CTL_0);
	tmp &= ~PLL_HDMI_AUDIO_BLOCK_EN;
	set_regu8_by_regu32(audio_pll_base, PLL_HDMI_AUDIO_CON2_CTL_0, tmp);

	/* Write M-divider */
	tmp = HDMI_CTS_CLK;
	tmp |= (((u32)stAudioPLLDivFact.mFrac) & 0x7FFF);
	tmp |= ((((u32)stAudioPLLDivFact.mInt) & 0x1FF) << 15);
	set_regu8_by_regu32(audio_pll_base, HDMI_AUDIO_PLLFRAC_CTL_0, tmp);

	tmp |= HDMI_AUDIO_PLLFRAC_REQ;
	set_regu8_by_regu32(audio_pll_base, HDMI_AUDIO_PLLFRAC_CTL_0, tmp);

	/* Write X-divider */
	tmp = get_regu32_by_regu8(audio_pll_base, CGU_MISC_CTL_0);
	tmp |= SEL_HDMI_NDIV;
	tmp &= ~HDMI_X_DIVIDE_MASK;
	tmp |= (((u32)stAudioPLLDivFact.xDiv) << 0x01);
	audio_info("%s init set 0x%x xDiv = 0x%x\n", __func__, tmp, ((u32)stAudioPLLDivFact.xDiv));

	return true;
}

bool hdmirx_audio_hw_update_apll(void *pAudioCtx)
{
	u8 pDiv, xDiv;
	u16 mDiv;
	u32 tmp;
	ThdmiRxAudioContext *pParams = (ThdmiRxAudioContext *)pAudioCtx;
	ThdmiRxAudioPllDividerParams stAudioPLLDivFact = {0, 0, 0, 0, 0};

	stAudioPLLDivFact.mDiv = 0;  // avoid no use variable

	if (pParams == NULL) {
		return false;
	}

	tmp = get_regu32_by_regu8(audio_pll_base, CGU_MISC_CTL_0);
	xDiv = (tmp & HDMI_X_DIVIDE_MASK) >> 1;

	tmp = get_regu32_by_regu8(audio_pll_base, PLL_HDMI_AUDIO_CON2_CTL_0);
	pDiv = (tmp & PLL_HDMI_AUDIO_PDEC_MASK) >> 9;

	tmp = get_regu32_by_regu8(audio_pll_base, HDMI_AUDIO_PLLFRAC_CTL_0);
	mDiv = (tmp & HDMI_AUDIO_PLLFRAC_CTRL_MASK) >> 15;
	if (!hdmirx_audio_hw_calculate_divider_settings(pParams, &stAudioPLLDivFact)) {
		return false;
	}

	if ((stAudioPLLDivFact.xDiv == xDiv) && (stAudioPLLDivFact.pDiv == pDiv)) {
	} else {
		/* Write P-divider */
		tmp = get_regu32_by_regu8(audio_pll_base, PLL_HDMI_AUDIO_CON2_CTL_0);
		tmp |= PLL_HDMI_AUDIO_PREQ;
		tmp &= ~PLL_HDMI_AUDIO_PDEC_MASK;
		tmp |= (((u32)stAudioPLLDivFact.pDiv) << 9);

		set_regu8_by_regu32(audio_pll_base, PLL_HDMI_AUDIO_CON2_CTL_0, tmp);

		do {
			tmp = get_regu32_by_regu8(audio_pll_base, PLL_HDMI_AUDIO_CON2_CTL_0);

		} while (tmp & PLL_HDMI_AUDIO_PREQ);

		/* Write X-divider */
		tmp = get_regu32_by_regu8(audio_pll_base, CGU_MISC_CTL_0);
		tmp |= SEL_HDMI_NDIV;
		tmp &= ~HDMI_X_DIVIDE_MASK;
		tmp |= (((u32)stAudioPLLDivFact.xDiv) << 0x01);

		audio_info("@@ update set 0x18 0x%x xDiv = 0x%x", tmp, ((u32)stAudioPLLDivFact.xDiv));

		set_regu8_by_regu32(audio_pll_base, CGU_MISC_CTL_0, tmp);

		audio_info("AUDIO PLL CALC DBG :: Updated!\n");
	}
	return true;
}

bool hdmirx_audio_hw_reset_apll(void)
{
	// TODO, please implement this function according to rmhdmirx_Cfg_ResetAudioPll
	u32 tmp = 0;

	tmp = get_regu32_by_regu8(audio_pll_base, PLL_HDMI_AUDIO_CON2_CTL_0);
	tmp |= (PLL_HDMI_AUDIO_PD | PLL_HDMI_AUDIO_BLOCK_EN);
	set_regu8_by_regu32(audio_pll_base, PLL_HDMI_AUDIO_CON2_CTL_0, tmp);

	tmp = 0;
	tmp = get_regu32_by_regu8(audio_pll_base, HDMI_AUDIO_PLLFRAC_CTL_0);
	tmp |= HDMI_AUDIO_PLLFRAC_PD;
	set_regu8_by_regu32(audio_pll_base, HDMI_AUDIO_PLLFRAC_CTL_0, tmp);

	tmp = 0;

	tmp = get_regu32_by_regu8(audio_pll_base, CGU_MISC_CTL_0);
	tmp &= ~SEL_HDMI_NDIV;
	set_regu8_by_regu32(audio_pll_base, CGU_MISC_CTL_0, tmp);

	return true;
}

bool hdmirx_audio_hw_set_apll(void *pAudioContext)
{
	u32 tmp = 0;
	struct HDMIRx_AudioContext *pAudioCtx = (struct HDMIRx_AudioContext *)pAudioContext;
	ThdmiRxAudioContext stTempAudioPLLParams;
	ThdmiRxAudioContext *pParams;
	memset(&stTempAudioPLLParams, 0, sizeof(ThdmiRxAudioContext));
	pParams = &stTempAudioPLLParams;

	pParams->N = pAudioCtx->ctx.N;
	pParams->CTS = pAudioCtx->ctx.CTS;
	pParams->fs = pAudioCtx->ctx.fs;

	if ((pAudioCtx->sui32PrevN != pAudioCtx->ctx.N) || (pAudioCtx->sui32PrevFs != pAudioCtx->ctx.fs)) {
		audio_info("Audio: N change from 0x%x to 0x%x,	fs change from 0x%x to %x, CTS = 0x%x\n", pAudioCtx->sui32PrevN, pAudioCtx->ctx.N,
			pAudioCtx->sui32PrevFs, pAudioCtx->ctx.fs, pAudioCtx->ctx.CTS);
		hdmirx_audio_hw_reset_apll();
		pAudioCtx->sui32PrevN = pAudioCtx->ctx.N;
		pAudioCtx->sui32PrevFs = pAudioCtx->ctx.fs;

		/* Init required ? */
		tmp = get_regu32_by_regu8(audio_pll_base, HDMI_AUDIO_PLLFRAC_CTL_0);
		if ((tmp & HDMI_AUDIO_PLLFRAC_PD) == HDMI_AUDIO_PLLFRAC_PD) {
			audio_info("%s: Calling Init ", __FUNCTION__);
			hdmirx_audio_hw_init_apll(pParams);
		} else {
			audio_info("%s: Calling Update", __FUNCTION__);
			hdmirx_audio_hw_update_apll(pParams);
		}
	}
	return true;
}

bool hdmirx_audio_hw_get_fs_from_apll(void *pAudioContext)
{
	u8 data;
	struct HDMIRx_AudioContext *pAudioCtx = (struct HDMIRx_AudioContext *)pAudioContext;
	data = hdmirx_readreg_u8(link_base + AUDIO_FREQ_DET_STATUS);

	switch ((data & APLL_FS_MASK) >> APLL_FS_SHIFT) {
	case APLL_FS_32K:
		pAudioCtx->ctx.audioPLLfs = 32;
		break;
	case APLL_FS_44K:
		pAudioCtx->ctx.audioPLLfs = 44;
		break;
	case APLL_FS_48K:
		pAudioCtx->ctx.audioPLLfs = 48;
		break;
	case APLL_FS_88K:
		pAudioCtx->ctx.audioPLLfs = 88;
		break;
	case APLL_FS_96K:
		pAudioCtx->ctx.audioPLLfs = 96;
		break;
	case APLL_FS_176K:
		pAudioCtx->ctx.audioPLLfs = 176;
		break;
	case APLL_FS_192K:
		pAudioCtx->ctx.audioPLLfs = 192;
		break;
	default:
		pAudioCtx->ctx.audioPLLfs = 32;
	break;
	}
	return true;
}

bool hdmirx_audio_hw_get_n_cts(void *pAudioContext)
{
	u32 n, cts;
	struct HDMIRx_AudioContext *pAudioCtx = (struct HDMIRx_AudioContext *)pAudioContext;
	n = hdmirx_readreg_u8(link_base + N_REGISTER_0);
	n |= (hdmirx_readreg_u8(link_base + N_REGISTER_1) << SHIFT_ONE_BYTE);
	n |= ((hdmirx_readreg_u8(link_base + N_REGISTER_2) & 0xF) << (SHIFT_ONE_BYTE * 2));

	cts = hdmirx_readreg_u8(link_base + CTS_REGISTER_0);
	cts |= (hdmirx_readreg_u8(link_base + CTS_REGISTER_1) << SHIFT_ONE_BYTE);
	cts |= ((hdmirx_readreg_u8(link_base + CTS_REGISTER_2) & 0xF) << (SHIFT_ONE_BYTE * 2));

	audio_info("%s: Audio N 0x%x CTS 0x%x", __func__, n, cts);
	pAudioCtx->ctx.N = n;
	pAudioCtx->ctx.CTS = cts;
	hdmirx_audio_hw_get_fs_from_apll(pAudioCtx);

	return true;
}

bool hdmirx_audio_hw_get_fs_from_cs(void *pAudioContext)
{
	u8 data;
	struct HDMIRx_AudioContext *pAudioCtx = (struct HDMIRx_AudioContext *)pAudioContext;
	data = hdmirx_readreg_u8(link_base + AUDIO_CHANNEL_STATUS4);

	switch (data & CS_SAMPLE_FREQ) {
	case 2:
		pAudioCtx->ctx.fs = 48000;
		break;
	case 3:
		pAudioCtx->ctx.fs = 32000;
		break;
	case 8:
		pAudioCtx->ctx.fs = 82000;
		break;
	case 0xa:
		pAudioCtx->ctx.fs = 88200;
		break;
	case 0xc:
		pAudioCtx->ctx.fs = 176400;
		break;
	case 0xe:
		pAudioCtx->ctx.fs = 192000;
		break;
	case 0x9:
		pAudioCtx->ctx.fs = 192000;
	break;
	default:
		pAudioCtx->ctx.fs = 44100;
		break;
	}

	return true;
}

bool hdmirx_audio_hw_reset_audio_block(void *pAudioContext)
{
	struct HDMIRx_AudioContext *pAudioCtx = (struct HDMIRx_AudioContext *)pAudioContext;
	ThdmiRxAudioContext stTempAudioPLLParams;
	ThdmiRxAudioContext *pParams = &stTempAudioPLLParams;
	u32 tmp = 0;

	hdmirx_audio_hw_get_fs_from_apll(pAudioCtx);

	pParams->N = pAudioCtx->ctx.N;
	pParams->CTS = pAudioCtx->ctx.CTS;
	pParams->fs = pAudioCtx->ctx.audioPLLfs * 1000;

	tmp = SYSTEM_PD_AUDIO | PM_MSK_PHY_CDR_LK | PM_MSK_SIGNAL | PM_MSK_5V;
	/*reset system_pd_audio*/
	hdmirx_writereg_u8(link_base + SYSTEM_CONTROL_3, tmp);  // SYSTEM_PD_AUDIO SYSTEM_PD_AUDIO_T

	/*reset system_pd_audio_t*/
	write_regmask_u8(link_base + SYSTEM_CONTROL_3, SYSTEM_PD_AUDIO_T, SYSTEM_PD_AUDIO_T);

	hdmirx_audio_hw_reset_apll();

	hdmirx_audio_hw_init_apll(pParams);

	/*clear reset system_pd_audio_t*/
	write_regmask_u8(link_base + SYSTEM_CONTROL_3, SYSTEM_PD_AUDIO_T, 0);

	write_regmask_u8(link_base + SYSTEM_CONTROL_3, SYSTEM_PD_AUDIO, 0);
	return true;
}

void hdmirx_audio_hw_hbr_patch(u8 audio_type)
{
	if (audio_type & REC_HBR) {
		hdmirx_writereg_u8(link_base + AUDIO_PLL_DEBUG, 0xFF);
		write_regmask_u8(link_base + AUDIO_FREQ_DET_CONTROL, SEL_APLL_LOL, 0x10);
		write_regmask_u8(link_base + AUDIO_PLL_CONTROL_1, APLL_STABLE_OVERRIDE, APLL_STABLE_OVERRIDE);
	} else {
		hdmirx_writereg_u8(link_base + AUDIO_PLL_DEBUG, 0x00);
		write_regmask_u8(link_base + AUDIO_FREQ_DET_CONTROL, SEL_APLL_LOL, 0x0);
		write_regmask_u8(link_base + AUDIO_PLL_CONTROL_1, APLL_STABLE_OVERRIDE, APLL_STABLE_OVERRIDE);
	}
}

u8 hdmirx_audio_hw_get_type(void)
{
	return hdmirx_readreg_u8(link_base + AUDIO_FORMAT_CONTROL) & REC_TYPES;
}

void hdmirx_audio_hw_i2s_enable_output(bool isEnable)
{
	write_regmask_u8(link_base + AUDIO_FORMAT_CONTROL, I2S_EN, isEnable ? I2S_EN : 0);
}

void hdmirx_audio_hw_pd_reset(void)
{
	log_trace();
	/*reset system_pd_audio_t*/
	write_regmask_u8(link_base + SYSTEM_CONTROL_3, SYSTEM_PD_AUDIO, SYSTEM_PD_AUDIO);
	write_regmask_u8(link_base + SYSTEM_CONTROL_3, SYSTEM_PD_AUDIO_T, SYSTEM_PD_AUDIO_T);
	write_regmask_u8(link_base + SYSTEM_CONTROL_3, SYSTEM_PD_AUDIO_T, 0);
	write_regmask_u8(link_base + SYSTEM_CONTROL_3, SYSTEM_PD_AUDIO, 0);
}
