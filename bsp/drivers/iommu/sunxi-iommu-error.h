/* SPDX-License-Identifier: GPL-2.0 */
/* Copyright(c) 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * IOMMU driver error code definitions
 *
 * This file contains error codes for different failure scenarios in IOMMU driver
 */

#ifndef _SUNXI_IOMMU_ERROR_H_
#define _SUNXI_IOMMU_ERROR_H_

/* Error code base: 0x1000 (Reserved for IOMMU driver specific errors) */

/**
 * E_IOMMU_TLB_FLUSH_TIMEOUT - TLB flush operation timed out
 */
#define E_IOMMU_TLB_FLUSH_TIMEOUT        0x1000

/**
 * E_IOMMU_ENABLE_FAILED - IOMMU hardware enable failed
 * Occurs when IOMMU_ENABLE_REG does not return expected value after enabling
 */
#define E_IOMMU_ENABLE_FAILED            0x1001

/**
 * E_IOMMU_TLB_INVALID_TIMEOUT - TLB invalidation operation timed out
 */
#define E_IOMMU_TLB_INVALID_TIMEOUT      0x1002

/**
 * E_IOMMU_PTW_INVALID_TIMEOUT - PTW cache invalidation operation timed out
 */
#define E_IOMMU_PTW_INVALID_TIMEOUT      0x1003

/**
 * E_IOMMU_WRITE_VA_TIMEOUT - Write VA address request timed out
 * Occurs when writing VA address request fails to complete within timeout
 */
#define E_IOMMU_WRITE_VA_TIMEOUT         0x1004

/**
 * E_IOMMU_READ_VA_TIMEOUT - Read VA address request timed out
 * Occurs when reading VA address request fails to complete within timeout
 */
 #define E_IOMMU_READ_VA_TIMEOUT         0x1005

/**
 * E_IOMMU_PMU_CLEAR_TIMEOUT - PMU count clear operation timed out
 */
 #define E_IOMMU_PMU_CLEAR_TIMEOUT        0x1006

 /**
 * E_IOMMU_ALLOC_DEV_FAILED - Failed to allocate sunxi_iommu_dev structure
 */
#define E_IOMMU_ALLOC_DEV_FAILED        0x1007

/**
 * E_IOMMU_GET_RESOURCE_FAILED - Failed to get platform resource
 */
#define E_IOMMU_GET_RESOURCE_FAILED     0x1008

/**
 * E_IOMMU_IOMAP_FAILED - Failed to map IOMEM region
 */
#define E_IOMMU_IOMAP_FAILED            0x1009

/**
 * E_IOMMU_GET_IRQ_FAILED - Failed to get IRQ resource
 */
#define E_IOMMU_GET_IRQ_FAILED          0x100A

/**
 * E_IOMMU_REQUEST_IRQ_FAILED - Failed to register IRQ handler
 */
#define E_IOMMU_REQUEST_IRQ_FAILED      0x100B

/**
 * E_IOMMU_GET_CLOCK_FAILED - Failed to get clock resource
 */
#define E_IOMMU_GET_CLOCK_FAILED        0x100C

/**
 * E_IOMMU_VERSION_MISMATCH - IOMMU version mismatch
 * Occurs when hardware version doesn't match platform data
 */
#define E_IOMMU_VERSION_MISMATCH        0x100D

/**
 * E_IOMMU_SYSFS_ADD_FAILED - Failed to add sysfs entry
 */
#define E_IOMMU_SYSFS_ADD_FAILED        0x100E

/**
 * E_IOMMU_REGISTER_FAILED - Failed to register IOMMU device
 */
#define E_IOMMU_REGISTER_FAILED         0x100F

/**
 * E_IOMMU_RESET_DEASSERT_FAILED - IOMMU reset control deassert failed
 */
 #define E_IOMMU_RESET_DEASSERT_FAILED  0x1010

 /**
  * E_IOMMU_MIC_INT_ENABLE_FAILED - Micro TLB interrupt enable failed
  */
 #define E_IOMMU_MIC_INT_ENABLE_FAILED  0x1011

 /**
  * E_IOMMU_PVT_HANG_CONFIG_FAILED - Private hang prevention config failed
  */
 #define E_IOMMU_PVT_HANG_CONFIG_FAILED 0x1012

