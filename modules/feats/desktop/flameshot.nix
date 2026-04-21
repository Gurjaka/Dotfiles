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
          disabledGrimWarning = true;
          showDesktopNotification = false;
          useGrimAdapter = true;
        };
      };
    };

    systemd.user.services.flameshot = lib.mkForce {};

    home.packages = [pkgs.grim];
  };
}
