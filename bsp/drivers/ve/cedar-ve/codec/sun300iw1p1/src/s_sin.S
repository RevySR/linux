	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.globl	__fixdfsi
	.globl	__subdf3
	.align	1
	.globl	sin
	.type	sin, @function
sin:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	addi	s0,sp,48
	li	a4,1072242688
	sw	ra,44(sp)
	sw	s3,28(sp)
	bfoz	a5,a1,30,0
	addi	a4,a4,507
	mv	s2,a0
	mv	s1,a1
	bgt	a5,a4,.L2
	li	a4,1045430272
	bge	a5,a4,.L3
	call	__fixdfsi
	beq	a0,zero,.L4
	.align	1
.L3:
	li	a4,0
	li	a2,0
	li	a3,0
	mv	a0,s2
	mv	a1,s1
	.align	1
.L15:
	call	__kernel_sin
	j	.L13
	.align	1
.L2:
	li	a4,2146435072
	blt	a5,a4,.L5
	mv	a2,a0
	mv	a3,a1
	call	__subdf3
	.align	1
.L13:
	mv	s2,a0
	mv	s1,a1
	.align	1
.L4:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s3,28(sp)
	mv	a0,s2
	mv	a1,s1
	lw	s2,32(sp)
	lw	s1,36(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L5:
	addi	a2,s0,-48
	call	__ieee754_rem_pio2
	andi	a5,a0,3
	lw	a2,-40(s0)
	lw	a3,-36(s0)
	lw	a0,-48(s0)
	lw	a1,-44(s0)
	beqc	a5,1,.L6
	li	s3,-2147483648
	beqc	a5,2,.L7
	bne	a5,zero,.L8
	li	a4,1
	j	.L15
	.align	1
.L6:
	call	__kernel_cos
	j	.L13
	.align	1
.L7:
	li	a4,1
	call	__kernel_sin
	.align	1
.L14:
	mv	s2,a0
	xor	s1,s3,a1
	j	.L4
	.align	1
.L8:
	call	__kernel_cos
	j	.L14
	.size	sin, .-sin
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
