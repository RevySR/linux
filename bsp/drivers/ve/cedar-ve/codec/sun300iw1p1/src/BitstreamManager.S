	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cedarc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: vbv buf size[%d] is too small, set to %d\n"
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: \033[40;31mpSbmBuf == NULL.\033[0m\n"
	.align	2
.LC3:
	.string	"%s: %s <%s:%u>: just can palloc partial buffer for vbv: %d < %d\n"
	.align	2
.LC4:
	.string	"%s: %s <%s:%u>: \033[40;31mpSbm == NULL.\033[0m\n"
	.align	2
.LC5:
	.string	"%s: %s <%s:%u>: \033[40;31mcontext->nBSListQ.pStreamInfo == NULL.\033[0m\n"
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: BitStreamCreate OK, vbv BufferSize:%d\n"
	.text
	.align	1
	.globl	BitStreamCreate
	.type	BitStreamCreate, @function
BitStreamCreate:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s2,32(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s8,8(sp)
	sw	s9,4(sp)
	addi	s0,sp,48
	sw	ra,44(sp)
	sw	s1,36(sp)
	sw	s3,28(sp)
	sw	s7,12(sp)
	mv	s6,a5
	li	a5,32768
	mv	s9,a0
	mv	s8,a1
	mv	s2,a2
	mv	s4,a3
	mv	s5,a4
	bge	a2,a5,.L2
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	bgtu	a4,a5,.L18
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	mv	a5,a2
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	lw	a1,20(a1)
	li	a6,32768
	li	a4,46
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	.align	1
.L18:
	li	s2,32768
	.align	1
.L2:
	beqc	s8,1,.L19
	mv	s3,s2
	li	s7,-524288
	.align	1
.L7:
	mv	a3,s6
	mv	a2,s5
	mv	a1,s3
	mv	a0,s4
	bne	s9,zero,.L4
	call	__EncAdapterMemPalloc
	.align	1
.L26:
	mv	s1,a0
	bne	a0,zero,.L6
	add	s3,s3,s7
	bgt	s3,zero,.L7
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L1
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	lw	a1,24(a5)
	li	a4,73
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	.align	1
.L1:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	lw	s8,8(sp)
	lw	s9,4(sp)
	mv	a0,s1
	lw	s1,36(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L4:
	call	__EncAdapterMemNoCachePalloc
	j	.L26
	.align	1
.L19:
	li	s7,0
	j	.L3
	.align	1
.L11:
	li	a2,84
	li	a1,0
	call	memset
	li	a5,-1
	li	a0,155648
	sw	a5,76(s1)
	call	vmalloc
	sw	s8,80(s1)
	sw	a0,40(s1)
	bne	a0,zero,.L13
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L14
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC5)
	lw	a1,24(a5)
	li	a4,102
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC5)
	call	printk
	.align	1
.L14:
	mv	a0,s1
	call	kfree
	mv	a3,s6
	mv	a2,s5
	mv	a1,s7
	mv	a0,s4
	li	s1,0
	call	__EncAdapterMemPfree
	j	.L1
	.align	1
.L13:
	li	a2,155648
	li	a1,0
	call	memset
	addi	a0,s1,4
	call	kernel_mutex_init
	sw	s4,64(s1)
	sw	s5,68(s1)
	sw	s6,72(s1)
	beqc	s8,1,.L15
	mv	a1,s7
	mv	a0,s4
	sw	s7,16(s1)
	call	__EncAdapterMemGetPhysicAddress
	addi	a5,s2,-1
	sw	a0,24(s1)
	add	a0,a0,a5
	sw	a0,20(s1)
	sw	s2,28(s1)
	.align	1
.L15:
	li	a5,1024
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	sw	a5,44(s1)
	sw	zero,32(s1)
	li	a5,3
	sw	zero,36(s1)
	sw	zero,48(s1)
	sw	zero,52(s1)
	sw	zero,56(s1)
	sw	zero,60(s1)
	bgtu	a4,a5,.L1
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,12(a1)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	mv	a5,s2
	li	a4,140
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	j	.L1
	.align	1
.L6:
	beq	s3,s2,.L10
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	bgtu	a4,a5,.L10
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC3)
	lw	a1,20(a1)
	mv	a6,s2
	mv	a5,s3
	li	a4,79
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC3)
	call	printk
	.align	1
