	.option nopic
	.text
	.align	1
	.type	ChooseRectifyFunc, @function
ChooseRectifyFunc:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a5,9
	bgtu	a1,a5,.L1
	lla	a4,.L4
	slli	a1,a1,2
	add	a1,a1,a4
	lw	a5,0(a1)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L4:
	.word	.L10-.L4
	.word	.L1-.L4
	.word	.L9-.L4
	.word	.L8-.L4
	.word	.L7-.L4
	.word	.L6-.L4
	.word	.L5-.L4
	.word	.L1-.L4
	.word	.L1-.L4
	.word	.L3-.L4
	.text
.L3:
	lla	a5,GDC_ZoomMapping
	sw	a5,516(a0)
.L1:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L10:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lla	a5,GDC_Undistort
	sw	a5,516(a0)
	addi	sp,sp,16
	jr	ra
.L9:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lla	a5,GDC_Pano180Correction
	sw	a5,516(a0)
	addi	sp,sp,16
	jr	ra
.L8:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lla	a5,GDC_Pano360Correction
	sw	a5,516(a0)
	addi	sp,sp,16
	jr	ra
.L7:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lla	a5,GDC_NormalCorrection
	sw	a5,516(a0)
	addi	sp,sp,16
	jr	ra
.L6:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lla	a5,GDC_FishEye2WideAngle
	sw	a5,516(a0)
	addi	sp,sp,16
	jr	ra
.L5:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lla	a5,GDC_PerspectiveProjection
	sw	a5,516(a0)
	addi	sp,sp,16
	jr	ra
	.size	ChooseRectifyFunc, .-ChooseRectifyFunc
	.align	1
	.type	CoordsQuant, @function
CoordsQuant:
	addi	sp,sp,-48
	sw	ra,44(sp)
	sw	s0,40(sp)
	sw	s1,36(sp)
	addi	s0,sp,48
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	mv	s2,a0
	lw	a0,84(a3)
	mv	s5,a2
	mv	s1,a3
	mv	s4,a1
	call	__floatunsisf
	lw	a1,.LC2
	mv	s3,a0
	mv	a0,s4
	call	__mulsf3
	mv	a1,s3
	call	__addsf3
	lw	a1,.LC2
	mv	s4,a0
	mv	a0,s5
	call	__mulsf3
	mv	a1,s3
	call	__addsf3
	mv	s3,a0
	lhu	a0,38(s1)
	call	__floatsisf
	mv	a1,s4
	mv	s5,a0
	call	__gtsf2
	bgt	a0,zero,.L33
	lhu	a0,40(s1)
	call	__floatsisf
	mv	a1,s4
	mv	s5,a0
	call	__ltsf2
	bge	a0,zero,.L29
.L33:
	mv	a0,s5
	call	__fixunssfsi
	slli	a0,a0,16
	srli	a0,a0,16
.L16:
	sh	a0,0(s2)
	lhu	a0,42(s1)
	call	__floatsisf
	mv	a1,s3
	mv	s4,a0
	call	__gtsf2
	ble	a0,zero,.L30
	mv	a0,s4
	call	__fixunssfsi
	slli	a0,a0,16
	srli	a0,a0,16
.L21:
	sh	a0,2(s2)
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	addi	sp,sp,48
	jr	ra
.L30:
	lhu	a0,44(s1)
	call	__floatsisf
	mv	a1,s3
	mv	s1,a0
	call	__ltsf2
	bge	a0,zero,.L31
	mv	a0,s1
	call	__fixunssfsi
	slli	a0,a0,16
	srli	a0,a0,16
	j	.L21
.L31:
	mv	a0,s3
	call	__fixunssfsi
	slli	a0,a0,16
	srli	a0,a0,16
	j	.L21
.L29:
	mv	a0,s4
	call	__fixunssfsi
	slli	a0,a0,16
	srli	a0,a0,16
	j	.L16
	.size	CoordsQuant, .-CoordsQuant
	.align	1
	.type	CalLbcScalerRatio, @function
CalLbcScalerRatio:
	addi	sp,sp,-224
	sw	s0,216(sp)
	sw	s4,200(sp)
	sw	s5,196(sp)
	addi	s0,sp,224
	sw	ra,220(sp)
	sw	s1,212(sp)
	sw	s2,208(sp)
	sw	s3,204(sp)
	sw	s6,192(sp)
	sw	s7,188(sp)
	sw	s8,184(sp)
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	mv	s5,a3
	mv	s4,a0
	addi	a4,s0,-220
	lla	a5,.LANCHOR0
	lla	a3,.LANCHOR0+64
.L35:
	lw	t1,0(a5)
	lw	a7,4(a5)
	lw	a6,8(a5)
	lw	a0,12(a5)
	sw	t1,0(a4)
	sw	a7,4(a4)
	sw	a6,8(a4)
	sw	a0,12(a4)
	addi	a5,a5,16
	addi	a4,a4,16
	bne	a5,a3,.L35
	addi	a4,s0,-156
	lla	a5,.LANCHOR0+64
	lla	a3,.LANCHOR0+164
.L36:
	lw	t3,0(a5)
	lw	t1,4(a5)
	lw	a7,8(a5)
	lw	a6,12(a5)
	lw	a0,16(a5)
	sw	t3,0(a4)
	sw	t1,4(a4)
	sw	a7,8(a4)
	sw	a6,12(a4)
	sw	a0,16(a4)
	addi	a5,a5,20
	addi	a4,a4,20
	bne	a5,a3,.L36
	lw	a3,0(a5)
	li	a5,1
	addi	s6,s0,-156
	sw	a3,0(a4)
	li	s3,26
	bgtu	a1,a5,.L37
	addi	s6,s0,-220
	li	s3,16
.L37:
	li	a5,1
	lw	s7,0(s4)
	mv	s2,s6
	li	s1,0
	beq	a2,a5,.L60
