{self, ...}: {
  flake.homeModules.scripts = {
    pkgs,
    config,
    lib,
    junaDir,
    homePath,
    flakePath,
    junaAllThemes,
    hostname,
    ...
  }: let
    nixAudit = pkgs.writeShellScriptBin "nix-audit" ''
      exec ${pkgs.python3}/bin/python3 ${./nix-audit.py} "$@"
    '';

    cformat = pkgs.writeShellScriptBin "cformat" ''
      cat > .clang-format << 'EOF'
      ---
      BasedOnStyle: LLVM
      Language: Cpp

      # Indentation
      IndentWidth: 4
      TabWidth: 4
      UseTab: Never
      AccessModifierOffset: -4
      IndentCaseLabels: false
      IndentWrappedFunctionNames: false
      IndentGotoLabels: true
      IndentPPDirectives: None
      NamespaceIndentation: None

      # Pointer & reference alignment
      PointerAlignment: Right
      ReferenceAlignment: Pointer
      DerivePointerAlignment: false
      SpaceAroundPointerQualifiers: Default

      AllowShortFunctionsOnASingleLine: false
      AllowShortLambdasOnASingleLine: false
      AllowShortIfStatementsOnASingleLine: false
      AllowShortLoopsOnASingleLine: false
      AllowShortCaseLabelsOnASingleLine: false
      AllowShortBlocksOnASingleLine: false

      # Alignment
      AlignAfterOpenBracket: Align
      AlignOperands: Align
      AlignEscapedNewlines: Right
      AlignTrailingComments: Always
      AlignConsecutiveAssignments: false
      AlignConsecutiveDeclarations: false

      # Line breaking & wrapping
      BreakBeforeBinaryOperators: None
      BreakBeforeBraces: Allman
      BreakBeforeTernaryOperators: true
      BreakConstructorInitializers: BeforeColon
      AlwaysBreakTemplateDeclarations: MultiLine
      ColumnLimit: 100
      ContinuationIndentWidth: 4
      ConstructorInitializerIndentWidth: 4
      Cpp11BracedListStyle: true
      ReflowComments: true

      # Spaces
      SpaceAfterCStyleCast: false
      SpaceAfterLogicalNot: false
      SpaceAfterTemplateKeyword: true
      SpaceBeforeAssignmentOperators: true
      SpaceBeforeCpp11BracedList: false
      SpaceBeforeCtorInitializerColon: true
      SpaceBeforeInheritanceColon: true
      SpaceBeforeParens: ControlStatements
      SpaceBeforeRangeBasedForLoopColon: true
      SpacesInAngles: false
      SpacesInContainerLiterals: true
      SpacesInParentheses: false
      SpacesInSquareBrackets: false
      SpacesBeforeTrailingComments: 1

      # Includes
      IncludeBlocks: Preserve
      SortIncludes: CaseSensitive
      SortUsingDeclarations: LexicographicNumeric

      # Misc
      Standard: Latest
      InsertTrailingCommas: None
      MaxEmptyLinesToKeep: 1
      InsertNewlineAtEOF: true

      ...
      EOF
    '';

    flakeInit = pkgs.writeShellScriptBin "flake-init" ''
      cat > flake.nix << 'EOF'
      {
      	description = "Flake template by Gurjaka";

      	inputs = {
      		nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
      	};

      	outputs = {
      		self,
      		nixpkgs,
      	}: let
      		supportedSystems = ["x86_64-linux"];
      		forAllSystems = f: nixpkgs.lib.genAttrs supportedSystems (system: f nixpkgs.legacyPackages.''${system});

      		flake_attributes = forAllSystems (pkgs: rec {
      			common-system-deps = with pkgs; [
      				# list of dependencies that are system related
      			];

      			shell-env = {
      				# Environmental configuration e.g expose correct library paths
      			};

      			pkgs-wrapped = pkgs.lib.lists.flatten [
      				# Wrap packages into single list e.g system-deps, python-deps, etc...
      				common-system-deps
      			];
      		});
      	in {
      		formatter = forAllSystems (pkgs: pkgs.alejandra);

      		# If your flake is supposed to expose your project/package,
      		# uncomment following and replace [PKGNAME, PKG_DERIVATION] with correct name/path.

      		# packages = forAllSystems (pkgs: {
      		#   default = self.packages.''${pkgs.stdenv.hostPlatform.system}.PKGNAME;
      		#
      		#   PKGNAME = import ./nix/PKG-DERIVATION.nix {inherit pkgs self;};
      		# });

      		devShells = forAllSystems (pkgs: {
      			default = pkgs.mkShell {
      				env = flake_attributes.''${pkgs.stdenv.hostPlatform.system}.shell-env;
      				packages = flake_attributes.''${pkgs.stdenv.hostPlatform.system}.pkgs-wrapped;
      			};
      		});
      	};
      }
      EOF
    '';

    fuzzelNotes = pkgs.writeShellScriptBin "fuzzel-notes" ''
      DIR="${homePath}/documents/notes"
      mkdir -p "$DIR/daily" "$DIR/projects" "$DIR/reference" "$DIR/archive"

      term="''${TERMINAL:-foot}"
      command -v "$term" >/dev/null 2>&1 || term=$(command -v kitty || command -v alacritty || command -v wezterm || command -v xterm)

      TODAY_NOTE="$DIR/daily/$(date +%Y-%m-%d).md"

      entries=$(find "$DIR" -type f -name "*.md" -not -path "*/archive/*" -not -path "*/.*" -printf "📝 %P\n" | sort)

      options="📅 Open Today's Note ($(date +%Y-%m-%d))\n📄 Create New Note\n🗑️ Delete Note\n$entries"

      selection=$(echo -e "$options" | fuzzel --dmenu --prompt "📝 Notes: ")

      [ -z "$selection" ] && exit

      if [[ "$selection" == 📅* ]]; then
          [ -e "$TODAY_NOTE" ] || touch "$TODAY_NOTE"
          exec "$term" -e nvim "$TODAY_NOTE"
      fi

      if [[ "$selection" == "📄 Create New Note" ]]; then
          new_name=$(printf "\u200B" | fuzzel --dmenu --prompt "📄 Note path: ")
          [ -z "$new_name" ] && exit

          # Ensure .md extension is present
          [[ "$new_name" != *.md ]] && new_name="$new_name.md"

          file="$DIR/$new_name"
          mkdir -p "$(dirname "$file")"
          [ -e "$file" ] || touch "$file"
          exec "$term" -e nvim "$file"
      fi

      if [[ "$selection" == "🗑️ Delete Note" ]]; then
          delete_target=$(find "$DIR" -type f -name "*.md" -not -path "*/.*" -printf "📝 %P\n" | sort | fuzzel --dmenu --prompt "🗑️ Select note to delete: ")
          [ -z "$delete_target" ] && exit
          filename="''${delete_target#📝 }"
          rm -f "$DIR/$filename"
          exit
      fi

      filename="''${selection#📝 }"
      exec "$term" -e nvim "$DIR/$filename"
    '';

    fuzzyPower = pkgs.writeShellScriptBin "fuzzy-power" ''
      choice=$(printf "⏻ Shutdown:poweroff\n Reboot:reboot\n⏾ Suspend:suspend" \
        | ${pkgs.fuzzel}/bin/fuzzel --dmenu --lines 3 --width 20)

      cmd=$(printf "%s" "$choice" | cut -d: -f2)

      case "$cmd" in
        poweroff) systemctl poweroff ;;
        reboot)   systemctl reboot ;;
        suspend)  systemctl suspend ;;
      esac
    '';

    fuzzyTmux = pkgs.writeShellScriptBin "fuzzy-tmux" ''
      tmux=${pkgs.tmux}/bin/tmux
      base="${homePath}/dev"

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

    mpdNotify = pkgs.writeShellScriptBin "mpd-notify" ''
      set -euo pipefail

      TMP_DIR="$HOME/.cache/mpd-covers"
      mkdir -p "$TMP_DIR"
      SYNC_KEY="mpd-now-playing"

      playerctl --player=mpd metadata --follow \
        --format '{{xesam:artist}}|{{xesam:title}}|{{xesam:album}}|{{mpris:artUrl}}|{{mpris:length}}' |
      while IFS='|' read -r artist title album art length_ns; do
          [[ ''${art:-} == file://* ]] && art="''${art#file://}"
          src_icon="''${art:-/usr/share/icons/hicolor/128x128/apps/mpd.png}"

          dest_icon="$TMP_DIR/$(basename "''${src_icon%.*}")-circle.png"

          # If cover exists, create a circular mask
          if [ -f "$src_icon" ]; then
              ${pkgs.imagemagick}/bin/convert "$src_icon" \
                  -resize 128x128^ \
                  -gravity center \
                  -extent 128x128 \
                  \( -size 128x128 xc:none -fill white -draw "circle 64,64 64,1" \) \
                  -compose copyopacity -composite \
                  "$dest_icon" 2>/dev/null || dest_icon="$src_icon"
          else
              dest_icon="$src_icon"
          fi

          # Compute times and progress bar
          len_s=$(( (''${length_ns:-0}) / 1000000 / 1000 ))
          pos_s=$(playerctl --player=mpd position 2>/dev/null || echo 0)
          pos_s=''${pos_s%.*}

          width=16
          filled=$(( len_s > 0 ? pos_s * width / len_s : 0 ))
          [ "$filled" -gt "$width" ] && filled=$width
          bar="$(printf '%0.s█' $(seq 1 $filled))$(printf '%0.s─' $(seq $((filled+1)) $width))"

          fmt_time() { printf "%02d:%02d" $(( $1 / 60 )) $(( $1 % 60 )); }

          summary=" ''${title:-Unknown Title} — ''${artist:-Unknown Artist}"
          body=" ''${album:-Unknown Album}\n ''${bar}  $(fmt_time "$pos_s") / $(fmt_time "$len_s")"

          notify-send -a "MPD" -i "$dest_icon" \
            --hint="string:x-canonical-private-synchronous:''${SYNC_KEY}" \
            --urgency=low --expire-time=6000 \
            "$summary" "$body"
          sleep 0.3
      done
    '';

    nixflow = pkgs.writeShellScriptBin "nixflow" ''
      export WORKFLOW=.github/workflows
      mkdir -p $WORKFLOW
      cat > $WORKFLOW/flake-check.yml << 'EOF'
      name: Nix Flake Check
      on:
        push:
          branches:
            - main
        pull_request:
      jobs:
        flake-check:
          runs-on: ubuntu-latest
          steps:
            - name: Checkout repository
              uses: actions/checkout@v4
            - name: Install Nix
              uses: cachix/install-nix-action@v27
            - name: Run nix flake check
              run: nix flake check --print-build-logs
            - name: Check Nix formatting
              run: |
                nix fmt
                if git diff --exit-code -- '*.nix'; then
                  echo "All Nix files are formatted correctly"
                else
                  echo "Nix files need formatting. Run 'nix fmt' locally."
                  exit 1
                fi
      EOF
    '';

    toggleTheme = let
      themeList = builtins.attrNames junaAllThemes;
      themeListStr = lib.concatStringsSep "\n" themeList;
      themeCount = builtins.length themeList;
      currentTheme = self.colorscheme;
      message = junaAllThemes."${currentTheme}".message or "Theme changed";
    in
      pkgs.writeShellScriptBin "toggle-theme" ''
        set -e
        FLAKE="${flakePath}/flake.nix"

        available_themes="${themeListStr}"
        current="${currentTheme}"

        themed_list=""
        while IFS= read -r theme; do
          [ -z "$theme" ] && continue
          case "$theme" in
            "nord") icon="❄️" ;;
            "everforest") icon="🌲" ;;
            "kanagawa") icon="🌸" ;;
            "gruvbox") icon="🔥" ;;
            "catppuccin") icon="🐱" ;;
            "rose-pine") icon="🌷" ;;
            "tokyonight") icon="🌃" ;;
            "solarized") icon="🌊" ;;
            *) icon="🎨" ;;
          esac

          if [ "$theme" = "$current" ]; then
            themed_list="$themed_list$icon $theme (current)\n"
          else
            themed_list="$themed_list$icon $theme\n"
          fi
        done <<< "$available_themes"

        selected_with_icon=$(echo -e "$themed_list" | ${pkgs.fuzzel}/bin/fuzzel --dmenu --prompt "Select theme: " --lines ${toString themeCount} --width 25)

        selected=$(echo "$selected_with_icon" | sed 's/ (current)$//' | awk '{print $2}')

        [ -z "$selected" ] && exit 0
        [ "$selected" = "$current" ] && exit 0

        sed -i "s/colorscheme = \"$current\"/colorscheme = \"$selected\"/" "$FLAKE"

        echo "Applying configuration for $selected..."
        home-manager switch --flake ${flakePath}#${hostname}

        swaync-client -rs || true

        qtile cmd-obj -o root -f reload_config || true
        wallrandom || true

        notify-send \
          "$selected Theme" \
          "${message}" \
          --urgency=normal \
          --expire-time=5000
      '';

    wallrandom = pkgs.writeShellScriptBin "wallrandom" ''
      set -e

      FLAKE="${flakePath}/flake.nix"

      BASE="${homePath}/${junaDir}/wallpapers"
      CANDIDATE="$BASE/${self.colorscheme}"

      if [ -d "$CANDIDATE" ]; then
        DIR="$CANDIDATE"
      else
        DIR=$BASE
      fi

      shopt -s nullglob
      PICS=("$DIR"/*.{jpg,jpeg,png,webp})

      if [ ''${#PICS[@]} -eq 0 ]; then
        echo "No wallpapers found in $DIR"
        exit 1
      fi

      RANDOMPICS=''${PICS[RANDOM % ''${#PICS[@]}]}

      ${pkgs.awww}/bin/awww query || ${pkgs.awww}/bin/awww-daemon

      ${pkgs.awww}/bin/awww img "$RANDOMPICS" \
        --transition-fps 165 \
        --transition-type grow \
        --transition-pos 0.2,0.2 \
        --transition-duration 1
    '';
  in {
    home.packages = [
      nixAudit
      cformat
      flakeInit
      fuzzelNotes
      fuzzyPower
      fuzzyTmux
      mpdNotify
      nixflow
      toggleTheme
      wallrandom
    ];
  };
}
