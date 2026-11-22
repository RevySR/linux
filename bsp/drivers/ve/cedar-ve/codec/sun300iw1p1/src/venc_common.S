	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.align	1
	.type	enqueueBuf, @function
enqueueBuf:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	a5,0(a0)
	bne	a5,zero,.L2
	sw	a1,0(a0)
	.align	1
.L7:
	lw	s0,12(sp)
	sw	zero,20(a1)
	addi	sp,sp,16
	jr	ra
	.align	1
.L2:
	mv	a4,a5
	lw	a5,20(a5)
	bne	a5,zero,.L2
	sw	a1,20(a4)
	j	.L7
	.size	enqueueBuf, .-enqueueBuf
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cedarc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC2:
	.string	"can not choose wb yuv buf, list: %p, %p, %p"
	.align	2
.LC3:
	.string	"\n"
	.align	2
.LC4:
	.string	"pCurBufferInfo = %p, encode_list = %p, empty_list = %p, valid_list = %p"
	.text
	.align	1
	.globl	wbYuv_RequestEmptyBuf
	.type	wbYuv_RequestEmptyBuf, @function
wbYuv_RequestEmptyBuf:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	addi	s4,a0,64
	mv	s1,a0
	mv	a0,s4
	call	mutex_lock
	lw	s2,56(s1)
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	bne	s2,zero,.L9
	lw	s2,52(s1)
	beq	s2,zero,.L10
	lw	a5,20(s2)
	mv	a1,s2
	sw	a5,52(s1)
	addi	a0,s1,56
	sw	zero,20(s2)
	call	enqueueBuf
	.align	1
.L9:
	mv	a0,s4
	call	mutex_unlock
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L8
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	li	a4,137
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	lw	a4,60(s1)
	lw	a3,52(s1)
	lw	a2,56(s1)
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	mv	a1,s2
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC3)
	addi	a0,a0,%lo(.LC3)
	call	printk
	.align	1
.L8:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	mv	a0,s2
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L10:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L9
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	li	a4,130
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	lw	a3,60(s1)
	lw	a2,52(s1)
	lw	a1,56(s1)
	lui	a0,%hi(.LC2)
	addi	a0,a0,%lo(.LC2)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC3)
	addi	a0,a0,%lo(.LC3)
	call	printk
	j	.L9
	.size	wbYuv_RequestEmptyBuf, .-wbYuv_RequestEmptyBuf
	.align	1
	.globl	wbYuv_UpdateList
	.type	wbYuv_UpdateList, @function
wbYuv_UpdateList:
	lw	a5,56(a0)
	beq	a5,zero,.L23
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	addi	s2,a0,64
	mv	s1,a0
	mv	a0,s2
	call	mutex_lock
	lw	a1,56(s1)
	beq	a1,zero,.L15
	lw	a5,20(a1)
	sw	a5,56(s1)
	sw	zero,20(a1)
	.align	1
.L15:
	addi	a0,s1,60
	call	enqueueBuf
	mv	a0,s2
	call	mutex_unlock
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L23:
	ret
	.size	wbYuv_UpdateList, .-wbYuv_UpdateList
	.section	.rodata.str1.4
	.align	2
.LC5:
	.string	"include/linux/thread_info.h"
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: \033[40;31mwbYuv_GetValidBuf copy_to_user fail\n\033[0m\n"
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: \033[40;31mGetThumbYUV failed: bWriteToFile = %d, fp = %p; dstBuf = %p, dstSize = %d srcSize = %d\033[0m\n"
	.align	2
.LC8:
	.string	"nEncodeCnt = %d"
	.text
	.align	1
	.globl	wbYuv_GetValidBuf
	.type	wbYuv_GetValidBuf, @function
wbYuv_GetValidBuf:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	ra,44(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	addi	s0,sp,48
	lw	a5,60(a0)
	lw	s4,76(a0)
	bne	a5,zero,.L27
	.align	1
.L56:
	li	s4,-1
	.align	1
.L26:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	mv	a0,s4
	lw	s4,24(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L27:
	addi	s5,a0,64
	mv	s2,a0
	mv	a0,s5
	mv	s1,a1
	call	mutex_lock
	lw	s3,60(s2)
	beq	s3,zero,.L29
	lw	a5,20(s3)
	sw	a5,60(s2)
	sw	zero,20(s3)
	.align	1
.L29:
	mv	a0,s5
	call	mutex_unlock
	beq	s3,zero,.L56
	lui	s6,%hi(CDC_GLOBAL_LOG_LEVEL)
	beq	s1,zero,.L38
	lw	a2,44(s2)
	lw	a1,0(s3)
	mv	a0,s4
	call	__EncAdapterMemFlushCache
	lw	a5,8(s1)
	beq	a5,zero,.L32
	lw	a4,12(s1)
	beq	a4,zero,.L32
	.align	1
.L36:
	lw	a5,16(s3)
	sw	a5,16(s1)
	.align	1
.L38:
	li	s4,0
	j	.L31
	.align	1
.L32:
	lw	a4,0(s1)
	lw	a2,44(s2)
	bltu	a4,a2,.L33
	lw	a0,4(s1)
	beq	a0,zero,.L33
	lw	a1,0(s3)
	bge	a2,zero,.L34
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.word .LC5
	.half 163
	.half 2307
	.org 2b + 12
	.popsection
	.align	1
.L35:
	beq	a2,zero,.L36
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s6)
	li	a5,6
	bgtu	a4,a5,.L56
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a5)
	lui	a3,%hi(.LANCHOR0+24)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	li	a4,182
	addi	a3,a3,%lo(.LANCHOR0+24)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	j	.L56
	.align	1
.L34:
	call	_copy_to_user
	mv	a2,a0
	j	.L35
	.align	1
.L33:
	lw	a1,%lo(CDC_GLOBAL_LOG_LEVEL)(s6)
	li	a3,6
	li	s4,-1
	bgtu	a1,a3,.L31
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	sw	a2,4(sp)
	sw	a4,0(sp)
	lui	a3,%hi(.LANCHOR0+24)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	lw	a7,4(s1)
	lw	a6,12(s1)
	lw	a1,24(a1)
	li	a4,190
	addi	a3,a3,%lo(.LANCHOR0+24)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L31:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s6)
	li	a5,2
	bgtu	a4,a5,.L37
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+24)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	li	a4,196
	addi	a3,a3,%lo(.LANCHOR0+24)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	lw	a1,16(s1)
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC3)
	addi	a0,a0,%lo(.LC3)
	call	printk
	.align	1
.L37:
	mv	a0,s5
	call	mutex_lock
	addi	a0,s2,52
	mv	a1,s3
	call	enqueueBuf
	mv	a0,s5
	call	mutex_unlock
	j	.L26
	.size	wbYuv_GetValidBuf, .-wbYuv_GetValidBuf
	.section	.rodata.str1.4
	.align	2
.LC9:
	.string	"%s: %s <%s:%u>: \033[40;31mnot support the scalerRatio = %d\033[0m\n"
	.align	2
.LC10:
	.string	"%s: %s <%s:%u>: wbBufSize = %d, wbBufWidth = %d, wbBufHeight = %d\n"
	.align	2
.LC11:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC for bufferNodes failed, size = %d\033[0m\n"
	.align	2
.LC12:
	.string	"%s: %s <%s:%u>: current crop top or left offset misalignment,forced 16 alignment.\n"
	.align	2
.LC13:
	.string	"%s: %s <%s:%u>: \033[40;31mcrop param error! crop_start=[%d,%d],crop_size=[%d,%d],src_sizet=[%d,%d]\n\033[0m\n"
	.align	2
.LC14:
	.string	"%s: %s <%s:%u>: \033[40;31merror:palloc roi Y buffer error, return -1\033[0m\n"
	.text
	.align	1
	.globl	wbYuv_InitMem
	.type	wbYuv_InitMem, @function
wbYuv_InitMem:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	ra,60(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	sw	s9,20(sp)
	sw	s10,16(sp)
	addi	s0,sp,64
	lw	a5,0(a0)
	bne	a5,zero,.L84
	lw	a5,8(a0)
	addi	a1,a1,15
	addi	a2,a2,15
	lw	s5,80(a0)
	lw	s6,84(a0)
	lw	s4,76(a0)
	andi	s2,a1,-16
	andi	s3,a2,-16
	bne	a5,zero,.L59
	li	a5,1
	sw	a5,8(a0)
	.align	1
.L59:
	lw	a5,16(a0)
	lui	s7,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s7)
	mv	s1,a0
	beq	a5,zero,.L60
	lw	a5,28(a0)
	addi	a5,a5,15
	andi	a5,a5,-16
	sw	a5,36(a0)
	lw	a5,32(a0)
	addi	a5,a5,15
	andi	a5,a5,-16
	.align	1
.L88:
	sw	a5,40(s1)
	j	.L61
	.align	1
.L60:
	lw	a5,12(a0)
	bne	a5,zero,.L62
	sw	s2,36(a0)
	sw	s3,40(a0)
	.align	1
.L61:
	lw	a6,36(s1)
	lw	a7,40(s1)
	li	a4,3
	mul	a5,a6,a7
	mul	a5,a5,a4
	srli	a5,a5,1
	sw	a5,44(s1)
	bgtu	a3,a4,.L67
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+44)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC10)
	lw	a1,12(a1)
	li	a4,254
	addi	a3,a3,%lo(.LANCHOR0+44)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L67:
	addi	a0,s1,64
	call	kernel_mutex_init
	lw	a4,8(s1)
	li	a5,24
	mul	a0,a5,a4
	mulhu	a5,a5,a4
	beq	a5,zero,.L70
	sw	zero,48(s1)
	.align	1
.L71:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s7)
	li	a5,6
	bgtu	a4,a5,.L89
	lw	a5,8(s1)
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,24
	lui	a3,%hi(.LANCHOR0+44)
	lui	a2,%hi(.LC0)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC11)
	mul	a5,a4,a5
	lw	a1,24(a1)
	li	a4,262
	addi	a3,a3,%lo(.LANCHOR0+44)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	j	.L90
	.align	1
.L62:
	bnec	a5,2,.L63
	srli	a5,s2,1
	sw	a5,36(a0)
	srli	a5,s3,1
	j	.L88
	.align	1
.L63:
	bnec	a5,3,.L64
	srli	a5,s2,2
	sw	a5,36(a0)
	srli	a5,s3,2
	j	.L88
	.align	1
.L64:
	bnec	a5,1,.L65
	srli	a5,s2,3
	sw	a5,36(a0)
	srli	a5,s3,3
	j	.L88
	.align	1
.L65:
	li	a4,6
	bleu	a3,a4,.L66
	.align	1
.L89:
	li	s4,-1
	.align	1
.L57:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
	lw	s8,24(sp)
	lw	s9,20(sp)
	lw	s10,16(sp)
	mv	a0,s4
	lw	s4,40(sp)
	addi	sp,sp,64
	jr	ra
	.align	1
.L66:
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+44)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC9)
	lw	a1,24(a1)
	li	a4,249
	addi	a3,a3,%lo(.LANCHOR0+44)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC9)
	.align	1
.L90:
	call	printk
	j	.L89
	.align	1
.L70:
	li	a1,4096
	addi	a1,a1,-576
	call	__kmalloc
	sw	a0,48(s1)
	beq	a0,zero,.L71
	lw	a5,16(s1)
	bne	a5,zero,.L74
	.align	1
.L77:
	li	s10,0
	li	s8,24
	addi	s9,s1,52
	.align	1
.L75:
	lw	a5,8(s1)
	bgtu	a5,s10,.L83
	li	a5,1
	sw	a5,0(s1)
	sw	a5,4(s1)
	.align	1
.L84:
	li	s4,0
	j	.L57
	.align	1
.L74:
	lw	a3,28(s1)
	bne	a3,s2,.L76
	lw	a5,32(s1)
	beq	a5,s3,.L77
	.align	1
.L76:
	lw	a4,20(s1)
	lw	a5,24(s1)
	or	a2,a4,a5
	andi	a2,a2,15
	beq	a2,zero,.L79
	andi	a3,a3,-16
	sw	a3,28(s1)
	lw	a3,32(s1)
	andi	a4,a4,-16
	andi	a5,a5,-16
	andi	a3,a3,-16
	sw	a4,20(s1)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s7)
	sw	a5,24(s1)
	sw	a3,32(s1)
	li	a5,3
	bgtu	a4,a5,.L79
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+44)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC12)
	lw	a1,12(a5)
	li	a4,276
	addi	a3,a3,%lo(.LANCHOR0+44)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC12)
	call	printk
	.align	1
.L79:
	lw	a5,20(s1)
	lw	a7,28(s1)
	add	a4,a5,a7
	bgtu	a4,s2,.L81
	lw	a4,24(s1)
	lw	a2,32(s1)
	add	a3,a4,a2
	bgtu	a3,s3,.L81
	li	a3,31
	ble	a7,a3,.L81
	ble	a2,a3,.L81
	bgtu	a5,s2,.L81
	bleu	a4,s3,.L77
	.align	1
