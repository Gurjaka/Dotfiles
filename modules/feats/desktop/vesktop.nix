{
  flake.homeModules.vesktop = {
    font,
    junaTheme,
    ...
  }: {
    programs.vesktop = {
      enable = true;
      settings = {
        appBadge = false;
        arRPC = true;
        checkUpdates = false;
        customTitleBar = false;
        disableMinSize = true;
        splashBackground = "${junaTheme.colors.base00}";
        splashColor = "${junaTheme.colors.base05}";
        splashTheming = true;
        staticTitle = true;
        hardwareAcceleration = true;
        discordBranch = "stable";
      };

      vencord = {
        useSystem = true;
        settings = {
          autoUpdate = false;
          autoUpdateNotification = false;
          notifyAboutUpdates = false;
          useQuickCss = true;

          enabledThemes = [
            "juna.theme.css"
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
      };
    };

    xdg.configFile."vesktop/themes/juna.theme.css".text = ''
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
          --dms-background-color: linear-gradient(70deg, ${junaTheme.colors.base08}, ${junaTheme.colors.base15}, ${junaTheme.colors.base11});

          --background-image: off;
          --background-image-url: url("");

          --transparency-tweaks: off;
          --remove-bg-layer: off;
          --panel-blur: off;
          --blur-amount: 12px;
          --bg-floating: ${junaTheme.colors.base00};

          --flipped-chatbar: on;
          --chatbar-height: 47px;
          --chatbar-padding: 8px;
          --small-user-panel: off;
      }

      :root {
          --colors: on;

          --text-0: ${junaTheme.colors.base00};
          --text-1: ${junaTheme.colors.base06};
          --text-2: ${junaTheme.colors.base05};
          --text-3: ${junaTheme.colors.base05};
          --text-4: ${junaTheme.colors.base04};
          --text-5: ${junaTheme.colors.base03};

          --bg-1: ${junaTheme.colors.base03};
          --bg-2: ${junaTheme.colors.base02};
          --bg-3: ${junaTheme.colors.base00};
          --bg-4: ${junaTheme.colors.base01};

          --hover: color-mix(in srgb, ${junaTheme.colors.base06} 5%, transparent);
          --active: color-mix(in srgb, ${junaTheme.colors.base06} 8%, transparent);
          --active-2: color-mix(in srgb, ${junaTheme.colors.base06} 12%, transparent);
          --message-hover: color-mix(in srgb, ${junaTheme.colors.base06} 3%, transparent);

          --accent-1: ${junaTheme.colors.base08};
          --accent-2: ${junaTheme.colors.base11};
          --accent-3: ${junaTheme.colors.base12};
          --accent-4: ${junaTheme.colors.base13};
          --accent-5: ${junaTheme.colors.base14};
          --accent-new: ${junaTheme.colors.base09};

          --mention: linear-gradient(to right, color-mix(in srgb, ${junaTheme.colors.base11}, transparent 90%) 40%, transparent);
          --mention-hover: linear-gradient(to right, color-mix(in srgb, ${junaTheme.colors.base11}, transparent 95%) 40%, transparent);
          --reply: linear-gradient(to right, color-mix(in srgb, ${junaTheme.colors.base04}, transparent 90%) 40%, transparent);
          --reply-hover: linear-gradient(to right, color-mix(in srgb, ${junaTheme.colors.base04}, transparent 95%) 40%, transparent);

          --online: ${junaTheme.colors.base14};
          --dnd: ${junaTheme.colors.base11};
          --idle: ${junaTheme.colors.base10};
          --streaming: ${junaTheme.colors.base13};
          --offline: ${junaTheme.colors.base03};

          --border-light: color-mix(in srgb, ${junaTheme.colors.base06} 5%, transparent);
          --border: color-mix(in srgb, ${junaTheme.colors.base06} 10%, transparent);
          --button-border: color-mix(in srgb, ${junaTheme.colors.base06} 10%, transparent);

          --red-1: ${junaTheme.colors.base08};
          --red-2: ${junaTheme.colors.base08};
          --red-3: ${junaTheme.colors.base08};
          --red-4: ${junaTheme.colors.base08};
          --red-5: ${junaTheme.colors.base08};

          --green-1: ${junaTheme.colors.base11};
          --green-2: ${junaTheme.colors.base11};
          --green-3: ${junaTheme.colors.base11};
          --green-4: ${junaTheme.colors.base11};
          --green-5: ${junaTheme.colors.base11};

          --blue-1: ${junaTheme.colors.base13};
          --blue-2: ${junaTheme.colors.base13};
          --blue-3: ${junaTheme.colors.base13};
          --blue-4: ${junaTheme.colors.base13};
          --blue-5: ${junaTheme.colors.base13};

          --yellow-1: ${junaTheme.colors.base10};
          --yellow-2: ${junaTheme.colors.base10};
          --yellow-3: ${junaTheme.colors.base10};
          --yellow-4: ${junaTheme.colors.base10};
          --yellow-5: ${junaTheme.colors.base10};

          --orange-1: ${junaTheme.colors.base09};
          --orange-2: ${junaTheme.colors.base09};
          --orange-3: ${junaTheme.colors.base09};
          --orange-4: ${junaTheme.colors.base09};
          --orange-5: ${junaTheme.colors.base09};

          --purple-1: ${junaTheme.colors.base14};
          --purple-2: ${junaTheme.colors.base14};
          --purple-3: ${junaTheme.colors.base14};
          --purple-4: ${junaTheme.colors.base14};
          --purple-5: ${junaTheme.colors.base14};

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
  };
}
