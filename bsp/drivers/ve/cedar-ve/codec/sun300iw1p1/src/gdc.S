	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.globl	__floatunsisf
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC2:
	.string	"cedarc"
	.align	2
.LC3:
	.string	"%s: %s <%s:%u>: calib_w&h[%d x %d] is valid, force setup to 1920x1080\n"
	.globl	__divsf3
	.globl	__mulsf3
	.text
	.align	1
	.globl	LDC_K_Adjust
	.type	LDC_K_Adjust, @function
LDC_K_Adjust:
	addi	sp,sp,-48
	sw	ra,44(sp)
	sw	s0,40(sp)
	sw	s1,36(sp)
	addi	s0,sp,48
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s2,32(sp)
	mv	s1,a0
	lw	a0,1072(a0)
	call	__floatunsisf
	mv	s7,a0
	lw	a0,1076(s1)
	call	__floatunsisf
	mv	s6,a0
	lw	a0,1084(s1)
	call	__floatunsisf
	mv	s4,a0
	mv	s5,a0
	lw	a0,1080(s1)
	call	__floatunsisf
	lw	a5,1092(s1)
	mv	s3,a0
	andi	a5,a5,-3
	bne	a5,zero,.L2
	mv	s4,a0
	mv	s3,s5
	.align	1
.L2:
	lw	a5,756(s1)
	beq	a5,zero,.L3
	lw	a4,760(s1)
	bne	a4,zero,.L4
	.align	1
.L3:
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,3
	bgtu	a3,a4,.L5
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC2)
	lui	a0,%hi(.LC3)
	lw	a6,760(s1)
	lw	a1,12(a1)
	li	a4,47
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC2)
	addi	a0,a0,%lo(.LC3)
	call	printk
	.align	1
.L5:
	li	a5,1920
	sw	a5,756(s1)
	li	a5,1080
	sw	a5,760(s1)
	.align	1
.L4:
	lw	a0,756(s1)
	call	__floatunsisf
	mv	s5,a0
	mv	a1,a0
	mv	a0,s7
	call	__divsf3
	mv	a1,a0
	mv	s7,a0
	lw	a0,764(s1)
	call	__mulsf3
	sw	a0,764(s1)
	lw	a0,760(s1)
	call	__floatunsisf
	mv	s2,a0
	mv	a1,a0
	mv	a0,s6
	call	__divsf3
	mv	a1,a0
	mv	s6,a0
	lw	a0,768(s1)
	call	__mulsf3
	mv	a1,s7
	sw	a0,768(s1)
	lw	a0,772(s1)
	call	__mulsf3
	mv	a1,s6
	sw	a0,772(s1)
	lw	a0,776(s1)
	call	__mulsf3
	mv	a1,s5
	sw	a0,776(s1)
	mv	a0,s4
	call	__divsf3
	mv	a1,a0
	mv	s4,a0
	lw	a0,780(s1)
	call	__mulsf3
	mv	a1,s2
	sw	a0,780(s1)
	mv	a0,s3
	call	__divsf3
	mv	a1,a0
	mv	s2,a0
	lw	a0,784(s1)
	call	__mulsf3
	mv	a1,s4
	sw	a0,784(s1)
	lw	a0,788(s1)
	call	__mulsf3
	mv	a1,s2
	sw	a0,788(s1)
	lw	a0,792(s1)
	call	__mulsf3
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	sw	a0,792(s1)
	lw	s1,36(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	addi	sp,sp,48
	jr	ra
	.size	LDC_K_Adjust, .-LDC_K_Adjust
	.section	.rodata.str1.4
	.align	2
.LC4:
	.string	"%s: %s <%s:%u>: func = %s, line = %d\n"
	.align	2
.LC5:
	.string	"%s: %s <%s:%u>: \033[40;31mmalloc failed, size = %d\033[0m\n"
	.text
	.align	1
	.globl	GdcCreate
	.type	GdcCreate, @function
GdcCreate:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	sw	s1,20(sp)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a4,3
	mv	s3,a0
	mv	s2,a5
	bgtu	a3,a4,.L11
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	lui	a5,%hi(.LANCHOR0+16)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(.LANCHOR0+16)
	lui	a2,%hi(.LC2)
	lui	a0,%hi(.LC4)
	lw	a1,12(a1)
	li	a6,237
	li	a4,237
	mv	a3,a5
	addi	a2,a2,%lo(.LC2)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L11:
	lui	a5,%hi(kmalloc_caches)
	addi	a5,a5,%lo(kmalloc_caches)
	lw	a0,44(a5)
	li	a1,4096
	addi	a1,a1,-576
	call	kmem_cache_alloc
	mv	s1,a0
	bne	a0,zero,.L12
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L10
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+16)
	lui	a2,%hi(.LC2)
	lui	a0,%hi(.LC5)
	lw	a1,24(a1)
	li	a5,1120
	li	a4,241
	addi	a3,a3,%lo(.LANCHOR0+16)
	addi	a2,a2,%lo(.LC2)
	addi	a0,a0,%lo(.LC5)
	call	printk
	.align	1
