;;; ui.el --- Appearance -*- lexical-binding: t; -*-

(use-package catppuccin-theme
  :ensure t
  :config
  (setq catppuccin-flavor (if (eq (frame-parameter nil 'background-mode) 'light)
                              'latte
                            'mocha))
  (load-theme 'catppuccin t))

(use-package doom-modeline
  :ensure t
  :init
  (setq doom-modeline-height 28
        doom-modeline-buffer-file-name-style 'truncate-upto-project
        doom-modeline-icon t)
  :hook (after-init . doom-modeline-mode))

(use-package which-key
  :ensure t
  :init
  (setq which-key-idle-delay 0.5)
  :config
  (which-key-mode 1))

(use-package nerd-icons
  :ensure t)

(use-package nerd-icons-completion
  :ensure t
  :hook (marginalia-mode . nerd-icons-completion-marginalia-setup)
  :init (nerd-icons-completion-mode 1))

;; Keep modeline and floating UI visually unobtrusive.
(set-face-attribute 'mode-line nil :box nil)
(set-face-attribute 'mode-line-inactive nil :box nil)

(provide 'ui)
;;; ui.el ends here
