	.option nopic
	.text
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cdc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC2:
	.string	"in phy : %lx, %lx, %lx, out phy: %lx, %lx"
	.align	2
.LC3:
	.string	"\n"
	.align	2
.LC4:
	.string	"%s: %s <%s:%u>: not surpport colorspace transform: 0x%x\n"
	.align	2
.LC5:
	.string	"%s: %s <%s:%u>: not support horizonflip: 0x%x\n\n"
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: in param error: %p, %p, %p\n"
	.align	2
.LC7:
	.string	"inW&H = %d, %d, stride = %d; crop: %d, %d, %d, %d"
	.align	2
.LC8:
	.string	"%s: %s <%s:%u>: crop param error! crop_start=[%d,%d],crop_size=[%d,%d],src_sizet=[%d,%d]\n\n"
	.align	2
.LC9:
	.string	"the_123, phyAddressC0=%lx, phyAddressC1=%lx"
	.align	2
.LC10:
	.string	"%s: %s <%s:%u>: this colorFormat can't allocate the correct phyAddress of chroma\n"
	.align	2
.LC11:
	.string	"%s: %s <%s:%u>: \033[40;31mthe current encoder version do not support overlay\n\033[0m\n"
	.align	2
.LC12:
	.string	"%s: %s <%s:%u>: the set overlay num[%d] is large than MAX_OVERLAY_SIZE[%d]\n\n"
	.align	2
.LC13:
	.string	"OlDataBuf"
	.align	2
.LC14:
	.string	"%s: %s <%s:%u>: \033[40;31mOlDataBuf palloc failed!\n\033[0m\n"
	.align	2
.LC15:
	.string	"OlInfoBuf"
	.align	2
.LC16:
	.string	"%s: %s <%s:%u>: \033[40;31mOlInfoBuf palloc failed!\n\033[0m\n"
	.align	2
.LC17:
	.string	"OlFlagBuf"
	.align	2
.LC18:
	.string	"%s: %s <%s:%u>: \033[40;31mOlFlagBuf palloc failed!\n\033[0m\n"
	.align	2
.LC19:
	.string	"Overlay blk_num:%d, argb_type:%d, Data{%p,%d}, Info{%p,%d}, Flag{%p,%d}"
	.align	2
.LC20:
	.string	"%s: %s <%s:%u>: supporting\n"
	.align	2
.LC21:
	.string	"top"
	.align	2
.LC22:
	.string	"encpp"
	.align	2
.LC23:
	.string	"%s: %s <%s:%u>: \033[40;31mve time out when call isp function, ret = %d\033[0m\n"
	.text
	.align	1
	.type	EncIspFunctionCommon, @function
EncIspFunctionCommon:
	addi	sp,sp,-864
	sw	ra,860(sp)
	sw	s0,856(sp)
	sw	s1,852(sp)
	addi	s0,sp,864
	sw	s2,848(sp)
	sw	s3,844(sp)
	sw	s4,840(sp)
	sw	s5,836(sp)
	lw	a5,124(a0)
	mv	s1,a0
	lw	a0,128(a0)
	lw	a5,8(a5)
	lw	a4, 736(tp)
	sw	a4, -52(s0)
	li	a4, 0
	mv	s3,a1
	mv	s2,a3
	mv	s4,a2
	lw	s5,120(s1)
	jalr	a5
	lw	a5,124(s1)
	lw	a0,128(s1)
	lw	a5,16(a5)
	jalr	a5
	lw	a5,124(s1)
	lw	a0,128(s1)
	lw	a5,72(a5)
	jalr	a5
	li	a2,776
	li	a1,0
	addi	a0,s0,-828
	call	memset
	lw	a4,8(s2)
	lw	a5,44(s2)
	lw	a7,28(s3)
	lw	a6,0(s3)
	lw	a0,4(s3)
	lw	a1,8(s3)
	lw	t3,48(s2)
	lw	t1,4(s2)
	lw	a2,0(s4)
	lw	a3,4(s4)
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	sw	a4,-512(s0)
	lw	a4,0(s3)
	sw	a5,-104(s0)
	li	a5,1
	sw	a5,-116(s0)
	sw	a5,-424(s0)
	sw	t3,-108(s0)
	sw	t1,-600(s0)
	sw	a7,-828(s0)
	sw	a6,-628(s0)
	sw	a0,-624(s0)
	sw	a1,-620(s0)
	sw	a2,-416(s0)
	sw	a3,-412(s0)
	li	a5,2
	bleu	a4,a5,.L67
