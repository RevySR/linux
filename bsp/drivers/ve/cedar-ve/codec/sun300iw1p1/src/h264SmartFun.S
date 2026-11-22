	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.align	1
	.type	get_order, @function
get_order:
	addi	sp,sp,-16
	addi	a0,a0,-1
	sw	s0,12(sp)
	addi	s0,sp,16
	srli	a5,a0,12
	li	a0,0
	beq	a5,zero,.L1
	li	a4,-65536
	and	a4,a5,a4
	bne	a4,zero,.L8
	slli	a5,a5,16
	li	a4,-16777216
	and	a4,a5,a4
	li	a0,16
	bne	a4,zero,.L4
	.align	1
.L3:
	slli	a5,a5,8
	addi	a0,a0,-8
	.align	1
.L4:
	li	a4,-268435456
	and	a4,a5,a4
	bne	a4,zero,.L5
	slli	a5,a5,4
	addi	a0,a0,-4
	.align	1
.L5:
	li	a4,-1073741824
	and	a4,a5,a4
	bne	a4,zero,.L6
	slli	a5,a5,2
	addi	a0,a0,-2
	.align	1
.L6:
	blt	a5,zero,.L1
	addi	a0,a0,-1
	.align	1
.L1:
	lw	s0,12(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L8:
	li	a0,32
	j	.L3
	.size	get_order, .-get_order
	.globl	__floatsidf
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC4:
	.string	"cedarc"
	.align	2
.LC5:
	.string	"%s: %s <%s:%u>: update_interval should be [1, inf), now force be 1.\n"
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: hor_region_num should be [2, PicWidth16Align/32), now force be %d\n"
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: ver_region_num should be [2, PicHeight16Align/32), now force be %d\n"
	.align	2
.LC8:
	.string	"%s: %s <%s:%u>: large_mv_th should be [0, 511], now force be %d\n"
	.align	2
.LC9:
	.string	"%s: %s <%s:%u>: large_mad_th should be [0, 511], now force be %d\n"
	.globl	__ltsf2
	.globl	__gtsf2
	.align	2
.LC13:
	.string	"%s: %s <%s:%u>: large_mv_ratio_th should be [0, 100.0f], now force be %.1f\n"
	.align	2
.LC16:
	.string	"%s: %s <%s:%u>: non_zero_mv_ratio_th should be [0, 100.0f], now force be %.1f\n"
	.align	2
.LC19:
	.string	"%s: %s <%s:%u>: large_mad_ratio_th should be [0, 100.0f], now force be %.1f\n"
	.align	2
.LC20:
	.string	"%s: %s <%s:%u>: background_weight should be [0, 15], now force be %d\n"
	.align	2
.LC21:
	.string	"%s: %s <%s:%u>: WbYuv is be used, now en_check_mad force be 0\n"
	.align	2
.LC22:
	.string	"%s: %s <%s:%u>: en_check_mv and en_check_mad can not all be 0, now en_check_mv force be 1\n"
	.align	2
.LC23:
	.string	"%s: %s <%s:%u>: en_check_mv and en_check_mad can not all be 0, now en_check_mad force be 1\n"
	.globl	__fixdfsi
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC10:
	.word	1120403456
	.align	2
.LC11:
	.word	1097859072
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC12:
	.word	0
	.word	1076756480
	.section	.srodata.cst4
	.align	2
.LC14:
	.word	1101004800
	.section	.srodata.cst8
	.align	3
.LC15:
	.word	0
	.word	1077149696
	.section	.srodata.cst4
	.align	2
.LC17:
	.word	1092616192
	.section	.srodata.cst8
	.align	3
.LC18:
	.word	0
	.word	1076101120
	.section	.srodata.cst4
	.align	2
.LC24:
	.word	1094713344
	.align	2
.LC25:
	.word	1102053376
	.align	2
.LC26:
	.word	1099956224
	.text
	.align	1
	.globl	H264InitMotionSearch
	.type	H264InitMotionSearch, @function
H264InitMotionSearch:
	addi	sp,sp,-48
	sw	ra,44(sp)
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s5,20(sp)
	sw	s8,8(sp)
	sw	s9,4(sp)
	sw	s10,0(sp)
	addi	s0,sp,48
	li	s3,24576
	li	a5,4096
	add	a5,a0,a5
	add	s4,a0,s3
	mv	s1,a0
	mv	s2,a1
	mv	a0,a2
	addi	s3,s3,-964
	lw	s8,1368(a5)
	lw	s5,1372(a5)
	lw	s10,-952(s4)
	lw	s9,-948(s4)
	call	__floatsidf
	add	s3,s1,s3
	call	log2
	mv	s6,a0
	mv	s7,a1
	beq	s2,zero,.L12
	lw	a5,0(s2)
	lw	a4,8(s2)
	sw	a5,-964(s4)
	lw	a5,4(s2)
	sw	a5,-960(s4)
	beq	a4,zero,.L12
	bgt	a5,zero,.L14
	li	a5,1
	sw	a5,4(s2)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,3
	bgtu	a4,a5,.L14
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC5)
	lw	a1,12(a5)
	li	a4,92
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC5)
	call	printk
	.align	1
.L14:
	li	a4,4096
	add	a4,s1,a4
	lw	a4,1320(a4)
	lw	a5,12(s2)
	li	a3,1
	srli	a4,a4,5
	ble	a5,a3,.L16
	bleu	a5,a4,.L17
	.align	1
.L16:
	li	a3,2
	bge	a5,a3,.L18
	li	a5,2
	.align	1
.L18:
	bltu	a5,a4,.L19
	mv	a5,a4
	.align	1
.L19:
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	sw	a5,12(s2)
	li	a4,5
	bgtu	a3,a4,.L17
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC6)
	lw	a1,20(a1)
	li	a4,96
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC6)
	call	printk
	.align	1
.L17:
	li	a4,4096
	add	a4,s1,a4
	lw	a4,1324(a4)
	lw	a5,16(s2)
	li	a3,1
	srli	a4,a4,5
	ble	a5,a3,.L21
	bleu	a5,a4,.L22
	.align	1
.L21:
	li	a3,2
	bge	a5,a3,.L23
	li	a5,2
	.align	1
.L23:
	bltu	a5,a4,.L24
	mv	a5,a4
	.align	1
.L24:
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	sw	a5,16(s2)
	li	a4,5
	bgtu	a3,a4,.L22
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC7)
	lw	a1,20(a1)
	li	a4,100
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L22:
	lw	a4,32(s2)
	li	a5,511
	bleu	a4,a5,.L27
	li	a5,20
	sw	a5,32(s2)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	bgtu	a4,a5,.L27
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC8)
	lw	a1,20(a1)
	li	a5,20
	li	a4,104
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC8)
	call	printk
	.align	1
.L27:
	lw	a4,36(s2)
	li	a5,255
	bleu	a4,a5,.L30
	li	a5,10
	sw	a5,36(s2)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	bgtu	a4,a5,.L30
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC9)
	lw	a1,20(a1)
	li	a5,10
	li	a4,108
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L30:
	lw	s4,44(s2)
	mv	a1,zero
	mv	a0,s4
	call	__ltsf2
	blt	a0,zero,.L32
	lui	a5,%hi(.LC10)
	mv	a0,s4
	lw	a1,%lo(.LC10)(a5)
	call	__gtsf2
	ble	a0,zero,.L33
	.align	1
.L32:
	lui	a5,%hi(.LC11)
	lw	a5,%lo(.LC11)(a5)
	sw	a5,44(s2)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	bgtu	a4,a5,.L33
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a4,%hi(.LC12)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a6,%lo(.LC12)(a4)
	lw	a7,%lo(.LC12+4)(a4)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC13)
	lw	a1,20(a5)
	li	a4,112
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L33:
	lw	s4,48(s2)
	mv	a1,zero
	mv	a0,s4
	call	__ltsf2
	blt	a0,zero,.L35
	lui	a5,%hi(.LC10)
	mv	a0,s4
	lw	a1,%lo(.LC10)(a5)
	call	__gtsf2
	ble	a0,zero,.L36
	.align	1
.L35:
	lui	a5,%hi(.LC14)
	lw	a5,%lo(.LC14)(a5)
	sw	a5,48(s2)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	bgtu	a4,a5,.L36
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a4,%hi(.LC15)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a6,%lo(.LC15)(a4)
	lw	a7,%lo(.LC15+4)(a4)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC16)
	lw	a1,20(a5)
	li	a4,116
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC16)
	call	printk
	.align	1
.L36:
	lw	s4,52(s2)
	mv	a1,zero
	mv	a0,s4
	call	__ltsf2
	blt	a0,zero,.L38
	lui	a5,%hi(.LC10)
	mv	a0,s4
	lw	a1,%lo(.LC10)(a5)
	call	__gtsf2
	ble	a0,zero,.L39
	.align	1
.L38:
	lui	a5,%hi(.LC17)
	lw	a5,%lo(.LC17)(a5)
	sw	a5,52(s2)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	bgtu	a4,a5,.L39
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a4,%hi(.LC18)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a6,%lo(.LC18)(a4)
	lw	a7,%lo(.LC18+4)(a4)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC19)
	lw	a1,20(a5)
	li	a4,120
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC19)
	call	printk
	.align	1
.L39:
	lw	a4,40(s2)
	li	a5,15
	bleu	a4,a5,.L42
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	sw	zero,40(s2)
	li	a5,5
	bgtu	a4,a5,.L42
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC20)
	lw	a1,20(a1)
	li	a5,0
	li	a4,124
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC20)
	call	printk
	.align	1
.L42:
	lw	a5,24(s2)
	beq	a5,zero,.L45
	lw	a5,440(s1)
	beq	a5,zero,.L45
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	sw	zero,24(s2)
	li	a5,5
	bgtu	a4,a5,.L45
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC21)
	lw	a1,20(a5)
	li	a4,128
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC21)
	call	printk
	.align	1
.L45:
	lw	a5,20(s2)
	bne	a5,zero,.L48
	lw	a5,24(s2)
	bne	a5,zero,.L48
	lw	a4,440(s1)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	beq	a4,zero,.L50
	li	a4,1
	sw	a4,20(s2)
	li	a4,5
	bgtu	a5,a4,.L48
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC22)
	lw	a1,20(a5)
	li	a4,133
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC22)
	.align	1
.L106:
	call	printk
	.align	1
.L48:
	li	a2,56
	mv	a1,s2
	mv	a0,s3
	.align	1
.L109:
	call	memcpy
	.align	1
.L51:
	li	a2,24576
	add	a2,s1,a2
	addi	a5,a2,-1024
	lw	a3,72(a5)
	lw	a4,76(a5)
	rem	s3,s8,a3
	mul	a1,a3,a4
	sw	a1,116(a5)
	li	a1,2
	rem	s4,s5,a4
	div	a0,s3,a1
	div	s8,s8,a3
	sw	a0,36(a5)
	div	s5,s5,a4
	sw	s8,32(a5)
	div	a1,s4,a1
	sw	s5,24(a5)
	sw	a1,28(a5)
	lw	a5,60(a5)
	beq	a5,zero,.L11
	lw	a0,-900(a2)
	beq	a0,zero,.L63
	bne	a3,s10,.L64
	bne	a4,s9,.L64
	.align	1
.L77:
	li	s2,24576
	add	s2,s1,s2
	lw	a5,-980(s2)
	bne	a5,zero,.L66
	li	a1,4096
	add	s3,s1,a1
	lw	a0,1344(s3)
	addi	a1,a1,-576
	call	__kmalloc
	sw	a0,-980(s2)
	lw	a2,1344(s3)
	li	a1,0
	call	memset
	.align	1
.L66:
	li	s2,24576
	add	s2,s1,s2
	lw	a5,-976(s2)
	bne	a5,zero,.L79
	lw	a5,-936(s2)
	beq	a5,zero,.L79
	li	a1,4096
	add	s3,s1,a1
	lw	a0,1344(s3)
	addi	a1,a1,-576
	call	__kmalloc
	sw	a0,-976(s2)
	lw	a2,1344(s3)
	li	a1,0
	call	memset
	.align	1
.L79:
	li	s2,24576
	add	s2,s1,s2
	lw	a5,-972(s2)
	bne	a5,zero,.L11
	lw	a5,-936(s2)
	beq	a5,zero,.L11
	li	a1,4096
	add	s1,s1,a1
	lw	a0,1344(s1)
	addi	a1,a1,-576
	call	__kmalloc
	sw	a0,-972(s2)
	lw	a2,1344(s1)
	li	a1,0
	call	memset
	j	.L11
	.align	1
.L50:
	li	a4,1
	sw	a4,24(s2)
	li	a4,5
	bgtu	a5,a4,.L48
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC4)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC23)
	lw	a1,20(a5)
	li	a4,136
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC23)
	j	.L106
	.align	1
.L12:
	li	a5,24576
	add	a5,s1,a5
	lw	a4,-960(a5)
	bgt	a4,zero,.L52
	li	a4,1
	.align	1
.L52:
	sw	a4,-960(a5)
	li	a5,24576
	add	a5,s1,a5
	li	a4,20
	sw	a4,-928(a5)
	lui	a4,%hi(.LC17)
	lw	a4,%lo(.LC17)(a4)
	sw	a4,-912(a5)
	li	a4,4096
	add	a4,s1,a4
	sw	zero,-956(a5)
	sw	zero,-936(a5)
	sw	zero,-924(a5)
	lw	a3,1320(a4)
	beq	a3,zero,.L53
	lw	a4,1324(a4)
	bne	a4,zero,.L54
	.align	1
