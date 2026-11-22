	.option nopic
	.text
	.align	1
	.globl	floorf
	.type	floorf, @function
floorf:
	addi	sp,sp,-32
	sw	s2,16(sp)
	srai	s2,a0,23
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	andi	s2,s2,255
	addi	s2,s2,-127
	li	a5,22
	mv	s1,a0
	bgt	s2,a5,.L2
	sw	s4,8(sp)
	blt	s2,zero,.L24
	sw	s6,0(sp)
	li	s6,8388608
	addi	s4,s6,-1
	sra	s4,s4,s2
	and	a5,s4,a0
	mv	s3,a0
	beq	a5,zero,.L21
	lw	a1,.LC2
	sw	s5,4(sp)
	mv	s5,a0
	call	__addsf3
	mv	a1,zero
	call	__gtsf2
	ble	a0,zero,.L22
	bge	s1,zero,.L8
	sra	s6,s6,s2
	add	s5,s6,s1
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
	bne	s2,a5,.L1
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
.L24:
	lw	a1,.LC2
	call	__addsf3
	mv	a1,zero
	call	__gtsf2
	ble	a0,zero,.L18
	mv	s3,zero
	blt	s1,zero,.L25
	lw	s4,8(sp)
	j	.L1
.L21:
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
.L18:
	lw	s4,8(sp)
	mv	s3,s1
	j	.L1
.L22:
	lw	s4,8(sp)
	lw	s5,4(sp)
	lw	s6,0(sp)
	j	.L1
.L25:
	slli	s1,s1,1
	bne	s1,zero,.L11
	lw	s3,.LC0
	lw	s4,8(sp)
	j	.L1
.L11:
	lw	s3,.LC1
	lw	s4,8(sp)
	j	.L1
	.size	floorf, .-floorf
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC0:
	.word	-2147483648
	.align	2
.LC1:
	.word	-1082130432
	.align	2
.LC2:
	.word	1900671690
	.globl	__gtsf2
	.globl	__addsf3
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
