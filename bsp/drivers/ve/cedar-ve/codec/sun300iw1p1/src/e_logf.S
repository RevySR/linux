	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.globl	__divsf3
	.globl	__subsf3
	.globl	__mulsf3
	.globl	__addsf3
	.globl	__eqsf2
	.globl	__floatsisf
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
	.text
	.align	1
	.globl	logf
	.type	logf, @function
logf:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s8,8(sp)
	sw	s9,4(sp)
	li	a4,8388608
	mv	a1,a0
	mv	a5,a0
	bge	a0,a4,.L14
	slli	a3,a0,1
	bne	a3,zero,.L3
	lui	a5,%hi(vzero)
	lw	a1,%lo(vzero)(a5)
	lui	a5,%hi(.LC0)
	lw	a0,%lo(.LC0)(a5)
	.align	1
.L20:
	call	__divsf3
	.align	1
.L1:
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
	lw	s9,4(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L3:
	bge	a0,zero,.L5
	call	__subsf3
	mv	a1,zero
	j	.L20
	.align	1
.L5:
	lui	a5,%hi(.LC1)
	lw	a1,%lo(.LC1)(a5)
	li	s3,-25
	call	__mulsf3
	mv	a1,a0
	mv	a5,a0
	.align	1
.L2:
	li	a4,2139095040
	mv	a0,a1
	bge	a5,a4,.L24
	li	a0,8388608
	addi	s4,a0,-1
	and	s2,a5,s4
	srai	a4,a5,23
	li	a5,4915200
	addi	a5,a5,-1248
	add	a5,s2,a5
	and	a5,a5,a0
	li	a0,1065353216
	xor	a0,a5,a0
	addi	s3,s3,-127
	add	s3,a4,s3
	or	a0,a0,s2
	srai	a4,a5,23
	lui	a5,%hi(.LC2)
	add	s3,a4,s3
	lw	a1,%lo(.LC2)(a5)
	call	__subsf3
	li	a5,32768
	add	a5,s2,a5
	and	a5,a5,s4
	li	a4,49152
	mv	s1,a0
	bge	a5,a4,.L7
	mv	a1,zero
	call	__eqsf2
	bne	a0,zero,.L18
	mv	a0,zero
	beq	s3,zero,.L1
	mv	a0,s3
	call	__floatsisf
	lui	a5,%hi(.LC3)
	lw	a1,%lo(.LC3)(a5)
	mv	s2,a0
	call	__mulsf3
	lui	a5,%hi(.LC4)
	mv	s1,a0
	mv	a0,s2
	lw	a1,%lo(.LC4)(a5)
	call	__mulsf3
	mv	a1,a0
	mv	a0,s1
	.align	1
.L24:
	call	__addsf3
	j	.L1
	.align	1
.L14:
	li	s3,0
	j	.L2
	.align	1
.L18:
	lui	a5,%hi(.LC5)
	mv	a0,s1
	lw	a1,%lo(.LC5)(a5)
	call	__mulsf3
	lui	a5,%hi(.LC6)
	mv	a1,a0
	lw	a0,%lo(.LC6)(a5)
	call	__subsf3
	mv	a1,s1
	mv	s2,a0
	mv	a0,s1
	call	__mulsf3
	mv	a1,a0
	mv	a0,s2
	call	__mulsf3
	mv	s2,a0
	bne	s3,zero,.L10
	.align	1
.L26:
	mv	a1,s2
	j	.L25
	.align	1
.L10:
	mv	a0,s3
	call	__floatsisf
	lui	a5,%hi(.LC3)
	lw	a1,%lo(.LC3)(a5)
	mv	s4,a0
	call	__mulsf3
	lui	a5,%hi(.LC4)
	mv	s3,a0
	mv	a0,s4
	lw	a1,%lo(.LC4)(a5)
	.align	1
.L23:
	call	__mulsf3
	j	.L22
	.align	1
.L7:
	lui	a5,%hi(.LC7)
	lw	a1,%lo(.LC7)(a5)
	call	__addsf3
	mv	a1,a0
	mv	a0,s1
	call	__divsf3
	mv	s6,a0
	mv	a0,s3
	call	__floatsisf
	mv	a1,s6
	mv	s5,a0
	mv	a0,s6
	call	__mulsf3
	li	a5,-3186688
	addi	a5,a5,-976
	mv	a1,a0
	mv	s7,a0
	add	s4,s2,a5
	call	__mulsf3
	lui	a5,%hi(.LC8)
	mv	s8,a0
	lw	a1,%lo(.LC8)(a5)
	call	__mulsf3
	lui	a5,%hi(.LC9)
	lw	a1,%lo(.LC9)(a5)
	call	__addsf3
	mv	a1,s8
	call	__mulsf3
	lui	a5,%hi(.LC10)
	mv	s9,a0
	mv	a0,s8
	lw	a1,%lo(.LC10)(a5)
	call	__mulsf3
	lui	a5,%hi(.LC11)
	lw	a1,%lo(.LC11)(a5)
	call	__addsf3
	mv	a1,s7
	call	__mulsf3
	mv	a1,a0
	mv	a0,s9
	call	__addsf3
	li	a5,3522560
	addi	a5,a5,648
	sub	a5,a5,s2
	or	a5,a5,s4
	mv	s7,a0
	ble	a5,zero,.L11
	lui	a5,%hi(.LC6)
	mv	a0,s1
	lw	a1,%lo(.LC6)(a5)
	call	__mulsf3
	mv	a1,s1
	call	__mulsf3
	mv	a1,a0
	mv	s2,a0
	mv	a0,s7
	call	__addsf3
	mv	a1,s6
	call	__mulsf3
	mv	s4,a0
	bne	s3,zero,.L12
	mv	a1,a0
	mv	a0,s2
	call	__subsf3
	mv	a1,a0
	.align	1
.L25:
	mv	a0,s1
	.align	1
.L21:
	call	__subsf3
	j	.L1
	.align	1
.L12:
	lui	a5,%hi(.LC3)
	mv	a0,s5
	lw	a1,%lo(.LC3)(a5)
	call	__mulsf3
	lui	a5,%hi(.LC4)
	mv	s3,a0
	mv	a0,s5
	lw	a1,%lo(.LC4)(a5)
	call	__mulsf3
	mv	a1,s4
	call	__addsf3
	.align	1
.L22:
	mv	a1,a0
	mv	a0,s2
	call	__subsf3
	mv	a1,s1
	call	__subsf3
	mv	a1,a0
	mv	a0,s3
	j	.L21
	.align	1
.L11:
	mv	a1,a0
	mv	a0,s1
	call	__subsf3
	mv	a1,s6
	call	__mulsf3
	mv	s2,a0
	beq	s3,zero,.L26
	lui	a5,%hi(.LC3)
	mv	a0,s5
	lw	a1,%lo(.LC3)(a5)
	call	__mulsf3
	lui	a5,%hi(.LC4)
	mv	s3,a0
	lw	a1,%lo(.LC4)(a5)
	mv	a0,s5
	j	.L23
	.size	logf, .-logf
	.section	.sbss,"aw",@nobits
	.align	2
	.type	vzero, @object
	.size	vzero, 4
vzero:
	.zero	4
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
