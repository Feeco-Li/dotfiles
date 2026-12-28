-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

-- All custom colors live in this file:
--   hl_override changes groups the theme already defines
--   hl_add      defines groups the theme does not have
-- Save this file inside Neovim to apply changes (it rebuilds the theme cache).

-- Used in both tables below: the theme file that defines this group is not always loaded
local inlay_hint = { fg = "#00ffff", bg = "#333333", bold = true }

M.base46 = {
  theme = "ayu_dark",
  transparency = true,
  hl_override = {
    CursorLine = { bg = "#4D4D4D" },
    CursorColumn = { bg = "#333333" },
    -- change comment color in neovim globally
    Comment = { fg = "#ff3333" },
    -- Changes color of comments when Treesitter is active, only in this approach, .tsx file comments color will take effect as well, otherwise, .tsx file comment stay the black instead of the custom color
    ["@comment"] = { fg = "#ff3333" },
    Search = { bg = "#ffff00" },
    TbBufOn = { fg = "#ffff00" },
    TbBufOff = { fg = "#ffffff" },
    LspInlayHint = inlay_hint,
  },
  hl_add = {
    LspInlayHint = inlay_hint,
    -- Diagnostic underlines: double underline for better visibility
    DiagnosticUnderlineError = { underdouble = true, sp = "#f44747" },
    DiagnosticUnderlineWarn = { underdouble = true, sp = "#ff8800" },
    DiagnosticUnderlineInfo = { underdouble = true, sp = "#4fc1ff" },
    DiagnosticUnderlineHint = { underdouble = true, sp = "#10b981" },
    -- Markdown headings (used in plugins/8.render-markdown.lua)
    FeecoH1Bg = { fg = "#ff5555", bg = "#2d1f1f", bold = true },
    FeecoH2Bg = { fg = "#ff9944", bg = "#2d261f", bold = true },
    FeecoH3Bg = { fg = "#ffff00", bg = "#2d2d1f", bold = true },
    FeecoH4Bg = { fg = "#50fa7b", bg = "#1f2d1f", bold = true },
    FeecoH5Bg = { fg = "#8be9fd", bg = "#1f2a2d", bold = true },
    FeecoH6Bg = { fg = "#bd93f9", bg = "#251f2d", bold = true },
    FeecoH1Fg = { fg = "#ff5555", bold = true },
    FeecoH2Fg = { fg = "#ff9944", bold = true },
    FeecoH3Fg = { fg = "#ffff00", bold = true },
    FeecoH4Fg = { fg = "#50fa7b", bold = true },
    FeecoH5Fg = { fg = "#8be9fd", bold = true },
    FeecoH6Fg = { fg = "#bd93f9", bold = true },
  },
}

M.term = {
  sizes = { sp = 0.5 },
}

M.ui = {
  theme = "ayu_dark",
  statusline = {
    theme = "default",
    order = { "f", "%=", "pct", "git", "lsp_msg", "lsp", "cwd" },
    modules = { f = "%F ", pct = "%l/%L " },
  },
}

-- Load the custom feeco commands
require("feeco_custom_commands.git_reset").setup()

return M
