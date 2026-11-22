	.option nopic
	.text
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cdc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC FrameBufferManager fail!\033[0m\n"
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: \033[40;31minputbuffer alloc quene buffer failed\033[0m\n"
	.text
	.align	1
	.globl	VencFbmCreate
	.type	VencFbmCreate, @function
VencFbmCreate:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	ra,44(sp)
	sw	s3,28(sp)
	addi	s0,sp,48
	mv	s2,a0
	lw	a0,kmalloc_caches+48
	li	a4,4096
	mv	s7,a1
	mv	s6,a2
	addi	a1,a4,-576
	addi	a2,a4,-960
	mv	s5,a3
	mv	s1,a4
	call	kmalloc_trace
	beq	a0,zero,.L17
	sw	s4,24(sp)
	li	s4,392
	mul	s4,s2,s4
	li	a2,4096
	addi	a2,a2,-960
	li	a1,0
	mv	s3,a0
	call	memset
	add	s1,s3,s1
	li	a1,4096
	sw	s2,-1020(s1)
	addi	a1,a1,-576
	mv	a0,s4
	call	__kmalloc
	sw	a0,-1012(s1)
	beq	a0,zero,.L18
	mv	a2,s4
	li	a1,0
	call	memset
	li	a0,4096
	addi	a0,a0,-1000
	sw	s7,-972(s1)
	sw	s6,-968(s1)
	sw	s5,-964(s1)
	add	a0,s3,a0
	call	kernel_mutex_init
	ble	s2,zero,.L15
	li	a1,0
	li	a2,0
.L10:
	lw	a3,-1012(s1)
	lw	a5,-1004(s1)
	add	a3,a3,a1
	beq	a5,zero,.L19
.L8:
	mv	a4,a5
	lw	a5,384(a5)
	bne	a5,zero,.L8
	sw	a3,384(a4)
.L9:
	sw	zero,384(a3)
	addi	a2,a2,1
	addi	a1,a1,392
	bne	s2,a2,.L10
.L15:
	lw	s4,24(sp)
.L1:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	mv	a0,s3
	lw	s3,28(sp)
	addi	sp,sp,48
	jr	ra
.L19:
	sw	a3,-1004(s1)
	j	.L9
.L17:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L20
	li	s3,0
	j	.L1
.L18:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L21
.L5:
	mv	a0,s3
	call	kfree
	lw	s4,24(sp)
	li	s3,0
	j	.L1
.L20:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,105
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	s3,0
	j	.L1
.L21:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,116
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	j	.L5
	.size	VencFbmCreate, .-VencFbmCreate
	.align	1
	.globl	VencFbmDestroy
	.type	VencFbmDestroy, @function
VencFbmDestroy:
	beq	a0,zero,.L42
	addi	sp,sp,-32
	li	a5,4096
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s5,4(sp)
	sw	s6,0(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	add	a5,a0,a5
	addi	s0,sp,32
	li	s5,4096
	lw	s4,-972(a5)
	lw	s3,-968(a5)
	lw	s2,-964(a5)
	addi	s5,s5,-996
	mv	s6,a0
	add	s5,a0,s5
	addi	s1,a0,28
.L26:
	lw	a1,0(s1)
	mv	a3,s2
	mv	a2,s3
	mv	a0,s4
	beq	a1,zero,.L24
	call	__EncAdapterMemPfree
.L24:
	lw	a1,4(s1)
	mv	a3,s2
	mv	a2,s3
	mv	a0,s4
	beq	a1,zero,.L25
	call	__EncAdapterMemPfree
.L25:
	addi	s1,s1,384
	bne	s1,s5,.L26
	li	s1,4096
	add	s1,s6,s1
	lw	a0,-1012(s1)
	beq	a0,zero,.L27
	call	kfree
	sw	zero,-1012(s1)
.L27:
	mv	a0,s6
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
.L42:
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
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s7,44(sp)
	sw	ra,76(sp)
	sw	s5,52(sp)
	sw	s8,40(sp)
	sw	s9,36(sp)
	addi	s0,sp,80
	li	a5,4096
	add	a5,a0,a5
	lla	s7,CDC_GLOBAL_LOG_LEVEL
	sw	a2,-68(s0)
	lw	s5,-972(a5)
	lw	s8,-968(a5)
	lw	s9,-964(a5)
	lw	a5,0(s7)
	beq	a0,zero,.L76
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s1,68(sp)
	li	a4,3
	mv	s2,a0
	mv	s3,a1
	bleu	a5,a4,.L77
.L49:
	addi	a5,s2,20
	li	s1,0
	li	a3,8
.L51:
	lw	a4,0(a5)
	addi	a5,a5,384
	beq	a4,zero,.L50
	addi	s1,s1,1
	bne	s1,a3,.L51
	lw	a4,0(s7)
	li	a5,6
	bleu	a4,a5,.L78
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
.L48:
	li	a0,-1
	j	.L45
.L50:
	sw	s10,32(sp)
	sw	s11,28(sp)
	sw	s4,56(sp)
	sw	s6,48(sp)
	slli	s10,s1,1
	lw	a5,4(s3)
	add	s11,s10,s1
	slli	s11,s11,7
	add	s11,s2,s11
	li	a1,0
	bne	a5,zero,.L79
	li	a4,4096
	add	a4,s2,a4
	sw	a5,-980(a4)
	lw	a4,8(s3)
	bne	a4,zero,.L80
.L54:
	li	a5,4096
	add	s3,s10,s1
	add	s6,s2,a5
	slli	s3,s3,7
	sw	a4,-976(s6)
	add	s3,s2,s3
	li	a4,1
	sw	a4,336(s3)
	lw	a4,-1024(s6)
	mv	a3,s9
	mv	a2,s8
	sw	a4,0(s3)
	mv	a0,s5
	call	__EncAdapterMemPalloc
	mv	s4,a0
	beq	a0,zero,.L81
	lw	a2,-980(s6)
	mv	a1,a0
	li	a3,4
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	mv	a1,s4
	sw	s4,28(s3)
	mv	a0,s5
	call	__EncAdapterMemGetPhysicAddressCpu
	lw	a4,0(s7)
	sw	a0,20(s3)
	li	a5,2
	bleu	a4,a5,.L82
.L57:
	li	s3,4096
	add	s3,s2,s3
	lw	a1,-976(s3)
	beq	a1,zero,.L59
	mv	a3,s9
	mv	a2,s8
	mv	a0,s5
	call	__EncAdapterMemPalloc
	mv	s4,a0
	beq	a0,zero,.L83
	lw	a2,-976(s3)
	add	s10,s10,s1
	mv	a1,a0
	li	a3,4
	mv	a0,s5
	slli	s10,s10,7
	call	__EncAdapterMemFlushCache
	add	s10,s2,s10
	sw	s4,32(s10)
	mv	a1,s4
	mv	a0,s5
	call	__EncAdapterMemGetPhysicAddressCpu
	lw	a4,0(s7)
	sw	a0,24(s10)
	li	a5,2
	bleu	a4,a5,.L84
.L59:
	li	a5,4096
	add	a5,s2,a5
	lw	a4,-1024(a5)
	lw	a0,-68(s0)
	mv	a1,s11
	addi	a4,a4,1
	sw	a4,-1024(a5)
	li	a2,384
	call	memcpy
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s6,48(sp)
	lw	s10,32(sp)
	lw	s11,28(sp)
	li	a0,0
.L45:
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s5,52(sp)
	lw	s7,44(sp)
	lw	s8,40(sp)
	lw	s9,36(sp)
	addi	sp,sp,80
	jr	ra
.L80:
	addi	a4,a4,64
	j	.L54
.L79:
	li	a4,4096
	addi	a5,a5,64
	add	a4,s2,a4
	sw	a5,-980(a4)
	lw	a4,8(s3)
	mv	a1,a5
	beq	a4,zero,.L54
	j	.L80
.L81:
	lw	a4,0(s7)
	li	a5,6
	bleu	a4,a5,.L85
.L75:
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s6,48(sp)
	lw	s10,32(sp)
	lw	s11,28(sp)
	li	a0,-1
	j	.L45
.L76:
	li	a4,6
	bgtu	a5,a4,.L48
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,183
	lla	a3,.LANCHOR0+16
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	li	a0,-1
	j	.L45
.L83:
	lw	a4,0(s7)
	li	a5,6
	bgtu	a4,a5,.L75
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,248
	lla	a3,.LANCHOR0+16
	lla	a2,.LC0
	lla	a0,.LC10
.L74:
	call	_printk
	j	.L75
.L82:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,241
	lla	a3,.LANCHOR0+16
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	li	a5,384
	mul	a5,s1,a5
	lla	a0,.LC8
	add	a5,s2,a5
	lw	a1,20(a5)
	call	PRINTK_FLOAT
	lla	a0,.LC9
	call	_printk
	j	.L57
.L77:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a6,8(s3)
	lw	a5,4(s3)
	li	a4,187
	lla	a3,.LANCHOR0+16
	lla	a2,.LC0
	lla	a0,.LC4
	call	_printk
	j	.L49
.L78:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,196
	mv	a5,s1
	lla	a3,.LANCHOR0+16
	lla	a2,.LC0
	lla	a0,.LC5
	call	_printk
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	li	a0,-1
	j	.L45
.L84:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,255
	lla	a3,.LANCHOR0+16
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	li	a5,384
	mul	a5,s1,a5
	lla	a0,.LC11
	add	a5,s2,a5
	lw	a1,24(a5)
	call	PRINTK_FLOAT
	lla	a0,.LC9
	call	_printk
	j	.L59
.L85:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,234
	lla	a3,.LANCHOR0+16
	lla	a2,.LC0
	lla	a0,.LC6
	j	.L74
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
	sw	s2,16(sp)
	li	s2,4096
	addi	s2,s2,-1000
	sw	s1,20(sp)
	sw	s3,12(sp)
	mv	s1,a0
	add	s2,a0,s2
	li	s3,4096
	sw	s0,24(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	sw	ra,28(sp)
	sw	s6,0(sp)
	addi	s0,sp,32
	add	s3,s1,s3
	mv	a0,s2
	mv	s5,a1
	lw	s6,-972(s3)
	call	mutex_lock
	lw	s4,-1004(s3)
	beq	s4,zero,.L106
	lw	a4,384(s4)
	li	a5,1
	sw	a4,-1004(s3)
	sw	zero,384(s4)
	lw	a4,356(s5)
	beq	a4,a5,.L107
.L91:
	mv	a1,s5
	li	a2,384
	mv	a0,s4
	call	memcpy
	li	a4,4096
	add	a4,s1,a4
	lw	a5,-1008(a4)
	beq	a5,zero,.L108
.L94:
	mv	a4,a5
	lw	a5,384(a5)
	bne	a5,zero,.L94
	sw	s4,384(a4)
.L95:
	li	a5,4096
	sw	zero,384(s4)
	add	s1,s1,a5
	lw	a5,-1016(s1)
	mv	a0,s2
	addi	a5,a5,1
	sw	a5,-1016(s1)
	call	mutex_unlock
	li	a0,0
.L86:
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
.L107:
	lw	a1,28(s5)
	beq	a1,zero,.L92
	lw	a2,-980(s3)
	li	a3,4
	mv	a0,s6
	call	__EncAdapterMemFlushCache
.L92:
	lw	a1,32(s5)
	beq	a1,zero,.L91
	li	a5,4096
	add	a5,s1,a5
	lw	a2,-976(a5)
	mv	a0,s6
	li	a3,4
	call	__EncAdapterMemFlushCache
	j	.L91
.L108:
	sw	s4,-1008(a4)
	j	.L95
.L106:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L109
.L89:
	mv	a0,s2
	call	mutex_unlock
	li	a0,-1
	j	.L86
.L109:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,290
	lla	a3,.LANCHOR0+40
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	j	.L89
	.size	VencFbmAddValidBuffer, .-VencFbmAddValidBuffer
	.section	.rodata.str1.4
	.align	2
.LC13:
	.string	"id = %d, pAddrPhyY = %p"
	.text
	.align	1
	.globl	VencFbmRequestValidBuffer
	.type	VencFbmRequestValidBuffer, @function
VencFbmRequestValidBuffer:
	beq	a0,zero,.L122
	addi	sp,sp,-32
	sw	s2,16(sp)
	li	s2,4096
	addi	s2,s2,-1000
	sw	s1,20(sp)
	sw	s4,8(sp)
	mv	s1,a0
	add	s2,a0,s2
	li	s4,4096
	sw	s0,24(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	mv	a0,s2
	add	s1,s1,s4
	mv	s3,a1
	call	mutex_lock
	lw	s1,-1008(s1)
	mv	a0,s2
	call	mutex_unlock
	beq	s1,zero,.L113
	mv	a1,s1
	li	a2,384
	mv	a0,s3
	call	memcpy
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L114
	li	a0,0
	j	.L110
.L113:
	li	a0,-1
.L110:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L122:
	li	a0,-1
	ret
.L114:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,325
	lla	a3,.LANCHOR0+64
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	lw	a2,20(s3)
	lw	a1,0(s3)
	lla	a0,.LC13
	call	PRINTK_FLOAT
	lla	a0,.LC9
	call	_printk
	li	a0,0
	j	.L110
	.size	VencFbmRequestValidBuffer, .-VencFbmRequestValidBuffer
	.section	.rodata.str1.4
	.align	2
.LC14:
	.string	"%s: %s <%s:%u>: buffer is not match, id = %lx, %lx\n"
	.align	2
.LC15:
	.string	"%s: %s <%s:%u>: \033[40;31mdequeue of buffer_list->valid_quene failed\033[0m\n"
	.text
	.align	1
	.globl	VencFbmReturnValidBuffer
	.type	VencFbmReturnValidBuffer, @function
VencFbmReturnValidBuffer:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s5)
	li	a5,2
	mv	s1,a0
	mv	s4,a1
	bleu	a4,a5,.L135
.L124:
	li	s2,4096
	addi	s2,s2,-1000
	add	s2,s1,s2
	mv	a0,s2
	li	s3,4096
	call	mutex_lock
	add	a5,s1,s3
	lw	s3,-1008(a5)
	beq	s3,zero,.L136
	lw	a4,384(s3)
	sw	a4,-1008(a5)
	sw	zero,384(s3)
	lw	a5,0(s4)
	lw	a6,0(s3)
	beq	a5,a6,.L128
	lw	a3,0(s5)
	li	a4,5
	bleu	a3,a4,.L137
.L128:
	mv	a1,s4
	li	a2,384
	mv	a0,s3
	call	memcpy
	li	a4,4096
	add	a4,s1,a4
	lw	a5,-1004(a4)
	beq	a5,zero,.L138
.L129:
	mv	a4,a5
	lw	a5,384(a5)
	bne	a5,zero,.L129
	sw	s3,384(a4)
.L130:
	li	a5,4096
	sw	zero,384(s3)
	add	s1,s1,a5
	lw	a5,-1016(s1)
	mv	a0,s2
	addi	a5,a5,-1
	sw	a5,-1016(s1)
	call	mutex_unlock
	li	a0,0
.L123:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	addi	sp,sp,32
	jr	ra
.L138:
	sw	s3,-1004(a4)
	j	.L130
.L136:
	lw	a4,0(s5)
	li	a5,6
	bleu	a4,a5,.L139
.L127:
	mv	a0,s2
	call	mutex_unlock
	li	a0,-1
	j	.L123
.L137:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lla	a3,.LANCHOR0+92
	li	a4,345
	lla	a2,.LC0
	lla	a0,.LC14
	call	_printk
	j	.L128
.L139:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,353
	lla	a3,.LANCHOR0+92
	lla	a2,.LC0
	lla	a0,.LC15
	call	_printk
	j	.L127
.L135:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,336
	lla	a3,.LANCHOR0+92
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	lw	a2,20(s4)
	lw	a1,0(s4)
	lla	a0,.LC13
	call	PRINTK_FLOAT
	lla	a0,.LC9
	call	_printk
	j	.L124
	.size	VencFbmReturnValidBuffer, .-VencFbmReturnValidBuffer
	.section	.rodata.str1.4
	.align	2
.LC16:
	.string	"%s: %s <%s:%u>: \033[40;31mResetFrameBuffer error, the fbm pointer is null\n\033[0m\n"
	.text
	.align	1
	.globl	VencFbmReset
	.type	VencFbmReset, @function
VencFbmReset:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	beq	a0,zero,.L153
	sw	s1,20(sp)
	li	s1,4096
	sw	s3,12(sp)
	add	s1,a0,s1
	lw	s3,-1020(s1)
	bgt	s3,zero,.L143
.L149:
	lw	s1,20(sp)
	lw	s3,12(sp)
	li	a0,0
.L140:
	lw	ra,28(sp)
	lw	s0,24(sp)
	addi	sp,sp,32
	jr	ra
.L143:
	li	a5,4096
	addi	a5,a5,-1000
	sw	s2,16(sp)
	add	s2,a0,a5
	mv	a0,s2
	call	mutex_lock
	lw	a3,-1012(s1)
	li	a1,0
	sw	zero,-1004(s1)
	sw	zero,-1008(s1)
	sw	zero,-1016(s1)
	li	a5,0
	li	a2,0
	add	a3,a3,a1
	beq	a5,zero,.L154
.L145:
	mv	a4,a5
	lw	a5,384(a5)
	bne	a5,zero,.L145
	sw	a3,384(a4)
	sw	zero,384(a3)
	addi	a2,a2,1
	addi	a1,a1,392
	beq	s3,a2,.L147
.L155:
	lw	a3,-1012(s1)
	lw	a5,-1004(s1)
	add	a3,a3,a1
	bne	a5,zero,.L145
.L154:
	sw	a3,-1004(s1)
	sw	zero,384(a3)
	addi	a2,a2,1
	addi	a1,a1,392
	bne	s3,a2,.L155
.L147:
	mv	a0,s2
	call	mutex_unlock
	lw	s2,16(sp)
	j	.L149
.L153:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L156
	li	a0,-1
	j	.L140
.L156:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,370
	lla	a3,.LANCHOR0+120
	lla	a2,.LC0
	lla	a0,.LC16
	call	_printk
	li	a0,-1
	j	.L140
	.size	VencFbmReset, .-VencFbmReset
	.align	1
	.globl	VencFbmGetValidBufferNum
	.type	VencFbmGetValidBufferNum, @function
VencFbmGetValidBufferNum:
	addi	sp,sp,-32
	sw	s3,12(sp)
	li	s3,4096
	sw	s2,16(sp)
	addi	s2,s3,-1000
	add	s2,a0,s2
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	mv	s1,a0
	mv	a0,s2
	call	mutex_lock
	mv	a0,s2
	add	s1,s1,s3
	lw	s1,-1016(s1)
	call	mutex_unlock
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.size	VencFbmGetValidBufferNum, .-VencFbmGetValidBufferNum
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 14
__FUNCTION__.5:
	.string	"VencFbmCreate"
	.zero	2
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 22
__FUNCTION__.4:
	.string	"VencFbmAllocateBuffer"
	.zero	2
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 22
__FUNCTION__.3:
	.string	"VencFbmAddValidBuffer"
	.zero	2
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 26
__FUNCTION__.2:
	.string	"VencFbmRequestValidBuffer"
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
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
