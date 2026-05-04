{
  flake = {
    nixosModules.fish = {
      programs.fish.enable = true;
    };

    homeModules.fish = {
      hostname,
      flakePath,
      ...
    }: {
      programs.fish = {
        enable = true;
        interactiveShellInit = ''
          set -g fish_greeting ""
        '';
        loginShellInit = ''
          set -gx EDITOR nvim
        '';
        shellAliases = {
          "v" = "nvim";
          "cd" = "z";
          "ns" = "nix-shell --command fish -p";
          "ls" = "eza --icons";
          "fetch" = "fastfetch";
          "os" = "nh os switch ${flakePath}";
          "update" = "nix flake update --flake ${flakePath}";
          "garbage" = "nh clean all";
          "ufda" = "echo 'use flake' | tee .envrc && direnv allow";
          "za" = "zathura";
          "md" = "mkdir";
          "hs" = "nh home switch ${flakePath} -c ${hostname}";
        };

        functions = {
          showalias.body = ''
            echo -e "\n\033[1;34m───────────[ Your Aliases ]───────────\033[0m\n"

            alias | while read -l line
            set -l parts (string split -m 2 ' ' $line)
            if test (count $parts) -ge 3
            set -l name $parts[2]
            set -l value $parts[3]

            set value (string trim -c "'" $value)

            printf " \033[1;36m%-20s\033[0m → \033[0;37m%s\033[0m\n" $name $value
            end
            end | sort

            echo -e "\n\033[1;34m──────────────────────────────────────\033[0m\n"
          '';
        };
      };
    };
  };
}
