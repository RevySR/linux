	.option nopic
	.text
	.align	1
	.globl	__ieee754_rem_pio2f
	.type	__ieee754_rem_pio2f, @function
__ieee754_rem_pio2f:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	addi	s0,sp,64
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	ra,60(sp)
	li	s3,-2147483648
	lw	a2, 736(tp)
	sw	a2, -36(s0)
	li	a2, 0
	addi	a4,s3,-1
	addi	s2,s0,-48
	li	a3,1305022464
	sw	zero,-48(s0)
	and	a4,a4,a0
	sw	zero,4(s2)
	addi	a3,a3,-38
	mv	s1,a1
	bleu	a4,a3,.L9
	li	a3,2139095040
	bltu	a4,a3,.L4
	mv	a1,a0
	call	__subsf3
	call	__extendsfdf2
	mv	a5,a1
	mv	a4,a0
	li	s2,0
.L3:
	sw	a4,0(s1)
	sw	a5,4(s1)
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L10
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s3,44(sp)
	mv	a0,s2
	lw	s2,48(sp)
	addi	sp,sp,64
	jr	ra
.L4:
	sw	s4,40(sp)
	srai	s4,a4,23
	addi	s4,s4,-150
	sw	s5,36(sp)
	mv	s5,a0
	slli	a0,s4,23
	sub	a0,a4,a0
	call	__extendsfdf2
	mv	a6,a0
	mv	a7,a1
	li	a4,0
	mv	a1,s2
	mv	a2,s4
	addi	a0,s0,-56
	li	a3,1
	sw	a6,-56(s0)
	sw	a7,-52(s0)
	call	__kernel_rem_pio2
	lw	a4,-48(s0)
	lw	a5,-44(s0)
	mv	s2,a0
	blt	s5,zero,.L11
	lw	s4,40(sp)
	lw	s5,36(sp)
	j	.L3
.L9:
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	call	__extendsfdf2
	lla	a5,.LC0
	lw	a2,0(a5)
	lw	a3,4(a5)
	lla	s2,.LC1
	mv	s6,a0
	mv	s5,a1
	call	__muldf3
	lw	a2,0(s2)
	lw	a3,4(s2)
	call	__adddf3
	lw	a2,0(s2)
	lw	a3,4(s2)
	call	__subdf3
	mv	s4,a0
	mv	s3,a1
	call	__fixdfsi
	lla	a5,.LC2
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a1,s3
	mv	s2,a0
	mv	a0,s4
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s6
	mv	a1,s5
	call	__subdf3
	lla	a3,.LC3
	lw	a2,0(a3)
	lw	a3,4(a3)
	mv	a4,a0
	mv	a5,a1
	mv	a0,s4
	mv	a1,s3
	mv	s4,a4
	mv	s3,a5
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s4
	mv	a1,s3
	call	__subdf3
	mv	a4,a0
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	mv	a5,a1
	j	.L3
.L11:
	lw	s4,40(sp)
	lw	s5,36(sp)
	xor	a5,a5,s3
	neg	s2,a0
	j	.L3
.L10:
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	call	__stack_chk_fail
	.size	__ieee754_rem_pio2f, .-__ieee754_rem_pio2f
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC0:
	.word	1841940611
	.word	1071931184
	.align	3
.LC1:
	.word	0
	.word	1127743488
	.align	3
.LC2:
	.word	1342177280
	.word	1073291771
	.align	3
.LC3:
	.word	1629119075
	.word	1045500084
	.globl	__subsf3
	.globl	__fixdfsi
	.globl	__subdf3
	.globl	__adddf3
	.globl	__muldf3
	.globl	__extendsfdf2
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