.L81:
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s7)
	li	a4,6
	li	s4,3
	bgtu	a3,a4,.L57
	sw	s3,8(sp)
	sw	s2,4(sp)
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	lw	a4,32(s1)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	sw	a4,0(sp)
	lui	a3,%hi(.LANCHOR0+44)
	lw	a6,24(s1)
	lw	a1,24(a1)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC13)
	li	a4,287
	addi	a3,a3,%lo(.LANCHOR0+44)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC13)
	call	printk
	j	.L57
	.align	1
.L83:
	mul	s2,s10,s8
	lw	a5,48(s1)
	lw	a1,44(s1)
	mv	a3,s6
	mv	a2,s5
	mv	a0,s4
	add	s2,a5,s2
	call	__EncAdapterMemPalloc
	mv	s3,a0
	bne	a0,zero,.L82
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s7)
	li	a5,6
	bgtu	a4,a5,.L89
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a5)
	lui	a3,%hi(.LANCHOR0+44)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC14)
	li	a4,304
	addi	a3,a3,%lo(.LANCHOR0+44)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC14)
	call	printk
	j	.L89
	.align	1
.L82:
	lw	a2,44(s1)
	li	a1,128
	call	memset
	lw	a2,44(s1)
	mv	a1,s3
	mv	a0,s4
	call	__EncAdapterMemFlushCache
	mv	a1,s3
	mv	a0,s4
	call	__EncAdapterMemGetPhysicAddress
	sw	s3,0(s2)
	lw	a5,40(s1)
	lw	a4,36(s1)
	sw	a0,8(s2)
	mul	a4,a4,a5
	mv	a1,s2
	addi	s10,s10,1
	add	s3,s3,a4
	sw	s3,4(s2)
	lw	a5,36(s1)
	lw	a4,40(s1)
	mul	a5,a5,a4
	add	a5,a5,a0
	mv	a0,s9
	sw	a5,12(s2)
	call	enqueueBuf
	j	.L75
	.size	wbYuv_InitMem, .-wbYuv_InitMem
	.align	1
	.globl	wbYuv_Destroy
	.type	wbYuv_Destroy, @function
wbYuv_Destroy:
	lw	a5,0(a0)
	beq	a5,zero,.L107
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s6,0(sp)
	sw	ra,28(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	addi	s0,sp,32
	lw	s3,80(a0)
	lw	s4,84(a0)
	lw	s5,76(a0)
	mv	s1,a0
	li	s2,0
	li	s6,24
	.align	1
.L93:
	lw	a5,8(s1)
	lw	a0,48(s1)
	bltu	s2,a5,.L95
	beq	a0,zero,.L96
	call	kfree
	.align	1
.L96:
	mv	a0,s1
	li	a2,88
	li	a1,0
	call	memset
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	lw	s6,0(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L95:
	mul	a5,s2,s6
	add	a5,a0,a5
	lw	a1,0(a5)
	beq	a1,zero,.L94
	mv	a3,s4
	mv	a2,s3
	mv	a0,s5
	call	__EncAdapterMemPfree
	.align	1
.L94:
	addi	s2,s2,1
	j	.L93
	.align	1
.L107:
	ret
	.size	wbYuv_Destroy, .-wbYuv_Destroy
	.section	.rodata.str1.4
	.align	2
.LC15:
	.string	"/tmp/wbYuv_%dx%d.yuv"
	.align	2
.LC16:
	.string	"%s: %s <%s:%u>: save file name = %s\n"
	.align	2
.LC17:
	.string	"%s: %s <%s:%u>: \033[40;31mthe_123, pAddrVirY == NULL !!!\033[0m\n"
	.align	2
.LC18:
	.string	"%s: %s <%s:%u>: wbBufWidth = %d, wbBufWidth = %d\n"
	.text
	.align	1
	.globl	wbYuv_SaveWbYuv
	.type	wbYuv_SaveWbYuv, @function
wbYuv_SaveWbYuv:
	addi	sp,sp,-160
	sw	s0,152(sp)
	sw	s1,148(sp)
	sw	ra,156(sp)
	sw	s2,144(sp)
	sw	s3,140(sp)
	sw	s4,136(sp)
	sw	s5,132(sp)
	sw	s6,128(sp)
	addi	s0,sp,160
	lw	a5,60(a0)
	mv	s1,a0
	beq	a5,zero,.L111
	addi	s3,a0,64
	lw	s6,76(a0)
	mv	a0,s3
	call	mutex_lock
	lw	s2,60(s1)
	beq	s2,zero,.L112
	lw	a5,20(s2)
	sw	a5,60(s1)
	sw	zero,20(s2)
	.align	1
.L112:
	mv	a0,s3
	call	mutex_unlock
	beq	s2,zero,.L110
	lw	s4,0(s2)
	lui	s5,%hi(CDC_GLOBAL_LOG_LEVEL)
	beq	s4,zero,.L114
	lw	a3,40(s1)
	lw	a2,36(s1)
	lui	a1,%hi(.LC15)
	addi	a1,a1,%lo(.LC15)
	addi	a0,s0,-160
	call	sprintf
	lw	a2,44(s1)
	mv	a1,s4
	mv	a0,s6
	call	__EncAdapterMemFlushCache
	lw	a1,44(s1)
	addi	a4,s0,-160
	li	a3,0
	li	a2,0
	mv	a0,s4
	call	kernel_write_file
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	li	a5,3
	bgtu	a4,a5,.L116
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+60)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC16)
	lw	a1,12(a1)
	addi	a5,s0,-160
	li	a4,370
	addi	a3,a3,%lo(.LANCHOR0+60)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC16)
	call	printk
	.align	1
.L116:
	mv	a0,s3
	call	mutex_lock
	addi	a0,s1,52
	mv	a1,s2
	call	enqueueBuf
	mv	a0,s3
	call	mutex_unlock
	.align	1
.L111:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,3
	bgtu	a4,a5,.L110
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+60)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC18)
	lw	a6,40(s1)
	lw	a5,36(s1)
	lw	a1,12(a1)
	li	a4,380
	addi	a3,a3,%lo(.LANCHOR0+60)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC18)
	call	printk
	.align	1
.L110:
	lw	ra,156(sp)
	lw	s0,152(sp)
	lw	s1,148(sp)
	lw	s2,144(sp)
	lw	s3,140(sp)
	lw	s4,136(sp)
	lw	s5,132(sp)
	lw	s6,128(sp)
	addi	sp,sp,160
	jr	ra
	.align	1
.L114:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	li	a5,6
	bgtu	a4,a5,.L116
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a5)
	lui	a3,%hi(.LANCHOR0+60)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC17)
	li	a4,373
	addi	a3,a3,%lo(.LANCHOR0+60)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC17)
	call	printk
	j	.L116
	.size	wbYuv_SaveWbYuv, .-wbYuv_SaveWbYuv
	.align	1
	.globl	EntropyCheckReplaceFlag
	.type	EntropyCheckReplaceFlag, @function
EntropyCheckReplaceFlag:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	li	a5,3
	bleu	a2,a5,.L126
	addi	a5,a1,-3
	add	a5,a5,a2
	.align	1
.L129:
	lbu	a4,0(a1)
	bne	a4,zero,.L128
	lbu	a4,1(a1)
	bne	a4,zero,.L128
	lbu	a4,2(a1)
	bne	a4,zero,.L128
	sb	a0,2(a1)
	.align	1
.L128:
	addi	a1,a1,1
	bne	a1,a5,.L129
	.align	1
.L126:
	lw	s0,12(sp)
	addi	sp,sp,16
	jr	ra
	.size	EntropyCheckReplaceFlag, .-EntropyCheckReplaceFlag
	.align	1
	.globl	EntropyCopyData
	.type	EntropyCopyData, @function
EntropyCopyData:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	ra,28(sp)
	sw	s5,4(sp)
	addi	s0,sp,32
	mv	s4,a0
	lw	a0,12(a2)
	lw	a5,4(a2)
	add	s3,a0,a1
	mv	s2,a1
	mv	s1,a2
	bleu	a5,s3,.L133
	mv	a2,a1
	mv	a1,s4
	call	memcpy
	lw	a5,12(s1)
	add	a5,a5,s2
	sw	a5,12(s1)
	.align	1
.L134:
	lw	a5,20(s1)
	lw	ra,28(sp)
	add	s2,s2,a5
	sw	s2,20(s1)
	lw	s0,24(sp)
	slli	s2,s2,3
	sw	s2,16(s1)
	lw	s3,12(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L133:
	sub	s5,a5,a0
	mv	a2,s5
	mv	a1,s4
	sub	s3,s3,a5
	call	memcpy
	lw	a0,0(s1)
	mv	a2,s3
	add	a1,s4,s5
	call	memcpy
	lw	a5,0(s1)
	add	s3,a5,s3
	sw	s3,12(s1)
	j	.L134
	.size	EntropyCopyData, .-EntropyCopyData
	.align	1
	.globl	EntropyPutByte
	.type	EntropyPutByte, @function
EntropyPutByte:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	beq	a0,zero,.L137
	lw	a5,12(a2)
	lw	a4,8(a2)
	li	a3,3
	sub	a4,a5,a4
	ble	a4,a3,.L137
	lbu	a4,-3(a5)
	bne	a4,zero,.L137
	lbu	a4,-2(a5)
	bne	a4,zero,.L137
	lbu	a4,-1(a5)
	bne	a4,zero,.L138
	sb	a0,-1(a5)
	lw	a5,12(a2)
	sb	zero,0(a5)
	.align	1
.L147:
	lw	a5,12(a2)
	lw	a4,4(a2)
	addi	a5,a5,1
	bltu	a5,a4,.L140
	lw	a5,0(a2)
	.align	1
.L140:
	sw	a5,12(a2)
	.align	1
.L137:
	lw	a5,12(a2)
	sb	a1,0(a5)
	lw	a5,12(a2)
	lw	a4,4(a2)
	addi	a5,a5,1
	bltu	a5,a4,.L141
	lw	a5,0(a2)
	.align	1
.L141:
	sw	a5,12(a2)
	lw	a5,20(a2)
	lw	s0,12(sp)
	addi	a5,a5,1
	sw	a5,20(a2)
	slli	a5,a5,3
	sw	a5,16(a2)
	addi	sp,sp,16
	jr	ra
	.align	1
.L138:
	bne	a4,a0,.L137
	sb	a4,0(a5)
	j	.L147
	.size	EntropyPutByte, .-EntropyPutByte
	.align	1
	.globl	EntropyPutBits
	.type	EntropyPutBits, @function
EntropyPutBits:
	beq	a2,zero,.L154
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	call	EntropyPutBits.part.0
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L154:
	ret
	.size	EntropyPutBits, .-EntropyPutBits
	.align	1
	.type	EntropyPutBits.part.0, @function
EntropyPutBits.part.0:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a4,a1
	beq	a0,zero,.L158
	lw	a5,12(a3)
	lw	a1,8(a3)
	li	a6,3
	sub	a1,a5,a1
	ble	a1,a6,.L158
	lbu	a1,-3(a5)
	bne	a1,zero,.L158
	lbu	a1,-2(a5)
	bne	a1,zero,.L158
	lbu	a1,-1(a5)
	bne	a1,zero,.L160
	sb	a0,-1(a5)
	lw	a5,12(a3)
	sb	zero,0(a5)
	.align	1
.L174:
	lw	a5,12(a3)
	lw	a1,4(a3)
	addi	a5,a5,1
	bltu	a5,a1,.L162
	lw	a5,0(a3)
	.align	1
.L162:
	sw	a5,12(a3)
	lw	a5,16(a3)
	addi	a5,a5,8
	sw	a5,16(a3)
	.align	1
.L158:
	lw	a5,16(a3)
	andi	a1,a5,7
	li	a5,8
	sub	a5,a5,a1
	lw	a1,12(a3)
	bnec	a5,8,.L163
	sb	zero,0(a1)
	.align	1
.L164:
	bge	a5,a2,.L168
	sub	a6,a2,a5
	sra	a2,a4,a6
	sll	a1,a2,a6
	sub	a1,a4,a1
	mv	a4,a2
	mv	a2,a5
	.align	1
.L165:
	lw	a7,12(a3)
	sub	t1,a5,a2
	sll	a4,a4,t1
	lbu	t1,0(a7)
	add	a4,a4,t1
	sb	a4,0(a7)
	lw	a4,16(a3)
	add	a4,a2,a4
	sw	a4,16(a3)
	bne	a5,a2,.L166
	lw	a5,12(a3)
	lw	a2,4(a3)
	addi	a5,a5,1
	bltu	a5,a2,.L167
	lw	a5,0(a3)
	.align	1
.L167:
	sw	a5,12(a3)
	.align	1
.L166:
	addi	a4,a4,7
	srli	a4,a4,3
	mv	a2,a6
	sw	a4,20(a3)
	call	EntropyPutBits
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L160:
	bne	a1,a0,.L158
	sb	a0,0(a5)
	j	.L174
	.align	1
.L163:
	lbu	a6,0(a1)
	sra	a6,a6,a5
	sb	a6,0(a1)
	lw	a6,12(a3)
	lbu	a1,0(a6)
	sll	a1,a1,a5
	sb	a1,0(a6)
	j	.L164
	.align	1
.L168:
	li	a1,0
	li	a6,0
	j	.L165
	.size	EntropyPutBits.part.0, .-EntropyPutBits.part.0
	.align	1
	.globl	EntropyVlcUE
	.type	EntropyVlcUE, @function
EntropyVlcUE:
	addi	sp,sp,-16
	sw	s0,8(sp)
	mv	a3,a1
	addi	s0,sp,16
	addi	a1,a0,1
	sw	ra,12(sp)
	srli	a5,a1,1
	li	a2,0
	.align	1
.L176:
	beq	a5,zero,.L177
	addi	a2,a2,1
	srli	a5,a5,1
	bnec	a2,33,.L176
	.align	1
.L177:
	slli	a2,a2,1
	addi	a2,a2,1
	li	a0,1
	call	EntropyPutBits
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	EntropyVlcUE, .-EntropyVlcUE
	.align	1
	.globl	EntropyVlcSE
	.type	EntropyVlcSE, @function
EntropyVlcSE:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a3,a1
	bgt	a0,zero,.L184
	neg	a0,a0
	slli	a0,a0,1
	li	a1,1
	.align	1
.L185:
	srli	a5,a0,1
	li	a2,0
	.align	1
.L186:
	beq	a5,zero,.L187
	addi	a2,a2,1
	srli	a5,a5,1
	bnec	a2,33,.L186
	.align	1
.L187:
	slli	a2,a2,1
	add	a1,a1,a0
	addi	a2,a2,1
	li	a0,1
	call	EntropyPutBits
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L184:
	slli	a0,a0,1
	li	a1,0
	j	.L185
	.size	EntropyVlcSE, .-EntropyVlcSE
	.align	1
	.globl	EntropyTrailingBits
	.type	EntropyTrailingBits, @function
EntropyTrailingBits:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	sw	s2,16(sp)
	sw	ra,28(sp)
	mv	a3,a0
	li	a2,1
	sw	a0,-20(s0)
	li	a1,1
	li	a0,1
	call	EntropyPutBits.part.0
	lw	a3,-20(s0)
	li	s1,8
	lw	s2,16(a3)
	andi	a2,s2,7
	sub	s1,s1,a2
	beqc	s1,8,.L194
	mv	a2,s1
	li	a1,0
	li	a0,1
	add	s2,s2,s1
	call	EntropyPutBits
	.align	1
.L194:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	mv	a0,s2
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
	.size	EntropyTrailingBits, .-EntropyTrailingBits
	.section	.rodata.str1.4
	.align	2
.LC19:
	.string	"%s: %s <%s:%u>: EntropySeek: seek_len:%d, max_len:%d, can not seek!\n"
	.text
	.align	1
	.globl	EntropySeek
	.type	EntropySeek, @function
EntropySeek:
	lw	a5,20(a2)
	add	a5,a0,a5
	blt	a5,zero,.L200
	ble	a5,a1,.L201
	.align	1
.L200:
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,5
	bgtu	a3,a4,.L207
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a6,a1
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,20(a1)
	lui	a3,%hi(.LANCHOR0+76)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC19)
	li	a4,594
	addi	a3,a3,%lo(.LANCHOR0+76)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC19)
	call	printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L201:
	lw	a3,12(a2)
	lw	a1,4(a2)
	add	a4,a3,a0
	lw	a6,0(a2)
	bltu	a4,a1,.L203
	sub	a4,a4,a1
	add	a4,a6,a4
	.align	1
