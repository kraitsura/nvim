# nvim

Personal Neovim configuration. Modular, performant, built from scratch.

Requires **Neovim 0.10.4+**

---

## Structure

```
~/.config/nvim
├── init.lua
├── lua
│   ├── config
│   │   ├── options.lua
│   │   ├── keymaps.lua
│   │   └── autocmds.lua
│   └── plugins
│       ├── ui
│       ├── lsp
│       ├── editor
│       ├── treesitter
│       ├── lang
│       └── tools
└── snippets
```

---

## Core

| Component     | Plugin                |
|---------------|----------------------|
| Plugin Manager| lazy.nvim            |
| Completion    | blink.cmp            |
| Fuzzy Finder  | telescope.nvim       |
| File Explorer | oil.nvim / neo-tree  |
| Statusline    | lualine.nvim         |
| Buffers       | bufferline.nvim      |

---

## LSP

Mason-managed language servers:

`lua` `rust` `python` `go` `typescript` `c/c++` `json` `yaml` `bash` `html` `css` `tailwind` `latex`

---

## Navigation

| Key            | Action              |
|----------------|---------------------|
| `<Space>`      | Leader              |
| `<Space><Space>` | Find files        |
| `<Space>/`     | Live grep           |
| `s`            | Flash jump          |
| `-`            | Oil file browser    |
| `<Space>e`     | Neo-tree toggle     |

---

## Themes

Default: **terafox**

Cycle with `<leader>tt`: terafox, tokyonight, cyberdream, eldritch

---

## Tools

- **Debug**: nvim-dap with adapters for Python, Go, Rust, C/C++
- **Test**: neotest with pytest, go test, cargo test, jest, vitest
- **Format**: conform.nvim (stylua, prettier, black, rustfmt, gofumpt)
- **Lint**: nvim-lint (eslint, pylint, golangci-lint, shellcheck)
- **Terminal**: toggleterm.nvim
- **Tasks**: overseer.nvim

---

## Install

```sh
git clone <repo> ~/.config/nvim
nvim
```

Plugins install automatically on first launch.