.L43:
	lw	a0,0(s2)
	mv	a1,s7
	call	__ltsf2
	blt	a0,zero,.L42
	addi	s1,s1,1
	addi	s2,s2,4
	bne	s3,s1,.L43
.L44:
	slli	s1,s1,2
	add	s6,s6,s1
	lw	s2,-4(s6)
.L41:
	sw	s2,0(s4)
	sw	s2,4(s4)
	sw	s2,32(s5)
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L61
	lw	ra,220(sp)
	lw	s0,216(sp)
	lw	s1,212(sp)
	lw	s2,208(sp)
	lw	s3,204(sp)
	lw	s4,200(sp)
	lw	s5,196(sp)
	lw	s6,192(sp)
	lw	s7,188(sp)
	lw	s8,184(sp)
	addi	sp,sp,224
	jr	ra
.L60:
	mv	s8,s6
.L40:
	lw	s2,0(s8)
	mv	a1,s7
	mv	a0,s2
	call	__lesf2
	ble	a0,zero,.L41
	addi	s1,s1,1
	andi	s1,s1,0xff
	addi	s8,s8,4
	bne	s3,s1,.L40
	slli	s3,s3,2
	add	s3,s6,s3
	lw	s2,0(s3)
	j	.L41
.L42:
	andi	a5,s1,0xff
	bne	a5,zero,.L62
.L45:
	slli	s1,s1,2
	add	s1,s6,s1
	lw	s2,0(s1)
	j	.L41
.L62:
	addi	a5,s3,-16
	snez	a5,a5
	neg	a5,a5
	andi	a5,a5,10
	addi	a5,a5,15
	beq	s1,a5,.L45
	j	.L44
.L61:
	call	__stack_chk_fail
	.size	CalLbcScalerRatio, .-CalLbcScalerRatio
	.align	1
	.type	CalFilterLut, @function
CalFilterLut:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	addi	s0,sp,80
	sw	ra,76(sp)
	li	t0,-8192
	li	a5,-8192
	li	a4,8192
	add	sp,sp,t0
	addi	a5,a5,-52
	mv	s3,a1
	mv	s1,a2
	li	a1,0
	addi	a2,a4,16
	mv	s2,a0
	add	a0,s0,a5
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	call	memset
	lla	a5,.LC5
	lw	s4,4(a5)
	lw	s5,0(a5)
	mv	a0,s3
	mv	a1,s1
	mv	a2,s5
	mv	a3,s4
	call	__gedf2
	blt	a0,zero,.L72
	lla	a5,.LC4
	lw	a0,0(a5)
	lw	a1,4(a5)
	mv	s3,s5
	mv	s1,s4
.L64:
	li	a2,-8192
	addi	a2,a2,-52
	mv	a6,a1
	mv	a4,s1
	li	a1,1
	add	s1,s0,a2
	li	a2,4
	mv	a5,a0
	sw	a1,8(sp)
	mv	a0,s1
	sw	a2,4(sp)
	addi	a1,s0,-52
	li	a2,2
	mv	a3,s3
	sw	zero,0(sp)
	li	a7,0
	call	InitDnsFilterPara
	mv	a0,s1
	addi	a2,s2,4
	li	a1,0
	li	a6,64
.L65:
	add	a5,s2,a1
	mv	a4,a0
.L66:
	lw	a3,0(a4)
	addi	a5,a5,1
	addi	a4,a4,4
	sb	a3,-1(a5)
	bne	a5,a2,.L66
	addi	a1,a1,4
	addi	a0,a0,256
	addi	a2,a5,4
	bne	a1,a6,.L65
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L73
	li	t0,8192
	add	sp,sp,t0
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	addi	sp,sp,80
	jr	ra
.L72:
	lla	a5,.LC3
	lw	a0,0(a5)
	lw	a1,4(a5)
	j	.L64
.L73:
	call	__stack_chk_fail
	.size	CalFilterLut, .-CalFilterLut
	.align	1
	.type	CalLRBorderCoords, @function
CalLRBorderCoords:
	lhu	a5,46(a1)
	beq	a5,zero,.L82
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	mv	s3,a1
	mv	s4,a2
	mv	s2,a0
	li	s1,0
.L76:
	sh	s1,-38(s0)
	lhu	a5,44(s3)
	sh	zero,-40(s0)
	lw	a2,-40(s0)
	addi	a5,a5,-1
	mv	a0,s2
	mv	a1,s4
	sh	a5,-36(s0)
	sh	s1,-34(s0)
	call	InterpLUT
	lw	a2,-36(s0)
	addi	a0,s2,4
	mv	a1,s4
	call	InterpLUT
	addi	s1,s1,1
	lhu	a5,46(s3)
	slli	s1,s1,16
	srli	s1,s1,16
	addi	s2,s2,8
	bgtu	a5,s1,.L76
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	addi	sp,sp,48
	jr	ra
.L82:
	ret
	.size	CalLRBorderCoords, .-CalLRBorderCoords
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC6:
	.string	"cdc"
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC8:
	.string	"lut->size_LR_blk_offset %d"
	.align	2
.LC9:
	.string	"\n"
	.text
	.align	1
	.type	CalLutOffset, @function
CalLutOffset:
	addi	sp,sp,-288
	li	a5,-24576
	sw	ra,284(sp)
	sw	s0,280(sp)
	sw	s1,276(sp)
	addi	s0,sp,288
	sw	s2,272(sp)
	sw	s3,268(sp)
	sw	s4,264(sp)
	sw	s5,260(sp)
	li	t0,-24576
	addi	a5,a5,-276
	add	s4,s0,a5
	add	sp,sp,t0
	li	a2,24576
	mv	s3,a0
	mv	s2,a1
	addi	a2,a2,240
	li	a1,0
	mv	a0,s4
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	call	memset
	lhu	a0,46(s3)
	li	a1,4096
	addi	a1,a1,-576
	slli	a0,a0,3
	call	__kmalloc
	mv	a2,s2
	mv	a1,s3
	mv	s1,a0
	call	CalLRBorderCoords
	mv	a1,s3
	mv	a3,s2
	mv	a0,s4
	addi	a2,s3,40
	call	InitBlockInfo
	li	s5,24576
	addi	a5,s0,-32
	sub	a1,a5,s5
	lhu	a4,-242(a1)
	sh	zero,-238(a1)
	lhu	a6,10(s2)
	beq	a4,zero,.L105
	addi	a6,a6,15
	srai	a6,a6,4
	addi	a6,a6,-1
	slli	t3,a6,16
	slli	a6,a6,16
	srai	t3,t3,16
	srli	a6,a6,16
	li	t6,0
	li	a0,2
	li	t1,255
	li	a7,-1
