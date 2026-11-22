	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.align	1
	.globl	ComputeLcm
	.type	ComputeLcm, @function
ComputeLcm:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	mv	a5,a1
	mv	a4,a0
	.align	1
.L2:
	bne	a5,zero,.L3
	mul	a0,a0,a1
	lw	s0,12(sp)
	divu	a0,a0,a4
	addi	sp,sp,16
	jr	ra
	.align	1
.L3:
	remu	a3,a4,a5
	mv	a4,a5
	mv	a5,a3
	j	.L2
	.size	ComputeLcm, .-ComputeLcm
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cedarc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC2:
	.string	"info_buffer_size = %d, frm_w_align = %d, seg_w = %d, frm_h_align = %d, seg_h = %d"
	.align	2
.LC3:
	.string	"\n"
	.align	2
.LC4:
	.string	"buffer_size = %d, bs_buffer_size = %d, info_buffer_size = %d"
	.align	2
.LC5:
	.string	"in: w&h = %d,%d, lbcMode = %d"
	.align	2
.LC6:
	.string	"out: bufSize = %d, seg_bits = 0x%x, segline_bits = 0x%x, is_lossy = %d, seg_rc_en = %d"
	.align	2
.LC7:
	.string	"out: frame_info_bits = %d, frame_sse_info_bits = %d, buffer_size = %d, info_buffer_size = %d"
	.align	2
.LC8:
	.string	"out: segline_info_bits = %d, seg_num_in_frm_hgt = %d, segline_sseInfo_bits = %d"
	.align	2
.LC9:
	.string	"data_gap: %d, info_gap: %d, segline_tar_byte: %d"
	.text
	.align	1
	.globl	ComputeLbcParameter
	.type	ComputeLbcParameter, @function
ComputeLbcParameter:
	lw	a4,0(a0)
	beq	a4,zero,.L78
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	ra,92(sp)
	addi	s0,sp,96
	sw	s1,84(sp)
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s4,72(sp)
	sw	s5,68(sp)
	sw	s6,64(sp)
	sw	s7,60(sp)
	sw	s8,56(sp)
	sw	s9,52(sp)
	sw	s10,48(sp)
	sw	s11,44(sp)
	lw	s4,4(a0)
	addi	s4,s4,15
	andi	a3,s4,-16
	sw	a3,-76(s0)
	srli	s4,s4,4
	beqc	a4,5,.L42
	beqc	a4,1,.L43
	beqc	a4,2,.L44
	beqc	a4,3,.L45
	bnec	a4,4,.L74
	li	s1,1792
	mul	s1,s4,s1
	li	s11,0
	li	s10,1792
	.align	1
.L12:
	lw	a5,12(a0)
	slli	s4,s4,4
	beq	a5,zero,.L13
	addi	s4,s4,127
	andi	s4,s4,-128
	sw	s4,-72(s0)
	.align	1
.L14:
	lw	s5,8(a0)
	mv	s8,a1
	addi	s5,s5,15
	andi	s5,s5,-16
	addi	s7,s5,11
	lw	a1,-72(s0)
	srli	s7,s7,3
	mul	a3,s7,s4
	mv	s3,a2
	addi	s5,s5,8
	mul	a2,s7,a1
	mul	s9,s1,s5
	sw	a0,-84(s0)
	sw	a2,-80(s0)
	sw	a3,-68(s0)
	srli	s9,s9,3
	beq	s3,zero,.L15
	li	s2,0
	beqc	s5,8,.L16
	add	s2,a2,a3
	lw	a3,-72(s0)
	addi	s2,s2,511
	add	s6,s4,a3
	addi	s6,s6,511
	andi	s6,s6,-512
	andi	s2,s2,-512
	li	a1,8192
	mv	a0,s6
	call	ComputeLcm
	remu	a5,s2,a0
	sw	a0,60(s8)
	beq	a5,zero,.L17
	divu	s2,s2,a0
	addi	s2,s2,1
	mul	s2,a0,s2
	.align	1
.L17:
	divu	a4,s2,s6
	sub	a4,a4,s7
	addi	a5,a4,-1
	bbs	a4,0,.L18
	addi	a5,a4,-2
	.align	1
