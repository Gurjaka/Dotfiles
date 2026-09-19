{
  pkgs,
  font,
  ...
}: let
  settings = {
    autoUpdate = false;
    autoUpdateNotification = false;
    notifyAboutUpdates = false;
    useQuickCss = true;

    enabledThemes = [
      "vesktop.theme.css"
    ];

    plugins = {
      ChatInputButtonAPI.enabled = true;
      CommandsAPI.enabled = true;
      MessageAccessoriesAPI.enabled = true;
      MessageEventsAPI.enabled = true;
      MessagePopoverAPI.enabled = true;
      MessageUpdaterAPI.enabled = true;
      ServerListAPI.enabled = true;
      BetterGifPicker.enabled = true;
      BetterNotesBox.enabled = true;
      BetterRoleContext.enabled = true;
      BetterRoleDot.enabled = true;
      BetterSettings.enabled = true;
      BetterUploadButton.enabled = true;
      BiggerStreamPreview.enabled = true;
      BlurNSFW.enabled = true;
      CallTimer.enabled = true;
      ClearURLs.enabled = true;
      DisableCallIdle.enabled = true;
      EmoteCloner.enabled = true;
      FakeNitro.enabled = true;
      FakeProfileThemes.enabled = true;
      FavoriteEmojiFirst.enabled = true;
      FavoriteGifSearch.enabled = true;
      FixCodeblockGap.enabled = true;
      FixSpotifyEmbeds.enabled = true;
      FixYoutubeEmbeds.enabled = true;
      ForceOwnerCrown.enabled = true;
      InvisibleChat.enabled = true;
      NoBlockedMessages.enabled = true;
      NotificationVolume.enabled = true;
      OnePingPerDM.enabled = true;
      PermissionFreeWill.enabled = true;
      PermissionsViewer.enabled = true;
      PinDMs.enabled = true;
      ReadAllNotificationsButton.enabled = true;
      ShowHiddenChannels.enabled = true;
      ShowMeYourName.enabled = true;
      SilentTyping.enabled = true;
      SpotifyControls.enabled = true;
      SpotifyCrack.enabled = true;
      SpotifyShareCommands.enabled = true;
      UserSettingsAPI.enabled = true;
      ViewIcons.enabled = true;
      WhoReacted.enabled = true;
    };
  };

  settingsJson = pkgs.writeText "vesktop-settings.json" (builtins.toJSON settings);
