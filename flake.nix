{
  description = "Gurjaka's NixOS/Home-Manager playground";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

    ndg = {
      url = "github:feel-co/ndg/05b763972c24a5be69f0dd891205ee9b2dc7b68a";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # qtile-flake = {
    #   url = "github:gurjaka/qtile/animations-wlroots";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    qtile-flake = {
      url = "git+file:///home/gurami/dev/qtile";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    qtile-extras-flake = {
      url = "github:elparaguayo/qtile-extras";
      flake = false;
    };

    ghostty = {
      url = "github:ghostty-org/ghostty";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # juna = {
    #   url = "git+https://codeberg.org/juna-lab/juna";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    juna = {
      url = "git+file:///home/gurami/dev/juna";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    mpd-rpc = {
      url = "git+https://codeberg.org/Gurjaka/mpd-rpc";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs:
    inputs.flake-parts.lib.mkFlake {inherit inputs;} {
      systems = inputs.nixpkgs.lib.systems.flakeExposed;

      imports = with inputs; [
        home-manager.flakeModules.home-manager
        (import-tree [./modules ./docs])
      ];

      flake.colorscheme = "solarized";
    };
}
