	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cedarc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC failed, size = %zx\033[0m\n"
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: initconfig: coreIndex = %d, bVcuAutoMode = %d\n"
	.align	2
.LC3:
	.string	"%s: %s <%s:%u>: vcu_version = 0x%x\n"
	.text
	.align	1
	.globl	vcuCreate
	.type	vcuCreate, @function
vcuCreate:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lui	a5,%hi(kmalloc_caches)
	addi	a5,a5,%lo(kmalloc_caches)
	mv	s2,a0
	li	a1,4096
	lw	a0,24(a5)
	addi	a1,a1,-576
	call	kmem_cache_alloc
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	mv	s1,a0
	bne	a0,zero,.L2
	li	a5,6
	bgtu	a4,a5,.L1
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	lw	a1,24(a1)
	li	a5,36
	li	a4,275
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	.align	1
.L6:
	call	printk
	.align	1
.L1:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L2:
	li	a5,3
	bgtu	a4,a5,.L4
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	lw	a6,12(s2)
	lw	a5,0(s2)
	lw	a1,12(a1)
	li	a4,279
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	.align	1
.L4:
	li	a2,28
	mv	a1,s2
	addi	a0,s1,4
	sw	zero,32(s1)
	call	memcpy
	lw	a5,8(s2)
	lw	a0,28(s1)
	sw	a5,0(s1)
	lw	a5,24(s1)
	lw	a5,16(a5)
	jalr	a5
	lw	a5,0(s1)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	lw	a5,0(a5)
	li	a4,3
	bgtu	a3,a4,.L1
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC3)
	lw	a1,12(a1)
	li	a4,295
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC3)
	j	.L6
	.size	vcuCreate, .-vcuCreate
	.section	.rodata.str1.4
	.align	2
.LC4:
	.string	"%s: %s <%s:%u>: in param is null\n"
	.text
	.align	1
	.globl	vcuDestroy
	.type	vcuDestroy, @function
vcuDestroy:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	bne	a0,zero,.L8
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	bgtu	a4,a5,.L7
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+12)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC4)
	lw	a1,20(a5)
	li	a4,306
	addi	a3,a3,%lo(.LANCHOR0+12)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L7:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L8:
	call	kfree
	j	.L7
	.size	vcuDestroy, .-vcuDestroy
	.section	.rodata.str1.4
	.align	2
.LC5:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC6:
	.string	"write reg VCU_TRIGGER: 0x%x"
	.align	2
.LC7:
	.string	"\n"
	.align	2
.LC8:
	.string	" VCU_STATU1_0x28 = 0x%x "
	.align	2
.LC9:
	.string	"%s: %s <%s:%u>: no need trigger when vcu use auto mode\n"
	.text
	.align	1
	.globl	vcuTrigger
	.type	vcuTrigger, @function
vcuTrigger:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	sw	s1,20(sp)
	sw	s2,16(sp)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	sw	zero,-20(s0)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	bne	a0,zero,.L12
	li	a5,5
	bgtu	a4,a5,.L11
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+24)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC4)
	lw	a1,20(a5)
	li	a4,322
	addi	a3,a3,%lo(.LANCHOR0+24)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC4)
	.align	1
.L19:
	call	printk
	j	.L11
	.align	1
.L12:
	mv	s2,a5
	lw	a5,16(a0)
	mv	s1,a0
	bne	a5,zero,.L15
	lw	a5,0(a0)
	lw	a5,16(a5)
	ori	a5,a5,1
	sw	a5,-20(s0)
	li	a5,2
	bgtu	a4,a5,.L16
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+24)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC5)
	li	a4,332
	addi	a3,a3,%lo(.LANCHOR0+24)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC5)
	call	printk
	lw	a1,-20(s0)
	lui	a0,%hi(.LC6)
	addi	a0,a0,%lo(.LC6)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC7)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L16:
	lw	a5,0(s1)
	lw	a4,-20(s0)
	sw	a4,16(a5)
	lw	a5,0(s1)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	lw	s1,40(a5)
	li	a5,2
	sw	s1,-20(s0)
	bgtu	a4,a5,.L11
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+24)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC5)
	li	a4,336
	addi	a3,a3,%lo(.LANCHOR0+24)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC5)
	call	printk
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	mv	a1,s1
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC7)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L11:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L15:
	li	a5,5
	bgtu	a4,a5,.L11
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+24)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC9)
	lw	a1,20(a5)
	li	a4,341
	addi	a3,a3,%lo(.LANCHOR0+24)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC9)
	j	.L19
	.size	vcuTrigger, .-vcuTrigger
	.align	1
	.globl	vcuStopDebug
	.type	vcuStopDebug, @function
