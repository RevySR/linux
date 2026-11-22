	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.globl	__fixdfsi
	.globl	__subdf3
	.align	1
	.globl	cos
	.type	cos, @function
cos:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	addi	s0,sp,48
	li	a4,1072242688
	sw	ra,44(sp)
	sw	s1,36(sp)
	bfoz	a5,a1,30,0
	addi	a4,a4,507
	mv	s3,a0
	mv	s2,a1
	bgt	a5,a4,.L2
	li	a4,1044815872
	addi	a4,a4,157
	bgt	a5,a4,.L3
	call	__fixdfsi
	beq	a0,zero,.L9
	.align	1
.L3:
	li	a2,0
	li	a3,0
	mv	a0,s3
	mv	a1,s2
	.align	1
.L11:
	call	__kernel_cos
	j	.L1
	.align	1
.L2:
	li	a4,2146435072
	blt	a5,a4,.L5
	mv	a2,a0
	mv	a3,a1
	call	__subdf3
	.align	1
.L1:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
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
	li	s1,-2147483648
	beqc	a5,1,.L6
	beqc	a5,2,.L7
	beq	a5,zero,.L11
	li	a4,1
	call	__kernel_sin
	j	.L1
	.align	1
.L6:
	li	a4,1
	call	__kernel_sin
	.align	1
.L12:
	xor	a1,s1,a1
	j	.L1
	.align	1
.L7:
	call	__kernel_cos
	j	.L12
	.align	1
.L9:
	li	a0,0
	li	a1,1072693248
	j	.L1
	.size	cos, .-cos
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