.L205:
	sw	a5,20(a2)
	slli	a5,a5,3
	sw	a4,12(a2)
	sw	a5,16(a2)
	ret
	.align	1
.L203:
	bgeu	a4,a6,.L205
	sub	a3,a3,a0
	sub	a3,a3,a6
	add	a4,a1,a3
	j	.L205
	.align	1
.L207:
	ret
	.size	EntropySeek, .-EntropySeek
	.align	1
	.globl	Str2Hex
	.type	Str2Hex, @function
Str2Hex:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	beq	a0,zero,.L217
	beq	a1,zero,.L211
	li	a5,8
	bleu	a1,a5,.L212
	li	a1,8
	.align	1
.L212:
	addi	a1,a1,-1
	slli	a3,a1,2
	li	t1,9
	li	a1,0
	li	a6,5
	li	a7,-4
	.align	1
.L216:
	lbu	a4,0(a0)
	addi	a5,a4,-48
	andi	a2,a5,0xff
	mv	a5,a2
	bleu	a2,t1,.L214
	addi	a5,a4,-65
	andi	a5,a5,0xff
	bgtu	a5,a6,.L215
	addi	a5,a4,-55
	.align	1
.L224:
	andi	a5,a5,0xff
	.align	1
.L214:
	sll	a5,a5,a3
	addi	a3,a3,-4
	add	a1,a1,a5
	addi	a0,a0,1
	bne	a3,a7,.L216
	.align	1
.L211:
	lw	s0,12(sp)
	mv	a0,a1
	addi	sp,sp,16
	jr	ra
	.align	1
.L215:
	addi	a2,a4,-97
	andi	a2,a2,0xff
	li	a5,0
	bgtu	a2,a6,.L214
	addi	a5,a4,-87
	j	.L224
	.align	1
.L217:
	li	a1,0
	j	.L211
	.size	Str2Hex, .-Str2Hex
	.section	.rodata.str1.4
	.align	2
.LC20:
	.string	"4%x"
	.align	2
.LC21:
	.string	"89ab"
	.align	2
.LC22:
	.string	"%c%x"
	.align	2
.LC23:
	.string	"%02x"
	.text
	.align	1
	.globl	GetStrUuid
	.type	GetStrUuid, @function
GetStrUuid:
	addi	sp,sp,-64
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
	lui	s3,%hi(.LC21)
	sw	ra,60(sp)
	mv	s1,a0
	li	s2,0
	li	s4,15
	lui	s6,%hi(.LC20)
	lui	s7,%hi(.LC23)
	addi	s3,s3,%lo(.LC21)
	lui	s8,%hi(.LC22)
	li	s5,9
	li	s9,1
	.align	1
.L233:
	call	get_random_number
	mv	a2,a0
	beqc	s2,6,.L226
	beqc	s2,8,.L227
	addi	a1,s7,%lo(.LC23)
	j	.L237
	.align	1
.L226:
	rem	a2,a0,s4
	addi	a1,s6,%lo(.LC20)
	.align	1
.L237:
	mv	a0,s1
	call	sprintf
	j	.L229
	.align	1
.L227:
	sw	a0,-52(s0)
	call	get_random_number
	lw	a2,-52(s0)
	andi	a0,a0,3
	rem	a3,a2,s4
	add	a0,a0,s3
	lbu	a2,0(a0)
	addi	a1,s8,%lo(.LC22)
	mv	a0,s1
	call	sprintf
	.align	1
.L229:
	bgtu	s2,s5,.L230
	sll	a5,s9,s2
	andi	a5,a5,680
	bne	a5,zero,.L231
	.align	1
.L230:
	addi	s1,s1,2
	.align	1
.L232:
	addi	s2,s2,1
	bnec	s2,16,.L233
	lw	ra,60(sp)
	lw	s0,56(sp)
	sb	zero,0(s1)
	lw	s2,48(sp)
	lw	s1,52(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
	lw	s8,24(sp)
	lw	s9,20(sp)
	addi	sp,sp,64
	jr	ra
	.align	1
.L231:
	li	a5,45
	sb	a5,2(s1)
	addi	s1,s1,3
	j	.L232
	.size	GetStrUuid, .-GetStrUuid
	.align	1
	.globl	GetHexUuid
	.type	GetHexUuid, @function
GetHexUuid:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	mv	s1,a0
	mv	s3,a1
	li	s2,0
	.align	1
.L241:
	li	a1,2
	mv	a0,s1
	call	Str2Hex
	add	a5,s3,s2
	sb	a0,0(a5)
	lbu	a5,2(s1)
	beqc	a5,45,.L239
	addi	s1,s1,2
	.align	1
.L240:
	addi	s2,s2,1
	bnec	s2,16,.L241
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L239:
	addi	s1,s1,3
	j	.L240
	.size	GetHexUuid, .-GetHexUuid
	.align	1
	.globl	MorphologOpen3x3
	.type	MorphologOpen3x3, @function
MorphologOpen3x3:
	addi	sp,sp,-112
	sw	s0,104(sp)
	sw	s1,100(sp)
	addi	s0,sp,112
	sw	s2,96(sp)
	sw	s3,92(sp)
	sw	s4,88(sp)
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	sw	s8,72(sp)
	sw	ra,108(sp)
	mv	s3,a2
	addi	s2,a2,-1
	not	a2,a3
	sw	a2,-84(s0)
	neg	a2,a3
	sw	a2,-80(s0)
	li	a2,1
	mv	s8,a1
	sw	a2,-64(s0)
	sub	a1,a2,a3
	addi	a2,a3,-1
	sw	a2,-60(s0)
	mul	a2,a3,a4
	sw	a1,-76(s0)
	li	a1,-1
	addi	s1,a3,1
	sw	a1,-72(s0)
	mv	s7,a0
	li	a1,0
	mv	a0,s8
	sub	s5,a3,s2
	sw	a5,-104(s0)
	sw	a3,-56(s0)
	sw	a2,-100(s0)
	mv	s6,a6
	addi	s4,a4,-1
	sw	zero,-68(s0)
	sw	s1,-52(s0)
	call	memset
	lw	a2,-100(s0)
	lw	a5,-104(s0)
	mv	a3,s1
	li	a0,1
	li	t1,1
	addi	t4,s3,-2
	.align	1
.L245:
	blt	a0,s4,.L262
	li	a1,0
	mv	a0,s7
	call	memset
	li	a1,1
	li	a7,1
	addi	s3,s3,-2
	.align	1
.L253:
	blt	a1,s4,.L263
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
	addi	sp,sp,112
	jr	ra
	.align	1
.L249:
	add	t3,s7,a4
	lbu	a1,0(t3)
	beq	a1,zero,.L246
	addi	a1,s0,-84
	li	a6,0
	.align	1
.L248:
	lw	a7,0(a1)
	add	a7,t3,a7
	lbu	a7,0(a7)
	add	a6,a6,a7
	blt	a6,a5,.L247
	add	a1,s8,a4
	sb	t1,0(a1)
	.align	1
.L246:
	addi	a4,a4,1
	.align	1
.L252:
	add	a1,t5,a4
	bgt	s2,a1,.L249
	li	a4,0
	ble	s2,zero,.L251
	mv	a4,t4
	.align	1
.L251:
	add	a4,a4,s5
	add	a3,a3,a4
	addi	a0,a0,1
	j	.L245
	.align	1
.L247:
	addi	a1,a1,4
	addi	t6,s0,-48
	bne	a1,t6,.L248
	j	.L246
	.align	1
.L262:
	mv	a4,a3
	sub	t5,t1,a3
	j	.L252
	.align	1
.L258:
	addi	a5,s0,-84
	mv	a2,a5
	li	a0,0
	add	t3,s8,a3
	.align	1
.L257:
	lw	a6,0(a2)
	add	a6,t3,a6
	lbu	a6,0(a6)
	add	a0,a0,a6
	blt	a0,s6,.L254
	add	a3,s7,a3
	.align	1
.L255:
	lw	a2,0(a5)
	addi	a0,s0,-48
	add	a2,a3,a2
	addi	a5,a5,4
	sb	a7,0(a2)
	bne	a5,a0,.L255
	.align	1
.L256:
	addi	a4,a4,1
	.align	1
.L261:
	add	a3,t1,a4
	blt	a4,s2,.L258
	li	a5,0
	ble	s2,zero,.L260
	mv	a5,s3
	.align	1
.L260:
	add	a5,a5,s5
	add	s1,s1,a5
	addi	a1,a1,1
	j	.L253
	.align	1
.L254:
	addi	a2,a2,4
	addi	t0,s0,-48
	bne	a2,t0,.L257
	j	.L256
	.align	1
.L263:
	li	a4,1
	addi	t1,s1,-1
	j	.L261
	.size	MorphologOpen3x3, .-MorphologOpen3x3
	.section	.rodata.str1.4
	.align	2
.LC24:
	.string	"%s: %s <%s:%u>: Notice: %s is %d, but its suggested value is %d !\n"
	.text
	.align	1
	.globl	CheckSetParamInt
	.type	CheckSetParamInt, @function
CheckSetParamInt:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a7,0(a0)
	lw	a6,0(a1)
	mv	s1,a0
	mv	s2,a1
	beq	a7,a6,.L272
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,5
	bgtu	a3,a4,.L272
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	mv	a5,a2
	lui	a3,%hi(.LANCHOR0+88)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC24)
	lw	a1,20(a1)
	li	a4,778
	addi	a3,a3,%lo(.LANCHOR0+88)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC24)
	call	printk
	.align	1
