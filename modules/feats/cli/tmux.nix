{self, ...}: {
  flake = let
    cfg = ''
      unbind C-b
      set -g prefix \#
      bind -N "Send the prefix key through to the application" \
        \# send-prefix

      # QoL
      setw -g mode-keys vi
      set -g escape-time 0
      set -g mouse on
      set -g repeat-time 1000
      set -g history-limit 10000

      # Splits
      bind | split-window -h
      bind - split-window -v

      # Use Prefix + hjkl for pane navigation
      bind h select-pane -L
      bind j select-pane -D
      bind k select-pane -U
      bind l select-pane -R

      # Resize panes using Ctrl + hjkl
      bind -n C-h resize-pane -L 5
      bind -n C-l resize-pane -R 5
      bind -n C-j resize-pane -D 5
      bind -n C-k resize-pane -U 5

      bind -r m resize-pane -Z

      # Custom keybinds
      bind-key "#" send-prefix

      bind-key -T prefix f display-popup \
      -d "#{pane_current_path}" \
      -w 80% \
      -h 80% \

      bind-key -T prefix o display-popup -E "tms"

      bind-key -T prefix n display-popup -E 'bash -i -c "read -p \"Session name: \" name; tmux new-session -d -s \$name && tmux switch-client -t \$name"'

      bind-key -T prefix g display-popup \
      -d "#{pane_current_path}" \
      -w 80% \
      -h 80% \
      -E "lazygit"

      bind-key -T prefix s display-popup -E "sh -c 'tmux list-sessions | sed -E \"s/:.*$//\" | grep -v \"^$(tmux display-message -p \"#S\")\$\" | fzf --reverse | xargs tmux switch-client -t'"

      # Status Bar Configuration
      set -g status-position top
      set -g status-style bg=default,fg=colour8
      set -g status-left ""
      set -g status-right "#[fg=colour6] #{b:pane_current_path} #[fg=colour7]│#[fg=colour5] #S "
      set -g status-left-length 0
      set -g status-right-length 100

      # Inactive windows: dim, no decoration
      set -g window-status-format "#[fg=colour6] #I #[fg=colour7]#W "
      set -g window-status-current-format "#[fg=colour4] #I #[fg=colour15,bold]#W "
      set -g window-status-separator ""

      # Pane borders: match editor split lines
      set -g pane-border-style fg=colour4
      set -g pane-active-border-style fg=colour8
      set -g pane-border-lines simple

      set -g default-terminal "''${TERM}"
      set -g terminal-overrides ",*:RGB"
    '';
  in {
    nixosModules.tmux = {
      programs.tmux = {
        enable = true;
        terminal = "tmux-256color";
        keyMode = "vi";
        extraConfig = cfg;
      };
    };
    homeModules.tmux = {
      pkgs,
      shell,
      ...
    }: {
      programs.tmux = {
        enable = true;
        shell = "${pkgs.${shell}}/bin/${shell}";
        terminal = "tmux-256color";
        keyMode = "vi";
        extraConfig = cfg;
      };
    };
  };
}
