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

    flakeAttrs = rec {
      flakePath = "${homePath}/Dotfiles";
      homePath = "/home/${userInfo.user}";

      systemSettings = {
        host = "desktop";
        drivers = "amd";
        timezone = "Asia/Tbilisi";
        locale = "en_US.UTF-8";
        shell = "fish";
        colorscheme = "nord";
        font = "JetBrainsMono Nerd Font";
      };

      userInfo = {
        user = "gurami";
        userEmail = "esartia.gurika@gmail.com";
        userGit = "Gurjaka";
      };

      propagatedArgs =
        {
          inherit inputs flakePath homePath;
        }
        // systemSettings
        // userInfo;

      nixosModules = with inputs; [
        ./nixos/configuration.nix
        ./secrets
        agenix.nixosModules.default
      ];

      homeManagerModules = with inputs; [
        ./themes/juna.nix
        ./home-manager/home.nix
        focus-mode.homeManagerModules.default
        juna.homeManagerModules.default
      ];
    };
  in {
    formatter = forAllSystems (pkgs: pkgs.alejandra);

    packages = forAllSystems (pkgs: {
      docsHtml = (import ./docs/default.nix {inherit pkgs inputs;}).html;

      testDocs = pkgs.writeScriptBin "test-docs" ''
        PROJECT_ROOT=$(git rev-parse --show-toplevel 2>/dev/null)

        if [[ -z "$PROJECT_ROOT" ]]; then
          echo -e "''${BOLD}''${RED}Error: Not inside a Git repository.''${RESET}"
          exit 1
        fi

        nix build $PROJECT_ROOT#docsHtml --out-link $PROJECT_ROOT/result

        ${pkgs.live-server}/bin/live-server $PROJECT_ROOT/result/share/doc -o --hard
      '';

      cachixPush = pkgs.writeScriptBin "cachix-push" ''
        ${pkgs.cachix}/bin/cachix push dotfiles-web \
          ${self.packages.${pkgs.stdenv.hostPlatform.system}.docsHtml}
      '';
    });

    devShells = forAllSystems (pkgs: {
      default = pkgs.mkShell {
        packages = with self.packages.${pkgs.stdenv.hostPlatform.system}; [
          testDocs
          cachixPush
        ];
      };
    });

    nixosConfigurations = mkFlatConfigurations supportedSystems flakeAttrs (
      system: sysAttrs: {
        ${sysAttrs.systemSettings.host} = nixpkgs.lib.nixosSystem {
          specialArgs = sysAttrs.propagatedArgs;
          modules = sysAttrs.nixosModules;
        };
      }
    );

    homeConfigurations = mkFlatConfigurations supportedSystems flakeAttrs (
      system: sysAttrs: {
        ${sysAttrs.userInfo.user} = home-manager.lib.homeManagerConfiguration {
          pkgs = nixpkgs.legacyPackages.${system};
          modules = sysAttrs.homeManagerModules;
          extraSpecialArgs = sysAttrs.propagatedArgs;
        };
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

    # pretty = {
    #   url = "github:pretty-terminal/pretty";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    focus-mode = {
      url = "git+https://codeberg.org/Gurjaka/focus-mode";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    juna = {
      url = "git+https://codeberg.org/juna-lab/juna";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # juna = {
    #   url = "git+file:///home/gurami/Dev/juna";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    mpd-rpc = {
      url = "git+https://codeberg.org/Gurjaka/mpd-rpc";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
}
