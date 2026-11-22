	.option nopic
	.text
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cdc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: ** address_macc 0x%lx ve_top_offset = 0x%x\n"
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC3:
	.string	"the get dec_ip_version:%08x\n"
	.align	2
.LC4:
	.string	"\n"
	.align	2
.LC5:
	.string	"%s: %s <%s:%u>: can not get the ve version ,both 0xf0 and 0xe0 is 0, try to read again\n\n"
	.align	2
.LC6:
	.string	"the get enc_ip_version:%08x\n"
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: can not get the ve version ,both 0xf0 and 0xe4 is 0, try to read again\n\n"
	.align	2
.LC8:
	.string	"%s: %s <%s:%u>: *** ic_version = 0x%llx\n"
	.text
	.align	1
	.globl	getIcVersion
	.type	getIcVersion, @function
getIcVersion:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s4,56(sp)
	sw	s10,32(sp)
	sw	ra,76(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s5,52(sp)
	sw	s6,48(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	sw	s9,36(sp)
	addi	s0,sp,80
	mv	s10,a0
	lw	a0,4(a0)
	li	a1,4096
	addi	a1,a1,-2044
	li	a2,0
	sw	zero,-76(s0)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	call	rt_cedardev_ioctl
	lw	a4,0(s4)
	li	a5,3
	mv	s1,a0
	bleu	a4,a5,.L32
.L2:
	li	s3,8192
	mv	s2,s3
	li	s8,375848960
	addi	s8,s8,64
	addi	s3,s3,1818
	addi	s2,s2,1808
	li	s9,1
	li	s5,2
	li	s7,5
	li	s6,50
.L3:
	lw	a5,16(s10)
	add	a3,s1,a5
	lw	a2,240(a3)
	sw	a2,-76(s0)
	lw	a2,-76(s0)
	beq	a2,zero,.L4
	lw	a2,-76(s0)
	bne	a2,s8,.L5
.L4:
	lw	a3,224(a3)
	sw	zero,-72(s0)
	sw	zero,-68(s0)
	sw	a3,-68(s0)
	bleu	a4,s5,.L33
	lw	a3,-68(s0)
	beq	a3,zero,.L19
	add	a5,s1,a5
	lw	a5,228(a5)
	sw	a5,-72(s0)
.L12:
	lw	a5,-72(s0)
	bne	a5,zero,.L13
	bleu	a4,s7,.L34
.L8:
	li	a5,0
	li	a6,0
	sw	a5,80(s10)
	sw	a6,84(s10)
	beq	s9,s6,.L35
	li	a2,2
	mv	a1,s3
	mv	a0,s2
	call	usleep_range_state
	lw	a4,0(s4)
	addi	s9,s9,1
	j	.L3
.L33:
	sw	s11,28(sp)
	lla	s11,CDC_LOG_LEVEL_NAME
	lw	a1,8(s11)
	li	a4,53
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lw	a1,-68(s0)
	lla	a0,.LC3
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	lw	a5,-68(s0)
	lw	a4,0(s4)
	bne	a5,zero,.L7
	lw	s11,28(sp)
.L19:
	bgtu	a4,s7,.L8
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,55
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC5
	call	_printk
	j	.L8
.L35:
	li	a0,-1
.L1:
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
	addi	sp,sp,80
	jr	ra
.L5:
	lw	a6,-76(s0)
	li	a7,0
	srli	a6,a6,16
.L16:
	sw	a6,80(s10)
	sw	a7,84(s10)
	li	a5,3
	bleu	a4,a5,.L17
	li	a0,0
	j	.L1
.L13:
	lw	a3,-68(s0)
	li	a5,1048576
	addi	a5,a5,-1
	and	a3,a3,a5
	sw	a3,-68(s0)
	lw	a3,-72(s0)
	and	a5,a3,a5
	sw	a5,-72(s0)
	lw	a7,-68(s0)
	lw	a6,-72(s0)
	j	.L16
.L17:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,94
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC8
	call	_printk
	li	a0,0
	j	.L1
.L32:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a5,16(s10)
	mv	a6,a0
	li	a4,43
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a4,0(s4)
	j	.L2
.L34:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,71
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	j	.L8
.L7:
	lw	a5,16(s10)
	add	a5,s1,a5
	lw	a5,228(a5)
	sw	a5,-72(s0)
	bleu	a4,s5,.L36
	lw	s11,28(sp)
	j	.L12
.L36:
	lw	a1,8(s11)
	li	a4,69
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lw	a1,-72(s0)
	lla	a0,.LC6
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	lw	a4,0(s4)
	lw	s11,28(sp)
	j	.L12
	.size	getIcVersion, .-getIcVersion
	.section	.rodata.str1.4
	.align	2
.LC9:
	.string	"/dev/cedar_dev_ve2"
	.align	2
.LC10:
	.string	"%s: %s <%s:%u>: VeContext %p, encoder %d, decodec %d\n"
	.align	2
.LC11:
	.string	"ve2_ref_cnt = %d"
	.align	2
.LC12:
	.string	"%s: %s <%s:%u>: open /dev/cedar_dev_ve2 fd = %d\n"
	.align	2
.LC13:
	.string	"%s: %s <%s:%u>: get ve2_reg_addr = 0x%lx\n"
	.align	2
.LC14:
	.string	"%s: %s <%s:%u>: \033[40;31menable hw clock error !\033[0m\n"
	.align	2
.LC15:
	.string	"veRefCount = %d"
	.align	2
.LC16:
	.string	"/dev/cedar_dev"
	.align	2
.LC17:
	.string	"%s: %s <%s:%u>: open /dev/cedar_dev fd = %d\n"
	.align	2
.LC18:
	.string	"%s: %s <%s:%u>: get ve_reg_addr = 0x%lx\n"
	.align	2
.LC19:
	.string	"%s: %s <%s:%u>: ve_default_freq %d\n"
	.text
	.align	1
	.globl	veEnvInit
	.type	veEnvInit, @function
veEnvInit:
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s1,84(sp)
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s4,72(sp)
	addi	s0,sp,96
	sw	ra,92(sp)
	lw	a5,4(a1)
	lw	a4, 736(tp)
	sw	a4, -36(s0)
	li	a4, 0
	addi	s3,s0,-88
	sw	zero,-88(s0)
	sw	zero,4(s3)
	sw	zero,8(s3)
	sw	zero,12(s3)
	sw	zero,16(s3)
	sw	zero,20(s3)
	mv	s2,a1
	mv	s1,a0
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	bne	a5,zero,.L73
.L38:
	lw	a4,0(s4)
	li	a5,3
	bleu	a4,a5,.L74
.L51:
	lw	a0,32(s1)
	call	mutex_lock
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L75
.L52:
	lw	a5,0(s1)
	ble	a5,zero,.L53
	lw	a4,4(s1)
	sw	s1,52(s2)
	addi	a5,s1,68
	sw	a4,48(s2)
	lw	a4,16(s1)
	sw	a4,56(s2)
	lw	a4,20(s1)
	sw	a4,60(s2)
	lw	a4,32(s1)
	sw	a4,64(s2)
	lw	a4,36(s1)
	sw	a5,72(s2)
	sw	a4,68(s2)
	lw	a5,84(s1)
	lw	a4,80(s1)
	sw	a5,108(s2)
	sw	a4,104(s2)
	lw	a5,0(s1)
	addi	a5,a5,1
	sw	a5,0(s1)
.L54:
	li	s2,0
.L64:
	lw	a0,32(s1)
	call	mutex_unlock
.L37:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L76
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	mv	a0,s2
	lw	s2,80(sp)
	addi	sp,sp,96
	jr	ra
.L53:
	lla	a0,.LC16
	call	veaw_open
	lw	a4,0(s4)
	sw	a0,4(s1)
	li	a5,4
	bleu	a4,a5,.L77
.L55:
	lw	a0,4(s1)
	sw	zero,-88(s0)
	mv	a2,s3
	li	a1,257
	sw	zero,4(s3)
	sw	zero,8(s3)
	sw	zero,12(s3)
	sw	zero,16(s3)
	sw	zero,20(s3)
	call	rt_cedardev_ioctl
	lw	a0,4(s1)
	li	a1,8192
	sw	a1,20(s1)
	call	veaw_mmap
	lw	a4,0(s4)
	sw	a0,16(s1)
	li	a5,3
	bleu	a4,a5,.L78
.L56:
	lw	a0,4(s1)
	li	a2,0
	li	a1,518
	call	rt_cedardev_ioctl
	beq	a0,zero,.L57
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L79
.L58:
	lw	a0,4(s1)
	li	a5,-1
	beq	a0,a5,.L60
	call	veaw_close
.L60:
	li	s2,-1
	j	.L64
.L73:
	lla	a0,.LC9
	call	check_device_exists
	beq	a0,zero,.L38
	lw	a4,0(s4)
	addi	s3,s0,-64
	sw	zero,-64(s0)
	sw	zero,4(s3)
	sw	zero,8(s3)
	sw	zero,12(s3)
	sw	zero,16(s3)
	sw	zero,20(s3)
	li	a5,3
	bleu	a4,a5,.L80
.L39:
	lw	a0,40(s1)
	call	mutex_lock
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L81
.L40:
	lw	a5,8(s1)
	ble	a5,zero,.L41
	lw	a5,12(s1)
	addi	a4,s1,8
	sw	a4,52(s2)
	sw	a5,48(s2)
	lw	a4,24(s1)
	addi	a5,s1,72
	sw	a4,56(s2)
	lw	a4,28(s1)
	sw	a4,60(s2)
	lw	a4,40(s1)
	sw	a4,64(s2)
	lw	a4,44(s1)
	sw	a5,72(s2)
	sw	a4,68(s2)
	lw	a5,84(s1)
	lw	a4,80(s1)
	sw	a5,108(s2)
	sw	a4,104(s2)
	lw	a5,8(s1)
	addi	a5,a5,1
	sw	a5,8(s1)
.L42:
	li	s2,0
.L49:
	lw	a0,40(s1)
	call	mutex_unlock
	j	.L37
.L57:
	lw	a0,4(s1)
	li	a2,0
	li	a1,1808
	call	rt_cedardev_ioctl
	lw	a4,0(s4)
	li	a5,3
	mv	s3,a0
	bleu	a4,a5,.L82
.L61:
	lw	a0,4(s1)
	ble	s3,zero,.L62
	mv	a2,s3
	li	a1,263
	call	rt_cedardev_ioctl
.L63:
	mv	a0,s1
	call	getIcVersion
	lw	a4,0(s1)
	lw	a3,4(s1)
	addi	a5,s1,68
	addi	a4,a4,1
	sw	a4,0(s1)
	sw	a3,48(s2)
	sw	s1,52(s2)
	lw	a4,16(s1)
	sw	a4,56(s2)
	lw	a4,20(s1)
	sw	a4,60(s2)
	lw	a4,32(s1)
	sw	a4,64(s2)
	lw	a4,36(s1)
	sw	a5,72(s2)
	sw	a4,68(s2)
	lw	a4,80(s1)
	lw	a5,84(s1)
	sw	a4,104(s2)
	sw	a5,108(s2)
	sw	zero,88(s1)
	sw	zero,92(s1)
	sw	zero,96(s1)
	j	.L54
.L62:
	li	a2,300
	li	a1,263
	call	rt_cedardev_ioctl
	j	.L63
.L41:
	lla	a0,.LC9
	call	veaw_open
	lw	a4,0(s4)
	sw	a0,12(s1)
	li	a5,4
	bleu	a4,a5,.L83
.L43:
	lw	a0,12(s1)
	sw	zero,-64(s0)
	mv	a2,s3
	li	a1,257
	sw	zero,4(s3)
	sw	zero,8(s3)
	sw	zero,12(s3)
	sw	zero,16(s3)
	sw	zero,20(s3)
	call	rt_cedardev_ioctl
	lw	a0,12(s1)
	li	a1,4096
	sw	a1,28(s1)
	call	veaw_mmap
	lw	a4,0(s4)
	sw	a0,24(s1)
	li	a5,3
	bleu	a4,a5,.L84
.L44:
	lw	a0,12(s1)
	li	a2,0
	li	a1,518
	call	rt_cedardev_ioctl
	bne	a0,zero,.L85
	mv	a0,s1
	call	getIcVersion
	lw	a4,8(s1)
	lw	a3,12(s1)
	addi	a5,s1,8
	addi	a4,a4,1
	sw	a4,8(s1)
	sw	a5,52(s2)
	sw	a3,48(s2)
	lw	a4,24(s1)
	addi	a5,s1,72
	sw	a4,56(s2)
	lw	a4,28(s1)
	sw	a4,60(s2)
	lw	a4,40(s1)
	sw	a4,64(s2)
	lw	a4,44(s1)
	sw	a5,72(s2)
	sw	a4,68(s2)
	lw	a4,80(s1)
	lw	a5,84(s1)
	sw	a4,104(s2)
	sw	a5,108(s2)
	j	.L42
.L85:
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L86
.L46:
	lw	a0,12(s1)
	li	a5,-1
	beq	a0,a5,.L48
	call	veaw_close
.L48:
	li	s2,-1
	j	.L49
.L76:
	call	__stack_chk_fail
.L75:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,185
	lla	a3,.LANCHOR0+32
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lw	a1,0(s1)
	lla	a0,.LC15
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	j	.L52
.L81:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,108
	lla	a3,.LANCHOR0+16
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lw	a1,8(s1)
	lla	a0,.LC11
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	j	.L40
.L80:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a7,0(s2)
	lw	a6,4(s2)
	mv	a5,s2
	li	a4,104
	lla	a3,.LANCHOR0+16
	lla	a2,.LC0
	lla	a0,.LC10
	call	_printk
	j	.L39
.L86:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,147
	lla	a3,.LANCHOR0+16
	lla	a2,.LC0
	lla	a0,.LC14
	call	_printk
	j	.L46
.L84:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,142
	mv	a5,a0
	lla	a3,.LANCHOR0+16
	lla	a2,.LC0
	lla	a0,.LC13
	call	_printk
	j	.L44
.L83:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,16(a5)
	li	a4,134
	mv	a5,a0
	lla	a3,.LANCHOR0+16
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	j	.L43
.L82:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,231
	mv	a5,a0
	lla	a3,.LANCHOR0+32
	lla	a2,.LC0
	lla	a0,.LC19
	call	_printk
	j	.L61
.L74:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a7,0(s2)
	lw	a6,4(s2)
	mv	a5,s2
	li	a4,182
	lla	a3,.LANCHOR0+32
	lla	a2,.LC0
	lla	a0,.LC10
	call	_printk
	j	.L51
.L77:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,16(a5)
	li	a4,211
	mv	a5,a0
	lla	a3,.LANCHOR0+32
	lla	a2,.LC0
	lla	a0,.LC17
	call	_printk
	j	.L55
.L78:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,220
	mv	a5,a0
	lla	a3,.LANCHOR0+32
	lla	a2,.LC0
	lla	a0,.LC18
	call	_printk
	j	.L56
.L79:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,225
	lla	a3,.LANCHOR0+32
	lla	a2,.LC0
	lla	a0,.LC14
	call	_printk
	j	.L58
	.size	veEnvInit, .-veEnvInit
	.section	.rodata.str1.4
	.align	2
.LC20:
	.string	"shutdown power down ve"
	.text
	.align	1
	.globl	veEnvExit
	.type	veEnvExit, @function
veEnvExit:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	s2,a0
	lw	a0,64(a1)
	mv	s1,a1
	call	mutex_lock
	lw	a4,52(s1)
	lw	a5,0(a4)
	addi	a5,a5,-1
	sw	a5,0(a4)
	lw	a5,52(s1)
	lw	a5,0(a5)
	bne	a5,zero,.L88
	lw	a0,48(s1)
	li	a5,-1
	beq	a0,a5,.L89
	li	a2,0
	li	a1,519
	call	rt_cedardev_ioctl
	lw	a1,60(s1)
	lw	a0,56(s1)
	call	veaw_munmap
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L92
.L90:
	lw	a0,48(s1)
	call	veaw_close
	lw	a5,72(s1)
	li	a4,-1
	sw	a4,48(s1)
	sw	zero,0(a5)
.L89:
	sw	zero,88(s2)
	sw	zero,92(s2)
	sw	zero,96(s2)
.L88:
	lw	a0,64(s1)
	call	mutex_unlock
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L92:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,282
	lla	a3,.LANCHOR0+44
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lla	a0,.LC20
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	j	.L90
	.size	veEnvExit, .-veEnvExit
	.align	1
	.globl	veEnvDynamicClk
	.type	veEnvDynamicClk, @function
veEnvDynamicClk:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	veEnvDynamicClk, .-veEnvDynamicClk
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 13
__FUNCTION__.3:
	.string	"getIcVersion"
	.zero	3
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 13
__FUNCTION__.1:
	.string	"ve2_env_init"
	.zero	3
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 10
__FUNCTION__.2:
	.string	"veEnvInit"
	.zero	2
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 10
__FUNCTION__.0:
	.string	"veEnvExit"
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
