{
  flake.homeModules.swaync = {
    lib,
    font,
    junaTheme,
    ...
  }: {
    systemd.user.services.swaync = lib.mkForce {};

    services.swaync = {
      enable = true;
      settings = {
        "$schema" = "/etc/xdg/swaync/configSchema.json";

        positionX = "right";
        positionY = "top";
        control-center-positionX = "left";
        control-center-positionY = "none";
        control-center-margin-top = 8;
        control-center-margin-bottom = 8;
        control-center-margin-right = 8;
        control-center-margin-left = 7;
        control-center-width = 500;
        control-center-height = 1200;
        fit-to-screen = true;

        layer = "overlay";
        control-center-layer = "overlay";
        cssPriority = "user";
        notification-icon-size = 64;
        notification-body-image-height = 100;
        notification-body-image-width = 200;
        notification-inline-replies = true;
        timeout = 10;
        timeout-low = 5;
        timeout-critical = 0;
        notification-window-width = 500;
        keyboard-shortcuts = true;
        image-visibility = "when-available";
        transition-time = 200;
        hide-on-clear = true;
        hide-on-action = true;
        script-fail-notify = true;

        widgets = [
          "inhibitors"
          "title"
          "dnd"
          "notifications"
          "mpris"
        ];
        widget-config = {
          inhibitors = {
            text = "Inhibitors";
            button-text = "Clear All";
            clear-all-button = true;
          };
          title = {
            text = "Notifications";
            clear-all-button = false;
            button-text = "Clear All";
          };
          dnd = {
            text = "Do Not Disturb";
          };
          label = {
            max-lines = 5;
            text = "Label Text";
          };
          mpris = {
            image-size = 96;
            image-radius = 12;
          };
        };
      };
      style = ''
        @define-color cc-bg ${junaTheme.colors.base01};
        @define-color noti-bg ${junaTheme.colors.base01};
        @define-color noti-bg-darker ${junaTheme.colors.base00};
        @define-color noti-bg-hover ${junaTheme.colors.base02};
        @define-color noti-bg-focus ${junaTheme.colors.base02};
        @define-color text-color ${junaTheme.colors.base05};
        @define-color text-color-disabled ${junaTheme.colors.base04};
        @define-color bg-selected ${junaTheme.colors.base02};

        window {
            background: transparent;
        }

        * {
            font-family: ${font};
            font-weight: bold;
            font-size: 15px;
        }

        .notification-row {
            outline: none;
            margin: 10px;
            padding: 0;
            background: @cc-bg;
            border-radius: 8px;
        }

        .control-center .notification-row:hover .notification-content {
            background: @noti-bg-darker;
        }

        .notification {
            background: @cc-bg;
            margin: 0px;
            padding: 0;
            border-radius: 8px;
            overflow: hidden;
        }

        .notification-content {
            background: @cc-bg;
            padding: 12px;
            border-radius: 8px;
            margin: 0;
            border: 1px solid ${junaTheme.colors.base03};
            overflow: hidden;
        }

        .notification-default-action {
            background: @cc-bg;
            border-radius: 8px;
            padding: 0;
            margin: 0;
        }

        .notification-action {
            color: ${junaTheme.colors.base10};
            border-top: none;
            border-radius: 4px;
            background: ${junaTheme.colors.base00};
            margin: 4px;
            padding: 6px;
        }

        .notification-default-action:hover,
        .notification-action:hover {
            color: ${junaTheme.colors.base09};
            background: ${junaTheme.colors.base02};
        }

        .summary {
            padding-top: 4px;
            font-size: 13px;
            color: ${junaTheme.colors.base09};
        }

        .time {
            font-size: 11px;
            color: ${junaTheme.colors.base09};
            margin-right: 24px;
        }

        .body {
            font-size: 12px;
            color: ${junaTheme.colors.base09};
        }

        row {
            background: transparent;
        }

        row:last-child {
            background: transparent;
        }

        .control-center {
            background: @cc-bg;
            border-radius: 12px;
            border: 1px solid ${junaTheme.colors.base03};
        }

        .control-center-list {
            background: transparent;
        }

        .control-center-list-placeholder {
            opacity: .5;
        }

        .floating-notifications {
            background: transparent;
        }

        .blank-window {
            background: transparent;
        }

        .widget-title {
            color: ${junaTheme.colors.base09};
            background: @noti-bg-darker;
            padding: 8px 12px;
            margin: 10px 10px 5px 10px;
            font-size: 1.3rem;
            border-radius: 8px;
            border: 1px solid ${junaTheme.colors.base03};
        }

        .widget-title>button {
            font-size: 0.9rem;
            color: ${junaTheme.colors.base09};
            text-shadow: none;
            background: @noti-bg;
            box-shadow: none;
            border-radius: 6px;
            padding: 4px 8px;
        }

        .widget-title>button:hover {
            background: ${junaTheme.colors.base09};
            color: @noti-bg-darker;
        }

        .widget-dnd {
            background: @noti-bg-darker;
            padding: 8px 12px;
            margin: 5px 10px 10px 10px;
            border-radius: 8px;
            font-size: 1.1rem;
            color: ${junaTheme.colors.base09};
            border: 1px solid ${junaTheme.colors.base03};
        }

        .widget-dnd>switch {
            border-radius: 6px;
            background: ${junaTheme.colors.base01};
        }

        .widget-dnd>switch:checked {
            background: ${junaTheme.colors.base10};
        }

        .widget-dnd>switch slider {
            background: @cc-bg;
            border-radius: 6px;
        }

        .widget-dnd>switch:checked slider {
            background: @cc-bg;
            border-radius: 6px;
        }

        .widget-label {
            margin: 10px 10px 5px 10px;
        }

        .widget-label>label {
            font-size: 1rem;
            color: @text-color;
        }

        .widget-mpris {
            color: @text-color;
            background: @noti-bg-darker;
            padding: 12px;
            margin: 5px 10px 20px 10px;
            border-radius: 8px;
            border: 1px solid ${junaTheme.colors.base03};
        }

        .widget-mpris > box > button {
            border-radius: 6px;
        }

        .widget-mpris-player {
            padding: 5px 10px;
            margin: 10px;
        }

        .widget-mpris-title {
            font-weight: 700;
            font-size: 1.2rem;
        }

        .widget-mpris-subtitle {
            font-size: 1.0rem;
        }

        .widget-buttons-grid {
            font-size: 1.1rem;
            padding: 8px;
            margin: 5px 10px 10px 10px;
            border-radius: 8px;
            background: @noti-bg-darker;
            border: 1px solid ${junaTheme.colors.base03};
        }

        .widget-buttons-grid>flowbox>flowboxchild>button {
            margin: 4px;
            background: @cc-bg;
            border-radius: 6px;
            color: @text-color;
            padding: 6px;
        }

        .widget-buttons-grid>flowbox>flowboxchild>button:hover {
            background: ${junaTheme.colors.base13};
            color: @cc-bg;
        }

        .widget-menubar>box>.menu-button-bar>button {
            border: none;
            background: transparent;
        }

        .topbar-buttons>button {
            border: none;
            background: transparent;
        }

      '';
    };
  };
}
