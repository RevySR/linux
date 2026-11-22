	.option nopic
	.text
	.align	1
	.globl	scalbnf
	.type	scalbnf, @function
scalbnf:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	srai	a4,a0,23
	andi	a4,a4,255
	mv	a5,a0
	mv	s1,a1
	bne	a4,zero,.L2
	slli	a4,a0,1
	beq	a4,zero,.L1
	lw	a1,.LC0
	call	__mulsf3
	li	a4,-49152
	addi	a4,a4,-848
	mv	a5,a0
	blt	s1,a4,.L12
	srai	a4,a0,23
	andi	a4,a4,255
	addi	a4,a4,-25
	mv	a3,a0
.L5:
	add	a4,s1,a4
	li	a2,254
	bgt	a4,a2,.L26
	bgt	a4,zero,.L28
	li	a2,-24
	bge	a4,a2,.L9
	li	a4,49152
	addi	a4,a4,848
	bgt	s1,a4,.L26
	lw	a0,.LC1
	blt	a5,zero,.L29
.L12:
	lw	a1,.LC1
	call	__mulsf3
	mv	a5,a0
.L1:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	mv	a0,a5
	addi	sp,sp,16
	jr	ra
.L2:
	li	a2,255
	mv	a3,a0
	bne	a4,a2,.L5
	mv	a1,a0
	call	__addsf3
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a5,a0
	lw	s1,4(sp)
	mv	a0,a5
	addi	sp,sp,16
	jr	ra
.L26:
	lw	a0,.LC2
	blt	a5,zero,.L30
	lw	a1,.LC2
	call	__mulsf3
	mv	a5,a0
.L31:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	mv	a0,a5
	addi	sp,sp,16
	jr	ra
.L30:
	lw	a0,.LC3
	lw	a1,.LC2
	call	__mulsf3
	mv	a5,a0
	j	.L31
.L9:
	li	a5,-2139095040
	addi	a5,a5,-1
	lw	a1,.LC5
	addi	a4,a4,25
	and	a0,a3,a5
	slli	a4,a4,23
	or	a0,a4,a0
	call	__mulsf3
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a5,a0
	lw	s1,4(sp)
	mv	a0,a5
	addi	sp,sp,16
	jr	ra
.L28:
	li	a5,-2139095040
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	a5,a5,-1
	slli	a4,a4,23
	and	a3,a3,a5
	or	a5,a3,a4
	lw	s1,4(sp)
	mv	a0,a5
	addi	sp,sp,16
	jr	ra
.L29:
	lw	a0,.LC4
	j	.L12
	.size	scalbnf, .-scalbnf
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC0:
	.word	1275068416
	.align	2
.LC1:
	.word	228737632
	.align	2
.LC2:
	.word	1900671690
	.align	2
.LC3:
	.word	-246811958
	.align	2
.LC4:
	.word	-1918746016
	.align	2
.LC5:
	.word	855638016
	.globl	__addsf3
	.globl	__mulsf3
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
