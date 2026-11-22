	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.align	1
	.globl	CdcIonGetPhyAddr
	.type	CdcIonGetPhyAddr, @function
CdcIonGetPhyAddr:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonGetPhyAddr, .-CdcIonGetPhyAddr
	.align	1
	.globl	CdcIonMap
	.type	CdcIonMap, @function
CdcIonMap:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonMap, .-CdcIonMap
	.align	1
	.globl	CdcIonImport
	.type	CdcIonImport, @function
CdcIonImport:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonImport, .-CdcIonImport
	.align	1
	.globl	CdcIonFree
	.type	CdcIonFree, @function
CdcIonFree:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonFree, .-CdcIonFree
	.align	1
	.globl	CdcIonOpen
	.type	CdcIonOpen, @function
CdcIonOpen:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	li	a0,1
	addi	sp,sp,16
	jr	ra
	.size	CdcIonOpen, .-CdcIonOpen
	.align	1
	.globl	CdcIonClose
	.type	CdcIonClose, @function
CdcIonClose:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonClose, .-CdcIonClose
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cedarc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: \033[40;31mion_map_kernel failed!!\n\033[0m\n"
	.text
	.align	1
	.globl	CdcIonMmap
	.type	CdcIonMmap, @function
CdcIonMmap:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	mv	s1,a0
	lw	a0,36(a0)
	sw	a2,-20(s0)
	call	dma_buf_vmap
	lw	a2,-20(s0)
	sw	a0,12(s1)
	sw	a0,24(s1)
	sw	a0,0(a2)
	lw	a5,12(s1)
	beq	a5,zero,.L14
	li	a4,-4096
	li	s1,1
	bleu	a5,a4,.L13
	.align	1
.L14:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,-1
	bgtu	a4,a5,.L13
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	lw	a1,24(a5)
	li	a4,58
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	.align	1
.L13:
	lw	ra,28(sp)
	lw	s0,24(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.size	CdcIonMmap, .-CdcIonMmap
	.align	1
	.globl	CdcIonMunmap
	.type	CdcIonMunmap, @function
CdcIonMunmap:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a5,a1
	lw	a0,36(a5)
	lw	a1,12(a1)
	call	dma_buf_vunmap
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,1
	addi	sp,sp,16
	jr	ra
	.size	CdcIonMunmap, .-CdcIonMunmap
	.align	1
	.globl	CdcIonGetMemType
	.type	CdcIonGetMemType, @function
CdcIonGetMemType:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonGetMemType, .-CdcIonGetMemType
	.align	1
	.globl	CdcIonGetTEEAddr
	.type	CdcIonGetTEEAddr, @function
CdcIonGetTEEAddr:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonGetTEEAddr, .-CdcIonGetTEEAddr
	.align	1
	.globl	CdcIonGetTotalSize
	.type	CdcIonGetTotalSize, @function
CdcIonGetTotalSize:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonGetTotalSize, .-CdcIonGetTotalSize
	.section	.rodata.str1.4
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: \033[40;31mfaile to look up %p in pagetable, ptr invalid\033[0m\n"
	.text
	.align	1
	.globl	CdcIonFlushCache
	.type	CdcIonFlushCache, @function
CdcIonFlushCache:
	addi	sp,sp,-464
	sw	s0,456(sp)
	sw	ra,460(sp)
	sw	s1,452(sp)
	addi	s0,sp,464
	srli	a4,a2,22
	mv	a5,a2
	lw	a2,432(tp)
	slli	a4,a4,2
	beq	a2,zero,.L31
	.align	1
.L51:
	lw	a2,36(a2)
	sw	a3,-452(s0)
	add	a4,a2,a4
	lw	a1,0(a4)
	andi	a4,a1,3
	beq	a4,zero,.L33
	srli	a1,a1,10
	lui	a2,%hi(va_pa_offset)
	lw	a2,%lo(va_pa_offset)(a2)
	bfoz	a4,a5,21,12
	slli	a1,a1,12
	lea.w	a4,a1,a4
	add	a4,a4,a2
	lw	s1,0(a4)
	andi	a4,s1,3
	beq	a4,zero,.L33
	srli	s1,s1,10
	slli	s1,s1,12
	bfoz	a4,a5,11,0
	or	s1,s1,a4
	beq	s1,zero,.L33
	li	a2,424
	li	a1,0
	addi	a0,s0,-440
	call	memset
	lui	a5,%hi(aw_ansc_dma_ops)
	addi	a5,a5,%lo(aw_ansc_dma_ops)
	lw	a3,-452(s0)
	bne	a5,zero,.L35
	li	a4,0
	mv	a1,s1
	li	a2,0
	addi	a0,s0,-440
	call	dma_direct_sync_single_for_device
	.align	1
.L30:
	lw	ra,460(sp)
	lw	s0,456(sp)
	lw	s1,452(sp)
	addi	sp,sp,464
	jr	ra
	.align	1
.L31:
	lui	a2,%hi(init_mm)
	addi	a2,a2,%lo(init_mm)
	j	.L51
	.align	1
.L35:
	lw	a5,44(a5)
	beq	a5,zero,.L30
	li	a4,0
	mv	a1,s1
	li	a2,0
	addi	a0,s0,-440
	jalr	a5
	j	.L30
	.align	1
.L33:
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,6
	bgtu	a3,a4,.L30
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a1)
	lui	a3,%hi(.LANCHOR0+12)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	li	a4,129
	addi	a3,a3,%lo(.LANCHOR0+12)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	j	.L30
	.size	CdcIonFlushCache, .-CdcIonFlushCache
	.section	.rodata.str1.4
	.align	2
.LC3:
	.string	"%s: %s <%s:%u>: \033[40;31mion_alloc failed, size=%d 0x%p!\033[0m\n"
	.text
	.align	1
	.globl	CdcIonAlloc
	.type	CdcIonAlloc, @function
CdcIonAlloc:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s2,16(sp)
	addi	s0,sp,32
	mv	s2,a1
	sw	ra,28(sp)
	sw	s1,20(sp)
	mv	a2,a4
	mv	a1,a3
	mv	a0,s2
	sw	a5,-20(s0)
	call	ion_alloc
	lw	a5,-20(s0)
	sw	a0,36(a5)
	beq	a0,zero,.L53
	li	a5,-4096
	li	s1,1
	bleu	a0,a5,.L52
	.align	1
.L53:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,-1
	bgtu	a4,a5,.L52
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	mv	a6,a0
	lui	a3,%hi(.LANCHOR0+32)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC3)
	lw	a1,24(a1)
	mv	a5,s2
	li	a4,140
	addi	a3,a3,%lo(.LANCHOR0+32)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC3)
	call	printk
	.align	1
.L52:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.size	CdcIonAlloc, .-CdcIonAlloc
	.align	1
	.globl	CdcIonShare
	.type	CdcIonShare, @function
CdcIonShare:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonShare, .-CdcIonShare
	.align	1
	.globl	CdcIonAllocFd
	.type	CdcIonAllocFd, @function
CdcIonAllocFd:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	call	CdcIonAlloc
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	CdcIonAllocFd, .-CdcIonAllocFd
	.section	.rodata.str1.4
	.align	2
.LC4:
	.string	"\0013sunxi:sunxi_vedma_buf is null\n"
	.align	2
.LC5:
	.string	"\0013sunxi:sunxi_vedma_buf_attach failed\n"
	.align	2
.LC6:
	.string	"\0013sunxi:sunxi_vedma_buf_map_attachment failed\n"
	.text
	.align	1
	.globl	get_phy_addr
	.type	get_phy_addr, @function
get_phy_addr:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s3,28(sp)
	sw	ra,44(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	addi	s0,sp,48
	lw	s2,36(a2)
	li	s3,-4096
	bleu	s2,s3,.L66
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L76:
	li	a0,-1
	j	.L65
	.align	1
.L66:
	lw	a0,32(a0)
	mv	s1,a2
	call	get_device
	mv	a1,a0
	mv	a0,s2
	call	dma_buf_attach
	mv	s2,a0
	bleu	a0,s3,.L68
	lui	a0,%hi(.LC5)
	addi	a0,a0,%lo(.LC5)
	call	printk
	.align	1
.L69:
	lw	a0,36(s1)
	mv	a1,s2
	call	dma_buf_detach
	j	.L76
	.align	1
.L68:
	li	a1,2
	call	dma_buf_map_attachment
	mv	a1,a0
	beq	a0,zero,.L70
	bleu	a0,s3,.L71
	.align	1
.L70:
	lui	a0,%hi(.LC6)
	addi	a0,a0,%lo(.LC6)
	sw	a1,-36(s0)
	call	printk
	lw	a1,-36(s0)
	li	a2,2
	mv	a0,s2
	call	dma_buf_unmap_attachment
	j	.L69
	.align	1
.L71:
	lw	a5,0(a0)
	lw	a5,16(a5)
	sw	a0,44(s1)
	li	a0,0
	sw	a5,8(s1)
	sw	s2,40(s1)
	.align	1
.L65:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	addi	sp,sp,48
	jr	ra
	.size	get_phy_addr, .-get_phy_addr
	.section	.rodata.str1.4
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC8:
	.string	"buf 0x%px priv 0x%px"
	.align	2
.LC9:
	.string	"\n"
	.align	2
.LC10:
	.string	"ssize %d file 0x%px vmapping_counter %d vmap_ptr 0x%px exp_name %s name %s "
	.text
	.align	1
	.globl	CdcIonFreeFd
	.type	CdcIonFreeFd, @function
CdcIonFreeFd:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	sw	s1,20(sp)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a4,2
	mv	s2,a0
	mv	s3,a5
	bgtu	a3,a4,.L78
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+44)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,223
	addi	a3,a3,%lo(.LANCHOR0+44)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a1,36(s2)
	lui	a0,%hi(.LC8)
	lw	a2,60(a1)
	addi	a0,a0,%lo(.LC8)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L78:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	lw	s1,36(s2)
	bgtu	a4,a5,.L79
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+44)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,228
	addi	a3,a3,%lo(.LANCHOR0+44)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a6,44(s1)
	lw	a5,40(s1)
	lw	a4,36(s1)
	lw	a3,32(s1)
	lw	a2,4(s1)
	lw	a1,0(s1)
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L79:
	lw	a1,44(s2)
	lw	a0,40(s2)
	li	a2,2
	call	dma_buf_unmap_attachment
	lw	a1,40(s2)
	lw	a0,36(s2)
	call	dma_buf_detach
	lw	a1,12(s2)
	beq	a1,zero,.L80
	mv	a0,s1
	call	dma_buf_vunmap
	sw	zero,12(s2)
	.align	1
.L80:
	mv	a0,s1
	call	dma_buf_put
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
	.size	CdcIonFreeFd, .-CdcIonFreeFd
	.align	1
	.globl	CdcIonSyncFd
	.type	CdcIonSyncFd, @function
CdcIonSyncFd:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonSyncFd, .-CdcIonSyncFd
	.align	1
	.globl	CdcIonQueryHeapCnt
	.type	CdcIonQueryHeapCnt, @function
CdcIonQueryHeapCnt:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonQueryHeapCnt, .-CdcIonQueryHeapCnt
	.align	1
	.globl	CdcIonQueryGetHeaps
	.type	CdcIonQueryGetHeaps, @function
CdcIonQueryGetHeaps:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonQueryGetHeaps, .-CdcIonQueryGetHeaps
	.align	1
	.globl	CdcDmaheapAllocFd
	.type	CdcDmaheapAllocFd, @function
CdcDmaheapAllocFd:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcDmaheapAllocFd, .-CdcDmaheapAllocFd
	.align	1
	.globl	CdcIonGetHeapMask
	.type	CdcIonGetHeapMask, @function
CdcIonGetHeapMask:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	li	a0,512
	addi	sp,sp,16
	jr	ra
	.size	CdcIonGetHeapMask, .-CdcIonGetHeapMask
	.align	1
	.globl	CdcIonGetCacheFlags
	.type	CdcIonGetCacheFlags, @function
CdcIonGetCacheFlags:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	snez	a0,a0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonGetCacheFlags, .-CdcIonGetCacheFlags
	.align	1
	.globl	CdcIonGetFd
	.type	CdcIonGetFd, @function
CdcIonGetFd:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a1,524288
	addi	a1,a1,2
	call	dma_buf_fd
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	CdcIonGetFd, .-CdcIonGetFd
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 11
__FUNCTION__.3:
	.string	"CdcIonMmap"
	.zero	1
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 17
__FUNCTION__.2:
	.string	"CdcIonFlushCache"
	.zero	3
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 12
__FUNCTION__.1:
	.string	"CdcIonAlloc"
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 13
__FUNCTION__.0:
	.string	"CdcIonFreeFd"
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
