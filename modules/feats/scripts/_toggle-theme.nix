{
  inputs,
  pkgs,
  lib,
  junaAllThemes,
  homePath,
  ...
}: let
  themeList = builtins.attrNames junaAllThemes;
  themeListStr = lib.concatStringsSep "\n" themeList;
  themeCount = builtins.length themeList;
in
  pkgs.writeShellScriptBin "toggle-theme" ''
    set -e

    available_themes="${themeListStr}"

    themed_list=""
    while IFS= read -r theme; do
      [ -z "$theme" ] && continue
      case "$theme" in
        "nord") icon="❄️" ;;
        "everforest") icon="🌲" ;;
        "kanagawa") icon="🌸" ;;
        "gruvbox") icon="🔥" ;;
        "catppuccin") icon="🐱" ;;
        "rose-pine") icon="🌷" ;;
        "tokyonight") icon="🌃" ;;
        "solarized") icon="🌊" ;;
        *) icon="🎨" ;;
      esac

      themed_list="$themed_list$icon $theme\n"
    done <<< "$available_themes"

    selected_with_icon=$(echo -e "$themed_list" | fuzzel --dmenu --prompt "Select theme: " --lines ${toString themeCount} --width 25)

    selected=$(echo "$selected_with_icon" | sed -E 's/^[^ ]+ //')

    [ -z "$selected" ] && exit 0

    ${inputs.nati.packages.${pkgs.stdenv.hostPlatform.system}.default}/bin/nati switch "$selected"

    mkdir -p "$XDG_RUNTIME_DIR/nati-state"
    tmp_nvim="$XDG_RUNTIME_DIR/nati-state/.theme_name_nvim.tmp.$$"
    echo "$selected" > "$tmp_nvim"
    mv -f "$tmp_nvim" "$XDG_RUNTIME_DIR/nati-state/.theme_name_nvim" || true

    wallrandom "$selected" || true

    notify-send \
      "$selected Theme" \
      "Theme switched" \
      --urgency=normal \
      --expire-time=5000
  ''
