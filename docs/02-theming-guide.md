# Nati Dynamic Theming Architecture

This repository uses [Nati](https://codeberg.org/gurjaka/nati) as its dynamic, zero-rebuild runtime theming engine, paired with curated color palettes and theme definitions from [Juna](https://codeberg.org/juna-lab/juna).

## Overview: Why Nati?

In traditional NixOS and Home Manager setups, changing a system colorscheme requires modifying `flake.nix`, rebuilding the system, or running `home-manager switch`. This takes tens of seconds and disrupts workflow.

**Nati eliminates this friction completely:**
* **Instant, Zero-Rebuild Switching**: Themes switch in milliseconds at runtime without running `nixos-rebuild` or restarting graphical sessions.
* **Unified Declarative Module**: Configured via native NixOS module (`inputs.nati.nixosModules.default`).
* **Runtime Directory**: Generates active theme configurations into `$XDG_RUNTIME_DIR/nati/`.
* **Live In-Process Reloading**: Executes per-application `onSwitch` hooks to reload colors on the fly via IPC, signals, and filesystem events.

## Changing Themes (`toggle-theme`)

To switch themes interactively, run:

```bash
toggle-theme
```

Or trigger it from your window manager keybinding.

### What happens when you switch:
1. `toggle-theme` presents an interactive [Fuzzel](https://codeberg.org/dnkl/fuzzel) dmenu populated with all available themes (Nord, Everforest, Kanagawa, Gruvbox, Catppuccin, Rose-Pine, TokyoNight, Solarized, etc.).
2. Calling `nati switch <themename>` updates runtime configuration files in `$XDG_RUNTIME_DIR/nati/`.
3. Nati triggers all configured `onSwitch` hooks for your applications simultaneously.
4. Neovim automatically updates its colorscheme via an event-driven watcher.
5. The `wallrandom` script smoothly transitions the desktop wallpaper using `awww`.
6. A desktop notification confirms the theme change.

## ⚡ Live Reload Mechanics Per Application

| Application | Reload Mechanism | Details |
| :--- | :--- | :--- |
| **Neovim** | `vim.uv.new_fs_event()` | Event-driven watcher on `~/.local/theme/.theme_name_nvim`. Detects atomic file replacement with zero polling overhead. Supports manual `:ReloadTheme`. |
| **Foot Terminal** | Dynamic PTY OSC Sequences | Generates terminal OSC color escape sequences (`\033]10;...`, `\033]4;...`) and injects them directly into active `/dev/pts/*` PIDs of running Foot instances. |
| **Qtile** | IPC Config Reload | Runs `qtile cmd-obj -o cmd -f reload_config`. The bar and widgets import colors dynamically from `$XDG_RUNTIME_DIR/nati/theme.py` via `theme_loader.py`. |
| **SwayNC** | Client IPC | Runs `swaync-client -rs` to reload notification center CSS. |
| **btop** | Process Signal | Sends `pkill -USR2` to running btop instances to reload `--themes-dir $XDG_RUNTIME_DIR/nati/`. |
| **Kitty** | Process Signal | Sends `pkill -USR1` to running Kitty instances. |
| **Wallpapers** | `wallrandom` + `awww` | Cycles a random wallpaper from `$XDG_RUNTIME_DIR/nati/wallpapers/` with an animated growth transition. |


## Declarative App Configuration (`wrapped/`)

Applications with theme support are defined under `wrapped/<app>.nix` as native NixOS sub-modules using `programs.nati.apps.<name>`.

View **Nati** documentation [here](https://nati.gurjaka.dev/).

### Example App Specification:
```nix
{
  pkgs,
  lib,
  ...
}: {
  programs.nati.apps.foot = {
    enable = true;

    # Wrapper that adds runtime config flags
    wrapper = pkgs: wrapLib:
      wrapLib.wrapThemed {
        name = "foot";
        pkg = pkgs.foot;
        bin = "foot";
        configFile = "foot.ini";
      };

    # Config template evaluated against the active palette
    templates = palette: {
      "foot.ini" = {
        content = lib.generators.toINI {} {
          colors-dark = {
            foreground = palette.base05;
            background = palette.base00;
            # ...
          };
        };
      };
    };

    # Script executed automatically on theme switch
    onSwitch = ''
      # Shell script to reload colors in running instances
    '';
  };
}
```

## Configuring Themes and Palettes

The global theme configuration is set up in `modules/feats/theme/nati.nix`:
- `programs.nati.colorscheme = "nord";` sets the boot-time default colorscheme.
- Theme palettes and properties (GTK themes, icons, Neovim highlights, wallpapers) are imported from `junaAllThemes` and mapped into Nati's `themes` attribute set.
- Default cursors (`Nordzy-cursors`) and typography are managed centrally.
