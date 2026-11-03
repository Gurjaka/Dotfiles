{
  description = "Gurjaka's NixOS/Home-Manager playground";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";

    flake-parts.url = "github:hercules-ci/flake-parts";

    import-tree.url = "github:vic/import-tree";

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
      url = "github:gurjaka/qtile/animations-wlroots";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    qtile-extras-flake = {
      url = "github:elparaguayo/qtile-extras";
      flake = false;
    };

    juna = {
      url = "git+file:///home/gurami/dev/juna";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # juna = {
    #   url = "git+https://codeberg.org/juna-lab/juna";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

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

  outputs = inputs:
    inputs.flake-parts.lib.mkFlake {inherit inputs;} {
      systems = inputs.nixpkgs.lib.systems.flakeExposed;

      imports = [
        (inputs.import-tree [./modules ./docs])
      ];

      flake.colorscheme = "nord";
    };
}
