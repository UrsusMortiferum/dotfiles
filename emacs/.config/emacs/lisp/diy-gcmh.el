;;; diy-gcmh.el --- GCMH setup -*- lexical-binding: t; -*-
;;; Commentary:
;; GCMH setup, hacks.

;;; Code:
(use-package gcmh
  :ensure t
  :hook (emacs-startup . gcmh-mode)
  :custom
  (gcmh-idle-delay 'auto) ; default is 15s
  (gcmh-auto-idle-delay-factor 10)
  (gcmh-high-cons-threshold (* 128 1024 1024)) ; 128mb
  :config
  ;; Reset to original value. GCMH only manages the threshold.
  (setq gc-cons-percentage 0.1))

(provide 'diy-gcmh)
;;; diy-gcmh.el ends here