.L272:
	lw	a5,0(s2)
	lw	ra,12(sp)
	lw	s0,8(sp)
	sw	a5,0(s1)
	lw	s2,0(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	CheckSetParamInt, .-CheckSetParamInt
	.align	1
	.globl	CheckSetParamChar
	.type	CheckSetParamChar, @function
CheckSetParamChar:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lbu	a7,0(a0)
	lbu	a6,0(a1)
	mv	s1,a0
	mv	s2,a1
	beq	a7,a6,.L275
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,5
	bgtu	a3,a4,.L275
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	mv	a5,a2
	lui	a3,%hi(.LANCHOR0+108)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC24)
	lw	a1,20(a1)
	li	a4,785
	addi	a3,a3,%lo(.LANCHOR0+108)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC24)
	call	printk
	.align	1
.L275:
	lbu	a5,0(s2)
	lw	ra,12(sp)
	lw	s0,8(sp)
	sb	a5,0(s1)
	lw	s2,0(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	CheckSetParamChar, .-CheckSetParamChar
	.globl	__nesf2
	.globl	__extendsfdf2
	.section	.rodata.str1.4
	.align	2
.LC25:
	.string	"%s: %s <%s:%u>: Notice: %s is %f, but its suggested value is %f !\n"
	.text
	.align	1
	.globl	CheckSetParamFloat
	.type	CheckSetParamFloat, @function
CheckSetParamFloat:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s6,32(sp)
	sw	ra,60(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	addi	s0,sp,64
	mv	s1,a0
	mv	s2,a1
	lw	s3,0(a0)
	lw	s4,0(a1)
	mv	a0,s3
	mv	a1,s4
	mv	s6,a2
	call	__nesf2
	beq	a0,zero,.L278
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	bgtu	a4,a5,.L278
	mv	a0,s4
	call	__extendsfdf2
	lui	a4,%hi(CDC_LOG_LEVEL_NAME)
	addi	a4,a4,%lo(CDC_LOG_LEVEL_NAME)
	sw	a0,-40(s0)
	mv	a0,s3
	sw	a1,-36(s0)
	lw	s4,20(a4)
	call	__extendsfdf2
	lui	s5,%hi(.LANCHOR0+128)
	lui	a2,%hi(.LC0)
	sw	a0,0(sp)
	lw	a6,-40(s0)
	lui	a0,%hi(.LC25)
	lw	a7,-36(s0)
	sw	a1,4(sp)
	mv	a5,s6
	li	a4,792
	addi	a3,s5,%lo(.LANCHOR0+128)
	addi	a2,a2,%lo(.LC0)
	mv	a1,s4
	addi	a0,a0,%lo(.LC25)
	call	printk
	.align	1
.L278:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	a5,0(s2)
	sw	a5,0(s1)
	lw	s2,48(sp)
	lw	s1,52(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	addi	sp,sp,64
	jr	ra
	.size	CheckSetParamFloat, .-CheckSetParamFloat
	.align	1
	.globl	ReadSramVal
	.type	ReadSramVal, @function
ReadSramVal:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	addi	a5,a0,224
	sw	a1,0(a5)
	lw	s0,12(sp)
	addi	a0,a0,228
	lw	a0,0(a0)
	addi	sp,sp,16
	jr	ra
	.size	ReadSramVal, .-ReadSramVal
	.align	1
	.globl	vcuUtil_ReleaseRegBuf
	.type	vcuUtil_ReleaseRegBuf, @function
vcuUtil_ReleaseRegBuf:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	addi	s0,sp,48
	sw	ra,44(sp)
	mv	s1,a0
	mv	a0,a1
	lw	a1,68(s1)
	mv	s2,a2
	mv	s3,a3
	beq	a1,zero,.L285
	sw	a0,-36(s0)
	call	__EncAdapterMemPfree
	lw	a0,-36(s0)
	sw	zero,68(s1)
	sw	zero,76(s1)
	sw	zero,92(s1)
	.align	1
.L285:
	lw	a1,72(s1)
	beq	a1,zero,.L286
	mv	a3,s3
	mv	a2,s2
	call	__EncAdapterMemPfree
	sw	zero,72(s1)
	sw	zero,80(s1)
	.align	1
.L286:
	lw	a0,184(s1)
	sw	zero,92(s1)
	beq	a0,zero,.L287
	call	kfree
	sw	zero,184(s1)
	.align	1
.L287:
	lw	a0,200(s1)
	sw	zero,188(s1)
	sw	zero,192(s1)
	beq	a0,zero,.L288
	call	kfree
	sw	zero,200(s1)
	.align	1
.L288:
	lw	ra,44(sp)
	lw	s0,40(sp)
	sw	zero,204(s1)
	sw	zero,208(s1)
	lw	s2,32(sp)
	lw	s1,36(sp)
	lw	s3,28(sp)
	addi	sp,sp,48
	jr	ra
	.size	vcuUtil_ReleaseRegBuf, .-vcuUtil_ReleaseRegBuf
	.section	.rodata.str1.4
	.align	2
.LC26:
	.string	"%s: %s <%s:%u>: \033[40;31mpEncppSramBuf malloc failed!\033[0m\n"
	.align	2
.LC27:
	.string	"%s: %s <%s:%u>: \033[40;31mpEncoder0SramBuf malloc failed!\033[0m\n"
	.align	2
.LC28:
	.string	"%s: %s <%s:%u>: \033[40;31mpInputFrameRegBufVirAddr malloc failed!\033[0m\n"
	.align	2
.LC29:
	.string	"%s: %s <%s:%u>: \033[40;31mMUTEX_INIT failed.\033[0m\n"
	.text
	.align	1
	.globl	vcuUtil_CreateRegBuf
	.type	vcuUtil_CreateRegBuf, @function
vcuUtil_CreateRegBuf:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	ra,44(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s7,12(sp)
	sw	s8,8(sp)
	li	a4,1103163392
	addi	s0,sp,48
	addi	a5,a0,128
	mv	s5,a2
	addi	a2,a4,-1536
	sw	a2,40(a5)
	mv	s6,a3
	addi	a2,a4,-1280
	addi	a3,a4,-768
	addi	a4,a4,-1024
	sw	a3,36(a5)
	sw	a2,44(a5)
	sw	a4,48(a5)
	sw	a3,52(a5)
	lw	a5,56(a5)
	mv	s1,a0
	mv	s4,a1
	bne	a5,zero,.L303
	lui	a5,%hi(kmalloc_caches)
	addi	a5,a5,%lo(kmalloc_caches)
	lw	a0,44(a5)
	li	a1,4096
	addi	a1,a1,-576
	call	kmem_cache_alloc
	sw	a0,184(s1)
	bne	a0,zero,.L303
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L305
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC26)
	lw	a1,24(a5)
	li	a4,950
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC26)
	.align	1
.L328:
	call	printk
	.align	1
.L305:
	mv	a0,s1
	mv	a3,s6
	mv	a2,s5
	mv	a1,s4
	li	s1,-1
	call	vcuUtil_ReleaseRegBuf
	j	.L302
	.align	1
.L303:
	lw	a0,184(s1)
	li	a2,1280
	li	a1,0
	call	memset
	li	a5,1280
	sw	a5,188(s1)
	sw	zero,192(s1)
	lw	a5,152(s1)
	beqc	a5,4,.L306
	li	s2,80
	bnec	a5,1,.L307
	li	s2,4096
	addi	s2,s2,-2048
	.align	1
.L307:
	lw	a5,200(s1)
	bne	a5,zero,.L308
	li	a1,4096
	addi	a1,a1,-576
	mv	a0,s2
	call	__kmalloc
	sw	a0,200(s1)
	bne	a0,zero,.L308
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L305
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC27)
	lw	a1,24(a5)
	li	a4,968
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC27)
	j	.L328
	.align	1
.L308:
	lw	a0,200(s1)
	mv	a2,s2
	li	a1,0
	call	memset
	sw	s2,204(s1)
	sw	zero,208(s1)
	.align	1
.L306:
	lw	a4,204(s1)
	lw	a5,188(s1)
	add	a5,a5,a4
	addi	a2,a5,536
	lw	a4,152(s1)
	beqc	a4,4,.L310
	addi	a2,a5,1048
	beqc	a4,1,.L310
	addi	a2,a5,1472
	beq	a4,zero,.L310
	addi	a2,a5,1432
	.align	1
.L310:
	addi	a2,a2,71
	andi	s2,a2,-64
	addi	s3,s1,68
	addi	s8,s1,76
	sw	s2,92(s1)
	.align	1
.L315:
	lw	a5,0(s3)
	bne	a5,zero,.L313
	mv	a3,s6
	mv	a2,s5
	mv	a1,s2
	mv	a0,s4
	call	__EncAdapterMemNoCachePalloc
	mv	s7,a0
	bne	a0,zero,.L314
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L305
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC28)
	lw	a1,24(a5)
	li	a4,1006
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC28)
	j	.L328
	.align	1
.L314:
	mv	a2,s2
	li	a1,0
	call	memset
	mv	a1,s7
	mv	a0,s4
	call	__EncAdapterMemGetPhysicAddress
	sw	s7,0(s3)
	sw	a0,8(s3)
	.align	1
.L313:
	addi	s3,s3,4
	bne	s8,s3,.L315
	mv	a0,s1
	call	kernel_mutex_init
	mv	s1,a0
	beq	a0,zero,.L302
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,0
	bgtu	a4,a5,.L302
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC29)
	lw	a1,24(a5)
	li	a4,1018
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC29)
	call	printk
	.align	1
.L302:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	lw	s8,8(sp)
	mv	a0,s1
	lw	s1,36(sp)
	addi	sp,sp,48
	jr	ra
	.size	vcuUtil_CreateRegBuf, .-vcuUtil_CreateRegBuf
	.align	1
	.globl	vcuUtil_InitFrameRegBuf
	.type	vcuUtil_InitFrameRegBuf, @function
vcuUtil_InitFrameRegBuf:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	s1,a0
	lw	a0,184(a0)
	beq	a0,zero,.L330
	lw	a2,188(s1)
	li	a1,0
	call	memset
	.align	1
.L330:
	lw	a0,200(s1)
	sw	zero,192(s1)
	beq	a0,zero,.L331
	lw	a2,204(s1)
	li	a1,0
	call	memset
	.align	1
.L331:
	lw	ra,12(sp)
	lw	s0,8(sp)
	sw	zero,208(s1)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	vcuUtil_InitFrameRegBuf, .-vcuUtil_InitFrameRegBuf
	.section	.rodata.str1.4
	.align	2
.LC30:
	.string	"%s: %s <%s:%u>: \033[40;31merror: buffer overflow\033[0m\n"
	.text
	.align	1
	.globl	vcuUtil_WriteEncppSramVal
	.type	vcuUtil_WriteEncppSramVal, @function
vcuUtil_WriteEncppSramVal:
	lw	a5,192(a0)
	lw	a4,188(a0)
	addi	a3,a5,16
	bleu	a3,a4,.L340
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L343
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a5)
	lui	a3,%hi(.LANCHOR0+172)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC30)
	li	a4,1081
	addi	a3,a3,%lo(.LANCHOR0+172)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC30)
	call	printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L340:
	addi	a0,a0,128
	lw	a3,56(a0)
	lw	a4,40(a0)
	addi	a6,a5,1
	sw	a6,64(a0)
	lea.w	a5,a3,a5
	addi	a4,a4,224
	sw	a4,0(a5)
	lw	a5,64(a0)
	lw	a4,56(a0)
	addi	a3,a5,1
	sw	a3,64(a0)
	lea.w	a5,a4,a5
	sw	a1,0(a5)
	lw	a5,64(a0)
	lw	a3,56(a0)
	lw	a4,40(a0)
	addi	a1,a5,1
	sw	a1,64(a0)
	lea.w	a5,a3,a5
	addi	a4,a4,228
	sw	a4,0(a5)
	lw	a5,64(a0)
	lw	a4,56(a0)
	addi	a3,a5,1
	sw	a3,64(a0)
	lea.w	a5,a4,a5
	sw	a2,0(a5)
	ret
	.align	1
.L343:
	ret
	.size	vcuUtil_WriteEncppSramVal, .-vcuUtil_WriteEncppSramVal
	.section	.rodata.str1.4
	.align	2
.LC31:
	.string	"%s: %s <%s:%u>: \033[40;31merror: buffer overflow: %d, %d\033[0m\n"
	.text
	.align	1
	.globl	vcuUtil_WriteEncoder0SramVal
	.type	vcuUtil_WriteEncoder0SramVal, @function
