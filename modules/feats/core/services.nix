{
  flake.nixosModules.services = {
    services = {
      fstrim.enable = true;

      displayManager.ly.enable = true;

      angrr = {
        enable = true;
        settings = {
          profile-policies = {
            system = {
              keep-booted-system = true;
              keep-current-system = true;
              keep-latest-n = 5;
              keep-since = "14d";
              profile-paths = [
                "/nix/var/nix/profiles/system"
              ];
            };
            user = {
              enable = false;
              keep-booted-system = false;
              keep-current-system = false;
              keep-latest-n = 1;
              keep-since = "1d";
              profile-paths = [
                "~/.local/state/nix/profiles/profile"
                "/nix/var/nix/profiles/per-user/root/profile"
              ];
            };
          };
          temporary-root-policies = {
            direnv = {
              path-regex = "/\\.direnv/";
              period = "14d";
            };
            result = {
              path-regex = "/result[^/]*$";
              period = "3d";
            };
          };
        };
      };

      gvfs.enable = true;
      tumbler.enable = true;

      dbus.enable = true;
      udisks2.enable = true;

      openssh = {
        enable = true;
        ports = [22];
        settings = {
          PasswordAuthentication = true;
          AllowUsers = null;
          UseDns = true;
          X11Forwarding = false;
          PermitRootLogin = "prohibit-password";
        };
      };
    };
  };
}
