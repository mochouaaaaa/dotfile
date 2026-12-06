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
  :config (nerd-icons-completion-mode 1))

;; Set the editor text size and blend line numbers into the active theme.
(set-face-attribute 'default nil :height 180)
(defun mochou/sync-line-number-faces (&rest _)
  (let ((foreground (face-attribute 'default :foreground nil t))
        (background (face-attribute 'default :background nil t)))
    (set-face-attribute 'line-number nil
                        :foreground foreground
                        :background background)
    (set-face-attribute 'line-number-current-line nil
                        :foreground foreground
                        :background background)))

(mochou/sync-line-number-faces)
(advice-add 'load-theme :after #'mochou/sync-line-number-faces)

;; Keep modeline and floating UI visually unobtrusive.
(set-face-attribute 'mode-line nil :box nil)
(set-face-attribute 'mode-line-inactive nil :box nil)

(provide 'ui)
;;; ui.el ends here
