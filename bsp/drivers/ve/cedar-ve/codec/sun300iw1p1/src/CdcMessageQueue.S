	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.align	1
	.type	kmalloc_array.constprop.0, @function
kmalloc_array.constprop.0:
	mv	a5,a0
	mulhu	a5,a5,a1
	mul	a0,a0,a1
	bne	a5,zero,.L8
	addi	sp,sp,-16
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
	.align	1
.L8:
	li	a0,0
	ret
	.size	kmalloc_array.constprop.0, .-kmalloc_array.constprop.0
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cedarc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: nMessageSize = %d\n"
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: \033[40;31m%s, allocate memory fail.\033[0m\n"
	.align	2
.LC3:
	.string	"%s: %s <%s:%u>: \033[40;31m%s, allocate memory for message nodes fail.\033[0m\n"
	.text
	.align	1
	.globl	CdcMessageQueueCreate
	.type	CdcMessageQueueCreate, @function
CdcMessageQueueCreate:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	sw	s1,20(sp)
	sw	s5,4(sp)
	sw	s6,0(sp)
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,3
	mv	s4,a0
	mv	s2,a1
	bgtu	a4,a5,.L14
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	lw	a1,12(a1)
	li	a5,20
	li	a4,51
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	.align	1
.L14:
	lui	a5,%hi(kmalloc_caches)
	addi	a5,a5,%lo(kmalloc_caches)
	lw	a0,24(a5)
	li	a1,4096
	addi	a1,a1,-576
	call	kmem_cache_alloc
	mv	s1,a0
	bne	a0,zero,.L15
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L13
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	lw	a1,24(a1)
	mv	a5,s2
	li	a4,56
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	.align	1
.L13:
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
.L15:
	li	a2,48
	li	a1,0
	call	memset
	mv	a0,s2
	call	strlen
	addi	a1,a0,1
	li	a0,1
	call	kmalloc_array.constprop.0
	mv	s5,a0
	sw	a0,0(s1)
	mv	a0,s2
	call	strlen
	mv	a1,s2
	addi	a2,a0,1
	mv	a0,s5
	call	memcpy
	li	a1,12
	mv	a0,s4
	call	kmalloc_array.constprop.0
	sw	a0,12(s1)
	li	s2,0
	li	s6,12
	bne	a0,zero,.L17
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L18
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC3)
	lw	a5,0(s1)
	lw	a1,24(a1)
	li	a4,67
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC3)
	call	printk
	.align	1
.L18:
	lw	a0,0(s1)
	beq	a0,zero,.L25
	call	kfree
	sw	zero,0(s1)
	.align	1
.L25:
	mv	a0,s1
	call	kfree
	li	s1,0
	j	.L13
	.align	1
.L26:
	mul	s3,s2,s6
	lw	s5,12(s1)
	li	a1,20
	li	a0,1
	call	kmalloc_array.constprop.0
	add	s5,s5,s3
	sw	a0,8(s5)
	lw	a5,12(s1)
	add	s3,a5,s3
	lw	a5,8(s3)
	bne	a5,zero,.L42
	li	s3,0
	li	s5,12
	j	.L20
	.align	1
.L23:
	mul	s4,s3,s5
	lw	a4,12(s1)
	add	a4,a4,s4
	lw	a0,8(a4)
	beq	a0,zero,.L22
	call	kfree
	lw	a5,12(s1)
	add	a5,a5,s4
	sw	zero,8(a5)
	.align	1
.L22:
	addi	s3,s3,1
	.align	1
.L20:
	bne	s2,s3,.L23
	lw	a0,0(s1)
	beq	a0,zero,.L24
	call	kfree
	sw	zero,0(s1)
	.align	1
.L24:
	lw	a0,12(s1)
	beq	a0,zero,.L25
	call	kfree
	sw	zero,12(s1)
	j	.L25
	.align	1
.L42:
	addi	s2,s2,1
	.align	1
.L17:
	blt	s2,s4,.L26
	li	a5,20
	addi	a0,s1,24
	sw	a5,20(s1)
	sw	s4,16(s1)
	call	kernel_mutex_init
	addi	a5,s1,40
	sw	zero,36(s1)
	sw	a5,40(s1)
	sw	a5,44(s1)
	j	.L13
	.size	CdcMessageQueueCreate, .-CdcMessageQueueCreate
	.align	1
	.globl	CdcMessageQueueDestroy
	.type	CdcMessageQueueDestroy, @function