.L18:
	li	a4,18
	ble	a5,a4,.L19
	mul	a5,a5,s6
	sw	a5,52(s8)
	.align	1
.L20:
	lw	a5,52(s8)
	srli	s2,s2,3
	srli	a5,a5,3
	sw	a5,52(s8)
	.align	1
.L16:
	lui	s6,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s6)
	li	a5,2
	bgtu	a4,a5,.L23
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	li	a4,177
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	lw	a2,-76(s0)
	lui	a0,%hi(.LC2)
	addi	a0,a0,%lo(.LC2)
	li	a5,8
	mv	a4,s5
	li	a3,16
	mv	a1,s2
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC3)
	addi	a0,a0,%lo(.LC3)
	call	printk
	.align	1
.L23:
	beq	s3,zero,.L24
	li	s3,0
	beqc	s5,8,.L25
	li	a1,8192
	mv	a0,s1
	call	ComputeLcm
	remu	a5,s9,a0
	sw	a0,56(s8)
	mv	s3,s9
	beq	a5,zero,.L26
	divu	s3,s9,a0
	addi	s3,s3,1
	mul	s3,s3,a0
	.align	1
.L26:
	divu	a5,s3,s1
	sub	a5,a5,s7
	addi	a4,a5,-1
	bbs	a5,0,.L27
	addi	a4,a5,-2
	.align	1
.L27:
	li	a5,18
	ble	a4,a5,.L28
	mul	a4,a4,s1
	sw	a4,48(s8)
	.align	1
.L29:
	lw	a5,48(s8)
	srli	s3,s3,3
	srli	a5,a5,3
	sw	a5,48(s8)
	.align	1
.L25:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s6)
	li	a5,2
	bgtu	a4,a5,.L32
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	li	a4,209
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	mv	a3,s2
	mv	a2,s9
	mv	a1,s3
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC3)
	addi	a0,a0,%lo(.LC3)
	call	printk
	.align	1
.L32:
	li	a5,1
	sw	s2,0(s8)
	sw	a5,20(s8)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s6)
	li	a3,2
	sw	s3,4(s8)
	sw	s10,8(s8)
	sw	s1,12(s8)
	sw	s11,16(s8)
	bgtu	a5,a3,.L60
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a2,a5,%lo(CDC_LOG_LEVEL_NAME)
	sw	a2,-68(s0)
	lw	a1,-68(s0)
	lui	s11,%hi(.LANCHOR0)
	lw	a1,8(a1)
	lui	s10,%hi(.LC0)
	lui	s9,%hi(.LC1)
	li	a4,219
	addi	a3,s11,%lo(.LANCHOR0)
	addi	a2,s10,%lo(.LC0)
	addi	a0,s9,%lo(.LC1)
	call	printk
	lw	a3,-84(s0)
	lw	a1,-76(s0)
	lw	a3,0(a3)
	lui	a0,%hi(.LC5)
	mv	a2,s5
	addi	a0,a0,%lo(.LC5)
	call	PRINTK_FLOAT
	lui	s5,%hi(.LC3)
	addi	a0,s5,%lo(.LC3)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s6)
	li	a2,2
	bgtu	a5,a2,.L60
	lw	a1,-68(s0)
	li	a4,221
	lw	a1,8(a1)
	addi	a3,s11,%lo(.LANCHOR0)
	addi	a2,s10,%lo(.LC0)
	addi	a0,s9,%lo(.LC1)
	call	printk
	lw	a5,20(s8)
	lw	a3,12(s8)
	lw	a4,16(s8)
	lw	a2,8(s8)
	lw	a1,4(s8)
	lui	a0,%hi(.LC6)
	addi	a0,a0,%lo(.LC6)
	call	PRINTK_FLOAT
	addi	a0,s5,%lo(.LC3)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s6)
	li	a3,2
	bgtu	a5,a3,.L60
	lw	a1,-68(s0)
	li	a4,224
	lw	a1,8(a1)
	addi	a3,s11,%lo(.LANCHOR0)
	addi	a2,s10,%lo(.LC0)
	addi	a0,s9,%lo(.LC1)
	call	printk
	mul	a2,s7,s4
	lw	a1,-80(s0)
	lui	a0,%hi(.LC7)
	mv	a4,s2
	mv	a3,s3
	addi	a0,a0,%lo(.LC7)
	call	PRINTK_FLOAT
	addi	a0,s5,%lo(.LC3)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s6)
	li	a2,2
	bgtu	a5,a2,.L60
	lw	a1,-68(s0)
	li	a4,227
	lw	a1,8(a1)
	addi	a3,s11,%lo(.LANCHOR0)
	addi	a2,s10,%lo(.LC0)
	addi	a0,s9,%lo(.LC1)
	call	printk
	lw	a1,-72(s0)
	lui	a0,%hi(.LC8)
	mv	a3,s4
	mv	a2,s7
	addi	a0,a0,%lo(.LC8)
	call	PRINTK_FLOAT
	addi	a0,s5,%lo(.LC3)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s6)
	li	a3,2
	bgtu	a5,a3,.L60
	lw	a1,-68(s0)
	li	a4,230
	lw	a1,8(a1)
	addi	a3,s11,%lo(.LANCHOR0)
	addi	a2,s10,%lo(.LC0)
	addi	a0,s9,%lo(.LC1)
	call	printk
	lw	a2,52(s8)
	lw	a1,48(s8)
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	srli	a3,s1,3
	call	PRINTK_FLOAT
	addi	a0,s5,%lo(.LC3)
	call	printk
	.align	1
