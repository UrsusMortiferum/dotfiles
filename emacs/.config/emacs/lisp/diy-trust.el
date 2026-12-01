;;; diy-trust.el --- Trust Manager setup -*- lexical-binding: t; -*-
;;; Commentary:
;; Trust Manager setup.

;;; Code:
(declare-function trust-manager-mode "trust-manager")

(use-package trust-manager
  :init
  (trust-manager-mode 1))

(provide 'diy-trust)
;;; diy-trust.el ends here
