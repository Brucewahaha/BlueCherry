;;; bluecherry-dark-theme.el --- BlueCherry dark theme -*- lexical-binding: t; -*-

;;; Code:

(eval-and-compile (require-theme 'bluecherry-theme-common))

(deftheme bluecherry-dark "BlueCherry's dark color scheme."
  :background-mode 'dark
  :kind 'color-scheme
  :family 'bluecherry)

(bluecherry--apply
 'bluecherry-dark 'modus-vivendi
 '((bg-main "#303030") (fg-main "#e8e8e8") (fg-dim "#a1a1a1")
   (cursor "#febb73")
   (bg-dim "#32353d") (bg-inactive "#393d44") (bg-active "#494c53")
   (border bg-active) (bg-region "#33455c") (bg-search-current "#415b78")
    (keyword "#c4b4fd") (string "#70e9b9") (constant "#66e6f7")
   (type "#66e6f7") (fnname "#8fc2fb") (bluecherry-tag "#fda4af")
   (fg-link "#61a7fc") (fg-added "#48de81") (fg-removed "#fa7b7b")
   (bg-added-faint "#2b3c3b") (bg-added "#2c453f") (bg-added-refine "#2f5345")
    (bg-removed-faint "#3b333a") (bg-removed "#45373e") (bg-removed-refine "#563d44"))
 '((region ((t :background "#3e4776" :foreground unspecified)))
   (font-lock-punctuation-face ((t :inherit default :foreground "#e8e8e8")))
   (font-lock-escape-face ((t :inherit font-lock-comment-face :foreground "#a1a1a1")))))

(provide-theme 'bluecherry-dark)
;;; bluecherry-dark-theme.el ends here
