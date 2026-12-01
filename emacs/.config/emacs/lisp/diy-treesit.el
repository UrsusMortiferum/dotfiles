;;; diy-treesit.el --- Tree-sitter tooling -*- lexical-binding: t; -*-
;;; Commentary:
;; Tree-sitter tooling setup. Grammars are installed with Nix. Language specific
;; setup is handled in diy-lang.el files.

;;; Code:
(use-package treesit
  :ensure nil
  :custom
  (treesit-font-lock-level 4) ; 3 is default
  (treesit-enabled-modes t))

(provide 'diy-treesit)
;;; diy-treesit.el ends here
