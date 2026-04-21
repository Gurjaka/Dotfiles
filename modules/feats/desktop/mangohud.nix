{
  flake.homeModules.mangohud = {
    programs.mangohud = {
      enable = true;
      settings = {
        cpu_temp = true;
        gpu_temp = true;
      };
    };
  };
}