.L10:
	mv	a2,s3
	mv	a1,s1
	mv	a0,s4
	mv	s7,s1
	mv	s2,s3
	call	__EncAdapterMemFlushCache
	.align	1
.L3:
	lui	a5,%hi(kmalloc_caches)
	addi	a5,a5,%lo(kmalloc_caches)
	lw	a0,28(a5)
	li	a1,4096
	addi	a1,a1,-576
	call	kmem_cache_alloc
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	mv	s1,a0
	bne	a0,zero,.L11
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L12
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC4)
	lw	a1,24(a5)
	li	a4,89
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L12:
	mv	a3,s6
	mv	a2,s5
	mv	a1,s7
	mv	a0,s4
	call	__EncAdapterMemPfree
	j	.L1
	.size	BitStreamCreate, .-BitStreamCreate
	.align	1
	.globl	BitStreamDestroy
	.type	BitStreamDestroy, @function
BitStreamDestroy:
	beq	a0,zero,.L41
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a1,16(a0)
	mv	s1,a0
	beq	a1,zero,.L29
	lw	a5,80(a0)
	bne	a5,zero,.L29
	lw	a3,72(a0)
	lw	a2,68(a0)
	lw	a0,64(a0)
	call	__EncAdapterMemPfree
	sw	zero,16(s1)
	.align	1
.L29:
	lw	a0,40(s1)
	beq	a0,zero,.L30
	call	vfree
	sw	zero,40(s1)
	.align	1
.L30:
	mv	a0,s1
	call	kfree
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L41:
	ret
	.size	BitStreamDestroy, .-BitStreamDestroy
	.section	.rodata.str1.4
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: \033[40;31mBitStreamManager == NULL.\033[0m\n"
	.text
	.align	1
	.globl	BitStreamBaseAddress
	.type	BitStreamBaseAddress, @function
BitStreamBaseAddress:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	mv	s1,a0
	bne	a0,zero,.L45
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L46
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+16)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	lw	a1,24(a5)
	li	a4,174
	addi	a3,a3,%lo(.LANCHOR0+16)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L46:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L45:
	lw	s1,16(a0)
	j	.L46
	.size	BitStreamBaseAddress, .-BitStreamBaseAddress
	.align	1
	.globl	BitStreamBasePhyAddress
	.type	BitStreamBasePhyAddress, @function
BitStreamBasePhyAddress:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	mv	s1,a0
	bne	a0,zero,.L49
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L50
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+40)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	lw	a1,24(a5)
	li	a4,185
	addi	a3,a3,%lo(.LANCHOR0+40)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L50:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L49:
	lw	s1,24(a0)
	j	.L50
	.size	BitStreamBasePhyAddress, .-BitStreamBasePhyAddress
	.align	1
	.globl	BitStreamEndPhyAddress
	.type	BitStreamEndPhyAddress, @function
BitStreamEndPhyAddress:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	mv	s1,a0
	bne	a0,zero,.L53
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L54
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+64)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	lw	a1,24(a5)
	li	a4,196
	addi	a3,a3,%lo(.LANCHOR0+64)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L54:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L53:
	lw	s1,20(a0)
	j	.L54
	.size	BitStreamEndPhyAddress, .-BitStreamEndPhyAddress
	.align	1
	.globl	BitStreamBufferSize
	.type	BitStreamBufferSize, @function
BitStreamBufferSize:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	sw	s1,4(sp)
	bne	a0,zero,.L57
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,0
	bgtu	a4,a5,.L56
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+88)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	lw	a1,24(a5)
	li	a4,207
	addi	a3,a3,%lo(.LANCHOR0+88)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L56:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L57:
	lw	s1,28(a0)
	j	.L56
	.size	BitStreamBufferSize, .-BitStreamBufferSize
	.align	1
	.globl	BitStreamFreeBufferSize
	.type	BitStreamFreeBufferSize, @function
