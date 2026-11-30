{
  pkgs,
  lib,
  font,
  ...
}: let
  strip = color: builtins.substring 1 6 color;

  defaultFont = "${font}:size=12.5:style=Regular:antialias=true:autohint=false, monospace:size=14";
in {
  programs.nati.apps.foot = {
    enable = true;
    wrapper = pkgs: wrapLib:
      wrapLib.wrapThemed {
        name = "foot";
        pkg = pkgs.foot;
        bin = "foot";
        configFile = "foot.ini";
      };
    templates = palette: {
      "foot.ini" = {
        content =
          lib.generators.toINI {
            mkKeyValue = lib.generators.mkKeyValueDefault {
              mkValueString = v:
                if v == true
                then "yes"
                else if v == false
                then "no"
                else if lib.isString v
                then v
                else lib.generators.mkValueStringDefault {} v;
            } "=";
          } {
            main = {
              term = "foot";
              font = defaultFont;
              font-bold = defaultFont;
              font-italic = defaultFont;
              font-bold-italic = defaultFont;
              pad = "25x25";
              dpi-aware = "no";
            };

            mouse.hide-when-typing = "yes";

            colors-dark = {
              foreground = strip palette.base05;
              background = strip palette.base00;

              selection-foreground = strip palette.base04;
              selection-background = strip palette.base03;

              regular0 = strip palette.base02;
              regular1 = strip palette.base11;
              regular2 = strip palette.base14;
              regular3 = strip palette.base13;
              regular4 = strip palette.base09;
              regular5 = strip palette.base15;
              regular6 = strip palette.base08;
              regular7 = strip palette.base05;

              bright0 = strip palette.base03;
              bright1 = strip palette.base11;
              bright2 = strip palette.base14;
              bright3 = strip palette.base13;
              bright4 = strip palette.base09;
              bright5 = strip palette.base15;
              bright6 = strip palette.base07;
              bright7 = strip palette.base06;

              dim0 = strip palette.base00;
              dim1 = strip palette.base11;
              dim2 = strip palette.base14;
              dim3 = strip palette.base13;
              dim4 = strip palette.base09;
              dim5 = strip palette.base15;
              dim6 = strip palette.base08;
              dim7 = strip palette.base04;
            };
          };
      };
    };

    onSwitch = let
      genSequences = ''
        export PATH="${lib.makeBinPath [pkgs.gnused pkgs.coreutils]}:$PATH"
        [ ! -f "$CONF" ] && exit 0

        sequences=$(sed -n -E '/^\[colors-dark\]/,/^\[/ {
          s/^([^= ]+)\s*=\s*([0-9a-fA-F]{6}).*/\1 \2/p
        }' "$CONF" | while read -r key hex; do
          r="''${hex:0:2}"; g="''${hex:2:2}"; b="''${hex:4:2}"
          rgb="rgb:$r/$g/$b"
          case "$key" in
            foreground)           printf "\033]10;%s\033\\" "$rgb" ;;
            background)           printf "\033]11;%s\033\\" "$rgb" ;;
            selection-foreground) printf "\033]17;%s\033\\" "$rgb" ;;
            selection-background) printf "\033]19;%s\033\\" "$rgb" ;;
            regular[0-7])         idx="''${key#regular}"; printf "\033]4;%d;%s\033\\" "$idx" "$rgb" ;;
            bright[0-7])          idx="''${key#bright}";  printf "\033]4;%d;%s\033\\" "$((idx + 8))" "$rgb" ;;
            dim[0-7])             idx="''${key#dim}";     printf "\033]4;%d;%s\033\\" "$((idx + 16))" "$rgb" ;;
          esac
        done)
      '';
    in ''
      CONF="''${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/nati/foot.ini"

      export PATH="${lib.makeBinPath [pkgs.procps pkgs.coreutils]}:$PATH"
      ${genSequences}

      [ -z "$sequences" ] && exit 0
      current_uid=$(id -u)

      foot_pids=$(pgrep -u "$current_uid" -x 'foot' 2>/dev/null || true)
      foot_pids="$foot_pids $(pgrep -u "$current_uid" -x '.foot-wrapped' 2>/dev/null || true)"
      foot_pids="$foot_pids $(pgrep -u "$current_uid" -f 'foot --server' 2>/dev/null || true)"
      foot_pids=$(echo "$foot_pids" | tr ' ' '\n' | grep -v '^$' | sort -u || true)
      [ -z "$foot_pids" ] && exit 0

      find_pts() {
        local pid="$1"
        for fd in 0 1 2; do
          local target
          target=$(readlink "/proc/$pid/fd/$fd" 2>/dev/null || true)
          if [[ "$target" == /dev/pts/* ]]; then
            echo "$target"
            return 0
          fi
        done
        return 1
      }

      pts_list=""
      for f_pid in $foot_pids; do
        for c_pid in $(pgrep -P "$f_pid" 2>/dev/null || true); do
          p=$(find_pts "$c_pid") && pts_list="$pts_list $p"
          for gc_pid in $(pgrep -P "$c_pid" 2>/dev/null || true); do
            p=$(find_pts "$gc_pid") && pts_list="$pts_list $p"
          done
        done
      done

      unique_pts=$(echo "$pts_list" | tr ' ' '\n' | grep -v '^$' | sort -u || true)
      for pts in $unique_pts; do
        if [ -w "$pts" ]; then
          (printf "%s" "$sequences" > "$pts") 2>/dev/null || true &
        fi
      done

      wait || true

      [ "$#" -gt 0 ] && exec "$@"
    '';
  };
}
