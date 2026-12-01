;;; diy-formatting.el --- Formatting setup -*- lexical-binding: t; -*-
;;; Commentary:
;; Base setup, language specific tooling is defined in diy-lang.el files.

;;; Code:
(declare-function apheleia-format-buffer "apheleia")

;; TODO: Finish `format-dwim' function.
(defun diy/format-dwim ()
  "Format the active region, or the buffer."
  (interactive)
  (if (use-region-p)
      (call-interactively #'indent-region)
    (call-interactively #'apheleia-format-buffer)))

(use-package apheleia
  :bind (("C-c f" . diy/format-dwim)))

(provide 'diy-formatting)
;;; diy-formatting.el ends here
