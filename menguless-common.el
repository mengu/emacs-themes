;;; menguless-common.el --- Shared faces for the menguless themes -*- lexical-binding: t; -*-

;; Author: Claude
;; Version: 1.2
;; Package-Requires: ((emacs "30.1"))

;;; Commentary:
;; Emacs port of the menguless Vim color scheme by Zekeriya Koc
;; (https://github.com/zekzekus/menguless), itself based on the Caves of Qud
;; UI designs.  An almost colorless scheme: code is plain foreground, comments
;; and strings are dimmed, preprocessor is bold, and the few accents are kept
;; for selection, search, diffs and diagnostics.
;;
;; Accents come in two strengths: the base color (`:red') for backgrounds and
;; fringe marks, and a `-fg' variant tuned to stay readable as text.
;;
;; Targets Emacs 30+: diagnostics differ by underline style as well as color
;; (styled underlines are new in 30), and the Emacs 31 active/inactive
;; header-line and tab-line faces are set.  Older Emacs ignores what it lacks.

;;; Code:

(require 'cl-lib)
(require 'seq)

(defun menguless-common-apply (theme p)
  "Apply menguless faces to THEME using palette plist P."
  (let ((bg         (plist-get p :bg))
        (bg-current (plist-get p :bg-current))
        (bg-status  (plist-get p :bg-status))
        (fg         (plist-get p :fg))
        (comment    (plist-get p :comment))
        (string     (plist-get p :string))
        (red        (plist-get p :red))
        (blue       (plist-get p :blue))
        (orange     (plist-get p :orange))
        (green      (plist-get p :green))
        (yellow-fg  (plist-get p :yellow-fg))
        (red-fg     (plist-get p :red-fg))
        (blue-fg    (plist-get p :blue-fg))
        (orange-fg  (plist-get p :orange-fg))
        (green-fg   (plist-get p :green-fg))
        (green-dim  (plist-get p :green-dim))
        (red-dim    (plist-get p :red-dim))
        (blue-dim   (plist-get p :blue-dim))
        (region-bg  (plist-get p :region-bg))
        (search-bg  (plist-get p :search-bg))
        (select-bg  (plist-get p :select-bg))
        (ansi       (plist-get p :ansi)))
    (apply
     #'custom-theme-set-faces theme
     (append
      `(;; Basic faces
        (default ((t (:foreground ,fg :background ,bg))))
        (cursor ((t (:background ,green-fg))))
        (fringe ((t (:background ,bg))))
        (region ((t (:background ,region-bg :extend t))))
        (secondary-selection ((t (:background ,bg-status :extend t))))
        (highlight ((t (:background ,bg-status))))
        (hl-line ((t (:background ,bg-current :extend t))))
        (shadow ((t (:foreground ,comment))))
        (link ((t (:foreground ,fg :underline t))))
        (link-visited ((t (:foreground ,string :underline t))))
        (button ((t (:inherit link))))
        (success ((t (:foreground ,green-fg))))
        (warning ((t (:foreground ,orange-fg))))
        (error ((t (:foreground ,red-fg))))
        (minibuffer-prompt ((t (:foreground ,fg :weight bold))))
        (vertical-border ((t (:foreground ,bg-status))))
        (window-divider ((t (:foreground ,bg-status))))
        (window-divider-first-pixel ((t (:foreground ,bg-status))))
        (window-divider-last-pixel ((t (:foreground ,bg-status))))
        (line-number ((t (:foreground ,comment :background ,bg))))
        (line-number-current-line ((t (:foreground ,green-fg :background ,bg :weight bold))))
        (fill-column-indicator ((t (:foreground ,bg-current))))
        (trailing-whitespace ((t (:background ,red))))
        (escape-glyph ((t (:foreground ,string))))
        (homoglyph ((t (:foreground ,string))))
        (nobreak-space ((t (:foreground ,string :underline t))))
        (tooltip ((t (:foreground ,fg :background ,bg-status))))
        (header-line ((t (:foreground ,fg :background ,bg-current))))
        (header-line-inactive ((t (:inherit header-line :foreground ,comment))))
        (tab-bar ((t (:foreground ,fg :background ,bg-status))))
        (tab-bar-tab ((t (:foreground ,fg :background ,bg-current))))
        (tab-bar-tab-inactive ((t (:foreground ,fg :background ,bg-status))))
        (tab-line ((t (:foreground ,fg :background ,bg-status))))
        (tab-line-inactive ((t (:inherit tab-line :foreground ,comment))))
        (child-frame-border ((t (:background ,bg-status))))
        (delete-selection-replacement ((t (:background ,green-dim))))
        (match ((t (:background ,search-bg :foreground ,fg))))
        (completions-common-part ((t (:weight bold))))
        (completions-first-difference ((t (:foreground ,green-fg))))
        (completions-annotations ((t (:foreground ,comment))))
        (completions-highlight ((t (:background ,select-bg :foreground ,fg))))

        ;; Mode line: a box in the bar's own color pads it vertically
        (mode-line ((t (:foreground ,fg :background ,bg-status
                        :box (:line-width 4 :color ,bg-status)))))
        (mode-line-active ((t (:inherit mode-line))))
        (mode-line-inactive ((t (:foreground ,comment :background ,bg-current
                                 :box (:line-width 4 :color ,bg-current)))))
        (mode-line-buffer-id ((t (:weight bold))))
        (mode-line-emphasis ((t (:weight bold))))
        (mode-line-highlight ((t (:background ,select-bg :foreground ,fg))))

        ;; mood-line
        (mood-line-buffer-name ((t (:weight bold))))
        (mood-line-buffer-status-modified ((t (:foreground ,yellow-fg))))
        (mood-line-buffer-status-read-only ((t (:foreground ,orange-fg))))
        (mood-line-buffer-status-narrowed ((t (:foreground ,blue-fg))))
        (mood-line-major-mode ((t (:weight bold))))
        (mood-line-status-neutral ((t (:foreground ,fg))))
        (mood-line-status-info ((t (:foreground ,blue-fg))))
        (mood-line-status-success ((t (:foreground ,green-fg))))
        (mood-line-status-warning ((t (:foreground ,yellow-fg))))
        (mood-line-status-error ((t (:foreground ,red-fg))))
        (mood-line-encoding ((t (:foreground ,string))))
        (mood-line-unimportant ((t (:foreground ,string))))

        ;; Font lock: almost colorless.  Definitions are bold, comments italic.
        (font-lock-builtin-face ((t (:foreground ,fg))))
        (font-lock-comment-face ((t (:foreground ,comment :slant italic))))
        (font-lock-comment-delimiter-face ((t (:inherit font-lock-comment-face))))
        (font-lock-doc-face ((t (:foreground ,comment :slant italic))))
        (font-lock-doc-markup-face ((t (:foreground ,comment :weight bold))))
        (font-lock-constant-face ((t (:foreground ,fg))))
        (font-lock-function-name-face ((t (:foreground ,fg :weight bold))))
        (font-lock-function-call-face ((t (:foreground ,fg))))
        (font-lock-keyword-face ((t (:foreground ,fg))))
        (font-lock-negation-char-face ((t (:foreground ,fg))))
        (font-lock-preprocessor-face ((t (:foreground ,fg :weight bold))))
        (font-lock-string-face ((t (:foreground ,string))))
        (font-lock-type-face ((t (:foreground ,fg))))
        (font-lock-variable-name-face ((t (:foreground ,fg))))
        (font-lock-variable-use-face ((t (:foreground ,fg))))
        (font-lock-property-name-face ((t (:foreground ,fg))))
        (font-lock-property-use-face ((t (:foreground ,fg))))
        (font-lock-number-face ((t (:foreground ,fg))))
        (font-lock-operator-face ((t (:foreground ,fg))))
        (font-lock-punctuation-face ((t (:foreground ,fg))))
        (font-lock-bracket-face ((t (:foreground ,fg))))
        (font-lock-delimiter-face ((t (:foreground ,fg))))
        (font-lock-escape-face ((t (:foreground ,string :weight bold))))
        (font-lock-misc-punctuation-face ((t (:foreground ,fg))))
        (font-lock-regexp-grouping-backslash ((t (:foreground ,string :weight bold))))
        (font-lock-regexp-grouping-construct ((t (:foreground ,string :weight bold))))
        (font-lock-warning-face ((t (:foreground ,red-fg))))
        (elisp-shorthand-font-lock-face ((t (:foreground ,fg :slant italic))))

        ;; Search
        (isearch ((t (:background ,search-bg :foreground ,fg :weight bold))))
        (isearch-fail ((t (:background ,red-dim :foreground ,fg))))
        (lazy-highlight ((t (:background ,green-dim :foreground ,fg))))
        (query-replace ((t (:inherit isearch))))

        ;; Parens
        (show-paren-match ((t (:background ,green-dim :foreground ,fg :weight bold))))
        (show-paren-match-expression ((t (:background ,bg-current))))
        (show-paren-mismatch ((t (:background ,red-dim :foreground ,red-fg :weight bold))))

        ;; Spelling / diagnostics: severity shows in the underline's shape too,
        ;; error = wave, warning = dashes, note = dots
        (flyspell-incorrect ((t (:underline (:style wave :color ,red-fg)))))
        (flyspell-duplicate ((t (:underline (:style dots :color ,blue-fg)))))
        (flymake-error ((t (:underline (:style wave :color ,red-fg)))))
        (flymake-warning ((t (:underline (:style dashes :color ,yellow-fg)))))
        (flymake-note ((t (:underline (:style dots :color ,blue-fg)))))
        (flycheck-error ((t (:underline (:style wave :color ,red-fg)))))
        (flycheck-warning ((t (:underline (:style dashes :color ,yellow-fg)))))
        (flycheck-info ((t (:underline (:style dots :color ,blue-fg)))))
        (flycheck-fringe-error ((t (:foreground ,red-fg))))
        (flycheck-fringe-warning ((t (:foreground ,yellow-fg))))
        (flycheck-fringe-info ((t (:foreground ,blue-fg))))
        (flycheck-error-list-error ((t (:foreground ,red-fg))))
        (flycheck-error-list-warning ((t (:foreground ,yellow-fg))))
        (flycheck-error-list-info ((t (:foreground ,blue-fg))))

        ;; Compilation
        (compilation-error ((t (:foreground ,red-fg))))
        (compilation-warning ((t (:foreground ,yellow-fg))))
        (compilation-info ((t (:foreground ,blue-fg))))
        (compilation-line-number ((t (:foreground ,comment))))
        (compilation-column-number ((t (:foreground ,comment))))
        (compilation-mode-line-exit ((t (:foreground ,green-fg :weight bold))))
        (compilation-mode-line-fail ((t (:foreground ,red-fg :weight bold))))

        ;; Vertico / orderless / marginalia / consult
        (vertico-current ((t (:background ,select-bg :foreground ,fg :extend t))))
        (vertico-group-title ((t (:foreground ,comment :slant italic))))
        (vertico-group-separator ((t (:foreground ,comment :strike-through t))))
        (vertico-multiline ((t (:foreground ,comment))))
        (vertico-posframe ((t (:foreground ,fg :background ,bg-current))))
        (vertico-posframe-border ((t (:background ,bg-status))))
        (orderless-match-face-0 ((t (:foreground ,green-fg :weight bold))))
        (orderless-match-face-1 ((t (:foreground ,yellow-fg :weight bold))))
        (orderless-match-face-2 ((t (:foreground ,blue-fg :weight bold))))
        (orderless-match-face-3 ((t (:foreground ,orange-fg :weight bold))))
        (marginalia-documentation ((t (:foreground ,comment :slant italic))))
        (marginalia-key ((t (:foreground ,string))))
        (marginalia-type ((t (:foreground ,string))))
        (marginalia-mode ((t (:foreground ,string))))
        (marginalia-file-priv-dir ((t (:foreground ,fg :weight bold))))
        (consult-file ((t (:foreground ,fg))))
        (consult-preview-line ((t (:background ,bg-current :extend t))))
        (consult-preview-match ((t (:inherit isearch))))
        (consult-highlight-match ((t (:foreground ,green-fg :weight bold))))
        (consult-line-number ((t (:foreground ,comment))))
        (consult-separator ((t (:foreground ,bg-status))))

        ;; Corfu (Pmenu)
        (corfu-default ((t (:background ,bg-status :foreground ,fg))))
        (corfu-current ((t (:background ,select-bg :foreground ,fg))))
        (corfu-bar ((t (:background ,green))))
        (corfu-border ((t (:background ,bg-current))))
        (corfu-annotations ((t (:foreground ,string))))
        (corfu-deprecated ((t (:foreground ,comment :strike-through t))))
        (corfu-popupinfo ((t (:background ,bg-current :foreground ,fg))))

        ;; Embark / which-key
        (embark-keybinding ((t (:foreground ,green-fg :weight bold))))
        (embark-target ((t (:inherit highlight))))
        (which-key-key-face ((t (:foreground ,green-fg :weight bold))))
        (which-key-separator-face ((t (:foreground ,comment))))
        (which-key-command-description-face ((t (:foreground ,fg))))
        (which-key-group-description-face ((t (:foreground ,string :weight bold))))
        (which-key-local-map-description-face ((t (:foreground ,fg))))

        ;; Diff
        (diff-added ((t (:background ,green-dim :extend t))))
        (diff-removed ((t (:background ,red-dim :extend t))))
        (diff-changed ((t (:background ,blue-dim :extend t))))
        (diff-refine-added ((t (:background ,green :foreground ,fg))))
        (diff-refine-removed ((t (:background ,red :foreground ,fg))))
        (diff-refine-changed ((t (:background ,blue :foreground ,fg))))
        (diff-indicator-added ((t (:foreground ,green-fg))))
        (diff-indicator-removed ((t (:foreground ,red-fg))))
        (diff-header ((t (:background ,bg-current))))
        (diff-file-header ((t (:background ,bg-current :weight bold))))
        (diff-hunk-header ((t (:background ,bg-current :foreground ,string))))
        (diff-hl-insert ((t (:foreground ,green :background ,green))))
        (diff-hl-delete ((t (:foreground ,red :background ,red))))
        (diff-hl-change ((t (:foreground ,blue :background ,blue))))

        ;; Magit
        (magit-section-heading ((t (:foreground ,fg :weight bold))))
        (magit-section-highlight ((t (:background ,bg-current :extend t))))
        (magit-section-heading-selection ((t (:foreground ,yellow-fg))))
        (magit-hash ((t (:foreground ,comment))))
        (magit-dimmed ((t (:foreground ,comment))))
        (magit-branch-local ((t (:foreground ,blue-fg :weight bold))))
        (magit-branch-remote ((t (:foreground ,green-fg :weight bold))))
        (magit-branch-current ((t (:foreground ,blue-fg :weight bold :box t))))
        (magit-tag ((t (:foreground ,yellow-fg))))
        (magit-head ((t (:foreground ,blue-fg :weight bold))))
        (magit-filename ((t (:foreground ,fg))))
        (magit-log-author ((t (:foreground ,string))))
        (magit-log-date ((t (:foreground ,comment))))
        (magit-log-graph ((t (:foreground ,comment))))
        (magit-process-ok ((t (:foreground ,green-fg :weight bold))))
        (magit-process-ng ((t (:foreground ,red-fg :weight bold))))
        (magit-diff-file-heading ((t (:weight bold))))
        (magit-diff-file-heading-highlight ((t (:background ,bg-current :weight bold))))
        (magit-diff-hunk-heading ((t (:background ,bg-current :foreground ,string :extend t))))
        (magit-diff-hunk-heading-highlight ((t (:background ,bg-status :foreground ,fg :extend t))))
        (magit-diff-context ((t (:foreground ,comment :extend t))))
        (magit-diff-context-highlight ((t (:background ,bg-current :foreground ,fg :extend t))))
        (magit-diff-added ((t (:background ,green-dim :foreground ,fg :extend t))))
        (magit-diff-added-highlight ((t (:background ,green-dim :foreground ,fg :extend t))))
        (magit-diff-removed ((t (:background ,red-dim :foreground ,fg :extend t))))
        (magit-diff-removed-highlight ((t (:background ,red-dim :foreground ,fg :extend t))))
        (magit-diffstat-added ((t (:foreground ,green-fg))))
        (magit-diffstat-removed ((t (:foreground ,red-fg))))

        ;; LSP / dape
        (lsp-face-highlight-textual ((t (:background ,bg-status))))
        (lsp-face-highlight-read ((t (:background ,bg-status))))
        (lsp-face-highlight-write ((t (:background ,bg-status :weight bold))))
        (lsp-headerline-breadcrumb-path-face ((t (:foreground ,string))))
        (lsp-headerline-breadcrumb-symbols-face ((t (:foreground ,fg))))
        (lsp-headerline-breadcrumb-separator-face ((t (:foreground ,comment))))
        (lsp-ui-doc-background ((t (:background ,bg-current))))
        (lsp-ui-sideline-code-action ((t (:foreground ,yellow-fg))))
        (lsp-ui-peek-peek ((t (:background ,bg-current))))
        (lsp-ui-peek-list ((t (:background ,bg-current))))
        (lsp-ui-peek-selection ((t (:background ,select-bg :foreground ,fg))))
        (lsp-ui-peek-highlight ((t (:inherit isearch))))
        (dape-breakpoint-face ((t (:foreground ,red-fg))))
        (dape-stack-trace-face ((t (:background ,bg-current :extend t))))

        ;; Dired
        (dired-directory ((t (:foreground ,fg :weight bold))))
        (dired-symlink ((t (:foreground ,string :slant italic))))
        (dired-header ((t (:foreground ,fg :weight bold))))
        (dired-flagged ((t (:foreground ,red-fg :weight bold))))
        (dired-marked ((t (:foreground ,yellow-fg :weight bold))))
        (dired-mark ((t (:foreground ,yellow-fg :weight bold))))
        (dired-ignored ((t (:foreground ,comment))))
        (dired-perm-write ((t (:foreground ,comment))))

        ;; Org: headings step down in size, level 2+ in the string color
        (org-document-title ((t (:weight bold :height 1.4))))
        (org-document-info ((t (:foreground ,string))))
        (org-document-info-keyword ((t (:foreground ,comment))))
        (org-meta-line ((t (:foreground ,comment))))
        (org-level-1 ((t (:weight bold :height 1.3))))
        (org-level-2 ((t (:foreground ,string :weight bold :height 1.2))))
        (org-level-3 ((t (:foreground ,string :weight bold :height 1.1))))
        (org-level-4 ((t (:foreground ,string :weight bold))))
        (org-level-5 ((t (:foreground ,string :weight bold))))
        (org-level-6 ((t (:foreground ,string :weight bold))))
        (org-level-7 ((t (:foreground ,string :weight bold))))
        (org-level-8 ((t (:foreground ,string :weight bold))))
        (org-todo ((t (:foreground ,blue-fg :weight bold))))
        (org-done ((t (:foreground ,green-fg :weight bold))))
        (org-headline-done ((t (:foreground ,comment))))
        (org-date ((t (:foreground ,string :underline t))))
        (org-link ((t (:inherit link))))
        (org-code ((t (:foreground ,string))))
        (org-verbatim ((t (:foreground ,string))))
        (org-block ((t (:background ,bg-current :extend t))))
        (org-block-begin-line ((t (:foreground ,comment :background ,bg-current :extend t))))
        (org-block-end-line ((t (:inherit org-block-begin-line))))
        (org-table ((t (:foreground ,string))))
        (org-quote ((t (:slant italic))))

        ;; Markdown
        (markdown-header-face ((t (:weight bold))))
        (markdown-header-face-1 ((t (:inherit markdown-header-face :height 1.3))))
        (markdown-header-face-2 ((t (:inherit markdown-header-face :foreground ,string :height 1.2))))
        (markdown-header-face-3 ((t (:inherit markdown-header-face :foreground ,string :height 1.1))))
        (markdown-header-face-4 ((t (:inherit markdown-header-face :foreground ,string))))
        (markdown-header-face-5 ((t (:inherit markdown-header-face :foreground ,string))))
        (markdown-header-face-6 ((t (:inherit markdown-header-face :foreground ,string))))
        (markdown-header-delimiter-face ((t (:foreground ,comment))))
        (markdown-markup-face ((t (:foreground ,comment))))
        (markdown-code-face ((t (:background ,bg-current :extend t))))
        (markdown-inline-code-face ((t (:foreground ,string))))
        (markdown-pre-face ((t (:foreground ,string))))
        (markdown-link-face ((t (:underline t))))
        (markdown-url-face ((t (:foreground ,string))))

        ;; Web-mode
        (web-mode-html-tag-face ((t (:foreground ,fg))))
        (web-mode-html-tag-bracket-face ((t (:foreground ,comment))))
        (web-mode-html-attr-name-face ((t (:foreground ,fg))))
        (web-mode-html-attr-value-face ((t (:foreground ,string))))
        (web-mode-doctype-face ((t (:foreground ,comment))))
        (web-mode-css-selector-face ((t (:foreground ,fg :weight bold))))
        (web-mode-css-property-name-face ((t (:foreground ,fg))))
        (web-mode-block-delimiter-face ((t (:foreground ,comment))))

        ;; Clojure / CIDER / parens (Vim: clojureParen -> Comment)
        (clojure-keyword-face ((t (:foreground ,fg))))
        (cider-result-overlay-face ((t (:background ,bg-current))))
        (cider-error-highlight-face ((t (:underline (:style wave :color ,red-fg)))))
        (cider-warning-highlight-face ((t (:underline (:style dashes :color ,yellow-fg)))))
        (cider-test-success-face ((t (:background ,green :foreground ,fg))))
        (cider-test-failure-face ((t (:background ,red :foreground ,fg))))
        (cider-test-error-face ((t (:background ,orange :foreground ,fg))))
        (cider-fringe-good-face ((t (:foreground ,green-fg))))

        ;; Multiple cursors / yasnippet
        (mc/cursor-face ((t (:inverse-video t))))
        (mc/region-face ((t (:inherit region))))
        (yas-field-highlight-face ((t (:background ,bg-status))))

        ;; Eshell
        (eshell-prompt ((t (:foreground ,green-fg :weight bold))))
        (eshell-ls-directory ((t (:foreground ,fg :weight bold))))
        (eshell-ls-executable ((t (:foreground ,green-fg))))
        (eshell-ls-symlink ((t (:foreground ,string :slant italic))))
        (eshell-ls-archive ((t (:foreground ,orange-fg))))
        (eshell-ls-backup ((t (:foreground ,comment))))
        (eshell-ls-missing ((t (:foreground ,red-fg))))

        ;; Ghostel / term / eat (via ansi-color)
        (ghostel-default ((t (:foreground ,fg :background ,bg)))))

      ;; ANSI colors (ghostel faces inherit these)
      (cl-loop for name in '(black red green yellow blue magenta cyan white)
               for i from 0
               append
               (let ((normal (aref ansi i))
                     (bright (aref ansi (+ i 8))))
                 `((,(intern (format "ansi-color-%s" name))
                    ((t (:foreground ,normal :background ,normal))))
                   (,(intern (format "ansi-color-bright-%s" name))
                    ((t (:foreground ,bright :background ,bright))))
                   (,(intern (format "term-color-%s" name))
                    ((t (:foreground ,normal :background ,normal))))))))))

  (custom-theme-set-variables
   theme
   `(ansi-color-names-vector
     ,(seq-subseq (plist-get p :ansi) 0 8))))

;;;###autoload
(when load-file-name
  (add-to-list 'custom-theme-load-path
               (file-name-as-directory (file-name-directory load-file-name))))

(provide 'menguless-common)

;;; menguless-common.el ends here
