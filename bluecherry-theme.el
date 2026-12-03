;;; bluecherry-theme.el --- BlueCherry light theme -*- lexical-binding: t; -*-

;; Version: 0.1.0
;; Package-Requires: ((emacs "30.1"))

;;; Code:

;;;###autoload
(when load-file-name
  (add-to-list 'custom-theme-load-path
               (file-name-directory load-file-name)))

(eval-and-compile (require-theme 'bluecherry-theme-common))

(deftheme bluecherry "BlueCherry's light color scheme."
  :background-mode 'light
  :kind 'color-scheme
  :family 'bluecherry)

(bluecherry--apply
 'bluecherry 'modus-operandi
 '((bg-main "#e5eaf0") (fg-main "#191919") (fg-dim "#606060")
   (bg-dim "#dbe0e5") (bg-inactive "#d3d7dd") (bg-active "#c2c6cb")
   (border bg-active) (bg-region "#becfef") (bg-search-current "#adbee7")
   (keyword "#6c28da") (string "#006e50") (constant "#9c4705")
   (type "#0e6983") (fnname "#2056d1") (bluecherry-tag "#c0143d")
   (fg-link fnname) (fg-added "#0d6b31") (fg-removed "#b51d25")
   (bg-added-faint "#d2dfdf") (bg-added "#c7d8d5") (bg-added-refine "#b5cec6")
   (bg-removed-faint "#e1d8de") (bg-removed "#decdd4") (bg-removed-refine "#dabdc3")))

(provide-theme 'bluecherry)
;;; bluecherry-theme.el ends here