.L104:
	bne	t6,zero,.L89
	lhu	t2,82(s2)
	sh	zero,-234(a1)
	mv	a3,s1
	mv	a2,t2
	li	a4,1
	li	a5,4
.L90:
	add	a5,s1,a5
	sw	a2,-228(a1)
	lhu	t5,0(a5)
	lhu	a2,0(a3)
	lhu	t0,2(s3)
	bgtu	t2,a4,.L96
	j	.L93
.L125:
	lhu	a3,0(a5)
	mv	t4,a3
	bleu	a3,a2,.L94
	mv	t4,a2
.L94:
	lhu	a3,4(a5)
	slli	a2,t4,16
	srli	a2,a2,16
	mv	t4,a3
	bgeu	a3,t5,.L95
	mv	t4,t5
.L95:
	addi	a4,a4,1
	slli	a4,a4,16
	slli	t5,t4,16
	srli	a4,a4,16
	srli	t5,t5,16
	bgeu	a4,t2,.L93
.L96:
	slli	a5,a4,1
	slli	a5,a5,16
	srli	a5,a5,16
	slli	a5,a5,2
	add	a5,s1,a5
	lhu	a3,2(a5)
	srli	a3,a3,4
	bgtu	t0,a3,.L125
.L93:
	slli	t6,t6,1
	slli	t6,t6,16
	srli	a2,a2,4
	srli	t6,t6,16
	srli	a5,t5,4
	li	a3,0
	bleu	a2,a0,.L97
	addi	a2,a2,-2
	srli	a2,a2,4
	andi	a3,a2,255
.L97:
	lw	a4,68(s2)
	addi	a2,t6,1
	addi	a5,a5,3
	add	a4,a4,t6
	sb	a3,0(a4)
	lw	a4,68(s2)
	lhu	t4,10(s2)
	li	a3,255
	add	a4,a4,a2
	bleu	t4,a5,.L98
	srli	a5,a5,4
	slli	a5,a5,16
	srli	a5,a5,16
	li	a3,0
	bgtu	a5,a6,.L99
	sub	a5,t3,a5
	slli	a3,a5,24
	srai	a3,a3,24
.L99:
	andi	a3,a3,0xff
.L98:
	sb	a3,0(a4)
	lw	a5,68(s2)
	add	t6,a5,t6
	add	a5,a5,a2
	lbu	a3,0(t6)
	lbu	a4,0(a5)
	add	a2,a3,a4
	blt	a2,a6,.L100
	beq	a4,t1,.L100
.L101:
	sb	a7,0(t6)
	sb	a7,0(a5)
.L102:
	lhu	t6,-238(a1)
	lhu	a4,-242(a1)
	addi	t6,t6,1
	slli	t6,t6,16
	srli	t6,t6,16
	sh	t6,-238(a1)
	bltu	t6,a4,.L104
.L105:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L126
.L88:
	lw	a6,64(s2)
	lw	a5,68(s2)
	li	a4,0
	beq	a6,zero,.L110
.L109:
	lbu	a0,0(a5)
	lbu	a1,3(a5)
	lbu	a2,1(a5)
	lbu	a3,2(a5)
	sb	a0,3(a5)
	sb	a1,0(a5)
	sb	a2,2(a5)
	sb	a3,1(a5)
	addi	a4,a4,4
	addi	a5,a5,4
	bgtu	a6,a4,.L109
.L110:
	beq	s1,zero,.L85
	mv	a0,s1
	call	kfree
.L85:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L127
	li	t0,24576
	add	sp,sp,t0
	lw	ra,284(sp)
	lw	s0,280(sp)
	lw	s1,276(sp)
	lw	s2,272(sp)
	lw	s3,268(sp)
	lw	s4,264(sp)
	lw	s5,260(sp)
	addi	sp,sp,288
	jr	ra
.L100:
	bleu	a6,a3,.L101
	bne	a4,a6,.L102
	j	.L101
.L89:
	lhu	t4,78(s2)
	addi	a5,t6,-1
	lhu	t5,82(s2)
	mul	a5,a5,t4
	addi	a3,a4,-1
	mv	a2,t4
	add	a5,a5,t5
	slli	t2,a5,16
	srli	t2,t2,16
	slli	a4,a5,16
	sh	t2,-234(a1)
	srai	a4,a4,16
	bne	t6,a3,.L92
	lw	a2,-220(a1)
	slli	t4,a2,16
	srli	t4,t4,16
.L92:
	slli	a5,t2,1
	slli	a5,a5,16
	srli	a5,a5,16
	add	t2,t2,t4
	addi	a4,a4,1
	slli	a5,a5,2
	slli	t2,t2,16
	slli	a4,a4,16
	add	a3,s1,a5
	srli	t2,t2,16
	srli	a4,a4,16
	addi	a5,a5,4
	j	.L90
.L127:
	call	__stack_chk_fail
.L126:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,497
	lla	a3,.LANCHOR0+168
	lla	a2,.LC6
	lla	a0,.LC7
	call	_printk
	lw	a1,64(s2)
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC9
	call	_printk
	j	.L88
	.size	CalLutOffset, .-CalLutOffset
	.align	1
	.type	Check_LutOffset_valid, @function