.L60:
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	lw	s5,68(sp)
	lw	s6,64(sp)
	lw	s7,60(sp)
	lw	s8,56(sp)
	lw	s9,52(sp)
	lw	s10,48(sp)
	lw	s11,44(sp)
	li	a0,0
	addi	sp,sp,96
	jr	ra
	.align	1
.L47:
	li	a5,602
	j	.L11
	.align	1
.L48:
	li	a5,569
	j	.L11
	.align	1
.L54:
	li	a5,788
	j	.L11
	.align	1
.L55:
	li	a5,731
	j	.L11
	.align	1
.L13:
	addi	s8,s4,255
	andi	a3,s8,-256
	sw	a3,-72(s0)
	j	.L14
	.align	1
.L19:
	mul	s6,s6,a4
	remu	a5,s6,a0
	bne	a5,zero,.L21
	.align	1
.L81:
	sw	s6,52(s8)
	lw	a5,52(s8)
	add	s2,s2,a5
	j	.L20
	.align	1
.L21:
	divu	s6,s6,a0
	addi	s6,s6,1
	mul	s6,s6,a0
	j	.L81
	.align	1
.L15:
	mul	a1,s7,s4
	lw	a2,-80(s0)
	add	s2,a2,a1
	addi	s2,s2,7
	srli	s2,s2,3
	addi	s2,s2,1087
	andi	s2,s2,-1024
	j	.L16
	.align	1
.L28:
	mul	a5,s1,a5
	remu	a4,a5,a0
	bne	a4,zero,.L30
	.align	1
.L82:
	sw	a5,48(s8)
	lw	a5,48(s8)
	add	s3,s3,a5
	j	.L29
	.align	1
.L30:
	divu	a5,a5,a0
	addi	a5,a5,1
	mul	a5,a5,a0
	j	.L82
	.align	1
.L24:
	srli	s3,s9,3
	addi	s3,s3,1087
	andi	s3,s3,-1024
	j	.L25
	.align	1
.L74:
	li	a5,931
	beqc	a4,6,.L11
	li	a5,683
	bnec	a4,7,.L75
	li	a5,853
	j	.L11
	.align	1
.L42:
	li	a5,1024
	.align	1
.L76:
	beqc	a4,11,.L47
	beqc	a4,12,.L48
	bnec	a4,13,.L11
	li	a5,540
	.align	1
.L11:
	lw	s1,-76(s0)
	li	s10,4096
	mul	s1,s1,a5
	addi	s10,s10,-1024
	mul	s10,a5,s10
	li	a5,192
	mul	s1,s1,a5
	srli	s10,s10,19
	slli	s10,s10,8
	srli	s1,s1,11
	addi	s1,s1,255
	andi	s1,s1,-256
	li	s11,1
	j	.L12
	.align	1
.L43:
	li	a5,683
	j	.L76
	.align	1
.L44:
	li	a5,512
	j	.L76
	.align	1
.L45:
	li	a5,410
	j	.L76
	.align	1
