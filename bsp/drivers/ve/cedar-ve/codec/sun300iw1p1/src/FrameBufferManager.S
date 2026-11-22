	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.align	1
	.type	enqueue, @function
enqueue:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	a5,0(a0)
	bne	a5,zero,.L2
	sw	a1,0(a0)
	.align	1
.L7:
	lw	s0,12(sp)
	sw	zero,352(a1)
	addi	sp,sp,16
	jr	ra
	.align	1
.L2:
	mv	a4,a5
	lw	a5,352(a5)
	bne	a5,zero,.L2
	sw	a1,352(a4)
	j	.L7
	.size	enqueue, .-enqueue
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cedarc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: \033[40;31mmalloc FrameBufferManager fail!\033[0m\n"
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: \033[40;31minputbuffer alloc quene buffer failed\033[0m\n"
	.text
	.align	1
	.globl	VencFbmCreate
	.type	VencFbmCreate, @function
VencFbmCreate:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	ra,60(sp)
	sw	s3,44(sp)
	addi	s0,sp,64
	lui	a5,%hi(kmalloc_caches)
	addi	a5,a5,%lo(kmalloc_caches)
	mv	s5,a0
	li	s1,4096
	lw	a0,48(a5)
	mv	s7,a1
	addi	a1,s1,-576
	mv	s6,a2
	mv	s4,a3
	call	kmem_cache_alloc
	mv	s2,a0
	bne	a0,zero,.L9
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L8
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	lw	a1,24(a5)
	li	a4,105
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	.align	1
.L8:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
	mv	a0,s2
	lw	s2,48(sp)
	addi	sp,sp,64
	jr	ra
	.align	1
.L9:
	addi	a2,s1,-1224
	li	a1,0
	call	memset
	li	a2,360
	mul	a2,s5,a2
	add	s3,s2,s1
	sw	s5,-1276(s3)
	mv	a0,a2
	sw	a2,-52(s0)
	call	vmalloc
	sw	a0,-1268(s3)
	lw	a2,-52(s0)
	bne	a0,zero,.L11
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L12
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	lw	a1,24(a5)
	li	a4,116
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	.align	1
.L12:
	mv	a0,s2
	call	kfree
	li	s2,0
	j	.L8
	.align	1
.L11:
	li	a1,0
	call	memset
	addi	a0,s1,-1256
	addi	s1,s1,-1260
	sw	s6,-1232(s3)
	sw	s4,-1228(s3)
	add	a0,s2,a0
	li	s4,0
	li	s6,360
	add	s1,s2,s1
	sw	s7,-1236(s3)
	call	kernel_mutex_init
	.align	1
.L13:
	bge	s4,s5,.L8
	mul	a5,s4,s6
	lw	a1,-1268(s3)
	mv	a0,s1
	add	a1,a1,a5
	addi	s4,s4,1
	call	enqueue
	j	.L13
	.size	VencFbmCreate, .-VencFbmCreate
	.align	1
	.globl	VencFbmDestroy
	.type	VencFbmDestroy, @function
VencFbmDestroy:
	beq	a0,zero,.L36
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	sw	s6,0(sp)
	li	a5,4096
	addi	s0,sp,32
	add	a4,a0,a5
	addi	a5,a5,-1252
	lw	s4,-1236(a4)
	lw	s5,-1232(a4)
	lw	s6,-1228(a4)
	mv	s1,a0
	addi	s3,a0,28
	add	s2,a0,a5
	.align	1
.L20:
	lw	a1,0(s3)
	beq	a1,zero,.L18
	mv	a3,s6
	mv	a2,s5
	mv	a0,s4
	call	__EncAdapterMemPfree
	.align	1
.L18:
	lw	a1,4(s3)
	beq	a1,zero,.L19
	mv	a3,s6
	mv	a2,s5
	mv	a0,s4
	call	__EncAdapterMemPfree
	.align	1
.L19:
	addi	s3,s3,352
	bne	s2,s3,.L20
	li	s2,4096
	add	s2,s1,s2
	lw	a0,-1268(s2)
	beq	a0,zero,.L21
	call	vfree
	sw	zero,-1268(s2)
	.align	1
.L21:
	mv	a0,s1
	call	kfree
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
.L36:
	ret
	.size	VencFbmDestroy, .-VencFbmDestroy
	.section	.rodata.str1.4
	.align	2
.LC3:
	.string	"%s: %s <%s:%u>: \033[40;31mfbm is NULL, please check\n\033[0m\n"
	.align	2
.LC4:
	.string	"%s: %s <%s:%u>: nSizeY = %d, nSizeC = %d\n"
	.align	2
.LC5:
	.string	"%s: %s <%s:%u>: \033[40;31mthe fbm buffer is overflow, max_num = %d\033[0m\n"
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: \033[40;31mABM_inputbuffer Y alloc error\033[0m\n"
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC8:
	.string	"pAddrPhyY=0x%p"
	.align	2
.LC9:
	.string	"\n"
	.align	2
.LC10:
	.string	"%s: %s <%s:%u>: \033[40;31mABM_inputbuffer C alloc error\033[0m\n"
	.align	2
.LC11:
	.string	"pAddrPhyC=0x%p"
	.text
	.align	1
	.globl	VencFbmAllocateBuffer
	.type	VencFbmAllocateBuffer, @function
VencFbmAllocateBuffer:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s3,44(sp)
	sw	ra,60(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	sw	s9,20(sp)
	sw	s10,16(sp)
	addi	s0,sp,64
	li	a5,4096
	add	a5,a0,a5
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	s4,-1236(a5)
	lw	s9,-1232(a5)
	lw	s10,-1228(a5)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	bne	a0,zero,.L40
	li	a4,6
	bleu	a5,a4,.L41
	.align	1
.L65:
	li	a0,-1
	.align	1
.L39:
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
	lw	s10,16(sp)
	addi	sp,sp,64
	jr	ra
	.align	1
.L41:
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+16)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC3)
	lw	a1,24(a5)
	li	a4,183
	addi	a3,a3,%lo(.LANCHOR0+16)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC3)
	.align	1
.L64:
	call	printk
	j	.L65
	.align	1
.L40:
	li	a4,3
	mv	s1,a0
	mv	s2,a1
	mv	s7,a2
	bgtu	a5,a4,.L43
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+16)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC4)
	lw	a6,4(s2)
	lw	a5,0(s2)
	lw	a1,12(a1)
	li	a4,187
	addi	a3,a3,%lo(.LANCHOR0+16)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L43:
	addi	a5,s1,20
	li	s5,0
	.align	1
.L45:
	lw	a4,0(a5)
	beq	a4,zero,.L44
	addi	s5,s5,1
	addi	a5,a5,352
	bnec	s5,8,.L45
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L65
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a1)
	lui	a3,%hi(.LANCHOR0+16)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC5)
	li	a5,8
	li	a4,196
	addi	a3,a3,%lo(.LANCHOR0+16)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC5)
	call	printk
	j	.L65
	.align	1
