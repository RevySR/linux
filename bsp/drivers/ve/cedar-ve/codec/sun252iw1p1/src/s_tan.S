	.option nopic
	.text
	.align	1
	.globl	tan
	.type	tan, @function
tan:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	addi	s0,sp,48
	sw	s2,32(sp)
	sw	ra,44(sp)
	addi	a2,s0,-40
	lw	a3, 736(tp)
	sw	a3, -20(s0)
	li	a3, 0
	slli	a5,a1,1
	sw	zero,-40(s0)
	li	a4,1072242688
	srli	a5,a5,1
	sw	zero,4(a2)
	sw	zero,8(a2)
	sw	zero,12(a2)
	addi	a4,a4,507
	mv	s1,a1
	mv	s2,a0
	bgtu	a5,a4,.L2
	li	a4,1044381696
	bgeu	a5,a4,.L3
	call	__fixdfsi
	mv	a4,s2
	mv	a5,s1
	beq	a0,zero,.L1
.L3:
	li	a4,1
	mv	a0,s2
	mv	a1,s1
	li	a2,0
	li	a3,0
	call	__kernel_tan
	mv	a4,a0
	mv	a5,a1
	j	.L1
.L2:
	li	a4,2146435072
	bltu	a5,a4,.L5
	mv	a2,a0
	mv	a3,a1
	call	__subdf3
	mv	a4,a0
	mv	a5,a1
.L1:
	lw	a2, -20(s0)
	lw	a3, 736(tp)
	xor	a3, a2, a3
	li	a2, 0
	bne	a3,zero,.L11
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	mv	a0,a4
	mv	a1,a5
	addi	sp,sp,48
	jr	ra
.L5:
	call	__ieee754_rem_pio2
	slli	a5,a0,1
	lw	a2,-32(s0)
	lw	a3,-28(s0)
	lw	a0,-40(s0)
	lw	a1,-36(s0)
	andi	a5,a5,2
	li	a4,1
	sub	a4,a4,a5
	call	__kernel_tan
	mv	a4,a0
	mv	a5,a1
	j	.L1
.L11:
	call	__stack_chk_fail
	.size	tan, .-tan
	.globl	__subdf3
	.globl	__fixdfsi
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