.L10:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L12:
	li	a2,1120
	li	a1,0
	call	memset
	li	a2,48
	mv	a1,s3
	addi	a0,s1,1072
	call	memcpy
	j	.L10
	.size	GdcCreate, .-GdcCreate
	.section	.rodata.str1.4
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: \033[40;31mparam error\033[0m\n"
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC8:
	.string	"** lut_size = %d, lut_offset_size = %d, birds_lut_size = %d"
	.align	2
.LC9:
	.string	"\n"
	.align	2
.LC10:
	.string	"inputW&H = %d, %d; outputW&H = %d, %d"
	.align	2
.LC11:
	.string	"%s: %s <%s:%u>: \033[40;31mpalloc failed, size = %d\033[0m\n"
	.align	2
.LC12:
	.string	"%s: %s <%s:%u>: \033[40;31mGdc_Warp_LDC_Pro: lut info error, data = %p, size = %d, %d\033[0m\n"
	.text
	.align	1
	.globl	GdcSetupParam
	.type	GdcSetupParam, @function
GdcSetupParam:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s2,48(sp)
	addi	s0,sp,64
	sw	ra,60(sp)
	sw	s1,52(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	bne	a0,zero,.L16
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	li	s3,-1
	bgtu	a4,a5,.L15
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+28)
	lui	a2,%hi(.LC2)
	lui	a0,%hi(.LC6)
	lw	a1,24(a5)
	li	a4,256
	addi	a3,a3,%lo(.LANCHOR0+28)
	addi	a2,a2,%lo(.LC2)
	addi	a0,a0,%lo(.LC6)
	call	printk
	.align	1
.L15:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
	lw	s8,24(sp)
	mv	a0,s3
	lw	s3,44(sp)
	addi	sp,sp,64
	jr	ra
	.align	1
.L16:
	addi	s3,a0,732
	mv	s1,a0
	li	a2,252
	mv	a0,s3
	call	memcpy
	mv	a0,s1
	call	LDC_K_Adjust
	lbu	a5,732(s1)
	addi	a4,s1,1024
	sb	a5,0(s1)
	lhu	a3,1072(s1)
	lw	a5,52(a4)
	sh	a3,4(s1)
	bfoz	a5,a5,15,0
	addi	a3,a3,7
	sh	a5,6(s1)
	andi	a3,a3,-8
	addi	a5,a5,7
	sh	a3,8(s1)
	andi	a5,a5,-8
	addi	a3,s1,896
	sh	a5,10(s1)
	lw	a5,44(a3)
	lhu	a3,936(s1)
	bfoz	a5,a5,15,0
	sh	a3,68(s1)
	sh	a5,70(s1)
	addi	a3,a3,7
	addi	a5,a5,7
	andi	a3,a3,-8
	andi	a5,a5,-8
	sh	a3,72(s1)
	sh	a5,74(s1)
	lhu	a3,1080(s1)
	lw	a5,60(a4)
	sh	a3,36(s1)
	bfoz	a5,a5,15,0
	addi	a3,a3,15
	andi	a3,a3,-16
	sh	a5,38(s1)
	addi	a5,a5,15
	andi	a5,a5,-16
	addi	a2,s1,4
	mv	a4,s3
	addi	a1,s1,100
	mv	a0,s1
	sh	a3,40(s1)
	addi	a3,s1,36
	sh	a5,42(s1)
	sw	a2,-52(s0)
	call	GDC_InitLutHeader
	lw	a2,-52(s0)
	mv	a4,s3
	addi	a3,s1,68
	addi	a1,s1,160
	mv	a0,s1
	call	GDC_InitLutHeader
	lw	a5,736(s1)
	sw	a5,220(s1)
	bne	a5,zero,.L18
	.align	1
.L47:
	mv	a0,s1
	call	GDCSetLDCParams
	.align	1
.L19:
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	s8,2
	bgtu	a5,s8,.L29
	lui	s3,%hi(CDC_LOG_LEVEL_NAME)
	lui	s4,%hi(.LANCHOR0+44)
	addi	s3,s3,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s3)
	addi	s4,s4,%lo(.LANCHOR0+44)
	lui	s7,%hi(.LC2)
	lui	s6,%hi(.LC7)
	li	a4,77
	mv	a3,s4
	addi	a2,s7,%lo(.LC2)
	addi	a0,s6,%lo(.LC7)
	call	printk
	lw	a3,196(s1)
	lw	a2,148(s1)
	lw	a1,136(s1)
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	PRINTK_FLOAT
	lui	s5,%hi(.LC9)
	addi	a0,s5,%lo(.LC9)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	bgtu	a5,s8,.L29
	lw	a1,8(s3)
	li	a4,81
	mv	a3,s4
	addi	a2,s7,%lo(.LC2)
	addi	a0,s6,%lo(.LC7)
	call	printk
	addi	a5,s1,1024
	lw	a4,60(a5)
	lw	a3,56(a5)
	lw	a2,52(a5)
	lw	a1,48(a5)
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	PRINTK_FLOAT
	addi	a0,s5,%lo(.LC9)
	call	printk
	.align	1
.L29:
	lw	a5,140(s1)
	bne	a5,zero,.L31
	addi	a5,s1,1024
	lw	a4,80(a5)
	lw	a2,76(a5)
	lw	a4,16(a4)
	lw	a1,72(a5)
	lw	a0,136(s1)
	jalr	a4
	sw	a0,140(s1)
	bne	a0,zero,.L32
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L34
	lw	a5,136(s1)
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,92
	.align	1
.L48:
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+44)
	lui	a2,%hi(.LC2)
	lui	a0,%hi(.LC11)
	lw	a1,24(a1)
	addi	a3,a3,%lo(.LANCHOR0+44)
	addi	a2,a2,%lo(.LC2)
	addi	a0,a0,%lo(.LC11)
	call	printk
	.align	1
