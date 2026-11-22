	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.align	1
	.type	ion_alloc_get_vir, @function
ion_alloc_get_vir:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	ion_alloc_get_vir, .-ion_alloc_get_vir
	.align	1
	.type	ion_alloc_setup, @function
ion_alloc_setup:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	ion_alloc_setup, .-ion_alloc_setup
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"ionAlloc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: \033[40;31mcan not phy2vir NULL buffer \n\033[0m\n"
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: \033[40;31mion_alloc_phy2vir failed, do not find physical address: 0x%lx \n\033[0m\n"
	.text
	.align	1
	.type	ion_alloc_phy2vir_cpu, @function
ion_alloc_phy2vir_cpu:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	sw	s2,0(sp)
	mv	s1,a0
	bne	a0,zero,.L6
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L7
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	lw	a1,24(a5)
	li	a4,541
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	.align	1
.L7:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s2,0(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L6:
	lui	s2,%hi(.LANCHOR1)
	addi	a0,s2,%lo(.LANCHOR1)
	call	mutex_lock
	lui	a5,%hi(g_context)
	lw	a5,%lo(g_context)(a5)
	lw	a2,4(a5)
	addi	a4,a5,4
	.align	1
.L12:
	mv	a3,a2
	lw	a2,0(a2)
	bne	a3,a4,.L10
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L11
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	lw	a1,24(a1)
	mv	a5,s1
	li	a4,559
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	.align	1
.L11:
	li	s1,0
	j	.L9
	.align	1
.L10:
	lw	a5,8(a3)
	bltu	s1,a5,.L12
	lw	a1,16(a3)
	add	a1,a5,a1
	bgeu	s1,a1,.L12
	sub	a5,s1,a5
	lw	s1,12(a3)
	add	s1,s1,a5
	.align	1
.L9:
	addi	a0,s2,%lo(.LANCHOR1)
	call	mutex_unlock
	j	.L7
	.size	ion_alloc_phy2vir_cpu, .-ion_alloc_phy2vir_cpu
	.section	.rodata.str1.4
	.align	2
.LC3:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC4:
	.string	"**22 phy offset = %x"
	.align	2
.LC5:
	.string	"\n"
	.text
	.align	1
	.type	ion_alloc_phy2vir_ve, @function
ion_alloc_phy2vir_ve:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	mv	s2,a0
	lui	s1,%hi(g_context)
	bgtu	a4,a5,.L15
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+24)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC3)
	li	a4,576
	addi	a3,a3,%lo(.LANCHOR0+24)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC3)
	call	printk
	lw	a5,%lo(g_context)(s1)
	lui	a0,%hi(.LC4)
	lw	a1,16(a5)
	addi	a0,a0,%lo(.LC4)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC5)
	addi	a0,a0,%lo(.LC5)
	call	printk
	.align	1
.L15:
	mv	a0,s2
	call	ion_alloc_phy2vir_cpu
	lw	a5,%lo(g_context)(s1)
	lw	ra,12(sp)
	lw	a5,16(a5)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	sub	a0,a0,a5
	addi	sp,sp,16
	jr	ra
	.size	ion_alloc_phy2vir_ve, .-ion_alloc_phy2vir_ve
	.section	.rodata.str1.4
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: \033[40;31mion_alloc_vir2phy failed, do not find virtual address: 0x%px\033[0m\n"
	.text
	.align	1
	.type	ion_alloc_vir2phy_cpu, @function
ion_alloc_vir2phy_cpu:
	beq	a0,zero,.L28
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s2,16(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	sw	s1,20(sp)
	lui	s2,%hi(.LANCHOR1)
	sw	a0,-20(s0)
	addi	a0,s2,%lo(.LANCHOR1)
	call	mutex_lock
	lui	a4,%hi(g_context)
	lw	a4,%lo(g_context)(a4)
	lw	a5,-20(s0)
	lw	a2,4(a4)
	addi	a4,a4,4
	.align	1
.L25:
	mv	a3,a2
	lw	a2,0(a2)
	bne	a3,a4,.L21
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,6
	li	s1,0
	bgtu	a3,a4,.L20
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a1)
	lui	a3,%hi(.LANCHOR0+48)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	li	a4,524
	addi	a3,a3,%lo(.LANCHOR0+48)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	j	.L20
	.align	1
.L21:
	lw	a1,12(a3)
	bgtu	a1,a5,.L25
	lw	a0,16(a3)
	add	a0,a1,a0
	bgeu	a5,a0,.L25
	lw	s1,8(a3)
	sub	a5,a5,a1
	add	s1,a5,s1
	.align	1
.L20:
	addi	a0,s2,%lo(.LANCHOR1)
	call	mutex_unlock
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L28:
	ret
	.size	ion_alloc_vir2phy_cpu, .-ion_alloc_vir2phy_cpu
	.section	.rodata.str1.4
	.align	2
.LC7:
	.string	"**11 phy offset = %x"
	.text
	.align	1
	.type	ion_alloc_vir2phy_ve, @function
ion_alloc_vir2phy_ve:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	mv	s2,a0
	lui	s1,%hi(g_context)
	bgtu	a4,a5,.L32
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+72)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC3)
	li	a4,569
	addi	a3,a3,%lo(.LANCHOR0+72)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC3)
	call	printk
	lw	a5,%lo(g_context)(s1)
	lui	a0,%hi(.LC7)
	lw	a1,16(a5)
	addi	a0,a0,%lo(.LC7)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC5)
	addi	a0,a0,%lo(.LC5)
	call	printk
	.align	1
