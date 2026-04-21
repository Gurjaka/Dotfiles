{inputs, ...}: {
  perSystem = {pkgs, ...}: let
    ndgConfig = {
      sidebar = {
        numbered = true;
        ordering = "custom";

        matches = [
          {
            path = "index.md";
            new_title = "Introduction";
            position = 1;
          }
          {
            path = "installation.md";
            new_title = "Installation";
            position = 2;
          }
          {
            path = "theming-guide.md";
            new_title = "Theming";
            position = 3;
          }
          {
            path = "philosophy.md";
            new_title = "Philosophy";
            position = 4;
          }
          {
            path = "qtile.md";
            new_title = "Qtile";
            position = 5;
          }
          {
            path = "neovim.md";
            new_title = "Nvim";
            position = 6;
          }
          {
            path = "terminal.md";
            new_title = "Terminal";
            position = 7;
          }
          {
            path = "nix.md";
            new_title = "Nix";
            position = 8;
          }
          {
            path = "wallpaper.md";
            new_title = "Wallpapers";
            position = 9;
          }
          {
            path = "kb-layout.md";
            new_title = "KB-Layout";
            position = 10;
          }
          {
            path = "usage.md";
            new_title = "Usage";
            position = 11;
          }
        ];
      };
    };
    tomlFormat = (pkgs.formats.toml {}).generate "ndgConfig.toml" ndgConfig;
    system = pkgs.stdenv.hostPlatform.system;
    ndgPackage = inputs.ndg.packages.${system}.default or (throw "ndg package not found for system ${system}");
  in {
    packages.docsHtml =
      pkgs.runCommand "dotfiles-docs" {
        nativeBuildInputs = [ndgPackage];
      } ''
        mkdir -p ./src_dir
        cp -rvf ${./inputs}/* ./src_dir/

        cp ${tomlFormat} ./ndg.toml

        ndg --verbose html \
          --jobs $NIX_BUILD_CORES --title "dotfiles" \
          --manpage-urls ${inputs.nixpkgs}/doc/manpage-urls.json \
          --options-depth 3 \
          --generate-search \
          --highlight-code \
          --template-dir ${./templates} \
          --input-dir ./src_dir \
          --output-dir ./public

        mkdir -p ./public/assets
        cp -rvf ${../assets}/* ./public/assets/

        mkdir -p $out/share/doc
        cp -rvf ./public/* $out/share/doc/
      '';
  };
}
