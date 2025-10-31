# Neovim Configuration Context

## Overview
This is a LazyVim-based Neovim configuration using lazy.nvim as the plugin manager.

## Structure
```
~/.config/nvim/
├── init.lua                 # Entry point
├── lua/
│   ├── config/
│   │   ├── autocmds.lua    # Autocommands
│   │   ├── keymaps.lua     # Keybindings
│   │   ├── options.lua     # Vim options
│   │   └── lazy.lua        # Lazy.nvim setup
│   └── plugins/            # Plugin specifications
│       ├── example.lua     # LazyVim example specs (disabled)
│       ├── telescope.lua
│       ├── theme.lua
│       ├── gitsigns.lua
│       ├── neogit.lua
│       ├── git-conflict.lua
│       ├── formatters.lua
│       ├── snacks.lua
│       ├── surround.lua
│       ├── harpoon.lua
│       └── moveline.lua
└── lazy-lock.json          # Plugin version lock file
```

## Plugin Management
- **Package Manager**: lazy.nvim
- **Base**: LazyVim framework
- **Plugin Specs Location**: `lua/plugins/*.lua`
- Each file in `lua/plugins/` is automatically loaded by lazy.nvim
- Plugins can be added by creating new `.lua` files in the plugins directory

## Adding New Plugins
When adding plugins:
1. Create a new file in `lua/plugins/` (e.g., `lua/plugins/plugin-name.lua`)
2. Return a table with plugin spec following lazy.nvim format:
```lua
return {
  "author/plugin-name",
  opts = {},
  keys = {},
  -- other lazy.nvim options
}
```
3. Plugin will be auto-loaded on next Neovim start or via `:Lazy sync`

## Current Plugins
- Telescope (fuzzy finder)
- Gitsigns (git decorations)
- Neogit (git interface)
- Git-conflict (conflict resolution)
- Formatters
- Snacks
- Surround
- Harpoon (file navigation)
- Moveline (move lines/blocks with Alt-j/k)

## Important Notes
- This uses LazyVim, so many plugins come pre-configured
- Custom configs override LazyVim defaults
- Check `lazy-lock.json` for exact plugin versions
- Main branch: main
