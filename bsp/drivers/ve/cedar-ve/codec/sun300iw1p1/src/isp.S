	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.align	1
	.type	rgb2yuv_fixpoint_overlay, @function
rgb2yuv_fixpoint_overlay:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lbu	a5,177(a1)
	bne	a5,zero,.L2
	addi	a5,a1,128
	li	a4,263
	sw	a4,52(a5)
	li	a4,516
	sw	a4,56(a5)
	li	a4,100
	sw	a4,60(a5)
	li	a4,152
	sw	a4,64(a5)
	li	a4,298
	sw	a4,68(a5)
	li	a4,450
	sw	a4,72(a5)
	sw	a4,76(a5)
	li	a4,377
	sw	a4,80(a5)
	li	a4,73
	sw	a4,84(a5)
	li	a5,1
	sb	a5,177(a1)
	.align	1
.L2:
	addi	a1,a1,128
	lbu	a4,1(a0)
	lbu	a6,2(a0)
	lw	a3,72(a1)
	lbu	a0,3(a0)
	lw	a7,64(a1)
	mul	a3,a0,a3
	mul	a7,a4,a7
	li	a5,4096
	addi	t1,a5,-2048
	srai	a3,a3,6
	srai	a7,a7,6
	add	a3,a3,t1
	sub	a3,a3,a7
	lw	a7,68(a1)
	lw	a5,76(a1)
	mul	a7,a6,a7
	mul	a5,a4,a5
	srai	a7,a7,6
	sub	a3,a3,a7
	lw	a7,80(a1)
	srai	a5,a5,6
	mul	a7,a6,a7
	add	a5,a5,t1
	srai	a7,a7,6
	sub	a5,a5,a7
	lw	a7,84(a1)
	mul	a7,a0,a7
	srai	a7,a7,6
	sub	a5,a5,a7
	lw	a7,52(a1)
	srai	a5,a5,4
	mul	a4,a4,a7
	lw	a7,56(a1)
	lw	a1,60(a1)
	mul	a6,a6,a7
	mul	a0,a0,a1
	srai	a4,a4,6
	srai	a6,a6,6
	add	a4,a4,a6
	addi	a4,a4,256
	srai	a0,a0,6
	add	a4,a4,a0
	srai	a4,a4,4
	sb	a4,0(a2)
	srai	a4,a3,4
	bge	a3,zero,.L3
	li	a4,0
	.align	1
.L3:
	li	a3,255
	ble	a4,a3,.L4
	li	a4,255
	.align	1
.L4:
	sb	a4,1(a2)
	bge	a5,zero,.L5
	li	a5,0
	.align	1
.L5:
	li	a4,255
	ble	a5,a4,.L6
	li	a5,255
	.align	1
.L6:
	lw	s0,12(sp)
	sb	a5,2(a2)
	addi	sp,sp,16
	jr	ra
	.size	rgb2yuv_fixpoint_overlay, .-rgb2yuv_fixpoint_overlay
	.globl	__floatunsisf
	.globl	__divsf3
	.globl	__mulsf3
	.globl	__subsf3
	.globl	__fixunssfsi
	.globl	__fixsfsi
	.globl	__floatsisf
	.globl	__gesf2
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC1:
	.word	1149239296
	.align	2
.LC2:
	.word	1065353216
	.align	2
.LC3:
	.word	1056964608
	.text
	.align	1
	.type	SetGdcLutScalerRegValue, @function
SetGdcLutScalerRegValue:
	addi	sp,sp,-176
	sw	ra,172(sp)
	sw	s0,168(sp)
	sw	s1,164(sp)
	addi	s0,sp,176
	sw	s2,160(sp)
	sw	s3,156(sp)
	sw	s4,152(sp)
	sw	s5,148(sp)
	sw	s6,144(sp)
	addi	s1,a0,384
	mv	s2,a0
	lw	a0,120(s1)
	mv	s5,a1
	call	__floatunsisf
	mv	s4,a0
	lw	a0,512(s2)
	call	__floatunsisf
	mv	s6,a0
	lw	a0,124(s1)
	call	__floatunsisf
	mv	s1,a0
	lw	a0,516(s2)
	call	__floatunsisf
	lw	a5,0(s5)
	mv	s3,a0
	andi	a5,a5,-3
	bnec	a5,1,.L9
	mv	a1,a0
	mv	a0,s4
	call	__divsf3
	mv	a1,s6
	sw	a0,-164(s0)
	.align	1
.L23:
	mv	a0,s1
	call	__divsf3
	sw	a0,-160(s0)
	lw	a5,520(s2)
	bnec	a5,19,.L11
	addi	a3,s0,-124
	addi	a2,s0,-156
	addi	a1,s0,-92
	addi	a0,s0,-164
	call	CalLbcScalerRatio
	.align	1
.L11:
	lui	s4,%hi(.LC1)
	lw	a1,%lo(.LC1)(s4)
	lui	s3,%hi(.LC2)
	lw	a0,-164(s0)
	call	__mulsf3
	lw	a1,%lo(.LC2)(s3)
	call	__subsf3
	call	__fixunssfsi
	li	a5,1023
	bfoz	s1,a0,15,0
	bfoz	a0,a0,15,0
	bleu	a0,a5,.L12
	li	s1,1023
	.align	1
.L12:
	lw	a1,%lo(.LC1)(s4)
	lw	a0,-160(s0)
	call	__mulsf3
	lw	a1,%lo(.LC2)(s3)
	call	__subsf3
	call	__fixunssfsi
	li	a4,1023
	bfoz	a5,a0,15,0
	bfoz	a0,a0,15,0
	bleu	a0,a4,.L13
	li	a5,1023
	.align	1
.L13:
	lw	a4,36(s5)
	beqc	a4,19,.L14
	lw	a4,0(s5)
	andi	a4,a4,-3
	bne	a4,zero,.L14
	lw	s5,516(s2)
	addi	a4,a5,1
	bfoz	a4,a4,15,0
	addi	a2,s5,-1
	mul	a4,a4,a2
	lw	a0,508(s2)
	addi	a4,a4,32
	addi	a3,a0,-1
	bfoz	a4,a4,25,10
	bleu	a3,a4,.L14
	call	__floatunsisf
	mv	s6,a0
	mv	a0,s5
	call	__floatunsisf
	lw	a1,%lo(.LC2)(s3)
	call	__subsf3
	mv	a1,a0
	mv	a0,s6
	call	__divsf3
	lw	a1,%lo(.LC1)(s4)
	call	__mulsf3
	mv	s6,a0
	call	__fixsfsi
	mv	s5,a0
	call	__floatsisf
	mv	a1,a0
	mv	s4,a0
	mv	a0,s6
	call	__subsf3
	lui	a5,%hi(.LC3)
	lw	a1,%lo(.LC3)(a5)
	call	__gesf2
	blt	a0,zero,.L15
	addi	a0,s5,1
	call	__floatsisf
	mv	s4,a0
	.align	1
.L15:
	lw	a1,%lo(.LC2)(s3)
	mv	a0,s4
	call	__subsf3
	call	__fixunssfsi
	li	a4,1023
	bfoz	a5,a0,15,0
	bfoz	a0,a0,15,0
	bleu	a0,a4,.L14
	li	a5,1023
	.align	1
.L14:
	slli	s1,s1,16
	lw	a4,8(s2)
	or	a5,s1,a5
	li	s1,67043328
	addi	s1,s1,1023
	and	a5,a5,s1
	addi	a4,a4,144
	sw	a5,0(a4)
	lw	ra,172(sp)
	lw	s0,168(sp)
	lw	s1,164(sp)
	lw	s2,160(sp)
	lw	s3,156(sp)
	lw	s4,152(sp)
	lw	s5,148(sp)
	lw	s6,144(sp)
	addi	sp,sp,176
	jr	ra
	.align	1
.L9:
	mv	a1,s6
	mv	a0,s4
	call	__divsf3
	mv	a1,s3
	sw	a0,-164(s0)
	j	.L23
	.size	SetGdcLutScalerRegValue, .-SetGdcLutScalerRegValue
	.align	1
	.type	bicubic.constprop.0, @function
bicubic.constprop.0:
	addi	sp,sp,-272
	sw	s0,264(sp)
	sw	s1,260(sp)
	addi	s0,sp,272
	sw	ra,268(sp)
	lui	a1,%hi(.LANCHOR0)
	mv	s1,a0
	li	a2,256
	addi	a1,a1,%lo(.LANCHOR0)
	addi	a0,s0,-272
	call	memcpy
	li	a2,65536
	addi	a5,s0,-272
	mv	a0,s1
	addi	a7,s1,128
	addi	a2,a2,-1
	.align	1
.L25:
	lw	a3,0(a5)
	lw	a6,4(a5)
	lw	a4,8(a5)
	lw	a1,12(a5)
	and	a3,a3,a2
	slli	a6,a6,16
	add	a3,a3,a6
	sw	a3,0(a0)
	and	a4,a4,a2
	slli	a3,a1,16
	add	a4,a4,a3
	sw	a4,4(a0)
	addi	a0,a0,8
	addi	a5,a5,16
	bne	a7,a0,.L25
	lw	ra,268(sp)
	lw	s0,264(sp)
	lw	s1,260(sp)
	addi	sp,sp,272
	jr	ra
	.size	bicubic.constprop.0, .-bicubic.constprop.0
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC4:
	.string	"cedarc"
	.align	2
.LC5:
	.string	"%s: %s <%s:%u>: \033[40;31mmalloc isp context error\033[0m\n"
	.text
	.align	1
	.globl	IspCreate
	.type	IspCreate, @function
IspCreate:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	lui	s2,%hi(kmalloc_caches)
	addi	s2,s2,%lo(kmalloc_caches)
	lw	a0,40(s2)
	li	s3,4096
	addi	a1,s3,-576
	call	kmem_cache_alloc
	mv	s1,a0
	bne	a0,zero,.L29
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L28
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+256)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC5)
	lw	a1,24(a5)
	li	a4,281
	addi	a3,a3,%lo(.LANCHOR0+256)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC5)
	call	printk
	.align	1
.L28:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L29:
	li	a2,644
	li	a1,0
	call	memset
	lw	a0,24(s2)
	addi	a1,s3,-576
	call	kmem_cache_alloc
	li	a2,40
	li	a1,0
	sw	a0,628(s1)
	call	memset
	li	a5,-1
	sw	a5,528(s1)
	j	.L28
	.size	IspCreate, .-IspCreate
	.align	1
	.globl	IspDestroy
	.type	IspDestroy, @function
IspDestroy:
	beq	a0,zero,.L50
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	s1,a0
	lw	a0,580(a0)
	beq	a0,zero,.L34
	call	GdcDestroy
	.align	1
.L34:
	lw	a0,584(s1)
	beq	a0,zero,.L35
	call	SharpDestroy
	.align	1
.L35:
	lw	a0,628(s1)
	beq	a0,zero,.L36
	call	kfree
	sw	zero,628(s1)
	.align	1
.L36:
	mv	a0,s1
	call	kfree
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L50:
	ret
	.size	IspDestroy, .-IspDestroy
	.section	.rodata.str1.4
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: \033[40;31mSharpCreate failed\033[0m\n"
	.text
	.align	1
	.globl	IspSetSharpParam
	.type	IspSetSharpParam, @function
IspSetSharpParam:
	sw	a3,572(a0)
	beq	a3,zero,.L58
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	lw	a5,584(a0)
	mv	s1,a0
	bne	a5,zero,.L55
	addi	a5,a0,384
	lw	a4,116(a5)
	sw	a2,-40(s0)
	sw	a4,-24(s0)
	lw	a4,108(a5)
	lw	a5,112(a5)
	sw	a1,-36(s0)
	sw	a5,-28(s0)
	lw	a5,8(a0)
	addi	a0,s0,-32
	sw	a4,-32(s0)
	sw	a5,-20(s0)
	call	SharpCreate
	sw	a0,584(s1)
	lw	a1,-36(s0)
	lw	a2,-40(s0)
	bne	a0,zero,.L56
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L57
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+268)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC6)
	lw	a1,24(a5)
	li	a4,333
	addi	a3,a3,%lo(.LANCHOR0+268)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC6)
	call	printk
	.align	1
.L57:
	li	a0,-1
	.align	1
.L53:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L56:
	addi	a5,s1,72
	sw	a5,1292(a0)
	.align	1
.L55:
	lw	a0,584(s1)
	call	SharpSetParam
	j	.L53
	.align	1
.L58:
	li	a0,0
	ret
	.size	IspSetSharpParam, .-IspSetSharpParam
	.section	.rodata.str1.4
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: \033[40;31mGDC Create failed\033[0m\n"
	.align	2
.LC8:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC9:
	.string	"birdsImg_width&h = %d, %d; eWarpMode = %d"
	.align	2
.LC10:
	.string	"\n"
	.text
	.align	1
	.globl	IspSetGdcParam
	.type	IspSetGdcParam, @function
IspSetGdcParam:
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s1,84(sp)
	sw	s2,80(sp)
	sw	s4,72(sp)
	sw	ra,92(sp)
	sw	s3,76(sp)
	addi	s0,sp,96
	lw	a5,580(a0)
	mv	s1,a0
	mv	s2,a2
	lui	s4,%hi(CDC_GLOBAL_LOG_LEVEL)
	bne	a5,zero,.L64
	addi	a5,a0,384
	lw	a4,116(a5)
	sw	a1,-84(s0)
	sw	a4,-48(s0)
	lw	a4,108(a5)
	sw	a4,-56(s0)
	lw	a4,112(a5)
	sw	a4,-52(s0)
	lw	a4,8(a0)
	sw	a4,-44(s0)
	lw	a4,120(a5)
	lw	a5,124(a5)
	sw	a4,-80(s0)
	sw	a5,-76(s0)
	lw	a5,512(a0)
	sw	a5,-72(s0)
	lw	a5,516(a0)
	sw	a5,-68(s0)
	lw	a5,520(a0)
	addi	a0,s0,-80
	sw	a5,-64(s0)
	lw	a5,0(a1)
	sw	a5,-60(s0)
	lw	a5,88(a1)
	sw	a5,-40(s0)
	lw	a5,92(a1)
	sw	a5,-36(s0)
	call	GdcCreate
	sw	a0,580(s1)
	lw	a1,-84(s0)
	bne	a0,zero,.L65
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,6
	bgtu	a4,a5,.L66
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+288)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC7)
	lw	a1,24(a5)
	li	a4,369
	addi	a3,a3,%lo(.LANCHOR0+288)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L66:
	li	a0,-1
	.align	1
.L63:
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	addi	sp,sp,96
	jr	ra
	.align	1
.L65:
	addi	a5,s1,72
	sw	a5,996(a0)
	.align	1
.L64:
	sw	zero,568(s1)
	sw	zero,576(s1)
	lw	a5,4(s2)
	bnec	a5,7,.L68
	lw	a5,12(a1)
	slli	a5,a5,3
	sw	a5,204(s2)
	lw	a5,16(a1)
	slli	a5,a5,3
	sw	a5,208(s2)
	.align	1
.L68:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,2
	bgtu	a4,a5,.L69
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+288)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	li	a4,384
	addi	a3,a3,%lo(.LANCHOR0+288)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC8)
	call	printk
	lw	a3,4(s2)
	lw	a2,208(s2)
	lw	a1,204(s2)
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L69:
	lw	a0,580(s1)
	mv	a1,s2
	call	GdcSetupParam
	bne	a0,zero,.L63
	lbu	a5,0(s2)
	bnec	a5,1,.L63
	sw	a5,568(s1)
	sw	a5,576(s1)
	j	.L63
	.size	IspSetGdcParam, .-IspSetGdcParam
	.section	.rodata.str1.4
	.align	2
.LC11:
	.string	"%s: %s <%s:%u>: \033[40;31mCdcGetCsiOnlineInfo error: %d\033[0m\n"
	.align	2
.LC12:
	.string	"ret = %d, diff = %d, curCnt = %d, preCnt = %d"
	.text
	.align	1
	.globl	IspCheckOnlineStatus
	.type	IspCheckOnlineStatus, @function
IspCheckOnlineStatus:
	addi	sp,sp,-80
	sw	ra,76(sp)
	sw	s0,72(sp)
	sw	s1,68(sp)
	addi	s0,sp,80
	sw	s3,60(sp)
	sw	s2,64(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	mv	s3,a0
	li	a2,40
	li	a1,0
	addi	a0,s0,-72
	call	memset
	lw	a5,492(s3)
	lw	a0,496(s3)
	lw	a5,112(a5)
	addi	a1,s0,-72
	jalr	a5
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	mv	s1,a0
	beq	a0,zero,.L72
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L76
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	mv	a5,a0
	lui	a3,%hi(.LANCHOR0+304)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC11)
	lw	a1,24(a1)
	li	a4,411
	addi	a3,a3,%lo(.LANCHOR0+304)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC11)
	call	printk
	.align	1
.L76:
	li	s1,-1
	j	.L71
	.align	1
.L72:
	lw	s5,528(s3)
	lw	s4,-64(s0)
	sub	s2,s4,s5
	bge	s2,zero,.L74
	addi	s2,s2,256
	.align	1
.L74:
	lw	a4,532(s3)
	bnec	a4,2,.L75
	sltiu	s1,s2,2
	.align	1
.L75:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	bgtu	a4,a5,.L71
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+304)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	li	a4,459
	addi	a3,a3,%lo(.LANCHOR0+304)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC8)
	call	printk
	lui	a0,%hi(.LC12)
	addi	a0,a0,%lo(.LC12)
	mv	a4,s5
	mv	a3,s4
	mv	a2,s2
	mv	a1,s1
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L71:
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	mv	a0,s1
	lw	s1,68(sp)
	addi	sp,sp,80
	jr	ra
	.size	IspCheckOnlineStatus, .-IspCheckOnlineStatus
	.section	.rodata.str1.4
	.align	2
.LC13:
	.string	"%s: %s <%s:%u>: \033[40;31minput arg invalid\033[0m\n"
	.align	2
.LC14:
	.string	"(%u-%u)max(%u-%u) min(%u-%u)"
	.align	2
.LC15:
	.string	"%s: %s <%s:%u>: \033[40;31merror case, sensor_id = %d, bk_id = %d, diff_cnt = %d, pre_ve_cnt = %d, csi_cnt = %d\033[0m\n"
	.align	2
.LC16:
	.string	"%s: %s <%s:%u>: \033[40;31merror case, sensor_id = %d,  diff_cnt = %d, pre_ve_cnt = %d, csi_cnt = %d\033[0m\n"
	.align	2
.LC17:
	.string	"%s: %s <%s:%u>: \033[40;31merror case, sensor_id = %d,bk_id = %d, pre_ve_cnt = %d, csi_cnt = %d\033[0m\n"
	.text
	.align	1
	.globl	getCsiBkCurInfo
	.type	getCsiBkCurInfo, @function
getCsiBkCurInfo:
	addi	sp,sp,-112
	sw	s0,104(sp)
	sw	ra,108(sp)
	addi	s0,sp,112
	sw	s1,100(sp)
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
	sw	a4,-68(s0)
	sw	a5,-72(s0)
	beq	a0,zero,.L79
	li	a5,1
	mv	s9,a1
	bgtu	a1,a5,.L79
	mv	s11,a2
	bleu	a2,a5,.L80
	.align	1
.L79:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,0
	bgtu	a4,a5,.L78
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+328)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC13)
	lw	a1,24(a5)
	li	a4,479
	addi	a3,a3,%lo(.LANCHOR0+328)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L78:
	lw	ra,108(sp)
	lw	s0,104(sp)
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
	mv	a0,s1
	lw	s1,100(sp)
	addi	sp,sp,112
	jr	ra
	.align	1
.L80:
	mv	t4,a0
	mv	s2,a3
	mv	s5,a0
	beq	a2,zero,.L82
	addi	s5,a0,320
	.align	1
.L82:
	addi	s5,s5,8
	mv	a2,s5
	li	s7,0
	li	s6,0
	li	s3,0
	li	t3,0
	li	s8,0
	li	a5,0
	li	s4,0
	li	a3,0
	li	t5,0
	li	s10,256
	li	a6,7
	.align	1
.L87:
	lw	a4,4(a2)
	bne	a4,s9,.L83
	lw	a0,16(a2)
	beq	a0,zero,.L83
	lw	a4,0(a2)
	bleu	a4,t5,.L84
	mv	s4,a3
	mv	t5,a4
	.align	1
.L84:
	bgeu	a4,s10,.L85
	mv	a5,a3
	mv	s10,a4
	.align	1
.L85:
	lw	a1,528(s2)
	bleu	a4,a1,.L86
	sub	a1,a4,a1
	bgtu	a1,a6,.L86
	addi	s3,s3,1
	beq	s6,zero,.L116
	mv	s7,a4
	.align	1
.L86:
	beq	s8,zero,.L117
	bne	t3,zero,.L83
	mv	t3,a0
	.align	1
.L83:
	addi	a3,a3,1
	addi	a2,a2,40
	bnec	a3,8,.L87
	sub	a4,t5,s10
	lw	s1,628(s2)
	bleu	a4,a3,.L88
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,2
	bgtu	a3,a4,.L89
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	sw	t4,-88(s0)
	sw	t3,-84(s0)
	sw	a5,-76(s0)
	sw	t5,-80(s0)
	lui	a3,%hi(.LANCHOR0+328)
	lw	a1,8(a1)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	li	a4,526
	addi	a3,a3,%lo(.LANCHOR0+328)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC8)
	call	printk
	lw	t5,-80(s0)
	lw	a5,-76(s0)
	lui	a0,%hi(.LC14)
	mv	a6,s10
	mv	a4,t5
	mv	a3,s4
	mv	a2,s11
	mv	a1,s9
	addi	a0,a0,%lo(.LC14)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	lw	t4,-88(s0)
	lw	t3,-84(s0)
	lw	a5,-76(s0)
	.align	1
.L89:
	mv	s4,a5
	mv	a2,s10
	li	a4,0
	li	a1,8
	li	a0,7
	.align	1
.L92:
	lw	a5,4(s5)
	bne	a5,s9,.L90
	lw	a5,16(s5)
	beq	a5,zero,.L90
	lw	a5,0(s5)
	bleu	a5,a2,.L91
	sub	a3,a5,a2
	bgtu	a3,a0,.L91
	mv	s4,a4
	mv	a2,a5
	.align	1
.L91:
	lw	a3,528(s2)
	bgeu	a5,a3,.L90
	sub	a5,a3,a5
	bleu	a5,a1,.L90
	addi	s3,s3,1
	beq	s6,zero,.L118
	mv	s7,s10
	.align	1
.L90:
	addi	a4,a4,1
	addi	s5,s5,40
	bnec	a4,8,.L92
	.align	1
.L88:
	lea.d	s4,s4,s11
	li	a1,40
	mul	a1,s4,a1
	li	a2,40
	mv	a0,s1
	add	a1,t4,a1
	sw	t3,-76(s0)
	call	memcpy
	lw	a5,24(s1)
	beq	s8,zero,.L93
	lw	t3,-76(s0)
	beq	t3,zero,.L93
	bne	s8,a5,.L94
	sw	t3,28(s1)
	.align	1
.L95:
	lw	a5,532(s2)
	bnec	a5,2,.L96
	lw	a4,520(s2)
	beqc	a4,19,.L96
	lw	a4,584(s2)
	beq	a4,zero,.L96
	lw	a2,-68(s0)
	li	a4,143360
	lw	a3,84(a2)
	addi	a4,a4,528
	bne	a3,a4,.L96
	lw	a4,528(s2)
	li	a5,-1
	bne	a4,a5,.L97
	lw	a5,8(s1)
	sw	a5,528(s2)
	.align	1