.L2:
	lw	a5,132(s1)
	li	a4,135168
	addi	a4,a4,271
	bleu	a5,a4,.L3
	lw	a4,-104(s0)
	lw	a3,-108(s0)
	or	a4,a4,a3
	bne	a4,zero,.L68
.L5:
	lw	a4,52(s2)
	li	a5,1
	beq	a4,a5,.L69
.L9:
	lw	a4,20(s2)
	li	a5,1
	beq	a4,a5,.L70
.L11:
	lw	a4,12(s2)
	li	a5,1
	beq	a4,a5,.L71
.L21:
	lw	a4,32(s2)
	li	a5,1
	beq	a4,a5,.L72
.L23:
	addi	a1,s0,-828
	mv	a0,s1
	call	SetIspRegister
	lw	a4,292(s1)
	li	a5,1
	beq	a4,a5,.L73
.L36:
	lw	a5,32(s1)
	lw	a4,4(s1)
	lla	a1,.LC21
	ori	a5,a5,1
	sw	a5,32(s1)
	sw	a5,12(a4)
	lw	a0,0(s1)
	call	EncAdapterPrintReg
	lw	a0,4(s1)
	lla	a1,.LC22
	call	EncAdapterPrintReg
	lw	a5,124(s1)
	lw	a0,128(s1)
	lw	a5,24(a5)
	jalr	a5
	blt	a0,zero,.L74
.L37:
	lw	a5,124(s1)
	lw	a0,128(s1)
	lw	a5,76(a5)
	jalr	a5
	lw	a5,124(s1)
	lw	a0,128(s1)
	lw	a5,12(a5)
	jalr	a5
	li	a0,0
.L1:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L75
	lw	ra,860(sp)
	lw	s0,856(sp)
	lw	s1,852(sp)
	lw	s2,848(sp)
	lw	s3,844(sp)
	lw	s4,840(sp)
	lw	s5,836(sp)
	addi	sp,sp,864
	jr	ra
.L68:
	lw	a3,0(s3)
	li	a4,5
	bleu	a3,a4,.L6
	lw	a4,52(s2)
	sw	zero,-104(s0)
	sw	zero,-108(s0)
	li	a5,1
	bne	a4,a5,.L9
.L69:
	lw	a2,56(s2)
	addi	a1,s0,-828
	mv	a0,s1
	call	IspSetEisParam
	lw	a4,20(s2)
	li	a5,1
	bne	a4,a5,.L11
.L70:
	sw	s6,832(sp)
	lw	s6,28(s2)
	lw	a5,0(s3)
	beq	s1,zero,.L12
	beq	s6,zero,.L12
	sw	s7,828(sp)
	sw	s8,824(sp)
	li	a4,2
	lw	s7,-816(s0)
	lw	s8,-812(s0)
	bleu	a5,a4,.L76
.L15:
	lw	a7,8(s6)
	beq	s7,a7,.L77
.L16:
	lw	a5,0(s6)
	add	a4,a7,a5
	blt	s7,a4,.L17
	lw	a4,4(s6)
	lw	a3,12(s6)
	add	a2,a4,a3
	blt	s8,a2,.L17
	li	a2,31
	ble	a7,a2,.L17
	ble	a3,a2,.L17
	blt	s7,a5,.L17
	blt	s8,a4,.L17
	andi	a4,a4,-16
	mul	a1,s7,a4
	lw	a3,-628(s0)
	andi	a2,a5,-16
	lw	a0,-828(s0)
	add	a3,a2,a3
	li	a5,1
	addi	a6,a0,-2
	add	a3,a3,a1
	sw	a3,-628(s0)
	bleu	a6,a5,.L78
	lw	a6,0(s3)
	bleu	a0,a5,.L79
	li	a5,5
	bleu	a6,a5,.L80
