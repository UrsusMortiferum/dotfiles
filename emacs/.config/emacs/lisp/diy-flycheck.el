;;; diy-flycheck.el --- Flycheck setup -*- lexical-binding: t; -*-
;;; Commentary:
;; Base setup, language specific tooling is defined in diy-lang.el files.

;;; Code:

;;; Flycheck setup =============================================================
(declare-function global-flycheck-eglot-mode "flycheck")
(declare-function global-flycheck-lsp-mode "flycheck")

(use-package flycheck
  :hook ((elpaca-after-init . global-flycheck-mode)
         (elpaca-after-init . global-flycheck-annotate-mode)
         (elpaca-after-init . global-flycheck-eglot-mode)
         (elpaca-after-init . global-flycheck-lsp-mode))
  :custom
  (flycheck-eglot-exclusive nil)
  (flycheck-lsp-exclusive nil)
  (flycheck-annotate-background t)
  (flycheck-lsp-prefer-server t)
  (flycheck-emacs-lisp-load-path 'inherit))

;;; Flycheck consult integration ===============================================
;; Bindings are tackled in diy-completion.el.
(use-package consult-flycheck
  :after (consult flycheck))

(provide 'diy-flycheck)
;;; diy-flycheck.el ends here
