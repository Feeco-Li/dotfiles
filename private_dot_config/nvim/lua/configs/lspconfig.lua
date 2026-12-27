local servers = {
  html = {},
  awk_ls = {},
  bashls = {},
  ty = {},
  ruff = {},
  rust_analyzer = {
    settings = {
      ["rust-analyzer"] = {
        check = {
          command = "clippy",
          extraArgs = { "--", "-A", "clippy::all" },
        },
        procMacro = {
          attributes = { enable = true },
        },
      },
    },
  },
}

for name, opts in pairs(servers) do
  vim.lsp.config(name, opts)
  vim.lsp.enable(name)
end

-- Show diagnostics on lines below the code, only for the cursor line.
vim.diagnostic.config {
  virtual_text = false,
  virtual_lines = { current_line = true },
}

-- Show inferred types and parameter names inline
vim.lsp.inlay_hint.enable(true)
-- Hints requested while the server is still loading come back empty,
-- so ask again each time it finishes a loading step.
vim.api.nvim_create_autocmd("LspProgress", {
  pattern = "end",
  callback = function(args)
    for bufnr in pairs((vim.lsp.get_client_by_id(args.data.client_id) or {}).attached_buffers or {}) do
      if vim.lsp.inlay_hint.is_enabled { bufnr = bufnr } then
        vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
      end
    end
  end,
})
