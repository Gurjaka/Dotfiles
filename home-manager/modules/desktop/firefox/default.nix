{
  user,
  pkgs,
  font,
  selectedTheme,
  ...
}: {
  imports = [
    ./userchrome.nix
    ./usercontent.nix
  ];
  programs.firefox = {
    enable = true;
    policies = {
      BlockAboutConfig = true;
      DefaultDownloadDirectory = "\${home}/Downloads";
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
          # uBlock Origin: ad & content blocker
          (extension "ublock-origin" "uBlock0@raymondhill.net")
          # Bitwarden: password manager
          (extension "bitwarden-password-manager" "{446900e4-71c2-419f-a6a7-df9c091e268b}")
          # Dark Reader: dark mode for all websites
          (extension "darkreader" "addon@darkreader.org")
          # Tridactyl: Vim, but in your browser
          (extension "tridactyl-vim" "tridactyl.vim@cmcaine.co.uk")
          # DuckDuckGo Privacy Essentials
          (extension "duckduckgo-for-firefox" "jid1-ZAdIEUB7XOzOJw@jetpack")
          # Privacy Badger by EFF
          (extension "privacy-badger17" "jid1-MnnxcxisBPnSXQ@jetpack")
          # GitHub Material Icons (aesthetic)
          (extension "material-icons-for-github" "{eac6e624-97fa-4f28-9d24-c06c9b8aa713}")
          # Simple Tab Groups: organize tabs by groups
          (extension "simple-tab-groups" "simple-tab-groups@drive4ik")
        ]
        // {"*".installation_mode = "blocked";};
    };
    profiles.${user} = {
      isDefault = true;

      search = {
        force = true;
        default = "ddg";
        privateDefault = "ddg";

        engines = {
          # Custom search engine for Nix packages
          nix-packages = {
            name = "Nix Packages";
            urls = [
              {
                template = "https://search.nixos.org/packages";
                params = [
                  {
                    name = "type";
                    value = "packages";
                  }
                  {
                    name = "query";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];
            icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
            definedAliases = ["@np"];
          };

          nix-options = {
            name = "Nix Options";
            urls = [
              {
                template = "https://search.nixos.org/options";
                params = [
                  {
                    name = "type";
                    value = "options";
                  }
                  {
                    name = "query";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];
            icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
            definedAliases = ["@no"];
          };

          # Custom search engine for NixOS Wiki
          nixos-wiki = {
            name = "NixOS Wiki";
            urls = [{template = "https://wiki.nixos.org/w/index.php?search={searchTerms}";}];
            iconMapObj."16" = "https://wiki.nixos.org/favicon.ico";
            definedAliases = ["@nw"];
          };
          home-manager-options = {
            name = "Home Manager Options";
            urls = [
              {
                template = "https://home-manager-options.extranix.com/";
                params = [
                  {
                    name = "query";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];
            icon = "https://home-manager-options.extranix.com/favicon.ico";
            definedAliases = ["@hm"];
          };
        };
      };

      settings = {
        # General settings
        "extensions.autoDisableScopes" = 0;
        "browser.display.use_document_fonts" = 0;
        "browser.display.document_color_use" = 0;
        "browser.toolbars.bookmarks.visibility" = "never";
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
        "layers.acceleration.force-enabled" = true;
        "gfx.webrender.all" = true;
        "svg.context-properties.content.enabled" = true;
        "general.autoScroll" = true;
        "sidebar.verticalTabs" = true;
        "sidebar.visibility" = "always-show";

        # UserPrefs
        "browser.startup.page" = 3;
        "browser.startup.homepage" = "about:blank";
        "browser.newtabpage.enabled" = false;
        "browser.newtabpage.activity-stream.showSponsored" = false;
        "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
        "browser.newtabpage.activity-stream.default.sites" = "";
        "geo.provider.ms-windows-location" = false;
        "geo.provider.use_corelocation" = false;
        "geo.provider.use_geoclue" = false;
        "extensions.getAddons.showPane" = false;
        "extensions.htmlaboutaddons.recommendations.enabled" = false;
        "browser.discovery.enabled" = false;
        "browser.shopping.experience2023.enabled" = false;
        "datareporting.policy.dataSubmissionEnabled" = false;
        "datareporting.healthreport.uploadEnabled" = false;
        "toolkit.telemetry.unified" = false;
        "toolkit.telemetry.enabled" = false;
        "toolkit.telemetry.server" = "data:,";
        "toolkit.telemetry.archive.enabled" = false;
        "toolkit.telemetry.newProfilePing.enabled" = false;
        "toolkit.telemetry.shutdownPingSender.enabled" = false;
        "toolkit.telemetry.updatePing.enabled" = false;
        "toolkit.telemetry.bhrPing.enabled" = false;
        "toolkit.telemetry.firstShutdownPing.enabled" = false;
        "toolkit.telemetry.coverage.opt-out" = true;
        "toolkit.coverage.opt-out" = true;
        "toolkit.coverage.endpoint.base" = "";
        "browser.newtabpage.activity-stream.feeds.telemetry" = false;
        "browser.newtabpage.activity-stream.telemetry" = false;
        "app.shield.optoutstudies.enabled" = false;
        "app.normandy.enabled" = false;
        "app.normandy.api_url" = "";
        "breakpad.reportURL" = "";
        "browser.tabs.crashReporting.sendReport" = false;
        "browser.crashReports.unsubmittedCheck.autoSubmit2" = false;
        "captivedetect.canonicalURL" = "";
        "network.captive-portal-service.enabled" = false;
        "network.connectivity-service.enabled" = false;

        # Cookies and session handling
        "privacy.clearOnShutdown.cookies" = false;
        "privacy.clearOnShutdown.sessions" = false;
        "privacy.clearSiteData.cookiesAndStorage" = false;

        # TLS / HTTPS / security
        "security.ssl.require_safe_negotiation" = true;
        "security.tls.enable_0rtt_data" = false;
        "security.OCSP.enabled" = 1;
        "security.OCSP.require" = true;
        "security.cert_pinning.enforcement_level" = 2;
        "security.remote_settings.crlite_filters.enabled" = true;
        "security.pki.crlite_mode" = 2;
        "dom.security.https_only_mode" = true;
        "dom.security.https_only_mode_send_http_background_request" = false;
        "security.ssl.treat_unsafe_negotiation_as_broken" = true;

        # Fingerprinting & privacy
        "privacy.resistFingerprinting.block_mozAddonManager" = true;
        "privacy.spoof_english" = 1;
        "privacy.firstparty.isolate" = false;

        # Other
        "browser.download.start_downloads_in_tmp_dir" = true;
        "browser.helperApps.deleteTempFileOnExit" = true;

        # Theme settings
        # revert sidebar position to left
        "sidebar.position_start" = true;
        # general
        "parfait.animations.enabled" = true;
        "parfait.blur.enabled" = false;
        # background
        "parfait.bg.accent-color" = false;
        "parfait.bg.contrast" = 2;
        "parfait.bg.gradient" = false;
        "parfait.bg.opacity" = 4;
        "parfait.bg.transparent" = false;
        # tabs
        "parfait.tabs.groups.color" = false;
        # sidebar
        "parfait.sidebar.width.preset" = 2;
        # theme
        "parfait.theme.lwt.alt" = false;
        "parfait.theme.roundness.preset" = 1;
        # toolbar
        "parfait.toolbar.sidebar-gutter" = true;
        "parfait.toolbar.unified-sidebar" = true;
        # traffic lights
        "parfait.traffic-lights.enabled" = false;
        "parfait.traffic-lights.mono" = false;
        # url bar
        "parfait.urlbar.url.center" = false;
        "parfait.urlbar.results.compact" = false;
        "parfait.urlbar.search-mode.glow" = true;
        # window
        "parfait.window.borderless" = false;
        # new window
        "parfait.new-tab.logo" = 1;
        "parfait.new-tab.bg.pattern" = false;
      };
      bookmarks = {
        force = true;
        settings = [
          {
            name = "Nix";
            toolbar = true;
            bookmarks = [
              {
                name = "PKGS";
                url = "https://search.nixos.org/packages";
              }
              {
                name = "Options";
                url = "https://search.nixos.org/options";
              }
              {
                name = "HM Options";
                url = "https://home-manager-options.extranix.com/";
              }
            ];
          }
        ];
      };

      userContent = ''
                /*
          Parfait Pages - new-tab.css
          https://github.com/reizumii/parfait
        */

        @-moz-document url(chrome://browser/content/browser.xul), url(about:newtab), url(about:home) {
            :root {
              --pf-accent-color: ${selectedTheme.colors.base15};            --pf-bg-blur: blur(64px);
            --pf-border-color: light-dark(rgba(21, 21, 21, 0.15), rgba(255, 255, 255, 0.125)) !important;
            --pf-border-color-alt: light-dark(rgba(21, 21, 21, 0.075), rgba(255, 255, 255, 0.075)) !important;

            --newtab-background-color-secondary: light-dark(rgba(255, 255, 255, 0.75), rgba(21, 21, 21, 0.7)) !important;
            --newtab-border-color: light-dark(rgba(0, 0, 0, 0.08), rgba(255, 255, 255, 0.08)) !important;
            --newtab-overlay-color: rgba(21, 21, 21, 0.5) !important;
            --text-color-deemphasized: color-mix(in srgb, currentColor, transparent 55%) !important;
            --color-accent-primary: var(--pf-accent-color) !important;
            --color-accent-primary-hover: color-mix(in srgb, var(--pf-accent-color), black 10%) !important;
            --color-accent-primary-active: color-mix(in srgb, var(--pf-accent-color), black 20%) !important;

            --border-radius-small: 8px !important;
            --border-radius-medium: 12px !important;
          }
            @media (-moz-platform: windows) {
              body {
                font-family: "${font}", system-ui, sans-serif !important;
              }
            }          @media -moz-pref("parfait.new-tab.bg.pattern") {
            body {
              background-size: unset !important;
              background-repeat: repeat !important;
            }
          }
          .search-wrapper .search-handoff-button,
          .search-wrapper input {
            backdrop-filter: var(--pf-bg-blur);
            box-shadow: 0 2px 2px rgba(0, 0, 0, 0.04), 0 2px 16px rgba(0, 0, 0, 0.08) !important;
            border: 1px solid var(--pf-border-color-alt) !important;
            fill-opacity: 0.75;
            -moz-context-properties: fill, fill-opacity !important;
            --border-radius-medium: 99px !important;
            --newtab-search-icon: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M7.625 2a5.5 5.5 0 0 1 4.382 8.821l1.648 1.649a.75.75 0 1 1-1.06 1.06l-1.649-1.648A5.5 5.5 0 1 1 7.625 2m0 1.5a4 4 0 1 0 0 8 4 4 0 0 0 0-8'/%3E%3C/svg%3E") !important;
          }
          .top-site-outer {
            &:hover {
              background: transparent !important;
            }
            &:hover .tile {
              box-shadow: none !important;
              outline: 6px solid var(--pf-border-color) !important;
              transition: transform 0.25s;
            }
            .top-site-button:hover:active .tile {
              transform: scale(0.95);
            }
          }
          .top-site-outer .icon-pin-small {
            visibility: hidden;
          }
          .top-site-outer .tile {
            --size-item-large: 36px;
            --border-radius-large: var(--border-radius-medium);
          }
          .top-site-outer:not(.add-button) .tile .icon-wrapper {
            width: 100% !important;
            height: 100% !important;
          }
          .top-site-outer .tile .top-site-icon:not([style^='background-image: url("moz-page-thumb://']) {
            position: unset !important;
            width: 40px !important;
            height: 40px !important;
          }
          .top-site-outer .title {
            font-family: inherit !important;
          }
          .top-site-outer .context-menu-button {
            top: 6px !important;
            right: 16px !important;
            backdrop-filter: blur(8px);
            border: 1px solid var(--newtab-border-color) !important;
            --border-radius-small: 99px;
          }
          .top-sites-list .context-menu {
            inset-block-start: 34px !important;
            inset-inline-start: 50% !important;
            color-scheme: light dark;
          }
          .top-sites-list :nth-child(6n) .context-menu {
            inset-inline-start: unset !important;
          }
          /* logo */
          @media -moz-pref("parfait.new-tab.logo", 0) {
            .logo-and-wordmark { display: none !important; }
          }
          @media not -moz-pref("parfait.new-tab.logo", 1) {
            .logo, .wordmark { display: none !important; }
            .logo-and-wordmark {
              width: 300px;
              height: 126px;
              margin-inline: auto;
              background-size: 100%;
              background-position: center;

              @media -moz-pref("parfait.new-tab.logo", 2) {
                background-image: url("./parfait-theme/assets/logo/logo.png");
              }
              @media -moz-pref("parfait.new-tab.logo", 3) {
                background-image: url("./parfait-theme/assets/logo/logo-uwu.png");
              }
            }
          }
          /* customize button */
          .personalize-button {
            background-color: rgba(0, 0, 0, 0.25) !important;
            backdrop-filter: var(--pf-bg-blur);
            box-shadow: 0 0 0 1px var(--pf-border-color-alt) !important;
            opacity: 0.5;
            visibility: visible !important;
            transition: all 0.25s !important;
            transition-timing-function: cubic-bezier(0.125, 1.125, 0.25, 1.0125) !important;
            --border-radius-small: 99px;
            --button-full-width: var(--button-collapsed-width) !important;

            &:hover {
              opacity: 1;
              transform: scale(1.1);
            }
          }
          .personalize-button > div > img {
            --icon-color: #fff;
          }
          .personalize-button > label {
            display: none;
          }
          /* customize menu */
          .customize-menu {
            width: 450px !important;
            height: fit-content !important;
            top: unset !important;
            right: 20px !important;
            bottom: 20px !important;
            padding: 0 !important;
            background-color: var(--newtab-background-color-secondary);
            border: 1px solid var(--pf-border-color);
            border-radius: var(--border-radius-medium);
            box-shadow: none !important;
            backdrop-filter: var(--pf-bg-blur);
            transition: transform 250ms;
            transform: scale(0) !important;
            transform-origin: bottom right;
            transition-timing-function: cubic-bezier(0.125, 1.125, 0.25, 1.0125) !important;
            overflow: hidden !important;
          }
          .customize-animate-enter-active > .customize-menu,
          .customize-animate-enter-done > .customize-menu,
          .customize-menu.customize-animate-enter-done,
          .customize-menu.customize-animate-enter-active {
            transform: scale(1) !important;
          }
          .customize-menu-animate-wrapper {
            width: unset !important;
            height: unset !important;
            top: unset !important;
            background-color: transparent !important;
            box-shadow: none !important;
            transform: unset !important;
          }
          .personalize-button.personalize-animate-exit-done {
            transform: scale(0);
          }
          .close-button-wrapper {
            display: none;
          }
          .home-section {
            height: 100%;
            padding-inline: 20px !important;
            padding-block-end: 8px !important;
            grid-row-gap: 8px !important;
          }
          .home-section .divider {
            margin-inline: -20px !important;
          }
          .home-section .section .selector {
            font-family: inherit;
            margin-left: 12px !important;
          }
          /* wallpaper */
          .home-section .wallpapers-section h2 {
            font-size: 18px !important;
            font-weight: 600 !important;
          }
          .wallpapers-reset {
            text-decoration: none !important;
            font-weight: 600;
            --newtab-text-primary-color: var(--link-color);
          }
          .wallpaper-input {
            height: 100px !important;
            box-shadow: inset 0 0 0 1px var(--pf-border-color) !important;
            transition: all 0.15s !important;
            --border-radius-medium: 8px;

            &:hover:active {
              transform: scale(1.025);
            }
          }
          #custom-wallpaper {
            box-shadow: none !important;
            --border-color-default: var(--pf-border-color);

            &::after {
              opacity: 0.5;
            }
          }
          .category-list {
            grid-auto-rows: 100px !important;
            gap: 10px !important;
          }
          .category-list > div {
            position: relative;
          }
          .category-list label {
            position: absolute;
            left: 10px;
            bottom: 8px;
            font-weight: 600;
            text-align: left !important;
            text-shadow: 0 1px 2px rgba(0, 0, 0, 0.25);
            color: #fff;
          }
          #custom-wallpaper {
            border-style: solid !important;
            border-width: 1px !important;
          }
          #custom-wallpaper + label {
            display: none !important;
          }
          .wallpaper-list.category {
            width: 100% !important;
            height: 100% !important;
            margin: 0 !important;
            left: 0 !important;
            transform: translateY(100%) !important;
            backdrop-filter: blur(64px);
            z-index: 2001 !important;
            overflow-y: auto;
          }
          .wallpaper-list.category.wallpaper-list-enter-done {
            transform: translateY(0) !important;
          }
          .wallpaper-list.category fieldset {
            padding-inline: 20px !important;
            gap: 10px !important;
            grid-auto-rows: 100px !important;
          }
          .arrow-button {
            margin: 16px !important;
          }
          /* settings */
          .settings-toggles {
            padding-block: 16px;
            margin-block-end: auto !important;
          }
          .toggle-button {
            margin-right: 16px !important;
            --toggle-width: 36px;
            --toggle-height: 20px;
            --toggle-background-color: light-dark(rgba(0, 0, 0, 0.04), rgba(255, 255, 255, 0.04));
            --toggle-border-color: light-dark(rgba(0, 0, 0, 0.08), rgba(255, 255, 255, 0.15));

            &::before {
              --toggle-dot-width: 12px;
              --toggle-dot-height: 12px;
              --toggle-dot-margin: 3px;
            }
          }
          .description {
            --input-space-offset: 52px !important;
          }
          #settings-link {
            width: calc(100% + 24px);
            padding: 12px 40px !important;
            margin-inline: -12px;
            margin-block-end: 0 !important;
            text-decoration: none !important;
            text-align: left;
            background-position: 12px 13px !important;
            --link-color: color-mix(in srgb, currentColor, transparent 30%);
            --link-color-hover: color-mix(in srgb, currentColor, transparent 20%);
            --border-radius-small: 6px;

            &:hover {
              background-color: color-mix(in srgb, currentColor, transparent 90%) !important;
            }
          }
          /* context menu */
          .context-menu {
            padding: 4px;
            border-radius: 8px !important;
            backdrop-filter: var(--pf-bg-blur);
          }
          .context-menu > ul {
            padding: 0 !important;
          }
          .context-menu > ul > li {
            font-size: 13px !important;
          }
          .context-menu > ul > li > a,
          .context-menu > ul > li > button {
            border-radius: 4px !important;
          }
          .context-menu > ul > li.separator {
            width: calc(100% - 20px) !important;
            margin-inline: 10px !important;
          }
          /* edit shortcut */
          .edit-topsites-wrapper .modal {
            width: fit-content !important;
            border-radius: var(--border-radius-medium) !important;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.125) !important;
            backdrop-filter: var(--pf-bg-blur);
            animation: modal 0.25s;
            animation-timing-function: cubic-bezier(0.42, 0, 0, 1);
            transform-origin: top center;
          }
          @keyframes modal {
            0% {
              transform: scale(0.75);
              filter: blur(8px);
              opacity: 0;
            }
            100% {
              transform: scale(1);
              filter: blur(0px);
              opacity: 1;
            }
          }
          .topsite-form .form-input-container {
            max-width: 600px !important;
          }
          .topsite-form .form-wrapper {
            min-width: 260px;
          }
          .topsite-form label {
            --font-size-large: 14px;
          }
          .topsite-form span {
            font-size: 13px !important;
            font-weight: 600;
            opacity: 0.5;
          }
          .topsite-form .form-wrapper input[type="text"] {
            height: 36px !important;
          }
          .topsite-form .top-site-outer {
            display: flex !important;
            align-items: center;
            justify-content: center;
            min-width: 220px;
            margin-block-start: 0 !important;
            border: 1px solid var(--pf-border-color);
          }
          .fields-and-preview .top-site-outer .top-site-button {
            text-decoration: none !important;
            color-scheme: light dark;
          }
          .topsite-form .actions {
            justify-content: space-between !important;
          }
          .topsite-form .actions button {
            font-size: 14px !important;
            margin-inline-start: 0 !important;
          }
          /* weather */
          .weatherCard {
            backdrop-filter: var(--pf-bg-blur);
          }
          .weatherInfoLink,
          .weatherButtonContextMenuWrapper {
            --newtab-weather-background-color: light-dark(rgba(255, 255, 255, 0.65), rgba(0, 0, 0, 0.5));
          }
          .weatherButtonContextMenuWrapper {
            width: 32px !important;
          }
          .weatherButtonContextMenuWrapper::after {
            display: none !important;
          }
          /* attribution */
          .wallpaper-attribution {
            background-color: rgba(0, 0, 0, 0.15) !important;
            color: rgba(255, 255, 255, 0.7) !important;
            margin-left: 20px;
            margin-block: 0;
            padding: 6px 12px !important;
            border-radius: 999px;
            backdrop-filter: var(--pf-bg-blur);
            --font-size-small: 12px;
          }
          .wallpaper-attribution a {
            color: #fff !important;
            font-weight: 600;
            text-decoration: none;
          }
        }
      '';
    };
  };
}
