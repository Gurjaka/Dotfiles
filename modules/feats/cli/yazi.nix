{
  flake.homeModules.yazi = {
    programs.yazi = let
      saneSeparator = " ";
    in {
      enable = true;
      enableZshIntegration = true;
      enableFishIntegration = true;
      shellWrapperName = "y";
      settings = {
        mgr = {
          ratio = [2 3 4];
          sort_by = "alphabetical";
          show_symlink = true;
        };
        preview = {
          max_width = 2560;
          max_height = 1440;
        };
      };
      initLua =
        #Lua
        ''
          function Entity:padding() return "${saneSeparator}" end
          function Linemode:padding() return "${saneSeparator}" end
        '';
      theme = {
        status = {
          sep_left = {
            open = saneSeparator;
            close = saneSeparator;
          };
          sep_right = {
            open = saneSeparator;
            close = saneSeparator;
          };
        };
        tabs = {
          sep_inner = {
            open = saneSeparator;
            close = saneSeparator;
          };
          sep_outer = {
            open = saneSeparator;
            close = saneSeparator;
          };
        };
      };
    };
  };
}
