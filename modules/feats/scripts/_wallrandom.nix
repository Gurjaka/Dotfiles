{
  pkgs,
  flakePath,
  colorscheme,
  ...
}:
pkgs.writeShellScriptBin "wallrandom" ''
  set -e

  FLAKE="${flakePath}/flake.nix"

  BASE="$XDG_RUNTIME_DIR/nati/wallpapers"
  THEME="''${1:-${colorscheme}}"
  CANDIDATE="$BASE/$THEME"

  if [ -d "$CANDIDATE" ]; then
    DIR="$CANDIDATE"
  else
    DIR=$BASE
  fi

  shopt -s nullglob
  PICS=("$DIR"/*.{jpg,jpeg,png,webp})

  if [ ''${#PICS[@]} -eq 0 ]; then
    echo "No wallpapers found in $DIR"
    exit 1
  fi

  RANDOMPICS=''${PICS[RANDOM % ''${#PICS[@]}]}

  ${pkgs.awww}/bin/awww query || ${pkgs.awww}/bin/awww-daemon

  ${pkgs.awww}/bin/awww img "$RANDOMPICS" \
    --transition-fps 165 \
    --transition-type grow \
    --transition-pos 0.2,0.2 \
    --transition-duration 1
''