.L75:
	beqc	a4,8,.L54
	beqc	a4,9,.L55
	bnec	a4,10,.L76
	li	a5,640
	j	.L11
	.align	1
.L78:
	li	a0,0
	ret
	.size	ComputeLbcParameter, .-ComputeLbcParameter
	.section	.rodata.str1.4
	.align	2
.LC10:
	.string	"%s: %s <%s:%u>: \033[40;31mparam error\033[0m\n"
	.align	2
.LC11:
	.string	"%s: %s <%s:%u>: \033[40;31mmalloc failed, size = %d\033[0m\n"
	.text
	.align	1
	.globl	procInfo_initMem
	.type	procInfo_initMem, @function
procInfo_initMem:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	bne	a0,zero,.L84
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bleu	a4,a5,.L85
	.align	1
.L92:
	li	s2,-1
	.align	1
.L83:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	mv	a0,s2
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L85:
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a5)
	lui	a3,%hi(.LANCHOR0+20)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC10)
	li	a4,239
	addi	a3,a3,%lo(.LANCHOR0+20)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC10)
	call	printk
	j	.L92
	.align	1
.L84:
	lw	a5,0(a0)
	mv	s3,a0
	li	s2,0
	bne	a5,zero,.L83
	lui	s4,%hi(kmalloc_caches)
	addi	s4,s4,%lo(kmalloc_caches)
	lw	a0,44(s4)
	li	s1,4096
	addi	a1,s1,-576
	call	kmem_cache_alloc
	sw	a0,0(s3)
	bne	a0,zero,.L87
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L92
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,s1,-2048
	li	a4,248
	.align	1
.L93:
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a1)
	lui	a3,%hi(.LANCHOR0+20)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC11)
	addi	a3,a3,%lo(.LANCHOR0+20)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	call	printk
	j	.L92
	.align	1
.L87:
	addi	a2,s1,-2048
	li	a1,0
	call	memset
	lw	a0,48(s4)
	addi	a1,s1,-576
	call	kmem_cache_alloc
	sw	a0,8(s3)
	bne	a0,zero,.L89
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L92
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,s1,-1024
	li	a4,255
	j	.L93
	.align	1
.L89:
	addi	a2,s1,-1024
	li	a1,0
	call	memset
	j	.L83
	.size	procInfo_initMem, .-procInfo_initMem
	.align	1
	.globl	procInfo_DestroyMem
	.type	procInfo_DestroyMem, @function
procInfo_DestroyMem:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	sw	s1,4(sp)
	bne	a0,zero,.L95
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L94
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+40)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC10)
	lw	a1,24(a5)
	li	a4,267
	addi	a3,a3,%lo(.LANCHOR0+40)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L94:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L95:
	mv	s1,a0
	lw	a0,0(a0)
	beq	a0,zero,.L98
	call	kfree
	sw	zero,0(s1)
	.align	1
.L98:
	lw	a0,8(s1)
	beq	a0,zero,.L94
	call	kfree
	sw	zero,8(s1)
	j	.L94
	.size	procInfo_DestroyMem, .-procInfo_DestroyMem
	.globl	__divdi3
	.align	1
	.globl	StiaticTime_GetStartTime
	.type	StiaticTime_GetStartTime, @function
StiaticTime_GetStartTime:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	mv	s1,a0
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	lw	ra,12(sp)
	lw	s0,8(sp)
	sw	a0,0(s1)
	sw	a1,4(s1)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	StiaticTime_GetStartTime, .-StiaticTime_GetStartTime
	.globl	__moddi3
	.section	.rodata.str1.4
	.align	2
.LC12:
	.string	"%s: %s <%s:%u>: [%d], %s: curTime = %lld, avrTime = %lld, maxTime = %lld, cnt = %lld, peroidCnt = %d\n"
	.align	2
.LC13:
	.string	"%s: %s <%s:%u>: [%d], %s: bigCnt[%lld] = %lld, bigCnt[%lld] = %lld, bigCnt[%lld] = %lld, bigCnt[%lld] = %lld, bigCnt[%lld] = %lld\n"
	.text
	.align	1
	.globl	StiaticTime_GetEndTime
	.type	StiaticTime_GetEndTime, @function