.L32:
	mv	a0,s2
	call	ion_alloc_vir2phy_cpu
	lw	a5,%lo(g_context)(s1)
	lw	ra,12(sp)
	lw	a5,16(a5)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	sub	a0,a0,a5
	addi	sp,sp,16
	jr	ra
	.size	ion_alloc_vir2phy_ve, .-ion_alloc_vir2phy_ve
	.section	.rodata.str1.4
	.align	2
.LC8:
	.string	"palloc: %d MB, %d KB, %d B\n"
	.text
	.align	1
	.type	ion_alloc_get_debug_info, @function
ion_alloc_get_debug_info:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	addi	s0,sp,48
	sw	ra,44(sp)
	lui	s1,%hi(.LANCHOR1)
	mv	s3,a0
	addi	a0,s1,%lo(.LANCHOR1)
	mv	s2,a1
	call	mutex_lock
	lui	a5,%hi(g_context)
	lw	a5,%lo(g_context)(a5)
	li	a4,0
	lw	a3,4(a5)
	addi	a5,a5,4
	.align	1
.L35:
	lw	a2,0(a3)
	bne	a3,a5,.L36
	addi	a0,s1,%lo(.LANCHOR1)
	sw	a4,-36(s0)
	call	mutex_unlock
	lw	a4,-36(s0)
	li	a3,1024
	li	a2,1048576
	div	a3,a4,a3
	lui	a1,%hi(.LC8)
	addi	a1,a1,%lo(.LC8)
	mv	a0,s3
	div	a2,a4,a2
	call	sprintf
	ble	a0,s2,.L37
	mv	a0,s2
	.align	1
.L37:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L36:
	lw	a3,16(a3)
	add	a4,a4,a3
	mv	a3,a2
	j	.L35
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
	.align	1
	.type	ion_alloc_flush_cache, @function
ion_alloc_flush_cache:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lui	a5,%hi(g_context)
	lw	a5,%lo(g_context)(a5)
	mv	a2,a0
	lw	a0,0(a5)
	mv	a3,a1
	li	a1,0
	call	CdcIonFlushCache
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	ion_alloc_flush_cache, .-ion_alloc_flush_cache
	.section	.rodata.str1.4
	.align	2
.LC9:
	.string	"%s: %s <%s:%u>: \033[40;31mg_context is NULL, please call ion_alloc_open\n\033[0m\n"
	.text
	.align	1
	.type	ion_alloc_get_ve_addr_offset, @function
ion_alloc_get_ve_addr_offset:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	sw	s1,4(sp)
	lui	a5,%hi(g_context)
	lw	a5,%lo(g_context)(a5)
	beq	a5,zero,.L46
	lw	s1,16(a5)
	.align	1
.L45:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L46:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,0
	bgtu	a4,a5,.L45
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a5)
	lui	a3,%hi(.LANCHOR0+96)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC9)
	li	a4,680
	addi	a3,a3,%lo(.LANCHOR0+96)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC9)
	call	printk
	j	.L45
	.size	ion_alloc_get_ve_addr_offset, .-ion_alloc_get_ve_addr_offset
	.section	.rodata.str1.4
	.align	2
.LC10:
	.string	"%s: %s <%s:%u>: \033[40;31mcan not get fd!\n\033[0m\n"
	.align	2
.LC11:
	.string	"%s: %s <%s:%u>: fd err %d, will get new fd.\n"
	.align	2
.LC12:
	.string	"ion_alloc_get_fd, fd = 0x%08x vir= 0x%px\n"
	.align	2
.LC13:
	.string	"%s: %s <%s:%u>: \033[40;31mion_alloc_get_fd failed,no virtual address: 0x%px\n\033[0m\n"
	.align	2
.LC14:
	.string	"*** get_bufferfd: %d, flag = %d\n"
	.text
	.align	1
	.type	ion_alloc_get_fd, @function
ion_alloc_get_fd:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	bne	a0,zero,.L51
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,0
	bgtu	a4,a5,.L50
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+128)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC10)
	lw	a1,24(a5)
	li	a4,693
	addi	a3,a3,%lo(.LANCHOR0+128)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L50:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L51:
	lui	s4,%hi(.LANCHOR1)
	mv	s3,a0
	addi	a0,s4,%lo(.LANCHOR1)
	call	mutex_lock
	lui	a5,%hi(g_context)
	lw	a5,%lo(g_context)(a5)
	lw	a3,4(a5)
	addi	a5,a5,4
	.align	1
.L61:
	mv	s2,a3
	lw	a3,0(a3)
	bne	s2,a5,.L57
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s2,0
	li	s1,0
	bgtu	a4,a5,.L56
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a1)
	lui	a3,%hi(.LANCHOR0+128)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC13)
	mv	a5,s3
	li	a4,717
	addi	a3,a3,%lo(.LANCHOR0+128)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC13)
	call	printk
	j	.L56
	.align	1
.L57:
	lw	a4,12(s2)
	bltu	s3,a4,.L61
	lw	a2,16(s2)
	add	a4,a4,a2
	bgeu	s3,a4,.L61
	lw	s1,28(s2)
	lui	s5,%hi(CDC_GLOBAL_LOG_LEVEL)
	bgt	s1,zero,.L54
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	li	a5,3
	bgtu	a4,a5,.L55
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+128)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC11)
	lw	a1,12(a1)
	mv	a5,s1
	li	a4,705
	addi	a3,a3,%lo(.LANCHOR0+128)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	call	printk
	.align	1