.L97:
	li	a5,2
	bnec	s3,2,.L98
	.align	1
.L151:
	lw	a5,8(s1)
	beq	a5,s6,.L102
	mv	s7,s6
	.align	1
.L102:
	lw	a5,28(s1)
	sw	s7,8(s1)
	sw	a5,24(s1)
	j	.L78
	.align	1
.L116:
	mv	s6,a4
	j	.L86
	.align	1
.L117:
	mv	s8,a0
	j	.L83
	.align	1
.L118:
	mv	s6,s10
	j	.L90
	.align	1
.L94:
	sw	s8,28(s1)
	j	.L95
	.align	1
.L93:
	sw	a5,28(s1)
	j	.L95
	.align	1
.L98:
	bleu	s3,a5,.L111
	lw	a5,8(s1)
	sw	a5,528(s2)
	.align	1
.L111:
	li	a5,256
	sw	a5,8(s1)
	sw	zero,24(s1)
	j	.L78
	.align	1
.L96:
	lw	a4,548(s2)
	beqc	a4,1,.L78
	bnec	s3,2,.L101
	beqc	a5,2,.L151
	.align	1
.L101:
	lw	a7,528(s2)
	li	a4,-1
	beq	a7,a4,.L78
	li	a4,2
	bleu	s3,a4,.L103
	bnec	a5,2,.L105
	.align	1
.L104:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L107
	lw	a5,8(s1)
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	sw	a5,4(sp)
	sw	a7,0(sp)
	lui	a3,%hi(.LANCHOR0+328)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC15)
	lw	a1,24(a1)
	mv	a7,s3
	mv	a6,s11
	mv	a5,s9
	li	a4,625
	addi	a3,a3,%lo(.LANCHOR0+328)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC15)
	call	printk
	.align	1
.L107:
	lw	a5,564(s2)
	add	a5,a5,s3
	sw	a5,564(s2)
	lw	a5,588(s2)
	addi	a5,a5,1
	sw	a5,588(s2)
	j	.L78
	.align	1
.L103:
	bnec	s3,2,.L106
	.align	1
.L105:
	bnec	a5,1,.L78
	j	.L104
	.align	1
.L106:
	bne	s3,zero,.L78
	lw	a5,8(s1)
	bne	a5,a7,.L108
	lw	a2,-72(s0)
	bne	a2,zero,.L109
	addi	a5,a5,1
	sw	a5,8(s1)
	lw	a5,28(s1)
	sw	a5,24(s1)
	lw	a5,544(s2)
	bnec	a5,1,.L78
	.align	1
.L149:
	sw	zero,544(s2)
	j	.L78
	.align	1
.L109:
	lw	a4,544(s2)
	beqc	a4,1,.L149
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,6
	bgtu	a3,a4,.L111
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	sw	a5,0(sp)
	lui	a3,%hi(.LANCHOR0+328)
	lw	a1,24(a1)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC16)
	mv	a7,a5
	li	a6,0
	mv	a5,s9
	li	a4,648
	addi	a3,a3,%lo(.LANCHOR0+328)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC16)
	call	printk
	j	.L111
	.align	1
.L108:
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,6
	bgtu	a3,a4,.L112
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	sw	a5,0(sp)
	lui	a3,%hi(.LANCHOR0+328)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC17)
	lw	a1,24(a1)
	mv	a6,s11
	mv	a5,s9
	li	a4,657
	addi	a3,a3,%lo(.LANCHOR0+328)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC17)
	call	printk
	.align	1
.L112:
	lw	a5,588(s2)
	lw	a3,528(s2)
	addi	a5,a5,1
	sw	a5,588(s2)
	lw	a4,8(s1)
	bgeu	a3,a4,.L113
	lw	a5,564(s2)
	add	a4,a4,a5
	sub	a4,a4,a3
	sw	a4,564(s2)
	.align	1
.L113:
	lw	a4,8(s1)
	bleu	a3,a4,.L78
	lw	a5,564(s2)
	addi	a5,a5,256
	add	a5,a5,a4
	sub	a5,a5,a3
	sw	a5,564(s2)
	j	.L78
	.size	getCsiBkCurInfo, .-getCsiBkCurInfo
	.section	.rodata.str1.4
	.align	2
.LC18:
	.string	"isp(%p)"
	.align	2
.LC19:
	.string	"%s: %s <%s:%u>: \033[40;31msensor id:%d, bk id:%d, getCsiBkCurInfo error: %d\033[0m\n"
	.align	2
.LC20:
	.string	"%s: %s <%s:%u>: \033[40;31m[s%u-bk%u]error case: ve_addr is null: 0x%x, please debug it\033[0m\n"
	.align	2
.LC21:
	.string	"%s: %s <%s:%u>: this colorFormat can't allocate the correct phyAddress of chroma\n"
	.align	2
.LC22:
	.string	"ve_cur_enc_buf_addr = 0x%x, c0_addr = 0x%lx, ySize = %d"
	.text
	.align	1
	.globl	getVcuOnlineParam
	.type	getVcuOnlineParam, @function
getVcuOnlineParam:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	ra,44(sp)
	sw	s6,16(sp)
	addi	s0,sp,48
	lui	s4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	s6,532(a0)
	mv	a6,a3
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	mv	s5,a4
	li	a4,2
	mv	s1,a0
	mv	s2,a1
	mv	s3,a2
	addi	s6,s6,-1
	bgtu	a3,a4,.L153
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	sw	a5,-40(s0)
	sw	a6,-36(s0)
	lui	a3,%hi(.LANCHOR0+344)
	lw	a1,8(a1)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	li	a4,685
	addi	a3,a3,%lo(.LANCHOR0+344)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC8)
	call	printk
	lui	a0,%hi(.LC18)
	mv	a1,s1
	addi	a0,a0,%lo(.LC18)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	lw	a5,-40(s0)
	lw	a6,-36(s0)
	.align	1
.L153:
	mv	a2,a6
	mv	a0,s5
	mv	a4,s2
	mv	a3,s1
	mv	a1,s3
	sw	a6,-36(s0)
	call	getCsiBkCurInfo
	lw	s5,24(a0)
	lw	a6,-36(s0)
	bne	s5,zero,.L154
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,6
	bleu	a4,a5,.L155
	.align	1
.L182:
	li	a0,-1
	.align	1
.L152:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L155:
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+344)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC19)
	lw	a1,24(a1)
	li	a7,0
	mv	a5,s3
	li	a4,690
	addi	a3,a3,%lo(.LANCHOR0+344)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC19)
	.align	1
.L181:
	call	printk
	j	.L182
	.align	1
.L154:
	sw	s3,0(a0)
	sw	a6,4(a0)
	lw	a4,8(a0)
	lw	a5,640(s1)
	bnec	a5,1,.L157
	lw	a5,4(s2)
	bfoz	a5,a5,2,30
	sub	s5,s5,a5
	.align	1
.L157:
	lbu	a5,67(s1)
	andi	s6,s6,7
	andi	a5,a5,-40
	or	a5,a5,s6
	sb	a5,67(s1)
	bfoz	a5,a6,8,11
	ori	a5,a5,4
	slli	a3,s3,12
	or	a5,a5,a3
	sh	a5,64(s1)
	sb	a4,66(s1)
	lw	a5,548(s1)
	bnec	a5,1,.L158
	sw	zero,548(s1)
	.align	1
.L158:
	andi	a4,a4,255
	sw	a4,528(s1)
	lw	a0,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	bne	s5,zero,.L159
	li	a5,6
	bgtu	a0,a5,.L182
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+344)
	lui	a2,%hi(.LC4)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC20)
	lw	a1,24(a1)
	li	a7,0
	mv	a5,s3
	li	a4,717
	addi	a3,a3,%lo(.LANCHOR0+344)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC20)
	j	.L181
	.align	1
.L159:
	lw	a4,20(s2)
	lw	a5,100(s2)
	slli	a4,a4,4
	beq	a5,zero,.L161
	li	a5,143360
	lw	a3,84(s2)
	addi	a5,a5,529
	bne	a3,a5,.L161
	lw	a5,568(s2)
	lw	a3,116(s2)
	slli	a5,a5,3
	mul	a3,a4,a3
	lw	a6,112(s2)
	addi	a5,a5,15
	andi	a5,a5,-16
	lw	a2,36(s2)
	add	a3,a3,a6
	mul	s3,a5,a4
	add	a3,a3,s5
	sw	a3,552(s1)
	addi	a6,a2,-2
	li	a3,1
	add	a1,s3,s5
	bgtu	a6,a3,.L162
	lw	a2,116(s2)
	li	a0,2
	div	a7,a4,a0
	lw	a6,112(s2)
	li	a4,4
	div	a2,a2,a0
	div	a6,a6,a0
	mul	a2,a2,a7
	div	a5,s3,a4
	add	a2,a2,a6
	add	a2,a2,a1
	sw	a2,556(s1)
	lw	a3,116(s2)
	lw	a2,112(s2)
	div	a3,a3,a0
	div	a0,a2,a0
	mul	a3,a3,a7
	add	a3,a3,a0
	.align	1
.L184:
	add	a5,a3,a5
	add	a5,a5,a1
	.align	1
.L179:
	sw	a5,560(s1)
	j	.L163
	.align	1
.L162:
	bgtu	a2,a3,.L164
	lw	a5,116(s2)
	li	a3,2
	div	a5,a5,a3
	mul	a4,a5,a4
	lw	a5,112(s2)
	.align	1
.L183:
	add	a5,a5,a4
	add	a5,a5,a1
	.align	1
.L180:
	sw	a5,556(s1)
	j	.L179
	.align	1
.L164:
	addi	a6,a2,-6
	bgtu	a6,a3,.L165
	li	a0,2
	div	a3,a4,a0
	lw	a6,112(s2)
	lw	a2,116(s2)
	mul	a5,a5,a4
	div	a6,a6,a0
	mul	a2,a3,a2
	div	a5,a5,a0
	add	a2,a2,a6
	add	a2,a2,a1
	sw	a2,556(s1)
	lw	a2,116(s2)
	mul	a3,a3,a2
	lw	a2,112(s2)
	div	a2,a2,a0
	add	a3,a3,a2
	j	.L184
	.align	1
.L165:
	addi	a2,a2,-4
	bgtu	a2,a3,.L166
	lw	a5,116(s2)
	mul	a5,a4,a5
	lw	a4,112(s2)
	j	.L183
	.align	1
.L166:
	li	a5,5
	bgtu	a0,a5,.L163
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+344)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC21)
	lw	a1,20(a5)
	li	a4,748
	addi	a3,a3,%lo(.LANCHOR0+344)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC21)
	call	printk
	.align	1
.L163:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,2
	bgtu	a4,a5,.L170
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+344)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	li	a4,766
	addi	a3,a3,%lo(.LANCHOR0+344)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC8)
	call	printk
	lw	a2,556(s1)
	lui	a0,%hi(.LC22)
	addi	a0,a0,%lo(.LC22)
	mv	a3,s3
	mv	a1,s5
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L170:
	lbu	a5,88(s1)
	li	a0,0
	ori	a5,a5,-64
	sb	a5,88(s1)
	j	.L152
	.align	1
.L161:
	lw	s3,8(s2)
	sw	s5,552(s1)
	slli	s3,s3,3
	addi	s3,s3,15
	andi	s3,s3,-16
	mul	s3,s3,a4
	li	a3,1
	add	a4,s3,s5
	sw	a4,556(s1)
	lw	a5,36(s2)
	addi	a2,a5,-6
	bgtu	a2,a3,.L167
	li	a5,2
	.align	1
.L178:
	div	a5,s3,a5
	add	a5,a5,a4
	sw	a5,560(s1)
	.align	1
.L168:
	lbu	a5,564(s2)
	beq	a5,zero,.L163
	lw	a5,560(s2)
	j	.L180
	.align	1
.L167:
	addi	a5,a5,-2
	bgtu	a5,a3,.L169
	li	a5,4
	j	.L178
	.align	1
.L169:
	sw	a4,560(s1)
	j	.L168
	.size	getVcuOnlineParam, .-getVcuOnlineParam
	.section	.rodata.str1.4
	.align	2
.LC23:
	.string	"ve bk_id %d , cnt is %d , ve_addr is : 0x%x"
	.text
	.align	1
	.globl	getVcuOnlineParamImageStitching
	.type	getVcuOnlineParamImageStitching, @function
getVcuOnlineParamImageStitching:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	addi	s0,sp,48
	sw	ra,44(sp)
	sw	s1,36(sp)
	lui	s7,%hi(CDC_GLOBAL_LOG_LEVEL)
	mv	s3,a4
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s7)
	li	a5,2
	mv	s2,a0
	mv	s4,a1
	mv	s5,a2
	mv	s6,a3
	bgtu	a4,a5,.L186
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	li	a4,787
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC8)
	call	printk
	lui	a0,%hi(.LC18)
	addi	a0,a0,%lo(.LC18)
	mv	a1,s2
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L186:
	lw	a5,636(s2)
	bnec	a5,1,.L187
	bne	s6,zero,.L188
	lw	s1,0(s3)
	.align	1
.L189:
	lw	s3,16(s3)
	.align	1
.L196:
	lbu	a5,67(s2)
	bfoz	a4,s6,8,11
	andi	a5,a5,-40
	ori	a5,a5,2
	ori	a4,a4,4
	sb	a5,67(s2)
	slli	a5,s5,12
	or	a4,a4,a5
	sh	a4,64(s2)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s7)
	li	a5,2
	sb	s1,66(s2)
	bgtu	a4,a5,.L197
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	li	a4,813
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC8)
	call	printk
	lui	a0,%hi(.LC23)
	addi	a0,a0,%lo(.LC23)
	mv	a3,s3
	mv	a2,s1
	mv	a1,s6
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L197:
	andi	s1,s1,255
	sw	s1,528(s2)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s7)
	bne	s3,zero,.L198
	li	a5,6
	li	s1,-1
	bgtu	a4,a5,.L185
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC20)
	lw	a1,24(a1)
	li	a7,0
	mv	a6,s6
	mv	a5,s5
	li	a4,817
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC20)
	call	printk
	.align	1
.L185:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	mv	a0,s1
	lw	s1,36(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L187:
	bne	a5,zero,.L190
	bne	s6,zero,.L188
	lw	a5,528(s2)
	lw	a4,4(s3)
	bne	a5,a4,.L191
	addi	a5,a5,2
	sw	a5,4(s3)
	.align	1
.L192:
	lw	s1,4(s3)
	j	.L189
	.align	1
.L191:
	li	a3,-1
	bne	a5,a3,.L193
	addi	a4,a4,2
	sw	a4,4(s3)
	j	.L192
	.align	1
.L193:
	lw	a5,548(s2)
	bnec	a5,1,.L192
	addi	a4,a4,2
	sw	a4,4(s3)
	sw	zero,548(s2)
	j	.L192
	.align	1
.L190:
	bnec	s6,1,.L194
	.align	1
.L207:
	lw	s1,8(s3)
	.align	1
.L195:
	lw	s3,24(s3)
	j	.L196
	.align	1
.L194:
	li	s1,0
	beq	s6,zero,.L189
	j	.L195
	.align	1
.L198:
	lw	a5,8(s4)
	lw	s1,4(s4)
	lw	a3,636(s2)
	slli	a5,a5,3
	bnec	a3,1,.L200
	li	a3,80
	mul	s1,s1,a3
	srli	a5,a5,1
	addi	s1,s1,511
	andi	s1,s1,-512
	mul	s1,s1,a5
	addi	a5,a5,63
	andi	a5,a5,-64
	srli	s1,s1,3
	add	s1,s1,a5
	slli	s1,s1,1
	addi	s1,s1,1023
	andi	s1,s1,-1024
	.align	1
.L201:
	add	a3,s1,s3
	sw	s3,552(s2)
	sw	a3,556(s2)
	lw	a5,36(s4)
	li	a2,1
	addi	a1,a5,-6
	bgtu	a1,a2,.L202
	li	a5,2
	.align	1
.L217:
	div	a5,s1,a5
	add	a5,a5,a3
	sw	a5,560(s2)
	.align	1
.L203:
	lbu	a5,564(s4)
	beq	a5,zero,.L205
	lw	a5,560(s4)
	sw	a5,556(s2)
	sw	a5,560(s2)
	.align	1
.L205:
	li	a5,2
	bgtu	a4,a5,.L206
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	li	a4,844
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC8)
	call	printk
	lw	a2,556(s2)
	lui	a0,%hi(.LC22)
	addi	a0,a0,%lo(.LC22)
	mv	a3,s1
	mv	a1,s3
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L206:
	lbu	a5,88(s2)
	li	s1,0
	ori	a5,a5,-64
	sb	a5,88(s2)
	j	.L185
	.align	1
.L200:
	lw	s1,20(s4)
	addi	a5,a5,15
	slli	s1,s1,4
	andi	a5,a5,-16
	mul	s1,s1,a5
	j	.L201
	.align	1
.L202:
	addi	a5,a5,-2
	bgtu	a5,a2,.L204
	li	a5,4
	j	.L217
	.align	1
.L204:
	sw	a3,560(s2)
	j	.L203
	.align	1
.L188:
	li	s1,0
	bnec	s6,1,.L195
	j	.L207
	.size	getVcuOnlineParamImageStitching, .-getVcuOnlineParamImageStitching
	.align	1
	.globl	SetIspBaseAddress
	.type	SetIspBaseAddress, @function
SetIspBaseAddress:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	sw	a1,8(a0)
	lw	s0,12(sp)
	addi	sp,sp,16
	jr	ra
	.size	SetIspBaseAddress, .-SetIspBaseAddress
	.section	.rodata.str1.4
	.align	2
.LC24:
	.string	"%s: %s <%s:%u>: \033[40;31merror scaler: %dx%d->%dx%d\033[0m\n"
	.align	2
.LC25:
	.string	"%s: %s <%s:%u>: \033[40;31mError scaler: %dx%d->%dx%d\033[0m\n"
	.align	2
.LC26:
	.string	"%s: %s <%s:%u>: \033[40;31mError scaler: lbc color format support zoom in(1x-2x) only, w(%u->%u)-h(%u->%u)\033[0m\n"
	.text
	.align	1
	.globl	IspJudgeScalerEn
	.type	IspJudgeScalerEn, @function
IspJudgeScalerEn:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	lw	a5,100(a1)
	lw	a4,512(a0)
	lw	a3,516(a0)
	beq	a5,zero,.L221
	lw	a5,120(a1)
	lw	a6,124(a1)
	.align	1
.L222:
	lw	a2,0(a1)
	andi	a2,a2,-3
	bnec	a2,1,.L223
	mv	a2,a4
	mv	a4,a3
	mv	a3,a2
	.align	1
.L223:
	bne	a4,a5,.L224
	li	s1,0
	bne	a3,a6,.L226
	.align	1
.L220:
	lw	ra,28(sp)
	lw	s0,24(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L221:
	lw	a5,504(a0)
	lw	a6,508(a0)
	j	.L222
	.align	1
.L224:
	bltu	a4,a5,.L227
	.align	1
.L226:
	bgeu	a3,a6,.L228
	.align	1
.L227:
	srli	a2,a5,2
	bgtu	a2,a4,.L229
	srli	a2,a6,2
	bleu	a2,a3,.L235
	.align	1
.L229:
	lui	a2,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a1,%lo(CDC_GLOBAL_LOG_LEVEL)(a2)
	li	a2,6
	li	s1,-1
	bgtu	a1,a2,.L220
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	sw	a3,0(sp)
	lui	a2,%hi(.LC4)
	lui	a3,%hi(.LANCHOR0+396)
	lui	a0,%hi(.LC24)
	lw	a1,24(a1)
	mv	a7,a4
	addi	a3,a3,%lo(.LANCHOR0+396)
	li	a4,1534
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC24)
	.align	1
.L247:
	call	printk
	j	.L220
	.align	1
.L228:
	slli	a2,a5,1
	bltu	a2,a4,.L231
	slli	a2,a6,1
	bgeu	a2,a3,.L237
	.align	1
.L231:
	slli	a2,a5,3
	bltu	a2,a4,.L232
	slli	a2,a6,3
	bgeu	a2,a3,.L238
	.align	1
.L232:
	lui	a2,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a1,%lo(CDC_GLOBAL_LOG_LEVEL)(a2)
	li	a2,6
	li	s1,-1
	bgtu	a1,a2,.L220
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	sw	a3,0(sp)
	lui	a2,%hi(.LC4)
	lui	a3,%hi(.LANCHOR0+396)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC25)
	mv	a7,a4
	lw	a1,24(a1)
	li	a4,1555
	addi	a3,a3,%lo(.LANCHOR0+396)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC25)
	j	.L247
	.align	1
.L235:
	li	s1,1
	li	a0,0
	.align	1
.L246:
	li	a2,0
	j	.L230
	.align	1
.L237:
	li	s1,0
	li	a0,0
	li	a2,1
	.align	1
.L230:
	lw	a1,36(a1)
	bnec	a1,19,.L233
	li	s1,2
	bne	a2,zero,.L220
	lui	a2,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a1,%lo(CDC_GLOBAL_LOG_LEVEL)(a2)
	li	a2,6
	li	s1,-1
	bgtu	a1,a2,.L220
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	sw	a3,0(sp)
	lui	a2,%hi(.LC4)
	lui	a3,%hi(.LANCHOR0+396)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC26)
	mv	a7,a6
	lw	a1,24(a1)
	mv	a6,a4
	addi	a3,a3,%lo(.LANCHOR0+396)
	li	a4,1569
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC26)
	j	.L247
	.align	1
.L238:
	li	s1,0
	li	a0,1
	j	.L246
	.align	1
.L233:
	or	a2,a2,a0
	beq	a2,zero,.L220
	li	s1,3
	j	.L220
	.size	IspJudgeScalerEn, .-IspJudgeScalerEn
	.section	.rodata.str1.4
	.align	2
.LC27:
	.string	"%s: %s <%s:%u>: enable crop and sharp\n"
	.align	2
.LC28:
	.string	"%s: %s <%s:%u>: Sharp and Corp together use, need enable writeback yuv and offline, no lbc input.\n"
	.align	2
.LC29:
	.string	"%s: %s <%s:%u>: Error scaler case, it maybe old encpp channel.\n"
	.text
	.align	1
	.globl	IspIsGssNewChannel
	.type	IspIsGssNewChannel, @function
IspIsGssNewChannel:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,100(a1)
	mv	s1,a0
	bne	a5,zero,.L249
	lw	a5,108(a1)
	bnec	a5,1,.L250
	.align	1
.L249:
	lw	a5,568(s1)
	bne	a5,zero,.L251
	lw	a5,572(s1)
	bne	a5,zero,.L251
	.align	1
.L276:
	li	a0,0
	j	.L248
	.align	1
.L251:
	lw	a5,96(a1)
	li	a4,1
	beqc	a5,1,.L276
	lw	a3,24(a1)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	beq	a3,zero,.L254
	lw	a3,524(s1)
	bne	a3,zero,.L254
	lw	a3,520(s1)
	beqc	a3,19,.L254
	sw	a4,572(s1)
	sw	a4,632(s1)
	sw	zero,568(s1)
	li	a4,3
	bgtu	a5,a4,.L256
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+416)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC27)
	lw	a1,12(a5)
	li	a4,1711
	addi	a3,a3,%lo(.LANCHOR0+416)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC27)
	.align	1
.L275:
	call	printk
	.align	1
.L256:
	sw	zero,568(s1)
	j	.L276
	.align	1
