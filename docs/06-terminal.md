# Terminal Setup

The terminal serves as the central command interface, offering a fast, minimal, and powerful environment specifically configured for Wayland and NixOS.

## Shells & Emulators

*   **Terminal Emulators**
    *   [Foot](https://codeberg.org/dnkl/foot): Primary Wayland-native terminal emulator, fast, minimal, and packaged with live OSC color sequence hot-reloading via Nati.
    *   [Ghostty](https://github.com/ghostty-org/ghostty): Modern, fast, GPU-accelerated terminal emulator.
    *   [Kitty](https://sw.kovidgoyal.net/kitty/): GPU-accelerated terminal wrapped with signal-based runtime theme reloading.

*   **Shells**
    *   [Fish shell](https://fishshell.com/): Default interactive shell, configured with modern completions, abbreviations, and interactive utilities.
    *   [Bash](https://www.gnu.org/software/bash/): Default POSIX shell for system scripts and fallback tasks.

## Configuration Highlights

*   **Wayland-First Approach**
    The terminal ecosystem is primarily designed for Wayland, providing smooth workflow and enhanced integration with modern Linux graphics stacks.

*   **Aliases & Scripts**
    *   A custom `showalias` alias lists all defined aliases for quick reference, promoting an efficient workflow.
    *   Numerous scripts automate daily tasks and system adjustments, transforming the terminal into a powerful toolkit.

*   **Prompt & UI**
    *   The prompt is powered by [Starship](https://starship.rs/), offering a fast, minimal, and informative display consistent across shells.
    *   Fonts: JetBrains Mono Nerd Font for clean and readable glyphs and icons.

*   **Clipboard & Clipboard Managers**
    *   Full integration with Wayland clipboard utilities (`wl-copy`, `wl-paste`) for seamless copy-paste in scripts and workflows.

## Visual & Accessibility

*   **Color Schemes & Dynamic Reloading**
    Consistency is managed by Nati. When switching themes, Foot automatically updates all active terminal buffers via OSC sequences (`\033]10;...`) written directly to child `/dev/pts/*` devices, avoiding any terminal restart.

*   **Fonts & Glyphs**
    JetBrains Mono Nerd Font provides ligatures (if using Kitty) and icons for an optimized coding experience.

*   **Smooth Scrolling & Input**
    Wayland-native terminals combined with the Fish shell offer seamless interaction.

## TL;DR

This configuration features fast, minimal, Wayland-native terminals with a custom alias system and powerful scripts, all optimized for productivity and aesthetics.

This setup provides a robust and efficient terminal environment.
