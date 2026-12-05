;;; init.el --- Main entry point -*- lexical-binding: t; -*-

(add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))

(require 'core)
(require 'ui)
(require 'evil)
(require 'completion)
(require 'treesit)
(require 'lsp)
(require 'project)
(require 'git)
(require 'terminal)
(require 'markdown)
(require 'keymaps)

(provide 'init)
;;; init.el ends here
