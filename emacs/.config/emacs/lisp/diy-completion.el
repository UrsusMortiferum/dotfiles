;;; diy-completion.el --- Completion stack -*- lexical-binding: t; -*-
;;; Commentary:
;; TODO: Fill it later.
;;; Code:

;;; Minibuffer =================================================================
;; Vertico
(declare-function vertico-mode "vertico")

(use-package vertico
  :init
  (vertico-mode 1)
  :custom
  (vertico-cycle t))

;; Orderless
(use-package orderless
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles partial-completion))))
  (completion-category-defaults nil)
  (completion-pcm-leading-wildcard t))

;; Marginalia
(declare-function marginalia-mode "marginalia")

(use-package marginalia
  :init
  (marginalia-mode 1)
  :bind (:map minibuffer-local-map
              ("M-A" . marginalia-cycle)))

;; Consult
(use-package consult
  :bind(;; C-x bindings in `ctl-x-map'
        ("C-x M-:" . consult-complex-command)      ; orig. repeat-complex-command
        ("C-x b" . consult-buffer)                 ; orig. switch-to-buffer
        ("C-x 4 b" . consult-buffer-other-window)  ; orig. switch-to-buffer-other-window
        ("C-x t b" . consult-buffer-other-tab)     ; orig. switch-to-buffer-other-tab
        ("C-x r b" . consult-bookmark)             ; orig. bookmark-jump
        ("C-x p b" . consult-project-buffer)       ; orig. project-switch-to-buffer
        ;; More custom bindings
        ("M-y" . consult-yank-pop)                 ; orig. yank-pop
        ;; M-g bindings in `goto-map'
        ("M-g g" . consult-goto-line)              ; orig. goto-line
        ("M-g M-g" . consult-goto-line)            ; orig. goto-line
        ("M-g f" . consult-flycheck)               ; TODO: won't work, requires integration with flycheck
        ;; Minibuffer history
        :map minibuffer-local-map
        ("M-s" . consult-history)
        ("M-r" . consult-history)))

;;; In-buffer ==================================================================
;; Corfu
(declare-function global-corfu-mode "corfu")
(declare-function corfu-popupinfo-mode "corfu")
(declare-function corfu-history-mode "corfu")
(defvar savehist-additional-variables)
(defvar corfu-popupinfo-map)

(use-package corfu
  :bind (:map corfu-map
              ("C-y" . corfu-insert)
              ("RET" . nil)
              :map corfu-popupinfo-map
              ("M-p" . corfu-popupinfo-scroll-down)
              ("M-n" . corfu-popupinfo-scroll-up))
  :init
  (global-corfu-mode 1)
  (corfu-popupinfo-mode 1)
  :custom
  (corfu-auto t)
  (corfu-auto-delay 0.1)
  (corfu-auto-prefix 2)
  (corfu-cycle t)
  (corfu-preselect 'prompt)
  (corfu-preview-current nil)
  ;; corfu-popupinfo
  (corfu-popupinfo-max-height 25)
  (corfu-popupinfo-delay '(0.5 . 0.5))
  ;; (corfu-info t) ; TODO: Could be useful.
  :config
  (add-to-list 'savehist-additional-variables 'corfu-history)
  (corfu-history-mode 1))

;; kind-icon
(declare-function kind-icon-margin-formatter "kind-icon")

(use-package kind-icon
  :after corfu
  :demand t
  :custom
  (kind-icon-use-icons t)
  (kind-icon-blend-background nil)
  (add-to-list 'corfu-margin-formatters #'kind-icon-margin-formatter)
  :config
  (plist-put kind-icon-default-style :height 0.9))

;; nerd-icons-corfu
;; (declare-function nerd-icons-corfu-formatter "nerd-icons-corfu")

;; (use-package nerd-icons-corfu
;;   :after corfu
;;   :init (add-to-list 'corfu-margin-formatters #'nerd-icons-corfu-formatter))

;; Cape
(declare-function cape-dabbrev "cape")
(declare-function cape-file "cape")
(declare-function cape-elisp-block "cape")

(use-package cape
  :bind ("C-c p" . cape-prefix-map)
  :init
  (add-hook 'completion-at-point-functions #'cape-dabbrev)
  (add-hook 'completion-at-point-functions #'cape-file)
  (add-hook 'completion-at-point-functions #'cape-elisp-block)
  ;; (add-hook 'completion-at-point-functions #'cape-history)
  )

(provide 'diy-completion)
;;; diy-completion.el ends here