vcuUtil_WriteEncoder0SramVal:
	lw	a4,208(a0)
	lw	a6,204(a0)
	addi	a5,a4,16
	bleu	a5,a6,.L347
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,6
	bgtu	a3,a4,.L350
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a1)
	lui	a3,%hi(.LANCHOR0+200)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC31)
	li	a4,1097
	addi	a3,a3,%lo(.LANCHOR0+200)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC31)
	call	printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L347:
	addi	a0,a0,128
	lw	a3,72(a0)
	lw	a5,44(a0)
	addi	a6,a4,1
	sw	a6,80(a0)
	lea.w	a4,a3,a4
	addi	a5,a5,224
	sw	a5,0(a4)
	lw	a5,80(a0)
	lw	a4,72(a0)
	addi	a3,a5,1
	sw	a3,80(a0)
	lea.w	a5,a4,a5
	sw	a1,0(a5)
	lw	a5,80(a0)
	lw	a3,72(a0)
	lw	a4,44(a0)
	addi	a1,a5,1
	sw	a1,80(a0)
	lea.w	a5,a3,a5
	addi	a4,a4,228
	sw	a4,0(a5)
	lw	a5,80(a0)
	lw	a4,72(a0)
	addi	a3,a5,1
	sw	a3,80(a0)
	lea.w	a5,a4,a5
	sw	a2,0(a5)
	ret
	.align	1
.L350:
	ret
	.size	vcuUtil_WriteEncoder0SramVal, .-vcuUtil_WriteEncoder0SramVal
	.section	.rodata.str1.4
	.align	2
.LC32:
	.string	"**pSrcEncppRegBuf = %p, pSrcEncoderRegBuf = %p, pDstRegBuf = %p"
	.align	2
.LC33:
	.string	"nEncoder0SramCnt = %d, nEncppSramCnt = %d"
	.align	2
.LC34:
	.string	"top_regb0_value = 0x%x, top_regb4_value = 0x%x"
	.align	2
.LC35:
	.string	"cmd_cnt = %d, nEncppSramCnt = %d"
	.align	2
.LC36:
	.string	"cmd_cnt = %d, nEncoder0SramCnt = %d"
	.align	2
.LC37:
	.string	"02-bHadSramParamFlag = %d, nSramParamSize = %d"
	.align	2
.LC38:
	.string	"write nHeaderAlignLen: no "
	.align	2
.LC39:
	.string	"change the order of 0x80 0x84 and 0x88"
	.text
	.align	1
	.globl	vcuUtil_transformFrameRegInfo
	.type	vcuUtil_transformFrameRegInfo, @function
vcuUtil_transformFrameRegInfo:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	ra,60(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s8,24(sp)
	sw	s9,20(sp)
	sw	s10,16(sp)
	sw	s11,12(sp)
	addi	s0,sp,64
	lw	a5,96(a0)
	lui	s4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lea.w	a5,a0,a5
	mv	s6,a4
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	lw	s3,68(a5)
	li	a5,2
	mv	s1,a0
	mv	s7,a2
	mv	s5,a3
	bgtu	a4,a5,.L355
	lui	s2,%hi(CDC_LOG_LEVEL_NAME)
	lui	s8,%hi(.LANCHOR0+232)
	addi	s2,s2,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s2)
	addi	s8,s8,%lo(.LANCHOR0+232)
	lui	s11,%hi(.LC0)
	lui	s10,%hi(.LC1)
	li	a4,1120
	mv	a3,s8
	addi	a2,s11,%lo(.LC0)
	addi	a0,s10,%lo(.LC1)
	call	printk
	lui	a0,%hi(.LC32)
	mv	a3,s3
	mv	a2,s5
	mv	a1,s7
	addi	a0,a0,%lo(.LC32)
	call	PRINTK_FLOAT
	lui	s9,%hi(.LC3)
	addi	a0,s9,%lo(.LC3)
	call	printk
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,2
	bgtu	a4,a5,.L355
	lw	a1,8(s2)
	li	a4,1123
	mv	a3,s8
	addi	a2,s11,%lo(.LC0)
	addi	a0,s10,%lo(.LC1)
	call	printk
	lw	a2,192(s1)
	lw	a1,208(s1)
	lui	a0,%hi(.LC33)
	addi	a0,a0,%lo(.LC33)
	call	PRINTK_FLOAT
	addi	a0,s9,%lo(.LC3)
	call	printk
	.align	1
.L355:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,2
	lw	s8,212(s1)
	lw	s2,216(s1)
	bgtu	a4,a5,.L357
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+232)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	li	a4,1166
	addi	a3,a3,%lo(.LANCHOR0+232)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	lui	a0,%hi(.LC34)
	addi	a0,a0,%lo(.LC34)
	mv	a2,s2
	mv	a1,s8
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC3)
	addi	a0,a0,%lo(.LC3)
	call	printk
	.align	1
.L357:
	addi	a5,s1,128
	lw	a4,52(a5)
	sw	a4,0(s3)
	li	a4,196608
	sw	a4,4(s3)
	lw	a4,52(a5)
	sw	s8,12(s3)
	addi	a4,a4,24
	sw	a4,8(s3)
	lw	a4,52(a5)
	sw	s2,20(s3)
	addi	a4,a4,28
	sw	a4,16(s3)
	lw	a4,44(a5)
	li	s2,8
	addi	a4,a4,24
	sw	a4,24(s3)
	lw	a4,24(a5)
	slli	a4,a4,16
	sw	a4,28(s3)
	lw	a2,64(a5)
	beq	a2,zero,.L358
	lw	a1,184(s1)
	slli	a2,a2,2
	addi	a0,s3,32
	call	memcpy
	lw	s2,192(s1)
	addi	s2,s2,8
	.align	1
.L358:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,2
	bgtu	a4,a5,.L359
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+232)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	li	a4,1208
	addi	a3,a3,%lo(.LANCHOR0+232)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	lw	a2,192(s1)
	lui	a0,%hi(.LC35)
	addi	a0,a0,%lo(.LC35)
	mv	a1,s2
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC3)
	addi	a0,a0,%lo(.LC3)
	call	printk
	.align	1
.L359:
	li	a5,0
	li	a1,1
	.align	1
.L391:
	addi	a3,a5,1
	bnec	a5,3,.L397
	mv	a5,a3
	j	.L391
	.align	1
.L397:
	addi	a4,a5,-56
	bleu	a4,a1,.L360
	lw	a4,168(s1)
	lea.w	a2,s3,s2
	lea.w	a4,a4,a5
	lea.w	a5,s7,a5
	sw	a4,0(a2)
	lw	a5,0(a5)
	addi	s2,s2,2
	sw	a5,4(a2)
	.align	1
.L360:
	mv	a5,a3
	bnec	a3,64,.L391
	lw	a5,152(s1)
	beqc	a5,4,.L362
	lw	a2,208(s1)
	lw	a1,200(s1)
	lea.w	a0,s3,s2
	slli	a2,a2,2
	call	memcpy
	lw	a5,208(s1)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	add	s2,s2,a5
	li	a5,2
	bgtu	a4,a5,.L363
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+232)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	li	a4,1230
	addi	a3,a3,%lo(.LANCHOR0+232)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	lw	a2,208(s1)
	lui	a0,%hi(.LC36)
	addi	a0,a0,%lo(.LC36)
	mv	a1,s2
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC3)
	addi	a0,a0,%lo(.LC3)
	call	printk
	.align	1
.L363:
	lw	a5,152(s1)
	beqc	a5,1,.L364
	li	a3,-943718400
	li	a5,0
	li	a1,31
	addi	a3,a3,1
	.align	1
.L367:
	addi	a4,a5,-2
	bgtu	a4,a1,.L365
	srl	a4,a3,a4
	bbs	a4,0,.L366
	.align	1
.L365:
	lw	a4,176(s1)
	lea.w	a2,s3,s2
	lea.w	a4,a4,a5
	sw	a4,0(a2)
	lea.w	a4,s6,a5
	lw	a4,0(a4)
	addi	s2,s2,2
	sw	a4,4(a2)
	.align	1
.L366:
	addi	a5,a5,1
	bnec	a5,42,.L367
	.align	1
.L364:
	li	a5,0
	li	a2,1
	.align	1
.L369:
	addi	a4,a5,-6
	andi	a4,a4,-3
	beq	a4,zero,.L368
	addi	a4,a5,-56
	bleu	a4,a2,.L368
	lw	a4,172(s1)
	lea.w	a3,s3,s2
	lea.w	a4,a4,a5
	sw	a4,0(a3)
	lea.w	a4,s5,a5
	lw	a4,0(a4)
	addi	s2,s2,2
	sw	a4,4(a3)
	.align	1
.L368:
	addi	a5,a5,1
	bnec	a5,64,.L369
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,2
	bgtu	a4,a5,.L370
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+232)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	li	a4,1264
	addi	a3,a3,%lo(.LANCHOR0+232)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	lw	a2,24(s1)
	lw	a1,20(s1)
	lui	a0,%hi(.LC37)
	addi	a0,a0,%lo(.LC37)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC3)
	addi	a0,a0,%lo(.LC3)
	call	printk
	.align	1
.L370:
	lw	a5,20(s1)
	bnec	a5,1,.L362
	lw	a4,172(s1)
	lea.w	a5,s3,s2
	addi	a4,a4,24
	sw	a4,0(a5)
	li	a4,65536
	sw	a4,4(a5)
	lw	a4,172(s1)
	addi	s2,s2,4
	addi	a4,a4,224
	sw	a4,8(a5)
	li	a4,0
	sw	zero,12(a5)
	.align	1
.L371:
	lw	a3,24(s1)
	addi	a2,s2,2
	srli	a3,a3,2
	addi	a5,a5,8
	bgtu	a3,a4,.L372
	.align	1
.L362:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,2
	bgtu	a4,a5,.L373
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+232)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	li	a4,1305
	addi	a3,a3,%lo(.LANCHOR0+232)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	lui	a0,%hi(.LC38)
	addi	a0,a0,%lo(.LC38)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC3)
	addi	a0,a0,%lo(.LC3)
	call	printk
	.align	1
.L373:
	lw	a5,172(s1)
	lea.w	s3,s3,s2
	addi	a5,a5,24
	sw	a5,0(s3)
	lw	a5,24(s5)
	addi	s2,s2,2
	sw	a5,4(s3)
	lw	a5,96(s1)
	lea.w	a5,s1,a5
	lw	s5,68(a5)
	li	a5,0
	mv	a3,s5
	.align	1
.L374:
	bleu	s2,a5,.L377
	mv	s6,a3
	lw	a4,172(s1)
	lw	a2,0(s6)
	addi	a4,a4,128
	addi	a3,a3,4
	addi	s3,a5,1
	bne	a2,a4,.L375
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,2
	bgtu	a4,a5,.L376
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+232)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	li	a4,1320
	addi	a3,a3,%lo(.LANCHOR0+232)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	lui	a0,%hi(.LC39)
	addi	a0,a0,%lo(.LC39)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC3)
	addi	a0,a0,%lo(.LC3)
	call	printk
	.align	1
.L376:
	slli	a4,s3,2
	lw	a2,172(s1)
	addi	a3,a4,8
	addi	a4,a4,16
	add	a4,s5,a4
	lw	a6,0(a4)
	lea.w	a5,s5,s3
	add	a3,s5,a3
	addi	a2,a2,136
	lw	a1,0(a3)
	lw	a0,0(a5)
	sw	a2,0(s6)
	sw	a6,0(a5)
	lw	a2,172(s1)
	addi	a2,a2,128
	sw	a2,4(a5)
	sw	a0,0(a3)
	lw	a3,172(s1)
	addi	a3,a3,132
	sw	a3,12(a5)
	sw	a1,0(a4)
	.align	1
