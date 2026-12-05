;;; project-config.el --- Project navigation and file manager -*- lexical-binding: t; -*-

(require 'project)

(setq project-vc-extra-root-markers
      '("flake.nix" "go.work" "pyproject.toml" "package.json" "Cargo.toml"))

(use-package dirvish
  :ensure t
  :init
  (setq dirvish-attributes
        '(nerd-icons file-size file-time))
  :config
  (dirvish-override-dired-mode 1))

(provide 'project-config)
;;; project-config.el ends here
