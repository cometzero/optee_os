/* SPDX-License-Identifier: BSD-3-Clause */
/*
 * Copyright (c) 2025, Arm Limited. All rights reserved.
 *
 */
#ifndef RAS_INJECT_H
#define RAS_INJECT_H

#include <stdint.h>
#include <limits.h>

#ifdef __cplusplus
extern "C" {
#endif

#define FFA_DST(x)              ((x) & UINT16_MAX)
#define FFA_SRC(x)              (((x) >> 16) & UINT16_MAX)

#define CORE_RAM_ERR_RECORD	U(1)

/* Predefined ERXMISC0 value for CE (correctable error) injection */
#define ERX_MISC0_CE_INJ        0x200810000000001ULL

/* UUID for RAS Logical Secure Partition */
#define RAS_LSP_UUID			\
{ 0x7011a688, 0x4dde4053, 0xa5a97bac, 0xf13b8cd4 }

/* Name for RAS Logical Secure Partition */
#define RAS_LSP_NAME			"ras_lsp"

/* Supported RAS components */
#define RAS_COMPONENT_CPU		U(0x01)

/* ACPI EINJ-style error type encodings */
#define RAS_ERROR_PROCESSOR_CORRECTABLE              U(0x00)
#define RAS_ERROR_PROCESSOR_UNCORRECTABLE_NONFATAL   U(0x01)
#define RAS_ERROR_PROCESSOR_UNCORRECTABLE_FATAL      U(0x02)
#define RAS_ERROR_MEMORY_CORRECTABLE                 U(0x10)
#define RAS_ERROR_MEMORY_UNCORRECTABLE               U(0x11)
#define RAS_ERROR_PCI_CORRECTABLE                    U(0x20)
#define RAS_ERROR_PCI_UNCORRECTABLE_NONFATAL         U(0x21)
#define RAS_ERROR_PCI_UNCORRECTABLE_FATAL            U(0x22)
#define RAS_ERROR_PLATFORM_CORRECTABLE               U(0x30)
#define RAS_ERROR_PLATFORM_UNCORRECTABLE_FATAL       U(0x31)
#define RAS_ERROR_FW_COMMUNICATION_ERROR             U(0x40)
#define RAS_ERROR_DEFERRED_ERROR                     U(0xB0)
#define RAS_ERROR_VENDOR_DEFINED_START               U(0x80)

/* Program the CPU PFG countdown value (internal). */
void write_cpu_pfg_cdn_register(void);

/* Write a 64-bit value to ERXMISC0_EL1. */
void write_erxmisc0_el1(uint64_t arg);

/* Program fault generation control register to generate uncontainable error. */
void write_cpu_pfg_ctrl_register_uc(void);

/* Program fault generation control register to generate a deferred error. */
void write_cpu_pfg_ctrl_register_de(void);

/* Program fault generation control register to generate a correctable error. */
void write_cpu_pfg_ctrl_register_ce(void);

/* Clear the fault generation register to inject a new error. */
void clear_cpu_pfg_ctrl_register(void);

/* Clear the fault generation countdown register. */
void clear_cpu_pfg_cdn_register(void);

/* Clear ERXMISC0_EL1. */
void clear_erx_misc0_register(void);

/* Read ERXSTATUS_EL1 for the selected error record (via ERRSELR_EL1). */
uint64_t read_erxstatus_el1(void);

/* Write ERXSTATUS_EL1 (typically W1C to clear sticky status bits). */
void write_erxstatus_el1(uint64_t val);

/* Select the active error record by writing ERRSELR_EL1. */
void write_errselr_el1(uint64_t val);

/* Read ERXCTLR_EL1 for the currently selected error record. */
uint64_t read_erxctlr_el1(void);

/* Clear DAIF.A to unmask asynchronous SError exceptions. */
void clear_daif_async(void);

#ifdef __cplusplus
}
#endif

#endif /* RAS_INJECT_H */
