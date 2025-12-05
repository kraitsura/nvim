-- ╭─────────────────────────────────────────────────────────╮
-- │ Keymaps Configuration                                   │
-- │ Matching main config keybindings                        │
-- ╰─────────────────────────────────────────────────────────╯

-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Diagnostic keymaps
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

-- Prime keymaps
vim.keymap.set('n', '<leader>pv', vim.cmd.Ex, { desc = 'Exit Stuff' })

vim.keymap.set('n', '<C-d>', '<C-d>zz', { noremap = true, silent = true })
vim.keymap.set('n', '<C-u>', '<C-u>zz', { noremap = true, silent = true })

vim.keymap.set('n', 'n', 'nzzzv', { noremap = true, silent = true })
vim.keymap.set('n', 'N', 'Nzzzv', { noremap = true, silent = true })

vim.keymap.set('x', '<leader>p', '"_dp', { noremap = true, silent = true })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- Enhanced navigation and editing keymaps
vim.keymap.set('n', '<S-l>', ':bnext<CR>', { desc = 'Next buffer' })
vim.keymap.set('n', '<S-h>', ':bprevious<CR>', { desc = 'Previous buffer' })

-- Delete buffer
vim.keymap.set('n', '<leader>bd', ':bdelete<CR>', { desc = 'Delete buffer' })

vim.keymap.set('n', '<leader>ba', ':%bd|e#|bd#<CR>', { desc = 'Delete all buffers except current' })

-- Better indenting
vim.keymap.set('v', '<', '<gv', { desc = 'Indent left' })
vim.keymap.set('v', '>', '>gv', { desc = 'Indent right' })

-- Move text up and down
vim.keymap.set('x', 'J', ":move '>+1<CR>gv-gv", { desc = 'Move selection down' })
vim.keymap.set('x', 'K', ":move '<-2<CR>gv-gv", { desc = 'Move selection up' })
vim.keymap.set('x', '<A-j>', ":move '>+1<CR>gv-gv", { desc = 'Move selection down' })
vim.keymap.set('x', '<A-k>', ":move '<-2<CR>gv-gv", { desc = 'Move selection up' })

-- Better search
vim.keymap.set('n', '*', '*zzzv', { desc = 'Search forward and center' })
vim.keymap.set('n', '#', '#zzzv', { desc = 'Search backward and center' })

-- Quick save and quit
vim.keymap.set('n', '<C-s>', ':w<CR>', { desc = 'Save file' })
vim.keymap.set('i', '<C-s>', '<ESC>:w<CR>a', { desc = 'Save file in insert mode' })
vim.keymap.set('n', '<leader>Q', ':qa!<CR>', { desc = 'Force quit all' })
vim.keymap.set('n', '<leader>qq', ':q<CR>', { desc = 'Quit buffer' })

-- Better window resizing
vim.keymap.set('n', '<C-Up>', ':resize -2<CR>', { desc = 'Resize window up' })
vim.keymap.set('n', '<C-Down>', ':resize +2<CR>', { desc = 'Resize window down' })
vim.keymap.set('n', '<C-Left>', ':vertical resize -2<CR>', { desc = 'Resize window left' })
vim.keymap.set('n', '<C-Right>', ':vertical resize +2<CR>', { desc = 'Resize window right' })

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- Theme switcher - cycle through available colorschemes
vim.keymap.set('n', '<leader>tt', function()
  local themes = { 'tokyonight-night', 'terafox', 'cyberdream' }
  local current = vim.g.colors_name
  local next_idx = 1
  for i, theme in ipairs(themes) do
    if theme == current then
      next_idx = (i % #themes) + 1
      break
    end
  end
  vim.cmd('colorscheme ' .. themes[next_idx])
  print('Switched to: ' .. themes[next_idx])
end, { desc = 'Toggle Theme' })