.L59:
	lw	a4,12(s2)
	li	a5,1
	lw	s6,832(sp)
	lw	s7,828(sp)
	lw	s8,824(sp)
	bne	a4,a5,.L21
.L71:
	sw	s6,832(sp)
	lw	a4,132(s1)
	li	a5,4096
	addi	a5,a5,1638
	lw	s4,24(s4)
	lw	s6,16(s2)
	bleu	a4,a5,.L81
	lbu	a5,0(s6)
	li	a2,64
	bgtu	a5,a2,.L82
	lw	a1,120(s1)
	lw	a3,124(s1)
	lw	a4,128(s1)
	sw	a1,-840(s0)
	sw	a3,-836(s0)
	sw	a4,-832(s0)
	beq	a5,zero,.L25
	slli	a3,a5,2
	add	a3,a3,a5
	slli	a3,a3,3
	addi	a4,s6,32
	add	a3,a4,a3
.L26:
	lw	a5,0(a4)
	addi	a4,a4,40
	addi	a5,a5,255
	andi	a5,a5,-256
	add	a2,a2,a5
	bne	a3,a4,.L26
.L25:
	lw	a5,192(s1)
	bltu	a5,a2,.L27
	lw	a5,208(s1)
	beq	a5,zero,.L27
.L28:
	lw	a5,156(s1)
	beq	a5,zero,.L83
.L31:
	lw	a5,260(s1)
	beq	a5,zero,.L84
.L32:
	lw	a4,0(s3)
	li	a5,2
	bleu	a4,a5,.L85
.L33:
	lw	a7,192(s1)
	lw	a6,268(s1)
	lw	a5,216(s1)
	lw	a4,208(s1)
	lw	a3,164(s1)
	lw	a2,156(s1)
	lw	a1,16(s2)
	addi	a0,s0,-828
	call	UpdateIspOverlayInfo
	blt	a0,zero,.L65
	lw	a2,196(s1)
	lw	a1,208(s1)
	li	a3,4
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	lw	a2,144(s1)
	lw	a1,156(s1)
	mv	a0,s5
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	a4,32(s2)
	li	a5,1
	lw	s6,832(sp)
	bne	a4,a5,.L23
.L72:
	lw	a4,0(s3)
	li	a5,5
	bgtu	a4,a5,.L23
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,773
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC20
	call	_printk
	j	.L23
.L6:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lla	a3,.LANCHOR0
	li	a4,736
	lla	a2,.LC0
	lla	a0,.LC4
	call	_printk
	lw	a5,132(s1)
	sw	zero,-104(s0)
	sw	zero,-108(s0)
.L3:
	li	a4,135168
	addi	a4,a4,15
	bgtu	a5,a4,.L5
	lw	a3,-512(s0)
	li	a4,1
	bne	a3,a4,.L5
	lw	a3,0(s3)
	li	a4,5
	bleu	a3,a4,.L86
	sw	zero,-512(s0)
	j	.L5
.L74:
	lw	a4,0(s3)
	li	a5,6
	bleu	a4,a5,.L87
.L38:
	lw	a0,0(s1)
	lla	a1,.LC21
	call	EncAdapterPrintReg
	lw	a0,4(s1)
	lla	a1,.LC22
	call	EncAdapterPrintReg
	j	.L37
.L77:
	lw	a5,12(s6)
	bne	s8,a5,.L16
	j	.L59
.L73:
	lw	a0,0(s1)
	lla	a1,.LC21
	call	EncAdapterPrintReg
	lw	a0,4(s1)
	lla	a1,.LC22
	call	EncAdapterPrintReg
	j	.L36
.L27:
	lla	a7,.LC13
	li	a6,8
	li	a5,0
	li	a4,0
	li	a3,0
	addi	a1,s0,-840
	addi	a0,s1,188
	call	PallocOneIonBuf
	beq	a0,zero,.L28
	lw	a4,0(s3)
	li	a5,6
	bleu	a4,a5,.L88
.L64:
	lw	s6,832(sp)
	j	.L21
.L65:
	lw	s6,832(sp)
	j	.L1
