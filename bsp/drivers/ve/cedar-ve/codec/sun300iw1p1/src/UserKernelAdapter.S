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
	.string	"%s: %s <%s:%u>: \033[40;31mopen file failed\033[0m\n"
	.text
	.align	1
	.globl	kernel_write_file
	.type	kernel_write_file, @function
kernel_write_file:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	sw	s6,0(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	addi	s0,sp,32
	li	a5,-1
	mv	s5,a0
	mv	s6,a1
	mv	s3,a2
	li	a1,66
	li	a2,384
	mv	a0,a4
	lw	s2,8(tp)
	mv	s4,a3
	sw	a5,8(tp)
	call	filp_open
	li	a5,-4096
	bleu	a0,a5,.L2
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L3
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	lw	a1,24(a5)
	li	a4,50
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	.align	1
.L3:
	li	a0,-1
	sw	s2,8(tp)
	.align	1
.L1:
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
	.align	1
.L2:
	mv	s1,a0
	beq	s5,zero,.L5
	ble	s6,zero,.L5
	addi	a3,a0,56
	mv	a2,s6
	mv	a1,s5
	call	vfs_write
	.align	1
.L5:
	beq	s3,zero,.L6
	ble	s4,zero,.L6
	addi	a3,s1,56
	mv	a2,s4
	mv	a1,s3
	mv	a0,s1
	call	vfs_write
	.align	1
.L6:
	li	a1,0
	mv	a0,s1
	call	filp_close
	li	a0,0
	sw	s2,8(tp)
	j	.L1
	.size	kernel_write_file, .-kernel_write_file
	.section	.rodata.str1.4
	.align	2
.LC2:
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
	lui	a2,%hi(.LANCHOR1)
	lui	a1,%hi(.LC2)
	addi	a2,a2,%lo(.LANCHOR1)
	addi	a1,a1,%lo(.LC2)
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
	addi	a0,s0,-20
	li	a1,4
	call	get_random_bytes
	lw	a0,-20(s0)
	lw	ra,28(sp)
	lw	s0,24(sp)
	addi	sp,sp,32
	jr	ra
	.size	get_random_number, .-get_random_number
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 18
__FUNCTION__.1:
	.string	"kernel_write_file"
	.bss
	.align	2
	.set	.LANCHOR1,. + 0
	.type	__key.0, @object
	.size	__key.0, 0
__key.0:
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
