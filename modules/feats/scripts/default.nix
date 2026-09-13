{
  flake.nixosModules.scripts = {
    pkgs,
    lib,
    homePath,
    flakePath,
    # junaAllThemes,
    hostname,
    colorscheme,
    ...
  }: let
    files = builtins.attrNames (builtins.readDir ./.);
    nixFiles = lib.filter (f: f != "default.nix" && lib.hasSuffix ".nix" f) files;
    args = {inherit pkgs lib homePath flakePath colorscheme hostname;};

    scripts = map (f: import (./. + "/${f}") args) nixFiles;
    # toggleTheme = let
    #   themeList = builtins.attrNames junaAllThemes;
    #   themeListStr = lib.concatStringsSep "\n" themeList;
    #   themeCount = builtins.length themeList;
    #   currentTheme = self.colorscheme;
    #   message = junaAllThemes."${currentTheme}".message or "Theme changed";
    # in
    #   pkgs.writeShellScriptBin "toggle-theme" ''
    #     set -e
    #     FLAKE="${flakePath}/flake.nix"
    #
    #     available_themes="${themeListStr}"
    #     current="${currentTheme}"
    #
    #     themed_list=""
    #     while IFS= read -r theme; do
    #       [ -z "$theme" ] && continue
    #       case "$theme" in
    #         "nord") icon="❄️" ;;
    #         "everforest") icon="🌲" ;;
    #         "kanagawa") icon="🌸" ;;
    #         "gruvbox") icon="🔥" ;;
    #         "catppuccin") icon="🐱" ;;
    #         "rose-pine") icon="🌷" ;;
    #         "tokyonight") icon="🌃" ;;
    #         "solarized") icon="🌊" ;;
    #         *) icon="🎨" ;;
    #       esac
    #
    #       if [ "$theme" = "$current" ]; then
    #         themed_list="$themed_list$icon $theme (current)\n"
    #       else
    #         themed_list="$themed_list$icon $theme\n"
    #       fi
    #     done <<< "$available_themes"
    #
    #     selected_with_icon=$(echo -e "$themed_list" | fuzzel --dmenu --prompt "Select theme: " --lines ${toString themeCount} --width 25)
    #
    #     selected=$(echo "$selected_with_icon" | sed 's/ (current)$//' | awk '{print $2}')
    #
    #     [ -z "$selected" ] && exit 0
    #     [ "$selected" = "$current" ] && exit 0
    #
    #     sed -i "s/colorscheme = \"$current\"/colorscheme = \"$selected\"/" "$FLAKE"
    #
    #     echo "Applying configuration for $selected..."
    #     home-manager switch --flake ${flakePath}#${hostname}
    #
    #     swaync-client -rs || true
    #
    #     qtile cmd-obj -o root -f reload_config || true
    #     wallrandom || true
    #
    #     notify-send \
    #       "$selected Theme" \
    #       "${message}" \
    #       --urgency=normal \
    #       --expire-time=5000
    #   '';
  in {
    environment.systemPackages = scripts;
  };
}
