
  (custom-theme-set-faces
   'umbra

   ;; ── Base UI ───────────────────────────────────────────────────────────────
   `(default ((t (:background ,bg1 :foreground ,fg0))))
   `(cursor ((t (:background ,iris :foreground ,bg0))))
   `(region ((t (:background ,bg4))))
   `(highlight ((t (:background ,bg3))))
   `(fringe ((t (:background ,bg1 :foreground ,fg3))))
   `(vertical-border ((t (:foreground ,line))))
   `(window-divider ((t (:foreground ,line))))
   `(minibuffer-prompt ((t (:foreground ,iris :weight bold))))
   `(link ((t (:foreground ,iris-soft :underline t))))
   `(shadow ((t (:foreground ,fg3))))

   ;; ── Statusline / Mode-line ─────────────────────────────────────────────────
   `(mode-line ((t (:background ,bg2 :foreground ,fg1 :box (:line-width 1 :color ,line)))))
   `(mode-line-inactive ((t (:background ,bg0 :foreground ,fg3 :box (:line-width 1 :color ,line-soft)))))
   `(mode-line-buffer-id ((t (:foreground ,iris :weight bold))))
   `(mode-line-emphasis ((t (:foreground ,mauve :weight bold))))

   ;; ── Line numbers ──────────────────────────────────────────────────────────
   `(line-number ((t (:foreground ,fg3 :background ,bg1))))
   `(line-number-current-line ((t (:foreground ,iris :background ,bg2 :weight bold))))

   ;; ── Font Lock / Syntax ────────────────────────────────────────────────────
   `(font-lock-comment-face ((t (:foreground ,fg3 :slant italic))))
   `(font-lock-comment-delimiter-face ((t (:foreground ,fg3))))
   `(font-lock-doc-face ((t (:foreground ,fg2 :slant italic))))
   `(font-lock-string-face ((t (:foreground ,green))))
   `(font-lock-keyword-face ((t (:foreground ,iris :weight bold))))
   `(font-lock-builtin-face ((t (:foreground ,mauve))))
   `(font-lock-function-name-face ((t (:foreground ,mauve :weight bold))))
   `(font-lock-variable-name-face ((t (:foreground ,fg0))))
   `(font-lock-type-face ((t (:foreground ,cyan))))
   `(font-lock-constant-face ((t (:foreground ,yellow))))
   `(font-lock-number-face ((t (:foreground ,yellow))))
   `(font-lock-warning-face ((t (:foreground ,warn :weight bold))))
   `(font-lock-negation-char-face ((t (:foreground ,magenta))))
   `(font-lock-preprocessor-face ((t (:foreground ,magenta))))
   `(font-lock-property-name-face ((t (:foreground ,br-blue))))
   `(font-lock-property-use-face ((t (:foreground ,br-blue))))
   `(font-lock-regexp-grouping-backslash ((t (:foreground ,magenta))))
   `(font-lock-regexp-grouping-construct ((t (:foreground ,iris :weight bold))))

   ;; ── Search & Highlights ───────────────────────────────────────────────────
   `(isearch ((t (:background ,iris :foreground ,bg0 :weight bold))))
   `(isearch-fail ((t (:background ,err :foreground ,bg0 :weight bold))))
   `(lazy-highlight ((t (:background ,bg4 :foreground ,fg0))))
   `(match ((t (:background ,mauve :foreground ,bg0))))

   ;; ── Vertico & Marginalia (Minibuffer) ─────────────────────────────────────
   `(vertico-current ((t (:background ,bg4 :foreground ,fg0 :weight bold))))
   `(marginalia-documentation ((t (:foreground ,fg3))))
   `(marginalia-key ((t (:foreground ,iris))))
   `(marginalia-type ((t (:foreground ,cyan))))
   `(marginalia-value ((t (:foreground ,yellow))))
   `(marginalia-date ((t (:foreground ,fg2))))
   `(marginalia-size ((t (:foreground ,yellow))))

   ;; ── Orderless ─────────────────────────────────────────────────────────────
   `(orderless-match-face-0 ((t (:foreground ,mauve :weight bold))))
   `(orderless-match-face-1 ((t (:foreground ,iris :weight bold))))
   `(orderless-match-face-2 ((t (:foreground ,cyan :weight bold))))
   `(orderless-match-face-3 ((t (:foreground ,yellow :weight bold))))

   ;; ── Corfu (In-buffer completion popup) ────────────────────────────────────
   `(corfu-default ((t (:background ,bg2 :foreground ,fg1))))
   `(corfu-current ((t (:background ,bg4 :foreground ,fg0 :weight bold))))
   `(corfu-bar ((t (:background ,bg5))))
   `(corfu-border ((t (:background ,line))))

   ;; ── Which-Key ─────────────────────────────────────────────────────────────
   `(which-key-key-face ((t (:foreground ,iris :weight bold))))
   `(which-key-group-description-face ((t (:foreground ,mauve))))
   `(which-key-command-description-face ((t (:foreground ,fg1))))
   `(which-key-separator-face ((t (:foreground ,fg3))))

   ;; ── Diff-HL (Git Gutter) ──────────────────────────────────────────────────
   `(diff-hl-insert ((t (:foreground ,green :background ,green))))
   `(diff-hl-delete ((t (:foreground ,red :background ,red))))
   `(diff-hl-change ((t (:foreground ,blue :background ,blue))))

   ;; ── Diagnostics (Flymake) ─────────────────────────────────────────────────
   `(flymake-error ((t (:underline (:style wave :color ,err)))))
   `(flymake-warning ((t (:underline (:style wave :color ,warn)))))
   `(flymake-note ((t (:underline (:style wave :color ,info)))))

   ;; ── Magit ─────────────────────────────────────────────────────────────────
   `(magit-section-heading ((t (:foreground ,iris :weight bold))))
   `(magit-section-highlight ((t (:background ,bg2))))
   `(magit-diff-added ((t (:foreground ,green :background ,bg2))))
   `(magit-diff-added-highlight ((t (:foreground ,br-green :background ,bg3))))
   `(magit-diff-removed ((t (:foreground ,red :background ,bg2))))
   `(magit-diff-removed-highlight ((t (:foreground ,br-red :background ,bg3))))
   `(magit-diff-context ((t (:foreground ,fg2))))
   `(magit-diff-context-highlight ((t (:foreground ,fg1 :background ,bg2))))
   `(magit-branch-local ((t (:foreground ,cyan :weight bold))))
   `(magit-branch-remote ((t (:foreground ,blue :weight bold))))
   `(magit-hash ((t (:foreground ,fg3))))

   ;; ── Dired ─────────────────────────────────────────────────────────────────
   `(dired-directory ((t (:foreground ,iris :weight bold))))
   `(dired-symlink ((t (:foreground ,cyan :slant italic))))
   `(dired-ignored ((t (:foreground ,fg3))))
   `(dired-header ((t (:foreground ,fg1 :weight bold))))
   ))

(provide-theme 'umbra)
