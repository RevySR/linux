	.option nopic
	.text
	.align	1
	.globl	ceilf
	.type	ceilf, @function
ceilf:
	addi	sp,sp,-32
	sw	s1,20(sp)
	srai	s1,a0,23
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	andi	s1,s1,255
	addi	s1,s1,-127
	li	a5,22
	mv	s2,a0
	bgt	s1,a5,.L2
	blt	s1,zero,.L23
	sw	s6,0(sp)
	li	s6,8388608
	sw	s4,8(sp)
	addi	s4,s6,-1
	sra	s4,s4,s1
	and	a5,s4,a0
	mv	s3,a0
	beq	a5,zero,.L20
	lw	a1,.LC2
	sw	s5,4(sp)
	mv	s5,a0
	call	__addsf3
	mv	a1,zero
	call	__gtsf2
	ble	a0,zero,.L21
	ble	s2,zero,.L8
	sra	s6,s6,s1
	add	s5,s6,s2
.L8:
	not	s4,s4
	and	s3,s4,s5
	lw	s6,0(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
.L1:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	mv	a0,s3
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L2:
	li	a5,128
	mv	s3,a0
	bne	s1,a5,.L1
	mv	a1,a0
	call	__addsf3
	lw	ra,28(sp)
	lw	s0,24(sp)
	mv	s3,a0
	lw	s1,20(sp)
	lw	s2,16(sp)
	mv	a0,s3
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L23:
	lw	a1,.LC2
	mv	s3,a0
	call	__addsf3
	mv	a1,zero
	call	__gtsf2
	ble	a0,zero,.L1
	blt	s2,zero,.L10
	beq	s2,zero,.L24
	lw	s3,.LC1
	j	.L1
.L20:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s4,8(sp)
	lw	s6,0(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	mv	a0,s3
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L21:
	lw	s4,8(sp)
	lw	s5,4(sp)
	lw	s6,0(sp)
	j	.L1
.L24:
	mv	s3,zero
	j	.L1
.L10:
	lw	s3,.LC0
	j	.L1
	.size	ceilf, .-ceilf
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC0:
	.word	-2147483648
	.align	2
.LC1:
	.word	1065353216
	.align	2
.LC2:
	.word	1900671690
	.globl	__gtsf2
	.globl	__addsf3
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
