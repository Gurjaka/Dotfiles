{
  description = "Gurjaka's NixOS/Home-Manager playground";

  outputs = {
    self,
    nixpkgs,
    home-manager,
    ...
  } @ inputs: let
    supportedSystems = ["x86_64-linux"];

    forAllSystems = f: nixpkgs.lib.genAttrs supportedSystems (system: f nixpkgs.legacyPackages.${system});

    mkFlatConfigurations = systems: attrs: mapFn:
      nixpkgs.lib.foldl (acc: system: acc // (mapFn system attrs)) {} systems;

    mkHost = {
      hostname,
      specialArgs ? {},
      modules ? [],
    }:
      nixpkgs.lib.nixosSystem {
        specialArgs = specialArgs;
        modules =
          [
            ./hosts/${hostname}/configuration.nix
          ]
          ++ modules;
      };

    mkHome = {
      hostname,
      pkgs,
      specialArgs ? {},
      modules ? [],
    }:
      home-manager.lib.homeManagerConfiguration {
        pkgs = pkgs;
        modules = [./hosts/${hostname}/home.nix] ++ modules;
        extraSpecialArgs = specialArgs;
      };

    flakeAttrs = rec {
      systemSettings = {
        colorscheme = "nord";
        font = "JetBrainsMono Nerd Font";
      };

      propagatedArgs =
        {
          inherit inputs;
        }
        // systemSettings;
    };
  in {
    formatter = forAllSystems (pkgs: pkgs.alejandra);

    packages = forAllSystems (pkgs: {
      docsHtml = (import ./docs/default.nix {inherit pkgs inputs;}).html;
    });

    nixosConfigurations = mkFlatConfigurations supportedSystems flakeAttrs (
      system: sysAttrs: {
        big-hat = mkHost rec {
          hostname = "big-hat";
          specialArgs = sysAttrs.propagatedArgs;
          modules = with inputs; [
            # ./hosts/${hostname}/wrapper.nix
            ./hosts/${hostname}/secrets
            agenix.nixosModules.default
            # juna.wrappers.default
          ];
        };

        griggs = mkHost rec {
          hostname = "griggs";
          specialArgs = sysAttrs.propagatedArgs;
          modules = with inputs; [
            ./hosts/${hostname}/secrets
            agenix.nixosModules.default
          ];
        };

        solaire = mkHost rec {
          hostname = "solaire";
          specialArgs = sysAttrs.propagatedArgs;
          modules = with inputs; [
            # ./hosts/${hostname}/wrapper.nix
            # ./hosts/${hostname}/secrets
            agenix.nixosModules.default
            # juna.wrappers.default
          ];
        };
      }
    );

    homeConfigurations = mkFlatConfigurations supportedSystems flakeAttrs (
      system: sysAttrs: let
          userInfo = rec {
            userEmail = "esartia.gurika@gmail.com";
            userGit = "Gurjaka";
            homePath = "/home/gurami";
            flakePath = "${homePath}/dotfiles";
            shell = "fish";
          };
        in {
        big-hat = (mkHome {
          hostname = "big-hat";
          pkgs = nixpkgs.legacyPackages.${system};
          specialArgs = sysAttrs.propagatedArgs // userInfo;
          modules = with inputs; [
            juna.homeManagerModules.default
          ];
        });

        solaire = (mkHome {
          hostname = "solaire";
          pkgs = nixpkgs.legacyPackages.${system};
          specialArgs = sysAttrs.propagatedArgs // userInfo;
          modules = with inputs; [
            juna.homeManagerModules.default
          ];
        });
      }
    );
  };

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    ndg = {
      url = "github:feel-co/ndg/05b763972c24a5be69f0dd891205ee9b2dc7b68a";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    qtile-flake = {
      url = "github:qtile/qtile";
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

    juna = {
      url = "git+https://codeberg.org/juna-lab/juna";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # juna = {
    #   url = "git+file:///home/gurami/dev/juna";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    mpd-rpc = {
      url = "git+https://codeberg.org/Gurjaka/mpd-rpc";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
}
