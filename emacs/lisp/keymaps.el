;;; keymaps.el --- Global keybindings -*- lexical-binding: t; -*-

;; Super + H/J/K/L: move between windows.
(global-set-key (kbd "s-h") #'windmove-left)
(global-set-key (kbd "s-j") #'windmove-down)
(global-set-key (kbd "s-k") #'windmove-up)
(global-set-key (kbd "s-l") #'windmove-right)

;; Super + Shift + H/J/K/L: resize the selected window.
(global-set-key (kbd "s-H") #'shrink-window-horizontally)
(global-set-key (kbd "s-L") #'enlarge-window-horizontally)
(global-set-key (kbd "s-J") #'shrink-window)
(global-set-key (kbd "s-K") #'enlarge-window)

(global-set-key (kbd "s-s") #'save-buffer)
(global-set-key (kbd "s-w") #'kill-current-buffer)
(global-set-key (kbd "s-f") #'find-file)
(global-set-key (kbd "s-S-f") #'consult-ripgrep)
(global-set-key (kbd "s-b") #'consult-buffer)

(when (eq system-type 'darwin)
  (setq mac-command-modifier 'super
        mac-option-modifier 'meta))

(provide 'keymaps)
;;; keymaps.el ends here
