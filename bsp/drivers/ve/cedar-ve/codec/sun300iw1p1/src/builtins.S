	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.align	1
	.globl	fabs
	.type	fabs, @function
fabs:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	mv	a4,a0
	bfoz	a5,a1,30,0
	mv	a0,a4
	mv	a1,a5
	addi	sp,sp,16
	jr	ra
	.size	fabs, .-fabs
	.align	1
	.globl	fabsf
	.type	fabsf, @function
fabsf:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	bfoz	a0,a0,30,0
	addi	sp,sp,16
	jr	ra
	.size	fabsf, .-fabsf
	.align	1
	.globl	copysign
	.type	copysign, @function
copysign:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	li	a5,-2147483648
	lw	s0,12(sp)
	bfoz	a1,a1,30,0
	and	a3,a5,a3
	mv	a4,a0
	or	a5,a1,a3
	mv	a0,a4
	mv	a1,a5
	addi	sp,sp,16
	jr	ra
	.size	copysign, .-copysign
	.align	1
	.globl	copysignf
	.type	copysignf, @function
copysignf:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	li	a5,-2147483648
	bfoz	a0,a0,30,0
	and	a1,a5,a1
	or	a0,a0,a1
	addi	sp,sp,16
	jr	ra
	.size	copysignf, .-copysignf
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
