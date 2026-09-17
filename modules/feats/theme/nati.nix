{inputs, ...}: {
  flake.nixosModules.nati-custom = {
    pkgs,
    lib,
    config,
    username,
    homePath,
    font,
    junaAllThemes,
    ...
  }: let
    cfg = config.nati;
    wrapLib = import ../../../lib/wrappers.nix {inherit pkgs lib;};

    allApps = import ../../../wrapped/all.nix {inherit pkgs lib inputs homePath font;};
    themedApps = lib.filterAttrs (_: app: app.themed) allApps;
    wantedApps = lib.filterAttrs (name: _: builtins.elem name cfg.wantedApps) themedApps;

    buildTheme = name: themeData: let
      gtkThemeName = themeData.gtk.name;
      iconThemeName = themeData.icon.name;
      palette = themeData.colors;
      wallpapers = themeData.wallpapers;

      appEntriesList =
        lib.mapAttrsToList (
          _: app:
            lib.mapAttrsToList (
              fileName: content: {
                name = fileName;
                path = pkgs.writeText fileName content;
              }
            ) (app.templates palette)
        )
        wantedApps;

      flatEntries = lib.concatLists (
        appEntriesList
        ++ [
          [
            {
              name = "wallpapers";
              path = wallpapers;
            }
          ]
        ]
      );

      drv = pkgs.linkFarm "theme-${name}" flatEntries;
    in {
      path = "${drv}";
      gtk = gtkThemeName;
      icon = iconThemeName;
      font = font;
      font_size = 12;
      cursor_theme = "Nordzy-cursors";
      cursor_size = 24;
    };

    themes = lib.mapAttrs buildTheme junaAllThemes;

    themeManifest = pkgs.writeText "manifest.json" (builtins.toJSON (
      builtins.mapAttrs (_: theme: {
        path = theme.path;
        gtk = theme.gtk;
        icon = theme.icon;
        font = theme.font;
        font_size = theme.font_size;
        cursor_theme = theme.cursor_theme;
        cursor_size = theme.cursor_size;
      })
      themes
    ));

    gtkPackages = lib.unique (
      lib.mapAttrsToList (_: themeData: themeData.gtk.package) junaAllThemes
    );

    iconPackages = lib.unique (
      lib.mapAttrsToList (_: themeData: themeData.icon.package) junaAllThemes
    );

    onSwitchScripts =
      lib.mapAttrs'
      (name: app: lib.nameValuePair name (pkgs.writeShellScript "nati-onswitch-${name}" app.onSwitch))
      (lib.filterAttrs (_: app: app ? onSwitch) wantedApps);

    onSwitchDir = pkgs.linkFarm "nati-onswitch" (
      lib.mapAttrsToList (name: script: {
        inherit name;
        path = script;
      })
      onSwitchScripts
    );
  in {
    options.nati.wantedApps = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [];
      description = "App names (matching wrappedApps/all.nix keys) to include in theme \
        builds and install as packages.";
    };

    config.users.users.${username}.packages =
      map (name: allApps.${name}.wrapper pkgs wrapLib)
      (builtins.filter (name: allApps.${name}.installViaNati or true) cfg.wantedApps);

    config.systemd.user.tmpfiles.rules =
      [
        "d %h/.local/theme 0755 - - -"
        "L+ %h/.local/theme/manifest.json - - - - ${themeManifest}"
        "L+ %h/.local/theme/onswitch - - - - ${onSwitchDir}"
      ]
      ++ lib.concatMap
      (name: allApps.${name}.tmpFilesRules or [])
      cfg.wantedApps;

    config.environment.systemPackages = gtkPackages ++ iconPackages ++ [pkgs.nordzy-cursor-theme];
  };
}