.L34:
	lw	a5,736(s1)
	li	s3,0
	bnec	a5,1,.L15
	lw	a5,744(s1)
	beq	a5,zero,.L39
	lw	a2,748(s1)
	lw	a4,136(s1)
	bne	a2,a4,.L39
	lw	a0,140(s1)
	mv	a1,a5
	call	memcpy
	j	.L15
	.align	1
.L18:
	beqc	a5,1,.L47
	bnec	a5,2,.L21
	mv	a0,s1
	call	GDCSetPano180Params
	j	.L19
	.align	1
.L21:
	bnec	a5,3,.L22
	mv	a0,s1
	call	GDCSetPano360Params
	j	.L19
	.align	1
.L22:
	bnec	a5,4,.L23
	mv	a0,s1
	call	GDCSetNormalFishEyeParams
	j	.L19
	.align	1
.L23:
	bnec	a5,5,.L24
	mv	a0,s1
	call	GDCSetFish2WideParams
	j	.L19
	.align	1
.L24:
	bnec	a5,6,.L25
	mv	a0,s1
	call	GDCSetPerspectiveProjParams
	j	.L19
	.align	1
.L25:
	bnec	a5,7,.L26
	mv	a0,s1
	call	GDCSetLDCParams
	mv	a0,s1
	call	GDCSetBirdsEyeParams
	j	.L19
	.align	1