BitStreamFreeBufferSize:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	sw	s1,4(sp)
	bne	a0,zero,.L62
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,0
	bgtu	a4,a5,.L61
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+108)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	lw	a1,24(a5)
	li	a4,218
	addi	a3,a3,%lo(.LANCHOR0+108)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L61:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L62:
	lw	s1,28(a0)
	lw	a5,36(a0)
	sub	s1,s1,a5
	j	.L61
	.size	BitStreamFreeBufferSize, .-BitStreamFreeBufferSize
	.align	1
	.globl	BitStreamFrameNum
	.type	BitStreamFrameNum, @function
BitStreamFrameNum:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	sw	s1,4(sp)
	bne	a0,zero,.L67
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,-1
	bgtu	a4,a5,.L66
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+132)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	lw	a1,24(a5)
	li	a4,229
	addi	a3,a3,%lo(.LANCHOR0+132)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L66:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L67:
	lw	s1,48(a0)
	j	.L66
	.size	BitStreamFrameNum, .-BitStreamFrameNum
	.align	1
	.globl	BitStreamWriteOffset
	.type	BitStreamWriteOffset, @function
BitStreamWriteOffset:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	sw	s1,4(sp)
	bne	a0,zero,.L72
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,-1
	bgtu	a4,a5,.L71
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+152)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	lw	a1,24(a5)
	li	a4,240
	addi	a3,a3,%lo(.LANCHOR0+152)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L71:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L72:
	lw	s1,32(a0)
	j	.L71
	.size	BitStreamWriteOffset, .-BitStreamWriteOffset
	.section	.rodata.str1.4
	.align	2
.LC8:
	.string	"%s: %s <%s:%u>: \033[40;31mparam error.\033[0m\n"
	.align	2
.LC9:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC10:
	.string	"******** nStreamLength = %d"
	.align	2
.LC11:
	.string	"\n"
	.align	2
.LC12:
	.string	"%s: %s <%s:%u>: nValidFrameNum > nMaxFrameNum, data frames will be discarded, cnt %d\n"
	.align	2
.LC13:
	.string	"%s: %s <%s:%u>: \033[40;31mpStreamInfo->nStreamLength[%d] > freebuffer[%d]\n\033[0m\n"
	.align	2
.LC14:
	.string	"nLen=%d,the_data:%x,%x,%x,%x"
	.text
	.align	1
	.globl	BitStreamAddOneBitstream
	.type	BitStreamAddOneBitstream, @function
BitStreamAddOneBitstream:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s6,0(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	lui	s6,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s6)
	beq	a0,zero,.L77
	mv	s3,a1
	bne	a1,zero,.L78
	.align	1
.L77:
	li	a4,6
	li	s1,-1
	bgtu	a5,a4,.L76
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+176)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC8)
	lw	a1,24(a5)
	li	a4,256
	addi	a3,a3,%lo(.LANCHOR0+176)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC8)
	call	printk
	.align	1
.L76:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	lw	s6,0(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L78:
	li	a4,2
	mv	s1,a0
	bgtu	a5,a4,.L80
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+176)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC9)
	li	a4,259
	addi	a3,a3,%lo(.LANCHOR0+176)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC9)
	call	printk
	lw	a1,4(s3)
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC11)
	addi	a0,a0,%lo(.LC11)
	call	printk
	.align	1
.L80:
	addi	s5,s1,4
	mv	a0,s5
	call	mutex_lock
	lw	a4,48(s1)
	lw	a5,44(s1)
	blt	a4,a5,.L81
	lui	s1,%hi(cnt.6)
	lw	a5,%lo(cnt.6)(s1)
	li	a4,500
	remu	a4,a5,a4
	bne	a4,zero,.L82
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s6)
	li	a4,5
	bgtu	a3,a4,.L82
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+176)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC12)
	lw	a1,20(a1)
	li	a4,265
	addi	a3,a3,%lo(.LANCHOR0+176)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC12)
	call	printk
	.align	1
.L82:
	lw	a5,%lo(cnt.6)(s1)
	addi	a5,a5,1
	sw	a5,%lo(cnt.6)(s1)
	.align	1
.L84:
	mv	a0,s5
	li	s1,-1
	call	mutex_unlock
	j	.L76
	.align	1
.L81:
	lw	a6,28(s1)
	lw	a4,36(s1)
	lw	a5,4(s3)
	sub	a6,a6,a4
	ble	a5,a6,.L83
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s6)
	li	a4,6
	bgtu	a3,a4,.L84
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a1)
	lui	a3,%hi(.LANCHOR0+176)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC13)
	li	a4,277
	addi	a3,a3,%lo(.LANCHOR0+176)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC13)
	call	printk
	j	.L84
	.align	1
