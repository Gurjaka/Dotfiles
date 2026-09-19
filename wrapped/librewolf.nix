{
  programs.nati.apps.librewolf = {
    enable = true;
    installViaNati = false;
    templates = palette: {
      "librewolf-custom.css" = {
        content = ''
          :root {
            --pf-accent-color: ${palette.base09};
            --pf-accent-text-color: color-mix(in srgb, ${palette.base09}, ${palette.base05} 30%);
            --pf-accent-primary-color: color-mix(in srgb, ${palette.base09}, ${palette.base00} 50%);

            --pf-browser-bgcolor-mix: ${palette.base00};
            --pf-browser-bgcolor: color-mix(in oklab, ${palette.base09}, ${palette.base00} var(--pf-browser-contrast));
            --pf-browser-bgcolor-transparent: color-mix(in srgb, ${palette.base00}, transparent 70%);
            --pf-browser-opacity: 100%;
            --pf-browser-contrast: 90%;

            --pf-sidebar-bgcolor: ${palette.base00};
            --pf-panel-bgcolor: ${palette.base00};
            --pf-panel-bgcolor-transparent: color-mix(in srgb, ${palette.base00}, transparent 40%);

            --pf-text-color: ${palette.base05};
            --pf-text-color-inactive: color-mix(in srgb, ${palette.base05}, transparent 30%);

            --pf-icon-color: color-mix(in srgb, ${palette.base04}, transparent 20%);
            --pf-icon-color-active: color-mix(in srgb, ${palette.base04}, ${palette.base06} 60%);

            --pf-favicon-bgcolor: color-mix(in srgb, currentColor 35%, transparent);

            --pf-tab-selected-bgcolor: color-mix(in srgb, ${palette.base02}, transparent 30%);

            --pf-input-bgcolor: color-mix(in srgb, ${palette.base00}, transparent 60%);
            --pf-toolbar-bgcolor: color-mix(in srgb, ${palette.base00}, transparent 40%);
            --pf-toolbar-bgcolor-hover: color-mix(in srgb, ${palette.base02}, transparent 30%);
            --pf-toolbar-bgcolor-active: color-mix(in srgb, ${palette.base03}, transparent 20%);
            --pf-toolbar-bgcolor-inactive: color-mix(in srgb, ${palette.base00}, transparent 50%);

            --pf-urlbar-bgcolor: ${palette.base00};
            --pf-urlbar-bgcolor-transparent: color-mix(in srgb, ${palette.base00}, transparent 12.5%);

            --pf-border-color: color-mix(in srgb, ${palette.base06}, transparent 87%);
            --pf-border-color-light: color-mix(in srgb, ${palette.base06}, transparent 92%);
          }
        '';
        dest = "$HOME/.librewolf/default/chrome/parfait";
      };
    };
  };
}
