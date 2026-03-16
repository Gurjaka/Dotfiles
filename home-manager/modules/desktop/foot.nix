{font, ...}: {
  programs.foot = {
    enable = true;
    # Serivce doesn't work great, better to autostart with your compositor
    server.enable = false;
    settings = {
      main = {
        term = "foot";
        font = "${font}:size=13:antialias=true:autohint=false, monospace:size=14";
        pad = "25x25";
        dpi-aware = "no";
      };
      mouse = {
        hide-when-typing = "yes";
      };
    };
  };
}