CdcMessageQueueDestroy:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	sw	s3,12(sp)
	mv	s1,a0
	li	s2,0
	li	s4,12
	.align	1
.L45:
	lw	a5,16(s1)
	lw	a0,12(s1)
	bgt	a5,s2,.L47
	beq	a0,zero,.L48
	call	kfree
	sw	zero,12(s1)
	.align	1
.L48:
	lw	a0,0(s1)
	beq	a0,zero,.L49
	call	kfree
	sw	zero,0(s1)
	.align	1
.L49:
	beq	s1,zero,.L44
	mv	a0,s1
	call	kfree
	.align	1
.L44:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L47:
	mul	s3,s2,s4
	add	a0,a0,s3
	lw	a0,8(a0)
	beq	a0,zero,.L46
	call	kfree
	lw	a5,12(s1)
	add	a5,a5,s3
	sw	zero,8(a5)
	.align	1
.L46:
	addi	s2,s2,1
	j	.L45
	.size	CdcMessageQueueDestroy, .-CdcMessageQueueDestroy
	.section	.rodata.str1.4
	.align	2
.LC4:
	.string	"%s: %s <%s:%u>: \033[40;31m%s, message count exceed, current message count = %d, max message count = %d, msgId = %d\033[0m\n"
	.align	2
.LC5:
	.string	"%s: %s <%s:%u>: \033[40;31mnode is NULL!\033[0m\n"
	.text
	.align	1
	.globl	CdcMessageQueuePostMessage
	.type	CdcMessageQueuePostMessage, @function
CdcMessageQueuePostMessage:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	addi	s0,sp,64
	sw	s4,40(sp)
	sw	ra,60(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	addi	s4,a0,24
	mv	s1,a0
	mv	a0,s4
	sw	a1,-36(s0)
	call	mutex_lock
	lw	a6,8(s1)
	lw	a7,16(s1)
	lw	a1,-36(s0)
	blt	a6,a7,.L65
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L74
	lw	a5,0(a1)
	lui	a0,%hi(CDC_LOG_LEVEL_NAME)
	addi	a0,a0,%lo(CDC_LOG_LEVEL_NAME)
	sw	a5,0(sp)
	lui	a3,%hi(.LANCHOR0+24)
	lw	a1,24(a0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC4)
	lw	a5,0(s1)
	li	a4,138
	addi	a3,a3,%lo(.LANCHOR0+24)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L74:
	mv	a0,s4
	li	s3,-1
	call	mutex_unlock
	.align	1
.L64:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s4,40(sp)
	mv	a0,s3
	lw	s3,44(sp)
	addi	sp,sp,64
	jr	ra
	.align	1
.L65:
	lw	s2,12(s1)
	li	a5,0
	.align	1
.L68:
	bgt	a7,a5,.L70
	.align	1
.L71:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L74
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a5)
	lui	a3,%hi(.LANCHOR0+24)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC5)
	li	a4,169
	addi	a3,a3,%lo(.LANCHOR0+24)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC5)
	call	printk
	j	.L74
	.align	1
.L70:
	lw	s3,4(s2)
	beq	s3,zero,.L69
	addi	a5,a5,1
	addi	s2,s2,12
	j	.L68
	.align	1
.L69:
	beq	s2,zero,.L71
	lw	a2,20(s1)
	lw	a0,8(s2)
	call	memcpy
	li	a5,1
	sw	a5,4(s2)
	sw	zero,0(s2)
	lw	a5,4(s1)
	bne	a5,zero,.L72
	sw	s2,4(s1)
	.align	1
.L73:
	lw	a5,8(s1)
	mv	a0,s4
	addi	a5,a5,1
	sw	a5,8(s1)
	call	mutex_unlock
	addi	a0,s1,36
	call	up
	j	.L64
	.align	1
.L72:
	mv	a4,a5
	lw	a5,0(a5)
	bne	a5,zero,.L72
	sw	s2,0(a4)
	j	.L73
	.size	CdcMessageQueuePostMessage, .-CdcMessageQueuePostMessage
	.section	.rodata.str1.4
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: %s, flush messages.\n"
	.text
	.align	1
	.globl	CdcMessageQueueFlush
	.type	CdcMessageQueueFlush, @function
CdcMessageQueueFlush:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,4
	mv	s1,a0
	bgtu	a4,a5,.L82
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a5,0(a0)
	lui	a3,%hi(.LANCHOR0+52)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	lw	a1,16(a1)
	li	a4,240
	addi	a3,a3,%lo(.LANCHOR0+52)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	.align	1
