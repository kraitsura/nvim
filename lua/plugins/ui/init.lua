-- ╭─────────────────────────────────────────────────────────╮
-- │ UI Plugins Configuration Module                        │
-- │ Combines all UI-related plugin configurations          │
-- ╰─────────────────────────────────────────────────────────╯

local M = {
  -- ━━━━━━━━━━━━━━━━━━━━ Colorschemes ━━━━━━━━━━━━━━━━━━━━━━

  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      style = "night",
      transparent = false,
      terminal_colors = true,
      styles = {
        comments = { italic = false }, -- Disable italics to match main config
        keywords = { italic = true },
        functions = {},
        variables = {},
        sidebars = "dark",
        floats = "dark",
      },
      sidebars = { "qf", "help", "terminal", "packer" },
      day_brightness = 0.3,
      hide_inactive_statusline = false,
      dim_inactive = false,
      lualine_bold = false,
    },
  },

  {
    "EdenEast/nightfox.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require('nightfox').setup {
        options = {
          transparent = false,
          styles = {
            comments = 'italic',
            keywords = 'bold',
            types = 'italic,bold',
          },
        },
        palettes = {
          terafox = {
            -- Override orange to warm burnt tone
            orange = "#e06c00",
            -- Enhance green for accents
            green = "#5faf5f",
            -- Selection colors with forest green
            sel0 = "#2d5a3d",
            sel1 = "#3d6b4f",
          },
        },
        specs = {
          terafox = {
            diag = {
              warn = "orange",
            },
            git = {
              changed = "orange",
            },
          },
        },
        groups = {
          terafox = {
            -- Search highlights with warm orange
            Search = { bg = "#e06c00", fg = "#000000" },
            IncSearch = { bg = "#ff8c00", fg = "#000000", style = "bold" },
            CurSearch = { bg = "#ffaa00", fg = "#000000", style = "bold" },

            -- Cursor line number with orange accent
            CursorLineNr = { fg = "#e06c00", style = "bold" },

            -- Visual selection with forest green
            Visual = { bg = "#2d5a3d" },
            VisualNOS = { bg = "#2d5a3d" },

            -- Float windows
            FloatBorder = { fg = "#5faf5f" },
            FloatTitle = { fg = "#e06c00", style = "bold" },

            -- Pmenu (completion menu)
            PmenuSel = { bg = "#3d6b4f", fg = "#ffffff", style = "bold" },
            PmenuThumb = { bg = "#e06c00" },

            -- Telescope highlights
            TelescopeSelection = { bg = "#2d5a3d", fg = "#ffffff" },
            TelescopeSelectionCaret = { fg = "#e06c00", bg = "#2d5a3d" },
            TelescopeMatching = { fg = "#e06c00", style = "bold" },
            TelescopeBorder = { fg = "#5faf5f" },
            TelescopePromptBorder = { fg = "#e06c00" },
            TelescopePromptTitle = { fg = "#e06c00", style = "bold" },
            TelescopeResultsTitle = { fg = "#5faf5f" },
            TelescopePreviewTitle = { fg = "#5faf5f" },
            TelescopePromptPrefix = { fg = "#e06c00" },

            -- Notification styling (Snacks.nvim/Noice)
            NoiceCmdlinePopupBorder = { fg = "#e06c00" },
            NoiceCmdlineIcon = { fg = "#e06c00" },
            NotifyINFOBorder = { fg = "#5faf5f" },
            NotifyWARNBorder = { fg = "#e06c00" },
            NotifyINFOTitle = { fg = "#5faf5f" },
            NotifyWARNTitle = { fg = "#e06c00" },

            -- Git signs with orange for changes
            GitSignsChange = { fg = "#e06c00" },
            GitSignsChangeNr = { fg = "#e06c00" },

            -- Indent guides (Snacks.nvim)
            SnacksIndent = { fg = "#2d3d35" },
            SnacksIndentScope = { fg = "#5faf5f" },

            -- Which-key
            WhichKeyBorder = { fg = "#5faf5f" },
            WhichKey = { fg = "#e06c00" },
            WhichKeyGroup = { fg = "#5faf5f" },

            -- Dashboard (Snacks)
            SnacksDashboardHeader = { fg = "#5faf5f" },
            SnacksDashboardIcon = { fg = "#e06c00" },
            SnacksDashboardKey = { fg = "#e06c00", style = "bold" },
            SnacksDashboardDesc = { fg = "#a0c0a0" },
            SnacksDashboardFooter = { fg = "#5faf5f" },

            -- Bufferline
            BufferLineIndicatorSelected = { fg = "#e06c00" },
            BufferLineModified = { fg = "#e06c00" },
            BufferLineModifiedSelected = { fg = "#e06c00" },

            -- Neo-tree
            NeoTreeCursorLine = { bg = "#2d5a3d" },
            NeoTreeDirectoryIcon = { fg = "#e06c00" },
            NeoTreeRootName = { fg = "#5faf5f", style = "bold" },
            NeoTreeGitModified = { fg = "#e06c00" },

            -- Flash.nvim
            FlashLabel = { bg = "#e06c00", fg = "#000000", style = "bold" },
            FlashMatch = { fg = "#5faf5f" },
            FlashCurrent = { bg = "#3d6b4f" },
          },
        },
      }
    end,
  },

  {
    "scottmckendry/cyberdream.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      transparent = true, -- Enable transparent background to match terafox
      italic_comments = true,
      hide_fillchars = false,
      borderless_telescope = true,
    },
  },

  {
    "eldritch-theme/eldritch.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      transparent = false,
      terminal_colors = true,
      styles = {
        comments = { italic = true },
        keywords = { italic = true },
      },
    },
  },

  -- ━━━━━━━━━━━━━━━━━━━━ Status Line ━━━━━━━━━━━━━━━━━━━━━━━
  -- Using lualine to match main config

  {
    "nvim-lualine/lualine.nvim",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    event = { "BufEnter" },
    config = function()
      -- ═══════════════════════════════════════════════════════════
      -- Refined Synthwave Color Palette
      -- ═══════════════════════════════════════════════════════════
      local colors = {
        -- Base backgrounds - gradient for visual hierarchy
        bg = '#0a0a12',
        bg_dark = '#050508',
        bg_mid = '#12121f',
        bg_light = '#1a1a2e',
        -- Foreground
        fg = '#e0e0ff',
        fg_dim = '#8888aa',
        -- Mode colors - Harmonized neon
        normal = '#00d9ff',     -- Cyan neon
        insert = '#ff0000',     -- Neon red
        visual = '#bf00ff',     -- Electric purple
        replace = '#ff6600',    -- Neon orange
        command = '#ffcc00',    -- Gold/amber
        -- Git colors
        git_fg = '#00ffaa',
        git_bg = '#0d1a15',
        diff_bg = '#0f1a1a',
        -- Diagnostic colors
        error_fg = '#ff3366',
        warn_fg = '#ffaa00',
        diag_bg = '#120a10',
        -- Component backgrounds
        file_bg = '#151520',
        time_bg = '#1a1a28',
        -- Recording
        recording = '#ff0033',
        recording_bg = '#1a0008',
      }

      -- ═══════════════════════════════════════════════════════════
      -- Hieroglyphic Mode Icons
      -- ═══════════════════════════════════════════════════════════
      local mode_icons = {
        n = '󰚌',     -- Eye of Horus (observing)
        i = '󱓻',     -- Feather (ancient scribe)
        v = '󱢴',     -- Third eye (mystical sight)
        V = '󱢴',
        [''] = '󱢴',
        c = '󱐋',     -- Lightning bolt (divine power)
        s = '󱢴',     -- Third eye
        S = '󱢴',
        [''] = '󱢴',
        R = '󰛔',     -- Ouroboros swap (transformation)
        r = '󰛔',
        ['!'] = '󱐋',
        t = '󰆍',     -- Portal (terminal)
      }

      -- ═══════════════════════════════════════════════════════════
      -- Mode-aware color function
      -- ═══════════════════════════════════════════════════════════
      local function mode_color()
        local mode_map = {
          n = colors.normal,
          i = colors.insert,
          v = colors.visual,
          V = colors.visual,
          ['\22'] = colors.visual,
          c = colors.command,
          s = colors.visual,
          S = colors.visual,
          ['\19'] = colors.visual,
          R = colors.replace,
          r = colors.replace,
          ['!'] = colors.command,
          t = colors.insert,
        }
        return mode_map[vim.fn.mode()] or colors.normal
      end

      -- ═══════════════════════════════════════════════════════════
      -- Angular Powerline Style
      -- ═══════════════════════════════════════════════════════════

      require('lualine').setup {
        options = {
          icons_enabled = true,
          theme = 'auto',
          component_separators = '',
          section_separators = { left = '', right = '' },
          disabled_filetypes = {
            statusline = {},
            winbar = {},
          },
          ignore_focus = {},
          always_divide_middle = true,
          globalstatus = true,
          refresh = {
            statusline = 100,
            tabline = 1000,
            winbar = 1000,
          },
        },
        sections = {
          lualine_a = {
            {
              'mode',
              fmt = function(str)
                local m = vim.fn.mode()
                local icon = mode_icons[m] or '󰚌'
                return ' ' .. icon .. ' ' .. str:sub(1, 1) .. ' '
              end,
              color = function()
                return { fg = colors.bg_dark, bg = mode_color(), gui = 'bold' }
              end,
              separator = { right = '' },
              padding = 0,
            },
          },

          lualine_b = {
            {
              'branch',
              icon = '󰊢',
              color = { fg = colors.git_fg, bg = colors.git_bg, gui = 'bold' },
              separator = { right = '' },
              padding = 1,
            },
            {
              'diff',
              symbols = { added = '󰐖 ', modified = '󰦒 ', removed = '󰍵 ' },
              source = function()
                local gitsigns = vim.b.gitsigns_status_dict
                if gitsigns then
                  return {
                    added = gitsigns.added,
                    modified = gitsigns.changed,
                    removed = gitsigns.removed,
                  }
                end
              end,
              diff_color = {
                added = { fg = '#00ffaa', bg = colors.diff_bg },
                modified = { fg = colors.command, bg = colors.diff_bg },
                removed = { fg = colors.error_fg, bg = colors.diff_bg },
              },
              color = { bg = colors.diff_bg },
              separator = { right = '' },
              padding = 1,
            },
          },

          lualine_c = {
            {
              'filename',
              path = 1,
              symbols = {
                modified = ' 󱙃',
                readonly = ' 󰌾',
                unnamed = '󰡯 [No Name]',
              },
              color = { fg = colors.fg, bg = colors.bg },
              padding = { left = 2, right = 1 },
            },
            -- Macro recording indicator
            {
              function()
                local reg = vim.fn.reg_recording()
                if reg ~= '' then
                  return '󰑋 REC @' .. reg
                end
                return ''
              end,
              color = { fg = colors.recording, bg = colors.recording_bg, gui = 'bold' },
              padding = { left = 1, right = 1 },
              cond = function()
                return vim.fn.reg_recording() ~= ''
              end,
            },
          },

          lualine_x = {
            {
              'diagnostics',
              sources = { 'nvim_diagnostic' },
              sections = { 'error', 'warn', 'info' },
              symbols = { error = '󰅚 ', warn = '󰀦 ', info = '󰋼 ' },
              diagnostics_color = {
                error = { fg = colors.error_fg, bg = colors.diag_bg },
                warn = { fg = colors.warn_fg, bg = colors.diag_bg },
                info = { fg = colors.normal, bg = colors.diag_bg },
              },
              color = { bg = colors.diag_bg },
              separator = { left = '' },
              padding = 1,
            },
          },

          lualine_y = {
            {
              'filetype',
              colored = true,
              icon_only = false,
              color = { fg = colors.fg, bg = colors.file_bg },
              separator = { left = '' },
              padding = 1,
            },
            {
              function()
                return '󱑎 ' .. os.date '%H:%M'
              end,
              color = { fg = colors.fg, bg = colors.time_bg },
              separator = { left = '' },
              padding = 1,
            },
          },

          lualine_z = {
            {
              function()
                return '󰍒 %l:%c'
              end,
              color = function()
                return { fg = colors.bg_dark, bg = mode_color(), gui = 'bold' }
              end,
              separator = { left = '' },
              padding = { left = 1, right = 0 },
            },
            {
              function()
                local cur = vim.fn.line('.')
                local total = vim.fn.line('$')
                return '󰞏 ' .. math.floor(cur / total * 100) .. '%%'
              end,
              color = function()
                return { fg = colors.bg_dark, bg = mode_color(), gui = 'bold' }
              end,
              padding = { left = 1, right = 1 },
            },
          },
        },

        inactive_sections = {
          lualine_a = {},
          lualine_b = {},
          lualine_c = {
            {
              'filename',
              path = 1,
              color = { fg = colors.fg_dim, bg = colors.bg },
            },
          },
          lualine_x = { 'location' },
          lualine_y = {},
          lualine_z = {},
        },

        tabline = {},
        winbar = {},
        inactive_winbar = {},
        extensions = { 'neo-tree', 'lazy', 'quickfix', 'fugitive' },
      }
    end,
  },

  -- ━━━━━━━━━━━━━━━━━━━━ Buffer Line ━━━━━━━━━━━━━━━━━━━━━━━
  -- Modern buffer tabs with LSP diagnostics integration

  {
    'akinsho/bufferline.nvim',
    version = '*',
    dependencies = 'nvim-tree/nvim-web-devicons',
    event = 'VeryLazy',
    config = function()
      local bufferline = require('bufferline')

      bufferline.setup {
        options = {
          -- Sleek & Elegant Style
          style_preset = bufferline.style_preset.minimal,

          mode = 'buffers',
          themable = true,
          numbers = 'none',

          -- Commands
          close_command = 'bdelete! %d',
          right_mouse_command = 'bdelete! %d',
          left_mouse_command = 'buffer %d',
          middle_mouse_command = nil,

          -- Indicator: Subtle underline for active buffer
          indicator = {
            style = 'underline',
          },

          -- Icons: Minimal & Clean
          buffer_close_icon = '',
          modified_icon = '●',
          close_icon = '',
          left_trunc_marker = '',
          right_trunc_marker = '',

          -- Sizing
          max_name_length = 18,
          max_prefix_length = 15,
          truncate_names = true,
          tab_size = 18,

          -- LSP Diagnostics Integration
          diagnostics = 'nvim_lsp',
          diagnostics_update_in_insert = false,
          diagnostics_indicator = function(count, level, diagnostics_dict, context)
            local icon = level:match 'error' and ' ' or ' '
            return ' ' .. icon .. count
          end,

          -- Offsets for File Explorers
          offsets = {
            {
              filetype = 'neo-tree',
              text = 'File Explorer',
              text_align = 'left',
              separator = true,
            },
            {
              filetype = 'NvimTree',
              text = 'File Explorer',
              text_align = 'left',
              separator = true,
            },
          },

          -- Visual Elements
          color_icons = true,
          show_buffer_icons = true,
          show_buffer_close_icons = false,  -- Clean: Only on hover
          show_close_icon = false,
          show_tab_indicators = false,      -- Minimal: No extra indicators
          show_duplicate_prefix = true,
          persist_buffer_sort = true,
          separator_style = 'thin',         -- Elegant thin separators
          enforce_regular_tabs = false,
          always_show_bufferline = true,

          -- Hover Behavior: Close button appears on hover
          hover = {
            enabled = true,
            delay = 200,
            reveal = { 'close' },
          },

          sort_by = 'insert_after_current',
        },
      }

      -- Keybindings (Mac-friendly, no Alt keys needed!)

      -- Buffer picker - most useful feature!
      vim.keymap.set('n', '<leader>bb', '<Cmd>BufferLinePick<CR>', { desc = 'Pick buffer', noremap = true, silent = true })

      -- Buffer navigation (you already have <S-h>/<S-l> in your config, these are alternatives)
      vim.keymap.set('n', '<leader>bn', '<Cmd>BufferLineCycleNext<CR>', { desc = 'Next buffer', noremap = true, silent = true })
      vim.keymap.set('n', '<leader>bN', '<Cmd>BufferLineCyclePrev<CR>', { desc = 'Previous buffer', noremap = true, silent = true })

      -- Buffer management
      vim.keymap.set('n', '<leader>bc', '<Cmd>BufferLinePickClose<CR>', { desc = 'Pick & close buffer', noremap = true, silent = true })
      vim.keymap.set('n', '<leader>bp', '<Cmd>BufferLineTogglePin<CR>', { desc = 'Toggle pin buffer', noremap = true, silent = true })
      vim.keymap.set('n', '<leader>bP', '<Cmd>BufferLineGroupClose ungrouped<CR>', { desc = 'Delete non-pinned buffers', noremap = true, silent = true })
      vim.keymap.set('n', '<leader>bo', '<Cmd>BufferLineCloseOthers<CR>', { desc = 'Delete other buffers', noremap = true, silent = true })
      vim.keymap.set('n', '<leader>br', '<Cmd>BufferLineCloseRight<CR>', { desc = 'Delete buffers to the right', noremap = true, silent = true })
      vim.keymap.set('n', '<leader>bl', '<Cmd>BufferLineCloseLeft<CR>', { desc = 'Delete buffers to the left', noremap = true, silent = true })
    end,
  },

  -- ━━━━━━━━━━━━━━━━━━━━ Which Key ━━━━━━━━━━━━━━━━━━━━━━━━━

  {
    "folke/which-key.nvim",
    event = "VimEnter",
    opts = {
      preset = "modern",
      delay = 200,
      icons = {
        mappings = vim.g.have_nerd_font,
        keys = vim.g.have_nerd_font and {} or {
          Up = '<Up> ',
          Down = '<Down> ',
          Left = '<Left> ',
          Right = '<Right> ',
          C = '<C-…> ',
          M = '<M-…> ',
          D = '<D-…> ',
          S = '<S-…> ',
          CR = '<CR> ',
          Esc = '<Esc> ',
          ScrollWheelDown = '<ScrollWheelDown> ',
          ScrollWheelUp = '<ScrollWheelUp> ',
          NL = '<NL> ',
          BS = '<BS> ',
          Space = '<Space> ',
          Tab = '<Tab> ',
          F1 = '<F1>',
          F2 = '<F2>',
          F3 = '<F3>',
          F4 = '<F4>',
          F5 = '<F5>',
          F6 = '<F6>',
          F7 = '<F7>',
          F8 = '<F8>',
          F9 = '<F9>',
          F10 = '<F10>',
          F11 = '<F11>',
          F12 = '<F12>',
        },
      },
      spec = {
        { '<leader>s', group = '[S]earch' },
        { '<leader>t', group = '[T]oggle/[T]erminal' },
        { '<leader>l', group = '[L]SP' },
        { '<leader>g', group = '[G]it' },
        { '<leader>h', group = 'Git [H]unk', mode = { 'n', 'v' } },
        { '<leader>b', group = '[B]uffer' },
      },
    },
  },

  -- ━━━━━━━━━━━━━━━━━━━━ Notifications ━━━━━━━━━━━━━━━━━━━━━
  -- NOTE: Using Snacks.nvim notifier instead (configured in dashboard.lua)
  -- Noice automatically detects and uses Snacks as the backend

  -- ━━━━━━━━━━━━━━━━━━━━ Additional UI Plugins from Main Config ━━━━━━━━━━━━━━━━━━

  -- Mini.nvim components (from main config)
  {
    'echasnovski/mini.nvim',
    config = function()
      -- Better Around/Inside textobjects
      require('mini.ai').setup { n_lines = 500 }

      -- Add/delete/replace surroundings (brackets, quotes, etc.)
      require('mini.surround').setup()

      -- Note: Statusline is handled by lualine, not mini.statusline
    end,
  },

}

-- Add other UI-related plugins
vim.list_extend(M, require("plugins.ui.dashboard"))
vim.list_extend(M, require("plugins.ui.noice"))
vim.list_extend(M, require("plugins.ui.cursor"))

return M