.L78:
	lw	a4,-624(s0)
	lw	a3,-620(s0)
	srai	a5,a2,1
	srai	a1,a1,2
	add	a4,a5,a4
	add	a5,a5,a3
	add	a4,a4,a1
	add	a5,a5,a1
	lw	s6,832(sp)
	lw	s7,828(sp)
	lw	s8,824(sp)
	sw	a4,-624(s0)
	sw	a5,-620(s0)
	j	.L11
.L82:
	lw	a3,0(s3)
	li	a4,5
	bleu	a3,a4,.L89
.L61:
	lw	s6,832(sp)
	j	.L23
.L79:
	mul	a5,s7,s8
	srli	a3,s7,31
	add	a3,a3,s7
	srai	a3,a3,1
	lw	a1,-624(s0)
	li	a0,2
	add	a1,a2,a1
	mul	a3,a3,a4
	srai	a4,a5,31
	andi	a4,a4,3
	add	a5,a4,a5
	srai	a5,a5,2
	add	a5,a5,a2
	add	a4,a1,a3
	add	a5,a5,a3
	add	a5,a5,a4
	sw	a5,-620(s0)
	sw	a4,-624(s0)
	bgtu	a6,a0,.L59
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,124
	lla	a3,.LANCHOR0+24
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a2,-620(s0)
	lw	a1,-624(s0)
	lla	a0,.LC9
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	s6,832(sp)
	lw	s7,828(sp)
	lw	s8,824(sp)
	j	.L11
.L84:
	addi	a2,s4,15
	srai	a2,a2,4
	slli	a2,a2,5
	lla	a7,.LC17
	li	a6,8
	li	a5,1
	li	a4,0
	li	a3,0
	addi	a1,s0,-840
	addi	a0,s1,240
	call	PallocOneIonBuf
	beq	a0,zero,.L32
	lw	a4,0(s3)
	li	a5,6
	bgtu	a4,a5,.L64
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,189
	lla	a3,.LANCHOR0+40
	lla	a2,.LC0
	lla	a0,.LC18
	call	_printk
	lw	s6,832(sp)
	j	.L21
.L83:
	lla	a7,.LC15
	li	a6,8
	li	a5,1
	li	a4,0
	li	a3,0
	li	a2,1024
	addi	a1,s0,-840
	addi	a0,s1,136
	call	PallocOneIonBuf
	beq	a0,zero,.L31
	lw	a4,0(s3)
	li	a5,6
	bgtu	a4,a5,.L64
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,179
	lla	a3,.LANCHOR0+40
	lla	a2,.LC0
	lla	a0,.LC16
	call	_printk
	lw	s6,832(sp)
	j	.L21
.L17:
	lw	a3,0(s3)
	li	a4,5
	bgtu	a3,a4,.L59
	lw	a6,4(s6)
	sw	s8,8(sp)
	sw	s7,4(sp)
	lw	a4,12(s6)
	lla	a3,CDC_LOG_LEVEL_NAME
	lw	a1,20(a3)
	lla	a2,.LC0
	sw	a4,0(sp)
	lla	a3,.LANCHOR0+24
	li	a4,81
	lla	a0,.LC8
	call	_printk
	lw	s6,832(sp)
	lw	s7,828(sp)
	lw	s8,824(sp)
	j	.L11
.L81:
	lw	a4,0(s3)
	li	a5,6
	bgtu	a4,a5,.L61
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,140
	lla	a3,.LANCHOR0+40
	lla	a2,.LC0
	lla	a0,.LC11
	call	_printk
	lw	s6,832(sp)
	j	.L21
.L12:
	li	a4,5
	bleu	a5,a4,.L90
	lw	s6,832(sp)
	j	.L11
.L75:
	sw	s6,832(sp)
	sw	s7,828(sp)
	sw	s8,824(sp)
	call	__stack_chk_fail
.L85:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,194
	lla	a3,.LANCHOR0+40
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a0,244(s1)
	lw	a2,4(s6)
	lbu	a1,0(s6)
	lw	a7,260(s1)
	lw	a6,140(s1)
	lw	a5,156(s1)
	lw	a4,192(s1)
	lw	a3,208(s1)
	sw	a0,0(sp)
	lla	a0,.LC19
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L33
.L76:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,68
	lla	a3,.LANCHOR0+24
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a7,12(s6)
	lw	a6,8(s6)
	lw	a5,0(s6)
	lw	a4,4(s6)
	mv	a3,s7
	mv	a2,s8
	mv	a1,s7
	lla	a0,.LC7
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L15
.L88:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,169
	lla	a3,.LANCHOR0+40
	lla	a2,.LC0
	lla	a0,.LC14
	call	_printk
	lw	s6,832(sp)
	j	.L21