in {
  programs.nati.apps.vesktop = {
    enable = true;
    wrapper = pkgs: wrapLib:
      wrapLib.wrapFlags {
        name = "vesktop";
        pkg = pkgs.vesktop;
        bin = "vesktop";
        flags = "--ozone-platform=wayland --enable-features=UseOzonePlatform,WaylandWindowDecorations";
      };
    tmpFilesRules = [
      "L+ %h/.config/vesktop/settings.json - - - - ${settingsJson}"
      "L+ %h/.config/vesktop/settings/settings.json - - - - ${settingsJson}"
    ];
    templates = palette: {
      "vesktop.theme.css" = {
        content = ''
          @import url('https://refact0r.github.io/midnight-discord/build/midnight.css');

          body {
              --font: '${font}';

              --gap: 12px;
              --divider-thickness: 4px;

              --animations: on;
              --list-item-transition: 0.2s ease;
              --dms-icon-svg-transition: 0.4s ease;

              --move-top-bar-buttons: off;
              --custom-app-top-bar-height: 32px;

              --custom-window-controls: on;
              --window-control-size: 14px;

              --dms-icon: on;
              --dms-icon-svg-url: url('https://upload.wikimedia.org/wikipedia/commons/c/c4/Font_Awesome_5_solid_moon.svg');
              --dms-icon-svg-size: 90%;
              --dms-icon-color-before: var(--icon-secondary);
              --dms-icon-color-after: var(--white);

              --dms-background: off;
              --dms-background-image-url: url("");
              --dms-background-image-size: cover;
              --dms-background-color: linear-gradient(70deg, ${palette.base08}, ${palette.base15}, ${palette.base11});

              --background-image: off;
              --background-image-url: url("");

              --transparency-tweaks: off;
              --remove-bg-layer: off;
              --panel-blur: off;
              --blur-amount: 12px;
              --bg-floating: ${palette.base00};

              --flipped-chatbar: on;
              --chatbar-height: 47px;
              --chatbar-padding: 8px;
              --small-user-panel: off;
          }

          :root {
              --colors: on;

              --text-0: ${palette.base00};
              --text-1: ${palette.base06};
              --text-2: ${palette.base05};
              --text-3: ${palette.base05};
              --text-4: ${palette.base04};
              --text-5: ${palette.base03};

              --bg-1: ${palette.base03};
              --bg-2: ${palette.base02};
              --bg-3: ${palette.base00};
              --bg-4: ${palette.base01};

              --hover: color-mix(in srgb, ${palette.base06} 5%, transparent);
              --active: color-mix(in srgb, ${palette.base06} 8%, transparent);
              --active-2: color-mix(in srgb, ${palette.base06} 12%, transparent);
              --message-hover: color-mix(in srgb, ${palette.base06} 3%, transparent);

              --accent-1: ${palette.base08};
              --accent-2: ${palette.base11};
              --accent-3: ${palette.base12};
              --accent-4: ${palette.base13};
              --accent-5: ${palette.base14};
              --accent-new: ${palette.base09};

              --mention: linear-gradient(to right, color-mix(in srgb, ${palette.base11}, transparent 90%) 40%, transparent);
              --mention-hover: linear-gradient(to right, color-mix(in srgb, ${palette.base11}, transparent 95%) 40%, transparent);
              --reply: linear-gradient(to right, color-mix(in srgb, ${palette.base04}, transparent 90%) 40%, transparent);
              --reply-hover: linear-gradient(to right, color-mix(in srgb, ${palette.base04}, transparent 95%) 40%, transparent);

              --online: ${palette.base14};
              --dnd: ${palette.base11};
              --idle: ${palette.base10};
              --streaming: ${palette.base13};
              --offline: ${palette.base03};

              --border-light: color-mix(in srgb, ${palette.base06} 5%, transparent);
              --border: color-mix(in srgb, ${palette.base06} 10%, transparent);
              --button-border: color-mix(in srgb, ${palette.base06} 10%, transparent);

              --red-1: ${palette.base08};
              --red-2: ${palette.base08};
              --red-3: ${palette.base08};
              --red-4: ${palette.base08};
              --red-5: ${palette.base08};

              --green-1: ${palette.base11};
              --green-2: ${palette.base11};
              --green-3: ${palette.base11};
              --green-4: ${palette.base11};
              --green-5: ${palette.base11};

              --blue-1: ${palette.base13};
              --blue-2: ${palette.base13};
              --blue-3: ${palette.base13};
              --blue-4: ${palette.base13};
              --blue-5: ${palette.base13};

              --yellow-1: ${palette.base10};
              --yellow-2: ${palette.base10};
              --yellow-3: ${palette.base10};
              --yellow-4: ${palette.base10};
              --yellow-5: ${palette.base10};

              --orange-1: ${palette.base09};
              --orange-2: ${palette.base09};
              --orange-3: ${palette.base09};
              --orange-4: ${palette.base09};
              --orange-5: ${palette.base09};

              --purple-1: ${palette.base14};
              --purple-2: ${palette.base14};
              --purple-3: ${palette.base14};
              --purple-4: ${palette.base14};
              --purple-5: ${palette.base14};

              --text-muted: var(--text-3);
              --text-normal: var(--text-2);
              --channels-default: var(--text-2);
              --interactive-normal: var(--text-3);
              --interactive-hover: var(--text-2);
              --interactive-active: var(--accent-2);
              --header-primary: var(--text-1);
              --header-secondary: var(--text-3);
              --text-link: var(--blue-2);
              --info-warning-foreground: var(--yellow-2);
              --info-danger-foreground: var(--red-2);
              --status-danger: var(--red-2);
              --status-warning: var(--yellow-2);
              --status-positive: var(--green-2);
          }
        '';
        dest = "$HOME/.config/vesktop/themes";
      };
    };
  };
}
