/* SPDX-License-Identifier: BSD-3-Clause */
/*
 * Copyright (c) 2025, Arm Limited. All rights reserved.
 */

/**
 * @file rdaspen_ras_helpers.S
 * @brief Assembly helpers for RAS error injection on RDAspen (OPTEE)
 */
#include <asm.S>

.global write_errselr_el1
.global read_erxstatus_el1
.global write_erxstatus_el1
.global read_erxctlr_el1

.global write_cpu_pfg_cdn_register
.global write_erxmisc0_el1
.global write_cpu_pfg_ctrl_register_uc
.global write_cpu_pfg_ctrl_register_de
.global write_cpu_pfg_ctrl_register_ce
.global clear_cpu_pfg_ctrl_register
.global clear_cpu_pfg_cdn_register
.global clear_erx_misc0_register
.global clear_daif_async

/* Use raw immediate constants to ensure compatibility with AArch64 assembly */
.set ERXPFGCTL_EN_BIT,     0x80000000
.set ERXPFGCTL_SBE_BIT,    0x40000000
.set ERXPFGCTL_CE_BIT,     0x00000040
.set ERXPFGCTL_UC_BIT,     0x00000002
.set ERXPFGCTL_DE_BIT,     0x00000020
.set ERXPFGCTL_EL1,		   S3_0_C5_C4_5
.set ERXPFGCDN_EL1,		   S3_0_C5_C4_6
.set ERXMISC0_EL1,		   S3_0_C5_C5_0
.set ERXPFGCDN_CDN,		   0xF

/* Select error record */
write_errselr_el1:
	msr	S3_0_C5_C3_1, x0
	ret

/* Read ERXSTATUS_EL1 */
read_erxstatus_el1:
	mrs	x0, S3_0_C5_C4_2
	ret

/* Write ERXSTATUS_EL1 */
write_erxstatus_el1:
	msr	S3_0_C5_C4_2, x0
	ret

/* Read ERXCTLR_EL1 */
read_erxctlr_el1:
	mrs	x0, S3_0_C5_C4_1
	ret

/*
 * void write_cpu_pfg_cdn_register(void);
 */
write_cpu_pfg_cdn_register:
	mov	x0, #ERXPFGCDN_CDN
	msr	ERXPFGCDN_EL1, x0
	ret

/*
 * void write_erxmisc0_el1(uint64_t val);
 */
write_erxmisc0_el1:
	mrs	x1, ERXMISC0_EL1
	orr	x1, x1, x0
	msr	ERXMISC0_EL1, x1
	ret

/*
 * void write_cpu_pfg_ctrl_register_ce(void);
 */
write_cpu_pfg_ctrl_register_ce:
	mrs	x0, ERXPFGCTL_EL1
	orr	x0, x0, #ERXPFGCTL_EN_BIT
	orr	x0, x0, #ERXPFGCTL_SBE_BIT
	orr	x0, x0, #ERXPFGCTL_CE_BIT
	msr	ERXPFGCTL_EL1, x0
	ret

/*
 * void write_cpu_pfg_ctrl_register_uc(void);
 */
write_cpu_pfg_ctrl_register_uc:
	mrs	x0, ERXPFGCTL_EL1
	orr	x0, x0, #ERXPFGCTL_EN_BIT
	orr	x0, x0, #ERXPFGCTL_UC_BIT
	msr	ERXPFGCTL_EL1, x0
	ret

/*
 * void write_cpu_pfg_ctrl_register_de(void);
 */
write_cpu_pfg_ctrl_register_de:
	mrs	x0, ERXPFGCTL_EL1
	orr	x0, x0, #ERXPFGCTL_EN_BIT
	orr	x0, x0, #ERXPFGCTL_DE_BIT
	msr	ERXPFGCTL_EL1, x0
	ret

/*
 * void clear_cpu_pfg_ctrl_register(void);
 */
clear_cpu_pfg_ctrl_register:
	msr	ERXPFGCTL_EL1, xzr
	ret

/*
 * void clear_cpu_pfg_cdn_register(void)
 * Clear the fault generation countdown register
 */
clear_cpu_pfg_cdn_register:
        msr	ERXPFGCDN_EL1, xzr
        ret

/*
 * void clear_erx_misc0_register(void)
 * Clear the MISC0 register
 */
clear_erx_misc0_register:
	msr	ERXMISC0_EL1, xzr
	ret

/* Clear DAIF.A (enable async abort exceptions) */
clear_daif_async:
	msr	DAIFClr, #0x4
	ret