.L83:
	lw	s2,60(s1)
	li	s4,152
	mul	s4,s2,s4
	lw	a0,40(s1)
	li	a2,152
	add	a0,a0,s4
	mv	a1,s3
	call	memcpy
	lw	a5,40(s1)
	add	s4,a5,s4
	sw	s2,20(s4)
	lw	a5,44(s1)
	addi	s2,s2,1
	blt	s2,a5,.L85
	li	s2,0
	.align	1
.L85:
	lw	a5,48(s1)
	sw	s2,60(s1)
	addi	a5,a5,1
	sw	a5,48(s1)
	lw	a5,52(s1)
	lw	a4,36(s1)
	addi	a5,a5,1
	sw	a5,52(s1)
	lw	a5,4(s3)
	addi	a5,a5,63
	andi	a5,a5,-64
	add	a5,a4,a5
	sw	a5,36(s1)
	lbu	a5,0(s1)
	bnec	a5,1,.L87
	lw	s4,4(s3)
	lw	a5,32(s1)
	lw	s2,16(s1)
	addi	s4,s4,-4
	add	s2,s2,a5
	srai	a5,s4,24
	sb	a5,0(s2)
	srai	a5,s4,16
	sb	a5,1(s2)
	srai	a5,s4,8
	sb	a5,2(s2)
	sb	s4,3(s2)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s6)
	li	a5,2
	bgtu	a4,a5,.L87
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+176)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC9)
	li	a4,308
	addi	a3,a3,%lo(.LANCHOR0+176)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC9)
	call	printk
	lbu	a5,3(s2)
	lbu	a4,2(s2)
	lbu	a3,1(s2)
	lbu	a2,0(s2)
	lui	a0,%hi(.LC14)
	addi	a0,a0,%lo(.LC14)
	mv	a1,s4
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC11)
	addi	a0,a0,%lo(.LC11)
	call	printk
	.align	1
.L87:
	lw	a5,4(s3)
	lw	a4,32(s1)
	addi	a5,a5,63
	andi	a5,a5,-64
	add	a5,a5,a4
	lw	a4,28(s1)
	bgt	a4,a5,.L89
	sub	a5,a5,a4
	.align	1
.L89:
	mv	a0,s5
	sw	a5,32(s1)
	li	s1,0
	call	mutex_unlock
	j	.L76
	.size	BitStreamAddOneBitstream, .-BitStreamAddOneBitstream
	.section	.rodata.str1.4
	.align	2
.LC15:
	.string	"%s: %s <%s:%u>: \033[40;31mhandle == NULL\033[0m\n"
	.align	2
.LC16:
	.string	"nUnReadFrameNum == 0."
	.align	2
.LC17:
	.string	"%s: %s <%s:%u>: \033[40;31mrequest failed.\033[0m\n"
	.text
	.align	1
	.globl	BitStreamGetOneBitstream
	.type	BitStreamGetOneBitstream, @function
BitStreamGetOneBitstream:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	mv	s1,a0
	bne	a0,zero,.L96
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L97
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+204)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC15)
	lw	a1,24(a5)
	li	a4,330
	addi	a3,a3,%lo(.LANCHOR0+204)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC15)
	call	printk
	.align	1
.L97:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L96:
	addi	s3,a0,4
	mv	a0,s3
	call	mutex_lock
	lw	a4,52(s1)
	bne	a4,zero,.L98
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	bgtu	a4,a5,.L101
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+204)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC9)
	li	a4,337
	addi	a3,a3,%lo(.LANCHOR0+204)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC9)
	call	printk
	lui	a0,%hi(.LC16)
	addi	a0,a0,%lo(.LC16)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC11)
	addi	a0,a0,%lo(.LC11)
	call	printk
	.align	1
.L101:
	mv	a0,s3
	li	s1,0
	call	mutex_unlock
	j	.L97
	.align	1