StiaticTime_GetEndTime:
	addi	sp,sp,-160
	sw	ra,156(sp)
	sw	s0,152(sp)
	sw	s1,148(sp)
	addi	s0,sp,160
	sw	s2,144(sp)
	sw	s3,140(sp)
	sw	s4,136(sp)
	sw	s7,124(sp)
	sw	s8,120(sp)
	sw	s9,116(sp)
	sw	s10,112(sp)
	sw	s11,108(sp)
	sw	s5,132(sp)
	sw	s6,128(sp)
	mv	s1,a0
	mv	s11,a5
	mv	s8,a2
	mv	s2,a3
	mv	s7,a4
	mv	s9,a7
	sw	a6,-68(s0)
	mv	s10,a1
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	lw	s4,0(s1)
	lw	s3,4(s1)
	sw	a0,8(s1)
	or	a5,s4,s3
	sw	a1,12(s1)
	beq	a5,zero,.L109
	sub	s4,a0,s4
	sgtu	a0,s4,a0
	sub	a1,a1,s3
	sub	s3,a1,a0
	lw	a0,16(s1)
	lw	a5,20(s1)
	add	a0,s4,a0
	sltu	a1,a0,s4
	add	a5,s3,a5
	add	a1,a1,a5
	lw	a5,40(s1)
	lw	a4,44(s1)
	addi	s6,a5,1
	sltu	a5,s6,a5
	add	s5,a5,a4
	mv	a2,s6
	mv	a3,s5
	sw	a0,16(s1)
	sw	a1,20(s1)
	sw	s6,40(s1)
	sw	s5,44(s1)
	call	__divdi3
	lw	a4,28(s1)
	sw	a0,32(s1)
	sw	a1,36(s1)
	sw	s10,88(s1)
	sw	s8,92(s1)
	mv	t3,a0
	mv	t4,a1
	blt	a4,s3,.L120
	bne	a4,s3,.L112
	lw	a4,24(s1)
	bgeu	a4,s4,.L112
	.align	1
.L120:
	sw	s4,24(s1)
	sw	s3,28(s1)
	.align	1
.L112:
	bgt	s8,s3,.L114
	bne	s8,s3,.L121
	bgtu	s10,s4,.L114
	.align	1
.L121:
	lw	a4,48(s1)
	lw	a2,52(s1)
	addi	a3,a4,1
	sltu	a4,a3,a4
	add	a1,s2,s10
	add	a4,a4,a2
	add	t1,s7,s8
	sltu	a2,a1,s2
	sw	a4,52(s1)
	add	a2,a2,t1
	addi	a4,s1,56
	addi	a7,s1,88
	sw	a3,48(s1)
	.align	1
.L118:
	bgt	a2,s3,.L116
	bne	a2,s3,.L122
	bgtu	a1,s4,.L116
	.align	1
.L122:
	lw	a3,0(a4)
	lw	t1,4(a4)
	addi	a0,a3,1
	sltu	a3,a0,a3
	add	a3,a3,t1
	sw	a0,0(a4)
	sw	a3,4(a4)
	.align	1
.L116:
	add	a3,a1,s2
	sltu	a0,a3,a1
	add	a2,a2,s7
	addi	a4,a4,8
	mv	a1,a3
	add	a2,a0,a2
	bne	a4,a7,.L118
	.align	1
