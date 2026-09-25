# Qtile Window Manager

This document describes the Qtile window manager configuration, a dynamic tiling window manager written in Python. It has been extensively customized for optimal performance with Wayland and NixOS, integrating seamlessly with the Nati runtime theming system to provide a consistent and dynamic visual experience.

## Why Qtile?

-   **Python-powered**: Easily extensible and customizable.
-   **Wayland backend**: Built against the `github:gurjaka/qtile/animations-wlroots` branch with native wlroots animations, offering fluid rendering, enhanced security, and low latency.
-   **Keyboard-centric**: Designed for complete keyboard control, promoting speed and focus.
-   **Dynamic tiling**: Windows automatically arranged for maximum efficiency.

## Key Config Details

### Mod Key and Core Applications
- `mod4` (Super/Windows key) as the main modifier.
- Terminal: `footclient`.
- Browser: `librewolf`.
- Launcher: `fuzzel` for app launching.
- File manager: `thunar`.
- Editor: `nvim` inside `footclient`.
- Notification center: `swaync-client`.

### Autostart Hooks

On startup, the configuration imports environment variables and launches essential services:

-   `systemctl --user import-environment` & session binding
-   `blueman-applet` — Bluetooth tray applet for device management
-   `udiskie` — Automatic mounting daemon for removable media
-   `flameshot` — Screenshot utility
-   `mpDris2` & `mpd-notify` — MPD media player controls and track notifications

**Wayland-specific services:**

-   `foot --server` — Wayland-native Foot terminal server
-   `awww-daemon` & `wallrandom` — Animated wallpaper daemon and theme-synced wallpaper randomizer
-   `swaync` — SwayNotificationCenter notification daemon

### Fullscreen Rules

Certain applications like `flameshot` automatically open fullscreen to avoid interruptions.

## Keybindings Breakdown

- Navigation: `mod + h/j/k/l` to move focus left/down/up/right.
- Window shuffle: `mod + shift + h/j/k/l` moves windows around.
- Resize: `mod + ctrl + j/k` to shrink or grow windows.
- Toggle fullscreen: `mod + f`.
- Toggle floating: `mod + shift + space`.
- Spawn terminal, browser, launcher, file manager, editor, with easy combos.
- Volume, brightness, media keys mapped for quick control.


## Groups & Workspaces

- Numeric groups `0-9` plus a scratchpad with dropdowns for Music (`rmpc`) and terminal.
- Specific matching rules send apps to designated groups automatically:
  - Browsers (Firefox, Vivaldi, Librewolf, Brave) go to group 2.
  - Obsidian notes app to group 4.
  - Discord to group 9.
  - Steam to group 0.

- Keybindings let you switch groups or move windows between them.

## Layouts

-   **MonadTall** for tiling — clean and efficient vertical stacking.
-   **Max** for fullscreen applications.

## Widgets & Bar
 
- Stylish powerline decorations with custom colors matching the active theme.
- Shows current group, layout, window name, search box, system tray, memory, battery (on laptop), volume, keyboard layout, and clock.
- Dynamic theme loading: Qtile imports its palette from `$XDG_RUNTIME_DIR/nati/theme.py` via `theme_loader.py`. When `toggle-theme` runs, Nati executes `qtile cmd-obj -o cmd -f reload_config` to reload the bar and widget aesthetics instantly with zero restart.
- Interactive logo that opens the NixOS Wiki on click.

## Mouse Controls

- Drag floating windows with `mod + left-click` or resize with `mod + right-click`.
- Note: `bring_front_click` is disabled to prevent accidental window raising on click. Bring window to front manually or with `mod + middle-click`.

## Additional Config

- Wayland input settings tuned for flat acceleration profiles.
- Custom cursor theme `Nordzy-cursors`.
- `wmname` set to `QTILE` for Java UI compatibility.
