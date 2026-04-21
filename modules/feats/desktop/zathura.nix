{
  flake.homeModules.zathura = {font, ...}: {
    programs.zathura = {
      enable = true;
      options.font = "${font} 16";
    };
  };
}