.L26:
	bnec	a5,8,.L27
	mv	a0,s1
	call	GDC_SetUserParams
	j	.L19
	.align	1
.L27:
	bnec	a5,9,.L19
	mv	a0,s1
	call	GDC_SetZoomParams
	j	.L19
	.align	1
.L32:
	lw	a5,1104(s1)
	lw	a5,32(a5)
	jalr	a5
	sw	a0,144(s1)
	.align	1
.L31:
	lw	a5,152(s1)
	bne	a5,zero,.L35
	addi	a5,s1,1024
	lw	a4,80(a5)
	lw	a2,76(a5)
	lw	a4,16(a4)
	lw	a1,72(a5)
	lw	a0,148(s1)
	jalr	a4
	sw	a0,152(s1)
	bne	a0,zero,.L36
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L34
	lw	a5,148(s1)
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,104
	j	.L48
	.align	1
.L36:
	lw	a5,1104(s1)
	lw	a5,32(a5)
	jalr	a5
	sw	a0,156(s1)
	.align	1
.L35:
	lw	a5,200(s1)
	bne	a5,zero,.L34
	addi	a5,s1,1024
	lw	a4,80(a5)
	lw	a2,76(a5)
	lw	a4,16(a4)
	lw	a1,72(a5)
	lw	a0,196(s1)
	jalr	a4
	sw	a0,200(s1)
	bne	a0,zero,.L38
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L34
	lw	a5,196(s1)
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,117
	j	.L48
	.align	1
.L38:
	lw	a5,1104(s1)
	lw	a5,32(a5)
	jalr	a5
	sw	a0,204(s1)
	j	.L34
	.align	1
.L39:
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a4,6
	li	s3,0
	bgtu	a3,a4,.L15
	lui	a0,%hi(CDC_LOG_LEVEL_NAME)
	addi	a0,a0,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a0)
	lw	a7,136(s1)
	lw	a6,748(s1)
	lui	a3,%hi(.LANCHOR0+28)
	lui	a2,%hi(.LC2)
	lui	a0,%hi(.LC12)
	li	a4,274
	addi	a3,a3,%lo(.LANCHOR0+28)
	addi	a2,a2,%lo(.LC2)
	addi	a0,a0,%lo(.LC12)
	call	printk
	j	.L15
	.size	GdcSetupParam, .-GdcSetupParam
	.section	.rodata.str1.4
	.align	2
.LC13:
	.string	"gdcTop->lut_undist.bypass = %d, warpMode = %d, bLBC_en = %d"
	.text
	.align	1
	.globl	GdcCalculateLUT
	.type	GdcCalculateLUT, @function
GdcCalculateLUT:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	mv	s1,a0
	bgtu	a4,a5,.L50
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+56)
	lui	a2,%hi(.LC2)
	lui	a0,%hi(.LC7)
	li	a4,286
	addi	a3,a3,%lo(.LANCHOR0+56)
	addi	a2,a2,%lo(.LC2)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lbu	a3,128(s1)
	lw	a2,220(s1)
	lw	a1,120(s1)
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L50:
	lw	a5,120(s1)
	bne	a5,zero,.L51
	lw	a1,220(s1)
	bnec	a1,7,.L52
	addi	a0,s1,220
	call	GDC_InitProjMat
	li	a1,7
	mv	a0,s1
	call	GDC_CalLUT
	li	a1,0
	mv	a0,s1
	.align	1
.L53:
	call	GDC_CalLUT
	j	.L51
	.align	1
