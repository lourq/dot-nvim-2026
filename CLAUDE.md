# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is a Neovim configuration using lazy.nvim as the plugin manager.

## Architecture

- `init.lua` - Entry point, loads `config.lazy`
- `lua/config/lazy.lua` - lazy.nvim bootstrap, loads options/keymaps/autocmds
- `lua/config/options.lua` - Vim options (opt settings)
- `lua/config/keymaps.lua` - Key mappings
- `lua/config/autocmds.lua` - Autocommands
- `lua/plugins/` - Plugin specifications (each `.lua` file is auto-imported)

## Key Configuration

- Leader key: `<Space>`
- Local leader: `\`
- Plugin auto-update checking is enabled

## Key Bindings

### Find (Telescope)
- `<leader>ff` - Find files
- `<leader>fg` - Live grep
- `<leader>fb` - Buffers
- `<leader>fr` - Recent files
- `<leader>/` - Search in current buffer

### LSP
- `gd` - Go to definition
- `gr` - Go to references
- `gI` - Go to implementation
- `K` - Hover documentation
- `<leader>ca` - Code action
- `<leader>cr` - Rename
- `<leader>cd` - Line diagnostics
- `[d`/`]d` - Previous/next diagnostic

### Git
- `<leader>gp` - Git preview hunk
- `<leader>gb` - Git blame line
- `]h`/`[h` - Next/prev hunk

### Other
- `<leader>xx` - Toggle diagnostics (Trouble)
- `<leader>?` - Show buffer keymaps (which-key)
- `gcc` - Comment line
- `gc` - Comment selection
- `<S-h>/<S-l>` - Previous/next buffer
- `<C-h/j/k/l>` - Window navigation

## Adding Plugins

Create a new `.lua` file in `lua/plugins/` returning a plugin spec table:

```lua
return {
  "author/plugin-name",
  opts = {},
}
```

Or add multiple plugins:

```lua
return {
  { "plugin1" },
  { "plugin2", opts = {} },
}
```

## Commands

- `:Lazy` - Open lazy.nvim UI for plugin management
- `:Lazy sync` - Install, update, and clean plugins
- `:Mason` - Open Mason UI for LSP/tool installation
- `:checkhealth` - Diagnose configuration issues
