	.option nopic
	.text
	.align	1
	.globl	cos
	.type	cos, @function
cos:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	addi	s0,sp,64
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	ra,60(sp)
	li	s1,-2147483648
	lw	a3, 736(tp)
	sw	a3, -36(s0)
	li	a3, 0
	addi	a2,s0,-56
	sw	zero,-56(s0)
	addi	a5,s1,-1
	li	a4,1072242688
	and	a5,a5,a1
	sw	zero,4(a2)
	sw	zero,8(a2)
	sw	zero,12(a2)
	addi	a4,a4,507
	mv	s2,a1
	mv	s3,a0
	bgtu	a5,a4,.L2
	li	a4,1044815872
	addi	a4,a4,157
	bgtu	a5,a4,.L3
	call	__fixdfsi
	bne	a0,zero,.L3
	lla	a4,.LC0
	lw	a5,0(a4)
	lw	a1,4(a4)
	j	.L1
.L2:
	li	a4,2146435072
	bltu	a5,a4,.L5
	mv	a2,a0
	mv	a3,a1
	call	__subdf3
	mv	a5,a0
.L1:
	lw	a3, -36(s0)
	lw	a4, 736(tp)
	xor	a4, a3, a4
	li	a3, 0
	bne	a4,zero,.L13
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	mv	a0,a5
	addi	sp,sp,64
	jr	ra
.L5:
	call	__ieee754_rem_pio2
	andi	a5,a0,3
	li	a4,1
	lw	a0,-56(s0)
	lw	a1,-52(s0)
	lw	a2,-48(s0)
	lw	a3,-44(s0)
	beq	a5,a4,.L6
	li	a6,2
	beq	a5,a6,.L7
	bne	a5,zero,.L8
	call	__kernel_cos
	mv	a5,a0
	j	.L1
.L3:
	mv	a0,s3
	mv	a1,s2
	li	a2,0
	li	a3,0
	call	__kernel_cos
	mv	a5,a0
	j	.L1
.L6:
	mv	a4,a5
	call	__kernel_sin
	mv	a5,a0
	xor	a1,a1,s1
	j	.L1
.L8:
	call	__kernel_sin
	mv	a5,a0
	j	.L1
.L7:
	call	__kernel_cos
	mv	a5,a0
	xor	a1,a1,s1
	j	.L1
.L13:
	call	__stack_chk_fail
	.size	cos, .-cos
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC0:
	.word	0
	.word	1072693248
	.globl	__subdf3
	.globl	__fixdfsi
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
