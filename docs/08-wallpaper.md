# Wallpaper Integration

This project integrates the **Nati theming system** for dynamic wallpaper management. Nati links curated wallpaper sets matched to each color scheme directly into the runtime environment, providing a cohesive aesthetic where wallpapers automatically complement the chosen system theme.

## Dynamic Wallpaper Switching (`wallrandom`)

The `wallrandom` script dynamically selects and applies wallpapers based on the active theme, utilizing [`awww`](https://codeberg.org/LGFae/awww) for smooth, animated transitions.

The script is defined in [`modules/feats/scripts/_wallrandom.nix`](https://codeberg.org/Gurjaka/dotfiles/src/branch/main/modules/feats/scripts/_wallrandom.nix) and works as follows:

*   Accesses theme wallpapers provided at runtime in `$XDG_RUNTIME_DIR/nati/wallpapers/<current-theme>`.
*   Picks a random wallpaper from the theme-matched directory (supporting `.jpg`, `.jpeg`, `.png`, `.webp`).
*   Ensures the `awww-daemon` is active.
*   Applies the image with a fluid 165 FPS animated transition (`--transition-type grow --transition-duration 1`).
*   Triggered automatically upon theme switching via `toggle-theme`.

## Usage

Once `wallrandom` is in your `$PATH`, just run:

```bash
wallrandom
```

You can bind this script to a keyboard shortcut in Qtile to cycle through wallpapers within the current theme palette on demand.
