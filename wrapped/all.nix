{
  pkgs,
  lib,
  inputs,
  homePath,
  font,
  ...
}: {
  alacritty = import ./alacritty.nix {inherit pkgs font;};
  btop = import ./btop.nix {inherit pkgs;};
  fastfetch = import ./fastfetch.nix {inherit pkgs;};
  foot = import ./foot.nix {inherit pkgs lib font;};
  fuzzel = import ./fuzzel.nix {inherit lib font;};
  rmpc = import ./rmpc.nix {inherit pkgs;};
  kitty = import ./kitty.nix {inherit lib font;};
  qtile = import ./qtile.nix {inherit pkgs inputs font;};
  swaync = import ./swaync.nix {inherit font;};
  vesktop = import ./vesktop.nix {inherit pkgs font;};
  mpdris = import ./mpdris.nix {inherit homePath;};
  ruff = import ./ruff.nix {inherit pkgs;};
  librewolf = import ./librewolf.nix {inherit pkgs;};
  mangohud = import ./mangohud.nix {inherit pkgs;};
}