.L55:
	lw	a0,36(s2)
	call	CdcIonGetFd
	mv	s1,a0
	sw	a0,28(s2)
	.align	1
.L54:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	li	a5,2
	li	s2,1
	bgtu	a4,a5,.L56
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+128)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC3)
	li	a4,711
	addi	a3,a3,%lo(.LANCHOR0+128)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC3)
	call	printk
	lui	a0,%hi(.LC12)
	addi	a0,a0,%lo(.LC12)
	mv	a2,s3
	mv	a1,s1
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC5)
	addi	a0,a0,%lo(.LC5)
	call	printk
	.align	1
.L56:
	addi	a0,s4,%lo(.LANCHOR1)
	call	mutex_unlock
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	bgtu	a4,a5,.L50
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+128)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC3)
	li	a4,720
	addi	a3,a3,%lo(.LANCHOR0+128)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC3)
	call	printk
	lui	a0,%hi(.LC14)
	mv	a2,s2
	mv	a1,s1
	addi	a0,a0,%lo(.LC14)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC5)
	addi	a0,a0,%lo(.LC5)
	call	printk
	j	.L50
	.size	ion_alloc_get_fd, .-ion_alloc_get_fd
	.section	.rodata.str1.4
	.align	2
.LC15:
	.string	"%s: %s <%s:%u>: \033[40;31mcan not FREE NULL buffer \n\033[0m\n"
	.align	2
.LC16:
	.string	"%s: %s <%s:%u>: \033[40;31mion_alloc do not opened, should call ion_alloc_open()             before ion_alloc_alloc(size) \n\033[0m\n"
	.align	2
.LC17:
	.string	"FREE phy= 0x%lx vir= 0x%px, size= %d \n"
	.align	2
.LC18:
	.string	"%s: %s <%s:%u>: \033[40;31mion_alloc_free failed, do not find virtual address: 0x%px\033[0m\n"
	.text
	.align	1
	.type	ion_alloc_pfree, @function
ion_alloc_pfree:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	bne	a0,zero,.L64
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L63
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC15)
	lw	a1,24(a5)
	li	a4,404
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC15)
	call	printk
	.align	1
.L63:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L64:
	lui	s2,%hi(.LANCHOR1)
	sw	a0,-36(s0)
	addi	a0,s2,%lo(.LANCHOR1)
	call	mutex_lock
	lui	a3,%hi(g_context)
	lw	a4,%lo(g_context)(a3)
	lw	a5,-36(s0)
	mv	s3,a3
	bne	a4,zero,.L66
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L68
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC16)
	lw	a1,24(a5)
	li	a4,415
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC16)
	call	printk
	.align	1
.L68:
	addi	a0,s2,%lo(.LANCHOR1)
	call	mutex_unlock
	j	.L63
	.align	1
.L66:
	lw	a3,4(a4)
	addi	a4,a4,4
	.align	1
.L69:
	mv	s1,a3
	lw	a3,0(a3)
	bne	s1,a4,.L72
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,6
	bgtu	a3,a4,.L68
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a1)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC18)
	li	a4,463
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC18)
	call	printk
	j	.L68
	.align	1
.L72:
	lw	a2,12(s1)
	bne	a5,a2,.L69
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	bgtu	a4,a5,.L70
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC3)
	li	a4,425
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC3)
	call	printk
	lw	a3,16(s1)
	lw	a2,12(s1)
	lw	a1,8(s1)
	lui	a0,%hi(.LC17)
	addi	a0,a0,%lo(.LC17)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC5)
	addi	a0,a0,%lo(.LC5)
	call	printk
	.align	1
.L70:
	lw	a5,%lo(g_context)(s3)
	mv	a0,s1
	lw	a2,24(a5)
	lw	a1,20(a5)
	call	CdcIonFreeFd
	lw	a5,4(s1)
	lw	a4,0(s1)
	sw	a5,4(a4)
	sw	a4,0(a5)
	li	a5,1048576
	addi	a5,a5,256
	sw	a5,0(s1)
	li	a5,2097152
	addi	a5,a5,512
	sw	a5,4(s1)
	beq	s1,zero,.L68
	mv	a0,s1
	call	kfree
	j	.L68
	.size	ion_alloc_pfree, .-ion_alloc_pfree
	.section	.rodata.str1.4
	.align	2
.LC19:
	.string	"%s: %s <%s:%u>: \033[40;31mcontext is null\033[0m\n"
	.text
	.align	1
	.type	ion_alloc_get_total_size, @function
ion_alloc_get_total_size:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	sw	s1,4(sp)
	lui	a5,%hi(g_context)
	lw	a5,%lo(g_context)(a5)
	bne	a5,zero,.L79
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,-1
	bgtu	a4,a5,.L78
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+164)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC19)
	lw	a1,24(a5)
	li	a4,585
	addi	a3,a3,%lo(.LANCHOR0+164)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC19)
	call	printk
	.align	1
.L78:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L79:
	lw	a0,0(a5)
	call	CdcIonGetTotalSize
	mv	s1,a0
	j	.L78
	.size	ion_alloc_get_total_size, .-ion_alloc_get_total_size
	.section	.rodata.str1.4
	.align	2
.LC20:
	.string	"%s: %s <%s:%u>: \033[40;31mion_alloc do not opened\033[0m\n"
	.align	2