.L377:
	lw	a5,96(s1)
	li	a0,0
	lea.w	a5,s1,a5
	sw	s2,84(a5)
	lbu	a5,48(s1)
	lw	ra,60(sp)
	lw	s0,56(sp)
	ori	a5,a5,3
	sw	zero,36(s1)
	sb	a5,48(s1)
	sw	zero,52(s1)
	sw	zero,64(s1)
	lw	s2,48(sp)
	lw	s1,52(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
	lw	s8,24(sp)
	lw	s9,20(sp)
	lw	s10,16(sp)
	lw	s11,12(sp)
	addi	sp,sp,64
	jr	ra
	.align	1
.L372:
	lw	a3,172(s1)
	mv	s2,a2
	addi	a3,a3,228
	sw	a3,8(a5)
	lw	a3,28(s1)
	lea.w	a3,a3,a4
	lw	a3,0(a3)
	addi	a4,a4,1
	sw	a3,12(a5)
	j	.L371
	.align	1
.L375:
	mv	a5,s3
	j	.L374
	.size	vcuUtil_transformFrameRegInfo, .-vcuUtil_transformFrameRegInfo
	.section	.rodata.str1.4
	.align	2
.LC40:
	.string	"nEncodeMode = %d, nCurRegCnt = %d, nEncppBaseAddr = %d, nInFramePhyAddressY = 0x%x"
	.align	2
.LC41:
	.string	"**** nCurRegCnt = %d"
	.align	2
.LC42:
	.string	"nHeaderAlignLen = %d"
	.align	2
.LC43:
	.string	"add header-align-data at tail"
	.text
	.align	1
	.globl	vcuUtil_RtUpdataFrameRegParam
	.type	vcuUtil_RtUpdataFrameRegParam, @function
vcuUtil_RtUpdataFrameRegParam:
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s1,84(sp)
	sw	s3,76(sp)
	sw	s4,72(sp)
	sw	s7,60(sp)
	sw	s8,56(sp)
	sw	ra,92(sp)
	sw	s2,80(sp)
	sw	s5,68(sp)
	sw	s6,64(sp)
	sw	s9,52(sp)
	sw	s10,48(sp)
	sw	s11,44(sp)
	addi	s0,sp,96
	lui	s8,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s8)
	li	t1,2
	lw	s5,0(a1)
	lw	s9,168(a0)
	lw	s2,172(a0)
	lw	s6,176(a0)
	mv	s4,a0
	mv	s1,a1
	mv	s3,a2
	mv	s7,a3
	bgtu	a5,t1,.L401
	lui	s10,%hi(CDC_LOG_LEVEL_NAME)
	lui	a5,%hi(.LANCHOR0+264)
	addi	s10,s10,%lo(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(.LANCHOR0+264)
	lui	a7,%hi(.LC0)
	lui	a6,%hi(.LC1)
	lw	a1,8(s10)
	mv	a3,a5
	addi	a2,a7,%lo(.LC0)
	addi	a0,a6,%lo(.LC1)
	li	a4,1363
	call	printk
	lw	a4,4(s1)
	lw	a3,168(s4)
	lw	a1,152(s4)
	lui	a0,%hi(.LC40)
	mv	a2,s7
	addi	a0,a0,%lo(.LC40)
	call	PRINTK_FLOAT
	lui	s11,%hi(.LC3)
	addi	a0,s11,%lo(.LC3)
	call	printk
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s8)
	lui	a3,%hi(.LANCHOR0+264)
	li	t1,2
	lui	a6,%hi(.LC1)
	lui	a7,%hi(.LC0)
	addi	a5,a3,%lo(.LANCHOR0+264)
	bgtu	a4,t1,.L401
	lw	a1,8(s10)
	li	a4,1366
	mv	a3,a5
	addi	a2,a7,%lo(.LC0)
	addi	a0,a6,%lo(.LC1)
	call	printk
	lui	a0,%hi(.LC41)
	addi	a0,a0,%lo(.LC41)
	mv	a1,s7
	call	PRINTK_FLOAT
	addi	a0,s11,%lo(.LC3)
	call	printk
	.align	1
.L401:
	addi	a2,s9,128
	addi	a1,s9,120
	sw	a2,-76(s0)
	addi	a2,s9,116
	sw	a1,-68(s0)
	sw	a2,-84(s0)
	addi	a1,s9,124
	addi	a2,s9,72
	sw	a1,-72(s0)
	sw	a2,-92(s0)
	addi	a1,s9,112
	addi	a2,s2,112
	sw	a1,-80(s0)
	sw	a2,-96(s0)
	addi	a1,s9,68
	li	a2,-131072
	sw	a1,-88(s0)
	addi	a5,s3,4
	li	a3,0
	addi	s9,s9,84
	addi	a1,s2,136
	addi	a0,s2,128
	addi	a6,s2,132
	addi	a7,s2,140
	addi	t1,s6,140
	addi	t3,s6,136
	addi	t4,s6,156
	addi	t5,s6,152
	addi	t6,s2,4
	addi	t0,s6,80
	addi	t2,s2,16
	addi	s10,s2,204
	addi	a2,a2,-1
	.align	1
.L403:
	bltu	a3,s7,.L476
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s8)
	li	a5,2
	bgtu	a4,a5,.L477
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+264)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	li	a4,1463
	addi	a3,a3,%lo(.LANCHOR0+264)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	lw	a1,76(s1)
	lui	a0,%hi(.LC42)
	addi	a0,a0,%lo(.LC42)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC3)
	addi	a0,a0,%lo(.LC3)
	call	printk
	.align	1
.L477:
	lw	a5,76(s1)
	beq	a5,zero,.L478
	lea.w	s3,s3,s7
	lw	s2,172(s4)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s8)
	li	a5,2
	addi	s3,s3,-4
	addi	s2,s2,24
	lw	s5,0(s3)
	bgtu	a4,a5,.L479
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+264)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	li	a4,1472
	addi	a3,a3,%lo(.LANCHOR0+264)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	lui	a0,%hi(.LC43)
	addi	a0,a0,%lo(.LC43)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC3)
	addi	a0,a0,%lo(.LC3)
	call	printk
	.align	1
.L479:
	li	a5,-16777216
	addi	a4,a5,1
	sw	a4,-4(s3)
	lw	a4,172(s4)
	addi	s7,s7,10
	addi	a4,a4,28
	sw	a4,0(s3)
	addi	a4,a5,2
	sw	a4,4(s3)
	addi	a5,a5,3
	li	a4,512
	sw	a4,8(s3)
	sw	a5,12(s3)
	sw	a4,16(s3)
	lw	a5,172(s4)
	addi	a5,a5,32
	sw	a5,20(s3)
	lbu	a5,72(s1)
	sw	a5,24(s3)
	lw	a5,172(s4)
	addi	a5,a5,24
	sw	a5,28(s3)
	lw	a5,152(s4)
	lw	a4,76(s1)
	slli	a5,a5,16
	slli	a4,a4,8
	or	a5,a5,a4
	ori	a5,a5,1
	sw	a5,32(s3)
	sw	s2,36(s3)
	sw	s5,40(s3)
	.align	1
.L478:
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	lw	s5,68(sp)
	lw	s6,64(sp)
	lw	s8,56(sp)
	lw	s9,52(sp)
	lw	s10,48(sp)
	lw	s11,44(sp)
	mv	a0,s7
	lw	s7,60(sp)
	addi	sp,sp,96
	jr	ra
	.align	1
.L476:
	lw	a4,-4(a5)
	lw	s11,-68(s0)
	bne	a4,s11,.L404
	lw	a4,4(s1)
	.align	1
.L486:
	bne	a4,zero,.L484
	.align	1
.L485:
	lw	a4,0(a5)
	j	.L484
	.align	1
.L404:
	lw	s11,-72(s0)
	bne	a4,s11,.L407
	lw	a4,8(s1)
	j	.L486
	.align	1
.L407:
	lw	s11,-76(s0)
	bne	a4,s11,.L409
	lw	a4,8(s1)
	beq	a4,zero,.L485
	lw	a4,12(s1)
	.align	1
.L484:
	sw	a4,0(a5)
	.align	1
.L406:
	addi	a3,a3,2
	addi	a5,a5,8
	j	.L403
	.align	1
.L409:
	lw	s11,-80(s0)
	bne	a4,s11,.L412
	lw	a4,16(s1)
	j	.L486
	.align	1
.L412:
	lw	s11,-84(s0)
	bne	a4,s11,.L414
	lw	a4,20(s1)
	j	.L486
	.align	1
.L414:
	lw	s11,-88(s0)
	bne	a4,s11,.L416
	lw	a4,432(s1)
	j	.L486
	.align	1
.L416:
	lw	s11,-92(s0)
	bne	a4,s11,.L418
	lw	a4,436(s1)
	j	.L486
	.align	1
.L418:
	bne	a4,s9,.L420
	lw	a4,440(s1)
	j	.L486
	.align	1
.L420:
	bne	a4,a1,.L422
	lw	a4,24(s1)
	j	.L484
	.align	1
.L422:
	bne	a4,a0,.L423
	lw	a4,28(s1)
	j	.L484
	.align	1
.L423:
	bne	a4,a6,.L424
	lw	a4,32(s1)
	j	.L484
	.align	1
.L424:
	bne	a4,a7,.L425
	lw	a4,36(s1)
	j	.L484
	.align	1
.L425:
	bne	a4,t1,.L426
	lw	a4,80(s1)
	j	.L484
	.align	1
.L426:
	bne	a4,t3,.L427
	lw	a4,84(s1)
	j	.L484
	.align	1
.L427:
	bne	a4,t4,.L428
	lw	a4,88(s1)
	j	.L484
	.align	1
.L428:
	bne	a4,t5,.L429
	lw	a4,92(s1)
	j	.L484
	.align	1
.L429:
	bne	a4,t6,.L430
	lw	a4,96(s1)
	j	.L484
	.align	1
.L430:
	bne	a4,s6,.L431
	lw	a4,100(s1)
	j	.L484
	.align	1
.L431:
	bne	a4,t0,.L432
	lw	a4,104(s1)
	j	.L484
	.align	1
.L432:
	bne	a4,t2,.L433
	beq	s5,zero,.L434
	lw	a4,0(a5)
	bfoz	a4,a4,17,17
	.align	1
.L435:
	lw	s11,0(a5)
	slli	a4,a4,17
	and	s11,s11,a2
	or	a4,s11,a4
	j	.L484
	.align	1
.L434:
	lw	a4,384(s1)
	andi	a4,a4,1
	j	.L435
	.align	1
.L433:
	lw	s11,-96(s0)
	bne	a4,s11,.L436
	bne	s5,zero,.L485
	lw	a4,388(s1)
	j	.L484
	.align	1
.L436:
	bne	a4,s10,.L439
	bne	s5,zero,.L485
	lw	a4,392(s1)
	j	.L484
	.align	1
.L439:
	addi	s11,s2,104
	bne	a4,s11,.L442
	bne	s5,zero,.L485
	lw	a4,396(s1)
	j	.L484
	.align	1
.L442:
	addi	s11,s2,208
	bne	a4,s11,.L445
	bne	s5,zero,.L485
	lw	a4,400(s1)
	j	.L484
	.align	1
.L445:
	addi	s11,s2,212
	bne	a4,s11,.L448
	bne	s5,zero,.L485
	lw	a4,404(s1)
	j	.L484
	.align	1
.L448:
	addi	s11,s2,216
	bne	a4,s11,.L451
	bne	s5,zero,.L485
	lw	a4,408(s1)
	j	.L484
	.align	1
.L451:
	addi	s11,s2,220
	bne	a4,s11,.L454
	bne	s5,zero,.L485
	lw	a4,412(s1)
	j	.L484
	.align	1
.L454:
	addi	s11,s2,232
	bne	a4,s11,.L457
	bne	s5,zero,.L485
	lw	a4,416(s1)
	j	.L484
	.align	1
.L457:
	addi	s11,s2,236
	bne	a4,s11,.L460
	bne	s5,zero,.L485
	lw	a4,420(s1)
	j	.L484
	.align	1
.L460:
	addi	s11,s2,240
	bne	a4,s11,.L463
	bne	s5,zero,.L485
	lw	a4,424(s1)
	j	.L484
	.align	1
.L463:
	addi	s11,s2,244
	bne	a4,s11,.L466
	bne	s5,zero,.L485
	lw	a4,428(s1)
	j	.L484
	.align	1
.L466:
	addi	s11,s2,60
	bne	a4,s11,.L469
	lw	a4,40(s1)
	j	.L484
	.align	1
.L469:
	addi	s11,s2,96
	bne	a4,s11,.L470
	lw	a4,44(s1)
	j	.L484
	.align	1
.L470:
	addi	s11,s2,188
	bne	a4,s11,.L471
	lw	a4,48(s1)
	j	.L484
	.align	1
.L471:
	addi	s11,s2,252
	bne	a4,s11,.L472
	lw	a4,52(s1)
	j	.L484
	.align	1
.L472:
	addi	s11,s6,116
	bne	a4,s11,.L473
	lw	a4,60(s1)
	j	.L484
	.align	1
.L473:
	addi	s11,s6,120
	bne	a4,s11,.L474
	lw	a4,64(s1)
	j	.L484
	.align	1
.L474:
	addi	s11,s6,124
	bne	a4,s11,.L475
	lw	a4,68(s1)
	j	.L484
	.align	1
.L475:
	addi	s11,s2,224
	bne	a4,s11,.L406
	lw	s11,0(a5)
	li	a4,1048
	bne	s11,a4,.L406
	lw	a4,56(s1)
	sw	a4,8(a5)
	j	.L406
	.size	vcuUtil_RtUpdataFrameRegParam, .-vcuUtil_RtUpdataFrameRegParam
	.section	.rodata.str1.4
	.align	2
.LC44:
	.string	"update  Yaddr : 0x%08x, 0x%08x"
	.align	2
.LC45:
	.string	"update C0addr : 0x%08x, 0x%08x"
	.align	2
.LC46:
	.string	"update C1addr : 0x%08x, 0x%08x"
	.align	2
.LC47:
	.string	"update EncppFuncCtrl: 0x%08x, 0x%08x"
	.align	2
.LC48:
	.string	"%s: %s <%s:%u>: \033[40;31mJpeg Encoder0Reg10 is 0x%08x, maybe cause error!\033[0m\n"
	.align	2
.LC49:
	.string	"%s: %s <%s:%u>: \033[40;31mJpeg Encoder0Reg2C is 0x%08x, maybe cause error!\033[0m\n"
	.align	2
.LC50:
	.string	"%s: %s <%s:%u>: \033[40;31mJpeg Encoder0Reg3C is 0x%08x, maybe cause error!\033[0m\n"
	.align	2
