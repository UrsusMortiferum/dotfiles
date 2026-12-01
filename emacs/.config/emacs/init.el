;;; init.el --- Entry point for my configuration -*- lexical-binding: t; -*-
;;; Commentary:
;; Bootstrap Elpaca, then load the rest of configuration files from `lisp/'.

;;; Code:

;;; Bootstrap ==================================================================

;; Add lisp/ to load path
(add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))

(require 'diy-elpaca)

(use-package no-littering
  :ensure (:wait t) ; Let Elpaca install theme before loading.
  :demand t)

(require 'diy-trust)

;; Move customization variables to a separate file and load it. Relies on
;; `no-littering' package to move file to /etc/
(setq custom-file (no-littering-expand-etc-file-name "custom.el"))
(when (file-exists-p custom-file)
  (load custom-file nil :nomessage))

;;; Load extended core =========================================================
(require 'diy-core)
(require 'diy-gcmh)
(require 'diy-treesit)
(require 'diy-eglot)
(require 'diy-formatting)
(require 'diy-completion)
(require 'diy-flycheck)

;;; Load languages tooling =====================================================
(require 'diy-python)
(require 'diy-nix)
(require 'diy-markdown)
(require 'diy-just)

;;; Load misc ==================================================================
(require 'diy-appearance)
(require 'diy-spelling)
(require 'diy-terminal)
(require 'diy-vc)

;;; Review everything below ====================================================
;; TODO: See header

;; ;; Undo tree
;; (use-package undo-tree
;;   :config
;;   (global-undo-tree-mode)
;;   (setq undo-tree-history-directory-alist '(("." . "~/.local/emacs/undo/")))
;;   (unless (file-exists-p "~/.local/emacs/undo/")
;;     (make-directory "~/.local/emacs/undo/" t)))

;; ;; Org Mode
;; (use-package org-modern
;;   :mode ("\\.org\\'" . org-mode)
;;   :custom
;;   (setq org-auto-align-tags nil ;; Disable auto-align for tags -> less visual shuffling
;; 	org-tags-column 0
;; 	org-catch-invisible-edits 'show-and-error
;; 	org-special-ctrl-a/e t
;; 	org-insert-heading-respect-content t

;; 	;; Org styling, hide markup etc.
;; 	org-hide-emphasis-markers t
;; 	org-pretty-entities t
;; 	org-agenda-tags-column 0
;; 	org-ellipsis "...")
;;   (org-modern-start 'replace)
;;   :config
;;   (set-face-attribute 'org-ellipsis nil :inherit 'default :box nil)
;;   :init
;;   (global-org-modern-mode))

;;;; Keep those settings

;;; Environment stuff ==========================================================
;; TODO: Consider moving to diy-env.el or diy-misc.el.
;; Probably separate file, as this should be loaded last.
(use-package envrc
  :hook (elpaca-after-init . envrc-global-mode))

;;; Outline ====================================================================

;; (defun diy-elisp-outline-setup ()
;;   "Enable outline and collapse to top-level headings."
;;   (outline-minor-mode)
;;   (outline-hide-sublevels 1))

;; (use-package outline
;;   :ensure nil
;;   :hook (emacs-lisp-mode . diy-elisp-outline-setup)
;;   :config
;;   (setq outline-minor-mode-cycle t))

;; (defun emacs-solo/outline-init-file ()
;;   (when (and (buffer-file-name)
;;              (string-match-p "init\\.el\\'" (buffer-file-name)))
;;     (outline-minor-mode 1)
;;     (declare-function outline-hide-sublevels "")
;;     (outline-hide-sublevels 1)))
;; (when emacs-solo-enable-outline-init
;;   (declare-function emacs-solo/outline-init-file "")
;;   (add-hook 'emacs-lisp-mode-hook #'emacs-solo/outline-init-file))

;;; Other helpers ==============================================================

(defun diy/create-section ()
  "Insert a section header on the current line. On an empty line, prompt
for the title. Otherwise reuse the text of the current line (assumption
is that given line is commented).

The header is a `;;; TITLE' line padded with `=' to width 80, replacing
 the current line."
  (interactive)
  (let* ((empty-p (save-excursion
                    (beginning-of-line)
                    (skip-chars-forward " \t")
                    (eolp)))
         (title (if empty-p
                    (read-string "Section header: ")
                  (string-trim (thing-at-point 'line t) "[ \t;]*" "[ \t;=]*\n?")))
         (need (- fill-column 4 (length title) 1)))
    (delete-region (line-beginning-position) (line-end-position))
    (insert ";;; " title " " (make-string (max 0 need) ?=))))

;; Will replace it potentially with something consult based down the line. Funny
;; gimmick to consider would be to tweak it to apply the font and update the
;; early-init.el accordingly - perhaps as a separate function. Consider
;; `menu-set-font' as an inspiration.
(defun diy/pick-font ()
  "Pick a font name and copy it to the kill ring."
  (interactive)
  (let* ((fonts (sort (delete-dups (font-family-list)) #'string<))
	     (choice (completing-read
		          (format "Copy font (%d candidates): " (length fonts))
		          fonts)))
    (when choice
      (kill-new choice)
      (message "Copied: %s" choice))))

;;; Check this =================================================================

;; ;; Allow upgrading built-in packages
;; (setq package-install-upgrade-built-in t)

;; ;; UI
;; (setq tab-bar-show 1)

;; (setq history-length 25) ;; Set history to 25 positions
;; (save-place-mode 1) ;;

;; (setq make-backup-files nil) ;; Don't store backup
;; (setq auto-save-default nil) ;; Disable auto-save

;; ;; Experimenting with icons
;; (use-package nerd-icons)

;; (use-package nerd-icons-dired
;;   :after (nerd-icons dired)
;;   :config
;;   (add-hook 'dired-mode-hook #'nerd-icons-dired-mode))

;; Local Variables:
;; no-byte-compile: t
;; no-native-compile: t
;; no-update-autoloads: t
;; End:

;;; init.el ends here
