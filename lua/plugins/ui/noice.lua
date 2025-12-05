-- ╭─────────────────────────────────────────────────────────╮
-- │ Noice UI                                                │
-- │ Modern UI replacement for messages, cmdline, popupmenu │
-- ╰─────────────────────────────────────────────────────────╯

return {
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = {
      "MunifTanjim/nui.nvim",
      "folke/snacks.nvim",
    },
    opts = {
      lsp = {
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"] = true,
          ["cmp.entry.get_documentation"] = true,
        },
        hover = {
          enabled = true,
          silent = false,
        },
        signature = {
          enabled = true,
          auto_open = {
            enabled = true,
            trigger = true,
            luasnip = true,
            throttle = 50,
          },
        },
      },
      presets = {
        bottom_search = true,
        command_palette = true,
        long_message_to_split = true,
        inc_rename = false,
        lsp_doc_border = true,
      },
      routes = {
        {
          filter = {
            event = "msg_show",
            kind = "",
            find = "written",
          },
          opts = { skip = true },
        },
        {
          filter = {
            event = "msg_show",
            min_height = 10,
          },
          view = "split",
        },
      },
      messages = {
        enabled = true,
        view = "notify",
        view_error = "notify",
        view_warn = "notify",
        view_history = "messages",
        view_search = "virtualtext",
      },
      popupmenu = {
        enabled = true,
        backend = "nui",
      },
      notify = {
        enabled = true,
        view = "notify",
      },
    },
    keys = {
      { "<leader>sn", function() require("noice").cmd("history") end, desc = "Noice Message History" },
      { "<leader>sl", function() require("noice").cmd("last") end, desc = "Noice Last Message" },
      { "<leader>se", function() require("noice").cmd("errors") end, desc = "Noice Errors" },
    },
  },
}
