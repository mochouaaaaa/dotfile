;;; lsp.el --- Eglot and diagnostics -*- lexical-binding: t; -*-

(use-package eglot
  :ensure nil
  :hook ((python-mode . eglot-ensure)
         (python-ts-mode . eglot-ensure)
         (go-ts-mode . eglot-ensure)
         (nix-mode . eglot-ensure)
         (lua-mode . eglot-ensure)
         (lua-ts-mode . eglot-ensure)
         (typescript-ts-mode . eglot-ensure)
         (js-ts-mode . eglot-ensure)
         (rust-mode . eglot-ensure)
         (rust-ts-mode . eglot-ensure))
  :config
  (setq eglot-autoshutdown t
        eglot-sync-connect nil
        eglot-send-changes-idle-time 0.5
        eglot-extend-to-xref t)
  (add-to-list 'eglot-server-programs
               '((nix-mode) . ("nil")))
  (add-to-list 'eglot-server-programs
               '((lua-mode lua-ts-mode) . ("lua-language-server")))
  (add-to-list 'eglot-server-programs
               '((go-mode go-ts-mode) . ("gopls")))
  (add-to-list 'eglot-server-programs
               '((python-base-mode :language-id "python") . ("ty" "server")))
  (add-to-list 'eglot-server-programs
               '((typescript-ts-mode tsx-ts-mode js-ts-mode) . ("vtsls" "--stdio"))))

;; Flymake is Eglot's built-in diagnostics frontend.
(setq flymake-no-changes-timeout 0.5)

;; Format through the server on demand; avoid silently formatting every buffer
;; until the language-specific formatter setup is verified.
(with-eval-after-load 'eglot
  (define-key eglot-mode-map (kbd "C-c l r") #'eglot-rename)
  (define-key eglot-mode-map (kbd "C-c l a") #'eglot-code-actions)
  (define-key eglot-mode-map (kbd "C-c l f") #'eglot-format-buffer)
  (define-key eglot-mode-map (kbd "C-c l d") #'eldoc))

(provide 'lsp)
;;; lsp.el ends here
