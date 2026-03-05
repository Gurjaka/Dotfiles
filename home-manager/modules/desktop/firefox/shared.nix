{pkgs, ...}: {
  mkPolicies = {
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

  mkSearch = {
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

  mkBookmarks = {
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
}
