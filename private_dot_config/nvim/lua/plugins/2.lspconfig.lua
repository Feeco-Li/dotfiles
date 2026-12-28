return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" },
  -- `config` (not `opts`) so this replaces NvChad's default LSP setup, which would
  -- turn inline diagnostic text back on over the settings in configs/lspconfig.lua
  config = function()
    require "configs.lspconfig"
  end,
}