.L53:
	li	a5,24576
	li	a4,30
	add	a5,s1,a5
	sw	a4,-952(a5)
	li	a4,17
	.align	1
.L107:
	sw	a4,-948(a5)
	li	a5,24576
	add	a5,s1,a5
	lw	a4,-952(a5)
	lw	a3,-948(a5)
	li	a2,4096
	mul	a3,a4,a3
	add	a2,s1,a2
	lw	a4,1356(a2)
	li	a2,8192
	divu	a4,a4,a3
	addi	a2,a2,1807
	lui	a3,%hi(.LC24)
	bgt	a4,a2,.L56
	li	a4,22
	sw	a4,-932(a5)
	lw	a4,%lo(.LC24)(a3)
	sw	a4,-920(a5)
	lui	a4,%hi(.LC25)
	lw	a4,%lo(.LC25)(a4)
	.align	1
.L108:
	sw	a4,-916(a5)
	lw	a5,440(s1)
	beq	a5,zero,.L59
	li	a5,24576
	add	a5,s1,a5
	li	a4,1
	sw	zero,-940(a5)
	sw	a4,-944(a5)
	.align	1
.L60:
	bne	s2,zero,.L51
	li	a0,20480
	addi	a0,a0,-2048
	li	a2,56
	mv	a1,s3
	add	a0,s1,a0
	j	.L109
	.align	1
.L54:
	srli	a3,a3,6
	srli	a4,a4,6
	sw	a3,-952(a5)
	j	.L107
	.align	1
.L56:
	li	a2,20480
	addi	a2,a2,2019
	bgt	a4,a2,.L58
	li	a4,20
	sw	a4,-932(a5)
	lw	a4,%lo(.LC24)(a3)
	sw	a4,-920(a5)
	lui	a4,%hi(.LC14)
	lw	a4,%lo(.LC14)(a4)
	j	.L108
	.align	1
.L58:
	li	a4,18
	sw	a4,-932(a5)
	lw	a4,%lo(.LC24)(a3)
	sw	a4,-920(a5)
	lui	a4,%hi(.LC26)
	lw	a4,%lo(.LC26)(a4)
	j	.L108
	.align	1
.L59:
	li	a5,24576
	add	a5,s1,a5
	li	a4,1
	sw	a4,-940(a5)
	sw	zero,-944(a5)
	j	.L60
	.align	1
.L64:
	call	kfree
	li	a5,24576
	add	a5,s1,a5
	sw	zero,-900(a5)
	.align	1
.L63:
	mv	a0,s6
	mv	a1,s7
	li	s2,24576
	call	__fixdfsi
	add	s2,s1,s2
	mv	s6,a0
	lw	a0,-908(s2)
	li	a1,4096
	addi	a1,a1,-576
	slli	a0,a0,6
	call	__kmalloc
	lw	a2,-908(s2)
	li	a1,0
	slli	a2,a2,6
	sw	a0,-900(s2)
	call	memset
	li	a1,0
	mv	a6,a0
	.align	1
.L67:
	lw	a5,-948(s2)
	bgt	a5,a1,.L76
	lw	a5,-964(s2)
	bne	a5,zero,.L77
	.align	1
.L11:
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
.L76:
	lw	a7,-1000(s2)
	bne	a1,zero,.L68
	lw	a5,-996(s2)
	add	a7,a7,a5
	.align	1
.L69:
	slli	t1,a7,4
	addi	t1,t1,-1
	li	a0,0
	.align	1
.L70:
	lw	a3,-952(s2)
	bgt	a3,a0,.L75
	addi	a1,a1,1
	j	.L67
	.align	1
.L68:
	addi	a5,a5,-1
	bne	a5,a1,.L69
	lw	a5,-996(s2)
	sub	a7,a7,a5
	add	a7,a7,s4
	j	.L69
	.align	1
.L75:
	mul	t4,a3,a1
	lw	a4,-992(s2)
	add	t4,t4,a0
	bne	a0,zero,.L71
	lw	a5,-988(s2)
	add	a4,a4,a5
	.align	1
.L72:
	mul	a5,a7,a4
	slli	t4,t4,6
	add	a2,a6,t4
	sw	a5,36(a2)
	li	a5,0
	beq	a0,zero,.L73
	lw	a5,-988(s2)
	.align	1
.L73:
	lw	t3,-992(s2)
	slli	a4,a4,4
	mul	t3,a0,t3
	add	t3,t3,a5
	slli	t3,t3,4
	sw	t3,0(a2)
	lw	a5,-900(s2)
	add	a5,a5,t4
	lw	a5,0(a5)
	addi	a5,a5,-1
	add	a5,a5,a4
	sw	a5,4(a2)
	li	a4,0
	beq	a1,zero,.L74
	lw	a4,-996(s2)
	.align	1
.L74:
	lw	a3,-1000(s2)
	sra	a5,a5,s6
	mul	a3,a1,a3
	sra	t3,t3,s6
	addi	a0,a0,1
	add	a3,a3,a4
	slli	a3,a3,4
	sw	a3,8(a2)
	lw	a4,-900(s2)
	sra	a3,a3,s6
	add	t4,a4,t4
	lw	a4,8(t4)
	sw	a5,20(a2)
	add	a4,t1,a4
	sw	a4,12(a2)
	sra	a4,a4,s6
	addi	a5,a5,1
	sw	a4,28(a2)
	addi	a4,a4,1
	sub	a5,a5,t3
	sub	a4,a4,a3
	mul	a5,a5,a4
	sw	t3,16(a2)
	sw	a3,24(a2)
	sw	a5,32(a2)
	j	.L70
	.align	1
.L71:
	addi	a3,a3,-1
	bne	a3,a0,.L72
	lw	a5,-988(s2)
	sub	a4,a4,a5
	add	a4,a4,s3
	j	.L72
	.size	H264InitMotionSearch, .-H264InitMotionSearch
	.align	1
	.globl	H264ReleaseMotionSearch
	.type	H264ReleaseMotionSearch, @function
H264ReleaseMotionSearch:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	s1,24576
	add	s1,a0,s1
	lw	a0,-900(s1)
	beq	a0,zero,.L110
	call	kfree
	sw	zero,-900(s1)
	.align	1
.L110:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	H264ReleaseMotionSearch, .-H264ReleaseMotionSearch
	.globl	__divdi3
	.align	1
	.globl	H264ProcessMotionSearchMad
	.type	H264ProcessMotionSearchMad, @function
