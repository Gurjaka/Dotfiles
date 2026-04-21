{self, ...}: {
  perSystem = {
    pkgs,
    config,
    ...
  }: {
    packages.fuzzyTmux = pkgs.writeShellScriptBin "fuzzy-tmux" ''
      tmux=${pkgs.tmux}/bin/tmux
      base="${self.homePath}/dev"

      get_project_icon() {
        local dir="$1"
        local langs=""
        [ -f "$dir/build.zig" ] && langs="$langs zig"
        [ -f "$dir/Cargo.toml" ] && langs="$langs rust"
        [ -f "$dir/go.mod" ] && langs="$langs go"
        [ -f "$dir/package.json" ] && langs="$langs node"
        [ -f "$dir/pyproject.toml" ] || [ -f "$dir/setup.py" ] || [ -f "$dir/requirements.txt" ] && langs="$langs python"
        [ -f "$dir/Gemfile" ] && langs="$langs ruby"
        [ -f "$dir/pom.xml" ] || [ -f "$dir/build.gradle" ] && langs="$langs java"
        [ -f "$dir/mix.exs" ] && langs="$langs elixir"
        [ -f "$dir/composer.json" ] && langs="$langs php"
        [ -f "$dir/Makefile" ] || [ -f "$dir/CMakeLists.txt" ] && langs="$langs c"
        [ -f "$dir/flake.nix" ] && langs="$langs nix"

        langs="''${langs# }"
        case "$langs" in
          "zig"*)    echo "application-x-executable-script" ;;
          "rust"*)   echo "redhat-programming" ;; # Good fallback for compiled
          "go"*)     echo "application-x-executable-script" ;;
          "node"*)   echo "text-javascript" ;;
          "python"*) echo "text-x-python" ;;
          "ruby"*)   echo "text-x-ruby" ;;
          "java"*)   echo "text-x-java" ;;
          "c"*)      echo "redhat-programming" ;;
          "nix"*)    echo "text-x-nix" ;;
          *)
            if [ -d "$dir/.git" ]; then
                echo "folder-github"
            else
                echo "folder"
            fi
            ;;
        esac
      }
      if [ -n "$TERM" ] && [ -t 1 ]; then
        project=$(
          for d in "$base"/*/; do
            printf '%s\n' "$(basename "$d")"
          done | ${pkgs.fzf}/bin/fzf
        )
      else
        project=$(
          for d in "$base"/*/; do
            name="$(basename "$d")"
            icon="$(get_project_icon "$d")"
            printf '%s\0icon\x1f%s\n' "$name" "$icon"
          done | ${pkgs.fuzzel}/bin/fuzzel --dmenu --prompt "Select project: " --icon-theme=Numix
        )
      fi
      [ -z "$project" ] && exit 0
      tmux_attach="$tmux new-session -A -s $project -c $base/$project"
      if [ -n "$TMUX" ]; then
        $tmux has-session -t "$project" 2>/dev/null || \
            $tmux new-session -d -s "$project" -c "$base/$project"
        $tmux switch-client -t "$project"
      elif ! $tmux_attach; then
        exec ${config.home.sessionVariables.TERMINAL} -e $tmux_attach
      else
        echo "Couldn't open tmux session."
      fi
    '';
  };
}