.L114:
	mv	a2,s11
	srai	a3,s11,31
	mv	a0,s6
	mv	a1,s5
	sw	t3,-80(s0)
	sw	t4,-76(s0)
	call	__moddi3
	or	a1,a0,a1
	bne	a1,zero,.L109
	lui	t1,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(t1)
	li	a7,5
	lw	t3,-80(s0)
	lw	t4,-76(s0)
	bgtu	a4,a7,.L109
	lw	a4,24(s1)
	lw	a5,28(s1)
	lui	s10,%hi(CDC_LOG_LEVEL_NAME)
	addi	s10,s10,%lo(CDC_LOG_LEVEL_NAME)
	sw	a4,16(sp)
	sw	a5,20(sp)
	sw	s3,4(sp)
	lw	a5,-68(s0)
	sw	s11,32(sp)
	sw	s6,24(sp)
	sw	s5,28(sp)
	sw	t3,8(sp)
	sw	t4,12(sp)
	sw	s4,0(sp)
	lui	a3,%hi(.LANCHOR0+60)
	lw	a1,20(s10)
	lui	s3,%hi(.LC0)
	lui	a0,%hi(.LC12)
	addi	a3,a3,%lo(.LANCHOR0+60)
	addi	a2,s3,%lo(.LC0)
	mv	a6,s9
	li	a4,326
	addi	a0,a0,%lo(.LC12)
	call	printk
	lui	t1,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(t1)
	lui	a2,%hi(.LANCHOR0+60)
	li	a7,5
	addi	a3,a2,%lo(.LANCHOR0+60)
	bgtu	a5,a7,.L109
	lw	a7,88(s1)
	lw	a6,92(s1)
	add	t1,s2,a7
	add	a5,s7,a6
	sltu	a2,t1,s2
	add	t3,s2,t1
	add	a2,a2,a5
	add	a5,s7,a2
	sltu	a1,t3,s2
	add	t4,s2,t3
	add	a1,a1,a5
	add	a5,s7,a1
	sltu	a0,t4,s2
	add	a0,a0,a5
	lw	a5,84(s1)
	lw	a4,80(s1)
	sw	a5,76(sp)
	add	a5,s2,t4
	sltu	s2,a5,s2
	sw	a4,72(sp)
	sw	a5,64(sp)
	lw	a4,72(s1)
	lw	a5,76(s1)
	sw	a4,56(sp)
	sw	a5,60(sp)
	lw	a4,64(s1)
	lw	a5,68(s1)
	sw	a4,40(sp)
	sw	a5,44(sp)
	lw	a4,56(s1)
	lw	a5,60(s1)
	add	s7,s7,a0
	sw	a4,24(sp)
	sw	a5,28(sp)
	lw	a4,48(s1)
	lw	a5,52(s1)
	add	s2,s2,s7
	sw	a0,52(sp)
	sw	a1,36(sp)
	sw	a2,20(sp)
	sw	a4,8(sp)
	sw	a6,4(sp)
	lui	a0,%hi(.LC13)
	sw	s2,68(sp)
	sw	t4,48(sp)
	sw	t3,32(sp)
	sw	t1,16(sp)
	sw	a5,12(sp)
	sw	a7,0(sp)
	lw	a5,-68(s0)
	lw	a1,20(s10)
	mv	a6,s9
	li	a4,330
	addi	a2,s3,%lo(.LC0)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L109:
	lw	ra,156(sp)
	lw	s0,152(sp)
	lw	s1,148(sp)
	lw	s2,144(sp)
	lw	s3,140(sp)
	lw	s4,136(sp)
	lw	s5,132(sp)
	lw	s6,128(sp)
	lw	s7,124(sp)
	lw	s8,120(sp)
	lw	s9,116(sp)
	lw	s10,112(sp)
	lw	s11,108(sp)
	addi	sp,sp,160
	jr	ra
	.size	StiaticTime_GetEndTime, .-StiaticTime_GetEndTime
	.section	.rodata.str1.4
	.align	2
.LC14:
	.string	"***[%d] cnt not the same: %lld, %lld"
	.align	2
.LC15:
	.string	"%s: %s <%s:%u>: *[%d], %s: curTime = %lld, avrTime = %lld, maxTime = %lld, cnt = %lld, peroidCnt = %d\n"
	.align	2
.LC16:
	.string	"%s: %s <%s:%u>: *[%d], %s: bigCnt[%lld] = %lld, bigCnt[%lld] = %lld, bigCnt[%lld] = %lld, bigCnt[%lld] = %lld, bigCnt[%lld] = %lld\n"
	.text
	.align	1
	.globl	StiaticTime_CompulteTimeDiff
	.type	StiaticTime_CompulteTimeDiff, @function
