;;; diy-markdown.el --- Markdown editing -*- lexical-binding: t; -*-
;;; Commentary:
;; Markdown tooling configuration

;;; Code:

;;; Treesit ====================================================================
(use-package markdown-ts-mode
  :ensure nil
  :mode "\\.md\\'")

;;; LSP ========================================================================

;;; Flycheck ===================================================================

;;; Formatting =================================================================

(provide 'diy-markdown)
;;; diy-markdown.el ends here
