	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cedarc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: \033[40;31mbuf invalid or len < 16\n\033[0m\n"
	.text
	.align	1
	.globl	veaw_get_chip_id
	.type	veaw_get_chip_id, @function
veaw_get_chip_id:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	sw	s1,4(sp)
	beq	a0,zero,.L2
	li	a5,15
	mv	a2,a1
	bgtu	a1,a5,.L3
	.align	1
.L2:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,-1
	bgtu	a4,a5,.L1
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	lw	a1,24(a5)
	li	a4,25
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	.align	1
.L1:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L3:
	li	a1,0
	mv	s1,a0
	call	memset
	mv	a0,s1
	call	sunxi_get_soc_chipid_str
	li	s1,0
	j	.L1
	.size	veaw_get_chip_id, .-veaw_get_chip_id
	.section	.rodata.str1.4
	.align	2
.LC2:
	.string	"%x"
	.text
	.align	1
	.globl	veaw_get_ft_zone
	.type	veaw_get_ft_zone, @function
veaw_get_ft_zone:
	addi	sp,sp,-48
	sw	ra,44(sp)
	sw	s0,40(sp)
	addi	s0,sp,48
	sw	a0,-36(s0)
	addi	a0,s0,-28
	sw	zero,-28(s0)
	sw	zero,-24(s0)
	sb	zero,-20(s0)
	call	sunxi_get_soc_ft_zone_str
	lw	a2,-36(s0)
	lui	a1,%hi(.LC2)
	addi	a0,s0,-28
	addi	a1,a1,%lo(.LC2)
	call	sscanf
	lw	ra,44(sp)
	lw	s0,40(sp)
	li	a0,0
	addi	sp,sp,48
	jr	ra
	.size	veaw_get_ft_zone, .-veaw_get_ft_zone
	.align	1
	.globl	veaw_open
	.type	veaw_open, @function
veaw_open:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	addi	s0,sp,16
	li	a1,47
	call	strrchr
	addi	a0,a0,1
	call	rt_cedardev_open
	lw	ra,12(sp)
	lw	s0,8(sp)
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
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	addi	sp,sp,16
	jr	ra
	.size	veaw_munmap, .-veaw_munmap
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 17
__FUNCTION__.0:
	.string	"veaw_get_chip_id"
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
