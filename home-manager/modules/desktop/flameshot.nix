{pkgs, ...}: {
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

  home.packages = [pkgs.grim];
}
