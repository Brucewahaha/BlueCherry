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
 '((bg-main "#e5eaf0") (fg-main "#191919") (fg-dim "#737373")
   (bg-dim "#dbe0e5") (bg-inactive "#d3d7dd") (bg-active "#c2c6cb")
   (border bg-active) (bg-region "#becfef") (bg-search-current "#adbee7")
    (keyword "#6c28da") (string "#008020") (constant "#107490")
    (type "#107490") (fnname "#2461e9") (bluecherry-tag "#c0143d")
    (fg-link fnname) (fg-added "#117e3b") (fg-removed "#dd2829")
   (bg-added-faint "#d2dfdf") (bg-added "#c7d8d5") (bg-added-refine "#b5cec6")
    (bg-removed-faint "#e1d8de") (bg-removed "#decdd4") (bg-removed-refine "#dabdc3"))
  '((iedit-occurrence ((t :inherit modus-themes-search-lazy :background "#a7d8b8")))
    (show-paren-match ((t :background "#efba65" :foreground "#191919"
                          :underline nil :weight bold)))
    (font-lock-punctuation-face ((t :inherit default :foreground "#191919")))
   (font-lock-bracket-face ((t :inherit font-lock-punctuation-face :foreground "#191919")))
   (font-lock-delimiter-face ((t :inherit font-lock-punctuation-face :foreground "#191919")))
   (font-lock-escape-face ((t :inherit font-lock-comment-face :foreground "#737373")))))

(provide-theme 'bluecherry)
;;; bluecherry-theme.el ends here