.L254:
	li	a4,5
	sw	zero,568(s1)
	sw	zero,572(s1)
	bgtu	a5,a4,.L256
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+416)
	lui	a2,%hi(.LC4)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC28)
	lw	a1,20(a5)
	li	a4,1717
	addi	a3,a3,%lo(.LANCHOR0+416)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC28)
	j	.L275
	.align	1
.L250:
	li	a0,1
	beqc	a5,2,.L248
	beq	a5,zero,.L258
	bnec	a5,3,.L259
	.align	1
.L258:
	lw	a5,568(s1)
	li	a0,1
	bne	a5,zero,.L248
	lw	a0,572(s1)
	snez	a0,a0
	.align	1
.L248:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L259:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	sw	zero,568(s1)
	li	a5,5
	sw	zero,572(s1)
	bgtu	a4,a5,.L276
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,20(a5)
	lui	a3,%hi(.LANCHOR0+416)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC29)
	li	a4,1738
	addi	a3,a3,%lo(.LANCHOR0+416)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC29)
	call	printk
	j	.L276
	.size	IspIsGssNewChannel, .-IspIsGssNewChannel
	.globl	__ltsf2
	.section	.srodata.cst4
	.align	2
.LC30:
	.word	1132462080
	.text
	.align	1
	.globl	IspCheckWeightRound
	.type	IspCheckWeightRound, @function
IspCheckWeightRound:
	addi	sp,sp,-96
	sw	s0,88(sp)
	addi	s0,sp,96
	sw	s1,84(sp)
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s4,72(sp)
	sw	s6,64(sp)
	sw	s7,60(sp)
	sw	s8,56(sp)
	sw	s9,52(sp)
	sw	s10,48(sp)
	sw	s11,44(sp)
	addi	s4,s0,-80
	sw	ra,92(sp)
	sw	s5,68(sp)
	lui	a5,%hi(.LC30)
	mv	s7,a0
	mv	s6,a1
	mv	s3,s4
	li	s1,0
	li	s9,256
	li	s2,0
	li	s8,0
	li	s10,255
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	sw	zero,-68(s0)
	lw	s11,%lo(.LC30)(a5)
	.align	1
.L278:
	blt	s2,s6,.L284
	li	a5,256
	sub	a5,a5,s8
	ble	a5,zero,.L285
	addi	a3,s0,-64
	lea.w	s1,a3,s1
	lw	a4,-16(s1)
	add	a5,a4,a5
	sw	a5,-16(s1)
	.align	1
.L285:
	li	s1,0
	.align	1
.L286:
	blt	s1,s6,.L287
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	lw	s5,68(sp)
	lw	s6,64(sp)
	lw	s7,60(sp)
	lw	s8,56(sp)
	lw	s9,52(sp)
	lw	s10,48(sp)
	lw	s11,44(sp)
	addi	sp,sp,96
	jr	ra
	.align	1
.L284:
	lea.w	a5,s7,s2
	mv	a1,s11
	lw	a0,0(a5)
	call	__mulsf3
	sw	a0,-84(s0)
	call	__fixsfsi
	lw	a5,-84(s0)
	mv	s5,a0
	mv	a1,zero
	mv	a0,a5
	call	__ltsf2
	bge	a0,zero,.L279
	addi	s5,s5,-1
	.align	1
.L279:
	bgt	s5,s10,.L281
	sw	s5,0(s3)
	.align	1
.L282:
	lw	a5,0(s3)
	bge	a5,s9,.L283
	mv	s1,s2
	mv	s9,a5
	.align	1
.L283:
	add	s8,s8,a5
	addi	s2,s2,1
	addi	s3,s3,4
	j	.L278
	.align	1
.L281:
	sw	s10,0(s3)
	j	.L282
	.align	1
.L287:
	lw	a0,0(s4)
	lea.w	s2,s7,s1
	call	__floatsisf
	addi	s1,s1,1
	addi	s4,s4,4
	sw	a0,0(s2)
	j	.L286
	.size	IspCheckWeightRound, .-IspCheckWeightRound
	.globl	__extendsfdf2
	.section	.rodata.str1.4
	.align	2
.LC34:
	.string	"isHorFlag: %d, ratio:%3.2f"
	.align	2
.LC36:
	.string	"%s: %s <%s:%u>: \033[40;31mj is not equal winLength(%d)\033[0m\n"
	.globl	__addsf3
	.globl	__gtsf2
	.globl	__nesf2
	.globl	__eqsf2
	.align	2
.LC38:
	.string	"hor: %08x, %08x"
	.align	2
.LC39:
	.string	"ver: %08x"
	.section	.srodata.cst4
	.align	2
.LC31:
	.word	1098907648
	.align	2
.LC32:
	.word	1107296256
	.align	2
.LC33:
	.word	1065353216
	.align	2
.LC35:
	.word	1073741824
	.align	2
.LC37:
	.word	1078530010
	.text
	.align	1
	.globl	IspCalDnsFilterPara
	.type	IspCalDnsFilterPara, @function
IspCalDnsFilterPara:
	addi	sp,sp,-176
	sw	s0,168(sp)
	sw	s1,164(sp)
	addi	s0,sp,176
	sw	s3,156(sp)
	sw	ra,172(sp)
	sw	s2,160(sp)
	sw	s4,152(sp)
	sw	s5,148(sp)
	sw	s6,144(sp)
	sw	s7,140(sp)
	sw	s8,136(sp)
	sw	s9,132(sp)
	sw	s10,128(sp)
	sw	s11,124(sp)
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	sw	a1,-144(s0)
	sw	a2,-148(s0)
	sw	a3,-124(s0)
	sw	zero,-112(s0)
	sw	zero,-108(s0)
	sw	zero,-104(s0)
	sw	zero,-100(s0)
	sw	zero,-96(s0)
	sw	zero,-92(s0)
	sw	zero,-88(s0)
	sw	zero,-84(s0)
	mv	s1,a0
	bgtu	a4,a5,.L291
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+436)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	li	a4,1782
	addi	a3,a3,%lo(.LANCHOR0+436)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC8)
	call	printk
	lw	a0,-144(s0)
	call	__extendsfdf2
	mv	a2,a0
	mv	a3,a1
	lui	a0,%hi(.LC34)
	lw	a1,-124(s0)
	addi	a0,a0,%lo(.LC34)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L291:
	lw	a3,-124(s0)
	bne	a3,zero,.L314
	lui	a5,%hi(.LC32)
	li	a2,32
	li	s2,2
	lw	a3,%lo(.LC32)(a5)
	sw	a2,-128(s0)
	sw	a3,-132(s0)
	.align	1
.L292:
	srai	s5,s2,1
	addi	a0,s5,-1
	call	__floatsisf
	addi	a3,s0,-64
	lui	a4,%hi(.LC33)
	lea.w	a3,a3,s5
	lw	a2,%lo(.LC33)(a4)
	sw	a0,-96(s0)
	sw	a2,-32(a3)
	addi	a5,s5,1
	mv	s4,a4
	bnec	s5,2,.L293
	addi	a2,s0,-64
	lea.w	a5,a2,a5
	lui	a4,%hi(.LC35)
	lw	a4,%lo(.LC35)(a4)
	sw	a4,-32(a5)
	li	a5,4
	.align	1
.L293:
	beq	s2,a5,.L294
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L294
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+436)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC36)
	lw	a1,24(a1)
	mv	a5,s2
	li	a4,1796
	addi	a3,a3,%lo(.LANCHOR0+436)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC36)
	call	printk
	.align	1
.L294:
	slli	a3,s2,2
	lui	a5,%hi(.LC37)
	lw	a2,%lo(.LC33)(s4)
	sw	a3,-164(s0)
	lw	a3,%lo(.LC37)(a5)
	lui	a5,%hi(.LANCHOR0+436)
	sw	a2,-152(s0)
	mv	s7,s1
	addi	a2,a5,%lo(.LANCHOR0+436)
	li	s11,0
	sw	a3,-156(s0)
	sw	a2,-160(s0)
	.align	1
.L313:
	mv	a0,s11
	call	__floatsisf
	lw	a1,-132(s0)
	call	__divsf3
	addi	s4,s0,-112
	li	a5,-2147483648
	addi	a3,s0,-96
	mv	a2,zero
	xori	a4,a5,-1
	mv	s9,s4
	li	s8,0
	sw	a0,-136(s0)
	sw	a3,-116(s0)
	sw	a2,-120(s0)
	sw	a4,-168(s0)
	.align	1
.L306:
	lw	a3,-116(s0)
	lw	a1,-136(s0)
	lw	a0,0(a3)
	ble	s5,s8,.L295
	call	__addsf3
	.align	1
.L296:
	mv	a1,a0
	lw	a0,-144(s0)
	call	__mulsf3
	lw	a2,-168(s0)
	mv	s6,a0
	and	s10,a0,a2
	mv	a1,s10
	lw	a0,-148(s0)
	call	__gtsf2
	ble	a0,zero,.L327
	mv	a0,s10
	lw	a1,-148(s0)
	call	__divsf3
	mv	a1,zero
	sw	a0,-140(s0)
	mv	a0,s6
	call	__nesf2
	beq	a0,zero,.L328
	lw	a1,-156(s0)
	mv	a0,s10
	call	__mulsf3
	sw	a0,-172(s0)
	call	sinf
	lw	a1,-172(s0)
	call	__divsf3
	mv	s10,a0
	.align	1
.L299:
	mv	a1,zero
	lw	a0,-140(s0)
	call	__nesf2
	beq	a0,zero,.L329
	lw	a1,-156(s0)
	lw	a0,-140(s0)
	call	__mulsf3
	sw	a0,-140(s0)
	call	sinf
	lw	a1,-140(s0)
	call	__divsf3
	.align	1
.L301:
	mv	a1,s10
	call	__mulsf3
	mv	s10,a0
	.align	1
.L297:
	mv	a1,zero
	mv	a0,s6
	call	__gtsf2
	ble	a0,zero,.L303
	mv	a0,s6
	call	__fixsfsi
	call	__floatsisf
	mv	a1,a0
	mv	a0,s6
	call	__eqsf2
	bne	a0,zero,.L303
	mv	s10,zero
	.align	1
.L303:
	mv	a1,s10
	sw	s10,0(s9)
	lw	a0,-120(s0)
	call	__addsf3
	lw	a3,-116(s0)
	addi	s6,s8,1
	addi	a4,a3,4
	sw	a0,-120(s0)
	sw	a4,-116(s0)
	addi	s9,s9,4
	bne	s2,s6,.L318
	li	s9,0
	.align	1
.L307:
	lw	a0,0(s4)
	lw	a1,-120(s0)
	call	__divsf3
	mv	a5,s9
	sw	a0,0(s4)
	addi	s9,s9,1
	addi	s4,s4,4
	bne	s8,a5,.L307
	mv	a1,s6
	addi	a0,s0,-112
	li	s4,0
	call	IspCheckWeightRound
	.align	1
.L308:
	addi	a4,s0,-112
	add	a5,a4,s4
	addi	a2,s0,-80
	add	s6,a2,s4
	lw	a0,0(a5)
	call	__fixsfsi
	lw	a3,-164(s0)
	addi	s4,s4,4
	sw	a0,0(s6)
	bne	a3,s4,.L308
	lw	a5,-76(s0)
	lw	a3,-80(s0)
	li	a4,65536
	addi	a4,a4,-1
	lw	a2,-124(s0)
	slli	a5,a5,16
	and	a3,a3,a4
	add	a5,a5,a3
	beq	a2,zero,.L309
	sw	a5,0(s1)
	lw	a5,-72(s0)
	and	a5,a5,a4
	lw	a4,-68(s0)
	slli	a4,a4,16
	add	a5,a5,a4
	sw	a5,4(s1)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L311
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lw	a3,-160(s0)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	addi	a2,a2,%lo(.LC4)
	li	a4,1821
	addi	a0,a0,%lo(.LC8)
	call	printk
	lui	a0,%hi(.LC38)
	lw	a2,4(s1)
	lw	a1,0(s1)
	addi	a0,a0,%lo(.LC38)
	call	PRINTK_FLOAT
	.align	1
.L331:
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L311:
	lw	a4,-128(s0)
	addi	s11,s11,1
	addi	s1,s1,8
	addi	s7,s7,4
	bne	a4,s11,.L313
	lw	ra,172(sp)
	lw	s0,168(sp)
	lw	s1,164(sp)
	lw	s2,160(sp)
	lw	s3,156(sp)
	lw	s4,152(sp)
	lw	s5,148(sp)
	lw	s6,144(sp)
	lw	s7,140(sp)
	lw	s8,136(sp)
	lw	s9,132(sp)
	lw	s10,128(sp)
	lw	s11,124(sp)
	addi	sp,sp,176
	jr	ra
	.align	1
.L314:
	lui	a5,%hi(.LC31)
	li	a2,16
	lw	a3,%lo(.LC31)(a5)
	li	s2,4
	sw	a3,-132(s0)
	sw	a2,-128(s0)
	j	.L292
	.align	1
.L318:
	mv	s8,s6
	j	.L306
	.align	1
.L295:
	call	__subsf3
	j	.L296
	.align	1
.L328:
	lw	s10,-152(s0)
	j	.L299
	.align	1
.L329:
	lw	a0,-152(s0)
	j	.L301
	.align	1
.L327:
	mv	s10,zero
	j	.L297
	.align	1
.L309:
	sw	a5,0(s7)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L311
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lw	a3,-160(s0)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	li	a4,1824
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC8)
	call	printk
	lw	a1,0(s7)
	lui	a0,%hi(.LC39)
	addi	a0,a0,%lo(.LC39)
	call	PRINTK_FLOAT
	j	.L331
	.size	IspCalDnsFilterPara, .-IspCalDnsFilterPara
	.section	.srodata.cst4
	.align	2
.LC40:
	.word	1073741824
	.align	2
.LC41:
	.word	1065353216
	.align	2
.LC42:
	.word	1077936128
	.align	2
.LC43:
	.word	1166016512
	.text
	.align	1
	.globl	IspScalerCalVerFilter
	.type	IspScalerCalVerFilter, @function
IspScalerCalVerFilter:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	sw	s2,16(sp)
	sw	s3,12(sp)
	mv	s3,a0
	mv	a0,a1
	call	__floatunsisf
	lui	a5,%hi(.LC43)
	mv	a1,a0
	lw	a0,%lo(.LC43)(a5)
	call	__divsf3
	lui	a5,%hi(.LC41)
	lw	s2,%lo(.LC41)(a5)
	mv	a1,s2
	mv	s1,a0
	call	__gesf2
	blt	a0,zero,.L337
	lui	a5,%hi(.LC42)
	mv	s1,s2
	lw	a2,%lo(.LC42)(a5)
	.align	1
.L333:
	mv	a1,s1
	mv	a0,s3
	li	a3,0
	call	IspCalDnsFilterPara
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L337:
	lui	a5,%hi(.LC40)
	lw	a2,%lo(.LC40)(a5)
	j	.L333
	.size	IspScalerCalVerFilter, .-IspScalerCalVerFilter
	.section	.srodata.cst4
	.align	2
.LC44:
	.word	1073741824
	.align	2
.LC45:
	.word	1065353216
	.align	2
.LC46:
	.word	1077936128
	.align	2
.LC47:
	.word	1166016512
	.text
	.align	1
	.globl	IspScalerCalHorFilter
	.type	IspScalerCalHorFilter, @function
IspScalerCalHorFilter:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	sw	s2,16(sp)
	sw	s3,12(sp)
	mv	s3,a0
	mv	a0,a1
	call	__floatunsisf
	lui	a5,%hi(.LC47)
	mv	a1,a0
	lw	a0,%lo(.LC47)(a5)
	call	__divsf3
	lui	a5,%hi(.LC45)
	lw	s2,%lo(.LC45)(a5)
	mv	a1,s2
	mv	s1,a0
	call	__gesf2
	blt	a0,zero,.L344
	lui	a5,%hi(.LC46)
	mv	s1,s2
	lw	a2,%lo(.LC46)(a5)
	.align	1
.L340:
	mv	a1,s1
	mv	a0,s3
	li	a3,1
	call	IspCalDnsFilterPara
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L344:
	lui	a5,%hi(.LC44)
	lw	a2,%lo(.LC44)(a5)
	j	.L340
	.size	IspScalerCalHorFilter, .-IspScalerCalHorFilter
	.align	1
	.globl	UpdateScalerInfo
	.type	UpdateScalerInfo, @function
UpdateScalerInfo:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	lw	a5,0(a1)
	lw	a6,4(a1)
	andi	a5,a5,-3
	lw	a0,8(a1)
	li	t6,0
	li	t5,0
	li	t1,0
	li	a3,0
	li	s2,0
	bnec	a5,1,.L351
	mv	a4,a6
	mv	a5,a0
	li	a7,1
	.align	1
.L347:
	lw	t3,12(a1)
	lw	t4,16(a1)
	bne	t3,a5,.L348
	bne	a4,t4,.L348
	beq	a7,zero,.L349
	.align	1
.L348:
	andi	a0,a0,2047
	bfoz	a6,a6,16,26
	lw	a3,68(a1)
	or	t6,a6,a0
	lw	a0,64(a1)
	slli	a1,a3,26
	bfoz	t1,a0,10,15
	or	t1,t1,a1
	slli	a4,a4,12
	srli	a1,t4,1
	add	a4,a4,a1
	slli	a1,a5,12
	srli	a5,t3,1
	add	a1,a1,a5
	divu	a4,a4,t4
	slli	a7,a3,25
	bfoz	a3,a0,9,15
	or	a3,a3,a7
	li	t5,65536
	li	a7,1
	divu	a1,a1,t3
	bfoz	a4,a4,16,30
	bfoz	a1,a1,14,0
	or	s2,a4,a1
	.align	1
.L349:
	sw	t6,108(a2)
	sw	t5,112(a2)
	sw	t1,116(a2)
	sw	a3,120(a2)
	sw	s2,124(a2)
	beq	a7,zero,.L346
	li	s3,32768
	addi	s3,s3,-1
	and	a1,s2,s3
	bfoz	a1,a1,15,0
	addi	a0,a2,128
	mv	s1,a2
	call	IspScalerCalHorFilter
	srli	a1,s2,16
	and	a1,a1,s3
	addi	a0,s1,256
	call	IspScalerCalVerFilter
	.align	1
.L346:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L351:
	mv	a4,a0
	mv	a5,a6
	li	a7,0
	j	.L347
	.size	UpdateScalerInfo, .-UpdateScalerInfo
	.align	1
	.globl	ThumbRatioToFactor
	.type	ThumbRatioToFactor, @function
ThumbRatioToFactor:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	beqc	a0,8,.L361
	beqc	a0,4,.L362
	beqc	a0,2,.L360
	li	a0,0
	.align	1
.L360:
	lw	s0,12(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L361:
	li	a0,1
	j	.L360
	.align	1
.L362:
	li	a0,3
	j	.L360
	.size	ThumbRatioToFactor, .-ThumbRatioToFactor
	.align	1
	.globl	ThumbFactorToRatio
	.type	ThumbFactorToRatio, @function
ThumbFactorToRatio:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	beqc	a0,3,.L369
	beqc	a0,2,.L368
	beqc	a0,1,.L370
	li	a0,1
	.align	1
.L368:
	lw	s0,12(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L369:
	li	a0,4
	j	.L368
	.align	1
.L370:
	li	a0,8
	j	.L368
	.size	ThumbFactorToRatio, .-ThumbFactorToRatio
	.section	.rodata.str1.4
	.align	2
.LC48:
	.string	"bEnableCorp = %d, isNewChannel = %d, cropW&H = %d, %d"
	.align	2
.LC49:
	.string	"isp: format = %d, lbc2x = %d, lbc2.5x = %d, lbc1.5x = %d"
	.align	2
.LC50:
	.string	"isp: com_ratio: %d, %d, y_stride = %d, yc_stride = %d, w32align = %d"
	.align	2
.LC51:
	.string	"ROI_config[%d],topoff=%d,leftoff=%d,width=%d,height=%d"
	.align	2
.LC52:
	.string	"set nValue=%x"
	.align	2
.LC53:
	.string	"%s: %s <%s:%u>: \033[40;31mIcVersion[0x%x] not support roi output\033[0m\n"
	.align	2
.LC54:
	.string	"lbc_lossy_com_en = %d"
	.align	2
.LC55:
	.string	"pIspinfo->bOverlay = %d, phy = %lx, %lx, %lx"
	.globl	__divdi3
	.align	2
.LC56:
	.string	"calculate gdc lut, costTime = %lld"
	.align	2
.LC57:
	.string	"F%d bIsNewChannel:%d, bEnableGdc:%d, bEnSr:%d, bEnableSharp:%d, bypass_flag:%d"
	.text
	.align	1
	.globl	SetIspRegister
	.type	SetIspRegister, @function
SetIspRegister:
	addi	sp,sp,-112
	sw	s0,104(sp)
	sw	s2,96(sp)
	sw	s10,64(sp)
	sw	s11,60(sp)
	sw	ra,108(sp)
	sw	s1,100(sp)
	sw	s3,92(sp)
	sw	s4,88(sp)
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	sw	s8,72(sp)
	sw	s9,68(sp)
	addi	s0,sp,112
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	lw	s9,8(a0)
	mv	s10,a0
	mv	s11,a1
	bgtu	a4,a5,.L376
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+456)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	li	a4,1948
	addi	a3,a3,%lo(.LANCHOR0+456)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC8)
	call	printk
	lw	a4,124(s11)
	lw	a3,120(s11)
	lw	a2,104(s11)
	lw	a1,100(s11)
	lui	a0,%hi(.LC48)
	addi	a0,a0,%lo(.LC48)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L376:
	lw	a5,100(s11)
	beq	a5,zero,.L377
	lw	a5,104(s11)
	bne	a5,zero,.L377
	lw	a5,120(s11)
	srai	a5,a5,3
	sw	a5,4(s11)
	lw	a5,124(s11)
	srai	a5,a5,3
	sw	a5,8(s11)
	.align	1
.L377:
	lw	a5,16(s9)
	li	a3,-134152192
	sw	a5,16(s9)
	lw	a4,4(s11)
	addi	a3,a3,-1
	bfoz	a5,a4,16,26
	lw	a4,72(s10)
	and	a4,a4,a3
	or	a4,a4,a5
	sw	a4,72(s10)
	lw	a5,8(s11)
	andi	a3,a5,2047
	andi	a5,a4,-2048
	or	a5,a5,a3
	sw	a5,72(s10)
	sw	a5,0(s9)
	li	a3,2
	lw	a5,0(s11)
	lw	a4,4(s11)
	beqc	a5,2,.L378
	bgtu	a5,a3,.L379
	bne	a5,zero,.L380
	.align	1
.L378:
	lw	a5,12(s11)
	beq	a4,a5,.L583
	.align	1
.L384:
	li	a2,1
	.align	1
.L383:
	lw	a5,0(s11)
	li	a3,-3145728
	bfoz	a4,a5,20,21
	lw	a5,88(s10)
	addi	a3,a3,-1
	and	a5,a5,a3
	or	a5,a5,a4
	sw	a5,88(s10)
	lw	a5,12(s11)
	andi	a4,a5,2047
	lw	a5,120(s10)
	andi	a5,a5,-2048
	or	a5,a5,a4
	sw	a5,120(s10)
	lw	a5,104(s11)
	beq	a5,zero,.L386
	lw	a5,516(s10)
	addi	a5,a5,15
	srli	a5,a5,3
	andi	a5,a5,2046
	.align	1
