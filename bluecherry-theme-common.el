;;; bluecherry-theme-common.el --- Shared BlueCherry palette and faces -*- lexical-binding: t; -*-

;;; Commentary:

;; Shared implementation for the light and dark BlueCherry variants.

;;; Code:

(eval-and-compile (require-theme 'modus-themes))
(require 'face-remap)

(declare-function modus-themes-declare "modus-themes"
                  (name family description background-mode core-palette
                        user-palette overrides-palette))

(defconst bluecherry--palette-mappings
  '((builtin keyword) (preprocessor keyword)
    (comment fg-dim) (docstring string) (docmarkup constant)
    (variable fg-main) (rx-backslash fg-dim) (rx-construct comment)
    (accent-0 fg-link) (accent-1 keyword) (accent-2 type) (accent-3 bluecherry-tag)
    (fg-link-symbolic fg-link) (fg-link-visited keyword)
    (underline-link fg-link) (underline-link-symbolic fg-link)
    (underline-link-visited keyword)
    (err fg-removed) (warning fg-main) (info fg-link)
    (underline-err err) (underline-warning warning) (underline-note info)
    (modeline-err err) (modeline-warning warning) (modeline-info info)
    (fg-added-intense fg-added) (fg-removed-intense fg-removed)
    (prose-done fg-added) (prose-todo err) (fg-prose-code type)
    (fg-prose-macro keyword) (fg-prose-verbatim string)
    (fg-prompt fg-link)
    (fg-completion-match-0 accent-0) (fg-completion-match-1 accent-1)
    (fg-completion-match-2 accent-2) (fg-completion-match-3 accent-3)
    (fringe bg-main) (bg-hl-line bg-dim) (bg-diff-context bg-dim)
    (bg-line-number-inactive bg-main) (bg-line-number-active bg-hl-line)
    (fg-region unspecified) (bg-completion bg-region) (bg-hover bg-region)
    (bg-hover-secondary bg-inactive) (bg-search-lazy bg-region)
    (bg-paren-match bg-region) (fg-paren-match fg-main)
    (bg-mode-line-active bg-inactive) (fg-mode-line-active fg-main)
    (border-mode-line-active border) (bg-mode-line-inactive bg-dim)
    (fg-mode-line-inactive fg-dim) (border-mode-line-inactive border)
    (bg-tab-bar bg-dim) (bg-tab-current bg-inactive) (bg-tab-other bg-dim))
  "Semantic palette mappings shared by the two BlueCherry variants.")

(defun bluecherry--apply (theme base colors &optional extra-faces)
  "Define THEME with COLORS over the BASE palette without enabling BASE.
EXTRA-FACES are variant-specific face overrides."
  (let* ((legacy (macrop 'modus-themes-theme))
         (base-palette
          (intern (if legacy (format "%s-palette" base)
                    (format "modus-themes-%s-palette"
                            (string-remove-prefix "modus-" (symbol-name base))))))
         (palette (intern (format "%s-palette" theme)))
         (overrides (append colors bluecherry--palette-mappings)))
    (unless (boundp base-palette)
      (load-theme base :no-confirm :no-enable))
    (set palette
         (append overrides
                 (seq-remove (lambda (entry) (assq (car entry) overrides))
                             (symbol-value base-palette))))
    (if legacy
        ;; Modus 4 uses a macro that expects unquoted symbols.
        (eval (list 'modus-themes-theme theme palette) t)
      ;; Modus 5 uses a function and reads the palette from theme metadata.
      (let* ((properties (get theme 'theme-properties))
             (args (list theme (plist-get properties :family)
                         (get theme 'theme-documentation)
                         (plist-get properties :background-mode) palette nil nil)))
        (apply #'modus-themes-declare args)
        (apply (symbol-function 'modus-themes-theme) args))))
  (bluecherry--set-extra-faces theme extra-faces))

(defun bluecherry--set-extra-faces (theme extra-faces)
  "Apply THEME's shared face overrides and variant-specific EXTRA-FACES."
  (let* ((tag (modus-themes-get-color-value 'bluecherry-tag nil theme))
         (added (modus-themes-get-color-value 'fg-added nil theme))
         (fg (modus-themes-get-color-value 'fg-main nil theme))
         ;; Brackets, delimiters, function calls and property references
         ;; already inherit their respective base faces in Emacs.
          (faces `((font-lock-number-face ((t :foreground ,fg)))
                  (font-lock-escape-face ((t :inherit font-lock-punctuation-face)))
                  (font-lock-operator-face ((t :inherit font-lock-variable-name-face)))
                  (font-lock-negation-char-face ((t :inherit (bold font-lock-operator-face))))
                  (font-lock-punctuation-face ((t :inherit shadow)))
                  (css-property ((t :inherit font-lock-property-name-face)))
                  (css-selector ((t :foreground ,tag)))
                  (typescript-ts-jsx-tag-face ((t :foreground ,tag)))
                  (nxml-element-local-name ((t :foreground ,tag)))
                  (nxml-element-prefix ((t :inherit font-lock-type-face)))
                  (nxml-attribute-local-name ((t :inherit font-lock-constant-face)))
                  (nxml-attribute-value ((t :inherit font-lock-string-face)))
                  (nxml-entity-ref-name ((t :inherit font-lock-constant-face)))
                  (markdown-html-tag-name-face ((t :foreground ,tag)))
                  (markdown-url-face ((t :inherit link)))
                  (success ((t :inherit bold :foreground ,added))))))
    ;; Keep one specification per face so variant overrides work both during
    ;; direct loading and deferred activation (e.g. Consult previews).
    (setq faces (append extra-faces
                        (seq-remove (lambda (entry) (assq (car entry) extra-faces))
                                    faces)))
    ;; When `load-theme' defers activation, duplicate specs are applied
    ;; in reverse precedence.  Replace the pending entries instead.
    (put theme 'theme-settings
         (seq-remove (lambda (setting)
                       (and (eq (car setting) 'theme-face)
                            (assq (cadr setting) faces)))
                     (get theme 'theme-settings)))
    (apply #'custom-theme-set-faces theme faces)))

(defvar-local bluecherry--python-docstring-remap nil)

(defun bluecherry--python-docstring-color ()
  "Match Python docstrings to comment faces while BlueCherry is active."
  (if (memq (car custom-enabled-themes) '(bluecherry bluecherry-dark))
      (unless bluecherry--python-docstring-remap
        (setq bluecherry--python-docstring-remap
              (face-remap-add-relative 'font-lock-doc-face 'font-lock-comment-face)))
    (when bluecherry--python-docstring-remap
      (face-remap-remove-relative bluecherry--python-docstring-remap)
      (setq bluecherry--python-docstring-remap nil))))

(defun bluecherry--refresh-python-docstrings (theme)
  "Refresh existing Python buffers after enabling or disabling THEME."
  (unless (eq theme 'user)
    (dolist (buffer (buffer-list))
      (with-current-buffer buffer
        (when (derived-mode-p 'python-base-mode)
          (bluecherry--python-docstring-color))))))

(add-hook 'python-base-mode-hook #'bluecherry--python-docstring-color)
(add-hook 'enable-theme-functions #'bluecherry--refresh-python-docstrings)
(add-hook 'disable-theme-functions #'bluecherry--refresh-python-docstrings)

(provide 'bluecherry-theme-common)
;;; bluecherry-theme-common.el ends here
