# Daily Usage — Workflow Overview

This document outlines the daily usage patterns and workflow optimized for speed, clarity, and focus.

## Desktop Environment (Wayland + Qtile)

I use **Qtile Wayland** as the main compositor + WM, custom-built against `animations-wlroots`. It's themed using the **Nati** runtime system (defaulting to **Nord**), and features powerline widgets, wlroots animations, and intuitive keybindings.

### Workspace Usage

* `1` — Code (Neovim, Git)
* `2` — Web (Librewolf)
* `3` — Terminals (Foot, scripts, etc.)
* `4` — Docs (PDFs, notes, Zathura)
* `5+` — Scratch or task-specific

## Workflow Habits

*   Always boot into a clean state thanks to `nixos-rebuild` magic
*   Reboots are infrequent; uptime often extends to multiple days
*   Terminals are a primary interface, not frequently closed
*   Focus is maintained; distractions are minimized

## Coding Flow

### Editor: **Neovim**

*   `nvim` packaged via `mnw` with Lua config + custom plugin loadout
*   LSPs + Treesitter ensure smooth coding
*   `telescope` for efficient fuzzy-finding
*   Event-driven live theme reload via `vim.uv.new_fs_event()`

### Project Management

*   Git is exclusively used, hosted on my personal Forgejo instance (`git.gurjaka.dev`) with a native Actions runner.
*   `lazygit` for commits and merges.
*   Nix flake-based repositories for all projects, avoiding external package managers and clutter.

## Terminal Usage

*   **Foot** is used as the terminal emulator, offering minimalism, speed, and thematic consistency with live OSC sequence updates.
*   Scripts located in `modules/feats/scripts/` automate routine tasks.
*   Aliases are displayed via the `showalias` command for clarity.

## Favorite Commands

| Command / Alias | Description                                               |
| :---            | :---                                                      |
| `os`            | `nh os switch ~/dotfiles` for instant system rebuild     |
| `toggle-theme`  | Interactive Fuzzel theme switcher via `nati switch`       |
| `wallrandom`    | Animated wallpaper randomizer with `awww`                 |
| `garbage`       | `nh clean all` for a deep system clean                    |
| `fetch`         | `fastfetch` for displaying system information             |
| `ns`            | `nix-shell --command fish -p` for temporary environments  |
| `cd`            | `z` for rapid directory changes                           |
| `conf`          | Quick jump to the dotfiles directory                      |


## Autostarted Stuff

*   Qtile + Wayland environment & session binding
*   Blueman applet for Bluetooth device management
*   Udiskie for automounting removable storage
*   Flameshot for screenshots
*   MPD integration (`mpDris2`, `mpd-notify`)
*   Foot terminal server (`foot --server`)
*   `awww-daemon` and `wallrandom` for dynamic wallpapers
*   SwayNC for notification management

## Philosophy

"This setup prioritizes maintainability rather than chasing pure minimalism."

Everything is designed to be fast, lean, and distraction-free.
Nix manages the environment, allowing focus on the workflow.

