	.option nopic
	.text
	.align	1
	.globl	fabs
	.type	fabs, @function
fabs:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	slli	a1,a1,1
	srli	a1,a1,1
	addi	sp,sp,16
	jr	ra
	.size	fabs, .-fabs
	.align	1
	.globl	fabsf
	.type	fabsf, @function
fabsf:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	slli	a0,a0,1
	srli	a0,a0,1
	addi	sp,sp,16
	jr	ra
	.size	fabsf, .-fabsf
	.align	1
	.globl	copysign
	.type	copysign, @function
copysign:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a4,-2147483648
	addi	a5,a4,-1
	lw	ra,12(sp)
	lw	s0,8(sp)
	and	a5,a5,a1
	and	a3,a4,a3
	or	a5,a5,a3
	mv	a1,a5
	addi	sp,sp,16
	jr	ra
	.size	copysign, .-copysign
	.align	1
	.globl	copysignf
	.type	copysignf, @function
copysignf:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a5,-2147483648
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	a4,a5,-1
	and	a0,a4,a0
	and	a5,a5,a1
	or	a0,a0,a5
	addi	sp,sp,16
	jr	ra
	.size	copysignf, .-copysignf
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