.LC21:
	.string	"%s: %s <%s:%u>: \033[40;31mcan not alloc size 0 \n\033[0m\n"
	.align	2
.LC22:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC buffer node failed\033[0m\n"
	.align	2
.LC23:
	.string	"ion alloc fd:%d size:%d heap:%d, falgs:%d"
	.align	2
.LC24:
	.string	"%s: %s <%s:%u>: \033[40;31malloc fd fail\n\033[0m\n"
	.align	2
.LC25:
	.string	"%s: %s <%s:%u>: \033[40;31mmmap fd fail\n\033[0m\n"
	.align	2
.LC26:
	.string	"%s: %s <%s:%u>: \033[40;31mget phy addr error\n\033[0m\n"
	.align	2
.LC27:
	.string	"iscache(%u), addr vir(0x%px), phy(0x%lx), size(%d), all size(%lu)"
	.align	2
.LC28:
	.string	"alloc succeed, addr_phy: 0x%lx, addr_vir: 0x%px, size: %d dma_buf_fd %d"
	.text
	.align	1
	.type	ion_alloc_palloc_base.constprop.0, @function
ion_alloc_palloc_base.constprop.0:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s2,48(sp)
	addi	s0,sp,64
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s8,24(sp)
	sw	ra,60(sp)
	sw	s1,52(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	lui	s5,%hi(.LANCHOR1)
	mv	s2,a0
	addi	a0,s5,%lo(.LANCHOR1)
	mv	s8,a1
	lui	s4,%hi(g_context)
	sw	zero,-52(s0)
	call	mutex_lock
	lw	a5,%lo(g_context)(s4)
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	bne	a5,zero,.L84
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L86
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+192)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC20)
	lw	a1,24(a5)
	li	a4,298
	addi	a3,a3,%lo(.LANCHOR0+192)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC20)
	.align	1
.L98:
	call	printk
	.align	1
.L86:
	addi	a0,s5,%lo(.LANCHOR1)
	call	mutex_unlock
	lw	a0,-52(s0)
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
	addi	sp,sp,64
	jr	ra
	.align	1
.L84:
	bgt	s2,zero,.L87
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L86
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+192)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC21)
	lw	a1,24(a5)
	li	a4,304
	addi	a3,a3,%lo(.LANCHOR0+192)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC21)
	j	.L98
	.align	1
.L87:
	lui	a5,%hi(kmalloc_caches)
	addi	a5,a5,%lo(kmalloc_caches)
	lw	a0,24(a5)
	li	a1,4096
	addi	a1,a1,-576
	call	kmem_cache_alloc
	mv	s1,a0
	bne	a0,zero,.L89
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L86
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+192)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC22)
	lw	a1,24(a5)
	li	a4,311
	addi	a3,a3,%lo(.LANCHOR0+192)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC22)
	j	.L98
	.align	1
.L89:
	li	a2,60
	li	a1,0
	call	memset
	call	CdcIonGetHeapMask
	mv	s6,a0
	mv	a0,s8
	call	CdcIonGetCacheFlags
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	mv	s7,a0
	bgtu	a4,a5,.L90
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+192)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC3)
	li	a4,318
	addi	a3,a3,%lo(.LANCHOR0+192)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC3)
	call	printk
	lw	a5,%lo(g_context)(s4)
	lui	a0,%hi(.LC23)
	lw	a1,0(a5)
	addi	a0,a0,%lo(.LC23)
	mv	a4,s7
	mv	a3,s6
	mv	a2,s2
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC5)
	addi	a0,a0,%lo(.LC5)
	call	printk
	.align	1
.L90:
	lw	a0,%lo(g_context)(s4)
	mv	a5,s1
	lw	a0,0(a0)
	mv	a4,s7
	mv	a3,s6
	li	a2,4096
	mv	a1,s2
	call	CdcIonAllocFd
	bge	a0,zero,.L91
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L86
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+192)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC24)
	lw	a1,24(a5)
	li	a4,328
	addi	a3,a3,%lo(.LANCHOR0+192)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC24)
	j	.L98
	.align	1
.L91:
	addi	a2,s0,-52
	mv	a1,s2
	mv	a0,s1
	lw	s7,28(s1)
	call	CdcIonMmap
	bge	a0,zero,.L92
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L86
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+192)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC25)
	lw	a1,24(a5)
	li	a4,335
	addi	a3,a3,%lo(.LANCHOR0+192)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC25)
	j	.L98
	.align	1
.L92:
	lw	a0,%lo(g_context)(s4)
	mv	a2,s1
	mv	a1,s7
	call	get_phy_addr
	bge	a0,zero,.L93
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L94
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+192)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC26)
	lw	a1,24(a5)
	li	a4,342
	addi	a3,a3,%lo(.LANCHOR0+192)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC26)
	call	printk
	.align	1
.L94:
	mv	a1,s1
	mv	a0,s2
	call	CdcIonMunmap
	j	.L86
	.align	1
.L93:
	lui	s6,%hi(alloc_size_all)
	lw	a5,%lo(alloc_size_all)(s6)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	add	a5,a5,s2
	sw	a5,%lo(alloc_size_all)(s6)
	li	a5,2
	bgtu	a4,a5,.L95
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+192)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC3)
	li	a4,348
	addi	a3,a3,%lo(.LANCHOR0+192)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC3)
	call	printk
	lw	a5,%lo(alloc_size_all)(s6)
	lw	a3,8(s1)
	lw	a2,12(s1)
	lui	a0,%hi(.LC27)
	addi	a0,a0,%lo(.LC27)
	mv	a4,s2
	mv	a1,s8
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC5)
	addi	a0,a0,%lo(.LC5)
	call	printk
	.align	1
