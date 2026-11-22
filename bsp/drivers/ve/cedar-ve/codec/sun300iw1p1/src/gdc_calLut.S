	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.align	1
	.type	ChooseRectifyFunc, @function
ChooseRectifyFunc:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	bne	a1,zero,.L2
	lui	a5,%hi(GDCUndistort)
	addi	a5,a5,%lo(GDCUndistort)
	.align	1
.L15:
	sw	a5,508(a0)
	.align	1
.L1:
	lw	s0,12(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L2:
	beqc	a1,1,.L1
	bnec	a1,2,.L4
	lui	a5,%hi(GDCPano180Correction)
	addi	a5,a5,%lo(GDCPano180Correction)
	j	.L15
	.align	1
.L4:
	bnec	a1,3,.L5
	lui	a5,%hi(GDCPano360Correction)
	addi	a5,a5,%lo(GDCPano360Correction)
	j	.L15
	.align	1
.L5:
	bnec	a1,4,.L6
	lui	a5,%hi(GDCNormalCorrection)
	addi	a5,a5,%lo(GDCNormalCorrection)
	j	.L15
	.align	1
.L6:
	bnec	a1,5,.L7
	lui	a5,%hi(GDCFishEye2WideAngle)
	addi	a5,a5,%lo(GDCFishEye2WideAngle)
	j	.L15
	.align	1
.L7:
	bnec	a1,6,.L8
	lui	a5,%hi(GDCPerspectiveProjection)
	addi	a5,a5,%lo(GDCPerspectiveProjection)
	j	.L15
	.align	1
.L8:
	bnec	a1,7,.L9
	lui	a5,%hi(GDCBirdsEyeViewTransform)
	addi	a5,a5,%lo(GDCBirdsEyeViewTransform)
	j	.L15
	.align	1
.L9:
	bnec	a1,8,.L10
	lui	a5,%hi(GdcRectifyPixelByUserDefined)
	addi	a5,a5,%lo(GdcRectifyPixelByUserDefined)
	j	.L15
	.align	1
.L10:
	bnec	a1,9,.L1
	lui	a5,%hi(GDC_ZoomMapping)
	addi	a5,a5,%lo(GDC_ZoomMapping)
	j	.L15
	.size	ChooseRectifyFunc, .-ChooseRectifyFunc
	.align	1
	.type	LutCoordsRotate, @function
LutCoordsRotate:
	addi	sp,sp,-32
	sw	s0,28(sp)
	addi	s0,sp,32
	bfoz	a5,a1,15,0
	lw	a3,4(a2)
	lbu	a4,8(a2)
	srli	a1,a1,16
	bnec	a3,1,.L17
	beq	a4,zero,.L18
	lhu	a4,16(a2)
	sub	a1,a4,a1
	addi	a1,a1,15
	bfoz	a1,a1,15,0
	.align	1
.L18:
	sh	a1,0(a0)
	lhu	a4,14(a2)
	sub	a5,a4,a5
	addi	a5,a5,15
	.align	1
.L33:
	sh	a5,2(a0)
	.align	1
.L16:
	lw	s0,28(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L17:
	bnec	a3,2,.L20
	bne	a4,zero,.L21
	lhu	a4,14(a2)
	sub	a5,a4,a5
	addi	a5,a5,15
	bfoz	a5,a5,15,0
	.align	1
.L21:
	sh	a5,0(a0)
	lhu	a5,16(a2)
	sub	a1,a5,a1
	addi	a1,a1,15
	.align	1
.L32:
	sh	a1,2(a0)
	j	.L16
	.align	1
.L20:
	bnec	a3,3,.L22
	bne	a4,zero,.L23
	lhu	a4,16(a2)
	sub	a1,a4,a1
	addi	a1,a1,15
	bfoz	a1,a1,15,0
	.align	1
.L23:
	sh	a1,0(a0)
	j	.L33
	.align	1
.L22:
	beq	a4,zero,.L24
	lhu	a4,14(a2)
	sub	a5,a4,a5
	addi	a5,a5,15
	bfoz	a5,a5,15,0
	.align	1
.L24:
	sh	a5,0(a0)
	j	.L32
	.size	LutCoordsRotate, .-LutCoordsRotate
	.align	1
	.type	kmalloc_array.constprop.0, @function
kmalloc_array.constprop.0:
	addi	sp,sp,-16
	mul	a0,a0,a1
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a1,4096
	addi	a1,a1,-576
	call	__kmalloc
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	kmalloc_array.constprop.0, .-kmalloc_array.constprop.0
	.globl	__gesf2
	.align	1
	.globl	CalLbcScalerRatio
	.type	CalLbcScalerRatio, @function
CalLbcScalerRatio:
	addi	sp,sp,-128
	sw	ra,124(sp)
	sw	s0,120(sp)
	sw	s1,116(sp)
	addi	s0,sp,128
	sw	s2,112(sp)
	sw	s3,108(sp)
	sw	s4,104(sp)
	lui	a1,%hi(.LANCHOR0)
	addi	s1,a1,%lo(.LANCHOR0)
	mv	s3,a0
	li	a2,48
	addi	a1,a1,%lo(.LANCHOR0)
	addi	a0,s0,-128
	call	memcpy
	addi	a1,s1,48
	li	a2,48
	addi	a0,s0,-80
	addi	s2,s0,-80
	li	s1,0
	call	memcpy
	lw	s4,0(s3)
	.align	1
.L38:
	mv	a0,s4
	lw	a1,0(s2)
	call	__gesf2
	bge	a0,zero,.L37
	addi	s1,s1,1
	andi	s1,s1,0xff
	addi	s2,s2,4
	bnec	s1,11,.L38
	.align	1
.L37:
	addi	a4,s0,-32
	lw	ra,124(sp)
	lw	s0,120(sp)
	lea.w	s1,a4,s1
	lw	a5,-96(s1)
	sw	a5,0(s3)
	sw	a5,4(s3)
	lw	s1,116(sp)
	lw	s2,112(sp)
	lw	s3,108(sp)
	lw	s4,104(sp)
	addi	sp,sp,128
	jr	ra
	.size	CalLbcScalerRatio, .-CalLbcScalerRatio
	.globl	__floatunsisf
	.globl	__divsf3
	.globl	__mulsf3
	.globl	__subsf3
	.globl	__fixunssfsi
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC2:
	.word	1149239296
	.align	2
.LC3:
	.word	1065353216
	.text
	.align	1
	.globl	GDC_InitLutHeader
	.type	GDC_InitLutHeader, @function
GDC_InitLutHeader:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s2,64(sp)
	sw	s4,56(sp)
	sw	ra,76(sp)
	sw	s3,60(sp)
	sw	s5,52(sp)
	sw	s6,48(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	addi	s0,sp,80
	lw	a5,1112(a0)
	mv	s4,a0
	mv	s1,a1
	mv	s2,a3
	bne	a5,zero,.L42
	lw	a5,1116(a0)
	lhu	s6,0(a3)
	lhu	s7,2(a3)
	beq	a5,zero,.L43
	.align	1
.L42:
	lhu	s6,4(s2)
	lhu	s7,6(s2)
	.align	1
.L43:
	lw	a5,1092(s4)
	sw	a2,-68(s0)
	sw	a5,4(s1)
	lbu	a5,20(a4)
	sb	a5,8(s1)
	lw	a5,1092(s4)
	lhu	s5,0(a2)
	andi	a5,a5,-3
	lhu	s3,2(a2)
	mv	a0,s5
	bnec	a5,1,.L44
	call	__floatunsisf
	mv	s8,a0
	mv	a0,s7
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s8
	call	__divsf3
	sw	a0,-56(s0)
	mv	a0,s3
	call	__floatunsisf
	mv	s8,a0
	mv	a0,s6
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s8
	call	__divsf3
	sw	a0,-52(s0)
	lw	a2,-68(s0)
	bne	s5,s7,.L45
	bne	s3,s6,.L45
	.align	1
.L46:
	li	a5,0
	li	s3,1
	.align	1
.L53:
	sw	a5,0(s1)
	lhu	a4,4(s2)
	sh	a4,14(s1)
	lhu	a5,6(s2)
	addi	a4,a4,15
	sh	a5,16(s1)
	lhu	a3,4(a2)
	addi	a5,a5,15
	sh	a3,10(s1)
	srai	a4,a4,4
	lhu	a3,6(a2)
	srai	a5,a5,4
	addi	a5,a5,1
	addi	a4,a4,1
	sh	a3,12(s1)
	sh	a4,30(s1)
	sh	a5,32(s1)
	lw	a5,1088(s4)
	bnec	a5,19,.L47
	li	a5,1
	sb	a5,28(s1)
	.align	1
.L48:
	mv	a3,s2
	mv	a1,s1
	addi	a0,s0,-56
	call	CalLbcScalerRatio
	j	.L49
	.align	1
.L44:
	call	__floatunsisf
	mv	s5,a0
	lhu	a0,0(s2)
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s5
	call	__divsf3
	sw	a0,-56(s0)
	mv	a0,s3
	call	__floatunsisf
	mv	s3,a0
	lhu	a0,2(s2)
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s3
	call	__divsf3
	lw	a2,-68(s0)
	lw	a5,0(s2)
	lw	a4,0(a2)
	sw	a0,-52(s0)
	beq	a4,a5,.L46
	.align	1
.L45:
	li	a5,2
	li	s3,0
	j	.L53
	.align	1
.L47:
	lbu	a5,28(s1)
	bne	a5,zero,.L48
	.align	1
.L49:
	lui	s7,%hi(.LC2)
	lui	s6,%hi(.LC3)
	lw	a1,%lo(.LC2)(s7)
	lw	a0,-52(s0)
	call	__mulsf3
	lw	a1,%lo(.LC3)(s6)
	call	__subsf3
	call	__fixunssfsi
	lw	a1,%lo(.LC2)(s7)
	bfoz	s5,a0,15,0
	lw	a0,-56(s0)
	call	__mulsf3
	lw	a1,%lo(.LC3)(s6)
	call	__subsf3
	call	__fixunssfsi
	li	a4,1023
	mv	a5,a0
	sh	a0,24(s1)
	bfoz	a0,a0,15,0
	bleu	a0,a4,.L50
	li	a5,1023
	.align	1
.L50:
	sh	a5,24(s1)
	li	a4,1023
	mv	a5,s5
	bleu	s5,a4,.L51
	li	a5,1023
	.align	1
.L51:
	sh	a5,26(s1)
	lbu	a4,1(s4)
	li	a5,0
	beq	a4,zero,.L52
	addi	a5,s3,1
	.align	1
.L52:
	sw	a5,20(s1)
	lhu	a5,30(s1)
	lw	ra,76(sp)
	slli	a5,a5,2
	addi	a5,a5,63
	srai	a5,a5,2
	andi	a4,a5,-16
	sh	a4,34(s1)
	li	a4,65536
	addi	a4,a4,-16
	and	a5,a5,a4
	lhu	a4,32(s1)
	lw	s0,72(sp)
	mul	a5,a5,a4
	li	a4,16
	lw	s3,60(sp)
	slli	a5,a5,2
	sw	a5,36(s1)
	lhu	a5,6(s2)
	lw	s4,56(sp)
	addi	a5,a5,-5
	div	a5,a5,a4
	lw	s2,64(sp)
	lw	s5,52(sp)
	lw	s6,48(sp)
	lw	s7,44(sp)
	lw	s8,40(sp)
	slli	a5,a5,1
	addi	a5,a5,33
	andi	a5,a5,-32
	sw	a5,48(s1)
	lw	s1,68(sp)
	addi	sp,sp,80
	jr	ra
	.size	GDC_InitLutHeader, .-GDC_InitLutHeader
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC5:
	.string	"cedarc"
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC7:
	.string	"widht = %d, height = %d, lut = %p"
	.align	2
.LC8:
	.string	"\n"
	.globl	__ltsf2
	.globl	__gtsf2
	.section	.srodata.cst4
	.align	2
.LC4:
	.word	1166012416
	.align	2
.LC9:
	.word	1098907648
	.text
	.align	1
	.globl	GDC_CalLUT
	.type	GDC_CalLUT, @function
GDC_CalLUT:
	addi	sp,sp,-112
	sw	s0,104(sp)
	sw	s1,100(sp)
	addi	s0,sp,112
	sw	ra,108(sp)
	sw	s2,96(sp)
	sw	s3,92(sp)
	sw	s4,88(sp)
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	sw	s8,72(sp)
	sw	s9,68(sp)
	sw	s10,64(sp)
	sw	s11,60(sp)
	mv	s1,a0
	bnec	a1,7,.L65
	lhu	s4,72(a0)
	lhu	s5,74(a0)
	addi	s6,a0,160
	.align	1
.L66:
	addi	s10,s1,220
	mv	a0,s10
	call	ChooseRectifyFunc
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	addi	s4,s4,16
	addi	s5,s5,16
	li	a5,2
	bfoz	s4,s4,15,0
	bfoz	s5,s5,15,0
	bgtu	a4,a5,.L67
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+96)
	lui	a2,%hi(.LC5)
	lui	a0,%hi(.LC6)
	li	a4,220
	addi	a3,a3,%lo(.LANCHOR0+96)
	addi	a2,a2,%lo(.LC5)
	addi	a0,a0,%lo(.LC6)
	call	printk
	lui	a0,%hi(.LC7)
	addi	a0,a0,%lo(.LC7)
	mv	a3,s6
	mv	a2,s5
	mv	a1,s4
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	printk
	.align	1
.L67:
	mv	a0,s10
	call	GDCPreCalPara
	lw	a5,736(s1)
	beqc	a5,1,.L64
	lui	a5,%hi(.LC4)
	lw	s9,%lo(.LC4)(a5)
	li	s3,0
	lui	a5,%hi(.LC9)
	lw	s11,%lo(.LC9)(a5)
	.align	1
.L69:
	bleu	s5,s3,.L64
	srli	a4,s3,4
	li	s2,0
	sw	a4,-100(s0)
	j	.L73
	.align	1
.L65:
	lhu	s4,40(a0)
	lhu	s5,42(a0)
	addi	s6,a0,100
	j	.L66
	.align	1
.L72:
	sh	s2,-88(s0)
	sh	s3,-86(s0)
	lw	a1,-88(s0)
	mv	a2,s6
	addi	a0,s0,-84
	call	LutCoordsRotate
	lhu	a0,-84(s0)
	call	__floatunsisf
	mv	s7,a0
	lhu	a0,-82(s0)
	call	__floatunsisf
	lw	a5,728(s1)
	mv	a1,a0
	mv	a3,s10
	mv	a0,s7
	addi	a2,s0,-72
	jalr	a5
	mv	a1,zero
	lw	s8,-72(s0)
	mv	a0,s8
	lw	s7,-68(s0)
	call	__ltsf2
	blt	a0,zero,.L74
	mv	a1,s9
	mv	a0,s8
	call	__gtsf2
	bgt	a0,zero,.L75
	.align	1
.L70:
	mv	a1,zero
	mv	a0,s7
	call	__ltsf2
	blt	a0,zero,.L76
	mv	a1,s9
	mv	a0,s7
	call	__gtsf2
	bgt	a0,zero,.L77
	.align	1
.L71:
	lw	a3,-100(s0)
	lhu	a5,34(s6)
	srli	a4,s2,4
	mul	a5,a5,a3
	mv	a1,s11
	mv	a0,s8
	add	a5,a5,a4
	lw	a4,40(s6)
	addi	s2,s2,16
	lea.w	a5,a4,a5
	sw	a5,-104(s0)
	call	__mulsf3
	call	__fixunssfsi
	mv	a1,s11
	slli	s8,a0,16
	mv	a0,s7
	call	__mulsf3
	call	__fixunssfsi
	lw	a5,-104(s0)
	bfoz	a0,a0,15,0
	add	s8,s8,a0
	bfoz	s2,s2,15,0
	sw	s8,0(a5)
	.align	1
.L73:
	bltu	s2,s4,.L72
	addi	s3,s3,16
	bfoz	s3,s3,15,0
	j	.L69
	.align	1
.L74:
	mv	s8,zero
	j	.L70
	.align	1
.L75:
	mv	s8,s9
	j	.L70
	.align	1
.L76:
	mv	s7,zero
	j	.L71
	.align	1
.L77:
	mv	s7,s9
	j	.L71
	.align	1
.L64:
	lw	ra,108(sp)
	lw	s0,104(sp)
	lw	s1,100(sp)
	lw	s2,96(sp)
	lw	s3,92(sp)
	lw	s4,88(sp)
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
	lw	s8,72(sp)
	lw	s9,68(sp)
	lw	s10,64(sp)
	lw	s11,60(sp)
	addi	sp,sp,112
	jr	ra
	.size	GDC_CalLUT, .-GDC_CalLUT
	.globl	__addsf3
	.section	.srodata.cst4
	.align	2
.LC10:
	.word	1166012416
	.align	2
.LC11:
	.word	1065353216
	.align	2
.LC12:
	.word	981467136
	.align	2
.LC13:
	.word	1098907648
	.text
	.align	1
	.globl	GDC_CalLUT_LBCMode
	.type	GDC_CalLUT_LBCMode, @function
GDC_CalLUT_LBCMode:
	addi	sp,sp,-112
	sw	s0,104(sp)
	sw	s2,96(sp)
	addi	s0,sp,112
	sw	ra,108(sp)
	sw	s1,100(sp)
	sw	s3,92(sp)
	sw	s4,88(sp)
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	sw	s8,72(sp)
	sw	s9,68(sp)
	sw	s10,64(sp)
	sw	s11,60(sp)
	mv	s2,a0
	bnec	a1,7,.L83
	lhu	s3,72(a0)
	lhu	s5,74(a0)
	addi	s1,a0,160
	.align	1
.L84:
	addi	s9,s2,220
	mv	a0,s9
	call	ChooseRectifyFunc
	mv	a0,s9
	call	GDCPreCalPara
	lw	a5,736(s2)
	beqc	a5,1,.L85
	lhu	a0,26(s1)
	addi	s3,s3,16
	bfoz	a3,s3,15,0
	sw	a3,-100(s0)
	call	__floatunsisf
	lui	a5,%hi(.LC11)
	lw	a1,%lo(.LC11)(a5)
	call	__addsf3
	lui	a5,%hi(.LC12)
	lw	a1,%lo(.LC12)(a5)
	call	__mulsf3
	lui	a5,%hi(.LC10)
	addi	s5,s5,16
	lw	s8,%lo(.LC10)(a5)
	bfoz	s5,s5,15,0
	lui	a5,%hi(.LC13)
	mv	s11,a0
	li	s4,0
	lw	s10,%lo(.LC13)(a5)
	.align	1
.L86:
	bleu	s5,s4,.L85
	srli	a3,s4,4
	li	s3,0
	sw	a3,-104(s0)
	j	.L90
	.align	1
.L83:
	lhu	s3,40(a0)
	lhu	s5,42(a0)
	addi	s1,a0,100
	j	.L84
	.align	1
.L89:
	sh	s3,-96(s0)
	sh	s4,-94(s0)
	lw	a1,-96(s0)
	mv	a2,s1
	addi	a0,s0,-92
	call	LutCoordsRotate
	lhu	a0,-92(s0)
	call	__floatunsisf
	mv	s7,a0
	sw	a0,-80(s0)
	lhu	a0,-90(s0)
	call	__floatunsisf
	mv	s6,a0
	mv	a1,s6
	mv	a3,s9
	addi	a2,s0,-72
	sw	a0,-76(s0)
	mv	a0,s7
	call	GDCUndistort
	mv	a1,s11
	mv	a0,s6
	call	__mulsf3
	mv	a1,zero
	mv	s6,a0
	sw	a0,-68(s0)
	lw	s7,-72(s0)
	mv	a0,s7
	call	__ltsf2
	blt	a0,zero,.L114
	mv	a1,s8
	mv	a0,s7
	call	__gtsf2
	bgt	a0,zero,.L115
	.align	1
.L87:
	mv	a1,zero
	mv	a0,s6
	call	__ltsf2
	blt	a0,zero,.L116
	mv	a1,s8
	mv	a0,s6
	call	__gtsf2
	bgt	a0,zero,.L117
	.align	1
.L88:
	lw	a3,-104(s0)
	lhu	a5,34(s1)
	srli	a4,s3,4
	mul	a5,a5,a3
	mv	a1,s10
	mv	a0,s7
	add	a5,a5,a4
	lw	a4,40(s1)
	addi	s3,s3,16
	lea.w	a5,a4,a5
	sw	a5,-108(s0)
	call	__mulsf3
	call	__fixunssfsi
	mv	a1,s10
	slli	s7,a0,16
	mv	a0,s6
	call	__mulsf3
	call	__fixunssfsi
	lw	a5,-108(s0)
	bfoz	a0,a0,15,0
	add	s7,s7,a0
	bfoz	s3,s3,15,0
	sw	s7,0(a5)
	.align	1
.L90:
	lw	a4,-100(s0)
	bgtu	a4,s3,.L89
	addi	s4,s4,16
	bfoz	s4,s4,15,0
	j	.L86
	.align	1
.L114:
	mv	s7,zero
	j	.L87
	.align	1
.L115:
	mv	s7,s8
	j	.L87
	.align	1
.L116:
	mv	s6,zero
	j	.L88
	.align	1
.L117:
	mv	s6,s8
	j	.L88
	.align	1
.L85:
	li	a1,4096
	addi	a1,a1,404
	li	a0,1
	call	kmalloc_array.constprop.0
	mv	s3,a0
	lhu	a0,16(s1)
	li	a1,4
	slli	a0,a0,1
	call	kmalloc_array.constprop.0
	li	s4,0
	mv	s5,a0
	.align	1
.L91:
	lhu	a5,16(s1)
	bgtu	a5,s4,.L92
	mv	a0,s3
	mv	a2,s1
	addi	a1,s2,36
	call	InitBlockInfo
	lhu	a4,10(s1)
	li	a7,20
	addi	a4,a4,15
	srai	a4,a4,4
	addi	a4,a4,-1
	bfos	a6,a4,15,0
	li	t1,2
	bfoz	a4,a4,15,0
	li	a0,-1
	sh	zero,6(s3)
	.align	1
.L93:
	lhu	a3,6(s3)
	lhu	a5,2(s3)
	bltu	a3,a5,.L109
	lw	a4,52(s1)
	lw	a2,48(s1)
	mv	a5,a4
	.align	1
.L110:
	sub	a3,a5,a4
	bgtu	a2,a3,.L111
	beq	s5,zero,.L112
	mv	a0,s5
	call	kfree
	.align	1
.L112:
	beq	s3,zero,.L82
	mv	a0,s3
	call	kfree
	.align	1
.L82:
	lw	ra,108(sp)
	lw	s0,104(sp)
	lw	s1,100(sp)
	lw	s2,96(sp)
	lw	s3,92(sp)
	lw	s4,88(sp)
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
	lw	s8,72(sp)
	lw	s9,68(sp)
	lw	s10,64(sp)
	lw	s11,60(sp)
	addi	sp,sp,112
	jr	ra
	.align	1
.L92:
	lhu	a5,14(s1)
	sh	s4,-86(s0)
	sh	zero,-88(s0)
	lw	a2,-88(s0)
	addi	a5,a5,-1
	lea.d	a0,s5,s4
	mv	a1,s1
	slli	s6,s4,3
	sh	a5,-84(s0)
	sh	s4,-82(s0)
	call	InterpLUT
	lw	a2,-84(s0)
	addi	a0,s6,4
	mv	a1,s1
	add	a0,s5,a0
	addi	s4,s4,1
	bfoz	s4,s4,15,0
	call	InterpLUT
	j	.L91
	.align	1
.L109:
	bne	a3,zero,.L94
	sh	zero,10(s3)
	sh	a7,14(s3)
	.align	1
.L95:
	lhu	a2,10(s3)
	lhu	t3,14(s3)
	bfoz	a5,a2,3,17
	add	a5,s5,a5
	lhu	a1,0(a5)
	add	t3,a2,t3
	lhu	t6,6(s2)
	lhu	a5,4(a5)
	bfoz	t3,t3,15,0
	.align	1
.L135:
	addi	a2,a2,1
	bfoz	a2,a2,15,0
	bgtu	t3,a2,.L101
	.align	1
.L98:
	srli	a1,a1,4
	srli	a5,a5,4
	bfoz	a3,a3,1,15
	li	a2,0
	bleu	a1,t1,.L102
	addi	a1,a1,-2
	bfoz	a2,a1,15,0
	.align	1
.L102:
	lw	t3,52(s1)
	srli	a1,a2,4
	add	t3,t3,a3
	sb	a1,0(t3)
	lhu	t3,10(s1)
	addi	a5,a5,3
	lw	a2,52(s1)
	addi	a1,a3,1
	bgtu	t3,a5,.L103
	add	a2,a2,a1
	sb	a0,0(a2)
	.align	1
.L104:
	lw	a5,52(s1)
	add	a3,a5,a3
	add	a5,a5,a1
	lbu	a2,0(a3)
	lbu	t3,0(a5)
	bfoz	t4,a2,15,0
	add	a1,a2,t3
	li	a2,0
	blt	a1,a4,.L106
	addi	a2,t3,-255
	snez	a2,a2
	.align	1
.L106:
	bleu	a4,t4,.L107
	beq	a4,t3,.L107
	beq	a2,zero,.L108
	.align	1
.L107:
	sb	a0,0(a3)
	sb	a0,0(a5)
	.align	1
.L108:
	lhu	a5,6(s3)
	addi	a5,a5,1
	sh	a5,6(s3)
	j	.L93
	.align	1
.L94:
	slli	a2,a3,4
	addi	a2,a2,4
	sh	a2,10(s3)
	addi	a5,a5,-1
	li	a2,16
	bne	a3,a5,.L96
	lhu	a2,18(s3)
	.align	1
.L96:
	sh	a2,14(s3)
	j	.L95
	.align	1
.L101:
	bfoz	t4,a2,3,17
	add	t4,s5,t4
	lhu	t5,2(t4)
	addi	t5,t5,15
	srai	t5,t5,4
	bge	t5,t6,.L98
	lhu	t5,0(t4)
	bfoz	t0,t5,15,0
	bleu	t0,a1,.L99
	mv	t5,a1
	.align	1
.L99:
	lhu	t4,4(t4)
	bfoz	a1,t5,15,0
	bfoz	t5,t4,15,0
	bgeu	t5,a5,.L100
	mv	t4,a5
	.align	1
.L100:
	bfoz	a5,t4,15,0
	j	.L135
	.align	1
.L103:
	bfoz	a5,a5,19,4
	li	t3,0
	bltu	a4,a5,.L105
	sub	a5,a6,a5
	andi	t3,a5,0xff
	.align	1
.L105:
	add	a2,a2,a1
	sb	t3,0(a2)
	j	.L104
	.align	1
.L111:
	lbu	a3,0(a5)
	lbu	a1,1(a5)
	lbu	a0,2(a5)
	lbu	a6,3(a5)
	sb	a0,1(a5)
	sb	a6,0(a5)
	sb	a1,2(a5)
	sb	a3,3(a5)
	addi	a5,a5,4
	j	.L110
	.size	GDC_CalLUT_LBCMode, .-GDC_CalLUT_LBCMode
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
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
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 11
__FUNCTION__.0:
	.string	"GDC_CalLUT"
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