H264ProcessMotionSearchMad:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	sw	ra,60(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s9,20(sp)
	sw	s10,16(sp)
	sw	s11,12(sp)
	addi	s0,sp,64
	lw	s9,404(a0)
	li	a5,8192
	li	s7,24576
	li	s8,4096
	add	a5,a0,a5
	add	s7,a0,s7
	add	s8,a0,s8
	lw	s10,-956(a5)
	lw	s5,-900(s7)
	lw	s4,72(s9)
	lw	s11,1336(s8)
	lw	s6,1328(s8)
	mv	s1,a0
	call	ktime_get
	lw	a5,-984(s7)
	ble	a5,zero,.L116
	li	a4,2
	bgt	a5,a4,.L118
	.align	1
.L161:
	lw	a2,88(s9)
	mv	a1,s4
	mv	a0,s10
	call	__EncAdapterMemFlushCache
	lw	a2,1344(s8)
	lw	a0,-980(s7)
	mv	a1,s4
	call	memcpy
	.align	1
.L116:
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
	lw	s11,12(sp)
	addi	sp,sp,64
	jr	ra
	.align	1
.L118:
	lw	a4,-960(s7)
	li	a5,1
	mv	s2,a0
	mv	s3,a1
	ble	a4,a5,.L119
	lw	a5,-1868(s8)
	addi	a3,a5,1
	rem	a3,a3,a4
	beq	a3,zero,.L161
	rem	a5,a5,a4
	bne	a5,zero,.L116
	.align	1
.L119:
	lw	a2,88(s9)
	mv	a1,s4
	mv	a0,s10
	call	__EncAdapterMemFlushCache
	li	a1,24576
	add	a1,s1,a1
	lw	a5,-936(a1)
	sub	s6,s11,s6
	bne	a5,zero,.L156
	li	a0,4096
	li	a4,0
	li	a6,0
	add	a0,s1,a0
	sw	zero,-904(a1)
	.align	1
.L138:
	lw	a5,-948(a1)
	ble	a5,a6,.L148
	slli	a5,a4,6
	add	a5,s5,a5
	lw	a3,1336(a0)
	mv	t0,a4
	lw	a4,24(a5)
	lw	a7,-980(a1)
	mul	a4,a4,a3
	li	a2,0
	add	t2,s4,a4
	add	a7,a7,a4
	.align	1
.L139:
	lw	a3,-952(a1)
	add	a4,a2,t0
	bgt	a3,a2,.L146
	addi	a6,a6,1
	j	.L138
	.align	1
.L126:
	add	a4,s4,a5
	lbu	a7,0(a4)
	lw	a4,-980(a1)
	add	a4,a4,a5
	lbu	a6,0(a4)
	sub	a4,a6,a7
	bleu	a7,a6,.L125
	sub	a4,a7,a6
	.align	1
.L125:
	lbu	a7,-928(a1)
	lw	a6,-976(a1)
	slt	a4,a4,a7
	add	a6,a6,a5
	xori	a4,a4,1
	addi	a5,a5,1
	sb	a4,0(a6)
	.align	1
.L127:
	lw	a6,1328(a2)
	sub	a4,a5,a0
	bgtu	a6,a4,.L126
	add	a0,a5,s6
	addi	a3,a3,1
	.align	1
.L122:
	lw	a4,1332(a2)
	bgtu	a4,a3,.L157
	li	s7,24576
	add	s7,s1,s7
	lw	a3,1336(a2)
	lw	a1,-972(s7)
	lw	a2,1328(a2)
	lw	a0,-976(s7)
	li	a6,5
	li	a5,3
	call	MorphologOpen3x3
	li	a4,4096
	li	a2,0
	li	a1,0
	add	a4,s1,a4
	sw	zero,-904(s7)
	.align	1
.L128:
	lw	a5,-948(s7)
	bgt	a5,a1,.L135
	.align	1
.L148:
	li	a0,24576
	add	a0,s1,a0
	lw	a5,-924(a0)
	beq	a5,zero,.L136
	li	a1,4096
	li	a7,0
	li	a6,0
	add	a1,s1,a1
	li	t1,16
	.align	1
.L137:
	lw	a5,1332(a1)
	bleu	a5,a6,.L149
	mv	a2,a7
	j	.L151
	.align	1
.L157:
	mv	a5,a0
	j	.L127
	.align	1
.L156:
	li	a2,4096
	li	a0,0
	li	a3,0
	add	a2,s1,a2
	j	.L122
	.align	1
.L135:
	slli	a5,a2,6
	add	a5,s5,a5
	lw	a0,24(a5)
	lw	a3,1336(a4)
	mv	t3,a2
	mul	a3,a0,a3
	lw	a0,-976(s7)
	add	a0,a0,a3
	li	a3,0
	.align	1
.L129:
	lw	a6,-952(s7)
	add	a2,a3,t3
	bgt	a6,a3,.L134
	addi	a1,a1,1
	j	.L128
	.align	1
.L134:
	lw	a6,24(a5)
	lw	t4,28(a5)
	mv	a7,a0
	sw	zero,56(a5)
	sw	zero,60(a5)
	.align	1
.L130:
	bge	t4,a6,.L133
	addi	a3,a3,1
	addi	a5,a5,64
	j	.L129
	.align	1
.L133:
	lw	a2,16(a5)
	lw	t5,20(a5)
	.align	1
.L131:
	bge	t5,a2,.L132
	lw	a2,1336(a4)
	addi	a6,a6,1
	add	a7,a7,a2
	j	.L130
	.align	1
.L132:
	add	t1,a7,a2
	lbu	t6,0(t1)
	lw	t1,56(a5)
	addi	a2,a2,1
	add	t1,t1,t6
	sw	t1,56(a5)
	j	.L131
	.align	1
.L146:
	lw	t1,24(a5)
	lw	s7,28(a5)
	mv	t4,a7
	mv	t3,t2
	sw	zero,56(a5)
	sw	zero,60(a5)
	.align	1
.L140:
	bge	s7,t1,.L145
	addi	a2,a2,1
	addi	a5,a5,64
	j	.L139
	.align	1
.L145:
	lw	a3,16(a5)
	lw	s8,20(a5)
	.align	1
.L141:
	bge	s8,a3,.L144
	lw	a4,1336(a0)
	addi	t1,t1,1
	add	t3,t3,a4
	add	t4,t4,a4
	j	.L140
	.align	1
.L144:
	add	a4,t3,a3
	lbu	t6,0(a4)
	add	a4,t4,a3
	lbu	t5,0(a4)
	lw	s9,56(a5)
	sub	a4,t5,t6
	bleu	t6,t5,.L143
	sub	a4,t6,t5
	.align	1
.L143:
	lbu	t5,-928(a1)
	addi	a3,a3,1
	slt	a4,a4,t5
	xori	a4,a4,1
	add	a4,a4,s9
	sw	a4,56(a5)
	j	.L141
	.align	1
.L136:
	li	a5,4096
	add	a5,s1,a5
	lw	a2,1344(a5)
	lw	a0,-980(a0)
	mv	a1,s4
	call	memcpy
	.align	1
.L149:
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	li	a3,0
	mv	s5,a0
	mv	s4,a1
	li	a2,1000
	mv	a0,s2
	mv	a1,s3
	call	__divdi3
	li	a5,24576
	sub	a0,s5,a0
	sgtu	s5,a0,s5
	sub	a1,s4,a1
	add	a5,s1,a5
	addi	a4,a5,-896
	sub	a1,a1,s5
	lw	a3,48(a4)
	sw	a0,104(a4)
	sw	a1,108(a4)
	lw	a4,52(a4)
	bgt	a1,a4,.L153
	bne	a1,a4,.L152
	bleu	a0,a3,.L152
	.align	1
.L153:
	mv	a3,a0
	mv	a4,a1
	.align	1
.L152:
	sw	a3,-848(a5)
	li	a3,24576
	add	a3,s1,a3
	sw	a4,-844(a5)
	addi	a5,a3,-896
	lw	a4,56(a5)
	lw	a2,60(a5)
	add	a6,a4,a0
	sltu	a4,a6,a4
	add	a2,a2,a1
	add	a4,a4,a2
	sw	a4,60(a5)
	lw	a4,64(a5)
	sw	a6,56(a5)
	addi	a4,a4,1
	sw	a4,64(a5)
	li	a5,1
	bgt	a1,zero,.L154
	bne	a1,zero,.L155
	li	a4,20480
	addi	a4,a4,-481
	bgtu	a0,a4,.L154
	.align	1
.L155:
	li	a5,0
	.align	1
.L154:
	li	a4,24576
	add	s1,s1,a4
	lw	a4,-828(s1)
	add	a5,a5,a4
	sw	a5,-828(a3)
	j	.L116
	.align	1
.L150:
	add	a5,s4,a2
	lbu	t3,0(a5)
	lw	a4,-924(a0)
	lw	a3,-980(a0)
	sub	a5,t1,a4
	add	a3,a3,a2
	mul	a5,a5,t3
	lbu	t3,0(a3)
	addi	a2,a2,1
	bfoz	a5,a5,15,0
	mul	a4,a4,t3
	addi	a5,a5,8
	bfoz	a4,a4,15,0
	add	a5,a5,a4
	srai	a5,a5,4
	sb	a5,0(a3)
	.align	1
.L151:
	lw	a4,1328(a1)
	sub	a5,a2,a7
	bgtu	a4,a5,.L150
	add	a7,a2,s6
	addi	a6,a6,1
	j	.L137
	.size	H264ProcessMotionSearchMad, .-H264ProcessMotionSearchMad
	.globl	__floatsisf
	.globl	__mulsf3
	.globl	__divsf3
	.globl	__gesf2
	.globl	__subsf3
	.globl	__lesf2
	.section	.srodata.cst4
	.align	2
.LC27:
	.word	1120403456
	.text
	.align	1
	.globl	H264UpdateMotionSearchReuslt
	.type	H264UpdateMotionSearchReuslt, @function
H264UpdateMotionSearchReuslt:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s2,32(sp)
	sw	ra,44(sp)
	sw	s1,36(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s8,8(sp)
	sw	s9,4(sp)
	addi	s0,sp,48
	li	a5,4096
	li	s2,24576
	add	a5,a0,a5
	add	s2,a0,s2
	lw	a5,-1868(a5)
	lw	a4,-960(s2)
	rem	a5,a5,a4
	bne	a5,zero,.L162
	lw	s1,-900(s2)
	lui	a5,%hi(.LC27)
	addi	s1,s1,32
	li	s6,0
	li	s7,2
	li	s8,1
	lw	s5,%lo(.LC27)(a5)
	.align	1
.L164:
	lw	a5,-908(s2)
	bgt	a5,s6,.L179
	.align	1
.L162:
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
	addi	sp,sp,48
	jr	ra
	.align	1
.L179:
	lw	a5,-944(s2)
	bne	a5,zero,.L165
	.align	1
.L175:
	li	a5,1
	.align	1
.L166:
	lw	a4,-940(s2)
	beq	a4,zero,.L176
	lw	a0,24(s1)
	lw	s9,0(s1)
	lw	s3,-912(s2)
	beq	a5,zero,.L177
	call	__floatsisf
	mv	a1,s5
	call	__mulsf3
	mv	s4,a0
	mv	a0,s9
	call	__floatsisf
	mv	a1,a0
	mv	a0,s4
	call	__divsf3
	mv	a1,a0
	mv	a0,s3
	call	__lesf2
	bgt	a0,zero,.L177
	.align	1
.L181:
	sw	s8,28(s1)
	lw	a5,-904(s2)
	addi	a5,a5,1
	sw	a5,-904(s2)
	.align	1
.L177:
	addi	s6,s6,1
	addi	s1,s1,64
	j	.L164
	.align	1
.L165:
	lw	a5,-984(s2)
	ble	a5,s7,.L167
	lw	s4,8(s1)
	lw	a0,4(s1)
	bge	s4,zero,.L168
	li	s4,0
	.align	1
.L168:
	ble	s4,a0,.L169
	mv	s4,a0
	.align	1
.L169:
	lw	s3,12(s1)
	sw	s4,8(s1)
	bge	s3,zero,.L170
	li	s3,0
	.align	1
.L170:
	ble	s3,a0,.L171
	mv	s3,a0
	.align	1
.L171:
	lw	a5,16(s1)
	sw	s3,12(s1)
	bge	a5,zero,.L172
	li	a5,0
	.align	1
.L172:
	ble	a5,a0,.L173
	mv	a5,a0
	.align	1
.L173:
	sw	a5,16(s1)
	call	__floatsisf
	mv	s9,a0
	add	a0,s4,s3
	call	__floatsisf
	mv	a1,s5
	call	__mulsf3
	mv	a1,s9
	call	__divsf3
	lw	a1,-920(s2)
	call	__gesf2
	blt	a0,zero,.L167
	lw	a0,20(s1)
	call	__floatsisf
	mv	a1,s5
	call	__mulsf3
	mv	a1,s9
	call	__divsf3
	mv	a1,a0
	mv	a0,s5
	call	__subsf3
	lw	a1,-916(s2)
	call	__gesf2
	bge	a0,zero,.L175
	.align	1
.L167:
	li	a5,0
	j	.L166
	.align	1
.L176:
	bne	a5,zero,.L181
	j	.L177
	.size	H264UpdateMotionSearchReuslt, .-H264UpdateMotionSearchReuslt
	.section	.rodata.str1.4
	.align	2
.LC28:
	.string	"%s: %s <%s:%u>: RcMode is qpmap or fixedqp, region_link_en need close\n"
	.globl	__muldf3
	.globl	__fixunsdfsi
	.align	2
.LC30:
	.string	"%s: %s <%s:%u>: tex_detect_en and motion_detect_en open, region_link_en need open\n"
	.align	2
.LC31:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC32:
	.string	"motion_detect_en: %d, tex_detect_en: %d, region_link_en: %d"
	.align	2
.LC33:
	.string	"\n"
	.section	.srodata.cst8
	.align	3
.LC29:
	.word	0
	.word	1072168960
	.text
	.align	1
	.globl	h264updateRegionTextParam
	.type	h264updateRegionTextParam, @function
h264updateRegionTextParam:
	beq	a1,zero,.L221
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	lbu	a4,122(a1)
	li	a5,86016
	add	a5,a0,a5
	sb	a4,1274(a5)
	lbu	a2,123(a1)
	mv	s2,a1
	sb	a2,1275(a5)
	lbu	a4,110(a1)
	mv	s1,a0
	sb	a4,1262(a5)
	lbu	a4,111(a1)
	sb	a4,1263(a5)
	lbu	a4,109(a1)
	sb	a4,1261(a5)
	lbu	a3,112(a1)
	sb	a3,1264(a5)
	lw	a3,100(a1)
	sw	a3,1252(a5)
	lw	a3,104(a1)
	sw	a3,1256(a5)
	bne	a4,zero,.L190
	sh	zero,1262(a5)
	.align	1
.L191:
	li	a0,86016
	add	a5,s1,a0
	lbu	a4,1263(a5)
	beq	a4,zero,.L194
	bne	a2,zero,.L195
	li	a4,196612096
	addi	a3,a5,1152
	addi	a4,a4,-96
	sw	a4,8(a3)
	li	a4,4096
	addi	a4,a4,-1096
	sh	a4,1164(a5)
	li	a4,1
	sb	a4,1265(a5)
	sh	a4,1266(a5)
	li	a4,65536
	addi	a4,a4,257
	sw	a4,116(a3)
	li	a4,256
	sh	a4,1272(a5)
	li	a3,840826880
	li	a4,257
	sh	a4,1278(a5)
	addi	a3,a3,257
	addi	a4,a5,1280
	sw	a3,0(a4)
	li	a3,251723776
	addi	a3,a3,1024
	sw	a3,4(a4)
	li	a3,8388608
	addi	a3,a3,128
	lui	a1,%hi(.LANCHOR1)
	sw	zero,1288(a5)
	sw	a3,12(a4)
	li	a2,42
	li	a4,16
	addi	a1,a1,%lo(.LANCHOR1)
	addi	a0,a5,1208
	sh	a4,1296(a5)
	.align	1
.L224:
	call	memcpy
	li	a5,94208
	li	a4,1
	add	a5,s1,a5
	sb	a4,84(a5)
	li	a4,4096
	add	a4,s1,a4
	lw	a4,756(a4)
	bnec	a4,1,.L197
	li	a4,90112
	add	a4,s1,a4
	lw	a3,-1628(a4)
	beq	a3,zero,.L197
	lbu	a4,-772(a4)
	beq	a4,zero,.L197
	sb	zero,84(a5)
	.align	1
.L197:
	li	a5,94208
	add	a5,s1,a5
	li	a3,1
	sw	a3,92(a5)
	li	a3,128
	addi	a4,a5,0
	sh	zero,86(a5)
	sb	zero,88(a5)
	sw	a3,96(a5)
	sw	a3,100(a5)
	sw	zero,104(a5)
	li	a5,5
	sw	a5,108(a4)
	li	a5,86016
	add	a5,s1,a5
	lbu	a2,1265(a5)
	bnec	a2,1,.L194
	li	a4,16384
	add	a4,s1,a4
	lw	a4,-1936(a4)
	li	a3,-199
	bge	a4,a3,.L194
	slti	a3,a4,-299
	sb	a2,1268(a5)
	sb	a2,1266(a5)
	addi	a2,a3,-1
	addi	a3,a3,1
	seqz	a2,a2
	andi	a3,a3,0xff
	sb	a3,1278(a5)
	sb	a3,1279(a5)
	sb	a2,1267(a5)
	li	a3,-399
	sb	a2,1280(a5)
	sb	a2,1281(a5)
	bge	a4,a3,.L200
	li	a4,524296192
	addi	a4,a4,-192
	sw	a4,1160(a5)
	li	a4,8192
	addi	a4,a4,-192
	sh	a4,1164(a5)
	sb	zero,1268(a5)
	sb	zero,1284(a5)
	.align	1
.L194:
	li	a0,86016
	add	a5,s1,a0
	lbu	a4,1262(a5)
	beq	a4,zero,.L203
	lbu	a4,1274(a5)
	bne	a4,zero,.L204
	li	a4,16384
	addi	a4,a4,1536
	sh	a4,1276(a5)
	li	a4,655360
	addi	a4,a4,6
	lui	a1,%hi(.LANCHOR1+44)
	sw	a4,1152(a5)
	li	a4,196608000
	addi	a4,a4,18
	li	a2,42
	addi	a1,a1,%lo(.LANCHOR1+44)
	addi	a0,a5,1166
	sw	a4,1156(a5)
	call	memcpy
	.align	1
.L203:
	li	a5,86016
	add	a5,s1,a5
	lw	a3,1260(a5)
	li	a4,-65536
	and	a4,a4,a3
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	beq	a4,zero,.L205
	lbu	a5,1261(a5)
	bne	a5,zero,.L205
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-1876(a5)
	bnec	a5,1,.L205
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,5
	bgtu	a4,a5,.L205
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+24)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC30)
	lw	a1,20(a5)
	li	a4,547
	addi	a3,a3,%lo(.LANCHOR0+24)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC30)
	call	printk
	.align	1
.L205:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L187
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+24)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC31)
	li	a4,549
	addi	a3,a3,%lo(.LANCHOR0+24)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC31)
	call	printk
	li	a0,86016
	add	s1,s1,a0
	lbu	a3,1261(s1)
	lbu	a2,1262(s1)
	lbu	a1,1263(s1)
	lui	a0,%hi(.LC32)
	addi	a0,a0,%lo(.LC32)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC33)
	addi	a0,a0,%lo(.LC33)
	call	printk
	j	.L187
	.align	1
.L195:
	add	a0,s1,a0
	li	a2,156
	mv	a1,s2
	addi	a0,a0,1152
	j	.L224
	.align	1
.L200:
	li	s3,-14
	mul	a4,a4,s3
	li	a5,4096
	addi	a5,a5,-96
	bfoz	s3,a4,15,0
	bfoz	a0,s3,15,0
	bgeu	s3,a5,.L201
	bfoz	a0,a5,15,0
	.align	1
