-- ╭─────────────────────────────────────────────────────────╮
-- │ Personal Neovim Configuration                           │
-- │ A clean, modular setup built from scratch               │
-- ╰─────────────────────────────────────────────────────────╯

-- Enable the Lua loader for better performance
vim.loader.enable()

-- Version compatibility check
if vim.fn.has("nvim-0.10.4") == 0 then
  vim.api.nvim_echo({
    { "⚠️  Warning: ", "WarningMsg" },
    { "This configuration is optimized for Neovim 0.10.4+\n", "Normal" },
    { "   You are running: ", "Normal" },
    { vim.version().major .. "." .. vim.version().minor .. "." .. vim.version().patch, "Title" },
    { "\n   Some plugins may not work correctly.\n", "Normal" },
    { "   Consider upgrading Neovim for the best experience.\n", "Comment" },
  }, true, {})
end

-- Set leader keys before loading plugins (MUST be set before lazy.nvim)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Disable some built-in plugins for better performance
local disabled_built_ins = {
  "netrw",
  "netrwPlugin",
  "netrwSettings",
  "netrwFileHandlers",
  "gzip",
  "zip",
  "zipPlugin",
  "tar",
  "tarPlugin",
  "getscript",
  "getscriptPlugin",
  "vimball",
  "vimballPlugin",
  "2html_plugin",
  "logipat",
  "rrhelper",
  "spellfile_plugin",
  "matchit",
}

for _, plugin in pairs(disabled_built_ins) do
  vim.g["loaded_" .. plugin] = 1
end

-- Bootstrap lazy.nvim plugin manager
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Load core configuration
require("config.options")
require("config.keymaps")
require("config.autocmds")

-- Load plugin modules explicitly using require()
-- This ensures all nested plugin files are properly loaded
local plugin_specs = {}
vim.list_extend(plugin_specs, require("plugins.ui"))
vim.list_extend(plugin_specs, require("plugins.lsp"))
vim.list_extend(plugin_specs, require("plugins.editor"))
vim.list_extend(plugin_specs, require("plugins.treesitter"))
vim.list_extend(plugin_specs, require("plugins.lang"))
vim.list_extend(plugin_specs, require("plugins.tools"))

-- Setup lazy.nvim with all plugin specs
require("lazy").setup(plugin_specs, {
  install = {
    colorscheme = { "tokyonight", "terafox", "cyberdream" },
  },
  checker = {
    enabled = true,
    notify = false,
  },
  performance = {
    rtp = {
      disabled_plugins = disabled_built_ins,
    },
  },
  ui = {
    border = "rounded",
    icons = vim.g.have_nerd_font and {} or {
      cmd = "⌘",
      config = "🛠",
      event = "📅",
      ft = "📂",
      init = "⚙",
      keys = "🗝",
      plugin = "🔌",
      runtime = "💻",
      require = "🌙",
      source = "📄",
      start = "🚀",
      task = "📌",
      lazy = "💤 ",
    },
  },
})

-- Set colorscheme
vim.cmd.colorscheme("terafox")

-- ━━━━━━━━━━━━━━━━━━━━ Additional Keybinds ━━━━━━━━━━━━━━━━━━━━

-- Theme switcher - cycle through available colorschemes
vim.keymap.set('n', '<leader>tt', function()
  local themes = { 'tokyonight-night', 'terafox', 'cyberdream', 'eldritch' }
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
end, { desc = 'Toggle Theme', noremap = true, silent = true })
