;;; git.el --- Git integration -*- lexical-binding: t; -*-

(use-package magit
  :ensure t
  :commands (magit-status magit-blame))

(use-package diff-hl
  :ensure t
  :hook ((prog-mode . diff-hl-mode)
         (text-mode . diff-hl-mode)
         (dired-mode . diff-hl-dired-mode))
  :config
  (global-diff-hl-mode 1)
  (unless (display-graphic-p)
    (diff-hl-flydiff-mode 1)))

(provide 'git)
;;; git.el ends here
