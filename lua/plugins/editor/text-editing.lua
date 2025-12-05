-- ╭─────────────────────────────────────────────────────────╮
-- │ Text Editing Enhancements                               │
-- │ Auto-pairs, comments, and surround                      │
-- ╰─────────────────────────────────────────────────────────╯

return {
  -- Auto-close brackets and quotes
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {
      check_ts = true,
      ts_config = {
        lua = { "string", "source" },
        javascript = { "string", "template_string" },
      },
      disable_filetype = { "TelescopePrompt", "spectre_panel" },
      fast_wrap = {
        map = "<M-e>",
        chars = { "{", "[", "(", '"', "'" },
        pattern = [=[[%'%"%)%>%]%)%}%,]]=],
        end_key = "$",
        keys = "qwertyuiopzxcvbnmasdfghjkl",
        check_comma = true,
        highlight = "Search",
        highlight_grey = "Comment",
      },
    },
    config = function(_, opts)
      require("nvim-autopairs").setup(opts)
      -- Note: Removed nvim-cmp integration as this config uses blink.cmp
      -- Autopairs will still auto-close brackets, quotes, etc. without completion integration
    end,
  },

  -- Smart commenting
  {
    "numToStr/Comment.nvim",
    event = "BufReadPost",
    dependencies = {
      "JoosepAlviste/nvim-ts-context-commentstring",
    },
    opts = function()
      return {
        pre_hook = require("ts_context_commentstring.integrations.comment_nvim").create_pre_hook(),
      }
    end,
  },

  -- NOTE: Surround functionality provided by mini.surround (in ui/init.lua)
  -- Keybinds: sa (add), sd (delete), sr (replace)
  -- mini.surround doesn't conflict with Flash.nvim's s/S keys
}
