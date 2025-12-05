-- ╭─────────────────────────────────────────────────────────╮
-- │ Treesitter Configuration Module                        │
-- │ Combines all treesitter-related configurations         │
-- ╰─────────────────────────────────────────────────────────╯

-- Filetypes to ignore (vimtex handles LaTeX)
local ignored_filetypes = { "latex", "tex", "plaintex", "context" }

local M = {
  -- Syntax highlighting and parsing
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    main = "nvim-treesitter.configs",
    opts = {
      ensure_installed = {
        "javascript",
        "typescript",
        "tsx",
        "python",
        "rust",
        "go",
        "cpp",
        "bash",
        "c",
        "diff",
        "html",
        "lua",
        "luadoc",
        "markdown",
        "markdown_inline",
        "query",
        "vim",
        "vimdoc",
        "yaml",
        "json",
        "toml",
        "css",
      },
      -- Disabled to prevent errors with parsers requiring tree-sitter CLI (like latex)
      auto_install = false,
      highlight = {
        enable = true,
        disable = ignored_filetypes,
        additional_vim_regex_highlighting = vim.list_extend({ "ruby" }, ignored_filetypes),
      },
      indent = { enable = true, disable = vim.list_extend({ "ruby" }, ignored_filetypes) },
    },
  },
}

-- Add treesitter context plugin
vim.list_extend(M, require("plugins.treesitter.context"))

return M