Check_LutOffset_valid:
	addi	sp,sp,-272
	li	a5,-24576
	sw	ra,268(sp)
	sw	s0,264(sp)
	sw	s1,260(sp)
	addi	s0,sp,272
	sw	s2,256(sp)
	li	t0,-24576
	addi	a5,a5,-260
	add	a5,s0,a5
	li	a2,24576
	add	sp,sp,t0
	mv	s1,a0
	mv	s2,a1
	mv	a0,a5
	addi	a2,a2,240
	li	a1,0
	lw	a4, 736(tp)
	sw	a4, -20(s0)
	li	a4, 0
	call	memset
	mv	a3,s2
	addi	a2,s1,40
	mv	a1,s1
	call	InitBlockInfo
	lhu	a0,46(s1)
	li	a1,4096
	addi	a1,a1,-576
	slli	a0,a0,3
	call	__kmalloc
	mv	a2,s2
	mv	a1,s1
	call	CalLRBorderCoords
	lw	a4, -20(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L131
	li	t0,24576
	add	sp,sp,t0
	lw	ra,268(sp)
	lw	s0,264(sp)
	lw	s1,260(sp)
	lw	s2,256(sp)
	addi	sp,sp,272
	jr	ra
.L131:
	call	__stack_chk_fail
	.size	Check_LutOffset_valid, .-Check_LutOffset_valid
	.section	.rodata.str1.4
	.align	2
.LC10:
	.string	"lut->bLBC_en %d"
	.text
	.align	1
	.globl	GDC_InitLutHeader
	.type	GDC_InitLutHeader, @function
GDC_InitLutHeader:
	addi	sp,sp,-64
	sw	ra,60(sp)
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	sw	s9,20(sp)
	addi	s0,sp,64
	lw	a5,1340(a3)
	lw	a4, 736(tp)
	sw	a4, -52(s0)
	li	a4, 0
	mv	s2,a3
	sw	a5,88(a0)
	lw	a5,544(a3)
	mv	s3,a1
	mv	s6,a2
	sw	a5,0(a0)
	lw	a5,548(a3)
	mv	s1,a0
	sb	a5,4(a0)
	lw	a5,1364(a3)
	sw	zero,84(a0)
	sb	a5,37(a0)
	call	InitLutBlockFormat
	lhu	a0,0(s3)
	lhu	s7,532(s2)
	call	__floatunsisf
	mv	s4,a0
	mv	a0,s7
	call	__floatunsisf
	mv	s8,a0
	lhu	a0,2(s3)
	call	__floatunsisf
	mv	s5,a0
	lhu	a0,536(s2)
	call	__floatunsisf
	lw	a5,0(s1)
	li	a4,1
	mv	s9,a0
	andi	a5,a5,-3
	beq	a5,a4,.L157
	mv	a1,s8
	mv	a0,s4
	call	__divsf3
	mv	s4,a0
	mv	a1,s9
	mv	a0,s5
	call	__divsf3
	mv	s5,a0
.L134:
	sh	s7,14(s1)
	lw	a5,536(s2)
	lla	s7,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(s7)
	sh	a5,16(s1)
	lhu	a5,0(s3)
	li	a4,2
	sh	a5,6(s1)
	lhu	a5,2(s3)
	sh	a5,8(s1)
	lhu	a5,4(s3)
	sh	a5,10(s1)
	lhu	a5,6(s3)
	sh	a5,12(s1)
	lhu	a5,4(s6)
	addi	a5,a5,15
	srai	a5,a5,4
	addi	a5,a5,1
	sh	a5,46(s1)
	lhu	a5,6(s6)
	addi	a5,a5,15
	srai	a5,a5,4
	addi	a5,a5,1
	sh	a5,48(s1)
	lw	a5,568(s2)
	sh	a5,18(s1)
	lw	a5,572(s2)
	sh	a5,20(s1)
	lbu	a5,552(s2)
	sb	a5,36(s1)
	bleu	a3,a4,.L158
.L135:
	bne	a5,zero,.L159
.L136:
	lbu	a4,37(s1)
	li	a5,1
	beq	a4,a5,.L160
	lhu	a5,8(s1)
	lhu	a4,84(s1)
	lhu	a3,6(s1)
	addi	a5,a5,-1
	addi	a2,a4,16
	slli	a5,a5,4
	addi	a3,a3,-1
	add	a5,a4,a5
	slli	a2,a2,16
	slli	a3,a3,4
	srli	a2,a2,16
	slli	a5,a5,16
	add	a4,a4,a3
	srli	a5,a5,16
	sh	a4,40(s1)
	sh	a2,38(s1)
	sh	a2,42(s1)
.L140:
	sh	a5,44(s1)
	mv	a1,s5
	mv	a0,s4
	call	__gtsf2
	mv	a5,s4
	bgt	a0,zero,.L142
	mv	a5,s5
.L142:
	mv	a0,a5
	call	__extendsfdf2
	lla	a5,.LC5
	mv	a3,a1
	mv	a2,a0
	lw	a1,4(a5)
	lw	a0,0(a5)
	call	__divdf3
	mv	a2,a1
	mv	a1,a0
	addi	a0,s1,92
	call	CalFilterLut
	lw	a1,.LC11
	mv	a0,s4
	call	__mulsf3
	lw	a1,.LC12
	call	__subsf3
	call	__fixunssfsi
	slli	a5,a0,16
	srli	a5,a5,16
	sh	a0,28(s1)
	li	a3,16384
	mv	a4,a5
	bltu	a5,a3,.L144
	addi	a4,a3,-1
.L144:
	lw	a1,.LC11
	sh	a4,28(s1)
	mv	a0,s5
	call	__mulsf3
	lw	a1,.LC12
	call	__subsf3
	call	__fixunssfsi
	slli	a5,a0,16
	srli	a5,a5,16
	sh	a0,30(s1)
	li	a3,16384
	mv	a4,a5
	bltu	a5,a3,.L145
	addi	a4,a3,-1
.L145:
	sh	a4,30(s1)
	lw	a4,584(s2)
	li	a5,1
	beq	a4,a5,.L161
	lw	a3,560(s2)
	seqz	a3,a3
	addi	a3,a3,1
.L147:
	lhu	a5,46(s1)
	lhu	a2,48(s1)
	li	a4,65536
	slli	a5,a5,2
	addi	a5,a5,63
	srai	a5,a5,2
	addi	a4,a4,-16
	and	a4,a5,a4
	mul	a4,a4,a2
	andi	a5,a5,-16
	sh	a5,50(s1)
	sw	a3,24(s1)
	slli	a5,a4,2
	sw	a5,52(s1)
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L162
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
	lw	s8,24(sp)
	lw	s9,20(sp)
	addi	sp,sp,64
	jr	ra
.L157:
	mv	a1,a0
	mv	a0,s4
	call	__divsf3
	mv	s4,a0
	mv	a1,s8
	mv	a0,s5
	call	__divsf3
	mv	s5,a0
	j	.L134
.L160:
	li	a5,65536
	addi	a5,a5,-1
	sh	zero,38(s1)
	sw	a5,40(s1)
	j	.L140
.L161:
	lw	a3,588(s2)
	addi	a3,a3,-1
	seqz	a3,a3
	slli	a3,a3,1
	j	.L147
.L159:
	lw	a2,556(s2)
	lw	a1,88(s1)
	mv	a3,s1
	addi	a0,s0,-60
	sw	s4,-60(s0)
	call	CalLbcScalerRatio
	lhu	a5,6(s6)
	lhu	a4,78(s1)
	lhu	a3,82(s1)
	addi	a5,a5,-1
	add	a5,a5,a4
	sub	a5,a5,a3
	div	a5,a5,a4
	lw	a3,0(s7)
	li	a4,2
	lw	s4,-60(s0)
	lw	s5,-56(s0)
	slli	a5,a5,1
	addi	a5,a5,33
	andi	a5,a5,-32
	sw	a5,64(s1)
	bgtu	a3,a4,.L136
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,227
	lla	a3,.LANCHOR0+184
	lla	a2,.LC6
	lla	a0,.LC7
	call	_printk
	lw	a1,64(s1)
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC9
	call	_printk
	j	.L136
.L162:
	call	__stack_chk_fail
.L158:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,221
	lla	a3,.LANCHOR0+184
	lla	a2,.LC6
	lla	a0,.LC7
	call	_printk
	lbu	a1,36(s1)
	lla	a0,.LC10
	call	PRINTK_FLOAT
	lla	a0,.LC9
	call	_printk
	lbu	a5,36(s1)
	j	.L135
	.size	GDC_InitLutHeader, .-GDC_InitLutHeader
	.section	.rodata.str1.4
	.align	2
.LC13:
	.string	"%s: %s <%s:%u>: \033[40;31mread file err ret %d\033[0m\n"
	.text
	.align	1
	.globl	GDC_CalLUT
	.type	GDC_CalLUT, @function
GDC_CalLUT:
	addi	sp,sp,-112
	sw	ra,108(sp)
	sw	s0,104(sp)
	sw	s1,100(sp)
	addi	s0,sp,112
	sw	s2,96(sp)
	sw	s4,88(sp)
	sw	s5,84(sp)
	sw	s9,68(sp)
	sw	s3,92(sp)
	sw	s6,80(sp)
	addi	s4,a0,432
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	mv	s9,a0
	sw	zero,-76(s0)
	mv	a0,s4
	mv	s1,a2
	mv	s2,a3
	lhu	s6,44(s9)
	lhu	s3,46(s9)
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-88(s0)
	sw	zero,-72(s0)
	call	ChooseRectifyFunc
	mv	a0,s4
	call	GDC_PreCalPara
	lw	a5,432(s9)
	li	a4,1
	addi	s5,s0,-76
	beq	a5,a4,.L206
	li	a3,8
	beq	a5,a3,.L167
	addi	s3,s3,16
	slli	a5,s3,16
	srli	a5,a5,16
	sw	a5,-104(s0)
	beq	a5,zero,.L163
	addi	s3,s6,16
	slli	s3,s3,16
	sw	s10,64(sp)
	srli	s3,s3,16
	addi	s6,s9,120
	li	s10,0
	bne	s3,zero,.L207
.L204:
	addi	a6,s10,16
	lw	a5,-104(s0)
	slli	s10,a6,16
	srli	s10,s10,16
	bltu	s10,a5,.L204
	lw	s10,64(sp)
.L163:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L208
	lw	ra,108(sp)
	lw	s0,104(sp)
	lw	s1,100(sp)
	lw	s2,96(sp)
	lw	s3,92(sp)
	lw	s4,88(sp)
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s9,68(sp)
	addi	sp,sp,112
	jr	ra
.L207:
	sw	s7,76(sp)
	sw	s8,72(sp)
	sw	s11,60(sp)
	sw	a4,-100(s0)
	li	s7,3
	li	s8,2
.L185:
	srli	s2,s10,4
	li	s1,0
.L184:
	lhu	a5,134(s9)
	li	a3,0
	bgeu	s1,a5,.L174
	sub	a5,a5,s1
	addi	a5,a5,-1
	slli	a3,a5,16
	srai	a3,a3,16
.L174:
	lhu	a5,136(s9)
	slli	a3,a3,16
	srli	a3,a3,16
	li	s11,0
	bleu	a5,s10,.L175
	sub	a5,a5,s10
	addi	a5,a5,-1
	slli	s11,a5,16
	srai	s11,s11,16
.L175:
	lw	a5,120(s9)
	slli	s11,s11,16
	lbu	a2,124(s9)
	srli	s11,s11,16
	beq	a5,s7,.L209
	beq	a5,s8,.L210
	lw	a4,-100(s0)
	beq	a5,a4,.L211
	mv	a0,s1
	beq	a2,zero,.L183
	mv	a0,a3
.L183:
	mv	s11,s10
.L178:
	call	__floatunsisf
	mv	a5,a0
	mv	a0,s11
	sw	a5,-84(s0)
	mv	s11,a5
	call	__floatunsisf
	lw	a5,948(s9)
	mv	a1,a0
	sw	a1,-80(s0)
	mv	a0,s11
	mv	a3,s4
	mv	a2,s5
	jalr	a5
	lw	a1,-76(s0)
	lw	a2,-72(s0)
	mv	a3,s6
	addi	a0,s0,-88
	call	CoordsQuant
	lhu	a5,170(s9)
	lhu	a3,-88(s0)
	lw	a2,176(s9)
	mul	a5,a5,s2
	lhu	a0,-86(s0)
	srli	a1,s1,4
	slli	a3,a3,16
	addi	s1,s1,16
	slli	s1,s1,16
	add	a3,a3,a0
	srli	s1,s1,16
	add	a5,a5,a1
	slli	a5,a5,2
	add	a5,a2,a5
	sw	a3,0(a5)
	bltu	s1,s3,.L184
	addi	a6,s10,16
	lw	a5,-104(s0)
	slli	s10,a6,16
	srli	s10,s10,16
	bgtu	a5,s10,.L185
	lw	s7,76(sp)
	lw	s8,72(sp)
	lw	s10,64(sp)
	lw	s11,60(sp)
	j	.L163
.L209:
	mv	a0,s10
	bne	a2,zero,.L177
	mv	a0,s11
.L177:
	mv	s11,s1
	j	.L178
.L210:
	mv	a0,s1
	bne	a2,zero,.L178
	mv	a0,a3
	j	.L178
.L211:
	mv	a0,s10
	beq	a2,zero,.L182
	mv	a0,s11
.L182:
	mv	s11,a3
	j	.L178
.L206:
	lw	a1,172(s9)
	lw	a0,176(s9)
	addi	a2,s9,1596
	call	read_file_by_name
	lw	a4,172(s9)
	beq	a4,a0,.L163
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,6
	bgtu	a3,a4,.L163
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	mv	a5,a0
	li	a4,281
	lla	a3,.LANCHOR0+204
	lla	a2,.LC6
	lla	a0,.LC13
	call	_printk
	j	.L163
.L167:
	lw	a2,172(s9)
	lw	a0,176(s9)
	li	a1,0
	call	memset
	lhu	a1,168(s9)
	beq	a1,zero,.L163
	lhu	a5,166(s9)
	li	t5,0
	li	t3,0
	li	t4,0
.L169:
	beq	a5,zero,.L173
	slli	a3,t3,1
	add	a6,s1,a3
	mv	a2,t4
	add	a3,s2,a3
	li	a1,0
.L170:
	lh	a5,0(a6)
	lh	t1,0(a3)
	lw	a0,176(s9)
	slli	a7,a2,2
	slli	a5,a5,16
	add	a5,a5,t1
	add	a0,a0,a7
	sw	a5,0(a0)
	addi	a1,a1,1
	lhu	a5,166(s9)
	slli	a1,a1,16
	srli	a1,a1,16
	addi	a6,a6,2
	addi	a3,a3,2
	addi	a2,a2,1
	bltu	a1,a5,.L170
	lhu	a1,168(s9)
	sub	t3,t3,t4
	add	t3,a2,t3
	mv	t4,a2
.L173:
	lhu	a3,170(s9)
	bleu	a3,a5,.L171
	sub	a3,a3,a5
	add	t4,t4,a3
.L171:
	addi	t5,t5,1
	slli	a3,t5,16
	srli	a3,a3,16
	bgtu	a1,a3,.L169
	j	.L163
.L208:
	sw	s7,76(sp)
	sw	s8,72(sp)
	sw	s10,64(sp)
	sw	s11,60(sp)
	call	__stack_chk_fail
	.size	GDC_CalLUT, .-GDC_CalLUT
	.align	1
	.globl	GDC_CalLUT_EIS
	.type	GDC_CalLUT_EIS, @function
GDC_CalLUT_EIS:
	addi	sp,sp,-112
	sw	s0,104(sp)
	sw	s1,100(sp)
	addi	s0,sp,112
	sw	s2,96(sp)
	sw	s7,76(sp)
	sw	s11,60(sp)
	sw	ra,108(sp)
	sw	s9,68(sp)
	lhu	a5,46(a0)
	lhu	s9,44(a0)
	mv	s2,a0
	addi	a5,a5,16
	mv	s7,a1
	addi	a0,a0,432
	lw	a1,0(a0)
	slli	s1,a5,16
	sw	a0,-100(s0)
	lw	a4, 736(tp)
	sw	a4, -68(s0)
	li	a4, 0
	addi	s11,s0,-76
	sw	zero,-76(s0)
	srli	s1,s1,16
	sw	s1,-108(s0)
	sw	zero,4(s11)
	call	ChooseRectifyFunc
	lw	a4,576(s2)
	sw	zero,-104(s0)
	srai	a5,a4,31
	andi	a5,a5,15
	add	a5,a5,a4
	srai	a5,a5,4
	slli	a4,a5,3
	add	a5,a4,a5
	slli	a5,a5,2
	add	s7,s7,a5
	beq	s1,zero,.L212
	addi	s9,s9,16
	slli	s9,s9,16
	srli	s9,s9,16
	bne	s9,zero,.L248
.L244:
	lw	a5,-104(s0)
	lw	a4,-108(s0)
	addi	a5,a5,16
	slli	a5,a5,16
	srli	a5,a5,16
	sw	a5,-104(s0)
	bgtu	a4,a5,.L244
.L212:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L249
	lw	ra,108(sp)
	lw	s0,104(sp)
	lw	s1,100(sp)
	lw	s2,96(sp)
	lw	s7,76(sp)
	lw	s9,68(sp)
	lw	s11,60(sp)
	addi	sp,sp,112
	jr	ra
.L248:
	sw	s5,84(sp)
	lw	s5,.LC2
	sw	s3,92(sp)
	sw	s4,88(sp)
	sw	s6,80(sp)
	sw	s8,72(sp)
	sw	s10,64(sp)
.L228:
	lw	s1,-104(s0)
	li	s3,0
	mv	a0,s1
	call	__floatunsisf
	mv	s6,a0
	srli	s8,s1,4
	j	.L227
.L251:
	call	GDC_Undistort_WideAngle_EIS
.L216:
	lw	a0,204(s2)
	call	__floatunsisf
	mv	s4,a0
	lw	a0,-76(s0)
	mv	a1,s5
	call	__mulsf3
	mv	a1,s4
	call	__addsf3
	mv	s1,a0
	lw	a0,-72(s0)
	mv	a1,s5
	call	__mulsf3
	mv	a1,s4
	call	__addsf3
	mv	s4,a0
	lhu	a0,158(s2)
	call	__floatsisf
	mv	s10,a0
	mv	a1,s10
	mv	a0,s1
	call	__ltsf2
	blt	a0,zero,.L246
	lhu	a0,160(s2)
	call	__floatsisf
	mv	s10,a0
	mv	a1,a0
	mv	a0,s1
	call	__gtsf2
	bgt	a0,zero,.L246
	mv	a0,s1
	call	__fixunssfsi
	slli	s1,a0,16
	srli	s1,s1,16
.L219:
	lhu	a0,162(s2)
	call	__floatsisf
	mv	s10,a0
	mv	a1,a0
	mv	a0,s4
	call	__ltsf2
	blt	a0,zero,.L247
	lhu	a0,164(s2)
	call	__floatsisf
	mv	s10,a0
	mv	a1,a0
	mv	a0,s4
	call	__gtsf2
	bgt	a0,zero,.L247
	mv	a0,s4
	call	__fixunssfsi
	slli	a0,a0,16
	srli	a0,a0,16
.L224:
	lhu	a5,170(s2)
	lw	a4,176(s2)
	srli	a3,s3,4
	mul	a5,a5,s8
	addi	s3,s3,16
	slli	s1,s1,16
	slli	s3,s3,16
	add	s1,s1,a0
	srli	s3,s3,16
	add	a5,a5,a3
	slli	a5,a5,2
	add	a5,a4,a5
	sw	s1,0(a5)
	bleu	s9,s3,.L250
.L227:
	mv	a0,s3
	call	__floatunsisf
	lw	a5,516(s2)
	sw	s6,-80(s0)
	sw	a0,-84(s0)
	lw	a0,-84(s0)
	lw	a1,-80(s0)
	lw	a3,-100(s0)
	mv	a4,s7
	mv	a2,s11
	beq	a5,zero,.L251
	call	GDC_Undistort_FishEye_EIS
	j	.L216
.L247:
	mv	a0,s10
	call	__fixunssfsi
	slli	a0,a0,16
	srli	a0,a0,16
	j	.L224
.L246:
	mv	a0,s10
	call	__fixunssfsi
	slli	s1,a0,16
	srli	s1,s1,16
	j	.L219
.L250:
	lw	a5,-104(s0)
	lw	a4,-108(s0)
	addi	s7,s7,36
	addi	a5,a5,16
	slli	a5,a5,16
	srli	a5,a5,16
	sw	a5,-104(s0)
	bgtu	a4,a5,.L228
	lw	s3,92(sp)
	lw	s4,88(sp)
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s8,72(sp)
	lw	s10,64(sp)
	j	.L212
.L249:
	sw	s3,92(sp)
	sw	s4,88(sp)
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	s8,72(sp)
	sw	s10,64(sp)
	call	__stack_chk_fail
	.size	GDC_CalLUT_EIS, .-GDC_CalLUT_EIS
	.section	.rodata.str1.4
	.align	2
.LC14:
	.string	"lut->size %d stride %d"
	.text
	.align	1
	.globl	GDC_CalLUT_LBCMode
	.type	GDC_CalLUT_LBCMode, @function
GDC_CalLUT_LBCMode:
	addi	sp,sp,-112
	sw	ra,108(sp)
	sw	s0,104(sp)
	sw	s5,84(sp)
	addi	s0,sp,112
	sw	s7,76(sp)
	sw	s11,60(sp)
	sw	s1,100(sp)
	sw	s2,96(sp)
	lhu	a5,46(a0)
	mv	s11,a0
	addi	s5,a0,432
	addi	a4,a5,16
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	slli	a5,a4,16
	srli	a5,a5,16
	mv	a0,s5
	sw	a5,-112(s0)
	sw	zero,-76(s0)
	addi	a5,s11,120
	sw	a5,-100(s0)
	lhu	s1,44(s11)
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-88(s0)
	sw	zero,-72(s0)
	call	ChooseRectifyFunc
	mv	a0,s5
	call	GDC_PreCalPara
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	addi	s7,s0,-76
	bleu	a4,a5,.L288
.L253:
	lw	a5,432(s11)
	li	s2,1
	beq	a5,s2,.L289
	lhu	a0,150(s11)
	call	__floatunsisf
	lw	a1,.LC12
	call	__addsf3
	lw	a1,.LC15
	call	__mulsf3
	lw	a5,-112(s0)
	sw	a0,-104(s0)
	beq	a5,zero,.L255
	addi	s1,s1,16
	sw	s3,92(sp)
	slli	s3,s1,16
	sw	s10,64(sp)
	srli	s3,s3,16
	li	s10,0
	bne	s3,zero,.L290
.L286:
	addi	a7,s10,16
	lw	a5,-112(s0)
	slli	s10,a7,16
	srli	s10,s10,16
	bgtu	a5,s10,.L286
	lw	s3,92(sp)
	lw	s10,64(sp)
.L255:
	lw	s1,-100(s0)
	mv	a0,s11
	mv	a1,s1
	call	CalLutOffset
	mv	a1,s1
	mv	a0,s11
	call	Check_LutOffset_valid
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L291
	lw	ra,108(sp)
	lw	s0,104(sp)
	lw	s1,100(sp)
	lw	s2,96(sp)
	lw	s5,84(sp)
	lw	s7,76(sp)
	lw	s11,60(sp)
	addi	sp,sp,112
	jr	ra
.L290:
	sw	s8,72(sp)
	sw	s9,68(sp)
	sw	s4,88(sp)
	sw	s6,80(sp)
	sw	s2,-108(s0)
	li	s8,3
	li	s9,2
.L269:
	srli	s2,s10,4
	li	s6,0
.L268:
	lhu	a4,134(s11)
	li	a3,0
	bgeu	s6,a4,.L258
	sub	a4,a4,s6
	addi	a4,a4,-1
	slli	a3,a4,16
	srai	a3,a3,16
.L258:
	lhu	a4,136(s11)
	slli	a3,a3,16
	srli	a3,a3,16
	li	s1,0
	bgeu	s10,a4,.L259
	sub	a4,a4,s10
	addi	a4,a4,-1
	slli	s1,a4,16
	srai	s1,s1,16
.L259:
	lw	a4,120(s11)
	slli	s1,s1,16
	lbu	a2,124(s11)
	srli	s1,s1,16
	beq	a4,s8,.L292
	beq	a4,s9,.L293
	lw	a5,-108(s0)
	beq	a4,a5,.L294
	mv	a0,s6
	beq	a2,zero,.L267
	mv	a0,a3
.L267:
	mv	s1,s10
.L262:
	call	__floatunsisf
	mv	a4,a0
	mv	a0,s1
	sw	a4,-84(s0)
	mv	s1,a4
	call	__floatunsisf
	mv	s4,a0
	mv	a3,s5
	mv	a2,s7
	mv	a0,s1
	mv	a1,s4
	sw	s4,-80(s0)
	call	GDC_Undistort
	lw	a1,-104(s0)
	mv	a0,s4
	call	__mulsf3
	lw	a1,-76(s0)
	lw	a3,-100(s0)
	mv	a4,a0
	mv	a2,a0
	addi	a0,s0,-88
	sw	a4,-72(s0)
	call	CoordsQuant
	lhu	a4,170(s11)
	lhu	a3,-88(s0)
	lw	a2,176(s11)
	mul	a4,a4,s2
	srli	a1,s6,4
	lhu	a0,-86(s0)
	addi	a5,s6,16
	slli	a3,a3,16
	slli	s6,a5,16
	add	a3,a3,a0
	srli	s6,s6,16
	add	a4,a4,a1
	slli	a4,a4,2
	add	a4,a2,a4
	sw	a3,0(a4)
	bgtu	s3,s6,.L268
	addi	a7,s10,16
	lw	a5,-112(s0)
	slli	s10,a7,16
	srli	s10,s10,16
	bgtu	a5,s10,.L269
	lw	s3,92(sp)
	lw	s4,88(sp)
	lw	s6,80(sp)
	lw	s8,72(sp)
	lw	s9,68(sp)
	lw	s10,64(sp)
	j	.L255
.L292:
	mv	a0,s10
	bne	a2,zero,.L261
	mv	a0,s1
.L261:
	mv	s1,s6
	j	.L262
.L293:
	mv	a0,s6
	bne	a2,zero,.L262
	mv	a0,a3
	j	.L262
.L294:
	mv	a0,s10
	beq	a2,zero,.L266
	mv	a0,s1
.L266:
	mv	s1,a3
	j	.L262
.L289:
	lw	a1,172(s11)
	lw	a0,176(s11)
	addi	a2,s11,1596
	call	read_file_by_name
	j	.L255
.L291:
	sw	s3,92(sp)
	sw	s4,88(sp)
	sw	s6,80(sp)
	sw	s8,72(sp)
	sw	s9,68(sp)
	sw	s10,64(sp)
	call	__stack_chk_fail
.L288:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,561
	lla	a3,.LANCHOR0+216
	lla	a2,.LC6
	lla	a0,.LC7
	call	_printk
	lhu	a2,170(s11)
	lw	a1,172(s11)
	lla	a0,.LC14
	call	PRINTK_FLOAT
	lla	a0,.LC9
	call	_printk
	j	.L253
	.size	GDC_CalLUT_LBCMode, .-GDC_CalLUT_LBCMode
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC2:
	.word	1098907648
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC3:
	.word	0
	.word	1073741824
	.align	3
.LC4:
	.word	0
	.word	1074266112
	.align	3
.LC5:
	.word	0
	.word	1072693248
	.section	.srodata.cst4
	.align	2
.LC11:
	.word	1149239296
	.align	2
.LC12:
	.word	1065353216
	.align	2
.LC15:
	.word	981467136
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
	.word	1054884233
	.word	1052787081
	.word	1050689929
	.word	1048576000
.LC1:
	.word	1065353216
	.word	1064849900
	.word	1064313029
	.word	1063792935
	.word	1063264453
	.word	1063222510
	.word	1062744359
	.word	1062215877
	.word	1061695783
	.word	1061158912
	.word	1060638818
	.word	1060118725
	.word	1059598631
	.word	1059061760
	.word	1058541666
	.word	1058021573
	.word	1057501479
	.word	1056964608
	.word	1055924421
	.word	1054884233
	.word	1053844046
	.word	1052770304
	.word	1051730117
	.word	1050689929
	.word	1049649742
	.word	1048576000
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 13
__FUNCTION__.0:
	.string	"CalLutOffset"
	.zero	3
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 18
__FUNCTION__.3:
	.string	"GDC_InitLutHeader"
	.zero	2
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 11
__FUNCTION__.2:
	.string	"GDC_CalLUT"
	.zero	1
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 19
__FUNCTION__.1:
	.string	"GDC_CalLUT_LBCMode"
	.globl	__subsf3
	.globl	__divdf3
	.globl	__extendsfdf2
	.globl	__divsf3
	.globl	__gedf2
	.globl	__lesf2
	.globl	__ltsf2
	.globl	__fixunssfsi
	.globl	__gtsf2
	.globl	__floatsisf
	.globl	__addsf3
	.globl	__mulsf3
	.globl	__floatunsisf
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
