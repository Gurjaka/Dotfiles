{
  perSystem = {pkgs, ...}: {
    packages.fuzzyPower = pkgs.writeShellScriptBin "fuzzy-power" ''
      choice=$(printf "⏻ Shutdown:poweroff\n Reboot:reboot\n⏾ Suspend:suspend" \
        | ${pkgs.fuzzel}/bin/fuzzel --dmenu --lines 3 --width 20)

      cmd=$(printf "%s" "$choice" | cut -d: -f2)

      case "$cmd" in
        poweroff) systemctl poweroff ;;
        reboot)   systemctl reboot ;;
        suspend)  systemctl suspend ;;
      esac
    '';
  };
}
