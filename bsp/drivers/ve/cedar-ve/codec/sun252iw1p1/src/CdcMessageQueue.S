	.option nopic
	.text
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cdc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: \033[40;31m%s, allocate memory fail.\033[0m\n"
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: \033[40;31m%s, allocate memory for message nodes fail.\033[0m\n"
	.text
	.align	1
	.globl	CdcMessageQueueCreate
	.type	CdcMessageQueueCreate, @function
CdcMessageQueueCreate:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	ra,44(sp)
	sw	s2,32(sp)
	addi	s0,sp,48
	lla	s7,kmalloc_caches
	mv	s6,a0
	lw	a0,24(s7)
	li	a5,4096
	mv	s1,a1
	li	a2,60
	addi	a1,a5,-576
	call	kmalloc_trace
	beq	a0,zero,.L41
	sw	s3,28(sp)
	mv	s2,a0
	sw	zero,0(a0)
	sw	zero,4(a0)
	sw	zero,8(a0)
	sw	zero,12(a0)
	sw	zero,16(a0)
	sw	zero,20(a0)
	sw	zero,24(a0)
	sw	zero,28(a0)
	sw	zero,32(a0)
	sw	zero,36(a0)
	sw	zero,40(a0)
	sw	zero,44(a0)
	sw	zero,48(a0)
	sw	zero,52(a0)
	sw	zero,56(a0)
	mv	a0,s1
	call	strlen
	li	a1,4096
	addi	a1,a1,-576
	addi	a0,a0,1
	call	__kmalloc
	mv	s3,a0
	sw	a0,0(s2)
	mv	a0,s1
	call	strlen
	addi	a2,a0,1
	mv	a1,s1
	mv	a0,s3
	call	memcpy
	li	a5,12
	mulhu	a4,s6,a5
	mul	a0,s6,a5
	bne	a4,zero,.L5
	li	a1,4096
	addi	a1,a1,-576
	sw	s5,20(sp)
	call	__kmalloc
	sw	a0,12(s2)
	li	s5,0
	mv	a5,a0
	beq	a0,zero,.L42
	sw	s4,24(sp)
	sw	s8,8(sp)
	li	s8,4096
	addi	s8,s8,-576
	li	s3,0
	li	s4,0
	bgt	s6,zero,.L9
	j	.L19
.L13:
	addi	s4,s4,1
	beq	s6,s4,.L19
.L9:
	lw	a0,20(s7)
	li	a2,20
	mv	a1,s8
	add	s1,a5,s3
	call	kmalloc_trace
	sw	a0,8(s1)
	lw	a5,12(s2)
	add	a4,a5,s3
	lw	a4,8(a4)
	addi	s3,s3,12
	bne	a4,zero,.L13
	beq	s4,zero,.L14
	li	s1,0
	j	.L16
.L43:
	lw	a5,12(s2)
.L16:
	add	a5,a5,s5
	lw	a0,8(a5)
	beq	a0,zero,.L15
	call	kfree
	lw	a5,12(s2)
	add	a5,a5,s5
	sw	zero,8(a5)
.L15:
	addi	s1,s1,1
	addi	s5,s5,12
	bne	s1,s4,.L43
.L14:
	lw	a0,0(s2)
	beq	a0,zero,.L17
	call	kfree
	sw	zero,0(s2)
.L17:
	lw	a0,12(s2)
	beq	a0,zero,.L18
	call	kfree
	sw	zero,12(s2)
.L18:
	mv	a0,s2
	call	kfree
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s8,8(sp)
.L3:
	li	s2,0
	j	.L1
.L19:
	li	a5,20
	sw	a5,20(s2)
	sw	s6,16(s2)
	addi	a0,s2,24
	call	kernel_mutex_init
	addi	a5,s2,52
	sw	zero,44(s2)
	sw	zero,48(s2)
	sw	a5,52(s2)
	sw	a5,56(s2)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s8,8(sp)
.L1:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	mv	a0,s2
	lw	s2,32(sp)
	addi	sp,sp,48
	jr	ra
.L5:
	sw	zero,12(s2)
.L7:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L44
.L11:
	lw	a0,0(s2)
	beq	a0,zero,.L12
	call	kfree
	sw	zero,0(s2)
.L12:
	mv	a0,s2
	call	kfree
	lw	s3,28(sp)
	li	s2,0
	j	.L1
.L42:
	lw	s3,0(s2)
	lw	s5,20(sp)
	j	.L7
.L41:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L3
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,55
	mv	a5,s1
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	s2,0
	j	.L1
.L44:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,66
	mv	a5,s3
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	j	.L11
	.size	CdcMessageQueueCreate, .-CdcMessageQueueCreate
	.align	1
	.globl	CdcMessageQueueDestroy
	.type	CdcMessageQueueDestroy, @function
CdcMessageQueueDestroy:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lw	a3,16(a0)
	mv	s3,a0
	ble	a3,zero,.L68
	sw	s1,20(sp)
	sw	s2,16(sp)
	lw	a4,12(a0)
	li	s1,0
	li	s2,0
.L48:
	add	a5,a4,s1
	lw	a0,8(a5)
	beq	a0,zero,.L47
	call	kfree
	lw	a5,12(s3)
	add	a5,a5,s1
	sw	zero,8(a5)
	lw	a3,16(s3)
	lw	a4,12(s3)
.L47:
	addi	s2,s2,1
	addi	s1,s1,12
	bgt	a3,s2,.L48
	lw	s1,20(sp)
	lw	s2,16(sp)
.L46:
	beq	a4,zero,.L49
	mv	a0,a4
	call	kfree
	sw	zero,12(s3)
.L49:
	lw	a0,0(s3)
	beq	a0,zero,.L50
	call	kfree
	sw	zero,0(s3)
.L50:
	beq	s3,zero,.L45
	mv	a0,s3
	call	kfree
.L45:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L68:
	lw	a4,12(a0)
	j	.L46
	.size	CdcMessageQueueDestroy, .-CdcMessageQueueDestroy
	.section	.rodata.str1.4
	.align	2
.LC3:
	.string	"%s: %s <%s:%u>: \033[40;31m%s, message count exceed, current message count = %d, max message count = %d, msgId = %d\033[0m\n"
	.align	2
.LC4:
	.string	"%s: %s <%s:%u>: \033[40;31mnode is NULL!\033[0m\n"
	.text
	.align	1
	.globl	CdcMessageQueuePostMessage
	.type	CdcMessageQueuePostMessage, @function
CdcMessageQueuePostMessage:
	addi	sp,sp,-48
	sw	s5,20(sp)
	addi	s5,a0,24
	sw	s0,40(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	mv	s3,a0
	sw	ra,44(sp)
	sw	s2,32(sp)
	addi	s0,sp,48
	mv	a0,s5
	mv	s4,a1
	call	mutex_lock
	lw	a6,8(s3)
	lw	a7,16(s3)
	bge	a6,a7,.L87
	sw	s1,36(sp)
	lw	s1,12(s3)
	ble	a7,zero,.L73
	li	a5,0
	j	.L75
.L88:
	addi	s1,s1,12
	beq	a7,a5,.L73
.L75:
	lw	s2,4(s1)
	addi	a5,a5,1
	bne	s2,zero,.L88
	beq	s1,zero,.L73
	lw	a2,20(s3)
	lw	a0,8(s1)
	mv	a1,s4
	call	memcpy
	li	a5,1
	sw	zero,0(s1)
	sw	a5,4(s1)
	lw	a5,4(s3)
	beq	a5,zero,.L89
.L76:
	mv	a4,a5
	lw	a5,0(a5)
	bne	a5,zero,.L76
	sw	s1,0(a4)
.L77:
	lw	a5,8(s3)
	mv	a0,s5
	addi	a5,a5,1
	sw	a5,8(s3)
	call	mutex_unlock
	addi	a0,s3,44
	call	up
	lw	s1,36(sp)
.L69:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	mv	a0,s2
	lw	s2,32(sp)
	addi	sp,sp,48
	jr	ra
.L89:
	sw	s1,4(s3)
	j	.L77
.L87:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L90
.L71:
	mv	a0,s5
	call	mutex_unlock
	li	s2,-1
	j	.L69
.L73:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L91
.L78:
	mv	a0,s5
	call	mutex_unlock
	lw	s1,36(sp)
	li	s2,-1
	j	.L69
.L90:
	lw	a4,0(s4)
	lla	a3,CDC_LOG_LEVEL_NAME
	lw	a1,24(a3)
	lw	a5,0(s3)
	lla	a3,.LANCHOR0+24
	sw	a4,0(sp)
	lla	a2,.LC0
	li	a4,137
	lla	a0,.LC3
	call	_printk
	j	.L71
.L91:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,168
	lla	a3,.LANCHOR0+24
	lla	a2,.LC0
	lla	a0,.LC4
	call	_printk
	j	.L78
	.size	CdcMessageQueuePostMessage, .-CdcMessageQueuePostMessage
	.align	1
	.globl	CdcMessageQueueWaitMessage
	.type	CdcMessageQueueWaitMessage, @function
CdcMessageQueueWaitMessage:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	s1,a0
	li	a5,-1
	mv	a0,a1
	addi	s2,s1,44
	beq	a1,a5,.L98
.L93:
	call	__msecs_to_jiffies
	mv	a1,a0
	mv	a0,s2
	call	down_timeout
	blt	a0,zero,.L96
.L94:
	mv	a0,s2
	call	up
	lw	a0,8(s1)
.L92:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L98:
	bne	a2,a1,.L93
	mv	a0,s2
	call	down
	j	.L94
.L96:
	li	a0,-1
	j	.L92
	.size	CdcMessageQueueWaitMessage, .-CdcMessageQueueWaitMessage
	.section	.rodata.str1.4
	.align	2
.LC5:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC6:
	.string	"%s, no message."
	.align	2
.LC7:
	.string	"\n"
	.text
	.align	1
	.globl	CdcMessageQueueTryGetMessage
	.type	CdcMessageQueueTryGetMessage, @function
CdcMessageQueueTryGetMessage:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s4,8(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	mv	s1,a0
	li	a5,-1
	mv	a0,a2
	mv	s4,a1
	addi	s2,s1,44
	beq	a2,a5,.L107
.L100:
	call	__msecs_to_jiffies
	mv	a1,a0
	mv	a0,s2
	call	down_timeout
	blt	a0,zero,.L102
	sw	s3,12(sp)
.L101:
	addi	s3,s1,24
	mv	a0,s3
	call	mutex_lock
	lw	a5,8(s1)
	ble	a5,zero,.L108
	lw	s2,4(s1)
	lw	a2,20(s1)
	mv	a0,s4
	lw	a5,0(s2)
	sw	a5,4(s1)
	lw	a1,8(s2)
	call	memcpy
	sw	zero,4(s2)
	lw	a5,8(s1)
	mv	a0,s3
	addi	a5,a5,-1
	sw	a5,8(s1)
	call	mutex_unlock
	lw	s3,12(sp)
	li	a0,0
.L99:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L107:
	bne	a3,a2,.L100
	mv	a0,s2
	sw	s3,12(sp)
	call	down
	j	.L101
.L108:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L109
.L104:
	mv	a0,s3
	call	mutex_unlock
	lw	s3,12(sp)
.L102:
	li	a0,-1
	j	.L99
.L109:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,213
	lla	a3,.LANCHOR0+52
	lla	a2,.LC0
	lla	a0,.LC5
	call	_printk
	lw	a1,0(s1)
	lla	a0,.LC6
	call	PRINTK_FLOAT
	lla	a0,.LC7
	call	_printk
	j	.L104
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
	.section	.rodata.str1.4
	.align	2
.LC8:
	.string	"%s: %s <%s:%u>: %s, flush messages.\n"
	.text
	.align	1
	.globl	CdcMessageQueueFlush
	.type	CdcMessageQueueFlush, @function
CdcMessageQueueFlush:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,4
	mv	s1,a0
	bleu	a4,a5,.L121
.L113:
	addi	s2,s1,24
	mv	a0,s2
	call	mutex_lock
	lw	a5,16(s1)
	sw	zero,4(s1)
	sw	zero,8(s1)
	beq	a5,zero,.L114
	li	a3,0
	li	a4,0
.L115:
	lw	a5,12(s1)
	addi	a4,a4,1
	add	a5,a5,a3
	sw	zero,4(a5)
	lw	a5,16(s1)
	addi	a3,a3,12
	bltu	a4,a5,.L115
.L114:
	mv	a0,s2
	call	mutex_unlock
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
.L121:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,16(a5)
	lw	a5,0(a0)
	li	a4,239
	lla	a3,.LANCHOR0+84
	lla	a2,.LC0
	lla	a0,.LC8
	call	_printk
	j	.L113
	.size	CdcMessageQueueFlush, .-CdcMessageQueueFlush
	.align	1
	.globl	CdcMessageQueueGetCount
	.type	CdcMessageQueueGetCount, @function
CdcMessageQueueGetCount:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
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
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a5,-1
	mv	s1,a0
	beq	a1,a5,.L128
.L125:
	mv	a0,a1
	call	__msecs_to_jiffies
	mv	a1,a0
	mv	a0,s1
	call	down_timeout
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L128:
	bne	a2,a1,.L125
	call	down
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcSemTimedWait, .-CdcSemTimedWait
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
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 29
__FUNCTION__.1:
	.string	"CdcMessageQueueTryGetMessage"
	.zero	3
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 21
__FUNCTION__.0:
	.string	"CdcMessageQueueFlush"
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