.L98:
	lw	a5,56(s1)
	li	s2,152
	mul	a3,a5,s2
	lw	s2,40(s1)
	add	s2,s2,a3
	bne	s2,zero,.L100
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L101
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a5)
	lui	a3,%hi(.LANCHOR0+204)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC17)
	li	a4,346
	addi	a3,a3,%lo(.LANCHOR0+204)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC17)
	call	printk
	j	.L101
	.align	1
.L100:
	addi	a4,a4,-1
	addi	a5,a5,1
	sw	a4,52(s1)
	lw	a4,44(s1)
	sw	a5,56(s1)
	blt	a5,a4,.L102
	sw	zero,56(s1)
	.align	1
.L102:
	mv	a0,s3
	mv	s1,s2
	call	mutex_unlock
	j	.L97
	.size	BitStreamGetOneBitstream, .-BitStreamGetOneBitstream
	.section	.rodata.str1.4
	.align	2
.LC18:
	.string	"request failed."
	.align	2
.LC19:
	.string	"get bitstream info, offset = %d, len = %d"
	.text
	.align	1
	.globl	BitStreamGetOneBitstreamInfo
	.type	BitStreamGetOneBitstreamInfo, @function
BitStreamGetOneBitstreamInfo:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	sw	s3,12(sp)
	mv	s1,a0
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	bne	a0,zero,.L105
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L106
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+232)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC15)
	lw	a1,24(a5)
	li	a4,368
	addi	a3,a3,%lo(.LANCHOR0+232)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC15)
	call	printk
	.align	1
.L106:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L105:
	addi	s3,a0,4
	mv	a0,s3
	call	mutex_lock
	lw	a5,52(s1)
	bne	a5,zero,.L107
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L108
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+232)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC9)
	li	a4,375
	addi	a3,a3,%lo(.LANCHOR0+232)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC9)
	call	printk
	lui	a0,%hi(.LC16)
	addi	a0,a0,%lo(.LC16)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC11)
	addi	a0,a0,%lo(.LC11)
	call	printk
	.align	1
.L108:
	mv	a0,s3
	li	s1,0
	call	mutex_unlock
	j	.L106
	.align	1
.L107:
	lw	a4,56(s1)
	li	a5,152
	mul	a5,a5,a4
	lw	s1,40(s1)
	add	s1,s1,a5
	bne	s1,zero,.L109
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L110
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+232)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC9)
	li	a4,384
	addi	a3,a3,%lo(.LANCHOR0+232)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC9)
	call	printk
	lui	a0,%hi(.LC18)
	addi	a0,a0,%lo(.LC18)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC11)
	addi	a0,a0,%lo(.LC11)
	call	printk
	.align	1
.L110:
	mv	a0,s3
	call	mutex_unlock
	j	.L106
	.align	1
.L109:
	mv	a0,s3
	call	mutex_unlock
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L106
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+232)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC9)
	li	a4,389
	addi	a3,a3,%lo(.LANCHOR0+232)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC9)
	call	printk
	lw	a2,4(s1)
	lw	a1,0(s1)
	lui	a0,%hi(.LC19)
	addi	a0,a0,%lo(.LC19)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC11)
	addi	a0,a0,%lo(.LC11)
	call	printk
	j	.L106
	.size	BitStreamGetOneBitstreamInfo, .-BitStreamGetOneBitstreamInfo
	.section	.rodata.str1.4
	.align	2
.LC20:
	.string	"nUnReturnNum = %d, nValidFrameNum = %d, nUnReadFrameNum = %d"
	.text
	.align	1
	.globl	BitStreamGetUnReturnNum
	.type	BitStreamGetUnReturnNum, @function
BitStreamGetUnReturnNum:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	lui	s4,%hi(CDC_GLOBAL_LOG_LEVEL)
	bne	a0,zero,.L113
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,6
	li	s2,0
	bgtu	a4,a5,.L112
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+264)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC15)
	lw	a1,24(a5)
	li	a4,400
	addi	a3,a3,%lo(.LANCHOR0+264)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC15)
	call	printk
	.align	1
