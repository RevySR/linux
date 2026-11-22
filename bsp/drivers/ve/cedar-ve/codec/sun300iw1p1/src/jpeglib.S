	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.align	1
	.type	jpeg_add_quant_table, @function
jpeg_add_quant_table:
	addi	sp,sp,-16
	sw	s0,12(sp)
	slli	a1,a1,8
	addi	s0,sp,16
	addi	a1,a1,1148
	li	a4,0
	li	a7,99
	li	t1,100
	li	t3,255
	.align	1
.L4:
	add	a5,a2,a4
	lbu	a5,0(a5)
	li	a6,1
	mul	a5,a5,a3
	addi	a5,a5,50
	ble	a5,a7,.L2
	div	a6,a5,t1
	ble	a6,t3,.L2
	li	a6,255
	.align	1
.L2:
	lea.h	a5,a1,a4
	add	a5,a0,a5
	addi	a4,a4,1
	sh	a6,0(a5)
	bnec	a4,64,.L4
	lw	s0,12(sp)
	addi	sp,sp,16
	jr	ra
	.size	jpeg_add_quant_table, .-jpeg_add_quant_table
	.align	1
	.type	emit_2bytes.constprop.0, @function
emit_2bytes.constprop.0:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	mv	s1,a0
	mv	a2,a1
	sw	a1,-20(s0)
	bfoz	a1,a0,15,8
	li	a0,0
	call	EntropyPutByte
	lw	a2,-20(s0)
	andi	a1,s1,0xff
	li	a0,0
	call	EntropyPutByte
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.size	emit_2bytes.constprop.0, .-emit_2bytes.constprop.0
	.align	1
	.type	emit_marker.constprop.0, @function
emit_marker.constprop.0:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	mv	s1,a0
	mv	a2,a1
	sw	a1,-20(s0)
	li	a0,0
	li	a1,255
	call	EntropyPutByte
	lw	a2,-20(s0)
	andi	a1,s1,0xff
	li	a0,0
	call	EntropyPutByte
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.size	emit_marker.constprop.0, .-emit_marker.constprop.0
	.align	1
	.globl	emit_dqt
	.type	emit_dqt, @function
emit_dqt:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	mv	s3,a1
	mv	a1,a2
	mv	s5,a0
	li	a0,219
	mv	s2,a2
	call	emit_marker.constprop.0
	mv	a1,s2
	li	a0,67
	call	emit_2bytes.constprop.0
	lui	s4,%hi(.LANCHOR0)
	andi	a1,s3,0xff
	mv	a2,s2
	li	a0,0
	li	s1,0
	addi	s4,s4,%lo(.LANCHOR0)
	slli	s3,s3,7
	call	EntropyPutByte
	.align	1
.L13:
	add	a5,s4,s1
	lbu	a5,0(a5)
	mv	a2,s2
	add	a5,s3,a5
	lea.h	a5,s5,a5
	lbu	a1,1148(a5)
	li	a0,0
	addi	s1,s1,1
	call	EntropyPutByte
	bnec	s1,64,.L13
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	addi	sp,sp,32
	jr	ra
	.size	emit_dqt, .-emit_dqt
	.align	1
	.globl	emit_sof
	.type	emit_sof, @function
emit_sof:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	sw	s2,16(sp)
	sw	s3,12(sp)
	mv	s2,a0
	lw	s3,976(a0)
	li	a0,192
	mv	s1,a1
	call	emit_marker.constprop.0
	mv	a1,s1
	li	a0,17
	call	emit_2bytes.constprop.0
	mv	a2,s1
	li	a1,8
	li	a0,0
	call	EntropyPutByte
	lw	a0,1064(s2)
	mv	a1,s1
	call	emit_2bytes.constprop.0
	lw	a0,1060(s2)
	mv	a1,s1
	call	emit_2bytes.constprop.0
	mv	a2,s1
	li	a1,3
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,1
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,33
	beqc	s3,3,.L21
	li	a1,17
	beqc	s3,2,.L21
	li	a1,34
	.align	1
