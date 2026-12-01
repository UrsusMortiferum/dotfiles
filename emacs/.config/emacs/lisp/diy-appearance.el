;;; diy-appearance.el --- Theme configuration -*- lexical-binding: t; -*-
;;; Commentary:
;; Theme and additional appearance settings.

;;; Code:
;;; Theme ======================================================================
;; "Better" column indicator. Updated face is being inherited from `hl-line'
;; after each `load-theme'. To keep this behavior, advice must be installed
;; before `load-theme'.
(defun diy--style-fill-indicator (&rest _)
  "Style `fill-column-indicator' face with `hl-line' face.
Called via `advice-add' on `load-theme'."
  (set-face-attribute 'fill-column-indicator nil :inherit 'hl-line))
(advice-add #'load-theme :after #'diy--style-fill-indicator)

(use-package doom-themes
  :ensure (:wait t) ; Let Elpaca install theme before loading.
  :demand t
  :custom
  (doom-themes-enable-bold t)
  (doom-themes-enable-italic t)
  :config
  (load-theme 'doom-gruvbox t))

;; TODO: Review Dracula themes
;; Testing dracula-pro themes
;; So far van-helsing is still the best
(add-to-list 'custom-theme-load-path "~/Downloads/dracula-pro/themes/emacs")

;;; Highlights =================================================================
;; Highlight TODO/FIXME keywords
;; TODO: Work on consult support and quick fix list
(use-package hl-todo
  :hook (prog-mode . hl-todo-mode))

(provide 'diy-appearance)
;;; diy-appearance.el ends here
