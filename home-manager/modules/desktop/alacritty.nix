{font, ...}: {
  programs.alacritty = {
    enable = false;

    settings = {
      env.TERM = "xterm-256color";

      window.padding = {
        x = 20;
        y = 20;
      };

      font = {
        size = 13;
        normal = {
          family = font;
          style = "Medium";
        };
        bold = {
          family = font;
          style = "Bold";
        };
        italic = {
          family = font;
          style = "Italic";
        };
        bold_italic = {
          family = font;
          style = "Bold Italic";
        };
      };

      # For juna testing
      colors.primary = {
        background = "#e5e9f0";
        foreground = "#2e3440";
      };
    };
  };
}