.L387:
	lw	a4,120(s10)
	li	a3,-134152192
	addi	a3,a3,-1
	and	a4,a4,a3
	slli	a5,a5,16
	or	a5,a4,a5
	sw	a5,120(s10)
	lw	a4,80(s11)
	lw	a5,88(s10)
	bne	a4,zero,.L388
	beq	a2,zero,.L388
	li	a4,65536
	or	a5,a5,a4
	sw	a5,88(s10)
	li	a4,135168
	lw	a3,84(s11)
	addi	a4,a4,15
	li	a5,10
	bgtu	a3,a4,.L389
	li	a5,8
	.align	1
.L389:
	lw	a4,64(s11)
	sll	a4,a4,a5
	sh	a4,124(s10)
	lw	a4,68(s11)
	sll	a4,a4,a5
	sh	a4,126(s10)
	lw	a4,124(s10)
	addi	a5,a5,-1
	sw	a4,48(s9)
	lw	a4,64(s11)
	sll	a4,a4,a5
	sh	a4,128(s10)
	lw	a4,68(s11)
	sll	a5,a4,a5
	sh	a5,130(s10)
	lw	a5,128(s10)
	sw	a5,52(s9)
	lw	a5,0(s11)
	lw	a3,4(s11)
	andi	a5,a5,-3
	lw	a4,8(s11)
	bnec	a5,1,.L390
	mv	a5,a4
	mv	a4,a3
	.align	1
.L391:
	lw	a3,12(s11)
	li	a1,135168
	lw	t3,84(s11)
	addi	a2,a1,15
	srli	a0,a3,1
	bleu	t3,a2,.L392
	slli	a5,a5,12
	add	a5,a5,a0
	divu	a5,a5,a3
	lw	a2,136(s10)
	li	a0,32768
	addi	a0,a0,-1
	li	a3,-32768
	and	a2,a2,a3
	slli	a4,a4,12
	addi	a1,a1,272
	and	a5,a5,a0
	or	a2,a2,a5
	sw	a2,136(s10)
	lw	a3,16(s11)
	srli	t3,a3,1
	add	a4,a4,t3
	divu	a4,a4,a3
	li	a3,-2147418112
	addi	a3,a3,-1
	and	a3,a2,a3
	and	a4,a4,a0
	slli	a0,a4,16
	or	a3,a3,a0
	sw	a3,136(s10)
	lw	a2,84(s11)
	bne	a2,a1,.L393
	lw	a2,244(s11)
	li	a1,1
	addi	a2,a2,-1
	bgtu	a2,a1,.L393
	li	a2,-4096
	addi	a2,a2,255
	add	a2,a4,a2
	li	a1,255
	bgtu	a2,a1,.L393
	li	a2,4096
	addi	a2,a2,-256
	mul	a5,a5,a2
	divu	a5,a5,a4
	li	a4,251658240
	or	a5,a5,a4
	li	a4,2147450880
	addi	a4,a4,-1
	and	a5,a5,a4
	li	a4,-2147450880
	and	a3,a4,a3
	or	a5,a5,a3
	sw	a5,136(s10)
	.align	1
.L393:
	lw	a5,136(s10)
	bfoz	a4,a5,14,0
	sw	a4,488(s10)
	sw	a5,56(s9)
	.align	1
.L394:
	li	a4,135168
	lw	a3,84(s11)
	addi	a4,a4,15
	lw	a5,120(s10)
	bgtu	a3,a4,.L395
	.align	1
.L584:
	lw	a1,136(s10)
	li	s1,32768
	addi	s1,s1,-1
	li	a4,-32768
	addi	a4,a4,-1
	and	a1,a1,s1
	and	a5,a5,a4
	bfoz	a1,a1,15,0
	addi	a0,s10,232
	sw	a5,120(s10)
	call	IspScalerCalHorFilter
	lhu	a1,138(s10)
	addi	a0,s10,360
	and	a1,a1,s1
	call	IspScalerCalVerFilter
	.align	1
.L397:
	lw	a5,0(s10)
	beq	a5,zero,.L507
	lw	a5,16(a5)
	beq	a5,zero,.L398
	li	s1,0
	li	s3,256
	.align	1
.L399:
	add	a5,s10,s1
	lw	a2,232(a5)
	lw	a0,0(s10)
	mv	a1,s1
	addi	s1,s1,4
	call	vcuUtil_WriteEncppSramVal
	bne	s1,s3,.L399
	.align	1
.L403:
	lw	a5,24(s11)
	lw	a3,76(s10)
	bne	a5,zero,.L400
	lw	a5,28(s11)
	beq	a5,zero,.L404
	.align	1
.L400:
	lw	a5,88(s10)
	li	a4,524288
	or	a5,a5,a4
	sw	a5,88(s10)
	li	a2,-100663296
	lw	a4,32(s11)
	addi	a2,a2,-1
	bfoz	a4,a4,25,26
	and	a5,a5,a2
	or	a5,a5,a4
	sw	a5,88(s10)
	lw	a2,148(s11)
	lw	a5,12(s11)
	lw	a4,32(s11)
	bnec	a2,1,.L405
	beq	a4,zero,.L406
	bnec	a4,1,.L407
	bfoz	a5,a5,28,0
	.align	1
.L585:
	addi	a5,a5,31
	andi	a5,a5,-32
	srli	a5,a5,4
	andi	a5,a5,2047
	.align	1
.L586:
	andi	a3,a3,-2048
	or	a5,a3,a5
	sw	a5,76(s10)
	lw	a5,128(s11)
	sb	a5,173(s10)
	lw	a5,132(s11)
	sb	a5,172(s10)
	lw	a4,172(s10)
	addi	a5,s9,132
	sw	a4,0(a5)
	.align	1
.L410:
	lw	a5,248(s11)
	bne	a5,zero,.L414
	lw	a5,56(s11)
	sw	a5,112(s9)
	lw	a5,60(s11)
	sw	a5,116(s9)
	.align	1
.L414:
	lw	a5,0(s11)
	li	a3,-3145728
	bfoz	a4,a5,20,21
	lw	a5,88(s10)
	addi	a3,a3,-1
	and	a5,a5,a3
	or	a5,a5,a4
	sw	a5,88(s10)
	lw	a4,36(s11)
	li	a3,19
	bgtu	a4,a3,.L415
	lui	a3,%hi(.L417)
	addi	a3,a3,%lo(.L417)
	lea.w	a4,a3,a4
	lw	a3,0(a4)
	li	a4,134217728
	addi	a4,a4,-1
	and	a5,a5,a4
	jr	a3
	.section	.rodata
	.align	2
	.align	2
.L417:
	.word	.L589
	.word	.L435
	.word	.L434
	.word	.L433
	.word	.L432
	.word	.L431
	.word	.L430
	.word	.L429
	.word	.L428
	.word	.L427
	.word	.L426
	.word	.L425
	.word	.L424
	.word	.L423
	.word	.L422
	.word	.L421
	.word	.L420
	.word	.L419
	.word	.L418
	.word	.L416
	.text
	.align	1
.L379:
	beqc	a5,3,.L380
	sw	zero,0(s11)
	j	.L378
	.align	1
.L380:
	lw	a5,16(s11)
	bne	a4,a5,.L384
	lw	a4,8(s11)
	lw	a5,12(s11)
	.align	1
.L582:
	bne	a4,a5,.L384
	li	a2,0
	j	.L383
	.align	1
.L583:
	lw	a4,8(s11)
	lw	a5,16(s11)
	j	.L582
	.align	1
.L386:
	lw	a5,16(s11)
	andi	a5,a5,2047
	j	.L387
	.align	1
.L390:
	mv	a5,a3
	j	.L391
	.align	1
.L392:
	lw	a2,64(s11)
	slli	a5,a5,8
	slli	a2,a2,4
	sub	a5,a5,a2
	add	a5,a5,a0
	divu	a5,a5,a3
	addi	a2,s10,128
	lw	a3,4(a2)
	slli	a4,a4,8
	andi	a3,a3,-2048
	andi	a5,a5,2047
	or	a3,a3,a5
	sw	a3,4(a2)
	lw	a1,68(s11)
	lw	a0,16(s11)
	slli	a1,a1,4
	sub	a4,a4,a1
	srli	a1,a0,1
	add	a4,a4,a1
	divu	a4,a4,a0
	li	a1,-8384512
	addi	a1,a1,-1
	and	a3,a3,a1
	bfoz	a4,a4,12,22
	or	a4,a3,a4
	sw	a4,4(a2)
	sw	a5,488(s10)
	sw	a4,56(s9)
	j	.L394
	.align	1
.L395:
	lw	a4,488(s10)
	srli	a4,a4,4
	sw	a4,488(s10)
	j	.L584
	.align	1
.L388:
	li	a4,-65536
	addi	a4,a4,-1
	and	a5,a5,a4
	sw	a5,88(s10)
	li	a4,-32768
	lw	a5,120(s10)
	addi	a4,a4,-1
	and	a5,a5,a4
	sw	zero,124(s10)
	sw	zero,128(s10)
	sw	zero,136(s10)
	sw	a5,120(s10)
	j	.L397
	.align	1
.L507:
	li	a5,0
	.align	1
.L398:
	li	a3,256
	.align	1
.L402:
	addi	a4,s9,224
	add	a2,s10,a5
	sw	a5,0(a4)
	lw	a2,232(a2)
	addi	a4,s9,228
	addi	a5,a5,4
	sw	a2,0(a4)
	bne	a5,a3,.L402
	j	.L403
	.align	1
.L407:
	slli	a5,a5,3
	addi	a4,a4,-1
	srl	a5,a5,a4
	j	.L585
	.align	1
.L406:
	bfoz	a5,a5,11,1
	j	.L586
	.align	1
.L405:
	beq	a4,zero,.L411
	slli	a5,a5,4
	bnec	a4,1,.L412
	srli	a5,a5,3
	.align	1
.L587:
	addi	a5,a5,15
	andi	a5,a5,-16
	bfoz	a5,a5,14,4
	.align	1
.L588:
	andi	a3,a3,-2048
	or	a5,a3,a5
	sw	a5,76(s10)
	j	.L410
	.align	1
.L412:
	addi	a4,a4,-1
	srl	a5,a5,a4
	j	.L587
	.align	1
.L411:
	bfoz	a5,a5,11,1
	j	.L588
	.align	1
.L404:
	lhu	a5,90(s10)
	andi	a3,a3,-2048
	andi	a5,a5,-1545
	sw	a3,76(s10)
	sh	a5,90(s10)
	j	.L414
	.align	1
.L432:
	li	a4,268435456
	.align	1
.L597:
	or	a5,a5,a4
	.align	1
.L589:
	sw	a5,88(s10)
	lw	s4,4(s11)
	lw	a5,36(s11)
	slli	s4,s4,3
	addi	s4,s4,31
	andi	s4,s4,-32
	bnec	a5,19,.L508
	lbu	a5,232(s11)
	bnec	a5,1,.L439
	li	a5,4096
	addi	s3,a5,1264
	addi	s1,a5,1168
	mul	s3,s4,s3
	mul	s1,s4,s1
	li	a4,1000
	li	a5,500
	div	s3,s3,a4
	li	s6,658
	li	s5,670
	div	s1,s1,a5
	addi	s3,s3,511
	srai	s3,s3,3
	andi	s3,s3,-64
	addi	s1,s1,511
	srai	s1,s1,3
	andi	s1,s1,-64
	.align	1
.L440:
	sw	s3,236(s11)
	sw	s1,240(s11)
	.align	1
.L438:
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	t3,2
	bgtu	a5,t3,.L444
	lui	s7,%hi(CDC_LOG_LEVEL_NAME)
	lui	a5,%hi(.LANCHOR0+456)
	addi	s7,s7,%lo(CDC_LOG_LEVEL_NAME)
	addi	t1,a5,%lo(.LANCHOR0+456)
	lui	a7,%hi(.LC4)
	li	a5,4096
	lui	a6,%hi(.LC8)
	lw	a1,8(s7)
	addi	a4,a5,-1806
	mv	a3,t1
	addi	a2,a7,%lo(.LC4)
	addi	a0,a6,%lo(.LC8)
	call	printk
	lbu	a4,232(s11)
	lbu	a2,233(s11)
	lbu	a3,234(s11)
	lw	a1,36(s11)
	lui	a0,%hi(.LC49)
	addi	a0,a0,%lo(.LC49)
	call	PRINTK_FLOAT
	lui	s8,%hi(.LC10)
	addi	a0,s8,%lo(.LC10)
	call	printk
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	lui	a2,%hi(.LANCHOR0+456)
	li	t3,2
	lui	a6,%hi(.LC8)
	lui	a7,%hi(.LC4)
	addi	t1,a2,%lo(.LANCHOR0+456)
	li	a5,4096
	bgtu	a4,t3,.L444
	lw	a1,8(s7)
	addi	a4,a5,-1802
	mv	a3,t1
	addi	a2,a7,%lo(.LC4)
	addi	a0,a6,%lo(.LC8)
	call	printk
	lui	a0,%hi(.LC50)
	addi	a0,a0,%lo(.LC50)
	mv	a5,s4
	mv	a4,s1
	mv	a3,s3
	mv	a2,s6
	mv	a1,s5
	call	PRINTK_FLOAT
	addi	a0,s8,%lo(.LC10)
	call	printk
	.align	1
.L444:
	lw	a4,36(s11)
	li	a3,11
	lw	a5,88(s10)
	bgt	a4,a3,.L446
	li	a3,3
	ble	a4,a3,.L448
	lw	a4,40(s11)
	beqc	a4,1,.L448
	.align	1
.L450:
	li	a4,-25165824
	addi	a4,a4,-1
	and	a5,a5,a4
	li	a4,16777216
	.align	1
.L598:
	or	a5,a5,a4
	.align	1
.L590:
	sw	a5,88(s10)
	lw	a3,156(s11)
	li	a5,-4194304
	bfoz	a4,a3,0,22
	lw	a3,88(s10)
	addi	a5,a5,-1
	and	a3,a3,a5
	or	a3,a3,a4
	sw	a3,88(s10)
	lbu	a4,152(s11)
	bfoz	a5,a4,0,18
	li	a4,-262144
	addi	a4,a4,-1
	and	a4,a3,a4
	or	a4,a4,a5
	sw	a4,88(s10)
	lw	a5,160(s11)
	bfoz	a3,a5,11,12
	li	a5,-8192
	addi	a5,a5,2047
	and	a5,a4,a5
	or	a5,a5,a3
	li	a4,-134217728
	sw	a5,88(s10)
	and	a5,a4,a5
	li	a4,-1476395008
	bne	a5,a4,.L453
	li	a5,16
	div	s3,s3,a5
	.align	1
.L591:
	lw	a5,76(s10)
	li	a4,-134152192
	andi	s3,s3,2047
	addi	a4,a4,-1
	and	a5,a5,a4
	slli	s3,s3,16
	or	s3,a5,s3
	sw	s3,76(s10)
	lw	a5,96(s11)
	bnec	a5,1,.L455
	lw	a5,100(s11)
	beq	a5,zero,.L455
	addi	a2,s10,128
	lw	a3,24(a2)
	li	a1,-16384
	and	a3,a3,a1
	ori	a3,a3,64
	sw	a3,24(a2)
	sw	a3,80(s9)
	lw	a5,568(s11)
	lw	a4,124(s11)
	slli	a5,a5,3
	sub	a5,a5,a4
	lw	a4,20(a2)
	bfoz	a5,a5,13,0
	and	a4,a4,a1
	or	a5,a4,a5
	sw	a5,20(a2)
	sw	a5,76(s9)
	.align	1
.L455:
	lw	a5,248(s11)
	bnec	a5,1,.L457
	lw	a1,252(s11)
	lw	a5,36(s10)
	slli	a4,a1,27
	bfoz	a5,a5,26,0
	or	a5,a5,a4
	sw	a5,36(s10)
	li	a4,135168
	lw	a5,84(s11)
	addi	a4,a4,528
	sw	a1,-84(s0)
	lw	s6,8(s10)
	bne	a5,a4,.L458
	lui	a5,%hi(.LANCHOR0+472)
	lui	s8,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a5,%lo(.LANCHOR0+472)
	addi	t4,s6,140
	addi	t3,s11,256
	li	s7,0
	addi	s8,s8,%lo(CDC_LOG_LEVEL_NAME)
	sw	a1,-88(s0)
	.align	1
.L459:
	lw	a1,-84(s0)
	bne	a1,s7,.L462
	.align	1
.L463:
	lw	a5,520(s11)
	sw	a5,112(s6)
	lw	a5,524(s11)
	sw	a5,116(s6)
	j	.L457
	.align	1
.L435:
	li	a4,536870912
	j	.L597
	.align	1
.L431:
	li	a4,805306368
	j	.L597
	.align	1
.L420:
	li	a4,1342177280
	j	.L597
	.align	1
.L419:
	li	a4,1610612736
	j	.L597
	.align	1
.L424:
	li	a4,-2147483648
	j	.L597
	.align	1
.L423:
	li	a4,-1879048192
	j	.L597
	.align	1
.L422:
	li	a4,-1610612736
	j	.L597
	.align	1
.L421:
	li	a4,-1342177280
	j	.L597
	.align	1
.L434:
	li	a4,-1073741824
	j	.L597
	.align	1
.L433:
	li	a4,-805306368
	j	.L597
	.align	1
.L430:
	li	a4,-536870912
	j	.L597
	.align	1
.L429:
	li	a4,-268435456
	j	.L597
	.align	1
.L428:
	li	a4,134217728
	j	.L597
	.align	1
.L427:
	li	a4,402653184
	j	.L597
	.align	1
.L426:
	li	a4,671088640
	j	.L597
	.align	1
.L425:
	li	a4,939524096
	j	.L597
	.align	1
.L418:
	li	a4,1073741824
	j	.L597
	.align	1
.L416:
	li	a4,-1476395008
	j	.L597
	.align	1
.L415:
	bfoz	a5,a5,26,0
	j	.L589
	.align	1
.L439:
	lbu	a5,233(s11)
	bnec	a5,1,.L441
	li	a5,4096
	addi	s3,a5,704
	addi	s1,a5,-496
	mul	s3,s4,s3
	mul	s1,s4,s1
	li	a4,1000
	li	a5,500
	div	s3,s3,a4
	li	s6,450
	li	s5,600
	div	s1,s1,a5
	addi	s3,s3,511
	srai	s3,s3,3
	andi	s3,s3,-64
	addi	s1,s1,511
	srai	s1,s1,3
	andi	s1,s1,-64
	j	.L440
	.align	1
.L441:
	lbu	a5,234(s11)
	bnec	a5,1,.L442
	li	a5,4096
	addi	s3,a5,-576
	addi	s1,a5,-1056
	mul	s3,s4,s3
	mul	s1,s4,s1
	li	a4,1000
	li	a5,500
	div	s3,s3,a4
	li	s6,380
	li	s5,440
	div	s1,s1,a5
	addi	s3,s3,511
	srai	s3,s3,3
	andi	s3,s3,-64
	addi	s1,s1,511
	srai	s1,s1,3
	andi	s1,s1,-64
	j	.L440
	.align	1
.L442:
	li	s1,16
	div	s1,s4,s1
	slli	a5,s4,3
	li	s6,0
	li	s5,0
	lea.h	s1,a5,s1
	addi	s3,s1,511
	slli	s1,s1,1
	addi	s1,s1,511
	srai	s3,s3,3
	srai	s1,s1,3
	andi	s3,s3,-64
	andi	s1,s1,-64
	j	.L440
	.align	1
.L508:
	li	s6,0
	li	s5,0
	li	s1,0
	li	s3,0
	j	.L438
	.align	1
.L446:
	addi	a4,a4,-12
	li	a3,3
	bleu	a4,a3,.L580
	.align	1
.L448:
	li	a4,-25165824
	addi	a4,a4,-1
	and	a5,a5,a4
	j	.L590
	.align	1
.L580:
	lw	a4,40(s11)
	beqc	a4,1,.L448
	beqc	a4,3,.L450
	li	a4,-25165824
	addi	a4,a4,-1
	and	a5,a5,a4
	li	a4,8388608
	j	.L598
	.align	1
.L453:
	lw	s3,20(s11)
	j	.L591
	.align	1
.L462:
	lw	s5,4(t3)
	lw	s4,0(t3)
	lw	s3,8(t3)
	lw	a5,12(t3)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	addi	s5,s5,15
	addi	s4,s4,15
	addi	s3,s3,15
	addi	a5,a5,15
	li	a4,2
	srli	s5,s5,4
	srli	s4,s4,4
	srli	s3,s3,4
	srli	a5,a5,4
	bgtu	a3,a4,.L460
	lui	a1,%hi(.LC4)
	sw	t3,-100(s0)
	sw	t4,-96(s0)
	addi	a2,a1,%lo(.LC4)
	sw	a5,-92(s0)
	lw	a3,-88(s0)
	lw	a1,8(s8)
	lui	a0,%hi(.LC8)
	li	a4,1445
	addi	a0,a0,%lo(.LC8)
	call	printk
	lw	a5,-92(s0)
	lui	a0,%hi(.LC51)
	mv	a4,s3
	mv	a3,s4
	mv	a2,s5
	mv	a1,s7
	addi	a0,a0,%lo(.LC51)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	lw	t3,-100(s0)
	lw	t4,-96(s0)
	lw	a5,-92(s0)
	.align	1
.L460:
	addi	a5,a5,-1
	slli	s5,s5,14
	or	a5,a5,s5
	slli	s4,s4,23
	addi	s3,s3,-1
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	or	s4,a5,s4
	slli	s3,s3,7
	li	a5,2
	or	s3,s4,s3
	bgtu	a4,a5,.L461
	lui	a1,%hi(.LC4)
	sw	t3,-96(s0)
	sw	t4,-92(s0)
	addi	a2,a1,%lo(.LC4)
	lw	a3,-88(s0)
	lw	a1,8(s8)
	lui	a0,%hi(.LC8)
	li	a4,1448
	addi	a0,a0,%lo(.LC8)
	call	printk
	lui	a0,%hi(.LC52)
	mv	a1,s3
	addi	a0,a0,%lo(.LC52)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	lw	t3,-96(s0)
	lw	t4,-92(s0)
	.align	1
.L461:
	sw	s3,0(t4)
	addi	s7,s7,1
	addi	t4,t4,4
	addi	t3,t3,16
	j	.L459
	.align	1
.L458:
	lw	a4,88(s11)
	bne	a4,zero,.L464
	lw	a4,92(s11)
	beq	a4,zero,.L465
	.align	1
.L464:
	addi	a1,s6,224
	li	a5,768
	sw	a5,0(a1)
	lui	a5,%hi(.LANCHOR0+472)
	sw	a1,-96(s0)
	addi	a1,a5,%lo(.LANCHOR0+472)
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	sw	a1,-88(s0)
	addi	s8,s11,256
	addi	a1,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	s7,0
	sw	a1,-92(s0)
	.align	1
.L466:
	lw	a1,-84(s0)
	beq	a1,s7,.L463
	lw	s5,4(s8)
	lw	s4,0(s8)
	lw	s3,8(s8)
	lw	a5,12(s8)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	addi	s5,s5,15
	addi	s4,s4,15
	addi	s3,s3,15
	addi	a5,a5,15
	li	a4,2
	srli	s5,s5,4
	srli	s4,s4,4
	srli	s3,s3,4
	srli	a5,a5,4
	bgtu	a3,a4,.L467
	lui	a1,%hi(.LC4)
	addi	a2,a1,%lo(.LC4)
	lw	a1,-92(s0)
	sw	a5,-100(s0)
	lw	a3,-88(s0)
	lw	a1,8(a1)
	lui	a0,%hi(.LC8)
	li	a4,1467
	addi	a0,a0,%lo(.LC8)
	call	printk
	lw	a5,-100(s0)
	lui	a0,%hi(.LC51)
	mv	a4,s3
	mv	a3,s4
	mv	a2,s5
	mv	a1,s7
	addi	a0,a0,%lo(.LC51)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	lw	a5,-100(s0)
	.align	1
