-- ╭─────────────────────────────────────────────────────────╮
-- │ Dashboard & Utilities                                   │
-- │ Snacks.nvim - Modern dashboard and quality of life     │
-- ╰─────────────────────────────────────────────────────────╯

return {
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      -- Performance optimization for large files
      bigfile = { enabled = true },
      -- Dashboard - enriched with useful components
      dashboard = {
        enabled = true,
        width = 60,
        pane_gap = 4,
        autokeys = "1234567890abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ",
        -- Don't enter insert mode on dashboard
        enter = false,
        sections = {
          -- ASCII Art Header (all Type color for consistency)
          { text = { { '   ⣴⣶⣤⡤⠦⣤⣀⣤⠆     ⣈⣭⣿⣶⣿⣦⣼⣆          ', hl = 'Type' } }, align = 'center', padding = 0 },
          { text = { { '    ⠉⠻⢿⣿⠿⣿⣿⣶⣦⠤⠄⡠⢾⣿⣿⡿⠋⠉⠉⠻⣿⣿⡛⣦       ', hl = 'Type' } }, align = 'center', padding = 0 },
          { text = { { '          ⠈⢿⣿⣟⠦ ⣾⣿⣿⣷    ⠻⠿⢿⣿⣧⣄     ', hl = 'Type' } }, align = 'center', padding = 0 },
          { text = { { '           ⣸⣿⣿⢧ ⢻⠻⣿⣿⣷⣄⣀⠄⠢⣀⡀⠈⠙⠿⠄    ', hl = 'Type' } }, align = 'center', padding = 0 },
          { text = { { '          ⢠⣿⣿⣿⠈    ⣻⣿⣿⣿⣿⣿⣿⣿⣛⣳⣤⣀⣀   ', hl = 'Type' } }, align = 'center', padding = 0 },
          { text = { { '   ⢠⣧⣶⣥⡤⢄ ⣸⣿⣿⠘  ⢀⣴⣿⣿⡿⠛⣿⣿⣧⠈⢿⠿⠟⠛⠻⠿⠄  ', hl = 'Type' } }, align = 'center', padding = 0 },
          { text = { { '  ⣰⣿⣿⠛⠻⣿⣿⡦⢹⣿⣷   ⢊⣿⣿⡏  ⢸⣿⣿⡇ ⢀⣠⣄⣾⠄   ', hl = 'Type' } }, align = 'center', padding = 0 },
          { text = { { ' ⣠⣿⠿⠛ ⢀⣿⣿⣷⠘⢿⣿⣦⡀ ⢸⢿⣿⣿⣄ ⣸⣿⣿⡇⣪⣿⡿⠿⣿⣷⡄  ', hl = 'Type' } }, align = 'center', padding = 0 },
          { text = { { ' ⠙⠃   ⣼⣿⡟  ⠈⠻⣿⣿⣦⣌⡇⠻⣿⣿⣷⣿⣿⣿ ⣿⣿⡇ ⠛⠻⢷⣄ ', hl = 'Type' } }, align = 'center', padding = 0 },
          { text = { { '      ⢻⣿⣿⣄   ⠈⠻⣿⣿⣿⣷⣿⣿⣿⣿⣿⡟ ⠫⢿⣿⡆     ', hl = 'Type' } }, align = 'center', padding = 0 },
          { text = { { '       ⠻⣿⣿⣿⣿⣶⣶⣾⣿⣿⣿⣿⣿⣿⣿⣿⡟⢀⣀⣤⣾⡿⠃     ', hl = 'Type' } }, align = 'center', padding = 1 },

          -- Left Pane: Keys
          { section = 'keys', gap = 1, padding = 1 },

          -- Right Pane: Recent Files (filtered to current project)
          {
            pane = 2,
            icon = ' ',
            title = 'Recent Files',
            section = 'recent_files',
            cwd = true,
            indent = 2,
            padding = 1,
            limit = 5,
          },

          -- Right Pane: Projects
          {
            pane = 2,
            icon = ' ',
            title = 'Projects',
            section = 'projects',
            indent = 2,
            padding = 1,
            limit = 5,
          },

          -- Right Pane: Git Status (only in git repos)
          {
            pane = 2,
            icon = ' ',
            title = 'Git Status',
            section = 'terminal',
            enabled = function()
              return vim.fn.isdirectory('.git') == 1
            end,
            cmd = 'git status --short --branch --renames',
            height = 5,
            padding = 1,
            ttl = 5 * 60,
            indent = 3,
          },

          -- Startup Stats
          { section = 'startup', padding = 1 },
        },
        preset = {
          -- NOTE: Press these keys directly on the dashboard (no leader key needed)
          -- For example, press 'f' to find files, 'q' to quit, etc.
          keys = {
            { icon = '󰍉 ', key = 'f', desc = 'Find File', action = ':Telescope find_files' },
            { icon = '󰈔 ', key = 'n', desc = 'New File', action = ':ene | startinsert' },
            { icon = '󰊄 ', key = 'g', desc = 'Find Text', action = ':Telescope live_grep' },
            { icon = '󰋚 ', key = 'r', desc = 'Recent Files', action = ':Telescope oldfiles' },
            { icon = '󰒓 ', key = 'c', desc = 'Config', action = ':e $MYVIMRC' },
            { icon = '󰒲 ', key = 'l', desc = 'Lazy', action = ':Lazy' },
            { icon = '󰅩 ', key = 'L', desc = 'LeetCode', action = ':Leet' },
            { icon = '󰗼 ', key = 'q', desc = 'Quit', action = ':qa' },
          },
        },
      },
      -- Better indent guides
      indent = {
        enabled = true,
        animate = {
          enabled = false, -- Disable animation for better performance
        },
      },
      -- Enhanced vim.ui.input
      input = { enabled = true },
      -- Better notifications (Noice automatically uses this as backend)
      notifier = {
        enabled = true,
        timeout = 3000,
      },
      -- Fast file operations
      quickfile = { enabled = true },
      -- Smooth scrolling
      scroll = {
        enabled = true,
        animate = {
          duration = { step = 15, total = 150 },
        },
      },
      -- Better status column
      statuscolumn = {
        enabled = true,
        left = { 'mark', 'sign' },
        right = { 'fold', 'git' },
        folds = {
          open = true,
          git_hl = true,
        },
        git = {
          patterns = { 'GitSign', 'MiniDiffSign' },
        },
      },
      -- Document highlights (like LSP highlight references)
      words = { enabled = true },
      -- Dim inactive windows
      dim = { enabled = false }, -- Can enable if you want inactive windows dimmed
    },
    keys = {
      {
        '<leader>D',
        function()
          require('snacks').dashboard()
        end,
        desc = 'Open Dashboard',
      },
      {
        '<leader>n',
        function()
          require('snacks').notifier.show_history()
        end,
        desc = 'Notification History',
      },
      {
        '<leader>un',
        function()
          require('snacks').notifier.hide()
        end,
        desc = 'Dismiss Notifications',
      },
    },
  },
}
