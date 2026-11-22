	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.globl	__mulsf3
	.globl	__addsf3
	.globl	__subsf3
	.globl	__divsf3
	.align	1
	.globl	sqrtf
	.type	sqrtf, @function
sqrtf:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	li	a4,2139095040
	sw	ra,12(sp)
	and	a3,a4,a0
	mv	s1,a0
	bne	a3,a4,.L2
	mv	a1,a0
	call	__mulsf3
	mv	a1,a0
	mv	a0,s1
	call	__addsf3
	.align	1
.L24:
	mv	s1,a0
	.align	1
.L3:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L2:
	mv	a5,a0
	bgt	a0,zero,.L4
	slli	a2,a0,1
	beq	a2,zero,.L3
	mv	a1,a0
	call	__subsf3
	mv	a1,a0
	call	__divsf3
	j	.L24
	.align	1
.L4:
	srai	a4,a0,23
	bne	a4,zero,.L5
	.align	1
.L6:
	slli	a5,a5,1
	mv	a3,a4
	addi	a4,a4,1
	bbc	a5,23,.L6
	neg	a4,a3
	.align	1
.L5:
	bfoz	a5,a5,22,0
	li	a3,8388608
	addi	s1,a4,-127
	or	a5,a5,a3
	bbs	a4,0,.L7
	slli	a5,a5,1
	.align	1
.L7:
	srai	s1,s1,1
	slli	a5,a5,1
	li	a2,25
	li	a3,16777216
	li	a4,0
	li	a0,0
	.align	1
.L9:
	add	a1,a0,a3
	bgt	a1,a5,.L8
	add	a0,a1,a3
	sub	a5,a5,a1
	add	a4,a4,a3
	.align	1
.L8:
	addi	a2,a2,-1
	slli	a5,a5,1
	srli	a3,a3,1
	bne	a2,zero,.L9
	beq	a5,zero,.L10
	addi	a4,a4,1
	andi	a4,a4,-2
	.align	1
.L10:
	slli	s1,s1,23
	li	a5,1056964608
	add	s1,s1,a5
	srai	a4,a4,1
	add	s1,s1,a4
	j	.L3
	.size	sqrtf, .-sqrtf
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
