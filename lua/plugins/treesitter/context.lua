-- ╭─────────────────────────────────────────────────────────╮
-- │ Treesitter Context                                      │
-- │ Show code context in sticky header                     │
-- ╰─────────────────────────────────────────────────────────╯

return {
  {
    "nvim-treesitter/nvim-treesitter-context",
    event = "BufReadPost",
    enabled = true,
    opts = {
      enable = true,
      max_lines = 3,
      min_window_height = 0,
      line_numbers = true,
      multiline_threshold = 20,
      trim_scope = "outer",
      mode = "cursor",
      separator = nil,
      zindex = 20,
    },
  },
}
