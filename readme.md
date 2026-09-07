<div align="center">

<img alt="Nix-Snowflake" src="assets/nix-snowflake.svg" width="120px"/>

# <samp>Gurjaka's Dotfiles</samp>

### <samp>Welcome to my NixOS Dotfiles repository! Here, you'll find my personal configuration files for NixOS, tailored to create an efficient and productive development environment.</samp>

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
2.  **Configuration**: Create or edit `modules/hosts/<hostname>/default.nix` to define your system and home configurations. It automatically integrates into the flake.
3.  **Modules**: Toggle features by importing from `self.nixosModules` (for system) or `self.homeModules` (for user).

### <samp>III. Defining a User</samp>

User settings are managed within the host's `default.nix` via `homeConfigurations`.

1.  **Identity**: Update the `hostSpec` block with your email, git username, and preferred shell.
2.  **Features**: Add or remove modules in the `homeConfigurations` list to customize your environment.

### <samp>IV. Apply Configuration</samp>

**Note:** Nix Flakes only see files tracked by Git. Run `git add .` if you added new files.

```bash
# Apply System (NixOS)
sudo nixos-rebuild switch --flake .#hostname

# Apply User (Home Manager)
nix run home-manager -- switch --flake .#hostname
```

> Note: If your browser of choice is Vivaldi, you need to open Vivaldi atleast once to generate it's settings, and rebuild afterwards in order to apply preconfigured settings.

## 📑 <samp>DETAILS</samp>

<img alt="Qtile floatting" src="assets/qtile_floating.png" width="400px" align="right"/>

### <samp>System & Core</samp>

- **OS**: [NixOS](https://nixos.org/)
- **Window Manager**: [Qtile](https://www.qtile.org)
- **Kernel**: [Zen](https://github.com/zen-kernel/zen-kernel)
- **Shell**: [Fish](https://fishshell.com/)
- **Notifier**: [SwayNC](https://github.com/ErikReider/SwayNotificationCenter)

### <samp>Desktop Applications</samp>

<img alt="Qtile tilling" src="assets/qtile_tiling.png" width="400px" align="right"/>

- **Browser**: [Librewolf](https://librewolf.net/)
- **File Manager**: [Thunar](https://docs.xfce.org/xfce/thunar/start)
- **PDF Viewer**: [Zathura](https://pwmt.org/projects/zathura/)
- **Media Player**: [mpv](https://mpv.io/)
- **Image Viewer**: [imv](https://sr.ht/~exec64/imv/)
- **Application Launcher**: [Fuzzel](https://codeberg.org/dnkl/fuzzel)

### <samp>CLI Tools</samp>

<img alt="Qtile floatting2" src="assets/qtile_floating2.png" width="400px" align="right"/>

- **Editor**: [Neovim](https://neovim.io/)
- **Terminal**: [Foot](https://codeberg.org/dnkl/foot)
- **File Manager**: [Yazi](https://yazi-rs.github.io/)

<br><br><br>
## 🎨 <samp>Theming with Juna</samp>

<div align="center">
<table align="center">
  <tr>
    <td align="center">
      <samp>
        These dotfiles are Nord-centric by default,
        but leverage the powerful <a href="https://codeberg.org/Gurjaka/juna">Juna theming system</a>
        to provide dynamic and consistent theming across your entire setup.
        You can easily switch between a variety of available themes specified in Juna.
      </samp>
    </td>
  </tr>
</table>
</div>

<div align="center">
  <img alt="Theme switching demo" src="assets/theme_switch.gif" width="700px">
</div>

For more details on how to manage and switch themes, please refer to the <a href="https://dotfiles.gurjaka.dev/theming-guide.html">theming guide</a>.

<p align="center">
  <picture>
    <source srcset="https://raw.githubusercontent.com/nordtheme/assets/main/static/images/elements/separators/iceberg/footer/dark/spaced.svg?sanitize=true" width="100%" media="(prefers-color-scheme: light), (prefers-color-scheme: no-preference)" />
    <source srcset="https://raw.githubusercontent.com/nordtheme/assets/main/static/images/elements/separators/iceberg/footer/light/spaced.svg?sanitize=true" width="100%" media="(prefers-color-scheme: dark)" />
    <img src="https://raw.githubusercontent.com/nordtheme/assets/main/static/images/elements/separators/iceberg/footer/dark/spaced.svg?sanitize=true" width="100%" />
  </picture>
</p>