.LC51:
	.string	"%s: %s <%s:%u>: \033[40;31mJpeg Encoder0Reg60 is 0x%08x, maybe cause error!\033[0m\n"
	.align	2
.LC52:
	.string	"%s: %s <%s:%u>: \033[40;31mJpeg Encoder0RegBC is 0x%08x, maybe cause error!\033[0m\n"
	.align	2
.LC53:
	.string	"%s: %s <%s:%u>: \033[40;31mJpeg Encoder0RegC0 is 0x%08x, maybe cause error!\033[0m\n"
	.align	2
.LC54:
	.string	"%s: %s <%s:%u>: \033[40;31mJpeg Encoder0RegC4 is 0x%08x, maybe cause error!\033[0m\n"
	.align	2
.LC55:
	.string	"%s: %s <%s:%u>: \033[40;31mJpeg Encoder0RegFC is 0x%08x, maybe cause error!\033[0m\n"
	.align	2
.LC56:
	.string	"%s: %s <%s:%u>: \033[40;31mJpeg write H264 Encoder0 Sram, maybe cause error!\033[0m\n"
	.align	2
.LC57:
	.string	"%s: %s <%s:%u>: Jpeg Encoder1Reg50 is 0x%08x, maybe cause error!\n"
	.align	2
.LC58:
	.string	"%s: %s <%s:%u>: Jpeg Encoder1Reg74 is 0x%08x, maybe cause error!\n"
	.align	2
.LC59:
	.string	"%s: %s <%s:%u>: Jpeg Encoder1Reg78 is 0x%08x, maybe cause error!\n"
	.align	2
.LC60:
	.string	"%s: %s <%s:%u>: Jpeg Encoder1Reg7C is 0x%08x, maybe cause error!\n"
	.align	2
.LC61:
	.string	"%s: %s <%s:%u>: Jpeg Encoder1Reg88 is 0x%08x, maybe cause error!\n"
	.align	2
.LC62:
	.string	"%s: %s <%s:%u>: Jpeg Encoder1Reg8C is 0x%08x, maybe cause error!\n"
	.align	2
.LC63:
	.string	"%s: %s <%s:%u>: Jpeg Encoder1Reg98 is 0x%08x, maybe cause error!\n"
	.align	2
.LC64:
	.string	"%s: %s <%s:%u>: Jpeg Encoder1Reg9C is 0x%08x, maybe cause error!\n"
	.align	2
.LC65:
	.string	"%s: %s <%s:%u>: Jpeg write H264 Encoder1 Sram, maybe cause error!\n"
	.align	2
.LC66:
	.string	"update EncppInputSize: 0x%08x, 0x%08x"
	.align	2
.LC67:
	.string	"update EncppScalerLumaPhase: 0x%08x, 0x%08x"
	.align	2
.LC68:
	.string	"update EncppScalerChromaPhase: 0x%08x, 0x%08x"
	.align	2
.LC69:
	.string	"update EncppScalerRatio: 0x%08x, 0x%08x"
	.text
	.align	1
	.globl	vcuUtil_RtUpdataFrameRegParam_Jpeg
	.type	vcuUtil_RtUpdataFrameRegParam_Jpeg, @function
vcuUtil_RtUpdataFrameRegParam_Jpeg:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s4,56(sp)
	sw	s6,48(sp)
	sw	ra,76(sp)
	sw	s1,68(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s5,52(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	sw	s9,36(sp)
	sw	s10,32(sp)
	sw	s11,28(sp)
	addi	s0,sp,80
	lw	s1,172(a0)
	li	a5,2
	sw	s1,-68(s0)
	lw	s1,112(a1)
	sw	a3,-72(s0)
	sw	s1,-76(s0)
	lui	s1,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	lw	s7,168(a0)
	lw	s10,176(a0)
	mv	s6,a1
	mv	s4,a2
	bgtu	a4,a5,.L489
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	mv	s2,a0
	lui	a3,%hi(.LANCHOR0+296)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	li	a4,1504
	addi	a3,a3,%lo(.LANCHOR0+296)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	lw	a4,4(s6)
	lw	a3,168(s2)
	lw	a2,-72(s0)
	lw	a1,152(s2)
	lui	a0,%hi(.LC40)
	addi	a0,a0,%lo(.LC40)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC3)
	addi	a0,a0,%lo(.LC3)
	call	printk
	.align	1
.L489:
	lui	a3,%hi(.LANCHOR0+296)
	lui	s2,%hi(CDC_LOG_LEVEL_NAME)
	lui	s8,%hi(sReg_encoder1_default)
	li	s5,0
	addi	s11,a3,%lo(.LANCHOR0+296)
	addi	s2,s2,%lo(CDC_LOG_LEVEL_NAME)
	lui	s3,%hi(.LC0)
	addi	s8,s8,%lo(sReg_encoder1_default)
	.align	1
.L490:
	lw	a1,-72(s0)
	bgtu	a1,s5,.L519
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	lw	s6,48(sp)
	lw	s7,44(sp)
	lw	s8,40(sp)
	lw	s9,36(sp)
	lw	s10,32(sp)
	lw	s11,28(sp)
	li	a0,0
	addi	sp,sp,80
	jr	ra
	.align	1
.L519:
	lea.w	s9,s4,s5
	lw	a4,0(s9)
	addi	a2,s7,120
	slli	a5,s5,2
	bne	a4,a2,.L491
	lw	a2,4(s6)
	beq	a2,zero,.L491
	addi	a5,a5,4
	add	a5,s4,a5
	sw	a2,0(a5)
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,2
	bgtu	a2,a4,.L492
	sw	a5,-80(s0)
	lui	a0,%hi(.LC1)
	lw	a1,8(s2)
	addi	a2,s3,%lo(.LC0)
	li	a4,1511
	mv	a3,s11
	addi	a0,a0,%lo(.LC1)
	call	printk
	lw	a5,-80(s0)
	lui	a0,%hi(.LC44)
	lw	a2,0(a5)
	lw	a1,0(s9)
	addi	a0,a0,%lo(.LC44)
	.align	1
.L534:
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC3)
	addi	a0,a0,%lo(.LC3)
	call	printk
	.align	1
.L492:
	addi	s5,s5,2
	j	.L490
	.align	1
.L491:
	addi	a2,s7,124
	bne	a4,a2,.L493
	lw	a2,8(s6)
	beq	a2,zero,.L493
	addi	a5,a5,4
	add	a5,s4,a5
	sw	a2,0(a5)
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,2
	bgtu	a2,a4,.L492
	sw	a5,-80(s0)
	lui	a0,%hi(.LC1)
	lw	a1,8(s2)
	addi	a2,s3,%lo(.LC0)
	li	a4,1514
	mv	a3,s11
	addi	a0,a0,%lo(.LC1)
	call	printk
	lw	a5,-80(s0)
	lui	a0,%hi(.LC45)
	lw	a2,0(a5)
	lw	a1,0(s9)
	addi	a0,a0,%lo(.LC45)
	j	.L534
	.align	1
.L493:
	addi	a2,s7,128
	bne	a4,a2,.L494
	lw	a2,12(s6)
	beq	a2,zero,.L494
	addi	a5,a5,4
	add	a5,s4,a5
	sw	a2,0(a5)
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,2
	bgtu	a2,a4,.L492
	sw	a5,-80(s0)
	lui	a0,%hi(.LC1)
	lw	a1,8(s2)
	addi	a2,s3,%lo(.LC0)
	li	a4,1517
	mv	a3,s11
	addi	a0,a0,%lo(.LC1)
	call	printk
	lw	a5,-80(s0)
	lui	a0,%hi(.LC46)
	lw	a2,0(a5)
	lw	a1,0(s9)
	addi	a0,a0,%lo(.LC46)
	j	.L534
	.align	1
.L494:
	addi	a2,s7,8
	bne	a4,a2,.L495
	addi	a6,s5,1
	lea.w	a6,s4,a6
	lw	a4,112(s6)
	lw	a5,0(a6)
	or	a5,a5,a4
	sw	a5,0(a6)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a5,2
	bgtu	a4,a5,.L492
	sw	a6,-80(s0)
	lui	a0,%hi(.LC1)
	lw	a1,8(s2)
	addi	a2,s3,%lo(.LC0)
	li	a4,1520
	mv	a3,s11
	addi	a0,a0,%lo(.LC1)
	call	printk
	lw	a6,-80(s0)
	lui	a0,%hi(.LC47)
	lw	a2,0(a6)
	lw	a1,0(s9)
	addi	a0,a0,%lo(.LC47)
	j	.L534
	.align	1
.L495:
	lw	a3,-68(s0)
	addi	a2,a3,16
	bne	a4,a2,.L496
	lui	a4,%hi(sReg_encoder0_default)
	lea.w	a5,s4,s5
	addi	a4,a4,%lo(sReg_encoder0_default)
	lw	a5,4(a5)
	lw	a4,16(a4)
	beq	a5,a4,.L492
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,6
	bgtu	a2,a4,.L492
	lui	a0,%hi(.LC48)
	lw	a1,24(s2)
	li	a4,1523
	mv	a3,s11
	addi	a2,s3,%lo(.LC0)
	addi	a0,a0,%lo(.LC48)
	.align	1
.L535:
	call	printk
	j	.L492
	.align	1
.L496:
	lw	a3,-68(s0)
	addi	a2,a3,44
	bne	a4,a2,.L497
	lui	a4,%hi(sReg_encoder0_default)
	lea.w	a5,s4,s5
	addi	a4,a4,%lo(sReg_encoder0_default)
	lw	a5,4(a5)
	lw	a4,16(a4)
	beq	a5,a4,.L492
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,6
	bgtu	a2,a4,.L492
	lui	a0,%hi(.LC49)
	lw	a1,24(s2)
	li	a4,1526
	mv	a3,s11
	addi	a2,s3,%lo(.LC0)
	addi	a0,a0,%lo(.LC49)
	j	.L535
	.align	1
.L497:
	lw	a3,-68(s0)
	addi	a2,a3,60
	bne	a4,a2,.L498
	lui	a4,%hi(sReg_encoder0_default)
	lea.w	a5,s4,s5
	addi	a4,a4,%lo(sReg_encoder0_default)
	lw	a5,4(a5)
	lw	a4,60(a4)
	beq	a5,a4,.L492
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,6
	bgtu	a2,a4,.L492
	lui	a0,%hi(.LC50)
	lw	a1,24(s2)
	li	a4,1529
	mv	a3,s11
	addi	a2,s3,%lo(.LC0)
	addi	a0,a0,%lo(.LC50)
	j	.L535
	.align	1
.L498:
	lw	a3,-68(s0)
	addi	a2,a3,96
	bne	a4,a2,.L499
	lui	a4,%hi(sReg_encoder0_default)
	addi	a4,a4,%lo(sReg_encoder0_default)
	lw	a5,4(s9)
	lw	a4,96(a4)
	beq	a5,a4,.L492
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,6
	bgtu	a2,a4,.L492
	lui	a0,%hi(.LC51)
	lw	a1,24(s2)
	li	a4,1532
	mv	a3,s11
	addi	a2,s3,%lo(.LC0)
	addi	a0,a0,%lo(.LC51)
	j	.L535
	.align	1
.L499:
	lw	a1,-68(s0)
	addi	a2,a1,188
	bne	a4,a2,.L500
	lui	a4,%hi(sReg_encoder0_default+188)
	lw	a5,4(s9)
	lw	a4,%lo(sReg_encoder0_default+188)(a4)
	beq	a5,a4,.L492
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,6
	bgtu	a2,a4,.L492
	lui	a0,%hi(.LC52)
	lw	a1,24(s2)
	li	a4,1535
	mv	a3,s11
	addi	a2,s3,%lo(.LC0)
	addi	a0,a0,%lo(.LC52)
	j	.L535
	.align	1
.L500:
	lw	a3,-68(s0)
	addi	a2,a3,192
	bne	a4,a2,.L501
	lui	a4,%hi(sReg_encoder0_default+192)
	lw	a5,4(s9)
	lw	a4,%lo(sReg_encoder0_default+192)(a4)
	beq	a5,a4,.L492
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,6
	bgtu	a2,a4,.L492
	lui	a0,%hi(.LC53)
	lw	a1,24(s2)
	li	a4,1538
	mv	a3,s11
	addi	a2,s3,%lo(.LC0)
	addi	a0,a0,%lo(.LC53)
	j	.L535
	.align	1
.L501:
	lw	a1,-68(s0)
	addi	a2,a1,196
	bne	a4,a2,.L502
	lui	a4,%hi(sReg_encoder0_default+196)
	lw	a5,4(s9)
	lw	a4,%lo(sReg_encoder0_default+196)(a4)
	beq	a5,a4,.L492
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,6
	bgtu	a2,a4,.L492
	lui	a0,%hi(.LC54)
	lw	a1,24(s2)
	li	a4,1541
	mv	a3,s11
	addi	a2,s3,%lo(.LC0)
	addi	a0,a0,%lo(.LC54)
	j	.L535
	.align	1
