# NixOS and Dotfiles Installation Guide

## Step 0: Base NixOS Installation

To begin, install a minimal NixOS setup by following the official guide below:
📚 **[NixOS Installation Guide](https://nixos.org/manual/nixos/stable/index.html#ch-installation)**

Once you're done and have rebooted into your system, proceed with the steps below.

## Step 1: Clone the Repository

Clone the repository to your system (the configuration now uses dynamically resolved paths, eliminating hardcoded home directories):

```bash
git clone https://codeberg.org/Gurjaka/Dotfiles.git ~/dotfiles
cd ~/dotfiles
```

## Step 2: Defining a Host

In the dendritic pattern, every host is a self-contained module under `modules/hosts/<hostname>/`.

1.  **Host Directory**: Create a new directory `modules/hosts/<hostname>/`.
2.  **Hardware**: Copy your `hardware-configuration.nix` into that folder.
3.  **Module Definition**: Create a `default.nix` in that folder. It defines `nixosConfigurations.<hostname>` for that host, importing modules from `self.nixosModules` and `inputs.nati.nixosModules.default`.
    *   Refer to [`modules/hosts/big-hat/default.nix`](https://codeberg.org/Gurjaka/dotfiles/src/branch/main/modules/hosts/big-hat/default.nix) for a complete example.
4.  **Registration**: Thanks to `import-tree`, you don't need to manually register the host in the root `flake.nix`. Just adding the file to the tree is enough!

## Step 3: Defining User & Host Specs

User and environment settings are declared through `hostSpec` and passed to modules via `specialArgs`:

1.  **Host Specs**: Specify `username`, `userEmail`, `userGit`, `shell`, and font preferences in the `hostSpec` block within your host's `default.nix`.
2.  **User Configuration**: Manage user settings, groups, and packages natively in `modules/hosts/<hostname>/configuration.nix`.
3.  **Applications & Wrappers**: Include wrapped application modules from `wrapped/*.nix` (such as `foot`, `btop`, `qtile`, `librewolf`, `swaync`) directly in your host's `configuration.nix`.

## Step 4: Apply Configuration

**Note:** Nix Flakes only see files tracked by Git. If you added a new directory under `modules/`, run `git add .` first.

```bash
# Apply System & User Configuration (single command, no Home Manager needed!)
sudo nixos-rebuild switch --flake .#big-hat

# Or using nh:
nh os switch .
```

## Step 5: Browser Configuration (Librewolf & Parfait)

Browsing is managed declaratively via [Librewolf](https://librewolf.net/) bundled with the custom **[Parfait](https://github.com/reizumii/parfait)** CSS theme assets (`modules/feats/desktop/parfait/`). Unlike traditional browser setups, everything from policies to userChrome and userContent CSS is configured out of the box with zero manual browser bootstrapping needed.

## Step 6: Secrets with agenix

If you are using secrets (like API tokens, SSH keys, etc.), your dotfiles may include a `secrets/` directory managed via [agenix](https://github.com/ryantm/agenix).

## Step 7: Confirm Everything Works

After setup, verify the following:

* Theme applied (defaulting to Nord, managed at runtime by Nati)
* Qtile working with custom bar + widgets and wlroots animations
* Terminal (Foot) themed with instant OSC color sequence hot-reloading
* Fish or Bash shell initialized properly
* Notification daemon (`SwayNC`) running on Wayland
* Neovim (`mnw`) opens with correct LSPs and event-driven `fs_event` live theme reloading
* Scripts and aliases available in terminal (`toggle-theme`, `wallrandom`, `showalias`, `os`)

If any issues arise, attempt to rebuild the configuration. For missing permissions, verify user settings in secrets or `flake.nix`.