StiaticTime_CompulteTimeDiff:
	addi	sp,sp,-160
	sw	s0,152(sp)
	sw	s1,148(sp)
	sw	s3,140(sp)
	sw	s4,136(sp)
	sw	s5,132(sp)
	sw	s6,128(sp)
	sw	s7,124(sp)
	sw	s8,120(sp)
	sw	s11,108(sp)
	sw	ra,156(sp)
	sw	s2,144(sp)
	sw	s9,116(sp)
	sw	s10,112(sp)
	addi	s0,sp,160
	mv	s11,a4
	mv	s3,a5
	lw	a4,40(a1)
	lw	a5,40(a2)
	mv	s1,a0
	mv	s6,a1
	mv	s7,a2
	mv	s8,a3
	mv	s4,a6
	mv	s5,a7
	bne	a4,a5,.L139
	lw	a4,44(a1)
	lw	a5,44(a2)
	beq	a4,a5,.L126
	.align	1
.L139:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	bgtu	a4,a5,.L126
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+84)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	li	a4,350
	addi	a3,a3,%lo(.LANCHOR0+84)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	lw	a4,40(s7)
	lw	a5,44(s7)
	lw	a2,40(s6)
	lw	a3,44(s6)
	lw	a1,0(s0)
	lui	a0,%hi(.LC14)
	addi	a0,a0,%lo(.LC14)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC3)
	addi	a0,a0,%lo(.LC3)
	call	printk
	.align	1
.L126:
	lw	a5,0(s6)
	lw	a4,0(s7)
	lw	s2,4(s6)
	lw	a3,4(s7)
	sub	a4,a5,a4
	sgtu	a5,a4,a5
	sub	s2,s2,a3
	sub	s2,s2,a5
	lw	a5,8(s7)
	lw	a3,12(s7)
	add	a5,a4,a5
	lw	s9,8(s6)
	sltu	a4,a5,a4
	add	s2,s2,a3
	add	s2,a4,s2
	lw	a4,12(s6)
	sub	s9,a5,s9
	lw	a0,16(s1)
	sgtu	a5,s9,a5
	sub	s2,s2,a4
	sub	s2,s2,a5
	lw	a5,20(s1)
	lw	s10,40(s1)
	add	a0,s9,a0
	sltu	a1,a0,s9
	add	a5,s2,a5
	add	a1,a1,a5
	addi	s6,s10,1
	lw	a5,44(s1)
	sltu	s10,s6,s10
	add	s10,s10,a5
	mv	a2,s6
	mv	a3,s10
	sw	a0,16(s1)
	sw	a1,20(s1)
	sw	s6,40(s1)
	sw	s10,44(s1)
	call	__divdi3
	lw	a5,28(s1)
	sw	a0,32(s1)
	sw	a1,36(s1)
	sw	s8,88(s1)
	sw	s11,92(s1)
	mv	t1,a0
	mv	t2,a1
	blt	a5,s2,.L140
	bne	a5,s2,.L128
	lw	a5,24(s1)
	bgeu	a5,s9,.L128
	.align	1
.L140:
	sw	s9,24(s1)
	sw	s2,28(s1)
	.align	1
.L128:
	bgt	s11,s2,.L130
	bne	s11,s2,.L141
	bgtu	s8,s9,.L130
	.align	1
.L141:
	lw	a5,48(s1)
	lw	a3,52(s1)
	addi	a4,a5,1
	sltu	a5,a4,a5
	add	a5,a5,a3
	add	a3,s8,s3
	add	s11,s11,s4
	sw	a4,48(s1)
	sltu	a4,a3,s8
	sw	a5,52(s1)
	add	a4,a4,s11
	addi	a5,s1,56
	addi	a0,s1,88
	.align	1
.L134:
	bgt	a4,s2,.L132
	bne	a4,s2,.L142
	bgtu	a3,s9,.L132
	.align	1
.L142:
	lw	a2,0(a5)
	lw	a7,4(a5)
	addi	a1,a2,1
	sltu	a2,a1,a2
	add	a2,a2,a7
	sw	a1,0(a5)
	sw	a2,4(a5)
	.align	1
.L132:
	add	a2,a3,s3
	sltu	a1,a2,a3
	add	a4,a4,s4
	addi	a5,a5,8
	mv	a3,a2
	add	a4,a1,a4
	bne	a0,a5,.L134
	.align	1