vcuStopDebug:
	bne	a0,zero,.L21
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	bgtu	a4,a5,.L25
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,20(a5)
	lui	a3,%hi(.LANCHOR0+36)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC4)
	li	a4,389
	addi	a3,a3,%lo(.LANCHOR0+36)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC4)
	call	printk
	lw	ra,28(sp)
	lw	s0,24(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L21:
	lw	a4,0(a0)
	lw	a5,16(a4)
	ori	a5,a5,2
	sw	a5,16(a4)
	li	a5,1
	sw	a5,32(a0)
	ret
	.align	1
.L25:
	ret
	.size	vcuStopDebug, .-vcuStopDebug
	.section	.rodata.str1.4
	.align	2
.LC10:
	.string	"read reg_0x08 = 0x%x"
	.align	2
.LC11:
	.string	"read reg_0x14 = 0x%x"
	.align	2
.LC12:
	.string	"read reg_0x20 = 0x%x"
	.align	2
.LC13:
	.string	"write reg VcuReg70CsiExHdlg: 0x%x, bOnlineChannel = %d"
	.align	2
.LC14:
	.string	"vcu_group_timeout_cycles = %d"
	.align	2
.LC15:
	.string	"write reg VCU_WORK_MODE: 0x%x"
	.align	2
.LC16:
	.string	"groupBufPhyAddr = 0x%x, virAddr = %p"
	.align	2
.LC17:
	.string	"frame info: input addr = 0x%x 0x%x, input size = %d, output addr = 0x%x 0x%x, cycle = %d"
	.align	2
.LC18:
	.string	"frame config: output_read_info = %u, reset_ve_core = %u"
	.align	2
.LC19:
	.string	"groupFrameCfg: id = %d, num = %d, frame_ready = %d, reset_frame = %d, bVcuAutoMode = %d"
	.text
	.align	1
	.globl	vcuUpdateGroupFrameConf
	.type	vcuUpdateGroupFrameConf, @function
vcuUpdateGroupFrameConf:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	ra,60(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	sw	s9,20(sp)
	sw	s10,16(sp)
	addi	s0,sp,64
	lw	a5,0(a0)
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	s4,8(a5)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	sw	s4,-56(s0)
	mv	s1,a0
	mv	s3,a1
	bgtu	a4,a5,.L29
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+52)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC5)
	li	a4,429
	addi	a3,a3,%lo(.LANCHOR0+52)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC5)
	call	printk
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	mv	a1,s4
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC7)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L29:
	lw	a5,0(s1)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	lw	s4,20(a5)
	li	a5,2
	sw	s4,-56(s0)
	bgtu	a4,a5,.L30
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+52)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC5)
	li	a4,432
	addi	a3,a3,%lo(.LANCHOR0+52)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC5)
	call	printk
	lui	a0,%hi(.LC11)
	addi	a0,a0,%lo(.LC11)
	mv	a1,s4
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC7)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L30:
	lw	a5,0(s1)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	lw	s4,32(a5)
	li	a5,2
	sw	s4,-56(s0)
	bgtu	a4,a5,.L31
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+52)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC5)
	li	a4,435
	addi	a3,a3,%lo(.LANCHOR0+52)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC5)
	call	printk
	lui	a0,%hi(.LC12)
	addi	a0,a0,%lo(.LC12)
	mv	a1,s4
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC7)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L31:
	sw	zero,-56(s0)
	lw	a5,48(s3)
	bnec	a5,1,.L32
	lw	a5,32(s3)
	lw	a4,36(s3)
	bfoz	a5,a5,0,16
	bfoz	a4,a4,0,17
	ori	a5,a5,731
	or	a5,a5,a4
	lw	a4,40(s3)
	bfoz	a4,a4,0,20
	or	a5,a5,a4
	lw	a4,44(s3)
	bfoz	a4,a4,0,21
	or	a5,a5,a4
	sw	a5,-56(s0)
	.align	1
