{
  flake.homeModules.emacs = {
    programs.emacs = {
      enable = true;
      extraPackages = epkgs: [epkgs.nord-theme];
      extraConfig = ''
        (scroll-bar-mode -1)
        (tool-bar-mode -1)
        (tooltip-mode -1)
        (menu-bar-mode -1)

        (column-number-mode t)
        (line-number-mode t)
        (global-display-line-numbers-mode t)
        (setq display-line-numbers 'relative)

        (global-hl-line-mode 1)
        (global-font-lock-mode 1)

        (setq font-lock-maximum-decoration t)

        ;; Scroll one line at a time when point goes off screen
        (setq scroll-step 1)
        (setq scroll-conservatively 101)

        ;; Keep a margin of lines visible above/below the cursor when scrolling
        (setq scroll-margin 8)

        ;; Preserve the cursor's screen column while scrolling with Page Up/Down
        (setq scroll-preserve-screen-position t)

        (set-frame-font "FiraCode Nerd Font 13" nil t)
        (set-face-attribute 'bold nil :weight 'normal)
        (set-face-attribute 'italic nil :slant 'normal)

        (setq face-ignored-wrapper-attributes '(:weight :slant))

        (load-theme 'nord t)
      '';
    };
  };
}