/**
 * E_IOMMU_ALLOC_RESET_CTRL_FAILED - Failed to allocate reset control array
 */
#define E_IOMMU_ALLOC_RESET_CTRL_FAILED 0x1013

/**
 * E_IOMMU_GET_RESET_CTRL_FAILED - Failed to get reset control by index
 */
#define E_IOMMU_GET_RESET_CTRL_FAILED 0x1014

/**
 * E_IOMMU_NO_CLOCKS_FOUND - No clock names found in device tree
 */
#define E_IOMMU_NO_CLOCKS_FOUND 0x1015

/**
 * E_IOMMU_ALLOC_PLAT_DATA_FAILED - Failed to allocate platform data
 */
#define E_IOMMU_ALLOC_PLAT_DATA_FAILED 0x1016

/**
 * E_IOMMU_INIT_PLAT_DATA_FAILED - Failed to initialize platform data
 */
#define E_IOMMU_INIT_PLAT_DATA_FAILED 0x1017

/**
 * E_IOMMU_HW_INIT_FAILED - IOMMU hardware initialization failed
 */
#define E_IOMMU_HW_INIT_FAILED        0x1018

/**
 * E_IOMMU_HW_ENABLE_FAILED - IOMMU hardware enable failed
 */
#define E_IOMMU_HW_ENABLE_FAILED        0x1019

/**
 * E_IOMMU_ALLOC_TMP_DATA_FAILED - Failed to allocate temporary data buffer
 */
#define E_IOMMU_ALLOC_TMP_DATA_FAILED    0x101A

/**
 * E_IOMMU_READ_PROP_FAILED - Failed to read device tree property
 */
#define E_IOMMU_READ_PROP_FAILED         0x101B

/**
 * E_IOMMU_PROP_ARRAY_ODD - Device tree property array size is odd
 */
#define E_IOMMU_PROP_ARRAY_ODD           0x101C

/**
 * E_IOMMU_ALLOC_RESV_REGION_FAILED - Failed to allocate reserved region
 */
#define E_IOMMU_ALLOC_RESV_REGION_FAILED 0x101D

/**
 * E_IOMMU_CREATE_DEBUG_DIR_FAILED - Failed to create debugfs directory
 */
#define E_IOMMU_CREATE_DEBUG_DIR_FAILED  0x101E

/**
 * E_IOMMU_REG_TRACE_HOOK_FAILED - Failed to register trace hook
 */
#define E_IOMMU_REG_TRACE_HOOK_FAILED    0x101F

/**
 * E_IOMMU_ALLOC_IOVA_INFO_FAILED - Failed to allocate IOVA info structure
 */
#define E_IOMMU_ALLOC_IOVA_INFO_FAILED   0x1020

/**
 * E_IOMMU_FREE_IOVA_NOT_FOUND - Attempt to free non-existent IOVA entry
 */
#define E_IOMMU_FREE_IOVA_NOT_FOUND      0x1021

/**
 * E_IOMMU_ALLOC_IOPTE_FAILED - Failed to allocate IOPTE entry
 */
#define E_IOMMU_ALLOC_IOPTE_FAILED       0x1022

/**
 * E_IOMMU_PREPARE_L1_TABLES_FAILED - Failed to prepare L1 page tables
 */
#define E_IOMMU_PREPARE_L1_TABLES_FAILED 0x1023

/**
 * E_IOMMU_DELETE_L2_TABLES_INVALID_DENT - Invalid L1 entry when deleting L2 tables
 */
#define E_IOMMU_DELETE_L2_TABLES_INVALID_DENT 0x1024

/**
 * E_IOMMU_ALLOC_PGTABLE_FAILED - Failed to allocate page table
 */
