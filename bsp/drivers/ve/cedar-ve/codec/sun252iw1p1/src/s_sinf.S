	.option nopic
	.text
	.align	1
	.globl	sinf
	.type	sinf, @function
sinf:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	addi	s0,sp,48
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	ra,44(sp)
	li	s3,-2147483648
	addi	s2,s3,-1
	li	a5,1061752832
	lw	a4, 736(tp)
	sw	a4, -36(s0)
	li	a4, 0
	and	s2,s2,a0
	sw	zero,-48(s0)
	sw	zero,-44(s0)
	addi	a5,a5,-38
	mv	s1,a0
	bgtu	s2,a5,.L2
	li	a5,964689920
	bgeu	s2,a5,.L3
	call	__fixsfsi
	mv	a5,a0
	mv	a0,s1
	bne	a5,zero,.L3
.L1:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L25
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	addi	sp,sp,48
	jr	ra
.L2:
	li	a5,1081823232
	sw	s4,24(sp)
	addi	a5,a5,977
	bgtu	s2,a5,.L5
	call	__extendsfdf2
	li	a5,1075236864
	addi	a5,a5,-1053
	mv	a3,a0
	mv	a4,a1
	bgtu	s2,a5,.L6
	lla	a5,.LC4
	lw	a2,0(a5)
	lw	a3,4(a5)
	ble	s1,zero,.L7
	call	__subdf3
	call	__kernel_cosdf
	lw	s4,24(sp)
	j	.L1
.L5:
	li	a5,1088565248
	addi	a5,a5,469
	bgtu	s2,a5,.L9
	call	__extendsfdf2
	li	a5,1085272064
	addi	a5,a5,-545
	mv	a3,a0
	mv	a4,a1
	bgtu	s2,a5,.L10
	lla	a5,.LC5
	lw	a2,0(a5)
	lw	a3,4(a5)
	ble	s1,zero,.L11
	call	__subdf3
	call	__kernel_cosdf
	xor	a0,s3,a0
	lw	s4,24(sp)
	j	.L1
.L3:
	mv	a0,s1
	call	__extendsfdf2
	call	__kernel_sindf
	j	.L1
.L9:
	li	a5,2139095040
	bltu	s2,a5,.L13
	mv	a1,a0
	call	__subsf3
	lw	s4,24(sp)
	j	.L1
.L6:
	ble	s1,zero,.L19
	lla	a5,.LC0
	lw	a0,0(a5)
	lw	a1,4(a5)
.L8:
	mv	a2,a3
	mv	a3,a4
	call	__subdf3
	call	__kernel_sindf
	lw	s4,24(sp)
	j	.L1
.L7:
	call	__adddf3
	call	__kernel_cosdf
	xor	a0,s3,a0
	lw	s4,24(sp)
	j	.L1
.L13:
	addi	a1,s0,-48
	call	__ieee754_rem_pio2f
	andi	a0,a0,3
	li	a3,1
	lw	a4,-48(s0)
	lw	a5,-44(s0)
	beq	a0,a3,.L14
	li	a3,2
	beq	a0,a3,.L15
	beq	a0,zero,.L23
	mv	a0,a4
	mv	a1,a5
	call	__kernel_cosdf
	xor	a0,s3,a0
	lw	s4,24(sp)
	j	.L1
.L11:
	call	__adddf3
	call	__kernel_cosdf
	lw	s4,24(sp)
	j	.L1
.L14:
	mv	a0,a4
	mv	a1,a5
	call	__kernel_cosdf
	lw	s4,24(sp)
	j	.L1
.L10:
	ble	s1,zero,.L20
	lla	a5,.LC2
	lw	a0,0(a5)
	lw	a1,4(a5)
.L12:
	mv	a2,a3
	mv	a3,a4
	call	__adddf3
	call	__kernel_sindf
	lw	s4,24(sp)
	j	.L1
.L19:
	lla	a5,.LC1
	lw	a0,0(a5)
	lw	a1,4(a5)
	j	.L8
.L15:
	xor	a5,a5,s3
.L23:
	mv	a0,a4
	mv	a1,a5
	call	__kernel_sindf
	lw	s4,24(sp)
	j	.L1
.L20:
	lla	a5,.LC3
	lw	a0,0(a5)
	lw	a1,4(a5)
	j	.L12
.L25:
	sw	s4,24(sp)
	call	__stack_chk_fail
	.size	sinf, .-sinf
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC0:
	.word	1413754136
	.word	1074340347
	.align	3
.LC1:
	.word	1413754136
	.word	-1073143301
	.align	3
.LC2:
	.word	1413754136
	.word	-1072094725
	.align	3
.LC3:
	.word	1413754136
	.word	1075388923
	.align	3
.LC4:
	.word	1413754136
	.word	1073291771
	.align	3
.LC5:
	.word	2134057426
	.word	1074977148
	.globl	__subsf3
	.globl	__adddf3
	.globl	__subdf3
	.globl	__extendsfdf2
	.globl	__fixsfsi
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
