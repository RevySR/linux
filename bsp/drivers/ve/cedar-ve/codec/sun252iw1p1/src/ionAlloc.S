	.option nopic
	.text
	.align	1
	.type	ion_alloc_flush_cache, @function
ion_alloc_flush_cache:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,g_context
	mv	a4,a1
	mv	a6,a0
	lw	a1,20(a5)
	lw	a0,24(a5)
	mv	a3,a2
	lw	a5,96(a1)
	mv	a2,a4
	mv	a1,a6
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	ion_alloc_flush_cache, .-ion_alloc_flush_cache
	.align	1
	.type	ion_alloc_get_vir, @function
ion_alloc_get_vir:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	ion_alloc_get_vir, .-ion_alloc_get_vir
	.align	1
	.type	ion_alloc_setup, @function
ion_alloc_setup:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	ion_alloc_setup, .-ion_alloc_setup
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cdc_ion"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: \033[40;31mcontext is null\033[0m\n"
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: \033[40;31mget iommu addr maybe wrong:%x\033[0m\n"
	.text
	.align	1
	.type	ion_alloc_get_phy, @function
ion_alloc_get_phy:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lw	a4,g_context
	lw	a5, 736(tp)
	sw	a5, -20(s0)
	li	a5, 0
	addi	a3,s0,-28
	sw	zero,-28(s0)
	sw	zero,4(a3)
	beq	a4,zero,.L18
	sw	s1,20(sp)
	lw	a2,20(a4)
	mv	a5,a0
	sw	a5,-28(s0)
	lw	a0,24(a4)
	lw	a5,88(a2)
	mv	s1,a1
	mv	a1,a3
	jalr	a5
	lw	a5,-24(s0)
	andi	a4,a5,255
	bne	a4,zero,.L19
	sw	a5,0(s1)
	lw	s1,20(sp)
	li	a0,0
.L8:
	lw	a4, -20(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L20
	lw	ra,28(sp)
	lw	s0,24(sp)
	addi	sp,sp,32
	jr	ra
.L19:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,6
	bleu	a3,a4,.L21
	lw	s1,20(sp)
.L11:
	li	a0,-1
	j	.L8
.L18:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L11
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,706
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a0,-1
	j	.L8
.L20:
	sw	s1,20(sp)
	call	__stack_chk_fail
.L21:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lla	a3,.LANCHOR0
	li	a4,714
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lw	s1,20(sp)
	li	a0,-1
	j	.L8
	.size	ion_alloc_get_phy, .-ion_alloc_get_phy
	.section	.rodata.str1.4
	.align	2
.LC3:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC4:
	.string	"ion pfree: fd:%d, iommu_addr:%lx\n"
	.align	2
.LC5:
	.string	"\n"
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: \033[40;31mVeFreeIommuAddr error\n\033[0m\n"
	.text
	.align	1
	.type	ion_alloc_free_phy, @function
ion_alloc_free_phy:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	lla	s5,g_context
	lw	a5,0(s5)
	lw	a4, 736(tp)
	sw	a4, -36(s0)
	li	a4, 0
	addi	s3,s0,-44
	sw	zero,-44(s0)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	sw	zero,4(s3)
	lw	a4,0(s4)
	beq	a5,zero,.L34
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	a0,-44(s0)
	sw	a1,-40(s0)
	li	a3,2
	mv	s1,a0
	mv	s2,a1
	bleu	a4,a3,.L35
.L26:
	lw	a4,20(a5)
	lw	a0,24(a5)
	mv	a1,s3
	lw	a5,92(a4)
	jalr	a5
	mv	a5,a0
	li	a0,0
	blt	a5,zero,.L36
	lw	s1,36(sp)
	lw	s2,32(sp)
.L22:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L37
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	addi	sp,sp,48
	jr	ra
.L36:
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L38
	lw	s1,36(sp)
	lw	s2,32(sp)
.L25:
	li	a0,-1
	j	.L22
.L34:
	li	a5,6
	bgtu	a4,a5,.L25
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,729
	lla	a3,.LANCHOR0+20
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a0,-1
	j	.L22
.L37:
	sw	s1,36(sp)
	sw	s2,32(sp)
	call	__stack_chk_fail
.L38:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,738
	lla	a3,.LANCHOR0+20
	lla	a2,.LC0
	lla	a0,.LC6
	call	_printk
	lw	s1,36(sp)
	lw	s2,32(sp)
	li	a0,-1
	j	.L22
.L35:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,734
	lla	a3,.LANCHOR0+20
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	mv	a2,s2
	mv	a1,s1
	lla	a0,.LC4
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a5,0(s5)
	j	.L26
	.size	ion_alloc_free_phy, .-ion_alloc_free_phy
	.section	.rodata.str1.4
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: \033[40;31mcan not phy2vir NULL buffer \n\033[0m\n"
	.align	2
.LC8:
	.string	"%s: %s <%s:%u>: \033[40;31mion_alloc_phy2vir failed, do not find physical address: 0x%lx \n\033[0m\n"
	.text
	.align	1
	.type	ion_alloc_phy2vir_cpu, @function
ion_alloc_phy2vir_cpu:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	beq	a0,zero,.L50
	mv	s1,a0
	lla	a0,.LANCHOR1
	call	mutex_lock
	lw	a5,g_context
	lw	a4,4(a5)
	addi	a5,a5,4
	beq	a4,a5,.L43
.L46:
	lw	a3,8(a4)
	bltu	s1,a3,.L44
	lw	a2,16(a4)
	add	a2,a3,a2
	bltu	s1,a2,.L51
.L44:
	lw	a4,0(a4)
	bne	a4,a5,.L46
.L43:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L52
.L47:
	li	s1,0
.L45:
	lla	a0,.LANCHOR1
	call	mutex_unlock
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L51:
	lw	a5,12(a4)
	sub	s1,s1,a3
	add	s1,a5,s1
	j	.L45
.L50:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L53
	li	s1,0
.L54:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L53:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,626
	lla	a3,.LANCHOR0+40
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	li	s1,0
	j	.L54
.L52:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,644
	mv	a5,s1
	lla	a3,.LANCHOR0+40
	lla	a2,.LC0
	lla	a0,.LC8
	call	_printk
	j	.L47
	.size	ion_alloc_phy2vir_cpu, .-ion_alloc_phy2vir_cpu
	.section	.rodata.str1.4
	.align	2
.LC9:
	.string	"**22 phy offset = %x"
	.text
	.align	1
	.type	ion_alloc_phy2vir_ve, @function
ion_alloc_phy2vir_ve:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	mv	s1,a0
	bleu	a4,a5,.L58
	lla	s2,g_context
.L56:
	mv	a0,s1
	call	ion_alloc_phy2vir_cpu
	lw	a5,0(s2)
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	a5,16(a5)
	lw	s1,4(sp)
	lw	s2,0(sp)
	sub	a0,a0,a5
	addi	sp,sp,16
	jr	ra
.L58:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,661
	lla	a3,.LANCHOR0+64
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lla	s2,g_context
	lw	a5,0(s2)
	lla	a0,.LC9
	lw	a1,16(a5)
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L56
	.size	ion_alloc_phy2vir_ve, .-ion_alloc_phy2vir_ve
	.section	.rodata.str1.4
	.align	2
.LC10:
	.string	"%s: %s <%s:%u>: \033[40;31mion_alloc_vir2phy failed, do not find virtual address: %p\033[0m\n"
	.text
	.align	1
	.type	ion_alloc_vir2phy_cpu, @function
ion_alloc_vir2phy_cpu:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	beq	a0,zero,.L67
	mv	s1,a0
	lla	a0,.LANCHOR1
	call	mutex_lock
	lw	a2,g_context
	lw	a4,4(a2)
	addi	a2,a2,4
	beq	a4,a2,.L62
.L65:
	lw	a3,12(a4)
	bgtu	a3,s1,.L63
	lw	a5,16(a4)
	add	a5,a3,a5
	bltu	s1,a5,.L70
.L63:
	lw	a4,0(a4)
	bne	a4,a2,.L65
.L62:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L71
.L66:
	li	s1,0
.L64:
	lla	a0,.LANCHOR1
	call	mutex_unlock
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L70:
	lw	a5,8(a4)
	sub	s1,s1,a3
	add	s1,s1,a5
	j	.L64
.L67:
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	s1,0
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L71:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,609
	mv	a5,s1
	lla	a3,.LANCHOR0+88
	lla	a2,.LC0
	lla	a0,.LC10
	call	_printk
	j	.L66
	.size	ion_alloc_vir2phy_cpu, .-ion_alloc_vir2phy_cpu
	.section	.rodata.str1.4
	.align	2
.LC11:
	.string	"**11 phy offset = %x"
	.text
	.align	1
	.type	ion_alloc_vir2phy_ve, @function
ion_alloc_vir2phy_ve:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	mv	s1,a0
	bleu	a4,a5,.L75
	lla	s2,g_context
.L73:
	mv	a0,s1
	call	ion_alloc_vir2phy_cpu
	lw	a5,0(s2)
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	a5,16(a5)
	lw	s1,4(sp)
	lw	s2,0(sp)
	sub	a0,a0,a5
	addi	sp,sp,16
	jr	ra
.L75:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,654
	lla	a3,.LANCHOR0+112
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lla	s2,g_context
	lw	a5,0(s2)
	lla	a0,.LC11
	lw	a1,16(a5)
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L73
	.size	ion_alloc_vir2phy_ve, .-ion_alloc_vir2phy_ve
	.section	.rodata.str1.4
	.align	2
.LC12:
	.string	"palloc: %d MB, %d KB, %d B\n"
	.text
	.align	1
	.type	ion_alloc_get_debug_info, @function
ion_alloc_get_debug_info:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s5,4(sp)
	addi	s0,sp,32
	mv	s4,a0
	lla	a0,.LANCHOR1
	mv	s3,a1
	call	mutex_lock
	lw	a3,g_context
	lw	a5,4(a3)
	addi	a3,a3,4
	beq	a5,a3,.L81
	li	s1,0
.L79:
	lw	a4,16(a5)
	lw	a5,0(a5)
	add	s1,s1,a4
	bne	a5,a3,.L79
	srai	a5,s1,31
	slli	s5,a5,12
	srli	s5,s5,12
	andi	s2,a5,1023
	add	s5,s5,s1
	add	s2,s2,s1
	srai	s5,s5,20
	srai	s2,s2,10
.L78:
	lla	a0,.LANCHOR1
	call	mutex_unlock
	mv	a4,s1
	mv	a3,s2
	mv	a2,s5
	mv	a0,s4
	lla	a1,.LC12
	call	sprintf
	ble	a0,s3,.L80
	mv	a0,s3
.L80:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	addi	sp,sp,32
	jr	ra
.L81:
	li	s2,0
	li	s5,0
	li	s1,0
	j	.L78
	.size	ion_alloc_get_debug_info, .-ion_alloc_get_debug_info
	.align	1
	.type	ion_alloc_copy, @function
ion_alloc_copy:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	call	memcpy
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	ion_alloc_copy, .-ion_alloc_copy
	.align	1
	.type	ion_alloc_memset, @function
ion_alloc_memset:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	call	memset
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	ion_alloc_memset, .-ion_alloc_memset
	.section	.rodata.str1.4
	.align	2
.LC13:
	.string	"%s: %s <%s:%u>: \033[40;31mref cnt error, please check!\033[0m\n"
	.align	2
.LC14:
	.string	"%s: %s <%s:%u>: ref cnt: %d > 1, do not FREE\n"
	.align	2
.LC15:
	.string	"ion_alloc_close del item phy= 0x%lx vir= %p, size= %d \n"
	.align	2
.LC16:
	.string	"%s: %s <%s:%u>: ion_alloc_close ok\n\n"
	.text
	.align	1
	.type	ion_alloc_close, @function
ion_alloc_close:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s3,28(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	lla	a0,.LANCHOR1
	lla	s3,g_context
	call	mutex_lock
	lw	a4,0(s3)
	beq	a4,zero,.L118
	lw	a5,12(a4)
	li	a3,1
	bgt	a5,a3,.L119
	sw	s6,16(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	lw	s1,4(a4)
	addi	a5,a4,4
	lla	s6,CDC_GLOBAL_LOG_LEVEL
	lw	s2,0(s1)
	beq	s1,a5,.L95
	sw	s4,24(sp)
	sw	s5,20(sp)
	li	s4,2097152
	li	s5,1048576
	sw	s7,12(sp)
	addi	s5,s5,256
	addi	s4,s4,512
	lla	s6,CDC_GLOBAL_LOG_LEVEL
	li	s7,2
	j	.L98
.L102:
	mv	s2,a3
.L98:
	lw	a5,0(s6)
	bleu	a5,s7,.L120
.L96:
	lw	a5,4(s1)
	lw	a4,0(s1)
	mv	a0,s1
	sw	a5,4(a4)
	sw	a4,0(a5)
	sw	s5,0(s1)
	sw	s4,4(s1)
	beq	s1,zero,.L97
	call	kfree
.L97:
	lw	a4,0(s3)
	lw	a3,0(s2)
	mv	s1,s2
	addi	a5,a4,4
	bne	s2,a5,.L102
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s7,12(sp)
.L95:
	lw	a0,0(a4)
	call	CdcIonClose
	lw	a0,0(s3)
	lw	a5,28(a0)
	beq	a5,zero,.L99
	lw	a5,20(a0)
	lw	a0,24(a0)
	lw	a5,4(a5)
	jalr	a5
	lw	a0,0(s3)
.L99:
	beq	a0,zero,.L100
	call	kfree
.L100:
	lw	a4,0(s6)
	sw	zero,g_context,a5
	li	a5,3
	bleu	a4,a5,.L121
.L117:
	lla	a0,.LANCHOR1
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s6,16(sp)
	call	mutex_unlock
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s3,28(sp)
	addi	sp,sp,48
	jr	ra
.L119:
	lw	a2,CDC_GLOBAL_LOG_LEVEL
	li	a3,3
	bleu	a2,a3,.L122
.L94:
	addi	a5,a5,-1
	sw	a5,12(a4)
.L116:
	lla	a0,.LANCHOR1
	call	mutex_unlock
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s3,28(sp)
	addi	sp,sp,48
	jr	ra
.L118:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L116
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,200
	lla	a3,.LANCHOR0+136
	lla	a2,.LC0
	lla	a0,.LC13
	call	_printk
	j	.L116
.L120:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,216
	lla	a3,.LANCHOR0+136
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a3,16(s1)
	lw	a2,12(s1)
	lw	a1,8(s1)
	lla	a0,.LC15
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L96
.L122:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lla	a3,.LANCHOR0+136
	li	a4,206
	lla	a2,.LC0
	lla	a0,.LC14
	call	_printk
	lw	a4,0(s3)
	lw	a5,12(a4)
	j	.L94
.L121:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,256
	lla	a3,.LANCHOR0+136
	lla	a2,.LC0
	lla	a0,.LC16
	call	_printk
	j	.L117
	.size	ion_alloc_close, .-ion_alloc_close
	.section	.rodata.str1.4
	.align	2
.LC17:
	.string	"%s: %s <%s:%u>: \033[40;31mcreate ion allocator failed, out of memory\n\033[0m\n"
	.align	2
.LC18:
	.string	"%s: %s <%s:%u>: \033[40;31mopen ion failed\033[0m\n"
	.align	2
.LC19:
	.string	"cedar_dev"
	.text
	.align	1
	.type	ion_create_context, @function
ion_create_context:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	mv	s3,a0
	lw	a0,kmalloc_caches+24
	li	a5,4096
	mv	s4,a1
	li	a2,36
	addi	a1,a5,-576
	call	kmalloc_trace
	lla	s2,g_context
	sw	a0,0(s2)
	beq	a0,zero,.L132
	sw	s1,20(sp)
	sw	s5,4(sp)
	sw	zero,0(a0)
	sw	zero,4(a0)
	sw	zero,8(a0)
	sw	zero,12(a0)
	sw	zero,16(a0)
	sw	zero,20(a0)
	sw	zero,24(a0)
	sw	zero,28(a0)
	sw	zero,32(a0)
	mv	s1,a0
	call	CdcIonOpen
	lw	s5,0(s2)
	sw	a0,0(s1)
	lw	a5,0(s5)
	beq	a5,zero,.L133
	lla	a0,.LC19
	call	cedar_get_device
	lw	s1,0(s2)
	sw	a0,32(s5)
	mv	a0,s4
	sw	s3,20(s1)
	sw	s4,24(s1)
	lw	a5,44(s3)
	jalr	a5
	lw	a5,0(s2)
	sw	a0,16(s1)
	li	a0,0
	lw	a4,12(a5)
	addi	a3,a5,4
	sw	a3,4(a5)
	addi	a4,a4,1
	sw	a4,12(a5)
	sw	a3,8(a5)
	lw	s1,20(sp)
	lw	s5,4(sp)
.L123:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L133:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L134
.L127:
	beq	s5,zero,.L129
	mv	a0,s5
	call	kfree
.L129:
	lw	s1,20(sp)
	lw	s5,4(sp)
	sw	zero,g_context,a5
.L125:
	li	a0,-1
	j	.L123
.L132:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L125
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,92
	lla	a3,.LANCHOR0+152
	lla	a2,.LC0
	lla	a0,.LC17
	call	_printk
	li	a0,-1
	j	.L123
.L134:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,102
	lla	a3,.LANCHOR0+152
	lla	a2,.LC0
	lla	a0,.LC18
	call	_printk
	lw	s5,0(s2)
	j	.L127
	.size	ion_create_context, .-ion_create_context
	.section	.rodata.str1.4
	.align	2
.LC20:
	.string	"%s: %s <%s:%u>: ion context already create, ref_count:%d\n\n"
	.text
	.align	1
	.type	ion_alloc_open2, @function
ion_alloc_open2:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	s1,a0
	lla	a0,.LANCHOR1
	mv	s2,a1
	call	mutex_lock
	lw	a4,g_context
	beq	a4,zero,.L136
	lw	a5,12(a4)
	lw	a2,CDC_GLOBAL_LOG_LEVEL
	li	a3,3
	addi	a5,a5,1
	sw	a5,12(a4)
	bleu	a2,a3,.L140
.L137:
	lla	a0,.LANCHOR1
	call	mutex_unlock
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	s1,0
	lw	s2,0(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L136:
	mv	a1,s2
	mv	a0,s1
	call	ion_create_context
	mv	s1,a0
	lla	a0,.LANCHOR1
	call	mutex_unlock
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s2,0(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L140:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lla	a3,.LANCHOR0+172
	li	a4,137
	lla	a2,.LC0
	lla	a0,.LC20
	call	_printk
	j	.L137
	.size	ion_alloc_open2, .-ion_alloc_open2
	.section	.rodata.str1.4
	.align	2
.LC21:
	.string	"%s: %s <%s:%u>: ion context already create, ref_count:%d\n"
	.align	2
.LC22:
	.string	"%s: %s <%s:%u>: \033[40;31mget ve ops failed\033[0m\n"
	.align	2
.LC23:
	.string	"%s: %s <%s:%u>: \033[40;31minit ve ops failed\033[0m\n"
	.text
	.align	1
	.type	ion_alloc_open, @function
ion_alloc_open:
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s1,84(sp)
	sw	ra,92(sp)
	addi	s0,sp,96
	lla	a0,.LANCHOR1
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	call	mutex_lock
	lla	s1,g_context
	lw	a4,0(s1)
	beq	a4,zero,.L142
	lw	a5,12(a4)
	lw	a2,CDC_GLOBAL_LOG_LEVEL
	li	a3,3
	addi	a5,a5,1
	sw	a5,12(a4)
	bleu	a2,a3,.L156
.L143:
	lla	a0,.LANCHOR1
	call	mutex_unlock
.L144:
	li	a0,0
.L141:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L157
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	addi	sp,sp,96
	jr	ra
.L142:
	li	a0,0
	sw	s2,80(sp)
	call	GetVeOpsS
	mv	s2,a0
	beq	a0,zero,.L158
	sw	s4,72(sp)
	li	s4,1
	sw	s3,76(sp)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	sw	zero,-68(s0)
	sw	zero,-64(s0)
	sw	zero,-60(s0)
	sw	zero,-56(s0)
	sw	zero,-52(s0)
	sw	zero,-44(s0)
	sw	zero,-40(s0)
	sw	s4,-84(s0)
	sw	s4,-48(s0)
	lw	a5,0(a0)
	addi	a0,s0,-84
	jalr	a5
	mv	s3,a0
	beq	a0,zero,.L159
	mv	a1,a0
	mv	a0,s2
	call	ion_create_context
	bne	a0,zero,.L160
	lw	a5,0(s1)
	lla	a0,.LANCHOR1
	sw	s4,28(a5)
	call	mutex_unlock
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	j	.L144
.L160:
	lw	a5,4(s2)
	mv	a0,s3
	jalr	a5
	lla	a0,.LANCHOR1
	call	mutex_unlock
	lw	s3,76(sp)
	lw	s4,72(sp)
.L152:
	lw	s2,80(sp)
	li	a0,-1
	j	.L141
.L158:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L161
.L147:
	lla	a0,.LANCHOR1
	call	mutex_unlock
	j	.L152
.L159:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L162
	lw	s3,76(sp)
	lw	s4,72(sp)
	j	.L147
.L157:
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s4,72(sp)
	call	__stack_chk_fail
.L161:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,164
	lla	a3,.LANCHOR0+188
	lla	a2,.LC0
	lla	a0,.LC22
	call	_printk
	j	.L147
.L156:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lla	a3,.LANCHOR0+188
	li	a4,156
	lla	a2,.LC0
	lla	a0,.LC21
	call	_printk
	j	.L143
.L162:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,175
	lla	a3,.LANCHOR0+188
	lla	a2,.LC0
	lla	a0,.LC23
	call	_printk
	lw	s3,76(sp)
	lw	s4,72(sp)
	j	.L147
	.size	ion_alloc_open, .-ion_alloc_open
	.section	.rodata.str1.4
	.align	2
.LC24:
	.string	"%s: %s <%s:%u>: \033[40;31mg_context is NULL, please call ion_alloc_open\n\033[0m\n"
	.text
	.align	1
	.type	ion_alloc_get_ve_addr_offset, @function
ion_alloc_get_ve_addr_offset:
	lw	a5,g_context
	beq	a5,zero,.L164
	lw	a0,16(a5)
	ret
.L164:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L172
	li	a0,0
	ret
.L172:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,784
	lla	a3,.LANCHOR0+204
	lla	a2,.LC0
	lla	a0,.LC24
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	ion_alloc_get_ve_addr_offset, .-ion_alloc_get_ve_addr_offset
	.section	.rodata.str1.4
	.align	2
.LC25:
	.string	"%s: %s <%s:%u>: \033[40;31mcan not get fd!\n\033[0m\n"
	.align	2
.LC26:
	.string	"%s: %s <%s:%u>: fd err <= 0, will get new fd %d.\n"
	.align	2
.LC27:
	.string	"ion_alloc_get_fd, fd = 0x%08x vir= 0x%px\n"
	.align	2
.LC28:
	.string	"%s: %s <%s:%u>: \033[40;31mion_alloc_get_fd failed,no virtual address: 0x%px\n\033[0m\n"
	.align	2
.LC29:
	.string	"*** get_bufferfd: %d, flag = %d\n"
	.text
	.align	1
	.type	ion_alloc_get_fd, @function
ion_alloc_get_fd:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	beq	a0,zero,.L190
	sw	s2,16(sp)
	mv	s2,a0
	lla	a0,.LANCHOR1
	sw	s1,20(sp)
	sw	s4,8(sp)
	call	mutex_lock
	lw	a4,g_context
	lw	s1,4(a4)
	addi	a4,a4,4
	beq	s1,a4,.L177
.L182:
	lw	a5,12(s1)
	bltu	s2,a5,.L178
	lw	a3,16(s1)
	add	a5,a5,a3
	bltu	s2,a5,.L191
.L178:
	lw	s1,0(s1)
	bne	s1,a4,.L182
.L177:
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L192
.L183:
	li	s1,0
	li	s3,0
.L180:
	lla	a0,.LANCHOR1
	call	mutex_unlock
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L193
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s4,8(sp)
.L173:
	lw	ra,28(sp)
	lw	s0,24(sp)
	mv	a0,s3
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L190:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L194
	li	s3,0
.L197:
	lw	ra,28(sp)
	lw	s0,24(sp)
	mv	a0,s3
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L191:
	lw	s3,28(s1)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	ble	s3,zero,.L195
.L179:
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L196
	li	s1,1
	j	.L180
.L195:
	lw	a0,36(s1)
	call	CdcIonGetFd
	lw	a4,0(s4)
	sw	a0,28(s1)
	li	a5,3
	mv	s3,a0
	li	s1,1
	bgtu	a4,a5,.L180
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,810
	mv	a5,a0
	lla	a3,.LANCHOR0+236
	lla	a2,.LC0
	lla	a0,.LC26
	call	_printk
	j	.L179
.L196:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,815
	lla	a3,.LANCHOR0+236
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	mv	a2,s2
	mv	a1,s3
	lla	a0,.LC27
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	li	s1,1
	j	.L180
.L192:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,821
	mv	a5,s2
	lla	a3,.LANCHOR0+236
	lla	a2,.LC0
	lla	a0,.LC28
	call	_printk
	j	.L183
.L193:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,824
	lla	a3,.LANCHOR0+236
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	mv	a2,s1
	mv	a1,s3
	lla	a0,.LC29
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s4,8(sp)
	j	.L173
.L194:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,797
	lla	a3,.LANCHOR0+236
	lla	a2,.LC0
	lla	a0,.LC25
	call	_printk
	li	s3,0
	j	.L197
	.size	ion_alloc_get_fd, .-ion_alloc_get_fd
	.section	.rodata.str1.4
	.align	2
.LC30:
	.string	"%s: %s <%s:%u>: \033[40;31mcan not FREE NULL buffer\033[0m\n"
	.align	2
.LC31:
	.string	"%s: %s <%s:%u>: \033[40;31mion_alloc do not opened, should call ion_alloc_open() before ion_alloc_alloc(size)\033[0m\n"
	.align	2
.LC32:
	.string	"FREE phy= 0x%lx vir= 0x%px, size= %d"
	.align	2
.LC33:
	.string	"%s: %s <%s:%u>: \033[40;31mion_alloc_free failed, do not find virtual address: %p\033[0m\n"
	.text
	.align	1
	.type	ion_unimport_dma_buf, @function
ion_unimport_dma_buf:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a0,zero,.L216
	sw	s2,0(sp)
	mv	s2,a0
	lla	a0,.LANCHOR1
	call	mutex_lock
	lw	a5,g_context
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	beq	a5,zero,.L217
	sw	s1,4(sp)
	lw	s1,4(a5)
	addi	a5,a5,4
	bne	a5,s1,.L208
	j	.L204
.L205:
	lw	s1,0(s1)
	beq	a5,s1,.L204
.L208:
	lw	a4,12(s1)
	bne	s2,a4,.L205
	li	a5,2
	bleu	a3,a5,.L218
.L206:
	lw	a0,16(s1)
	mv	a1,s1
	call	CdcIonMunmap
	lw	a4,4(s1)
	lw	a3,0(s1)
	lla	a2,alloc_size_all
	lw	a5,0(a2)
	sw	a4,4(a3)
	sw	a3,0(a4)
	lw	a1,16(s1)
	li	a3,1048576
	li	a4,2097152
	addi	a3,a3,256
	addi	a4,a4,512
	sub	a5,a5,a1
	sw	a3,0(s1)
	sw	a4,4(s1)
	sw	a5,0(a2)
	beq	s1,zero,.L215
	mv	a0,s1
	call	kfree
	lw	s1,4(sp)
	j	.L203
.L204:
	li	a5,6
	bleu	a3,a5,.L219
.L215:
	lw	s1,4(sp)
.L203:
	lla	a0,.LANCHOR1
	call	mutex_unlock
	lw	s2,0(sp)
.L198:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L216:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L198
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,430
	lla	a3,.LANCHOR0+256
	lla	a2,.LC0
	lla	a0,.LC30
	call	_printk
	j	.L198
.L217:
	li	a5,6
	bgtu	a3,a5,.L203
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,437
	lla	a3,.LANCHOR0+256
	lla	a2,.LC0
	lla	a0,.LC31
	call	_printk
	j	.L203
.L219:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,457
	mv	a5,s2
	lla	a3,.LANCHOR0+256
	lla	a2,.LC0
	lla	a0,.LC33
	call	_printk
	lw	s1,4(sp)
	j	.L203
.L218:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,444
	lla	a3,.LANCHOR0+256
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a3,16(s1)
	lw	a2,12(s1)
	lw	a1,8(s1)
	lla	a0,.LC32
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L206
	.size	ion_unimport_dma_buf, .-ion_unimport_dma_buf
	.section	.rodata.str1.4
	.align	2
.LC34:
	.string	"%s: %s <%s:%u>: \033[40;31mcan not FREE NULL buffer \n\033[0m\n"
	.align	2
.LC35:
	.string	"%s: %s <%s:%u>: \033[40;31mion_alloc do not opened, should call ion_alloc_open()             before ion_alloc_alloc(size) \n\033[0m\n"
	.align	2
.LC36:
	.string	"FREE phy= 0x%lx vir= 0x%px, size= %d \n"
	.text
	.align	1
	.type	ion_alloc_pfree, @function
ion_alloc_pfree:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	beq	a0,zero,.L238
	sw	s2,16(sp)
	mv	s2,a0
	lla	a0,.LANCHOR1
	sw	s3,12(sp)
	call	mutex_lock
	lla	s3,g_context
	lw	a3,0(s3)
	lw	a2,CDC_GLOBAL_LOG_LEVEL
	beq	a3,zero,.L239
	sw	s1,20(sp)
	lw	s1,4(a3)
	addi	a5,a3,4
	bne	a5,s1,.L230
	j	.L226
.L227:
	lw	s1,0(s1)
	beq	a5,s1,.L226
.L230:
	lw	a4,12(s1)
	bne	s2,a4,.L227
	li	a5,2
	bleu	a2,a5,.L240
.L228:
	lw	a2,24(a3)
	lw	a1,20(a3)
	mv	a0,s1
	call	CdcIonFreeFd
	lw	a3,4(s1)
	lw	a2,0(s1)
	li	a4,1048576
	li	a5,2097152
	sw	a3,4(a2)
	sw	a2,0(a3)
	addi	a4,a4,256
	addi	a5,a5,512
	sw	a4,0(s1)
	sw	a5,4(s1)
	beq	s1,zero,.L237
	mv	a0,s1
	call	kfree
	lw	s1,20(sp)
	j	.L225
.L226:
	li	a5,6
	bleu	a2,a5,.L241
.L237:
	lw	s1,20(sp)
.L225:
	lla	a0,.LANCHOR1
	call	mutex_unlock
	lw	s2,16(sp)
	lw	s3,12(sp)
.L220:
	lw	ra,28(sp)
	lw	s0,24(sp)
	addi	sp,sp,32
	jr	ra
.L238:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L220
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,489
	lla	a3,.LANCHOR0+280
	lla	a2,.LC0
	lla	a0,.LC34
	call	_printk
	j	.L220
.L239:
	li	a5,6
	bgtu	a2,a5,.L225
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,500
	lla	a3,.LANCHOR0+280
	lla	a2,.LC0
	lla	a0,.LC35
	call	_printk
	j	.L225
.L241:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,548
	mv	a5,s2
	lla	a3,.LANCHOR0+280
	lla	a2,.LC0
	lla	a0,.LC33
	call	_printk
	lw	s1,20(sp)
	j	.L225
.L240:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,510
	lla	a3,.LANCHOR0+280
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a3,16(s1)
	lw	a2,12(s1)
	lw	a1,8(s1)
	lla	a0,.LC36
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a3,0(s3)
	j	.L228
	.size	ion_alloc_pfree, .-ion_alloc_pfree
	.align	1
	.type	ion_alloc_get_total_size, @function
ion_alloc_get_total_size:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,g_context
	beq	a5,zero,.L247
	lw	a0,0(a5)
	call	CdcIonGetTotalSize
.L242:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L247:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L248
	li	a0,-1
	j	.L242
.L248:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,689
	lla	a3,.LANCHOR0+296
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a0,-1
	j	.L242
	.size	ion_alloc_get_total_size, .-ion_alloc_get_total_size
	.section	.rodata.str1.4
	.align	2
.LC37:
	.string	"%s: %s <%s:%u>: \033[40;31mion_alloc not opened\033[0m\n"
	.align	2
.LC38:
	.string	"%s: %s <%s:%u>: \033[40;31minvalid size: %zu\033[0m\n"
	.align	2
.LC39:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC buffer node failed\033[0m\n"
	.align	2
.LC40:
	.string	"%s: %s <%s:%u>: \033[40;31mmmap dma_buf_fd=%d failed\033[0m\n"
	.align	2
.LC41:
	.string	"%s: %s <%s:%u>: \033[40;31mget_phy_addr failed for fd=%d\033[0m\n"
	.align	2
.LC42:
	.string	"imported dma_buf: fd=%d, iscache=%u, vir=%p, phy=0x%lx, size=%zu, total=%lu"
	.text
	.align	1
	.type	ion_import_dma_buf, @function
ion_import_dma_buf:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	addi	s0,sp,48
	sw	ra,44(sp)
	mv	s4,a0
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	lla	a0,.LANCHOR1
	mv	s1,a1
	sw	zero,-40(s0)
	lla	s3,g_context
	call	mutex_lock
	lw	a5,0(s3)
	beq	a5,zero,.L273
	bne	s1,zero,.L252
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L274
.L261:
	lla	a0,.LANCHOR1
	call	mutex_unlock
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	lw	a0,-40(s0)
	bne	a5,zero,.L275
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	addi	sp,sp,48
	jr	ra
.L252:
	lw	a0,kmalloc_caches+4
	li	a1,4096
	addi	a1,a1,-576
	li	a2,68
	sw	s2,32(sp)
	call	kmalloc_trace
	mv	s2,a0
	beq	a0,zero,.L276
	li	a2,68
	li	a1,0
	call	memset
	addi	a2,s0,-40
	mv	a1,s1
	mv	a0,s2
	sw	s4,28(s2)
	call	CdcIonMmap
	blt	a0,zero,.L277
	lw	a5,-40(s0)
	lw	a0,0(s3)
	mv	a2,s2
	mv	a1,s4
	sw	s4,28(s2)
	sw	s1,16(s2)
	sw	a5,12(s2)
	sw	a5,24(s2)
	call	get_phy_addr
	blt	a0,zero,.L278
	lw	a4,0(s3)
	lla	s3,alloc_size_all
	lw	a5,0(s3)
	lw	a3,8(a4)
	addi	a2,a4,4
	sw	s2,8(a4)
	sw	a3,4(s2)
	sw	a2,0(s2)
	sw	s2,0(a3)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	add	a5,a5,s1
	sw	a5,0(s3)
	li	a5,2
	bleu	a4,a5,.L259
.L272:
	lw	a5,-40(s0)
	beq	a5,zero,.L256
.L269:
	lw	s2,32(sp)
	j	.L261
.L278:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L279
.L258:
	mv	a0,s1
	mv	a1,s2
	call	CdcIonMunmap
.L270:
	sw	zero,-40(s0)
.L256:
	mv	a0,s2
	call	kfree
	lw	s2,32(sp)
	j	.L261
.L273:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L261
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,363
	lla	a3,.LANCHOR0+324
	lla	a2,.LC0
	lla	a0,.LC37
	call	_printk
	j	.L261
.L277:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L270
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,382
	mv	a5,s4
	lla	a3,.LANCHOR0+324
	lla	a2,.LC0
	lla	a0,.LC40
	call	_printk
	j	.L270
.L275:
	sw	s2,32(sp)
	call	__stack_chk_fail
.L276:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L269
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,374
	lla	a3,.LANCHOR0+324
	lla	a2,.LC0
	lla	a0,.LC39
	call	_printk
	lw	s2,32(sp)
	j	.L261
.L274:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,368
	li	a5,0
	lla	a3,.LANCHOR0+324
	lla	a2,.LC0
	lla	a0,.LC38
	call	_printk
	j	.L261
.L279:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,394
	mv	a5,s4
	lla	a3,.LANCHOR0+324
	lla	a2,.LC0
	lla	a0,.LC41
	call	_printk
	j	.L258
.L259:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,404
	lla	a3,.LANCHOR0+324
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a6,0(s3)
	lw	a4,8(s2)
	lw	a3,-40(s0)
	mv	a5,s1
	mv	a1,s4
	li	a2,1
	lla	a0,.LC42
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L272
	.size	ion_import_dma_buf, .-ion_import_dma_buf
	.section	.rodata.str1.4
	.align	2
.LC43:
	.string	"%s: %s <%s:%u>: \033[40;31mion_alloc do not opened\033[0m\n"
	.align	2
.LC44:
	.string	"%s: %s <%s:%u>: \033[40;31mcan not alloc size 0 \n\033[0m\n"
	.align	2
.LC45:
	.string	"ion alloc fd:%d size:%d"
	.align	2
.LC46:
	.string	"%s: %s <%s:%u>: \033[40;31malloc fd fail\n\033[0m\n"
	.align	2
.LC47:
	.string	"%s: %s <%s:%u>: \033[40;31mmmap fd fail\n\033[0m\n"
	.align	2
.LC48:
	.string	"%s: %s <%s:%u>: \033[40;31mget phy addr error\n\033[0m\n"
	.align	2
.LC49:
	.string	"iscache(%u), addr vir(0x%px), phy(0x%lx), size(%d), all size(%lu)"
	.align	2
.LC50:
	.string	"alloc succeed, addr_phy: 0x%lx, addr_vir_s: 0x%x, addr_vir_e: 0x%x, size: %d dma_buf_fd %d"
	.text
	.align	1
	.type	ion_alloc_palloc_base.isra.0, @function
ion_alloc_palloc_base.isra.0:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	addi	s0,sp,64
	sw	ra,60(sp)
	mv	s1,a0
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	lla	a0,.LANCHOR1
	mv	s4,a1
	sw	zero,-56(s0)
	lla	s3,g_context
	call	mutex_lock
	lw	a5,0(s3)
	beq	a5,zero,.L300
	ble	s1,zero,.L301
	lw	a0,kmalloc_caches+4
	li	a1,4096
	addi	a1,a1,-576
	li	a2,68
	sw	s2,48(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	call	kmalloc_trace
	mv	s2,a0
	lw	s6,0(s5)
	beq	a0,zero,.L302
	li	a2,68
	li	a1,0
	call	memset
	li	a5,2
	bleu	s6,a5,.L303
.L287:
	lw	a5,0(s3)
	mv	a3,s2
	mv	a2,s4
	lw	a0,0(a5)
	mv	a1,s1
	call	CdcDmaheapAllocFd
	blt	a0,zero,.L304
	addi	a2,s0,-56
	mv	a1,s1
	mv	a0,s2
	lw	s6,28(s2)
	call	CdcIonMmap
	blt	a0,zero,.L305
	lw	a0,0(s3)
	mv	a1,s6
	mv	a2,s2
	call	get_phy_addr
	lw	a4,0(s5)
	blt	a0,zero,.L306
	sw	s7,28(sp)
	lla	s6,alloc_size_all
	lw	a5,0(s6)
	li	s7,2
	add	a5,a5,s1
	sw	a5,0(s6)
	bleu	a4,s7,.L292
	lw	a0,-56(s0)
	sw	s1,16(s2)
	sw	a0,12(s2)
	sw	a0,24(s2)
.L293:
	mv	a2,s1
	li	a1,0
	call	memset
	lw	a5,0(s3)
	lw	a4,8(a5)
	addi	a3,a5,4
	sw	s2,8(a5)
	sw	a3,0(s2)
	sw	a4,4(s2)
	sw	s2,0(a4)
	lw	s2,48(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
	j	.L283
.L301:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L307
.L283:
	lla	a0,.LANCHOR1
	call	mutex_unlock
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	lw	a0,-56(s0)
	bne	a5,zero,.L308
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	addi	sp,sp,64
	jr	ra
.L305:
	lw	a4,0(s5)
	li	a5,6
	bleu	a4,a5,.L309
.L298:
	lw	s2,48(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	j	.L283
.L304:
	lw	a4,0(s5)
	li	a5,6
	bgtu	a4,a5,.L298
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,296
	lla	a3,.LANCHOR0+348
	lla	a2,.LC0
	lla	a0,.LC46
	call	_printk
	lw	s2,48(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	j	.L283
.L300:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L283
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,274
	lla	a3,.LANCHOR0+348
	lla	a2,.LC0
	lla	a0,.LC43
	call	_printk
	j	.L283
.L306:
	li	a5,6
	bleu	a4,a5,.L310
.L291:
	mv	a1,s2
	mv	a0,s1
	call	CdcIonMunmap
	lw	s2,48(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	j	.L283
.L308:
	sw	s2,48(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	call	__stack_chk_fail
.L302:
	li	a5,6
	bgtu	s6,a5,.L298
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,287
	lla	a3,.LANCHOR0+348
	lla	a2,.LC0
	lla	a0,.LC39
	call	_printk
	lw	s2,48(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	j	.L283
.L310:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,310
	lla	a3,.LANCHOR0+348
	lla	a2,.LC0
	lla	a0,.LC48
	call	_printk
	j	.L291
.L303:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,292
	lla	a3,.LANCHOR0+348
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a5,0(s3)
	mv	a2,s1
	lla	a0,.LC45
	lw	a1,0(a5)
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L287
.L307:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,280
	lla	a3,.LANCHOR0+348
	lla	a2,.LC0
	lla	a0,.LC44
	call	_printk
	j	.L283
.L309:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,303
	lla	a3,.LANCHOR0+348
	lla	a2,.LC0
	lla	a0,.LC47
	call	_printk
	lw	s2,48(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	j	.L283
.L292:
	sw	s8,24(sp)
	lla	s8,CDC_LOG_LEVEL_NAME
	lw	a1,8(s8)
	li	a4,316
	lla	a3,.LANCHOR0+348
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a5,0(s6)
	lw	a3,8(s2)
	lw	a2,12(s2)
	mv	a1,s4
	mv	a4,s1
	lla	a0,.LC49
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a0,-56(s0)
	lw	a5,0(s5)
	sw	s1,16(s2)
	sw	a0,12(s2)
	sw	a0,24(s2)
	bleu	a5,s7,.L311
	lw	s8,24(sp)
	j	.L293
.L311:
	lw	a1,8(s8)
	li	a4,322
	lla	a3,.LANCHOR0+348
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a2,-56(s0)
	lw	a5,28(s2)
	lw	a1,8(s2)
	add	a3,a2,s1
	mv	a4,s1
	lla	a0,.LC50
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a0,-56(s0)
	lw	s8,24(sp)
	j	.L293
	.size	ion_alloc_palloc_base.isra.0, .-ion_alloc_palloc_base.isra.0
	.align	1
	.type	ion_alloc_palloc, @function
ion_alloc_palloc:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a1,1
	call	ion_alloc_palloc_base.isra.0
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	ion_alloc_palloc, .-ion_alloc_palloc
	.align	1
	.type	ion_alloc_no_cache_palloc, @function
ion_alloc_no_cache_palloc:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a1,0
	call	ion_alloc_palloc_base.isra.0
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	ion_alloc_no_cache_palloc, .-ion_alloc_no_cache_palloc
	.align	1
	.type	ion_alloc_shutdown, @function
ion_alloc_shutdown:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	ion_alloc_shutdown, .-ion_alloc_shutdown
	.align	1
	.type	ion_alloc_read, @function
ion_alloc_read:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	call	memcpy
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	ion_alloc_read, .-ion_alloc_read
	.align	1
	.type	ion_alloc_write, @function
ion_alloc_write:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	call	memcpy
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	ion_alloc_write, .-ion_alloc_write
	.align	1
	.globl	__GetIonMemOpsS
	.type	__GetIonMemOpsS, @function
__GetIonMemOpsS:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	lla	a0,.LANCHOR1+20
	addi	sp,sp,16
	jr	ra
	.size	__GetIonMemOpsS, .-__GetIonMemOpsS
	.globl	g_mutex_alloc
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.14, @object
	.size	__FUNCTION__.14, 18
__FUNCTION__.14:
	.string	"ion_alloc_get_phy"
	.zero	2
	.type	__FUNCTION__.15, @object
	.size	__FUNCTION__.15, 19
__FUNCTION__.15:
	.string	"ion_alloc_free_phy"
	.zero	1
	.type	__FUNCTION__.12, @object
	.size	__FUNCTION__.12, 22
__FUNCTION__.12:
	.string	"ion_alloc_phy2vir_cpu"
	.zero	2
	.type	__FUNCTION__.10, @object
	.size	__FUNCTION__.10, 21
__FUNCTION__.10:
	.string	"ion_alloc_phy2vir_ve"
	.zero	3
	.type	__FUNCTION__.11, @object
	.size	__FUNCTION__.11, 22
__FUNCTION__.11:
	.string	"ion_alloc_vir2phy_cpu"
	.zero	2
	.type	__FUNCTION__.9, @object
	.size	__FUNCTION__.9, 21
__FUNCTION__.9:
	.string	"ion_alloc_vir2phy_ve"
	.zero	3
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 16
__FUNCTION__.3:
	.string	"ion_alloc_close"
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 19
__FUNCTION__.1:
	.string	"ion_create_context"
	.zero	1
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 16
__FUNCTION__.2:
	.string	"ion_alloc_open2"
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 15
__FUNCTION__.0:
	.string	"ion_alloc_open"
	.zero	1
	.type	__FUNCTION__.13, @object
	.size	__FUNCTION__.13, 29
__FUNCTION__.13:
	.string	"ion_alloc_get_ve_addr_offset"
	.zero	3
	.type	__FUNCTION__.16, @object
	.size	__FUNCTION__.16, 17
__FUNCTION__.16:
	.string	"ion_alloc_get_fd"
	.zero	3
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 21
__FUNCTION__.8:
	.string	"ion_unimport_dma_buf"
	.zero	3
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 16
__FUNCTION__.7:
	.string	"ion_alloc_pfree"
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 25
__FUNCTION__.4:
	.string	"ion_alloc_get_total_size"
	.zero	3
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 24
__FUNCTION__.6:
	.string	"ion_import_dma_buf_base"
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 22
__FUNCTION__.5:
	.string	"ion_alloc_palloc_base"
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	g_mutex_alloc, @object
	.size	g_mutex_alloc, 20
g_mutex_alloc:
	.word	0
	.word	0
	.zero	4
	.word	g_mutex_alloc+12
	.word	g_mutex_alloc+12
	.type	_ionMemOpsS, @object
	.size	_ionMemOpsS, 104
_ionMemOpsS:
	.word	ion_alloc_open
	.word	ion_alloc_open2
	.word	ion_alloc_close
	.word	ion_alloc_get_total_size
	.word	ion_alloc_palloc
	.word	ion_alloc_no_cache_palloc
	.word	ion_import_dma_buf
	.word	ion_alloc_pfree
	.word	ion_unimport_dma_buf
	.word	ion_alloc_flush_cache
	.word	ion_alloc_vir2phy_ve
	.word	ion_alloc_phy2vir_ve
	.word	ion_alloc_vir2phy_cpu
	.word	ion_alloc_phy2vir_cpu
	.word	ion_alloc_memset
	.word	ion_alloc_copy
	.word	ion_alloc_read
	.word	ion_alloc_write
	.word	ion_alloc_setup
	.word	ion_alloc_shutdown
	.word	ion_alloc_get_ve_addr_offset
	.word	ion_alloc_get_debug_info
	.word	ion_alloc_get_vir
	.word	ion_alloc_get_phy
	.word	ion_alloc_free_phy
	.word	ion_alloc_get_fd
	.section	.sbss,"aw",@nobits
	.align	2
	.type	alloc_size_all, @object
	.size	alloc_size_all, 4
alloc_size_all:
	.zero	4
	.type	g_context, @object
	.size	g_context, 4
g_context:
	.zero	4
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
