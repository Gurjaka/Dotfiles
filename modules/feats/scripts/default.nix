{
  flake.homeModules.scripts = {inputs', ...}: {
    home.packages = with inputs'.self.packages; [
      nixAudit
      cformat
      flakeInit
      fuzzelNotes
      fuzzelPower
      fuzzelTmux
      mpdNotify
      nixflow
      toggleTheme
      wallrandom
    ];
  };
}