.L52:
	lbu	a5,128(s1)
	mv	a0,s1
	beq	a5,zero,.L53
	call	GDC_CalLUT_LBCMode
	.align	1
.L51:
	lw	a0,140(s1)
	beq	a0,zero,.L54
	lw	a5,1104(s1)
	lw	a1,136(s1)
	lw	a5,28(a5)
	jalr	a5
	.align	1
.L54:
	lw	a0,152(s1)
	beq	a0,zero,.L55
	lw	a5,1104(s1)
	lw	a1,148(s1)
	lw	a5,28(a5)
	jalr	a5
	.align	1
.L55:
	lw	a0,200(s1)
	beq	a0,zero,.L49
	lw	a5,1104(s1)
	lw	a1,196(s1)
	lw	a5,28(a5)
	jalr	a5
	.align	1
.L49:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	GdcCalculateLUT, .-GdcCalculateLUT
	.globl	__lesf2
	.globl	__gesf2
	.globl	__fixsfsi
	.globl	__subsf3
	.section	.rodata.str1.4
	.align	2
.LC19:
	.string	"reg_config reg_lbc_blk = 0x%x"
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC14:
	.word	1100480512
	.align	2
.LC15:
	.word	1065353216
	.align	2
.LC16:
	.word	1101004800
	.align	2
.LC17:
	.word	1097859072
	.align	2
.LC18:
	.word	1108082688
	.text
	.align	1
	.globl	GdcConfigLbcBlkHeightReg
	.type	GdcConfigLbcBlkHeightReg, @function
GdcConfigLbcBlkHeightReg:
	addi	sp,sp,-144
	sw	s3,124(sp)
	lui	s3,%hi(.LANCHOR0)
	sw	ra,140(sp)
	sw	s0,136(sp)
	sw	s1,132(sp)
	addi	s0,sp,144
	addi	s1,s3,%lo(.LANCHOR0)
	sw	s2,128(sp)
	sw	s4,120(sp)
	sw	s5,116(sp)
	sw	s6,112(sp)
	sw	s7,108(sp)
	mv	s4,a0
	addi	a1,s1,72
	li	a2,48
	addi	a0,s0,-144
	call	memcpy
	addi	a1,s1,120
	li	a2,48
	addi	a0,s0,-96
	call	memcpy
	lhu	a0,4(s4)
	addi	s2,s0,-96
	call	__floatunsisf
	mv	s1,a0
	lhu	a0,36(s4)
	addi	s3,s3,%lo(.LANCHOR0)
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s1
	call	__divsf3
	li	s1,0
	mv	s5,a0
	.align	1
.L69:
	mv	a1,s5
	lw	a0,0(s2)
	call	__lesf2
	ble	a0,zero,.L68
	addi	s1,s1,1
	andi	s1,s1,0xff
	addi	s2,s2,4
	bnec	s1,11,.L69
	.align	1
.L68:
	addi	a3,s0,-48
	lea.w	s1,a3,s1
	lui	a5,%hi(.LC14)
	lw	s7,-96(s1)
	mv	a0,s7
	lw	a1,%lo(.LC14)(a5)
	call	__mulsf3
	mv	a1,zero
	mv	s2,a0
	call	__gesf2
	blt	a0,zero,.L102
	mv	a0,s2
	.align	1
.L109:
	call	__fixsfsi
	addi	a0,a0,1
	andi	s5,a0,31
	mv	a1,zero
	mv	a0,s2
	slli	s1,s5,16
	call	__gesf2
	blt	a0,zero,.L103
	mv	a0,s2
	.align	1
.L110:
	call	__fixsfsi
	lui	a5,%hi(.LC16)
	mv	s2,a0
	mv	a0,s7
	lw	a1,%lo(.LC16)(a5)
	call	__mulsf3
	mv	a1,zero
	mv	s6,a0
	call	__gesf2
	blt	a0,zero,.L104
	mv	a0,s6
	.align	1
