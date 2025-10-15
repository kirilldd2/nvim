local nvchad_lspconfig = require("nvchad.configs.lspconfig")
nvchad_lspconfig.defaults()

local on_attach = nvchad_lspconfig.on_attach
local capabilities = nvchad_lspconfig.capabilities
local on_init = nvchad_lspconfig.on_init

local lspconfig = require("lspconfig")
local util = require "lspconfig/util"
local configs = require('lspconfig.configs')

lspconfig.gopls.setup {
    on_attach = on_attach,
    capabilities = capabilities,
    cmd = { "gopls" },
    filetypes = { "go", "gomod", "gowork", "gotmpl" },
    root_dir = util.root_pattern("go.work", "go.mod", ".git"),
    settings = {
        gopls = {
            completeUnimported = true,
            analyses = {
                unusedparams = true,
            },
            env = {
                GOFLAGS = "-tags=integration,contract,e2e,sentinel"
            }
        }
    }
}

lspconfig.clangd.setup {
    on_attach = function(client, bufnr)
        client.server_capabilities.signatureHelpProvider = false
        on_attach(client, bufnr)
    end,
    capabilities = capabilities,
    filetypes = { "c", "cpp", "h" },
    cmd = {
        "clangd",
        "--offset-encoding=utf-16",
    },
}

configs.pls = {
    default_config = {
        cmd = { 'protolsp' },
        filetypes = { 'proto' },
        root_dir = util.root_pattern('.git'),
        single_file_support = true,
        settings = {},
    }
}
lspconfig.pls.setup {}

lspconfig.lua_ls.setup {
    on_attach = on_attach,
    capabilities = capabilities,
    on_init = on_init,
    filetypes = { "lua" },

    settings = {
      Lua = {
        diagnostics = {
          globals = { "vim" },
        },
        workspace = {
          library = {
            vim.fn.expand "$VIMRUNTIME/lua",
            vim.fn.expand "$VIMRUNTIME/lua/vim/lsp",
            vim.fn.stdpath "data" .. "/lazy/ui/nvchad_types",
            vim.fn.stdpath "data" .. "/lazy/lazy.nvim/lua/lazy",
          },
          maxPreload = 100000,
          preloadFileSize = 10000,
        },
      },
    },
  }

lspconfig.ts_ls.setup {
    on_attach = on_attach,
    capabilities = capabilities,
    init_options = {
        preferences = {
            disableSuggestions = true,
        },
    },
}
