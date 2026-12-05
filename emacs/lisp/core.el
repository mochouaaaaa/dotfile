;;; core.el --- Core defaults -*- lexical-binding: t; -*-

(setq-default
 indent-tabs-mode nil
 tab-width 2
 fill-column 100
 display-line-numbers-type 'relative
 truncate-lines t)

(global-display-line-numbers-mode 1)
(global-hl-line-mode 1)
(show-paren-mode 1)
(electric-pair-mode 1)
(delete-selection-mode 1)
(global-auto-revert-mode 1)
(recentf-mode 1)
(savehist-mode 1)
(save-place-mode 1)

(setq
 make-backup-files nil
 auto-save-default nil
 create-lockfiles nil
 ring-bell-function #'ignore
 use-short-answers t
 confirm-kill-emacs #'y-or-n-p
 completion-ignore-case t
 read-buffer-completion-ignore-case t
 read-file-name-completion-ignore-case t
 require-final-newline t
 sentence-end-double-space nil)

(set-language-environment "UTF-8")
(prefer-coding-system 'utf-8-unix)

(setq-default
 cursor-type 'bar
 indicate-empty-lines t
 indicate-buffer-boundaries 'left)

(provide 'core)
;;; core.el ends here
