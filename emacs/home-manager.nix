{ pkgs, ... }:

{
  programs.emacs = {
    enable = true;
    # Select a platform-appropriate build in the importing system if needed.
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

  # This module lives inside emacs/; link this directory to ~/.config/emacs.
  xdg.configFile."emacs".source = ./.;
}
