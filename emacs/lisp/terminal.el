;;; terminal.el --- Terminal integration -*- lexical-binding: t; -*-

(use-package vterm
  :ensure t
  :commands (vterm)
  :init
  (setq vterm-shell (or (getenv "SHELL") "/bin/sh")
        vterm-max-scrollback 10000
        vterm-kill-buffer-on-exit nil))

(provide 'terminal)
;;; terminal.el ends here
