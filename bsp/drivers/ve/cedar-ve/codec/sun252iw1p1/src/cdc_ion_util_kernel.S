	.option nopic
	.text
	.align	1
	.globl	CdcIonGetPhyAddr
	.type	CdcIonGetPhyAddr, @function
CdcIonGetPhyAddr:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonGetPhyAddr, .-CdcIonGetPhyAddr
	.align	1
	.globl	CdcIonMap
	.type	CdcIonMap, @function
CdcIonMap:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonMap, .-CdcIonMap
	.align	1
	.globl	CdcIonImport
	.type	CdcIonImport, @function
CdcIonImport:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonImport, .-CdcIonImport
	.align	1
	.globl	CdcIonFree
	.type	CdcIonFree, @function
CdcIonFree:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonFree, .-CdcIonFree
	.align	1
	.globl	CdcIonOpen
	.type	CdcIonOpen, @function
CdcIonOpen:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,1
	addi	sp,sp,16
	jr	ra
	.size	CdcIonOpen, .-CdcIonOpen
	.align	1
	.globl	CdcIonClose
	.type	CdcIonClose, @function
CdcIonClose:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonClose, .-CdcIonClose
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cdc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: \033[40;31mion_map_kernel failed!!\n\033[0m\n"
	.text
	.align	1
	.globl	CdcIonMmap
	.type	CdcIonMmap, @function
CdcIonMmap:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	s1,a0
	lw	a0,36(a0)
	addi	a1,s1,56
	mv	s2,a2
	call	dma_buf_vmap
	lw	a5,56(s1)
	sw	a5,12(s1)
	beq	a0,zero,.L24
	sw	zero,12(s1)
	sw	zero,0(s2)
.L16:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L25
	li	a0,-1
.L26:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L24:
	sw	a5,0(s2)
	beq	a5,zero,.L16
	li	a4,-4096
	li	a0,1
	bgtu	a5,a4,.L16
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L25:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,106
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a0,-1
	j	.L26
	.size	CdcIonMmap, .-CdcIonMmap
	.align	1
	.globl	CdcIonMunmap
	.type	CdcIonMunmap, @function
CdcIonMunmap:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a0,36(a1)
	addi	a1,a1,56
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
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonGetMemType, .-CdcIonGetMemType
	.align	1
	.globl	CdcIonGetTEEAddr
	.type	CdcIonGetTEEAddr, @function
CdcIonGetTEEAddr:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonGetTEEAddr, .-CdcIonGetTEEAddr
	.align	1
	.globl	CdcIonGetTotalSize
	.type	CdcIonGetTotalSize, @function
CdcIonGetTotalSize:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonGetTotalSize, .-CdcIonGetTotalSize
	.section	.rodata.str1.4
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC3:
	.string	"the_flush, start:%p, end:%llx, size:%llx\n"
	.align	2
.LC4:
	.string	"\n"
	.text
	.align	1
	.globl	CdcIonFlushCache
	.type	CdcIonFlushCache, @function
CdcIonFlushCache:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L41
	ret
.L41:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	mv	s1,a2
	mv	s2,a3
	li	a4,142
	lla	a3,.LANCHOR0+12
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	add	a2,s1,s2
	srai	a5,s2,31
	srai	a3,s1,31
	sltu	a1,a2,s1
	add	a3,a3,a5
	mv	a4,s2
	add	a3,a1,a3
	lla	a0,.LC3
	mv	a1,s1
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.size	CdcIonFlushCache, .-CdcIonFlushCache
	.section	.rodata.str1.4
	.align	2
.LC5:
	.string	"size_pool"
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: \033[40;31mdma_heap_find failed\n\033[0m\n"
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: \033[40;31mdma_heap_buffer alloc failed\n\033[0m\n"
	.align	2
.LC8:
	.string	"%s: %s <%s:%u>: \033[40;31mion_alloc failed, size=%d 0x%p!\033[0m\n"
	.text
	.align	1
	.globl	CdcIonAlloc
	.type	CdcIonAlloc, @function
CdcIonAlloc:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lla	a0,.LC5
	mv	s2,a1
	mv	s1,a5
	call	dma_heap_find
	beq	a0,zero,.L56
	li	a3,0
	li	a2,2
	mv	a1,s2
	call	dma_heap_buffer_alloc
	li	a5,-4096
	bgtu	a0,a5,.L57
	sw	a0,36(s1)
	beq	a0,zero,.L58
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	li	a0,1
	addi	sp,sp,32
	jr	ra
.L56:
	sw	s3,12(sp)
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s3)
	li	a5,6
	bleu	a4,a5,.L44
.L48:
	sw	zero,36(s1)
.L49:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s3,12(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	li	a0,-1
	addi	sp,sp,32
	jr	ra
.L57:
	sw	s3,12(sp)
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s3)
	li	a5,6
	bgtu	a4,a5,.L48
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,67
	lla	a3,.LANCHOR0+32
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	sw	zero,36(s1)
	j	.L50
.L58:
	sw	s3,12(sp)
	lla	s3,CDC_GLOBAL_LOG_LEVEL
.L50:
	lw	a4,0(s3)
	li	a5,6
	bgtu	a4,a5,.L49
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a6,0
	mv	a5,s2
	li	a4,156
	lla	a3,.LANCHOR0+48
	lla	a2,.LC0
	lla	a0,.LC8
	call	_printk
	j	.L49
.L44:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,62
	lla	a3,.LANCHOR0+32
	lla	a2,.LC0
	lla	a0,.LC6
	call	_printk
	sw	zero,36(s1)
	j	.L50
	.size	CdcIonAlloc, .-CdcIonAlloc
	.align	1
	.globl	CdcIonShare
	.type	CdcIonShare, @function
CdcIonShare:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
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
.LC9:
	.string	"\0013sunxi:sunxi_ve dma_buf is null\n"
	.align	2
.LC10:
	.string	"\0013sunxi:sunxi_ve dma_buf_attach failed\n"
	.align	2
.LC11:
	.string	"\0013sunxi:sunxi_ve dma_buf_map_attachment failed\n"
	.text
	.align	1
	.globl	get_phy_addr
	.type	get_phy_addr, @function
get_phy_addr:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s3,28(sp)
	sw	ra,44(sp)
	sw	s2,32(sp)
	addi	s0,sp,48
	lw	s2,36(a2)
	li	s3,-4096
	bgtu	s2,s3,.L74
	sw	s1,36(sp)
	lw	a0,32(a0)
	mv	s1,a2
	call	get_device
	mv	a1,a0
	mv	a0,s2
	call	dma_buf_attach
	mv	s2,a0
	bgtu	a0,s3,.L75
	li	a1,2
	call	dma_buf_map_attachment
	mv	a1,a0
	beq	a0,zero,.L68
	bgtu	a0,s3,.L68
	lw	a5,0(a0)
	li	a0,0
	lw	a5,12(a5)
	sw	a1,44(s1)
	sw	s2,40(s1)
	sw	a5,8(s1)
	lw	s1,36(sp)
.L63:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	addi	sp,sp,48
	jr	ra
.L74:
	lla	a0,.LC9
	call	_printk
	li	a0,-1
	j	.L63
.L68:
	lla	a0,.LC11
	sw	a1,-36(s0)
	call	_printk
	lw	a1,-36(s0)
	mv	a0,s2
	li	a2,2
	call	dma_buf_unmap_attachment
.L67:
	lw	a0,36(s1)
	mv	a1,s2
	call	dma_buf_detach
	lw	s1,36(sp)
	li	a0,-1
	j	.L63
.L75:
	lla	a0,.LC10
	call	_printk
	j	.L67
	.size	get_phy_addr, .-get_phy_addr
	.section	.rodata.str1.4
	.align	2
.LC12:
	.string	"buf 0x%px priv 0x%px"
	.align	2
.LC13:
	.string	"ssize %d file 0x%px vmapping_counter %d exp_name %s name %s "
	.text
	.align	1
	.globl	CdcIonFreeFd
	.type	CdcIonFreeFd, @function
CdcIonFreeFd:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s3)
	li	s2,2
	mv	s1,a0
	bleu	a5,s2,.L88
	lw	s3,36(a0)
.L79:
	lw	a1,44(s1)
	lw	a0,40(s1)
	li	a2,2
	call	dma_buf_unmap_attachment
	lw	a1,40(s1)
	lw	a0,36(s1)
	call	dma_buf_detach
	lw	a5,12(s1)
	beq	a5,zero,.L81
	lw	a0,36(s1)
	addi	a1,s1,56
	call	dma_buf_vunmap
	sw	zero,12(s1)
.L81:
	lw	a5,28(s1)
	ble	a5,zero,.L89
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L89:
	mv	a0,s3
	call	dma_buf_put
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L88:
	sw	s4,8(sp)
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,8(s4)
	li	a4,239
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lw	a1,36(s1)
	lla	a0,.LC12
	lw	a2,56(a1)
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	lw	a5,0(s3)
	lw	s3,36(s1)
	bleu	a5,s2,.L90
	lw	s4,8(sp)
	j	.L79
.L90:
	lw	a1,8(s4)
	li	a4,244
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lw	a5,36(s3)
	lw	a4,32(s3)
	lw	a3,20(s3)
	lw	a2,4(s3)
	lw	a1,0(s3)
	lla	a0,.LC13
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	lw	s4,8(sp)
	j	.L79
	.size	CdcIonFreeFd, .-CdcIonFreeFd
	.align	1
	.globl	CdcIonSyncFd
	.type	CdcIonSyncFd, @function
CdcIonSyncFd:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonSyncFd, .-CdcIonSyncFd
	.align	1
	.globl	CdcIonQueryHeapCnt
	.type	CdcIonQueryHeapCnt, @function
CdcIonQueryHeapCnt:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonQueryHeapCnt, .-CdcIonQueryHeapCnt
	.align	1
	.globl	CdcIonQueryGetHeaps
	.type	CdcIonQueryGetHeaps, @function
CdcIonQueryGetHeaps:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonQueryGetHeaps, .-CdcIonQueryGetHeaps
	.align	1
	.globl	CdcDmaheapAllocFd
	.type	CdcDmaheapAllocFd, @function
CdcDmaheapAllocFd:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a5,a3
	li	a4,0
	li	a3,512
	li	a2,4096
	call	CdcIonAlloc
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	CdcDmaheapAllocFd, .-CdcDmaheapAllocFd
	.align	1
	.globl	CdcIonGetHeapMask
	.type	CdcIonGetHeapMask, @function
CdcIonGetHeapMask:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,512
	addi	sp,sp,16
	jr	ra
	.size	CdcIonGetHeapMask, .-CdcIonGetHeapMask
	.align	1
	.globl	CdcIonGetCacheFlags
	.type	CdcIonGetCacheFlags, @function
CdcIonGetCacheFlags:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcIonGetCacheFlags, .-CdcIonGetCacheFlags
	.align	1
	.globl	CdcIonGetFd
	.type	CdcIonGetFd, @function
CdcIonGetFd:
	addi	sp,sp,-16
	li	a1,524288
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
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
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 11
__FUNCTION__.4:
	.string	"CdcIonMmap"
	.zero	1
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 17
__FUNCTION__.3:
	.string	"CdcIonFlushCache"
	.zero	3
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 15
__FUNCTION__.1:
	.string	"get_dma_buffer"
	.zero	1
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 12
__FUNCTION__.2:
	.string	"CdcIonAlloc"
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 13
__FUNCTION__.0:
	.string	"CdcIonFreeFd"
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
