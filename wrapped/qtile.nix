{
  pkgs,
  inputs,
  font,
  ...
}: let
  qtileFlake = inputs.qtile-flake.packages.${pkgs.stdenv.hostPlatform.system}.default;

  qtileNoTests = qtileFlake.overrideAttrs (oldAttrs: {
    disabledTests = oldAttrs.disabledTests ++ ["test_net"];
    dontUsePytestCheck = "please dont";
    postInstall = ''
      install resources/qtile.desktop -Dt $out/share/xsessions
      install resources/qtile-wayland.desktop -Dt $out/share/wayland-sessions
    '';
  });
in {
  themed = true;
  installViaNati = false;

  wrapper = pkgs: wrapLib: qtileNoTests;

  templates = palette: {
    "theme.py" = ''
      colors = {
      	 "font": "${font}",
      	 "base00": "${palette.base00}",
      	 "base01": "${palette.base01}",
      	 "base02": "${palette.base02}",
      	 "base03": "${palette.base03}",
      	 "base04": "${palette.base04}",
      	 "base05": "${palette.base05}",
      	 "base06": "${palette.base06}",
      	 "base07": "${palette.base07}",
      	 "base08": "${palette.base08}",
      	 "base09": "${palette.base09}",
      	 "base10": "${palette.base10}",
      	 "base11": "${palette.base11}",
      	 "base12": "${palette.base12}",
      	 "base13": "${palette.base13}",
      	 "base14": "${palette.base14}",
      	 "base15": "${palette.base15}",
      }
    '';
  };

  onSwitch = ''
    qtile cmd-obj -o cmd -f reload_config
  '';
}