.L95:
	lw	a5,-52(s0)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	sw	a5,12(s1)
	sw	a5,24(s1)
	sw	s2,16(s1)
	li	a5,2
	sw	s7,28(s1)
	bgtu	a4,a5,.L96
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+192)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC3)
	li	a4,355
	addi	a3,a3,%lo(.LANCHOR0+192)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC3)
	call	printk
	lw	a4,28(s1)
	lw	a2,-52(s0)
	lw	a1,8(s1)
	lui	a0,%hi(.LC28)
	addi	a0,a0,%lo(.LC28)
	mv	a3,s2
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC5)
	addi	a0,a0,%lo(.LC5)
	call	printk
	.align	1
.L96:
	lw	a0,-52(s0)
	mv	a2,s2
	li	a1,0
	call	memset
	lw	a5,%lo(g_context)(s4)
	lw	a4,8(a5)
	sw	s1,8(a5)
	addi	a5,a5,4
	sw	a5,0(s1)
	sw	a4,4(s1)
	sw	s1,0(a4)
	j	.L86
	.size	ion_alloc_palloc_base.constprop.0, .-ion_alloc_palloc_base.constprop.0
	.align	1
	.type	ion_alloc_palloc, @function
ion_alloc_palloc:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a1,1
	call	ion_alloc_palloc_base.constprop.0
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
	call	ion_alloc_palloc_base.constprop.0
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	ion_alloc_no_cache_palloc, .-ion_alloc_no_cache_palloc
	.section	.rodata.str1.4
	.align	2
.LC29:
	.string	"ion pfree: fd:%d, iommu_addr:%lx\n"
	.align	2
.LC30:
	.string	"%s: %s <%s:%u>: \033[40;31mVeFreeIommuAddr error\n\033[0m\n"
	.text
	.align	1
	.type	ion_alloc_free_phy, @function
ion_alloc_free_phy:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	lui	a5,%hi(g_context)
	lw	a2,%lo(g_context)(a5)
	lui	a3,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a3)
	bne	a2,zero,.L104
	li	a5,6
	bleu	a4,a5,.L105
	.align	1
.L111:
	li	a5,-1
	.align	1
.L103:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	mv	a0,a5
	addi	sp,sp,48
	jr	ra
	.align	1
.L105:
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+216)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC19)
	lw	a1,24(a5)
	li	a4,625
	addi	a3,a3,%lo(.LANCHOR0+216)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC19)
	.align	1
.L112:
	call	printk
	j	.L111
	.align	1
.L104:
	mv	s1,a5
	sw	a0,-40(s0)
	li	a5,2
	sw	a1,-36(s0)
	mv	s2,a0
	mv	s3,a1
	mv	s4,a3
	bgtu	a4,a5,.L107
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+216)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC3)
	li	a4,630
	addi	a3,a3,%lo(.LANCHOR0+216)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC3)
	call	printk
	lui	a0,%hi(.LC29)
	addi	a0,a0,%lo(.LC29)
	mv	a2,s3
	mv	a1,s2
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC5)
	addi	a0,a0,%lo(.LC5)
	call	printk
	.align	1
.L107:
	lw	a5,%lo(g_context)(s1)
	addi	a1,s0,-40
	lw	a4,20(a5)
	lw	a0,24(a5)
	lw	a4,96(a4)
	jalr	a4
	li	a5,0
	bge	a0,zero,.L103
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,6
	bgtu	a4,a5,.L111
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+216)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC30)
	lw	a1,24(a5)
	li	a4,634
	addi	a3,a3,%lo(.LANCHOR0+216)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC30)
	j	.L112
	.size	ion_alloc_free_phy, .-ion_alloc_free_phy
	.section	.rodata.str1.4
	.align	2
.LC31:
	.string	"%s: %s <%s:%u>: \033[40;31mget iommu addr maybe wrong:%x\033[0m\n"
	.text
	.align	1
	.type	ion_alloc_get_phy, @function
ion_alloc_get_phy:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	sw	s1,20(sp)
	lui	a5,%hi(g_context)
	lw	a5,%lo(g_context)(a5)
	bne	a5,zero,.L114
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bleu	a4,a5,.L115
	.align	1
.L120:
	li	a0,-1
	.align	1
.L113:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L115:
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a5)
	lui	a3,%hi(.LANCHOR0+236)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC19)
	li	a4,602
	addi	a3,a3,%lo(.LANCHOR0+236)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC19)
	call	printk
	j	.L120
	.align	1
.L114:
	lw	a4,20(a5)
	sw	a0,-24(s0)
	lw	a4,92(a4)
	lw	a0,24(a5)
	mv	s1,a1
	addi	a1,s0,-24
	jalr	a4
	lw	a5,-20(s0)
	andi	a4,a5,255
	beq	a4,zero,.L117
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,6
	bgtu	a3,a4,.L120
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a1)
	lui	a3,%hi(.LANCHOR0+236)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC31)
	li	a4,610
	addi	a3,a3,%lo(.LANCHOR0+236)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC31)
	call	printk
	j	.L120
	.align	1
.L117:
	li	a0,0
	sw	a5,0(s1)
	j	.L113
	.size	ion_alloc_get_phy, .-ion_alloc_get_phy
	.section	.rodata.str1.4
	.align	2
