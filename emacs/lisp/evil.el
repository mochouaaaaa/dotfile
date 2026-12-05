;;; evil.el --- Vim-style editing -*- lexical-binding: t; -*-

(use-package evil
  :ensure t
  :init
  (setq evil-want-keybinding nil
        evil-want-C-u-scroll t
        evil-want-C-i-jump nil
        evil-undo-system 'undo-redo
        evil-want-integration t)
  :config
  (evil-mode 1)
  (define-key evil-insert-state-map (kbd "j k") #'evil-normal-state)
  (define-key evil-insert-state-map (kbd "C-g") #'evil-normal-state))

(use-package evil-collection
  :ensure t
  :after evil
  :config (evil-collection-init))

(use-package general
  :ensure t
  :after evil
  :config
  (general-create-definer mochou/leader
    :states '(normal visual motion)
    :keymaps 'override
    :prefix "SPC"
    :global-prefix "C-SPC")
  (mochou/leader
    "SPC" '(execute-extended-command :which-key "M-x")
    "."   '(find-file :which-key "Find file")
    "b"   '(:ignore t :which-key "Buffers")
    "bb"  '(consult-buffer :which-key "Switch buffer")
    "bd"  '(kill-current-buffer :which-key "Kill buffer")
    "f"   '(:ignore t :which-key "Files")
    "ff"  '(find-file :which-key "Find file")
    "fr"  '(recentf-open-files :which-key "Recent files")
    "s"   '(:ignore t :which-key "Search")
    "sg"  '(consult-ripgrep :which-key "Ripgrep")
    "p"   '(:ignore t :which-key "Project")
    "pf"  '(project-find-file :which-key "Find project file")
    "pp"  '(project-switch-project :which-key "Switch project")
    "g"   '(:ignore t :which-key "Git")
    "gs"  '(magit-status :which-key "Magit status")
    "t"   '(:ignore t :which-key "Terminal")
    "tt"  '(vterm :which-key "Vterm")))

;; Evil's black-hole register: delete without overwriting the unnamed register.
(evil-define-operator mochou/evil-delete-without-register (beg end type)
  "Delete text from BEG to END without yanking it."
  :motion evil-forward-char
  (interactive "<R>")
  (evil-delete beg end type ?_))

(with-eval-after-load 'evil
  (define-key evil-normal-state-map (kbd "d") #'mochou/evil-delete-without-register)
  (define-key evil-visual-state-map (kbd "d") #'mochou/evil-delete-without-register)
  (define-key evil-normal-state-map (kbd "s-h") #'windmove-left)
  (define-key evil-normal-state-map (kbd "s-j") #'windmove-down)
  (define-key evil-normal-state-map (kbd "s-k") #'windmove-up)
  (define-key evil-normal-state-map (kbd "s-l") #'windmove-right))

(provide 'evil)
;;; evil.el ends here
