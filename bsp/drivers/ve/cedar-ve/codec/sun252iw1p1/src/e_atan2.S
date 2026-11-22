	.option nopic
	.text
	.align	1
	.globl	atan2
	.type	atan2, @function
atan2:
	neg	a5,a2
	li	a4,-2147483648
	addi	sp,sp,-128
	or	a5,a5,a2
	addi	a4,a4,-1
	sw	s0,120(sp)
	sw	s1,116(sp)
	sw	s2,112(sp)
	sw	ra,124(sp)
	addi	s0,sp,128
	srli	a5,a5,31
	and	a7,a4,a3
	or	a5,a5,a7
	li	a6,2146435072
	mv	s2,a0
	mv	s1,a1
	bgtu	a5,a6,.L2
	neg	a5,a0
	or	a5,a5,a0
	and	a4,a4,a1
	srli	a5,a5,31
	or	a5,a5,a4
	bgtu	a5,a6,.L2
	li	a5,1072693248
	mv	t5,a1
	beq	a3,a5,.L43
	sw	s3,108(sp)
	srai	s3,a3,30
	andi	s3,s3,2
	srli	a1,a1,31
	or	a5,a4,a0
	or	s3,s3,a1
	bne	a5,zero,.L8
	li	a5,2
	beq	s3,a5,.L18
	li	a5,3
	bne	s3,a5,.L44
.L19:
	lla	a5,tiny
	lw	a2,0(a5)
	lw	a3,4(a5)
	lla	a5,.LC2
	lw	a0,0(a5)
	lw	a1,4(a5)
	call	__subdf3
	lw	s3,108(sp)
	j	.L1
.L2:
	mv	a1,a2
	addi	a0,s0,-48
	mv	a2,a3
	sw	s3,108(sp)
	sw	s4,104(sp)
	call	__extenddftf2
	lw	a2,-48(s0)
	lw	a4,-40(s0)
	lw	a5,-36(s0)
	lw	a3,-44(s0)
	sw	a2,-80(s0)
	addi	a1,s0,-80
	addi	a2,s0,-96
	addi	a0,s0,-64
	sw	a4,-72(s0)
	sw	a5,-68(s0)
	sw	a3,-76(s0)
	sw	zero,-96(s0)
	sw	zero,-92(s0)
	sw	zero,-88(s0)
	sw	zero,-84(s0)
	call	__addtf3
	li	a3,0
	mv	a0,s2
	mv	a1,s1
	li	a2,0
	call	__adddf3
	mv	a2,a1
	mv	a1,a0
	addi	a0,s0,-80
	lw	s4,-64(s0)
	lw	s3,-60(s0)
	lw	s2,-56(s0)
	lw	s1,-52(s0)
	call	__extenddftf2
	lw	a2,-80(s0)
	lw	a3,-76(s0)
	lw	a4,-72(s0)
	lw	a5,-68(s0)
	addi	a0,s0,-96
	sw	a2,-128(s0)
	addi	a1,s0,-112
	addi	a2,s0,-128
	sw	s4,-112(s0)
	sw	s3,-108(s0)
	sw	a3,-124(s0)
	sw	a4,-120(s0)
	sw	a5,-116(s0)
	sw	s2,-104(s0)
	sw	s1,-100(s0)
	call	__addtf3
	lw	a2,-96(s0)
	lw	a3,-92(s0)
	lw	a4,-88(s0)
	lw	a5,-84(s0)
	addi	a0,s0,-112
	sw	a2,-112(s0)
	sw	a3,-108(s0)
	sw	a4,-104(s0)
	sw	a5,-100(s0)
	call	__trunctfdf2
	lw	s3,108(sp)
	lw	s4,104(sp)
.L1:
	lw	ra,124(sp)
	lw	s0,120(sp)
	lw	s1,116(sp)
	lw	s2,112(sp)
	addi	sp,sp,128
	jr	ra
.L8:
	or	a5,a7,a2
	beq	a5,zero,.L45
	bne	a7,a6,.L13
	li	a5,2
	beq	a4,a7,.L46
	beq	s3,a5,.L18
	li	a5,3
	beq	s3,a5,.L19
	li	a5,1
	beq	s3,a5,.L31
	lw	s3,108(sp)
	li	a0,0
	li	a1,0
	j	.L1
.L43:
	beq	a2,zero,.L47
	or	a5,a4,a0
	beq	a5,zero,.L1
	sw	s3,108(sp)
	srli	s3,a1,31
	beq	a4,a6,.L20
	sub	a4,a4,a3
	srai	a4,a4,20
	li	a5,60
	bgt	a4,a5,.L21
.L22:
	mv	a0,s2
	mv	a1,s1
	call	__divdf3
	slli	a5,a1,1
	srli	a5,a5,1
	mv	a1,a5
	call	atan
