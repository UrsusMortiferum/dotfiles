;;; diy-core.el --- Core settings, hacks, so on -*- lexical-binding: t; -*-
;;; Commentary:
;; Setup of base settings with built-ins.

;;; Code:
(use-package emacs
  :ensure nil
  :demand t
  :custom
  ;; Behavior
  (ring-bell-function 'ignore)
  (use-short-answers t)
  (use-dialog-box nil)
  (confirm-kill-emacs 'y-or-n-p)

  ;; Editing
  (indent-tabs-mode nil)
  (tab-width 4)
  (fill-column 80)
  (display-fill-column-indicator-character ?\s)

  ;; Scrolling
  (scroll-margin 2)
  (scroll-conservatively 101)
  (scroll-preserve-screen-position t)
  (auto-window-vscroll nil)

  ;; Display
  ;; TODO: Look into show-paren-mode
  (show-paren-delay 0)

  ;; Performance
  (read-process-output-max (* 4 1024 1024)) ; 4mb
  (process-adaptive-read-buffering nil)

  ;; Minibuffer
  (enable-recursive-minibuffers t)
  (minibuffer-depth-indicate-mode t)
  (conext-menu-mode t)
  (minibuffer-prompt-properties
   '(read-only t cursor-intangible t face minibuffer-prompt))

  ;; Misc - can be grouped later
  (global-auto-revert-non-file-buffers t)
  (bookmark-save-flag 1)
  (display-line-numbers-type 'relative)
  (kill-do-not-save-duplicates t)
  (save-interprogram-paste-before-kill t)
  (read-extended-command-predicate #'command-completion-default-include-p)
  (text-mode-ispell-word-completion nil)

  :config
  (delete-selection-mode 1)
  (electric-pair-mode 1)
  (global-auto-revert-mode 1)
  (global-display-line-numbers-mode 1)
  (blink-cursor-mode 0)
  (global-hl-line-mode 1)
  (kill-ring-deindent-mode 1)
  (repeat-mode 1)
  (global-display-fill-column-indicator-mode 1))

(use-package ws-butler
  :hook ((prog-mode . ws-butler-mode)
         (text-mode . ws-butler-mode)
         (conf-mode . ws-butler-mode)))

(use-package rainbow-delimiters
  :hook ((prog-mode . rainbow-delimiters-mode)
         (conf-mode . rainbow-delimiters-mode)))

;; Persist history over Emacs restarts.
(use-package savehist
  :ensure nil
  :init
  (savehist-mode 1))

(provide 'diy-core)
;;; diy-core.el ends here
