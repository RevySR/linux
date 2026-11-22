	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.globl	__addsf3
	.globl	__gtsf2
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC0:
	.word	1900671690
	.text
	.align	1
	.globl	floorf
	.type	floorf, @function
floorf:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s2,16(sp)
	addi	s0,sp,32
	bfoz	s2,a0,30,23
	sw	ra,28(sp)
	sw	s1,20(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	addi	s2,s2,-127
	li	a5,22
	mv	a1,a0
	bgt	s2,a5,.L2
	mv	s1,a0
	bge	s2,zero,.L3
	lui	a5,%hi(.LC0)
	lw	a1,%lo(.LC0)(a5)
	call	__addsf3
	mv	a1,zero
	call	__gtsf2
	ble	a0,zero,.L4
	bge	s1,zero,.L9
	bfoz	a5,s1,30,0
	li	s1,-2147483648
	beq	a5,zero,.L4
	li	s1,-1082130432
	.align	1
.L4:
	mv	a1,s1
	j	.L6
	.align	1
.L3:
	li	s4,8388608
	addi	s3,s4,-1
	sra	s3,s3,s2
	and	a5,a0,s3
	beq	a5,zero,.L6
	lui	a5,%hi(.LC0)
	lw	a1,%lo(.LC0)(a5)
	call	__addsf3
	mv	a1,zero
	call	__gtsf2
	ble	a0,zero,.L4
	bge	s1,zero,.L8
	sra	s2,s4,s2
	add	s1,s1,s2
	.align	1
.L8:
	not	s3,s3
	and	s1,s3,s1
	j	.L4
	.align	1
.L2:
	li	a5,128
	bne	s2,a5,.L6
	call	__addsf3
	mv	a1,a0
	.align	1
.L6:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	mv	a0,a1
	addi	sp,sp,32
	jr	ra
	.align	1
.L9:
	li	s1,0
	j	.L4
	.size	floorf, .-floorf
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
