-- ╭─────────────────────────────────────────────────────────╮
-- │ Language-Specific Plugins Configuration                 │
-- │ Tools and enhancements for various programming languages│
-- ╰─────────────────────────────────────────────────────────╯

return {
  -- ━━━━━━━━━━━━━━━━━━━━ Rust Development ━━━━━━━━━━━━━━━━━━

  {
    "mrcjkb/rustaceanvim",
    version = "^5",
    ft = { "rust" },
    init = function()
      vim.g.rustaceanvim = {
        server = {
          on_attach = function(_, bufnr)
            local map = function(keys, func, desc)
              vim.keymap.set("n", keys, func, { buffer = bufnr, desc = "Rust: " .. desc })
            end

            map("<leader>rc", function()
              vim.cmd.RustLsp("codeAction")
            end, "Code Action")
            map("<leader>re", function()
              vim.cmd.RustLsp("explainError")
            end, "Explain Error")
            map("<leader>rd", function()
              vim.cmd.RustLsp("renderDiagnostic")
            end, "Render Diagnostic")
            map("<leader>rD", function()
              vim.cmd.RustLsp("openDocs")
            end, "Open Docs")
            map("<leader>rr", function()
              vim.cmd.RustLsp("runnables")
            end, "Runnables")
            map("<leader>rt", function()
              vim.cmd.RustLsp("testables")
            end, "Testables")
            map("<leader>rm", function()
              vim.cmd.RustLsp("expandMacro")
            end, "Expand Macro")
            map("<leader>rM", function()
              vim.cmd.RustLsp("rebuildProcMacros")
            end, "Rebuild Proc Macros")
            map("<leader>rp", function()
              vim.cmd.RustLsp("parentModule")
            end, "Parent Module")
            map("<leader>rj", function()
              vim.cmd.RustLsp("joinLines")
            end, "Join Lines")
            map("<leader>ru", function()
              vim.cmd.RustLsp({ "moveItem", "up" })
            end, "Move Item Up")
            map("<leader>rd", function()
              vim.cmd.RustLsp({ "moveItem", "down" })
            end, "Move Item Down")
            map("<leader>rh", function()
              vim.cmd.RustLsp({ "hover", "actions" })
            end, "Hover Actions")
            map("<leader>rg", function()
              vim.cmd.RustLsp("crateGraph")
            end, "Crate Graph")
            map("<leader>rw", function()
              vim.cmd.RustLsp("reloadWorkspace")
            end, "Reload Workspace")
          end,
          default_settings = {
            ["rust-analyzer"] = {
              cargo = {
                allFeatures = true,
                loadOutDirsFromCheck = true,
                runBuildScripts = true,
              },
              checkOnSave = {
                allFeatures = true,
                command = "clippy",
                extraArgs = { "--no-deps" },
              },
              procMacro = {
                enable = true,
                ignored = {
                  ["async-trait"] = { "async_trait" },
                  ["napi-derive"] = { "napi" },
                  ["async-recursion"] = { "async_recursion" },
                },
              },
              files = {
                excludeDirs = {
                  ".direnv",
                  ".git",
                  ".github",
                  ".gitlab",
                  "bin",
                  "node_modules",
                  "target",
                  "venv",
                  ".venv",
                },
              },
              inlayHints = {
                bindingModeHints = {
                  enable = false,
                },
                chainingHints = {
                  enable = true,
                },
                closingBraceHints = {
                  enable = true,
                  minLines = 25,
                },
                closureReturnTypeHints = {
                  enable = "never",
                },
                lifetimeElisionHints = {
                  enable = "never",
                  useParameterNames = false,
                },
                maxLength = 25,
                parameterHints = {
                  enable = true,
                },
                reborrowHints = {
                  enable = "never",
                },
                renderColons = true,
                typeHints = {
                  enable = true,
                  hideClosureInitialization = false,
                  hideNamedConstructor = false,
                },
              },
            },
          },
        },
        tools = {
          hover_actions = {
            auto_focus = false,
          },
          float_win_config = {
            border = "rounded",
          },
        },
        dap = {
          adapter = {
            type = "executable",
            command = "codelldb",
            name = "codelldb",
          },
        },
      }
    end,
  },

  {
    "saecki/crates.nvim",
    event = { "BufRead Cargo.toml" },
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local crates = require("crates")
      crates.setup({
        completion = {
          cmp = {
            enabled = true,
          },
        },
        popup = {
          autofocus = true,
          border = "rounded",
        },
        null_ls = {
          enabled = false,
        },
      })

      vim.api.nvim_create_autocmd("BufRead", {
        group = vim.api.nvim_create_augroup("CratesKeymaps", { clear = true }),
        pattern = "Cargo.toml",
        callback = function()
          local opts = { buffer = true }
          vim.keymap.set("n", "<leader>ct", crates.toggle, opts)
          vim.keymap.set("n", "<leader>cr", crates.reload, opts)
          vim.keymap.set("n", "<leader>cv", crates.show_versions_popup, opts)
          vim.keymap.set("n", "<leader>cf", crates.show_features_popup, opts)
          vim.keymap.set("n", "<leader>cd", crates.show_dependencies_popup, opts)
          vim.keymap.set("n", "<leader>cu", crates.update_crate, opts)
          vim.keymap.set("v", "<leader>cu", crates.update_crates, opts)
          vim.keymap.set("n", "<leader>ca", crates.update_all_crates, opts)
          vim.keymap.set("n", "<leader>cU", crates.upgrade_crate, opts)
          vim.keymap.set("v", "<leader>cU", crates.upgrade_crates, opts)
          vim.keymap.set("n", "<leader>cA", crates.upgrade_all_crates, opts)
          vim.keymap.set("n", "<leader>cH", crates.open_homepage, opts)
          vim.keymap.set("n", "<leader>cR", crates.open_repository, opts)
          vim.keymap.set("n", "<leader>cD", crates.open_documentation, opts)
          vim.keymap.set("n", "<leader>cC", crates.open_crates_io, opts)
        end,
      })
    end,
  },

  {
    "Canop/nvim-bacon",
    ft = { "rust" },
    keys = {
      { "<leader>bb", "<cmd>BaconLoad<cr><cmd>w<cr><cmd>BaconNext<cr>", desc = "Bacon Load & Run" },
      { "<leader>bn", "<cmd>w<cr><cmd>BaconNext<cr>", desc = "Bacon Next" },
      { "<leader>bl", "<cmd>BaconList<cr>", desc = "Bacon List" },
      { "[b", "<cmd>BaconPrevious<cr>", desc = "Bacon Previous" },
      { "]b", "<cmd>BaconNext<cr>", desc = "Bacon Next" },
    },
    opts = {
      quickfix = {
        enabled = true,
        event_trigger = true,
      },
    },
  },

  -- ━━━━━━━━━━━━━━━━━━━━ Go Development ━━━━━━━━━━━━━━━━━━━━

  {
    "ray-x/go.nvim",
    dependencies = {
      "ray-x/guihua.lua",
      "neovim/nvim-lspconfig",
      "nvim-treesitter/nvim-treesitter",
    },
    ft = { "go", "gomod", "gowork", "gosum" },
    build = ':lua require("go.install").update_all_sync()',
    config = function()
      require("go").setup({
        go = "go",
        goimports = "goimports",
        fillstruct = "gopls",
        gofmt = "gofumpt",
        max_line_len = 120,
        tag_transform = false,
        tag_options = "json=omitempty",
        gotests_template = "",
        gotests_template_dir = "",
        comment_placeholder = "",
        icons = { breakpoint = "🔴", currentpos = "🔷" },
        verbose = false,
        lsp_cfg = false,
        lsp_gofumpt = false,
        lsp_on_attach = false,
        lsp_keymaps = false,
        lsp_codelens = true,
        lsp_diag_hdlr = true,
        lsp_diag_underline = true,
        lsp_diag_virtual_text = { space = 0, prefix = "●" },
        lsp_diag_signs = true,
        lsp_diag_update_in_insert = false,
        lsp_document_formatting = false,
        lsp_inlay_hints = {
          enable = true,
          only_current_line = false,
          other_hints_prefix = "• ",
          parameter_hints_prefix = "󰆧 ",
          show_variable_name = true,
          parameter_hints_remove_colon = true,
          show_parameter_hints = true,
          highlight = "Comment",
        },
        gopls_cmd = nil,
        gopls_remote_auto = true,
        gocoverage_sign = "█",
        sign_priority = 7,
        dap_debug = true,
        dap_debug_gui = true,
        dap_debug_keymap = true,
        dap_debug_vt = { enabled = true, enabled_commands = true, all_frames = true },
        dap_port = 38697,
        dap_timeout = 15,
        dap_retries = 20,
        build_tags = "tag1,tag2",
        textobjects = true,
        test_runner = "go",
        verbose_tests = false,
        run_in_floaterm = false,
        floaterm = {
          postion = "auto",
          width = 0.45,
          height = 0.98,
          title_colors = "nord",
        },
        trouble = false,
        test_efm = false,
        luasnip = true,
        iferr_vertical_shift = 4,
      })

      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "go", "gomod", "gowork", "gosum" },
        callback = function(event)
          local map = function(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = event.buf, desc = "Go: " .. desc })
          end

          map("n", "<leader>gr", "<cmd>GoRun<cr>", "Run")
          map("n", "<leader>gb", "<cmd>GoBuild<cr>", "Build")
          map("n", "<leader>gt", "<cmd>GoTest<cr>", "Test")
          map("n", "<leader>gT", "<cmd>GoTestFunc<cr>", "Test Function")
          map("n", "<leader>gc", "<cmd>GoCoverage<cr>", "Coverage")
          map("n", "<leader>gC", "<cmd>GoCoverageToggle<cr>", "Coverage Toggle")
          map("n", "<leader>gi", "<cmd>GoInstall<cr>", "Install")
          map("n", "<leader>gd", "<cmd>GoDoc<cr>", "Doc")
          map("n", "<leader>gv", "<cmd>GoVet<cr>", "Vet")
          map("n", "<leader>ge", "<cmd>GoIfErr<cr>", "Add If Err")
          map("n", "<leader>gm", "<cmd>GoMod<cr>", "Go Mod")
          map("n", "<leader>gM", "<cmd>GoModTidy<cr>", "Go Mod Tidy")
          map("n", "<leader>gf", "<cmd>GoFillStruct<cr>", "Fill Struct")
          map("n", "<leader>gF", "<cmd>GoFmt<cr>", "Format")
          map("n", "<leader>ga", "<cmd>GoAlt<cr>", "Alternate")
          map("n", "<leader>gs", "<cmd>GoFillSwitch<cr>", "Fill Switch")
          map("n", "<leader>gl", "<cmd>GoLint<cr>", "Lint")
          map("n", "<leader>gg", "<cmd>GoGet<cr>", "Go Get")
          map("n", "<leader>gG", "<cmd>GoGenerate<cr>", "Go Generate")

          map("n", "<leader>gdb", "<cmd>GoDebug<cr>", "Start Debug")
          map("n", "<leader>gdt", "<cmd>GoDebug -t<cr>", "Debug Test")
          map("n", "<leader>gds", "<cmd>GoDebugStop<cr>", "Stop Debug")
          map("n", "<leader>gdc", "<cmd>GoDebugContinue<cr>", "Debug Continue")
          map("n", "<leader>gdn", "<cmd>GoDebugNext<cr>", "Debug Next")
          map("n", "<leader>gdo", "<cmd>GoDebugOut<cr>", "Debug Out")
          map("n", "<leader>gdbp", "<cmd>GoBreakToggle<cr>", "Toggle Breakpoint")

          map("n", "<leader>gtj", "<cmd>GoAddTag json<cr>", "Add JSON Tags")
          map("n", "<leader>gty", "<cmd>GoAddTag yaml<cr>", "Add YAML Tags")
          map("n", "<leader>gtd", "<cmd>GoRmTag<cr>", "Remove Tags")
        end,
      })
    end,
  },

  {
    "ray-x/go.nvim",
    ft = { "gotmpl", "gohtmltmpl" },
  },

  {
    "olexsmir/gopher.nvim",
    ft = "go",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    build = function()
      vim.cmd([[silent! GoInstallDeps]])
    end,
    opts = {},
  },

  -- ━━━━━━━━━━━━━━━━━━━━ Python Development ━━━━━━━━━━━━━━━━

  {
    "linux-cultist/venv-selector.nvim",
    ft = "python",
    dependencies = {
      "neovim/nvim-lspconfig",
      "nvim-telescope/telescope.nvim",
    },
    keys = {
      { "<leader>pv", "<cmd>VenvSelect<cr>", desc = "Select VirtualEnv" },
      { "<leader>pc", "<cmd>VenvSelectCached<cr>", desc = "Select Cached VirtualEnv" },
    },
    opts = {
      auto_refresh = true,
      search_venv_managers = true,
      search_workspace = true,
      search = true,
      dap_enabled = true,
      parents = 2,
      name = {
        "venv",
        ".venv",
        "env",
        ".env",
      },
      fd_binary_name = "fd",
      notify_user_on_activate = true,
    },
    init = function()
      vim.api.nvim_create_autocmd("VimEnter", {
        desc = "Auto select virtualenv on startup",
        pattern = "*.py",
        callback = function()
          local venv = vim.fn.findfile("pyproject.toml", vim.fn.getcwd() .. ";")
          if venv ~= "" then
            require("venv-selector").retrieve_from_cache()
          end
        end,
        once = true,
      })
    end,
  },

  {
    "jpalardy/vim-slime",
    ft = "python",
    config = function()
      vim.g.slime_target = "tmux"
      vim.g.slime_default_config = { socket_name = "default", target_pane = "{last}" }
      vim.g.slime_dont_ask_default = 1
      vim.g.slime_python_ipython = 1
      vim.g.slime_cell_delimiter = "# %%"

      vim.api.nvim_create_autocmd("FileType", {
        pattern = "python",
        callback = function(event)
          local map = function(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = event.buf, desc = "Python: " .. desc })
          end

          map("n", "<leader>ps", "<Plug>SlimeSendCell", "Send Cell")
          map("n", "<leader>pp", "<Plug>SlimeParagraphSend", "Send Paragraph")
          map("x", "<leader>ps", "<Plug>SlimeRegionSend", "Send Region")
          map("n", "<leader>pc", "<Plug>SlimeConfig", "Configure Slime")
        end,
      })
    end,
  },

  {
    "GCBallesteros/jupytext.nvim",
    ft = { "ipynb", "python" },
    build = "pip install jupytext",
    config = function()
      require("jupytext").setup({
        style = "hydrogen",
        output_extension = "auto",
        force_ft = nil,
        custom_language_formatting = {},
      })
    end,
  },

  {
    "danymat/neogen",
    ft = "python",
    dependencies = "nvim-treesitter/nvim-treesitter",
    keys = {
      {
        "<leader>pd",
        function()
          require("neogen").generate()
        end,
        desc = "Generate Docstring",
      },
    },
    opts = {
      enabled = true,
      languages = {
        python = {
          template = {
            annotation_convention = "google_docstrings",
          },
        },
      },
    },
  },

  {
    "mfussenegger/nvim-dap-python",
    ft = "python",
    dependencies = {
      "mfussenegger/nvim-dap",
      "rcarriga/nvim-dap-ui",
    },
    config = function()
      local path = "~/.local/share/nvim/mason/packages/debugpy/venv/bin/python"
      require("dap-python").setup(path)

      vim.api.nvim_create_autocmd("FileType", {
        pattern = "python",
        callback = function(event)
          local map = function(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = event.buf, desc = "Python Debug: " .. desc })
          end

          map("n", "<leader>dpm", function()
            require("dap-python").test_method()
          end, "Test Method")
          map("n", "<leader>dpc", function()
            require("dap-python").test_class()
          end, "Test Class")
          map("v", "<leader>dps", function()
            require("dap-python").debug_selection()
          end, "Debug Selection")
        end,
      })
    end,
  },

  {
    "Vimjas/vim-python-pep8-indent",
    ft = "python",
  },

  {
    "microsoft/python-type-stubs",
    ft = "python",
  },

  -- ━━━━━━━━━━━━━━━━━━━━ LaTeX Development ━━━━━━━━━━━━━━━━━━━

  {
    "lervag/vimtex",
    lazy = false, -- IMPORTANT: vimtex must NOT be lazy loaded
    init = function()
      -- Zathura viewer with synctex support
      -- Requires D-Bus fix: see ~/.zshrc for DBUS_SESSION_BUS_ADDRESS
      vim.g.vimtex_view_method = "zathura"
      vim.g.vimtex_view_zathura_exe = "/opt/homebrew/bin/zathura"

      -- Inverse search callback
      vim.g.vimtex_callback_progpath = vim.fn.exepath("nvim")

      -- Compiler settings
      vim.g.vimtex_compiler_method = "latexmk"
      vim.g.vimtex_compiler_latexmk = {
        options = {
          "-pdf",
          "-shell-escape",
          "-verbose",
          "-file-line-error",
          "-synctex=1",
          "-interaction=nonstopmode",
        },
      }

      -- Quickfix settings
      vim.g.vimtex_quickfix_mode = 0

      -- Disable imaps (we use LuaSnip instead)
      vim.g.vimtex_imaps_enabled = 0

      -- TOC settings
      vim.g.vimtex_toc_config = {
        split_width = 40,
        layer_status = { content = 1, label = 0, todo = 1, include = 0 },
      }

      -- Keybinding: <leader>lt to open PDF in fancy-cat
      -- Uses tmux split if in tmux, otherwise opens Ghostty window
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "tex", "latex" },
        callback = function()
          vim.keymap.set("n", "<leader>lt", function()
            local tex_file = vim.fn.expand("%:p")
            local pdf_file = tex_file:gsub("%.tex$", ".pdf")

            if vim.fn.filereadable(pdf_file) == 0 then
              vim.notify("PDF not found: " .. pdf_file, vim.log.levels.WARN)
              return
            end

            if os.getenv("TMUX") ~= nil then
              -- Running in tmux: create vertical split pane
              local cmd = string.format(
                "tmux split-window -h 'fancy-cat %s'",
                vim.fn.shellescape(pdf_file)
              )
              vim.fn.system(cmd)
              vim.notify("Opened PDF in tmux split", vim.log.levels.INFO)
            else
              -- Not in tmux: use Ghostty window
              vim.fn.jobstart({ "ghostty", "-e", "fancy-cat", pdf_file }, { detach = true })
              vim.notify("Opened PDF in Ghostty window", vim.log.levels.INFO)
            end
          end, { buffer = true, desc = "LaTeX: View PDF in fancy-cat" })
        end,
      })
    end,
  },
}