.L467:
	addi	a5,a5,-1
	slli	s5,s5,14
	or	a5,a5,s5
	slli	s4,s4,23
	addi	s3,s3,-1
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	or	s4,a5,s4
	slli	s3,s3,7
	li	a5,2
	or	s3,s4,s3
	bgtu	a4,a5,.L468
	lui	a1,%hi(.LC4)
	addi	a2,a1,%lo(.LC4)
	lw	a1,-92(s0)
	lw	a3,-88(s0)
	lw	a1,8(a1)
	lui	a0,%hi(.LC8)
	li	a4,1470
	addi	a0,a0,%lo(.LC8)
	call	printk
	lui	a0,%hi(.LC52)
	addi	a0,a0,%lo(.LC52)
	mv	a1,s3
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L468:
	lw	a0,0(s10)
	slli	a1,s7,2
	lw	a5,16(a0)
	addi	a1,a1,768
	beq	a5,zero,.L469
	mv	a2,s3
	call	vcuUtil_WriteEncppSramVal
	.align	1
.L470:
	addi	s7,s7,1
	addi	s8,s8,16
	j	.L466
	.align	1
.L469:
	lw	a2,-96(s0)
	addi	a5,s6,228
	sw	a1,0(a2)
	sw	s3,0(a5)
	j	.L470
	.align	1
.L465:
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a4,6
	bgtu	a3,a4,.L457
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+472)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC53)
	lw	a1,24(a1)
	li	a4,1486
	addi	a3,a3,%lo(.LANCHOR0+472)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC53)
	call	printk
	.align	1
.L457:
	lw	a5,76(s10)
	li	a4,-134217728
	sw	a5,4(s9)
	lw	a3,88(s10)
	li	a2,-1476395008
	and	a4,a3,a4
	lw	a5,92(s10)
	bne	a4,a2,.L473
	li	a4,8
	div	s1,s1,a4
	li	a4,-4096
	and	a5,a5,a4
	bfoz	s1,s1,11,0
	or	a5,a5,s1
	.align	1
.L592:
	sw	a5,92(s10)
	.align	1
.L474:
	lbu	a5,152(s11)
	beq	a5,zero,.L477
	lbu	a5,176(s11)
	li	a3,-4128768
	addi	a5,a5,-1
	bfoz	a4,a5,16,21
	lw	a5,92(s10)
	addi	a3,a3,-1
	and	a5,a5,a3
	or	a5,a5,a4
	sw	a5,92(s10)
	li	a3,-12582912
	lw	a4,224(s11)
	addi	a3,a3,-1
	bfoz	a4,a4,22,23
	and	a5,a5,a3
	or	a5,a5,a4
	sw	a5,92(s10)
	lw	a5,228(s11)
	sb	a5,95(s10)
	.align	1
.L477:
	lw	a5,92(s10)
	sw	a5,20(s9)
	lw	a5,248(s11)
	beq	a5,zero,.L478
	lw	a5,252(s11)
	slli	a4,a5,27
	lw	a5,120(s10)
	bfoz	a5,a5,26,0
	or	a5,a5,a4
	sw	a5,120(s10)
	.align	1
.L478:
	lw	a5,120(s10)
	sw	a5,44(s9)
	lw	a4,88(s10)
	li	a5,-134217728
	and	a5,a5,a4
	li	a4,-1476395008
	bne	a5,a4,.L479
	lbu	a5,233(s11)
	beqc	a5,1,.L480
	lbu	a5,234(s11)
	beqc	a5,1,.L480
	lbu	a5,232(s11)
	bnec	a5,1,.L479
	.align	1
.L480:
	lw	a5,88(s10)
	ori	a5,a5,16
	sw	a5,88(s10)
	.align	1
.L479:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L481
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+456)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	addi	a4,a4,-1692
	addi	a3,a3,%lo(.LANCHOR0+456)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC8)
	call	printk
	lw	a1,88(s10)
	lui	a0,%hi(.LC54)
	addi	a0,a0,%lo(.LC54)
	bfoz	a1,a1,4,4
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L481:
	lbu	a5,217(s11)
	beq	a5,zero,.L482
	lw	a4,92(s11)
	lw	a5,88(s10)
	beq	a4,zero,.L483
	ori	a5,a5,32
	.align	1
.L594:
	sw	a5,88(s10)
	.align	1
.L482:
	lw	a5,88(s11)
	bne	a5,zero,.L484
	lw	a5,92(s11)
	beq	a5,zero,.L485
	.align	1
.L484:
	lw	a4,512(s10)
	li	a3,4096
	addi	a4,a4,15
	andi	a4,a4,-16
	lw	a5,88(s10)
	bleu	a4,a3,.L486
	lbu	a4,152(s11)
	beq	a4,zero,.L486
	li	a4,131072
	.align	1
.L595:
	or	a5,a5,a4
	sw	a5,88(s10)
	.align	1
.L485:
	lw	a5,88(s10)
	sw	a5,8(s9)
	lw	a5,44(s11)
	sw	a5,120(s9)
	lw	a5,48(s11)
	sw	a5,124(s9)
	lw	a4,52(s11)
	addi	a5,s9,128
	sw	a4,0(a5)
	lw	a5,148(s11)
	bnec	a5,1,.L487
	lw	a5,136(s11)
	sb	a5,178(s10)
	lw	a5,140(s11)
	sb	a5,177(s10)
	lw	a5,144(s11)
	sb	a5,176(s10)
	lw	a4,176(s10)
	addi	a5,s9,136
	sw	a4,0(a5)
	.align	1
.L487:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L488
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+456)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	addi	a4,a4,-1644
	addi	a3,a3,%lo(.LANCHOR0+456)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC8)
	call	printk
	lw	a4,220(s11)
	lw	a3,172(s11)
	lw	a2,168(s11)
	lbu	a1,152(s11)
	lui	a0,%hi(.LC55)
	addi	a0,a0,%lo(.LC55)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L488:
	lbu	a5,152(s11)
	beq	a5,zero,.L490
	lw	a5,168(s11)
	sw	a5,68(s9)
	lw	a5,172(s11)
	sw	a5,72(s9)
	li	a5,135168
	lw	a4,84(s11)
	addi	a5,a5,271
	bleu	a4,a5,.L490
	lw	a5,220(s11)
	sw	a5,84(s9)
	.align	1
.L490:
	lw	a5,88(s11)
	bne	a5,zero,.L492
	lw	a5,92(s11)
	beq	a5,zero,.L493
	.align	1
.L492:
	lw	a5,568(s10)
	lw	s3,8(s10)
	beq	a5,zero,.L494
	lw	a5,576(s10)
	beq	a5,zero,.L495
	call	ktime_get
	mv	s4,a0
	lw	a0,580(s10)
	mv	s5,a1
	call	GdcCalculateLUT
	call	ktime_get
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	mv	s6,a0
	mv	s7,a1
	bgtu	a4,a5,.L496
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+488)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	li	a4,1642
	addi	a3,a3,%lo(.LANCHOR0+488)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC8)
	call	printk
	li	a2,1000
	li	a3,0
	mv	a0,s6
	mv	a1,s7
	call	__divdi3
	li	a2,1000
	mv	s1,a0
	mv	s6,a1
	li	a3,0
	mv	a0,s4
	mv	a1,s5
	call	__divdi3
	sub	a2,s1,a0
	sgtu	s1,a2,s1
	sub	a3,s6,a1
	lui	a0,%hi(.LC56)
	addi	a0,a0,%lo(.LC56)
	sub	a3,a3,s1
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L496:
	sw	zero,576(s10)
	.align	1
.L495:
	lw	a0,580(s10)
	call	GdcConfigReg
	.align	1
.L494:
	lw	a5,572(s10)
	beq	a5,zero,.L497
	lw	a0,584(s10)
	call	SharpConfigReg
	.align	1
.L497:
	addi	s1,s3,140
	lw	a5,0(s1)
	lw	a4,104(s11)
	sw	a5,-68(s0)
	beq	a4,zero,.L498
	lw	a4,568(s10)
	beq	a4,zero,.L499
	andi	a5,a5,-4
	.align	1
.L596:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	sw	a5,-68(s0)
	li	a5,2
	bgtu	a4,a5,.L502
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+488)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	li	a4,1674
	addi	a3,a3,%lo(.LANCHOR0+488)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC8)
	call	printk
	lw	a6,-68(s0)
	lw	a5,572(s10)
	lw	a4,108(s11)
	lw	a3,568(s10)
	lw	a2,104(s11)
	lw	a1,596(s10)
	lui	a0,%hi(.LC57)
	addi	a0,a0,%lo(.LC57)
	andi	a6,a6,3
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L502:
	lui	a5,%hi(kmalloc_caches)
	addi	a5,a5,%lo(kmalloc_caches)
	lw	a0,44(a5)
	li	a1,4096
	addi	a1,a1,-576
	call	kmem_cache_alloc
	lw	a5,520(s10)
	mv	s2,a0
	bnec	a5,19,.L503
	li	a2,1120
	li	a1,0
	call	memset
	addi	a5,s10,384
	lw	a4,124(a5)
	lw	a5,120(a5)
	sh	a4,6(s2)
	sh	a5,4(s2)
	addi	a5,s10,512
	lw	a4,4(a5)
	lw	a5,0(a5)
	mv	a0,s2
	sh	a4,38(s2)
	sh	a5,36(s2)
	sw	s3,1108(s2)
	call	GdcConfigLbcBlkHeightReg
	.align	1
.L503:
	beq	s2,zero,.L504
	mv	a0,s2
	call	kfree
	.align	1
.L504:
	lw	a5,-68(s0)
	andi	a5,a5,3
	bnec	a5,1,.L505
	mv	a1,s11
	mv	a0,s10
	call	SetGdcLutScalerRegValue
	.align	1
.L505:
	lw	a5,-68(s0)
	sw	a5,0(s1)
	.align	1
.L493:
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
	li	a0,0
	addi	sp,sp,112
	jr	ra
	.align	1
.L473:
	li	a2,-939524096
	and	a2,a3,a2
	li	a1,-1073741824
	lw	a4,20(s11)
	beq	a2,a1,.L475
	li	a2,-671088640
	and	a3,a3,a2
	bne	a3,zero,.L476
	.align	1
.L475:
	li	a3,4096
	addi	a3,a3,-1
	li	a2,-4096
	and	a4,a4,a3
	and	a5,a5,a2
	or	a5,a5,a4
	sw	a5,92(s10)
	lw	a4,636(s10)
	bnec	a4,1,.L474
	lw	a4,20(s11)
	and	a5,a5,a2
	bfoz	a4,a4,1,15
	and	a4,a4,a3
	.align	1
.L593:
	or	a5,a5,a4
	j	.L592
	.align	1
.L476:
	li	a3,-4096
	bfoz	a4,a4,1,11
	and	a5,a5,a3
	j	.L593
	.align	1
.L483:
	ori	a5,a5,1
	j	.L594
	.align	1
.L486:
	lw	a4,596(s10)
	li	a3,-131072
	seqz	a4,a4
	addi	a3,a3,-1
	slli	a4,a4,17
	and	a5,a5,a3
	j	.L595
	.align	1
.L499:
	lw	a3,108(s11)
	li	a4,1
	ble	a3,a4,.L501
	andi	a5,a5,-4
	ori	a5,a5,1
	j	.L596
	.align	1
.L501:
	lw	a4,572(s10)
	beq	a4,zero,.L498
	andi	a5,a5,-4
	ori	a5,a5,2
	j	.L596
	.align	1
.L498:
	lw	a5,-68(s0)
	ori	a5,a5,3
	j	.L596
	.size	SetIspRegister, .-SetIspRegister
	.globl	__lesf2
	.globl	__muldf3
	.globl	__subdf3
	.globl	__adddf3
	.globl	__truncdfsf2
	.globl	__fixdfsi
	.section	.rodata.str1.4
	.align	2
.LC69:
	.string	"%s: %s <%s:%u>: aw1633 do not support this color_foramt:%d, so use the default NV12\n\n"
	.align	2
.LC70:
	.string	"%s: %s <%s:%u>: enc do not support this color_foramt:%d, so use the default NV12\n\n"
	.section	.srodata.cst4
	.align	2
.LC58:
	.word	1031798784
	.align	2
.LC59:
	.word	1065353216
	.align	2
.LC60:
	.word	1132462080
	.align	2
.LC61:
	.word	1073741824
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC62:
	.word	0
	.word	1073217536
	.align	3
.LC63:
	.word	0
	.word	1074003968
	.align	3
.LC64:
	.word	0
	.word	1072693248
	.align	3
.LC65:
	.word	0
	.word	-1075838976
	.section	.srodata.cst4
	.align	2
.LC66:
	.word	1082130432
	.section	.srodata.cst8
	.align	3
.LC67:
	.word	0
	.word	1073741824
	.align	3
.LC68:
	.word	0
	.word	1071644672
	.text
	.align	1
	.globl	SetIspRegister_old_version
	.type	SetIspRegister_old_version, @function
SetIspRegister_old_version:
	addi	sp,sp,-160
	sw	s0,152(sp)
	sw	s7,124(sp)
	sw	s9,116(sp)
	sw	ra,156(sp)
	sw	s1,148(sp)
	sw	s2,144(sp)
	sw	s3,140(sp)
	sw	s4,136(sp)
	sw	s5,132(sp)
	sw	s6,128(sp)
	sw	s8,120(sp)
	sw	s10,112(sp)
	sw	s11,108(sp)
	addi	s0,sp,160
	mv	s9,a0
	mv	s7,a1
	lw	s1,8(a0)
	li	a2,60
	li	a1,0
	addi	a0,a0,12
	call	memset
	lw	a5,4(s7)
	li	a3,-134152192
	sh	a5,14(s9)
	lw	a5,8(s7)
	addi	a3,a3,-1
	sh	a5,12(s9)
	lw	a5,12(s9)
	sw	a5,0(s1)
	lw	a5,12(s7)
	andi	a4,a5,2047
	lw	a5,36(s9)
	andi	a5,a5,-2048
	or	a5,a5,a4
	sw	a5,36(s9)
	lw	a4,16(s7)
	and	a5,a5,a3
	bfoz	a4,a4,16,26
	or	a5,a5,a4
	sw	a5,36(s9)
	lw	a3,4(s7)
	lw	a4,12(s7)
	li	a5,1
	bne	a3,a4,.L600
	lw	a5,8(s7)
	lw	a4,16(s7)
	sub	a5,a5,a4
	snez	a5,a5
	.align	1
.L600:
	lw	a4,64(s7)
	bne	a4,zero,.L658
	lw	a4,68(s7)
	beq	a4,zero,.L601
	.align	1
.L658:
	li	a5,1
	.align	1
.L601:
	lw	a1,80(s7)
	sw	a1,-100(s0)
	beq	a1,zero,.L602
	.align	1
.L605:
	lw	a5,24(s7)
	lw	a4,28(s9)
	bne	a5,zero,.L603
	lw	a5,20(s7)
	andi	a4,a4,-1024
	andi	a5,a5,1023
	or	a4,a4,a5
	sw	a4,28(s9)
	j	.L635
	.align	1
.L602:
	beq	a5,zero,.L605
	li	a5,4096
	lw	a4,84(s7)
	addi	a5,a5,1587
	bne	a4,a5,.L606
	lw	a5,24(s9)
	li	a4,65536
	or	a5,a5,a4
	sw	a5,24(s9)
	lw	a5,12(s7)
	li	a3,-134152192
	andi	a4,a5,2047
	lw	a5,36(s9)
	addi	a3,a3,-1
	andi	a5,a5,-2048
	or	a5,a5,a4
	sw	a5,36(s9)
	lw	a4,16(s7)
	and	a5,a5,a3
	bfoz	a4,a4,16,26
	or	a5,a5,a4
	sw	a5,36(s9)
	.align	1
.L607:
	li	a5,4096
	lw	a4,84(s7)
	addi	a5,a5,1587
	bne	a4,a5,.L659
	lw	a5,68(s7)
	lw	a4,64(s7)
	slli	a5,a5,24
	slli	a4,a4,8
	or	a5,a5,a4
	.align	1
.L608:
	sw	a5,44(s9)
	sw	a5,48(s1)
	li	a5,4096
	lw	a4,84(s7)
	addi	a5,a5,1587
	bne	a4,a5,.L660
	lw	a5,68(s7)
	lw	a4,64(s7)
	slli	a5,a5,23
	slli	a4,a4,7
	or	a5,a5,a4
	.align	1
.L609:
	sw	a5,48(s9)
	sw	a5,52(s1)
	lw	a4,0(s7)
	lw	a3,4(s7)
	andi	a4,a4,-3
	lw	a5,8(s7)
	bnec	a4,1,.L610
	mv	a4,a5
	mv	a5,a3
	.align	1
.L611:
	lw	a3,64(s7)
	lw	a2,12(s7)
	slli	a3,a3,4
	slli	a4,a4,8
	sub	a4,a4,a3
	srli	a3,a2,1
	add	a4,a4,a3
	divu	a4,a4,a2
	lw	a3,52(s9)
	slli	a5,a5,8
	andi	a3,a3,-2048
	addi	a1,s9,232
	sw	a1,-112(s0)
	andi	a4,a4,2047
	or	a4,a3,a4
	sw	a4,52(s9)
	lw	a3,68(s7)
	lw	a2,16(s7)
	slli	a3,a3,4
	sub	a5,a5,a3
	srli	a3,a2,1
	add	a5,a5,a3
	divu	a5,a5,a2
	li	a3,-8384512
	addi	a3,a3,-1
	and	a4,a4,a3
	bfoz	a5,a5,12,22
	or	a5,a4,a5
	sw	a5,52(s9)
	sw	a5,56(s1)
	lw	a5,52(s9)
	lw	a4,488(s9)
	andi	a5,a5,2047
	bne	a4,a5,.L612
	.align	1
.L628:
	lw	a5,-112(s0)
	addi	a3,s9,488
	.align	1
.L613:
	lw	a2,0(a5)
	addi	a4,s1,228
	addi	a5,a5,4
	sw	a2,0(a4)
	bne	a3,a5,.L613
	j	.L605
	.align	1
.L606:
	lw	a5,20(s9)
	li	a4,65536
	or	a5,a5,a4
	sw	a5,20(s9)
	lw	a5,12(s7)
	sb	a5,40(s9)
	lw	a5,16(s7)
	sb	a5,41(s9)
	j	.L607
	.align	1
.L659:
	li	a5,8388608
	addi	a5,a5,128
	j	.L608
	.align	1
.L660:
	li	a5,8388608
	addi	a5,a5,128
	j	.L609
	.align	1
.L610:
	mv	a4,a3
	j	.L611
	.align	1
.L612:
	sw	a5,488(s9)
	li	a5,4096
	lw	a3,84(s7)
	addi	a5,a5,1587
	addi	a4,s1,224
	bne	a3,a5,.L614
	addi	a0,s9,232
	sw	zero,0(a4)
	call	bicubic.constprop.0
	.align	1
.L615:
	li	a3,524288
	addi	a4,s9,360
	li	a5,256
	addi	a3,a3,-8
	li	a2,16777216
	.align	1
.L627:
	sw	a5,0(a4)
	add	a5,a5,a3
	addi	a4,a4,4
	bne	a5,a2,.L627
	j	.L628
	.align	1
.L614:
	li	a5,1024
	sw	a5,0(a4)
	lw	a1,488(s9)
	li	a5,256
	sw	a1,-108(s0)
	bgeu	a1,a5,.L616
	li	a1,256
	sw	a1,-108(s0)
	.align	1
.L616:
	lui	a5,%hi(.LC58)
	lw	a1,%lo(.LC58)(a5)
	lui	a5,%hi(.LC65)
	lw	a2,%lo(.LC65+4)(a5)
	sw	a1,-128(s0)
	lw	a1,%lo(.LC65)(a5)
	lui	a5,%hi(.LC66)
	sw	a2,-116(s0)
	lw	a2,%lo(.LC66)(a5)
	lui	a5,%hi(.LC67)
	sw	a1,-120(s0)
	sw	a2,-124(s0)
	lw	a1,%lo(.LC67)(a5)
	lw	a2,%lo(.LC67+4)(a5)
	lui	a5,%hi(.LC62)
	sw	a1,-136(s0)
	sw	a2,-132(s0)
	lw	a1,%lo(.LC62)(a5)
	lw	a2,%lo(.LC62+4)(a5)
	lui	a5,%hi(.LC64)
	sw	a1,-144(s0)
	sw	a2,-140(s0)
	lw	a1,%lo(.LC64)(a5)
	lw	a2,%lo(.LC64+4)(a5)
	addi	s4,s9,232
	lui	s2,%hi(.LC60)
	lui	s3,%hi(.LC68)
	sw	a1,-152(s0)
	sw	a2,-148(s0)
	.align	1
.L626:
	lw	a0,-100(s0)
	lui	s8,%hi(.LC59)
	call	__floatsisf
	lw	a1,-128(s0)
	call	__mulsf3
	mv	s6,a0
	lw	a0,-108(s0)
	call	__floatunsisf
	mv	s5,a0
	mv	a0,s6
	lw	a1,%lo(.LC59)(s8)
	call	__addsf3
	lui	a1,%hi(.LC60)
	lw	a1,%lo(.LC60)(a1)
	call	__mulsf3
	mv	a1,s5
	call	__divsf3
	mv	a1,zero
	sw	a0,-96(s0)
	mv	a0,s6
	call	__addsf3
	lw	a1,%lo(.LC60)(s2)
	call	__mulsf3
	mv	a1,s5
	call	__divsf3
	mv	a1,s6
	sw	a0,-92(s0)
	lw	a0,%lo(.LC59)(s8)
	call	__subsf3
	lw	a1,%lo(.LC60)(s2)
	call	__mulsf3
	mv	a1,s5
	call	__divsf3
	lui	a2,%hi(.LC61)
	mv	a1,s6
	sw	a0,-88(s0)
	lw	a0,%lo(.LC61)(a2)
	call	__subsf3
	lw	a1,%lo(.LC60)(s2)
	call	__mulsf3
	mv	a1,s5
	addi	s6,s0,-80
	mv	s5,zero
	call	__divsf3
	sw	zero,-104(s0)
	sw	a0,-84(s0)
	.align	1
.L622:
	lw	a2,-104(s0)
	addi	a1,s0,-96
	add	a5,a1,a2
	lw	s8,0(a5)
	lui	a1,%hi(.LC59)
	mv	a0,s8
	lw	a1,%lo(.LC59)(a1)
	call	__lesf2
	bgt	a0,zero,.L675
	mv	a0,s8
	call	__extendsfdf2
	lw	a2,-144(s0)
	lw	a3,-140(s0)
	mv	s10,a0
	mv	s11,a1
	call	__muldf3
	mv	a2,s10
	mv	a3,s11
	call	__muldf3
	mv	a2,s10
	mv	a3,s11
	call	__muldf3
	lui	a2,%hi(.LC63)
	lw	a3,%lo(.LC63+4)(a2)
	lw	a2,%lo(.LC63)(a2)
	sw	a0,-160(s0)
	sw	a1,-156(s0)
	mv	a0,s10
	mv	a1,s11
	call	__muldf3
	mv	a2,s10
	mv	a3,s11
	call	__muldf3
	lw	a4,-160(s0)
	lw	a5,-156(s0)
	mv	a2,a0
	mv	a3,a1
	mv	a0,a4
	mv	a1,a5
	call	__subdf3
	lw	a2,-152(s0)
	lw	a3,-148(s0)
	.align	1
