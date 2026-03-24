{
  config,
  pkgs,
  ...
}: let
  ffShared = import ./shared.nix {inherit pkgs;};
  user = config.home.username;
in {
  parfait.librewolf = true;

  programs.librewolf = {
    enable = true;
    policies = ffShared.mkPolicies;

    profiles.${user} = {
      isDefault = true;
      search = ffShared.mkSearch;

      settings = {
        "privacy.resistFingerprinting" = false;
        "webgl.disabled" = false;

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
}
