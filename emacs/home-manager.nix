{ pkgs, ... }:

{
  programs.emacs = {
    enable = true;
    # Use the platform-appropriate package in the calling system.
    package = pkgs.emacs;
    extraPackages = epkgs: with epkgs; [
      catppuccin-theme
      doom-modeline
      which-key
      nerd-icons
      nerd-icons-completion
      evil
      evil-collection
      general
      vertico
      orderless
      marginalia
      consult
      embark
      corfu
      cape
      yasnippet
      yasnippet-snippets
      dirvish
      magit
      diff-hl
      vterm
      markdown-mode
    ];
  };

  home.packages = with pkgs; [
    # Language servers
    nil
    lua-language-server
    gopls
    ty
    vtsls
    rust-analyzer

    # Formatters / utilities
    nixfmt
    stylua
    gofumpt
    ruff
    nodePackages.prettier
    ripgrep
    fd
  ];

  # Link the repository's Emacs config to ~/.config/emacs.
  xdg.configFile."emacs".source = ./emacs;
}