.L201:
	li	s4,86016
	add	s4,s1,s4
	sh	a0,1160(s4)
	call	__floatsidf
	lui	a5,%hi(.LC29)
	lw	a2,%lo(.LC29)(a5)
	lw	a3,%lo(.LC29+4)(a5)
	call	__muldf3
	call	__fixunsdfsi
	li	a5,4096
	bfoz	a0,a0,15,0
	addi	a5,a5,903
	sh	a0,1162(s4)
	sh	a0,1164(s4)
	bleu	s3,a5,.L202
	li	a5,5
	sb	a5,1284(s4)
	j	.L194
	.align	1
.L202:
	sb	zero,1284(s4)
	j	.L194
	.align	1
.L204:
	lhu	a4,0(s2)
	sh	a4,1152(a5)
	lhu	a4,2(s2)
	sh	a4,1154(a5)
	lhu	a4,4(s2)
	sh	a4,1156(a5)
	lbu	a4,124(s2)
	sb	a4,1276(a5)
	lbu	a4,125(s2)
	sb	a4,1277(a5)
	lhu	a4,6(s2)
	sh	a4,1158(a5)
	j	.L203
	.align	1
.L190:
	li	a4,4096
	add	a4,a0,a4
	lw	a3,756(a4)
	li	a1,1
	addi	a3,a3,-3
	bgtu	a3,a1,.L191
	li	a0,94208
	sb	zero,1261(a5)
	sh	zero,1262(a5)
	add	s1,s1,a0
	sb	zero,84(s1)
	lw	a5,-1876(a4)
	bnec	a5,1,.L187
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	bgtu	a4,a5,.L187
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+24)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC28)
	lw	a1,20(a5)
	li	a4,438
	addi	a3,a3,%lo(.LANCHOR0+24)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC28)
	call	printk
	.align	1
.L187:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L221:
	ret
	.size	h264updateRegionTextParam, .-h264updateRegionTextParam
	.align	1
	.globl	H264ReleaseRegionTexResult
	.type	H264ReleaseRegionTexResult, @function
H264ReleaseRegionTexResult:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	ra,44(sp)
	sw	s4,24(sp)
	addi	s0,sp,48
	li	s1,86016
	add	s1,a0,s1
	lw	a5,1312(s1)
	mv	s3,a0
	li	s2,0
	bne	a5,zero,.L226
	.align	1
.L227:
	li	a5,86016
	add	s3,s3,a5
	sw	zero,1308(s3)
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L229:
	lea.w	a0,a0,s2
	lw	a0,0(a0)
	slli	s4,s2,2
	beq	a0,zero,.L228
	sw	a1,-36(s0)
	call	kfree
	lw	a5,1312(s1)
	lw	a1,-36(s0)
	add	a5,a5,s4
	sw	zero,0(a5)
	.align	1
.L228:
	addi	s2,s2,1
	.align	1
.L226:
	lw	a0,1312(s1)
	blt	s2,a1,.L229
	beq	a0,zero,.L227
	call	kfree
	sw	zero,1312(s1)
	j	.L227
	.size	H264ReleaseRegionTexResult, .-H264ReleaseRegionTexResult
	.align	1
	.globl	H264InitRegionDetectLink
	.type	H264InitRegionDetectLink, @function
H264InitRegionDetectLink:
	addi	sp,sp,-32
	sw	s3,12(sp)
	li	s3,86016
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	add	s3,a0,s3
	addi	s0,sp,32
	addi	a5,s3,1024
	li	a4,22
	lw	s2,1312(s3)
	sw	a4,56(a5)
	sw	a4,60(a5)
	li	a4,484
	sw	a4,64(a5)
	mv	s1,a0
	call	h264updateRegionTextParam
	lbu	a5,1262(s3)
	beq	a5,zero,.L242
	bne	s2,zero,.L243
	li	a1,1
	mv	a0,s1
	call	H264ReleaseRegionTexResult
	lui	a5,%hi(kmalloc_caches)
	addi	a5,a5,%lo(kmalloc_caches)
	lw	a0,24(a5)
	li	a1,4096
	addi	a1,a1,-576
	call	kmem_cache_alloc
	mv	s2,a0
	sw	a0,1312(s3)
	sw	zero,0(a0)
	.align	1
.L243:
	li	a5,86016
	add	s1,s1,a5
	sw	s2,1308(s1)
	lw	a5,0(s2)
	bne	a5,zero,.L241
	lw	a0,1088(s1)
	li	s3,12
	mul	a0,s3,a0
	li	a1,4096
	addi	a1,a1,-576
	call	__kmalloc
	sw	a0,0(s2)
	lw	a2,1088(s1)
	li	a1,0
	mul	a2,s3,a2
	call	memset
	.align	1
.L241:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L242:
	li	a1,1
	mv	a0,s1
	call	H264ReleaseRegionTexResult
	j	.L241
	.size	H264InitRegionDetectLink, .-H264InitRegionDetectLink
	.align	1
	.globl	h264EncMotionCrossExpandCreat
	.type	h264EncMotionCrossExpandCreat, @function
h264EncMotionCrossExpandCreat:
	li	a6,22
	rem	a6,a1,a6
	addi	sp,sp,-16
	sw	s0,12(sp)
	li	a5,86016
	addi	s0,sp,16
	add	a5,a0,a5
	lbu	a3,1096(a5)
	lbu	a4,1278(a5)
	mv	a7,a2
	add	a4,a4,a3
	sb	a4,1096(a5)
	lbu	a3,1097(a5)
	lbu	a4,1279(a5)
	add	a4,a4,a3
	sb	a4,1097(a5)
	lbu	a3,1098(a5)
	lbu	a4,1280(a5)
	add	a4,a4,a3
	sb	a4,1098(a5)
	lbu	a3,1099(a5)
	lbu	a4,1281(a5)
	add	a4,a4,a3
	li	a3,1
	sb	a4,1099(a5)
	.align	1
.L247:
	lbu	t1,1096(a5)
	addi	a4,a3,-1
	blt	t1,a3,.L248
	sub	t1,a1,a3
	blt	t1,zero,.L248
	bge	a6,a3,.L249
	.align	1
.L248:
	li	a7,21
	li	t1,86016
	sub	a7,a7,a6
	li	a3,1
	add	t1,a0,t1
	.align	1
.L250:
	lbu	a5,1097(t1)
	bge	a5,a3,.L256
	.align	1
.L253:
	li	t1,86016
	addi	a5,a1,-22
	li	a3,1
	add	t1,a0,t1
	li	t4,20
	j	.L259
	.align	1
.L249:
	lw	a4,1088(a5)
	bleu	a4,t1,.L251
	mv	a4,t1
	.align	1
.L251:
	sw	a4,0(a7)
	addi	a3,a3,1
	addi	a7,a7,4
	j	.L247
	.align	1
.L256:
	lw	t3,1088(t1)
	add	a5,a3,a1
	bltu	t3,a5,.L253
	blt	a7,a3,.L253
	beqc	a4,21,.L253
	lea.w	t4,a2,a4
	bge	a5,zero,.L254
	li	a5,0
	.align	1
.L255:
	addi	a3,a3,1
	addi	a4,a4,1
	sw	a5,0(t4)
	j	.L250
	.align	1
.L254:
	bleu	a5,t3,.L255
	mv	a5,t3
	j	.L255
	.align	1
.L260:
	blt	a5,zero,.L257
	blt	a6,a3,.L257
	bgt	a4,t4,.L257
	lw	t3,1088(t1)
	lea.w	t5,a2,a4
	bleu	t3,a5,.L258
	mv	t3,a5
	.align	1
.L258:
	addi	a3,a3,1
	addi	a4,a4,1
	addi	a5,a5,-22
	sw	t3,0(t5)
	.align	1
.L259:
	lbu	t3,1098(t1)
	bge	t3,a3,.L260
	.align	1
.L257:
	li	a5,86016
	addi	a1,a1,22
	li	a3,1
	add	a0,a0,a5
	li	t1,20
	j	.L264
	.align	1
.L265:
	lw	a6,1088(a0)
	mv	a5,a1
	bltu	a6,a1,.L246
	blt	a7,a3,.L246
	addi	a1,a1,22
	bgt	a4,t1,.L246
	lea.w	t3,a2,a4
	bge	a5,zero,.L262
	li	a5,0
	.align	1
.L263:
	addi	a3,a3,1
	addi	a4,a4,1
	sw	a5,0(t3)
	.align	1
.L264:
	lbu	a5,1099(a0)
	bge	a5,a3,.L265
	.align	1
.L246:
	lw	s0,12(sp)
	mv	a0,a4
	addi	sp,sp,16
	jr	ra
	.align	1
.L262:
	bleu	a5,a6,.L263
	mv	a5,a6
	j	.L263
	.size	h264EncMotionCrossExpandCreat, .-h264EncMotionCrossExpandCreat
	.globl	__floatunsisf
	.globl	__fixunssfsi
	.globl	__addsf3
	.globl	__extendsfdf2
	.section	.rodata.str1.4
	.align	2
.LC38:
	.string	"step = %d, curveIdx = %d, typeTexRatio[0] = %3.2f, curveIdx = %d, k = %3.2f, delta = %3.2f, fTextureCurThr = %3.2f"
	.align	2
.LC39:
	.string	"textureType = %d, tex_mtb_max_val = %d"
	.align	2
.LC40:
	.string	"ms_cnt = %d, uFlatTexNum = %d, uNormalTexNum = %d, uComplexTexNum = %d, total_num = %d"
	.section	.srodata.cst4
	.align	2
.LC34:
	.word	1120403456
	.align	2
.LC35:
	.word	1065353216
	.align	2
.LC36:
	.word	1166012416
	.align	2
.LC37:
	.word	1084227584
	.text
	.align	1
	.globl	H264EncCalcRegionLinkTextureThr
	.type	H264EncCalcRegionLinkTextureThr, @function
H264EncCalcRegionLinkTextureThr:
	addi	sp,sp,-112
	sw	s0,104(sp)
	sw	s1,100(sp)
	sw	s2,96(sp)
	sw	s3,92(sp)
	sw	s8,72(sp)
	sw	ra,108(sp)
	sw	s4,88(sp)
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	sw	s9,68(sp)
	sw	s10,64(sp)
	sw	s11,60(sp)
	addi	s0,sp,112
	li	a5,86016
	add	a5,a0,a5
	lw	a4,1308(a5)
	li	s1,24576
	lw	a4,0(a4)
	addi	s1,s1,-500
	sw	a4,-68(s0)
	mv	a4,zero
	sw	a4,1132(a5)
	add	s1,a0,s1
	slli	a5,a1,6
	add	s1,s1,a5
	lw	s5,0(s1)
	mv	s3,a0
	mv	s8,a1
	mv	s2,a4
	beq	s5,zero,.L271
	li	a5,12
	mul	a5,a1,a5
	lw	a3,-68(s0)
	li	a0,100
	add	a5,a3,a5
	lw	a5,0(a5)
	mul	a0,a0,a5
	call	__floatunsisf
	mv	s2,a0
	mv	a0,s5
	call	__floatsisf
	mv	a1,a0
	mv	a0,s2
	call	__divsf3
	mv	a1,zero
	mv	s2,a0
	call	__ltsf2
	blt	a0,zero,.L285
	lui	a5,%hi(.LC34)
	lw	s5,%lo(.LC34)(a5)
	mv	a0,s2
	mv	a1,s5
	call	__ltsf2
	bge	a0,zero,.L293
	.align	1
.L271:
	li	s7,86016
	add	s5,s3,s7
	lbu	a0,1276(s5)
	call	__floatsisf
	mv	a1,s2
	call	__gesf2
	blt	a0,zero,.L294
	mv	a2,zero
	sb	zero,58(s1)
	mv	s7,a2
	sw	a2,1132(s5)
	.align	1
.L298:
	lui	a5,%hi(.LC35)
	li	s6,0
	lw	s9,%lo(.LC35)(a5)
	j	.L275
	.align	1
.L285:
	mv	s2,zero
	j	.L271
	.align	1
.L293:
	mv	s2,s5
	j	.L271
	.align	1
.L294:
	lbu	a0,1277(s5)
	call	__floatsisf
	mv	a1,s2
	call	__gesf2
	blt	a0,zero,.L295
	li	a5,1
	lui	s5,%hi(.LC37)
	mv	a0,s2
	lw	a1,%lo(.LC37)(s5)
	sb	a5,58(s1)
	call	__divsf3
	call	__fixunssfsi
	lea.h	a5,s3,a0
	add	a5,a5,s7
	lhu	s10,1166(a5)
	mv	s6,a0
	lhu	a0,1168(a5)
	sub	a0,a0,s10
	call	__floatsisf
	lw	a1,%lo(.LC37)(s5)
	call	__divsf3
	mv	s9,a0
	li	a0,5
	mul	a0,s6,a0
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s2
	call	__subsf3
	mv	a1,zero
	mv	s7,a0
	call	__ltsf2
	bge	a0,zero,.L278
	mv	s7,zero
	.align	1
.L278:
	mv	a1,s9
	mv	a0,s7
	call	__mulsf3
	mv	s11,a0
	mv	a0,s10
	call	__floatsisf
	li	s5,86016
	mv	a1,a0
	add	s5,s3,s5
	mv	a0,s11
	call	__addsf3
	sw	a0,1132(s5)
	.align	1
