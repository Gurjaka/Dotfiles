{
  programs.nati.apps.fastfetch = {
    enable = true;
    wrapper = pkgs: wrapLib:
      wrapLib.wrap {
        name = "fastfetch";
        pkg = pkgs.fastfetch;
        bin = "fastfetch";
        configFile = "config.jsonc";
        configText = builtins.toJSON {
          "$schema" = "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json";
          display = {
            separator = " ";
          };
          logo = {
            padding = {
              top = 1;
            };
            type = "small";
          };
          modules = [
            {
              key = "╭───────────╮";
              type = "custom";
            }
            {
              format = "{user-name}";
              key = "│ {#31} user    {#keys}│";
              type = "title";
            }
            {
              format = "{host-name}";
              key = "│ {#32}󰇅 hname   {#keys}│";
              type = "title";
            }
            {
              key = "│ {#33}󱦟 os age  {#keys}│";
              keyColor = "magenta";
              text = "printf \"\\e[0m%s days\\e[0m\" \"$(( ($(date +%s) - $(stat -c %W /)) / 86400 ))\"";
              type = "command";
            }
            {
              key = "│ {#34}󰅐 uptime  {#keys}│";
              type = "uptime";
            }
            {
              key = "│ {#34}{icon} distro  {#keys}│";
              type = "os";
            }
            {
              key = "│ {#35} kernel  {#keys}│";
              type = "kernel";
            }
            {
              key = "│ {#36} wm      {#keys}│";
              type = "wm";
            }
            {
              key = "│ {#36}󰇄 desktop {#keys}│";
              type = "de";
            }
            {
              key = "│ {#31} term    {#keys}│";
              type = "terminal";
            }
            {
              key = "│ {#32} shell   {#keys}│";
              type = "shell";
            }
            {
              key = "│ {#33}󰍛 cpu     {#keys}│";
              showPeCoreCount = true;
              type = "cpu";
            }
            {
              folders = "/";
              key = "│ {#34}󰉉 disk    {#keys}│";
              type = "disk";
            }
            {
              key = "│ {#36} memory  {#keys}│";
              type = "memory";
            }
            {
              key = "├───────────┤";
              type = "custom";
            }
            {
              key = "│ {#39} colors  {#keys}│";
              symbol = "circle";
              type = "colors";
            }
            {
              key = "╰───────────╯";
              type = "custom";
            }
          ];
        };
      };
  };
}
