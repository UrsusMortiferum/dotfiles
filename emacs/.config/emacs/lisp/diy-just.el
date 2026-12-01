;;; diy-just.el --- Just editing -*- lexical-binding: t; -*-
;;; Commentary:
;; Just tooling configuration

;;; Code:
(defvar eglot-server-programs)
(defvar apheleia-formatters)
(defvar apheleia-mode-alist)

(use-package justl
  :commands (justl justl-exec-recipe-in-dir))

;;; Treesit ====================================================================
(use-package just-ts-mode
  :mode "/\\.?justfile\\'")

;;; LSP ========================================================================
(add-hook 'just-ts-mode-hook #'eglot-ensure)

(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs
               '(just-ts-mode . ("just-lsp"))))

;;; Flycheck ===================================================================

;;; Formatting =================================================================
(with-eval-after-load 'apheleia
  (setf (alist-get 'just apheleia-formatters)
        '("just" "--fmt" "--justfile" "-"))
  (setf (alist-get 'just-ts-mode apheleia-mode-alist) '(just)))

(provide 'diy-just)
;;; diy-just.el ends here