.L275:
	li	a5,86016
	add	a5,s3,a5
	lw	s5,1132(a5)
	mv	a1,zero
	mv	a0,s5
	sw	s2,1136(a5)
	call	__ltsf2
	blt	a0,zero,.L288
	lui	a5,%hi(.LC36)
	lw	s10,%lo(.LC36)(a5)
	mv	a0,s5
	mv	a1,s10
	call	__ltsf2
	blt	a0,zero,.L279
	mv	s5,s10
	j	.L279
	.align	1
.L295:
	li	a5,2
	sb	a5,58(s1)
	lhu	a0,1158(s5)
	mv	s7,zero
	call	__floatunsisf
	sw	a0,1132(s5)
	j	.L298
	.align	1
.L288:
	mv	s5,zero
	.align	1
.L279:
	li	a5,86016
	add	s3,s3,a5
	mv	a0,s5
	sw	s5,1132(s3)
	call	__fixunssfsi
	lui	t1,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(t1)
	li	s4,2
	sh	a0,52(s1)
	bgtu	a5,s4,.L270
	lui	s5,%hi(CDC_LOG_LEVEL_NAME)
	addi	s5,s5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s5)
	lui	a3,%hi(.LANCHOR0+52)
	lui	s11,%hi(.LC4)
	lui	s10,%hi(.LC31)
	addi	a3,a3,%lo(.LANCHOR0+52)
	li	a4,810
	addi	a2,s11,%lo(.LC4)
	addi	a0,s10,%lo(.LC31)
	call	printk
	mv	a0,s2
	call	__extendsfdf2
	sw	a0,-80(s0)
	sw	a1,-76(s0)
	lw	a0,1132(s3)
	call	__extendsfdf2
	sw	a0,16(sp)
	mv	a0,s7
	sw	a1,20(sp)
	call	__extendsfdf2
	sw	a0,8(sp)
	mv	a0,s9
	sw	a1,12(sp)
	call	__extendsfdf2
	lw	a5,-76(s0)
	lw	a4,-80(s0)
	sw	a0,0(sp)
	lui	a0,%hi(.LC38)
	mv	a2,s6
	mv	a6,s6
	addi	a0,a0,%lo(.LC38)
	sw	a1,4(sp)
	li	a1,5
	call	PRINTK_FLOAT
	lui	s2,%hi(.LC33)
	addi	a0,s2,%lo(.LC33)
	call	printk
	lui	t1,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(t1)
	lui	a2,%hi(.LANCHOR0+52)
	addi	a3,a2,%lo(.LANCHOR0+52)
	bgtu	a5,s4,.L270
	lw	a1,8(s5)
	li	a4,812
	addi	a2,s11,%lo(.LC4)
	addi	a0,s10,%lo(.LC31)
	call	printk
	lhu	a2,1158(s3)
	lbu	a1,58(s1)
	lui	a0,%hi(.LC39)
	addi	a0,a0,%lo(.LC39)
	call	PRINTK_FLOAT
	addi	a0,s2,%lo(.LC33)
	call	printk
	lui	t1,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(t1)
	lui	a3,%hi(.LANCHOR0+52)
	addi	a3,a3,%lo(.LANCHOR0+52)
	bgtu	a5,s4,.L270
	lw	a1,8(s5)
	li	a4,814
	addi	a2,s11,%lo(.LC4)
	addi	a0,s10,%lo(.LC31)
	call	printk
	li	a2,12
	mul	a2,s8,a2
	lw	a4,-68(s0)
	lw	a5,0(s1)
	add	a2,a4,a2
	lw	a4,8(a2)
	lw	a3,4(a2)
	lui	a0,%hi(.LC40)
	lw	a2,0(a2)
	addi	a0,a0,%lo(.LC40)
	mv	a1,s8
	call	PRINTK_FLOAT
	addi	a0,s2,%lo(.LC33)
	call	printk
	.align	1
.L270:
	lw	ra,108(sp)
	lw	s0,104(sp)
	lw	s1,100(sp)
	lw	s2,96(sp)
	lw	s3,92(sp)
	lw	s4,88(sp)
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
	lw	s8,72(sp)
	lw	s9,68(sp)
	lw	s10,64(sp)
	lw	s11,60(sp)
	addi	sp,sp,112
	jr	ra
	.size	H264EncCalcRegionLinkTextureThr, .-H264EncCalcRegionLinkTextureThr
	.globl	__nesf2
	.section	.rodata.str1.4
	.align	2
.LC46:
	.string	"frmIdx: %d, ms_cnt: %d, dir_mvx_num[%d, %d, %d, %d], motion_dir_ratio[%3.2f, %3.2f, %3.2f, %3.2f], motion_dir_expand_num[left: %d, right: %d, up: %d, down: %d], dir_mv_avg[mvx: %d, mvy: %d]"
	.globl	__fixsfsi
	.align	2
.LC47:
	.string	"mscnt: %d, moving_level_table: %4d"
	.align	2
.LC48:
	.string	"motion_soft_th_en: %d, fMotionTh[%3.2f, %3.2f], fMotionCurThr: %3.2f"
	.align	2
.LC49:
	.string	"motion_ratio: %3.2f, recoverFrameFlag: %d, recoverBaseThr: %d, motion_mtb_val: %d"
	.section	.srodata.cst4
	.align	2
.LC41:
	.word	1120403456
	.align	2
.LC42:
	.word	1166012416
	.align	2
.LC43:
	.word	1174011904
	.align	2
.LC44:
	.word	1084227584
	.align	2
.LC45:
	.word	1115815936
	.text
	.align	1
	.globl	H264EncCalcRegionLinkMotionThr
	.type	H264EncCalcRegionLinkMotionThr, @function
H264EncCalcRegionLinkMotionThr:
	addi	sp,sp,-256
	sw	s5,228(sp)
	li	s5,24576
	addi	s5,s5,-500
	sw	s0,248(sp)
	sw	s1,244(sp)
	sw	s2,240(sp)
	sw	s9,212(sp)
	sw	ra,252(sp)
	sw	s3,236(sp)
	sw	s4,232(sp)
	sw	s6,224(sp)
	sw	s7,220(sp)
	sw	s8,216(sp)
	sw	s10,208(sp)
	sw	s11,204(sp)
	add	s5,a0,s5
	addi	s0,sp,256
	li	a5,86016
	slli	s2,a1,6
	add	a5,a0,a5
	mv	a2,zero
	add	s2,s5,s2
	sw	a2,1116(a5)
	sw	a2,1112(a5)
	sw	a2,1108(a5)
	sw	a2,1104(a5)
	lw	s3,0(s2)
	mv	s1,a0
	mv	s9,a1
	mv	a0,a2
	beq	s3,zero,.L300
	lw	a5,8(s2)
	lw	a0,4(s2)
	add	a0,a0,a5
	call	__floatsisf
	mv	s4,a0
	mv	a0,s3
	call	__floatsisf
	mv	a1,a0
	mv	a0,s4
	call	__divsf3
	.align	1
.L300:
	lui	s7,%hi(.LC41)
	lw	a1,%lo(.LC41)(s7)
	call	__mulsf3
	mv	a1,zero
	mv	s3,a0
	call	__ltsf2
	blt	a0,zero,.L355
	lw	s4,%lo(.LC41)(s7)
	mv	a0,s3
	mv	a1,s4
	call	__ltsf2
	blt	a0,zero,.L301
	mv	s3,s4
	j	.L301
	.align	1
.L355:
	mv	s3,zero
	.align	1
.L301:
	li	s10,86016
	add	s4,s1,s10
	lbu	a5,1269(s4)
	beq	a5,zero,.L303
	lbu	a0,1282(s4)
	call	__floatsisf
	mv	a1,s3
	call	__gesf2
	blt	a0,zero,.L392
	mv	a2,zero
	sw	a2,1128(s4)
	.align	1
.L306:
	li	a5,86016
	add	a5,s1,a5
	lw	s8,1128(a5)
	mv	a1,zero
	mv	a0,s8
	call	__ltsf2
	blt	a0,zero,.L361
	lui	a5,%hi(.LC43)
	lw	s4,%lo(.LC43)(a5)
	mv	a0,s8
	mv	a1,s4
	call	__ltsf2
	blt	a0,zero,.L317
	mv	s8,s4
	j	.L317
	.align	1
.L392:
	lbu	a0,1283(s4)
	call	__floatsisf
	mv	a1,s3
	call	__gesf2
	blt	a0,zero,.L405
	lui	s8,%hi(.LC44)
	mv	a0,s3
	lw	a1,%lo(.LC44)(s8)
	call	__divsf3
	call	__fixunssfsi
	lea.h	a5,s1,a0
	add	a5,a5,s10
	lhu	s4,1208(a5)
	mv	s6,a0
	lhu	a0,1210(a5)
	sub	a0,a0,s4
	call	__floatsisf
	lw	a1,%lo(.LC44)(s8)
	call	__divsf3
	mv	s8,a0
	li	a0,5
	mul	a0,s6,a0
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s3
	call	__subsf3
	mv	a1,zero
	mv	s6,a0
	call	__ltsf2
	bge	a0,zero,.L309
	mv	s6,zero
	.align	1
.L309:
	mv	a1,s8
	mv	a0,s6
	call	__mulsf3
	mv	s6,a0
	mv	a0,s4
	call	__floatsisf
	mv	a1,a0
	mv	a0,s6
	call	__addsf3
	mv	a1,zero
	mv	s4,a0
	call	__ltsf2
	blt	a0,zero,.L358
	lui	a5,%hi(.LC42)
	lw	s6,%lo(.LC42)(a5)
	mv	a0,s4
	mv	a1,s6
	call	__ltsf2
	blt	a0,zero,.L310
	mv	s4,s6
	j	.L310
	.align	1
.L358:
	mv	s4,zero
	.align	1
.L310:
	li	a5,86016
	add	a5,s1,a5
	sw	s4,1128(a5)
	j	.L306
	.align	1
.L303:
	lbu	a0,1283(s4)
	call	__floatsisf
	mv	a1,s3
	call	__lesf2
	bgt	a0,zero,.L395
	.align	1
.L405:
	lw	a5,1072(s4)
	beq	a5,zero,.L316
	lw	a0,1076(s4)
	.align	1
.L402:
	call	__floatunsisf
	.align	1
.L314:
	li	a5,86016
	add	a5,s1,a5
	sw	a0,1128(a5)
	j	.L306
	.align	1
.L316:
	lhu	a0,1160(s4)
	j	.L402
	.align	1
.L395:
	mv	a0,zero
	j	.L314
	.align	1
.L361:
	mv	s8,zero
	.align	1
.L317:
	li	s4,86016
	add	s6,s1,s4
	li	a2,96
	li	a1,0
	addi	a0,s0,-160
	sw	s8,1128(s6)
	call	memset
	lw	a3,0(s2)
	lw	a4,36(s2)
	lw	a5,40(s2)
	div	a4,a4,a3
	addi	s4,s4,1072
	add	s4,s1,s4
	mv	a1,zero
	lui	s8,%hi(CDC_GLOBAL_LOG_LEVEL)
	div	a5,a5,a3
	sw	a4,36(s2)
	sw	a5,40(s2)
	sb	zero,24(s4)
	sb	zero,25(s4)
	sb	zero,26(s4)
	sb	zero,27(s4)
	lw	a0,1128(s6)
	call	__gtsf2
	bgt	a0,zero,.L319
	.align	1
.L342:
	li	a5,86016
	add	s1,s1,a5
	mv	a1,zero
	lw	a0,1128(s1)
	call	__nesf2
	snez	a0,a0
	sb	a0,60(s2)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s8)
	li	s9,2
	sw	s3,1140(s1)
	bgtu	a5,s9,.L299
	lui	s2,%hi(CDC_LOG_LEVEL_NAME)
	lui	s4,%hi(.LANCHOR0+140)
	addi	s2,s2,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s2)
	addi	s4,s4,%lo(.LANCHOR0+140)
	lui	s7,%hi(.LC4)
	lui	s6,%hi(.LC31)
	li	a4,858
	mv	a3,s4
	addi	a2,s7,%lo(.LC4)
	addi	a0,s6,%lo(.LC31)
	call	printk
	lw	a0,1128(s1)
	call	__extendsfdf2
	lbu	a3,1283(s1)
	mv	a5,a1
	mv	a4,a0
	lbu	a2,1282(s1)
	lbu	a1,1269(s1)
	lui	a0,%hi(.LC48)
	addi	a0,a0,%lo(.LC48)
	call	PRINTK_FLOAT
	lui	s5,%hi(.LC33)
	addi	a0,s5,%lo(.LC33)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s8)
	bgtu	a5,s9,.L299
	lw	a1,8(s2)
	mv	a3,s4
	addi	a2,s7,%lo(.LC4)
	li	a4,863
	addi	a0,s6,%lo(.LC31)
	call	printk
	lhu	a6,1160(s1)
	lw	a5,1076(s1)
	lw	a4,1072(s1)
	mv	a0,s3
	sw	a6,-172(s0)
	sw	a5,-168(s0)
	sw	a4,-164(s0)
	call	__extendsfdf2
	lw	a6,-172(s0)
	mv	a2,a0
	lw	a5,-168(s0)
	lw	a4,-164(s0)
	lui	a0,%hi(.LC49)
	addi	a0,a0,%lo(.LC49)
	mv	a3,a1
	call	PRINTK_FLOAT
	addi	a0,s5,%lo(.LC33)
	call	printk
	.align	1
