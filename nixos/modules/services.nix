{
  # System services
  services = {
    btrfs.autoScrub = {
      enable = true;
      interval = "weekly";
      fileSystems = ["/"];
    };

    fstrim.enable = true; # SSD life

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

    # Thunar
    gvfs.enable = true; # Mount, trash, and other functionalities
    tumbler.enable = true; # Thumbnail support for images

    dbus.enable = true;
    udisks2.enable = true;

    blueman.enable = true;

    # SSH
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
}