#define E_IOMMU_ALLOC_PGTABLE_FAILED     0x1025

/**
 * E_IOMMU_ALLOC_PTE_CACHE_FAILED - Failed to create PTE cache
 */
#define E_IOMMU_ALLOC_PTE_CACHE_FAILED   0x1026

/**
 * E_IOMMU_DTE_NOT_MAPPED - DTE entry is not mapped
 */
#define E_IOMMU_DTE_NOT_MAPPED         0x1027

 /**
  * E_IOMMU_PTE_NOT_MAPPED - PTE entry is not mapped
  */
#define E_IOMMU_PTE_NOT_MAPPED         0x1028

/**
 * E_IOMMU_ALLOC_GROUP_FAILED - Failed to allocate iommu group
 */
#define E_IOMMU_ALLOC_GROUP_FAILED 0x1029

/**
 * E_IOMMU_ALLOC_NOTIFIER_FAILED - Failed to allocate notifier structure
 */
#define E_IOMMU_ALLOC_NOTIFIER_FAILED 0x102A

/**
 * E_IOMMU_ALLOC_DOMAIN_FAILED - Failed to allocate sunxi_iommu_domain structure
 */
#define E_IOMMU_ALLOC_DOMAIN_FAILED       0x102B

/**
 * E_IOMMU_ALLOC_SG_BUFFER_FAILED - Failed to allocate scatter-gather buffer
 */
#define E_IOMMU_ALLOC_SG_BUFFER_FAILED    0x102D

/**
 * E_IOMMU_GET_DMA_COOKIE_FAILED - Failed to get DMA cookie for domain
 */
#define E_IOMMU_GET_DMA_COOKIE_FAILED     0x102E

/**
 * E_IOMMU_MICRO_TLB0_INVALID - Micro TLB0 invalid authority error
 */
#define E_IOMMU_MICRO_TLB0_INVALID        0x102F

/**
 * E_IOMMU_MICRO_TLB1_INVALID - Micro TLB1 invalid authority error
 */
#define E_IOMMU_MICRO_TLB1_INVALID        0x1030

/**
 * E_IOMMU_MICRO_TLB2_INVALID - Micro TLB2 invalid authority error
 */
#define E_IOMMU_MICRO_TLB2_INVALID        0x1031

/**
 * E_IOMMU_MICRO_TLB3_INVALID - Micro TLB3 invalid authority error
 */
#define E_IOMMU_MICRO_TLB3_INVALID        0x1032

/**
 * E_IOMMU_MICRO_TLB4_INVALID - Micro TLB4 invalid authority error
 */
#define E_IOMMU_MICRO_TLB4_INVALID        0x1033

/**
 * E_IOMMU_MICRO_TLB5_INVALID - Micro TLB5 invalid authority error
 */
#define E_IOMMU_MICRO_TLB5_INVALID        0x1034

/**
 * E_IOMMU_MICRO_TLB6_INVALID - Micro TLB6 invalid authority error
 */
#define E_IOMMU_MICRO_TLB6_INVALID        0x1035

/**
 * E_IOMMU_L1_PGTABLE_INVALID - L1 PageTable invalid error
 */
#define E_IOMMU_L1_PGTABLE_INVALID        0x1036

/**
 * E_IOMMU_L2_PGTABLE_INVALID - L2 PageTable invalid error
 */
#define E_IOMMU_L2_PGTABLE_INVALID        0x1037

/**
 * E_IOMMU_INT_ERROR - General IOMMU interrupt error
 */
#define E_IOMMU_INT_ERROR                 0x1038

/**
 * E_IOMMU_INVALID_ADDRESS - Invalid address detected during IOMMU operation
 */
#define E_IOMMU_INVALID_ADDRESS        0x1039

/**
 * E_IOMMU_PROBE_FAILED - master probe failed during IOMMU operation
 */
#define E_IOMMU_PROBE_FAILED        0x103A

#endif /* _SUNXI_IOMMU_ERROR_H_ */