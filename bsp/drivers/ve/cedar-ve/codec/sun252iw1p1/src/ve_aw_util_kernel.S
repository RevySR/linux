	.option nopic
	.text
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cdc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: \033[40;31mbuf invalid or len < 16\n\033[0m\n"
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: not support sid!!\n"
	.text
	.align	1
	.globl	veaw_get_chip_id
	.type	veaw_get_chip_id, @function
veaw_get_chip_id:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a0,zero,.L2
	li	a5,15
	mv	a2,a1
	bleu	a1,a5,.L2
	li	a1,0
	call	memset
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a4,a5,.L5
	li	a0,0
	j	.L1
.L2:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L13
.L4:
	li	a0,-1
.L1:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L13:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,26
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	j	.L4
.L5:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,34
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	li	a0,0
	j	.L1
	.size	veaw_get_chip_id, .-veaw_get_chip_id
	.section	.rodata.str1.4
	.align	2
.LC3:
	.string	"%x"
	.text
	.align	1
	.globl	veaw_get_ft_zone
	.type	veaw_get_ft_zone, @function
veaw_get_ft_zone:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	lw	a5, 736(tp)
	sw	a5, -20(s0)
	li	a5, 0
	li	a5,5
	sw	zero,-32(s0)
	sw	zero,-28(s0)
	sb	zero,-24(s0)
	mv	s1,a0
	bleu	a4,a5,.L18
.L15:
	mv	a2,s1
	lla	a1,.LC3
	addi	a0,s0,-32
	call	sscanf
	lw	a4, -20(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L19
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	li	a0,0
	addi	sp,sp,32
	jr	ra
.L19:
	call	__stack_chk_fail
.L18:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,49
	lla	a3,.LANCHOR0+20
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	j	.L15
	.size	veaw_get_ft_zone, .-veaw_get_ft_zone
	.align	1
	.globl	veaw_open
	.type	veaw_open, @function
veaw_open:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a1,47
	call	strrchr
	addi	a0,a0,1
	call	rt_cedardev_open
	beq	a0,zero,.L23
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L23:
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	veaw_open, .-veaw_open
	.align	1
	.globl	veaw_close
	.type	veaw_close, @function
veaw_close:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	call	rt_cedardev_release
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	veaw_close, .-veaw_close
	.align	1
	.globl	veaw_mmap
	.type	veaw_mmap, @function
veaw_mmap:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	call	rt_cedardev_mmap
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	veaw_mmap, .-veaw_mmap
	.align	1
	.globl	veaw_munmap
	.type	veaw_munmap, @function
veaw_munmap:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	veaw_munmap, .-veaw_munmap
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 17
__FUNCTION__.1:
	.string	"veaw_get_chip_id"
	.zero	3
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 17
__FUNCTION__.0:
	.string	"veaw_get_ft_zone"
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