.L48:
	lw	a2,-1244(s8)
	sw	a0,-52(s0)
	mv	a0,s4
	call	__EncAdapterMemFlushCache
	lw	a1,-52(s0)
	mv	a0,s4
	sw	a1,28(s2)
	call	__EncAdapterMemGetPhysicAddressCpu
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	sw	a0,20(s2)
	bgtu	a4,a5,.L50
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+16)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,241
	addi	a3,a3,%lo(.LANCHOR0+16)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a1,20(s2)
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L50:
	li	s2,4096
	add	s2,s1,s2
	lw	a1,-1240(s2)
	beq	a1,zero,.L52
	mv	a3,s10
	mv	a2,s9
	mv	a0,s4
	call	__EncAdapterMemPalloc
	mv	a1,a0
	bne	a0,zero,.L53
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L65
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+16)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC10)
	lw	a1,24(a5)
	li	a4,248
	addi	a3,a3,%lo(.LANCHOR0+16)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC10)
	j	.L64
	.align	1
.L53:
	lw	a2,-1240(s2)
	li	s2,352
	sw	a0,-52(s0)
	mul	s2,s5,s2
	mv	a0,s4
	call	__EncAdapterMemFlushCache
	lw	a1,-52(s0)
	add	s2,s1,s2
	mv	a0,s4
	sw	a1,32(s2)
	call	__EncAdapterMemGetPhysicAddressCpu
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	sw	a0,24(s2)
	bgtu	a4,a5,.L52
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+16)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,255
	addi	a3,a3,%lo(.LANCHOR0+16)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a1,24(s2)
	lui	a0,%hi(.LC11)
	addi	a0,a0,%lo(.LC11)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L52:
	li	a5,4096
	add	s1,s1,a5
	lw	a5,-1280(s1)
	li	a2,352
	addi	a5,a5,1
	mv	a1,s6
	mv	a0,s7
	sw	a5,-1280(s1)
	call	memcpy
	li	a0,0
	j	.L39
	.align	1
.L44:
	li	s6,352
	mul	s6,s5,s6
	lw	a1,0(s2)
	add	s6,s1,s6
	beq	a1,zero,.L56
	addi	a1,a1,64
	.align	1
