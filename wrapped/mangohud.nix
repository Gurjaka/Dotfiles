{
  programs.nati.apps.mangohud = {
    enable = true;
    wrapper = pkgs: wrapLib:
      wrapLib.wrapEnv {
        name = "mangohud";
        pkg = pkgs.mangohud;
        bin = "mangohud";
        envVars = {MANGOHUD_CONFIG = "cpu_temp,gpu_temp";};
      };
  };
}
