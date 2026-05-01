{
  flake.homeModules.flameshot = {
    pkgs,
    lib,
    ...
  }: {
    services.flameshot = {
      enable = true;
      package = pkgs.flameshot.override {enableWlrSupport = true;};
      settings = {
        General = {
          disabledTrayIcon = true;
          showStartupLaunchMessage = false;
          showDesktopNotification = false;
        };
      };
    };

    systemd.user.services.flameshot = lib.mkForce {};

    home.packages = [pkgs.grim];
  };
}