.L32:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	lw	s4,-56(s0)
	bgtu	a4,a5,.L33
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+52)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC5)
	li	a4,455
	addi	a3,a3,%lo(.LANCHOR0+52)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC5)
	call	printk
	lw	a2,48(s3)
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	mv	a1,s4
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC7)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L33:
	lw	a5,0(s1)
	sw	zero,-52(s0)
	sw	s4,112(a5)
	bne	s1,zero,.L34
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,5
	bgtu	a4,a5,.L36
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+76)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC4)
	lw	a1,20(a5)
	li	a4,231
	addi	a3,a3,%lo(.LANCHOR0+76)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L36:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L41
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+52)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC5)
	li	a4,461
	addi	a3,a3,%lo(.LANCHOR0+52)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC5)
	call	printk
	lw	a2,8(s3)
	lw	a1,4(s3)
	lui	a0,%hi(.LC16)
	addi	a0,a0,%lo(.LC16)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC7)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L41:
	lw	a5,0(s1)
	lw	a4,4(s3)
	li	s10,2
	sw	a4,28(a5)
	lw	a5,0(s1)
	sw	zero,24(a5)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	bgtu	a5,s10,.L43
	lui	s5,%hi(CDC_LOG_LEVEL_NAME)
	lui	s6,%hi(.LANCHOR0+52)
	addi	s5,s5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s5)
	addi	s6,s6,%lo(.LANCHOR0+52)
	lui	s9,%hi(.LC0)
	lui	s8,%hi(.LC5)
	lw	s4,8(s3)
	li	a4,472
	mv	a3,s6
	addi	a2,s9,%lo(.LC0)
	addi	a0,s8,%lo(.LC5)
	call	printk
	lw	a5,20(s4)
	lw	a6,28(s4)
	lw	a4,16(s4)
	lw	a3,8(s4)
	lw	a2,4(s4)
	lw	a1,0(s4)
	lui	a0,%hi(.LC17)
	addi	a0,a0,%lo(.LC17)
	call	PRINTK_FLOAT
	lui	s7,%hi(.LC7)
	addi	a0,s7,%lo(.LC7)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	bgtu	a5,s10,.L43
	lw	a1,8(s5)
	li	a4,476
	mv	a3,s6
	addi	a2,s9,%lo(.LC0)
	addi	a0,s8,%lo(.LC5)
	call	printk
	lw	a1,12(s4)
	lui	a0,%hi(.LC18)
	bfoz	a2,a1,1,1
	addi	a0,a0,%lo(.LC18)
	andi	a1,a1,1
	call	PRINTK_FLOAT
	addi	a0,s7,%lo(.LC7)
	call	printk
	.align	1
.L43:
	lbu	a5,-56(s0)
	lw	s4,24(s3)
	andi	a5,a5,126
	lw	s3,16(s3)
	ori	a5,a5,1
	sb	a5,-56(s0)
	sb	s4,-55(s0)
	sb	s3,-54(s0)
	lw	a5,16(s1)
	beqc	a5,1,.L45
	lw	a5,-56(s0)
	andi	a5,a5,-2
	sw	a5,-56(s0)
	.align	1
.L45:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L46
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+52)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC5)
	li	a4,504
	addi	a3,a3,%lo(.LANCHOR0+52)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC5)
	call	printk
	lw	a3,-56(s0)
	lw	a5,16(s1)
	lui	a0,%hi(.LC19)
	addi	a0,a0,%lo(.LC19)
	li	a4,0
	andi	a3,a3,1
	andi	a2,s3,0xff
	andi	a1,s4,0xff
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC7)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L46:
	lw	a5,0(s1)
	lw	a4,-56(s0)
	li	a0,0
	sw	a4,20(a5)
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
	lw	s8,24(sp)
	lw	s9,20(sp)
	lw	s10,16(sp)
	addi	sp,sp,64
	jr	ra
	.align	1
.L34:
	lw	a5,0(s1)
	sw	zero,8(a5)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L37
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+76)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC5)
	li	a4,239
	addi	a3,a3,%lo(.LANCHOR0+76)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC5)
	call	printk
	lui	a0,%hi(.LC14)
	addi	a0,a0,%lo(.LC14)
	li	a1,0
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC7)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L37:
	lw	a5,16(s1)
	bnec	a5,1,.L38
	lw	a5,-52(s0)
	ori	a5,a5,1
	sw	a5,-52(s0)
	.align	1