.LC32:
	.string	"%s: %s <%s:%u>: ion context already create, ref_count:%d\n\n"
	.align	2
.LC33:
	.string	"%s: %s <%s:%u>: \033[40;31mcreate ion allocator failed, out of memory\n\033[0m\n"
	.align	2
.LC34:
	.string	"%s: %s <%s:%u>: g_context = 0x%px \n\n"
	.align	2
.LC35:
	.string	"cedar_dev"
	.align	2
.LC36:
	.string	"%s: %s <%s:%u>: \033[40;31mopen ion failed\033[0m\n"
	.align	2
.LC37:
	.string	"%s: %s <%s:%u>: ion alloc open ok\n"
	.text
	.align	1
	.type	ion_alloc_open2, @function
ion_alloc_open2:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	sw	s6,0(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	sw	s2,16(sp)
	lui	s1,%hi(.LANCHOR1)
	mv	s6,a0
	addi	a0,s1,%lo(.LANCHOR1)
	mv	s5,a1
	lui	s4,%hi(g_context)
	call	mutex_lock
	lw	a4,%lo(g_context)(s4)
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	beq	a4,zero,.L122
	lw	a5,12(a4)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	addi	a5,a5,1
	sw	a5,12(a4)
	li	a4,3
	bgtu	a3,a4,.L123
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+256)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC32)
	lw	a1,12(a1)
	li	a4,85
	addi	a3,a3,%lo(.LANCHOR0+256)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC32)
	call	printk
	.align	1
.L123:
	addi	a0,s1,%lo(.LANCHOR1)
	li	s1,0
	call	mutex_unlock
	.align	1
.L121:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	lw	s6,0(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L122:
	lui	a5,%hi(kmalloc_caches)
	addi	a5,a5,%lo(kmalloc_caches)
	lw	a0,24(a5)
	li	a1,4096
	addi	a1,a1,-576
	call	kmem_cache_alloc
	sw	a0,%lo(g_context)(s4)
	mv	a5,a0
	bne	a0,zero,.L125
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	li	s1,-1
	bgtu	a4,a5,.L121
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+256)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC33)
	lw	a1,24(a5)
	li	a4,93
	addi	a3,a3,%lo(.LANCHOR0+256)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC33)
	.align	1
.L134:
	call	printk
	j	.L121
	.align	1
.L125:
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a4,3
	mv	s2,s4
	bgtu	a3,a4,.L126
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+256)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC34)
	lw	a1,12(a1)
	li	a4,98
	addi	a3,a3,%lo(.LANCHOR0+256)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC34)
	call	printk
	.align	1
.L126:
	lw	s4,%lo(g_context)(s2)
	li	a2,36
	li	a1,0
	mv	a0,s4
	call	memset
	call	CdcIonOpen
	sw	a0,0(s4)
	lw	s4,%lo(g_context)(s2)
	lui	a0,%hi(.LC35)
	addi	a0,a0,%lo(.LC35)
	call	cedar_get_device
	sw	a0,32(s4)
	lw	s4,%lo(g_context)(s2)
	lw	a5,0(s4)
	bne	a5,zero,.L127
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L128
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+256)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC36)
	lw	a1,24(a5)
	li	a4,109
	addi	a3,a3,%lo(.LANCHOR0+256)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC36)
	call	printk
	.align	1
.L128:
	lw	a0,%lo(g_context)(s2)
	bne	a0,zero,.L129
	.align	1
.L130:
	addi	a0,s1,%lo(.LANCHOR1)
	sw	zero,%lo(g_context)(s2)
	li	s1,-1
	call	mutex_unlock
	j	.L121
	.align	1
.L127:
	sw	s6,20(s4)
	sw	s5,24(s4)
	lw	a5,52(s6)
	mv	a0,s5
	jalr	a5
	lw	a5,%lo(g_context)(s2)
	sw	a0,16(s4)
	addi	a4,a5,4
	sw	a4,4(a5)
	sw	a4,8(a5)
	lw	a4,12(a5)
	addi	a0,s1,%lo(.LANCHOR1)
	addi	a4,a4,1
	sw	a4,12(a5)
	call	mutex_unlock
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,3
	li	s1,0
	bgtu	a4,a5,.L121
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+256)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC37)
	lw	a1,12(a5)
	li	a4,127
	addi	a3,a3,%lo(.LANCHOR0+256)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC37)
	j	.L134
	.align	1
.L129:
	call	kfree
	j	.L130
	.size	ion_alloc_open2, .-ion_alloc_open2
	.section	.rodata.str1.4
	.align	2
.LC38:
	.string	"%s: %s <%s:%u>: \033[40;31mget ve ops failed\033[0m\n"
	.align	2
.LC39:
	.string	"%s: %s <%s:%u>: \033[40;31minit ve ops failed\033[0m\n"
	.text
	.align	1
	.type	ion_alloc_open, @function
ion_alloc_open:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s2,64(sp)
	sw	s6,48(sp)
	addi	s0,sp,80
	sw	ra,76(sp)
	sw	s1,68(sp)
	sw	s3,60(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	lui	s2,%hi(.LANCHOR1)
	addi	a0,s2,%lo(.LANCHOR1)
	lui	s6,%hi(g_context)
	call	mutex_lock
	lw	a4,%lo(g_context)(s6)
	beq	a4,zero,.L136
	lw	a5,12(a4)
	mv	s1,s2
	addi	a5,a5,1
	sw	a5,12(a4)
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,3
	bgtu	a3,a4,.L137
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+272)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC32)
	lw	a1,12(a1)
	li	a4,148
	addi	a3,a3,%lo(.LANCHOR0+272)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC32)
	call	printk
	.align	1
