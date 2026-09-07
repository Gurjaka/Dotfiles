{
  flake = {
    nixosModules.essentials = {pkgs, ...}: {
      security.polkit.enable = true;

      xdg.portal = {
        enable = true;
        wlr = {
          # enable = true;
          settings = {
            screencast = {
              force_mod_linear = 1;
              max_fps = 60;
            };
          };
        };
        extraPortals = [
          (pkgs.xdg-desktop-portal-wlr.overrideAttrs
            (old: {
              version = "0.8.4-unstable";
              src = pkgs.fetchFromGitHub {
                owner = "emersion";
                repo = "xdg-desktop-portal-wlr";
                rev = "c0255d7b047b7263629ab5a314661045ff7f65e3";
                hash = "sha256-W+0FrP5dlmf/dxcXt6pv4HFbpvJABNRl4TEghCSIy9c=";
              };
            }))
          pkgs.xdg-desktop-portal-gtk
        ];
        config.common.default = ["wlr" "gtk"];
      };

      systemd.user.targets.qtile-session = {
        unitConfig = {
          Description = "Qtile Wayland Session";
          BindsTo = ["graphical-session.target"];
          Wants = ["graphical-session-pre.target"];
          After = ["graphical-session-pre.target"];
        };
      };

      systemd.user.services.qtile-session-bind = {
        unitConfig = {
          Description = "Bind Qtile to graphical-session.target";
        };
        serviceConfig = {
          Type = "oneshot";
          ExecStart = "${pkgs.systemd}/bin/systemctl --user start qtile-session.target";
        };
      };
    };

    homeModules.essentials = {
      services.polkit-gnome.enable = true;
    };
  };
}
