;;; diy-eglot.el --- Eglot setup -*- lexical-binding: t; -*-
;;; Commentary:
;; Base setup, language specific tooling is defined in diy-lang.el files.

;;; Code:
(use-package eglot
  :ensure nil
  :custom
  (eglot-sync-connect nil))

(provide 'diy-eglot)
;;; diy-eglot.el ends here
