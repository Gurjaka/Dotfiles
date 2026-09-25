# Nix & Flakes

The entire system and user environment are declaratively managed with Nix, a powerful package manager and build system that provides reproducibility, reliability, and flexibility.

## Why Nix?

* **Declarative Configuration**
  All configurations, from system services to user applications, are defined in code, enabling effortless system rebuilding and rapid rollback of changes.

* **Reproducibility & Portability**
  The environment can be replicated identically on any Nix-enabled machine, ensuring consistent and streamlined setups.

* **Powerful Package Management**
  Nix isolates dependencies, allowing multiple versions of the same application or library without conflicts, thereby eliminating "dependency hell."

## Flake-Based Setup

This setup utilizes Nix flakes and [flake-parts](https://flake.parts/), a modern approach to managing Nix projects, offering:

*   **The Dendritic Pattern**: Leveraging [`import-tree`](https://github.com/vic/import-tree), the entire `modules/` directory is automatically scanned and imported. Every file is a self-contained module that adds its own logic to the flake.
*   **Dynamic Host Specs**: Host configurations don't rely on hardcoded paths. `homePath` and `flakePath` are dynamically resolved within each host's spec.
*   Immutable, version-controlled configurations.
*   Easy integration with GitHub and other sources.
*   Simplified sharing and updating of modules.

The `flake.nix` file serves as the root, orchestrating NixOS configurations, declarative program wrappers, and custom scripts through this modular tree.

## Native Modules & Program Wrappers Architecture

In previous iterations, user configurations were handled via Home Manager. While functional, managing two distinct state layers (NixOS and Home Manager) added friction, required dual rebuild steps, and slowed deployments.

**Home Manager has been completely replaced by native NixOS modules and program wrappers (`wrapped/`):**

*   **Unified Deployment**: A single `sudo nixos-rebuild switch --flake .#hostname` (or `nh os switch .`) provisions system services, user environments, dotfiles, and packages simultaneously.
*   **Declarative Program Wrappers**: Applications located in `wrapped/*.nix` (Foot, btop, Qtile, Librewolf, SwayNC, etc.) use `wrapLib` helpers (`wrapThemed`, `wrapProgram`) to inject custom command-line flags, environment variables, and runtime configuration paths.
*   **Runtime Theming Decoupling**: Rather than generating static config files in `$HOME`, wrapped apps read active configurations from `$XDG_RUNTIME_DIR/nati/`. This enables instantaneous theme switches without rebuilding the system.
*   **Neovim with mnw**: Neovim is packaged via `mnw`, bundling plugins, Treesitter grammars, and Lua/VimL configs directly into a self-contained derivation.

## What I Love About Nix

* Atomic upgrades and rollbacks prevent issues after updates.
* Effortless multi-machine synchronization with Git and flakes.
* Precise control over software versions and dependencies.
* Seamless integration with systemd, Wayland, and Wayland-native tools.

## TL;DR

Nix serves as the foundational element of this environment, enabling a reproducible, flexible, and fully declarative setup that can adapt to evolving requirements.
