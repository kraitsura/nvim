-- ╭─────────────────────────────────────────────────────────╮
-- │ Options Configuration                                   │
-- │ Core Neovim settings and preferences                    │
-- ╰─────────────────────────────────────────────────────────╯

local opt = vim.opt
local g = vim.g

-- ━━━━━━━━━━━━━━━━━━━━ General Settings ━━━━━━━━━━━━━━━━━━━━

g.have_nerd_font = true -- Enable if you have a Nerd Font installed

-- ━━━━━━━━━━━━━━━━━━━━ UI & Display ━━━━━━━━━━━━━━━━━━━━━━━

opt.number = true             -- Show line numbers
opt.relativenumber = true      -- Show relative line numbers
opt.signcolumn = "yes"         -- Always show sign column
opt.cursorline = true          -- Highlight current line
opt.colorcolumn = "100"        -- Show column guide at 100 characters
opt.scrolloff = 10             -- Lines to keep above/below cursor
opt.sidescrolloff = 8          -- Columns to keep left/right of cursor
opt.pumheight = 12             -- Maximum items in popup menu
opt.cmdheight = 1              -- Command line height
opt.showmode = false           -- Don't show mode (shown in statusline)
opt.ruler = false              -- Don't show ruler (shown in statusline)
opt.wrap = false               -- Don't wrap lines
opt.linebreak = true           -- Break lines at word boundaries when wrap is on
opt.termguicolors = true       -- True color support
opt.guifont = "JetBrainsMono Nerd Font:h14" -- GUI font

-- ━━━━━━━━━━━━━━━━━━━━ Indentation ━━━━━━━━━━━━━━━━━━━━━━━━

opt.expandtab = true           -- Use spaces instead of tabs
opt.shiftwidth = 2             -- Size of an indent
opt.tabstop = 2                -- Number of spaces tabs count for
opt.softtabstop = 2            -- Number of spaces tabs count for in insert mode
opt.smartindent = true         -- Smart autoindenting
opt.shiftround = true          -- Round indent to multiple of shiftwidth

-- ━━━━━━━━━━━━━━━━━━━━ Search ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

opt.ignorecase = true          -- Ignore case when searching
opt.smartcase = true           -- Override ignorecase if search has capitals
opt.hlsearch = true            -- Highlight search results
opt.incsearch = true           -- Show search matches as you type
opt.inccommand = "split"       -- Preview substitutions live

-- ━━━━━━━━━━━━━━━━━━━━ Files & Buffers ━━━━━━━━━━━━━━━━━━━━

opt.hidden = true              -- Allow hidden buffers
opt.backup = false             -- Don't create backup files
opt.writebackup = false        -- Don't create backup before overwriting
opt.swapfile = false           -- Don't create swap files
opt.undofile = true            -- Persistent undo
opt.undodir = vim.fn.expand("~/.local/share/nvim/undo//")
opt.autoread = true            -- Auto-reload files changed outside Neovim
opt.fileencoding = "utf-8"     -- File encoding

-- ━━━━━━━━━━━━━━━━━━━━ Completion ━━━━━━━━━━━━━━━━━━━━━━━━━

opt.completeopt = "menu,menuone,noselect"
opt.wildmode = "longest:full,full"  -- Command line completion
opt.wildoptions = "pum"             -- Popup menu for command line completion

-- ━━━━━━━━━━━━━━━━━━━━ Window & Splits ━━━━━━━━━━━━━━━━━━━━

opt.splitbelow = true          -- Horizontal splits go below
opt.splitright = true          -- Vertical splits go right
opt.splitkeep = "screen"       -- Keep text on screen the same when splitting
opt.laststatus = 3             -- Global statusline
opt.winminwidth = 5            -- Minimum window width

-- ━━━━━━━━━━━━━━━━━━━━ Timing ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

opt.updatetime = 200           -- Faster completion
opt.timeout = true
opt.timeoutlen = 300           -- Time to wait for mapped sequence
opt.ttimeoutlen = 10           -- Time to wait for key code sequence

-- ━━━━━━━━━━━━━━━━━━━━ Mouse & Clipboard ━━━━━━━━━━━━━━━━━━━

opt.mouse = "a"                -- Enable mouse support
opt.clipboard = "unnamedplus"  -- Use system clipboard
opt.mousemodel = "popup"       -- Right-click pops up context menu

-- ━━━━━━━━━━━━━━━━━━━━ List Characters ━━━━━━━━━━━━━━━━━━━━

opt.list = true
opt.listchars = {
  tab = "→ ",
  trail = "·",
  extends = "»",
  precedes = "«",
  nbsp = "␣",
}
opt.fillchars = {
  fold = " ",
  foldopen = "▾",
  foldclose = "▸",
  foldsep = " ",
  diff = "╱",
  eob = " ",
}

-- ━━━━━━━━━━━━━━━━━━━━ Folding ━━━━━━━━━━━━━━━━━━━━━━━━━━━━

opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldtext = ""
opt.foldlevel = 99
opt.foldlevelstart = 99
opt.foldnestmax = 4
opt.foldenable = true

-- ━━━━━━━━━━━━━━━━━━━━ Sessions ━━━━━━━━━━━━━━━━━━━━━━━━━━━

opt.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"

-- ━━━━━━━━━━━━━━━━━━━━ Miscellaneous ━━━━━━━━━━━━━━━━━━━━━━

opt.shortmess:append("WIcC")  -- Reduce command line messages
opt.iskeyword:append("-")     -- Treat dash separated words as word
opt.formatoptions:remove("cro") -- Don't auto comment new lines
opt.whichwrap:append("<,>,[,],h,l") -- Allow cursor to move to next line

-- Better diff algorithm
opt.diffopt:append("algorithm:histogram")
opt.diffopt:append("indent-heuristic")

-- Spell checking
opt.spell = false
opt.spelllang = { "en_us" }

-- Enhanced grep with ripgrep
if vim.fn.executable("rg") == 1 then
  opt.grepprg = "rg --vimgrep --smart-case --follow"
end

-- ━━━━━━━━━━━━━━━━━━━━ Performance ━━━━━━━━━━━━━━━━━━━━━━━━

opt.lazyredraw = false         -- Don't redraw while executing macros
opt.redrawtime = 1500          -- Time in ms for redrawing

-- ━━━━━━━━━━━━━━━━━━━━ Diagnostics ━━━━━━━━━━━━━━━━━━━━━━━━

vim.diagnostic.config({
  virtual_text = {
    prefix = "●",
    spacing = 4,
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = " ",
      [vim.diagnostic.severity.WARN] = " ",
      [vim.diagnostic.severity.HINT] = "󰠠 ",
      [vim.diagnostic.severity.INFO] = " ",
    },
  },
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  float = {
    focusable = false,
    style = "minimal",
    border = "rounded",
    source = "always",
    header = "",
    prefix = "",
  },
})

-- ━━━━━━━━━━━━━━━━━━━━ Providers ━━━━━━━━━━━━━━━━━━━━━━━━━━

-- Disable providers we don't use
g.loaded_perl_provider = 0
g.loaded_ruby_provider = 0
g.loaded_node_provider = 0

-- Python provider
g.python3_host_prog = vim.fn.exepath("python3")