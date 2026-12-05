;;; treesit-config.el --- Native Tree-sitter modes -*- lexical-binding: t; -*-

(when (and (fboundp 'treesit-available-p) (treesit-available-p))
  (setq treesit-font-lock-level 4)

  (dolist (mapping
           '((python-mode . python-ts-mode)
             (go-mode . go-ts-mode)
             (js-mode . js-ts-mode)
             (typescript-mode . typescript-ts-mode)
             (json-mode . json-ts-mode)
             (css-mode . css-ts-mode)
             (bash-mode . bash-ts-mode)
             (yaml-mode . yaml-ts-mode)
             (c-mode . c-ts-mode)
             (c++-mode . c++-ts-mode)))
    (add-to-list 'major-mode-remap-alist mapping)))

;; Grammar installation is intentionally external (Nix/system), not managed at runtime.
(provide 'treesit-config)
;;; treesit-config.el ends here
