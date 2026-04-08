/* SPDX-License-Identifier: BSD-3-Clause */
/*
 * Copyright (c) 2025, Arm Limited. All rights reserved.
 */

/**
 * @file rdaspen_ras_helpers.S
 * @brief Assembly helpers for RAS error injection on RDAspen (OPTEE)
 */
#include <asm.S>

.weak write_errselr_el1
.weak read_erxstatus_el1
.weak write_erxstatus_el1
.weak read_erxctlr_el1

.weak write_cpu_pfg_cdn_register
.weak write_erxmisc0_el1
.weak write_cpu_pfg_ctrl_register_uc
.weak write_cpu_pfg_ctrl_register_de
.weak write_cpu_pfg_ctrl_register_ce
.weak clear_cpu_pfg_ctrl_register
.weak clear_cpu_pfg_cdn_register
.weak clear_erx_misc0_register
.weak clear_daif_async

/* Use raw immediate constants to ensure compatibility with AArch64 assembly */
.set ERXPFGCTL_EN_BIT,     0x80000000
.set ERXPFGCTL_SBE_BIT,    0x40000000
.set ERXPFGCTL_INST_BIT,   0x00001000
.set ERXPFGCTL_CE_BIT,     0x00000040
.set ERXPFGCTL_UC_BIT,     0x00000002
.set ERXPFGCTL_DE_BIT,     0x00000020
.set ERXPFGCTL_EL1,		   S3_0_C5_C4_5
.set ERXPFGCDN_EL1,		   S3_0_C5_C4_6
.set ERXMISC0_EL1,		   S3_0_C5_C5_0

/* Select error record */
write_errselr_el1:
	ret

/* Read ERXSTATUS_EL1 */
read_erxstatus_el1:
	ret

/* Write ERXSTATUS_EL1 */
write_erxstatus_el1:
	ret

/* Read ERXCTLR_EL1 */
read_erxctlr_el1:
	ret

/*
 * void write_cpu_pfg_cdn_register(void);
 */
write_cpu_pfg_cdn_register:
	ret

/*
 * void write_erxmisc0_el1(uint64_t val);
 */
write_erxmisc0_el1:
	ret

/*
 * void write_cpu_pfg_ctrl_register_ce(void);
 */
write_cpu_pfg_ctrl_register_ce:
	ret

/*
 * void write_cpu_pfg_ctrl_register_uc(void);
 */
write_cpu_pfg_ctrl_register_uc:
	ret

/*
 * void write_cpu_pfg_ctrl_register_de(void);
 */
write_cpu_pfg_ctrl_register_de:
	ret

/*
 * void clear_cpu_pfg_ctrl_register(void);
 */
clear_cpu_pfg_ctrl_register:
	ret

/*
 * void clear_cpu_pfg_cdn_register(void)
 * Clear the fault generation countdown register
 */
clear_cpu_pfg_cdn_register:
        ret

/*
 * void clear_erx_misc0_register(void)
 * Clear the MISC0 register
 */
clear_erx_misc0_register:
	ret

/* Clear DAIF.A (enable async abort exceptions) */
clear_daif_async:
	ret
