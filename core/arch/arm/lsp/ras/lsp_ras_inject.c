// SPDX-License-Identifier: BSD-3-Clause
/*
 * Copyright (c) 2025, Arm Limited. All rights reserved.
 */

#include <lsp/ras_inject.h>
#include <trace.h>
#include <initcall.h>
#include <ffa.h>
#include <kernel/thread_spmc.h>
#include <sm/optee_smc.h>

static TEE_Result ras_injection_handler
(uint32_t error_type, uint32_t component, uint32_t data)
{
	uint64_t erx_status;
	TEE_Result ret = TEE_ERROR_CANCEL;

	FMSG("RAS LSP: %s... error_type: %x component: %x data: %x", __func__,
	     error_type, component, data);

	if (component != RAS_COMPONENT_CPU)
		return TEE_ERROR_NOT_SUPPORTED;

	write_errselr_el1(CORE_RAM_ERR_RECORD);
	clear_cpu_pfg_ctrl_register();

	erx_status = read_erxstatus_el1();

	write_erxstatus_el1(erx_status);
	write_cpu_pfg_cdn_register();

	switch (error_type) {
	case RAS_ERROR_PROCESSOR_CORRECTABLE:
		write_erxmisc0_el1(ERX_MISC0_CE_INJ);
		write_cpu_pfg_ctrl_register_ce();

		break;
	case RAS_ERROR_DEFERRED_ERROR:
		write_cpu_pfg_ctrl_register_de();

		break;
	case RAS_ERROR_PROCESSOR_UNCORRECTABLE_FATAL:
		clear_daif_async();
		write_cpu_pfg_ctrl_register_uc();
		erx_status = read_erxstatus_el1();

		break;
	default:
		EMSG("RAS LSP: Unsupported error type: 0x%x", error_type);
	}
	return ret;
}

static void ras_direct_req_handler(struct thread_smc_1_2_regs *args)
{
	uint32_t error_type = args->a5;
	uint32_t component = args->a6;
	uint32_t data = args->a7;

	TEE_Result ret = ras_injection_handler(error_type, component, data);

	if (OPTEE_SMC_IS_64(args->a0))
		args->a0 = FFA_MSG_SEND_DIRECT_RESP_64;
	else
		args->a0 = FFA_MSG_SEND_DIRECT_RESP_32;

	args->a2 = FFA_DST(args->a1);
	args->a3 = ret;
}

static struct spmc_lsp_desc ras_lsp __nex_data = {
	.name = RAS_LSP_NAME,
	.direct_req = ras_direct_req_handler,
	.properties = FFA_PART_PROP_DIRECT_REQ_RECV |
		      FFA_PART_PROP_DIRECT_REQ_SEND,
	.uuid_words = RAS_LSP_UUID,
};

static TEE_Result ras_lsp_init(void)
{
	FMSG("RAS LSP: Registering");
	return spmc_register_lsp(&ras_lsp);
}

nex_service_init_late(ras_lsp_init);
