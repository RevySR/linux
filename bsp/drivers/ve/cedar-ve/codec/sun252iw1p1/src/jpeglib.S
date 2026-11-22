	.option nopic
	.text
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
	mv	s4,a0
	li	a1,255
	li	a0,0
	mv	s2,a2
	call	EntropyPutByte
	mv	a2,s2
	li	a1,219
	li	a0,0
	call	EntropyPutByte
	mv	a2,s2
	li	a1,0
	li	a0,0
	call	EntropyPutByte
	mv	a2,s2
	li	a1,67
	li	a0,0
	call	EntropyPutByte
	andi	a1,s3,0xff
	mv	a2,s2
	li	a0,0
	call	EntropyPutByte
	slli	s3,s3,7
	lla	s1,.LANCHOR0+1
	lla	s5,.LANCHOR0+64
	li	a5,0
	j	.L3
.L6:
	lbu	a5,0(s1)
	addi	s1,s1,1
.L3:
	add	a5,s3,a5
	slli	a5,a5,1
	add	a5,s4,a5
	lbu	a1,1192(a5)
	mv	a2,s2
	li	a0,0
	call	EntropyPutByte
	bne	s1,s5,.L6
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
	mv	s1,a1
	sw	s2,16(sp)
	sw	s3,12(sp)
	mv	s2,a0
	sw	s4,8(sp)
	mv	a2,a1
	li	a0,0
	li	a1,255
	lw	s4,900(s2)
	call	EntropyPutByte
	mv	a2,s1
	li	a1,192
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,0
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,17
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,8
	li	a0,0
	call	EntropyPutByte
	lw	s3,1012(s2)
	mv	a2,s1
	li	a0,0
	srai	a1,s3,8
	andi	a1,a1,0xff
	call	EntropyPutByte
	mv	a2,s1
	andi	a1,s3,0xff
	li	a0,0
	call	EntropyPutByte
	lw	s2,1008(s2)
	mv	a2,s1
	li	a0,0
	srai	a1,s2,8
	andi	a1,a1,0xff
	call	EntropyPutByte
	mv	a2,s1
	andi	a1,s2,0xff
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,3
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,1
	li	a0,0
	call	EntropyPutByte
	li	a5,3
	beq	s4,a5,.L12
	li	a5,2
	mv	a2,s1
	beq	s4,a5,.L13
	li	a1,34
	li	a0,0
	call	EntropyPutByte
.L9:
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
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L13:
	li	a1,17
	li	a0,0
	call	EntropyPutByte
	j	.L9
.L12:
	mv	a2,s1
	li	a1,33
	li	a0,0
	call	EntropyPutByte
	j	.L9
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
	mv	s1,a1
	mv	a2,a1
	li	a0,0
	li	a1,255
	call	EntropyPutByte
	mv	a2,s1
	li	a1,218
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,0
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,12
	li	a0,0
	call	EntropyPutByte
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
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	ble	a1,zero,.L29
	li	a5,100
	li	a7,0
	ble	a1,a5,.L40
.L20:
	addi	a6,a0,1192
	li	t3,24576
	li	t4,1374388224
	mv	a3,a6
	addi	t3,t3,1023
	addi	t4,t4,1311
	lla	a4,.LANCHOR1
	lla	t1,.LANCHOR1+64
	li	a1,99
.L22:
	lbu	a5,0(a4)
	li	a2,1
	addi	a4,a4,1
	mul	a5,a5,a7
	addi	a5,a5,50
	ble	a5,a1,.L21
	li	a2,255
	bgt	a5,t3,.L21
	mulhu	a5,a5,t4
	srli	a5,a5,5
	slli	a2,a5,16
	srli	a2,a2,16
.L21:
	sh	a2,0(a3)
	addi	a3,a3,2
	bne	a4,t1,.L22
	addi	a1,a0,1448
	li	t4,24576
	li	t5,1374388224
	mv	a3,a1
	addi	t4,t4,1023
	addi	t5,t5,1311
	lla	a4,.LANCHOR1+64
	lla	t3,.LANCHOR1+128
	li	t1,99
.L24:
	lbu	a5,0(a4)
	li	a2,1
	addi	a4,a4,1
	mul	a5,a5,a7
	addi	a5,a5,50
	ble	a5,t1,.L23
	li	a2,255
	bgt	a5,t4,.L23
	mulhu	a5,a5,t5
	srli	a5,a5,5
	slli	a2,a5,16
	srli	a2,a2,16
.L23:
	sh	a2,0(a3)
	addi	a3,a3,2
	bne	t3,a4,.L24
	li	a7,65536
	addi	t1,a7,-1
	addi	a3,a0,1704
	addi	a5,a0,1960
.L26:
	lhu	a2,0(a6)
	addi	a6,a6,2
	div	a4,a7,a2
	srli	a2,a2,1
	addi	a4,a4,1
	blt	a4,a7,.L25
	mv	a4,t1
.L25:
	sh	a4,0(a3)
	sh	a2,2(a3)
	addi	a3,a3,4
	bne	a5,a3,.L26
	li	a4,4096
	addi	a4,a4,-1880
	li	a2,65536
	add	a0,a0,a4
	addi	a6,a2,-1
.L28:
	lhu	a3,0(a1)
	addi	a1,a1,2
	div	a4,a2,a3
	srli	a3,a3,1
	addi	a4,a4,1
	blt	a4,a2,.L27
	mv	a4,a6
.L27:
	sh	a4,0(a5)
	sh	a3,2(a5)
	addi	a5,a5,4
	bne	a0,a5,.L28
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L40:
	li	a4,49
	ble	a1,a4,.L19
	sub	a5,a5,a1
	slli	a7,a5,1
	j	.L20
.L29:
	li	a7,4096
	addi	a7,a7,904
	j	.L20
.L19:
	li	a7,4096
	addi	a7,a7,904
	div	a7,a7,a1
	j	.L20
	.size	jpeg_set_quant_tbl, .-jpeg_set_quant_tbl
	.align	1
	.globl	emit_dri
	.type	emit_dri, @function
emit_dri:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	sw	s2,0(sp)
	li	a0,0
	mv	s2,a1
	li	a1,255
	mv	s1,a2
	call	EntropyPutByte
	mv	a2,s1
	li	a1,221
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,0
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,4
	li	a0,0
	call	EntropyPutByte
	srai	a1,s2,8
	mv	a2,s1
	andi	a1,a1,0xff
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	andi	a1,s2,0xff
	li	a0,0
	call	EntropyPutByte
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.size	emit_dri, .-emit_dri
	.align	1
	.globl	emit_rst
	.type	emit_rst, @function
emit_rst:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	mv	s1,a1
	li	a0,0
	li	a1,255
	mv	s2,a2
	call	EntropyPutByte
	andi	a1,s1,7
	addi	a1,a1,208
	mv	a2,s2
	andi	a1,a1,0xff
	li	a0,0
	call	EntropyPutByte
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.size	emit_rst, .-emit_rst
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
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