.L681:
	call	__adddf3
	call	__truncdfsf2
	sw	a0,0(s6)
	.align	1
.L619:
	mv	a0,s5
	lw	a1,0(s6)
	call	__addsf3
	lw	a1,-104(s0)
	mv	s5,a0
	addi	a2,a1,4
	sw	a2,-104(s0)
	addi	s6,s6,4
	bnec	a2,16,.L622
	lui	a1,%hi(.LC59)
	lw	s11,-80(s0)
	lw	s10,-76(s0)
	lw	s8,-72(s0)
	lw	s6,-68(s0)
	lw	a1,%lo(.LC59)(a1)
	call	__eqsf2
	bne	a0,zero,.L677
	mv	a0,s11
	lw	a1,%lo(.LC60)(s2)
	call	__mulsf3
	call	__extendsfdf2
	lw	a2,%lo(.LC68)(s3)
	lw	a3,%lo(.LC68+4)(s3)
	li	s5,65536
	call	__adddf3
	addi	s5,s5,-1
	call	__fixdfsi
	lw	a1,%lo(.LC60)(s2)
	and	s11,a0,s5
	mv	a0,s10
	call	__mulsf3
	call	__extendsfdf2
	lw	a2,%lo(.LC68)(s3)
	lw	a3,%lo(.LC68+4)(s3)
	call	__adddf3
	call	__fixdfsi
	slli	a0,a0,16
	add	s11,s11,a0
	lw	a1,%lo(.LC60)(s2)
	mv	a0,s8
	sw	s11,0(s4)
	call	__mulsf3
	call	__extendsfdf2
	lw	a2,%lo(.LC68)(s3)
	lw	a3,%lo(.LC68+4)(s3)
	call	__adddf3
	call	__fixdfsi
	lw	a1,%lo(.LC60)(s2)
	and	s5,a0,s5
	mv	a0,s6
	call	__mulsf3
	call	__extendsfdf2
	lw	a2,%lo(.LC68)(s3)
	lw	a3,%lo(.LC68+4)(s3)
	call	__adddf3
	call	__fixdfsi
	slli	a0,a0,16
	add	s5,s5,a0
	sw	s5,4(s4)
	.align	1
.L625:
	lw	a2,-100(s0)
	addi	s4,s4,8
	addi	a1,a2,1
	sw	a1,-100(s0)
	bnec	a1,16,.L626
	j	.L615
	.align	1
.L675:
	lui	a1,%hi(.LC61)
	mv	a0,s8
	lw	a1,%lo(.LC61)(a1)
	call	__lesf2
	bgt	a0,zero,.L676
	mv	a0,s8
	call	__extendsfdf2
	lw	a2,-120(s0)
	lw	a3,-116(s0)
	mv	s10,a0
	mv	s11,a1
	call	__muldf3
	mv	a2,s10
	mv	a3,s11
	call	__muldf3
	mv	a2,s10
	mv	a3,s11
	call	__muldf3
	lui	a2,%hi(.LC63)
	lw	a3,%lo(.LC63+4)(a2)
	lw	a2,%lo(.LC63)(a2)
	sw	a0,-160(s0)
	sw	a1,-156(s0)
	mv	a0,s10
	mv	a1,s11
	call	__muldf3
	mv	a2,s10
	mv	a3,s11
	call	__muldf3
	lw	a4,-160(s0)
	lw	a5,-156(s0)
	mv	a2,a0
	mv	a3,a1
	mv	a0,a4
	mv	a1,a5
	call	__adddf3
	mv	s10,a0
	mv	s11,a1
	mv	a0,s8
	lw	a1,-124(s0)
	call	__mulsf3
	call	__extendsfdf2
	mv	a2,a0
	mv	a3,a1
	mv	a0,s10
	mv	a1,s11
	call	__subdf3
	lw	a2,-136(s0)
	lw	a3,-132(s0)
	j	.L681
	.align	1
.L676:
	mv	a1,zero
	sw	a1,0(s6)
	j	.L619
	.align	1
.L677:
	mv	a1,s5
	mv	a0,s11
	call	__divsf3
	lw	a1,%lo(.LC60)(s2)
	call	__mulsf3
	call	__extendsfdf2
	lui	a2,%hi(.LC68)
	lw	a3,%lo(.LC68+4)(a2)
	lw	a2,%lo(.LC68)(a2)
	li	s11,65536
	call	__adddf3
	addi	s11,s11,-1
	call	__fixdfsi
	mv	a1,s5
	and	a5,a0,s11
	mv	a0,s10
	sw	a5,-104(s0)
	call	__divsf3
	lw	a1,%lo(.LC60)(s2)
	call	__mulsf3
	call	__extendsfdf2
	lw	a2,%lo(.LC68)(s3)
	lw	a3,%lo(.LC68+4)(s3)
	call	__adddf3
	call	__fixdfsi
	lw	a5,-104(s0)
	slli	a0,a0,16
	add	a5,a5,a0
	mv	a1,s5
	mv	a0,s8
	sw	a5,0(s4)
	call	__divsf3
	lw	a1,%lo(.LC60)(s2)
	call	__mulsf3
	call	__extendsfdf2
	lw	a2,%lo(.LC68)(s3)
	lw	a3,%lo(.LC68+4)(s3)
	call	__adddf3
	call	__fixdfsi
	mv	a1,s5
	and	s11,a0,s11
	mv	a0,s6
	call	__divsf3
	lw	a1,%lo(.LC60)(s2)
	call	__mulsf3
	call	__extendsfdf2
	lw	a2,%lo(.LC68)(s3)
	lw	a3,%lo(.LC68+4)(s3)
	call	__adddf3
	call	__fixdfsi
	slli	a0,a0,16
	add	s11,s11,a0
	sw	s11,4(s4)
	j	.L625
	.align	1
.L603:
	li	a5,4096
	lw	a3,84(s7)
	addi	a5,a5,1587
	bne	a3,a5,.L629
	lw	a5,24(s9)
	li	a3,524288
	or	a5,a5,a3
	sw	a5,24(s9)
	li	a2,-100663296
	lw	a3,32(s7)
	addi	a2,a2,-1
	bfoz	a3,a3,25,26
	and	a5,a5,a2
	or	a5,a5,a3
	sw	a5,24(s9)
	.align	1
.L630:
	lw	a3,32(s7)
	lw	a5,12(s7)
	beq	a3,zero,.L631
	slli	a5,a5,4
	bnec	a3,1,.L632
	srli	a5,a5,3
	.align	1
.L682:
	addi	a5,a5,15
	andi	a5,a5,-16
	bfoz	a5,a5,13,4
	.align	1
.L683:
	andi	a4,a4,-1024
	or	a5,a4,a5
	sw	a5,28(s9)
	lw	a5,56(s7)
	sw	a5,112(s1)
	lw	a5,60(s7)
	sw	a5,116(s1)
	.align	1
.L635:
	li	a4,4096
	lw	a2,84(s7)
	addi	a5,a4,1587
	lw	a3,36(s7)
	bne	a2,a5,.L636
	li	a4,17
	lw	a5,24(s9)
	bgtu	a3,a4,.L637
	lui	a4,%hi(.L639)
	addi	a4,a4,%lo(.L639)
	lea.w	a3,a4,a3
	lw	a3,0(a3)
	li	a4,268435456
	addi	a4,a4,-1
	jr	a3
	.section	.rodata
	.align	2
	.align	2
.L639:
	.word	.L646
	.word	.L645
	.word	.L637
	.word	.L637
	.word	.L644
	.word	.L643
	.word	.L637
	.word	.L637
	.word	.L637
	.word	.L637
	.word	.L637
	.word	.L637
	.word	.L642
	.word	.L640
	.word	.L638
	.word	.L641
	.word	.L640
	.word	.L638
	.text
	.align	1
.L629:
	lw	a5,20(s9)
	li	a3,524288
	or	a5,a5,a3
	sw	a5,20(s9)
	li	a2,-100663296
	lw	a3,32(s7)
	addi	a2,a2,-1
	bfoz	a3,a3,25,26
	and	a5,a5,a2
	or	a5,a5,a3
	sw	a5,20(s9)
	j	.L630
	.align	1
.L632:
	addi	a3,a3,-1
	srl	a5,a5,a3
	j	.L682
	.align	1
.L631:
	andi	a5,a5,1023
	j	.L683
	.align	1
.L646:
	and	a5,a5,a4
	.align	1
.L684:
	sw	a5,24(s9)
	.align	1
.L647:
	lw	a5,20(s7)
	li	a3,-67043328
	bfoz	a4,a5,16,25
	lw	a5,28(s9)
	addi	a3,a3,-1
	and	a5,a5,a3
	or	a5,a5,a4
	sw	a5,28(s9)
	sw	a5,4(s1)
	li	a5,4096
	lw	a4,84(s7)
	addi	a5,a5,1587
	bne	a4,a5,.L653
	lw	a5,20(s7)
	sw	a5,20(s1)
	lw	a5,84(s7)
	bne	a5,a4,.L653
	lw	a5,36(s9)
	.align	1
.L654:
	sw	a5,44(s1)
	li	a5,4096
	lw	a4,84(s7)
	addi	a5,a5,1587
	bne	a4,a5,.L655
	lw	a5,24(s9)
	.align	1
.L656:
	sw	a5,8(s1)
	lw	a5,44(s7)
	li	a0,0
	sw	a5,120(s1)
	lw	a5,48(s7)
	sw	a5,124(s1)
	lw	a5,52(s7)
	addi	s1,s1,128
	sw	a5,0(s1)
	lw	ra,156(sp)
	lw	s0,152(sp)
	lw	s1,148(sp)
	lw	s2,144(sp)
	lw	s3,140(sp)
	lw	s4,136(sp)
	lw	s5,132(sp)
	lw	s6,128(sp)
	lw	s7,124(sp)
	lw	s8,120(sp)
	lw	s9,116(sp)
	lw	s10,112(sp)
	lw	s11,108(sp)
	addi	sp,sp,160
	jr	ra
	.align	1
.L644:
	and	a5,a5,a4
	li	a4,536870912
	.align	1
.L686:
	or	a5,a5,a4
	j	.L684
	.align	1
.L645:
	and	a5,a5,a4
	li	a4,1073741824
	j	.L686
	.align	1
.L643:
	and	a5,a5,a4
	li	a4,1610612736
	j	.L686
	.align	1
.L640:
	and	a5,a5,a4
	li	a4,-1610612736
	j	.L686
	.align	1
.L638:
	and	a5,a5,a4
	li	a4,-1073741824
	j	.L686
	.align	1
.L642:
	and	a5,a5,a4
	li	a4,-2147483648
	j	.L686
	.align	1
.L641:
	and	a5,a5,a4
	li	a4,-536870912
	j	.L686
	.align	1
.L637:
	bfoz	a5,a5,27,0
	sw	a5,24(s9)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	bgtu	a4,a5,.L647
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+508)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC69)
	lw	a5,36(s7)
	lw	a1,20(a1)
	addi	a4,a4,-1385
	addi	a3,a3,%lo(.LANCHOR0+508)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC69)
	.align	1
.L685:
	call	printk
	j	.L647
	.align	1
.L636:
	li	a2,536870912
	lw	a5,20(s9)
	addi	a2,a2,-1
	beq	a3,zero,.L649
	beqc	a3,4,.L650
	and	a5,a5,a2
	sw	a5,20(s9)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	bgtu	a3,a5,.L647
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+508)
	lui	a2,%hi(.LC4)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC70)
	lw	a5,36(s7)
	lw	a1,20(a1)
	addi	a4,a4,-1362
	addi	a3,a3,%lo(.LANCHOR0+508)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC70)
	j	.L685
	.align	1
.L649:
	and	a5,a5,a2
	.align	1
.L687:
	sw	a5,20(s9)
	j	.L647
	.align	1
.L650:
	and	a5,a5,a2
	li	a4,1073741824
	or	a5,a5,a4
	j	.L687
	.align	1
.L653:
	lw	a5,40(s9)
	j	.L654
	.align	1
.L655:
	lw	a5,20(s9)
	j	.L656
	.size	SetIspRegister_old_version, .-SetIspRegister_old_version
	.section	.rodata.str1.4
	.align	2
.LC71:
	.string	"UpdateIspOverlayInfo new"
	.align	2
.LC72:
	.string	"overlay info: blk_num = %d, argb_type = %d, invert_mode = %d, invert_threshold = %d"
	.align	2
.LC73:
	.string	"%s: %s <%s:%u>: \033[40;31mthe encoder do not support the set overlay argb[%d]\n\033[0m\n"
	.align	2
.LC74:
	.string	"reverse_unit_mb_w_minus1 = 0x%x, 0x%x"
	.align	2
.LC75:
	.string	"OverlayHeader[%d]: sx[%d],ex[%d],sy[%d],ey[%d],alpha_f[%d],alpha[%d]"
	.align	2
.LC76:
	.string	"OverlayHeader[%d]: cover_yuv[%d,%d,%d,%d],ol_type[%d],ol_addr[%p],bm_size[%d],force_reverse[%d], mb_w[%d,mb_h[%d]"
	.align	2
.LC77:
	.string	"%s: %s <%s:%u>: \033[40;31mthe set start_mb[%d,%d, end_mb[%d, %d] is illegal\n\033[0m\n"
	.align	2
.LC78:
	.string	"%s: %s <%s:%u>: \033[40;31mthe set extar_alpha[%d] is large than max extra_alpha[15]\n\033[0m\n"
	.align	2
.LC79:
	.string	"%s: %s <%s:%u>: \033[40;31mthe blk data buf is overrided at blk[%d], please check the total blk data\n\033[0m\n"
	.align	2
.LC80:
	.string	"copy the overlay data, size = %d"
	.align	2
.LC81:
	.string	"ol point info[%d]: startX[%d],endX[%d],startY[%d],endY[%d]"
	.align	2
.LC82:
	.string	"ol ctrl  info[%d]: offset[%d],bForceReverse[%d],bAlpha[%d],alpha[%d],bReverse[%d],bCover[%d],bLastBlk[%d]"
	.align	2
.LC83:
	.string	"ol fill  info[%d]: fillY[%d],fillU[%d],fillV[%d], revese_unit_w&h[%d, %d]"
	.text
	.align	1
	.globl	UpdateIspOverlayInfo_new
	.type	UpdateIspOverlayInfo_new, @function
UpdateIspOverlayInfo_new:
	addi	sp,sp,-144
	sw	s0,136(sp)
	sw	s1,132(sp)
	addi	s0,sp,144
	sw	s4,120(sp)
	sw	s5,116(sp)
	sw	s10,96(sp)
	sw	ra,140(sp)
	sw	s2,128(sp)
	sw	s3,124(sp)
	sw	s6,112(sp)
	sw	s7,108(sp)
	sw	s8,104(sp)
	sw	s9,100(sp)
	sw	s11,92(sp)
	lui	s1,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	s10,2
	sw	a2,-92(s0)
	sw	a3,-104(s0)
	sw	a4,-116(s0)
	mv	s5,a0
	mv	s4,a1
	bgtu	a5,s10,.L690
	lui	s6,%hi(CDC_LOG_LEVEL_NAME)
	addi	s6,s6,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s6)
	lui	a3,%hi(.LANCHOR0+536)
	li	s3,4096
	lui	s9,%hi(.LC4)
	lui	s8,%hi(.LC8)
	addi	a3,a3,%lo(.LANCHOR0+536)
	addi	a4,s3,-1266
	addi	a2,s9,%lo(.LC4)
	addi	a0,s8,%lo(.LC8)
	call	printk
	lui	a0,%hi(.LC71)
	addi	a0,a0,%lo(.LC71)
	call	PRINTK_FLOAT
	lui	s7,%hi(.LC10)
	addi	a0,s7,%lo(.LC10)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	lui	a1,%hi(.LANCHOR0+536)
	addi	a3,a1,%lo(.LANCHOR0+536)
	bgtu	a5,s10,.L690
	lw	a1,8(s6)
	addi	a4,s3,-1256
	addi	a2,s9,%lo(.LC4)
	addi	a0,s8,%lo(.LC8)
	call	printk
	add	s3,s4,s3
	lw	a4,-1524(s3)
	lw	a3,-1528(s3)
	lw	a2,4(s4)
	lbu	a1,0(s4)
	lui	a0,%hi(.LC72)
	addi	a0,a0,%lo(.LC72)
	call	PRINTK_FLOAT
	addi	a0,s7,%lo(.LC10)
	call	printk
	.align	1
.L690:
	lbu	a5,0(s4)
	bne	a5,zero,.L692
	sb	zero,152(s5)
	.align	1
.L724:
	li	a0,0
	j	.L688
	.align	1
.L692:
	lw	a5,4(s4)
	li	a4,2
	bleu	a5,a4,.L694
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,6
	bleu	a3,a4,.L695
	.align	1
.L725:
	li	a0,-1
	.align	1
.L688:
	lw	ra,140(sp)
	lw	s0,136(sp)
	lw	s1,132(sp)
	lw	s2,128(sp)
	lw	s3,124(sp)
	lw	s4,120(sp)
	lw	s5,116(sp)
	lw	s6,112(sp)
	lw	s7,108(sp)
	lw	s8,104(sp)
	lw	s9,100(sp)
	lw	s10,96(sp)
	lw	s11,92(sp)
	addi	sp,sp,144
	jr	ra
	.align	1
.L695:
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+536)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC73)
	lw	a1,24(a1)
	addi	a4,a4,-1244
	addi	a3,a3,%lo(.LANCHOR0+536)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC73)
	.align	1
.L723:
	call	printk
	j	.L725
	.align	1
.L694:
	sw	a5,160(s5)
	sw	zero,164(s5)
	lbu	a5,0(s4)
	lw	a2,-104(s0)
	sb	a5,176(s5)
	li	a5,4096
	add	a5,s4,a5
	lw	a4,-1528(a5)
	lui	s6,%hi(CDC_LOG_LEVEL_NAME)
	sw	a4,224(s5)
	lw	a5,-1524(a5)
	sw	a2,-100(s0)
	sw	a5,228(s5)
	lui	a5,%hi(.LANCHOR0+536)
	addi	a2,a5,%lo(.LANCHOR0+536)
	addi	s11,s4,8
	li	s3,0
	addi	s6,s6,%lo(CDC_LOG_LEVEL_NAME)
	lui	s7,%hi(.LC4)
	lui	s8,%hi(.LC8)
	sw	zero,-88(s0)
	sw	a2,-84(s0)
	.align	1
.L696:
	lbu	a5,0(s4)
	blt	s3,a5,.L715
	lw	s1,-88(s0)
	li	a5,1
	sb	a5,152(s5)
	sw	s1,164(s5)
	j	.L724
	.align	1
.L715:
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	t1,2
	bgtu	a5,t1,.L717
	lw	a3,-84(s0)
	lw	a1,8(s6)
	li	s10,4096
	addi	a4,s10,-1223
	addi	a2,s7,%lo(.LC4)
	addi	a0,s8,%lo(.LC8)
	call	printk
	lui	a3,%hi(.LC74)
	lw	a2,36(s11)
	lw	a1,32(s11)
	addi	a0,a3,%lo(.LC74)
	call	PRINTK_FLOAT
	lui	s9,%hi(.LC10)
	addi	a0,s9,%lo(.LC10)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	t1,2
	bgtu	a5,t1,.L717
	lw	a3,-84(s0)
	lw	a1,8(s6)
	addi	a4,s10,-1221
	addi	a2,s7,%lo(.LC4)
	addi	a0,s8,%lo(.LC8)
	call	printk
	lhu	a5,6(s11)
	lbu	a7,9(s11)
	lbu	a6,8(s11)
	lhu	a4,4(s11)
	lhu	a3,2(s11)
	lhu	a2,0(s11)
	lui	a0,%hi(.LC75)
	mv	a1,s3
	addi	a0,a0,%lo(.LC75)
	call	PRINTK_FLOAT
	addi	a0,s9,%lo(.LC10)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	t1,2
	bgtu	a5,t1,.L717
	lw	a3,-84(s0)
	lw	a1,8(s6)
	addi	a4,s10,-1217
	addi	a2,s7,%lo(.LC4)
	addi	a0,s8,%lo(.LC8)
	call	printk
	lw	a1,36(s11)
	lw	a7,20(s11)
	lw	a6,16(s11)
	lbu	a5,13(s11)
	lbu	a4,12(s11)
	lbu	a3,11(s11)
	lbu	a2,10(s11)
	sw	a1,12(sp)
	lw	a1,32(s11)
	lui	a0,%hi(.LC76)
	sw	a1,8(sp)
	lw	a1,28(s11)
	addi	a0,a0,%lo(.LC76)
	sw	a1,4(sp)
	lw	a1,24(s11)
	sw	a1,0(sp)
	mv	a1,s3
	call	PRINTK_FLOAT
	addi	a0,s9,%lo(.LC10)
	call	printk
	.align	1
.L717:
	lhu	a5,0(s11)
	li	a1,1023
	bgtu	a5,a1,.L699
	lhu	a3,2(s11)
	bgtu	a3,a1,.L699
	lhu	a4,4(s11)
	bgtu	a4,a1,.L699
	lhu	a2,6(s11)
	bgtu	a2,a1,.L699
	bgtu	a5,a3,.L699
	bleu	a4,a2,.L700
	.align	1
.L699:
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,6
	bgtu	a3,a4,.L725
	li	a4,40
	mul	s3,s3,a4
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	add	s4,s4,s3
	lhu	a4,14(s4)
	lui	a3,%hi(.LANCHOR0+536)
	sw	a4,0(sp)
	lui	a2,%hi(.LC4)
	lhu	a7,10(s4)
	lhu	a6,12(s4)
	lw	a1,24(a1)
	li	a4,4096
	lui	a0,%hi(.LC77)
	addi	a4,a4,-1203
	addi	a3,a3,%lo(.LANCHOR0+536)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC77)
	call	printk
	j	.L725
	.align	1
.L700:
	andi	a1,a5,0xff
	andi	s2,s2,-256
	li	a5,-65536
	or	s2,s2,a1
	addi	a5,a5,255
	and	s2,s2,a5
	sw	a1,-96(s0)
	li	a5,-16711680
	andi	a1,a3,0xff
	bfoz	a3,a3,8,15
	addi	a5,a5,-1
	or	s2,s2,a3
	and	s2,s2,a5
	sw	a1,-108(s0)
	andi	a1,a4,0xff
	bfoz	a4,a4,16,23
	or	s2,s2,a4
	slli	a2,a2,24
	bfoz	s2,s2,23,0
	or	s2,s2,a2
	lw	a2,-92(s0)
	sw	zero,-68(s0)
	sw	s2,0(a2)
	lbu	a5,0(s4)
	sw	a1,-112(s0)
	addi	a5,a5,-1
	sub	a5,a5,s3
	seqz	a5,a5
	slli	a5,a5,31
	sw	a5,-72(s0)
	lbu	a5,8(s11)
	beq	a5,zero,.L702
	lbu	a5,9(s11)
	li	a4,15
	bleu	a5,a4,.L703
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,6
	bgtu	a3,a4,.L725
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+536)
	lui	a2,%hi(.LC4)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC78)
	lw	a1,24(a1)
	addi	a4,a4,-1168
	addi	a3,a3,%lo(.LANCHOR0+536)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC78)
	j	.L723
	.align	1
.L703:
	lbu	a4,-69(s0)
	andi	a5,a5,15
	ori	a5,a5,16
	andi	a4,a4,-32
	or	a5,a5,a4
	sb	a5,-69(s0)
	.align	1