.L111:
	call	__fixsfsi
	bne	s2,a0,.L79
	lui	a5,%hi(.LC17)
	mv	a0,s7
	lw	a1,%lo(.LC17)(a5)
	call	__mulsf3
	mv	a1,zero
	mv	s2,a0
	call	__gesf2
	blt	a0,zero,.L105
	mv	a0,s2
	.align	1
.L112:
	call	__fixsfsi
	addi	a0,a0,1
	andi	a0,a0,31
	slli	a0,a0,8
	or	s1,s1,a0
	.align	1
.L83:
	lhu	a0,6(s4)
	bfoz	a5,s1,12,8
	sub	s5,a0,s5
	remu	s5,s5,a5
	andi	s1,s1,-32
	andi	a4,s5,31
	or	s1,s1,a4
	beq	a4,zero,.L90
	mv	a5,s5
	.align	1
.L90:
	andi	s1,s1,-32
	or	s1,s1,a5
	lw	a5,1108(s4)
	addi	a5,a5,160
	sw	s1,0(a5)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	bgtu	a4,a5,.L67
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a2,%hi(.LC2)
	lui	a0,%hi(.LC7)
	li	a4,357
	addi	a3,s3,168
	addi	a2,a2,%lo(.LC2)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC19)
	addi	a0,a0,%lo(.LC19)
	mv	a1,s1
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L67:
	lw	ra,140(sp)
	lw	s0,136(sp)
	lw	s1,132(sp)
	lw	s2,128(sp)
	lw	s3,124(sp)
	lw	s4,120(sp)
	lw	s5,116(sp)
	lw	s6,112(sp)
	lw	s7,108(sp)
	addi	sp,sp,144
	jr	ra
	.align	1
.L102:
	lui	a5,%hi(.LC15)
	mv	a0,s2
	lw	a1,%lo(.LC15)(a5)
	call	__subsf3
	j	.L109
	.align	1
.L103:
	lui	a5,%hi(.LC15)
	mv	a0,s2
	lw	a1,%lo(.LC15)(a5)
	call	__subsf3
	j	.L110
	.align	1
.L104:
	lui	a5,%hi(.LC15)
	mv	a0,s6
	lw	a1,%lo(.LC15)(a5)
	call	__subsf3
	j	.L111
	.align	1
.L105:
	lui	a5,%hi(.LC15)
	mv	a0,s2
	lw	a1,%lo(.LC15)(a5)
	call	__subsf3
	j	.L112
	.align	1
.L79:
	lui	a5,%hi(.LC18)
	mv	a0,s7
	lw	a1,%lo(.LC18)(a5)
	call	__mulsf3
	mv	a1,zero
	mv	s2,a0
	call	__gesf2
	blt	a0,zero,.L106
	mv	a0,s2
	.align	1
.L113:
	call	__fixsfsi
	mv	a1,zero
	andi	s2,a0,0xff
	mv	a0,s6
	call	__gesf2
	blt	a0,zero,.L107
	mv	a0,s6
	.align	1
.L114:
	addi	s2,s2,1
	call	__fixsfsi
	andi	a0,a0,0xff
	sub	s2,s2,a0
	bfoz	s2,s2,8,12
	or	s1,s1,s2
	j	.L83
	.align	1
.L106:
	lui	a5,%hi(.LC15)
	mv	a0,s2
	lw	a1,%lo(.LC15)(a5)
	call	__subsf3
	j	.L113
	.align	1
.L107:
	lui	a5,%hi(.LC15)
	mv	a0,s6
	lw	a1,%lo(.LC15)(a5)
	call	__subsf3
	j	.L114
	.size	GdcConfigLbcBlkHeightReg, .-GdcConfigLbcBlkHeightReg
	.section	.rodata.str1.4
	.align	2
.LC20:
	.string	"reg_config = 0x%x, 0x%x, 0x%x, 0x%x"
	.text
	.align	1
	.globl	GdcConfigReg
	.type	GdcConfigReg, @function
