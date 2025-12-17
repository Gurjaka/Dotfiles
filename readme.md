<div align="center">

<img alt="Nix-Snowflake" src="docs/assets/nix-snowflake.svg" width="120px"/>

# <samp>Gurjaka's Dotfiles</samp>

### <samp>Welcome to my NixOS Dotfiles repository! Here, you'll find my personal configuration files for NixOS, tailored to create an efficient and productive development environment.</samp>

---

<p align="center">
<a href="https://gurjaka.codeberg.page/Dotfiles/" target="_blank">📚 View Documentation</a>
</p>

---

<img alt="Repository Banner" src="docs/assets/banner.png" width="900px">
<img alt="Qtile window manager base" src="docs/assets/qtile_base.png" width="900px">
</div>

## <samp>🔧 Installation</samp>

### ❄️  <samp>NixOS</samp>

`I` Clone the repository in home directory: 
```bash
git clone https://codeberg.org/Gurjaka/Dotfiles.git ~/
```

`II` Modify flake.nix to set Hostname, Username, and Drivers in `~/Dotfiles/flake.nix`

> Note: Don't forget to edit the appropriate settings such as username & hardware configuration
> You can use `cp /etc/nixos/hardware-configuration.nix ~/Dotfiles/nixos/`

`III` Rebuild your system (Change HOSTNAME/USERNAME): 
```bash
sudo nixos-rebuild switch --flake ~/Dotfiles#HOSTNAME # Apply system configuration

# Apply home configuration
nix run home-manager -- switch --flake ~/Dotfiles#USERNAME
```

> Note: If your browser of choice is Vivaldi, you need to open Vivaldi atleast once to generate it's settings, and rebuild afterwards in order to apply preconfigured settings

## 📑 <samp>DETAILS</samp>

<img alt="Qtile floatting" src="docs/assets/qtile_floating.png" width="400px" align="right"/>

### <samp>System & Core</samp>

- **OS**: [NixOS](https://nixos.org/)
- **Window Manager**: [Qtile](http://www.qtile.org)
- **Kernel**: [Zen](https://github.com/zen-kernel/zen-kernel) / [Xanmod](https://xanmod.org/)
- **Shell**: [Fish](https://fishshell.com/) & [Zsh](https://www.zsh.org/)
- **Notifier**: [SwayNC](https://github.com/ErikReider/SwayNotificationCenter)

### <samp>Desktop Applications</samp>

<img alt="Qtile tilling" src="docs/assets/qtile_tiling.png" width="400px" align="right"/>

- **Browser**: [Firefox](https://www.firefox.com/)
- **File Manager**: [Thunar](https://docs.xfce.org/xfce/thunar/start)
- **PDF Viewer**: [Zathura](https://pwmt.org/projects/zathura/)
- **Media Player**: [mpv](https://mpv.io/)
- **Image Viewer**: [Eye of GNOME](https://wiki.gnome.org/Apps/EyeOfGnome)
- **Application Launcher**: [Fuzzel](https://codeberg.org/dnkl/fuzzel)

### <samp>CLI Tools</samp>

<img alt="Qtile floatting2" src="docs/assets/qtile_floating2.png" width="400px" align="right"/>

- **Editor**: [Neovim](https://neovim.io/)
- **Terminal**: [Foot](https://codeberg.org/dnkl/foot)
- **File Manager**: [Yazi](https://yazi-rs.github.io/)

<br><br><br>
## 🎨 <samp>Colors</samp>

<table align="center">
  <tr>
    <td align="center">
      <samp>
        This configuration blends the <a href="https.www.nordtheme.com/">❄️ Nord</a>
        theme's icy calmness with the earthy tones of <a href="https://codeberg.org/sainnhe/everforest">🌲 Everforest</a>.
      </samp>
    </td>
  </tr>
</table>

<div align="center">
  <table>
    <tr>
      <td align="center">
        <a href="https.www.nordtheme.com/docs/colors-and-palettes" target="_blank">
          <img src="https://raw.githubusercontent.com/nordtheme/assets/main/static/images/artworks/coloring/cards.svg?sanitize=true" width="400px" alt="Nord color palette cards"/>
        </a>
        <p><samp>Nord Palette</samp></p>
      </td>
      <td align="center">
      <br><br><br><br>
        <a href="https://github.com/sainnhe/everforest" target="_blank">
          <img src="https://user-images.githubusercontent.com/58662350/214382352-cd7a4f63-e6ef-4575-82c0-a8b72aa37c0c.png" width="400px" alt="Everforest color palette"/>
        </a>
        <p><samp>Everforest Palette</samp></p>
      </td>
    </tr>
  </table>
</div>

<p align="center">
  <picture>
    <source srcset="https://raw.githubusercontent.com/nordtheme/assets/main/static/images/elements/separators/iceberg/footer/dark/spaced.svg?sanitize=true" width="100%" media="(prefers-color-scheme: light), (prefers-color-scheme: no-preference)" />
    <source srcset="https://raw.githubusercontent.com/nordtheme/assets/main/static/images/elements/separators/iceberg/footer/light/spaced.svg?sanitize=true" width="100%" media="(prefers-color-scheme: dark)" />
    <img src="https.raw.githubusercontent.com/nordtheme/assets/main/static/images/elements/separators/iceberg/footer/dark/spaced.svg?sanitize=true" width="100%" />
  </picture>
</p>
