	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.globl	__fixdfsi
	.globl	__subdf3
	.align	1
	.globl	tan
	.type	tan, @function
tan:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	addi	s0,sp,32
	li	a4,1072242688
	sw	ra,28(sp)
	bfoz	a5,a1,30,0
	addi	a4,a4,507
	mv	s2,a0
	mv	s1,a1
	bgt	a5,a4,.L2
	li	a4,1044381696
	bge	a5,a4,.L3
	call	__fixdfsi
	beq	a0,zero,.L4
	.align	1
.L3:
	li	a4,1
	li	a2,0
	li	a3,0
	mv	a0,s2
	mv	a1,s1
	.align	1
.L10:
	call	__kernel_tan
	j	.L11
	.align	1
.L2:
	li	a4,2146435072
	blt	a5,a4,.L5
	mv	a2,a0
	mv	a3,a1
	call	__subdf3
	.align	1
.L11:
	mv	s2,a0
	mv	s1,a1
	.align	1
.L4:
	lw	ra,28(sp)
	lw	s0,24(sp)
	mv	a0,s2
	mv	a1,s1
	lw	s2,16(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L5:
	addi	a2,s0,-32
	call	__ieee754_rem_pio2
	li	a4,1
	bfoz	a0,a0,0,1
	sub	a4,a4,a0
	lw	a2,-24(s0)
	lw	a3,-20(s0)
	lw	a0,-32(s0)
	lw	a1,-28(s0)
	j	.L10
	.size	tan, .-tan
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
