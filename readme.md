<div align="center">

<img alt="Nix-Snowflake" src="assets/nix-snowflake.svg" width="120px"/>

# <samp>Gurjaka's Dotfiles</samp>

### <samp>Welcome to my NixOS Dotfiles repository! Here, you'll find my personal configuration files for NixOS, tailored to create an efficient and productive development environment.</samp>

---

<p align="center">
<a href="https://gurjaka.codeberg.page/Dotfiles/" target="_blank">📚 View Documentation</a>
</p>

---

<img alt="Repository Banner" src="assets/banner.jpg" width="900px">
<img alt="Qtile window manager base" src="assets/qtile_base.png" width="900px">
</div>

## <samp>🔧 Installation & Setup</samp>

### <samp>I. Clone the Repository</samp>

Clone to your home directory (the flake expects to live in `~/dotfiles` for certain absolute path references):

```bash
git clone https://codeberg.org/Gurjaka/Dotfiles.git ~/dotfiles
cd ~/dotfiles
```

### <samp>II. Defining a Host</samp>

To modify or add a system host, navigate to `hosts/<hostname>/`.

1.  **Hardware**: Generate or copy your `hardware-configuration.nix` into the host folder.
2.  **Configuration**: Edit `hosts/<hostname>/configuration.nix` to import the desired features from `../../feats/`. Check [big-hat example](./hosts/big-hat/configuration.nix).
3.  **Flake Registration**: In the root `flake.nix`, add the host to the `nixosConfigurations` attrset using the `mkHost` helper:
    ```nix
    big-hat = mkHost rec {
      hostname = "big-hat";
      specialArgs = sysAttrs.propagatedArgs;
      modules = [ ./hosts/${hostname}/wrappers.nix ];
    };
    ```

### <samp>III. Defining a User</samp>

User configurations are handled via Home Manager in the `homeConfigurations` section of `flake.nix`.

1.  **User Module**: Edit `hosts/<hostname>/home.nix` to toggle user-specific feats.
2.  **Flake Registration**: Ensure the `userInfo` let-block in `flake.nix` matches your details:
    ```nix
    gurami = let
      userInfo = {
        userEmail = "your@email.com";
        userGit = "Username";
      };
    in mkHome { ... };
    ```

### <samp>IV. Apply Configuration</samp>

**Note:** Nix Flakes only see files tracked by Git. If you added a new directory under `feats/` or `hosts/`, run `git add .` first.

```bash
# Apply System (NixOS)
sudo nixos-rebuild switch --flake .#big-hat

# Apply User (Home Manager)
nix run home-manager -- switch --flake .#gurami
```

> Note: If your browser of choice is Vivaldi, you need to open Vivaldi atleast once to generate it's settings, and rebuild afterwards in order to apply preconfigured settings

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

For more details on how to manage and switch themes, please refer to the <a href="https://gurjaka.codeberg.page/Dotfiles/theming-guide.html">theming guide</a>.

<p align="center">
  <picture>
    <source srcset="https://raw.githubusercontent.com/nordtheme/assets/main/static/images/elements/separators/iceberg/footer/dark/spaced.svg?sanitize=true" width="100%" media="(prefers-color-scheme: light), (prefers-color-scheme: no-preference)" />
    <source srcset="https://raw.githubusercontent.com/nordtheme/assets/main/static/images/elements/separators/iceberg/footer/light/spaced.svg?sanitize=true" width="100%" media="(prefers-color-scheme: dark)" />
    <img src="https://raw.githubusercontent.com/nordtheme/assets/main/static/images/elements/separators/iceberg/footer/dark/spaced.svg?sanitize=true" width="100%" />
  </picture>
</p>
