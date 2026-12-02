# lairetam.nvim

A Lua colorscheme for Neovim 0.10+: `lairetam` (alias `lairetam-dark`),
derived from the **Lairetam** palette in `lairetam-nvim/colors/lairetam.lua`.
Background, foreground, selection, cursor line, and every named Lairetam color
match the source exactly, and highlights the source defined keep their colors.
Secondary UI surfaces (borders, diff and diagnostic tints) blend palette colors.

Includes editor UI, syntax, Treesitter captures, LSP semantic tokens and
diagnostics, Telescope, Gitsigns, nvim-cmp, blink.cmp, and lualine highlights.
No dependencies; terminal ANSI colors are set when the theme loads.

## Install and use

With lazy.nvim and this local checkout:

```lua
{
  dir = vim.fn.expand("~/Code/github/chrisintheshell/lairetam.nvim"),
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("lairetam")
  end,
}
```

With LazyVim, add the spec above without `config` and set
`opts = { colorscheme = "lairetam" }` on `LazyVim/LazyVim`.

Or add the directory to your runtime path before loading:

```lua
vim.opt.rtp:prepend(vim.fn.expand("~/Code/github/chrisintheshell/lairetam.nvim"))
vim.cmd.colorscheme("lairetam") -- or "lairetam-dark"
```

Lairetam is dark only: loading it sets `background=dark`. A later
`:set background=light` makes Neovim unload it, as with any dark-only
scheme. True color is enabled automatically. Cursor
highlights use the source foreground and background; terminal cursor rendering
also depends on your terminal and Neovim's `guicursor` setting.

## Lualine

Configure lualine after loading the colorscheme:

```lua
require("lualine").setup({ options = { theme = "lairetam" } })
```

`lairetam-dark` is also available as an explicit lualine theme.
`require("lairetam.lualine").get()` returns a fresh theme table.

## Verify

From the repository root:

```sh
nvim --headless -u NONE -i NONE -l tests/smoke.lua
```
