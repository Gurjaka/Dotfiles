# 🗺️ Roadmap & Design Guide: Scaling Gurjaka's Dotfiles

Welcome to your roadmap! This guide details the complete plans, blueprints, architectural patterns, and code scripts for the improvements we discussed. You can use these sections to implement the changes at your own pace.

---

## 📋 Table of Contents
1. [Phase 1: Dual-Mode Interactive Installer (Blueprint & Code)](#phase-1-dual-mode-interactive-installer-blueprint--code)
2. [Phase 2: Host Spec Parameterization & Abstraction](#phase-2-host-spec-parameterization--abstraction)
3. [Phase 3: Decoupling Public vs. Local Dev Inputs](#phase-3-decoupling-public-vs-local-dev-inputs)
4. [Phase 4: Visual Polish & Popularity Blueprint](#phase-4-visual-polish--popularity-blueprint)

---

## Phase 1: Dual-Mode Interactive Installer (Blueprint & Code)

Exposing an interactive, intelligent bootstrapping script directly as a flake app allows newcomers to run a single command (e.g., `nix run github:yourname/dotfiles#installer`) to fully partition, format, configure, and install your system.

### 🛠️ Flake Integration Blueprint
Add a new script file inside `modules/feats/scripts/installer.nix`. Thanks to the **Dendritic Pattern** and `import-tree`, this file is automatically picked up!

```nix
# modules/feats/scripts/installer.nix
{
  self,
  inputs,
  ...
}: {
  perSystem = {pkgs, ...}: let
    installerScript = pkgs.writeShellScriptBin "installer" ''
      # [Paste Bash Code Below Into This Script Block]
    '';
  in {
    packages.installer = installerScript;

    apps.installer = {
      type = "app";
      program = "${installerScript}/bin/installer";
    };
  };
}
```

Once added to git, anyone can run it using:
```bash
nix run .#installer
```

---

### 📜 Complete Bash Installer Script
Here is the fully featured Bash implementation that:
1. Detects whether it is running on a **Live ISO** (Fresh Install) or a **Pre-Installed NixOS** system (Migration/Setup).
2. Provides guided partitioning, formatting, and Btrfs subvolume layout alignment (with compression).
3. Prompts for personal preferences (user, host, shell, timezone, git details) and writes them dynamically to the host module.
4. Performs a full `nixos-install` on the target mounts.

```bash
#!/usr/bin/env bash
set -euo pipefail

# Export basic utilities path
export PATH="${pkgs.lib.makeBinPath (with pkgs; [
  git btrfs-progs util-linux parted gnused gnugrep coreutils
])}:$PATH"

# Color formatting
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
BOLD='\033[1m'
RESET='\033[0m'

info() { echo -e "${BLUE}${BOLD}[INFO]${RESET} $1"; }
success() { echo -e "${GREEN}${BOLD}[SUCCESS]${RESET} ${BOLD}$1${RESET}"; }
warn() { echo -e "${YELLOW}${BOLD}[WARN]${RESET} $1"; }
error() { echo -e "${RED}${BOLD}[ERROR]${RESET} $1"; }
ask() { echo -e -n "${CYAN}${BOLD}[INPUT]${RESET} $1 "; }

clear_screen() {
    clear
    echo -e "${MAGENTA}${BOLD}"
    echo "=========================================================="
    echo "         Gurjaka's NixOS + Qtile Installation Wizard       "
    echo "=========================================================="
    echo -e "${RESET}"
}

# NixOS platform check
if [ ! -f /etc/os-release ] || ! grep -qi nixos /etc/os-release; then
    error "This installer must be executed on a NixOS environment."
    exit 1
fi

# Detect Live ISO vs Installed System
if [ -f /run/current-system/sw/bin/nixos-install ] || [ -f /run/current-system/sw/bin/nixos-enter ]; then
    IS_LIVE_ISO=true
else
    IS_LIVE_ISO=false
fi

run_live_iso_installer() {
    clear_screen
    info "Environment Detected: NixOS Live ISO (Fresh Installation)"
    echo "This script will guide you through partitioning, mounting,"
    echo "generating a hardware configuration, and applying your dotfiles."
    echo

    # Step 1: Partitions & Disk Selection
    info "Available physical storage devices:"
    lsblk -d -n -o NAME,SIZE,TYPE,MODEL | grep -v "loop" | grep -v "rom" || true
    echo

    local disk=""
    while [ -z "$disk" ]; do
        ask "Select drive to partition (e.g., sda, nvme0n1):"
        read -r disk
    done

    local disk_path="/dev/$disk"
    if [ ! -b "$disk_path" ]; then
        error "$disk_path is not a valid block device."
        exit 1
    fi

    ask "Would you like to partition $disk_path with cfdisk? (y/n):"
    read -r opt_part
    if [[ "$opt_part" =~ ^[Yy]$ ]]; then
        cfdisk "$disk_path"
    fi

    echo
    info "Select target installation partitions:"
    lsblk "$disk_path"
    echo

    local boot_part=""
    while [ -z "$boot_part" ]; do
        ask "Enter Boot (EFI) partition path (e.g., /dev/sda1):"
        read -r boot_part
    done

    local root_part=""
    while [ -z "$root_part" ]; do
        ask "Enter Root partition path (e.g., /dev/sda2):"
        read -r root_part
    done

    if [ ! -b "$boot_part" ] || [ ! -b "$root_part" ]; then
        error "One or more partitions could not be resolved."
        exit 1
    fi

    # Choose Filesystem
    echo
    info "Choose target Root filesystem:"
    echo "1) Btrfs (Recommended - enables subvolumes & compression)"
    echo "2) Ext4 (Standard flat layout)"
    ask "Select choice (1-2):"
    read -r fs_choice

    warn "ALL DATA ON $boot_part AND $root_part WILL BE WIPED PERMANENTLY!"
    ask "Type 'yes' to proceed with formatting:"
    read -r confirm
    if [ "$confirm" != "yes" ]; then
        info "Formatting cancelled."
        exit 0
    fi

    # Format boot
    info "Formatting Boot Partition ($boot_part) as FAT32..."
    mkfs.vfat -F 32 -n boot "$boot_part"

    # Format Root
    if [ "$fs_choice" = "1" ]; then
        info "Formatting Root Partition ($root_part) as Btrfs..."
        mkfs.btrfs -L nixos -f "$root_part"

        info "Creating Btrfs subvolumes (@, @home, @nix)..."
        mount "$root_part" /mnt
        btrfs subvolume create /mnt/@
        btrfs subvolume create /mnt/@home
        btrfs subvolume create /mnt/@nix
        umount /mnt

        info "Mounting subvolumes with optimizations..."
        mount -o noatime,compress=zstd,subvol=@ "$root_part" /mnt
        mkdir -p /mnt/{home,nix,boot}
        mount -o noatime,compress=zstd,subvol=@home "$root_part" /mnt/home
        mount -o noatime,compress=zstd,subvol=@nix "$root_part" /mnt/nix
    else
        info "Formatting Root Partition ($root_part) as Ext4..."
        mkfs.ext4 -L nixos -F "$root_part"
        mount "$root_part" /mnt
        mkdir -p /mnt/boot
    fi

    info "Mounting Boot Partition..."
    mount "$boot_part" /mnt/boot

    # Step 2: Generate Hardware Config
    info "Generating hardware-configuration.nix..."
    mkdir -p /mnt/etc/nixos
    nixos-generate-config --root /mnt

    # Step 3: Collect Identity Details
    echo
    info "Let's set up your personal environment details:"
    local username=""
    while [ -z "$username" ]; do
        ask "Enter your desired username (e.g., alice):"
        read -r username
    done

    local hostname=""
    while [ -z "$hostname" ]; do
        ask "Enter your desired hostname (e.g., big-hat):"
        read -r hostname
    done

    local git_name=""
    ask "Enter your Git display name (e.g., Alice Dev):"
    read -r git_name

    local git_email=""
    ask "Enter your Git email:"
    read -r git_email

    local user_shell="fish"
    ask "Enter shell choice (fish/bash/zsh) [default: fish]:"
    read -r sel_shell
    if [ -n "$sel_shell" ]; then user_shell="$sel_shell"; fi

    local timezone="Asia/Tbilisi"
    ask "Enter timezone (e.g., Europe/London) [default: Asia/Tbilisi]:"
    read -r sel_tz
    if [ -n "$sel_tz" ]; then timezone="$sel_tz"; fi

    # Step 4: Clone Dotfiles & Bootstrap Host
    local target_home="/mnt/home/$username"
    local target_dotfiles="$target_home/dotfiles"

    info "Cloning dotfiles repository to $target_dotfiles..."
    mkdir -p "$target_home"
    git clone https://codeberg.org/Gurjaka/dotfiles.git "$target_dotfiles"

    local host_dir="$target_dotfiles/modules/hosts/$hostname"
    if [ "$hostname" != "big-hat" ]; then
        info "Cloning template configurations from 'big-hat' to '$hostname'..."
        cp -r "$target_dotfiles/modules/hosts/big-hat" "$host_dir"
    fi

    info "Placing your custom hardware configuration inside the host folder..."
    cp /mnt/etc/nixos/hardware-configuration.nix "$host_dir/hardware-configuration.nix"

    # Perform Sed-Replacements to dynamic-fit specs
    info "Adapting configuration values..."
    sed -i "s/hostname = \"[^\"]*\";/hostname = \"$hostname\";/g" "$host_dir/default.nix"
    sed -i "s/homePath = \"\/home\/[^\"]*\";/homePath = \"\/home\/$username\";/g" "$host_dir/default.nix"
    
    if [ -n "$git_name" ]; then
        sed -i "s/userGit = \"[^\"]*\";/userGit = \"$git_name\";/g" "$host_dir/default.nix"
    fi
    if [ -n "$git_email" ]; then
        sed -i "s/userEmail = \"[^\"]*\";/userEmail = \"$git_email\";/g" "$host_dir/default.nix"
    fi
    sed -i "s/shell = \"[^\"]*\";/shell = \"$user_shell\";/g" "$host_dir/default.nix"

    sed -i "s/users\.users\.gurami/users.users.$username/g" "$host_dir/configuration.nix"
    sed -i "s/time\.timeZone = \"[^\"]*\";/time.timeZone = \"$timezone\";/g" "$host_dir/configuration.nix"
    sed -i "s/shell = pkgs\.[a-zA-Z]*/shell = pkgs.$user_shell/g" "$host_dir/configuration.nix"

    # Disable Btrfs optimizations if Ext4 was chosen
    if [ "$fs_choice" != "1" ]; then
        sed -i "s/^\([[:space:]]*\)btrfs/\1# btrfs/g" "$host_dir/default.nix"
    fi

    # Step 5: Execute Rebuild
    info "Kicking off the NixOS system installation..."
    nixos-install --root /mnt --flake "$target_dotfiles#$hostname"

    info "Adjusting user home folder permissions..."
    nixos-enter --root /mnt --command "chown -R $username:users /home/$username"

    success "Your new NixOS desktop is ready!"
    ask "Reboot now? (y/n):"
    read -r reboot_choice
    if [[ "$reboot_choice" =~ ^[Yy]$ ]]; then
        reboot
    fi
}

run_installed_system_installer() {
    clear_screen
    info "Environment Detected: Already Installed NixOS System"
    echo "What action would you like to perform?"
    echo "1) Import this hardware config into a new host module"
    echo "2) Apply and switch to an existing host"
    echo "3) Clean format Nix files (nix fmt)"
    ask "Choose option (1-3):"
    read -r choice

    case "$choice" in
        1)
            local root_dir
            root_dir=$(pwd)
            if [ ! -f "$root_dir/flake.nix" ]; then
                error "Please run this script from the root of your dotfiles clone."
                exit 1
            fi

            ask "Enter a name for your custom host (e.g., office-pc):"
            read -r hostname
            if [ -z "$hostname" ]; then
                error "Hostname cannot be empty."
                exit 1
            fi

            local host_dir="$root_dir/modules/hosts/$hostname"
            if [ -d "$host_dir" ]; then
                warn "Host directory already exists. Overwrite? (y/n):"
                read -r overwrite
                if [[ ! "$overwrite" =~ ^[Yy]$ ]]; then exit 0; fi
                rm -rf "$host_dir"
            fi

            info "Generating hardware-configuration.nix..."
            mkdir -p /tmp/nixos-gen
            sudo nixos-generate-config --dir /tmp/nixos-gen

            info "Copying big-hat config layout..."
            cp -r "$root_dir/modules/hosts/big-hat" "$host_dir"
            cp /tmp/nixos-gen/hardware-configuration.nix "$host_dir/hardware-configuration.nix"
            rm -rf /tmp/nixos-gen

            local current_user
            current_user=$(whoami)

            info "Substituting usernames..."
            sed -i "s/hostname = \"[^\"]*\";/hostname = \"$hostname\";/g" "$host_dir/default.nix"
            sed -i "s/homePath = \"\/home\/[^\"]*\";/homePath = \"\/home\/$current_user\";/g" "$host_dir/default.nix"
            sed -i "s/users\.users\.gurami/users.users.$current_user/g" "$host_dir/configuration.nix"

            info "Adding new files to git..."
            git add "$host_dir"

            success "Custom host '$hostname' generated under modules/hosts/$hostname"
            ask "Would you like to build and switch to this host now? (y/n):"
            read -r switch_now
            if [[ "$switch_now" =~ ^[Yy]$ ]]; then
                sudo nixos-rebuild switch --flake ".#$hostname"
                nix run home-manager -- switch --flake ".#$hostname"
                success "Deployment finished!"
            fi
            ;;
        2)
            local root_dir
            root_dir=$(pwd)
            if [ ! -f "$root_dir/flake.nix" ]; then
                error "Please run this script from the root of your dotfiles clone."
                exit 1
            fi

            info "Available hosts in repository:"
            ls -1 "$root_dir/modules/hosts/"
            echo

            ask "Enter the name of the host configuration to apply:"
            read -r hostname
            if [ -z "$hostname" ] || [ ! -d "$root_dir/modules/hosts/$hostname" ]; then
                error "Host configuration not found."
                exit 1
            fi

            sudo nixos-rebuild switch --flake ".#$hostname"
            nix run home-manager -- switch --flake ".#$hostname"
            success "Host '$hostname' applied successfully."
            ;;
        3)
            nix fmt
            success "Formatting complete."
            ;;
        *)
            error "Invalid choice."
            exit 1
            ;;
    esac
}

# Main routing logic
if [ "$EUID" -ne 0 ] && [ "$IS_LIVE_ISO" = "true" ]; then
    error "You must run this command using sudo when on a Live ISO."
    exit 1
fi

if [ "$IS_LIVE_ISO" = "true" ]; then
    run_live_iso_installer
else
    run_installed_system_installer
fi
```

---

## Phase 2: Host Spec Parameterization & Abstraction

To keep your current host configurations (`big-hat`, `solaire`, `griggs`) as clean, readable static examples, but still abstract user settings dynamically so they are easy to adopt, you can pass custom host attributes through `specialArgs` and `extraSpecialArgs`.

### 🎛️ The Setup: Passing Options via SpecialArgs
In a host's `default.nix` (e.g., `modules/hosts/big-hat/default.nix`), you pass variables in `hostSpec` down to NixOS modules and Home Manager modules:

```nix
# modules/hosts/big-hat/default.nix
let
  hostSpec = rec {
    hostname = "big-hat";
    username = "gurami";  # <-- Keep this explicit for reference!
    homePath = "/home/${username}";
    flakePath = "${homePath}/dotfiles";
    font = "JetBrainsMono Nerd Font";
    userEmail = "esartia.gurika@gmail.com";
    userGit = "Gurjaka";
    shell = "fish";
    timezone = "Asia/Tbilisi";
    locale = "en_US.UTF-8";
  };
in {
  nixosConfigurations.big-hat = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = hostSpec; # Passed down to all NixOS module inputs
    modules = with self.nixosModules; [ ... ];
  };
  homeConfigurations.big-hat = inputs.home-manager.lib.homeManagerConfiguration {
    extraSpecialArgs = hostSpec; # Passed down to all Home Manager module inputs
    pkgs = inputs.nixpkgs.legacyPackages."x86_64-linux";
    modules = with self.homeModules; [ ... ];
  };
}
```

### 🧬 Example: Adapting System-Wide Config
Inside `modules/hosts/big-hat/configuration.nix`, instead of hardcoding names and timezones, you can destructure them dynamically from the inputs:

```nix
# modules/hosts/big-hat/configuration.nix
{
  self,
  inputs,
  pkgs,
  config,
  lib,
  username,    # Destructured from specialArgs
  timezone,    # Destructured from specialArgs
  locale,      # Destructured from specialArgs
  shell,       # Destructured from specialArgs
  ...
}: {
  imports = [
    self.nixosModules.big-hat-hardware
    inputs.agenix.nixosModules.default
  ];

  time.timeZone = timezone;
  i18n.defaultLocale = locale;

  users.users.${username} = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "audio" "pipewire" "gamemode" ];
    shell = pkgs.${shell};
  };

  # ... rest of configuration remains unchanged
}
```

This ensures your files remain beautiful references, but they are fully configured via the single `hostSpec` let-block inside the host's `default.nix`!

---

## Phase 3: Decoupling Public vs. Local Dev Inputs

Since you are actively developing your custom theming library `juna`, your root `flake.nix` points to your local workspace:

```nix
# Local dev reference
juna = {
  url = "git+file:///home/gurami/dev/juna";
  inputs.nixpkgs.follows = "nixpkgs";
};
```

This blocks evaluation for anyone else cloning your repository. To solve this cleanly while maintaining a smooth development experience, consider these options:

### 💡 Option A: Dual-Branch Flow (Highly Recommended)
Maintain two clean branches in Git:
* `main` (Public): Set inputs to point to public Codeberg URLs.
  ```nix
  juna = {
    url = "git+https://codeberg.org/juna-lab/juna";
    inputs.nixpkgs.follows = "nixpkgs";
  };
  ```
* `development` (Local): Merge from `main` but keep local path overrides checked in. This keeps the public repository perfectly buildable at all times for your visitors.

### 💡 Option B: Lazy Flake Local Overrides
Alternatively, keep your inputs pointed to public Codeberg repositories in `flake.nix`, and when you want to test changes locally, override the input dynamically on the command-line:
```bash
sudo nixos-rebuild switch --override-input juna git+file:///home/gurami/dev/juna --flake .#big-hat
```
This requires no changes to `flake.nix` at all, keeping your code clean and publicly deployable while allowing you to develop locally on the fly!

---

## Phase 4: Visual Polish & Popularity Blueprint

To get your Codeberg repository some well-deserved recognition, star counts, and popularity within the NixOS and Wayland community, utilize this marketing blueprint:

### 🎨 1. High-Impact Animated Demonstration (The Hook)
* **Theme Swapper in Action:** Create an elegant, short, and highly optimized GIF or WebM (e.g., 5 seconds) demonstrating the Juna theming engine switching configurations in real-time.
* **What to Show:** Split-screen displaying a Neovim buffer, a terminal with btop, and your Qtile bar. Run `toggle-theme`, select *Everforest* or *Kanagawa*, and watch all components shift instantly together.
* Put this media directly at the very top of your `readme.md` so it immediately grabs attention.

### 📐 2. The Architectural Pitch (Dendritic Module Pattern)
Many NixOS developers struggle with massive, messy configurations. Promote your repository as a reference architecture.
* Add a **"Why this repo?"** section in the README.
* Highlight the **Dendritic Pattern** utilizing `import-tree` and `flake-parts`.
* Explain how visitors can fork your repo, drop a module into `modules/feats/` or create a folder under `modules/hosts/`, and have it registered instantly without modifying a single line of `flake.nix`.

### 🌐 3. Subreddit Showcasing
* Post screenshots of your setup on `/r/unixporn` showing your Qtile Wayland animations, neat widgets, and integrated theme switcher.
* Share a descriptive post on `/r/NixOS` explaining the `import-tree` dendritic layout. Developers love seeing novel, highly-maintainable layouts and will star your repo for template reference.

---
*(Created with ❄️ by Gemini CLI on Monday, August 24, 2026)*
