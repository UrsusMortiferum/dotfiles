;;; diy-terminal.el --- Terminal setup -*- lexical-binding: t; -*-
;;; Commentary:
;; Setup Ghostel

;;; Code:
;; TODO: clean-up this file
(declare-function ghostel-send-key "ghostel")

(use-package ghostel
  :ensure t
  :hook (elpaca-after-init . ghostel-status-indicator-mode)
  :bind (:map ghostel-semi-char-mode-map
              ("C-k" . diy/ghostel-send-C-k-and-kill))
  :config
  (defun diy/ghostel-send-C-k-and-kill ()
    "Send `C-k' to ghostel. Replicates behavior of Emacs `C-k'.
Kill to end of line and put content in kill-ring"
    (interactive)
    (kill-ring-save (point) (line-end-position))
    (ghostel-send-key "k" "ctrl")))

(use-package ghostel-project
  :ensure nil
  ;; TODO: change those binds to something else;
  :bind (:map project-prefix-map
              ("m" . ghostel-project)
              ("M" . ghostel-project-list-buffers))
  :config
  (add-to-list 'project-switch-commands '(ghostel-project "Ghostel") t)
  (add-to-list 'project-switch-commands '(ghostel-project-list-buffers "Ghostel buffers") t)
  ;; Have `project-kill-buffers' (C-x p k) kill the project's terminals too
  (add-to-list 'project-kill-buffer-conditions '(derived-mode . ghostel-mode)))

(use-package ghostel-eshell
  :ensure nil
  :hook (eshell-load . ghostel-eshell-visual-command-mode))

(use-package ghostel-compile
  :ensure nil
  :hook (elpaca-after-init . ghostel-compile-global-mode))

(use-package ghostel-shell-command
  :ensure nil
  :hook (elpaca-after-init . ghostel-shell-command-global-mode))

(use-package ghostel-comint
  :ensure nil
  :hook (elpaca-after-init . ghostel-comint-global-mode))

(provide 'diy-terminal)
;;; diy-terminal.el ends here