.L299:
	lw	ra,252(sp)
	lw	s0,248(sp)
	lw	s1,244(sp)
	lw	s2,240(sp)
	lw	s3,236(sp)
	lw	s4,232(sp)
	lw	s5,228(sp)
	lw	s6,224(sp)
	lw	s7,220(sp)
	lw	s8,216(sp)
	lw	s9,212(sp)
	lw	s10,208(sp)
	lw	s11,204(sp)
	addi	sp,sp,256
	jr	ra
	.align	1
.L319:
	lbu	a5,1266(s6)
	beq	a5,zero,.L324
	lw	a0,28(s2)
	call	__floatsisf
	lw	a1,%lo(.LC41)(s7)
	call	__mulsf3
	mv	s4,a0
	lw	a0,0(s2)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s4
	call	__divsf3
	mv	s10,a0
	sw	a0,1104(s6)
	lw	a0,32(s2)
	call	__floatsisf
	lw	a1,%lo(.LC41)(s7)
	call	__mulsf3
	mv	s4,a0
	lw	a0,0(s2)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s4
	call	__divsf3
	lui	a5,%hi(.LC45)
	sw	a0,1108(s6)
	mv	s4,a0
	mv	a0,s10
	lw	a1,%lo(.LC45)(a5)
	call	__gesf2
	lui	a2,%hi(.LC45)
	lw	a1,%lo(.LC45)(a2)
	blt	a0,zero,.L397
	lbu	a5,1268(s6)
	beq	a5,zero,.L324
	lw	a5,36(s2)
	li	a4,3
	mul	a4,a4,a5
	li	a5,24576
	add	a5,s1,a5
	lw	a5,-508(a5)
	li	a3,2
	neg	a2,a5
	bltu	a4,a2,.L328
	srli	a5,a5,1
	neg	a5,a5
	sltu	a3,a4,a5
	.align	1
.L328:
	li	a4,86016
	add	a4,s1,a4
	sb	a3,1097(a4)
	.align	1
.L324:
	li	s4,86016
	add	s4,s1,s4
	lbu	a5,1267(s4)
	beq	a5,zero,.L332
	lw	a0,20(s2)
	call	__floatsisf
	lw	a1,%lo(.LC41)(s7)
	call	__mulsf3
	mv	s6,a0
	lw	a0,0(s2)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s6
	call	__divsf3
	mv	s10,a0
	sw	a0,1112(s4)
	lw	a0,24(s2)
	call	__floatsisf
	lw	a1,%lo(.LC41)(s7)
	call	__mulsf3
	mv	s6,a0
	lw	a0,0(s2)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s6
	call	__divsf3
	lui	a5,%hi(.LC45)
	sw	a0,1116(s4)
	mv	s6,a0
	mv	a0,s10
	lw	a1,%lo(.LC45)(a5)
	call	__gesf2
	lui	a3,%hi(.LC45)
	lw	a1,%lo(.LC45)(a3)
	blt	a0,zero,.L398
	lbu	a5,1268(s4)
	beq	a5,zero,.L332
	li	a5,24576
	add	a5,s1,a5
	lw	a5,-504(a5)
	lw	a4,40(s2)
	neg	a2,a5
	li	a3,2
	bltu	a4,a2,.L336
	srli	a5,a5,1
	neg	a5,a5
	sltu	a3,a4,a5
	.align	1
.L336:
	li	a4,86016
	add	a4,s1,a4
	sb	a3,1099(a4)
	.align	1
.L332:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s8)
	li	a5,2
	bgtu	a4,a5,.L339
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+84)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC31)
	addi	a2,a2,%lo(.LC4)
	li	a4,647
	addi	a3,a3,%lo(.LANCHOR0+84)
	addi	a0,a0,%lo(.LC31)
	call	printk
	li	a4,4096
	add	a4,s1,a4
	lw	s6,-1876(a4)
	lw	a4,40(s2)
	lw	a6,32(s2)
	lw	a5,20(s2)
	lw	a3,28(s2)
	li	s4,86016
	sw	a4,52(sp)
	lw	a4,36(s2)
	add	s4,s1,s4
	sw	a4,48(sp)
	lbu	a4,1099(s4)
	sw	a6,-172(s0)
	sw	a4,44(sp)
	lbu	a4,1098(s4)
	sw	a5,-168(s0)
	sw	a4,40(sp)
	lbu	a4,1097(s4)
	sw	a3,-164(s0)
	sw	a4,36(sp)
	lbu	a4,1096(s4)
	sw	a4,32(sp)
	lw	a0,1116(s4)
	call	__extendsfdf2
	sw	a0,24(sp)
	sw	a1,28(sp)
	lw	a0,1112(s4)
	call	__extendsfdf2
	sw	a0,16(sp)
	sw	a1,20(sp)
	lw	a0,1108(s4)
	call	__extendsfdf2
	sw	a0,8(sp)
	sw	a1,12(sp)
	lw	a0,1104(s4)
	call	__extendsfdf2
	lw	a6,-172(s0)
	sw	a0,0(sp)
	lw	a5,-168(s0)
	lw	a3,-164(s0)
	lui	a0,%hi(.LC46)
	addi	a0,a0,%lo(.LC46)
	sw	a1,4(sp)
	mv	a4,a6
	mv	a2,s9
	mv	a1,s6
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC33)
	addi	a0,a0,%lo(.LC33)
	call	printk
	.align	1
.L339:
	addi	a2,s0,-160
	mv	a1,s9
	mv	a0,s1
	call	h264EncMotionCrossExpandCreat
	li	a5,18
	bgt	a0,a5,.L367
	mv	s11,a0
	bge	a0,zero,.L341
	li	s11,0
	.align	1
.L341:
	ble	a0,zero,.L342
	.align	1
.L340:
	lui	a5,%hi(.LANCHOR0+112)
	addi	a2,a5,%lo(.LANCHOR0+112)
	li	s4,86016
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	sw	a2,-172(s0)
	addi	s6,s0,-160
	addi	a2,a5,%lo(CDC_LOG_LEVEL_NAME)
	add	s4,s1,s4
	lw	a3,%lo(.LC41)(s7)
	sw	zero,-164(s0)
	sw	a2,-176(s0)
	sw	a3,-180(s0)
	.align	1
.L343:
	lw	a2,-164(s0)
	beq	s11,a2,.L342
	lw	s10,0(s6)
	slli	s7,s10,6
	add	s7,s5,s7
	lbu	a4,59(s7)
	bne	a4,zero,.L344
	bgt	s10,zero,.L344
	lw	a4,1088(s4)
	bgeu	s10,a4,.L345
	.align	1
.L344:
	lhu	a0,52(s7)
	call	__floatunsisf
	sw	a0,1132(s4)
	lbu	a2,58(s7)
	lbu	a4,1284(s4)
	sw	a2,-168(s0)
	lw	a1,1128(s4)
	beq	a4,zero,.L346
	sub	a0,s10,s9
	srai	a3,a0,31
	xor	a0,a3,a0
	sub	a0,a0,a3
	li	a3,21
	ble	a0,a3,.L347
	li	a3,22
	div	a0,a0,a3
	.align	1
.L347:
	mul	a0,a4,a0
	bge	a0,zero,.L348
	li	a0,0
	.align	1
.L348:
	li	a4,100
	ble	a0,a4,.L349
	li	a0,100
	.align	1
.L349:
	li	a4,100
	sub	a0,a4,a0
	sw	a1,-184(s0)
	call	__floatsisf
	lw	a1,-184(s0)
	call	__mulsf3
	lw	a1,-180(s0)
	call	__divsf3
	mv	a1,a0
	.align	1
.L346:
	mv	a0,a1
	sw	a1,-184(s0)
	call	__fixunssfsi
	slli	a4,s10,6
	sh	a0,54(s7)
	add	a4,s5,a4
	li	a3,1
	sb	a3,59(a4)
	lw	a3,-168(s0)
	li	a0,256
	lea.h	a4,s4,a3
	lhu	s7,1288(a4)
	sub	a0,a0,s7
	call	__floatsisf
	lw	a1,-184(s0)
	call	__mulsf3
	sw	a0,-168(s0)
	mv	a0,s7
	call	__floatsisf
	lw	a1,1132(s4)
	call	__mulsf3
	lw	a4,-168(s0)
	mv	a1,a0
	mv	a0,a4
	call	__addsf3
	call	__fixsfsi
	srai	a0,a0,8
	mv	a4,a0
	li	a3,4096
	bfoz	a0,a0,15,0
	bltu	a0,a3,.L350
	li	a4,4096
	addi	a4,a4,-1
	.align	1
.L350:
	li	s7,45056
	addi	s7,s7,-2040
	add	a3,s10,s7
	sh	a4,1092(s4)
	lea.h	a3,s1,a3
	slli	a5,s10,6
	add	a5,s5,a5
	sh	a4,10(a3)
	sh	a4,56(a5)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s8)
	li	a5,2
	bgtu	a4,a5,.L345
	lw	a1,-176(s0)
	lw	a3,-172(s0)
	lw	a1,8(a1)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC31)
	li	a4,741
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC31)
	call	printk
	lw	a1,0(s6)
	lui	a0,%hi(.LC47)
	add	s7,a1,s7
	lea.h	s7,s1,s7
	lhu	a2,10(s7)
	addi	a0,a0,%lo(.LC47)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC33)
	addi	a0,a0,%lo(.LC33)
	call	printk
	.align	1
.L345:
	lw	a3,-164(s0)
	addi	s6,s6,4
	addi	a2,a3,1
	sw	a2,-164(s0)
	j	.L343
	.align	1
.L397:
	mv	a0,s4
	call	__gesf2
	blt	a0,zero,.L324
	lbu	a5,1268(s6)
	beq	a5,zero,.L324
	lw	a5,36(s2)
	li	a4,3
	mul	a4,a4,a5
	li	a5,24576
	add	a5,s1,a5
	lw	a5,-508(a5)
	li	a3,2
	bgtu	a4,a5,.L330
	srli	a5,a5,1
	sgtu	a3,a4,a5
	.align	1
.L330:
	li	a4,86016
	add	a4,s1,a4
	sb	a3,1096(a4)
	j	.L324
	.align	1
.L398:
	mv	a0,s6
	call	__gesf2
	blt	a0,zero,.L332
	lbu	a5,1268(s4)
	beq	a5,zero,.L332
	li	a5,24576
	add	a5,s1,a5
	lw	a4,40(s2)
	lw	a5,-504(a5)
	li	a3,2
	bgtu	a4,a5,.L338
	srli	a5,a5,1
	sgtu	a3,a4,a5
	.align	1
.L338:
	li	a4,86016
	add	a4,s1,a4
	sb	a3,1098(a4)
	j	.L332
	.align	1
.L367:
	li	s11,19
	j	.L340
	.size	H264EncCalcRegionLinkMotionThr, .-H264EncCalcRegionLinkMotionThr
	.globl	__eqsf2
	.align	1
	.globl	H264EncCalcRegionLinkThr
	.type	H264EncCalcRegionLinkThr, @function