.L502:
	lw	a3,-68(s0)
	addi	a2,a3,252
	bne	a4,a2,.L503
	lui	a4,%hi(sReg_encoder0_default+252)
	lw	a5,4(s9)
	lw	a4,%lo(sReg_encoder0_default+252)(a4)
	beq	a5,a4,.L492
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,6
	bgtu	a2,a4,.L492
	lui	a0,%hi(.LC55)
	lw	a1,24(s2)
	li	a4,1544
	mv	a3,s11
	addi	a2,s3,%lo(.LC0)
	addi	a0,a0,%lo(.LC55)
	j	.L535
	.align	1
.L503:
	lw	a1,-68(s0)
	addi	a2,a1,224
	bne	a4,a2,.L504
	lw	a5,4(s9)
	li	a4,24
	addi	a5,a5,-1024
	bgtu	a5,a4,.L492
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a5,6
	bgtu	a4,a5,.L492
	lui	a0,%hi(.LC56)
	lw	a1,24(s2)
	li	a4,1548
	mv	a3,s11
	addi	a2,s3,%lo(.LC0)
	addi	a0,a0,%lo(.LC56)
	.align	1
.L536:
	call	printk
	j	.L492
	.align	1
.L504:
	addi	a2,s10,80
	bne	a4,a2,.L505
	lw	a5,4(s9)
	lw	a4,80(s8)
	beq	a5,a4,.L492
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,5
	bgtu	a2,a4,.L492
	lui	a0,%hi(.LC57)
	lw	a1,20(s2)
	li	a4,1551
	mv	a3,s11
	addi	a2,s3,%lo(.LC0)
	addi	a0,a0,%lo(.LC57)
	j	.L535
	.align	1
.L505:
	addi	a2,s10,116
	bne	a4,a2,.L506
	lw	a5,4(s9)
	lw	a4,116(s8)
	beq	a5,a4,.L492
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,5
	bgtu	a2,a4,.L492
	lui	a0,%hi(.LC58)
	lw	a1,20(s2)
	li	a4,1554
	mv	a3,s11
	addi	a2,s3,%lo(.LC0)
	addi	a0,a0,%lo(.LC58)
	j	.L535
	.align	1
.L506:
	addi	a2,s10,120
	bne	a4,a2,.L507
	lw	a5,4(s9)
	lw	a4,120(s8)
	beq	a5,a4,.L492
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,5
	bgtu	a2,a4,.L492
	lui	a0,%hi(.LC59)
	lw	a1,20(s2)
	li	a4,1557
	mv	a3,s11
	addi	a2,s3,%lo(.LC0)
	addi	a0,a0,%lo(.LC59)
	j	.L535
	.align	1
.L507:
	addi	a2,s10,124
	bne	a4,a2,.L508
	lw	a5,4(s9)
	lw	a4,124(s8)
	beq	a5,a4,.L492
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,5
	bgtu	a2,a4,.L492
	lui	a0,%hi(.LC60)
	lw	a1,20(s2)
	li	a4,1560
	mv	a3,s11
	addi	a2,s3,%lo(.LC0)
	addi	a0,a0,%lo(.LC60)
	j	.L535
	.align	1
.L508:
	addi	a2,s10,136
	bne	a4,a2,.L509
	lw	a5,4(s9)
	lw	a4,136(s8)
	beq	a5,a4,.L492
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,5
	bgtu	a2,a4,.L492
	lui	a0,%hi(.LC61)
	lw	a1,20(s2)
	li	a4,1563
	mv	a3,s11
	addi	a2,s3,%lo(.LC0)
	addi	a0,a0,%lo(.LC61)
	j	.L535
	.align	1
.L509:
	addi	a2,s10,140
	bne	a4,a2,.L510
	lw	a5,4(s9)
	lw	a4,140(s8)
	beq	a5,a4,.L492
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,5
	bgtu	a2,a4,.L492
	lui	a0,%hi(.LC62)
	lw	a1,20(s2)
	li	a4,1566
	mv	a3,s11
	addi	a2,s3,%lo(.LC0)
	addi	a0,a0,%lo(.LC62)
	j	.L535
	.align	1
.L510:
	addi	a2,s10,152
	bne	a4,a2,.L511
	lw	a5,4(s9)
	lw	a4,152(s8)
	beq	a5,a4,.L492
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,5
	bgtu	a2,a4,.L492
	lui	a0,%hi(.LC63)
	lw	a1,20(s2)
	li	a4,1569
	mv	a3,s11
	addi	a2,s3,%lo(.LC0)
	addi	a0,a0,%lo(.LC63)
	j	.L535
	.align	1
.L511:
	addi	a2,s10,156
	bne	a4,a2,.L512
	lw	a5,4(s9)
	lw	a4,156(s8)
	beq	a5,a4,.L492
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,5
	bgtu	a2,a4,.L492
	lui	a0,%hi(.LC64)
	lw	a1,20(s2)
	li	a4,1572
	mv	a3,s11
	addi	a2,s3,%lo(.LC0)
	addi	a0,a0,%lo(.LC64)
	j	.L535
	.align	1
.L512:
	addi	a2,s10,224
	bne	a4,a2,.L513
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a5,5
	bgtu	a4,a5,.L492
	lui	a0,%hi(.LC65)
	lw	a1,20(s2)
	li	a4,1574
	mv	a3,s11
	addi	a2,s3,%lo(.LC0)
	addi	a0,a0,%lo(.LC65)
	j	.L536
	.align	1
.L513:
	lw	a3,-76(s0)
	bbc	a3,16,.L492
	bne	a4,s7,.L514
	lw	a4,108(s6)
	addi	a5,a5,4
	add	a5,s4,a5
	sw	a4,0(a5)
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,2
	bgtu	a2,a4,.L492
	sw	a5,-80(s0)
	lui	a0,%hi(.LC1)
	lw	a1,8(s2)
	addi	a2,s3,%lo(.LC0)
	li	a4,1578
	mv	a3,s11
	addi	a0,a0,%lo(.LC1)
	call	printk
	lw	a5,-80(s0)
	lui	a0,%hi(.LC66)
	lw	a2,0(a5)
	lw	a1,0(s9)
	addi	a0,a0,%lo(.LC66)
	j	.L534
	.align	1
.L514:
	addi	a2,s7,48
	bne	a4,a2,.L515
	lw	a4,116(s6)
	addi	a5,a5,4
	add	a5,s4,a5
	sw	a4,0(a5)
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,2
	bgtu	a2,a4,.L492
	sw	a5,-80(s0)
	lui	a0,%hi(.LC1)
	lw	a1,8(s2)
	addi	a2,s3,%lo(.LC0)
	li	a4,1581
	mv	a3,s11
	addi	a0,a0,%lo(.LC1)
	call	printk
	lw	a5,-80(s0)
	lui	a0,%hi(.LC67)
	lw	a2,0(a5)
	lw	a1,0(s9)
	addi	a0,a0,%lo(.LC67)
	j	.L534
	.align	1
.L515:
	addi	a2,s7,52
	bne	a4,a2,.L516
	addi	a6,a5,4
	lw	a5,120(s6)
	add	a6,s4,a6
	sw	a5,0(a6)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a5,2
	bgtu	a4,a5,.L492
	sw	a6,-80(s0)
	lui	a0,%hi(.LC1)
	lw	a1,8(s2)
	addi	a2,s3,%lo(.LC0)
	li	a4,1584
	mv	a3,s11
	addi	a0,a0,%lo(.LC1)
	call	printk
	lw	a6,-80(s0)
	lui	a0,%hi(.LC68)
	lw	a2,0(a6)
	lw	a1,0(s9)
	addi	a0,a0,%lo(.LC68)
	j	.L534
	.align	1
.L516:
	addi	a2,s7,56
	bne	a4,a2,.L517
	addi	a6,a5,4
	lw	a5,124(s6)
	add	a6,s4,a6
	sw	a5,0(a6)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a5,2
	bgtu	a4,a5,.L492
	sw	a6,-80(s0)
	lui	a0,%hi(.LC1)
	lw	a1,8(s2)
	addi	a2,s3,%lo(.LC0)
	li	a4,1587
	mv	a3,s11
	addi	a0,a0,%lo(.LC1)
	call	printk
	lw	a6,-80(s0)
	lui	a0,%hi(.LC69)
	lw	a2,0(a6)
	lw	a1,0(s9)
	addi	a0,a0,%lo(.LC69)
	j	.L534
	.align	1
.L517:
	addi	a2,s7,224
	bne	a4,a2,.L492
	lw	a4,4(s9)
	bne	a4,zero,.L492
	mv	a5,s9
	addi	a6,s7,228
	li	a1,256
	.align	1
.L518:
	add	a0,s6,a4
	sw	a4,4(a5)
	sw	a2,0(a5)
	sw	a6,8(a5)
	lw	a0,128(a0)
	addi	a4,a4,4
	sw	a0,12(a5)
	addi	a5,a5,16
	bne	a4,a1,.L518
	addi	s5,s5,254
	j	.L492
	.size	vcuUtil_RtUpdataFrameRegParam_Jpeg, .-vcuUtil_RtUpdataFrameRegParam_Jpeg
	.section	.rodata.str1.4
	.align	2
.LC70:
	.string	"find sliceQp[%d]: add = 0x%x, reg08 = 0x%x, "
	.align	2
.LC71:
	.string	"%s: %s <%s:%u>: \033[40;31mcan not find sliceQp,default set to 30\033[0m\n"
	.text
	.align	1
	.globl	vcuUtil_GetSliceQpFromFrameRegParam
	.type	vcuUtil_GetSliceQpFromFrameRegParam, @function
vcuUtil_GetSliceQpFromFrameRegParam:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	mv	a4,a1
	li	a5,0
	.align	1
.L538:
	bne	a5,a2,.L541
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L546
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+332)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC71)
	lw	a1,24(a5)
	li	a4,1624
	addi	a3,a3,%lo(.LANCHOR0+332)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC71)
	call	printk
	.align	1
.L546:
	li	s2,30
	j	.L537
	.align	1
.L541:
	mv	s3,a4
	lw	a3,172(a0)
	lw	a6,0(s3)
	addi	a3,a3,8
	addi	a4,a4,4
	addi	a5,a5,1
	bne	a6,a3,.L538
	lea.w	s1,a1,a5
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	s2,0(s1)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	andi	s2,s2,63
	bgtu	a4,a5,.L537
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+332)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	li	a4,1617
	addi	a3,a3,%lo(.LANCHOR0+332)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	lw	a3,0(s1)
	lw	a2,0(s3)
	lui	a0,%hi(.LC70)
	addi	a0,a0,%lo(.LC70)
	mv	a1,s2
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC3)
	addi	a0,a0,%lo(.LC3)
	call	printk
	.align	1
.L537:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s3,12(sp)
	mv	a0,s2
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
	.size	vcuUtil_GetSliceQpFromFrameRegParam, .-vcuUtil_GetSliceQpFromFrameRegParam
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.14, @object
	.size	__FUNCTION__.14, 22
__FUNCTION__.14:
	.string	"wbYuv_RequestEmptyBuf"
	.zero	2
	.type	__FUNCTION__.13, @object
	.size	__FUNCTION__.13, 18
__FUNCTION__.13:
	.string	"wbYuv_GetValidBuf"
	.zero	2
	.type	__FUNCTION__.12, @object
	.size	__FUNCTION__.12, 14
__FUNCTION__.12:
	.string	"wbYuv_InitMem"
	.zero	2
	.type	__FUNCTION__.11, @object
	.size	__FUNCTION__.11, 16
__FUNCTION__.11:
	.string	"wbYuv_SaveWbYuv"
	.type	__FUNCTION__.10, @object
	.size	__FUNCTION__.10, 12
__FUNCTION__.10:
	.string	"EntropySeek"
	.type	__FUNCTION__.9, @object
	.size	__FUNCTION__.9, 17
__FUNCTION__.9:
	.string	"CheckSetParamInt"
	.zero	3
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 18
__FUNCTION__.8:
	.string	"CheckSetParamChar"
	.zero	2
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 19
__FUNCTION__.7:
	.string	"CheckSetParamFloat"
	.zero	1
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 21
__FUNCTION__.6:
	.string	"vcuUtil_CreateRegBuf"
	.zero	3
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 26
__FUNCTION__.5:
	.string	"vcuUtil_WriteEncppSramVal"
	.zero	2
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 29
__FUNCTION__.4:
	.string	"vcuUtil_WriteEncoder0SramVal"
	.zero	3
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 30
__FUNCTION__.3:
	.string	"vcuUtil_transformFrameRegInfo"
	.zero	2
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 30
__FUNCTION__.2:
	.string	"vcuUtil_RtUpdataFrameRegParam"
	.zero	2
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 35
__FUNCTION__.1:
	.string	"vcuUtil_RtUpdataFrameRegParam_Jpeg"
	.zero	1
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 36
__FUNCTION__.0:
	.string	"vcuUtil_GetSliceQpFromFrameRegParam"
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