.L27:
	li	a5,1
	beq	s3,a5,.L26
	li	a5,2
	bne	s3,a5,.L48
	lla	a5,pi_lo
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__subdf3
	lla	a5,.LC1
	mv	a2,a0
	mv	a3,a1
	lw	a0,0(a5)
	lw	a1,4(a5)
	call	__subdf3
	lw	s3,108(sp)
	j	.L1
.L18:
	lla	a5,tiny
	lw	a0,0(a5)
	lw	a1,4(a5)
	lla	a5,.LC1
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	lw	s3,108(sp)
	j	.L1
.L45:
	lla	a5,tiny
	blt	s1,zero,.L41
.L24:
	lw	a0,0(a5)
	lw	a1,4(a5)
	lla	a5,.LC4
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	lw	s3,108(sp)
	j	.L1
.L47:
	call	atan
	j	.L1
.L13:
	beq	a4,a6,.L20
	sub	a4,a4,a7
	srai	a4,a4,20
	li	a5,60
	bgt	a4,a5,.L21
	bge	a3,zero,.L22
	li	a5,-60
	bge	a4,a5,.L22
	li	a0,0
	li	a1,0
	j	.L27
.L20:
	lla	a5,tiny
	bge	t5,zero,.L24
.L41:
	lw	a2,0(a5)
	lw	a3,4(a5)
	lla	a5,.LC3
	lw	a0,0(a5)
	lw	a1,4(a5)
	call	__subdf3
	lw	s3,108(sp)
	j	.L1
.L21:
	lla	a5,pi_lo
	lw	a0,0(a5)
	lw	a1,4(a5)
	lla	a5,.LC9
	lw	a2,0(a5)
	lw	a3,4(a5)
	andi	s3,s3,1
	call	__muldf3
	lla	a5,.LC4
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	bne	s3,zero,.L26
.L39:
	lw	s3,108(sp)
	j	.L1
.L26:
	li	a5,-2147483648
	lw	s3,108(sp)
	xor	a1,a1,a5
	j	.L1
.L48:
	beq	s3,zero,.L39
	lla	a5,pi_lo
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__subdf3
	lla	a5,.LC1
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__subdf3
	lw	s3,108(sp)
	j	.L1
.L44:
	lw	s3,108(sp)
	mv	a1,s1
	j	.L1
.L46:
	beq	s3,a5,.L15
	li	a5,3
	beq	s3,a5,.L16
	li	a5,1
	beq	s3,a5,.L17
	lla	a5,tiny
	lw	a0,0(a5)
	lw	a1,4(a5)
	lla	a5,.LC5
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	lw	s3,108(sp)
	j	.L1
.L31:
	lla	a5,.LC0
	lw	a0,0(a5)
	lw	a1,4(a5)
	lw	s3,108(sp)
	j	.L1
.L17:
	lla	a5,tiny
	lw	a2,0(a5)
	lw	a3,4(a5)
	lla	a5,.LC6
	lw	a0,0(a5)
	lw	a1,4(a5)
	call	__subdf3
	lw	s3,108(sp)
	j	.L1
.L16:
	lla	a5,tiny
	lw	a2,0(a5)
	lw	a3,4(a5)
	lla	a5,.LC8
	lw	a0,0(a5)
	lw	a1,4(a5)
	call	__subdf3
	lw	s3,108(sp)
	j	.L1
.L15:
	lla	a5,tiny
	lw	a0,0(a5)
	lw	a1,4(a5)
	lla	a5,.LC7
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	lw	s3,108(sp)
	j	.L1
	.size	atan2, .-atan2
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC0:
	.word	0
	.word	-2147483648
	.align	3
.LC1:
	.word	1413754136
	.word	1074340347
	.align	3
.LC2:
	.word	1413754136
	.word	-1073143301
	.align	3
.LC3:
	.word	1413754136
	.word	-1074191877
	.align	3
.LC4:
	.word	1413754136
	.word	1073291771
	.align	3
.LC5:
	.word	1413754136
	.word	1072243195
	.align	3
.LC6:
	.word	1413754136
	.word	-1075240453
	.align	3
.LC7:
	.word	2134057426
	.word	1073928572
	.align	3
.LC8:
	.word	2134057426
	.word	-1073555076
	.align	3
.LC9:
	.word	0
	.word	1071644672
	.section	.sdata,"aw"
	.align	3
	.type	pi_lo, @object
	.size	pi_lo, 8
pi_lo:
	.word	856972295
	.word	1017226790
	.type	tiny, @object
	.size	tiny, 8
tiny:
	.word	-1023872167
	.word	27618847
	.globl	__divdf3
	.globl	__muldf3
	.globl	__subdf3
	.globl	__trunctfdf2
	.globl	__adddf3
	.globl	__addtf3
	.globl	__extenddftf2
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
