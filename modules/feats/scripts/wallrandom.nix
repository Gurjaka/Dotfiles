{self, ...}: {
  perSystem = {
    pkgs,
    junaDir,
    ...
  }: {
    packages.wallrandom = pkgs.writeShellScriptBin "wallrandom" ''
      set -e

      FLAKE="${self.flakePath}/flake.nix"

      BASE="${self.homePath}/${junaDir}/wallpapers"
      CANDIDATE="$BASE/${self.colorscheme}"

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
    '';
  };
}