.L21:
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,0
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,2
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,17
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,1
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,3
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,17
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,1
	li	a0,0
	call	EntropyPutByte
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
	.size	emit_sof, .-emit_sof
	.align	1
	.globl	emit_sos
	.type	emit_sos, @function
emit_sos:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	li	a0,218
	mv	s1,a1
	call	emit_marker.constprop.0
	mv	a1,s1
	li	a0,12
	call	emit_2bytes.constprop.0
	mv	a2,s1
	li	a1,3
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,1
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,0
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,2
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,17
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,3
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,17
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,0
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,63
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,0
	li	a0,0
	call	EntropyPutByte
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	emit_sos, .-emit_sos
	.align	1
	.globl	jpeg_set_quant_tbl
	.type	jpeg_set_quant_tbl, @function
jpeg_set_quant_tbl:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	sw	s1,20(sp)
	ble	a1,zero,.L32
	li	a5,100
	bgt	a1,a5,.L33
	li	a5,49
	bgt	a1,a5,.L26
	.align	1
.L25:
	li	a3,4096
	addi	a3,a3,904
	div	a3,a3,a1
	.align	1
.L27:
	lui	a2,%hi(.LANCHOR1)
	addi	s1,a2,%lo(.LANCHOR1)
	li	a1,0
	addi	a2,a2,%lo(.LANCHOR1)
	sw	a3,-24(s0)
	sw	a0,-20(s0)
	call	jpeg_add_quant_table
	lw	a0,-20(s0)
	lw	a3,-24(s0)
	addi	a2,s1,64
	li	a1,1
	call	jpeg_add_quant_table
	lw	a0,-20(s0)
	li	a1,65536
	addi	a2,a0,1148
	addi	a5,a0,1660
	addi	a6,a0,1916
	addi	a7,a1,-1
	.align	1
.L29:
	lhu	a3,0(a2)
	div	a4,a1,a3
	addi	a4,a4,1
	blt	a4,a1,.L28
	mv	a4,a7
	.align	1
.L28:
	srli	a3,a3,1
	sh	a4,0(a5)
	sh	a3,2(a5)
	addi	a5,a5,4
	addi	a2,a2,2
	bne	a5,a6,.L29
	addi	a0,a0,256
	li	a1,65536
	mv	a4,a0
	li	a2,0
	addi	a6,a1,-1
	.align	1
.L31:
	lhu	a3,1148(a0)
	div	a5,a1,a3
	addi	a5,a5,1
	blt	a5,a1,.L30
	mv	a5,a6
	.align	1
.L30:
	srli	a3,a3,1
	sh	a5,1660(a4)
	sh	a3,1662(a4)
	addi	a2,a2,1
	addi	a0,a0,2
	addi	a4,a4,4
	bnec	a2,64,.L31
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L32:
	li	a1,1
	j	.L25
	.align	1
.L33:
	li	a1,100
	.align	1
.L26:
	li	a5,100
	sub	a3,a5,a1
	slli	a3,a3,1
	j	.L27
	.size	jpeg_set_quant_tbl, .-jpeg_set_quant_tbl
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	jpeg_natural_order, @object
	.size	jpeg_natural_order, 64
jpeg_natural_order:
	.string	""
	.ascii	"\001\b\020\t\002\003\n\021\030 \031\022\013\004\005\f\023\032"
	.ascii	"!(0)\"\033\024\r\006\007\016\025\034#*1892+$\035\026\017\027"
	.ascii	"\036%,3:;4-&\037'.5<=6/7>?"
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	std_luminance_quant_tbl.1, @object
	.size	std_luminance_quant_tbl.1, 64
std_luminance_quant_tbl.1:
	.ascii	"\020\013\n\020\030(3=\f\f\016\023\032:<7\016\r\020\030(9E8\016"
	.ascii	"\021\026\0353WP>\022\026%8DmgM\030#7@Qhq\\1@NWgyxeH\\_bpdgc"
	.type	std_chrominance_quant_tbl.0, @object
	.size	std_chrominance_quant_tbl.0, 64
std_chrominance_quant_tbl.0:
	.ascii	"\021\022\030/cccc\022\025\032Bcccc\030\0328ccccc/Bcccccccccc"
	.ascii	"cccccccccccccccccccccccccccc"
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