.L82:
	addi	a0,s1,24
	sw	a0,-20(s0)
	call	mutex_lock
	lw	a0,-20(s0)
	li	a5,0
	li	a3,12
	sw	zero,4(s1)
	sw	zero,8(s1)
	.align	1
.L83:
	lw	a4,16(s1)
	bltu	a5,a4,.L84
	call	mutex_unlock
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	li	a0,0
	addi	sp,sp,32
	jr	ra
	.align	1
.L84:
	mul	a2,a5,a3
	lw	a4,12(s1)
	addi	a5,a5,1
	add	a4,a4,a2
	sw	zero,4(a4)
	j	.L83
	.size	CdcMessageQueueFlush, .-CdcMessageQueueFlush
	.align	1
	.globl	CdcMessageQueueGetCount
	.type	CdcMessageQueueGetCount, @function
CdcMessageQueueGetCount:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	lw	a0,8(a0)
	addi	sp,sp,16
	jr	ra
	.size	CdcMessageQueueGetCount, .-CdcMessageQueueGetCount
	.align	1
	.globl	CdcSemTimedWait
	.type	CdcSemTimedWait, @function
CdcSemTimedWait:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	li	a5,-1
	mv	s1,a0
	bne	a1,a5,.L89
	bne	a2,a1,.L89
	call	down
	li	a0,0
	.align	1
.L88:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L89:
	mv	a0,a1
	call	__msecs_to_jiffies
	mv	a1,a0
	mv	a0,s1
	call	down_timeout
	j	.L88
	.size	CdcSemTimedWait, .-CdcSemTimedWait
	.align	1
	.globl	CdcMessageQueueWaitMessage
	.type	CdcMessageQueueWaitMessage, @function
CdcMessageQueueWaitMessage:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	addi	s2,a0,36
	mv	s1,a0
	mv	a0,s2
	call	CdcSemTimedWait
	blt	a0,zero,.L94
	mv	a0,s2
	call	up
	lw	a0,8(s1)
	.align	1
.L92:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L94:
	li	a0,-1
	j	.L92
	.size	CdcMessageQueueWaitMessage, .-CdcMessageQueueWaitMessage
	.section	.rodata.str1.4
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC8:
	.string	"%s, no message."
	.align	2
.LC9:
	.string	"\n"
	.text
	.align	1
	.globl	CdcMessageQueueTryGetMessage
	.type	CdcMessageQueueTryGetMessage, @function
CdcMessageQueueTryGetMessage:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	mv	s1,a0
	mv	s4,a1
	mv	a1,a2
	addi	a0,a0,36
	mv	a2,a3
	call	CdcSemTimedWait
	blt	a0,zero,.L100
	addi	s2,s1,24
	mv	a0,s2
	call	mutex_lock
	lw	a5,8(s1)
	bgt	a5,zero,.L98
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	bgtu	a4,a5,.L99
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+76)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,214
	addi	a3,a3,%lo(.LANCHOR0+76)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a1,0(s1)
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L99:
	mv	a0,s2
	call	mutex_unlock
	.align	1
.L100:
	li	a0,-1
	j	.L96
	.align	1
.L98:
	lw	s3,4(s1)
	lw	a2,20(s1)
	lw	a5,0(s3)
	mv	a0,s4
	sw	a5,4(s1)
	lw	a1,8(s3)
	call	memcpy
	sw	zero,4(s3)
	lw	a5,8(s1)
	mv	a0,s2
	addi	a5,a5,-1
	sw	a5,8(s1)
	call	mutex_unlock
	li	a0,0
	.align	1
.L96:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
	.size	CdcMessageQueueTryGetMessage, .-CdcMessageQueueTryGetMessage
	.align	1
	.globl	CdcMessageQueueGetMessage
	.type	CdcMessageQueueGetMessage, @function
CdcMessageQueueGetMessage:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a2,-1
	li	a3,-1
	call	CdcMessageQueueTryGetMessage
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	CdcMessageQueueGetMessage, .-CdcMessageQueueGetMessage
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 22
__FUNCTION__.3:
	.string	"CdcMessageQueueCreate"
	.zero	2
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 27
__FUNCTION__.2:
	.string	"CdcMessageQueuePostMessage"
	.zero	1
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 21
__FUNCTION__.0:
	.string	"CdcMessageQueueFlush"
	.zero	3
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 29
__FUNCTION__.1:
	.string	"CdcMessageQueueTryGetMessage"
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
