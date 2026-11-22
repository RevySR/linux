	.option nopic
	.text
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cdc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: \033[40;31mnFrmBufNum:%d, it is suggested be 64*nDstFrmRate/15\033[0m\n"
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
	.string	"%s: %s <%s:%u>: BitStreamCreate OK, bIsVbvNoCache = %d, size %d, str phy 0x%x end 0x%x\n"
	.text
	.align	1
	.globl	BitStreamCreate
	.type	BitStreamCreate, @function
BitStreamCreate:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s9,36(sp)
	sw	ra,76(sp)
	sw	s6,48(sp)
	addi	s0,sp,80
	mv	s9,a3
	ble	a3,zero,.L31
	sw	s8,40(sp)
	mv	s8,a2
	ble	a2,zero,.L26
	sw	s3,60(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	s10,32(sp)
	sw	s11,28(sp)
	mv	s5,a5
	sw	s1,68(sp)
	sw	s2,64(sp)
	sw	s7,44(sp)
	li	a5,1
	mv	s11,a0
	mv	s10,a1
	mv	s3,a4
	mv	s4,a6
	beq	a1,a5,.L21
	li	s7,-524288
	addi	a5,a2,-1
	add	s6,a2,s7
	and	a5,a5,s7
	sub	s6,s6,a5
	mv	s1,a2
	bne	a0,zero,.L8
	mv	a3,s4
	mv	a2,s5
	mv	a1,s1
	mv	a0,s3
	call	__EncAdapterMemPalloc
	mv	s2,a0
	bne	a0,zero,.L9
.L32:
	add	s1,s1,s7
	beq	s1,s6,.L11
	mv	a3,s4
	mv	a2,s5
	mv	a1,s1
	mv	a0,s3
	call	__EncAdapterMemPalloc
	mv	s2,a0
	beq	a0,zero,.L32
.L9:
	lla	s7,CDC_GLOBAL_LOG_LEVEL
	beq	s8,s1,.L13
	lw	a4,0(s7)
	li	a5,5
	bleu	a4,a5,.L33
.L13:
	mv	a2,s1
	li	a1,0
	mv	a0,s2
	call	memset
	mv	a2,s1
	mv	a1,s2
	mv	a0,s3
	li	a3,4
	call	__EncAdapterMemFlushCache
.L7:
	lw	a0,kmalloc_caches+4
	li	a1,4096
	addi	a1,a1,-576
	li	a2,92
	call	kmalloc_trace
	mv	s6,a0
	beq	a0,zero,.L34
	li	s8,176
	mul	s8,s9,s8
	li	a2,92
	li	a1,0
	call	memset
	li	a5,-1
	sw	a5,88(s6)
	mv	a0,s8
	call	vmalloc
	sw	a0,48(s6)
	sw	s10,84(s6)
	beq	a0,zero,.L35
	mv	a2,s8
	li	a1,0
	call	memset
	addi	a0,s6,4
	call	kernel_mutex_init
	li	a5,1
	sw	s3,72(s6)
	sw	s5,76(s6)
	sw	s4,80(s6)
	beq	s10,a5,.L18
	sw	s2,24(s6)
	mv	a1,s2
	mv	a0,s3
	call	__EncAdapterMemGetPhysicAddress
	addi	a5,s1,-1
	add	a5,a0,a5
	sw	a0,32(s6)
	sw	s1,36(s6)
	sw	a5,28(s6)
.L18:
	lw	a4,0(s7)
	sw	zero,40(s6)
	sw	zero,44(s6)
	sw	s9,52(s6)
	sw	zero,56(s6)
	sw	zero,60(s6)
	sw	zero,64(s6)
	sw	zero,68(s6)
	li	a5,3
	bleu	a4,a5,.L36
.L28:
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	lw	s7,44(sp)
	lw	s8,40(sp)
	lw	s10,32(sp)
	lw	s11,28(sp)
.L1:
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s9,36(sp)
	mv	a0,s6
	lw	s6,48(sp)
	addi	sp,sp,80
	jr	ra
.L37:
	add	s1,s1,s7
	beq	s6,s1,.L11
.L8:
	mv	a3,s4
	mv	a2,s5
	mv	a1,s1
	mv	a0,s3
	call	__EncAdapterMemNoCachePalloc
	mv	s2,a0
	beq	a0,zero,.L37
	j	.L9
.L11:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L38
.L27:
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	lw	s7,44(sp)
	lw	s8,40(sp)
	lw	s10,32(sp)
	lw	s11,28(sp)
.L5:
	li	s6,0
	j	.L1
.L21:
	mv	s1,a2
	li	s2,0
	lla	s7,CDC_GLOBAL_LOG_LEVEL
	j	.L7
.L31:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L5
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,43
	mv	a5,a3
	lla	a2,.LC0
	lla	a3,.LANCHOR0
	lla	a0,.LC1
	call	_printk
	li	s6,0
	j	.L1
.L26:
	lw	s8,40(sp)
	li	s6,0
	j	.L1
.L34:
	lw	a4,0(s7)
	li	a5,6
	bleu	a4,a5,.L39
.L29:
	mv	a3,s4
	mv	a2,s5
	mv	a1,s2
	mv	a0,s3
	call	__EncAdapterMemPfree
	j	.L27
.L35:
	lw	a4,0(s7)
	li	a5,6
	bleu	a4,a5,.L40
.L17:
	mv	a0,s6
	call	kfree
	j	.L29
.L36:
	lw	a4,28(s6)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a7,32(s6)
	lw	a6,36(s6)
	mv	a5,s11
	sw	a4,0(sp)
	lla	a3,.LANCHOR0
	li	a4,132
	lla	a2,.LC0
	lla	a0,.LC6
	call	_printk
	j	.L28
.L40:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,95
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC5
	call	_printk
	j	.L17
.L33:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	mv	a6,s8
	mv	a5,s1
	li	a4,74
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	j	.L13
.L38:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,68
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	j	.L27
.L39:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,84
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC4
	call	_printk
	j	.L29
	.size	BitStreamCreate, .-BitStreamCreate
	.align	1
	.globl	BitStreamDestroy
	.type	BitStreamDestroy, @function
BitStreamDestroy:
	beq	a0,zero,.L55
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a1,24(a0)
	mv	s1,a0
	beq	a1,zero,.L43
	lw	a5,84(a0)
	beq	a5,zero,.L58
.L43:
	lw	a0,48(s1)
	beq	a0,zero,.L44
.L59:
	call	vfree
	sw	zero,48(s1)
.L44:
	mv	a0,s1
	call	kfree
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L55:
	ret
.L58:
	lw	a3,80(a0)
	lw	a2,76(a0)
	lw	a0,72(a0)
	call	__EncAdapterMemPfree
	lw	a0,48(s1)
	sw	zero,24(s1)
	bne	a0,zero,.L59
	j	.L44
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
	beq	a0,zero,.L69
	lw	a0,24(a0)
	ret
.L69:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L70
	li	a0,0
	ret
.L70:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,167
	lla	a3,.LANCHOR0+16
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	BitStreamBaseAddress, .-BitStreamBaseAddress
	.align	1
	.globl	BitStreamBasePhyAddress
	.type	BitStreamBasePhyAddress, @function
BitStreamBasePhyAddress:
	beq	a0,zero,.L80
	lw	a0,32(a0)
	ret
.L80:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L81
	li	a0,0
	ret
.L81:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,178
	lla	a3,.LANCHOR0+40
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	BitStreamBasePhyAddress, .-BitStreamBasePhyAddress
	.align	1
	.globl	BitStreamEndPhyAddress
	.type	BitStreamEndPhyAddress, @function
BitStreamEndPhyAddress:
	beq	a0,zero,.L91
	lw	a0,28(a0)
	ret
.L91:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L92
	li	a0,0
	ret
.L92:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,189
	lla	a3,.LANCHOR0+64
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	BitStreamEndPhyAddress, .-BitStreamEndPhyAddress
	.align	1
	.globl	BitStreamBufferSize
	.type	BitStreamBufferSize, @function
BitStreamBufferSize:
	beq	a0,zero,.L102
	lw	a0,36(a0)
	ret
.L102:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L103
	li	a0,0
	ret
.L103:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,200
	lla	a3,.LANCHOR0+88
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	BitStreamBufferSize, .-BitStreamBufferSize
	.align	1
	.globl	BitStreamFreeBufferSize
	.type	BitStreamFreeBufferSize, @function
BitStreamFreeBufferSize:
	beq	a0,zero,.L113
	lw	a5,36(a0)
	lw	a4,44(a0)
	sub	a0,a5,a4
	ret
.L113:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L114
	li	a0,0
	ret
.L114:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,211
	lla	a3,.LANCHOR0+108
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	BitStreamFreeBufferSize, .-BitStreamFreeBufferSize
	.align	1
	.globl	BitStreamFrameNum
	.type	BitStreamFrameNum, @function
BitStreamFrameNum:
	beq	a0,zero,.L124
	lw	a0,56(a0)
	ret
.L124:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L125
	li	a0,-1
	ret
.L125:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,222
	lla	a3,.LANCHOR0+132
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	BitStreamFrameNum, .-BitStreamFrameNum
	.align	1
	.globl	BitStreamWriteOffset
	.type	BitStreamWriteOffset, @function
BitStreamWriteOffset:
	beq	a0,zero,.L135
	lw	a0,40(a0)
	ret
.L135:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L136
	li	a0,-1
	ret
.L136:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,233
	lla	a3,.LANCHOR0+152
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	BitStreamWriteOffset, .-BitStreamWriteOffset
	.section	.rodata.str1.4
	.align	2
.LC8:
	.string	"%s: %s <%s:%u>: \033[40;31mparam error.\033[0m\n"
	.align	2
.LC9:
	.string	"%s: %s <%s:%u>: \033[40;31mnValidFrameNum > nMaxFrameNum.\033[0m\n"
	.align	2
.LC10:
	.string	"%s: %s <%s:%u>: \033[40;31mpStreamInfo->nStreamLength[%d] > freebuffer[%d]\n\033[0m\n"
	.align	2
.LC11:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC12:
	.string	"nLen=%d,the_data:%x,%x,%x,%x"
	.align	2
.LC13:
	.string	"\n"
	.text
	.align	1
	.globl	BitStreamAddOneBitstream
	.type	BitStreamAddOneBitstream, @function
BitStreamAddOneBitstream:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	beq	a0,zero,.L138
	sw	s2,16(sp)
	mv	s2,a1
	beq	a1,zero,.L156
	sw	s3,12(sp)
	addi	s3,a0,4
	sw	s1,20(sp)
	mv	s1,a0
	mv	a0,s3
	call	mutex_lock
	lw	a4,56(s1)
	lw	a5,52(s1)
	bge	a4,a5,.L157
	lw	a6,36(s1)
	lw	a4,44(s1)
	lw	a5,4(s2)
	sub	a6,a6,a4
	bgt	a5,a6,.L158
	sw	s5,4(sp)
	sw	s4,8(sp)
	lw	s4,68(s1)
	li	a2,176
	lw	a0,48(s1)
	mul	s5,s4,a2
	mv	a1,s2
	add	a0,a0,s5
	call	memcpy
	lw	a5,48(s1)
	addi	a4,s4,1
	li	a1,1
	add	a5,a5,s5
	sw	s4,20(a5)
	lw	a5,52(s1)
	lw	a3,60(s1)
	lw	a2,56(s1)
	slt	a5,a4,a5
	neg	a5,a5
	and	a4,a4,a5
	add	a2,a2,a1
	add	a5,a3,a1
	sw	a4,68(s1)
	sw	a2,56(s1)
	sw	a5,60(s1)
	lw	a5,4(s2)
	lw	a4,44(s1)
	lbu	a3,0(s1)
	addi	a5,a5,63
	andi	a5,a5,-64
	add	a5,a4,a5
	sw	a5,44(s1)
	beq	a3,a1,.L159
.L148:
	lw	a5,4(s2)
	lw	a3,40(s1)
	lw	a4,36(s1)
	addi	a5,a5,63
	andi	a5,a5,-64
	add	a5,a5,a3
	ble	a4,a5,.L160
.L150:
	mv	a0,s3
	sw	a5,40(s1)
	call	mutex_unlock
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	li	a0,0
.L137:
	lw	ra,28(sp)
	lw	s0,24(sp)
	addi	sp,sp,32
	jr	ra
.L160:
	sub	a5,a5,a4
	j	.L150
.L159:
	lw	s5,4(s2)
	lw	a5,40(s1)
	lw	s4,24(s1)
	addi	s5,s5,-4
	srai	a4,s5,16
	add	s4,s4,a5
	srai	a3,s5,24
	srai	a5,s5,8
	sb	a5,2(s4)
	sb	a3,0(s4)
	sb	s5,3(s4)
	sb	a4,1(s4)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bgtu	a4,a5,.L148
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,293
	lla	a3,.LANCHOR0+176
	lla	a2,.LC0
	lla	a0,.LC11
	call	_printk
	lbu	a5,3(s4)
	lbu	a4,2(s4)
	lbu	a3,1(s4)
	lbu	a2,0(s4)
	mv	a1,s5
	lla	a0,.LC12
	call	PRINTK_FLOAT
	lla	a0,.LC13
	call	_printk
	j	.L148
.L158:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,6
	bleu	a3,a4,.L161
.L142:
	mv	a0,s3
	call	mutex_unlock
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
.L140:
	li	a0,-1
	j	.L137
.L156:
	lw	s2,16(sp)
.L138:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L140
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,247
	lla	a3,.LANCHOR0+176
	lla	a2,.LC0
	lla	a0,.LC8
	call	_printk
	li	a0,-1
	j	.L137
.L157:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L142
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,255
	lla	a3,.LANCHOR0+176
	lla	a2,.LC0
	lla	a0,.LC9
	call	_printk
	j	.L142
.L161:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lla	a3,.LANCHOR0+176
	li	a4,262
	lla	a2,.LC0
	lla	a0,.LC10
	call	_printk
	j	.L142
	.size	BitStreamAddOneBitstream, .-BitStreamAddOneBitstream
	.section	.rodata.str1.4
	.align	2
.LC14:
	.string	"%s: %s <%s:%u>: \033[40;31mhandle == NULL\033[0m\n"
	.align	2
.LC15:
	.string	"nUnReadFrameNum == 0."
	.align	2
.LC16:
	.string	"%s: %s <%s:%u>: \033[40;31mrequest failed.\033[0m\n"
	.text
	.align	1
	.globl	BitStreamGetOneBitstream
	.type	BitStreamGetOneBitstream, @function
BitStreamGetOneBitstream:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	addi	s0,sp,32
	beq	a0,zero,.L172
	sw	s3,12(sp)
	addi	s3,a0,4
	sw	s1,20(sp)
	mv	s1,a0
	mv	a0,s3
	call	mutex_lock
	lw	a3,60(s1)
	beq	a3,zero,.L173
	lw	a5,64(s1)
	li	a4,176
	lw	s2,48(s1)
	mul	a4,a5,a4
	add	s2,s2,a4
	beq	s2,zero,.L174
	lw	a4,52(s1)
	addi	a5,a5,1
	addi	a3,a3,-1
	slt	a4,a5,a4
	neg	a4,a4
	and	a5,a5,a4
	mv	a0,s3
	sw	a3,60(s1)
	sw	a5,64(s1)
	call	mutex_unlock
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s3,12(sp)
	mv	a0,s2
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L172:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L175
	li	s2,0
.L177:
	lw	ra,28(sp)
	lw	s0,24(sp)
	mv	a0,s2
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L173:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L176
.L166:
	mv	a0,s3
	call	mutex_unlock
	lw	s1,20(sp)
	lw	s3,12(sp)
	li	s2,0
	j	.L177
.L174:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L166
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,331
	lla	a3,.LANCHOR0+204
	lla	a2,.LC0
	lla	a0,.LC16
	call	_printk
	j	.L166
.L175:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,315
	lla	a3,.LANCHOR0+204
	lla	a2,.LC0
	lla	a0,.LC14
	call	_printk
	li	s2,0
	j	.L177
.L176:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,322
	lla	a3,.LANCHOR0+204
	lla	a2,.LC0
	lla	a0,.LC11
	call	_printk
	lla	a0,.LC15
	call	PRINTK_FLOAT
	lla	a0,.LC13
	call	_printk
	j	.L166
	.size	BitStreamGetOneBitstream, .-BitStreamGetOneBitstream
	.section	.rodata.str1.4
	.align	2
.LC17:
	.string	"request failed."
	.align	2
.LC18:
	.string	"get bitstream info, offset = %d, len = %d"
	.text
	.align	1
	.globl	BitStreamGetOneBitstreamInfo
	.type	BitStreamGetOneBitstreamInfo, @function
BitStreamGetOneBitstreamInfo:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	beq	a0,zero,.L190
	sw	s2,0(sp)
	addi	s2,a0,4
	mv	s1,a0
	mv	a0,s2
	call	mutex_lock
	lw	a5,60(s1)
	beq	a5,zero,.L191
	lw	a5,64(s1)
	li	a4,176
	lw	s1,48(s1)
	mul	a5,a5,a4
	add	s1,s1,a5
	beq	s1,zero,.L192
	mv	a0,s2
	call	mutex_unlock
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L193
	lw	s2,0(sp)
.L178:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L190:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L194
	li	s1,0
.L196:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L191:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L195
.L182:
	mv	a0,s2
	call	mutex_unlock
	lw	s2,0(sp)
	li	s1,0
	j	.L196
.L192:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bgtu	a4,a5,.L182
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,370
	lla	a3,.LANCHOR0+232
	lla	a2,.LC0
	lla	a0,.LC11
	call	_printk
	lla	a0,.LC17
	call	PRINTK_FLOAT
	lla	a0,.LC13
	call	_printk
	j	.L182
.L194:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,353
	lla	a3,.LANCHOR0+232
	lla	a2,.LC0
	lla	a0,.LC14
	call	_printk
	li	s1,0
	j	.L196
.L193:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,375
	lla	a3,.LANCHOR0+232
	lla	a2,.LC0
	lla	a0,.LC11
	call	_printk
	lw	a2,4(s1)
	lw	a1,0(s1)
	lla	a0,.LC18
	call	PRINTK_FLOAT
	lla	a0,.LC13
	call	_printk
	lw	s2,0(sp)
	j	.L178
.L195:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,361
	lla	a3,.LANCHOR0+232
	lla	a2,.LC0
	lla	a0,.LC11
	call	_printk
	lla	a0,.LC15
	call	PRINTK_FLOAT
	lla	a0,.LC13
	call	_printk
	j	.L182
	.size	BitStreamGetOneBitstreamInfo, .-BitStreamGetOneBitstreamInfo
	.section	.rodata.str1.4
	.align	2
.LC19:
	.string	"nUnReturnNum = %d, nValidFrameNum = %d, nUnReadFrameNum = %d"
	.text
	.align	1
	.globl	BitStreamGetUnReturnNum
	.type	BitStreamGetUnReturnNum, @function
BitStreamGetUnReturnNum:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	addi	s0,sp,32
	beq	a0,zero,.L203
	sw	s3,12(sp)
	addi	s3,a0,4
	sw	s1,20(sp)
	mv	s1,a0
	mv	a0,s3
	call	mutex_lock
	lw	a3,60(s1)
	lw	s2,56(s1)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	sub	s2,s2,a3
	bleu	a4,a5,.L204
.L201:
	mv	a0,s3
	call	mutex_unlock
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s3,12(sp)
	mv	a0,s2
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L203:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L205
	li	s2,0
.L206:
	lw	ra,28(sp)
	lw	s0,24(sp)
	mv	a0,s2
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L205:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,386
	lla	a3,.LANCHOR0+264
	lla	a2,.LC0
	lla	a0,.LC14
	call	_printk
	li	s2,0
	j	.L206
.L204:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,393
	lla	a3,.LANCHOR0+264
	lla	a2,.LC0
	lla	a0,.LC11
	call	_printk
	lw	a3,60(s1)
	lw	a2,56(s1)
	mv	a1,s2
	lla	a0,.LC19
	call	PRINTK_FLOAT
	lla	a0,.LC13
	call	_printk
	j	.L201
	.size	BitStreamGetUnReturnNum, .-BitStreamGetUnReturnNum
	.section	.rodata.str1.4
	.align	2
.LC20:
	.string	"nValidFrameNum = %d, nUnReadFrameNum = %d"
	.text
	.align	1
	.globl	BitStreamGetUnReadNum
	.type	BitStreamGetUnReadNum, @function
BitStreamGetUnReadNum:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	beq	a0,zero,.L213
	sw	s2,16(sp)
	addi	s2,a0,4
	sw	s1,20(sp)
	mv	s1,a0
	mv	a0,s2
	call	mutex_lock
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	lw	s3,60(s1)
	bleu	a4,a5,.L214
.L211:
	mv	a0,s2
	call	mutex_unlock
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	mv	a0,s3
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L213:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L215
	li	s3,0
.L216:
	lw	ra,28(sp)
	lw	s0,24(sp)
	mv	a0,s3
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L215:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,407
	lla	a3,.LANCHOR0+288
	lla	a2,.LC0
	lla	a0,.LC14
	call	_printk
	li	s3,0
	j	.L216
.L214:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,414
	lla	a3,.LANCHOR0+288
	lla	a2,.LC0
	lla	a0,.LC11
	call	_printk
	lw	a2,60(s1)
	lw	a1,56(s1)
	lla	a0,.LC20
	call	PRINTK_FLOAT
	lla	a0,.LC13
	call	_printk
	j	.L211
	.size	BitStreamGetUnReadNum, .-BitStreamGetUnReadNum
	.section	.rodata.str1.4
	.align	2
.LC21:
	.string	"%s: %s <%s:%u>: \033[40;31mpStreamInfo->nID is error\033[0m\n"
	.align	2
.LC22:
	.string	"%s: %s <%s:%u>: \033[40;31mno valid frame.\033[0m\n"
	.text
	.align	1
	.globl	BitStreamReturnOneBitstream
	.type	BitStreamReturnOneBitstream, @function
BitStreamReturnOneBitstream:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	beq	a0,zero,.L226
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	lw	a5,20(a1)
	mv	s1,a0
	mv	s2,a1
	blt	a5,zero,.L220
	lw	a4,52(a0)
	ble	a5,a4,.L221
.L220:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L227
.L221:
	addi	s3,s1,4
	mv	a0,s3
	call	mutex_lock
	lw	a5,56(s1)
	beq	a5,zero,.L228
	lw	a1,20(s2)
	li	a4,176
	lw	a2,48(s1)
	mul	a1,a1,a4
	addi	a4,a5,-1
	lw	a3,44(s1)
	mv	a0,s3
	add	a5,a2,a1
	lw	a5,4(a5)
	sw	a4,56(s1)
	addi	a5,a5,63
	andi	a5,a5,-64
	sub	a5,a3,a5
	sw	a5,44(s1)
	call	mutex_unlock
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
.L219:
	li	a0,0
.L217:
	lw	ra,28(sp)
	lw	s0,24(sp)
	addi	sp,sp,32
	jr	ra
.L226:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L219
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,428
	lla	a3,.LANCHOR0+312
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	j	.L219
.L228:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L229
.L223:
	mv	a0,s3
	call	mutex_unlock
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	li	a0,-1
	j	.L217
.L227:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,434
	lla	a3,.LANCHOR0+312
	lla	a2,.LC0
	lla	a0,.LC21
	call	_printk
	j	.L221
.L229:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,441
	lla	a3,.LANCHOR0+312
	lla	a2,.LC0
	lla	a0,.LC22
	call	_printk
	j	.L223
	.size	BitStreamReturnOneBitstream, .-BitStreamReturnOneBitstream
	.align	1
	.globl	BitStreamReset
	.type	BitStreamReset, @function
BitStreamReset:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	beq	a0,zero,.L236
	sw	s3,12(sp)
	addi	s3,a0,4
	sw	s1,20(sp)
	mv	s1,a0
	mv	a0,s3
	sw	s2,16(sp)
	mv	s2,a1
	call	mutex_lock
	lw	a2,52(s1)
	li	a5,176
	lw	a0,48(s1)
	mul	a2,a2,a5
	sw	zero,40(s1)
	sw	zero,44(s1)
	sw	zero,56(s1)
	sw	zero,60(s1)
	sw	zero,64(s1)
	sw	zero,68(s1)
	li	a1,0
	call	memset
	lw	a5,84(s1)
	beq	a5,zero,.L237
.L234:
	mv	a0,s3
	call	mutex_unlock
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	li	a0,0
.L230:
	lw	ra,28(sp)
	lw	s0,24(sp)
	addi	sp,sp,32
	jr	ra
.L237:
	lw	a2,36(s1)
	lw	a1,24(s1)
	mv	a0,s2
	li	a3,4
	call	__EncAdapterMemFlushCache
	j	.L234
.L236:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L238
	li	a0,-1
	j	.L230
.L238:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,460
	lla	a3,.LANCHOR0+340
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	li	a0,-1
	j	.L230
	.size	BitStreamReset, .-BitStreamReset
	.align	1
	.globl	BitStreamSkipBuf
	.type	BitStreamSkipBuf, @function
BitStreamSkipBuf:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	beq	a0,zero,.L244
	sw	s3,12(sp)
	addi	s3,a0,4
	sw	s2,16(sp)
	mv	s2,a0
	mv	a0,s3
	sw	s1,20(sp)
	mv	s1,a1
	call	mutex_lock
	lw	a3,40(s2)
	addi	a5,s1,63
	lw	a4,36(s2)
	andi	a5,a5,-64
	add	a5,a5,a3
	ble	a4,a5,.L245
.L242:
	sw	a5,40(s2)
	mv	a0,s3
	call	mutex_unlock
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
.L241:
	lw	ra,28(sp)
	lw	s0,24(sp)
	li	a0,0
	addi	sp,sp,32
	jr	ra
.L245:
	sub	a5,a5,a4
	j	.L242
.L244:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L241
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,489
	lla	a3,.LANCHOR0+356
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	j	.L241
	.size	BitStreamSkipBuf, .-BitStreamSkipBuf
	.align	1
	.globl	BitstreamUpdatePackInfo
	.type	BitstreamUpdatePackInfo, @function
BitstreamUpdatePackInfo:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a6,60(a0)
	addi	a4,a0,64
	neg	a5,a6
	srai	a5,a5,31
	addi	a3,a6,-1
	and	a3,a3,a5
	slli	a5,a3,1
	add	a5,a5,a3
	slli	a5,a5,2
	add	a5,a4,a5
	lw	a7,4(a5)
	lw	t1,8(a5)
	slli	a3,a6,1
	add	a5,a3,a6
	slli	a5,a5,2
	add	a5,a4,a5
	add	a7,a7,t1
	sw	a1,8(a5)
	sw	a7,4(a5)
	sw	a2,0(a5)
	lw	a5,60(a0)
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	a5,a5,1
	sw	a5,60(a0)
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
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 25
__FUNCTION__.6:
	.string	"BitStreamGetOneBitstream"
	.zero	3
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 29
__FUNCTION__.5:
	.string	"BitStreamGetOneBitstreamInfo"
	.zero	3
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 24
__FUNCTION__.4:
	.string	"BitStreamGetUnReturnNum"
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 22
__FUNCTION__.3:
	.string	"BitStreamGetUnReadNum"
	.zero	2
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 28
__FUNCTION__.2:
	.string	"BitStreamReturnOneBitstream"
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 15
__FUNCTION__.1:
	.string	"BitStreamReset"
	.zero	1
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 17
__FUNCTION__.0:
	.string	"BitStreamSkipBuf"
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
