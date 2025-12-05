-- ╭─────────────────────────────────────────────────────────╮
-- │ Autocommands Configuration                              │
-- │ Event-driven automatic behaviors                        │
-- ╰─────────────────────────────────────────────────────────╯

local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

-- ━━━━━━━━━━━━━━━━━━━━ Highlight on Yank ━━━━━━━━━━━━━━━━━━

autocmd("TextYankPost", {
  group = augroup("highlight_yank", { clear = true }),
  desc = "Highlight yanked text",
  callback = function()
    vim.highlight.on_yank({
      higroup = "Visual",
      timeout = 200,
      on_visual = false,
    })
  end,
})

-- ━━━━━━━━━━━━━━━━━━━━ Window Management ━━━━━━━━━━━━━━━━━━

-- Auto-resize splits when window is resized
autocmd("VimResized", {
  group = augroup("resize_splits", { clear = true }),
  desc = "Resize splits when window is resized",
  callback = function()
    local current_tab = vim.fn.tabpagenr()
    vim.cmd("tabdo wincmd =")
    vim.cmd("tabnext " .. current_tab)
  end,
})

-- ━━━━━━━━━━━━━━━━━━━━ Cursor Position ━━━━━━━━━━━━━━━━━━━━

-- Restore cursor position when opening files
autocmd("BufReadPost", {
  group = augroup("restore_cursor", { clear = true }),
  desc = "Restore cursor to last position when reopening file",
  callback = function(args)
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    local lcount = vim.api.nvim_buf_line_count(args.buf)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- ━━━━━━━━━━━━━━━━━━━━ File Handling ━━━━━━━━━━━━━━━━━━━━━━

-- Remove trailing whitespace on save
autocmd("BufWritePre", {
  group = augroup("trim_whitespace", { clear = true }),
  desc = "Remove trailing whitespace on save",
  pattern = "*",
  callback = function()
    local save_cursor = vim.fn.getpos(".")
    vim.cmd([[%s/\s\+$//e]])
    vim.fn.setpos(".", save_cursor)
  end,
})

-- Create parent directories when saving a file
autocmd("BufWritePre", {
  group = augroup("auto_create_dir", { clear = true }),
  desc = "Create parent directories if they don't exist",
  callback = function(event)
    if event.match:match("^%w%w+://") then
      return
    end
    local file = vim.loop.fs_realpath(event.match) or event.match
    vim.fn.mkdir(vim.fn.fnamemodify(file, ":p:h"), "p")
  end,
})

-- ━━━━━━━━━━━━━━━━━━━━ Line Numbers ━━━━━━━━━━━━━━━━━━━━━━━

-- Toggle relative line numbers based on mode
local numbertoggle = augroup("numbertoggle", { clear = true })

autocmd({ "BufEnter", "FocusGained", "InsertLeave", "CmdlineLeave", "WinEnter" }, {
  group = numbertoggle,
  desc = "Enable relative line numbers in normal mode",
  callback = function()
    if vim.o.nu and vim.api.nvim_get_mode().mode ~= "i" then
      vim.opt.relativenumber = true
    end
  end,
})

autocmd({ "BufLeave", "FocusLost", "InsertEnter", "CmdlineEnter", "WinLeave" }, {
  group = numbertoggle,
  desc = "Disable relative line numbers in insert mode",
  callback = function()
    if vim.o.nu then
      vim.opt.relativenumber = false
    end
  end,
})

-- ━━━━━━━━━━━━━━━━━━━━ Cursor Line ━━━━━━━━━━━━━━━━━━━━━━━━

-- Show cursor line only in active window
local cursorline_group = augroup("cursorline", { clear = true })

autocmd({ "VimEnter", "WinEnter", "BufWinEnter" }, {
  group = cursorline_group,
  desc = "Show cursor line in active window",
  callback = function()
    vim.opt_local.cursorline = true
  end,
})

autocmd({ "WinLeave" }, {
  group = cursorline_group,
  desc = "Hide cursor line in inactive window",
  callback = function()
    vim.opt_local.cursorline = false
  end,
})

-- ━━━━━━━━━━━━━━━━━━━━ Terminal ━━━━━━━━━━━━━━━━━━━━━━━━━━━

-- Start terminal in insert mode
autocmd("TermOpen", {
  group = augroup("terminal_settings", { clear = true }),
  desc = "Enter insert mode when opening terminal",
  callback = function()
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
    vim.opt_local.signcolumn = "no"
    vim.cmd("startinsert")
  end,
})

-- ━━━━━━━━━━━━━━━━━━━━ File Type Settings ━━━━━━━━━━━━━━━━━

-- Set specific settings for certain file types
autocmd("FileType", {
  group = augroup("filetype_settings", { clear = true }),
  desc = "Set file type specific settings",
  pattern = { "qf", "help", "man", "lspinfo", "spectre_panel" },
  callback = function()
    vim.cmd("nnoremap <silent> <buffer> q :close<CR>")
    vim.opt_local.buflisted = false
  end,
})

-- Markdown specific settings
autocmd("FileType", {
  group = augroup("markdown_settings", { clear = true }),
  pattern = { "markdown", "md" },
  desc = "Markdown specific settings",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.spell = true
    vim.opt_local.conceallevel = 2
  end,
})

-- Git commit message settings
autocmd("FileType", {
  group = augroup("gitcommit_settings", { clear = true }),
  pattern = { "gitcommit", "gitrebase" },
  desc = "Git commit specific settings",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.spell = true
  end,
})

-- Python specific settings
autocmd("FileType", {
  group = augroup("python_settings", { clear = true }),
  pattern = "python",
  desc = "Python specific settings",
  callback = function()
    vim.opt_local.shiftwidth = 4
    vim.opt_local.tabstop = 4
    vim.opt_local.softtabstop = 4
  end,
})

-- Auto-fold Python imports when more than 5 lines
autocmd("BufReadPost", {
  group = augroup("python_fold_imports", { clear = true }),
  pattern = "*.py",
  desc = "Auto-fold Python imports if more than 5 lines",
  callback = function()
    vim.defer_fn(function()
      local lines = vim.api.nvim_buf_get_lines(0, 0, 50, false) -- Check first 50 lines
      local import_start = nil
      local import_end = nil

      for i, line in ipairs(lines) do
        local is_import = line:match("^import ") or line:match("^from .+ import")
        local is_empty = line:match("^%s*$")
        local is_comment = line:match("^#")

        if is_import then
          if not import_start then
            import_start = i
          end
          import_end = i
        elseif import_start and not is_empty and not is_comment then
          -- Non-import, non-empty line after imports started = end of import block
          break
        end
      end

      -- Only fold if more than 5 import lines
      if import_start and import_end and (import_end - import_start + 1) > 5 then
        -- Must use manual foldmethod to create folds programmatically
        local saved_foldmethod = vim.wo.foldmethod
        vim.wo.foldmethod = "manual"
        vim.cmd(import_start .. "," .. import_end .. "fold")
        vim.wo.foldmethod = saved_foldmethod
      end
    end, 100) -- Small delay to let treesitter folding initialize
  end,
})

-- Go specific settings
autocmd("FileType", {
  group = augroup("go_settings", { clear = true }),
  pattern = "go",
  desc = "Go specific settings",
  callback = function()
    vim.opt_local.expandtab = false
    vim.opt_local.shiftwidth = 4
    vim.opt_local.tabstop = 4
    vim.opt_local.softtabstop = 4
  end,
})

-- ━━━━━━━━━━━━━━━━━━━━ Large Files ━━━━━━━━━━━━━━━━━━━━━━━━

-- Disable certain features for large files
autocmd("BufReadPre", {
  group = augroup("large_files", { clear = true }),
  desc = "Disable features for large files",
  callback = function(args)
    local max_size = 1024 * 1024 -- 1MB
    local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(args.buf))
    if ok and stats and stats.size > max_size then
      vim.b.large_file = true
      vim.opt_local.syntax = "off"
      vim.opt_local.foldmethod = "manual"
      vim.opt_local.spell = false
      vim.opt_local.swapfile = false
      vim.opt_local.undofile = false
      vim.opt_local.relativenumber = false
      vim.cmd("syntax clear")
    end
  end,
})

-- ━━━━━━━━━━━━━━━━━━━━ Auto Commands ━━━━━━━━━━━━━━━━━━━━━━

-- Check if file changed outside of Neovim
autocmd({ "FocusGained", "TermClose", "TermLeave" }, {
  group = augroup("checktime", { clear = true }),
  desc = "Check if file changed when terminal focus is gained",
  command = "checktime",
})

-- Auto save on focus lost
autocmd({ "FocusLost", "WinLeave" }, {
  group = augroup("auto_save", { clear = true }),
  desc = "Auto save when focus is lost",
  pattern = "*",
  callback = function()
    if vim.bo.modified and not vim.bo.readonly and vim.fn.expand("%") ~= "" and vim.bo.buftype == "" then
      vim.cmd("silent! write")
    end
  end,
})

-- Format options
autocmd("BufEnter", {
  group = augroup("format_options", { clear = true }),
  desc = "Don't auto comment new lines",
  callback = function()
    vim.opt.formatoptions:remove({ "c", "r", "o" })
  end,
})

-- ━━━━━━━━━━━━━━━━━━━━ Snacks Dashboard ━━━━━━━━━━━━━━━━━━

-- Fix keybindings on snacks dashboard - ensure normal mode
local dashboard_group = augroup("snacks_dashboard_fix", { clear = true })

autocmd({ "FileType", "BufEnter", "BufWinEnter" }, {
  group = dashboard_group,
  pattern = "snacks_dashboard",
  desc = "Ensure dashboard is in normal mode",
  callback = function(event)
    local buf = event.buf
    vim.schedule(function()
      if vim.api.nvim_buf_is_valid(buf) then
        local ft = vim.api.nvim_get_option_value("filetype", { buf = buf })
        if ft == "snacks_dashboard" then
          -- Force normal mode
          local mode = vim.api.nvim_get_mode().mode
          if mode ~= "n" then
            vim.cmd("stopinsert")
          end
          -- Set buffer options safely
          pcall(vim.api.nvim_set_option_value, "buflisted", false, { buf = buf })
          pcall(vim.api.nvim_set_option_value, "swapfile", false, { buf = buf })
        end
      end
    end)
  end,
})

-- Additional safeguard for VimEnter
autocmd("VimEnter", {
  group = dashboard_group,
  desc = "Force normal mode on dashboard at startup",
  callback = function()
    vim.schedule(function()
      if vim.bo.filetype == "snacks_dashboard" then
        vim.cmd("stopinsert")
      end
    end)
  end,
})

-- Open dashboard when all buffers are closed
autocmd("BufDelete", {
  group = dashboard_group,
  desc = "Open dashboard when all buffers are closed",
  callback = function()
    vim.schedule(function()
      -- Filetypes that should prevent dashboard from opening
      local ignored_filetypes = {
        "leetcode.nvim",
        "leetcode_menu",
        "leetcode_desc",
        "leetcode_info",
        "leetcode_console",
      }

      -- Check if any leetcode buffer is open
      for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        if vim.api.nvim_buf_is_valid(buf) then
          local ft = vim.api.nvim_get_option_value("filetype", { buf = buf })
          for _, ignored in ipairs(ignored_filetypes) do
            if ft == ignored or ft:match("^leetcode") then
              return -- Don't open dashboard if leetcode is active
            end
          end
        end
      end

      -- Get all listed buffers
      local buffers = vim.tbl_filter(function(buf)
        return vim.api.nvim_buf_is_valid(buf)
          and vim.api.nvim_get_option_value("buflisted", { buf = buf })
          and vim.api.nvim_get_option_value("buftype", { buf = buf }) == ""
      end, vim.api.nvim_list_bufs())

      -- If no listed buffers remain, open the dashboard
      if #buffers == 0 then
        require("snacks").dashboard()
      end
    end)
  end,
})