.L137:
	addi	a0,s1,%lo(.LANCHOR1)
	li	s1,0
	call	mutex_unlock
	.align	1
.L135:
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	lw	s6,48(sp)
	mv	a0,s1
	lw	s1,68(sp)
	addi	sp,sp,80
	jr	ra
	.align	1
.L136:
	addi	a0,s2,%lo(.LANCHOR1)
	call	mutex_unlock
	li	a0,0
	call	GetVeOpsS
	mv	s3,a0
	bne	a0,zero,.L139
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bleu	a4,a5,.L140
	.align	1
.L146:
	li	s1,-1
	j	.L135
	.align	1
.L140:
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+272)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC38)
	lw	a1,24(a5)
	li	a4,157
	addi	a3,a3,%lo(.LANCHOR0+272)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC38)
	.align	1
.L147:
	call	printk
	j	.L146
	.align	1
.L139:
	li	a2,36
	li	a1,0
	addi	a0,s0,-68
	call	memset
	li	s5,1
	sw	s5,-64(s0)
	lw	a5,0(s3)
	addi	a0,s0,-68
	jalr	a5
	mv	s4,a0
	bne	a0,zero,.L142
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L146
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+272)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC39)
	lw	a1,24(a5)
	li	a4,169
	addi	a3,a3,%lo(.LANCHOR0+272)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC39)
	j	.L147
	.align	1
.L142:
	mv	a1,a0
	mv	a0,s3
	call	ion_alloc_open2
	mv	s1,a0
	beq	a0,zero,.L144
	lw	a5,4(s3)
	mv	a0,s4
	jalr	a5
	j	.L146
	.align	1
.L144:
	addi	a0,s2,%lo(.LANCHOR1)
	call	mutex_lock
	lw	a5,%lo(g_context)(s6)
	addi	a0,s2,%lo(.LANCHOR1)
	sw	s5,28(a5)
	call	mutex_unlock
	j	.L135
	.size	ion_alloc_open, .-ion_alloc_open
	.align	1
	.type	ion_alloc_shutdown, @function
ion_alloc_shutdown:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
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
	.section	.rodata.str1.4
	.align	2
.LC40:
	.string	"%s: %s <%s:%u>: \033[40;31mref cnt error, please check!\033[0m\n"
	.align	2
.LC41:
	.string	"%s: %s <%s:%u>: ref cnt: %d > 1, do not FREE \n\n"
	.align	2
.LC42:
	.string	"%s: %s <%s:%u>: release g_context = 0x%px \n\n"
	.align	2
.LC43:
	.string	"ion_alloc_close del item phy= 0x%lx vir= 0x%px, size= %d \n"
	.align	2
.LC44:
	.string	"%s: %s <%s:%u>: ion_alloc_close ok\n\n"
	.text
	.align	1
	.type	ion_alloc_close, @function
ion_alloc_close:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	addi	s0,sp,48
	sw	ra,44(sp)
	sw	s1,36(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s8,8(sp)
	sw	s9,4(sp)
	sw	s10,0(sp)
	lui	s3,%hi(.LANCHOR1)
	addi	a0,s3,%lo(.LANCHOR1)
	lui	s2,%hi(g_context)
	call	mutex_lock
	lw	a5,%lo(g_context)(s2)
	lui	s4,%hi(CDC_GLOBAL_LOG_LEVEL)
	bne	a5,zero,.L155
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,6
	bgtu	a4,a5,.L180
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+288)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC40)
	lw	a1,24(a5)
	li	a4,193
	addi	a3,a3,%lo(.LANCHOR0+288)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC40)
	.align	1
.L179:
	call	printk
	.align	1
.L180:
	addi	a0,s3,%lo(.LANCHOR1)
	call	mutex_unlock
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
	lw	s10,0(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L155:
	lw	a3,12(a5)
	li	a2,1
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	ble	a3,a2,.L159
	li	a5,3
	bgtu	a4,a5,.L160
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	mv	a5,a3
	lui	a2,%hi(.LC0)
	lui	a3,%hi(.LANCHOR0+288)
	lui	a0,%hi(.LC41)
	lw	a1,12(a1)
	li	a4,199
	addi	a3,a3,%lo(.LANCHOR0+288)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC41)
	call	printk
	.align	1
.L160:
	lw	a4,%lo(g_context)(s2)
	lw	a5,12(a4)
	addi	a5,a5,-1
	sw	a5,12(a4)
	j	.L180
	.align	1
.L159:
	li	a3,3
	bgtu	a4,a3,.L161
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+288)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC42)
	lw	a1,12(a1)
	li	a4,205
	addi	a3,a3,%lo(.LANCHOR0+288)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC42)
	call	printk
	.align	1
.L161:
	lw	a5,%lo(g_context)(s2)
	lui	s6,%hi(.LANCHOR0+288)
	lw	s1,4(a5)
	lui	s7,%hi(CDC_LOG_LEVEL_NAME)
	lw	s5,0(s1)
	addi	s6,s6,%lo(.LANCHOR0+288)
	addi	s7,s7,%lo(CDC_LOG_LEVEL_NAME)
	lui	s8,%hi(.LC0)
	lui	s9,%hi(.LC3)
	lui	s10,%hi(.LC43)
	.align	1
