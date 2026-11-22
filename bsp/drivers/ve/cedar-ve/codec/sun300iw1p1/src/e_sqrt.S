	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.globl	__muldf3
	.globl	__adddf3
	.globl	__subdf3
	.globl	__divdf3
	.align	1
	.globl	sqrt
	.type	sqrt, @function
sqrt:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	li	a6,2146435072
	sw	ra,12(sp)
	and	a2,a6,a1
	mv	s2,a0
	mv	s1,a1
	bne	a2,a6,.L2
	mv	a2,a0
	mv	a3,a1
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s2
	mv	a1,s1
	call	__adddf3
	.align	1
.L42:
	mv	s2,a0
	mv	s1,a1
	.align	1
.L3:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s2
	mv	a1,s1
	lw	s2,0(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L2:
	mv	a3,a1
	mv	a5,a1
	mv	a4,a0
	bgt	a1,zero,.L4
	bfoz	a2,a1,30,0
	or	a2,a2,a0
	beq	a2,zero,.L3
	beq	a1,zero,.L4
	mv	a2,a0
	call	__subdf3
	mv	a2,a0
	mv	a3,a1
	call	__divdf3
	j	.L42
	.align	1
.L4:
	srai	a3,a5,20
	beq	a3,zero,.L21
	.align	1
.L6:
	bfoz	a5,a5,19,0
	li	a2,1048576
	addi	a1,a3,-1023
	or	a5,a5,a2
	bbs	a3,0,.L10
	srli	a3,a4,31
	lea.h	a5,a3,a5
	slli	a4,a4,1
	.align	1
.L10:
	srli	a3,a4,31
	lea.h	a5,a3,a5
	srai	a1,a1,1
	slli	a4,a4,1
	li	a6,22
	li	a3,2097152
	li	a0,0
	li	a2,0
	.align	1
.L12:
	add	a7,a2,a3
	bgt	a7,a5,.L11
	add	a2,a7,a3
	sub	a5,a5,a7
	add	a0,a0,a3
	.align	1
.L11:
	srli	a7,a4,31
	addi	a6,a6,-1
	lea.h	a5,a7,a5
	slli	a4,a4,1
	srli	a3,a3,1
	bne	a6,zero,.L12
	li	a3,0
	li	t3,32
	li	a7,-2147483648
	.align	1
.L17:
	add	t1,a7,a6
	bgt	a5,a2,.L13
	bne	a5,a2,.L14
	bgtu	t1,a4,.L14
	.align	1
.L13:
	add	a6,t1,a7
	mv	t4,a2
	bge	t1,zero,.L15
	blt	a6,zero,.L15
	addi	t4,a2,1
	.align	1
.L15:
	sub	a5,a5,a2
	bleu	t1,a4,.L16
	addi	a5,a5,-1
	.align	1
.L16:
	sub	a4,a4,t1
	add	a3,a3,a7
	mv	a2,t4
	.align	1
.L14:
	srli	t1,a4,31
	addi	t3,t3,-1
	lea.h	a5,t1,a5
	slli	a4,a4,1
	srli	a7,a7,1
	bne	t3,zero,.L17
	or	a5,a5,a4
	beq	a5,zero,.L18
	li	a5,-1
	bne	a3,a5,.L19
	addi	a0,a0,1
	li	a3,0
	.align	1
.L18:
	srai	a4,a0,1
	srli	a3,a3,1
	bbc	a0,0,.L20
	li	a5,-2147483648
	or	a3,a3,a5
	.align	1
.L20:
	slli	a5,a1,20
	li	a2,1071644672
	add	a5,a5,a2
	mv	s2,a3
	add	s1,a5,a4
	j	.L3
	.align	1
.L7:
	srli	a5,a4,11
	addi	a2,a2,-21
	slli	a4,a4,21
	.align	1
.L5:
	beq	a5,zero,.L7
	.align	1
.L8:
	bbc	a5,20,.L9
	li	a1,32
	sub	a1,a1,a3
	srl	a1,a4,a1
	addi	a2,a2,1
	sll	a4,a4,a3
	or	a5,a1,a5
	sub	a3,a2,a3
	j	.L6
	.align	1
.L21:
	li	a2,0
	j	.L5
	.align	1
.L9:
	slli	a5,a5,1
	addi	a3,a3,1
	j	.L8
	.align	1
.L19:
	addi	a3,a3,1
	andi	a3,a3,-2
	j	.L18
	.size	sqrt, .-sqrt
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
