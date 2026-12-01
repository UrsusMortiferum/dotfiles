;;; early-init.el --- Early configuration -*- lexical-binding: t; -*-

;;; Commentary:
;; Early init configuration.
;;
;; One day, I may write something down going through choices and reasoning
;; behind those.

;;; Code:

;; Skip system-wide site-start.el.
(setq site-run-file nil)

(when (fboundp 'startup-redirect-eln-cache)
  (startup-redirect-eln-cache
   (expand-file-name "var/eln-cache/" user-emacs-directory)))

;; Defer garbage collection during startup. You'll probably see in many
;; places, that it's not recommended to do so, when you don't know what you're
;; doing. It's true. Here, the finishing bit, that sets those values to various
;; more optimized values is using `gcmh-mode', later in `init.el'.
(setq gc-cons-threshold most-positive-fixnum
      gc-cons-percentage 1.0)

;; Prevent package.el from acting before elpaca.
(setq package-enable-at-startup nil) ; Suggested in elpaca docs.

;; Suppress startup noise.
(setq inhibit-startup-screen t
      initial-scratch-message nil
      initial-major-mode 'fundamental-mode)

;; Disable GUI elements before they load
(dolist (param '((menu-bar-lines . 0)
		         (tool-bar-lines . 0)
		         (vertical-scroll-bars . nil)
		         (horizontal-scroll-bars . nil)
		         (internal-border-width . 0)
		         (font . "0xProto Nerd Font-13") ; Early font setup
		         ))
  (push param default-frame-alist))

;; Prevent font cache compaction for better performance
(setq inhibit-compacting-font-caches t)

;; Disable the resize of the frame during startup.
(setq frame-inhibit-implied-resize t)

;; Enable native-compile for packages, when they are installed, instead of
;; stalling when they get loaded for the first time.
(setq package-native-compile t)

;; Prefer newer .el
(setq load-prefer-newer t)

(provide 'early-init)

;; Local Variables:
;; no-byte-compile: t
;; no-native-compile: t
;; no-update-autoloads: t
;; End:

;;; early-init.el ends here