.L162:
	lw	a5,%lo(g_context)(s2)
	addi	a4,a5,4
	bne	s1,a4,.L165
	lw	a0,0(a5)
	call	CdcIonClose
	lw	a5,%lo(g_context)(s2)
	lw	a4,28(a5)
	beq	a4,zero,.L166
	lw	a4,20(a5)
	lw	a0,24(a5)
	lw	a4,4(a4)
	jalr	a4
	.align	1
.L166:
	lw	a0,%lo(g_context)(s2)
	beq	a0,zero,.L167
	call	kfree
	.align	1
.L167:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,3
	sw	zero,%lo(g_context)(s2)
	bgtu	a4,a5,.L180
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+288)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC44)
	lw	a1,12(a5)
	li	a4,251
	addi	a3,a3,%lo(.LANCHOR0+288)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC44)
	j	.L179
	.align	1
.L165:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,2
	bgtu	a4,a5,.L163
	lw	a1,8(s7)
	li	a4,211
	mv	a3,s6
	addi	a2,s8,%lo(.LC0)
	addi	a0,s9,%lo(.LC3)
	call	printk
	lw	a3,16(s1)
	lw	a2,12(s1)
	lw	a1,8(s1)
	addi	a0,s10,%lo(.LC43)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC5)
	addi	a0,a0,%lo(.LC5)
	call	printk
	.align	1
.L163:
	lw	a5,4(s1)
	lw	a4,0(s1)
	sw	a5,4(a4)
	sw	a4,0(a5)
	li	a5,1048576
	addi	a5,a5,256
	sw	a5,0(s1)
	li	a5,2097152
	addi	a5,a5,512
	sw	a5,4(s1)
	beq	s1,zero,.L164
	mv	a0,s1
	call	kfree
	.align	1
.L164:
	mv	s1,s5
	lw	s5,0(s5)
	j	.L162
	.size	ion_alloc_close, .-ion_alloc_close
	.section	.rodata.str1.4
	.align	2
.LC45:
	.string	"%s: %s <%s:%u>: *** get __GetIonMemOpsS ***\n"
	.text
	.align	1
	.globl	__GetIonMemOpsS
	.type	__GetIonMemOpsS, @function
__GetIonMemOpsS:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,3
	bgtu	a4,a5,.L184
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,12(a5)
	lui	a3,%hi(.LANCHOR0+304)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC45)
	li	a4,754
	addi	a3,a3,%lo(.LANCHOR0+304)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC45)
	call	printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	lui	a0,%hi(.LANCHOR1+12)
	addi	a0,a0,%lo(.LANCHOR1+12)
	addi	sp,sp,16
	jr	ra
	.align	1
.L184:
	lui	a0,%hi(.LANCHOR1+12)
	addi	a0,a0,%lo(.LANCHOR1+12)
	ret
	.size	__GetIonMemOpsS, .-__GetIonMemOpsS
	.globl	g_mutex_alloc
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.9, @object
	.size	__FUNCTION__.9, 22
__FUNCTION__.9:
	.string	"ion_alloc_phy2vir_cpu"
	.zero	2
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 21
__FUNCTION__.7:
	.string	"ion_alloc_phy2vir_ve"
	.zero	3
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 22
__FUNCTION__.8:
	.string	"ion_alloc_vir2phy_cpu"
	.zero	2
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 21
__FUNCTION__.6:
	.string	"ion_alloc_vir2phy_ve"
	.zero	3
	.type	__FUNCTION__.10, @object
	.size	__FUNCTION__.10, 29
__FUNCTION__.10:
	.string	"ion_alloc_get_ve_addr_offset"
	.zero	3
	.type	__FUNCTION__.13, @object
	.size	__FUNCTION__.13, 17
__FUNCTION__.13:
	.string	"ion_alloc_get_fd"
	.zero	3
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 16
__FUNCTION__.5:
	.string	"ion_alloc_pfree"
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 25
__FUNCTION__.3:
	.string	"ion_alloc_get_total_size"
	.zero	3
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 22
__FUNCTION__.4:
	.string	"ion_alloc_palloc_base"
	.zero	2
	.type	__FUNCTION__.12, @object
	.size	__FUNCTION__.12, 19
__FUNCTION__.12:
	.string	"ion_alloc_free_phy"
	.zero	1
	.type	__FUNCTION__.11, @object
	.size	__FUNCTION__.11, 18
__FUNCTION__.11:
	.string	"ion_alloc_get_phy"
	.zero	2
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 16
__FUNCTION__.1:
	.string	"ion_alloc_open2"
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 15
__FUNCTION__.0:
	.string	"ion_alloc_open"
	.zero	1
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 16
__FUNCTION__.2:
	.string	"ion_alloc_close"
	.type	__FUNCTION__.14, @object
	.size	__FUNCTION__.14, 16
__FUNCTION__.14:
	.string	"__GetIonMemOpsS"
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	g_mutex_alloc, @object
	.size	g_mutex_alloc, 12
g_mutex_alloc:
	.word	0
	.word	g_mutex_alloc+4
	.word	g_mutex_alloc+4
	.type	_ionMemOpsS, @object
	.size	_ionMemOpsS, 100
_ionMemOpsS:
	.word	ion_alloc_open
	.word	ion_alloc_open2
	.word	ion_alloc_close
	.word	ion_alloc_get_total_size
	.word	ion_alloc_palloc
	.word	ion_alloc_no_cache_palloc
	.word	ion_alloc_pfree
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
	.zero	4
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
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
