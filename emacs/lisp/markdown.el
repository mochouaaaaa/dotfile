;;; markdown.el --- Markdown editing and preview -*- lexical-binding: t; -*-

(use-package markdown-mode
  :ensure t
  :mode (("\\.md\\'" . markdown-mode)
         ("README\\.md\\'" . gfm-mode))
  :init
  (setq markdown-fontify-code-blocks-natively t
        markdown-enable-wiki-links t
        markdown-italic-underscore t))

(provide 'markdown)
;;; markdown.el ends here
