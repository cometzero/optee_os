global-incdirs-y += .
srcs-y += main.c

ifeq ($(PLATFORM_FLAVOR),rd1ae)
srcs-y	+= rd1ae_core_pos.S
endif

ifeq ($(CFG_RAS_LSP_PLAT_RDASPEN),y)
srcs-y += rdaspen_lsp_ras_inject_helpers.S
endif
