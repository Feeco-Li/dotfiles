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
