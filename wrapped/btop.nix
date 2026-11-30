{
  config,
  pkgs,
  ...
}: let
  isAmdGpu = builtins.elem "amdgpu" (config.boot.initrd.kernelModules or []);
  btopPkg =
    if isAmdGpu
    then pkgs.btop-rocm
    else pkgs.btop;
in {
  programs.nati.apps.btop = {
    enable = true;
    wrapper = pkgs: wrapLib:
      wrapLib.wrapThemed {
        name = "btop";
        pkg = btopPkg;
        bin = "btop";
        configFile = "btop.conf";
        extraFlags = ''--themes-dir \$XDG_RUNTIME_DIR/nati/'';
      };
    templates = palette: {
      "btop.conf".content = ''
        color_theme = "btop-nati"
      '';

      "btop-nati.theme".content = ''
        theme[main_bg]     = "${palette.base00}"
        theme[main_fg]     = "${palette.base04}"
        theme[title]       = "${palette.base08}"
        theme[highlight]   = "${palette.base09}"
        theme[selected_bg] = "${palette.base03}"
        theme[selected_fg] = "${palette.base06}"
        theme[inactive_fg] = "${palette.base03}"
        theme[graph_line]  = "${palette.base10}"
        theme[proc_misc]   = "${palette.base07}"
        theme[cpu_box]     = "${palette.base11}"
        theme[mem_box]     = "${palette.base12}"
        theme[net_box]     = "${palette.base14}"
        theme[disk_box]    = "${palette.base13}"
        theme[proc_box]    = "${palette.base15}"
      '';
    };
    onSwitch = ''
      pkill -USR2 -u "$(id -u)" -f btop 2>/dev/null;
    '';
  };
}
