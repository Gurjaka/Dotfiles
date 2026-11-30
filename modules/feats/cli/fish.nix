{
  flakePath,
  config,
  lib,
  ...
}: {
  programs.fish = {
    enable = true;

    loginShellInit = ''
      set -gx EDITOR nvim
    '';

    shellAliases = {
      "v" = "nvim";
      "cd" = "z";
      "ns" = "nix-shell --command fish -p";
      "nd" = "nix develop -c fish";
      "nix-init" = "nix flake init && nix flake update";
      "ls" = "eza --icons";
      "lt" = "eza --tree --icons --level=2";
      "ll" = "eza -lah --icons --git";
      "lsize" = "eza -lah --sort=size --icons";
      "lmod" = "eza -lah --sort=modified --icons";
      "untar" = "tar -xvf";
      "mktar" = "tar -cvf";
      "fetch" = "fastfetch";
      "os" = "nh os switch ${flakePath}";
      "os-history" = "nh clean all --dry";
      "nsearch" = "nix search nixpkgs";
      "nr" = "nix run nixpkgs#";
      "conf" = "cd ${flakePath}";
      "update" = "nix flake update --flake ${flakePath}";
      "garbage" = "nh clean all";
      "gbf" = "nix-store --gc --print-dead";
      "md" = "mkdir -p";
      "rm" = "rm -i --preserve-root";
      "cp" = "cp -i";
      "mv" = "mv -i";
      "gs" = "git status";
      "ga" = "git add";
      "gc" = "git commit -m";
      "gca" = "git commit --amend --no-edit";
      "gp" = "git push";
      "gl" = "git pull";
      "glast" = "git log -1 HEAD --stat";
      "gd" = "git diff";
      "gco" = "git checkout";
      "glg" = "git log --graph --oneline --decorate --all";
      "gundo" = "git reset HEAD --";
      "gclean" = "git branch --merged | grep -vE '^(\\*|  (master|main)$)' | xargs -n 1 git branch -d";
      "gss" = "git stash push -m";
      "gsp" = "git stash pop";
      "myip" = "curl ifconfig.me";
      "localip" = "ip route get 1 | awk '{print \$7;exit}'";
      "cls" = "clear && printf \"\\e[3J\"";
    };

    interactiveShellInit = ''
        set -g fish_greeting ""

        function ufda
          echo 'use flake' > .envrc
          echo '.envrc' >> .git/info/exclude
          direnv allow
        end

        function mkcd
          mkdir -p $argv[1] && cd $argv[1]
        end

        function please
          eval command sudo $history[1]
        end

        function showalias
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
        end

      ${lib.optionalString (config ? age && config.age.secrets ? tg-token-rebase && config.age.secrets ? tg-chat-rebase) ''
        function tg --description "Send a Telegram notification"
            set -l token (cat ${config.age.secrets.tg-token-rebase.path})
            set -l chat (cat ${config.age.secrets.tg-chat-rebase.path})

            if test (count $argv) -gt 0
                set msg (string join " " $argv)
            else
                set msg (cat)
            end

            curl -s -X POST "https://api.telegram.org/bot$token/sendMessage" \
                --data-urlencode "chat_id=$chat" \
                --data-urlencode "text=$msg" \
                -o /dev/null
        end
      ''}
    '';
  };
}
