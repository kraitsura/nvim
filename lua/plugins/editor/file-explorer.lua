-- ╭─────────────────────────────────────────────────────────╮
-- │ File Explorer - Neo-tree                                │
-- │ Alternative file tree explorer (in addition to Oil)    │
-- ╰─────────────────────────────────────────────────────────╯

return {
  -- Neo-tree file explorer
  {
    'nvim-neo-tree/neo-tree.nvim',
    version = '*',
    dependencies = {
      'nvim-lua/plenary.nvim',
      'nvim-tree/nvim-web-devicons',
      'MunifTanjim/nui.nvim',
    },
    keys = {
      { '<leader>e', '<cmd>Neotree toggle<cr>', desc = 'NeoTree toggle' },
      { '\\', '<cmd>Neotree reveal<cr>', desc = 'NeoTree reveal' },
    },
    config = function()
      require('neo-tree').setup {
        filesystem = {
          hijack_netrw_behavior = 'open_default',
          follow_current_file = {
            enabled = true,
          },
        },
      }
    end,
  },
}