.L56:
	li	a5,4096
	add	a5,s1,a5
	sw	a1,-1244(a5)
	lw	a5,4(s2)
	beq	a5,zero,.L47
	addi	a5,a5,64
	.align	1
.L47:
	li	s2,352
	mul	s2,s5,s2
	li	s8,4096
	add	s8,s1,s8
	sw	a5,-1240(s8)
	add	s2,s1,s2
	li	a5,1
	sw	a5,324(s2)
	lw	a5,-1280(s8)
	mv	a3,s10
	mv	a2,s9
	mv	a0,s4
	sw	a5,0(s2)
	call	__EncAdapterMemPalloc
	mv	a1,a0
	bne	a0,zero,.L48
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L65
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+16)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC6)
	lw	a1,24(a5)
	li	a4,234
	addi	a3,a3,%lo(.LANCHOR0+16)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	j	.L64
	.size	VencFbmAllocateBuffer, .-VencFbmAllocateBuffer
	.section	.rodata.str1.4
	.align	2
.LC12:
	.string	"%s: %s <%s:%u>: \033[40;31mdequeue of buffer_list->empty_quene failed\033[0m\n"
	.text
	.align	1
	.globl	VencFbmAddValidBuffer
	.type	VencFbmAddValidBuffer, @function
VencFbmAddValidBuffer:
	addi	sp,sp,-32
	sw	s1,20(sp)
	li	s1,4096
	sw	s5,4(sp)
	add	s5,a0,s1
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	ra,28(sp)
	sw	s6,0(sp)
	addi	s0,sp,32
	addi	s1,s5,-1256
	mv	s2,a0
	mv	a0,s1
	lw	s6,-1236(s5)
	mv	s4,a1
	call	mutex_lock
	lw	s3,-1260(s5)
	bne	s3,zero,.L67
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L69
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+40)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC12)
	lw	a1,24(a5)
	li	a4,290
	addi	a3,a3,%lo(.LANCHOR0+40)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC12)
	call	printk
	.align	1
.L69:
	mv	a0,s1
	call	mutex_unlock
	li	a0,-1
	j	.L66
	.align	1
.L67:
	lw	a5,352(s3)
	sw	a5,-1260(s5)
	sw	zero,352(s3)
	lw	a5,344(s4)
	bnec	a5,1,.L71
	lw	a1,28(s4)
	beq	a1,zero,.L72
	lw	a2,-1244(s5)
	mv	a0,s6
	call	__EncAdapterMemFlushCache
	.align	1
.L72:
	lw	a1,32(s4)
	beq	a1,zero,.L71
	li	a5,4096
	add	a5,s2,a5
	lw	a2,-1240(a5)
	mv	a0,s6
	call	__EncAdapterMemFlushCache
	.align	1
.L71:
	li	a2,352
	mv	a1,s4
	mv	a0,s3
	call	memcpy
	li	s4,4096
	add	a0,s2,s4
	mv	a1,s3
	addi	a0,a0,-1264
	call	enqueue
	add	s2,s2,s4
	lw	a5,-1272(s2)
	mv	a0,s1
	addi	a5,a5,1
	sw	a5,-1272(s2)
	call	mutex_unlock
	li	a0,0
	.align	1
.L66:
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
	.size	VencFbmAddValidBuffer, .-VencFbmAddValidBuffer
	.align	1
	.globl	VencFbmRequestValidBuffer
	.type	VencFbmRequestValidBuffer, @function
VencFbmRequestValidBuffer:
	bne	a0,zero,.L83
	li	a0,-1
	ret
	.align	1
.L83:
	addi	sp,sp,-48
	sw	s3,28(sp)
	li	s3,4096
	sw	ra,44(sp)
	sw	s0,40(sp)
	sw	s1,36(sp)
	addi	s0,sp,48
	sw	s2,32(sp)
	mv	s1,a0
	add	a0,a0,s3
	addi	a0,a0,-1256
	mv	s2,a1
	sw	a0,-40(s0)
	add	s1,s1,s3
	call	mutex_lock
	lw	a1,-1264(s1)
	lw	a0,-40(s0)
	sw	a1,-36(s0)
	call	mutex_unlock
	lw	a1,-36(s0)
	li	a0,-1
	beq	a1,zero,.L82
	li	a2,352
	mv	a0,s2
	call	memcpy
	li	a0,0
	.align	1
.L82:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	addi	sp,sp,48
	jr	ra
	.size	VencFbmRequestValidBuffer, .-VencFbmRequestValidBuffer
	.section	.rodata.str1.4
	.align	2
.LC13:
	.string	"%s: %s <%s:%u>: buffer is not match, id = %lx, %lx\n"
	.align	2
