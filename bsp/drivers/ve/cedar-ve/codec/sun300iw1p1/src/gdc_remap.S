	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.align	1
	.globl	InterpLUT
	.type	InterpLUT, @function
InterpLUT:
	addi	sp,sp,-32
	sw	s0,28(sp)
	sw	s1,24(sp)
	sw	s2,20(sp)
	sw	s3,16(sp)
	addi	s0,sp,32
	sw	a2,-20(s0)
	lhu	a3,34(a1)
	srli	a5,a2,20
	mul	a5,a5,a3
	bfoz	t3,a2,15,0
	srli	a6,a2,16
	bfoz	a2,a2,15,4
	add	a2,a5,a2
	lw	a7,40(a1)
	add	a3,a3,a2
	lea.w	t1,a7,a2
	lea.w	a3,a7,a3
	lw	a5,0(t1)
	lw	a7,0(a3)
	lw	t1,4(t1)
	lw	a2,4(a3)
	srli	s2,a7,20
	srli	s3,t1,20
	srli	a4,a5,16
	srli	t6,t1,16
	srli	t5,a7,16
	srli	t4,a2,16
	srli	s1,a5,20
	srli	t2,a2,20
	mv	a3,s2
	blt	s3,s2,.L2
	mv	a3,s3
	.align	1
.L2:
	bfos	t0,a3,15,0
	bge	t0,s1,.L3
	mv	a3,s1
	.align	1
.L3:
	bfos	t0,a3,15,0
	bge	t0,t2,.L4
	mv	a3,t2
	.align	1
.L4:
	mv	t0,s3
	ble	s3,s2,.L5
	mv	t0,s2
	.align	1
.L5:
	bfos	s2,t0,15,0
	ble	s2,s1,.L6
	mv	t0,s1
	.align	1
.L6:
	bfos	s1,t0,15,0
	ble	s1,t2,.L7
	mv	t0,t2
	.align	1
.L7:
	lbu	a1,28(a1)
	sub	a3,a3,t0
	bfoz	a3,a3,15,0
	li	s3,120
	beq	a1,zero,.L8
	li	s3,59
	.align	1
.L8:
	bleu	a3,s3,.L9
	.align	1
.L11:
	sh	zero,0(a0)
	sh	zero,2(a0)
	.align	1
.L1:
	lw	s0,28(sp)
	lw	s1,24(sp)
	lw	s2,20(sp)
	lw	s3,16(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L9:
	bfoz	s2,t1,15,4
	bfoz	s1,a7,15,4
	bfoz	t2,a5,15,4
	bfoz	t0,a2,15,4
	mv	a3,s2
	bge	s2,s1,.L12
	mv	a3,s1
	.align	1
.L12:
	bfos	a1,a3,15,0
	bge	a1,t2,.L13
	mv	a3,t2
	.align	1
.L13:
	bfos	a1,a3,15,0
	bge	a1,t0,.L14
	mv	a3,t0
	.align	1
.L14:
	mv	a1,s2
	ble	s2,s1,.L15
	mv	a1,s1
	.align	1
.L15:
	bfos	s1,a1,15,0
	ble	s1,t2,.L16
	mv	a1,t2
	.align	1
.L16:
	bfos	t2,a1,15,0
	ble	t2,t0,.L17
	mv	a1,t0
	.align	1
.L17:
	sub	a3,a3,a1
	bfoz	a3,a3,15,0
	bgtu	a3,s3,.L11
	andi	a6,a6,15
	andi	t3,t3,15
	mul	t0,t3,a6
	srai	a1,t0,4
	srli	t0,t0,4
	sub	t3,t3,t0
	andi	a3,t3,0xff
	li	t3,16
	sub	t3,t3,a6
	sub	t3,t3,a3
	andi	t3,t3,0xff
	mul	a4,a4,t3
	sub	a6,a6,t0
	mul	t6,t6,a3
	andi	a6,a6,0xff
	mul	t5,t5,a6
	mul	t4,t4,a1
	addi	a4,a4,8
	add	a4,a4,t6
	add	a4,a4,t5
	add	a4,a4,t4
	li	t5,65536
	srli	a4,a4,4
	addi	t4,t5,-1
	bltu	a4,t5,.L18
	mv	a4,t4
	.align	1
.L18:
	and	a5,a5,t4
	mul	a5,a5,t3
	and	t1,t1,t4
	mul	a3,t1,a3
	and	a7,a7,t4
	mul	a7,a7,a6
	and	a2,a2,t4
	mul	a2,a2,a1
	addi	a5,a5,8
	add	a5,a5,a3
	add	a5,a5,a7
	add	a5,a5,a2
	sh	a4,0(a0)
	srli	a5,a5,4
	li	a4,65536
	bltu	a5,a4,.L19
	mv	a5,t4
	.align	1
.L19:
	sh	a5,2(a0)
	j	.L1
	.size	InterpLUT, .-InterpLUT
	.align	1
	.globl	InitBlockInfo
	.type	InitBlockInfo, @function
InitBlockInfo:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	a5,20(a2)
	li	a3,16
	sw	a5,96(a0)
	lhu	a4,4(a1)
	addi	a4,a4,-5
	div	a4,a4,a3
	addi	a4,a4,1
	sh	a4,0(a0)
	lhu	a5,6(a1)
	addi	a5,a5,-5
	div	a5,a5,a3
	addi	a5,a5,1
	sh	a5,2(a0)
	lhu	a5,4(a1)
	addi	a4,a5,-20
	andi	a3,a4,15
	li	a5,16
	beq	a3,zero,.L25
	rem	a5,a4,a5
	bfoz	a5,a5,15,0
	.align	1
.L25:
	sh	a5,16(a0)
	lhu	a5,6(a1)
	addi	a4,a5,-20
	andi	a3,a4,15
	li	a5,16
	beq	a3,zero,.L26
	rem	a5,a4,a5
	bfoz	a5,a5,15,0
	.align	1
.L26:
	sh	a5,18(a0)
	li	a5,268369920
	sw	a5,88(a0)
	lbu	a5,28(a2)
	lw	s0,12(sp)
	sb	a5,20(a0)
	sh	zero,22(a0)
	sh	zero,24(a0)
	sw	zero,92(a0)
	addi	sp,sp,16
	jr	ra
	.size	InitBlockInfo, .-InitBlockInfo
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