GdcConfigReg:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	lbu	a5,0(a0)
	lw	a3,1108(a0)
	li	s2,3
	beq	a5,zero,.L116
	lw	s2,120(a0)
	andi	s2,s2,3
	.align	1
.L116:
	addi	a5,a3,140
	ori	s2,s2,512
	sw	s2,0(a5)
	lhu	s3,124(a0)
	lhu	a5,126(a0)
	bfoz	s3,s3,16,25
	andi	a5,a5,1023
	or	s3,s3,a5
	addi	a5,a3,144
	sw	s3,0(a5)
	lw	a5,968(a0)
	ble	a5,zero,.L117
	li	a5,1
	.align	1
.L118:
	slli	s1,a5,4
	lw	a5,964(a0)
	ble	a5,zero,.L119
	li	a5,1
	.align	1
.L120:
	or	s1,s1,a5
	lw	a5,972(a0)
	li	a4,63
	ble	a5,a4,.L121
	li	a5,63
	.align	1
.L122:
	slli	a5,a5,8
	or	s1,s1,a5
	lw	a5,976(a0)
	li	a4,15
	ble	a5,a4,.L123
	li	a5,15
	.align	1
.L124:
	slli	a5,a5,16
	or	s1,s1,a5
	lw	a5,980(a0)
	li	a4,15
	ble	a5,a4,.L125
	li	a5,15
	.align	1
.L126:
	slli	a5,a5,24
	or	s1,s1,a5
	li	a5,252657664
	addi	a5,a5,-239
	and	s1,s1,a5
	addi	a5,a3,148
	sw	s1,0(a5)
	lhu	s4,134(a0)
	lw	a5,148(a0)
	bfoz	s4,s4,16,26
	bfoz	a5,a5,9,1
	or	s4,s4,a5
	addi	a5,a3,152
	sw	s4,0(a5)
	addi	a5,a3,156
	lw	a4,736(a0)
	bnec	a4,7,.L127
	lw	a4,204(a0)
	.align	1
.L134:
	sw	a4,0(a5)
	lw	a5,156(a0)
	addi	a3,a3,164
	sw	a5,0(a3)
	call	GdcConfigLbcBlkHeightReg
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	bgtu	a4,a5,.L115
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+196)
	lui	a2,%hi(.LC2)
	lui	a0,%hi(.LC7)
	li	a4,411
	addi	a3,a3,%lo(.LANCHOR0+196)
	addi	a2,a2,%lo(.LC2)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC20)
	addi	a0,a0,%lo(.LC20)
	mv	a4,s4
	mv	a3,s1
	mv	a2,s3
	mv	a1,s2
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L115:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L117:
	bge	a5,zero,.L118
	li	a5,0
	j	.L118
	.align	1
.L119:
	bge	a5,zero,.L120
	li	a5,0
	j	.L120
	.align	1
.L121:
	bge	a5,zero,.L122
	li	a5,0
	j	.L122
	.align	1
.L123:
	bge	a5,zero,.L124
	li	a5,0
	j	.L124
	.align	1
.L125:
	bge	a5,zero,.L126
	li	a5,0
	j	.L126
	.align	1
.L127:
	lw	a4,144(a0)
	j	.L134
	.size	GdcConfigReg, .-GdcConfigReg
	.section	.rodata.str1.4
	.align	2
.LC21:
	.string	"%s: %s <%s:%u>: \033[40;31mgdcTop is null\033[0m\n"
	.text
	.align	1
	.globl	GdcGetScalerFlag
	.type	GdcGetScalerFlag, @function
GdcGetScalerFlag:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	mv	s1,a0
	bne	a0,zero,.L136
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L136
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+212)
	lui	a2,%hi(.LC2)
	lui	a0,%hi(.LC21)
	lw	a1,24(a5)
	li	a4,423
	addi	a3,a3,%lo(.LANCHOR0+212)
	addi	a2,a2,%lo(.LC2)
	addi	a0,a0,%lo(.LC21)
	call	printk
	.align	1
