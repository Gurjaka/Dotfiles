{
  description = "Gurjaka's NixOS/Home-Manager playground";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";

    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    mnw.url = "github:Gerg-L/mnw";

    # qtile-flake = {
    #   url = "git+file:///home/gurami/dev/qtile";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    qtile-flake = {
      url = "git+https://codeberg.org/gurjaka/qtile?ref=refs/heads/animations-wlroots";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    qtile-extras-flake = {
      url = "github:elparaguayo/qtile-extras";
      flake = false;
    };

    # juna = {
    #   url = "git+file:///home/gurami/dev/juna";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    juna = {
      url = "git+https://codeberg.org/juna-lab/juna";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nati = {
      url = "git+https://codeberg.org/gurjaka/nati";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    kabra = {
      url = "git+https://codeberg.org/gurjaka/kabra";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    parfait = {
      url = "github:reizumii/parfait";
      flake = false;
    };
  };

  outputs = inputs @ {nixpkgs, ...}: let
    duke = import ./lib.nix {
      inherit nixpkgs;
      lib = nixpkgs.lib;
    };
  in {
    formatter = duke.forAllSystems (pkgs: pkgs.alejandra);

    nixosConfigurations = {
      big-hat = import ./modules/hosts/big-hat/default.nix {inherit inputs duke;};
      griggs = import ./modules/hosts/griggs/default.nix {inherit inputs duke;};
      solaire = import ./modules/hosts/solaire/default.nix {inherit inputs duke;};
    };
  };
}
