local null_ls = require("null-ls")
local augroup = vim.api.nvim_create_augroup("LspFormatting", {})

-- TODO: make linter on demand, not on save
local opts = {
  sources = {
    -- Go --
    null_ls.builtins.formatting.gofmt,
    null_ls.builtins.formatting.goimports.with({
        extra_args={"-local", "gitlab.ozon.ru"},
    }),
    null_ls.builtins.formatting.goimports_reviser.with({
        extra_args={"-company-prefixes", "gitlab.ozon.ru", "-use-cache", "-imports-order", "std,general,company,project"},
    }),
    -- null_ls.builtins.diagnostics.golangci_lint.with({
    --     command="bin/golangci-lint",
    --     filetypes={"go"},
    --     extra_args={"--config=/home/kdudchenko/projects/go/golangci-lint/.golangci.pipeline.yaml", "--concurrency=4"},
    --     condition = function (utils)
    --         return not utils.root_matches("storage") and not utils.root_matches("splitter")
    --     end
    -- }),

    -- C --
    null_ls.builtins.formatting.clang_format.with({
        filetypes={"c", "cpp"},
    }),
  },
  on_attach = function(client, bufnr)
    if client.supports_method("textDocument/formatting") then
      vim.api.nvim_clear_autocmds({
        group = augroup,
        buffer = bufnr,
      })
      vim.api.nvim_create_autocmd("BufWritePre", {
        group = augroup,
        buffer = bufnr,
        callback = function()
          vim.lsp.buf.format({ bufnr = bufnr })
        end,
      })
    end
  end,
}
return opts
