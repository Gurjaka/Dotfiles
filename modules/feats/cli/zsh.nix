{
  flake = {
    nixosModules.zsh = {
      programs.zsh.enable = true;
    };
    homeModules.zsh = {
      pkgs,
      hostname,
      flakePath,
      homePath,
      ...
    }: {
      programs.zsh = {
        enable = true;
        autosuggestion.enable = true;
        enableCompletion = true;
        syntaxHighlighting.enable = true;
        history = {
          size = 10000;
          ignoreAllDups = true;
          path = "${homePath}/.zsh_history";
          ignorePatterns = [
            "rm *"
            "pkill *"
            "cp *"
          ];
        };
        plugins = [
          {
            name = "fzf-tab";
            src = pkgs.zsh-fzf-tab;
          }
        ];
        initContent = ''
          bindkey -e
          eval "$(starship init zsh)"
          eval "$(zoxide init zsh)"
        '';
        shellAliases = {
          v = "nvim";
          cd = "z";
          ns = "nix-shell --command zsh -p";
          ls = "eza --icons";
          fetch = "fastfetch";
          os = "nh os switch ${flakePath}";
          update = "nix flake update --flake ${flakePath}";
          garbage = "nh clean all";
          ufda = "echo 'use flake' | tee .envrc && direnv allow";
          za = "zathura";
          md = "mkdir";
          hs = "nh home switch ${flakePath} -c ${hostname}";
          rm = "rm -i --preserve-root";
          cp = "cp -i";
          mv = "mv -i";
          showalias = ''
            echo -e "\n\033[1;34m───────────[ Your Aliases ]───────────\033[0m\n"
            alias | grep -E "^[a-zA-Z_][a-zA-Z0-9_-]*=" | grep -v "^showalias=" | while IFS= read -r line; do
              name="''${line%%=*}"
              value="''${line#*=}"
              value="''${value#\'}"
              value="''${value%\'}"
              printf " \033[1;36m%-20s\033[0m → \033[0;37m%s\033[0m\n" "$name" "$value"
            done | sort
            echo -e "\n\033[1;34m──────────────────────────────────────\033[0m\n"
          '';
        };
      };
    };
  };
}
