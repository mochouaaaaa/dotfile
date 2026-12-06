;;; init.el --- Main entry point -*- lexical-binding: t; -*-

(add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))

(require 'package)
(package-initialize)

(require 'core)
(require 'ui)
(require 'evil-config)
(require 'completion)
(require 'treesit-config)
(require 'lsp)
(require 'project-config)
(require 'git)
(require 'terminal)
(require 'markdown)
(require 'keymaps)

(provide 'init)
;;; init.el ends here