.L130:
	mv	a2,s5
	srai	a3,s5,31
	mv	a0,s6
	mv	a1,s10
	sw	t1,-72(s0)
	sw	t2,-68(s0)
	call	__moddi3
	or	a1,a0,a1
	bne	a1,zero,.L125
	lui	a7,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(a7)
	li	s11,3
	lw	t1,-72(s0)
	lw	t2,-68(s0)
	bgtu	a5,s11,.L125
	lw	a4,24(s1)
	lw	a5,28(s1)
	lui	s8,%hi(CDC_LOG_LEVEL_NAME)
	addi	s8,s8,%lo(CDC_LOG_LEVEL_NAME)
	sw	a4,16(sp)
	sw	a5,20(sp)
	sw	s2,4(sp)
	lw	a5,0(s0)
	sw	s5,32(sp)
	sw	s6,24(sp)
	sw	s10,28(sp)
	sw	t1,8(sp)
	sw	t2,12(sp)
	sw	s9,0(sp)
	lw	a6,4(s0)
	lw	a1,12(s8)
	lui	a3,%hi(.LANCHOR0+84)
	lui	s2,%hi(.LC0)
	lui	a0,%hi(.LC15)
	addi	a3,a3,%lo(.LANCHOR0+84)
	addi	a2,s2,%lo(.LC0)
	li	a4,379
	addi	a0,a0,%lo(.LC15)
	call	printk
	lui	a7,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(a7)
	lui	a2,%hi(.LANCHOR0+84)
	addi	a3,a2,%lo(.LANCHOR0+84)
	bgtu	a5,s11,.L125
	lw	t3,88(s1)
	lw	t4,92(s1)
	add	a1,t3,s3
	add	a5,t4,s4
	sltu	a2,a1,t3
	add	a6,a1,s3
	add	a2,a2,a5
	add	a5,a2,s4
	sltu	a0,a6,a1
	add	t1,a6,s3
	add	a0,a0,a5
	add	a5,a0,s4
	sltu	a7,t1,a6
	add	a7,a7,a5
	lw	a5,84(s1)
	lw	a4,80(s1)
	add	s3,t1,s3
	sw	a5,76(sp)
	add	s4,a7,s4
	sltu	a5,s3,t1
	add	s4,a5,s4
	sw	a4,72(sp)
	lw	a5,76(s1)
	lw	a4,72(s1)
	sw	a5,60(sp)
	sw	a4,56(sp)
	lw	a5,68(s1)
	lw	a4,64(s1)
	sw	a5,44(sp)
	sw	a4,40(sp)
	lw	a5,60(s1)
	lw	a4,56(s1)
	sw	a5,28(sp)
	sw	a4,24(sp)
	lw	a5,52(s1)
	lw	a4,48(s1)
	sw	a0,36(sp)
	sw	a1,16(sp)
	sw	a2,20(sp)
	sw	a4,8(sp)
	sw	a5,12(sp)
	lui	a0,%hi(.LC16)
	sw	s3,64(sp)
	sw	s4,68(sp)
	sw	t1,48(sp)
	sw	a7,52(sp)
	sw	a6,32(sp)
	sw	t3,0(sp)
	sw	t4,4(sp)
	lw	a6,4(s0)
	lw	a5,0(s0)
	lw	a1,12(s8)
	li	a4,383
	addi	a2,s2,%lo(.LC0)
	addi	a0,a0,%lo(.LC16)
	call	printk
	.align	1
.L125:
	lw	ra,156(sp)
	lw	s0,152(sp)
	lw	s1,148(sp)
	lw	s2,144(sp)
	lw	s3,140(sp)
	lw	s4,136(sp)
	lw	s5,132(sp)
	lw	s6,128(sp)
	lw	s7,124(sp)
	lw	s8,120(sp)
	lw	s9,116(sp)
	lw	s10,112(sp)
	lw	s11,108(sp)
	addi	sp,sp,160
	jr	ra
	.size	StiaticTime_CompulteTimeDiff, .-StiaticTime_CompulteTimeDiff
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 20
__FUNCTION__.4:
	.string	"ComputeLbcParameter"
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 17
__FUNCTION__.3:
	.string	"procInfo_initMem"
	.zero	3
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 20
__FUNCTION__.2:
	.string	"procInfo_DestroyMem"
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 23
__FUNCTION__.1:
	.string	"StiaticTime_GetEndTime"
	.zero	1
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 29
__FUNCTION__.0:
	.string	"StiaticTime_CompulteTimeDiff"
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
