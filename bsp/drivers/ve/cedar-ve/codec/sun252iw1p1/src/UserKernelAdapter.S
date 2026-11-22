	.option nopic
	.text
	.align	1
	.globl	check_device_exists
	.type	check_device_exists, @function
check_device_exists:
	addi	sp,sp,-192
	sw	ra,188(sp)
	sw	s0,184(sp)
	sw	s1,180(sp)
	addi	s0,sp,192
	mv	s1,a0
	li	a2,160
	li	a1,0
	addi	a0,s0,-184
	lw	a5, 736(tp)
	sw	a5, -20(s0)
	li	a5, 0
	call	memset
	addi	a2,s0,-184
	mv	a1,s1
	li	a3,0
	li	a0,-100
	call	vfs_fstatat
	lw	a4, -20(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L5
	lw	ra,188(sp)
	lw	s0,184(sp)
	lw	s1,180(sp)
	seqz	a0,a0
	addi	sp,sp,192
	jr	ra
.L5:
	call	__stack_chk_fail
	.size	check_device_exists, .-check_device_exists
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cdc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: \033[40;31mCannot open file: %ld\n\033[0m\n"
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: \033[40;31mWrite failed: %zd\n\033[0m\n"
	.text
	.align	1
	.globl	kernel_write_file
	.type	kernel_write_file, @function
kernel_write_file:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	addi	s0,sp,48
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	ra,44(sp)
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	li	a5,0
	li	a6,0
	mv	s1,a0
	mv	s3,a1
	mv	a0,a4
	mv	s4,a2
	li	a1,65
	li	a2,420
	sw	a5,-48(s0)
	mv	s5,a3
	sw	a6,-44(s0)
	call	filp_open
	li	a5,-4096
	mv	s2,a0
	bgtu	a0,a5,.L16
	mv	a1,s1
	mv	a2,s3
	addi	a3,s0,-48
	call	kernel_write
	mv	s1,a0
	blt	a0,zero,.L17
	addi	a3,s0,-48
	mv	a2,s5
	mv	a1,s4
	mv	a0,s2
	call	kernel_write
	mv	s3,a0
	blt	a0,zero,.L18
	mv	a0,s2
	li	a1,0
	call	filp_close
	add	s1,s1,s3
.L6:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L19
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	mv	a0,s1
	lw	s1,36(sp)
	addi	sp,sp,48
	jr	ra
.L18:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L20
.L13:
	mv	a0,s2
	li	a1,0
	call	filp_close
	mv	s1,s3
	j	.L6
.L17:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L21
.L11:
	mv	a0,s2
	li	a1,0
	call	filp_close
	j	.L6
.L16:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	mv	s1,a0
	bgtu	a4,a5,.L6
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,23
	mv	a5,a0
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	j	.L6
.L19:
	call	__stack_chk_fail
.L20:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,36
	mv	a5,a0
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	j	.L13
.L21:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,29
	mv	a5,a0
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	j	.L11
	.size	kernel_write_file, .-kernel_write_file
	.section	.rodata.str1.4
	.align	2
.LC3:
	.string	"%s: %s <%s:%u>: \033[40;31mInvalid file pointer\033[0m\n"
	.align	2
.LC4:
	.string	"%s: %s <%s:%u>: \033[40;31mFailed to write part1: %zd\033[0m\n"
	.align	2
.LC5:
	.string	"%s: %s <%s:%u>: \033[40;31mFailed to write part2: %zd\033[0m\n"
	.text
	.align	1
	.globl	kernel_write_file_fd
	.type	kernel_write_file_fd, @function
kernel_write_file_fd:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	sw	s4,24(sp)
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	li	a5,0
	li	a6,0
	sw	a5,-48(s0)
	sw	a6,-44(s0)
	beq	a4,zero,.L43
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	mv	s1,a4
	lw	a5,44(s1)
	lw	a4,40(a4)
	mv	s2,a2
	sw	a5,-44(s0)
	sw	a4,-48(s0)
	mv	s3,a3
	li	s4,0
	beq	a0,zero,.L26
	bne	a1,zero,.L44
.L26:
	beq	s2,zero,.L28
	bne	s3,zero,.L45
.L28:
	lw	a4,-48(s0)
	lw	a5,-44(s0)
	sw	a4,40(s1)
	sw	a5,44(s1)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
.L22:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L46
	lw	ra,44(sp)
	lw	s0,40(sp)
	mv	a0,s4
	lw	s4,24(sp)
	addi	sp,sp,48
	jr	ra
.L44:
	mv	a2,a1
	addi	a3,s0,-48
	mv	a1,a0
	mv	a0,s1
	call	kernel_write
	mv	s4,a0
	bge	a0,zero,.L26
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L47
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	j	.L22
.L45:
	mv	a1,s2
	mv	a2,s3
	addi	a3,s0,-48
	mv	a0,s1
	call	kernel_write
	mv	s2,a0
	add	s4,s4,a0
	bge	a0,zero,.L28
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,6
	bleu	a3,a4,.L48
.L30:
	mv	s4,s2
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	j	.L22
.L43:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L49
	li	s4,-9
	j	.L22
.L46:
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	call	__stack_chk_fail
.L47:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,60
	mv	a5,a0
	lla	a3,.LANCHOR0+20
	lla	a2,.LC0
	lla	a0,.LC4
	call	_printk
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	j	.L22
.L49:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,51
	lla	a3,.LANCHOR0+20
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	li	s4,-9
	j	.L22
.L48:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	mv	a5,a0
	li	a4,69
	lla	a3,.LANCHOR0+20
	lla	a2,.LC0
	lla	a0,.LC5
	call	_printk
	j	.L30
	.size	kernel_write_file_fd, .-kernel_write_file_fd
	.section	.rodata.str1.4
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: \033[40;31mRead failed: %zd\n\033[0m\n"
	.text
	.align	1
	.globl	read_file_by_name
	.type	read_file_by_name, @function
read_file_by_name:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	addi	s0,sp,48
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	ra,44(sp)
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	li	a5,0
	li	a6,0
	mv	s2,a0
	mv	s3,a1
	mv	a0,a2
	li	a1,0
	li	a2,0
	sw	a5,-48(s0)
	sw	a6,-44(s0)
	call	filp_open
	li	a5,-4096
	mv	s1,a0
	bgtu	a0,a5,.L59
	mv	a1,s2
	mv	a2,s3
	addi	a3,s0,-48
	call	kernel_read
	mv	s2,a0
	blt	a0,zero,.L60
.L54:
	mv	a0,s1
	li	a1,0
	call	filp_close
.L50:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L61
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s3,28(sp)
	mv	a0,s2
	lw	s2,32(sp)
	addi	sp,sp,48
	jr	ra
.L60:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L54
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,95
	mv	a5,a0
	lla	a3,.LANCHOR0+44
	lla	a2,.LC0
	lla	a0,.LC6
	call	_printk
	j	.L54
.L59:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	mv	s2,a0
	bgtu	a4,a5,.L50
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,89
	mv	a5,a0
	lla	a3,.LANCHOR0+44
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	j	.L50
.L61:
	call	__stack_chk_fail
	.size	read_file_by_name, .-read_file_by_name
	.section	.rodata.str1.4
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: \033[40;31mInvalid argument: filp=%p, buf=%p, offset=%d\033[0m\n"
	.align	2
.LC8:
	.string	"%s: %s <%s:%u>: \033[40;31mRead failed: %zd\033[0m\n"
	.text
	.align	1
	.globl	read_file_by_fd
	.type	read_file_by_fd, @function
read_file_by_fd:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	mv	a5,a2
	mv	a7,a3
	beq	a2,zero,.L63
	beq	a0,zero,.L63
	beq	a3,zero,.L63
	li	s1,0
	bne	a1,zero,.L78
.L62:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L78:
	mv	a2,a1
	mv	a1,a0
	mv	a0,a5
	call	kernel_read
	mv	s1,a0
	bge	a0,zero,.L62
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L62
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,118
	mv	a5,a0
	lla	a3,.LANCHOR0+64
	lla	a2,.LC0
	lla	a0,.LC8
	call	_printk
	j	.L62
.L63:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,6
	bleu	a3,a4,.L79
	li	s1,-22
	j	.L62
.L79:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	mv	a6,a0
	li	a4,109
	lla	a3,.LANCHOR0+64
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	li	s1,-22
	j	.L62
	.size	read_file_by_fd, .-read_file_by_fd
	.section	.rodata.str1.4
	.align	2
.LC9:
	.string	"p_mutex"
	.text
	.align	1
	.globl	kernel_mutex_init
	.type	kernel_mutex_init, @function
kernel_mutex_init:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a2,.LANCHOR1
	lla	a1,.LC9
	call	__mutex_init
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	kernel_mutex_init, .-kernel_mutex_init
	.align	1
	.globl	get_random_number
	.type	get_random_number, @function
get_random_number:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	addi	a0,s0,-24
	lw	a5, 736(tp)
	sw	a5, -20(s0)
	li	a5, 0
	li	a1,4
	sw	zero,-24(s0)
	call	get_random_bytes
	lw	a4, -20(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	lw	a0,-24(s0)
	bne	a5,zero,.L85
	lw	ra,28(sp)
	lw	s0,24(sp)
	addi	sp,sp,32
	jr	ra
.L85:
	call	__stack_chk_fail
	.size	get_random_number, .-get_random_number
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 18
__FUNCTION__.4:
	.string	"kernel_write_file"
	.zero	2
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 21
__FUNCTION__.3:
	.string	"kernel_write_file_fd"
	.zero	3
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 18
__FUNCTION__.2:
	.string	"read_file_by_name"
	.zero	2
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 16
__FUNCTION__.1:
	.string	"read_file_by_fd"
	.bss
	.align	2
	.set	.LANCHOR1,. + 0
	.type	__key.0, @object
	.size	__key.0, 0
__key.0:
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
