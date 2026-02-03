{pkgs, ...}:
pkgs.writeShellScriptBin "wallrandom" ''
  set -e

  FLAKE="$HOME/Dotfiles/flake.nix"

  # Detect current theme
  current=$(grep 'colorscheme = "' "$FLAKE" | sed -E 's/.*"([^"]+)".*/\1/')

  DIR="$HOME/.config/wallpapers/$current"

  shopt -s nullglob
  PICS=("$DIR"/*.{jpg,jpeg,png,webp})

  if [ ''${#PICS[@]} -eq 0 ]; then
    echo "No wallpapers found in $DIR"
    exit 1
  fi

  RANDOMPICS=''${PICS[RANDOM % ''${#PICS[@]}]}

  ${pkgs.swww}/bin/swww query || ${pkgs.swww}/bin/swww-daemon

  # 3. Always quote your variables to handle the '&' and spaces
  ${pkgs.swww}/bin/swww img "$RANDOMPICS" \
    --transition-fps 165 \
    --transition-type grow \
    --transition-pos 0.2,0.2 \
    --transition-duration 1
''