.L112:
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
.L113:
	addi	s3,a0,4
	mv	s1,a0
	mv	a0,s3
	call	mutex_lock
	lw	a5,52(s1)
	lw	s2,48(s1)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	sub	s2,s2,a5
	li	a5,2
	bgtu	a4,a5,.L115
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+264)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC9)
	li	a4,407
	addi	a3,a3,%lo(.LANCHOR0+264)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC9)
	call	printk
	lw	a3,52(s1)
	lw	a2,48(s1)
	lui	a0,%hi(.LC20)
	addi	a0,a0,%lo(.LC20)
	mv	a1,s2
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC11)
	addi	a0,a0,%lo(.LC11)
	call	printk
	.align	1
.L115:
	mv	a0,s3
	call	mutex_unlock
	j	.L112
	.size	BitStreamGetUnReturnNum, .-BitStreamGetUnReturnNum
	.section	.rodata.str1.4
	.align	2
.LC21:
	.string	"nValidFrameNum = %d, nUnReadFrameNum = %d"
	.text
	.align	1
	.globl	BitStreamGetUnReadNum
	.type	BitStreamGetUnReadNum, @function
BitStreamGetUnReadNum:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	lui	s4,%hi(CDC_GLOBAL_LOG_LEVEL)
	bne	a0,zero,.L119
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,6
	li	s2,0
	bgtu	a4,a5,.L118
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+288)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC15)
	lw	a1,24(a5)
	li	a4,421
	addi	a3,a3,%lo(.LANCHOR0+288)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC15)
	call	printk
	.align	1
.L118:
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
.L119:
	addi	s3,a0,4
	mv	s1,a0
	mv	a0,s3
	call	mutex_lock
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,2
	lw	s2,52(s1)
	bgtu	a4,a5,.L121
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+288)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC9)
	li	a4,428
	addi	a3,a3,%lo(.LANCHOR0+288)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC9)
	call	printk
	lw	a2,52(s1)
	lw	a1,48(s1)
	lui	a0,%hi(.LC21)
	addi	a0,a0,%lo(.LC21)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC11)
	addi	a0,a0,%lo(.LC11)
	call	printk
	.align	1
.L121:
	mv	a0,s3
	call	mutex_unlock
	j	.L118
	.size	BitStreamGetUnReadNum, .-BitStreamGetUnReadNum
	.section	.rodata.str1.4
	.align	2
.LC22:
	.string	"%s: %s <%s:%u>: \033[40;31mpStreamInfo->nID is error\033[0m\n"
	.align	2
.LC23:
	.string	"%s: %s <%s:%u>: \033[40;31mno valid frame.\033[0m\n"
	.text
	.align	1
	.globl	BitStreamReturnOneBitstream
	.type	BitStreamReturnOneBitstream, @function
BitStreamReturnOneBitstream:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	mv	s1,a0
	bne	a0,zero,.L125
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L124
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+312)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	lw	a1,24(a5)
	li	a4,442
	addi	a3,a3,%lo(.LANCHOR0+312)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L124:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L125:
	lw	a5,20(a1)
	mv	s3,a1
	blt	a5,zero,.L127
	lw	a4,44(a0)
	ble	a5,a4,.L128
	.align	1
.L127:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L128
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+312)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC22)
	lw	a1,24(a5)
	li	a4,448
	addi	a3,a3,%lo(.LANCHOR0+312)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC22)
	call	printk
	.align	1
.L128:
	addi	s2,s1,4
	mv	a0,s2
	call	mutex_lock
	lw	a4,48(s1)
	bne	a4,zero,.L129
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L130
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+312)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC23)
	lw	a1,24(a5)
	li	a4,454
	addi	a3,a3,%lo(.LANCHOR0+312)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC23)
	call	printk
	.align	1
.L130:
	mv	a0,s2
	li	s1,-1
	call	mutex_unlock
	j	.L124
	.align	1
.L129:
	lw	a3,20(s3)
	li	a2,152
	mul	a3,a3,a2
	lw	a5,40(s1)
	addi	a4,a4,-1
	add	a5,a5,a3
	lw	a5,4(a5)
	sw	a4,48(s1)
	addi	a5,a5,63
	lw	a4,36(s1)
	andi	a5,a5,-64
	sub	a5,a4,a5
	mv	a0,s2
	sw	a5,36(s1)
	li	s1,0
	call	mutex_unlock
	j	.L124
	.size	BitStreamReturnOneBitstream, .-BitStreamReturnOneBitstream
	.align	1
	.globl	BitStreamReset
	.type	BitStreamReset, @function