.L80:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,129
	lla	a3,.LANCHOR0+24
	lla	a2,.LC0
	lla	a0,.LC10
	call	_printk
	lw	s6,832(sp)
	lw	s7,828(sp)
	lw	s8,824(sp)
	j	.L11
.L86:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lla	a3,.LANCHOR0
	li	a4,743
	lla	a2,.LC0
	lla	a0,.LC5
	call	_printk
	sw	zero,-512(s0)
	j	.L5
.L67:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,728
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a5,-412(s0)
	lw	a4,-416(s0)
	lw	a3,-620(s0)
	lw	a2,-624(s0)
	lw	a1,-628(s0)
	lla	a0,.LC2
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L2
.L87:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,794
	mv	a5,a0
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC23
	call	_printk
	j	.L38
.L89:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	mv	a6,a2
	li	a4,146
	lla	a3,.LANCHOR0+40
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	lw	s6,832(sp)
	j	.L21
.L90:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	mv	a7,s6
	addi	a6,s0,-828
	mv	a5,s1
	li	a4,58
	lla	a3,.LANCHOR0+24
	lla	a2,.LC0
	lla	a0,.LC6
	call	_printk
	lw	s6,832(sp)
	j	.L11
	.size	EncIspFunctionCommon, .-EncIspFunctionCommon
	.section	.rodata.str1.4
	.align	2
.LC24:
	.string	"%s: %s <%s:%u>: \033[40;31mMemAdapterGetOpsS failed\n\033[0m\n"
	.align	2
.LC25:
	.string	"%s: %s <%s:%u>: \033[40;31mget ve ops failed\033[0m\n"
	.align	2
.LC26:
	.string	"%s: %s <%s:%u>: \033[40;31minit ve ops failed\033[0m\n"
	.align	2
.LC27:
	.string	"isp->IcVersion = 0x%x"
	.align	2
.LC28:
	.string	"ve_printf_register"
	.text
	.align	1
	.globl	EncppCreate
	.type	EncppCreate, @function
EncppCreate:
	addi	sp,sp,-112
	sw	s0,104(sp)
	sw	ra,108(sp)
	sw	s1,100(sp)
	addi	s0,sp,112
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	call	MemAdapterGetOpsS
	beq	a0,zero,.L111
	sw	s2,96(sp)
	sw	s3,92(sp)
	lw	a5,0(a0)
	mv	s2,a0
	jalr	a5
	li	a0,0
	call	GetVeOpsS
	mv	s3,a0
	beq	a0,zero,.L112
	sw	s4,88(sp)
	sw	zero,-100(s0)
	sw	s2,-72(s0)
	li	a5,1
	sw	zero,-92(s0)
	sw	zero,-88(s0)
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	a5,-96(s0)
	sw	a5,-68(s0)
	sw	zero,-64(s0)
	sw	zero,-60(s0)
	sw	zero,-56(s0)
	lw	a5,0(s3)
	addi	a0,s0,-100
	jalr	a5
	mv	s4,a0
	beq	a0,zero,.L113
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	lw	a5,36(s3)
	li	a2,0
	li	a1,0
	jalr	a5
	lw	a5,36(s3)
	mv	s5,a0
	li	a2,0
	li	a1,12
	mv	a0,s4
	jalr	a5
	mv	s7,a0
	mv	a0,s5
	call	EncAdapterGetICVersion
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	mv	s6,a0
	bleu	a4,a5,.L114
.L100:
	call	IspCreate
	mv	s1,a0
	beq	a0,zero,.L110
	lw	a5,292(a0)
	sw	s2,120(a0)
	sw	s3,124(a0)
	sw	s4,128(a0)
	beq	a5,zero,.L115