.L38:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	lw	s4,-52(s0)
	bgtu	a4,a5,.L39
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+76)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC5)
	li	a4,245
	addi	a3,a3,%lo(.LANCHOR0+76)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC5)
	call	printk
	lui	a0,%hi(.LC15)
	addi	a0,a0,%lo(.LC15)
	mv	a1,s4
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC7)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L39:
	lw	a5,0(s1)
	sw	s4,12(a5)
	li	a5,3
	sw	a5,-52(s0)
	lw	a5,48(s3)
	beqc	a5,1,.L40
	li	a5,7
	sw	a5,-52(s0)
	.align	1
.L40:
	lw	a5,-52(s0)
	lw	a4,0(s1)
	ori	a5,a5,8
	sw	a5,-52(s0)
	sw	a5,32(a4)
	j	.L36
	.size	vcuUpdateGroupFrameConf, .-vcuUpdateGroupFrameConf
	.align	1
	.globl	vcuCheckIsReadyUpdateGroupFrameInfo
	.type	vcuCheckIsReadyUpdateGroupFrameInfo, @function
vcuCheckIsReadyUpdateGroupFrameInfo:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	a5,0(a0)
	lw	s0,12(sp)
	lw	a0,20(a5)
	not	a0,a0
	andi	a0,a0,1
	addi	sp,sp,16
	jr	ra
	.size	vcuCheckIsReadyUpdateGroupFrameInfo, .-vcuCheckIsReadyUpdateGroupFrameInfo
	.section	.rodata.str1.4
	.align	2
.LC20:
	.string	"%s: %s <%s:%u>: check frame_info_ready failed\n"
	.text
	.align	1
	.globl	vcuStop
	.type	vcuStop, @function
vcuStop:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	zero,-36(s0)
	bne	a0,zero,.L57
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	bgtu	a4,a5,.L56
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(__FUNCTION__.7)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC4)
	lw	a1,20(a5)
	li	a4,352
	addi	a3,a3,%lo(__FUNCTION__.7)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L56:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L57:
	mv	s2,a0
	call	vcuCheckIsReadyUpdateGroupFrameInfo
	li	a5,8192
	li	s3,101
	addi	s4,a5,1818
	addi	s1,a5,1808
	.align	1
.L60:
	bne	a0,zero,.L62
	addi	s3,s3,-1
	bne	s3,zero,.L61
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	bgtu	a4,a5,.L62
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(__FUNCTION__.7)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC20)
	lw	a1,20(a5)
	li	a4,367
	addi	a3,a3,%lo(__FUNCTION__.7)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC20)
	call	printk
	.align	1
.L62:
	lw	a4,0(s2)
	lw	a5,16(a4)
	ori	a5,a5,2
	sw	a5,16(a4)
	j	.L56
	.align	1
.L61:
	mv	a0,s1
	mv	a1,s4
	call	usleep_range
	mv	a0,s2
	call	vcuCheckIsReadyUpdateGroupFrameInfo
	j	.L60
	.size	vcuStop, .-vcuStop
	.section	.rodata.str1.4
	.align	2
.LC21:
	.string	"%s: %s <%s:%u>: pVcuCxt is null\n"
	.align	2
.LC22:
	.string	"VcuReg24_Status0: 0x%x"
	.text
	.align	1
	.globl	vcuDebugGetFinishFrameNum
	.type	vcuDebugGetFinishFrameNum, @function
vcuDebugGetFinishFrameNum:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s2,32(sp)
	addi	s0,sp,48
	sw	ra,44(sp)
	sw	s1,36(sp)
	sw	s3,28(sp)
	sw	zero,-36(s0)
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	bne	a0,zero,.L66
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,5
	li	s1,-1
	bgtu	a4,a5,.L65
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+92)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC21)
	lw	a1,20(a5)
	li	a4,570
	addi	a3,a3,%lo(.LANCHOR0+92)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC21)
	call	printk
	.align	1
.L65:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	mv	a0,s1
	lw	s1,36(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L66:
	mv	s1,a1
	mv	s3,a0
	li	a2,40
	li	a1,0
	mv	a0,s1
	call	memset
	lw	a5,0(s3)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	lw	a5,36(a5)
	sw	a5,-36(s0)
	li	a5,2
	bgtu	a4,a5,.L68
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+92)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC5)
	li	a4,579
	addi	a3,a3,%lo(.LANCHOR0+92)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC5)
	call	printk
	lw	a1,-36(s0)
	lui	a0,%hi(.LC22)
	addi	a0,a0,%lo(.LC22)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC7)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L68:
	lbu	a5,-35(s0)
	sw	a5,0(s1)
	lbu	a5,-34(s0)
	sw	a5,4(s1)
	lbu	a5,-33(s0)
	sw	a5,8(s1)
	li	s1,0
	j	.L65
	.size	vcuDebugGetFinishFrameNum, .-vcuDebugGetFinishFrameNum
	.section	.rodata.str1.4
	.align	2