H264EncCalcRegionLinkThr:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s5,20(sp)
	sw	ra,44(sp)
	sw	s4,24(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	addi	s0,sp,48
	li	a5,4096
	li	s2,24576
	add	a5,a0,a5
	addi	s2,s2,-500
	lbu	a5,-1912(a5)
	add	s2,a0,s2
	slli	s5,a1,6
	mv	s1,a0
	mv	s3,a1
	add	s2,s2,s5
	bne	a5,zero,.L407
	lbu	a5,59(s2)
	beq	a5,zero,.L408
	li	a5,45056
	addi	a5,a5,-2040
	add	a5,a1,a5
	lea.h	a5,a0,a5
	lhu	s6,10(a5)
	li	s4,86016
	mv	a0,s6
	add	s4,s1,s4
	call	__floatsisf
	lw	a1,1128(s4)
	call	__gtsf2
	ble	a0,zero,.L408
	mv	a0,s6
	call	__floatunsisf
	sw	a0,1128(s4)
	.align	1
.L408:
	li	a5,86016
	add	a5,s1,a5
	lw	a0,1128(a5)
	call	__fixunssfsi
	sh	a0,54(s2)
	.align	1
.L407:
	li	s4,86016
	add	s4,s1,s4
	lw	s7,1128(s4)
	mv	a1,zero
	mv	a0,s7
	lw	s6,1132(s4)
	call	__eqsf2
	bne	a0,zero,.L431
	mv	a0,s6
	call	__fixsfsi
	.align	1
.L412:
	li	a5,4096
	add	a5,s1,a5
	lw	a3,-1876(a5)
	li	a4,1
	ble	a3,a4,.L413
	li	a4,86016
	add	a4,s1,a4
	lbu	a4,1273(a4)
	beq	a4,zero,.L414
	lbu	a5,-1912(a5)
	beq	a5,zero,.L415
	.align	1
.L414:
	li	a5,86016
	add	a5,s1,a5
	lbu	a5,1272(a5)
	beq	a5,zero,.L413
	li	a5,4096
	add	a5,s1,a5
	lbu	a5,-1912(a5)
	bnec	a5,2,.L413
	.align	1
.L415:
	li	a5,53248
	add	s5,s1,s5
	add	s5,a5,s5
	lhu	a3,1860(s5)
	li	a4,86016
	add	a4,s1,a4
	sh	a3,1094(a4)
	lhu	a4,1294(a4)
	li	a5,256
	sub	a5,a5,a4
	mul	a5,a5,a3
	mul	a0,a4,a0
	add	a0,a5,a0
	srai	a0,a0,8
	.align	1
.L413:
	mv	a5,a0
	li	a4,4096
	bfoz	a0,a0,15,0
	bltu	a0,a4,.L416
	li	a5,4096
	addi	a5,a5,-1
	.align	1
.L416:
	li	a4,86016
	add	a4,s1,a4
	sh	a5,1092(a4)
	li	a4,45056
	addi	a4,a4,-2040
	add	s3,s3,a4
	lea.h	s1,s1,s3
	sh	a5,10(s1)
	sh	a5,56(s2)
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L431:
	lbu	a5,58(s2)
	li	a0,256
	lea.h	s4,s4,a5
	lhu	s4,1288(s4)
	sub	a0,a0,s4
	call	__floatsisf
	mv	a1,s7
	call	__mulsf3
	mv	s7,a0
	mv	a0,s4
	call	__floatsisf
	mv	a1,s6
	call	__mulsf3
	mv	a1,a0
	mv	a0,s7
	call	__addsf3
	call	__fixsfsi
	srai	a0,a0,8
	j	.L412
	.size	H264EncCalcRegionLinkThr, .-H264EncCalcRegionLinkThr
	.section	.rodata.str1.4
	.align	2
.LC54:
	.string	"%s: %s <%s:%u>: \033[40;31mresult null\033[0m\n"
	.align	2
.LC55:
	.string	"%s: %s <%s:%u>: \033[40;31mregion null\033[0m\n"
	.section	.srodata.cst4
	.align	2
.LC50:
	.word	1065353216
	.align	2
.LC51:
	.word	1036831949
	.align	2
.LC52:
	.word	1082130432
	.align	2
.LC53:
	.word	1084227584
	.align	2
.LC56:
	.word	1120403456
	.text
	.align	1
	.globl	H264InitRegionLinkParam
	.type	H264InitRegionLinkParam, @function
H264InitRegionLinkParam:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	ra,44(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	addi	s0,sp,48
	li	a5,86016
	add	a5,a0,a5
	lw	s3,1308(a5)
	lbu	a5,1263(a5)
	mv	s1,a0
	beq	a5,zero,.L434
	li	s2,24576
	lui	a5,%hi(.LC52)
	add	s2,a0,s2
	lw	a1,%lo(.LC52)(a5)
	lw	a0,-520(s2)
	call	__mulsf3
	lui	a5,%hi(.LC53)
	lw	a1,%lo(.LC53)(a5)
	call	__subsf3
	call	__fixsfsi
	bge	a0,zero,.L435
	li	a0,0
	.align	1
.L435:
	li	a5,29
	ble	a0,a5,.L436
	li	a0,29
	.align	1
.L436:
	lui	a5,%hi(.LANCHOR0)
	addi	a5,a5,%lo(.LANCHOR0)
	lea.w	a0,a5,a0
	lw	a5,172(a0)
	li	a0,24576
	li	a2,32768
	addi	a0,a0,-500
	sw	a5,-512(s2)
	addi	a2,a2,-1792
	li	a1,0
	add	a0,s1,a0
	li	s2,86016
	add	s2,s1,s2
	call	memset
	lbu	a0,1282(s2)
	sw	zero,1072(s2)
	call	__floatunsisf
	sw	a0,1120(s2)
	lbu	a0,1283(s2)
	call	__floatunsisf
	sw	a0,1124(s2)
	.align	1
.L434:
	li	a5,86016
	add	a5,s1,a5
	lbu	a5,1262(a5)
	beq	a5,zero,.L437
	bne	s3,zero,.L438
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L437
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+292)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC54)
	lw	a1,24(a5)
	li	a4,924
	addi	a3,a3,%lo(.LANCHOR0+292)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC54)
	.align	1
.L461:
	call	printk
	.align	1
.L437:
	li	a4,86016
	add	a4,s1,a4
	lbu	a5,1263(a4)
	beq	a5,zero,.L440
	lbu	a5,1270(a4)
	beq	a5,zero,.L440
	li	a5,4096
	add	a5,s1,a5
	lw	a3,1416(a5)
	lw	a5,-1880(a5)
	lbu	a2,1286(a4)
	rem	a5,a5,a3
	ble	a5,a2,.L441
	lbu	a4,1285(a4)
	sub	a4,a3,a4
	blt	a5,a4,.L440
	.align	1
.L441:
	li	s2,86016
	add	s2,s1,s2
	li	a4,1
	sw	a4,1072(s2)
	bgt	a5,a2,.L442
	lhu	a5,1164(s2)
	sw	a5,1076(s2)
	.align	1
.L440:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-1876(a5)
	bnec	a5,1,.L433
	li	a0,53248
	li	a2,32768
	addi	a0,a0,1804
	addi	a2,a2,-1792
	li	a1,0
	add	a0,s1,a0
	call	memset
	.align	1
.L433:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L438:
	lw	a0,0(s3)
	bne	a0,zero,.L439
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L437
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+292)
	lui	a2,%hi(.LC4)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC55)
	lw	a1,24(a5)
	li	a4,926
	addi	a3,a3,%lo(.LANCHOR0+292)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC55)
	j	.L461
	.align	1
.L439:
	li	a2,4096
	addi	a2,a2,1712
	li	a1,0
	call	memset
	j	.L437
	.align	1
.L442:
	lbu	a4,1271(s2)
	lhu	s4,1162(s2)
	beq	a4,zero,.L443
	lbu	a0,1285(s2)
	add	a0,a0,a5
	sub	a0,a0,a3
	call	__floatsisf
	sw	a0,-36(s0)
	lbu	a0,1287(s2)
	lui	s2,%hi(.LC56)
	call	__floatsisf
	lw	a1,-36(s0)
	call	__mulsf3
	mv	a1,a0
	lw	a0,%lo(.LC56)(s2)
	call	__subsf3
	lw	a1,%lo(.LC56)(s2)
	call	__divsf3
	mv	a1,zero
	mv	s2,a0
	call	__ltsf2
	blt	a0,zero,.L446
	lui	a5,%hi(.LC50)
	lw	s3,%lo(.LC50)(a5)
	mv	a0,s2
	mv	a1,s3
	call	__gtsf2
	bgt	a0,zero,.L447
	.align	1
.L444:
	mv	a0,s4
	call	__floatsisf
	li	s3,86016
	mv	a1,s2
	add	s3,s1,s3
	call	__mulsf3
	call	__fixsfsi
	sw	a0,1076(s3)
	j	.L440
	.align	1
.L446:
	lui	a5,%hi(.LC51)
	lw	s2,%lo(.LC51)(a5)
	j	.L444
	.align	1
.L447:
	mv	s2,s3
	j	.L444
	.align	1
.L443:
	sw	s4,1076(s2)
	j	.L440
	.size	H264InitRegionLinkParam, .-H264InitRegionLinkParam
	.align	1
	.globl	h264NormalGetQpMapDeltaQp
	.type	h264NormalGetQpMapDeltaQp, @function
h264NormalGetQpMapDeltaQp:
	addi	sp,sp,-16
	sw	s0,12(sp)
	li	a4,94208
	addi	s0,sp,16
	add	a4,a0,a4
	lw	a5,80(a4)
	sw	zero,76(a4)
	bne	a5,zero,.L463
	li	a3,4096
	add	a3,a0,a3
	lw	a5,-1196(a3)
	lw	a3,556(a3)
	sub	a5,a5,a3
	srai	a2,a5,31
	xor	a5,a2,a5
	lw	a3,104(a4)
	sub	a5,a5,a2
	bge	a5,a3,.L464
	mv	a5,a3
	.align	1
.L464:
	li	a3,94208
	add	a0,a0,a3
	lw	a3,108(a0)
	ble	a5,a3,.L468
	.align	1
.L470:
	mv	a5,a3
	j	.L468
	.align	1
.L463:
	bnec	a5,2,.L462
	li	a5,16384
	add	a5,a0,a5
	lw	a3,104(a4)
	lw	a5,1644(a5)
	bgeu	a5,a3,.L467
	mv	a5,a3
	.align	1
.L467:
	li	a3,94208
	add	a0,a0,a3
	lw	a3,108(a0)
	bgtu	a5,a3,.L470
	.align	1
.L468:
	sw	a5,76(a4)
	.align	1
.L462:
	lw	s0,12(sp)
	addi	sp,sp,16
	jr	ra
	.size	h264NormalGetQpMapDeltaQp, .-h264NormalGetQpMapDeltaQp
	.align	1
	.globl	h264AdaptGetQpMapDeltaQp
	.type	h264AdaptGetQpMapDeltaQp, @function
h264AdaptGetQpMapDeltaQp:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s5,4(sp)
	addi	s0,sp,32
	li	s3,94208
	add	s3,a0,s3
	li	a5,4096
	add	a5,a0,a5
	sw	zero,80(s3)
	mv	s1,a0
	lw	s5,756(a5)
	li	s4,0
	bnec	s5,1,.L472
	lbu	a5,87(s3)
	beq	a5,zero,.L472
	li	s2,90112
	add	s2,a0,s2
	lbu	a5,-1392(s2)
	beq	a5,zero,.L472
	lw	a1,-880(s2)
	lw	a0,-1708(s2)
	call	__mulsf3
	mv	a1,a0
	lw	a0,-672(s2)
	call	__gtsf2
	ble	a0,zero,.L473
	sw	s5,80(s3)
	.align	1
.L473:
	mv	a0,s1
	call	h264NormalGetQpMapDeltaQp
	li	a5,94208
	add	a5,s1,a5
	lw	s4,76(a5)
	.align	1
.L472:
	li	s2,94208
	add	s2,s1,s2
	lbu	a5,88(s2)
	beq	a5,zero,.L471
	li	a5,2
	mv	a0,s1
	sw	a5,80(s2)
	call	h264NormalGetQpMapDeltaQp
	lw	a5,76(s2)
	beq	s4,zero,.L471
	beq	a5,zero,.L471
	add	a5,a5,s4
	bfoz	a5,a5,24,1
	sw	a5,76(s2)
	.align	1
.L471:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	addi	sp,sp,32
	jr	ra
	.size	h264AdaptGetQpMapDeltaQp, .-h264AdaptGetQpMapDeltaQp
	.align	1
	.globl	H264AdaptFrameMapParam
	.type	H264AdaptFrameMapParam, @function
H264AdaptFrameMapParam:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a5,94208
	add	a5,a0,a5
	lbu	a4,86(a5)
	beq	a4,zero,.L492
	call	h264AdaptGetQpMapDeltaQp
	.align	1
.L491:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L492:
	lw	a4,92(a5)
	sw	a4,80(a5)
	call	h264NormalGetQpMapDeltaQp
	j	.L491
	.size	H264AdaptFrameMapParam, .-H264AdaptFrameMapParam
	.section	.rodata.str1.4
	.align	2
.LC57:
	.string	"frmIdx: %d, mbIdx: %d, mbQp: %d, pMap: %d"
	.text
	.align	1
	.globl	H264UpdateQpMapData
	.type	H264UpdateQpMapData, @function
H264UpdateQpMapData:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	lw	a5,404(a0)
	li	s1,0
	lw	t1,60(a5)
	beq	t1,zero,.L496
	li	a2,22
	rem	a2,a1,a2
	li	a5,24576
	add	a5,a0,a5
	lw	a3,-508(a5)
	lw	a4,-504(a5)
	li	a5,4096
	add	a5,a0,a5
	lw	a7,1368(a5)
	lw	a6,1372(a5)
	mul	t3,a6,a7
	addi	a7,a7,-1
	mul	a2,a2,a3
	addi	a2,a2,15
	srli	a2,a2,4
	bleu	a2,a7,.L497
	mv	a2,a7
	.align	1
.L497:
	li	a5,22
	div	a5,a1,a5
	addi	a6,a6,-1
	mul	a5,a5,a4
	addi	a5,a5,15
	srli	a5,a5,4
	bleu	a5,a6,.L498
	mv	a5,a6
	.align	1
.L498:
	srli	a3,a3,4
	add	a3,a3,a2
	bleu	a3,a7,.L499
	mv	a3,a7
	.align	1
.L499:
	srli	a4,a4,4
	add	a4,a4,a5
	bleu	a4,a6,.L500
	mv	a4,a6
	.align	1
.L500:
	li	a7,4096
	li	s1,0
	add	a7,a0,a7
	addi	a1,t3,-1
	.align	1
.L501:
	bgeu	a4,a5,.L507
	.align	1
.L496:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	bgtu	a4,a5,.L495
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	mv	s2,a0
	lui	a3,%hi(.LANCHOR0+316)
	lui	a2,%hi(.LC4)
	lui	a0,%hi(.LC31)
	li	a4,1050
	addi	a3,a3,%lo(.LANCHOR0+316)
	addi	a2,a2,%lo(.LC4)
	addi	a0,a0,%lo(.LC31)
	call	printk
	li	a0,4096
	add	s2,s2,a0
	lw	a1,-1876(s2)
	lui	a0,%hi(.LC57)
	addi	a0,a0,%lo(.LC57)
	li	a3,0
	mv	a2,s1
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC33)
	addi	a0,a0,%lo(.LC33)
	call	printk
	.align	1
