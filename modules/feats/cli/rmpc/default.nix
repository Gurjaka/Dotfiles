{
  flake.homeModules.rmpc = {
    programs.rmpc = {
      enable = true;
      config = builtins.readFile ./config.ron;
    };
  };
}
