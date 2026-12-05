# Emacs

A modular, Evil-based Emacs configuration matching the editing workflow and tool choices in `nvim/`.

## Design

- Vanilla Emacs + Evil; no Doom/Spacemacs distribution.
- Eglot for LSP. Language servers and formatters are installed by Nix.
- Native Tree-sitter modes; grammars are supplied externally by Nix/system configuration.
- Corfu/Cape + Vertico/Consult/Orderless for completion and search.
- Catppuccin, Doom Modeline, Magit, diff-hl, Vterm and Markdown support.

## Layout

```
emacs/
├── early-init.el
├── init.el
├── home-manager.nix
└── lisp/
    ├── core.el
    ├── ui.el
    ├── evil.el
    ├── completion.el
    ├── treesit-config.el
    ├── lsp.el
    ├── project-config.el
    ├── git.el
    ├── terminal.el
    ├── markdown.el
    └── keymaps.el
```

## Install

Link this directory to `~/.config/emacs`. The Home Manager module is an example to import and adapt to the nixpkgs revision and platform.

External tools expected on `PATH` (install with Nix):

- LSP: `nil`, `lua-language-server`, `gopls`, `ty`, `vtsls`, `rust-analyzer`
- Formatters: `nixfmt`, `stylua`, `gofumpt`, `ruff`, `prettier`
- Search: `ripgrep`, `fd`

The server command mappings in `lisp/lsp.el` are starting points; retain only servers available in your environment.

## Platform notes

- macOS GUI Emacs maps Command to `s-`; Linux uses `s-` for Super.
- Terminal key delivery depends on kitty/terminal key mappings. Some `C-S-hjkl` combinations may be intercepted, so resizing is mapped to Super+Shift+HJKL here.
- Native Tree-sitter requires Emacs 29+ and matching grammars. Emacs 30+ is recommended.