.L495:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L503:
	lw	s1,1368(a7)
	mul	s1,a5,s1
	add	s1,s1,a6
	bleu	s1,a1,.L502
	mv	s1,a1
	.align	1
.L502:
	lea.w	t4,t1,s1
	lw	t3,0(t4)
	addi	a6,a6,1
	ori	t3,t3,128
	sw	t3,0(t4)
	.align	1
.L504:
	bgeu	a3,a6,.L503
	addi	a5,a5,1
	j	.L501
	.align	1
.L507:
	mv	a6,a2
	j	.L504
	.size	H264UpdateQpMapData, .-H264UpdateQpMapData
	.section	.srodata.cst4
	.align	2
.LC58:
	.word	1101004800
	.align	2
.LC59:
	.word	1139933184
	.align	2
.LC60:
	.word	1116471296
	.text
	.align	1
	.globl	H264EncFramePeakRtRegionLink
	.type	H264EncFramePeakRtRegionLink, @function
H264EncFramePeakRtRegionLink:
	addi	sp,sp,-64
	li	a4,4096
	sw	s0,56(sp)
	sw	s1,52(sp)
	addi	s0,sp,64
	sw	ra,60(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	addi	a1,a4,-896
	li	a3,90112
	sw	a1,-52(s0)
	addi	a1,a4,-1496
	addi	a2,a4,-296
	add	a3,a0,a3
	sw	a1,-48(s0)
	addi	a1,a4,-1
	addi	a4,a4,-196
	li	a5,86016
	sw	a4,-40(s0)
	lbu	a4,-647(a3)
	add	a5,a0,a5
	sw	a2,-56(s0)
	sw	a1,-44(s0)
	sw	a2,-36(s0)
	lw	s4,1144(a5)
	mv	s1,a0
	lw	a5,-708(a3)
	bne	a4,zero,.L511
	li	a4,2
	bleu	a5,a4,.L512
	li	a5,2
	.align	1
.L512:
	addi	a2,s0,-32
	lea.w	a5,a2,a5
	lw	s2,-24(a5)
	lw	a0,-12(a5)
	sub	a0,a0,s2
	call	__floatunsisf
	lui	a5,%hi(.LC58)
	lw	a1,%lo(.LC58)(a5)
	call	__divsf3
	mv	s3,a0
	mv	a0,s4
	call	__floatunsisf
	lui	a5,%hi(.LC59)
	lw	a1,%lo(.LC59)(a5)
	call	__divsf3
	lui	a5,%hi(.LC60)
	lw	a1,%lo(.LC60)(a5)
	call	__subsf3
	mv	a1,a0
	mv	a0,s3
	call	__mulsf3
	mv	s3,a0
	mv	a0,s2
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s3
	call	__addsf3
	call	__fixunssfsi
	mv	a1,a0
	.align	1
.L511:
	li	a0,86016
	addi	a0,a0,26
	li	a5,4096
	add	a0,s1,a0
	bltu	a1,a5,.L514
	addi	a1,a5,-1
	.align	1
.L514:
	li	a2,968
	call	memset
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	addi	sp,sp,64
	jr	ra
	.size	H264EncFramePeakRtRegionLink, .-H264EncFramePeakRtRegionLink
	.section	.srodata.cst4
	.align	2
.LC61:
	.word	1065353216
	.align	2
.LC62:
	.word	1116471296
	.align	2
.LC63:
	.word	1149239296
	.align	2
.LC64:
	.word	1120403456
	.align	2
.LC65:
	.word	1139933184
	.align	2
.LC66:
	.word	1101004800
	.text
	.align	1
	.globl	H264EncFramePeakRt2d
	.type	H264EncFramePeakRt2d, @function
H264EncFramePeakRt2d:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s1,68(sp)
	addi	s0,sp,80
	sw	s4,56(sp)
	sw	ra,76(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s5,52(sp)
	sw	s6,48(sp)
	sw	s7,44(sp)
	li	a5,200
	sw	a5,-72(s0)
	li	a5,170
	sw	a5,-68(s0)
	li	a5,120
	sw	a5,-64(s0)
	li	a5,254
	li	s4,90112
	sw	a5,-60(s0)
	li	a5,220
	add	s4,a0,s4
	sw	a5,-56(s0)
	li	a5,180
	sw	a5,-52(s0)
	lw	a5,-1360(s4)
	lw	s3,-708(s4)
	mv	s1,a0
	beq	a5,zero,.L539
	li	s5,4096
	add	s5,a0,s5
	lw	a5,756(s5)
	bnec	a5,1,.L539
	lbu	s2,-772(s4)
	beq	s2,zero,.L541
	lbu	s2,-748(s4)
	beq	s2,zero,.L541
	lui	s2,%hi(.LC63)
	lw	a1,%lo(.LC63)(s2)
	lw	a0,-672(s4)
	call	__mulsf3
	lw	a1,%lo(.LC63)(s2)
	call	__mulsf3
	mv	s2,a0
	lw	a0,1428(s5)
	call	__floatsisf
	mv	s5,a0
	lw	a0,-752(s4)
	call	__floatsisf
	mv	a1,s5
	call	__mulsf3
	lui	a5,%hi(.LC64)
	lw	a1,%lo(.LC64)(a5)
	call	__divsf3
	mv	a1,a0
	mv	a0,s2
	call	__gtsf2
	ble	a0,zero,.L539
	mv	a0,s2
	mv	a1,s5
	call	__divsf3
	li	s2,1
	mv	s4,a0
	.align	1
.L518:
	li	a5,90112
	add	a5,s1,a5
	lbu	a5,-646(a5)
	bne	a5,zero,.L532
	li	a5,86016
	add	a5,s1,a5
	lw	a0,1144(a5)
	call	__floatunsisf
	lui	a5,%hi(.LC65)
	lw	a1,%lo(.LC65)(a5)
	call	__divsf3
	li	a4,2
	mv	s5,a0
	mv	a5,s3
	bleu	s3,a4,.L521
	li	a5,2
	.align	1
.L521:
	addi	a2,s0,-48
	lea.w	a5,a2,a5
	lw	s3,-24(a5)
	lw	a0,-12(a5)
	lui	s6,%hi(.LC62)
	sub	a0,a0,s3
	call	__floatunsisf
	lui	a5,%hi(.LC66)
	lw	a1,%lo(.LC66)(a5)
	call	__divsf3
	mv	s7,a0
	beq	s2,zero,.L522
	lw	s2,%lo(.LC62)(s6)
	mv	a0,s5
	mv	a1,s2
	call	__ltsf2
	bge	a0,zero,.L522
	mv	a1,s4
	mv	a0,s5
	call	__mulsf3
	mv	a1,s2
	mv	s5,a0
	call	__ltsf2
	bge	a0,zero,.L522
	mv	s5,s2
	.align	1
.L522:
	mv	a0,s5
	lw	a1,%lo(.LC62)(s6)
	call	__subsf3
	mv	a1,s7
	call	__mulsf3
	mv	s2,a0
	mv	a0,s3
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s2
	call	__addsf3
	call	__fixsfsi
	li	a5,253
	bgt	a0,a5,.L532
	mv	a4,a0
	bge	a0,zero,.L524
	li	a4,0
	.align	1
.L524:
	li	a5,239
	li	a3,15
	bgt	a0,a5,.L520
	srai	a3,a4,4
	.align	1
.L520:
	li	a5,4096
	add	s1,s1,a5
	andi	a4,a4,0xff
	sb	a4,1844(s1)
	sb	a4,1845(s1)
	li	a4,-983040
	lw	a5,1844(s1)
	addi	a4,a4,-1
	bfoz	a2,a3,16,19
	and	a5,a5,a4
	li	a4,-15728640
	or	a5,a5,a2
	addi	a4,a4,-1
	bfoz	a3,a3,20,23
	and	a5,a5,a4
	or	a5,a5,a3
	sw	a5,1844(s1)
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	lw	s6,48(sp)
	lw	s7,44(sp)
	addi	sp,sp,80
	jr	ra
	.align	1
.L539:
	li	s2,0
	.align	1
.L541:
	lui	a5,%hi(.LC61)
	lw	s4,%lo(.LC61)(a5)
	j	.L518
	.align	1
.L532:
	li	a4,254
	li	a3,15
	j	.L520
	.size	H264EncFramePeakRt2d, .-H264EncFramePeakRt2d
	.section	.srodata.cst4
	.align	2
.LC67:
	.word	1149239296
	.align	2
.LC68:
	.word	1120403456
	.text
	.align	1
	.globl	H264EncFramePeakRtStrategy
	.type	H264EncFramePeakRtStrategy, @function
H264EncFramePeakRtStrategy:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	li	s3,90112
	add	s3,a0,s3
	lw	a5,-1360(s3)
	beq	a5,zero,.L542
	li	s4,4096
	add	s4,a0,s4
	lw	a5,756(s4)
	bnec	a5,1,.L542
	lbu	s2,-772(s3)
	mv	s1,a0
	beq	s2,zero,.L546
	lbu	s2,-748(s3)
	beq	s2,zero,.L546
	lui	s2,%hi(.LC67)
	lw	a1,%lo(.LC67)(s2)
	lw	a0,-672(s3)
	call	__mulsf3
	lw	a1,%lo(.LC67)(s2)
	call	__mulsf3
	mv	s2,a0
	lw	a0,1428(s4)
	call	__floatsisf
	mv	s4,a0
	lw	a0,-752(s3)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s4
	call	__mulsf3
	lui	a5,%hi(.LC68)
	lw	a1,%lo(.LC68)(a5)
	call	__divsf3
	mv	a1,a0
	mv	a0,s2
	call	__gtsf2
	sgt	s2,a0,zero
	.align	1
.L546:
	li	a5,86016
	add	a5,s1,a5
	lw	a4,1144(a5)
	lw	a5,1148(a5)
	bgtu	a4,a5,.L549
	li	a5,90112
	add	a5,s1,a5
	lbu	a5,-647(a5)
	beq	a5,zero,.L542
	.align	1
.L549:
	mv	a0,s1
	call	H264EncFramePeakRtRegionLink
	li	a5,8192
	add	a5,s1,a5
	lbu	a5,-912(a5)
	beq	a5,zero,.L542
	li	a5,86016
	add	a5,s1,a5
	lw	a4,1144(a5)
	lw	a5,1148(a5)
	bgtu	a4,a5,.L548
	li	a5,90112
	add	a5,s1,a5
	lbu	a5,-646(a5)
	or	s2,s2,a5
	beq	s2,zero,.L542
	.align	1
.L548:
	mv	a0,s1
	call	H264EncFramePeakRt2d
	.align	1
.L542:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
	.size	H264EncFramePeakRtStrategy, .-H264EncFramePeakRtStrategy
	.globl	h264_mv_detect_th
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 23
__FUNCTION__.7:
	.string	"h264ChangeMotionSearch"
	.zero	1
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 26
__FUNCTION__.6:
	.string	"h264updateRegionTextParam"
	.zero	2
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 32
__FUNCTION__.5:
	.string	"H264EncCalcRegionLinkTextureThr"
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 28
__FUNCTION__.3:
	.string	"h264EncMotionDirExpandCreat"
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 27
__FUNCTION__.2:
	.string	"h264EncCalExpandFlagAndThr"
	.zero	1
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 31
__FUNCTION__.4:
	.string	"H264EncCalcRegionLinkMotionThr"
	.zero	1
	.type	h264_mv_detect_th, @object
	.size	h264_mv_detect_th, 120
h264_mv_detect_th:
	.word	50
	.word	50
	.word	50
	.word	50
	.word	50
	.word	40
	.word	40
	.word	40
	.word	40
	.word	40
	.word	30
	.word	30
	.word	30
	.word	30
	.word	30
	.word	20
	.word	20
	.word	20
	.word	20
	.word	20
	.word	10
	.word	10
	.word	10
	.word	10
	.word	10
	.word	10
	.word	10
	.word	10
	.word	10
	.word	10
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 24
__FUNCTION__.1:
	.string	"H264InitRegionLinkParam"
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 20
__FUNCTION__.0:
	.string	"H264UpdateQpMapData"
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	motion_mtb_curve, @object
	.size	motion_mtb_curve, 42
motion_mtb_curve:
	.half	195
	.half	390
	.half	585
	.half	780
	.half	975
	.half	1170
	.half	1365
	.half	1560
	.half	1755
	.half	1950
	.half	2145
	.half	2340
	.half	2535
	.half	2730
	.half	2925
	.half	3120
	.half	3315
	.half	3510
	.half	3705
	.half	3900
	.half	4095
	.zero	2
	.type	tex_mtb_curve, @object
	.size	tex_mtb_curve, 42
tex_mtb_curve:
	.half	195
	.half	390
	.half	585
	.half	780
	.half	975
	.half	1170
	.half	1365
	.half	1560
	.half	1755
	.half	1950
	.half	2145
	.half	2340
	.half	2535
	.half	2730
	.half	2925
	.half	3120
	.half	3315
	.half	3510
	.half	3705
	.half	3900
	.half	4095
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
