;;; diy-python.el --- Python editing -*- lexical-binding: t; -*-
;;; Commentary:
;; Python tooling configuration

;;; Code:
(defvar eglot-server-programs)
(defvar apheleia-mode-alist)

;;; Treesit ====================================================================
(add-to-list 'auto-mode-alist
             '("\\(?:poetry\\|uv\\)\\.lock\\'" . toml-ts-mode))

;;; LSP ========================================================================
(add-hook 'python-base-mode-hook #'eglot-ensure)

(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs
               '((python-base-mode :language-id "python") . ("ty" "server"))))

;;; Flycheck ===================================================================

;;; Formatting =================================================================
;; Included fallback in case of missing grammar.
(with-eval-after-load 'apheleia
  (setf (alist-get 'python-mode apheleia-mode-alist) '(ruff-isort ruff)
        (alist-get 'python-base-mode apheleia-mode-alist) '(ruff-isort ruff)
        (alist-get 'python-ts-mode apheleia-mode-alist) '(ruff-isort ruff)))

(provide 'diy-python)
;;; diy-python.el ends here
