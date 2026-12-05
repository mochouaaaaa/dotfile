# Emacs

This directory contains a modular Emacs configuration intended to mirror the workflow and tools used by the `nvim/` configuration.

## Design

- Vanilla Emacs + Evil (rather than Doom/Spacemacs), keeping the configuration explicit and easy to manage with Nix.
- Eglot for LSP; language servers and formatters are installed by Nix, not Mason or an Emacs package manager.
- Native Tree-sitter modes where supported. Grammars are external runtime dependencies and should be supplied by the system/Nix.
- Corfu/Cape + Vertico/Consult/Orderless for completion and minibuffer search.
- Catppuccin, transparent-friendly UI, Magit, diff-hl, Vterm and Markdown support.

## Layout

```
emacs/
├── early-init.el
├── init.el
├── lisp/
│   ├── core.el
│   ├── ui.el
│   ├── evil.el
│   ├── completion.el
│   ├── treesit.el
│   ├── lsp.el
│   ├── project.el
│   ├── git.el
│   ├── terminal.el
│   ├── markdown.el
│   └── keymaps.el
└── home-manager.nix
```

## Install

Set `user-emacs-directory` to this directory (or link it to `~/.config/emacs`). The Home Manager example is a starting point; import it from the relevant Home Manager module and adjust package attributes for the nixpkgs revision in use.

External tools expected on `PATH` (install with Nix):

- LSP: `nil`, `lua-language-server`, `gopls`, `ty` (or `pyright`), `vtsls`, `rust-analyzer`
- Formatters: `nixfmt`, `stylua`, `gofumpt`, `ruff`, `prettier`
- Search/navigation: `ripgrep`, `fd`
- Optional: `tree-sitter` grammars, `lazygit`

The language-server commands in `lisp/lsp.el` are examples. Keep only servers that are installed and available in your environment.

## Platform notes

- On macOS GUI Emacs, `s-` is mapped to Command by `mac-command-modifier`.
- On Linux, `s-` refers to the Super/Windows key. Terminal Emacs key delivery depends on the terminal emulator's key protocol and mappings.
- `C-S-hjkl` resize bindings are intended primarily for GUI Emacs; terminal emulators may intercept some combinations.
- Native Tree-sitter support requires Emacs 29+ and matching grammars. Emacs 30+ is recommended.
