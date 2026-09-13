{inputs, ...}: {
  flake.nixosModules.starship = {
    pkgs,
    lib,
    colorscheme,
    ...
  }: let
    junaAllThemes = import "${inputs.juna}/themes" {inherit pkgs;};
    junaTheme = junaAllThemes.${colorscheme};
  in {
    programs.starship = {
      enable = true;
      enableFishIntegration = true;
      enableZshIntegration = true;
      enableBashIntegration = true;
      settings = {
        format = lib.concatStrings [
          "[╭╴](fg:arrow)"
          "$username"
          "$os"
          "$git_branch"
          "$directory"
          "$fill"
          "$cmd_duration"
          "$time"
          "[(via$nix$nix_shell$python$c$zig$rust)](fg:text_color)"
          "\n"
          "[╰─](fg:arrow)$character"
        ];

        command_timeout = 1000;
        shell.disable = true;
        shlvl.disabled = true;
        add_newline = true;
        palette = "juna";

        palettes.juna = {
          arrow = "${junaTheme.colors.base08}";
          os = "${junaTheme.colors.base08}";
          directory = "${junaTheme.colors.base09}";
          time = "${junaTheme.colors.base15}";
          git = "${junaTheme.colors.base13}";
          python = "${junaTheme.colors.base07}";
          c = "${junaTheme.colors.base10}";
          zig = "${junaTheme.colors.base12}";
          rust = "${junaTheme.colors.base11}";
          nix = "${junaTheme.colors.base08}";
          duration = "${junaTheme.colors.base11}";
          text_color = "${junaTheme.colors.base06}";
          text_dark = "${junaTheme.colors.base01}";
        };

        username = {
          style_user = "bold os";
          style_root = "bold red";
          format = "[$user](fg:$style) ";
          disabled = false;
          show_always = true;
        };

        os = {
          format = "on [($symbol$name)]($style) ";
          style = "bold red";
          symbols = {
            Alpine = " ";
            Arch = " ";
            Debian = " ";
            EndeavourOS = " ";
            Fedora = " ";
            Linux = " ";
            Macos = " ";
            Manjaro = " ";
            Mint = " ";
            NixOS = " ";
            openSUSE = " ";
            Pop = " ";
            SUSE = " ";
            Ubuntu = " ";
            Windows = " ";
          };
          disabled = false;
        };

        character = {
          success_symbol = "[󰍟](fg:arrow)";
          error_symbol = "[󰍟](fg:red)";
        };

        directory = {
          format = "[$path](bold $style)[$read_only]($read_only_style) ";
          truncation_length = 10;
          style = "fg:directory";
          read_only_style = "fg:directory";
          before_repo_root_style = "fg:directory";
          truncation_symbol = "";
          truncate_to_repo = true;
          fish_style_pwd_dir_length = 1;
        };

        time = {
          disabled = false;
          format = "[󱑈 $time]($style) ";
          time_format = "%H:%M";
          style = "bold fg:time";
        };

        cmd_duration = {
          disabled = false;
          format = "took[ $duration]($style) ";
          style = "bold fg:duration";
          min_time = 500;
        };

        git_branch = {
          format = "via [$symbol$branch]($style) ";
          style = "bold fg:git";
        };

        git_status = {
          format = "[$all_status$ahead_behind]($style) ";
          style = "fg:git";
          stashed = ''[''${count}*](green)'';
          modified = ''[''${count}+](yellow)'';
          deleted = ''[''${count}-](red)'';
          conflicted = ''[''${count}~](red)'';
          ahead = ''⇡''${count}'';
          behind = ''⇣''${count}'';
          untracked = ''[''${count}?](blue)'';
          staged = ''[''${count}+](green)'';
          disabled = false;
        };

        fill.symbol = " ";

        status.disable = true;

        python = {
          disabled = false;
          format = "[ $symbol$version( \\($virtualenv\\))]($style)";
          version_format = "\${raw}";
          style = "fg:python";
        };

        c = {
          format = "[ $symbol$version]($style)";
          style = "fg:c";
          version_format = "\${raw}";
          disabled = false;
          detect_extensions = ["c" "h"];
        };

        zig = {
          format = "[ $symbol$version]($style)";
          style = "fg:zig";
          version_format = "\${raw}";
          disabled = false;
        };

        rust = {
          format = "[ $symbol$version]($style)";
          style = "fg:rust";
          version_format = "\${raw}";
          disabled = false;
        };

        nix_shell = {
          format = "[ $state]($style)";
          style = "fg:nix";
          disabled = false;
        };
      };
    };
  };
}