.LC14:
	.string	"%s: %s <%s:%u>: \033[40;31mdequeue of buffer_list->valid_quene failed\033[0m\n"
	.text
	.align	1
	.globl	VencFbmReturnValidBuffer
	.type	VencFbmReturnValidBuffer, @function
VencFbmReturnValidBuffer:
	addi	sp,sp,-32
	sw	s2,16(sp)
	li	s2,4096
	sw	s3,12(sp)
	add	s3,a0,s2
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	addi	s3,s3,-1256
	mv	s1,a0
	mv	a0,s3
	mv	s4,a1
	call	mutex_lock
	add	a5,s1,s2
	lw	s2,-1264(a5)
	bne	s2,zero,.L93
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L95
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+64)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC14)
	lw	a1,24(a5)
	li	a4,349
	addi	a3,a3,%lo(.LANCHOR0+64)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC14)
	call	printk
	.align	1
.L95:
	mv	a0,s3
	call	mutex_unlock
	li	a0,-1
	j	.L92
	.align	1
.L93:
	lw	a4,352(s2)
	sw	a4,-1264(a5)
	sw	zero,352(s2)
	lw	a6,0(s2)
	lw	a5,0(s4)
	beq	a5,a6,.L96
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,5
	bgtu	a3,a4,.L96
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+64)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC13)
	lw	a1,20(a1)
	li	a4,341
	addi	a3,a3,%lo(.LANCHOR0+64)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L96:
	li	a2,352
	mv	a1,s4
	mv	a0,s2
	call	memcpy
	li	s4,4096
	add	a0,s1,s4
	mv	a1,s2
	addi	a0,a0,-1260
	call	enqueue
	add	s1,s1,s4
	lw	a5,-1272(s1)
	mv	a0,s3
	addi	a5,a5,-1
	sw	a5,-1272(s1)
	call	mutex_unlock
	li	a0,0
	.align	1
.L92:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
	.size	VencFbmReturnValidBuffer, .-VencFbmReturnValidBuffer
	.section	.rodata.str1.4
	.align	2
.LC15:
	.string	"%s: %s <%s:%u>: \033[40;31mResetFrameBuffer error, the fbm pointer is null\n\033[0m\n"
	.text
	.align	1
	.globl	VencFbmReset
	.type	VencFbmReset, @function
VencFbmReset:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	bne	a0,zero,.L100
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s4,-1
	bgtu	a4,a5,.L99
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+92)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC15)
	lw	a1,24(a5)
	li	a4,366
	addi	a3,a3,%lo(.LANCHOR0+92)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC15)
	call	printk
	.align	1
.L99:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	mv	a0,s4
	lw	s4,24(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L100:
	li	s3,4096
	add	s2,a0,s3
	lw	s6,-1276(s2)
	mv	s1,a0
	li	s4,0
	ble	s6,zero,.L99
	addi	s4,s3,-1256
	add	s4,a0,s4
	addi	s3,s3,-1260
	mv	a0,s4
	li	s5,0
	li	s7,360
	add	s1,s1,s3
	call	mutex_lock
	sw	zero,-1260(s2)
	sw	zero,-1264(s2)
	sw	zero,-1272(s2)
	.align	1
.L102:
	mul	a5,s5,s7
	lw	a1,-1268(s2)
	mv	a0,s1
	add	a1,a1,a5
	addi	s5,s5,1
	call	enqueue
	bne	s6,s5,.L102
	mv	a0,s4
	call	mutex_unlock
	li	s4,0
	j	.L99
	.size	VencFbmReset, .-VencFbmReset
	.align	1
	.globl	VencFbmGetValidBufferNum
	.type	VencFbmGetValidBufferNum, @function
VencFbmGetValidBufferNum:
	addi	sp,sp,-32
	sw	s2,16(sp)
	li	s2,4096
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	mv	s1,a0
	addi	a0,s2,-1256
	add	a0,s1,a0
	sw	a0,-20(s0)
	call	mutex_lock
	lw	a0,-20(s0)
	add	s1,s1,s2
	lw	s1,-1272(s1)
	call	mutex_unlock
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.size	VencFbmGetValidBufferNum, .-VencFbmGetValidBufferNum
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 14
__FUNCTION__.4:
	.string	"VencFbmCreate"
	.zero	2
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 22
__FUNCTION__.3:
	.string	"VencFbmAllocateBuffer"
	.zero	2
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 22
__FUNCTION__.2:
	.string	"VencFbmAddValidBuffer"
	.zero	2
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 25
__FUNCTION__.1:
	.string	"VencFbmReturnValidBuffer"
	.zero	3
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 13
__FUNCTION__.0:
	.string	"VencFbmReset"
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
