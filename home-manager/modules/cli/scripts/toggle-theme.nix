{
  pkgs,
  lib,
  junaAllThemes,
  colorscheme,
  ...
}: let
  themeList = builtins.attrNames junaAllThemes;
  themeListStr = lib.concatStringsSep "\n" themeList;
  currentTheme = colorscheme;
  message = junaAllThemes."${colorscheme}".message;
in
  pkgs.writeShellScriptBin "toggle-theme" ''
    set -e
    FLAKE_DIR="$HOME/Dotfiles"
    FLAKE="$FLAKE_DIR/flake.nix"

    available_themes="${themeListStr}"
    current="${currentTheme}"

    themed_list=""
    while IFS= read -r theme; do
      [ -z "$theme" ] && continue
      case "$theme" in
        "nord") icon="❄️" ;;
        "everforest") icon="🌲" ;;
        "kanagawa") icon="🌸" ;;
        "gruvbox") icon="🔥" ;;
        *) icon="🎨" ;;
      esac

      if [ "$theme" = "$current" ]; then
        themed_list="$themed_list$icon $theme (current)\n"
      else
        themed_list="$themed_list$icon $theme\n"
      fi
    done <<< "$available_themes"

    selected_with_icon=$(echo -e "$themed_list" | ${pkgs.fuzzel}/bin/fuzzel --dmenu --prompt "Select theme: ")

    selected=$(echo "$selected_with_icon" | sed 's/^[^[:space:]]* //' | sed 's/ (current)$//')

    [ -z "$selected" ] && exit 0
    [ "$selected" = "$current" ] && exit 0

    sed -i "s/colorscheme = \"$current\"/colorscheme = \"$selected\"/" "$FLAKE"

    echo "Applying configuration for $selected..."
    nh home switch "$FLAKE_DIR"

    find ~/.config/ghostty 2>/dev/null | ${pkgs.entr}/bin/entr pkill -SIGUSR2 ghostty &
    killall entr || true

    swaync-client -rs || true

    qtile cmd-obj -o root -f reload_config || true
    wallrandom || true

    notify-send \
      "$selected Theme" \
      "${message}" \
      --icon="$FLAKE_DIR/themes/icons/$selected.svg" \
      --urgency=normal \
      --expire-time=5000
  ''
