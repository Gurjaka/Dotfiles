# Neovim Setup

This document describes the Neovim configuration, optimized for performance, clarity, and efficiency.

## Core Configuration

* **Packaged via mnw**: Neovim is built using [mnw](https://github.com/Gerg-L/mnw), a declarative Nix wrapper for Neovim that bundles Lua/VimL configs, Treesitter grammars, and plugins into a single self-contained derivation.
* **Aliases & Defaults**: `nvim` is set as the default editor, with aliases for `vi`, `vim`, and `vimdiff`.
* **Performance-optimized settings**: Configured for responsiveness with options like `updatetime`, `timeoutlen`, and `ttyfast`.
* **Enhanced UI**: Features like `number`, `relativenumber`, `cursorline`, and a persistent `signcolumn` provide improved navigation and visual cues.

## Theme & Appearance

This Neovim setup integrates with the global **Nati runtime theming engine** and Juna palettes. The colorscheme automatically synchronizes with your active system-wide theme, ensuring a consistent look and feel across all applications.

### Key Features:

*   **Dynamic Theming**: Your Neovim theme synchronizes with the active Nati colorscheme.
*   **Event-Driven Live Reloading**: Replaced timer polling with native filesystem events (`vim.uv.new_fs_event()`). Running Neovim instances watch `~/.local/theme/.theme_name_nvim` and reload colors instantaneously with zero CPU overhead.
*   **Atomic Renames & Inode Handling**: The watcher listens for atomic file replacements and re-binds safely if the inode changes during file writes.
*   **Manual Trigger**: Run `:ReloadTheme` to force-reload the theme from the runtime file at any time.
*   **Default Theme**: By default, the setup uses **Nord** for its clean and focused aesthetic.

### Example Theme Settings (for Nord)

Theme settings are generated dynamically for all installed palettes:

*   `g:nord_contrast = true` — enhanced contrast for better readability
*   `g:nord_borders = false` — minimal borders for clean UI
*   `g:nord_disable_background = false` — keep the background
*   `g:nord_italic = false` — no italics to avoid distractions
*   `g:nord_uniform_diff_background = true` — consistent diff backgrounds
*   `g:nord_bold = false` — subtle bold text

## Nati & Palette Integration

All theme plugins are pre-installed into the `mnw` start plugins list 

```nix
themePlugins = map (theme: theme.nvim.package) (builtins.attrValues junaAllThemes)
```

This allows seamless runtime switching between themes without needing to restart Neovim or rebuild Nix packages.

## Plugins & Features

I use a curated set of plugins to enhance coding and navigation:

### UI Enhancements
*   `mini-icons`: File icons for aesthetics.
*   `mini-notify`: Enhanced notification system.
*   `mini-statusline`: Minimalist and informative status line.
*   `mini-tabline`: Clean tab line for buffer management.
*   `nvim-web-devicons`: Adds file type icons to Neovim.

### LSP & Completion
*   `nvim-cmp` & `cmp-nvim-lsp`: For smart autocompletion with LSP.
*   `cmp-path`: Path completion source for `nvim-cmp`.
*   `cmp_luasnip` & `friendly-snippets` & `luasnip`: For powerful snippet support.
*   `nvim-lspconfig`: Easy Neovim LSP configuration.

### Editing Enhancements
*   `conform-nvim`: Opinionated code formatting.
*   `mini-clue`: Shows keybindings on demand.
*   `mini-pairs`: Auto-pairs for brackets, quotes, etc.
*   `mini-surround`: Quickly add/delete/change surroundings.
*   `vim-illuminate`: Highlights word under cursor and its occurrences.
*   `vim-visual-multi`: Multi-cursor editing capabilities.

### Notes & Markdown
*   `markdown-preview-nvim`: Live markdown preview.
*   `render-markdown-nvim`: Renders markdown in Neovim.
*   `todo-comments-nvim`: Highlights and lists TODO comments.

### Navigation & Search
*   `telescope-nvim`: Extensible fuzzy finder.
*   `mini-files`: Simple and fast file explorer.

### NixOS Specific
*   `nix-develop-nvim`: Integration for Nix development environments.

### Treesitter
*   `nvim-treesitter`: Improved syntax highlighting and code parsing.
*   `nvim-treesitter-context`: Shows context of the current code block.
*   **Parsers**: Bash, C, C++, Dockerfile, Go, Go-mod, HTML, JSON, Lua, Markdown, Markdown-inline, Nix, PHP, Python, Todotxt, YAML, Zig.

### Quality of Life

*   `conform-nvim` — formatting support

#### Keybindings
*   `<leader>r`: Run the current file in a floating terminal. This keybinding supports a wide range of languages including Python, JavaScript, TypeScript, Lua, Zig, Rust, Go, C, C++, Java, Shell scripts, Ruby, Perl, PHP, R, Julia, Dart, and Swift.
*   `<leader>td`: List TODOs using Telescope.
*   `<leader>tq`: List TODOs using Quickfix.
*   `<leader>tt`: Open `mini.files` explorer.
*   `gh`: For C/C++ development, switches between source and header files.
*   `<Esc>`: Clears search highlights.

## Extra Packages

The configuration extends Neovim’s power with language servers and tools installed at the system level, providing:

* Robust language support for C, C++, Go, Lua, Python, TypeScript, and more
* Language servers: `clang-tools`, `gopls`, `lua-language-server`, `pyright`, `typescript-language-server`, `vscode-langservers-extracted`, `zls`
* Linters/Formatters: `ruff` (for Python), `stylua` (for Lua)
* Tools like `nixd` for Nix language support

## Why This Setup?

* **Reproducible & Portable**: Configured declaratively through Nix to keep your setup consistent across machines.
* **Performance Focused**: Lua-based config with minimal overhead, optimized for smooth operation.
* **Balanced Look & Feel**: Clean, distraction-free UI with powerful features always within reach.
* **Developer Productivity**: All essential tools and workflows integrated seamlessly.

Refer to the `lua` directory for complete configuration details.
