{self, ...}: {
  flake.homeModules.librewolf = {
    config,
    pkgs,
    ...
  }: let
    ffShared = import ./_shared.nix {inherit pkgs;};
    user = config.home.username;
  in {
    imports = [
      self.homeModules.parfait
    ];

    parfait = {
      enable = true;
      librewolf = true;
    };

    programs.librewolf = {
      enable = true;
      policies = ffShared.mkPolicies;

      profiles.${user} = {
        isDefault = true;
        search = ffShared.mkSearch;

        settings = {
          "privacy.resistFingerprinting" = false;
          "webgl.disabled" = false;
          "layers.acceleration.force-enabled" = true;
          "gfx.webrender.all" = true;
          "media.ffmpeg.vaapi.enabled" = true;
          "media.rdd-ffmpeg.enabled" = true;
          "widget.dmabuf.force-enabled" = true;

          "browser.startup.page" = 3;
          "general.autoScroll" = true;
          "sidebar.verticalTabs" = true;
          "sidebar.visibility" = "hide-sidebar";
          "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
          "privacy.clearOnShutdown.cookies" = false;
          "privacy.clearOnShutdown.sessions" = false;
          "privacy.clearOnShutdown_v2.cookies" = false;
          "privacy.clearOnShutdown_v2.cookiesAndStorage" = false;
          "privacy.sanitize.sanitizeOnShutdown" = false;
        };

        bookmarks = ffShared.mkBookmarks;
      };
    };
  };
}