.L136:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	a0,100(s1)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	GdcGetScalerFlag, .-GdcGetScalerFlag
	.align	1
	.globl	GdcDestroy
	.type	GdcDestroy, @function
GdcDestroy:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a4,3
	mv	s1,a0
	mv	s2,a5
	bgtu	a3,a4,.L139
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	lui	a5,%hi(.LANCHOR0+232)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(.LANCHOR0+232)
	lui	a2,%hi(.LC2)
	lui	a0,%hi(.LC4)
	lw	a1,12(a1)
	li	a6,431
	li	a4,431
	mv	a3,a5
	addi	a2,a2,%lo(.LC2)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L139:
	bne	s1,zero,.L140
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L140
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+232)
	lui	a2,%hi(.LC2)
	lui	a0,%hi(.LC21)
	lw	a1,24(a5)
	li	a4,435
	addi	a3,a3,%lo(.LANCHOR0+232)
	addi	a2,a2,%lo(.LC2)
	addi	a0,a0,%lo(.LC21)
	call	printk
	.align	1
.L140:
	lw	a0,140(s1)
	beq	a0,zero,.L141
	lw	a5,1104(s1)
	lw	a2,1100(s1)
	lw	a5,24(a5)
	lw	a1,1096(s1)
	jalr	a5
	.align	1
.L141:
	lw	a0,152(s1)
	beq	a0,zero,.L142
	lw	a5,1104(s1)
	lw	a2,1100(s1)
	lw	a5,24(a5)
	lw	a1,1096(s1)
	jalr	a5
	.align	1
.L142:
	lw	a0,200(s1)
	beq	a0,zero,.L143
	lw	a5,1104(s1)
	lw	a2,1100(s1)
	lw	a5,24(a5)
	lw	a1,1096(s1)
	jalr	a5
	.align	1
.L143:
	beq	s1,zero,.L138
	mv	a0,s1
	call	kfree
	.align	1
.L138:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.size	GdcDestroy, .-GdcDestroy
	.align	1
	.globl	GdcRectifyPixelByUserDefined
	.type	GdcRectifyPixelByUserDefined, @function
GdcRectifyPixelByUserDefined:
	addi	sp,sp,-32
	sw	s0,28(sp)
	addi	s0,sp,32
	lw	s0,28(sp)
	sw	a0,0(a2)
	sw	a1,4(a2)
	addi	sp,sp,32
	jr	ra
	.size	GdcRectifyPixelByUserDefined, .-GdcRectifyPixelByUserDefined
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 13
__FUNCTION__.8:
	.string	"LDC_K_Adjust"
	.zero	3
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 10
__FUNCTION__.7:
	.string	"GdcCreate"
	.zero	2
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 14
__FUNCTION__.6:
	.string	"GdcSetupParam"
	.zero	2
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 12
__FUNCTION__.5:
	.string	"allocMemory"
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 16
__FUNCTION__.4:
	.string	"GdcCalculateLUT"
.LC0:
	.word	1065353216
	.word	1064304640
	.word	1064239209
	.word	1063256064
	.word	1063190633
	.word	1063125202
	.word	1062207488
	.word	1061158912
	.word	1060110336
	.word	1059061760
	.word	1058013184
	.word	1056964608
.LC1:
	.word	1065353216
	.word	1064304640
	.word	1064239209
	.word	1063256064
	.word	1063190633
	.word	1063041316
	.word	1062123602
	.word	1061075026
	.word	1060026450
	.word	1058977874
	.word	1057929298
	.word	1056796836
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 25
__FUNCTION__.3:
	.string	"GdcConfigLbcBlkHeightReg"
	.zero	3
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 13
__FUNCTION__.2:
	.string	"GdcConfigReg"
	.zero	3
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 17
__FUNCTION__.1:
	.string	"GdcGetScalerFlag"
	.zero	3
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 11
__FUNCTION__.0:
	.string	"GdcDestroy"
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
