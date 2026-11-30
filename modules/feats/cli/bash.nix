{
  pkgs,
  flakePath,
  homePath,
  config,
  lib,
  ...
}: {
  programs.bash = {
    enable = true;

    shellAliases = {
      v = "nvim";
      cd = "z";
      ns = "nix-shell --command bash -p";
      ls = "eza --icons";
      fetch = "fastfetch";
      os = "nh os switch ${flakePath}";
      update = "nix flake update --flake ${flakePath}";
      garbage = "nh clean all";
      ufda = "echo 'use flake' | tee .envrc && direnv allow";
      md = "mkdir";
      rm = "rm -i --preserve-root";
      cp = "cp -i";
      mv = "mv -i";
      showalias = ''
        echo -e "\n\033[1;34m───────────[ Your Aliases ]───────────\033[0m\n"
        alias | grep -E "^alias " | grep -v "alias showalias=" | while read -r line; do
          name="''${line#alias }"
          name="''${name%%=*}"
          value="''${line#*=}"
          value="''${value#\'}"
          value="''${value%\'}"
          printf " \033[1;36m%-20s\033[0m → \033[0;37m%s\033[0m\n" "$name" "$value"
        done | sort
        echo -e "\n\033[1;34m──────────────────────────────────────\033[0m\n"
      '';
    };

    interactiveShellInit = ''
      # History configuration
      export HISTFILE="${homePath}/.bash_history"
      export HISTFILESIZE=10000
      export HISTSIZE=10000
      export HISTCONTROL="ignoredups"
      export HISTIGNORE="rm *:pkill *:cp *"

      # Interactive initializations (starship, zoxide, fzf)
      eval "$(${pkgs.starship}/bin/starship init bash)"
      eval "$(${pkgs.zoxide}/bin/zoxide init bash)"

      [ -f ${pkgs.fzf}/share/fzf/key-bindings.bash ] && source ${pkgs.fzf}/share/fzf/key-bindings.bash
      [ -f ${pkgs.fzf}/share/fzf/completion.bash ] && source ${pkgs.fzf}/share/fzf/completion.bash

      ${lib.optionalString (config ? age && config.age.secrets ? tg-token-rebase && config.age.secrets ? tg-chat-rebase) ''
        tg() {
            local token chat msg

            token=$(<${config.age.secrets.tg-token-rebase.path}) || return 1
            chat=$(<${config.age.secrets.tg-chat-rebase.path}) || return 1

            if [ $# -gt 0 ]; then
                msg="$*"
            else
                msg=$(cat)
            fi

            curl -s -X POST "https://api.telegram.org/bot$token/sendMessage" \
                --data-urlencode "chat_id=$chat" \
                --data-urlencode "text=$msg" \
                -o /dev/null
        }
      ''}
    '';
  };
}
