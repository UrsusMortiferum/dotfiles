;;; diy-vc.el --- VC setup -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:
(use-package magit ; TODO: Look into magit.
  )

(use-package ediff
  :ensure nil
  :demand t
  :custom
  (ediff-keep-variants nil)
  (ediff-make-buffers-readonly-at-startup nil)
  (ediff-merge-revisions-with-ancestor t)
  (ediff-show-clashes-only t)
  (ediff-window-setup-function 'ediff-setup-windows-plain)
  (ediff-split-window-function 'split-window-horizontally))

(provide 'diy-vc)
;;; diy-vc.el ends here