BitStreamReset:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	bne	a0,zero,.L134
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,-1
	bgtu	a4,a5,.L133
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+340)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	lw	a1,24(a5)
	li	a4,473
	addi	a3,a3,%lo(.LANCHOR0+340)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L133:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L134:
	addi	s2,a0,4
	mv	s1,a0
	mv	a0,s2
	mv	s3,a1
	call	mutex_lock
	lw	a0,40(s1)
	li	a5,1024
	li	a2,155648
	li	a1,0
	sw	a5,44(s1)
	sw	zero,32(s1)
	sw	zero,36(s1)
	sw	zero,48(s1)
	sw	zero,52(s1)
	sw	zero,56(s1)
	sw	zero,60(s1)
	call	memset
	lw	a5,80(s1)
	bne	a5,zero,.L136
	lw	a2,28(s1)
	lw	a1,16(s1)
	mv	a0,s3
	call	__EncAdapterMemFlushCache
	.align	1
.L136:
	mv	a0,s2
	li	s1,0
	call	mutex_unlock
	j	.L133
	.size	BitStreamReset, .-BitStreamReset
	.align	1
	.globl	BitstreamUpdatePackInfo
	.type	BitstreamUpdatePackInfo, @function
BitstreamUpdatePackInfo:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	a3,52(a0)
	addi	a4,a0,56
	addi	a5,a3,-1
	bge	a5,zero,.L140
	li	a5,0
	.align	1
.L140:
	li	a6,12
	mul	a5,a5,a6
	mul	a3,a3,a6
	add	a5,a4,a5
	add	a4,a4,a3
	lw	a3,4(a5)
	lw	a5,8(a5)
	sw	a1,8(a4)
	add	a5,a3,a5
	sw	a5,4(a4)
	sw	a2,0(a4)
	lw	a5,52(a0)
	lw	s0,12(sp)
	addi	a5,a5,1
	sw	a5,52(a0)
	addi	sp,sp,16
	jr	ra
	.size	BitstreamUpdatePackInfo, .-BitstreamUpdatePackInfo
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.15, @object
	.size	__FUNCTION__.15, 16
__FUNCTION__.15:
	.string	"BitStreamCreate"
	.type	__FUNCTION__.14, @object
	.size	__FUNCTION__.14, 21
__FUNCTION__.14:
	.string	"BitStreamBaseAddress"
	.zero	3
	.type	__FUNCTION__.13, @object
	.size	__FUNCTION__.13, 24
__FUNCTION__.13:
	.string	"BitStreamBasePhyAddress"
	.type	__FUNCTION__.12, @object
	.size	__FUNCTION__.12, 23
__FUNCTION__.12:
	.string	"BitStreamEndPhyAddress"
	.zero	1
	.type	__FUNCTION__.11, @object
	.size	__FUNCTION__.11, 20
__FUNCTION__.11:
	.string	"BitStreamBufferSize"
	.type	__FUNCTION__.10, @object
	.size	__FUNCTION__.10, 24
__FUNCTION__.10:
	.string	"BitStreamFreeBufferSize"
	.type	__FUNCTION__.9, @object
	.size	__FUNCTION__.9, 18
__FUNCTION__.9:
	.string	"BitStreamFrameNum"
	.zero	2
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 21
__FUNCTION__.8:
	.string	"BitStreamWriteOffset"
	.zero	3
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 25
__FUNCTION__.7:
	.string	"BitStreamAddOneBitstream"
	.zero	3
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 25
__FUNCTION__.5:
	.string	"BitStreamGetOneBitstream"
	.zero	3
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 29
__FUNCTION__.4:
	.string	"BitStreamGetOneBitstreamInfo"
	.zero	3
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 24
__FUNCTION__.3:
	.string	"BitStreamGetUnReturnNum"
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 22
__FUNCTION__.2:
	.string	"BitStreamGetUnReadNum"
	.zero	2
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 28
__FUNCTION__.1:
	.string	"BitStreamReturnOneBitstream"
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 15
__FUNCTION__.0:
	.string	"BitStreamReset"
	.section	.sbss,"aw",@nobits
	.align	2
	.type	cnt.6, @object
	.size	cnt.6, 4
cnt.6:
	.zero	4
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