.L702:
	lw	a5,16(s11)
	beqc	a5,1,.L704
	beqc	a5,2,.L705
	andi	a5,a5,-3
	beq	a5,zero,.L708
	j	.L707
	.align	1
.L704:
	lw	a5,-72(s0)
	li	a4,1073741824
	or	a5,a5,a4
	sw	a5,-72(s0)
	.align	1
.L707:
	lw	a5,28(s11)
	li	a3,-4194304
	bfoz	a4,a5,0,22
	lw	a5,-72(s0)
	addi	a3,a3,-1
	and	a5,a5,a3
	or	a5,a5,a4
	lw	a3,-92(s0)
	sw	a5,-72(s0)
	sw	a5,8(a3)
	lw	a5,16(s11)
	bnec	a5,1,.L711
	lbu	a5,10(s11)
	beq	a5,zero,.L712
	lbu	a5,11(s11)
	sb	a5,-68(s0)
	lbu	a5,12(s11)
	sb	a5,-67(s0)
	lbu	a5,13(s11)
	sb	a5,-66(s0)
	.align	1
.L711:
	lw	a5,36(s11)
	lw	a4,32(s11)
	slli	a5,a5,4
	andi	a4,a4,15
	lw	a3,-92(s0)
	or	a5,a5,a4
	sb	a5,-65(s0)
	lw	a5,-68(s0)
	addi	a1,a3,16
	sw	a5,-4(a1)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	t3,2
	sw	a1,-92(s0)
	bgtu	a5,t3,.L716
	lw	a3,-84(s0)
	lw	a1,8(s6)
	li	s10,4096
	addi	a4,s10,-1093
	addi	a2,s7,%lo(.LC4)
	addi	a0,s8,%lo(.LC8)
	call	printk
	lw	a5,-112(s0)
	lw	a3,-108(s0)
	lw	a2,-96(s0)
	lui	a0,%hi(.LC81)
	mv	a4,a5
	mv	a1,s3
	addi	a0,a0,%lo(.LC81)
	call	PRINTK_FLOAT
	lui	s9,%hi(.LC10)
	addi	a0,s9,%lo(.LC10)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	t3,2
	bgtu	a5,t3,.L716
	lw	a3,-84(s0)
	lw	a1,8(s6)
	addi	a4,s10,-1090
	addi	a2,s7,%lo(.LC4)
	addi	a0,s8,%lo(.LC8)
	call	printk
	lw	a2,-72(s0)
	lui	a0,%hi(.LC82)
	srli	a5,a2,31
	bfoz	a7,a2,30,30
	bfoz	a6,a2,29,29
	bfoz	a4,a2,27,24
	bfoz	a3,a2,22,22
	mv	a1,s3
	addi	a0,a0,%lo(.LC82)
	sw	a5,0(sp)
	bfoz	a5,a2,28,28
	bfoz	a2,a2,21,0
	call	PRINTK_FLOAT
	addi	a0,s9,%lo(.LC10)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	t3,2
	bgtu	a5,t3,.L716
	lw	a3,-84(s0)
	lw	a1,8(s6)
	addi	a4,s10,-1086
	addi	a2,s7,%lo(.LC4)
	addi	a0,s8,%lo(.LC8)
	call	printk
	lw	a5,-68(s0)
	lbu	a4,-66(s0)
	lbu	a3,-67(s0)
	lbu	a2,-68(s0)
	lui	a0,%hi(.LC83)
	srli	a6,a5,28
	addi	a0,a0,%lo(.LC83)
	bfoz	a5,a5,27,24
	mv	a1,s3
	call	PRINTK_FLOAT
	addi	a0,s9,%lo(.LC10)
	call	printk
	.align	1
.L716:
	addi	s3,s3,1
	addi	s11,s11,40
	j	.L696
	.align	1
.L705:
	lw	a5,-72(s0)
	li	a4,536870912
	or	a5,a5,a4
	sw	a5,-72(s0)
	.align	1
.L708:
	lw	a2,-88(s0)
	lw	s9,24(s11)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	add	s10,s9,a2
	lw	a2,-116(s0)
	bgeu	a2,s10,.L709
	li	a5,6
	bgtu	a4,a5,.L725
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+536)
	lui	a2,%hi(.LC4)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC79)
	lw	a1,24(a1)
	mv	a5,s3
	addi	a4,a4,-1132
	addi	a3,a3,%lo(.LANCHOR0+536)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC79)
	j	.L723
	.align	1
.L709:
	li	a3,2
	bgtu	a4,a3,.L710
	lw	a3,-84(s0)
	lw	a1,8(s6)
	li	a4,4096
	addi	a4,a4,-1128
	addi	a2,s7,%lo(.LC4)
	addi	a0,s8,%lo(.LC8)
	call	printk
	lui	a0,%hi(.LC80)
	addi	a0,a0,%lo(.LC80)
	mv	a1,s9
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L710:
	lw	a1,20(s11)
	lw	a0,-100(s0)
	mv	a2,s9
	call	memcpy
	lw	a2,-88(s0)
	addi	s10,s10,255
	lw	a5,-72(s0)
	bfoz	a4,a2,29,8
	andi	a2,s10,-256
	li	a3,-4194304
	sw	a2,-88(s0)
	lw	a2,-104(s0)
	lw	a1,-88(s0)
	and	a5,a5,a3
	or	a5,a5,a4
	add	a3,a2,a1
	sw	a5,-72(s0)
	sw	a3,-100(s0)
	j	.L707
	.align	1
.L712:
	addi	a2,s0,-68
	mv	a1,s5
	addi	a0,s11,10
	call	rgb2yuv_fixpoint_overlay
	j	.L711
	.size	UpdateIspOverlayInfo_new, .-UpdateIspOverlayInfo_new
	.section	.rodata.str1.4
	.align	2
.LC84:
	.string	"pIspInfo->IcVersion = %x"
	.align	2
.LC85:
	.string	"UpdateIspOverlayInfo"
	.align	2
.LC86:
	.string	"blk_%d, start_mb[%d,%d], end_mb[%d,%d], extra_alpha_flag:%d,extra_alpha:%d, final_flag:%d\n"
	.align	2
.LC87:
	.string	"reverse_luma_flag:%d, cover_flag:%d, cover_yuv[%d,%d,%d], overlay_blk_addr:%p,bitmap_size:%d, offset:%d\n"
	.text
	.align	1
	.globl	UpdateIspOverlayInfo
	.type	UpdateIspOverlayInfo, @function
UpdateIspOverlayInfo:
	addi	sp,sp,-112
	sw	s0,104(sp)
	sw	s1,100(sp)
	addi	s0,sp,112
	sw	s2,96(sp)
	sw	s5,84(sp)
	sw	s8,72(sp)
	sw	s9,68(sp)
	sw	ra,108(sp)
	sw	s3,92(sp)
	sw	s4,88(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	sw	s10,64(sp)
	sw	s11,60(sp)
	lui	s1,%hi(CDC_GLOBAL_LOG_LEVEL)
	sw	a4,-84(s0)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a5,2
	mv	s9,a0
	mv	s2,a1
	mv	s5,a2
	mv	s8,a3
	bgtu	a4,a5,.L727
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+564)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	addi	a4,a4,-1068
	addi	a3,a3,%lo(.LANCHOR0+564)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC8)
	call	printk
	lw	a1,84(s9)
	lui	a0,%hi(.LC84)
	addi	a0,a0,%lo(.LC84)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L727:
	li	a5,135168
	lw	a4,84(s9)
	addi	a5,a5,271
	bleu	a4,a5,.L728
	lw	a4,-84(s0)
	mv	a3,s8
	mv	a2,s5
	mv	a1,s2
	mv	a0,s9
	call	UpdateIspOverlayInfo_new
	.align	1
.L726:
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
.L728:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a5,2
	bgtu	a4,a5,.L730
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+564)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	addi	a4,a4,-1062
	addi	a3,a3,%lo(.LANCHOR0+564)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC8)
	call	printk
	lui	a0,%hi(.LC85)
	addi	a0,a0,%lo(.LC85)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L730:
	lbu	a5,0(s2)
	bne	a5,zero,.L731
	sb	zero,152(s9)
	.align	1
.L762:
	li	a0,0
	j	.L726
	.align	1
.L731:
	lw	a5,4(s2)
	li	a4,2
	bleu	a5,a4,.L732
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,6
	bleu	a3,a4,.L733
	.align	1
.L763:
	li	a0,-1
	j	.L726
	.align	1
.L733:
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+564)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC73)
	lw	a1,24(a1)
	addi	a4,a4,-1044
	addi	a3,a3,%lo(.LANCHOR0+564)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC73)
	.align	1
.L761:
	call	printk
	j	.L763
	.align	1
.L732:
	sw	a5,160(s9)
	sw	zero,164(s9)
	lbu	a5,0(s2)
	addi	s10,s2,18
	sb	a5,176(s9)
	li	a5,4096
	add	a5,s2,a5
	lw	a4,-1528(a5)
	mv	s7,s8
	sw	a4,224(s9)
	lw	a5,-1524(a5)
	li	s3,0
	sw	a5,228(s9)
	li	a5,67043328
	addi	a2,a5,1023
	lui	a5,%hi(.LANCHOR0+564)
	sw	a2,-88(s0)
	addi	a2,a5,%lo(.LANCHOR0+564)
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	sw	a2,-92(s0)
	li	s4,0
	addi	a2,a5,%lo(CDC_LOG_LEVEL_NAME)
	sw	a2,-96(s0)
	.align	1
.L734:
	lbu	a5,0(s2)
	blt	s4,a5,.L753
	li	a5,1
	sb	a5,152(s9)
	sw	s3,164(s9)
	j	.L762
	.align	1
.L753:
	lhu	a5,-10(s10)
	li	a3,1023
	bleu	a5,a3,.L735
	.align	1
.L738:
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,6
	bgtu	a3,a4,.L763
	li	a3,40
	mul	s4,s4,a3
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	add	s2,s2,s4
	lhu	a4,14(s2)
	lui	a3,%hi(.LANCHOR0+564)
	sw	a4,0(sp)
	lui	a2,%hi(.LC4)
	lhu	a7,10(s2)
	lhu	a6,12(s2)
	lw	a1,24(a1)
	li	a4,4096
	lui	a0,%hi(.LC77)
	addi	a4,a4,-1016
	addi	a3,a3,%lo(.LANCHOR0+564)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC77)
	call	printk
	j	.L763
	.align	1
.L735:
	lhu	a4,-8(s10)
	bgtu	a4,a3,.L738
	lhu	a1,-6(s10)
	bgtu	a1,a3,.L738
	lhu	a2,-4(s10)
	bgtu	a2,a3,.L738
	bgtu	a5,a4,.L738
	bgtu	a1,a2,.L738
	lw	a1,-88(s0)
	andi	a5,a5,1023
	bfoz	a4,a4,16,25
	or	a4,a4,a5
	and	a4,a4,a1
	sw	a4,0(s5)
	sw	a4,-80(s0)
	lhu	a5,-4(s10)
	lhu	a4,-6(s10)
	bfoz	a5,a5,16,25
	andi	a4,a4,1023
	or	a5,a5,a4
	and	a5,a5,a1
	sw	a5,4(s5)
	sw	a5,-76(s0)
	lbu	a5,0(s2)
	sw	zero,-68(s0)
	addi	a5,a5,-1
	sub	a5,a5,s4
	seqz	a5,a5
	slli	a5,a5,31
	sw	a5,-72(s0)
	lbu	a5,-2(s10)
	beq	a5,zero,.L740
	lbu	a5,-1(s10)
	li	a4,15
	bleu	a5,a4,.L741
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,6
	bgtu	a3,a4,.L763
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+564)
	lui	a2,%hi(.LC4)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC78)
	lw	a1,24(a1)
	addi	a4,a4,-979
	addi	a3,a3,%lo(.LANCHOR0+564)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC78)
	j	.L761
	.align	1
.L741:
	lbu	a4,-69(s0)
	andi	a5,a5,15
	ori	a5,a5,16
	andi	a4,a4,-32
	or	a5,a5,a4
	sb	a5,-69(s0)
	.align	1
.L740:
	lw	a5,6(s10)
	beqc	a5,1,.L742
	beqc	a5,2,.L743
	andi	a5,a5,-3
	beq	a5,zero,.L746
	j	.L754
	.align	1
.L742:
	lw	a5,-72(s0)
	li	a4,1073741824
	or	a5,a5,a4
	sw	a5,-72(s0)
	.align	1
.L754:
	li	s6,0
	j	.L745
	.align	1
.L743:
	lw	a5,-72(s0)
	li	a4,536870912
	or	a5,a5,a4
	sw	a5,-72(s0)
	.align	1
.L746:
	lw	s6,14(s10)
	lw	a1,-84(s0)
	add	s11,s3,s6
	bleu	s11,a1,.L747
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a5,6
	bgtu	a4,a5,.L763
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+564)
	lui	a2,%hi(.LC4)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC79)
	lw	a1,24(a1)
	mv	a5,s4
	addi	a4,a4,-943
	addi	a3,a3,%lo(.LANCHOR0+564)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC79)
	j	.L761
	.align	1
.L747:
	lw	a1,10(s10)
	mv	a0,s7
	mv	a2,s6
	call	memcpy
	bfoz	a5,s3,27,8
	lw	s3,-72(s0)
	li	a4,-1048576
	and	s3,s3,a4
	or	s3,s3,a5
	sw	s3,-72(s0)
	addi	s3,s11,255
	andi	s3,s3,-256
	add	s7,s8,s3
	.align	1
.L745:
	lw	a5,-72(s0)
	sw	a5,8(s5)
	lw	a5,6(s10)
	bnec	a5,1,.L748
	lbu	a5,0(s10)
	beq	a5,zero,.L749
	lbu	a5,1(s10)
	sb	a5,-68(s0)
	lbu	a5,2(s10)
	sb	a5,-67(s0)
	lbu	a5,3(s10)
	sb	a5,-66(s0)
	.align	1
.L748:
	lw	a5,-68(s0)
	li	t6,2
	sw	a5,12(s5)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	addi	s5,s5,16
	bgtu	a5,t6,.L751
	lui	a1,%hi(.LC4)
	addi	a2,a1,%lo(.LC4)
	lw	a1,-96(s0)
	li	t5,4096
	lui	t4,%hi(.LC8)
	lw	a3,-92(s0)
	lw	a1,8(a1)
	addi	a4,t5,-911
	addi	a0,t4,%lo(.LC8)
	call	printk
	lw	a6,-72(s0)
	lw	a3,-76(s0)
	lw	a2,-80(s0)
	srli	a5,a6,31
	lui	a0,%hi(.LC86)
	bfoz	a7,a6,27,24
	bfoz	a4,a2,25,16
	bfoz	a6,a6,28,28
	andi	a2,a2,1023
	mv	a1,s4
	addi	a0,a0,%lo(.LC86)
	sw	a5,0(sp)
	bfoz	a5,a3,25,16
	andi	a3,a3,1023
	call	PRINTK_FLOAT
	lui	s11,%hi(.LC10)
	addi	a0,s11,%lo(.LC10)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	t6,2
	lui	t4,%hi(.LC8)
	li	t5,4096
	bgtu	a5,t6,.L751
	lw	a1,-96(s0)
	lw	a3,-92(s0)
	lw	a1,8(a1)
	lui	a2,%hi(.LC4)
	addi	a4,t5,-901
	addi	a2,a2,%lo(.LC4)
	addi	a0,t4,%lo(.LC8)
	call	printk
	lw	a1,-72(s0)
	lbu	a5,-66(s0)
	lbu	a4,-67(s0)
	lbu	a3,-68(s0)
	lui	a0,%hi(.LC87)
	bfoz	a2,a1,30,30
	addi	a0,a0,%lo(.LC87)
	mv	a7,s6
	mv	a6,s7
	bfoz	a1,a1,29,29
	sw	s3,0(sp)
	call	PRINTK_FLOAT
	addi	a0,s11,%lo(.LC10)
	call	printk
	.align	1
.L751:
	addi	s4,s4,1
	addi	s10,s10,40
	j	.L734
	.align	1
.L749:
	addi	a2,s0,-68
	mv	a1,s9
	mv	a0,s10
	call	rgb2yuv_fixpoint_overlay
	j	.L748
	.size	UpdateIspOverlayInfo, .-UpdateIspOverlayInfo
	.section	.rodata.str1.4
	.align	2
.LC88:
	.string	"%s: %s <%s:%u>: \033[40;31mMemAdapterGetOpsS failed\n\033[0m\n"
	.align	2
.LC89:
	.string	"%s: %s <%s:%u>: \033[40;31mget ve ops failed , type = %d\033[0m\n"
	.align	2
.LC90:
	.string	"%s: %s <%s:%u>: \033[40;31minit ve ops failed\033[0m\n"
	.text
	.align	1
	.globl	EncppCreate
	.type	EncppCreate, @function
EncppCreate:
	addi	sp,sp,-64
	sw	ra,60(sp)
	sw	s0,56(sp)
	sw	s1,52(sp)
	addi	s0,sp,64
	sw	s2,48(sp)
	call	IspCreate
	mv	s1,a0
	call	MemAdapterGetOpsS
	sw	a0,500(s1)
	bne	a0,zero,.L765
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L788
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+588)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC88)
	lw	a1,24(a5)
	addi	a4,a4,-712
	addi	a3,a3,%lo(.LANCHOR0+588)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC88)
	call	printk
	.align	1
.L788:
	beq	s1,zero,.L787
	mv	a0,s1
	call	kfree
	.align	1
.L787:
	li	s1,0
	.align	1
.L764:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s2,48(sp)
	mv	a0,s1
	lw	s1,52(sp)
	addi	sp,sp,64
	jr	ra
	.align	1
.L765:
	lw	a5,0(a0)
	jalr	a5
	li	a0,0
	call	GetVeOpsS
	sw	a0,492(s1)
	mv	s2,a0
	bne	a0,zero,.L769
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L788
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a1)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+588)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC89)
	li	a5,0
	addi	a4,a4,-701
	addi	a3,a3,%lo(.LANCHOR0+588)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC89)
	call	printk
	j	.L788
	.align	1
.L769:
	li	a2,36
	li	a1,0
	addi	a0,s0,-52
	call	memset
	li	a5,1
	sw	a5,-48(s0)
	sw	a5,-24(s0)
	lw	a5,0(s2)
	addi	a0,s0,-52
	jalr	a5
	sw	a0,496(s1)
	bne	a0,zero,.L772
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L773
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+588)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC90)
	lw	a1,24(a5)
	addi	a4,a4,-682
	addi	a3,a3,%lo(.LANCHOR0+588)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC90)
	call	printk
	.align	1
.L773:
	lw	a5,492(s1)
	lw	a0,496(s1)
	lw	a5,4(a5)
	jalr	a5
	j	.L788
	.align	1
.L772:
	lw	a5,492(s1)
	li	a1,0
	lw	a5,44(a5)
	jalr	a5
	lw	a5,492(s1)
	sw	a0,4(s1)
	lw	a0,496(s1)
	lw	a5,44(a5)
	li	a1,9
	jalr	a5
	sw	a0,8(s1)
	lw	a0,0(s1)
	beq	a0,zero,.L764
	lw	a5,16(a0)
	beq	a5,zero,.L764
	lw	a3,496(s1)
	lw	a2,492(s1)
	lw	a1,500(s1)
	call	vcuUtil_CreateRegBuf
	j	.L764
	.size	EncppCreate, .-EncppCreate
	.align	1
	.globl	EncppDestroy
	.type	EncppDestroy, @function
EncppDestroy:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	lw	s3,492(a0)
	beq	s3,zero,.L790
	lw	s2,500(a0)
	mv	s1,a0
	beq	s2,zero,.L792
	lw	s4,496(a0)
	lw	a0,0(a0)
	beq	a0,zero,.L793
	mv	a3,s4
	mv	a2,s3
	mv	a1,s2
	call	vcuUtil_ReleaseRegBuf
	lw	a0,0(s1)
	beq	a0,zero,.L794
	call	kfree
	.align	1
.L794:
	sw	zero,0(s1)
	.align	1
.L793:
	lw	a1,608(s1)
	beq	a1,zero,.L795
	mv	a3,s4
	mv	a2,s3
	mv	a0,s2
	call	__EncAdapterMemPfree
	.align	1
.L795:
	lw	a1,600(s1)
	beq	a1,zero,.L796
	mv	a3,s4
	mv	a2,s3
	mv	a0,s2
	call	__EncAdapterMemPfree
	.align	1
.L796:
	mv	a0,s1
	call	IspDestroy
	lw	a5,8(s2)
	jalr	a5
	.align	1
.L792:
	lw	a5,492(s1)
	lw	a0,496(s1)
	lw	a5,4(a5)
	jalr	a5
	.align	1
.L790:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
	.size	EncppDestroy, .-EncppDestroy
	.section	.rodata.str1.4
	.align	2
.LC91:
	.string	"%s: %s <%s:%u>: \033[40;31mnot support this case\033[0m\n"
	.align	2
.LC92:
	.string	"in phy : %lx, %lx, %lx, out phy: %lx, %lx"
	.align	2
.LC93:
	.string	"%s: %s <%s:%u>: not surpport colorspace transform: 0x%x\n"
	.align	2
.LC94:
	.string	"%s: %s <%s:%u>: not support horizonflip: 0x%x\n\n"
	.align	2
.LC95:
	.string	"%s: %s <%s:%u>: in param error: %p, %p, %p\n"
	.align	2
.LC96:
	.string	"inW&H = %d, %d, stride = %d; crop: %d, %d, %d, %d"
	.align	2
.LC97:
	.string	"%s: %s <%s:%u>: crop param error! crop_start=[%d,%d],crop_size=[%d,%d],src_sizet=[%d,%d]\n\n"
	.align	2
.LC98:
	.string	"the_123, phyAddressC0=%lx, phyAddressC1=%lx"
	.align	2
.LC99:
	.string	"offset = %d, %d"
	.align	2
.LC100:
	.string	"%s: %s <%s:%u>: \033[40;31mthe current encoder version do not support overlay\n\033[0m\n"
	.align	2
.LC101:
	.string	"%s: %s <%s:%u>: the set overlay num[%d] is large than MAX_OVERLAY_SIZE[%d]\n\n"
	.align	2
.LC102:
	.string	"%s: %s <%s:%u>: \033[40;31misp->pOverlayBlkVir == NULL\033[0m\n"
	.align	2
.LC103:
	.string	"%s: %s <%s:%u>: \033[40;31mpEnc->pOverlayHeaderVir == NULL\033[0m\n"
	.align	2
.LC104:
	.string	"blk_num:%d, argb_type:%d, nOverlayBufSize:%d, pOverlayBlkVir:%p,pOverlayHeaderVir:%p, head_size:%d\n"
	.align	2
.LC105:
	.string	"isp->ispBaseAddress = 0x%lx"
	.align	2
.LC106:
	.string	"before"
	.align	2
.LC107:
	.string	"%s: %s <%s:%u>: \033[40;31mve time out when call isp function, ret = %d\033[0m\n"
	.align	2
.LC108:
	.string	"timeout"
	.text
	.align	1
	.globl	EncppFunction
	.type	EncppFunction, @function
