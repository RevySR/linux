	.option nopic
	.text
	.align	1
	.globl	sqrt
	.type	sqrt, @function
sqrt:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a3,2146435072
	and	a6,a3,a1
	mv	s2,a1
	mv	s1,a0
	beq	a6,a3,.L47
	mv	a5,a1
	mv	a4,a0
	ble	a1,zero,.L48
	srai	s2,a1,20
	beq	s2,zero,.L49
.L7:
	li	a3,1048576
	addi	a2,a3,-1
	addi	s2,s2,-1023
	and	a5,a5,a2
	andi	a2,s2,1
	or	a5,a5,a3
	beq	a2,zero,.L10
	srli	a3,a4,31
	slli	a5,a5,1
	add	a5,a3,a5
	slli	a4,a4,1
.L10:
	slli	a3,a5,1
	srli	a5,a4,31
	add	a5,a5,a3
	srai	s2,s2,1
	slli	a4,a4,1
	li	a1,0
	li	a2,2097152
	li	t1,0
	li	a3,0
	li	a7,22
.L12:
	add	a0,a3,a2
	srli	a6,a4,31
	addi	a1,a1,1
	bgt	a0,a5,.L11
	sub	a5,a5,a0
	add	a3,a0,a2
	add	t1,t1,a2
.L11:
	slli	a5,a5,1
	add	a5,a6,a5
	slli	a4,a4,1
	srli	a2,a2,1
	bne	a1,a7,.L12
	li	a0,0
	li	t3,0
	li	a7,0
	li	a2,-2147483648
	li	t4,32
	j	.L20
.L51:
	beq	a5,a3,.L14
	slli	a5,a5,1
.L15:
	srli	a1,a4,31
	add	a1,a1,a5
	addi	a0,a0,1
	srli	a2,a2,1
	slli	a4,a4,1
	mv	a5,a1
	beq	a0,t4,.L50
.L20:
	add	a1,a2,a7
	ble	a5,a3,.L51
	add	a7,a1,a2
	mv	a6,a3
	bge	a1,zero,.L18
	not	a6,a7
	srli	a6,a6,31
	add	a6,a3,a6
.L18:
	sub	a5,a5,a3
	bleu	a1,a4,.L45
	addi	a5,a5,-1
.L45:
	slli	a5,a5,1
	mv	a3,a6
.L17:
	sub	a4,a4,a1
	srli	a1,a4,31
	add	a1,a1,a5
	addi	a0,a0,1
	add	t3,t3,a2
	slli	a4,a4,1
	srli	a2,a2,1
	mv	a5,a1
	bne	a0,t4,.L20
.L50:
	or	a1,a1,a4
	srli	a5,t3,1
	beq	a1,zero,.L22
	addi	a5,t3,1
	li	a4,-1
	srli	a5,a5,1
	bne	t3,a4,.L22
	addi	t1,t1,1
	li	a5,0
.L22:
	li	a4,1071644672
	slli	s2,s2,20
	add	s2,s2,a4
	slli	s1,t1,31
	srai	a4,t1,1
	add	s2,s2,a4
	or	s1,s1,a5
.L1:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	mv	a1,s2
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L48:
	slli	a3,a1,1
	srli	a3,a3,1
	or	a3,a3,a0
	beq	a3,zero,.L1
	bne	a1,zero,.L52
.L5:
	srli	a2,a4,11
	mv	a3,a5
	slli	a4,a4,21
	addi	a5,a5,-21
	beq	a2,zero,.L5
	mv	a5,a2
	srli	a2,a2,20
	addi	s2,a3,-20
	bne	a2,zero,.L7
.L6:
	li	a3,0
.L9:
	slli	a5,a5,1
	slli	a2,a5,11
	addi	a3,a3,1
	bge	a2,zero,.L9
	li	a2,32
	sub	a2,a2,a3
	srl	a2,a4,a2
	sub	s2,s2,a3
	or	a5,a5,a2
	sll	a4,a4,a3
	j	.L7
.L14:
	slli	a5,a3,1
	bgtu	a1,a4,.L15
	add	a7,a1,a2
	li	a5,0
	bge	a1,zero,.L17
	not	a6,a7
	srli	a6,a6,31
	add	a3,a3,a6
	j	.L17
.L47:
	mv	a2,a0
	mv	a3,a1
	call	__muldf3
	mv	a2,s1
	mv	a3,s2
	call	__adddf3
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	s1,a0
	mv	s2,a1
	mv	a0,s1
	mv	a1,s2
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L52:
	mv	a2,a0
	mv	a3,a1
	call	__subdf3
	mv	a2,a0
	mv	a3,a1
	call	__divdf3
	mv	s1,a0
	mv	s2,a1
	j	.L1
.L49:
	li	s2,1
	j	.L6
	.size	sqrt, .-sqrt
	.globl	__divdf3
	.globl	__subdf3
	.globl	__adddf3
	.globl	__muldf3
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
