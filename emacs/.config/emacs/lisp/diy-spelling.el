;;; diy-spelling.el --- Spell checking setup -*- lexical-binding: t; -*-
;;; Commentary:
;; Spell checking setup.

;;; Code:
;; Package, dependencies and Hunspell dictionaries are installed with
;; Nix. Additional languages, dictionaries can be included in
;; nixos/modules/features/emacs.nix.
(use-package jinx
  :ensure nil
  :hook (elpaca-after-init . global-jinx-mode)
  :bind (("M-$" . jinx-correct-all)
         ("C-M-$" . jinx-languages))
  :config
  (setopt jinx-languages "en_US pl_PL"))

;; Vertico integration
(declare-function vertico-multiform-mode "vertico")

(require 'vertico-multiform)

(add-to-list 'vertico-multiform-categories
             '(jinx grid (vertico-grid-annotate . 20) (vertico-count . 4)))
(vertico-multiform-mode)

(provide 'diy-spelling)
;;; diy-spelling.el ends here
