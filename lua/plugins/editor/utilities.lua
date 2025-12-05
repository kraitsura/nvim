-- ╭─────────────────────────────────────────────────────────╮
-- │ Editor Utilities                                        │
-- │ Helpful utilities for general editing                  │
-- ╰─────────────────────────────────────────────────────────╯

return {
  -- Auto-detect indentation
  {
    "NMAC427/guess-indent.nvim",
    event = "BufReadPost",
    config = true,
  },

  -- Vim practice plugin
  { "ThePrimeagen/vim-be-good", cmd = "VimBeGood" },

  -- Tmux navigation integration
  {
    "christoomey/vim-tmux-navigator",
    cmd = {
      "TmuxNavigateLeft",
      "TmuxNavigateDown",
      "TmuxNavigateUp",
      "TmuxNavigateRight",
      "TmuxNavigatePrevious",
    },
    keys = {
      { "<c-h>", "<cmd><C-U>TmuxNavigateLeft<cr>" },
      { "<c-j>", "<cmd><C-U>TmuxNavigateDown<cr>" },
      { "<c-k>", "<cmd><C-U>TmuxNavigateUp<cr>" },
      { "<c-l>", "<cmd><C-U>TmuxNavigateRight<cr>" },
      { "<c-\\>", "<cmd><C-U>TmuxNavigatePrevious<cr>" },
    },
  },
}