.LC23:
	.string	"%s: %s <%s:%u>: before clean: frame_info_ready = %d\n"
	.align	2
.LC24:
	.string	"%s: %s <%s:%u>: before clean: frame_info_ready = %d, value = 0x%x\n"
	.text
	.align	1
	.globl	vcuDebugCleanFrameReady
	.type	vcuDebugCleanFrameReady, @function
vcuDebugCleanFrameReady:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	sw	s1,20(sp)
	sw	s2,16(sp)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	bne	a0,zero,.L72
	li	a5,5
	li	s1,-1
	bgtu	a4,a5,.L71
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+120)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC21)
	lw	a1,20(a5)
	li	a4,597
	addi	a3,a3,%lo(.LANCHOR0+120)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC21)
	call	printk
	.align	1
.L71:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L72:
	mv	s1,a5
	lw	a5,0(a0)
	li	a3,3
	lw	a5,20(a5)
	mv	s2,a0
	sw	a5,-20(s0)
	bgtu	a4,a3,.L74
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+120)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC23)
	lw	a1,12(a1)
	andi	a5,a5,1
	li	a4,606
	addi	a3,a3,%lo(.LANCHOR0+120)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC23)
	call	printk
	.align	1
.L74:
	lw	a5,-20(s0)
	andi	a5,a5,-2
	sw	a5,-20(s0)
	lw	a4,0(s2)
	sw	a5,20(a4)
	lw	a5,0(s2)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	lw	a6,20(a5)
	li	a5,3
	sw	a6,-20(s0)
	li	s1,0
	bgtu	a4,a5,.L71
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,12(a1)
	lui	a3,%hi(.LANCHOR0+120)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC24)
	andi	a5,a6,1
	li	a4,612
	addi	a3,a3,%lo(.LANCHOR0+120)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC24)
	call	printk
	j	.L71
	.size	vcuDebugCleanFrameReady, .-vcuDebugCleanFrameReady
	.section	.rodata.str1.4
	.align	2
.LC25:
	.string	"%s: %s <%s:%u>: bAutoMode = %d\n"
	.text
	.align	1
	.globl	vcuDebugSetAutoMode
	.type	vcuDebugSetAutoMode, @function
vcuDebugSetAutoMode:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,3
	mv	s2,a0
	mv	s1,a1
	bgtu	a4,a5,.L79
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+144)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC25)
	lw	a1,12(a1)
	mv	a5,s1
	li	a4,675
	addi	a3,a3,%lo(.LANCHOR0+144)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC25)
	call	printk
	.align	1
.L79:
	lw	ra,12(sp)
	lw	s0,8(sp)
	sw	s1,16(s2)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.size	vcuDebugSetAutoMode, .-vcuDebugSetAutoMode
	.section	.rodata.str1.4
	.align	2
.LC26:
	.string	"*VcuReg28_Status1: 0x%x"
	.align	2
.LC27:
	.string	"status_0x28: 0x%x, timeout_flag = %d, error_flag = %d, trigger_failed = %d, finish_flag = %d, vcu_busy = %d"
	.align	2
.LC28:
	.string	"%s: %s <%s:%u>: \033[40;31mvcu busy error need reset vcu\033[0m\n"
	.align	2
.LC29:
	.string	"after clear status_0x28: 0x%x"
	.align	2
.LC30:
	.string	"vcu counter0: %d, value 0x%x"
	.align	2
.LC31:
	.string	"vcu counter1: %d, value 0x%x"
	.align	2
.LC32:
	.string	"finishGroupId = %d, curGroupId = %d, gotTotalFrameNum = %d,  finishFrameNum = %d, groupResult = 0x%x"
	.text
	.align	1
	.globl	vcuGetFinishGroupStatus
	.type	vcuGetFinishGroupStatus, @function