.L102:
	sw	s5,0(s1)
	sw	s7,4(s1)
	sw	s6,132(s1)
	lw	s2,96(sp)
	lw	s3,92(sp)
	lw	s4,88(sp)
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
.L91:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L116
	lw	ra,108(sp)
	lw	s0,104(sp)
	mv	a0,s1
	lw	s1,100(sp)
	addi	sp,sp,112
	jr	ra
.L115:
	li	a1,0
	lla	a0,.LC28
	call	CdcGetConfigParamterInt
	sw	a0,292(s1)
	bne	a0,zero,.L102
	addi	a1,s1,292
	lla	a0,.LC28
	call	CdcGetpropConfigParam
	j	.L102
.L111:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L117
	li	s1,0
	j	.L91
.L112:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L118
	lw	s2,96(sp)
	lw	s3,92(sp)
	li	s1,0
	j	.L91
.L113:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L119
.L99:
	lw	a5,4(s3)
	li	a0,0
	li	s1,0
	jalr	a5
	lw	s2,96(sp)
	lw	s3,92(sp)
	lw	s4,88(sp)
	j	.L91
.L110:
	lw	s2,96(sp)
	lw	s3,92(sp)
	lw	s4,88(sp)
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
	li	s1,0
	j	.L91
.L116:
	sw	s2,96(sp)
	sw	s3,92(sp)
	sw	s4,88(sp)
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	call	__stack_chk_fail
.L119:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,496
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC26
	call	_printk
	j	.L99
.L118:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,479
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC25
	call	_printk
	lw	s2,96(sp)
	lw	s3,92(sp)
	li	s1,0
	j	.L91
.L117:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,471
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC24
	call	_printk
	li	s1,0
	j	.L91
.L114:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,506
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s6
	lla	a0,.LC27
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L100
	.size	EncppCreate, .-EncppCreate
	.section	.rodata.str1.4
	.align	2
.LC29:
	.string	"%s: %s <%s:%u>: \033[40;31misp handle incalid\033[0m\n"
	.text
	.align	1
	.globl	EncppDestroy
	.type	EncppDestroy, @function
EncppDestroy:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lw	a5, 736(tp)
	sw	a5, -20(s0)
	li	a5, 0
	beq	a0,zero,.L137
	sw	s1,20(sp)
	lw	a5,124(a0)
	mv	s1,a0
	beq	a5,zero,.L123
	lw	a4,120(a0)
	beq	a4,zero,.L124
	lw	a3,128(a0)
	addi	a1,s0,-32
	addi	a0,a0,136
	sw	a5,-28(s0)
	sw	a4,-32(s0)
	sw	a3,-24(s0)
	call	PfreeOneIonBuf
	addi	a1,s0,-32
	addi	a0,s1,188
	call	PfreeOneIonBuf
	addi	a1,s0,-32
	addi	a0,s1,240
	call	PfreeOneIonBuf
	lw	a5,124(s1)
.L124:
	lw	a5,4(a5)
	lw	a0,128(s1)
	jalr	a5
.L123:
	lw	a5,120(s1)
	beq	a5,zero,.L125
	lw	a5,8(a5)
	jalr	a5
.L125:
	mv	a0,s1
	call	IspDestroy
	lw	s1,20(sp)
.L120:
	lw	a4, -20(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L138
	lw	ra,28(sp)
	lw	s0,24(sp)
	addi	sp,sp,32
	jr	ra
.L137:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L120
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,557
	lla	a3,.LANCHOR0+72
	lla	a2,.LC0
	lla	a0,.LC29
	call	_printk
	j	.L120
.L138:
	sw	s1,20(sp)
	call	__stack_chk_fail
	.size	EncppDestroy, .-EncppDestroy
	.align	1
	.globl	EncppFunction
	.type	EncppFunction, @function
EncppFunction:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	call	EncIspFunctionCommon
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	EncppFunction, .-EncppFunction
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 21
__FUNCTION__.2:
	.string	"EncIspFunctionCommon"
	.zero	3
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 15
__FUNCTION__.1:
	.string	"prepareForCrop"
	.zero	1
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 20
__FUNCTION__.0:
	.string	"prepareForOverlayer"
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 12
__FUNCTION__.4:
	.string	"EncppCreate"
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 13
__FUNCTION__.3:
	.string	"EncppDestroy"
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
