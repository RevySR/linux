	.option nopic
	.text
	.align	1
	.globl	sqrtf
	.type	sqrtf, @function
sqrtf:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	li	a4,2139095040
	and	a3,a4,a0
	mv	a1,a0
	beq	a3,a4,.L25
	ble	a0,zero,.L26
	srai	a1,a0,23
	mv	a5,a0
	beq	a1,zero,.L6
.L5:
	li	a4,8388608
	addi	a3,a4,-1
	addi	a1,a1,-127
	and	a5,a5,a3
	andi	a3,a1,1
	or	a5,a5,a4
	beq	a3,zero,.L7
	slli	a5,a5,1
.L7:
	srai	a1,a1,1
	slli	a5,a5,1
	li	a3,0
	li	a4,16777216
	li	a6,0
	li	a0,0
	li	a7,25
.L9:
	add	a2,a0,a4
	addi	a3,a3,1
	bgt	a2,a5,.L8
	sub	a5,a5,a2
	add	a0,a2,a4
	add	a6,a6,a4
.L8:
	slli	a5,a5,1
	srli	a4,a4,1
	bne	a3,a7,.L9
	beq	a5,zero,.L10
	addi	a6,a6,1
	andi	a6,a6,-2
.L10:
	slli	a1,a1,23
	li	a5,1056964608
	srai	a6,a6,1
	add	a1,a1,a5
	add	a1,a1,a6
.L1:
	lw	ra,28(sp)
	lw	s0,24(sp)
	mv	a0,a1
	addi	sp,sp,32
	jr	ra
.L6:
	slli	a5,a5,1
	slli	a3,a5,8
	mv	a4,a1
	addi	a1,a1,1
	bge	a3,zero,.L6
	neg	a1,a4
	j	.L5
.L26:
	slli	a5,a0,1
	beq	a5,zero,.L1
	call	__subsf3
	mv	a1,a0
	call	__divsf3
	lw	ra,28(sp)
	lw	s0,24(sp)
	mv	a1,a0
	mv	a0,a1
	addi	sp,sp,32
	jr	ra
.L25:
	sw	a0,-20(s0)
	call	__mulsf3
	lw	a1,-20(s0)
	call	__addsf3
	lw	ra,28(sp)
	lw	s0,24(sp)
	mv	a1,a0
	mv	a0,a1
	addi	sp,sp,32
	jr	ra
	.size	sqrtf, .-sqrtf
	.globl	__divsf3
	.globl	__subsf3
	.globl	__addsf3
	.globl	__mulsf3
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
