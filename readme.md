<div align="center">

<img alt="Nix-Snowflake" src="assets/nix-snowflake.svg" width="120px"/>

# <samp>Gurjaka's Dotfiles</samp>

### <samp>Welcome to my NixOS Dotfiles repository! Here, you'll find my personal configuration files for NixOS, tailored to create an efficient and productive development environment.</samp>

> [!WARNING]
> Main development happens on [Codeberg](https://codeberg.org/Gurjaka/dotfiles). There is a read-only mirror on [GitHub](https://github.com/Gurjaka/Dotfiles).

---

<p align="center">
<a href="https://dotfiles.gurjaka.dev" target="_blank">📚 View Documentation</a>
</p>

---

<img alt="Repository Banner" src="assets/banner.jpg" width="900px">
<img alt="Qtile window manager base" src="assets/qtile_base.png" width="900px">
</div>

## <samp>🔧 Installation & Setup</samp>

### <samp>I. Clone the Repository</samp>

Clone the repository to your system (the configuration uses dynamically resolved paths, so it's not strictly bound to `~/dotfiles`, but it's recommended):

```bash
git clone https://codeberg.org/Gurjaka/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

### <samp>II. Defining a Host</samp>

Every host is a self-contained module under `modules/hosts/<hostname>/`.

1.  **Hardware**: Place your `hardware-configuration.nix` in the host directory.
2.  **Configuration**: Create or edit `modules/hosts/<hostname>/default.nix` to define your `nixosConfigurations.<hostname>`. It automatically integrates into the flake.
3.  **Modules**: Toggle features by importing from `self.nixosModules` and `inputs.nati.nixosModules.default`.

### <samp>III. Defining a User & Applications</samp>

User settings and package configurations are handled cleanly without Home Manager:

1.  **Identity**: Update the `hostSpec` block in `modules/hosts/<hostname>/default.nix` with your username, email, git username, and preferred shell.
2.  **User Configuration**: Configure user properties directly in `modules/hosts/<hostname>/configuration.nix`.
3.  **Applications & Wrappers**: Applications are declaratively managed through native NixOS modules and portable wrappers in `wrapped/` via `programs.nati.apps.<name>`.

### <samp>IV. Apply Configuration</samp>

**Note:** Nix Flakes only see files tracked by Git. Run `git add .` if you added new files.

```bash
# Apply System & User Configuration
sudo nixos-rebuild switch --flake .#hostname

# Or using nh helper:
nh os switch .
```

## 📑 <samp>DETAILS</samp>

<img alt="Qtile floatting" src="assets/qtile_floating.png" width="400px" align="right"/>

### <samp>System & Core</samp>

- **OS**: [NixOS](https://nixos.org/)
- **Window Manager**: [Qtile](https://www.qtile.org) (Wayland, with native wlroots animations)
- **Kernel**: [Zen](https://github.com/zen-kernel/zen-kernel) / [CachyOS](https://github.com/xddxdd/nix-cachyos-kernel)
- **Shell**: [Fish](https://fishshell.com/) / [Bash](https://www.gnu.org/software/bash/)
- **Notifier**: [SwayNC](https://github.com/ErikReider/SwayNotificationCenter)

### <samp>Desktop Applications</samp>

<img alt="Qtile tilling" src="assets/qtile_tiling.png" width="400px" align="right"/>

- **Browser**: [Librewolf](https://librewolf.net/) (declaratively styled with Parfait theme assets)
- **File Manager**: [Thunar](https://docs.xfce.org/xfce/thunar/start)
- **PDF Viewer**: [Zathura](https://pwmt.org/projects/zathura/)
- **Media Player**: [mpv](https://mpv.io/) / [rmpc](https://github.com/mierak/rmpc)
- **Image Viewer**: [imv](https://sr.ht/~exec64/imv/)
- **Application Launcher**: [Fuzzel](https://codeberg.org/dnkl/fuzzel)

### <samp>CLI Tools</samp>

<img alt="Qtile floatting2" src="assets/qtile_floating2.png" width="400px" align="right"/>

- **Editor**: [Neovim](https://neovim.io/) (packaged via [mnw](https://github.com/Gerg-L/mnw), event-driven live theme reload)
- **Terminal**: [Foot](https://codeberg.org/dnkl/foot) (Wayland-native, live OSC color sequence updates)
- **File Manager**: [Yazi](https://yazi-rs.github.io/)

<br><br><br>
## 🎨 <samp>Theming with Nati</samp>

<div align="center">
<table align="center">
  <tr>
    <td align="center">
      <samp>
        These dotfiles are Nord-centric by default,
        leveraging the <a href="https://codeberg.org/gurjaka/nati">Nati runtime theming engine</a>
        powered by curated <a href="https://codeberg.org/Gurjaka/juna">Juna palettes</a>.
        Theme switching is zero-rebuild and instantaneous across all running applications:
        Neovim watches theme files via filesystem events (<code>fs_event</code>),
        Foot receives dynamic OSC color escape sequences,
        Qtile reloads its bar via IPC, SwayNC reloads styles,
        and wallpapers animate seamlessly with <code>wallrandom</code> and <code>awww</code>.
      </samp>
    </td>
  </tr>
</table>
</div>

<div align="center">
  <img alt="Theme switching demo" src="assets/theme_switch.gif" width="700px">
</div>

Run `toggle-theme` anywhere in your terminal or window manager to pick a theme on the fly. For more details on how to configure and extend themes, please refer to the <a href="https://dotfiles.gurjaka.dev/theming-guide.html">theming guide</a>.

<p align="center">
  <picture>
    <source srcset="https://raw.githubusercontent.com/nordtheme/assets/main/static/images/elements/separators/iceberg/footer/dark/spaced.svg?sanitize=true" width="100%" media="(prefers-color-scheme: light), (prefers-color-scheme: no-preference)" />
    <source srcset="https://raw.githubusercontent.com/nordtheme/assets/main/static/images/elements/separators/iceberg/footer/light/spaced.svg?sanitize=true" width="100%" media="(prefers-color-scheme: dark)" />
    <img src="https://raw.githubusercontent.com/nordtheme/assets/main/static/images/elements/separators/iceberg/footer/dark/spaced.svg?sanitize=true" width="100%" />
  </picture>
</p>
