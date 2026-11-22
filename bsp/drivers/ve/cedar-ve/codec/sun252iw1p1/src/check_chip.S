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
	.string	"codec format = %d, frameRate = %d, version = 0x%x"
	.align	2
.LC3:
	.string	"\n"
	.align	2
.LC4:
	.string	"/dev/sunxi_soc_info"
	.align	2
.LC5:
	.string	"%s: %s <%s:%u>: \033[40;31mIOCTL err!\n\033[0m\n"
	.align	2
.LC6:
	.string	"%x"
	.align	2
.LC7:
	.string	"**value = 0x%x, buf = %s"
	.align	2
.LC8:
	.string	"nLimitWidht = %d, nLimitFormat = %d"
	.align	2
.LC9:
	.string	"%s: %s <%s:%u>: \033[40;31mnot support the size: %d, %d\033[0m\n"
	.align	2
.LC10:
	.string	"%s: %s <%s:%u>: \033[40;31mnot support the codec format\033[0m\n"
	.text
	.align	1
	.globl	check_soc_limit
	.type	check_soc_limit, @function
check_soc_limit:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s3,60(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	ra,76(sp)
	sw	s2,64(sp)
	addi	s0,sp,80
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s5)
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	li	a5,2
	mv	s3,a0
	mv	s4,a1
	mv	s1,a3
	bleu	a4,a5,.L26
.L2:
	addi	s2,s0,-48
	sw	zero,-48(s0)
	li	a5,135168
	sw	zero,-52(s0)
	sw	zero,4(s2)
	sb	zero,8(s2)
	addi	a5,a5,272
	beq	s1,a5,.L3
.L16:
	li	s1,0
.L1:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L27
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
.L3:
	lla	a0,.LC4
	sw	s6,48(sp)
	call	veaw_open
	mv	a2,s2
	li	a1,5
	mv	s6,a0
	call	rt_cedardev_ioctl
	mv	s1,a0
	blt	a0,zero,.L28
	addi	a2,s0,-52
	lla	a1,.LC6
	mv	a0,s2
	call	sscanf
	lw	a4,0(s5)
	li	a5,2
	bleu	a4,a5,.L29
.L7:
	mv	a0,s6
	call	veaw_close
	lw	a5,-52(s0)
	lw	a3,0(s5)
	li	a4,2
	srai	s1,a5,2
	srai	a5,a5,7
	andi	s1,s1,3
	andi	a5,a5,1
	bleu	a3,a4,.L30
.L8:
	lw	a6,4(s3)
	bne	s1,zero,.L9
	li	a4,4096
	addi	a4,a4,-256
	bgtu	a6,a4,.L10
.L11:
	beq	a5,zero,.L24
	li	a5,3
	beq	s4,a5,.L31
.L24:
	lw	s6,48(sp)
	j	.L16
.L28:
	lw	a4,0(s5)
	li	a5,6
	bleu	a4,a5,.L32
.L6:
	mv	a0,s6
	call	veaw_close
	lw	s6,48(sp)
	j	.L1
.L9:
	li	a4,1
	bne	s1,a4,.L33
	li	a4,4096
	addi	a4,a4,-1408
	bleu	a6,a4,.L11
.L10:
	lw	a4,0(s5)
	li	a5,6
	bleu	a4,a5,.L34
.L15:
	lw	s6,48(sp)
	li	s1,-1
	j	.L1
.L31:
	lw	a4,0(s5)
	li	a5,6
	bgtu	a4,a5,.L15
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,88
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC10
	call	_printk
	j	.L15
.L33:
	li	a4,2
	beq	s1,a4,.L35
	li	a4,4096
	addi	a4,a4,-2048
	bleu	a6,a4,.L11
	j	.L10
.L35:
	li	a4,4096
	addi	a4,a4,-896
	bleu	a6,a4,.L11
	j	.L10
.L27:
	sw	s6,48(sp)
	call	__stack_chk_fail
.L29:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,70
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a1,-52(s0)
	mv	a2,s2
	lla	a0,.LC7
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L7
.L26:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	mv	s2,a2
	li	a4,42
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a3,s1
	mv	a2,s2
	mv	a1,s4
	lla	a0,.LC2
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L2
.L30:
	sw	a5,-68(s0)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,8(a4)
	lla	a3,.LANCHOR0
	li	a4,75
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a5,-68(s0)
	mv	a1,s1
	lla	a0,.LC8
	mv	a2,a5
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a5,-68(s0)
	j	.L8
.L32:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,65
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC5
	call	_printk
	j	.L6
.L34:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,82
	mv	a5,s1
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC9
	call	_printk
	j	.L15
	.size	check_soc_limit, .-check_soc_limit
	.section	.rodata.str1.4
	.align	2
.LC11:
	.string	"%s: %s <%s:%u>: ********** nEncoderVersion = %d ***************\n"
	.align	2
.LC12:
	.string	"%s: %s <%s:%u>: \033[40;31mencoder version[%d] is error\033[0m\n"
	.text
	.align	1
	.globl	check_encoder_version
	.type	check_encoder_version, @function
check_encoder_version:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lw	a5,120(a0)
	mv	a0,a1
	lla	s1,CDC_GLOBAL_LOG_LEVEL
	jalr	a5
	lw	a3,0(s1)
	li	a4,4
	mv	a5,a0
	bleu	a3,a4,.L42
.L37:
	li	a4,2
	li	a0,0
	bne	a5,a4,.L43
.L36:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L43:
	lw	a3,0(s1)
	li	a4,6
	bleu	a3,a4,.L44
	li	a0,-1
	j	.L36
.L44:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lla	a3,.LANCHOR0+16
	li	a4,112
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	li	a0,-1
	j	.L36
.L42:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,16(a4)
	lla	a3,.LANCHOR0+16
	sw	a0,-20(s0)
	li	a4,109
	lla	a2,.LC0
	lla	a0,.LC11
	call	_printk
	lw	a5,-20(s0)
	j	.L37
	.size	check_encoder_version, .-check_encoder_version
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 16
__FUNCTION__.1:
	.string	"check_soc_limit"
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 22
__FUNCTION__.0:
	.string	"check_encoder_version"
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