vcuGetFinishGroupStatus:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s3,44(sp)
	addi	s0,sp,64
	sw	ra,60(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	sw	s9,20(sp)
	sw	zero,-52(s0)
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	bne	a0,zero,.L82
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,5
	li	s1,-1
	bgtu	a4,a5,.L81
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+164)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC21)
	lw	a1,20(a5)
	li	a4,689
	addi	a3,a3,%lo(.LANCHOR0+164)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC21)
	call	printk
	.align	1
.L81:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
	lw	s8,24(sp)
	lw	s9,20(sp)
	mv	a0,s1
	lw	s1,52(sp)
	addi	sp,sp,64
	jr	ra
	.align	1
.L82:
	mv	s1,a1
	mv	s2,a0
	li	a2,40
	li	a1,0
	mv	a0,s1
	call	memset
	lw	a5,0(s2)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	lw	a5,36(a5)
	sw	a5,-52(s0)
	li	a5,2
	bgtu	a4,a5,.L84
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+164)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC5)
	li	a4,698
	addi	a3,a3,%lo(.LANCHOR0+164)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC5)
	call	printk
	lw	a1,-52(s0)
	lui	a0,%hi(.LC22)
	addi	a0,a0,%lo(.LC22)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC7)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L84:
	lbu	a5,-51(s0)
	lbu	s4,-52(s0)
	sw	a5,0(s1)
	lbu	a5,-50(s0)
	li	s9,2
	sw	a5,4(s1)
	lbu	a5,-49(s0)
	sw	zero,-52(s0)
	sw	a5,8(s1)
	lw	a5,0(s2)
	lw	a5,40(a5)
	sw	a5,-52(s0)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	bgtu	a5,s9,.L86
	lui	s5,%hi(CDC_LOG_LEVEL_NAME)
	addi	s5,s5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s5)
	lui	a3,%hi(.LANCHOR0+164)
	lui	s8,%hi(.LC0)
	lui	s7,%hi(.LC5)
	addi	a3,a3,%lo(.LANCHOR0+164)
	addi	a2,s8,%lo(.LC0)
	li	a4,708
	addi	a0,s7,%lo(.LC5)
	call	printk
	lw	a1,-52(s0)
	lui	a0,%hi(.LC26)
	addi	a0,a0,%lo(.LC26)
	call	PRINTK_FLOAT
	lui	s6,%hi(.LC7)
	addi	a0,s6,%lo(.LC7)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	lui	a2,%hi(.LANCHOR0+164)
	addi	a3,a2,%lo(.LANCHOR0+164)
	bgtu	a5,s9,.L86
	lw	a1,8(s5)
	li	a4,709
	addi	a2,s8,%lo(.LC0)
	addi	a0,s7,%lo(.LC5)
	call	printk
	lw	a1,-52(s0)
	lui	a0,%hi(.LC27)
	addi	a0,a0,%lo(.LC27)
	bfoz	a6,a1,30,30
	bfoz	a5,a1,4,4
	bfoz	a4,a1,3,3
	bfoz	a3,a1,2,2
	bfoz	a2,a1,1,1
	call	PRINTK_FLOAT
	addi	a0,s6,%lo(.LC7)
	call	printk
	.align	1
.L86:
	lw	a5,-52(s0)
	sw	zero,12(s1)
	bbc	a5,1,.L88
	li	a4,2
	sw	a4,12(s1)
	.align	1
.L88:
	bbc	a5,2,.L89
	lw	a4,12(s1)
	ori	a4,a4,4
	sw	a4,12(s1)
	.align	1
.L89:
	bbc	a5,3,.L90
	lw	a4,12(s1)
	ori	a4,a4,8
	sw	a4,12(s1)
	.align	1
.L90:
	bbs	a5,4,.L91
	lw	a4,12(s1)
	ori	a4,a4,1
	sw	a4,12(s1)
	.align	1
.L91:
	bbc	a5,30,.L92
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L93
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+164)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC28)
	lw	a1,24(a5)
	li	a4,730
	addi	a3,a3,%lo(.LANCHOR0+164)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC28)
	call	printk
	.align	1
.L93:
	lw	a5,12(s1)
	li	a4,1073741824
	or	a5,a5,a4
	sw	a5,12(s1)
	.align	1
.L92:
	lw	a5,-52(s0)
	bbc	a5,4,.L94
	lw	a4,0(s2)
	ori	a5,a5,16
	sw	a5,-52(s0)
	sw	a5,40(a4)
	.align	1