EncppFunction:
	addi	sp,sp,-768
	sw	ra,764(sp)
	sw	s0,760(sp)
	sw	s1,756(sp)
	addi	s0,sp,768
	sw	s2,752(sp)
	sw	s3,748(sp)
	sw	s5,740(sp)
	sw	s4,744(sp)
	sw	s6,736(sp)
	sw	s7,732(sp)
	sw	s8,728(sp)
	sw	s9,724(sp)
	sw	s10,720(sp)
	lw	a5,492(a0)
	mv	s1,a0
	lw	s6,500(a0)
	lw	a5,8(a5)
	lw	a0,496(a0)
	mv	s3,a1
	mv	s2,a3
	mv	s5,a2
	jalr	a5
	lw	a5,492(s1)
	lw	a0,496(s1)
	lw	a5,16(a5)
	jalr	a5
	lw	a5,492(s1)
	lw	a0,496(s1)
	lw	a5,76(a5)
	jalr	a5
	lw	a5,24(s3)
	li	a2,572
	sw	a5,504(s1)
	lw	a5,28(s3)
	li	a1,0
	sw	a5,508(s1)
	lw	a4,24(s5)
	addi	a5,s1,512
	sw	a4,0(a5)
	lw	a4,28(s5)
	addi	a0,s0,-620
	sw	a4,4(a5)
	lw	a4,32(s3)
	sw	a4,8(a5)
	call	memset
	lw	a5,492(s1)
	lw	a0,496(s1)
	lw	a5,44(a5)
	li	a1,0
	jalr	a5
	call	EncAdapterGetICVersion
	li	a5,4096
	addi	a5,a5,1799
	sw	a0,-536(s0)
	mv	a3,a0
	bleu	a0,a5,.L817
	li	a4,1
	li	a5,143360
	addi	a5,a5,16
	sw	a4,-472(s0)
	bne	a0,a5,.L817
	sw	a4,-532(s0)
	.align	1
.L818:
	lw	s7,40(s2)
	lui	s4,%hi(CDC_GLOBAL_LOG_LEVEL)
	bnec	s7,1,.L819
	lw	a5,624(s1)
	bne	a5,zero,.L819
	li	a2,112
	li	a1,0
	addi	a0,s0,-732
	sw	a3,-740(s0)
	call	memset
	lw	a5,24(s3)
	lw	a3,-740(s0)
	sw	a5,-728(s0)
	lw	a5,28(s3)
	li	a2,20
	sw	a5,-724(s0)
	lw	a5,24(s5)
	li	a1,2
	sw	a5,-720(s0)
	lw	a5,28(s5)
	addi	a0,s0,-732
	sw	a5,-716(s0)
	call	check_soc_ability
	beq	a0,zero,.L820
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,6
	bgtu	a4,a5,.L821
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+600)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC91)
	lw	a1,24(a5)
	addi	a4,a4,-575
	addi	a3,a3,%lo(.LANCHOR0+600)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC91)
	call	printk
	.align	1
.L821:
	li	a0,-1
	.align	1
.L816:
	lw	ra,764(sp)
	lw	s0,760(sp)
	lw	s1,756(sp)
	lw	s2,752(sp)
	lw	s3,748(sp)
	lw	s4,744(sp)
	lw	s5,740(sp)
	lw	s6,736(sp)
	lw	s7,732(sp)
	lw	s8,728(sp)
	lw	s9,724(sp)
	lw	s10,720(sp)
	addi	sp,sp,768
	jr	ra
	.align	1
.L817:
	li	a5,-143360
	addi	a5,a5,-528
	add	a5,a3,a5
	li	a4,1
	bgtu	a5,a4,.L818
	sw	a4,-528(s0)
	j	.L818
	.align	1
.L820:
	sw	s7,624(s1)
	.align	1
.L819:
	lw	a0,0(s1)
	beq	a0,zero,.L823
	lw	a5,16(a0)
	beq	a5,zero,.L823
	call	vcuUtil_InitFrameRegBuf
	.align	1
.L823:
	lw	a3,12(s2)
	lbu	a5,58(s2)
	sw	a3,-464(s0)
	lw	a3,48(s2)
	sb	a5,-386(s0)
	sw	a3,-544(s0)
	lw	a3,52(s2)
	lw	a5,28(s5)
	sw	a3,-548(s0)
	lw	a3,8(s2)
	sw	a5,-68(s0)
	sw	a3,-620(s0)
	lw	a3,32(s3)
	srli	a5,a5,3
	sw	a3,-584(s0)
	sw	a5,-604(s0)
	lw	a3,24(s3)
	lw	a5,0(s3)
	lhu	a4,56(s2)
	srli	a1,a3,4
	sw	a5,-576(s0)
	srli	a3,a3,3
	lw	a5,4(s3)
	sh	a4,-388(s0)
	sw	a3,-616(s0)
	lw	a4,24(s5)
	lw	a3,28(s3)
	sw	a5,-572(s0)
	lw	a5,8(s3)
	sw	a4,-72(s0)
	li	a2,1
	srli	a3,a3,3
	srli	a4,a4,3
	sb	a2,-403(s0)
	sw	a1,-600(s0)
	sw	a3,-612(s0)
	sw	a4,-608(s0)
	sw	a5,-568(s0)
	lw	a5,0(s5)
	sw	a5,-564(s0)
	lw	a5,4(s5)
	sw	a5,-560(s0)
	lw	a5,60(s2)
	bne	a5,zero,.L824
	lw	a5,4(s2)
	sw	a2,-596(s0)
	sw	a5,-588(s0)
	.align	1
.L869:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,2
	bgtu	a4,a5,.L825
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+600)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	addi	a4,a4,-527
	addi	a3,a3,%lo(.LANCHOR0+600)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC8)
	call	printk
	lw	a5,-560(s0)
	lw	a4,-564(s0)
	lw	a3,-568(s0)
	lw	a2,-572(s0)
	lw	a1,-576(s0)
	lui	a0,%hi(.LC92)
	addi	a0,a0,%lo(.LC92)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L825:
	li	a4,135168
	lw	a5,-536(s0)
	addi	a4,a4,271
	bleu	a5,a4,.L826
	lw	a4,-544(s0)
	lw	a3,-548(s0)
	or	a4,a4,a3
	beq	a4,zero,.L826
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a4,5
	bgtu	a3,a4,.L827
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+600)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC93)
	lw	a1,20(a1)
	addi	a4,a4,-519
	addi	a3,a3,%lo(.LANCHOR0+600)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC93)
	call	printk
	.align	1
.L827:
	sw	zero,-544(s0)
	sw	zero,-548(s0)
	.align	1
.L826:
	li	a4,135168
	lw	a5,-536(s0)
	addi	a4,a4,15
	bgtu	a5,a4,.L828
	lw	a4,-464(s0)
	bnec	a4,1,.L828
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a4,5
	bgtu	a3,a4,.L829
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+600)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC94)
	lw	a1,20(a1)
	addi	a4,a4,-512
	addi	a3,a3,%lo(.LANCHOR0+600)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC94)
	call	printk
	.align	1
.L829:
	sw	zero,-464(s0)
	.align	1
.L828:
	lw	a5,24(s2)
	bnec	a5,1,.L831
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	lw	s5,28(s2)
	beq	s1,zero,.L832
	bne	s5,zero,.L833
	.align	1
.L832:
	li	a5,5
	bgtu	a4,a5,.L831
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+616)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC95)
	lw	a1,20(a1)
	mv	a7,s5
	addi	a6,s0,-620
	mv	a5,s1
	addi	a4,a4,-880
	addi	a3,a3,%lo(.LANCHOR0+616)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC95)
	call	printk
	.align	1
.L831:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,2
	bgtu	a4,a5,.L844
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+600)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	addi	a4,a4,-504
	addi	a3,a3,%lo(.LANCHOR0+600)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC8)
	call	printk
	lw	a2,-552(s0)
	lw	a1,-556(s0)
	lui	a0,%hi(.LC99)
	addi	a0,a0,%lo(.LC99)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L844:
	lw	a5,16(s2)
	bnec	a5,1,.L846
	li	a4,4096
	lw	a3,-536(s0)
	addi	a5,a4,1638
	lw	s7,20(s2)
	bgtu	a3,a5,.L847
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,6
	bgtu	a3,a5,.L846
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+632)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC100)
	lw	a1,24(a5)
	addi	a4,a4,-801
	addi	a3,a3,%lo(.LANCHOR0+632)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC100)
	.align	1
.L901:
	call	printk
	j	.L846
	.align	1
.L833:
	lw	s7,-616(s0)
	lw	s3,-612(s0)
	lw	s8,-600(s0)
	li	a5,2
	slli	s7,s7,3
	slli	s3,s3,3
	slli	s8,s8,4
	bgtu	a4,a5,.L835
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+616)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	addi	a4,a4,-872
	addi	a3,a3,%lo(.LANCHOR0+616)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC8)
	call	printk
	lw	a7,12(s5)
	lw	a6,8(s5)
	lw	a5,0(s5)
	lw	a4,4(s5)
	lui	a0,%hi(.LC96)
	addi	a0,a0,%lo(.LC96)
	mv	a3,s8
	mv	a2,s3
	mv	a1,s7
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L835:
	lw	a7,8(s5)
	bne	s7,a7,.L836
	lw	a5,12(s5)
	beq	s3,a5,.L831
	.align	1
.L836:
	lw	a5,0(s5)
	lw	a1,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	add	a4,a7,a5
	blt	s7,a4,.L837
	lw	a4,4(s5)
	lw	a2,12(s5)
	add	a3,a4,a2
	blt	s3,a3,.L837
	li	a3,31
	ble	a7,a3,.L837
	ble	a2,a3,.L837
	blt	s7,a5,.L837
	bge	s3,a4,.L838
	.align	1
.L837:
	li	a4,5
	bgtu	a1,a4,.L831
	lw	a6,4(s5)
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	sw	s3,8(sp)
	sw	s7,4(sp)
	lw	a4,12(s5)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	sw	a4,0(sp)
	lui	a3,%hi(.LANCHOR0+616)
	lw	a1,20(a1)
	li	a4,4096
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC97)
	addi	a4,a4,-859
	addi	a3,a3,%lo(.LANCHOR0+616)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC97)
	call	printk
	j	.L831
	.align	1
.L838:
	andi	a3,a5,15
	srai	a2,a2,3
	andi	a2,a2,-2
	sw	a3,-556(s0)
	andi	a3,a4,15
	andi	a4,a4,-16
	sw	a3,-552(s0)
	sw	a2,-612(s0)
	mul	a3,s8,a4
	lw	a2,-576(s0)
	andi	a0,a5,-16
	add	a2,a0,a2
	add	a2,a2,a3
	srai	a7,a7,3
	sw	a2,-576(s0)
	lw	a2,-584(s0)
	andi	a7,a7,-2
	addi	a6,a2,-2
	li	a5,1
	sw	a7,-616(s0)
	bgtu	a6,a5,.L841
	li	a5,4
	div	a3,a3,a5
	li	a5,2
	lw	a4,-572(s0)
	div	a5,a0,a5
	add	a4,a5,a4
	add	a4,a4,a3
	sw	a4,-572(s0)
	lw	a4,-568(s0)
	add	a5,a5,a4
	add	a5,a5,a3
	sw	a5,-568(s0)
	j	.L831
	.align	1
.L841:
	bgtu	a2,a5,.L842
	li	a3,2
	div	a5,s8,a3
	mul	s3,s3,s8
	lw	a2,-572(s0)
	add	a2,a0,a2
	mul	a4,a5,a4
	li	a5,4
	div	a5,s3,a5
	add	a2,a2,a4
	sw	a2,-572(s0)
	add	a5,a5,a0
	add	a5,a5,a4
	add	a5,a5,a2
	sw	a5,-568(s0)
	bgtu	a1,a3,.L831
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+616)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	addi	a4,a4,-816
	addi	a3,a3,%lo(.LANCHOR0+616)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC8)
	call	printk
	lw	a2,-568(s0)
	lw	a1,-572(s0)
	lui	a0,%hi(.LC98)
	addi	a0,a0,%lo(.LC98)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	j	.L831
	.align	1
.L842:
	li	a5,5
	bgtu	a1,a5,.L831
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,20(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+616)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC21)
	addi	a4,a4,-812
	addi	a3,a3,%lo(.LANCHOR0+616)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC21)
	call	printk
	j	.L831
	.align	1
.L847:
	lbu	a5,0(s7)
	li	a3,64
	bleu	a5,a3,.L849
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a3,5
	bgtu	a2,a3,.L846
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+632)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC101)
	lw	a1,20(a1)
	li	a6,64
	addi	a4,a4,-795
	addi	a3,a3,%lo(.LANCHOR0+632)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC101)
	call	printk
	.align	1
.L846:
	lw	a5,40(s2)
	bnec	a5,1,.L859
	lw	a2,44(s2)
	addi	a1,s0,-620
	mv	a0,s1
	call	IspSetGdcParam
	.align	1
.L859:
	lw	a3,32(s2)
	beq	a3,zero,.L860
	lw	a1,36(s2)
	mv	a0,s1
	addi	a2,a1,126
	call	IspSetSharpParam
	.align	1
.L860:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,2
	bgtu	a4,a5,.L861
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+600)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	addi	a4,a4,-472
	addi	a3,a3,%lo(.LANCHOR0+600)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC8)
	call	printk
	lw	a1,8(s1)
	lui	a0,%hi(.LC105)
	addi	a0,a0,%lo(.LC105)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L861:
	li	a5,4096
	lw	a4,-536(s0)
	addi	a3,a5,1617
	addi	a1,s0,-620
	mv	a0,s1
	beq	a4,a3,.L862
	addi	a5,a5,1587
	bgtu	a4,a5,.L863
	.align	1
.L862:
	call	SetIspRegister_old_version
	.align	1
.L864:
	lw	a5,344(s2)
	bbc	a5,0,.L865
	lw	a0,8(s1)
	li	s2,-4096
	addi	s2,s2,1536
	lui	s3,%hi(.LC106)
	addi	a1,s3,%lo(.LC106)
	add	a0,a0,s2
	call	EncAdapterPrintTopVEReg
	lw	a0,8(s1)
	addi	a1,s3,%lo(.LC106)
	add	a0,a0,s2
	call	EncAdapterPrintEncReg
	lw	a0,8(s1)
	addi	a1,s3,%lo(.LC106)
	add	a0,a0,s2
	call	EncAdapterPrintIspReg
	.align	1
.L865:
	lw	a5,68(s1)
	lw	a4,8(s1)
	ori	a5,a5,1
	sw	a5,68(s1)
	sw	a5,12(a4)
	lw	a0,0(s1)
	beq	a0,zero,.L866
	lw	a5,16(a0)
	beq	a5,zero,.L866
	lw	a2,8(s1)
	lw	a1,4(s1)
	addi	a4,a2,512
	addi	a3,a2,256
	call	vcuUtil_transformFrameRegInfo
	.align	1
.L866:
	lw	a5,492(s1)
	lw	a0,496(s1)
	lw	a5,24(a5)
	jalr	a5
	mv	a5,a0
	bge	a0,zero,.L867
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a4,6
	bgtu	a3,a4,.L868
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+600)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC107)
	lw	a1,24(a1)
	addi	a4,a4,-439
	addi	a3,a3,%lo(.LANCHOR0+600)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC107)
	call	printk
	.align	1
.L868:
	lw	a0,8(s1)
	li	s2,-4096
	addi	s2,s2,1536
	lui	s3,%hi(.LC108)
	addi	a1,s3,%lo(.LC108)
	add	a0,a0,s2
	call	EncAdapterPrintTopVEReg
	lw	a0,8(s1)
	addi	a1,s3,%lo(.LC108)
	add	a0,a0,s2
	call	EncAdapterPrintEncReg
	lw	a0,8(s1)
	addi	a1,s3,%lo(.LC108)
	add	a0,a0,s2
	call	EncAdapterPrintIspReg
	.align	1
.L867:
	addi	s1,s1,384
	lw	a5,108(s1)
	lw	a0,112(s1)
	lw	a5,80(a5)
	jalr	a5
	lw	a5,108(s1)
	lw	a0,112(s1)
	lw	a5,12(a5)
	jalr	a5
	li	a0,0
	j	.L816
	.align	1
.L849:
	lw	s3,500(s1)
	lw	s8,492(s1)
	lw	s9,496(s1)
	addi	a2,s7,32
	li	s5,0
	li	a4,0
	.align	1
.L850:
	bne	a5,a4,.L851
	lw	a5,620(s1)
	lw	a1,608(s1)
	bgtu	s5,a5,.L852
	bne	a1,zero,.L854
	.align	1
.L853:
	li	s10,4096
	add	a1,s5,s10
	mv	a3,s9
	mv	a2,s8
	mv	a0,s3
	sw	a1,620(s1)
	call	__EncAdapterMemPalloc
	sw	a0,608(s1)
	mv	a1,a0
	bne	a0,zero,.L855
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,6
	bgtu	a4,a5,.L846
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+632)
	lui	a2,%hi(.LC4)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC102)
	lw	a1,24(a5)
	addi	a4,s10,-761
	addi	a3,a3,%lo(.LANCHOR0+632)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC102)
	j	.L901
	.align	1
.L851:
	lw	a3,0(a2)
	addi	a4,a4,1
	addi	a3,a3,255
	andi	a3,a3,-256
	add	s5,s5,a3
	andi	a4,a4,0xff
	addi	a2,a2,40
	j	.L850
	.align	1
.L852:
	beq	a1,zero,.L853
	mv	a3,s9
	mv	a2,s8
	mv	a0,s3
	call	__EncAdapterMemPfree
	sw	zero,608(s1)
	j	.L853
	.align	1
.L855:
	lw	a2,620(s1)
	mv	a0,s3
	call	__EncAdapterMemFlushCache
	lw	a1,608(s1)
	mv	a0,s3
	call	__EncAdapterMemGetPhysicAddress
	srli	a0,a0,8
	sw	a0,612(s1)
	.align	1
.L854:
	lw	a5,600(s1)
	bne	a5,zero,.L856
	li	a5,1024
	li	a1,1024
	mv	a3,s9
	mv	a2,s8
	mv	a0,s3
	sw	a5,616(s1)
	call	__EncAdapterMemPalloc
	sw	a0,600(s1)
	mv	a1,a0
	bne	a0,zero,.L857
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,6
	bgtu	a4,a5,.L846
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+632)
	lui	a2,%hi(.LC4)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC103)
	lw	a1,24(a5)
	addi	a4,a4,-744
	addi	a3,a3,%lo(.LANCHOR0+632)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC103)
	j	.L901
	.align	1
.L857:
	lw	a2,616(s1)
	mv	a0,s3
	call	__EncAdapterMemFlushCache
	lw	a1,600(s1)
	mv	a0,s3
	call	__EncAdapterMemGetPhysicAddress
	srli	a0,a0,8
	sw	a0,604(s1)
	.align	1
.L856:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,2
	bgtu	a4,a5,.L858
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+632)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	addi	a4,a4,-735
	addi	a3,a3,%lo(.LANCHOR0+632)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC8)
	call	printk
	addi	a3,s1,512
	lw	a6,104(a3)
	lw	a5,88(a3)
	lw	a4,96(a3)
	lw	a2,4(s7)
	lw	a3,108(a3)
	lbu	a1,0(s7)
	lui	a0,%hi(.LC104)
	addi	a0,a0,%lo(.LC104)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L858:
	lw	a5,604(s1)
	lw	a4,620(s1)
	sw	a5,-452(s0)
	lw	a3,608(s1)
	lw	a5,612(s1)
	lw	a2,600(s1)
	lw	a1,20(s2)
	addi	a0,s0,-620
	sw	a5,-448(s0)
	call	UpdateIspOverlayInfo
	blt	a0,zero,.L816
	lw	a2,620(s1)
	lw	a1,608(s1)
	mv	a0,s6
	call	__EncAdapterMemFlushCache
	lw	a2,616(s1)
	lw	a1,600(s1)
	mv	a0,s6
	call	__EncAdapterMemFlushCache
	j	.L846
	.align	1
.L863:
	call	SetIspRegister
	j	.L864
	.align	1
.L824:
	li	a2,284
	addi	a1,s2,60
	addi	a0,s0,-372
	call	memcpy
	j	.L869
	.size	EncppFunction, .-EncppFunction
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
.LC0:
	.word	0
	.word	256
	.word	0
	.word	0
	.word	-6
	.word	254
	.word	10
	.word	0
	.word	-11
	.word	247
	.word	23
	.word	-1
	.word	-15
	.word	236
	.word	39
	.word	-3
	.word	-17
	.word	222
	.word	58
	.word	-5
	.word	-18
	.word	205
	.word	78
	.word	-8
	.word	-18
	.word	186
	.word	100
	.word	-10
	.word	-17
	.word	166
	.word	122
	.word	-13
	.word	-15
	.word	144
	.word	144
	.word	-15
	.word	-13
	.word	122
	.word	166
	.word	-17
	.word	-10
	.word	100
	.word	186
	.word	-18
	.word	-8
	.word	78
	.word	205
	.word	-18
	.word	-5
	.word	58
	.word	222
	.word	-17
	.word	-3
	.word	39
	.word	236
	.word	-15
	.word	-1
	.word	23
	.word	247
	.word	-11
	.word	0
	.word	10
	.word	254
	.word	-6
	.type	__FUNCTION__.19, @object
	.size	__FUNCTION__.19, 10
__FUNCTION__.19:
	.string	"IspCreate"
	.zero	2
	.type	__FUNCTION__.18, @object
	.size	__FUNCTION__.18, 17
__FUNCTION__.18:
	.string	"IspSetSharpParam"
	.zero	3
	.type	__FUNCTION__.17, @object
	.size	__FUNCTION__.17, 15
__FUNCTION__.17:
	.string	"IspSetGdcParam"
	.zero	1
	.type	__FUNCTION__.16, @object
	.size	__FUNCTION__.16, 21
__FUNCTION__.16:
	.string	"IspCheckOnlineStatus"
	.zero	3
	.type	__FUNCTION__.15, @object
	.size	__FUNCTION__.15, 16
__FUNCTION__.15:
	.string	"getCsiBkCurInfo"
	.type	__FUNCTION__.14, @object
	.size	__FUNCTION__.14, 18
__FUNCTION__.14:
	.string	"getVcuOnlineParam"
	.zero	2
	.type	__FUNCTION__.13, @object
	.size	__FUNCTION__.13, 32
__FUNCTION__.13:
	.string	"getVcuOnlineParamImageStitching"
	.type	__FUNCTION__.12, @object
	.size	__FUNCTION__.12, 17
__FUNCTION__.12:
	.string	"IspJudgeScalerEn"
	.zero	3
	.type	__FUNCTION__.11, @object
	.size	__FUNCTION__.11, 19
__FUNCTION__.11:
	.string	"IspIsGssNewChannel"
	.zero	1
	.type	__FUNCTION__.10, @object
	.size	__FUNCTION__.10, 20
__FUNCTION__.10:
	.string	"IspCalDnsFilterPara"
	.type	__FUNCTION__.9, @object
	.size	__FUNCTION__.9, 15
__FUNCTION__.9:
	.string	"SetIspRegister"
	.zero	1
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 15
__FUNCTION__.8:
	.string	"configRoiParam"
	.zero	1
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 18
__FUNCTION__.7:
	.string	"configGdcAndSharp"
	.zero	2
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 27
__FUNCTION__.6:
	.string	"SetIspRegister_old_version"
	.zero	1
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 25
__FUNCTION__.5:
	.string	"UpdateIspOverlayInfo_new"
	.zero	3
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 21
__FUNCTION__.4:
	.string	"UpdateIspOverlayInfo"
	.zero	3
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 12
__FUNCTION__.3:
	.string	"EncppCreate"
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 14
__FUNCTION__.2:
	.string	"EncppFunction"
	.zero	2
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 15
__FUNCTION__.1:
	.string	"prepareForCrop"
	.zero	1
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 20
__FUNCTION__.0:
	.string	"prepareForOverlayer"
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
