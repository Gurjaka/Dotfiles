{junaTheme, ...}: {
  mkParfaitCss = browser: user: {
    programs."${browser}".profiles."${user}".userChrome = ''
      /* global variables */
      :root {
        /* sizes */
        --pf-icon-size: 16px;
        --pf-pinned-height: 48px;
        --pf-tab-height: 36px;
        --pf-topbar-height: 46px;
        --pf-bookmarks-height: 40px;
        --pf-sidebar-width: 240px;
        --pf-urlbar-height: 36px;
        --pf-urlbar-width-max: 720px;
        --pf-urlbar-input-height: 56px;
        --pf-urlbar-result-height: 48px;
        --pf-separation: 8px;
        --pf-browser-separation: 10px;
        --pf-tl-size: 12px;
        --pf-tl-margin: var(--pf-tl-width);
        --pf-tl-padding: 14px 4px;
        --pf-tl-gap: 8px;
        --pf-titlebar-windows: 138px;
        --pf-toolbaritem-size: 32px;
        --pf-toolbar-spacing: 2px;
        --pf-sidebar-min: 210px;
        --pf-sidebar-collapsed: 52px;
        --pf-browser-separation-inline: 0 var(--pf-browser-separation);
        --pf-tab-group-preview-width: 260px;
        --pf-fl-trigger-width: 12px;
        --pf-findbar-width: 320px;
        --pf-extensions-width: 228px;
        --pf-sidebar-btn-margin: 0px;

        /* calc */
        --pf-tl-width: calc((var(--pf-tl-size) * 3) + (var(--pf-tl-gap) * 2) + 18px);
        --pf-sidebar-gutter: calc((var(--pf-sidebar-width) - var(--pf-sidebar-min)) + var(--pf-tl-margin));
        --pf-sidebar-margin: calc(var(--pf-urlbar-height) + var(--pf-separation) - var(--tab-block-margin));
        --pf-topbar-margin: calc(var(--pf-browser-separation) - var(--pf-topbar-height));
        --pf-collapsed-width: calc(var(--pf-tl-width) - var(--pf-separation));
        --pf-bookmarks-margin: calc(var(--pf-sidebar-width) + var(--pf-separation));

        /* corner radii */
        --pf-border-radius: 12px;
        --pf-border-radius-small: 8px;
        --pf-border-radius-xsmall: 4px;
        --pf-urlbar-fl-radius: 12px;
        --pf-urlbar-result-radius: 8px;
        --pf-window-radius: 12px;
        --pf-browser-radius: max(5px, calc(var(--pf-window-radius) - (var(--pf-separation) / 2)));

        /* colors */
        --pf-accent-color: ${junaTheme.colors.base08};
        --pf-accent-text-color: color-mix(in srgb, var(--pf-accent-color), var(--pf-text-color) 30%);
        --pf-browser-bgcolor-mix: light-dark(white, black);
        --pf-browser-bgcolor: color-mix(in oklab, var(--pf-accent-color), var(--pf-browser-bgcolor-mix) var(--pf-browser-contrast));
        --pf-browser-bgcolor-transparent: light-dark(rgba(255, 255, 255, 0.6), rgba(0, 0, 0, 0.6));
        --pf-browser-opacity: 50%;
        --pf-browser-contrast: 25%;
        --pf-sidebar-bgcolor-1: light-dark(${junaTheme.colors.base06}, ${junaTheme.colors.base00});
        --pf-sidebar-bgcolor-2: light-dark(${junaTheme.colors.base06}, ${junaTheme.colors.base00});
        --pf-panel-bgcolor: light-dark(${junaTheme.colors.base06}, ${junaTheme.colors.base00});
        --pf-panel-bgcolor-transparent: light-dark(rgba(255, 255, 255, 0.875), rgba(25, 26, 26, 0.925));
        --pf-text-color: ${junaTheme.colors.base05};
        --pf-text-color-inactive: ${junaTheme.colors.base03};
        --pf-icon-color: light-dark(rgba(91, 91, 102, 0.9), ${junaTheme.colors.base05});
        --pf-icon-color-active: color-mix(in srgb, var(--pf-icon-color), var(--toolbar-color) 60%);
        --pf-menu-color: ${junaTheme.colors.base06};
        --pf-toolbar-bgcolor: ${junaTheme.colors.base01};
        --pf-toolbar-bgcolor-hover: ${junaTheme.colors.base02};
        --pf-toolbar-bgcolor-active: ${junaTheme.colors.base03};
        --pf-toolbar-bgcolor-inactive: ${junaTheme.colors.base01};
        --pf-urlbar-bgcolor: light-dark(${junaTheme.colors.base06}, ${junaTheme.colors.base00});
        --pf-urlbar-bgcolor-transparent: light-dark(rgba(255, 255, 255, 0.875), rgba(25, 26, 26, 0.925));
        --pf-urlbar-border: inset 0 0 0 1px light-dark(rgba(0, 0, 0, 0.125), rgba(255, 255, 255, 0.15)), 0 0 0 1px light-dark(rgba(0, 0, 0, 0.0125), black);
        --pf-border-color: color-mix(in srgb, currentColor, transparent 87%);
        --pf-shadow-medium: 0 4px 16px rgba(0, 0, 0, 0.1);
        --pf-shadow-large: 0 4px 8px rgba(0, 0, 0, 0.075), 0 24px 48px rgba(0, 0, 0, 0.175);

        /* traffic lights */
        --pf-tl-min-color: ${junaTheme.colors.base13};
        --pf-tl-max-color: ${junaTheme.colors.base14};
        --pf-tl-close-color: ${junaTheme.colors.base11};
        --pf-tl-border: light-dark(rgba(0, 0, 0, 0.1), rgba(255, 255, 255, 0.15));
        --pf-tl-mono: light-dark(rgba(0, 0, 0, 0.1), rgba(255, 255, 255, 0.15));

        /* other */
        --pf-background-filter: blur(8px);
        --pf-acrylic-filter: blur(72px) brightness(1.6) saturate(1.4);

        /* horizontal layout */
        @media not -moz-pref("sidebar.verticalTabs") {
          --pf-tl-padding: 16px 10px;
        }

        /* density: compact mode */
        &[uidensity="compact"] {
          --pf-tab-height: 30px;
          --pf-pinned-height: 40px;
          --pf-urlbar-height: 32px;
          --pf-urlbar-result-height: 32px;
        }
        /* density: touch mode */
        &[uidensity="touch"] {
          --pf-tab-height: 40px;
          --pf-pinned-height: 56px;
          --pf-urlbar-height: 36px;
        }

        /* bg: opacity */
        @media -moz-pref("parfait.bg.opacity", 1) { --pf-browser-opacity: 25%; }
        @media -moz-pref("parfait.bg.opacity", 2) { --pf-browser-opacity: 50%; }
        @media -moz-pref("parfait.bg.opacity", 3) { --pf-browser-opacity: 75%; }
        @media -moz-pref("parfait.bg.opacity", 4) { --pf-browser-opacity: 100%; }

        /* bg: contrast */
        @media -moz-pref("parfait.bg.contrast", 1) { --pf-browser-contrast: 75%; }
        @media -moz-pref("parfait.bg.contrast", 2) { --pf-browser-contrast: 50%; }
        @media -moz-pref("parfait.bg.contrast", 3) { --pf-browser-contrast: 25%; }
        @media -moz-pref("parfait.bg.contrast", 4) { --pf-browser-contrast: 0%; }

        /* sidebar width */
        @media -moz-pref("parfait.sidebar.width.preset", 1) { --pf-sidebar-width: 220px; }
        @media -moz-pref("parfait.sidebar.width.preset", 2) { --pf-sidebar-width: 240px; }
        @media -moz-pref("parfait.sidebar.width.preset", 3) { --pf-sidebar-width: 260px; }
        @media -moz-pref("parfait.sidebar.width.preset", 4) { --pf-sidebar-width: 280px; }
        @media -moz-pref("parfait.sidebar.width.preset", 5) { --pf-sidebar-width: 300px; }

        /* preset: roundness */
        @media -moz-pref("parfait.theme.roundness.preset", 1) {
          --pf-border-radius: 12px;
          --pf-border-radius-small: 8px;
          --pf-border-radius-xsmall: 4px;
        }
        @media -moz-pref("parfait.theme.roundness.preset", 2) {
          --pf-border-radius: 6px;
          --pf-border-radius-small: 4px;
          --pf-border-radius-xsmall: 4px;
        }

        /* browser radius */
        @media (-moz-platform: windows) { --pf-window-radius: 8px; }
        @media (-moz-platform: macos) { --pf-window-radius: 12px; }
        @media (-moz-mac-tahoe-theme) { --pf-window-radius: 16px; }

        /* traffic lights */
        @media -moz-pref("parfait.traffic-lights.enabled") { --pf-tl-margin: 0px; }
        @media (-moz-platform: macos) { --pf-tl-margin: -2px; }
        @media (-moz-mac-tahoe-theme) {
          --pf-tl-size: 14px;
          --pf-tl-margin: -8px;
        }

        /* borderless */
        @media -moz-pref("parfait.window.borderless") {
          --pf-topbar-margin: calc(0px - var(--pf-topbar-height));
        }

        /* animation */
        --pf-ts-15: 0.15s;
        --pf-ts-25: 0.25s;
        --pf-ts-50: 0.50s;
        --pf-ts-65: 0.65s;

        @media -moz-pref("parfait.animations.enabled", false) or (prefers-reduced-motion: reduce) {
          --pf-ts-15: 0s;
          --pf-ts-25: 0s;
          --pf-ts-50: 0s;
          --pf-ts-65: 0s;
        }

        /* effects */
        --pf-fx-bounce: cubic-bezier(0.47, 1.84 , 0.41, 0.8);
        --pf-fx-sidebar: cubic-bezier(0.125, 1.125, 0.25, 1.0125);
        --pf-fx-folder: cubic-bezier(0.42, 0, 0, 1);

        /* timings */
        --pf-topbar-delay: 0.15s;

        /* firefox */
        --border-radius-medium: var(--pf-border-radius) !important;
        --urlbar-icon-border-radius: var(--pf-border-radius-small) !important;

        --focus-outline-color: var(--pf-accent-color) !important;
        --urlbar-box-bgcolor: transparent !important;
        --urlbar-box-focus-bgcolor: transparent !important;
        --urlbarView-separator-color: light-dark(rgba(0, 0, 0, 0.075), rgba(255, 255, 255, 0.1)) !important;
        --urlbarView-hover-background: var(--pf-toolbar-bgcolor-hover) !important;
        --tab-hover-background-color: var(--pf-toolbar-bgcolor-hover) !important;
        --button-background-color: var(--pf-toolbar-bgcolor) !important;
        --button-background-color-hover: var(--pf-toolbar-bgcolor-hover) !important;
        --button-background-color-active: var(--pf-toolbar-bgcolor-active) !important;
      }
      /*
        Parfait - browser.css
        https://github.com/reizumii/parfait
      */

      /* window: background */
      :root:not([lwtheme]) {
        @media -moz-pref("parfait.bg.transparent") {
          --toolbox-bgcolor: var(--pf-browser-bgcolor-transparent) !important;
        }
        @media -moz-pref("parfait.bg.accent-color") {
          --toolbox-bgcolor: color-mix(in oklab, transparent, var(--pf-browser-bgcolor) var(--pf-browser-opacity)) !important;
          --pf-sidebar-bgcolor-1: var(--pf-browser-bgcolor);
          --pf-sidebar-bgcolor-2: var(--pf-browser-bgcolor);

          @media -moz-pref("parfait.bg.gradient") {
            --pf-bg-gradient-fade: color-mix(in oklab, var(--pf-browser-bgcolor), var(--pf-browser-bgcolor-mix) 50%);
            --pf-bg-gradient-1: color-mix(in oklab, transparent, var(--pf-bg-gradient-fade) var(--pf-browser-opacity));
            --pf-bg-gradient-2: color-mix(in oklab, transparent, var(--pf-browser-bgcolor) var(--pf-browser-opacity));
            --toolbox-bgcolor: linear-gradient(var(--pf-bg-gradient-1), var(--pf-bg-gradient-2)) !important;

            .browser-toolbox-background {
              background: var(--pf-bg-gradient-1) !important;
            }
            #browser {
              background: var(--toolbox-bgcolor) !important;
            }
          }
          /* expand on hover */
          &[sidebar-expand-on-hover] #sidebar-main:is([sidebar-launcher-expanded], [sidebar-ongoing-animations]) {
            background: var(--toolbox-bgcolor) !important;
          }
        }
      }

      /* macos: window transparency */
      :root {
        @media (-moz-platform: macos) and (not (prefers-reduced-transparency)) {
          appearance: -moz-sidebar !important;
        }
      }

      /* lwt theming */
      :root[lwtheme] {
        --pf-accent-color: var(--toolbarbutton-icon-fill);
        --pf-text-color: var(--lwt-text-color);
        --pf-icon-color: var(--toolbarbutton-icon-fill);
        --pf-sidebar-bgcolor-1: var(--toolbox-bgcolor);
        --pf-sidebar-bgcolor-2: var(--toolbox-bgcolor);

        .browser-toolbox-background {
          background-color: var(--lwt-accent-color);
        }
        #navigator-toolbox {
          &::before {
            content: "";
            width: 100%;
            height: 100%;
            position: absolute;
            background: linear-gradient(transparent 75%, var(--toolbox-bgcolor));
          }
        }
        &[sidebar-expand-on-hover] #sidebar-main {
          background: var(--toolbox-bgcolor) !important;
        }
        /* alt lwt theming: only works for select themes! */
        @media -moz-pref("parfait.theme.lwt.alt") {
          background: var(--lwt-additional-images), var(--lwt-accent-color) !important;
          background-repeat: var(--lwt-background-tiling) !important;
          background-position: var(--lwt-background-alignment) !important;

          #navigator-toolbox {
            background-image: none !important;
          }
          .browser-toolbox-background,
          #navigator-toolbox::before {
            background: transparent !important;
          }
          /* floating sidebar */
          @media -moz-pref("sidebar.visibility", "hide-sidebar") {
            &:has(#tabbrowser-tabs:not([expanded])) #sidebar-main {
              background: var(--lwt-additional-images), var(--lwt-accent-color) !important;
              background-repeat: var(--lwt-background-tiling) !important;
              background-position: var(--lwt-background-alignment) !important;
            }
          }
        }
      }

      /* separation */
      :root:not([inDOMFullscreen]) {
        #tabbrowser-tabbox {
          margin-inline-end: var(--pf-browser-separation) !important;
          border-radius: var(--pf-browser-radius) !important;
          margin-bottom: var(--pf-browser-separation) !important;
          overflow: clip;
          -moz-window-dragging: no-drag;

          @media not -moz-pref("sidebar.visibility", "expand-on-hover") {
            margin-inline: var(--pf-browser-separation-inline) !important;
          }
          @media -moz-pref("parfait.window.borderless") {
            --chrome-content-separator-color: var(--pf-toolbar-bgcolor);
            --content-area-shadow: none;
            --pf-browser-radius: 0;
            --pf-browser-separation: 0px;
            --pf-browser-separation-inline: 0;
          }
          @media -moz-pref("parfait.blur.enabled") {
            browser:not(.devtools-toolbox-bottom-iframe) { clip-path: inset(0 round 0.01px); }
          }
        }
      }

      /* full screen */
      :root[inFullscreen] {
        #navigator-toolbox { margin-top: 0 !important; }
      }

      /* customize menu */
      #customization-container {
        margin-inline: var(--pf-browser-separation);
        margin-block: 0 var(--pf-browser-separation);
        border: 1px solid var(--pf-border-color);
        border-radius: var(--pf-browser-radius);
      }
      #customization-panel-container {
        padding-right: var(--pf-browser-separation) !important;
      }
      .panel-arrowcontent {
        border-radius: var(--pf-border-radius-small) !important;
        box-shadow: 0 0 1px rgba(0, 0, 0, 0.05), 0 2px 8px rgba(0, 0, 0, 0.075) !important;
      }
      /*
        Parfait - font.css
        https://github.com/reizumii/parfait
      */

      :root {
        --pf-font-size-1: 14px;
        --pf-font-size-2: 14px;
        --pf-font-weight: 500;
        --pf-letter-spacing: 0;

        @media (-moz-platform: windows) {
          --pf-font: "JetBrainsMono Nerd Font", system-ui, sans-serif;
        }
        @media (-moz-platform: macos) {
          --pf-font: "JetBrainsMono Nerd Font", system-ui, sans-serif;
          --pf-font-size-1: 13.5px;
          --pf-font-size-2: 13px;
          --pf-font-weight: 510;
          --pf-letter-spacing: -0.15px;
        }
      }

      /* font */
      @media not (-moz-platform: linux) {
        :root,
        panel,
        menupopup {
          font-family: var(--pf-font) !important;
        }
      }
      #urlbar-input {
        font-size: var(--pf-font-size-2) !important;
      }
      .tab-label,
      .tab-group-label,
      #tabs-newtab-button,
      #vertical-tabs-newtab-button {
        font-size: var(--pf-font-size-1);
        font-weight: var(--pf-font-weight);
        letter-spacing: var(--pf-letter-spacing);
      }
      .tab-group-label {
        font-weight: 600;
      }

      /*
        Parfait - csd.css
        https://github.com/reizumii/parfait
      */

      /* title bar */
      #toolbar-menubar > .titlebar-buttonbox-container {
        display: none;
      }
      #nav-bar > .titlebar-buttonbox-container {
        height: var(--pf-topbar-height);
        visibility: visible !important;
      }

      @media -moz-pref("parfait.traffic-lights.enabled") or (-moz-platform: macos) {
        .titlebar-buttonbox-container {
          order: -1 !important;
          padding-inline: var(--pf-tl-padding);
          z-index: 2;
        }
        .titlebar-buttonbox {
          align-items: center !important;
          gap: var(--pf-tl-gap);
        }
        .titlebar-button {
          width: var(--pf-tl-size);
          height: var(--pf-tl-size);
          padding: 0 !important;
          background-color: var(--pf-tl-button-color) !important;
          box-shadow: inset 0 0 0 1px var(--pf-tl-border) !important;
          border-radius: 50%;

          &.titlebar-close {
            order: 1 !important;
            --pf-tl-button-color: var(--pf-tl-close-color);
            --pf-tl-button-icon: var(--pf-tl-close-icon);
          }
          &.titlebar-min {
            order: 2 !important;
            --pf-tl-button-color: var(--pf-tl-min-color);
            --pf-tl-button-icon: var(--pf-tl-min-icon);
          }
          &.titlebar-max,
          &.titlebar-restore {
            order: 3 !important;
            --pf-tl-button-color: var(--pf-tl-max-color);
          }
          &.titlebar-max {
            --pf-tl-button-icon: var(--pf-tl-max-icon);
          }
          &.titlebar-restore {
            --pf-tl-button-icon: var(--pf-tl-restore-icon);
          }
          &:hover {
            filter: brightness(0.9);
          }
          &::before {
            content: "" !important;
            min-width: 12px;
            height: 12px;
            display: block;
            background-image: var(--pf-tl-button-icon);
            background-size: 12px;
            background-position: center;
            opacity: 0;
          }
          &:-moz-window-inactive {
            --pf-tl-button-color: var(--pf-tl-mono);
            --pf-tl-border: transparent;
          }
        }
        .titlebar-buttonbox:not(:-moz-window-inactive):hover .titlebar-button::before {
          opacity: 0.5;
        }
        /* tl: monochrome buttons */
        @media -moz-pref("parfait.traffic-lights.mono") {
          .titlebar-buttonbox:not(:hover) .titlebar-button {
            --pf-tl-button-color: var(--pf-tl-mono);
            --pf-tl-border: transparent;
          }
        }
        /* tl: force traffic lights */
        @media (-moz-platform: linux) {
          .titlebar-button {
            display: flex !important;
          }
          :root[sizemode="normal"] .titlebar-restore,
          :root[sizemode="maximized"] .titlebar-max {
            display: none !important;
          }
        }
        /* tl: macos fixes */
        @media (-moz-platform: macos) {
          @media -moz-pref("parfait.toolbar.unified-sidebar") and -moz-pref("sidebar.visibility", "hide-sidebar") {
            :root:has(#tabbrowser-tabs:not([expanded])) {
              .titlebar-button {
                display: flex !important;
                appearance: none !important;
              }
              &[sizemode="normal"] .titlebar-restore,
              &[sizemode="maximized"] .titlebar-max {
                display: none !important;
              }
              /* hide native csd */
              .titlebar-buttonbox {
                appearance: none !important;
              }
            }
          }
          .titlebar-buttonbox {
            margin-inline: 0 !important;
          }
        }
      }
      /*
        Parfait - sidebar.css
        https://github.com/reizumii/parfait
      */

      /* top bar */
      @media -moz-pref("sidebar.verticalTabs") {
        #tabbrowser-tabbox, #sidebar-box, #sidebar-splitter {
          transition-delay: var(--pf-topbar-delay) !important;
        }
        /* check sidebar state */
        :root {
          &:has(#tabbrowser-tabs:not([expanded])) {
            @media not -moz-pref("sidebar.visibility", "hide-sidebar") {
              --pf-topbar-margin: 0;
              --pf-bookmarks-margin: calc(var(--pf-sidebar-collapsed) + var(--pf-separation));
              --pf-bottombar-padding-inline: 0;

              @media -moz-pref("parfait.window.borderless") {
                --pf-bookmarks-margin: calc(var(--pf-sidebar-collapsed) + (var(--pf-separation) * 2));
              }
              #tabbrowser-tabbox, #sidebar-box, #sidebar-splitter {
                --pf-topbar-delay: 0s;
              }
            }
            @media -moz-pref("parfait.toolbar.unified-sidebar") and -moz-pref("sidebar.visibility", "hide-sidebar") {
              #tabbrowser-tabpanels {
                margin-top: var(--pf-topbar-margin-reverse);
              }
            }
          }
          @media -moz-pref("sidebar.visibility", "expand-on-hover") {
            --pf-topbar-margin: 0;
          }
          @media (not (-moz-platform: macos)) and (not -moz-pref("parfait.traffic-lights.enabled")) {
            &:has(.titlebar-buttonbox-container:hover) {
              --pf-topbar-margin: 0;

              #tabbrowser-tabbox, #sidebar-box, #sidebar-splitter {
                --pf-topbar-margin-reverse: calc(var(--pf-browser-separation) - var(--pf-topbar-height)) !important;
              }
            }
          }
          &:has(
            #nav-bar toolbarbutton[open]:not(#urlbar-searchmode-switcher),
            #nav-bar:hover, #downloads-button[notification]:not([hidden])
          ) :is(#tabbrowser-tabbox, #sidebar-box, #sidebar-splitter) {
            margin-top: 0 !important;
            --pf-topbar-delay: 0s;
            --pf-topbar-margin-reverse: calc(var(--pf-browser-separation) - var(--pf-topbar-height));
          }
          /* auto hide navbar */
          @media -moz-pref("parfait.toolbar.unified-sidebar") {
            &:not([inDOMFullscreen]):has(
              .titlebar-buttonbox-container:hover,
              #urlbar:hover, #sidebar-button:hover,
              #back-button:hover, #forward-button:hover,
              #stop-reload-button:hover, #vertical-spacer:hover
            ):is(#main-window) :is(#tabbrowser-tabbox, #sidebar-box, #sidebar-splitter),
            &:not([inDOMFullscreen]) :is(#tabbrowser-tabbox, #sidebar-box, #sidebar-splitter) {
              margin-top: var(--pf-topbar-margin) !important;
              transition: margin-top var(--pf-ts-25);
              --pf-topbar-margin-reverse: 0;
            }
          }
          #tabbrowser-tabpanels {
            transition: margin-top var(--pf-ts-25) var(--pf-topbar-delay);
          }
          &:has(#tabbrowser-tabs[expanded]) {
            /* seamless top bar */
            @media -moz-pref("parfait.toolbar.unified-sidebar") and (not -moz-pref("sidebar.visibility", "expand-on-hover")) {
              #tabbrowser-tabpanels {
                margin-top: var(--pf-topbar-margin-reverse);
              }
            }
            /* sidebar button gutter */
            @media -moz-pref("parfait.toolbar.sidebar-gutter") and (not -moz-pref("sidebar.visibility", "expand-on-hover")) {
              --pf-sidebar-btn-margin: calc(var(--pf-sidebar-gutter) - var(--pf-separation));

              @media -moz-pref("parfait.traffic-lights.enabled") or (-moz-platform: macos) {
                --pf-sidebar-btn-margin: var(--pf-sidebar-gutter);

                &[macOSNativeFullscreen] {
                  --pf-sidebar-btn-margin: calc(var(--pf-sidebar-gutter) - var(--pf-separation));
                }
              }
            }
            @media -moz-pref("parfait.window.borderless") {
              --pf-bookmarks-margin: calc(var(--pf-sidebar-width) + (var(--pf-separation) * 2));
            }
          }
          @media -moz-pref("sidebar.visibility", "expand-on-hover") {
            --pf-sidebar-gutter: 0px;
          }
          &:not([customizing]) #nav-bar-customization-target > #sidebar-button:first-child {
            margin-inline-end: var(--pf-sidebar-btn-margin) !important;
            transition: margin-inline-end var(--pf-ts-25);
          }
          /* main sidebar */
          #sidebar-main {
            width: var(--pf-sidebar-collapsed);

            &:has(#tabbrowser-tabs[expanded]) {
              width: var(--pf-sidebar-width) !important;
              transition: width var(--pf-ts-25), transform var(--pf-ts-25) !important;

              #vertical-tabs {
                width: var(--pf-sidebar-width);
                -moz-window-dragging: drag;
              }
              @media not -moz-pref("sidebar.visibility", "expand-on-hover") { margin-top: var(--pf-sidebar-margin); }
              @media not -moz-pref("parfait.toolbar.unified-sidebar") { margin-top: 0; }
            }
          }
          .wrapper { width: 100% !important; }
        }
        #tabbrowser-tabs[orient="vertical"] { grid-gap: 2px !important; }
        #sidebar-launcher-splitter { display: none !important; }

        /* sidebar 2 */
        #sidebar-box,
        #sidebar-splitter {
          padding-block-end: var(--pf-browser-separation) !important;
          -moz-window-dragging: no-drag;
          --browser-area-z-index-sidebar: 2;

          @media -moz-pref("parfait.toolbar.unified-toolbar") {
            margin-top: calc(var(--pf-browser-separation) - var(--pf-topbar-height)) !important;
            transition: margin-top var(--pf-ts-25);
          }
        }
        #sidebar {
          --border-radius-medium: var(--pf-browser-radius) !important;
        }
        #sidebar-splitter {
          width: var(--pf-browser-separation) !important;
          margin-bottom: var(--pf-browser-separation) !important;
          transition: var(--pf-ts-25) !important;
        }
      }

      /* customize sidebar */
      @-moz-document url("chrome://browser/content/sidebar/sidebar-customize.html") {
        .extensions,
        #inputs[part="inputs"] {
          padding-inline: 0 !important;
          --sidebar-box-background: var(--pf-toolbar-bgcolor);
          --sidebar-box-border: none;
          --panel-separator-color: light-dark(white, black);
        }
        .customize-extensions-heading,
        legend[part="label"] {
          font-size: var(--pf-font-size-1);
          margin-bottom: 4px;
        }
        .extension-item,
        moz-checkbox {
          padding-inline: var(--space-medium);
        }
        .label-wrapper > #label {
          display: flex !important;
        }
        .text-container {
          display: flex;
          flex-direction: row-reverse;
          align-items: center;
          width: 100%;

          & > .text {
            margin-inline-end: auto;
          }
          & > .icon[src^="chrome://"] {
            fill: var(--pf-icon-color) !important;
          }
        }
        .text-link, a, ::part(support-link) {
          text-decoration: none !important;
        }
        /* remove right sidebar option */
        [data-l10n-id="sidebar-show-on-the-right"] {
          display: none !important;
        }
      }

      /* splitters */
      #vertical-pinned-tabs-splitter,
      #sidebar-tools-and-extensions-splitter {
        width: 20px;
        margin-inline: auto !important;
        background-color: transparent !important;
        border-color: transparent !important;
        transition: var(--pf-ts-25);

        &:hover {
          width: 50%;
          background-color: color-mix(in srgb, var(--pf-accent-color), transparent) !important;
        }
      }

      /* bottom strip */
      :root {
        --pf-bottombar-padding-inline: var(--pf-browser-separation);
        --pf-bottombar-padding-block-end: var(--pf-browser-separation);
      }
      .tools-and-extensions.actions-list.overflow-button {
        display: none !important;
      }
      .buttons-wrapper {
        min-height: 0 !important;
      }
      .tools-and-extensions {
        width: 100%;
        justify-content: space-between !important;
        box-sizing: border-box;
        padding-inline: var(--pf-bottombar-padding-inline) !important;
        padding-block-end: var(--pf-bottombar-padding-block-end) !important;
      }
      moz-button:not([type~="ghost"]):not(:hover) {
        --toolbarbutton-active-background:  var(--pf-toolbar-bgcolor-hover);
      }
      .button-background {
        --button-border-radius: var(--pf-border-radius-small);

        button > & {
          --button-background-color-ghost-hover: var(--pf-toolbar-bgcolor);
          --button-background-color-hover: var(--pf-toolbar-bgcolor);
        }
        button:hover:active:not(:disabled) > & {
          --button-background-color-ghost-active: var(--pf-toolbar-bgcolor-active);
          --button-background-color-active: var(--pf-toolbar-bgcolor-active);
        }
      }
      /* sidebar buttons animation */
      .button-background[type="icon ghost"] > img {
        transition: var(--pf-ts-50);
        transition-timing-function: var(--pf-fx-bounce);

        .button-background:active & {
          fill: var(--pf-icon-color-active) !important;
          scale: 0.9;
        }
      }
      .button-background:hover > img[src="chrome://global/skin/icons/settings.svg"] {
        transform: rotate(45deg);
      }
      img[src="chrome://browser/skin/synced-tabs.svg"] {
        content: var(--pf-icon-devices);
      }
      img[src="chrome://browser/skin/sidebar-collapsed.svg"] {
        content: var(--pf-icon-sidebar);
      }
      /* bottom strip: icon alignment */
      moz-button[view="viewCustomizeSidebar"] { order: 99; }

      /* floating sidebar */
      @media -moz-pref("sidebar.verticalTabs") and -moz-pref("sidebar.visibility", "hide-sidebar") {
        :root:has(#tabbrowser-tabs:not([expanded])) {
          --pf-bookmarks-margin: calc(var(--pf-separation) * 2);

          /* sidebar */
          #sidebar-main {
            display: flex !important;
            overflow: unset !important;
            position: fixed;
            top: var(--pf-separation);
            left: calc(0px - (var(--pf-sidebar-width) + var(--pf-browser-separation)));
            z-index: 3;
            width: var(--pf-sidebar-width);
            height: calc(100% - (var(--pf-separation) * 2));
            padding-top: var(--pf-separation);
            background: var(--pf-sidebar-bgcolor-1);
            border-radius: var(--pf-border-radius);
            box-shadow: 0 0 0 1px light-dark(rgba(0, 0, 0, 0.075), rgba(255, 255, 255, 0.125)), var(--pf-shadow-medium);
            transition: left var(--pf-ts-25);
            transition-timing-function: var(--pf-fx-sidebar);

            /* fs: options */
            @media -moz-pref("parfait.bg.accent-color") {
              --pf-sidebar-bgcolor-1: var(--pf-browser-bgcolor);

              @media -moz-pref("parfait.bg.gradient") {
                --pf-sidebar-bgcolor-1: linear-gradient(var(--pf-bg-gradient-fade), var(--pf-browser-bgcolor));
              }
            }
            @media -moz-pref("parfait.blur.enabled") {
              backdrop-filter: var(--pf-acrylic-filter);
              --pf-sidebar-bgcolor-1: color-mix(in srgb, var(--pf-sidebar-bgcolor-2), transparent 12%);

              @media -moz-pref("parfait.bg.accent-color") and -moz-pref("parfait.bg.gradient") {
                --pf-sidebar-bgcolor-1: linear-gradient(color-mix(in srgb, var(--pf-bg-gradient-fade), transparent 20%), color-mix(in srgb, var(--pf-browser-bgcolor), transparent 20%));
              }
            }
            /* fs: sidebar trigger point */
            &::before,
            &::after {
              content: "";
              width: calc(var(--pf-separation) + var(--pf-fl-trigger-width));
              height: 100%;
              position: absolute;
              top: 0;
            }
            &::before {
              left: calc(0px - (var(--pf-separation) + var(--pf-fl-trigger-width)));
            }
            &::after {
              right: calc(0px - (var(--pf-separation) + var(--pf-fl-trigger-width)));
            }
            &:hover {
              left: var(--pf-separation);
            }
            @media not -moz-pref("parfait.toolbar.unified-sidebar") {
              top: calc(var(--pf-topbar-height) - var(--pf-separation));
              height: calc(100% - var(--pf-topbar-height));

              :root:has(.tab-group-editor-panel[panelopen="true"], #tabgroup-preview-panel[panelopen="true"]) & {
                left: var(--pf-separation);
              }
            }
          }
          /* fs: separation */
          &:not([inDOMFullscreen]) #tabbrowser-tabbox {
            margin-inline: var(--pf-browser-separation) !important;
            position: relative;
          }
          /* sidebar 2 */
          #sidebar-box {
            margin-inline: var(--pf-browser-separation) 0 !important;
            --space-small: 0;
          }
          #sidebar-splitter:not([hidden]) + #tabbrowser-tabbox {
            margin-inline: 0 var(--pf-browser-separation) !important;
          }
          /* display tab contents */
          .tab-background {
            width: unset !important;
          }
          .tabbrowser-tab {
            max-width: unset !important;

            &[pinned] {
              width: unset !important;
            }
            &:not([pinned]) {
              .tab-label-container {
                display: flex !important;
              }
              .tab-throbber,
              &:not([soundplaying]) .tab-icon-image {
                margin-inline-end: 10px;
              }
              .tab-close-button {
                display: none !important;
                width: 24px !important;
                height: 24px !important;
                margin-inline-end: calc(var(--tab-close-button-padding) / -2) !important;
                padding: var(--tab-close-button-padding) !important;
                background: transparent !important;
                position: unset !important;
                box-shadow: unset !important;
                border-radius: calc(var(--tab-border-radius) - 3px) !important;

                &:hover {
                  background-color: var(--pf-toolbar-bgcolor-hover) !important;
                }
              }
              &:hover .tab-close-button {
                display: flex !important;
              }
            }
          }
          .tab-group-label {
            width: unset !important;
            max-width: unset !important;
            font-size-adjust: unset !important;
          }
          .tab-icon-overlay[soundplaying] {
            display: none;
          }
          .tab-audio-button[soundplaying] {
            display: flex !important;
            margin-left: 2px;
          }
          .tab-group-label-container,
          .tab-group-line {
            --dragover-tab-group-color: transparent;
            --tab-group-line-color: transparent;
          }
          #tabbrowser-tabs {
            tab-group > .tabbrowser-tab,
            &[movingtab][movingtab-addToGroup]:not([movingtab-group], [movingtab-ungroup]) .tabbrowser-tab:is(:active, [multiselected]) {
              margin-inline-start: 18px !important;
            }
          }
          #tabs-newtab-button,
          #vertical-tabs-newtab-button {
            width: 100% !important;

            .toolbarbutton-text {
              display: flex !important;
            }
          }
          #vertical-tabs-newtab-button {
            width: auto !important;
          }
        }
        /* bottom strip */
        button {
          --button-outer-padding-inline: 0;
          --button-outer-padding-block-start: 0;
          --button-outer-padding-block-end: 0;
          --button-outer-padding-block: 0;
        }
        .actions-list[orientation="vertical"] {
          flex-direction: row !important;
          align-items: center !important;
        }
      }
      /* floating unified sidebar */
      @media -moz-pref("parfait.toolbar.unified-sidebar") and -moz-pref("sidebar.verticalTabs") and -moz-pref("sidebar.visibility", "hide-sidebar") {
        :root:has(#tabbrowser-tabs:not([expanded])) {
          /* fus: left side coordinates */
          --pf-fl-btn-sidebar-x: calc(var(--pf-tl-width) + var(--pf-separation));
          --pf-fl-btn-back-x: calc(var(--pf-sidebar-width) - (var(--pf-toolbaritem-size) * 3) - (var(--pf-toolbar-spacing) * 2));
          --pf-fl-btn-forward-x: calc(var(--pf-sidebar-width) - (var(--pf-toolbaritem-size) * 2) - var(--pf-toolbar-spacing));
          --pf-fl-btn-reload-x: calc(var(--pf-sidebar-width) - var(--pf-toolbaritem-size));

          @media (not (-moz-platform: macos)) and (not -moz-pref("parfait.traffic-lights.enabled")) {
            --pf-tl-width: var(--pf-separation);
          }
          &[macOSNativeFullscreen] {
            --pf-tl-width: var(--pf-separation);
          }
          /* fus: sidebar */
          #sidebar-main {
            padding-top: calc(var(--pf-topbar-height) + var(--pf-sidebar-margin));
          }
          /* fs: keep navbar out of the way :) */
          #nav-bar {
            top: calc(var(--pf-browser-separation) - var(--pf-topbar-height));
            transition: top var(--pf-ts-25) var(--pf-topbar-delay) !important;
            z-index: 4;

            @media not -moz-pref("parfait.window.borderless") {
              &::after {
                content: "";
                width: 100%;
                height: var(--pf-browser-separation);
                position: absolute;
                bottom: calc(0px - var(--pf-browser-separation)) !important;
                left: 0;
              }
            }
          }
          /* fus: floating navbar hover */
          @media (not (-moz-platform: macos)) and (not -moz-pref("parfait.traffic-lights.enabled")) {
            &:not(:has(
              #sidebar-button:hover, #back-button:hover, #forward-button:hover,
              #stop-reload-button:hover, #vertical-spacer:hover, #urlbar:hover
            )):has(#nav-bar:hover, #nav-bar toolbarbutton[open], #downloads-button[notification]:not([hidden])) #nav-bar {
              top: 0;
              transition-delay: 0s !important;
            }
          }
          @media -moz-pref("parfait.traffic-lights.enabled") or (-moz-platform: macos) {
            &:not(:has(
              .titlebar-buttonbox-container:hover, #sidebar-button:hover,
              #back-button:hover, #forward-button:hover,
              #stop-reload-button:hover, #vertical-spacer:hover, #urlbar:hover
            )):has(#nav-bar:hover, #nav-bar toolbarbutton[open], #downloads-button[notification]:not([hidden])) #nav-bar {
              top: 0;
              transition-delay: 0s !important;
            }
          }
          /* fus: move toolbar items */
          .titlebar-buttonbox-container,
          #sidebar-button,
          #back-button,
          #forward-button,
          #stop-reload-button,
          #vertical-spacer::before,
          #urlbar-container::before,
          &:has(#sidebar-main:hover) #urlbar:not([open]) {
            transition: all var(--pf-ts-25) var(--pf-fx-sidebar) !important;
          }
          @media -moz-pref("parfait.traffic-lights.enabled") or (-moz-platform: macos) {
            .titlebar-buttonbox-container {
              position: fixed;
              top: var(--pf-separation);
              left: calc(0px - var(--pf-sidebar-width));
            }
          }
          #sidebar-button,
          #back-button,
          #forward-button,
          #stop-reload-button {
            position: fixed;
            top: calc(var(--pf-separation) + (var(--pf-topbar-height) - var(--pf-toolbaritem-size)) / 2);
          }
          #vertical-spacer::before {
            position: fixed;
            top: var(--pf-separation);
            left: calc(0px - var(--pf-sidebar-width));
          }
          #sidebar-button {
            left: calc(var(--pf-fl-btn-sidebar-x) - var(--pf-sidebar-width));
          }
          #back-button {
            left: calc(var(--pf-fl-btn-back-x) - var(--pf-sidebar-width));
          }
          #forward-button {
            left: calc(var(--pf-fl-btn-forward-x) - var(--pf-sidebar-width));
          }
          #stop-reload-button {
            left: calc(var(--pf-fl-btn-reload-x) - var(--pf-sidebar-width));
          }
          #urlbar:not([open]),
          #urlbar-container::before {
            --pf-urlbar-x: calc((var(--pf-separation) * 2) - var(--pf-sidebar-width));
            --pf-urlbar-y: calc(var(--pf-topbar-height) + var(--pf-separation));
          }
          /* fus: hover state */
          @media not -moz-pref("parfait.traffic-lights.enabled") {
            &:has(
              #sidebar-main:hover, #vertical-spacer:hover, #sidebar-button:hover,
              #back-button:hover, #forward-button:hover, #stop-reload-button:hover,
              .tabbrowser-tab[multiselected]:not([selected]),
              .tab-group-editor-panel[panelopen="true"], #tabgroup-preview-panel[panelopen="true"],
              #urlbar:not([open]) :is(:hover, #tracking-protection-icon-container[open],
                .identity-box-button[open], .urlbar-page-action[open], #notification-popup-box[open]
              )
            ) {
              #sidebar-main,
              #vertical-spacer::before {
                left: var(--pf-separation);
              }
              #sidebar-button,
              #back-button,
              #forward-button,
              #stop-reload-button {
                --pf-sidebar-width: 0px;
              }
              #urlbar:not([open]),
              #urlbar-container::before {
                --pf-urlbar-x: calc(var(--pf-separation) * 2);
              }
            }
          }
          @media -moz-pref("parfait.traffic-lights.enabled") or (-moz-platform: macos) {
            &:has(
              #sidebar-main:hover, #vertical-spacer:hover, #sidebar-button:hover,
              #back-button:hover, #forward-button:hover, #stop-reload-button:hover,
              .tabbrowser-tab[multiselected]:not([selected]),
              .tab-group-editor-panel[panelopen="true"], #tabgroup-preview-panel[panelopen="true"],
              .titlebar-buttonbox-container:hover, #urlbar:not([open]) :is(:hover,
                #tracking-protection-icon-container[open], .identity-box-button[open],
                .urlbar-page-action[open], #notification-popup-box[open]
              )
            ) {
              #sidebar-main,
              #vertical-spacer::before,
              .titlebar-buttonbox-container {
                left: var(--pf-separation);
              }
              #sidebar-button,
              #back-button,
              #forward-button,
              #stop-reload-button {
                --pf-sidebar-width: 0px;
              }
              #urlbar:not([open]),
              #urlbar-container::before {
                --pf-urlbar-x: calc(var(--pf-separation) * 2);
              }
            }
          }
        }
      }
      /*
        Parfait - toolbar.css
        https://github.com/reizumii/parfait
      */

      /* toolbar items */
      toolbar .toolbarbutton-1 {
        border-radius: var(--pf-border-radius-small);
        --toolbarbutton-icon-fill: var(--pf-icon-color);
        --toolbarbutton-hover-background: var(--pf-toolbar-bgcolor-hover);
        --toolbarbutton-active-background: var(--pf-toolbar-bgcolor-active);
      }
      toolbar .toolbarbutton-1:not(#PlacesChevron, .toolbarbutton-combined-buttons-dropmarker) {
        min-width: var(--pf-toolbaritem-size);
        min-height: var(--pf-toolbaritem-size);
        max-width: var(--pf-toolbaritem-size);
        max-height: var(--pf-toolbaritem-size);
        padding: 0 !important;

        .toolbarbutton-icon {
          transition: var(--pf-ts-25);
          transition-timing-function: var(--pf-fx-bounce) !important;
          background-color: transparent !important;
        }
        & > .toolbarbutton-badge-stack {
          background-color: transparent !important;
          --border-color-card: transparent;
        }
        &:not([disabled]) {
          &[checked],
          &:hover {
            background-color: var(--pf-toolbar-bgcolor-hover);
          }
          &[open],
          &:active {
            background-color: var(--pf-toolbar-bgcolor-active);
          }
          &:hover:active {
            fill: var(--pf-icon-color-active) !important;
          }
          &:not(#back-button, #forward-button, #reload-button):active .toolbarbutton-icon {
            scale: 0.95;
          }
        }
      }
      #fxa-avatar-label { display: none }
      /* set positioning */
      #navigator-toolbox {
        z-index: unset !important;
      }
      #toolbar-menubar,
      #nav-bar {
        z-index: 2;
      }
      /* ti: align toolbar items */
      #nav-bar {
        min-height: var(--pf-topbar-height) !important;
        padding-inline-start: var(--pf-separation) !important;

        @media -moz-pref("parfait.traffic-lights.enabled") or (-moz-platform: macos) {
          :root:not([macOSNativeFullscreen]) & { padding-inline-start: 0 !important; }
        }
      }
      #nav-bar,
      #nav-bar-customization-target {
        align-items: center;
      }
      #nav-bar-customization-target {
        gap: var(--pf-toolbar-spacing);
      }
      #PanelUI-button {
        align-items: center;
      }
      #PanelUI-menu-button {
        margin-inline-end: var(--toolbar-start-end-padding) !important;
      }
      /* ti: change icons */
      :root[fxastatus="not_configured"] {
        --avatar-image-url: var(--pf-icon-avatar) !important;
      }
      #PanelUI-menu-button {
        list-style-image: var(--pf-icon-menu) !important;
      }
      #sidebar-button {
        list-style-image: var(--pf-icon-sidebar) !important;
      }
      #alltabs-button {
        list-style-image: var(--pf-icon-tabs) !important;
      }
      #firefox-view-button {
        list-style-image: var(--pf-icon-library) !important;
      }
      #print-button {
        list-style-image: var(--pf-icon-print) !important;
      }
      #sync-button {
        list-style-image: var(--pf-icon-devices) !important;
      }
      #panic-button {
        list-style-image: var(--pf-icon-forget) !important;
      }
      #open-file-button {
        list-style-image: var(--pf-icon-openfile) !important;
      }
      #save-page-button {
        list-style-image: var(--pf-icon-savepage) !important;
      }
      #profiler-button-button > .toolbarbutton-icon {
        list-style-image: var(--pf-icon-profiler) !important;
      }
      #email-link-button {
        list-style-image: var(--pf-icon-email) !important;
      }
      #characterencoding-button {
        list-style-image: var(--pf-icon-text) !important;
      }
      #cut-button {
        list-style-image: var(--pf-icon-cut) !important;
      }
      #copy-button {
        list-style-image: var(--pf-icon-copy) !important;
      }
      #paste-button {
        list-style-image: var(--pf-icon-paste) !important;
      }
      #screenshot-button {
        list-style-image: var(--pf-icon-screenshot) !important;
      }
      #new-tab-button {
        list-style-image: var(--pf-icon-plus-square) !important;
      }
      #fullscreen-button {
        list-style-image: var(--pf-icon-fullscreen) !important;
      }
      #bookmarks-toolbar-button,
      #bookmarks-toolbar-placeholder {
        list-style-image: var(--pf-icon-bookmarks-square) !important;
      }

      /* hide sidebar active state */
      #sidebar-button:not(:hover) {
        background-color: transparent !important;
      }

      /* ti: animations */
      @media not -moz-pref("parfait.animations.enabled", false) {
        #back-button:not([disabled]):hover:active .toolbarbutton-icon {
          transform: translateX(-2px);
        }
        #forward-button:not([disabled]):hover:active .toolbarbutton-icon {
          transform: translateX(2px);
        }
        #reload-button:not([disabled]) {
          transition: all var(--pf-ts-15);
          transition-timing-function: var(--pf-fx-bounce);

          &:hover:active .toolbarbutton-icon {
            transform: rotate(90deg);
          }
        }
        #reload-button,
        #stop-button {
          opacity: 1 !important;

          & > .toolbarbutton-icon {
            animation: bounce var(--pf-ts-25);
            background-color: transparent !important;
          }
          .toolbarbutton-animatable-image {
            --anim-steps: 0 !important;
          }
        }
      }
      @keyframes bounce {
        0% { scale: 0.6; }
        100% { scale: 1; }
      }

      /* ts: prevent topbar from expanding */
      :root:not([customizing]) {
        #vertical-spacer {
          max-width: 0 !important;
          min-width: 0 !important;

          &::before {
            content: "";
            min-width: var(--pf-sidebar-width);
            max-width: var(--pf-sidebar-width);
            min-height: var(--pf-topbar-height);
            position: fixed;
            top: 0;
            left: 0;
            z-index: 1;
          }
        }
        /* keep toolbar items on top of vertical spacer */
        #nav-bar-customization-target > :is(toolbarbutton, toolbaritem) {
          z-index: 2;
        }

        /* menu bar */
        #toolbar-menubar:not([inactive]) {
          position: fixed;
          top: var(--pf-separation);
          right: var(--pf-separation);
          z-index: 3;
          min-height: 34px !important;
          border-radius: var(--pf-border-radius-small);
          background-color: var(--arrowpanel-background) !important;
          border: 1px solid var(--pf-border-color) !important;
          box-shadow: var(--pf-shadow-medium);
          padding: 4px !important;

          & .titlebar-buttonbox-container {
            display: none;
          }
        }

        /* bookmarks toolbar */
        #PersonalToolbar {
          position: fixed;
          bottom: calc(0px - var(--pf-bookmarks-height));
          right: var(--pf-separation);
          z-index: 3;
          width: calc(100% - var(--pf-bookmarks-margin));
          height: var(--pf-bookmarks-height);
          padding: 4px !important;
          background-color: var(--pf-panel-bgcolor) !important;
          border: 1px solid var(--pf-border-color) !important;
          border-radius: var(--pf-border-radius);
          box-shadow: var(--pf-shadow-medium);
          overflow: unset !important;
          opacity: 0;
          transition: var(--pf-ts-25) !important;
          transition-delay: var(--pf-ts-25) !important;

          &:hover,
          &:has(.bookmark-item[open]) {
            opacity: 1;
            bottom: var(--pf-separation);
          }
          &::before,
          &::after {
            content: "";
            width: 100%;
            height: var(--pf-browser-separation);
            position: absolute;
            left: 0;
          }
          &::before { top: calc(0px - var(--pf-browser-separation)); }
          &::after { bottom: calc(0px - var(--pf-browser-separation)); }
        }
      }
      /*
        Parfait - urlbar.css
        https://github.com/reizumii/parfait
      */

      /* urlbar */
      :root:not([customizing]) {
        --pf-urlbar-x: var(--pf-separation);
        --pf-urlbar-y: var(--pf-topbar-height);

        #urlbar:not([open]) {
          height: var(--pf-urlbar-height) !important;

          .urlbar-background {
            border: 0 !important;
            border-radius: var(--pf-border-radius) !important;
            transition: background-color var(--pf-ts-25);
            --toolbar-field-background-color: var(--pf-toolbar-bgcolor);
            --toolbar-field-color: var(--lwt-text-color);

            #urlbar:hover & {
              --toolbar-field-background-color: var(--pf-toolbar-bgcolor-hover);
            }
          }
          &[focused] .urlbar-background {
            box-shadow: inset 0 0 0 1px var(--pf-accent-color), 0 0 0 2px color-mix(in srgb, var(--pf-accent-color), transparent 50%) !important;
            outline: none !important;
          }
        }
        /* mini urlbar */
        @media -moz-pref("sidebar.verticalTabs") and -moz-pref("parfait.toolbar.unified-sidebar") and (not -moz-pref("sidebar.visibility", "expand-on-hover")) {
          #urlbar:not([open]),
          #urlbar-container::before {
            position: fixed !important;
            left: var(--pf-urlbar-x) !important;
            top: var(--pf-urlbar-y) !important;
            width: calc(var(--pf-sidebar-width) - (var(--pf-separation) * 2)) !important;
            max-width: calc(var(--pf-sidebar-width) - (var(--pf-separation) * 2)) !important;
          }
          /* allow top bar dragging */
          #urlbar-container { -moz-window-dragging: drag; }
        }
        @media -moz-pref("sidebar.verticalTabs") and -moz-pref("sidebar.visibility", "always-show") {
          &:has(#tabbrowser-tabs:not([expanded])) {
            #urlbar:not([open]),
            #urlbar-container::before {
              inset: unset !important;
              width: var(--urlbar-width) !important;
              max-width: unset !important;
            }
          }
        }
        #urlbar:not([open]) {
          /* urlbar items */
          #userContext-label,
          #identity-box:not([pageproxystate="invalid"]):not(.notSecure) #identity-icon-box:not([open]),
          #tracking-protection-icon-container:not([open]) {
            max-width: 0 !important;
            margin-inline: 0 !important;
            padding-inline: 0 !important;
            overflow: hidden;
          }
          /* page actions */
          .urlbar-page-action:not([open], [translationsactive]) {
            width: 0 !important;
            padding-inline: 0 !important;
            opacity: 0;
            transition: var(--pf-ts-15) !important;

            #urlbar:hover & {
              width: calc(var(--urlbar-min-height) - 2px - 2 * var(--urlbar-container-padding)) !important;
              padding-inline: var(--urlbar-icon-padding) !important;
              opacity: 1;
              transition-delay: var(--pf-ts-15) !important;
            }
          }
          /* input box */
          .urlbar-input-container {
            padding-inline-end: 3px !important;
          }
          .urlbar-input-box {
            padding-left: 10px;
          }
          &[pageproxystate="invalid"] {
            .urlbar-input-box {
              padding-left: 4px;
            }
            #urlbar-input {
              text-overflow: ellipsis;
            }
          }
          .urlbar-go-button,
          .search-go-button {
            display: none;
          }
        }
        /* floating urlbar */
        #urlbar[open] {
          position: fixed !important;
          left: 50% !important;
          top: 25% !important;
          transform: translateX(-50%);
          margin: 0 !important;
          width: 90vw !important;
          max-width: var(--pf-urlbar-width-max) !important;
          border-radius: var(--pf-urlbar-fl-radius);
          --inactive-titlebar-opacity: 1;

          .urlbar-background {
            border-radius: var(--pf-urlbar-fl-radius) !important;
            box-shadow: var(--pf-urlbar-border), var(--pf-shadow-large) !important;
            border: 0 !important;
            transition: none !important;
            --toolbar-field-focus-background-color: var(--pf-urlbar-bgcolor);
          }
          @media -moz-pref("parfait.blur.enabled") {
            backdrop-filter: var(--pf-acrylic-filter);

            .urlbar-background {
              --toolbar-field-focus-background-color: var(--pf-urlbar-bgcolor-transparent);
            }
          }
          & > .urlbar-input-container {
            padding-inline: calc((var(--urlbar-container-height) - var(--urlbar-height)) / 2 + var(--urlbar-container-padding)) !important;
            --urlbar-container-height: var(--pf-urlbar-input-height);
          }
          #urlbar-input {
            font-size: 16px !important;
            font-weight: 600 !important;
          }
          &[pageproxystate="valid"] .urlbar-input-box {
            padding-left: 8px;
          }
          #urlbar-searchmode-switcher {
            margin-inline: 1px 10px !important;
          }
          #userContext-icons {
            background-color: color-mix(in srgb, var(--identity-tab-color), transparent 80%);
            color: color-mix(in srgb, var(--identity-icon-color), var(--pf-text-color));
            margin-inline-end: 0 !important;
            padding: 6px 8px;
            border-radius: var(--pf-border-radius-small);

            #userContext-label {
              font-size: 1rem !important;
              font-weight: 600;
            }
          }
          /* fu: search mode glow */
          @media -moz-pref("parfait.urlbar.search-mode.glow") {
            &[searchmode] {
              animation: searchbar var(--pf-ts-25);
              transform-origin: center;

              &::before {
                content: "";
                width: 100%;
                height: 100%;
                position: absolute;
                animation: searchbar-expand var(--pf-ts-65);
                border-radius: var(--pf-urlbar-fl-radius);
              }
            }
          }
        }
        /* fu: urlbar skeleton */
        #urlbar-container:has(> #urlbar:is([open]))::before {
          content: "";
          width: 100%;
          height: var(--pf-urlbar-height);
          background-color: var(--pf-toolbar-bgcolor-inactive) !important;
          border: 1px dashed var(--pf-toolbar-bgcolor-active) !important;
          border-radius: var(--pf-border-radius);
          pointer-events: none;
          box-sizing: border-box;
        }
        @media not -moz-pref("sidebar.visibility", "hide-sidebar") {
          &:has(#tabbrowser-tabs:not([expanded])) #urlbar-container::before {
            position: unset !important;
            width: 100% !important;
          }
        }
      }
      /* center url */
      @media -moz-pref("parfait.urlbar.url.center") {
        #urlbar:not([open]) #urlbar-input {
          text-align: center !important;
        }
      }
      /* search icon for new tab extensions */
      #urlbar:not([textoverflow="right"]):has(> hbox > .extensionPage) {
        .searchmode-switcher {
          position: unset !important;
        }
        &:not([open]) .urlbar-input-box {
          padding-left: 4px !important;
        }
        &[open][pageproxystate="valid"] .urlbar-input-box {
          padding-left: 0 !important;
        }
      }
      /* search results */
      .urlbarView-row {
        border-radius: var(--pf-urlbar-result-radius) !important;
        --urlbarView-highlight-background: var(--pf-toolbar-bgcolor-active) !important;
        --urlbarView-highlight-color: currentColor;

        @media not -moz-pref("parfait.urlbar.results.compact") {
          &:not([type="tip"], [type="dynamic"]) {
            min-height: var(--pf-urlbar-result-height) !important;
          }
        }
        .urlbarView-row-inner {
          flex-wrap: nowrap !important;

          .urlbarView-no-wrap {
            flex-basis: unset !important;
          }
          .urlbarView-title > strong {
            font-weight: 600;
          }
          .urlbarView-url {
            margin-left: 0 !important;
            --urlbarView-small-font-size: 13px;

            .urlbarView-row:not([selected]) & {
              --link-color: color-mix(in srgb, var(--pf-text-color), transparent 30%);
            }
          }
        }
        /* sr: type */
        &[has-url]:not([type="switchtab"]) .urlbarView-title-separator {
          display: flex !important;
          opacity: 0.5;

          &::before {
            content: "\2013" !important;
          }
        }
        /* sr: hide labels */
        &[label] {
          --urlbarView-labeled-row-margin-top: 0;

          &::before {
            display: none !important;
          }
        }
        &:is([type="search"], [type="switchtab"]) {
          .urlbarView-title-separator,
          .urlbarView-action {
            display: none;
          }
        }
        /* sr: switch tab */
        &[type="switchtab"] {
          .urlbarView-no-wrap {
            flex-basis: 100% !important;
            align-items: center !important;
          }
          .urlbarView-switchToTab {
            display: flex;
            align-items: center;
            color: color-mix(in srgb, var(--pf-text-color), transparent 50%);
            background-image: none !important;
            font-size: 1.075rem !important;
            margin-inline-start: auto !important;
            padding-inline-end: 8px !important;
            visibility: visible !important;
            width: unset !important;

            &::after {
              content: "";
              width: 24px;
              height: 24px;
              margin-inline-start: 8px;
              background: center no-repeat var(--pf-icon-arrow-right-short), var(--pf-toolbar-bgcolor);
              color: var(--pf-text-color);
              border-radius: calc(var(--pf-urlbar-result-radius) - 4px);
            }
          }
          /* sr: selected item */
          &[selected] {
            .urlbarView-switchToTab {
              color: var(--pf-text-color);

              &::after {
                background-color: var(--pf-text-color);
                fill: var(--pf-urlbar-bgcolor);
              }
            }
          }
          .urlbarView-url,
          .urlbarView-button-menu {
            display: none !important;
          }
          /* sr: container */
          .urlbarView-userContext {
            display: flex !important;
            flex-direction: row-reverse;
            background-color: color-mix(in srgb, var(--identity-tab-color), transparent 70%);
            color: color-mix(in srgb, var(--identity-icon-color), var(--pf-text-color));
            padding: 5px 8px !important;
            gap: 6px;

            .urlbarView-userContext-textMode {
              display: flex !important;
            }
            .urlbarView-userContext-iconMode {
              display: flex;
              align-items: center;
            }
          }
        }
        /* sr: calculator, unit conversion */
        &:is([dynamicType="calculator"], [dynamicType="unitConversion"]) {
          min-height: var(--pf-urlbar-result-height) !important;

          .urlbarView-dynamic-calculator-input,
          .urlbarView-dynamic-unitConversion-output {
            font-weight: 600;
          }
          .urlbarView-dynamic-calculator-action::before,
          .urlbarView-dynamic-unitConversion-action::before {
            content: "\2013" !important;
          }
        }
        /* sr: icons */
        .urlbarView-favicon {
          border-radius: 4px;

          &[src^="chrome://"] {
            fill: var(--pf-icon-color);
            fill-opacity: 1;
          }
          &[src="chrome://global/skin/icons/search-glass.svg"] {
            content: var(--pf-icon-search);
            fill-opacity: 0.75;
          }
          &[src="chrome://global/skin/icons/edit-copy.svg"] {
            content: var(--pf-icon-copy);
          }
        }
        .urlbarView-button {
          margin-inline-end: 12px !important;
        }
        .urlbarView-action {
          border: none !important;
        }
      }
      /* move and hide stuff */
      #identity-box {
        margin-inline-end: 0 !important;
        order: 1;
      }
      #tracking-protection-icon-container {
        order: 1 !important;
      }
      #translations-button-locale,
      #identity-icon-label,
      #urlbar-label-box,
      #identity-permission-box > #blocked-permissions-container {
        display: none;
      }
      /* urlbar icons */
      .urlbar-icon {
        fill: var(--pf-icon-color) !important;
        --urlbar-icon-fill-opacity: 1;
      }
      #identity-box[pageproxystate="valid"]:is(.notSecureText, .chromeUI, a.extensionPage) > .identity-box-button {
        padding-inline: var(--urlbar-icon-padding) !important;
      }
      #identity-box[pageproxystate="valid"]:is(.notSecure, .mixedActiveContent, .httpsOnlyErrorPage) #identity-icon {
        list-style-image: url("chrome://devtools/skin/images/alert.svg") !important;
        fill: light-dark(var(--color-red-50), var(--color-red-30));
      }
      .urlbar-page-action,
      .urlbar-revert-button,
      .urlbar-go-button,
      .search-go-button,
      #tracking-protection-icon-container,
      #identity-box {
        margin-block: 2px;
      }
      .urlbar-go-button,
      .search-go-button {
        list-style-image: var(--pf-icon-arrow-right-short) !important;
      }
      #taskbar-tabs-button > .urlbar-icon {
        list-style-image: var(--pf-icon-install) !important;

        :root[taskbartab] & {
          list-style-image: var(--pf-icon-uninstall) !important;
        }
      }
      #pageAction-urlbar-_testpilot-containers {
        --pageAction-image: var(--pf-icon-container-open) !important;
      }
      /* ui: translations */
      #translations-button-icon {
        list-style-image: var(--pf-icon-translate) !important;
      }
      #translations-button[translationsactive] {
        order: 98;
      }
      #translations-button[translationsactive] > #translations-button-icon {
        fill: var(--pf-accent-text-color) !important;
      }
      #translations-button-circle-arrows {
        transition: all var(--pf-ts-15);

        &[hidden] {
          display: unset;
          width: 0 !important;
        }
      }
      /* ui: zoom */
      #urlbar-zoom-button {
        min-height: var(--pf-icon-size);
        margin: 0 !important;
        padding: 4px 8px !important;
        order: 99;
        animation: none !important;
        --urlbar-box-bgcolor: var(--pf-toolbar-bgcolor);
      }
      /* search mode switcher */
      #urlbar-searchmode-switcher {
        margin: 2px 0 2px 2px !important;
        padding: var(--urlbar-searchmodeswitcher-inline-padding) !important;
        border-radius: var(--pf-border-radius-small) !important;
        --urlbar-box-bgcolor: transparent;
        --urlbar-box-focus-bgcolor: transparent;

        &[open],
        &:hover {
          background-color: var(--pf-toolbar-bgcolor-hover) !important;
        }
        .searchmode-switcher-icon {
          list-style-image: var(--pf-icon-search) !important;
          fill: var(--pf-icon-color) !important;
          opacity: 0.75;
        }
        .searchmode-switcher-dropmarker { display: none; }
      }
      .searchmode-switcher-chicklet {
        background-color: color-mix(in srgb, var(--pf-accent-color), var(--toolbar-bgcolor) 40%) !important;
        color: var(--pf-text-color) !important;
        border-radius: 999px !important;
        padding-inline: 8px !important;

        #urlbar:not([open]) & {
          height: calc(var(--pf-urlbar-height) - 12px) !important;
          margin-top: 4px;
        }
        .searchmode-switcher-title {
          font-size: 12px;
          font-weight: 600;
        }
        #urlbar[open] & {
          padding-inline: 12px !important;

          .searchmode-switcher-title {
            font-size: var(--pf-font-size-1);
          }
        }
        .searchmode-switcher-close {
          width: 0 !important;
          padding: 0 !important;
          margin-inline: 0 !important;
          opacity: 0;
          transition: var(--pf-ts-15);
        }
        &:hover .searchmode-switcher-close {
          width: 16px !important;
          margin-inline: 4px -4px !important;
          opacity: 1;
        }
      }
      /* fu: search mode glow */
      @keyframes searchbar {
        0% { transform: translateX(-50%) scale(0.985); }
        100% { transform: translateX(-50%) scale(1); }
      }
      @keyframes searchbar-expand {
        0% { box-shadow: 0 0 20px color-mix(in srgb, var(--pf-accent-color), var(--toolbar-color) 20%); }
        100% { box-shadow: 0 0 300px color-mix(in srgb, var(--pf-accent-color), transparent 100%); }
      }
      /*
        Parfait - tabbar.css
        https://github.com/reizumii/parfait
      */

      /* new tab button */
      #tabbrowser-arrowscrollbox[orient="vertical"] > #tabbrowser-arrowscrollbox-periphery > #tabs-newtab-button,
      #vertical-tabs-newtab-button {
        opacity: .5;
        --tab-min-height: var(--pf-tab-height);
        --tab-inner-inline-margin: var(--pf-separation);
      }
      #tabbrowser-arrowscrollbox[orient="vertical"]  {
        #tabbrowser-arrowscrollbox-periphery {
          margin-top: calc(var(--pf-separation) / 2);

          #tabs-newtab-button {
            margin-top: 6px !important;
          }
        }
        &:not([overflowing]) #tabbrowser-arrowscrollbox-periphery::before {
          content: "";
          width: calc(100% - (var(--pf-separation) * 4));
          position: absolute;
          border-top: 1px solid var(--sidebar-border-color);
          margin-inline: calc(var(--pf-separation) * 2);
        }
      }
      #vertical-tabs-newtab-button {
        position: relative;
        margin-block: calc(var(--pf-separation) / 2) var(--pf-separation) !important;
        opacity: 1 !important;

        & > .toolbarbutton-icon,
        & > .toolbarbutton-text {
          opacity: 0.4;
        }
        &::before {
          content: "";
          width: calc(100% + (var(--tab-inner-inline-margin) * 2));
          position: absolute;
          top: calc(2px - var(--pf-separation));
          border-top: 1px solid var(--sidebar-border-color);
          transition: var(--pf-ts-15);
        }
        #tabbrowser-tabs:has(> [overflowing][scrolledtoend]) &::before {
          width: calc(100% - (var(--pf-separation) * 2));
        }
      }

      /* tabs: overflow */
      spacer[part="overflow-start-indicator"] {
        background-image: none !important;
        border-top: 1px solid var(--sidebar-border-color);
      }
      spacer[part="overflow-end-indicator"],
      #tabbrowser-tabs[orient="vertical"]::after {
        visibility: collapse;
      }

      /* tabs: collapsed mode */
      #tabbrowser-tabs[orient="vertical"]:not([expanded]) {
        --tab-collapsed-background-width: var(--pf-tab-height);

        .tab-group-label {
          min-width: var(--pf-tab-height) !important;
        }
      }

      /* tabs: pinned tabs */
      #pinned-tabs-container[orient="vertical"] {
        margin-block: -2px -4px;

        @media not -moz-pref("sidebar.visibility", "expand-on-hover") {
          #sidebar-main[hidden] &,
          #tabbrowser-tabs[expanded] & {
            padding-inline: calc(var(--pf-separation) - 4px);
            --tab-pinned-min-width-expanded: 56px;
            --tab-pinned-container-margin-inline-expanded: 0;
            --tab-height-with-margin-padding: calc(var(--pf-pinned-height) + 8px);
          }
          .tabbrowser-tab[pinned] {
            .tab-background {
              #sidebar-main[hidden] &,
              #tabbrowser-tabs[expanded] & {
                --tab-min-height: var(--pf-pinned-height);
                --tab-pinned-margin-inline-expanded: 4px;
                --tab-inner-inline-margin: 4px !important;
                --tab-block-margin: 4px;
              }
            }
            .tab-content[titlechanged] {
              background-position: calc(100% - 8px) 8px !important;
            }
          }
        }
        .tabbrowser-tab[pinned] .tab-background {
          .tabbrowser-tab:not(:hover) > .tab-stack > &:not([selected], [multiselected]) {
            background-color: var(--pf-toolbar-bgcolor) !important;
          }
          .tabbrowser-tab:hover > .tab-stack > &:not([selected], [multiselected]) {
            background-color: var(--pf-toolbar-bgcolor-hover) !important;
          }
        }
      }

      /* tabs: regular */
      #tabbrowser-tabs[orient="vertical"] {
        .tabbrowser-tab {
          padding-block: 0 !important;

          .tab-icon-image {
            transition: scale var(--pf-ts-15), opacity var(--pf-ts-15) !important;
          }
          /* tabs: title changed */
          .tab-label-container {
            transition: padding-left var(--pf-ts-15);
          }
          &[titlechanged]:not([pinned]) {
            .tab-content {
              background-image: none !important;
            }
            .tab-label-container {
              position: relative;
              padding-left: 12px;

              .tab-label::before {
                content: "";
                width: 2px;
                height: 16px;
                background-color: color-mix(in srgb, currentColor, transparent 60%);
                position: absolute;
                left: 0;
                top: 50%;
                transform: skewX(-17deg) translateY(-50%);
              }
            }
          }
          /* pending tabs */
          &[pending] {
            .tab-icon-image { opacity: 0.4; }
            .tab-label-container { opacity: 0.6; }
          }
          /* unloaded tabs */
          &[discarded] {
            .tab-icon-stack::after {
              content: "";
              width: 20px !important;
              height: 20px !important;
              border: 1px dashed var(--pf-text-color);
              position: absolute;
              left: -3px;
              top: -3px;
              border-radius: 999px;
              opacity: 0.4;
            }
            .tab-icon-image { transform: scale(0.9); }
          }
        }
        .tab-background {
          --tab-min-height: var(--pf-tab-height);
          --tab-selected-bgcolor: light-dark(rgba(255, 255, 255, 0.8), rgba(238, 239, 243, 0.2));
          --tab-selected-shadow: 0 0 1px rgba(0, 0, 0, 0.075), 0 1px 1px 1px rgba(0, 0, 0, 0.09);
          --tab-inner-inline-margin: var(--pf-separation);
          outline: none !important;

          &[multiselected]:not([selected]) {
            --tab-selected-bgcolor: var(--pf-toolbar-bgcolor-hover);
            box-shadow: none !important;
          }
          &:not([selected], [multiselected]) {
            transition: var(--pf-ts-15);
          }
        }
        .tabbrowser-tab[selected]:not([pinned]) .tab-background {
          animation: tab-select var(--pf-ts-25) var(--pf-fx-bounce);
        }
        .tab-stack {
          transition: scale var(--pf-ts-15);

          .tabbrowser-tab[selected]:hover:active:not(:has(.tab-audio-button:active, .tab-close-button:active)) & {
            scale: 0.985;
          }
        }
        .tab-content {
          padding-inline: calc(var(--tab-inline-padding) + var(--pf-separation) - 8px) !important;
        }
        .tab-label {
          color: var(--pf-text-color);

          &:-moz-window-inactive {
            color: var(--pf-text-inactive-color);
          }
        }
        &[expanded] {
          --tab-icon-end-margin: 10px !important;
        }
        .tab-close-button {
          outline: none !important;
        }
        .tab-audio-button {
          background: no-repeat center var(--pf-icon-audio-12);
          fill: currentColor;
          -moz-context-properties: fill;
          --button-icon-fill: transparent;
        }
        .tab-audio-button[muted] {
          background-image: var(--pf-icon-audio-mute-12);
        }
        .tab-close-button,
        .tab-audio-button {
          transition: scale var(--pf-ts-15);

          &:hover:active { scale: 0.9175; }
        }
        .tab-icon-overlay[soundplaying] {
          list-style-image: var(--pf-icon-audio-12) !important;
        }
        .tab-icon-overlay[muted] {
          list-style-image: var(--pf-icon-audio-mute-12) !important;
        }
        /* tabs: hide close button */
        .tabbrowser-tab[visuallyselected]:not([pinned]) {
          .tab-close-button { display: none !important; }
          &:is(:hover) .tab-close-button { display: block !important; }
        }
      }
      @keyframes tab-select {
        0%   { scale: 1.025 1.125; }
        100% { scale: 1; }
      }

      /* tabs: containers */
      #tabbrowser-tabs[orient="vertical"] .tabbrowser-tab[usercontextid] {
        .tab-context-line {
          opacity: 0.75;
          transition: var(--pf-ts-50) var(--pf-fx-bounce);
        }
        &:not([pinned]) {
          .tab-context-line {
            order: 1;
            min-height: calc(var(--tab-min-height) / 3);
            margin-block: auto !important;
          }
          &[selected] .tab-context-line {
            min-height: calc(var(--tab-min-height) / 2);
          }
        }
        &[pinned] {
          .tab-background {
            flex-direction: column-reverse !important;
          }
          .tab-context-line {
            min-width: 12px;
            height: 2px !important;
            margin: 0 auto !important;
          }
          &[selected] .tab-context-line {
            min-width: 24px;
          }
        }
      }

      /* tabs: groups */
      #tabbrowser-tabs[orient="vertical"] {
        .tab-group-label-hover-highlight {
          margin: 0 !important;
          background-color: transparent !important;
          box-shadow: none !important;
        }
        .tab-group-label {
          display: flex;
          align-items: center;
          position: relative;
          width: 100%;
          height: var(--pf-tab-height) !important;
          margin-inline-end: 0 !important;
          background-color: transparent !important;
          box-shadow: none !important;
          outline: none !important;
          color: var(--pf-text-color) !important;
          transition: var(--pf-ts-15) !important;
          --tab-border-radius: var(--pf-border-radius);

          /* folder colors */
          --pf-folder-color-1: var(--toolbar-bgcolor);
          --pf-folder-color-2: color-mix(in srgb, var(--toolbar-color), var(--toolbar-bgcolor) 50%);
          --pf-folder-color-bg: color-mix(in srgb, var(--pf-folder-color-1), light-dark(white, black) 95%);
          --pf-folder-color-fg: light-dark(color-mix(in srgb, var(--pf-folder-color-2), black 40%), color-mix(in srgb, var(--pf-folder-color-2), white 40%));

          &:-moz-window-inactive {
            color: var(--pf-text-inactive-color) !important;
          }
          tab-group:has(.tab-group-label[dragover-groupTarget]) &,
          tab-group[previewpanelactive] &,
          &:hover {
            background-color: var(--tab-hover-background-color) !important;
          }
          &::before {
            content: "";
            min-width: 24px;
            min-height: 24px;
            margin-inline: 2px 6px;
            background: no-repeat 0 0 / 22px var(--pf-icon-folder-out);
            fill: var(--pf-folder-color-fg);
            transition: transform var(--pf-ts-25) var(--pf-fx-folder);
            -moz-context-properties: fill;
          }
          &::after {
            content: "";
            width: 18px;
            height: 14px;
            display: flex;
            position: absolute;
            left: 8px;
            bottom: calc((var(--pf-tab-height) / 2) - 8px);
            background: center no-repeat var(--pf-folder-color-bg);
            fill: var(--pf-folder-color-fg);
            fill-opacity: 0;
            border-radius: 3px;
            box-shadow: inset 0 0 0 1.5px var(--pf-folder-color-fg);
            transition: transform var(--pf-ts-25) var(--pf-fx-folder), fill-opacity var(--pf-ts-25);
            -moz-context-properties: fill, fill-opacity;
          }
          tab-group[collapsed][hasactivetab] &::after {
            background-image: var(--pf-icon-folder-dots);
            fill-opacity: 1;
          }
          tab-group[collapsed]:not([hasactivetab]):has(.tabbrowser-tab[soundplaying]) &::after {
            background-image: var(--pf-icon-audio-12);
            background-size: 8px;
            fill-opacity: 1;
          }
          tab-group:has(.tab-group-label[dragover-groupTarget]) &,
          &[aria-expanded="true"] {
            &::before { transform: skewX(16deg) scale(.85); }
            &::after { transform: skewX(-16deg) scale(.85) translate(4.5px, 0px); }
          }
        }
        tab-group {
          --tab-group-line-color: color-mix(in srgb, var(--toolbar-color), var(--toolbar-bgcolor) 50%) !important;

          /* folders: accent color */
          @media -moz-pref("parfait.bg.accent-color") {
            --tab-group-line-color: color-mix(in srgb, var(--pf-accent-color), var(--toolbar-color) 30%) !important;

            .tab-group-label {
              --pf-folder-color-1: var(--pf-accent-color);
              --pf-folder-color-2: light-dark(var(--pf-accent-color), color-mix(in srgb, var(--pf-accent-color), white 60%));
            }
          }
          /* folders: tab group color */
          @media -moz-pref("parfait.tabs.groups.color") {
            .tab-group-label {
              --pf-folder-color-1: var(--tab-group-color);
              --pf-folder-color-2: var(--tab-group-color);
            }
          }
          & > .tabbrowser-tab {
            min-height: var(--pf-tab-height);
            max-height: calc(var(--pf-tab-height) + 4px);
            transition-property: min-height, max-height, opacity !important;
            transition-duration: var(--pf-ts-15) !important;

            #tabbrowser-tabs[movingtab] &:not(:is([selected], [multiselected])) {
              transition: var(--pf-ts-15) !important;
            }
          }
          &[collapsed] > .tabbrowser-tab:not([selected], [busy]) {
            display: unset !important;
            min-height: 0;
            max-height: 0;
            opacity: 0;
            pointer-events: none;
          }
          &[collapsed] .tabbrowser-tab[busy] {
            display: unset !important;
          }
        }
        .tab-group-label-container {
          max-width: 100% !important;
          margin-block: 2px !important;
          margin-inline: var(--pf-separation) !important;

          #tabbrowser-tabs[orient="vertical"] & {
            tab-group:not([collapsed]) > &, tab-group[collapsed][hasactivetab] > & {
              padding-block-end: 2px !important;
            }
          }
          &::after {
            #tabbrowser-tab[orient="vertical"][expanded] & { display: none; }
          }
        }
        .tab-group-line {
          #tabbrowser-tabs[orient="vertical"][expanded] & {
            width: 0 !important;
          }
        }
        .tab-group-overflow-count-container { display: none !important; }
        &[expanded] {
          tab-group > :is(.tabbrowser-tab),
          &[movingtab][movingtab-addToGroup]:not([movingtab-group], [movingtab-ungroup]) .tabbrowser-tab:is(:active, [multiselected]) {
            --space-medium: 14px;
          }
        }
      }
      /*
        Parfait - findbar.css
        https://github.com/reizumii/parfait
      */

      /* findbar */
      .browserContainer > findbar {
        position: absolute;
        top: 16px;
        right: 16px;
        width: var(--pf-findbar-width);
        padding-block: 0 !important;
        background-color: var(--pf-panel-bgcolor) !important;
        border: 1px solid var(--pf-border-color) !important;
        border-radius: var(--pf-border-radius);
        box-shadow: var(--pf-shadow-medium) !important;
        transition: top var(--pf-ts-25) !important;
        visibility: visible !important;

        &[hidden] {
          display: flex !important;
          top: -100px;
        }
        @media -moz-pref("parfait.blur.enabled") {
          backdrop-filter: var(--pf-acrylic-filter);
          --pf-panel-bgcolor: var(--pf-panel-bgcolor-transparent);
        }
        .findbar-container {
          flex-wrap: wrap;
          margin-left: 0 !important;
          min-height: 40px;
          height: 100% !important;
        }
        .findbar-closebutton {
          position: absolute;
          top: 8px;
          right: 8px;
          margin: 0 !important;
          min-width: 24px;
          min-height: 24px;
        }
        hbox[anonid="findbar-textbox-wrapper"] {
          width: var(--pf-findbar-width) !important;
          min-height: 40px;
          padding: 8px;
          border-bottom: 1px solid var(--pf-border-color);
          gap: 4px;

          .findbar-textbox {
            width: calc((var(--pf-findbar-width) - (16px * 2)) - (24px * 3)) !important;
            background: none !important;
            border: 0 !important;
            box-shadow: none !important;
            outline: none !important;
          }
          .findbar-find-previous,
          .findbar-find-next {
            width: 24px;
            height: 24px;
            margin: 0 !important;
          }
        }
        checkbox {
          margin: 8px 3px !important;

          &:hover .checkbox-label-box {
            background-color: var(--pf-toolbar-bgcolor-hover);
          }
          &[checked] .checkbox-label-box {
            background-color: var(--pf-toolbar-bgcolor-active);
          }
          .checkbox-label-box {
            border-radius: var(--pf-border-radius-xsmall);
          }
          .checkbox-icon {
            width: 24px;
            height: 24px;
            margin: 0 !important;
            padding: 4px;
            display: block !important;
            fill: var(--pf-text-color);
            -moz-context-properties: fill;

            .findbar-highlight & {
              content: var(--pf-icon-search-highlight);
            }
            .findbar-case-sensitive  & {
              content: var(--pf-icon-search-matchcase);
            }
            .findbar-match-diacritics & {
              content: var(--pf-icon-search-matchdiacritics);
            }
            .findbar-entire-word & {
              content: var(--pf-icon-search-matchwholeword);
            }
          }
          &.findbar-highlight {
            margin-left: 8px !important;
          }
        }
        .checkbox-check,
        .checkbox-label,
        .findbar-find-status[data-l10n-id="findbar-wrapped-to-top"] {
          display: none;
        }
      }
      /*
        Parfait - popups.css
        https://github.com/reizumii/parfait
      */

      /* extensions panel */
      #unified-extensions-panel {
        --panel-width: var(--pf-extensions-width) !important;
      }
      #unified-extensions-messages-container {
        --arrowpanel-menuitem-margin: 2px;
      }
      #unified-extensions-view {
        --menu-panel-width-wide: var(--pf-extensions-width) !important;

        toolbarseparator,
        .panel-header {
          display: none !important;
        }
        .panel-subview-body {
          margin-inline: 8px;
          margin-block: 4px 6px;
        }
      }
      #unified-extensions-area,
      .unified-extensions-list {
        display: grid;
        grid-template-columns: repeat(4, 1fr);
        grid-gap: 8px;
        --arrowpanel-menuitem-margin: 0;
      }
      .unified-extensions-list {
        margin-top: 8px;
        filter: grayscale(1);

        .unified-extensions-item {
          background-color: color-mix(in srgb, var(--pf-toolbar-bgcolor), transparent 70%);
          border-radius: var(--pf-border-radius) !important;
        }
      }
      .unified-extensions-item {
        margin-block: 0 !important;
      }
      .unified-extensions-item-menu-button,
      .unified-extensions-item-contents {
        display: none;
      }
      .unified-extensions-item-action-button {
        justify-content: center !important;
        --arrowpanel-menuitem-border-radius: var(--pf-border-radius);
        --button-background-color-ghost: var(--pf-toolbar-bgcolor);
        --uei-icon-size: 16px;
      }
      .unified-extensions-item-icon,
      .unified-extensions-item .webextension-browser-action.subviewbutton > .toolbarbutton-badge-stack {
        margin-inline-end: 0 !important;
      }
      #unified-extensions-manage-extensions {
        border: 1px solid var(--pf-border-color);

        .toolbarbutton-text {
          text-align: center !important;
        }
      }

      /* status panel */
      #statuspanel-label {
        margin-inline: 8px !important;
        margin-bottom: 8px !important;
        padding: 4px 10px !important;
        border: 1px solid light-dark(rgba(0, 0, 0, 0.125), rgba(255, 255, 255, 0.125)) !important;
        border-radius: var(--pf-border-radius) !important;

        @media -moz-pref("parfait.bg.accent-color") {
          background-color: color-mix(in srgb, var(--pf-accent-color), var(--pf-panel-bgcolor) 80%) !important;
        }
      }

      /* context menu */
      @media not (-moz-platform: macos) {
        menupopup {
          --panel-padding: 5px 4px !important;
          color: var(--panel-color);
        }
        menu, menuitem, menucaption {
          --menuitem-border-radius: 5px !important;
          --menuitem-padding: 3px 10px;
          --menuitem-margin-inline: 1px;
          --menuitem-margin: 1px var(--menuitem-margin-inline);
        }
        :root:not([lwtheme]) {
          menu, menuitem {
            &:where([_moz-menuactive]:not([disabled="true"])) {
              background: color-mix(in srgb, var(--pf-accent-color), black 20%) !important;
              color: var(--pf-menu-color) !important;
            }
          }
        }
        menuseparator {
          padding-inline: 10px !important;
        }
        menupopup > menu::after {
          background-image: var(--pf-icon-chevron-right-small) !important;
          --menu-arrow-size: 12px;
        }
        menuitem[badge]::after {
          background-color: var(--pf-toolbar-bgcolor-active) !important;
          color: currentColor !important;
          border: 0 !important;
          --space-xxsmall: 1px;
          --border-radius-small: 999px;
        }
        #context-navigation {
          flex-direction: column;
          align-items: start;

          .menuitem-iconic {
            width: calc(100% - (var(--menuitem-margin-inline) * 2));
            justify-content: start !important;
            padding: var(--menuitem-padding) !important;
            margin: var(--menuitem-margin) !important;

            &::after { content: attr(aria-label); }
            .menu-icon { display: none !important; }
          }
        }
      }
      panel toolbarseparator {
        --panel-separator-color: color-mix(in srgb, currentColor 12%, transparent);
      }
      /* native panels */
      @media (-moz-platform: macos) or (-moz-windows-mica-popups) {
        panel[type="arrow"] {
          transition: none !important;
          appearance: auto !important;
          -moz-default-appearance: menupopup;
          --panel-background: var(--pf-panel-bgcolor-transparent) !important;
          --panel-border-color: transparent !important;
          --panel-shadow-margin: 0 !important;
          --panel-border-radius: 0 !important;
        }
      }
      /* context menu: icons */
      #protections-popup-mainView .subviewbutton-nav:not(.notFound),
      .widget-overflow-list .subviewbutton-nav,
      .PanelUI-subView .subviewbutton-nav {
        &::after {
          content: var(--pf-icon-chevron-right-small) !important;
          fill-opacity: 0.4 !important;
        }
      }
      #appMenu-fullscreen-button2 {
        list-style-image: var(--pf-icon-fullscreen) !important;

        &[checked] {
          list-style-image: var(--pf-icon-fullscreen-exit) !important;
        }
      }

      /* tabs list */
      .all-tabs-mute-button[soundplaying] {
        list-style-image: var(--pf-icon-audio-12) !important;
      }
      .all-tabs-mute-button[muted] {
        list-style-image: var(--pf-icon-audio-mute-12) !important;
      }

      /* tab groups preview */
      #tabgroup-panel-content {
        --menuitem-max-width: var(--pf-tab-group-preview-width);
      }

      /* fullscreen */
      .pointerlockfswarning {
        background-color: rgba(0, 0, 0, 0.75) !important;
        padding: 14px 20px !important;
        box-shadow: var(--pf-shadow-medium) !important;
        border: none !important;
        --border-radius-medium: 12px;

        &:is([data-identity="verifiedDomain"], [data-identity="unknownIdentity"])::before {
          width: var(--pf-icon-size) !important;
          height: var(--pf-icon-size) !important;
        }
        .pointerlockfswarning-domain-text,
        .pointerlockfswarning-generic-text {
          font-size: var(--pf-font-size-1) !important;
        }
      }
      #fullscreen-exit-button {
        padding: 6px 10px !important;
      }

      /* notifications */
      #notifications-toolbar {
        position: fixed;
        z-index: 5;
        width: 450px;
        bottom: calc(var(--pf-separation) / 2);
        right: calc(var(--pf-separation) / 2);
      }
      notification-message {
        margin: 0 !important;
        border-radius: var(--pf-border-radius) !important;

        &::before,
        &[style*="opacity: 0"] {
          display: none !important;
        }
      }
      .container {
        padding: 10px 16px !important;
      }
      .container > .content > .text-container {
        padding-block: 4px 12px !important;
      }

      /* tab switcher */
      #ctrlTab-panel {
        --panel-background: var(--arrowpanel-background) !important;
        --panel-color: var(--toolbox-color) !important;
        --panel-border-radius: var(--pf-border-radius) !important;
      }
      .ctrlTab-preview,
      #ctrlTab-showAll {
        text-shadow: none !important;
      }
      .ctrlTab-preview-inner {
        border: 0 !important;
        border-radius: var(--pf-border-radius) !important;

        .ctrlTab-preview:focus & {
          background-color: var(--toolbarbutton-hover-background) !important;
        }
      }
      .ctrlTab-canvas {
        border: 1px solid var(--pf-border-color);
        border-radius: var(--pf-border-radius-small);
        box-shadow: var(--pf-shadow-medium) !important;
        overflow: hidden;
      }
      .ctrlTab-favicon-container {
        justify-content: flex-start !important;
      }
      .ctrlTab-favicon {
        width: 16px !important;
        height: 16px !important;
        margin-inline: 0 !important;
        margin-block: 8px 0 !important;
        padding: 0 !important;
        border: 0 !important;
        box-shadow: none !important;
        background: transparent !important;
      }
      .ctrlTab-label {
        justify-content: start !important;
        margin-left: 26px !important;
        margin-top: -18px !important;
        font-size: var(--pf-font-size-1);
        font-weight: 500;
      }
      #ctrlTab-showAll-container {
        opacity: 0;
        height: 0 !important;
      }
      /*
        Parfait - player.css
        https://github.com/reizumii/parfait
      */

      @-moz-document url("chrome://global/content/pictureinpicture/player.xhtml") {
        @media (-moz-platform: windows) {
          :root {
            --player-bg-color: transparent !important;
          }
        }
        #controls {
          width: 100% !important;
          height: 100% !important;
          margin: 0 !important;
          opacity: 0;
          transition: opacity var(--pf-ts-15);

          &:hover {
            opacity: 1;
          }
          body:fullscreen &:not([showing], [keying], [donthide]) {
            opacity: 0;
          }
        }
        #controls-bottom {
          --controls-bottom-distance: 12px;
        }
        #controls-bottom-gradient {
          background-image: none !important;
        }
        .control-item {
          font-family: system-ui, sans-serif;
          opacity: 1 !important;
        }
        .controls-bottom-lower {
          grid-template-columns: repeat(2, 1fr) !important;
          margin: 0 12px !important;
        }
        .controls-bottom-upper {
          width: auto !important;
          margin: 0 12px !important;
        }
        .control-button {
          min-width: 28px !important;
          min-height: 24px !important;
          max-width: 28px !important;
          max-height: 24px !important;
          background-size: 16px !important;
          transition: var(--pf-ts-15) !important;
          --border-radius-small: 999px;

          &:hover:active {
            background-size: 14px !important;
          }
        }
        #close,
        #unpip,
        .center-controls .control-button {
          min-width: 36px !important;
          min-height: 36px !important;
          background-color: rgba(0, 0, 0, 0.5) !important;
          position: relative;
          --close-btn-fill-color: #fff;

          &:hover::before {
            content: "";
            background: rgba(255, 255, 255, 0.2);
            position: absolute;
            transform: scale(0.8);
            border-radius: 999px;
            inset: 0;
          }
        }
        #playpause {
          min-width: 48px !important;
          min-height: 48px !important;
        }
        .start-controls,
        .end-controls {
          align-items: center;
          justify-content: center;
          padding: 4px;
          background-color: rgba(0, 0, 0, 0.5);
          border-radius: 999px;
          box-sizing: border-box;
          gap: 4px !important;
        }
        .start-controls:has(#timestamp[hidden]) {
          background-color: transparent;
        }
        .center-controls {
          position: fixed;
          display: flex !important;
          align-items: center;
          top: 50%;
          transform: translateY(-50%);
        }
        #timestamp {
          font-size: 0.825rem !important;
          width: fit-content !important;
          padding: 0 10px !important;
          grid-area: unset !important;
        }
        /* yabai */
        @media -moz-pref("parfait.blur.enabled") {
          #close, #unpip,
          .center-controls .control-button,
          .start-controls, .end-controls {
            backdrop-filter: var(--pf-background-filter);
          }
          .player-holder > #browser {
            clip-path: inset(0 round 0.01px) !important;
          }
        }
        /* scrubbers */
        #scrubber,
        #audio-scrubber {
          &::-moz-range-thumb {
            width: 4px !important;
            height: 16px !important;
            border: 0 !important;
          }
          &::-moz-range-track {
            background-color: rgba(91, 91, 91, 0.4) !important;
          }
          &::-moz-range-progress {
            border-radius: 4px 0 0 4px !important;
          }
        }
        #scrubber::-moz-range-progress,
        #scrubber::-moz-range-thumb {
          background-color: var(--pf-accent-color) !important;
        }
        /* toolips */
        .control-item:focus-visible::after,
        .control-item:hover::after {
          font-size: 0.75rem;
          padding: 6px 12px !important;
          background-color: rgba(0, 0, 0, 0.5) !important;
        }
        .center-tooltip:focus-visible::after,
        .center-tooltip:hover::after {
          right: 0 !important;
          bottom: 3.5em !important;
        }
        /* popup */
        .arrow { display: none; }
        .box {
          font-size: 0.825rem !important;
          padding: 0 !important;
        }
        .panel-legend,
        .box label:not(.switch) {
          font-family: system-ui, sans-serif !important;
        }
        input:checked + .slider {
          background-color: var(--pf-accent-color) !important;
        }
        .font-size-selection-radio > input[type="radio"]:checked {
          border-color: var(--pf-accent-color) !important;
        }
        /* icons */
        #seekBackward {
          background-image: url("./parfait-theme/assets/icons/seek-backward.svg") !important;
        }
        #seekForward {
          background-image: url("./parfait-theme/assets/icons/seek-forward.svg") !important;
        }
        #controls:not(.muted) #audio {
          background-image: url("./parfait-theme/assets/icons/audio.svg") !important;
        }
        #controls.muted #audio {
          background-image: url("./parfait-theme/assets/icons/audio-mute.svg") !important;
        }
        #closed-caption {
          background-image: url("./parfait-theme/assets/icons/captions.svg") !important;
        }
        body:not(:fullscreen) #fullscreen {
          background-image: url("./parfait-theme/assets/icons/fullscreen.svg") !important;
        }
        body:fullscreen #fullscreen {
          background-image: url("./parfait-theme/assets/icons/fullscreen-exit.svg") !important;
        }
        /* breakpoints */
        @media (width <= 300px) {
          .end-controls { display: none !important; }
        }
        @media (width >= 300px) {
          .start-controls,
          #timestamp {
            display: grid !important;
          }
        }
      }
      /*
        Parfait - icons.css
        https://github.com/reizumii/parfait
      */

      :root {
        /* parfait icons by reizumi */
        --pf-icon-arrow-right-short: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M11.44 9H2V7.5H11.44L7.25 3.31L8.31 2.25L13.78 7.72C13.9205 7.86063 13.9993 8.05125 13.9993 8.25C13.9993 8.44875 13.9205 8.63937 13.78 8.78L8.31 14.25L7.25 13.189L11.44 9Z'/%3E%3C/svg%3E");
        --pf-icon-audio-12: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 12 12'%3E%3Cpath d='M1 4.095h.515c.265 0 .519-.105.706-.291l2.615-2.605A.683.683 0 0 1 6 1.682v8.636a.682.682 0 0 1-1.164.483L2.221 8.196a1 1 0 0 0-.706-.291H1a1 1 0 0 1-1-1v-1.81a1 1 0 0 1 1-1M10.75 6c0-.706-.149-1.388-.421-1.976s-.646-1.041-1.06-1.34A.626.626 0 0 1 10 1.67c.608.439 1.113 1.07 1.464 1.83A6 6 0 0 1 12 6a6 6 0 0 1-.536 2.5c-.351.76-.856 1.391-1.464 1.83a.624.624 0 1 1-.731-1.014c.414-.299.788-.752 1.06-1.34s.421-1.27.421-1.976m-2.5 0c0-.276-.05-.547-.146-.797a2 2 0 0 0-.401-.653.625.625 0 0 1 .918-.848c.279.302.5.66.65 1.054a3.48 3.48 0 0 1 0 2.488c-.15.394-.371.752-.65 1.054a.625.625 0 0 1-.918-.848 2 2 0 0 0 .401-.653c.096-.25.146-.521.146-.797'/%3E%3C/svg%3E");
        --pf-icon-audio-mute-12: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 12 12'%3E%3Cpath d='M10.932 3.683a.626.626 0 0 1 .885.885L10.384 6l1.433 1.433a.626.626 0 0 1-.885.885L9.5 6.885 8.067 8.318a.626.626 0 0 1-.885-.885L8.615 6 7.182 4.568a.626.626 0 0 1 .885-.885L9.5 5.115ZM1 4.095h.515c.265 0 .519-.105.706-.291l2.615-2.605A.683.683 0 0 1 6 1.682v8.636a.683.683 0 0 1-1.164.483L2.221 8.196a1 1 0 0 0-.706-.291H1a1 1 0 0 1-1-1v-1.81a1 1 0 0 1 1-1'/%3E%3C/svg%3E");
        --pf-icon-avatar: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M8 3c.784 0 1.613.37 2.121.879C10.63 4.387 11 5.216 11 6s-.37 1.613-.879 2.121A3.16 3.16 0 0 1 8 9c-.784 0-1.613-.37-2.121-.879A3.16 3.16 0 0 1 5 6c0-.784.37-1.613.879-2.121A3.16 3.16 0 0 1 8 3M6.763 4.763c-.351.351-.513.709-.513 1.237s.162.886.513 1.237.709.513 1.237.513.886-.162 1.237-.513S9.75 6.528 9.75 6s-.162-.886-.513-1.237S8.528 4.25 8 4.25s-.886.162-1.237.513M8 0c2.164 0 4.243.93 5.657 2.343C15.07 3.757 16 5.836 16 8s-.93 4.243-2.343 5.657a8 8 0 0 1-.626.56C11.664 15.31 9.863 16 8 16c-1.864 0-3.664-.69-5.032-1.784v.001l-.131-.109a7.6 7.6 0 0 1-.793-.768l-.007-.008C.797 11.934 0 10.004 0 8c0-2.164.93-4.243 2.343-5.657C3.757.93 5.836 0 8 0M3.227 3.227C1.971 4.483 1.25 6.091 1.25 8c0 1.683.56 3.131 1.553 4.311A6.98 6.98 0 0 1 8 10c2.063 0 3.916.892 5.197 2.312.993-1.18 1.553-2.629 1.553-4.312 0-1.909-.721-3.517-1.977-4.773S9.909 1.25 8 1.25s-3.517.721-4.773 1.977M8 14.75c1.683 0 3.131-.56 4.311-1.553A5.73 5.73 0 0 0 8 11.25a5.73 5.73 0 0 0-4.312 1.947C4.868 14.19 6.317 14.75 8 14.75'/%3E%3C/svg%3E");
        --pf-icon-bookmarks-square: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='m5.738 8.912-1.43-1.187a.61.61 0 0 1 .014-.947.6.6 0 0 1 .334-.125l1.848-.12.251-.187.682-1.714a.605.605 0 0 1 1.127 0l.682 1.714.25.187 1.849.12a.606.606 0 0 1 .348 1.072L10.265 8.91l-.09.296.455 1.788a.6.6 0 0 1-.231.639.61.61 0 0 1-.68.023l-1.564-.989h-.31l-1.563.989a.607.607 0 0 1-.912-.662l.454-1.783ZM13 1a2 2 0 0 1 2 2v10a2 2 0 0 1-2 2H3a2 2 0 0 1-2-2V3a2 2 0 0 1 2-2Zm.75 1.85-.6-.6H2.85l-.6.6v10.3l.6.6h10.3l.6-.6Z'/%3E%3C/svg%3E");
        --pf-icon-chevron-right-small: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 12 12'%3E%3Cpath d='M4.12 2a.63.63 0 0 1 .439.172l3.463 3.466v.705L4.557 9.809a.626.626 0 0 1-.884-.887l2.934-2.934-2.933-2.93A.627.627 0 0 1 4.119 2'/%3E%3C/svg%3E");
        --pf-icon-container-open: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M8.125 2v5.875H14V13a2 2 0 0 1-1.796 1.989L12 15H3l-.204-.011a2 2 0 0 1-1.785-1.785L1 13V4a2 2 0 0 1 2-2Zm0 7.125v4.625H12a.75.75 0 0 0 .75-.75V9.125Zm-1.25 0H2.25V13c0 .414.336.75.75.75h3.875Zm0-1.25V3.25H3a.75.75 0 0 0-.75.75v3.875Zm3.554-6.791A.5.5 0 0 1 10.707 1H14.7l.3.3v3.993a.5.5 0 0 1-.854.353l-1.454-1.454-2.475 2.475a.628.628 0 0 1-1.068-.441.63.63 0 0 1 .183-.443l2.475-2.475-1.454-1.454a.498.498 0 0 1 .076-.77'/%3E%3C/svg%3E");
        --pf-icon-copy: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M13.989 10.204A2 2 0 0 1 12 12h-.5v-1.25h.65l.6-.6v-7.3l-.6-.6h-5.3l-.6.6v.65H5V3c0-1.036.787-1.887 1.796-1.989L7 1h5a2 2 0 0 1 2 2v7ZM9.204 4.011A2 2 0 0 1 11 6v7l-.011.204a2 2 0 0 1-1.785 1.785L9 15H4a2 2 0 0 1-1.989-1.796L2 13V6a2 2 0 0 1 2-2h5ZM3.25 5.85v7.3l.6.6h5.3l.6-.6v-7.3l-.6-.6h-5.3Z'/%3E%3C/svg%3E");
        --pf-icon-cut: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M4.5 10c.572 0 1.19.247 1.615.594l1.156-1.927-3.807-6.345a.625.625 0 1 1 1.072-.644L8 7.452l3.464-5.774a.625.625 0 1 1 1.072.644L8.729 8.667l1.156 1.927C10.31 10.247 10.928 10 11.5 10c.645 0 1.35.314 1.768.732S14 11.855 14 12.5s-.314 1.35-.732 1.768S12.145 15 11.5 15s-1.35-.314-1.768-.732S9 13.145 9 12.5c0-.245.045-.5.125-.743L8 9.882l-1.125 1.875c.08.243.125.498.125.743 0 .645-.314 1.35-.732 1.768S5.145 15 4.5 15s-1.35-.314-1.768-.732S2 13.145 2 12.5s.314-1.35.732-1.768S3.855 10 4.5 10m-.884 1.616c-.26.261-.366.494-.366.884s.106.623.366.884c.261.26.494.366.884.366s.623-.106.884-.366c.26-.261.366-.494.366-.884s-.106-.623-.366-.884c-.261-.26-.494-.366-.884-.366s-.623.106-.884.366m7 0c-.26.261-.366.494-.366.884s.106.623.366.884c.261.26.494.366.884.366s.623-.106.884-.366c.26-.261.366-.494.366-.884s-.106-.623-.366-.884c-.261-.26-.494-.366-.884-.366s-.623.106-.884.366'/%3E%3C/svg%3E");
        --pf-icon-devices: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M15.375 11a.625.625 0 0 1 0 1.25H8V11ZM5 5a2 2 0 0 1 2 2v6a2 2 0 0 1-2 2H2l-.204-.011a2 2 0 0 1-1.785-1.785L0 13V7l.011-.204a2 2 0 0 1 1.785-1.785L2 5Zm-3.75 8c0 .414.336.75.75.75h3a.75.75 0 0 0 .75-.75V7A.75.75 0 0 0 5 6.25H2a.75.75 0 0 0-.75.75ZM14 1a2 2 0 0 1 2 2v5a2 2 0 0 1-1.796 1.989L14 10H8V8.75h6.15l.6-.6v-5.3l-.6-.6h-9.3l-.6.6V4H3V3a2 2 0 0 1 2-2ZM4.375 11.75a.625.625 0 0 1 0 1.25h-1.75a.625.625 0 0 1 0-1.25Z'/%3E%3C/svg%3E");
        --pf-icon-email: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M8.376 8.5h-.752L1.252 3.948 1.25 4v8.15l.6.6h12.3l.6-.6V4l-.002-.052ZM8 7.231l5.574-3.981H2.426Zm-6.204 6.758a2 2 0 0 1-1.785-1.785L0 12V4a2 2 0 0 1 2-2h12a2 2 0 0 1 2 2v8a2 2 0 0 1-1.796 1.989L14 14H2Z'/%3E%3C/svg%3E");
        --pf-icon-forget: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M10.624 10.424a.6.6 0 0 1-.312-.084l-3-1.732L7 8.066V4.625a.625.625 0 1 1 1.25 0v3.081l2.688 1.552a.627.627 0 0 1-.314 1.166M5.293 6H1.3L1 5.7V1.707a.5.5 0 0 1 .854-.354l1.459 1.459A6.95 6.95 0 0 1 8 1c3.859 0 7 3.141 7 7s-3.141 7-7 7a6.973 6.973 0 0 1-6.968-6.322.626.626 0 0 1 .562-.682.636.636 0 0 1 .682.562A5.725 5.725 0 0 0 8 13.75 5.756 5.756 0 0 0 13.75 8 5.756 5.756 0 0 0 8 2.25a5.7 5.7 0 0 0-3.805 1.445l1.451 1.451a.5.5 0 0 1 .109.545.5.5 0 0 1-.462.309'/%3E%3C/svg%3E");
        --pf-icon-fullscreen: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='m2.25 13.15.6.6H5V15H3a2 2 0 0 1-2-2v-2h1.25ZM15 13a2 2 0 0 1-2 2h-2v-1.25h2.15l.6-.6V11H15ZM5 1v1.25H2.85l-.6.6V5H1V3a2 2 0 0 1 2-2Zm8 0a2 2 0 0 1 2 2v2h-1.25V2.85l-.6-.6H11V1Z'/%3E%3C/svg%3E");
        --pf-icon-fullscreen-exit: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M3 11a2 2 0 0 1 2 2v2H3.75v-2.15l-.6-.6H1V11Zm12 1.25h-2.15l-.6.6V15H11v-2a2 2 0 0 1 2-2h2ZM5 3a2 2 0 0 1-2 2H1V3.75h2.15l.6-.6V1H5Zm7.25.15.6.6H15V5h-2a2 2 0 0 1-2-2V1h1.25Z'/%3E%3C/svg%3E");
        --pf-icon-install: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M1 14.625c0-.345.28-.625.625-.625h12.75a.625.625 0 0 1 0 1.25H1.625A.625.625 0 0 1 1 14.625m3.5-7.25.801-.961 2.074 1.813V1h1.25v7.227l2.074-1.813.801.961-2.849 2.442a1 1 0 0 1-1.302 0Zm8.704-4.364A2 2 0 0 1 15 5v6a2 2 0 0 1-1.796 1.989L13 13H3a2 2 0 0 1-1.989-1.796L1 11V5a2 2 0 0 1 2-2h2v1.25H2.85l-.6.6v6.3l.6.6h10.3l.6-.6v-6.3l-.6-.6H11V3h2Z'/%3E%3C/svg%3E");
        --pf-icon-uninstall: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='m11.5 9.7-.801.961-2.074-1.813V14.7h-1.25V8.848l-2.074 1.813L4.5 9.7l2.849-2.442a1 1 0 0 1 1.302 0ZM13 1a2 2 0 0 1 2 2v9a2 2 0 0 1-2 2h-2v-1.25h2.15l.6-.6v-5.9H2.25v5.9l.6.6H5V14H3a2 2 0 0 1-2-2V3a2 2 0 0 1 2-2ZM2.85 2.25l-.6.6V5h11.5V2.85l-.6-.6Z'/%3E%3C/svg%3E");
        --pf-icon-library: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M2 2a1 1 0 0 0-1 1v2a1 1 0 0 0 1 1v7l.01.203A2 2 0 0 0 4 15h8l.203-.01a2.004 2.004 0 0 0 1.787-1.787L14 13V6l.102-.004a1 1 0 0 0 .892-.892L15 5V3c0-.518-.394-.945-.898-.996L14 2Zm.25 1.25h11.5v1.5H2.25Zm1 2.75h9.5v7.15l-.6.6h-8.3l-.6-.6Zm2.375 2a.625.625 0 1 0 0 1.25h4.75a.625.625 0 1 0 0-1.25Z'/%3E%3C/svg%3E");
        --pf-icon-menu: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M3 7a1 1 0 1 1 0 2 1 1 0 0 1 0-2m5 0a1 1 0 1 1 0 2 1 1 0 0 1 0-2m5 0a1 1 0 1 1 0 2 1 1 0 0 1 0-2'/%3E%3C/svg%3E");
        --pf-icon-openfile: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M3.667 6.855c.289-.444.902-.811 1.43-.855h7.653V4.85l-.6-.6H7.42l-.458-.2-1.445-1.559a.76.76 0 0 0-.554-.241H1.85l-.6.6v8.493ZM14.355 6c.544.05 1.146.382 1.389.781.242.398.26 1.086.054 1.592l-2.463 4.75c-.287.455-.907.832-1.443.877H2.005A2.01 2.01 0 0 1 0 11.995v-8.99C0 1.899.899 1 2.005 1h2.958a2.01 2.01 0 0 1 1.47.641L7.693 3h4.302C13.101 3 14 3.899 14 5.005V6Zm-2.463 6.75c.211.045.276.006.333-.202l2.463-4.75c.139-.16.088-.203-.012-.368-.101-.165-.115-.23-.321-.18H5.097c-.207-.044-.27-.007-.33.197L1.911 12.75Z'/%3E%3C/svg%3E");
        --pf-icon-paste: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M5.25 2.75h5.5v-1.5h-5.5ZM12 3l-.005.103A1 1 0 0 1 11 4H5a1 1 0 0 1-1-1v-.75H2.85l-.6.6v11.3l.6.6h10.3l.6-.6V2.85l-.6-.6H12ZM5 0h6a1 1 0 0 1 1 1h1a2 2 0 0 1 2 2v11a2 2 0 0 1-1.796 1.989L13 16H3l-.204-.011a2 2 0 0 1-1.785-1.785L1 14V3a2 2 0 0 1 2-2h1a1 1 0 0 1 1-1m0 5.625C5 5.28 5.28 5 5.625 5h4.75a.625.625 0 0 1 0 1.25h-4.75A.625.625 0 0 1 5 5.625m0 3C5 8.28 5.28 8 5.625 8h4.75a.625.625 0 0 1 0 1.25h-4.75A.625.625 0 0 1 5 8.625m0 3c0-.345.28-.625.625-.625h2.75a.625.625 0 0 1 0 1.25h-2.75A.625.625 0 0 1 5 11.625'/%3E%3C/svg%3E");
        --pf-icon-plus-square: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M13 1a2 2 0 0 1 2 2v10a2 2 0 0 1-2 2H3a2 2 0 0 1-2-2V3a2 2 0 0 1 2-2Zm.75 1.85-.6-.6H2.85l-.6.6v10.3l.6.6h10.3l.6-.6ZM6.762 8.625H4.625a.625.625 0 1 1 0-1.25h2.25l.5-.5V4.442a.625.625 0 1 1 1.25 0v2.433l.5.5h2.25a.625.625 0 1 1 0 1.25h-2.25l-.5.5v2.25a.625.625 0 1 1-1.25 0v-2.25Z'/%3E%3C/svg%3E");
        --pf-icon-print: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M10 1a2 2 0 0 1 2 2v1h2a2 2 0 0 1 2 2v5l-.01.204a2 2 0 0 1-1.786 1.785L14 13h-2a2 2 0 0 1-2 2H6a2 2 0 0 1-1.99-1.796L4 13H2l-.204-.01A2 2 0 0 1 0 11V6a2 2 0 0 1 2-2h2V3a2 2 0 0 1 2-2zM5.25 13.15l.6.6h4.3l.6-.6v-3.9h-5.5zm-4-7.3v5.3l.6.6H4V8h8v3.75h2.15l.6-.6v-5.3l-.6-.6H1.85zm4-3V4h5.5V2.85l-.6-.6h-4.3z'/%3E%3C/svg%3E");
        --pf-icon-profiler: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M5.189 6.957a.627.627 0 0 1 .854.232l1.755 3.073q.1-.012.202-.012a1.75 1.75 0 1 1-1.311.592L4.957 7.811a.627.627 0 0 1 .232-.854M8 2a8 8 0 0 1 8 8v1.167l-.01.187a1.834 1.834 0 0 1-1.636 1.636l-.187.01H11v-1.25h3.167a.583.583 0 0 0 .583-.583V10a6.75 6.75 0 1 0-13.5 0v1.167c0 .322.261.583.583.583H5V13H1.833A1.833 1.833 0 0 1 .01 11.354L0 11.167V10a8 8 0 0 1 8-8'/%3E%3C/svg%3E");
        --pf-icon-savepage: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M15 13a2 2 0 0 1-2 2H3a2 2 0 0 1-2-2V3a2 2 0 0 1 2-2h8.476c.416 0 .817.16 1.119.447l1.9 1.804c.322.307.505.733.505 1.179zm-1.25-8.57a.38.38 0 0 0-.117-.273l-1.899-1.803a.38.38 0 0 0-.258-.104H11V5a1 1 0 0 1-1 1H5a1 1 0 0 1-1-1V2.25H2.85l-.6.6v10.3l.6.6H3V9a1 1 0 0 1 1-1h8a1 1 0 0 1 1 1v4.75h.15l.6-.6zm-9.5 9.32h7.5v-4.5h-7.5zm1-9h4.5v-2.5h-4.5z'/%3E%3C/svg%3E");
        --pf-icon-screenshot: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M10.382 1c.379 0 .725.214.894.553L12 3h2a2 2 0 0 1 2 2v8a2 2 0 0 1-2 2H2a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h2l.724-1.447a1 1 0 0 1 .754-.543l.14-.01Zm-5.61 3.25H1.85l-.6.6v8.3l.6.6h12.3l.6-.6v-8.3l-.6-.6h-2.922l-1-2H5.772ZM8 5.5A3.25 3.25 0 1 1 8 12a3.25 3.25 0 0 1 0-6.5m0 1.25a2 2 0 1 0-.001 3.999A2 2 0 0 0 8 6.75'/%3E%3C/svg%3E");
        --pf-icon-search: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M7.625 2a5.5 5.5 0 0 1 4.382 8.821l1.648 1.649a.75.75 0 1 1-1.06 1.06l-1.649-1.648A5.5 5.5 0 1 1 7.625 2m0 1.5a4 4 0 1 0 0 8 4 4 0 0 0 0-8'/%3E%3C/svg%3E");
        --pf-icon-search-highlight: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M2.49893 12.6246C2.61892 12.6246 2.73892 12.6046 2.85692 12.5656L6.28981 11.4196L13.2886 4.42184C14.0186 3.69086 14.0186 2.5009 13.2886 1.76992L12.2286 0.709954C11.4967 -0.0200238 10.3087 -0.0200238 9.57671 0.709954L2.57793 7.70874L1.43296 11.1446C1.29796 11.5506 1.40196 11.9926 1.70495 12.2946C1.92095 12.5096 2.20594 12.6246 2.49893 12.6246ZM10.4607 1.59493C10.7027 1.35093 11.1017 1.35093 11.3437 1.59493L12.4046 2.65589C12.6486 2.89889 12.6486 3.29588 12.4046 3.53887L11.3397 4.60484L9.39472 2.65989L10.4607 1.59493ZM3.66989 8.38472L8.50974 3.54487L10.4537 5.48881L5.61383 10.3297L2.69692 11.3026L3.66989 8.38472Z'/%3E%3Cpath d='M14.8166 13.3136L13.0226 13.8615C12.3306 14.0725 11.5906 14.1105 10.8857 13.9675L8.80373 13.5506C7.58477 13.3076 6.29781 13.4796 5.18484 14.0355C3.95288 14.6515 2.46693 14.4115 1.49196 13.4356L1.44096 13.3846L0.607983 14.3205C1.46296 15.1745 2.59992 15.6245 3.75289 15.6245C4.42887 15.6245 5.10985 15.4705 5.74383 15.1525C6.6088 14.7205 7.60877 14.5855 8.55874 14.7765L10.6407 15.1935C11.5506 15.3755 12.5006 15.3265 13.3876 15.0555L15.1815 14.5075L14.8166 13.3136Z'/%3E%3C/svg%3E");
        --pf-icon-search-matchcase: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M14.375 6c.345 0 .625.28.625.625v4.75c0 .345-.28.625-.625.625a.62.62 0 0 1-.62-.571A3 3 0 0 1 12 12a3 3 0 1 1 1.755-5.43.623.623 0 0 1 .62-.57M12 7.25a1.75 1.75 0 1 0 .001 3.501A1.75 1.75 0 0 0 12 7.25M4.5 3A3.5 3.5 0 0 1 8 6.5v4.875a.625.625 0 0 1-1.25 0V8.25h-4.5v3.125a.625.625 0 0 1-1.25 0V6.5A3.5 3.5 0 0 1 4.5 3m0 1.25A2.25 2.25 0 0 0 2.25 6.5V7h4.5v-.5A2.25 2.25 0 0 0 4.5 4.25'/%3E%3C/svg%3E");
        --pf-icon-search-matchdiacritics: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M12 6c.654 0 1.26.209 1.753.565a.625.625 0 0 1 1.247.06v4.75a.625.625 0 0 1-1.247.06A3 3 0 1 1 12 6m0 1.25a1.75 1.75 0 1 0 .001 3.501A1.75 1.75 0 0 0 12 7.25M4.5 3A3.5 3.5 0 0 1 8 6.5v4.875a.625.625 0 0 1-1.25 0V8.25h-4.5v3.125a.625.625 0 0 1-1.25 0V6.5A3.5 3.5 0 0 1 4.5 3m2.25 3.5a2.25 2.25 0 1 0-4.5 0V7h4.5ZM10 3.625c0-.345.28-.625.625-.625h3.75a.625.625 0 0 1 0 1.25h-3.75A.625.625 0 0 1 10 3.625M6.276 1.063a.5.5 0 1 1-.447.894L4.5 1.292l-1.329.665a.5.5 0 1 1-.447-.894L4.099.375h.802Z'/%3E%3C/svg%3E");
        --pf-icon-search-matchwholeword: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M11 5a3 3 0 1 1-1.753 5.435.625.625 0 0 1-1.247-.06v-7.75a.625.625 0 0 1 1.25 0v2.938A3 3 0 0 1 11 5m0 1.25a1.75 1.75 0 1 0 .001 3.501A1.75 1.75 0 0 0 11 6.25M1 12.625c0-.345.28-.625.625-.625h12.75a.625.625 0 0 1 0 1.25H1.625A.625.625 0 0 1 1 12.625M4 5c.654 0 1.26.209 1.753.565A.625.625 0 0 1 7 5.625v4.75a.625.625 0 0 1-1.247.06A3 3 0 1 1 4 5m0 1.25a1.75 1.75 0 1 0 0 3.5 1.75 1.75 0 0 0 0-3.5'/%3E%3C/svg%3E");
        --pf-icon-sidebar: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M14 1a2 2 0 0 1 2 2v10a2 2 0 0 1-2 2H2a2 2 0 0 1-1.989-1.796L0 13V3a2 2 0 0 1 2-2ZM1.25 2.85v10.3l.6.6H6V2.25H1.85Zm12.9 10.9.6-.6V2.85l-.6-.6h-6.9v11.5ZM5 4.375C5 4.72 4.72 5 4.375 5h-1.75a.625.625 0 0 1 0-1.25h1.75c.345 0 .625.28.625.625m0 2C5 6.72 4.72 7 4.375 7h-1.75a.625.625 0 0 1 0-1.25h1.75c.345 0 .625.28.625.625m0 2C5 8.72 4.72 9 4.375 9h-1.75a.625.625 0 0 1 0-1.25h1.75c.345 0 .625.28.625.625'/%3E%3C/svg%3E");
        --pf-icon-tabs: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M3 1a2 2 0 0 0-2 2v7l.01.203A2 2 0 0 0 3 12h.5v-1.25h-.65l-.6-.6v-7.3l.6-.6h7.3l.6.6v.65H12V3a2 2 0 0 0-1.797-1.99L10 1Zm3 3a2 2 0 0 0-2 2v7l.01.203A2 2 0 0 0 6 15h7l.203-.01a2.004 2.004 0 0 0 1.787-1.787L15 13V6a2 2 0 0 0-1.797-1.99L13 4Zm-.15 1.25h7.3l.6.6v7.3l-.6.6h-7.3l-.6-.6v-7.3Z'/%3E%3C/svg%3E");
        --pf-icon-text: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M14 0a2 2 0 0 1 2 2v12a2 2 0 0 1-2 2H2a2 2 0 0 1-2-2V2a2 2 0 0 1 2-2Zm.75 1.85-.6-.6H1.85l-.6.6v12.3l.6.6h12.3l.6-.6ZM5.5 4A2.5 2.5 0 0 1 8 6.5V12H6.75V8.25h-2.5V12H3V6.5A2.5 2.5 0 0 1 5.5 4m0 1.25c-.69 0-1.25.56-1.25 1.25V7h2.5v-.5c0-.69-.56-1.25-1.25-1.25M10.25 7H11a2 2 0 0 1 2 2v1a2 2 0 0 1-2 2H9V4h1.25Zm0 3.75H11a.75.75 0 0 0 .75-.75V9a.75.75 0 0 0-.75-.75h-.75Z'/%3E%3C/svg%3E");
        --pf-icon-translate: url("data:image/svg+xml,%3Csvg width='16' height='16' viewBox='0 0 16 16' fill='context-fill' fill-opacity='context-fill-opacity' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M 0 1.75 L 4.375 1.75 L 4.375 0 L 5.625 0 L 5.625 1.75 L 10 1.75 L 10 3 L 8.901 3 C 8.441 4.921 7.698 6.652 6.395 8.159 C 6.186 8.4 5.964 8.635 5.728 8.862 C 6.511 9.722 7.363 10.336 8.258 10.717 L 10.016 6.464 L 10.066 6.363 C 10.201 6.14 10.443 6 10.709 6 L 11.295 6 C 11.55 6 11.786 6.129 11.923 6.339 L 11.975 6.433 L 15.974 15 L 14.594 15 L 13.311 12.25 L 8.976 12.25 L 7.839 15 L 6.487 15 L 7.78 11.873 C 6.685 11.41 5.68 10.674 4.78 9.679 C 3.753 10.473 2.508 11.172 1 11.783 L 1 10.428 C 2.195 9.907 3.179 9.332 3.995 8.706 C 3.203 7.613 2.511 6.29 1.932 4.75 L 3.271 4.75 C 3.764 5.976 4.326 7.018 4.941 7.883 C 5.121 7.706 5.29 7.525 5.449 7.341 C 6.524 6.098 7.183 4.661 7.614 3 L 0 3 Z M 11.012 7.324 L 9.492 11 L 12.727 11 Z'%3E%3C/path%3E%3C/svg%3E");

        /* traffic lights */
        --pf-tl-min-icon: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M11.37 6.88H4.64a1.122 1.122 0 0 0 0 2.244h6.73a1.122 1.122 0 1 0 0-2.243'/%3E%3C/svg%3E");
        --pf-tl-max-icon: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M4.64 9.784 9.783 4.64H5.761c-.466 0-1.122.656-1.122 1.122zm1.586 1.587h4.023c.466 0 1.122-.656 1.122-1.122V6.226z'/%3E%3C/svg%3E");
        --pf-tl-close-icon: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M4.832 4.832a1.12 1.12 0 0 0 0 1.587l1.586 1.586-1.586 1.587a1.12 1.12 0 0 0 0 1.586c.44.44 1.147.44 1.586 0l1.587-1.586 1.587 1.586c.439.44 1.147.44 1.586 0a1.12 1.12 0 0 0 0-1.586L9.592 8.005l1.586-1.586a1.12 1.12 0 0 0 0-1.587 1.12 1.12 0 0 0-1.586 0L8.005 6.419 6.418 4.832a1.12 1.12 0 0 0-1.586 0'/%3E%3C/svg%3E");
        --pf-tl-restore-icon: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 16 16'%3E%3Cpath d='M7.72984 12.8744V8.85191C7.72984 8.38577 8.38577 7.72984 8.85191 7.72984H12.8744L7.72984 12.8744Z'/%3E%3Cpath d='M8.28453 7.16344C8.2841 7.62955 7.62844 8.28453 7.16246 8.28453H3.14L8.28453 3.14V7.16344Z'/%3E%3C/svg%3E");

        /* folder */
        --pf-icon-folder-out: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='22' height='22' fill='context-fill' fill-opacity='context-fill-opacity' stroke='context-fill' stroke-opacity='context-fill-opacity' viewBox='0 0 22 22'%3E%3Cpath fill-opacity='0.25' stroke-width='1.5' d='M2.75 5A2.25 2.25 0 0 1 5 2.75h3.948c.51 0 1.006.174 1.405.493l.857.685a3.75 3.75 0 0 0 2.342.822H17A2.25 2.25 0 0 1 19.25 7v10A2.25 2.25 0 0 1 17 19.25H5A2.25 2.25 0 0 1 2.75 17z'/%3E%3C/svg%3E");
        --pf-icon-folder-dots: url("data:image/svg+xml,%3Csvg width='12' height='12' viewBox='0 0 12 12' fill='context-fill' fill-opacity='context-fill-opacity' xmlns='http://www.w3.org/2000/svg'%3E%3Ccircle cx='2' cy='6' r='1.25'/%3E%3Ccircle cx='6' cy='6' r='1.25'/%3E%3Ccircle cx='10' cy='6' r='1.25'/%3E%3C/svg%3E");

        /* firefox */
        --pf-browser-icon: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='context-fill' fill-opacity='context-fill-opacity' viewBox='0 0 24 24'%3E%3Cpath d='M8.824 7.287c.008 0 .004 0 0 0m-2.8-1.4c.006 0 .003 0 0 0m16.754 2.161c-.505-1.215-1.53-2.528-2.333-2.943.654 1.283 1.033 2.57 1.177 3.53l.002.02c-1.314-3.278-3.544-4.6-5.366-7.477-.091-.147-.184-.292-.273-.446a4 4 0 0 1-.13-.24 2 2 0 0 1-.172-.46.03.03 0 0 0-.027-.03.04.04 0 0 0-.021 0l-.006.001-.01.005.005-.008c-2.585 1.515-3.657 4.168-3.932 5.856a6.2 6.2 0 0 0-2.305.587.297.297 0 0 0-.147.37c.057.162.24.24.396.17a5.6 5.6 0 0 1 2.008-.523l.067-.005a5.9 5.9 0 0 1 1.957.222l.095.03a6 6 0 0 1 .616.228q.12.054.238.112l.107.055a6 6 0 0 1 .368.211 5.95 5.95 0 0 1 2.034 2.104c-.62-.437-1.733-.868-2.803-.681 4.183 2.09 3.06 9.292-2.737 9.02a5.2 5.2 0 0 1-1.513-.292 4 4 0 0 1-.538-.232c-1.42-.735-2.593-2.121-2.74-3.806 0 0 .537-2 3.845-2 .357 0 1.38-.998 1.398-1.287-.005-.095-2.029-.9-2.817-1.677-.422-.416-.622-.616-.8-.767a4 4 0 0 0-.301-.227 5.4 5.4 0 0 1-.032-2.842c-1.195.544-2.124 1.403-2.8 2.163h-.006c-.46-.584-.428-2.51-.402-2.913-.006-.025-.343.176-.389.206a8.4 8.4 0 0 0-1.136.974q-.596.606-1.085 1.303a9.8 9.8 0 0 0-1.562 3.52c-.003.013-.11.487-.19 1.073q-.02.135-.037.272a8 8 0 0 0-.069.667l-.002.034-.023.387-.001.06C.386 18.795 5.593 24 12.016 24c5.752 0 10.527-4.176 11.463-9.661q.028-.223.052-.448c.232-1.994-.025-4.09-.753-5.844z'/%3E%3C/svg%3E");
      }
      /* browser icon */
      .tab-icon-image[src="chrome://branding/content/icon32.png"] {
        content: var(--pf-browser-icon);
      }
      .site-information-popup[connection="chrome"] .identity-popup-security-connection,
      #identity-box[pageproxystate="valid"].chromeUI #identity-icon {
        list-style-image: var(--pf-browser-icon) !important;
      }
      /* tabs */
      .tab-icon-image[src="chrome://browser/skin/controlcenter/dashboard.svg"] {
        content: url("chrome://browser/skin/tracking-protection.svg");
      }
      /* icons: rounded favicons */
      .tab-icon-image {
        border-radius: 4px;
        overflow: hidden;
      }
    '';
  };
}
