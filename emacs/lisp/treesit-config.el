;;; treesit-config.el --- Native Tree-sitter modes -*- lexical-binding: t; -*-

(when (and (fboundp 'treesit-available-p) (treesit-available-p))
  (setq treesit-font-lock-level 4)
  (dolist (mapping
           '((python-mode python-ts-mode python)
             (go-mode go-ts-mode go)
             (js-mode js-ts-mode javascript)
             (typescript-mode typescript-ts-mode typescript)
             (json-mode json-ts-mode json)
             (css-mode css-ts-mode css)
             (bash-mode bash-ts-mode bash)
             (yaml-mode yaml-ts-mode yaml)
             (c-mode c-ts-mode c)
             (c++-mode c++-ts-mode cpp)))
    (when (treesit-language-available-p (nth 2 mapping))
      (add-to-list 'major-mode-remap-alist
                   (cons (nth 0 mapping) (nth 1 mapping))))))

;; Grammars are installed externally (for example through Nix).
(provide 'treesit-config)
;;; treesit-config.el ends here
