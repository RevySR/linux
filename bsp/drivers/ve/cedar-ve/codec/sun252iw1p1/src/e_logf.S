	.option nopic
	.text
	.align	1
	.globl	logf
	.type	logf, @function
logf:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	li	a3,8388608
	mv	a1,a0
	bge	a0,a3,.L14
	slli	a4,a0,1
	beq	a4,zero,.L25
	blt	a0,zero,.L26
	lw	a1,.LC1
	call	__mulsf3
	mv	a4,a0
	li	a5,2139095040
	mv	a1,a0
	li	a3,-25
	bge	a4,a5,.L27
.L6:
	li	a2,8388608
	sw	s4,24(sp)
	li	a5,4915200
	addi	s4,a2,-1
	sw	s3,28(sp)
	addi	a5,a5,-1248
	and	s3,a4,s4
	add	a5,s3,a5
	and	a5,a5,a2
	lw	a1,.LC2
	li	a0,1065353216
	addi	a3,a3,-127
	xor	a0,a5,a0
	srai	a4,a4,23
	add	a4,a4,a3
	srai	a5,a5,23
	or	a0,a0,s3
	sw	s1,36(sp)
	sw	s2,32(sp)
	add	s1,a5,a4
	call	__subsf3
	li	a5,32768
	add	a5,s3,a5
	and	a5,a5,s4
	li	a4,49152
	mv	s2,a0
	bge	a5,a4,.L7
	mv	a1,zero
	call	__eqsf2
	beq	a0,zero,.L28
	lw	a1,.LC5
	mv	a0,s2
	call	__mulsf3
	mv	a1,a0
	lw	a0,.LC6
	call	__subsf3
	mv	s3,a0
	mv	a1,s2
	mv	a0,s2
	call	__mulsf3
	mv	a1,a0
	mv	a0,s3
	call	__mulsf3
	mv	s3,a0
	bne	s1,zero,.L10
	mv	a1,a0
	mv	a0,s2
.L22:
	call	__subsf3
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	addi	sp,sp,48
	jr	ra
.L14:
	mv	a4,a0
	li	a5,2139095040
	li	a3,0
	blt	a4,a5,.L6
.L27:
	mv	a0,a1
	call	__addsf3
.L1:
	lw	ra,44(sp)
	lw	s0,40(sp)
	addi	sp,sp,48
	jr	ra
.L7:
	lw	a1,.LC7
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s8,8(sp)
	call	__addsf3
	mv	a1,a0
	mv	a0,s2
	call	__divsf3
	mv	s5,a0
	mv	a0,s1
	call	__floatsisf
	mv	a1,s5
	mv	s6,a0
	mv	a0,s5
	call	__mulsf3
	mv	a1,a0
	mv	s7,a0
	call	__mulsf3
	lw	a1,.LC8
	mv	s8,a0
	li	s4,-3186688
	call	__mulsf3
	lw	a1,.LC9
	addi	s4,s4,-976
	add	s4,s3,s4
	call	__addsf3
	mv	a1,s8
	call	__mulsf3
	lw	a1,.LC10
	mv	a5,a0
	mv	a0,s8
	mv	s8,a5
	call	__mulsf3
	lw	a1,.LC11
	call	__addsf3
	mv	a1,s7
	call	__mulsf3
	mv	a1,a0
	mv	a0,s8
	call	__addsf3
	li	a5,3522560
	addi	a5,a5,648
	sub	a5,a5,s3
	or	a5,a5,s4
	mv	s3,a0
	ble	a5,zero,.L11
	lw	a1,.LC6
	mv	a0,s2
	call	__mulsf3
	mv	a1,s2
	call	__mulsf3
	mv	s4,a0
	mv	a1,s4
	mv	a0,s3
	call	__addsf3
	mv	a1,s5
	call	__mulsf3
	mv	s3,a0
	bne	s1,zero,.L12
	mv	a1,a0
	mv	a0,s4
	call	__subsf3
	mv	a1,a0
	mv	a0,s2
.L21:
	call	__subsf3
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	lw	s8,8(sp)
	addi	sp,sp,48
	jr	ra
.L25:
	lw	a1,vzero
	lw	a0,.LC0
	call	__divsf3
	lw	ra,44(sp)
	lw	s0,40(sp)
	addi	sp,sp,48
	jr	ra
.L28:
	mv	a0,zero
	beq	s1,zero,.L20
	mv	a0,s1
	call	__floatsisf
	lw	a1,.LC3
	mv	s2,a0
	call	__mulsf3
	lw	a1,.LC4
	mv	s1,a0
	mv	a0,s2
	call	__mulsf3
	mv	a1,a0
	mv	a0,s1
	call	__addsf3
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	j	.L1
.L11:
	mv	a1,a0
	mv	a0,s2
	call	__subsf3
	mv	a1,s5
	call	__mulsf3
	mv	s3,a0
	bne	s1,zero,.L13
	mv	a1,a0
	mv	a0,s2
	j	.L21
.L26:
	call	__subsf3
	mv	a1,zero
	call	__divsf3
	j	.L1
.L12:
	lw	a1,.LC3
	mv	a0,s6
	call	__mulsf3
	lw	a1,.LC4
	mv	s1,a0
	mv	a0,s6
	call	__mulsf3
	mv	a1,s3
	call	__addsf3
	mv	a1,a0
	mv	a0,s4
.L23:
	call	__subsf3
	mv	a1,s2
	call	__subsf3
	mv	a1,a0
	mv	a0,s1
	j	.L21
.L10:
	mv	a0,s1
	call	__floatsisf
	lw	a1,.LC3
	mv	s4,a0
	call	__mulsf3
	lw	a1,.LC4
	mv	s1,a0
	mv	a0,s4
	call	__mulsf3
	mv	a1,a0
	mv	a0,s3
	call	__subsf3
	mv	a1,s2
	call	__subsf3
	mv	a1,a0
	mv	a0,s1
	j	.L22
.L20:
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	j	.L1
.L13:
	lw	a1,.LC3
	mv	a0,s6
	call	__mulsf3
	lw	a1,.LC4
	mv	s1,a0
	mv	a0,s6
	call	__mulsf3
	mv	a1,a0
	mv	a0,s3
	j	.L23
	.size	logf, .-logf
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC0:
	.word	-872415232
	.align	2
.LC1:
	.word	1275068416
	.align	2
.LC2:
	.word	1065353216
	.align	2
.LC3:
	.word	1060204928
	.align	2
.LC4:
	.word	924317649
	.align	2
.LC5:
	.word	1051372203
	.align	2
.LC6:
	.word	1056964608
	.align	2
.LC7:
	.word	1073741824
	.align	2
.LC8:
	.word	1048092198
	.align	2
.LC9:
	.word	1053609491
	.align	2
.LC10:
	.word	1049749998
	.align	2
.LC11:
	.word	1059760810
	.section	.sbss,"aw",@nobits
	.align	2
	.type	vzero, @object
	.size	vzero, 4
vzero:
	.zero	4
	.globl	__floatsisf
	.globl	__eqsf2
	.globl	__addsf3
	.globl	__mulsf3
	.globl	__subsf3
	.globl	__divsf3
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