.L94:
	lw	a4,-52(s0)
	lw	a5,0(s2)
	sw	a4,40(a5)
	lw	a5,0(s2)
	sw	zero,-52(s0)
	lw	a5,40(a5)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	sw	a5,-52(s0)
	li	a5,2
	bgtu	a4,a5,.L95
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+164)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC5)
	li	a4,745
	addi	a3,a3,%lo(.LANCHOR0+164)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC5)
	call	printk
	lw	a1,-52(s0)
	lui	a0,%hi(.LC29)
	addi	a0,a0,%lo(.LC29)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC7)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L95:
	lw	a5,12(s1)
	bne	a5,zero,.L96
	lw	a5,0(s1)
	beq	a5,s4,.L96
	lw	a5,32(s2)
	bnec	a5,1,.L97
	sw	zero,32(s2)
	sw	zero,4(s1)
	.align	1
.L96:
	lw	a5,0(s2)
	sw	zero,-52(s0)
	lw	a5,44(a5)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	sw	a5,-52(s0)
	li	a5,2
	bgtu	a4,a5,.L98
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+164)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC5)
	li	a4,762
	addi	a3,a3,%lo(.LANCHOR0+164)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC5)
	call	printk
	lw	a2,-52(s0)
	lui	a0,%hi(.LC30)
	addi	a0,a0,%lo(.LC30)
	slli	a1,a2,4
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC7)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L98:
	lw	a5,0(s2)
	sw	zero,-52(s0)
	lw	a5,48(a5)
	li	s8,2
	sw	a5,-52(s0)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	bleu	a5,s8,.L99
	.align	1
.L118:
	li	s1,0
	j	.L81
	.align	1
.L97:
	lw	a5,8(s1)
	sw	a5,4(s1)
	j	.L96
	.align	1
.L99:
	lui	s2,%hi(CDC_LOG_LEVEL_NAME)
	addi	s2,s2,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s2)
	lui	a3,%hi(.LANCHOR0+164)
	lui	s7,%hi(.LC0)
	lui	s6,%hi(.LC5)
	addi	a3,a3,%lo(.LANCHOR0+164)
	li	a4,766
	addi	a2,s7,%lo(.LC0)
	addi	a0,s6,%lo(.LC5)
	call	printk
	lw	a2,-52(s0)
	lui	a0,%hi(.LC31)
	slli	a1,a2,4
	addi	a0,a0,%lo(.LC31)
	call	PRINTK_FLOAT
	lui	s5,%hi(.LC7)
	addi	a0,s5,%lo(.LC7)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	lui	a1,%hi(.LANCHOR0+164)
	addi	a3,a1,%lo(.LANCHOR0+164)
	bgtu	a5,s8,.L118
	lw	a1,8(s2)
	addi	a2,s7,%lo(.LC0)
	li	a4,769
	addi	a0,s6,%lo(.LC5)
	call	printk
	lw	a5,12(s1)
	lw	a4,4(s1)
	lw	a3,8(s1)
	lw	a1,0(s1)
	lui	a0,%hi(.LC32)
	mv	a2,s4
	addi	a0,a0,%lo(.LC32)
	call	PRINTK_FLOAT
	addi	a0,s5,%lo(.LC7)
	call	printk
	j	.L118
	.size	vcuGetFinishGroupStatus, .-vcuGetFinishGroupStatus
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.10, @object
	.size	__FUNCTION__.10, 10
__FUNCTION__.10:
	.string	"vcuCreate"
	.zero	2
	.type	__FUNCTION__.9, @object
	.size	__FUNCTION__.9, 11
__FUNCTION__.9:
	.string	"vcuDestroy"
	.zero	1
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 11
__FUNCTION__.8:
	.string	"vcuTrigger"
	.zero	1
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 13
__FUNCTION__.6:
	.string	"vcuStopDebug"
	.zero	3
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 24
__FUNCTION__.5:
	.string	"vcuUpdateGroupFrameConf"
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 14
__FUNCTION__.4:
	.string	"configBaseReg"
	.zero	2
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 26
__FUNCTION__.3:
	.string	"vcuDebugGetFinishFrameNum"
	.zero	2
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 24
__FUNCTION__.2:
	.string	"vcuDebugCleanFrameReady"
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 20
__FUNCTION__.1:
	.string	"vcuDebugSetAutoMode"
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 24
__FUNCTION__.0:
	.string	"vcuGetFinishGroupStatus"
	.section	.srodata,"a"
	.align	2
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 8
__FUNCTION__.7:
	.string	"vcuStop"
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
