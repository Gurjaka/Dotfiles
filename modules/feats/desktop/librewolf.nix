{
  flake.nixosModules.librewolf = {
    pkgs,
    lib,
    homePath,
    ...
  }: let
    mkOverridesFile = prefs: ''
      ${lib.concatStrings (
        lib.mapAttrsToList (name: value: ''
          defaultPref("${name}", ${builtins.toJSON value});
        '')
        prefs
      )}
    '';

    prefs = {
      "browser.startup.homepage" = "https://dash.gurjaka.dev";
      "browser.startup.page" = 1;
      "browser.newtabpage.enabled" = true;
      "browser.newtab.url" = "https://dash.gurjaka.dev";
      "privacy.resistFingerprinting" = false;
      "webgl.disabled" = false;
      "layers.acceleration.force-enabled" = true;
      "gfx.webrender.all" = true;
      "media.ffmpeg.vaapi.enabled" = true;
      "media.rdd-ffmpeg.enabled" = true;
      "widget.dmabuf.force-enabled" = true;
      "general.autoScroll" = true;
      "sidebar.verticalTabs" = true;
      "sidebar.visibility" = "hide-sidebar";
      "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
      "privacy.clearOnShutdown.cookies" = false;
      "privacy.clearOnShutdown.sessions" = false;
      "privacy.clearOnShutdown_v2.cookies" = false;
      "privacy.clearOnShutdown_v2.cookiesAndStorage" = false;
      "privacy.sanitize.sanitizeOnShutdown" = false;
      "svg.context-properties.content.enabled" = true;
      "parfait.animations.enabled" = true;
      "parfait.blur.enabled" = false;
      "parfait.theme.roundness.preset" = 0;
      "parfait.window.borderless" = false;
      "parfait.bg.accent-color" = false;
      "parfait.bg.contrast" = 2;
      "parfait.bg.gradient" = false;
      "parfait.bg.opacity" = 4;
      "parfait.bg.transparent" = false;
      "parfait.tabs.groups.color" = false;
      "parfait.sidebar.width.preset" = 2;
      "parfait.toolbar.sidebar-gutter" = true;
      "parfait.toolbar.unified-sidebar" = true;
      "parfait.traffic-lights.enabled" = false;
      "parfait.traffic-lights.mono" = false;
      "parfait.urlbar.url.center" = false;
      "parfait.urlbar.results.compact" = false;
      "parfait.urlbar.search-mode.glow" = true;
      "parfait.new-tab.logo" = 1;
      "parfait.new-tab.bg.pattern" = false;
    };

    policies = {
      BlockAboutConfig = true;
      DefaultDownloadDirectory = "${homePath}/downloads";
      ExtensionSettings = with builtins; let
        extension = shortId: uuid: {
          name = uuid;
          value = {
            install_url = "https://addons.mozilla.org/en-US/firefox/downloads/latest/${shortId}/latest.xpi";
            installation_mode = "normal_installed";
          };
        };
      in
        listToAttrs [
          (extension "ublock-origin" "uBlock0@raymondhill.net")
          (extension "bitwarden-password-manager" "{446900e4-71c2-419f-a6a7-df9c091e268b}")
          (extension "darkreader" "addon@darkreader.org")
          (extension "tridactyl-vim" "tridactyl.vim@cmcaine.co.uk")
          (extension "material-icons-for-github" "{eac6e624-97fa-4f28-9d24-c06c9b8aa713}")
          (extension "simple-tab-groups" "simple-tab-groups@drive4ik")
        ]
        // {"*".installation_mode = "blocked";};

      SearchEngines = {
        Add = [
          {
            Name = "Nix Packages";
            Alias = "@np";
            URLTemplate = "https://search.nixos.org/packages?type=packages&query={searchTerms}";
            Method = "GET";
            IconURL = "https://wiki.nixos.org/favicon.ico";
          }
          {
            Name = "Nix Options";
            Alias = "@no";
            URLTemplate = "https://search.nixos.org/options?type=options&query={searchTerms}";
            Method = "GET";
            IconURL = "https://wiki.nixos.org/favicon.ico";
          }
          {
            Name = "NixOS Wiki";
            Alias = "@nw";
            URLTemplate = "https://wiki.nixos.org/w/index.php?search={searchTerms}";
            Method = "GET";
            IconURL = "https://wiki.nixos.org/favicon.ico";
          }
          {
            Name = "Home Manager Options";
            Alias = "@hm";
            URLTemplate = "https://home-manager-options.extranix.com/?query={searchTerms}";
            Method = "GET";
            IconURL = "https://home-manager-options.extranix.com/favicon.ico";
          }
        ];
        Default = "DuckDuckGo";
        PreventInstalls = true;
      };

      Homepage = {
        URL = "https://dash.gurjaka.dev";
        StartPage = "homepage";
      };
    };

    policiesFile = pkgs.writeText "librewolf-policies.json" (builtins.toJSON {inherit policies;});
    overridesFile = pkgs.writeText "librewolf.overrides.cfg" (mkOverridesFile prefs);
  in {
    environment.systemPackages = [pkgs.librewolf];

    environment.etc."librewolf/policies/policies.json".source = policiesFile;

    systemd.user.tmpfiles.rules = [
      "d %h/.librewolf/gurami/chrome 0755 default users -"
      "d %h/.librewolf/gurami/chrome/parfait 0755 default users -"
      "L+ %h/.librewolf/default/chrome/userChrome.css - - - - ${./parfait/userChrome.css}"
      "L+ %h/.librewolf/default/chrome/userContent.css - - - - ${./parfait/userContent.css}"
      "L+ %h/.librewolf/default/chrome/parfait/parfait.css - - - - ${./parfait/parfait/parfait.css}"
      "L+ %h/.librewolf/default/chrome/parfait/page.css - - - - ${./parfait/parfait/pages.css}"
      "L+ %h/.librewolf/default/chrome/parfait/components - - - - ${./parfait/parfait/components}"
      "L+ %h/.librewolf/default/chrome/parfait/icons - - - - ${./parfait/parfait/icons}"
      "L+ %h/.librewolf/librewolf.overrides.cfg - - - - ${overridesFile}"
    ];
  };
}
