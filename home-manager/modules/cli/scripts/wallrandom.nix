{
  pkgs,
  colorscheme,
  flakePath,
  homePath,
  ...
}:
pkgs.writeShellScriptBin "wallrandom" ''
  set -e

  FLAKE="${flakePath}/flake.nix"

  DIR="${homePath}/.config/wallpapers/${colorscheme}"

  shopt -s nullglob
  PICS=("$DIR"/*.{jpg,jpeg,png,webp})

  if [ ''${#PICS[@]} -eq 0 ]; then
    echo "No wallpapers found in $DIR"
    exit 1
  fi

  RANDOMPICS=''${PICS[RANDOM % ''${#PICS[@]}]}

  ${pkgs.swww}/bin/swww query || ${pkgs.swww}/bin/swww-daemon

  ${pkgs.swww}/bin/swww img "$RANDOMPICS" \
    --transition-fps 165 \
    --transition-type grow \
    --transition-pos 0.2,0.2 \
    --transition-duration 1
''
